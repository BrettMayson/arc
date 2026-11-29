#include "..\script_component.hpp"

if (getConnectedUAV ace_player isNotEqualTo objNull) then {
    [getConnectedUAV ace_player, true]
} else {
    [vehicle ace_player, false]
} params ["_vehicle", "_isUAV"];

GVAR(vehicle) = _vehicle;
GVAR(isUAV) = _isUAV;

if (_vehicle isEqualTo ace_player) exitWith {};

// Signal
if (_isUAV) then {
    ["speed", ([_vehicle, GVAR(speedCurrentMode)] call FUNC(getSpeed)) toFixed 0] call FUNC(menu_setControlText);

    [_vehicle, "setAltitudeMode"] call GVAR(vehicleFunction);
    ["alt", ([_vehicle, GVAR(altCurrentMode)] call FUNC(getAltitude)) toFixed 0] call FUNC(menu_setControlText);

    ["signal", format ["%1%%", (100 * AVAR(currentSignal)) toFixed 0]] call FUNC(menu_setControlText);
    private _relayed = (missionNamespace getVariable [QAVAR(linkInfo), createHashMap]) getOrDefault ["route", 0] > 0;
    ["connMode", [AVAR(mode), "RLY"] select _relayed] call FUNC(menu_setControlText);
    if (AVAR(mode) == "LOS") then {
        ["connFreq", ([_vehicle getVariable [QAVAR(freq), DEFAULT_FREQ]] call FUNC(fmt_frequency))] call FUNC(menu_setControlText);
        ["connPower", ([_vehicle getVariable [QAVAR(power), DEFAULT_POWER]] call FUNC(fmt_power))] call FUNC(menu_setControlText);
    } else {
        ["connFreq", ""] call FUNC(menu_setControlText);
        ["connPower", ""] call FUNC(menu_setControlText);
    };
};

// Camera point, shown to the operator and shared with the team
GVAR(spi) = [_vehicle] call FUNC(getSPI);
private _spiLines = ["", "", ""];
if (GVAR(spi) isNotEqualTo []) then {
    if (GVAR(spiReadout)) then {
        private _fnc_line = {
            params ["_label", "_value"];
            private _pad = "";
            for "_i" from 1 to (6 - count _label) do { _pad = _pad + " "; };
            format ["%1%2%3", _label, _pad, _value]
        };
        _spiLines = [
            [LLSTRING(SPI), [GVAR(spi)] call FUNC(gridText)] call _fnc_line,
            [LLSTRING(Range), [(getPosASL _vehicle) distance GVAR(spi)] call FUNC(fmt_distance)] call _fnc_line,
            [LLSTRING(Elevation), format ["%1M", round ((GVAR(spi) select 2) + ace_common_mapAltitude)]] call _fnc_line
        ];
    };
    if (_isUAV && {CBA_missionTime > GVAR(spiSentAt) + 1}) then {
        GVAR(spiSentAt) = CBA_missionTime;
        _vehicle setVariable [QGVAR(spi), [GVAR(spi), CBA_missionTime], true];
    };
};
{
    [format ["spiLine%1", _forEachIndex], _x] call FUNC(menu_setControlText);
} forEach _spiLines;

[_vehicle] call FUNC(pfh_markers);
[_vehicle] call FUNC(pfh_waypoints);
[_vehicle] call FUNC(pfh_swarm);
[_vehicle] call FUNC(pfh_targets);
