/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4be763b5d72cb9e0.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_380ce71bf263d28b;
#using script_3940e26d28ff3a75;
#using script_678806a161fee2b3;
#using script_6d87e612fb874e64;
#using script_76f5f1eaf33e3f1b;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_79ba78308411d12d;

function private autoexec __init__system__() {
  system::register(#"hash_13450acf303c37aa", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"timepiece", #"use", &Use);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"timepiece", #"hash_3836c356bfe5bc30", &function_2c983537c15e53e7);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"timepiece", #"hash_1f119304435ec399", &function_b7a27dd4748b6f36);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_timepiece_OS", "evt_ztron_pickup_timepiece_consumed");
}

function private Use(params) {
  item = params.scriptable;
  player = params.player;

  if(item.inuse) {
    return;
  }

  if(level.ztron.var_821569a51a0437ae) {
    if(level.ztron.var_5c68ef607a79b127 >= 5) {
      return;
    }

    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_timepiece_OS", item.origin);
    playFX(utility::getfx("ztron_fall_hundred_winning"), item.origin);
    level thread namespace_8898f05447e219f9::function_14c306bcc0c9e83f(undefined, item.origin);
    level.ztron.var_5c68ef607a79b127++;
    player.ztron.var_821569a51a0437ae.var_5c68ef607a79b127++;
    item.collected = 1;
    function_f9394471f59c77e1(item.var_d004656b8808ef51, 2);

    if(level.ztron.var_3ec5e0368fd535e4) {
      if(level.ztron.var_65e2da2977d085ff.var_8f9c170d5e9ba5ba && level.ztron.var_5c68ef607a79b127 == 5) {
        level namespace_4f98d1d7dc3196d::function_f7216127c5e1d966(1);
      }
    }
  }

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 5) {
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_timepiece_OS", player.origin);
    item namespace_ddd5a5669abed3a6::function_8eea95d472f7372a(player);
    endpos = player.origin + (0, 0, 2000);
  }

  item namespace_bf36a39c10a995db::function_f580915d21ddba69(player, endpos);
}

function private function_2c983537c15e53e7(params) {
  params.var_8bb8a5f40b911466 = 1;
  return params;
}

function private function_b7a27dd4748b6f36(item, params) {
  item.origin += (0, 0, 12);

  if(level.ztron.var_821569a51a0437ae) {
    item.var_d004656b8808ef51 = level.ztron.var_a72e8e079aa93eae;
    level.ztron.var_a72e8e079aa93eae++;
    function_f9394471f59c77e1(item.var_d004656b8808ef51, 1);
  }

  if(level.ztron.var_3ec5e0368fd535e4) {
    level.ztron.var_65e2da2977d085ff.var_8f9c170d5e9ba5ba++;
  }

  item thread function_84071e36a4c99c84();
}

function private function_84071e36a4c99c84() {
  self waittill(#"death");

  if(level.ztron.var_821569a51a0437ae) {
    if(!self.collected) {
      function_f9394471f59c77e1(self.var_d004656b8808ef51, 3);
    }
  }
}

function private function_f9394471f59c77e1(var_d004656b8808ef51, newstate) {
  if(var_d004656b8808ef51 < 0 || var_d004656b8808ef51 >= 5) {
    return;
  }

  shift = var_d004656b8808ef51 * 2;
  oldstate = level.ztron.var_9bacf7922735dc6f >> shift & 3;
  level.ztron.var_9bacf7922735dc6f = level.ztron.var_9bacf7922735dc6f - (oldstate << shift) + (newstate << shift);
  setomnvar("ui_ztron_blitz_pip_state", level.ztron.var_9bacf7922735dc6f);
}