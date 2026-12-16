/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_78408f905827f816.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_crouch_reduce_recoil;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_e13e6cb3878dc179);
}

function private function_e13e6cb3878dc179(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_crouch_reduce_recoil", undefined, undefined, []);
  }
}