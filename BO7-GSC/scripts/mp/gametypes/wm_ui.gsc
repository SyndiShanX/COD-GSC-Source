/******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\wm_ui.gsc
******************************************/

#using script_1aadb848a02a4cf5;
#using script_49e4a4c208f44b76;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\gametypes\obj_captureflag;
#using scripts\mp\gametypes\wm_objectives;
#using scripts\mp\hud_message;

#namespace wm_ui;

function init() {
  waittillframeend();
  flags::gameflaginit("ui_objectives_setup", 0);
}

function function_a76fff18cfaadc94(capture_zones) {
  player = self;
  custom_icon = undefined;
  var_9ca47b3db62e832a = 0;
  total_zones = 0;
  show_counter = 0;

  if(isDefined(capture_zones)) {
    if(capture_zones.size == 1) {
      icon_suffix = capture_zones[0].objectivekey;

      switch (icon_suffix) {
        case #"hash_fac2c5f6bddd49bd":
          custom_icon = 0;
          break;
        case #"hash_fac2c2f6bddd4504":
          custom_icon = 1;
          break;
        case #"hash_fac2c3f6bddd4697":
          custom_icon = 2;
          break;
      }

      var_9ca47b3db62e832a = 1;
    } else if(capture_zones.size > 1) {
      show_counter = 1;
      total_zones = capture_zones.size;
    }
  }

  var_8ae2a4c6670d8b41 = wm_objectives::function_918d2f8f04e8780c();

  if(player.pers["team"] == game["attackers"]) {
    uid = namespace_4c5fce57fb970de0::generate_uid("WAR_CAPTURE_UID");
    ui_key = "WAR_CAPTURE";
    player start_objective(uid, ui_key);

    if(isDefined(custom_icon)) {
      namespace_4c5fce57fb970de0::function_28e98b5417e27068(player, uid, custom_icon);
    }

    namespace_4c5fce57fb970de0::function_d6a164b1dad285cf(player, uid, var_9ca47b3db62e832a);

    if(show_counter) {
      function_f39f7342f15df7ea(player, uid, total_zones, var_8ae2a4c6670d8b41);
    }
  } else if(player.pers["team"] == game["defenders"]) {
    uid = namespace_4c5fce57fb970de0::generate_uid("WAR_DEFEND_UID");
    ui_key = "WAR_DEFEND";
    player start_objective(uid, ui_key);

    if(isDefined(custom_icon)) {
      namespace_4c5fce57fb970de0::function_28e98b5417e27068(player, uid, custom_icon);
    }

    namespace_4c5fce57fb970de0::function_d6a164b1dad285cf(player, uid, var_9ca47b3db62e832a);

    if(show_counter) {
      function_f39f7342f15df7ea(player, uid, total_zones, var_8ae2a4c6670d8b41);
    }
  }

  if(var_9ca47b3db62e832a) {
    player thread function_8ba0a3ea57c90162();
  }

  if(show_counter) {
    player thread function_9fc9d073a31491e1();
  }
}

function function_8ba0a3ea57c90162() {
  level endon(#"game_ended");
  level endon(#"hash_c15b2f48d30da9c9");

  while(true) {
    if(!isalive(self)) {
      break;
    }

    if(isDefined(level.zone.capture_zones)) {
      if(level.zone.capture_zones.size > 1) {
        break;
      }

      zone = level.zone.capture_zones[0];
      progress = zone.curprogress / zone.usetime;
      state = undefined;

      if(zone.stalemate) {
        state = 1;
      } else if(self.pers["team"] == game["attackers"]) {
        state = 2;
      } else if(self.pers["team"] == game["defenders"]) {
        state = 3;
      } else {
        state = 0;
      }

      function_8dfc9c04f8d1b0d6(self, progress, state);
    }

    waitframe();
  }
}

function function_9fc9d073a31491e1() {
  level endon(#"game_ended");
  level endon(#"hash_c15b2f48d30da9c9");
  self endon(#"disconnect");
  var_8ae2a4c6670d8b41 = wm_objectives::function_918d2f8f04e8780c();

  while(var_8ae2a4c6670d8b41 > 0) {
    level waittill(#"hash_c050f2b2b9dce87b");
    var_8ae2a4c6670d8b41--;
    function_f26fe2d73ef3a033(self, var_8ae2a4c6670d8b41);
  }
}

function function_3f36d437cf26e2f6(objectives) {
  player = self;

  if(isDefined(objectives)) {
    if(!isDefined(level.var_412867c78192c3bd)) {
      level.var_412867c78192c3bd = spawnStruct();
    }

    if(!isDefined(level.var_412867c78192c3bd.total_bombs)) {
      level.var_412867c78192c3bd.total_bombs = objectives.size;
    }

    if(!isDefined(level.var_412867c78192c3bd.remaining_bombs)) {
      level.var_412867c78192c3bd.remaining_bombs = level.var_412867c78192c3bd.total_bombs;
    }
  }

  if(player.pers["team"] == game["attackers"]) {
    uid = namespace_4c5fce57fb970de0::generate_uid("WAR_BOMB_DEFUSE_UID");
    ui_key = "WAR_BOMB_DEFUSE";
    player start_objective(uid, ui_key);
    function_f39f7342f15df7ea(player, uid, level.var_412867c78192c3bd.total_bombs, level.var_412867c78192c3bd.remaining_bombs);
    return;
  }

  if(player.pers["team"] == game["defenders"]) {
    uid = namespace_4c5fce57fb970de0::generate_uid("WAR_BOMB_DEFEND_UID");
    ui_key = "WAR_BOMB_DEFEND";
    player start_objective(uid, ui_key);
    function_f39f7342f15df7ea(player, uid, level.var_412867c78192c3bd.total_bombs, level.var_412867c78192c3bd.remaining_bombs);
  }
}

function function_f63d60dd5fbd6c58() {
  if(level.zone.objectivetype == 2 && isDefined(level.var_412867c78192c3bd)) {
    prev_remaining = level.var_412867c78192c3bd.remaining_bombs;

    if(prev_remaining > 0) {
      remaining = prev_remaining - 1;
      level.var_412867c78192c3bd.remaining_bombs = remaining;

      foreach(player in level.players) {
        function_f26fe2d73ef3a033(player, remaining);
      }
    }
  }
}

function function_3d6ddd22f226d43() {
  player = self;

  if(player.pers["team"] == game["attackers"]) {
    uid = namespace_4c5fce57fb970de0::generate_uid("WAR_HOSTAGE_RESCUE_UID");
    ui_key = "WAR_HOSTAGE_RESCUE";
    player start_objective(uid, ui_key);
    return;
  }

  if(player.pers["team"] == game["defenders"]) {
    uid = namespace_4c5fce57fb970de0::generate_uid("WAR_HOSTAGE_DEFEND_UID");
    ui_key = "WAR_HOSTAGE_DEFEND";
    player start_objective(uid, ui_key);
  }
}

function function_1d49f046949d8d40() {
  player = self;

  if(player.pers["team"] == game["attackers"]) {
    uid = namespace_4c5fce57fb970de0::generate_uid("WAR_DESTROY_PLANT_ATTACKERS_UID");
    ui_key = "WAR_DESTROY_PLANT_ATTACKERS";
    player start_objective(uid, ui_key);
    return;
  }

  if(player.pers["team"] == game["defenders"]) {
    uid = namespace_4c5fce57fb970de0::generate_uid("WAR_DESTROY_PLANT_DEFENDERS_UID");
    ui_key = "WAR_DESTROY_PLANT_DEFENDERS";
    player start_objective(uid, ui_key);
  }
}

function function_802fe98aacbfed1f() {
  player = self;

  while(!isDefined(level.escortvehicles[0])) {
    waitframe();
  }

  setomnvar("ui_wm_escort_objective_id", level.escortvehicles[0].marker.objidnum);

  foreach(vehicle in level.escortvehicles) {
    if(isDefined(vehicle.checkpoints)) {
      foreach(i, checkpoint in vehicle.checkpoints) {
        if(checkpoint.visible) {
          setomnvar("ui_wm_escort_checkpoint_" + i, checkpoint.progress);
        }
      }
    }
  }

  if(player.pers["team"] == game["attackers"]) {
    uid = namespace_4c5fce57fb970de0::generate_uid("WAR_TANK_ESCORT_ATTACKERS_UID");
    ui_key = "WAR_TANK_ESCORT_ATTACKERS";
    player start_objective(uid, ui_key);
    return;
  }

  if(player.pers["team"] == game["defenders"]) {
    uid = namespace_4c5fce57fb970de0::generate_uid("WAR_TANK_ESCORT_DEFENDERS_UID");
    ui_key = "WAR_TANK_ESCORT_DEFENDERS";
    player start_objective(uid, ui_key);
  }
}

function function_b66de8144a7cb04a() {
  player = self;

  if(player.pers["team"] == game["attackers"]) {
    uid = namespace_4c5fce57fb970de0::generate_uid("WAR_AI_BOSS_ATTACKERS_UID");
    ui_key = "WAR_AI_BOSS_ATTACKERS";
    player start_objective(uid, ui_key);
    return;
  }

  if(player.pers["team"] == game["defenders"]) {
    uid = namespace_4c5fce57fb970de0::generate_uid("WAR_AI_BOSS_DEFENDERS_UID");
    ui_key = "WAR_AI_BOSS_DEFENDERS";
    player start_objective(uid, ui_key);
  }
}

function function_5feed18bd5e391ad() {
  player = self;

  if(player.pers["team"] == game["attackers"]) {
    uid = namespace_4c5fce57fb970de0::generate_uid("WAR_AI_BOSS_ZONE_ATTACKERS_UID");
    ui_key = "WAR_AI_BOSS_ZONE_ATTACKERS";
    player start_objective(uid, ui_key);
    return;
  }

  if(player.pers["team"] == game["defenders"]) {
    uid = namespace_4c5fce57fb970de0::generate_uid("WAR_AI_BOSS_ZONE_DEFENDERS_UID");
    ui_key = "WAR_AI_BOSS_ZONE_DEFENDERS";
    player start_objective(uid, ui_key);
  }
}

function function_2dd5eab36627fdb5() {
  player = self;
  hack_zones = level.zone.hackzones;

  if(hack_zones.size > 1) {
    show_counter = 1;
    total_zones = hack_zones.size;
  }

  var_8ae2a4c6670d8b41 = wm_objectives::function_918d2f8f04e8780c();

  if(player.pers["team"] == game["attackers"]) {
    uid = namespace_4c5fce57fb970de0::generate_uid("WAR_HACK_ATTACK_UID");
    ui_key = "WAR_HACK_ATTACK";
    player start_objective(uid, ui_key);

    if(show_counter) {
      function_f39f7342f15df7ea(player, uid, total_zones, var_8ae2a4c6670d8b41);
    }
  } else if(player.pers["team"] == game["defenders"]) {
    uid = namespace_4c5fce57fb970de0::generate_uid("WAR_HACK_DEFEND_UID");
    ui_key = "WAR_HACK_DEFEND";
    player start_objective(uid, ui_key);

    if(show_counter) {
      function_f39f7342f15df7ea(player, uid, total_zones, var_8ae2a4c6670d8b41);
    }
  }

  if(show_counter) {
    player thread function_d87adde2c6c937b();
  }
}

function function_d87adde2c6c937b() {
  level endon(#"game_ended");
  level endon(#"hash_ceedb371bdc45f31");
  self endon(#"disconnect");
  var_8ae2a4c6670d8b41 = wm_objectives::function_918d2f8f04e8780c();

  while(var_8ae2a4c6670d8b41 > 0) {
    level waittill(#"hash_592b7dab90cb3452");
    var_8ae2a4c6670d8b41--;
    function_f26fe2d73ef3a033(self, var_8ae2a4c6670d8b41);
  }
}

function function_11555ac53ab3db3e() {
  player = self;
  total_zones = 0;
  hack_zones = level.zone.hackzones;

  if(hack_zones.size > 1) {
    total_zones = hack_zones.size;
  }

  currentphase = wm_objectives::function_166b889d13f5f736();
  var_8ae2a4c6670d8b41 = wm_objectives::function_ab807479f577b3fc();
  ui_keys = function_aa9e8ee40eefeb26();
  uids = function_b1a3facd637e8e9a();
  index = -1;

  if(player.pers["team"] == game["attackers"]) {
    index = 0;
  } else if(player.pers["team"] == game["defenders"]) {
    index = 1;
  }

  uid = uids[index];
  ui_key = ui_keys[index];
  player start_objective(uid, ui_key);

  if(currentphase == "hack") {
    function_f39f7342f15df7ea(player, uid, total_zones, var_8ae2a4c6670d8b41);
    player thread function_4d483e63a99fe029();
    player thread function_adf507211e5be1c2();
  }
}

function function_adf507211e5be1c2() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  level waittill(#"hash_220e5973f59084a3");
  function_55d25d2df71a3e98(self.pers["team"] == game["attackers"]);
  waitframe();
  thread function_11555ac53ab3db3e();
}

function function_4d483e63a99fe029() {
  level endon(#"game_ended");
  level endon(#"hash_220e5973f59084a3");
  self endon(#"disconnect");
  var_8ae2a4c6670d8b41 = wm_objectives::function_ab807479f577b3fc();

  while(var_8ae2a4c6670d8b41 > 0) {
    level waittill(#"hash_592b7dab90cb3452");
    var_8ae2a4c6670d8b41--;
    function_f26fe2d73ef3a033(self, var_8ae2a4c6670d8b41);
  }
}

function function_aa9e8ee40eefeb26() {
  currentphase = wm_objectives::function_166b889d13f5f736();

  if(currentphase == "hack") {
    return ["WAR_HACK_BOMB_ATTACK_PHASE_1", "WAR_HACK_BOMB_DEFEND_PHASE_1"];
  }

  return ["WAR_HACK_BOMB_ATTACK_PHASE_2", "WAR_HACK_BOMB_DEFEND_PHASE_2"];
}

function function_b1a3facd637e8e9a() {
  currentphase = wm_objectives::function_166b889d13f5f736();

  if(currentphase == "hack") {
    return ["WAR_HACK_BOMB_ATTACK_PHASE_1_UID", "WAR_HACK_BOMB_DEFEND_PHASE_1_UID"];
  }

  return ["WAR_HACK_BOMB_ATTACK_PHASE_2_UID", "WAR_HACK_BOMB_DEFEND_PHASE_2_UID"];
}

function function_e921ed47ad7ee0c6() {
  player = self;

  while(!isDefined(level.escortvehicles[0])) {
    waitframe();
  }

  setomnvar("ui_wm_escort_objective_id", level.escortvehicles[0].marker.objidnum);

  foreach(vehicle in level.escortvehicles) {
    if(isDefined(vehicle.checkpoints)) {
      foreach(i, checkpoint in vehicle.checkpoints) {
        if(checkpoint.visible) {
          setomnvar("ui_wm_escort_checkpoint_" + i, checkpoint.progress);
        }
      }
    }
  }

  if(player.pers["team"] == game["attackers"]) {
    uid = namespace_4c5fce57fb970de0::generate_uid("WAR_ESCORT_WHEELSON_ATTACK_UID");
    ui_key = "WAR_ESCORT_WHEELSON_ATTACK";
    player start_objective(uid, ui_key);
    return;
  }

  if(player.pers["team"] == game["defenders"]) {
    uid = namespace_4c5fce57fb970de0::generate_uid("WAR_ESCORT_WHEELSON_DEFEND_UID");
    ui_key = "WAR_ESCORT_WHEELSON_DEFEND";
    player start_objective(uid, ui_key);
  }
}

function function_deeb34391371abc5() {
  player = self;
  currentphase = wm_objectives::function_166b889d13f5f736();
  totalflags = level.zone.captureflags.size;
  var_f9c009c5eeeea4c1 = obj_captureflag::function_51f68acf123a57b7();
  ui_keys = function_5b51cca41a8d8de1();
  uids = function_cfb393d1afa1992f();
  index = -1;

  if(player.pers["team"] == game["attackers"]) {
    index = 0;
  } else if(player.pers["team"] == game["defenders"]) {
    index = 1;
  }

  uid = uids[index];
  ui_key = ui_keys[index];
  player start_objective(uid, ui_key);

  if(currentphase == "capture_flag") {
    function_f39f7342f15df7ea(player, uid, totalflags, var_f9c009c5eeeea4c1);
    player thread function_ac7f414cae536b16();
  }
}

function function_5b51cca41a8d8de1() {
  currentphase = wm_objectives::function_166b889d13f5f736();

  if(currentphase == "capture_flag") {
    return ["WAR_CAPTURE_FLAG_ATTACK_PHASE_1", "WAR_CAPTURE_FLAG_DEFEND_PHASE_1"];
  }

  return ["WAR_CAPTURE_FLAG_ATTACK_PHASE_2", "WAR_CAPTURE_FLAG_DEFEND_PHASE_2"];
}

function function_cfb393d1afa1992f() {
  currentphase = wm_objectives::function_166b889d13f5f736();

  if(currentphase == "capture_flag") {
    return ["WAR_CAPTURE_FLAG_ATTACK_PHASE_1_UID", "WAR_CAPTURE_FLAG_DEFEND_PHASE_1_UID"];
  }

  return ["WAR_CAPTURE_FLAG_ATTACK_PHASE_2_UID", "WAR_CAPTURE_FLAG_DEFEND_PHASE_2_UID"];
}

function function_ac7f414cae536b16() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  var_f9c009c5eeeea4c1 = obj_captureflag::function_51f68acf123a57b7();

  while(var_f9c009c5eeeea4c1 > 0) {
    level waittill(#"hash_61d96c1e0bb7979d");
    var_f9c009c5eeeea4c1--;
    function_f26fe2d73ef3a033(self, var_f9c009c5eeeea4c1);
  }

  function_55d25d2df71a3e98(self.pers["team"] == game["attackers"]);
  waitframe();
  thread function_deeb34391371abc5();
}

function function_a33e0c9943dcc832(attackerswon) {
  omnvar = "ui_wm_objective_state_" + level.zone.index;

  if(attackerswon) {
    setomnvar(omnvar, 2);
  } else {
    setomnvar(omnvar, 3);
  }

  foreach(player in level.players) {
    if(player.pers["team"] == game["attackers"]) {
      player function_55d25d2df71a3e98(attackerswon);
      continue;
    }

    if(player.pers["team"] == game["defenders"]) {
      player function_55d25d2df71a3e98(!attackerswon);
    }
  }
}

function function_406604e6e2e890d(objectivetype) {
  player = self;
  setomnvar("ui_wm_objective_state_" + level.zone.index, 1);

  if(isDefined(level.zone.objectivetype)) {
    switch (level.zone.objectivetype) {
      case 1:
        player thread function_a76fff18cfaadc94(level.zone.capture_zones);
        break;
      case 2:
        player thread function_3f36d437cf26e2f6(level.zone.objectives);
        break;
      case 3:
        player thread function_3d6ddd22f226d43();
        break;
      case 5:
        player thread function_1d49f046949d8d40();
        break;
      case 6:
        player thread function_802fe98aacbfed1f();
        break;
      case 11:
        player thread function_e921ed47ad7ee0c6();
        break;
      case 7:
        player thread function_b66de8144a7cb04a();
        break;
      case 8:
        player thread function_5feed18bd5e391ad();
        break;
      case 9:
        player thread function_2dd5eab36627fdb5();
        break;
      case 10:
        player thread function_11555ac53ab3db3e();
        break;
      case 12:
        player thread function_deeb34391371abc5();
        break;
      default:
        break;
    }
  }
}

function function_f39f7342f15df7ea(player, uid, total, remaining) {
  namespace_4c5fce57fb970de0::function_461cbbc7cf88bc2(player);
  namespace_4c5fce57fb970de0::function_d729f2eef2556a1e(player, uid, total);
  namespace_4c5fce57fb970de0::function_f4bb156700c51027(player, uid, remaining);
}

function function_f26fe2d73ef3a033(player, remaining) {
  if(isDefined(player.objective_tracker) && isDefined(player.objective_tracker.active_uid)) {
    uid = player.objective_tracker.active_uid;
    namespace_4c5fce57fb970de0::function_f4bb156700c51027(player, uid, remaining);
  }
}

function function_8dfc9c04f8d1b0d6(player, progress, state) {
  if(isDefined(player.objective_tracker) && isDefined(player.objective_tracker.active_uid)) {
    uid = player.objective_tracker.active_uid;
    namespace_4c5fce57fb970de0::function_d320235367453cbc(player, uid, progress);
    namespace_4c5fce57fb970de0::function_942b7b9f28e3acfa(player, uid, state);
  }
}

function function_3d26f5d881c168f1() {
  timeremaining = int(gamelogic_mp::gettimeremaining());

  foreach(player in level.players) {
    function_d6bff8493f901bb8(player, timeremaining);
  }
}

function function_d6bff8493f901bb8(player, timeremaining) {
  if(isDefined(player.objective_tracker) && isDefined(player.objective_tracker.active_uid)) {
    uid = player.objective_tracker.active_uid;
    namespace_4c5fce57fb970de0::function_95b90bc0cba3581a(player, uid, timeremaining);
  }
}

function function_e50496e135055296(oobtimelimit, isfallback) {
  player = self;
  oobtype = 1;

  if(isDefined(isfallback)) {
    oobtype = 4;
  }

  player setclientomnvar("ui_out_of_bounds_type", oobtype);
  player setclientomnvar("ui_out_of_bounds_countdown", gettime() + oobtimelimit * 1000);
}

function function_c6d3f91936fa8d71(player) {
  var_66ff60a50c114c9b = "scripted_widget_objective_tracker_jup_wm";

  if(isDefined(level.var_66ff60a50c114c9b)) {
    var_66ff60a50c114c9b = level.var_66ff60a50c114c9b;
  }

  namespace_4c5fce57fb970de0::player_init(player, "ObjectiveTracker_WarMode", var_66ff60a50c114c9b, 26, 265);
  player function_406604e6e2e890d();
  player thread function_c2b1a2cfc1f931fc();
}

function start_objective(uid, ui_key) {
  completed = 0;
  var_864f0a774f5e3e30 = isDefined(self.objective_tracker) && isDefined(self.objective_tracker.objectives[uid]);

  if(isDefined(self.objective_tracker)) {
    flags::gameflagset("ui_objectives_setup");

    if(!var_864f0a774f5e3e30) {
      namespace_4c5fce57fb970de0::add_objective(uid, undefined, undefined, ui_key, completed);
    }

    return;
  }

  level.pending_uid = uid;
  level.var_d853b9604acee2c0 = ui_key;
  flags::gameflagclear("ui_objectives_setup");
}

function complete_objective(uid, is_successful) {
  var_864f0a774f5e3e30 = isDefined(self.objective_tracker) && isDefined(self.objective_tracker.objectives[uid]);

  if(var_864f0a774f5e3e30 && !self.objective_tracker.objectives[uid].is_completed) {
    namespace_4c5fce57fb970de0::on_objective_complete(uid, is_successful);
  }
}

function function_55d25d2df71a3e98(is_successful) {
  if(isDefined(self.objective_tracker) && isDefined(self.objective_tracker.active_uid)) {
    uid = self.objective_tracker.active_uid;

    if(!self.objective_tracker.objectives[uid].is_completed) {
      namespace_4c5fce57fb970de0::on_objective_complete(uid, is_successful);
    }
  }
}

function clear_objective(uid) {
  var_1050e0459943c8f0 = isDefined(self.objective_tracker) && isDefined(self.objective_tracker.objectives[uid]);

  if(var_1050e0459943c8f0) {
    namespace_4c5fce57fb970de0::remove_objective(uid);
  }
}

function function_b13da111c6bcdb40() {
  current_obj = undefined;
  next_uid = self.objective_tracker.next_uid;

  if(isDefined(next_uid) && isDefined(self.objective_tracker.objectives[next_uid])) {
    current_obj = self.objective_tracker.objectives[next_uid];
  }

  return current_obj;
}

function function_5117d066222d4bc2() {
  if(!flags::gameflag("ui_objectives_setup")) {
    if(isDefined(level.pending_uid) && isDefined(level.var_d853b9604acee2c0)) {
      foreach(player in level.players) {
        player start_objective(level.pending_uid, level.var_d853b9604acee2c0);
      }
    }
  }

  if(!(isDefined(self) && isDefined(self.objective_tracker) && isDefined(self.objective_tracker.objectives))) {
    return;
  }

  self.objective_tracker.var_6d4c835bb3019325 = level.framedurationseconds;
  current_obj = function_b13da111c6bcdb40();

  if(isDefined(current_obj)) {
    if(!isDefined(self.objective_tracker.active_uid)) {
      namespace_4c5fce57fb970de0::function_cfd35a1d757761ed(current_obj.uid, current_obj.ui_key, current_obj.is_completed, current_obj.is_successful);
    } else if(self.objective_tracker.active_uid != current_obj.uid) {
      namespace_4c5fce57fb970de0::function_5ed9e57658a48212();
    } else if(self.objective_tracker.active_completed != current_obj.is_completed) {
      if(current_obj.is_completed) {
        namespace_4c5fce57fb970de0::function_a119c385540b5a9b(current_obj.is_successful);
      }
    }

    return;
  }

  if(isDefined(self.objective_tracker.active_uid)) {
    namespace_4c5fce57fb970de0::function_5ed9e57658a48212();
  }
}

function function_b1e9b7a86d2af3d5(zone) {
  ui_objective = function_a583d4dee7e506db(zone.objectivetype);

  if(isDefined(ui_objective)) {
    setomnvar("ui_wm_objective", ui_objective);
  }
}

function function_a583d4dee7e506db(objectivetype) {
  switch (objectivetype) {
    case 1:
      if(game_utility::getmapname() == "mp_jup_dam") {
        return 9;
      } else {
        return 1;
      }
    case 2:
      if(game_utility::getmapname() == "mp_jup_dam") {
        return 10;
      } else {
        return 2;
      }
    case 3:
      return 3;
    case 4:
      return 4;
    case 5:
      return 5;
    case 6:
    case 11:
      return 6;
    case 7:
      return 7;
    case 8:
      return 8;
    case 9:
      return 11;
    case 10:
      return 12;
    case 12:
      return 14;
    default:
      break;
  }
}

function function_834d4719ea84ff57(attackingteam) {
  setomnvar("ui_wm_axis_attacking", attackingteam == "axis");
}

function function_2584814c5c873ad5() {
  setomnvar("ui_wm_show_objectives", 0);
  flags::gameflagwait("prematch_done");
  wait 5;
  function_516c801c51d3f45e(self.zone.objectivetype);
  wait 1;
  setomnvar("ui_wm_show_objectives", 1);
}

function function_516c801c51d3f45e(objectivetype) {
  switch (objectivetype) {
    case 1:
      hud_message::notifyteam("jup_wm_zone_attack", "jup_wm_zone_defend", game["attackers"]);
      break;
    case 2:
      hud_message::notifyteam("jup_wm_bomb_attack", "jup_wm_bomb_defend", game["attackers"]);
      break;
    case 3:
      hud_message::notifyteam("jup_wm_hostage_attack", "jup_wm_hostage_defend", game["attackers"]);
      break;
    case 4:
      hud_message::notifyteam("jup_wm_destroy_attack", "jup_wm_destroy_defend", game["attackers"]);
      break;
    case 5:
      hud_message::notifyteam("jup_wm_plant_attack", "jup_wm_plant_defend", game["attackers"]);
      break;
    case 6:
    case 11:
      hud_message::notifyteam("jup_wm_escort_attack", "jup_wm_escort_defend", game["attackers"]);
      break;
    case 7:
      hud_message::notifyteam("jup_wm_boss_attack", "jup_wm_boss_defend", game["attackers"]);
      break;
    case 8:
      hud_message::notifyteam("jup_wm_boss_zone_attack", "jup_wm_boss_zone_defend", game["attackers"]);
      break;
    default:
      break;
  }
}

function function_8f6d4808684aff73(var_f9323042e910a86d, var_7d9cb3a967d065a) {
  if(isDefined(level.zone.objective.params["transitionSplash"])) {
    attackersplash = level.zone.objective.params["transitionSplash"][0];
    defendersplash = level.zone.objective.params["transitionSplash"][1];
    hud_message::notifyteam(attackersplash, defendersplash, game["attackers"]);
    return;
  }

  function_61248a50df2a8ba7(var_f9323042e910a86d);
  waitframe();
  function_9f204a45668152e6(var_7d9cb3a967d065a);
}

function function_61248a50df2a8ba7(objectivetype) {
  switch (objectivetype) {
    case 1:
      hud_message::notifyteam("jup_wm_secured_zone", "jup_wm_secured_zone_enemy", game["attackers"]);
      break;
    case 2:
      hud_message::notifyteam("jup_wm_secured_bomb", "jup_wm_secured_bomb_enemy", game["attackers"]);
      break;
    case 3:
      hud_message::notifyteam("jup_wm_secured_hostage", "jup_wm_secured_hostage_enemy", game["attackers"]);
      break;
    case 4:
      hud_message::notifyteam("jup_wm_secured_destroy", "jup_wm_secured_destroy_enemy", game["attackers"]);
      break;
    case 5:
      hud_message::notifyteam("jup_wm_secured_plant", "jup_wm_secured_plant_enemy", game["attackers"]);
      break;
    case 6:
    case 11:
      hud_message::notifyteam("jup_wm_secured_escort", "jup_wm_secured_escort_enemy", game["attackers"]);
      break;
    case 7:
      hud_message::notifyteam("jup_wm_secured_boss", "jup_wm_secured_boss_enemy", game["attackers"]);
      break;
    case 8:
      hud_message::notifyteam("jup_wm_secured_boss_zone", "jup_wm_secured_boss_zone_enemy", game["attackers"]);
      break;
    default:
      break;
  }
}

function function_9f204a45668152e6(objectivetype) {
  switch (objectivetype) {
    case 1:
      hud_message::notifyteam("jup_wm_next_zone", "jup_wm_next_zone_enemy", game["attackers"]);
      break;
    case 2:
      hud_message::notifyteam("jup_wm_next_bomb", "jup_wm_next_bomb_enemy", game["attackers"]);
      break;
    case 3:
      hud_message::notifyteam("jup_wm_next_hostage", "jup_wm_next_hostage_enemy", game["attackers"]);
      break;
    case 4:
      hud_message::notifyteam("jup_wm_next_destroy", "jup_wm_next_destroy_enemy", game["attackers"]);
      break;
    case 5:
      hud_message::notifyteam("jup_wm_next_plant", "jup_wm_next_plant_enemy", game["attackers"]);
      break;
    case 6:
    case 11:
      hud_message::notifyteam("jup_wm_next_escort", "jup_wm_next_escort_enemy", game["attackers"]);
      break;
    case 7:
      hud_message::notifyteam("jup_wm_next_boss", "jup_wm_next_boss_enemy", game["attackers"]);
      break;
    case 8:
      hud_message::notifyteam("jup_wm_next_boss_zone", "jup_wm_next_boss_zone_enemy", game["attackers"]);
      break;
    default:
      break;
  }
}

function function_c2b1a2cfc1f931fc() {
  self endon(#"game_ended");
  self endon(#"disconnect");
  flags::gameflagwait("prematch_done");

  while(true) {
    self waittill(#"joined_team");
    lastteam = self.pers["last_team"];

    if(isDefined(lastteam) && self.team != lastteam) {
      current_obj = function_b13da111c6bcdb40();

      if(!isDefined(current_obj)) {
        continue;
      }

      if(isDefined(self.objective_tracker.active_uid)) {
        self.objective_tracker.next_uid = undefined;
        wait 1;
      }

      objectivetype = level.zone.objectivetype;
      self.objective_tracker.objectives[current_obj.uid] = undefined;
      current_obj.uid = function_55e14d4c615d88b(objectivetype, self.team);
      current_obj.ui_key = function_9e0b6a1e335354f4(objectivetype, self.team);
      current_obj.var_2ae383c790b33575 = 1;
      current_obj.var_d70b30513f6a5ffe = 1;
      self.objective_tracker.objectives[current_obj.uid] = current_obj;
      self.objective_tracker.next_uid = current_obj.uid;
      self.objective_tracker.active_uid = undefined;
    }
  }
}

function function_9e0b6a1e335354f4(objectivetype, team) {
  side = team == game["attackers"] ? 0 : 1;
  var_1905594960f8755 = function_aa9e8ee40eefeb26();
  var_23edff46819abd50 = function_5b51cca41a8d8de1();
  mp = [[], ["WAR_CAPTURE", "WAR_DEFEND"], ["WAR_BOMB_DEFUSE", "WAR_BOMB_DEFEND"], ["WAR_HOSTAGE_RESCUE", "WAR_HOSTAGE_DEFEND"], ["", ""], ["WAR_DESTROY_PLANT_ATTACKERS", "WAR_DESTROY_PLANT_DEFENDERS"], ["WAR_TANK_ESCORT_ATTACKERS", "WAR_TANK_ESCORT_DEFENDERS"], ["WAR_AI_BOSS_ATTACKERS", "WAR_AI_BOSS_DEFENDERS"], ["WAR_AI_BOSS_ZONE_ATTACKERS", "WAR_AI_BOSS_ZONE_DEFENDERS"], ["WAR_HACK_ATTACK", "WAR_HACK_DEFEND"], var_1905594960f8755, ["WAR_ESCORT_WHEELSON_ATTACK", "WAR_ESCORT_WHEELSON_DEFEND"], var_23edff46819abd50];
  return mp[objectivetype][side];
}

function function_55e14d4c615d88b(objectivetype, team) {
  prefix = function_9e0b6a1e335354f4(objectivetype, team) + "_UID";
  return namespace_4c5fce57fb970de0::generate_uid(prefix);
}