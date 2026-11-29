#include "..\script_component.hpp"

// The player becomes the owner of a UAV they connect to, it joins their swarm

params ["_uav"];

if (isNull _uav || {(_uav getVariable [QGVAR(owner), objNull]) isEqualTo ace_player}) exitWith {};

GVAR(swarmCounter) = GVAR(swarmCounter) + 1;
_uav setVariable [QGVAR(owner), ace_player, true];
_uav setVariable [QGVAR(swarmNumber), GVAR(swarmCounter), true];
