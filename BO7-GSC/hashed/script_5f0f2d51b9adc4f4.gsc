/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5f0f2d51b9adc4f4.gsc
**********************************************/

#using script_4ca4a30b15eb95bb;
#using scripts\common\callbacks;

#namespace specialty_scrambler_resist;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_scrambler_resist", &function_6ce37c33262c0eae, undefined, []);
  }
}

function function_6ce37c33262c0eae() {
  perks::function_70e4256c5fb41ada("specialty_scrambler_resist");
}