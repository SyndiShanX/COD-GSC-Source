/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_60f29c1b1972f10b.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_outline_immunity;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_outline_immunity");
  }
}