params ["_meters"];

if (_meters < 1000) exitWith { format ["%1M", round _meters] };
format ["%1KM", (_meters / 1000) toFixed 1]
