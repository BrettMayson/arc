#include "..\script_component.hpp"

// Evaluates the link between a UAV and an operator with the UAV's current settings.
// Returns a hashmap: snr, freq, bandwidth, routes, route, label, noise, extra, clutter, loss (breakdown), sat, sky

params ["_uav", "_operator", ["_relayRoutes", []]];

private _info = createHashMap;

if (getText (configOf _uav >> QAVAR(mode)) == "SAT") exitWith {
    private _sky = [_operator] call FUNC(skyView);
    private _extra = [_operator] call FUNC(operatorLoss);
    private _noise = [_operator, SAT_FREQ] call FUNC(noise);
    private _snr = linearConversion [0.15, 0.75, _sky, -5, 25, true] - _extra - (_noise - GVAR(noiseFloor));
    {
        _info set _x;
    } forEach [
        ["sat", true], ["sky", _sky], ["snr", _snr], ["freq", SAT_FREQ], ["bandwidth", SAT_BANDWIDTH],
        ["noise", _noise], ["extra", _extra], ["clutter", 0], ["label", "SAT"], ["routes", []], ["route", 0]
    ];
    _info
};

private _freq = _uav getVariable [QAVAR(freq), DEFAULT_FREQ];
private _power = _uav getVariable [QAVAR(power), DEFAULT_POWER];

private _opPos = [_operator] call FUNC(antennaPos);
private _uavPos = [_uav] call FUNC(antennaPos);
private _opLoss = [_operator] call FUNC(operatorLoss);
private _direct = [
    [[[_opPos, _uavPos, [_uav, vehicle _operator]] call FUNC(path), _operator, _uav, _opLoss]],
    LLSTRING(Direct),
    objNull
];
private _routes = [_direct] + _relayRoutes;

([_freq, _power, _routes] call FUNC(linkSnr)) params ["_snr", "_routeIndex"];
private _route = _routes select _routeIndex;

// Details of the weakest hop, for the link page and fading
private _weakest = [];
private _weakestSnr = 1e9;
{
    _x params ["_path", "_rxA", "_rxB", "_extra"];
    private _noise = ([_rxA, _freq] call FUNC(noise)) max ([_rxB, _freq] call FUNC(noise));
    private _hopSnr = ([_freq, _power, _path, _extra] call FUNC(calc)) - _noise;
    if (_hopSnr < _weakestSnr) then {
        _weakestSnr = _hopSnr;
        _weakest = [_path, _noise, _extra];
    };
} forEach (_route select 0);
_weakest params ["_path", "_noise", "_extra"];
private _loss = ([_freq, _path, true] call FUNC(pathLoss)) select 1;

{
    _info set _x;
} forEach [
    ["sat", false], ["snr", _snr], ["freq", _freq], ["bandwidth", -1],
    ["routes", _routes], ["route", _routeIndex], ["label", _route select 1],
    ["noise", _noise], ["extra", _extra], ["loss", _loss],
    ["clutter", (_loss get "vegetation") + (_loss get "buildings") + (_loss get "obstacles")]
];

_info
