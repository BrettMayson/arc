#include "..\script_component.hpp"

/*
 * Whether a UAV belongs in the swarm: single use attack drones that are sent one at a time.
 * Every other UAV is flown on its own from the drones menu.
 *
 * The arc_swarm config property (0 or 1) decides, otherwise drones that attack by flying into the target are in the swarm.
 *
 * Arguments:
 * 0: UAV
 */

params ["_uav"];

GVAR(swarmClasses) getOrDefaultCall [typeOf _uav, {
    private _config = configOf _uav >> QAVAR(swarm);
    if (isNumber _config) then {
        getNumber _config == 1
    } else {
        getText (configOf _uav >> QAVAR(attack)) == "kamikaze"
    }
}, true]
