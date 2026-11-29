#include "..\script_component.hpp"

params ["_uav", "_operator"];

private _freq = _uav getVariable [QAVAR(freq), DEFAULT_FREQ];
private _power = _uav getVariable [QAVAR(power), DEFAULT_POWER];

// The terminal is held at wrist height
private _operatorPos = getPosASL _operator;
private _terminalHeight = (_operator selectionPosition "lwrist") select 2;
if (_terminalHeight <= 0) then { _terminalHeight = 1.3; };
_operatorPos set [2, (_operatorPos select 2) + _terminalHeight];

private _uavPos = getPosASL _uav;
_uavPos set [2, (_uavPos select 2) + 0.1]; // Antennas don't rest on the ground

private _distance = _uavPos distance _operatorPos;
private _obstruction = [_uavPos, _operatorPos] call FUNC(collision);

private _Lb = [_freq, _power, _distance, _obstruction] call FUNC(calc);
private _snr = _Lb - NOISE_FLOOR;

private _signal = 1 min (0 max (_snr / 30));

private _res = [_freq, _snr] call FUNC(effectiveRes);

// The path is returned so auto adjust can evaluate other settings without tracing it again
[_signal, _res, _distance, _obstruction]
