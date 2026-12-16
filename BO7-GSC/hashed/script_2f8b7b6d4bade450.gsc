/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2f8b7b6d4bade450.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_sliding_ads_speed_reduce;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_e30ce4fdc42670d4);
  setDvar(@ "hash_f6007dad9d1c506e", 1.3);
}

function private function_e30ce4fdc42670d4(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_sliding_ads_speed_reduce", undefined, undefined, []);
  }
}