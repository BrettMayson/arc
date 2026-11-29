#include "..\script_component.hpp"

params ["_args", "_handle"];

private _uav = GVAR(uav);

if (isNull _uav) exitWith {
    [_handle] call CBA_fnc_removePerFrameHandler;
    GVAR(pfh) = -1;
    GVAR(ppResolution) ppEffectEnable false;
};

(if (AVAR(mode) == "SAT") then {
    private _clarity = [ace_player] call FUNC(satError);
    [
        1 min (linearConversion [0, 4, _clarity, 1, 0, true] + random 0.05),
        1080
    ]
} else {
    [_uav, ace_player] call FUNC(signal)
}) params ["_signal", "_maxRes", ["_distance", 0], ["_obstruction", 0]];

GVAR(ppResolution) ppEffectAdjust [_maxRes];
GVAR(ppResolution) ppEffectCommit 0.15;
GVAR(ppResolution) ppEffectEnable true;
AVAR(currentSignal) = _signal;

private _autoAdjust = AVAR(mode) == "LOS" && {_uav getVariable [QAVAR(autoAdjust), false]};

if (_signal == 0) exitWith {
    // Auto adjust gets a chance to recover the link, if nothing is better the link is lost
    if (_autoAdjust) exitWith {
        if ([_uav, _distance, _obstruction] call FUNC(adjust)) then {
            GVAR(nextSignalAdjust) = time + AUTO_ADJUST_INTERVAL;
        } else {
            ace_player remoteControl objNull;
        };
    };
    // Manual settings, try the lowest frequency before losing the link
    private _lowestFreq = selectMin (_uav getVariable [QAVAR(freqOptions), DEFAULT_FREQ_OPTIONS]);
    private _currentFreq = _uav getVariable [QAVAR(freq), DEFAULT_FREQ];
    if (AVAR(mode) == "LOS" && {_currentFreq != _lowestFreq}) then {
        _uav setVariable [QAVAR(freq), _lowestFreq, true];
    } else {
        ace_player remoteControl objNull;
    };
};

if (_autoAdjust && {GVAR(nextSignalAdjust) < time}) then {
    GVAR(nextSignalAdjust) = time + AUTO_ADJUST_INTERVAL;
    [_uav, _distance, _obstruction] call FUNC(adjust);
};
