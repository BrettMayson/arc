#include "script_component.hpp"

uiNamespace setVariable [QGVAR(controls), createHashMap];

GVAR(cameraChangedEH) = ["cameraView", {
    params ["", "_new", "_old"];
    if (_old == "GUNNER") then {
        if !(isNil QGVAR(pfh)) then {
            [GVAR(pfh)] call CBA_fnc_removePerFrameHandler;
            GVAR(pfh) = nil;
        };
    };
    if (_new == "GUNNER" && {call FUNC(isISR)}) then {
        private _vehicle = getConnectedUAV ace_player;
        if (isNull _vehicle) then {
            _vehicle = vehicle ace_player;
        };
        private _function = getText (configOf _vehicle >> QAVAR(isr));
        if (_function isEqualTo "" || {isNil _function}) then {
            _function = QFUNC(vanilla);
        };
        GVAR(vehicleFunction) = compile format ["_this call %1", _function];
        [_vehicle, "setup", []] call GVAR(vehicleFunction);
        GVAR(menuStack) = [];
        // The gunner display can survive leaving the view, wipe whatever menu it still shows
        [[]] call FUNC(menu_draw);
        [{ [[]] call FUNC(menu_draw); }] call CBA_fnc_execNextFrame;
        GVAR(menuTargetOpen) = false;
        GVAR(pfh) = [FUNC(pfh)] call CBA_fnc_addPerFrameHandler;
    };
}, true] call CBA_fnc_addPlayerEventHandler;

// Any UAV the player connects to joins their swarm
["ACE_controlledUAV", {
    params ["_uav"];
    if (!isNull _uav) then {
        [_uav] call FUNC(swarm_claim);
    };
}] call CBA_fnc_addEventHandler;

// So does any UAV they deploy from a case or fire from a launcher
[QAVAR(uavDeployed), {
    params ["_uav", "_unit"];
    if (_unit isEqualTo ace_player) then {
        [_uav] call FUNC(swarm_claim);
    };
}] call CBA_fnc_addEventHandler;

[{!isNull ((findDisplay 12) displayCtrl 51)}, {
    ((findDisplay 12) displayCtrl 51) ctrlAddEventHandler ["Draw", { _this call FUNC(drawMap) }];
}] call CBA_fnc_waitUntilAndExecute;
