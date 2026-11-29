#include "..\script_component.hpp"

// Radio category of an object: tree, bush, building, rock, wall, vehicle or other

params ["_object"];

private _key = hashValue _object;
private _cached = GVAR(objectClasses) get _key;
if (!isNil "_cached") exitWith { _cached };

private _class = call {
    if (_object isKindOf "AllVehicles") exitWith { "vehicle" };
    (getModelInfo _object) params [["_name", ""], ["_model", ""]];
    _name = toLower _name;
    _model = toLower _model;
    if ("\tree\" in _model || {_name select [0, 2] == "t_"}) exitWith { "tree" };
    if ("\bush\" in _model || {_name select [0, 2] == "b_"}) exitWith { "bush" };
    if ("\rocks\" in _model || {"rock" in _name}) exitWith { "rock" };
    (boundingBoxReal _object) params ["_min", "_max"];
    private _size = _max vectorDiff _min;
    if ((_size select 0) * (_size select 1) * (_size select 2) > 60 && {(_size select 2) > 3}) exitWith { "building" };
    if (_object isKindOf "Wall" || {((_size select 0) min (_size select 1)) < 1.5 && {(_size select 2) > 1}}) exitWith { "wall" };
    "other"
};

GVAR(objectClasses) set [_key, _class];
_class
