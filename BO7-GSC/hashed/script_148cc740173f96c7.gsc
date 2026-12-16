/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_148cc740173f96c7.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_faster_plating;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_ee86515d6422cdd1);
}

function private function_ee86515d6422cdd1(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_faster_plating", undefined, undefined, []);
  }
}