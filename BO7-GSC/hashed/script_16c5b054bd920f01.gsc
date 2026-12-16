/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_16c5b054bd920f01.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_faster_crouch_prone;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_b3e5e26595e24a92);
}

function private function_b3e5e26595e24a92(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_faster_crouch_prone", undefined, undefined, []);
  }
}