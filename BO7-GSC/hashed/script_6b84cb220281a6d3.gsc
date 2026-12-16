/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6b84cb220281a6d3.gsc
**********************************************/

#using script_17ecb46df92fab1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using scripts\mp\agents\agent_utils.gsc;
#using script_50fb9476adfdc82b;
#using script_636bd827a012af12;
#using scripts\mp\ob\ob_soldier_util.gsc;
#using script_72c560c01b74f3db;
#using script_cea808c219d9690;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\mp_agent;

#namespace OB_VIRGO_FREEWAY_BROKEN;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_bf356336d6c98bb7", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_VIRGO_FREEWAY_BROKEN";
  activity_common::registeractivitytype("OB_VIRGO_FREEWAY_BROKEN", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_FREEWAY_BROKEN", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_FREEWAY_BROKEN", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_FREEWAY_BROKEN", 3, &function_d4acef179eb9f9b2);
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_a838d55d7b145a46();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance function_80ae62f7aedf328f();
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_7b253d2a921e4cbd() {}

function function_a838d55d7b145a46() {
  level thread utility::exploder("fx_freeway_inverted");
  level thread utility::exploder("fx_freeway_broken");
  level thread namespace_61df759ff4848e08::function_4ec71c3da6905745();
  activity_instance = self;
  level.var_7b7cec9f6144798d = "struct_obj_waypoint_freeway_broken";
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_weapon_la_sandwich", undefined, 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_equip_la_sandwich", undefined, 1);
  level thread ob_story_mission_utils::function_e6799e9a19df2365("struct_cache_broken_weaps");
}

function function_7801d8ea4e071560() {
  level endon(#"flag_frogger_top");
  level utility::flag_wait("flag_conv_la_freeway_parkour_done");
  wait 15;

  if(!utility::flag("flag_frogger_top")) {
    level utility::flag_set("flag_parkour_vo_climb");
  }
}

function function_80ae62f7aedf328f() {
  level thread namespace_a445344683b95f2d::function_93593d5e3c494229();
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_weapon_la_canyon", undefined, 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_equip_la_canyon", undefined);
  level.var_7b7cec9f6144798d = "struct_waypoint_canyon_end";
  thread ob_story_mission_utils::function_56960723e6738b6c("OB_VIRGO_FREEWAY_BROKEN", level.var_7b7cec9f6144798d, "sat_ob_objectivemarker_storymissionmain", "obj_waypoint_freeway_canyon_done", undefined, undefined, 0);
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_parkour_start", "flag_freeway_broken_done");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_player_inverted_ambush_mid", "flag_player_inverted_ambush_mid");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_player_canyon_intro_scenes", "flag_player_canyon_intro_scenes");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_freeway_canyon_center", "flag_freeway_canyon_center");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_mid_freeway_canyon", "flag_mid_freeway_canyon");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_mid_freeway_fallback", "flag_mid_freeway_fallback");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_freeway_canyon_right_runner", "flag_freeway_canyon_right_runner");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_start_canyon_flippers", "flag_start_canyon_flippers");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_start_back_end_drones", "flag_start_back_end_drones");
  level thread function_658c8f4b7dee3851();
  activity_instance thread function_c1934ea2c63d36ee();
  activity_instance thread function_ee4edeb1fbbfbb40();
  activity_instance thread function_b3de7d12d0006b8a();
  activity_instance thread function_f4cdd54f3f3d4519();
  level utility::flag_wait("flag_freeway_broken_done");
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_b3de7d12d0006b8a() {
  level utility::flag_wait("flag_freeway_canyon_center");
  front_canyon_bot = ai_spawn_director::array_spawn_targetname("front_canyon_bot");

  foreach(bot in front_canyon_bot) {
    bot thread function_74e6c894881c5c7b();
  }

  thread namespace_61df759ff4848e08::function_11d07f77a9d36d89("end_canyon_drones", undefined, undefined, "turret", "flag_frogger_to_crashsite_bink_done");
  mid_canyon_bot = ai_spawn_director::array_spawn_targetname("mid_canyon_bot");

  foreach(bot in mid_canyon_bot) {
    bot thread function_1ddff93dcc546304();
  }

  var_2dacb2f84d565515 = utility::getStructArray("canyon_turrets", "targetname");

  foreach(var_555a947463e55350 in var_2dacb2f84d565515) {
    turret = namespace_b5d6686c7416637::function_9cd8cc32adbf26c6(var_555a947463e55350);
    waitframe();
    level.sentrysettings["ai_sentry_turret"].targetrange = 10000;
    level.sentrysettings["ai_sentry_turret"].burstmin = 55;
    level.sentrysettings["ai_sentry_turret"].burstmax = 60;
    level.sentrysettings["ai_sentry_turret"].pausemin = 2;
    level.sentrysettings["ai_sentry_turret"].pausemax = 4;
    level.sentrysettings["ai_sentry_turret"].spinuptime = 2;
    turret.isactive = 1;
    turret.team = "team_hundred_ninety";
  }

  waitframe();

  if(level.players.size >= 3) {
    mid_canyon_bot_advanced_coop = ai_spawn_director::array_spawn_targetname("mid_canyon_bot_advanced_coop");

    foreach(bot in mid_canyon_bot_advanced_coop) {
      bot thread function_1ddff93dcc546304();
    }

    var_d9289f3e40b88020 = utility::getStructArray("canyon_turrets_back", "targetname");

    foreach(var_555a947463e55350 in var_d9289f3e40b88020) {
      turret = namespace_b5d6686c7416637::function_9cd8cc32adbf26c6(var_555a947463e55350);
      waitframe();
      level.sentrysettings["ai_sentry_turret"].targetrange = 10000;
      level.sentrysettings["ai_sentry_turret"].targetrange = 10000;
      level.sentrysettings["ai_sentry_turret"].burstmin = 55;
      level.sentrysettings["ai_sentry_turret"].burstmax = 60;
      level.sentrysettings["ai_sentry_turret"].pausemin = 2;
      level.sentrysettings["ai_sentry_turret"].pausemax = 4;
      level.sentrysettings["ai_sentry_turret"].spinuptime = 2;
      turret.isactive = 1;
      turret.team = "team_hundred_ninety";
    }
  }
}

function function_f4cdd54f3f3d4519() {
  level utility::flag_wait("flag_start_canyon_flippers");
  back_end_canyon_bot = ai_spawn_director::array_spawn_targetname("back_end_canyon_bot");

  foreach(bot in back_end_canyon_bot) {
    bot thread function_1ddff93dcc546304();
  }

  back_end_canyon_advanced = ai_spawn_director::array_spawn_targetname("back_end_canyon_advanced");

  foreach(bot in back_end_canyon_advanced) {
    bot thread function_1ddff93dcc546304();
  }

  if(level.players.size >= 3) {
    back_end_canyon_advanced_coop = ai_spawn_director::array_spawn_targetname("back_end_canyon_advanced_coop");

    foreach(bot in back_end_canyon_advanced_coop) {
      bot thread function_1ddff93dcc546304();
    }
  }
}

function function_1ddff93dcc546304() {
  self endon(#"death");
  level utility::flag_wait("flag_parkour_top");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_74e6c894881c5c7b() {
  self endon(#"death");
  level utility::flag_wait("flag_start_back_end_drones");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_ee4edeb1fbbfbb40() {
  if(level.players.size >= 3) {
    level utility::flag_wait("flag_mid_freeway_fallback");
    level.var_4371cc5bb67b0b84 = spawnStruct();
    var_26ad585bf3f8d930 = getscriptbundle(%"hash_79ca8546b5fd561b");
    var_c566eb625bee6c2c = utility::getStructArray("freeway_canyon_mid_drones");

    foreach(var_d9f255374a7007c0 in var_c566eb625bee6c2c) {
      var_bfe4c4a479c00465 = region_difficulty_manager::function_e95a73996d4d3229(var_d9f255374a7007c0.origin);
      spawn_options = {
        #respawn_on_death: 1, #spawn_angles: var_d9f255374a7007c0.angles, #difficulty_region: var_bfe4c4a479c00465, #var_2858c1d9ffae3f84: var_26ad585bf3f8d930.var_2858c1d9ffae3f84, #goal: #"surveying", #var_2e324f70088600b3: 0, #canmove: 1, #spawnpos: var_d9f255374a7007c0.origin, #enableaimassist: 1, #candamage: 1
      };
      level.var_4371cc5bb67b0b84 spawn_drone(0, 1, spawn_options, "flag_player_inverted_ambush_mid");
    }
  }
}

function private function_3263181e5e21e7ff(drone, spawn_options, var_9570b181a8081f61) {
  drone waittill(#"death");
  var_814a15afca8d55db = drone namespace_afd630c962d60666::function_814a15afca8d55db();
  thread spawn_drone(60, var_814a15afca8d55db, spawn_options, var_9570b181a8081f61);
}

function private spawn_drone(delay_time, var_814a15afca8d55db, spawn_options, var_9570b181a8081f61) {
  drone = undefined;
  wait delay_time;

  if(var_814a15afca8d55db) {
    drone = namespace_afd630c962d60666::function_d664e23d9508b462(spawn_options);
    drone namespace_afd630c962d60666::function_e0de4dce57ae487();
    drone thread namespace_afd630c962d60666::function_dbc3536438aea5e0();
    drone thread namespace_afd630c962d60666::function_ca8bc107d17150f6();
    drone thread function_d8ff8f42b77a2b27(var_9570b181a8081f61);

    drone thread namespace_afd630c962d60666::function_5fc6b44c9edd444a();

    return;
  }

  drone = namespace_afd630c962d60666::function_b6314e90da277a0b(spawn_options.var_cdffe119ed60d14d, [spawn_options.spawnpos], spawn_options.target, spawn_options);
}

function private function_d8ff8f42b77a2b27(var_9570b181a8081f61) {
  self endon(#"main_drone_destroyed");
  self endon(#"hash_8154588cf50b2c1b");
  self endon(#"death");
  utility::waittill_any("drone_first_damage", var_9570b181a8081f61);
  thread function_626c84bb868d8100();
}

function private function_626c84bb868d8100() {
  drone = self;
  drone endon(#"main_drone_destroyed");
  drone endon(#"death");
  drone namespace_afd630c962d60666::function_b62d57c03a13139d();
  drone utility::waittill_any_timeout(drone.var_4922a62c04b53c20, "engage_phase");
  drone namespace_afd630c962d60666::function_5366327c25ea5eb2();
  level.var_4371cc5bb67b0b84 thread namespace_afd630c962d60666::function_6395a1838cd983f5(drone);
}

function function_c1934ea2c63d36ee() {
  activity_instance = self;
  level utility::flag_wait("flag_player_inverted_ambush_mid");
  level.var_128e185cc85df09d = [];
  activity_instance thread namespace_61df759ff4848e08::function_11d07f77a9d36d89("mid_canyon_drones", undefined, undefined, "turret", "flag_parkour_top");
  waitframe();
  level thread function_cb11119f7cb1dcfa();
  level.ai_e_mid_freeway = ai_spawn_director::function_80502e55e6a8229a("ai_e_mid_freeway");
  function_ef57f478f96b050c(level.ai_e_mid_freeway, 1);
  activity_instance namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(level.ai_e_mid_freeway, &function_69b31332b9233ae4, activity_instance);
  ai_spawn_director::function_71b3c575c1426546(level.ai_e_mid_freeway, &function_5d175d56719d5988);
  ai_spawn_director::function_a49c35b72d6b6fea(level.ai_e_mid_freeway, &function_d3cec1205621550f);
  level utility::flag_wait_or_timeout("flag_player_canyon_intro_scenes", 10);
  spawn_pos = utility::getStruct("virgo_spawn_pos", "targetname");
  scene_trailer_climb_enemy = utility::getStruct("scene_trailer_climb_enemy", "targetname");
  ai_soldier = mp_agent::spawnnewagentaitype("sat_ob_enemy_basic_grunt_cradle_short", spawn_pos.origin, spawn_pos.angles, "team_hundred_ninety");

  if(isDefined(ai_soldier)) {
    ai_soldier thread function_f8cb24976637b481(scene_trailer_climb_enemy);
  }

  scene_freewaycanyon_wall_run_up = utility::getStruct("scene_freewaycanyon_wall_run_up", "targetname");
  var_4f870376a3127624 = mp_agent::spawnnewagentaitype("sat_ob_enemy_basic_grunt_cradle_long", spawn_pos.origin, spawn_pos.angles, "team_hundred_ninety");

  if(isDefined(var_4f870376a3127624)) {
    var_4f870376a3127624 thread function_729f2bb7b9354973(scene_freewaycanyon_wall_run_up);
  }
}

function function_d3cec1205621550f(requestid, userdata, var_ed6db8a39c3296d8) {
  iprintln("<dev string:x24>");

  ai_spawn_director::function_c0dbeea93ba5e2fe(level.ai_e_mid_freeway);
}

function function_91faa6cb7249750c(requestid, activity_instance, agent) {
  level.var_128e185cc85df09d = utility::array_removedead_or_dying(level.var_128e185cc85df09d);

  if(level.var_128e185cc85df09d.size < 2) {}
}

function function_729f2bb7b9354973(scene_struct) {
  self endon(#"death");
  scene_struct scene::play(self);
  self.fixednode = 1;
  self.goalradius = 64;
  level.var_128e185cc85df09d[level.var_128e185cc85df09d.size] = self;
  nd_left_wall_runner = getnode("nd_left_wall_runner", "targetname");
  self setgoalnode(nd_left_wall_runner);
  var_def68e8d6c25ac6f = randomfloatrange(6, 9);
  wait var_def68e8d6c25ac6f;
  self.fixednode = 0;
  vols = getnoentvolumearray("canyon_front_vol", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_freeway_canyon_center");
  vols = getnoentvolumearray("canyon_mid_vol", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_mid_freeway_canyon");
  vols = getnoentvolumearray("canyon_end_vol", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_parkour_start");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_cb11119f7cb1dcfa() {
  level utility::flag_wait("flag_freeway_canyon_right_runner");
  spawn_pos = utility::getStruct("virgo_spawn_pos", "targetname");

  if(!isDefined(spawn_pos)) {
    iprintln("<dev string:x45>");

    return;
  }

  scene_freeway_inverted_road_slide_down = utility::getStruct("scene_freeway_inverted_road_slide_down", "targetname");

  if(isDefined(scene_freeway_inverted_road_slide_down)) {
    ai_soldier = mp_agent::spawnnewagentaitype("sat_ob_enemy_basic_grunt_cradle_sg", spawn_pos.origin, spawn_pos.angles, "team_hundred_ninety");

    if(isDefined(ai_soldier)) {
      ai_soldier thread function_ebef1444ac9d69b9(scene_freeway_inverted_road_slide_down);
    } else {
      iprintln("<dev string:x6e>");
    }
  }

  scene_freeway_inverted_wall_run = utility::getStruct("scene_freeway_inverted_wall_run", "targetname");

  if(isDefined(scene_freeway_inverted_wall_run)) {
    ai_soldier = mp_agent::spawnnewagentaitype("sat_ob_enemy_basic_grunt_cradle_long", spawn_pos.origin, spawn_pos.angles, "team_hundred_ninety");

    if(isDefined(ai_soldier)) {
      ai_soldier thread function_118a4302df2afee3(scene_freeway_inverted_wall_run);
      return;
    }

    iprintln("<dev string:x92>");
  }
}

function function_ebef1444ac9d69b9(scene_struct) {
  self endon(#"death");
  level.var_128e185cc85df09d[level.var_128e185cc85df09d.size] = self;
  scene_struct scene::play(self);
  self.fixednode = 1;
  self.goalradius = 64;
  canyon_sniper_node = getnode("canyon_sniper_node", "targetname");
  self setgoalnode(canyon_sniper_node);
  var_def68e8d6c25ac6f = randomfloatrange(6, 9);
  wait var_def68e8d6c25ac6f;
  self.fixednode = 0;
  vols = getnoentvolumearray("canyon_front_vol", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_freeway_canyon_center");
  vols = getnoentvolumearray("canyon_mid_vol", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_mid_freeway_canyon");
  vols = getnoentvolumearray("canyon_end_vol", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_parkour_top");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_118a4302df2afee3(scene_struct) {
  self endon(#"death");
  level.var_128e185cc85df09d[level.var_128e185cc85df09d.size] = self;
  scene_struct scene::play(self);
  self.fixednode = 1;
  self.goalradius = 64;
  intro_canyon_smg_node = getnode("intro_canyon_smg_node", "targetname");
  self setgoalnode(intro_canyon_smg_node);
  var_def68e8d6c25ac6f = randomfloatrange(6, 9);
  wait var_def68e8d6c25ac6f;
  self.fixednode = 0;
  vols = getnoentvolumearray("canyon_front_vol", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_freeway_canyon_center");
  vols = getnoentvolumearray("canyon_mid_vol", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_mid_freeway_canyon");
  vols = getnoentvolumearray("canyon_end_vol", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_parkour_top");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_f8cb24976637b481(var_78f849f538f5d74) {
  self endon(#"death");
  level.var_128e185cc85df09d[level.var_128e185cc85df09d.size] = self;
  var_78f849f538f5d74 scene::play(self);
  self.fixednode = 1;
  self.goalradius = 64;
  trailer_climb_node = getnode("trailer_climb_node", "targetname");
  self setgoalnode(trailer_climb_node);
  var_def68e8d6c25ac6f = randomfloatrange(6, 9);
  wait var_def68e8d6c25ac6f;
  self.fixednode = 0;
  vols = getnoentvolumearray("canyon_front_vol", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_freeway_canyon_center");
  vols = getnoentvolumearray("canyon_mid_vol", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_mid_freeway_canyon");
  vols = getnoentvolumearray("canyon_end_vol", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_parkour_top");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_393a7d0c11925e37() {
  self endon(#"death");
  level.var_e40f5794a09373cc[level.var_e40f5794a09373cc.size] = self;
  level utility::flag_wait("flag_parkour_top");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_5f2cfa86aa72013d() {
  wait 2;
  level utility::flag_set("flag_end_canyon_reinforcement_vo");
  wait 4;
  level utility::flag_set("flag_reinforce_objective_vo");
}

function function_7ef4134cb3345bf8() {
  activity_instance = self;
  level utility::flag_wait("flag_mid_freeway_canyon");
  level thread function_5f2cfa86aa72013d();
  level.var_d70b474d1198931f = [];
  waitframe();
  end_canyon_rpg = ai_spawn_director::array_spawn_targetname("end_canyon_rpg");

  foreach(var_f2505e3ba69fca8c in end_canyon_rpg) {
    var_f2505e3ba69fca8c thread function_67ff42bc5d5f2603();
  }

  level thread function_198937e8a8cc8a69();
  level.ai_e_mid_freeway_reinforcements = ai_spawn_director::function_80502e55e6a8229a("ai_e_mid_freeway_reinforcements");
  function_ef57f478f96b050c(level.ai_e_mid_freeway_reinforcements, 1);
  activity_instance namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(level.ai_e_mid_freeway_reinforcements, &function_d91d65a661f842b2, activity_instance);
  ai_spawn_director::function_71b3c575c1426546(level.ai_e_mid_freeway_reinforcements, &function_a6eeedf439704a43);
  ai_spawn_director::function_a49c35b72d6b6fea(level.ai_e_mid_freeway_reinforcements, &function_4885b3e9b877cf39);
}

function function_198937e8a8cc8a69() {
  level utility::flag_wait("flag_start_canyon_flippers");
  end_canyon_spawners = ai_spawn_director::array_spawn_targetname("end_canyon_spawners");

  foreach(var_f2505e3ba69fca8c in end_canyon_spawners) {
    var_f2505e3ba69fca8c thread function_67ff42bc5d5f2603();
  }

  spawn_pos = utility::getStruct("virgo_spawn_pos", "targetname");
  scene_near_donna_sign_upside_down_flip = utility::getStruct("scene_near_donna_sign_upside_down_flip", "targetname");
  ai_soldier = mp_agent::spawnnewagentaitype("sat_ob_enemy_basic_grunt_cradle_short", spawn_pos.origin, spawn_pos.angles, "team_hundred_ninety");
  ai_soldier thread function_32fdffd9783f1799(scene_near_donna_sign_upside_down_flip);
  scene_near_donna_sign_upside_down_flip_02 = utility::getStruct("scene_near_donna_sign_upside_down_flip_02", "targetname");
  ai_soldier = mp_agent::spawnnewagentaitype("sat_ob_enemy_basic_grunt_cradle_long", spawn_pos.origin, spawn_pos.angles, "team_hundred_ninety");
  ai_soldier thread function_ecc444ab1c4f078a(scene_near_donna_sign_upside_down_flip_02);
}

function function_32fdffd9783f1799(scene_struct) {
  self endon(#"death");
  level.var_d70b474d1198931f[level.var_d70b474d1198931f.size] = self;
  scene_struct scene::play(self);
  donna_sign_01_node = getnode("donna_sign_01_node", "targetname");
  self setgoalnode(donna_sign_01_node);
  level utility::flag_wait("flag_parkour_top");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_ecc444ab1c4f078a(scene_struct) {
  self endon(#"death");
  level.var_d70b474d1198931f[level.var_d70b474d1198931f.size] = self;
  scene_struct scene::play(self);
  donna_sign_02_node = getnode("donna_sign_02_node", "targetname");
  self setgoalnode(donna_sign_02_node);
  level utility::flag_wait("flag_parkour_top");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_67ff42bc5d5f2603() {
  self endon(#"death");
  level.var_d70b474d1198931f[level.var_d70b474d1198931f.size] = self;
  level utility::flag_wait("flag_parkour_top");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_87286efee43be145(requestid, activity_instance, agent) {
  level utility::flag_set("flag_freeway_center_encounter_spawned");
}

function function_8d75e1d6bb72d8ff(requestid, instance, agent, ai_data) {
  agent endon(#"death");
  level.var_e40f5794a09373cc[level.var_e40f5794a09373cc.size] = agent;
  level utility::flag_wait("flag_parkour_top");

  if(isalive(agent)) {
    playFX(level._effect["enemy_death_cleanup"], agent.origin);
    agent agent_utils::despawnagent();
  }
}

function function_69b31332b9233ae4(requestid, activity_instance, agent) {
  level utility::flag_set("flag_mid_freeway_encounter_spawned");
}

function function_5d175d56719d5988(requestid, instance, agent, ai_data) {
  agent endon(#"death");
  level.var_128e185cc85df09d[level.var_128e185cc85df09d.size] = agent;
  var_def68e8d6c25ac6f = randomfloatrange(6, 9);
  wait var_def68e8d6c25ac6f;
  vols = getnoentvolumearray("canyon_front_vol", "targetname");
  agent setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_freeway_canyon_center");
  vols = getnoentvolumearray("canyon_mid_vol", "targetname");
  agent setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_mid_freeway_canyon");
  vols = getnoentvolumearray("canyon_end_vol", "targetname");
  agent setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_parkour_top");

  if(isalive(agent)) {
    playFX(level._effect["enemy_death_cleanup"], agent.origin);
    agent agent_utils::despawnagent();
  }
}

function function_a6eeedf439704a43(requestid, instance, agent, ai_data) {
  agent endon(#"death");
  level.var_d70b474d1198931f[level.var_d70b474d1198931f.size] = agent;
  var_def68e8d6c25ac6f = randomfloatrange(6, 9);
  wait var_def68e8d6c25ac6f;
  vols = getnoentvolumearray("canyon_end_vol", "targetname");
  agent setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_parkour_top");

  if(isalive(agent)) {
    playFX(level._effect["enemy_death_cleanup"], agent.origin);
    agent agent_utils::despawnagent();
  }
}

function function_d91d65a661f842b2(requestid, activity_instance, agent) {
  level utility::flag_set("flag_mid_freeway_reinforcements_spawned");
}

function function_4885b3e9b877cf39(requestid, userdata, var_ed6db8a39c3296d8) {
  iprintln("<dev string:xb8>");

  level utility::flag_set("mid_freeway_reinforcements_cleared");
  ai_spawn_director::function_c0dbeea93ba5e2fe(level.ai_e_mid_freeway_reinforcements);
}

function function_658c8f4b7dee3851() {
  level utility::flag_wait("flag_mid_freeway_canyon");
  scene_freeway_canyon_jetflyby = utility::getStruct("scene_freeway_canyon_jetflyby", "targetname");
  scene_freeway_canyon_jetflyby thread namespace_61df759ff4848e08::function_29164af2d4d89658();
  scene_freeway_canyon_jetflyby thread scene::play();
}