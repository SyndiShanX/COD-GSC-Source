/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_29a4352d725e5b5c.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_shrapnel_resist;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_shrapnel_resist");
  }
}