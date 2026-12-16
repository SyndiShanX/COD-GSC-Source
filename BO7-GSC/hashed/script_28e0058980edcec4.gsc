/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_28e0058980edcec4.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_no_battle_chatter;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_no_battle_chatter", undefined, undefined, []);
  }
}