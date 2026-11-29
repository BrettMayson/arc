#include "..\script_component.hpp"

// Live details of the link, only what the radio itself can measure: received power, SNR, noise and route

params ["_command", "_arg"];

private _fnc_db = {
    params ["_value"];
    format ["%1 DB", round _value]
};

private _fnc_draw = {
    private _info = missionNamespace getVariable [QAVAR(linkInfo), createHashMap];
    if (count _info == 0) exitWith {
        [[LLSTRING(Menu_Link), LLSTRING(Menu_Link_NoData)], [false]] call FUNC(menu_draw);
    };
    private _snr = _info getOrDefault ["liveSnr", _info get "snr"];
    private _noise = _info get "noise";
    private _menu = [
        LLSTRING(Menu_Link),
        [LLSTRING(Menu_Link_RSSI), format ["%1 DBM", round (_snr + _noise)]],
        [LLSTRING(Menu_Link_SNR), [_snr] call _fnc_db],
        [LLSTRING(Menu_Link_Noise), format ["%1 DBM", round _noise]]
    ];
    if (!(_info get "sat")) then {
        _menu pushBack [LLSTRING(Menu_Link_Route), toUpper (_info get "label")];
    };
    while {count _menu < 9} do {
        _menu pushBack "";
    };
    _menu pushBack [LLSTRING(Menu_Link_Video), format ["%1P", _info getOrDefault ["res", 0]]];
    [_menu, [false]] call FUNC(menu_draw);
};

switch (_command) do {
    case "open": {
        GVAR(menuStack) pushBack ["link", { _this call FUNC(menu_link) }, []];
        GVAR(linkRefresh) = [{
            if (GVAR(menuStack) isEqualTo [] || {((GVAR(menuStack) select -1) select 0) != "link"}) exitWith {
                [_this select 1] call CBA_fnc_removePerFrameHandler;
                GVAR(linkRefresh) = nil;
            };
            ["return", ""] call FUNC(menu_link);
        }, 0.25] call CBA_fnc_addPerFrameHandler;
        call _fnc_draw;
    };
    case "return": {
        call _fnc_draw;
    };
};
