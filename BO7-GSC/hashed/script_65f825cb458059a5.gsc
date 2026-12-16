/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_65f825cb458059a5.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_spawn_parachute_protection;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_spawn_parachute_protection", undefined, undefined, []);
  }
}