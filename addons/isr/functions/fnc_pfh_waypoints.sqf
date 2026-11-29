#include "..\script_component.hpp"

// Draws where the UAV's autopilot is heading: the remaining waypoints, loiter circles and landing points
// Swarm UAVs are drawn in their own color, with their name on each label

params ["_vehicle", ["_color", [0.3, 0.8, 1, 0.9]], ["_prefix", ""]];

if (!GVAR(showWaypoints) || {!GVAR(isUAV)}) exitWith {};

private _group = group _vehicle;
if (isNull _group) exitWith {};

#define WP_COLOR _color
#define WP_LINE_COLOR _lineColor
private _lineColor = +_color;
_lineColor set [3, (_color select 3) * 0.55];
#define LOITER_SEGMENTS 24

private _fnc_icon = {
    params ["_type"];
    GVAR(markerIconCache) getOrDefaultCall [_type, {
        getText (configFile >> "CfgMarkers" >> _type >> "icon")
    }]
};

private _from = ASLToAGL getPosASLVisual _vehicle;
private _waypoints = waypoints _group;
private _current = currentWaypoint _group;
private _number = 0;

// The height the autopilot holds above the ground: the one ordered from the flight menu,
// otherwise the height it is flying at now
private _isAir = _vehicle isKindOf "Air";
private _cruise = if (_isAir) then {
    _vehicle getVariable [QGVAR(flyHeight), (getPos _vehicle) select 2]
} else {
    0
};

private _fnc_marker = {
    params ["_pos", "_icon", "_text"];
    if (_pos select 2 > 1) then {
        drawLine3D [_pos, [_pos select 0, _pos select 1, 0], WP_LINE_COLOR];
    };
    drawIcon3D [_icon, WP_COLOR, _pos, 0.8, 0.8, 0, _text, 1, 0.032, ISR_FONT];
};

for "_i" from _current to (count _waypoints - 1) do {
    private _wp = _waypoints select _i;
    private _wpPos = waypointPosition _wp;
    if (_wpPos isEqualTo [0, 0, 0]) then { continue };
    _number = _number + 1;

    private _type = waypointType _wp;
    private _landing = (toLower ((waypointStatements _wp) select 1)) find "land" != -1;
    private _label = switch (true) do {
        case _landing: { LLSTRING(Waypoint_Land) };
        case (_type == "LOITER"): { LLSTRING(Waypoint_Loiter) };
        default { LLSTRING(Waypoint_Move) };
    };

    // Waypoints placed with a height keep it, the rest are flown at the cruise height
    private _height = [_cruise, _wpPos select 2] select ((_wpPos select 2) > 1 && _isAir);
    private _pos = [_wpPos select 0, _wpPos select 1, _height];

    drawLine3D [_from, _pos, WP_LINE_COLOR];
    _from = _pos;

    if (_type == "LOITER") then {
        private _radius = waypointLoiterRadius _wp;
        private _last = _pos vectorAdd [_radius, 0, 0];
        for "_s" from 1 to LOITER_SEGMENTS do {
            private _angle = _s * 360 / LOITER_SEGMENTS;
            private _next = _pos vectorAdd [_radius * cos _angle, _radius * sin _angle, 0];
            drawLine3D [_last, _next, WP_LINE_COLOR];
            _last = _next;
        };
    };

    private _text = format ["%1%2 %3 %4 %5M", _prefix, _number, _label, [_vehicle distance2D _pos] call FUNC(fmt_distance), round _height];
    [_pos, [["mil_circle", "mil_end"] select _landing] call _fnc_icon, _text] call _fnc_marker;

    // Landing waypoints come down to the ground at the end
    if (_landing) then {
        _from = [_pos select 0, _pos select 1, 0];
    };
};

// Landing ordered straight away, without a waypoint
private _landing = _vehicle getVariable [QGVAR(landing), []];
if (_landing isNotEqualTo [] && {!isTouchingGround _vehicle}) then {
    private _pos = ASLToAGL _landing;
    _pos set [2, 0];
    if (_number == 0) then {
        drawLine3D [_from, _pos, WP_LINE_COLOR];
    };
    private _text = format ["%1%2 %3", _prefix, LLSTRING(Waypoint_Land), [_vehicle distance2D _pos] call FUNC(fmt_distance)];
    [_pos, ["mil_end"] call _fnc_icon, _text] call _fnc_marker;
};
