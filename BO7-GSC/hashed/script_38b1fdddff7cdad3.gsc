/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_38b1fdddff7cdad3.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_636bd827a012af12;
#using script_6cb474d53fa1382c;
#using script_74256c1eb0dd700f;
#using script_7e49e414c2648d6f;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_fcc50569ce051cc1;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_671b60a1736a711a", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LIBRA_IGC_ANSWERS";
  activity_common::registeractivitytype("OB_LIBRA_IGC_ANSWERS", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_IGC_ANSWERS", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_IGC_ANSWERS", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_IGC_ANSWERS", 3, &function_d4acef179eb9f9b2);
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
  activity_instance function_6426611d832e8905();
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
  activity_instance = self;
  activity_instance function_92a18d0f692a346b();
  level thread function_6d5ea49f2d257d12();
}

function function_6426611d832e8905() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  level utility::flag_set("flag_igc_answers_start");
  deactivateworldevent("VFX_Libra_Stor-Pak_Vista_Ambient");

  if(ob::nightmare()) {
    level thread ob_story_mission_utils::function_ecbb860d6714e9f3(0, 0);
  }

  level thread function_5ba8cc40907cdcf8();
  level utility::flag_wait("flag_igc_answers_done");
  waitframe();

  if(ob::nightmare()) {
    level thread ob_story_mission_utils::function_ecbb860d6714e9f3(1, 1, 0.25);
  }
}

function function_6d5ea49f2d257d12(var_508ae914d12efc8) {
  if(isDefined(var_508ae914d12efc8)) {
    level utility::flag_wait_all_array(var_508ae914d12efc8);
  }

  screen = getEnt("answers_igc", "targetname");

  if(!isDefined(screen)) {
    return;
  }

  tag_align_answers = utility::getStruct("tag_align_answers");
  tag_align_answers.script_scenescriptbundle = "scene_sat_cin_libra_answers";
  var_3a052fe5dd4b350e = [screen.origin, screen.origin];
  var_b9376415d6b959c5 = ["facility_status::" + "sat_libra_electronics_monitor_screen_02_big", "manufacturing_status::" + "sat_libra_electronics_monitor_screen_02_big"];
  tag_align_answers scene::function_110f292f4976d4fd("shot_01", "model", var_b9376415d6b959c5, var_3a052fe5dd4b350e);
  var_3a052fe5dd4b350e = [screen.origin];
  var_b9376415d6b959c5 = ["facility_status::" + "sat_libra_electronics_monitor_screen_02_big"];
  tag_align_answers scene::function_110f292f4976d4fd("shot_04", "model", var_b9376415d6b959c5, var_3a052fe5dd4b350e);
  tag_align_answers thread scene::pre_stream(undefined, undefined, -1, "scene_sat_cin_libra_answers");
}

function function_5ba8cc40907cdcf8(player) {
  ob_story_mission_utils::function_f20a9fe6c594f5b3(1);
  ob_story_mission_utils::function_2686bb512b355040("OB_LIBRA_IGC_ANSWERS");
  tag_align_answers = utility::getStruct("tag_align_answers");
  level thread namespace_e9f211e55bd34cf6::function_96910d9608e728ce("packing_exit_door", #script_noteworthy, 1);
  level thread namespace_bb2bd5f5af696f59::function_18a76214127aea90();
  level thread function_be4f7a04a715833f();
  namespace_6d6019dc2e6fcbab::function_70013396bb42f6cc(level.players, "scene_sat_cin_libra_answers");
  tag_align_answers scene::play(undefined, undefined, "scene_sat_cin_libra_answers");
  namespace_6d6019dc2e6fcbab::function_52bc8194809997e8(level.players, "scene_sat_cin_libra_answers");
  self notify(#"interacted");
  ob_story_mission_utils::function_2686bb512b355040("OB_LIBRA_IGC_ANSWERS");
  level thread namespace_e9f211e55bd34cf6::function_96910d9608e728ce("packing_exit_door", #script_noteworthy, 0);
  ob_story_mission_utils::function_f20a9fe6c594f5b3(0);
  level utility::flag_set("flag_igc_answers_done");
}

function function_be4f7a04a715833f() {
  screen = getEnt("answers_igc", "targetname");

  if(!isDefined(screen)) {
    return;
  }

  level waittill(#"screen_02");
  namespace_e9f211e55bd34cf6::function_bd1845bf5896dd1b(screen, "facility_status", "sat_libra_electronics_monitor_screen_02_big");
  level waittill(#"screen_03");
  namespace_e9f211e55bd34cf6::function_bd1845bf5896dd1b(screen, "manufacturing_status", "sat_libra_electronics_monitor_screen_02_big");
  level waittill(#"screen_01");
  namespace_e9f211e55bd34cf6::function_bd1845bf5896dd1b(screen, "processing_status", "sat_libra_electronics_monitor_screen_02_big");
}

function private function_260a0478f4090d53() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  function_92a18d0f692a346b();
}