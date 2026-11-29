#include "..\script_component.hpp"

// The operator lost the link, release control and let the UAV carry out its lost link procedure

params ["_uav"];

ace_player remoteControl objNull;

[{
    params ["_uav"];
    if (!alive _uav) exitWith {};
    // Someone else has control
    if ((UAVControl _uav) findIf {_x isEqualType "" && {_x != ""}} != -1) exitWith {};
    [QGVAR(lostLink), [_uav]] call CBA_fnc_globalEvent;
}, [_uav], 1] call CBA_fnc_waitAndExecute;
