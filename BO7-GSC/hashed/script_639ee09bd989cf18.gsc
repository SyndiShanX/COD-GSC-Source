/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_639ee09bd989cf18.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_3d91366b290e8832;
#using script_407972ed40797fe5;
#using script_5151aa1c43d055dc;
#using script_678806a161fee2b3;
#using script_6995a3eb7d571a9f;
#using script_778531fe28c80026;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_eacf3b44b2942985;

function private autoexec __init__system__() {
  system::register(#"hash_d6c2b4380429f28", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"remote_robot", #"use", &function_41912221b1a55d23);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"remote_robot", #"hash_7e229a719d57bfe1", &function_dfb0fe380a2f5f86);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_remote_robot_OS", "evt_ztron_pickup_sentry_consumed");
  level thread function_8e6f42288af40642();
}

function function_8e6f42288af40642() {
  waitframe();
  level utility::registersharedfunc(#"juggernaut", #"hash_218fc0adf5bd9638", &function_1bda120643e3c1e1);
}

function private function_dfb0fe380a2f5f86(params) {
  return isPlayer(self) && !self.ztron.var_c516f6d55a2165b4 && !self.var_e39ecdb6e8092826 && !self.ztron.var_2ef5d1deee23fc89 && !self getcamerathirdperson() && !level utility::flag("ztron_cutscene");
}

function function_41912221b1a55d23(params) {
  player = params.player;
  player endon(#"disconnect");
  player.ztron.var_c516f6d55a2165b4 = 1;
  player.var_e6e285922d86ab7f = 1;
  player.var_b8a3eb3d2a1c3998 = 1;
  player.var_adc43141e2117c18 = 1;
  player.ignoreskydiving = 1;
  player.var_7193c22a10fb5738 = 1;
  player.var_bcf0a081c3d4a305 = 1;
  player.var_32b5f6d602b8ffc8 = 1;
  player.var_f59b131f877a229e = 1;
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_remote_robot_OS", player.origin);
  player namespace_5dacfe5e65973b06::function_cfec1a67cabe8e3e(1);
  player val::set("ztron_remote_robot", "weapon_switch", 1);
  player val::set("ztron_remote_robot", "melee", 1);
  player.ztron.var_ccae92f84b4e34b2 = 1;
  player.ztron.var_5e0a7c3a863694bf = params.bundle;

  if(isDefined(player.ztron.currentweapon)) {
    player takeweapon(player.ztron.currentweapon);
  }

  player killstreaks::awardkillstreak("remote_robot", "other", undefined, undefined, undefined, 1);
  var_9ac8395af2f8d3ea = player killstreaks::getkillstreakinslot(1);
  var_1a5b9c05424c49c4 = self.ztron.var_a46fa357ac82e4a;
  player namespace_50e888b3bf11cfc3::function_e6efe0f15a6ec3f4(var_1a5b9c05424c49c4);
  success = player killstreaks::triggerkillstreak(var_9ac8395af2f8d3ea, 1);

  if(!success) {
    player val::reset_all("ztron_remote_robot");
    player.ztron.var_c516f6d55a2165b4 = undefined;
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
    player val::set("topdowncamera", "prone", 0);
    player val::set("topdowncamera", "crouch", 0);

    if(!isDefined(player.ztron.var_be849c9149bbfc7a)) {
      player.ztron.var_be849c9149bbfc7a = "ztron_player_trail_" + player.ztron.color;
      playFXOnTag(utility::getfx(player.ztron.var_be849c9149bbfc7a), player, "tag_origin");
    }

    player thread function_c04c6d2f8db542cf();
    player thread function_393f81255d676000();
  }

  player killstreaks::removekillstreak(1);
  player namespace_5dacfe5e65973b06::function_cfec1a67cabe8e3e(0, 1);
  return success;
}

function function_1bda120643e3c1e1(time) {
  if(isDefined(self.ztron.var_5e0a7c3a863694bf)) {
    itemdata = namespace_bf36a39c10a995db::function_998f2b10462afbf4(self.ztron.var_5e0a7c3a863694bf);
    return int(namespace_5dacfe5e65973b06::function_10777122eee28fa8(itemdata.duration));
  }

  return time;
}

function private function_a4c520f07f0bc43c(time) {
  self notify(#"hash_342e6356f7f8811a");
  self endon(#"hash_342e6356f7f8811a");
  self endon(#"disconnect");
  self endon(#"remote_robot_ended");

  while(!namespace_bf36a39c10a995db::function_4b0636e7b2fc461f()) {
    waitframe();
  }

  self.var_5b2350918da14d25 = undefined;
}

function private function_c04c6d2f8db542cf() {
  self notify(#"hash_a4078113973fd696");
  self endon(#"hash_a4078113973fd696");
  self endon(#"disconnect");
  self waittill(#"remote_robot_ended");
  val::reset_all("ztron_remote_robot");
  self.ztron.var_74a3707334cfe144 = 0;
  self.ztron.var_54df4fa299d172d2 = 0;
  self.ztron.var_557a2e6d2ffa015c = 0;
  self.ztron.var_8a46e28ad02229a8 = undefined;
  self.ztron.var_c516f6d55a2165b4 = undefined;

  if(isDefined(self.ztron.var_be849c9149bbfc7a)) {
    stopFXOnTag(utility::getfx(self.ztron.var_be849c9149bbfc7a), self, "tag_origin");
    self.ztron.var_be849c9149bbfc7a = undefined;
  }

  if(isDefined(level.ztron.var_8a9067aa4cd65369) && level.ztron.var_8a9067aa4cd65369.Freecam == 0) {
    namespace_50e888b3bf11cfc3::function_79d64be315aa51c9(5);
  } else if(self.ztron.var_a46fa357ac82e4a != 5) {
    namespace_50e888b3bf11cfc3::function_9d2ce447580a6290();
    namespace_5dacfe5e65973b06::freezeplayercontrols(0);
    thread namespace_50e888b3bf11cfc3::function_3f5f4767374bb6c7();
  }

  namespace_bb872699c4855b6e::function_4ea454cb6435a318();
  utility::function_7c10ea82c1e305b8("ztron_player_trail_fx", self.ztron.color);
  thread namespace_5dacfe5e65973b06::function_985a085be4ea0ba4();
  function_a2c25676aebe9ff9();
}

function private function_393f81255d676000() {
  self notify(#"hash_784579105d241594");
  self endon(#"hash_784579105d241594");
  self endon(#"disconnect");
  self endon(#"remote_robot_ended");
  utility::waittill_any_ents(level, "ztron_exit_taken", level, "ztron_teleporter_taken", self, "cutscene_played", self, "ztron_player_dump_vehicle");
  self notify(#"hash_a0fa485c49c43c68", 1);
}

function private function_a2c25676aebe9ff9() {
  namespace_388683a08a841bc8::function_85196995466c1a41();
  self.ztron.var_ccae92f84b4e34b2 = 0;
}