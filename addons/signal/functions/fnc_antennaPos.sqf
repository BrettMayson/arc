#include "..\script_component.hpp"

// Position (ASL) of an object's antenna

params ["_object"];

if (_object isKindOf "CAManBase") exitWith {
    private _vehicle = vehicle _object;
    if (_vehicle != _object) exitWith {
        _vehicle modelToWorldWorld [0, 0, ((boundingBoxReal _vehicle) select 1 select 2) * 0.8]
    };
    // The terminal is held at wrist height
    private _height = (_object selectionPosition "lwrist") select 2;
    if (_height <= 0) then { _height = 1.3; };
    (getPosASL _object) vectorAdd [0, 0, _height]
};

// Antennas don't rest on the ground
if (unitIsUAV _object) exitWith { (getPosASL _object) vectorAdd [0, 0, 0.1] };

// Relay masts and other objects transmit from the top
_object modelToWorldWorld [0, 0, (boundingBoxReal _object) select 1 select 2]
