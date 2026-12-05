params ["_unit", "_drone"];

_drone setVectorDirAndUp [vectorDir _unit, [0, 0, 1]];
_drone setVelocityModelSpace [0, 50, 0];
