/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_21a9b79506f82b0f.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using script_50fb9476adfdc82b;
#using script_636bd827a012af12;
#using scripts\common\activity_nexus\activity_progress_tracking.gsc;
#using script_cea808c219d9690;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\puzzles\connection_puzzle;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_virgo\mp_sat_ob_virgo_audio;

#namespace namespace_8a782610143da27a;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_585058d5a4a061d5", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_VIRGO_JAPAN_FIGHT";
  activity_common::registeractivitytype("OB_VIRGO_JAPAN_FIGHT", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_JAPAN_FIGHT", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_JAPAN_FIGHT", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_JAPAN_FIGHT", 3, &function_d4acef179eb9f9b2);
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_1d84f5dbedbf0d34();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance function_614a21bd0cc1c65();
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_7b253d2a921e4cbd() {}

function function_1d84f5dbedbf0d34() {
  level thread utility::exploder("fx_jpn_intro");
  level thread utility::exploder("fx_jpn_fight");
  setDvar(@ "hash_8adcf05d62fe94fd", 0.55);
}

function function_614a21bd0cc1c65() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  level thread namespace_61df759ff4848e08::function_9f5a4a38ccd4c7a3();
  level thread namespace_61df759ff4848e08::function_5014ebb9978c03b2("flag_void_2_bink_done", "teleport", &"sat_ob_story_missions/virgo_flicker_hint");
  level thread namespace_61df759ff4848e08::function_5014ebb9978c03b2("flag_void_2_bink_done", "summon", &"sat_ob_story_missions/virgo_summon_hint");
  level thread function_eb39f6851ca081c6();
  level.var_c46cb4bd74884fd9 = self;
  level thread namespace_a445344683b95f2d::function_dacd191256516a47();
  level thread namespace_61df759ff4848e08::function_1415e67b35bab88e("trig_japan_garden", "flag_garden_combat_start");
  level thread namespace_61df759ff4848e08::function_1415e67b35bab88e("trig_japan_safehouse", "flag_japan_at_safehouse");
  level thread namespace_61df759ff4848e08::function_1415e67b35bab88e("trig_japan_post_garden_01", "flag_japan_post_garden");
  level thread namespace_61df759ff4848e08::function_1415e67b35bab88e("trig_japan_post_garden_02", "flag_japan_near_safehouse");
  thread namespace_61df759ff4848e08::function_144604a50795e58f("struct_obj_waypoint_japan_fight", "flag_start_garden_countdown", undefined);
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_weapon_japan_fight", undefined, 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("s_equip_japan_fight", undefined, 1, undefined, undefined, undefined);
  thread function_e9666cf0918c5b38();
  level thread function_17244447da45f972();
  struct = utility::getStruct("struct_scene_virgo_betrayal", "targetname");
  level utility::flag_wait_all("flag_garden_wave_4_done", "flag_garden_wave_1_cleared", "flag_garden_wave_2_cleared", "flag_garden_wave_3_cleared");
  namespace_61df759ff4848e08::function_3fbaca3bceae7dfb("OB_VIRGO_JAPAN_POST");
  level utility::flag_set("flag_japan_tanks_defeated");
  level thread function_9cb08127aa8e375b();
  level thread function_63f36d58028d8b68();
  thread namespace_61df759ff4848e08::function_144604a50795e58f("struct_virgo_japan_fight_end", "flag_virgo_japan_fight_done");
  thread namespace_61df759ff4848e08::function_70674852bcdd6cd3("struct_virgo_japan_fight_end", "flag_virgo_japan_fight_done", &"sat_ob_story_missions/interact_open");
  level utility::flag_wait("flag_virgo_japan_fight_done");
  namespace_a445344683b95f2d::function_3b5c92445b52357e();
  structs = ob_story_mission_utils::function_d1036f8fc4599286("OB_VIRGO_CARRIER_INTRO");
  level thread coop::function_dd1f5272db910886("sat_cin_virgo_betrayal_memory_void_2", {
    #triggerradius: 256, #timeout: 134, #flag: "flag_void_2_bink_done", #structs: structs
  });
  level thread function_53309e2b3cbebade();
  level thread utility::kill_exploder("fx_jpn_intro");
  level thread utility::kill_exploder("fx_jpn_fight");
  setDvar(@ "hash_8adcf05d62fe94fd", 0);
  level utility::flag_wait("flag_void_2_bink_done");

  foreach(player in level.players) {
    player utility::function_3097ce0f6896559b("virgo_japan_fight");
  }

  level thread namespace_61df759ff4848e08::function_fdd5b4c27ba17b79("light", 1);
  activity_instance_common::endactivity(self, 1);
}

function function_17244447da45f972() {
  level utility::flag_wait("flag_start_garden_countdown");
  wait 10;
  level.var_c46cb4bd74884fd9 namespace_61df759ff4848e08::function_3fbaca3bceae7dfb("OB_VIRGO_JAPAN_FIGHT");
}

function function_da978b2ec504c2fd() {
  level utility::flag_wait("flag_start_garden_countdown");
  wait 10;

  foreach(player in level.players) {
    player connection_puzzle::close(0);
  }

  level utility::flag_set("flag_japan_fight_combat_start");
}

function function_63f36d58028d8b68() {
  struct = utility::getStruct("struct_scene_50_ending", "targetname");
  level utility::flag_wait("flag_japan_post_garden");
  struct thread namespace_61df759ff4848e08::function_29164af2d4d89658();
  struct thread scene::play();
  namespace_61df759ff4848e08::function_f8c90a6db244c560(struct, "fiftyfifty");
}

function function_9cb08127aa8e375b() {
  wall = getEnt("script_brush_japan_fight", "targetname");
  wall delete();
  gate = getEnt("japan_garden_gate", "targetname");

  if(isDefined(gate)) {
    gate delete();
    structs = utility::getStructArray("struct_gate_poof");

    foreach(spot in structs) {
      playFX(level._effect["enemy_vanish"], spot.origin, spot.angles);
    }
  }
}

function function_e9666cf0918c5b38() {
  level.var_f1a791a8af5c828f = [];
  level.var_f1a791a8af5c828f[level.var_f1a791a8af5c828f.size] = "frozen_01";
  level.var_f1a791a8af5c828f[level.var_f1a791a8af5c828f.size] = "frozen_02";
  level.var_f1a791a8af5c828f[level.var_f1a791a8af5c828f.size] = "frozen_03";
  level.var_f1a791a8af5c828f[level.var_f1a791a8af5c828f.size] = "frozen_04";
  level.var_f1a791a8af5c828f[level.var_f1a791a8af5c828f.size] = "frozen_05";
  level.var_f1a791a8af5c828f[level.var_f1a791a8af5c828f.size] = "frozen_06";
  level.var_f1a791a8af5c828f[level.var_f1a791a8af5c828f.size] = "frozen_07";
  level.var_f1a791a8af5c828f[level.var_f1a791a8af5c828f.size] = "frozen_08";
  thread function_da978b2ec504c2fd();
  thread function_7383a6274a00eb71();
  thread function_7383a3274a00e4d8();
  thread function_7383a4274a00e70b();
  level thread namespace_2e934bd8682aa640::function_969f050a61ba447c();
  level utility::flag_wait("flag_japan_fight_combat_start");
  level thread namespace_61df759ff4848e08::function_fdd5b4c27ba17b79();
  level utility::flag_wait("flag_garden_wave_2_done");
  level thread namespace_61df759ff4848e08::function_fdd5b4c27ba17b79();
  level utility::flag_wait("flag_garden_wave_3_done");
  level thread namespace_61df759ff4848e08::function_fdd5b4c27ba17b79();
  level utility::flag_wait_all("flag_garden_wave_1_cleared", "flag_garden_wave_2_cleared", "flag_garden_wave_3_cleared");
  thread function_ca91467c258acd7d();
  level utility::flag_wait("flag_start_juggerbots");
  thread function_7383a9274a00f20a();
  level utility::flag_wait("flag_garden_wave_4_done");
}

function function_ca91467c258acd7d() {
  struct = utility::getStruct("struct_garden_fifty_loop", "targetname");
  scene_struct = utility::getStruct("struct_scene_fifty_loop_garden", "targetname");
  activity = self;
  level thread namespace_61df759ff4848e08::function_1415e67b35bab88e("trig_japan_garden_jugger_drop", "flag_garden_loop_interact");
  activity thread namespace_61df759ff4848e08::function_144604a50795e58f("struct_garden_fifty_loop", "flag_garden_loop_interact");
  level utility::flag_wait("flag_garden_loop_interact");
  level utility::flag_set("flag_start_juggerbots");
}

function function_6502a1385a4b98ab(var_6f5c0bece5deb66e) {
  while(var_6f5c0bece5deb66e.size) {
    var_6f5c0bece5deb66e = utility::array_removedead_or_dying(var_6f5c0bece5deb66e);
    waitframe();
  }

  level utility::flag_set("flag_garden_jugg_dead");
}

function function_7383a6274a00eb71() {
  level.var_68b3a34224c5ff0c = [];
  var_bd3dc139b2001bb2 = "encounter_japan_tank";
  level.var_8353d302b3a278f4 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_bd3dc139b2001bb2, 1, 1, 1, 1);
  function_ef57f478f96b050c(level.var_8353d302b3a278f4, 1);
  ai_spawn_director::function_71b3c575c1426546(level.var_8353d302b3a278f4, &function_fc69a81bc0e924bc);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(level.var_8353d302b3a278f4, &function_75cd038d65f767fb, self);
  level utility::flag_wait("flag_garden_enemies_spawned");
  namespace_45ef22ffd1bf8e55::function_82d854bb84c20512("garden_tracker", level.var_68b3a34224c5ff0c, &function_6c904bb122254779);
}

function function_fc69a81bc0e924bc(requestid, userdata, agent, data) {
  agent endon(#"death");
  level.var_68b3a34224c5ff0c[level.var_68b3a34224c5ff0c.size] = agent;
  agent thread function_98524612c6366f56("flag_japan_fight_combat_start");
}

function function_d82067595db84531(requestid, userdata, agent, data) {
  agent endon(#"death");
  level.var_5d4e476d6471b441[level.var_5d4e476d6471b441.size] = agent;
  agent thread function_98524612c6366f56("flag_garden_wave_1_done");
}

function function_75cd038d65f767fb(requestid, activity_instance, agent) {
  level utility::flag_set("flag_garden_enemies_spawned");
}

function function_6c904bb122254779(requestid, activity_instance, agent) {
  level.var_68b3a34224c5ff0c = utility::array_removedead_or_dying(level.var_68b3a34224c5ff0c);

  if(level.var_68b3a34224c5ff0c.size < 2) {
    level utility::flag_set("flag_garden_wave_1_done");
  }

  if(level.var_68b3a34224c5ff0c.size < 1) {
    level utility::flag_set("flag_garden_wave_1_cleared");
  }
}

function function_7383a3274a00e4d8() {
  var_bd3dc139b2001bb2 = "encounter_japan_tank_2";
  level.var_5d4e476d6471b441 = [];
  level.var_59c102278906cf9 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_bd3dc139b2001bb2, 1, 1, 1, 1);
  function_ef57f478f96b050c(level.var_59c102278906cf9, 1);
  ai_spawn_director::function_71b3c575c1426546(level.var_59c102278906cf9, &function_d82067595db84531);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(level.var_59c102278906cf9, &function_2fab32bd3d16bc16, self);
  level utility::flag_wait("flag_garden_enemies_spawned_2");
  namespace_45ef22ffd1bf8e55::function_82d854bb84c20512("garden_tracker_2", level.var_5d4e476d6471b441, &function_2817ec7ebe0a47e0);
}

function function_2817ec7ebe0a47e0(requestid, activity_instance, agent) {
  level.var_5d4e476d6471b441 = utility::array_removedead_or_dying(level.var_5d4e476d6471b441);

  if(level.var_5d4e476d6471b441.size < 2) {
    level utility::flag_set("flag_garden_wave_2_done");
  }

  if(level.var_5d4e476d6471b441.size < 1) {
    level utility::flag_set("flag_garden_wave_2_cleared");
  }
}

function function_2fab32bd3d16bc16(requestid, activity_instance, agent) {
  level utility::flag_set("flag_garden_enemies_spawned_2");
}

function function_7383a4274a00e70b() {
  var_bd3dc139b2001bb2 = "encounter_japan_tank_3";
  level.var_5d4e466d6471b20e = [];
  level.var_7314cdf10d7fddf0 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_bd3dc139b2001bb2, 1, 1, 1, 1);
  function_ef57f478f96b050c(level.var_7314cdf10d7fddf0, 1);
  ai_spawn_director::function_71b3c575c1426546(level.var_7314cdf10d7fddf0, &function_d82066595db842fe);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(level.var_7314cdf10d7fddf0, &function_83560954b6350e9d, self);
  level utility::flag_wait("flag_garden_enemies_spawned_3");
  namespace_45ef22ffd1bf8e55::function_82d854bb84c20512("garden_tracker_3", level.var_5d4e466d6471b20e, &function_2817ed7ebe0a4a13);
}

function function_d82066595db842fe(requestid, userdata, agent, data) {
  agent endon(#"death");
  level.var_5d4e466d6471b20e[level.var_5d4e466d6471b20e.size] = agent;
  agent thread function_98524612c6366f56("flag_garden_wave_2_done");
}

function function_83560954b6350e9d(requestid, activity_instance, agent) {
  level utility::flag_set("flag_garden_enemies_spawned_3");
}

function function_2817ed7ebe0a4a13(requestid, activity_instance, agent) {
  level.var_5d4e466d6471b20e = utility::array_removedead_or_dying(level.var_5d4e466d6471b20e);

  if(level.var_5d4e466d6471b20e.size < 2) {
    level utility::flag_set("flag_garden_wave_3_done");
  }

  if(level.var_5d4e466d6471b20e.size < 1) {
    level utility::flag_set("flag_garden_wave_3_cleared");
  }
}

function function_7383a9274a00f20a() {
  var_bd3dc139b2001bb2 = "encounter_japan_tank_4";
  level.var_5d4e496d6471b8a7 = [];
  level.var_8353d302b3a278f4 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_bd3dc139b2001bb2, 1, 1, 1, 1);
  function_ef57f478f96b050c(level.var_8353d302b3a278f4, 1);
  ai_spawn_director::function_71b3c575c1426546(level.var_8353d302b3a278f4, &function_d82069595db84997);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(level.var_8353d302b3a278f4, &function_aa235baa89234158, self);
  level utility::flag_wait("flag_garden_enemies_spawned_4");
  level thread function_edbe67d03b87a10a();
  playsoundatpos((43126, -47755, 210), "evt_juggerbot_airdrop_impact_thunderous_01");
  namespace_45ef22ffd1bf8e55::function_82d854bb84c20512("garden_tracker_4", level.var_5d4e496d6471b8a7, &function_2817f27ebe0a5512);
}

function function_d82069595db84997(requestid, userdata, agent, data) {
  agent endon(#"death");
  level.var_5d4e496d6471b8a7[level.var_5d4e496d6471b8a7.size] = agent;
}

function function_aa235baa89234158(requestid, activity_instance, agent) {
  level utility::flag_set("flag_garden_enemies_spawned_4");
}

function function_2817f27ebe0a5512(requestid, activity_instance, agent) {
  level.var_5d4e496d6471b8a7 = utility::array_removedead_or_dying(level.var_5d4e496d6471b8a7);

  if(level.var_5d4e496d6471b8a7.size < 1) {
    level utility::flag_set("flag_garden_wave_4_done");
  }
}

function function_98524612c6366f56(flag_name) {
  self endon(#"death");
  self.hacked = 0;
  self.var_24954f14e27b448d = 0;
  delay = randomfloatrange(0.25, 0.75);
  struct = spawnStruct();
  struct.origin = self.origin + (0, 0, 0);
  struct.angles = self.angles;

  if(isDefined(self.script_noteworthy)) {
    shot = self.script_noteworthy;
  } else {
    shot = utility::array_random(level.var_f1a791a8af5c828f);
  }

  thread namespace_61df759ff4848e08::function_88d17055dbbf5a84(flag_name, delay);
  val::set("virgo_garden_echo_robot", "ignoreme", 1);
  struct thread scene::play(self, shot, "scene_sat_cin_virgo_garden_echo_robots");
  thread namespace_2e934bd8682aa640::function_82a021be57ae5af1(flag_name);
  function_41ef7526fe2d9f9d(flag_name, delay);
  playFX(level._effect["echo_burst"], struct.origin + (0, 0, 32));
  struct scene::stop();
  self notify(#"robot_shutdown");
  self.var_24954f14e27b448d = 1;
  val::reset("virgo_garden_echo_robot", "ignoreme");
}

function function_41ef7526fe2d9f9d(flag_name, delay) {
  self endon(#"robot_shutdown");
  self endon(#"damage");
  self endon(#"death");
  level utility::flag_wait(flag_name);

  if(isDefined(delay)) {
    wait delay;
  }
}

function function_eb39f6851ca081c6() {
  struct = utility::getStruct("struct_scene_japan_echo", "targetname");
  struct thread namespace_61df759ff4848e08::function_29164af2d4d89658();
  struct thread scene::play(undefined, "echo_03");
  var_a03861f8df3b8222 = struct scene::function_b3c7b792a7a154fa(2);
  level thread namespace_61df759ff4848e08::function_f8c90a6db244c560(struct, "fitfyfifty");
  wait var_a03861f8df3b8222;
  level utility::flag_wait("flag_garden_combat_start");
  level utility::flag_set("flag_start_garden_countdown");
}

function function_edbe67d03b87a10a() {
  foreach(player in level.players) {
    player playRumbleOnEntity("heavy_3s");
  }

  struct = utility::getStruct("struct_garden_fifty_loop", "targetname");
  earthquakeadvanced(0.3, 0.2, 0.04, 1, struct.origin, 2000, 4000, 8000);
}

function private function_585dd586fbe8a210(scene_struct, var_578f5d219aa28a92) {
  waitframe();
  var_d354a66b24a4ec3c = scene_struct scene::get_entity(var_578f5d219aa28a92);
  var_d354a66b24a4ec3c.team = level.players[0].team;
  level notify(#"hash_323ddea58a826636", var_d354a66b24a4ec3c.team, [var_d354a66b24a4ec3c]);
}

function function_53309e2b3cbebade() {
  foreach(player in level.players) {
    player thread utility::player_prestream_assets("virgo_japan_fight", "model", ["xcomp_c_sat_usa_npc_harper_boss_cradle"], [2000], -1);
  }
}