/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_11537c6b9d4a4a9c.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_quickswap;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_quickswap");
  }
}