/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_f6f773d0ab9224d.gsc
*********************************************/

#using script_120071a48c5721b9;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_3256648b54dbcce4;
#using script_331ef457bc246ab7;
#using scripts\common\ai\aitypes\shared\zombie\zombie_emergence_spawning.gsc;
#using script_3edd59d0d3fc3262;
#using script_636bd827a012af12;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_759295c47621f000;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\ai\aitypes\aries_boss\aries_boss;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_95a0d7a9f1e4ba43;

function private autoexec __init__system__() {
  system::register(#"hash_249441f8669f0c20", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_ARIES_BOSS_PHASETHREE";
  activity_common::registeractivitytype("OB_ARIES_BOSS_PHASETHREE", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_ARIES_BOSS_PHASETHREE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_ARIES_BOSS_PHASETHREE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_ARIES_BOSS_PHASETHREE", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_ARIES_BOSS_PHASETHREE");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_36121b5f4570335a();
  } else {
    level.var_1ca811e79d967712.var_ab17dbc9f24203b5 = 0;
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance function_565763cce005e22b();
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
    activity_instance thread function_1e1e195514567069(player);
  }
}

function function_36121b5f4570335a() {
  activity_instance = self;
  level thread namespace_828503b7950aaa5d::function_bbd9c28acb804ec6();
  activity_instance thread namespace_828503b7950aaa5d::function_1b7a841bdb83fe4f("vfx_maze_transition_waterfall", "trig_waterfalls_p3");
  utility::flag_set("flag_started_from_start_function");
  namespace_828503b7950aaa5d::function_b3ab20bd2445b581(activity_instance);
  level.var_1ca811e79d967712.health = (level.is_squad_size_small ? 900 : 1800) * 3;
  level.var_1ca811e79d967712 mars::function_395ca69e4bd74f7b();
  var_f129ad26716e3460 = level.var_1ca811e79d967712.var_1d42ef2fdb0dbb1a["phase_one"];

  foreach(var_16fcad7d81fc62bd in var_f129ad26716e3460.var_c14920fc47f00eb7) {
    var_16fcad7d81fc62bd namespace_43842f1ced49a5cb::set_state("inactive");
  }

  var_f129ad26716e3460 = level.var_1ca811e79d967712.var_1d42ef2fdb0dbb1a["phase_two"];

  foreach(var_16fcad7d81fc62bd in var_f129ad26716e3460.var_c14920fc47f00eb7) {
    var_16fcad7d81fc62bd namespace_43842f1ced49a5cb::set_state("inactive");
  }

  level.var_1ca811e79d967712.var_ab17dbc9f24203b5 = 0;
  var_7e7dc3f64e33360a = utility::getStructArray("mars_phasethree_respawn_override", "targetname");

  if(isDefined(var_7e7dc3f64e33360a)) {
    ob_story_mission_utils::function_951c981f223e8243(var_7e7dc3f64e33360a);
  }

  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_mars_arena_weapon", undefined, 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_mars_arena_equipment", undefined, 1);
  activity_instance thread namespace_828503b7950aaa5d::function_8aaa6995bd26fc43();
  activity_instance thread namespace_828503b7950aaa5d::function_97223bf7668b6f43();
}

function function_565763cce005e22b() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance thread aries_boss::function_db70a947f03fd561();
  activity_instance thread namespace_828503b7950aaa5d::function_5fe7855a7d331cc2(activity_instance);
  activity_instance childthread namespace_7d9329bd579b518e::function_7ef59c243046d603();
  level childthread function_213582b47aedbdea(activity_instance);
  activity_instance thread function_8480b38bf08ad592();
  level utility::flag_wait("aries_boss_phasethree_complete");
  level.var_2c516590a7902c38 = utility::array_removedead_or_dying(level.var_2c516590a7902c38);

  foreach(var_3e1727132cd8d379 in level.var_2c516590a7902c38) {
    if(!utility::is_dead_or_dying(var_3e1727132cd8d379)) {
      var_3e1727132cd8d379 kill();
    }
  }

  namespace_299913de46d0a77::mark_complete(level.players, #"aries_complete");
  namespace_299913de46d0a77::function_a9b2a1107e88fc7f(level.players, "sat_wc_mission2and3", [#"pisces_step_06", #"aries_complete"]);
  function_d21cd9ec01b2df47();
}

function function_1e1e195514567069(player) {
  activity_instance = self;

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    player ob_story_mission_utils::function_2383fc8bfc3074d2();
    player ob_story_mission_utils::function_288fdad79fa2a11();
    player ob_gametype_story_mission::function_bdbb24f577154fa7("sat_wingsuit_ob_sm_reduced_mag_fov", 0);
  }
}

function function_213582b47aedbdea(activity_instance) {
  var_f641a7364b02a6cf = level.var_1ca811e79d967712;
  var_f641a7364b02a6cf aries_boss::function_9a2e54ca6e558611(3);

  if(!utility::flag("flag_started_from_start_function")) {
    var_f641a7364b02a6cf thread mars::function_129528f06c60c25b(var_f641a7364b02a6cf.var_e03a976980256ff1[0], "rage_rumble_start", "rage_rumble_end");
  }

  foreach(head in var_f641a7364b02a6cf.var_e03a976980256ff1) {
    head aries_boss::function_28d3f05a6fe4ac36(3);
    head.var_cce7c67ea2da8902 = level.is_squad_size_small ? 900 : 1800;
  }

  var_f641a7364b02a6cf.activity_instance = activity_instance;

  if(level.playercount > 2 || !level.is_squad_size_small) {
    iprintlnbold("<dev string:x24>");
  } else {
    iprintlnbold("<dev string:x4f>");
  }

  var_f641a7364b02a6cf.health = (level.is_squad_size_small ? 900 : 1800) * 3;
  var_f641a7364b02a6cf mars::function_f6098d122e2499e3(0);
  var_f641a7364b02a6cf thread mars::function_bf4982196464ad90();
  var_f641a7364b02a6cf notify(#"mars_phasethree_start");
  utility::flag_set("flag_phasethree_start");

  if(!utility::flag("flag_started_from_start_function")) {
    var_f641a7364b02a6cf.var_e03a976980256ff1[0] waittill(#"rage_rumble_start");

    foreach(head in var_f641a7364b02a6cf.var_e03a976980256ff1) {
      head setscriptablepartstate("attack", "dragons_breath");
    }

    var_f641a7364b02a6cf.var_e03a976980256ff1[0] waittill(#"rage_rumble_end");

    foreach(head in var_f641a7364b02a6cf.var_e03a976980256ff1) {
      head setscriptablepartstate("attack", "idle");
    }
  }

  var_98f01b87fbd35560 = var_f641a7364b02a6cf function_d665d81c375ab609();
  var_f641a7364b02a6cf waittill(#"death");
  level utility::flag_set("aries_boss_phasethree_complete");
  function_ef57f478f96b050c(var_98f01b87fbd35560, 0);
}

function function_d665d81c375ab609() {
  var_98f01b87fbd35560 = ai_spawn_director::function_80502e55e6a8229a("mars_adds_phasethree");

  if(!isDefined(level.var_2c516590a7902c38)) {
    level.var_2c516590a7902c38 = [];
  }

  level.var_6648af92b98f295 = 0;
  ai_spawn_director::function_53289c032f506bb1(var_98f01b87fbd35560, &function_a0b632f9d42f2aac, self);
  ai_spawn_director::function_c99d360d62c49a9c(var_98f01b87fbd35560, &function_82c2cc5568f08a9b, self);
  ai_spawn_director::function_71b3c575c1426546(var_98f01b87fbd35560, &function_50c121f3dab66e14);
  utility::flag_set("flag_force_mars_adds_spawn");
  function_ef57f478f96b050c(var_98f01b87fbd35560, 1);
  return var_98f01b87fbd35560;
}

function function_82c2cc5568f08a9b(requestid, userdata) {
  var_c0aafde9af83a749 = level.is_squad_size_small ? 6 : 9;

  if(utility::flag("flag_force_mars_adds_spawn")) {
    if(level.var_6648af92b98f295 >= var_c0aafde9af83a749) {
      utility::flag_clear("flag_force_mars_adds_spawn");
      return false;
    }

    return true;
  }

  if(utility::flag("flag_mars_head_destroyed")) {
    utility::flag_clear("flag_mars_head_destroyed");
    return true;
  }

  return false;
}

function function_a0b632f9d42f2aac(requestid, userdata) {
  if(userdata.health <= 0) {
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
  }

  agent thread function_e19deb3558e926b8();
}

function function_e19deb3558e926b8() {
  self waittill(#"death");
  utility::array_removedead_or_dying(level.var_2c516590a7902c38);
}

function function_8480b38bf08ad592() {
  ob_story_mission_utils::function_df17069800bcd43();
  waitframe();
  ob_story_mission_utils::function_689502f655e7322f("OB_ARIES_BOSS_FINAL_WEAK_POINT");
  thread mars::function_11c81406e9fe90e4();

  while(level.var_1ca811e79d967712.health > 0) {
    level.var_1ca811e79d967712 utility::waittill_any("notify_final_phase_head_destroyed", "death");

    if(level.var_1ca811e79d967712.var_17ea8813001dfbb2 == 2) {
      childthread namespace_7d9329bd579b518e::function_84686b7424cd7ef1();
    }

    if(level.var_1ca811e79d967712.var_17ea8813001dfbb2 == 1) {
      level utility::flag_set("flag_mars_one_head_remaining");
      childthread namespace_7d9329bd579b518e::function_2b9466f9d7f3c3eb();
    }

    if(level.var_1ca811e79d967712.health <= 0 || level.var_1ca811e79d967712.var_17ea8813001dfbb2 <= 0) {
      ob_story_mission_utils::function_df17069800bcd43();
      level.var_1ca811e79d967712 mars::function_f6098d122e2499e3(1);
      level callback::callback(#"hash_748fbbd1ee07b512", {
        #players: level.players
      });
      level.var_1ca811e79d967712 notify(#"death");
      utility::flag_set("aries_boss_phasethree_complete");
      return;
    }
  }
}