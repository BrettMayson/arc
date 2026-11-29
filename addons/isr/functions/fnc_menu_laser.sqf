#include "..\script_component.hpp"

// ACE laser code of the vehicle's designator, each digit is 1-8

params ["_command", "_arg"];

private _fnc_digits = {
    private _code = GVAR(vehicle) getVariable ["ace_laser_code", 1111];
    (toArray str _code) apply {((_x - 48) max 1) min 8}
};

private _fnc_draw = {
    private _digits = call _fnc_digits;
    private _menu = [[LLSTRING(Menu_Laser), (_digits apply {str _x}) joinString ""]];
    {
        _menu pushBack [format [LLSTRING(Menu_Laser_Digit), _forEachIndex + 1], _x];
    } forEach _digits;
    [_menu] call FUNC(menu_draw);
};

switch (_command) do {
    case "open": {
        GVAR(menuStack) pushBack ["laser", { _this call FUNC(menu_laser) }, []];
        call _fnc_draw;
    };
    case "return": {
        call _fnc_draw;
    };
    case "key": {
        private _digits = call _fnc_digits;
        if (_arg < 1 || {_arg > count _digits}) exitWith {};
        _digits set [_arg - 1, ((_digits select (_arg - 1)) % 8) + 1];
        GVAR(vehicle) setVariable ["ace_laser_code", parseNumber ((_digits apply {str _x}) joinString ""), true];
        call _fnc_draw;
    };
};
