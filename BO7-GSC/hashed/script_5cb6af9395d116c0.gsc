/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5cb6af9395d116c0.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using script_191ba368ff79359f;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_208a12cbcccbfa63;
#using script_24ca45b70d66c3c3;
#using script_4e2becc40a3e7251;
#using scripts\mp\ob\systems\ob_activity_manager.gsc;
#using script_636bd827a012af12;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using script_cdbbc61db6e8ab4;
#using script_df8c162c8d4de02;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\math;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_collision;
#using scripts\mp\damage;
#using scripts\mp\gametypes\ob;
#using scripts\mp\mp_agent_damage;

#namespace Scorpio;

function function_765d5611b3f752e() {}

function private autoexec __init__system__() {
  system::register(#"hash_e3da154112af8c29", undefined, undefined, &post_main);
}

function autoexec init() {
  level.var_f101738a21c4e19 = 1;
}

function post_main() {
  if(function_4ab01cfee124a691()) {
    return;
  }

  utility::add_fx("dust_kickup", "vfx_sat_sco_robot_footstep_dust_3");
  utility::add_fx("scorpio_laser", "vfx_sat_sco_eye_beam_1");
  utility::add_fx("scorpio_pad_enabled", "vfx_sat_ob_scorpio_footstomp_indicator");
  utility::add_fx("scorpio_pad_disabled", "vfx_sat_levels_mp_sat_scar_electrical_fire_1");
  utility::add_fx("scorpio_summon_portal", "vfx_sat_sco_robot_summon_portal_1");
  utility::add_fx("scorpio_summon_dust", "vfx_sat_sco_robot_summon_dust_1_chd_1");
  utility::add_fx("scorpio_summon_laser", "vfx_sat_sco_robot_summon_laser_1");
  utility::add_fx("headlaunch_start", "vfx_sat_sco_robot_headlaunch_start");
  utility::add_fx("headlaunch_eject", "vfx_sat_sco_robot_headlaunch_eject");
  utility::add_fx("headlaunch_wind_down", "vfx_sat_sco_robot_headlaunch_wind_down_1");
  utility::add_fx("vfx_sat_sco_robot_ext_pad_pulse_1", "vfx_sat_sco_robot_ext_pad_pulse_1");
  utility::add_fx("scorpio_portal_start", "vfx_sat_sco_cradle_portal_1_start");
  utility::add_fx("scorpio_portal_loop", "vfx_sat_sco_cradle_portal_1_loop");
  utility::add_fx("scorpio_portal_end", "vfx_sat_sco_cradle_portal_1_end");
  utility::add_fx("scorpio_back_thrusters", "vfx_sat_sco_robot_exit_eject_back_1");
  utility::add_fx("scorpio_calf_thrusters", "vfx_sat_sco_robot_exit_eject_back_2");
  utility::add_fx("scorpio_foot_thrusters", "vfx_sat_sco_robot_exit_eject");
  function_7d36e012de961e91();
  level thread namespace_44fbd164fa2341e3::function_b94262a07ef51ab8();
  level thread function_6f222930cea290e2();
  level thread audio_utility::snd_transient_load("mp_sat_ob_scorpio");
  activity_common::registeractivitytype("REV_OB_SCORPIO_UNLOCK", &namespace_a92de33d6249d840::activity_type_init);
}

function private function_4ab01cfee124a691() {
  if(getdvarint(@ "hash_966b52e88462c2bb", 0) != 0) {
    return false;
  }

  var_bb86f77304f193c4 = ob::function_8e85a31e9afefe86();

  if(!isDefined(var_bb86f77304f193c4) || var_bb86f77304f193c4.var_69c82bbd1c5287e8) {
    return false;
  }

  return true;
}

function function_6f222930cea290e2() {
  level endon(#"game_ended");

  while(true) {
    var_841db40a276d4ace = getdvarint(@ "hash_2c79bf8106ddb5da", 0);

    if(var_841db40a276d4ace != 0) {
      if(var_841db40a276d4ace == 1) {
        level.var_8298d611f5a35dc6 = "path_01";
      } else if(var_841db40a276d4ace == 2) {
        level.var_8298d611f5a35dc6 = "path_02";
      } else {
        waitframe();
        continue;
      }

      level thread function_2737405cf9fb2a23();
      function_41c0ac831f272407();
      break;
    }

    waitframe();
  }
}

function function_41c0ac831f272407() {
  level endon(#"game_ended");
  level.var_2269853965fd4bfd = [];
  utility::flag_wait("scriptables_ready");
  utility::flag_wait("scorpio_portal_hold_complete");
  level thread namespace_a7a9f4ecc1918e3e::function_e42b96423718d54d();
  level thread function_a27c0cf916cfba2c();
  utility::flag_wait("scorpio_setup_complete");

  if(level.var_8298d611f5a35dc6 == "path_01") {
    thread function_3cffc07b3e2ef150(1);
  } else if(level.var_8298d611f5a35dc6 == "path_02") {
    thread function_3cffc37b3e2ef7e9(1);
  }

  wait 13;
  level thread function_f9203494383ed4b1();
  level thread function_f98e0d774c4f64f7();
  var_aa1fa600eef3ee13 = ["scorpio_arrival_5050", "scorpio_arrival_samy", "scorpio_arrival_davi", "scorpio_arrival_harp"];
  overlord::playevent(utility::array_random(var_aa1fa600eef3ee13), level.players);
}

function function_ed9efed66337594e() {
  while(true) {
    tag_origin = level.var_12293405e87c42f3 gettagorigin("tag_origin");
    var_104db13dacd0e2a0 = level.var_12293405e87c42f3 gettagorigin("j_head");
    var_104db13dacd0e2a0 = (var_104db13dacd0e2a0[0], var_104db13dacd0e2a0[1], tag_origin[2]);

    sphere(tag_origin, 64, (1, 0, 0), 0, 1000);
    sphere(var_104db13dacd0e2a0, 64, (0, 1, 0), 0, 1000);

    waitframe();
  }
}

function function_f9203494383ed4b1() {
  level endon(#"game_ended");
  level.var_b31be9ee920fbdff = spawnStruct();
  level.var_b31be9ee920fbdff.var_9be376218db54aba = "sat_ob_objectivemarker_scorpio";
  level.var_b31be9ee920fbdff ob_story_mission_utils::function_804834359f20ef5a(level.var_484ef06c444dad6, 1000);
  function_2b8e3d3ae2a6414a(level.var_b31be9ee920fbdff.var_b8a81212f5cac515[0], 0);
  var_69d5f874185e2a53 = function_43b5ed5a14a56573(#"hash_44b3eaaef88d4051", %"hovercard:hovercard_sat_ob_we_scorpio");
  function_3f1a6a0ae5901866(level.var_b31be9ee920fbdff.var_b8a81212f5cac515[0], var_69d5f874185e2a53);
  function_771fb62e0d43ad8(level.var_b31be9ee920fbdff.var_b8a81212f5cac515[0], &"sat_ob_activities/scorpio_unlock");
  level.var_12293405e87c42f3 utility::waittill_any("scorpio_reached_end", "head_launch_started", "scorpio_deleted");
  level.var_b31be9ee920fbdff ob_story_mission_utils::function_356faab252b1720a(level.var_b31be9ee920fbdff.var_b8a81212f5cac515[0]);
  level.var_b31be9ee920fbdff = undefined;
}

function function_2737405cf9fb2a23() {
  var_923925d65caa7ceb = (0, 0, 73000);
  var_5deeda051a503a65 = (0, 90, 0);

  if(level.var_8298d611f5a35dc6 == "path_01") {
    var_923925d65caa7ceb = (13500.6, -1978.49, 23000.2);
  } else if(level.var_8298d611f5a35dc6 == "path_02") {
    var_923925d65caa7ceb = (58993.4, 25661.6, 23770.9);
  }

  var_f14f8839c076cee6 = utility::spawn_tag_origin(var_923925d65caa7ceb, var_5deeda051a503a65);
  var_f14f8839c076cee6 forcenetfieldhighlod(1);
  var_f14f8839c076cee6 show();
  var_658718c7ae46b119 = utility::spawn_tag_origin(var_923925d65caa7ceb, var_5deeda051a503a65);
  var_658718c7ae46b119 forcenetfieldhighlod(1);
  var_658718c7ae46b119 show();
  var_8e300649fc7e6292 = playFXOnTag(utility::getfx("scorpio_portal_start"), var_f14f8839c076cee6, "tag_origin");
  var_aaf4daa5dd9b4906 = playFXOnTag(utility::getfx("scorpio_portal_loop"), var_658718c7ae46b119, "tag_origin");
  var_67e45f42f4102a9 = spawnquestcircle("scorpio_landing_danger_zone", var_923925d65caa7ceb[0], var_923925d65caa7ceb[1], 2500);
  var_67e45f42f4102a9 show();
  wait 10;
  utility::flag_set("scorpio_portal_hold_complete");
  utility::flag_wait("scorpio_setup_complete");
  wait 11.65;
  var_67e45f42f4102a9 questcirclefadeout(0.3);
  var_658718c7ae46b119 delete();
  var_3e6fb58f71ba3835 = playFXOnTag(utility::getfx("scorpio_portal_end"), var_f14f8839c076cee6, "tag_origin");
  wait 2;
  var_f14f8839c076cee6 delete();
  var_67e45f42f4102a9 delete();
}

function function_7d36e012de961e91() {
  setdvarifuninitialized(@ "hash_966b52e88462c2bb", 0);
  setdvarifuninitialized(@ "hash_94cbb4c508c0230c", 0);
  setdvarifuninitialized(@ "hash_a407eeb293c5adca", 0);
  setdvarifuninitialized(@ "hash_26c0d3d10c872389", 0);
  setdvarifuninitialized(@ "hash_2c79bf8106ddb5da", 0);
  setdvarifuninitialized(@ "hash_c5e11249d8a43d1c", 0);
  setdvarifuninitialized(@ "hash_24890fbfc9921ecf", 0);
  setdvarifuninitialized(@ "hash_b3516b8c376d659e", 1);
  setdvarifuninitialized(@ "hash_e13b1ba78c68a912", 9);
  setdvarifuninitialized(@ "hash_f4cd847bec922ddc", 25);
  setdvarifuninitialized(@ "hash_df1d7e89e4403500", 0.89);
}

function function_85339b0492d85e19() {
  level.var_56174d118d349e38 = ["J_Ball_RI", "J_Ball_LE", "J_Knee_RI", "J_Knee_LE", "J_Knee_RI_01", "J_Knee_LE_01", "J_Hip_RI", "J_Hip_LE", "J_SpineLower", "J_SpineLower_01", "J_SpineLower_02", "J_Neck", "J_Head", "J_Head_01", "J_Head_02", "J_Shoulder_RI", "J_Shoulder_LE", "J_Elbow_RI", "J_Elbow_LE", "J_Wrist_RI", "J_Wrist_LE"];
  level thread function_13d9f2ae0850110f(level.var_56174d118d349e38);
}

function function_f98e0d774c4f64f7() {
  activity_common::registeractivitytype("OB_SCORPIO_INTERIOR", &scorpio_interior::activity_type_init);
  namespace_9085ae059032a84f::function_2c1f6f3cc3322582(["OB_SCORPIO_INTERIOR"]);

  if(isDefined(level.activities.definitions["OB_SCORPIO_INTERIOR"])) {
    var_380798684b2af534 = level.var_e607236b193eb0c1.var_5992a4946aeeca5a["OB_SCORPIO_INTERIOR"];

    if(var_380798684b2af534) {
      level.var_c5a2e1a03b6f1360 = namespace_f072bc6489450c19::function_d65108bd52726c7c(var_380798684b2af534, undefined);
    } else {
      level.var_c5a2e1a03b6f1360 = activity_instance_common::createactivityinstance("OB_SCORPIO_INTERIOR", "OB_SCORPIO_INTERIOR", undefined, undefined);
    }

    var_6e8d29ed6996f619 = getEnt("scorpio_interior_capacity_trigger", #targetname);

    if(var_6e8d29ed6996f619) {
      trigger::makeenterexittrigger(var_6e8d29ed6996f619, &scorpio_interior::function_f9500965257e57b, &scorpio_interior::function_9fbddfbbf295038d);
      level.var_12293405e87c42f3.var_6e8d29ed6996f619 = var_6e8d29ed6996f619;
    }

    if(getdvarint(@ "hash_26c0d3d10c872389", 0)) {
      level thread function_3fd71c50516e7d68();
    }

    level thread scorpio_interior::function_51f6f87147d0f666();
  }
}

function function_3fd71c50516e7d68() {
  level.var_12293405e87c42f3 endon(#"scorpio_reached_end");

  while(true) {
    level.var_12293405e87c42f3 waittill(#"hash_18cd2e6280f3513f");
    currentactivitystate = level.var_c5a2e1a03b6f1360.state;

    if(level.var_c5a2e1a03b6f1360 && currentactivitystate == "Active") {
      activity_instance_common::endactivity(level.var_c5a2e1a03b6f1360, 0);
    }

    wait 3;
    level.var_c5a2e1a03b6f1360 = activity_instance_common::createactivityinstance("OB_SCORPIO_INTERIOR", "OB_SCORPIO_INTERIOR", undefined, undefined);
  }
}

function function_96429c231e4af458() {
  if(!isDefined(level.var_12293405e87c42f3)) {
    return;
  }

  if(!isDefined(level.var_fbf7cc0b4bd1550e)) {
    return;
  }

  utility::flag_wait("scorpio_exterior_setup_complete");

  if(activity_instance_common::getactivitystate(level.var_c5a2e1a03b6f1360) == "Active") {
    activity_instance_common::endactivity(level.var_c5a2e1a03b6f1360, 0);
  }

  if(activity_instance_common::getactivitystate(level.var_9cce94d30c98a2e4) == "Active") {
    activity_instance_common::endactivity(level.var_9cce94d30c98a2e4, 0);
  }

  if(isDefined(level.var_12293405e87c42f3.var_5985c181f654ff)) {
    level notify(#"scorpio_beam_stop");

    if(isent(level.var_12293405e87c42f3.var_9e99c8d96f734af8)) {
      level.var_12293405e87c42f3.var_9e99c8d96f734af8 delete();
    }

    if(isDefined(level.var_12293405e87c42f3.var_5985c181f654ff)) {
      level.var_12293405e87c42f3.var_5985c181f654ff delete();
    }
  }

  var_6af9eb55dc6272f7 = function_6ea883a716590a21();

  foreach(values in var_6af9eb55dc6272f7) {
    var_276e0e225b4705eb = getEntArray(tolower(values[0]), #script_noteworthy);

    foreach(var_c56d251fe3f8651a in var_276e0e225b4705eb) {
      var_c56d251fe3f8651a delete();
    }
  }

  foreach(ent in level.var_fbf7cc0b4bd1550e) {
    ent delete();
  }

  namespace_a7a9f4ecc1918e3e::function_b64c323c1034ffb0();
  utility::flag_wait("scorpio_exterior_clean_up_complete");

  foreach(player in level.players) {
    player namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
  }

  var_65ed3f6f3bb83344 = function_e946f45d5b49a29();

  foreach(var_d38f8cf694e917f1 in var_65ed3f6f3bb83344) {
    var_d38f8cf694e917f1 delete();
  }

  level.var_6b79638bcf01eb70 = level.var_12293405e87c42f3 gettagorigin("tag_portal");
  level.var_f13489770f3b6129 = level.var_12293405e87c42f3.angles;
  level.var_12293405e87c42f3 delete();
  level thread audio_utility::snd_transient_unload("mp_sat_ob_scorpio");
  level.var_87fa9d98641183a9 delete();
  level.var_cca761f05769a6b1 = undefined;
  level.var_10d912f075d4d913 = undefined;
  level notify(#"scorpio_deleted");

  iprintlnbold("<dev string:x24>");
}

function function_a56f62cf3cc7e2f7() {}

function function_e9bb3f083bad9058(animrate) {
  self notify(#"hash_4f85ba06340418e2");
  self endon(#"hash_4f85ba06340418e2");
  self endon(#"scorpio_walk_stop");
  var_d95317a1d6284fea = undefined;

  while(true) {
    while(namespace_44fbd164fa2341e3::function_8d8e52699754b9c7(self)) {
      waitframe();
    }

    var_b327bee31bde6dde = level.var_cca761f05769a6b1.scenedata.sceneobjectdata[0].activeanimation;

    if(!(var_b327bee31bde6dde == var_d95317a1d6284fea) && isDefined(var_b327bee31bde6dde)) {
      var_d95317a1d6284fea = var_b327bee31bde6dde;
      self setanimrate(var_b327bee31bde6dde, animrate);
      continue;
    }

    waitframe();
  }
}

function function_3cffc07b3e2ef150(var_a52b9e940257c2f7) {
  self notify(#"hash_61f09d505c6ed829");
  self endon(#"hash_61f09d505c6ed829");

  if(!isDefined(level.var_12293405e87c42f3)) {
    return;
  }

  if(!isDefined(level.var_fbf7cc0b4bd1550e)) {
    return;
  }

  if(!var_a52b9e940257c2f7) {
    function_731dc0dcbf1e744b();
  }

  level endon(#"scorpio_scene_stopped");
  level endon(#"scorpio_deleted");
  level.var_cca761f05769a6b1.origin = (0, 0, 0);
  level.var_cca761f05769a6b1.angles = (0, 0, 0);
  level.var_cca761f05769a6b1 scene::set_scriptbundle("scene_sat_wc_scorpio_path01");

  foreach(var_4a1ad098d589a970 in level.var_56174d118d349e38) {
    level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, var_4a1ad098d589a970, "scorpio", 1);
  }

  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_stomp", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_stomp_loop", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_headlaunch", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level, "scorpio_beam_start", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level, "scorpio_beam_stop", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_walk_start", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_walk_stop", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_path_start", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_exit_finish", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_slow_down", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_pause", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level, "scorpio_attack_beam", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_stomp_a", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_stomp_b", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_laser_a", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_laser_b", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_foot_thruster_note", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_back_thruster_note", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_calf_thruster_left_note", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_calf_thruster_right_note", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_footstep_notify_left", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_footstep_notify_right", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level, "scorpio_landed_notify_note_left", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level, "scorpio_landed_notify_note_right", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_special_stomp_attack_notify_note", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_special_stomp_retract_notify_note", "scorpio", 1);
  level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]);
  wait 10;
  level function_4ae2405defa657d();
  level.var_12293405e87c42f3 waittill(#"scorpio_walk_stop");

  if(utility::flag("scorpio_completed")) {
    level.var_c1808a4a618b4b31 = "xcam_path01_a";
    level thread function_7b0eafec10ba8ea7();
    utility::flag_set("scorpio_headlaunch_ready");
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [18, 19]);
    utility::flag_wait("scorpio_headlaunch_complete");
    wait 1;
    utility::flag_set("play_head_launch_xcam");
    level.var_cca761f05769a6b1 scene::stop();
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [20]);
    return;
  }

  utility::flag_set("scorpio_in_attack_anim");
  level.var_12293405e87c42f3 notify(#"scorpio_stomp_a");
  level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [12, 13]);
  wait 10.133;
  wait getdvarfloat(@ "hash_e13b1ba78c68a912", 0);
  level.var_12293405e87c42f3 notify(#"scorpio_laser_a");
  level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [14]);
  level notify(#"scorpio_attack_beam");
  level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [15, 16]);
  wait 11.3333;
  level.var_12293405e87c42f3 thread function_232cdd9c622061e4();
  wait getdvarfloat(@ "hash_f4cd847bec922ddc", 0);
  level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [17]);
  level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31]);
  utility::flag_clear("scorpio_in_attack_anim");
  level.var_12293405e87c42f3 waittill(#"scorpio_walk_stop");

  if(utility::flag("scorpio_completed")) {
    level.var_c1808a4a618b4b31 = "xcam_path_01_b";
    level thread function_7b0eafec10ba8ea7();
    utility::flag_set("scorpio_headlaunch_ready");
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [38, 39]);
    utility::flag_wait("scorpio_headlaunch_complete");
    wait 1;
    utility::flag_set("play_head_launch_xcam");
    level.var_cca761f05769a6b1 scene::stop();
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [40]);
    return;
  }

  utility::flag_set("scorpio_in_attack_anim");
  level.var_12293405e87c42f3 notify(#"scorpio_stomp_b");
  level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [32, 33]);
  wait 10.133;
  wait getdvarfloat(@ "hash_e13b1ba78c68a912", 0);
  level.var_12293405e87c42f3 notify(#"scorpio_laser_b");
  level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [34]);
  level notify(#"scorpio_attack_beam");
  level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [35, 36]);
  wait 11.3447;
  level.var_12293405e87c42f3 thread function_232cdd9c622061e4();
  wait getdvarfloat(@ "hash_f4cd847bec922ddc", 0);
  level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [37]);
  level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54]);
  utility::flag_clear("scorpio_in_attack_anim");
  level.var_12293405e87c42f3 waittill(#"scorpio_walk_stop");
  level.var_12293405e87c42f3 notify(#"scorpio_reached_end");

  if(utility::flag("scorpio_completed")) {
    level.var_c1808a4a618b4b31 = "xcam_path_01_c";
    level thread function_7b0eafec10ba8ea7();
    utility::flag_set("scorpio_headlaunch_ready");
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [55, 56]);
    utility::flag_wait("scorpio_headlaunch_complete");
    wait 1;
    utility::flag_set("play_head_launch_xcam");
    level.var_cca761f05769a6b1 scene::stop();
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [57]);
    return;
  }

  level.var_cca761f05769a6b1 scene::stop();
  level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [58]);
  level thread function_62f95e2fecd0040c();
  level.var_12293405e87c42f3 thread function_aca4d0dab8ca4783();
  level.var_12293405e87c42f3 waittill(#"scorpio_exit_finish");
  level thread function_af48c80740390e44();
  level thread function_7506e332e0d6fc61();

  if(!getdvarint(@ "hash_26c0d3d10c872389", 0)) {
    function_96429c231e4af458();
    return;
  }
}

function function_3cffc37b3e2ef7e9(var_a52b9e940257c2f7) {
  self notify(#"hash_3d56322bf1960670");
  self endon(#"hash_3d56322bf1960670");

  if(!isDefined(level.var_12293405e87c42f3)) {
    return;
  }

  if(!isDefined(level.var_fbf7cc0b4bd1550e)) {
    return;
  }

  if(!var_a52b9e940257c2f7) {
    function_731dc0dcbf1e744b();
  }

  level endon(#"scorpio_scene_stopped");
  level endon(#"scorpio_deleted");
  level.var_cca761f05769a6b1.origin = (0, 0, 0);
  level.var_cca761f05769a6b1.angles = (0, 0, 0);
  level.var_cca761f05769a6b1 scene::set_scriptbundle("scene_sat_wc_scorpio_path02");

  foreach(var_4a1ad098d589a970 in level.var_56174d118d349e38) {
    level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, var_4a1ad098d589a970, "scorpio", 1);
  }

  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_stomp", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_stomp_loop", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_headlaunch", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level, "scorpio_beam_start", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level, "scorpio_beam_stop", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_walk_start", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_walk_stop", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_path_start", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_exit_finish", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_slow_down", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_pause", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level, "scorpio_attack_beam", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_stomp_a", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_stomp_b", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_laser_a", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_laser_b", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_foot_thruster_note", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_back_thruster_note", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_calf_thruster_left_note", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_calf_thruster_right_note", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_footstep_notify_left", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_footstep_notify_right", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level, "scorpio_landed_notify_note_left", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level, "scorpio_landed_notify_note_right", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_special_stomp_attack_notify_note", "scorpio", 1);
  level.var_cca761f05769a6b1 scene::function_26e9262444e640fb(level.var_12293405e87c42f3, "scorpio_special_stomp_retract_notify_note", "scorpio", 1);
  level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]);
  wait 10;
  level function_4ae2405defa657d();
  level.var_12293405e87c42f3 waittill(#"scorpio_walk_stop");

  if(utility::flag("scorpio_completed")) {
    level.var_c1808a4a618b4b31 = "xcam_path_02_a";
    level thread function_7b0eafec10ba8ea7();
    utility::flag_set("scorpio_headlaunch_ready");
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [18, 19]);
    utility::flag_wait("scorpio_headlaunch_complete");
    wait 1;
    utility::flag_set("play_head_launch_xcam");
    level.var_cca761f05769a6b1 scene::stop();
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [20]);
    return;
  }

  utility::flag_set("scorpio_in_attack_anim");
  level.var_12293405e87c42f3 notify(#"scorpio_stomp_a");
  level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [12, 13]);
  wait 10.133;
  wait getdvarfloat(@ "hash_e13b1ba78c68a912", 0);
  level.var_12293405e87c42f3 notify(#"scorpio_laser_a");
  level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [14]);
  level notify(#"scorpio_attack_beam");
  level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [15, 16]);
  wait 11.3333;
  level.var_12293405e87c42f3 thread function_232cdd9c622061e4();
  wait getdvarfloat(@ "hash_f4cd847bec922ddc", 0);
  level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [17]);
  level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31]);
  utility::flag_clear("scorpio_in_attack_anim");
  level.var_12293405e87c42f3 waittill(#"scorpio_walk_stop");

  if(utility::flag("scorpio_completed")) {
    level.var_c1808a4a618b4b31 = "xcam_path_02_b";
    level thread function_7b0eafec10ba8ea7();
    utility::flag_set("scorpio_headlaunch_ready");
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [38, 39]);
    utility::flag_wait("scorpio_headlaunch_complete");
    wait 1;
    utility::flag_set("play_head_launch_xcam");
    level.var_cca761f05769a6b1 scene::stop();
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [40]);
    return;
  }

  utility::flag_set("scorpio_in_attack_anim");
  level.var_12293405e87c42f3 notify(#"scorpio_stomp_b");
  level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [32, 33]);
  wait 10.133;
  wait getdvarfloat(@ "hash_e13b1ba78c68a912", 0);
  level.var_12293405e87c42f3 notify(#"scorpio_laser_b");
  level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [34]);
  level notify(#"scorpio_attack_beam");
  level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [35, 36]);
  wait 11.3447;
  level.var_12293405e87c42f3 thread function_232cdd9c622061e4();
  wait getdvarfloat(@ "hash_f4cd847bec922ddc", 0);
  level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [37]);
  level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51]);
  utility::flag_clear("scorpio_in_attack_anim");
  level.var_12293405e87c42f3 waittill(#"scorpio_walk_stop");
  level.var_12293405e87c42f3 notify(#"scorpio_reached_end");

  if(utility::flag("scorpio_completed")) {
    level.var_c1808a4a618b4b31 = "xcam_path_02_c";
    level thread function_7b0eafec10ba8ea7();
    utility::flag_set("scorpio_headlaunch_ready");
    level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [52, 53]);
    utility::flag_wait("scorpio_headlaunch_complete");
    wait 1;
    utility::flag_set("play_head_launch_xcam");
    level.var_cca761f05769a6b1 scene::stop();
    level.var_cca761f05769a6b1 scene::play(level.var_12293405e87c42f3, [54]);
    return;
  }

  level.var_cca761f05769a6b1 scene::stop();
  level.var_cca761f05769a6b1 thread scene::play(level.var_12293405e87c42f3, [55]);
  level thread function_62f95e2fecd0040c();
  level.var_12293405e87c42f3 thread function_aca4d0dab8ca4783();
  level.var_12293405e87c42f3 waittill(#"scorpio_exit_finish");
  level thread function_af48c80740390e44();
  level thread function_7506e332e0d6fc61();

  if(!getdvarint(@ "hash_26c0d3d10c872389", 0)) {
    function_96429c231e4af458();
    return;
  }
}

function function_876f13f543032ce2() {
  level endon(#"game_ended");
  level endon(#"scorpio_deleted");

  if(!isDefined(level.var_12293405e87c42f3)) {
    return;
  }

  if(!isDefined(level.var_fbf7cc0b4bd1550e)) {
    return;
  }

  waittillframeend();

  if(utility::flag("scorpio_headlaunch_ready")) {
    return;
  }

  level.var_12293405e87c42f3 notify(#"head_launch_started");
  headlaunch_wind_down = playFXOnTag(utility::getfx("headlaunch_wind_down"), level.var_12293405e87c42f3, "j_neck");
  level.var_12293405e87c42f3 utility::playsoundontag("evt_scorpio_head_steam_manual", "j_neck");
  var_6b9b924693dc6215 = level.var_12293405e87c42f3 gettagorigin("TAG_HEAD_THRUSTER", 0, 1, 0);
  var_8973e446aa0b060f = level.var_12293405e87c42f3 gettagangles("TAG_HEAD_THRUSTER", 0, 1, 0);
  var_e1c8af41d301fdd2 = utility::spawn_tag_origin(var_6b9b924693dc6215, var_8973e446aa0b060f + (-90, 0, -35));
  var_e1c8af41d301fdd2 forcenetfieldhighlod(1);
  var_e1c8af41d301fdd2 show();
  var_e1c8af41d301fdd2 linkTo(level.var_484ef06c444dad6);
  var_d4e6fd811a785f39 = utility::spawn_tag_origin(var_6b9b924693dc6215, var_8973e446aa0b060f + (-90, 0, 90));
  var_d4e6fd811a785f39 forcenetfieldhighlod(1);
  var_d4e6fd811a785f39 show();
  var_d4e6fd811a785f39 linkTo(level.var_484ef06c444dad6, "tag_origin", (0, 0, -255), (-90, -20, 90));
  level.var_484ef06c444dad6 notify(#"hash_8b72a8ba4c61c21a");
  level.var_10d912f075d4d913 scene::set_scriptbundle("sat_wc_cin_scorpio_head_launch_modular");
  level.var_10d912f075d4d913 scene::add_spawn_function(&function_4188585d548a9f7b, "root_model");
  level.var_484ef06c444dad6.animname = "visible_head_model";
  var_9870354b7527f8ac = level.var_12293405e87c42f3 gettagangles("tag_origin", 0, 0, 0);
  var_b0f7a28f027442f2 = (level.var_484ef06c444dad6.angles[2], var_9870354b7527f8ac[1], level.var_484ef06c444dad6.angles[0]);
  level.var_10d912f075d4d913.origin = level.var_484ef06c444dad6.origin;
  level.var_10d912f075d4d913.angles = var_b0f7a28f027442f2;
  level.var_10d912f075d4d913 thread scene::play(level.var_484ef06c444dad6);
  utility::flag_set("play_head_launch_xcam");
  level thread function_de01b83522af2d22();
  level thread function_7b0eafec10ba8ea7();
  waitframe();
  waitframe();
  headlaunch_start = playFXOnTag(utility::getfx("headlaunch_start"), var_e1c8af41d301fdd2, "tag_origin");
  headlaunch_eject = playFXOnTag(utility::getfx("headlaunch_eject"), var_d4e6fd811a785f39, "tag_origin");
  wait 5;
  var_e1c8af41d301fdd2 delete();
  wait 7;
  var_d4e6fd811a785f39 delete();
  level.var_484ef06c444dad6 hide();
  level.var_484ef06c444dad6 notify(#"hash_1dab590150433326");
}

function function_de01b83522af2d22() {
  level endon(#"game_ended");
  level endon(#"scorpio_deleted");
  level endon(#"hash_46d979e99b83c66e");
  level.var_12293405e87c42f3 waittill(#"scorpio_slow_down");
  level.var_12293405e87c42f3 childthread function_e9bb3f083bad9058(0.65);
  level.var_12293405e87c42f3 waittill(#"scorpio_pause");
  level.var_cca761f05769a6b1 scene::pause();
}

function function_4188585d548a9f7b() {
  level endon(#"game_ended");
  level endon(#"scorpio_deleted");

  if(!isDefined(self)) {
    waitframe();
  }

  self hide();
  level.var_484ef06c444dad6 waittill(#"hash_1dab590150433326");

  if(isDefined(self)) {
    self delete();
  }
}

function function_aca4d0dab8ca4783() {
  var_afe25c4f31a4fc40 = ["TAG_CALF_THRUSTER_INNER_LE", "TAG_CALF_THRUSTER_OUTER_LE", "TAG_CALF_THRUSTER_INNER_RI", "TAG_CALF_THRUSTER_OUTER_RI", "TAG_BACK_THRUSTER_LE", "TAG_BACK_THRUSTER_RI", "J_Ankle_LE", "J_Ankle_RI"];

  foreach(var_e8bf9e011dda5ba8 in var_afe25c4f31a4fc40) {
    var_a254670cb5d16e98 = utility::spawn_tag_origin(level.var_12293405e87c42f3 gettagorigin(var_e8bf9e011dda5ba8), level.var_12293405e87c42f3 gettagangles(var_e8bf9e011dda5ba8));
    var_a254670cb5d16e98 forcenetfieldhighlod(1);
    level.var_38f02e29dcc94c06 = arraycombine([var_a254670cb5d16e98], level.var_38f02e29dcc94c06);
    var_a254670cb5d16e98 show();
    var_a254670cb5d16e98.origin = level.var_12293405e87c42f3 gettagorigin(var_e8bf9e011dda5ba8, 0, 0, 0);
    var_a254670cb5d16e98 thread function_178c8c256e3e4af3(level.var_12293405e87c42f3, var_e8bf9e011dda5ba8);

    if(var_e8bf9e011dda5ba8 == "TAG_BACK_THRUSTER_LE" || var_e8bf9e011dda5ba8 == "TAG_BACK_THRUSTER_RI") {
      level.var_12293405e87c42f3 thread function_10db406f78a390dc(var_a254670cb5d16e98);
    }

    if(var_e8bf9e011dda5ba8 == "J_Ankle_LE") {
      level.var_12293405e87c42f3 thread function_7b42ec57ceb32feb(var_a254670cb5d16e98);
    }

    if(var_e8bf9e011dda5ba8 == "J_Ankle_RI") {
      level.var_12293405e87c42f3 thread function_7b42ec57ceb32feb(var_a254670cb5d16e98);
    }

    if(var_e8bf9e011dda5ba8 == "TAG_CALF_THRUSTER_INNER_LE" || var_e8bf9e011dda5ba8 == "TAG_CALF_THRUSTER_OUTER_LE") {
      level.var_12293405e87c42f3 thread function_695b9abfb190b4e9(var_a254670cb5d16e98);
    }

    if(var_e8bf9e011dda5ba8 == "TAG_CALF_THRUSTER_INNER_RI" || var_e8bf9e011dda5ba8 == "TAG_CALF_THRUSTER_OUTER_RI") {
      level.var_12293405e87c42f3 thread function_9fd1c96e5bd03012(var_a254670cb5d16e98);
    }
  }
}

function function_10db406f78a390dc(var_c16e8946d253c0ce) {
  utility::waittill_any("scorpio_back_thruster_note");
  waitframe();
  playFXOnTag(utility::getfx("scorpio_back_thrusters"), var_c16e8946d253c0ce, "tag_origin");
  destroynavobstacle(self.var_e023411c3b1ebf6c);
  destroynavobstacle(self.var_79a0119e12d98823);
}

function function_7b42ec57ceb32feb(var_c16e8946d253c0ce) {
  utility::waittill_any("scorpio_foot_thruster_note");
  waitframe();
  playFXOnTag(utility::getfx("scorpio_foot_thrusters"), var_c16e8946d253c0ce, "tag_origin");
}

function function_695b9abfb190b4e9(var_c16e8946d253c0ce) {
  utility::waittill_any("scorpio_calf_thruster_right_note");
  waitframe();
  playFXOnTag(utility::getfx("scorpio_calf_thrusters"), var_c16e8946d253c0ce, "tag_origin");
}

function function_9fd1c96e5bd03012(var_c16e8946d253c0ce) {
  utility::waittill_any("scorpio_calf_thruster_left_note");
  waitframe();
  playFXOnTag(utility::getfx("scorpio_calf_thrusters"), var_c16e8946d253c0ce, "tag_origin");
}

function function_178c8c256e3e4af3(var_1c449b21f2df9d43, bone_name) {
  level endon(#"game_ended");
  level endon(#"scorpio_deleted");

  while(self) {
    if(var_1c449b21f2df9d43 && self) {
      self.origin = var_1c449b21f2df9d43 gettagorigin(bone_name);
      self.angles = var_1c449b21f2df9d43 gettagangles(bone_name);
    }

    waitframe();
  }
}

function function_7506e332e0d6fc61() {
  foreach(var_c16e8946d253c0ce in level.var_38f02e29dcc94c06) {
    killfxontag(utility::getfx("scorpio_back_thrusters"), var_c16e8946d253c0ce, "tag_origin");
    killfxontag(utility::getfx("scorpio_calf_thrusters"), var_c16e8946d253c0ce, "tag_origin");
    killfxontag(utility::getfx("scorpio_foot_thrusters"), var_c16e8946d253c0ce, "tag_origin");
    var_c16e8946d253c0ce delete();
  }
}

function function_731dc0dcbf1e744b() {
  level notify(#"scorpio_scene_stopped");
  level.var_cca761f05769a6b1 scene::set_scriptbundle("");
  utility::flag_clear("scorpio_headlaunch_ready");
  utility::flag_clear("scorpio_headlaunch_complete");
  level thread function_4ae2405defa657d();

  if(isDefined(level.var_12293405e87c42f3.var_5985c181f654ff)) {
    level notify(#"scorpio_beam_stop");

    if(isent(level.var_12293405e87c42f3.var_9e99c8d96f734af8)) {
      level.var_12293405e87c42f3.var_9e99c8d96f734af8 delete();
    }

    if(isDefined(level.var_12293405e87c42f3.var_5985c181f654ff)) {
      level.var_12293405e87c42f3.var_5985c181f654ff delete();
    }
  }
}

function function_7b0eafec10ba8ea7() {
  var_276e0e225b4705eb = getEntArray("j_head_geo_high", #script_noteworthy);

  while(var_276e0e225b4705eb[0].origin[2] < 18000) {
    wait 0.5;
  }

  foreach(var_c56d251fe3f8651a in var_276e0e225b4705eb) {
    var_c56d251fe3f8651a delete();
  }
}

function function_62f95e2fecd0040c() {
  while(level.var_12293405e87c42f3.origin[2] < 18000) {
    wait 0.5;
  }

  var_6af9eb55dc6272f7 = function_6ea883a716590a21();

  foreach(values in var_6af9eb55dc6272f7) {
    var_276e0e225b4705eb = getEntArray(tolower(values[0]), #script_noteworthy);

    foreach(var_c56d251fe3f8651a in var_276e0e225b4705eb) {
      var_c56d251fe3f8651a notsolid();
    }
  }

  foreach(ent in level.var_fbf7cc0b4bd1550e) {
    ent notsolid();
  }

  level.var_12293405e87c42f3 notsolid();
}

function function_4ae2405defa657d() {
  foreach(ent in level.var_fbf7cc0b4bd1550e) {
    ent show();
  }

  level.var_12293405e87c42f3 show();
}

function function_af48c80740390e44() {
  foreach(ent in level.var_fbf7cc0b4bd1550e) {
    ent hide();
  }

  level.var_12293405e87c42f3 hide();
}

function function_c79dfc254c6cfc4() {}

function function_a27c0cf916cfba2c() {
  var_7237854e3be197ca = level.var_12293405e87c42f3;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  var_7237854e3be197ca = level.var_fbf7cc0b4bd1550e;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  level.var_f7f8f6d519018446 = 0;
  level.var_f4511c44e8417f98 = 1;
  var_6af9eb55dc6272f7 = function_6ea883a716590a21();
  level.var_fbf7cc0b4bd1550e = [];
  level.var_12293405e87c42f3 = spawn("script_model", (0, 0, 0));
  level.var_12293405e87c42f3 setModel("c_sat_scorpio_skeleton");
  level.var_12293405e87c42f3.animname = "scorpio";
  level.var_12293405e87c42f3.team = "neutral";
  level.var_12293405e87c42f3 hide();
  level.var_87fa9d98641183a9 = spawn("script_model", (0, 0, 0));
  level.var_87fa9d98641183a9 setModel("c_sat_scorpio_skeleton_head");
  level.var_87fa9d98641183a9.animname = "Prop 1";
  level.var_87fa9d98641183a9.team = "neutral";
  utility::flag_set("scorpio_skel_setup_complete");
  utility::flag_wait("scorpio_exterior_setup_complete");
  level thread function_85339b0492d85e19();

  foreach(values in var_6af9eb55dc6272f7) {
    var_5adcb67665f84d1d = spawn("script_model", (0, 0, -1400));
    var_5adcb67665f84d1d setModel(values[0]);
    var_5adcb67665f84d1d hide();

    if(values[0] == "J_Head_Geo_high") {
      level.var_484ef06c444dad6 = var_5adcb67665f84d1d;
    }

    level.var_fbf7cc0b4bd1550e = arraycombine([var_5adcb67665f84d1d], level.var_fbf7cc0b4bd1550e);
    level.var_2269853965fd4bfd = arraycombine([var_5adcb67665f84d1d], level.var_2269853965fd4bfd);
    var_276e0e225b4705eb = getEntArray(tolower(values[0]), #script_noteworthy);

    foreach(var_c56d251fe3f8651a in var_276e0e225b4705eb) {
      if(isDefined(var_c56d251fe3f8651a)) {
        if(isDefined(var_c56d251fe3f8651a.targetname) && var_c56d251fe3f8651a.targetname == "no_col_texture") {
          if(level.var_f1fd259803435d19) {
            var_c56d251fe3f8651a linkTo(var_5adcb67665f84d1d);
            var_c56d251fe3f8651a hide();
          } else {
            var_c56d251fe3f8651a delete();
          }
        } else if(isDefined(var_c56d251fe3f8651a.targetname) && var_c56d251fe3f8651a.targetname == "scorpio_link_point") {
          continue;
        } else {
          var_c56d251fe3f8651a linkTo(var_5adcb67665f84d1d);
          var_c56d251fe3f8651a.vehiclename = "scorpio_test_veh";
          var_c56d251fe3f8651a thread function_34f0f3b16a0b7c97();
          var_c56d251fe3f8651a setmoverantilagged(1);
        }
      }

      if(var_c56d251fe3f8651a.script_noteworthy == "j_ankle_le_geo_high") {
        level.var_ac81e88614863e2e = var_c56d251fe3f8651a;
        var_c56d251fe3f8651a.unresolved_collision_func = &function_21e4619e32618375;
        continue;
      }

      if(var_c56d251fe3f8651a.script_noteworthy == "j_ankle_ri_geo_high") {
        level.var_d1d4d6627b4a09ab = var_c56d251fe3f8651a;
        var_c56d251fe3f8651a.unresolved_collision_func = &function_21e4619e32618375;
        continue;
      }

      if(var_c56d251fe3f8651a.script_noteworthy == "j_leg_compress_le_geo_high" || var_c56d251fe3f8651a.script_noteworthy == "j_leg_compress_ri_geo_high") {
        var_c56d251fe3f8651a.unresolved_collision_func = &function_21e4619e32618375;
      }
    }

    pos_offset = (0, 0, 0);
    var_9429445babe8589f = float(values[6]);
    var_9429435babe8566c = float(values[7]);
    var_9429465babe85d05 = float(values[5]);
    var_1028413d7ababab0 = (var_9429445babe8589f, var_9429435babe8566c, var_9429465babe85d05);
    var_5adcb67665f84d1d thread function_3c86a59378a171f(level.var_12293405e87c42f3, values[1], pos_offset, var_1028413d7ababab0);
    var_5adcb67665f84d1d forcenetfieldhighlod(1);
    var_5adcb67665f84d1d setmoverantilagged(1);
    var_5adcb67665f84d1d thread damage::monitordamage(2147483647, "hitimmune", &function_864dd2a3e67ed703, &function_864dd2a3e67ed703, undefined, 0, 1);
  }

  function_81effa23eda42791("scorpio_test_veh");
  level.var_2269853965fd4bfd = arraycombine([level.var_12293405e87c42f3], level.var_2269853965fd4bfd);
  level.var_12293405e87c42f3 thread function_90eee51e64ba9e42("J_Ball_LE");
  level.var_12293405e87c42f3 thread function_ea34548cd78f07cf("J_Ball_RI");
  level.var_12293405e87c42f3 thread function_4237f05f53dfdef4();
  level.var_cca761f05769a6b1 = spawnStruct();
  level.var_cca761f05769a6b1.angles = (0, 0, 0);
  level.var_cca761f05769a6b1.origin = (0, 0, 0);
  level.var_10d912f075d4d913 = spawnStruct();
  level.var_10d912f075d4d913.angles = (0, 0, 0);
  level.var_10d912f075d4d913.origin = (0, 0, 0);
  level.var_12293405e87c42f3 thread function_2289c16ab4a4b898();
  level.var_12293405e87c42f3 thread function_5c95468373a5468c();
  utility::flag_set("scorpio_setup_complete");
}

function private function_6ea883a716590a21() {
  var_6af9eb55dc6272f7 = [["J_Ankle_LE_Geo_high", "J_Ball_LE", "-232.1853406043988", "128.29688993141966", "-454.8786565557819", "110.42455156086271", "-89.59180452105325", "-20.59906121540923"], ["J_Ankle_RI_Geo_high", "J_Ball_RI", "-225.9563828513629", "125.52951743061608", "459.6289969103938", "116.85271445733652", "-89.55407378572016", "-27.02902468818914"], ["J_Elbow_LE_Geo_high", "J_Elbow_LE", "1765.58726498822", "-1448.2023412000779", "-830.9233716227413", "-67.83370473275728", "7.232285539782697", "77.1802381276759"], ["J_Elbow_RI_Geo_high", "J_Elbow_RI", "1742.2245674333378", "814.8252017351506", "1548.5011806099715", "164.57163568331973", "-73.00191471891901", "-141.25382356730606"], ["J_Head_Geo_high", "J_Head", "-470.2143860710775", "-3320.642834090358", "40.56192128459146", "-134.15964111661555", "88.67203854313382", "-44.13946581072073"], ["J_Hip_Geo_high", "J_Pelvis", "-1999.9999642461325", "251.63020593145833", "2.5000006455753076e-06", "0.0", "90.0", "0.0"], ["J_Hip_LE_Geo_high", "J_Hip_LE", "1926.0777799331104", "594.2095410924941", "-458.5244562448424", "10.000114612226616", "-89.99987576122015", "0.0"], ["J_Hip_RI_Geo_high", "J_Hip_RI", "1926.077939931766", "594.2096901610048", "458.5189040798338", "10.000114612226556", "-89.99994030131734", "0.0"], ["J_Knee_LE_Geo_high", "J_Knee_LE", "1239.235660510381", "181.29941675246593", "-458.52530598943684", "-9.999885387631375", "-89.99987332312513", "0.0"], ["J_Knee_RI_Geo_high", "J_Knee_RI", "1239.2389614340489", "181.29487108581554", "458.5178461786348", "-9.999965831586143", "-89.99975791894587", "0.0"], ["J_Leg_Compress_LE_Geo_high", "J_Knee_LE", "1239.235660510381", "181.29941675246593", "-458.52530598943684", "-9.999885387631375", "-89.99987332312513", "0.0"], ["J_Leg_Compress_RI_Geo_high", "J_Knee_RI", "1239.2389614340489", "181.29487108581554", "458.5178461786348", "-9.999965831586143", "-89.99975791894587", "0.0"], ["J_Shoulder_LE_Geo_high", "J_Shoulder_LE", "2648.0265812741827", "-171.07865071138446", "-1423.4937900356163", "-8.422610066882356", "-75.99733086157912", "1.4129501918671075"], ["J_Shoulder_RI_Geo_high", "J_Shoulder_RI", "2620.9414070941566", "-174.06147821180198", "1524.1199372698793", "162.80276196205352", "-73.61604647632096", "-169.49787290865711"], ["J_Torso_01_Geo_high", "J_Spine4", "-2989.8364207378404", "251.64217149258613", "48.15547004282036", "1.7340345210307746", "90.9253543954188", "1.7340297770400386"], ["J_Torso_02_Geo_high", "J_SpineMid", "-2633.2104355979213", "251.63015342533336", "4.999999991935137e-06", "0.0", "90.0", "0.0"], ["J_Torso_03_Geo_high", "J_SpineLower", "-2139.5407210440053", "251.6301534253332", "4.999999991934458e-06", "0.0", "90.0", "0.0"], ["J_Wrist_LE_Geo_high", "J_Wrist_LE", "986.4046832186383", "-1426.077065095132", "-868.4378496988425", "-67.49588176820285", "5.778570483631819", "77.21844764807734"], ["J_Wrist_RI_Geo_high", "J_Wrist_RI", "963.0349440997492", "1526.7633511879355", "-854.9562233823609", "-67.56942503157538", "-9.092408434769018", "103.34960755203133"]];
  return var_6af9eb55dc6272f7;
}

function private function_e946f45d5b49a29() {
  var_65ed3f6f3bb83344 = [];
  var_65ed3f6f3bb83344[var_65ed3f6f3bb83344.size] = getEnt("ob_scorpio_interior_plate_01_trigger", #targetname);
  var_65ed3f6f3bb83344[var_65ed3f6f3bb83344.size] = getEnt("ob_scorpio_interior_plate_02_trigger", #targetname);
  var_65ed3f6f3bb83344[var_65ed3f6f3bb83344.size] = getEnt("ob_scorpio_interior_plate_03_trigger", #targetname);
  var_65ed3f6f3bb83344[var_65ed3f6f3bb83344.size] = getEnt("scorpio_interior_portal_head_entrance", #targetname);
  var_65ed3f6f3bb83344[var_65ed3f6f3bb83344.size] = getEnt("scorpio_interior_capacity_trigger", #targetname);
  var_65ed3f6f3bb83344[var_65ed3f6f3bb83344.size] = getEnt("scorpio_interior_entrance_trigger", #targetname);
  return var_65ed3f6f3bb83344;
}

function function_3c86a59378a171f(var_3e5094152b7eaf6d, bone, position_offset, angles_offset) {
  level endon(#"scorpio_deleted");
  self endon(#"hash_8b72a8ba4c61c21a");

  if(!isDefined(angles_offset)) {
    angles_offset = (0, 0, 0);
  }

  utility::flag_wait("scorpio_setup_complete");

  while(var_3e5094152b7eaf6d) {
    self.origin = var_3e5094152b7eaf6d gettagorigin(bone) + position_offset;
    var_126898c701de2f8f = var_3e5094152b7eaf6d gettagangles(bone, 0, 1, 0);
    self.angles = combineangles(var_126898c701de2f8f, angles_offset);
    waitframe();
  }
}

function function_4c05d700392fae9d() {
  while(true) {
    debugaxis(self.origin, self.angles, 200, 1, 0, 1);

    waitframe();
  }
}

function function_ad2a01ce70005376() {}

function function_4237f05f53dfdef4() {
  level utility::waittill_any_timeout(11.6, "scorpio_landed_notify_note_left", "scorpio_landed_notify_note_right");
  self notify(#"scorpio_landing_finished");
  var_abef4f71bf4ecef6 = 1024;
  var_a4fdaae20ef484b5 = 1024;
  var_7b6e6c3c3f77a363 = 1024;
  tag_angles = self gettagangles("tag_origin");
  v_forward = anglesToForward(tag_angles);
  v_up = anglestoup(tag_angles);
  var_46439e0874b51edf = 1024;
  var_12f81be951fb7936 = [0, 45, 90, 135, 180];
  var_94d75258d6c4c19f = [];
  damage_origin = level.var_12293405e87c42f3.origin;
  var_63b836d44b8f3c4c = vectorNormalize(v_forward) * 650;

  if(level.var_8298d611f5a35dc6 == "path_01") {
    var_976e1bf03f55f063 = vectorNormalize(vectorcross(v_forward, v_up)) * -250;
    var_9518b9d13015acb1 = (0, 0, -600);
  } else if(level.var_8298d611f5a35dc6 == "path_02") {
    var_976e1bf03f55f063 = vectorNormalize(vectorcross(v_forward, v_up)) * -500;
    var_9518b9d13015acb1 = (0, 0, 0);
  }

  damage_origin = damage_origin + var_63b836d44b8f3c4c + var_976e1bf03f55f063 + var_9518b9d13015acb1;
  var_97d4a248bccf117e = level.var_12293405e87c42f3.origin;
  players = getplayersinradius(level.var_12293405e87c42f3.origin, var_a4fdaae20ef484b5 * 2, 500);

  foreach(player in players) {
    earthquake(0.375, 1.5, player.origin, 100);
    player playRumbleOnEntity("heavy_3s");
  }

  foreach(val in var_12f81be951fb7936) {
    var_7b03f9b0fefa3b4a = damage_origin + rotatevector(v_forward * var_46439e0874b51edf, (0, val, 0));
    var_94d75258d6c4c19f[var_94d75258d6c4c19f.size] = var_7b03f9b0fefa3b4a;
    var_7b03f9b0fefa3b4a = damage_origin - rotatevector(v_forward * var_46439e0874b51edf, (0, val, 0));
    var_94d75258d6c4c19f[var_94d75258d6c4c19f.size] = var_7b03f9b0fefa3b4a;
  }

  self radiusdamage(damage_origin, var_abef4f71bf4ecef6, 9999, 9999, self, "MOD_EXPLOSIVE", undefined, 1, 0, 1, 1);
  self radiusdamage(damage_origin, var_a4fdaae20ef484b5, 9999, 9999, self, "MOD_EXPLOSIVE", undefined, 0, 0, 0, 1);

  foreach(var_cae7db7943432c9d in var_94d75258d6c4c19f) {
    self radiusdamage(var_cae7db7943432c9d, var_7b6e6c3c3f77a363, 300, 70, self, "MOD_EXPLOSIVE", undefined, 0, 0, 0, 1);

    sphere(var_cae7db7943432c9d, var_7b6e6c3c3f77a363, (0, 1, 1), 0, 1000);
  }

  sphere(damage_origin, var_abef4f71bf4ecef6, (1, 0, 0), 0, 1000);
  sphere(damage_origin, var_a4fdaae20ef484b5, (0, 1, 0), 0, 1000);

  players = getplayersinradius(damage_origin, var_a4fdaae20ef484b5 + var_7b6e6c3c3f77a363);
  agents = function_10926c30e8c04655(damage_origin, var_a4fdaae20ef484b5 + var_7b6e6c3c3f77a363);
  var_636cc5913f3d28f0 = arraycombine(players, agents);

  foreach(target in var_636cc5913f3d28f0) {
    direction_vector = target.origin - damage_origin;

    if(direction_vector == (0, 0, 0)) {
      direction_vector += (0, 0, 0.01);
    }

    var_6b0f6b0ac726f195 = 10;
    var_14cf00acd4e522c = var_abef4f71bf4ecef6 * 90 / length(direction_vector) * var_6b0f6b0ac726f195;
    target knockback(direction_vector, var_14cf00acd4e522c, 0);
  }
}

function function_90eee51e64ba9e42(bone_name) {
  level endon(#"scorpio_deleted");

  while(true) {
    utility::waittill_any("scorpio_footstep_notify_left", "scorpio_special_stomp_attack_notify_note", "scorpio_special_stomp_retract_notify_note", "scorpio_landing_finished");
    var_38ad35c66238d0ad = self gettagorigin(bone_name);
    ground_pos = var_38ad35c66238d0ad + (0, 0, -175);
    function_ea68b192b3cfd8dd(ground_pos, bone_name);
    players = getplayersinradius(ground_pos, 750, 10);

    foreach(player in players) {
      earthquake(0.375, 1.5, player.origin, 100);
      player playRumbleOnEntity("heavy_2s");
    }

    waitframe();
    self.var_e023411c3b1ebf6c = updatenavobstaclebyent(level.var_ac81e88614863e2e);
  }
}

function function_ea34548cd78f07cf(bone_name) {
  level endon(#"scorpio_deleted");

  while(true) {
    utility::waittill_any("scorpio_footstep_notify_right", "scorpio_landing_finished");
    var_38ad35c66238d0ad = self gettagorigin(bone_name);
    ground_pos = var_38ad35c66238d0ad + (0, 0, -175);
    function_ea68b192b3cfd8dd(ground_pos, bone_name);
    players = getplayersinradius(ground_pos, 750, 10);

    foreach(player in players) {
      earthquake(0.375, 1.5, player.origin, 100);
      player playRumbleOnEntity("heavy_2s");
    }

    waitframe();
    self.var_79a0119e12d98823 = updatenavobstaclebyent(level.var_d1d4d6627b4a09ab);
  }
}

function function_1e9d60aeab58a5ed(bone_name) {
  level endon(#"scorpio_deleted");
  level.var_f5bd3edaf5aaa22f = [];
  var_1068b03c6e69751e = "foot_down_";
  var_1068b03c6e69751e += bone_name;
  utility::flag_set(var_1068b03c6e69751e);

  while(true) {
    var_38ad35c66238d0ad = self gettagorigin(bone_name);
    ground_pos = var_38ad35c66238d0ad + (0, 0, -175);
    var_2399fae8d6dfeb45 = function_3d5d0e4b78b4342e(bone_name, var_1068b03c6e69751e);

    if(!utility::flag(var_1068b03c6e69751e) && var_2399fae8d6dfeb45) {
      utility::flag_set(var_1068b03c6e69751e);
      self notify(#"hash_160f0d70435d3c00");
      function_ea68b192b3cfd8dd(ground_pos, bone_name);
      players = getplayersinradius(ground_pos, 750, 10);

      foreach(player in players) {
        earthquake(0.375, 1.5, player.origin, 100);
        player playRumbleOnEntity("heavy_2s");
      }
    } else if(utility::flag(var_1068b03c6e69751e) && !var_2399fae8d6dfeb45) {
      utility::flag_clear(var_1068b03c6e69751e);
    }

    waitframe();
  }
}

function function_3d5d0e4b78b4342e(bone_name, var_1068b03c6e69751e) {
  start_pos = self gettagorigin(bone_name) + (0, 10, 0);
  end_pos = start_pos + (0, 0, -1000);
  var_ba81bbe32d3c59 = trace::ray_trace(start_pos, end_pos, level.var_2269853965fd4bfd, trace::create_contents(0, 1, 0, 0), 1, 1, 0);
  var_efbffb4b30187270 = distancesquared(start_pos, var_ba81bbe32d3c59["position"]);
  var_1f244d81f27f72aa = squared(250);

  if(var_efbffb4b30187270 < var_1f244d81f27f72aa && var_ba81bbe32d3c59["surfacetype"] != "surftype_metal_thick" && var_ba81bbe32d3c59["surfacetype"] != "surftype_none") {
    if(!utility::flag(var_1068b03c6e69751e)) {
      if(getdvarint(@ "hash_94cbb4c508c0230c", 0)) {
        trace::draw_trace(var_ba81bbe32d3c59, (1, 0, 1), 1, 600);
      }

      if(getdvarint(@ "hash_94cbb4c508c0230c", 0)) {
        var_da9ad1c66014b0b6 = "<dev string:x34>" + string(sqrt(var_efbffb4b30187270));
        print3d(var_ba81bbe32d3c59["<dev string:x48>"], var_da9ad1c66014b0b6, undefined, undefined, 3, 600);
      }
    }

    return 1;
  }

  if(var_efbffb4b30187270 >= var_1f244d81f27f72aa) {
    return 0;
  }
}

function function_151b6182fb6c4bbb(circle_center, circle_radius, num_points, var_33671f64bfbe16d8) {
  if(getdvarint(@ "hash_94cbb4c508c0230c", 0)) {
    iprintlnbold("<dev string:x51>");
  }

  foreach(var_b57fc9e005622970 in level.var_f5bd3edaf5aaa22f) {
    var_b57fc9e005622970 delete();
  }

  var_fd4ef076301564b4 = (0, 0, 1);

  for(i = 0; i < num_points; i++) {
    angle = 6.28 / num_points * i;
    angle *= 57.3248;
    x_pos = circle_center[0] + circle_radius * cos(angle);
    y_pos = circle_center[1] + circle_radius * sin(angle);
    var_87a8cb2d30497b41 = circle_center[2];
    var_569933b9d0a30394 = (x_pos, y_pos, var_87a8cb2d30497b41);

    if(getdvarint(@ "hash_94cbb4c508c0230c", 0)) {
      print3d(var_569933b9d0a30394, var_569933b9d0a30394, undefined, undefined, 5, 240);
    }

    forward_dir = var_569933b9d0a30394 - circle_center;
    var_c16e8946d253c0ce = spawnfx(level._effect["dust_kickup"], var_569933b9d0a30394, forward_dir);
    level.var_f5bd3edaf5aaa22f = arraycombine([var_c16e8946d253c0ce], level.var_f5bd3edaf5aaa22f);
    triggerfx(var_c16e8946d253c0ce);
  }
}

function function_ea68b192b3cfd8dd(damage_origin, var_709eb5c68a771b5f) {
  tag_angles = self gettagangles(var_709eb5c68a771b5f);
  v_forward = anglesToForward(tag_angles);
  damage_origin += (0, 0, -75);
  var_d2d296dd329b2619 = damage_origin + v_forward * 200;
  var_5c14efde537216d3 = damage_origin + v_forward * -200;
  var_c977be3451d54fe9 = damage_origin + v_forward * 600;
  var_97d4a248bccf117e = [var_d2d296dd329b2619, var_c977be3451d54fe9];
  var_94d75258d6c4c19f = [var_d2d296dd329b2619, var_5c14efde537216d3, var_c977be3451d54fe9];
  var_abef4f71bf4ecef6 = 1024;
  var_3b93d4e544c9ae0b = 310;
  waitframe();
  waitframe();

  foreach(var_c770061daa16ca81 in var_97d4a248bccf117e) {
    self radiusdamage(var_c770061daa16ca81, var_abef4f71bf4ecef6, 9999, 9999, self, "MOD_EXPLOSIVE", undefined, 1, 0, 1, 1);
  }

  foreach(var_c770061daa16ca81 in var_94d75258d6c4c19f) {
    players = getplayersinradius(var_c770061daa16ca81, var_3b93d4e544c9ae0b, 500);

    foreach(player in players) {
      player.disablelaststand = 1;
    }

    self radiusdamage(var_c770061daa16ca81, var_3b93d4e544c9ae0b, 9999, 9999, self, "MOD_EXPLOSIVE", undefined, 0, 0, 0, 1);

    foreach(player in players) {
      if(!isalive(player)) {
        function_1fbc65c8a8fac631(player);
      }

      player.disablelaststand = 0;
    }
  }

  players = getplayersinradius(damage_origin, var_abef4f71bf4ecef6, 100);
  agents = function_10926c30e8c04655(damage_origin, var_abef4f71bf4ecef6);
  var_636cc5913f3d28f0 = arraycombine(players, agents);

  foreach(target in var_636cc5913f3d28f0) {
    direction_vector = target.origin - damage_origin;

    if(direction_vector == (0, 0, 0)) {
      direction_vector += (0, 0, 0.01);
    }

    var_6b0f6b0ac726f195 = 10;
    var_14cf00acd4e522c = var_abef4f71bf4ecef6 * 90 / length(direction_vector) * var_6b0f6b0ac726f195;
    target knockback(direction_vector, var_14cf00acd4e522c, 0);
  }
}

function function_1fbc65c8a8fac631(player) {
  if(!isDefined(player.var_fb519c05c30024ad)) {
    player.var_fb519c05c30024ad = newclienthudelem(player);
    player.var_fb519c05c30024ad.x = 0;
    player.var_fb519c05c30024ad.y = 0;
    player.var_fb519c05c30024ad setshader("black", 640, 480);
    player.var_fb519c05c30024ad.alignx = "left";
    player.var_fb519c05c30024ad.aligny = "top";
    player.var_fb519c05c30024ad.sort = 1;
    player.var_fb519c05c30024ad.horzalign = "fullscreen";
    player.var_fb519c05c30024ad.vertalign = "fullscreen";
    player.var_fb519c05c30024ad.alpha = 0;
    player.var_fb519c05c30024ad.foreground = 1;
    player.var_fb519c05c30024ad.archived = 0;
    player.var_fb519c05c30024ad.scramblerdisabled = 1;
  }

  player.var_fb519c05c30024ad fadeovertime(0.2);
  player.var_fb519c05c30024ad.alpha = 1;
  level thread function_e8349f62cf0e651d(player);
}

function function_e8349f62cf0e651d(player) {
  level endon(#"game_ended");
  player endon(#"disconnect");
  squad = teams::function_72b89edf6b47c40a(player);

  while(squad.respawning || player.sessionstate != "playing" && player.sessionstate != "spectator") {
    waitframe();
  }

  player.var_fb519c05c30024ad fadeovertime(0.3);
  player.var_fb519c05c30024ad.alpha = 0;
}

function function_5c95468373a5468c() {
  level endon(#"game_ended");
  level endon(#"scorpio_deleted");

  while(true) {
    var_9d1ef8dc247483c0 = level.var_12293405e87c42f3 utility::waittill_any_return("scorpio_stomp_a", "scorpio_stomp_b");
    wait 5.65;

    if(var_9d1ef8dc247483c0 == "scorpio_stomp_a" && level.var_cca761f05769a6b1.script_scenescriptbundle == "scene_sat_wc_scorpio_path01") {
      var_d618bd532d7defb7 = (5655, -17131, 1040);
    }

    if(var_9d1ef8dc247483c0 == "scorpio_stomp_b" && level.var_cca761f05769a6b1.script_scenescriptbundle == "scene_sat_wc_scorpio_path01") {
      var_d618bd532d7defb7 = (-1734, -30278, 343);
    }

    if(var_9d1ef8dc247483c0 == "scorpio_stomp_a" && level.var_cca761f05769a6b1.script_scenescriptbundle == "scene_sat_wc_scorpio_path02") {
      var_d618bd532d7defb7 = (45514, 19592, 444);
    }

    if(var_9d1ef8dc247483c0 == "scorpio_stomp_b" && level.var_cca761f05769a6b1.script_scenescriptbundle == "scene_sat_wc_scorpio_path02") {
      var_d618bd532d7defb7 = (32311, 15134, 950);
    }

    if(getdvarint(@ "hash_94cbb4c508c0230c", 0)) {
      print3d(var_d618bd532d7defb7, "<dev string:x6d>", undefined, undefined, 3, 1000);
    }

    var_4b47655c33f51e24 = utility::spawn_tag_origin(var_d618bd532d7defb7);
    var_4b47655c33f51e24 show();
    var_4b47655c33f51e24 forcenetfieldhighlod(1);
    waitframe();
    playFXOnTag(utility::getfx("scorpio_pad_enabled"), var_4b47655c33f51e24, "tag_origin");
    var_4b47655c33f51e24 playSound("evt_scorpio_stomp_indicator");
    level.var_12293405e87c42f3 utility::waittill_any("scorpio_stomp", "scorpio_scene_stopped");
    stopFXOnTag(utility::getfx("scorpio_pad_enabled"), var_4b47655c33f51e24, "tag_origin");
    var_4b47655c33f51e24 delete();
  }
}

function function_6119cc8f0144dd5f() {}

function function_864dd2a3e67ed703(attacker, weapon, damagetype, damage) {
  if(!utility::flag("scorpio_completed")) {
    level mp_agent_damage::function_2b26b84aa6ce249c(attacker.attacker, 1, 1, attacker.point, 0);
  }

  return true;
}

function function_81effa23eda42791(vehicle_ref) {
  leveldataforvehicle = vehicle_collision::get_data(vehicle_ref, 1);
  leveldataforvehicle.handleeventcallback = &function_15f0eb0fa82176dc;
  leveldataforvehicle.class = "immovable";
}

function function_34f0f3b16a0b7c97() {
  level endon(#"game_ended");
  self endon(#"deleted");
  self.velocity = (0, 0, 0);
  aabb = self function_48cbebbf2007bfd1();
  midpoint = vectorlerp(aabb["min"], aabb["max"], 0.5);
  radius = distance(midpoint, aabb["min"]);

  while(true) {
    if(!isDefined(self) || !isDefined(self.origin)) {
      return;
    }

    players = getplayersinradius(self.origin, radius);

    foreach(player in players) {
      aabb = self function_48cbebbf2007bfd1();
      scale = getdvarfloat(@ "hash_df1d7e89e4403500", 0.9);
      var_15fef52c88357a5e = aabb["min"] * scale;
      var_4c3d1d9933ba4560 = aabb["max"] * scale;

      if(math::function_47d0ed373b25c699(player.origin, var_15fef52c88357a5e, var_4c3d1d9933ba4560)) {
        vector = anglestoright(self.angles) * int(radius) * -1;
        player.origin = player.origin + vector + (0, 0, 200);
      } else if(self.script_noteworthy == "j_hip_geo_high") {
        var_be7356ab08d64432 = (aabb["max"][0] - 710, aabb["max"][1] - 150, aabb["max"][2] - 160);
        var_be5040ab08afcc18 = (aabb["min"][0] + 710, aabb["min"][1] + 150, aabb["min"][2] + 160);

        if(math::function_47d0ed373b25c699(player.origin, var_be5040ab08afcc18, var_be7356ab08d64432)) {
          vector = anglestoright(self.angles) * int(radius) * -1;
          player.origin = player.origin + vector + (0, 0, 200);
        }
      }

      waitframe();
    }

    waitframe();
  }
}

function function_15f0eb0fa82176dc(vehicle1, vehicle2, position, normal, normalspeed) {
  collisionresult = function_84efd23ce899e28d(vehicle1, vehicle2, "scorpio_test_veh", 1, 0);
}

function function_84efd23ce899e28d(vehicle1, vehicle2, vehicleref, collisioncooldown, var_dbb40ce8f2176838) {
  if(vehicle1 vehicle::get_ref() == vehicleref) {
    movingplatform = vehicle1;
    vehicle = vehicle2;
  } else {
    movingplatform = vehicle2;
    vehicle = vehicle1;
  }

  if(vehicle_collision::function_91f418a1d64293b4(vehicle, movingplatform)) {
    return;
  }

  if(!(isDefined(vehicle) && isDefined(vehicle.health))) {
    return;
  }

  var_50670a4b28f36ae4 = undefined;
  vehiclevelocity = vehicle vehicle_getvelocity();

  if(isDefined(movingplatform.velocity)) {
    var_50670a4b28f36ae4 = movingplatform.velocity;
  } else if(isDefined(movingplatform getlinkedchildren())) {
    velocity = undefined;
    children = movingplatform getlinkedchildren();

    foreach(child in children) {
      if(isDefined(child.velocity)) {
        var_50670a4b28f36ae4 = child.velocity;
        break;
      }
    }
  }

  magdamagemodifier = 1;
  dirdamagemodifier = 1;
  dvarmodifier = 1;
  var_47925b7fffa4c390 = 1;
  var_3dda7b37a84f78fa = 20;
  var_512d245e0421aeac = 100;
  var_c65552494dd5caee = 99999;
  var_663ac03ca94e3df8 = length(vehiclevelocity);
  magdamagemodifier = math::remap(var_663ac03ca94e3df8, 0, 600, var_47925b7fffa4c390, var_3dda7b37a84f78fa);
  var_2be1e5087f607b31 = math::anglebetweenvectorsunit(vectorNormalize(vehiclevelocity), vectorNormalize(var_50670a4b28f36ae4));
  dirdamagemodifier = math::remap(var_2be1e5087f607b31, 0, 180, var_512d245e0421aeac, var_c65552494dd5caee);
  health = vehicle.health;
  mindamage = health / 10;
  damage = mindamage * dirdamagemodifier * magdamagemodifier * dvarmodifier;
  isvehicledestroyed = damage >= health;

  if(isvehicledestroyed) {
    vehicle.dontspawnhusk = 1;
  }

  vehicle dodamage(damage, movingplatform.origin, movingplatform, movingplatform, "MOD_CRUSH");

  if(vehicle vehicle_isphysveh()) {
    impulsestrength = var_dbb40ce8f2176838 ?? 250;
    vehicle vehphys_impulse(vehicle.origin - movingplatform.origin + (0, 0, 200), impulsestrength, 1);
  }

  if(vehicle.health < health) {
    level thread vehicle_collision::function_b456610deaad175(vehicle, movingplatform, collisioncooldown);
    vehicle vehicle::explode();
  }

  collisionresult = spawnStruct();
  collisionresult.movingplatform = movingplatform;
  collisionresult.vehicle = vehicle;
  collisionresult.isvehicledestroyed = isvehicledestroyed;
  return collisionresult;
}

function function_21e4619e32618375(player, penetration) {
  if(self.entrance_trigger.var_9c54733e3ae2758e && player istouching(self.entrance_trigger)) {
    return;
  }

  player kill();
  function_1fbc65c8a8fac631(player);
}

function function_c0768603890a6ea8() {}

function function_2289c16ab4a4b898() {
  level endon(#"game_ended");

  while(true) {
    level waittill(#"scorpio_beam_start");
    v_start = self gettagorigin("tag_eye");
    v_end = self gettagorigin("tag_eye_lookat");
    level.var_12293405e87c42f3.var_f9679ff0dcb279d1 = spawn("script_model", v_end);
    level.var_12293405e87c42f3.var_f9679ff0dcb279d1.team = "neutral";
    level.var_12293405e87c42f3.var_f9679ff0dcb279d1 linkTo(level.var_12293405e87c42f3, "tag_eye_lookat", (0, 0, 0), (0, 90, 0));
    waitframe();
    level.var_12293405e87c42f3 thread function_6eae92b1efc169ea(v_start, v_end);
    level waittill(#"scorpio_beam_stop");
    level.var_12293405e87c42f3.var_9e99c8d96f734af8 delete();
  }
}

function function_6eae92b1efc169ea(v_start, v_end) {
  level endon(#"scorpio_beam_stop");
  level endon(#"game_ended");
  self.var_9e99c8d96f734af8 = playfxontagsbetweenclients(utility::getfx("scorpio_laser"), self, "tag_eye", self, "tag_eye_lookat");

  if(isDefined(self.var_9e99c8d96f734af8)) {
    self.var_9e99c8d96f734af8 forcenetfieldhighlod(1);
  }

  while(true) {
    contents = physics_createcontents(["physicscontents_characterproxy", "physicscontents_vehicleclip", "physicscontents_vehicle"]);
    ignorelist = [];
    results = physics_spherecast(v_start, self.var_f9679ff0dcb279d1.origin, 100, contents, ignorelist, "physicsquery_all");

    foreach(cast in results) {
      ent = cast["entity"];

      if(!ent) {
        continue;
      }

      if(ent.team == "team_two_hundred") {
        if(9999 >= ent.health) {
          ent utility::ent_flag_set("plasma_death_pap");
        }

        ent dodamage(9999, self.origin, self.var_f9679ff0dcb279d1, undefined, "MOD_ELEMENTAL_ELEC");
      }

      if(isPlayer(ent)) {
        ent dodamage(50, self.origin, self.var_f9679ff0dcb279d1, undefined, "MOD_ELEMENTAL_ELEC");
      }

      if(ent vehicle::is_vehicle()) {
        ent dodamage(9999, self.origin, self.var_f9679ff0dcb279d1, undefined, "MOD_ELEMENTAL_ELEC");
      }
    }

    sphere(self.var_f9679ff0dcb279d1.origin, 100, (1, 0, 0), undefined, 300);

    wait 0.25;
  }
}

function function_232cdd9c622061e4() {
  level endon(#"scorpio_scene_stopped");
  level endon(#"scorpio_deleted");
  wait_time = getdvarfloat(@ "hash_f4cd847bec922ddc", 0);

  if(wait_time > 5) {
    wait wait_time - 4.5;
    utility::playsoundontag("evt_scorpio_laser_charge", "tag_eye");
    return;
  }

  return;
}

function function_bc455021941d0ab2() {}

function function_13d9f2ae0850110f(var_56174d118d349e38) {
  self notify(#"hash_ed0c6aa9cd572dae");
  self endon(#"hash_ed0c6aa9cd572dae");
  level endon(#"game_ended");
  level endon(#"scorpio_deleted");

  while(true) {
    notetrack = level.var_12293405e87c42f3 utility::waittill_any_in_array_return(level.var_56174d118d349e38);
    thread function_3d939a6743e8fdd2(notetrack);
  }
}

function function_3d939a6743e8fdd2(notetrack) {
  level.var_12293405e87c42f3 setscriptablepartstate(notetrack, "Play");
  waitframe();
  level.var_12293405e87c42f3 setscriptablepartstate(notetrack, "Stop");
}