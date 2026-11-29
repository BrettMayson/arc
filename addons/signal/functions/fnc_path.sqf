#include "..\script_component.hpp"

// Traces a radio path and returns its frequency independent geometry, see FUNC(pathLoss) for the losses.
// Positions are ASL, up to two objects can be ignored (the antennas' own vehicles).
// Tracing objects can be skipped for cheaper paths, such as interference sources.

params ["_from", "_to", ["_ignore", []], ["_traceObjects", true]];
_ignore params [["_ignore1", objNull], ["_ignore2", objNull]];

private _distance = (_from distance _to) max 1;
private _samples = (ceil (_distance / PROFILE_STEP)) min PROFILE_MAX_SAMPLES max 2;
private _delta = _to vectorDiff _from;

// Terrain profile, water counts as the surface
private _profile = [];
private _terrainSum = ((getTerrainHeightASL _from) max 0) + ((getTerrainHeightASL _to) max 0);
for "_i" from 1 to (_samples - 1) do {
    private _t = _i / _samples;
    private _height = (getTerrainHeightASL (_from vectorAdd (_delta vectorMultiply _t))) max 0;
    _terrainSum = _terrainSum + _height;
    _profile pushBack [_t * _distance, _height];
};

// Antenna heights above the average terrain, an operator on a hilltop overlooking a valley is effectively high up
private _meanTerrain = _terrainSum / (_samples + 1);
private _hTx = ((_from select 2) - _meanTerrain) max 1;
private _hRx = ((_to select 2) - _meanTerrain) max 1;

// Strongest diffraction edge between two points, as a frequency independent factor g.
// The Fresnel-Kirchhoff parameter for a frequency is then v = g * sqrt(2 / wavelength)
private _fnc_edge = {
    params ["_a", "_b", "_iStart", "_iEnd"];
    _a params ["_dA", "_hA"];
    _b params ["_dB", "_hB"];
    private _best = [-1e9, -1];
    for "_i" from _iStart to _iEnd do {
        (_profile select _i) params ["_d", "_h"];
        private _d1 = _d - _dA;
        private _d2 = _dB - _d;
        if (_d1 > 0 && {_d2 > 0}) then {
            private _clearance = _h - (_hA + (_hB - _hA) * _d1 / (_dB - _dA));
            private _g = _clearance * sqrt (1 / _d1 + 1 / _d2);
            if (_g > (_best select 0)) then {
                _best = [_g, _i];
            };
        };
    };
    _best
};

// Deygout method, the main edge plus the strongest edge either side of it when line of sight is blocked
private _edges = [];
private _last = count _profile - 1;
if (_last >= 0) then {
    private _start = [0, _from select 2];
    private _end = [_distance, _to select 2];
    ([_start, _end, 0, _last] call _fnc_edge) params ["_g", "_index"];
    if (_index == -1) exitWith {};
    _edges pushBack _g;
    if (_g <= 0) exitWith {};
    private _top = _profile select _index;
    if (_index > 0) then {
        _edges pushBack (([_start, _top, 0, _index - 1] call _fnc_edge) select 0);
    };
    if (_index < _last) then {
        _edges pushBack (([_top, _end, _index + 1, _last] call _fnc_edge) select 0);
    };
};

// Objects along the path
private _foliage = 0;
private _buildings = 0;
private _obstacles = 0;
if (_traceObjects) then {
    private _seen = [];
    private _segments = ceil (_distance / RAY_SEGMENT);
    for "_s" from 0 to (_segments - 1) do {
        private _a = _from vectorAdd (_delta vectorMultiply (_s / _segments));
        private _b = _from vectorAdd (_delta vectorMultiply ((_s + 1) / _segments));
        {
            _x params ["", "", "_object", "_parent"];
            if (!isNull _parent) then { _object = _parent; };
            if (isNull _object || {_object in _seen}) then { continue };
            _seen pushBack _object;
            switch ([_object] call FUNC(classifyObject)) do {
                case "tree": { _foliage = _foliage + 5; };
                case "bush": { _foliage = _foliage + 2; };
                case "building";
                case "rock": { _buildings = _buildings + 1; };
                case "wall": { _obstacles = _obstacles + 3; };
                case "vehicle": { _obstacles = _obstacles + 6; };
                default { _obstacles = _obstacles + 1; };
            };
        } forEach lineIntersectsSurfaces [_a, _b, _ignore1, _ignore2, true, 64, "VIEW", "FIRE", true];
    };
};

createHashMapFromArray [
    ["distance", _distance],
    ["hTx", _hTx],
    ["hRx", _hRx],
    ["edges", _edges],
    ["foliage", _foliage],
    ["buildings", _buildings],
    ["obstacles", _obstacles]
]
