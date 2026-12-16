/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7e337abf7ba0dff5.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_2fe74ee229c972c3;
#using scripts\mp\shadow_rift_common.gsc;
#using scripts\mp\ammomods\cryofreeze.gsc;
#using script_7b1e082b2533e255;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\equipment;
#using scripts\mp\supers;

#namespace namespace_41b03d88b6db8098;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"magnet_pulse", &init);
}

function init() {
  utility::registersharedfunc(#"magnet_pulse", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"magnet_pulse", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"magnet_pulse", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"magnet_pulse", #"hash_8698c290a2e85469", &function_23a1359020b364ea);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_319ccc012cb3a1fd) {
    var_337abaf6a67108d0.var_4d49cd5cd81369d9 = var_337abaf6a67108d0.var_319ccc012cb3a1fd * 1000;
  }

  if(var_337abaf6a67108d0.var_8654ec5f916db371) {
    var_337abaf6a67108d0.var_b47d7f96cabbce05 = var_337abaf6a67108d0.var_8654ec5f916db371 * 1000;
  }

  if(var_337abaf6a67108d0.var_2bf86d464f09284a) {
    var_337abaf6a67108d0.var_b1d6fd78f0a3e742 = var_337abaf6a67108d0.var_2bf86d464f09284a * 1000;
  }
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  self.var_f550f5370fce247a = {
    #var_c00d92e26a13a8d3: undefined, #var_bbc5b4a1d39cc49: undefined, #var_a93d2844cfc1261: undefined, #var_a0073a5a82ac02bc: 0, #bundle: var_337abaf6a67108d0
  };
  assert(!callback::exists(#"hash_2f7a081cd065e655", &function_5e3e0df18122335a));
  callback::add(#"hash_2f7a081cd065e655", &function_5e3e0df18122335a);
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  assert(callback::exists(#"hash_2f7a081cd065e655", &function_5e3e0df18122335a));
  callback::remove(#"hash_2f7a081cd065e655", &function_5e3e0df18122335a);
  self.var_f550f5370fce247a = undefined;
}

function private function_23a1359020b364ea(var_337abaf6a67108d0) {
  return [var_337abaf6a67108d0.var_4e355c3c50d9a8f0];
}

function private function_352622e1196dec5c(player, dmgstruct) {
  means_of_death = dmgstruct.smeansofdeath;

  if(!means_of_death || !utility::isbulletdamage(means_of_death)) {
    return false;
  }

  weapon = dmgstruct.objweapon;

  if(!weapon || isnullweapon(weapon)) {
    return false;
  }

  if(isDefined(supers_mp::getsuperrefforsuperweapon(weapon)) || equipment_mp::function_65ff545a795c7f55(weapon) || weapon::iskillstreakweapon(weapon)) {
    return false;
  }

  return true;
}

function private function_f6437143ea4683f9(var_da55798eb12048a0, bundle) {
  if(!bundle.var_720e8961c43c9c5e || randomfloat(1) > bundle.var_720e8961c43c9c5e) {
    return false;
  }

  if(!bundle.var_c411d16a3e585009 || bundle.var_c411d16a3e585009 <= var_da55798eb12048a0.var_a0073a5a82ac02bc) {
    return false;
  }

  if(var_da55798eb12048a0.var_a93d2844cfc1261 > gettime()) {
    return false;
  }

  return true;
}

function private function_5e3e0df18122335a(dmg_struct) {
  var_da55798eb12048a0 = self.var_f550f5370fce247a;

  if(!var_da55798eb12048a0) {
    return;
  }

  ai = dmg_struct.victim ?? dmg_struct.evictim;

  if(player_utility::isfriendly(ai.team, self)) {
    return;
  }

  if(!function_352622e1196dec5c(self, dmg_struct)) {
    return;
  }

  bundle = var_da55798eb12048a0.bundle;

  if(var_da55798eb12048a0.var_bbc5b4a1d39cc49 > gettime()) {
    return;
  }

  var_da55798eb12048a0.var_bbc5b4a1d39cc49 = gettime() + (bundle.var_b47d7f96cabbce05 ?? 0);

  if(!function_f6437143ea4683f9(var_da55798eb12048a0, bundle)) {
    return;
  }

  function_55ca66ff007bb4dc(ai, dmg_struct, var_da55798eb12048a0, bundle);
}

function private function_11c50928a2c88dbd(var_da55798eb12048a0, bundle) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  var_da55798eb12048a0.var_a0073a5a82ac02bc++;
  wait bundle.var_3359883e45abde8a ?? 0;
  var_da55798eb12048a0.var_a0073a5a82ac02bc--;
  var_da55798eb12048a0.var_a93d2844cfc1261 = gettime() + (bundle.var_4d49cd5cd81369d9 ?? 0);
}

function private function_55ca66ff007bb4dc(agent, dmg_struct, var_da55798eb12048a0, bundle) {
  thread function_11c50928a2c88dbd(var_da55798eb12048a0, bundle);
  var_6a188e30b2349ea1 = function_616355f405682410(bundle);
  agent namespace_6aaa7d28b5034da8::function_e6b7819ffce8e058(undefined, self, undefined, dmg_struct.sweapon, undefined, undefined, undefined, undefined, undefined, undefined, 0, var_6a188e30b2349ea1);

  if(bundle.var_15e2fb163f22d664) {
    function_f94064d9efe7be58(agent.origin, var_da55798eb12048a0, bundle);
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

function private function_616355f405682410(bundle) {
  return {
    #var_2a910b69b3bb40ff: &namespace_56c17948148b183f::function_93ea8042dfa88681, #var_69a6c84e9f55233f: #"magnet_pulse", #var_1e10035c05af2275: bundle.var_e139550f6d68955e, #var_675add54f325c39d: bundle.var_b7c66fd1b4c61184 ?? 0, #var_8c067c10e669edaa: bundle.var_60dc4571a0973eaf ?? 0, #scriptable: bundle.var_1d8e14e6cc61d282, #var_72a90f364689c62e: bundle.var_3359883e45abde8a ?? 0
  };
}

function private function_73d8ab2d0acccfa(bundle) {
  return {
    #var_2a910b69b3bb40ff: &namespace_56c17948148b183f::function_93ea8042dfa88681, #var_a918ba3f449dc3e8: {
      #var_2a910b69b3bb40ff: &namespace_56c17948148b183f::function_93ea8042dfa88681, #var_c4f96328fd4914a2: bundle.var_d6b91051efd5578f ?? 0, #var_cb3dac5950a83986: bundle.var_72bf767a7eabff53 ?? 0, #var_c8e8a716bddec82a: bundle.var_e50e65e43ce98a89 ?? 0
    }, #var_15b287b00f8a004a: 1
  };
}

function private function_f94064d9efe7be58(origin, var_da55798eb12048a0, bundle) {
  var_6d66ddd55deaa0c7 = gettime();

  if(var_da55798eb12048a0.var_c00d92e26a13a8d3 > var_6d66ddd55deaa0c7) {
    return;
  }

  if(!bundle.var_f74109a80b7c422f || randomfloat(1) > bundle.var_f74109a80b7c422f) {
    return 0;
  }

  var_b4ab105900dd4950 = function_73d8ab2d0acccfa(bundle);
  nearby_ai = getaiarrayinradius(origin, bundle.var_429f24c9bf2c52dd ?? 0);

  foreach(ai in nearby_ai) {
    if(!ai function_f0202a15bae9c34a(self)) {
      continue;
    }

    ai thread cryofreeze::function_78dcfeb8fef113fb(undefined, self, undefined, bundle.var_4e355c3c50d9a8f0, origin, "torso_upper", undefined, undefined, undefined, undefined, var_b4ab105900dd4950);
  }

  var_da55798eb12048a0.var_c00d92e26a13a8d3 = var_6d66ddd55deaa0c7 + (bundle.var_b1d6fd78f0a3e742 ?? 0);
}