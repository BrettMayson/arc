#include "..\script_component.hpp"

params ["_command", "_arg"];

private _fnc_draw = {
    [[
        LLSTRING(Menu),
        LLSTRING(Menu_Configuration),
        LLSTRING(Menu_Configuration_Targets),
        LLSTRING(Menu_Configuration_Camera),
        ["", LLSTRING(Menu_Flight)] select ([] call FUNC(canFly)),
        ["", LLSTRING(Menu_Swarm)] select (GVAR(isUAV) && {("swarm" call FUNC(swarm_drones)) isNotEqualTo []}),
        ["", LLSTRING(Menu_Drones)] select (GVAR(isUAV) && {("other" call FUNC(swarm_drones)) isNotEqualTo []})
    ]] call FUNC(menu_draw);
};

switch (_command) do {
    case "open": {
        if (_arg < 7) then {
            GVAR(menuStack) = [["main_menu", { _this call FUNC(menu_main) }, []]];
        };
        if (_arg == 0) then {
            call _fnc_draw;
        } else {
            ["key", _arg, []] call FUNC(menu_main);
        };
    };
    case "key": {
        switch (_arg) do {
            case 1: {
                ["open", "main_menu"] call FUNC(menu_configuration);
            };
            case 2: {
                ["open", "main_menu"] call FUNC(menu_targets);
            };
            case 3: {
                ["open", "main_menu"] call FUNC(menu_camera);
            };
            case 4: {
                if !([] call FUNC(canFly)) exitWith {};
                ["open", "main_menu"] call FUNC(menu_flight);
            };
            case 5: {
                if (!GVAR(isUAV) || {("swarm" call FUNC(swarm_drones)) isEqualTo []}) exitWith {};
                ["open", "main_menu"] call FUNC(menu_swarm);
            };
            case 6: {
                if (!GVAR(isUAV) || {("other" call FUNC(swarm_drones)) isEqualTo []}) exitWith {};
                ["open", "main_menu"] call FUNC(menu_drones);
            };
        };
    };
    case "return": {
        call _fnc_draw;
    };
};
