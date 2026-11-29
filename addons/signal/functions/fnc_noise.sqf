#include "..\script_component.hpp"

// Noise floor (dBm) at a receiver on a frequency, including interference, see FUNC(updateNoise)

params ["_receiver", "_f"];

GVAR(noiseCache) getOrDefault [format ["%1:%2", hashValue _receiver, _f], GVAR(noiseFloor)]
