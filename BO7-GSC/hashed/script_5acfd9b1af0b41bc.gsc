/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5acfd9b1af0b41bc.gsc
**********************************************/

#using script_11083f13727030d8;
#using script_2bf5529af94c9a0;
#using script_33e3590e7eb028f3;
#using script_353e34c229ca1589;
#using script_4f9ce8d249a99f4a;
#using script_5888cb2732809dcc;
#using script_5b21ba28a2525703;
#using scripts\common\callback_sequence;
#using scripts\common\callbacks;
#using scripts\common\telemetry_utils;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\bots\bots_util;
#using scripts\mp\challenges;
#using scripts\mp\codcasterclientmatchdata;
#using scripts\mp\gamelogic;
#using scripts\mp\matchdata;
#using scripts\mp\persistence;
#using scripts\mp\supers;

#namespace bombzone;

function function_bf0c844ac1d6c429(game_object) {
  game_object.var_880969b651c101f5 = 1;
  game_object callback::add(#"hash_dff7cb7b68f75deb", &function_18154bde508ebf1);
  game_object callback::function_dc654a4d4126a928(#"hash_249e26f937238db4", #"hash_6947ec89a1af6d69", &function_a18e13deea15aed5);
  game_object callback::function_dc654a4d4126a928(#"hash_a21546ba725310a2", #"hash_6947ec89a1af6d69", &function_6b77081f85d6fc4f);
}

function function_87ff330373b6e363(var_1b55994025b9dc25, var_85c26a6c91c38374, var_a60497ec9ada1d01, var_ac49b173de455996, var_f6aee49091b06575, var_8500c612eb90b969) {
  if(isDefined(var_ac49b173de455996)) {
    var_1b55994025b9dc25.var_149b7232d593011e = makeweapon(var_ac49b173de455996);
  }

  if(isDefined(var_f6aee49091b06575)) {
    var_85c26a6c91c38374.var_149b7232d593011e = makeweapon(var_f6aee49091b06575);
  }

  var_e22533de8de4b991 = {
    #var_8500c612eb90b969: var_8500c612eb90b969, #var_a60497ec9ada1d01: var_a60497ec9ada1d01, #var_85c26a6c91c38374: var_85c26a6c91c38374
  };
  var_6312eb03276fb85c = {
    #var_a60497ec9ada1d01: var_a60497ec9ada1d01, #var_1b55994025b9dc25: var_1b55994025b9dc25
  };
  var_1b55994025b9dc25 callback::add(#"hash_dff7cb7b68f75deb", &function_b5c4b1793b7cc323, {
    #var_a60497ec9ada1d01: var_a60497ec9ada1d01
  });
  var_1b55994025b9dc25 callback::function_dc654a4d4126a928(#"hash_3c955b1e6fcd76eb", #"hash_6947ec89a1af6d69", &function_7c20aab2ec5f2811, var_e22533de8de4b991);
  var_1b55994025b9dc25 callback::function_dc654a4d4126a928(#"hash_45277be78cb54c51", #"hash_6947ec89a1af6d69", &function_1e8a7690b1868637, var_e22533de8de4b991);
  var_1b55994025b9dc25 callback::function_dc654a4d4126a928(#"hash_a1e02ee2cc2ad28e", #"hash_6947ec89a1af6d69", &function_fa139c314133965a, var_e22533de8de4b991);
  var_85c26a6c91c38374 callback::add(#"hash_dff7cb7b68f75deb", &function_b5c4b1793b7cc323);
  var_85c26a6c91c38374 callback::function_dc654a4d4126a928(#"hash_3c955b1e6fcd76eb", #"hash_6947ec89a1af6d69", &function_c4df9a9fe4a9e334, var_6312eb03276fb85c);
  var_85c26a6c91c38374 callback::function_dc654a4d4126a928(#"hash_45277be78cb54c51", #"hash_6947ec89a1af6d69", &function_f4676fcda3269a4a, var_6312eb03276fb85c);
  var_85c26a6c91c38374 callback::function_dc654a4d4126a928(#"hash_a1e02ee2cc2ad28e", #"hash_6947ec89a1af6d69", &function_6d8dc2eb44bb6b8d, var_6312eb03276fb85c);
  var_1b55994025b9dc25 thread setupkillcament(var_1b55994025b9dc25);

  gameobjects_common::function_579ac2f7e66ed64f(var_85c26a6c91c38374, 1);
}

function function_337ba182ea22fc9(game_object) {
  return game_object.var_ccd5594a8890e558 ?? level.bombtimer;
}

function function_2a17a4015486bc58(var_1b55994025b9dc25, player, var_2b03add3a518dea6, dropposition) {
  if(var_1b55994025b9dc25.bombplanted) {
    assertmsg("<dev string:x24>");
    return;
  }

  params = {};
  params.var_dbd0d4c325a7ae15 = player;
  params.var_2b03add3a518dea6 = var_2b03add3a518dea6 ?? [];
  params.var_3d80472b51e06746 = 1;
  params.var_19be828e987a8f5c = dropposition;
  gameobjects_common::function_a8aa190f6ace3789(var_1b55994025b9dc25, #"hash_a1e02ee2cc2ad28e", params, 1);
}

function function_9682697be4450c19(var_85c26a6c91c38374, player, var_2b03add3a518dea6) {
  if(!var_85c26a6c91c38374.bombplanted) {
    assertmsg("<dev string:x40>");
    return;
  }

  params = {};
  params.var_dbd0d4c325a7ae15 = player;
  params.var_2b03add3a518dea6 = var_2b03add3a518dea6 ?? [];
  gameobjects_common::function_a8aa190f6ace3789(var_85c26a6c91c38374, #"hash_a1e02ee2cc2ad28e", params, 1);
}

function private function_f38d458fde45a232(player, enable) {
  if(enable) {
    player val::set("bombzone", "gesture", 1);
    player val::set("bombzone", "allow_jump", 1);
    player val::set("bombzone", "allow_movement", 1);
    current_weapon = player getcurrentweapon();

    if(isDefined(current_weapon) && current_weapon.basename == level.gametypebundle.bombplantweapon) {
      player thread utility::call_on_notify("bomb_allow_offhands", &val::reset_all, "bombzone");
      return;
    }

    player val::reset_all("bombzone");
    return;
  }

  player val::set("bombzone", "ads", 0);
  player val::set("bombzone", "equipment_primary", 0);
  player val::set("bombzone", "equipment_secondary", 0);
  player val::set("bombzone", "gesture", 0);
  player val::set("bombzone", "allow_jump", 0);
  player val::set("bombzone", "mantle", 0);
  player val::set("bombzone", "melee", 0);
  player val::set("bombzone", "allow_movement", 0);
  player val::set("bombzone", "offhand_weapons", 0);
  player val::set("bombzone", "slide", 0);
  player val::set("bombzone", "sprint", 0);
  player val::set("bombzone", "supers", 0);
  player val::set("bombzone", "fire", 0);
}

function private function_a18e13deea15aed5(params) {
  game_object = params.game_object;
  player = params.player;
  level notify(#"hash_d63e9c5599828c4a", player);
  game_object notify(#"hash_d63e9c5599828c4a", player);
  player.isbombcarrier = 1;

  if(level.codcasterenabled) {
    player setgametypevip(1);
  }

  telemetry_data = {};
  telemetry_data.player = player;
  telemetry_data.eventname = "pickup";
  telemetry_data.position = player.origin;
  telemetry_utils::function_af2d366f9522f76f("callback_on_game_event", telemetry_data);
  player dlog_recordplayerevent("dlog_event_mp_objective_link_player", ["key", "bomb", "is_linked", 1, "match_time_ms", matchdata::function_47550968a937b67e(gettime())]);
  setomnvar("ui_bomb_carrier", player getentitynumber());
}

function private function_6b77081f85d6fc4f(params) {
  game_object = params.game_object;
  player = params.player;
  level notify(#"hash_81f865317c9caed4", player);
  game_object notify(#"hash_81f865317c9caed4", player);
  player.isbombcarrier = undefined;

  if(level.codcasterenabled) {
    player setgametypevip(0);
  }

  if(level.bombplanted) {
    gameobjects_common::deactivate(game_object);
  } else {
    match_time_ms = matchdata::function_47550968a937b67e(gettime());
    player dlog_recordplayerevent("dlog_event_mp_objective_link_player", ["key", "bomb", "is_linked", 0, "match_time_ms", match_time_ms]);
    dlog_recordevent("dlog_event_mp_objective_move", ["pos_x", player.origin[0], "pos_y", player.origin[1], "key", "bomb", "match_time_ms", match_time_ms]);
  }

  setomnvar("ui_bomb_carrier", -1);
}

function private function_18154bde508ebf1(params) {
  return !level.bombplanted;
}

function private function_b5c4b1793b7cc323(params, additional_params) {
  var_fd4b23e4874b3f7 = params.game_object;
  player = params.player;
  var_a60497ec9ada1d01 = additional_params.var_a60497ec9ada1d01;

  if(player isdiving()) {
    return false;
  }

  if(player::isinlaststand(player)) {
    return false;
  }

  if(isDefined(var_fd4b23e4874b3f7.var_a9502b5b26f8b027)) {
    if(player inventory_utility::isswitchingtoweaponwithmonitoring(var_fd4b23e4874b3f7.var_a9502b5b26f8b027)) {
      return false;
    }
  }

  if(player utility::isusingremote()) {
    return false;
  }

  if(isDefined(var_a60497ec9ada1d01) && !gameobjects_carryobject::function_db5c2dd66c8671a9(var_a60497ec9ada1d01, player)) {
    return false;
  }

  if(gameobjects_common::function_4ef76e3b34a88a08(var_fd4b23e4874b3f7) == #"hash_eb89b7d1b92d26dd") {
    up_vector = anglestoup(gameobjects_common::function_63e25df7cfbb206f(var_fd4b23e4874b3f7));
    var_c51215b779b5fe59 = player.origin - gameobjects_common::get_origin(var_fd4b23e4874b3f7);
    dot_product = vectordot(vectorNormalize(up_vector), vectorNormalize(var_c51215b779b5fe59));
    return (dot_product <= 0.5);
  }

  return true;
}

function private function_8240bb5a55fc47eb(game_object, player) {
  player notify(#"hash_b104d266cdc3b33b");

  if(isDefined(game_object.var_149b7232d593011e)) {
    function_f38d458fde45a232(player, 0);
  }

  if(player issprintsliding()) {
    player setstance("crouch");
  }

  if(isDefined(game_object.var_149b7232d593011e)) {
    if(utility::issharedfuncdefined(#"hash_e8cc48aecfa87408", #"hash_3ab480e745ec15f3")) {
      player utility::callsharedfunc(#"hash_e8cc48aecfa87408", #"hash_3ab480e745ec15f3");
    }

    game_object.var_a9502b5b26f8b027 = player getcurrentweapon();
    player giveweapon(game_object.var_149b7232d593011e);
    player setweaponammostock(game_object.var_149b7232d593011e, 1);
    player setweaponammoclip(game_object.var_149b7232d593011e, 1);
    thread function_3534179e566f70d0(player, game_object.var_149b7232d593011e, 0);
    callback::callback(#"hash_89e109eb26a160ed", {
      #player: player
    });
  }
}

function private function_7c20aab2ec5f2811(params, additional_params) {
  var_1b55994025b9dc25 = params.game_object;
  player = params.player;
  function_8240bb5a55fc47eb(var_1b55994025b9dc25, player);
  thread function_b87bf4629312aedd(player, 1);
  player namespace_c54aa8935cdfac9f::notify_enemy_bots_bomb_used("plant");
}

function private function_c4df9a9fe4a9e334(params, additional_params) {
  var_85c26a6c91c38374 = params.game_object;
  player = params.player;
  function_8240bb5a55fc47eb(var_85c26a6c91c38374, player);
  thread function_b87bf4629312aedd(player, 0);
  player namespace_c54aa8935cdfac9f::notify_enemy_bots_bomb_used("defuse");

  if(level.codcasterenabled) {
    player setgametypevip(1);
  }
}

function private function_513bf848e8ce6ed1(game_object, player) {
  player notify(#"hash_9097cefdddbb76c8");

  if(isDefined(game_object.var_149b7232d593011e)) {
    function_f38d458fde45a232(player, 1);
  }

  if(isDefined(game_object.var_a9502b5b26f8b027)) {
    player supers_mp::unstowsuperweapon();

    if(player inventory_utility::isswitchingtoweaponwithmonitoring(game_object.var_149b7232d593011e)) {
      player inventory_utility::abortmonitoredweaponswitch(game_object.var_149b7232d593011e);
      player inventory_utility::_switchtoweaponimmediate(game_object.var_a9502b5b26f8b027);
    } else {
      thread function_1db698f2d87aac(player, game_object);
    }

    callback::callback(#"hash_2a6553431436974f", {
      #player: player
    });
  }
}

function private function_1e8a7690b1868637(params, additional_params) {
  var_1b55994025b9dc25 = params.game_object;
  player = params.player;
  function_513bf848e8ce6ed1(var_1b55994025b9dc25, player);
}

function private function_f4676fcda3269a4a(params, additional_params) {
  var_85c26a6c91c38374 = params.game_object;
  player = params.player;
  function_513bf848e8ce6ed1(var_85c26a6c91c38374, player);

  if(level.codcasterenabled) {
    player setgametypevip(0);
  }
}

function private function_fa139c314133965a(params, additional_params) {
  var_1b55994025b9dc25 = params.game_object;
  var_dbd0d4c325a7ae15 = params.var_dbd0d4c325a7ae15;
  instance_id = params.instance_id;
  var_85c26a6c91c38374 = additional_params.var_85c26a6c91c38374;
  var_a60497ec9ada1d01 = additional_params.var_a60497ec9ada1d01;
  var_8500c612eb90b969 = additional_params.var_8500c612eb90b969;
  var_3d80472b51e06746 = params.var_3d80472b51e06746;
  level notify(#"bomb_planted", var_1b55994025b9dc25, var_85c26a6c91c38374);
  var_dbd0d4c325a7ae15 notify(#"bomb_planted", var_1b55994025b9dc25, var_85c26a6c91c38374);
  var_1b55994025b9dc25 notify(#"bomb_planted");
  var_85c26a6c91c38374 notify(#"bomb_planted");
  level.bombplanted = 1;
  level.bombdefused = undefined;
  level.bombowner = var_dbd0d4c325a7ae15;

  if(!isDefined(level.bombsplanted)) {
    level.bombsplanted = 0;
  }

  level.bombsplanted++;
  var_5948d1b3a0d687f2 = var_dbd0d4c325a7ae15.team == "all" || var_dbd0d4c325a7ae15.team == "tie" ? #"hash_a1360b18943e920" : game_utility_mp::function_32934fa4d14cb6bc(var_dbd0d4c325a7ae15.team) ? #"hash_7118f9343873352b" : game_utility_mp::function_a872fb59987d1e0(var_dbd0d4c325a7ae15.team) ? #"hash_ce911e3bbe99421f" : var_dbd0d4c325a7ae15.team == "none" || var_dbd0d4c325a7ae15.team == "neutral" ? #"hash_bb332da19f9944df" : undefined;

  if(!isDefined(level.var_a4c1420a2120df87)) {
    level.var_a4c1420a2120df87 = [];
  }

  level.var_a4c1420a2120df87[var_5948d1b3a0d687f2] = 1;
  var_1b55994025b9dc25.bombplanted = 1;
  var_85c26a6c91c38374.bombplanted = 1;
  var_dbd0d4c325a7ae15.bombplantedtime = gettime();
  thread function_10d98da5a9885fd5(var_1b55994025b9dc25, var_85c26a6c91c38374, var_a60497ec9ada1d01, var_dbd0d4c325a7ae15, instance_id);

  if(isDefined(var_a60497ec9ada1d01)) {
    if(params.var_19be828e987a8f5c) {
      var_19be828e987a8f5c = params.var_19be828e987a8f5c;
    } else {
      var_19be828e987a8f5c = utility::drop_to_ground(var_dbd0d4c325a7ae15.origin, 64, -1024);
    }

    gameobjects_carryobject::function_f20efc740638f6f1(var_a60497ec9ada1d01, var_19be828e987a8f5c);

    gameobjects_common::function_579ac2f7e66ed64f(var_a60497ec9ada1d01, 1);
  }

  if(!var_8500c612eb90b969) {
    thread function_fcbc7809e62f7079(var_85c26a6c91c38374, var_a60497ec9ada1d01, var_dbd0d4c325a7ae15);
  }

  var_1b55994025b9dc25.var_a474a106d760eaa5 = spawn("script_origin", gameobjects_common::get_origin(var_85c26a6c91c38374));
  var_85c26a6c91c38374.var_a474a106d760eaa5 = var_1b55994025b9dc25.var_a474a106d760eaa5;
  var_1b55994025b9dc25.var_a474a106d760eaa5 thread gamelogic_mp::playtickingsound(var_1b55994025b9dc25.var_ccd5594a8890e558 ?? level.bombtimer);
  gameobjects_common::deactivate(var_1b55994025b9dc25);
  gameobjects_common::activate(var_85c26a6c91c38374);

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(var_dbd0d4c325a7ae15))) {
    if(isDefined(var_dbd0d4c325a7ae15.leaderboarddata["plants"])) {
      var_dbd0d4c325a7ae15.leaderboarddata["plants"] = var_dbd0d4c325a7ae15.leaderboarddata["plants"] + 1;
    }

    if(isDefined(level.leaderboardfunc["plants"])) {
      [[level.leaderboardfunc["plants"]]](var_dbd0d4c325a7ae15, 1);
    }

    assert(isint(1) || isfloat(1), "<dev string:x58>");

    if(isDefined(var_dbd0d4c325a7ae15.pers["plants"])) {
      var_dbd0d4c325a7ae15.pers["plants"] = var_dbd0d4c325a7ae15.pers["plants"] + 1;
    }
  }

  var_dbd0d4c325a7ae15 persistence::statsetchild("round", "plants", var_dbd0d4c325a7ae15.pers["plants"]);
  var_dbd0d4c325a7ae15 stats::setextrascore0(var_dbd0d4c325a7ae15.pers["plants"], "plants");
  var_dbd0d4c325a7ae15 codcasterclientmatchdata::function_8ecc753b54a5740f(3, 1);
  var_dbd0d4c325a7ae15 challenges::function_981ae5464b9301da(istrue(var_dbd0d4c325a7ae15.disguised));
  challenges::function_a3678ff124a05f01(var_dbd0d4c325a7ae15);
  telemetry_data = {};
  telemetry_data.player = var_dbd0d4c325a7ae15;
  telemetry_data.eventname = "plant";
  telemetry_data.position = var_dbd0d4c325a7ae15.origin;
  telemetry_utils::function_af2d366f9522f76f("callback_on_game_event", telemetry_data);
  dlog_recordevent("dlog_event_mp_objective_status", ["key", "bomb", "match_time_ms", matchdata::function_47550968a937b67e(gettime()), "is_active", 0]);
  var_b19ce51dfc12b7f8 = {};
  var_b19ce51dfc12b7f8.var_1b55994025b9dc25 = var_1b55994025b9dc25;
  var_b19ce51dfc12b7f8.var_85c26a6c91c38374 = var_85c26a6c91c38374;
  var_b19ce51dfc12b7f8.var_a60497ec9ada1d01 = var_a60497ec9ada1d01;
  var_b19ce51dfc12b7f8.player = var_dbd0d4c325a7ae15;
  var_b19ce51dfc12b7f8.instance_id = instance_id;
  var_b19ce51dfc12b7f8.var_3d80472b51e06746 = var_3d80472b51e06746;
  callback::callback(#"hash_4b88ae7136a85bfd", var_b19ce51dfc12b7f8);

  gameobjects_common::function_579ac2f7e66ed64f(var_1b55994025b9dc25, 1);
  gameobjects_common::function_579ac2f7e66ed64f(var_85c26a6c91c38374, 0);
}

function private function_6d8dc2eb44bb6b8d(params, additional_params) {
  var_85c26a6c91c38374 = params.game_object;
  var_dbd0d4c325a7ae15 = params.var_dbd0d4c325a7ae15;
  var_1b55994025b9dc25 = additional_params.var_1b55994025b9dc25;
  var_a60497ec9ada1d01 = additional_params.var_a60497ec9ada1d01;
  level notify(#"bomb_defused", var_1b55994025b9dc25, var_85c26a6c91c38374);
  var_dbd0d4c325a7ae15 notify(#"bomb_defused", var_1b55994025b9dc25, var_85c26a6c91c38374);
  var_1b55994025b9dc25 notify(#"bomb_defused");
  var_85c26a6c91c38374 notify(#"bomb_defused");
  level.bombdefused = 1;
  level.bombplanted = undefined;
  level.bombsplanted--;
  var_1726e100ca5cbe89 = var_dbd0d4c325a7ae15.team == "all" || var_dbd0d4c325a7ae15.team == "tie" ? #"hash_a1360b18943e920" : game_utility_mp::function_32934fa4d14cb6bc(var_dbd0d4c325a7ae15.team) ? #"hash_7118f9343873352b" : game_utility_mp::function_a872fb59987d1e0(var_dbd0d4c325a7ae15.team) ? #"hash_ce911e3bbe99421f" : var_dbd0d4c325a7ae15.team == "none" || var_dbd0d4c325a7ae15.team == "neutral" ? #"hash_bb332da19f9944df" : undefined;
  var_5948d1b3a0d687f2 = var_1726e100ca5cbe89 == #"hash_7118f9343873352b" ? #"hash_ce911e3bbe99421f" : var_1726e100ca5cbe89 == #"hash_ce911e3bbe99421f" ? #"hash_7118f9343873352b" : undefined;
  level.var_a4c1420a2120df87[var_5948d1b3a0d687f2] = undefined;

  if(level.var_a4c1420a2120df87.size == 0) {
    level.var_a4c1420a2120df87 = undefined;
  }

  var_85c26a6c91c38374.var_a474a106d760eaa5 gamelogic_mp::stoptickingsound();
  var_85c26a6c91c38374.var_a474a106d760eaa5 delete();
  var_85c26a6c91c38374.var_a474a106d760eaa5 = undefined;
  var_1b55994025b9dc25.var_a474a106d760eaa5 = undefined;
  var_85c26a6c91c38374.bombdefused = 1;
  var_1b55994025b9dc25.bombdefused = 1;
  var_85c26a6c91c38374.bombplanted = undefined;
  var_1b55994025b9dc25.bombplanted = undefined;
  gameobjects_common::function_4c118923f00e41e6(var_85c26a6c91c38374, gameobjects_common::get_origin(var_1b55994025b9dc25));
  gameobjects_common::function_37f390027536269c(var_85c26a6c91c38374, gameobjects_common::function_63e25df7cfbb206f(var_1b55994025b9dc25));
  gameobjects_common::activate(var_1b55994025b9dc25);
  gameobjects_common::deactivate(var_85c26a6c91c38374);

  if(isDefined(var_a60497ec9ada1d01)) {
    gameobjects_common::function_579ac2f7e66ed64f(var_a60497ec9ada1d01, 0);
  }

  var_dbd0d4c325a7ae15 challenges::function_5f09e82f1ba9ce65(istrue(var_dbd0d4c325a7ae15.disguised));
  var_dbd0d4c325a7ae15 codcasterclientmatchdata::function_8ecc753b54a5740f(2, 1);

  if(isPlayer(var_dbd0d4c325a7ae15)) {
    telemetry_data = spawnStruct();
    telemetry_data.player = var_dbd0d4c325a7ae15;
    telemetry_data.eventname = "defuse";
    telemetry_data.position = var_dbd0d4c325a7ae15.origin;
    telemetry_utils::function_af2d366f9522f76f("callback_on_game_event", telemetry_data);
  }

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(var_dbd0d4c325a7ae15))) {
    if(isDefined(var_dbd0d4c325a7ae15.leaderboarddata["defuses"])) {
      var_dbd0d4c325a7ae15.leaderboarddata["defuses"] = var_dbd0d4c325a7ae15.leaderboarddata["defuses"] + 1;
    }

    if(isDefined(level.leaderboardfunc["defuses"])) {
      [[level.leaderboardfunc["defuses"]]](var_dbd0d4c325a7ae15, 1);
    }

    assert(isint(1) || isfloat(1), "<dev string:x58>");

    if(isDefined(var_dbd0d4c325a7ae15.pers["defuses"])) {
      var_dbd0d4c325a7ae15.pers["defuses"] = var_dbd0d4c325a7ae15.pers["defuses"] + 1;
    }
  }

  var_dbd0d4c325a7ae15 persistence::statsetchild("round", "defuses", var_dbd0d4c325a7ae15.pers["defuses"]);
  var_dbd0d4c325a7ae15 stats::setextrascore1(var_dbd0d4c325a7ae15.pers["defuses"]);
  dlog_recordevent("dlog_event_mp_objective_ownership_changed", ["key", "bombSite.objectiveKey", "team", "neutral", "match_time_ms", matchdata::function_47550968a937b67e(gettime())]);
  var_b19ce51dfc12b7f8 = {};
  var_b19ce51dfc12b7f8.var_1b55994025b9dc25 = var_1b55994025b9dc25;
  var_b19ce51dfc12b7f8.var_85c26a6c91c38374 = var_85c26a6c91c38374;
  var_b19ce51dfc12b7f8.var_a60497ec9ada1d01 = var_a60497ec9ada1d01;
  var_b19ce51dfc12b7f8.player = var_dbd0d4c325a7ae15;
  var_b19ce51dfc12b7f8.instance_id = params.instance_id;
  callback::callback(#"hash_e19a9f3d97f3e18f", var_b19ce51dfc12b7f8);

  gameobjects_common::function_579ac2f7e66ed64f(var_1b55994025b9dc25, 0);
  gameobjects_common::function_579ac2f7e66ed64f(var_85c26a6c91c38374, 1);
}

function private function_3534179e566f70d0(player, weapon, immediate) {
  player notify(#"hash_af3f8e2664edeaee");
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  player endon(#"hash_af3f8e2664edeaee");
  player supers_mp::allowsuperweaponstow();
  result = player inventory_utility::domonitoredweaponswitch(weapon, immediate);

  if(result) {
    return;
  }

  player notify(#"bomb_allow_offhands");
  player supers_mp::unstowsuperweapon();

  if(player inventory_utility::isswitchingtoweaponwithmonitoring(weapon)) {
    player inventory_utility::abortmonitoredweaponswitch(weapon);
    return;
  }

  player inventory_utility::_takeweapon(weapon);
}

function private function_1db698f2d87aac(player, game_object) {
  player notify(#"hash_34ec22af294123ca");
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  player endon(#"hash_34ec22af294123ca");
  player inventory_utility::getridofweapon(game_object.var_149b7232d593011e, 0);
  game_object.var_a9502b5b26f8b027 = undefined;
}

function private function_b87bf4629312aedd(player, var_faa32a47da5c0140) {
  self notify(#"hash_75a9b43fb4db81c7");
  self endon(#"hash_75a9b43fb4db81c7");
  player endon(#"death_or_disconnect");
  player endon(#"hash_9097cefdddbb76c8");

  if(game_utility_mp::isanymlgmatch() || level.silentplant || isDefined(player.perks["specialty_engineer"]) && level.perkbundles["specialty_engineer"].var_b109f2dc8853e204) {
    player setentitysoundcontext("silent_plant", "on");
  }

  while(true) {
    player waittill(#"weapon_change", weapon_obj);

    if(weapon_obj.basename == level.gametypebundle.bombweapon) {
      break;
    }
  }

  player waittill(#"weapon_change");
}

function private function_fcbc7809e62f7079(var_85c26a6c91c38374, var_a60497ec9ada1d01, player) {
  level endon(#"game_ended");

  if(isDefined(var_a60497ec9ada1d01)) {
    if(gameobjects_carryobject::function_db5c2dd66c8671a9(var_a60497ec9ada1d01, player)) {
      var_a60497ec9ada1d01 waittill(#"hash_81f865317c9caed4");
    }

    gameobjects_common::function_4c118923f00e41e6(var_85c26a6c91c38374, gameobjects_common::get_origin(var_a60497ec9ada1d01));
    gameobjects_common::function_37f390027536269c(var_85c26a6c91c38374, gameobjects_common::function_63e25df7cfbb206f(var_a60497ec9ada1d01));
    return;
  }

  gameobjects_common::function_4c118923f00e41e6(var_85c26a6c91c38374, utility::drop_to_ground(player.origin, 64, -1024));
  gameobjects_common::function_37f390027536269c(var_85c26a6c91c38374, player.angles);
}

function private function_10d98da5a9885fd5(var_1b55994025b9dc25, var_85c26a6c91c38374, var_a60497ec9ada1d01, player, instance_id) {
  self notify(#"hash_55f54f59053785b3");
  self endon(#"hash_55f54f59053785b3");
  var_bdfa5dc3a494d184 = gameobjects_common::function_ec6a6f9ce27e00d6(var_1b55994025b9dc25);
  level endon(#"game_ended");
  level endon(#"bomb_defused");
  player endon(#"bomb_defused");
  var_1b55994025b9dc25 endon(#"bomb_defused");
  var_85c26a6c91c38374 endon(#"bomb_defused");
  level.timelimitoverride = 1;
  level.defuseendtime = int(gettime() + (var_1b55994025b9dc25.var_ccd5594a8890e558 ?? level.bombtimer) * 1000);
  var_404d64f89020c8d4 = matchdata::function_47550968a937b67e(gettime());
  player dlog_recordplayerevent("dlog_event_mp_objective_link_player", ["key", "bomb", "is_linked", 0, "match_time_ms", var_404d64f89020c8d4]);
  dlog_recordevent("dlog_event_mp_objective_ownership_changed", ["key", var_bdfa5dc3a494d184, "team", player.team, "match_time_ms", var_404d64f89020c8d4]);
  var_31e1321f4e44246d = player.team;
  wait var_1b55994025b9dc25.var_ccd5594a8890e558 ?? level.bombtimer;
  level.timelimitoverride = undefined;
  function_91f1e618dfbc00ef(var_1b55994025b9dc25, var_85c26a6c91c38374, var_a60497ec9ada1d01, player, instance_id, var_bdfa5dc3a494d184, var_31e1321f4e44246d);
}

function private function_91f1e618dfbc00ef(var_1b55994025b9dc25, var_85c26a6c91c38374, var_a60497ec9ada1d01, player, instance_id, var_bdfa5dc3a494d184, var_31e1321f4e44246d) {
  level notify("bomb_exploded" + var_bdfa5dc3a494d184);
  level notify(#"bomb_exploded", var_1b55994025b9dc25, var_85c26a6c91c38374);
  player notify(#"bomb_exploded", var_1b55994025b9dc25, var_85c26a6c91c38374);
  var_1b55994025b9dc25 notify(#"bomb_exploded");
  var_85c26a6c91c38374 notify(#"bomb_exploded");
  gameobjects_common::deactivate(var_85c26a6c91c38374);

  gameobjects_common::function_579ac2f7e66ed64f(var_1b55994025b9dc25, 1);
  gameobjects_common::function_579ac2f7e66ed64f(var_85c26a6c91c38374, 1);

  level.bombplanted = undefined;
  var_85c26a6c91c38374.bombplanted = undefined;
  var_1b55994025b9dc25.bombplanted = undefined;

  if(!isDefined(level.bombexploded)) {
    level.bombexploded = 0;
  }

  level.bombexploded++;
  level.bombsplanted--;
  var_1b55994025b9dc25.var_a474a106d760eaa5 gamelogic_mp::stoptickingsound();
  var_1b55994025b9dc25.var_a474a106d760eaa5 delete();
  var_1b55994025b9dc25.var_a474a106d760eaa5 = undefined;
  var_85c26a6c91c38374.var_a474a106d760eaa5 = undefined;

  if(isDefined(player)) {
    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
      if(isDefined(player.leaderboarddata["destructions"])) {
        player.leaderboarddata["destructions"] = player.leaderboarddata["destructions"] + 1;
      }

      if(isDefined(level.leaderboardfunc["destructions"])) {
        [[level.leaderboardfunc["destructions"]]](player, 1);
      }

      assert(isint(1) || isfloat(1), "<dev string:x58>");

      if(isDefined(player.pers["destructions"])) {
        player.pers["destructions"] = player.pers["destructions"] + 1;
      }
    }

    player persistence::statsetchild("round", "destructions", player.pers["destructions"]);
  }

  var_d0a9d177707a4448 = gameobjects_common::get_origin(var_a60497ec9ada1d01);
  dlog_recordevent("dlog_event_mp_objective_ownership_changed", ["key", var_bdfa5dc3a494d184, "team", "neutral", "match_time_ms", matchdata::function_47550968a937b67e(gettime())]);
  var_b19ce51dfc12b7f8 = {};
  var_b19ce51dfc12b7f8.var_1b55994025b9dc25 = var_1b55994025b9dc25;
  var_b19ce51dfc12b7f8.var_85c26a6c91c38374 = var_85c26a6c91c38374;
  var_b19ce51dfc12b7f8.var_a60497ec9ada1d01 = var_a60497ec9ada1d01;
  var_b19ce51dfc12b7f8.player = player;
  var_b19ce51dfc12b7f8.var_31e1321f4e44246d = var_31e1321f4e44246d;
  var_b19ce51dfc12b7f8.var_d0a9d177707a4448 = var_d0a9d177707a4448;
  var_b19ce51dfc12b7f8.instance_id = instance_id;
  callback::callback(#"hash_3a1fe5e4df493585", var_b19ce51dfc12b7f8);
}

function private setupkillcament(bombzone) {
  temporg = spawn("script_origin", bombzone.origin);
  temporg.angles = bombzone.angles;
  temporg rotateYaw(-45, 0.05);
  waitframe();
  campos = undefined;
  bulletstart = bombzone.origin + anglesToForward(temporg.angles) * 18 + (0, 0, 60);
  bulletend = bombzone.origin + anglesToForward(temporg.angles) * 100 + (0, 0, 128);
  content = ["physicscontents_clipshot", "physicscontents_missileclip", "physicscontents_vehicle"];
  contentoverride = physics_createcontents(content);
  result = trace::sphere_trace(bulletstart, bulletend, 16, undefined, contentoverride);
  campos = result["shape_position"];
  bombzone.killcament = spawn("script_model", campos);
  bombzone.killcament setscriptmoverkillcam("explosive");
  bombzone.killcamentnum = bombzone.killcament getentitynumber();
  temporg delete();

  if(getdvarint(@ "hash_3f3a15fb7e7c9b0") > 0) {
    thread debug_utility::drawline(bulletstart, bulletend, 999, (1, 1, 0));
    thread debug_utility::drawsphere(bulletstart, 2, 999, (0, 1, 0));
    thread debug_utility::drawsphere(bulletend, 2, 999, (1, 0, 0));
    thread debug_utility::drawsphere(campos, 2, 999, (1, 0, 1));
  }

  bombzone.killcament thread debugkillcament(bombzone);
}

function private debugkillcament(visual) {
  self endon(#"death");
  level endon(#"game_ended");
  visual endon(#"death");

  while(true) {
    if(getdvarint(@ "hash_3f3a15fb7e7c9b0") > 0) {
      line(self.origin, self.origin + anglesToForward(self.angles) * 10, (1, 0, 0));
      line(self.origin, self.origin + anglestoright(self.angles) * 10, (0, 1, 0));
      line(self.origin, self.origin + anglestoup(self.angles) * 10, (0, 0, 1));
      line(visual.origin + (0, 0, 5), self.origin, (0, 0, 1));
      line(visual.origin, visual.origin + anglesToForward(visual.angles) * 10, (1, 0, 0));
      line(visual.origin, visual.origin + anglestoright(visual.angles) * 10, (0, 1, 0));
      line(visual.origin, visual.origin + anglestoup(visual.angles) * 10, (0, 0, 1));
    }

    waitframe();
  }
}

# /