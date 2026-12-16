/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5495cf3ce62afcf3.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_4807fa09430c799f;
#using script_50fb9476adfdc82b;
#using script_636bd827a012af12;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using script_cea808c219d9690;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_fbf65215066afdce;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_e813f77d0bf12661", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_VIRGO_CARRIER_2";
  activity_common::registeractivitytype("OB_VIRGO_CARRIER_2", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_CARRIER_2", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_CARRIER_2", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_CARRIER_2", 3, &function_d4acef179eb9f9b2);
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_5a1c22bb672d5e58();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance function_25d97dcf21fa7bb1();
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");

  level notify(#"hash_44942599bc2c6056");
}

function function_7b253d2a921e4cbd() {}

function function_5a1c22bb672d5e58() {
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

function function_25d97dcf21fa7bb1() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  level thread namespace_61df759ff4848e08::function_2cf4aa180095060f("carrier_airdrop_3", "flag_virgo_harper_boss_2");
  level thread function_39e32eb32fcbab52();
  thread function_5f7bb44b1315a488();
  namespace_61df759ff4848e08::function_92a18d0f692a346b("OB_VIRGO_CARRIER_2");
  level utility::flag_wait("flag_virgo_carrier_2_done");
  activity_instance_common::endactivity(self, 1);
}

function function_39e32eb32fcbab52() {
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
    level.var_d084144714e08adc.health = var_147e7301976db302 * 0.666667;
    level.var_d084144714e08adc.maxhealth = var_147e7301976db302;
  }

  level thread function_899c150fbef10948();
  var_286c296047c12465 = ["double_slam", "attack_cradle", "attack_yell", "double_slam", "attack_cradle", "attack_yell", "attack_cradle"];
  scene_struct = utility::getStruct("scene_harper_boss", "targetname");
  level.var_1b427daee5caa57c = level.var_d084144714e08adc.maxhealth / 3;
  level.var_bf2e669910db962c = "flag_virgo_harper_boss_2";
  level thread OB_VIRGO_CARRIER_INTRO::function_430bfb34f5c4fc82(level.var_1b427daee5caa57c, "flag_virgo_harper_boss_2", 10);
  level utility::flag_set("flag_start_boss_fight_2");
  scene_struct thread OB_VIRGO_CARRIER_INTRO::function_778465ebc6028c3e();
  scene_struct scene::play(undefined, "enter_normal");
  scene_struct thread OB_VIRGO_CARRIER_INTRO::function_57dded51455ae5ae("flag_virgo_harper_boss_2", var_286c296047c12465);
  level utility::flag_wait("flag_virgo_harper_boss_2");
  level utility::flag_set("flag_spawn_encounter_2");
  scene_struct scene::play(undefined, "exit_agitated");
  level utility::flag_wait("flag_stop_encounter_2");
  level utility::flag_set("flag_virgo_carrier_2_done");
}

function function_5f7bb44b1315a488() {
  level utility::flag_wait("flag_spawn_encounter_2");
  wait 6;
  level thread namespace_61df759ff4848e08::function_fdd5b4c27ba17b79();
  thread OB_VIRGO_CARRIER_INTRO::function_39bacd7f36de7864(undefined, "zone_2_encounter", "flag_stop_encounter_2");
  struct = utility::getStruct("carrier_airdrop_3", "targetname");
  level utility::flag_wait_or_timeout("flag_carrier_combat_2_done", 60);
  level utility::flag_set("flag_stop_encounter_2");
}

function function_899c150fbef10948() {
  while(level.var_d084144714e08adc.health / level.var_d084144714e08adc.maxhealth > 0.5) {
    waitframe();
  }

  level utility::flag_set("flag_harper_at_50_percent");
}