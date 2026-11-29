#include "..\script_component.hpp"

params ["_unit", "_uav"];

if (getNumber (configOf _uav >> QAVAR(singleUse)) == 1) exitWith {false};
if (getNumber (configOf _uav >> QAVAR(noBattery)) == 1) exitWith {false};

// A battery can be swapped for a fresh one while the old one still has charge
alive _uav && {QAVAR(battery) in magazines _unit}
