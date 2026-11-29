#include "..\script_component.hpp"

/*
 * Starts an attack, run where the UAV is local.
 * The target is fixed when the order is given: a position (ASL), or an object that is followed.
 *
 *   kamikaze: flies towards the target at its cruise height, then dives into it and is destroyed,
 *             which sets off its payload (arc_attackAmmo is also spawned if the config sets one).
 *             With arc_burstHeight it dives to that height above the target's base and goes off there
 *   drop:     flies over the target, hovers (or works out the release point for planes) and drops one munition
 *   fire:     the AI engages the target, or fires at the position
 *
 * Any new movement order ends the attack.
 *
 * Arguments:
 * 0: UAV
 * 1: Target, object or position ASL
 */

params ["_uav", "_target"];

#define ATTACK_TIMEOUT 300
#define DIVE_BLEND 1.5
#define DROP_FINAL_RANGE 150
#define DROP_SPEED 12
#define FIRE_TIMEOUT 180
#define FIRE_STANDOFF 600
#define APPROACH_STALL 4
#define APPROACH_MIN_SPEED 3
#define APPROACH_HEIGHT 30

([_uav] call FUNC(attackType)) params ["_type", "_drop"];
if (_type == "none") exitWith {};

private _token = diag_tickTime + random 1;
_uav setVariable [QGVAR(attack), [_type, _target, _token], true];
_uav setVariable [QGVAR(landing), nil, true];

private _isHeli = _uav isKindOf "Helicopter";
private _fnc_aim = {
    params ["_target", "_last"];
    if (_target isEqualType objNull) then {
        if (isNull _target) then { _last } else { aimPos _target }
    } else {
        _target
    }
};
private _start = [_target, getPosASL _uav] call _fnc_aim;

private _state = createHashMapFromArray [
    ["uav", _uav], ["target", _target], ["token", _token], ["type", _type], ["drop", _drop],
    ["started", time], ["last", _start], ["phase", "approach"], ["aim", _fnc_aim]
];

// Common checks, true when the attack is over
private _fnc_over = {
    params ["_state"];
    private _uav = _state get "uav";
    !alive _uav
    || {((_uav getVariable [QGVAR(attack), []]) param [2, -1]) != (_state get "token")}
    || {time - (_state get "started") > ATTACK_TIMEOUT}
};
_state set ["over", _fnc_over];

// Ends the attack and holds where it is, unless another order already replaced it
private _fnc_finish = {
    params ["_state", "_handle"];
    [_handle] call CBA_fnc_removePerFrameHandler;
    private _uav = _state get "uav";
    private _mode = _state getOrDefault ["combatMode", ""];
    if (_mode != "") then {
        (group _uav) setCombatMode _mode;
    };
    if (alive _uav && {((_uav getVariable [QGVAR(attack), []]) param [2, -1]) == (_state get "token")}) then {
        _uav setVariable [QGVAR(attack), nil, true];
        [_uav, "HOLD"] call FUNC(waypoint);
    };
};
_state set ["finish", _fnc_finish];

switch (_type) do {
    case "kamikaze": {
        [_uav, "MOVE", [_start select 0, _start select 1, 0]] call FUNC(waypoint);
        _state set ["speed", (((getNumber (configOf _uav >> "maxSpeed")) / 3.6) max 15) min 50];
        _state set ["radius", (((boundingBoxReal _uav) select 2) * 0.5) max 1.5];
        _state set ["cruise", getPosASL _uav select 2];
        _state set ["burst", getNumber (configOf _uav >> QAVAR(burstHeight))];
        _state set ["base", if (_target isEqualType objNull && {!isNull _target}) then { getPosASL _target } else { _start }];
        _state set ["movingSince", time];
        [{
            params ["_state", "_handle"];
            private _uav = _state get "uav";
            if ([_state] call (_state get "over")) exitWith {
                [_state, _handle] call (_state get "finish");
            };
            private _target = _state get "target";
            private _pos = getPosASL _uav;
            private _aim = [_target, _state get "last"] call (_state get "aim");
            _state set ["last", _aim];
            // Air burst: aim above the target's base rather than into it
            private _burst = _state get "burst";
            if (_burst > 0) then {
                private _base = if (_target isEqualType objNull) then {
                    if (isNull _target) then { _state get "base" } else { getPosASL _target }
                } else { _target };
                _state set ["base", _base];
                _aim = _base vectorAdd [0, 0, _burst];
            };
            private _distance = _pos distance _aim;
            private _speed = _state get "speed";
            // Lead a moving target
            if (_target isEqualType objNull && {!isNull _target}) then {
                _aim = _aim vectorAdd ((velocity _target) vectorMultiply (_distance / _speed));
            };

            private _diving = (_state get "phase") == "dive";
            // Arrived, or stopped against something on the way down
            if (
                _distance < (_state get "radius")
                || {_diving && {time - (_state get "since") > DIVE_BLEND} && {vectorMagnitude velocity _uav < 2}}
                // Air burst: down at the burst height above the target's position
                || {_diving && {_burst > 0} && {(_pos select 2) <= (_aim select 2)} && {_pos distance2D _aim < 5}}
            ) exitWith {
                [_handle] call CBA_fnc_removePerFrameHandler;
                _uav setVariable [QGVAR(attack), nil, true];
                private _ammo = getText (configOf _uav >> QAVAR(attackAmmo));
                if (_ammo != "") then {
                    private _boom = createVehicle [_ammo, ASLToAGL _pos, [], 0, "CAN_COLLIDE"];
                    triggerAmmo _boom;
                };
                _uav setDamage 1;
            };

            if (!_diving) then {
                // Dive from far enough out to come down at a steep angle
                private _height = (_pos select 2) - (_aim select 2);
                if (_pos distance2D _aim > (200 max (_height * 3))) exitWith {
                    // The autopilot flies the approach, unless it isn't getting anywhere: then it is flown straight in
                    private _velocity = velocity _uav;
                    if (!(_state getOrDefault ["scripted", false])) then {
                        if (vectorMagnitude [_velocity select 0, _velocity select 1, 0] >= APPROACH_MIN_SPEED) then {
                            _state set ["movingSince", time];
                        };
                        if (time - (_state get "movingSince") > APPROACH_STALL) then {
                            _state set ["scripted", true];
                        };
                    };
                    if (!(_state getOrDefault ["scripted", false])) exitWith {};
                    private _dir = _aim vectorDiff _pos;
                    _dir set [2, 0];
                    _dir = vectorNormalized _dir;
                    // Hold the height it started at, and stay clear of the ground under it and ahead of it
                    private _ahead = _pos vectorAdd (_dir vectorMultiply 80);
                    private _floor = ((getTerrainHeightASL _pos) max (getTerrainHeightASL _ahead)) + APPROACH_HEIGHT;
                    private _climb = -5 max (5 min (((_floor max (_state get "cruise")) - (_pos select 2)) * 0.5));
                    private _wanted = _dir vectorMultiply _speed;
                    _wanted set [2, _climb];
                    _uav setVelocity (_velocity vectorAdd ((_wanted vectorDiff _velocity) vectorMultiply 0.1));
                    _uav setVectorDirAndUp [_dir, [0, 0, 1]];
                };
                _state set ["phase", "dive"];
                _state set ["since", time];
                _state set ["v0", velocity _uav];
                _diving = true;
            };
            if (!_diving) exitWith {};

            private _since = _state get "since";
            private _wanted = (vectorNormalized (_aim vectorDiff _pos)) vectorMultiply _speed;
            _uav setVelocity (vectorLinearConversion [_since, _since + DIVE_BLEND, time, _state get "v0", _wanted, true]);
        }, 0, _state] call CBA_fnc_addPerFrameHandler;
    };

    case "drop": {
        _state set ["dropHeight", [getNumber (configOf _uav >> QAVAR(dropHeight)), 25] select (getNumber (configOf _uav >> QAVAR(dropHeight)) <= 0)];
        if (_isHeli) then {
            [_uav, "MOVE", [_start select 0, _start select 1, 0]] call FUNC(waypoint);
        } else {
            // Planes keep passing over until they reach the release point
            [_uav, "LOITER", [_start select 0, _start select 1, 0], 400] call FUNC(waypoint);
        };
        [{
            params ["_state", "_handle"];
            private _uav = _state get "uav";
            if ([_state] call (_state get "over")) exitWith {
                [_state, _handle] call (_state get "finish");
            };
            private _target = _state get "target";
            private _pos = getPosASL _uav;
            private _aim = [_target, _state get "last"] call (_state get "aim");
            _state set ["last", _aim];
            private _velocity = velocity _uav;
            private _height = (_pos select 2) - (_aim select 2);
            private _fall = sqrt (2 * (_height max 0) / 9.81);
            if (_target isEqualType objNull && {!isNull _target}) then {
                _aim = _aim vectorAdd ((velocity _target) vectorMultiply _fall);
            };

            private _release = false;
            if (_uav isKindOf "Helicopter") then {
                if (_pos distance2D _aim > DROP_FINAL_RANGE && {(_state get "phase") == "approach"}) exitWith {};
                if ((_state get "phase") == "approach") then {
                    _state set ["phase", "final"];
                    _state set ["since", time];
                    _state set ["v0", _velocity];
                };
                // Hold a point above the target and come to a hover
                private _point = [_aim select 0, _aim select 1, (_aim select 2) + (_state get "dropHeight")];
                private _offset = _point vectorDiff _pos;
                private _wanted = (vectorNormalized _offset) vectorMultiply ((vectorMagnitude _offset * 0.6) min DROP_SPEED);
                private _since = _state get "since";
                _uav setVelocity (vectorLinearConversion [_since, _since + 2, time, _state get "v0", _wanted, true]);
                _release = _pos distance2D _aim < 1.5 && {abs (_offset select 2) < 5} && {vectorMagnitude _velocity < 1.5};
            } else {
                // Release when the munition will carry onto the target, heading towards it
                private _flat = [_velocity select 0, _velocity select 1, 0];
                private _toTarget = [(_aim select 0) - (_pos select 0), (_aim select 1) - (_pos select 1), 0];
                _release = vectorMagnitude _toTarget <= (vectorMagnitude _flat) * _fall + 5 && {_flat vectorDotProduct _toTarget > 0};
            };
            if (!_release) exitWith {};

            private _code = getText (configOf _uav >> QAVAR(attackRelease));
            if (_code != "") then {
                _uav call compile _code;
            } else {
                (_state get "drop") params ["_turret", "_weapon"];
                [_uav, _weapon, _turret] call BIS_fnc_fire;
            };
            [_state, _handle] call (_state get "finish");
        }, 0, _state] call CBA_fnc_addPerFrameHandler;
    };

    case "fire": {
        private _group = group _uav;
        _state set ["combatMode", combatMode _group];
        _group setCombatMode "RED";
        _group setBehaviour "COMBAT";
        if (_target isEqualType objNull) then {
            _group reveal [_target, 4];
            [_uav, "DESTROY", _target] call FUNC(waypoint);
        } else {
            // Stand off from the position, on the side it is approached from
            private _standoff = if (_isHeli) then {
                _start vectorAdd ((_start vectorFromTo getPosASL _uav) vectorMultiply FIRE_STANDOFF)
            } else { _start };
            if (_isHeli) then {
                [_uav, "MOVE", _standoff] call FUNC(waypoint);
            } else {
                [_uav, "LOITER", _start, 800] call FUNC(waypoint);
            };
        };
        _state set ["nextFire", 0];
        [{
            params ["_state", "_handle"];
            private _uav = _state get "uav";
            private _target = _state get "target";
            if (
                [_state] call (_state get "over")
                || {time - (_state get "started") > FIRE_TIMEOUT}
                || {!someAmmo _uav}
                || {_target isEqualType objNull && {!alive _target}}
            ) exitWith {
                [_state, _handle] call (_state get "finish");
            };
            if (time < (_state get "nextFire")) exitWith {};
            _state set ["nextFire", time + 3];
            private _gunners = (crew _uav) select {alive _x};
            if (_target isEqualType objNull) then {
                (group _uav) reveal [_target, 4];
                {
                    _x doTarget _target;
                    _x doFire _target;
                } forEach _gunners;
            } else {
                if (_uav distance (ASLToAGL _target) < 1500) then {
                    {
                        _x doSuppressiveFire (ASLToAGL _target);
                    } forEach _gunners;
                };
            };
        }, 0.5, _state] call CBA_fnc_addPerFrameHandler;
    };
};
