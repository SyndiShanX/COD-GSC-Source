/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_341a012b76248cee.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using script_25632053f2663648;
#using script_33b5501b1af0e7d9;
#using script_5c9c11d1cc293dbf;
#using script_6592742921d4bd1c;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace pap_quest;

function private autoexec __init__system__() {
  system::register(#"hash_69a26aa656916aca", undefined, undefined, &init);
}

function init() {
  if(level.mapname != "zm_sat_mantis") {
    return;
  }

  if(!getmatchrulesdata("zmData", "papQuest")) {
    if(utility::issharedfuncdefined(#"hash_69a26aa656916aca", #"hash_c87b411e7826157c")) {
      level thread utility::callsharedfunc(#"hash_69a26aa656916aca", #"hash_c87b411e7826157c");
    }

    return;
  }

  level utility::flag_wait("zm_quest_initialized");
  function_17b3a1e03970ae7e();
  level utility::flag_wait_all("scriptables_ready", "destructibles_ready", "common_items_init");
  level utility::registersharedfunc(#"zm_quest", #"hash_9b839bc2ba7777ff", &function_99235977fdf12feb);
  level.var_c5f7d1ce60726379 = zm_quest::get_quest(#"hash_69a26aa656916aca");
  level val::set(#"hash_69a26aa656916aca", "task_logic_activate", 0);
  function_a44e495a059d950d();
  level zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"hash_69a26aa656916aca");

  level thread function_93c240a01cfb71b4();
}

function function_99235977fdf12feb() {
  return zm_quest::function_99235977fdf12feb(#"hash_69a26aa656916aca");
}

function private function_a44e495a059d950d() {
  namespace_c358c502db1450a7::init();
  namespace_4ce8ccb0ce5a23f6::init();
  namespace_575f4843912c9847::init();
  namespace_8d749fb13cfa52::init();
}

function private function_17b3a1e03970ae7e() {
  zm_quest::function_3c363613c60958f5(#"hash_69a26aa656916aca");
  zm_quest::register_quest_step(#"hash_69a26aa656916aca", #"hash_5db21f5065eba2db", &namespace_c358c502db1450a7::execute, &namespace_c358c502db1450a7::cleanup);
  zm_quest::register_quest_step(#"hash_69a26aa656916aca", #"hash_b360f453042e4d5e", &namespace_4ce8ccb0ce5a23f6::execute, &namespace_4ce8ccb0ce5a23f6::cleanup);
  zm_quest::register_quest_step(#"hash_69a26aa656916aca", #"hash_28d63457c71bcedb", &namespace_575f4843912c9847::execute, &namespace_575f4843912c9847::cleanup);
  zm_quest::register_quest_step(#"hash_69a26aa656916aca", #"hash_5dc84c538a9da0b6", &namespace_8d749fb13cfa52::execute, &namespace_8d749fb13cfa52::cleanup);
}

function private function_93c240a01cfb71b4() {
  level endon(#"game_ended");
  level utility::flag_wait("<dev string:x24>");
  utility::flag_set("<dev string:x30>");
}

# /