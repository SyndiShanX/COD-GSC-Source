/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_30d91cc651a6d0d2.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_throwback_extrafusetime;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_throwback_extrafusetime");
  }
}