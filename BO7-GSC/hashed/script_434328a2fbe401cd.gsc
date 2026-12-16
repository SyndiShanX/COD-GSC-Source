/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_434328a2fbe401cd.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using script_493d3716c5966d74;
#using script_636bd827a012af12;
#using script_6cb474d53fa1382c;
#using script_74256c1eb0dd700f;
#using scripts\common\activity_nexus\activity_progress_tracking.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_libra\mp_sat_ob_libra_audio;

#namespace namespace_482c17801f6561d5;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_b2ded62832bd9abc", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LIBRA_INFIL_ANALYSIS";
  activity_common::registeractivitytype("OB_LIBRA_INFIL_ANALYSIS", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_INFIL_ANALYSIS", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_INFIL_ANALYSIS", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_INFIL_ANALYSIS", 3, &function_d4acef179eb9f9b2);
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
  activity_instance function_f8a1a2e0b4eb18bd();
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_92a18d0f692a346b() {
  ob_story_mission_utils::function_689502f655e7322f("OB_LIBRA_INFIL_ANALYSIS");
}

function function_7b253d2a921e4cbd() {}

function start() {
  activity_instance = self;
  activity_instance function_92a18d0f692a346b();

  if(!utility::flag("flag_infil_door_opened")) {
    utility::flag_set("flag_infil_door_opened");
  }

  thread namespace_a5a87f7f1400855e::function_4581cafa455d71af();
}

function function_f8a1a2e0b4eb18bd() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  ob_story_mission_utils::function_689502f655e7322f("OB_LIBRA_INFIL_ANALYSIS");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "analysis_waypoint_org", undefined, "analysis_waypoint_done", undefined, undefined, 1);
  level thread namespace_e9f211e55bd34cf6::function_776ea74dd9e92d46("flag_infil_analysis_done", "analysis_waypoint_org");
  thread function_93e87280c431f4c7();
  level utility::flag_wait("flag_infil_door_opened");
  level thread namespace_bb2bd5f5af696f59::function_bc6d1d4e694cf0ff();
  level thread namespace_bb2bd5f5af696f59::function_9f3e772fdda470fe();
  level thread namespace_bb2bd5f5af696f59::function_5176b96255f9fb27();
  level thread namespace_bb2bd5f5af696f59::function_dc94c2dcc025c9ea();
  level thread analysis_alarms();
  utility::flag_wait("flag_infil_analysis_done");
}

function private function_260a0478f4090d53() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  function_92a18d0f692a346b();
}

function function_93e87280c431f4c7() {
  level utility::flag_set("flag_infil_analysis_start");
  level.var_3eaa730b1783ea8f = [];
  level.var_98521516f0ecbb7d = namespace_76de21d55cf80789::function_92b671064b0b1ce2("encounter_libra_analysis", 1, 1, 1, 1);
  function_ef57f478f96b050c(level.var_98521516f0ecbb7d, 1);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(level.var_98521516f0ecbb7d, &function_56e502305a648d66);
  ai_spawn_director::function_71b3c575c1426546(level.var_98521516f0ecbb7d, &function_5290b8adad6ae607);
  ai_spawn_director::function_a49c35b72d6b6fea(level.var_98521516f0ecbb7d, &function_ba064dabf72e2a85);
  level utility::flag_wait("flag_analysis_enemies_spawned");
  namespace_45ef22ffd1bf8e55::function_82d854bb84c20512("analysis_kill_progress_tracker", level.var_3eaa730b1783ea8f, &analysis_kill_progress_tracker);
  thread function_9a8e07dc8a11fc92();
  utility::flag_wait("analysis_retreat_flag");

  if(!utility::flag("analysis_enemies_low")) {
    thread function_a31c2057be50bd0f();
    thread namespace_275c1ca75ab16d5::function_a489203dbfc6a70c();
  }

  wait 1;
  level thread namespace_bb2bd5f5af696f59::function_76f116354bf75486();
  level utility::flag_wait("flag_infil_analysis_done");
}

function function_5290b8adad6ae607(requestid, instance, agent, ai_data) {
  level.var_3eaa730b1783ea8f[level.var_3eaa730b1783ea8f.size] = agent;

  if(isDefined(ai_data.script_noteworthy)) {
    switch (ai_data.script_noteworthy) {
      case #"hash_9ed9a0d03e415456":
        agent thread function_a56eb0e40e52f9d8();
        break;
      case #"hash_9ed99fd03e4152c3":
        agent thread function_f8fb8683937df077();
        break;
      default:
        break;
    }
  }
}

function function_ba064dabf72e2a85(requestid, userdata, var_ed6db8a39c3296d8) {
  if(isDefined(level.var_98521516f0ecbb7d)) {
    iprintln("analysis encounter complete!");
    ai_spawn_director::function_c0dbeea93ba5e2fe(level.var_98521516f0ecbb7d);
  }

  if(!utility::flag("flag_storage_enemies_spawned")) {
    level notify(#"hash_9d7057e3432c4193");
  }
}

function function_56e502305a648d66(requestid, activity_instance, agent) {
  level utility::flag_set("flag_analysis_enemies_spawned");
}

function function_9a8e07dc8a11fc92() {
  if(isDefined(level.var_3eaa730b1783ea8f)) {
    foreach(agent in level.var_3eaa730b1783ea8f) {
      agent.ignoreall = 1;
    }
  }

  utility::flag_wait("flag_infil_door_opened");

  if(isDefined(level.var_3eaa730b1783ea8f)) {
    foreach(agent in level.var_3eaa730b1783ea8f) {
      agent.ignoreall = 0;
    }
  }
}

function function_a56eb0e40e52f9d8() {
  level.infil_analysis_guy_01 = self;
  utility::set_battlechatter(0);
  level utility::flag_set("flag_infil_analysis_guy_01_spawned");
}

function function_f8fb8683937df077() {
  level.infil_analysis_guy_02 = self;
  utility::set_battlechatter(0);
  level utility::flag_set("flag_infil_analysis_guy_02_spawned");
}

function analysis_kill_progress_tracker(requestid, activity_instance, agent) {
  level.var_3eaa730b1783ea8f = utility::array_removedead_or_dying(level.var_3eaa730b1783ea8f);

  if(!utility::flag("analysis_retreat_flag")) {
    if(level.var_3eaa730b1783ea8f.size <= 6) {
      utility::flag_set("analysis_enemies_low");
      utility::flag_set("analysis_retreat_flag");
      thread function_a31c2057be50bd0f();
      return;
    }
  }

  if(level.var_3eaa730b1783ea8f.size == 1) {
    clearmusicstate();
  }
}

function function_a31c2057be50bd0f() {
  level.var_3eaa730b1783ea8f = utility::array_removedead_or_dying(level.var_3eaa730b1783ea8f);
  vol = getEnt("storage_mainfloor", "targetname");
  struct = utility::getStruct("analysis_rotate_struct", "targetname");
  var_c16dd4b9d3102f8c = utility::getStruct("zone_0_struct", "targetname");
  Zone1 = utility::getStruct("zone_1_struct", "targetname");
  Zone2 = utility::getStruct("zone_2_struct", "targetname");

  if(!utility::flag("retreat_done")) {
    group1 = [];
    group2 = [];
    var_f405eb5615c69806 = [];

    for(i = 0; i < 2; i++) {
      group1[i] = level.var_3eaa730b1783ea8f[i];
    }

    for(i = 3; i < 6; i++) {
      group2[i - 3] = level.var_3eaa730b1783ea8f[i];
    }

    for(i = 6; i < level.var_3eaa730b1783ea8f.size; i++) {
      var_f405eb5615c69806[i - 6] = level.var_3eaa730b1783ea8f[i];
    }

    if(isDefined(group1)) {
      foreach(agent in group1) {
        agent endon(#"death");
        agent setgoalpos(Zone1.origin, 200);
      }
    }

    if(isDefined(group2)) {
      foreach(agent in group2) {
        agent endon(#"death");
        agent setgoalpos(Zone2.origin, 250);
      }
    }

    if(isDefined(var_f405eb5615c69806) && isDefined(var_c16dd4b9d3102f8c)) {
      foreach(agent in var_f405eb5615c69806) {
        agent endon(#"death");
        agent setgoalpos(var_c16dd4b9d3102f8c.origin, 400);
      }
    }
  }

  utility::flag_set("retreat_done");
}

function analysis_alarms() {
  level utility::flag_wait("flag_analysis_alerted");
  wait 2;
  level thread namespace_e9f211e55bd34cf6::function_32af1b5674a040bb("analysis_alarms", "flag_infil_storage_done");
}