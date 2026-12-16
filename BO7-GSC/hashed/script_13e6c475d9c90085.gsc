/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_13e6c475d9c90085.gsc
**********************************************/

#using script_318bf1750f5608d0;
#using script_31ee2a173f3499b7;
#using scripts\common\utility;

#namespace namespace_e1711960173e16b5;

function init() {
  level.ztron.challenges = [];
  level thread function_e8e9b762a6535cf0();
}

function registerchallenge(name, arenaname, var_bb294574c01861d3, var_76de5662df546e5, var_4833a13e0b45cfee = 1, var_183d7d35288c47c6 = undefined, var_9025ca374ee87f39 = undefined) {
  assert(isDefined(name), "<dev string:x24>");
  assert(!isDefined(level.ztron.challenges[name]), "<dev string:x4b>");

  if(isDefined(name)) {
    struct = spawnStruct();
    struct.name = name;
    struct.var_bb294574c01861d3 = var_bb294574c01861d3;
    struct.var_acd2c234854dbe93 = var_76de5662df546e5;
    struct.arenaname = arenaname;
    struct.var_4833a13e0b45cfee = var_4833a13e0b45cfee;
    struct.var_6000157c88b5cdfd = var_183d7d35288c47c6;
    struct.var_cd6baaff724ae07d = var_9025ca374ee87f39;
    level.ztron.challenges[name] = struct;

    namespace_a9612201fa22447e::function_b13bf7aa05e282b4(name);
  }
}

function function_7955c2c9c2ac986f(name) {
  return level.ztron.challenges[name];
}

function function_d013ebdd9c2ce720(name) {
  foreach(challenge in level.ztron.challenges) {
    if(challenge.arenaname == name) {
      return challenge;
    }
  }
}

function function_d6dad472bec7f9cd(name, var_4833a13e0b45cfee) {
  challenge = function_d013ebdd9c2ce720(name);

  if(!isDefined(challenge)) {
    return false;
  }

  if(challenge.istriggered) {
    return false;
  }

  if(challenge.var_4833a13e0b45cfee != var_4833a13e0b45cfee) {
    return false;
  }

  level thread function_8fee4e90e97aec7a(challenge);
  level thread function_66d466789bb6c1f4(challenge);
  return true;
}

function private function_8fee4e90e97aec7a(challenge) {
  challenge.istriggered = 1;
  level utility::flag_clear("ztron_challenge_round_spawning");
  level.ztron.var_18514f347c1a2c68 = challenge;
  level.ztron.var_1cf13cded1683a4e = challenge.var_6000157c88b5cdfd;
  level.ztron.var_cd6baaff724ae07d = challenge.var_cd6baaff724ae07d;
  challenge thread[[challenge.var_bb294574c01861d3]]();
  wait 0.1;
  level notify(#"challenge_ready", challenge.name);

  if(isDefined(level.ztron.var_cd3b78b45db638d8)) {
    namespace_652a29c8f9370278::function_13596b7af6f5a4b5(level.ztron.var_cd3b78b45db638d8);
  }
}

function function_66d466789bb6c1f4(challenge) {
  level endon(#"ztron_game_is_over");
  level waittill(#"round_over");

  if(isDefined(level.ztron.var_cd3b78b45db638d8)) {
    namespace_652a29c8f9370278::function_16b9e1ff92e4fb4(level.ztron.var_cd3b78b45db638d8);
  }

  if(isDefined(challenge.var_acd2c234854dbe93)) {
    challenge thread[[challenge.var_acd2c234854dbe93]]();
  }

  level.ztron.var_1cf13cded1683a4e = undefined;
  level.ztron.var_cd6baaff724ae07d = undefined;
  level.ztron.var_18514f347c1a2c68 = undefined;
  level.ztron.var_cd3b78b45db638d8 = undefined;
}

function function_e8e9b762a6535cf0() {
  self notify(#"hash_fe2a7c6fe449c899");
  self endon(#"hash_fe2a7c6fe449c899");

  if(!getdvarint(@ "hash_be920986e116ec4", 1) || level.ztron.var_371903e5801e0e08) {
    return;
  }

  level waittill(#"hash_a8a2c7299e389de5");

  foreach(challenge in level.ztron.challenges) {
    challenge.istriggered = 0;
  }

  level thread function_e8e9b762a6535cf0();
}