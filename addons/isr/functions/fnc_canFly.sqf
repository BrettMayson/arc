#include "..\script_component.hpp"

// The gunner can give the autopilot orders when nobody is connected to the driver seat

params [["_uav", GVAR(vehicle), [objNull]]];

if (!GVAR(isUAV) || {isNull _uav} || {!unitIsUAV _uav} || {_uav isKindOf "StaticWeapon"}) exitWith {false};

!("DRIVER" in (UAVControl _uav))
