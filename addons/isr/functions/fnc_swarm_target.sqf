#include "..\script_component.hpp"

// The target for a swarm attack: the object the camera is tracking, otherwise the SPI
// Returns [object or position ASL, label] or []

private _vehicle = GVAR(vehicle);
if (isNull _vehicle) exitWith { [] };

private _fnc_label = {
    params ["_object"];
    private _name = toUpper getText (configOf _object >> "displayName");
    [_name, LLSTRING(Target)] select (_name == "")
};

private _locked = _vehicle lockedCameraTo [0];
if (!isNil "_locked" && {_locked isEqualType objNull} && {!isNull _locked}) exitWith {
    [_locked, [_locked] call _fnc_label]
};

if (hasPilotCamera _vehicle) then {
    (getPilotCameraTarget _vehicle) params ["_tracking", "", "_object"];
    if (_tracking && {!isNull _object}) then {
        _locked = _object;
    };
};
if (!isNil "_locked" && {_locked isEqualType objNull} && {!isNull _locked}) exitWith {
    [_locked, [_locked] call _fnc_label]
};

if (GVAR(spi) isEqualTo []) exitWith { [] };
[GVAR(spi), LLSTRING(SPI)]
