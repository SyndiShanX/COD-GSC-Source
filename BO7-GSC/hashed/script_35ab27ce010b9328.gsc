/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_35ab27ce010b9328.gsc
**********************************************/

#using script_1251a562fb9b0cd1;
#using script_1284b3cfbb3c5dff;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_42f1b4ddcbbf98b4;
#using scripts\common\activity_nexus\activity_player_broadcasting.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\turret;
#using scripts\common\utility;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\utility\game_utility;
#using scripts\ob\activities\ob_activity_definition_utils;
#using scripts\ob\activities\ob_activity_vo_utility;

#namespace namespace_379117df39321178;

function private autoexec __init__system__() {
  system::register(#"hash_95679db67905b88a", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_HARVESTERORB", &function_9d726b3ca3753f33);
}

function function_9d726b3ca3753f33() {
  activity_common::function_944074f3079c1d4e("REV_OB_HARVESTERORB", 0, &function_79a838827df4466e);
  activity_common::function_944074f3079c1d4e("REV_OB_HARVESTERORB", 1, &function_1d1a57e95cea1796);
  activity_common::function_944074f3079c1d4e("REV_OB_HARVESTERORB", 2, &function_71c8164a87b6eff2);
  activity_common::function_944074f3079c1d4e("REV_OB_HARVESTERORB", 3, &function_4d6945de814426fd);
  activity_common::function_944074f3079c1d4e("REV_OB_HARVESTERORB", 4, &function_cfb6aea44c7a6e15);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_5ece2f5bd491cb70, "REV_OB_HARVESTERORB");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_cf56ea1273d33760, "REV_OB_HARVESTERORB");
  activity_common::function_2dd4f07fa5c3e911("PlayerEnteredAwarenessZone", &function_575b8a8eb839e630, "REV_OB_HARVESTERORB");
  activity_common::function_2dd4f07fa5c3e911("PlayerAbandon", &function_c7871b7129e9c0c8, "REV_OB_HARVESTERORB");
  activity_common::function_944074f3079c1d4e("REV_OB_HARVESTERORB", 5, &function_7b6a5d5efa2fd4d);
  utility::add_fx("drone_damaged_smoke_vfx", "vfx_sat_drone_damage_trail_smk");
  utility::add_fx("drone_scan_vfx", "vfx_jup_gameplay_spy_drones_scan");
  utility::add_fx("helper_drone_explode", "vfx_sat_drone_hit_damage_explo");
  level.var_3d0e64bfc40b241b = throttle::throttle_initialize("ob_drone_move", 1, level.framedurationseconds ?? 0.1);
  level.var_248484aa7e0c4178 = getdvarint(@ "hash_bdd56a28a2348a3c", 1);
  namespace_afd630c962d60666::function_a04a87ce2edcdd82();
}

function function_79a838827df4466e() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activityvariantdefinition = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  activity_instance.var_91c91f4a631c481d = activityvariantdefinition;
  activity_instance.difficulty_region = function_b951365c8dad777d();
  activity_instance.var_4555610f800bc20b = ["marshall", "karma"];
  activity_instance thread function_5d9975a916cca6ce();
}

function function_5d9975a916cca6ce() {
  self.var_4531031c457be57b = utility::getStructArray("harvesterorb_exclusion_area", "targetname");
  thread function_ea8cc13e77d6c4d1();
  self.settings = self.var_91c91f4a631c481d;
  var_5ebf76b3e597be85 = self.settings.var_2858c1d9ffae3f84.var_3af1960784817aa8;
  self.location = activity_instance_common::function_776ee11e7acc64a5(self);
  self.spawn_pos = getgroundposition(self.location, 300);
  var_8e33ec0b4c9eca36 = self.spawn_pos[2] + randomfloatrange(var_5ebf76b3e597be85.var_9d4b464f832c27d3, var_5ebf76b3e597be85.var_9d6e5c4f83529fed);
  self.spawn_pos = (self.spawn_pos[0], self.spawn_pos[1], var_8e33ec0b4c9eca36);
  spawnoptions = {
    #goal: #"surveying", #var_2e324f70088600b3: 1, #canmove: 1, #spawnpos: self.spawn_pos, #enableaimassist: 1, #candamage: 1
  };
  activityvariantdefinition = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  spawnoptions.var_2858c1d9ffae3f84 = activityvariantdefinition.var_2858c1d9ffae3f84;
  spawnoptions.difficulty_region = self.difficulty_region;

  if(level.var_248484aa7e0c4178) {
    spawnoptions.var_2e324f70088600b3 = 0;
    spawnoptions.var_d2239bfa942af92e = 1;
  }

  var_c6667acdffcae3b2 = namespace_10644456bd81b45c::function_3d53a3c4bd631ec3("script_model", spawnoptions.spawnpos);
  var_c6667acdffcae3b2.activity_instance = self;
  var_efb293e5d8628aff = namespace_afd630c962d60666::function_d664e23d9508b462(spawnoptions, var_c6667acdffcae3b2);
  turret::function_6697525b8034338a(var_efb293e5d8628aff);
  var_efb293e5d8628aff namespace_afd630c962d60666::function_e0de4dce57ae487();
  var_efb293e5d8628aff callback::add(#"on_ping", &function_27a18c325b9b3bc2);
  self.drone = var_efb293e5d8628aff;
  var_efb293e5d8628aff thread namespace_afd630c962d60666::function_dbc3536438aea5e0();
  var_efb293e5d8628aff thread namespace_afd630c962d60666::function_ca8bc107d17150f6();
  var_efb293e5d8628aff setscriptablepartstate(#"drone", #"activity");
  namespace_1d3efb0653be7db7::function_9c6b2d04234d7b5e(self, var_efb293e5d8628aff);

  if(!isDefined(level.ob.drones)) {
    level.ob.drones = [];
  }

  level.ob.drones[level.ob.drones.size] = var_efb293e5d8628aff;

  var_efb293e5d8628aff thread namespace_afd630c962d60666::function_5fc6b44c9edd444a();

  if(level.var_248484aa7e0c4178) {
    thread function_658567df9da2275c(var_efb293e5d8628aff);
  }

  thread function_9d78f32e0efd5642();
}

function private function_658567df9da2275c(var_efb293e5d8628aff) {
  self notify("74dab86a840a71bc");
  self endon("74dab86a840a71bc");
  activity_instance = self;
  var_efb293e5d8628aff waittill(#"hash_c5b00d1f474077b8");
  var_52225d70e4b5552b = {};
  var_52225d70e4b5552b.participants = activity_instance.playerparticipants;
  var_52225d70e4b5552b.startorigin = var_efb293e5d8628aff.origin;
  var_52225d70e4b5552b.startangles = var_efb293e5d8628aff.angles;
  var_194dbb2d345ed36b = activity_instance_common::createactivityinstance("REV_OB_TARGET_ELIMINATION", "activity_target_elimination", var_52225d70e4b5552b.startorigin, var_52225d70e4b5552b);
  assert(var_194dbb2d345ed36b);
}

function private function_9d78f32e0efd5642() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    isactive = activity_instance_common::getactivitystate(self) == "Active";
    var_2293ac0c3b458baa = self.drone && self.drone.origin;
    var_f3ae70c7866ab279 = self.var_a7787bde4fd6ef06 && self.var_a7787bde4fd6ef06 game_utility::function_985c90b550503e0d();

    if(isactive && var_2293ac0c3b458baa && var_f3ae70c7866ab279) {
      self.var_a7787bde4fd6ef06 game_utility::questcircle_move(self.drone.origin);
    }

    waitframe();
  }
}

function function_ea8cc13e77d6c4d1() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    self.var_4531031c457be57b = utility::getStructArray("harvesterorb_exclusion_area", "targetname");

    if(getdvarint(@ "hash_ef7e4ad0ee928ae4", 1)) {
      foreach(area in self.var_4531031c457be57b) {
        thread utility::draw_circle(area.origin, area.radius, (0, 0, 0), 1, 0, 300);
      }
    }

    wait 0.5;
  }
}

function function_27a18c325b9b3bc2(params) {
  thread calloutmarkerping::function_3c501da3379eca0a(params.player, params.pingindex, undefined, undefined, self.pingtimeout);
}

function function_b951365c8dad777d() {
  difficulty_region = undefined;

  if(isDefined(level.var_bd706167fc97713c)) {
    difficulty_region = [[level.var_bd706167fc97713c]](activity_instance_common::function_776ee11e7acc64a5(self));
  }

  if(!isDefined(difficulty_region) || difficulty_region == "difficulty_undefined") {
    return "difficulty_easy";
  }

  return difficulty_region;
}

function function_1d1a57e95cea1796() {
  thread function_626c84bb868d8100();
  thread function_710f0a9a49728d51();
  thread function_5cbb75887a45e42c();
}

function private function_626c84bb868d8100() {
  drone = self.drone;
  drone endon(#"main_drone_destroyed");
  drone utility::waittill_any_timeout(drone.var_4922a62c04b53c20, "engage_phase");
  namespace_e81a4357e5094976::function_639b0047db8aec67(self, "wcadronehuntreinforce");
  thread namespace_afd630c962d60666::function_6395a1838cd983f5(drone);
}

function private function_710f0a9a49728d51() {
  self notify("de96cd01898255a1");
  self endon("de96cd01898255a1");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  if(level.var_248484aa7e0c4178) {
    self.drone waittill(#"hash_c5b00d1f474077b8");
  } else {
    self.drone waittill(#"main_drone_destroyed");
  }

  if(!level.var_248484aa7e0c4178) {
    namespace_3192fb6d0258167::function_cb4750c84882dd07("scripted_success_splash");
  }

  namespace_e81a4357e5094976::function_639b0047db8aec67(self, "wcadronehuntsuccess");
  activity_instance_common::endactivity(self, 1);
}

function private function_5cbb75887a45e42c() {
  self notify("4bc0f90cffe13c2e");
  self endon("4bc0f90cffe13c2e");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    waitframe();

    if(self.playerparticipants.size <= 0) {
      self.drone namespace_afd630c962d60666::function_50b8681675cdb7f6(500);
      activity_instance_common::endactivity(self, 0);
      return;
    }
  }
}

function function_cfb6aea44c7a6e15() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  centerpoint = undefined;

  if(self.drone && self.drone.origin) {
    centerpoint = self.drone.origin;
  }

  return centerpoint;
}

function private function_575b8a8eb839e630(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  namespace_e81a4357e5094976::function_639b0047db8aec67(self, "wcadronehuntbrief", player_list);
}

function private function_c7871b7129e9c0c8(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  namespace_e81a4357e5094976::function_639b0047db8aec67(self, "wcadronehuntfail", player_list);
}

function function_5ece2f5bd491cb70(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
  ob_activity_definition_utils::function_f23bdcfc447427ae(player_list, 0, 1);
}

function function_cf56ea1273d33760(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;

  foreach(player in player_list) {
    if(isPlayer(player)) {
      if(self.drone.targetplayer && self.drone.targetplayer == player) {
        self.drone namespace_afd630c962d60666::function_c2373db857efa03(self.playerparticipants);
      }

      player notify(#"hash_62e31cf3ec053a0a");
    }
  }
}

function function_7b6a5d5efa2fd4d(relevantinfostruct) {
  var_983974fc347bb3cb = spawnStruct();
  var_983974fc347bb3cb.origin = getgroundposition(self.drone.origin, 100);
  var_983974fc347bb3cb.angles = (0, 0, 0);
}

function function_71c8164a87b6eff2() {}

function function_4d6945de814426fd() {
  thread namespace_afd630c962d60666::function_5b08f8a38f67c6f2(self.drone);
}