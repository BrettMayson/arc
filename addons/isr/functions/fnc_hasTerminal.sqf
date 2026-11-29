#include "..\script_component.hpp"

params ["_unit"];

(assignedItems _unit) findIf {getNumber (configFile >> "CfgWeapons" >> _x >> "ItemInfo" >> "type") == 621} != -1
