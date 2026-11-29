#include "..\script_component.hpp"

/*
 * The swarm drone to send at a target: the nearest one the terminal can reach that can attack and isn't already attacking.
 *
 * Arguments:
 * 0: Target, object or position ASL
 *
 * Return Value:
 * UAV, or objNull
 */

params ["_target"];

private _pos = if (_target isEqualType objNull) then { getPosASL _target } else { _target };
private _candidates = ("swarm" call FUNC(swarm_drones)) select {
    (_x getVariable [QGVAR(attack), []]) isEqualTo []
    && {(([_x] call FUNC(attackType)) select 0) != "none"}
    && {[_x] call FUNC(swarm_link)}
};
if (_candidates isEqualTo []) exitWith { objNull };
([_candidates, [], {_x distance _pos}] call BIS_fnc_sortBy) select 0
