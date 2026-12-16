/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_60f411b4429c731e.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_adaptive_sprint_fire;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_22a35467549ed4b);
}

function private function_22a35467549ed4b(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_adaptive_sprint_fire", undefined, undefined, []);
  }
}