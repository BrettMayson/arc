#include "..\script_component.hpp"

// Total loss (dB) of a path from FUNC(path) at a frequency (MHz).
// With _breakdown, returns [total, hashmap of each loss] instead.

params ["_f", "_path", ["_breakdown", false]];

private _distance = _path get "distance";
private _wavelength = 299.792458 / _f;

// Free space, or the plane earth model when the antennas are low and the ground reflection cancels the signal
private _fspl = -27.55 + 20 * log _f + 20 * log _distance;
private _planeEarth = 40 * log _distance - 20 * log ((_path get "hTx") * (_path get "hRx"));
private _spreading = _fspl max _planeEarth;

// Knife edge diffraction over terrain (ITU-R P.526), lower frequencies bend over ridges better
private _vFactor = sqrt (2 / _wavelength);
private _diffraction = 0;
{
    private _v = _x * _vFactor;
    if (_v > -0.78) then {
        _diffraction = _diffraction + 6.9 + 20 * log (sqrt ((_v - 0.1) ^ 2 + 1) + _v - 0.1);
    };
} forEach (_path get "edges");
_diffraction = _diffraction min MAX_DIFFRACTION;

private _weather = rain * GVAR(weatherMultiplier);

// Vegetation (ITU-R P.833), wet foliage absorbs more
private _foliage = (_path get "foliage") min 400;
private _vegetation = if (_foliage > 0) then {
    0.2 * (_f ^ 0.3) * (_foliage ^ 0.6) * (1 + 0.5 * _weather)
} else {
    0
};

// Building penetration, saturating as the signal starts to arrive over rooftops instead
private _buildings = (_path get "buildings") * (10 + 7 * log (_f / 433));
_buildings = BUILDING_LOSS_CAP * (1 - exp (-_buildings / BUILDING_LOSS_CAP));

private _obstacles = _path get "obstacles";

// Rain attenuation, exaggerated for gameplay, real attenuation below 6 GHz is tiny
private _rain = _weather * 0.08 * ((_f / 1000) ^ 1.5) * (_distance / 1000);

private _total = _spreading + _diffraction + _vegetation + _buildings + _obstacles + _rain;

if (!_breakdown) exitWith { _total };

[_total, createHashMapFromArray [
    ["spreading", _spreading],
    ["diffraction", _diffraction],
    ["vegetation", _vegetation],
    ["buildings", _buildings],
    ["obstacles", _obstacles],
    ["rain", _rain]
]]
