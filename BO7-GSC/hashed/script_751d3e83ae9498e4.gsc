/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_751d3e83ae9498e4.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_gpsjammer;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_gpsjammer", undefined, undefined, []);
  }
}