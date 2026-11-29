#include "..\script_component.hpp"

// Recalculates the noise floor at each receiver for each frequency.
// Other UAVs transmitting on the same frequency and jammers covering it raise the noise floor.
// _exclude are the UAVs that are part of the link itself.
// The player's own UAVs never count: their terminal schedules their transmissions so they don't jam each other,
// otherwise a swarm on one channel would drown out its own links.

params ["_receivers", "_freqs", ["_exclude", []]];

GVAR(noiseCache) = createHashMap;
if (!GVAR(interference)) exitWith {};

// [object, min frequency, max frequency, power (mW)]
private _sources = [];
{
    if (
        alive _x
        && {isEngineOn _x}
        && {!(_x in _exclude)}
        && {(_x getVariable [QEGVAR(isr,owner), objNull]) isNotEqualTo ace_player}
        && {getText (configOf _x >> QAVAR(mode)) != "SAT"}
    ) then {
        private _freq = _x getVariable [QAVAR(freq), -1];
        if (_freq > 0) then {
            _sources pushBack [_x, _freq, _freq, _x getVariable [QAVAR(power), DEFAULT_POWER]];
        };
    };
} forEach allUnitsUAV;
{
    private _jammer = _x getVariable [QAVAR(jammer), []];
    if (_jammer isNotEqualTo [] && {[_x] call FUNC(isActive)}) then {
        _jammer params ["_powerW", "_fMin", "_fMax"];
        _sources pushBack [_x, _fMin, _fMax, _powerW * 1000];
    };
} forEach (missionNamespace getVariable [QAVAR(jammers), []]);

if (_sources isEqualTo []) exitWith {};

private _floorLinear = 10 ^ (GVAR(noiseFloor) / 10);
{
    private _receiver = _x;
    private _rxPos = [_receiver] call FUNC(antennaPos);
    private _interference = _freqs apply {0};
    {
        _x params ["_source", "_fMin", "_fMax", "_mW"];
        private _txPos = [_source] call FUNC(antennaPos);
        if (_txPos distance _rxPos > INTERFERENCE_RANGE) then { continue };
        private _path = [_txPos, _rxPos, [_source, vehicle _receiver], false] call FUNC(path);
        {
            if (_x >= _fMin && {_x <= _fMax}) then {
                private _received = 10 * log _mW - ANTENNA_LOSS - ([_x, _path] call FUNC(pathLoss));
                _interference set [_forEachIndex, (_interference select _forEachIndex) + 10 ^ (_received / 10)];
            };
        } forEach _freqs;
    } forEach _sources;
    {
        private _key = format ["%1:%2", hashValue _receiver, _x];
        GVAR(noiseCache) set [_key, 10 * log (_floorLinear + (_interference select _forEachIndex))];
    } forEach _freqs;
} forEach _receivers;
