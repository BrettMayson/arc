#include "..\script_component.hpp"

params ["_unit", "_params"];
_params params ["_container", "_count", "_uav"];

// Re-check, the battery may have moved since the menu opened
if (!alive _uav) exitWith {};
if ((magazinesAmmoCargo _container) findIf {_x isEqualTo [QAVAR(battery), _count]} == -1) exitWith {};

_container addMagazineAmmoCargo [QAVAR(battery), -1, _count];

// Swapping, keep the old battery so it can be recharged
if (fuel _uav > 0) then {
    [_unit, QAVAR(battery), 1 max round (fuel _uav * 100)] call FUNC(addMagazine);
};
[_uav, _count / 100] remoteExec ["setFuel", _uav];
[_unit, "MedicOther"] call ace_common_fnc_doGesture;
