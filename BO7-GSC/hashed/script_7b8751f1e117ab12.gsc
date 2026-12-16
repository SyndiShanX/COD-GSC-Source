/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7b8751f1e117ab12.gsc
**********************************************/

#using script_16555c1140262e45;
#using script_16d8789bae43669e;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using script_3256648b54dbcce4;
#using script_331ef457bc246ab7;
#using script_636bd827a012af12;
#using script_759295c47621f000;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\save;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_aries\mp_sat_ob_aries_audio;

#namespace namespace_f40e6bdd5c3aa94c;

function private autoexec __init__system__() {
  system::register(#"hash_3c56b077070a0927", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_ARIES_RIVER_BARGE";
  activity_common::registeractivitytype("OB_ARIES_RIVER_BARGE", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_ARIES_RIVER_BARGE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_ARIES_RIVER_BARGE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_ARIES_RIVER_BARGE", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_ARIES_RIVER_BARGE");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_d7c11cb1178f2905();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance function_26601a82ef41c5e();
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
    activity_instance thread function_bb2ea56c623df824(player);
  }
}

function function_d7c11cb1178f2905() {
  activity_instance = self;
  level utility::flag_set_array(["flag_river_barge_activity_begin", "flg_jungle_village_start_obj"]);
  activity_instance thread function_50ca4c126e1c5eec();
}

function function_26601a82ef41c5e() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  ob_story_mission_utils::function_6314f03dfe2adbc5(0);
  level.var_5fe1c01595a2e32b = ["ent_flag_jungle_clear_wp_1", "ent_flag_end_objective_secure_area_1_jungle", "ent_flg_jungle_minefield_complete"];
  activity_instance thread namespace_1f3f9eb1e9681da5::function_9dbeaf9ca833864(activity_instance, "player_catchup_river_barge", "player_catchup_river_barge_complete", 3);
  activity_instance thread function_4d46c3009c76f0c1();
  setDvar(@ "hash_4bc188e324733a72", 1);

  if(!isDefined(save::function_1c77864e253647fc().var_e38d71218638a518)) {
    save::function_1c77864e253647fc().var_e38d71218638a518 = [];
  } else if(save::function_1c77864e253647fc().var_e38d71218638a518.size > 0) {
    utility::flag_set_array(["flag_cargo_inspect_intro"]);
  }

  activity_instance function_4a56e51534d1d86a();
  activity_instance thread function_dad0286078036091();
  level thread namespace_828503b7950aaa5d::function_f9e55be640b4eb6();
  activity_instance thread function_6af4d46b877d952e();
  level thread namespace_7d9329bd579b518e::function_7a2e7db9891062df();
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_river_barge_weapon", "flag_aries_nightmare_intro_complete", 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_river_barge_equipment", "flag_aries_nightmare_intro_complete", 1);
  activity_instance thread ob_story_mission_utils::function_e6799e9a19df2365("s_river_barge_cache", %"hash_43f0ed9b2eb8b832", 2);
  level.var_7dc76fe81b04e969 = [];
  activity_instance thread function_5acdb04dfc45a066("shed", 0, "flag_river_barge_spawn_bots", "e_jungle_root_1");
  activity_instance thread function_5acdb04dfc45a066("island", 1, "flag_river_barge_spawn_bots", "e_jungle_root_1", "flg_jungle_root_1_dest");
  activity_instance thread function_5acdb04dfc45a066("church", 1, "flag_river_barge_spawn_church", "e_jungle_root_3", "flg_jungle_root_3_dest");
  activity_instance thread function_5acdb04dfc45a066("huts", 1, "flag_river_barge_spawn_huts", "e_jungle_root_2", "flg_jungle_root_2_dest");

  if(!utility::flag("flag_barge_vines_cleared")) {
    level waittill(#"hash_e3bce47d150649c7");
    level thread function_757fdcccf5e5971c("flag_river_village_enemies_defeated");
  }

  level utility::flag_wait_any("flag_aries_river_barge_trigger_vtol_scene", "flag_barge_vines_cleared");
  activity_instance thread function_d1d06238631d0a36();
  wait 15;
  level.var_7dc76fe81b04e969 = undefined;
  activity_instance thread function_a73d5d64609e750d("enc_fishingvillage_barge", "flag_river_base_barge_opened", 1);
  activity_instance thread function_a73d5d64609e750d("enc_fishingvillage_barge_periphery", "flag_river_base_barge_opened", 0);
  level utility::flag_set("flag_river_village_finalwave_spawned");
  struct = utility::getStruct("s_jungle_barge_container_interact_ref", "targetname");
  vol = getnoentvolumearray("vol_river_barge_enemies_right", "targetname");
  level waittill(#"hash_e3bce47d150649c7");
  activity_instance thread function_757fdcccf5e5971c("flag_river_village_finalwave_defeated");
  level utility::flag_wait("flag_river_base_barge_opened");
  level utility::flag_set("aries_river_base_complete");

  if(isDefined(level.var_7dc76fe81b04e969)) {
    level.var_7dc76fe81b04e969 = undefined;
  }
}

function function_bb2ea56c623df824(player) {
  activity_instance = self;

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    player ob_story_mission_utils::function_2383fc8bfc3074d2();
    player ob_story_mission_utils::function_288fdad79fa2a11();
  }
}

function function_50ca4c126e1c5eec() {
  namespace_828503b7950aaa5d::function_619b5a0410cf1a0a("e_river_trail_vtol", "delete");
}

function function_ceba7f16682e01fd() {}

function function_5acdb04dfc45a066(str_location, var_bcba299ae8b244f = 0, var_96df825e584af501, var_be8ba0881d6c60d7, var_c084b30efde2e6a5) {
  activity_instance = self;

  if(isarray(save::function_1c77864e253647fc().var_e38d71218638a518) && arraycontains(save::function_1c77864e253647fc().var_e38d71218638a518, var_be8ba0881d6c60d7)) {
    return;
  }

  if(isDefined(var_96df825e584af501)) {
    level utility::flag_wait(var_96df825e584af501);
  }

  var_cd2c633d6cf9028e = "enc_fishingvillage_" + str_location;
  activity_instance thread function_bc3b45c03f4d961a(var_cd2c633d6cf9028e, str_location);

  if(var_bcba299ae8b244f && isDefined(var_c084b30efde2e6a5)) {
    var_846e6d99745a127c = "enc_barge_" + str_location + "_reinforce";
    var_f6c65a642af1ec59 = "vol_river_fishingvillage_enemies_" + str_location + "_fallback";
    activity_instance thread function_212432fec44e1f54(var_846e6d99745a127c, var_c084b30efde2e6a5, var_f6c65a642af1ec59);
  }
}

function function_bc3b45c03f4d961a(var_99f71f87ff320085, str_location) {
  activity_instance = self;
  var_b55fe580dfaa919d = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_99f71f87ff320085, 1, 1, 1, 1);
  ai_spawn_director::function_71b3c575c1426546(var_b55fe580dfaa919d, &function_64883e1d4c7f600f, str_location);
  function_ef57f478f96b050c(var_b55fe580dfaa919d, 1);
  function_64ac8c4e752f4dca(var_b55fe580dfaa919d, 0);
  function_8f7c88b112137fdc(var_b55fe580dfaa919d, "flag_river_village_finalwave_spawned");
  level utility::flag_wait("flag_river_village_finalwave_defeated");
  function_64ac8c4e752f4dca(var_b55fe580dfaa919d, 1);
}

function function_64883e1d4c7f600f(requestid, userdata, agent, data) {
  level endon(#"story_mission_startpoint_called");
  data = function_9b649316adcccbaa(requestid);

  if(!isDefined(level.var_7dc76fe81b04e969)) {
    level.var_7dc76fe81b04e969 = [];
  }

  level.var_7dc76fe81b04e969 = arraycombineunique(level.var_7dc76fe81b04e969, [agent]);

  if(level.var_7dc76fe81b04e969.size > 0) {
    level notify(#"hash_e3bce47d150649c7");
  }

  if(userdata == "shed") {
    return;
  }

  var_ecc9650e2d305007 = "t_river_fishingvillage_" + userdata + "_fallback";
  var_3e8ffd1c444a5a2a = "vol_river_fishingvillage_enemies_" + userdata + "_fallback";
  agent thread function_8aa2a9de7882e924(var_ecc9650e2d305007, var_3e8ffd1c444a5a2a);
}

function function_8aa2a9de7882e924(var_a338198753bd83fc, var_b795533ca0c81487) {
  self endon(#"death");

  if(isDefined(var_a338198753bd83fc) && var_a338198753bd83fc != "no_trigger") {
    [var_3d496b8e78d7e0b3] = getnoentvolumearray(var_a338198753bd83fc, #targetname);
    var_3d496b8e78d7e0b3 waittill(#"trigger");
  }

  var_9d1b59f46addc91e = getnoentvolumearray(var_b795533ca0c81487, #targetname);
  var_82df36f723457186 = var_9d1b59f46addc91e[0];

  if(var_9d1b59f46addc91e.size > 1) {
    var_11c869d751a367d3 = var_9d1b59f46addc91e.size;
    var_6e05590a2e15edf9 = randomint(var_11c869d751a367d3);
    var_82df36f723457186 = var_9d1b59f46addc91e[var_6e05590a2e15edf9];
  }

  self setgoalpos(self.origin, 16);
  self setgoalvolumeauto(var_82df36f723457186);
}

function function_2bc9a9a1d3a942f6(requestid, userdata, agent, data) {
  level notify(#"hash_e3bce47d150649c7");
}

function function_757fdcccf5e5971c(str_flag) {
  activity_instance = self;
  activity_instance endon(#"aries_river_base_complete");

  while(level.var_7dc76fe81b04e969.size > 0) {
    wait 0.5;
    level.var_7dc76fe81b04e969 = utility::array_removedead_or_dying(level.var_7dc76fe81b04e969);
  }

  level utility::flag_set(str_flag);
}

function function_212432fec44e1f54(var_99f71f87ff320085, var_4c5820852620cef9, var_f6c65a642af1ec59) {
  level endon(var_4c5820852620cef9);

  while(!isDefined(level.var_e769d589cbe6b0a7) || level.var_e769d589cbe6b0a7 < 2) {
    wait 0.5;
  }

  activity_instance = self;
  var_b55fe580dfaa919d = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_99f71f87ff320085, 1, 1, 1, 1);
  ai_spawn_director::function_71b3c575c1426546(var_b55fe580dfaa919d, &function_8f8130415c33b20a, var_4c5820852620cef9);
  var_32c65b4b8c1e988c = ["no_trigger", var_f6c65a642af1ec59];
  ai_spawn_director::function_71b3c575c1426546(var_b55fe580dfaa919d, &function_a436e48a2b33c6de, var_32c65b4b8c1e988c);
  function_ef57f478f96b050c(var_b55fe580dfaa919d, 1);
  activity_instance thread function_8f7c88b112137fdc(var_b55fe580dfaa919d, "flag_river_village_finalwave_spawned");
}

function function_8f7c88b112137fdc(requestid, str_flag) {
  level utility::flag_wait(str_flag);
  data = function_9b649316adcccbaa(requestid);
  var_8844b11b777ba902 = 40;

  foreach(enemy in data.ai) {
    if(var_8844b11b777ba902 > 0) {
      vfx_cradle_burst = loadfxasset("vfx_sat_wc_ai_cradle_soldier_death_01");
      playFX(vfx_cradle_burst, enemy.origin);
      var_8844b11b777ba902--;
    }
  }

  wait 0.1;
  ai_spawn_director::function_c0dbeea93ba5e2fe(requestid, 0, 1);
}

function function_8f8130415c33b20a(requestid, userdata, agent, data) {
  level endon(#"story_mission_startpoint_called");
  data = function_9b649316adcccbaa(requestid);

  if(!isDefined(level.var_7dc76fe81b04e969)) {
    level.var_7dc76fe81b04e969 = [];
  }

  level.var_7dc76fe81b04e969 = arraycombineunique(level.var_7dc76fe81b04e969, [agent]);
}

function function_a436e48a2b33c6de(requestid, userdata, agent, data) {
  agent thread function_8aa2a9de7882e924(userdata[0], userdata[1]);
}

function function_a73d5d64609e750d(var_99f71f87ff320085, var_4c5820852620cef9, var_1183374a3443d528 = 0) {
  level endon(var_4c5820852620cef9);
  activity_instance = self;
  var_b55fe580dfaa919d = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_99f71f87ff320085, 1, 1, 1, 1);
  function_64ac8c4e752f4dca(var_b55fe580dfaa919d, 0);

  if(var_1183374a3443d528) {
    ai_spawn_director::function_71b3c575c1426546(var_b55fe580dfaa919d, &function_6e3c24abe4c5ae45, var_4c5820852620cef9);
    ai_spawn_director::function_5a08798970350207(var_b55fe580dfaa919d, &function_2bc9a9a1d3a942f6);
    function_ef57f478f96b050c(var_b55fe580dfaa919d, 1);
  }

  function_8f7c88b112137fdc(var_b55fe580dfaa919d, "flag_river_village_finalwave_defeated");
  level utility::flag_wait("flag_river_village_finalwave_defeated");
  function_64ac8c4e752f4dca(var_b55fe580dfaa919d, 1);
}

function function_6e3c24abe4c5ae45(requestid, userdata, agent, data) {
  level endon(#"story_mission_startpoint_called");

  if(!isDefined(level.var_7dc76fe81b04e969)) {
    level.var_7dc76fe81b04e969 = [];
  }

  level.var_7dc76fe81b04e969 = arraycombineunique(level.var_7dc76fe81b04e969, [agent]);

  if(agent.classname == "actor_sat_dawg_sm") {
    agent thread namespace_828503b7950aaa5d::function_5c470cf8fafe39f5("flag_player_on_barge_touching", 10);
    agent dawg_turret::function_a75141665eb9c25d(agent);
    thread function_431ccae35f2cce6(agent);
    [var_9340db67a0e6a733] = getnoentvolumearray("vol_river_barge_enemies_barge", #targetname);
    agent setgoalpos(agent.origin);
    agent setgoalvolumeauto(var_9340db67a0e6a733);
  }

  level utility::flag_set("flag_barge_final_dawg_spawned");
}

function function_431ccae35f2cce6(dawg) {
  while(!isDefined(dawg)) {
    waitframe();
  }

  while(isalive(dawg)) {
    wait 0.1;
  }

  level utility::flag_set("flag_river_barge_dawg_killed");
}

function function_d1d06238631d0a36() {
  activity_instance = self;
  activity_instance thread ob_story_mission_utils::function_273dfd9583646854("river_barge_vtol_1", undefined, 0, "flag_aries_river_barge_trigger_vtol_scene", 100, 300, 0, undefined, undefined, 1, 1, 384, undefined, 1);
}

function function_7cd81705b5b3efb7() {}

function function_6af4d46b877d952e() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  var_8aa4e2649f733ea = 1024;
  waitframe();
  activity_instance thread function_5c4e606f88f872f5(var_8aa4e2649f733ea);
}

function function_5c4e606f88f872f5(var_8aa4e2649f733ea) {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  waitframe();
  activity_instance thread ob_story_mission_utils::function_689502f655e7322f("ob_aries_investigate_the_barge_b_obj");
  level utility::flag_wait_or_timeout("flag_cargo_inspect_intro", 60);
  ob_story_mission_utils::function_df17069800bcd43();

  foreach(player in activity_instance.playerparticipants) {
    player notify(#"flag_cargo_inspect_intro");
    player notify(#"hash_1cae2a25bad4f195");
  }

  activity_instance thread function_a20ad379d10ef2ad(var_8aa4e2649f733ea);
}

function function_a20ad379d10ef2ad(var_8aa4e2649f733ea) {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"hash_1d7c60a791f839cf");
  activity_instance thread ob_story_mission_utils::function_689502f655e7322f("ob_aries_destroy_flowers_defeat_enemies");
  level utility::flag_set("flag_village_weakpoint_objective");
  var_350081e54157f2d8 = [];

  for(i = 1; i <= 3; i++) {
    var_ab5fb5147adb273d = "wp_s_weakpoint_village_" + i;
    var_67e33d847e4fccd1 = "flg_jungle_root_" + i + "_dest";

    if(!utility::flag(var_67e33d847e4fccd1)) {
      var_f68fc502bc32113a = [var_ab5fb5147adb273d, var_67e33d847e4fccd1, 0];
      var_350081e54157f2d8[var_350081e54157f2d8.size] = var_f68fc502bc32113a;
    }
  }

  level.var_25731c1d2290b64d = [];
  activity_instance thread namespace_828503b7950aaa5d::function_ef6698d52dee64dd(var_350081e54157f2d8, var_8aa4e2649f733ea);
  level utility::flag_wait("flag_barge_vines_cleared");
  ob_story_mission_utils::function_df17069800bcd43();
  activity_instance thread ob_story_mission_utils::function_689502f655e7322f("ob_aries_secure_the_barge_b_obj");
  var_f82866240047afe9 = utility::getStruct("struct_secure_barge_waypoint", "targetname");
  obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(var_f82866240047afe9.origin - (7, 0, 40));
  level utility::flag_wait("flag_river_village_finalwave_defeated");
  ob_story_mission_utils::function_df17069800bcd43();
  ob_story_mission_utils::function_356faab252b1720a(obj_id);
  activity_instance thread ob_story_mission_utils::function_689502f655e7322f("ob_aries_open_the_cargo_container_b_obj");
  var_c9d2653474c654e9 = utility::getStruct("s_waypoint_container_interact_objective", "targetname");
  obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(var_c9d2653474c654e9.origin);

  if(isDefined(level.var_25731c1d2290b64d)) {
    level.var_25731c1d2290b64d = undefined;
  }
}

function function_d466f5d0ede72810(var_a79ddcede649086d, scale = 0.3, duration = 3.5, rumble = "artillery_rumble_light", radius = 1024) {
  activity_instance = self;

  if(isDefined(var_a79ddcede649086d)) {
    switch (var_a79ddcede649086d) {
      case #"hash_74646bd75020892":
        var_74549326f54e2114 = "wp_s_weakpoint_village_1";
        break;
      case #"hash_f484e1e1f6f1a32d":
        var_74549326f54e2114 = "wp_s_weakpoint_village_2";
        break;
      default:
        var_74549326f54e2114 = "wp_s_weakpoint_village_3";
        break;
    }

    var_f5594f9951890a3d = utility::getStruct(var_74549326f54e2114, "targetname");
    nearbyplayers = utility::playersincylinder(var_f5594f9951890a3d.origin, radius);
  } else {
    nearbyplayers = level.players;
  }

  foreach(player in nearbyplayers) {
    player earthquakeforplayer(scale, duration, player.origin, radius);
    player playrumbleonpositionforclient(rumble, player.origin);
  }
}

function function_4a56e51534d1d86a() {
  activity_instance = self;

  if(!utility::flag("flag_cargo_inspect_intro") && !utility::flag("FLAG_BARGE_VO_FOLLOW_VINES")) {
    var_ca3c5845910b0b5d = utility::getStruct("wp_jungle_container_objective", "targetname");

    foreach(player in activity_instance.playerparticipants) {
      activity_instance thread namespace_828503b7950aaa5d::function_e6895f5efd1feb56(player, var_ca3c5845910b0b5d.origin, undefined, "sat_ob_objectivemarker_storymissionmain", player, "flag_cargo_inspect_intro", 60, 1600);
    }
  }
}

function function_aff7258558e2e2df() {}

function function_dad0286078036091() {
  activity_instance = self;
  level._effect["vine_death"] = loadfxasset("vfx_sat_mp_ob_aries_ivy_death_lrg_01");
  level._effect["barge_vine_door"] = loadfxasset("vfx_sat_mp_ob_aries_scr_vines_wall_destruction_01");
  level._effect["barge_vine_claw"] = loadfxasset("vfx_sat_mp_ob_aries_scr_root_hands_death_01");
  level.var_e769d589cbe6b0a7 = 0;
  level thread function_7f52bfe17939d9aa();
  level thread function_c8bdaddafb83a0a9();

  for(i = 1; i <= 3; i++) {
    activity_instance thread function_e69329df63c2cf22(i, "e_jungle_root_" + i, "flower_killed_" + i, "flg_jungle_root_" + i + "_dest", "weakpoint_vine_" + i, "b_weakpoint_clip_" + i);
  }

  while(level.var_e769d589cbe6b0a7 < 3) {
    wait 0.1;
  }

  namespace_828503b7950aaa5d::function_619b5a0410cf1a0a("e_jungle_barge_door_open", "hide");
  level utility::flag_set("flag_barge_vines_cleared");
  namespace_828503b7950aaa5d::function_619b5a0410cf1a0a("e_jungle_barge_root_blocker", "delete");
  activity_instance utility::delaythread(3, &function_d466f5d0ede72810, undefined, 0.25, 3, "artillery_rumble", 512);
  level utility::flag_wait("flag_river_village_finalwave_defeated");
  var_cc9dbb3fbaaec44e = utility::getStruct("s_jungle_barge_container_interact_ref");
  var_8713485142ad4620 = spawn("script_origin", var_cc9dbb3fbaaec44e.origin + (0, 0, 0));
  interact = interaction::register_interact(var_8713485142ad4620, 64, &namespace_828503b7950aaa5d::function_1fba812dff471090, &"sat_ob_story_missions_aries/interact_docks_container", undefined, undefined, undefined, "HINT_BUTTON");
  interact setuseholdduration("duration_medium");
  interact waittill(#"trigger", player);
  interact delete();
  level.var_855d7f7cba4d73e3 = player;
  level utility::flag_set("flag_river_base_barge_opened");

  if(isDefined(var_8713485142ad4620)) {
    var_8713485142ad4620 delete();
  }

  if(isDefined(level.var_1b637f5a618f1fed)) {
    level.var_1b637f5a618f1fed = undefined;
  }

  level utility::flag_wait("aries_river_base_complete");
}

function function_e69329df63c2cf22(index, var_be8ba0881d6c60d7, var_c98411469e07c9a0, var_517c7311488c9fed, var_3c609fa4ac42d88a, var_1e6949f1b96db47) {
  activity_instance = self;
  utility::flag_wait("scriptables_ready");

  if(isarray(save::function_1c77864e253647fc().var_e38d71218638a518) && arraycontains(save::function_1c77864e253647fc().var_e38d71218638a518, var_be8ba0881d6c60d7)) {
    activity_instance function_2dec89168f4c5e6d(index, var_be8ba0881d6c60d7, var_c98411469e07c9a0, var_517c7311488c9fed, var_3c609fa4ac42d88a, var_1e6949f1b96db47);
  } else {
    var_16130d7f9fdbedc2 = getscriptablearray(var_3c609fa4ac42d88a, #script_noteworthy)[0];
    var_338402dac7b2f6ac = namespace_43842f1ced49a5cb::function_de2c4d2ad5187aa6(var_be8ba0881d6c60d7, "closed");
    level thread function_604df862a935dd27(index);
    wait 1;
    var_338402dac7b2f6ac namespace_43842f1ced49a5cb::function_478504906294daf9("opening");
    var_338402dac7b2f6ac waittill(#"weak_point_destroyed");
    save::function_1c77864e253647fc().var_e38d71218638a518[save::function_1c77864e253647fc().var_e38d71218638a518.size] = var_be8ba0881d6c60d7;
    level utility::flag_set(var_c98411469e07c9a0);

    if(isDefined(var_1e6949f1b96db47)) {
      var_a40fdc6a10f0b69 = getEnt(var_1e6949f1b96db47, #targetname);

      if(isDefined(var_a40fdc6a10f0b69)) {
        var_a40fdc6a10f0b69 delete();
      }
    }

    activity_instance thread function_f5f586d5e8ab4fff(var_be8ba0881d6c60d7);
    activity_instance utility::delaythread(0.5, &function_d466f5d0ede72810, var_517c7311488c9fed);
    activity_instance thread function_288e3a0fd6a814a(var_517c7311488c9fed);
    level thread namespace_f5fc7cc26a37fd25::function_6e2c9dd3c2a93378(var_be8ba0881d6c60d7);

    if(var_be8ba0881d6c60d7 == "e_jungle_root_1") {
      utility::exploder("expl_vfx_vine_slide_01");
    } else if(var_be8ba0881d6c60d7 == "e_jungle_root_2") {
      utility::exploder("expl_vfx_vine_slide_02");
    } else if(var_be8ba0881d6c60d7 == "e_jungle_root_3") {
      utility::exploder("expl_vfx_vine_slide_03");
    }

    level utility::flag_set(var_517c7311488c9fed);
    var_16130d7f9fdbedc2 setscriptablepartstate("base", "dead");
    i = 100;

    while(i > 0) {
      var_936031835469cec0 = var_16130d7f9fdbedc2 function_cb497b712374573a(i);

      if(isDefined(var_936031835469cec0)) {
        playFXOnTag(level._effect["vine_death"], var_16130d7f9fdbedc2, var_936031835469cec0);
        wait 0.08;
      }

      i -= 2;
    }

    i = 1;

    while(i < 50) {
      var_936031835469cec0 = var_16130d7f9fdbedc2 function_cb497b712374573a(i);

      if(isDefined(var_936031835469cec0)) {
        playFXOnTag(level._effect["vine_death"], var_16130d7f9fdbedc2, var_936031835469cec0);
        wait 0.08;
      }

      i += 2;
    }
  }

  level.var_e769d589cbe6b0a7++;
}

function private function_2dec89168f4c5e6d(index, var_be8ba0881d6c60d7, var_c98411469e07c9a0, var_517c7311488c9fed, var_3c609fa4ac42d88a, var_1e6949f1b96db47) {
  activity_instance = self;
  var_16130d7f9fdbedc2 = getscriptablearray(var_3c609fa4ac42d88a, #script_noteworthy)[0];
  activity_instance thread function_682f84163e6b3bb7(var_be8ba0881d6c60d7, var_c98411469e07c9a0, var_1e6949f1b96db47);
  activity_instance thread function_288e3a0fd6a814a(var_517c7311488c9fed);
  activity_instance thread function_2c0c2f0f672423bf(index, var_16130d7f9fdbedc2);
}

function private function_682f84163e6b3bb7(var_be8ba0881d6c60d7, var_c98411469e07c9a0, var_1e6949f1b96db47) {
  var_338402dac7b2f6ac = namespace_43842f1ced49a5cb::function_de2c4d2ad5187aa6(var_be8ba0881d6c60d7, "dead");
  level utility::flag_set(var_c98411469e07c9a0);

  if(isDefined(var_1e6949f1b96db47)) {
    var_a40fdc6a10f0b69 = getEnt(var_1e6949f1b96db47, #targetname);

    if(isDefined(var_a40fdc6a10f0b69)) {
      var_a40fdc6a10f0b69 delete();
    }
  }
}

function private function_2c0c2f0f672423bf(index, var_16130d7f9fdbedc2) {
  var_16130d7f9fdbedc2 setscriptablepartstate("base", "dead");
  var_16130d7f9fdbedc2 hide();
  var_4447097a75e6472c = getEnt("e_jungle_root_collision_" + index, #targetname);
  var_56cf84db448aa3ad = getscriptablearray("vine_claw_" + index, #script_noteworthy);
  var_1f65c97a73de5883 = [];
  var_1f65c97a73de5883[var_1f65c97a73de5883.size] = var_4447097a75e6472c;

  while(true) {
    if(isDefined(var_4447097a75e6472c.target)) {
      var_4447097a75e6472c = getEnt(var_4447097a75e6472c.target, "targetname");
      var_1f65c97a73de5883[var_1f65c97a73de5883.size] = var_4447097a75e6472c;
    } else {
      break;
    }

    waitframe();
  }

  for(i = 0; i < var_1f65c97a73de5883.size; i++) {
    var_1f65c97a73de5883[i] delete();
    waitframe();
  }

  foreach(var_514041e713ec83b5 in var_56cf84db448aa3ad) {
    var_514041e713ec83b5 setscriptablepartstate("base", "dead");
  }
}

function function_288e3a0fd6a814a(var_a79ddcede649086d) {
  activity_instance = self;
  utility::flag_set(var_a79ddcede649086d);

  if(isDefined(var_a79ddcede649086d)) {
    var_74549326f54e2114 = "wp_s_weakpoint_village_3";

    switch (var_a79ddcede649086d) {
      case #"hash_74646bd75020892":
        var_74549326f54e2114 = "wp_s_weakpoint_village_1";
        break;
      case #"hash_f484e1e1f6f1a32d":
        var_74549326f54e2114 = "wp_s_weakpoint_village_2";
        break;
    }

    var_f5594f9951890a3d = utility::getStruct(var_74549326f54e2114, "targetname");

    foreach(obj_id in level.var_25731c1d2290b64d) {
      if(obj_id[1] == var_f5594f9951890a3d.origin) {
        if(getdvarint(@ "hash_4bc188e324733a72", 0)) {
          if(arraycontains(activity_instance.var_e2ea023d354f6c8c, obj_id[0])) {
            activity_instance ob_story_mission_utils::function_352aa3aab98a0618(obj_id[0]);
          }
        } else if(arraycontains(activity_instance.var_b8a81212f5cac515, obj_id[0])) {
          activity_instance ob_story_mission_utils::function_356faab252b1720a(obj_id[0]);
        }

        break;
      }
    }

    if(!utility::flag("flag_aries_river_barge_first_flower_destroyed")) {
      utility::flag_set("flag_aries_river_barge_first_flower_destroyed");
      activity_instance ob_story_mission_utils::function_df17069800bcd43();
      activity_instance thread ob_story_mission_utils::function_689502f655e7322f("ob_aries_final_weakpoint_arena");
    }
  }
}

function function_c8bdaddafb83a0a9() {
  level utility::flag_wait_all("flower_killed_1", "flower_killed_2", "flower_killed_3");
  level utility::flag_set("flag_aries_river_barge_trigger_vtol_scene");
}

function function_7f52bfe17939d9aa() {
  utility::flag_wait("scriptables_ready");
  Vines = getscriptablearray("barge_vine", #script_noteworthy);
  level utility::flag_wait("flag_barge_vines_cleared");

  foreach(var_16130d7f9fdbedc2 in Vines) {
    var_16130d7f9fdbedc2 setscriptablepartstate("base", "dead");
  }
}

function function_604df862a935dd27(index) {
  var_4447097a75e6472c = getEnt("e_jungle_root_collision_" + index, #targetname);
  var_1f65c97a73de5883 = [];
  var_1f65c97a73de5883[var_1f65c97a73de5883.size] = var_4447097a75e6472c;

  while(true) {
    if(isDefined(var_4447097a75e6472c.target)) {
      var_4447097a75e6472c = getEnt(var_4447097a75e6472c.target, "targetname");
      var_1f65c97a73de5883[var_1f65c97a73de5883.size] = var_4447097a75e6472c;
    } else {
      break;
    }

    wait 0.1;
  }

  switch (index) {
    case 1:
      level.var_b6decb4f5e255b2 = var_1f65c97a73de5883;
      break;
    case 2:
      level.var_b6debb4f5e2537f = var_1f65c97a73de5883;
      break;
    case 3:
      level.var_b6deab4f5e2514c = var_1f65c97a73de5883;
      break;
  }
}

function function_f5f586d5e8ab4fff(var_be8ba0881d6c60d7) {
  if(isDefined(var_be8ba0881d6c60d7)) {
    switch (var_be8ba0881d6c60d7) {
      case #"hash_4b092a5f936cb351":
        var_93c3f5d60258a2ab = level.var_b6decb4f5e255b2;
        level thread function_9405efe3e2004def(1, var_93c3f5d60258a2ab);
        break;
      case #"hash_4b09275f936cae98":
        var_93c3f5d60258a2ab = level.var_b6debb4f5e2537f;
        level thread function_9405efe3e2004def(2, var_93c3f5d60258a2ab);
        break;
      case #"hash_4b09285f936cb02b":
        var_93c3f5d60258a2ab = level.var_b6deab4f5e2514c;
        level thread function_9405efe3e2004def(3, var_93c3f5d60258a2ab);
        break;
    }
  }
}

function function_9405efe3e2004def(index, var_93c3f5d60258a2ab) {
  if(!isDefined(var_93c3f5d60258a2ab) || !isDefined(var_93c3f5d60258a2ab.size)) {
    return;
  }

  var_56cf84db448aa3ad = getscriptablearray("vine_claw_" + index, #script_noteworthy);
  var_1048a910ba9500aa = var_93c3f5d60258a2ab.size;
  var_515c4d3725eeebef = 360;
  var_e8785572b25d910a = var_515c4d3725eeebef / var_1048a910ba9500aa * 0.5;
  var_b52e37e0825037ca = var_e8785572b25d910a;
  var_b4bfbd5d7f87efff = 0;
  var_8d7375288266af39 = 0;

  for(x = 0; x < var_515c4d3725eeebef; x++) {
    var_3fbc9f2f662c6e81 = (1 - cos(x * 0.25)) * var_515c4d3725eeebef;

    if(var_3fbc9f2f662c6e81 > var_b52e37e0825037ca) {
      if(isDefined(var_93c3f5d60258a2ab[var_8d7375288266af39])) {
        var_93c3f5d60258a2ab[var_8d7375288266af39] delete();
        var_8d7375288266af39++;
        var_b52e37e0825037ca = var_e8785572b25d910a * (var_8d7375288266af39 + 1);
      }
    }

    wait 0.0166;

    if(x > 234 && !var_b4bfbd5d7f87efff) {
      foreach(var_514041e713ec83b5 in var_56cf84db448aa3ad) {
        var_514041e713ec83b5 setscriptablepartstate("base", "dead");
      }

      var_b4bfbd5d7f87efff = 1;
    }
  }
}

function private function_4d46c3009c76f0c1() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  utility::flag_wait("player_catchup_river_barge_complete");

  foreach(player in activity_instance.playerparticipants) {
    foreach(ent_flag in level.var_5fe1c01595a2e32b) {
      player utility::ent_flag_set(ent_flag);
    }
  }

  namespace_828503b7950aaa5d::function_449d53209415d945();
}