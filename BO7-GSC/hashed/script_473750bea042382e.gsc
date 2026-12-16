/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_473750bea042382e.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_636bd827a012af12;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_e59b46055a798479;

function private autoexec __init__system__() {
  system::register(#"hash_c89d7a1e72be0bb8", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_GEMINI_CABIN_MINIBOSS";
  activity_common::registeractivitytype("OB_GEMINI_CABIN_MINIBOSS", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_CABIN_MINIBOSS", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_CABIN_MINIBOSS", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_CABIN_MINIBOSS", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_GEMINI_CABIN_MINIBOSS");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_7c1030e14a9b1ba9();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance function_b26beb88acfc194a();
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function player_joined_activity(var_8fb6571535ac1544) {
  activity_instance = self;
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;

  foreach(player in player_list) {
    activity_instance thread function_172e68db09d4afa0(player);
  }
}

function function_7c1030e14a9b1ba9() {
  activity_instance = self;
}

function function_b26beb88acfc194a() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
}

function function_172e68db09d4afa0(player) {
  activity_instance = self;

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    player ob_story_mission_utils::function_4657f38861c52871("sat_ar_condor_mp");
    player ob_story_mission_utils::function_ec74a55c78cc831(2);
  }
}

function function_647ca0c833571430() {}

function function_634b2e50345a3762() {
  activity_instance = self;
  utility::flag_clear("miniboss_shutdown");
  activity_instance.var_de308298732374a3 = 1;
  activity_instance.var_b8111cf0a4cc3c71 = [];
  activity_instance.var_9e58484abc712111 = undefined;
  activity_instance.var_9c4f6a89da8b1834 = spawnStruct();
  activity_instance.var_9c4f6a89da8b1834.activity_instance = activity_instance;
  waitframe();
  function_3b9b764e8b4d5821();
}

function function_3b9b764e8b4d5821() {
  activity_instance = self;
  activity_instance.var_9c4f6a89da8b1834.request_id = ai_spawn_director::function_80502e55e6a8229a("defend_miniboss");
  var_399a0f97e8cb8e0b = utility::getStruct("cabin_center_struct", "targetname");
  function_ef57f478f96b050c(activity_instance.var_9c4f6a89da8b1834.request_id, 1);
  ai_spawn_director::function_71b3c575c1426546(activity_instance.var_9c4f6a89da8b1834.request_id, &function_ef564eaccbffb8b, activity_instance.var_9c4f6a89da8b1834);
  activity_instance.var_9c4f6a89da8b1834.var_e7c153bb29bb6444 = ai_spawn_director::function_80502e55e6a8229a("defend_floodfill");
  function_ef57f478f96b050c(activity_instance.var_9c4f6a89da8b1834.var_e7c153bb29bb6444, 1);
  ai_spawn_director::function_71b3c575c1426546(activity_instance.var_9c4f6a89da8b1834.var_e7c153bb29bb6444, &function_add1faac29a04c22, activity_instance.var_9c4f6a89da8b1834);
  ai_spawn_director::function_53289c032f506bb1(activity_instance.var_9c4f6a89da8b1834.var_e7c153bb29bb6444, &function_87bbc9b9e9e5d056, activity_instance.var_9c4f6a89da8b1834);
}

function function_ef564eaccbffb8b(requestid, userdata, agent, data) {
  agent endon(#"death");
  var_399a0f97e8cb8e0b = utility::getStruct("cabin_center_struct", "targetname");
  agent function_fa32376aaa88a7a2(var_399a0f97e8cb8e0b.origin, 7000);
  agent setgoalpos(var_399a0f97e8cb8e0b.origin, 2000);
  agent forcethreatupdate();
  userdata.activity_instance.var_9e58484abc712111 = agent;
  userdata.activity_instance thread function_305910cc448c0a5b(agent);
  earthquake(0.85, 1.5, var_399a0f97e8cb8e0b.origin, 5120);
  playrumbleonposition("artillery_rumble_heavy", var_399a0f97e8cb8e0b.origin);
}

function function_add1faac29a04c22(requestid, userdata, agent, data) {
  agent endon(#"death");
  var_399a0f97e8cb8e0b = utility::getStruct("cabin_center_struct", "targetname");
  agent function_fa32376aaa88a7a2(var_399a0f97e8cb8e0b.origin, 7000);
  agent setgoalpos(var_399a0f97e8cb8e0b.origin, 2000);
  var_dab8ee3ab62993b0 = randomintrange(0, 10);

  if(var_dab8ee3ab62993b0 < 5) {
    agent zombie_utils::function_a8ce00e0448cb6f0("sprint", "Barrage", 10);
  } else {
    agent zombie_utils::function_a8ce00e0448cb6f0("run", "Barrage", 10);
  }

  agent forcethreatupdate();
  userdata.activity_instance.var_b8111cf0a4cc3c71[userdata.activity_instance.var_b8111cf0a4cc3c71.size] = agent;
}

function function_87bbc9b9e9e5d056(requestid, userdata) {
  if(utility::flag("miniboss_shutdown")) {
    return 1;
  }
}

function function_305910cc448c0a5b(agent) {
  activity_instance = self;
  agent waittill(#"death");
  activity_instance.var_de308298732374a3 = 0;
  utility::flag_set("miniboss_shutdown");
  request_id = ai_spawn_director::function_80502e55e6a8229a("defend_floodfill");
  function_17ee483eb76a9759(request_id, 1);
}