#include "..\script_component.hpp"

// Autopilot orders from the ISR menu, raised as a global event
// Vehicle commands run where the UAV is local, waypoints where its group is local

params ["_uav", "_command", ["_arg", []]];

private _group = group driver _uav;
if (isNull _group) exitWith {};

if (_command == "altitude") exitWith {
    if (local _uav) then {
        _uav flyInHeight _arg;
    };
};

if (!local _group) exitWith {};

// Any new order replaces a pending landing
_uav setVariable [QGVAR(landing), nil, true];

private _isAir = _uav isKindOf "Air";
private _isHeli = _uav isKindOf "Helicopter";

private _fnc_clear = {
    while {waypoints _group isNotEqualTo []} do {
        deleteWaypoint ((waypoints _group) select 0);
    };
};

switch (_command) do {
    case "move": {
        call _fnc_clear;
        private _wp = _group addWaypoint [ASLToAGL _arg, 0];
        _wp setWaypointType "MOVE";
        _group setCurrentWaypoint _wp;
    };
    case "loiter": {
        _arg params ["_pos", ["_radius", 600]];
        call _fnc_clear;
        private _wp = _group addWaypoint [ASLToAGL _pos, 0];
        if (_isAir) then {
            _wp setWaypointType "LOITER";
            _wp setWaypointLoiterRadius _radius;
        } else {
            _wp setWaypointType "MOVE";
        };
        _group setCurrentWaypoint _wp;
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
        [_uav, 1] call EFUNC(signal,lostLinkBehaviour);
    };
    case "home": {
        [_uav, 2] call EFUNC(signal,lostLinkBehaviour);
    };
    case "land": {
        if (_isHeli) then {
            call _fnc_clear;
            _uav land "LAND";
            _uav setVariable [QGVAR(landing), getPosASL _uav, true];
        };
    };
};
