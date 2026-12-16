/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7fbbbca181a9e900.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using script_2456bc7aab0c01ca;
#using script_25c4ed88766feb47;
#using script_32a1e7eed6b19549;
#using script_35efc59124dbb5db;
#using script_5c5e5032f1170bc6;
#using script_5d7ec2b299be2712;
#using script_6dba81423ee30b72;
#using script_75ca45517b8d4e33;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_eb102c43c4541779;

function private autoexec __init__system__() {
  system::register(#"hash_14b84c237e411165", undefined, undefined, &init);
}

function init() {
  if(level.mapname != "zm_sat_mantis" || getdvarint(@ "hash_bb4d4e9d5661c0f9", 1) == 0) {
    return;
  }

  if(!getmatchrulesdata("zmData", "wwQuest")) {
    return;
  }

  level utility::flag_wait("zm_quest_initialized");
  function_17b3a1e03970ae7e();
  level utility::flag_wait_all("scriptables_ready", "destructibles_ready", "common_items_init");
  level utility::registersharedfunc(#"zm_quest", #"hash_85468165ad5b3400", &function_99235977fdf12feb);
  level.var_f65c2466da709f8 = zm_quest::get_quest(#"hash_14b84c237e411165");
  function_a44e495a059d950d();
  level zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"hash_14b84c237e411165");
  thread function_4e7e6dd52c2e7070();
}

function function_99235977fdf12feb() {
  return zm_quest::function_99235977fdf12feb(#"hash_14b84c237e411165");
}

function private function_a44e495a059d950d() {
  namespace_3616833acae377c7::init();
  namespace_2a9676437b2f197b::init();
  namespace_ff6878b512b89ab2::init();
  namespace_b57d3f6e99f615fe::init();
  namespace_289f383f7afd552c::init();
  namespace_50685f569b0b612f::init();
  namespace_3de1d658cf6efb87::init();
}

function private function_17b3a1e03970ae7e() {
  zm_quest::function_3c363613c60958f5(#"hash_14b84c237e411165");
  zm_quest::register_quest_step(#"hash_14b84c237e411165", #"hash_fb9fc3d20170d9ad", &namespace_3616833acae377c7::execute, &namespace_3616833acae377c7::cleanup);
  zm_quest::register_quest_step(#"hash_14b84c237e411165", #"hash_d1f2694a69086659", &namespace_2a9676437b2f197b::execute, &namespace_2a9676437b2f197b::cleanup);
  zm_quest::register_quest_step(#"hash_14b84c237e411165", #"hash_acf8828e1be3f348", &namespace_ff6878b512b89ab2::execute, &namespace_ff6878b512b89ab2::cleanup);
  zm_quest::register_quest_step(#"hash_14b84c237e411165", #"hash_6e4be9ca1c6f94c", &namespace_b57d3f6e99f615fe::execute, &namespace_b57d3f6e99f615fe::cleanup);
  zm_quest::register_quest_step(#"hash_14b84c237e411165", #"hash_711abfae8818f88a", &namespace_289f383f7afd552c::execute, &namespace_289f383f7afd552c::cleanup);
  zm_quest::register_quest_step(#"hash_14b84c237e411165", #"hash_8f874c86ba6e603d", &namespace_50685f569b0b612f::execute, &namespace_50685f569b0b612f::cleanup);
  zm_quest::register_quest_step(#"hash_14b84c237e411165", #"hash_606cf2ac9d492559", &namespace_3de1d658cf6efb87::execute, &namespace_3de1d658cf6efb87::cleanup);
}

function private function_4e7e6dd52c2e7070() {
  if(!zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  level endon(#"game_ended", #"start_boss_fight");

  if(!isDefined(level.var_1e1564f4cf6aa674)) {
    level.var_1e1564f4cf6aa674 = {};
  }

  if(!isDefined(level.var_1e1564f4cf6aa674.var_f1879f50f4eeaca3)) {
    level.var_1e1564f4cf6aa674.var_f1879f50f4eeaca3 = [];
  }

  var_76bbe6805465d1a4 = zm_quest::get_quest(#"hash_69a26aa656916aca");
  var_76bbe6805465d1a4 utility::ent_flag_wait("zm_quest_completed");
  var_12bebcba26ae4bdc = [{
    #execute: &namespace_3616833acae377c7::function_bcdd8958faa3f63b, #var_fe0e62bba060478e: #"hash_fb9fc3d20170d9ad"}, {
    #execute: &namespace_2a9676437b2f197b::function_bcdd8958faa3f63b, #var_fe0e62bba060478e: #"hash_d1f2694a69086659"}, {
    #execute: &namespace_ff6878b512b89ab2::function_bcdd8958faa3f63b, #var_fe0e62bba060478e: #"hash_acf8828e1be3f348"}, {
    #execute: &namespace_b57d3f6e99f615fe::function_bcdd8958faa3f63b, #var_fe0e62bba060478e: #"hash_6e4be9ca1c6f94c"}, {
    #execute: &namespace_289f383f7afd552c::function_bcdd8958faa3f63b, #var_fe0e62bba060478e: #"hash_711abfae8818f88a"}, {
    #execute: &namespace_50685f569b0b612f::function_bcdd8958faa3f63b, #var_fe0e62bba060478e: #"hash_8f874c86ba6e603d"}, {
    #execute: &namespace_3de1d658cf6efb87::function_bcdd8958faa3f63b, #var_fe0e62bba060478e: #"hash_606cf2ac9d492559"}];
  namespace_a7211835085600d5::function_670daf9bf33064ab(#"hash_14b84c237e411165", #"hash_4670d9548e1da722", var_12bebcba26ae4bdc);
}