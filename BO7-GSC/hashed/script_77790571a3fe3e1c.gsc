/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_77790571a3fe3e1c.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_faster_tactical_lethal_deploy;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_2e4387b1280cc3a9);
}

function private function_2e4387b1280cc3a9(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_faster_tactical_lethal", undefined, undefined, []);
  }
}