#include "script_component.hpp"
ADDON = false;
#include "XEH_PREP.hpp"
ADDON = true;

GVAR(chargeProgress) = 0;

[
    QGVAR(chargeRate),
    "SLIDER",
    [LLSTRING(Setting_ChargeRate), LLSTRING(Setting_ChargeRate_Description)],
    "ARC - Batteries",
    [0, 60, 10, 0],
    1
] call CBA_fnc_addSetting;
