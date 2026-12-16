/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\ob\systems\ob_music.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_3ab6e780a7cbd499;
#using scripts\common\spatial_zone_container.gsc;
#using script_7c5632db7555b4f5;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_bb51c84aaaa8188f;

function autoexec main() {
  thread function_ba67e9aa0a798d20();
}

function function_ba67e9aa0a798d20() {
  if(level.gametypebundle.var_c27b5e2901d81fa7) {
    return;
  }

  level musicbank_utility::function_237aede9267c8f53();
  level thread function_fa939d87aa0ec954();
  level callback::add(#"player_connect", &on_player_connect);
  level callback::add(#"player_spawned", &on_player_spawn);
  level callback::add(#"player_death", &on_player_death);
  level callback::add("player_region_difficulty_change", &function_b99e1ffe0d7d679c);
  level callback::add("on_ob_infil_start_music", &function_8cf1ee912a898c4f);
  level callback::add("on_ob_infil_complete", &on_ob_infil_complete);
  level thread function_e3c69adbb5f073e3();
}

function function_e3c69adbb5f073e3() {
  utility::flag_wait("activity_nexus_init_complete");
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_51c99577e034e7b8);
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_bbfe69caf3c664e7);
  activity_common::function_2dd4f07fa5c3e911("PlayerAbandon", &function_926c5f61ded55005);
  activity_common::function_2dd4f07fa5c3e911("PlayerEnteredAwarenessZone", &function_469df3af3aed22c3);
  activity_common::function_2dd4f07fa5c3e911("PlayerExitedAwarenessZone", &function_acb8e346c0ed5429);
  activity_common::function_2dd4f07fa5c3e911("ActivitySuccess", &function_b5845d145b2e1eb9);
  activity_common::function_2dd4f07fa5c3e911("ActivityFailure", &function_144a88bf8ca442d4);
}

function on_player_connect(sparams) {
  musicbank_utility::function_c5abc550e9f75f30();

  if(isDefined(self.var_61a7b5db3cf27971)) {
    self.var_61a7b5db3cf27971["isWithinMusicAwarenessZone_Contract"] = 0;
    self.var_61a7b5db3cf27971["isWithinMusicAwarenessZone_Activity"] = 0;
  }
}

function on_player_spawn(sparams) {
  thread function_f38728afc2151f12();
}

function on_player_death(sparams) {}

function function_8cf1ee912a898c4f(sparams) {
  var_217abee662607976 = 0;
  var_4d8ee06315fd4755 = getdvarint(@ "hash_ee88beebf586b9f6", 0);

  if(var_4d8ee06315fd4755 >= 1) {
    var_217abee662607976 = 1;
  }

  if(getdvarint(@ "ob_codmas", 0)) {
    level musicbank_utility::function_5aca66c390aa347d(level.players, #"infil_codmas");
    return;
  }

  if(var_217abee662607976) {
    level musicbank_utility::function_5aca66c390aa347d(level.players, #"infil_daisy");
    return;
  }

  level musicbank_utility::function_5aca66c390aa347d(level.players, #"infil");
}

function on_ob_infil_complete(sparams) {}

function function_51c99577e034e7b8(var_8fb6571535ac1544) {
  activity = self;

  if(namespace_4a69edc3725e741::function_34024c4b393d3065(activity)) {
    return;
  }
}

function function_bbfe69caf3c664e7(var_8fb6571535ac1544) {
  activity = self;
  player_list = var_8fb6571535ac1544.playerlist;

  if(namespace_4a69edc3725e741::function_34024c4b393d3065(activity)) {
    return;
  }

  if(activity_instance_common::getactivitystate(activity) == "Ended") {
    return;
  }
}

function function_926c5f61ded55005(var_8fb6571535ac1544) {
  activity = self;
  player_list = var_8fb6571535ac1544.playerlist;

  if(namespace_4a69edc3725e741::function_34024c4b393d3065(activity)) {
    return;
  }

  if(activity_instance_common::getactivitystate(activity) == "Ended") {
    return;
  }
}

function function_469df3af3aed22c3(var_8fb6571535ac1544) {}

function function_acb8e346c0ed5429(var_8fb6571535ac1544) {}

function function_b5845d145b2e1eb9(var_8fb6571535ac1544) {}

function function_144a88bf8ca442d4(var_8fb6571535ac1544) {}

function function_b99e1ffe0d7d679c(params) {
  if(isDefined(params) && isDefined(params.player)) {
    if(isDefined(params.new_difficulty)) {
      if(params.new_difficulty != params.var_705eae6dbfaf5fad) {}
    }
  }
}

function function_f38728afc2151f12() {
  self notify(#"hash_3b81f97ce85ab24e");
  self endon(#"hash_3b81f97ce85ab24e");
  self endon(#"hash_e0d522a9528cbaf7");
  self endon(#"death_or_disconnect");

  if(self.var_61a7b5db3cf27971["isWithinMusicAwarenessZone_Contract"] || self.var_61a7b5db3cf27971["isWithinMusicAwarenessZone_Activity"]) {
    return;
  }

  level utility::flag_wait("ob_infil_completed");
  var_f38874d9fbc4aa1a = 120;
  var_f3ab5ed9fbeac170 = 360;

  while(true) {
    wait randomintrange(var_f38874d9fbc4aa1a, var_f3ab5ed9fbeac170 + 1);
    level musicbank_utility::function_5aca66c390aa347d(self, #"ambient_oneshot");
    wait 50;
  }
}

function function_a21b9cecb6565243() {
  self notify(#"hash_10d095a8268907a2");
  self endon(#"hash_10d095a8268907a2");
  self notify(#"hash_e0d522a9528cbaf7");
}

function private function_fa939d87aa0ec954() {
  level.var_26d1b073efd0335e = [];
  level.var_f5cd7f797882eaf1 = [];
  level utility::flag_wait("ob_infil_completed");
  spatial_zone_container::function_3e5d25f80be6b5d1("contract_music_awareness_zones", &function_8d009b00791d7cd7, &function_f33a8bfc1ad2542f, "music_awareness_zone");
  spatial_zone_container::function_3e5d25f80be6b5d1("activity_music_awareness_zones_outer", &function_a791ad7d862fac84, &function_c0004460ecb25047, "music_awareness_zone_outer");
  spatial_zone_container::function_3e5d25f80be6b5d1("activity_music_awareness_zones_inner", &function_a791ad7d862fac84, &function_835f2074cc7682b6, "music_awareness_zone_inner");
}

function function_859fd7ab75f367c2(activityinstance) {
  spatial_zone_container::addspatialzone(activityinstance, "music_awareness_zone");
  level.var_26d1b073efd0335e[level.var_26d1b073efd0335e.size] = activityinstance;
}

function function_96d2da3192b28f8f(activityinstance, var_263d1e33a7809fac, originfuncparams) {
  originfunc = &function_25d147aa431c5f9d;

  if(isfunction(var_263d1e33a7809fac)) {
    originfunc = var_263d1e33a7809fac;
  } else {
    activityinstance.var_99b47cf515042728 = var_263d1e33a7809fac;
  }

  sphereradius = 2750;
  spatial_zone_container::function_5252f95edcf9e32c(activityinstance, "music_awareness_zone", originfunc, originfuncparams);
  spatial_zone_container::function_847140d2863dfbf8(activityinstance, "music_awareness_zone", undefined, sphereradius);
  level.var_26d1b073efd0335e[level.var_26d1b073efd0335e.size] = activityinstance;
}

function function_25d147aa431c5f9d(activityinstance) {
  return activityinstance.var_99b47cf515042728.origin;
}

function function_be4c0727a998b18b(activityinstance) {
  if(arraycontains(level.var_26d1b073efd0335e, activityinstance)) {
    level.var_26d1b073efd0335e = arrayremove(level.var_26d1b073efd0335e, activityinstance);
    playersinzone = spatial_zone_container::function_84f653d797112085(activityinstance, "music_awareness_zone");
    level musicbank_utility::function_4f253fd35ec68cbc(playersinzone, #"activity_loop");
    spatial_zone_container::function_a16a7e6ae5875495(activityinstance, "music_awareness_zone");

    foreach(player in playersinzone) {
      player thread function_f38728afc2151f12();
    }
  }
}

function private function_8d009b00791d7cd7() {
  return level.var_26d1b073efd0335e;
}

function private function_f33a8bfc1ad2542f(params) {
  if(params.enteredzone) {
    level musicbank_utility::function_5aca66c390aa347d(params.player, #"activity_loop");
    params.player function_a21b9cecb6565243();
    return;
  }

  level musicbank_utility::function_4f253fd35ec68cbc(params.player, #"activity_loop");
  params.player thread function_f38728afc2151f12();
}

function function_ef5b9bf8dee0f26d(activityinstance, outerradius = 5500, innerradius = 2750) {
  centerpoint = activity_instance_common::function_776ee11e7acc64a5(activityinstance);
  spatial_zone_container::function_847140d2863dfbf8(activityinstance, "music_awareness_zone_outer", centerpoint, outerradius);
  spatial_zone_container::function_847140d2863dfbf8(activityinstance, "music_awareness_zone_inner", centerpoint, innerradius);
  level.var_f5cd7f797882eaf1[level.var_f5cd7f797882eaf1.size ?? 0] = activityinstance;
}

function function_3d5e3c9ec30e3784(activityinstance) {
  if(arraycontains(level.var_f5cd7f797882eaf1, activityinstance)) {
    level.var_f5cd7f797882eaf1 = arrayremove(level.var_f5cd7f797882eaf1, activityinstance);
    var_7ed10ead5eb0e88 = spatial_zone_container::function_84f653d797112085(activityinstance, "music_awareness_zone_outer");
    level musicbank_utility::function_4f253fd35ec68cbc(var_7ed10ead5eb0e88, #"hash_be559511face0ed3");
    spatial_zone_container::function_a16a7e6ae5875495(activityinstance, "music_awareness_zone_outer");
    var_1dfb2f518ecf327f = spatial_zone_container::function_84f653d797112085(activityinstance, "music_awareness_zone_inner");
    level musicbank_utility::function_4f253fd35ec68cbc(var_1dfb2f518ecf327f, #"hash_db843624c3113cac");
    spatial_zone_container::function_a16a7e6ae5875495(activityinstance, "music_awareness_zone_inner");

    foreach(player in var_1dfb2f518ecf327f) {
      player notify(#"hash_ffb436e99e18122d");
      player thread function_f38728afc2151f12();
    }
  }
}

function private function_a791ad7d862fac84() {
  return level.var_f5cd7f797882eaf1;
}

function private function_c0004460ecb25047(params) {
  if(params.enteredzone) {
    level musicbank_utility::function_5aca66c390aa347d(params.player, #"hash_be559511face0ed3");
    params.player function_a21b9cecb6565243();
    return;
  }

  level musicbank_utility::function_4f253fd35ec68cbc(params.player, #"hash_be559511face0ed3");
  params.player thread function_f38728afc2151f12();
}

function private function_835f2074cc7682b6(params) {
  if(params.enteredzone) {
    level thread function_1cc83c2e3d3e5dd4(params.player);
    params.player function_a21b9cecb6565243();
    return;
  }

  params.player notify(#"hash_ffb436e99e18122d");
  level musicbank_utility::function_5aca66c390aa347d(params.player, #"hash_be559511face0ed3");
}

function private function_1cc83c2e3d3e5dd4(player) {
  self notify(#"hash_dddf65b127179bd8");
  self endon(#"hash_dddf65b127179bd8");
  player endon(#"hash_ffb436e99e18122d");
  var_714119a55cc5037d = 0;

  while(true) {
    var_b4c57459986d7577 = player.sentientattackercount;

    if(var_b4c57459986d7577 >= 4 && !var_714119a55cc5037d) {
      var_714119a55cc5037d = 1;
      level musicbank_utility::function_5aca66c390aa347d(player, #"hash_db843624c3113cac");
    } else if(var_b4c57459986d7577 < 1 && var_714119a55cc5037d) {
      var_714119a55cc5037d = 0;
      level musicbank_utility::function_5aca66c390aa347d(player, #"hash_be559511face0ed3");
    }

    wait 0.5;
  }
}