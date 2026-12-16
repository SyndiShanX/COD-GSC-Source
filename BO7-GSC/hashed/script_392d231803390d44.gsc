/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_392d231803390d44.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_eod;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_eod", undefined, undefined, ["specialty_blastshield", "specialty_throwback", "specialty_shrapnel_resist"]);
  }
}