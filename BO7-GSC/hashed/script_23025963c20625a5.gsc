/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_23025963c20625a5.gsc
**********************************************/

#using script_148f412c569f3293;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2399696a9d953451;
#using scripts\mp\interaction.gsc;
#using script_2ac9beb1e2a3768f;
#using script_34b50456e3922412;
#using script_49e4a4c208f44b76;
#using script_50ee493a72a5e95b;
#using script_636bd827a012af12;
#using script_66878054d141dbc0;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\damagefeedback;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\mp_agent;

#namespace namespace_f6592ca7cc080b3c;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_d65c6d5a18adf603", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_GEMINI_NM_3";
  activity_common::registeractivitytype("OB_GEMINI_NM_3", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_NM_3", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_NM_3", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_NM_3", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_GEMINI_NM_3");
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
  if(isDefined(level.var_708b855859e4538b)) {
    player thread ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_nm_callisto", level.var_708b855859e4538b);
  }
}

function function_d9aa246a2cd18b18() {}

function function_74558de0340b871() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.var_bd2748e149a8024b = self;
  level.var_d94a8b418a9c1345 = self;
  level.var_a84a0b127c7aae01 = "OB_GEMINI_NM_3";
  level.var_6ac65a56e9e60396 = "OB_GEMINI_NM_REWARD";
  level thread ob_story_mission_utils::function_b0bc4cf3be6ad752("OutOfBounds");
  utility::exploder("vfx_cabin_chimney_fire");
  table = getEnt("cabin_medical_table", "targetname");

  if(isDefined(table)) {
    table delete();
  }

  scriptables = getentitylessscriptablearray("gemini_jailbreak", "script_noteworthy");

  foreach(thing in scriptables) {
    thing setscriptablepartstate("body", "invisible");
  }

  var_54fbba6dbbfcf450 = getEnt("cabin_jailbreak_clip", "targetname");

  if(isDefined(var_54fbba6dbbfcf450)) {
    var_54fbba6dbbfcf450 delete();
  }

  var_2a345ab3ef50328c = getEntArray("nm_fun", "targetname");

  foreach(piece in var_2a345ab3ef50328c) {
    piece.origin += (0, 0, 512);
  }

  level._effect["beehive_vfx"] = loadfxasset("vfx_sat_gameplay_zm_ai_callisto_projectile");
  level._effect["laser_spawn_vfx"] = loadfxasset("vfx_sat_levels_wc_cradle_site_laser");
  level._effect["spawn_smoke"] = loadfxasset("vfx_sat_mp_ob_gem_cradle_tornado_rot_1");
  level._effect["healing_wave"] = loadfxasset("vfx_sat_zm_ui_heal_aura_os_red_ztron");
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("struct_nm_medkit_cabin", "flag_nm_cabin_complete", 1);
  level._effect["enemy_vfx"] = loadfxasset("vfx_sat_wc_ai_cradle_spawn_burst_med_01");
  struct = utility::getStruct("struct_gemini_nm_cabin", "targetname");
  namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(struct.origin, "super_shadow_break", "super_bubble_shield", #"default");
  a_structs = utility::getStructArray("struct_nm_cabin_capture_zone", "targetname");

  foreach(zone_struct in a_structs) {
    level thread function_8d229c106934e88b(zone_struct);
  }

  waitframe();
  var_abd798c4dab8d687 = getEntArray("nm_capture_clip", "targetname");

  foreach(piece in var_abd798c4dab8d687) {
    piece.origin += (0, 0, 1024);
  }

  var_85305351c0e379cf = getEntArray("nm_cabin_clip", "targetname");

  foreach(clip in var_85305351c0e379cf) {
    clip.origin += (0, 0, 1024);
    clip disconnectPaths();
  }

  level notify(#"hash_88c2b75df7fdf1aa");
  namespace_f2edc2f859db17b9::function_1f2648b3b22d9816(undefined, "nm_overlord_glich_start");
  level utility::flag_set("flag_remove_container_circle");
  level.var_6300fea966601734 = [12, 16, 20, 24];
  level.var_193d16d74af520ea = 0.7;
  function_a25acb62ddab20e2("nm_minion_zombie", 1);
  function_9f3699075fe11785();
  function_a25acb62ddab20e2("nm_minion_zombie", 0);
  namespace_f2edc2f859db17b9::function_84459efff01fab5f();
  ob_gametype_story_mission::function_b69ee4ccc5e7a2ae("OB_GEMINI_NM_REWARD");
  function_70fc55d3d8c97236("struct_gemini_nm_cabin", "struct_gemini_nm_cabin_boss", undefined, "sat_spawner_zombie_callisto_hvt_nm");
  level utility::flag_set("flag_nm_cabin_complete");
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_7ccfb26a82f9273d() {
  struct = utility::getStruct("struct_gemini_nm_cabin_start_br", "targetname");

  if(!isDefined(struct)) {
    return;
  }

  var_3d2a4c53ee9a4a87 = 4096;
  radius = 500;
  close_time = 2;
  var_17c94bd4556610bb = struct.origin;
  circle = namespace_f2edc2f859db17b9::function_21689e5c8bddd87c(var_17c94bd4556610bb, var_3d2a4c53ee9a4a87);
  circle brcirclemoveTo(var_17c94bd4556610bb[0], var_17c94bd4556610bb[1], radius, close_time);
  level thread namespace_f2edc2f859db17b9::function_1ba5643bacfcc530(circle, var_17c94bd4556610bb, var_17c94bd4556610bb, var_3d2a4c53ee9a4a87, radius, close_time);
  level utility::flag_wait("flag_remove_container_circle");
  circle brcirclemoveTo(var_17c94bd4556610bb[0], var_17c94bd4556610bb[1], var_3d2a4c53ee9a4a87, close_time);
  level thread namespace_f2edc2f859db17b9::function_1ba5643bacfcc530(circle, var_17c94bd4556610bb, var_17c94bd4556610bb, radius, var_3d2a4c53ee9a4a87, close_time);
  wait close_time;
  level notify(#"stop_circle");

  if(isDefined(circle)) {
    if(isDefined(circle.mapcircle)) {
      circle game_utility::questcircle_delete();
    }

    circle delete();
  }
}

function function_9f3699075fe11785() {
  level utility::flag_set("flag_multi_capture_event");
  namespace_f2edc2f859db17b9::function_dedbe8ae66600dd7("nm_overlord_capture_start", undefined, undefined);
  obj = % "hash_21b2b01c009d43d4";
  ob_story_mission_utils::function_689502f655e7322f(obj);
  var_3cfb25919f56dcd1 = namespace_f2edc2f859db17b9::function_3fc7f1f10018b737(360);
  ob_story_mission_utils::function_52b66f28b690b7cd(var_3cfb25919f56dcd1);
  level thread namespace_f2edc2f859db17b9::function_87419a1eee31a836(var_3cfb25919f56dcd1);
  waitframe();
  var_5d149d6906f605b8 = 0;
  level.var_ef60075745b69ef9 = 30;
  ob_story_mission_utils::function_315d79883d962ba7(var_5d149d6906f605b8, 3);
  level.var_d94a8b418a9c1345 namespace_261e6593c1f614bf::function_d84701041f6f95c2(1, 0, 100);
  level utility::flag_clear("flag_capture_zone_event_complete");
  level utility::flag_set("nightmare_encouter_active");
  a_structs = utility::getStructArray("struct_nm_cabin_capture_zone", "targetname");
  level notify(#"hash_8388ea7c64070130");

  for(i = 0; i < 3; i++) {
    if(i == 2) {
      level utility::flag_set("flag_enable_super_sprint");
    }

    level thread namespace_f2edc2f859db17b9::function_70467d6be224da52("nm_overlord_capture_next");
    level thread namespace_f2edc2f859db17b9::function_d0432fb12eb868b("nm_capture_select");
    level utility::flag_wait("flag_zone_picked");
    struct = level.var_19aecb756e2b7826;
    namespace_f2edc2f859db17b9::function_d0432fb12eb868b("nm_capture_single");
    var_b752c99efe14d6cc = namespace_f2edc2f859db17b9::function_b484cb1cc50eab74(struct, "nightmare_capture_zone_" + i);
    waitframe();
    level notify(#"hash_88c2b75df7fdf1aa");
    level thread function_24d54c0593e21c21("struct_capture_spawn_", i);
    thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a("encounter_gemini_nm_cabin_activity_" + i, "flag_capture_complete" + i);
    level.var_d94a8b418a9c1345 namespace_261e6593c1f614bf::function_d84701041f6f95c2(1, 0, 100);
    namespace_f2edc2f859db17b9::function_27b6e8fc4f843b8d(var_b752c99efe14d6cc, "flag_capture_complete" + i, 1, 128);
    level.var_d94a8b418a9c1345 namespace_261e6593c1f614bf::function_d84701041f6f95c2(1, 100, 100);
    var_5d149d6906f605b8++;
    level.var_d94a8b418a9c1345 ob_story_mission_utils::function_315d79883d962ba7(var_5d149d6906f605b8, 3);
    level utility::flag_clear("flag_zone_picked");

    if(var_5d149d6906f605b8 == 3) {
      continue;
    }

    namespace_f2edc2f859db17b9::function_d0432fb12eb868b("nm_capture_zone_end", "uin_sat_nightmare_capture_success");
    wait 3.5;
    level notify(#"hash_8388ea7c64070130");
  }

  wait 2;
  level utility::flag_clear("flag_enable_super_sprint");
  level utility::flag_clear("flag_multi_capture_event");
  level notify(#"hash_aefc5c470125baf8");
  level notify(#"hash_64413f8853d99e37");
  level utility::flag_set("flag_capture_zone_event_complete");
  level utility::flag_clear("nightmare_encouter_active");
  namespace_f2edc2f859db17b9::function_8ceb8d68eef92e5c("nm_overlord_capture_end", "nm_capture_zone_complete");
}

function function_24d54c0593e21c21(var_da77622685f957b9, i) {
  struct = utility::getStruct(var_da77622685f957b9 + i, "targetname");

  if(isDefined(struct)) {
    snd::play("evt_rozar_spawn_beam", struct.origin + (0, 0, 100));
  }

  level thread function_69fd7cd14ea350cf(var_da77622685f957b9 + i, "flag_capture_complete" + i);
  level thread function_69fd7cd14ea350cf(var_da77622685f957b9 + i, "flag_capture_complete" + i, "evt_gemini_spawn_beam_lp");
  level thread namespace_f2edc2f859db17b9::function_b6d3a782679229ae(var_da77622685f957b9 + i, "flag_capture_complete" + i);
  level thread namespace_f2edc2f859db17b9::function_b6d3a782679229ae(var_da77622685f957b9 + i, "flag_capture_complete" + i, "laser_spawn_vfx");
  waitframe();
  struct = utility::getStruct(var_da77622685f957b9 + i + "b", "targetname");

  if(isDefined(struct)) {
    snd::play("evt_rozar_spawn_beam", struct.origin + (0, 0, 100));
  }

  level thread function_69fd7cd14ea350cf(var_da77622685f957b9 + i + "b", "flag_capture_complete" + i);
  level thread function_69fd7cd14ea350cf(var_da77622685f957b9 + i + "b", "flag_capture_complete" + i, "evt_gemini_spawn_beam_lp");
  level thread namespace_f2edc2f859db17b9::function_b6d3a782679229ae(var_da77622685f957b9 + i + "b", "flag_capture_complete" + i);
  level thread namespace_f2edc2f859db17b9::function_b6d3a782679229ae(var_da77622685f957b9 + i + "b", "flag_capture_complete" + i, "laser_spawn_vfx");

  if(i > 0) {
    struct = utility::getStruct(var_da77622685f957b9 + i, "targetname");
    spawn_pos = getclosestpointonnavmesh(struct.origin + (randomfloatrange(-128, 128), randomfloatrange(-128, 128), 0));
    var_fa803fa3d91a61d = mp_agent::spawnnewagentaitype("sat_spawner_zombie_mangler_ob", spawn_pos, struct.angles, "team_two_hundred");
    var_fa803fa3d91a61d thread namespace_f2edc2f859db17b9::function_e86240e66825cb9("flag_capture_complete" + i);
  }
}

function function_69fd7cd14ea350cf(var_dc6a4b4b351da087, var_5ef721c0a6115cda, var_d6fc5011df0d9ea3 = "amb_cradle_tornado_rotation") {
  var_63333fc56644e6d1 = utility::getStruct(var_dc6a4b4b351da087, "targetname");

  if(!isDefined(var_63333fc56644e6d1)) {
    return;
  }

  loop_sound = snd::play(var_d6fc5011df0d9ea3, var_63333fc56644e6d1.origin + (0, 0, 100));
  level utility::flag_wait(var_5ef721c0a6115cda);
  snd::stop(loop_sound);
}

function function_164587671010675(a_structs) {
  level waittill(#"hash_e922679bd0f8dc18", struct);
  return struct;
}

function function_8d229c106934e88b(struct) {
  var_e066f233f7d93391 = utility::getStruct(struct.target, "targetname");
  offset = 8 * anglesToForward(vectortoangles(struct.origin - var_e066f233f7d93391.origin));
  interact = interaction::register_interact(var_e066f233f7d93391.origin + offset + (0, 0, 48), 40, &function_34b06fc37e740f4b, &"SAT_OB_STORY_MISSIONS/BUTTON_INTERACT_CAPTURE", undefined, undefined, undefined, "HINT_BUTTON");
  interact setuseholdduration(0);
  interact.prop_model = spawn("script_model", var_e066f233f7d93391.origin);
  interact.prop_model setModel("t10_zm_inclinator_gate_console");
  interact.prop_model.angles = var_e066f233f7d93391.angles;
  interact.prop_model hudoutlineenable("outline_nodepth_yellow");
  interact thread function_752894976189766d();
  interact function_acc819992a165c54();
  interact makeunusable();
  interact.prop_model hudoutlinedisable();
  level.var_19aecb756e2b7826 = struct;
  level utility::flag_set("flag_zone_picked");
}

function function_acc819992a165c54() {
  level endon(#"hash_aefc5c470125baf8");
  self waittill(#"hash_d2542fe4cd9acb8e");
}

function function_34b06fc37e740f4b(var_9d64a5e2cee72c8f) {
  self notify(#"hash_d2542fe4cd9acb8e");
  playsoundatpos(self.origin, "evt_gem_elevator_start_buzzer");
}

function function_752894976189766d() {
  level endon(#"hash_aefc5c470125baf8");
  self endon(#"hash_d2542fe4cd9acb8e");

  while(true) {
    level waittill(#"hash_88c2b75df7fdf1aa");
    self makeunusable();
    self.prop_model hudoutlinedisable();
    level waittill(#"hash_8388ea7c64070130");
    waitframe();
    self makeusable();
    self setCursorHint("HINT_BUTTON");
    self setuserange(40);
    self setHintString(&"SAT_OB_STORY_MISSIONS/BUTTON_INTERACT_CAPTURE");
    self.prop_model hudoutlineenable("outline_nodepth_yellow");
  }
}

function function_70fc55d3d8c97236(var_fcb964ac6f23a112, var_e04c0425c57a325, radius, var_5e77624b2a04adb5 = "sat_spawner_zombie_mimic_ob") {
  namespace_f2edc2f859db17b9::function_dedbe8ae66600dd7("nm_overlord_boss_start", "nm_boss_start");
  self.var_9be376218db54aba = "sat_ob_objectivemarker_nm_big_boss";
  var_fcb964ac6f23a112 = utility::getStruct(var_fcb964ac6f23a112, "targetname");
  var_e04c0425c57a325 = utility::getStructArray(var_e04c0425c57a325, "targetname");
  var_e04c0425c57a325 = arrayrandomize(var_e04c0425c57a325);
  level utility::flag_clear("nightmare_encouter_done");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_1d6c1f3ae5d084d5");
  level thread function_c346e2f66a295e35();
  var_a688b480c07f60ae = 1;
  level.var_6e647fb3a5766b09 = var_a688b480c07f60ae;
  level.var_ff552d2355510bb7 = 0;
  wait 1;
  level.var_a4a15fbaa276eed6 = 480;
  ob_story_mission_utils::function_52b66f28b690b7cd(level.var_a4a15fbaa276eed6);
  level.var_ef44add24a8b7878 = gettime();
  level thread namespace_f2edc2f859db17b9::function_87419a1eee31a836(level.var_a4a15fbaa276eed6);
  level.var_6300fea966601734 = [8, 12, 16, 20];
  level.var_193d16d74af520ea = 0.5;
  function_a25acb62ddab20e2("nm_minion_zombie", 1);
  playFX(level._effect["enemy_vfx"], var_e04c0425c57a325[0].origin);
  boss = mp_agent::spawnnewagentaitype(var_5e77624b2a04adb5, var_e04c0425c57a325[0].origin, var_e04c0425c57a325[0].angles, "team_two_hundred");
  level utility::flag_set("nightmare_encouter_active");
  level.var_708b855859e4538b = boss;
  level.var_708b855859e4538b.disallow_knockdown = 1;
  level.var_708b855859e4538b.var_24954f14e27b448d = 0;
  level.var_708b855859e4538b zombie_utils::function_dfae6a5bd222c586(&function_394894348fc20fa1);
  health = 0.5 + level.players.size * 0.25;
  level.var_708b855859e4538b namespace_f2edc2f859db17b9::function_d2101c607d6cab99(health);
  level.var_708b855859e4538b thread function_b3ba17bb26657bb5();
  level.var_708b855859e4538b thread namespace_f2edc2f859db17b9::function_b83d12f9d8a34899(level.var_708b855859e4538b.health, level.var_708b855859e4538b.maxhealth, "ob_boss_nm_callisto");
  level.var_b4c55b717993082b = ob_story_mission_utils::function_804834359f20ef5a(level.var_708b855859e4538b);
  function_2b8e3d3ae2a6414a(level.var_b4c55b717993082b, 0);
  boss waittill(#"death");

  if(isDefined(level.var_b4c55b717993082b)) {
    ob_story_mission_utils::function_356faab252b1720a(level.var_b4c55b717993082b);
  }

  level utility::flag_set("flag_zursa_dead");
  level thread namespace_f2edc2f859db17b9::function_70467d6be224da52("nm_overlord_boss_dead");
  level notify(#"hash_64413f8853d99e37");
  level utility::flag_clear("nightmare_encouter_active");
  level utility::flag_set("nightmare_encouter_done");
  level notify(#"hash_aefc5c470125baf8");
  self.var_9be376218db54aba = undefined;
  namespace_f2edc2f859db17b9::function_8ceb8d68eef92e5c("nm_overlord_boss_dead", "nm_boss_end");
}

function function_394894348fc20fa1(params) {
  if(self.var_d1ff3946eb35e51) {
    return 0;
  }

  return -1;
}

function function_c346e2f66a295e35() {
  start_radius = 4096;
  radius = 1600;
  close_time = 5;
  struct = utility::getStruct("struct_gemini_nm_cabin_circle", "targetname");
  var_17c94bd4556610bb = struct.origin;
  circle = namespace_f2edc2f859db17b9::function_21689e5c8bddd87c(var_17c94bd4556610bb, start_radius);
  circle brcirclemoveTo(var_17c94bd4556610bb[0], var_17c94bd4556610bb[1], radius, close_time);
  level thread namespace_f2edc2f859db17b9::function_1ba5643bacfcc530(circle, var_17c94bd4556610bb, var_17c94bd4556610bb, start_radius, radius, close_time);
  level utility::flag_wait("flag_zursa_dead");

  if(isDefined(circle)) {
    if(isDefined(circle.mapcircle)) {
      circle game_utility::questcircle_delete();
    }

    circle delete();
  }
}

function function_b3ba17bb26657bb5() {
  self endon(#"death");
  max_health = self.health;
  a_structs = utility::getStructArray("struct_nm_beehive", "targetname");
  a_structs = arrayrandomize(a_structs);
  level.var_d94a8b418a9c1345 thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a("encounter_gemini_nm_cabin_boss_1", "zursa_wave_1_done");

  while(self.health > max_health * 0.66) {
    waitframe();
  }

  level utility::flag_set("zursa_wave_1_done");
  function_fad663397d11e4d8("struct_nm_beehive_1");
  level notify(#"hash_7b07f949e74d7916");
  level.var_d94a8b418a9c1345 thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a("encounter_gemini_nm_cabin_boss_2", "zursa_wave_2_done");

  while(self.health > max_health * 0.33) {
    waitframe();
  }

  level utility::flag_set("zursa_wave_2_done");
  function_fad663397d11e4d8("struct_nm_beehive_2");
  level thread function_65164625139195b1();
  level notify(#"hash_7b07f949e74d7916");
  level thread function_d27693573d5e0f7f();
  level.var_d94a8b418a9c1345 thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a("encounter_gemini_nm_cabin_boss_3", "flag_zursa_dead");
}

function function_fad663397d11e4d8(var_37e3ecfdfec94ac1) {
  self endon(#"death");
  namespace_f2edc2f859db17b9::function_d0432fb12eb868b("nm_beehives");
  self.var_d1ff3946eb35e51 = 1;
  level.var_d94a8b418a9c1345 ob_story_mission_utils::function_689502f655e7322f(%"hash_4cbeedecd4e6bdd0");
  count = function_cf3f23bdc0b81c51();
  level.var_d94a8b418a9c1345 ob_story_mission_utils::function_315d79883d962ba7(0, count);
  current_time = gettime();
  duration = abs(current_time - level.var_ef44add24a8b7878);
  var_31688a0f3073df86 = int(duration / 1000);
  time_remaining = abs(level.var_a4a15fbaa276eed6 - var_31688a0f3073df86);
  level.var_d94a8b418a9c1345 ob_story_mission_utils::function_52b66f28b690b7cd(time_remaining);

  if(isDefined(level.var_b4c55b717993082b)) {
    level.var_d94a8b418a9c1345 ob_story_mission_utils::function_356faab252b1720a(level.var_b4c55b717993082b);
  }

  foreach(player in level.players) {
    player ob_story_mission_utils::function_c3ec2281422ef667();
  }

  a_structs = utility::getStructArray(var_37e3ecfdfec94ac1, "targetname");
  function_1a580cc14d69e5d1(a_structs);
  namespace_f2edc2f859db17b9::function_d0432fb12eb868b("nm_beehives_end");
  self.var_d1ff3946eb35e51 = 0;

  foreach(player in level.players) {
    player ob_story_mission_utils::function_8461cd72518a3a5b();
  }

  level.var_d94a8b418a9c1345 ob_story_mission_utils::function_689502f655e7322f(%"hash_1d6c1f3ae5d084d5");
  level.var_d94a8b418a9c1345 ob_story_mission_utils::function_315d79883d962ba7(0, 0);
  current_time = gettime();
  duration = abs(current_time - level.var_ef44add24a8b7878);
  var_31688a0f3073df86 = int(duration / 1000);
  time_remaining = abs(level.var_a4a15fbaa276eed6 - var_31688a0f3073df86);
  level.var_d94a8b418a9c1345 ob_story_mission_utils::function_52b66f28b690b7cd(time_remaining);
  level.var_b4c55b717993082b = level.var_d94a8b418a9c1345 ob_story_mission_utils::function_804834359f20ef5a(level.var_708b855859e4538b);
  function_2b8e3d3ae2a6414a(level.var_b4c55b717993082b, 0);
}

function function_33b2a585df9a7a09() {
  machete_target = self;
  prop_model = spawn("script_model", machete_target.origin);
  prop_model setModel("lm_offhand_wm_at_mine");
  prop_model hudoutlineenable("outline_nodepth_red");
  function_aa2386338119aeea(machete_target);
  prop_model delete();
}

function function_aa2386338119aeea(machete_target) {
  trigger = spawn("trigger_radius", self.origin, 0, 16, 16);

  while(true) {
    trigger waittill(#"trigger", ent);

    if(isPlayer(ent)) {
      iprintln("<dev string:x24>");

      break;
    }
  }

  namespace_abd9cac0d6bfeb1d::function_bfee43bcb0dcc192(machete_target);
}

function function_d27693573d5e0f7f() {
  var_1216222fa6e8d9c8 = getentitylessscriptablearray("cabin_machete_attack", #targetname);
  var_1216222fa6e8d9c8 = arrayrandomize(var_1216222fa6e8d9c8);

  for(i = 0; i < var_1216222fa6e8d9c8.size; i++) {
    if(!level utility::flag("flag_zursa_dead")) {
      namespace_abd9cac0d6bfeb1d::function_bfee43bcb0dcc192(var_1216222fa6e8d9c8[i], 1);
    }

    wait 7;
  }
}

function function_3c8a17513e90ef86() {
  level callback::add(#"player_damaged", &onplayerdamaged);
}

function onplayerdamaged(params) {
  attacker = params.eattacker;

  if(isDefined(attacker.model) && issubstr(attacker.model, "machete")) {
    thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", 3, undefined, self, undefined, undefined, 1);
  }
}

function function_7ec6b533931066b5() {
  function_3c8a17513e90ef86();
  var_1216222fa6e8d9c8 = getentitylessscriptablearray("cabin_machete_attack", #targetname);
  var_1216222fa6e8d9c8 = arrayrandomize(var_1216222fa6e8d9c8);

  foreach(machete_target in var_1216222fa6e8d9c8) {
    machete_target thread function_33b2a585df9a7a09();
  }
}

function function_1a580cc14d69e5d1(a_structs) {
  if(isDefined(level.var_708b855859e4538b)) {
    function_8fa9b34b8eab6add(level.var_708b855859e4538b);
    level.var_708b855859e4538b thread function_da0f47d09bf1fea();
  }

  level.var_708b855859e4538b thread function_e527fa962f4696f5();
  level.var_201dc34ee1e0fb1d = 0;
  a_structs = arrayrandomize(a_structs);
  count = function_cf3f23bdc0b81c51();

  for(i = 0; i < count; i++) {
    a_structs[i] thread function_b26efc30312841fa();
  }

  while(level.var_201dc34ee1e0fb1d < count) {
    waitframe();
  }

  function_438df5b82622ef34(level.var_708b855859e4538b);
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

function function_cf3f23bdc0b81c51() {
  count = 7;

  if(level.players.size == 1) {
    count = 2;
  }

  if(level.players.size == 2) {
    count = 4;
  }

  if(level.players.size == 3) {
    count = 6;
  }

  return count;
}

function function_e527fa962f4696f5() {
  boss = self;
  boss endon(#"death");
  level endon(#"hash_7b07f949e74d7916");

  while(true) {
    boss namespace_f2edc2f859db17b9::function_255e21ed34b285e4(0.02);
    playFXOnTag(level._effect["healing_wave"], boss, "tag_origin");
    wait 2;
  }
}

function function_b26efc30312841fa() {
  var_10ceb6b70c29c3b9 = self;
  prop_model = spawn("script_model", var_10ceb6b70c29c3b9.origin);
  prop_model setModel("decor_bee_hive_round_01");
  prop_model setCanDamage(1);
  prop_model hudoutlineenable("outline_nodepth_red");
  playFXOnTag(level._effect["beehive_vfx"], prop_model, "tag_origin");
  obj_id = level.var_d94a8b418a9c1345 ob_story_mission_utils::function_804834359f20ef5a(prop_model, 24);
  prop_model thread function_12e978d9a205068a();
  prop_model function_538b546a783ec281();
  playFX(level._effect["enemy_vfx"], self.origin);
  level thread function_82f252e702adf91b(self);
  stopFXOnTag(level._effect["beehive_vfx"], prop_model, "tag_origin");
  waitframe();
  prop_model notify(#"hash_f95ac2d606147a38");
  prop_model delete();
  level.var_201dc34ee1e0fb1d++;
  level.var_d94a8b418a9c1345 ob_story_mission_utils::function_356faab252b1720a(obj_id);
  count = function_cf3f23bdc0b81c51();
  level.var_d94a8b418a9c1345 ob_story_mission_utils::function_315d79883d962ba7(level.var_201dc34ee1e0fb1d, count);
}

function function_f4b17c2ca35b417b() {
  self endon(#"hash_f95ac2d606147a38");
  self endon(#"death");

  while(true) {
    namespace_f2edc2f859db17b9::function_72282522248ae734(self.origin, level.var_708b855859e4538b.origin + (0, 0, 64));
    wait 5;
  }
}

function function_538b546a783ec281() {
  hive = self;
  self.health = 200;

  while(true) {
    self waittill(#"damage", amount, attacker, direction_vec, damagelocation, meansofdeath, modelname, attachtagname, partname, dflags, objweapon, origin, angles, normal, inflictor, time);

    if(isPlayer(attacker)) {
      attacker damagefeedback::updatedamagefeedback("hitequip", self.health <= 0, 0, undefined, undefined, 1, undefined, undefined, undefined, undefined, undefined);

      if(self.health < amount) {
        self notify(#"hash_7f910d8df5f78766");
        break;
      }

      self.health -= amount;
    }
  }
}

function function_65164625139195b1() {
  if(level utility::flag("flag_darkops_beehive_fail")) {
    return;
  }

  iprintln("<dev string:x32>");

  level callback::callback(#"hash_669cc12736b86353", {
    #players: level.players
  });
}

function function_12e978d9a205068a() {
  self notify(#"hash_f95ac2d606147a38");
  self endon(#"deleted");
  self endon(#"hash_7f910d8df5f78766");
  wait 20;
  level utility::flag_set("flag_darkops_beehive_fail");

  iprintln("<dev string:x4b>");
}

function function_82f252e702adf91b(struct) {
  Parasite = mp_agent::spawnnewagentaitype("sat_spawner_zombie_parasite_ob", struct.origin, struct.angles, "team_two_hundred");
  Parasite thread namespace_f2edc2f859db17b9::function_e86240e66825cb9("nightmare_encouter_done");
}