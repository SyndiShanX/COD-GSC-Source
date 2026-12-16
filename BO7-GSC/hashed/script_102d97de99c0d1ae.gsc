/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_102d97de99c0d1ae.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_21f6168ac622f17e;
#using script_2399696a9d953451;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using scripts\common\ai\aitypes\shared\zombie\zombie_emergence_spawning.gsc;
#using script_3baaedef64f29ab7;
#using script_49e4a4c208f44b76;
#using script_4a3480d2e0833b9b;
#using script_4c1e16e1162d066f;
#using script_4f9ce8d249a99f4a;
#using script_5fc1b76d5342bc8c;
#using script_5fe72c07c7c7fc91;
#using script_636bd827a012af12;
#using script_66878054d141dbc0;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_72c560c01b74f3db;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\emp_debuff;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\laststand;
#using scripts\mp\maps\mp_sat_ob_gemini\mp_sat_ob_gemini_audio;
#using scripts\mp\supers;
#using scripts\mp\teamrevive;

#namespace namespace_9d2446e9dc47c3c7;

function private autoexec __init__system__() {
  system::register(#"hash_fe15d604abcbc856", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_GEMINI_CABIN_BARRAGE";
  activity_common::registeractivitytype("OB_GEMINI_CABIN_BARRAGE", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_CABIN_BARRAGE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_CABIN_BARRAGE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_CABIN_BARRAGE", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_GEMINI_CABIN_BARRAGE");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_944f8b1ab9209ebb();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  var_936c9c8a932ef38 = activity_instance function_c528ae31c86a7ccc();

  if(var_936c9c8a932ef38) {
    activity_instance_common::endactivity(activity_instance, 1);
  }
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
    activity_instance thread function_cfef6b72dace8b52(player);
  }
}

function function_663a9214e7a9c323() {}

function function_944f8b1ab9209ebb() {
  activity_instance = self;
  activity_instance thread namespace_3e6626bdf8d0fbba::function_cb22040a105c067c(1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_cabin_pickups_equipment_wilderness", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1, undefined, 0.5, 1);
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_cabin_pickups_weapon_wilderness", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1);

  if(!level.is_squad_size_small) {
    activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_cabin_pickups_equipment_wilderness_large", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1, undefined, 0.5, 1);
    activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_cabin_pickups_weapon_wilderness_large", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1);
  }

  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_cabin_pickups_equipment_initialmcz", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1, undefined, 0.5, 1);
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_cabin_pickups_weapon_initialmcz", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1);

  if(!level.is_squad_size_small) {
    activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_cabin_pickups_equipment_initialmcz_large", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1, undefined, 0.5, 1);
    activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_cabin_pickups_weapon_initialmcz_large", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1, undefined, 0.5, 1);
  }

  activity_instance thread namespace_60d9b3cbf41663fe::function_b4dbb3fd9f18d7a2();
  activity_instance thread namespace_60d9b3cbf41663fe::function_6babdc48cee69335();
  namespace_3e6626bdf8d0fbba::function_34a3d0cff5de2d7d();
  namespace_3e6626bdf8d0fbba::function_dfcbf5f9b3b2e6a0();
  level namespace_111eb8cee3707891::function_86ebf122bc776db5(1);
  level.var_e07082c4f4aa4a97 = namespace_111eb8cee3707891::function_47e86714392d46b4("cabin_center_struct", 1400, 1);
  activity_instance thread namespace_3e6626bdf8d0fbba::function_fe0b04783865b1e7(level.var_e07082c4f4aa4a97);
  a_structs = utility::getStructArray("gemini_p2_adz_safety_teleport", "targetname");

  foreach(player in level.players) {
    player thread namespace_3e6626bdf8d0fbba::function_7da3d7491a75f0a8(a_structs);
  }
}

function function_c528ae31c86a7ccc() {
  activity_instance = self;
  level.activity_instance = activity_instance;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level endon(#"game_ended");

  if(isDefined(level.var_72db4c7435f864e9)) {
    level.var_72db4c7435f864e9 = undefined;
  }

  if(isDefined(level.var_34656df8ca05fc73)) {
    level.var_34656df8ca05fc73 = undefined;
  }

  if(isDefined(level.var_c126d17aaaff6464)) {
    level.var_c126d17aaaff6464 = undefined;
  }

  level.var_d53163b0ef2a4488 = 1;
  activity_instance childthread function_ccef03910379998f();
  activity_instance childthread namespace_e4f4a2557fbf8285::function_40764a6fb942b07d();
  activity_instance childthread namespace_60d9b3cbf41663fe::function_ae926e8ad8d5062();
  activity_instance childthread namespace_60d9b3cbf41663fe::function_e176d21ff78c394e();
  activity_instance childthread function_2bdf3a3e911ad061();
  level thread namespace_9ab9a6b7a34223f8::function_b6af37d7dd958b2a();
  level thread namespace_111eb8cee3707891::function_f94c18166de9f51d(level.var_e07082c4f4aa4a97.var_e57a27720b8d6564, undefined, 1400, 30);
  var_5f907fe80049458a = level.exclusionzones[level.var_e07082c4f4aa4a97.var_e0dd4b03666cb7e8];
  var_5f907fe80049458a thread exclusion_zones::function_a1a887e23f767ba0((2800, 2800, 0), 30);
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_cabin_pickups_weapon_barrage", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1, undefined, 0.5, 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_cabin_pickups_equipment_barrage", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1, undefined, 0.5, 1);

  if(!level.is_squad_size_small) {
    activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_cabin_pickups_weapon_barrage_large", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1, undefined, 0.5, 1);
    activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_cabin_pickups_equipment_barrage_large", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1, undefined, 0.5, 1);
  }

  var_cdf88c5b769a8c11 = utility::getStruct("s_barrage_mason_interact", "targetname");
  interact = interaction::register_interact(var_cdf88c5b769a8c11.origin, 64, &function_3ae456e129e50343, &"sat_ob_story_missions_gemini/interact_cabin_mason", undefined, undefined, undefined, "HINT_BUTTON");
  interact setuseholdduration("duration_medium");
  level utility::flag_wait("flag_cabin_barrage_check_on_alex_complete");
  level utility::flag_set("flag_cabin_barrage_survive_start");
  level callback::callback(#"hash_7997b0eb801d84d2", {
    #players: activity_instance.playerparticipants
  });
  activity_instance thread namespace_3e6626bdf8d0fbba::function_cb22040a105c067c(1);
  activity_instance childthread function_bb9e0dec345a3520();
  level utility::flag_wait("OB_GEMINI_CABIN_BARRAGE_COMPLETE");
  level callback::callback(#"hash_884b94c9cf815737", {
    #players: activity_instance.playerparticipants
  });
  activity_instance thread namespace_60d9b3cbf41663fe::function_a974af795d487a10();
  utility::delaythread(2, &function_365f142eaf6cdf42);

  if(level callback::exists(#"player_laststand", &function_990f1260b61ff451)) {
    level callback::remove(#"player_laststand", &function_990f1260b61ff451);
  }

  level.onsquadeliminated = activity_instance.var_38056ced8afa8351 ?? &ob_gametype_story_mission::function_1fb9ccca3958dbb2;
  activity_instance.var_38056ced8afa8351 = undefined;
  return true;
}

function private function_3ae456e129e50343(player) {
  level utility::flag_set("flag_cabin_barrage_check_on_alex_start");
  self makeunusable();
}

function function_cfef6b72dace8b52(player) {
  activity_instance = self;
  player thread namespace_3e6626bdf8d0fbba::function_a1f6804b27ef0d0e("OB_GEMINI_CABIN_BARRAGE_COMPLETE", 0);

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {}
}

function function_1a84e8f79107b9b8() {}

function function_bb9e0dec345a3520() {
  activity_instance = self;
  function_6a5c82ae479b5c81();
  activity_instance.var_e521341747d186ca = 0;
  activity_instance.var_64239142c93ebf88 = 0;
  waitframe();
  activity_instance function_7c3de40e2a1a865d();
  activity_instance.var_37a5927841369c01 = 1;
  waitframe();
  activity_instance function_8072079989afca4e();
}

function function_6a5c82ae479b5c81() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  activity_instance.var_dde749ff66e9c50c = ai_spawn_director::function_80502e55e6a8229a("defend_barrage_waves");
  function_ef57f478f96b050c(activity_instance.var_dde749ff66e9c50c, 1);
  ai_spawn_director::function_71b3c575c1426546(activity_instance.var_dde749ff66e9c50c, &function_5ee4a8c5e0f8852b, activity_instance);
  ai_spawn_director::function_53289c032f506bb1(activity_instance.var_dde749ff66e9c50c, &function_50559b4babad0a56, activity_instance);
  ai_spawn_director::function_c99d360d62c49a9c(activity_instance.var_dde749ff66e9c50c, &function_e234e0613724bf6f, activity_instance);
  ai_spawn_director::function_5ee28426adb3b64b(activity_instance.var_dde749ff66e9c50c, &function_340327de6a6663fd, activity_instance);
  ai_spawn_director::function_5a08798970350207(activity_instance.var_dde749ff66e9c50c, &function_829ddd8b0b1fabff, activity_instance);
  activity_instance.request_id = ai_spawn_director::function_80502e55e6a8229a("defend_barrage_flood");
  function_ef57f478f96b050c(activity_instance.request_id, 1);
  ai_spawn_director::function_71b3c575c1426546(activity_instance.request_id, &function_5ee4a8c5e0f8852b, activity_instance);
  ai_spawn_director::function_53289c032f506bb1(activity_instance.request_id, &function_2cfcd6cd7935c0df, activity_instance);
  ai_spawn_director::function_c99d360d62c49a9c(activity_instance.request_id, &function_396655aeee87986a, activity_instance);
  ai_spawn_director::function_5ee28426adb3b64b(activity_instance.request_id, &function_96a9fc8773437900, activity_instance);
}

function function_17e5328f9bac452() {}

function function_7c3de40e2a1a865d() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  activity_instance.var_dc3fee4cc28a6b0a = 1;
  function_1a9d724a960fa19d(activity_instance.var_dde749ff66e9c50c, "Wave1", 1);
  var_5f81aced2f5d2e51 = utility::getStruct("cabin_center_struct", "targetname");
  earthquake(0.4, 1.25, var_5f81aced2f5d2e51.origin, 1500);
  playrumbleonposition("artillery_rumble_light", var_5f81aced2f5d2e51.origin);
  activity_instance thread function_e1144fbe3ab21df9(1);
  activity_instance.var_599d6e1aa56cd1a8 = 1;
  activity_instance.var_4513a97242d9f897 = 1;
  level utility::flag_set("flag_cabin_barrage_wave1_begin");
  activity_instance waittill(#"hash_313dd03e9e43d05f");
  activity_instance function_39086eb217816795(undefined, "flag_cabin_barrage_wave1_complete");
  level utility::flag_set("flag_cabin_barrage_wave1_complete");
  wait 6;
  level utility::flag_wait_or_timeout("FLAG_TRIG_CABIN_BARRAGE_WAVE2_NEAR", 7.5);
  function_1a9d724a960fa19d(activity_instance.var_dde749ff66e9c50c, "Wave1", 0);
  function_1a9d724a960fa19d(activity_instance.var_dde749ff66e9c50c, "Wave2", 1);
  var_5f81aced2f5d2e51 = utility::getStruct("cabin_center_struct", "targetname");
  earthquake(0.4, 1.25, var_5f81aced2f5d2e51.origin, 1500);
  playrumbleonposition("artillery_rumble_light", var_5f81aced2f5d2e51.origin);
  activity_instance thread function_e1144fbe3ab21df9(2);
  activity_instance.var_599d6e1aa56cd1a8 = 1;
  activity_instance.var_4513a97242d9f897 = 1;
  level utility::flag_set("flag_cabin_barrage_wave2_begin");
  activity_instance waittill(#"hash_313dd03e9e43d05f");
  activity_instance function_39086eb217816795(0, "flag_cabin_barrage_wave2_complete");
  level utility::flag_set("flag_cabin_barrage_wave2_complete");
  wait 10;
  activity_instance.var_dc3fee4cc28a6b0a = 0;
}

function private function_39086eb217816795(var_ad8a031490e5478a = 2, var_68b32a8bafee7061) {
  activity_instance = self;
  level endon(var_68b32a8bafee7061);
  activity_instance childthread function_1b79b3c9a19344df(var_ad8a031490e5478a, var_68b32a8bafee7061);

  if(true) {
    msg = activity_instance utility::waittill_notify_or_timeout_return("NOTIFY_BARRAGE_WAVE_CLEARED", 120);

    if(msg == "timeout") {
      iprintlnbold("<dev string:x24>");

      var_f0884db07cf9f4fc = getaiarray("team_two_hundred");

      if(var_f0884db07cf9f4fc.size > 0) {
        foreach(ai in var_f0884db07cf9f4fc) {
          if(isDefined(ai)) {
            ai kill();
          }
        }
      }
    }

    return;
  }

  activity_instance waittill(#"NOTIFY_BARRAGE_WAVE_CLEARED");
}

function private function_1b79b3c9a19344df(var_ad8a031490e5478a = 2, var_68b32a8bafee7061) {
  activity_instance = self;
  activity_instance endon(var_68b32a8bafee7061);

  for(remaining = ai_spawn_director::function_5d069e637e2d0a05(activity_instance.var_dde749ff66e9c50c); remaining.size > var_ad8a031490e5478a; remaining = utility::array_removedead_or_dying(remaining)) {
    wait 0.1;
  }

  activity_instance notify(#"NOTIFY_BARRAGE_WAVE_CLEARED");
}

function function_8072079989afca4e() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  level utility::flag_set("flag_cabin_barrage_flood_begin");
  activity_instance.var_45aed4e0bf4e771c = [];
  activity_instance.var_ab7d45a94ab811cf = 1.3;
  activity_instance.var_3cf923b98b1e9fb2 = 14;
  activity_instance thread function_d3c056ce5f363d11();
  activity_instance thread function_8dee2fb70b2f1b10();
  activity_instance thread function_cc55a8476a750166();

  while(activity_instance.var_37a5927841369c01) {
    activity_instance.should_spawn = 1;
    activity_instance.var_45aed4e0bf4e771c = utility::array_removedead_or_dying(activity_instance.var_45aed4e0bf4e771c);

    if(activity_instance.var_45aed4e0bf4e771c.size < 8) {
      wait 0.1;
      continue;
    }

    if(activity_instance.var_45aed4e0bf4e771c.size < activity_instance.var_3cf923b98b1e9fb2) {
      wait activity_instance.var_ab7d45a94ab811cf;
      continue;
    }

    wait randomfloatrange(activity_instance.var_ab7d45a94ab811cf + 0.55, activity_instance.var_ab7d45a94ab811cf + 1.1);
  }

  request_id = ai_spawn_director::function_80502e55e6a8229a("defend_barrage_flood");
  function_17ee483eb76a9759(request_id, 1);

  iprintlnbold("<dev string:x39>");

  level utility::flag_set("flag_cabin_barrage_flood_complete");
  level utility::flag_set("OB_GEMINI_CABIN_BARRAGE_COMPLETE");
  activity_instance notify(#"NOTIFY_BARRAGE_PLAYERS_ELIMINATED");
}

function function_d3c056ce5f363d11() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  activity_instance.var_38056ced8afa8351 = level.onsquadeliminated;
  level.onsquadeliminated = &function_997135e21bf47924;

  if(!level callback::exists(#"player_laststand", &function_990f1260b61ff451)) {
    level callback::add(#"player_laststand", &function_990f1260b61ff451);
  }

  msg = activity_instance utility::waittill_notify_or_timeout_return("NOTIFY_BARRAGE_PLAYERS_ELIMINATED", 60);
  level.var_daa8e6704828e14f = 1;

  if(level.players.size > 0) {
    squad = teams::function_72b89edf6b47c40a(level.players[0]);
  }

  if(msg == "timeout") {
    foreach(player in level.players) {
      if(isalive(player) && !player::isinlaststand(player)) {
        player dodamage(9999, player.origin, player, undefined, "MOD_EXPLOSIVE");
      }
    }

    if(squad) {
      squad thread function_997135e21bf47924(level.players, 0);
    }
  }

  while(level.var_d5275206e2c2606c) {
    waitframe();
  }

  activity_instance.var_37a5927841369c01 = 0;
  activity_instance notify(#"hash_4db7d8af0a6d51a");
}

function function_990f1260b61ff451(params) {
  player = self;
  player.var_58470909b20d06f7 = player laststand::function_7072b516e6cffb7c();
  player laststand::function_39844c1e879cc048(0);
  superref = supers_mp::getcurrentsuperref();

  if(superref == "super_survival_life_drain") {
    player val::set("gemini_cabin_barrage", "supers", 0);
    player supers_mp::setsuperexpended(1, #"default");
  }
}

function function_8dee2fb70b2f1b10() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  var_5f81aced2f5d2e51 = utility::getStruct("cabin_center_struct", "targetname");

  for(var_36ffee45bee14163 = 0; var_36ffee45bee14163 < 4; var_36ffee45bee14163++) {
    activity_instance notify("Checkpoint " + var_36ffee45bee14163);
    wait 15;
    earthquake(0.325, 1, var_5f81aced2f5d2e51.origin, 1000);
    playrumbleonposition("artillery_rumble_light", var_5f81aced2f5d2e51.origin);

    if(var_36ffee45bee14163 == 0) {
      activity_instance thread function_e1144fbe3ab21df9(3);
      continue;
    }

    activity_instance thread function_e1144fbe3ab21df9(4);
  }
}

function function_cc55a8476a750166() {
  activity_instance = self;
  activity_instance endon(#"hash_4db7d8af0a6d51a", #"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  var_fa3d34830d62b824 = ["Barrage1", "Barrage2", "Barrage3"];
  function_1a9d724a960fa19d(activity_instance.request_id, var_fa3d34830d62b824[0], 1);
  level thread namespace_111eb8cee3707891::function_f94c18166de9f51d(level.var_e07082c4f4aa4a97.var_e57a27720b8d6564, undefined, 475, 69);
  var_5f907fe80049458a = level.exclusionzones[level.var_e07082c4f4aa4a97.var_e0dd4b03666cb7e8];
  var_5f907fe80049458a thread exclusion_zones::function_a1a887e23f767ba0((950, 950, 0), 69);
  activity_instance waittill(#"hash_c70543179e179d74");
  function_1a9d724a960fa19d(activity_instance.request_id, var_fa3d34830d62b824[0], 0);
  function_1a9d724a960fa19d(activity_instance.request_id, var_fa3d34830d62b824[1], 1);
  activity_instance.var_ab7d45a94ab811cf -= 0.35;
  activity_instance.var_3cf923b98b1e9fb2 += 8;
  activity_instance.var_e521341747d186ca++;
  activity_instance.var_64239142c93ebf88++;
  activity_instance waittill(#"hash_c70546179e17a28d");
  level thread namespace_111eb8cee3707891::function_f94c18166de9f51d(level.var_e07082c4f4aa4a97.var_e57a27720b8d6564, undefined, 1, 30);
  var_5f907fe80049458a = level.exclusionzones[level.var_e07082c4f4aa4a97.var_e0dd4b03666cb7e8];
  var_5f907fe80049458a thread exclusion_zones::function_a1a887e23f767ba0((2, 2, 0), 30);
  function_1a9d724a960fa19d(activity_instance.request_id, var_fa3d34830d62b824[1], 0);
  function_1a9d724a960fa19d(activity_instance.request_id, var_fa3d34830d62b824[2], 1);
  activity_instance.var_ab7d45a94ab811cf -= 0.35;
  activity_instance.var_3cf923b98b1e9fb2 += 8;
  activity_instance.var_e521341747d186ca++;
  activity_instance.var_64239142c93ebf88++;
  activity_instance waittill(#"hash_c70545179e17a0da");
  activity_instance.var_ab7d45a94ab811cf -= 0.35;
  activity_instance.var_3cf923b98b1e9fb2 += 8;
  activity_instance.var_e521341747d186ca++;
  activity_instance.var_64239142c93ebf88++;
}

function function_365f142eaf6cdf42() {
  activity_instance = self;
  namespace_111eb8cee3707891::function_a5e080cd4acacc53(level.var_e07082c4f4aa4a97.var_e57a27720b8d6564);
  var_5f907fe80049458a = level.exclusionzones[level.var_e07082c4f4aa4a97.var_e0dd4b03666cb7e8];
  exclusion_zones::function_5fc2ac1152c0aa19(var_5f907fe80049458a);
  waitframe();
  var_399a0f97e8cb8e0b = utility::getStruct("cabin_center_struct", "targetname");
  namespace_3e6626bdf8d0fbba::function_b95c324c7b2d9f63(var_399a0f97e8cb8e0b.origin, 8000, undefined, level.var_45aed4e0bf4e771c);
  namespace_76de21d55cf80789::function_2574b40bde3bd456(1);

  if(level.var_492a62fa4feeaff3) {
    foreach(var_e101926da62a7bf7 in level.var_492a62fa4feeaff3) {
      destroynavrepulsor(var_e101926da62a7bf7);
    }
  }

  level.var_492a62fa4feeaff3 = undefined;
  activity_instance thread function_cf0a508181692e53();
}

function function_98e9d1924b747028() {}

function private function_2cfcd6cd7935c0df(requestid, userdata) {
  if(!userdata.var_37a5927841369c01) {
    function_b43716082f77e5e5(requestid);
    return true;
  }

  return false;
}

function private function_50559b4babad0a56(requestid, userdata) {
  return !userdata.var_dc3fee4cc28a6b0a;
}

function private function_396655aeee87986a(requestid, userdata) {
  return userdata.should_spawn;
}

function private function_e234e0613724bf6f(requestid, userdata) {
  return userdata.var_599d6e1aa56cd1a8;
}

function private function_96a9fc8773437900(request_id, userdata) {
  userdata.should_spawn = 0;
  function_fbe9bb47edbe2d7c(request_id);
}

function private function_340327de6a6663fd(request_id, userdata) {
  userdata.var_599d6e1aa56cd1a8 = 0;
  function_fbe9bb47edbe2d7c(request_id);
}

function private function_829ddd8b0b1fabff(request_id, userdata) {
  remaining = ai_spawn_director::function_5d069e637e2d0a05(request_id);
  userdata notify(#"hash_313dd03e9e43d05f");
  userdata.var_4513a97242d9f897 = 0;
}

function function_b6a39f84f1c0b92c() {}

function private function_5ee4a8c5e0f8852b(requestid, userdata, agent, data) {
  agent endon(#"death");
  var_399a0f97e8cb8e0b = utility::getStruct("cabin_center_struct", "targetname");
  agent setgoalpos(var_399a0f97e8cb8e0b.origin, 1000);
  agent function_fa32376aaa88a7a2(var_399a0f97e8cb8e0b.origin, 5280);
  var_dab8ee3ab62993b0 = randomintrange(0, 10) + userdata.var_e521341747d186ca;

  if(var_dab8ee3ab62993b0 > 8 && level utility::flag("flag_cabin_barrage_flood_begin")) {
    var_b533e15a443f39ec = "super_sprint";
  } else if(var_dab8ee3ab62993b0 > 4 && level utility::flag("flag_cabin_barrage_wave2_begin")) {
    var_b533e15a443f39ec = "sprint";
  } else {
    var_b533e15a443f39ec = "run";
  }

  agent zombie_utils::function_a8ce00e0448cb6f0(var_b533e15a443f39ec, "Barrage", 25);

  if(level utility::flag("flag_cabin_barrage_flood_begin")) {
    var_2e41f2101df90dd0 = "difficulty_med";
  } else {
    var_2e41f2101df90dd0 = "difficulty_low";
    agent val::set("barrage_spawn", "allow_dismember", 0);
  }

  agent ob_story_mission_utils::function_ac2a2440f56b2342(var_2e41f2101df90dd0);
  agent namespace_659599414270bd0a::function_80623a2279a4d888();
  agent val::set("barrage_spawn", "dont_evolve");
  agent utility::ent_flag_set("ghoul_evolve_disabled");
  agent forcethreatupdate();

  if(!level utility::flag("flag_cabin_barrage_wave1_complete")) {
    userdata.var_599d6e1aa56cd1a8 = 0;
  }

  if(!level utility::flag("flag_cabin_barrage_wave2_complete")) {
    userdata.var_599d6e1aa56cd1a8 = 0;
  }

  if(level utility::flag("flag_cabin_barrage_flood_begin")) {
    userdata.should_spawn = 0;
    userdata.var_45aed4e0bf4e771c[userdata.var_45aed4e0bf4e771c.size] = agent;
  }

  agent thread function_390e79cb196862c6(var_b533e15a443f39ec);
}

function private function_390e79cb196862c6(var_b533e15a443f39ec = "run") {
  agent = self;
  agent endon(#"death");
  var_a8e8b7b08c3d7f84 = 0;

  while(true) {
    if(agent utility::ent_flag("adz_active") && !var_a8e8b7b08c3d7f84) {
      var_423993adf5071246 = "super_sprint";

      switch (var_b533e15a443f39ec) {
        case #"hash_bdea5e7441323370":
          var_423993adf5071246 = "run";
          break;
        case #"hash_9710f96c58beeaaa":
          var_423993adf5071246 = "sprint";
          break;
        case #"hash_eb06fed69a41dab5":
        default:
          var_423993adf5071246 = "super_sprint";
          break;
      }

      agent zombie_utils::function_a8ce00e0448cb6f0(var_423993adf5071246, "Barrage", 25);
      var_a8e8b7b08c3d7f84 = 1;
    } else if(!agent utility::ent_flag("adz_active") && var_a8e8b7b08c3d7f84) {
      agent zombie_utils::function_a8ce00e0448cb6f0(var_b533e15a443f39ec, "Barrage", 25);
      var_a8e8b7b08c3d7f84 = 0;
    }

    wait 1;
  }
}

function function_9e0f0cbb40f0bfe6() {}

function private function_ccef03910379998f() {
  activity_instance = self;
  ob_story_mission_utils::function_689502f655e7322f("OB_GEMINI_CABIN_RETURN");
  namespace_261e6593c1f614bf::function_759924b87215156b(0, 1, level.players);
  activity_instance.obj_id = namespace_3e6626bdf8d0fbba::function_70fecc661764c00a("s_barrage_mason_interact", undefined, 32, "targetname", "sat_ob_objectivemarker_storymissionmain");
  level utility::flag_wait("flag_cabin_barrage_check_on_alex_start");
  namespace_261e6593c1f614bf::function_759924b87215156b(1, 1, level.players);
  level utility::flag_wait("flag_cabin_barrage_wave1_callout");
  ob_story_mission_utils::function_df17069800bcd43();
  ob_story_mission_utils::function_356faab252b1720a(activity_instance.obj_id);
  namespace_261e6593c1f614bf::function_759924b87215156b(0, 0, level.players);
  waitframe();
  ob_story_mission_utils::function_689502f655e7322f("OB_GEMINI_CABIN_BARRAGE");
  var_9fbef9660c19a43c = % "hash_1064229759d64c0d";
  options = spawnStruct();
  options.step = 0;
  options.var_cf684f09b6c37c3a = 1;
  activity_instance namespace_b451b5202140ccde::function_bb923ce693c606f9(var_9fbef9660c19a43c, level.players, options);
  activity_instance namespace_261e6593c1f614bf::function_759924b87215156b(0, 1, level.players);
  activity_instance.var_33f4c69bc3dd66fd = namespace_3e6626bdf8d0fbba::function_70fecc661764c00a("s_obj_cabin_barrage_wave_east", undefined, 72, "targetname", "sat_ob_objectivemarker_storymissionmain");
  activity_instance childthread function_41b2b514331a748d("flag_cabin_barrage_wave1_begin", "flag_cabin_barrage_wave1_complete", activity_instance.var_33f4c69bc3dd66fd);
  level utility::flag_wait_all("flag_cabin_barrage_wave1_complete", "flag_cabin_barrage_wave2_callout");
  activity_instance.var_ef1e5dd743d6cb79 = namespace_3e6626bdf8d0fbba::function_70fecc661764c00a("s_obj_cabin_barrage_wave_west", undefined, 72, "targetname", "sat_ob_objectivemarker_storymissionmain");
  activity_instance childthread function_41b2b514331a748d("flag_cabin_barrage_wave2_begin", "flag_cabin_barrage_wave2_complete", activity_instance.var_ef1e5dd743d6cb79);
  level utility::flag_wait("OB_GEMINI_CABIN_BARRAGE_COMPLETE");
  ob_story_mission_utils::function_df17069800bcd43();
}

function private function_41b2b514331a748d(var_e63a3644d95c7a57, var_8e812dc05af3bc8a, obj_id) {
  level utility::flag_wait(var_e63a3644d95c7a57);
  level utility::flag_wait_or_timeout(var_8e812dc05af3bc8a, 10);
  ob_story_mission_utils::function_356faab252b1720a(obj_id);
}

function function_7be04a88994695fc() {}

function private function_e1144fbe3ab21df9(Wave) {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  var_2c6c15c6747973d9 = 0;
  var_4dc8a410e6a0d25b = 3;
  var_1a177ad1272f8d87 = 0;

  if(!isDefined(activity_instance.var_1ed7512d0280ae74)) {
    activity_instance.var_1ed7512d0280ae74 = undefined;
  }

  switch (Wave) {
    case 1:
      var_2c6c15c6747973d9 = 1;
      activity_instance.var_1ed7512d0280ae74 = "light";
      var_1a177ad1272f8d87 = 0;
      var_4dc8a410e6a0d25b = 1.5;
      break;
    case 2:
      var_2c6c15c6747973d9 = 1;
      activity_instance.var_1ed7512d0280ae74 = "medium";
      var_1a177ad1272f8d87 = 0;
      var_4dc8a410e6a0d25b = 3;
      break;
    case 3:
      var_2c6c15c6747973d9 = 1;
      activity_instance.var_1ed7512d0280ae74 = "heavy";
      var_1a177ad1272f8d87 = 1;
      var_4dc8a410e6a0d25b = 4.5;
      break;
    case 4:
      var_2c6c15c6747973d9 = 0;
      activity_instance.var_1ed7512d0280ae74 = "medium";
      var_1a177ad1272f8d87 = 2;
      var_4dc8a410e6a0d25b = 3;
      break;
    default:
      break;
  }

  foreach(player in level.players) {
    player thread function_ad2ce6d83f7603ab(activity_instance.var_1ed7512d0280ae74, var_4dc8a410e6a0d25b, var_1a177ad1272f8d87, 0, var_2c6c15c6747973d9);
  }
}

function private function_cf0a508181692e53() {
  activity_instance = self;
  level endon(#"game_ended");

  foreach(player in level.players) {
    player thread function_ad2ce6d83f7603ab(activity_instance.var_1ed7512d0280ae74, 0, 0, 1);
  }
}

function private function_ad2ce6d83f7603ab(var_1ed7512d0280ae74 = "light", var_4dc8a410e6a0d25b, var_1a177ad1272f8d87 = 0, var_2748e2a1ebdc9df5 = 0, var_2c6c15c6747973d9 = 0) {
  self endon(#"death");
  level endon(#"game_ended");

  if(var_1ed7512d0280ae74 == "light") {
    var_fc96227a0770f8b = % "sat_mp_sat_lm_avalon_ob_cradle_md_01";
    var_8def05725437e887 = "cradle_influence_vfx_light";
  } else if(var_1ed7512d0280ae74 == "medium") {
    var_fc96227a0770f8b = % "sat_mp_sat_lm_avalon_ob_cradle_md_02";
    var_8def05725437e887 = "cradle_influence_vfx_medium";
  } else if(var_1ed7512d0280ae74 == "heavy") {
    var_fc96227a0770f8b = % "sat_mp_sat_lm_avalon_ob_cradle_md_03";
    var_8def05725437e887 = "cradle_influence_vfx_heavy";
  }

  if(var_2748e2a1ebdc9df5) {
    emp_debuff::clear_emp_scramble();
    namespace_a350a26c6d662a6a::function_10887bb6792fea1c(self, var_fc96227a0770f8b, undefined, var_8def05725437e887);
    return;
  }

  if(var_2c6c15c6747973d9) {
    pbgpostfxbundlestart(self, %"sat_cradle_ambient_stage_flash");
    wait 0.1;
  }

  if(var_1a177ad1272f8d87 > 0) {
    emp_debuff::play_emp_scramble(var_1a177ad1272f8d87);
  }

  level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6(var_1ed7512d0280ae74, var_4dc8a410e6a0d25b, undefined, [self]);
}

function function_b42e6ffdac0ecc0d() {}

function private function_2bdf3a3e911ad061() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended", #"OB_GEMINI_CABIN_BARRAGE_COMPLETE");
  trig = getnoentvolumearray("cabin_interior_trigger", #targetname)[0];

  while(true) {
    a_zombies = getaiarray("team_two_hundred", "team_hundred_ninety");

    foreach(zombie in a_zombies) {
      if(!isalive(zombie)) {
        waitframe();
        continue;
      }

      if(zombie istouching(trig)) {
        zombie utility::ent_flag_set("flag_cabin_barrage_zombie_inside");
      } else {
        zombie utility::ent_flag_clear("flag_cabin_barrage_zombie_inside");
      }

      waitframe();
    }

    wait 1;
  }
}

function function_d01ad6ef81ffb75c() {}

function private function_997135e21bf47924(var_8e5fb11bbcaa20c5, var_958151dbd0f282ec) {
  if(level.var_d5275206e2c2606c) {
    return;
  }

  level.var_d5275206e2c2606c = 1;
  level.var_daa8e6704828e14f = 1;

  foreach(player in var_8e5fb11bbcaa20c5) {
    if(!isDefined(player)) {
      continue;
    }

    player.powertier = undefined;
    level thread game_utility::fadetoblackforplayer(player, 1, 0.8);
  }

  wait 0.9;

  foreach(player in var_8e5fb11bbcaa20c5) {
    if(player.sessionstate == "playing" && isalive(player)) {
      player kill();
    }
  }

  waitframe();

  foreach(player in var_8e5fb11bbcaa20c5) {
    player teamrevive::respawn();
  }

  level.var_d5275206e2c2606c = undefined;
  level.activity_instance notify(#"NOTIFY_BARRAGE_PLAYERS_ELIMINATED");

  foreach(player in var_8e5fb11bbcaa20c5) {
    if(isDefined(player)) {
      level thread function_23aab232c8dc692e(player);
    }
  }
}

function private function_23aab232c8dc692e(player) {
  player endon(#"disconnect");
  level endon(#"game_ended");
  msg = player utility::waittill_any_timeout(10, "notify_prison_intro_cinematic_starting");

  if(msg == "<dev string:x4a>") {
    println("<dev string:x52>");
  }

  if(player) {
    game_utility::fadetoblackforplayer(player, 0, 0.1);
  }
}