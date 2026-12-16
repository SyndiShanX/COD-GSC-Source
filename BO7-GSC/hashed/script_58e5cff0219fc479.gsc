/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_58e5cff0219fc479.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_hip_fire_spread_reduce;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_74e3998a4d75f11d);
}

function private function_74e3998a4d75f11d(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_hip_fire_spread_reduce", undefined, undefined, []);
  }
}