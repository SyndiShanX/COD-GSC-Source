/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_35a829af62497b1f.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_faster_reload_speed;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_1565e096e6d3c0e);
}

function private function_1565e096e6d3c0e(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_faster_reload_speed", undefined, undefined, []);
  }
}