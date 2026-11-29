#include "..\script_component.hpp"

// Sensor point of interest, where the camera is looking (ASL), or [] if it's looking at the sky

params ["_vehicle"];

private _from = AGLToASL (positionCameraToWorld [0, 0, 0]);
private _dir = _from vectorFromTo (AGLToASL (positionCameraToWorld [0, 0, 1]));

private _spi = [];
for "_s" from 0 to 2 do {
    private _a = _from vectorAdd (_dir vectorMultiply (_s * 4000));
    private _b = _from vectorAdd (_dir vectorMultiply ((_s + 1) * 4000));
    private _hit = lineIntersectsSurfaces [_a, _b, _vehicle, objNull, true, 1, "VIEW", "FIRE"];
    if (_hit isNotEqualTo []) exitWith {
        _spi = (_hit select 0) select 0;
    };
};

_spi
