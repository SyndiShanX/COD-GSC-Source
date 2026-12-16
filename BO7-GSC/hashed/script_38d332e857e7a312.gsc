/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_38d332e857e7a312.gsc
**********************************************/

#using script_148f412c569f3293;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using script_2ac9beb1e2a3768f;
#using script_33603468db56cdce;
#using script_53651341190c5aab;
#using script_5ee6e4822826d120;
#using script_636bd827a012af12;
#using script_6cb474d53fa1382c;
#using script_72c560c01b74f3db;
#using script_74256c1eb0dd700f;
#using scripts\common\activity_nexus\activity_progress_tracking.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_libra\mp_sat_ob_libra_audio;
#using scripts\mp\maps\mp_sat_ob_libra\mp_sat_ob_libra_lighting;

#namespace namespace_e9f5d4f831b290e0;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_a18d30adea0d2b8b", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LIBRA_INFIL_STORAGE";
  activity_common::registeractivitytype("OB_LIBRA_INFIL_STORAGE", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_INFIL_STORAGE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_INFIL_STORAGE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_INFIL_STORAGE", 3, &function_d4acef179eb9f9b2);
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance start();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  activity_instance function_498662910ed15ade();
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_92a18d0f692a346b() {
  ob_story_mission_utils::function_689502f655e7322f("ob_libra_infil_storage_investigate");
}

function function_7b253d2a921e4cbd() {}

function start() {
  activity_instance = self;
  activity_instance function_92a18d0f692a346b();
  level thread function_5975003871527458();
  level thread namespace_7a2ce45e3dff299a::function_b7ceeb7cacd224c8();
}

function function_498662910ed15ade() {
  thread function_65f90b699d11599();
  clip = getEnt("storage_sight_clip", "targetname");
  clip connectpaths();
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  ob_story_mission_utils::function_689502f655e7322f("ob_libra_infil_analysis_investigate");
  namespace_e9f211e55bd34cf6::function_4003e4e7ea24dd2b("storage_off");
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_weapon_libra_storage", "flag_igc_answers_done", 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("s_equip_storage", "flag_igc_answers_done", 1);
  var_ddf418d05908b2d6 = utility::getStruct("ability_struct_storage", "targetname");

  if(isDefined(var_ddf418d05908b2d6)) {
    thread namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(var_ddf418d05908b2d6.origin, "super_drone_launcher", "super_vision_pulse", #"default");
  }

  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "storage_central_waypoint_org", undefined, "storage_waypoint_done", undefined, undefined, 1);
  level thread function_43b3df9f8d922932();
  thread function_87f654def726f758();
  level utility::flag_wait("flag_infil_storage_done");
}

function private function_260a0478f4090d53() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  function_92a18d0f692a346b();
}

function function_43b3df9f8d922932() {
  volumes = getEntArray("bad_place_vol", "targetname");

  foreach(vol in volumes) {
    vol.bad_place = createnavbadplacebyent(vol, "omega");
  }

  level utility::flag_wait("flag_storage_entered");
  level utility::flag_wait_or_timeout("flag_remove_badplaces", 30);
  utility::flag_set("flag_remove_badplaces");

  foreach(vol in volumes) {
    if(isDefined(vol.bad_place)) {
      destroynavobstacle(vol.bad_place);
      vol delete();
    }
  }
}

function function_87f654def726f758() {
  level utility::flag_wait("story_mission_party_check_complete");
  level utility::flag_set("flag_infil_storage_start");

  if(getdvarint(@ "hash_1137593fe1f25b68", 0)) {
    vista_sphere_gl_start = utility::getStruct("vista_sphere_gl_start");

    if(isDefined(vista_sphere_gl_start)) {
      wait 0.1;
      level thread coop::teleport_player(level.player, vista_sphere_gl_start);
    }

    level thread function_ad7c9a83ba0e0319();
    return;
  }

  level utility::flag_wait("flag_storage_entered");
  thread function_a8a5021af4501af4();
  level.var_1853c54b5d106256 = [];
  level.var_335dfc6416ea94c8 = namespace_76de21d55cf80789::function_92b671064b0b1ce2("encounter_libra_storage", 1, 1, 1, 2);
  function_ef57f478f96b050c(level.var_335dfc6416ea94c8, 1);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(level.var_335dfc6416ea94c8, &function_9976258fc26d4e93);
  ai_spawn_director::function_71b3c575c1426546(level.var_335dfc6416ea94c8, &function_4f37bfc8e8bf38a2);
  ai_spawn_director::function_a49c35b72d6b6fea(level.var_335dfc6416ea94c8, &function_12c7a935c2ae88cc);
  ai_spawn_director::function_5c8b22954b3bfa37(level.var_335dfc6416ea94c8, &function_e7a037d75c40b5a7, 1);
  clip = getEnt("storage_sight_clip", "targetname");
  clip notsolid();
  clip connectpaths();
  clip delete();
  function_8bce9b0cec549dd0();
  level.var_3eaa730b1783ea8f = utility::array_removedead_or_dying(level.var_3eaa730b1783ea8f);

  if(isDefined(level.var_3eaa730b1783ea8f)) {
    level.var_1853c54b5d106256 = arraycombine(level.var_3eaa730b1783ea8f, level.var_1853c54b5d106256);
  }

  namespace_45ef22ffd1bf8e55::function_82d854bb84c20512("storage_kill_progress_tracker", level.var_1853c54b5d106256, &storage_kill_progress_tracker);
  thread function_c8858839d1522ce8();
  level thread function_9787f08d635d9f54();
  level utility::flag_wait("storage_door_opened");
  level.audio.var_25e584ceb1945db6["storage"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["storage"] thread namespace_275c1ca75ab16d5::function_a005f32d57da9939(level.var_1853c54b5d106256, "storage", "dxx_libra_coordinated_int", 2, 6, 3, undefined, 400);
  level namespace_bb2bd5f5af696f59::function_2767c2c78ef9ca5e();
  level thread function_fd398c26bf66be79();
  level utility::flag_wait_all("flag_storage_combat_done", "console_01_pressed", "console_02_pressed", "flag_storage_combat_clear_done", "flag_storage_all_lines_disabled_done");
  ob_story_mission_utils::function_df17069800bcd43();
  level namespace_bb2bd5f5af696f59::function_7bddeb8ca0be81c();
  waitframe();
  ob_story_mission_utils::function_689502f655e7322f("ob_libra_infil_analysis_investigate");
  storage_door_interact = utility::getStruct("storage_door_interact", "script_noteworthy");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "storage_door_interact_waypoint_org", undefined, "storage_door_interact_waypoint_done", undefined, undefined, 1, undefined, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
  level thread namespace_e9f211e55bd34cf6::function_776ea74dd9e92d46("flag_storage_exit_door_interacted", "storage_door_interact_waypoint_org");
  trigger = getEnt("storage_exit_door", "script_noteworthy");

  if(isDefined(trigger)) {
    level thread namespace_e9f211e55bd34cf6::function_411d679f67a63457(trigger, storage_door_interact);
    trigger waittill(#"door_opened");
    level utility::flag_set("flag_storage_exit_door_interacted");
  }

  snd::play("fly_hyd_hatch_open_button", storage_door_interact.origin);
  level thread function_ad7c9a83ba0e0319();
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "storage_end_waypoint_org", undefined, "storage_end_waypoint_org_waypoint_done", undefined, undefined, 1);
  level thread namespace_e9f211e55bd34cf6::function_776ea74dd9e92d46("flag_infil_storage_done", "storage_end_waypoint_org");
  level thread namespace_bb2bd5f5af696f59::function_613fb69d186472fa();
}

function function_65f90b699d11599() {
  trigger = getEnt("storage_door_trig", "script_noteworthy");

  if(isDefined(trigger)) {
    trigger waittill(#"opening");
  }

  level utility::flag_set("storage_door_opened");
}

function function_ad7c9a83ba0e0319() {
  activateworldevent("VFX_Libra_Stor-Pak_Vista_Ambient");
  level thread function_cd469b4087e3a8d4();
  level thread namespace_e9f211e55bd34cf6::function_4f33c858a708f9d4("vista_sphere", undefined, undefined, undefined, undefined, undefined, "flag_igc_answers_start");
  level thread function_f9317930b466a0b9();
  level thread function_17e6eebd95b689b6();
  level thread namespace_275c1ca75ab16d5::function_e4c47ab5254bf37c();
}

function function_cd469b4087e3a8d4() {
  level endon(#"flag_igc_answers_start");
  tag_align_stor_pack_vista = utility::getStruct("tag_align_stor_pack_vista");

  while(true) {
    foreach(player in level.players) {
      if(player.sessionstate != "playing") {
        continue;
      }

      if(isDefined(player.var_a9180fde543e0c80)) {
        continue;
      }

      player.var_a9180fde543e0c80 = spawnStruct();
      player.var_a9180fde543e0c80.origin = tag_align_stor_pack_vista.origin;
      player.var_a9180fde543e0c80.angles = tag_align_stor_pack_vista.angles;
      player.var_a9180fde543e0c80 scene::function_b95eab90f9ebc981([player]);
      player.var_a9180fde543e0c80 thread scene::play(undefined, "init", "scene_sat_cin_libra_stor_pack_hal");
      player thread namespace_e9f211e55bd34cf6::function_d253e2f28e08ec19("flag_igc_answers_start");
    }

    waitframe();
  }
}

function function_17e6eebd95b689b6() {
  vista_tube_entrance_door = getEnt("vista_tube_entrance_door", #script_noteworthy);

  if(isDefined(vista_tube_entrance_door)) {
    vista_tube_entrance_door thread function_ef19296326fd54bd("libra_vistaroom_door_bubbles_vfx", "flag_igc_answers_start");
  }

  vista_tube_exit_door = getEnt("vista_tube_exit_door", #script_noteworthy);

  if(isDefined(vista_tube_exit_door)) {
    vista_tube_exit_door thread function_ef19296326fd54bd("libra_vistaroom_exit_door_bubbles_vfx", "flag_igc_answers_start");
  }
}

function function_ef19296326fd54bd(exploder, ender) {
  level endon(ender);

  while(true) {
    self waittill(#"opening");
    utility::exploder(exploder);
    level thread namespace_bb2bd5f5af696f59::function_cac126f23fcdc9cb();
  }
}

function function_f9317930b466a0b9() {
  scene_root = utility::getStruct("scene_root_sat_cin_libra_stor_pack_float_dead");

  if(isDefined(scene_root)) {
    scene_root thread scene::play(undefined, undefined, "scene_sat_cin_libra_stor_pack_float_dead");
    level utility::flag_wait("flag_igc_answers_start");
    scene_root thread scene::stop();
  }
}

function function_c8858839d1522ce8() {
  level utility::flag_wait("flag_storage_intro_done");
  namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d("storage_central_waypoint_org");
  ob_story_mission_utils::function_689502f655e7322f("OB_LIBRA_INFIL_STORAGE");
  ob_story_mission_utils::function_315d79883d962ba7(0, 2);
  thread namespace_e9f211e55bd34cf6::function_c58a10af89e58f3f("storage_console_struct_01", "console_01_pressed", &"sat_ob_story_missions/interact_disable");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "storage_console_struct_01", undefined, "storage_console_01_waypoint_done", undefined, undefined, 1, undefined, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
  level thread namespace_e9f211e55bd34cf6::function_776ea74dd9e92d46("console_01_pressed", "storage_console_struct_01");
  thread namespace_e9f211e55bd34cf6::function_c58a10af89e58f3f("storage_console_struct_02", "console_02_pressed", &"sat_ob_story_missions/interact_disable");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "storage_console_struct_02", undefined, "storage_console_02_waypoint_done", undefined, undefined, 1, undefined, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
  level thread namespace_e9f211e55bd34cf6::function_776ea74dd9e92d46("console_02_pressed", "storage_console_struct_02");
  level utility::flag_wait_any("console_01_pressed", "console_02_pressed");
  thread function_deab9df2cb498633();
  var_13e791a3cfb97e07 = utility::getStruct("storage_console_struct_01", "targetname");
  utility::play_sound_in_space("fly_assembly_line_console_interact", var_13e791a3cfb97e07.origin);
  utility::play_sound_in_space("evt_assembly_line_shutdown_console", level.var_e36f5908956e8c87);
  level thread namespace_bb2bd5f5af696f59::function_39f511d3e90ce5b8();
  level.current_activity ob_story_mission_utils::function_315d79883d962ba7(1, 2);
  activateworldevent("LGT_storage_yellow_line_off");
  utility::flag_set("left_scene_stopped");
  level.var_75dacee2337798ec scene::pause(1);

  foreach(crate in level.var_f4b7c43a8ef36331) {
    crate function_8c9c2e71727d1653();
  }

  level utility::flag_wait_all("console_01_pressed", "console_02_pressed");
  thread function_deab9df2cb498633();

  if(isDefined(level.var_335dfc6416ea94c8)) {
    ai_spawn_director::function_c0dbeea93ba5e2fe(level.var_335dfc6416ea94c8);
  }

  if(isDefined(level.var_440c1fdcc053480e)) {
    ai_spawn_director::function_c0dbeea93ba5e2fe(level.var_440c1fdcc053480e);
  }

  var_ec2a721027b3abb4 = utility::getStruct("storage_console_struct_02", "targetname");
  utility::play_sound_in_space("fly_assembly_line_console_interact", var_ec2a721027b3abb4.origin);
  utility::play_sound_in_space("evt_assembly_line_shutdown_console", level.var_e36f5908956e8c87);
  activateworldevent("LGT_storage_white_line_off");
  utility::flag_set("right_scene_stopped");
  level.current_activity ob_story_mission_utils::function_315d79883d962ba7(2, 2);
  level thread namespace_bb2bd5f5af696f59::function_318c5352b0b285bc();
  level.var_af192118978d72d9 scene::pause(1);

  foreach(crate in level.var_e01b6e2b8d3c6e92) {
    crate function_8c9c2e71727d1653();
  }

  level utility::flag_set("robotic_lines_disabled");

  if(!level utility::flag("flag_storage_combat_done")) {
    wait 1;
    level thread namespace_bb2bd5f5af696f59::function_28f8ded8fe712a66();
    ob_story_mission_utils::function_689502f655e7322f("ob_libra_infil_storage_clean_up");
    thread function_88d51aea31873166();
  }
}

function function_88d51aea31873166() {
  array = utility::array_removedead_or_dying(level.var_1853c54b5d106256);

  foreach(agent in array) {
    agent function_fa32376aaa88a7a2(agent.origin, 2000);
    players = ob_story_mission_utils::function_5d03384bb6625b2e();
    closest_player = function_47c86977a18df38b(players, agent.origin);

    if(isalive(closest_player)) {
      agent cleargoalvolume();
      agent setgoalentity(closest_player);
      agent.goalradius = 32;
      agent getenemyinfo(closest_player);
      agent forcethreatupdate();
    }
  }
}

function function_4f37bfc8e8bf38a2(requestid, instance, agent, ai_data) {
  level.var_1853c54b5d106256[level.var_1853c54b5d106256.size] = agent;
  agent val::set("storage", "ignoreall", 1);
  waittime = randomfloatrange(5, 8);
  utility::flag_wait_or_timeout("flag_remove_badplaces", waittime);
  agent val::reset_all("storage");
}

function function_fd398c26bf66be79() {
  utility::flag_wait_or_timeout("flag_remove_badplaces", 3);

  foreach(player in level.players) {
    if(isDefined(player) && isDefined(player.origin)) {
      var_e80b9f633a1b4d8f = player.origin;
      break;
    }
  }

  if(isDefined(var_e80b9f633a1b4d8f)) {
    var_bf004336cf9a5b48 = sortbydistance(level.var_1853c54b5d106256, var_e80b9f633a1b4d8f);
  } else {
    var_bf004336cf9a5b48 = level.var_1853c54b5d106256;
  }

  if(var_bf004336cf9a5b48.size >= 2) {
    level.var_ad944ad4f49676f4 = var_bf004336cf9a5b48[0];
    level.var_ad944dd4f4967d8d = var_bf004336cf9a5b48[1];
    thread namespace_bb2bd5f5af696f59::function_1ace583b05093a83();
  }
}

function function_12c7a935c2ae88cc(requestid, userdata, var_ed6db8a39c3296d8) {
  level thread namespace_e9f211e55bd34cf6::function_d8b65cd09b5a50bb(level.var_1853c54b5d106256, "flag_storage_combat_done", 1);

  if(isDefined(level.var_335dfc6416ea94c8)) {
    iprintln("storage encounter complete!");
    ai_spawn_director::function_c0dbeea93ba5e2fe(level.var_335dfc6416ea94c8);
  }

  if(!utility::flag("flag_packing_enemies_spawned")) {
    level notify(#"hash_decdb9ca26e79f98");
  }
}

function function_9787f08d635d9f54() {
  level utility::flag_wait("flag_storage_combat_done");
  level namespace_bb2bd5f5af696f59::function_447cca15d94042e6();

  if(utility::flag("robotic_lines_disabled")) {
    return;
  }

  if(utility::flag("console_01_pressed") || utility::flag("console_02_pressed")) {
    level thread namespace_bb2bd5f5af696f59::function_6566e4486291d150();
    return;
  }

  level thread namespace_bb2bd5f5af696f59::function_7cfb4a8c72a9f394();
}

function function_9976258fc26d4e93(requestid, activity_instance, agent) {
  level utility::flag_set("flag_storage_enemies_spawned");
}

function function_e7a037d75c40b5a7(requestid, userdata, wavenumber) {
  if(!utility::flag("flag_remove_badplaces")) {
    return false;
  }

  if(utility::flag("left_scene_stopped") && utility::flag("right_scene_stopped")) {
    return false;
  }

  return true;
}

function storage_kill_progress_tracker(requestid, activity_instance, agent) {
  level.var_1853c54b5d106256 = utility::array_removedead_or_dying(level.var_1853c54b5d106256);

  if(level.var_1853c54b5d106256.size <= 5 && utility::flag("robotic_lines_disabled")) {
    iprintln("enemies retreat / rush player");

    foreach(guy in level.var_1853c54b5d106256) {
      guy function_fa32376aaa88a7a2(guy.origin, 2000);
      a_players = ob_story_mission_utils::function_5d03384bb6625b2e();
      a_players = sortbydistance(a_players, guy.origin);

      if(a_players.size > 0) {
        guy cleargoalvolume();
        guy cleargoalentity();
        guy setgoalentity(a_players[0]);
        guy getenemyinfo(a_players[0]);
        guy forcethreatupdate();
      }

      guy namespace_e9f211e55bd34cf6::ai_nerf();
    }

    return;
  }

  if(level.var_1853c54b5d106256.size == 1) {
    clearmusicstate();
  }
}

function function_8bce9b0cec549dd0() {
  level.var_33eaab6779079cf8 = ai_spawn_director::array_spawn_targetname("storage_side_enemies");
  level.var_1853c54b5d106256 = arraycombine(level.var_33eaab6779079cf8, level.var_1853c54b5d106256);
}

function function_b13bcea077186c6f(requestid, activity_instance, agent) {
  level utility::flag_set("flag_storage_side_spawned");
}

function function_7bb86c4042d69a18(requestid, userdata, var_ed6db8a39c3296d8) {
  level utility::flag_set("flag_storage_side_combat_done");
}

function function_6ce469a1ac9f295e(requestid, instance, agent, ai_data) {
  if(isDefined(ai_data.script_noteworthy)) {
    switch (ai_data.script_noteworthy) {
      case #"hash_e3fdc2325e964a16":
        agent.var_88af750d8cd349c1 = 1;
        agent.forcenewenemyreaction = 1;
        interaction_common::function_c75f85a96a10a251(ai_data.interaction_id, &namespace_e9f211e55bd34cf6::function_8b236fd87f53b446);
        agent thread namespace_e9f211e55bd34cf6::function_afa9097075953144("storage_mainfloor");
        level.var_fe4a5a26c092d595 = agent;
        break;
      case #"hash_e3fdc1325e964883":
        agent.var_88af750d8cd349c1 = 1;
        agent.forcenewenemyreaction = 1;
        interaction_common::function_c75f85a96a10a251(ai_data.interaction_id, &namespace_e9f211e55bd34cf6::function_8b236fd87f53b446);
        agent thread namespace_e9f211e55bd34cf6::function_afa9097075953144("storage_mainfloor");
        level.var_fe4a5726c092cefc = agent;
        break;
      default:
        break;
    }
  }

  level.var_33eaab6779079cf8[level.var_33eaab6779079cf8.size] = agent;
}

function function_a8a5021af4501af4() {
  thread function_1e77c8b35e682285();
  thread function_e3b6d0d1548c70c8();
}

function function_1e77c8b35e682285() {
  level.scene_struct_lift_1 = utility::getStruct("scene_struct_lift_1", "targetname");
  level.scene_struct_lift_2 = utility::getStruct("scene_struct_lift_2", "targetname");
  level.scene_struct_lift_3 = utility::getStruct("scene_struct_lift_3", "targetname");
  level.scene_struct_lift_4 = utility::getStruct("scene_struct_lift_4", "targetname");
  level.scene_struct_lift_1 thread scene::init(undefined, "shot_010", "scene_sat_cin_libra_storage_lift_grp1");
  level.scene_struct_lift_2 thread scene::init(undefined, "shot_010", "scene_sat_cin_libra_storage_lift_grp2");
  level.scene_struct_lift_3 thread scene::init(undefined, "shot_010", "scene_sat_cin_libra_storage_lift_grp3");
  level.scene_struct_lift_4 thread scene::init(undefined, "shot_010", "scene_sat_cin_libra_storage_lift_grp4");
  lift_crate1 = level.scene_struct_lift_1 scene::get_entity("lift_crate1");
  lift_crate2 = level.scene_struct_lift_2 scene::get_entity("lift_crate2");
  lift_crate3 = level.scene_struct_lift_3 scene::get_entity("lift_crate3");
  lift_crate4 = level.scene_struct_lift_4 scene::get_entity("lift_crate4");
  lift1 = level.scene_struct_lift_1 scene::get_entity("lift1");
  lift2 = level.scene_struct_lift_2 scene::get_entity("lift2");
  lift3 = level.scene_struct_lift_3 scene::get_entity("lift3");
  lift4 = level.scene_struct_lift_4 scene::get_entity("lift4");
  var_bb8422395641627d = [lift1, lift2, lift3, lift4, lift_crate1, lift_crate2, lift_crate3, lift_crate4];
  lift_crate1_clip = getEnt("lift_crate1_clip", "targetname");
  lift_crate2_clip = getEnt("lift_crate2_clip", "targetname");
  lift_crate3_clip = getEnt("lift_crate3_clip", "targetname");
  lift_crate4_clip = getEnt("lift_crate4_clip", "targetname");
  lift1_clip = getEnt("lift1_clip", "targetname");
  lift2_clip = getEnt("lift2_clip", "targetname");
  lift3_clip = getEnt("lift3_clip", "targetname");
  lift4_clip = getEnt("lift4_clip", "targetname");
  var_6624d1361e1eb96f = [lift1_clip, lift2_clip, lift3_clip, lift4_clip];
  var_be0bed1431349b6b = [lift_crate1_clip, lift_crate2_clip, lift_crate3_clip, lift_crate4_clip];
  level.var_2e0766b4bf1f8763 = [lift1_clip, lift2_clip, lift3_clip, lift4_clip, lift_crate1_clip, lift_crate2_clip, lift_crate3_clip, lift_crate4_clip];
  waitframe();

  for(i = 0; i < var_bb8422395641627d.size; i++) {
    if(isDefined(var_bb8422395641627d[i])) {
      level.var_2e0766b4bf1f8763[i] linkTo(var_bb8422395641627d[i]);
    }
  }

  wait 0.5;

  if(isDefined(level.var_2e0766b4bf1f8763)) {
    foreach(clip in level.var_2e0766b4bf1f8763) {
      clip connectpaths();
    }
  }

  level.scene_struct_lift_1 thread function_44739b8962bc0524("scene_sat_cin_libra_storage_lift_grp1", lift1);
  level.scene_struct_lift_2 thread function_44739b8962bc0524("scene_sat_cin_libra_storage_lift_grp2", lift2);
  level.scene_struct_lift_3 thread function_44739b8962bc0524("scene_sat_cin_libra_storage_lift_grp3", lift3);
  level.scene_struct_lift_4 thread function_44739b8962bc0524("scene_sat_cin_libra_storage_lift_grp4", lift4);
  wait 7;

  if(isDefined(var_6624d1361e1eb96f)) {
    foreach(clip in var_6624d1361e1eb96f) {
      clip disconnectPaths();
    }
  }
}

function function_44739b8962bc0524(scene_name, var_986660a617abbab5) {
  scene::play(undefined, "shot_010", scene_name);
  ent = getEnt("test_model", "targetname");
  var_986660a617abbab5 scriptmodelclearanim();
  waitframe();
  var_986660a617abbab5 setModel("red::sat_storage_lift_bot_01_anim");
}

function function_e3b6d0d1548c70c8() {
  level.var_75dacee2337798ec = utility::getStruct("scene_storage_left_struct", "targetname");
  level.var_af192118978d72d9 = utility::getStruct("scene_storage_right_struct", "targetname");
  level.var_75dacee2337798ec thread scene::init(undefined, "loop", "scene_sat_cin_libra_storage_assembly_line_left");
  level.var_af192118978d72d9 thread scene::init(undefined, "loop", "scene_sat_cin_libra_storage_assembly_line_right");
  waitframe();
  crate1 = level.var_75dacee2337798ec scene::get_entity("crate1");
  crate2 = level.var_75dacee2337798ec scene::get_entity("crate2");
  crate3 = level.var_75dacee2337798ec scene::get_entity("crate3");
  crate4 = level.var_75dacee2337798ec scene::get_entity("crate4");
  crate5 = level.var_af192118978d72d9 scene::get_entity("crate5");
  crate6 = level.var_af192118978d72d9 scene::get_entity("crate6");
  crate7 = level.var_af192118978d72d9 scene::get_entity("crate7");
  crate8 = level.var_af192118978d72d9 scene::get_entity("crate8");
  var_b0c7e3b02b24de2f = [crate1, crate2, crate3, crate4, crate5, crate6, crate7, crate8];
  level.var_f4b7c43a8ef36331 = [crate1, crate2, crate3, crate4];
  level.var_e01b6e2b8d3c6e92 = [crate5, crate6, crate7, crate8];
  crate1_clip = getEnt("crate1_clip", "targetname");
  crate2_clip = getEnt("crate2_clip", "targetname");
  crate3_clip = getEnt("crate3_clip", "targetname");
  crate4_clip = getEnt("crate4_clip", "targetname");
  crate5_clip = getEnt("crate5_clip", "targetname");
  crate6_clip = getEnt("crate6_clip", "targetname");
  crate7_clip = getEnt("crate7_clip", "targetname");
  crate8_clip = getEnt("crate8_clip", "targetname");
  roomba_crate_clips_left = getEntArray("roomba_crate_clips_left", "script_noteworthy");
  roomba_crate_clips_right = getEntArray("roomba_crate_clips_right", "script_noteworthy");
  waitframe();
  level.var_e9273f097f3261d9 = [crate1_clip, crate2_clip, crate3_clip, crate4_clip, crate5_clip, crate6_clip, crate7_clip, crate8_clip];

  for(i = 0; i < var_b0c7e3b02b24de2f.size; i++) {
    if(isDefined(var_b0c7e3b02b24de2f[i])) {
      level.var_e9273f097f3261d9[i] linkTo(var_b0c7e3b02b24de2f[i]);
    }
  }

  if(isDefined(var_b0c7e3b02b24de2f)) {
    foreach(crate in var_b0c7e3b02b24de2f) {
      crate.var_9ef806c07871e07a = snd::play("veh_roomba_move_lp", crate);
      crate.var_5459894ffd4a9c21 = 1;
    }
  }

  if(isDefined(roomba_crate_clips_left)) {
    foreach(clip in roomba_crate_clips_left) {
      clip thread function_18d673daa0385f11("flag_stop_crates_left", "left_scene_stopped");
    }
  }

  if(isDefined(roomba_crate_clips_right)) {
    foreach(clip in roomba_crate_clips_right) {
      clip thread function_18d673daa0385f11("flag_stop_crates_right", "right_scene_stopped");
    }
  }

  waitframe();
  level.var_75dacee2337798ec thread scene::play(level.var_f4b7c43a8ef36331, "loop", "scene_sat_cin_libra_storage_assembly_line_left");
  level.var_af192118978d72d9 thread scene::play(level.var_e01b6e2b8d3c6e92, "loop", "scene_sat_cin_libra_storage_assembly_line_right");

  foreach(crate in var_b0c7e3b02b24de2f) {
    crate function_49a2b2cb749ba96f();
  }

  thread function_44217efa15e6743d();
  thread function_2235fb17a3270b53();
  thread function_782e4edc523f8934(level.var_75dacee2337798ec, level.var_f4b7c43a8ef36331, "flag_stop_crates_left", "left_scene_stopped");
  thread function_782e4edc523f8934(level.var_af192118978d72d9, level.var_e01b6e2b8d3c6e92, "flag_stop_crates_right", "right_scene_stopped");
  utility::flag_wait("robotic_lines_disabled");

  foreach(crate in var_b0c7e3b02b24de2f) {
    crate function_8c9c2e71727d1653();

    if(isDefined(crate.var_5459894ffd4a9c21) && crate.var_5459894ffd4a9c21) {
      if(isDefined(crate.var_9ef806c07871e07a)) {
        snd::stop(crate.var_9ef806c07871e07a);
        crate.var_9ef806c07871e07a = undefined;
      }

      crate.var_5459894ffd4a9c21 = 0;
    }
  }

  level notify(#"hash_b596e79aaad2f4cb");
}

function function_782e4edc523f8934(scene, crates, flag, var_a82b9de583c7d59d) {
  while(!level utility::flag("robotic_lines_disabled")) {
    if(utility::flag(flag)) {
      scene scene::pause(1);
      level notify(#"hash_9b8238c91d4f937d");

      foreach(crate in crates) {
        crate function_8c9c2e71727d1653();
      }

      while(utility::flag(flag)) {
        wait 0.1;
      }

      if(!utility::flag(var_a82b9de583c7d59d)) {
        scene scene::pause(0);

        foreach(crate in crates) {
          crate function_49a2b2cb749ba96f();
        }
      }
    }

    waitframe();
  }
}

function function_49a2b2cb749ba96f() {
  crate = self;
  crate setModel(%"green_on::xcomp_sat_storage_lift_bot_platform_crate");
  playFXOnTag(utility::getfx("vfx_sat_storage_lift_bot_platform"), crate, "tag_origin");
  crate namespace_e9f211e55bd34cf6::function_889f3afecd07ea9e();
  crate thread function_cdaa595749a058a1(1);
}

function function_8c9c2e71727d1653() {
  crate = self;
  crate setModel(%"red_on::xcomp_sat_storage_lift_bot_platform_crate");
  killfxontag(utility::getfx("vfx_sat_storage_lift_bot_platform"), crate, "tag_origin");
  crate namespace_e9f211e55bd34cf6::function_2cf134e9431eceeb();
  crate thread function_cdaa595749a058a1(0);
}

function function_cdaa595749a058a1(moving) {
  if(!isDefined(self)) {
    return;
  }

  if(moving) {
    if(!self.var_5459894ffd4a9c21) {
      self.var_9ef806c07871e07a = snd::play("veh_roomba_move_lp", self);
      snd::play("veh_roomba_start", self);
      self.var_5459894ffd4a9c21 = 1;
    }

    return;
  }

  if(isDefined(self.var_5459894ffd4a9c21) && self.var_5459894ffd4a9c21) {
    if(isDefined(self.var_9ef806c07871e07a)) {
      snd::stop(self.var_9ef806c07871e07a);
      self.var_9ef806c07871e07a = undefined;
    }

    snd::play("veh_roomba_stop", self);
    self.var_5459894ffd4a9c21 = 0;
  }
}

function function_2235fb17a3270b53() {
  level endon(#"hash_b596e79aaad2f4cb");
  level.var_e36f5908956e8c87 = (724, -2085, 1873);

  if(utility::flag("flag_stop_crates")) {
    utility::flag_waitopen("flag_stop_crates");
    snd::play("evt_assembly_line_start", level.var_e36f5908956e8c87);
  }

  while(!level utility::flag("robotic_lines_disabled")) {
    utility::flag_wait("flag_stop_crates");
    snd::play("evt_assembly_line_shutdown", level.var_e36f5908956e8c87);
    utility::flag_waitopen("flag_stop_crates");
    snd::play("evt_assembly_line_start", level.var_e36f5908956e8c87);
  }
}

function function_18d673daa0385f11(flag, flag2) {
  crate = getEnt(self.target, "targetname");

  while(!level utility::flag(flag2)) {
    if(utility::flag(flag)) {
      self disconnectPaths();

      while(utility::flag(flag)) {
        wait 0.1;
      }

      self connectpaths();
    }

    waitframe();
  }

  self disconnectPaths();
}

function function_44217efa15e6743d() {
  waitframe();
  hatch01_top = level.var_75dacee2337798ec scene::get_entity("hatch01_top");
  hatch01_bottom = level.var_75dacee2337798ec scene::get_entity("hatch01_bottom");
  hatch02_top = level.var_75dacee2337798ec scene::get_entity("hatch02_top");
  hatch02_bottom = level.var_75dacee2337798ec scene::get_entity("hatch02_bottom");
  hatch05_top = level.var_af192118978d72d9 scene::get_entity("hatch05_top");
  hatch05_bottom = level.var_af192118978d72d9 scene::get_entity("hatch05_bottom");
  hatch06_top = level.var_af192118978d72d9 scene::get_entity("hatch06_top");
  hatch06_bottom = level.var_af192118978d72d9 scene::get_entity("hatch06_bottom");
  var_e887c4e5ec087698 = [hatch01_top, hatch01_bottom, hatch02_top, hatch02_bottom, hatch05_top, hatch05_bottom, hatch06_top, hatch06_bottom];
  var_9649d7949d87585 = [hatch01_top, hatch01_bottom, hatch06_top, hatch06_bottom];
  var_4e75eb8c5788cd49 = [hatch01_bottom, hatch06_bottom];
  var_635a9da9e0fb1f49 = [hatch01_top, hatch06_top];
  var_c58c99e800d63b0 = [hatch02_top, hatch02_bottom, hatch05_top, hatch05_bottom];
  var_1e03790815f2471c = [hatch02_bottom, hatch05_bottom];
  var_507477130d18ad1c = [hatch02_top, hatch05_top];
  hatch01_top_clip = getEnt("hatch01_top_clip", "targetname");
  hatch01_bottom_clip = getEnt("hatch01_bottom_clip", "targetname");
  hatch02_top_clip = getEnt("hatch02_top_clip", "targetname");
  hatch02_bottom_clip = getEnt("hatch02_bottom_clip", "targetname");
  hatch05_top_clip = getEnt("hatch05_top_clip", "targetname");
  hatch05_bottom_clip = getEnt("hatch05_bottom_clip", "targetname");
  hatch06_top_clip = getEnt("hatch06_top_clip", "targetname");
  hatch06_bottom_clip = getEnt("hatch06_bottom_clip", "targetname");
  var_312fe3020f3dbc11 = [hatch01_top_clip, hatch01_bottom_clip, hatch06_top_clip, hatch06_bottom_clip];
  var_11d7583ea71cf44 = [hatch02_top_clip, hatch02_bottom_clip, hatch05_top_clip, hatch05_bottom_clip];
  clips = [hatch01_top_clip, hatch01_bottom_clip, hatch02_top_clip, hatch02_bottom_clip, hatch05_top_clip, hatch05_bottom_clip, hatch06_top_clip, hatch06_bottom_clip];

  for(i = 0; i < var_e887c4e5ec087698.size; i++) {
    if(isDefined(var_e887c4e5ec087698[i])) {
      clips[i] linkTo(var_e887c4e5ec087698[i]);
    }
  }

  thread function_2ab2675de73c221a("right01", "right_hatch_open", var_9649d7949d87585, var_312fe3020f3dbc11, var_4e75eb8c5788cd49, var_635a9da9e0fb1f49);
  thread function_2ab2675de73c221a("left01", "left_hatch_open", var_c58c99e800d63b0, var_11d7583ea71cf44, var_1e03790815f2471c, var_507477130d18ad1c);
  thread function_51d804edf163a4();
}

function function_51d804edf163a4() {
  hatch01_top = level.var_75dacee2337798ec scene::get_entity("hatch01_top");
  hatch02_top = level.var_75dacee2337798ec scene::get_entity("hatch02_top");
  hatch05_top = level.var_af192118978d72d9 scene::get_entity("hatch05_top");
  hatch06_top = level.var_af192118978d72d9 scene::get_entity("hatch06_top");
  var_c147c0866d927874 = [hatch01_top, hatch02_top, hatch05_top, hatch06_top];

  foreach(hatch in var_c147c0866d927874) {
    if(isDefined(hatch)) {
      hatch thread function_6310e422955330c();
    }
  }
}

function function_6310e422955330c() {
  self endon(#"death");
  level endon(#"robotic_lines_disabled");
  hatch = self;
  hatch.var_d7a83cf285e9c233 = 0;
  hatch.var_9ef806c07871e07a = undefined;

  while(!level utility::flag("robotic_lines_disabled")) {
    hatch waittill(#"hatch_open_start");

    if(!utility::flag("flag_stop_crates")) {
      hatch thread function_36119d5b1f59ee3a();
    }

    hatch waittill(#"hatch_open_stop");
    hatch thread function_547fee40ce2b1fe2();
  }

  hatch thread function_547fee40ce2b1fe2();
}

function function_36119d5b1f59ee3a() {
  hatch = self;

  if(hatch.var_d7a83cf285e9c233) {
    return;
  }

  snd::play("evt_hatch_door_start", hatch);
  hatch.var_9ef806c07871e07a = snd::play("evt_hatch_door_move_lp", hatch);
  hatch.var_d7a83cf285e9c233 = 1;
  hatch thread function_a7154593106a69f4();
}

function function_547fee40ce2b1fe2() {
  hatch = self;
  hatch.var_67894f739c0c96dd = 1;

  if(!hatch.var_d7a83cf285e9c233) {
    return;
  }

  if(isDefined(hatch.var_9ef806c07871e07a)) {
    snd::stop(hatch.var_9ef806c07871e07a);
    hatch.var_9ef806c07871e07a = undefined;
  }

  snd::play("evt_hatch_door_stop", hatch);
  hatch.var_d7a83cf285e9c233 = 0;
}

function function_a7154593106a69f4() {
  hatch = self;
  hatch endon(#"death");
  level endon(#"robotic_lines_disabled");
  hatch.var_67894f739c0c96dd = 0;

  while(!hatch.var_67894f739c0c96dd && hatch.var_d7a83cf285e9c233) {
    utility::flag_wait("flag_stop_crates");

    if(hatch.var_67894f739c0c96dd || !hatch.var_d7a83cf285e9c233) {
      break;
    }

    if(isDefined(hatch.var_9ef806c07871e07a)) {
      snd::stop(hatch.var_9ef806c07871e07a);
      hatch.var_9ef806c07871e07a = undefined;
    }

    snd::play("evt_hatch_door_stop", hatch);
    hatch.var_d7a83cf285e9c233 = 0;
    utility::flag_waitopen("flag_stop_crates");

    if(!hatch.var_67894f739c0c96dd) {
      snd::play("evt_hatch_door_start", hatch);
      hatch.var_9ef806c07871e07a = snd::play("evt_hatch_door_move_lp", hatch);
      hatch.var_d7a83cf285e9c233 = 1;
    }
  }

  if(isDefined(hatch.var_9ef806c07871e07a)) {
    snd::stop(hatch.var_9ef806c07871e07a);
    hatch.var_9ef806c07871e07a = undefined;
  }
}

function function_c550d9f54817ac5b(var_aedecba58cd3e7a6, time) {
  if(isDefined(var_aedecba58cd3e7a6 && time)) {
    snd::play("evt_hatch_door_start", var_aedecba58cd3e7a6);

    if(time > 0.5) {
      snd::play("evt_hatch_door_button_move_lp", var_aedecba58cd3e7a6);
    }

    wait time;
    snd::play("evt_hatch_door_stop", var_aedecba58cd3e7a6);
  }
}

function function_2ab2675de73c221a(struct, flag, var_2c406cf0a7ddda62, var_f804b7f816dd7586, var_7b32135772be70b3, var_97bd89e170e282b3) {
  var_d00dbbc103aab24 = 38;
  var_4ab0bcd9731f01b8 = 1098;
  var_e1fee19f7ac6f3b8 = 1174;
  function_95f04ed1142be1f5(struct, flag, &"sat_ob_story_missions/interact_open");
  utility::flag_wait(flag);

  foreach(hatch in var_2c406cf0a7ddda62) {
    if(isDefined(hatch)) {
      origin = hatch.origin;
      angles = hatch.angles;
      hatch stopanimScripted();
      hatch moveTo(origin, 1);
      hatch rotateTo(angles, 1);
    }
  }

  foreach(hatch in var_7b32135772be70b3) {
    if(isDefined(hatch)) {
      var_aedecba58cd3e7a6 = hatch.origin;
      distance = abs(hatch.origin[2] - var_4ab0bcd9731f01b8);
      time = distance / var_d00dbbc103aab24;
      hatch moveTo((var_aedecba58cd3e7a6[0], var_aedecba58cd3e7a6[1], var_4ab0bcd9731f01b8), time);
    }
  }

  foreach(hatch in var_97bd89e170e282b3) {
    if(isDefined(hatch)) {
      var_aedecba58cd3e7a6 = hatch.origin;
      distance = abs(hatch.origin[2] - var_e1fee19f7ac6f3b8);
      time = distance / var_d00dbbc103aab24;
      thread function_c550d9f54817ac5b(var_aedecba58cd3e7a6, time);
      hatch moveTo((var_aedecba58cd3e7a6[0], var_aedecba58cd3e7a6[1], var_e1fee19f7ac6f3b8), time);
    }
  }

  wait 1;

  foreach(clip in var_f804b7f816dd7586) {
    if(isDefined(clip)) {
      clip connectpaths();
      clip delete();
    }
  }
}

function function_95f04ed1142be1f5(var_a2f7edd82bd14ea8, flag_name, var_81916649a7b1af22 = &"sat_ob_story_missions/interact_open", radius = 64, displayrange = 128, displayfov = 360, usefov = 45) {
  button = utility::getStruct(var_a2f7edd82bd14ea8, "targetname");
  button2 = utility::getStruct(button.target, "targetname");
  button.scriptable = getentitylessscriptablearray(button.target, "targetname");
  button2.scriptable = getentitylessscriptablearray(button2.target, "targetname");
  button.interact = interaction::register_interact(button.origin, radius, &function_b989613ca546ef0, var_81916649a7b1af22, undefined, undefined, undefined, "HINT_BUTTON");
  button.interact.flag_name = flag_name;
  button.interact.var_1883dbcec9f5c5cc = self;
  button.interact.var_537222aa563f699d = button2;
  button.interact sethintdisplayrange(displayrange);
  button.interact sethintdisplayfov(displayfov);
  button.interact setusefov(usefov);

  if(isDefined(button.scriptable[0])) {
    button.interact.scriptable = button.scriptable[0];
  }

  button2.interact = interaction::register_interact(button2.origin, radius, &function_b989613ca546ef0, var_81916649a7b1af22, undefined, undefined, undefined, "HINT_BUTTON");
  button2.interact.flag_name = flag_name;
  button2.interact.var_1883dbcec9f5c5cc = self;
  button2.interact.var_537222aa563f699d = button;
  button2.interact sethintdisplayrange(displayrange);
  button2.interact sethintdisplayfov(displayfov);
  button2.interact setusefov(usefov);

  if(isDefined(button2.scriptable[0])) {
    button2.interact.scriptable = button2.scriptable[0];
  }
}

function function_b989613ca546ef0(player) {
  if(isDefined(self.flag_name)) {
    utility::flag_set(self.flag_name);
  }

  if(isDefined(self.scriptable)) {
    self.scriptable setscriptablepartstate("door_lock", "locked");
  }

  if(isDefined(self.var_537222aa563f699d) && isDefined(self.var_537222aa563f699d.interact)) {
    self.var_537222aa563f699d.interact makeunusable();

    if(isDefined(self.var_537222aa563f699d.interact.scriptable)) {
      self.var_537222aa563f699d.interact.scriptable setscriptablepartstate("door_lock", "locked");
    }
  }

  self makeunusable();
}

function function_deab9df2cb498633() {
  if(utility::flag("console_01_pressed")) {
    utility::flag_set("left_hatch_open");
  }

  if(utility::flag("console_02_pressed")) {
    utility::flag_set("right_hatch_open");
  }

  var_9f21b4a305ba424c = getEntArray("storage_console", "targetname");

  if(var_9f21b4a305ba424c.size < 1) {
    return;
  }

  structname = "storage_console_struct_01";

  if(!isDefined(level.var_cd8a4ecd14a2685e) && utility::flag("console_02_pressed") || level.var_cd8a4ecd14a2685e == "storage_console_struct_01") {
    structname = "storage_console_struct_02";
  }

  level.var_cd8a4ecd14a2685e = structname;
  console_button = utility::getStruct(structname, "targetname");
  var_9f21b4a305ba424c = sortbydistance(var_9f21b4a305ba424c, console_button.origin);
  var_e3bda63127833f5d = var_9f21b4a305ba424c[0];
  namespace_e9f211e55bd34cf6::function_bd1845bf5896dd1b(var_e3bda63127833f5d, "storage_off", "sat_libra_electronics_server_console_standing_01b");
  utility::delaythread(0.2, &namespace_e9f211e55bd34cf6::function_4003e4e7ea24dd2b, "storage_off", 0);
}

function function_5975003871527458() {
  analysis_to_storage_door = getEnt("analysis_to_storage_door", #script_noteworthy);

  if(isDefined(analysis_to_storage_door)) {
    analysis_to_storage_door thread scriptable_door_utility::function_9e6f32944120e733();
  }
}