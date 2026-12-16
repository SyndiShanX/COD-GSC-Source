/******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\codcaster_utils.gsc
******************************************/

#using script_353e34c229ca1589;
#using scripts\common\utility;
#using scripts\mp\gamelogic;

#namespace codcaster_utils;

function function_daf7fb7edb6acdbd(notificationid, clientnum, extradata) {
  if(!isDefined(level.var_913cd16747e527e5) || level.var_913cd16747e527e5 == 0) {
    level thread function_8713b8656ececdd7();
  }

  function_6e9d3acd3c7882f3(function_10020e8422e7f5f7(notificationid, clientnum, extradata));
  level notify(#"hash_f73e440e863b042c");
}

function function_8713b8656ececdd7() {
  level endon(#"game_ended");
  level.var_913cd16747e527e5 = 1;
  var_436a89503965bf10 = getdvarint(@ "hash_f56b9053764e5971", 3);

  while(true) {
    if(!isstruct(game[#"hash_1cf29b7666d960ed"])) {
      game[#"hash_1cf29b7666d960ed"] = function_548d4c3e78f9703d();
    }

    queue = game[#"hash_1cf29b7666d960ed"];

    while(queue.head < queue.tail) {
      function_40854157004ff280(queue.queue[queue.head]);
      queue.queue[queue.head] = undefined;
      queue.head++;
      waitframes(var_436a89503965bf10);
    }

    function_40854157004ff280(999);
    level waittill(#"hash_f73e440e863b042c");
  }
}

function private function_6e9d3acd3c7882f3(var_6eafd5b000f8a5db) {
  if(!isDefined(game[#"hash_1cf29b7666d960ed"])) {
    game[#"hash_1cf29b7666d960ed"] = function_548d4c3e78f9703d();
  }

  queue = game[#"hash_1cf29b7666d960ed"];

  if(isint(queue.tail)) {
    queue.queue[queue.tail] = var_6eafd5b000f8a5db;
    queue.tail++;
  }
}

function private function_548d4c3e78f9703d() {
  return {
    #tail: 0, #head: 0, #queue: []
  };
}

function function_40854157004ff280(var_6eafd5b000f8a5db) {
  if(isDefined(var_6eafd5b000f8a5db)) {
    setomnvar(o "ui_codcaster_notification", var_6eafd5b000f8a5db);
  }
}

function function_ba4d0515f8c36de2(codcaster) {
  oobtype = 0;
  oobtime = 0;

  if(isDefined(self.oobtype)) {
    oobtype = self.oobtype;
  }

  if(isDefined(self.oobendtime)) {
    oobtime = self.oobendtime;
  }

  codcaster setclientomnvar("ui_out_of_bounds_type", oobtype);
  codcaster setclientomnvar("ui_out_of_bounds_countdown", oobtime);
}

function function_10020e8422e7f5f7(notificationid, clientnum, extradata) {
  assert(notificationid < 999, "<dev string:x24>");
  var_6eafd5b000f8a5db = notificationid;

  if(isDefined(clientnum)) {
    assert(clientnum < 998, "<dev string:x4b>");
    var_6eafd5b000f8a5db += (clientnum + 1) * 100 * 10;
  }

  if(isDefined(extradata)) {
    if(isnumber(extradata)) {
      assert(extradata < 4293, "<dev string:x6d>");
      var_6eafd5b000f8a5db += (extradata + 1) * 100 * 10 * 1000;
    } else {
      utility::error("codcaster notification extra data supports numbers only. Invalid extra data: " + extradata);
    }
  }

  return var_6eafd5b000f8a5db;
}

function function_b068a61a9ecf1f47() {
  level endon(#"game_ended");

  while(true) {
    waitframe();
    gamelengthseconds = int(floor(game_utility_mp::getgamelength() / 1000));
    setomnvar(o "ui_total_game_time", gamelengthseconds);
  }
}

function function_df0a55c77c9df04f(shouldpausetimer, discardtime) {
  if(getdvarint(@ "bg_esports_should_timeout") == 1 && level.gametype != "koth") {
    if(getdvarint(@ "bg_esports_is_in_timeout") == 0) {
      setDvar(@ "bg_esports_is_in_timeout", 1);
    }

    if(shouldpausetimer) {
      esportspausetimer(discardtime);
    }

    while(getdvarint(@ "bg_esports_should_timeout") == 1) {
      waitframe();
    }

    setDvar(@ "bg_esports_is_in_timeout", 0);
    return 5;
  }

  return -1;
}

function esportspausetimer(discardtime) {
  if(!level.var_17ebe57584c369c9) {
    level.var_17ebe57584c369c9 = 1;
    level.var_1f29a5f42a3ac296 = discardtime;
    gamelogic_mp::pausetimer();
  }
}

function esportsresumetimer() {
  if(level.var_17ebe57584c369c9) {
    level.var_17ebe57584c369c9 = 0;
    gamelogic_mp::resumetimer();
  }
}

function waitframes(var_86f1bc0a3dee1a54) {
  leftframes = var_86f1bc0a3dee1a54;

  while(leftframes > 0) {
    leftframes -= 1;
    waitframe();
  }
}

function function_3038b6eafc46c037(announcementid, team, clientnum, extradata) {
  announcementid += 100;

  if(isDefined(team)) {
    if(team == "axis") {
      announcementid += 100;
    } else if(team == "allies") {
      announcementid += 200;
    }
  }

  function_daf7fb7edb6acdbd(announcementid, clientnum, extradata);
}

function peeknext() {
  val = self.data[self.index];
  self.index++;
  return val;
}

function function_dc73e47345f148f3() {
  refereeinfo = spawnStruct();

  if(game["gameStateRestoreAlreadyUsed"]) {
    refereeinfo.enabled = 0;
    return;
  }

  var_327cd28e3cfe38ac = function_a20da59114cb2ec6();
  var_15533916f8e37c9e = spawnStruct();
  var_15533916f8e37c9e.data = var_327cd28e3cfe38ac;
  var_15533916f8e37c9e.index = 0;
  refereeinfo.enabled = var_15533916f8e37c9e peeknext();

  if(refereeinfo.enabled) {
    refereeinfo.gametime = var_15533916f8e37c9e peeknext();
    refereeinfo.team1score = var_15533916f8e37c9e peeknext();
    refereeinfo.var_3fb15af86e0419a5 = var_15533916f8e37c9e peeknext();
    refereeinfo.team1kills = var_15533916f8e37c9e peeknext();
    refereeinfo.team2score = var_15533916f8e37c9e peeknext();
    refereeinfo.var_83efbf121a15d016 = var_15533916f8e37c9e peeknext();
    refereeinfo.team2kills = var_15533916f8e37c9e peeknext();
    players = [];

    for(playerid = 0; playerid < 8; playerid++) {
      if(var_15533916f8e37c9e peeknext() == 0) {
        break;
      }

      players[playerid] = spawnStruct();
      players[playerid].identifier = var_15533916f8e37c9e peeknext();
      players[playerid].kills = var_15533916f8e37c9e peeknext();
      players[playerid].deaths = var_15533916f8e37c9e peeknext();
      players[playerid].killstreaksprogress = var_15533916f8e37c9e peeknext();
      players[playerid].scorestreaksprogress = var_15533916f8e37c9e peeknext();
      killstreaks = [];

      for(killstreakid = 0; killstreakid < 4; killstreakid++) {
        if(var_15533916f8e37c9e peeknext() == 0) {
          break;
        }

        killstreaks[killstreakid] = spawnStruct();
        killstreaks[killstreakid].reference = var_15533916f8e37c9e peeknext();
        killstreaks[killstreakid].earned = var_15533916f8e37c9e peeknext();
        killstreaks[killstreakid].used = var_15533916f8e37c9e peeknext();
      }

      players[playerid].killstreaks = killstreaks;
      players[playerid].fieldupgrade = spawnStruct();
      players[playerid].fieldupgrade.reference = var_15533916f8e37c9e peeknext();
      players[playerid].fieldupgrade.progress = var_15533916f8e37c9e peeknext();
    }

    refereeinfo.players = players;
  }

  return refereeinfo;
}

function function_c2c643e0ac6e6a6(timeToBeatTeam, timetobeat, timeToBeatOld) {
  setomnvar("ui_codcaster_left_time_to_beat", "allies" == timeToBeatTeam ? timetobeat : timeToBeatOld);
  setomnvar("ui_codcaster_right_time_to_beat", "axis" == timeToBeatTeam ? timetobeat : timeToBeatOld);
}

function function_eddb7bc4ce563395(statvalue, team) {
  assert(statvalue <= 1023);
  clamp(statvalue, 0, 1023);

  if(isDefined(team)) {
    return;
  }

  if(team == "allies") {
    foreach(player in level.players) {
      if(!isDefined(player) || player.team != "codcaster") {
        continue;
      }

      player setclientomnvar("ui_round_end_friendly_score", statvalue, 1);
    }

    return;
  }

  if(team == "axis") {
    foreach(player in level.players) {
      if(!isDefined(player) || player.team != "codcaster") {
        continue;
      }

      player setclientomnvar("ui_round_end_enemy_score", statvalue, 1);
    }
  }
}

function function_64859d45e0270ca8() {
  level endon(#"game_ended");
  self endon(#"disconnect");

  while(true) {
    waitframe();
    currentclientnum = self getspectatedplayerclientnum();
    var_e3df68eb4129a805 = self getentitynumber();

    if(var_e3df68eb4129a805 == currentclientnum) {
      self setclientomnvar("ui_br_bink_overlay_state", 0);
      continue;
    }

    if(self.lastclientnum != currentclientnum) {
      self.spectatedplayer = undefined;

      foreach(player in level.players) {
        playerclientnum = player getentitynumber();

        if(playerclientnum == currentclientnum) {
          self.spectatedplayer = player;
          self.lastclientnum = currentclientnum;
          break;
        }
      }
    }

    if(isDefined(self.spectatedplayer)) {
      var_704aa467e9f3760c = self.spectatedplayer getclientomnvar("ui_br_bink_overlay_state");

      if(var_704aa467e9f3760c == 6 || var_704aa467e9f3760c == 7) {
        self setclientomnvar("ui_br_bink_overlay_state", var_704aa467e9f3760c);
      } else {
        self setclientomnvar("ui_br_bink_overlay_state", 0);
      }

      continue;
    }

    self setclientomnvar("ui_br_bink_overlay_state", 0);
  }
}