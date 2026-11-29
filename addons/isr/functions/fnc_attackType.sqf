#include "..\script_component.hpp"

/*
 * How a UAV attacks:
 *   "kamikaze": flies into the target
 *   "drop":     moves over the target and releases a munition
 *   "fire":     the AI engages the target with its weapons
 *   "none":     can't attack
 *
 * The arc_attack config property overrides the type. Otherwise it is worked out from the loaded magazines:
 * slow munitions that aren't missiles are dropped, everything else is fired.
 *
 * Arguments:
 * 0: UAV
 *
 * Return Value:
 * [type, [turret, weapon] of the munition to drop, or []]
 */

params ["_uav"];

#define DROPPED_SIMULATIONS ["shotshell", "shotgrenade", "shotsubmunitions", "shotdeploy", "shotmine", "shotboundingmine", "shotdirectionalbomb", "shotsmoke", "shotsmokex", "shotilluminating"]

private _drop = [];
private _canFire = false;
{
    _x params ["_magazine", "_turret", "_count"];
    if (_count <= 0) then { continue };
    private _ammo = getText (configFile >> "CfgMagazines" >> _magazine >> "ammo");
    private _simulation = toLower getText (configFile >> "CfgAmmo" >> _ammo >> "simulation");
    // Designators and countermeasures aren't weapons
    if (_simulation in ["laserdesignate", "shotcm", ""]) then { continue };
    private _weapon = (_uav weaponsTurret _turret) findIf {_magazine in compatibleMagazines _x};
    if (_weapon == -1) then { continue };
    _weapon = (_uav weaponsTurret _turret) select _weapon;
    if (getNumber (configFile >> "CfgMagazines" >> _magazine >> "initSpeed") < 30 && {_simulation in DROPPED_SIMULATIONS}) then {
        if (_drop isEqualTo []) then {
            _drop = [_turret, _weapon];
        };
    } else {
        _canFire = true;
    };
} forEach (magazinesAllTurrets _uav);

private _type = getText (configOf _uav >> QAVAR(attack));
if (_type == "") then {
    _type = switch (true) do {
        case (_drop isNotEqualTo []): { "drop" };
        case (_canFire): { "fire" };
        default { "none" };
    };
};

// Dropping needs something to drop, unless the config releases it with its own code
if (_type == "drop" && {_drop isEqualTo []} && {getText (configOf _uav >> QAVAR(attackRelease)) == ""}) then {
    _type = ["none", "fire"] select _canFire;
};
if (_type == "fire" && {!_canFire}) then {
    _type = "none";
};

[_type, _drop]
