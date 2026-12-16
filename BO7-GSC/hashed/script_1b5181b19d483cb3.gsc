/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1b5181b19d483cb3.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_scavenger_equipment;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_scavenger_equipment");
  }
}