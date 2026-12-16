/************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_rh_coffin.gsc
************************************************************************/

#using script_2e008c550c5daf6d;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_6fdd3441d03510fe;

function private autoexec __init__system__() {
  system::register(#"hash_ddc3b13b7768dfa2", undefined, undefined, &function_b6be002ded91274c);
}

function private function_b6be002ded91274c() {
  if(!getdvarint(@ "hash_4564bbcd614eb648", 0)) {
    return;
  }

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  level callback::add("rh_toys_set", &function_8b42f6b34089b053);

  if(!getdvarint(@ "hash_7ae1c9d5cf785e78", 0)) {
    level utility::flag_wait_or_timeout("rh_validation_set", 120);
  }

  if(!level.var_addeeb62309a41c6 && !getdvarint(@ "hash_7ae1c9d5cf785e78", 0)) {
    return;
  }

  level thread function_8fc7769142efc2a6();
}

function function_8b42f6b34089b053(params) {
  player = params.player;
  map = params.map;

  if(isDefined(player)) {
    if(!isDefined(player.var_fcb89b0f4082ab)) {
      player.var_fcb89b0f4082ab = [];
    }

    var_7c170ceae0649b57 = [#"teamselect", player getentitynumber()];

    if(player namespace_e9202f9dfde1fc3a::function_f27e07a464c02090(map)) {
      if(map == "zm_sat_firefly") {
        s_loc = function_1a46198dffca67a3("1");
        var_955933aa93471359 = spawnscriptable(%"hash_1fe73125f4807aa5", s_loc.origin, s_loc.angles, undefined, var_7c170ceae0649b57);
        player.var_fcb89b0f4082ab[player.var_fcb89b0f4082ab.size] = var_955933aa93471359;
      } else if(map == "zm_sat_ruby") {
        s_loc = function_1a46198dffca67a3("2");
        var_955933aa93471359 = spawnscriptable(%"hash_784d0f605e424377", s_loc.origin, s_loc.angles, undefined, var_7c170ceae0649b57);
        player.var_fcb89b0f4082ab[player.var_fcb89b0f4082ab.size] = var_955933aa93471359;
      } else if(map == "zm_sat_mantis") {
        s_loc = function_1a46198dffca67a3("3");
        var_955933aa93471359 = spawnscriptable(%"hash_710bceeae6bbc2db", s_loc.origin, s_loc.angles, undefined, var_7c170ceae0649b57);
        player.var_fcb89b0f4082ab[player.var_fcb89b0f4082ab.size] = var_955933aa93471359;
      } else if(map == "zm_sat_locust") {
        s_loc = function_1a46198dffca67a3("5");
        var_955933aa93471359 = spawnscriptable(%"hash_260c0eeb4cffbe71", s_loc.origin, s_loc.angles, undefined, var_7c170ceae0649b57);
        player.var_fcb89b0f4082ab[player.var_fcb89b0f4082ab.size] = var_955933aa93471359;
      } else if(map == "zm_sat_hornet") {
        s_loc = function_1a46198dffca67a3("4");
        var_955933aa93471359 = spawnscriptable(%"hash_784d10605e42452a", s_loc.origin, s_loc.angles, undefined, var_7c170ceae0649b57);
        player.var_fcb89b0f4082ab[player.var_fcb89b0f4082ab.size] = var_955933aa93471359;
      } else if(map == "zm_sat_scarab") {
        s_loc = function_1a46198dffca67a3("6");
        var_955933aa93471359 = spawnscriptable(%"hash_477b41eb17a3aa26", s_loc.origin, s_loc.angles, undefined, var_7c170ceae0649b57);
        player.var_fcb89b0f4082ab[player.var_fcb89b0f4082ab.size] = var_955933aa93471359;
      }
    }

    if(player.var_fcb89b0f4082ab.size == 6) {
      foreach(toy in player.var_fcb89b0f4082ab) {
        toy utility::function_7c10ea82c1e305b8("glow", "on");
      }
    }
  }
}

function function_1a46198dffca67a3(id) {
  a_structs = utility::getStructArray("bird", "targetname");

  if(!isDefined(a_structs) || a_structs.size == 0) {
    return;
  }

  foreach(struct in a_structs) {
    if(!isDefined(struct)) {
      continue;
    }

    if(id == struct.script_noteworthy) {
      return struct;
    }
  }
}

function function_8fc7769142efc2a6() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x45>", "<dev string:x45>", &function_53a94fda630b047);
  devgui::function_77df7fe7dd273e10();
}

function function_53a94fda630b047() {
  var_7c170ceae0649b57 = [#"teamselect", level.players[0] getentitynumber()];
  s_loc = function_1a46198dffca67a3("<dev string:x54>");
  var_955933aa93471359 = spawnscriptable(%"hash_1fe73125f4807aa5", s_loc.origin, s_loc.angles, undefined, var_7c170ceae0649b57);
  s_loc = function_1a46198dffca67a3("<dev string:x56>");
  var_955933aa93471359 = spawnscriptable(%"hash_784d0f605e424377", s_loc.origin, s_loc.angles, undefined, var_7c170ceae0649b57);
  s_loc = function_1a46198dffca67a3("<dev string:x58>");
  var_955933aa93471359 = spawnscriptable(%"hash_710bceeae6bbc2db", s_loc.origin, s_loc.angles, undefined, var_7c170ceae0649b57);
  s_loc = function_1a46198dffca67a3("<dev string:x5a>");
  var_955933aa93471359 = spawnscriptable(%"hash_260c0eeb4cffbe71", s_loc.origin, s_loc.angles, undefined, var_7c170ceae0649b57);
  s_loc = function_1a46198dffca67a3("<dev string:x5c>");
  var_955933aa93471359 = spawnscriptable(%"hash_784d10605e42452a", s_loc.origin, s_loc.angles, undefined, var_7c170ceae0649b57);
  s_loc = function_1a46198dffca67a3("<dev string:x5e>");
  var_955933aa93471359 = spawnscriptable(%"hash_477b41eb17a3aa26", s_loc.origin, s_loc.angles, undefined, var_7c170ceae0649b57);
}

# /