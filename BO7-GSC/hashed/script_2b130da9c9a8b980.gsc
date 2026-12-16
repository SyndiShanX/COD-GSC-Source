/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2b130da9c9a8b980.gsc
**********************************************/

#using script_1369f66fa8958a74;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_33603468db56cdce;
#using scripts\mp\agents\agent_utils.gsc;
#using script_3d4b3584d0660f20;
#using script_636bd827a012af12;
#using script_6cb474d53fa1382c;
#using scripts\mp\ob\ob_soldier_util.gsc;
#using script_72c560c01b74f3db;
#using script_7e49e414c2648d6f;
#using scripts\mp\ob\systems\ob_humans.gsc;
#using script_b6e1b91bd537d5b;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\hints;
#using scripts\common\hud_util;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\visibility_mode;
#using scripts\mp\coop;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_leo\mp_sat_ob_leo_audio;

#namespace namespace_42f25eb087152c68;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_311ee3455186a70b", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LEO_FACILITY_LABS";
  activity_common::registeractivitytype("OB_LEO_FACILITY_LABS", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_LABS", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_LABS", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_LABS", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_LEO_FACILITY_LABS");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_aa30f80bc0c3f0ab();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  activity_instance thread function_d5136b314b092d5c();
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
    activity_instance thread player_setup(player);
  }
}

function function_7b253d2a921e4cbd() {}

function player_setup(player) {
  activity_instance = self;
}

function function_aa30f80bc0c3f0ab() {
  thread namespace_4fae4dbdcfe7db94::function_96b32ff9e4b0fc4c();
  thread namespace_4fae4dbdcfe7db94::function_d2eaefb295692571();
  thread namespace_fc92da645acfbbdc::function_1b86168fadcfb49d();
  level utility::flag_set("facility_presentation_complete");
  namespace_4fae4dbdcfe7db94::unlock_door("central_to_lower_atrium_door");
  namespace_4fae4dbdcfe7db94::unlock_door("junction_to_central_door");
  namespace_4fae4dbdcfe7db94::function_2194005ccd8c127c("presentation_ff", "targetname", 1);
}

function function_d5136b314b092d5c() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_facility_labs_weapon", "facility_to_jungle_complete", 1);
  level thread namespace_9ecaa3f24c4e395f::function_a6f99e9f9c59f406();
  level thread namespace_4fae4dbdcfe7db94::function_738bc80c3f55c970("quantum_security_ff");
  level thread function_a1a034809cfe0f33();
  thread function_aac05a31121e8c3d();
  thread function_ff6c346b714dc7e7();
  level thread function_d49897fc2e7cbae3();
  level utility::flag_wait("flag_leo_macguffin_igc_done");
  level utility::flag_set("facility_labs_complete");
  activity_instance_common::endactivity(self, 1);
}

function function_a1a034809cfe0f33() {
  var_2dacb2f84d565515 = utility::getStructArray("lab1_turret", "targetname");

  foreach(var_555a947463e55350 in var_2dacb2f84d565515) {
    turret = namespace_b5d6686c7416637::function_9cd8cc32adbf26c6(var_555a947463e55350);
    waitframe();
    level.sentrysettings["ai_sentry_turret"].targetrange = 10000;
    level.sentrysettings["ai_sentry_turret"].burstmin = 55;
    level.sentrysettings["ai_sentry_turret"].burstmax = 60;
    level.sentrysettings["ai_sentry_turret"].pausemin = 2;
    level.sentrysettings["ai_sentry_turret"].pausemax = 4;
    level.sentrysettings["ai_sentry_turret"].spinuptime = 2;
    turret.isactive = 1;
    turret.team = "team_hundred_ninety";
    visibility_mode::function_3afc3bc470c80e61(turret, turret.team);
    level notify(#"hash_323ddea58a826636", turret.team, [turret]);
  }
}

function private function_aac05a31121e8c3d() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_45d1aab33743f656");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "facility_escape_1_obj_marker_start", undefined, "");
  level utility::flag_wait("flag_labs_security_ff_destroyed");
  namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d("facility_escape_1_obj_marker_start");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "facility_macguffin_door_interact", undefined, "", undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
}

function function_ff6c346b714dc7e7() {
  facility_labs_metal_detectors = getEnt("facility_labs_metal_detectors", #targetname);
  facility_labs_metal_detectors waittill(#"trigger");
  level utility::flag_set("flag_labs_forcefields_start");

  foreach(player in level.players) {
    player thread function_ac1698106032e7ce();
  }

  level thread namespace_4fae4dbdcfe7db94::function_df0396a50445e0c4("labs_fire_alarms", "flag_leo_macguffin_igc_start");
  level thread function_22b10d6ffa71dfec();
  var_bc6fa27befd14d8f = getEntArray("labs_security_ff", "targetname");

  foreach(FF in var_bc6fa27befd14d8f) {
    FF namespace_e9f211e55bd34cf6::function_cbc719669d04d96();
  }

  facility_labs_encounter_start_trig = getEnt("facility_labs_encounter_start_trig", #targetname);
  facility_labs_encounter_start_trig waittill(#"trigger");
  level utility::flag_set("flag_labs_encounter_start");
  level.var_aa4a9819b5a7a591 = [];
  wait 0.5;
  thread function_21c11446d5839b48();
  labs1_wave1 = ai_spawn_director::array_spawn_targetname("labs1_wave1");
  level thread function_5dbaadbcdddf36ab();

  if(level.players.size >= 3) {
    labs1_wave1_3p = ai_spawn_director::array_spawn_targetname("labs1_wave1_3p");
    labs1_wave1 = arraycombine(labs1_wave1, labs1_wave1_3p);
  }

  var_90dd60545b8c2245 = [];

  foreach(guy in labs1_wave1) {
    if(guy.script_noteworthy == "shield_squad_anchor") {
      var_216baae8265fb6a = guy;
    }

    if(guy.script_noteworthy == "shield_squad_tether") {
      var_90dd60545b8c2245[var_90dd60545b8c2245.size] = guy;
    }
  }

  namespace_6280c51a6036a58a::function_6198eaa0deba2b53(var_216baae8265fb6a, var_90dd60545b8c2245);
  level thread namespace_ffc8435b0f244783::function_18c871203a0fa700(labs1_wave1);
  level thread namespace_4fae4dbdcfe7db94::function_2463b23bc69b1a0a(labs1_wave1, labs1_wave1.size - 2, "flag_labs1_wave2");
  utility::flag_wait("flag_labs1_wave2");
  level thread namespace_4fae4dbdcfe7db94::function_ac9de8895f3e4a23(labs1_wave1, "vol_labs1_ending");
  labs1_wave2 = ai_spawn_director::array_spawn_targetname("labs1_wave2");
  struct = utility::getStruct("labs_exit_2", "targetname");
  level thread namespace_4fae4dbdcfe7db94::function_2463b23bc69b1a0a(labs1_wave2, labs1_wave2.size - 3, "flag_labs_ending");
  utility::flag_wait("flag_labs_ending");
  var_1204bc776f410f05 = ai_spawn_director::get_ai_group_ai("ai_labs1");
  level thread namespace_4fae4dbdcfe7db94::function_ac9de8895f3e4a23(var_1204bc776f410f05, "vol_labs1_ending");
}

function function_22b10d6ffa71dfec() {
  var_68b32a8bafee7061 = "flag_leo_macguffin_igc_start";
  var_31a05a4408402347 = "labs_alarm_tick";
  period = 1.5;
  level thread namespace_4fae4dbdcfe7db94::function_1bab6e2d7971dbb0("amb_emt_security_alarm_1", (15911, -907, -4656), var_31a05a4408402347, var_68b32a8bafee7061);
  level thread namespace_4fae4dbdcfe7db94::function_eae6f210af41e04f(var_31a05a4408402347, period, var_68b32a8bafee7061);
}

function function_ac1698106032e7ce() {
  self endon(#"death_or_disconnect");
  level utility::flag_wait("flag_guild_labs_player_entered_office");
  wait 1;
  hints::function_877f39954b831832("leo_ammo_cache_hint", &"sat_ob_story_missions/leo_ammo_cache_hint", 10);
}

function function_5dbaadbcdddf36ab() {
  guy = ai_spawn_director::get_ai_group_ai("labs_riot_guy");
  guy[0].var_de04c2fb38eec74a = 1;
}

function function_b454c1c1d9954524(requestid, activity_instance, agent) {
  level utility::flag_set("flag_labs_enemies_spawned");
}

function function_445f2f743fd794e5(requestid, instance, agent, ai_data) {
  level.var_aa4a9819b5a7a591[level.var_aa4a9819b5a7a591.size] = agent;
}

function function_6ac92ddf0bd5714f(requestid, userdata, var_ed6db8a39c3296d8) {
  level utility::flag_set("flag_labs_encounter_done");
  iprintln("labs encounter complete!");
  ai_spawn_director::function_c0dbeea93ba5e2fe(level.var_927623745ae03d2b);
}

function function_c02c3bc3a04b3e80(requestid, activity_instance, agent) {
  level.var_aa4a9819b5a7a591 = utility::array_removedead_or_dying(level.var_aa4a9819b5a7a591);

  if(level.var_aa4a9819b5a7a591.size < 3) {
    iprintln("enemies rush nearest player");

    foreach(agent in level.var_aa4a9819b5a7a591) {
      players = ob_story_mission_utils::function_5d03384bb6625b2e();
      closest_player = function_47c86977a18df38b(players, agent.origin);
      agent setgoalentity(closest_player);
      agent.goalradius = 32;
    }

    return;
  }

  if(level.var_aa4a9819b5a7a591.size < 6) {
    iprintln("enemies retreat to exit");
    exit_struct = utility::getStruct("labs_exit");

    foreach(agent in level.var_aa4a9819b5a7a591) {
      agent setgoalpos(exit_struct.origin);
    }
  }
}

function function_d49897fc2e7cbae3() {
  level thread function_fa980976ae469202();
  level thread function_fa980876ae468fcf();
}

function function_fa980976ae469202() {
  scene_struct = utility::getStruct("scene_sat_cin_leo_labs_a", "targetname");
  scene_struct scene::add_spawn_function(&namespace_4fae4dbdcfe7db94::function_964f0734bd246983, "Types_Actor");
  scene_struct thread scene::pre_stream();
  scene_struct thread function_5b753348dd222b8d();
  level utility::flag_wait("facility_presentation_complete");
  scene_struct thread scene::play(undefined, "idle");
  facility_labs_door_opened = getEnt("facility_labs_door_opened", #targetname);
  facility_labs_door_opened waittill(#"trigger");
  level utility::flag_set("flag_labs_start_vignettes");
  scene_struct scene::play(undefined, "react");
  Scientist = scene_struct scene::get_entity("scientist_01");
  goal_node = getnode("labs_a_node", "targetname");

  if(isalive(Scientist) && isDefined(goal_node)) {
    Scientist setgoalnode(goal_node);
  }
}

function function_fa980876ae468fcf() {
  scene_struct = utility::getStruct("scene_sat_cin_leo_labs_b", "targetname");
  scene_struct scene::add_spawn_function(&namespace_4fae4dbdcfe7db94::function_964f0734bd246983, "Types_Actor");
  scene_struct thread scene::pre_stream();
  scene_struct thread function_5b753348dd222b8d();
  level utility::flag_wait("flag_labs_start_vignettes");
  scene_struct scene::play(undefined, "react");
  Scientist = scene_struct scene::get_entity("scientist_02");
  goal_node = getnode("labs_b_node", "targetname");

  if(isalive(Scientist) && isDefined(goal_node)) {
    Scientist setgoalnode(goal_node);
  }
}

function function_a9f8e1cb1ad9d738() {
  scene_struct = utility::getStruct("scene_sat_cin_leo_labs_c_1", "targetname");
  scene_struct scene::add_spawn_function(&namespace_4fae4dbdcfe7db94::function_964f0734bd246983, "Types_Actor");
  scene_struct thread function_5b753348dd222b8d();
  level utility::flag_wait("flag_labs_start_vignettes");
  wait 0.5;
  scene_struct scene::play(undefined, "react");
}

function function_a9f8e4cb1ad9ddd1() {
  scene_struct = utility::getStruct("scene_sat_cin_leo_labs_c_2", "targetname");
  scene_struct scene::add_spawn_function(&namespace_4fae4dbdcfe7db94::function_964f0734bd246983, "Types_Actor");
  scene_struct thread function_5b753348dd222b8d();
  level utility::flag_wait("flag_labs_start_vignettes");
  wait 0.5;
  scene_struct scene::play(undefined, "react");
}

function function_99eaaccb0e83db69() {
  scene_struct = utility::getStruct("scene_sat_cin_leo_labs_d_1", "targetname");
  scene_struct scene::add_spawn_function(&namespace_4fae4dbdcfe7db94::function_964f0734bd246983, "Types_Actor");
  scene_struct thread function_5b753348dd222b8d();
  level utility::flag_wait("flag_labs_start_vignettes");
  scene_struct scene::play(undefined, "react");
}

function function_99eaa9cb0e83d4d0() {
  scene_struct = utility::getStruct("scene_sat_cin_leo_labs_d_2", "targetname");
  scene_struct scene::add_spawn_function(&namespace_4fae4dbdcfe7db94::function_964f0734bd246983, "Types_Actor");
  scene_struct thread function_5b753348dd222b8d();
  level utility::flag_wait("flag_labs_start_vignettes");
  scene_struct scene::play(undefined, "react");
}

function function_5b753348dd222b8d() {
  level utility::flag_wait("flag_leo_cradle_cinematic_done");
  scene::cleanup(1);
}

function function_21c11446d5839b48() {
  scene_sat_cin_leo_quantum_room = utility::getStruct("scene_sat_cin_leo_quantum_room", "targetname");
  scene_sat_cin_leo_quantum_room scene::pre_stream();
  level utility::flag_wait("flag_quantum_security_ff_destroyed");
  activity_instance = self;
  struct = utility::getStruct("facility_macguffin_door_interact");
  prompt = gameobjects::createhintobject(struct.origin, "HINT_BUTTON", undefined, &"mp_dmz_locks/unlock_door");
  prompt waittill(#"trigger", var_9d64a5e2cee72c8f);
  prompt delete();
  a_spawn_points = utility::getStructArray("facility_macguffin_teleport");
  ob_story_mission_utils::function_951c981f223e8243(a_spawn_points);
  coop::function_164d95b45992525({
    #Initiator: var_9d64a5e2cee72c8f
  });
  level utility::flag_set("flag_leo_macguffin_igc_start");
  namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d("facility_macguffin_door_interact");

  if(!coop::function_7ca3c7aac4a3136b()) {
    function_b61b3f702b526540();
    return;
  }

  namespace_4fae4dbdcfe7db94::function_f20a9fe6c594f5b3(1);

  foreach(player in level.players) {
    player thread hud_util::fade_out(0.5, "black");
  }

  wait 0.5;

  foreach(player in level.players) {
    player thread hud_util::fade_in(0.5, "black");
  }

  thread function_1878a7f3405ced34();
  var_13614e8da5354212 = scene_sat_cin_leo_quantum_room scene::get_entity("harper");
  var_bfa49e4f699ba42 = scene_sat_cin_leo_quantum_room scene::get_entity("mason");
  var_d354a66b24a4ec3c = scene_sat_cin_leo_quantum_room scene::get_entity("fiftyfifty");
  var_bed2aa0a9dabd728 = scene_sat_cin_leo_quantum_room scene::get_entity("samuels");
  level notify(#"hash_323ddea58a826636", level.players[0].team, [var_13614e8da5354212, var_bfa49e4f699ba42, var_d354a66b24a4ec3c, var_bed2aa0a9dabd728]);
  namespace_6d6019dc2e6fcbab::function_70013396bb42f6cc(level.players, "scene_sat_cin_leo_quantum_core");
  scene_sat_cin_leo_quantum_room scene::play();
  namespace_6d6019dc2e6fcbab::function_52bc8194809997e8(level.players, "scene_sat_cin_leo_quantum_core");
  function_b61b3f702b526540();
  wait 0.5;
  function_aa3cd643ac2c86cc(10, "WorldAndHud");
  namespace_4fae4dbdcfe7db94::function_f20a9fe6c594f5b3(0);

  if(!isDefined(level._ai_group[self.script_aigroup])) {
    return [];
  }

  var_1204bc776f410f05 = ai_spawn_director::get_ai_group_ai("ai_labs1");

  foreach(guy in var_1204bc776f410f05) {
    if(isalive(guy)) {
      guy.var_b6fba264632f0984 = "despawn";
      guy.nocorpse = 1;
      guy.var_a13bed1ac47e1b2c = 1;
      guy.dropweapon = 0;
      guy.nodrop = 1;
      guy agent_utils::despawnagent();
    }
  }
}

function function_1878a7f3405ced34() {
  wait 1;
  namespace_4fae4dbdcfe7db94::function_69a8cda9aa00992e("macguffin_to_junction_door");
  wait 0.75;
  namespace_4fae4dbdcfe7db94::function_69a8cda9aa00992e("junction_to_macguffin_door");
  wait 2.25;
  namespace_4fae4dbdcfe7db94::lock_door("junction_to_macguffin_door");
  wait 1;
  namespace_4fae4dbdcfe7db94::lock_door("macguffin_to_junction_door");
}

function function_b61b3f702b526540() {
  a_spawn_points = utility::getStructArray("facility_macguffin_teleport");
  a_spawn_points = arrayrandomize(a_spawn_points);

  for(i = 0; i < level.players.size; i++) {
    coop::teleport_player(level.players[i], a_spawn_points[i]);
  }

  level utility::flag_set("flag_leo_macguffin_igc_done");
}