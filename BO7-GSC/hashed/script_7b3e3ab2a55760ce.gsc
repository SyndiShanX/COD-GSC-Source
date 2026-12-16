/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7b3e3ab2a55760ce.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace lightfoot;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_cdd400da4e3e8cf1);
}

function function_cdd400da4e3e8cf1(params) {
  bundle = level.perkbundles["specialty_lightfoot"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_lightfoot");
  }
}