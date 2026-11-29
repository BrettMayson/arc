#include "..\script_component.hpp"

// SNR (dB) of the best route for the given settings, and the index of that route.
// A route is only as good as its weakest hop, and a hop as its noisiest end, since control and video go both ways.

params ["_f", "_mW", "_routes"];

private _best = -1e9;
private _bestIndex = 0;
{
    private _routeSnr = 1e9;
    {
        _x params ["_path", "_rxA", "_rxB", "_extra"];
        private _received = [_f, _mW, _path, _extra] call FUNC(calc);
        private _noise = ([_rxA, _f] call FUNC(noise)) max ([_rxB, _f] call FUNC(noise));
        _routeSnr = _routeSnr min (_received - _noise);
    } forEach (_x select 0);
    if (_routeSnr > _best) then {
        _best = _routeSnr;
        _bestIndex = _forEachIndex;
    };
} forEach _routes;

[_best, _bestIndex]
