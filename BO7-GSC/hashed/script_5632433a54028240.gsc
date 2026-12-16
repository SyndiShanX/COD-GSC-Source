/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5632433a54028240.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_prone_reduce_recoil;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_cdab331b95aec68f);
}

function private function_cdab331b95aec68f(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_prone_reduce_recoil", undefined, undefined, []);
  }
}