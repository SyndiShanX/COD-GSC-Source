/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\gametypes\training_course.gsc
*******************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\zm_exfil.gsc;
#using scripts\mp\zm\zm.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\common_training_course.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\zm\globallogic.gsc;
#using scripts\mp\zm\systems\zm_armor.gsc;
#using script_353e34c229ca1589;
#using scripts\mp\agents\agent_utils.gsc;
#using scripts\mp\currency.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_44cd18225e55c2ac;
#using scripts\mp\arsenal.gsc;
#using script_499d04fa6ff12c91;
#using scripts\mp\magicbox.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\pack_a_punch.gsc;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using scripts\mp\zm\systems\zm_music.gsc;
#using script_596b87215f1ff115;
#using scripts\mp\doorbuy.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\spawners\agent_spawner.gsc;
#using scripts\mp\ammomods\brainrot.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\wallbuy.gsc;
#using scripts\mp\zm\gametypes\zm_rb.gsc;
#using script_aa3bac81ad4fc8e;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\common\ai\subclass_to_aitype_map;
#using scripts\common\callbacks;
#using scripts\common\powerups;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\armor;
#using scripts\mp\bots\bots;
#using scripts\mp\common\powerups\full_power;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\common;
#using scripts\mp\gametypes\war;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\objidpoolmanager;

#namespace training_course;

function main() {
  level.var_2877abcdb93fa63e = 1;
  level.challengesallowed = 0;
  level.var_abdc09fe56c52fe9 = 1;
  level.var_a4cfd83be97ed632 = 2;
  level.callbackstartgametype = &void;
  level.callbackplayeractive = &void;
  level.callbackplayerconnect = &void;
  level.callbackplayerdisconnect = &void;
  level.callbackplayerkilled = &void;
  level.callbackplayerlaststand = &void;
  level.callbackplayermigrated = &void;
  level.var_16eab40d8f2ae445 = &void;
  globallogic::init();
  globallogic::setupcallbacks();
  level.var_309f8f867be84cac = level.callbackplayerdamage;
  level.callbackplayerdamage = &zm_rb::callback_playerdamage;
  level.var_a77da733a6ccbb76 = "zm_base_magicbox_scaling";
  level.var_1de073b03eb3e525 = "zm_base_equipment_scaling";
  level.getspawnpoint = &function_808cee2765a12558;
  level.onstartgametype = &war::onstartgametype;
  level.forceteamassignmentoverride = &zm::function_824ea4febe3f5318;
  zm::init();
  utility::registersharedfunc(#"zm", #"hash_a67755ed46279248", &function_99965ae9cc45f28c);
  level thread zone_spawner::function_71659ad3b6a5684();
  level.var_b7013d9ccd1b171a = 1;
  level.initializematchrules = &zm_rb::initializematchrules;
  [[level.initializematchrules]]();
  level thread game_utility_mp::reinitializematchrulesonmigration();
  common::updatecommongametypedvars();
  var_3e6257afaa75758 = "zone";
  agent_spawner::function_da6c989ec2c8c5fa(var_3e6257afaa75758);
  level callback::add("on_zombie_ai_spawned", &function_cae1117bf5db5fa4);
  level callback::add(#"player_connect", &zm_rb::callback_playerconnect);

  if(!isDefined(level.var_6efaf96150acaafa)) {
    level.var_6efaf96150acaafa = 1;
  }

  if(!isDefined(level.var_5ab0498cf1ac995e)) {
    level.var_5ab0498cf1ac995e = 1;
  }

  level.weaponxpenabled = 0;
  level.playerxpenabled = 0;
  namespace_c419434b8e2c5126::function_98aa8cdad56b5047();
  level.onplayerconnect = &onplayerconnect;
  level.ontimelimit = &ontimelimit;
  level.bypassclasschoicefunc = &function_12d9b8384253d03a;
  level.var_a009ab14ee0d3223 = spawnStruct();
  level utility::flag_set("power_on");
  level namespace_3a4065374e79757b::function_cb50a31a14996e24();
  level thread function_7ec3284082f76c89();
  level.var_dc9372ef3dd40240 = ["cache_back", "kill_joy", "on_the_house", "reign_drops", "whos_keeping_score"];
  level.var_cf8d14596f3d42d6 = 4;
}

function void() {}

function function_99965ae9cc45f28c() {
  level waittill(#"prematch_over");
}

function private function_808cee2765a12558() {
  if(!self.hasspawned) {
    return war::getspawnpoint();
  }

  spawnpoints = utility::getStructArray("initial_spawn_points", "targetname");

  if(spawnpoints.size < 4) {
    if(level.var_8fb8bca729cc4b96) {
      spawn_point = namespace_af5a2e4a7277c1d::function_c107082b3aabba7d(level.var_8fb8bca729cc4b96);

      if(spawn_point) {
        return spawn_point;
      }
    }

    return war::getspawnpoint();
  } else {
    foreach(spawn_point in spawnpoints) {
      if(isDefined(spawn_point.script_int)) {
        var_6787895101874fb4 = self getentitynumber();

        if(var_6787895101874fb4 == spawn_point.script_int) {
          spawn_point.index = var_6787895101874fb4;
          return spawn_point;
        }
      }
    }

    return spawnpoints[self getentitynumber()];
  }

  spawn_point = namespace_af5a2e4a7277c1d::function_4edc86bda6052f6e();

  if(!isDefined(spawn_point)) {
    spawn_point = war::getspawnpoint();
  }

  return spawn_point;
}

function private function_cae1117bf5db5fa4(params) {
  agent_utils::function_e6724888010b2003();
}

function private onplayerconnect(player) {
  if(isbot(player)) {
    return;
  }

  player endon(#"disconnect");
  namespace_c419434b8e2c5126::onplayerconnect(player);
  function_d6ab6d8060cd42c5();
  function_5a928d5d3c42d03d();
  namespace_c419434b8e2c5126::function_89df6b3aced6d8cd();
  player waittill(#"player_active");
  var_85ea2813ba4c6456 = [];
  var_85ea2813ba4c6456 = level.tutorial_dictionary;
  level thread namespace_c419434b8e2c5126::function_e6c0ed093a236b20(player, 3, var_85ea2813ba4c6456);

  level thread namespace_c419434b8e2c5126::function_833acbbe64353915();
  level thread namespace_c419434b8e2c5126::function_893ed490f765fc47();

  level thread namespace_c419434b8e2c5126::function_fb78e7c7ad8e2157(player);
  callback::add(#"reload_start", &namespace_c419434b8e2c5126::function_26b6c2dd56a45ccf);
  level thread namespace_c419434b8e2c5126::luinotifylistener(player);
  level thread namespace_c419434b8e2c5126::monitormatchstart(player);
  level.var_f19b28380e4692c4 = function_5ed8d84b8c49d12d();
  setglobalsoundcontext("gametype", "training_course");
  player val::set("training_course", "ignoreme", 1);
  player val::set("training_course", "interactions", 0);
  function_60f96011bfd97393(1);
  level.var_20949167f659852f = undefined;
  utility::flag_set("infil_helo_takeoff");
  player thread function_a06f3edcbf68bb0e(9, "dx_zm_aitc_zmtc_asgt_adsintro");
  player val::set("training_course", "allow_battlechatter_vo", 0);
  player val::set("training_course", "allow_scripted_bgb_use", 0);
  player val::set("training_course", "disallow_wallbuy", 1);
  player val::set("training_course", "doublejump", 0);
  function_6d3a6566ebbbec0b();
  level thread function_eea3a827a3a6187b();
  level.var_5542fc8f8eafa0c0 = 1;
  level.var_a28a6b70b096f4e5 = "zm_t10_item_weapon_sh_p10_moslo500";

  foreach(s_magic_box in level.var_1bbb5557537e2c0c) {
    s_magic_box magicbox::hide_magicbox(1, 0);
    s_magic_box.var_f14b2b4820b635e7 = 0;
  }

  level.var_5542fc8f8eafa0c0 = 1;
  player thread function_9ed9d5308f72f753();

  if(utility::issharedfuncdefined(#"zm_training_course", #"hash_929930c8609230f3")) {
    utility::callsharedfunc(#"zm_training_course", #"hash_929930c8609230f3", player);
  }

  foreach(bgb in level.bgb) {
    if(isDefined(bgb) && isDefined(bgb.consumable)) {
      bgb.consumable = 0;
    }
  }

  foreach(var_c42a3ce62800d06f in level.var_52e94a468e66d601) {
    var_c42a3ce62800d06f ARSENAL::function_182ec13cd5fecb87();
    var_c42a3ce62800d06f.var_5929513b9515fde7 = 1;
  }

  if(player) {
    player.var_911bd09758d4df65 = 1;
  }
}

function function_9ed9d5308f72f753() {
  a_spawn_points = utility::getStructArray("training_course_player_initial_points", "targetname");

  if(!isDefined(a_spawn_points) || a_spawn_points.size == 0 || !isDefined(self)) {
    return;
  }

  self endon(#"disconnect");
  var_d1b0582101b05199 = 200;

  for(var_ab441a95e73e8239 = 0; self.sessionstate == "spectator"; var_ab441a95e73e8239++) {
    if(var_ab441a95e73e8239 >= var_d1b0582101b05199) {
      return;
    }

    wait 0.1;
  }

  self setOrigin(a_spawn_points[self getentitynumber()].origin);
  self setplayerangles(a_spawn_points[self getentitynumber()].angles);
}

function private function_7ec3284082f76c89() {
  level endon(#"game_ended");
  level utility::waittill_any_timeout(7, "bgb_machines_spawned");
  function_2f2c0b5928e1a523(1);
}

function private function_2f2c0b5928e1a523(var_df00f5fbf4a6d195) {
  spawn_points = utility::getStructArray("bgb_instance", "target");

  foreach(point in spawn_points) {
    if(isDefined(point.var_31b963920e4331f3) && isDefined(point.var_31b963920e4331f3.interact)) {
      point.var_31b963920e4331f3.interact.var_19556db4e22e4efa = var_df00f5fbf4a6d195;
    }
  }
}

function private function_6d3a6566ebbbec0b() {
  foreach(doorbuy in level.a_s_doorbuys) {
    if(isDefined(doorbuy.interact)) {
      doorbuy.interact.var_df00f5fbf4a6d195 = 1;
      doorbuy.var_147bb9fa40f46dff = doorbuy.script_noteworthy;
      doorbuy.script_noteworthy = "barrier_unpurchaseable_trigger";
    }
  }
}

function private function_d3e8c59f42124b6c(var_54181fced3ca0cd1) {
  foreach(doorbuy in level.a_s_doorbuys) {
    if(doorbuy.target2 == var_54181fced3ca0cd1 && isDefined(doorbuy.interact)) {
      doorbuy.interact.var_df00f5fbf4a6d195 = 0;
      doorbuy.script_noteworthy = doorbuy.var_147bb9fa40f46dff;
      return true;
    }
  }

  return false;
}

function private function_eea3a827a3a6187b() {
  level endon(#"game_ended");

  while(true) {
    foreach(var_9a94a9bcfed18f96 in level.var_52e94a468e66d601) {
      var_9a94a9bcfed18f96.var_79639b7362e2f045 = 1;
    }

    waitframe();
  }
}

function ontimelimit() {
  if(!isDefined(level.var_d95b674c4a3e8f05)) {
    game["winner"] = team_utility::getotherteam(level.players[0].team);
    level thread namespace_2c0a06b7d96890b6::endgame(game["winner"], game["end_reason"]["time_limit_reached"]);
    level.var_d95b674c4a3e8f05 = 1;
  }
}

function function_12d9b8384253d03a() {
  return "default1";
}

function function_5ed8d84b8c49d12d() {
  marker = gameobjects::createobjidobject((0, 0, 0), "neutral", (0, 0, 0), undefined, "any", 1, "icon_regular");
  objidpoolmanager::update_objective_setbackground(marker.objidnum, 1);
  objidpoolmanager::update_objective_icon(marker.objidnum, "ui_icon_zm_objective");
  objidpoolmanager::function_de3fb937d4f45f38(marker.objidnum, 150, 75);
  objidpoolmanager::objective_set_play_intro(marker.objidnum, 0);
  objidpoolmanager::objective_set_play_outro(marker.objidnum, 0);
  objidpoolmanager::objective_playermask_hidefromall(marker.objidnum);
  utility::callsharedfunc(#"objective", #"hash_10d5e3bb8a551724", marker.objidnum, (0, 0, 0));
  return marker;
}

function private function_d6ab6d8060cd42c5() {
  level.var_8a39bd4f2780c4ed = [];

  foreach(id in ["station_1", "station_2", "station_3", "station_4", "station_5", "station_6", "station_7"]) {
    markup = utility::getStructArray(id, "targetname");
    level.var_8a39bd4f2780c4ed[id] = [];

    foreach(struct in markup) {
      if(!isDefined(struct.script_noteworthy)) {
        continue;
      }

      if(isDefined(level.var_8a39bd4f2780c4ed[id][struct.script_noteworthy])) {
        if(!isarray(level.var_8a39bd4f2780c4ed[id][struct.script_noteworthy])) {
          var_acf25816ae7f47ee = level.var_8a39bd4f2780c4ed[id][struct.script_noteworthy];
          level.var_8a39bd4f2780c4ed[id][struct.script_noteworthy] = [var_acf25816ae7f47ee];
        }

        level.var_8a39bd4f2780c4ed[id][struct.script_noteworthy][level.var_8a39bd4f2780c4ed[id][struct.script_noteworthy].size] = struct;
        continue;
      }

      level.var_8a39bd4f2780c4ed[id][struct.script_noteworthy] = struct;
    }
  }
}

function private function_5a928d5d3c42d03d() {
  var_316406344c5bbf4e = spawnStruct();
  var_316406344c5bbf4e.origin = (0, 0, 0);
  var_316406344c5bbf4e.angles = (0, 0, 0);
  ids = ["station_1", "station_2", "station_3", "station_4", "station_5", "station_6", "station_7"];
  i = 0;
  var_28ce7a0e51111ecd = level.var_8a39bd4f2780c4ed[ids[i]]["flag"] ?? var_316406344c5bbf4e;
  spawn_pos = level.var_8a39bd4f2780c4ed[ids[i]]["spawn"] ?? var_316406344c5bbf4e;
  var_57c39f33250997a = namespace_c419434b8e2c5126::createtutorial(ids[i], i, 2, 0, &function_425fde7b7cc6d445, &function_8ea1930f07683524, undefined, undefined, &function_81ad79a17f0cdede, undefined, undefined, undefined, spawn_pos.origin, spawn_pos.angles, 1, 1, 2, var_28ce7a0e51111ecd.origin, 0.5, 0.5, 0.3);
  i = 1;
  var_28ce7a0e51111ecd = level.var_8a39bd4f2780c4ed[ids[i]]["flag"] ?? var_316406344c5bbf4e;
  spawn_pos = level.var_8a39bd4f2780c4ed[ids[i]]["spawn"] ?? var_316406344c5bbf4e;
  var_57cff9ff7586e1db = namespace_c419434b8e2c5126::createtutorial(ids[i], i, 2, 0, &function_1eefdbff017f1f2e, &function_57bf522586594eab, undefined, undefined, &function_1bbf2ff6bbe7f25b, undefined, undefined, undefined, spawn_pos.origin, spawn_pos.angles, 1, 1, 2, var_28ce7a0e51111ecd.origin, 0.5, 0.5, 0.3);
  i = 2;
  var_28ce7a0e51111ecd = level.var_8a39bd4f2780c4ed[ids[i]]["flag"] ?? var_316406344c5bbf4e;
  spawn_pos = level.var_8a39bd4f2780c4ed[ids[i]]["spawn"] ?? var_316406344c5bbf4e;
  var_6a164c52054c3701 = namespace_c419434b8e2c5126::createtutorial(ids[i], i, 2, 0, &function_7361a4d2a8045455, &function_11ce66ecb5cc4974, undefined, undefined, &function_b9c619d407a3af8e, undefined, undefined, undefined, spawn_pos.origin, spawn_pos.angles, 1, 1, 2, var_28ce7a0e51111ecd.origin, 0.5, 0.5, 0.3);
  i = 3;
  var_28ce7a0e51111ecd = level.var_8a39bd4f2780c4ed[ids[i]]["flag"] ?? var_316406344c5bbf4e;
  spawn_pos = level.var_8a39bd4f2780c4ed[ids[i]]["spawn"] ?? var_316406344c5bbf4e;
  var_c378267e3fdc26d8 = namespace_c419434b8e2c5126::createtutorial(ids[i], i, 2, 0, &function_cbe8530ae57cc406, &function_2255a0a3d69d68e3, undefined, undefined, &function_d2b6f66a9c8462d3, undefined, undefined, undefined, spawn_pos.origin, spawn_pos.angles, 1, 1, 2, var_28ce7a0e51111ecd.origin, 0.5, 0.5, 0.3);
  i = 4;
  var_28ce7a0e51111ecd = level.var_8a39bd4f2780c4ed[ids[i]]["flag"] ?? var_316406344c5bbf4e;
  spawn_pos = level.var_8a39bd4f2780c4ed[ids[i]]["spawn"] ?? var_316406344c5bbf4e;
  var_7fc4804f7a4b6df1 = namespace_c419434b8e2c5126::createtutorial(ids[i], i, 2, 0, &function_4ec7439c68f4f0a8, &function_2cf070f6e898edf1, undefined, undefined, &function_4d8025cfbd3648d9, undefined, undefined, undefined, spawn_pos.origin, spawn_pos.angles, 1, 1, 2, var_28ce7a0e51111ecd.origin, 0.5, 0.5, 0.3);
  i = 5;
  var_28ce7a0e51111ecd = level.var_8a39bd4f2780c4ed[ids[i]]["flag"] ?? var_316406344c5bbf4e;
  spawn_pos = level.var_8a39bd4f2780c4ed[ids[i]]["spawn"] ?? var_316406344c5bbf4e;
  var_60901b4b16e00cca = namespace_c419434b8e2c5126::createtutorial(ids[i], i, 2, 0, &function_c0760812b43a7810, &function_66b0128000fcadb9, undefined, undefined, &function_9d450b0413fb6901, undefined, undefined, undefined, spawn_pos.origin, spawn_pos.angles, 1, 1, 2, var_28ce7a0e51111ecd.origin, 0.5, 0.5, 0.3);
  i = 6;
  var_28ce7a0e51111ecd = level.var_8a39bd4f2780c4ed[ids[i]]["flag"] ?? var_316406344c5bbf4e;
  spawn_pos = level.var_8a39bd4f2780c4ed[ids[i]]["spawn"] ?? var_316406344c5bbf4e;
  var_ebdc9cb91cf4326d = namespace_c419434b8e2c5126::createtutorial(ids[i], i, 2, 0, &function_a87f749374486a53, &function_3d6234f0b31e8a16, undefined, undefined, &function_3a7813b3938ae7b8, undefined, undefined, undefined, spawn_pos.origin, spawn_pos.angles, 1, 1, 2, var_28ce7a0e51111ecd.origin, 0.5, 0.5, 0.3);
  tutorial_array = [];

  foreach(tutorial in level.tutorial_dictionary) {
    tutorial_array[tutorial_array.size] = tutorial;
  }

  level.var_80e907d847fdb68c = arraysort(tutorial_array, undefined, &namespace_c419434b8e2c5126::function_c25960b107824fa7);
}

function private function_ae97f2b1dc9b80e7(player, tutorial) {
  tutorial.objective_marker = namespace_c419434b8e2c5126::function_6cc6415c4c311662();

  if(isDefined(player.primaryweapons[1])) {
    player switchtoweaponimmediate(player.primaryweapons[1]);
  }
}

function private function_b65334a361c042f2(player, tutorial) {
  namespace_c419434b8e2c5126::function_1e7bef24ea2f4123(tutorial.objective_marker);
  tutorial.objective_marker = undefined;
}

function private function_f29c94824e762504(player, tutorial) {
  level endon(#"hash_ab82ae52a4052a44");
  player endon(#"disconnect");
  wait 0.5;
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"t10_training_course/sprint", 3);
  namespace_c419434b8e2c5126::function_5310120afb8b29a0(player, &namespace_c419434b8e2c5126::issprinting, undefined, 1, 0);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  player playSound("uin_t10_training_course_objective_success");
  wait 1;
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_intro_kill_zombie", 3);
  namespace_c419434b8e2c5126::function_ac53a17fd5b74658(player, &"t10_training_course/reload_hint");
  var_6f08d4c786ce2249 = (-830, -3447, 480);
  level callback::add("on_zombie_ai_killed", &function_8f84bd410a2c19c);
  level waittill(#"hash_c6b6079fdce7ee04");
  player playSound("uin_t10_training_course_objective_success");
  level callback::remove("on_zombie_ai_killed", &function_8f84bd410a2c19c);
  thread namespace_c419434b8e2c5126::completetutorial(player, tutorial);
}

function private function_8f84bd410a2c19c(sparams) {
  level notify(#"hash_c6b6079fdce7ee04");
}

function private function_425fde7b7cc6d445(player, tutorial) {
  tutorial.objective_marker = namespace_c419434b8e2c5126::function_6cc6415c4c311662();
  setomnvar("ui_round_num", 0);

  if(utility::issharedfuncdefined(#"zm_training_course", #"hash_16bbb95c1445ab30")) {
    utility::callsharedfunc(#"zm_training_course", #"hash_16bbb95c1445ab30");
  }

  player function_ef6c39f02f754ba7();
}

function private function_8ea1930f07683524(player, tutorial) {
  namespace_c419434b8e2c5126::function_1e7bef24ea2f4123(tutorial.objective_marker);
  namespace_c419434b8e2c5126::function_c58312077098c9c8(player, 0);
  tutorial.objective_marker = undefined;
  player callback::remove("field_upgrade_ended", &function_ed61c777258b54a6);
  function_c2d775d112b8b224(player);
}

function private function_81ad79a17f0cdede(player, tutorial) {
  level endon(#"hash_ab82ae52a4052a44");
  player endon(#"disconnect");
  wait 0.5;
  player val::set("training_course", "interactions", 0);
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_1_step_2", 3);
  namespace_c419434b8e2c5126::function_ac53a17fd5b74658(player, &"zm_training_course/zombie_station_1_step_2_hint");
  namespace_c419434b8e2c5126::function_98702f770499bea1(player, 0, 3);
  player thread function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adskilzmlsnst", 1);
  var_8f994ac0c0481fab = level.var_8a39bd4f2780c4ed["station_1"]["zombie_spawn"];
  level thread function_9b1f593b5b02a9f8(var_8f994ac0c0481fab, "kill_zombies_criteria_met");
  function_43339802c770e72d(player, 3, ["MOD_PISTOL_BULLET", "MOD_RIFLE_BULLET", "MOD_EXPLOSIVE_BULLET", "MOD_GRENADE", "MOD_PROJECTILE"]);
  namespace_c419434b8e2c5126::function_c58312077098c9c8(player, 1);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  namespace_c419434b8e2c5126::function_55099ffa73b4eff1(player);
  player playSound("uin_t10_training_course_objective_success");
  wait 1;
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_1_step_4", 3);
  player function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adsfldupgchtut", 1);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  wait 1;

  if(player usinggamepad()) {
    namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_1_step_5_gamepad", 3);
  } else {
    namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_1_step_5", 3);
  }

  namespace_c419434b8e2c5126::function_98702f770499bea1(player, 0, 5);
  player full_power::function_21f8005dcd5af7f9();
  player callback::add("field_upgrade_ended", &function_ed61c777258b54a6);
  var_8f994ac0c0481fab = arraycombineunique(level.var_8a39bd4f2780c4ed["station_1"]["zombie_spawn"], level.var_8a39bd4f2780c4ed["station_1"]["zombie_spawn_extra"]);
  level thread function_9b1f593b5b02a9f8(var_8f994ac0c0481fab, "kill_zombies_criteria_met");
  function_43339802c770e72d(player, 5, &function_5cb2ef637c97dba4);
  player callback::remove("field_upgrade_ended", &function_ed61c777258b54a6);
  namespace_c419434b8e2c5126::function_c58312077098c9c8(player, 1);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  player playSound("uin_t10_training_course_objective_success");
  player function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adsfldupgusecg", 1);
  wait 1;
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_1_step_6a", 3);
  namespace_c419434b8e2c5126::function_ac53a17fd5b74658(player, &"zm_training_course/zombie_station_1_step_6a_hint");
  player function_9268caa7bcfa85c2(["dx_zm_aitc_zmtc_asgt_adsesstutln01"]);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  namespace_c419434b8e2c5126::function_55099ffa73b4eff1(player);
  wait 1;
  player val::set("training_course", "interactions", 1);
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_1_step_6", 3);
  var_f56e63c793695636 = level.var_8a39bd4f2780c4ed["station_1"]["objective_ammo"];
  namespace_c419434b8e2c5126::function_a2366cbc680198d4(player, tutorial.objective_marker, var_f56e63c793695636.origin + (0, 0, 72));
  player thread function_9268caa7bcfa85c2(["dx_zm_aitc_zmtc_asgt_adsessamorfltutln02", "dx_zm_aitc_zmtc_asgt_adsessamorflcgln02"]);
  level thread function_9e2d8bfccf92910d(player, 250, "callback_condition_satisfied");
  primary_weapons = player getweaponslistprimaries();

  foreach(weapon in primary_weapons) {
    player setweaponammoclip(weapon, 0);
    player setweaponammostock(weapon, 0);
  }

  function_74e6e24f7d28b5ea(player, "ammo_cache_used", &function_2410a4c5d98e17b9);
  namespace_c419434b8e2c5126::function_1e7bef24ea2f4123(tutorial.objective_marker);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  player playSound("uin_t10_training_course_objective_success");
  player function_9268caa7bcfa85c2(["dx_zm_aitc_zmtc_asgt_adsessamorflcgln01"]);
  player val::set("training_course", "interactions", 0);
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_1_step_7", 3);
  namespace_c419434b8e2c5126::function_ac53a17fd5b74658(player, &"zm_training_course/zombie_station_1_step_7_hint");
  player thread function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adsslvgputut", 1);
  var_8f994ac0c0481fab = arraycombineunique(level.var_8a39bd4f2780c4ed["station_1"]["zombie_spawn"], level.var_8a39bd4f2780c4ed["station_1"]["zombie_spawn_extra"]);

  foreach(s_spawn in var_8f994ac0c0481fab) {
    spawn_options = common_item::function_bc5ff2958b71a708(s_spawn.origin);
    spawn_options.var_fd47e835523b473f = 1;
    spawn_options.critical = 1;
    item = common_item::function_61c2c0251e742ffd(%"hash_783151d98594c9cb", undefined, spawn_options);
  }

  var_89ecc330699a65e2 = level.var_8a39bd4f2780c4ed["station_1"]["objective_drops"];
  namespace_c419434b8e2c5126::function_a2366cbc680198d4(player, tutorial.objective_marker, var_89ecc330699a65e2.origin + (0, 0, 72));
  function_74e6e24f7d28b5ea(player, #"player_item_pickup", &function_b9cc033b00b63379);
  namespace_c419434b8e2c5126::function_1e7bef24ea2f4123(tutorial.objective_marker);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  namespace_c419434b8e2c5126::function_55099ffa73b4eff1(player);
  player playSound("uin_t10_training_course_objective_success");
  player thread function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adsslvgpucg", 1);
  player val::set("training_course", "interactions", 1);
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_1_step_8", 3);
  namespace_c419434b8e2c5126::function_ac53a17fd5b74658(player, &"zm_training_course/zombie_station_1_step_8_hint");
  var_88d932bed89fd9da = level.var_8a39bd4f2780c4ed["station_1"]["objective_craft"];
  namespace_c419434b8e2c5126::function_a2366cbc680198d4(player, tutorial.objective_marker, var_88d932bed89fd9da.origin + (0, 0, 72));
  function_74e6e24f7d28b5ea(player, "on_crafting_item_success", &function_51e6ecab636a3f75);
  namespace_c419434b8e2c5126::function_1e7bef24ea2f4123(tutorial.objective_marker);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  namespace_c419434b8e2c5126::function_55099ffa73b4eff1(player);
  player playSound("uin_t10_training_course_objective_success");
  player val::set("training_course", "interactions", 0);
  wait 1;
  var_a87104a582b02a9e = level.var_8a39bd4f2780c4ed["station_1"]["spawn"];
  player zm_utility::teleport_player(var_a87104a582b02a9e.origin, var_a87104a582b02a9e.angles, "training_course_stn_1_respawn");
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_1_step_10", 3);
  namespace_c419434b8e2c5126::function_ac53a17fd5b74658(player, &"zm_training_course/zombie_station_1_step_10_hint");
  player thread function_9268caa7bcfa85c2(["dx_zm_aitc_zmtc_asgt_adspwruplsnst"]);
  var_8f994ac0c0481fab = arraycombineunique(level.var_8a39bd4f2780c4ed["station_1"]["zombie_spawn"], level.var_8a39bd4f2780c4ed["station_1"]["zombie_spawn_extra"]);
  level thread function_9b1f593b5b02a9f8(var_8f994ac0c0481fab, "callback_condition_satisfied", 0, undefined, 15);
  wait 1.5;
  var_375524f35a3d6f45 = level.var_8a39bd4f2780c4ed["station_1"]["nuke_spawn"];
  z_offset = (0, 0, 12);
  nuke = powerups::powerup_drop("nuke", var_375524f35a3d6f45.origin + z_offset, -1);
  function_74e6e24f7d28b5ea(player, "on_powerup_nuke_pickup", &function_b9cc033b00b63379);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  namespace_c419434b8e2c5126::function_55099ffa73b4eff1(player);
  player playSound("uin_t10_training_course_objective_success");
  player val::set("training_course", "interactions", 0);
  player thread function_a06f3edcbf68bb0e(2, "dx_zm_aitc_zmtc_asgt_adslsn1out");
  wait 3;
  thread namespace_c419434b8e2c5126::completetutorial(player, tutorial);
}

function function_ef6c39f02f754ba7() {
  foreach(var_41965f6cdd4230ba in self.primaryweapons) {
    if(isnullweapon(var_41965f6cdd4230ba) || var_41965f6cdd4230ba == level.defaultfist) {
      continue;
    }

    max_ammo = utility::get_max_stock_ammo(var_41965f6cdd4230ba, 0);
    self setweaponammostock(var_41965f6cdd4230ba, max_ammo);
  }
}

function private function_be83fe87f25ecf45(sparams) {
  if(isDefined(self.last_dmg_struct) && self.last_dmg_struct.biscritical) {
    return true;
  }

  return false;
}

function private function_5cb2ef637c97dba4(sparams) {
  if(sparams.smeansofdeath == "MOD_ELEMENTAL_DARK") {
    return true;
  }

  return false;
}

function private function_ed61c777258b54a6(sparams) {
  if(level.var_c0dddf3ce445817c < level.var_242001fe68239481) {
    full_power::function_21f8005dcd5af7f9();
  }
}

function private function_2410a4c5d98e17b9(sparams) {
  if(sparams.var_1fb1d61ca8aec821) {
    level notify(#"callback_condition_satisfied");
  }
}

function function_b9cc033b00b63379(sparams) {
  level notify(#"callback_condition_satisfied");
}

function private function_20ce0c7daba2a06b(sparams) {
  wait 3;
  level notify(#"callback_condition_satisfied");
}

function private function_51e6ecab636a3f75(sparams) {
  if(sparams.item.itemref == "equip_frag") {
    level notify(#"callback_condition_satisfied");
    return;
  }

  currency::set_currency_amount(#"salvage", 250);
}

function private function_1eefdbff017f1f2e(player, tutorial) {
  tutorial.objective_marker = namespace_c419434b8e2c5126::function_6cc6415c4c311662();
  var_d3b270f7f077bed2 = 6;
  var_b479545feaa4d6cf = 90;
  var_4271a12a09cb405e = 1750;
  var_5e0ecdbca122621e = var_4271a12a09cb405e - var_b479545feaa4d6cf * var_d3b270f7f077bed2;
  player currency::set_currency_amount(#"essence", var_5e0ecdbca122621e);

  if(!utility::flag("training_course_station_2_started")) {
    level zm_round_logic::function_e6ec2200fb8a6c42();
    level utility::flag_set("training_course_station_2_started");
  } else {
    zm_round_spawning::function_b1aacaee86092345(0, "training_course_pause_spawning");
  }

  if(utility::issharedfuncdefined(#"zm_training_course", #"hash_a2c686b6bf54984d")) {
    utility::callsharedfunc(#"zm_training_course", #"hash_a2c686b6bf54984d");
  }

  player function_ef6c39f02f754ba7();
}

function private function_57bf522586594eab(player, tutorial) {
  namespace_c419434b8e2c5126::function_1e7bef24ea2f4123(tutorial.objective_marker);
  namespace_c419434b8e2c5126::function_c58312077098c9c8(player, 0);
  tutorial.objective_marker = undefined;
  function_c2d775d112b8b224(player);
  zm_round_spawning::function_b1aacaee86092345(1, "training_course_pause_spawning");
  level callback::remove(#"player_connect", &zm_round_logic::function_fd00aa51428c3f44);
  zm_utility::function_1bd2eda42461fad1(0);
}

function private function_1bbf2ff6bbe7f25b(player, tutorial) {
  level endon(#"hash_ab82ae52a4052a44");
  player endon(#"disconnect");
  level notify(#"begin_round_logic");
  wait 0.5;
  player val::reset("training_course", "ignoreme");
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_2_step_1", 3);
  namespace_c419434b8e2c5126::function_ac53a17fd5b74658(player, &"zm_training_course/zombie_station_2_step_1_hint");
  player thread function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adsmpprglsnst", 1);
  function_74e6e24f7d28b5ea(level, "on_round_end", &function_b9cc033b00b63379);
  zm_round_spawning::function_b1aacaee86092345(1, "training_course_pause_spawning");
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  namespace_c419434b8e2c5126::function_55099ffa73b4eff1(player);
  player playSound("uin_t10_training_course_objective_success");
  player thread function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adspsdrndendcg", 1);
  wait 3;
  wait 1;
  player val::set("training_course", "interactions", 1);

  if(utility::issharedfuncdefined(#"zm_training_course", #"hash_4b007afd0ee58bf5")) {
    params = utility::callsharedfunc(#"zm_training_course", #"hash_4b007afd0ee58bf5");
  }

  assert(isDefined(params.var_a49da5bf39597dfa) && isDefined(params.var_54181fced3ca0cd1), "<dev string:x24>");
  var_5e995be8731acd80 = function_d3e8c59f42124b6c(params.var_54181fced3ca0cd1);

  if(!function_288d30ef0b434b1(params.var_a49da5bf39597dfa) && var_5e995be8731acd80) {
    namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_2_step_2", 3);

    if(player usinggamepad()) {
      namespace_c419434b8e2c5126::function_ac53a17fd5b74658(player, &"zm_training_course/zombie_station_2_step_2_hint_gamepad");
    } else {
      namespace_c419434b8e2c5126::function_ac53a17fd5b74658(player, &"zm_training_course/zombie_station_2_step_2_hint");
    }

    var_e8256a67a11360b8 = level.var_8a39bd4f2780c4ed["station_2"]["objective_doorbuy"];
    namespace_c419434b8e2c5126::function_a2366cbc680198d4(player, tutorial.objective_marker, var_e8256a67a11360b8.origin + (0, 0, 72));
    level thread function_9e2d8bfccf92910d(player, 1750, "callback_condition_satisfied");
    function_74e6e24f7d28b5ea(level, "doorbuy_opened", &function_f395e9f4b51b7cd4);
    namespace_c419434b8e2c5126::function_1e7bef24ea2f4123(tutorial.objective_marker);
    namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
    namespace_c419434b8e2c5126::function_55099ffa73b4eff1(player);
    player playSound("uin_t10_training_course_objective_success");
    player function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adsdrbuycg", 1);
  }

  zm_utility::function_d65026d5f7ec85db();
  zm_round_spawning::function_b1aacaee86092345(1, "training_course_pause_spawning");
  zm_utility::function_1bd2eda42461fad1(0);
  player val::set("training_course", "ignoreme", 1);
  player val::set("training_course", "interactions", 0);
  player thread function_a06f3edcbf68bb0e(2, "dx_zm_aitc_zmtc_asgt_adslsn2out");
  thread namespace_c419434b8e2c5126::completetutorial(player, tutorial);
}

function private function_f395e9f4b51b7cd4(sparams) {
  level notify(#"callback_condition_satisfied");
}

function private function_7361a4d2a8045455(player, tutorial) {
  tutorial.objective_marker = namespace_c419434b8e2c5126::function_6cc6415c4c311662();
  player thread zombie_perks::function_89001bef9994a3cb();
  level thread function_81f1f04abfd0180(player);
  player namespace_74c85f0ddf2d285f::function_fdbe2cad6d8bb7e7(1);

  if(utility::issharedfuncdefined(#"zm_training_course", #"hash_6960518184a79f8a")) {
    utility::callsharedfunc(#"zm_training_course", #"hash_6960518184a79f8a");
  }
}

function private function_11ce66ecb5cc4974(player, tutorial) {
  namespace_c419434b8e2c5126::function_1e7bef24ea2f4123(tutorial.objective_marker);
  namespace_c419434b8e2c5126::function_c58312077098c9c8(player, 0);
  tutorial.objective_marker = undefined;
  function_c2d775d112b8b224(player);
  player.var_40ecaafdee9445f1 = 0;
  var_d30a336079c68acb = level.var_8a39bd4f2780c4ed["station_3"]["respawn_stn_3"];
  player thread zm_utility::teleport_player(var_d30a336079c68acb.origin, var_d30a336079c68acb.angles, "training_course_stn_3_respawn");
  player val::set("training_course", "disallow_wallbuy", 1);
}

function private function_b9c619d407a3af8e(player, tutorial) {
  level endon(#"hash_ab82ae52a4052a44");
  player endon(#"disconnect");
  wait 0.5;
  player.var_40ecaafdee9445f1 = 1;
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_3_step_1", 3);
  machine = utility::getStruct("melee_macchiato_for_training_course", "target");
  namespace_c419434b8e2c5126::function_a2366cbc680198d4(player, tutorial.objective_marker, machine.origin + (0, 0, 72) + (0, 0, 36));
  player thread function_9268caa7bcfa85c2(["dx_zm_aitc_zmtc_asgt_adspwrupplrlsnstln01", "dx_zm_aitc_zmtc_asgt_adspwrupplrlsnstln02"]);
  wait 3;
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  wait 1;
  player val::set("training_course", "interactions", 1);
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_3_step_3", 3);
  namespace_c419434b8e2c5126::function_ac53a17fd5b74658(player, &"zm_training_course/zombie_station_3_step_3_hint");
  level thread function_9e2d8bfccf92910d(player, 5000, "callback_condition_satisfied");
  level thread function_51c2eb41a86d5e00(player);
  function_74e6e24f7d28b5ea(player, "zm_perk_purchased", &function_d3098d9495122424);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  namespace_c419434b8e2c5126::function_55099ffa73b4eff1(player);
  namespace_c419434b8e2c5126::function_1e7bef24ea2f4123(tutorial.objective_marker);
  player playSound("uin_t10_training_course_objective_success");
  player thread function_9268caa7bcfa85c2(["dx_zm_aitc_zmtc_asgt_adsprkmchbuycg"]);
  player val::set("training_course", "interactions", 0);
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_3_step_4", 3);
  namespace_c419434b8e2c5126::function_ac53a17fd5b74658(player, &"zm_training_course/zombie_station_3_step_4_hint");
  namespace_c419434b8e2c5126::function_98702f770499bea1(player, 0, 3);
  var_8f994ac0c0481fab = level.var_8a39bd4f2780c4ed["station_3"]["zombie_spawn"];
  var_cb25d480d17ab876 = function_b23380118f690ea4(var_8f994ac0c0481fab);
  namespace_c419434b8e2c5126::function_a2366cbc680198d4(player, tutorial.objective_marker, var_cb25d480d17ab876 + (0, 0, 72) + (0, 0, 16));
  level thread function_9b1f593b5b02a9f8(var_8f994ac0c0481fab, "kill_zombies_criteria_met");
  function_43339802c770e72d(player, 3, "MOD_MELEE");
  namespace_c419434b8e2c5126::function_c58312077098c9c8(player, 1);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  namespace_c419434b8e2c5126::function_55099ffa73b4eff1(player);
  namespace_c419434b8e2c5126::function_1e7bef24ea2f4123(tutorial.objective_marker);
  player playSound("uin_t10_training_course_objective_success");
  player function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adsprkmchusecg", 1);
  wait 1;
  var_d283ea5fa0f4a4e4 = level.var_8a39bd4f2780c4ed["station_3"]["respawn_armor"];
  level thread function_4db4105edd89bdb(player);
  player zm_utility::teleport_player(var_d283ea5fa0f4a4e4.origin, var_d283ea5fa0f4a4e4.angles, "training_course_armor_respawn");
  player.var_40ecaafdee9445f1 = 1;
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_3_step_5", 3);
  player function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adsarmtrns");
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);

  if(!player armor::hasarmor()) {
    player armor::function_e06e75f881ba4db6(100);
  }

  if(player armor::hasarmor()) {
    wait 1;
    player val::reset("training_course", "ignoreme");
    namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_3_step_6", 3);
    player thread function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adsarmtkdmgpr", 1);
    wait 3;
    var_8f994ac0c0481fab = level.var_8a39bd4f2780c4ed["station_3"]["zombie_spawn_armor"];
    level thread function_9b1f593b5b02a9f8(var_8f994ac0c0481fab, "callback_condition_satisfied", 0);
    function_74e6e24f7d28b5ea(level, #"hash_aa7c0dbef3e86ee4", &function_b9cc033b00b63379);
    namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
    player playSound("uin_t10_training_course_objective_success");
  }

  wait 1;
  player val::set("training_course", "ignoreme", 1);

  if(player usinggamepad()) {
    namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_3_step_7_gamepad", 3);
  } else {
    namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_3_step_7", 3);
  }

  namespace_c419434b8e2c5126::function_ac53a17fd5b74658(player, &"zm_training_course/zombie_station_3_step_7_hint");
  player thread function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adsarmpltuppr", 1);
  platecount = player armor::function_22290101992e4874();
  var_949b8ad4a9c09734 = 3 - platecount;
  player armor::function_164c824617d7e8d7(var_949b8ad4a9c09734);
  function_74e6e24f7d28b5ea(player, "on_armor_repair_from_plate", &function_b9cc033b00b63379);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  namespace_c419434b8e2c5126::function_55099ffa73b4eff1(player);
  player playSound("uin_t10_training_course_objective_success");
  wait 1;
  player val::set("training_course", "interactions", 1);
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_3_step_8", 3);
  player val::set("training_course", "disallow_wallbuy", 0);
  Wallbuy = getentitylessscriptablearray(%"wallbuy_zm_t10_armor_rare", undefined, player.origin, 500)[0];

  if(isDefined(Wallbuy)) {
    namespace_c419434b8e2c5126::function_a2366cbc680198d4(player, tutorial.objective_marker, Wallbuy.origin + (0, 0, 36));
  }

  player thread function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adsarmupgpr", 1);
  level thread function_9e2d8bfccf92910d(player, 4000, "callback_condition_satisfied");
  function_74e6e24f7d28b5ea(player, "wallbuy_armor_purchased", &function_b9cc033b00b63379);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);

  if(isDefined(Wallbuy)) {
    namespace_c419434b8e2c5126::function_1e7bef24ea2f4123(tutorial.objective_marker);
  }

  player playSound("uin_t10_training_course_objective_success");
  player function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adsarmupgcg", 1);
  player val::set("training_course", "ignoreme", 1);
  player val::set("training_course", "interactions", 0);
  player thread function_a06f3edcbf68bb0e(2, "dx_zm_aitc_zmtc_asgt_adslsn3out");
  thread namespace_c419434b8e2c5126::completetutorial(player, tutorial);
}

function private function_5ac14336c06a2b33(sparams) {
  if(sparams.perkref == "specialty_juggernog") {
    level notify(#"callback_condition_satisfied");
  }
}

function private function_d3098d9495122424(sparams) {
  if(sparams.perkref == "specialty_m_mod") {
    level notify(#"callback_condition_satisfied");
    perks = zombie_perks::function_dd0c371138c3ae0d();
    function_c8ce6172e9471b1f(self, perks);
  }
}

function private function_51c2eb41a86d5e00(player) {
  level endon(#"game_ended");
  level endon(#"callback_condition_satisfied");

  while(true) {
    player waittill(#"hash_6cbdbfc22210bbd1");
    perks = player zombie_perks::function_dd0c371138c3ae0d();

    if(perks.size > 2) {
      function_c8ce6172e9471b1f(player, perks);
    }
  }
}

function private function_c8ce6172e9471b1f(player, perks) {
  var_de0cbf460240bba9 = 0;

  foreach(idx, perk in perks) {
    if(issubstr(perk, "jugg")) {
      var_de0cbf460240bba9 = idx;
    }
  }

  for(idx = 0; idx < perks.size - 1; idx++) {
    if(idx != var_de0cbf460240bba9) {
      player zombie_perks::take_perk(perks[idx]);
    }
  }
}

function private function_4db4105edd89bdb(player) {
  level endon(#"game_ended");
  wait 0.5;
  player armor::setarmorhealth(12);
}

function private function_81f1f04abfd0180(player) {
  self notify(#"hash_6abca27aa1ff65cc");
  self endon(#"hash_6abca27aa1ff65cc");
  level endon(#"game_ended");
  player endon(#"disconnect");

  while(true) {
    player waittill(#"use_m_mod");
    player val::set("training_course", "allow_scripted_bgb_use", 1);
    waitframe();
    waitframe();

    if(!player.var_20a46fc07cec1dd5) {
      player val::set("training_course", "allow_scripted_bgb_use", 0);
    }
  }
}

function private function_cbe8530ae57cc406(player, tutorial) {
  tutorial.objective_marker = namespace_c419434b8e2c5126::function_6cc6415c4c311662();
  level thread function_b003b1024d38dc7e(player);

  if(utility::issharedfuncdefined(#"zm_training_course", #"hash_391416dc7af79661")) {
    utility::callsharedfunc(#"zm_training_course", #"hash_391416dc7af79661");
  }

  foreach(var_c42a3ce62800d06f in level.var_52e94a468e66d601) {
    var_c42a3ce62800d06f ARSENAL::function_d4fbd08eea07ad38();
  }
}

function private function_b003b1024d38dc7e(player) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  currentweapon = player getcurrentweapon();
  iswonderweapon = weapon::iswonderweapon(currentweapon);

  if(!iswonderweapon) {
    function_9e59db21dd35e3f6(player, currentweapon);
  }

  playerweapons = player getweaponslistprimaries();

  foreach(weapon in playerweapons) {
    player pack_a_punch::function_4b872bd5ad025957(weapon);

    if(player ammo_mod::function_8f59fe6e051356ce(weapon)) {
      player ammo_mod::function_e6267ae500506234(weapon, 1);
    }
  }
}

function private function_cd03aca1ae020bc7(player) {
  current_weapon = player getcurrentweapon();

  if(!weapon::iswonderweapon(current_weapon)) {
    return;
  }

  var_2dee1c96fa1e744d = player getweaponslistprimaries();

  foreach(weapon in var_2dee1c96fa1e744d) {
    if(!weapon::iswonderweapon(weapon) && isDefined(weapon.basename) && !issubstr(weapon.basename, "_me_")) {
      function_9e59db21dd35e3f6(player, weapon);
      player pack_a_punch::function_4b872bd5ad025957(weapon);

      if(player ammo_mod::function_8f59fe6e051356ce(weapon)) {
        player ammo_mod::function_e6267ae500506234(weapon, 1);
      }

      player switchtoweapon(weapon);
      break;
    }
  }
}

function private function_9e59db21dd35e3f6(player, currentweapon) {
  var_5d8cc93233d1451a = currentweapon;
  var_b1e51965a7fe0efc = currentweapon.var_1616e6fbba9a722d;
  itementry = Wallbuy::function_9881fae9e0a0e6a9(var_b1e51965a7fe0efc);

  if(isDefined(itementry)) {
    fakeitem = spawnStruct();
    max_stock_ammo = utility::get_max_stock_ammo(var_5d8cc93233d1451a, 0);
    var_827e6c420604dd2 = itementry;
    item_bundle = getscriptbundle(var_827e6c420604dd2);
    var_34cdd5cda21b2ad1 = item_bundle.scriptable;
    fakeitem.count = common_item::function_598dd39282efb544(max_stock_ammo);
    player takeweapon(currentweapon);
    var_4b6786248963c93c = player common_item::function_3f39e7be347cf7e1(item_bundle, fakeitem);
  }
}

function private function_2255a0a3d69d68e3(player, tutorial) {
  namespace_c419434b8e2c5126::function_1e7bef24ea2f4123(tutorial.objective_marker);
  namespace_c419434b8e2c5126::function_c58312077098c9c8(player, 0);
  tutorial.objective_marker = undefined;
  function_c2d775d112b8b224(player);
  player.var_40ecaafdee9445f1 = 0;
  var_d30a336079c68acb = level.var_8a39bd4f2780c4ed["station_4"]["respawn_stn_4"];
  player thread zm_utility::teleport_player(var_d30a336079c68acb.origin, var_d30a336079c68acb.angles, "training_course_stn_4_respawn");
}

function private function_d2b6f66a9c8462d3(player, tutorial) {
  level endon(#"hash_ab82ae52a4052a44");
  player endon(#"disconnect");
  wait 0.5;
  player.var_40ecaafdee9445f1 = 1;
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_4_step_1a", 3);
  machine = level.var_db52bcfd04d45a7a[0];
  namespace_c419434b8e2c5126::function_a2366cbc680198d4(player, tutorial.objective_marker, machine.origin + (0, 0, 72) + (0, 0, 16));
  player thread function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adspapcgln01", 1);
  wait 3;
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  wait 1;
  player val::set("training_course", "interactions", 1);
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_4_step_1", 3);
  level thread function_9e2d8bfccf92910d(player, 5000, "callback_condition_satisfied");
  function_74e6e24f7d28b5ea(player, "zm_packed_weapon", &function_b9cc033b00b63379);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  namespace_c419434b8e2c5126::function_1e7bef24ea2f4123(tutorial.objective_marker);
  player playSound("uin_t10_training_course_objective_success");
  player thread function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adspapcgln02", 1);
  player val::set("training_course", "interactions", 0);
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_4_step_2", 3);
  namespace_c419434b8e2c5126::function_98702f770499bea1(player, 0, 1);
  var_3bdd455166e4e8ee = level.var_8a39bd4f2780c4ed["station_4"]["zombie_spawn_pap"];
  namespace_c419434b8e2c5126::function_a2366cbc680198d4(player, tutorial.objective_marker, var_3bdd455166e4e8ee.origin + (0, 0, 72) + (0, 0, 16));
  level thread function_9b1f593b5b02a9f8([var_3bdd455166e4e8ee], "kill_zombies_criteria_met", 1, "zombie_base_armored_light");
  function_43339802c770e72d(player, 1, &function_f317f48f9b4a7710);
  namespace_c419434b8e2c5126::function_c58312077098c9c8(player, 1);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  namespace_c419434b8e2c5126::function_1e7bef24ea2f4123(tutorial.objective_marker);
  player playSound("uin_t10_training_course_objective_success");
  player function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_asdarmrdzmkilcg1", 1);
  wait 1;
  var_8e952222ebeebe21 = level.var_8a39bd4f2780c4ed["station_4"]["respawn_arsenal"];
  player zm_utility::teleport_player(var_8e952222ebeebe21.origin, var_8e952222ebeebe21.angles, "training_course_arsenal_respawn");
  player.var_40ecaafdee9445f1 = 1;
  player.var_911bd09758d4df65 = 0;
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_4_step_3a", 3);
  machine = function_47c86977a18df38b(level.var_52e94a468e66d601, player.origin);
  namespace_c419434b8e2c5126::function_a2366cbc680198d4(player, tutorial.objective_marker, machine.origin + (0, 0, 72) + (0, 0, 36));
  player thread function_9268caa7bcfa85c2(["dx_zm_aitc_zmtc_asgt_adswpnrarupgprln01", "dx_zm_aitc_zmtc_asgt_adswpnrarupgprln02"]);
  wait 3;
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  wait 1;
  function_cd03aca1ae020bc7(player);
  player val::set("training_course", "interactions", 1);
  current_weapon = player getcurrentweapon();
  rarity = player namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(current_weapon);

  if(rarity > 0) {
    player ARSENAL::function_476717af1571351c(current_weapon, 0);
  }

  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_4_step_3", 3);
  namespace_c419434b8e2c5126::function_ac53a17fd5b74658(player, &"zm_training_course/zombie_station_4_step_3_hint");
  level thread function_7584e37d78a64c8c(player, 1000, "callback_condition_satisfied");
  function_74e6e24f7d28b5ea(player, "arsenal_craft_weapon_tier", &function_b9cc033b00b63379);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  namespace_c419434b8e2c5126::function_55099ffa73b4eff1(player);
  namespace_c419434b8e2c5126::function_1e7bef24ea2f4123(tutorial.objective_marker);
  player playSound("uin_t10_training_course_objective_success");
  player thread function_9268caa7bcfa85c2(["dx_zm_aitc_zmtc_asgt_adswpnrarupgcg"]);
  player val::set("training_course", "interactions", 0);
  wait 1;
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_4_step_4", 3);
  namespace_c419434b8e2c5126::function_ac53a17fd5b74658(player, &"zm_training_course/zombie_station_4_step_4_hint");
  namespace_c419434b8e2c5126::function_98702f770499bea1(player, 0, 1);
  var_3bdd455166e4e8ee = level.var_8a39bd4f2780c4ed["station_4"]["zombie_spawn_arsenal"];
  namespace_c419434b8e2c5126::function_a2366cbc680198d4(player, tutorial.objective_marker, var_3bdd455166e4e8ee.origin + (0, 0, 72) + (0, 0, 16));
  level thread function_9b1f593b5b02a9f8([var_3bdd455166e4e8ee], "kill_zombies_criteria_met", 1, "zombie_base_armored_light");
  function_43339802c770e72d(player, 1, &function_b9469d26212afd10);
  namespace_c419434b8e2c5126::function_c58312077098c9c8(player, 1);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  namespace_c419434b8e2c5126::function_55099ffa73b4eff1(player);
  namespace_c419434b8e2c5126::function_1e7bef24ea2f4123(tutorial.objective_marker);
  player playSound("uin_t10_training_course_objective_success");
  wait 1;
  player val::set("training_course", "interactions", 1);
  playerweapons = player getweaponslistprimaries();

  foreach(weapon in playerweapons) {
    if(player ammo_mod::function_8f59fe6e051356ce(weapon)) {
      player ammo_mod::function_e6267ae500506234(weapon, 1);
    }
  }

  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_4_step_5", 3);
  namespace_c419434b8e2c5126::function_a2366cbc680198d4(player, tutorial.objective_marker, machine.origin + (0, 0, 72) + (0, 0, 36));
  brainrot::function_4d49fdd39129ad88(&function_7396eb985cc35303);
  player thread function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adsbrnrotpurpr", 1);
  level thread function_7584e37d78a64c8c(player, 500, "callback_condition_satisfied");
  function_74e6e24f7d28b5ea(player, "arsenal_craft_ammo_mod", &function_11d91021328fb5c2);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  namespace_c419434b8e2c5126::function_1e7bef24ea2f4123(tutorial.objective_marker);
  player playSound("uin_t10_training_course_objective_success");
  player thread function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adsbrnrotpucg", 1);
  wait 2;
  player val::set("training_course", "interactions", 0);
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_4_step_6", 3);
  namespace_c419434b8e2c5126::function_ac53a17fd5b74658(player, &"zm_training_course/zombie_station_4_step_6_hint");
  namespace_c419434b8e2c5126::function_a2366cbc680198d4(player, tutorial.objective_marker, var_3bdd455166e4e8ee.origin + (0, 0, 72) + (0, 0, 16));
  var_8f994ac0c0481fab = level.var_8a39bd4f2780c4ed["station_4"]["zombie_spawn_arsenal_extra"];
  level thread function_49d5f4a392e6be63(player, 2);
  level thread function_9b1f593b5b02a9f8(var_8f994ac0c0481fab, "callback_condition_satisfied", 1, undefined, 11);
  wait 5;
  brainrot::function_8c9337fec8ea11f(&function_7396eb985cc35303);
  function_74e6e24f7d28b5ea(level, "on_turned", &function_b9cc033b00b63379);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  namespace_c419434b8e2c5126::function_55099ffa73b4eff1(player);
  namespace_c419434b8e2c5126::function_1e7bef24ea2f4123(tutorial.objective_marker);
  player playSound("uin_t10_training_course_objective_success");
  player function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adsbrnrotproccg", 1);
  player val::set("training_course", "ignoreme", 1);
  player val::set("training_course", "interactions", 0);
  player thread function_a06f3edcbf68bb0e(2, "dx_zm_aitc_zmtc_asgt_adslsn4out");
  thread namespace_c419434b8e2c5126::completetutorial(player, tutorial);
}

function private function_7396eb985cc35303() {
  return false;
}

function private function_f317f48f9b4a7710(sparams) {
  weapon = sparams.objweapon;
  player = sparams.eattacker;
  pap_level = 0;

  if(isPlayer(player)) {
    pap_level = player pack_a_punch::get_pap_level(weapon);
  }

  if(pap_level > 0) {
    return true;
  }

  return false;
}

function private function_b9469d26212afd10(sparams) {
  weapon = sparams.objweapon;
  player = sparams.eattacker;
  rarity = 0;

  if(isPlayer(player)) {
    rarity = player item_weapon::function_fb81bd2fe070faa6(weapon);
  }

  if(rarity > 0) {
    return true;
  }

  return false;
}

function private function_11d91021328fb5c2(sparams) {
  if(sparams.item == "brainrot") {
    level notify(#"callback_condition_satisfied");
  }
}

function private function_49d5f4a392e6be63(player, num_kills) {
  level endon(#"game_ended");
  level endon(#"hash_ab82ae52a4052a44");
  player endon(#"death_or_disconnect");

  for(idx = 0; idx < num_kills; idx++) {
    level waittill(#"zombie_killed");
  }

  player.var_88cc283ee5d29498 = 0.999;
  player.var_d979f5d362b549ab = 1;
  player callback::add("ammomod_proc", &function_422a182f5af263f5);
}

function private function_422a182f5af263f5(sparams) {
  player = self;
  player.var_88cc283ee5d29498 = undefined;
  player.var_d979f5d362b549ab = 0;
  player callback::remove("ammomod_proc", &function_422a182f5af263f5);
}

function private function_4ec7439c68f4f0a8(player, tutorial) {
  open_door("<dev string:x5e>");

  tutorial.objective_marker = namespace_c419434b8e2c5126::function_6cc6415c4c311662();

  if(utility::issharedfuncdefined(#"zm_training_course", #"hash_6ffb1cc9fe4e2a2c")) {
    var_a0a583ecdf6af988 = utility::callsharedfunc(#"zm_training_course", #"hash_6ffb1cc9fe4e2a2c");
  }

  if(utility::issharedfuncdefined(#"zm_training_course", #"hash_edeba11d47bd605e")) {
    utility::callsharedfunc(#"zm_training_course", #"hash_edeba11d47bd605e");
  }

  assert(isDefined(var_a0a583ecdf6af988), "<dev string:x6d>");
  var_2de35ed4fad6674f = utility::getStructArray(var_a0a583ecdf6af988, "script_noteworthy");

  foreach(wallbuy_spawn in var_2de35ed4fad6674f) {
    wallbuy_spawn Wallbuy::function_6ad7ea470d0872aa(wallbuy_spawn, "green");
  }
}

function private function_2cf070f6e898edf1(player, tutorial) {
  namespace_c419434b8e2c5126::function_1e7bef24ea2f4123(tutorial.objective_marker);
  namespace_c419434b8e2c5126::function_c58312077098c9c8(player, 0);
  tutorial.objective_marker = undefined;
  function_c2d775d112b8b224(player);
}

function private function_4d8025cfbd3648d9(player, tutorial) {
  level endon(#"hash_ab82ae52a4052a44");
  player endon(#"disconnect");
  wait 0.5;
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_5_step_1a", 3);

  if(utility::issharedfuncdefined(#"zm_training_course", #"hash_8775d7c2b0206b4f")) {
    Wallbuy = utility::callsharedfunc(#"zm_training_course", #"hash_8775d7c2b0206b4f", player);
  }

  if(!isDefined(Wallbuy)) {
    Wallbuy = sortbydistance(getentitylessscriptablearray(%"wallbuy_zm_t10_sm_p04_chuck9"), player.origin)[0];
  }

  if(!isDefined(Wallbuy)) {
    var_cd83aa4416f6f058 = utility::getStructArray("sat_sm_zebra_mp", "script_noteworthy");

    if(var_cd83aa4416f6f058.size > 0) {
      Wallbuy = var_cd83aa4416f6f058[0];
    }
  }

  if(isDefined(Wallbuy)) {
    namespace_c419434b8e2c5126::function_a2366cbc680198d4(player, tutorial.objective_marker, Wallbuy.origin + (0, 0, 16));
  }

  player function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adsnwwpnlsnst", 1);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  wait 1;
  player val::set("training_course", "interactions", 1);
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_5_step_1", 3);
  player val::set("training_course", "disallow_wallbuy", 0);
  level thread function_9e2d8bfccf92910d(player, 2000, "callback_condition_satisfied");
  function_74e6e24f7d28b5ea(player, "wallbuy_purchase", &function_b9cc033b00b63379);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  player playSound("uin_t10_training_course_objective_success");
  player thread function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adswlwpnbuycg", 1);
  player val::set("training_course", "interactions", 0);
  wait 1;
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_5_step_2", 3);
  namespace_c419434b8e2c5126::function_ac53a17fd5b74658(player, &"zm_training_course/zombie_station_5_step_2_hint");
  wait 1.25;

  if(utility::issharedfuncdefined(#"zm_training_course", #"hash_b3c16b6a92965d26")) {
    var_a0a583ecdf6af988 = utility::callsharedfunc(#"zm_training_course", #"hash_b3c16b6a92965d26");
  }

  var_2de35ed4fad6674f = utility::getStructArray(var_a0a583ecdf6af988, "script_noteworthy");

  foreach(wallbuy_spawn in var_2de35ed4fad6674f) {
    thread function_6ad7ea470d0872aa(wallbuy_spawn);
  }

  function_973b872ef21736bd();
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  namespace_c419434b8e2c5126::function_55099ffa73b4eff1(player);
  namespace_c419434b8e2c5126::function_1e7bef24ea2f4123(tutorial.objective_marker);
  var_c10ab1e05075b733 = level.var_8a39bd4f2780c4ed["station_5"]["respawn_magicbox"];
  var_7028b6dbce5dbb54 = function_47c86977a18df38b(level.var_1bbb5557537e2c0c, var_c10ab1e05075b733.origin);

  if(!var_7028b6dbce5dbb54.var_f14b2b4820b635e7) {
    var_7028b6dbce5dbb54 magicbox::show_magicbox(1, 0);
    var_7028b6dbce5dbb54.var_f14b2b4820b635e7 = 1;
  }

  level.var_5542fc8f8eafa0c0 = 1;
  wait 1;
  player zm_utility::teleport_player(var_c10ab1e05075b733.origin, var_c10ab1e05075b733.angles, "training_course_magicbox_respawn");
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_5_step_3a", 3);
  namespace_c419434b8e2c5126::function_a2366cbc680198d4(player, tutorial.objective_marker, var_7028b6dbce5dbb54.origin + (0, 0, 72));
  player thread function_9268caa7bcfa85c2(["dx_zm_aitc_zmtc_asgt_adsmysbxpr", "dx_zm_aitc_zmtc_asgt_adsmysbxusepr"]);
  wait 3;
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  wait 1;
  possible_weapons = ["zm_t10_item_weapon_sh_p10_moslo500", "zm_t10_item_weapon_sn_p08_ultiger", "zm_t10_item_weapon_sm_p02_geasy9", "zm_t10_item_weapon_lm_p01_aroger10"];

  if(utility::issharedfuncdefined(#"zm_training_course", #"hash_bb09f555d7eb17d8")) {
    possible_weapons = utility::callsharedfunc(#"zm_training_course", #"hash_bb09f555d7eb17d8");
  }

  level.var_a28a6b70b096f4e5 = utility::array_random(possible_weapons);
  player val::set("training_course", "interactions", 1);
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_5_step_3", 3);
  namespace_c419434b8e2c5126::function_ac53a17fd5b74658(player, &"zm_training_course/zombie_station_5_step_3_hint");
  level thread function_9e2d8bfccf92910d(player, 950, "callback_condition_satisfied");
  function_74e6e24f7d28b5ea(player, "magicbox_purchase", &function_b9cc033b00b63379);

  if(utility::issharedfuncdefined(#"zm_training_course", #"hash_b96b1e6732a96908")) {
    level.var_a28a6b70b096f4e5 = utility::callsharedfunc(#"zm_training_course", #"hash_b96b1e6732a96908");
  } else {
    level.var_a28a6b70b096f4e5 = "zm_t10_item_weapon_pi_raygun";
  }

  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  namespace_c419434b8e2c5126::function_55099ffa73b4eff1(player);
  player playSound("uin_t10_training_course_objective_success");
  player val::set("training_course", "interactions", 0);
  wait 1;
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_5_step_4", 3);
  namespace_c419434b8e2c5126::function_ac53a17fd5b74658(player, &"zm_training_course/zombie_station_5_step_4_hint");
  player function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adsmysbxrrlpr", 1);
  player val::set("training_course", "interactions", 1);
  level thread function_9e2d8bfccf92910d(player, 950, "callback_condition_satisfied");
  function_74e6e24f7d28b5ea(player, "magicbox_purchase", &function_b9cc033b00b63379);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  namespace_c419434b8e2c5126::function_55099ffa73b4eff1(player);
  namespace_c419434b8e2c5126::function_1e7bef24ea2f4123(tutorial.objective_marker);
  player playSound("uin_t10_training_course_objective_success");
  level.var_a28a6b70b096f4e5 = undefined;
  player val::set("training_course", "interactions", 0);
  wait 1;
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_5_step_5", 3);
  player thread function_9268caa7bcfa85c2(["dx_zm_aitc_zmtc_asgt_adsmysbxraybuycgln01", "dx_zm_aitc_zmtc_asgt_adsmysbxraybuycgln02"]);
  function_973b872ef21736bd();
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  wait 1;
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_5_step_6", 3);
  namespace_c419434b8e2c5126::function_98702f770499bea1(player, 0, 3);
  var_8f994ac0c0481fab = level.var_8a39bd4f2780c4ed["station_5"]["zombie_spawn"];
  var_ceacc91b7c1b9dc7 = function_b23380118f690ea4(var_8f994ac0c0481fab);
  namespace_c419434b8e2c5126::function_a2366cbc680198d4(player, tutorial.objective_marker, var_ceacc91b7c1b9dc7 + (0, 0, 72) + (0, 0, 16));
  level thread function_9b1f593b5b02a9f8(var_8f994ac0c0481fab, "kill_zombies_criteria_met");
  function_43339802c770e72d(player, 3, ["MOD_PROJECTILE", "MOD_PROJECTILE_SPLASH"]);
  namespace_c419434b8e2c5126::function_c58312077098c9c8(player, 1);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  namespace_c419434b8e2c5126::function_1e7bef24ea2f4123(tutorial.objective_marker);
  player playSound("uin_t10_training_course_objective_success");
  player function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adsraykilcg", 1);
  player thread function_a06f3edcbf68bb0e(2, "dx_zm_aitc_zmtc_asgt_adslsn5out");
  thread namespace_c419434b8e2c5126::completetutorial(player, tutorial);
}

function private function_6ad7ea470d0872aa(wallbuy_spawn) {
  level endon(#"game_ended");
  var_cb5377751f030f6c = "orange";

  if(isDefined(wallbuy_spawn.var_f9b6c5834058f21c.rarity)) {
    switch (wallbuy_spawn.var_f9b6c5834058f21c.rarity) {
      case #"hash_1393412d7401c646":
        var_cb5377751f030f6c = "green";
        break;
      case #"hash_883ff07272b4f9c":
        var_cb5377751f030f6c = "blue";
        break;
      case #"hash_778bb52ecd08072d":
        var_cb5377751f030f6c = "purple";
        break;
      case #"hash_598a30e44f53045f":
        var_cb5377751f030f6c = "orange";
        break;
      case #"hash_35bb3bd014c77f4b":
        var_cb5377751f030f6c = "orange";
        break;
    }
  }

  wallbuy_spawn Wallbuy::function_6ad7ea470d0872aa(wallbuy_spawn, var_cb5377751f030f6c);
}

function private function_febedc83b98dff55(player, tutorial) {
  open_door("<dev string:x5e>");

  tutorial.objective_marker = namespace_c419434b8e2c5126::function_6cc6415c4c311662();
  level.maxsquadsize = 2;
}

function private function_b5309d1845caac74(player, tutorial) {
  namespace_c419434b8e2c5126::function_1e7bef24ea2f4123(tutorial.objective_marker);
  tutorial.objective_marker = undefined;
  function_c2d775d112b8b224(player);
}

function private function_535a23bc46d2508e(player, tutorial) {
  level endon(#"hash_ab82ae52a4052a44");
  player endon(#"disconnect");
  wait 0.5;
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_6_step_1", 3);
  player function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adsln6trns");
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  player val::set("training_course", "interactions", 0);
  wait 1;
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_6_step_2", 3);
  player function_9268caa7bcfa85c2(["dx_zm_aitc_zmtc_asgt_adsslfrevintro", "dx_zm_aitc_zmtc_asgt_adsslfrevgv"]);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  wait 1;

  if(player usinggamepad()) {
    namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_6_step_3_gamepad", 3);
  } else {
    namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_6_step_3", 3);
  }

  player laststand::function_39844c1e879cc048(1);
  function_60f96011bfd97393(0);
  player.var_57e1d1441440e957 = 1200;
  player forcelaststand();
  player thread function_9268caa7bcfa85c2(["dx_zm_aitc_zmtc_asgt_adsslfrevdwnrct", "dx_zm_aitc_zmtc_asgt_adsdwntmrtutln01", "dx_zm_aitc_zmtc_asgt_adsdwntmrtutln02"]);
  function_74e6e24f7d28b5ea(player, #"hash_8a9074faaf7b732f", &function_b9cc033b00b63379);
  function_60f96011bfd97393(1);
  player laststand::function_39844c1e879cc048(1);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  player playSound("uin_t10_training_course_objective_success");
  player function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adsslfrevcg");
  wait 1;
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_6_step_4", 3);
  player function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adsrevtrns");
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  player val::set("training_course", "interactions", 0);
  wait 1;
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_6_step_5", 3);
  player thread function_9268caa7bcfa85c2(["dx_zm_aitc_zmtc_asgt_adsdwnbotpr", "dx_zm_aitc_zmtc_asgt_adsdwnicntut"]);
  [var_6f01fbccc2e791fd] = level.var_8a39bd4f2780c4ed["station_6"]["bot_spawn"];

  if(!isDefined(level.var_6a532d74c803d34)) {
    bot = namespace_c419434b8e2c5126::spawnbot(var_6f01fbccc2e791fd.origin, var_6f01fbccc2e791fd.angles, player.team);
    level.var_6a532d74c803d34 = bot;
    waitframe();
  }

  bot = level.var_6a532d74c803d34;
  bot.var_57e1d1441440e957 = 1200;
  function_60f96011bfd97393(0);
  bot forcelaststand();
  function_60f96011bfd97393(1);
  function_973b872ef21736bd();
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  player playSound("uin_t10_training_course_objective_success");
  wait 1;

  if(player usinggamepad()) {
    namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_6_step_6_gamepad", 3);
  } else {
    namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_6_step_6", 3);
  }

  player thread function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adsbotrevpr");
  function_74e6e24f7d28b5ea(bot, #"hash_8a9074faaf7b732f", &function_b9cc033b00b63379);
  wait 2.5;
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  player playSound("uin_t10_training_course_objective_success");
  bot sethidenameplate(0);
  bot botsetpathingstyle(undefined);
  bot botsetawareness(1);
  bot botsetflag("force_sprint", 1);
  bot.ignoreall = 0;
  bot botsetflag("disable_movement", 0);
  bot botsetflag("disable_rotation", 0);
  bot botsetflag("dont_path_to_enemy", 0);
  bot botsetflag("disable_random_goal", 0);
  bot botsetflag("no_enemy_search", 0);
  bot botsetflag("disable_attack", 0);
  current_weapon = bot getcurrentweapon();
  bot pack_a_punch::pap_weapon(current_weapon, 0);
  bot thread function_298fdb2aaca2f41f(player);
  player function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adsbotrevcg");
  player thread function_a06f3edcbf68bb0e(2, "dx_zm_aitc_zmtc_asgt_adslsn6out");
  player thread function_a06f3edcbf68bb0e(10, ["dx_zm_aitc_zmtc_asgt_adsdthstgexpln01", "dx_zm_aitc_zmtc_asgt_adsdthstgexpln02", "dx_zm_aitc_zmtc_asgt_adsdthstgexpln03", "dx_zm_aitc_zmtc_asgt_adsdthstgexpln04"]);
  thread namespace_c419434b8e2c5126::completetutorial(player, tutorial);
}

function private forcelaststand() {
  self dodamage(self.maxhealth * 2, self.origin, self, undefined, "MOD_TRIGGER_HURT");
}

function private function_c0760812b43a7810(player, tutorial) {
  tutorial.objective_marker = namespace_c419434b8e2c5126::function_6cc6415c4c311662();
  level.var_acc09d0960bca0cc = 99;
  player val::set("training_course", "allow_scripted_bgb_use", 0);
  level.var_dc9372ef3dd40240 = arrayrandomize(level.var_dc9372ef3dd40240);

  for(i = 1; i < 4; i++) {
    player bgb::function_d9c0fbf34ae14706(i, level.var_dc9372ef3dd40240[i]);
  }
}

function private function_66b0128000fcadb9(player, tutorial) {
  namespace_c419434b8e2c5126::function_1e7bef24ea2f4123(tutorial.objective_marker);
  tutorial.objective_marker = undefined;
  player.var_20a46fc07cec1dd5 = 0;
  player val::set("training_course", "allow_scripted_bgb_use", 1);
  function_2f2c0b5928e1a523(1);
  function_c2d775d112b8b224(player);
}

function private function_9d450b0413fb6901(player, tutorial) {
  level endon(#"hash_ab82ae52a4052a44");
  player endon(#"disconnect");
  player val::set("training_course", "interactions", 0);
  wait 0.5;

  if(utility::issharedfuncdefined(#"zm_training_course", #"hash_1bd21ef18846d762")) {
    utility::callsharedfunc(#"zm_training_course", #"hash_1bd21ef18846d762", player);
  }

  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_6_step_1", 3);
  function_973b872ef21736bd();
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  wait 1;
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_6_step_2a", 3);
  function_973b872ef21736bd();

  if(utility::issharedfuncdefined(#"zm_training_course", #"hash_195f203d03088d84")) {
    utility::callsharedfunc(#"zm_training_course", #"hash_195f203d03088d84", player);
  }

  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  wait 1;

  if(player usinggamepad()) {
    namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_6_step_2_gamepad", 3);
  } else {
    namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_6_step_2", 3);
  }

  function_a5d4f159a8724eaf(player, "gobblegum_updated_modal_list_state");
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  player playSound("uin_t10_training_course_objective_success");
  wait 1;
  var_6c99b9b7e6bade48 = level function_14e4f4c28675af59(player);

  if(var_6c99b9b7e6bade48) {
    if(player usinggamepad()) {
      namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_6_step_3_gamepad", 3);
    } else {
      namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_6_step_3", 3);
    }

    player.var_20a46fc07cec1dd5 = 1;
    player val::set("training_course", "allow_scripted_bgb_use", 1);
    utility::flag_set("begin_round_logic");
    function_74e6e24f7d28b5ea(player, "on_gobblegum_used", &function_b9cc033b00b63379);

    if(utility::issharedfuncdefined(#"zm_training_course", #"hash_70c5a48db480e546")) {
      utility::callsharedfunc(#"zm_training_course", #"hash_70c5a48db480e546", player);
    }

    player.var_20a46fc07cec1dd5 = 0;
    player val::set("training_course", "allow_scripted_bgb_use", 0);
    utility::flag_clear("begin_round_logic");
    namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
    player playSound("uin_t10_training_course_objective_success");
    wait 1;
    namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_6_step_4", 3);
    function_973b872ef21736bd();
    namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
    wait 1;
  }

  if(utility::issharedfuncdefined(#"zm_training_course", #"hash_b02a2a8452300ba8")) {
    utility::callsharedfunc(#"zm_training_course", #"hash_b02a2a8452300ba8", player);
  }

  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_6_step_5", 3);
  function_2f2c0b5928e1a523(0);
  player val::set("training_course", "interactions", 1);
  var_8f3c6d9bfac0905f = level.var_8a39bd4f2780c4ed["station_6"]["objective_bgb"];
  namespace_c419434b8e2c5126::function_a2366cbc680198d4(player, tutorial.objective_marker, var_8f3c6d9bfac0905f.origin + (0, 0, 72));
  function_74e6e24f7d28b5ea(player, "on_gobblegum_purchased", &function_b9cc033b00b63379);

  if(utility::issharedfuncdefined(#"zm_training_course", #"hash_c4d85b5fed40904a")) {
    utility::callsharedfunc(#"zm_training_course", #"hash_c4d85b5fed40904a", player);
  }

  player.gumball_taken = 0;
  level thread function_b3b33f33d51c9308(player);
  function_2f2c0b5928e1a523(1);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  namespace_c419434b8e2c5126::function_1e7bef24ea2f4123(tutorial.objective_marker);
  player playSound("uin_t10_training_course_objective_success");
  wait 2;
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_6_step_6", 3);
  function_973b872ef21736bd();
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  wait 1;

  if(player.gumball_taken) {
    wait 3;
  }

  player.gumball_taken = 0;
  player val::set("training_course", "interactions", 0);

  if(utility::issharedfuncdefined(#"zm_training_course", #"hash_25ee19c5f56e5431")) {
    utility::callsharedfunc(#"zm_training_course", #"hash_25ee19c5f56e5431", player);
  }

  player thread function_a06f3edcbf68bb0e(2, "dx_zm_aitc_zmtc_asgt_adslsn6out");
  thread namespace_c419434b8e2c5126::completetutorial(player, tutorial);
}

function private function_14e4f4c28675af59(player) {
  for(i = 0; i < 3; i++) {
    if(isDefined(player.var_b02f6e7abbbc8a84[i])) {
      return true;
    }
  }

  return false;
}

function private function_b3b33f33d51c9308(player) {
  level endon(#"game_ended");
  player endon(#"disconnect");
  player utility::waittill_any_timeout(10, "user_grabbed_bgb");
  player.gumball_taken = 1;
}

function private function_a87f749374486a53(player, tutorial) {
  if(utility::issharedfuncdefined(#"zm_training_course", #"hash_8b8d8bc42c42f8de")) {
    utility::callsharedfunc(#"zm_training_course", #"hash_8b8d8bc42c42f8de");
  }

  tutorial.objective_marker = namespace_c419434b8e2c5126::function_6cc6415c4c311662();
  player function_ef6c39f02f754ba7();
}

function private function_3d6234f0b31e8a16(player, tutorial) {
  namespace_c419434b8e2c5126::function_1e7bef24ea2f4123(tutorial.objective_marker);
  tutorial.objective_marker = undefined;
  player val::set("training_course", "allow_scripted_bgb_use", 0);

  if(utility::issharedfuncdefined(#"zm_training_course", #"hash_d90d9dc519b1dcdb")) {
    utility::callsharedfunc(#"zm_training_course", #"hash_d90d9dc519b1dcdb");
    return;
  }

  level thread function_6383c7176d563b3c(player, tutorial);
}

function function_6383c7176d563b3c(player, tutorial) {
  utility::flag_wait_or_timeout("zm_exfil_scene_done", 30);
  function_c2d775d112b8b224(player);
}

function private function_3a7813b3938ae7b8(player, tutorial) {
  level endon(#"hash_ab82ae52a4052a44");
  player endon(#"disconnect");
  player setclientomnvar("is_in_training_course_tutorial_station", 0);
  wait 0.5;

  if(utility::issharedfuncdefined(#"zm_training_course", #"hash_ef0442be4157154")) {
    utility::callsharedfunc(#"zm_training_course", #"hash_ef0442be4157154", player, tutorial);
    return;
  }

  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_7_step_1", 3);
  player function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adsexflsnst", 1);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  wait 1;
  player val::set("training_course", "interactions", 1);
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_7_step_2", 3);
  player thread function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adsexfrndcdntut", 1);
  s_exfil = exfil::function_4c8ac0dbd10c57("Exfil_0");
  s_exfil notify(#"hash_38aa0d5d2049ee62");
  s_exfil.var_4e22658e2bd48b82 zm_exfil::function_ca4b478da8448624(s_exfil, 1);
  function_74e6e24f7d28b5ea(level, "zm_exfil_started", &function_b9cc033b00b63379);
  player.var_20a46fc07cec1dd5 = 1;
  player val::set("training_course", "allow_scripted_bgb_use", 1);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  player playSound("uin_t10_training_course_objective_success");
  player thread function_a647d2d93bf91cc5("dx_zm_aitc_zmtc_asgt_adsclchpcg", 1);
  player val::set("training_course", "interactions", 0);
  wait 1;
  player val::reset("training_course", "ignoreme");
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_7_step_3", 3);
  namespace_c419434b8e2c5126::function_ac53a17fd5b74658(player, &"zm_training_course/zombie_station_7_step_3_hint");
  player thread function_a06f3edcbf68bb0e(15, "dx_zm_aitc_zmtc_asgt_adsdfnlztut");
  level thread function_6cd33f0c3fa658f6();
  function_74e6e24f7d28b5ea(level, "on_exfil_complete_kill_count", &function_b9cc033b00b63379);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  namespace_c419434b8e2c5126::function_55099ffa73b4eff1(player);
  player playSound("uin_t10_training_course_objective_success");
  player thread function_9268caa7bcfa85c2(["dx_zm_aitc_zmtc_asgt_adsexfcmpcg", "dx_zm_aitc_zmtc_asgt_adscrscmpcg"]);
  player val::set("training_course", "ignoreme", 1);
  wait 1;
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_7_step_4", 3);
  namespace_c419434b8e2c5126::function_ac53a17fd5b74658(player, &"zm_training_course/zombie_station_7_step_4_hint");
  function_74e6e24f7d28b5ea(level, "zm_exfil_success", &function_b9cc033b00b63379);

  if(level.players.size > 1) {
    bots::drop_bots(1, player.team);
  }

  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  namespace_c419434b8e2c5126::function_55099ffa73b4eff1(player);
  player playSound("uin_t10_training_course_objective_success");
  thread namespace_c419434b8e2c5126::completetutorial(player, tutorial);
}

function private function_6cd33f0c3fa658f6() {
  level endon(#"game_ended");
  level endon(#"hash_a0f82fea8167e943");
  level endon(#"on_exfil_complete_kill_count");
  var_bc3cf24e3520ee87 = level.var_d52bb6769ac8f826 - 15;
  wait var_bc3cf24e3520ee87;
  level.var_c345d20c7156a1d4 = &function_d49e69576d0e4771;
  zm_utility::function_d65026d5f7ec85db();
}

function private function_d49e69576d0e4771(params) {
  exfil::function_359d50476a775d10(self.s_exfil);
}

function function_43339802c770e72d(player, var_a057eb12b66870b7, var_28ac403e008f33ea) {
  level endon(#"game_ended");
  level endon(#"hash_a0f82fea8167e943");

  if(!level callback::exists("on_zombie_ai_killed", &function_b70b39f3df8b15cb)) {
    level callback::add("on_zombie_ai_killed", &function_b70b39f3df8b15cb);
  }

  level.var_c0dddf3ce445817c = 0;
  level.var_242001fe68239481 = var_a057eb12b66870b7;
  level.var_638d5dfdbd4167ac = var_28ac403e008f33ea;
  level thread function_a495aec4e613b0f7(player, var_a057eb12b66870b7);
  level waittill(#"kill_zombies_criteria_met");
  level callback::remove("on_zombie_ai_killed", &function_b70b39f3df8b15cb);
}

function private function_b70b39f3df8b15cb(sparams) {
  if(isDefined(self.attractor)) {
    zombie_attractor_manager::function_dcfb4c31f1d97cd2(self.attractor);
  }

  var_21d23798c1cbacce = 0;

  if(isstring(level.var_638d5dfdbd4167ac)) {
    if(sparams.smeansofdeath == level.var_638d5dfdbd4167ac) {
      var_21d23798c1cbacce = 1;
    }
  } else if(isarray(level.var_638d5dfdbd4167ac)) {
    var_21d23798c1cbacce = arraycontains(level.var_638d5dfdbd4167ac, sparams.smeansofdeath);
  } else if(isfunction(level.var_638d5dfdbd4167ac)) {
    var_21d23798c1cbacce = [[level.var_638d5dfdbd4167ac]](sparams);
  }

  if(var_21d23798c1cbacce && isDefined(level.var_c0dddf3ce445817c)) {
    level.var_c0dddf3ce445817c++;
    self.s_spawn.var_b79ee8d5acac5062 = 1;
    level notify(#"hash_3fb8616a6c5ad37f");

    if(level.var_c0dddf3ce445817c >= level.var_242001fe68239481) {
      level notify(#"kill_zombies_criteria_met");
    }
  }

  level notify(#"zombie_killed");
}

function private function_9240968dc87848e1(sparams) {
  level notify(#"zombie_killed");
}

function private function_a495aec4e613b0f7(player, var_a057eb12b66870b7) {
  self notify(#"hash_7faa62a899921f20");
  self endon(#"hash_7faa62a899921f20");
  level endon(#"game_ended");
  level endon(#"hash_a0f82fea8167e943");
  var_d50bc4ec90538986 = namespace_c419434b8e2c5126::function_ce08700870078f55(player);

  while(var_d50bc4ec90538986) {
    level waittill(#"hash_3fb8616a6c5ad37f");
    namespace_c419434b8e2c5126::function_baee265bb13dd11e(player, level.var_c0dddf3ce445817c, var_a057eb12b66870b7);
  }
}

function function_ccbb314289f4ef4d(var_8f994ac0c0481fab, var_a489514894de55fa, var_2778b8b5f8c78841 = 1, var_c60105d2445aa45f) {
  level endon(#"game_ended");
  level endon(#"hash_a0f82fea8167e943");
  level endon(var_a489514894de55fa);
  level thread function_8a86cc978adf4bd6(var_a489514894de55fa);
  var_e4e8616556d50d02 = var_8f994ac0c0481fab.size;

  for(var_f84642f6df1fbcd4 = 0; true; var_f84642f6df1fbcd4++) {
    if(var_f84642f6df1fbcd4 % var_e4e8616556d50d02 == 0) {
      if(level.players.size == 0) {
        return;
      }

      foreach(s_spawn in var_8f994ac0c0481fab) {
        var_c60105d2445aa45f = function_895c1f0819999b60(var_c60105d2445aa45f ?? "zombie_base", s_spawn.origin);
        zombie = agent_manager::spawn_agent(var_c60105d2445aa45f ?? "zombie_base", s_spawn.origin, s_spawn.angles);
        zombie.var_a13bed1ac47e1b2c = 1;
        zombie.no_powerups = 1;
        zombie hudoutlineenableforclients(level.players, "outline_nodepth_red");
        level thread function_29f84129cf020311(zombie, s_spawn, var_2778b8b5f8c78841);
        wait randomfloatrange(0.5, 1.5);
      }
    }

    level waittill(#"zombie_killed");
  }
}

function function_9b1f593b5b02a9f8(var_8f994ac0c0481fab, var_a489514894de55fa, var_2778b8b5f8c78841 = 1, var_c60105d2445aa45f, var_9073519bf8a9f0a = 0) {
  level endon(#"game_ended");
  level endon(#"hash_a0f82fea8167e943");
  level endon(var_a489514894de55fa);
  level thread function_8a86cc978adf4bd6(var_a489514894de55fa, var_9073519bf8a9f0a);

  foreach(s_spawn in var_8f994ac0c0481fab) {
    s_spawn.var_b79ee8d5acac5062 = 0;
    level thread function_37b13a84849a1001(s_spawn, var_a489514894de55fa, var_2778b8b5f8c78841, var_c60105d2445aa45f);
    wait randomfloatrange(0.5, 1.5);
  }
}

function function_895c1f0819999b60(var_c60105d2445aa45f, spawn_position) {
  zone_struct = zone_manager::function_90e5c3e2272b0130(spawn_position);

  if(isDefined(zone_struct.subclass_to_aitype_map)) {
    ai_type = subclass_to_aitype_map::function_427ae77ce1056e01(var_c60105d2445aa45f, [zone_struct.subclass_to_aitype_map]);
  }

  return ai_type;
}

function private function_37b13a84849a1001(s_spawn, var_a489514894de55fa, var_2778b8b5f8c78841, var_c60105d2445aa45f) {
  level endon(#"game_ended");
  level endon(#"hash_a0f82fea8167e943");
  level endon(var_a489514894de55fa);

  while(!s_spawn.var_b79ee8d5acac5062) {
    if(level.players.size == 0) {
      return;
    }

    if(var_c60105d2445aa45f == "zombie_base") {
      var_c60105d2445aa45f = function_895c1f0819999b60(var_c60105d2445aa45f ?? "zombie_base", s_spawn.origin);
    }

    zombie = agent_manager::spawn_agent(var_c60105d2445aa45f ?? "zombie_base", s_spawn.origin, s_spawn.angles);
    zombie.var_a13bed1ac47e1b2c = 1;
    zombie.no_powerups = 1;
    zombie.s_spawn = s_spawn;
    zombie hudoutlineenableforclients(level.players, "outline_nodepth_red");
    level thread function_29f84129cf020311(zombie, s_spawn, var_2778b8b5f8c78841);
    zombie waittill(#"death");
    wait randomfloatrange(0, 1);
  }
}

function private function_29f84129cf020311(zombie, s_spawn, var_2778b8b5f8c78841) {
  level endon(#"game_ended");
  level endon(#"hash_a0f82fea8167e943");
  zombie agent_spawner::function_ce10e453e7f7bb8e(s_spawn);

  if(var_2778b8b5f8c78841) {
    var_be17fae8e83d6e7b = spawnStruct();
    var_be17fae8e83d6e7b.origin = zombie.origin;
    var_be17fae8e83d6e7b.angles = s_spawn.angles;
    zombie.attractor = zombie zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_be17fae8e83d6e7b, 3);
  }
}

function private function_8a86cc978adf4bd6(var_d54f5b42b6ec8f1e, var_9073519bf8a9f0a) {
  level endon(#"game_ended");
  level endon(#"hash_a0f82fea8167e943");
  level waittill(var_d54f5b42b6ec8f1e);

  if(isDefined(var_9073519bf8a9f0a)) {
    wait var_9073519bf8a9f0a;
  }

  zm_utility::function_d65026d5f7ec85db();
}

function function_74e6e24f7d28b5ea(call_on, var_531b7acf112cb1d, var_27c7197dc47a2607) {
  level endon(#"game_ended");
  level endon(#"hash_a0f82fea8167e943");

  if(!call_on callback::exists(var_531b7acf112cb1d, var_27c7197dc47a2607)) {
    call_on callback::add(var_531b7acf112cb1d, var_27c7197dc47a2607);
  }

  if(!level callback::exists("on_zombie_ai_killed", &function_9240968dc87848e1)) {
    level callback::add("on_zombie_ai_killed", &function_9240968dc87848e1);
  }

  level thread function_bc3dbc4d133243e6(call_on, var_531b7acf112cb1d, var_27c7197dc47a2607);
  level waittill(#"callback_condition_satisfied");
  call_on callback::remove(var_531b7acf112cb1d, var_27c7197dc47a2607);
  level callback::remove("on_zombie_ai_killed", &function_9240968dc87848e1);
}

function private function_bc3dbc4d133243e6(call_on, var_531b7acf112cb1d, var_27c7197dc47a2607) {
  level endon(#"game_ended");
  level endon(#"callback_condition_satisfied");
  level waittill(#"hash_a0f82fea8167e943");
  call_on callback::remove(var_531b7acf112cb1d, var_27c7197dc47a2607);
}

function function_973b872ef21736bd(var_6d815ad7a2a2ca62 = 0) {
  level endon(#"game_ended");
  level endon(#"hash_a0f82fea8167e943");
  wait 5 + var_6d815ad7a2a2ca62;
}

function function_c2d775d112b8b224(player) {
  level notify(#"hash_a0f82fea8167e943");
  level thread zm_utility::function_d65026d5f7ec85db();
  level callback::remove("on_zombie_ai_killed", &function_b70b39f3df8b15cb);
  level callback::remove("on_zombie_ai_killed", &function_9240968dc87848e1);

  if(isDefined(player)) {
    player val::set("training_course", "ignoreme", 0);
    player val::set("training_course", "interactions", 0);
  }
}

function function_a5d4f159a8724eaf(player, var_4f74e80ee96b88e5) {
  level endon(#"game_ended");
  player endon(#"disconnect");

  while(true) {
    player waittill(#"luinotifyserver", channel, value);

    if(channel == var_4f74e80ee96b88e5) {
      return;
    }
  }
}

function function_9e2d8bfccf92910d(player, var_b963f213353eec58, var_a489514894de55fa) {
  level endon(#"game_ended");
  level endon(var_a489514894de55fa);

  while(true) {
    var_d0f404e9d508eca2 = player currency::get_currency_amount(#"essence");

    if(var_d0f404e9d508eca2 < var_b963f213353eec58) {
      player currency::set_currency_amount(#"essence", var_b963f213353eec58);
    }

    wait 1;
  }
}

function function_7584e37d78a64c8c(player, var_b963f213353eec58, var_a489514894de55fa) {
  level endon(#"game_ended");
  level endon(var_a489514894de55fa);

  while(true) {
    var_beaf86dcc49cca69 = player currency::get_currency_amount(#"salvage");

    if(var_beaf86dcc49cca69 < var_b963f213353eec58) {
      player currency::set_currency_amount(#"salvage", var_b963f213353eec58);
    }

    wait 1;
  }
}

function open_door(var_add21afa27c8ebf6) {
  level endon(#"game_ended");
  level utility::flag_wait("doorbuy_init_complete");

  foreach(s_doorbuy in level.a_s_doorbuys) {
    if(s_doorbuy.target2 == var_add21afa27c8ebf6) {
      s_doorbuy.interact.var_df00f5fbf4a6d195 = 0;
      s_doorbuy.interact thread doorbuy::doorbuy_used(undefined, undefined, 1);
      return;
    }
  }
}

function function_78c8f97212bb7409(var_add21afa27c8ebf6) {
  foreach(s_doorbuy in level.a_s_doorbuys) {
    if(isDefined(s_doorbuy) && s_doorbuy.target2 == var_add21afa27c8ebf6 && isDefined(s_doorbuy.script_flag_set)) {
      var_54196d8915743f8c = strtok(s_doorbuy.script_flag_set, ", ");
      return var_54196d8915743f8c;
    }
  }

  return [];
}

function function_288d30ef0b434b1(flags) {
  foreach(flag in flags) {
    if(utility::flag(flag)) {
      return true;
    }
  }

  return false;
}

function private function_b23380118f690ea4(a_structs) {
  var_6ff6e0e659ba83ad = (0, 0, 0);

  foreach(struct in a_structs) {
    var_6ff6e0e659ba83ad += struct.origin;
  }

  return var_6ff6e0e659ba83ad / a_structs.size;
}

function private function_f25dfd869fb237a7(einflictor, victim, eattacker, idamage, smeansofdeath, objweapon, vpoint, vdir, shitloc, idflags, var_cdd29ad5d1362c2) {
  if(victim.team == level.players[0].team) {
    idamage *= victim.health / victim.maxhealth;

    if(victim.health - idamage <= 0) {
      idamage = 0;
    }
  }

  return idamage;
}

function private function_60f96011bfd97393(value) {
  if(value) {
    level.modifyplayerdamage = &function_f25dfd869fb237a7;
    return;
  }

  level.modifyplayerdamage = undefined;
}

function private function_298fdb2aaca2f41f(player) {
  self notify(#"hash_e288d581432531f");
  self endon(#"hash_e288d581432531f");
  level endon(#"game_ended");

  while(true) {
    if(isalive(self)) {
      if(isDefined(player)) {
        var_c19642af390e00fb = 250;

        if(distancesquared(player.origin, self.origin) > var_c19642af390e00fb * var_c19642af390e00fb) {
          var_48a2f0cf8e57c54 = player.origin + anglesToForward(player.angles) * 48;
          self botsetscriptgoal(var_48a2f0cf8e57c54, var_c19642af390e00fb, "critical");
        }
      }
    }

    wait 3;
  }
}

function function_9268caa7bcfa85c2(var_dfa4cea2a5977d8) {
  self notify(#"hash_f772b6ae5bf04dd0");
  self endon(#"hash_f772b6ae5bf04dd0");
  level endon(#"game_ended");
  player = self;

  foreach(dialogue in var_dfa4cea2a5977d8) {
    if(isDefined(player)) {
      player function_a647d2d93bf91cc5(dialogue, 1);
      wait 0.75;
      continue;
    }

    return;
  }
}

function function_a06f3edcbf68bb0e(var_5643b1c35c489f83, dialogue) {
  level endon(#"game_ended");
  player = self;
  wait var_5643b1c35c489f83;

  if(isDefined(player)) {
    if(isarray(dialogue)) {
      function_9268caa7bcfa85c2(dialogue);
      return;
    }

    player function_a647d2d93bf91cc5(dialogue, 1);
  }
}

function function_a647d2d93bf91cc5(dialogue, var_f5d6b810e4d78840 = 0) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  player = self;
  zm_quest::function_8934bb2a9028bdc5();

  if(var_f5d6b810e4d78840) {
    player stopsoundchannel("voice_radio_2d");
  }

  player dialogue::say(dialogue, 1, 0, 0);
}