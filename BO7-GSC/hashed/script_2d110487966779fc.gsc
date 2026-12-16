/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2d110487966779fc.gsc
**********************************************/

#using script_194f8050b4a6d3a1;

#namespace print;

function printonteam(printstring, team) {
  foreach(player in level.players) {
    if(player.team != team) {
      continue;
    }

    player iprintln(printstring);
  }
}

function printboldonteam(text, team) {
  assert(isDefined(level.players));

  for(i = 0; i < level.players.size; i++) {
    player = level.players[i];

    if(isDefined(player.pers["team"]) && player.pers["team"] == team) {
      player iprintlnbold(text);
    }
  }
}

function printboldonteamarg(text, team, arg) {
  assert(isDefined(level.players));

  for(i = 0; i < level.players.size; i++) {
    player = level.players[i];

    if(isDefined(player.pers["team"]) && player.pers["team"] == team) {
      player iprintlnbold(text, arg);
    }
  }
}

function printonteamarg(text, team, arg) {
  assert(isDefined(level.players));

  for(i = 0; i < level.players.size; i++) {
    player = level.players[i];

    if(isDefined(player.pers["team"]) && player.pers["team"] == team) {
      player iprintln(text, arg);
    }
  }
}

function printonplayers(text, team) {
  players = level.players;

  for(i = 0; i < players.size; i++) {
    if(isDefined(team)) {
      if(isDefined(players[i].pers["team"]) && players[i].pers["team"] == team) {
        players[i] iprintln(text);
      }

      continue;
    }

    players[i] iprintln(text);
  }
}

function printandsoundoneveryone(team, otherteam, printfriendly, printenemy, soundfriendly, soundenemy, printarg) {
  shoulddosounds = isDefined(soundfriendly);
  shoulddoenemysounds = 0;

  if(isDefined(soundenemy)) {
    assert(shoulddosounds);
    shoulddoenemysounds = 1;
  }

  if(level.splitscreen || !shoulddosounds) {
    for(i = 0; i < level.players.size; i++) {
      player = level.players[i];
      playerteam = player.team;

      if(isDefined(playerteam) && isDefined(printarg)) {
        if(playerteam == team && isDefined(printfriendly)) {
          player iprintln(printfriendly, printarg);
          continue;
        }

        if(playerteam == otherteam && isDefined(printenemy)) {
          player iprintln(printenemy, printarg);
        }
      }
    }

    if(shoulddosounds) {
      assert(level.splitscreen);
      level.players[0] playlocalsound(soundfriendly);
    }

    return;
  }

  assert(shoulddosounds);

  if(shoulddoenemysounds) {
    for(i = 0; i < level.players.size; i++) {
      player = level.players[i];
      playerteam = player.team;

      if(isDefined(playerteam)) {
        if(playerteam == team) {
          if(isDefined(printfriendly)) {
            player iprintln(printfriendly, printarg);
          }

          player playlocalsound(soundfriendly);
          continue;
        }

        if(playerteam == otherteam) {
          if(isDefined(printenemy)) {
            player iprintln(printenemy, printarg);
          }

          player playlocalsound(soundenemy);
        }
      }
    }

    return;
  }

  for(i = 0; i < level.players.size; i++) {
    player = level.players[i];
    playerteam = player.team;

    if(isDefined(playerteam)) {
      if(playerteam == team) {
        if(isDefined(printfriendly)) {
          player iprintln(printfriendly, printarg);
        }

        player playlocalsound(soundfriendly);
        continue;
      }

      if(playerteam == otherteam) {
        if(isDefined(printenemy)) {
          player iprintln(printenemy, printarg);
        }
      }
    }
  }
}

function printandsoundonteam(team, printstring, soundalias) {
  foreach(player in level.players) {
    if(player.team != team) {
      continue;
    }

    player printandsoundonplayer(printstring, soundalias);
  }
}

function printandsoundonplayer(printstring, soundalias) {
  self iprintln(printstring);
  self playlocalsound(soundalias);
}

function printgameaction(msg, player) {
  if(getdvarint(@ "hash_dd6678cdc48d6adf", 0) == 1) {
    return;
  }

  playerstring = "<dev string:x24>";

  if(isDefined(player)) {
    if(isPlayer(player)) {
      playerstring = "<dev string:x25>" + player getentitynumber() + "<dev string:x27>" + player.name + "<dev string:x29>";
    } else {
      playerstring = "<dev string:x25>" + player getentitynumber() + "<dev string:x2c>";
    }
  }

  println("<dev string:x2e>" + playerstring + msg + "<dev string:x33>" + gettime() + "<dev string:x36>");
}

function teamhudtutorialmessage(msg, team, time) {
  if(!teams::getteamdata(team, "teamCount")) {
    return;
  }

  foreach(player in teams::getteamdata(team, "players")) {
    player thread tutorialprint(msg, time);
  }
}

function tutorialprint(msg, time, optional_state) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(!isDefined(optional_state)) {
    optional_state = 1;
  }

  self sethudtutorialmessage(msg, optional_state);
  wait time;
  self clearhudtutorialmessage();
}

function getformattedtimestamp(var_74a7984d041a7d40) {
  if(isDefined(var_74a7984d041a7d40)) {
    milliseconds = var_74a7984d041a7d40;
  } else {
    milliseconds = gettime();
  }

  hours = int(milliseconds * 2.77778e-07);
  milliseconds -= hours * 3600000;
  minutes = int(milliseconds * 1.66667e-05);
  milliseconds -= minutes * 60000;
  seconds = int(milliseconds * 0.001);
  milliseconds -= seconds * 1000;
  hourtext = undefined;

  if(hours < 10) {
    hourtext = "00" + hours;
  } else if(hours < 100) {
    hourtext = "0" + hours;
  } else {
    hourtext = string(hours);
  }

  minutetext = minutes < 10 ? "0" + minutes : string(minutes);
  secondtext = seconds < 10 ? "0" + seconds : string(seconds);
  mstext = undefined;

  if(milliseconds < 10) {
    mstext = "00" + milliseconds;
  } else if(milliseconds < 100) {
    mstext = "0" + milliseconds;
  } else {
    mstext = string(milliseconds);
  }

  return hourtext + ":" + minutetext + ":" + secondtext + ":" + mstext;
}

function datalogprint(message, tag) {
  if(!analyticsstreamerislogfilestreamingenabled()) {
    return;
  }

  text = "";

  if(isDefined(tag)) {
    text += "<" + tag + "> ";
  }

  text += message + "\n";
  analyticsstreamerlogfilewritetobuffer(text);
}