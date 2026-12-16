/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1c0e130ef62d5cd2.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_790c61e9438e5f33;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\common\utility;
#using scripts\mp\common\powerups\full_ammo;

#namespace namespace_11dd17ad181877f1;

function autoexec main() {
  utility::registersharedfunc(#"mutant_injection", #"init", &init);
  utility::registersharedfunc(#"mutant_injection", #"hash_e6956c3c0cf05895", &function_ad5970e75455ddc4);
}

function private init() {
  utility::registersharedfunc(#"mutant_injection", #"hash_f752c690ca79f0ea", &function_5146ce3fa9d3d5c1);
  utility::registersharedfunc(#"mutant_injection", #"hash_17c91ce4dce6bbaa", &function_81fc8ad4da036927);
  utility::registersharedfunc(#"mutant_injection", #"hash_5eae82035c6d6076", &function_f52477aade327e95);
  utility::registersharedfunc(#"mutant_injection", #"hash_63554db87d064a6b", &function_a3f71ecb6eb404cc);
  utility::registersharedfunc(#"mutant_injection", #"hash_737633f5a317c5cf", &function_5da7e225cbfb13ae);
  utility::registersharedfunc(#"mutant_injection", #"hash_e6ac4e1cf74f15eb", &function_a0db5a69b95b2fa6);
  utility::registersharedfunc(#"mutant_injection", #"hash_9b359784e8530f5", &function_ba3d79cb556f9f5a);
  utility::registersharedfunc(#"mutant_injection", #"hash_d2f6004b101d75ea", &function_c059fcb8b93ffa03);
  utility::registersharedfunc(#"mutant_injection", #"give_ammo", &full_ammo::function_cf46f312587658ee);
  utility::registersharedfunc(#"mutant_injection", #"hash_1fbae8a038b35137", &function_f989ee62e306cb1c);
  namespace_67fa68935c3d36e3::init();
  level thread register_on_kill_medal();
}

function private register_on_kill_medal() {
  level utility::flag_wait("StartGameTypeCallbackFinished");

  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    weapon_name = utility::function_d0cb6b33aff40a94(#"mutant_injection_cannon");

    if(isDefined(weapon_name)) {
      utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", weapon_name, &on_killed_medal);
    }
  }
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_rapid_kill", "zm_minj", sweapon);
  }

  if(isDefined(self.rapidkill_data)) {
    if(isDefined(self.rapidkill_data["zm_minj"]) && self.rapidkill_data["zm_minj"].rapidkill_count === 15) {
      namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_megalomaniac");

      if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
        utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_megalomaniac");
      }
    }
  }

  if(utility::issharedfuncdefined(#"medal", #"track_scorestreak_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_scorestreak_kill", "zm_minj", victim);
  }
}

function private function_5146ce3fa9d3d5c1(config, streakinfo) {
  namespace_67fa68935c3d36e3::function_5146ce3fa9d3d5c1(config, streakinfo);
}

function private function_81fc8ad4da036927() {
  namespace_67fa68935c3d36e3::function_81fc8ad4da036927();
}

function private function_f52477aade327e95(radius) {
  return namespace_67fa68935c3d36e3::function_f52477aade327e95(radius);
}

function private function_a3f71ecb6eb404cc(target) {
  return namespace_67fa68935c3d36e3::function_a3f71ecb6eb404cc(target);
}

function private function_5da7e225cbfb13ae(target) {
  return namespace_67fa68935c3d36e3::function_5da7e225cbfb13ae(target);
}

function private function_a0db5a69b95b2fa6(var_9c59d77c78951729 = 0, var_5db1c89714d236fd = 0) {
  namespace_67fa68935c3d36e3::function_a0db5a69b95b2fa6(var_9c59d77c78951729, var_5db1c89714d236fd);
}

function private function_ba3d79cb556f9f5a(target, vectortotarget, dismember, damagescale) {
  namespace_67fa68935c3d36e3::function_ba3d79cb556f9f5a(target, vectortotarget, dismember, damagescale);
}

function private function_c059fcb8b93ffa03(target, damagescale) {
  return namespace_67fa68935c3d36e3::function_c059fcb8b93ffa03(target, damagescale);
}

function private function_f989ee62e306cb1c(pos) {
  if(isDefined(level.var_d37769d867d961ac)) {
    var_8c4fe62d01999d1e = zone_manager::function_90e5c3e2272b0130(pos);

    if(isDefined(var_8c4fe62d01999d1e.zone_name) && arraycontains(level.var_d37769d867d961ac, var_8c4fe62d01999d1e.zone_name)) {
      return true;
    }
  }

  return false;
}

function private function_ad5970e75455ddc4(var_36d111777242349b) {
  if(!isDefined(level.var_d37769d867d961ac)) {
    level.var_d37769d867d961ac = [];
  }

  if(isarray(var_36d111777242349b)) {
    level.var_d37769d867d961ac = arraycombine(level.var_d37769d867d961ac, var_36d111777242349b);
    return;
  }

  level.var_d37769d867d961ac[level.var_d37769d867d961ac.size] = var_36d111777242349b;
}