/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_53b43743b43d43d3.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using script_33603468db56cdce;
#using script_50fb9476adfdc82b;
#using script_636bd827a012af12;
#using scripts\mp\ob\ob_soldier_util.gsc;
#using scripts\common\activity_nexus\activity_progress_tracking.gsc;
#using script_cea808c219d9690;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_virgo\mp_sat_ob_virgo_audio;

#namespace namespace_f2b7612d2fda2d2e;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_5256c39eb9e3e3ad", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_VIRGO_JAPAN_INTRO";
  activity_common::registeractivitytype("OB_VIRGO_JAPAN_INTRO", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_JAPAN_INTRO", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_JAPAN_INTRO", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_JAPAN_INTRO", 3, &function_d4acef179eb9f9b2);
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_5a82692aa6b7398();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance function_2a91c0c587cbadf1();
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_7b253d2a921e4cbd() {}

function function_5a82692aa6b7398() {}

function function_2a91c0c587cbadf1() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  thread function_9b93ca96ebf4be2c();
  level thread function_c7ac751750f331f0();
  level thread ob_story_mission_utils::function_e6799e9a19df2365("struct_cache_warehouse");
  level thread namespace_61df759ff4848e08::function_1415e67b35bab88e("trig_virgo_japan_inside", "flag_japan_inside");
  level thread namespace_61df759ff4848e08::function_1415e67b35bab88e("trig_virgo_japan_inside_puzzle", "flag_japan_puzzle_start");
  level thread namespace_61df759ff4848e08::function_1415e67b35bab88e("trig_virgo_japan_intro_warehouse_door", "flag_warehouse_interact");
  thread function_5bdd6d409c917f9c();
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_weapon_japan_intro", undefined, 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("s_equip_japan_intro", undefined, 1, undefined, undefined, undefined);
  level thread namespace_a445344683b95f2d::function_959cd51445082fb8();
  level thread utility::exploder("fx_jpn_intro");
  level thread utility::exploder("fx_jpn_fight");
  namespace_61df759ff4848e08::function_92a18d0f692a346b("OB_VIRGO_JAPAN_INTRO");
  level.var_7b7cec9f6144798d = "struct_keypad_waypoint";
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, level.var_7b7cec9f6144798d, undefined, "obj_waypoint_japan_intro_done");
  level utility::flag_wait("flag_japan_echo_assembled");
  level thread function_eb093890f173a38b();
  namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d(level.var_7b7cec9f6144798d);
  level utility::flag_wait("flag_virgo_japan_intro_done");
  level thread namespace_a445344683b95f2d::function_27ffcc2318635693(undefined, "event_damage_upgrade", undefined, 1);
  activity_instance_common::endactivity(self, 1);
}

function function_9b93ca96ebf4be2c() {
  struct = utility::getStruct("script_scene_warehouse", "targetname");
  struct thread namespace_61df759ff4848e08::function_29164af2d4d89658();
  struct thread scene::play(undefined, "enter");
  var_6dcd6d1e9b245b9d = struct scene::function_b3c7b792a7a154fa(0);
  level thread namespace_61df759ff4848e08::function_f8c90a6db244c560(struct, "fiftyfifty");
  wait var_6dcd6d1e9b245b9d;
  struct thread scene::play(undefined, "loop");
  level utility::flag_wait("flag_warehouse_interact");
  struct thread namespace_61df759ff4848e08::function_29164af2d4d89658();
  level thread function_a36a306e3e306cf6(7);
  struct scene::play(undefined, "exit");
  level utility::flag_set("flag_japan_intro_sniper");
  level utility::flag_set("flag_warehouse_scene_done");
}

function function_a36a306e3e306cf6(time) {
  wait time;
  door = getEnt("script_warehouse_door", "targetname");

  if(isDefined(door)) {
    door delete();
  }
}

function function_5bdd6d409c917f9c() {
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_virgo_japan_alley_1", "flag_japan_alley_1");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_virgo_japan_intro_sniper", "flag_japan_intro_sniper");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_virgo_japan_intro_wave_1", "flag_japan_intro_1");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_virgo_japan_intro_wave_2", "flag_japan_intro_2");
  level thread namespace_61df759ff4848e08::function_4408fb951c105cb4("trig_virgo_japan_intro_wave_3", "flag_japan_intro_3");
  level thread namespace_2e934bd8682aa640::function_13842d094a190850();

  if(level.players.size > 2) {
    level thread function_854f578fa6af2906();
  }

  level utility::flag_wait("flag_japan_intro_sniper");
  thread function_7383a5274a00e93e();
  level utility::flag_wait("flag_japan_intro_1");
  thread function_7383a6274a00eb71();

  if(level.players.size > 2) {
    level thread function_ca55ce3794ab1caa();
  }

  level utility::flag_wait("flag_japan_inside");
  thread function_9b79276f55422ba0();
  numbers = getEntArray("japan_numbers", "targetname");

  foreach(num in numbers) {
    num hide();
  }

  level utility::flag_wait_all("flag_japan_intro_combat_clear", "flag_japan_interior_clear");
  thread function_9e18b68737520587();
}

function function_854f578fa6af2906() {
  var_555a947463e55350 = utility::getStruct("struct_turret_japan_alley", "targetname");
  turret = namespace_b5d6686c7416637::function_9cd8cc32adbf26c6(var_555a947463e55350);
  waitframe();
  level.sentrysettings["ai_sentry_turret"].targetrange = 10000;
  level.sentrysettings["ai_sentry_turret"].burstmin = 55;
  level.sentrysettings["ai_sentry_turret"].burstmax = 60;
  level.sentrysettings["ai_sentry_turret"].pausemin = 2;
  level.sentrysettings["ai_sentry_turret"].pausemax = 4;
  level.sentrysettings["ai_sentry_turret"].spinuptime = 2;
  level utility::flag_wait("flag_japan_intro_sniper");
  turret.isactive = 1;
  turret.team = "team_hundred_ninety";
}

function function_ca55ce3794ab1caa() {
  var_2dacb2f84d565515 = utility::getStructArray("struct_turret_japan_intro", "targetname");

  foreach(var_555a947463e55350 in var_2dacb2f84d565515) {
    turret = namespace_b5d6686c7416637::function_9cd8cc32adbf26c6(var_555a947463e55350);
    waitframe();
    level.sentrysettings["ai_sentry_turret"].targetrange = 10000;
    level.sentrysettings["ai_sentry_turret"].burstmin = 55;
    level.sentrysettings["ai_sentry_turret"].burstmax = 60;
    level.sentrysettings["ai_sentry_turret"].pausemin = 2;
    level.sentrysettings["ai_sentry_turret"].pausemax = 4;
    level.sentrysettings["ai_sentry_turret"].spinuptime = 2;
    turret.isactive = 1;
    turret.team = "team_hundred_ninety";
  }
}

function function_ec19323e6a21c1c() {
  vspeed = 200;
  struct = utility::getStruct("struct_japan_heli_end", "targetname");
  vtol = namespace_61df759ff4848e08::function_d7b66ae5a4715213("struct_japan_heli_start");
  wait 2;
  vtol vehicle_setspeed(vspeed / 2, vspeed / 4, vspeed / 4);
  vtol setvehgoalpos(struct.origin, 1);
}

function function_9e18b68737520587() {
  options = [];
  options[options.size] = 5900;
  options[options.size] = 3600;
  options[options.size] = 7400;
  options[options.size] = 4200;
  options[options.size] = 8300;
  level thread function_f0db7a9ae97fcdc9();
  level.var_2155ebacae0e41bb = utility::array_random(options);
  number = randomint(99);
  code = level.var_2155ebacae0e41bb + number;
  level thread function_34e7a1aa24e4e1b5(number, level.var_2155ebacae0e41bb);
  level namespace_61df759ff4848e08::function_7ee93ae119e3f312("virgo_hack_1");
  var_84449c1481a21ce1 = utility::getStruct("struct_japan_echo_2", "targetname");
  var_84449c1481a21ce1 thread ob_story_mission_utils::function_e89ed2a08ce38bbf("struct_japan_echo_2", level.var_9cfbdfc2d57e1de8);
  namespace_61df759ff4848e08::function_c583ea2129de25d2("struct_japan_echo_1", "flag_japan_echo_1", &"sat_ob_story_missions/interact_unlock", "japan_keypad", "flag_japan_echo_assembled", code);
  level utility::flag_wait("flag_japan_echo_1");
  namespace_61df759ff4848e08::function_3fbaca3bceae7dfb("OB_VIRGO_JAPAN_ECHO");
  namespace_61df759ff4848e08::function_70674852bcdd6cd3("struct_japan_echo_2", "flag_japan_echo_2", &"sat_ob_story_missions/interact_hack", "virgo_hack_1", 0);
  level utility::flag_wait("flag_japan_echo_2");
  var_84449c1481a21ce1 thread ob_story_mission_utils::function_b0619f8519b7f826();
}

function function_452e1c34c456a883() {
  wait 30;

  if(level utility::flag("flag_japan_echo_assembled")) {
    return;
  }

  foreach(num in level.var_8c2b2161de6a2c02) {
    if(utility::cointoss()) {
      num delete();
    }
  }

  level.var_8c2b2161de6a2c02 = function_5713d46873b29625(level.var_8c2b2161de6a2c02);
  wait 30;

  if(level utility::flag("flag_japan_echo_assembled")) {
    return;
  }

  foreach(num in level.var_8c2b2161de6a2c02) {
    if(utility::cointoss()) {
      num delete();
    }
  }

  level.var_8c2b2161de6a2c02 = function_5713d46873b29625(level.var_8c2b2161de6a2c02);
}

function function_f0db7a9ae97fcdc9() {
  level utility::flag_wait("flag_japan_puzzle_start");
  struct = utility::getStruct("struct_scene_japan_echo", "targetname");
  struct thread namespace_61df759ff4848e08::function_29164af2d4d89658();
  struct thread scene::play(undefined, "echo_01");
  namespace_61df759ff4848e08::function_f8c90a6db244c560(struct, "fitfyfifty");
}

function function_e87adf24796e8c7b() {
  struct = utility::getStruct("struct_scene_japan_echo", "targetname");
  struct thread namespace_61df759ff4848e08::function_29164af2d4d89658();
  struct scene::play(undefined, "echo_02");
}

function function_34e7a1aa24e4e1b5(number, option) {
  numbers = getEntArray("japan_numbers", "targetname");

  foreach(num in numbers) {
    num hide();
  }

  level.var_8c2b2161de6a2c02 = [];
  level utility::flag_wait("flag_japan_echo_2");
  side = 0;
  row = randomintrange(0, 9);
  col = randomintrange(0, 6);
  spot = "search_" + side + row + col;

  iprintlnbold(spot);

  tens = floor(number / 10);
  ones = number % 10;
  var_760bd5d0bea9daf5 = "search_" + side + row + col + 0;
  var_760bd4d0bea9d8c2 = "search_" + side + row + col + 1;
  var_760bd3d0bea9d68f = "search_" + side + row + col + 2;
  var_760bd2d0bea9d45c = "search_" + side + row + col + 3;
  var_61cae11b00728a7 = getEnt(var_760bd5d0bea9daf5, "script_noteworthy");
  var_61cad11b0072674 = getEnt(var_760bd4d0bea9d8c2, "script_noteworthy");
  var_61cb011b0072d0d = getEnt(var_760bd3d0bea9d68f, "script_noteworthy");
  var_61caf11b0072ada = getEnt(var_760bd2d0bea9d45c, "script_noteworthy");

  iprintlnbold(option);

  switch (option) {
    case 5900:
      var_61cae11b00728a7 setModel("electronics_digits_numbers_5_red");
      var_61cad11b0072674 setModel("electronics_digits_numbers_9_red");
      break;
    case 3600:
      var_61cae11b00728a7 setModel("electronics_digits_numbers_3_red");
      var_61cad11b0072674 setModel("electronics_digits_numbers_6_red");
      break;
    case 7400:
      var_61cae11b00728a7 setModel("electronics_digits_numbers_7_red");
      var_61cad11b0072674 setModel("electronics_digits_numbers_4_red");
      break;
    case 4200:
      var_61cae11b00728a7 setModel("electronics_digits_numbers_4_red");
      var_61cad11b0072674 setModel("electronics_digits_numbers_2_red");
      break;
    case 8300:
      var_61cae11b00728a7 setModel("electronics_digits_numbers_8_red");
      var_61cad11b0072674 setModel("electronics_digits_numbers_3_red");
      break;
    default:
      var_61cae11b00728a7 setModel("electronics_digits_numbers_5_red");
      var_61cad11b0072674 setModel("electronics_digits_numbers_9_red");
      break;
  }

  var_61cb011b0072d0d setModel("electronics_digits_numbers_" + tens + "_red");
  var_61caf11b0072ada setModel("electronics_digits_numbers_" + ones + "_red");
  numbers = getEntArray("japan_numbers", "targetname");

  foreach(num in numbers) {
    if(num.script_noteworthy == var_760bd5d0bea9daf5 || num.script_noteworthy == var_760bd4d0bea9d8c2 || num.script_noteworthy == var_760bd3d0bea9d68f || num.script_noteworthy == var_760bd2d0bea9d45c) {
      num thread function_65f274d6df5cd35c();
      continue;
    }

    level.var_8c2b2161de6a2c02[level.var_8c2b2161de6a2c02.size] = num;
    num thread num_flicker();
  }
}

function num_flicker() {
  min_time = 1;
  max_time = 4;
  var_2fc0bb73511a43e9 = 5;
  var_a8473590a12704fd = 0.05;
  var_ec658a5017eba363 = 1;
  var_c91f26ce3738add1 = 1;
  self endon(#"delete");
  self show();
  wait var_2fc0bb73511a43e9;

  while(!level utility::flag("flag_japan_echo_assembled") && isDefined(self)) {
    wait randomfloatrange(min_time, max_time);

    if(!var_c91f26ce3738add1) {
      if(isDefined(self)) {
        self show();
        var_c91f26ce3738add1 = 1;
      }

      continue;
    }

    if(isDefined(self)) {
      self hide();
      var_c91f26ce3738add1 = 0;
      wait randomfloatrange(var_a8473590a12704fd, var_ec658a5017eba363);
    }
  }

  if(isDefined(self)) {
    self delete();
  }
}

function function_65f274d6df5cd35c() {
  self show();
  level utility::flag_wait("flag_japan_echo_assembled");
  self delete();
}

function function_eb093890f173a38b() {
  clip = getEnt("clip_garden_door", "targetname");
  sound_org = (42880, -45814, 251);
  playsoundatpos(sound_org, "uin_keypad_puzzle_unlock");
  level utility::flag_set("flag_virgo_japan_intro_done");
  scene_struct = utility::getStruct("script_struct_puzzle_door", "targetname");

  if(isDefined(scene_struct)) {
    scene_struct thread scene::play(undefined, "exit", "scene_sat_virgo_puzzle_doors");
  }

  if(isDefined(clip)) {
    clip delete();
  }
}

function function_ed85b437bb693827() {
  level utility::flag_wait("flag_japan_alley_1");
  thread namespace_61df759ff4848e08::function_11d07f77a9d36d89("struct_japan_alley_drone", (0, 0, 64), undefined);
}

function function_7383a5274a00e93e() {
  var_bd3dc139b2001bb2 = "encounter_japan_sniper";
  level.var_891f023ebb471226 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_bd3dc139b2001bb2, 1, 1, 1, 1);
  function_ef57f478f96b050c(level.var_891f023ebb471226, 1);
  ai_spawn_director::function_71b3c575c1426546(level.var_891f023ebb471226, &function_91c06726388c02d6);
}

function function_7383a6274a00eb71() {
  level.var_cbd8c0da2ff9af3c = [];
  var_bd3dc139b2001bb2 = "encounter_japan_intro";
  level.var_ca7886fb1fd8eb79 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_bd3dc139b2001bb2, 1, 1, 1, 1);
  function_ef57f478f96b050c(level.var_ca7886fb1fd8eb79, 1);
  ai_spawn_director::function_71b3c575c1426546(level.var_ca7886fb1fd8eb79, &function_5b602ecb9c2e7f69);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(level.var_ca7886fb1fd8eb79, &function_cad1856423c11b02, self);
  level utility::flag_wait("flag_japan_intro_enemies_spawned");
  namespace_45ef22ffd1bf8e55::function_82d854bb84c20512("intro_tracker", level.var_cbd8c0da2ff9af3c, &function_14433da175f2582e);
}

function function_9b79276f55422ba0() {
  level.var_863e82b56b372e38 = [];
  var_bd3dc139b2001bb2 = "encounter_japan_intro_3";
  level.var_697a5a99746a9085 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_bd3dc139b2001bb2, 1, 1, 1, 1);
  function_ef57f478f96b050c(level.var_697a5a99746a9085, 1);
  ai_spawn_director::function_71b3c575c1426546(level.var_697a5a99746a9085, &function_3c3a7a75d9543975);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(level.var_697a5a99746a9085, &function_32f09b6369370d6c, self);
  level utility::flag_wait("flag_japan_interior_enemies_spawned");
  namespace_45ef22ffd1bf8e55::function_82d854bb84c20512("interior_tracker", level.var_863e82b56b372e38, &function_1e9cb8fffb3935dc);
}

function function_5b602ecb9c2e7f69(requestid, userdata, agent, data) {
  agent endon(#"death");
  level.var_cbd8c0da2ff9af3c[level.var_cbd8c0da2ff9af3c.size] = agent;
  level utility::flag_wait("flag_japan_intro_2");
  wait randomfloatrange(0.5, 2);
  vols = getnoentvolumearray("vol_japan_intro_back_balcony", "targetname");
  agent setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_japan_inside");
  vols = getnoentvolumearray("vol_japan_intro_back_inside", "targetname");
  agent setgoalvolumeauto(vols[0]);
}

function function_91c06726388c02d6(requestid, userdata, agent, data) {
  agent endon(#"death");
  agent.ignoresuppression = 1;
  level utility::flag_wait("flag_japan_alley_1");
  vols = getnoentvolumearray("vol_japan_intro_back", "targetname");
  agent setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_japan_intro_2");
  vols = getnoentvolumearray("vol_japan_intro_back_balcony", "targetname");
  agent setgoalvolumeauto(vols[0]);
  level utility::flag_wait("flag_japan_intro_3");
  vols = getnoentvolumearray("vol_japan_intro_back_inside", "targetname");
  agent setgoalvolumeauto(vols[0]);
}

function function_cad1856423c11b02(requestid, activity_instance, agent) {
  level utility::flag_set("flag_japan_intro_enemies_spawned");
}

function function_14433da175f2582e(requestid, activity_instance, agent) {
  level.var_cbd8c0da2ff9af3c = utility::array_removedead_or_dying(level.var_cbd8c0da2ff9af3c);

  if(level.var_cbd8c0da2ff9af3c.size < 4) {
    level utility::flag_set("flag_japan_intro_2");
  }

  if(level.var_cbd8c0da2ff9af3c.size < 2) {
    level utility::flag_set("flag_japan_intro_combat_clear");
  }
}

function function_32f09b6369370d6c(requestid, activity_instance, agent) {
  level utility::flag_set("flag_japan_interior_enemies_spawned");
}

function function_1e9cb8fffb3935dc(requestid, activity_instance, agent) {
  level.var_863e82b56b372e38 = utility::array_removedead_or_dying(level.var_863e82b56b372e38);

  if(level.var_863e82b56b372e38.size < 1) {
    level utility::flag_set("flag_japan_interior_clear");
  }
}

function function_3c3a7a75d9543975(requestid, userdata, agent, data) {
  agent endon(#"death");
  level.var_863e82b56b372e38[level.var_863e82b56b372e38.size] = agent;
}

function function_c7ac751750f331f0() {
  rocks = getEntArray("script_japan_floaty_rocks", "targetname");

  foreach(part in rocks) {
    if(isDefined(part.target)) {
      clip = getEnt(part.target, "targetname");
      clip linkTo(part);
    }

    part thread function_99ec5f084bacbc3b("flag_virgo_japan_intro_done");
  }
}

function function_99ec5f084bacbc3b(flag_name) {
  var_def68e8d6c25ac6f = randomfloatrange(0.1, 0.5);
  wait var_def68e8d6c25ac6f;
  thread namespace_61df759ff4848e08::function_8099635f87b4d57c(flag_name, 0.2);
}