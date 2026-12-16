/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4cee6fa599ea0521.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_walljump_buffed;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_walljump_buffed");
  }
}