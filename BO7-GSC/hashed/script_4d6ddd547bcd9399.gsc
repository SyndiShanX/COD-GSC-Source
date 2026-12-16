/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4d6ddd547bcd9399.gsc
**********************************************/

#using script_148f412c569f3293;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_5ee6e4822826d120;
#using script_636bd827a012af12;
#using script_6cb474d53fa1382c;
#using script_74256c1eb0dd700f;
#using script_7e49e414c2648d6f;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_libra\mp_sat_ob_libra_lighting;

#namespace namespace_eee6457f670d8545;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_660c0da0b6a8e018", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LIBRA_IGC_PROCESSING";
  activity_common::registeractivitytype("OB_LIBRA_IGC_PROCESSING", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_IGC_PROCESSING", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_IGC_PROCESSING", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_IGC_PROCESSING", 3, &function_d4acef179eb9f9b2);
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
  activity_instance main();
  activity_instance_common::endactivity(self, 1);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_92a18d0f692a346b() {
  ob_story_mission_utils::function_689502f655e7322f("OB_LIBRA_IGC_PROCESSING");
}

function function_7b253d2a921e4cbd() {}

function start() {
  activity_instance = self;
  activity_instance function_92a18d0f692a346b();
  thread namespace_7a2ce45e3dff299a::function_2bd21e5bfd850bd0();
  level thread function_95136d109ab3ceb8();
  level thread namespace_e9f211e55bd34cf6::function_9886d86be8c62744();
  level.var_7c60caafb0bb3790 = utility::getStruct("tag_align_processing_center");
  level.var_7c60caafb0bb3790 scene::add_spawn_function(&namespace_e9f211e55bd34cf6::function_f6e6a22d6746d658, "fiftyfifty");
  level.var_7c60caafb0bb3790 scene::add_spawn_function(&namespace_e9f211e55bd34cf6::function_f6e6a22d6746d658, "enemy01");
  level.var_7c60caafb0bb3790 scene::pre_stream(undefined, undefined, -1, "scene_sat_cin_libra_processing_center");
  level thread function_fea33e63d0f156d1();
}

function function_fea33e63d0f156d1() {
  assets = [];
  distances = [];
  assets[assets.size] = "xcomp_c_sat_usa_pl_red_proto";
  distances[distances.size] = 50;

  foreach(player in level.players) {
    player thread utility::player_prestream_assets("libra_igc_processing", "model", assets, distances, -1);
  }

  level thread namespace_e9f211e55bd34cf6::function_51599a610d3dc9af("libra_igc_processing", "flag_igc_processing_done");
}

function main() {
  activity_instance = self;
  activity_instance function_92a18d0f692a346b();
  trigger = getEnt("processing_main_door", #script_noteworthy);

  if(isDefined(trigger)) {
    trigger thread scriptable_door_utility::function_9e6f32944120e733();
  }

  thread namespace_e9f211e55bd34cf6::function_7c6f64dfa8ae940c();
  thread namespace_e9f211e55bd34cf6::function_3404036aa1432445("proc_pump_room_door");
  thread namespace_e9f211e55bd34cf6::function_2bc2cecd260a5613(["hoist_interact_scene_a", "hoist_interact_scene_b"]);
  namespace_e9f211e55bd34cf6::function_c58a10af89e58f3f("enter_processing", "processing_door_interacted", &"sat_ob_story_missions/interact_unlock");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "igc_processing_waypoint_org", undefined, "igc_processing_waypoint_org_waypoint_done", undefined, undefined, 1, undefined, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
  level thread namespace_e9f211e55bd34cf6::function_776ea74dd9e92d46("processing_door_interacted", "igc_processing_waypoint_org");
  utility::flag_wait("processing_door_interacted");

  if(ob::nightmare()) {
    level thread ob_story_mission_utils::function_ecbb860d6714e9f3(0, 0);
  }

  options = spawnStruct();
  options.triggertargetname = "igc_processing_regroup_trigger";
  options.var_cf3cd026b466658c = "start_processing";
  igc_processing_regroup_org = utility::getStruct("igc_processing_regroup_org");
  level thread namespace_6d6019dc2e6fcbab::function_70013396bb42f6cc(level.players, "sat_libra_igc_processing_center");

  if(isDefined(igc_processing_regroup_org)) {
    options.Initiator = igc_processing_regroup_org;
  }

  coop::function_164d95b45992525(options);
  function_d21cd9ec01b2df47(200, "WorldAndHud", (0, 0, 0));
  wait 0.25;

  foreach(player in level.players) {
    player notify(#"exit");
  }

  if(isDefined(level.var_9aa249948cb5092d)) {
    foreach(interact in level.var_9aa249948cb5092d) {
      interact makeunusable();
    }

    level.var_9aa249948cb5092d = undefined;
  }

  level thread namespace_e9f211e55bd34cf6::function_32b80bf22f39a811("processing_fan", "roll", 2, "flag_boss_intro_regroup_countdown_finished", %"electronics_fan_box_lg_01_blade");
  deactivateworldevent("VFX_Libra_Labs_Calm_Ambient");
  hatch_door_a = getEnt("hatch_door_a", #targetname);

  if(isDefined(hatch_door_a)) {
    hatch_door_a hide();
  }

  hatch_door_b = getEnt("hatch_door_b", #targetname);

  if(isDefined(hatch_door_b)) {
    hatch_door_b hide();
  }

  cradle_sphere_pipe = getEnt("cradle_sphere_pipe", #targetname);

  if(isDefined(cradle_sphere_pipe)) {
    cradle_sphere_pipe hide();
  }

  cradle_sphere = getEnt("cradle_sphere", #targetname);

  if(isDefined(cradle_sphere)) {
    cradle_sphere hide();
  }

  level thread namespace_e9f211e55bd34cf6::function_96910d9608e728ce("processing_main_door", #script_noteworthy, 1);
  ob_story_mission_utils::function_f20a9fe6c594f5b3(1);
  ob_story_mission_utils::function_2686bb512b355040("OB_LIBRA_PROCESSING_DOORS");
  level thread namespace_bb2bd5f5af696f59::function_f89e87cea1bfa588();
  level thread function_dd9990ab4e901ee1();

  if(isDefined(level.var_7c60caafb0bb3790)) {
    utility::flag_set("flag_igc_processing_start");
    level.var_7c60caafb0bb3790 scene::play(undefined, undefined, "scene_sat_cin_libra_processing_center");
  }

  hatch_door_a = getEnt("hatch_door_a", #targetname);

  if(isDefined(hatch_door_a)) {
    hatch_door_a show();
  }

  hatch_door_b = getEnt("hatch_door_b", #targetname);

  if(isDefined(hatch_door_b)) {
    hatch_door_b show();
  }

  cradle_sphere_pipe = getEnt("cradle_sphere_pipe", #targetname);

  if(isDefined(cradle_sphere_pipe)) {
    cradle_sphere_pipe show();
  }

  cradle_sphere = getEnt("cradle_sphere", #targetname);

  if(isDefined(cradle_sphere)) {
    cradle_sphere show();
  }

  level thread namespace_e9f211e55bd34cf6::function_96910d9608e728ce("processing_main_door", #script_noteworthy, 0);
  thread namespace_e9f211e55bd34cf6::function_3404036aa1432445("processing_alt_door", 1, 0, 1);
  function_2fd33a3b1faebfe0();
  ob_story_mission_utils::function_2686bb512b355040("OB_LIBRA_PROCESSING_DOORS");
  utility::flag_set("flag_igc_processing_done");
  ob_story_mission_utils::function_f20a9fe6c594f5b3(0);
  level thread namespace_6d6019dc2e6fcbab::function_52bc8194809997e8(level.players, "sat_libra_igc_processing_center");
  waitframe();

  if(ob::nightmare()) {
    level thread ob_story_mission_utils::function_ecbb860d6714e9f3(1, 1, 0.25);
  }
}

function function_dd9990ab4e901ee1() {
  level waittill(#"5050_hit_door_button");
  trigger = getEnt("processing_main_door", #script_noteworthy);

  if(isDefined(trigger)) {
    trigger scriptable_door_utility::function_9e6f32944120e733();
  }
}

function function_2fd33a3b1faebfe0() {
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_weapon_processing", "flag_igc_boss_intro_done");
  var_884325f77dcfcbee = utility::getStructArray("ability_struct_processing", "targetname");
  i = 0;

  foreach(var_ddf418d05908b2d6 in var_884325f77dcfcbee) {
    switch (i) {
      case 0:
        thread namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(var_ddf418d05908b2d6.origin, "super_bubble_shield", "super_war_machine", #"default");
        break;
      case 1:
        thread namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(var_ddf418d05908b2d6.origin, "super_overcharge", "super_black_hat", #"tactical");
        break;
    }

    i++;
  }
}

function function_95136d109ab3ceb8() {
  processing_alt_door = getEnt("processing_alt_door", #script_noteworthy);

  if(isDefined(processing_alt_door)) {
    processing_alt_door thread scriptable_door_utility::function_9e6f32944120e733();
  }
}