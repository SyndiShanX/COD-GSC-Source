/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_18cb3a93ce5acf2.gsc
*********************************************/

#using script_16ea1b94f0f381b3;
#using script_3758d933d1f9f2a4;
#using script_4b94ecf8923b8f55;
#using scripts\common\utility;
#using scripts\mp\damage;

#namespace namespace_df3116f98819b59;

function autoexec main() {
  utility::registersharedfunc(#"zm_dinj", #"init", &init);
}

function private init() {
  utility::registersharedfunc(#"zm_dinj", #"hash_f752c690ca79f0ea", &function_5146ce3fa9d3d5c1);
  utility::registersharedfunc(#"zm_dinj", #"hash_17c91ce4dce6bbaa", &function_81fc8ad4da036927);
  utility::registersharedfunc(#"zm_dinj", #"hash_5eae82035c6d6076", &function_f52477aade327e95);
  utility::registersharedfunc(#"zm_dinj", #"hash_63554db87d064a6b", &function_a3f71ecb6eb404cc);
  utility::registersharedfunc(#"zm_dinj", #"hash_737633f5a317c5cf", &function_5da7e225cbfb13ae);
  utility::registersharedfunc(#"zm_dinj", #"hash_e6ac4e1cf74f15eb", &function_a0db5a69b95b2fa6);
  utility::registersharedfunc(#"zm_dinj", #"hash_9b359784e8530f5", &function_ba3d79cb556f9f5a);
  utility::registersharedfunc(#"zm_dinj", #"hash_d2f6004b101d75ea", &function_c059fcb8b93ffa03);
  utility::registersharedfunc(#"zm_dinj", #"give_ammo", &full_ammo::function_cf46f312587658ee);
  utility::registersharedfunc(#"zm_dinj", #"hash_828e82c992ab103b", &function_604d404203181323);
  utility::registersharedfunc(#"zm_dinj", #"hash_25813f7a5a02ae90", &function_c700123edd4ca05f);
  utility::registersharedfunc(#"zm_dinj", #"scream", &function_ba1287ece709a0eb);
  utility::registersharedfunc(#"zm_dinj", #"hash_73388df4a8875c87", &function_8f9f9a1061809b7a);
  namespace_a2ac018b5e2d48d3::init();
  level thread register_on_kill_medal();
}

function private register_on_kill_medal() {
  level utility::flag_wait("StartGameTypeCallbackFinished");

  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    bundle = level.streakglobals.streakbundles["zm_dinj"];

    if(bundle.mutantinjectiondata.var_46baaf51940dbaae != "") {
      weapon_name = utility::function_d0cb6b33aff40a94(bundle.mutantinjectiondata.var_46baaf51940dbaae);

      if(isDefined(weapon_name)) {
        utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", weapon_name, &on_killed_medal);
      }
    }
  }
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_rapid_kill", "zm_dinj", sweapon);
  }

  if(isDefined(self.rapidkill_data)) {
    if(isDefined(self.rapidkill_data["zm_dinj"]) && self.rapidkill_data["zm_dinj"].rapidkill_count == 15) {
      namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_embracedarkness");

      if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
        utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_embracedarkness");
      }
    }
  }

  if(utility::issharedfuncdefined(#"medal", #"track_scorestreak_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_scorestreak_kill", "zm_dinj", victim);
  }
}

function private function_5146ce3fa9d3d5c1(config, streakinfo) {
  namespace_a2ac018b5e2d48d3::function_5146ce3fa9d3d5c1(config, streakinfo);

  if(isDefined(self.var_601e02a7a3cf108f)) {
    self.var_601e02a7a3cf108f.var_20b536a9378bf072 = 1;
    self.var_601e02a7a3cf108f.var_351060baffe07228 = 1;
  }
}

function private function_81fc8ad4da036927() {
  namespace_a2ac018b5e2d48d3::function_81fc8ad4da036927();
}

function private function_f52477aade327e95(radius) {
  return namespace_a2ac018b5e2d48d3::function_f52477aade327e95(radius);
}

function private function_a3f71ecb6eb404cc(target) {
  return namespace_a2ac018b5e2d48d3::function_a3f71ecb6eb404cc(target);
}

function private function_5da7e225cbfb13ae(target) {
  return namespace_a2ac018b5e2d48d3::function_5da7e225cbfb13ae(target);
}

function private function_a0db5a69b95b2fa6(var_9c59d77c78951729 = 0, var_5db1c89714d236fd = 0) {
  namespace_a2ac018b5e2d48d3::function_a0db5a69b95b2fa6(var_9c59d77c78951729, var_5db1c89714d236fd);
}

function private function_ba3d79cb556f9f5a(target, vectortotarget, dismember, damagescale) {
  namespace_a2ac018b5e2d48d3::function_ba3d79cb556f9f5a(target, vectortotarget, dismember, damagescale);
}

function private function_c059fcb8b93ffa03(target, damagescale) {
  return namespace_a2ac018b5e2d48d3::function_c059fcb8b93ffa03(target, damagescale);
}

function private function_604d404203181323() {
  thread namespace_a2ac018b5e2d48d3::function_604d404203181323();
}

function private function_c700123edd4ca05f() {
  thread namespace_a2ac018b5e2d48d3::function_c700123edd4ca05f();
}

function private function_ba1287ece709a0eb() {
  thread namespace_a2ac018b5e2d48d3::function_ba1287ece709a0eb();
}

function private function_8f9f9a1061809b7a(params) {
  var_580de0a0e4070215 = 30;

  if(params.idamage >= var_580de0a0e4070215 && self.health > 1) {
    damage = params.idamage >= self.health ? self.health - 1 : params.idamage;
    var_ca02bfdd611a56f4 = self.health;
    damage::preplayerdamaged(params.einflictor, params.eattacker, self, damage, params.idflags, params.smeansofdeath, params.objweapon, params.vpoint, params.vdir, params.shitloc, 0, 0, #"none");
    damage::finishplayerdamagewrapper(params.einflictor, params.eattacker, damage, params.idflags, params.smeansofdeath, 0, params.objweapon, params.vpoint, params.vdir, params.shitloc, 0, 0, #"none", 1);
    damage::postplayerdamaged(params.einflictor, params.eattacker, self, damage, params.idflags, params.smeansofdeath, params.objweapon, params.vpoint, params.vdir, params.shitloc, 0, 0, #"none", 0, 0, var_ca02bfdd611a56f4);
    self.health = max(self.health, 2);
  }
}