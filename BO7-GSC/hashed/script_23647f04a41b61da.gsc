/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_23647f04a41b61da.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_50fb9476adfdc82b;
#using script_cea808c219d9690;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_1a60f1ff58b060cf;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_3b7f67c5550003ac", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_VIRGO_VOID_ROOM_1";
  activity_common::registeractivitytype("OB_VIRGO_VOID_ROOM_1", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_VOID_ROOM_1", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_VOID_ROOM_1", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_VOID_ROOM_1", 3, &function_d4acef179eb9f9b2);
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_d9e8e80e629a7a91();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance function_31a5423fe3be5452();
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_7b253d2a921e4cbd() {}

function function_d9e8e80e629a7a91() {
  level thread utility::exploder("fx_freeway_crashsite");
  level thread utility::exploder("fx_freeway_crashsite_bc");
}

function function_31a5423fe3be5452() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  wait 3;
  struct = utility::getStruct("struct_scene_void_1", "targetname");

  if(isDefined(struct)) {
    struct scene::play();
  }

  activity_instance_common::endactivity(self, 1);
  level thread namespace_61df759ff4848e08::function_fd651f20ec8fbe98("OB_VIRGO_JAPAN_INTRO");
}

function function_297f339f3572d514() {
  thread namespace_61df759ff4848e08::function_70674852bcdd6cd3("struct_virgo_void_room_1_end", "flag_virgo_void_room_1_done", &"sat_ob_story_missions/virgo_interact_upload");
  level namespace_a445344683b95f2d::function_8d45fc2fb5f863eb();
  namespace_61df759ff4848e08::function_92a18d0f692a346b("OB_VIRGO_VOID_ROOM_1");
  level utility::flag_wait("flag_virgo_void_room_1_done");
}