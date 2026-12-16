/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_25885d18ff7e5b0b.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_directional_uav;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_ee561f348f7226e3);
}

function private function_ee561f348f7226e3(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_directional_uav", undefined, undefined, []);
  }
}