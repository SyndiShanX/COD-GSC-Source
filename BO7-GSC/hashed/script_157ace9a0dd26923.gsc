/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_157ace9a0dd26923.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_tracker_jammer;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_tracker_jammer", undefined, undefined, []);
  }
}