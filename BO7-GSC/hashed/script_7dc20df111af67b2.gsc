/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7dc20df111af67b2.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using script_61b40095fd0502f0;
#using script_636bd827a012af12;
#using script_72c560c01b74f3db;
#using script_b15152321286ea3;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_capricorn\mp_sat_ob_capricorn;
#using scripts\mp\mp_agent;

#namespace namespace_7f1127741c37730b;

function private autoexec __init__system__() {
  system::register(#"hash_e05bea3fd4a3d8da", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_CAPRICORN_HIJACK_BOSS";
  activity_common::registeractivitytype("OB_CAPRICORN_HIJACK_BOSS", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_CAPRICORN_HIJACK_BOSS", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_CAPRICORN_HIJACK_BOSS", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_CAPRICORN_HIJACK_BOSS", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_CAPRICORN_HIJACK_BOSS");
}

function activity_setup() {
  level.request_ids = undefined;
  thread ob_story_mission_utils::function_74568e1a469e1eba("p1_activity_hijacked_boss_weapons", "hijack_staged_gear_clean_up", 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("p1_activity_hijacked_boss_equipment", "hijack_staged_gear_clean_up", 1);
  thread ob_story_mission_utils::function_fa27c4afc0f886da("p1_activity_hijacked_boss_item", "hijack_staged_gear_clean_up", 1);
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
  level utility::flag_set("hijack_staged_gear_clean_up");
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
  level utility::flag_set("flag_igc_ended");
  utility::flag_wait("squad_play_begin");

  if(level.coop_reload == 1) {
    mp_sat_ob_capricorn::function_4fb7fff71f7b9c03();
  }

  thread namespace_b2ac20120137938a::function_4e424ef6fb2890c9();
  thread ob_story_mission_utils::function_689502f655e7322f("OB_CAPRICORN_HIJACK_BOSS");
  thread function_212c851ae24965bf();

  foreach(player in level.players) {
    player utility::callsharedfunc(#"hint", #"add_simple", "hint_black_hat", &"sat_ob_story_missions_capricorn/black_hat_hint", 10);
  }

  level utility::flag_wait("flag_encounter_hijack_defend_vtol_reinforcement_completed");

  if(isalive(level.var_cfabb5f5e2963e56)) {
    level.var_cfabb5f5e2963e56 waittill(#"death");
  }
}

function private function_b9deac1ae17d690b(var_671b55344bb0546d, var_e9e93dd22587874f) {
  if(var_e9e93dd22587874f.var_c114be1c6909ec22 > 0) {
    var_e9e93dd22587874f.var_c114be1c6909ec22--;
    return true;
  }

  return false;
}

function private function_259560a64c6624b1(var_671b55344bb0546d, userdata) {
  thread function_1ca14f3f1fb14b9(var_671b55344bb0546d);
}

function function_212c851ae24965bf() {
  level endon(#"hijack_boss_done");
  var_e9e93dd22587874f = {
    #var_c114be1c6909ec22: 1
  };
  var_671b55344bb0546d = namespace_76de21d55cf80789::function_92b671064b0b1ce2("encounter_hijack_defend", 1, 1, 1, 1);
  ai_spawn_director::function_71b3c575c1426546(var_671b55344bb0546d, &function_d36e10632c66ffad);
  ai_spawn_director::function_c99d360d62c49a9c(var_671b55344bb0546d, &function_b9deac1ae17d690b, var_e9e93dd22587874f);
  ai_spawn_director::function_5a08798970350207(var_671b55344bb0546d, &function_259560a64c6624b1);
  thread namespace_76de21d55cf80789::function_e9091e3a4b3537eb(self, "encounter_hijack_defend_vtol_reinforcement", "flag_encounter_hijack_defend_vtol_reinforcement_completed");
  var_29e862acacc45ded = utility::getStruct("ai_encounter_capricorn_hijacked_reinforcement_dawg", "targetname");
  level.var_cfabb5f5e2963e56 = spawn_dawg(var_29e862acacc45ded);
  waitframe();
}

function function_1ca14f3f1fb14b9(var_671b55344bb0546d) {
  self notify(#"hash_efa11843e43a4a34");
  level endon(#"hijack_boss_done");
  self endon(#"hash_efa11843e43a4a34");

  while(ai_spawn_director::function_16096fa7d6fa6642(var_671b55344bb0546d, 0)) {
    waitframe();
  }

  level utility::flag_set("hijack_boss_done");
}

function private player_setup(player) {
  activity_instance = self;
  utility::callsharedfunc(#"gametype", #"hash_b64530c1428fda8", player);
}

function function_d36e10632c66ffad(requestid, instance, agent, ai_data) {
  closest_player = function_47c86977a18df38b(level.players, agent.origin);
  agent getenemyinfo(closest_player);
  agent forcethreatupdate();
  agent function_fa32376aaa88a7a2(closest_player.origin, 2048);
}

function private spawn_dawg(struct) {
  dawg = mp_agent::spawnnewagentaitype("sat_dawg_sm", struct.origin, struct.angles, "team_hundred_ninety");
  owner = utility::spawn_tag_origin(struct.origin, struct.angles);
  owner.team = "team_hundred_ninety";
  var_d519d283a3562852 = {
    #var_dd69126acf83ac6a: 1
  };
  dawg dawg::function_870a7c5b157cdffb(owner, var_d519d283a3562852);
  return dawg;
}

function private function_2877d4215097153c(var_bd3dc139b2001bb2, activity_instance, var_326f69fc7c3bcb6e = undefined) {
  var_7170800274c8fdfa = activity_instance namespace_76de21d55cf80789::function_dd54dae45031dade(var_bd3dc139b2001bb2, 1, 1, 2, 1);

  foreach(var_671b55344bb0546d in var_7170800274c8fdfa) {
    namespace_76de21d55cf80789::function_202051e510314502(var_671b55344bb0546d, &function_10ce9a6dcccdd4a0, activity_instance);

    if(isDefined(var_326f69fc7c3bcb6e)) {
      ai_spawn_director::function_a49c35b72d6b6fea(var_671b55344bb0546d, var_326f69fc7c3bcb6e);
    }
  }
}

function private function_10ce9a6dcccdd4a0(request_id, activity_instance) {
  activity_instance namespace_76de21d55cf80789::function_43917fc6522a277(request_id);
}