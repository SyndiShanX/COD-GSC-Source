/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_31ecd16917c98923.gsc
**********************************************/

#using script_148f412c569f3293;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_21f6168ac622f17e;
#using script_2ac9beb1e2a3768f;
#using script_34b50456e3922412;
#using scripts\common\ai\aitypes\shared\zombie\zombie_emergence_spawning.gsc;
#using script_5560f3066718e34c;
#using script_636bd827a012af12;
#using script_6549c4611bbb9960;
#using script_66878054d141dbc0;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_7ad899c689ee68a8;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\chyron;
#using scripts\common\hud_util;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\mp_agent;

#namespace namespace_f6592ea7cc080fa2;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_d65c6f5a18adf969", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_GEMINI_NM_1";
  activity_common::registeractivitytype("OB_GEMINI_NM_1", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_NM_1", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_NM_1", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_NM_1", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_GEMINI_NM_1");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_d9aa246a2cd18b18();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  level.request_ids = [];

  if(!ob::nightmare()) {
    activity_instance waittill(#"_never_");
  }

  activity_instance thread function_74558de0340b871();
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function player_joined_activity(var_8fb6571535ac1544) {
  activity_instance = self;
  player_list = var_8fb6571535ac1544.playerlist;

  foreach(player in player_list) {
    activity_instance thread player_setup(player);
  }
}

function function_7b253d2a921e4cbd() {}

function player_setup(player) {
  if(isDefined(level.var_8f38d497238d38c0)) {
    player thread ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_nm_amalgam", level.var_8f38d497238d38c0);
  }
}

function function_d9aa246a2cd18b18() {}

function function_74558de0340b871() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  chyron::function_d41002779543c80e(undefined, 0.01, 0.01);
  level.var_bd2748e149a8024b = self;
  level.var_d94a8b418a9c1345 = self;
  level.var_a84a0b127c7aae01 = "OB_GEMINI_NM_1";
  thread function_c28b6b6df5f89d10();

  if(isDefined(level.stealth.threatsightwidget)) {
    level.stealth.threatsightwidget = undefined;
  }

  thread namespace_f2edc2f859db17b9::function_fa12be8cccf8e03();
  level.var_171cf08a88a2d70 = namespace_51f35399a137ca44::function_b5fce9a7cab4ccfa("e_tunnels_elevator_moving", "flag_delete_elevator");
  level.var_171cf08a88a2d70 thread namespace_51f35399a137ca44::function_319a23379572a316("enter", 1);
  level.var_171cf08a88a2d70 thread namespace_51f35399a137ca44::function_319a23379572a316("exit", 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("struct_nm_medkit_prison", "flag_nm_prison_complete", 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("struct_nm_medkit_cafe", "flag_nm_prison_complete", 1);
  level._effect["enemy_vfx"] = loadfxasset("vfx_sat_wc_ai_cradle_spawn_burst_med_01");
  level._effect["wall_vfx"] = loadfxasset("vfx_sat_levels_mp_odysseus_cradle_base_lrg");
  level._effect["glass_vfx"] = loadfxasset("vfx_sat_coop_shattered_shield");
  level._effect["glass2_vfx"] = loadfxasset("vfx_sat_core_strk_warmachine_grenade_explosion_glass");
  level._effect["orange_flare"] = loadfxasset("vfx_sat_levels_mp_sat_avalon_smoke_flare_orange");
  level thread ob_story_mission_utils::function_e6799e9a19df2365("nm_wave_1_crate", %"itemspawnlist:ob_sat_items_lethals", 2);
  thread function_d283aee3d1244e6c("tunnels_mine_barrier");
  struct = utility::getStruct("struct_gemini_nm_prison", "targetname");
  namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(struct.origin, "super_shadow_break", "super_bubble_shield", #"default");
  level thread function_d8a7357af78c2aca("sat_spawner_zombie_vermin_ob", "cage_ai_struct_1", undefined, 1, "leg_1_done", 1);
  walls = getEntArray("nm_maze_blockers", "targetname");

  foreach(item in walls) {
    if(isDefined(item)) {
      item movez(320, 0.1);
    }
  }

  namespace_f2edc2f859db17b9::function_1f2648b3b22d9816(undefined, "nm_overlord_glich_start");
  var_12dad7deb9f58051 = namespace_3e6626bdf8d0fbba::function_3cec8e6066ff5519("e_tunnels_mine_gate_03");
  var_12dad7deb9f58051 namespace_3e6626bdf8d0fbba::function_be4df5d84a6fb723();
  function_924fae677005ef6c();
  thread function_4f5f61acea9b03b9();
  function_37eb60dc3edfaeca();
  function_4d307d6678b3ec6d();
  level notify(#"hash_88a5c9221727633d");
  thread function_7c0ef25d97874c9f();
  function_a25acb62ddab20e2("nm_minion_zombie", 1);
  level utility::flag_wait("amalgam_spawned");
  function_2aedd95d3c7720a4("struct_gemini_nm_prison_boss", "sat_spawner_zombie_ghoul_ob_nm", "encounter_gemini_nm_prison_boss", %"hash_21b2af1c009d4221");
  function_a25acb62ddab20e2("nm_minion_zombie", 0);
  level.var_754190cf3f5b958a = 0;
  namespace_f2edc2f859db17b9::nightmare_teleport("OB_GEMINI_NM_2");
  level thread namespace_f2edc2f859db17b9::function_5dd43e7cb0682d57("struct_gemini_nm_prison_boss", "OB_GEMINI_NM_2");
  nm_cafeteria_blockers = getEntArray("nm_cafeteria_blockers", "targetname");

  foreach(blocker in nm_cafeteria_blockers) {
    if(isDefined(blocker)) {
      blocker delete();
    }
  }

  level utility::flag_set("flag_nm_prison_complete");
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_c28b6b6df5f89d10() {
  level endon(#"game_ended");
  level utility::flag_wait("scriptables_ready");
  var_4455f5ada5fb0105 = getentitylessscriptablearray("e_tunnels_mine_gate_03_interact_a", "targetname");
  var_4455f2ada5fafa6c = getentitylessscriptablearray("e_tunnels_mine_gate_03_interact_b", "targetname");
  var_4455f3ada5fafc9f = getentitylessscriptablearray("e_tunnels_prison_cellblock_armory_gate_interact", "targetname");
  var_e4193c75a00541a4 = namespace_3e6626bdf8d0fbba::get_scriptable("tunnels_prison_shower_valve_cellblock");
  var_227b6976122d0b6f = namespace_3e6626bdf8d0fbba::function_eaeca15280e0ec7e("security_door_cellblock_trans_02");
  var_7485e1ac1b4a4886 = namespace_3e6626bdf8d0fbba::function_eaeca15280e0ec7e("security_door_stairwell_office");

  foreach(item in var_4455f5ada5fb0105) {
    item utility::function_7c10ea82c1e305b8("base", "console_waiting");
  }

  foreach(item in var_4455f2ada5fafa6c) {
    item utility::function_7c10ea82c1e305b8("base", "console_waiting");
  }

  foreach(item in var_4455f3ada5fafc9f) {
    item utility::function_7c10ea82c1e305b8("base", "console_waiting");
  }

  foreach(item in var_227b6976122d0b6f) {
    item scriptabledoorfreeze();
  }

  foreach(item in var_7485e1ac1b4a4886) {
    item scriptabledoorfreeze();
  }

  var_e4193c75a00541a4 utility::function_7c10ea82c1e305b8("base", "off");
}

function function_7c0ef25d97874c9f() {
  var_5ed81ae75f52e9cf = utility::getStructArray("cradle_rafter_structs", "targetname");

  foreach(struct in var_5ed81ae75f52e9cf) {
    struct.tag = utility::function_1808878d1c511ce8(struct.origin, struct.angles);
    playFXOnTag(level._effect["wall_vfx"], struct.tag, "tag_origin");
  }

  nm_cafe_flare = utility::getStructArray("nm_cafe_flare", "targetname");

  foreach(flare in nm_cafe_flare) {
    flare thread function_cb195eb8993c7ecc();
  }

  level.var_754190cf3f5b958a = 1;
  thread function_1b120d0c25894104();
  level utility::flag_wait("nightmare_encouter_done");
  level.var_754190cf3f5b958a = 0;

  foreach(struct in var_5ed81ae75f52e9cf) {
    if(isDefined(struct.tag)) {
      stopFXOnTag(level._effect["wall_vfx"], struct.tag, "tag_origin");
      struct.tag delete();
    }
  }
}

function function_1b120d0c25894104() {
  level endon(#"game_ended");

  while(level.var_754190cf3f5b958a) {
    foreach(player in level.players) {
      if(!isDefined(player) || !isDefined(player.origin)) {
        continue;
      }

      if(player.origin[2] > -53.5) {
        player dodamage(5, player.origin, player);
        level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("light", 0.5, undefined, player, undefined, undefined, 1);
      }
    }

    wait 0.5;
  }
}

function function_2c1954c60686e93() {
  level utility::flag_set("flag_killcount_event");
  var_4c55f873ab6bb314 = [];

  switch (level.players.size) {
    case 1:
      level.var_3e32ff3121dd8dbf = 1;
      struct_gemini_nm_prison_ghoul_01 = utility::getStruct("struct_gemini_nm_prison_ghoul_01", "script_noteworthy");
      var_4c55f873ab6bb314[0] = struct_gemini_nm_prison_ghoul_01;
      scaler = 1;
      break;
    case 2:
      level.var_3e32ff3121dd8dbf = 1;
      struct_gemini_nm_prison_ghoul_01 = utility::getStruct("struct_gemini_nm_prison_ghoul_01", "script_noteworthy");
      var_5da787af4417c8d2 = spawnStruct();
      var_5da787af4417c8d2.origin = (9914, 6208, -911);
      var_4c55f873ab6bb314[0] = struct_gemini_nm_prison_ghoul_01;
      scaler = 1.5;
      break;
    case 3:
      level.var_3e32ff3121dd8dbf = 1;
      struct_gemini_nm_prison_ghoul_01 = utility::getStruct("struct_gemini_nm_prison_ghoul_01", "script_noteworthy");
      var_5da787af4417c8d2 = spawnStruct();
      var_5da787af4417c8d2.origin = (9914, 6208, -911);
      var_5da788af4417cb05 = spawnStruct();
      var_5da788af4417cb05.origin = (8876, 6204, -1120);
      var_4c55f873ab6bb314[0] = struct_gemini_nm_prison_ghoul_01;
      scaler = 1.8;
      break;
    case 4:
      level.var_3e32ff3121dd8dbf = 1;
      struct_gemini_nm_prison_ghoul_01 = utility::getStruct("struct_gemini_nm_prison_ghoul_01", "script_noteworthy");
      var_5da787af4417c8d2 = spawnStruct();
      var_5da787af4417c8d2.origin = (9914, 6208, -911);
      var_5da788af4417cb05 = spawnStruct();
      var_5da788af4417cb05.origin = (8876, 6204, -1120);
      var_5da781af4417bba0 = spawnStruct();
      var_5da781af4417bba0.origin = (9160, 5886, -992);
      var_4c55f873ab6bb314[0] = struct_gemini_nm_prison_ghoul_01;
      scaler = 2.5;
      break;
    default:
      level.var_3e32ff3121dd8dbf = 1;
      struct_gemini_nm_prison_ghoul_01 = utility::getStruct("struct_gemini_nm_prison_ghoul_01", "script_noteworthy");
      var_4c55f873ab6bb314[0] = struct_gemini_nm_prison_ghoul_01;
      break;
  }

  level.var_bf854f45c48b4f6f = 0;
  wait 1.5;
  thread function_c2f2adba9fe8650b();
  namespace_f2edc2f859db17b9::function_d0432fb12eb868b("nm_wave_threat_start");

  foreach(var_4631821013bc33b9 in var_4c55f873ab6bb314) {
    spawn_pos = getclosestpointonnavmesh(var_4631821013bc33b9.origin);

    if(!isDefined(var_4631821013bc33b9.angles)) {
      var_4631821013bc33b9.angles = (0, 0, 0);
    }

    playFX(level._effect["enemy_vfx"], spawn_pos + (0, 0, 32));
    var_ad014d220dc9be8e = mp_agent::spawnnewagentaitype("sat_spawner_zombie_ghoul_ob_nm", spawn_pos, var_4631821013bc33b9.angles, "team_two_hundred");
    var_ad014d220dc9be8e thread namespace_f2edc2f859db17b9::function_e86240e66825cb9("nm_cafe_interact_ghouls_done");
    var_ad014d220dc9be8e thread function_affa96c6c9e18759(scaler);
  }

  if(level.var_3e32ff3121dd8dbf > 100) {
    level.var_d94a8b418a9c1345 ob_story_mission_utils::function_315d79883d962ba7(0, 100);
  } else {
    level.var_d94a8b418a9c1345 ob_story_mission_utils::function_315d79883d962ba7(0, level.var_3e32ff3121dd8dbf);
  }

  while(level.var_bf854f45c48b4f6f < level.var_3e32ff3121dd8dbf) {
    waitframe();
  }

  level notify(#"hash_f8318a5d48451de5");
  waitframe();
  level thread namespace_f2edc2f859db17b9::function_d0f6400ab7b0809e(ob_story_mission_utils::function_d1036f8fc4599286("OB_GEMINI_NM_CAFETERIA")[0].origin);
  var_ad30c944bbd232d7 = 1.5;
  level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", var_ad30c944bbd232d7, undefined, level.players, undefined, undefined, 1);
  namespace_f2edc2f859db17b9::function_d0432fb12eb868b("nm_wave_threat_end");
  level utility::flag_set("nm_cafe_interact_ghouls_done");
}

function function_c2f2adba9fe8650b() {
  clips = getEntArray("nm_container_glass_clips", "script_noteworthy");

  if(isDefined(clips)) {
    foreach(item in clips) {
      item connectpaths();
    }
  }

  var_53059afda15ef585 = utility::getStruct("cage_ai_struct_1", "targetname");
  playFX(level._effect["glass_vfx"], var_53059afda15ef585.origin + (0, 0, 48));
  playFX(level._effect["glass2_vfx"], var_53059afda15ef585.origin);
  var_e0c6e35a01fb3d9f = getEntArray("nm_tube_main", "targetname");

  if(isDefined(var_e0c6e35a01fb3d9f)) {
    foreach(ent in var_e0c6e35a01fb3d9f) {
      playFX(level._effect["enemy_vfx"], ent.origin);
      ent delete();
    }
  }
}

function function_b8b9d6eee346feb3() {
  self waittill(#"death");
  level.boss_spawn = self.origin;
}

function function_3148ba72070b432b(player) {
  utility::flag_set("start_doppelghast_transition");
}

function function_affa96c6c9e18759(scalar) {
  if(isDefined(self)) {
    var_e160610e2a0a8062 = self.health;
    new_health = var_e160610e2a0a8062 * scalar;
    new_health = int(new_health);
    mp_agent::set_agent_health(new_health);
  }
}

function function_cb195eb8993c7ecc() {
  tag_origin = utility::function_1808878d1c511ce8(self.origin);
  tag_origin.origin = self.origin;
  playFXOnTag(level._effect["orange_flare"], tag_origin, "tag_origin");
  level utility::flag_wait("flag_nm_atrium_complete");
  stopFXOnTag(level._effect["orange_flare"], tag_origin, "tag_origin");

  if(isDefined(tag_origin)) {
    tag_origin delete();
  }
}

function function_2aedd95d3c7720a4(var_e04c0425c57a325, var_5e77624b2a04adb5, var_b17f6dae1a6fddcc, var_fe1f2d43c5caacde) {
  namespace_f2edc2f859db17b9::function_dedbe8ae66600dd7("nm_overlord_boss_start", "nm_miniboss_start");
  level utility::flag_clear("nightmare_encouter_done");
  obj = % "hash_21b2af1c009d4221";
  ob_story_mission_utils::function_689502f655e7322f(obj);
  var_3cfb25919f56dcd1 = namespace_f2edc2f859db17b9::function_3fc7f1f10018b737(360);
  ob_story_mission_utils::function_52b66f28b690b7cd(var_3cfb25919f56dcd1);
  level thread namespace_f2edc2f859db17b9::function_87419a1eee31a836(var_3cfb25919f56dcd1);
  wait 1;

  if(!isDefined(level.var_6f5c0bece5deb66e)) {
    level.var_6f5c0bece5deb66e = [];
  }

  function_c6ab690d8fd83913();
  result = level.var_38b105eab63b38f5;

  if(!isDefined(result)) {
    result = 1;
  }

  level.var_8f38d497238d38c0 thread namespace_f2edc2f859db17b9::function_d2101c607d6cab99(result);
  level.var_8f38d497238d38c0 thread function_bac76538aa8f37fc();
  level.var_8f38d497238d38c0 thread function_26cd0dae10797083();
  level.var_d94a8b418a9c1345.var_9be376218db54aba = "sat_ob_objectivemarker_nm_big_boss";
  level.var_d94a8b418a9c1345 thread namespace_f2edc2f859db17b9::function_71a629495c527f04(level.var_8f38d497238d38c0);
  level utility::flag_set("nightmare_encouter_active");
  thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a(var_b17f6dae1a6fddcc, "amalgam_phase_1", 0, undefined, undefined, 0);
  msg = level.var_8f38d497238d38c0 utility::waittill_any_return("amalgam_phase_2", "death");

  if(msg == "amalgam_phase_2") {
    thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a(var_b17f6dae1a6fddcc, "nightmare_encouter_done", 0, undefined, undefined, 0);
    level.var_8f38d497238d38c0 waittill(#"death");
  }

  level notify(#"hash_64413f8853d99e37");
  level notify(#"hash_aefc5c470125baf8");
  level utility::flag_clear("nightmare_encouter_active");
  level utility::flag_set("nightmare_encouter_done");
  self.var_9be376218db54aba = undefined;
  namespace_f2edc2f859db17b9::function_8ceb8d68eef92e5c("nm_overlord_boss_dead");
}

function function_b120119037ff4d2e(scalar) {
  if(isDefined(self)) {
    var_e160610e2a0a8062 = self.health;
    new_health = var_e160610e2a0a8062 * level.players.size * scalar;
    new_health = int(new_health);
    mp_agent::set_agent_health(new_health);
  }
}

function function_c6ab690d8fd83913() {
  switch (level.players.size) {
    case 1:
      scaler = 0.5;
      break;
    case 2:
      scaler = 0.8;
      break;
    case 3:
      scaler = 1;
      break;
    case 4:
      scaler = 1.5;
      break;
    default:
      scaler = 1;
      break;
  }

  level.var_38b105eab63b38f5 = scaler;
}

function function_8b1fd359ac5d4272(condition) {
  if(isDefined(self)) {
    if(condition == 1) {
      self.ignoreall = 1;
      self.ignoreme = 1;
      self.var_4916f80452e056ec = 1;
      self.fixednode = 1;
      self setCanDamage(0);
    }

    if(condition == 0) {
      self.ignoreall = 0;
      self.ignoreme = 0;
      self.var_4916f80452e056ec = 0;
      self.fixednode = 0;
      self setCanDamage(1);
    }
  }
}

function function_37eb60dc3edfaeca() {
  foreach(player in level.players) {
    grenade = magicgrenademanual("sat_smoke_grenade_ob", player.origin + (0, 0, 24), (0, 0, 0), 0.05);
  }

  wait 1.25;
}

function function_4d307d6678b3ec6d() {
  ob_gametype_story_mission::function_b69ee4ccc5e7a2ae("OB_GEMINI_NM_CAFETERIA");

  foreach(player in level.players) {
    player giveandfireoffhand("sat_ob_activity_crash_site_blast_start");
    stun_duration = 1;
    player thread weapon_utility::cleanupconcussionstun(stun_duration);
    level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", 5, undefined, player, undefined, undefined, 1);
    player playRumbleOnEntity("damage_heavy");
  }

  foreach(player in level.players) {
    player thread hud_util::fade_out(0.5, "white");
  }

  waitframe();
  cafe_teleport_structs = utility::getStructArray("cafe_teleport_structs", "targetname");
  coop::teleport_players(level.players, cafe_teleport_structs);
  thread function_37eb60dc3edfaeca();

  foreach(player in level.players) {
    player thread hud_util::fade_in(1.5, "white");
  }

  level utility::flag_set("flag_cafe_teleport_done");
}

function function_ee588e6b8580f0a2() {
  foreach(player in level.players) {
    player giveandfireoffhand("sat_ob_activity_crash_site_blast_start");
    stun_duration = 1;
    player thread weapon_utility::cleanupconcussionstun(stun_duration);
    level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", 5, undefined, player, undefined, undefined, 1);
    player playRumbleOnEntity("damage_heavy");
  }

  foreach(player in level.players) {
    player thread hud_util::fade_out(0.5, "white");
  }

  waitframe();
  elevator_teleport_structs = utility::getStructArray("elevator_teleport_structs", "targetname");
  coop::teleport_players(level.players, elevator_teleport_structs);

  foreach(player in level.players) {
    player thread hud_util::fade_in(1.5, "white");
  }

  level utility::flag_set("flag_cafe_teleport_done");
}

function function_924fae677005ef6c() {
  namespace_f2edc2f859db17b9::function_dedbe8ae66600dd7(undefined, "nm_wave_threat_start");
  obj = % "hash_21b2ac1c009d3d08";
  ob_story_mission_utils::function_689502f655e7322f(obj);
  level utility::flag_set("flag_maze_event");
  level utility::flag_set("flag_soul_event");
  level utility::flag_clear("flag_maze_event_done");
  ob_story_mission_utils::function_52b66f28b690b7cd(480);
  level thread namespace_f2edc2f859db17b9::function_87419a1eee31a836(480);
  function_a25acb62ddab20e2("nm_minion_zombie", 1);
  function_a73e9aa3b730b0da();
  function_a25acb62ddab20e2("nm_minion_zombie", 0);
  level.var_193d16d74af520ea = undefined;
  level utility::flag_set("flag_maze_event_done");
  level notify(#"hash_aefc5c470125baf8");
  ob_story_mission_utils::function_52b66f28b690b7cd(0);
  level utility::flag_clear("flag_maze_event");
  level.var_bf854f45c48b4f6f = 0;
  level thread namespace_f2edc2f859db17b9::function_70467d6be224da52("nm_overlord_br_complete");
  level notify(#"stop_circle");
}

function function_a73e9aa3b730b0da() {
  spawn_pos = utility::getStruct("cage_ai_struct_1", "targetname");
  level.endpos = spawn_pos.origin + (0, 0, 48);
  level.var_6300fea966601734 = [8, 12, 16, 20];
  level utility::flag_clear("flag_enable_super_sprint");
  obj_id = level.var_d94a8b418a9c1345 ob_story_mission_utils::function_b9cb179f9577f32a(spawn_pos.origin, 120);
  function_9ca8302e563d9e36("encounter_gemini_nm_prison_kill_count_1");
  namespace_f2edc2f859db17b9::function_d0432fb12eb868b("nm_wave_threat_end");
  wait 4.5;
  level utility::flag_set("leg_1_done");
  level thread function_d8a7357af78c2aca("sat_spawner_zombie_parasite_ob", "cage_ai_struct_1", undefined, 1, "leg_2_done", 1);
  namespace_f2edc2f859db17b9::function_d0432fb12eb868b("nm_wave_threat_start");
  function_9ca8302e563d9e36("encounter_gemini_nm_prison_kill_count_2");
  namespace_f2edc2f859db17b9::function_d0432fb12eb868b("nm_wave_threat_end");
  wait 4.5;
  level utility::flag_set("leg_2_done");
  level thread function_d8a7357af78c2aca("sat_spawner_zombie_ghoul_ob_nm", "cage_ai_struct_1", 1, 1, "leg_3_done", 1);
  level.var_6300fea966601734 = [8, 12, 16, 20];
  level utility::flag_clear("flag_enable_super_sprint");
  namespace_f2edc2f859db17b9::function_d0432fb12eb868b("nm_wave_threat_start");
  function_9ca8302e563d9e36("encounter_gemini_nm_prison_kill_count_3");
  level.var_d94a8b418a9c1345 ob_story_mission_utils::function_356faab252b1720a(obj_id);
  level utility::flag_clear("flag_soul_event");
  namespace_f2edc2f859db17b9::function_d0432fb12eb868b("nm_wave_threat_end");
  wait 2;
  level utility::flag_set("leg_3_done");
  function_2c1954c60686e93();
}

function function_9ca8302e563d9e36(encounter_name) {
  struct = self;
  level utility::flag_set("flag_enable_super_sprint");
  level utility::flag_set("ambient_encounter_stop");
  level utility::flag_set("flag_killcount_event");
  level utility::flag_clear("flag_killcount_event_done");
  level.var_3e32ff3121dd8dbf = level.players.size * 15;
  level.var_bf854f45c48b4f6f = 0;
  level.var_6300fea966601734 = [10, 15, 20, 30];
  level.var_193d16d74af520ea = 0.75;
  level.var_d94a8b418a9c1345 thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a(encounter_name, "flag_killcount_event_done");

  if(level.var_3e32ff3121dd8dbf <= 100) {
    level.var_d94a8b418a9c1345 ob_story_mission_utils::function_315d79883d962ba7(level.var_bf854f45c48b4f6f, level.var_3e32ff3121dd8dbf);
  } else {
    fraction = level.var_bf854f45c48b4f6f / level.var_3e32ff3121dd8dbf;
    percent = int(fraction * 100);
    level.var_d94a8b418a9c1345 ob_story_mission_utils::function_315d79883d962ba7(percent, 100);
  }

  while(level.var_bf854f45c48b4f6f < level.var_3e32ff3121dd8dbf) {
    waitframe();
  }

  level utility::flag_clear("ambient_encounter_stop");
  level utility::flag_set("flag_killcount_event_done");
  level utility::flag_clear("flag_killcount_event");
  level notify(#"hash_f8318a5d48451de5");
  level.var_193d16d74af520ea = undefined;
  level.var_d94a8b418a9c1345 ob_story_mission_utils::function_315d79883d962ba7(0, 0);
}

function function_d8a7357af78c2aca(spawn_type, var_dc6a4b4b351da087, set_goal = 0, var_709b36c6633dd804 = 0, flag_name, friendly = 0) {
  result = level.players.size * 0.5;

  if(friendly == 1) {
    team = level.players[0].team;
  } else {
    team = "team_two_hundred";
  }

  spawn_struct = utility::getStruct(var_dc6a4b4b351da087, "targetname");
  spawn_pos = spawn_struct.origin;
  var_d0a3237cec83d005 = spawn_struct.angles;
  playFX(level._effect["enemy_vfx"], spawn_pos + (0, 0, 32));
  var_20f9e9213a0c9854 = mp_agent::spawnnewagentaitype(spawn_type, spawn_pos, var_d0a3237cec83d005, team);
  var_20f9e9213a0c9854 namespace_f2edc2f859db17b9::function_d2101c607d6cab99(result);

  if(isDefined(var_20f9e9213a0c9854)) {
    if(set_goal == 1) {
      var_20f9e9213a0c9854 thread namespace_f2edc2f859db17b9::function_e86240e66825cb9(flag_name, spawn_pos);
      waitframe();
    } else {
      var_20f9e9213a0c9854 thread namespace_f2edc2f859db17b9::function_e86240e66825cb9(flag_name);
    }

    if(var_709b36c6633dd804 == 1) {
      tag_origin = utility::function_1808878d1c511ce8(spawn_pos, var_d0a3237cec83d005);
      var_20f9e9213a0c9854 linkTo(tag_origin);
      var_20f9e9213a0c9854.ignoreall = 1;
      var_20f9e9213a0c9854.ignoreme = 1;
      var_20f9e9213a0c9854.var_4916f80452e056ec = 1;
      var_20f9e9213a0c9854.fixednode = 1;
      var_20f9e9213a0c9854 setCanDamage(0);
      var_20f9e9213a0c9854.nocorpse = 1;

      if(isalive(level.var_709b36c6633dd804)) {}

      level.var_709b36c6633dd804 = var_20f9e9213a0c9854;
      var_20f9e9213a0c9854 waittill(#"killed");

      if(isDefined(tag_origin)) {
        tag_origin delete();
      }
    }

    return var_20f9e9213a0c9854;
  }
}

function function_55b6201062a883e4(var_a759d1c9d0c68414, min_delay = 0.5, max_delay = 1.5) {
  level endon(#"game_ended");
  level utility::flag_wait("scriptables_ready");
  var_3c30167c7ac59727 = getscriptablearray(var_a759d1c9d0c68414, #targetname);
  var_a5b17af9042bf0e = getentitylessscriptablearray(var_a759d1c9d0c68414, #targetname);
  var_1fd67100cd234fb1 = arraycombine(var_3c30167c7ac59727, var_a5b17af9042bf0e);

  if(var_1fd67100cd234fb1.size == 0) {
    return;
  }

  if(isDefined(var_1fd67100cd234fb1[0].script_index)) {
    var_1fd67100cd234fb1 = utility::array_sort_by_script_index(var_1fd67100cd234fb1);
  } else {
    var_1fd67100cd234fb1 = arrayrandomize(var_1fd67100cd234fb1);
  }

  for(i = 0; i < var_1fd67100cd234fb1.size; i++) {
    if(arraycontains(var_1fd67100cd234fb1[i] function_7c320131bd49bb18(), "main")) {
      if(var_1fd67100cd234fb1[i] getscriptablepartstate("main") != "dead") {
        var_1fd67100cd234fb1[i] setscriptablepartstate("main", "dead");
      }
    } else if(var_1fd67100cd234fb1[i] getscriptablepartstate("tag_gemini_mines_breakwall_removed") != "dead") {
      var_1fd67100cd234fb1[i] setscriptablepartstate("tag_gemini_mines_breakwall_removed", "dead");
    }

    earthquake(0.2, 0.2, var_1fd67100cd234fb1[i].origin, 768);
    playrumbleonposition("grenade_rumble", var_1fd67100cd234fb1[i].origin);
    a_players = getplayersinradius(var_1fd67100cd234fb1[i].origin, 512);

    if(a_players.size > 0) {
      foreach(player in a_players) {
        player shellshock_utility_cpmp::_shellshock(%"frag_grenade_mp", #"explosion", 2);
      }
    }

    wait randomfloatrange(min_delay, max_delay);
  }
}

function function_d283aee3d1244e6c(var_9628c805bbe75a49) {
  level endon(#"game_ended");
  level utility::flag_wait("scriptables_ready");
  var_3c30167c7ac59727 = getscriptablearray(var_9628c805bbe75a49, #script_noteworthy);
  var_a5b17af9042bf0e = getentitylessscriptablearray(var_9628c805bbe75a49, #script_noteworthy);
  var_1fd67100cd234fb1 = arraycombine(var_3c30167c7ac59727, var_a5b17af9042bf0e);

  if(var_1fd67100cd234fb1.size == 0) {
    return;
  }

  for(i = 0; i < var_1fd67100cd234fb1.size; i++) {
    if(arraycontains(var_1fd67100cd234fb1[i] function_7c320131bd49bb18(), "main")) {
      if(var_1fd67100cd234fb1[i] getscriptablepartstate("main") != "dead") {
        var_1fd67100cd234fb1[i] setscriptablepartstate("main", "dead");
      }
    } else if(var_1fd67100cd234fb1[i] getscriptablepartstate("tag_gemini_mines_breakwall_removed") != "dead") {
      var_1fd67100cd234fb1[i] setscriptablepartstate("tag_gemini_mines_breakwall_removed", "dead");
    }

    wait 1;
  }
}

function function_730f747deb04019d(targetname) {
  level endon(#"game_ended");
  level utility::flag_wait("scriptables_ready");
  var_3c30167c7ac59727 = getscriptablearray(targetname, #script_noteworthy);
  var_a5b17af9042bf0e = getentitylessscriptablearray(targetname, #script_noteworthy);
  var_1fd67100cd234fb1 = arraycombine(var_3c30167c7ac59727, var_a5b17af9042bf0e);

  if(var_1fd67100cd234fb1.size == 0) {
    return;
  }

  for(i = 0; i < var_1fd67100cd234fb1.size; i++) {
    if(arraycontains(var_1fd67100cd234fb1[i] function_7c320131bd49bb18(), "main")) {
      if(var_1fd67100cd234fb1[i] getscriptablepartstate("main") != "pristine") {
        var_1fd67100cd234fb1[i] setscriptablepartstate("main", "pristine");
      }
    } else if(var_1fd67100cd234fb1[i] getscriptablepartstate("tag_gemini_mines_breakwall_removed") != "pristine") {
      var_1fd67100cd234fb1[i] setscriptablepartstate("tag_gemini_mines_breakwall_removed", "pristine");
    }

    wait 1;
  }
}

function private function_203afe23edb9d304() {
  self endon(#"death");
  function_dd00aae2a13bf7eb();
  self kill();
}

function function_dd00aae2a13bf7eb() {
  if(!isDefined(var_d8e646f5fdfb1e70)) {
    var_d8e646f5fdfb1e70 = 0;
  }

  namespace_659599414270bd0a::function_748dd662235c0bf();
  namespace_659599414270bd0a::function_341313cbbc642e59(1);
  namespace_659599414270bd0a::function_efc0cf237cec322b(20000);
  namespace_659599414270bd0a::function_cc83d10b65f73ee(var_d8e646f5fdfb1e70);
  namespace_659599414270bd0a::function_a746a1dd617df204(100);
  namespace_659599414270bd0a::function_be219a31cf6b00e1(1);
}

function function_165d90b48cb6336b() {
  waitframe();

  if(isDefined(level.var_709b36c6633dd804)) {
    level.var_709b36c6633dd804 thread scene::play(level.var_709b36c6633dd804, "idle_2", "mp_sat_ob_nm_scenes_gemini");
    level utility::flag_wait("flag_killcount_event_done");
    level.var_709b36c6633dd804 scene::stop();
  }
}

function function_4f5f61acea9b03b9() {
  scene_struct = utility::getStruct("cafe_scenes", "targetname");
  level.var_bbae2a7fba7095d9 = mp_agent::spawnnewagentaitype("sat_spawner_zombie_ghoul_ob_nm", scene_struct.origin, scene_struct.angles, "team_two_hundred");
  level.var_bbae2a7fba7095d9 zombie_utils::function_dfae6a5bd222c586(&function_ca401c4211026608);
  tag_origin = utility::function_1808878d1c511ce8(scene_struct.origin, scene_struct.angles);
  level.var_bbae2a7fba7095d9 linkTo(tag_origin);
  level.var_bbae2a7fba7095d9.ignoreall = 1;
  level.var_bbae2a7fba7095d9.ignoreme = 1;
  level.var_bbae2a7fba7095d9.var_4916f80452e056ec = 1;
  level.var_bbae2a7fba7095d9.fixednode = 1;
  level.var_bbae2a7fba7095d9.var_d1ff3946eb35e51 = 1;

  if(isDefined(level.var_bbae2a7fba7095d9)) {
    level utility::flag_wait("flag_cafe_teleport_done");
    level.var_bbae2a7fba7095d9 utility::ent_flag_set("ghoul_evolve_forced");
    level.var_bbae2a7fba7095d9.ignoreall = 0;
    level.var_bbae2a7fba7095d9.ignoreme = 0;
    level.var_bbae2a7fba7095d9.var_4916f80452e056ec = 0;
    level.var_bbae2a7fba7095d9.fixednode = 0;
    wait 0.5;
    structs = utility::getStructArray("evo_struct", "targetname");

    if(!isDefined(structs) || structs.size == 0) {
      return;
    }

    for(i = 0; i < 5; i++) {
      spawn_pos = getclosestpointonnavmesh(structs[i].origin);
      playFX(level._effect["enemy_vfx"], spawn_pos + (0, 0, 32));
      var_20f9e9213a0c9854 = mp_agent::spawnnewagentaitype("sat_spawner_zombie_base_ob", spawn_pos, (0, 0, 0), "team_two_hundred");
    }

    thread function_639da4eee78eaf10();
    wait 20;

    if(!utility::flag("amalgam_spawned")) {
      if(isalive(level.var_bbae2a7fba7095d9)) {
        level.var_bbae2a7fba7095d9 kill();
      }

      boss_spawn = utility::getStruct("struct_gemini_nm_prison_boss", "targetname");
      level.var_8f38d497238d38c0 = mp_agent::spawnnewagentaitype("sat_spawner_zombie_amalgam_ob_nm", boss_spawn.origin, (0, 0, 0), "team_two_hundred");
      level.var_8f38d497238d38c0 zombie_utils::function_dfae6a5bd222c586(&function_ca401c4211026608);
    }
  }
}

function function_639da4eee78eaf10() {
  level.var_bbae2a7fba7095d9 waittill(#"death");
  var_b1d3cd832fbb5b7b = 1;

  while(var_b1d3cd832fbb5b7b) {
    enemies = getaiarray();

    foreach(enemy in enemies) {
      if(issubstr(enemy.classname, "amalgam")) {
        var_b1d3cd832fbb5b7b = 0;
      }
    }

    waitframe();
  }

  wait 1;
  enemies = getaiarray();

  foreach(enemy in enemies) {
    if(issubstr(enemy.classname, "amalgam")) {
      level.var_8f38d497238d38c0 = enemy;
      level utility::flag_set("amalgam_spawned");
      level.var_8f38d497238d38c0 zombie_utils::function_dfae6a5bd222c586(&function_ca401c4211026608);
    }
  }
}

function function_26cd0dae10797083() {
  self endon(#"death");
  max_health = self.health;

  while(self.health > max_health * 0.5) {
    waitframe();
  }

  level utility::flag_set("amalgam_phase_1");
  thread function_5727bf64335e2d04();

  while(self.health > max_health * 0.33) {
    waitframe();
  }

  level.var_8f38d497238d38c0 notify(#"amalgam_phase_2");
}

function function_5727bf64335e2d04() {
  level.var_8f38d497238d38c0 endon(#"death");

  if(isDefined(level.var_8f38d497238d38c0)) {
    function_8fa9b34b8eab6add(level.var_8f38d497238d38c0);
    level.var_8f38d497238d38c0 thread function_da0f47d09bf1fea();

    foreach(player in level.players) {
      player ob_story_mission_utils::function_c3ec2281422ef667();
    }

    level.var_8f38d497238d38c0.var_d1ff3946eb35e51 = 1;
    level.var_8f38d497238d38c0.ignoreall = 1;
    tag_origin = utility::spawn_tag_origin(level.var_8f38d497238d38c0.origin, level.var_8f38d497238d38c0.angles);
    level.var_8f38d497238d38c0 linkTo(tag_origin, "tag_origin");
    level thread namespace_f2edc2f859db17b9::function_72282522248ae734(level.var_8f38d497238d38c0.origin, level.var_8f38d497238d38c0.origin + (0, 0, 64));
    wait 0.5;
    level thread namespace_f2edc2f859db17b9::function_72282522248ae734(level.var_8f38d497238d38c0.origin, level.var_8f38d497238d38c0.origin + (0, 0, 64));
    function_e9fc8d4caba790d3();
    level utility::flag_clear("flag_spawning_amalgam_done");
    function_438df5b82622ef34(level.var_8f38d497238d38c0);
    level.var_8f38d497238d38c0 unlink();
    waitframe();
    tag_origin delete();
    level.var_8f38d497238d38c0.var_d1ff3946eb35e51 = 0;
    level.var_8f38d497238d38c0.ignoreall = 0;

    foreach(player in level.players) {
      player ob_story_mission_utils::function_8461cd72518a3a5b();
    }
  }
}

function function_8fa9b34b8eab6add(boss) {
  if(!isDefined(boss)) {
    return;
  }

  snd::play("uin_sat_nightmare_health_regen_start", boss.origin + (0, 0, 80));
  function_438df5b82622ef34(boss);
  boss.var_ffe8160a9d53ca8a = snd::play("uin_sat_nightmare_health_regen_lp", boss);
}

function function_438df5b82622ef34(boss) {
  if(!isDefined(boss)) {
    return;
  }

  if(isDefined(boss.var_ffe8160a9d53ca8a)) {
    snd::stop(boss.var_ffe8160a9d53ca8a, 0.1);
    boss.var_ffe8160a9d53ca8a = undefined;
  }
}

function function_da0f47d09bf1fea() {
  self waittill(#"death");
  function_438df5b82622ef34(self);
}

function function_e9fc8d4caba790d3() {
  level.var_8f38d497238d38c0 endon(#"death");

  if(!isDefined(level.var_6f5c0bece5deb66e)) {
    level.var_6f5c0bece5deb66e = [];
  }

  switch (level.players.size) {
    case 1:
      var_258b7dc6c1bbbd92 = 5;
      break;
    case 2:
      var_258b7dc6c1bbbd92 = 8;
      break;
    case 3:
      var_258b7dc6c1bbbd92 = 10;
      break;
    case 4:
      var_258b7dc6c1bbbd92 = 12;
      break;
    default:
      var_258b7dc6c1bbbd92 = 8;
      break;
  }

  if(!isDefined(level.var_8f38d497238d38c0)) {
    return;
  }

  var_afa608042e8bd0da = (0, 0, 40);
  var_b638f77cec5d954f = (0, 0, 64);
  structs = utility::getStructArray("minion_boss_spawns", "targetname");

  if(!isDefined(structs) || structs.size == 0) {
    return;
  }

  spawn_pos = sortbydistance(structs, level.var_8f38d497238d38c0.origin);

  if(!isDefined(spawn_pos)) {
    spawn_pos = structs;
  }

  for(i = 0; i < var_258b7dc6c1bbbd92; i++) {
    wait 0.5;
    level thread namespace_f2edc2f859db17b9::function_72282522248ae734(level.var_8f38d497238d38c0.origin + var_b638f77cec5d954f, spawn_pos[i].origin + var_afa608042e8bd0da);
    wait 0.3;
    level thread namespace_f2edc2f859db17b9::function_72282522248ae734(level.var_8f38d497238d38c0.origin + var_b638f77cec5d954f, spawn_pos[i].origin + var_afa608042e8bd0da);

    if(i == var_258b7dc6c1bbbd92 - 1) {
      playFX(level._effect["enemy_vfx"], spawn_pos[i].origin + (0, 0, 32));
      var_20f9e9213a0c9854 = mp_agent::spawnnewagentaitype("sat_spawner_zombie_ghoul_ob", spawn_pos[i].origin, spawn_pos[i].angles, "team_two_hundred");
      var_20f9e9213a0c9854 thread namespace_f2edc2f859db17b9::function_e86240e66825cb9("nightmare_encouter_done");
      level.var_6f5c0bece5deb66e[level.var_6f5c0bece5deb66e.size] = var_20f9e9213a0c9854;
      continue;
    }

    if(i == var_258b7dc6c1bbbd92 - 2 && var_258b7dc6c1bbbd92 > 9) {
      playFX(level._effect["enemy_vfx"], spawn_pos[i].origin + (0, 0, 32));
      var_20f9e9213a0c9854 = mp_agent::spawnnewagentaitype("sat_spawner_zombie_ghoul_ob", spawn_pos[i].origin, spawn_pos[i].angles, "team_two_hundred");
      var_20f9e9213a0c9854 thread namespace_f2edc2f859db17b9::function_e86240e66825cb9("nightmare_encouter_done");
      level.var_6f5c0bece5deb66e[level.var_6f5c0bece5deb66e.size] = var_20f9e9213a0c9854;
      continue;
    }

    playFX(level._effect["enemy_vfx"], spawn_pos[i].origin + (0, 0, 32));
    var_20f9e9213a0c9854 = mp_agent::spawnnewagentaitype("sat_spawner_zombie_vermin_ob", spawn_pos[i].origin, spawn_pos[i].angles, "team_two_hundred");
    var_20f9e9213a0c9854 thread namespace_f2edc2f859db17b9::function_e86240e66825cb9("nightmare_encouter_done");
    level.var_6f5c0bece5deb66e[level.var_6f5c0bece5deb66e.size] = var_20f9e9213a0c9854;
  }

  level utility::flag_set("flag_spawning_amalgam_done");
}

function function_bac76538aa8f37fc() {
  self endon(#"death");
  self.var_24954f14e27b448d = 0;
  thread namespace_f2edc2f859db17b9::function_b83d12f9d8a34899(self.health, self.maxhealth, "ob_boss_nm_amalgam");
  max_health = self.health;
  thread function_f8216248bd17d70d();
}

function function_fb68e96e4d1951cf(enemies) {
  boss = self;
  boss endon(#"death");

  foreach(player in level.players) {
    player ob_story_mission_utils::function_c3ec2281422ef667();
  }

  boss.var_d1ff3946eb35e51 = 1;
  level.var_8f38d497238d38c0.ignoreall = 1;
  tag_origin = utility::spawn_tag_origin(boss.origin, boss.angles);
  boss linkTo(tag_origin, "tag_origin");

  if(!isDefined(enemies)) {
    level.var_6f5c0bece5deb66e = getaiarray("team_two_hundred");
  }

  level.var_6f5c0bece5deb66e = arrayremove(level.var_6f5c0bece5deb66e, boss);

  for(i = 0; i < level.var_6f5c0bece5deb66e.size; i++) {
    level.var_6f5c0bece5deb66e[i] thread function_e5d3cd174cfed29(boss);
    boss namespace_f2edc2f859db17b9::function_255e21ed34b285e4(function_52d28adaaf250e56(level.var_6f5c0bece5deb66e[i]));
    wait 0.2;
  }

  wait 4;
  level utility::flag_set("flag_heal_amalgam_done");
  boss unlink();
  waitframe();
  tag_origin delete();
  boss.var_d1ff3946eb35e51 = 0;
  boss setCanDamage(1);
  level.var_8f38d497238d38c0.ignoreall = 0;

  foreach(player in level.players) {
    player ob_story_mission_utils::function_8461cd72518a3a5b();
  }
}

function function_e5d3cd174cfed29(boss) {
  boss endon(#"death");
  self endon(#"death");
  var_afa608042e8bd0da = (0, 0, 40);
  var_b638f77cec5d954f = (0, 0, 64);

  if(isalive(self)) {
    level thread namespace_f2edc2f859db17b9::function_72282522248ae734(self.origin + var_afa608042e8bd0da, boss.origin + var_b638f77cec5d954f);
    waitframe();
    self kill();
  }
}

function function_52d28adaaf250e56(enemy) {
  var_7306b73201c61041 = 0.02;

  if(issubstr(enemy.classname, "ghoul")) {
    var_7306b73201c61041 = 0.1;
  }

  return var_7306b73201c61041;
}

function function_f8216248bd17d70d() {
  self endon(#"death");

  if(!isDefined(self)) {
    return;
  }

  while(isalive(self)) {
    if(isDefined(level.var_d084144714e08adc)) {
      level.var_d084144714e08adc.health = max(self.health, 0);

      foreach(player in level.players) {
        player ob_story_mission_utils::function_e231206f1628d4c6(1);
      }
    }

    wait 1;
  }
}

function function_ca401c4211026608(params) {
  if(self.var_d1ff3946eb35e51) {
    return 0;
  }

  return -1;
}