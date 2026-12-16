/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_540777ce45b5f1c7.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_ping_attacker_on_laststand;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_ping_attacker_on_laststand", undefined, undefined, []);
  }
}