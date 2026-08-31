#include "script_component.hpp"
#include "XEH_PREP.hpp"

private _axe_weapons = (QUOTE(getNumber (_x >> 'synixe_axe') > 0) configClasses (configFile >> "CfgWeapons") apply {configName _x});
private _axe_vehicles = (QUOTE(getNumber (_x >> 'synixe_axe') > 0) configClasses (configFile >> "CfgVehicles") apply {configName _x});

private _axes = createHashMap;

{
    _x params ["_classes", "_cfg"];
    {
        private _scale = getNumber (configFile >> _cfg >> _x >> 'synixe_axe_scale');
        private _prop = getText (configFile >> _cfg >> _x >> 'synixe_axe_prop');
        private _pos = getArray (configFile >> _cfg >> _x >> 'synixe_axe_position');
        _axes set [_x, [_scale, _prop, _pos]];
    } forEach _classes;
} forEach [[_axe_weapons, "CfgWeapons"], [_axe_vehicles, "CfgVehicles"]];

uiNamespace setVariable [QGVAR(classes), _axes];
