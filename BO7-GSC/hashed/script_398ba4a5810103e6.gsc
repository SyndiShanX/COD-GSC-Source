/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_398ba4a5810103e6.gsc
**********************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\utility;

#namespace namespace_7f6baf0172616aef;

function function_eff1eda5936d8d57(origin, angles) {
  return {
    #angles: angles, #origin: origin
  };
}

function function_d2bad728e2163c17(player, spawndist, collisioncheck = 0) {
  return namespace_2d9b3791a7b77de7::function_d2bad728e2163c17(player, spawndist, collisioncheck);
}

function private function_cabfaf49729f4823() {
  if(level.onspawnplayer != &function_3153b3a7104df0f8) {
    level.var_c3d69d7a4957aed8 = level.onspawnplayer;
    level.onspawnplayer = &function_3153b3a7104df0f8;
  }
}

function private function_343757b2d2a5ddbf() {
  self function_3a7598d6982eb648(1);
  self setOrigin(self.pers[#"hash_b93fc0bfcebae51a"]);
  self setplayerangles(self.pers[#"hash_d5bc148c2134a218"]);
}

function private function_3153b3a7104df0f8(revivespawn) {
  if(level.var_c3d69d7a4957aed8) {
    [[level.var_c3d69d7a4957aed8]](revivespawn);
  }

  if(self.pers[#"hash_6412e599e1f3edbd"]) {
    function_343757b2d2a5ddbf();
  }
}

function private function_cf34d10873711169() {
  level.var_9da4d84aa41f20c8 = self;
}

function function_978126f411fc8a11(player, spawndata) {
  return function_e4afe0f2cd6331a6(utility::get_enemy_team(player.team), spawndata);
}

function function_b04d08d80ae08dcb(player, spawndata) {
  return function_e4afe0f2cd6331a6(player.team, spawndata);
}

function function_e4afe0f2cd6331a6(botteam, spawndata) {
  if(!isDefined(botteam)) {
    return function_978126f411fc8a11(namespace_2d9b3791a7b77de7::get_player(), spawndata);
  }

  if(!isnavmeshloaded()) {
    assertmsg("<dev string:x24>" + level.mapname + "<dev string:x51>");
    return;
  }

  level.var_9da4d84aa41f20c8 = undefined;

  if(spawndata) {
    function_cabfaf49729f4823();
  }

  [[level.bot_funcs["bots_spawn"]]](1, botteam, &function_cf34d10873711169);
  starttime = gettime();

  while(!level.var_9da4d84aa41f20c8) {
    waitframe();

    if(gettime() - starttime > 1000) {
      autotests::function_d84657f448aaeef6("Bot not spawned in 1 seconds!", 0, "scripts/autotests/autotests_utility_bot.gsc", 85);
      return;
    }
  }

  if(spawndata) {
    level.var_9da4d84aa41f20c8 function_3a7598d6982eb648(1);
    level.var_9da4d84aa41f20c8.pers[#"hash_6412e599e1f3edbd"] = 1;
    level.var_9da4d84aa41f20c8.pers[#"hash_b93fc0bfcebae51a"] = spawndata.origin;
    level.var_9da4d84aa41f20c8.pers[#"hash_d5bc148c2134a218"] = spawndata.angles;
  }

  starttime = gettime();

  while(!(level.var_9da4d84aa41f20c8.hasspawned && isalive(level.var_9da4d84aa41f20c8) && level.var_9da4d84aa41f20c8.sessionstate == "playing")) {
    waitframe();

    if(gettime() - starttime > 3000) {
      autotests::function_d84657f448aaeef6("Bot not in playing state within 3 seconds!", 0, "scripts/autotests/autotests_utility_bot.gsc", 94);
      return;
    }
  }

  if(spawndata) {
    level.var_9da4d84aa41f20c8 function_343757b2d2a5ddbf();
  }

  if(isDefined(botteam)) {
    if(!isDefined(level.var_9da4d84aa41f20c8.team)) {
      waitframe();
    }

    if(level.var_9da4d84aa41f20c8.team != botteam) {
      assertmsg("<dev string:x53>" + botteam + "<dev string:x7d>" + level.var_9da4d84aa41f20c8.team);
      level.var_9da4d84aa41f20c8 cleanup();
      level.var_9da4d84aa41f20c8 = undefined;
    }
  }

  starttime = gettime();

  while(!level.var_9da4d84aa41f20c8 isonground()) {
    waitframe();

    if(gettime() - starttime > 5000) {
      autotests::function_d84657f448aaeef6("Bot spawned but is not on ground within 5seconds!", 0, "scripts/autotests/autotests_utility_bot.gsc", 116);
      return;
    }
  }

  return level.var_9da4d84aa41f20c8;
}

function function_aa611d4a3829652a(bot, player_target, distance) {
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("No bot provided.", isDefined(bot), "scripts/autotests/autotests_utility_bot.gsc", 131);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  spawn_data = function_d2bad728e2163c17(player_target, distance);
  function_5bea876d213d7313(bot, spawn_data.origin, spawn_data.angles);
}

function function_5bea876d213d7313(bot, position, angles) {
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("No bot provided.", isDefined(bot), "scripts/autotests/autotests_utility_bot.gsc", 148);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("No position provided.", isDefined(position), "scripts/autotests/autotests_utility_bot.gsc", 150);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  if(isDefined(angles)) {
    bot setplayerangles(angles);
  }

  bot setOrigin(position);
}

function kick_all_bots() {
  autotests_utility::kick_all_bots();
}

function cleanup() {
  if(self) {
    kick(self getentitynumber());
  }
}

function function_aaa2288bee31d766(var_203c2fc5733be82b, wait_time, hold_time, delay_time, var_40a4b9d05a80f0da) {
  if(isDefined(self) && isDefined(var_203c2fc5733be82b)) {
    if(delay_time) {
      wait delay_time;
    }

    if(!isDefined(wait_time)) {
      wait_time = 1;
    }

    utility::callsharedfunc(#"bots", #"botpressbutton", var_203c2fc5733be82b, hold_time);
    wait wait_time;

    if(var_40a4b9d05a80f0da) {
      utility::callsharedfunc(#"bots", #"hash_c042b2ad22baf81f", var_203c2fc5733be82b);
      waitframe();
    }
  }
}

function function_78a1c82686917f8f(stance, wait_time) {
  if(isDefined(self) && isDefined(stance)) {
    if(!isDefined(wait_time)) {
      wait_time = 1;
    }

    utility::callsharedfunc(#"bots", #"botsetstance", stance);
    wait wait_time;
  }
}

function function_1121167b947740ee(player) {
  bot = undefined;

  foreach(level_player in level.players) {
    if(level_player.team != player.team && isbot(level_player)) {
      logstring("Found an enemy bot !");
      bot = level_player;
      break;
    }
  }

  return bot;
}

function function_a52b84206e9587a1(player, bot) {
  result = spawnStruct();

  if(isDefined(bot)) {
    result.bot = bot;
  } else {
    result.bot = function_1121167b947740ee(player);
  }

  result.var_95e2a81a343fc3d6 = "from_match";

  if(!isbot(result.bot)) {
    spawndata = function_d2bad728e2163c17(player, 60);
    result.bot = function_e4afe0f2cd6331a6(undefined, spawndata);
    result.var_95e2a81a343fc3d6 = "spawned";

    if(!isDefined(result.bot)) {
      result.var_95e2a81a343fc3d6 = "";
    }
  }

  return result;
}

function function_8fa66a48286fdd1b() {
  if(self) {
    utility::callsharedfunc(#"bots", #"botsetflag", "disable_movement", 0);
  }
}

function disable_movement() {
  if(self) {
    utility::callsharedfunc(#"bots", #"botsetflag", "disable_movement", 1);
  }
}

function function_ec410dcd2cbdb91a(bot, endpos, var_daf264e84998cc32, var_d274bf919a9560f4) {
  starttime = gettime();

  while(true) {
    if(distance(bot.origin, endpos) <= var_daf264e84998cc32) {
      return 1;
    }

    if(gettime() > starttime + var_d274bf919a9560f4 * 1000) {
      return 0;
    }

    waitframe();
  }
}

function function_503367f224b96494() {
  utility::callsharedfunc(#"bots", #"botpressbutton", "use", 0.1);
  wait 0.2;
}

function function_bc34af2956b87dca() {
  utility::callsharedfunc(#"bots", #"botpressbutton", "use", 0.5);
  result = utility::waittill_any_in_array_or_timeout(["self_pickedupitem"], 1);
  utility::callsharedfunc(#"bots", #"hash_c042b2ad22baf81f", "use");
  waitframe();
  return result == "self_pickedupitem";
}

function function_1b7c0308a9821886(oldbot, spawndata) {
  oldteam = oldbot.team;
  kick(oldbot getentitynumber());
  var_3582430135a175f1 = function_e4afe0f2cd6331a6(oldteam, spawndata);
  waitframe();
  return var_3582430135a175f1;
}

function function_4fb9df81793a653a(bot, enabled) {
  bot utility::callsharedfunc(#"bots", #"botsetflag", "god_mode", enabled);
}

function function_b080c2f496933394(bot, enabled) {
  bot utility::callsharedfunc(#"bots", #"botsetflag", "ignore_script_weapon", enabled);
}