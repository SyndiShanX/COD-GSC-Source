/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_22a69f24da598f4f.gsc
**********************************************/

#using script_1369f66fa8958a74;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\agents\agent_utils.gsc;
#using script_3d4b3584d0660f20;
#using script_72c560c01b74f3db;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\coop;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_a658d83bd32cf09b;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_ead223853fc9c790", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LEO_FACILITY_CRADLE";
  activity_common::registeractivitytype("OB_LEO_FACILITY_CRADLE", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_CRADLE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_CRADLE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_CRADLE", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_LEO_FACILITY_CRADLE");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_ddb8266e877a7c1c();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  activity_instance thread function_d9abfd94f0a8408d();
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
}

function function_ddb8266e877a7c1c() {
  thread namespace_4fae4dbdcfe7db94::function_96b32ff9e4b0fc4c();
  thread namespace_4fae4dbdcfe7db94::function_d2eaefb295692571();
  thread namespace_fc92da645acfbbdc::function_1b86168fadcfb49d();
  namespace_4fae4dbdcfe7db94::unlock_door("central_to_lower_atrium_door");
  namespace_4fae4dbdcfe7db94::function_2194005ccd8c127c("presentation_ff", "targetname", 1);
  namespace_4fae4dbdcfe7db94::function_2194005ccd8c127c("quantum_computer_ff", "targetname", 1);
}

function function_d9abfd94f0a8408d() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  if(!level utility::flag("facility_escape_1_complete")) {
    struct = utility::getStruct("facility_cradle_interact");
    prompt = gameobjects::createhintobject(struct.origin, "HINT_BUTTON", undefined, &"mp_dmz_locks/unlock_door");
    prompt waittill(#"trigger");
    prompt delete();
  }

  function_1fb37f5a954dbafb();
  thread namespace_4fae4dbdcfe7db94::function_5bc972408ebad07a();
  thread namespace_4fae4dbdcfe7db94::function_81942b7272d9ec15();
  level utility::flag_set("facility_cradle_complete");
  activity_instance_common::endactivity(self, 1);

  if(!isDefined(level._ai_group[self.script_aigroup])) {
    return [];
  }

  ai_labs2 = ai_spawn_director::get_ai_group_ai("ai_labs2");
  var_1204bc776f410f05 = arraycombine(ai_labs2, level.var_86b4f924b6d54f57);

  foreach(guy in var_1204bc776f410f05) {
    if(isalive(guy)) {
      guy.var_b6fba264632f0984 = "despawn";
      guy.nocorpse = 1;
      guy.var_a13bed1ac47e1b2c = 1;
      guy.dropweapon = 0;
      guy.nodrop = 1;
      guy agent_utils::despawnagent();
    }
  }
}

function function_1fb37f5a954dbafb() {
  level utility::flag_set("flag_leo_cradle_cinematic_start");
  activity_name = "OB_LEO_FACILITY_ESCAPE_2";
  a_spawn_points = getspawnarray("mp_ob_spawn_start");
  a_s_start = [];

  foreach(spawn_point in a_spawn_points) {
    if(spawn_point.script_noteworthy == activity_name) {
      a_s_start[a_s_start.size] = spawn_point;
    }
  }

  a_s_start = arrayrandomize(a_s_start);

  if(getdvarint(@ "hash_3281ead04b48dd20") == 1 || !coop::function_7ca3c7aac4a3136b()) {
    coop::teleport_players(level.players, a_s_start);
    return;
  }

  var_4e5299c9fc73d803 = getEntArray("trapped_doors", "targetname");

  foreach(door in var_4e5299c9fc73d803) {
    door.animname = door.script_noteworthy;
  }

  thread function_c1b94a1fb1d7cdcb();
  level utility::flag_set("flag_leo_cradle_cinematic_start");
  var_cc349b458e65d865 = utility::getStruct("facility_cradle_interact");
  coop::function_dd1f5272db910886("sat_leo_trapped", {
    #timeout: 106, #Initiator: var_cc349b458e65d865, #structs: a_s_start
  });
  level utility::flag_set("flag_leo_cradle_cinematic_done");
}

function function_c1b94a1fb1d7cdcb() {
  var_e4b995e2df92f1ae = utility::getStruct("facility_cradle_glass");
  wait 69.5;
  glassradiusdamage(var_e4b995e2df92f1ae.origin, 100, 100, 100);
}