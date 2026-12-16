/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_10935834bdfafc78.gsc
**********************************************/

#using scripts\common\damage_effects;
#using scripts\common\utility;
#using scripts\mp\armor;
#using scripts\mp\operator;
#using scripts\mp\playerhealth;

#namespace namespace_6a2c362dcd1562bc;

function init() {
  damage_effects::init(&damage_effects::function_772d325bd6c693c, &damage_effects::function_bf2875d2fd55a5a);
  utility::registersharedfunc(#"damage_effects", #"isfemale", &operator::isfemale);
  utility::registersharedfunc(#"damage_effects", #"hasarmor", &armor::hasarmor);
  utility::registersharedfunc(#"damage_effects", #"hash_5be2154f8714fc82", &playerhealth::function_77704251ecdece64);
  utility::registersharedfunc(#"damage_effects", #"hash_f93ac0b4812ca397", &visionsetnakedforplayer);
}

function function_fc7e72915acaa801() {
  damage_effects::function_fc7e72915acaa801();
}