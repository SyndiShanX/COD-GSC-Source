/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_41e5a8b66119c0ae.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_uav_buff;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerperk);
}

function registerperk(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_uav_buff", undefined, undefined, []);
  }
}