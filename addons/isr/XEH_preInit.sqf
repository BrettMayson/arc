#include "script_component.hpp"
ADDON = false;
#include "XEH_PREP.hpp"

GVAR(markerIconCache) = createHashMap;
GVAR(markerColorCache) = createHashMap;

GVAR(menuStack) = [];
GVAR(spi) = [];
GVAR(spiSentAt) = -1e9;
GVAR(spiMarkers) = 0;
GVAR(spiMarker) = "";
GVAR(mapUavs) = [];
GVAR(mapUavsExpiry) = 0;
GVAR(menuTargetPerPage) = 9;

GVAR(swarmCounter) = 0;
GVAR(swarmClasses) = createHashMap;
GVAR(swarmFeedback) = ["", 0];
GVAR(swarmLinkCache) = createHashMap;

// Autopilot orders from the ISR menu
[QGVAR(command), { _this call FUNC(command) }] call CBA_fnc_addEventHandler;
[QGVAR(waypoint), {
    if (local group (_this select 0)) then {
        _this call FUNC(waypoint);
    };
}] call CBA_fnc_addEventHandler;

[
    QGVAR(shareSPI),
    "LIST",
    [LLSTRING(Setting_ShareSPI), LLSTRING(Setting_ShareSPI_Description)],
    "ARC - ISR",
    [[0, 1, 2], [LLSTRING(disabled), LLSTRING(ShareSPI_Terminal), LLSTRING(ShareSPI_Side)], 1],
    1
] call CBA_fnc_addSetting;

[
    QGVAR(spiReadout),
    "CHECKBOX",
    [LLSTRING(Setting_SPIReadout), LLSTRING(Setting_SPIReadout_Description)],
    "ARC - ISR",
    true,
    0
] call CBA_fnc_addSetting;

[
    QGVAR(showWaypoints),
    "CHECKBOX",
    [LLSTRING(Setting_ShowWaypoints), LLSTRING(Setting_ShowWaypoints_Description)],
    "ARC - ISR",
    true,
    0
] call CBA_fnc_addSetting;

[
    QGVAR(maxMarkerDistance),
    "SLIDER",
    LLSTRING(Setting_MaxMarkerDistance),
    "ARC - ISR",
    [2,15,15,0],
    1,
    {
        GVAR(maxMarkerDistance) = round _this;
        if (isNil QGVAR(pfh)) exitWith {};
        private _current = GVAR(vehicle) getVariable [QGVAR(markerMaxDistance), GVAR(maxMarkerDistance)];
        if (_current < _this) exitWith {};
        GVAR(vehicle) setVariable [QGVAR(markerMaxDistance), GVAR(maxMarkerDistance)];
        private _menu = GVAR(menuStack) select -1;
        ["draw", []] call (_menu select 1);
    }
] call CBA_fnc_addSetting;

[
    QGVAR(enableISR),
    "LIST",
    LLSTRING(Setting_enableISR),
    "ARC - ISR",
    [[0,1,2],[LLSTRING(enabled),LLSTRING(disabled),LLSTRING(uavOnly)],0],
    1
] call CBA_fnc_addSetting;

[
    QGVAR(showTargets),
    "CHECKBOX",
    [LLSTRING(Setting_ShowTargets), LLSTRING(Setting_ShowTargets_Description)],
    "ARC - ISR",
    true,
    0
] call CBA_fnc_addSetting;

private _fnc_numpad = {
    params ["_line"];
    switch (_line) do {
        case 0: { DIK_NUMPAD0 };
        case 1: { DIK_NUMPAD1 };
        case 2: { DIK_NUMPAD2 };
        case 3: { DIK_NUMPAD3 };
        case 4: { DIK_NUMPAD4 };
        case 5: { DIK_NUMPAD5 };
        case 6: { DIK_NUMPAD6 };
        case 7: { DIK_NUMPAD7 };
        case 8: { DIK_NUMPAD8 };
        case 9: { DIK_NUMPAD9 };
    };
};

for "_i" from 0 to 9 do {
    [
        "ARC - ISR",
        format [QGVAR(menuLine%1), _i],
        [format [LLSTRING(Keybind_MenuLine), _i], LLSTRING(Keybind_Back)] select (_i == 0),
        compile format ["[%1] call %2", _i, QFUNC(menu_keybind)],
        {},
        [[_i] call _fnc_numpad, [false, false, false]]
    ] call CBA_fnc_addKeybind;
};

ADDON = true;
