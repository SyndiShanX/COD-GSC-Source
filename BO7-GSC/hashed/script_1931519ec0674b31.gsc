/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1931519ec0674b31.gsc
**********************************************/

#using script_148f412c569f3293;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2ac9beb1e2a3768f;
#using script_34b50456e3922412;
#using script_38d332e857e7a312;
#using scripts\mp\agents\agent_utils.gsc;
#using script_636bd827a012af12;
#using script_6cb474d53fa1382c;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\chyron;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\mp_agent;

#namespace namespace_e35ae575c4ce8dbd;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_28c84b1fcdd77008", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LIBRA_NM_1";
  activity_common::registeractivitytype("OB_LIBRA_NM_1", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_NM_1", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_NM_1", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_NM_1", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_LIBRA_NM_1");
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
  if(isDefined(level.var_d084144714e08adc)) {
    player ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_nm_rhino", level.var_d084144714e08adc);
  }
}

function function_d9aa246a2cd18b18() {}

function function_74558de0340b871() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.var_bd2748e149a8024b = self;
  level.var_d94a8b418a9c1345 = self;
  level.var_a84a0b127c7aae01 = "OB_LIBRA_NM_1";
  thread namespace_f2edc2f859db17b9::function_fa12be8cccf8e03();
  chyron::function_d41002779543c80e(undefined, 0.01, 0.01);
  level._effect["enemy_vfx"] = loadfxasset("vfx_sat_wc_ai_cradle_spawn_burst_med_01");
  level._effect["mech_repulsor"] = loadfxasset("vfx_sat_wc_libra_mech_repulsor_aoe");
  level._effect["blast_vfx"] = loadfxasset("vfx_sat_levels_wc_cradle_site_clean_blast");
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("struct_nm_storage_medkit", "flag_libra_nm_1_complete", 1);
  thread namespace_e9f211e55bd34cf6::function_3404036aa1432445("storage_side_door", 1, 1, 1);
  thread namespace_e9f211e55bd34cf6::function_3404036aa1432445("storage_door_trig", 1, 1, 1);
  thread function_b13946401774bfab();
  thread function_5d0c10362a91cd63();
  level thread namespace_e9f5d4f831b290e0::function_a8a5021af4501af4();
  struct = utility::getStruct("struct_nm_1_crate", "targetname");

  if(struct) {
    namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(struct.origin, "super_mega_jump", "super_grappling_hook", #"tactical");
  }

  namespace_f2edc2f859db17b9::function_1f2648b3b22d9816(undefined, "nm_overlord_glich_start");
  function_f3df2664d7d1b2c2("struct_libra_nm_1_boss", "sat_juggerbot_ob_boss_nm");
  level utility::flag_set("flag_libra_nm_1_complete");
  namespace_f2edc2f859db17b9::nightmare_teleport("OB_LIBRA_NM_2");
  level thread namespace_f2edc2f859db17b9::function_5dd43e7cb0682d57("struct_libra_nm_1", "OB_LIBRA_NM_2");
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_5d0c10362a91cd63() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  level endon(#"robotic_lines_disabled");

  while(!isDefined(level.var_75dacee2337798ec) || !isDefined(level.var_af192118978d72d9)) {
    if(utility::flag("flag_libra_nm_1_complete")) {
      return;
    }

    wait 0.1;
  }

  hatch01_top = level.var_75dacee2337798ec scene::get_entity("hatch01_top");
  hatch02_top = level.var_75dacee2337798ec scene::get_entity("hatch02_top");
  hatch05_top = level.var_af192118978d72d9 scene::get_entity("hatch05_top");
  hatch06_top = level.var_af192118978d72d9 scene::get_entity("hatch06_top");
  var_c147c0866d927874 = [hatch01_top, hatch02_top, hatch05_top, hatch06_top];

  foreach(hatch in var_c147c0866d927874) {
    if(isDefined(hatch)) {
      hatch thread function_c0c2af185ac0bf20();
    }
  }
}

function function_c0c2af185ac0bf20() {
  hatch = self;
  hatch endon(#"death");
  level endon(#"robotic_lines_disabled");

  if(!isDefined(hatch.var_2529d7bfd355abb6)) {
    hatch.var_2529d7bfd355abb6 = hatch.origin[2];
  }

  while(!utility::flag("flag_libra_nm_1_complete")) {
    var_c6bd56b98387437a = isDefined(hatch.origin) && hatch.origin[2] > hatch.var_2529d7bfd355abb6 + 2;

    if(var_c6bd56b98387437a && !isDefined(hatch.var_7c346c3f3aa0cd5c)) {
      hatch.var_7c346c3f3aa0cd5c = snd::play("amb_force_field_libra_nm_lp", hatch);
    } else if(!var_c6bd56b98387437a && isDefined(hatch.var_7c346c3f3aa0cd5c)) {
      snd::stop(hatch.var_7c346c3f3aa0cd5c);
      hatch.var_7c346c3f3aa0cd5c = undefined;
    }

    wait 0.1;
  }

  if(isDefined(hatch.var_7c346c3f3aa0cd5c)) {
    snd::stop(hatch.var_7c346c3f3aa0cd5c);
    hatch.var_7c346c3f3aa0cd5c = undefined;
  }
}

function function_b13946401774bfab() {
  level thread function_3d8c9ad8020377e4();
}

function function_3d8c9ad8020377e4() {
  var_b83408a8e677cd36 = utility::getStruct("storage_central_waypoint_org", "targetname");
  var_51f08a36cd5b6b89 = (852, -1927, 1528);

  if(isDefined(var_b83408a8e677cd36)) {
    var_51f08a36cd5b6b89 = var_b83408a8e677cd36.origin;
  }

  level.var_65dd22b708485692 = snd::play("amb_quad_3d_libra_storage_lr", var_51f08a36cd5b6b89);
  level utility::flag_wait("flag_libra_nm_1_complete");

  if(isDefined(level.var_65dd22b708485692)) {
    snd::stop(level.var_65dd22b708485692);
    level.var_65dd22b708485692 = undefined;
  }
}

function function_f3df2664d7d1b2c2(var_e04c0425c57a325, var_5e77624b2a04adb5 = "sat_spawner_zombie_disciple_skoll_ob_falkner") {
  namespace_f2edc2f859db17b9::function_dedbe8ae66600dd7("nm_overlord_boss_start", "nm_boss_start");
  self.var_9be376218db54aba = "sat_ob_objectivemarker_nm_big_boss";
  var_e04c0425c57a325 = utility::getStructArray(var_e04c0425c57a325, "targetname");
  var_e04c0425c57a325 = arrayrandomize(var_e04c0425c57a325);
  level utility::flag_clear("nightmare_encouter_done");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_f401d4226f34697");
  var_a688b480c07f60ae = 1;
  level.var_6e647fb3a5766b09 = var_a688b480c07f60ae;
  level.var_ff552d2355510bb7 = 0;
  wait 1;
  level.var_1cc11b93738dabe2 = 600;
  ob_story_mission_utils::function_52b66f28b690b7cd(level.var_1cc11b93738dabe2);
  level.var_b9a5fbbbf37cf791 = gettime();
  level thread namespace_f2edc2f859db17b9::function_87419a1eee31a836(level.var_1cc11b93738dabe2);
  level.var_6300fea966601734 = [7, 10, 13, 16];
  level.var_193d16d74af520ea = 0.5;
  function_a25acb62ddab20e2("nm_minion_zombie", 1);
  playFX(level._effect["enemy_vfx"], var_e04c0425c57a325[0].origin);
  boss = mp_agent::spawnnewagentaitype(var_5e77624b2a04adb5, var_e04c0425c57a325[0].origin, var_e04c0425c57a325[0].angles, "team_two_hundred");
  level utility::flag_set("flag_skip_rozar_death");
  level.boss_teleport_structs = utility::getStructArray("boss_teleport_structs", "script_noteworthy");
  level.bubble_shield_teleport_structs = utility::getStructArray("bubble_shield_teleport_structs", "script_noteworthy");
  level.boss_mega_jump_structs = utility::getStructArray("boss_mega_jump_structs", "script_noteworthy");
  level.boss_block_traversal_structs = utility::getStructArray("boss_block_traversal_structs", "script_noteworthy");
  level utility::flag_set("nightmare_encouter_active");
  level.var_d2d29b8720a0b949 = boss;
  level.var_d2d29b8720a0b949.var_24954f14e27b448d = 0;
  level.var_d2d29b8720a0b949 function_80120331d88aecc();
  level.var_d2d29b8720a0b949.var_4bca89197422bf85 = 1;
  level.var_d2d29b8720a0b949.var_1b5e87bd56ab3e6b = 0.01;
  level.var_d2d29b8720a0b949 agent_utils::function_1874e18b42e6d814(&function_d1ff3946eb35e51);
  waitframe();
  level.var_d2d29b8720a0b949 thread namespace_f2edc2f859db17b9::function_b83d12f9d8a34899(level.var_d2d29b8720a0b949.health, level.var_d2d29b8720a0b949.maxhealth, "ob_boss_nm_rhino");
  level.var_d2d29b8720a0b949 thread function_e2edcb5c57b30538();
  level.var_323d82dda284b04f = ob_story_mission_utils::function_804834359f20ef5a(level.var_d2d29b8720a0b949);
  function_2b8e3d3ae2a6414a(level.var_323d82dda284b04f, 0);
  boss waittill(#"death");
  playFX(level._effect["blast_vfx"], boss.origin);

  if(isDefined(level.var_323d82dda284b04f)) {
    ob_story_mission_utils::function_356faab252b1720a(level.var_323d82dda284b04f);
  }

  level thread function_aba2686729407f26();
  level utility::flag_set("flag_nm_1_boss_dead");
  level notify(#"hash_64413f8853d99e37");
  level utility::flag_clear("nightmare_encouter_active");
  level utility::flag_set("nightmare_encouter_done");
  level notify(#"hash_aefc5c470125baf8");
  level utility::flag_clear("flag_shard_round");
  level utility::flag_set("flag_shard_event_done");
  level utility::flag_set("flag_boss_stage_1");
  level utility::flag_set("flag_boss_stage_2");
  level utility::flag_set("flag_boss_stage_3");
  level notify(#"hash_295cbb891b4afb5d");

  foreach(player in level.players) {
    player notify(#"stop_shard_hint");
  }

  self.var_9be376218db54aba = undefined;
  wait 4;
  namespace_f2edc2f859db17b9::function_8ceb8d68eef92e5c("nm_overlord_boss_dead", "nm_boss_end");
}

function function_d1ff3946eb35e51(dmg_struct) {
  if(self.var_d1ff3946eb35e51) {
    return -2;
  }

  return clamp(dmg_struct.idamage, 0, int(self.maxhealth * 0.01));
}

function function_b3cfd5e956f6b49c(var_76c036f3ce39e20c) {
  self endon(#"death");

  foreach(player in level.players) {
    if(var_76c036f3ce39e20c) {
      player ob_story_mission_utils::function_c3ec2281422ef667();
    } else {
      player thread ob_story_mission_utils::function_8461cd72518a3a5b();
    }

    player ob_story_mission_utils::function_e231206f1628d4c6(1, self.health, self.max_health);
  }
}

function function_80120331d88aecc() {
  base_health = 600000;
  new_health = base_health;

  if(level.players.size) {
    new_health = base_health * level.players.size;
  }

  new_health = int(new_health);
  self.maxhealth = new_health;
  self.health = self.maxhealth;
  mp_agent::set_agent_health(new_health);
}

function function_117a81f4b3ee159a() {
  utility::add_fx("shard_vfx", "vfx_sat_wc_gameplay_nightmare_shards_01");
  utility::add_fx("score_vfx", "vfx_sat_zm_weapons_fireworks_burst_ch_yellow");
  utility::add_fx("deposit_zone", "vfx_sat_zm_weapons_fireworks_fire_wheel_yellow");
  utility::add_fx("deposit_beam", "vfx_sat_saw_avalon_cradle_warp_portal_sky_beam");
  level notify(#"hash_d8beacc10da6a7ee");
  level utility::flag_clear("flag_shard_event_done");
  level.var_539d3054debcb785 = 1;
  level.var_2e07a4798d97c706 = 0;
  level.var_99f5df355fd6eae7 = 0;
  level.var_1ef1f0ffc84a0e17 = 0;
  level utility::flag_set("flag_shard_round");
  level.var_1849a8df916fb57e = "snipe";
  level.var_21dad968d4c9653e = level.players.size * 4;
  wait 3;
  level.var_d94a8b418a9c1345 ob_story_mission_utils::function_689502f655e7322f(%"hash_5d38ac682f61924f");
  current_time = gettime();
  duration = abs(current_time - level.var_b9a5fbbbf37cf791);
  var_31688a0f3073df86 = int(duration / 1000);
  time_remaining = abs(level.var_1cc11b93738dabe2 - var_31688a0f3073df86);
  level.var_d94a8b418a9c1345 ob_story_mission_utils::function_52b66f28b690b7cd(time_remaining);
  namespace_f2edc2f859db17b9::function_dedbe8ae66600dd7("nm_overlord_shard_start", "nm_shard_start");
  level.var_bd2748e149a8024b ob_story_mission_utils::function_315d79883d962ba7(0, level.var_21dad968d4c9653e);
  thread namespace_f2edc2f859db17b9::function_30533bd3780661e4("struct_libra_nm_1", "stop_dropoff_1");

  while(level.var_1ef1f0ffc84a0e17 < level.var_21dad968d4c9653e) {
    waitframe();
  }

  level thread function_63ce9f1b8e59c0d();
  level.var_bd2748e149a8024b ob_story_mission_utils::function_315d79883d962ba7(0, 0);
  level utility::flag_set("flag_shard_event_done");
  level utility::flag_clear("flag_shard_round");
  level notify(#"hash_295cbb891b4afb5d");

  foreach(player in level.players) {
    player notify(#"stop_shard_hint");
  }

  if(isarray(level.var_3da29412e8cac16a)) {
    for(i = 0; i < level.var_3da29412e8cac16a.size; i++) {
      level.var_3da29412e8cac16a[i] setscriptablepartstate("chevron", "off");
    }
  }
}

function function_63ce9f1b8e59c0d() {
  level endon(#"hash_aefc5c470125baf8");
  level endon(#"hash_d8beacc10da6a7ee");
  wait 4;
  namespace_f2edc2f859db17b9::function_dedbe8ae66600dd7("nm_overlord_boss_start", "nm_boss_vulnerable");
}

function function_e2edcb5c57b30538() {
  self endon(#"death");
  max_health = self.health;
  level.var_d94a8b418a9c1345 thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a("encounter_nm_1_boss", "flag_boss_stage_1");

  while(self.health > max_health * 0.75) {
    waitframe();
  }

  level utility::flag_set("flag_boss_stage_1");
  wait 2;
  level.var_d94a8b418a9c1345 thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a("encounter_nm_1_boss_1", "flag_boss_stage_2");
  function_77b69729b53156a6();

  while(self.health > max_health * 0.5) {
    waitframe();
  }

  level utility::flag_set("flag_boss_stage_2");
  wait 2;
  level.var_d94a8b418a9c1345 thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a("encounter_nm_1_boss_2", "flag_boss_stage_3");
  function_77b69729b53156a6();

  while(self.health > max_health * 0.25) {
    waitframe();
  }

  level utility::flag_set("flag_boss_stage_3");
  wait 2;
  level.var_d94a8b418a9c1345 thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a("encounter_nm_1_boss_3", "flag_nm_1_boss_dead");
  function_77b69729b53156a6();
}

function function_77b69729b53156a6() {
  self endon(#"death");
  playFX(level._effect["mech_repulsor"], self.origin + (0, 0, 50));
  self.var_d1ff3946eb35e51 = 1;
  childthread function_b3cfd5e956f6b49c(1);
  level thread namespace_f2edc2f859db17b9::function_3b33d641fd3a8730(self, 5, 8);
  function_117a81f4b3ee159a();
  level.var_d94a8b418a9c1345 ob_story_mission_utils::function_689502f655e7322f(%"hash_f401d4226f34697");
  current_time = gettime();
  duration = abs(current_time - level.var_b9a5fbbbf37cf791);
  var_31688a0f3073df86 = int(duration / 1000);
  time_remaining = abs(level.var_1cc11b93738dabe2 - var_31688a0f3073df86);
  level.var_d94a8b418a9c1345 ob_story_mission_utils::function_52b66f28b690b7cd(time_remaining);
  playFX(level._effect["mech_repulsor"], self.origin + (0, 0, 50));
  level thread namespace_f2edc2f859db17b9::function_3b33d641fd3a8730(self, 5, 8);
  self.var_d1ff3946eb35e51 = 0;
  childthread function_b3cfd5e956f6b49c(0);
}

function function_43d1d75cc52622cf(value) {
  level.var_d2d29b8720a0b949 endon(#"death");
  max_health = level.var_d2d29b8720a0b949.maxhealth;

  while(level.var_d2d29b8720a0b949.health > max_health * value) {
    waitframe();
  }

  level thread namespace_f2edc2f859db17b9::function_3b33d641fd3a8730(level.var_d2d29b8720a0b949, 1);
}

function function_aba2686729407f26() {
  foreach(player in level.players) {
    if(player utility::ent_flag("flag_fail_shock_challenge")) {
      return;
    }
  }

  level callback::callback(#"hash_8d02a676820106cb", {
    #players: level.players
  });
}