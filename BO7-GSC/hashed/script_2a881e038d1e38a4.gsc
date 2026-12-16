/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2a881e038d1e38a4.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_fire_delay_sliding_reduce;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_92a0fdbb6df89f42);
}

function private function_92a0fdbb6df89f42(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_fire_delay_sliding_reduce", undefined, undefined, []);
  }
}