/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_64ee2937f86a1d5c.gsc
**********************************************/

#using script_1369f66fa8958a74;
#using script_169d47bdecd29782;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_33603468db56cdce;
#using script_3d4b3584d0660f20;
#using script_3edd59d0d3fc3262;
#using script_636bd827a012af12;
#using script_72c560c01b74f3db;
#using script_b6e1b91bd537d5b;
#using script_cb233a7d6343014;
#using scripts\asm\asm;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\cap;
#using scripts\common\chyron;
#using scripts\common\hints;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_leo\mp_sat_ob_leo_audio;

#namespace namespace_1674a18ad0564da6;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_64fc110faa39a547", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LEO_FACILITY_INTRO";
  activity_common::registeractivitytype("OB_LEO_FACILITY_INTRO", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_INTRO", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_INTRO", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LEO_FACILITY_INTRO", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_LEO_FACILITY_INTRO");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_336416a4ba25b3bd();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  activity_instance thread function_9a7d845610369076();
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

function function_336416a4ba25b3bd() {
  thread namespace_4fae4dbdcfe7db94::function_96b32ff9e4b0fc4c();
  thread namespace_4fae4dbdcfe7db94::function_d2eaefb295692571();
}

function function_9a7d845610369076() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_facility_intro_weapon", "facility_to_jungle_complete", 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("s_facility_intro_equipment", "facility_to_jungle_complete", 1);
  level thread namespace_9ecaa3f24c4e395f::function_76802eae64efc074();
  level utility::flag_set("flag_leo_nm_intro");
  chyron::function_d41002779543c80e();

  foreach(player in level.players) {
    player thread function_6ff2801cfc7520cb();
  }

  thread function_260a0478f4090d53();
  thread function_ef0256392a887a9d();
  level thread ob_story_mission_utils::function_e6799e9a19df2365("struct_cache_atrium");
  level thread namespace_fc92da645acfbbdc::function_bfcbe50d72e45ea7();
  facility_in_led_hall = getEnt("facility_in_led_hall", #targetname);

  if(isDefined(facility_in_led_hall)) {
    facility_in_led_hall waittill(#"trigger");
  }

  level utility::flag_set("facility_intro_complete");
  namespace_299913de46d0a77::mark_complete(level.players, #"leo_launch");
  activity_instance_common::endactivity(self, 1);
}

function function_6ff2801cfc7520cb() {
  self endon(#"death_or_disconnect");
  wait 6;
  hints::function_877f39954b831832("leo_navi_hint", &"sat_ob_story_missions/leo_navi_hint", 6);
}

function private function_260a0478f4090d53() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_45d1aab33743f656");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "presentation_puzzle_interact", undefined, "", undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
}

function function_d45356e533323c8c() {}

function function_ef0256392a887a9d() {
  utility::exploder("facility_intro_hallway_smoke");
  level utility::flag_set("flag_intro_encounter_start");
  level.var_a28f00842c3ee57b = [];
  level.intro_nodes = getnodearray("intro_nodes", "targetname");
  scene_struct = utility::getStruct("sat_scene_ai_smoke_react_vig", "targetname");

  if(isDefined(scene_struct)) {
    scene_struct thread scene::play();
    var_3ea02c1a2031d07f = scene_struct scene::function_20b3387e3454e668("Types_Prop");
    enemies = [];

    foreach(var_d78e94d0cd610e9e in var_3ea02c1a2031d07f) {
      var_d78e94d0cd610e9e.entity.var_2fc3a5fb762afb6e = 1;
      enemies[enemies.size] = var_d78e94d0cd610e9e.entity;
    }

    level notify(#"hash_323ddea58a826636", undefined, enemies);
  }

  foreach(player in level.players) {
    player thread function_a668a07d3aa91d11();
  }

  foreach(player in level.players) {
    player thread function_5939fb3872dd8f1d();
  }

  foreach(player in level.players) {
    player thread function_ea8d7ff93adaf61c();
  }

  facility_atrium_encounter_start_trig = getEnt("facility_atrium_encounter_start_trig", #targetname);
  facility_atrium_encounter_start_trig waittill(#"trigger");

  foreach(player in level.players) {
    player thread function_a4c2b95bec1c6c9c();
  }

  level utility::flag_set("flag_atrium_encounter_start");
  atrium1_wave1 = ai_spawn_director::array_spawn_targetname("atrium1_wave1");
  level thread function_87c57f2f89607670(atrium1_wave1);
  level thread function_d77fa28d0799957b();
  level thread namespace_9ecaa3f24c4e395f::function_31edf6edcc0d5b29();
  level thread namespace_9ecaa3f24c4e395f::function_992fc75ffb5cde03();
  stealth_manager::set_stealth_bundle("sat_stealth_ob_sm_leo");
  level thread namespace_ffc8435b0f244783::function_fb5bae64d4ed5f91(atrium1_wave1);

  foreach(guy in atrium1_wave1) {
    guy.goalradius = 20;
    guy aisettargetspeed(56);
    guy function_630eac6fd6900a61("sat_ob_sm_leo_intro", 0);
  }

  level thread namespace_4fae4dbdcfe7db94::function_2463b23bc69b1a0a(atrium1_wave1, atrium1_wave1.size - 4, "flag_atrium_wave2");
  utility::flag_wait("flag_atrium_wave2");

  if(utility::flag("flag_atrium1_stealth_broke")) {
    level thread namespace_4fae4dbdcfe7db94::function_ac9de8895f3e4a23(atrium1_wave1, "vol_atrium1_back");
  }
}

function function_a4c2b95bec1c6c9c() {
  self endon(#"death_or_disconnect");
  utility::flag_wait("flag_stealth_vo_said");
  hints::function_877f39954b831832("leo_stealth_hint", &"sat_ob_story_missions/leo_stealth_hint", 5);
}

function function_a668a07d3aa91d11() {
  self endon(#"death_or_disconnect");
  door_trig = getEnt("intro_hallway_door", "script_noteworthy");
  door_trig waittill(#"trigger");
  hints::function_877f39954b831832("leo_supply_cache_hint", &"sat_ob_story_missions/leo_supply_cache_hint", 5);
}

function function_5939fb3872dd8f1d() {
  self endon(#"death_or_disconnect");
  self waittill(#"damage");
  hint_string = self usinggamepad() ? &"sat_ob_story_missions/leo_plate_hint" : &"sat_ob_story_missions/leo_plate_hint_kbm";
  hints::function_877f39954b831832("leo_plate_hint", hint_string, 10);
}

function function_ea8d7ff93adaf61c() {
  self endon(#"death_or_disconnect");
  self notifyonplayercommand("ability_used", "+smoke");
  self notifyonplayercommand("equipment_used", "+frag");
  utility::waittill_any("ability_used", "equipment_used");
  hints::function_877f39954b831832("leo_recharge_hint", &"sat_ob_story_missions/leo_recharge_hint", 10);
  self notifyonplayercommandremove("ability_used", "+smoke");
  self notifyonplayercommandremove("equipment_used", "+frag");
}

function function_87c57f2f89607670(guys) {
  foreach(guy in guys) {
    guy thread function_8db66143117151f3();
  }

  level thread function_761e0948c21df538(guys);
}

function function_8db66143117151f3() {
  utility::waittill_any("stealth_investigate", "stealth_hunt", "stealth_combat", "startCombatRush");
  wait 1.5;
  utility::flag_set("flag_atrium1_stealth_broke");
  level notify(#"flag_atrium1_stealth_broke");
}

function function_761e0948c21df538(guys) {
  utility::flag_wait("flag_atrium1_stealth_broke");
  guys = utility::array_removedead_or_dying(guys);

  foreach(guy in guys) {
    guy aieventlistenerevent("combat");
    guy.forcegoal = 0;
    guy.fixednode = 0;
    guy cleargoalentity();

    if(guy.stealth_enabled) {
      guy setstealthstate("combat");
    }

    if(isDefined(guy.script_goalvolume)) {
      vol = getEnt(guy.script_goalvolume, "targetname");
      guy setgoalvolumeauto(vol);
    }
  }
}

function function_d77fa28d0799957b() {
  level endon(#"hash_b19d0e139c876f55");
  utility::flag_wait("flag_atrium1_stealth_broke");
  namespace_4fae4dbdcfe7db94::lock_door("lower_atrium_to_central_door");
  trig = getEnt("trig_toggle_reinforcements", #targetname);
  trig utility::trigger_off();
  wait 1;
  namespace_4fae4dbdcfe7db94::unlock_door("atrium_reinforcement_door");
  atrium1_wave2 = ai_spawn_director::array_spawn_targetname("atrium1_wave2");
  var_1204bc776f410f05 = ai_spawn_director::get_ai_group_ai("ai_atrium1");
  level thread function_a449d39996b66fa7();
  namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d("presentation_puzzle_interact");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_60a27c7d47197c69");
  wait 2;
  level thread namespace_4fae4dbdcfe7db94::function_df0396a50445e0c4("intro_fire_alarms", "flag_central_player_entered_space");
  level thread function_18af04b589172140();
  thread namespace_9ecaa3f24c4e395f::function_bff5063e5cb50c64("dx_wc_mleo_lprc_gpa1_alertsecuritybreachd", "pa_struct_intro");
  level thread namespace_4fae4dbdcfe7db94::function_2463b23bc69b1a0a(var_1204bc776f410f05, var_1204bc776f410f05.size, "flag_atrium_encounter_done");
  utility::flag_wait("flag_atrium_encounter_done");
  wait 1.3;
  ob_story_mission_utils::function_689502f655e7322f(%"hash_45d1aab33743f656");
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "presentation_puzzle_interact", undefined, "", undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
  namespace_4fae4dbdcfe7db94::unlock_door("lower_atrium_to_central_door");
}

function function_18af04b589172140() {
  var_68b32a8bafee7061 = "flag_central_player_entered_space";
  var_31a05a4408402347 = "intro_alarm_tick";
  period = 1.5;
  level thread namespace_4fae4dbdcfe7db94::function_1bab6e2d7971dbb0("amb_emt_security_alarm_1", (12992, 3555, -4687), var_31a05a4408402347, var_68b32a8bafee7061);
  level thread namespace_4fae4dbdcfe7db94::function_1bab6e2d7971dbb0("amb_emt_security_alarm_2", (12992, 1313, -4687), var_31a05a4408402347, var_68b32a8bafee7061);
  level thread namespace_4fae4dbdcfe7db94::function_eae6f210af41e04f(var_31a05a4408402347, period, var_68b32a8bafee7061);
}

function function_a449d39996b66fa7() {
  var_1204bc776f410f05 = ai_spawn_director::get_ai_group_ai("ai_atrium1");
  level thread namespace_4fae4dbdcfe7db94::function_2463b23bc69b1a0a(var_1204bc776f410f05, var_1204bc776f410f05.size - 3, "flag_atrium_ending");
  utility::flag_wait("flag_atrium_ending");
  var_1204bc776f410f05 = utility::array_removedead_or_dying(var_1204bc776f410f05);
  level thread namespace_4fae4dbdcfe7db94::function_ac9de8895f3e4a23(var_1204bc776f410f05, "vol_atrium1_end");
  level thread namespace_4fae4dbdcfe7db94::function_2463b23bc69b1a0a(var_1204bc776f410f05, var_1204bc776f410f05.size - 2, "flag_atrium_ending2");
  utility::flag_wait("flag_atrium_ending2");

  foreach(guy in var_1204bc776f410f05) {
    if(isalive(guy)) {
      guy thread namespace_56c17948148b183f::player_seek_enable();
      guy thread function_21f4517e5f4572c3();
    }
  }
}

function function_21f4517e5f4572c3() {
  self endon(#"death");
  self endon(#"damage");
  wait 40;

  if(isalive(self)) {
    self kill();
  }
}

function function_56a5c0f3bde246df() {
  var_d8b25ddc3f9cb2a1 = getEnt("vol_atrium1_shg_left", "targetname");
  var_8b541f529a111182 = getEnt("vol_atrium1_shg_right", "targetname");
  guy = ai_spawn_director::get_ai_group_ai("intro_shg_guy");
  utility::flag_wait_any("flag_intro_shg_guy_right", "flag_intro_shg_guy_left");

  if(utility::flag("flag_intro_shg_guy_right")) {
    if(isalive(guy[0])) {
      guy[0] setgoalvolumeauto(var_8b541f529a111182);
    }
  }

  if(utility::flag("flag_intro_shg_guy_left")) {
    if(isalive(guy[0])) {
      guy[0] setgoalvolumeauto(var_d8b25ddc3f9cb2a1);
    }
  }
}

function function_6493060dfcce6319() {
  self endon(#"death");
  utility::ent_flag_wait("scene_active");
  utility::function_adae3a467e19ce3("scene_active");
  self kill();
  level utility::flag_set("flag_intro_encounter_done");
}

function function_cad1856423c11b02(requestid, activity_instance, agent) {
  level utility::flag_set("flag_intro_enemies_spawned");
}

function function_c52a12e9f0087453(requestid, instance, agent, ai_data) {
  self.goalradius = 32;
  level.var_a28f00842c3ee57b[level.var_a28f00842c3ee57b.size] = agent;

  if(isDefined(agent.asm)) {
    self.flashendtime = int(10000);
    agent thread asm::asm_setstate("pain_flashed_transition");
  }

  agent thread function_8ffb266b1fe580ea();
}

function function_855f8a33b1e09f7e() {
  level utility::flag_wait("flag_atrium_encounter_start");
  var_95b86e61b2c6a7 = utility::array_random(ob_story_mission_utils::function_5d03384bb6625b2e());
  self setgoalentity(var_95b86e61b2c6a7);
}

function function_4ec017f718a6b6be(requestid, activity_instance, agent) {
  level utility::flag_set("flag_atrium_enemies_spawned");
}

function function_ca5d2403f008077f(requestid, instance, agent, ai_data) {
  level.var_a28f00842c3ee57b[level.var_a28f00842c3ee57b.size] = agent;

  if(ai_data.script_noteworthy == "cap_call_advance") {
    wait 1;
    agent waittill(#"goal");
    agent thread cap::cap_start("sat_cap_act_turn", "sat_ai_sdr_call_advance");
  }

  agent thread function_8ffb266b1fe580ea();
}

function function_8ffb266b1fe580ea() {
  agent = self;
  level utility::flag_wait("flag_atrium_player_near_exit");
  var_eb4a3967b84aaf94 = utility::getStruct("atrium_lower_exit");

  if(distance(agent.origin, var_eb4a3967b84aaf94.origin) < 1000) {
    agent setgoalpos(var_eb4a3967b84aaf94.origin);
  } else {
    players = ob_story_mission_utils::function_5d03384bb6625b2e();
    closest_player = function_47c86977a18df38b(players, agent.origin);
    agent setgoalentity(closest_player);
    agent.goalradius = 32;
  }

  level utility::flag_wait("flag_led_hall_ff_destroyed");
  players = ob_story_mission_utils::function_5d03384bb6625b2e();
  closest_player = function_47c86977a18df38b(players, agent.origin);
  agent setgoalentity(closest_player);
  agent.goalradius = 32;
}

function function_c0911199b690c3fd(requestid, userdata, var_ed6db8a39c3296d8) {
  level utility::flag_set("flag_atrium_encounter_done");
  iprintln("atrium encounter complete!");
  ai_spawn_director::function_c0dbeea93ba5e2fe(level.var_401eccc3f6cbbf41);
}

function function_fad4ff2be252158e(requestid, activity_instance, agent) {
  if(utility::flag("flag_atrium_player_near_exit")) {
    return;
  }

  level.var_a28f00842c3ee57b = utility::array_removedead_or_dying(level.var_a28f00842c3ee57b);

  if(level.var_a28f00842c3ee57b.size < 9) {
    iprintln("enemies retreat to exit");
    var_eb4a3967b84aaf94 = utility::getStruct("atrium_lower_exit_2");

    foreach(agent in level.var_a28f00842c3ee57b) {
      agent setgoalpos(var_eb4a3967b84aaf94.origin);
    }

    return;
  }

  if(level.var_a28f00842c3ee57b.size < 13) {
    iprintln("enemies retreat");
    var_eb4a3967b84aaf94 = utility::getStruct("atrium_lower_exit");
    var_47f1af4c864400e5 = utility::getStruct("atrium_upper_exit");
    var_4fde63ec19357927 = [var_eb4a3967b84aaf94, var_47f1af4c864400e5];

    foreach(agent in level.var_a28f00842c3ee57b) {
      agent setgoalpos(function_47c86977a18df38b(var_4fde63ec19357927, agent.origin).origin);
    }
  }
}