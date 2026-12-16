/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1b62594ce3eadba7.gsc
**********************************************/

#using script_148f412c569f3293;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_34b50456e3922412;
#using script_40a898aee4e41369;
#using script_5560f3066718e34c;
#using script_636bd827a012af12;
#using script_6549c4611bbb9960;
#using script_66878054d141dbc0;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\hud_util;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\weapons;

#namespace namespace_e0a41e9d794eee41;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_697fc9ae55e36c95", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_VIRGO_NM_LA";
  activity_common::registeractivitytype("OB_VIRGO_NM_LA", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_NM_LA", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_NM_LA", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_NM_LA", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_VIRGO_NM_LA");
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
  utility::add_fx("escort_beam", "vfx_sat_saw_avalon_cradle_warp_portal_sky_beam");
  utility::add_fx("escort_zone", "vfx_sat_zm_weapons_fireworks_fire_wheel_yellow");
  utility::add_fx("laser_spawn_vfx", "vfx_sat_levels_wc_cradle_site_laser");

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

function player_setup(player) {}

function function_d9aa246a2cd18b18() {}

function function_283298f8179649fe() {
  if(!isDefined(level.audio)) {
    level.audio = spawnStruct();
  }

  level thread namespace_a350a26c6d662a6a::function_be0e9dd8c09bbe32();
}

function function_74558de0340b871() {
  level.activity_instance = self;
  level.var_bd2748e149a8024b = self;
  level.var_d94a8b418a9c1345 = self;
  level.var_a84a0b127c7aae01 = "OB_VIRGO_NM_LA";
  level.activity_instance endon(#"activity_ended");
  level.activity_instance endon(#"instance_destroyed");
  var_ddf418d05908b2d6 = utility::getStruct("nm_la_case", "targetname");

  if(isDefined(var_ddf418d05908b2d6)) {
    level thread namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(var_ddf418d05908b2d6.origin, "super_bubble_shield", "super_active_camo", #"default");
  }

  level thread ob_story_mission_utils::function_e6799e9a19df2365("nm_la_cache", %"ob_sat_items_equipment", 2);

  if(level.players.size > 2) {
    var_83fb2972126d7a2 = 2;
  }

  if(level.players.size <= 2) {
    var_83fb2972126d7a2 = 3;
  }

  level.activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("struct_nm_medkit_la", "flag_nm_barge_complete", 1, undefined, undefined, undefined, var_83fb2972126d7a2);
  bm_clip_virgo_hack = getEntArray("bm_clip_virgo_hack", "targetname");

  foreach(clip in bm_clip_virgo_hack) {
    if(isDefined(clip)) {
      clip delete();
    }
  }

  turret_structs = utility::getStructArray("struct_la_nm_turret", "targetname");

  foreach(struct in turret_structs) {
    struct thread namespace_f2edc2f859db17b9::function_9e34569a4d2ea550();
  }

  level.var_7970c2d7c1911118 = undefined;
  level thread namespace_b09cf1ccbf451c22::function_52f22472fd719fc9();
  function_283298f8179649fe();
  namespace_f2edc2f859db17b9::function_1f2648b3b22d9816(10, "nm_overlord_glich_start");
  function_a25acb62ddab20e2("nm_minion_guild", 1);
  namespace_b09cf1ccbf451c22::function_50fe26e6f8fbfc65("nightmare_la_circle_struct", "la_nm_activity", "nightmare_la_circle_struct", %"hash_3bf31c4ce3a42550");
  function_a25acb62ddab20e2("nm_minion_guild", 0);
  level thread function_33b5d41728f08de7();
  ob_gametype_story_mission::function_b69ee4ccc5e7a2ae("OB_VIRGO_NM_LA_BOSS");
  function_98274185e4d63290();
  level utility::flag_set("flag_bo2_intro_start");
  level notify(#"hash_23dc72c206f93882");
  namespace_f2edc2f859db17b9::function_84459efff01fab5f();
  var_5e77624b2a04adb5 = "sat_juggerbot";
  function_a25acb62ddab20e2("nm_minion_zombie", 1);
  level utility::flag_set("flag_enable_super_sprint");
  function_c433b9b0762a971b("s_rhino_freeway_boss", var_5e77624b2a04adb5, "la_nm_boss", undefined, %"hash_3bf3234ce3a43135");
  function_a25acb62ddab20e2("nm_minion_zombie", 0);
  level utility::flag_clear("flag_enable_super_sprint");
  level utility::flag_clear("flag_rhino_la_fight");
  namespace_f2edc2f859db17b9::nightmare_teleport("OB_VIRGO_NM_CARRIER");
  level utility::kill_exploder("fx_freeway_crashsite_bc");
  level utility::kill_exploder("fx_freeway_crashsite");
  level utility::kill_exploder("fx_drone_crash");
  level utility::kill_exploder("fx_freeway_intro");
  level thread namespace_f2edc2f859db17b9::function_5dd43e7cb0682d57("s_rhino_freeway_boss", "OB_VIRGO_NM_CARRIER");
  level utility::flag_set("flag_nm_la_complete");
  activity_instance_common::endactivity(level.activity_instance, 1);
}

function function_33b5d41728f08de7() {
  level utility::flag_wait("flag_bo2_intro_start");
  offset = (0, 0, -40);
  angle = (-90, 0, 0);
  tag_origin = utility::function_1808878d1c511ce8(level.var_30f1e47bbcbb1fd0.origin + offset);
  var_266e77e984cde083 = playFXOnTag(level._effect["blast_vfx"], tag_origin, "tag_origin");
  var_73ba4a5d351f5560 = playFXOnTag(level._effect["laser_spawn_vfx"], tag_origin, "tag_origin");
  playrumbleonposition("heavy_3s", tag_origin.origin);
  level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", 3, undefined, level.players, undefined, undefined, 1);
  wait 9.5;
  stopFXOnTag(level._effect["laser_spawn_vfx"], tag_origin, "tag_origin");
  level utility::flag_set("flag_bo2_intro_end");
}

function function_98274185e4d63290() {
  offset = (0, 0, -40);
  angle = (-90, 0, 0);
  nm_escort_beam = utility::getStruct("nm_escort_beam", "targetname");
  tag_origin = utility::function_1808878d1c511ce8(level.var_30f1e47bbcbb1fd0.origin + offset);
  level thread utility::play_sound_in_space("evt_rhino_delivered_beam_start", level.var_30f1e47bbcbb1fd0.origin);
  var_18a80f3b7e3c0f82 = level.var_30f1e47bbcbb1fd0.origin;

  if(isDefined(nm_escort_beam)) {
    var_18a80f3b7e3c0f82 = nm_escort_beam.origin;
  }

  level.var_8f0ebba0648d05c0 = utility::play_loopsound_in_space("evt_rhino_delivered_beam_lp", var_18a80f3b7e3c0f82);
  var_266e77e984cde083 = playFXOnTag(level._effect["blast_vfx"], tag_origin, "tag_origin");
  var_73ba4a5d351f5560 = playFXOnTag(level._effect["laser_spawn_vfx"], tag_origin, "tag_origin");
  playrumbleonposition("heavy_3s", tag_origin.origin);
  level utility::flag_set("flag_rhino_la_fight");
  level thread namespace_f2edc2f859db17b9::function_d0f6400ab7b0809e(ob_story_mission_utils::function_d1036f8fc4599286("OB_VIRGO_NM_LA_BOSS")[0].origin);
  level thread utility::exploder("fx_freeway_intro");
  wait 4;
  level thread function_6da6e364ec9c2654();
  level utility::flag_wait("flag_rhino_hack_sequence_done");
  stopFXOnTag(level._effect["laser_spawn_vfx"], tag_origin, "tag_origin");
  level notify(#"hash_88a5c9221727633d");
  level thread namespace_f2edc2f859db17b9::function_5dd43e7cb0682d57("nm_escort_beam", "OB_VIRGO_NM_LA_BOSS");
}

function function_6da6e364ec9c2654() {
  foreach(player in level.players) {
    player notify(#"hash_9c08d5f252cee90d");
    player val::set("nightmare_teleport", "allow_movement", 0);
    player val::set("nightmare_teleport", "allow_teleport", 0);
    player val::set("nightmare_teleport", "allow_gadgets", 0);
    player utility::delaythread(3, &val::reset_all, "nightmare_teleport");
    player giveandfireoffhand("sat_ob_activity_crash_site_blast_start");
    stun_duration = 1;
    player thread weapon_utility::cleanupconcussionstun(stun_duration);
    player thread shellshock_utility_cpmp::_shellshock(%"sat_ob_virgo_harper_slam", #"stun", stun_duration, 1, 500);
    level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", 5, undefined, player, undefined, undefined, 1);
    player playRumbleOnEntity("damage_heavy");
  }

  s_rhino_freeway_boss = utility::getStruct("s_rhino_freeway_boss", "targetname");
  var_caf65dc7e460dcf4 = level utility::function_1808878d1c511ce8(level.var_30f1e47bbcbb1fd0.origin, level.var_30f1e47bbcbb1fd0.angles);
  level.var_30f1e47bbcbb1fd0 linkTo(var_caf65dc7e460dcf4);
  var_caf65dc7e460dcf4 moveTo(s_rhino_freeway_boss.origin, 0.1);
  var_caf65dc7e460dcf4 rotateTo(s_rhino_freeway_boss.angles, 0.1);
  var_caf65dc7e460dcf4 waittill(#"movedone");
  level.var_30f1e47bbcbb1fd0 unlink();
  var_caf65dc7e460dcf4 delete();
  level thread namespace_f2edc2f859db17b9::function_b2df4178a4626376();

  foreach(player in level.players) {
    player thread hud_util::fade_out(0.5, "white");
  }

  waitframe();
  coop::teleport_players(level.players, ob_story_mission_utils::function_d1036f8fc4599286("OB_VIRGO_NM_LA_BOSS"));
  waitframe();

  if(isDefined(level.var_8f0ebba0648d05c0)) {
    level.var_8f0ebba0648d05c0 stoploopsound("evt_rhino_delivered_beam_lp");
    level.var_8f0ebba0648d05c0 delete();
    level.var_8f0ebba0648d05c0 = undefined;
  }

  foreach(player in level.players) {
    player thread hud_util::fade_in(1.5, "white");
  }

  var_a22196dca7497c96 = level.var_30f1e47bbcbb1fd0.origin;

  if(isDefined(s_rhino_freeway_boss)) {
    var_a22196dca7497c96 = s_rhino_freeway_boss.origin;
  }

  level thread utility::play_sound_in_space("evt_rhino_delivered_beam_start_post_teleport", var_a22196dca7497c96);
  level utility::flag_set("flag_rhino_hack_sequence_done");
}

function function_c433b9b0762a971b(var_e04c0425c57a325, var_5e77624b2a04adb5, var_b17f6dae1a6fddcc, var_1cd67039bb7e233d, var_fe1f2d43c5caacde) {
  namespace_f2edc2f859db17b9::function_dedbe8ae66600dd7("nm_overlord_boss_start", "nm_miniboss_start");
  var_e04c0425c57a325 = utility::getStructArray(var_e04c0425c57a325, "targetname");
  level utility::flag_clear("nightmare_encouter_done");
  level.var_a84a0b127c7aae01 = "OB_VIRGO_FREEWAY_INTRO";
  obj = var_fe1f2d43c5caacde ?? % "hash_58ceb76ce380e3be";
  ob_story_mission_utils::function_689502f655e7322f(obj);
  var_3cfb25919f56dcd1 = namespace_f2edc2f859db17b9::function_3fc7f1f10018b737(360);
  ob_story_mission_utils::function_52b66f28b690b7cd(var_3cfb25919f56dcd1);
  level thread namespace_f2edc2f859db17b9::function_87419a1eee31a836(var_3cfb25919f56dcd1);
  level utility::flag_set("flag_knockback_blast");
  waitframe();
  level utility::flag_wait("flag_bo2_intro_end");
  setDvar(@ "hash_2db5ff8c06e69c1c", 1);
  team = "team_hundred_ninety";
  spawn_pos = getclosestpointonnavmesh(var_e04c0425c57a325[0].origin);
  playFX(level._effect["enemy_vfx"], spawn_pos + (0, 0, 32));
  level.var_30f1e47bbcbb1fd0 namespace_b09cf1ccbf451c22::function_ad41d76868b38c32();
  var_147e7301976db302 = 1.5 + level.players.size * 0.4;
  level.var_30f1e47bbcbb1fd0.var_be5ccf6d16f6b59e = 1;
  level.var_30f1e47bbcbb1fd0 namespace_f2edc2f859db17b9::function_d2101c607d6cab99(var_147e7301976db302);
  level.var_30f1e47bbcbb1fd0 namespace_f2edc2f859db17b9::function_a60cd6315c37bac1();
  level.var_30f1e47bbcbb1fd0 thread function_ef8376fa8b1b615e();
  level.var_30f1e47bbcbb1fd0.team = team;
  level.var_30f1e47bbcbb1fd0 hudoutlineenable("outline_nodepth_red");
  level.var_30f1e47bbcbb1fd0.ignoreall = 0;
  level.var_30f1e47bbcbb1fd0.ignoreme = 0;
  level.var_30f1e47bbcbb1fd0.var_b65c21b6930b6109 = 0;
  level.var_30f1e47bbcbb1fd0 setCanDamage(1);
  thread namespace_f2edc2f859db17b9::function_71a629495c527f04(level.var_30f1e47bbcbb1fd0);
  level utility::flag_set("nightmare_encouter_active");
  level.var_30f1e47bbcbb1fd0.dontmelee = 0;
  level.var_30f1e47bbcbb1fd0 setgoalpos(level.var_30f1e47bbcbb1fd0.origin, 2048);
  level.var_e95a3fefc2986a9f = getnoentvolumearray("escort_robot_fight_vol", #targetname)[0];
  level.var_6300fea966601734 = [3, 6, 9, 12];
  level.var_193d16d74af520ea = 1.75;
  thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a(var_b17f6dae1a6fddcc, "nightmare_encouter_done");
  level.var_30f1e47bbcbb1fd0 waittill(#"death");
  level notify(#"hash_64413f8853d99e37");
  level notify(#"hash_aefc5c470125baf8");
  level utility::flag_clear("nightmare_encouter_active");
  level utility::flag_set("nightmare_encouter_done");
  level utility::flag_clear("flag_knockback_blast");
  level notify(#"stop_circle");
  level.var_e95a3fefc2986a9f = undefined;
  self.var_9be376218db54aba = undefined;
  namespace_f2edc2f859db17b9::function_8ceb8d68eef92e5c("nm_overlord_boss_dead");
}

function function_a2665f69ff4662ac(struct) {
  utility::add_fx("spawn_smoke", "vfx_sat_equip_smoke");
  offset = (0, 0, 0);
  tag = utility::function_1808878d1c511ce8(struct.origin + offset, struct.angles);
  playFXOnTag(level._effect["spawn_smoke"], tag, "tag_origin");
  wait 5;
  stopFXOnTag(level._effect["spawn_smoke"], tag, "tag_origin");
  tag delete();
}

function function_d148906ebe3558fd() {
  self endon(#"death");
  thread weapons::watchgrenadeusage();

  if(getdvarint(@ "hash_2db5ff8c06e69c1c", 0)) {
    var_eb265edf2e5f93f5 = namespace_b09cf1ccbf451c22::function_69961ef34cea929();
    return;
  }

  thread namespace_b09cf1ccbf451c22::function_c62751ce9b00d732();
}

function function_ef8376fa8b1b615e() {
  self endon(#"death");
  max_health = self.health;

  while(self.health > max_health * 0.8) {
    waitframe();
  }

  iprintln("<dev string:x24>");

  setDvar(@ "hash_2db5ff8c06e69c1c", 0);
  function_1aa6757af3ea23a2();
  thread function_d148906ebe3558fd();

  while(self.health > max_health * 0.5) {
    waitframe();
  }

  iprintln("<dev string:x32>");

  setDvar(@ "hash_2db5ff8c06e69c1c", 1);
  function_1aa6757af3ea23a2();
  thread function_d148906ebe3558fd();

  while(self.health > max_health * 0.2) {
    waitframe();
  }

  iprintln("<dev string:x40>");

  setDvar(@ "hash_2db5ff8c06e69c1c", 0);
  function_1aa6757af3ea23a2();
  thread function_d148906ebe3558fd();
}

function function_1aa6757af3ea23a2(var_772501ce9a0c24da = 2) {
  level notify(#"stop_scripted_shield");
  self endon(#"death");
  struct = spawnStruct();
  struct.origin = self.origin;
  struct.angles = self.angles;
  var_a805fb57e117365 = struct.origin;
  var_3f889b1942191f4e = utility::spawn_model("eqp_sat_wm_bubble_shield_razor", var_a805fb57e117365, struct.angles);
  var_3f889b1942191f4e setscriptablepartstate(#"visibility", #"show");
  var_3f889b1942191f4e setscriptablepartstate(#"active", #"active");
  childthread utility::delete_on_death(var_3f889b1942191f4e);
  level.activity_instance thread namespace_f2edc2f859db17b9::bubble_shield(var_3f889b1942191f4e, level.var_30f1e47bbcbb1fd0);
  struct thread scene::play(self, "enter", "scene_sat_nm_rhino_stunned");
  wait var_772501ce9a0c24da;
  struct scene::play(self, "exit", "scene_sat_nm_rhino_stunned");
}