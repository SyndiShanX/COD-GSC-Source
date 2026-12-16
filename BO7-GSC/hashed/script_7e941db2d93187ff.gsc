/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7e941db2d93187ff.gsc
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