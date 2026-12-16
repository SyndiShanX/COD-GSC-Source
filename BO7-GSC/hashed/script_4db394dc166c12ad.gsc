/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4db394dc166c12ad.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_16d8789bae43669e;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_21f6168ac622f17e;
#using script_2399696a9d953451;
#using script_2cd07641bf71242a;
#using script_5fc1b76d5342bc8c;
#using script_5fe72c07c7c7fc91;
#using script_636bd827a012af12;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_gemini\mp_sat_ob_gemini_audio;

#namespace namespace_4da92177d5600dd;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_5719282163255087", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_GEMINI_TUNNELS_ANTEROOM";
  activity_common::registeractivitytype("OB_GEMINI_TUNNELS_ANTEROOM", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_TUNNELS_ANTEROOM", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_TUNNELS_ANTEROOM", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_TUNNELS_ANTEROOM", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_GEMINI_TUNNELS_ANTEROOM");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_73ccdd4519cc7e0a();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance function_d53ba7bf6ac877b();
  activity_instance_common::endactivity(activity_instance, 1);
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
    activity_instance thread function_5539ac6aabc5cbf9(player);
  }
}

function function_7b253d2a921e4cbd() {}

function function_73ccdd4519cc7e0a() {
  activity_instance = self;
  ob_story_mission_utils::function_6314f03dfe2adbc5();
  activity_instance thread ob_story_mission_utils::function_c74ebb143a777f9a();
  level thread namespace_3e6626bdf8d0fbba::function_85abe3355f8a3cce();
  namespace_3e6626bdf8d0fbba::function_34a3d0cff5de2d7d();
  namespace_3e6626bdf8d0fbba::function_dfcbf5f9b3b2e6a0();
  activity_instance thread namespace_3e6626bdf8d0fbba::function_b04c2801b2760aff("s_tunnels_anteroom_mason_ghost_01", "flag_tunnels_anteroom_complete");
  level utility::flag_set("flag_tunnels_anteroom_located_vo_complete");
  level utility::flag_set("flag_tunnels_anteroom_regroup_complete");
}

function function_5539ac6aabc5cbf9(player) {
  activity_instance = self;
  player sethidenameplate(0);
  activity_instance thread function_7dbbe7e03e4ea826(player);

  if(player.var_d437dcf8578c9305) {
    player namespace_3e6626bdf8d0fbba::function_16357e04a0cbe73d();
  }

  player val::set("solitary_intro", "sprint", 1);

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    player thread namespace_3e6626bdf8d0fbba::function_22bc129d80ed2fc7(2);
    player thread namespace_3e6626bdf8d0fbba::function_96a0e2a80ed29132("flag_tunnels_pit_complete");

    if(!isDefined(level.var_d552cd536f03e258)) {
      level.var_d552cd536f03e258 = [];
    }

    level.var_d552cd536f03e258[level.var_d552cd536f03e258.size] = player;
    player utility::ent_flag_set("flag_ent_tunnels_anteroom_player_entered");
  }
}

function function_d53ba7bf6ac877b() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");

  if(!level callback::exists(#"player_spawned", &function_a88c16df4189d76f)) {
    level callback::add(#"player_spawned", &function_a88c16df4189d76f);
  }

  activity_instance thread namespace_3e6626bdf8d0fbba::function_e9681bbfa6c91f07();
  level utility::flag_set("flag_player_show_minimap");
  utility::flag_wait("scriptables_ready");
  waitframe();

  activity_instance thread namespace_3e6626bdf8d0fbba::function_d6c199899ef5b468("<dev string:x24>", "<dev string:x3f>", "<dev string:x5e>");

  waitframe();
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_tunnels_anteroom_weapon", "flag_tunnels_elevator_complete", 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_tunnels_anteroom_equipment", "flag_tunnels_elevator_complete", 1);
  setomnvar("ui_hide_player_icons", 0);
  level thread namespace_3e6626bdf8d0fbba::function_bad374b9f21345b("e_tunnels_anteroom_gate", "flag_tunnels_anteroom_gate_open", "flag_tunnels_anteroom_one_interact", "flag_tunnels_elevator_descend_start", undefined, 1);
  activity_instance.var_c19e8c5cd9f81eaa = 0;
  activity_instance childthread namespace_e4f4a2557fbf8285::function_c4c5bd03109e3d1a();
  activity_instance childthread function_44961114c49fea3e();
  activity_instance thread function_ba35bd279061ca55();
  activity_instance childthread function_7ddb792f1dffac68();
  activity_instance childthread function_a65f5dfd75f94858();
  activity_instance childthread function_938b82cf97188c70();
  activity_instance thread ob_story_mission_utils::function_e6799e9a19df2365("s_tunnels_anteroom_cache");
  activity_instance thread function_1536743826ebe398();
  activity_instance thread function_1977d0c9d4170142("security_door_anteroom_entrance_hi");
  activity_instance thread function_1977d0c9d4170142("security_door_anteroom_entrance_lo");
  activity_instance thread function_4b55dfbb083a62ac();
  activity_instance thread function_59f72add03c0399();
  activity_instance thread namespace_3e6626bdf8d0fbba::function_a9376b156b863dd4("trig_tunnels_anteroom_vermin_vent", "flag_tunnels_anteroom_complete");
  activity_instance thread function_6fa818030405572b();
  activity_instance thread function_cdadf7400a0407ea();
  activity_instance thread function_e0b82704a9e07a93();
  activity_instance thread function_5c2e022448f068a2();
  utility::flag_wait("flag_tunnels_anteroom_gate_open");
  activity_instance thread namespace_1f3f9eb1e9681da5::function_9dbeaf9ca833864(activity_instance, "player_catchup_tunnels_anteroom", "flag_tunnels_anteroom_catchup_complete");
  level utility::flag_wait("flag_trig_tunnels_anteroom_exit");
  level utility::flag_set("flag_tunnels_anteroom_complete");

  if(level callback::exists(#"player_spawned", &function_a88c16df4189d76f)) {
    level callback::remove(#"player_spawned", &function_a88c16df4189d76f);
  }

  activity_instance thread function_8366d440d871d589();
}

function function_5748e9b91b4c0545() {}

function function_8366d440d871d589() {
  activity_instance = self;
  level utility::flag_wait("flag_tunnels_elevator_interact");
  activity_instance namespace_3e6626bdf8d0fbba::function_97b700689f1e4cbd();
}

function function_5c2e022448f068a2() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level utility::flag_wait_any("flag_tunnels_anteroom_gate_open", "flag_trig_tunnels_anteroom_lo_office", "flag_trig_tunnels_anteroom_hi_office");
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_tunnels_elevator_weapon", "flag_tunnels_elevator_complete", 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_tunnels_elevator_equipment", "flag_tunnels_elevator_complete", 1);
}

function function_e0b82704a9e07a93() {
  a_s_start = utility::getStructArray("s_tunnels_anteroom_creepy_zmb", "targetname");
  level utility::flag_wait("ai_spawn_director_initialized");

  if(a_s_start.size > 0) {
    foreach(index, s_start in a_s_start) {
      thread function_e4796c1c68d35c56(s_start, index);
      waitframe();
    }
  }
}

function function_e4796c1c68d35c56(s_start, index) {
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  groupid = ai_spawn_director::function_e19f6a00c4bb7490("s_tunnels_anteroom_creepy_zmb_" + index, 0, 1, 1, 3);

  if(isDefined(s_start.script_flag_wait)) {
    level utility::flag_wait(s_start.script_flag_wait);
  } else {
    wait randomfloatrange(1, 3);
  }

  ai_type = s_start.script_noteworthy;
  ai_spawn_director::function_35aa3b1d92cd8207("OnSpawned", groupid, &function_c92af633778f7a5c, s_start);
  ai_spawn_director::function_9893a28f1d682a28(groupid, ai_type, s_start.origin, s_start.angles, undefined, undefined, undefined, "team_hundred_ninety");
  level utility::flag_wait("flag_tunnels_elevator_interact");
  ai_spawn_director::function_d15a5427eec4ebe3(groupid);
}

function function_c92af633778f7a5c(groupid, data, agent, ai_data) {
  agent endon(#"death");
  s_start = data;
  var_be17fae8e83d6e7b = utility::getStruct(s_start.target, "targetname");
  var_d4f439d32f520720 = "sprint";

  if(agent.subclass == "zombie_base") {
    agent namespace_b76ff2659823e89d::function_6903092d09bd9aa8();
    var_d4f439d32f520720 = "sprint";
    waitframe();
  }

  agent zombie_utils::function_dfae6a5bd222c586(&namespace_3e6626bdf8d0fbba::function_6fd9eb6c8ad80bbc);
  agent ai::set_ignoreall(1);
  agent ai::set_ignoreme(1);
  agent disableaimassist();
  agent utility::ent_flag_set("zombie_no_heartbeat");

  if(isDefined(s_start.script_flag_wait)) {
    level utility::flag_wait(s_start.script_flag_wait);
  } else {
    wait randomfloatrange(0.5, 1.5);
  }

  agent zombie_utils::function_a8ce00e0448cb6f0(var_d4f439d32f520720, "creepy_zombie_speed", 25);

  if(s_start.script_parameters == "creepy_zombie_react") {
    agent.var_baf0521c71177891 = 0;
    agent thread function_898e2e07223f838a(s_start);
    agent thread function_cbc3b2c69ef9ce18();
  }

  agent thread function_190b8d5585ce8f39(s_start, var_be17fae8e83d6e7b);
}

function function_190b8d5585ce8f39(s_start, var_be17fae8e83d6e7b) {
  level endon(#"game_ended");
  self endon(#"death", #"hash_45b1db2650b15719");
  player_team = namespace_3e6626bdf8d0fbba::function_29dfb8ef412360e0();
  self.var_be17fae8e83d6e7b = var_be17fae8e83d6e7b;
  thread zombie_attractor_manager::function_7eb1aaa8bc7cc15(self.var_be17fae8e83d6e7b, 10, undefined, undefined, undefined, undefined, undefined, player_team);

  while(true) {
    if(distance2dsquared(self.origin, self.var_be17fae8e83d6e7b.origin) < 1024) {
      break;
    }

    wait 0.5;
  }

  thread zombie_attractor_manager::function_dcfb4c31f1d97cd2(self.var_be17fae8e83d6e7b);
  waitframe();
  namespace_3e6626bdf8d0fbba::function_6db88e9571f4e393();
}

function function_898e2e07223f838a(s_start) {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    self waittill(#"damage", amount, attacker);

    if(isPlayer(attacker) || isPlayer(attacker.owner)) {
      break;
    }

    if(isDefined(self) && isDefined(amount)) {
      self.health += amount;
    }

    waitframe();
  }

  if(isDefined(s_start.script_flag_set)) {
    level utility::flag_set(s_start.script_flag_set);
  }

  thread function_e166a561eaeb734a(attacker);
}

function function_cbc3b2c69ef9ce18() {
  level endon(#"game_ended");
  self endon(#"death", #"hash_45b1db2650b15719");

  while(true) {
    a_players = getplayersinradius(self.origin + (0, 0, -24), 128, 64);

    if(a_players.size > 0) {
      break;
    }

    wait 1;
  }

  a_players = sortbydistance(a_players, self.origin);
  thread function_e166a561eaeb734a(a_players[0]);
}

function function_e166a561eaeb734a(player) {
  self endon(#"death");

  if(self.var_baf0521c71177891) {
    return;
  }

  self.var_baf0521c71177891 = 1;
  self notify(#"hash_45b1db2650b15719");
  waitframe();
  self.stealth_enabled = 0;
  utility::ent_flag_clear("stealth_enabled");
  zombie_attractor_manager::function_dcfb4c31f1d97cd2(self.var_be17fae8e83d6e7b);
  ai::set_ignoreall(0);
  ai::set_ignoreme(0);
  self enableaimassist();
  self function_fa32376aaa88a7a2(self.origin, 1024);

  if(isDefined(player)) {
    self getenemyinfo(player);
    zombie_utils::function_943c4490a2b966c8(player);
  }

  namespace_3e6626bdf8d0fbba::ai_nerf();
  level utility::flag_wait("flag_tunnels_anteroom_complete");
  aicount = getaicount();

  if(aicount < 25) {
    level utility::flag_wait("flag_tunnels_elevator_interact");
  }

  namespace_3e6626bdf8d0fbba::ai_delete_when_out_of_sight(512, 1024);
}

function function_59f72add03c0399() {
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  var_704f37bf85217934 = utility::getStructArray("scene_tunnels_anteroom_jump_scare_office_zmb", "targetname");

  foreach(s_scene in var_704f37bf85217934) {
    s_scene scene::add_spawn_function(&function_9d7185e96f33e2d7, "_object_all_");
  }

  activity_instance thread namespace_3e6626bdf8d0fbba::function_b2e3b9ccdce5ec87("scene_tunnels_anteroom_jump_scare_office_zmb", undefined, undefined, undefined, "flag_tunnels_elevator_interact");
  utility::flag_wait("flag_trig_tunnels_anteroom_lo_enter");

  if(utility::cointoss()) {
    var_22d3dbe322bbb0 = 1;
    var_3385367f8850960c = 0;
  } else {
    var_22d3dbe322bbb0 = 0;
    var_3385367f8850960c = 1;
  }

  var_704f37bf85217934 = utility::getStructArray("scene_tunnels_anteroom_lo_zmb_01", "targetname");

  foreach(s_scene in var_704f37bf85217934) {
    s_scene scene::add_spawn_function(&function_aebfda9f83a3c121, "_object_all_");
  }

  var_ab4c49769a763880 = function_9265c7218403c3cb("scene_tunnels_anteroom_lo_zmb_01", var_22d3dbe322bbb0);
  activity_instance thread namespace_3e6626bdf8d0fbba::function_b2e3b9ccdce5ec87("scene_tunnels_anteroom_lo_zmb_01", "flag_tunnels_anteroom_lo_zmb_01_attack", "flag_tunnels_anteroom_lo_zmb_01_attack", undefined, "flag_tunnels_elevator_interact", var_ab4c49769a763880);
  activity_instance thread function_401ce619772086d2("scene_tunnels_anteroom_lo_spawn_zmb_01", "flag_tunnels_anteroom_lo_zmb_01_attack", var_22d3dbe322bbb0);
  wait 1;
  var_704f37bf85217934 = utility::getStructArray("scene_tunnels_anteroom_lo_zmb_02", "targetname");

  foreach(s_scene in var_704f37bf85217934) {
    s_scene scene::add_spawn_function(&function_aebfda9f83a3c121, "_object_all_");
  }

  var_ab4c49769a763880 = function_9265c7218403c3cb("scene_tunnels_anteroom_lo_zmb_02", var_3385367f8850960c);
  activity_instance thread namespace_3e6626bdf8d0fbba::function_b2e3b9ccdce5ec87("scene_tunnels_anteroom_lo_zmb_02", "flag_tunnels_anteroom_lo_zmb_02_attack", "flag_tunnels_anteroom_lo_zmb_02_attack", undefined, "flag_tunnels_elevator_interact", var_ab4c49769a763880);
  activity_instance thread function_401ce619772086d2("scene_tunnels_anteroom_lo_spawn_zmb_02", "flag_tunnels_anteroom_lo_zmb_02_attack", var_3385367f8850960c);
  wait 1;
  var_704f37bf85217934 = utility::getStructArray("scene_tunnels_anteroom_lo_zmb_03", "targetname");

  foreach(s_scene in var_704f37bf85217934) {
    s_scene scene::add_spawn_function(&function_aebfda9f83a3c121, "_object_all_");
  }

  var_ab4c49769a763880 = function_9265c7218403c3cb("scene_tunnels_anteroom_lo_zmb_03");
  activity_instance thread namespace_3e6626bdf8d0fbba::function_b2e3b9ccdce5ec87("scene_tunnels_anteroom_lo_zmb_03", "flag_tunnels_anteroom_lo_zmb_03_attack", "flag_tunnels_anteroom_lo_zmb_03_attack", undefined, "flag_tunnels_anteroom_complete", var_ab4c49769a763880);
  activity_instance thread function_401ce619772086d2("scene_tunnels_anteroom_lo_spawn_zmb_03", "flag_tunnels_anteroom_lo_zmb_03_attack");
  level utility::flag_wait_any("flag_tunnels_anteroom_office_zmb_attack", "flag_trig_tunnels_anteroom_lo_office");
  var_60fca3e29a8c6085 = namespace_3e6626bdf8d0fbba::function_51e3aaef58423855("enc_vol_tunnels_anteroom_office", &function_bc62d99b9d56e51c, undefined, "flag_tunnels_elevator_interact");
}

function function_401ce619772086d2(var_3ed5f67955afa7f9, var_357d75b2e0c2a07b, var_ae2c290c6f85db31 = 0) {
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  var_704f37bf85217934 = utility::getStructArray(var_3ed5f67955afa7f9, "targetname");
  var_704f37bf85217934 = arraysort(var_704f37bf85217934, undefined, &function_2baf2e479bb3e234);
  var_ab4c49769a763880 = function_9265c7218403c3cb(var_3ed5f67955afa7f9, var_ae2c290c6f85db31);

  for(i = 0; i < var_ab4c49769a763880; i++) {
    var_704f37bf85217934[i] thread namespace_9ab9a6b7a34223f8::function_2d1981fd96ef25b5(var_357d75b2e0c2a07b);
    activity_instance thread function_ea45535dc1402bf1(var_704f37bf85217934[i], var_357d75b2e0c2a07b);
  }
}

function function_2baf2e479bb3e234(a, b) {
  if(a.script_scenescriptbundle == "sat_cin_ob_gemini_zombie_spawn_ceiling_crawler_double" || a.script_scenescriptbundle == "sat_cin_ob_gemini_zombie_spawn_ceiling_crawler_single") {
    return true;
  }

  if(b.script_scenescriptbundle == "sat_cin_ob_gemini_zombie_spawn_ceiling_crawler_double" || b.script_scenescriptbundle == "sat_cin_ob_gemini_zombie_spawn_ceiling_crawler_single") {
    return false;
  }

  return false;
}

function function_ea45535dc1402bf1(s_scene, var_357d75b2e0c2a07b) {
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(level utility::flag("flag_tunnels_anteroom_complete")) {
    return;
  }

  level endon(#"flag_tunnels_anteroom_complete");
  s_scene namespace_3e6626bdf8d0fbba::function_7240d161be9ac7b4(activity_instance, "flag_tunnels_elevator_interact");
  s_scene scene::add_spawn_function(&function_aebfda9f83a3c121, "_object_all_");
  s_scene scene::add_spawn_function(&namespace_3e6626bdf8d0fbba::function_df0ac467eebfe550, "_object_all_");
  s_scene thread scene::init();
  s_scene thread namespace_3e6626bdf8d0fbba::function_d4c8d9645e7b9d92("flag_tunnels_elevator_interact");
  level utility::flag_wait(var_357d75b2e0c2a07b);

  if(isDefined(s_scene.script_noteworthy)) {
    if(s_scene.script_noteworthy == "vfx_spawn_crawlout") {
      s_scene thread function_f1520b2984f4709();
    } else {
      utility::exploder(s_scene.script_noteworthy);
    }
  }

  s_scene scene::play(undefined, "enter");
  s_scene notify(#"hash_90d36a4d2887df06");
  s_scene notify(#"hash_56b980352b4ca4b9");
}

function function_f1520b2984f4709() {
  var_4e150d63f7211cdc = utility::getStruct(self.script_linkto, "script_linkname");

  if(!isDefined(var_4e150d63f7211cdc)) {
    return;
  }

  if(!isDefined(var_4e150d63f7211cdc.angles)) {
    var_4e150d63f7211cdc.angles = (0, 0, 0);
  }

  var_6b9b924693dc6215 = utility::spawn_model("tag_origin", var_4e150d63f7211cdc.origin, var_4e150d63f7211cdc.angles);
  playFXOnTag(utility::getfx("vfx_spawn_crawlout"), var_6b9b924693dc6215, "tag_origin");
  var_6b9b924693dc6215 moveTo(self.origin, 3, 0.5, 0.5);
  msg = utility::waittill_notify_or_timeout_return("scene_zombie_death", 3);

  if(msg == "scene_zombie_death") {
    wait 1;
  }

  stopFXOnTag(utility::getfx("vfx_spawn_crawlout"), var_6b9b924693dc6215, "tag_origin");
  waitframe();
  var_6b9b924693dc6215 delete();
}

function function_9265c7218403c3cb(struct_targetname, var_ae2c290c6f85db31 = 0) {
  var_ab4c49769a763880 = 1;
  var_5fa90f1a51250bbf = utility::getStructArray(struct_targetname, "targetname");
  a_players = ob_story_mission_utils::function_5d03384bb6625b2e();

  if(var_ae2c290c6f85db31) {
    if(!level.is_squad_size_small || a_players.size > 2) {
      var_ab4c49769a763880 = maxint(1, var_5fa90f1a51250bbf.size - 1);
    } else {
      var_ab4c49769a763880 = maxint(1, var_5fa90f1a51250bbf.size - 2);
    }
  } else if(!level.is_squad_size_small || a_players.size > 2) {
    var_ab4c49769a763880 = maxint(1, var_5fa90f1a51250bbf.size);
  } else {
    var_ab4c49769a763880 = maxint(1, var_5fa90f1a51250bbf.size - 1);
  }

  return var_ab4c49769a763880;
}

function function_1536743826ebe398() {
  level endon(#"game_ended", #"flag_tunnels_anteroom_catchup_complete");
  trig = getEnt("trig_tunnels_anteroom_player_inside", #targetname);
  n_count = 0;

  while(true) {
    a_players = ob_story_mission_utils::function_5d03384bb6625b2e();
    var_1852ba9fa0ffcf45 = namespace_3e6626bdf8d0fbba::function_c00e724156609769(trig);

    if(a_players.size == var_1852ba9fa0ffcf45.size) {
      n_count++;

      if(n_count == 3) {
        break;
      }
    } else {
      n_count = 0;
    }

    wait 1;
  }

  utility::flag_set("flag_tunnels_anteroom_all_players_inside");
}

function function_1977d0c9d4170142(door_targetname) {
  level endon(#"game_ended");
  a_doors = namespace_3e6626bdf8d0fbba::function_d5f3a036e837913(door_targetname);

  if(a_doors.size == 0) {
    return;
  }

  msg = level utility::flag_wait_any_return("flag_tunnels_anteroom_catchup_complete", "flag_tunnels_anteroom_all_players_inside");

  if(msg == "flag_tunnels_anteroom_catchup_complete") {
    iprintlnbold("<dev string:x7d>" + door_targetname);
  } else {
    iprintlnbold("<dev string:x9f>" + door_targetname);
  }

  for(i = 0; i < a_doors.size; i++) {
    door = a_doors[i];

    if(i == 0) {
      door thread namespace_3e6626bdf8d0fbba::function_9dbbbdb290e452b8(1);
      continue;
    }

    door namespace_3e6626bdf8d0fbba::function_9dbbbdb290e452b8(1);
    door thread function_e8ccacbf9bb56733();
  }

  wait 1;
  level utility::flag_set("flag_tunnels_anteroom_doors_locked");
}

function private function_e8ccacbf9bb56733() {
  players = getplayersinradius(self.origin, 800);

  if(players.size > 0) {
    foreach(player in players) {
      player thread namespace_3e6626bdf8d0fbba::function_9623f1811bc192b4();
    }

    return;
  }

  earthquake(0.2, 0.2, self.origin, 800);
  playrumbleonposition("damage_light", self.origin);
}

function function_4b55dfbb083a62ac() {
  level utility::flag_wait("flag_tunnels_anteroom_doors_locked");
  level.var_d53163b0ef2a4488 = 1;
  wait 1;
  vol = getnoentvolumearray("vol_tunnels_anteroom_ai_check", #targetname)[0];

  if(isDefined(vol)) {
    var_14deab525290aaf4 = getaiarray("team_two_hundred", "team_hundred_ninety");

    if(var_14deab525290aaf4.size > 0) {
      count = 0;

      foreach(agent in var_14deab525290aaf4) {
        if(!agent istouching(vol)) {
          agent namespace_3e6626bdf8d0fbba::function_6db88e9571f4e393();
          count++;
          waitframe();
        }
      }

      iprintlnbold("<dev string:xc8>" + count);
    }
  }
}

function function_6fa818030405572b() {
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  player = namespace_3e6626bdf8d0fbba::function_4408fb951c105cb4("trig_tunnels_anteroom_hi_01");
  var_957ebf7549420f38 = activity_instance namespace_3e6626bdf8d0fbba::function_51e3aaef58423855("enc_vol_tunnels_anteroom_hi_01", &function_145d1b69dfa74e4f, player, "flag_tunnels_elevator_interact", 2, 0, &function_230df56bf38dd8f);
}

function function_cdadf7400a0407ea() {
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  player = namespace_3e6626bdf8d0fbba::function_4408fb951c105cb4("trig_tunnels_anteroom_hi_02");
  var_957ec275494215d1 = activity_instance namespace_3e6626bdf8d0fbba::function_51e3aaef58423855("enc_vol_tunnels_anteroom_hi_02", &function_145d1b69dfa74e4f, player, "flag_tunnels_elevator_interact", 2, 0, &function_230df56bf38dd8f);
}

function function_230df56bf38dd8f(request_id, user_data, var_62a6b384c0358219) {
  a_players = ob_story_mission_utils::function_5d03384bb6625b2e();

  if(a_players.size > 2 || !level.is_squad_size_small) {
    return true;
  }

  return false;
}

function function_9d7185e96f33e2d7() {
  self endon(#"death");

  if(!isalive(self) || !isai(self)) {
    return;
  }

  namespace_3e6626bdf8d0fbba::function_54a189c04c75a149(1);
  zombie_utils::function_dfae6a5bd222c586(&namespace_3e6626bdf8d0fbba::function_6fd9eb6c8ad80bbc);
  waitframe();
  self.stealth_enabled = 0;
  utility::ent_flag_clear("stealth_enabled");
  level utility::flag_wait("flag_tunnels_anteroom_complete");
  namespace_3e6626bdf8d0fbba::ai_nerf();
  aicount = getaicount();

  if(aicount < 25) {
    level utility::flag_wait("flag_tunnels_elevator_interact");
  }

  thread namespace_3e6626bdf8d0fbba::ai_delete_when_out_of_sight(512, 1024);
}

function function_aebfda9f83a3c121() {
  self endon(#"death");

  if(!isalive(self) || !isai(self)) {
    return;
  }

  namespace_3e6626bdf8d0fbba::function_54a189c04c75a149(1);
  zombie_utils::function_dfae6a5bd222c586(&namespace_3e6626bdf8d0fbba::function_6fd9eb6c8ad80bbc);
  waitframe();
  self.stealth_enabled = 0;
  utility::ent_flag_clear("stealth_enabled");
  level utility::flag_wait("flag_tunnels_anteroom_complete");
  namespace_3e6626bdf8d0fbba::ai_nerf();
  aicount = getaicount();

  if(aicount < 25) {
    level utility::flag_wait("flag_tunnels_elevator_interact");
  }

  thread namespace_3e6626bdf8d0fbba::ai_delete_when_out_of_sight(512, 1024);
}

function function_bc62d99b9d56e51c(request_id, data, agent, ai_data) {
  agent endon(#"death");

  if(utility::cointoss()) {
    agent zombie_utils::function_a8ce00e0448cb6f0("sprint", "anteroom_vermin", 25);
  } else {
    agent zombie_utils::function_a8ce00e0448cb6f0("run", "anteroom_vermin", 25);
  }

  agent namespace_3e6626bdf8d0fbba::function_54a189c04c75a149(1);
  agent zombie_utils::function_dfae6a5bd222c586(&namespace_3e6626bdf8d0fbba::function_6fd9eb6c8ad80bbc);
  waitframe();
  agent.stealth_enabled = 0;
  agent utility::ent_flag_clear("stealth_enabled");

  if(isPlayer(data)) {
    player_target = data;
    agent getenemyinfo(player_target);
    agent zombie_utils::function_943c4490a2b966c8(player_target);
  }

  level utility::flag_wait("flag_tunnels_anteroom_complete");
  namespace_3e6626bdf8d0fbba::ai_nerf();
  aicount = getaicount();

  if(aicount < 25) {
    level utility::flag_wait("flag_tunnels_elevator_interact");
  }

  agent thread namespace_3e6626bdf8d0fbba::ai_delete_when_out_of_sight(512, 1024);
}

function function_145d1b69dfa74e4f(request_id, data, agent, ai_data) {
  agent endon(#"death");
  agent namespace_1a55dd543f5bbf43::function_85b354b1fada24eb();
  agent function_786bb6aa1b76c7ee("wallCrawlRangedAttackRange", 1);
  agent.var_720018aa0a425283 = 0;
  agent zombie_utils::function_dfae6a5bd222c586(&namespace_3e6626bdf8d0fbba::function_6fd9eb6c8ad80bbc);

  if(utility::cointoss()) {
    agent zombie_utils::function_a8ce00e0448cb6f0("sprint", "anteroom_vermin", 25);
  } else {
    agent zombie_utils::function_a8ce00e0448cb6f0("run", "anteroom_vermin", 25);
  }

  agent namespace_3e6626bdf8d0fbba::function_54a189c04c75a149(1);
  agent zombie_utils::function_dfae6a5bd222c586(&namespace_3e6626bdf8d0fbba::function_6fd9eb6c8ad80bbc);
  waitframe();
  agent.stealth_enabled = 0;
  agent utility::ent_flag_clear("stealth_enabled");

  if(isPlayer(data)) {
    player_target = data;
    agent getenemyinfo(player_target);
    agent zombie_utils::function_943c4490a2b966c8(player_target);
  }

  level utility::flag_wait("flag_tunnels_anteroom_complete");
  namespace_3e6626bdf8d0fbba::ai_nerf();
  aicount = getaicount();

  if(aicount < 25) {
    level utility::flag_wait("flag_tunnels_elevator_interact");
  }

  agent thread namespace_3e6626bdf8d0fbba::ai_delete_when_out_of_sight(512, 1024);
}

function function_7ddb792f1dffac68() {
  activity_instance = self;
  var_d940695c107da433 = getentitylessscriptablearray("e_tunnels_anteroom_walkway_gate_interact", #targetname)[0];

  if(!var_d940695c107da433) {
    return;
  }

  while(var_d940695c107da433 getscriptablepartstate("base") != "console_on") {
    waitframe();
  }

  activity_instance.var_c19e8c5cd9f81eaa++;
  activity_instance namespace_261e6593c1f614bf::function_759924b87215156b(activity_instance.var_c19e8c5cd9f81eaa, 2, level.var_d552cd536f03e258);
  level utility::flag_set("flag_tunnels_anteroom_walkway_interact_used");
}

function function_a65f5dfd75f94858() {
  activity_instance = self;
  var_180986201da622e5 = getentitylessscriptablearray("e_tunnels_anteroom_office_gate_interact", #targetname)[0];

  if(!var_180986201da622e5) {
    return;
  }

  while(var_180986201da622e5 getscriptablepartstate("base") != "console_on") {
    waitframe();
  }

  activity_instance.var_c19e8c5cd9f81eaa++;
  activity_instance namespace_261e6593c1f614bf::function_759924b87215156b(activity_instance.var_c19e8c5cd9f81eaa, 2, level.var_d552cd536f03e258);
  level utility::flag_set("flag_tunnels_anteroom_office_interact_used");
}

function function_938b82cf97188c70() {
  level utility::flag_wait_all("flag_tunnels_anteroom_walkway_interact_used", "flag_tunnels_anteroom_office_interact_used");
  level utility::flag_set("flag_tunnels_anteroom_all_interacts");
}

function function_f5427601b43a8b8b() {}

function function_44961114c49fea3e() {
  activity_instance = self;
  activity_instance childthread function_e6b4c07e0a742f5e();
  activity_instance childthread function_a058e630abe47e4e();
  activity_instance childthread function_4c61e6080c71e93();
  var_4f69cde2fe3b156e = utility::getStruct("s_obj_tunnels_anteroom_area", "targetname");
  activity_instance.var_8acf37bb8e644fd0 = ob_story_mission_utils::function_ab06e28322870f4(var_4f69cde2fe3b156e.origin, var_4f69cde2fe3b156e.radius);
  level utility::flag_wait_all("flag_tunnels_anteroom_walkway_interact_found", "flag_tunnels_anteroom_office_interact_found");
  ob_story_mission_utils::function_352aa3aab98a0618(activity_instance.var_8acf37bb8e644fd0);
}

function function_7dbbe7e03e4ea826(player) {
  player endon(#"disconnect");
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance namespace_b451b5202140ccde::function_dac15947c2d451e9([player]);
  waitframe();
  activity_instance namespace_b451b5202140ccde::function_d3aa02fc5d62637d("OB_GEMINI_TUNNELS_SOLITARY", [player]);
  player utility::ent_flag_wait("flag_ent_tunnels_anteroom_player_entered");
  waitframe();
  activity_instance namespace_b451b5202140ccde::function_dac15947c2d451e9([player]);
  waitframe();
  activity_instance namespace_b451b5202140ccde::function_d3aa02fc5d62637d("OB_GEMINI_TUNNELS_ANTEROOM", [player]);
  namespace_261e6593c1f614bf::function_759924b87215156b(activity_instance.var_c19e8c5cd9f81eaa, 2, [player]);
  player val::reset_all("player_stealth");
  level utility::flag_wait("flag_tunnels_anteroom_gate_open");
  activity_instance.obj_id = namespace_3e6626bdf8d0fbba::function_70fecc661764c00a("s_obj_tunnels_anteroom_exit", player, undefined, "targetname", undefined, "active");
}

function function_e6b4c07e0a742f5e() {
  activity_instance = self;
  var_d940695c107da433 = getentitylessscriptablearray("e_tunnels_anteroom_walkway_gate_interact", #targetname)[0];

  if(!var_d940695c107da433 || utility::flag("flag_tunnels_anteroom_walkway_interact_used")) {
    return;
  }

  level utility::flag_wait("flag_trig_tunnels_anteroom_hi_office");
  level utility::flag_set("flag_tunnels_anteroom_walkway_interact_found");

  if(!activity_instance.var_f599020a86049670) {
    activity_instance.var_f599020a86049670 = ob_story_mission_utils::function_b9cb179f9577f32a(var_d940695c107da433.origin, 68, level.var_d552cd536f03e258, "sat_ob_objectivemarker_storymissionmain", 0, 0, 0);
    level utility::flag_wait("flag_tunnels_anteroom_walkway_interact_used");
    activity_instance ob_story_mission_utils::function_356faab252b1720a(activity_instance.var_f599020a86049670);
  }
}

function function_a058e630abe47e4e() {
  activity_instance = self;
  var_180986201da622e5 = getentitylessscriptablearray("e_tunnels_anteroom_office_gate_interact", #targetname)[0];

  if(!var_180986201da622e5 || utility::flag("flag_tunnels_anteroom_office_interact_used")) {
    return;
  }

  level utility::flag_wait("flag_trig_tunnels_anteroom_lo_office");
  level utility::flag_set("flag_tunnels_anteroom_office_interact_found");

  if(!activity_instance.var_668cdd54a3954c50) {
    activity_instance.var_668cdd54a3954c50 = ob_story_mission_utils::function_b9cb179f9577f32a(var_180986201da622e5.origin, 68, level.var_d552cd536f03e258, "sat_ob_objectivemarker_storymissionmain", 0, 0, 0);
    level utility::flag_wait("flag_tunnels_anteroom_office_interact_used");
    activity_instance ob_story_mission_utils::function_356faab252b1720a(activity_instance.var_668cdd54a3954c50);
  }
}

function function_4c61e6080c71e93() {
  level endon(#"flag_tunnels_anteroom_gate_open");
  activity_instance = self;
  var_d940695c107da433 = getentitylessscriptablearray("e_tunnels_anteroom_walkway_gate_interact", #targetname)[0];
  var_180986201da622e5 = getentitylessscriptablearray("e_tunnels_anteroom_office_gate_interact", #targetname)[0];

  if(!var_d940695c107da433 || !var_180986201da622e5) {
    return;
  }

  while(!utility::flag("flag_tunnels_anteroom_all_interacts")) {
    activity_instance waittill(#"hash_c756f639ab2471b0");

    if(!utility::flag("flag_tunnels_anteroom_walkway_interact_used")) {
      if(!activity_instance.var_f599020a86049670) {
        level utility::flag_set("flag_tunnels_anteroom_walkway_interact_found");
        activity_instance.var_f599020a86049670 = ob_story_mission_utils::function_b9cb179f9577f32a(var_d940695c107da433.origin, 68, level.var_d552cd536f03e258, "sat_ob_objectivemarker_storymissionmain", 0, 0, 0);
        level utility::flag_wait("flag_tunnels_anteroom_walkway_interact_used");
        ob_story_mission_utils::function_356faab252b1720a(activity_instance.var_f599020a86049670);
      } else {
        activity_instance utility::waittill_notify_or_timeout("notify_tunnels_anteroom_find_switch_nag_finished", 5);

        if(activity_instance.var_f599020a86049670) {
          ob_story_mission_utils::function_a20b40a12195dad1(activity_instance.var_f599020a86049670, level.var_d552cd536f03e258);
        }
      }

      continue;
    }

    if(!utility::flag("flag_tunnels_anteroom_office_interact_used")) {
      if(!activity_instance.var_668cdd54a3954c50) {
        level utility::flag_set("flag_tunnels_anteroom_office_interact_found");
        activity_instance.var_668cdd54a3954c50 = ob_story_mission_utils::function_b9cb179f9577f32a(var_180986201da622e5.origin, 68, level.var_d552cd536f03e258, "sat_ob_objectivemarker_storymissionmain", 0, 0, 0);
        level utility::flag_wait("flag_tunnels_anteroom_office_interact_used");
        ob_story_mission_utils::function_356faab252b1720a(activity_instance.var_668cdd54a3954c50);
        continue;
      }

      activity_instance utility::waittill_notify_or_timeout("notify_tunnels_anteroom_find_switch_nag_finished", 5);

      if(activity_instance.var_668cdd54a3954c50) {
        ob_story_mission_utils::function_a20b40a12195dad1(activity_instance.var_668cdd54a3954c50, level.var_d552cd536f03e258);
      }
    }
  }
}

function function_ba35bd279061ca55() {
  level endon(#"game_ended");
  level endon(#"flag_tunnels_elevator_complete");
  activity_instance = self;
  level utility::flag_wait("flag_tunnels_anteroom_catchup_complete");

  foreach(player in level.players) {
    if(player utility::ent_flag("player_catchup_tunnels_anteroom_player_teleported")) {
      player utility::ent_flag_set("flag_ent_tunnels_anteroom_player_entered");
    }
  }
}

function function_80fe99d49a6a9d87() {}

function function_a88c16df4189d76f(params) {
  player = self;
  player utility::ent_flag_set("flag_ent_tunnels_prison_player_died");
  player utility::ent_flag_set("flag_ent_tunnels_anteroom_player_entered");
}