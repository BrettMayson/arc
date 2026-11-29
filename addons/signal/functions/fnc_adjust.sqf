#include "..\script_component.hpp"

// Picks the frequency and power that give the best picture over the current routes.
// Every combination is scored with the same model as the live signal, ranked by:
//   1. a reliable link (SNR above AUTO_MIN_SNR, after headroom)
//   2. resolution that holds with headroom, or signal strength when no reliable link is possible
//   3. expected resolution, so extra power is used when it actually improves the picture
//   4. lower power, then lower frequency
// The current settings only need AUTO_MARGIN_KEEP headroom while others need AUTO_MARGIN_SWITCH,
// so small changes in the signal don't flip the settings back and forth.
// Interference is part of the noise floor, so busy and jammed frequencies are avoided.
// Returns true if the settings were changed.

params ["_uav", "_routes"];

if (_routes isEqualTo []) exitWith { false };

private _currentFreq = _uav getVariable [QAVAR(freq), DEFAULT_FREQ];
private _currentPower = _uav getVariable [QAVAR(power), DEFAULT_POWER];
private _powerLevels = _uav getVariable [QAVAR(powerOptions), DEFAULT_POWER_OPTIONS];
private _freqLevels = _uav getVariable [QAVAR(freqOptions), DEFAULT_FREQ_OPTIONS];

private _fnc_score = {
    params ["_freq", "_power", "_margin"];
    private _snr = ([_freq, _power, _routes] call FUNC(linkSnr)) select 0;
    private _safeSnr = _snr - _margin;
    if (_safeSnr < AUTO_MIN_SNR) exitWith {
        [0, _safeSnr, 0, -_power, -_freq]
    };
    [
        1,
        [_freq, _safeSnr] call FUNC(effectiveRes),
        [_freq, _snr] call FUNC(effectiveRes),
        -_power,
        -_freq
    ]
};

// Compares scores element by element
private _fnc_isBetter = {
    params ["_score", "_other"];
    private _better = false;
    {
        private _otherValue = _other select _forEachIndex;
        if (_x != _otherValue) exitWith {
            _better = _x > _otherValue;
        };
    } forEach _score;
    _better
};

private _bestFreq = _currentFreq;
private _bestPower = _currentPower;
private _bestScore = [_currentFreq, _currentPower, AUTO_MARGIN_KEEP] call _fnc_score;

{
    private _freq = _x;
    {
        private _score = [_freq, _x, AUTO_MARGIN_SWITCH] call _fnc_score;
        if ([_score, _bestScore] call _fnc_isBetter) then {
            _bestFreq = _freq;
            _bestPower = _x;
            _bestScore = _score;
        };
    } forEach _powerLevels;
} forEach _freqLevels;

private _changed = false;
if (_bestFreq != _currentFreq) then {
    _uav setVariable [QAVAR(freq), _bestFreq, true];
    _changed = true;
};
if (_bestPower != _currentPower) then {
    _uav setVariable [QAVAR(power), _bestPower, true];
    _changed = true;
};

_changed
