#include "..\script_component.hpp"

// Zeus Enhanced modules

#define BANDS [[400, 6000], [400, 500], [850, 950], [1150, 1300], [2350, 2500], [5700, 5900], [11000, 13000], [400, 13000]]
#define BAND_NAMES ["400 MHz - 6 GHz", "433 MHz", "915 MHz", "1.2 GHz", "2.4 GHz", "5.8 GHz", LLSTRING(Zeus_BandSat), LLSTRING(Zeus_BandAll)]

["ARC", LLSTRING(Zeus_Jammer), {
    params ["", "_object"];
    if (isNull _object) exitWith {
        [LLSTRING(Zeus_NoObject)] call zen_common_fnc_showMessage;
    };
    (_object getVariable [QAVAR(jammer), []]) params [["_power", 50], ["_fMin", 400], ["_fMax", 6000]];
    private _band = (BANDS find [_fMin, _fMax]) max 0;
    [LLSTRING(Zeus_Jammer), [
        ["CHECKBOX", LLSTRING(Zeus_Enabled), true],
        ["SLIDER", LLSTRING(Zeus_JammerPower), [1, 500, _power, 0]],
        ["COMBO", LLSTRING(Zeus_JammerBand), [BANDS, BAND_NAMES, _band]]
    ], {
        params ["_values", "_object"];
        _values params ["_enabled", "_power", "_band"];
        [_object, _enabled, round _power, _band] call FUNC(setJammer);
    }, {}, _object] call zen_dialog_fnc_create;
}, "\a3\ui_f\data\igui\cfg\simpletasks\types\radio_ca.paa"] call zen_custom_modules_fnc_register;

["ARC", LLSTRING(Zeus_Relay), {
    params ["", "_object"];
    if (isNull _object) exitWith {
        [LLSTRING(Zeus_NoObject)] call zen_common_fnc_showMessage;
    };
    [LLSTRING(Zeus_Relay), [
        ["CHECKBOX", LLSTRING(Zeus_Enabled), true],
        ["COMBO", LLSTRING(Zeus_RelaySide), [
            [sideUnknown, west, east, independent],
            [LLSTRING(Zeus_AnySide), localize "STR_WEST", localize "STR_EAST", localize "STR_GUERRILA"],
            0
        ]]
    ], {
        params ["_values", "_object"];
        _values params ["_enabled", "_side"];
        [_object, _enabled, _side] call FUNC(setRelay);
    }, {}, _object] call zen_dialog_fnc_create;
}, "\a3\ui_f\data\igui\cfg\simpletasks\types\radio_ca.paa"] call zen_custom_modules_fnc_register;

["ARC", LLSTRING(Zeus_Recharge), {
    params ["", "_object"];
    if (isNull _object || {!unitIsUAV _object}) exitWith {
        [LLSTRING(Zeus_NoUAV)] call zen_common_fnc_showMessage;
    };
    [_object, 1] remoteExec ["setFuel", _object];
}, "\z\ace\addons\logistics_uavbattery\ui\UAV_battery_ca.paa"] call zen_custom_modules_fnc_register;
