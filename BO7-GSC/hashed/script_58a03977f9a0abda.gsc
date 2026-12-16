/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_58a03977f9a0abda.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_longer_bleedout;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_96dc08f4e8f2d042);
}

function private function_96dc08f4e8f2d042(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_longer_bleedout", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd, []);
  }
}

function private function_6ce37c33262c0eae() {
  player = self;
  player.var_18f4ebec6ae0c1db = player.var_9842326056fd7207.var_18f4ebec6ae0c1db;
}

function private function_eff5d9a49fdbc5cd() {
  player = self;
  player.var_18f4ebec6ae0c1db = undefined;
}