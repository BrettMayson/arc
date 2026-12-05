params ["_unit", "_uav"];

_uav setVectorDirAndUp [vectorDir _unit, [0, 0, 1]];
_uav setVelocityModelSpace [0, 50, 0];
