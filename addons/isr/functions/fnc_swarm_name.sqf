#include "..\script_component.hpp"

// Short name for a swarm UAV, its type and number: "BUSTARD 2"

params ["_uav"];

private _name = toUpper getText (configOf _uav >> "displayName");
private _bracket = _name find " (";
if (_bracket > 0) then {
    _name = _name select [0, _bracket];
};
format ["%1 %2", _name select [0, 9], _uav getVariable [QGVAR(swarmNumber), 0]]
