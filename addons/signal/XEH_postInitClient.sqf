#include "script_component.hpp"

GVAR(uav) = objNull;
GVAR(pfh) = -1;

private _fnc_create = {
    params ["_name", "_priority"];
    private _handle = -1;
    while {
        _handle = ppEffectCreate [_name, _priority];
        _handle < 0
    } do {
        _priority = _priority + 1;
    };
    _handle
};
GVAR(ppResolution) = ["Resolution", 2012] call _fnc_create;
GVAR(ppGrain) = ["FilmGrain", 2014] call _fnc_create;
GVAR(ppColor) = ["ColorCorrections", 1601] call _fnc_create;

["ACE_controlledUAV", {
    params ["_uav"];
    if (isNull _uav) exitWith {
        GVAR(uav) = objNull;
        if (GVAR(pfh) != -1) then {
            [GVAR(pfh)] call CBA_fnc_removePerFrameHandler;
            GVAR(pfh) = -1;
        };
        call FUNC(clearEffects);
    };
    // Changing seats in the same UAV
    if (_uav isEqualTo GVAR(uav)) exitWith {};

    // New UAV, which may be a direct switch from another one
    GVAR(uav) = _uav;
    AVAR(mode) = ["LOS", "SAT"] select (getText (configOf _uav >> QAVAR(mode)) == "SAT");
    AVAR(currentSignal) = 1;
    GVAR(skyExpiry) = 0;
    GVAR(noiseExpiry) = 0;
    GVAR(relayExpiry) = 0;
    GVAR(relayRoutes) = [];
    GVAR(fade) = 0;
    GVAR(lostSince) = -1;
    GVAR(lockedAt) = -1;
    if (GVAR(pfh) == -1) then {
        GVAR(pfh) = [{ call FUNC(pfh) }, 0.25] call CBA_fnc_addPerFrameHandler;
    };
}] call CBA_fnc_addEventHandler;

// Escape on the no signal screen gives up on the search and disconnects at once, instead of opening the pause menu
[{!isNull findDisplay 46}, {
    (findDisplay 46) displayAddEventHandler ["KeyDown", {
        params ["", "_key", "_shift", "_ctrl", "_alt"];
        if (_key != DIK_ESCAPE || {_shift || _ctrl || _alt} || {GVAR(lostSince) < 0} || {isNull GVAR(uav)}) exitWith { false };
        GVAR(lostSince) = -1;
        [GVAR(uav)] call FUNC(linkLost);
        true
    }];
}] call CBA_fnc_waitUntilAndExecute;

if (isClass (configFile >> "CfgPatches" >> "zen_custom_modules")) then {
    call FUNC(zenModules);
};
