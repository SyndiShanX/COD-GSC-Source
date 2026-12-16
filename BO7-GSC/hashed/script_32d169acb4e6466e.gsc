/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_32d169acb4e6466e.gsc
**********************************************/

#using script_2ed4478111b4ea41;
#using scripts\mp\currency.gsc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_5b1b88581b2a58e1;

function private autoexec __init__system__() {
  system::register("specialty_deadshot", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_1f45de3004b74270();
}

function function_1f45de3004b74270() {
  level endon(#"game_ended");
  level utility::flag_init("specialty_deadshot" + "init_complete");
  level utility::flag_wait_all("StartGameTypeCallbackFinished", "zombie_perks_init_complete");
  str_currency = currency::function_445f3db498a93435("specialty_deadshot");
  var_fcb7626c79b3c98f = currency::get_perk_machine_cost("specialty_deadshot");
  var_7c0c0569bf2695fb = var_fcb7626c79b3c98f ?? 2000;
  level thread zombie_perks::function_a01321e09bcca843("specialty_deadshot", str_currency, var_7c0c0569bf2695fb, &function_9b90e4760ebf253, &function_90b475920ba7edc9, 1);
  level utility::flag_set("specialty_deadshot" + "init_complete");
}

function function_9b90e4760ebf253() {
  zombie_perks::function_5d65c3d58cc084ec("specialty_deadshot");
  var_c376ff92e79bbea6 = level.perkbundles["specialty_deadshot"].var_d6a3ae14884f51bc;

  if(isDefined(var_c376ff92e79bbea6)) {
    self.var_92a742437d824533 = var_c376ff92e79bbea6;
  }
}

function function_90b475920ba7edc9(var_d93428f5ff5cb05d, str_perk, str_result, var_e97a4f4962bc3f25) {
  function_2e64334b64103922();
  self.var_92a742437d824533 = undefined;
}

function function_2e64334b64103922() {
  zombie_perks::function_25539251d02082("specialty_deadshot");
}