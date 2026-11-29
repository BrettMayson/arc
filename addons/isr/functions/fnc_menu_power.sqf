#include "..\script_component.hpp"

params ["_command", "_arg"];

private _fnc_options = {
    private _currentFreq = GVAR(vehicle) getVariable [QAVAR(freq), DEFAULT_FREQ];
    private _currentPower = GVAR(vehicle) getVariable [QAVAR(power), DEFAULT_POWER];
    private _frequencyOptions = GVAR(vehicle) getVariable [QAVAR(freqOptions), DEFAULT_FREQ_OPTIONS];
    private _powerOptions = GVAR(vehicle) getVariable [QAVAR(powerOptions), DEFAULT_POWER_OPTIONS];
    private _freqCurrent = _frequencyOptions find _currentFreq;
    private _powerCurrent = _powerOptions find _currentPower;
    private _freqNext = if (_frequencyOptions isNotEqualTo []) then {
        _frequencyOptions select ((_freqCurrent + 1) % count _frequencyOptions)
    } else {
        -1
    };
    private _freqPrev = if (_frequencyOptions isNotEqualTo []) then {
        _frequencyOptions select ((_freqCurrent - 1 + count _frequencyOptions) % count _frequencyOptions)
    } else {
        -1
    };
    private _powerNext = if (_powerOptions isNotEqualTo []) then {
        _powerOptions select ((_powerCurrent + 1) % count _powerOptions)
    } else {
        -1
    };
    private _powerPrev = if (_powerOptions isNotEqualTo []) then {
        _powerOptions select ((_powerCurrent - 1 + count _powerOptions) % count _powerOptions)
    } else {
        -1
    };
    [_freqNext, _freqPrev, _powerNext, _powerPrev]
};

private _fnc_draw = {
    private _options = call _fnc_options;
    [[
        LLSTRING(Menu_Configuration_Power),
        [LLSTRING(Menu_Configuration_Power_PrevFreq), (_options select 1) call FUNC(fmt_frequency)],
        [LLSTRING(Menu_Configuration_Power_PrevPower), (_options select 3) call FUNC(fmt_power)],
        [LLSTRING(Menu_Configuration_Power_AutoAdjust), (GVAR(vehicle) getVariable [QAVAR(autoAdjust), false]) call FUNC(fmt_onoff)],
        [LLSTRING(Menu_Configuration_Power_NextFreq), (_options select 0) call FUNC(fmt_frequency)],
        [LLSTRING(Menu_Configuration_Power_NextPower), (_options select 2) call FUNC(fmt_power)],
        [LLSTRING(Menu_Power_Relay), [GVAR(vehicle) getVariable [QAVAR(relay), false]] call FUNC(fmt_onoff)]
    ]] call FUNC(menu_draw);
};

switch (_command) do {
    case "open": {
        GVAR(menuStack) pushBack ["power", { _this call FUNC(menu_power) }, []];
        GVAR(powerRefresh) = [{
            if (GVAR(menuStack) isEqualTo []) exitWith {
                [_this select 1] call CBA_fnc_removePerFrameHandler;
                GVAR(powerRefresh) = nil;
            };
            ["return", ""] call ((GVAR(menuStack) select -1) select 1)
        }] call CBA_fnc_addPerFrameHandler;
        call _fnc_draw;
    };
    case "return": {
        call _fnc_draw;
    };
    case "close": {
        [GVAR(powerRefresh)] call CBA_fnc_removePerFrameHandler;
        GVAR(powerRefresh) = nil;
    };
    case "key": {
        switch (_arg) do {
            case 4: { // Freq Next
                private _options = call _fnc_options;
                private _nextFreq = _options select 0;
                if (_nextFreq == -1) exitWith {};
                GVAR(vehicle) setVariable [QAVAR(freq), _nextFreq, true];
                // Manual settings, auto adjust would undo them
                GVAR(vehicle) setVariable [QAVAR(autoAdjust), false, true];
                call _fnc_draw;
            };
            case 1: { // Freq Previous
                private _options = call _fnc_options;
                private _prevFreq = _options select 1;
                if (_prevFreq == -1) exitWith {};
                GVAR(vehicle) setVariable [QAVAR(freq), _prevFreq, true];
                // Manual settings, auto adjust would undo them
                GVAR(vehicle) setVariable [QAVAR(autoAdjust), false, true];
                call _fnc_draw;
            };
            case 5: { // Power Next
                private _options = call _fnc_options;
                private _nextPower = _options select 2;
                if (_nextPower == -1) exitWith {};
                GVAR(vehicle) setVariable [QAVAR(power), _nextPower, true];
                // Manual settings, auto adjust would undo them
                GVAR(vehicle) setVariable [QAVAR(autoAdjust), false, true];
                call _fnc_draw;
            };
            case 2: { // Power Previous
                private _options = call _fnc_options;
                private _prevPower = _options select 3;
                if (_prevPower == -1) exitWith {};
                GVAR(vehicle) setVariable [QAVAR(power), _prevPower, true];
                // Manual settings, auto adjust would undo them
                GVAR(vehicle) setVariable [QAVAR(autoAdjust), false, true];
                call _fnc_draw;
            };
            case 6: {
                private _relay = GVAR(vehicle) getVariable [QAVAR(relay), false];
                [GVAR(vehicle), !_relay] call EFUNC(signal,setRelay);
                call _fnc_draw;
            };
            case 3: {
                private _current = GVAR(vehicle) getVariable [QAVAR(autoAdjust), false];
                GVAR(vehicle) setVariable [QAVAR(autoAdjust), !_current, true];
                call _fnc_draw;
            };
        };
    };
};
