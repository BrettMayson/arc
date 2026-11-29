#include "..\script_component.hpp"

params ["_args", "_handle"];

private _uav = GVAR(uav);

if (isNull _uav) exitWith {
    [_handle] call CBA_fnc_removePerFrameHandler;
    GVAR(pfh) = -1;
    call FUNC(clearEffects);
};

if (!GVAR(enabled)) exitWith {
    AVAR(currentSignal) = 1;
    AVAR(linkInfo) = createHashMap;
    call FUNC(clearEffects);
};

private _operator = ace_player;
private _sat = getText (configOf _uav >> QAVAR(mode)) == "SAT";

// Relays and interference change slowly, refresh them less often
if (!_sat && {GVAR(relayExpiry) < time}) then {
    GVAR(relayExpiry) = time + RELAY_REFRESH;
    GVAR(relayRoutes) = [_uav, _operator] call FUNC(relayRoutes);
};
if (GVAR(noiseExpiry) < time) then {
    GVAR(noiseExpiry) = time + NOISE_REFRESH;
    private _relays = [GVAR(relayRoutes) apply {_x select 2}, []] select _sat;
    private _freqs = if (_sat) then {
        [SAT_FREQ]
    } else {
        (_uav getVariable [QAVAR(freqOptions), DEFAULT_FREQ_OPTIONS]) + [_uav getVariable [QAVAR(freq), DEFAULT_FREQ]]
    };
    [[_operator, _uav] + _relays, _freqs arrayIntersect _freqs, [_uav] + _relays] call FUNC(updateNoise);
};

private _info = [_uav, _operator, [GVAR(relayRoutes), []] select _sat] call FUNC(signal);
private _snr = _info get "snr";

// Slow fading, stronger in cluttered environments where the signal arrives by many paths
private _sigma = if (_sat) then { 0.7 } else { 1 + (((_info get "clutter") / 10) min 4) };
private _gauss = (sqrt (-2 * ln ((random 1) max 1e-6))) * (cos (random 360));
GVAR(fade) = FADE_CORRELATION * GVAR(fade) + _sigma * (sqrt (1 - FADE_CORRELATION ^ 2)) * _gauss;
private _liveSnr = _snr + GVAR(fade);

private _res = [_info get "freq", _liveSnr, _info get "bandwidth"] call FUNC(effectiveRes);
private _signal = 1 min (0 max (_liveSnr / 30));
AVAR(currentSignal) = 0.6 * AVAR(currentSignal) + 0.4 * _signal;

_info set ["liveSnr", _liveSnr];
_info set ["res", _res];
AVAR(linkInfo) = _info;

GVAR(ppResolution) ppEffectAdjust [_res];
GVAR(ppResolution) ppEffectCommit 0.15;
GVAR(ppResolution) ppEffectEnable true;

private _autoAdjust = !_sat && {_uav getVariable [QAVAR(autoAdjust), false]};

// Lost link: the terminal and UAV step through the UAV's channels at full power until they hear each other,
// the UAV is released if nothing is found before the timeout
private _freqOptions = _uav getVariable [QAVAR(freqOptions), DEFAULT_FREQ_OPTIONS];
if (GVAR(lostSince) >= 0) then {
    // Locked on once the channel holds a clean signal, with margin so fading doesn't drop it straight away
    if (_snr >= LINK_MIN_SNR + SCAN_LOCK_MARGIN) exitWith {
        GVAR(lostSince) = -1;
        GVAR(lockedAt) = time;
        GVAR(nextSignalAdjust) = time;
    };
    if (time - GVAR(lostSince) >= GVAR(lostLinkTimeout)) exitWith {
        GVAR(lostSince) = -1;
        [_uav] call FUNC(linkLost);
    };
    if (!_sat && {_freqOptions isNotEqualTo []} && {time >= GVAR(scanNext)}) then {
        GVAR(scanNext) = time + SCAN_DWELL;
        GVAR(scanIndex) = (GVAR(scanIndex) + 1) % count _freqOptions;
        _uav setVariable [QAVAR(freq), _freqOptions select GVAR(scanIndex), true];
    };
} else {
    if (_liveSnr < LINK_MIN_SNR && {time > GVAR(lockedAt) + SCAN_LOCK_HOLD}) then {
        GVAR(lostSince) = time;
        // Listen on the current channel first, then move on
        GVAR(scanNext) = time + SCAN_DWELL;
        GVAR(scanIndex) = _freqOptions find (_uav getVariable [QAVAR(freq), DEFAULT_FREQ]);
        if (!_sat) then {
            private _powerOptions = _uav getVariable [QAVAR(powerOptions), DEFAULT_POWER_OPTIONS];
            if (_powerOptions isNotEqualTo []) then {
                _uav setVariable [QAVAR(power), selectMax _powerOptions, true];
            };
        };
    };
};

private _lost = GVAR(lostSince) >= 0;
private _status = if (_lost) then {
    if (_sat) then {
        LLSTRING(Searching)
    } else {
        private _freq = _uav getVariable [QAVAR(freq), DEFAULT_FREQ];
        format ["%1 %2", LLSTRING(Searching), [format ["%1 MHZ", _freq], format ["%1 GHZ", (_freq / 1000) toFixed 1]] select (_freq >= 1000)]
    }
} else { "" };
[_signal, _liveSnr, _lost, _status] call FUNC(effects);

if (!_lost && {_autoAdjust} && {GVAR(nextSignalAdjust) < time}) then {
    GVAR(nextSignalAdjust) = time + AUTO_ADJUST_INTERVAL;
    [_uav, _info get "routes"] call FUNC(adjust);
};
