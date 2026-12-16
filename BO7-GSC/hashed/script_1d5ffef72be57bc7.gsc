/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1d5ffef72be57bc7.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_cea808c219d9690;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_1a60f2ff58b06302;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_3b7f6ac5550008c5", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_VIRGO_VOID_ROOM_2";
  activity_common::registeractivitytype("OB_VIRGO_VOID_ROOM_2", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_VOID_ROOM_2", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_VOID_ROOM_2", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_VOID_ROOM_2", 3, &function_d4acef179eb9f9b2);
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_fd8fabf0c26dd760();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance function_b82b669b10d6af9();
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_7b253d2a921e4cbd() {}

function function_fd8fabf0c26dd760() {
  level thread namespace_61df759ff4848e08::function_4d8d0c30eb33cc73();
}

function function_b82b669b10d6af9() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_bc6c5faff1e3941b = 0;
  jet = getEnt("script_carrier_jet", "targetname");

  if(isDefined(jet)) {
    jet hide();
  }

  if(getdvarint(@ "hash_ad1035a2bb2f79c6", 0)) {
    var_bc6c5faff1e3941b = 1;
  }

  struct = utility::getStruct("struct_scene_virgo_betrayal", "targetname");
  wait 3;

  if(!var_bc6c5faff1e3941b) {
    struct scene::play();
  }

  intro_scene = utility::getStruct("struct_scene_boss_intro", "targetname");
  intro_scene scene::play();

  if(isDefined(jet)) {
    jet show();
  }

  var_931318fed2d279b3 = utility::getStruct("struct_boss_outro", "targetname");
  var_931318fed2d279b3 scene::play();
  activity_instance_common::endactivity(self, 1);
  level thread namespace_61df759ff4848e08::function_fd651f20ec8fbe98("OB_VIRGO_CARRIER_INTRO");
}