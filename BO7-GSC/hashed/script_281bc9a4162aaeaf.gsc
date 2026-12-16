/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_281bc9a4162aaeaf.gsc
**********************************************/

#using script_148f412c569f3293;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using script_34b50456e3922412;
#using script_55b30772fa27258;
#using script_636bd827a012af12;
#using script_6b10011ac07f7291;
#using script_6cb474d53fa1382c;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_e35ae375c4ce8957;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_28c84d1fcdd7736e", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LIBRA_NM_3";
  activity_common::registeractivitytype("OB_LIBRA_NM_3", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_NM_3", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_NM_3", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_NM_3", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_LIBRA_NM_3");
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
  if(isDefined(level.var_e04c0425c57a325)) {
    player ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_nm_mech", level.var_e04c0425c57a325);
  }
}

function function_d9aa246a2cd18b18() {}

function function_74558de0340b871() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.var_bd2748e149a8024b = self;
  level.var_d94a8b418a9c1345 = self;
  level.var_a84a0b127c7aae01 = "OB_LIBRA_NM_3";
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("struct_nm_boss_medkit", "flag_libra_nm_3_complete", 1);
  thread namespace_4759598db99787a0::function_265bd78c35b9b392();
  thread namespace_4759598db99787a0::function_265bd78c35b9b392("boss_teleport_trig_nm");
  level thread function_ad60ad0628a8500c("struct_nm_sentry_trap");
  level utility::flag_set("flag_turret_round");
  struct = utility::getStruct("struct_nm_3_crate", "targetname");

  if(struct) {
    namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(struct.origin, "super_mega_jump", "super_grappling_hook", #"tactical");
  }

  level._effect["enemy_vfx"] = loadfxasset("vfx_sat_wc_ai_cradle_spawn_burst_med_01");
  level._effect["generator_death"] = loadfxasset("vfx_sat_levels_wc_cradle_site_clean_blast");
  level._effect["harper_slam"] = loadfxasset("vfx_sat_wc_vgo_boss_hand_aoe_ring_01");
  thread namespace_4759598db99787a0::function_ae870145fa18889e();
  thread function_834c1eb82262ddc1();
  namespace_f2edc2f859db17b9::function_1f2648b3b22d9816(undefined, "nm_overlord_glich_start");
  thread function_4b74d0cb1824443e();
  function_f3df2664d7d1b2c2("struct_libra_nm_3", "struct_libra_nm_3_boss", 750, "sat_spawner_zombie_neptune_hvt_ob");
  level utility::flag_set("flag_libra_nm_3_complete");
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_f3df2664d7d1b2c2(var_fcb964ac6f23a112, var_e04c0425c57a325, radius, var_5e77624b2a04adb5) {
  namespace_f2edc2f859db17b9::function_dedbe8ae66600dd7("nm_overlord_boss_start", "nm_boss_start");
  self.var_9be376218db54aba = "sat_ob_objectivemarker_nm_big_boss";
  var_fcb964ac6f23a112 = utility::getStruct(var_fcb964ac6f23a112, "targetname");
  var_e04c0425c57a325 = utility::getStruct("struct_libra_nm_3_center", "targetname");
  level utility::flag_clear("nightmare_encouter_done");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_f401f4226f349fd");
  var_a688b480c07f60ae = 1;
  level.var_6e647fb3a5766b09 = var_a688b480c07f60ae;
  level.var_ff552d2355510bb7 = 0;
  wait 3;
  level.var_7175efea077d229 = 660;
  ob_story_mission_utils::function_52b66f28b690b7cd(level.var_7175efea077d229);
  level.var_90e34e8984e400ff = gettime();
  level thread namespace_f2edc2f859db17b9::function_87419a1eee31a836(level.var_7175efea077d229);
  level.var_6300fea966601734 = [8, 12, 16, 20];
  level.var_193d16d74af520ea = 0.5;
  function_a25acb62ddab20e2("nm_minion_zombie", 1);
  level.var_d94a8b418a9c1345 thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a("encounter_nm_3_boss", "flag_falkner_dead");
  level utility::flag_wait("flag_mech_death_0");

  foreach(player in level.players) {
    player ob_story_mission_utils::function_5a707116af438c92();
  }

  foreach(player in level.players) {
    if(player.var_d2cea803b83559dc) {
      player pushplayervector((0, 0, 0));
      player.var_d2cea803b83559dc = 0;
    }
  }

  level notify(#"hash_5fa4f4757407e27a");
  level utility::flag_set("flag_falkner_dead");
  level thread namespace_f2edc2f859db17b9::function_70467d6be224da52("nm_overlord_boss_dead");
  level notify(#"hash_64413f8853d99e37");
  level utility::flag_clear("nightmare_encouter_active");
  level utility::flag_set("nightmare_encouter_done");
  level notify(#"hash_aefc5c470125baf8");
  self.var_9be376218db54aba = undefined;
  namespace_f2edc2f859db17b9::function_8ceb8d68eef92e5c(undefined, "nm_boss_end");
}

function function_bdbd212a7cddc11a() {
  self endon(#"death");
}

function function_834c1eb82262ddc1() {
  activateworldevent("VFX_Libra_Boss_Arena_Ambient");
  var_9fa78644dbbd278a = getEnt("boss_rotator_1", #targetname);
  level.var_2fbbf8868ac8ced9 = var_9fa78644dbbd278a;
  var_a72175da8072b605 = utility::spawn_tag_origin(var_9fa78644dbbd278a.origin, var_9fa78644dbbd278a.angles);
  level thread namespace_e9f211e55bd34cf6::function_4f33c858a708f9d4("boss_vista_spinning_sphere", 1, 4, 5, 10, "script_noteworthy", "stage3_done", 1, 1);
  level.var_16bcb99dd9df160c = getEntArray("boss_floaties_outer", "targetname");

  foreach(Floater in level.var_16bcb99dd9df160c) {
    Floater linkTo(var_a72175da8072b605);
  }

  var_a72175da8072b605 thread namespace_4759598db99787a0::function_e5fb51e234237279((0, -90, 0), (0, 0, 32), 60, "stage1_done");
}

function function_4b74d0cb1824443e() {
  var_41e81b3f57664dac = utility::getStruct("mech_drop_spot", "targetname");
  mech_pos_1 = utility::getStructArray("mech_pos_1", "targetname");
  mech_pos_2 = utility::getStructArray("mech_pos_2", "targetname");
  var_dd96f6c8f7cc42e4 = arraycombine(mech_pos_1, mech_pos_2);
  self.var_9be376218db54aba = "sat_ob_objectivemarker_nm_big_boss";
  var_4a4f75fef51ead17 = 1;
  base = undefined;
  var_4d6f01b1013881f0 = namespace_49f5e05301c3fe38::function_6d64ceb4ab52eb6f(var_41e81b3f57664dac.origin, var_41e81b3f57664dac.angles, undefined, "rocket", 0);
  var_4d6f01b1013881f0.goalradius = 128;
  var_4d6f01b1013881f0.radius = 128;
  var_4d6f01b1013881f0 hudoutlineenable("outline_nodepth_red");
  var_4d6f01b1013881f0 aisetdesiredspeed(100);
  var_4d6f01b1013881f0.disabledstate = 1;
  var_4d6f01b1013881f0 thread function_8e542965c89f7248();
  level.var_341ab1da6c9f3837 = ob_story_mission_utils::function_804834359f20ef5a(var_4d6f01b1013881f0, 196);
  var_4d6f01b1013881f0 thread function_8bfde85e0340bd42(0);
  var_62c2572cbb9b7018 = utility::getStruct("igc_boss_phase1_end", "targetname");
  var_4d6f01b1013881f0 thread namespace_4759598db99787a0::function_95ebb5b311234fc8(var_dd96f6c8f7cc42e4[0].origin, base, self, "stage1_done", 0, var_62c2572cbb9b7018, 1, "sat_libra_debris_overlook_01", var_4a4f75fef51ead17);
  var_4d6f01b1013881f0 waittill(#"landed");
  level utility::flag_set("flag_mech_landed");
  var_4d6f01b1013881f0 thread namespace_4759598db99787a0::function_22aab5bb430883d9(self, "kill_mech1a");
}

function function_8bfde85e0340bd42(var_80eb65c29de32dad) {
  self waittill(#"disabled");
  level notify(#"hash_5fa4f4757407e27a");
  level utility::flag_set("flag_mech_death_" + var_80eb65c29de32dad);
  level.var_d94a8b418a9c1345 ob_story_mission_utils::function_356faab252b1720a(level.var_341ab1da6c9f3837);
  playFX(level._effect["generator_death"], self.origin);
  wait 2;
  namespace_49f5e05301c3fe38::function_c5e63fdb63bf7f14();
}

function function_ad60ad0628a8500c(var_dc6a4b4b351da087) {
  a_structs = utility::getStructArray(var_dc6a4b4b351da087, "targetname");

  foreach(struct in a_structs) {
    struct thread function_c6340715a5e5584f();
  }
}

function function_c6340715a5e5584f() {
  level endon(#"hash_23dc72c206f93882");

  while(true) {
    model = spawn("script_model", self.origin);
    model.angles = self.angles;
    model setModel(%"streak_t10_wm_sentry_turret");
    model hudoutlineenable("outline_nodepth_yellow");
    model setscriptablepartstate(#"visibility", #"show");
    org = anglesToForward(self.angles) * -24;
    spot = self.origin + org;
    interact = interaction::register_interact(spot + (0, 0, 40), 64, &function_f107a625c509549e, &"sat_ob_story_missions/interact_activate", undefined, undefined, undefined, "HINT_BUTTON");
    interact.var_555a947463e55350 = self;
    interact setuseholdduration(0);
    interact function_b7dbd12e52c5b2e1();
    interact makeunusable();

    if(isDefined(model)) {
      model delete();
    }

    interact delete();
    wait 45;
  }
}

function function_f107a625c509549e(var_9d64a5e2cee72c8f) {
  self notify(#"hash_24be2b2b63fc969d");
  self.var_555a947463e55350 namespace_f2edc2f859db17b9::function_bd6063946e66442c(var_9d64a5e2cee72c8f, 30);
}

function function_b7dbd12e52c5b2e1() {
  level endon(#"hash_23dc72c206f93882");
  self endon(#"hash_24be2b2b63fc969d");
  level utility::flag_wait("flag_disable_turret_interacts");
}

function function_d4e0cda657cc111c() {
  level endon(#"hash_3c3e1ed0939c3ded");
  self waittill(#"damage");
}

function function_8e542965c89f7248() {
  self endon(#"death");
  max_health = self.maxhealth;
  namespace_49f5e05301c3fe38::function_679bfd7407402152();
  namespace_49f5e05301c3fe38::function_2c974c80f565eb6a();
  namespace_49f5e05301c3fe38::function_d55b8791c0914326();

  while(self.health > max_health * 0.8) {
    waitframe();
  }

  namespace_4759598db99787a0::function_249fb430a585902();
  namespace_49f5e05301c3fe38::function_7ffb938bb92ed685();

  while(self.health > max_health * 0.6) {
    waitframe();
  }

  thread function_e91635720c6dde03();
  namespace_4759598db99787a0::function_9f96e43783063faa();
  namespace_49f5e05301c3fe38::function_9f8a59a3fc229213();
  namespace_49f5e05301c3fe38::function_f0adce0c92372126();

  while(self.health > max_health * 0.5) {
    waitframe();
  }

  namespace_49f5e05301c3fe38::function_f0adce0c92372126();

  while(self.health > max_health * 0.4) {
    waitframe();
  }

  namespace_4759598db99787a0::function_249fb430a585902();
  namespace_49f5e05301c3fe38::function_f0adce0c92372126();

  while(self.health > max_health * 0.3) {
    waitframe();
  }

  namespace_49f5e05301c3fe38::function_f0adce0c92372126();

  while(self.health > max_health * 0.2) {
    waitframe();
  }

  thread function_e91635720c6dde03();
  namespace_4759598db99787a0::function_9f96e43783063faa();
  namespace_49f5e05301c3fe38::function_f0adce0c92372126();

  while(self.health > max_health * 0.1) {
    waitframe();
  }

  namespace_49f5e05301c3fe38::function_f0adce0c92372126();
}

function function_e91635720c6dde03() {
  level utility::flag_set("flag_skip_slam_below_check");
  utility::waittill_any("jumpfinished", "landed");
  struct = utility::getStruct("struct_libra_nm_3_center", "targetname");
  level thread namespace_f2edc2f859db17b9::function_fa2a4a74d04185e(struct.origin);
}