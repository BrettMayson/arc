#include "..\script_component.hpp"

params ["_command", "_arg"];

private _fnc_draw = {
    private _menu = [
        LLSTRING(Menu_Configuration),
        [LLSTRING(Menu_Configuration_Speed), GVAR(speedCurrentMode)],
        [LLSTRING(Menu_Configuration_Altitude), GVAR(altCurrentMode)],
        LLSTRING(Menu_Configuration_Markers),
        [LLSTRING(Menu_Configuration_SPI), [GVAR(spiReadout)] call FUNC(fmt_onoff)],
        [LLSTRING(Menu_Configuration_Waypoints), [GVAR(showWaypoints)] call FUNC(fmt_onoff)]
    ];
    if (GVAR(isUAV)) then {
        _menu pushBack LLSTRING(Menu_Configuration_Power);
        _menu pushBack LLSTRING(Menu_Link);
    };
    [_menu] call FUNC(menu_draw);
};

switch (_command) do {
    case "open": {
        GVAR(menuStack) pushBack ["configuration", { _this call FUNC(menu_configuration) }, []];
        call _fnc_draw;
    };
    case "return": {
        call _fnc_draw;
    };
    case "key": {
        switch (_arg) do {
            case 1: {
                if (GVAR(speedCurrentMode) == "KM/H") then {
                    GVAR(speedCurrentMode) = "M/S";
                } else {
                    GVAR(speedCurrentMode) = "KM/H";
                };
                [objNull, "setSpeedMode"] call GVAR(vehicleFunction);
                call _fnc_draw;
            };
            case 2: {
                if (GVAR(altCurrentMode) == "ASL") then {
                    GVAR(altCurrentMode) = "AGL";
                } else {
                    GVAR(altCurrentMode) = "ASL";
                };
                [objNull, "setAltitudeMode"] call GVAR(vehicleFunction);
                call _fnc_draw;
            };
            case 3: {
                ["open", "configuration"] call FUNC(menu_markers);
            };
            case 4: {
                GVAR(spiReadout) = !GVAR(spiReadout);
                call _fnc_draw;
            };
            case 5: {
                GVAR(showWaypoints) = !GVAR(showWaypoints);
                call _fnc_draw;
            };
            case 6: {
                if (!GVAR(isUAV)) exitWith {};
                ["open", "configuration"] call FUNC(menu_power);
            };
            case 7: {
                if (!GVAR(isUAV)) exitWith {};
                ["open", "configuration"] call FUNC(menu_link);
            };
        };
    };
};
