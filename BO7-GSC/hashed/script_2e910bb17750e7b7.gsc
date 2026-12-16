/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2e910bb17750e7b7.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using script_7f66f07e6c7f10d3;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\gametypes\common;
#using scripts\mp\weapons;

#namespace skill_crit_chain_speed_boost;

function private autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"crit_chain_speed_boost", &init);
}

function private init() {
  utility::registersharedfunc(#"crit_chain_speed_boost", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"crit_chain_speed_boost", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  level callback::add(#"on_ai_killed", &function_9238338f068b6568);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"crit_chain_speed_boost"][rarity];
  var_1fbcd7f03d9a866c = utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_b2b4e96608452e3d, "No Crits Streak Required is defined for Crit Chain Speed Boost");
  var_d7e948beccc7bf2a = utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_a5d8bbb134440613, "No Chain Time Window is defined for Crit Chain Speed Boost");
  var_39cb857719e8f3ce = utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_726f5e44eb7bc299, "No Boost Duration is defined for Crit Chain Speed Boost");
  var_b2a793a44db51748 = utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_ebf3a580754ab697, "No Max Stackable Duration is defined for Crit Chain Speed Boost");
  var_8c11ac947531381d = utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_5535418e79e5f302, "No Speed Boost Factor is defined for Crit Chain Speed Boost");
  data = namespace_f38c32a1da95aa5e::function_b1bc7585877a1c3b(var_1fbcd7f03d9a866c, var_d7e948beccc7bf2a, var_39cb857719e8f3ce, var_b2a793a44db51748, "crit_chain_speed_boost_kill_chain");
  data.var_8c11ac947531381d = var_8c11ac947531381d;
  self.var_c15d2322994640f = data;
  return true;
}

function private function_c51f1692ecb73bfe() {
  self notify(#"hash_44015f4aaf5ee7b7");
  function_fbd2dea11644ab9b();
  self.var_c15d2322994640f = undefined;
}

function private function_9238338f068b6568(params) {
  attacker = params.eattacker;

  if(!attacker.var_c15d2322994640f) {
    return;
  }

  var_12d0969f3b60f33e = attacker;
  data = var_12d0969f3b60f33e.var_c15d2322994640f;
  debug_enabled = getdvarint(@ "hash_cd81eafb4c7122e3", 0);

  if(params.victim.last_dmg_struct.biscritical) {
    result = var_12d0969f3b60f33e namespace_f38c32a1da95aa5e::function_9f90663225cff18c(data, debug_enabled);

    if(result.var_cb880b6019a11a8e) {
      var_12d0969f3b60f33e thread function_de8dc2702243b9e7(data, result.var_2ca1cd018ecc2b85);
    }

    return;
  }

  var_12d0969f3b60f33e namespace_f38c32a1da95aa5e::function_eb29e53e2d6556b3(data, debug_enabled);
}

function private function_de8dc2702243b9e7(data, var_39cb857719e8f3ce) {
  self notify("fd77f278b5e66301");
  self endon("fd77f278b5e66301");
  self endon(#"hash_44015f4aaf5ee7b7");
  self endon(#"death_or_disconnect");
  var_6b3038b8c446034e = weapons::function_1a21795a419517d7();

  if(var_6b3038b8c446034e) {
    if(!common::function_8ff835bf23198a0("skill_crit_chain_speed_boost")) {
      common::function_ac4bf3256b2545e3("skill_crit_chain_speed_boost", data.var_8c11ac947531381d);
    }
  } else if(!weapons::function_67041fa03f87323c("skill_crit_chain_speed_boost")) {
    weapons::addextramovespeed("skill_crit_chain_speed_boost", data.var_8c11ac947531381d);
  }

  weapons::updatemovespeedscale();
  wait var_39cb857719e8f3ce;
  function_fbd2dea11644ab9b();
}

function private function_fbd2dea11644ab9b() {
  if(!isPlayer(self)) {
    return;
  }

  var_6b3038b8c446034e = weapons::function_1a21795a419517d7();

  if(var_6b3038b8c446034e) {
    if(common::function_8ff835bf23198a0("skill_crit_chain_speed_boost")) {
      common::function_d85a92c557ea5a52("skill_crit_chain_speed_boost");
    }
  } else if(weapons::function_67041fa03f87323c("skill_crit_chain_speed_boost")) {
    weapons::removeextramovespeed("skill_crit_chain_speed_boost");
  }

  weapons::updatemovespeedscale();
}