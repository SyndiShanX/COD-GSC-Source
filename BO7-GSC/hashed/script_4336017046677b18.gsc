/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4336017046677b18.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\agents\agent_utils.gsc;
#using script_636bd827a012af12;
#using script_66878054d141dbc0;
#using script_6cb474d53fa1382c;
#using script_74256c1eb0dd700f;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_libra\mp_sat_ob_libra_audio;
#using scripts\mp\maps\mp_sat_ob_libra\mp_sat_ob_libra_lighting;

#namespace namespace_4a5ad803128108aa;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_b7efb9b33d93f239", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LIBRA_BACKTRACK";
  activity_common::registeractivitytype("OB_LIBRA_BACKTRACK", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_BACKTRACK", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_BACKTRACK", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_BACKTRACK", 3, &function_d4acef179eb9f9b2);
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
  activity_instance function_92a18d0f692a346b();
  activity_instance thread function_ae5c94f03f7c54e0();
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_92a18d0f692a346b() {
  ob_story_mission_utils::function_689502f655e7322f("OB_LIBRA_BACKTRACK");
}

function function_7b253d2a921e4cbd() {}

function start() {
  activity_instance = self;
  activity_instance function_92a18d0f692a346b();
  level utility::flag_set("pump_b_done");
  level thread namespace_7a2ce45e3dff299a::function_f3daa22b92d8fb8d();
  activateworldevent("LGT_PROC_DESIGN");
  utility::exploder("libra_processing_meltdown_01_vfx");
  utility::exploder("libra_processing_meltdown_02_vfx");
  utility::exploder("libra_processing_meltdown_03_vfx");
  utility::exploder("libra_processing_meltdown_04_vfx");
  namespace_e9f211e55bd34cf6::function_8f97ea6ececa5d();
  level thread function_e8b8f14b227b3c43();
  level thread namespace_e9f211e55bd34cf6::function_2bc2cecd260a5613(["hoist_interact_scene_a", "hoist_interact_scene_b"]);
  cradle_sphere = getEnt("cradle_sphere", "targetname");
  cradle_sphere thread scene::play([cradle_sphere], "phase_05_init", "scene_sat_cin_libra_cradle_meltdown");
  cradle_sphere thread namespace_7a2ce45e3dff299a::function_70a171f22b600bac();
  tags = [];
  tags[tags.size] = "tag_fx2";
  tags[tags.size] = "tag_fx3";
  tags[tags.size] = "tag_fx6";
  tags[tags.size] = "tag_fx8";

  foreach(tag in tags) {
    playFXOnTag(utility::getfx("vfx_sat_levels_mp_ob_libra_cradle_sphere_valve_release_1"), cradle_sphere, tag);
  }

  level thread function_6ec0da3cd4de3150();
  level thread namespace_e9f211e55bd34cf6::function_32b80bf22f39a811("processing_fan", "roll", 2, "flag_boss_intro_regroup_countdown_finished", %"electronics_fan_box_lg_01_blade");
  level thread namespace_e9f211e55bd34cf6::function_9886d86be8c62744();
}

function function_6ec0da3cd4de3150() {
  level utility::flag_wait("story_mission_party_check_complete");

  foreach(player in level.players) {
    pbgpostfxbundlestart(player, %"mp_sat_ob_libra_fxgrade_processing_overload");
  }
}

function private function_e8b8f14b227b3c43() {
  level utility::flag_wait("scriptables_ready");
  thread namespace_e9f211e55bd34cf6::function_3404036aa1432445("processing_main_door");
}

function function_ae5c94f03f7c54e0() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  level thread namespace_e9f211e55bd34cf6::cooling_pool_hurt_trigger();
  level utility::flag_clear("flag_backtrack_dont_stop");
  level utility::flag_clear("flag_backtrack_keep_moving");
  level utility::flag_clear("flag_backtrack_final_stretch");
  level utility::flag_clear("flag_backtrack_done");
  level utility::flag_set("flag_backtrack_start");
  level utility::flag_set("flag_armory_bots_dead");
  level thread namespace_e9f211e55bd34cf6::function_3404036aa1432445("lab_door_01");
  level thread namespace_e9f211e55bd34cf6::function_3404036aa1432445("armory_to_processing_door_trigger");
  level utility::flag_wait("story_mission_party_check_complete");
  utility::exploder("libra_processing_meltdown_05_vfx");
  level thread namespace_275c1ca75ab16d5::function_61181979347a98f2();
  function_f3a6772c8b060a41(400);
  level thread namespace_e9f211e55bd34cf6::function_666afe336bbc23e3("backtrack_ambient_moment_trigger");
  level thread namespace_e9f211e55bd34cf6::function_7beb2eae4a2ffc52("backtrack_looping_ambient_structs");
  level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", -1, undefined, level.players);
  level thread namespace_e9f211e55bd34cf6::function_d2bb8bdd5246e2ca("flag_backtrack_done");
  wait 1;
  cradle_sphere = getEnt("cradle_sphere", "targetname");
  cradle_sphere thread scene::play([cradle_sphere], "phase_05", "scene_sat_cin_libra_cradle_meltdown");
  namespace_bb2bd5f5af696f59::function_4263c31d6fe21dcb();
  thread namespace_bb2bd5f5af696f59::function_797b343d16462f92();
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "backtrack_waypoint_org", undefined, "backtrack_waypoint_org_waypoint_done", undefined, undefined, 1);
  level thread namespace_e9f211e55bd34cf6::function_776ea74dd9e92d46("flag_backtrack_done", "backtrack_waypoint_org");
  level thread namespace_e9f211e55bd34cf6::function_3404036aa1432445("processing_alt_door", 0, 1);
  scriptables = getentitylessscriptablearray("amb_destr_trigger_01", #targetname);

  if(isDefined(scriptables)) {
    foreach(scriptable in scriptables) {
      if(scriptable getscriptableparthasstate("main", "destr")) {
        scriptable setscriptablepartstate("main", "destr");
      }
    }
  }

  level thread function_fce3a767e9e1b88b();
  level utility::flag_wait("flag_backtrack_done");

  foreach(player in level.players) {
    pbgpostfxbundlekill(player, %"mp_sat_ob_libra_fxgrade_processing_overload");
  }

  activity_instance_common::endactivity(self, 1);
}

function function_fce3a767e9e1b88b() {
  level utility::flag_wait("flag_boss_intro_regroup_countdown_finished");
  deactivateworldevent("LGT_PROC_DESIGN");
  utility::stop_exploder("libra_processing_meltdown_01_vfx");
  utility::stop_exploder("libra_processing_meltdown_02_vfx");
  utility::stop_exploder("libra_processing_meltdown_03_vfx");
  utility::stop_exploder("libra_processing_meltdown_04_vfx");
  utility::stop_exploder("libra_processing_meltdown_05_vfx");
  cradle_sphere = getEnt("cradle_sphere", "targetname");
  tags = [];
  tags[tags.size] = "tag_fx2";
  tags[tags.size] = "tag_fx3";
  tags[tags.size] = "tag_fx6";
  tags[tags.size] = "tag_fx8";

  if(isDefined(cradle_sphere)) {
    foreach(tag in tags) {
      stopFXOnTag(utility::getfx("vfx_sat_levels_mp_ob_libra_cradle_sphere_valve_release_1"), cradle_sphere, tag);
    }

    cradle_sphere thread utility::function_439f7faeb95d2028(0.1);
  }

  foreach(player in level.players) {
    namespace_a350a26c6d662a6a::function_10887bb6792fea1c(player, %"sat_mp_sat_lm_avalon_ob_cradle_md_03", undefined, "cradle_influence_vfx_heavy");
  }

  level notify(#"hash_866273063a45342c");
  enemies = getaiarray();

  if(enemies.size > 0) {
    foreach(enemy in enemies) {
      if(isalive(enemy)) {
        enemy.var_b6fba264632f0984 = "despawn";
        enemy.nocorpse = 1;
        enemy.var_a13bed1ac47e1b2c = 1;
        enemy.dropweapon = 0;
        enemy thread agent_utils::despawnagent();
      }
    }
  }
}