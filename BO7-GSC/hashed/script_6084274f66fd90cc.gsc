/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6084274f66fd90cc.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_3edd59d0d3fc3262;
#using script_4807fa09430c799f;
#using script_50fb9476adfdc82b;
#using script_636bd827a012af12;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using script_7e49e414c2648d6f;
#using script_cea808c219d9690;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\hud_util;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_fbf65315066b0001;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_e813f67d0bf124ae", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_VIRGO_CARRIER_3";
  activity_common::registeractivitytype("OB_VIRGO_CARRIER_3", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_CARRIER_3", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_CARRIER_3", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_CARRIER_3", 3, &function_d4acef179eb9f9b2);
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_9dae1376f9d78367();
  }

  var_e04c0425c57a325 = utility::getStruct("scene_harper_boss", "targetname");
  var_e04c0425c57a325 namespace_83b3fe93c7a4b9b4::function_f50a10314e72caa1();
  var_e04c0425c57a325 namespace_83b3fe93c7a4b9b4::function_66e81c3fd801351d();
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance function_c8b4a5956fe9bd0();
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");

  level notify(#"hash_44942599bc2c6056");
}

function function_7b253d2a921e4cbd() {}

function function_9dae1376f9d78367() {
  var_e04c0425c57a325 = utility::getStruct("scene_harper_boss", "targetname");
  var_e04c0425c57a325 namespace_83b3fe93c7a4b9b4::function_f50a10314e72caa1();
  var_e04c0425c57a325 namespace_83b3fe93c7a4b9b4::function_66e81c3fd801351d();
  level thread namespace_61df759ff4848e08::function_4d8d0c30eb33cc73();
  level thread namespace_a445344683b95f2d::function_62378c0819bf51db();
  level thread OB_VIRGO_CARRIER_INTRO::function_d9ba5bc2905773d2();
  scene_struct = utility::getStruct("scene_harper_boss", "targetname");
  scene_struct scene::function_26e9262444e640fb(level, "slam_right", "Types_Prop", 1);
  scene_struct scene::function_26e9262444e640fb(level, "slam_left", "Types_Prop", 1);
  level.var_b46eb55b7c43aac9 = self;
  level.bubble = getEnt("harper_attack_orb", "targetname");
  level.var_c232b5b056184d71 = getEnt("harper_attack_orb_2", "targetname");
  level.var_38fffcf8c9c12b4 = level.bubble.origin;
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_weapon_carrier", undefined, 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("s_equip_carrier", undefined, 1, undefined, undefined, undefined);
}

function function_c8b4a5956fe9bd0() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  level thread function_8a078cd6a6593c1c();
  struct = utility::getStruct("struct_br_circle_start", "targetname");
  level thread namespace_61df759ff4848e08::function_8a4b5830e567ba87(struct);
  level utility::flag_set("flag_start_harper_gas_ring");
  namespace_61df759ff4848e08::function_92a18d0f692a346b("OB_VIRGO_CARRIER_3");
  level utility::flag_wait("flag_virgo_carrier_3_done");
  namespace_299913de46d0a77::mark_complete(level.players, #"virgo_complete");
  namespace_299913de46d0a77::function_a9b2a1107e88fc7f(level.players, "sat_wc_mission6and7", [#"aqua_complete", #"virgo_complete"]);

  if(ob::nightmare()) {
    ob_story_mission_utils::function_f20a9fe6c594f5b3(0);

    foreach(player in level.players) {
      player thread hud_util::fade_in(0.5, "white");
      player utility::callsharedfunc(#"hash_561b73e89e879cb7", #"hash_3fa3c8cca94e4308", "virgo");
    }

    level utility::flag_set("nm_virgo_loot_flag");
    origin = (41780, 29512, -132);
    angles = (0, 130, 0);
    ob_story_mission_utils::function_e1f7ae6f70c4b0c1(origin, angles, undefined, "OB_VIRGO_CARRIER_2");
  }

  activity_instance_common::endactivity(self, 1);
}

function function_8a078cd6a6593c1c() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  base_health = 150000;

  if(getdvarint(@ "hash_13a7aef9bf0d7d4c", 0)) {
    base_health = getdvarint(@ "hash_13a7aef9bf0d7d4c");
  }

  switch (level.players.size) {
    case 1:
      var_147e7301976db302 = base_health;
      break;
    case 2:
      var_147e7301976db302 = base_health * 2;
      break;
    case 3:
      var_147e7301976db302 = base_health * 3;
      break;
    case 4:
      var_147e7301976db302 = base_health * 4;
      break;
    default:
      var_147e7301976db302 = base_health;
      break;
  }

  level.var_59eff6329b71da12 = var_147e7301976db302 / 30;

  if(!isDefined(level.var_d084144714e08adc)) {
    level.var_d084144714e08adc = {};
    level.var_d084144714e08adc.health = var_147e7301976db302 / 3;
    level.var_d084144714e08adc.maxhealth = var_147e7301976db302;
  }

  var_54469e2e396bab8e = ["double_slam", "attack_yell", "palm_slam_left", "attack_cradle", "palm_slam_right", "attack_yell", "attack_cradle"];
  scene_struct = utility::getStruct("scene_harper_boss", "targetname");
  scene_struct scene::function_26e9262444e640fb(level, "slam_right", "Types_Prop", 1);
  scene_struct scene::function_26e9262444e640fb(level, "slam_left", "Types_Prop", 1);
  level.var_1b427daee5caa57c = 1;
  level.var_bf2e669910db962c = "flag_virgo_harper_boss_3";
  level thread OB_VIRGO_CARRIER_INTRO::function_430bfb34f5c4fc82(level.var_1b427daee5caa57c, "flag_virgo_harper_boss_3");
  level utility::flag_set("flag_start_boss_fight_3");
  scene_struct thread OB_VIRGO_CARRIER_INTRO::function_778465ebc6028c3e();
  scene_struct scene::play(undefined, "enter_normal");
  scene_struct thread OB_VIRGO_CARRIER_INTRO::function_57dded51455ae5ae("flag_virgo_harper_boss_3", var_54469e2e396bab8e);
  level thread function_e57c3eaa82f06e3f();
  level utility::flag_wait("flag_virgo_harper_boss_3");
  scene_struct thread scene::play(undefined, "attack_yell_react");
  wait 2.5;
  level notify(#"hash_44ab75d4712e2d31");
  scene_struct scene::stop();
  level.bubble hide();
  level thread namespace_61df759ff4848e08::function_b8af5219aca805ba();
  level thread ob_story_mission_utils::function_2686bb512b355040("OB_VIRGO_CARRIER_3");
  var_931318fed2d279b3 = utility::getStruct("struct_boss_outro", "targetname");
  level notify(#"hash_2e3ff762df82a737");
  level thread namespace_6d6019dc2e6fcbab::function_70013396bb42f6cc(level.players, "scene_sat_cin_virgo_carrier_boss_outro");

  if(!ob::nightmare()) {
    var_931318fed2d279b3 scene::play();
  } else {
    level utility::flag_set("nm_harper_boss_defeated");
    var_931318fed2d279b3 scene::play(undefined, undefined, "scene_sat_wc_s2_cin_virgo_carrier_boss_outro");
  }

  foreach(player in level.players) {
    player coop::function_bc948fc39bbbb4bc(1, "teleport_no_cinematic");
  }

  wait 2.5;
  level thread function_4775b6051a7e23e();

  foreach(player in level.players) {
    player coop::function_bc948fc39bbbb4bc(0, "teleport_no_cinematic");
  }

  foreach(player in level.players) {
    player utility::function_3097ce0f6896559b("virgo_carrier_3");
  }

  level utility::flag_set("flag_virgo_carrier_3_done");
  level notify(#"hash_df71b8095fda8006");
  level thread namespace_6d6019dc2e6fcbab::function_52bc8194809997e8(level.players, "scene_sat_cin_virgo_carrier_boss_outro");
}

function function_4775b6051a7e23e() {
  foreach(player in level.players) {
    player hud_util::fade_out(0, "white");
  }

  function_aa3cd643ac2c86cc();
}

function function_e57c3eaa82f06e3f() {
  while(level.var_d084144714e08adc.health > 25000) {
    waitframe();
  }

  iprintlnbold("<dev string:x24>");

  assets = [];
  distances = [];
  assets[assets.size] = "xcomp_c_sat_usa_npc_harper_boss_cradle";
  distances[distances.size] = 2000;
  assets[assets.size] = "xcomp_c_sat_usa_pl_red_proto";
  distances[distances.size] = 128;
  assets[assets.size] = "xcomp_c_sat_nzl_pl_rose_proto_cin";
  distances[distances.size] = 128;
  assets[assets.size] = "xcomp_c_sat_usa_pl_black_sp";
  distances[distances.size] = 128;
  assets[assets.size] = "xcomp_c_sat_usa_pl_maroon_proto";
  distances[distances.size] = 128;

  foreach(player in level.players) {
    player thread utility::player_prestream_assets("virgo_carrier_3", "model", assets, distances, -1);
  }
}