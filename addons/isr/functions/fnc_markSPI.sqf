#include "..\script_component.hpp"

// Places a map marker at the camera point, on the current channel, like a player placed marker
// Each operator has one SPI marker, marking again moves it instead of adding another

if (GVAR(spi) isEqualTo []) exitWith {};

if (GVAR(spiMarker) != "") then {
    deleteMarker GVAR(spiMarker);
};

GVAR(spiMarkers) = GVAR(spiMarkers) + 1;
private _name = format ["_USER_DEFINED #%1/%2%3/%4", clientOwner, QGVAR(spi), GVAR(spiMarkers), currentChannel];
private _marker = createMarker [_name, ASLToAGL GVAR(spi), currentChannel, ace_player];
_marker setMarkerTypeLocal "mil_destroy";
_marker setMarkerText format ["%1 %2", LLSTRING(SPI), [GVAR(spi)] call FUNC(gridText)];
GVAR(spiMarker) = _marker;
