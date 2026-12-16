/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_666b2bbf30439d42.gsc
**********************************************/

#using script_11eff7198823fe3d;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_1d595888aac12e52;
#using script_2a9058c1321cd25d;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using script_3ab6e780a7cbd499;
#using script_60cd1c57e94be8d7;
#using script_6e06c9de0f7c1b09;
#using scripts\mp\ob\ob_interactions_util.gsc;
#using script_96d3ed6f46e10f4;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\objidpoolmanager;

#namespace namespace_f972ffcce3f5fdbe;

function private autoexec __init__system__() {
  system::register(#"hash_af8d4c3f1ff37c49", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_CRADLE_VENTS", &activity_type_init);
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("REV_OB_CRADLE_VENTS", 0, &activity_start);
  activity_common::function_944074f3079c1d4e("REV_OB_CRADLE_VENTS", 1, &function_37706186cc6c49c4);
  activity_common::function_944074f3079c1d4e("REV_OB_CRADLE_VENTS", 2, &function_3141b82301be5fa6);
  activity_common::function_944074f3079c1d4e("REV_OB_CRADLE_VENTS", 3, &function_3bf7d480a498182b);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_5f44ea23013c5ab6, "REV_OB_CRADLE_VENTS");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_3e4a8bb61094f362, "REV_OB_CRADLE_VENTS");
  activity_common::function_2dd4f07fa5c3e911("PlayerEnteredAwarenessZone", &function_e7528ec0dc674858, "REV_OB_CRADLE_VENTS");
  activity_common::function_2dd4f07fa5c3e911("PlayerExitedAwarenessZone", &function_3541bd4a02a62c84, "REV_OB_CRADLE_VENTS");
  scriptable::scriptable_addusedcallbackbypart("hack_interaction", &function_9fa6944f86d0ee46);
  utility::add_fx("zombie_corpse_cleanup", "vfx_sat_wc_ai_cradle_soldier_death_01");
  utility::registersharedfunc("ob_cradle_vent", #"hack", &function_ac3e6139a6ee0916);
  utility::registersharedfunc("ob_cradle_vent", #"start_hacking", &function_bbedc08d62f07525);
  utility::registersharedfunc(#"hash_852092ab66793460", #"hash_a0e1817df2e33c21", &function_9fa6944f86d0ee46);
}

function private function_5f44ea23013c5ab6(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_29047ddb8e61612d = function_29cc3d70a6907827() ?? 0;
  namespace_4a69edc3725e741::function_f23bdcfc447427ae(undefined, var_29047ddb8e61612d, 100);
  namespace_e81a4357e5094976::function_639b0047db8aec67(self, "wcacradleventdestroy", player_list);
}

function activity_start() {
  self.var_91c91f4a631c481d = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.var_2fec9671ff3f4cb9 = [];
  self.var_8ca11f5c1e2869e3 = [];
  self.settings = self.var_91c91f4a631c481d.settings;
  self.center_point = activity_instance_common::function_776ee11e7acc64a5(self);
  self.difficulty_region = region_difficulty_manager::function_e95a73996d4d3229(self.center_point);
  self.var_4555610f800bc20b = ["marshall", "karma"];
  variance = self.settings.var_919a95606ef27729;
  self.var_c57f1a6a14851f6a = self.settings.var_c57f1a6a14851f6a + function_b941a040990bcfec(variance);
  self.var_677b2a56c9853d6f = self.settings.var_677b2a56c9853d6f + function_b941a040990bcfec(variance);
  self.var_c4817b30b2a54dd6 = self.settings.var_c4817b30b2a54dd6 + function_b941a040990bcfec(variance);
  self.var_814bf15337295ba4 = self.var_c57f1a6a14851f6a + self.var_677b2a56c9853d6f + self.var_c4817b30b2a54dd6;
  self.var_a451a1c23c51dd63 = self.settings.var_79eb6c35126058d ?? 20;
  self.var_5db7034c46afe8d0 = 0;
  additionalspawndata = self.additionalspawndata ?? {};
  tag = additionalspawndata.var_21ea8130f6617aaa ?? self.varianttag;
  namespace_9017da8912d774c5::function_8618ee5905c91177(tag);
  self.var_1b6d9fe7e499bf2f.activity_instance = self;
  self.var_1b6d9fe7e499bf2f.var_8741184584656cb5 = &function_b0fd89fbec5fd811;
  activity_instance_common::function_46135a69bddfec2c(self);
}

function function_37706186cc6c49c4() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  namespace_f30fb2b864275a6a::function_715467b4b7feb05a(self.var_1b6d9fe7e499bf2f, 3, undefined, 1, self.settings.var_22d9341b2feec89a);
  var_4e7195128558495c = namespace_20068dc888f24d36::function_fd8fc0e0d2300792(self.var_1b6d9fe7e499bf2f.origin);
  var_bc2921ba6cb6029e = namespace_20068dc888f24d36::function_fd8fc0e0d2300792(self.var_1b6d9fe7e499bf2f.angles);
  self.var_d452f2b39e3a7d71 = spawnscriptable(%"ob_cradle_vent", var_4e7195128558495c, var_bc2921ba6cb6029e);
  self.var_d452f2b39e3a7d71.activity_instance = self;
  self.var_d452f2b39e3a7d71.objectivemarker = namespace_d7fa4530141146a5::function_de87bf7072515cd3("cradle_vents_marker", 0, 1);
  objidpoolmanager::update_objective_position(self.var_d452f2b39e3a7d71.objectivemarker, self.var_d452f2b39e3a7d71.origin + (0, 0, 100));
  objective_disableping(self.var_d452f2b39e3a7d71.objectivemarker, 1);
  function_f73b04bc0b69b125();
  thread function_67b0311c3f82173b();
  spawn_radius = self.settings.var_f25d07f873ff6002;
  self.var_7947fa3a0f87237b = namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:" + self.settings.guardencounter, self.var_1b6d9fe7e499bf2f.origin, spawn_radius, 1, 1, 1, 0);
  self.var_d452f2b39e3a7d71 utility::callsharedfunc(#"gametype", #"hash_cbc683d4d23144e5", "ob_cradle_vent");
  function_ca624a6f4310117a(self.var_d452f2b39e3a7d71, self);
  self.var_d452f2b39e3a7d71 waittill(#"hash_7d6cd4dfde6d70ea");
  namespace_e81a4357e5094976::function_639b0047db8aec67(self, "wcacradleventssuccess");
  namespace_20068dc888f24d36::function_aaf7ae640bd564ff(#"activity_cradle_vent", self.var_1b6d9fe7e499bf2f.origin, self.var_1b6d9fe7e499bf2f.angles);
  activity_instance_common::endactivity(self, 1);
}

function function_3141b82301be5fa6() {
  namespace_f30fb2b864275a6a::function_ad1c37731b23fb82(self.var_1b6d9fe7e499bf2f);
  self.var_7a7e5871130af681 = 1;
  succeeded = activity_instance_common::function_6bb0be4a3940d6e3(self);

  if(!succeeded && self.var_d452f2b39e3a7d71) {
    self.var_d452f2b39e3a7d71 setscriptablepartstate("hack_interaction", "unusable");
    self.var_d452f2b39e3a7d71 setscriptablepartstate("NexusManagedScriptablePart_Objective_Marker", "hidden");
    self.var_d452f2b39e3a7d71 setscriptablepartstate("vent", "off");
  }
}

function function_3bf7d480a498182b() {
  if(isDefined(self.var_d452f2b39e3a7d71)) {
    self.var_d452f2b39e3a7d71 notify(#"hash_e640d417556308a2");
    self.var_d452f2b39e3a7d71 freescriptable();
    self.var_d452f2b39e3a7d71 = undefined;
  }
}

function private function_f73b04bc0b69b125() {
  self.var_f5f71b2058a9b606 = 0;
  self.var_d452f2b39e3a7d71.curprogress = 0;
  self.var_d452f2b39e3a7d71 setscriptablepartstate("vent", "on");
  self.var_d452f2b39e3a7d71 setscriptablepartstate("hack_interaction", "usable");
  self.var_d452f2b39e3a7d71 setscriptablepartstate("body_anim", "idle");
  namespace_9085ae059032a84f::updateprogress(0, self);
}

function private function_ac344a909a15aca9() {
  self notify(#"hash_93bbbd8314b954ee");
  self endon(#"hash_93bbbd8314b954ee");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    waitframe();

    if(self.playerparticipants.size <= 0) {
      self notify(#"hash_cc1a314ee2de90de");
      function_f73b04bc0b69b125();

      if(self.var_4b3a12db92cd2bd3 && function_9b649316adcccbaa(self.var_4b3a12db92cd2bd3)) {
        namespace_76de21d55cf80789::function_46dadc3aca2ffac0(self.var_4b3a12db92cd2bd3, 1);
        self.var_4b3a12db92cd2bd3 = undefined;
      }

      if(self.var_734f383fb80b39f5 && function_9b649316adcccbaa(self.var_734f383fb80b39f5)) {
        namespace_76de21d55cf80789::function_46dadc3aca2ffac0(self.var_734f383fb80b39f5, 1);
        self.var_734f383fb80b39f5 = undefined;
      }

      return;
    }
  }
}

function function_f71a1123876daca3() {}

function private function_ca624a6f4310117a(vent, activity_instance) {
  function_f03c1eb6f962716d(vent, activity_instance);
  thread function_27c3bff42f1af9ae(vent);
}

function private function_f03c1eb6f962716d(vent, activity_instance) {
  vent.legs = [];
  var_f34e6f46e581d7dd = vent.origin;
  var_927cd12cd104634d = vent.angles;
  forward = anglesToForward(var_927cd12cd104634d);
  right = anglestoright(var_927cd12cd104634d);
  usetime = activity_instance.settings.var_420a38df2fc3387d;
  Leg = spawnStruct();
  Leg.origin = var_f34e6f46e581d7dd + forward * 115 + right * 100;
  vent.legs["leg_fr"] = Leg;
  Leg = spawnStruct();
  Leg.origin = var_f34e6f46e581d7dd + forward * 115 - right * 100;
  vent.legs["leg_fl"] = Leg;
  Leg = spawnStruct();
  Leg.origin = var_f34e6f46e581d7dd - forward * 115 + right * 100;
  vent.legs["leg_rr"] = Leg;
  Leg = spawnStruct();
  Leg.origin = var_f34e6f46e581d7dd - forward * 115 - right * 100;
  vent.legs["leg_rl"] = Leg;
}

function private function_27c3bff42f1af9ae(vent) {
  level endon(#"game_ended");
  obstacles = [];

  foreach(Leg in vent.legs) {
    obstacles[obstacles.size] = createnavobstaclebybounds(Leg.origin, (40, 40, 100), vent.angles);
  }

  vent waittill(#"hash_e640d417556308a2");

  foreach(obstacle in obstacles) {
    destroynavobstacle(obstacle);
  }
}

function function_9fa6944f86d0ee46(instance, part, state, player, bautouse, usestring) {
  activity_participation::function_fb0ec90aaf6d4c61(instance.activity_instance, [player], "PlayerJoinedInteract");
  thread function_48fda6c19df920c6(instance, part, state, player);
}

function private function_48fda6c19df920c6(instance, part, state, player) {
  if(instance.var_1674515c4a4c0655.size) {
    return;
  }

  var_fab006cdb4f6e516 = namespace_31d08dfe4cd950ba::function_c7b5806740384a61("earpiece_press_sat_ob", player, 2, instance, 1, 1, 1, -1);

  if(!player || !self) {
    return;
  }

  if(var_fab006cdb4f6e516) {
    function_440c849ad7827a6c(instance, part, state, player);
  }
}

function private function_440c849ad7827a6c(instance, part, state, player) {
  activity_instance = instance.activity_instance;
  activity_instance.var_f5f71b2058a9b606++;
  objidpoolmanager::function_47538e88c008b84b(activity_instance.var_d452f2b39e3a7d71.objectivemarker);
  instance setscriptablepartstate(part, "unusable");
  activity_instance function_159dd24127055e7a(instance);
}

function private function_29cc3d70a6907827() {
  return int(clamp(self.var_d452f2b39e3a7d71.curprogress / self.var_814bf15337295ba4, 0, 1) * 100);
}

function private function_159dd24127055e7a(vent) {
  var_9f7837a82fe27a12 = self.var_f5f71b2058a9b606;

  if(var_9f7837a82fe27a12 == 1) {
    thread function_9464570ccdf080fd();

    if(getdvarint(@ "hash_e0bc42ecf2041057", 0) == 1) {
      thread function_ac344a909a15aca9();
    }

    namespace_e81a4357e5094976::function_639b0047db8aec67(self, "wcacradleventsfight");
  }

  if(!self.var_4b3a12db92cd2bd3 && var_9f7837a82fe27a12 == 2 && self.var_d452f2b39e3a7d71.var_70e5107fa80844df != 1) {
    function_536e378e25a8aaf7();
    vent setscriptablepartstate("vent", "on");
  }

  if(!self.var_af72e39068333c78 && var_9f7837a82fe27a12 == 3 && self.var_d452f2b39e3a7d71.var_70e5107fa80844df != 1) {
    function_a748fd0f51127844(self.var_734f383fb80b39f5, self.settings.var_3cc9431ba7e1ef33);
    function_bbd192652d1a9e18(self.var_734f383fb80b39f5, self.settings.var_fc87775fee255ca);
    self.var_af72e39068333c78 = 1;
    vent setscriptablepartstate("vent", "on_surge");
    namespace_e81a4357e5094976::function_639b0047db8aec67(self, "wcacradleventhasurge");
  }

  thread function_3986c1d9879c8c92(vent, var_9f7837a82fe27a12);
}

function private function_3986c1d9879c8c92(vent, var_fba59a90630d98da) {
  level endon(#"game_ended");
  self endon(#"hash_cc1a314ee2de90de");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_84161ab643b82df5 = 0;
  var_ffb76271b145a301 = 0;
  var_d10dfd0c2397b564 = undefined;
  var_d52ceedf33460f39 = vent.curprogress;
  var_e490b6d83eb7a704 = undefined;
  var_419e1fe764430ea8 = undefined;
  self.var_5db7034c46afe8d0 = 0;

  switch (var_fba59a90630d98da) {
    case 1:
      var_ffb76271b145a301 = self.var_c57f1a6a14851f6a;
      var_d10dfd0c2397b564 = "wcacradleventhackone";
      var_e490b6d83eb7a704 = "small_spark_turret_joints";
      var_419e1fe764430ea8 = "react_33";
      break;
    case 2:
      var_ffb76271b145a301 = self.var_677b2a56c9853d6f;
      var_d10dfd0c2397b564 = "wcacradleventhacktwo";
      var_e490b6d83eb7a704 = "medium_spark_turret_joints";
      var_419e1fe764430ea8 = "react_66";
      break;
    case 3:
      var_ffb76271b145a301 = self.var_c4817b30b2a54dd6;
      var_419e1fe764430ea8 = "death";
      break;
    default:
      break;
  }

  while(true) {
    if(!self.var_5ee74880ad353f65) {
      waitframe();
      continue;
    }

    var_84161ab643b82df5 += level.framedurationseconds;
    vent.curprogress = var_d52ceedf33460f39 + int(var_84161ab643b82df5);
    totalprogress = function_29cc3d70a6907827();
    namespace_9085ae059032a84f::updateprogress(totalprogress, self);

    if(var_84161ab643b82df5 >= var_ffb76271b145a301) {
      if(var_419e1fe764430ea8) {
        vent setscriptablepartstate("body_anim", var_419e1fe764430ea8);
      }

      if(var_e490b6d83eb7a704) {
        vent setscriptablepartstate("sparks", var_e490b6d83eb7a704);
      }

      if(var_d10dfd0c2397b564) {
        function_52ac37be091e08f(self.var_d452f2b39e3a7d71.objectivemarker);
        namespace_e81a4357e5094976::function_639b0047db8aec67(self, var_d10dfd0c2397b564);
      }

      if(var_fba59a90630d98da == 3) {
        vent setscriptablepartstate("hack_interaction", "unusable");
        vent setscriptablepartstate("NexusManagedScriptablePart_Objective_Marker", "hidden");
        function_cc95fc0a68aa4654(vent);
      } else {
        vent setscriptablepartstate("hack_interaction", "usable");
        vent setscriptablepartstate("vent", "off");
      }

      break;
    }

    waitframe();
  }
}

function private function_52ac37be091e08f(objective_marker, var_bf84ec8813654b15) {
  if(!var_bf84ec8813654b15) {
    var_bf84ec8813654b15 = self.playerparticipants;
  }

  foreach(player in var_bf84ec8813654b15) {
    objidpoolmanager::objective_playermask_addshowplayer(objective_marker, player);
  }
}

function private function_2d9aa51253277d92(var_bf84ec8813654b15) {
  if(self.var_d452f2b39e3a7d71 && self.var_d452f2b39e3a7d71 getscriptablepartstate("hack_interaction") != "unusable") {
    foreach(player in var_bf84ec8813654b15) {
      objidpoolmanager::objective_playermask_hidefrom(self.var_d452f2b39e3a7d71.objectivemarker, player);
    }
  }
}

function private function_cc95fc0a68aa4654(var_958f0f7965c0bfb7) {
  var_958f0f7965c0bfb7 setscriptablepartstate("vent", "destroyed");
  wait 4;
  var_958f0f7965c0bfb7 setscriptablepartstate("vent", "only_smoke");
  var_958f0f7965c0bfb7 notify(#"hash_7d6cd4dfde6d70ea");
}

function private function_67b0311c3f82173b() {
  self notify(#"hash_371567e2158c5625");
  self endon(#"hash_371567e2158c5625");
  level endon(#"game_ended");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    players_affected = namespace_f30fb2b864275a6a::function_5424e6517829836a(self.var_1b6d9fe7e499bf2f);
    self.var_5ee74880ad353f65 = players_affected.size > 0;
    waitframe();
  }
}

function private function_b941a040990bcfec(variance) {
  return randomint(2 * variance + 1) - variance;
}

function function_d7d8b77db42213d3() {}

function private function_3e4a8bb61094f362(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;

  if(self.var_f5f71b2058a9b606 <= 0) {
    return;
  }

  if(activity_instance_common::getactivitystate(self) == "Ended") {
    return;
  }

  if(self.playerparticipants.size > 0) {
    return;
  }

  namespace_e81a4357e5094976::function_639b0047db8aec67(self, "wcacradleventsfail", player_list);
}

function private function_e7528ec0dc674858(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;

  if(self.var_d452f2b39e3a7d71 && self.var_d452f2b39e3a7d71 getscriptablepartstate("hack_interaction") != "unusable") {
    function_52ac37be091e08f(self.var_d452f2b39e3a7d71.objectivemarker, player_list);
  }

  namespace_e81a4357e5094976::function_639b0047db8aec67(self, "wcacradleventsbrief", player_list);
}

function private function_3541bd4a02a62c84(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  function_2d9aa51253277d92(player_list);
}

function function_b0fd89fbec5fd811(player) {
  if(self.var_f5f71b2058a9b606 <= 0 || activity_instance_common::getactivitystate(self) != "Active") {
    return;
  }

  var_1c169908991eda45 = player.var_3bac63067b689d64 && player.var_3bac63067b689d64 + 10000 > gettime();

  if(!var_1c169908991eda45) {
    namespace_e81a4357e5094976::function_639b0047db8aec67(self, "wcacradleventhackfar", [player]);
  }
}

function function_8f9fcf54111856da() {}

function private function_536e378e25a8aaf7() {
  encounter_name = self.settings.var_d0b86aa2f1d43b9e;

  if(!isDefined(encounter_name)) {
    return;
  }

  spawn_radius = self.settings.var_f25d07f873ff6002;
  self.var_4b3a12db92cd2bd3 = namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:" + encounter_name, self.var_1b6d9fe7e499bf2f.origin, spawn_radius, 1, 1, 1, 0);
  namespace_76de21d55cf80789::function_52d1342183200a8f(self.var_4b3a12db92cd2bd3, &function_cf76c5654595b986, [self]);
  ai_spawn_director::function_c4cace40604d2bf9(self.var_4b3a12db92cd2bd3, &function_bd5e2c4786de280a, self);
}

function private function_9464570ccdf080fd() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  encounter_name = self.settings.var_5dede99369642dc2;

  if(!isDefined(encounter_name)) {
    return;
  }

  spawn_radius = self.settings.var_f25d07f873ff6002;
  self.var_734f383fb80b39f5 = namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:" + encounter_name, self.var_1b6d9fe7e499bf2f.origin, spawn_radius, 1, 1, 1, 0);
  function_a748fd0f51127844(self.var_734f383fb80b39f5, self.settings.var_871b6acea88542cb);
  function_bbd192652d1a9e18(self.var_734f383fb80b39f5, self.settings.var_fc17d611ca0b21f2);
  namespace_76de21d55cf80789::function_dcf6bdb6ee9d1ca0(self.var_734f383fb80b39f5, &function_7626cf8ff0ad9dba, [self]);
  namespace_76de21d55cf80789::function_d33de057e760c97b(self.var_734f383fb80b39f5, &function_7a7e5871130af681, [self]);
  namespace_76de21d55cf80789::function_52d1342183200a8f(self.var_734f383fb80b39f5, &function_8528580be5023626, [self]);
  ai_spawn_director::function_c4cace40604d2bf9(self.var_734f383fb80b39f5, &function_bd5e2c4786de280a, self);
}

function function_7626cf8ff0ad9dba(request_id, userdata) {
  activity_instance = userdata[0];
  return activity_instance.var_5ee74880ad353f65 && activity_instance.var_5db7034c46afe8d0 < activity_instance.var_a451a1c23c51dd63;
}

function function_7a7e5871130af681(request_id, userdata) {
  activity_instance = userdata[0];

  if(!isDefined(activity_instance)) {
    return 1;
  }

  return activity_instance.var_7a7e5871130af681;
}

function function_cf76c5654595b986(requestid, userdata, agent, data) {
  activity_instance = userdata[0];
  gas_radius = namespace_f30fb2b864275a6a::function_9772950cb1de8370(activity_instance.var_1b6d9fe7e499bf2f);
  agent.var_8b34867b04dadfb2 = 1;
  agent._blackboard.var_b213ded5043dfa2b = activity_instance.var_1b6d9fe7e499bf2f.origin;
  agent._blackboard.var_6a8c50efac75caa1 = gas_radius;
  namespace_e81a4357e5094976::function_639b0047db8aec67(activity_instance, "wcacradleventhackboss");
}

function function_bd5e2c4786de280a(requestid, activityinstance) {
  if(self.asmname == "zombie_base") {
    return;
  }

  explosionfx = utility::getfx("zombie_corpse_cleanup");

  if(explosionfx) {
    playFX(explosionfx, self.origin);
  }
}

function function_8528580be5023626(requestid, userdata, agent, data) {
  activity_instance = userdata[0];
  activity_instance thread function_86d2c6bc7e798555(agent);
}

function function_86d2c6bc7e798555(ai) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  ai waittill(#"death");
  self.var_5db7034c46afe8d0 += 1;
}

function function_ac3e6139a6ee0916(var_e47a9edb8bd5d971, attacker) {
  utility::callsharedfunc(#"gametype", #"hash_6e7ad51030328c8e");
  self setscriptablepartstate("vent", "hacked");
  activity_instance = self.activity_instance;
  var_774e000f50834e2b = activity_instance.var_4b3a12db92cd2bd3;
  var_5280d86c1ad866a7 = activity_instance.var_734f383fb80b39f5;
  activity_instance namespace_20068dc888f24d36::function_894ac80e038636c5("wcacradleventshackdone", activity_instance.playerparticipants);

  if(var_774e000f50834e2b && function_9b649316adcccbaa(var_774e000f50834e2b)) {
    activity_instance namespace_76de21d55cf80789::function_46dadc3aca2ffac0(var_774e000f50834e2b, 1);
    activity_instance.var_4b3a12db92cd2bd3 = undefined;
  }

  if(var_5280d86c1ad866a7 && function_9b649316adcccbaa(var_5280d86c1ad866a7)) {
    function_a748fd0f51127844(var_5280d86c1ad866a7, activity_instance.settings.var_871b6acea88542cb);
    function_bbd192652d1a9e18(var_5280d86c1ad866a7, activity_instance.settings.var_fc17d611ca0b21f2);
  }
}

function function_bbedc08d62f07525(params) {
  player = params.hacker;
  black_hat_data = params.black_hat_data;
  assert(player && black_hat_data);
  player endon(#"death_or_disconnect");
  var_d452f2b39e3a7d71 = self;

  while(black_hat_data.state == "hacking") {
    wait 0.2;
  }

  if(black_hat_data.var_aa778d21f7d75252) {
    black_hat_data.var_aa778d21f7d75252 = 0;
  }
}