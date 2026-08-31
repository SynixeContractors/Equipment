#include "..\script_component.hpp"

/*
*   Original function from ace_logistics_wirecutter by gpgpgpgp, edited by commy2, PabstMirror
*   Adapted for grad_axe by McDiod
*/

params ["_unit", "_treeObject", "_axe"];
_axe params ["_axeClass", "_axeScale", "_axeProp", "_axePos"];

if (_unit != ACE_player) exitWith {};

private _boundingBoxTree = boundingBox _treeObject;
private _treeSize = (_boundingBoxTree select 0) distance (_boundingBoxTree select 1);
private _specialistFactor = [1,0.70] select ([_unit] call ace_common_fnc_isEngineer);
private _timeToCut = 1 max (_treeSize * _specialistFactor * (GVAR(timeFactor) min GVAR(maxTime) max 5) * 0.20 * (1 / _axeScale));

private _prop = createSimpleObject [_axeProp, [0,0,0]];
_axePos params ["_propOffset", "_propUpDir"];
_prop attachTo [_unit, _propOffset, "rightHand", true];
_prop setVectorDirAndUp _propUpDir;
_unit setVariable [QGVAR(axeProp), _prop, true];

if !(_unit call ace_common_fnc_isSwimming) then {
    [_unit, "Acts_Executioner_Forehand", 0] call ace_common_fnc_doAnimation;
};

private _onCompletion = {
    (_this select 0) params ["_treeObject", "", "_unit"];
    _treeObject setDamage 1;
    [_treeObject] call FUNC(checkCutDown);
    if !(_unit call ace_common_fnc_isSwimming) then {
        [_unit, "AmovPknlMstpSrasWrflDnon", 1] call ace_common_fnc_doAnimation;
    };
    private _prop = _unit getVariable [QGVAR(axeProp), objNull];
    if (!isNull _prop) then {
        deleteVehicle _prop;
        _unit setVariable [QGVAR(axeProp), objNull, true];
    };
};

private _onFail = {
    (_this select 0) params ["", "", "_unit"];
    if !(_unit call ace_common_fnc_isSwimming) then {
        [_unit, "AmovPknlMstpSrasWrflDnon", 1] call ace_common_fnc_doAnimation;
    };
    private _prop = _unit getVariable [QGVAR(axeProp), objNull];
    if (!isNull _prop) then {
        deleteVehicle _prop;
        _unit setVariable [QGVAR(axeProp), objNull, true];
    };
};

private _progressCheck = {
    params ["_args", "_passedTime"];
    _args params ["_treeObject", "_lastSoundEffectTime", "_unit"];

    if (_passedTime > (_lastSoundEffectTime + SOUND_CLIP_TIME_SPACEING)) then {
        _args set [1, _passedTime];
        playSound3D [format [QPATHTO_R(sound\chop_%1.ogg), (round(random 25)) +1], objNull, false, (getPosASL _unit), 3, 1, 80];
    };

    if (animationState _unit == "acts_executioner_standingloop") then {
        [_unit, "Acts_Executioner_Forehand", 0] call ace_common_fnc_doAnimation;
    };

    ((!isNull _treeObject) && {(damage _treeObject) < 1} && {[_unit] call FUNC(hasAxe)})
};

[_timeToCut, [_treeObject,0,_unit], _onCompletion, _onFail, LLSTRING(CuttingTree), _progressCheck, ["isNotSwimming"]] call ace_common_fnc_progressBar;

[QGVAR(choppingStarted), [_unit, _treeObject]] call CBA_fnc_globalEvent;
