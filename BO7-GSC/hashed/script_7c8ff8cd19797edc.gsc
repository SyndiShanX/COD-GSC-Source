/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7c8ff8cd19797edc.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using script_4fa7e9e11630166c;
#using script_60cd1c57e94be8d7;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\mp_agent;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\utility\game_utility;

#namespace namespace_2f9117a1b4b565d6;

function private autoexec __init__system__() {
  system::register(#"hash_3d824de98624158b", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("CONTRACT_ARIES_T1", &activity_type_init);
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("CONTRACT_ARIES_T1", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("CONTRACT_ARIES_T1", 1, &function_477932e3884ea1fd);
  activity_common::function_944074f3079c1d4e("CONTRACT_ARIES_T1", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("CONTRACT_ARIES_T1", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "CONTRACT_ARIES_T1");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &player_left_activity, "CONTRACT_ARIES_T1");
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function function_477932e3884ea1fd() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  namespace_b451b5202140ccde::function_855fd697c30b090c(0);
  namespace_b451b5202140ccde::function_9025afff14ea9bee(1);
  marshall = function_c851f2182f65f23b();
  game_utility::questcircle_create("Assassination_Br", marshall.origin, 3000);
  game_utility::questcircle_showtoplayer(level.players[0]);
  level thread function_bdf6b3d7b1a3d08b(marshall.origin);
  var_90f01824d7263d2f = utility::getStruct("s_interact_marshall", "targetname");
  interact = interaction::register_interact(var_90f01824d7263d2f.origin, 300, undefined, undefined, undefined, undefined, undefined, "HINT_BUTTON");
  interact waittill(#"trigger");
  interact makeunusable();
  activity_instance_common::endactivity(activity_instance, 1);
}

function activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_cb3c402b71a62d43() {
  return (0, 0, 0);
}

function function_470b4f0cecef4cf4(relevantinfostruct) {
  var_983974fc347bb3cb = spawnStruct();
  var_983974fc347bb3cb.origin = (0, 0, 0);
  var_983974fc347bb3cb.angles = (0, 0, 0);
}

function player_joined_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
}

function player_left_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
}

function function_c851f2182f65f23b() {
  var_b680de28c8bf9424 = utility::getStruct("s_spawn_location_marshall", "targetname");
  marshall = mp_agent::spawnnewagentaitype("sat_ally_ar", var_b680de28c8bf9424.origin, var_b680de28c8bf9424.angles, "allies");
  return marshall;
}

function function_bdf6b3d7b1a3d08b(objective_position) {
  self.var_20c5d91dac05066c = namespace_d7fa4530141146a5::function_de87bf7072515cd3("jup_ob_objectivemarker_bigbounty_nodistance", 1, 1);
  objidpoolmanager::update_objective_position(self.var_20c5d91dac05066c, objective_position);
}