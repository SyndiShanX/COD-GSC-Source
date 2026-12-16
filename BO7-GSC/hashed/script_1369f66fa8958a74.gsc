/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1369f66fa8958a74.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using script_33603468db56cdce;
#using script_3d4b3584d0660f20;
#using script_5fc1b76d5342bc8c;
#using script_636bd827a012af12;
#using script_6cb474d53fa1382c;
#using script_b6e1b91bd537d5b;
#using scripts\common\activity_nexus\activity_progress_tracking.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\hints;
#using scripts\common\progress_tracker;
#using scripts\common\puzzles\connection_puzzle;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_leo\mp_sat_ob_leo_audio;
#using scripts\mp\objidpoolmanager;

#namespace namespace_fc92da645acfbbdc;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_378abc1c151be4cb", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LEO_FACILITY_PRESENTATION";
  activity_common::registeractivitytype("OB_LEO_FACILITY_PRESENTATION", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_PRESENTATION", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_PRESENTATION", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_PRESENTATION", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_LEO_FACILITY_PRESENTATION");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_f63d5d75475b41c7();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  activity_instance thread function_1364217554d0bdb0();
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

function function_f63d5d75475b41c7() {
  thread namespace_4fae4dbdcfe7db94::function_96b32ff9e4b0fc4c();
  thread namespace_4fae4dbdcfe7db94::function_d2eaefb295692571();
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_facility_intro_weapon", "facility_to_jungle_complete", 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("s_facility_intro_equipment", "facility_to_jungle_complete", 1);
  level thread function_bfcbe50d72e45ea7();
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "presentation_puzzle_interact", undefined, "", undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
}

function function_1364217554d0bdb0() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_facility_presentation_weapon", "facility_to_jungle_complete", 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("s_facility_presentation_equipment", "facility_to_jungle_complete", 1);
  level thread namespace_4fae4dbdcfe7db94::function_cfe31985b0b4a074();
  level thread namespace_9ecaa3f24c4e395f::function_24e07a8dafd4edfa();
  thread function_dc6eff3b8623f159();
  thread function_f174e2397f955b3();
  thread function_b001694e68ab1ade();
  level utility::flag_wait("flag_central_guild_bots_dead");
  level utility::flag_wait("flag_presentation_ff_destroyed");
  level utility::flag_set("facility_presentation_complete");
  activity_instance_common::endactivity(self, 1);
}

function private function_dc6eff3b8623f159() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_45d1aab33743f656");
  level utility::flag_wait("flag_presentation_puzzle_solved");
  namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d("presentation_puzzle_interact");
  ob_story_mission_utils::function_f8ad706c61de1955(self.var_8029d4363972e15);
  level utility::flag_wait("flag_central_guild_bots_spawn");
  wait 2;
  ob_story_mission_utils::function_689502f655e7322f(%"hash_60a27c7d47197c69");
  level utility::flag_wait("flag_central_guild_bots_dead");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_45d1aab33743f656");
  struct = utility::getStruct("facility_intro_obj_marker_mid_2", "targetname");
  profilestart();
  self.var_8029d4363972e15 = ob_story_mission_utils::function_b9cb179f9577f32a(struct.origin, undefined, undefined, "sat_ob_objectivemarker_storymissionmain");
  profilestop();
  ob_story_mission_utils::function_b4f8ffb53f1b8f04(self.var_8029d4363972e15);
  level utility::flag_wait("flag_presentation_ff_nag_said");

  foreach(player in level.players) {
    player thread function_2281ce2df15f6c68();
  }

  struct = utility::getStruct("ff_obj_marker", "targetname");
  objidpoolmanager::update_objective_position(self.var_8029d4363972e15, struct.origin);
}

function function_2281ce2df15f6c68() {
  self endon(#"death_or_disconnect");
  hints::function_877f39954b831832("leo_forcefield_hint", &"sat_ob_story_missions/leo_forcefield_hint", 10);
}

function function_3cc1e6f1b42a5b01() {
  level endon(#"flag_central_nodes_destroyed");

  while(true) {
    level waittill(#"hash_942b8b2b6072ff9d");
    ob_story_mission_utils::function_b4f8ffb53f1b8f04(self.var_8029d4363972e15);
    level waittill(#"hash_3a2008ab06cab956");
    ob_story_mission_utils::function_f8ad706c61de1955(self.var_8029d4363972e15);
  }
}

function function_f174e2397f955b3() {
  level.var_fb351999dc1811f6 = [];
  level.var_547b7dd56facf5dd = [];
  facility_central_encounter_start_trig = getEnt("facility_central_encounter_start_trig", #targetname);
  facility_central_encounter_start_trig waittill(#"trigger");
  level utility::flag_set("flag_central_encounter_start");
  level thread function_ced975519d352b9e();
  var_22903d1955588fd2 = getEnt("facility_intro_obj_marker_mid_trig", #targetname);
  var_22903d1955588fd2 waittill(#"trigger");
  level utility::flag_set("flag_central_player_entered_space");
  level utility::flag_wait("flag_central_guild_bots_dead");
  trig_presentation_security_bot_spawns = getnoentvolumearray("trig_presentation_security_bot_spawns", "targetname");
  trig_presentation_security_bot_spawns[0] waittill(#"trigger");
  level utility::flag_set("flag_central_player_exiting");
  namespace_4fae4dbdcfe7db94::function_69a8cda9aa00992e("central_to_junction_door");
  namespace_4fae4dbdcfe7db94::unlock_door("junction_to_central_door");
  playsoundatpos((15924, -328, -4715), #"hash_fd30ea1691eb8c6c");
  level utility::flag_wait("flag_presentation_ff_destroyed");
}

function function_bfcbe50d72e45ea7() {
  var_9f21b4a305ba424c = getscriptablearray("atrium_console", "targetname");

  foreach(var_190f59357d8260f7 in var_9f21b4a305ba424c) {
    var_190f59357d8260f7 setscriptablepartstate(#"base", #"circuit_interrupted");
  }

  var_490060d47d9e122a = "leo_atrium_1";
  namespace_4fae4dbdcfe7db94::function_f6fcff145d209ffa(var_490060d47d9e122a, "scripted_widget_connection_puzzle_3side_4player_sat_default_spectator");
  struct = utility::getStruct("presentation_puzzle_interact");

  if(isDefined(struct)) {
    struct.interact = interaction::register_interact(struct.origin, 64, &function_6ac9038cf17c2628, &"mp_dmz_locks/unlock_door", undefined, undefined, undefined, "HINT_BUTTON");
    struct.interact.var_490060d47d9e122a = var_490060d47d9e122a;
    struct.interact thread ob_story_mission_utils::function_e89ed2a08ce38bbf("atrium_console", level.var_9cfbdfc2d57e1de8);
  }

  level utility::flag_wait("flag_connection_puzzle_vo_said");

  foreach(player in level.players) {
    player thread function_85b5fdec18c182c2();
  }
}

function function_6ac9038cf17c2628(player) {
  if(!val::get("allow_connection_puzzle")) {
    return;
  }

  self makeunusable();
  player thread namespace_e9f211e55bd34cf6::function_7b150d2dee852092("presentation_puzzle_scene");

  if(player connection_puzzle::open(level.var_9cfbdfc2d57e1de8, self.var_490060d47d9e122a)) {
    level utility::flag_set("flag_presentation_puzzle_opened");
    var_9f21b4a305ba424c = getscriptablearray("atrium_console", "targetname");

    foreach(var_190f59357d8260f7 in var_9f21b4a305ba424c) {
      var_190f59357d8260f7 setscriptablepartstate(#"base", #"rtt3");
    }

    foreach(spectator in level.players) {
      if(spectator != player) {
        spectator thread connection_puzzle::open(level.var_9cfbdfc2d57e1de8, self.var_490060d47d9e122a, 1);
      }
    }

    finished = player utility::waittill_any_return("ConnectionPuzzleClosed", "ConnectionPuzzleCompleted", "death_or_disconnect");

    if(isPlayer(player)) {
      player namespace_e9f211e55bd34cf6::function_d68eec31414afe2e("presentation_puzzle_scene");
      player connection_puzzle::close();
    }

    foreach(p in level.players) {
      if(p != player) {
        p connection_puzzle::function_73502b96c5f19f68(level.var_9cfbdfc2d57e1de8, self.var_490060d47d9e122a);
      }
    }

    if(finished == "ConnectionPuzzleCompleted" || connection_puzzle::function_f0d5c9bf7a35bc2a(level.var_9cfbdfc2d57e1de8, self.var_490060d47d9e122a)) {
      namespace_4fae4dbdcfe7db94::function_69a8cda9aa00992e("central_to_lower_atrium_door");
      level utility::flag_set("flag_presentation_puzzle_solved");
      var_9f21b4a305ba424c = getscriptablearray("atrium_console", "targetname");

      foreach(var_190f59357d8260f7 in var_9f21b4a305ba424c) {
        var_190f59357d8260f7 setscriptablepartstate(#"base", #"circuit_operational");
      }

      if(isDefined(self)) {
        self delete();
      }
    } else {
      waitframe();
      self makeusable();
      interaction::function_af52852574b123e1(&"mp_dmz_locks/unlock_door");
      var_9f21b4a305ba424c = getscriptablearray("atrium_console", "targetname");

      foreach(var_190f59357d8260f7 in var_9f21b4a305ba424c) {
        var_190f59357d8260f7 setscriptablepartstate(#"base", #"circuit_interrupted");
      }
    }

    return;
  }

  if(isPlayer(player)) {
    player namespace_e9f211e55bd34cf6::function_d68eec31414afe2e("presentation_puzzle_scene");
  }

  self makeusable();
  interaction::function_af52852574b123e1(&"mp_dmz_locks/unlock_door");
}

function function_85b5fdec18c182c2() {
  self endon(#"death_or_disconnect");
  hints::function_877f39954b831832("leo_connection_puzzle_hint", &"sat_ob_story_missions/leo_connection_puzzle_hint", 10);
}

function function_ced975519d352b9e() {
  thread function_8bbc4031de1577e7();
  scene_struct = utility::getStruct("sat_ai_leo_stage_elevator", "targetname");
  scene_struct scene::add_spawn_function(&function_c3a293e9b9f5b0c8, "Types_Actor");
  scene_struct thread scene::play(undefined, "lowered_idle");
  level utility::flag_wait("flag_central_player_entered_space");
  level utility::flag_wait("flag_central_initial_vo_done");
  wait 1;
  thread namespace_ffc8435b0f244783::function_cb1bfffef55c52be();
  panel = getEnt("presentation_stage_panel", "targetname");
  panel moveTo(panel.origin + (0, 0, -4), 1, 0.5, 0.5);
  wait 1;
  panel moveTo(panel.origin + (48, 48, 0), 2, 1, 1);
  wait 2;
  scene_struct scene::play(undefined, "stage_raise");
  scene_struct thread scene::play(undefined, "raised_idle");
  level utility::flag_wait("flag_stage_bots_vo_done");
  wait 1;
  scene_struct thread scene::play(undefined, "activate");
  level utility::flag_set("flag_stage_bots_activated");
  thread namespace_ffc8435b0f244783::function_8bba7d7d4edfd9f1();
  level thread namespace_4fae4dbdcfe7db94::function_df0396a50445e0c4("central_fire_alarms", "flag_central_guild_bots_dead");
  level thread function_649cba10e20f8a33();
  level utility::flag_set("flag_central_guild_bots_spawn");
  level utility::flag_wait("flag_central_guild_bots_dead");
  level utility::flag_clear("flag_central_guild_bots_spawn");
  thread function_244023980429f132();
}

function function_649cba10e20f8a33() {
  var_68b32a8bafee7061 = "flag_central_guild_bots_dead";
  var_31a05a4408402347 = "central_alarm_tick";
  period = 1.5;
  level thread namespace_4fae4dbdcfe7db94::function_1bab6e2d7971dbb0("amb_emt_security_alarm_1", (15416, 385, -4852), var_31a05a4408402347, var_68b32a8bafee7061);
  level thread namespace_4fae4dbdcfe7db94::function_1bab6e2d7971dbb0("amb_emt_security_alarm_2", (14876, 841, -4852), var_31a05a4408402347, var_68b32a8bafee7061);
  level thread namespace_4fae4dbdcfe7db94::function_eae6f210af41e04f(var_31a05a4408402347, period, var_68b32a8bafee7061);
}

function function_8bbc4031de1577e7() {
  var_bf05c3168959c2db = utility::getStructArray("diorama_bots");

  if(level.players.size > 2) {
    var_5edae2004917c58a = utility::getStructArray("diorama_bots_extra");
    var_bf05c3168959c2db = arraycombine(var_bf05c3168959c2db, var_5edae2004917c58a);
  }

  foreach(scene_struct in var_bf05c3168959c2db) {
    scene_struct scene::add_spawn_function(&function_c3a293e9b9f5b0c8, "Types_Actor");

    if(scene_struct.script_noteworthy == "patrol") {
      scene_struct thread scene::play(undefined, "patrol_idle");
      continue;
    }

    scene_struct thread scene::play(undefined, "idle_0" + scene_struct.script_noteworthy);
  }

  level utility::flag_wait("flag_central_guild_bots_spawn");
  wait 5;

  foreach(scene_struct in var_bf05c3168959c2db) {
    wait randomfloatrange(0.5, 1);

    if(scene_struct.script_noteworthy == "patrol") {
      scene_struct thread scene::play(undefined, "patrol_to_combat");
      continue;
    }

    scene_struct thread scene::play(undefined, "exit_0" + scene_struct.script_noteworthy);
  }
}

function function_244023980429f132() {
  var_bf05c3168959c2db = utility::getStructArray("security_bots");

  foreach(scene_struct in var_bf05c3168959c2db) {
    scene_struct scene::add_spawn_function(&function_c3a293e9b9f5b0c8, "Types_Actor");
    scene_struct thread scene::play(undefined, "idle");
  }

  level utility::flag_wait("flag_central_player_exiting");
  level utility::flag_set("flag_central_guild_bots_spawn");

  foreach(scene_struct in var_bf05c3168959c2db) {
    if(scene_struct.script_noteworthy == "1") {
      delay_time = 0;
    }

    if(scene_struct.script_noteworthy == "2") {
      delay_time = 0.5;
    }

    if(scene_struct.script_noteworthy == "3") {
      delay_time = 1;
    }

    if(scene_struct.script_noteworthy == "4") {
      delay_time = 1.5;
    }

    scene_struct utility::delaythread(delay_time, &function_1c32f32cc988634a, scene_struct.script_noteworthy);
  }
}

function function_1c32f32cc988634a(var_e39406897957478d) {
  thread scene::play(undefined, "exit_0" + var_e39406897957478d);
}

function function_c3a293e9b9f5b0c8() {
  level.var_547b7dd56facf5dd[level.var_547b7dd56facf5dd.size] = self;
  self.team = "team_hundred_ninety";
  self.ignoreall = 1;
  namespace_e9f211e55bd34cf6::function_90c440460dba0ba2(0);
  self.var_24954f14e27b448d = 0;
  val::set("presentation_guild_bot_spawn", "ignoreme", 1);
  self.var_2fc3a5fb762afb6e = 1;
  level notify(#"hash_323ddea58a826636", undefined, [self]);
  level utility::flag_wait("flag_central_guild_bots_spawn");
  utility::function_adae3a467e19ce3("scene_active");
  self.var_2fc3a5fb762afb6e = 0;
  level notify(#"hash_323ddea58a826636", undefined, [self]);
  self.var_24954f14e27b448d = 1;
  self.ignoreall = 0;
  val::reset("presentation_guild_bot_spawn", "ignoreme");
  waitframe();
  nearesttacpoint = self getnearesttacpoint();

  if(nearesttacpoint) {
    self setgoalpos(nearesttacpoint.origin);
  }

  self waittill(#"death");
  function_87c9dc12f3244d2d();
}

function function_87c9dc12f3244d2d() {
  level.var_547b7dd56facf5dd = utility::array_removedead_or_dying(level.var_547b7dd56facf5dd);

  if(level.var_547b7dd56facf5dd.size < 1) {
    level utility::flag_set("flag_central_guild_bots_dead");
  }
}

function function_eb0c548850e91bb7(requestid, activity_instance, agent) {
  level utility::flag_set("flag_central_enemies_spawned");
}

function function_a3e915d7a682f906(requestid, instance, agent, ai_data) {
  level.var_fb351999dc1811f6[level.var_fb351999dc1811f6.size] = agent;
  var_95b86e61b2c6a7 = utility::array_random(ob_story_mission_utils::function_5d03384bb6625b2e());
  agent setgoalentity(var_95b86e61b2c6a7);
}

function function_6b0e569e41d294e0(requestid, userdata, var_ed6db8a39c3296d8) {
  level utility::flag_set("flag_central_encounter_done");
  iprintln("central encounter complete!");
  ai_spawn_director::function_c0dbeea93ba5e2fe(level.var_f768d95f7c3bd2a8);
}

function function_c4b6c70081ab04c5(requestid, activity_instance, agent) {
  level.var_fb351999dc1811f6 = utility::array_removedead_or_dying(level.var_fb351999dc1811f6);

  if(level.var_fb351999dc1811f6.size < 3) {
    iprintln("enemies rush nearest player");

    foreach(agent in level.var_fb351999dc1811f6) {
      players = ob_story_mission_utils::function_5d03384bb6625b2e();
      closest_player = function_47c86977a18df38b(players, agent.origin);
      agent setgoalentity(closest_player);
      agent.goalradius = 32;
    }

    return;
  }

  if(level.var_fb351999dc1811f6.size < 11) {
    level utility::flag_set("flag_central_encounter_retreating");
    iprintln("enemies retreat");
    exit_struct = utility::getStruct("central_exit");

    foreach(agent in level.var_fb351999dc1811f6) {
      agent setgoalpos(exit_struct.origin);
    }
  }
}

function function_2d79e369625d0455() {
  struct = utility::getStruct("facility_central_exit_door_interact");
  struct.interact = interaction::register_interact(struct.origin, 64, &function_93f2dff4d2dd1591, &"mp_dmz_locks/unlock_door");
  thread function_ed6e5d86a9bb0144();
}

function function_93f2dff4d2dd1591(player) {
  self makeunusable();
  level utility::flag_set("flag_central_destroy_nodes_start");
  playsoundatpos(self.origin + (65, 0, 20), #"hash_28e5fbfe26a2be43");
  struct = utility::getStruct("facility_central_nodes_interact");
  struct.interact = interaction::register_interact(struct.origin, 64, &function_f64c6cfe6ce075a3, &"mp_sat_ob_core_features/activity_button_use");
}

function function_f64c6cfe6ce075a3(player) {
  self makeunusable();
  level utility::flag_set("flag_central_nodes_interact_used");
  self playsoundtoplayer(#"hash_5e0daf648b3bcf13", player);
  thread function_49d69de5ddc4d7f1();
}

function function_49d69de5ddc4d7f1() {
  level notify(#"hash_bcab714675ce20e5");
  level notify(#"hash_3a2008ab06cab956");

  foreach(node in level.var_2e127f0f767dfaad) {
    playFXOnTag(level._effect["blinking_red_light"], node, "tag_origin");
    node thread namespace_ffc8435b0f244783::function_78bb15b768618217();
    node thread function_81626d49ac642bf();
  }

  var_ec8386c5c343b9a4 = getEntArray("facility_central_nodes_glass", "targetname");

  foreach(glass in var_ec8386c5c343b9a4) {
    glass moveTo(glass.origin + (0, 0, 32), 2, 1, 1);
    sound_org = namespace_ffc8435b0f244783::function_5f3d6d464ae58ac3(glass.origin, glass.angles, 10, "right");
    playsoundatpos(sound_org, #"hash_97bd15dfc60b3e42");
  }

  iprintlnbold("TEMPORARY SECURITY NODE OVERRIDE INITIATED");
  level waittill(#"countdown_end");

  foreach(node in level.var_2e127f0f767dfaad) {
    killfxontag(level._effect["blinking_red_light"], node, "tag_origin");
  }

  var_ec8386c5c343b9a4 = getEntArray("facility_central_nodes_glass", "targetname");

  foreach(glass in var_ec8386c5c343b9a4) {
    glass moveTo(glass.origin + (0, 0, -32), 2, 1, 1);
    sound_org = namespace_ffc8435b0f244783::function_5f3d6d464ae58ac3(glass.origin, glass.angles, 10, "right");
    playsoundatpos(sound_org + (0, 0, -32), #"hash_c032fc6ad1b64766");
  }

  wait 2;

  if(!utility::flag("flag_central_nodes_destroyed")) {
    struct = utility::getStruct("facility_central_nodes_interact");
    struct.interact = interaction::register_interact(struct.origin, 64, &function_f64c6cfe6ce075a3, &"mp_sat_ob_core_features/activity_button_use");
    level notify(#"hash_942b8b2b6072ff9d");
    level notify(#"hash_446bd2704ac8667d");
  }
}

function function_ed6e5d86a9bb0144() {
  level.var_2e127f0f767dfaad = getEntArray("facility_central_nodes", "targetname");
  level utility::flag_wait("flag_central_nodes_interact_used");

  foreach(node in level.var_2e127f0f767dfaad) {
    node thread function_2aeebfdf21baeefb();
    node.interact = interaction::register_interact(node, 64, &function_3651b12131b1f52b, &"mp_sat_ob_core_features/activity_button_use");
  }
}

function function_61c437136da6a003() {
  thread function_5ee3b2ddc4512c5("central_node_1_bots", "facility_central_node_1", "central_node_1_grate", (0, 66, 0));
  thread function_5ee3b2ddc4512c5("central_node_2_bots", "facility_central_node_2", "central_node_2_grate", (-66, 0, 0));
  thread function_5ee3b2ddc4512c5("central_node_3_bots", "facility_central_node_3", "central_node_3_grate", (66, 0, 0));
  utility::flag_wait("flag_central_nodes_destroyed");
  function_1b86168fadcfb49d();
}

function function_5ee3b2ddc4512c5(var_47ae2c72d5af89a5, notification, var_bd0f02eadad5f7c0, offset) {
  var_bf05c3168959c2db = utility::getStructArray(var_47ae2c72d5af89a5);

  foreach(scene_struct in var_bf05c3168959c2db) {
    scene_struct scene::add_spawn_function(&function_a4f442f2830e9d61, "Types_Actor");
    scene_struct thread scene::play(undefined, "idle");
  }

  level waittill(notification);
  var_bc75e58ce6441121 = getEnt(var_bd0f02eadad5f7c0, "targetname");
  var_bc75e58ce6441121 moveTo(var_bc75e58ce6441121.origin + offset, 0.5, 0.25, 0.25);
  wait 0.5;

  foreach(scene_struct in var_bf05c3168959c2db) {
    bots = scene_struct scene::get_entities();

    foreach(bot in bots) {
      bot notify(#"hash_992479d4601226ab");
    }
  }

  foreach(scene_struct in var_bf05c3168959c2db) {
    scene_struct thread scene::play(undefined, "exit_0" + randomintrange(1, 5));
  }
}

function function_1b86168fadcfb49d() {
  var_bc75e58ce6441121 = getEnt("central_node_1_grate", "targetname");

  if(isDefined(var_bc75e58ce6441121)) {
    var_bc75e58ce6441121 delete();
  }

  var_bc75e58ce6441121 = getEnt("central_node_2_grate", "targetname");

  if(isDefined(var_bc75e58ce6441121)) {
    var_bc75e58ce6441121 delete();
  }

  var_bc75e58ce6441121 = getEnt("central_node_3_grate", "targetname");

  if(isDefined(var_bc75e58ce6441121)) {
    var_bc75e58ce6441121 delete();
  }
}

function function_a4f442f2830e9d61() {
  self.team = "team_hundred_ninety";
  self function_e8726d980fa12944();
  namespace_e9f211e55bd34cf6::function_90c440460dba0ba2(0);
  self.var_24954f14e27b448d = 0;
  self.var_2fc3a5fb762afb6e = 1;
  level notify(#"hash_323ddea58a826636", undefined, [self]);
  self waittill(#"hash_992479d4601226ab");
  self visiblesolid();
  wait 0.5;
  self.var_24954f14e27b448d = 1;
  self.var_2fc3a5fb762afb6e = 0;
  level notify(#"hash_323ddea58a826636", undefined, [self]);
}

function function_3651b12131b1f52b(player) {
  self makeunusable();
  self notify(#"turned_off");
}

function function_2aeebfdf21baeefb() {
  self setCanDamage(1);
  utility::waittill_any("damage", "turned_off");
  self notify(#"hash_9ecf9a2945a1c15");
  sound_org = namespace_ffc8435b0f244783::function_5f3d6d464ae58ac3(self.origin, self.angles, 10, "right");
  playsoundatpos(sound_org, #"hash_9b51f6effeee42d0");

  if(self.script_noteworthy == "facility_central_node_3") {
    level utility::flag_set("flag_guild_presentation_player_near_stage");
  }

  level notify(self.script_noteworthy);
  level.var_2e127f0f767dfaad = arrayremove(level.var_2e127f0f767dfaad, self);
  iprintln("node damaged!");
  self setModel("equipment_router_side_off");
  killfxontag(level._effect["blinking_red_light"], self, "tag_origin");

  if(!isDefined(level.var_e036dbcb93387076)) {
    level.var_e036dbcb93387076 = 1;
  } else {
    level.var_e036dbcb93387076++;
  }

  if(level.var_e036dbcb93387076 == 1) {
    level utility::flag_set("flag_central_node_damaged");
  }

  if(level.var_e036dbcb93387076 == 2) {
    level utility::flag_set("flag_central_spawn_reinforcements");
  }

  level notify(#"hash_776055e089a464e7");

  if(level.var_e036dbcb93387076 > 2) {
    iprintlnbold("THAT'S ALL OF THEM!");
    level utility::flag_set("flag_central_nodes_destroyed");
  }
}

function function_81626d49ac642bf() {
  self endon(#"hash_9ecf9a2945a1c15");
  level endon(#"countdown_end");
  sound_org = namespace_ffc8435b0f244783::function_5f3d6d464ae58ac3(self.origin, self.angles, 10, "right");

  while(true) {
    wait_time = 1;
    players = ob_story_mission_utils::function_5d03384bb6625b2e();
    closest_player = function_47c86977a18df38b(players, self.origin);
    dist_squared = distancesquared(closest_player.origin, self.origin);

    if(dist_squared < 1000000) {
      dist = sqrt(dist_squared);
      wait_time = dist * 0.005;

      if(wait_time < 0.8) {
        wait_time = 0.8;
      }
    }

    wait wait_time;
    playsoundatpos(sound_org, #"evt_leo_security_nodes_node_beep");
  }
}

function function_b001694e68ab1ade() {
  level endon(#"flag_central_nodes_destroyed");
  player_count = level.players.size;

  switch (player_count) {
    case 1:
      time = 30;
      break;
    case 2:
      time = 25;
      break;
    case 3:
      time = 20;
      break;
    case 4:
      time = 15;
      break;
  }

  while(true) {
    level waittill(#"hash_bcab714675ce20e5");
    wait 2;
    thread namespace_45ef22ffd1bf8e55::function_61568a80767f1652("escape_timer", time, &function_843a594c98141c58);
    thread function_c68934b2c39b0be(time);
    thread namespace_ffc8435b0f244783::function_bb9eac8dbe531558();
    self waittill(#"hash_bff80a6e5e84444b");
    level notify(#"countdown_end");
    thread function_c68934b2c39b0be(0);
    namespace_45ef22ffd1bf8e55::function_a349dbc284b26b2f();
    waitframe();
  }
}

function function_843a594c98141c58(progress_tracker) {
  level endon(#"flag_central_nodes_destroyed");

  if(progress_tracker progress_tracker::iscomplete()) {
    self notify(#"hash_bff80a6e5e84444b");
  }
}

function private function_c68934b2c39b0be(var_77be3669189a4fe3) {
  namespace_b451b5202140ccde::function_2ee97780d0898a9b(var_77be3669189a4fe3);
}