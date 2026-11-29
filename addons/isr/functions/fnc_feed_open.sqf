#include "..\script_component.hpp"

// Watches a UAV's camera feed. The picture depends on the viewer's own link to the UAV.

params ["_uav"];

if (!isNil QGVAR(feedPfh)) then {
    call FUNC(feed_close);
};
if !(createDialog QGVAR(feed)) exitWith {};
private _display = uiNamespace getVariable [QGVAR(feed), displayNull];

private _config = configOf _uav;
private _memory = getText (_config >> "uavCameraGunnerPos");
if (_memory == "") then {
    _memory = getText (_config >> "uavCameraDriverPos");
};

private _camera = "camera" camCreate (ASLToAGL getPosASL _uav);
if (_memory == "") then {
    _camera attachTo [_uav, [0, 0, -0.5]];
} else {
    _camera attachTo [_uav, [0, 0, 0], _memory, true];
};
_camera cameraEffect ["Internal", "Back", QGVAR(feedRT)];
_camera camSetFov 0.5;
_camera camCommit 0;
QGVAR(feedRT) setPiPEffect [0];

GVAR(feedCamera) = _camera;
GVAR(feedUav) = _uav;
GVAR(feedFov) = 0.5;
GVAR(feedVision) = 0;
GVAR(feedSize) = -1;
GVAR(feedNext) = 0;
GVAR(feedNoiseNext) = 0;

_display displayAddEventHandler ["KeyDown", {
    params ["", "_key"];
    if (_key != DIK_N) exitWith { false };
    GVAR(feedVision) = (GVAR(feedVision) + 1) % 3;
    QGVAR(feedRT) setPiPEffect [[0, 1, 2] select GVAR(feedVision)];
    true
}];
_display displayAddEventHandler ["MouseZChanged", {
    params ["", "_scroll"];
    GVAR(feedFov) = ((GVAR(feedFov) * (0.85 ^ _scroll)) max 0.02) min 0.75;
    GVAR(feedCamera) camSetFov GVAR(feedFov);
    GVAR(feedCamera) camCommit 0.1;
}];

GVAR(feedPfh) = [{ call FUNC(feed_pfh) }, 0] call CBA_fnc_addPerFrameHandler;
