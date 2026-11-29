#include "..\script_component.hpp"

// Single use attack drones: attacks send one drone at a time, the other orders go to the whole swarm

params ["_command", "_arg"];

#define ALTITUDE_STEP 50
#define FEEDBACK_TIME 3

private _fnc_draw = {
    private _drones = "swarm" call FUNC(swarm_drones);
    private _status = format ["%1/%2", {[_x] call FUNC(swarm_link)} count _drones, count _drones];
    if (time < GVAR(swarmFeedback) select 1) then {
        _status = GVAR(swarmFeedback) select 0;
    };
    private _target = call FUNC(swarm_target);
    private _targetLabel = if (_target isEqualTo []) then {
        LLSTRING(Menu_Swarm_NoTarget)
    } else {
        (_target select 1) select [0, 9]
    };
    [[
        [LLSTRING(Menu_Swarm), _status],
        [LLSTRING(Menu_Swarm_Attack), _targetLabel],
        LLSTRING(Menu_Flight_Move),
        LLSTRING(Menu_Camera_Loiter),
        LLSTRING(Menu_Flight_AltitudeUp),
        LLSTRING(Menu_Flight_AltitudeDown),
        LLSTRING(Menu_Flight_Hold),
        LLSTRING(Menu_Flight_Home),
        LLSTRING(Menu_Flight_Land)
    ]] call FUNC(menu_draw);
};

private _fnc_send = {
    params ["_command", ["_arg", []]];
    ([("swarm" call FUNC(swarm_drones)), _command, _arg] call FUNC(swarm_order)) params ["_sent", "_total"];
    GVAR(swarmFeedback) = [format [LLSTRING(Menu_Swarm_SentAll), _sent, _total], time + FEEDBACK_TIME];
};

switch (_command) do {
    case "open": {
        GVAR(menuStack) pushBack ["swarm", { _this call FUNC(menu_swarm) }, []];
        [] call FUNC(menu_refresh);
        call _fnc_draw;
    };
    case "return": {
        call _fnc_draw;
    };
    case "key": {
        switch (_arg) do {
            case 1: {
                private _target = call FUNC(swarm_target);
                if (_target isEqualTo []) exitWith {};
                [[_target select 0] call FUNC(swarm_pick), _target select 0] call FUNC(swarm_attack);
            };
            case 2: {
                if (GVAR(spi) isEqualTo []) exitWith {};
                ["move", GVAR(spi)] call _fnc_send;
            };
            case 3: {
                if (GVAR(spi) isEqualTo []) exitWith {};
                ["loiter", GVAR(spi)] call _fnc_send;
            };
            case 4: { ["altitude", ALTITUDE_STEP] call _fnc_send; };
            case 5: { ["altitude", -ALTITUDE_STEP] call _fnc_send; };
            case 6: { ["hold"] call _fnc_send; };
            case 7: { ["home"] call _fnc_send; };
            case 8: { ["land"] call _fnc_send; };
        };
        call _fnc_draw;
    };
};
