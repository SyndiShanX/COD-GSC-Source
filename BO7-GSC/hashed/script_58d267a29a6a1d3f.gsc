/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_58d267a29a6a1d3f.gsc
**********************************************/

#using script_16d8789bae43669e;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2327814f79a82228;
#using scripts\mp\interaction.gsc;
#using script_636bd827a012af12;
#using script_7017690291f0d39c;
#using script_b15152321286ea3;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\hud_util;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_capricorn\mp_sat_ob_capricorn;

#namespace namespace_209473d0cb90a056;

function private autoexec __init__system__() {
  system::register(#"hash_79d19185ed2e193", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_CAPRICORN_HIJACK_THROTTLE";
  activity_common::registeractivitytype("OB_CAPRICORN_HIJACK_THROTTLE", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_CAPRICORN_HIJACK_THROTTLE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_CAPRICORN_HIJACK_THROTTLE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_CAPRICORN_HIJACK_THROTTLE", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_CAPRICORN_HIJACK_THROTTLE");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  mp_sat_ob_capricorn::function_b235c904b2fb0fc2("hijacked");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance start();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance main();
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  removeallcorpses();
}

function player_joined_activity(var_8fb6571535ac1544) {
  activity_instance = self;
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;

  foreach(player in player_list) {
    activity_instance thread player_setup(player);
  }
}

function start() {
  activity_instance = self;
}

function main() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  thread namespace_b2ac20120137938a::function_70b337000fbf32e4();
  level waittill(#"hash_89416ff8164e95a");
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_HIJACK_THROTTLE");
  throttle_prop = getEnt("OB_CAPRICORN_HIJACK_THROTTLE_PROP", #targetname);
  throttle_prop.animname = "throttle_prop";
  throttle_prop.targetname = throttle_prop.animname;
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "capricorn_hijack_boat_throttle", {
    #objective: "sat_ob_objectivemarker_storymissionmain", #waypoint: "sat_ob_objectivemarker_location"}, "boat_lever_reached", undefined, undefined, 0, 1, 0, undefined, undefined, undefined, undefined, (0, -1.2, 16));
  level thread mp_sat_ob_capricorn::function_776ea74dd9e92d46("flag_boat_throttle_used", "capricorn_hijack_boat_throttle");
  interact = interaction::register_interact(throttle_prop.origin + (0, 0, 10), 64, &function_ac6affd6dc1c6fb9, &"sat_ob_story_missions_capricorn/ob_capricorn_hijack_throttle_interact_title");
  interact setCursorHint("HINT_BUTTON");
  level waittill(#"hash_34e06dca740f2612", var_cbbc87a8381f8586);
  interact delete();
  thread namespace_1f3f9eb1e9681da5::function_9dbeaf9ca833864(activity_instance, "player_catchup_hijack_throttle", "flag_computer_throttle_complete", 5, "flag_computer_throttle_begin", undefined, 1);
  level utility::flag_set("flag_boat_throttle_used");
  thread function_9074a37b6899e0ed();
  var_cbbc87a8381f8586 playrumbleonpositionforclient("capricorn_throttle", var_cbbc87a8381f8586.origin);
  var_cbbc87a8381f8586 coop::function_eb6e09941acb48e9();
  var_b4f7901e74770bdb = utility::getStruct("sat_cin_cap_290_defend_throttle_vm");
  var_b4f7901e74770bdb scene::play([throttle_prop, var_cbbc87a8381f8586]);

  if(var_cbbc87a8381f8586) {
    var_cbbc87a8381f8586 stoprumble("capricorn_throttle");
  }

  structs = ob_story_mission_utils::function_d1036f8fc4599286("OB_CAPRICORN_FORGE");
  utility::flag_wait("flag_computer_throttle_complete");
  options = spawnStruct();
  options.var_cf3cd026b466658c = "forge_crash_regroup_countdown_completed";
  options.flag = "forge_crash_cinematic_completed";
  options.timeout = 47;
  options.Initiator = var_cbbc87a8381f8586;
  options.structs = structs;
  options.var_cd36d07b9fd39207 = 1;
  level thread coop::function_dd1f5272db910886("sat_capricorn_boat_ram", options);
  utility::kill_exploder("boats_vista");
  utility::flag_wait("forge_crash_regroup_countdown_completed");
  function_fa06320bbab31238();
  utility::flag_wait("flag_hijack_throttle_done");
}

function private function_9074a37b6899e0ed() {
  wait 3.7;

  foreach(player in level.players) {
    player thread hud_util::fade_out(0.5);
    player val::set("cinematic", "show_hud", 0);
  }

  utility::flag_wait("forge_crash_cinematic_completed");

  foreach(player in level.players) {
    player thread hud_util::fade_in(0.5);
    player val::reset_all("cinematic");
  }

  level utility::flag_set("flag_hijack_throttle_done");
}

function private function_ac6affd6dc1c6fb9(player) {
  level notify(#"hash_34e06dca740f2612", player);
}

function private player_setup(player) {
  activity_instance = self;
  utility::callsharedfunc(#"gametype", #"hash_b64530c1428fda8", player);
}

function function_fa06320bbab31238() {
  namespace_4777a3a658cd16d9::function_10cb28afaba3a350();
  namespace_f573006e36c70d1d::function_3016c03d17f0e3ea();

  if(hasareaswap("areaswap_capricorn_boat") && getareaswapstate("areaswap_capricorn_boat") == "before") {
    setareaswapstate("areaswap_capricorn_boat", "after");
  }
}