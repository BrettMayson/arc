#include "..\script_component.hpp"

// Autopilot orders for the gunner while nobody is connected to the driver seat,
// or for another of the player's UAVs picked from the drones menu

params ["_command", "_arg", ["_state", []]];

#define ALTITUDE_STEP 50
#define ALTITUDE_MIN 50
#define ALTITUDE_MAX 3000
#define LOITER_RADII [200, 400, 600, 1000, 1500]
#define SPEED_MODES ["LIMITED", "NORMAL", "FULL"]

if (_command == "open") then {
    _state = [_state param [0, GVAR(vehicle)]];
};
private _uav = _state select 0;
private _remote = _uav isNotEqualTo GVAR(vehicle);
private _isAir = _uav isKindOf "Air";
private _isHeli = _uav isKindOf "Helicopter";

private _fnc_radius = {
    _uav getVariable [QGVAR(loiterRadius), [600, 200] select _isHeli]
};
private _fnc_altitude = {
    _uav getVariable [QGVAR(flyHeight), ALTITUDE_STEP * round (((getPos _uav) select 2) / ALTITUDE_STEP)]
};
private _fnc_speed = {
    _uav getVariable [QGVAR(speedMode), "NORMAL"]
};

private _fnc_draw = {
    private _speedNames = [LLSTRING(Menu_Flight_Speed_Limited), LLSTRING(Menu_Flight_Speed_Normal), LLSTRING(Menu_Flight_Speed_Full)];
    private _menu = [
        [LLSTRING(Menu_Flight), ["", [_uav] call FUNC(swarm_name)] select _remote],
        LLSTRING(Menu_Flight_Move),
        LLSTRING(Menu_Camera_Loiter),
        [["", ""], [LLSTRING(Menu_Flight_Radius), format ["%1M", call _fnc_radius]]] select _isAir,
        [["", ""], [LLSTRING(Menu_Flight_AltitudeUp), format ["%1M", call _fnc_altitude]]] select _isAir,
        ["", LLSTRING(Menu_Flight_AltitudeDown)] select _isAir,
        [LLSTRING(Menu_Flight_Speed), _speedNames select ((SPEED_MODES find (call _fnc_speed)) max 0)],
        LLSTRING(Menu_Flight_Hold),
        LLSTRING(Menu_Flight_Home),
        ["", LLSTRING(Menu_Flight_Land)] select _isHeli
    ];
    [_menu] call FUNC(menu_draw);
};

switch (_command) do {
    case "open": {
        GVAR(menuStack) pushBack ["flight", { _this call FUNC(menu_flight) }, _state];
        call _fnc_draw;
    };
    case "return": {
        call _fnc_draw;
    };
    case "key": {
        // Someone took the driver seat, the autopilot is no longer ours to command
        if !([_uav] call FUNC(canFly)) exitWith {};
        if (_remote && {!alive _uav || {!([_uav] call FUNC(swarm_link))}}) exitWith {};
        switch (_arg) do {
            case 1: {
                if (GVAR(spi) isEqualTo []) exitWith {};
                [QGVAR(command), [_uav, "move", GVAR(spi)]] call CBA_fnc_globalEvent;
            };
            case 2: {
                if (GVAR(spi) isEqualTo []) exitWith {};
                [QGVAR(command), [_uav, "loiter", [GVAR(spi), call _fnc_radius]]] call CBA_fnc_globalEvent;
            };
            case 3: {
                if (!_isAir) exitWith {};
                private _radii = LOITER_RADII;
                private _radius = _radii select (((_radii find (call _fnc_radius)) + 1) % count _radii);
                _uav setVariable [QGVAR(loiterRadius), _radius, true];
                [QGVAR(command), [_uav, "radius", _radius]] call CBA_fnc_globalEvent;
            };
            case 4;
            case 5: {
                if (!_isAir) exitWith {};
                private _step = [-ALTITUDE_STEP, ALTITUDE_STEP] select (_arg == 4);
                private _altitude = ALTITUDE_MIN max (ALTITUDE_MAX min ((call _fnc_altitude) + _step));
                _uav setVariable [QGVAR(flyHeight), _altitude, true];
                [QGVAR(command), [_uav, "altitude", _altitude]] call CBA_fnc_globalEvent;
            };
            case 6: {
                private _modes = SPEED_MODES;
                private _mode = _modes select (((_modes find (call _fnc_speed)) + 1) % count _modes);
                _uav setVariable [QGVAR(speedMode), _mode, true];
                [QGVAR(command), [_uav, "speed", _mode]] call CBA_fnc_globalEvent;
            };
            case 7: {
                [QGVAR(command), [_uav, "hold"]] call CBA_fnc_globalEvent;
            };
            case 8: {
                [QGVAR(command), [_uav, "home"]] call CBA_fnc_globalEvent;
            };
            case 9: {
                if (!_isHeli) exitWith {};
                [QGVAR(command), [_uav, "land"]] call CBA_fnc_globalEvent;
            };
        };
        call _fnc_draw;
    };
};
