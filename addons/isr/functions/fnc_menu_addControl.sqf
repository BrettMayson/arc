#include "..\script_component.hpp"

params ["_id", "_control"];

private _controlsMap = uiNamespace getVariable [QGVAR(controls), createHashMap];
// Displays are recreated when the view changes, drop the controls that went with the old ones
private _controls = (_controlsMap getOrDefault [_id, []]) select {!isNull _x};
_controls pushBackUnique _control;
_controlsMap set [_id, _controls];
