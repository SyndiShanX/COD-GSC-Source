/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_68772d09d079b27.gsc
*********************************************/

#using scripts\common\callbacks;

#namespace specialty_subsequent_jump_slowdown_disable;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_6f13a1c90bb20645);
}

function private function_6f13a1c90bb20645(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_subsequent_jump_slowdown_disable", undefined, undefined, []);
  }
}