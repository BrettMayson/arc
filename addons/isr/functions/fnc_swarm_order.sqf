#include "..\script_component.hpp"

/*
 * Sends an order to every listed UAV the terminal can reach.
 * Attacks go to one drone at a time, see swarm_pick and swarm_attack.
 *
 * Arguments:
 * 0: UAVs
 * 1: Command: "move", "loiter", "altitude", "hold", "home" or "land"
 * 2: Argument (default: [])
 *
 * Return Value:
 * [sent, listed]
 */

params ["_drones", "_command", ["_arg", []]];

#define ALTITUDE_MIN 50
#define ALTITUDE_MAX 3000

private _sent = 0;
{
    private _uav = _x;
    if !([_uav] call FUNC(swarm_link)) then { continue };
    switch (_command) do {
        case "altitude": {
            if !(_uav isKindOf "Air") then { continue };
            private _current = _uav getVariable [QGVAR(flyHeight), 50 * round (((getPos _uav) select 2) / 50)];
            private _altitude = ALTITUDE_MIN max (ALTITUDE_MAX min (_current + _arg));
            _uav setVariable [QGVAR(flyHeight), _altitude, true];
            [QGVAR(command), [_uav, "altitude", _altitude]] call CBA_fnc_globalEvent;
        };
        case "loiter": {
            private _radius = _uav getVariable [QGVAR(loiterRadius), [600, 200] select (_uav isKindOf "Helicopter")];
            [QGVAR(command), [_uav, "loiter", [_arg, _radius]]] call CBA_fnc_globalEvent;
        };
        case "land": {
            if !(_uav isKindOf "Helicopter") then { continue };
            [QGVAR(command), [_uav, "land"]] call CBA_fnc_globalEvent;
        };
        default {
            [QGVAR(command), [_uav, _command, _arg]] call CBA_fnc_globalEvent;
        };
    };
    _sent = _sent + 1;
} forEach _drones;

[_sent, count _drones]
