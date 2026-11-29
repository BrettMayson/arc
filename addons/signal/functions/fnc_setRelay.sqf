#include "..\script_component.hpp"

/*
 * Makes an object a signal relay, or turns it off. Can be called on any machine.
 * UAVs can also be put in relay mode from the ISR menu.
 *
 * Arguments:
 * 0: Object
 * 1: Enabled (default: true)
 * 2: Side it relays for, sideUnknown for any side (default: sideUnknown)
 *
 * Example:
 * [mast_1, true, west] call arc_signal_fnc_setRelay
 */

params [
    ["_object", objNull, [objNull]],
    ["_enabled", true, [true]],
    ["_side", sideUnknown, [sideUnknown]]
];

if (isNull _object) exitWith {};

if (unitIsUAV _object) exitWith {
    _object setVariable [QAVAR(relay), _enabled, true];
};

_object setVariable [QAVAR(relay), [false, _side] select _enabled, true];
if (_enabled) then {
    [QGVAR(registerRelay), [_object]] call CBA_fnc_serverEvent;
};
