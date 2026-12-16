/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_460b83bfb8581b5f.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_bomb_squad;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerperk);
}

function registerperk(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_bomb_squad", undefined, undefined, []);
  }
}