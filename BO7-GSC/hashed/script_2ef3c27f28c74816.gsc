/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2ef3c27f28c74816.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using scripts\mp\agents\agent_utils.gsc;
#using script_50fb9476adfdc82b;
#using script_636bd827a012af12;
#using script_72c560c01b74f3db;
#using scripts\mp\ob\systems\ob_humans.gsc;
#using scripts\common\activity_nexus\activity_progress_tracking.gsc;
#using script_cea808c219d9690;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_virgo\mp_sat_ob_virgo_audio;
#using scripts\mp\mp_agent;

#namespace namespace_c983f7a9bb80191b;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_25b41e3ab077cdf8", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_VIRGO_FREEWAY_DRONE";
  activity_common::registeractivitytype("OB_VIRGO_FREEWAY_DRONE", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_FREEWAY_DRONE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_FREEWAY_DRONE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_FREEWAY_DRONE", 3, &function_d4acef179eb9f9b2);
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_92fa57ef37cbed25();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance function_efa14fc27d053cfe();
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_7b253d2a921e4cbd() {}

function function_92fa57ef37cbed25() {
  level utility::exploder("fx_freeway_crashsite_bc");
  level thread utility::exploder("fx_freeway_crashsite");
  level thread namespace_61df759ff4848e08::function_4ec71c3da6905745();
  scene_drone_hack = utility::getStruct("scene_drone_hack", "targetname");
  scene_drone_hack thread scene::play(undefined, "Pre-Hack");
  level thread namespace_61df759ff4848e08::function_a3d301fb23f69fa2();
  level thread ob_story_mission_utils::function_e6799e9a19df2365("struct_cache_drone");
  level thread namespace_a445344683b95f2d::function_4032f83a9368c150();
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_weapon_la_drone", undefined, 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("s_equip_la_drone", undefined, 1);
}

function function_efa14fc27d053cfe() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  namespace_61df759ff4848e08::function_92a18d0f692a346b("OB_VIRGO_FREEWAY_DRONE");
  level.var_7725eff553b27408 = [];
  level.var_b10f88da15525763 = [];
  scene_crashsite_jets = utility::getStruct("scene_crashsite_jets", "targetname");
  scene_crashsite_jets thread namespace_61df759ff4848e08::function_29164af2d4d89658();
  scene_crashsite_jets thread scene::play();
  thread function_6289d2d47fcde112();
  level utility::flag_wait("flag_hack_waves_cleared");
  level utility::flag_set("flag_drone_hacked");
  structs = ob_story_mission_utils::function_d1036f8fc4599286("OB_VIRGO_JAPAN_INTRO");
  level thread coop::function_dd1f5272db910886("sat_cin_virgo_enter_japan_void_1", {
    #var_30215d8ee868ab1b: 0, #var_bc9975ee52154653: 0, #var_cd36d07b9fd39207: 1, #timeout: 108, #flag: "flag_void_1_bink_done", #structs: structs
  });
  level thread utility::kill_exploder("fx_freeway_crashsite");
  setDvar(@ "hash_8adcf05d62fe94fd", 0.55);
  level utility::flag_wait("flag_void_1_bink_done");
  level thread namespace_61df759ff4848e08::function_fdd5b4c27ba17b79("light", 1);
  activity_instance_common::endactivity(self, 1);
}

function function_8ed6ced46dc847fd() {
  wait 30;
  level utility::flag_set("flag_drone_hack_30_secs");

  iprintlnbold("<dev string:x24>");

  wait 30;
  level utility::flag_set("flag_drone_hack_60_secs");

  iprintlnbold("<dev string:x33>");

  wait 30;
  level utility::flag_set("flag_drone_hack_90_secs");

  iprintlnbold("<dev string:x42>");

  wait 30;
  level utility::flag_set("flag_drone_hack_120_secs");

  iprintlnbold("<dev string:x51>");
}

function function_fc8c0527d55d12e9(requestid, instance, agent, ai_data) {
  agent endon(#"death");
  level.var_f64ddd1c18a54aa3[level.var_f64ddd1c18a54aa3.size] = agent;
  agent thread function_e6fe6baa2a7fbd57();
  wait 15;
  vols = getnoentvolumearray("dronesite_push_vol", "targetname");
  agent setgoalvolumeauto(vols[0]);
  level utility::flag_wait_or_timeout("drone_hack_wave_01_count_low", 10);
  vols = getnoentvolumearray("dronesite_center_push_vol", "targetname");
  agent setgoalvolumeauto(vols[0]);
}

function function_6ba11b9cabc6e01d() {
  self endon(#"death");
  level.var_f64ddd1c18a54aa3[level.var_f64ddd1c18a54aa3.size] = self;
  thread function_e6fe6baa2a7fbd57();
  wait 15;
  vols = getnoentvolumearray("dronesite_push_vol", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait_or_timeout("drone_hack_wave_01_count_low", 10);
  vols = getnoentvolumearray("dronesite_center_push_vol", "targetname");
  self setgoalvolumeauto(vols[0]);
}

function function_f846a21d5ad34bf4() {
  self endon(#"death");
  level.var_df3c3675eaa4afbe[level.var_df3c3675eaa4afbe.size] = self;
  thread function_e6fe6baa2a7fbd57();
  vols = getnoentvolumearray("dronesite_push_vol", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait_or_timeout("drone_hack_wave_02_count_low", 15);
  vols = getnoentvolumearray("dronesite_center_push_vol", "targetname");
  self setgoalvolumeauto(vols[0]);
}

function function_8a7c0d5a4d474a0f() {
  self endon(#"death");
  level.var_987495033b2bf3e9[level.var_987495033b2bf3e9.size] = self;
  thread function_e6fe6baa2a7fbd57();
  vols = getnoentvolumearray("dronesite_push_vol", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait_or_timeout("drone_hack_wave_03_count_low", 15);
  vols = getnoentvolumearray("dronesite_center_push_vol", "targetname");
  self setgoalvolumeauto(vols[0]);
}

function function_9b9f341faf23b3f3(requestid, userdata, var_ed6db8a39c3296d8) {
  iprintln("<dev string:x61>");

  level utility::flag_set("drone_hack_wave_01_cleared");
  ai_spawn_director::function_c0dbeea93ba5e2fe(level.ai_e_drone_hack_wave_01);
}

function function_e7ee4f425c3096a4(requestid, userdata, var_ed6db8a39c3296d8) {
  iprintln("<dev string:x88>");

  level utility::flag_set("drone_hack_wave_02_cleared");
  ai_spawn_director::function_c0dbeea93ba5e2fe(level.ai_e_drone_hack_wave_02);
}

function function_46077798dcd16a5a(requestid, instance, agent, ai_data) {
  agent endon(#"death");
  level.var_df3c3675eaa4afbe[level.var_df3c3675eaa4afbe.size] = agent;
  agent thread function_e6fe6baa2a7fbd57();
  vols = getnoentvolumearray("dronesite_push_vol", "targetname");
  agent setgoalvolumeauto(vols[0]);
  level utility::flag_wait_or_timeout("drone_hack_wave_02_count_low", 15);
  vols = getnoentvolumearray("dronesite_center_push_vol", "targetname");
  agent setgoalvolumeauto(vols[0]);
}

function function_f8c794ea7e321652(requestid, activity_instance, agent) {
  level utility::flag_set("flag_hack_wave_02_spawned");
}

function hack_wave_02_progress_tracker(requestid, activity_instance, agent) {
  level.var_df3c3675eaa4afbe = utility::array_removedead_or_dying(level.var_df3c3675eaa4afbe);

  if(level.var_df3c3675eaa4afbe.size < 2) {
    iprintlnbold("<dev string:xaf>");

    level utility::flag_set("drone_hack_wave_02_count_low");
  }
}

function function_ffbc45b8e895ef4f(requestid, instance, agent, ai_data) {
  agent endon(#"death");
  level.var_987495033b2bf3e9[level.var_987495033b2bf3e9.size] = agent;
  agent thread function_e6fe6baa2a7fbd57();
  vols = getnoentvolumearray("dronesite_push_vol", "targetname");
  agent setgoalvolumeauto(vols[0]);
  level utility::flag_wait_or_timeout("drone_hack_wave_03_count_low", 15);
  vols = getnoentvolumearray("dronesite_center_push_vol", "targetname");
  agent setgoalvolumeauto(vols[0]);
}

function function_e019bb1187124b1f(requestid, activity_instance, agent) {
  level utility::flag_set("flag_hack_wave_03_spawned");
}

function hack_wave_03_progress_tracker(requestid, activity_instance, agent) {
  level.var_987495033b2bf3e9 = utility::array_removedead_or_dying(level.var_987495033b2bf3e9);

  if(level.var_987495033b2bf3e9.size < 2) {
    iprintlnbold("<dev string:xca>");

    level utility::flag_set("drone_hack_wave_03_count_low");
  }
}

function function_ab5f41b49b00846d(requestid, userdata, var_ed6db8a39c3296d8) {
  iprintln("<dev string:xe5>");

  level utility::flag_set("drone_hack_wave_03_cleared");
  ai_spawn_director::function_c0dbeea93ba5e2fe(level.ai_e_drone_hack_wave_03);
}

function function_e6fe6baa2a7fbd57() {
  if(level.players.size >= 3) {
    level utility::flag_wait("all_drone_juggers_dead");
  } else {
    level utility::flag_wait("jugger_01_dead");
  }

  if(ob::nightmare()) {
    level utility::flag_wait("flag_drone_defend_nm_dead");
  }

  wait 1.5;
  wait randomfloatrange(0.1, 0.3);

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_57061e5f8ff4c490(requestid, instance, agent, ai_data) {
  agent endon(#"death");
  level.var_a6e5c93114f8b624[level.var_a6e5c93114f8b624.size] = agent;
  level utility::flag_wait("flag_cradle_wave_done");
  wait randomfloatrange(0, 0.25);
  playFX(level._effect["enemy_death_cleanup"], agent.origin);
  agent kill();
}

function function_c2782fb282b54f70(requestid, activity_instance, agent) {
  level utility::flag_set("flag_hack_wave_04_spawned");
}

function function_2316fc3d6f6f9a96(requestid, userdata, var_ed6db8a39c3296d8) {
  iprintln("<dev string:x10c>");

  level utility::flag_set("drone_hack_wave_04_cleared");
  ai_spawn_director::function_c0dbeea93ba5e2fe(level.ai_e_drone_hack_wave_04);
}

function function_e478f137ac70c3f8(requestid, activity_instance, agent) {
  level utility::flag_set("flag_drone_crash_path_guild_spawned");
}

function function_c70821c518909301(requestid, activity_instance, agent) {
  level utility::flag_set("flag_hack_wave_01_spawned");
}

function hack_wave_01_progress_tracker(requestid, activity_instance, agent) {
  level.var_f64ddd1c18a54aa3 = utility::array_removedead_or_dying(level.var_f64ddd1c18a54aa3);

  if(level.var_f64ddd1c18a54aa3.size < 2) {
    iprintlnbold("<dev string:x133>");

    level utility::flag_set("drone_hack_wave_01_count_low");
  }
}

function function_6289d2d47fcde112() {
  level thread function_8ed6ced46dc847fd();
  level thread namespace_2e934bd8682aa640::function_24dd5d8313d8c9f9();
  function_c2723f1e20cfa8dd();
  function_c2723c1e20cfa244();
  thread function_c2723d1e20cfa477();

  if(level.players.size >= 3) {
    level utility::flag_wait("all_drone_juggers_dead");
  } else {
    level utility::flag_wait("jugger_01_dead");
    level utility::flag_set("play_single_titan_dead_vo");
  }

  foreach(player in level.players) {
    player playRumbleOnEntity("damage_heavy");
  }

  if(!ob::nightmare()) {
    level thread namespace_61df759ff4848e08::function_fdd5b4c27ba17b79("light");
  }

  level utility::flag_set("flag_defend_waves_done");
  wait 7;
  level utility::flag_set("flag_hack_waves_cleared");
}

function function_c2723f1e20cfa8dd() {
  foreach(player in level.players) {
    player playRumbleOnEntity("damage_heavy");
    waitframe();
    player playRumbleOnEntity("damage_heavy");
  }

  level thread namespace_61df759ff4848e08::function_fdd5b4c27ba17b79("light");
  level.var_f64ddd1c18a54aa3 = [];
  level.ai_e_drone_hack_wave_01 = ai_spawn_director::function_80502e55e6a8229a("ai_e_drone_hack_wave_01");
  level.ai_e_drone_hack_wave_01 = namespace_76de21d55cf80789::function_92b671064b0b1ce2("ai_e_drone_hack_wave_01", 1, 1, 1, 1);
  function_ef57f478f96b050c(level.ai_e_drone_hack_wave_01, 1);
  ai_spawn_director::function_71b3c575c1426546(level.ai_e_drone_hack_wave_01, &function_fc8c0527d55d12e9);
  ai_spawn_director::function_a49c35b72d6b6fea(level.ai_e_drone_hack_wave_01, &function_9b9f341faf23b3f3);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(level.ai_e_drone_hack_wave_01, &function_c70821c518909301, self);

  if(level.players.size >= 3) {
    hack_wave_01_enemies_coop = ai_spawn_director::array_spawn_targetname("hack_wave_01_enemies_coop");

    foreach(var_1d247cf3288a46b1 in hack_wave_01_enemies_coop) {
      var_1d247cf3288a46b1 thread function_6ba11b9cabc6e01d();
    }
  }

  level utility::flag_set("drone_defend_wave_1_vo");
  level utility::flag_wait("flag_hack_wave_01_spawned");
  namespace_45ef22ffd1bf8e55::function_82d854bb84c20512("hack_wave_01_progress_tracker", level.var_f64ddd1c18a54aa3, &hack_wave_01_progress_tracker);
  level utility::flag_wait("drone_hack_wave_01_count_low");
}

function function_c2723c1e20cfa244() {
  foreach(player in level.players) {
    player playRumbleOnEntity("damage_heavy");
  }

  level thread namespace_61df759ff4848e08::function_fdd5b4c27ba17b79("light");
  level.var_df3c3675eaa4afbe = [];
  level.ai_e_drone_hack_wave_02 = ai_spawn_director::function_80502e55e6a8229a("ai_e_drone_hack_wave_02");
  level.ai_e_drone_hack_wave_02 = namespace_76de21d55cf80789::function_92b671064b0b1ce2("ai_e_drone_hack_wave_02", 1, 1, 1, 1);
  function_ef57f478f96b050c(level.ai_e_drone_hack_wave_02, 1);
  ai_spawn_director::function_71b3c575c1426546(level.ai_e_drone_hack_wave_02, &function_46077798dcd16a5a);
  ai_spawn_director::function_a49c35b72d6b6fea(level.ai_e_drone_hack_wave_02, &function_e7ee4f425c3096a4);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(level.ai_e_drone_hack_wave_02, &function_f8c794ea7e321652, self);

  if(level.players.size >= 3) {
    hack_wave_02_enemies_coop = ai_spawn_director::array_spawn_targetname("hack_wave_02_enemies_coop");

    foreach(var_532d6e3b6062abb2 in hack_wave_02_enemies_coop) {
      var_532d6e3b6062abb2 thread function_f846a21d5ad34bf4();
    }
  }

  level utility::flag_set("drone_defend_wave_2_vo");
  level utility::flag_wait("flag_hack_wave_02_spawned");
  namespace_45ef22ffd1bf8e55::function_82d854bb84c20512("hack_wave_02_progress_tracker", level.var_df3c3675eaa4afbe, &hack_wave_02_progress_tracker);
  level utility::flag_wait("drone_hack_wave_02_count_low");
}

function function_c2723d1e20cfa477() {
  foreach(player in level.players) {
    player playRumbleOnEntity("damage_heavy");
  }

  level thread namespace_61df759ff4848e08::function_fdd5b4c27ba17b79("light");
  level.var_987495033b2bf3e9 = [];
  scene_crashsite_jugger = utility::getStruct("scene_crashsite_jugger", "targetname");
  var_6aa25395592bfbbd = mp_agent::spawnnewagentaitype("sat_ob_enemy_cradle_specialist_jugg_minigun", scene_crashsite_jugger.origin, scene_crashsite_jugger.angles, "team_hundred_ninety");
  var_6aa25395592bfbbd.animname = "heavy_ai";
  scene_crashsite_jugger thread scene::play(var_6aa25395592bfbbd);
  var_6aa25395592bfbbd thread function_9f0661cb57a628a0();
  var_6aa25395592bfbbd thread function_e7fbdb899c10ea01();
  var_216baae8265fb6a = var_6aa25395592bfbbd;
  hack_wave_03_tether_enemies = ai_spawn_director::array_spawn_targetname("hack_wave_03_tether_enemies");
  var_90dd60545b8c2245 = [];

  foreach(guy in hack_wave_03_tether_enemies) {
    var_90dd60545b8c2245[var_90dd60545b8c2245.size] = guy;
  }

  namespace_6280c51a6036a58a::function_6198eaa0deba2b53(var_216baae8265fb6a, var_90dd60545b8c2245);

  if(level.players.size >= 3) {
    wait 0.5;
    scene_crashsite_jugger_02 = utility::getStruct("scene_crashsite_jugger_02", "targetname");
    var_d5261789804253d0 = mp_agent::spawnnewagentaitype("sat_ob_enemy_cradle_specialist_jugg_minigun", scene_crashsite_jugger_02.origin, scene_crashsite_jugger_02.angles, "team_hundred_ninety");
    var_d5261789804253d0.animname = "heavy_ai";
    scene_crashsite_jugger_02 thread scene::play(var_d5261789804253d0);
    var_d5261789804253d0 thread function_77a434ca414332f();
    var_d5261789804253d0 thread function_e7fbdb899c10ea01();
    var_216baae8265fb6a = var_d5261789804253d0;
    hack_wave_03_tether_enemies_coop = ai_spawn_director::array_spawn_targetname("hack_wave_03_tether_enemies_coop");
    var_90dd60545b8c2245 = [];

    foreach(guy in hack_wave_03_tether_enemies_coop) {
      var_90dd60545b8c2245[var_90dd60545b8c2245.size] = guy;
    }

    namespace_6280c51a6036a58a::function_6198eaa0deba2b53(var_216baae8265fb6a, var_90dd60545b8c2245);
  }

  level utility::flag_set("flag_play_heavy_ai_vo");
  level thread function_417299745f2d8069();
  wait 2.5;
  var_eb17974548a5180a = getnoentvolumearray("dronesite_push_vol", "targetname");
  var_782eb5a9d2f9dc0d = utility::getStruct("s_gdu_crashsite_reinforcement_01", "targetname");
  level.ai_e_drone_hack_wave_03 = ai_spawn_director::function_80502e55e6a8229a("ai_e_drone_hack_wave_03");
  level.ai_e_drone_hack_wave_03 = namespace_76de21d55cf80789::function_92b671064b0b1ce2("ai_e_drone_hack_wave_03", 1, 1, 1, 1);
  function_ef57f478f96b050c(level.ai_e_drone_hack_wave_03, 1);
  ai_spawn_director::function_b28d0dc6aeb87f0b(level.ai_e_drone_hack_wave_03, &function_76a995e2f2dec0cf);
  ai_spawn_director::function_71b3c575c1426546(level.ai_e_drone_hack_wave_03, &function_ffbc45b8e895ef4f);
  ai_spawn_director::function_a49c35b72d6b6fea(level.ai_e_drone_hack_wave_03, &function_ab5f41b49b00846d);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(level.ai_e_drone_hack_wave_03, &function_e019bb1187124b1f, self);

  if(level.players.size >= 3) {
    hack_wave_03_enemies_coop = ai_spawn_director::array_spawn_targetname("hack_wave_03_enemies_coop");

    foreach(var_532d6e3b6062abb2 in hack_wave_03_enemies_coop) {
      var_532d6e3b6062abb2 thread function_8a7c0d5a4d474a0f();
    }
  }

  level utility::flag_wait("flag_hack_wave_03_spawned");
  namespace_45ef22ffd1bf8e55::function_82d854bb84c20512("hack_wave_03_progress_tracker", level.var_987495033b2bf3e9, &hack_wave_03_progress_tracker);
}

function function_76a995e2f2dec0cf(requestid, userdata, vtol) {
  data = function_9b649316adcccbaa(requestid);
  var_66f828344b89a9be = ai_spawn_director::function_5d069e637e2d0a05(requestid);
  var_90dd60545b8c2245 = [];
  var_216baae8265fb6a = undefined;

  foreach(agent in var_66f828344b89a9be) {
    if(isalive(agent) && agent.subclass == "ob_specop_bot") {
      var_216baae8265fb6a = agent;
      continue;
    }

    if(isalive(agent)) {
      var_90dd60545b8c2245[var_90dd60545b8c2245.size] = agent;
    }
  }

  if(var_216baae8265fb6a && var_90dd60545b8c2245) {
    namespace_6280c51a6036a58a::function_6198eaa0deba2b53(var_216baae8265fb6a, var_90dd60545b8c2245);

    return;
  }
}

function function_e7fbdb899c10ea01() {
  self endon(#"death");
  vols = getnoentvolumearray("dronesite_push_vol", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait_or_timeout("drone_hack_wave_03_count_low", 10);
  vols = getnoentvolumearray("dronesite_center_push_vol", "targetname");
  self setgoalvolumeauto(vols[0]);
}

function function_9f0661cb57a628a0() {
  self waittill(#"death");
  level utility::flag_set("jugger_01_dead");
}

function function_77a434ca414332f() {
  self waittill(#"death");
  level utility::flag_set("jugger_02_dead");
}

function function_417299745f2d8069() {
  level utility::flag_wait_all("jugger_01_dead", "jugger_02_dead");
  level utility::flag_set("all_drone_juggers_dead");
}

function function_c2723a1e20cf9dde() {
  level utility::flag_wait("drone_hack_wave_03_count_low");
  level.var_a6e5c93114f8b624 = [];
  level.ai_e_drone_hack_wave_04 = ai_spawn_director::function_80502e55e6a8229a("ai_e_drone_hack_wave_04");
  level.ai_e_drone_hack_wave_04 = namespace_76de21d55cf80789::function_92b671064b0b1ce2("ai_e_drone_hack_wave_04", 1, 1, 1, 1);
  function_ef57f478f96b050c(level.ai_e_drone_hack_wave_04, 1);
  ai_spawn_director::function_71b3c575c1426546(level.ai_e_drone_hack_wave_04, &function_57061e5f8ff4c490);
  ai_spawn_director::function_a49c35b72d6b6fea(level.ai_e_drone_hack_wave_04, &function_2316fc3d6f6f9a96);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(level.ai_e_drone_hack_wave_04, &function_c2782fb282b54f70, self);
  level utility::flag_wait("flag_hack_wave_04_spawned");
  wait 15;
  level utility::flag_set("flag_cradle_wave_done");
}