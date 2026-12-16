/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5fe1a56d5be1c913.gsc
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