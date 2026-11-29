#include "..\script_component.hpp"

// Whether the operator's terminal can reach a swarm UAV to give it orders, cached for a couple of seconds

params ["_uav"];

if (!EGVAR(signal,enabled)) exitWith { true };

private _key = hashValue _uav;
private _cached = GVAR(swarmLinkCache) getOrDefault [_key, [-1, false]];
if (time < (_cached select 0)) exitWith { _cached select 1 };

private _routes = if (getText (configOf _uav >> QAVAR(mode)) == "SAT") then {
    []
} else {
    [_uav, ace_player] call EFUNC(signal,relayRoutes)
};
private _linked = (([_uav, ace_player, _routes] call EFUNC(signal,signal)) get "snr") >= 0;
GVAR(swarmLinkCache) set [_key, [time + 2, _linked]];
_linked
