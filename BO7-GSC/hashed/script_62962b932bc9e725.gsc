/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_62962b932bc9e725.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_3edd59d0d3fc3262;
#using script_48f5e14d6e16ff6;
#using scripts\mp\ob\systems\ob_activity_manager.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob;

#namespace namespace_7ee3d2c871406991;

function private autoexec __init__system__() {
  system::register(#"hash_3030bafbf92ad4de", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  var_bee88dc45b24de19 = ob::function_8e85a31e9afefe86();

  if(!var_bee88dc45b24de19.var_49178f6e5c220274) {
    return;
  }

  activity_common::registeractivitytype("REV_OB_LIBRA_MISSION_LAUNCH", &activity_type_init);
  level callback::add(#"player_connect", &on_player_connect);
}

function on_player_connect(params) {
  self notify(#"hash_869e435621306757");
  self endon(#"hash_869e435621306757");
  level endon(#"game_ended");
  self endon(#"disconnect");
  utility::flag_wait("scriptables_ready");
  namespace_299913de46d0a77::function_6cbd020a22fe877b(self, #"libra_launch");

  while(!isDefined(level.var_27651edb1719de7f)) {
    waitframe();
  }

  if(getdvarint(@ "hash_8bd16c6d701b3215", 1)) {
    utility::ent_flag_wait("taurus_cradle_vent_ended");
  }

  activity_participation::function_bc67362dace4370c(level.var_27651edb1719de7f, self, "PlayerJoinedInteract");
  thread function_4a88b972a328643d();
  namespace_299913de46d0a77::function_679891aca49647ad(self, #"libra_launch");
}

function function_4a88b972a328643d() {
  self waittill(#"hash_1b6b9613636daa6a");
  thread on_player_connect({});
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("REV_OB_LIBRA_MISSION_LAUNCH", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("REV_OB_LIBRA_MISSION_LAUNCH", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("REV_OB_LIBRA_MISSION_LAUNCH", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("REV_OB_LIBRA_MISSION_LAUNCH", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "REV_OB_LIBRA_MISSION_LAUNCH");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &player_left_activity, "REV_OB_LIBRA_MISSION_LAUNCH");
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.var_27651edb1719de7f = activity_instance;
  activityvariantdefinition = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.var_91c91f4a631c481d = activityvariantdefinition;
  waitframe();
  activityjoininteracts = level.activities.var_3a2ba6751c464ab7[activity_instance.id] ?? [];

  foreach(joininteract in activityjoininteracts) {
    joininteract.var_875dcaee89ecc840 = 1;
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(getDvar(@ "hash_76c1f431f7edc201") == "taurus_cradle_vents") {
    level utility::flag_wait("squad_play_begin");
    wait 3;
  }

  squad = self.playerparticipants;
  var_29c7001cc55ded5a = squad[0];

  foreach(player in squad) {
    if(player isfireteamleader()) {
      var_29c7001cc55ded5a = player;
      break;
    }
  }

  playlistid = var_29c7001cc55ded5a function_ba1793aee415985f() ? getdvarint(@ "hash_f8641d7a3facd31c", 273) : getdvarint(@ "hash_f53f011cce6a052", 275);
  level namespace_b3838f71602cbab1::function_a67658b80a231508(var_29c7001cc55ded5a, playlistid, "sat_libra_load");
  activity_instance_common::endactivity(activity_instance, 1);
}

function activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  activity_instance thread function_1b10585c0a2c7dc6("REV_OB_LIBRA_MISSION_LAUNCH", activity_instance.varianttag);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_1b10585c0a2c7dc6(activity, variant) {
  level endon(#"game_ended");
  activity_instance = self;
  var_380798684b2af534 = level.var_e607236b193eb0c1.var_5992a4946aeeca5a[activity_instance.varianttag];
  activity_instance waittill(#"instance_destroyed");
  level namespace_f072bc6489450c19::function_d65108bd52726c7c(var_380798684b2af534, undefined);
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

function function_e6c9b915f5d336c6(squad) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  level thread overlord::playconversation("libra_mission_launch_intro", squad);
}