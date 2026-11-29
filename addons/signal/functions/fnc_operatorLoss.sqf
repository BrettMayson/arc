#include "..\script_component.hpp"

// Loss (dB) from the operator being inside a vehicle's hull.
// Vehicles can set arc_antennaLoss, 0 or less for vehicles with an external antenna (negative is a gain).

params ["_operator"];

private _vehicle = vehicle _operator;
if (_vehicle == _operator || {isTurnedOut _operator}) exitWith { 0 };

private _config = configOf _vehicle >> QAVAR(antennaLoss);
if (isNumber _config) exitWith { getNumber _config };

switch (true) do {
    case (_vehicle isKindOf "Tank"): { 25 };
    case (_vehicle isKindOf "Wheeled_APC_F"): { 20 };
    case (_vehicle isKindOf "Air"): { 10 };
    case (_vehicle isKindOf "Car"): { 8 };
    case (_vehicle isKindOf "Ship"): { 8 };
    default { 5 };
}
