/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2d3e69cffe2ce1b5.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_improvedholdbreath;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_improvedholdbreath");
  }
}