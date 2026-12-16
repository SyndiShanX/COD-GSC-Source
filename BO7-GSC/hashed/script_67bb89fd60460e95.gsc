/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_67bb89fd60460e95.gsc
**********************************************/

#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_util.gsc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_1c2c45c327ba734d;

function private autoexec __init__system__() {
  system::register(#"hash_c603028ceb39e361", undefined, undefined, &post_main);
}

function private post_main() {
  level thread init();
}

function private init() {
  utility::flag_wait("scriptables_ready");
  level.var_ef891914a34059d4 = [];
  var_a16f266a4b31b7c8 = utility::getStructArray("robot_controller");

  foreach(loc in var_a16f266a4b31b7c8) {
    station = utility::spawn_model(%"sat_locust_zm_controller_holder", loc.origin, loc.angles);
    var_b7c20e952187310f = station.origin + anglestoleft(station.angles) * 2.25;
    var_b7c20e952187310f += (0, 0, 8);
    type = loc.script_noteworthy == "primary" ? % "zmloot_sat_locust_quest_bernard_primary" : % "zmloot_sat_locust_quest_bernard_secondary";
    params = {
      #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: station.angles, #spawnorigin: var_b7c20e952187310f, #asset: type
    };
    controller = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
    controller.origin = var_b7c20e952187310f;
    controller setscriptablepartstate(controller function_84ad2f70189ee7c3(), #"hidden");
    station.controller = controller;
    level.var_ef891914a34059d4[loc.script_noteworthy] = station;
  }

  utility::flag_set("robot_controllers_init");
}