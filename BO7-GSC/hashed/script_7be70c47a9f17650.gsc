/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7be70c47a9f17650.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_5151aa1c43d055dc;
#using script_54a05cbb2455bc6f;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_33ec8ba9a5b9520d;

function private autoexec __init__system__() {
  system::register(#"hash_bea681fb7d0123a6", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"boots", #"use", &Use);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"boots", #"hash_7e229a719d57bfe1", &function_7d25c181433c3617);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"boots", #"canspawn", &function_87641838b6d07c);
  utility::add_fx("ztron_player_speed_boots", "vfx_sat_zm_boots_ztron");
}

function function_87641838b6d07c(params) {
  if(level.players.size == 1 && level.players[0] namespace_8ab6993a2b4bab2::function_6fcf7828e56ddf78(4)) {
    return false;
  }

  return true;
}

function function_7d25c181433c3617(params) {
  return !namespace_8ab6993a2b4bab2::function_6fcf7828e56ddf78(4);
}

function Use(params) {
  player = params.player;

  if(player namespace_8ab6993a2b4bab2::function_6fcf7828e56ddf78(4)) {
    return;
  }

  time = player namespace_5dacfe5e65973b06::function_10777122eee28fa8(25);
  player thread namespace_5dacfe5e65973b06::function_8ee472666b217faf(time);
  player thread function_2882aa808b4d6ea7(time);
  player thread function_b4791e57e04b282f();
}

function private function_2882aa808b4d6ea7(timeout) {
  self notify(#"hash_29d5a9285c69b2db");
  self endon(#"hash_29d5a9285c69b2db");
  self endon(#"disconnect");
  var_9a28d529f2dd6c01 = utility::getfx("ztron_player_speed_boots");
  stopFXOnTag(var_9a28d529f2dd6c01, self, "tag_origin");
  waitframe();
  playFXOnTag(var_9a28d529f2dd6c01, self, "tag_origin");
  msg = utility::waittill_any_timeout(timeout, "last_stand_enter", "death", "force_reset_speed");

  if(isDefined(self)) {
    stopFXOnTag(var_9a28d529f2dd6c01, self, "tag_origin");
  }
}

function private function_b4791e57e04b282f() {
  self endon(#"disconnect");
  self endon(#"hash_202c7f087d70fe78");
  utility::waittill_any("vehicle_enter", "slowed_by_hazard");

  if(isDefined(self)) {
    self notify(#"force_reset_speed");
  }
}