/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_42b1639fa84c2576.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\weapons;

#namespace namespace_24b9a49eec35b6b8;

function autoexec main() {
  level callback::add(#"register_perk", &perk_register);
}

function perk_register(params) {
  bundle = level.perkbundles["specialty_staminup"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_staminup", &perk_set, &perk_unset, ["specialty_fastsprintrecovery", "specialty_sprintfire", "specialty_sprintads", "specialty_sprintmelee", "specialty_sliding_ads", "specialty_walljump_buffed"]);
  }
}

function perk_set() {
  function_3a6756e887f529ee();
}

function perk_unset() {
  function_95338b0d45bd7965();
}

function function_3a6756e887f529ee() {
  self.overrideweaponspeed_speedscale = 1.07;
  weapons::updatemovespeedscale();
}

function function_95338b0d45bd7965() {
  self.overrideweaponspeed_speedscale = undefined;
  weapons::updatemovespeedscale();
}