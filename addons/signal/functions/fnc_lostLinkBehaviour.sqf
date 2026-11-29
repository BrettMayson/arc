#include "..\script_component.hpp"

// Lost link procedure, run where the UAV's group is local
// 0: continue, 1: hold position, 2: return home, 3: land

params ["_uav", "_behaviour"];

if (_behaviour == 0) exitWith {};

private _group = group driver _uav;
if (isNull _group) exitWith {};

_uav setVariable [QEGVAR(isr,landing), nil, true];

while {waypoints _group isNotEqualTo []} do {
    deleteWaypoint ((waypoints _group) select 0);
};

private _isAir = _uav isKindOf "Air";
private _isHeli = _uav isKindOf "Helicopter";

private _fnc_hold = {
    if (_isAir && {!_isHeli}) then {
        private _wp = _group addWaypoint [ASLToAGL getPosASL _uav, 0];
        _wp setWaypointType "LOITER";
        _wp setWaypointLoiterRadius 600;
        _group setCurrentWaypoint _wp;
    } else {
        doStop (driver _uav);
    };
};

switch (_behaviour) do {
    case 1: { call _fnc_hold; };
    case 2: {
        private _home = _uav getVariable [QAVAR(home), getPosASL _uav];
        private _wp = _group addWaypoint [ASLToAGL _home, 0];
        _wp setWaypointType "MOVE";
        _group setCurrentWaypoint _wp;
        if (_isHeli) then {
            _wp setWaypointStatements ["true", "(vehicle this) land 'LAND'"];
        } else {
            if (_isAir) then {
                _wp setWaypointType "LOITER";
                _wp setWaypointLoiterRadius 600;
            };
        };
    };
    case 3: {
        if (_isHeli) then {
            _uav land "LAND";
            _uav setVariable [QEGVAR(isr,landing), getPosASL _uav, true];
        } else {
            call _fnc_hold;
        };
    };
};
