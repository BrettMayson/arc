#include "..\script_component.hpp"

// 8 digit grid of a position

params ["_pos"];

([_pos] call ace_common_fnc_getMapGridFromPos) params ["_easting", "_northing"];

format ["%1 %2", _easting select [0, 4], _northing select [0, 4]]
