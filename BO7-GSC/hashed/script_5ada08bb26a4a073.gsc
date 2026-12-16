/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5ada08bb26a4a073.gsc
**********************************************/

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