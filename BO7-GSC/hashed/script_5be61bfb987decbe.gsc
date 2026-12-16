/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5be61bfb987decbe.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using script_1eeb27472f818925;
#using script_35efc59124dbb5db;
#using script_6f175ab567ad9495;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_b059317c43d6d0fe;

function private autoexec __init__system__() {
  system::register(#"hash_fceafdb93947e902", undefined, undefined, &init);
}

function init() {
  if(level.mapname != "zm_sat_mantis" || getdvarint(@ "hash_bb4d4e9d5661c0f9", 1) == 0) {
    return;
  }

  level utility::flag_wait("zm_quest_initialized");
  function_17b3a1e03970ae7e();
  level utility::flag_wait_all("scriptables_ready", "destructibles_ready", "subclass_to_aitype_map_initialized");
  level utility::registersharedfunc(#"zm_quest", #"hash_26021a109fbc8bae", &function_99235977fdf12feb);
  level.var_ebfb26f91bd45893 = zm_quest::get_quest(#"hash_fceafdb93947e902");
  function_a44e495a059d950d();

  function_3fb403c6a6712f17();

  level zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"hash_fceafdb93947e902");
  thread function_4e7e6dd52c2e7070();
}

function function_99235977fdf12feb() {
  return zm_quest::function_99235977fdf12feb(#"hash_fceafdb93947e902");
}

function private function_a44e495a059d950d() {
  namespace_e5bec19a2173f137::init();
  namespace_779bcd4e2a6ac44b::init();
}

function private function_17b3a1e03970ae7e() {
  zm_quest::function_3c363613c60958f5(#"hash_fceafdb93947e902");
  zm_quest::register_quest_step(#"hash_fceafdb93947e902", #"hash_6c2da3f3db4721a8", &namespace_e5bec19a2173f137::execute, &namespace_e5bec19a2173f137::cleanup);
  zm_quest::register_quest_step(#"hash_fceafdb93947e902", #"hash_66d91a1c9c39b198", &namespace_779bcd4e2a6ac44b::execute, &namespace_779bcd4e2a6ac44b::cleanup);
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

  var_76bbe6805465d1a4 = zm_quest::get_quest(#"hash_14b84c237e411165");
  var_76bbe6805465d1a4 utility::ent_flag_wait("zm_quest_completed");
  var_12bebcba26ae4bdc = [{
    #execute: &namespace_e5bec19a2173f137::function_bcdd8958faa3f63b, #var_fe0e62bba060478e: #"hash_6c2da3f3db4721a8"}, {
    #execute: &namespace_779bcd4e2a6ac44b::function_bcdd8958faa3f63b, #var_fe0e62bba060478e: #"hash_66d91a1c9c39b198"}];
  namespace_a7211835085600d5::function_670daf9bf33064ab(#"hash_fceafdb93947e902", #"hash_4670d9548e1da722", var_12bebcba26ae4bdc);
}

function private function_3fb403c6a6712f17() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x45>", "<dev string:x5c>", &function_d44c9471b7df7072);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x77>", "<dev string:x96>", &function_b86441d9db5fc360);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xb7>", "<dev string:xda>", &function_5ec173d5f2e32b2b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xfd>", "<dev string:x121>", &function_5ec174d5f2e32d5e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x144>", "<dev string:x169>", &function_5ec175d5f2e32f91);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x18c>", "<dev string:x1b3>", &function_ea30fa4215322518);
  devgui::function_77df7fe7dd273e10();
}

function private function_d44c9471b7df7072() {
  params = {
    #var_84ea737025f04638: 1, #var_9cd3dfcfb725da45: 1
  };
  namespace_e5bec19a2173f137::function_c2bbf456e65f6d7(params);
}

function private function_b86441d9db5fc360() {
  params = {
    #var_97be5bd2da2f08be: "<dev string:x1d4>", #var_84ea737025f04638: 1, #var_9cd3dfcfb725da45: 1
  };
  namespace_e5bec19a2173f137::function_c2bbf456e65f6d7(params);
}

function private function_5ec173d5f2e32b2b() {
  namespace_e5bec19a2173f137::function_f456a8cc7447551e(1);
}

function private function_5ec174d5f2e32d5e() {
  namespace_e5bec19a2173f137::function_f456a8cc7447551e(2);
}

function private function_5ec175d5f2e32f91() {
  namespace_e5bec19a2173f137::function_f456a8cc7447551e(3);
}

function private function_ea30fa4215322518() {
  namespace_e5bec19a2173f137::function_f456a8cc7447551e(0);
}

# /