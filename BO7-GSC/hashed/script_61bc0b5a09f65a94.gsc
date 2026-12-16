/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_61bc0b5a09f65a94.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_onehanded_plating;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_onehanded_plating", undefined, undefined, []);
  }
}