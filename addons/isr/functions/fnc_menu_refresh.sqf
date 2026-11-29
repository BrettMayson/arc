#include "..\script_component.hpp"

// Redraws the swarm and drone menus while one of them is open, so links and distances stay current

if (!isNil QGVAR(menuRefresh)) exitWith {};

GVAR(menuRefresh) = [{
    if (GVAR(menuStack) isEqualTo [] || {!(((GVAR(menuStack) select -1) select 0) in ["swarm", "drones", "dispatch"])}) exitWith {
        [_this select 1] call CBA_fnc_removePerFrameHandler;
        GVAR(menuRefresh) = nil;
    };
    private _menu = GVAR(menuStack) select -1;
    ["return", "", _menu select 2] call (_menu select 1);
}, 0.5] call CBA_fnc_addPerFrameHandler;
