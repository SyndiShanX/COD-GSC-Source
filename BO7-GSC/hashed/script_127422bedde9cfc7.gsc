/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_127422bedde9cfc7.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_throwback;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_throwback");
  }
}