/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_55c2ba5981d1a589.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_fast_hands;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_fast_hands", undefined, undefined, ["specialty_quickswap", "specialty_throwback", "specialty_throwback_extrafusetime"]);
  }
}