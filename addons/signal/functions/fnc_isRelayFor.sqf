#include "..\script_component.hpp"

// Whether an object relays signals for a side.
// arc_relay is true for UAVs in relay mode (friendly sides) and objects relaying for anyone, or a side.

params ["_object", "_side"];

private _value = _object getVariable [QAVAR(relay), false];

if (_value isEqualType true) exitWith {
    _value && {
        !unitIsUAV _object || {isEngineOn _object && {[side group _object, _side] call BIS_fnc_sideIsFriendly}}
    }
};
if (_value isEqualType sideUnknown) exitWith {
    _value == sideUnknown || {[_value, _side] call BIS_fnc_sideIsFriendly}
};

false
