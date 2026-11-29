#include "..\script_component.hpp"

params ["_vehicle"];

((weapons _vehicle) + (_vehicle weaponsTurret [0])) findIf {
    _x isKindOf ["Laserdesignator_mounted", configFile >> "CfgWeapons"]
} != -1
