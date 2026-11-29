#include "..\script_component.hpp"

GVAR(ppResolution) ppEffectEnable false;
GVAR(ppGrain) ppEffectEnable false;
GVAR(ppColor) ppEffectEnable false;
if (GVAR(lostShown)) then {
    QGVAR(lost) cutText ["", "PLAIN", 0];
    GVAR(lostShown) = false;
};
