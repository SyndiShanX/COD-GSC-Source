/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3ded71f6ad9bfc4b.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using scripts\mp\agents\agent_utils.gsc;
#using script_50fb9476adfdc82b;
#using script_636bd827a012af12;
#using script_6b84cb220281a6d3;
#using script_72c560c01b74f3db;
#using script_cea808c219d9690;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_virgo\mp_sat_ob_virgo_audio;
#using scripts\mp\mp_agent;

#namespace namespace_937f89a22c5b75f6;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_d205b23c2fe647c7", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_VIRGO_FREEWAY_INVERTED";
  activity_common::registeractivitytype("OB_VIRGO_FREEWAY_INVERTED", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_FREEWAY_INVERTED", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_FREEWAY_INVERTED", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_FREEWAY_INVERTED", 3, &function_d4acef179eb9f9b2);
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_8dcf78f0e9e551c6();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance function_982af0e6361ddd0f();
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_7b253d2a921e4cbd() {}

function function_8dcf78f0e9e551c6() {
  level thread namespace_61df759ff4848e08::function_4ec71c3da6905745();
}

function function_982af0e6361ddd0f() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  level thread ob_story_mission_utils::function_e6799e9a19df2365("struct_cache_broken_weaps");
  level thread ob_story_mission_utils::function_e6799e9a19df2365("struct_cache_inverted_equip");
  level thread utility::kill_exploder("fx_warp_01");
  level thread namespace_61df759ff4848e08::function_cc6d564ea2eb6880();
  level.var_7b7cec9f6144798d = "struct_waypoint_inverted_end";
  thread ob_story_mission_utils::function_56960723e6738b6c("OB_VIRGO_FREEWAY_INVERTED", level.var_7b7cec9f6144798d, undefined, "obj_waypoint_freeway_inverted_done");
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_weapon_la_inverted", undefined, 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("s_equip_la_inverted", undefined, 1);
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_weapon_la_sandwich", undefined, 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("s_equip_la_sandwich", undefined, 1);
  var_be29e02c9566cc99 = utility::getStruct("scene_intro_drone", "targetname");
  var_be29e02c9566cc99 thread namespace_61df759ff4848e08::function_29164af2d4d89658();
  var_be29e02c9566cc99 thread scene::play();
  level thread namespace_a445344683b95f2d::function_b2379f5001cd6ba1();
  thread function_19da74584aad3bd3();
  level thread utility::exploder("fx_freeway_inverted");
  level thread utility::exploder("fx_freeway_broken");
  namespace_61df759ff4848e08::function_92a18d0f692a346b("OB_VIRGO_FREEWAY_INVERTED");
  level utility::flag_wait("flag_virgo_freeway_inverted_done");
  activity_instance_common::endactivity(self, 1);
}

function function_19da74584aad3bd3() {
  activity_instance = self;
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_initial_ambush_front_fallback", "flag_initial_ambush_front_fallback");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_initial_ambush_fallback", "flag_initial_ambush_fallback");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_ambush_reinforcements_fallback", "flag_ambush_reinforcements_fallback");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_sandwich_fallback", "flag_sandwich_fallback");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_sandwich_reinforcements_fallback", "flag_sandwich_reinforcements_fallback");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_flipper_fallback", "flag_flipper_fallback");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_player_inverted_ambush_mid", "flag_player_inverted_ambush_mid");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_spawn_intro_upside_down", "flag_spawn_intro_upside_down");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_spawn_shield", "flag_spawn_shield");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_shield_enemies_fallback", "flag_shield_enemies_fallback");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_sandwich_flipper_01", "flag_sandwich_flipper_01");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_sandwich_flipper_02", "flag_sandwich_flipper_02");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_sandwich_rushers", "flag_sandwich_rushers");
  level.var_aa9beb68d0bc45f3 = [];
  waitframe();
  level thread namespace_2e934bd8682aa640::function_701a2990b0aa9a5e();
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_spawn_hill_enemies", "flag_spawn_hill_enemies");
  level utility::flag_wait("flag_spawn_hill_enemies");
  overlord::function_e155a19c69aed191(level.players);
  level thread namespace_61df759ff4848e08::function_fdd5b4c27ba17b79("light");
  activity_instance thread function_f6469e74efd6eb23();
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_player_inverted_freeway", "flag_player_at_inverted_ambush");
  level utility::flag_wait("flag_player_at_inverted_ambush");
  level thread function_45353df1bbcc32d6();
  activity_instance thread function_80d9fb9e499f9a65();
  level thread function_e8ba7e8e03f00c05();
  activity_instance thread function_4593973af730e84b();
  level utility::flag_wait("flag_player_inverted_ambush_mid");
  level utility::flag_set("flag_virgo_freeway_inverted_done");
}

function function_69c365cb8d45a9a2() {
  level utility::flag_wait("flag_sandwich_flipper_01");
  level thread OB_VIRGO_FREEWAY_BROKEN::function_ee4edeb1fbbfbb40();
}

function function_e8ba7e8e03f00c05() {
  level utility::flag_wait("flag_sandwich_rushers");
  intro_sandwich_bot_grunt = ai_spawn_director::array_spawn_targetname("intro_sandwich_bot_grunt");

  foreach(bot in intro_sandwich_bot_grunt) {
    bot thread function_96db7946374fa445();
  }

  if(level.players.size >= 3) {
    intro_sandwich_bot_grunt_coop = ai_spawn_director::array_spawn_targetname("intro_sandwich_bot_grunt_coop");

    foreach(var_c24cd99b365bc9b9 in intro_sandwich_bot_grunt_coop) {
      var_c24cd99b365bc9b9 thread function_96db7946374fa445();
    }

    intro_sandwich_bot_advanced_coop = ai_spawn_director::array_spawn_targetname("intro_sandwich_bot_advanced_coop");

    foreach(var_2374c7e659cd962 in intro_sandwich_bot_advanced_coop) {
      var_2374c7e659cd962 thread function_96db7946374fa445();
    }

    sandwich_intro_gdus_right = utility::getStruct("sandwich_intro_gdus_right", "targetname");
    sandwich_intro_gdus_left = utility::getStruct("sandwich_intro_gdus_left", "targetname");
    gdu_sandwich_soldier = utility::getStruct("gdu_sandwich_soldier", "targetname");
    level utility::flag_set("flag_spawn_shield_gdus");
  }

  level utility::flag_wait("flag_shield_enemies_fallback");
  mid_sandwich_bot_grunt = ai_spawn_director::array_spawn_targetname("mid_sandwich_bot_grunt");

  foreach(bot in mid_sandwich_bot_grunt) {
    bot thread function_3ad1e61fefb775a6();
  }
}

function function_3ad1e61fefb775a6() {
  self endon(#"death");
  level utility::flag_wait("flag_flipper_fallback");
  vols = getnoentvolumearray("vol_sandwich_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_parkour_top");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_4593973af730e84b() {
  level utility::flag_wait("flag_sandwich_fallback");
  end_sandwich_bot_grunt = ai_spawn_director::array_spawn_targetname("end_sandwich_bot_grunt");

  foreach(var_d07129103111ede6 in end_sandwich_bot_grunt) {
    var_d07129103111ede6 thread function_a210a8a13c1ab23a();
  }

  if(level.players.size >= 3) {
    end_sandwich_bot_advanced = ai_spawn_director::array_spawn_targetname("end_sandwich_bot_advanced");

    foreach(var_86a12dad5f7f6b1e in end_sandwich_bot_advanced) {
      var_86a12dad5f7f6b1e thread function_a210a8a13c1ab23a();
    }

    end_sandwich_gdus_right = utility::getStruct("end_sandwich_gdus_right", "targetname");
    end_sandwich_gdus_left = utility::getStruct("end_sandwich_gdus_left", "targetname");
    gdu_sandwich_soldier = utility::getStruct("gdu_sandwich_soldier", "targetname");
  }
}

function function_a210a8a13c1ab23a() {
  self endon(#"death");
  level utility::flag_wait("flag_parkour_top");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_50aebec0f2a4d12a() {
  level utility::flag_wait("flag_sandwich_rushers");
  sandwich_intro_rusher = ai_spawn_director::array_spawn_targetname("sandwich_intro_rusher");

  foreach(Rusher in sandwich_intro_rusher) {
    Rusher thread function_f72a3edc1122b048();
  }

  if(level.players.size >= 3) {
    sandwich_intro_shield_coop = ai_spawn_director::array_spawn_targetname("sandwich_intro_shield_coop");

    foreach(var_3297b086c7e477e8 in sandwich_intro_shield_coop) {
      var_3297b086c7e477e8 thread function_96db7946374fa445();
    }
  }
}

function function_f72a3edc1122b048() {
  self endon(#"death");
  level utility::flag_wait("flag_parkour_top");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_da1ab75f8cc9de97() {
  self endon(#"death");
  var_a9439a1368ba08a8 = getnode(self.target, "targetname");
  self setgoalnode(var_a9439a1368ba08a8);
  level utility::flag_wait("flag_shield_enemies_fallback");
  vols = getnoentvolumearray("vol_sandwich_front_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_sandwich_fallback");
  vols = getnoentvolumearray("vol_sandwich_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
}

function function_824bfd3930112559() {
  self endon(#"death");
  level utility::flag_wait("flag_player_at_inverted_ambush");
  vols = getnoentvolumearray("vol_hill_guys_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_initial_ambush_front_fallback");
  vols = getnoentvolumearray("vol_initial_ambush_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_initial_ambush_fallback");
  vols = getnoentvolumearray("vol_sandwich_front_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_ambush_reinforcements_fallback");
  vols = getnoentvolumearray("vol_sandwich_front_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_sandwich_fallback");
  vols = getnoentvolumearray("vol_sandwich_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_parkour_top");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_86bd4e28870ba0c() {
  self endon(#"death");
  level.var_aa9beb68d0bc45f3[level.var_aa9beb68d0bc45f3.size] = self;

  if(isDefined(self.target)) {
    var_a9439a1368ba08a8 = getnode(self.target, "targetname");
    self setgoalnode(var_a9439a1368ba08a8);
  }

  level utility::flag_wait("flag_player_at_inverted_ambush");
  vols = getnoentvolumearray("vol_hill_guys_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_initial_ambush_front_fallback");
  vols = getnoentvolumearray("vol_initial_ambush_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_initial_ambush_fallback");
  vols = getnoentvolumearray("vol_sandwich_front_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_ambush_reinforcements_fallback");
  vols = getnoentvolumearray("vol_sandwich_front_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_sandwich_fallback");
  vols = getnoentvolumearray("vol_sandwich_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_parkour_top");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_7cb9671179e4a7e5() {
  self endon(#"death");
  level utility::flag_wait("flag_parkour_top");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_f6469e74efd6eb23() {
  activity_instance = self;
  intro_hill_rusher = ai_spawn_director::array_spawn_targetname("intro_hill_rusher");

  foreach(intro_hill_rusher in intro_hill_rusher) {
    intro_hill_rusher thread function_7cb9671179e4a7e5();
  }

  if(level.players.size >= 3) {
    intro_hill_rusher_coop = ai_spawn_director::array_spawn_targetname("intro_hill_rusher_coop");

    foreach(intro_hill_rusher in intro_hill_rusher_coop) {
      intro_hill_rusher thread function_7cb9671179e4a7e5();
    }
  }

  wait 1;
  inverted_intro_hill_shooters = ai_spawn_director::array_spawn_targetname("inverted_intro_hill_shooters");

  foreach(var_3d8d6768971a4721 in inverted_intro_hill_shooters) {
    var_3d8d6768971a4721 thread function_824bfd3930112559();
  }

  if(level.players.size >= 3) {
    inverted_intro_hill_shooters_coop = ai_spawn_director::array_spawn_targetname("inverted_intro_hill_shooters_coop");

    foreach(var_3d8d6768971a4721 in inverted_intro_hill_shooters_coop) {
      var_3d8d6768971a4721 thread function_824bfd3930112559();
    }
  }

  level utility::flag_set("intro_player_reached_inverted");
}

function function_173c4fd4f2c53681(requestid, activity_instance, agent) {
  level utility::flag_set("flag_intro_hill_enemies_spawned");
}

function function_edbf7625c0130d48(requestid, instance, agent, ai_data) {
  agent endon(#"death");
  level utility::flag_wait("flag_initial_ambush_front_fallback");
  vols = getnoentvolumearray("vol_initial_ambush_fallback", "targetname");
  agent setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_initial_ambush_fallback");
  vols = getnoentvolumearray("vol_sandwich_front_fallback", "targetname");
  agent setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_ambush_reinforcements_fallback");
  vols = getnoentvolumearray("vol_sandwich_front_fallback", "targetname");
  agent setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_sandwich_fallback");
  vols = getnoentvolumearray("vol_sandwich_fallback", "targetname");
  agent setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_parkour_top");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_ff541ca22576a638(requestid, userdata, var_ed6db8a39c3296d8) {
  ai_spawn_director::function_c0dbeea93ba5e2fe(level.var_b49fa041d81a7f5c);
}

function function_80d9fb9e499f9a65() {
  activity_instance = self;
  level thread function_e84589d000cc9f55();
  inverted_intro_mid = ai_spawn_director::array_spawn_targetname("inverted_intro_mid");

  foreach(var_8ed150177c7f191 in inverted_intro_mid) {
    var_8ed150177c7f191 thread function_870906d6144e4fe9();
  }

  if(level.players.size >= 3) {
    inverted_intro_mid_coop = ai_spawn_director::array_spawn_targetname("inverted_intro_mid_coop");

    foreach(var_8ed150177c7f191 in inverted_intro_mid_coop) {
      var_8ed150177c7f191 thread function_af9a81716db3f71d();
    }
  }

  level.ai_e_initial_inverted_ambush = namespace_76de21d55cf80789::function_92b671064b0b1ce2("ai_e_initial_inverted_ambush", 1, 1, 1, 1);
  function_ef57f478f96b050c(level.ai_e_initial_inverted_ambush, 1);
  activity_instance namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(level.ai_e_initial_inverted_ambush, &function_25868bd81ab0210b, activity_instance);
  ai_spawn_director::function_71b3c575c1426546(level.ai_e_initial_inverted_ambush, &function_b9ad6cccb327b8c9);
  ai_spawn_director::function_a49c35b72d6b6fea(level.ai_e_initial_inverted_ambush, &function_91900602d83977ef);
  level utility::flag_wait("flag_initial_inverted_ambush_spawned");
}

function function_96db7946374fa445() {
  self endon(#"death");
  level utility::flag_wait("flag_ambush_reinforcements_fallback");
  vols = getnoentvolumearray("vol_sandwich_front_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_sandwich_fallback");
  vols = getnoentvolumearray("vol_sandwich_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_parkour_top");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_870906d6144e4fe9() {
  self endon(#"death");
  level.var_aa9beb68d0bc45f3[level.var_aa9beb68d0bc45f3.size] = self;
  level utility::flag_wait("flag_initial_ambush_front_fallback");
  vols = getnoentvolumearray("vol_sandwich_front_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_ambush_reinforcements_fallback");
  vols = getnoentvolumearray("vol_sandwich_front_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_sandwich_fallback");
  vols = getnoentvolumearray("vol_sandwich_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_parkour_top");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_af9a81716db3f71d() {
  self endon(#"death");
  level.var_aa9beb68d0bc45f3[level.var_aa9beb68d0bc45f3.size] = self;
  level utility::flag_wait("flag_shield_enemies_fallback");
  vols = getnoentvolumearray("vol_sandwich_front_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_sandwich_fallback");
  vols = getnoentvolumearray("vol_sandwich_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_parkour_top");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_e84589d000cc9f55() {
  level utility::flag_wait("flag_spawn_intro_upside_down");
  level thread namespace_61df759ff4848e08::function_fdd5b4c27ba17b79("light");
  scene_inverted_freeway_flip = utility::getStruct("scene_inverted_freeway_flip", "targetname");
  gdu_sandwich_03 = utility::getStruct("gdu_sandwich_03", "targetname");
  ai_soldier = mp_agent::spawnnewagentaitype("sat_ob_enemy_basic_grunt_cradle_long", gdu_sandwich_03.origin, gdu_sandwich_03.angles, "team_hundred_ninety");
  ai_soldier thread function_b37bcd9e188c2e90(scene_inverted_freeway_flip);
  scene_inverted_big_rig_flip = utility::getStruct("scene_inverted_big_rig_flip", "targetname");
  ai_soldier = mp_agent::spawnnewagentaitype("sat_ob_enemy_basic_grunt_cradle_short", gdu_sandwich_03.origin, gdu_sandwich_03.angles, "team_hundred_ninety");
  ai_soldier thread function_1c67b1ba4613aa92(scene_inverted_big_rig_flip);
  scene_inverted_freeway_flip_02 = utility::getStruct("scene_inverted_freeway_flip_02", "targetname");
  ai_soldier = mp_agent::spawnnewagentaitype("sat_ob_enemy_specialist_rusher_cradle_melee", gdu_sandwich_03.origin, gdu_sandwich_03.angles, "team_hundred_ninety");
  ai_soldier thread function_e92545b8c7555fc2();
  scene_inverted_freeway_flip_02 thread scene::play(ai_soldier);
}

function function_e92545b8c7555fc2() {
  self endon(#"death");
  level utility::flag_wait("flag_parkour_top");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_1c67b1ba4613aa92(scene_struct) {
  self endon(#"death");
  level.var_aa9beb68d0bc45f3[level.var_aa9beb68d0bc45f3.size] = self;
  scene_struct scene::play(self);
  self.fixednode = 1;
  self.goalradius = 64;
  var_a9439a1368ba08a8 = getnode("front_rig_node", "targetname");
  self setgoalnode(var_a9439a1368ba08a8);
  thread function_2fb010da63bf2e7e();
}

function function_b37bcd9e188c2e90(scene_struct) {
  self endon(#"death");
  level.var_aa9beb68d0bc45f3[level.var_aa9beb68d0bc45f3.size] = self;
  scene_struct scene::play(self);
  self.fixednode = 1;
  self.goalradius = 64;
  var_a9439a1368ba08a8 = getnode("node_side_storage_truck", "targetname");
  self setgoalnode(var_a9439a1368ba08a8);
  thread function_2fb010da63bf2e7e();
}

function function_2fb010da63bf2e7e() {
  self endon(#"death");
  level utility::flag_wait("flag_sandwich_rushers");
  self.fixednode = 0;
  vols = getnoentvolumearray("vol_initial_ambush_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_initial_ambush_fallback");
  vols = getnoentvolumearray("vol_sandwich_front_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_ambush_reinforcements_fallback");
  vols = getnoentvolumearray("vol_sandwich_front_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_sandwich_fallback");
  vols = getnoentvolumearray("vol_sandwich_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_parkour_top");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_f3c56aa2f3325de0() {
  level utility::flag_wait("flag_initial_ambush_fallback");
  activity_instance = self;
  level.var_3c5544165183f118 = [];
  waitframe();
  level thread function_b33b29ac4ad0172b();
  level utility::flag_wait("flag_sandwich_fallback");
  sandwich_freeway_enemies = ai_spawn_director::array_spawn_targetname("sandwich_freeway_enemies");

  foreach(var_abb391af4ecbf74 in sandwich_freeway_enemies) {
    var_abb391af4ecbf74 thread function_41470e0b3b192a6b();
  }

  if(level.players.size >= 3) {
    sandwich_freeway_enemies_coop = ai_spawn_director::array_spawn_targetname("sandwich_freeway_enemies_coop");

    foreach(var_abb391af4ecbf74 in sandwich_freeway_enemies_coop) {
      var_abb391af4ecbf74 thread function_41470e0b3b192a6b();
    }
  }
}

function function_b33b29ac4ad0172b() {
  level utility::flag_wait("flag_sandwich_flipper_01");
  gdu_sandwich_soldier = utility::getStruct("gdu_sandwich_soldier", "targetname");
  scene_sandwich_flip_to_cover = utility::getStruct("scene_sandwich_flip_to_cover", "targetname");
  ai_soldier = mp_agent::spawnnewagentaitype("sat_ob_enemy_basic_grunt_cradle_sg", gdu_sandwich_soldier.origin, gdu_sandwich_soldier.angles, "team_hundred_ninety");
  ai_soldier thread function_eadf985bfa2d4fd1(scene_sandwich_flip_to_cover);
  scene_left_sandwich_flip_to_cover = utility::getStruct("scene_left_sandwich_flip_to_cover", "targetname");
  ai_soldier = mp_agent::spawnnewagentaitype("sat_ob_enemy_basic_grunt_cradle_short", gdu_sandwich_soldier.origin, gdu_sandwich_soldier.angles, "team_hundred_ninety");
  ai_soldier thread function_69a19f3e2d599f2c(scene_left_sandwich_flip_to_cover);
  level utility::flag_wait("flag_sandwich_flipper_02");
  scene_sandwich_vehicle_jumpoff = utility::getStruct("scene_sandwich_vehicle_jumpoff", "targetname");
  ai_soldier = mp_agent::spawnnewagentaitype("sat_ob_enemy_basic_grunt_cradle_sg", scene_sandwich_vehicle_jumpoff.origin, scene_sandwich_vehicle_jumpoff.angles, "team_hundred_ninety");
  ai_soldier thread function_ccf38d9a07b51a87(scene_sandwich_vehicle_jumpoff);

  if(level.players.size >= 3) {
    sandwich_mid_enemies_coop = ai_spawn_director::array_spawn_targetname("sandwich_mid_enemies_coop");

    foreach(var_abb391af4ecbf74 in sandwich_mid_enemies_coop) {
      var_abb391af4ecbf74 thread function_c1f5f4862f0b1b55();
    }
  }
}

function function_c1f5f4862f0b1b55() {
  self endon(#"death");
  level utility::flag_wait("flag_sandwich_reinforcements_fallback");
  vols = getnoentvolumearray("vol_sandwich_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_parkour_top");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_eadf985bfa2d4fd1(scene_struct) {
  self endon(#"death");
  level.var_3c5544165183f118[level.var_3c5544165183f118.size] = self;
  scene_struct thread scene::play(self);
  var_a9439a1368ba08a8 = getnode("right_flipper_node", "targetname");
  self setgoalnode(var_a9439a1368ba08a8);
  level utility::flag_wait("flag_sandwich_flipper_02");
  vols = getnoentvolumearray("vol_sandwich_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_parkour_top");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_69a19f3e2d599f2c(scene_struct) {
  self endon(#"death");
  level.var_3c5544165183f118[level.var_3c5544165183f118.size] = self;
  scene_struct thread scene::play(self);
  var_a9439a1368ba08a8 = getnode("left_flipper_01_node", "targetname");
  self setgoalnode(var_a9439a1368ba08a8);
  level utility::flag_wait("flag_flipper_fallback");
  vols = getnoentvolumearray("vol_sandwich_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_parkour_top");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_ccf38d9a07b51a87(scene_struct) {
  self endon(#"death");
  level.var_3c5544165183f118[level.var_3c5544165183f118.size] = self;
  scene_struct scene::play(self);
  var_a9439a1368ba08a8 = getnode("flipper_02_node", "targetname");
  self setgoalnode(var_a9439a1368ba08a8);
  level utility::flag_wait("flag_flipper_fallback");
  vols = getnoentvolumearray("vol_sandwich_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_parkour_top");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_44cd75b83ac6ea6e() {
  self endon(#"death");
  gdu_sandwich_01 = utility::getStruct("gdu_sandwich_01", "targetname");
  gdu_sandwich_02 = utility::getStruct("gdu_sandwich_02", "targetname");
  level utility::flag_set("flag_sandwich_gdu_spawned");
  thread namespace_61df759ff4848e08::function_b231c81d76200f10(gdu_sandwich_01);

  if(level.players.size >= 3) {
    waitframe();
    thread namespace_61df759ff4848e08::function_b231c81d76200f10(gdu_sandwich_02);
  }

  level utility::flag_wait("flag_ambush_reinforcements_fallback");
  vols = getnoentvolumearray("vol_sandwich_front_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_sandwich_fallback");
  vols = getnoentvolumearray("vol_sandwich_fallback", "targetname");
  self setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_parkour_top");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_35c023db370c6168(requestid, activity_instance, agent) {
  level.var_aa9beb68d0bc45f3 = utility::array_removedead_or_dying(level.var_aa9beb68d0bc45f3);

  if(level.var_aa9beb68d0bc45f3.size < 3) {
    iprintlnbold("<dev string:x24>");

    level utility::flag_set("flag_initial_ambush_fallback");
  }

  if(level.var_aa9beb68d0bc45f3.size < 2) {
    iprintlnbold("<dev string:x47>");

    foreach(agent in level.var_aa9beb68d0bc45f3) {
      closest_player = function_47c86977a18df38b(level.players, agent.origin);

      if(closest_player.sessionstate == "playing") {
        agent setgoalentity(closest_player);
      }
    }
  }
}

function function_25868bd81ab0210b(requestid, activity_instance, agent) {
  level utility::flag_set("flag_initial_inverted_ambush_spawned");
}

function function_e327467a9386d1c1(requestid, activity_instance, agent) {
  level utility::flag_set("flag_inverted_ambush_reinforcements_spawned");
}

function function_b9ad6cccb327b8c9(requestid, instance, agent, ai_data) {
  agent endon(#"death");
  level.var_aa9beb68d0bc45f3[level.var_aa9beb68d0bc45f3.size] = agent;
  level utility::flag_wait("flag_initial_ambush_front_fallback");
  vols = getnoentvolumearray("vol_initial_ambush_fallback", "targetname");
  agent setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_initial_ambush_fallback");
  vols = getnoentvolumearray("vol_sandwich_front_fallback", "targetname");
  agent setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_ambush_reinforcements_fallback");
  vols = getnoentvolumearray("vol_sandwich_front_fallback", "targetname");
  agent setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_sandwich_fallback");
  vols = getnoentvolumearray("vol_sandwich_fallback", "targetname");
  agent setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_parkour_top");

  if(isalive(agent)) {
    playFX(level._effect["enemy_death_cleanup"], agent.origin);
    agent agent_utils::despawnagent();
  }
}

function function_91900602d83977ef(requestid, userdata, var_ed6db8a39c3296d8) {
  level utility::flag_set("inverted_ambush_cleared");
  level utility::flag_set("flag_spawn_intro_upside_down");
  ai_spawn_director::function_c0dbeea93ba5e2fe(level.ai_e_initial_inverted_ambush);
}

function function_b2421cfc9a464b0(requestid, instance, agent, ai_data) {
  agent endon(#"death");
  level.var_195f7abf215627c1[level.var_195f7abf215627c1.size] = agent;
  level utility::flag_wait("flag_ambush_reinforcements_fallback");
  vols = getnoentvolumearray("vol_sandwich_front_fallback", "targetname");
  agent setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_sandwich_fallback");
  vols = getnoentvolumearray("vol_sandwich_fallback", "targetname");
  agent setgoalvolumeauto(vols[0]);
}

function function_d6e78eac26d6af1a(requestid, userdata, var_ed6db8a39c3296d8) {
  iprintln("<dev string:x6c>");

  level utility::flag_set("inverted_ambush_reinforcements_cleared");
  ai_spawn_director::function_c0dbeea93ba5e2fe(level.var_da68cf0591089b8);
}

function function_41470e0b3b192a6b() {
  self endon(#"death");
  level.var_3c5544165183f118[level.var_3c5544165183f118.size] = self;
  level utility::flag_wait("flag_parkour_top");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_577a913f2380f51(requestid, userdata, var_ed6db8a39c3296d8) {
  iprintln("<dev string:x97>");

  level utility::flag_set("sandwich_freeway_cleared");
  ai_spawn_director::function_c0dbeea93ba5e2fe(level.var_bf7ff7867d10b9ce);
}

function function_577176c3edbf9f3a(requestid, activity_instance, agent) {
  level.var_3c5544165183f118 = utility::array_removedead_or_dying(level.var_3c5544165183f118);

  if(level.var_3c5544165183f118.size < 2) {
    iprintlnbold("<dev string:xb4>");

    level utility::flag_set("flag_sandwich_freeway_fallback");
  }
}

function function_72937d77272d9b11(requestid, activity_instance, agent) {
  level utility::flag_set("flag_sandwich_freeway_spawned");
}

function function_8d42747199c0913c(requestid, instance, agent, ai_data) {
  agent endon(#"death");
  level.var_bb0235421fe8a535[level.var_bb0235421fe8a535.size] = agent;
  level utility::flag_wait("flag_sandwich_reinforcements_fallback");
  vols = getnoentvolumearray("vol_sandwich_fallback", "targetname");
  agent setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_parkour_top");

  if(isalive(self)) {
    playFX(level._effect["enemy_death_cleanup"], self.origin);
    agent_utils::despawnagent();
  }
}

function function_d8f842d6b56f8cc6(requestid, userdata, var_ed6db8a39c3296d8) {
  iprintln("<dev string:x97>");

  level utility::flag_set("sandwich_freeway_cleared");
  ai_spawn_director::function_c0dbeea93ba5e2fe(level.var_bf7ff7867d10b9ce);
}

function function_612c190a7956be8f(requestid, activity_instance, agent) {
  level.var_bb0235421fe8a535 = utility::array_removedead_or_dying(level.var_bb0235421fe8a535);

  if(level.var_bb0235421fe8a535.size < 2) {
    iprintlnbold("<dev string:xd3>");

    level utility::flag_set("flag_sandwich_reinforcements_fallback");
  }
}

function function_562ec78092b926e8(requestid, activity_instance, agent) {
  level utility::flag_set("flag_sandwich_reinforcements_spawned");
}

function function_e580b9052da85295(requestid, activity_instance, agent) {
  level.var_195f7abf215627c1 = utility::array_removedead_or_dying(level.var_195f7abf215627c1);

  if(level.var_195f7abf215627c1.size < 1) {
    iprintlnbold("<dev string:x24>");

    level utility::flag_set("flag_initial_ambush_reinforcements_fallback");
  }
}

function function_fe81417cbc5cfa43(requestid, instance, agent, ai_data) {
  agent endon(#"death");
  level.var_52292e9ad96caf40[level.var_52292e9ad96caf40.size] = agent;
}

function function_33c79bdbcd3b6703(requestid, activity_instance, agent) {
  level utility::flag_set("flag_parkour_wall_encounter_spawned");
}

function function_5435107f5ae900df(requestid, activity_instance, agent) {
  level utility::flag_set("flag_parkour_wall_reinforcements_spawned");
}

function function_64f99afdab7aff39(requestid, userdata, var_ed6db8a39c3296d8) {
  iprintln("<dev string:xf9>");

  level utility::flag_set("parkour_wall_encounter_cleared");
  level utility::flag_set("flag_spawn_parkour_reinforcements");
  ai_spawn_director::function_c0dbeea93ba5e2fe(level.var_a0c14ec871a54030);
}

function function_c2e83d8efd6522bb(requestid, instance, agent, ai_data) {
  agent endon(#"death");
  level.var_282a56f35610b2aa[level.var_282a56f35610b2aa.size] = agent;
  level utility::flag_wait("flag_spawn_parkour_reinforcements");
  parkour_back_area = utility::getStruct("parkour_back_area", "targetname");
  agent setgoalpos(parkour_back_area.origin);
}

function function_8dfbc693a0e8ce7f(requestid, userdata, var_ed6db8a39c3296d8) {
  iprintln("<dev string:x11a>");

  level utility::flag_set("parkour_wall_reinforcements_cleared");
  ai_spawn_director::function_c0dbeea93ba5e2fe(level.var_3b8c6ac16b9f7b21);
}

function function_45353df1bbcc32d6() {
  scene_inverted_jet_flyby = utility::getStruct("scene_inverted_jet_flyby", "targetname");
  scene_inverted_jet_flyby thread scene::play();
}