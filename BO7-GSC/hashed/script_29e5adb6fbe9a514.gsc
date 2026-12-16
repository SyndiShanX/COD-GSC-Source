/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_29e5adb6fbe9a514.gsc
**********************************************/

#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\currency.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_f75e1d690b3c168b;

function private autoexec __init__system__() {
  system::register("specialty_speedcola", undefined, &__init__, undefined);
}

function autoexec preinit() {
  level callback::add(#"register_perk", &function_233428a7649c2bcf);
}

function __init__() {
  level thread function_87551a2fec5fab2e();
}

function function_233428a7649c2bcf(params) {
  bundle = level.perkbundles["specialty_speedcola"];

  if(!bundle) {
    return;
  }

  if(isfunction(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_speedcola", &function_e43d1fcb687c22ab, &function_adda939e40fcd839);
  }
}

function function_87551a2fec5fab2e() {
  if(!level.var_c86b662f976464a8) {
    return;
  }

  level endon(#"game_ended");
  level utility::flag_init("specialty_speedcola" + "init_complete");
  level utility::flag_wait_all("StartGameTypeCallbackFinished", "zombie_perks_init_complete");
  str_currency = currency::function_445f3db498a93435("specialty_speedcola");
  var_fcb7626c79b3c98f = currency::get_perk_machine_cost("specialty_speedcola");
  level thread zombie_perks::function_a01321e09bcca843("specialty_speedcola", str_currency, var_fcb7626c79b3c98f, &function_e43d1fcb687c22ab, &function_adda939e40fcd839);
  level utility::flag_set("specialty_speedcola" + "init_complete");
}

function function_e43d1fcb687c22ab() {
  function_fbd26d686b7de9bc();
}

function function_adda939e40fcd839(var_d93428f5ff5cb05d, str_perk, str_result, var_e97a4f4962bc3f25) {
  function_ab0154a417c92252();
}

function function_fbd26d686b7de9bc() {
  zombie_perks::function_5d65c3d58cc084ec("specialty_speedcola");
}

function function_ab0154a417c92252() {
  zombie_perks::function_25539251d02082("specialty_speedcola");
}