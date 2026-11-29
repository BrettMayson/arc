#include "..\script_component.hpp"

// Fraction of the sky the operator's terminal can see, for satellite links

params ["_operator"];

if (GVAR(skyExpiry) > time) exitWith { GVAR(skyValue) };

private _from = [_operator] call FUNC(antennaPos);
private _vehicle = vehicle _operator;
private _clear = 0;
private _total = 0;
{
    private _elevation = _x;
    private _steps = [8, 1] select (_elevation == 90);
    for "_i" from 0 to (_steps - 1) do {
        private _azimuth = _i * 360 / _steps;
        private _dir = [(sin _azimuth) * (cos _elevation), (cos _azimuth) * (cos _elevation), sin _elevation];
        private _to = _from vectorAdd (_dir vectorMultiply 500);
        _total = _total + 1;
        if ((lineIntersectsSurfaces [_from, _to, _operator, _vehicle, true, 1]) isEqualTo []) then {
            _clear = _clear + 1;
        };
    };
} forEach [20, 40, 65, 90];

GVAR(skyValue) = _clear / _total;
GVAR(skyExpiry) = time + 2;

GVAR(skyValue)
