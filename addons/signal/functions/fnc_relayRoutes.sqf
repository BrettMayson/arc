#include "..\script_component.hpp"

// Routes from the operator to the UAV through each nearby relay: [[hop, hop], label, relay]

params ["_uav", "_operator"];

private _side = side group _operator;
private _opPos = [_operator] call FUNC(antennaPos);
private _uavPos = [_uav] call FUNC(antennaPos);
private _mid = (_opPos vectorAdd _uavPos) vectorMultiply 0.5;

private _candidates = [];
{
    if (_x isNotEqualTo _uav && {[_x] call FUNC(isActive)} && {[_x, _side] call FUNC(isRelayFor)}) then {
        private _distance = (getPosASL _x) distance _mid;
        if (_distance < RELAY_RANGE) then {
            _candidates pushBack [_distance, _x];
        };
    };
} forEach (allUnitsUAV + (missionNamespace getVariable [QAVAR(relays), []]));
_candidates sort true;

private _opVehicle = vehicle _operator;
private _opLoss = [_operator] call FUNC(operatorLoss);

(_candidates select [0, RELAY_MAX]) apply {
    private _relay = _x select 1;
    private _relayPos = [_relay] call FUNC(antennaPos);
    private _label = getText (configOf _relay >> "displayName");
    if (_label == "") then { _label = LLSTRING(Relay); };
    [
        [
            [[_opPos, _relayPos, [_relay, _opVehicle]] call FUNC(path), _operator, _relay, _opLoss],
            [[_relayPos, _uavPos, [_relay, _uav]] call FUNC(path), _relay, _uav, 0]
        ],
        _label,
        _relay
    ]
}
