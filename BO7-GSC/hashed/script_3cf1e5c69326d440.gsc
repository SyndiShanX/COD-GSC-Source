/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3cf1e5c69326d440.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace nodeathicon;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_faa7ba7d7f8b9ff7);
}

function function_faa7ba7d7f8b9ff7(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_nodeathicon");
  }
}