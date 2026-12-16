/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_24c19a744b1fd110.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_jump_ads_reduce;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_cfe9203c28947acd);
  setDvar(@ "hash_f6c17e8b6d373bee", 1.3);
}

function private function_cfe9203c28947acd(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_jump_ads_reduce", undefined, undefined, []);
  }
}