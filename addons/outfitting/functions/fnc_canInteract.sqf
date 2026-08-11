#include "..\script_component.hpp"

params ["_target", "_unit"];

// Always allow on captives
if (_target getVariable ["ace_captives_isHandcuffed", false]) exitWith { true };

// Always allow on unarmed units
if ((currentWeapon _target) == "") exitWith { true };

// Always allow on uncon
if ((_target getVariable ["ACE_isUnconscious", false])) exitWith { true };

// Always allow on surrendering units
if (_target getVariable [QGVAR(isSurrendering), false]) exitWith { true };

if (isPlayer _target) exitWith { false };

true
