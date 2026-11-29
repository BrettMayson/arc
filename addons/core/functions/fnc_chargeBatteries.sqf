#include "..\script_component.hpp"

// Charges the player's spare batteries while they're in a vehicle with its engine running.
// The battery closest to full is charged first, so a usable one is ready sooner.

if (GVAR(chargeRate) <= 0) exitWith {};

private _vehicle = vehicle ace_player;
if (_vehicle == ace_player || {!isEngineOn _vehicle} || {unitIsUAV _vehicle}) exitWith {
    GVAR(chargeProgress) = 0;
};

// % per minute, run every second
GVAR(chargeProgress) = GVAR(chargeProgress) + GVAR(chargeRate) / 60;
if (GVAR(chargeProgress) < 1) exitWith {};
private _amount = floor GVAR(chargeProgress);
GVAR(chargeProgress) = GVAR(chargeProgress) - _amount;

private _best = [];
private _bestCount = -1;
{
    private _container = _x;
    {
        _x params ["_class", "_count"];
        if (_class == QAVAR(battery) && {_count < 100} && {_count > _bestCount}) then {
            _best = _container;
            _bestCount = _count;
        };
    } forEach magazinesAmmoCargo _container;
} forEach [uniformContainer ace_player, vestContainer ace_player, backpackContainer ace_player];

if (_bestCount == -1) exitWith {};

_best addMagazineAmmoCargo [QAVAR(battery), -1, _bestCount];
_best addMagazineAmmoCargo [QAVAR(battery), 1, (_bestCount + _amount) min 100];
