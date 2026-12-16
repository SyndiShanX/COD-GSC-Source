/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3e3ef986dd7bee72.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_tempered;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerperk);
}

function registerperk(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_tempered", undefined, undefined, []);
  }
}