#include "..\script_component.hpp"

if !(call FUNC(canInteract)) exitWith {};

params ["_target", "_unit", "_args"];
_args params ["_selection", "_weapon"];

switch (_selection) do {
    case "Face": {
        if (goggles _target != "") then {
            _unit addItem (goggles _target);
            removeGoggles _target;
        };
        [_unit, "PutDown"] call ace_common_fnc_doGesture;
        _target addGoggles _weapon;
        _unit removeItem _weapon;
    };
    case "ACE_Head": {
        [_unit, "PutDown"] call ace_common_fnc_doGesture;
        _target addHeadgear _weapon;
        _unit removeItem _weapon;
    };
    case "ACE_Torso": {
        [_unit, "MedicOther"] call ace_common_fnc_doGesture;
        _target addVest _weapon;
        _unit removeItem _weapon;
    };
};
