/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_c149295ea532c42.gsc
*********************************************/

#using scripts\common\callbacks;

#namespace specialty_fastoffhand;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_fastoffhand");
  }
}