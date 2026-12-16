/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6334c1f8fb57ac3a.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_faster_weapon_swap;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_2ecf673200977e89);
}

function private function_2ecf673200977e89(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_faster_weapon_swap", undefined, undefined, []);
  }
}