/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7d93f0c1439b96f0.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_sprintoffhand;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_sprintoffhand", undefined, undefined, []);
  }
}