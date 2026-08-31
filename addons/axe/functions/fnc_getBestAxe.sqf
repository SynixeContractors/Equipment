#include "..\script_component.hpp"

params ["_unit"];

private _uniqueItems = +(_unit call ace_common_fnc_uniqueItems);
_uniqueItems append weapons _unit;
_uniqueItems pushBack vest _unit;
_uniqueItems pushBack backpack _unit;

private _bestClass = "";
private _bestScale = 0;
private _bestProp = "";
private _bestPos = [];

{
    if !(_x in _uniqueItems) then { continue };
    private _class = _x;
    _y params ["_scale", "_prop", "_pos"];
    
    if (_scale > _bestScale) then {
        _bestClass = _class;
        _bestScale = _scale;
        _bestProp = _prop;
        _bestPos = _pos;
    };
} forEach (uiNamespace getVariable [QGVAR(classes), []]);

[_bestClass, _bestScale, _bestProp, _bestPos]
