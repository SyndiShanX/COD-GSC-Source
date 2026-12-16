/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_425b5d300eea0794.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_covert_ops;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_covert_ops", undefined, undefined, ["specialty_blindeye", "specialty_noscopeoutline", "specialty_coldblooded", "specialty_noplayertarget", "specialty_sixth_sense_immune"]);
  }
}