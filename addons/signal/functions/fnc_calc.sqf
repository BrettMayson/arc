#include "..\script_component.hpp"

// Received power (dBm) over a path from FUNC(path), with extra losses (dB) such as the operator's vehicle

params ["_f", "_mW", "_path", ["_extra", 0]];

private _ptx = 10 * log _mW;
private _rangeBonus = 20 * log GVAR(rangeMultiplier);

_ptx - ANTENNA_LOSS + _rangeBonus - ([_f, _path] call FUNC(pathLoss)) - _extra
