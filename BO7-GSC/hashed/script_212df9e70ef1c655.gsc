/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_212df9e70ef1c655.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_grenadier;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerperk);
}

function registerperk(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_grenadier", undefined, undefined, []);
  }
}