#include "..\script_component.hpp"

if (!isNil QGVAR(feedPfh)) then {
    [GVAR(feedPfh)] call CBA_fnc_removePerFrameHandler;
    GVAR(feedPfh) = nil;
};
if (!isNil QGVAR(feedCamera) && {!isNull GVAR(feedCamera)}) then {
    GVAR(feedCamera) cameraEffect ["Terminate", "Back", QGVAR(feedRT)];
    camDestroy GVAR(feedCamera);
};
GVAR(feedCamera) = objNull;
