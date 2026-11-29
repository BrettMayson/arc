#include "..\script_component.hpp"

/*
 * Sends one UAV to attack, and shows who went in the menu feedback.
 *
 * Arguments:
 * 0: UAV, objNull when none was available
 * 1: Target, object or position ASL
 *
 * Return Value:
 * Sent <BOOL>
 */

params ["_uav", "_target"];

#define FEEDBACK_TIME 3

if (isNull _uav || {!([_uav] call FUNC(swarm_link))}) exitWith {
    GVAR(swarmFeedback) = [LLSTRING(Menu_Swarm_NoneAvailable), time + FEEDBACK_TIME];
    false
};

[QGVAR(command), [_uav, "attack", _target]] call CBA_fnc_globalEvent;
GVAR(swarmFeedback) = [format [LLSTRING(Menu_Swarm_Sent), [_uav] call FUNC(swarm_name)], time + FEEDBACK_TIME];
true
