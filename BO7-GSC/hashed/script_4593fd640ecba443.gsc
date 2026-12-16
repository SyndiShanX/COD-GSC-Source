/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4593fd640ecba443.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_5ee6e4822826d120;
#using script_636bd827a012af12;
#using script_66878054d141dbc0;
#using script_6cb474d53fa1382c;
#using script_74256c1eb0dd700f;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_libra\mp_sat_ob_libra_audio;

#namespace namespace_9ac0a47dc9935869;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_26be850eb72d56ba", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LIBRA_AMBUSH_EXIT";
  activity_common::registeractivitytype("OB_LIBRA_AMBUSH_EXIT", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_AMBUSH_EXIT", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_AMBUSH_EXIT", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_AMBUSH_EXIT", 3, &function_d4acef179eb9f9b2);
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance setup();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  activity_instance function_ae77dc72ed0c5ef1();
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_92a18d0f692a346b() {
  ob_story_mission_utils::function_689502f655e7322f("OB_LIBRA_AMBUSH_EXIT");
}

function function_7b253d2a921e4cbd() {}

function setup() {
  activity_instance = self;
  activity_instance function_92a18d0f692a346b();
  level thread function_f623e63eb7c1489d();
  level thread namespace_e9f211e55bd34cf6::function_32b80bf22f39a811("utility_fan", "roll", 2, "start_processing", %"electronics_fan_box_lg_01_blade");
  level thread function_c616e09e9efbaca5();
}

function function_ae77dc72ed0c5ef1() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  ob_story_mission_utils::function_689502f655e7322f("OB_LIBRA_AMBUSH_EXIT");
  level thread namespace_bb2bd5f5af696f59::function_af2ec3a746f437a6();
  activateworldevent("LGT_utility_alarm");
  level thread function_3800c27fb327f1ea();
  namespace_e9f211e55bd34cf6::function_c58a10af89e58f3f("ambush_exit_interact_org", "flag_ambush_exit_hatch_01_opened", &"sat_ob_story_missions/interact_open");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "ambush_exit_01_waypoint_org", undefined, "ambush_exit_01_waypoint_org_waypoint_done", undefined, undefined, 1, 0, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
  level thread namespace_e9f211e55bd34cf6::function_776ea74dd9e92d46("flag_ambush_exit_hatch_01_opened", "ambush_exit_01_waypoint_org");
  level utility::flag_wait("flag_ambush_exit_hatch_01_opened");
  level thread function_6af087f67e6ca3a4();
  level thread function_580cc722f190e29f();
  playsoundatpos((4893, -4145, 1137), #"hash_a5c4309750473a0e");
  ambush_exit_hatch_01 = getEnt("ambush_exit_hatch_01", #targetname);
  ambush_exit_hatch_01.clip = getEnt("ambush_exit_hatch_01_clip", #targetname);

  if(isDefined(ambush_exit_hatch_01) && ambush_exit_hatch_01.clip) {
    ambush_exit_hatch_01.clip linkTo(ambush_exit_hatch_01);
    ambush_exit_hatch_01 rotateYaw(-88, 1, 0.5, 0.25);
    ambush_exit_hatch_01.clip connectpaths();
  }

  ambush_exit_hatch_02 = getEnt("ambush_exit_hatch_02", #targetname);
  ambush_exit_hatch_02.clip = getEnt("ambush_exit_hatch_02_clip", #targetname);

  if(isDefined(ambush_exit_hatch_02) && ambush_exit_hatch_02.clip) {
    ambush_exit_hatch_02.clip linkTo(ambush_exit_hatch_02);
    ambush_exit_hatch_02 rotateYaw(89, 1, 0.5, 0.25);
    ambush_exit_hatch_02.clip connectpaths();
  }

  level thread namespace_bb2bd5f5af696f59::function_1564607117358b03();
  level thread namespace_bb2bd5f5af696f59::function_c40608d0fe37907e();
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "ambush_exit_02_waypoint_org", undefined, "ambush_exit_02_waypoint_org_waypoint_done", undefined, undefined, 1, 0);
  level thread namespace_e9f211e55bd34cf6::function_776ea74dd9e92d46("flag_ambush_exit_done", "ambush_exit_02_waypoint_org");
  level utility::flag_set("flag_ambush_escaped");
  level utility::flag_wait("flag_ambush_exit_done");
  deactivateworldevent("LGT_utility_alarm");
}

function private function_260a0478f4090d53() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  function_92a18d0f692a346b();
}

function function_f623e63eb7c1489d() {
  namespace_e9f211e55bd34cf6::function_7e4765db24e0ee73("off", "ambush_tutorial_ff", #targetname, 1);
  namespace_e9f211e55bd34cf6::function_7e4765db24e0ee73("off", "ambush_ff_01", #targetname, 1);
}

function function_6af087f67e6ca3a4() {
  level endon(#"start_processing");

  while(true) {
    foreach(player in level.players) {
      if(player.sessionstate != "playing") {
        continue;
      }

      if(isDefined(player.var_d21a2e68a9d4148a)) {
        continue;
      }

      player.var_d21a2e68a9d4148a = 1;
      player thread function_3bd0f2e32e1a9fcb("start_processing");
      player thread namespace_275c1ca75ab16d5::function_8965bc616d65aa2e("start_processing");
      player thread namespace_275c1ca75ab16d5::function_d1e64575a2949ae2();
    }

    waitframe();
  }
}

function function_3bd0f2e32e1a9fcb(ender) {
  level endon(ender);

  while(true) {
    utility::ent_flag_wait("flag_inside_ambush_exit_hallucination");
    level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("medium", undefined, undefined, self, undefined, undefined, 1);
    utility::function_adae3a467e19ce3("flag_inside_ambush_exit_hallucination");
    level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("medium", undefined, undefined, self, undefined, undefined, 1);
  }
}

function function_580cc722f190e29f() {
  ambush_exit_swim_door = getEnt("ambush_exit_swim_door", #script_noteworthy);

  if(isDefined(ambush_exit_swim_door)) {
    ambush_exit_swim_door thread function_ac84f15551a1ee23("libra_util_swim_exit_door_bubbles_vfx", "start_processing");
  }
}

function function_ac84f15551a1ee23(exploder, ender) {
  self endon(#"death");
  level endon(ender);

  while(true) {
    self waittill(#"opening");
    utility::exploder(exploder);
  }
}

function function_3800c27fb327f1ea() {
  utility::exploder("libra_ambush_exit");
  level utility::flag_wait("start_processing");
  utility::stop_exploder("libra_ambush_exit");
}

function function_c616e09e9efbaca5() {
  utility_entrance_door = getEnt("utility_entrance_door", #script_noteworthy);

  if(isDefined(utility_entrance_door)) {
    utility_entrance_door thread scriptable_door_utility::function_9e6f32944120e733();
  }
}