#include "..\script_component.hpp"

// Received power (dB) for the given settings over a path, see FUNC(collision) for _obstruction
params ["_f", "_mW", "_distance", "_obstruction", ["_noise", true]];

private _Lfs = -27.55 + 20 * log(_f) + 20 * log(_distance max 1);
private _Ptx = 10 * (log ((_mW)/1000)) + 30;

private _Ltx = 3;
private _Lrx = 3;

private _Lm = _obstruction * FREQ_SCALE(_f);
if (_noise) then {
    _Lm = _Lm + ((random 1) - 0.5);
};

_Ptx - _Ltx - _Lfs - _Lm - _Lrx
