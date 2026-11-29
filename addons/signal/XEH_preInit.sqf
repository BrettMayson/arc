#include "script_component.hpp"
ADDON = false;
#include "XEH_PREP.hpp"

GVAR(nextSignalAdjust) = 0;
GVAR(noiseCache) = createHashMap;
GVAR(noiseExpiry) = 0;
GVAR(noiseFloor) = NOISE_FLOOR;
GVAR(relayRoutes) = [];
GVAR(relayExpiry) = 0;
GVAR(skyExpiry) = 0;
GVAR(skyValue) = 1;
GVAR(objectClasses) = createHashMap;
GVAR(fade) = 0;
GVAR(lostSince) = -1;
GVAR(lostStatus) = "";
GVAR(lockedAt) = -1;
GVAR(scanNext) = 0;
GVAR(scanIndex) = -1;
GVAR(lostShown) = false;

AVAR(mode) = "LOS";
AVAR(currentSignal) = 1;
AVAR(linkInfo) = createHashMap;

if (isServer) then {
    AVAR(jammers) = [];
    AVAR(relays) = [];
    [QGVAR(registerJammer), {
        params ["_object"];
        AVAR(jammers) = AVAR(jammers) select {!isNull _x && {alive _x}};
        AVAR(jammers) pushBackUnique _object;
        publicVariable QAVAR(jammers);
    }] call CBA_fnc_addEventHandler;
    [QGVAR(registerRelay), {
        params ["_object"];
        AVAR(relays) = AVAR(relays) select {!isNull _x && {alive _x}};
        AVAR(relays) pushBackUnique _object;
        publicVariable QAVAR(relays);
    }] call CBA_fnc_addEventHandler;
};

[QGVAR(lostLink), {
    params ["_uav"];
    private _group = group driver _uav;
    if (isNull _group || {!local _group}) exitWith {};
    [_uav, GVAR(lostLinkBehaviour)] call FUNC(lostLinkBehaviour);
}] call CBA_fnc_addEventHandler;

#define CATEGORY "ARC - Signal"

[QGVAR(enabled), "CHECKBOX", [LLSTRING(Setting_Enabled), LLSTRING(Setting_Enabled_Description)], CATEGORY, true, 1] call CBA_fnc_addSetting;
[QGVAR(rangeMultiplier), "SLIDER", [LLSTRING(Setting_Range), LLSTRING(Setting_Range_Description)], CATEGORY, [0.25, 4, 1, 2], 1] call CBA_fnc_addSetting;
[QGVAR(weatherMultiplier), "SLIDER", [LLSTRING(Setting_Weather), LLSTRING(Setting_Weather_Description)], CATEGORY, [0, 3, 1, 1], 1] call CBA_fnc_addSetting;
[QGVAR(ambientNoise), "SLIDER", [LLSTRING(Setting_AmbientNoise), LLSTRING(Setting_AmbientNoise_Description)], CATEGORY, [0, 30, 0, 0], 1, {
    GVAR(noiseFloor) = NOISE_FLOOR + _this;
}] call CBA_fnc_addSetting;
[QGVAR(interference), "CHECKBOX", [LLSTRING(Setting_Interference), LLSTRING(Setting_Interference_Description)], CATEGORY, true, 1] call CBA_fnc_addSetting;
[QGVAR(lostLinkTimeout), "SLIDER", [LLSTRING(Setting_LostLinkTimeout), LLSTRING(Setting_LostLinkTimeout_Description)], CATEGORY, [0, 30, 10, 1], 1] call CBA_fnc_addSetting;
[QGVAR(lostLinkBehaviour), "LIST", [LLSTRING(Setting_LostLink), LLSTRING(Setting_LostLink_Description)], CATEGORY, [
    [0, 1, 2, 3],
    [LLSTRING(LostLink_Continue), LLSTRING(LostLink_Hold), LLSTRING(LostLink_Return), LLSTRING(LostLink_Land)],
    1
], 1] call CBA_fnc_addSetting;

ADDON = true;
