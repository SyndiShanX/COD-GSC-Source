/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7b5c8025ed56677e.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace wildcard_flyswatter;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_f60601811546e928);
}

function function_f60601811546e928(params) {
  bundle = level.wildcardbundles["wildcard_flyswatter"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("wildcard_flyswatter", undefined, undefined, ["specialty_tertiary_allow_launchers"]);
  }
}