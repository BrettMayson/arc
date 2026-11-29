#include "..\script_component.hpp"

// Picks which of the player's UAVs attacks a target, swarm drones first

params ["_command", "_arg", ["_state", []]];

#define PER_PAGE 8

private _fnc_drones = {
    private _drones = ("swarm" call FUNC(swarm_drones)) + ("other" call FUNC(swarm_drones));
    _drones select {(([_x] call FUNC(attackType)) select 0) != "none"}
};

private _fnc_draw = {
    params ["_target", "_page"];
    private _drones = call _fnc_drones;
    private _pages = 1 max ceil (count _drones / PER_PAGE);
    _page = _page min (_pages - 1);
    _state set [1, _page];
    private _menu = [LLSTRING(Menu_Dispatch)];
    if (_drones isEqualTo []) then {
        _menu pushBack LLSTRING(Menu_Swarm_None);
    };
    {
        private _status = switch (true) do {
            case !([_x] call FUNC(swarm_link)): { LLSTRING(Swarm_NoLink) };
            case ((_x getVariable [QGVAR(attack), []]) isNotEqualTo []): { LLSTRING(Waypoint_Attack) };
            default { [_x distance _target] call FUNC(fmt_distance) };
        };
        _menu pushBack [[_x] call FUNC(swarm_name), _status];
    } forEach (_drones select [_page * PER_PAGE, PER_PAGE]);
    if (_pages > 1) then {
        while {count _menu < 9} do { _menu pushBack ""; };
        _menu pushBack [LLSTRING(Menu_Configuration_Targets_NextPage), format ["%1/%2", _page + 1, _pages]];
    };
    [_menu, [_drones isNotEqualTo []]] call FUNC(menu_draw);
};

switch (_command) do {
    case "open": {
        _state set [0, _arg];
        _state set [1, 0];
        GVAR(menuStack) pushBack ["dispatch", { _this call FUNC(menu_dispatch) }, _state];
        [] call FUNC(menu_refresh);
        _state call _fnc_draw;
    };
    case "return": {
        _state call _fnc_draw;
    };
    case "key": {
        _state params ["_target", "_page"];
        if (!alive _target) exitWith {};
        private _drones = call _fnc_drones;
        if (_arg == 9) exitWith {
            _state set [1, (_page + 1) % (1 max ceil (count _drones / PER_PAGE))];
            _state call _fnc_draw;
        };
        private _index = _page * PER_PAGE + _arg - 1;
        if (_arg < 1 || {_index >= count _drones}) exitWith {};
        if !([_drones select _index, _target] call FUNC(swarm_attack)) exitWith {
            _state call _fnc_draw;
        };
        // Sent, back to the target
        GVAR(menuStack) deleteAt (count GVAR(menuStack) - 1);
        private _menu = GVAR(menuStack) select -1;
        ["return", ["dispatch", _state], _menu select 2] call (_menu select 1);
    };
};
