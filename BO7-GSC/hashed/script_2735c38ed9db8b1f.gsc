/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2735c38ed9db8b1f.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace namespace_19ee22a7d1a57d5e;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_d9ea7d008ac32376);
}

function function_d9ea7d008ac32376(params) {
  bundle = level.perkbundles["specialty_munitions_2"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_munitions_2", undefined, undefined, ["specialty_twoprimaries"]);
  }
}