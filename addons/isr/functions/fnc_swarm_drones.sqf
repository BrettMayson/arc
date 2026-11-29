#include "..\script_component.hpp"

/*
 * The player's other UAVs, in the order they joined.
 *
 * Arguments:
 * 0: Which: "all", "swarm" (single use attack drones) or "other" (default: "all")
 */

params [["_which", "all"]];

private _current = getConnectedUAV ace_player;
private _drones = allUnitsUAV select {
    alive _x
    && {_x isNotEqualTo _current}
    && {(_x getVariable [QGVAR(owner), objNull]) isEqualTo ace_player}
    && {!(_x isKindOf "StaticWeapon")}
};
switch (_which) do {
    case "swarm": { _drones = _drones select {[_x] call FUNC(swarm_isSwarm)}; };
    case "other": { _drones = _drones select {!([_x] call FUNC(swarm_isSwarm))}; };
};
[_drones, [], {_x getVariable [QGVAR(swarmNumber), 0]}] call BIS_fnc_sortBy
