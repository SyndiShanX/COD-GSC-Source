/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4ebddcf74c1bcc2d.gsc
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