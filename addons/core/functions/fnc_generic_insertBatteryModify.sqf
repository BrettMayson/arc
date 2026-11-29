#include "..\script_component.hpp"

params ["_uav", "", "", "_actionData"];

_actionData set [1, if (fuel _uav > 0) then {
    format ["%1 (%2%3)", LLSTRING(Battery_Swap), round ((fuel _uav) * 100), "%"]
} else {
    LLSTRING(Battery_Insert)
}];
