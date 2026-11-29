#include "..\script_component.hpp"

// Draws the player's other UAVs in the ISR view: where they are, where they are going, and what they are attacking
// Swarm drones are drawn in orange, the other UAVs in green

params ["_vehicle"];

if (!GVAR(isUAV)) exitWith {};

#define SWARM_COLOR [1, 0.6, 0.15, 0.9]
#define DRONE_COLOR [0.45, 1, 0.45, 0.9]
#define ATTACK_COLOR [1, 0.25, 0.2, 0.9]

private _icon = GVAR(markerIconCache) getOrDefaultCall ["mil_triangle", {
    getText (configFile >> "CfgMarkers" >> "mil_triangle" >> "icon")
}];
private _attackIcon = GVAR(markerIconCache) getOrDefaultCall ["mil_destroy", {
    getText (configFile >> "CfgMarkers" >> "mil_destroy" >> "icon")
}];

{
    private _uav = _x;
    private _color = [DRONE_COLOR, SWARM_COLOR] select ([_uav] call FUNC(swarm_isSwarm));
    private _name = [_uav] call FUNC(swarm_name);
    private _pos = ASLToAGL getPosASLVisual _uav;

    private _text = format ["%1 %2", _name, [_vehicle distance _uav] call FUNC(fmt_distance)];
    drawIcon3D [_icon, _color, _pos, 0.7, 0.7, 0, _text, 1, 0.03, ISR_FONT];

    private _attack = _uav getVariable [QGVAR(attack), []];
    if (_attack isNotEqualTo []) then {
        _attack params ["_type", "_target"];
        private _aim = if (_target isEqualType objNull) then {
            if (isNull _target) then { [] } else { ASLToAGL aimPos _target }
        } else {
            ASLToAGL _target
        };
        if (_aim isNotEqualTo []) then {
            drawLine3D [_pos, _aim, ATTACK_COLOR];
            drawIcon3D [_attackIcon, ATTACK_COLOR, _aim, 0.8, 0.8, 0, format ["%1 %2", _name, LLSTRING(Waypoint_Attack)], 1, 0.03, ISR_FONT];
        };
    } else {
        [_uav, _color, format ["%1 ", _name]] call FUNC(pfh_waypoints);
    };
} forEach (call FUNC(swarm_drones));
