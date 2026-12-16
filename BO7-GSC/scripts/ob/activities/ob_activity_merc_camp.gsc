/***********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\ob\activities\ob_activity_merc_camp.gsc
***********************************************************/

#using script_1284b3cfbb3c5dff;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2304453c69e996e2;
#using script_2a9058c1321cd25d;
#using script_41b44f1eb238e6ff;
#using script_53c2c322b3861114;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\common\activity_nexus\activity_player_broadcasting.gsc;
#using scripts\ob\systems\region_difficulty_manager.gsc;
#using script_6df6604a74a7a9c7;
#using scripts\common\spatial_zone_container.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\script;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\ai_behavior;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\utility\outline;
#using scripts\mp\utility\squad_utility;
#using scripts\ob\activities\ob_activity_definition_utils;
#using scripts\ob\activities\ob_activity_vo_utility;
#using scripts\ob\ob_soldier_util;
#using scripts\ob\systems\ob_activity_manager;
#using scripts\ob\systems\ob_humans;

#namespace ob_activity_merc_camp;

function function_98bd695a464986f8() {}

function private autoexec __init__system__() {
  system::register(#"hash_f2bcef7cf4d0fdf0", #"activity_common", &function_581ca676231cd698, undefined);
}

function private function_581ca676231cd698() {
  activity_common::registeractivitytype("REV_OB_MERC_CAMP", &function_af7221656ce4f607);
}

function autoexec function_3cf4d48e1e1dde24() {
  level._effect["turret_muzflash"] = loadfxasset("vfx_core_muz_minigun_flash_cheap");
}

function function_af7221656ce4f607() {
  activity_common::function_944074f3079c1d4e("REV_OB_MERC_CAMP", 0, &function_801323decde0f6e1);
  activity_common::function_944074f3079c1d4e("REV_OB_MERC_CAMP", 1, &function_c0069c6c1dde7649);
  activity_common::function_944074f3079c1d4e("REV_OB_MERC_CAMP", 2, &function_7c6be43e80f78169);
  activity_common::function_944074f3079c1d4e("REV_OB_MERC_CAMP", 3, &function_7a6da5f712ed00c6);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_4e1bd95e6e484f2f, "REV_OB_MERC_CAMP");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_3adfdc0bdc4bbdaf, "REV_OB_MERC_CAMP");
  activity_common::function_2dd4f07fa5c3e911("PlayerEnteredAwarenessZone", &function_922567a1ce765c40, "REV_OB_MERC_CAMP");
  activity_common::function_2dd4f07fa5c3e911("PlayerExitedAwarenessZone", &function_d3ad44a1c30e2e6, "REV_OB_MERC_CAMP");
  level.merc_camp_blocker_agent_throttle = throttle::throttle_initialize("merc_camp_blocker_agent_throttle", 1, 0.5);
}

function function_801323decde0f6e1() {
  self endon(#"instance_destroyed");

  if(!isDefined(level.activities.var_5e5978193a41862b)) {
    level.activities.var_5e5978193a41862b = {
      #var_1045367e983ba618: 0, #var_12e11e6f433f0a2a: 0
    };
  }

  if(!level.activities.var_5e5978193a41862b.var_1045367e983ba618) {
    activity_common::function_2dd4f07fa5c3e911("InstanceBegin", &function_40980edc87776a8b, "REV_OB_SUPPLY_DROP");
    activity_common::function_2dd4f07fa5c3e911("InstanceEnd", &function_ab91f17beffa3e53, "REV_OB_SUPPLY_DROP");
    level.activities.var_5e5978193a41862b.var_1045367e983ba618 = 1;
  }

  activityvariantdefinition = namespace_9085ae059032a84f::function_837a0c8626c9b419();
  self.var_91c91f4a631c481d = namespace_9085ae059032a84f::function_9129cd8075c85c09(activityvariantdefinition);
  setdvarifuninitialized(@ "hash_181e765f7a6858d2", self.var_91c91f4a631c481d.var_e965ac8995a53a89);
  setdvarifuninitialized(@ "hash_683ddaf9dc721a27", self.var_91c91f4a631c481d.var_e965a98995a533f0);
  self.var_c4ba58fd936d79f1 = utility::getStructArray(self.varianttag, "targetname")[0];

  if(!self.var_c4ba58fd936d79f1) {
    activity_instance_common::function_9aeeabe50fc9cc3e(self);
    return;
  }

  self.difficulty_region = region_difficulty_manager::function_e95a73996d4d3229(self.var_c4ba58fd936d79f1.origin);

  if(self.difficulty_region == "difficulty_undefined") {
    self.difficulty_region = "difficulty_easy";
  }

  self.var_9300db9d73a80ede = 1;

  switch (self.difficulty_region) {
    case #"hash_7bb2cd766703d463":
      self.var_6fde0509b768d50f = #"ob_minor_activity_complete_green";
      break;
    case #"hash_af83e47edfa8900a":
      self.var_9300db9d73a80ede = 2;
      self.var_6fde0509b768d50f = #"ob_minor_activity_complete_yellow";
      break;
    case #"hash_5343b465e56ec9a4":
      self.var_6fde0509b768d50f = #"ob_minor_activity_complete_red";
      break;
    case #"hash_651f76c0ad6741ec":
      self.var_6fde0509b768d50f = #"ob_minor_activity_complete_orange";
      break;
    default:
      break;
  }

  self.var_2595e35f3b867fb4 = undefined;
  self.var_cd38a428a87732ce = undefined;
  self.var_1eb4548a094385c4 = [];
  self.var_7c6a14aaab8d3a32 = [];
  self.var_366bb5477d1e8e05 = [];
  self.var_3e0be2038aacf981 = [];
  self.var_b748d7198b3af123 = [];
  self.var_baa34b7d898459c7 = [];
  self.var_324ee51418b55f61 = [];
  self.n_radius = 512;
  self.var_f6acc3926b3da25e = 0;
  self.var_7972a140ba94ec1e = 0;
  self.var_772ce0ec7032e594 = 0;
  self.var_f4f91556935fc7b8 = 0;
  self.var_e448bc81c2426cf9 = [];
  self.var_6710c248eab7b13e = undefined;
  self.var_e982068b2d06c6f5 = [];
  self.var_77825b2a6902fa8d = 0;
  thread function_7470b3f6c233a325();
  thread function_5e2d5400919cff77();
  thread function_8eaca4fc105939ef();
  thread function_21811bb0afce307f();

  if(self.var_c4ba58fd936d79f1.script_parameters == "only_props") {
    level thread function_35f070bdae8b8d2c(self);
  }

  self.var_82990baca12b59e8 = 1;
  namespace_e81a4357e5094976::function_3844a29027b73897();
  waitframe();
  thread function_6092d36d6b04c071();
  self.var_7b3d9e1eb426ada0 = getdvarint(@ "hash_7ad54859d9c698f7", 5);
  utility::ent_flag_wait("cover_ready");

  thread function_91696900a4b41c73();

  if(self.var_e7b6adbe385c7c18.scriptable) {
    self.var_e7b6adbe385c7c18.scriptable.activity_instance = self;
  }

  activity_instance_common::function_46135a69bddfec2c(self);
}

function function_91696900a4b41c73() {
  level endon(#"game_ended");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    if(getdvarint(@ "hash_353abc235a10f418", 0)) {
      foreach(agent in self.var_3e0be2038aacf981) {
        sphere(agent.origin, 35, (1, 0, 0), 0, 1);
        line(agent.origin, self.var_c4ba58fd936d79f1.origin, (1, 0, 0), 1, 0, 1);
      }

      foreach(agent in self.var_b748d7198b3af123) {
        sphere(agent.origin, 35, (1, 0, 0), 0, 1);
        line(agent.origin, self.var_c4ba58fd936d79f1.origin, (1, 0, 0), 1, 0, 1);
      }
    }

    waitframe();
  }
}

function function_d379de3ec8858244() {
  level endon(#"game_ended");
  self endon(#"death");
  utility::flag_wait("cleanup_prop_only_merc_camps");
  self delete();
}

function function_35f070bdae8b8d2c(activityinstance) {
  level endon(#"game_ended");
  activityinstance endon(#"instance_destroyed");
  level notify("watch_to_empty_merc_camp_singleton" + activityinstance.varianttag);
  waitframe();
  level endon("watch_to_empty_merc_camp_singleton" + activityinstance.varianttag);
  region = undefined;

  while(!isDefined(region)) {
    region = function_1fce1da6e1f75c03(activityinstance);
    wait 1;
  }

  utility::flag_wait("cleanup_prop_only_merc_camps");
  var_1628f6d8febc406d = activityinstance.var_c4ba58fd936d79f1 namespace_be3150865da9d2f1::function_cf08deb3645464d3("s_merc_camp_vehicle", "targetname");

  if(var_1628f6d8febc406d.size > 0) {
    activityinstance thread function_1be63c24410f6ba4(activityinstance);
    return;
  }

  activity_instance_common::function_9aeeabe50fc9cc3e(activityinstance);
}

function function_1be63c24410f6ba4(activityinstance) {
  level endon(#"game_ended");

  while(!isDefined(activityinstance.var_cff0b3fd3f8aae9e) || activityinstance.var_cff0b3fd3f8aae9e.size < 1) {
    wait 1;
  }

  foreach(vehicle in activityinstance.var_cff0b3fd3f8aae9e) {
    vehicle delete();
  }

  activity_instance_common::function_9aeeabe50fc9cc3e(activityinstance);
}

function function_1fce1da6e1f75c03(activityinstance) {
  var_a98d07f7a054ff29 = "Activity";
  ActivityTypeName = "REV_OB_MERC_CAMP";
  var_4312b79c960726b6 = activityinstance.varianttag;
  regions = region_difficulty_manager::function_4f8f6054ecabf2dc();
  region = undefined;

  foreach(region in regions) {
    if(isDefined(level.var_e607236b193eb0c1.var_559750d3b21f479f[var_a98d07f7a054ff29][region.index][ActivityTypeName])) {
      var_c233e7a3293d7096 = level.var_e607236b193eb0c1.var_559750d3b21f479f[var_a98d07f7a054ff29][region.index][ActivityTypeName][var_4312b79c960726b6];

      if(isDefined(var_c233e7a3293d7096)) {
        return region;
      }
    }
  }
}

function function_c0069c6c1dde7649() {
  if(self.var_77825b2a6902fa8d) {
    namespace_b5d6686c7416637::function_5dfdbe19a599ae9d(self.var_c4ba58fd936d79f1.origin, 1500);
  }

  function_59d4082e9af5e35f();
  thread function_2e0516c58921029f();
  thread function_226c407fa0525ebf();
  thread function_f7476e006cc75ffd();
  thread function_47ade808b9bcb21e();
  thread function_3cd24dfb55e16ad();
  thread function_7c3640f139309ce7();
}

function function_7c6be43e80f78169() {
  activity_succeeded = activity_instance_common::function_6bb0be4a3940d6e3(self);

  if(self.var_e982068b2d06c6f5.size > 0) {
    foreach(drone in self.var_e982068b2d06c6f5) {
      data = spawnStruct();
      data.inflictor = undefined;
      drone namespace_b5d6686c7416637::function_ed8981f34799cf8e(data);
    }
  }

  if(isDefined(self.var_2103d32051a84e1c)) {
    function_b43716082f77e5e5(self.var_2103d32051a84e1c);
  }

  self.var_5959c36e9f0c82d3 = 0;

  if(self.var_c9876a8e7895a3a) {
    self.var_c9876a8e7895a3a notify(#"child_activity_begin");

    if(activity_succeeded) {
      level thread function_8cfd23439e11af5(self.var_c9876a8e7895a3a, self.playerparticipants);
      return;
    }

    level thread function_3b877b6b99163358(self.var_c9876a8e7895a3a);
  }
}

function function_7a6da5f712ed00c6() {
  var_38694dfbe011fd89 = self.var_c4ba58fd936d79f1.script_parameters == "only_props";

  if(isDefined(self.var_a0ae16ad53ad49e5)) {
    self.var_a0ae16ad53ad49e5 freescriptable();
  }

  if(self.var_324ee51418b55f61.size > 0 && !var_38694dfbe011fd89) {
    foreach(scriptable in self.var_324ee51418b55f61) {
      scriptable setscriptablepartstate("state", "hidden");
    }
  }

  if(isDefined(self.var_56ba858461cc6752)) {
    self.var_56ba858461cc6752 freescriptable();
  }

  if(self.var_baa34b7d898459c7.size > 0 && !var_38694dfbe011fd89) {
    foreach(barrel in self.var_baa34b7d898459c7) {
      if(isDefined(barrel)) {
        barrel freescriptable();
        barrel = undefined;
      }
    }
  }

  if(self.var_366bb5477d1e8e05.size > 0 && !var_38694dfbe011fd89) {
    namespace_b5d6686c7416637::function_3604220db3a0a0cf(self.var_366bb5477d1e8e05);
  }

  if(!var_38694dfbe011fd89) {
    namespace_20068dc888f24d36::function_efed3b94b1f93a();
  }

  if(self.var_7c6a14aaab8d3a32.size > 0) {
    foreach(mine in self.var_7c6a14aaab8d3a32) {
      if(isDefined(mine)) {
        mine delete();
      }
    }
  }

  namespace_20068dc888f24d36::function_1467dab20b2d22();

  foreach(vehicle in self.var_e448bc81c2426cf9) {
    vehicle thread namespace_20068dc888f24d36::function_16f13e7feb0abb24(3000);
  }

  self.var_56ae48f9eceb8b3a = undefined;
  self.var_f4855a3f09b3db24 = undefined;

  if(self.var_c9876a8e7895a3a && activity_instance_common::getactivitystate(self.var_c9876a8e7895a3a) == "Active") {
    if(self.var_c9876a8e7895a3a.var_a4350e73a4097c74) {
      self.var_c9876a8e7895a3a.var_c331eec35ae09a48 freescriptable();
      self.var_c9876a8e7895a3a.var_c331eec35ae09a48 = undefined;
    } else {
      activity_instance_common::endactivity(self.var_c9876a8e7895a3a, 0);
    }

    return;
  }

  if(self.var_c9876a8e7895a3a && activity_instance_common::getactivitystate(self.var_c9876a8e7895a3a) == "Idle") {
    activity_instance_common::function_9aeeabe50fc9cc3e(self.var_c9876a8e7895a3a);
  }
}

function function_d7efa01d93e66da5() {}

function function_513082067d02fdd2(activityinstance) {
  activityinstance endon(#"activity_ended");
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");

  while(true) {
    self waittill(#"damage", amount, attacker);

    if(arraycontains(level.players, attacker)) {
      activityinstance notify(#"hash_bb9dcf4235959acb", attacker);
    }

    wait 1;
  }
}

function function_3472b90fdf8de091(params) {
  foreach(outline_id in self.var_a3ebe69214aec7f9) {
    outline::outlinedisable(outline_id, self);
  }

  self notify(#"merc_camp_ai_turned", params.attacker);
}

function function_4362304d91879a76(activityinstance, requestid, var_fc81d18b15d44e90) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  results = utility::waittill_any_return_params("death", "merc_camp_ai_turned");
  assert(results.size > 0);
  attacker = results[0];

  if(!isPlayer(attacker) && isPlayer(attacker.owner)) {
    attacker = attacker.owner;
  }

  var_8c1a165ee81ff55f = function_9b649316adcccbaa(requestid);

  if(isPlayer(attacker) && spatial_zone_container::function_c6b163965cbc2caa(attacker, activityinstance, "Awareness_Zone")) {
    activity_participation::function_fb0ec90aaf6d4c61(activityinstance, [attacker], "PlayerJoinedDamage");
  }

  if(!var_fc81d18b15d44e90) {
    activityinstance.var_3e0be2038aacf981 = arrayremove(activityinstance.var_3e0be2038aacf981, self);
    activityinstance.var_f6acc3926b3da25e++;
  } else {
    activityinstance.var_b748d7198b3af123 = arrayremove(activityinstance.var_b748d7198b3af123, self);
    activityinstance.var_7972a140ba94ec1e++;
  }

  namespace_9085ae059032a84f::updateprogress(activityinstance function_2a128245c3386a7e(), activityinstance);

  if(var_8c1a165ee81ff55f.status == 12) {
    activityinstance.var_772ce0ec7032e594 = 0;
    activityinstance.var_f6acc3926b3da25e = 0;
    activityinstance.var_f4f91556935fc7b8 = 0;
    activityinstance.var_7972a140ba94ec1e = 0;
    activityinstance.var_3e0be2038aacf981 = [];
    activityinstance.var_b748d7198b3af123 = [];
    return;
  }

  activityinstance.var_cba7b3dd6fdf3b01 = activityinstance function_6f838b438d55cc50();
}

function function_c4d98fe17ef6f6ea() {}

function function_f7476e006cc75ffd() {
  self endon(#"activity_ended");
  var_942e90a59bc9206b = [];
  self.var_e3f000165b94d051 = self.var_c4ba58fd936d79f1 namespace_be3150865da9d2f1::function_e72d791d8bdbe5ec("s_merc_camp_alarm", "targetname");
  self.var_9a5691be635430bb = self.var_c4ba58fd936d79f1 namespace_be3150865da9d2f1::function_cf08deb3645464d3("s_merc_camp_sentry", "targetname");

  if(self.var_9a5691be635430bb.size > 0) {
    var_942e90a59bc9206b[var_942e90a59bc9206b.size] = "s_merc_camp_sentry";
  }

  if(getdvarint(@ "hash_177edb8e50ca60cd") == 1) {
    self.var_df134123e8afb166 = self.var_c4ba58fd936d79f1 namespace_be3150865da9d2f1::function_cf08deb3645464d3("s_merc_camp_drone", "targetname");

    if(self.var_df134123e8afb166.size > 0) {
      thread function_ddeaecc4702f0476();
    }
  }

  var_c92a7bb74cf5ae16 = int(min(var_942e90a59bc9206b.size, self.var_9300db9d73a80ede));
  var_65747ea08a7469b2 = getDvar(@ "hash_b13b59a0d62a36fd", "merc_camp_random");

  if(var_65747ea08a7469b2 == "merc_camp_all") {
    var_c92a7bb74cf5ae16 = var_942e90a59bc9206b.size;
  }

  var_942e90a59bc9206b = utility::array_randomize(var_942e90a59bc9206b);
  var_8a8f0f8b6f4ee03f = utility::array_slice(var_942e90a59bc9206b, 0, var_c92a7bb74cf5ae16);

  foreach(var_445ad4c6ab68ba82 in var_8a8f0f8b6f4ee03f) {
    switch (var_445ad4c6ab68ba82) {
      case #"hash_607ec07c00f34010":
        thread function_8a7942bbf64a61a4();
        break;
      case #"hash_a5c91c69bb471104":
        if(getdvarint(@ "hash_e865e223283f1d8d", 0) == 1 || self.difficulty_region != "difficulty_easy") {
          thread function_f73b3ca7e161ad8b();
        }

        break;
      default:
        assert("<dev string:x24>" + var_445ad4c6ab68ba82);
        break;
    }

    waitframe();
  }
}

function function_59d4082e9af5e35f() {
  self endon(#"activity_ended");
  var_3543973e66a36661 = "ev_" + self.var_c4ba58fd936d79f1.script_noteworthy;
  self.var_2595e35f3b867fb4 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_3543973e66a36661, 1, 1, 1, 2);

  if(!isDefined(self.var_2595e35f3b867fb4)) {
    assertmsg("<dev string:x42>" + var_3543973e66a36661);
    return;
  }

  var_546e4eb5269dbafa = self.difficulty_region;

  var_546e4eb5269dbafa = getDvar(@ "hash_2d2062bab211cbf5", var_546e4eb5269dbafa);

  function_1a9d724a960fa19d(self.var_2595e35f3b867fb4, var_546e4eb5269dbafa, 1);
  assert(isDefined(self.var_2595e35f3b867fb4), "<dev string:x42>" + var_3543973e66a36661);

  if(isDefined(self.var_2595e35f3b867fb4)) {
    namespace_76de21d55cf80789::function_52d1342183200a8f(self.var_2595e35f3b867fb4, &function_1bf55e53e0e4b159, self);
    ai_spawn_director::function_5a08798970350207(self.var_2595e35f3b867fb4, &function_6a4eb08b56eb09f0, self);
    namespace_76de21d55cf80789::function_16b0131751c4fb39(self.var_2595e35f3b867fb4, &function_79579029f85b7e8, self);
    namespace_76de21d55cf80789::function_edecd8fd32cc3ec5(self.var_2595e35f3b867fb4, &function_72941ccbf4efa10d, self);
  }

  thread function_e14717219f21c9b8();
  thread function_f61e2813de0f81c7(self.var_2595e35f3b867fb4);
}

function function_2e0516c58921029f() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self waittill(#"hash_bb9dcf4235959acb");
  thread function_db87d3aaf8075042(20);
  wait getdvarint(@ "hash_6515033148c12e15", 15);
  thread function_d797b035ad18ae66(self.var_2595e35f3b867fb4);
  namespace_20068dc888f24d36::function_894ac80e038636c5("wcacheckpointrein");
  self.var_a4eb471d5db606c0 = 1;
  thread function_882b18c1663feb2f();
}

function function_d797b035ad18ae66(var_671b55344bb0546d) {
  self notify("c64a159a881d6801");
  self endon("c64a159a881d6801");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_21fd0d8034ab1cca = getvehiclenode(self.var_c4ba58fd936d79f1.script_noteworthy + "_GROUND", #targetname);
  assert(isDefined(var_21fd0d8034ab1cca));
  var_9f042ff152592eee = "ai_encounter_despawning_" + var_671b55344bb0546d;

  if(isDefined(var_21fd0d8034ab1cca)) {
    while(true) {
      var_d5b0753e962b6e4 = getplayersinradius(var_21fd0d8034ab1cca.origin, 2000);

      if(var_d5b0753e962b6e4.size > 5 || namespace_20068dc888f24d36::function_e710f3efecb65567(var_d5b0753e962b6e4, var_21fd0d8034ab1cca.origin, 500) || namespace_20068dc888f24d36::function_2ffc785b6076484e(var_d5b0753e962b6e4, var_21fd0d8034ab1cca.origin)) {
        function_1a9d724a960fa19d(var_671b55344bb0546d, "parachute_allowed", 1);
      } else {
        function_1a9d724a960fa19d(var_671b55344bb0546d, "ground_vehicle_allowed", 1);
      }

      level waittill(var_9f042ff152592eee);
      function_1a9d724a960fa19d(var_671b55344bb0546d, "ground_vehicle_allowed", 0);
      function_1a9d724a960fa19d(var_671b55344bb0546d, "parachute_allowed", 0);
      self waittill(#"hash_cf7be18c0995a4a3");
    }

    return;
  }

  function_1a9d724a960fa19d(var_671b55344bb0546d, "parachute_allowed", 1);
}

function function_db87d3aaf8075042(delay) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  wait delay;
  self.var_db87d3aaf8075042 = 1;
  self.var_cba7b3dd6fdf3b01 = function_6f838b438d55cc50();
  var_9f042ff152592eee = "ai_encounter_despawning_" + (self.var_2595e35f3b867fb4 ?? "");

  while(true) {
    level utility::waittill_any(var_9f042ff152592eee);
    wait 2;
    self.var_cba7b3dd6fdf3b01 = 0;
  }
}

function private function_6f838b438d55cc50() {
  activityinstance = self;

  if(!activityinstance.var_cba7b3dd6fdf3b01 && activityinstance.var_db87d3aaf8075042 && activityinstance.var_3e0be2038aacf981.size + activityinstance.var_b748d7198b3af123.size <= activityinstance.var_7b3d9e1eb426ada0) {
    foreach(soldier in activityinstance.var_3e0be2038aacf981) {
      if(!isDefined(soldier.var_a3ebe69214aec7f9)) {
        soldier.var_a3ebe69214aec7f9 = [];
      }

      foreach(player in activityinstance.playerparticipants) {
        outline_id = outline::outlineenableforplayer(soldier, player, "sat_ob_activity_stronghold_boss_outline", "level_script");
        soldier.var_a3ebe69214aec7f9[soldier.var_a3ebe69214aec7f9.size] = outline_id;
      }
    }

    foreach(soldier in activityinstance.var_b748d7198b3af123) {
      if(!isDefined(soldier.var_a3ebe69214aec7f9)) {
        soldier.var_a3ebe69214aec7f9 = [];
      }

      foreach(player in activityinstance.playerparticipants) {
        outline_id = outline::outlineenableforplayer(soldier, player, "sat_ob_activity_stronghold_boss_outline", "level_script");
        soldier.var_a3ebe69214aec7f9[soldier.var_a3ebe69214aec7f9.size] = outline_id;
      }
    }

    return 1;
  }
}

function function_882b18c1663feb2f() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_9f042ff152592eee = "ai_encounter_despawning_" + (self.var_2595e35f3b867fb4 ?? "");

  while(true) {
    level utility::waittill_any(var_9f042ff152592eee);

    foreach(vehicle in self.var_e448bc81c2426cf9) {
      vehicle thread namespace_20068dc888f24d36::function_16f13e7feb0abb24(3000);
      self.var_e448bc81c2426cf9 = arrayremove(self.var_e448bc81c2426cf9, vehicle);
    }
  }
}

function function_226c407fa0525ebf() {
  self endon(#"activity_ended");

  if(!isDefined(self.var_91c91f4a631c481d.zombieencounter) || self.var_91c91f4a631c481d.zombieencounter == "") {
    return;
  }

  var_546e4eb5269dbafa = self.difficulty_region;

  var_546e4eb5269dbafa = getDvar(@ "hash_2d2062bab211cbf5", var_546e4eb5269dbafa);

  var_101d17c5d545cace = 0;
  chance = randomint(100);

  switch (var_546e4eb5269dbafa) {
    case #"hash_7bb2cd766703d463":
      var_b9bce6a2c6a0af70 = getdvarint(@ "hash_181e765f7a6858d2", 0);
      break;
    case #"hash_af83e47edfa8900a":
      var_b9bce6a2c6a0af70 = getdvarint(@ "hash_683ddaf9dc721a27", 0);
      break;
    case #"hash_5343b465e56ec9a4":
      var_b9bce6a2c6a0af70 = getdvarint(@ "hash_cbe82ce25c4d4239", 0);
      break;
    default:
      var_b9bce6a2c6a0af70 = 0;
      break;
  }

  if(chance < var_b9bce6a2c6a0af70) {
    var_101d17c5d545cace = 1;
  }

  if(var_101d17c5d545cace) {
    self.var_c960c17aa7217b46 = [];
    self.var_c960c17aa7217b46 = self.var_c4ba58fd936d79f1 namespace_be3150865da9d2f1::function_cf08deb3645464d3(self.var_91c91f4a631c481d.var_788b9af1a1807c6f, "targetname");
    self waittill(#"hash_cf7be18c0995a4a3");

    if(self.var_c960c17aa7217b46.size > 0) {
      pos = utility::array_random(self.var_c960c17aa7217b46);
    } else {
      pos = function_239fa3b8592a2b7();
    }

    if(isDefined(pos)) {
      self.var_2103d32051a84e1c = ai_spawn_director::spawn_request("ai_encounter:" + self.var_91c91f4a631c481d.zombieencounter, pos.origin, self.var_91c91f4a631c481d.zombieradius, 1, 1, 0);
      self.var_fb02babc2a96f94a = pos.origin;
      ai_spawn_director::function_71b3c575c1426546(self.var_2103d32051a84e1c, &function_b9768738c38915a5, self);
      function_1a9d724a960fa19d(self.var_2103d32051a84e1c, var_546e4eb5269dbafa, 1);
      self.var_5959c36e9f0c82d3 = 1;
      thread function_3fc17331e8ddf308();
      thread function_2259ce1199b27e15();
    }
  }
}

function function_239fa3b8592a2b7() {
  self endon(#"activity_ended");
  attempts = 0;

  while(true) {
    angle = randomfloatrange(1, 360);
    rad = randomfloatrange(self.var_91c91f4a631c481d.var_c43aaec4aceec0af, self.var_91c91f4a631c481d.zombiemaxdistance);
    pos = spawnStruct();
    var_610b8e887cb333fd = self.var_c4ba58fd936d79f1.origin[0];
    cy = self.var_c4ba58fd936d79f1.origin[1];
    var_610b8c887cb32f97 = self.var_c4ba58fd936d79f1.origin[2];
    dist = 0;
    posx = var_610b8e887cb333fd + rad * cos(angle);
    posy = cy + rad * sin(angle);
    pos.origin = getclosestpointonnavmesh((posx, posy, var_610b8c887cb32f97), undefined, 0, 0, 0);
    center = getclosestpointonnavmesh(self.var_c4ba58fd936d79f1.origin, undefined, 0, 0, 0);

    if(isDefined(pos.origin) && isDefined(center)) {
      dist = distance2d(pos.origin, center);
    }

    if(dist > self.var_91c91f4a631c481d.var_c43aaec4aceec0af && dist < self.var_91c91f4a631c481d.zombiemaxdistance) {
      break;
    }

    wait 0.1;
    attempts += 1;

    if(attempts > 5) {
      break;
    }
  }

  return pos;
}

function function_7470b3f6c233a325() {
  self endon(#"activity_ended");
  structs = self.var_c4ba58fd936d79f1 namespace_be3150865da9d2f1::function_cf08deb3645464d3("s_merc_camp_vehicle", "targetname");

  if(structs.size > 0) {
    if(structs.size > 1) {
      var_6b00940759c5fb05 = int(min(structs.size, 1));
      var_ba84e478a8db9213 = int(min(structs.size, 3));

      if(var_ba84e478a8db9213 > var_6b00940759c5fb05) {
        var_a3ac6fb908f611b0 = randomintrange(var_6b00940759c5fb05, var_ba84e478a8db9213);
      } else {
        var_a3ac6fb908f611b0 = var_6b00940759c5fb05;
      }

      var_49b1d4c03abc1262 = utility::array_randomize(structs);
      var_5e04ae23afbe9c4f = utility::array_slice(var_49b1d4c03abc1262, 0, var_a3ac6fb908f611b0);
    } else {
      var_5e04ae23afbe9c4f = structs;
    }

    namespace_20068dc888f24d36::function_4ad66bfa02812252("veh_sat_medium_truck_ob", var_5e04ae23afbe9c4f, 3000);
  }
}

function function_5e2d5400919cff77() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  if(!isDefined(self.var_366bb5477d1e8e05)) {
    self.var_366bb5477d1e8e05 = [];
  }

  var_7d61048eb831bd93 = "e_cover_" + self.var_c4ba58fd936d79f1.script_noteworthy;
  self.var_366bb5477d1e8e05 = namespace_b5d6686c7416637::function_a315cc5d1dee425a(var_7d61048eb831bd93);
  var_2f1ca38f5774a3c3 = [];

  foreach(cover in self.var_366bb5477d1e8e05) {
    if(cover.script_noteworthy == "ladder") {
      var_2f1ca38f5774a3c3[var_2f1ca38f5774a3c3.size] = cover;
    }
  }

  while(true) {
    wait 0.1;
    var_c4699a40f8084d4b = 0;

    foreach(cover in var_2f1ca38f5774a3c3) {
      if(!cover.scriptables) {
        var_c4699a40f8084d4b = 1;
        break;
      }

      foreach(scriptable in cover.scriptables) {
        if(scriptable getscriptablepartstate(#"state", 0, 1) != #"visible") {
          var_c4699a40f8084d4b = 1;
          break;
        }
      }
    }

    if(!var_c4699a40f8084d4b) {
      break;
    }
  }

  var_2f1ca38f5774a3c3 = undefined;
  waitframe();
  function_9d6e36ee18e16677();
  utility::ent_flag_set("cover_ready");
}

function function_9d6e36ee18e16677() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  namespace_20068dc888f24d36::function_32cfd42b1e17145d();
}

function function_21811bb0afce307f() {
  self endon(#"activity_ended");
  var_50fca865ff4e803f = "s_merc_camp_flag_" + self.var_c4ba58fd936d79f1.script_noteworthy;
  var_f00ac01b729dc50 = getentitylessscriptablearray(var_50fca865ff4e803f, #targetname, self.var_c4ba58fd936d79f1.origin, 3000);

  foreach(scriptable in var_f00ac01b729dc50) {
    if(isDefined(scriptable.classname) && issubstr(scriptable.classname, "scriptable_ob_toggleable")) {
      scriptable setscriptablepartstate("state", "visible");
      self.var_324ee51418b55f61[self.var_324ee51418b55f61.size] = scriptable;
    }
  }
}

function function_8a7942bbf64a61a4() {
  self endon(#"activity_ended");
  assert(self.var_1daf4a2901c1bfaf.size > 0, "<dev string:x99>" + "<dev string:xd1>");

  while(self.var_3e0be2038aacf981.size == 0) {
    waitframe();
  }

  var_d610710cd23beb8b = self.var_1daf4a2901c1bfaf.size;

  if(self.var_1daf4a2901c1bfaf.size > 1) {
    var_f90eeaf1c3447804 = int(min(self.var_1daf4a2901c1bfaf.size, 3));
    var_3749585861eba39a = int(min(self.var_1daf4a2901c1bfaf.size, 12));

    if(var_3749585861eba39a > var_f90eeaf1c3447804) {
      var_d610710cd23beb8b = randomintrange(var_f90eeaf1c3447804, var_3749585861eba39a);
    } else {
      var_d610710cd23beb8b = var_f90eeaf1c3447804;
    }
  }

  var_49b1d4c03abc1262 = utility::array_randomize(self.var_1daf4a2901c1bfaf);

  for(index = 0; index < var_d610710cd23beb8b; index++) {
    var_8de6f80b3674ce04 = "bp_" + self.var_c4ba58fd936d79f1.script_noteworthy + "_mine" + index;
    mine = namespace_b5d6686c7416637::function_9e645c16d9c070a7(var_49b1d4c03abc1262[index].origin, var_8de6f80b3674ce04, self.var_3e0be2038aacf981[0], undefined, mine.angles, 1);
    mine.allowfriendlyfire = 1;
    self.var_7c6a14aaab8d3a32[self.var_7c6a14aaab8d3a32.size] = mine;
    mine thread function_a03b8679b05ba716(self);
    activity_participation::function_d041ee0ec570299d(mine);
    mine thread function_513082067d02fdd2(self);
    waitframe();
  }
}

function function_a03b8679b05ba716(activityinstance) {
  self endon(#"death");
  activityinstance endon(#"activity_ended");
  self waittill(#"trigger_grenade", ents);

  if(ents.size > 0) {
    if(ents[0] vehicle::is_vehicle()) {
      occupants = vehicle_occupancy::get_all_occupants(ents[0], 0);

      if(occupants.size > 0) {
        foreach(occupant in occupants) {
          if(arraycontains(level.players, occupant)) {
            ents[0] = occupant;
          }
        }
      }
    }

    if(arraycontains(level.players, ents[0])) {
      if(!arraycontains(activityinstance.playerparticipants, ents[0])) {
        activity_participation::function_fb0ec90aaf6d4c61(activityinstance, ents[0], "PlayerJoinedDamage");
      }

      activityinstance notify(#"hash_bb9dcf4235959acb", ents[0]);
    }
  }
}

function function_f73b3ca7e161ad8b() {
  self endon(#"activity_ended");
  assert(self.var_9a5691be635430bb.size > 0, "<dev string:x99>" + "<dev string:xe2>");
  self.var_704c3b198e3c8def = throttle::throttle_initialize("sentry_health_bar_update", 2);
  var_450619d9bdb6bab6 = self.var_9a5691be635430bb.size;

  if(self.var_9a5691be635430bb.size > 1) {
    var_3daf0616e0ce4a6b = int(min(self.var_9a5691be635430bb.size, 1));
    var_34fed4bfc6dc203d = int(min(self.var_9a5691be635430bb.size, 3));

    if(var_34fed4bfc6dc203d > var_3daf0616e0ce4a6b) {
      var_450619d9bdb6bab6 = randomintrange(var_3daf0616e0ce4a6b, var_34fed4bfc6dc203d);
    } else {
      var_450619d9bdb6bab6 = var_3daf0616e0ce4a6b;
    }
  }

  var_49b1d4c03abc1262 = utility::array_randomize(self.var_9a5691be635430bb);

  for(index = 0; index < var_450619d9bdb6bab6; index++) {
    var_49b1d4c03abc1262[index].var_39d44780b528c773 = 1;
    var_49b1d4c03abc1262[index].var_b9ac62a4e325b4be = #"killstreak";
    namespace_20068dc888f24d36::function_dc1df167aa3886ac(var_49b1d4c03abc1262[index], &function_50f8744a575810ff, undefined, 1, undefined);
    waitframe();
  }
}

function private function_50f8744a575810ff(params) {
  params.activity_instance activity_participation::function_d041ee0ec570299d(self);
  thread function_513082067d02fdd2(params.activity_instance);
  thread function_64f20590bdf8c79d(params.activity_instance);

  if(params.activity_instance.var_c4ba58fd936d79f1.script_parameters == "only_props") {
    thread function_d379de3ec8858244();
  }
}

function function_64f20590bdf8c79d(activityinstance) {
  self endon(#"death");
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");

  while(true) {
    if(isDefined(self.besttarget) && arraycontains(level.players, self.besttarget)) {
      if(!arraycontains(activityinstance.playerparticipants, self.besttarget)) {
        activity_participation::function_fb0ec90aaf6d4c61(activityinstance, [self.besttarget], "PlayerJoinedDamage");
      }

      activityinstance notify(#"hash_bb9dcf4235959acb", self.besttarget);
    }

    wait 1;
  }
}

function function_8eaca4fc105939ef() {
  var_a262fb111cfa520c = self.var_c4ba58fd936d79f1 namespace_be3150865da9d2f1::function_e72d791d8bdbe5ec("s_merc_camp_cache", "targetname");

  if(var_a262fb111cfa520c) {
    self.var_a0ae16ad53ad49e5 = common_cache::function_9bc018c1b8aad720(#"activity_merc_camp", var_a262fb111cfa520c.origin, var_a262fb111cfa520c.angles);
  }
}

function function_47ade808b9bcb21e() {
  self endon(#"activity_ended");

  if(self.difficulty_region == "difficulty_easy") {
    return;
  }

  spawnchance = getdvarfloat(@ "hash_ac20e1c50f0ca8fe", 0.5);

  if(randomfloat(1) > spawnchance) {
    return;
  }

  self waittill(#"hash_bb9dcf4235959acb");
  var_1fdebe2635c554a0 = utility::array_removedead_or_dying(self.var_3e0be2038aacf981);

  if(var_1fdebe2635c554a0.size == 0 || self.var_e2fbbbbf65e236fe) {
    return;
  }

  var_3bb1a893fe03c219 = var_1fdebe2635c554a0[0];
  var_96875aa13364c51d = self.var_c4ba58fd936d79f1 namespace_be3150865da9d2f1::function_e72d791d8bdbe5ec("killstreak_support", "script_noteworthy");

  if(isDefined(var_96875aa13364c51d)) {
    spawnpoint = var_96875aa13364c51d.origin;
    spawnangles = var_96875aa13364c51d.angles;
  } else {
    spawnpoint = var_3bb1a893fe03c219 getorigin();
    spawnangles = var_3bb1a893fe03c219 getplayerangles();
  }

  namespace_20068dc888f24d36::function_ded5fcf7673a2ae6(var_3bb1a893fe03c219, spawnpoint, spawnangles);
}

function function_1bf55e53e0e4b159(requestid, userdata, agent, data) {
  agent endon(#"death");

  if(!isDefined(agent.ob)) {
    agent.ob = spawnStruct();
  }

  activityinstance = userdata;
  activityinstance endon(#"activity_ended");
  var_fc81d18b15d44e90 = data.waveindex > 0;
  agent.var_d229a71fb9fbe4d1 = data.var_d229a71fb9fbe4d1;

  if(!modelhastag(agent.model, "j_spine4")) {
    function_3bb3093426c9fec3(agent, "encounter spawn");
  }

  if(!var_fc81d18b15d44e90) {
    activityinstance.var_3e0be2038aacf981[activityinstance.var_3e0be2038aacf981.size] = agent;
  } else {
    agent waittill(#"unload");
    activityinstance.var_b748d7198b3af123[activityinstance.var_b748d7198b3af123.size] = agent;
    activityinstance.var_f4f91556935fc7b8++;
    namespace_9085ae059032a84f::updateprogress(undefined, activityinstance, activityinstance function_97a488fcd7301383());

    if(activityinstance.var_cba7b3dd6fdf3b01) {
      if(!isDefined(agent.var_a3ebe69214aec7f9)) {
        agent.var_a3ebe69214aec7f9 = [];
      }

      foreach(player in activityinstance.playerparticipants) {
        outline_id = outline::outlineenableforplayer(agent, player, "sat_ob_activity_stronghold_boss_outline", "level_script");
        agent.var_a3ebe69214aec7f9[agent.var_a3ebe69214aec7f9.size] = outline_id;
      }
    }
  }

  if(activityinstance.var_3e0be2038aacf981.size == 1) {
    activityinstance notify(#"hash_cf7be18c0995a4a3");
  }

  agent callback::add("on_turned", &function_3472b90fdf8de091);
  agent thread function_c574e62b6240a290(activityinstance);
  agent thread function_513082067d02fdd2(activityinstance);
  agent thread function_4362304d91879a76(activityinstance, requestid, var_fc81d18b15d44e90);
  agent utility::ent_flag_init("activity_mercCamp_spawned");

  if(activityinstance.playerparticipants.size > 0) {
    agent thread function_be9ddaebe68332b5(activityinstance);
  }
}

function function_79579029f85b7e8(requestid, userdata, agent, data) {
  activity_instance = userdata;
  return istrue(activity_instance.var_a4eb471d5db606c0);
}

function function_72941ccbf4efa10d(requestid, userdata, spawnedvehicle) {
  activityinstance = userdata;
  isgroundvehicle = spawnedvehicle vehicle::function_145b99b7f993513b();

  if(!spawnedvehicle vehicle::function_145b99b7f993513b()) {
    return;
  }

  activityinstance.var_e448bc81c2426cf9[activityinstance.var_e448bc81c2426cf9.size] = spawnedvehicle;
  namespace_fc551ddb42d30e0b::function_1b365c78e86f6916(spawnedvehicle);
}

function function_11a3ea3ce807b36e(activityinstance, data) {
  assert(isDefined(activityinstance));
  assert(activity_instance_common::getactivitystate(activityinstance) == "<dev string:xf5>");
  activityinstance.var_9c29bf1eecedd383 = 1;
  activityinstance function_5ea8aab3b8d1f863();
  objectivemarkerscriptable = activityinstance.var_e7b6adbe385c7c18.scriptable;
  activityinstance.var_d916a0349fb35326[objectivemarkerscriptable.index] = undefined;

  if(isint(objectivemarkerscriptable.index)) {
    function_cdc669dbc8ea2101(activityinstance.var_d916a0349fb35326);
  }

  objectivemarkerscriptable freescriptable();

  if(activityinstance.var_e982068b2d06c6f5.size > 0) {
    foreach(drone in activityinstance.var_e982068b2d06c6f5) {
      data = spawnStruct();
      data.inflictor = undefined;
      drone namespace_b5d6686c7416637::function_ed8981f34799cf8e(data);
    }
  }

  activityinstance thread namespace_20068dc888f24d36::function_894ac80e038636c5("wcacheckpointsuccess", undefined, undefined, undefined, undefined, &function_ce0c2d3b7fcd489b);

  if(activityinstance.var_f4f91556935fc7b8 == 0) {
    activityinstance.var_472e700fbdb23d61 = #"hash_1639b37bf8a7b6a3";
  }

  activity_instance_common::endactivity(activityinstance, 1);
}

function function_ce0c2d3b7fcd489b(var_73f4f05f29c6770a) {
  if(var_73f4f05f29c6770a == "wcacheckpointsuccess_kagan" || var_73f4f05f29c6770a == "wcacheckpointsuccess_razor") {
    return ["wcacheckpointclapback2", "wcacheckpointlastword"];
  }
}

function function_b9768738c38915a5(requestid, userdata, agent, data) {
  var_4d7d4fdebb3384d2 = getclosestpointonnavmesh(userdata.var_c4ba58fd936d79f1.origin);
  agent setgoalpos(var_4d7d4fdebb3384d2, 512);
  agent utility::ent_flag_wait("stealth_enabled");
  agent thread function_928db17e31e77aa8(userdata);
}

function function_760d5a2035e88df3() {
  foreach(agent in self.var_3e0be2038aacf981) {
    if(!isDefined(agent.var_3761ee502c4a6baa)) {
      agent.var_3761ee502c4a6baa = 3;
    }

    switch (self.difficulty_region) {
      case #"hash_7bb2cd766703d463":
        assert(self.var_91c91f4a631c481d.var_ba7519deea0482bf > 0);
        agent.var_3761ee502c4a6baa /= self.var_91c91f4a631c481d.var_ba7519deea0482bf;
        break;
      case #"hash_5343b465e56ec9a4":
      case #"hash_af83e47edfa8900a":
        assert(self.var_91c91f4a631c481d.var_ba751adeea0484f2 > 0);
        agent.var_3761ee502c4a6baa /= self.var_91c91f4a631c481d.var_ba751adeea0484f2;
        break;
      default:
        break;
    }
  }

  function_a8c7910253bb1f28(self.var_2103d32051a84e1c);
  self.var_5959c36e9f0c82d3 = 0;
}

function function_6a4eb08b56eb09f0(requestid, userdata) {
  activityinstance = userdata;
  activityinstance endon(#"activity_ended");
  requestdata = function_9b649316adcccbaa(requestid);

  if(requestdata.var_6c68f9123a6c858d > 0) {
    return;
  }

  var_67702249fa20e0a4 = 0;
  var_aca6030322ffd795 = 0;

  if(isarray(requestdata.ai)) {
    foreach(ai in requestdata.ai) {
      if(isDefined(ai) && isDefined(ai.subclass)) {
        switch (ai.subclass) {
          case #"hash_c9beeb2ff7f370db":
            var_aca6030322ffd795++;
            break;
          case #"hash_5a24fffee0d81302":
            var_67702249fa20e0a4++;
            break;
          default:
            break;
        }
      }
    }
  }

  var_9cf8c1e6c568eb81 = "s_merc_camp_type_default";

  if(var_aca6030322ffd795 != 0 && var_67702249fa20e0a4 < var_aca6030322ffd795) {
    var_9cf8c1e6c568eb81 = "s_merc_camp_type_tactician";
  } else if(var_67702249fa20e0a4 != 0 && var_67702249fa20e0a4 >= var_aca6030322ffd795) {
    var_9cf8c1e6c568eb81 = "s_merc_camp_type_sniper";
  }

  activityinstance.var_b924e4853c511278 = var_9cf8c1e6c568eb81;
  activityinstance thread function_375238675b3fb284();
  activityinstance.var_772ce0ec7032e594 = activityinstance.var_3e0be2038aacf981.size;
}

function private function_3bb3093426c9fec3(agent, extrainfo) {
  if(!getdvarint(@ "hash_24c8d84d4de7244e", 1)) {
    return;
  }

  var_83867b83cbba65a8 = extrainfo ? "[" + extrainfo + "] " : "";
  var_8f7bc7a09a132053 = "subClass = " + (agent.subclass ?? "invalid");
  var_77ef80e4f21d4996 = "model = " + (agent.model ?? "invalid");
  var_499f41bd3481294c = "goalAreaTarget = " + (agent.var_d229a71fb9fbe4d1 ?? "invalid");
  originstr = "pos = " + agent.origin[0] + " " + agent.origin[1] + " " + agent.origin[2];
  var_de7e867524d59650 = "[CHI-244572] No j_spine4 " + var_83867b83cbba65a8 + var_8f7bc7a09a132053 + ", " + var_77ef80e4f21d4996 + ", " + var_499f41bd3481294c + ", " + originstr;
  logstring(var_de7e867524d59650);
  script::demoforcesre(var_de7e867524d59650);
}

function function_375238675b3fb284() {
  self notify("3d9569632f8806b5");
  self endon("3d9569632f8806b5");
  activityinstance = self;
  activityinstance endon(#"instance_destroyed");
  activityinstance endon(#"activity_ended");
  level endon("ai_encounter_despawning_" + activityinstance.var_2595e35f3b867fb4);

  while(true) {
    wait 1;
    var_abdfd5f9653650d8 = activityinstance function_97a488fcd7301383() - activityinstance function_2a128245c3386a7e();

    if(var_abdfd5f9653650d8 <= 0) {
      break;
    }
  }

  waitframe();
  function_11a3ea3ce807b36e(activityinstance, undefined);
}

function function_73692ff2738f8402(activityinstance) {
  self endon(#"death");
  activityinstance endon(#"activity_ended");

  while(true) {
    if(self.scripted_mode) {
      wait 1;
      continue;
    }

    self notify(#"startCombatRush");
    wait randomfloatrange(5, 15);

    if(!isDefined(self.enemy)) {
      continue;
    }

    self aieventlistenerevent("combat", self.enemy, self.enemy.origin);
    self getenemyinfo(self.enemy);
    self forcethreatupdate();
    enemytome = self.origin - self.enemy.origin;

    if(length(enemytome) < 256) {
      continue;
    }

    self.goalradius = 128;
    goalradius = randomfloatrange(384, 768);
    var_7094b15a00ea54dc = randomfloatrange(-90, 90);
    testpos = goalradius * vectorNormalize(rotatevector(enemytome, (0, var_7094b15a00ea54dc, 0)));
    goalpos = self getclosestreachablepointonnavmesh(testpos);
    goalnode = self findbestcovernode(undefined, 1, goalpos, 0);
    goal = undefined;

    if(isDefined(goalnode)) {
      self setgoalnode(goalnode);
      self usecovernodeifpossible(goalnode);
      goal = goalnode.origin;
    } else {
      self setgoalpos(goalpos);
      goal = goalpos;
    }

    self.var_92ab46924acfe3aa = 1;
    waitframe();
    thread function_4091aff0173de400(self, goal);
    utility::waittill_any_timeout(10, "goal");
    self.var_92ab46924acfe3aa = 0;
  }
}

function function_4091aff0173de400(activityinstance, goal) {
  self endon(#"death");
  level endon(#"game_ended");
  activityinstance endon(#"activity_ended");

  while(self.var_92ab46924acfe3aa) {
    thread utility::draw_ent_axis((1, 0, 0), 10, 30);
    thread utility::draw_circle(goal, 32, (1, 0, 0), 1, 0, 10);
    thread utility::draw_line_for_time(self.origin, goal, 1, 0, 0, 0.1);

    wait 0.1;
  }
}

function function_be9ddaebe68332b5(activityinstance) {
  self endon(#"death");
  activityinstance endon(#"activity_ended");

  while(self.scripted_mode) {
    wait 0.2;
  }

  player = undefined;
  goal = activityinstance.var_c4ba58fd936d79f1;
  dist = distance2d(self.origin, activityinstance.var_c4ba58fd936d79f1.origin);

  if(activityinstance.playerparticipants.size > 0) {
    a_players = sortbydistancecullbyradius(activityinstance.playerparticipants, self.origin, dist * 1.25);

    if(a_players.size > 0) {
      player = utility::array_random(a_players);
      goal = player;
    }
  }

  self notify(#"startCombatRush");
  ai_behavior::function_4a3c03bb49dd5d76(goal.origin, 512, 0);

  if(isDefined(player)) {
    self aieventlistenerevent("combat", player, player.origin);
    self getenemyinfo(player);
    self forcethreatupdate();
  }
}

function function_c574e62b6240a290(activityinstance) {
  self endon(#"death");
  activityinstance endon(#"activity_ended");

  if(!self.var_d229a71fb9fbe4d1) {
    thread ai_spawn_director::function_83b64ff1bf82fa89();
  }

  if(isDefined(self.var_3761ee502c4a6baa)) {
    switch (activityinstance.difficulty_region) {
      case #"hash_7bb2cd766703d463":
        assert(activityinstance.var_91c91f4a631c481d.var_ba7519deea0482bf > 0);
        self.var_3761ee502c4a6baa *= activityinstance.var_91c91f4a631c481d.var_ba7519deea0482bf;
        break;
      case #"hash_5343b465e56ec9a4":
      case #"hash_af83e47edfa8900a":
        assert(activityinstance.var_91c91f4a631c481d.var_ba751adeea0484f2 > 0);
        self.var_3761ee502c4a6baa *= activityinstance.var_91c91f4a631c481d.var_ba751adeea0484f2;
        break;
      default:
        break;
    }
  }

  while(true) {
    if(isDefined(self.enemy) && arraycontains(level.players, self.enemy)) {
      if(activityinstance.var_5959c36e9f0c82d3) {
        activityinstance function_760d5a2035e88df3();
      }
    }

    if(activityinstance.var_5959c36e9f0c82d3 && !isDefined(self.enemy) && isDefined(self.threatsightstate) && (self.threatsightstate == "combat" || self.threatsightstate == "spotted")) {
      activityinstance notify(#"hash_cd5a5bae4b5cafe7");
    }

    wait 1;
  }
}

function function_3fc17331e8ddf308() {
  level endon(#"game_ended");
  self endon(#"activity_ended");

  while(true) {
    foreach(agent in self.var_3e0be2038aacf981) {
      if(isDefined(agent.threatsightstate) && agent.threatsightstate == "combat_hunt") {
        self notify(#"hash_d1939fd5b33a16e3");
      }
    }

    wait 0.1;
  }
}

function function_2259ce1199b27e15() {
  level endon(#"game_ended");
  self endon(#"activity_ended");
  centerpos = getclosestpointonnavmesh(self.var_c4ba58fd936d79f1.origin);
  var_534215846b0f1d6d = findpathcustom(centerpos, self.var_fb02babc2a96f94a);
  self.var_b6585d7c58cb4649 = function_7f614e981de283a1(var_534215846b0f1d6d);

  while(true) {
    self waittill(#"hash_cd5a5bae4b5cafe7");
    self.var_afcb48f946e7e142 = [];
    self.var_afcb48f946e7e142 = sortbydistance(self.var_3e0be2038aacf981, self.var_b6585d7c58cb4649);

    for(i = 0; i < self.var_91c91f4a631c481d.var_3051e4e4779c0d9d; i++) {
      defender = self.var_afcb48f946e7e142[i];
      var_b56a34654c431062 = distance(defender.origin, self.var_b6585d7c58cb4649);

      if(defender.subclass != "ob_sniper" && defender.subclass != "ob_rocketeer" && var_b56a34654c431062 < 2 * self.var_91c91f4a631c481d.var_3338671d0210676b) {
        defender setgoalpos(self.var_b6585d7c58cb4649, self.var_91c91f4a631c481d.var_3338671d0210676b);
        defender.keepclaimednodeifvalid = 1;
        self.var_afcb48f946e7e142[self.var_afcb48f946e7e142.size] = defender;
      }
    }

    self waittill(#"hash_d1939fd5b33a16e3");

    foreach(agent in self.var_afcb48f946e7e142) {
      agent setgoalpos(self.var_c4ba58fd936d79f1.origin, 1024);
      defender.keepclaimednodeifvalid = 0;
    }

    wait 1;
  }
}

function function_7f614e981de283a1(var_8dfa4957f801303c) {
  lastpoint = undefined;

  foreach(point in var_8dfa4957f801303c) {
    dist = distance(point, self.var_c4ba58fd936d79f1.origin);

    if(dist < self.var_91c91f4a631c481d.var_8936126a3d1475aa) {
      if(!isDefined(lastpoint) || dist > distance(self.var_c4ba58fd936d79f1.origin, lastpoint)) {
        lastpoint = point;
      }
    }
  }

  return lastpoint;
}

function function_928db17e31e77aa8(activityinstance) {
  self endon(#"death");
  activityinstance endon(#"activity_ended");
  wait 1;
  self setstealthstate("combat");
  self notify(#"startCombatRush");
}

function function_f61e2813de0f81c7(var_ebf498d444523fd8) {
  self endon(#"activity_ended");
  struct = self.var_c4ba58fd936d79f1 namespace_be3150865da9d2f1::function_e72d791d8bdbe5ec("s_merc_camp_guard", "targetname");

  if(!isDefined(struct)) {
    struct = self.var_c4ba58fd936d79f1;
  }

  var_54862d4d96784cfd = 256;

  if(isDefined(struct.radius)) {
    var_54862d4d96784cfd = struct.radius;
  }

  var_8ce7664583d7129a = var_54862d4d96784cfd * var_54862d4d96784cfd;
  self waittill(#"hash_bb9dcf4235959acb", player);
  self.var_430822dd1eb17760 = 1;

  while(true) {
    var_9b7c145a00556747 = function_9b649316adcccbaa(var_ebf498d444523fd8);
    var_18d0924d9095aaa9 = var_9b7c145a00556747.ai;

    if(!isDefined(var_18d0924d9095aaa9) || var_18d0924d9095aaa9.size == 0) {
      return;
    }

    var_c4a134f80d7d3fde = sortbydistance(var_18d0924d9095aaa9, struct.origin);

    foreach(var_d937a8ac809622d5 in var_c4a134f80d7d3fde) {
      waitframe();

      if(!isalive(var_d937a8ac809622d5) || var_d937a8ac809622d5.var_d229a71fb9fbe4d1) {
        continue;
      }

      self.var_cd38a428a87732ce = var_d937a8ac809622d5;
      break;
    }

    if(isDefined(self.var_cd38a428a87732ce)) {
      self.var_cd38a428a87732ce ai_behavior::function_4a3c03bb49dd5d76(struct.origin, var_54862d4d96784cfd, 0);
      self.var_cd38a428a87732ce waittill(#"death");
    }

    wait randomfloatrange(4, 6);
  }
}

function function_e14717219f21c9b8() {
  self endon(#"activity_ended");
  var_ec53abb317948a11 = undefined;

  while(true) {
    self waittill(#"hash_bb9dcf4235959acb", player);
    self.lastattackedtime = gettime();

    if(isDefined(player)) {
      if(player == var_ec53abb317948a11) {
        wait 1;
        continue;
      }

      self.var_3e0be2038aacf981 = utility::array_removedead_or_dying(self.var_3e0be2038aacf981);

      foreach(soldier in self.var_3e0be2038aacf981) {
        if(isDefined(soldier) && !isDefined(soldier.enemy)) {
          soldier notify(#"startCombatRush");
          soldier aieventlistenerevent("combat", player, player.origin);
          soldier getenemyinfo(player);
          soldier forcethreatupdate();
          waitframe();
        }
      }

      var_ec53abb317948a11 = player;
    }

    wait 1;
  }
}

function function_ddeaecc4702f0476() {
  self endon(#"activity_ended");
  assert(self.var_df134123e8afb166.size > 0, "<dev string:x99>" + "<dev string:xfc>");

  while(self.var_3e0be2038aacf981.size == 0) {
    waitframe();
  }

  self.var_89beb560ea6582d0 = 25;
  var_9a80fef3bda93382 = self.var_df134123e8afb166[0];
  drone = namespace_b5d6686c7416637::function_f8dc64379e93d335(var_9a80fef3bda93382, undefined);
  namespace_10644456bd81b45c::function_48d484295fa706f6(drone);

  if(isDefined(drone)) {
    activity_participation::function_d041ee0ec570299d(drone);
    drone setneargoalnotifydist(256);
    drone.var_24954f14e27b448d = 1;
    drone.ignorelist = drone;
    drone thread namespace_28acf6540b1bc740::function_5960ece031d4d1de(var_9a80fef3bda93382, undefined, 40, 1);
    drone thread function_513082067d02fdd2(self);
    self.var_e982068b2d06c6f5[self.var_e982068b2d06c6f5.size] = drone;
  }
}

function function_922567a1ce765c40(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;

  foreach(player in player_list) {
    function_4279fe11828ff026(player, 1);
  }
}

function function_d3ad44a1c30e2e6(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;

  foreach(player in player_list) {
    function_4279fe11828ff026(player, 0);
  }
}

function function_4279fe11828ff026(player, playerinzone) {
  if(!self.var_82990baca12b59e8 || activity_instance_common::getactivitystate(self) != "Active") {
    namespace_6280c51a6036a58a::function_5224f34d2833fe25(player, self, "<dev string:x10e>");

    return;
  }

  var_ba0dbe3ec176cc51 = self.var_aef199e9dadf99c2;

  if(playerinzone) {
    namespace_6280c51a6036a58a::function_5224f34d2833fe25(player, self, "<dev string:x138>");

    if(!isDefined(self.var_56ae48f9eceb8b3a)) {
      self.var_56ae48f9eceb8b3a = [];
    }

    if(!arraycontains(self.var_56ae48f9eceb8b3a, player)) {
      if(isarray(var_ba0dbe3ec176cc51) && var_ba0dbe3ec176cc51.size == 1 && isDefined(player.guid) && var_ba0dbe3ec176cc51[player.guid]) {
        namespace_20068dc888f24d36::function_894ac80e038636c5("wcacheckpointbrief", [player]);
        self.var_56ae48f9eceb8b3a[self.var_56ae48f9eceb8b3a.size] = player;
      } else {
        namespace_6280c51a6036a58a::function_5224f34d2833fe25(player, self, "<dev string:x154>");
      }
    } else {
      namespace_6280c51a6036a58a::function_5224f34d2833fe25(player, self, "<dev string:x193>");
    }
  }
}

function function_3cd24dfb55e16ad() {
  self endon(#"instance_destroyed");
  alarm_lights = [];

  foreach(cover in self.var_366bb5477d1e8e05) {
    foreach(scriptable in cover.scriptables) {
      if(scriptable getscriptablehaspart(#"vfx")) {
        alarm_lights[alarm_lights.size] = scriptable;
      }
    }
  }

  if(self.var_e3f000165b94d051) {
    var_5624da5e9a14afa4 = self.var_e3f000165b94d051.script_noteworthy ?? "sat_ob_activity_camp_alarm";
    var_dbd8bcbee8d0feea = self.var_e3f000165b94d051.origin;
  } else {
    var_c33ffa1351d6e13d = spatial_zone_container::function_f7fc3e6c249a8256(self, "Awareness_Zone")[0].origin;
    var_dbd8bcbee8d0feea = (var_c33ffa1351d6e13d[0], var_c33ffa1351d6e13d[1], var_c33ffa1351d6e13d[2] + 200);
    var_5624da5e9a14afa4 = "sat_ob_activity_stronghold_alarm";
  }

  var_4a7e50a07112c158 = max(level.framedurationseconds, lookupsoundlength(var_5624da5e9a14afa4) / 1000);

  while(true) {
    wait var_4a7e50a07112c158;

    if(activity_instance_common::getactivitystate(self) == "Ended") {
      foreach(light in alarm_lights) {
        light setscriptablepartstate(#"vfx", "off");
      }

      return;
    }

    var_8ca5d2ffa80b5695 = 0;

    if(self.var_772ce0ec7032e594 == 0 && self.var_f4f91556935fc7b8 == 0) {
      continue;
    }

    foreach(soldier in arraycombine(self.var_3e0be2038aacf981, self.var_b748d7198b3af123)) {
      if(soldier.stealth_bsmstate != 0 && soldier.stealth_bsmstate != 4) {
        var_8ca5d2ffa80b5695 = 1;
        break;
      }
    }

    if(var_8ca5d2ffa80b5695) {
      playsoundatpos(var_dbd8bcbee8d0feea, var_5624da5e9a14afa4);

      foreach(light in alarm_lights) {
        light setscriptablepartstate(#"vfx", "on");
      }

      continue;
    }

    foreach(light in alarm_lights) {
      light setscriptablepartstate(#"vfx", "off");
    }
  }
}

function function_fbcc49e8d50eb781(players) {
  if(!(isDefined(self) && isDefined(players)) || !isarray(players) || players.size == 0) {
    namespace_6280c51a6036a58a::function_718254d8560b5513(self, "<dev string:x1ce>");

    return;
  }

  self endon(#"activity_ended");

  while(!isDefined(self.var_b924e4853c511278)) {
    waitframe();
  }

  var_b5d893a66963d916 = 0;

  foreach(player in players) {
    if(namespace_e81a4357e5094976::function_ccd6521401b8950c(player, 16152) || namespace_e81a4357e5094976::function_ccd6521401b8950c(player, 17078) || getdvarint(@ "hash_7b8b09c504a0c9a0", 0)) {
      params = spawnStruct();
      params.player = player;
      callback::callback("approached_merc_camp", params);
      var_b5d893a66963d916 = 1;
    }
  }

  if(!var_b5d893a66963d916) {
    namespace_6280c51a6036a58a::function_b43e56660c5cfc1f(player);
    namespace_6280c51a6036a58a::function_5224f34d2833fe25(player, self, "<dev string:x200>" + self.var_b924e4853c511278 + "<dev string:x21e>");

    switch (self.var_b924e4853c511278) {
      case #"hash_64ef5ee25b022921":
        namespace_3192fb6d0258167::function_cb4750c84882dd07("merc_camp_vo_approach_generic", players);
        break;
      case #"hash_f70b08ee00093db7":
        namespace_3192fb6d0258167::function_cb4750c84882dd07("merc_camp_vo_approach_sniper", players);
        break;
      case #"hash_25a0e6b2bfb7482c":
        namespace_3192fb6d0258167::function_cb4750c84882dd07("merc_camp_vo_approach_tactician", players);
        break;
      default:
        break;
    }

    return;
  }

  namespace_6280c51a6036a58a::function_5224f34d2833fe25(player, self, "<dev string:x220>");
}

function function_5ea8aab3b8d1f863() {
  players = spatial_zone_container::function_84f653d797112085(self, "Awareness_Zone");
  var_296b3965dee9889 = [];

  foreach(player in players) {
    if(!isDefined(player) || arraycontains(var_296b3965dee9889, player)) {
      continue;
    }

    if(namespace_e81a4357e5094976::function_ccd6521401b8950c(player, 17078) || getdvarint(@ "hash_7b8b09c504a0c9a0", 0)) {
      params = spawnStruct();
      params.player = player;
      callback::callback("merc_camp_success", params);
      squadmembers = player squad_utility::getsquadmembers();

      foreach(squadmember in squadmembers) {
        var_296b3965dee9889[var_296b3965dee9889.size] = squadmember;
      }
    }
  }

  foreach(player in players) {
    if(!isDefined(player) || arraycontains(var_296b3965dee9889, player)) {
      continue;
    }

    namespace_3192fb6d0258167::function_cb4750c84882dd07("merc_camp_vo_camp_cleared", [player]);
  }
}

function function_69bf5a85b9232db4(var_680ad2e1b729da45) {
  if(!isDefined(var_680ad2e1b729da45)) {
    return;
  }

  namespace_6280c51a6036a58a::function_5224f34d2833fe25(var_680ad2e1b729da45, self, "<dev string:x252>");

  if(namespace_e81a4357e5094976::function_ccd6521401b8950c(var_680ad2e1b729da45, 17078) || getdvarint(@ "hash_7b8b09c504a0c9a0", 0)) {
    namespace_6280c51a6036a58a::function_5224f34d2833fe25(var_680ad2e1b729da45, self, "<dev string:x270>");

    params = spawnStruct();
    params.player = var_680ad2e1b729da45;
    callback::callback("merc_camp_looted", params);
    return;
  }

  squad = var_680ad2e1b729da45 squad_utility::getsquadmembers(var_680ad2e1b729da45.team, 1);
  var_beb03108fb5917e6 = namespace_e81a4357e5094976::function_203aabe755cf54aa(var_680ad2e1b729da45, 1);
  wait 1;

  namespace_6280c51a6036a58a::function_b43e56660c5cfc1f(var_680ad2e1b729da45);
  namespace_6280c51a6036a58a::function_5224f34d2833fe25(var_680ad2e1b729da45, self, "<dev string:x2a6>");

  thread namespace_e81a4357e5094976::function_6caa1743696a5163(var_beb03108fb5917e6, "activity_merc_camp_key_looted", squad);
}

function private function_421792107922fbb2() {
  self endon(#"death_or_disconnect");
  wait 120;
  player = self;

  if(namespace_e81a4357e5094976::function_ccd6521401b8950c(player, 17078)) {
    player utility::ent_flag_clear("quest_s0a3t3_merccamp_fail");
    player utility::ent_flag_clear("quest_s0a3t3_merccamp_success");
    player utility::ent_flag_clear("quest_s0a3t3_merccamp_approach");
  }
}

function function_b64a0e230e39c3bc() {}

function function_4e1bd95e6e484f2f(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
  ob_activity_definition_utils::function_f23bdcfc447427ae(player_list, function_2a128245c3386a7e(), function_97a488fcd7301383());

  foreach(player in player_list) {
    if(isPlayer(player)) {
      if(var_99e714060e093089 == "PlayerJoinedProximity") {
        self notify(#"player_proximity", player);
        continue;
      }

      if(var_99e714060e093089 == "PlayerJoinedDamage") {
        self notify(#"hash_bb9dcf4235959acb", player);
      }
    }
  }
}

function function_3adfdc0bdc4bbdaf(var_8fb6571535ac1544) {
  if(activity_instance_common::getactivitystate(self) == "Ended") {
    return;
  }

  namespace_20068dc888f24d36::function_894ac80e038636c5("wcacheckpointfail", var_8fb6571535ac1544.playerlist);
}

function private function_2a128245c3386a7e() {
  return self.var_f6acc3926b3da25e + self.var_7972a140ba94ec1e;
}

function private function_97a488fcd7301383() {
  return self.var_772ce0ec7032e594 + self.var_f4f91556935fc7b8;
}

function function_40980edc87776a8b(relevantinfostruct) {
  var_386bb960de9c1578 = activity_instance_common::function_a45920af4495e9f(self);

  if(var_386bb960de9c1578.var_5382c8093f54dd2c) {
    level.activities.var_5e5978193a41862b.var_12e11e6f433f0a2a++;
    var_386bb960de9c1578.var_71b6ce0e281f4b60.var_c9876a8e7895a3a = self;
  }
}

function function_ab91f17beffa3e53(relevantinfostruct) {
  var_386bb960de9c1578 = activity_instance_common::function_a45920af4495e9f(self);

  if(var_386bb960de9c1578.var_5382c8093f54dd2c) {
    level.activities.var_5e5978193a41862b.var_12e11e6f433f0a2a--;
  }
}

function function_3b877b6b99163358(var_c9876a8e7895a3a) {
  var_c9876a8e7895a3a endon(#"activity_ended");
  var_c9876a8e7895a3a endon(#"instance_destroyed");

  while(true) {
    var_c9876a8e7895a3a waittill(#"hash_cd359b944e88899d");

    if(activity_instance_common::getactivitystate(var_c9876a8e7895a3a) == "Active") {
      break;
    }
  }

  activity_instance_common::endactivity(var_c9876a8e7895a3a, 0);
}

function function_8cfd23439e11af5(var_c9876a8e7895a3a, participants) {
  var_c9876a8e7895a3a endon(#"activity_ended");
  var_c9876a8e7895a3a endon(#"instance_destroyed");
  wait 1;

  if(!var_c9876a8e7895a3a.var_c331eec35ae09a48 || var_c9876a8e7895a3a.var_a4350e73a4097c74) {
    return;
  }

  var_6943e6823d614bb7 = [];

  foreach(player in participants) {
    var_c774c1b8025617e1 = 1;

    foreach(var_c31894e7ad5a341e in var_6943e6823d614bb7) {
      if(squad_utility::function_6a77a8d0f8eb25b5(player, var_c31894e7ad5a341e)) {
        var_c774c1b8025617e1 = 0;
        break;
      }
    }

    if(var_c774c1b8025617e1) {
      var_6943e6823d614bb7[var_6943e6823d614bb7.size] = player;
    }
  }

  var_18dc8313f595bdc5 = var_c9876a8e7895a3a.var_c331eec35ae09a48.origin;
  var_4a311ea0bfd1e48b = var_c9876a8e7895a3a.var_c331eec35ae09a48.index;

  foreach(var_c31894e7ad5a341e in var_6943e6823d614bb7) {
    var_c31894e7ad5a341e calloutmarkerping::function_920a63c06abdefe8(var_4a311ea0bfd1e48b);
  }
}

function function_6092d36d6b04c071() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_4fe2d491bc9efbff = namespace_f072bc6489450c19::function_ed1dae3a9cce08d2(self.varianttag);

  if(var_4fe2d491bc9efbff) {
    foreach(var_af6e1e5aef347723 in var_4fe2d491bc9efbff) {
      additionalspawndata = undefined;
      chance = 100;

      switch (var_af6e1e5aef347723.type) {
        case #"hash_df1adaaaad94657b":
          chance = self.var_91c91f4a631c481d.var_b2c632657802ce1c;
          break;
        case #"hash_92be5f48e2fa5497":
          chance = self.var_91c91f4a631c481d.var_99f9fd33a8fced2e;
          break;
        case #"hash_e0b78d9eb13b0bac":
          chance = self.var_92ac5b0ebd14fc08 && self.var_92ac5b0ebd14fc08 > 0 ? self.var_92ac5b0ebd14fc08 : self.var_91c91f4a631c481d.var_8e1bef679bfdf073;
          break;
        default:
          break;
      }

      if(var_af6e1e5aef347723.type == "REV_OB_SUPPLY_DROP") {
        if(!isDefined(level.activities.var_5e5978193a41862b)) {
          level.activities.var_5e5978193a41862b = {
            #var_12e11e6f433f0a2a: 0
          };
        }

        if(level.activities.var_5e5978193a41862b.var_12e11e6f433f0a2a >= self.var_91c91f4a631c481d.var_b256198953b66c88) {
          logstring("Merc camp skip spawn linked supply drop, maximum merc camp allowed supply drop reached " + self.var_91c91f4a631c481d.var_b256198953b66c88);
          continue;
        }

        additionalspawndata = {
          #var_71b6ce0e281f4b60: self, #var_d9274cd4b9b9a361: 1, #var_5382c8093f54dd2c: 1
        };
      }

      level thread namespace_f072bc6489450c19::function_8c2371421d37415a(var_af6e1e5aef347723, chance, additionalspawndata);
      throttle::throttle_wait_in_queue(level.var_35c0880def11b2c0, self);
    }
  }
}

function private function_7c3640f139309ce7() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self waittill(#"hash_bb9dcf4235959acb");

  while(true) {
    wait 1;

    if(self.playerparticipants.size == 0) {
      continue;
    }

    foreach(agent in self.var_3e0be2038aacf981) {
      if(!isalive(agent) || self.var_2595e35f3b867fb4 != agent.directorrequestid) {
        continue;
      }

      if(function_fbce29cb62d44d3b(agent)) {
        agent kill();
      }
    }

    foreach(agent in self.var_b748d7198b3af123) {
      if(!isalive(agent) || self.var_2595e35f3b867fb4 != agent.directorrequestid) {
        continue;
      }

      if(function_fbce29cb62d44d3b(agent)) {
        agent kill();
      }
    }
  }
}

function private function_fbce29cb62d44d3b(agent) {
  agent endon(#"death");
  start_origin = self.var_c4ba58fd936d79f1.origin;

  if(modelhastag(agent.model, "j_spine4")) {
    start_origin = agent gettagorigin("j_spine4");
  } else {
    function_3bb3093426c9fec3(agent, "below ground");
  }

  if(self.var_c4ba58fd936d79f1.origin[2] - start_origin[2] > 1000) {
    return 1;
  }

  throttle::throttle_wait_in_queue(level.merc_camp_blocker_agent_throttle, agent);
  wait randomfloatrange(0.1, 0.2);
  trace_result = trace::ray_trace(start_origin, start_origin + (0, 0, -1000), [agent], trace::create_solid_ai_contents(1));

  if(!isDefined(trace_result) || trace_result["hittype"] == "hittype_none") {
    return 1;
  }

  return 0;
}