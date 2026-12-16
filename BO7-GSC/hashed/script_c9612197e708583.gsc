/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_c9612197e708583.gsc
*********************************************/

#using scripts\common\callbacks;

#namespace specialty_veteran;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerperk);
}

function registerperk(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_veteran", undefined, undefined, []);
  }
}