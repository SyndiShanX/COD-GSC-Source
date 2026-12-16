/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_19b22b0fc8f82bb6.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\perks\perks;

#namespace specialty_explosive_regen_delay_immunity;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_explosive_regen_delay_immunity", &function_6ce37c33262c0eae, undefined, []);
  }
}

function function_6ce37c33262c0eae() {
  perks::function_70e4256c5fb41ada("specialty_explosive_regen_delay_immunity");
}