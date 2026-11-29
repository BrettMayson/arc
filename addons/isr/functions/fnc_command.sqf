#include "..\script_component.hpp"

// Autopilot orders from the ISR menu, raised as a global event
// Vehicle commands run where the UAV is local, waypoints where its group is local

params ["_uav", "_command", ["_arg", []]];

private _group = group _uav;
if (isNull _group) exitWith {};

if (_command == "altitude") exitWith {
    if (local _uav) then {
        _uav flyInHeight _arg;
    };
};

if (_command == "attack") exitWith {
    if (local _uav) then {
        [_uav, _arg] call FUNC(attack);
    };
};

if (!local _group) exitWith {};

private _isAir = _uav isKindOf "Air";
private _isHeli = _uav isKindOf "Helicopter";

// A new movement order replaces a pending landing or attack
if (_command in ["move", "loiter", "hold", "home", "land"]) then {
    _uav setVariable [QGVAR(landing), nil, true];
    _uav setVariable [QGVAR(attack), nil, true];
};

switch (_command) do {
    case "move": {
        [_uav, "MOVE", _arg] call FUNC(waypoint);
    };
    case "loiter": {
        _arg params ["_pos", ["_radius", 600]];
        [_uav, ["MOVE", "LOITER"] select _isAir, _pos, _radius] call FUNC(waypoint);
    };
    case "radius": {
        private _wp = [_group, currentWaypoint _group];
        if (waypointType _wp == "LOITER") then {
            _wp setWaypointLoiterRadius _arg;
        };
    };
    case "speed": {
        _group setSpeedMode _arg;
    };
    case "hold": {
        [_uav, "HOLD"] call FUNC(waypoint);
    };
    case "home": {
        [_uav, 2] call EFUNC(signal,lostLinkBehaviour);
    };
    case "land": {
        if (_isHeli) then {
            [_uav, "CLEAR"] call FUNC(waypoint);
            _uav land "LAND";
            _uav setVariable [QGVAR(landing), getPosASL _uav, true];
        };
    };
};
