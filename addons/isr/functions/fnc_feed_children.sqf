#include "..\script_component.hpp"

// Friendly UAVs whose camera feed can be watched, nearest first

params ["_player"];

private _side = side group _player;
private _uavs = (allUnitsUAV select {
    alive _x && {crew _x isNotEqualTo []} && {[side group _x, _side] call BIS_fnc_sideIsFriendly}
}) apply {[_player distance _x, _x]};
_uavs sort true;

private _children = [];
{
    _x params ["_distance", "_uav"];
    _children pushBack [
        [
            format ["feed_%1", _forEachIndex],
            format ["%1 (%2)", getText (configOf _uav >> "displayName"), [_distance] call FUNC(fmt_distance)],
            getText (configOf _uav >> "picture"),
            { [_this select 2] call FUNC(feed_open) },
            { true },
            {},
            _uav
        ] call ace_interact_menu_fnc_createAction,
        [],
        _player
    ];
} forEach (_uavs select [0, 10]);

_children
