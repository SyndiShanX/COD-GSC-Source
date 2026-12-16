/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5fea35e4976ae063.gsc
**********************************************/

#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_b150e0e4f6c9a965;

function private autoexec __init__system__() {
  system::register(#"hash_94c83726b8992a3e", undefined, &function_4f34d06dd056537e, undefined);
}

function function_4f34d06dd056537e() {
  level thread function_10e8597be013f561();
}

function function_10e8597be013f561() {
  namespace_280f87ba3e1aae8a::function_118f0068f03dc97f(#"disable_purchases", &function_edddeaf4ae1291ed, &function_375b1e0b05bbbde0);
}

function function_edddeaf4ae1291ed() {
  level callback::add(#"player_spawned", &on_player_spawned);

  foreach(player in level.players) {
    player function_174c337ae60e88a3(1);
  }

  utility::callsharedfunc(#"hash_deff78a6c51cd2a3", #"hash_bec4853d43d80950", 1);
  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_375b1e0b05bbbde0() {
  level callback::remove(#"player_spawned", &on_player_spawned);

  foreach(player in level.players) {
    player function_174c337ae60e88a3(0);
  }

  utility::callsharedfunc(#"hash_deff78a6c51cd2a3", #"hash_bec4853d43d80950", 0);
  wait 1;

  iprintlnbold("<dev string:x55>");
}

function function_174c337ae60e88a3(var_94d1ab5da995e573) {
  self.var_432159241a2f9367 = var_94d1ab5da995e573;
  self.var_e830497a1d286f74 = var_94d1ab5da995e573;
  self.var_911bd09758d4df65 = var_94d1ab5da995e573;
  self.var_ffc5a77e036ba0f8 = var_94d1ab5da995e573;
  self.var_9ea907ee2ef3eaca = var_94d1ab5da995e573;
  level.var_c139731c583cae6b = var_94d1ab5da995e573;
  level.var_96d4f8dc0c3cfea3 = var_94d1ab5da995e573;
  self.var_e123173161bc9e58 = var_94d1ab5da995e573;
  self.var_73e2de392faa52c6 = var_94d1ab5da995e573;
  self.var_e3ece88b671c9b77 = var_94d1ab5da995e573;
  self.var_2314a9263fbe04b9 = var_94d1ab5da995e573;
}

function private on_player_spawned(params) {
  function_174c337ae60e88a3(1);
}