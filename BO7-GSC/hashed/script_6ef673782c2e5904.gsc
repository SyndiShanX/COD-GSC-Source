/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6ef673782c2e5904.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using script_3256648b54dbcce4;
#using script_331ef457bc246ab7;
#using script_48ec1199d1f8943d;
#using script_636bd827a012af12;
#using script_cdd5dd8acedd45f;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_aries\mp_sat_ob_aries_audio;

#namespace namespace_a7ec45bcd7d54d98;

function private autoexec __init__system__() {
  system::register(#"hash_d178b0594c327bf9", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_ARIES_NIGHTMARE_CORRIDOR";
  activity_common::registeractivitytype("OB_ARIES_NIGHTMARE_CORRIDOR", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_ARIES_NIGHTMARE_CORRIDOR", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_ARIES_NIGHTMARE_CORRIDOR", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_ARIES_NIGHTMARE_CORRIDOR", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_ARIES_NIGHTMARE_CORRIDOR");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_52dfb05323a76e39();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance function_66725f69c25678ba();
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
    activity_instance thread function_5e7f334fd8530d0(player);
  }
}

function function_52dfb05323a76e39() {
  activity_instance = self;
  namespace_abece581d00acbd4::function_e6f9ca6684759ebe("p2_spawn_closet", "p2_fake_floor", "ob_sat_items_enemy_zombie_aries_spawn_closet");
  level thread namespace_828503b7950aaa5d::function_3d7162d72da84e14();
  utility::flag_set("flag_aries_nightmare_intro_complete");
}

function function_66725f69c25678ba() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level thread namespace_7d9329bd579b518e::function_6cad3ca9d99ddd23();
  level thread namespace_828503b7950aaa5d::function_bbd9c28acb804ec6();
  activity_instance thread function_32e4043b53b08918();
  activity_instance thread function_3a56ee5a599453e4();
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("str_corridor_weapon", "flag_aries_nightmare_maze_catchup_complete", 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("str_corridor_lethal", "flag_aries_nightmare_maze_catchup_complete", 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("str_corridor_tactical", "flag_aries_nightmare_maze_catchup_complete", 1);
  activity_instance thread function_2ac0c277510fa520();
  level thread function_9cefa4d33ccd8970();
  level._effect["vine_door_1"] = loadfxasset("vfx_sat_mp_ob_aries_scr_vines_wall_destruction_02");
  level._effect["vine_door_2"] = loadfxasset("vfx_sat_mp_ob_aries_scr_vines_wall_destruction_03");
  level._effect["memory_transition"] = loadfxasset("vfx_sat_mp_ob_gem_memory_cradle_dissipate_1");
  var_a0a876f7a37560c1 = getnoentvolumearray("trig_corridor_intro", #targetname);
  var_cc6750eaabef14d8 = getnoentvolumearray("trig_corridor_constrict_1", #targetname);
  var_cc6753eaabef1b71 = getnoentvolumearray("trig_corridor_constrict_2", #targetname);
  var_b0d6a9d12127df41 = getnoentvolumearray("trig_maze_intro_progress_75", #targetname);
  var_a0a876f7a37560c1[0] thread function_2ea9bd1610bb47ec("flag_aries_nightmare_maze_catchup_complete");
  var_a0a876f7a37560c1[0] waittill(#"trigger", player);
  level thread namespace_f5fc7cc26a37fd25::function_ee01595d02ff5e1f();
  utility::flag_set("flag_nm_maze_boss_intro_init");
  utility::flag_wait("flag_aries_nightmare_maze_reveal_complete");
  level thread namespace_d11629872d017c15::function_e710ff2618150704();
  var_cc6750eaabef14d8[0] thread function_a2821857c34ba33d("flag_aries_nightmare_maze_catchup_complete");
  activity_instance thread function_73894006983041e7("scn_maze_intro_end_vermin_walk_vertical", 2, 2);
  var_cc6750eaabef14d8[0] waittill(#"trigger", player);
  var_cc6753eaabef1b71[0] waittill(#"trigger", player);
  utility::flag_set("flag_aries_nightmare_maze_intro_progress_50");
  activity_instance thread function_ffb71d4b2d613b41("flag_aries_nightmare_maze_catchup_complete");
  activity_instance thread namespace_828503b7950aaa5d::function_5fe7855a7d331cc2(activity_instance);
  activity_instance thread function_3d8e1a3ff2d54d2a("flag_aries_nightmare_maze_intro_progress_75");
  var_b0d6a9d12127df41[0] waittill(#"trigger", player);
  utility::flag_set("flag_aries_nightmare_maze_intro_progress_75");
  activity_instance thread function_c016e3849c75223d();
  utility::flag_wait("flag_aries_nightmare_corridor_all_enemies_spawned");
  wait 1;
  activity_instance thread function_33c5d646b9cd4113(1, "flag_aries_nightmare_maze_intro_combat_complete");
  utility::flag_wait("flag_aries_nightmare_maze_intro_combat_complete");
  level thread namespace_828503b7950aaa5d::function_26d151c44e04f67c();
  activity_instance thread ob_story_mission_utils::function_689502f655e7322f("ob_aries_reveal_woods_memory");
  s_nmr_woods_memory_1_interact_ref = utility::getStruct("s_nmr_woods_memory_1_interact_ref", "targetname");

  if(isDefined(s_nmr_woods_memory_1_interact_ref)) {
    obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(s_nmr_woods_memory_1_interact_ref.origin + (0, 0, 16));
  }

  interact_struct = interaction::register_interact(s_nmr_woods_memory_1_interact_ref.origin, 64, &function_de1e14b42d86e3b1, &"sat_ob_story_missions_aries/reveal_woods_memory_obj", undefined, undefined, undefined, "HINT_BUTTON");
  utility::flag_wait("flg_nmr_woods_memory_1_starting");
  activity_instance thread function_10eea1365dc05ca6();
  activity_instance thread namespace_828503b7950aaa5d::function_1b7a841bdb83fe4f("vfx_maze_waterfall_a", undefined, "flag_aries_nightmare_maze_catchup_complete");
  activity_instance thread namespace_828503b7950aaa5d::function_1b7a841bdb83fe4f("vfx_maze_waterfall_b", undefined, "flag_aries_nightmare_maze_catchup_complete");
  activity_instance thread namespace_828503b7950aaa5d::function_1b7a841bdb83fe4f("vfx_maze_waterfall_c", undefined, "flag_aries_nightmare_maze_catchup_complete");
  activity_instance thread namespace_828503b7950aaa5d::function_1b7a841bdb83fe4f("vfx_maze_waterfall_d", undefined, "flag_aries_nightmare_maze_catchup_complete");
  utility::flag_wait("flag_nm_maze_woods_memory_01_narration_complete");
  ob_story_mission_utils::function_356faab252b1720a(obj_id);
  ob_story_mission_utils::function_df17069800bcd43();
}

function function_5e7f334fd8530d0(player) {
  activity_instance = self;

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    player ob_story_mission_utils::function_2383fc8bfc3074d2();
    player ob_story_mission_utils::function_288fdad79fa2a11();
  }
}

function function_10eea1365dc05ca6() {
  wait 18.75;
  utility::flag_set("flg_nightmare_realm_maze_vines");
}

function function_f342b3fcd37f6bfc() {}

function function_2ea9bd1610bb47ec(cleanup_flag) {
  var_d2904070af508b8a = utility::getStruct("sat_cin_ari_nightmare_corridor", "targetname");
  var_d2904070af508b8a thread scene::play(undefined, "pose");
  self waittill(#"trigger", player);
  var_d2904070af508b8a thread scene::function_a44b4d616d61172d(1.5);
  var_d2904070af508b8a thread scene::play(undefined, "shot_010");
  var_d2904070af508b8a thread namespace_828503b7950aaa5d::function_46ea5163d8f3c881("nmr_corridor_containers_rumble_01");
  var_faf2cd50cd20cbcc = getEnt("sbm_nmr_corridor_intro_nograpple", #targetname);
  var_faf2cd50cd20cbcc delete();
  utility::flag_set("flag_aries_nightmare_maze_reveal_complete");
  wait 0.9;
  var_b209c94f587a4dd = getEnt("sbm_nmr_corridor_intro_clip_right_a", #targetname);
  var_b209c94f587a4dd delete();
  wait 0.3;
  var_c21d7e68cccab514 = getEnt("sbm_nmr_corridor_intro_clip_left_a", #targetname);
  var_c21d7e68cccab514 delete();
  wait 0.8;
  var_c21d8168cccabbad = getEnt("sbm_nmr_corridor_intro_clip_left_b", #targetname);
  var_c21d8168cccabbad delete();
  wait 0.1;
  var_b209994f5879e44 = getEnt("sbm_nmr_corridor_intro_clip_right_b", #targetname);
  var_b209994f5879e44 delete();
  utility::flag_wait(cleanup_flag);
  var_d2904070af508b8a thread scene::cleanup();
}

function function_a2821857c34ba33d(cleanup_flag) {
  var_8d34a7629cdeac14 = ["sm_container_constrict_a1_0", "sm_container_constrict_a1_1", "sm_container_constrict_a1_2", "sm_container_constrict_a1_3", "sm_container_constrict_a1_4", "sm_container_constrict_a1_5", "sm_container_constrict_a1_6"];
  var_2fddb2ef9c6a0e93 = function_bbef8e1239ac81a(var_8d34a7629cdeac14);
  self waittill(#"trigger", player);
  thread namespace_828503b7950aaa5d::function_2ad4d6454b67c8a8(var_2fddb2ef9c6a0e93);
  thread namespace_828503b7950aaa5d::function_46ea5163d8f3c881("nmr_corridor_containers_rumble_02");
  level thread namespace_f5fc7cc26a37fd25::function_6a50d2fd579ff2db();
  utility::flag_wait(cleanup_flag);
  function_daed65b8fa01f78a(var_2fddb2ef9c6a0e93);
  var_8d34a7629cdeac14 = undefined;
  var_2fddb2ef9c6a0e93 = undefined;
}

function function_ffb71d4b2d613b41(cleanup_flag, var_61aa9675ec799ff3) {
  if(isDefined(var_61aa9675ec799ff3)) {
    thread function_73894006983041e7("scn_maze_intro_end_vermin_walk_vertical", 2, 2);
    wait 2;
  }

  var_50df729348a66213 = [];
  var_f873ec447c4ef099 = getEnt("spawn_closet_maze_a_1", #targetname);
  var_f873e9447c4eea00 = getEnt("spawn_closet_maze_a_2", #targetname);
  var_fc0b33769cd963b3 = utility::getStruct("static_encounter_maze_a_1", "targetname");
  var_6c011483a0d789f0 = utility::getStruct("static_encounter_maze_a_2", "targetname");
  var_cf69cef71f805a50 = getEnt("sm_container_wall_left_l1", #targetname);
  var_50df729348a66213[var_50df729348a66213.size] = var_cf69cef71f805a50;
  var_fbce8439873baaa0 = utility::getStruct("sbm_container_wall_left_l1_target", "targetname");
  var_e3f8e9d45e860a8f = getEnt("sm_container_wall_right_l1", #targetname);
  var_50df729348a66213[var_50df729348a66213.size] = var_e3f8e9d45e860a8f;
  var_240207bb06487519 = utility::getStruct("sbm_container_wall_right_l1_target", "targetname");
  var_e3f8ebd45e860ef5 = getEnt("sm_container_wall_right_l3", #targetname);
  var_50df729348a66213[var_50df729348a66213.size] = var_e3f8ebd45e860ef5;
  var_54e374243cec840f = utility::getStruct("sbm_container_wall_right_l3_target", "targetname");
  var_cf69d0f71f805eb6 = getEnt("sm_container_wall_left_l3", #targetname);
  var_50df729348a66213[var_50df729348a66213.size] = var_cf69d0f71f805eb6;
  var_a275650ab0e3e12e = utility::getStruct("sbm_container_wall_left_l3_target", "targetname");
  var_cf69d1f71f8060e9 = getEnt("sm_container_wall_left_l2", #targetname);
  var_50df729348a66213[var_50df729348a66213.size] = var_cf69d1f71f8060e9;
  var_25cb0b09815aab23 = utility::getStruct("sbm_container_wall_left_l2_target", "targetname");
  var_e3f8ead45e860cc2 = getEnt("sm_container_wall_right_l2", #targetname);
  var_50df729348a66213[var_50df729348a66213.size] = var_e3f8ead45e860cc2;
  var_e785ccefb1f7d92a = utility::getStruct("sbm_container_wall_right_l2_target", "targetname");

  foreach(ent in var_50df729348a66213) {
    ent markkeyframedmover();
    ent forcenetfieldhighlod(1);
    ent setmoveroptimized(1);
    ent setmoverantilagged(1);
  }

  utility::flag_set("flag_aries_nightmare_maze_close_path_initiated");
  var_cf69cef71f805a50 moveTo(var_fbce8439873baaa0.origin, 0.5, 0.1, 0.1);
  var_e3f8e9d45e860a8f moveTo(var_240207bb06487519.origin, 0.5, 0.1, 0.1);
  var_f873ec447c4ef099 thread namespace_abece581d00acbd4::function_e2f5560f63a19f46(var_fc0b33769cd963b3, 0.5, 0.5, 0.15, 0.15);
  var_e3f8ead45e860cc2 moveTo(var_e785ccefb1f7d92a.origin, 0.75, 0.1, 0.1);
  var_cf69d1f71f8060e9 moveTo(var_25cb0b09815aab23.origin, 0.75, 0.1, 0.1);
  var_f873e9447c4eea00 thread namespace_abece581d00acbd4::function_e2f5560f63a19f46(var_6c011483a0d789f0, 1, 0.5, 0.15, 0.15);
  var_cf69d0f71f805eb6 moveTo(var_a275650ab0e3e12e.origin, 1, 0.1, 0.1);
  var_e3f8ebd45e860ef5 moveTo(var_54e374243cec840f.origin, 1, 0.1, 0.1);
  wait 2.5;
  utility::flag_set("flag_aries_nightmare_maze_intro_spawnclosets_in_position");
  utility::flag_wait(cleanup_flag);

  foreach(ent in var_50df729348a66213) {
    ent delete();
  }

  function_daed65b8fa01f78a([var_f873ec447c4ef099, var_f873e9447c4eea00]);
  var_50df729348a66213 = undefined;
}

function function_32e4043b53b08918() {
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
  var_800bfb91bb8e46e7 = [container_left_1, container_left_2, container_left_3, container_down_left_1, container_down_left_2, container_down_left_3, container_down_right_1, container_down_right_2, container_down_right_3, container_right_1, container_right_2];

  foreach(ent in var_800bfb91bb8e46e7) {
    ent moveTo(utility::getStruct(ent.target, "targetname").origin, 0.5, 0.1, 0.1);
  }
}

function function_c016e3849c75223d() {
  var_b0bc28d1210a9a84 = getnoentvolumearray("trig_maze_intro_progress_90", #targetname);
  var_b0bc28d1210a9a84[0] waittill(#"trigger", player);
  utility::flag_set("flag_aries_nightmare_maze_intro_progress_90");
}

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

function function_39cd51e70ff41760() {}

function function_9cefa4d33ccd8970() {
  var_f873ec447c4ef099 = getEnt("spawn_closet_maze_a_1", #targetname);
  var_f873e9447c4eea00 = getEnt("spawn_closet_maze_a_2", #targetname);
  var_42e7f5910059c9b1 = utility::getStruct("static_encounter_maze_a_1_waiting", "targetname");
  var_f4357fc85235d5b0 = utility::getStruct("static_encounter_maze_a_2_waiting", "targetname");
  waitframe();
  var_f873ec447c4ef099 thread namespace_abece581d00acbd4::function_e2f5560f63a19f46(var_42e7f5910059c9b1, 0.5, 0.5, 0.15, 0.15);
  var_f873e9447c4eea00 thread namespace_abece581d00acbd4::function_e2f5560f63a19f46(var_f4357fc85235d5b0, 0.5, 0.5, 0.15, 0.15);
}

function function_3d8e1a3ff2d54d2a(var_3a04e5048c46d6a7) {
  var_f873ea447c4eec33 = getEnt("spawn_closet_maze_a_3", #targetname);
  var_f873ef447c4ef732 = getEnt("spawn_closet_maze_a_4", #targetname);
  var_75f350bd8910114d = utility::getStruct("static_encounter_maze_a_3", "targetname");
  var_ed8fa314efb9de3a = utility::getStruct("static_encounter_maze_a_4", "targetname");
  var_f873ea447c4eec33 thread namespace_abece581d00acbd4::function_e2f5560f63a19f46(var_75f350bd8910114d, 0.5, 0.5, 0.15, 0.15);
  var_f873ef447c4ef732 thread namespace_abece581d00acbd4::function_e2f5560f63a19f46(var_ed8fa314efb9de3a, 0.5, 0.5, 0.15, 0.15);
  level thread namespace_f5fc7cc26a37fd25::function_8b9d91955461101d();
  waitframe();
  utility::flag_wait_all(var_3a04e5048c46d6a7, "flag_aries_nightmare_maze_intro_spawnclosets_in_position");

  iprintlnbold("<dev string:x24>");

  var_f873ec447c4ef099 = getEnt("spawn_closet_maze_a_1", #targetname);
  var_f873e9447c4eea00 = getEnt("spawn_closet_maze_a_2", #targetname);

  if(level.playercount > 2 || !level.is_squad_size_small) {
    iprintlnbold("<dev string:x44>");

    var_f873ec447c4ef099 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_maze_a1_enc", "ai_encounter:aries_p2_spawn_closet_encounter_corridor", "zombie", 4, 20, undefined, undefined, 0);
    wait 1;
    var_f873e9447c4eea00 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_maze_a2_enc", "ai_encounter:aries_p2_spawn_closet_encounter_corridor", "zombie", 4, 20, undefined, undefined, 0);
    thread function_33c5d646b9cd4113(5, "flag_aries_nightmare_maze_intro_combat_a_count_hit");
    utility::flag_wait_or_timeout("flag_aries_nightmare_maze_intro_combat_a_count_hit", 5);
  } else {
    iprintlnbold("<dev string:x5d>");

    var_f873ec447c4ef099 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_maze_a1_enc", "ai_encounter:aries_p2_spawn_closet_encounter_corridor", "zombie", 2, 20, undefined, undefined, 0);
    wait 2;
    var_f873e9447c4eea00 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_maze_a2_enc", "ai_encounter:aries_p2_spawn_closet_encounter_corridor", "zombie", 2, 20, undefined, undefined, 0);
  }

  enc_maze_intro = namespace_76de21d55cf80789::function_92b671064b0b1ce2("vol_enc_cont_maze_intro", 1, 1, 1, 1);
  namespace_76de21d55cf80789::function_52d1342183200a8f(enc_maze_intro, &function_6521c5c746d6ddff);
  namespace_76de21d55cf80789::function_189110951b3533d1(enc_maze_intro, &function_62f656f2ea0c44a1, self);

  if(level.playercount > 2 || !level.is_squad_size_small) {
    iprintlnbold("<dev string:x44>");

    thread function_33c5d646b9cd4113(10, "flag_aries_nightmare_maze_intro_combat_b_count_hit");
    utility::flag_wait_or_timeout("flag_aries_nightmare_maze_intro_combat_b_count_hit", 8);
    utility::flag_wait_or_timeout("flag_shutdown_spawn_closet_maze_a1_enc", 6);
    var_f873ea447c4eec33 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_maze_a3_enc", "ai_encounter:aries_p2_spawn_closet_encounter_corridor", "zombie", 4, 20, undefined, undefined, 0);
    utility::flag_wait_or_timeout("flag_shutdown_spawn_closet_maze_a3_enc", 6);

    while(!utility::flag("flag_aries_nightmare_maze_intro_combat_count")) {
      if(getaicount() < 6) {
        var_f873ef447c4ef732 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_maze_a4_enc", "ai_encounter:aries_p2_spawn_closet_encounter_corridor", "zombie", 4, 20, undefined, undefined, 0);
        utility::flag_set("flag_aries_nightmare_maze_intro_combat_count");
      }

      wait 1;
    }
  } else {
    iprintlnbold("<dev string:x5d>");

    thread function_33c5d646b9cd4113(6, "flag_aries_nightmare_maze_intro_combat_b_count_hit");
    utility::flag_wait_or_timeout("flag_aries_nightmare_maze_intro_combat_b_count_hit", 12);
    thread function_33c5d646b9cd4113(4, "flag_aries_nightmare_maze_intro_combat_c_count_hit");
    utility::flag_wait_or_timeout("flag_aries_nightmare_maze_intro_combat_c_count_hit", 8);
    var_f873ea447c4eec33 thread namespace_abece581d00acbd4::function_eec83e80439c009b("flag_shutdown_spawn_closet_maze_a3_enc", "ai_encounter:aries_p2_spawn_closet_encounter_corridor", "zombie", 2, 20, undefined, undefined, 0);
  }

  level utility::flag_set("flag_aries_nightmare_corridor_all_enemies_spawned");
  utility::flag_wait("flag_aries_nightmare_tower_complete");
  function_daed65b8fa01f78a([var_f873ec447c4ef099, var_f873e9447c4eea00, var_f873ea447c4eec33, var_f873ef447c4ef732]);
}

function function_44d206b1599267d1() {}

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

function function_3a56ee5a599453e4() {
  var_eecea518acebda6d = getnoentvolumearray("trig_maze_intro_kill_fallen_ai", #targetname);

  while(!utility::flag("flag_aries_nightmare_maze_intro_combat_complete")) {
    a_ai = getaiarray("team_hundred_ninety");

    if(a_ai.size > 0) {
      foreach(ai in a_ai) {
        if(isalive(ai)) {
          if(ai istouching(var_eecea518acebda6d[0])) {
            ai.nocorpse = 1;
            ai.var_a13bed1ac47e1b2c = 1;
            ai kill();
          }
        }
      }
    }

    wait 1;
  }
}

function function_6521c5c746d6ddff(requestid, activity_instance, agent, data) {
  utility::flag_set("flag_aries_nightmare_maze_intro_combat_spawned");
  agent function_fa32376aaa88a7a2(agent.origin, 5000);
  agent namespace_828503b7950aaa5d::function_fe0a54195e81bbc6();
}

function function_62f656f2ea0c44a1(requestid, activity_instance, agent, data) {}

function function_7e36ea0ebb77a99() {}

function function_2d1ebe460cad2ee1() {
  var_88168f2217f54dd7 = utility::getStructArray("scn_maze_hallucinate_vermin_walk", "targetname");

  foreach(scene in var_88168f2217f54dd7) {
    scene thread scene::function_a44b4d616d61172d(1.5);
    scene thread scene::play(undefined, "walk");
  }

  var_9e927062d054c134 = utility::getStructArray("scn_maze_hallucinate_vermin_walk_vertical", "targetname");

  foreach(scene in var_9e927062d054c134) {
    scene thread scene::function_a44b4d616d61172d(1.5);
    scene thread scene::play();
  }

  wait 1.25;

  foreach(scene in var_88168f2217f54dd7) {
    scene thread scene::cleanup();
  }

  foreach(scene in var_9e927062d054c134) {
    scene thread scene::cleanup();
  }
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

function function_104445f3c4826a8() {}

function function_de1e14b42d86e3b1(player) {
  self makeunusable();
  utility::flag_set("flg_nmr_woods_memory_1_starting");
  thread function_1ab1033361e90746(player);
  namespace_d11629872d017c15::function_1479818cb43ea632();
  utility::flag_set("flg_nmr_woods_memory_1_complete");
}

function function_1ab1033361e90746(player) {
  player playrumbleonpositionforclient("viewmodel_large", player.origin);
}

function function_f138ef08a5d43165() {}

function function_2ac0c277510fa520() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"OB_ARIES_NIGHTMARE_ARENA");
  level utility::flag_wait("flag_trg_intro_maze_vo");
  activity_instance thread ob_story_mission_utils::function_689502f655e7322f("ob_aries_find_woods_nightmare");
  level utility::flag_wait_all("flag_trg_first_encounter_nightmare_vo", "flag_aries_nightmare_maze_intro_combat_spawned");
  ob_story_mission_utils::function_df17069800bcd43();
  activity_instance thread function_17700bec462ed5cb();
}

function function_17700bec462ed5cb() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"OB_ARIES_NIGHTMARE_ARENA");
  activity_instance thread ob_story_mission_utils::function_689502f655e7322f("ob_aries_defeat_vermin");
  level utility::flag_set("flag_first_encounter_maze_objective");
  utility::flag_wait_any("flag_trg_maze_part_2", "flag_aries_nightmare_maze_intro_combat_complete");
  ob_story_mission_utils::function_df17069800bcd43();
  activity_instance thread function_263cb975549f48();
}

function function_263cb975549f48() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level utility::flag_wait("flag_aries_nightmare_maze_intro_combat_complete");
  activity_instance thread ob_story_mission_utils::function_689502f655e7322f("ob_aries_reveal_woods_memory");
  level utility::flag_set("flag_first_encounter_maze_objective");
  utility::flag_wait("flag_nm_maze_woods_memory_01_narration_complete");
  ob_story_mission_utils::function_df17069800bcd43();
}