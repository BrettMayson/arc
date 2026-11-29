#include "..\script_component.hpp"

// Returns the obstruction loss (dB) between two positions, before frequency scaling.
// The path doesn't depend on frequency, so it can be traced once and scaled with FREQ_SCALE for any frequency.
params ["_start", "_end"];

if (!(_start isEqualType []) || {count _start != 3}) exitWith { MAX_OBSTRUCTION };
if (!(_end isEqualType []) || {count _end != 3}) exitWith { MAX_OBSTRUCTION };

private _lossDb = 0;
private _hits = 0;

private _dir = vectorNormalized (_start vectorFromTo _end);
private _totalDistance = _start distance _end;

private _terrainLossPerHit = 2.4;
private _objectLossPerHit  = 1.2;

while {true} do {
    private _intersects = lineIntersectsSurfaces [
        _start,
        _end,
        objNull,
        objNull,
        true,
        1
    ];

    if (_intersects isEqualTo []) exitWith {};
    (_intersects select 0) params ["_pos", "", "_obj"];
    if (_pos isEqualTo []) exitWith {};

    // Skip immediate self-hit
    if (_hits == 0 && {_pos distance _start < 1}) then {
        _pos = _pos vectorAdd (_dir vectorMultiply 2);
        _hits = 1;
    } else {
        if (isNull _obj) then {
            private _depth = (getTerrainHeightASL _pos) - (_pos select 2);
            private _impact = linearConversion [0, 50, _depth, 1, 5, true];
            _lossDb = _lossDb + (_terrainLossPerHit * _impact);
            _pos = _pos vectorAdd (_dir vectorMultiply 25);
        } else {
            _lossDb = _lossDb + _objectLossPerHit;
            _pos = _pos vectorAdd (_dir vectorMultiply 2);
        };
    };

    if (_pos distance _end < 5) exitWith {};
    if (_lossDb >= MAX_OBSTRUCTION) exitWith {};

    _start = _pos;
};

// Rain attenuation
private _rainLoss = linearConversion [100, 3000, _totalDistance, 0, 1, true] * (rain / 10);

_lossDb + _rainLoss
