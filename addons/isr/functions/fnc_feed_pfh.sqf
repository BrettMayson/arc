#include "..\script_component.hpp"

private _display = uiNamespace getVariable [QGVAR(feed), displayNull];
if (isNull _display || {!alive ace_player}) exitWith {
    if (!isNull _display) then { _display closeDisplay 2; };
    call FUNC(feed_close);
};

private _uav = GVAR(feedUav);

// Look where the operator is looking, or ahead and down when nobody is
if (alive _uav) then {
    private _cameraPos = getPosASLVisual GVAR(feedCamera);
    (_uav getVariable [QGVAR(spi), []]) params [["_spi", []], ["_time", -1e9]];
    private _dir = if (_spi isNotEqualTo [] && {CBA_missionTime - _time < 15}) then {
        _cameraPos vectorFromTo _spi
    } else {
        vectorNormalized (_uav vectorModelToWorldVisual [0, 1, -0.6])
    };
    private _right = _dir vectorCrossProduct [0, 0, 1];
    if (vectorMagnitude _right < 0.001) then {
        _right = _uav vectorModelToWorldVisual [1, 0, 0];
    };
    private _up = vectorNormalized (_right vectorCrossProduct _dir);
    GVAR(feedCamera) setVectorDirAndUp [_uav vectorWorldToModelVisual _dir, _uav vectorWorldToModelVisual _up];
};

if (time < GVAR(feedNext)) exitWith {};
GVAR(feedNext) = time + 0.5;

private _snr = -100;
private _res = 0;
if (alive _uav) then {
    if (EGVAR(signal,enabled)) then {
        if (time > GVAR(feedNoiseNext)) then {
            GVAR(feedNoiseNext) = time + 2;
            [[ace_player, _uav], [_uav getVariable [QAVAR(freq), DEFAULT_FREQ], 12000], [_uav]] call EFUNC(signal,updateNoise);
        };
        private _info = [_uav, ace_player] call EFUNC(signal,signal);
        _snr = _info get "snr";
        _res = [_info get "freq", _snr, _info get "bandwidth"] call EFUNC(signal,effectiveRes);
    } else {
        _snr = 30;
        _res = 1080;
    };
};

private _picture = _display displayCtrl 100;
private _status = "";
if (_snr < 0) then {
    _picture ctrlSetText "#(argb,8,8,3)color(0,0,0,1)";
    GVAR(feedSize) = -1;
    _status = format ["<t color='#ff4040'>%1</t>", LELSTRING(signal,NoSignal)];
} else {
    // The render target size is the picture's resolution
    private _size = switch (true) do {
        case (_res <= 240): { 128 };
        case (_res <= 480): { 256 };
        case (_res <= 720): { 512 };
        default { 1024 };
    };
    if (_size != GVAR(feedSize)) then {
        GVAR(feedSize) = _size;
        _picture ctrlSetText format ["#(argb,%1,%2,1)r2t(%3,1.7778)", _size * 2, _size, QGVAR(feedRT)];
    };
    _status = format ["%1 %2%3   %4P", LLSTRING(Info_Signal), round (100 * ((_snr / 30) min 1)), "%", _res];
};

(_display displayCtrl 101) ctrlSetStructuredText parseText format [
    "<t font='%1' size='1.1'>%2<br/>%3</t>",
    ISR_FONT,
    toUpper getText (configOf _uav >> "displayName"),
    _status
];
