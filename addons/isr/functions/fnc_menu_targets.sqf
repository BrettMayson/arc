#include "..\script_component.hpp"

// Sensor targets, nearest first. With more than 9 targets, line 9 cycles through the pages.

params ["_command", "_arg"];

private _fnc_pages = {
    private _count = count GVAR(currentTargets);
    GVAR(menuTargetPerPage) = [9, 8] select (_count > 9);
    1 max ceil (_count / GVAR(menuTargetPerPage))
};

private _fnc_draw = {
    private _pages = call _fnc_pages;
    private _menu = [LLSTRING(Menu_Configuration_Targets)];
    private _origin = getPosASL GVAR(vehicle);
    for "_i" from 0 to (GVAR(menuTargetPerPage) - 1) do {
        private _index = GVAR(menuTargetPage) * GVAR(menuTargetPerPage) + _i;
        if (_index >= count GVAR(currentTargets)) then { break };
        private _target = GVAR(currentTargets) select _index;
        _menu pushBack [
            (getText (configOf _target >> "displayName")) select [0, 13],
            [_origin distance getPosASL _target] call FUNC(fmt_distance)
        ];
    };
    if (_pages > 1) then {
        while {count _menu < 9} do {
            _menu pushBack "";
        };
        _menu pushBack [LLSTRING(Menu_Configuration_Targets_NextPage), format ["%1/%2", GVAR(menuTargetPage) + 1, _pages]];
    };
    [_menu] call FUNC(menu_draw);
};

switch (_command) do {
    case "open": {
        GVAR(menuStack) pushBack ["targets", { _this call FUNC(menu_targets) }, []];
        if (_arg == "main_menu") then {
            GVAR(menuTargetOpen) = true;
        };
        GVAR(menuTargetPage) = 0;
        private _origin = getPosASL GVAR(vehicle);
        private _targets = [];
        {
            if ((_x select 3) isNotEqualTo []) then {
                _targets pushBack [_origin distance getPosASL (_x select 0), _x select 0];
            };
        } forEach (getSensorTargets GVAR(vehicle));
        _targets sort true;
        GVAR(currentTargets) = _targets apply {_x select 1};
        call _fnc_draw;
    };
    case "close": {
        GVAR(menuTargetOpen) = false;
    };
    case "return": {
        GVAR(menuTargetOpen) = true;
        call _fnc_draw;
    };
    case "key": {
        private _pages = call _fnc_pages;
        if (_arg == 9 && {_pages > 1}) exitWith {
            GVAR(menuTargetPage) = (GVAR(menuTargetPage) + 1) % _pages;
            call _fnc_draw;
        };
        private _index = GVAR(menuTargetPage) * GVAR(menuTargetPerPage) + (_arg - 1);
        if (_arg < 1 || {_arg > GVAR(menuTargetPerPage)} || {_index >= count GVAR(currentTargets)}) exitWith {};
        private _target = GVAR(currentTargets) select _index;
        GVAR(menuTargetOpen) = false;
        ["open", ["targets", _target]] call FUNC(menu_target);
    };
};
