/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_bc2f7ca9c114e1c.gsc
*********************************************/

#using scripts\common\callbacks;

#namespace specialty_streak_wrapper;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_streak_wrapper", undefined, undefined, []);
  }
}