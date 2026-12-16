/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_672cd98998c43dfa.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_blindeye;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_blindeye");
  }
}