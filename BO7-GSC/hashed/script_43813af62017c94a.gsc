/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_43813af62017c94a.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_quartermaster;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_6a21be1544039dc5);
}

function function_6a21be1544039dc5(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_quartermaster", undefined, undefined, []);
  }
}