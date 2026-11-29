#include "..\script_component.hpp"

// Video resolution a link can carry. The data rate comes from the channel bandwidth and SNR (Shannon capacity),
// higher bands have wider channels, and the transmitter has a maximum resolution for its band.

params ["_freq", "_snr", ["_bandwidth", -1]];

if (_bandwidth < 0) then {
    // MHz of video channel per band
    private _table = [[433, 0.25], [915, 1], [1200, 2], [2400, 4], [5800, 8]];
    private _f = (_freq max 433) min 5800;
    private _lower = _table select 0;
    private _upper = _table select -1;
    {
        if ((_x select 0) >= _f) exitWith { _upper = _x; };
        _lower = _x;
    } forEach _table;
    _bandwidth = if ((_upper select 0) == (_lower select 0)) then {
        _lower select 1
    } else {
        linearConversion [_lower select 0, _upper select 0, _f, _lower select 1, _upper select 1]
    };
};

// Mbps
private _capacity = _bandwidth * (log (1 + (10 ^ (_snr / 10)) / SNR_GAP) / log 2);

private _res = 160;
{
    _x params ["_lines", "_rate"];
    if (_capacity >= _rate) exitWith { _res = _lines; };
} forEach [[1080, 5], [720, 2.5], [480, 1.2], [360, 0.7], [240, 0.35]];

_res min ([_freq] call FUNC(maxRes))
