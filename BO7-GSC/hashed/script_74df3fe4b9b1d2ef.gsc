/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_74df3fe4b9b1d2ef.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_flexible_tactics;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_flexible_tactics", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd, []);
  }
}

function function_6ce37c33262c0eae() {}

function function_eff5d9a49fdbc5cd() {}