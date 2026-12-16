/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2dc32a20ae7710c2.gsc
**********************************************/

#using script_4ca4a30b15eb95bb;
#using scripts\common\callbacks;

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