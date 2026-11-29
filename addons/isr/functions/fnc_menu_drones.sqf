#include "..\script_component.hpp"

// The player's other UAVs that aren't in the swarm, each is picked and flown on its own from the flight menu

params ["_command", "_arg", ["_state", [0]]];

#define PER_PAGE 8

private _fnc_draw = {
    params ["_page"];
    private _drones = "other" call FUNC(swarm_drones);
    private _pages = 1 max ceil (count _drones / PER_PAGE);
    _page = _page min (_pages - 1);
    _state set [0, _page];
    private _menu = [LLSTRING(Menu_Drones)];
    if (_drones isEqualTo []) then {
        _menu pushBack LLSTRING(Menu_Swarm_None);
    };
    {
        private _status = if ([_x] call FUNC(swarm_link)) then {
            [GVAR(vehicle) distance _x] call FUNC(fmt_distance)
        } else {
            LLSTRING(Swarm_NoLink)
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
        _state set [0, 0];
        GVAR(menuStack) pushBack ["drones", { _this call FUNC(menu_drones) }, _state];
        [] call FUNC(menu_refresh);
        _state call _fnc_draw;
    };
    case "return": {
        _state call _fnc_draw;
    };
    case "key": {
        private _drones = "other" call FUNC(swarm_drones);
        private _page = _state select 0;
        if (_arg == 9) exitWith {
            _state set [0, (_page + 1) % (1 max ceil (count _drones / PER_PAGE))];
            _state call _fnc_draw;
        };
        private _index = _page * PER_PAGE + _arg - 1;
        if (_arg < 1 || {_index >= count _drones}) exitWith {};
        private _uav = _drones select _index;
        if !([_uav] call FUNC(swarm_link)) exitWith {};
        ["open", "drones", [_uav]] call FUNC(menu_flight);
    };
};
