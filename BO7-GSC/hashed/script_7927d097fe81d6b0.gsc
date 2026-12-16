/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7927d097fe81d6b0.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_tertiary_allow_launchers;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_54f3bd14c452b911);
}

function private function_54f3bd14c452b911(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_tertiary_allow_launchers");
  }
}