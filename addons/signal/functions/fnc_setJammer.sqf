#include "..\script_component.hpp"

/*
 * Makes an object a radio jammer, or turns it off. Can be called on any machine.
 *
 * Arguments:
 * 0: Object
 * 1: Enabled (default: true)
 * 2: Power in watts (default: 50)
 * 3: Frequency range in MHz [min, max] (default: [400, 6000], use up to 13000 to include satellite links)
 *
 * Example:
 * [jammer_1, true, 100, [2300, 2500]] call arc_signal_fnc_setJammer
 */

params [
    ["_object", objNull, [objNull]],
    ["_enabled", true, [true]],
    ["_power", 50, [0]],
    ["_band", [400, 6000], [[]], 2]
];

if (isNull _object) exitWith {};

_object setVariable [QAVAR(jammer), [[], [_power, _band select 0, _band select 1]] select _enabled, true];
if (_enabled) then {
    [QGVAR(registerJammer), [_object]] call CBA_fnc_serverEvent;
};
