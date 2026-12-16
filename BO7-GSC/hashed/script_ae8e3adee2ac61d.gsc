/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_ae8e3adee2ac61d.gsc
*********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using script_3ab6e780a7cbd499;
#using script_60cd1c57e94be8d7;
#using scripts\mp\ob\ob_interactions_util.gsc;
#using script_78c71390bb3043df;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;

#namespace namespace_ca9316d735e697d;

function private autoexec __init__system__() {
  system::register(#"hash_53f2ab60cfe8cd52", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_TARGET_ELIMINATION", &activity_type_init);
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("REV_OB_TARGET_ELIMINATION", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("REV_OB_TARGET_ELIMINATION", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("REV_OB_TARGET_ELIMINATION", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("REV_OB_TARGET_ELIMINATION", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "REV_OB_TARGET_ELIMINATION");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &player_left_activity, "REV_OB_TARGET_ELIMINATION");
  namespace_9085ae059032a84f::function_74af1ab4059e3c06("sat_ob_activitydef_target_elimination", "activity_target_elimination");
  scriptable::scriptable_addusedcallbackbypart("drone_wreckage_interaction", &function_82418bfaf1fb9bd0);
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_c9c3674e6555c9d = activity_instance_common::function_a45920af4495e9f(activity_instance);
  assert(var_c9c3674e6555c9d.participants);
  assert(var_c9c3674e6555c9d.startorigin);
  assert(var_c9c3674e6555c9d.startangles);
  var_c9c3674e6555c9d.participants = function_5713d46873b29625(var_c9c3674e6555c9d.participants);
  var_f989da202eb2d838 = activity_instance namespace_10644456bd81b45c::function_3d53a3c4bd631ec3("script_model", var_c9c3674e6555c9d.startorigin);
  var_f989da202eb2d838.angles = var_c9c3674e6555c9d.startangles;
  var_f989da202eb2d838 setModel(%"veh_sat_mil_air_drone_dart_leader_guild_wreckage");
  var_f989da202eb2d838 setscriptablepartstate(#"sparks", #"on");
  var_f989da202eb2d838 setscriptablepartstate(#"drone_wreckage_interaction", #"scan_ready");
  var_f989da202eb2d838.var_2d91ed1bc1ebacf3 = 1;
  var_f989da202eb2d838.var_3978f9b140028b70 = var_c9c3674e6555c9d.participants;
  var_f989da202eb2d838.activity_instance = activity_instance;
  var_85378483ba2a135e = var_f989da202eb2d838 getlinkedscriptableinstance();

  if(var_85378483ba2a135e.index) {
    foreach(var_c31894e7ad5a341e in var_c9c3674e6555c9d.participants) {
      var_c31894e7ad5a341e calloutmarkerping::function_920a63c06abdefe8(var_85378483ba2a135e.index);
    }
  }

  activity_instance.var_f989da202eb2d838 = var_f989da202eb2d838;
  activity_instance thread function_e3bda3c419f2d5e8();
}

function private function_e3bda3c419f2d5e8() {
  activity_instance = self;
  activity_instance endon(#"hash_8e936085d447aaa");
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"hash_cca35cfdfc8dc9fd");
  var_7092aac7fd4e9949 = 60;
  wait var_7092aac7fd4e9949;

  if(activity_instance.var_f989da202eb2d838) {
    activity_instance.var_f989da202eb2d838 setscriptablepartstate(#"drone_wreckage_interaction", #"off");
    activity_instance.var_f989da202eb2d838 setscriptablepartstate(#"exit", #"final_explode");
    wait 0.75;
  }

  level thread activity_instance_common::function_9aeeabe50fc9cc3e(activity_instance);
}

function private function_b75f055c28a79513() {
  activity_instance = self;

  if(activity_instance.var_f989da202eb2d838) {
    activity_instance namespace_10644456bd81b45c::function_360d7e0860217cf4(activity_instance.var_f989da202eb2d838);
    activity_instance.var_f989da202eb2d838 delete();
  }
}

function private function_82418bfaf1fb9bd0(scriptable, part, state, player, bautouse, usestring) {
  var_f989da202eb2d838 = scriptable.entity;

  if(!var_f989da202eb2d838.var_2d91ed1bc1ebacf3 || !arraycontains(var_f989da202eb2d838.var_3978f9b140028b70, player)) {
    return;
  }

  var_9d5ed185ab6bf99a = isPlayer(player) && isalive(player) && !player.inlaststand && !player isreloading() && (!player isgestureplaying() || player isswimming());

  if(var_9d5ed185ab6bf99a) {
    scriptable thread function_78b512ef6c612117(player);
  }
}

function private function_78b512ef6c612117(player) {
  scriptable = self;
  var_f989da202eb2d838 = scriptable.entity;

  if(!player || !var_f989da202eb2d838) {
    return;
  }

  player endon(#"disconnect");
  scriptable disablescriptableplayeruse(player);
  var_fab006cdb4f6e516 = namespace_31d08dfe4cd950ba::function_c7b5806740384a61("earpiece_press_sat_ob", player, 3, undefined, 1, 1, 1, -1, "ClinkInteractions");

  if(var_fab006cdb4f6e516) {
    if(var_f989da202eb2d838.activity_instance) {
      var_f989da202eb2d838.activity_instance notify(#"hash_cca35cfdfc8dc9fd");
      var_f989da202eb2d838.activity_instance thread function_e98c6dfc711ebbe5();

      if(false) {
        var_f989da202eb2d838.activity_instance.var_393473c675124323 = player.origin + vectornormalize2(anglesToForward(player.angles)) * 3000;
      }

      activity_instance_common::function_46135a69bddfec2c(var_f989da202eb2d838.activity_instance);
    }

    return;
  }

  scriptable enablescriptableplayeruse(player);
}

function private function_e98c6dfc711ebbe5() {
  self notify(#"hash_64589ec5aa9525e4");
  self endon(#"hash_64589ec5aa9525e4");
  activity_instance = self;
  activity_instance.var_f989da202eb2d838 setscriptablepartstate(#"exit", #"final_explode");
  activity_instance.var_f989da202eb2d838 setscriptablepartstate(#"drone_wreckage_interaction", #"off");
  wait 0.75;
  activity_instance function_b75f055c28a79513();
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_c9c3674e6555c9d = activity_instance_common::function_a45920af4495e9f(activity_instance);
  assert(var_c9c3674e6555c9d.participants);
  var_c9c3674e6555c9d.participants = function_5713d46873b29625(var_c9c3674e6555c9d.participants);
  activity_participation::function_fb0ec90aaf6d4c61(activity_instance, var_c9c3674e6555c9d.participants);
  var_9328138adbe9807b = namespace_9085ae059032a84f::function_9129cd8075c85c09(activity_instance);
  var_aa5cc3e92c489efb = hashcat(%"ai_encounter:", var_9328138adbe9807b.aiencounter);
  var_8a79e61032fd5ce5 = activity_instance.var_393473c675124323 ? activity_instance.var_393473c675124323 : activity_instance_common::function_776ee11e7acc64a5(activity_instance);
  var_8f79138ed0c4c219 = 2000;
  activity_instance.var_fe16d208e45470d6 = namespace_76de21d55cf80789::function_eb8506829193f5eb(var_aa5cc3e92c489efb, var_8a79e61032fd5ce5, var_8f79138ed0c4c219, 1, 0, 0, 0);
  activity_instance.enemies = [];
  activity_instance.var_6e8150083c0db71d = 1;
  ai_spawn_director::function_71b3c575c1426546(activity_instance.var_fe16d208e45470d6, &function_6e7a030d284aa46f, activity_instance);
  ai_spawn_director::function_5a08798970350207(activity_instance.var_fe16d208e45470d6, &function_4810229faedaf182, activity_instance);
}

function private function_6e7a030d284aa46f(requestid, userdata, agent, data) {
  activity_instance = userdata;
  agent thread function_d22a6adec8f0ae40(activity_instance);
}

function private function_4810229faedaf182(requestid, userdata) {
  activity_instance = userdata;
  var_41f9287c4987add7 = function_9b649316adcccbaa(requestid);
  activity_instance.var_ce5b81a0c4d220ff = var_41f9287c4987add7.var_f05db2e05804484d;
  activity_instance namespace_4a69edc3725e741::function_f23bdcfc447427ae(activity_instance.playerparticipants, 0, activity_instance.enemies.size);
  activity_instance thread function_fa69d63fce243858();
}

function private function_d22a6adec8f0ae40(activity_instance) {
  agent = self;
  activity_instance.enemies[activity_instance.enemies.size] = agent;
  var_8b6baf95b2b93c72 = activity_instance namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_target_elimination", 0, 0);
  objective_removeallfrommask(var_8b6baf95b2b93c72);
  namespace_d7fa4530141146a5::function_7c5730b9151d91(activity_instance.playerparticipants, var_8b6baf95b2b93c72);
  objidpoolmanager::update_objective_onentity(var_8b6baf95b2b93c72, agent);
  objidpoolmanager::function_b525bee82d7796da(var_8b6baf95b2b93c72, &"sat_ob_activities/objective_target_elimination");
  agent callback::add(#"on_ai_killed", &function_91dc24a507e2b7df, {
    #var_8b6baf95b2b93c72: var_8b6baf95b2b93c72, #activity_instance: activity_instance
  });
}

function private function_91dc24a507e2b7df(params, var_c1fa5c1e922e62d6) {
  agent = self;
  activity_instance = var_c1fa5c1e922e62d6.activity_instance;

  if(agent.var_b6fba264632f0984 == "despawn") {
    activity_instance.var_6e8150083c0db71d = 0;
  }

  activity_instance thread namespace_d7fa4530141146a5::function_501e44ea1cb9219d(var_c1fa5c1e922e62d6.var_8b6baf95b2b93c72);

  if(activity_instance.enemies.size == 1 && activity_instance.enemies[0] == agent && activity_instance.var_6e8150083c0db71d) {
    agent function_398a4aa1ed16f280(activity_instance);
  }

  activity_instance.enemies = arrayremove(activity_instance.enemies, agent);
}

function private function_398a4aa1ed16f280(activity_instance) {
  agent = self;
  var_a376fd5283f69590 = 0;

  switch (activity_instance.difficulty_region) {
    case #"hash_7bb2cd766703d463":
      var_a376fd5283f69590 = 1;
      break;
    case #"hash_af83e47edfa8900a":
      var_a376fd5283f69590 = 2;
      break;
    case #"hash_5343b465e56ec9a4":
      var_a376fd5283f69590 = 3;
      break;
    case #"hash_651f76c0ad6741ec":
    default:
      var_a376fd5283f69590 = 4;
      break;
  }

  var_6f23830aea21d9a1 = hashcat(%"hash_2778497b79ce2a03", var_a376fd5283f69590);
  spawn_options = common_item::function_b5f9898fe07a29f9(agent);
  level common_item::function_38cde6a6acb68ea6(var_6f23830aea21d9a1, 1, spawn_options);
}

function private function_fa69d63fce243858() {
  activity_instance = self;
  level endon(#"game_ended");
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_491ba97740b60ca3 = activity_instance.var_ce5b81a0c4d220ff;

  while(true) {
    if(var_491ba97740b60ca3 != activity_instance.enemies.size) {
      namespace_9085ae059032a84f::updateprogress(activity_instance.var_ce5b81a0c4d220ff - activity_instance.enemies.size, activity_instance, activity_instance.var_ce5b81a0c4d220ff);
      var_491ba97740b60ca3 = activity_instance.enemies.size;
    }

    if(activity_instance.enemies.size == 0 && activity_instance.playerparticipants.size > 0) {
      waitframe();
      activity_instance_common::endactivity(activity_instance, activity_instance.var_6e8150083c0db71d);
    }

    wait 0.5;
  }
}

function activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  activity_instance function_b75f055c28a79513();
}

function function_cb3c402b71a62d43() {
  return (0, 0, 0);
}

function function_470b4f0cecef4cf4(relevantinfostruct) {
  var_983974fc347bb3cb = spawnStruct();
  var_983974fc347bb3cb.origin = (0, 0, 0);
  var_983974fc347bb3cb.angles = (0, 0, 0);
}

function player_joined_activity(var_8fb6571535ac1544) {}

function player_left_activity(var_8fb6571535ac1544) {}