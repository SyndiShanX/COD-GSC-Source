/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_21c960ee62a74148.gsc
**********************************************/

#using script_148f412c569f3293;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_38b1fdddff7cdad3;
#using script_5ee6e4822826d120;
#using script_636bd827a012af12;
#using script_66878054d141dbc0;
#using script_6cb474d53fa1382c;
#using script_72c560c01b74f3db;
#using script_74256c1eb0dd700f;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_libra\mp_sat_ob_libra_audio;
#using scripts\mp\maps\mp_sat_ob_libra\mp_sat_ob_libra_lighting;

#namespace namespace_c39149bef9f95862;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_23a0d06d3b2b2f71", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LIBRA_INFIL_PACKING";
  activity_common::registeractivitytype("OB_LIBRA_INFIL_PACKING", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_INFIL_PACKING", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_INFIL_PACKING", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_INFIL_PACKING", 3, &function_d4acef179eb9f9b2);
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance start();
  }

  activity_instance function_92a18d0f692a346b();
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  activity_instance function_57d0abd80fb839cc();
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_92a18d0f692a346b() {
  ob_story_mission_utils::function_689502f655e7322f("ob_libra_infil_analysis_investigate");
}

function function_7b253d2a921e4cbd() {}

function start() {
  level thread function_3d7457c62e8fc707();
  level thread function_d9458092aa6676f2();
}

function function_57d0abd80fb839cc() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_weapon_libra_packing", "flag_igc_answers_done", 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("s_equip_packing", "flag_igc_answers_done", 1);
  thread ob_story_mission_utils::function_e6799e9a19df2365("s_supply_cache_libra_packing");
  var_ddf418d05908b2d6 = utility::getStruct("ability_struct_packing", "targetname");

  if(isDefined(var_ddf418d05908b2d6)) {
    thread namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(var_ddf418d05908b2d6.origin, "super_war_machine", "super_annihilator", #"default");
  }

  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "upper_packing_waypoint_org", undefined, "upper_packing_waypoint_org_waypoint_done", undefined, undefined, 1);
  level thread namespace_e9f211e55bd34cf6::function_776ea74dd9e92d46("flag_packing_intro_robotic_arms", "upper_packing_waypoint_org");
  level thread namespace_7a2ce45e3dff299a::function_7ba8f081958256f6(["flag_packing_robotic_arms_group_01_group_destroyed", "flag_packing_robotic_arms_group_02_group_destroyed", "flag_packing_robotic_arms_group_03_group_destroyed"], "flag_igc_answers_start", 256, 8, 4);
  level thread namespace_e9f211e55bd34cf6::function_6d686326777f3856("packing_robotic_module", "flag_igc_answers_start");
  level thread function_7494a5b792e4d8fb();
  level thread function_322a8051953cacf6();
  level thread namespace_bb2bd5f5af696f59::function_63b3f54e8edb4941();
  thread function_1f920a7b21ff51a6();
  level thread function_2443380b1f7ca806();
  level thread namespace_fcc50569ce051cc1::function_6d5ea49f2d257d12(["flag_packing_2_combat_done", "flag_all_robotic_packing_modules_destroyed"]);
  level thread namespace_e9f211e55bd34cf6::function_32b80bf22f39a811("packing_fan", "roll", 2, "flag_infil_packing_done", %"electronics_fan_box_lg_01_blade");
  level thread namespace_bb2bd5f5af696f59::function_fcdbcf5317d4606c();
  level utility::flag_wait("flag_infil_packing_done");
  level thread function_d1f8463bd7632450();
}

function function_7494a5b792e4d8fb() {
  packing_entrance_door = getEnt("packing_entrance_door", #script_noteworthy);

  if(isDefined(packing_entrance_door)) {
    packing_entrance_door waittill(#"trigger");
    level utility::flag_set("flag_packing_entrance_door_opened");
  }
}

function function_322a8051953cacf6() {
  level utility::flag_wait("flag_packing_entrance_door_opened");
  wait 1;
  level thread namespace_bb2bd5f5af696f59::function_2bd2a20509795364();
}

function packing_intro_enemies() {
  level.var_cbd7b1bb83c3e42c = [];
  ai_spawn_director::array_spawn_function_noteworthy("packing_intro_enemy_01", &function_6920bc4fe26ffd0c);
  ai_spawn_director::array_spawn_function_noteworthy("packing_intro_enemy_02", &function_6920bc4fe26ffd0c);
  ai_spawn_director::array_spawn_function_noteworthy("packing_intro_enemy_01", &function_525bcbfc86242bf9);
  ai_spawn_director::array_spawn_function_noteworthy("packing_intro_enemy_02", &function_525bcbfc86242bf9);
  ai_spawn_director::array_spawn_function_targetname("packing_intro_enemies", &function_525bcbfc86242bf9);
  packing_intro_enemies = ai_spawn_director::array_spawn_targetname("packing_intro_enemies");
  level.var_cbd7b1bb83c3e42c = arraycombine(level.var_cbd7b1bb83c3e42c, packing_intro_enemies);
  packing_intro_enemies_scene_root = utility::getStruct("packing_intro_enemies_scene_root");
  packing_intro_enemies_scene_root thread scene::play(packing_intro_enemies, "loop");
  level.packing_intro_enemy_01.scene_root = packing_intro_enemies_scene_root;
  level.packing_intro_enemy_02.scene_root = packing_intro_enemies_scene_root;
  level thread namespace_bb2bd5f5af696f59::function_55716109d4008c27();
}

function function_1f920a7b21ff51a6() {
  level.var_6fae192d5fa4845d = 1;
  level utility::flag_set("flag_infil_packing_start");
  level thread packing_intro_enemies();
  level utility::flag_wait("flag_spawn_packing_room_1");
  level thread namespace_275c1ca75ab16d5::function_ddf1397edd228987();

  if(isDefined(level.packing_intro_enemy_01)) {
    level.packing_intro_enemy_01 notify(#"stop_conversation");
  }

  if(isDefined(level.packing_intro_enemy_02)) {
    level.packing_intro_enemy_02 notify(#"stop_conversation");
  }

  ai_spawn_director::array_spawn_function_targetname("packing_enemies", &function_525bcbfc86242bf9);
  packing_enemies = ai_spawn_director::array_spawn_targetname("packing_enemies");
  level.var_cbd7b1bb83c3e42c = arraycombine(level.var_cbd7b1bb83c3e42c, packing_enemies);

  if(level.is_squad_size_small == 0) {
    ai_spawn_director::array_spawn_function_targetname("packing_enemies_large", &function_525bcbfc86242bf9);
    packing_enemies_large = ai_spawn_director::array_spawn_targetname("packing_enemies_large");
    level.var_cbd7b1bb83c3e42c = arraycombine(level.var_cbd7b1bb83c3e42c, packing_enemies_large);
  }

  thread function_485c8d13722f470f();
  thread function_897707f120d750e8();
  level.audio.var_25e584ceb1945db6["packing"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["packing"] thread namespace_275c1ca75ab16d5::function_a005f32d57da9939(level.var_cbd7b1bb83c3e42c, "packing", "dxx_libra_coordinated_int", 3, 9, 6);
  level utility::flag_wait("flag_packing_wave_1");
  ai_spawn_director::array_spawn_function_targetname("packing_enemies_wave2", &function_525bcbfc86242bf9);
  packing_enemies_wave2 = ai_spawn_director::array_spawn_targetname("packing_enemies_wave2");
  level.var_cbd7b1bb83c3e42c = arraycombine(level.var_cbd7b1bb83c3e42c, packing_enemies_wave2);

  if(level.is_squad_size_small == 0) {
    ai_spawn_director::array_spawn_function_targetname("packing_enemies_wave2_large", &function_525bcbfc86242bf9);
    packing_enemies_wave2_large = ai_spawn_director::array_spawn_targetname("packing_enemies_wave2_large");
    level.var_cbd7b1bb83c3e42c = arraycombine(level.var_cbd7b1bb83c3e42c, packing_enemies_wave2_large);
  }

  level utility::flag_wait("flag_packing_room_3_fallback_1");
  ai_spawn_director::array_spawn_function_targetname("packing_enemies_wave3", &function_525bcbfc86242bf9);
  packing_enemies_wave3 = ai_spawn_director::array_spawn_targetname("packing_enemies_wave3");
  level.var_cbd7b1bb83c3e42c = arraycombine(level.var_cbd7b1bb83c3e42c, packing_enemies_wave3);

  if(level.is_squad_size_small == 0) {
    ai_spawn_director::array_spawn_function_targetname("packing_enemies_wave3_large", &function_525bcbfc86242bf9);
    packing_enemies_wave3_large = ai_spawn_director::array_spawn_targetname("packing_enemies_wave3_large");
    level.var_cbd7b1bb83c3e42c = arraycombine(level.var_cbd7b1bb83c3e42c, packing_enemies_wave3_large);
  }

  level utility::flag_wait("flag_packing_intro_robotic_arms");
  level thread namespace_bb2bd5f5af696f59::function_db5d3f46d8c7c78c();

  if(!level utility::flag("flag_packing_robotic_arms_group_01_group_destroyed")) {
    ob_story_mission_utils::function_689502f655e7322f("OB_LIBRA_INFIL_PACKING");
    ob_story_mission_utils::function_315d79883d962ba7(level.var_c4412cade0277880, 1);
  }

  level utility::flag_wait("flag_packing_wave_2");
  level.var_c9392b00ae3eae16 = [];
  lower_packing_enemies = ai_spawn_director::array_spawn_targetname("lower_packing_enemies");
  level thread namespace_275c1ca75ab16d5::function_c0de1a36e5c5791();
  level.var_c9392b00ae3eae16 = arraycombine(level.var_c9392b00ae3eae16, lower_packing_enemies);

  if(level.is_squad_size_small == 0) {
    lower_packing_enemies_large = ai_spawn_director::array_spawn_targetname("lower_packing_enemies_large");
    level.var_c9392b00ae3eae16 = arraycombine(level.var_c9392b00ae3eae16, lower_packing_enemies_large);
  }

  level utility::flag_wait_any("flag_packing_robotic_arms_group_02_group_destroyed", "flag_packing_robotic_arms_group_03_group_destroyed");
  lower_packing_enemies_cradle = ai_spawn_director::array_spawn_targetname("lower_packing_enemies_cradle");
  level.var_c9392b00ae3eae16 = arraycombine(level.var_c9392b00ae3eae16, lower_packing_enemies_cradle);

  if(level.is_squad_size_small == 0) {
    wait 1;
    spawners = utility::getStructArray("lower_packing_enemies_cradle_large", "targetname");

    if(isDefined(spawners)) {
      lower_packing_enemies_cradle_large = ai_spawn_director::array_spawn_targetname("lower_packing_enemies_cradle_large");
      level.var_c9392b00ae3eae16 = arraycombine(level.var_c9392b00ae3eae16, lower_packing_enemies_cradle_large);
    }
  }

  level.audio.var_25e584ceb1945db6["lower_packing"] = spawnStruct();
  level.audio.var_25e584ceb1945db6["lower_packing"] thread namespace_275c1ca75ab16d5::function_a005f32d57da9939(level.var_c9392b00ae3eae16, "lower_packing", "dxx_libra_coordinated_int", 3, 7, 3);
  level thread namespace_e9f211e55bd34cf6::function_d8b65cd09b5a50bb(level.var_c9392b00ae3eae16, "flag_packing_2_combat_done", 1);
  level utility::flag_wait_all("flag_packing_2_combat_done", "flag_all_robotic_packing_modules_destroyed", "flag_packing_nice_work_done");
  namespace_e9f211e55bd34cf6::function_c58a10af89e58f3f("packing_door_interact", "flag_packing_door_interacted", &"sat_ob_story_missions/interact_unlock");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "packing_door_interact", undefined, "packing_door_interact_waypoint_done", undefined, undefined, 1, undefined, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
  level thread namespace_e9f211e55bd34cf6::function_776ea74dd9e92d46("flag_packing_door_interacted", "packing_door_interact");
  level utility::flag_wait("flag_packing_door_interacted");
  options = spawnStruct();
  options.triggertargetname = "igc_answers_regroup_trigger";
  igc_answers_regroup_org = utility::getStruct("igc_answers_regroup_org");

  if(isDefined(igc_answers_regroup_org)) {
    options.Initiator = igc_answers_regroup_org;
  }

  coop::function_164d95b45992525(options);
  function_d21cd9ec01b2df47(200, "WorldAndHud", (0, 0, 0));
  wait 0.25;
  level utility::flag_set("flag_infil_packing_done");
}

function function_525bcbfc86242bf9() {
  self waittill(#"death");
  level.var_cbd7b1bb83c3e42c = utility::array_removedead_or_dying(level.var_cbd7b1bb83c3e42c);
}

function function_485c8d13722f470f() {
  level utility::flag_wait("flag_robotic_arm_callout_done");
  level utility::flag_wait("flag_packing_robotic_arms_group_01_group_destroyed");
  level utility::flag_set("flag_enable_lower_packing_entrance_door");
  level thread namespace_bb2bd5f5af696f59::function_eb70ec9e07e49e2e();
  level.var_c4412cade0277880 = 0;
  level.var_6fae192d5fa4845d = 2;
  ob_story_mission_utils::function_689502f655e7322f("ob_libra_infil_analysis_investigate");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "lower_packing_entrance_door_waypoint_org", undefined, "lower_packing_entrance_door_waypoint_org_waypoint_done", undefined, undefined, 1, undefined, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
  level thread namespace_e9f211e55bd34cf6::function_776ea74dd9e92d46("flag_lower_packing_entrance_door_opened", "lower_packing_entrance_door_waypoint_org");
  level utility::flag_wait("flag_lower_packing_entrance_door_opened");
  level thread namespace_bb2bd5f5af696f59::function_9c81a7e0579319a9();
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "lower_packing_waypoint_org", undefined, "lower_packing_waypoint_org_waypoint_done", undefined, undefined, 1);
  level thread namespace_e9f211e55bd34cf6::function_776ea74dd9e92d46("flag_packing_more_robotic_arms", "lower_packing_waypoint_org");
  level utility::flag_wait("flag_packing_more_robotic_arms");
  level thread namespace_bb2bd5f5af696f59::function_2ac39e5d9be10c1f();
  ob_story_mission_utils::function_689502f655e7322f("ob_libra_infil_packing");
  ob_story_mission_utils::function_315d79883d962ba7(level.var_c4412cade0277880, 2);
  level utility::flag_set("flag_enable_packing_robotic_arms_group_02");
  level utility::flag_set("flag_enable_packing_robotic_arms_group_03");
}

function function_6920bc4fe26ffd0c() {
  utility::set_battlechatter(0);

  if(isDefined(self.script_noteworthy)) {
    switch (self.script_noteworthy) {
      case #"hash_a922a680887cd040":
        level.packing_intro_enemy_01 = self;
        break;
      case #"hash_a922a980887cd4f9":
        level.packing_intro_enemy_02 = self;
        break;
      default:
        break;
    }
  }

  level utility::flag_wait("flag_packing_entrance_door_opened");
  self.ignoreall = 0;
  self.ignoreme = 0;
  val::reset("scene_shot", "death");
}

function function_897707f120d750e8() {
  vol = getEnt("bottom_packing_player_vol", "targetname");

  while(!utility::flag("all_players_downstairs") || !utility::flag("flag_infil_packing_done")) {
    players = ob_story_mission_utils::function_5d03384bb6625b2e();
    var_562384de7bb9a9d8 = 1;

    if(isDefined(vol) && isDefined(players)) {
      foreach(player in players) {
        if(!player istouching(vol)) {
          var_562384de7bb9a9d8 = 0;
          break;
        }
      }

      if(var_562384de7bb9a9d8 == 1) {
        utility::flag_set("all_players_downstairs");
        break;
      }
    }

    wait 1;
  }

  level utility::flag_wait_any("flag_infil_packing_done", "all_players_downstairs");
  level.var_cbd7b1bb83c3e42c = utility::array_removedead_or_dying(level.var_cbd7b1bb83c3e42c);

  foreach(agent in level.var_cbd7b1bb83c3e42c) {
    if(isDefined(agent) && (agent.script_noteworthy == "upper_packing_enemies" || agent.script_noteworthy == "packing_intro_enemy_01" || agent.script_noteworthy == "packing_intro_enemy_02")) {
      agent.ignoreme = 1;
      agent.dontevershoot = 1;
      agent.nocorpse = 1;
      agent.var_70fbc1727d54c322 = 1;
      agent.battlechatterallowed = 0;
      agent kill();
    }
  }
}

function function_d1f8463bd7632450() {
  if(isDefined(level.var_75dacee2337798ec)) {
    level.var_75dacee2337798ec thread scene::cleanup(1);
  }

  if(isDefined(level.var_af192118978d72d9)) {
    level.var_af192118978d72d9 thread scene::cleanup(1);
  }

  if(isDefined(level.var_d33a60801d7aac42)) {
    level.var_d33a60801d7aac42 thread scene::cleanup(1);
  }

  if(isDefined(level.var_d33a5f801d7aaa0f)) {
    level.var_d33a5f801d7aaa0f thread scene::cleanup(1);
  }

  if(isDefined(level.var_d33a5e801d7aa7dc)) {
    level.var_d33a5e801d7aa7dc thread scene::cleanup(1);
  }

  if(isDefined(level.var_d33a5d801d7aa5a9)) {
    level.var_d33a5d801d7aa5a9 thread scene::cleanup(1);
  }

  utility::array_delete(level.var_e9273f097f3261d9);
  utility::array_delete(level.var_2e0766b4bf1f8763);
}

function function_3d7457c62e8fc707() {
  vista_tube_exit_door = getEnt("vista_tube_exit_door", #script_noteworthy);

  if(isDefined(vista_tube_exit_door)) {
    vista_tube_exit_door thread scriptable_door_utility::function_9e6f32944120e733();
  }
}

function function_2443380b1f7ca806() {
  level thread function_360b4ab98a496d91("flag_packing_robotic_arms_group_01_group_destroyed", "cradle_loader_area_module1", utility::getStruct("packing_robotic_arms_group_01_group_waypoint_org").origin, "flag_igc_answers_start");
  level thread function_360b4ab98a496d91("flag_packing_robotic_arms_group_02_group_destroyed", "cradle_loader_area_module2", utility::getStruct("packing_robotic_arms_group_02_group_waypoint_org").origin, "flag_igc_answers_start");
  level thread function_360b4ab98a496d91("flag_packing_robotic_arms_group_03_group_destroyed", "cradle_loader_area_module3", utility::getStruct("packing_robotic_arms_group_03_group_waypoint_org").origin, "flag_igc_answers_start");
}

function function_360b4ab98a496d91(waitflag, explodername, origin, var_70dd1fcd726b4a20) {
  level utility::flag_wait(waitflag);
  utility::exploder(explodername);
  level namespace_275c1ca75ab16d5::function_65ced7f0b3eaf0d6(explodername);
  level thread namespace_a350a26c6d662a6a::function_32f3f30e2c1ccdac(origin, 450, "heavy", undefined, 200, 1);
  level utility::flag_wait(var_70dd1fcd726b4a20);
  utility::kill_exploder(explodername);
}

function function_d9458092aa6676f2() {
  var_1275045ec589400e = getEntArray("stor_pack_hal_clip", "targetname");

  if(isDefined(var_1275045ec589400e)) {
    utility::array_delete(var_1275045ec589400e);
  }
}