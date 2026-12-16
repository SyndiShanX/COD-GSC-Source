/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7fd21470a3a26511.gsc
**********************************************/

#using script_1251a562fb9b0cd1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using script_39d11000e476a42a;
#using script_4fa7e9e11630166c;
#using script_53c2c322b3861114;
#using scripts\mp\loot\common_cache.gsc;
#using script_60cd1c57e94be8d7;
#using scripts\ob\systems\region_difficulty_manager.gsc;
#using scripts\common\spatial_zone_container.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\aitypes\zombie_mangler\zombie_mangler_berserk;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\ai_behavior;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\utility\game_utility;
#using scripts\ob\activities\ob_activity_definition_utils;
#using scripts\ob\activities\ob_activity_vo_utility;
#using scripts\ob\ob_interactions_util;
#using scripts\ob\systems\ob_music;

#namespace namespace_329741cb65a70329;

function private autoexec __init__system__() {
  system::register(#"hash_c783d42d729135c9", #"activity_common", &function_74986478773bc543, undefined);
}

function private function_74986478773bc543() {
  activity_common::registeractivitytype("REV_OB_MYSTERY_CARGO", &function_370d47ad7acbf6c0);
}

function function_370d47ad7acbf6c0() {
  activity_common::function_944074f3079c1d4e("REV_OB_MYSTERY_CARGO", 0, &function_e0df1137a98794da);
  activity_common::function_944074f3079c1d4e("REV_OB_MYSTERY_CARGO", 1, &function_f5bd2855e68ee392);
  activity_common::function_944074f3079c1d4e("REV_OB_MYSTERY_CARGO", 2, &function_86bb39fc249084be);
  activity_common::function_944074f3079c1d4e("REV_OB_MYSTERY_CARGO", 3, &function_872d00f3579bd751);
  activity_common::function_944074f3079c1d4e("REV_OB_MYSTERY_CARGO", 5, &function_53233ab5af5b39f9);
  activity_common::function_2dd4f07fa5c3e911("PlayerEnteredAwarenessZone", &function_c9b11ff444330c81, "REV_OB_MYSTERY_CARGO");
  activity_common::function_2dd4f07fa5c3e911("PlayerExitedAwarenessZone", &function_c9b11ff444330c81, "REV_OB_MYSTERY_CARGO");
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_4b55ce0113456ec6, "REV_OB_MYSTERY_CARGO");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_e9b21f217e341a73, "REV_OB_MYSTERY_CARGO");
  activity_common::function_2dd4f07fa5c3e911("PlayerAbandon", &function_ed7bd71dd3c47b3d, "REV_OB_MYSTERY_CARGO");
  utility::add_fx("zombie_corpse_cleanup", "vfx_sat_wc_ai_cradle_soldier_death_01");
  utility::registersharedfunc("ob_mystery_cargo_hackable", #"hack", &function_ae4bc073b54e5c4);
  scriptable::scriptable_addusedcallbackbypart("interaction", &function_be237c977a7882d1);
}

function function_e0df1137a98794da() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_cdc411b9aa3b5269 = utility::getStruct(self.varianttag, "script_noteworthy");
  self.var_40493e874f92061e = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.var_4555610f800bc20b = ["marshall", "karma"];
  self.var_7434362e69f8b46a = ["voss"];
  self.lootlist = self.var_40493e874f92061e.loots.var_fded57a906944459.var_8fd0c4b7126384ce;
  self.difficulty_region = region_difficulty_manager::function_e95a73996d4d3229(self.var_cdc411b9aa3b5269.origin);
  self.var_73e9a88025b535ef = 1;
  self.var_f6fd7cb912ba8acc = [];
  level namespace_bb51c84aaaa8188f::function_859fd7ab75f367c2(self);

  switch (self.difficulty_region) {
    case #"hash_af83e47edfa8900a":
      self.lootlist = self.var_40493e874f92061e.loots.var_2a3903fe77396bac.var_8fd0c4b7126384ce;
      break;
    case #"hash_5343b465e56ec9a4":
      self.lootlist = self.var_40493e874f92061e.loots.var_a10af3d6b2113d87.var_8fd0c4b7126384ce;
      break;
    case #"hash_651f76c0ad6741ec":
    case #"hash_c0250ffc2e87f2ff":
      self.lootlist = self.var_40493e874f92061e.loots.var_af4d91a169ad1dfa.var_8fd0c4b7126384ce;
      break;
    default:
      break;
  }

  function_91b750196c661bfc();
  function_6339749a6c9a4306();
  activity_instance_common::function_46135a69bddfec2c(self);
}

function function_f5bd2855e68ee392() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  function_eb16375c5b737c3f();
  self waittill(#"hash_c28830262a77f8d5");
  namespace_20068dc888f24d36::function_894ac80e038636c5("wcpvemysterysuccess", undefined, undefined, undefined, undefined, &function_afe66eff7164d5d3);
  activity_instance_common::endactivity(self, 1);
}

function function_afe66eff7164d5d3(var_73f4f05f29c6770a) {
  if(var_73f4f05f29c6770a == "wcpvemysterysuccess_voss") {
    return ["wcpvemysteryclapback", "wcpvemysterylastword"];
  }
}

function function_86bb39fc249084be() {
  level namespace_bb51c84aaaa8188f::function_be4c0727a998b18b(self);

  if(self.var_39f2ff51df55e07d) {
    self.var_39f2ff51df55e07d setscriptablepartstate(#"interaction", #"unusable");
  }
}

function function_872d00f3579bd751() {
  level namespace_bb51c84aaaa8188f::function_be4c0727a998b18b(self);

  if(self.var_39f2ff51df55e07d) {
    destroynavobstacle(self.var_39f2ff51df55e07d.navobstacleid);
    self.var_39f2ff51df55e07d notify(#"hash_e640d417556308a2");
    self.var_39f2ff51df55e07d freescriptable();
    self.var_39f2ff51df55e07d = undefined;
  }

  if(self.var_f47a3778c0bd7a28) {
    self.var_f47a3778c0bd7a28 freescriptable();
    self.var_f47a3778c0bd7a28 = undefined;
  }

  if(self.var_8a52f1ad442f7d5c) {
    self.var_8a52f1ad442f7d5c freescriptable();
    self.var_8a52f1ad442f7d5c = undefined;
  }

  thread namespace_afd630c962d60666::function_5b08f8a38f67c6f2(undefined);
}

function function_53233ab5af5b39f9(relevantinfostruct) {
  var_c786523ebe9c85c0 = 1;
  var_983974fc347bb3cb = namespace_e3929a09068f219a::function_f23d5e30cd73e104(self.rewardspawnlocation, var_c786523ebe9c85c0, self.var_75e77b50edf2374e);
  return var_983974fc347bb3cb;
}

function private function_91b750196c661bfc() {
  var_a0248ce218558d99 = self.var_40493e874f92061e.var_a0248ce218558d99;
  var_99c7fe6161238828 = self.var_40493e874f92061e.var_99c7fe6161238828;
  var_8eb22aaba3639ea6 = self.var_40493e874f92061e.var_8eb22aaba3639ea6;
  var_719ecd76d2637047 = var_99c7fe6161238828 + var_a0248ce218558d99 + var_8eb22aaba3639ea6;
  var_81fd845db78e8778 = randomint(var_719ecd76d2637047) + 1;
  var_657340629986de6d = [{
    #spawnfunction: &function_da0e774c9b865470, #weight: var_a0248ce218558d99, #name: #"loot"}, {
    #spawnfunction: &function_2737b02bc2622f88, #weight: var_99c7fe6161238828, #name: #"boss"}, {
    #spawnfunction: &function_c8830c636a2a312d, #weight: var_8eb22aaba3639ea6, #name: #"drones"}];

  var_fba62222d0901180 = getdvarint(@ "hash_8507888a58a6f81e", -1);

  if(var_fba62222d0901180 >= 0) {
    self.var_39b52ffb1dd661f9 = var_657340629986de6d[var_fba62222d0901180].name;
    self.var_77566f5f1f28ffe3 = var_657340629986de6d[var_fba62222d0901180].spawnfunction;
    return;
  }

  var_e6559cda3728e76 = 0;

  foreach(variation in var_657340629986de6d) {
    var_e6559cda3728e76 += variation.weight;

    if(var_81fd845db78e8778 <= var_e6559cda3728e76) {
      self.var_39b52ffb1dd661f9 = variation.name;
      self.var_77566f5f1f28ffe3 = variation.spawnfunction;
      break;
    }
  }

  if(!self.var_77566f5f1f28ffe3) {
    assertmsg("<dev string:x24>");
  }
}

function private function_eb16375c5b737c3f() {
  function_6c0e792a401270c6();
  function_c31ab630a48e13();
  namespace_e81a4357e5094976::function_639b0047db8aec67(self, "wcamysteryboxbrief");
  self.var_39f2ff51df55e07d setscriptablepartstate(#"interaction", #"hackable");
}

function private function_6339749a6c9a4306() {
  var_39f2ff51df55e07d = spawnscriptable(%"sat_ob_mystery_cargo_container", self.var_cdc411b9aa3b5269.origin, self.var_cdc411b9aa3b5269.angles);
  var_39f2ff51df55e07d.activityinstance = self;
  level spatial_zone_container::function_847140d2863dfbf8(self, "music_awareness_zone", var_39f2ff51df55e07d.origin, 2500, 1);
  var_39f2ff51df55e07d setscriptablepartstate(#"container", self.var_39b52ffb1dd661f9);
  var_39f2ff51df55e07d.navobstacleid = function_8bf6c5fe849106c4(var_39f2ff51df55e07d.origin, var_39f2ff51df55e07d.angles, 6, 130, 100);
  self.var_39f2ff51df55e07d = var_39f2ff51df55e07d;
  self.rewardspawnlocation = self.var_cdc411b9aa3b5269.origin;
  self.var_c7966a62af5e7dca = 0;
}

function private function_6c0e792a401270c6() {
  var_39f2ff51df55e07d = self.var_39f2ff51df55e07d;
  var_39f2ff51df55e07d.objectivemarker = namespace_d7fa4530141146a5::function_de87bf7072515cd3("mystery_cargo_marker", 0, 1);
  objidpoolmanager::update_objective_position(var_39f2ff51df55e07d.objectivemarker, var_39f2ff51df55e07d.origin + (0, 0, 125));
  options = spawnStruct();
  options.maxprogress = 0;
  options.rewardamount = 100;
  options.timeremaining = 0;
  options.step = 0;
  namespace_b451b5202140ccde::function_bb923ce693c606f9(%"hash_50cfd6093ac9ec45", self.playerparticipants, options);
  namespace_b451b5202140ccde::function_3b7d5e996ba0c975(namespace_4a69edc3725e741::function_e55fda458ce2c4cc(self), self.playerparticipants);
}

function private function_c31ab630a48e13() {
  self.var_7947fa3a0f87237b = namespace_76de21d55cf80789::function_eb8506829193f5eb(%"hash_388f5746d00a39bb", self.var_cdc411b9aa3b5269.origin, 500, 1, 0, 1, 2);
}

function private function_be237c977a7882d1(var_39f2ff51df55e07d, part, state, player, bautouse, usestring) {
  activityinstance = var_39f2ff51df55e07d.activityinstance;
  var_a8839a94f36d1f2e = isPlayer(player) && isalive(player) && !player.inlaststand && !player isreloading() && !player isgestureplaying();

  if(!activityinstance || !var_a8839a94f36d1f2e) {
    return;
  }

  var_39f2ff51df55e07d thread function_205e28597a20c2ed(player);
}

function private function_205e28597a20c2ed(player) {
  if(!player || !self) {
    return;
  }

  player endon(#"disconnect");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self disablescriptableplayeruse(player);
  activity_instance = self.activityinstance;

  if(activity_instance.var_8b18b11557702694) {
    activity_instance.rewardspawnlocation = activity_instance.playerparticipants[0].origin;
    activity_instance[[activity_instance.var_77566f5f1f28ffe3]]();
    self setscriptablepartstate(#"container", "doors_open");
    self setscriptablepartstate(#"interaction", #"unusable");
    return;
  }

  var_fab006cdb4f6e516 = ob_interactions_util::function_c7b5806740384a61("earpiece_press_sat_ob", player, 3, undefined, 1, 1, 1, -1, "ClinkInteractions");
  self enablescriptableplayeruse(player);

  if(var_fab006cdb4f6e516) {
    function_ae4bc073b54e5c4(undefined, player);
  }
}

function private function_ae4bc073b54e5c4(hackeffect, attacker) {
  if(isDefined(attacker)) {
    if(self.var_ce7f80160f36bede) {
      return;
    }

    self.var_ce7f80160f36bede = 1;
    utility::callsharedfunc(#"gametype", #"hash_6e7ad51030328c8e");
    self.activityinstance function_78142dc3854cefd9();
    self.activityinstance function_e569da508cf1f185(self, attacker);
  }
}

function private function_e569da508cf1f185(var_39f2ff51df55e07d, player) {
  var_39f2ff51df55e07d.trigger = spawn("noent_volume_trigger_radius", var_39f2ff51df55e07d.origin, 0, 500, 500);
  namespace_b451b5202140ccde::function_33c02efd4a127b9e(1, self.playerparticipants);
  var_39f2ff51df55e07d setscriptablepartstate(#"interaction", #"unusable");
  self.var_c7966a62af5e7dca = 1;
  var_39f2ff51df55e07d thread function_5eca3afcbbdda087();
  namespace_e81a4357e5094976::function_639b0047db8aec67(self, "wcpvemysterywave");
  var_76c6366eaf2d3b38 = spatial_zone_container::function_f7fc3e6c249a8256(self, "Awareness_Zone");
  var_50055ffc7bf83dd3 = spatial_zone_container::function_231d9e91d8ef7b5f(var_76c6366eaf2d3b38[0]);
  game_utility::questcircle_create("Search_Area_Contract_Ob", var_39f2ff51df55e07d.origin, var_50055ffc7bf83dd3);

  foreach(player in self.playerparticipants) {
    game_utility::questcircle_showtoplayer(player);
  }
}

function private function_5eca3afcbbdda087() {
  level endon(#"game_ended");
  activityinstance = self.activityinstance;
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  activityinstance endon(#"hash_c28830262a77f8d5");
  var_39f2ff51df55e07d = activityinstance.var_39f2ff51df55e07d;
  progresspercentage = 0;
  var_71a1b579936fe5d6 = 0;
  var_309549d1a1dc82c1 = 0;
  var_be36122ba0442589 = activityinstance.var_40493e874f92061e.var_be36122ba0442589;

  var_be36122ba0442589 = getdvarint(@ "hash_5f3210438a03ad52", var_be36122ba0442589);

  objidpoolmanager::objective_show_progress(var_39f2ff51df55e07d.objectivemarker, 1);

  while(true) {
    if(!activityinstance.var_6d780168574f32a3) {
      var_71a1b579936fe5d6 += level.framedurationseconds;
      activityinstance.var_aa778d21f7d75252 = var_71a1b579936fe5d6;
      progresspercentage = clamp(var_71a1b579936fe5d6 / var_be36122ba0442589 * 100, 0, 100);
      progresspercentage = int(progresspercentage);
      activityinstance namespace_b451b5202140ccde::setprogress(progresspercentage, 100, activityinstance.playerparticipants);
      objidpoolmanager::objective_set_progress(var_39f2ff51df55e07d.objectivemarker, progresspercentage / 100);

      if(!var_309549d1a1dc82c1 && var_71a1b579936fe5d6 >= activityinstance.var_40493e874f92061e.var_ea197c323958358e) {
        activityinstance function_78142dc3854cefd9();
        var_309549d1a1dc82c1 = 1;
      }

      if(var_71a1b579936fe5d6 >= var_be36122ba0442589) {
        if(activityinstance game_utility::function_985c90b550503e0d()) {
          activityinstance game_utility::questcircle_delete();
        }

        activityinstance.var_8b18b11557702694 = 1;
        var_39f2ff51df55e07d setscriptablepartstate(#"interaction", #"openable");
        pos = activityinstance.var_cdc411b9aa3b5269.origin + anglesToForward(activityinstance.var_cdc411b9aa3b5269.angles) * 60;
        objidpoolmanager::update_objective_position(var_39f2ff51df55e07d.objectivemarker, pos + (0, 0, 50));
        activityinstance namespace_b451b5202140ccde::setprogress(progresspercentage, 0, activityinstance.playerparticipants);
        activityinstance namespace_b451b5202140ccde::function_33c02efd4a127b9e(2, activityinstance.playerparticipants);
        objidpoolmanager::objective_show_progress(var_39f2ff51df55e07d.objectivemarker, 0);

        foreach(var_a464bb19566d7677 in activityinstance.var_f6fd7cb912ba8acc) {
          ai_spawn_director::function_c0dbeea93ba5e2fe(var_a464bb19566d7677, 0);
        }

        break;
      }
    }

    waitframe();
  }
}

function private function_c9b11ff444330c81(relevantinfostruct) {
  if(!self.var_c7966a62af5e7dca) {
    return;
  }

  var_cada9626b9041434 = 0;

  foreach(player in self.playerparticipants) {
    if(self.var_aef199e9dadf99c2[player.guid]) {
      var_cada9626b9041434 = 1;
      break;
    }
  }

  self.var_6d780168574f32a3 = !var_cada9626b9041434;
}

function private function_49e414f330720db0(player_list) {
  foreach(player in player_list) {
    self.var_39f2ff51df55e07d disablescriptableplayeruse(player);
  }

  if(game_utility::function_985c90b550503e0d()) {
    game_utility::questcircle_delete();
  }
}

function private function_e9b21f217e341a73(var_8fb6571535ac1544) {
  function_49e414f330720db0(var_8fb6571535ac1544.playerlist);
}

function private function_ed7bd71dd3c47b3d(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  function_49e414f330720db0(player_list);
  namespace_e81a4357e5094976::function_639b0047db8aec67(self, "wcpvemysteryabandon", player_list);
}

function private function_4b55ce0113456ec6(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;

  foreach(player in player_list) {
    self.var_39f2ff51df55e07d enablescriptableplayeruse(player);
  }
}

function private function_78142dc3854cefd9() {
  var_a464bb19566d7677 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(self.varianttag + string(self.var_73e9a88025b535ef), 1, 0, 1, 2);
  self.var_73e9a88025b535ef++;
  self.var_f6fd7cb912ba8acc[self.var_f6fd7cb912ba8acc.size] = var_a464bb19566d7677;
  ai_spawn_director::function_baa5d26d8804d5da(var_a464bb19566d7677, &function_d7a512983e93b1f5, self);
}

function function_d7a512983e93b1f5(requestid, userdata, agent, data) {
  self endon(#"death");
  activity_instance = userdata;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(self.stealth) {
    utility::ent_flag_wait("stealth_enabled");
    self setstealthstate("combat");

    if(self.nearbyplayers.size > 0) {
      var_95b86e61b2c6a7 = utility::array_random(self.nearbyplayers);
      self getenemyinfo(var_95b86e61b2c6a7);
      self.favoriteenemy = var_95b86e61b2c6a7;
      self forcethreatupdate();
    }

    var_39f2ff51df55e07d = activity_instance.var_39f2ff51df55e07d;
    thread ai_behavior::function_ec43a817c7bf1915(self, var_39f2ff51df55e07d.origin);
  }
}

function private function_c8830c636a2a312d() {
  namespace_d7fa4530141146a5::function_501e44ea1cb9219d(self.var_39f2ff51df55e07d.objectivemarker);
  namespace_b451b5202140ccde::function_33c02efd4a127b9e(4, self.playerparticipants);
  namespace_e81a4357e5094976::function_639b0047db8aec67(self, "wcpvemysterydrones");
  namespace_afd630c962d60666::function_a04a87ce2edcdd82();
  spawnoptions = {
    #var_ab7bc43443a29388: 1, #var_688e07a34705454: 0, #difficulty_region: self.difficulty_region, #var_2858c1d9ffae3f84: self.var_40493e874f92061e.var_2858c1d9ffae3f84, #var_2e324f70088600b3: 0, #canmove: 0, #enableaimassist: 1, #candamage: 1
  };
  var_fc680594a77c7eda = self.var_cdc411b9aa3b5269.origin + anglesToForward(self.var_cdc411b9aa3b5269.angles) * 2;
  var_ce3dc4f05a55cd47 = self.var_cdc411b9aa3b5269.origin + anglesToForward(self.var_cdc411b9aa3b5269.angles) * -1;
  var_5e7f460f58d8fec5 = var_fc680594a77c7eda + anglestoright(self.var_cdc411b9aa3b5269.angles) * 40;
  var_fd9f922ca902e75e = var_ce3dc4f05a55cd47 + anglestoright(self.var_cdc411b9aa3b5269.angles) * -40;
  var_3734ba7bc49a769d = var_5e7f460f58d8fec5 + (0, 0, 62.5);
  var_d2e0a2e12384f1d6 = var_fd9f922ca902e75e + (0, 0, 62.5);
  var_b675d0c8a85a18e7 = [var_3734ba7bc49a769d, var_d2e0a2e12384f1d6];
  self.var_81ee8ad5a3acae8 = var_b675d0c8a85a18e7.size;

  for(index = 0; index < self.var_81ee8ad5a3acae8; index++) {
    spawnoptions.spawnpos = var_b675d0c8a85a18e7[index];
    drone = namespace_afd630c962d60666::function_d664e23d9508b462(spawnoptions);
    rot = index == 0 ? (90, 0, 90) : (90, 0, 270);
    drone rotateTo(self.var_cdc411b9aa3b5269.angles + rot, 0.01);
    drone namespace_afd630c962d60666::function_b62d57c03a13139d();
    drone namespace_afd630c962d60666::function_c2373db857efa03(self.playerparticipants);
    thread namespace_afd630c962d60666::function_6395a1838cd983f5(drone);
    thread function_269d16b72101f64(drone);
    drone setscriptablepartstate("sparks", "on");
    drone.objectivemarker = namespace_d7fa4530141146a5::function_de87bf7072515cd3("mystery_cargo_marker", 0, 1);
    objidpoolmanager::update_objective_position(drone.objectivemarker, drone.origin + (0, 0, 25));
  }
}

function private function_269d16b72101f64(drone) {
  level endon(#"game_ended");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  drone waittill(#"main_drone_destroyed");
  namespace_d7fa4530141146a5::function_501e44ea1cb9219d(drone.objectivemarker);
  self.var_81ee8ad5a3acae8--;

  if(self.var_81ee8ad5a3acae8 <= 0) {
    namespace_afd630c962d60666::function_a08f109bc062fffe();
    function_1f83519881fc294d(self.var_cdc411b9aa3b5269.origin);
    self notify(#"hash_c28830262a77f8d5");
  }
}

function private function_da0e774c9b865470() {
  namespace_e81a4357e5094976::function_639b0047db8aec67(self, "wcpvemysteryloot");
  forwardpos = self.var_cdc411b9aa3b5269.origin + anglesToForward(self.var_cdc411b9aa3b5269.angles) * -37;
  var_f6c35b24b27e8fda = forwardpos + anglestoright(self.var_cdc411b9aa3b5269.angles) * -2;
  var_fbeb6ffe5692c25d = common_cache::function_9bc018c1b8aad720(#"hash_aea9af15e079b779", var_f6c35b24b27e8fda + (0, 0, 15), self.var_cdc411b9aa3b5269.angles + (0, 180, 0));
  var_fbeb6ffe5692c25d.activityinstance = self;
  var_fbeb6ffe5692c25d.var_6e39895e14c70e34 = &function_30f4a9d3b94f89b1;
  self.var_f47a3778c0bd7a28 = var_fbeb6ffe5692c25d;
  objidpoolmanager::update_objective_position(self.var_39f2ff51df55e07d.objectivemarker, var_fbeb6ffe5692c25d.origin + (0, 0, 50));
}

function private function_30f4a9d3b94f89b1(cargo, player) {
  activity_instance = cargo.activityinstance;

  if(activity_instance && activity_instance_common::getactivitystate(activity_instance) == "Active") {
    activity_instance notify(#"hash_c28830262a77f8d5");
  }
}

function private function_2737b02bc2622f88() {
  var_e68d3f27866169a8 = ["wcpvemysteryboss", "wcpvemysterycradle"];
  var_4ca232b6685dd7cb = utility::array_random(var_e68d3f27866169a8);
  namespace_e81a4357e5094976::function_639b0047db8aec67(self, var_4ca232b6685dd7cb);
  self.var_39f2ff51df55e07d setscriptablepartstate("cradle_gas", "on");
  self.request_id = namespace_76de21d55cf80789::function_eb8506829193f5eb(%"hash_39fa56759c8007f9", self.var_cdc411b9aa3b5269.origin, 0, 1, 0, 1, 2);
  function_64ac8c4e752f4dca(self.request_id, 0);
  ai_spawn_director::function_71b3c575c1426546(self.request_id, &finished_spawning, self);
  namespace_b451b5202140ccde::function_33c02efd4a127b9e(3, self.playerparticipants);
}

function private finished_spawning(requestid, userdata, agent, data) {
  activity_instance = userdata;
  data.animscripted_alias = "no_anim";
  agent.var_50b2eb7be2a4c8b0 = 1;
  agent._blackboard.var_b213ded5043dfa2b = activity_instance.var_39f2ff51df55e07d.origin;
  agent._blackboard.var_6a8c50efac75caa1 = 5000;
  targetloc = activity_instance.var_39f2ff51df55e07d.origin + (0, 0, 25);
  objectivemarker = activity_instance.var_39f2ff51df55e07d.objectivemarker;
  agent forceteleport(targetloc, activity_instance.var_39f2ff51df55e07d.angles);
  explosionfx = utility::getfx("zombie_corpse_cleanup");

  if(explosionfx) {
    playFX(explosionfx, targetloc);
  }

  activity_instance thread function_77fa482d98d21b5d(agent, activity_instance.var_39f2ff51df55e07d, activity_instance.var_39f2ff51df55e07d.origin, activity_instance.var_39f2ff51df55e07d.angles);
  activity_instance thread function_66a414d5281473dc(agent);
  objidpoolmanager::update_objective_onentity(objectivemarker, agent);
  objidpoolmanager::update_objective_setzoffset(objectivemarker, 100);
}

function private function_77fa482d98d21b5d(enemy, var_39f2ff51df55e07d, var_e9004e18b5e6ea67, var_7ffcd37e2f70bc29) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  destroynavobstacle(var_39f2ff51df55e07d.navobstacleid);
  enemy.ignoreall = 1;
  var_1d016b4edfbc212a = var_e9004e18b5e6ea67 + anglesToForward(var_39f2ff51df55e07d.angles) * 200;

  sphere(var_1d016b4edfbc212a, 30, (1, 0, 0), 0, int(10 / level.framedurationseconds));
  line(enemy.origin, var_1d016b4edfbc212a, (1, 0, 0), 1, 0, int(10 / level.framedurationseconds));

  enemy setbtgoalpos(4, var_1d016b4edfbc212a);
  time = 3;

  if(enemy.subclass == "zombie_mangler") {
    enemy function_786bb6aa1b76c7ee("show_berserk", 1);
    wait 1.8;
    enemy thread zombie_mangler_berserk::function_dd6d54fa5b6feae8(1, 0);
    enemy thread function_42f06cd3a1352127();
    time = 1;
  }

  if(isalive(enemy)) {
    enemy utility::waittill_any_timeout(time, "goal", "death");
    enemy clearbtgoal(4);
    enemy.ignoreall = 0;
  }

  var_39f2ff51df55e07d.navobstacleid = function_8bf6c5fe849106c4(var_e9004e18b5e6ea67, var_7ffcd37e2f70bc29, 6, 130, 100);
}

function private function_42f06cd3a1352127() {
  self endon(#"death");
  self endon(#"hash_2bb7addb99b3d0f4");

  while(isalive(self)) {
    velocity = self.velocity;
    var_ec649bf9628b9bce = lengthsquared(velocity);
    var_a31efe9e906c523b = var_ec649bf9628b9bce >= 900;

    if(var_a31efe9e906c523b) {
      var_e634391cd94f5e81 = 0.2;
      move_vector = velocity * var_e634391cd94f5e81;
      predicted_pos = self getcentroid() + move_vector;
      players = getplayersinradius(predicted_pos, 64);

      foreach(player in players) {
        if(!isalive(player) || player vehicle::is_in_vehicle()) {
          continue;
        }

        facing_vec = anglesToForward(self.angles);
        enemy_vec = player.origin - self.origin;
        var_9daa30d9ff167aa7 = (enemy_vec[0], enemy_vec[1], 0);
        var_52e9e9b2cd47aea1 = (facing_vec[0], facing_vec[1], 0);
        var_9daa30d9ff167aa7 = vectorNormalize(var_9daa30d9ff167aa7);
        var_52e9e9b2cd47aea1 = vectorNormalize(var_52e9e9b2cd47aea1);
        enemy_dot = vectordot(var_52e9e9b2cd47aea1, var_9daa30d9ff167aa7);

        if(enemy_dot < 0) {
          continue;
        }

        player playlocalsound("melee_character_gunmed_pri_1_hit_npc");
        player dodamage(20, player.origin, self, undefined, "MOD_IMPACT");
        player setvelocity(vectorNormalize(player.origin - self.origin) * 480);
      }
    }

    wait 0.2;
  }
}

function private function_66a414d5281473dc(ai) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  ai waittill(#"death");
  namespace_d7fa4530141146a5::function_501e44ea1cb9219d(self.var_39f2ff51df55e07d.objectivemarker);
  function_1f83519881fc294d(ai.origin);
  self notify(#"hash_c28830262a77f8d5");
}

function private function_1f83519881fc294d(position) {
  groundposition = getgroundposition(position, 1);
  spawnoptions = common_item::function_65c7b093a7001815(groundposition);
  level common_item::function_38cde6a6acb68ea6(self.lootlist, 11, spawnoptions);
  var_91507d2a1dc52ea7 = utility::getStruct("ability_case_" + self.varianttag, "targetname");

  if(var_91507d2a1dc52ea7.origin) {
    self.var_8a52f1ad442f7d5c = utility::callsharedfunc(#"hash_64a9edd36b275b6", #"spawn", var_91507d2a1dc52ea7.origin, undefined, undefined, #"default", var_91507d2a1dc52ea7.angles);

    if(self.var_8a52f1ad442f7d5c) {
      self.var_8a52f1ad442f7d5c.var_732e6bc7b3fbb50f = 1;
    }
  }
}