/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5e872c5b9609c1e1.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_fastreload_via_loadout;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_fastreload_via_loadout");
  }
}