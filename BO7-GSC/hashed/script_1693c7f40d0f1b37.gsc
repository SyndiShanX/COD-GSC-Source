/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1693c7f40d0f1b37.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_hack;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_hack", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd, []);
  }
}

function function_6ce37c33262c0eae() {
  self.var_20a1ce1b710b99d8 = self.var_9842326056fd7207.var_7d48ea6010f6b055 ?? 300;
  self.var_7afda1fa7c32fa57 = self.var_9842326056fd7207.var_ebdf7021e321d510 ?? "ks_remote_hack_mp";
}

function function_eff5d9a49fdbc5cd() {
  self.var_20a1ce1b710b99d8 = undefined;
}