/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1dfa855dd6304b95.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_459d37d348a75c7f;
#using scripts\mp\shadow_rift_common.gsc;
#using scripts\mp\ammomods\cryofreeze.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\utility\player_utility;

#namespace namespace_41b03d88b6db8098;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"magnet_pulse", &init);
}

function init() {
  utility::registersharedfunc(#"magnet_pulse", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"magnet_pulse", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"magnet_pulse", #"hash_8698c290a2e85469", &function_23a1359020b364ea);
}

function private function_1d90cbdf72a8d431(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"magnet_pulse"][rarity];
  return {
    #var_69a6c84e9f55233f: #"magnet_pulse", #var_2a910b69b3bb40ff: &namespace_56c17948148b183f::function_93ea8042dfa88681, #var_cd966cebcdbab3d8: var_337abaf6a67108d0.var_4e355c3c50d9a8f0, #var_208fba7948fe48b8: var_337abaf6a67108d0.var_d6b91051efd5578f ?? 0, #var_2d4747165fd1fa98: var_337abaf6a67108d0.var_72bf767a7eabff53 ?? 0, #var_64fd0199cd05a380: var_337abaf6a67108d0.var_e50e65e43ce98a89 ?? 0, #var_572c7ae9a110d22e: var_337abaf6a67108d0.var_429f24c9bf2c52dd ?? 0, #var_96b1503d8f721a99: (var_337abaf6a67108d0.var_2bf86d464f09284a ?? 0) * 1000, #var_2e3e905d8c3c5be4: var_337abaf6a67108d0.var_f74109a80b7c422f, #var_6266f2b8df829229: var_337abaf6a67108d0.var_15e2fb163f22d664, #var_5084498c41a47752: (var_337abaf6a67108d0.var_8654ec5f916db371 ?? 0) * 1000, #var_1e10035c05af2275: var_337abaf6a67108d0.var_e139550f6d68955e, #var_1683a5293a6f33b8: (var_337abaf6a67108d0.var_319ccc012cb3a1fd ?? 0) * 1000, #var_9e90aec24d13d1e: var_337abaf6a67108d0.var_c411d16a3e585009, #var_424a36eddaf06f4e: var_337abaf6a67108d0.var_720e8961c43c9c5e, #var_675add54f325c39d: var_337abaf6a67108d0.var_b7c66fd1b4c61184 ?? 0, #var_8c067c10e669edaa: var_337abaf6a67108d0.var_60dc4571a0973eaf ?? 0, #scriptable: var_337abaf6a67108d0.var_1d8e14e6cc61d282, #var_72a90f364689c62e: var_337abaf6a67108d0.var_3359883e45abde8a ?? 0
  };
}

function private function_9fa013dd9c4681cb(rarity) {
  self.var_fca33d81ac702bad = function_1d90cbdf72a8d431(rarity);
  assert(!callback::exists(#"hash_2f7a081cd065e655", &function_5e3e0df18122335a));
  callback::add(#"hash_2f7a081cd065e655", &function_5e3e0df18122335a);
  return true;
}

function private function_c51f1692ecb73bfe() {
  assert(callback::exists(#"hash_2f7a081cd065e655", &function_5e3e0df18122335a));
  callback::remove(#"hash_2f7a081cd065e655", &function_5e3e0df18122335a);
  self.var_fca33d81ac702bad = undefined;
}

function private function_23a1359020b364ea(var_337abaf6a67108d0) {
  return [var_337abaf6a67108d0.var_4e355c3c50d9a8f0];
}

function private function_352622e1196dec5c(player, dmgstruct) {
  primary_weapons = player getweaponslistprimaries();

  foreach(weapon in primary_weapons) {
    if(weapon == dmgstruct.objweapon && dmgstruct.smeansofdeath != "MOD_MELEE") {
      var_693c1efc3d0ff1ab = 1;
      break;
    }
  }

  return var_693c1efc3d0ff1ab;
}

function private function_f6437143ea4683f9(var_ae7d4ba6bd2188af) {
  if(!var_ae7d4ba6bd2188af.var_424a36eddaf06f4e || randomfloat(1) > var_ae7d4ba6bd2188af.var_424a36eddaf06f4e) {
    return false;
  }

  if(!var_ae7d4ba6bd2188af.var_9e90aec24d13d1e || var_ae7d4ba6bd2188af.var_9e90aec24d13d1e <= var_ae7d4ba6bd2188af.var_a0073a5a82ac02bc) {
    return false;
  }

  if(var_ae7d4ba6bd2188af.var_a93d2844cfc1261 > gettime()) {
    return false;
  }

  return true;
}

function private function_5e3e0df18122335a(dmg_struct) {
  if(!self.var_fca33d81ac702bad) {
    return;
  }

  ai = dmg_struct.victim ?? dmg_struct.evictim;

  if(player_utility::isfriendly(ai.team, self)) {
    return;
  }

  if(!function_352622e1196dec5c(self, dmg_struct)) {
    return;
  }

  if(self.var_fca33d81ac702bad.var_bbc5b4a1d39cc49 > gettime()) {
    return;
  }

  self.var_fca33d81ac702bad.var_bbc5b4a1d39cc49 = gettime() + self.var_fca33d81ac702bad.var_5084498c41a47752;

  if(!function_f6437143ea4683f9(self.var_fca33d81ac702bad)) {
    return;
  }

  function_55ca66ff007bb4dc(ai, dmg_struct);
}

function private function_11c50928a2c88dbd() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(!isDefined(self.var_fca33d81ac702bad.var_a0073a5a82ac02bc)) {
    self.var_fca33d81ac702bad.var_a0073a5a82ac02bc = 0;
  }

  self.var_fca33d81ac702bad.var_a0073a5a82ac02bc++;
  wait self.var_fca33d81ac702bad.var_72a90f364689c62e;
  self.var_fca33d81ac702bad.var_a0073a5a82ac02bc--;
  self.var_fca33d81ac702bad.var_a93d2844cfc1261 = gettime() + self.var_fca33d81ac702bad.var_1683a5293a6f33b8;
}

function private function_55ca66ff007bb4dc(agent, dmg_struct) {
  thread function_11c50928a2c88dbd();
  agent namespace_6aaa7d28b5034da8::function_e6b7819ffce8e058(undefined, self, undefined, dmg_struct.sweapon, undefined, undefined, undefined, undefined, undefined, undefined, 0, self.var_fca33d81ac702bad);

  if(self.var_fca33d81ac702bad.var_6266f2b8df829229) {
    function_f94064d9efe7be58(agent.origin);
  }
}

function private function_f0202a15bae9c34a(owner) {
  assert(isPlayer(owner));

  if(utility::ent_flag("cryofreeze_active") || utility::ent_flag("frost_blast_active")) {
    return false;
  }

  if(player_utility::isfriendly(self.team, owner)) {
    return false;
  }

  return true;
}

function private function_73d8ab2d0acccfa(var_da55798eb12048a0) {
  return {
    #var_2a910b69b3bb40ff: var_da55798eb12048a0.var_2a910b69b3bb40ff, #var_a918ba3f449dc3e8: {
      #var_2a910b69b3bb40ff: var_da55798eb12048a0.var_2a910b69b3bb40ff, #var_c4f96328fd4914a2: var_da55798eb12048a0.var_208fba7948fe48b8, #var_cb3dac5950a83986: var_da55798eb12048a0.var_2d4747165fd1fa98, #var_c8e8a716bddec82a: var_da55798eb12048a0.var_64fd0199cd05a380
    }, #var_15b287b00f8a004a: 1
  };
}

function private function_f94064d9efe7be58(origin) {
  assert(self.var_fca33d81ac702bad);
  var_6d66ddd55deaa0c7 = gettime();
  var_ae7d4ba6bd2188af = self.var_fca33d81ac702bad;

  if(var_ae7d4ba6bd2188af.var_c00d92e26a13a8d3 > var_6d66ddd55deaa0c7) {
    return;
  }

  if(!var_ae7d4ba6bd2188af.var_2e3e905d8c3c5be4 || randomfloat(1) > var_ae7d4ba6bd2188af.var_2e3e905d8c3c5be4) {
    return 0;
  }

  var_b4ab105900dd4950 = function_73d8ab2d0acccfa(var_ae7d4ba6bd2188af);
  nearby_ai = getaiarrayinradius(origin, var_ae7d4ba6bd2188af.var_572c7ae9a110d22e);

  foreach(ai in nearby_ai) {
    if(!ai function_f0202a15bae9c34a(self)) {
      continue;
    }

    ai thread cryofreeze::function_78dcfeb8fef113fb(undefined, self, undefined, var_ae7d4ba6bd2188af.var_cd966cebcdbab3d8, origin, "torso_upper", undefined, undefined, undefined, undefined, var_b4ab105900dd4950);
  }

  var_ae7d4ba6bd2188af.var_c00d92e26a13a8d3 = var_6d66ddd55deaa0c7 + var_ae7d4ba6bd2188af.var_96b1503d8f721a99;
}