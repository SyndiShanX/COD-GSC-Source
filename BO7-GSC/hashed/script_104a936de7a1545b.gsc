/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_104a936de7a1545b.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_quick_fix;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_quick_fix");
  }
}