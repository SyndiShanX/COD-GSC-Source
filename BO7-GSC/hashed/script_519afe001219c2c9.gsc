/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_519afe001219c2c9.gsc
**********************************************/

#using script_120071a48c5721b9;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_3256648b54dbcce4;
#using script_331ef457bc246ab7;
#using scripts\common\ai\aitypes\shared\zombie\zombie_emergence_spawning.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_636bd827a012af12;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\ai\aitypes\aries_boss\aries_boss;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_aries\mp_sat_ob_aries_audio;

#namespace namespace_c87b704003a1646a;

function private autoexec __init__system__() {
  system::register(#"hash_3969f8ef2f93068c", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_ARIES_BOSS_PHASEONE";
  activity_common::registeractivitytype("OB_ARIES_BOSS_PHASEONE", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_ARIES_BOSS_PHASEONE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_ARIES_BOSS_PHASEONE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_ARIES_BOSS_PHASEONE", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_ARIES_BOSS_PHASEONE");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_ab65f075532b72ea();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance function_dbca2ea39bd59edb();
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
    activity_instance thread function_9a0d0d5104c8699(player);
  }
}

function function_ab65f075532b72ea() {
  activity_instance = self;
  level thread namespace_828503b7950aaa5d::function_bbd9c28acb804ec6();
  activity_instance thread namespace_828503b7950aaa5d::function_1b7a841bdb83fe4f("vfx_maze_transition_waterfall", "trig_waterfalls_p3");
  utility::flag_set("flag_started_from_start_function");
  namespace_828503b7950aaa5d::function_b3ab20bd2445b581(activity_instance);
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_mars_arena_weapon", undefined, 1, undefined, undefined, undefined, undefined, 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_mars_arena_equipment", undefined, 1, undefined, undefined, undefined, undefined, 1);
}

function function_dbca2ea39bd59edb() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance thread namespace_828503b7950aaa5d::function_5fe7855a7d331cc2(activity_instance);
  level thread namespace_828503b7950aaa5d::function_8aaa6995bd26fc43();
  activity_instance thread namespace_828503b7950aaa5d::function_97223bf7668b6f43();
  level childthread function_213580b47aedb984(activity_instance);
  activity_instance thread function_33a997bc2eb409e2();
  activity_instance childthread namespace_7d9329bd579b518e::function_1f42bde6804fa376();
  activity_instance thread aries_boss::function_db70a947f03fd561();
  level utility::flag_wait_all("aries_boss_phaseone_complete", "aries_boss_phase_1_5_complete");
}

function function_9a0d0d5104c8699(player) {
  activity_instance = self;

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    player ob_story_mission_utils::function_2383fc8bfc3074d2();
    player ob_story_mission_utils::function_288fdad79fa2a11();
    player ob_gametype_story_mission::function_bdbb24f577154fa7("sat_wingsuit_ob_sm_reduced_mag_fov", 0);
  }
}

function function_213580b47aedb984(activity_instance) {
  var_f641a7364b02a6cf = level.var_1ca811e79d967712;
  var_f641a7364b02a6cf aries_boss::function_9a2e54ca6e558611(1);
  var_f641a7364b02a6cf thread mars::function_8596f7e6758b6253();

  if(!utility::flag("flag_started_from_start_function")) {
    var_f641a7364b02a6cf thread mars::function_129528f06c60c25b(var_f641a7364b02a6cf.var_e03a976980256ff1[0], "dragons_breath_start", "dragons_breath_end");
  }

  foreach(head in var_f641a7364b02a6cf.var_e03a976980256ff1) {
    head aries_boss::function_28d3f05a6fe4ac36(1);
  }

  var_f641a7364b02a6cf.activity_instance = activity_instance;
  var_f641a7364b02a6cf notify(#"hash_c49b764187656e5b");

  if(!utility::flag("flag_started_from_start_function")) {
    var_f641a7364b02a6cf.var_e03a976980256ff1[0] waittill(#"dragons_breath_end");
  }

  thread namespace_f5fc7cc26a37fd25::function_6ccd783a813a8dde();
  utility::flag_wait("flag_mars_first_dragon_breath");

  if(level.playercount > 2 || !level.is_squad_size_small) {
    iprintlnbold("<dev string:x24>");
  } else {
    iprintlnbold("<dev string:x4f>");
  }

  var_6ad28d23e4e7a4c8 = var_f641a7364b02a6cf function_76a4a805bbda7981();
  var_f641a7364b02a6cf.var_56e03db0739a3b35 waittill(#"hash_c35372eda579cd54");
  var_f641a7364b02a6cf mars::function_f6098d122e2499e3(1);
  function_ef57f478f96b050c(var_6ad28d23e4e7a4c8, 0);
  level utility::flag_set("aries_boss_phaseone_complete");
  var_f641a7364b02a6cf mars::function_7da2cbf0e84c6adf();

  foreach(head in var_f641a7364b02a6cf.var_e03a976980256ff1) {
    head aries_boss::function_28d3f05a6fe4ac36(2);
    head thread aries_boss::function_10287b60f902efb2(2);
  }

  level.var_1ca811e79d967712.var_ab17dbc9f24203b5 = 1;
  var_f641a7364b02a6cf notify(#"notify_mars_inactive");
  var_50581b71ef23582 = var_f641a7364b02a6cf function_2f0c4df3522f7256();

  foreach(agent in level.var_2c516590a7902c38) {
    agent zombie_stun::stun_ai(5);

    iprintlnbold("<dev string:x7a>");
  }

  origin = (-18453, 23433, 2200);
  angles = (0, 0, 0);
  level thread function_42b781dcc67d1ba9();
  utility::flag_wait_or_timeout("aries_boss_phase_1_5_complete", 90);

  foreach(var_671b55344bb0546d in var_50581b71ef23582) {
    function_ef57f478f96b050c(var_671b55344bb0546d, 0);
  }

  var_f641a7364b02a6cf mars::function_f6098d122e2499e3(0);
  level utility::flag_set("aries_boss_phase_1_5_complete");
}

function function_76a4a805bbda7981() {
  var_6ad28d23e4e7a4c8 = ai_spawn_director::function_80502e55e6a8229a("mars_adds_phaseone");

  if(!isDefined(level.var_2c516590a7902c38)) {
    level.var_2c516590a7902c38 = [];
  }

  level.var_6648af92b98f295 = 0;
  ai_spawn_director::function_53289c032f506bb1(var_6ad28d23e4e7a4c8, &function_a6de65c756d85e98, self);
  ai_spawn_director::function_c99d360d62c49a9c(var_6ad28d23e4e7a4c8, &function_d1b898560b97f73, self);
  ai_spawn_director::function_71b3c575c1426546(var_6ad28d23e4e7a4c8, &function_50c121f3dab66e14);
  utility::flag_set("flag_force_mars_adds_spawn");
  function_ef57f478f96b050c(var_6ad28d23e4e7a4c8, 1);
  return var_6ad28d23e4e7a4c8;
}

function function_42b781dcc67d1ba9() {
  level endon(#"aries_boss_phase_1_5_complete");
  wait 75;

  foreach(agent in level.var_2c516590a7902c38) {
    agent.health = 35;
  }

  iprintlnbold("<dev string:x87>");
}

function function_d1b898560b97f73(requestid, userdata) {
  var_c0aafde9af83a749 = level.is_squad_size_small ? 6 : 9;

  if(utility::flag("flag_force_mars_adds_spawn")) {
    if(level.var_6648af92b98f295 >= var_c0aafde9af83a749) {
      utility::flag_clear("flag_force_mars_adds_spawn");
      return false;
    }

    return true;
  }

  if(utility::flag("flag_mars_weak_point_destroyed")) {
    utility::flag_clear("flag_mars_weak_point_destroyed");
    return true;
  }

  return false;
}

function function_a6de65c756d85e98(requestid, userdata) {
  if(userdata.health <= 0) {
    return true;
  }

  return false;
}

function function_2f0c4df3522f7256() {
  var_3e5ae88a13b2855d = ai_spawn_director::function_80502e55e6a8229a("mars_adds_phase_1_5");
  var_a6750924e35d96db = ai_spawn_director::function_80502e55e6a8229a("mars_adds_phase_1_5_vermin");

  if(!isDefined(level.var_2c516590a7902c38)) {
    level.var_2c516590a7902c38 = [];
  }

  ai_spawn_director::function_53289c032f506bb1(var_3e5ae88a13b2855d, &function_a6de65c756d85e98, self);
  ai_spawn_director::function_c99d360d62c49a9c(var_3e5ae88a13b2855d, &function_912faa541bdc50a2, self);
  ai_spawn_director::function_71b3c575c1426546(var_3e5ae88a13b2855d, &function_50c121f3dab66e14);
  ai_spawn_director::function_53289c032f506bb1(var_a6750924e35d96db, &function_a6de65c756d85e98, self);
  ai_spawn_director::function_c99d360d62c49a9c(var_a6750924e35d96db, &function_912faa541bdc50a2, self);
  ai_spawn_director::function_71b3c575c1426546(var_a6750924e35d96db, &function_50c121f3dab66e14);
  ai_spawn_director::function_5a08798970350207(var_3e5ae88a13b2855d, &function_1228c8b09bf8cc40, self);
  ai_spawn_director::function_5a08798970350207(var_a6750924e35d96db, &function_ff7acb0bfbaad7be, self);
  utility::flag_set("flag_force_mars_adds_spawn");
  function_ef57f478f96b050c(var_3e5ae88a13b2855d, 1);
  function_ef57f478f96b050c(var_a6750924e35d96db, 1);
  return [var_3e5ae88a13b2855d, var_a6750924e35d96db];
}

function function_1228c8b09bf8cc40(request_id, userdata) {
  utility::flag_set("aries_boss_phase_1_5_finished_spawning");

  if(utility::flag("aries_boss_phase_1_5_finished_spawning") && utility::flag("aries_boss_phase_1_5_vermin_finished_spawning")) {
    utility::flag_set("aries_boss_phase_1_5_started");
  }
}

function function_ff7acb0bfbaad7be(request_id, userdata) {
  utility::flag_set("aries_boss_phase_1_5_vermin_finished_spawning");

  if(utility::flag("aries_boss_phase_1_5_finished_spawning") && utility::flag("aries_boss_phase_1_5_vermin_finished_spawning")) {
    utility::flag_set("aries_boss_phase_1_5_started");
  }
}

function function_912faa541bdc50a2(requestid, userdata) {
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

  if(utility::flag("aries_boss_phase_1_5_started") && level.var_2c516590a7902c38.size <= 0) {
    utility::flag_set("aries_boss_phase_1_5_complete");
  }
}

function function_33a997bc2eb409e2() {
  ob_story_mission_utils::function_df17069800bcd43();
  waitframe();
  ob_story_mission_utils::function_689502f655e7322f("OB_ARIES_BOSS_WEAK_POINT");
  utility::flag_wait("aries_boss_phaseone_complete");
  ob_story_mission_utils::function_df17069800bcd43();
  waitframe();
  ob_story_mission_utils::function_689502f655e7322f("OB_ARIES_BOSS_ADD_PHASE");
  utility::flag_wait("aries_boss_phase_1_5_complete");
  ob_story_mission_utils::function_df17069800bcd43();
}