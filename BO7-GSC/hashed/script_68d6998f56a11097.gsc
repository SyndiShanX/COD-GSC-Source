/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_68d6998f56a11097.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using script_69b551629233b3;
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

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(var_337abaf6a67108d0.var_b2b4e96608452e3d, "<dev string:x24>");
  assert(var_337abaf6a67108d0.var_a5d8bbb134440613, "<dev string:x63>");
  assert(var_337abaf6a67108d0.var_726f5e44eb7bc299, "<dev string:x9e>");
  assert(var_337abaf6a67108d0.var_ebf3a580754ab697, "<dev string:xd6>");
  assert(var_337abaf6a67108d0.var_5535418e79e5f302, "<dev string:x116>");
  var_87e881604f70094 = namespace_f38c32a1da95aa5e::function_b1bc7585877a1c3b(var_337abaf6a67108d0.var_b2b4e96608452e3d, var_337abaf6a67108d0.var_a5d8bbb134440613, var_337abaf6a67108d0.var_726f5e44eb7bc299, var_337abaf6a67108d0.var_ebf3a580754ab697, "crit_chain_speed_boost_kill_chain");
  self.var_f5e0c597f49bdc9a = {
    #var_1cd4c082a7787ec3: var_87e881604f70094, #bundle: var_337abaf6a67108d0
  };
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self notify(#"hash_44015f4aaf5ee7b7");
  function_fbd2dea11644ab9b();
  self.var_f5e0c597f49bdc9a = undefined;
}

function private function_9238338f068b6568(params) {
  attacker = params.eattacker;

  if(!attacker.var_f5e0c597f49bdc9a) {
    return;
  }

  var_12d0969f3b60f33e = attacker;
  var_da55798eb12048a0 = var_12d0969f3b60f33e.var_f5e0c597f49bdc9a;
  var_87e881604f70094 = var_da55798eb12048a0.var_1cd4c082a7787ec3;
  debug_enabled = getdvarint(@ "hash_cd81eafb4c7122e3", 0);

  if(params.victim.last_dmg_struct.biscritical) {
    result = var_12d0969f3b60f33e namespace_f38c32a1da95aa5e::function_9f90663225cff18c(var_87e881604f70094, debug_enabled);

    if(result.var_cb880b6019a11a8e) {
      var_12d0969f3b60f33e thread function_de8dc2702243b9e7(var_da55798eb12048a0.bundle, result.var_2ca1cd018ecc2b85);
    }

    return;
  }

  var_12d0969f3b60f33e namespace_f38c32a1da95aa5e::function_eb29e53e2d6556b3(var_87e881604f70094, debug_enabled);
}

function private function_de8dc2702243b9e7(bundle, var_39cb857719e8f3ce) {
  self notify(#"hash_62788e2955b924fa");
  self endon(#"hash_62788e2955b924fa");
  self endon(#"hash_44015f4aaf5ee7b7");
  self endon(#"death_or_disconnect");
  var_6b3038b8c446034e = weapons::function_1a21795a419517d7();

  if(var_6b3038b8c446034e) {
    if(!common::function_8ff835bf23198a0("skill_crit_chain_speed_boost")) {
      common::function_ac4bf3256b2545e3("skill_crit_chain_speed_boost", bundle.var_5535418e79e5f302);
    }
  } else if(!weapons::function_67041fa03f87323c("skill_crit_chain_speed_boost")) {
    weapons::addextramovespeed("skill_crit_chain_speed_boost", bundle.var_5535418e79e5f302);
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