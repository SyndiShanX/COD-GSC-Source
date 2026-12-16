/*******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gamestaterestore.gsc
*******************************************/

#using script_49e4a4c208f44b76;
#using script_6995a3eb7d571a9f;
#using scripts\common\utility;
#using scripts\mp\codcaster_utils;
#using scripts\mp\codcasterclientmatchdata;
#using scripts\mp\gamelogic;

#namespace gamestaterestore;

function setupcallbacks() {
  println("<dev string:x24>");

  if(getdvarint(@ "hash_7dfc9d99d9c1ff2f", 0) == 0) {
    return;
  }

  println("<dev string:x3d>");

  if(isDefined(game["gameStateRestore"]) && game["gameStateRestore"].enabled) {
    println("<dev string:x5d>");

    if(!isDefined(level.onplayerconnectcallbacks)) {
      level.onplayerconnectcallbacks = [];
    }

    level.onplayerconnectcallbacks[level.onplayerconnectcallbacks.size] = &gamestaterestore_onplayerconnect;
  }
}

function gamestaterestore_onplayerconnect() {
  if(getdvarint(@ "hash_7dfc9d99d9c1ff2f", 0) == 0) {
    return;
  }

  println("<dev string:x7f>");

  if(game["gameStateRestore"].enabled) {
    thread restorestate(self);
  }
}

function restorestate(player) {
  if(getdvarint(@ "hash_7dfc9d99d9c1ff2f", 0) == 0) {
    return;
  }

  self waittill(#"giveloadout");
  println("<dev string:x92>");
  gamestatedata = game["gameStateRestore"];

  foreach(playerdata in gamestatedata.players) {
    if(playerdata.identifier != self.name) {
      continue;
    }

    function_be0bd2c6e1ec5f9c(self, playerdata);
    function_4aa3aaf838b7e983(self.name);
    break;
  }
}

function function_4aa3aaf838b7e983(playername) {
  if(getdvarint(@ "hash_7dfc9d99d9c1ff2f", 0) == 0) {
    return;
  }

  println("<dev string:xa6>");

  for(i = 0; i < game["gameStateRestore"].players.size; i++) {
    if(game["gameStateRestore"].players[i].identifier == playername) {
      game["gameStateRestore"].players[i] = undefined;
      break;
    }
  }

  if(game["gameStateRestore"].players.size <= 0) {
    game["gameStateRestore"].enabled = 0;
  }
}

function function_1be32ecf97c6b7ee() {
  if(getdvarint(@ "hash_7dfc9d99d9c1ff2f", 0) == 0) {
    return;
  }

  println("<dev string:xbf>");
  game["gameStateRestore"] = codcaster_utils::function_dc73e47345f148f3();
  game["gameStateRestoreAlreadyUsed"] = 1;
}

function getlifeid(playername) {
  if(getdvarint(@ "hash_7dfc9d99d9c1ff2f", 0) == 0) {
    return 0;
  }

  gamestatedata = game["gameStateRestore"];

  foreach(playerdata in gamestatedata.players) {
    if(playerdata.identifier != playername) {
      continue;
    }

    return playerdata.deaths;
  }

  return 0;
}

function restoreteamscores() {
  if(getdvarint(@ "hash_7dfc9d99d9c1ff2f", 0) == 0) {
    return;
  }

  if(!isDefined(game["gameStateRestore"]) || !game["gameStateRestore"].enabled) {
    return;
  }

  println("<dev string:xd6>");
  gamestate = game["gameStateRestore"];
  function_974d88eeb6c0ace9(gamestate);
  game["roundsPlayed"] = gamestate.team1score + gamestate.team2score;

  if(game["roundsPlayed"] / level.roundswitch % 2 == 1) {
    game["switchedsides"] = 1;
  }

  function_67db8f9ad62df99d(gamestate);
  println("<dev string:xf0>");
  level thread gamelogic_mp::callbackserverstart();
}

function function_974d88eeb6c0ace9(gamestate) {
  game["roundsWon"]["allies"] = gamestate.team1score;
  game["roundsWon"]["axis"] = gamestate.team2score;
  game["teamScores"]["allies"] = gamestate.team1score;
  game["teamScores"]["axis"] = gamestate.team2score;
  setteamscore("allies", gamestate.team1score);
  setteamscore("axis", gamestate.team2score);
}

function function_67db8f9ad62df99d(gamestate) {
  attacking_team = game["attackers"];
  defending_team = game["defenders"];

  if(game_utility::getgametype() == "control") {
    game["segment_captures"][attacking_team] = gamestate.var_3fb15af86e0419a5;
    game["segment_captures"][defending_team] = gamestate.var_83efbf121a15d016;
  }

  game["match_kills"][attacking_team] = gamestate.team1kills;
  game["match_kills"][defending_team] = gamestate.team2kills;
}

function function_be0bd2c6e1ec5f9c(player, playerdata) {
  if(getdvarint(@ "hash_7dfc9d99d9c1ff2f", 0) == 0) {
    return;
  }

  if(!isDefined(game["gameStateRestore"]) || !game["gameStateRestore"].enabled) {
    return;
  }

  println("<dev string:x10b>");
  player.kills = playerdata.kills;

  if(!isDefined(player.pers["kills"])) {
    player.pers["kills"] = 0;
  }

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
    if(isDefined(player.leaderboarddata["kills"])) {
      player.leaderboarddata["kills"] = player.leaderboarddata["kills"] + player.kills;
    }

    if(isDefined(level.leaderboardfunc["kills"])) {
      [[level.leaderboardfunc["kills"]]](player, player.kills);
    }

    assert(isint(player.kills) || isfloat(player.kills), "<dev string:x126>");

    if(isDefined(player.pers["kills"])) {
      player.pers["kills"] = player.pers["kills"] + player.kills;
    }
  }

  player.deaths = playerdata.deaths;

  if(!isDefined(player.pers["deaths"])) {
    player.pers["deaths"] = 0;
  }

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
    if(isDefined(player.leaderboarddata["deaths"])) {
      player.leaderboarddata["deaths"] = player.leaderboarddata["deaths"] + player.deaths;
    }

    if(isDefined(level.leaderboardfunc["deaths"])) {
      [[level.leaderboardfunc["deaths"]]](player, player.deaths);
    }

    assert(isint(player.deaths) || isfloat(player.deaths), "<dev string:x126>");

    if(isDefined(player.pers["deaths"])) {
      player.pers["deaths"] = player.pers["deaths"] + player.deaths;
    }
  }

  restorekillstreaks(player, playerdata);
  function_1f9bfbf5f7a31fc0(player, playerdata);
}

function restorekillstreaks(player, playerdata) {
  if(getdvarint(@ "hash_7dfc9d99d9c1ff2f", 0) == 0) {
    return;
  }

  println("<dev string:x14c>" + player.name);

  if(playerdata.killstreaksprogress < 0) {
    playerdata.killstreaksprogress = 0;
  }

  var_b90fd7dd9a80818a = playerdata.killstreaksprogress;
  player.pers["cur_kill_streak"] = var_b90fd7dd9a80818a;

  if(!isDefined(player.pers["streakPoints"])) {
    player.pers["streakPoints"] = 0;
  }

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
    if(isDefined(player.leaderboarddata["streakPoints"])) {
      player.leaderboarddata["streakPoints"] = player.leaderboarddata["streakPoints"] + var_b90fd7dd9a80818a;
    }

    if(isDefined(level.leaderboardfunc["streakPoints"])) {
      [[level.leaderboardfunc["streakPoints"]]](player, var_b90fd7dd9a80818a);
    }

    assert(isint(var_b90fd7dd9a80818a) || isfloat(var_b90fd7dd9a80818a), "<dev string:x126>");

    if(isDefined(player.pers["streakPoints"])) {
      player.pers["streakPoints"] = player.pers["streakPoints"] + var_b90fd7dd9a80818a;
    }
  }

  player codcasterclientmatchdata::function_2c4d0484259644c5(6, var_b90fd7dd9a80818a);
  player codcasterclientmatchdata::function_2c4d0484259644c5(7, var_b90fd7dd9a80818a);
  player.lifeid = player.deaths;
  player.pers["deaths"] = player.lifeid;
  player killstreaks::givestreakpoints(#"kill", var_b90fd7dd9a80818a);

  for(slotnumber = 1; slotnumber <= 3; slotnumber++) {
    streak = playerdata.killstreaks[slotnumber - 1];
    streakused = streak.used;
    streakearned = streak.earned;
    streakinslot = player killstreaks::getkillstreakinslot(slotnumber);

    if(isDefined(streakinslot) && isDefined(streakinslot.streakname)) {
      streakcost = player killstreaks::calcstreakcost(streakinslot.streakname);

      if(streakused) {
        streakinslot.available = -1;
      } else if(streakearned || streakcost <= var_b90fd7dd9a80818a) {
        streakinslot.available = 1;
      }

      player killstreaks::function_916fe8d6a4485ef7(slotnumber, streakinslot.available);
    }
  }
}

function function_207dfed5b9b3c04(player, playerdata) {
  var_fff95328f91232e2 = player.super.staticdata.pointsneeded;
  percentageprogress = playerdata.fieldupgrade.progress;
  var_9844747ca9a8f1e = percentageprogress * var_fff95328f91232e2 / 100;
  return var_9844747ca9a8f1e;
}

function function_1f9bfbf5f7a31fc0(player, playerdata) {
  if(getdvarint(@ "hash_7dfc9d99d9c1ff2f", 0) == 0) {
    return;
  }

  if(playerdata.fieldupgrade.progress) {
    var_3768e5b61a85564c = function_207dfed5b9b3c04(player, playerdata);
    player[[utility::getsharedfunc(#"supers", #"givesuperpoints")]](var_3768e5b61a85564c);
  }
}