/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_46cb30e57b976e29.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_hustle;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_hustle", undefined, undefined, ["specialty_supersprint_enhanced", "specialty_fastcrouchmovement"]);
  }
}