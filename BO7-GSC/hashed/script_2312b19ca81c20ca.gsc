/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2312b19ca81c20ca.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_twoprimaries;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  bundle = level.perkbundles["specialty_twoprimaries"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_twoprimaries");
  }
}