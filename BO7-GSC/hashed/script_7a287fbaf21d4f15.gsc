/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7a287fbaf21d4f15.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using script_3256648b54dbcce4;
#using script_331ef457bc246ab7;
#using script_48ec1199d1f8943d;
#using script_636bd827a012af12;
#using script_6ef673782c2e5904;
#using script_cdd5dd8acedd45f;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_aries\mp_sat_ob_aries_audio;

#namespace namespace_c8335fe106fcaba1;

function private autoexec __init__system__() {
  system::register(#"hash_95521fe86627d178", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_ARIES_NIGHTMARE_MAZE";
  activity_common::registeractivitytype("OB_ARIES_NIGHTMARE_MAZE", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_ARIES_NIGHTMARE_MAZE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_ARIES_NIGHTMARE_MAZE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_ARIES_NIGHTMARE_MAZE", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_ARIES_NIGHTMARE_MAZE");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_b083f084ad02b2a0();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance function_d843727135f66c39();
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
    activity_instance thread function_1cdbd14d0ec84257(player);
  }
}

function function_b083f084ad02b2a0() {
  activity_instance = self;
  namespace_abece581d00acbd4::function_e6f9ca6684759ebe("p2_spawn_closet", "p2_fake_floor", "ob_sat_items_enemy_zombie_aries_spawn_closet");
  level thread namespace_828503b7950aaa5d::function_bbd9c28acb804ec6();
  activity_instance thread function_6b0bf2c067a8ec19();
  level thread namespace_a7ec45bcd7d54d98::function_ffb71d4b2d613b41("flag_aries_nightmare_maze_catchup_complete", 1);
  level thread function_98f6f620d6add9a7();
}

function function_d843727135f66c39() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance thread namespace_828503b7950aaa5d::function_cba1beed79eedbcd();
  level thread namespace_828503b7950aaa5d::function_bbd9c28acb804ec6();
  level thread namespace_828503b7950aaa5d::function_aa46fed9c0298214();
  level.var_99a3d450e437f397 = 0;
  level thread function_2b49858e55179ad9();

  if(level.is_squad_size_small) {
    level.var_5e0f2305516ac075 = 1;
  } else {
    level.var_5e0f2305516ac075 = 2;
  }

  activity_instance thread function_eafddaaa69540e10();
  activity_instance thread function_f3efa8322d969135();
  activity_instance thread function_cd2aad025da7476();
  activity_instance thread function_76c1da0fecd56d1("sbm_tunnel_3_nav_cutter", "flag_aries_nightmare_maze_tomb_left_entered");
  activity_instance thread function_76c1da0fecd56d1("sbm_tunnel_6_nav_cutter", "flag_aries_nightmare_maze_tomb_right_entered");
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("str_maze_weapon", "flag_aries_nightmare_maze_catchup_complete", 1);
  activity_instance thread ob_story_mission_utils::function_e6799e9a19df2365("str_maze_weapon_cache_a", %"hash_43f0ed9b2eb8b832", 2);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("str_maze_lethal", "flag_aries_nightmare_maze_catchup_complete", 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("str_maze_tactical", "flag_aries_nightmare_maze_catchup_complete", 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("str_crypt_right_tactical", "flag_aries_nightmare_maze_catchup_complete", 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("str_crypt_right_lethal", "flag_aries_nightmare_maze_catchup_complete", 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("str_crypt_left_tactical", "flag_aries_nightmare_maze_catchup_complete", 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("str_crypt_left_lethal", "flag_aries_nightmare_maze_catchup_complete", 1);
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("str_crypt_right_weapon", "flag_aries_nightmare_maze_catchup_complete", 1, undefined, undefined, undefined, 3);
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("str_crypt_left_weapon", "flag_aries_nightmare_maze_catchup_complete", 1, undefined, undefined, undefined, 3);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("str_equipment_maze_selfrez", "flag_aries_nightmare_maze_catchup_complete", 1, undefined, undefined, 1, 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("str_maze_transition_lethal", "flag_aries_nightmare_maze_catchup_complete", 1);
  activity_instance thread function_6b0bf2c067a8ec19();
  activity_instance thread namespace_828503b7950aaa5d::function_d092342c9ead418d("e_nmr_maze_weakpoint_1", "flag_aries_nightmare_maze_tomb_right_entered", "weak_point_flower_vine_01", "vines_1", "vine_door_1", "flag_weakpoint_maze_01_complete");
  activity_instance thread function_ca6c0d0645ad74c9("flag_weakpoint_maze_01_complete", "e_nmr_maze_weakpoint_1_door");
  activity_instance thread namespace_828503b7950aaa5d::function_d092342c9ead418d("e_nmr_maze_weakpoint_2", "flag_aries_nightmare_maze_tomb_left_entered", "weak_point_flower_vine_02", "vines_2", "vine_door_2", "flag_weakpoint_maze_02_complete");
  activity_instance thread function_ca6c0d0645ad74c9("flag_weakpoint_maze_02_complete", "e_nmr_maze_weakpoint_2_door");
  activity_instance thread function_b3426ac06801eba7();
  level thread namespace_f5fc7cc26a37fd25::function_8c0738b67a9c7cf4();
  activity_instance thread function_41000370a6110d46();
  level thread namespace_7d9329bd579b518e::function_3ecb014591099be8();
  activity_instance thread function_123a86d525bb2888("vol_maze_tunnel_left_a", "trig_maze_tunnel_left_a", "flag_aries_nightmare_maze_tomb_left_entered", "flag_nm_maze_tunnel_1_triggered");
  activity_instance thread function_123a86d525bb2888("vol_maze_tunnel_left_b", "trig_maze_tunnel_left_b", "flag_aries_nightmare_maze_tomb_left_entered", "flag_nm_maze_tunnel_2_triggered");
  activity_instance thread function_123a86d525bb2888("vol_maze_tunnel_mid_a", "trig_maze_tunnel_mid_a", "flag_aries_nightmare_maze_tomb_left_entered", "flag_nm_maze_tunnel_3_triggered");
  activity_instance thread function_123a86d525bb2888("vol_maze_tunnel_mid_b", "trig_maze_tunnel_mid_b", "flag_aries_nightmare_maze_tomb_right_entered", "flag_nm_maze_tunnel_4_triggered");
  activity_instance thread function_123a86d525bb2888("vol_maze_tunnel_right_a", "trig_maze_tunnel_right_a", "flag_aries_nightmare_maze_tomb_right_entered", "flag_nm_maze_tunnel_5_triggered");
  activity_instance thread function_123a86d525bb2888("vol_maze_tunnel_right_b", "trig_maze_tunnel_right_b", "flag_aries_nightmare_maze_tomb_right_entered", "flag_nm_maze_tunnel_6_triggered");
  activity_instance thread function_583adc115a9c3bd4();
  activity_instance thread function_5d256f5bebee7d4b();
  activity_instance thread function_45ac32efd7792f5d();
  activity_instance thread function_8c54ccc8d6bd27a7();
  activity_instance thread namespace_828503b7950aaa5d::function_1b7a841bdb83fe4f("vfx_maze_transition_waterfall", "trig_bp_vfx_damage_tower_lvl0_a2", "flag_weakpoint_maze_all_complete", "flag_aries_nightmare_crashsite_catchup_complete");
  activity_instance thread namespace_828503b7950aaa5d::function_2aa782e2f16bd276("scn_maze_crypt_zmb_caught");
  activity_instance thread namespace_828503b7950aaa5d::function_2aa782e2f16bd276("scn_maze_crypt_zmb_crushed");
  var_10d4b2d079c425e5 = "vol_tower_barge_scene";
  var_fc9b6c8958151c5c = ai_spawn_director::function_80502e55e6a8229a(var_10d4b2d079c425e5);
  function_ef57f478f96b050c(var_fc9b6c8958151c5c, 1);
  ai_spawn_director::add_callback("OnSpawned", var_fc9b6c8958151c5c, &function_620d3ee2c6a39a5a);
  level thread function_6c00552e8f3750ea();
  level.var_8a09e86f6cea0eed = getEnt("sbm_player_coll_transition", #targetname);
  level.var_8a09e86f6cea0eed connectpaths();
  level.var_8a09e86f6cea0eed notsolid();
  var_501bab5f902ac716 = getnoentvolumearray("trig_maze_final_stretch", #targetname);
  var_501bab5f902ac716[0] waittill(#"trigger", player);
  activity_instance thread ob_story_mission_utils::function_e6799e9a19df2365("str_tower_weapon_cache_a", %"hash_43f0ec9b2eb8b67f", 2);
  activity_instance thread ob_story_mission_utils::function_e6799e9a19df2365("str_tower_weapon_cache_b", %"hash_43f0ee9b2eb8b9e5", 2);
  var_8a433f3735c6cb2c = getEntArray("sm_barge_spawnpoint", #targetname);
  var_301166e291628db3 = getEnt("sm_barge_spawnpoint_roof", #targetname);

  foreach(ent in var_8a433f3735c6cb2c) {
    ent hide();
  }

  var_301166e291628db3 hide();
  var_a7e856ed95484187 = getnoentvolumearray("trig_maze_final_trasition", #targetname);
  var_a7e856ed95484187[0] waittill(#"trigger", player);
  utility::flag_set("flag_aries_nightmare_maze_complete");
}

function function_6b0bf2c067a8ec19() {
  activity_instance = self;
  var_992d4e41399d10ef = utility::getStruct("s_ability_case_maze", "targetname");

  if(isDefined(var_992d4e41399d10ef)) {
    if(!isDefined(var_992d4e41399d10ef.angles)) {
      var_992d4e41399d10ef.angles = (0, 0, 0);
    }

    var_29c7d047c0b75485 = {
      #delay: 2, #endon_string: undefined, #var_a9496e34ebda5db: &"sat_ob/hint_crash_cart_gamepad", #var_b53628100ef29954: &"sat_ob/hint_crash_cart_kbm", #var_6b5540ee0d534b31: "hint_crash_cart", #equipment_ref: "super_survival_life_drain"};
    activity_instance thread ob_story_mission_utils::function_516cfe2bb1eed11f(var_992d4e41399d10ef.origin, "super_survival_life_drain", undefined, "default", var_992d4e41399d10ef.angles, undefined, var_29c7d047c0b75485);
  }
}

function function_de1e14b42d86e3b1(player) {
  self makeunusable();
  utility::flag_set("flg_nmr_woods_memory_1_starting");
  namespace_d11629872d017c15::function_1479818cb43ea632();
  utility::flag_set("flg_nmr_woods_memory_1_complete");
}

function function_1cdbd14d0ec84257(player) {
  activity_instance = self;

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    player ob_story_mission_utils::function_2383fc8bfc3074d2();
    player ob_story_mission_utils::function_288fdad79fa2a11();
  }
}

function function_45ac32efd7792f5d() {
  utility::flag_wait_any("flag_weakpoint_maze_01_complete", "flag_weakpoint_maze_02_complete");
  utility::flag_set("flag_weakpoint_maze_all_complete");
}

function function_f342b3fcd37f6bfc() {}

function function_bbef8e1239ac81a(var_8d34a7629cdeac14) {
  a_ents = [];

  foreach(var_215b31ffda04019b in var_8d34a7629cdeac14) {
    var_a7e6444c15149c13 = getEnt(var_215b31ffda04019b, #targetname);
    a_ents[a_ents.size] = var_a7e6444c15149c13;
  }

  return a_ents;
}

function function_daed65b8fa01f78a(var_d45a3687adea438e) {
  foreach(ent in var_d45a3687adea438e) {
    if(isDefined(ent)) {
      ent delete();
    }
  }
}

function function_b3426ac06801eba7() {
  container_left_1 = getEnt("sm_maze_reveal_p4", #targetname);
  container_left_2 = getEnt("sm_maze_reveal_p5", #targetname);
  container_left_3 = getEnt("sm_maze_reveal_p1", #targetname);
  container_down_left_1 = getEnt("sm_maze_reveal_p6", #targetname);
  container_down_left_2 = getEnt("sm_maze_reveal_p2", #targetname);
  container_down_left_3 = getEnt("sm_maze_reveal_p3", #targetname);
  container_down_right_1 = getEnt("sm_maze_reveal_p9", #targetname);
  container_down_right_2 = getEnt("sm_maze_reveal_p10", #targetname);
  container_down_right_3 = getEnt("sm_maze_reveal_p7", #targetname);
  container_right_1 = getEnt("sm_maze_reveal_p8", #targetname);
  container_right_2 = getEnt("sm_maze_reveal_p12", #targetname);
  var_adc082f2adf43dcb = [container_left_1, container_left_2, container_left_3, container_down_left_1, container_down_left_2, container_down_left_3, container_down_right_1, container_down_right_2, container_down_right_3, container_right_1, container_right_2];
  animnode = utility::getStruct("sat_cin_ari_nightmare_maze", "targetname");
  animnode thread namespace_828503b7950aaa5d::function_46ea5163d8f3c881("nmr_corridor_containers_rumble_01");
  animnode scene::play(var_adc082f2adf43dcb, "transition");
  var_8a09e86f6cea0eed = getEnt("sbm_maze_reveal_collision", #targetname);
  var_8a09e86f6cea0eed delete();
  utility::flag_set("flag_aries_nightmare_maze_corridor_complete");
  utility::flag_wait("flag_aries_nightmare_tower_complete");
  function_daed65b8fa01f78a(var_adc082f2adf43dcb);
  var_adc082f2adf43dcb = undefined;
}

function function_db085d7682362d92() {
  var_8d34a7629cdeac14 = ["sbm_maze_wall_transition_c_l3", "sbm_maze_wall_transition_c_r1", "sbm_maze_wall_transition_c_l1", "sbm_maze_wall_transition_c_r2", "sbm_maze_wall_transition_c_r3", "sbm_maze_wall_transition_c_l2"];
  var_229f893769258ac7 = function_bbef8e1239ac81a(var_8d34a7629cdeac14);
  waitframe();
  namespace_828503b7950aaa5d::function_2ad4d6454b67c8a8(var_229f893769258ac7, 0.5);
  utility::flag_wait("flag_aries_nightmare_tower_complete");
  function_daed65b8fa01f78a(var_229f893769258ac7);
  var_8d34a7629cdeac14 = undefined;
  var_229f893769258ac7 = undefined;
}

function function_39cd51e70ff41760() {}

function function_33c5d646b9cd4113(var_e0990bde390f1dcf, var_cdb665c03b873a33) {
  var_6459f2190896044a = getaicount();

  while(var_6459f2190896044a >= var_e0990bde390f1dcf) {
    var_6459f2190896044a = getaicount();
    wait 0.5;
    wait 0.5;
  }

  if(isDefined(var_cdb665c03b873a33)) {
    utility::flag_set(var_cdb665c03b873a33);
  }
}

function function_84b40b0c39f50af5() {
  iprintlnbold("<dev string:x24>");

  var_f873ec447c4ef099 = getEnt("spawn_closet_maze_b_1", #targetname);
  waitframe();
  utility::flag_wait("flag_aries_nightmare_tower_complete");
  function_daed65b8fa01f78a([var_f873ec447c4ef099]);
}

function function_123a86d525bb2888(encounter, var_c49627f23aef248d, var_a42669f433875e47, var_fe7eeb40f68320ca) {
  level endon(var_a42669f433875e47);
  level endon(var_fe7eeb40f68320ca);
  level endon(#"flag_aries_nightmare_maze_catchup_complete");
  var_f9e16e9a4c63fe39 = getnoentvolumearray(var_c49627f23aef248d, #targetname);
  var_f9e16e9a4c63fe39[0] waittill(#"trigger");
  waitframe();
  var_b7cf517faab82e9c = namespace_76de21d55cf80789::function_92b671064b0b1ce2(encounter, 1, 1, 1, 1);
  namespace_76de21d55cf80789::function_52d1342183200a8f(var_b7cf517faab82e9c, &function_a6a0c565b37c6275);
}

function function_76c1da0fecd56d1(var_e5f91a361676e242, var_51ddb6db28b5f0e7) {
  level endon(#"flag_aries_nightmare_tower_catchup_complete");
  var_dd243999c083f148 = getEnt(var_e5f91a361676e242, #targetname);

  if(isDefined(var_dd243999c083f148)) {
    var_dd243999c083f148 disconnectPaths();
    utility::flag_wait(var_51ddb6db28b5f0e7);
    var_dd243999c083f148 connectpaths();
    var_dd243999c083f148 delete();
  }
}

function function_583adc115a9c3bd4() {
  level endon(#"flag_aries_nightmare_maze_catchup_complete");
  activity_instance = self;
  var_f9e16e9a4c63fe39 = getnoentvolumearray("trig_enc_maze_tomb_right", #targetname);
  var_f9e16e9a4c63fe39[0] waittill(#"trigger");
  level utility::flag_set("flag_aries_nightmare_maze_tomb_right_entered");
  level thread function_791e838f77242652("e_nmr_maze_weakpoint_1", "flag_weakpoint_maze_01_complete", undefined, var_f9e16e9a4c63fe39[0]);
  var_f873ec447c4ef099 = getEnt("spawn_closet_crypt_right_1", #targetname);
  var_f873e9447c4eea00 = getEnt("spawn_closet_crypt_right_2", #targetname);
  var_f873ea447c4eec33 = getEnt("spawn_closet_crypt_right_3", #targetname);
  var_f873ef447c4ef732 = getEnt("spawn_closet_crypt_right_4", #targetname);
  var_f2cabbb4c8ca83d9 = randomfloatrange(1, 3);

  if(level.playercount > 2 || !level.is_squad_size_small) {
    if(utility::cointoss()) {
      var_f873ec447c4ef099 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_right_1", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 4, 20, undefined, undefined, 0);
      wait var_f2cabbb4c8ca83d9;
      var_f873ea447c4eec33 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_right_3", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 4, 20, undefined, undefined, 0);
      thread function_33c5d646b9cd4113(8, "flag_aries_nightmare_tomb_right_combat_a_count_hit");
      utility::flag_wait_or_timeout("flag_aries_nightmare_tomb_right_combat_a_count_hit", 8);

      if(utility::cointoss()) {
        var_f873e9447c4eea00 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_right_2", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 4, 20, undefined, undefined, 0);
      } else {
        var_f873ef447c4ef732 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_right_4", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 4, 20, undefined, undefined, 0);
      }
    } else {
      var_f873e9447c4eea00 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_right_2", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 4, 20, undefined, undefined, 0);
      wait var_f2cabbb4c8ca83d9;
      var_f873ef447c4ef732 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_right_4", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 4, 20, undefined, undefined, 0);
      thread function_33c5d646b9cd4113(8, "flag_aries_nightmare_tomb_right_combat_a_count_hit");
      utility::flag_wait_or_timeout("flag_aries_nightmare_tomb_right_combat_a_count_hit", 8);

      if(utility::cointoss()) {
        var_f873ec447c4ef099 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_right_1", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 4, 20, undefined, undefined, 0);
      } else {
        var_f873ea447c4eec33 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_right_3", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 4, 20, undefined, undefined, 0);
      }
    }

    return;
  }

  if(utility::cointoss()) {
    var_f873ec447c4ef099 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_right_1", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 2, 20, undefined, undefined, 0);
    wait var_f2cabbb4c8ca83d9;
    var_f873ea447c4eec33 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_right_3", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 2, 20, undefined, undefined, 0);
    thread function_33c5d646b9cd4113(6, "flag_aries_nightmare_tomb_right_combat_a_count_hit");
    utility::flag_wait_or_timeout("flag_aries_nightmare_tomb_right_combat_a_count_hit", 8);

    if(utility::cointoss()) {
      var_f873e9447c4eea00 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_right_2", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 2, 20, undefined, undefined, 0);
    } else {
      var_f873ef447c4ef732 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_right_4", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 2, 20, undefined, undefined, 0);
    }

    return;
  }

  var_f873e9447c4eea00 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_right_2", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 2, 20, undefined, undefined, 0);
  wait var_f2cabbb4c8ca83d9;
  var_f873ef447c4ef732 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_right_4", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 2, 20, undefined, undefined, 0);
  thread function_33c5d646b9cd4113(6, "flag_aries_nightmare_tomb_right_combat_a_count_hit");
  utility::flag_wait_or_timeout("flag_aries_nightmare_tomb_right_combat_a_count_hit", 8);

  if(utility::cointoss()) {
    var_f873ec447c4ef099 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_right_1", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 2, 20, undefined, undefined, 0);
    return;
  }

  var_f873ea447c4eec33 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_right_3", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 2, 20, undefined, undefined, 0);
}

function function_5d256f5bebee7d4b() {
  level endon(#"flag_aries_nightmare_maze_catchup_complete");
  activity_instance = self;
  var_f9e16e9a4c63fe39 = getnoentvolumearray("trig_enc_maze_tomb_left", #targetname);
  var_f9e16e9a4c63fe39[0] waittill(#"trigger");
  level utility::flag_set("flag_aries_nightmare_maze_tomb_left_entered");
  level thread function_791e838f77242652("e_nmr_maze_weakpoint_2", "flag_weakpoint_maze_02_complete", undefined, var_f9e16e9a4c63fe39[0]);
  var_f873ec447c4ef099 = getEnt("spawn_closet_crypt_left_1", #targetname);
  var_f873e9447c4eea00 = getEnt("spawn_closet_crypt_left_2", #targetname);
  var_f873ea447c4eec33 = getEnt("spawn_closet_crypt_left_3", #targetname);
  var_f873ef447c4ef732 = getEnt("spawn_closet_crypt_left_4", #targetname);
  var_f2cabbb4c8ca83d9 = randomfloatrange(1, 3);

  if(level.playercount > 2 || !level.is_squad_size_small) {
    if(utility::cointoss()) {
      var_f873ec447c4ef099 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_left_1", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 4, 20, undefined, undefined, 0);
      wait var_f2cabbb4c8ca83d9;
      var_f873ea447c4eec33 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_left_3", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 4, 20, undefined, undefined, 0);
      thread function_33c5d646b9cd4113(8, "flag_aries_nightmare_tomb_left_combat_a_count_hit");
      utility::flag_wait_or_timeout("flag_aries_nightmare_tomb_left_combat_a_count_hit", 8);

      if(utility::cointoss()) {
        var_f873e9447c4eea00 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_left_2", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 4, 20, undefined, undefined, 0);
      } else {
        var_f873ef447c4ef732 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_left_4", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 4, 20, undefined, undefined, 0);
      }
    } else {
      var_f873e9447c4eea00 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_left_2", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 4, 20, undefined, undefined, 0);
      wait var_f2cabbb4c8ca83d9;
      var_f873ef447c4ef732 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_left_4", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 4, 20, undefined, undefined, 0);
      thread function_33c5d646b9cd4113(8, "flag_aries_nightmare_tomb_left_combat_a_count_hit");
      utility::flag_wait_or_timeout("flag_aries_nightmare_tomb_left_combat_a_count_hit", 8);

      if(utility::cointoss()) {
        var_f873ec447c4ef099 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_left_1", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 4, 20, undefined, undefined, 0);
      } else {
        var_f873ea447c4eec33 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_left_3", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 4, 20, undefined, undefined, 0);
      }
    }

    return;
  }

  if(utility::cointoss()) {
    var_f873ec447c4ef099 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_left_1", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 2, 20, undefined, undefined, 0);
    wait var_f2cabbb4c8ca83d9;
    var_f873ea447c4eec33 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_left_3", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 2, 20, undefined, undefined, 0);
    thread function_33c5d646b9cd4113(6, "flag_aries_nightmare_tomb_left_combat_a_count_hit");
    utility::flag_wait_or_timeout("flag_aries_nightmare_tomb_left_combat_a_count_hit", 8);

    if(utility::cointoss()) {
      var_f873e9447c4eea00 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_left_2", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 2, 20, undefined, undefined, 0);
    } else {
      var_f873ef447c4ef732 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_left_4", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 2, 20, undefined, undefined, 0);
    }

    return;
  }

  var_f873e9447c4eea00 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_left_2", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 2, 20, undefined, undefined, 0);
  wait var_f2cabbb4c8ca83d9;
  var_f873ef447c4ef732 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_left_4", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 2, 20, undefined, undefined, 0);
  thread function_33c5d646b9cd4113(6, "flag_aries_nightmare_tomb_left_combat_a_count_hit");
  utility::flag_wait_or_timeout("flag_aries_nightmare_tomb_left_combat_a_count_hit", 8);

  if(&utility::cointoss) {
    var_f873ec447c4ef099 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_left_1", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 2, 20, undefined, undefined, 0);
    return;
  }

  var_f873ea447c4eec33 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_crypt_left_3", "ai_encounter:aries_p2_spawn_closet_encounter", "vermin", 2, 20, undefined, undefined, 0);
}

function function_44d206b1599267d1() {}

function function_e60f8a1f79f357ff(requestid, activity_instance, agent, data) {
  utility::flag_set("flag_aries_nightmare_maze_tomb_left_spawned");
}

function function_b761f25e678614da(requestid, activity_instance, agent, data) {
  utility::flag_set("flag_aries_nightmare_maze_tomb_right_spawned");
}

function function_a6a0c565b37c6275(requestid, activity_instance, agent, data) {
  data.spawnspeed = 2;
  player = utility::function_c8d94894e1fd8fc8(agent.origin, level.players);
  agent.favoriteenemy = player;
  agent function_fa32376aaa88a7a2(agent.origin, 5000);
  agent namespace_828503b7950aaa5d::function_fe0a54195e81bbc6();
}

function function_620d3ee2c6a39a5a(requestid, activity_instance, agent, data) {
  agent endon(#"death");
  agent endon(#"entitydeleted");
  data.spawnspeed = 2;
  agent.ignoreall = 1;
  agent.var_a13bed1ac47e1b2c = 1;
  var_c0cf0ccdd2aade71 = spawn("script_model", agent.origin);
  var_c0cf0ccdd2aade71.angles = agent.angles;
  waitframe();
  agent linkTo(var_c0cf0ccdd2aade71);
  var_c0cf0ccdd2aade71 rotateYaw(randomfloatrange(1, 270), 0.1);
  var_18cc0700b186de54 = randomfloatrange(0.5, 2);
  var_66dc73cea33c51eb = randomintrange(10, 45);
  agent thread function_1d9c5c4ed6a75586();

  while(!utility::flag("flag_aries_nightmare_maze_tower_transition_25") && !utility::flag("flag_aries_nightmare_maze_tower_transition_shot")) {
    var_c0cf0ccdd2aade71 movez(var_66dc73cea33c51eb, var_18cc0700b186de54);
    utility::flag_wait_any_timeout(var_18cc0700b186de54, "flag_aries_nightmare_maze_tower_transition_25", "flag_aries_nightmare_maze_tower_transition_shot");
    var_c0cf0ccdd2aade71 movez(var_66dc73cea33c51eb * -1, var_18cc0700b186de54);
    utility::flag_wait_any_timeout(var_18cc0700b186de54, "flag_aries_nightmare_maze_tower_transition_25", "flag_aries_nightmare_maze_tower_transition_shot");
  }

  wait randomfloatrange(0.1, 1);
  var_18cc0700b186de54 = 4;
  var_d11e07c1c5ad5aa0 = randomintrange(1100, 1350);
  var_930d3dec77581db3 = utility::getStructArray("s_tower_scene_fly_exit_ref", "targetname");
  s_tower_scene_fly_exit_ref = var_930d3dec77581db3[randomintrange(0, var_930d3dec77581db3.size - 1)];
  var_c0cf0ccdd2aade71 movez(var_d11e07c1c5ad5aa0, var_18cc0700b186de54, 2);
  var_c0cf0ccdd2aade71 rotateTo(s_tower_scene_fly_exit_ref.angles, var_18cc0700b186de54);
  wait var_18cc0700b186de54;
  var_18cc0700b186de54 = 3;
  var_c0cf0ccdd2aade71 moveTo(s_tower_scene_fly_exit_ref.origin, var_18cc0700b186de54, 1);
  wait var_18cc0700b186de54;
  var_c0cf0ccdd2aade71 delete();
  agent.diequietly = 1;
  agent.nocorpse = 1;
  agent.var_b6fba264632f0984 = "despawn";
  agent kill();
}

function function_1d9c5c4ed6a75586() {
  self endon(#"flag_aries_nightmare_maze_tower_transition");
  self endon(#"flag_aries_nightmare_tower_entered");
  level endon(#"flag_aries_nightmare_maze_tower_transition_shot");
  utility::waittill_any("damage", "bulletwhizby");
  utility::flag_set("flag_aries_nightmare_maze_tower_transition_shot");
}

function function_6c00552e8f3750ea() {
  var_501bab5f902ac716 = getnoentvolumearray("trig_containertower_entered", #targetname);
  var_501bab5f902ac716[0] waittill(#"trigger", player);
  utility::flag_set("flag_aries_nightmare_maze_tower_transition_25");
}

function function_7e36ea0ebb77a99() {}

function function_6fb36db034a0b36d() {
  var_9ad05a8c35eae29f = utility::getStruct("scn_maze_intro_vermin_walk_ground_across", "targetname");
  var_9ad05a8c35eae29f thread scene::function_a44b4d616d61172d(2);
  var_9ad05a8c35eae29f thread scene::play();
  wait 1.5;
  var_9ad05a8c35eae29f thread scene::cleanup();
}

function function_73894006983041e7(var_e0712bd0641e1886, amount, var_6aa1fa0f29d603ab, var_3e7cf343e0805099) {
  var_86be5dbadc80df73 = utility::getStructArray(var_e0712bd0641e1886, "targetname");

  if(isDefined(amount)) {
    n_max = minint(amount, var_86be5dbadc80df73.size);
    var_86be5dbadc80df73 = arrayrandomize(var_86be5dbadc80df73);
  } else {
    n_max = var_86be5dbadc80df73.size;
  }

  i = 0;

  while(i <= n_max) {
    var_86be5dbadc80df73[i] thread scene::function_a44b4d616d61172d(var_6aa1fa0f29d603ab);

    if(isDefined(var_3e7cf343e0805099)) {
      var_86be5dbadc80df73[i] thread scene::play(var_3e7cf343e0805099);
    } else {
      var_86be5dbadc80df73[i] thread scene::play();
    }

    if(i == n_max) {
      break;
    } else {
      i++;
    }

    wait 0.1;
  }
}

function function_84ce0422c9a1d8d1() {}

function function_ca6c0d0645ad74c9(var_46f1327fcd04fb1e, var_aa51443487c71c68) {
  utility::flag_wait(var_46f1327fcd04fb1e);
  var_28933483b80630f9 = getEntArray(var_aa51443487c71c68, #targetname);
  wait 5;

  foreach(ent in var_28933483b80630f9) {
    ent delete();
  }

  utility::flag_set("flag_weakpoint_maze_complete");
}

function function_f138ef08a5d43165() {}

function function_41000370a6110d46() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  waitframe();
  activity_instance thread ob_story_mission_utils::function_689502f655e7322f("ob_aries_find_woods_nightmare");
  level utility::flag_wait("flag_nm_narr_tower_objective");
  ob_story_mission_utils::function_df17069800bcd43();
}

function function_791e838f77242652(var_be8ba0881d6c60d7, var_ae6bca7c69ee7c00, flag_endon = "flg_nmr_woods_memory_2_starting", var_5ebcb3085b0d9a95) {
  var_dd03ba21f877b523 = getscriptablearray(var_be8ba0881d6c60d7, #targetname)[0];
  level utility::flag_wait_or_timeout(var_ae6bca7c69ee7c00, 30);

  if(utility::flag(var_ae6bca7c69ee7c00)) {
    return;
  }

  level thread namespace_7d9329bd579b518e::function_46272aed8c75dda7();
  thread function_9ccf7cb45a649301(var_dd03ba21f877b523, var_ae6bca7c69ee7c00, flag_endon, var_5ebcb3085b0d9a95);
  level utility::flag_wait_any(var_ae6bca7c69ee7c00, flag_endon);
  level utility::flag_set("flag_maze_room_weakpoint_obj_destroyed");
}

function function_9ccf7cb45a649301(var_dd03ba21f877b523, var_ae6bca7c69ee7c00, flag_endon, var_5ebcb3085b0d9a95) {
  forward = anglestoup(var_dd03ba21f877b523.angles);
  var_c337a642d6ac802 = forward * 55 + var_dd03ba21f877b523.origin;
  var_8ec10611cdf1a599 = [];

  while(!utility::flag(var_ae6bca7c69ee7c00)) {
    var_5ebcb3085b0d9a95 waittill(#"trigger", triggerer);

    if(isPlayer(triggerer) && !arraycontains(var_8ec10611cdf1a599, triggerer)) {
      var_8ec10611cdf1a599[var_8ec10611cdf1a599.size] = triggerer;
      triggerer childthread function_c752fe18e57b79e7(var_c337a642d6ac802, var_ae6bca7c69ee7c00, flag_endon);
    }
  }
}

function function_c752fe18e57b79e7(var_f556b8b9cdba3cd7, var_ca908a6a83b8fb50, flag_endon) {
  obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(var_f556b8b9cdba3cd7, 40, [self]);
  utility::flag_wait_any(var_ca908a6a83b8fb50, flag_endon);
  ob_story_mission_utils::function_356faab252b1720a(obj_id);
}

function function_8c54ccc8d6bd27a7() {
  level endon(#"flg_nmr_woods_memory_2_complete");

  if(!isDefined(level.var_821f8d6f0a129792)) {
    level.var_821f8d6f0a129792 = [];
  }

  var_879893c3755f65c5 = getnoentvolumearray("t_nmr_containertower_memory_objective", #targetname);

  if(var_879893c3755f65c5.size <= 0) {
    return;
  }

  while(!utility::flag("flg_nmr_woods_memory_2_complete")) {
    var_879893c3755f65c5[0] waittill(#"trigger", triggerer);

    if(isPlayer(triggerer) && !arraycontains(level.var_821f8d6f0a129792, triggerer)) {
      level.var_821f8d6f0a129792[level.var_821f8d6f0a129792.size] = triggerer;
    }

    level notify(#"hash_b4b148e1238aeaaa");
  }
}

function function_dc4a9d6fbfc34a67() {}

function function_f3efa8322d969135() {
  thread function_a25a8607baf52031("trig_maze_tunnel_left_a", "sm_maze_tunnel_1_entrance_blocker_left", "sm_maze_tunnel_1_entrance_blocker_right", "sbm_maze_tunnel_1_clip", "sm_maze_tunnel_1_blockers", "flag_nm_maze_tunnel_1_triggered");
  thread function_d39ec2bff9a0626("trig_maze_tunnel_left_b", "sm_maze_tunnel_2_blocker", "sbm_maze_tunnel_2_clip", "flag_nm_maze_tunnel_2_triggered");
  thread function_d39ec2bff9a0626("trig_maze_tunnel_mid_a", "sm_maze_tunnel_3_blocker", "sbm_maze_tunnel_3_clip", "flag_nm_maze_tunnel_3_triggered");
  utility::flag_wait("flag_nm_maze_tunnel_blockers_shutdown");

  if(!utility::flag("flag_nm_maze_tunnel_1_triggered")) {
    thread function_9771e04b160a9797("sbm_maze_tunnel_1_clip");
  }

  if(!utility::flag("flag_nm_maze_tunnel_2_triggered")) {
    thread function_9771e04b160a9797("sbm_maze_tunnel_2_clip");
  }

  if(!utility::flag("flag_nm_maze_tunnel_3_triggered")) {
    thread function_9771e04b160a9797("sbm_maze_tunnel_3_clip");
  }
}

function function_cd2aad025da7476() {
  thread function_a25a8607baf52031("trig_maze_tunnel_mid_b_entered", "sm_maze_tunnel_4_entrance_blocker_left", "sm_maze_tunnel_4_entrance_blocker_right", "sbm_maze_tunnel_4_clip", "sm_maze_tunnel_4_blocker", "flag_nm_maze_tunnel_4_triggered");
  thread function_a25a8607baf52031("trig_maze_tunnel_right_a", "sm_maze_tunnel_5_entrance_blocker_left", "sm_maze_tunnel_5_entrance_blocker_right", "sbm_maze_tunnel_5_clip", "sm_maze_tunnel_5_blocker", "flag_nm_maze_tunnel_5_triggered");
  thread function_d39ec2bff9a0626("trig_maze_tunnel_right_b", "sm_maze_tunnel_6_blocker", "sbm_maze_tunnel_6_clip", "flag_nm_maze_tunnel_6_triggered");
  utility::flag_wait("flag_nm_maze_tunnel_blockers_shutdown");

  if(!utility::flag("flag_nm_maze_tunnel_4_triggered")) {
    thread function_9771e04b160a9797("sbm_maze_tunnel_4_clip");
  }

  if(!utility::flag("flag_nm_maze_tunnel_5_triggered")) {
    thread function_9771e04b160a9797("sbm_maze_tunnel_5_clip");
  }

  if(!utility::flag("flag_nm_maze_tunnel_6_triggered")) {
    thread function_9771e04b160a9797("sbm_maze_tunnel_6_clip");
  }
}

function function_a25a8607baf52031(trigger, var_d061961ab1839bb4, var_356d711adaeaf673, var_1c3ea116ec8fb85b, var_28207e0064aa33c9, var_49b30b1eee2bf508, rumble_radius) {
  level endon(#"flag_aries_nightmare_tower_catchup_complete");
  level endon(#"flag_nm_maze_tunnel_blockers_shutdown");
  a_trigger = getnoentvolumearray(trigger, #targetname);
  a_trigger[0] waittill(#"trigger");
  utility::flag_set(var_49b30b1eee2bf508);

  if(level.var_99a3d450e437f397 < level.var_5e0f2305516ac075) {
    level.var_99a3d450e437f397++;
    level thread namespace_7d9329bd579b518e::function_effe77bd5c8d9a71();
    var_67aef62fea0fcca4 = getEnt(var_d061961ab1839bb4, #targetname);
    var_7d7412f89b2f7ffd = getEnt(var_356d711adaeaf673, #targetname);
    var_67aef62fea0fcca4 rotateTo(var_67aef62fea0fcca4.angles - (0, 90, 0), 0.5, 0.25, 0);
    var_7d7412f89b2f7ffd rotateTo(var_7d7412f89b2f7ffd.angles + (0, 90, 0), 0.5, 0.25, 0);
    var_67aef62fea0fcca4 playSound("evt_aries_nm_maze_block_door");
    thread function_15bb27f344089ab0(var_67aef62fea0fcca4.origin, "viewmodel_small", 512, "damage_med");
    var_b25b5d8f96f27c71 = getEntArray(var_28207e0064aa33c9, #targetname);

    foreach(var_65fa7a239d1df5da in var_b25b5d8f96f27c71) {
      var_5990ce3727e634d1 = utility::getStruct(var_65fa7a239d1df5da.target, "targetname");
      var_65fa7a239d1df5da moveTo(var_5990ce3727e634d1.origin, 0.5, 0.1, 0.1);
    }

    return;
  }

  function_9771e04b160a9797(var_1c3ea116ec8fb85b);
}

function function_d39ec2bff9a0626(trigger, var_28207e0064aa33c9, var_1c3ea116ec8fb85b, var_49b30b1eee2bf508) {
  level endon(#"flag_aries_nightmare_tower_catchup_complete");
  level endon(#"flag_nm_maze_tunnel_blockers_shutdown");
  a_trigger = getnoentvolumearray(trigger, #targetname);
  a_trigger[0] waittill(#"trigger");
  utility::flag_set(var_49b30b1eee2bf508);

  if(level.var_99a3d450e437f397 < level.var_5e0f2305516ac075) {
    level.var_99a3d450e437f397++;
    level thread namespace_7d9329bd579b518e::function_effe77bd5c8d9a71();
    var_b25b5d8f96f27c71 = getEntArray(var_28207e0064aa33c9, #targetname);

    foreach(var_65fa7a239d1df5da in var_b25b5d8f96f27c71) {
      var_5990ce3727e634d1 = utility::getStruct(var_65fa7a239d1df5da.target, "targetname");
      var_65fa7a239d1df5da moveTo(var_5990ce3727e634d1.origin, 0.5, 0.1, 0.1);
      var_65fa7a239d1df5da playSound("evt_aries_nm_maze_block_container");
      thread function_15bb27f344089ab0(var_5990ce3727e634d1.origin, "viewmodel_small", 512, "damage_med", 0.5, 1);
    }

    return;
  }

  function_9771e04b160a9797(var_1c3ea116ec8fb85b);
}

function function_9771e04b160a9797(var_1c3ea116ec8fb85b) {
  var_e10a1e4eea86e18f = getEnt(var_1c3ea116ec8fb85b, #targetname);
  var_e10a1e4eea86e18f connectpaths();
  var_e10a1e4eea86e18f delete();
}

function function_eafddaaa69540e10() {
  while(!utility::flag("flag_nm_maze_tunnel_blockers_shutdown")) {
    if(level.var_99a3d450e437f397 < level.var_5e0f2305516ac075) {} else {
      waitframe();
      utility::flag_set("flag_nm_maze_tunnel_blockers_shutdown");
    }

    waitframe();
  }
}

function function_15bb27f344089ab0(pos, rumble = "artillery_rumble_light", rumble_radius = 512, var_3ae463b4ab5e0ce5, var_9f5fb3c230988a21 = 0.5, var_c198691a8c015313 = 0, scale = 0.2, duration = 0.6) {
  nearbyplayers = utility::playersincylinder(pos, rumble_radius);

  foreach(player in nearbyplayers) {
    player playrumbleonpositionforclient(rumble, player.origin);

    if(var_c198691a8c015313) {
      player earthquakeforplayer(scale, duration, player.origin, rumble_radius);
    }
  }

  if(isDefined(var_3ae463b4ab5e0ce5)) {
    wait var_9f5fb3c230988a21;

    foreach(player in nearbyplayers) {
      player playrumbleonpositionforclient(var_3ae463b4ab5e0ce5, player.origin);
    }
  }
}

function function_2b49858e55179ad9() {
  if(level.var_99a3d450e437f397 == 2) {
    level thread namespace_7d9329bd579b518e::function_3e89eb44c5ef466e();
  }
}

function function_cba78abec66efcc4() {}

function function_98f6f620d6add9a7() {
  activity_instance = self;
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("str_corridor_weapon", "flag_aries_nightmare_tower_catchup_complete", 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("str_corridor_lethal", "flag_aries_nightmare_tower_catchup_complete", 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("str_corridor_tactical", "flag_aries_nightmare_tower_catchup_complete", 1);
  var_faf2cd50cd20cbcc = getEnt("sbm_nmr_corridor_intro_nograpple", #targetname);
  var_faf2cd50cd20cbcc delete();
  var_b209c94f587a4dd = getEnt("sbm_nmr_corridor_intro_clip_right_a", #targetname);
  var_b209c94f587a4dd delete();
  var_c21d7e68cccab514 = getEnt("sbm_nmr_corridor_intro_clip_left_a", #targetname);
  var_c21d7e68cccab514 delete();
  var_c21d8168cccabbad = getEnt("sbm_nmr_corridor_intro_clip_left_b", #targetname);
  var_c21d8168cccabbad delete();
  var_b209994f5879e44 = getEnt("sbm_nmr_corridor_intro_clip_right_b", #targetname);
  var_b209994f5879e44 delete();
  var_8d34a7629cdeac14 = ["sm_container_constrict_a1_0", "sm_container_constrict_a1_1", "sm_container_constrict_a1_2", "sm_container_constrict_a1_3", "sm_container_constrict_a1_4", "sm_container_constrict_a1_5", "sm_container_constrict_a1_6"];
  var_2fddb2ef9c6a0e93 = function_bbef8e1239ac81a(var_8d34a7629cdeac14);
  thread namespace_828503b7950aaa5d::function_2ad4d6454b67c8a8(var_2fddb2ef9c6a0e93);
  var_f873ea447c4eec33 = getEnt("spawn_closet_maze_a_3", #targetname);
  var_f873ef447c4ef732 = getEnt("spawn_closet_maze_a_4", #targetname);
  var_75f350bd8910114d = utility::getStruct("static_encounter_maze_a_3", "targetname");
  var_ed8fa314efb9de3a = utility::getStruct("static_encounter_maze_a_4", "targetname");
  var_f873ea447c4eec33 thread namespace_abece581d00acbd4::function_e2f5560f63a19f46(var_75f350bd8910114d, 0.5, 0.5, 0.15, 0.15);
  var_f873ef447c4ef732 thread namespace_abece581d00acbd4::function_e2f5560f63a19f46(var_ed8fa314efb9de3a, 0.5, 0.5, 0.15, 0.15);
  utility::flag_wait("flag_aries_nightmare_tower_catchup_complete");
  function_daed65b8fa01f78a(var_2fddb2ef9c6a0e93);
  var_8d34a7629cdeac14 = undefined;
  var_2fddb2ef9c6a0e93 = undefined;
}