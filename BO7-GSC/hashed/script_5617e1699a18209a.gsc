/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5617e1699a18209a.gsc
**********************************************/

#using script_148f412c569f3293;
#using script_169d47bdecd29782;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\ob\jailbreak_machine.gsc;
#using script_2a9058c1321cd25d;
#using script_2ac9beb1e2a3768f;
#using script_33603468db56cdce;
#using script_4d6ddd547bcd9399;
#using script_56e2519a4d33f9a2;
#using scripts\mp\objective_marker_bundle_helper_mp.gsc;
#using script_5ee6e4822826d120;
#using script_636bd827a012af12;
#using script_6cb474d53fa1382c;
#using script_72c560c01b74f3db;
#using script_74256c1eb0dd700f;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\puzzles\connection_puzzle;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\mp\emp_debuff;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_libra\mp_sat_ob_libra_audio;
#using scripts\mp\objidpoolmanager;

#namespace namespace_6334eb96c2d6266a;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_a8bd3cae38c97d3", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LIBRA_ARMORY_PREPARE";
  activity_common::registeractivitytype("OB_LIBRA_ARMORY_PREPARE", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_ARMORY_PREPARE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_ARMORY_PREPARE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_ARMORY_PREPARE", 3, &function_d4acef179eb9f9b2);
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance setup();
  }

  level thread function_26d4345393086bd3();
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function function_26d4345393086bd3() {
  utility::flag_wait("scriptables_ready");
  scriptables = getentitylessscriptablearray("jbm_scriptable", "script_noteworthy");
  scriptables[0] jailbreak_machine::init(0, 4, 1);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  activity_instance function_b23ef1bc4382e208();
  activity_instance_common::endactivity(self, 1);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_92a18d0f692a346b() {
  ob_story_mission_utils::function_689502f655e7322f("ob_libra_ambush_exit");
  level utility::flag_wait("flag_armory_entered");
  ob_story_mission_utils::function_689502f655e7322f("OB_LIBRA_ARMORY_PREPARE");
  level utility::flag_wait("flag_armory_to_processing_intro_played");
  ob_story_mission_utils::function_689502f655e7322f("ob_libra_armory_prepare_mech");
  level utility::flag_wait("flag_armory_to_processing_door_destroyed");
  ob_story_mission_utils::function_689502f655e7322f("ob_libra_armory_prepare_clean_up");
  level utility::flag_wait_all("flag_armory_bots_dead", "flag_all_scene_guild_bots_dead", "flag_armory_juggerbot_dead");
  ob_story_mission_utils::function_689502f655e7322f("ob_libra_ambush_exit");
  level utility::flag_wait("flag_lab_door_01_opened");
  ob_story_mission_utils::function_689502f655e7322f("ob_libra_armory_prepare_clean_up");
  level utility::flag_wait("flag_pre_processing_dead");
  ob_story_mission_utils::function_689502f655e7322f("ob_libra_ambush_exit");
}

function function_7b253d2a921e4cbd() {}

function setup() {
  level utility::flag_set("flag_ambush_exit_tunnel_vo_done");
  level thread function_bb859a32890e1ebe();
}

function function_b23ef1bc4382e208() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  level utility::flag_set("flag_armory_prepare_begin");
  thread function_92a18d0f692a346b();
  function_f6fcff145d209ffa();
  mech_activation_button = utility::getStruct("armory_mech_laptop_interact_org", "targetname");
  mech_activation_button thread ob_story_mission_utils::function_e89ed2a08ce38bbf("mech_activation_button", level.var_9cfbdfc2d57e1de8);
  thread function_613bbd6ba86dfd42();
  thread namespace_e9f211e55bd34cf6::function_3404036aa1432445("processing_alt_door");
  thread function_36bdbd68c11a0cfb();
  level thread namespace_bb2bd5f5af696f59::function_14646ec283e84ffc();
  level thread function_b4b896a9b278c392();
  level thread armory_alarms();
  level thread namespace_bb2bd5f5af696f59::function_2ccb8eb3d3d3a28b();
  level.legs = getEntArray("armory_mech_legs", #targetname);

  foreach(base in level.legs) {
    base thread scene::play(base, "init", "scene_sat_cin_libra_armory_mech_activation");
    spawndata = spawnStruct();
    spawndata.origin = base gettagorigin("tag_turret_attach");
    spawndata.angles = base gettagangles("tag_turret_attach");
    base.torso = vehicle::spawn(%"vehiclebundle:veh_libra_mech_turret", spawndata);
    base.torso.owner = level;
    base.torso setCanDamage(0);
    base.torso vehicle::godon();
    base.torso.empnotallowed = 1;
    base.torso function_d143ff6924adc05f(1, 0);
    base.torso linkTo(base, "tag_turret_attach", (0, 0, 0), (0, 0, 0));
    base.var_2625efdafde82b32 = getEntArray(base.target, #targetname);

    foreach(ent in base.var_2625efdafde82b32) {
      if(ent.script_noteworthy == "mech_torso_clip") {
        base.torso.clip = ent;
        base.torso.clip linkTo(base.torso, "tag_turret", (0, 0, 0), (0, 0, 0));
      }
    }

    thread function_8e7af61518a4536d(base);
  }

  thread mech_activation_button();
  thread function_af56284789ffd88b();
  level.var_54e76d1f84e1af0b = utility::getStructArray("armory_destruction_target");
  thread function_f6a0d814c62e2c44();
  trigger = getEnt("processing_main_door", #script_noteworthy);

  if(isDefined(trigger)) {
    trigger thread scriptable_door_utility::function_9e6f32944120e733();
  }

  utility::flag_wait("flag_mech_activation_hack_completed");
  mech_activation_button thread ob_story_mission_utils::function_b0619f8519b7f826();
  level utility::flag_wait("flag_armory_to_processing_door_destroyed");

  foreach(player in level.players) {
    function_d4daec94abe37b46(player);

    if(isDefined(player.var_b0ccc9c433c21c9d)) {
      objective_delete(player.var_b0ccc9c433c21c9d);
    }
  }

  level.armory_juggerbot = ai_spawn_director::spawn_targetname("armory_juggerbot", 1);

  if(!isarray(level.armory_juggerbot) && isalive(level.armory_juggerbot)) {
    level.armory_juggerbot.team = "team_hundred_ninety";
    level.armory_juggerbot thread function_dbb67e65eabcec5c();
  } else {
    utility::flag_set("flag_armory_juggerbot_dead");
  }

  level utility::flag_wait_all("flag_armory_bots_dead", "flag_all_scene_guild_bots_dead", "flag_armory_juggerbot_dead");
  activateworldevent("VFX_Libra_Labs_Calm_Ambient");
  level thread namespace_bb2bd5f5af696f59::function_a6682224fd0b0585();
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "lab_door_01_waypoint_org", undefined, "lab_door_01_waypoint_org_waypoint_done", undefined, undefined, 1, undefined, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
  level thread namespace_e9f211e55bd34cf6::function_776ea74dd9e92d46("flag_lab_door_01_opened", "lab_door_01_waypoint_org");
  level utility::flag_wait("flag_lab_door_01_opened");
  level.var_7c60caafb0bb3790 = utility::getStruct("tag_align_processing_center");
  level.var_7c60caafb0bb3790 scene::add_spawn_function(&namespace_e9f211e55bd34cf6::function_f6e6a22d6746d658, "fiftyfifty");
  level.var_7c60caafb0bb3790 scene::add_spawn_function(&namespace_e9f211e55bd34cf6::function_f6e6a22d6746d658, "enemy01");
  level.var_7c60caafb0bb3790 scene::pre_stream(undefined, undefined, -1, "scene_sat_cin_libra_processing_center");
  level thread namespace_eee6457f670d8545::function_fea33e63d0f156d1();
  level thread namespace_bb2bd5f5af696f59::function_da4d5cd12fc53798();
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "processing_waypoint_org", undefined, "processing_waypoint_org_waypoint_done", undefined, undefined, 1);
  level thread namespace_e9f211e55bd34cf6::function_776ea74dd9e92d46("flag_pre_processing_dead", "processing_waypoint_org");
  level utility::flag_wait("flag_pre_processing_dead");
}

function function_dbb67e65eabcec5c() {
  self endon(#"death");
  scene = utility::getStruct("armory_juggerbot_intro");

  if(isDefined(scene)) {
    scene scene::play(level.armory_juggerbot);
    juggerbot_start_goal = utility::getStruct("juggerbot_start_goal");
    level.armory_juggerbot thread namespace_56c17948148b183f::go_to_node(juggerbot_start_goal);
    var_e4f525a078f46487 = getnoentvolumearray("armory_large_gv", #targetname)[0];
    level.armory_juggerbot thread function_aecd4b35fc2b4e63(var_e4f525a078f46487, "flag_armory_to_processing_door_passed");
  }
}

function function_613bbd6ba86dfd42() {
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_weapon_armory", "flag_igc_processing_done", 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("s_equip_armory", "flag_igc_processing_done", 1);
  thread ob_story_mission_utils::function_e6799e9a19df2365("s_supply_cache_libra_armory");
  var_ddf418d05908b2d6 = utility::getStruct("armory_ability_struct", "targetname");

  if(isDefined(var_ddf418d05908b2d6)) {
    thread namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(var_ddf418d05908b2d6.origin, "super_grappling_hook_sm", "super_portal_summon", #"tactical");
  }
}

function function_f6a0d814c62e2c44() {
  namespace_e9f211e55bd34cf6::function_c58a10af89e58f3f("armory_to_processing_door_interact", "flag_armory_to_processing_button_interacted", &"sat_ob_story_missions/interact_unlock");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "armory_to_processing_door_interact", undefined, "armory_to_processing_door_interact_waypoint_done", undefined, undefined, 1, undefined, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
  level thread namespace_e9f211e55bd34cf6::function_776ea74dd9e92d46("flag_armory_to_processing_button_interacted", "armory_to_processing_door_interact");
  level utility::flag_wait("flag_armory_to_processing_button_interacted");
  armory_to_processing_door_interact = utility::getStruct("armory_to_processing_door_interact");
  playsoundatpos(armory_to_processing_door_interact.origin, "fly_hyd_hatch_locked");
  wait 0.3;
  level thread namespace_bb2bd5f5af696f59::function_c51fdb5e5b9750f7(armory_to_processing_door_interact.origin);
  namespace_bb2bd5f5af696f59::function_ea2ffbd3d036e273();
}

function function_8128dc145e73f4c1() {
  if(level utility::flag("flag_mech_activation_hack_completed")) {
    return;
  }

  level utility::flag_clear("flag_mech_activation_puzzle_active");
  level.mech_activation_button = utility::getStruct("armory_mech_laptop_interact_org", "targetname");
  level.mech_activation_button.interact = interaction::register_interact(level.mech_activation_button.origin, 64, &function_48e939a854311eed, &"sat_ob_story_missions/interact_hack", undefined, undefined, undefined, "HINT_BUTTON");
  level.mech_activation_button.var_1883dbcec9f5c5cc = self;
  level.current_activity thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "armory_mech_laptop_interact_org", undefined, "armory_mech_laptop_interact_org_waypoint_done", undefined, undefined, 1, undefined, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
}

function mech_activation_button() {
  level utility::flag_wait("flag_armory_to_processing_intro_played");
  thread function_8128dc145e73f4c1();
}

function function_48e939a854311eed(player) {
  thread function_be19e56410df00f1(player);
}

function function_be19e56410df00f1(player) {
  if(level utility::flag("flag_mech_activation_puzzle_active") || level utility::flag("flag_mech_activation_hack_completed") || !player val::get("allow_connection_puzzle")) {
    return;
  }

  var_9f21b4a305ba424c = getscriptablearray("mech_activate_console", "targetname");
  level utility::flag_set("flag_mech_activation_puzzle_active");
  player thread namespace_275c1ca75ab16d5::function_d014452496a2e975();
  self delete();
  namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d("armory_mech_laptop_interact_org");
  var_1a2f8e3da9a7f8e2 = getdvarint(@ "hash_381b0cc00993bf9b", 0);

  if(var_1a2f8e3da9a7f8e2 != 0 || isautopilot(player)) {
    finished = "ConnectionPuzzleCompleted";
    wait 2;
  } else {
    player namespace_e9f211e55bd34cf6::function_7b150d2dee852092("mech_terminal_interact");

    if(player connection_puzzle::open(level.var_9cfbdfc2d57e1de8, "armory_puzzle")) {
      foreach(spectator in level.players) {
        if(spectator != player) {
          spectator thread connection_puzzle::open(level.var_9cfbdfc2d57e1de8, "armory_puzzle", 1);
        }
      }

      foreach(var_190f59357d8260f7 in var_9f21b4a305ba424c) {
        var_190f59357d8260f7 setscriptablepartstate(#"base", #"rtt3");
      }

      finished = player utility::waittill_any_return("ConnectionPuzzleClosed", "ConnectionPuzzleCompleted", "death_or_disconnect");

      foreach(p in level.players) {
        if(p != player) {
          p connection_puzzle::function_73502b96c5f19f68(level.var_9cfbdfc2d57e1de8, "armory_puzzle");
        }
      }
    }

    if(player) {
      player namespace_e9f211e55bd34cf6::function_d68eec31414afe2e("mech_terminal_interact");
    }
  }

  if(finished == "ConnectionPuzzleCompleted" || connection_puzzle::function_f0d5c9bf7a35bc2a(level.var_9cfbdfc2d57e1de8, "armory_puzzle")) {
    level utility::flag_set("flag_mech_activation_hack_completed");

    foreach(var_190f59357d8260f7 in var_9f21b4a305ba424c) {
      var_190f59357d8260f7 setscriptablepartstate(#"base", #"circuit_operational");
    }

    player connection_puzzle::close();
    thread function_ae9db9736235094f(player);
    return;
  }

  foreach(var_190f59357d8260f7 in var_9f21b4a305ba424c) {
    var_190f59357d8260f7 setscriptablepartstate(#"base", #"circuit_interrupted");
  }

  wait 0.5;
  level.mech_activation_button.var_1883dbcec9f5c5cc thread function_8128dc145e73f4c1();
}

function function_ae9db9736235094f(player) {
  level utility::flag_set("flag_armory_mech_activate_begin");
  thread namespace_275c1ca75ab16d5::function_365b0bd51dacb480();

  for(i = 0; i < level.legs.size; i++) {
    level.legs[i].torso thread namespace_275c1ca75ab16d5::function_b5eea268771eaafd();
  }

  wait 0.5;
  level thread namespace_bb2bd5f5af696f59::function_7d261949ca5c976c();
  wait 2.5;
  i = 0;
  level.var_4a67c7973069e850 = [];

  foreach(base in level.legs) {
    base thread function_a613b4ff63e59033(i);
    i++;
  }

  level utility::flag_wait_all_array(level.var_4a67c7973069e850);
  level utility::flag_set("flag_armory_mech_in_fire_position");
  level thread namespace_bb2bd5f5af696f59::function_9ed7156150dab322();
}

function function_a613b4ff63e59033(i) {
  base = self;
  base.var_34743ba366bbf48f = "flag_mech_activated" + string(i);
  level.var_4a67c7973069e850[level.var_4a67c7973069e850.size] = base.var_34743ba366bbf48f;
  wait i;
  base.torso thread namespace_275c1ca75ab16d5::function_e9aa80dabef66abd(i);
  base scene::add_scene_func("scene_sat_cin_libra_armory_mech_activation", &function_34743ba366bbf48f, "callback_done");
  base thread scene::play(base, "activate", "scene_sat_cin_libra_armory_mech_activation");
  wait 2;
  base setModel(%"lights::xcomp_veh_sat_mil_drone_biped_legs");
  base.torso setscriptablepartstate("mech_lights", "lights_on");
}

function function_34743ba366bbf48f() {
  level utility::flag_set(self.var_34743ba366bbf48f);
}

function function_8e7af61518a4536d(base) {
  base.var_ed92d3edd3eded9 = utility::getStruct(base.target);
  base.var_ed92d3edd3eded9.base = base;
  base.button = base.var_ed92d3edd3eded9;
  base.scene_struct = utility::getStruct(base.var_ed92d3edd3eded9.target);
  base.scene_struct.base = base;
  thread function_68b9a216fd575fc7(base, &"sat_ob_story_missions/interact_control", base.scene_struct);
}

function function_966630a9d8a006eb(mech) {
  namespace_e9f211e55bd34cf6::function_4761f7db1c5265f0();
  self usevehicle(mech.torso, 0);
  mech.torso.owner = self;
  mech.torso.teamfriendlyto = self.team;
  mech.torso setentityowner(self);
  mech.torso setotherent(self);
  mech.torso setvehicleteam(self.team);
  pbgpostfxbundlestart(self, %"cer_mp_gunship");
  self setclientomnvar("ui_remote_turrent_is_mech_state", 1);
  killstreak_utility::function_d546aaa588f088c3("remote_turret", "on");
  thread function_1ff4387d382d9b3(mech);
  self.var_f12969e76f45932e = snd::play("evt_armory_mech_control_lp", self);

  if(!level utility::flag("flag_armory_to_processing_door_destroyed")) {
    mech_door_obj_org = utility::getStruct("mech_door_obj_org");

    if(isDefined(mech_door_obj_org)) {
      self.var_b0ccc9c433c21c9d = objective_marker_bundle_helper_mp::mp_createobjectivemarkerfrombundlexhash(%"hash_54796e5f69270506");
      objidpoolmanager::objective_playermask_addshowplayer(self.var_b0ccc9c433c21c9d, self);
      objidpoolmanager::update_objective_position(self.var_b0ccc9c433c21c9d, mech_door_obj_org.origin);
    }
  }
}

function function_1ff4387d382d9b3(mech) {
  self endon(#"death_or_disconnect");
  mech endon(#"hash_60c11a1112f1aa90");
  last_angles = self getplayerangles();
  is_aiming = 0;

  while(true) {
    current_angles = self getplayerangles();

    if(distancesquared(current_angles, last_angles) > 0.25) {
      if(!is_aiming) {
        self.var_8eefe66c4e4c6423 = snd::play("evt_armory_console_mech_turret_move_lp", mech.torso);
        is_aiming = 1;
      }
    } else if(is_aiming) {
      if(isDefined(self.var_8eefe66c4e4c6423)) {
        snd::stop(self.var_8eefe66c4e4c6423);
        self.var_8eefe66c4e4c6423 = undefined;
      }

      is_aiming = 0;
    }

    last_angles = current_angles;
    waitframe();
  }
}

function function_68b9a216fd575fc7(base, var_81916649a7b1af22, var_bc540c557b889c01) {
  level utility::flag_wait("flag_armory_mech_in_fire_position");
  radius = 52;
  interact = interaction::register_interact(base.button.origin, radius, &function_5959d42cd8dd8edc, var_81916649a7b1af22, undefined, undefined, undefined, "HINT_BUTTON");
  interact sethintdisplayrange(100);
  interact sethintdisplayfov(360);
  interact setusefov(45);
  interact.var_1883dbcec9f5c5cc = self;
  interact.var_f3e4063c0610a758 = base.button.origin;
  interact.use_radius = radius;
  interact.var_bc540c557b889c01 = var_bc540c557b889c01;
  interact.mech = base.button.base;
  interact.struct_targetname = base.var_ed92d3edd3eded9.targetname;

  if(!isDefined(level.var_9aa249948cb5092d)) {
    level.var_9aa249948cb5092d = [];
  }

  level.var_9aa249948cb5092d[level.var_9aa249948cb5092d.size] = interact;

  foreach(player in level.players) {
    thread ob_story_mission_utils::function_56960723e6738b6c(undefined, interact.struct_targetname, undefined, interact.struct_targetname + "_waypoint_done", undefined, player, 0, 0, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
  }
}

function function_af56284789ffd88b() {
  armory_secret_door_interact = utility::getStruct("armory_secret_door_interact");
  radius = 64;
  level.armory_secret_door_interact = interaction::register_interact(armory_secret_door_interact.origin, radius, &function_7216c7eca8fed500, &"sat_ob_story_missions/interact_unlock");
  level.armory_secret_door_interact.var_1883dbcec9f5c5cc = self;
  level.armory_secret_door_interact.var_f3e4063c0610a758 = armory_secret_door_interact.origin;
  level.armory_secret_door_interact.use_radius = radius;
}

function function_7216c7eca8fed500(player) {
  level.armory_secret_door_interact endon(#"death");
  self makeunusable();
  armory_secret_door_interact = utility::getStruct("armory_secret_door_interact");
  playsoundatpos(armory_secret_door_interact.origin, "fly_hyd_hatch_locked");
  wait 0.3;
  level thread namespace_bb2bd5f5af696f59::function_c51fdb5e5b9750f7(level.armory_secret_door_interact.origin);
  wait 1.5;
  self makeusable();
  self setuserange(64);
  interaction::function_af52852574b123e1(&"sat_ob_story_missions/interact_unlock");
}

function function_5959d42cd8dd8edc(player) {
  if(utility::ent_flag("ent_flag_mech_in_use")) {
    return;
  }

  utility::ent_flag_set("ent_flag_mech_in_use");
  player utility::ent_flag_set("ent_flag_player_using_mech");

  if(!level utility::flag("flag_armory_to_processing_door_destroyed")) {
    foreach(var_5b41f39c89231fe1 in level.players) {
      if(isDefined(var_5b41f39c89231fe1 namespace_5e1dd1f448586556::function_c2eeb9e0ffc2533d(self.struct_targetname))) {
        level thread namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d(self.struct_targetname, var_5b41f39c89231fe1);
      }
    }

    function_d4daec94abe37b46(player);
  }

  self makeunusable();
  playsoundatpos(self.origin, "evt_armory_console_mech_enter_button");
  player playsoundtoplayer("evt_armory_console_mech_enter_foley", player);
  player val::set("mech_control_values", "allow_movement", 0);
  player val::set("mech_control_values", "crouch", 0);
  player val::set("mech_control_values", "prone", 0);
  player val::set("mech_control_values", "melee", 0);
  player val::set("mech_control_values", "offhand_primary_weapons", 0);
  player val::set("mech_control_values", "offhand_secondary_weapons", 0);
  player val::set("mech_control_values", "usability", 1);
  player val::set("mech_control_values", "killstreaks", 0);
  player val::set("mech_control_values", "weapon_switch", 0);
  player val::set("mech_control_values", "action_slot_weapon", 0);
  player val::set("mech_control_values", "armor", 0);
  player val::set("mech_control_values", "supers", 0);
  player val::set("mech_control_values", "damage", 0);
  player utility::delaythread(0.25, &function_15e96e84b0eea816, 1, 0.5);
  self.mech.scene_struct scene::play(player, "enter");
  self.mech.scene_struct thread scene::play(player, "idle");
  waitframe();
  level thread namespace_bb2bd5f5af696f59::function_c7ef0b4be5a7878b();
  player thread function_966630a9d8a006eb(self.mech);
  player thread function_2a5430eae567213a(self.mech);
  player thread function_3059ff79ba665501(self);
  player function_f06d8944c437e298(self.mech);
  self.mech notify(#"hash_60c11a1112f1aa90");
  thread function_26fc99099f08ed44(player);
  wait 0.5;

  if(!level utility::flag("start_processing")) {
    self makeusable();
    self setuserange(64);
    interaction::function_af52852574b123e1(&"sat_ob_story_missions/interact_control");
  }

  utility::ent_flag_clear("ent_flag_mech_in_use");

  if(isDefined(player)) {
    player utility::ent_flag_clear("ent_flag_player_using_mech");
  }

  if(!level utility::flag("flag_armory_to_processing_door_destroyed")) {
    function_d538011f34fe72dc();
  }
}

function function_15e96e84b0eea816(var_1d38d06d1b0dc98, duration) {
  self endon(#"death_or_disconnect");
  thread emp_debuff::play_emp_scramble(var_1d38d06d1b0dc98);
  wait duration;
  thread emp_debuff::stop_emp_scramble(var_1d38d06d1b0dc98);
}

function function_3059ff79ba665501(var_76f621aa9099d07b) {
  self endon(#"hash_cd8ff27f547cb17c");
  self waittill(#"death_or_disconnect");

  if(isDefined(var_76f621aa9099d07b)) {
    var_76f621aa9099d07b thread function_26fc99099f08ed44(self);
  }

  if(isDefined(self.var_8eefe66c4e4c6423)) {
    snd::stop(self.var_8eefe66c4e4c6423);
    self.var_8eefe66c4e4c6423 = undefined;
  }

  if(isDefined(self.var_f12969e76f45932e)) {
    snd::stop(self.var_f12969e76f45932e);
    self.var_8eefe66c4e4c6423 = undefined;
  }

  if(isDefined(var_76f621aa9099d07b)) {
    var_76f621aa9099d07b makeusable();
    var_76f621aa9099d07b setuserange(64);
    var_76f621aa9099d07b interaction::function_af52852574b123e1(&"sat_ob_story_missions/interact_control");
  }
}

function function_26fc99099f08ed44(player) {
  player endon(#"death_or_disconnect");

  if(isDefined(player)) {
    player notify(#"hash_cd8ff27f547cb17c");

    if(isDefined(player.var_b0ccc9c433c21c9d)) {
      objective_delete(player.var_b0ccc9c433c21c9d);
    }

    player function_d5f69d833fd73377();

    if(player isusingremoteturret()) {
      player leavevehicle();
    }

    player playsoundtoplayer("evt_armory_console_mech_exit_foley", player);

    if(isDefined(player.var_8eefe66c4e4c6423)) {
      snd::stop(player.var_8eefe66c4e4c6423);
      player.var_8eefe66c4e4c6423 = undefined;
    }

    if(isDefined(player.var_f12969e76f45932e)) {
      snd::stop(player.var_f12969e76f45932e);
      player.var_8eefe66c4e4c6423 = undefined;
    }

    pbgpostfxbundleend(player, %"cer_mp_gunship");
    player setclientomnvar("ui_remote_turrent_is_mech_state", 0);
    player killstreak_utility::function_d546aaa588f088c3("remote_turret", "off");

    if(!level utility::flag("start_processing")) {
      player thread function_15e96e84b0eea816(1, 0.25);
      self.mech.scene_struct scene::play(player, "exit");
    }

    player val::reset_all("mech_control_values");
  }
}

function function_d4daec94abe37b46(player) {
  foreach(interact in level.var_9aa249948cb5092d) {
    if(isDefined(player namespace_5e1dd1f448586556::function_c2eeb9e0ffc2533d(interact.struct_targetname))) {
      player.var_1ebe9a29cf4e8dbb[interact.struct_targetname] = 3;
      player.var_52f632411cc75d51[interact.struct_targetname] = undefined;
      player notify("cancel_waypoint_objective_handler" + interact.struct_targetname);
    }
  }
}

function function_d538011f34fe72dc() {
  foreach(player in level.players) {
    if(player utility::ent_flag("ent_flag_player_using_mech")) {
      continue;
    }

    foreach(interact in level.var_9aa249948cb5092d) {
      if(!interact utility::ent_flag("ent_flag_mech_in_use")) {
        if(!isDefined(player.var_1ebe9a29cf4e8dbb[interact.struct_targetname])) {
          level thread ob_story_mission_utils::function_56960723e6738b6c(undefined, interact.struct_targetname, undefined, interact.struct_targetname + "_waypoint_done", undefined, player, 0, 0, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
        }
      }
    }
  }
}

function function_2a5430eae567213a(mech) {
  self notify(#"hash_7920227453bc2460");
  self endon(#"hash_7920227453bc2460");
  self endon(#"death_or_disconnect");
  mech endon(#"hash_60c11a1112f1aa90");

  while(true) {
    actors = getaiarray();

    if(!isDefined(self.var_fdc85853d76d59cd)) {
      self.var_fdc85853d76d59cd = [];
    }

    foreach(actor in actors) {
      if(isalive(actor)) {
        if(arraycontains(self.var_fdc85853d76d59cd, actor) || actor.ignoreme) {
          continue;
        }

        if(actor.team == "team_hundred_ninety" || actor.team == "team_hundred_ninety_nine") {
          actor hudoutlineenableforclient(self, "outline_nodepth_red");
          self.var_fdc85853d76d59cd[self.var_fdc85853d76d59cd.size] = actor;
        }
      }
    }

    foreach(player in level.players) {
      if(arraycontains(self.var_fdc85853d76d59cd, player)) {
        continue;
      }

      player hudoutlineenableforclient(self, "outline_nodepth_blue");
      self.var_fdc85853d76d59cd[self.var_fdc85853d76d59cd.size] = player;
    }

    wait 0.1;
  }
}

function function_d5f69d833fd73377() {
  if(isDefined(self.var_fdc85853d76d59cd)) {
    foreach(var_19877914b1415bf3 in self.var_fdc85853d76d59cd) {
      if(isDefined(var_19877914b1415bf3)) {
        var_19877914b1415bf3 hudoutlinedisableforclient(self);
      }
    }

    self.var_fdc85853d76d59cd = undefined;
  }
}

function function_f06d8944c437e298(mech) {
  self endon(#"death_or_disconnect");
  wait 0.5;
  self notifyonplayercommand("exit", "+stance");
  self notifyonplayercommand("exit", "+movedown");
  self notifyonplayercommand("exit", "+prone");
  self notifyonplayercommand("exit", "+activate");
  self notifyonplayercommand("exit", "+usereload");
  self notifyonplayercommand("mech_fire_weapon", "+attack");
  self notifyonplayercommand("mech_fire_weapon", "+attack_akimbo_accessible");

  while(true) {
    msg = utility::waittill_any_return("exit", "mech_fire_weapon");

    if(msg == "mech_fire_weapon") {
      start = mech.torso gettagorigin("tag_camera");
      end = start + anglesToForward(self getplayerangles()) * 3000;
      end = trace::ray_trace(start, end, [mech, mech.torso, mech.torso.clip], undefined, 0, 1, 1);
      rocket = magicbullet(makeweapon("sat_mech_turret_rocket_fast"), mech.torso gettagorigin("tag_gunner2_flash") + anglesToForward(mech.torso gettagangles("tag_gunner2_flash")) * 25, mech.torso gettagorigin("tag_gunner2_flash") + anglesToForward(mech.torso gettagangles("tag_gunner2_flash")) * 100, self);
      rocket thread function_137212514f61a76f(end["position"], 0.05);
      rocket thread function_f9cab8594747de34();
      rocket thread namespace_275c1ca75ab16d5::function_b75198a735b395e5();
      playrumbleonposition("damage_med", start);
      self playrumbleonpositionforclient("defaultweapon_fire", self.origin);
      namespace_e9f211e55bd34cf6::function_18fee449c48ecd39(start);
      level utility::delaythread(0.5, &namespace_bb2bd5f5af696f59::function_b7502ce56d416d4d);
      wait 0.5;
      continue;
    }

    break;
  }

  if(isDefined(self)) {
    self notifyonplayercommandremove("exit", "+stance");
    self notifyonplayercommandremove("exit", "+movedown");
    self notifyonplayercommandremove("exit", "+prone");
    self notifyonplayercommandremove("exit", "+activate");
    self notifyonplayercommandremove("exit", "+usereload");
    self notifyonplayercommandremove("mech_fire_weapon", "+attack");
    self notifyonplayercommandremove("mech_fire_weapon", "+attack_akimbo_accessible");
  }
}

function function_137212514f61a76f(pos, delay) {
  self endon(#"death");
  wait delay;
  self missile_settargetpos(pos);
}

function function_f9cab8594747de34() {
  if(isDefined(level.var_54e76d1f84e1af0b)) {
    self waittill(#"death");
    missileorigin = self.origin;

    if(!isDefined(missileorigin)) {
      return;
    }

    foreach(struct in level.var_54e76d1f84e1af0b) {
      if(distancesquared(missileorigin, struct.origin) < 9216) {
        if(isDefined(struct.script_flag_set)) {
          level utility::flag_set(struct.script_flag_set);
        }

        if(isDefined(struct.script_fxid)) {
          utility::exploder(struct.script_fxid);
        }

        if(isDefined(struct.script_linkto)) {
          struct.linked_ents = struct utility::get_linked_ents();

          if(isDefined(struct.linked_ents)) {
            foreach(ent in struct.linked_ents) {
              if(ent.targetname == "door_trigger") {
                ent scriptable_door_utility::simple_unlock_door();
                level thread namespace_275c1ca75ab16d5::function_48b90f27dbfbf2e4(missileorigin);

                if(isDefined(ent.target)) {
                  var_67b5e77a17a06b9 = getentitylessscriptablearray(ent.target, "targetname", undefined, undefined, "door");

                  if(isDefined(var_67b5e77a17a06b9)) {
                    foreach(door in var_67b5e77a17a06b9) {
                      door setscriptablepartstate("door", "hidden");
                    }
                  }
                }

                if(ent.script_noteworthy == "armory_to_processing_door_trigger") {
                  level thread namespace_bb2bd5f5af696f59::function_7ff852a04609d104();
                } else if(ent.script_noteworthy == "armory_secret_door_trigger" || ent.script_noteworthy == "armory_entrance_door") {
                  if(isDefined(level.armory_secret_door_interact)) {
                    if(isDefined(level.armory_secret_door_interact.var_1883dbcec9f5c5cc)) {
                      level.armory_secret_door_interact.var_1883dbcec9f5c5cc ob_story_mission_utils::function_356faab252b1720a(level.armory_secret_door_interact.var_8029d4363972e15);
                    }

                    level.armory_secret_door_interact delete();
                  }

                  level thread namespace_bb2bd5f5af696f59::function_6aad990ac67655bc();
                }

                ent delete();
              }
            }
          }
        }
      }
    }
  }
}

function function_36bdbd68c11a0cfb() {
  utility::flag_wait("flag_armory_to_processing_door_destroyed");
  waitframe();
  level.var_1827b1d7ab4e0a63 = [];
  level.var_d473ba38732b62a9 = namespace_76de21d55cf80789::function_92b671064b0b1ce2("encounter_libra_armory", 1, 1, 1, 1);
  function_ef57f478f96b050c(level.var_d473ba38732b62a9, 1);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(level.var_d473ba38732b62a9, &function_342b1530062e8fc6);
  ai_spawn_director::function_71b3c575c1426546(level.var_d473ba38732b62a9, &function_f53301ed11c27767);
  ai_spawn_director::function_a49c35b72d6b6fea(level.var_d473ba38732b62a9, &function_f3b354fcf368cbe5);
  utility::flag_wait("flag_armory_enemies_spawned");
  utility::flag_wait("lab_flag1");
  level.var_43dab29e2279f72b = ai_spawn_director::array_spawn_targetname("pre_proc_grunts");

  if(isDefined(level.var_43dab29e2279f72b)) {
    foreach(agent in level.var_43dab29e2279f72b) {
      if(isalive(agent)) {
        agent.ignoreall = 1;
      }
    }
  }

  utility::flag_wait("flag_lab_door_01_opened");
  level thread namespace_275c1ca75ab16d5::function_3560b6b6768232bb();

  if(isDefined(level.var_43dab29e2279f72b)) {
    foreach(agent in level.var_43dab29e2279f72b) {
      if(isalive(agent)) {
        if(agent.script_noteworthy == "node_lab_guy") {
          agent thread function_345437b0e3e76192(randomintrange(220, 255));
        }

        agent.ignoreall = 0;
      }
    }
  }
}

function function_345437b0e3e76192(speed) {
  self endon(#"death");
  self aisetdesiredspeed(speed);
  self waittill(#"goal");
  self aiclearscriptdesiredspeed();
}

function function_f53301ed11c27767(requestid, instance, agent, ai_data) {
  level.var_1827b1d7ab4e0a63[level.var_1827b1d7ab4e0a63.size] = agent;
  guildbot_start_goal = utility::getStruct("guildbot_start_goal");
  agent thread namespace_56c17948148b183f::go_to_node(guildbot_start_goal);
  var_e4f525a078f46487 = getnoentvolumearray("armory_large_gv", #targetname)[0];
  agent thread function_aecd4b35fc2b4e63(var_e4f525a078f46487, "flag_armory_to_processing_door_passed");
}

function function_aecd4b35fc2b4e63(var_c98d6c6f587ca667, flag) {
  self endon(#"death");
  level utility::flag_wait(flag);

  if(var_c98d6c6f587ca667) {
    thread namespace_56c17948148b183f::go_to_node(var_c98d6c6f587ca667);
  }
}

function function_f3b354fcf368cbe5(requestid, userdata, var_ed6db8a39c3296d8) {
  level utility::flag_set("flag_armory_bots_dead");

  if(isDefined(level.var_d473ba38732b62a9)) {
    iprintln("armory encounter complete!");
    ai_spawn_director::function_c0dbeea93ba5e2fe(level.var_d473ba38732b62a9);
  }

  if(!utility::flag("flag_armory_enemies_spawned")) {
    level notify(#"hash_3b6db33337b8cf23");
  }
}

function function_342b1530062e8fc6(requestid, activity_instance, agent) {
  level utility::flag_set("flag_armory_enemies_spawned");
}

function function_b4b896a9b278c392() {
  if(!isDefined(level.var_c0ee7b6e1e1f71c6)) {
    level.var_c0ee7b6e1e1f71c6 = [];
  }

  level.var_c0ee7b6e1e1f71c6["armory_bots"] = [];
  namespace_e9f211e55bd34cf6::function_c8c6f25fb6f7f1d4("armory_guild_bot_ground_spawner_group_01", "flag_armory_to_processing_door_destroyed", 1, "flag_all_scene_guild_bots_dead", "armory_bots");

  if(level.players.size > 1) {
    namespace_e9f211e55bd34cf6::function_c8c6f25fb6f7f1d4("armory_guild_bot_wall_spawner_group_01", "flag_armory_to_processing_door_destroyed", 2, "flag_all_scene_guild_bots_dead", "armory_bots");
    namespace_e9f211e55bd34cf6::function_c8c6f25fb6f7f1d4("armory_guild_bot_wall_spawner_group_02", "flag_armory_to_processing_door_destroyed", 3, "flag_all_scene_guild_bots_dead", "armory_bots");
  }
}

function private function_f6fcff145d209ffa() {
  asset = hashcat(%"scriptedwidget:", "scripted_widget_connection_puzzle_3side_4player_sat_default");
  var_9f21b4a305ba424c = getscriptablearray("mech_activate_console", "targetname");

  foreach(var_190f59357d8260f7 in var_9f21b4a305ba424c) {
    var_190f59357d8260f7 setscriptablepartstate(#"base", #"circuit_interrupted");
  }

  connection_puzzle::function_63faa73f96ef8b00(asset, "libra_armory", "armory_puzzle", 1, "scripted_widget_connection_puzzle_3side_4player_sat_default_spectator");
  level.var_9cfbdfc2d57e1de8 = asset;
  thread function_2e122204a2a9f941();
  thread namespace_275c1ca75ab16d5::function_8ef60b68c8765c11();
}

function private function_2e122204a2a9f941() {
  level endon(#"death");

  while(true) {
    level waittill(#"ConnectionPuzzleCompleted", data);

    foreach(player in data.players) {
      player notify(#"ConnectionPuzzleCompleted");
    }
  }
}

function function_bb859a32890e1ebe() {
  ambush_exit_swim_door = getEnt("ambush_exit_swim_door", #script_noteworthy);

  if(isDefined(ambush_exit_swim_door)) {
    ambush_exit_swim_door thread scriptable_door_utility::function_9e6f32944120e733();
  }
}

function armory_alarms() {
  level utility::flag_wait("flag_armory_to_processing_door_destroyed");
  wait 2;
  level thread namespace_e9f211e55bd34cf6::function_32af1b5674a040bb("armory_alarms", "start_processing");
}