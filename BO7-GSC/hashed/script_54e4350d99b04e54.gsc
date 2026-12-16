/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_54e4350d99b04e54.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_faster_mantle_scalar;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_a10eeba48fafb34f);
}

function private function_a10eeba48fafb34f(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_faster_mantle_scalar", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd, []);
  }
}

function private function_6ce37c33262c0eae() {}

function private function_eff5d9a49fdbc5cd() {}