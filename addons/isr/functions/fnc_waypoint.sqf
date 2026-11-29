#include "..\script_component.hpp"

/*
 * Replaces a UAV's waypoints, on the machine where its group is local.
 * Can be called anywhere, it is forwarded when the group is remote.
 *
 * Arguments:
 * 0: UAV
 * 1: Type: "MOVE", "LOITER", "DESTROY", "HOLD" or "CLEAR"
 * 2: Position ASL, or the object to destroy (default: [])
 * 3: Loiter radius (default: 600)
 */

params ["_uav", "_type", ["_target", []], ["_radius", 600]];

private _group = group _uav;
if (isNull _group) exitWith {};

if (!local _group) exitWith {
    [QGVAR(waypoint), _this] call CBA_fnc_globalEvent;
};

if (_type == "HOLD") exitWith {
    [_uav, 1] call EFUNC(signal,lostLinkBehaviour);
};

// Release any unit order (doStop, doMove) so the crew follows the group's waypoints again
{ _x doFollow leader _group } forEach units _group;

while {waypoints _group isNotEqualTo []} do {
    deleteWaypoint ((waypoints _group) select 0);
};

if (_type == "CLEAR") exitWith {};

private _pos = if (_target isEqualType objNull) then { getPosASL _target } else { _target };
private _wp = _group addWaypoint [ASLToAGL _pos, 0];
_wp setWaypointType _type;
switch (_type) do {
    case "LOITER": {
        _wp setWaypointLoiterRadius _radius;
    };
    case "DESTROY": {
        if (_target isEqualType objNull) then {
            _wp waypointAttachVehicle _target;
        };
    };
};
_group setCurrentWaypoint _wp;
