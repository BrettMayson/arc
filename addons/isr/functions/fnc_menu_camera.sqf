#include "..\script_component.hpp"

params ["_command", "_arg", ["_state", []]];

private _fnc_draw = {
    private _menu = [
        LLSTRING(Menu_Configuration_Camera),
        LLSTRING(Menu_Configuration_Camera_Move),
        LLSTRING(Menu_Configuration_Camera_Lock),
        LLSTRING(Menu_Configuration_Camera_Unlock),
        LLSTRING(Menu_Camera_MarkSPI),
        ["", LLSTRING(Menu_Camera_Loiter)] select (GVAR(isUAV) && {unitIsUAV GVAR(vehicle)} && {!(GVAR(vehicle) isKindOf "StaticWeapon")}),
        ["", LLSTRING(Menu_Laser)] select ([GVAR(vehicle)] call FUNC(hasLaser))
    ];
    [_menu] call FUNC(menu_draw);
};

switch (_command) do {
    case "open": {
        _state set [0, ""];
        GVAR(menuStack) pushBack ["camera", { _this call FUNC(menu_camera) }, _state];
        call _fnc_draw;
    };
    case "return": {
        _arg params ["_from", "_ret"];
        private _mode = _state select 0;
        if (_mode in ["move to grid", "lock to grid"] && _from == "grid" && _ret isNotEqualTo [] && {(_ret select 0) != 0}) then {
            private _pos = (_ret select 1 call BIS_fnc_gridToPos) select 0;
            _pos set [2, getTerrainHeightASL _pos];
            GVAR(vehicle) enableDirectionStabilization [true, [0]];
            // Move: the lock is released as soon as the operator moves the camera
            GVAR(vehicle) lockCameraTo [_pos, [0], _mode == "move to grid"];
        };
        _state set [0, ""];
        call _fnc_draw;
    };
    case "key": {
        switch (_arg) do {
            case 1: {
                _state set [0, "move to grid"];
                ["open", "camera"] call FUNC(menu_grid);
            };
            case 2: {
                _state set [0, "lock to grid"];
                ["open", "camera"] call FUNC(menu_grid);
            };
            case 3: {
                GVAR(vehicle) lockCameraTo [objNull, [0]];
            };
            case 4: {
                call FUNC(markSPI);
            };
            case 5: {
                if (GVAR(spi) isEqualTo [] || {!unitIsUAV GVAR(vehicle)} || {GVAR(vehicle) isKindOf "StaticWeapon"}) exitWith {};
                private _radius = GVAR(vehicle) getVariable [QGVAR(loiterRadius), [600, 200] select (GVAR(vehicle) isKindOf "Helicopter")];
                [QGVAR(command), [GVAR(vehicle), "loiter", [GVAR(spi), _radius]]] call CBA_fnc_globalEvent;
            };
            case 6: {
                if !([GVAR(vehicle)] call FUNC(hasLaser)) exitWith {};
                ["open", "camera"] call FUNC(menu_laser);
            };
        };
    };
};
