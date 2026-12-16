/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_540a62162cef20f0.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_311ceee0479ff157;
#using script_3d91366b290e8832;
#using script_407972ed40797fe5;
#using script_4775ad0a02cebe9c;
#using script_5151aa1c43d055dc;
#using script_629fd7d4479d556d;
#using script_678806a161fee2b3;
#using script_6995a3eb7d571a9f;
#using script_778531fe28c80026;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_9c38de505200a0ad;

function private autoexec __init__system__() {
  system::register(#"hash_b2882a6d533d0a38", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"mutant_injection", #"use", &function_c311a6e3210783c3);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"hash_a3297583b6e264ec", #"use", &function_c311a6e3210783c3);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"mutant_injection", #"hash_7e229a719d57bfe1", &function_dfb0fe380a2f5f86);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"hash_a3297583b6e264ec", #"hash_7e229a719d57bfe1", &function_dfb0fe380a2f5f86);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_mutant_injection_OS", "evt_ztron_mutant_injection_start");
  level thread function_8e6f42288af40642();
}

function function_8e6f42288af40642() {
  waitframe();
  level utility::registersharedfunc(#"mutant_injection", #"hash_d2f6004b101d75ea", &function_c059fcb8b93ffa03);
  level utility::registersharedfunc(#"zm_dinj", #"hash_d2f6004b101d75ea", &function_c059fcb8b93ffa03);
  level utility::registersharedfunc(#"mutant_injection", #"hash_4835b3d8a19d1fd5", &function_20f3890e6cfc0e4);
  level utility::registersharedfunc(#"zm_dinj", #"hash_4835b3d8a19d1fd5", &function_20f3890e6cfc0e4);
  level utility::registersharedfunc(#"mutant_injection", #"hash_37fa5a9389061f40", &function_e838b0a95cb15fd6);
  level utility::registersharedfunc(#"zm_dinj", #"hash_37fa5a9389061f40", &function_e838b0a95cb15fd6);
  level utility::registersharedfunc(#"mutant_injection", #"hash_2a99682c5fc5e5ab", &function_9ad2bb8e50961dd2);
  level utility::registersharedfunc(#"zm_dinj", #"hash_2a99682c5fc5e5ab", &function_9ad2bb8e50961dd2);
}

function function_9ad2bb8e50961dd2(var_84db2d2a9ac4b4d4) {
  self.ztron.var_607326a01e81ad4f = &function_42e7ea288d2f4227;
}

function function_42e7ea288d2f4227() {
  if(self.ztron.var_2ef5d1deee23fc89) {
    self notify(#"mutantinjection_exit");
  }
}

function function_e838b0a95cb15fd6(var_84db2d2a9ac4b4d4) {
  level endon(#"ztron_game_is_over");
  self endon(#"death_or_disconnect");

  if(isarray(var_84db2d2a9ac4b4d4)) {
    foreach(note in var_84db2d2a9ac4b4d4) {
      self endon(note);
    }
  }

  duration = 45;

  if(isDefined(self.var_601e02a7a3cf108f.itembundle)) {
    itemdata = namespace_bf36a39c10a995db::function_998f2b10462afbf4(self.var_601e02a7a3cf108f.itembundle);
    duration = namespace_5dacfe5e65973b06::function_10777122eee28fa8(itemdata.duration);
  }

  duration = utility::function_4b74c15943231980(duration);

  while(self.var_5b2350918da14d25) {
    waitframe();
  }

  start_time = gettime();
  self.var_d0ad45ee045f5167 = start_time + duration;
  self.var_c6059f9f285eb6f0 = start_time;

  while(gettime() < self.var_d0ad45ee045f5167) {
    var_ca9fe654e96763bb = (self.var_d0ad45ee045f5167 - gettime()) / duration;
    self setclientomnvar("ui_zm_zm_minj_progress", var_ca9fe654e96763bb);
    waitframe();
  }

  self setclientomnvar("ui_zm_zm_minj_progress", 0);
  self.var_d0ad45ee045f5167 = undefined;
  self.var_c6059f9f285eb6f0 = undefined;
  self notify(#"mutant_injection_time_out");
}

function private function_dfb0fe380a2f5f86(params) {
  return isPlayer(self) && !killstreak::function_e39ecdb6e8092826() && !namespace_5dacfe5e65973b06::function_32883fa42c326520() && !self getcamerathirdperson() && !level utility::flag("ztron_cutscene") && self isonground();
}

function function_9cdbe50399a4b30a(player, type = "zm_minj", bundle) {
  self notify(#"hash_9e952f61167db796");
  self endon(#"hash_9e952f61167db796");
  player endon(#"disconnect");
  var_1c32fc3def91de25 = type == "zm_dinj";
  player.ztron.var_2ef5d1deee23fc89 = 1;
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_mutant_injection_OS", player.origin);
  player val::set("ztron_mutant_injection", "weapon_switch", 1);
  player val::set("ztron_mutant_injection", "melee", 1);
  player.ztron.var_ccae92f84b4e34b2 = 1;

  if(isDefined(player.ztron.currentweapon)) {
    player takeweapon(player.ztron.currentweapon);
  }

  player killstreaks::awardkillstreak(type, "other", undefined, undefined, undefined, 1);
  var_9ac8395af2f8d3ea = player killstreaks::getkillstreakinslot(1);
  success = player killstreaks::triggerkillstreak(var_9ac8395af2f8d3ea, 1);

  if(!success) {
    player val::reset_all("ztron_mutant_injection");
    player.ztron.var_2ef5d1deee23fc89 = undefined;
    player function_a2c25676aebe9ff9();
  } else {
    if(!namespace_bf36a39c10a995db::function_4b0636e7b2fc461f()) {
      player.var_5b2350918da14d25 = 1;
      player thread function_a4c520f07f0bc43c();
    }

    player notify(#"hash_463ac41b7bf90869");
    player.ztron.var_74a3707334cfe144 = 1;
    player namespace_50e888b3bf11cfc3::function_79d64be315aa51c9(4);
    player namespace_bb872699c4855b6e::function_4ea454cb6435a318();
    player.ztron.var_54df4fa299d172d2 = 1;
    player.ztron.var_557a2e6d2ffa015c = 1;
    player.ztron.var_8a46e28ad02229a8 = 1;
    player.var_601e02a7a3cf108f.itembundle = bundle;

    if(!isDefined(player.ztron.var_a6cc3941355a4845)) {
      player.ztron.var_a6cc3941355a4845 = "ztron_player_trail_" + player.ztron.color;
      playFXOnTag(utility::getfx(player.ztron.var_a6cc3941355a4845), player, "tag_origin");
    }

    player thread function_c653ad3b67743d5f();
    player thread function_80e0c0b19820605d();
    player thread function_8358183514901ca8(var_1c32fc3def91de25);
  }

  player killstreaks::removekillstreak(1);
  return success;
}

function function_c311a6e3210783c3(params) {
  player = params.player;

  if(player killstreak::function_e39ecdb6e8092826()) {
    return 0;
  }

  if(params.bundle.ref == "ztron_disciple_injection") {
    streakname = "zm_dinj";
  } else {
    streakname = "zm_minj";
  }

  return function_9cdbe50399a4b30a(player, streakname, params.bundle);
}

function private function_a4c520f07f0bc43c(time) {
  self notify(#"hash_b927580d3082fb26");
  self endon(#"hash_b927580d3082fb26");
  self endon(#"disconnect");
  self endon(#"returned_to_human");
  self endon(#"mutant_injecton_instant_exit");

  while(!namespace_bf36a39c10a995db::function_4b0636e7b2fc461f()) {
    waitframe();
  }

  self.var_5b2350918da14d25 = undefined;
}

function private function_c653ad3b67743d5f() {
  self notify(#"hash_d6ab2eeee70eeee8");
  self endon(#"hash_d6ab2eeee70eeee8");
  self endon(#"disconnect");
  msg = utility::waittill_any_return("returned_to_human", "mutant_injecton_instant_exit");
  val::reset_all("ztron_mutant_injection");
  self.ztron.var_74a3707334cfe144 = 0;
  self.ztron.var_54df4fa299d172d2 = 0;
  self.ztron.var_557a2e6d2ffa015c = 0;
  self.ztron.var_8a46e28ad02229a8 = undefined;
  self.ztron.var_2ef5d1deee23fc89 = undefined;
  self.ztron.var_607326a01e81ad4f = undefined;
  self.var_5b2350918da14d25 = undefined;

  if(isDefined(self.ztron.var_a6cc3941355a4845)) {
    stopFXOnTag(utility::getfx(self.ztron.var_a6cc3941355a4845), self, "tag_origin");
    self.ztron.var_a6cc3941355a4845 = undefined;
  }

  if(isDefined(level.ztron.var_8a9067aa4cd65369) && level.ztron.var_8a9067aa4cd65369.Freecam == 0) {
    namespace_50e888b3bf11cfc3::function_79d64be315aa51c9(5);
  } else if(self.ztron.var_a46fa357ac82e4a != 5) {
    namespace_50e888b3bf11cfc3::function_9d2ce447580a6290();
    namespace_5dacfe5e65973b06::freezeplayercontrols(0);
    thread namespace_50e888b3bf11cfc3::function_3f5f4767374bb6c7();
  }

  namespace_bb872699c4855b6e::function_4ea454cb6435a318();

  if(msg == "mutant_injecton_instant_exit") {
    thread function_9be05153cade8f47();
  } else {
    utility::function_7c10ea82c1e305b8("ztron_player_trail_fx", self.ztron.color);
  }

  thread namespace_5dacfe5e65973b06::function_985a085be4ea0ba4();
  function_a2c25676aebe9ff9();
}

function private function_9be05153cade8f47() {
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");
  self waittill(#"returned_to_human");

  if(!isDefined(self.ztron.vehicle)) {
    utility::function_7c10ea82c1e305b8("ztron_player_trail_fx", self.ztron.color);
  }
}

function private function_8358183514901ca8(var_1c32fc3def91de25) {
  self notify(#"hash_4009ccba0ccd23f2");
  self endon(#"hash_4009ccba0ccd23f2");
  self endon(#"disconnect");
  self endon(#"returned_to_human");
  self endon(#"mutant_injecton_instant_exit");
  utility::waittill_any_ents(level, "ztron_exit_taken", level, "ztron_teleporter_taken", self, "cutscene_played", self, "ztron_player_dump_vehicle");

  if(var_1c32fc3def91de25) {
    thread namespace_543b7a436c37c5c8::function_6fa2b0b46d2abcf7(1);
    return;
  }

  thread namespace_72e1451c3da970dd::function_6fa2b0b46d2abcf7(1);
}

function private function_80e0c0b19820605d() {
  self notify(#"hash_3c4055391b39a8c6");
  self endon(#"hash_3c4055391b39a8c6");
  self endon(#"disconnect", #"returned_to_human");
  self waittill(#"mutant_injection_transform_interrupt");
  waitframe();
  function_a2c25676aebe9ff9();
}

function private function_a2c25676aebe9ff9() {
  namespace_388683a08a841bc8::function_85196995466c1a41();
  self.ztron.var_ccae92f84b4e34b2 = 0;
}

function function_c059fcb8b93ffa03(target, damagescale) {
  return 2000;
}

function function_20f3890e6cfc0e4() {
  config = {};
  config.var_48388e1c9593fba0 = 10;
  return config;
}