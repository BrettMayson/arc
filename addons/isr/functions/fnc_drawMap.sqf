#include "..\script_component.hpp"

// Draws friendly UAVs' camera points on the map

params ["_map"];

if (GVAR(shareSPI) == 0) exitWith {};
if (GVAR(shareSPI) == 1 && {!([ace_player] call FUNC(hasTerminal))}) exitWith {};

if (GVAR(mapUavsExpiry) < time) then {
    GVAR(mapUavsExpiry) = time + 1;
    private _side = side group ace_player;
    GVAR(mapUavs) = allUnitsUAV select {
        alive _x && {!isNil {_x getVariable QGVAR(spi)}} && {[side group _x, _side] call BIS_fnc_sideIsFriendly}
    };
};

{
    (_x getVariable [QGVAR(spi), []]) params [["_spi", []], ["_time", -1e9]];
    if (_spi isEqualTo [] || {CBA_missionTime - _time > 15}) then { continue };
    _map drawLine [getPosASLVisual _x, _spi, [1, 0.6, 0, 0.8]];
    _map drawIcon [
        "\a3\ui_f\data\map\markers\military\destroy_ca.paa",
        [1, 0.6, 0, 1],
        _spi,
        20,
        20,
        0,
        format ["%1 %2", getText (configOf _x >> "displayName"), LLSTRING(SPI)],
        1,
        0.04,
        "RobotoCondensed",
        "right"
    ];
} forEach GVAR(mapUavs);
