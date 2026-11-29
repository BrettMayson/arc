#include "..\script_component.hpp"

params ["_command", "_arg", ["_state", []]];

private _fnc_draw = {
    params ["", "_label"];
    private _feedback = ["", GVAR(swarmFeedback) select 0] select (time < GVAR(swarmFeedback) select 1);
    private _menu = [
        [_label select [0, 13], _feedback],
        LLSTRING(Menu_Configuration_Targets_LockCamera),
        ["", LLSTRING(Menu_Dispatch)] select (GVAR(isUAV) && {(call FUNC(swarm_drones)) isNotEqualTo []})
    ];
    [_menu] call FUNC(menu_draw);
};

switch (_command) do {
    case "open": {
        _state set [0, _arg#1];
        _state set [1, getText (configOf (_arg select 1) >> "displayName")];
        GVAR(menuStack) pushBack ["target", { _this call FUNC(menu_target) }, _state];
        _state call _fnc_draw;
    };
    case "return": {
        _state call _fnc_draw;
    };
    case "key": {
        switch (_arg) do {
            case 1: {
                GVAR(vehicle) setPilotCameraTarget (_state select 0);
                GVAR(vehicle) enableDirectionStabilization [true, [0]];
                GVAR(vehicle) lockCameraTo [_state select 0, [0]];
            };
            case 2: {
                if (!GVAR(isUAV) || {(call FUNC(swarm_drones)) isEqualTo []}) exitWith {};
                ["open", _state select 0] call FUNC(menu_dispatch);
            };
        };
    };
};
