/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1798c2c9f28258c4.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_tracker_pro;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_tracker_pro", undefined, undefined, []);
  }
}