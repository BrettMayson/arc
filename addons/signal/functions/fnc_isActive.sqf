#include "..\script_component.hpp"

/*
 * Whether a jammer or relay object is in the world and working: not destroyed or deleted,
 * not hidden (ACE cargo hides loaded items) and not stashed under the ground.
 *
 * Arguments:
 * 0: Object
 *
 * Return Value:
 * Active <BOOL>
 */

params ["_object"];

!isNull _object
&& {alive _object}
&& {!isObjectHidden _object}
&& {((getPosATL _object) select 2) > -5}
