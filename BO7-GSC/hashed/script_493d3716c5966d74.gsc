/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_493d3716c5966d74.gsc
**********************************************/

#using script_148f412c569f3293;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_3edd59d0d3fc3262;
#using script_636bd827a012af12;
#using script_6cb474d53fa1382c;
#using script_74256c1eb0dd700f;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\chyron;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_a5a87f7f1400855e;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_b665ccf6630d4b75", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LIBRA_INFIL";
  activity_common::registeractivitytype("OB_LIBRA_INFIL", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_INFIL", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_INFIL", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_INFIL", 3, &function_d4acef179eb9f9b2);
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
  activity_instance function_94b5f6f96f45a6a4();
  namespace_299913de46d0a77::mark_complete(level.players, #"libra_launch");
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_92a18d0f692a346b() {
  ob_story_mission_utils::function_689502f655e7322f("OB_LIBRA_INFIL");
}

function function_7b253d2a921e4cbd() {}

function start() {
  activity_instance = self;
  activity_instance function_92a18d0f692a346b();
}

function function_94b5f6f96f45a6a4() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  level utility::flag_wait("story_mission_party_check_complete");
  thread function_4581cafa455d71af();
  level thread function_3caf09f940f53dac();
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "infil_waypoint_org", undefined, "infil_waypoint_org_waypoint_done", undefined, undefined, 1);
  level thread namespace_e9f211e55bd34cf6::function_776ea74dd9e92d46("flag_infil_done", "infil_waypoint_org");
  level thread infil_exit_door();
  level thread namespace_bb2bd5f5af696f59::function_fa518f4b3fbe9c59();
  utility::delaythread(10, &namespace_e9f211e55bd34cf6::function_b95c881081cc8c9, "hint_bubble_shield", &"sat_ob/hint_bubble_shield_kbm", &"sat_ob/hint_bubble_shield_gamepad");
  level waittill(#"flag_infil_done");
}

function function_4581cafa455d71af() {
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_weapon_libra_intro", "flag_igc_answers_done", 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("s_equip_libra_intro", "flag_igc_answers_done", 1);
  thread ob_story_mission_utils::function_e6799e9a19df2365("supply_cache_libra_intro");
  var_884325f77dcfcbee = utility::getStructArray("analysis_ability_struct", "targetname");
  i = 0;

  foreach(var_ddf418d05908b2d6 in var_884325f77dcfcbee) {
    switch (i) {
      case 0:
        thread namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(var_ddf418d05908b2d6.origin, "super_war_machine", "super_annihilator", #"default");
        break;
      case 1:
      case 2:
      case 3:
      case 4:
        break;
    }

    i++;
  }
}

function function_3caf09f940f53dac() {
  wait 2;
  level thread chyron::function_d41002779543c80e();
}

function function_8bffc6947467fe01(activity_name) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  function_92a18d0f692a346b();
}

function infil_exit_door() {
  trigger = getEnt("infil_exit_door", "script_noteworthy");

  if(isDefined(trigger)) {
    trigger waittill(#"opening");
    level utility::flag_set("flag_infil_door_opened");
    level thread function_ba3fe86e1969cb0f();
  }
}

function function_ba3fe86e1969cb0f() {
  utility::exploder("analysis_nozzles");
  wait 5;
  utility::stop_exploder("analysis_nozzles");
}