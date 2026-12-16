/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_a6530b304f58e07.gsc
*********************************************/

#using script_120071a48c5721b9;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_3256648b54dbcce4;
#using script_331ef457bc246ab7;
#using scripts\common\ai\aitypes\shared\zombie\zombie_emergence_spawning.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_636bd827a012af12;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_759295c47621f000;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\ai\aitypes\aries_boss\aries_boss;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_26324d05710715a9;

function private autoexec __init__system__() {
  system::register(#"hash_db193feefa6cf832", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_ARIES_BOSS_PHASETWO";
  activity_common::registeractivitytype("OB_ARIES_BOSS_PHASETWO", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_ARIES_BOSS_PHASETWO", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_ARIES_BOSS_PHASETWO", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_ARIES_BOSS_PHASETWO", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_ARIES_BOSS_PHASETWO");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_619327f6724c2028();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance function_66e2cd358d6894e1();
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
    activity_instance thread function_1475ff3eefddf89f(player);
  }
}

function function_619327f6724c2028() {
  activity_instance = self;
  level thread namespace_828503b7950aaa5d::function_bbd9c28acb804ec6();
  activity_instance thread namespace_828503b7950aaa5d::function_1b7a841bdb83fe4f("vfx_maze_transition_waterfall", "trig_waterfalls_p3");
  utility::flag_set("flag_started_from_start_function");
  activity_instance thread namespace_828503b7950aaa5d::function_97223bf7668b6f43();
  namespace_828503b7950aaa5d::function_b3ab20bd2445b581(activity_instance);
  var_13ad97044c3b7f07 = level.is_squad_size_small ? 562 : 1125;
  var_43be5ac5a6bb28fe = level.is_squad_size_small ? 900 : 1800;
  level.var_1ca811e79d967712.health = var_43be5ac5a6bb28fe * 3 + 4 * var_13ad97044c3b7f07;
  level.var_1ca811e79d967712 mars::function_395ca69e4bd74f7b();
  var_f129ad26716e3460 = level.var_1ca811e79d967712.var_1d42ef2fdb0dbb1a["phase_one"];

  foreach(var_16fcad7d81fc62bd in var_f129ad26716e3460.var_c14920fc47f00eb7) {
    var_16fcad7d81fc62bd namespace_43842f1ced49a5cb::set_state("inactive");
  }

  activity_instance thread namespace_828503b7950aaa5d::function_8aaa6995bd26fc43();
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_mars_arena_weapon", undefined, 1, undefined, undefined, undefined, undefined, 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_mars_arena_equipment", undefined, 1, undefined, undefined, undefined, undefined, 1);
}

function function_66e2cd358d6894e1() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance thread aries_boss::function_db70a947f03fd561();
  activity_instance childthread namespace_7d9329bd579b518e::function_1ffcad08f896e065();
  activity_instance thread namespace_828503b7950aaa5d::function_5fe7855a7d331cc2(activity_instance);
  level childthread function_213583b47aedc01d(activity_instance);
  activity_instance thread function_87cce21330255b4c();
  level utility::flag_set("flag_mars_hint_boss");
  level utility::flag_wait_all("aries_boss_phasetwo_complete", "aries_boss_phase_2_5_complete");
}

function function_1475ff3eefddf89f(player) {
  activity_instance = self;

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    player ob_story_mission_utils::function_2383fc8bfc3074d2();
    player ob_story_mission_utils::function_288fdad79fa2a11();
    player ob_gametype_story_mission::function_bdbb24f577154fa7("sat_wingsuit_ob_sm_reduced_mag_fov", 0);
  }
}

function function_213583b47aedc01d(activity_instance) {
  var_7e7dc3f64e33360a = utility::getStructArray("mars_phasethree_respawn_override", "targetname");

  if(isDefined(var_7e7dc3f64e33360a)) {
    ob_story_mission_utils::function_951c981f223e8243(var_7e7dc3f64e33360a);
  }

  var_f641a7364b02a6cf = level.var_1ca811e79d967712;
  var_f641a7364b02a6cf aries_boss::function_9a2e54ca6e558611(2);
  var_f641a7364b02a6cf thread mars::function_58511065e929f1f2();
  var_f641a7364b02a6cf mars::function_f6098d122e2499e3(0);

  if(!utility::flag("flag_started_from_start_function")) {
    var_f641a7364b02a6cf thread mars::function_129528f06c60c25b(var_f641a7364b02a6cf.var_e03a976980256ff1[0], "rage_rumble_start", "rage_rumble_end");
  }

  foreach(head in var_f641a7364b02a6cf.var_e03a976980256ff1) {
    head aries_boss::function_28d3f05a6fe4ac36(2);
  }

  var_f641a7364b02a6cf.activity_instance = activity_instance;
  var_f641a7364b02a6cf notify(#"mars_phasetwo_start");
  utility::flag_set("flag_phasetwo_start");
  utility::flag_wait("flag_mars_first_homing_projectile");

  if(level.playercount > 2 || !level.is_squad_size_small) {
    iprintlnbold("<dev string:x24>");
  } else {
    iprintlnbold("<dev string:x4f>");
  }

  var_4607d28f41b7698e = var_f641a7364b02a6cf function_a01d314c3153486f();
  level utility::flag_set("flag_mars_vermin_spawned");
  var_f641a7364b02a6cf.var_56e03db0739a3b35 waittill(#"hash_c35372eda579cd54");
  var_f641a7364b02a6cf mars::function_f6098d122e2499e3(1);
  function_ef57f478f96b050c(var_4607d28f41b7698e, 0);
  level utility::flag_set("aries_boss_phasetwo_complete");
  var_f641a7364b02a6cf mars::function_7da2cbf0e84c6adf();
  level thread namespace_7d9329bd579b518e::function_e9d6588d6b0c34f5();

  foreach(head in var_f641a7364b02a6cf.var_e03a976980256ff1) {
    head aries_boss::function_28d3f05a6fe4ac36(3);
    head thread aries_boss::function_10287b60f902efb2(3);
  }

  level.var_1ca811e79d967712.var_ab17dbc9f24203b5 = 1;
  var_f641a7364b02a6cf notify(#"notify_mars_inactive");
  var_50581b71ef23582 = var_f641a7364b02a6cf function_1c3083f3015a397f();

  foreach(agent in level.var_2c516590a7902c38) {
    agent zombie_stun::stun_ai(5);

    iprintlnbold("<dev string:x7a>");
  }

  level thread function_43dbbf5eca7564e();
  origin = (-18453, 23433, 2200);
  angles = (0, 0, 0);
  utility::flag_wait_or_timeout("aries_boss_phase_2_5_complete", 90);

  foreach(var_671b55344bb0546d in var_50581b71ef23582) {
    function_ef57f478f96b050c(var_671b55344bb0546d, 0);
  }

  var_f641a7364b02a6cf mars::function_f6098d122e2499e3(0);
  level utility::flag_set("aries_boss_phase_2_5_complete");
  level.var_1ca811e79d967712.var_ab17dbc9f24203b5 = 0;
}

function function_a01d314c3153486f() {
  var_4607d28f41b7698e = ai_spawn_director::function_80502e55e6a8229a("mars_adds_phasetwo");

  if(!isDefined(level.var_2c516590a7902c38)) {
    level.var_2c516590a7902c38 = [];
  }

  level.var_6648af92b98f295 = 0;
  ai_spawn_director::function_53289c032f506bb1(var_4607d28f41b7698e, &function_62c534e772310702, self);
  ai_spawn_director::function_c99d360d62c49a9c(var_4607d28f41b7698e, &function_5dc24790d1951c1, self);
  ai_spawn_director::function_71b3c575c1426546(var_4607d28f41b7698e, &function_50c121f3dab66e14);
  utility::flag_set("flag_force_mars_adds_spawn");
  function_ef57f478f96b050c(var_4607d28f41b7698e, 1);
  return var_4607d28f41b7698e;
}

function function_43dbbf5eca7564e() {
  level endon(#"aries_boss_phase_2_5_complete");
  wait 75;

  foreach(agent in level.var_2c516590a7902c38) {
    agent.health = 35;
  }

  iprintlnbold("<dev string:x87>");
}

function function_5dc24790d1951c1(requestid, userdata) {
  var_c0aafde9af83a749 = level.is_squad_size_small ? 8 : 15;

  if(utility::flag("flag_force_mars_adds_spawn")) {
    if(level.var_6648af92b98f295 >= var_c0aafde9af83a749) {
      utility::flag_clear("flag_force_mars_adds_spawn");
    }

    return true;
  }

  if(utility::flag("flag_mars_weak_point_destroyed")) {
    utility::flag_clear("flag_mars_weak_point_destroyed");
    return true;
  }

  return false;
}

function function_62c534e772310702(requestid, userdata) {
  if(userdata.health <= 0) {
    return true;
  }

  return false;
}

function function_1c3083f3015a397f() {
  var_722b44168916757e = ai_spawn_director::function_80502e55e6a8229a("mars_adds_phase_2_5");
  var_e84132e14ed12732 = ai_spawn_director::function_80502e55e6a8229a("mars_adds_phase_2_5_vermin");

  if(!isDefined(level.var_2c516590a7902c38)) {
    level.var_2c516590a7902c38 = [];
  }

  ai_spawn_director::function_53289c032f506bb1(var_722b44168916757e, &function_62c534e772310702, self);
  ai_spawn_director::function_c99d360d62c49a9c(var_722b44168916757e, &function_c88510b18e11629, self);
  ai_spawn_director::function_71b3c575c1426546(var_722b44168916757e, &function_50c121f3dab66e14);
  ai_spawn_director::function_53289c032f506bb1(var_e84132e14ed12732, &function_62c534e772310702, self);
  ai_spawn_director::function_c99d360d62c49a9c(var_e84132e14ed12732, &function_c88510b18e11629, self);
  ai_spawn_director::function_71b3c575c1426546(var_e84132e14ed12732, &function_50c121f3dab66e14);
  ai_spawn_director::function_5a08798970350207(var_722b44168916757e, &function_1228c8b09bf8cc40, self);
  ai_spawn_director::function_5a08798970350207(var_e84132e14ed12732, &function_ff7acb0bfbaad7be, self);
  utility::flag_set("flag_force_mars_adds_spawn");
  function_ef57f478f96b050c(var_722b44168916757e, 1);
  function_ef57f478f96b050c(var_e84132e14ed12732, 1);
  return [var_722b44168916757e, var_e84132e14ed12732];
}

function function_1228c8b09bf8cc40(request_id, userdata) {
  utility::flag_set("aries_boss_phase_2_5_finished_spawning");

  if(utility::flag("aries_boss_phase_2_5_finished_spawning") && utility::flag("aries_boss_phase_2_5_vermin_finished_spawning")) {
    utility::flag_set("aries_boss_phase_2_5_started");
  }
}

function function_ff7acb0bfbaad7be(request_id, userdata) {
  utility::flag_set("aries_boss_phase_2_5_vermin_finished_spawning");

  if(utility::flag("aries_boss_phase_2_5_finished_spawning") && utility::flag("aries_boss_phase_2_5_vermin_finished_spawning")) {
    utility::flag_set("aries_boss_phase_2_5_started");
  }
}

function function_c88510b18e11629(requestid, userdata) {
  if(utility::flag("flag_force_mars_adds_spawn")) {
    utility::flag_clear("flag_force_mars_adds_spawn");
    return true;
  }

  return false;
}

function function_50c121f3dab66e14(requestid, userdata, agent, data) {
  level.var_2c516590a7902c38[level.var_2c516590a7902c38.size] = agent;
  level.var_6648af92b98f295++;

  if(agent.agent_type == "actor_sat_spawner_zombie_base_ob_aries") {
    agent namespace_659599414270bd0a::function_80623a2279a4d888();
    agent.health = 1000;
    agent zombie_utils::function_a8ce00e0448cb6f0("super_sprint", "aries_boss_base_zombies", 25);
    agent function_fa32376aaa88a7a2(agent.origin, 5000);
  } else {
    if(agent.agent_type == "actor_sat_spawner_zombie_vermin_ob_sm") {
      agent.health = 380;
    } else {
      agent.health = 380;
    }

    agent val::set("mars_parasites", "dont_evolve", 1);
    agent function_fa32376aaa88a7a2(agent.origin, 5000);
  }

  agent thread function_e19deb3558e926b8();
}

function function_e19deb3558e926b8() {
  self waittill(#"death");
  level.var_2c516590a7902c38 = utility::array_removedead_or_dying(level.var_2c516590a7902c38);

  if(utility::flag("aries_boss_phase_2_5_started") && level.var_2c516590a7902c38.size <= 0) {
    utility::flag_set("aries_boss_phase_2_5_complete");
  }
}

function function_87cce21330255b4c() {
  ob_story_mission_utils::function_df17069800bcd43();
  waitframe();
  ob_story_mission_utils::function_689502f655e7322f("OB_ARIES_BOSS_WEAK_POINT");
  utility::flag_wait("aries_boss_phasetwo_complete");
  ob_story_mission_utils::function_df17069800bcd43();
  waitframe();
  ob_story_mission_utils::function_689502f655e7322f("OB_ARIES_BOSS_ADD_PHASE");
  utility::flag_wait("aries_boss_phase_2_5_complete");
  ob_story_mission_utils::function_df17069800bcd43();
}