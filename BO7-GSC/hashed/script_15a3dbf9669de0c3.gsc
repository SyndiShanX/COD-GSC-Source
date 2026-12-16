/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_15a3dbf9669de0c3.gsc
**********************************************/

#using script_1369f66fa8958a74;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_33603468db56cdce;
#using script_3d4b3584d0660f20;
#using script_636bd827a012af12;
#using script_72c560c01b74f3db;
#using script_b6e1b91bd537d5b;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_leo\mp_sat_ob_leo_audio;

#namespace namespace_1d74217ab4ba1bbb;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_227b1867e1d08d78", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LEO_FACILITY_ESCAPE_1";
  activity_common::registeractivitytype("OB_LEO_FACILITY_ESCAPE_1", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_ESCAPE_1", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_ESCAPE_1", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_ESCAPE_1", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_LEO_FACILITY_ESCAPE_1");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_a86e1c32c2e9a2cc();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  activity_instance thread function_298be00667b2161d();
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

function function_a86e1c32c2e9a2cc() {
  thread namespace_4fae4dbdcfe7db94::function_96b32ff9e4b0fc4c();
  thread namespace_4fae4dbdcfe7db94::function_d2eaefb295692571();
  thread namespace_fc92da645acfbbdc::function_1b86168fadcfb49d();
  namespace_4fae4dbdcfe7db94::unlock_door("central_to_lower_atrium_door");
  namespace_4fae4dbdcfe7db94::unlock_door("central_to_junction_door");
  namespace_4fae4dbdcfe7db94::function_69a8cda9aa00992e("junction_to_central_door");
  namespace_4fae4dbdcfe7db94::unlock_door("junction_to_macguffin_door");
  namespace_4fae4dbdcfe7db94::unlock_door("macguffin_to_junction_door");
  namespace_4fae4dbdcfe7db94::function_2194005ccd8c127c("presentation_ff", "targetname", 1);
  namespace_4fae4dbdcfe7db94::function_2194005ccd8c127c("quantum_computer_ff", "targetname", 1);
}

function function_298be00667b2161d() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  thread function_fb56477afb1c3089();
  thread namespace_9ecaa3f24c4e395f::function_94fcafe7f38c8407();
  thread function_5337ed88dfc77e90();
  thread function_aac86270692bb94e();
  struct = utility::getStruct("facility_cradle_interact");
  prompt = gameobjects::createhintobject(struct.origin, "HINT_BUTTON", undefined, &"mp_dmz_locks/unlock_door");
  prompt waittill(#"trigger", var_9d64a5e2cee72c8f);
  prompt delete();
  level utility::flag_set("facility_escape_1_complete");
  activity_instance_common::endactivity(self, 1);
}

function function_fb56477afb1c3089() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  level utility::flag_wait("scriptables_ready");
  namespace_4fae4dbdcfe7db94::function_69a8cda9aa00992e("labs_hall_side_door_1");
  namespace_4fae4dbdcfe7db94::function_69a8cda9aa00992e("labs_hall_side_door_2");
  var_190780c19fad5595 = getEnt("facilty_escape_1_door_1_trig", #targetname);
  var_190780c19fad5595 waittill(#"trigger");
  namespace_4fae4dbdcfe7db94::lock_door("junction_to_central_door");
  wait 1.2;
  namespace_4fae4dbdcfe7db94::function_69a8cda9aa00992e("labs_to_dead_end_door");
  level utility::flag_set("flag_escape_1_door_1_closed");
  var_337699d1a4472a72 = getEnt("facilty_escape_1_door_2_trig", #targetname);
  var_337699d1a4472a72 waittill(#"trigger");
  level utility::flag_set("flag_escape_1_door_2_opened");
  var_55dffef5022dcce7 = getEnt("facilty_escape_1_door_3_trig", #targetname);
  var_55dffef5022dcce7 waittill(#"trigger");
  namespace_4fae4dbdcfe7db94::lock_door("labs_to_dead_end_door");
  level utility::flag_set("flag_escape_1_door_3_closed");
}

function private function_5337ed88dfc77e90() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_666155606a77390b");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "facility_cradle_interact", undefined, "", undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
  level utility::flag_wait("facility_escape_1_complete");
  namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d("facility_cradle_interact");
}

function function_aac86270692bb94e() {
  facility_labs_escape_encounter_start_trig = getEnt("facility_labs_escape_encounter_start_trig", #targetname);
  facility_labs_escape_encounter_start_trig waittill(#"trigger");
  level utility::flag_set("flag_labs_escape_encounter_start");
  var_e3c6ac9cb551f846 = utility::getStructArray("labs2_wave1", "targetname");
  var_3fe5c3a2c344bdc5 = utility::getStructArray("labs2_wave2", "targetname");
  var_e3bdc09cb5480594 = utility::getStructArray("labs2_wave1_3p", "targetname");
  allspawners = arraycombine(var_e3c6ac9cb551f846, var_3fe5c3a2c344bdc5, var_e3bdc09cb5480594);

  foreach(spawner in allspawners) {
    if(spawner.script_aitype == "sat_ob_enemy_hvt_heavytactician") {
      spawner.script_aitype = "sat_ob_enemy_specialist_heavytactician";
    }
  }

  labs2_wave1 = ai_spawn_director::array_spawn_targetname("labs2_wave1");

  if(level.players.size >= 3) {
    labs2_wave1_3p = ai_spawn_director::array_spawn_targetname("labs2_wave1_3p");
    labs2_wave1 = arraycombine(labs2_wave1, labs2_wave1_3p);
  }

  level.audio.var_25e584ceb1945db6["labs2_wave1"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["labs2_wave1"] thread namespace_ffc8435b0f244783::function_a005f32d57da9939(labs2_wave1, "labs2_wave1", "dxx_leo_coordinated_int", 2, 7, 5, "labs2_wave_2_started");
  level thread namespace_4fae4dbdcfe7db94::function_2463b23bc69b1a0a(labs2_wave1, labs2_wave1.size - 2, "flag_labs2_wave2");
  utility::flag_wait("flag_labs2_wave2");
  level thread namespace_4fae4dbdcfe7db94::function_ac9de8895f3e4a23(labs2_wave1, "vol_labs2_ending");
  labs2_wave2 = ai_spawn_director::array_spawn_targetname("labs2_wave2");
  level thread namespace_4fae4dbdcfe7db94::function_2463b23bc69b1a0a(labs2_wave2, labs2_wave2.size - 1, "flag_labs2_ending");
  utility::flag_wait("flag_labs2_ending");
  var_1204bc776f410f05 = ai_spawn_director::get_ai_group_ai("ai_labs2");
  level thread namespace_4fae4dbdcfe7db94::function_ac9de8895f3e4a23(var_1204bc776f410f05, "vol_labs2_ending");
  level thread function_e199f9c82dd872e3(var_1204bc776f410f05);
  utility::flag_wait("flag_labs2_bots");
  labs2_wave3_bots = ai_spawn_director::array_spawn_targetname("labs2_wave3_bots");

  if(isstruct(level.audio.var_25e584ceb1945db6["labs2_wave2"])) {
    level.audio.var_25e584ceb1945db6["labs2_wave2"] notify(#"hash_a5678ff036607053");
  }

  level.audio.var_25e584ceb1945db6["labs2_wave3"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["labs2_wave3"] thread namespace_ffc8435b0f244783::function_a005f32d57da9939(labs2_wave3_bots, "labs2_wave3", "dxx_leo_mech_bot_combat", 2, 7, 3);
}

function function_e199f9c82dd872e3(var_1204bc776f410f05) {
  namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d("facility_cradle_interact");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_60a27c7d47197c69");
  level thread namespace_4fae4dbdcfe7db94::function_2463b23bc69b1a0a(var_1204bc776f410f05, var_1204bc776f410f05.size, "flag_labs2_cleared");
  level thread function_611d572198c27e97(var_1204bc776f410f05);
  utility::flag_wait("flag_labs2_cleared");
  utility::flag_set("flag_labs2_bots");
  wait 1.3;
  namespace_4fae4dbdcfe7db94::function_69a8cda9aa00992e("junction_to_labs_door");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_666155606a77390b");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "facility_cradle_interact", undefined, "", undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
}

function function_611d572198c27e97(guys) {
  while(guys.size > 2) {
    waitframe();
    guys = utility::array_removedead_or_dying(guys);
  }

  foreach(agent in guys) {
    if(isDefined(agent)) {
      agent thread function_391d0e46745dc968();
    }
  }
}

function function_391d0e46745dc968() {
  self endon(#"death");
  self endon(#"damage");
  wait 35;

  if(isalive(self)) {
    self kill();
  }
}

function function_8f45e9d511ae88e6(requestid, activity_instance, agent) {
  level utility::flag_set("flag_labs_escape_enemies_spawned");
}

function function_2e968b1908a3e987(requestid, instance, agent, ai_data) {
  level.var_4e74d3ee2e0016d[level.var_4e74d3ee2e0016d.size] = agent;
}

function function_114e219c01849e05(requestid, userdata, var_ed6db8a39c3296d8) {
  level utility::flag_set("flag_labs_escape_encounter_done");
  iprintln("labs escape encounter complete!");
  ai_spawn_director::function_c0dbeea93ba5e2fe(level.var_63afe464f32bdecf);
  namespace_4fae4dbdcfe7db94::unlock_door("junction_to_macguffin_door");
}

function function_eafbff3b17ef8a36(requestid, activity_instance, agent) {
  level.var_4e74d3ee2e0016d = utility::array_removedead_or_dying(level.var_4e74d3ee2e0016d);

  if(level.var_4e74d3ee2e0016d.size < 3) {
    iprintln("enemies rush nearest player");

    foreach(agent in level.var_4e74d3ee2e0016d) {
      players = ob_story_mission_utils::function_5d03384bb6625b2e();
      closest_player = function_47c86977a18df38b(players, agent.origin);
      agent setgoalentity(closest_player);
    }

    return;
  }

  if(level.var_4e74d3ee2e0016d.size < 6) {
    iprintln("enemies retreat to exit");
    exit_struct = utility::getStruct("labs_escape_exit");

    foreach(agent in level.var_4e74d3ee2e0016d) {
      agent setgoalpos(exit_struct.origin);
    }

    return;
  }

  if(level.var_4e74d3ee2e0016d.size < 11) {
    iprintln("enemies retreat");
    exit_struct = utility::getStruct("labs_escape_back");

    foreach(agent in level.var_4e74d3ee2e0016d) {
      agent setgoalpos(exit_struct.origin);
    }
  }
}