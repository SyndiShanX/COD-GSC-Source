/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_61d086403a4d9e9c.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_fast_reviver_25;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_3f74064a5ef5ee06);
}

function private function_3f74064a5ef5ee06(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_fast_reviver_25", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd, []);
  }
}

function private function_6ce37c33262c0eae() {}

function private function_eff5d9a49fdbc5cd() {}