/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_64e96dd8d434e096.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_3d4b3584d0660f20;
#using script_3edd59d0d3fc3262;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\operator;

#namespace namespace_11b0800b3830b4c0;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_f85c5b063f9d114d", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LEO_FACILITY_INTRO_IGC";
  activity_common::registeractivitytype("OB_LEO_FACILITY_INTRO_IGC", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_INTRO_IGC", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_INTRO_IGC", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_INTRO_IGC", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_LEO_FACILITY_INTRO_IGC");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_61663271f4581fab();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  activity_instance thread function_984019600b425c();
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
    activity_instance thread player_setup(player);
  }
}

function function_7b253d2a921e4cbd() {}

function player_setup(player) {
  activity_instance = self;
  function_8ae646dfd1e4aa81();
}

function private function_8ae646dfd1e4aa81() {
  var_a2684dedbb3accf6 = [];

  foreach(player in level.players) {
    var_c94fe7a52bb293af = player function_66df206dec9fe1ae();
    models = operator::function_fb2ad6ca3c6b708d(var_c94fe7a52bb293af);
    var_a2684dedbb3accf6 = arraycombine(var_a2684dedbb3accf6, models);
  }

  if(var_a2684dedbb3accf6.size > 0) {
    foreach(player in level.players) {
      player thread utility::player_prestream_assets("leo_facility_intro", "model", var_a2684dedbb3accf6, undefined, -1);
    }
  }
}

function function_61663271f4581fab() {
  thread namespace_4fae4dbdcfe7db94::function_96b32ff9e4b0fc4c();
  thread namespace_4fae4dbdcfe7db94::function_d2eaefb295692571();
}

function function_984019600b425c() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  if(!getdvarint(@ "hash_8654b7e8fa452fff", 0)) {
    coop::function_dd1f5272db910886("sat_cin_leo_guild_facility_intro", {
      #timeout: 97, #countdown: 0, #var_f30dcea9829795ca: 1
    });
  }

  foreach(player in level.players) {
    player utility::function_3097ce0f6896559b("leo_facility_intro");
  }

  level utility::flag_set("facility_intro_igc_complete");
  namespace_299913de46d0a77::mark_complete(level.players, #"leo_launch");
  activity_instance_common::endactivity(self, 1);
}