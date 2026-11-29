#include "..\script_component.hpp"

params ["_player"];

[_player] call FUNC(hasTerminal) && {cameraOn in [_player, vehicle _player]}
