/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gamescore.gsc
**************************************/

#using script_124cc8e9fbd972b9;
#using script_194f8050b4a6d3a1;
#using script_21a04df18edbd7c9;
#using script_353e34c229ca1589;
#using script_3c8ea7f78632414c;
#using script_49ad4836e54c2e6b;
#using script_49e4a4c208f44b76;
#using script_4f69ac46e7de953a;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_596b87215f1ff115;
#using script_734dce84c468439b;
#using script_7b1e082b2533e255;
#using script_96c87e3da36868b;
#using scripts\common\callbacks;
#using scripts\common\script;
#using scripts\common\telemetry_utils;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\challenges;
#using scripts\mp\damage;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\persistence;
#using scripts\mp\playerstats_interface;
#using scripts\mp\rank;
#using scripts\mp\weaponrank;

#namespace gamescore;

function gethighestscoringteam(instance) {
  highestscore = 0;
  highestteam = undefined;
  var_5ceab315837aa834 = 0;
  teams = [];

  if(level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) {
    if(isDefined(instance)) {
      teams = instance.teams;
    } else {
      foreach(instance in namespace_21da256f336c698f::function_1d3a8144ddb36029()) {
        if(isDefined(instance.winner)) {
          continue;
        }

        teams = arraycombine(teams, instance.teams);
      }
    }
  } else {
    teams = level.teamnamelist;
  }

  foreach(entry in teams) {
    teamscore = game["teamScores"][entry];

    if(!isDefined(highestteam) || teamscore > highestscore) {
      highestscore = teamscore;
      highestteam = entry;
      var_5ceab315837aa834 = 0;
      continue;
    }

    if(teamscore == highestscore) {
      var_5ceab315837aa834 = 1;
    }
  }

  if(var_5ceab315837aa834) {
    return "tie";
  }

  return highestteam;
}

function gethighestscore(ignoreteam) {
  highestscore = 0;
  highestteam = undefined;

  foreach(entry in level.teamnamelist) {
    if(entry == ignoreteam) {
      continue;
    }

    teamscore = game["teamScores"][entry];

    if(!isDefined(highestteam) || teamscore > highestscore) {
      highestscore = teamscore;
      highestteam = entry;
    }
  }

  return [highestteam, game["teamScores"][highestteam]];
}

function updateteamscoreplacements() {
  level notify(#"hash_b1a6604486308140");
  level endon(#"hash_b1a6604486308140");
  waittillframeend();
  teamssorted = tablesort(game["teamScores"], 1);
  currentscore = undefined;
  place = 0;

  foreach(team in teamssorted) {
    score = game["teamScores"][team];

    if(!isDefined(currentscore) || score < currentscore) {
      currentscore = score;
      place++;
    }

    game["teamPlacements"][team] = place;
  }
}

function getteamscoreplacements() {
  return game["teamPlacements"];
}

function compareteamscores(left, right) {
  return left.score > right.score;
}

function gethighestscoringplayer() {
  updateplacement();

  if(!level.placement["all"].size) {
    return;
  }

  return level.placement["all"][0];
}

function function_495db9d10bdbdfbb(targetrank) {
  if(!isDefined(level.placement["all"]) || level.placement["all"].size <= 0) {
    return false;
  }

  players = level.placement["all"];
  var_83bbd0c10b2798bf = 0;

  if(level.var_702ea1a2fc683e54) {
    playerkills = getplayerkills(self);

    foreach(other in players) {
      if(getplayerkills(other) > playerkills) {
        var_83bbd0c10b2798bf++;
      }
    }
  } else if(level.var_b9f5b44894d6b0f3) {
    playerscore = function_c4e9c0d93ad95905(self);

    foreach(other in players) {
      if(function_c4e9c0d93ad95905(other) > playerscore) {
        var_83bbd0c10b2798bf++;
      }
    }
  } else {
    playerscore = getplayerscore(self);

    foreach(other in players) {
      if(getplayerscore(other) > playerscore) {
        var_83bbd0c10b2798bf++;
      }
    }
  }

  return var_83bbd0c10b2798bf < targetrank;
}

function function_c5118def88a4bf90() {
  if(level.var_620407c02e27532a) {
    return level.var_620407c02e27532a;
  }

  var_246199732bf07d17 = function_7243d45b5d82f431(level.players, #objectivescore, 1);
  level.var_620407c02e27532a = var_246199732bf07d17[0];

  if(var_246199732bf07d17[1].objectivescore > 0) {
    level.var_f3b7fd0d1b9f700a = var_246199732bf07d17[1];
  }

  if(var_246199732bf07d17[2].objectivescore > 0) {
    level.var_96f53e2b6f96db91 = var_246199732bf07d17[2];
  }

  return level.var_620407c02e27532a;
}

function ishighestscoringplayertied() {
  if(level.placement["all"].size > 1) {
    firstscore = getplayerscore(level.placement["all"][0]);
    secondscore = getplayerscore(level.placement["all"][1]);
    return (firstscore == secondscore);
  }

  return false;
}

function getlosingplayers() {
  losingplayers = [];

  if(isDefined(level.var_29c1e82ec1325523)) {
    foreach(player in level.players) {
      if(![[level.var_29c1e82ec1325523]](player)) {
        losingplayers[losingplayers.size] = player;
      }
    }
  } else {
    updateplacement();
    players = level.placement["all"];

    foreach(player in players) {
      if(player == level.placement["all"][0]) {
        continue;
      }

      losingplayers[losingplayers.size] = player;
    }
  }

  return losingplayers;
}

function giveplayerscore(event, points, victim, objweapon, eventinfo) {
  if(level.gameended) {
    isvalidevent = 0;

    if(isarray(event)) {
      if(isnumber(level.gameendtime)) {
        if(event[1] <= level.gameendtime) {
          isvalidevent = 1;
          event = event[0];
        }
      }
    } else if(isDefined(event)) {
      isvalidevent = 1;
    }

    if(!isvalidevent) {
      return;
    }
  } else if(isarray(event)) {
    event = event[0];
  }

  if(level.ignorescoring) {
    var_bbbdde8daf7862 = 1;
    var_42c077b88db74a9c = isbrgamemode() && !flags::gameflag("prematch_done");

    if(var_42c077b88db74a9c) {
      var_bbbdde8daf7862 = 0;
    }

    if(var_bbbdde8daf7862) {
      return;
    }
  }

  if(!level.teambased && level.roundscorelimit > 1) {
    if(game_utility_mp::issimultaneouskillenabled()) {
      if(level.var_702ea1a2fc683e54) {
        if(self.pers["kills"] > level.roundscorelimit) {
          return;
        }
      } else if(level.var_b9f5b44894d6b0f3) {
        if(self.pers["extrascore5"] > level.roundscorelimit) {
          return;
        }
      } else if(self.pers["score"] >= level.roundscorelimit) {
        return;
      }
    } else {
      foreach(player in level.players) {
        if(level.var_702ea1a2fc683e54) {
          if(player.pers["kills"] > level.roundscorelimit) {
            return;
          }

          continue;
        }

        if(level.var_b9f5b44894d6b0f3) {
          if(player.pers["extrascore5"] > level.roundscorelimit) {
            return;
          }

          continue;
        }

        if(player.pers["score"] >= level.roundscorelimit) {
          return;
        }
      }
    }
  }

  player = self;

  if(isDefined(self.owner) && !isbot(self)) {
    player = self.owner;
  }

  if(!isPlayer(player)) {
    return;
  }

  originalpoints = points;

  if(isDefined(level.onplayerscore)) {
    points = [[level.onplayerscore]](event, player, points, victim, eventinfo);
  }

  if(points == 0) {
    return;
  }

  if(points > 0) {
    challenges::function_fd33e53ba9311bd4(player, points, event);
  }

  if(rank::function_3df8217e471be8f7(event)) {
    player.objectivescore = int(max(player.pers["objectivescore"] + points, 0));
    player.pers["objectivescore"] = player.objectivescore;

    if(level.gamemodebundle.var_ef398d9e813bb617) {
      self setplayerdata(level.var_6f9b00680ed002d8, "objectivescore", player.objectivescore);
    }
  }

  if(isDefined(level.sharedfuncs[#"gametype"][#"hash_ca3a60c41e2523bd"])) {
    player[[level.sharedfuncs[#"gametype"][#"hash_ca3a60c41e2523bd"]]](event, points);
  }

  player.pers["score"] = int(max(player.pers["score"] + points, 0));

  if(level.var_931ca47cc298f7af == #"display_score") {
    shouldpopup = 1;
    popuppoints = originalpoints;

    if(level.var_23730bd6be76cb84) {
      if(self.var_e111789bdf9bcbda.var_1478d6a5815e4bf5) {
        popuppoints += self.var_e111789bdf9bcbda.objectivekillpoints ?? 0;
      } else if(self.var_e111789bdf9bcbda.isobjectivekill && !self.var_e111789bdf9bcbda.var_6f5494110caa9950) {
        if(!isDefined(self.var_e111789bdf9bcbda.objectivekillpoints)) {
          self.var_e111789bdf9bcbda.objectivekillpoints = 0;
        }

        self.var_e111789bdf9bcbda.objectivekillpoints += originalpoints;
        self.var_e111789bdf9bcbda.var_6f5494110caa9950 = 1;
        shouldpopup = 0;
      }
    }

    if(shouldpopup) {
      player points::displayscoreeventpoints(popuppoints, event);
    }
  }

  player playerstats_interface::addtoplayerstat(int(originalpoints), "matchStats", "score");
  assert(isDefined(level.gamemodebundle.maxclientscore), "<dev string:x24>");
  maxscore = level.gamemodebundle.maxclientscore;

  if(isDefined(maxscore)) {
    var_a35b3876ed6e8741 = player.pers["score"];

    if(var_a35b3876ed6e8741 > maxscore) {
      player.pers["score"] = maxscore;
      var_a35b3876ed6e8741 = maxscore;
    }

    player.score = var_a35b3876ed6e8741;
  }

  if(!level.var_e1fd4528aac1d956 && level.gametypebundle.var_d7fdfcde8fad3fc4) {
    player challenges::function_dfbecfc4b862a692();
  }

  player persistence::statsetchild("round", "score", player.score);
  player gamelogic_mp::checkplayerscorelimitsoon();
  player thread gamelogic_mp::checkscorelimit();
  player script::bufferednotify("earned_score_buffered", points);
  telemetry_utils::function_af2d366f9522f76f("callback_player_score_event", {
    #points: points, #scoreevent: event, #player: player
  });
  player callback::callback(#"hash_d06b059fdd983fc3", {
    #objweapon: objweapon, #victim: victim, #points: points, #event: event
  });
  spm = player namespace_9d055687ffe7a8f4::function_8f71c8ffb480ebc3();
  player namespace_9f83e1fc3fb8a496::function_f98fbe3bbb2ed9f1("inStatSPM", 1, spm);
}

function setplayerscore(player, score) {
  if(!isnumber(score)) {
    assertmsg("<dev string:x59>" + score);
    return;
  }

  if(score == player.pers["score"]) {
    return;
  }

  if(score < 0) {
    return;
  }

  player.pers["score"] = score;
  player.score = score;
  player thread gamelogic_mp::checkscorelimit();
}

function getplayerscore(player = self) {
  return player.pers["score"];
}

function function_78736ecffb73080c(player = self) {
  return player.pers["objectivescore"];
}

function function_28debfd611d37dfb(player = self) {
  return player.pers["objTime"];
}

function private function_c4e9c0d93ad95905(player = self) {
  return player.pers["extrascore5"];
}

function private getplayerkills(player = self) {
  return player.pers["kills"];
}

function function_8a6aa766879b2b53(team) {
  sorted = [];

  if(level.teambased) {
    assert(team_utility::isgameplayteam(team));
    players = level.teamdata[team]["players"];
    sorted = arraysort(players, undefined, &sortbyscore);
  } else {
    players = level.players;

    if(level.var_702ea1a2fc683e54) {
      sorted = arraysort(players, undefined, &function_dce9f49cf9bffb7c);
    } else if(level.var_b9f5b44894d6b0f3) {
      sorted = arraysort(players, undefined, &function_cd8f871d531b23d9);
    } else {
      sorted = arraysort(players, undefined, &sortbyscore);
    }
  }

  return sorted;
}

function sortbyscore(lhs, rhs) {
  return getplayerscore(lhs) > getplayerscore(rhs);
}

function function_cd8f871d531b23d9(lhs, rhs) {
  return function_c4e9c0d93ad95905(lhs) > function_c4e9c0d93ad95905(rhs);
}

function function_dce9f49cf9bffb7c(lhs, rhs) {
  return getplayerkills(lhs) > getplayerkills(rhs);
}

function checkffascorejip() {
  if(!game_utility_mp::matchmakinggame()) {
    return;
  }

  if(level.nojip) {
    return;
  }

  if(level.roundscorelimit > 0) {
    scorepercentage = self.score / level.roundscorelimit * 100;

    if(scorepercentage > level.scorepercentagecutoff) {
      setnojipscore(1, 1);
      level.nojip = 1;
    }
  }
}

function updaterecentscoringpulse(team, score) {
  self notify("updateRecentScoringPulse_" + team);
  self endon("updateRecentScoringPulse_" + team);
  level endon(#"game_ended");

  if(!isDefined(level.var_de33dcc2866f7000)) {
    level.var_de33dcc2866f7000 = [];
  }

  if(!isDefined(level.var_de33dcc2866f7000[team])) {
    level.var_de33dcc2866f7000[team] = 0;
  }

  level.var_de33dcc2866f7000[team] += score;
  var_4a989d9cecc633 = level.gametypebundle.teamscorepulse.var_d359d585bb5db829;

  if(level.var_de33dcc2866f7000[team] >= var_4a989d9cecc633) {
    setomnvar("ui_pulse_" + team, 1);
  }

  timethreshold = level.gametypebundle.teamscorepulse.var_beee749509bc2318;
  wait timethreshold;
  level.var_de33dcc2866f7000[team] = 0;
  setomnvar("ui_pulse_" + team, 0);
}

function giveteamscoreforobjective(team, score, allowtie, scoreevent, skipdialog, var_b24ab0ef98745bd8) {
  if(game_utility_mp::cantiebysimultaneouskill()) {
    allowtie = 1;
  }

  if(!isDefined(allowtie)) {
    allowtie = 0;
  }

  if(level.gameended && !allowtie) {
    return;
  }

  if(level.ignorescoring) {
    return;
  }

  if(!team_utility::isgameplayteam(team)) {
    return;
  }

  if(level.dontendonscore && getteamscore(team) >= level.scorelimit) {
    return;
  }

  if(allowtie) {
    if(level.roundscorelimit > 1 && game["teamScores"][team] >= level.roundscorelimit) {
      return;
    }
  } else if(level.roundscorelimit > 1 && !level.dontendonscore) {
    foreach(entry in level.teamnamelist) {
      if(game["teamScores"][entry] >= level.roundscorelimit) {
        return;
      }
    }
  }

  pulseenabled = isDefined(level.gametypebundle.teamscorepulse) && level.gametypebundle.teamscorepulse.var_f53f83ff5ce80085;

  if(pulseenabled) {
    thread updaterecentscoringpulse(team, score);
  }

  setteamscore(team, getteamscore(team) + score, allowtie);
  level notify(#"update_team_score", team, getteamscore(team));

  if(isDefined(level.onteamscore)) {
    [[level.onteamscore]](team, getteamscore(team), scoreevent);
  }

  if(isDefined(var_b24ab0ef98745bd8)) {
    winningteam = var_b24ab0ef98745bd8;
  } else {
    winningteam = calculatewinningteam(allowtie);
  }

  if(!skipdialog) {
    playscorestatusdialog(winningteam, allowtie, level.waswinning);
  }

  if(winningteam != "none" && winningteam != "tie") {
    level.waswinning = winningteam;
    teamscore = getteamscore(winningteam);
    scorelimit = level.roundscorelimit;

    if(teamscore == 0 || scorelimit == 0) {
      return;
    }

    scorepercentage = teamscore / scorelimit * 100;

    if(!game_utility_mp::isroundbased() && isDefined(level.nojip) && !level.nojip) {
      if(!level.gametypebundle.var_dc9908e56ab8c95d && scorepercentage > level.scorepercentagecutoff) {
        setnojipscore(1, 1);
        level.nojip = 1;
      }
    }
  }

  if(isDefined(level.callbacks[#"hash_a37384ae9852bf80"]) || isDefined(level.callbacks[#"hash_a37384ae9852bf80"])) {
    var_ce192dd7023f4bc8 = {
      #winningteam: winningteam, #allowtie: allowtie, #teamscore: teamscore, #team: team
    };
    level callback::callback(#"hash_a37384ae9852bf80", var_ce192dd7023f4bc8);
  }
}

function function_5b307c617e2bdbb1(team, score, allowtie, scoreevent, skipdialog, var_b24ab0ef98745bd8) {
  if(game_utility_mp::cantiebysimultaneouskill()) {
    allowtie = 1;
  }

  if(!isDefined(allowtie)) {
    allowtie = 0;
  }

  if(level.gameended && !allowtie) {
    return;
  }

  if(level.ignorescoring) {
    return;
  }

  if(!team_utility::isgameplayteam(team)) {
    return;
  }

  if(level.dontendonscore && getteamscore(team) >= level.scorelimit) {
    return;
  }

  if(allowtie) {
    if(level.roundscorelimit > 1 && game["teamScores"][team] >= level.roundscorelimit) {
      return;
    }
  } else if(level.roundscorelimit > 1 && !level.dontendonscore) {
    foreach(entry in level.teamnamelist) {
      if(game["teamScores"][entry] >= level.roundscorelimit) {
        return;
      }
    }
  }

  pulseenabled = isDefined(level.gametypebundle.teamscorepulse) && level.gametypebundle.teamscorepulse.var_f53f83ff5ce80085;

  if(pulseenabled) {
    thread updaterecentscoringpulse(team, score * -1);
  }

  setteamscore(team, getteamscore(team) - score, allowtie);
  level notify(#"update_team_score", team, getteamscore(team));

  if(isDefined(level.onteamscore)) {
    [[level.onteamscore]](team, getteamscore(team), scoreevent);
  }

  if(isDefined(var_b24ab0ef98745bd8)) {
    winningteam = var_b24ab0ef98745bd8;
  } else {
    winningteam = calculatewinningteam(allowtie);
  }

  if(!skipdialog) {
    playscorestatusdialog(winningteam, allowtie, level.waswinning);
  }

  if(winningteam != "none" && winningteam != "tie") {
    level.waswinning = winningteam;
    teamscore = getteamscore(winningteam);
    scorelimit = level.roundscorelimit;

    if(teamscore == 0 || scorelimit == 0) {
      return;
    }

    scorepercentage = teamscore / scorelimit * 100;

    if(!game_utility_mp::isroundbased() && isDefined(level.nojip) && !level.nojip) {
      if(!level.gametypebundle.var_dc9908e56ab8c95d && scorepercentage > level.scorepercentagecutoff) {
        setnojipscore(1, 1);
        level.nojip = 1;
      }
    }
  }

  if(isDefined(level.callbacks[#"hash_a37384ae9852bf80"]) || isDefined(level.callbacks[#"hash_a37384ae9852bf80"])) {
    var_ce192dd7023f4bc8 = {
      #winningteam: winningteam, #allowtie: allowtie, #teamscore: teamscore, #team: team
    };
    level callback::callback(#"hash_a37384ae9852bf80", var_ce192dd7023f4bc8);
  }
}

function playscorestatusdialog(winningteam, allowtie, waswinning) {
  if(!level.splitscreen && winningteam != waswinning && gettime() - level.lastscorestatustime > 5000 && game_utility_mp::getscorelimit() != 1) {
    if(isDefined(level.delayleadtakendialog)) {
      level thread playleadtakendialog(allowtie);
      return;
    }

    if(winningteam == "none" && waswinning != "none") {
      foreach(team in level.teamnamelist) {
        dialog::leaderdialog(#"lead_tied", team, "status");
      }

      return;
    }

    level.lastscorestatustime = gettime();
    dialog::leaderdialog(#"lead_taken", winningteam, "status");

    if(waswinning != "none") {
      dialog::leaderdialog(#"lead_lost", waswinning, "status");
    }
  }
}

function playleadtakendialog(allowtie) {
  wait level.delayleadtakendialog;
  level.lastscorestatustime = gettime();
  winningteam = calculatewinningteam(allowtie);

  if(winningteam == "none" && level.waswinning != "none") {
    foreach(team in level.teamnamelist) {
      dialog::leaderdialog(#"lead_tied", team, "status");
    }

    return;
  }

  dialog::leaderdialog(#"lead_taken", winningteam, "status");

  foreach(entry in level.teamnamelist) {
    if(entry != winningteam) {
      dialog::leaderdialog(#"lead_lost", entry, "status");
    }
  }
}

function calculatewinningteam(allowtie) {
  assert(level.teambased == 1);
  teams_list = level.teamnamelist;

  if(!isDefined(level.waswinning)) {
    level.waswinning = "none";
  }

  winning_team = "none";
  winning_score = 0;

  if(level.waswinning != "none") {
    winning_team = level.waswinning;
    winning_score = game["teamScores"][level.waswinning];
  }

  var_e888c3fea5a7c9c1 = 1;

  foreach(teamname in teams_list) {
    if(teamname == level.waswinning) {
      continue;
    }

    if(game["teamScores"][teamname] > winning_score) {
      winning_team = teamname;
      winning_score = game["teamScores"][teamname];

      var_e888c3fea5a7c9c1 = 1;

      continue;
    }

    if(game["teamScores"][teamname] == winning_score) {
      var_e888c3fea5a7c9c1 += 1;

      winning_team = "none";
    }
  }

  return winning_team;
}

function setteamscore(team, teamscore, allowtie) {
  if(teamscore < 0) {
    teamscore = 0;
  }

  if(teamscore == game["teamScores"][team]) {
    return;
  }

  game["teamScores"][team] = teamscore;
  updateteamscore(team);

  if(!level.dontendonscore) {
    if(level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) {
      namespace_21da256f336c698f::function_eb2e61a6592cedf3(team, allowtie);
      return;
    }

    thread gamelogic_mp::roundend_checkscorelimit(team, allowtie);
  }
}

function updateteamscore(team) {
  assert(level.teambased);
  teamscore = 0;

  if(level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) {
    teamscore = game[#"hash_e7f85fbe659d562"].var_733eb07e89a1357c - game["roundsLost"][team];
  } else if(level.gametypebundle.scoringstrategy == #"teamscores" || level.gametypebundle.scoringstrategy == #"teamhealth") {
    teamscore = getteamscore(team);
  } else if(level.gametypebundle.scoringstrategy == #"roundswon") {
    teamscore = game["roundsWon"][team];
  } else {
    assert(0, "<dev string:x81>" + level.gametypebundle.scoringstrategy);
  }

  setteamscore(team, int(teamscore));
  level thread updateteamscoreplacements();
}

function updatetotalteamscore(team) {
  assert(level.teambased);

  if(!isDefined(game["totalScore"])) {
    game["totalScore"] = [];

    foreach(entry in level.teamnamelist) {
      game["totalScore"][entry] = 0;
    }
  }

  switch (level.gametypebundle.scoringstrategy) {
    case #"roundswon":
      game["teamScores"][team] = game["roundsWon"][team];
      break;
    case #"teamscores":
    case #"teamhealth":
      if(game_utility_mp::inovertime() && !level.var_b0149cef1f44aaed) {
        game["teamScores"][team] = game["preOvertimeScore"][team] + game["overtimeScore"][team] + game["teamScores"][team];
      } else if(game_utility_mp::resetscoreonroundstart()) {
        game["totalScore"][team] = game["totalScore"][team] + game["teamScores"][team];
        game["teamScores"][team] = game["totalScore"][team];
      }

      break;
    default:
      assertmsg("<dev string:xa0>" + level.gametypebundle.scoringstrategy);
      break;
  }

  if(level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) {
    game["teamScores"][team] = game[#"hash_e7f85fbe659d562"].var_733eb07e89a1357c - game["roundsLost"][team];
  }

  setteamscore(team, int(game["teamScores"][team]));
}

function updateovertimescore() {
  if(level.var_b0149cef1f44aaed) {
    return;
  }

  if(game["overtimeRoundsPlayed"] == 0) {
    if(!isDefined(game["preOvertimeScore"])) {
      game["preOvertimeScore"] = [];

      foreach(entry in level.teamnamelist) {
        game["preOvertimeScore"][entry] = 0;
      }
    }

    foreach(entry in level.teamnamelist) {
      game["preOvertimeScore"][entry] = game["teamScores"][entry] + game["totalScore"][entry];
    }
  }

  if(!isDefined(game["overtimeScore"])) {
    game["overtimeScore"] = [];

    foreach(entry in level.teamnamelist) {
      game["overtimeScore"][entry] = 0;
    }
  }

  foreach(entry in level.teamnamelist) {
    game["overtimeScore"][entry] = game["overtimeScore"][entry] + game["teamScores"][entry] - game["preOvertimeScore"][entry];
  }

  if(!game_utility_mp::iswinbytworulegametype()) {
    game["teamScores"][game["attackers"]] = 0;
    setteamscore(game["attackers"], 0);
    game["teamScores"][game["defenders"]] = 0;
    setteamscore(game["defenders"], 0);

    if(game_utility_mp::istimetobeatvalid() && game["timeToBeatTeam"] == game["attackers"]) {
      game["teamScores"][game["attackers"]] = game["timeToBeatScore"];
      updateteamscore(game["attackers"]);
      game["overtimeScore"][game["attackers"]] = game["overtimeScore"][game["attackers"]] - game["timeToBeatScore"];
    }

    if(game_utility_mp::istimetobeatvalid() && game["timeToBeatTeam"] == game["defenders"]) {
      game["teamScores"][game["defenders"]] = game["timeToBeatScore"];
      updateteamscore(game["defenders"]);
      game["overtimeScore"][game["defenders"]] = game["overtimeScore"][game["defenders"]] - game["timeToBeatScore"];
    }
  }
}

function getteamscore(team) {
  if(!isDefined(game["teamScores"][team])) {
    return 0;
  }

  return int(game["teamScores"][team]);
}

function function_c9e7a345331fe1c6(squad) {
  var_cb6d81aa6b6a315a = 0;

  foreach(player in squad.players) {
    var_cb6d81aa6b6a315a += getplayerscore(player);
  }

  return int(var_cb6d81aa6b6a315a);
}

function removedisconnectedplayerfromplacement() {
  if(!isDefined(level.placement["all"])) {
    return;
  }

  numplayers = level.placement["all"].size;
  found = 0;

  for(i = 0; i < numplayers; i++) {
    if(level.placement["all"][i] == self) {
      found = 1;
    }

    if(found) {
      level.placement["all"][i] = level.placement["all"][i + 1];
    }
  }

  if(!found) {
    return;
  }

  level.placement["all"][numplayers - 1] = undefined;
  assert(level.placement["<dev string:xbb>"].size == numplayers - 1);

  if(level.teambased) {
    var_20bfb65014b3e4a9 = game_utility_mp::function_cd6aa714027fb767(self.team);
    updateteamplacement(var_20bfb65014b3e4a9);
  }
}

function updateplacement(players, teams) {
  if(isDefined(level.placement["all"]) && isDefined(level.placementtime) && level.placementtime == gettime()) {
    return;
  }

  if(!isDefined(players)) {
    players = level.players;
  }

  if(!isDefined(teams)) {
    teams = level.teamnamelist;
  }

  placement = [];
  level.placementtime = gettime();

  if(isDefined(level.var_29c1e82ec1325523)) {
    return;
  }

  foreach(player in players) {
    if(isDefined(player.connectedpostgame)) {
      continue;
    }

    playerteam = player.pers["team"];

    if(playerteam == "spectator" || playerteam == "codcaster" || playerteam == "none") {
      continue;
    }

    if(isDefined(level.lastplayerwins)) {
      if(player == level.lastplayerwins) {
        player.lastplayerwins = 1;
      } else {
        player.lastplayerwins = 0;
      }
    }

    placement[placement.size] = player;
  }

  if(placement.size > 0) {
    if(isDefined(level.lastplayerwins)) {
      level.placement["all"] = function_7243d45b5d82f431(placement, #lastplayerwins, 1, #score, 1, #deaths, 0);
    } else if(level.var_702ea1a2fc683e54) {
      level.placement["all"] = function_7243d45b5d82f431(placement, #kills, 1, #deaths, 0);
    } else if(level.var_b9f5b44894d6b0f3) {
      level.placement["all"] = function_7243d45b5d82f431(placement, #extrascore5, 1, #deaths, 0);
    } else {
      level.placement["all"] = function_7243d45b5d82f431(placement, #score, 1, #deaths, 0);
    }
  } else {
    level.placement["all"] = [];
  }

  if(level.teambased) {
    updateteamplacement(teams);
  }
}

function function_ca38b93f32c7b685(player) {
  if(!isDefined(level.placement["all"])) {
    return -1;
  }

  for(i = 0; i < level.placement["all"].size; i++) {
    var_32329923d6e9bde4 = level.placement["all"][i];

    if(player == var_32329923d6e9bde4) {
      return (i + 1);
    }
  }

  return -1;
}

function updateteamplacement(teams) {
  assert(level.teambased);

  foreach(entry in teams) {
    level.placement[entry] = [];
  }

  foreach(player in level.placement["all"]) {
    if(!isDefined(player)) {
      continue;
    }

    team = player.pers["team"];
    level.placement[team][level.placement[team].size] = player;
  }
}

function processassist(killedplayer, objweapon, bonusmagnitude, damage) {
  if(isDefined(level.assists_disabled)) {
    return;
  }

  processassist_regularmp(killedplayer, objweapon, bonusmagnitude, damage);
}

function processassist_regularmp(killedplayer, objweapon, bonusmagnitude, damage) {
  self endon(#"disconnect");
  killedplayer endon(#"disconnect");

  if(isagent(self)) {
    return;
  }

  if(objweapon.basename == "white_phosphorus_proj_mp") {
    return;
  }

  if(!isDefined(bonusmagnitude)) {
    bonusmagnitude = 0;
  }

  eventtime = gettime();
  var_67a0ce58a8449913 = isagent(killedplayer);
  var_8cbc90174584ebb7 = isbot(killedplayer);
  var_ea59c9adbd586004 = isai(killedplayer);
  victimteam = undefined;

  if(var_67a0ce58a8449913) {
    victimteam = killedplayer.team;
  } else {
    victimteam = killedplayer.pers["team"];
  }

  victimorigin = killedplayer.origin;
  attackerdata = killedplayer.attackerdata[self.guid];
  var_94c8c18325092537 = {
    #var_475c778a68b2acec: attackerdata.attackerent.var_43e842120378ce83[killedplayer.guid], #var_797fc84e38cc569a: player::isplayerads()
  };
  assert(isDefined(attackerdata));
  var_3e5becaa3a32aa4d = attackerdata.var_2a11f150d0e7dca4 > 0;
  wait 0.05;
  script::waittillslowprocessallowed();
  var_1e074d485eb927a7 = self.pers["team"];

  if(!team_utility::isgameplayteam(var_1e074d485eb927a7)) {
    return;
  }

  if(var_1e074d485eb927a7 == victimteam && level.teambased) {
    return;
  }

  if(level.gamemodebundle.var_2fc669d4ccb1f63e) {
    if(!isDefined(self.var_9b5953146269e8f8)) {
      self.var_9b5953146269e8f8 = 0;
    }

    self.var_9b5953146269e8f8++;
    function_8bac4c78118c9526(var_8cbc90174584ebb7);
    thread points::doscoreevent(#"elimination_assist", objweapon, undefined, undefined, killedplayer);
    callback::callback(#"elimination_assist", {
      #victim: killedplayer, #attackerweaponobj: objweapon
    });
    thread challenges::function_3ef859e4837f4249(killedplayer, self, objweapon, undefined, var_94c8c18325092537);
    var_1006c9fba2931131 = weapon_utility::function_8097c50c526bd683(objweapon);
    namespace_9f83e1fc3fb8a496::function_3b8d40426c725ea0("weap_kills", var_1006c9fba2931131.basename, 3);
    var_32d1c90e1eab1420 = self.pers["weap_kills"][var_1006c9fba2931131.basename] ?? 0;
    var_a60d3cb94fdd6cdc = self.pers["weap_deaths"][var_1006c9fba2931131.basename] ?? 0;
    var_51f0666ba06c54c1 = var_32d1c90e1eab1420 / max(var_a60d3cb94fdd6cdc, 1);
    namespace_9f83e1fc3fb8a496::function_83a6a8db9fcbb065("weap_kdratio", var_1006c9fba2931131.basename, 3, var_51f0666ba06c54c1, 0);
    self.pers["telemetry"].eliminations++;
    thread gamelogic_mp::threadedsetweaponstatbyname(objweapon, 1, "eliminations", killedplayer);

    if(!self.pers["ignoreWeaponMatchBonus"] && (weapon::iscacprimaryweapon(objweapon) || weapon::iscacsecondaryweapon(objweapon))) {
      if(!isDefined(self.pers["weaponMatchBonusKills"])) {
        self.pers["weaponMatchBonusKills"] = 1;
      } else {
        self.pers["weaponMatchBonusKills"]++;
      }

      if(self.pers["weaponMatchBonusKills"] > weaponrank::getgametypekillspermatchmaximum()) {
        self.pers["ignoreWeaponMatchBonus"] = 1;
        self.pers["weaponMatchBonusKills"] = undefined;
        self.pers["killsPerWeapon"] = undefined;
      }
    }
  } else if(level.gamemodebundle.var_e8db2c40ab74d2e4) {
    if(level.gamemodebundle.var_137e949ff01c2fa2) {
      if(damage < level.gamemodebundle.var_e6bbecce83b2e9d7) {
        return;
      }

      if(damage < level.gamemodebundle.var_26d540835272ec44) {
        var_74f2e2f922a030e1 = level.gamemodebundle.var_26d540835272ec44;
      } else {
        var_74f2e2f922a030e1 = damage - damage % 10;
      }

      thread points::doscoreevent(#"assist", objweapon, var_74f2e2f922a030e1, undefined, killedplayer);
    } else {
      thread points::doscoreevent(#"assist", objweapon, undefined, undefined, killedplayer);
    }

    function_8bac4c78118c9526(var_8cbc90174584ebb7);
    thread challenges::function_3ef859e4837f4249(killedplayer, self, objweapon, undefined, var_94c8c18325092537);
  } else {
    pointsoverride = undefined;
    xpoverride = undefined;
    event = #"assist";

    if(!level.teambased) {
      event = #"assist_ffa";
    }

    points = rank::getscoreinfovalue(event);
    xp = rank::getscoreinfoxp(event);

    if(isDefined(points) && isDefined(xp)) {
      if(!level.teambased) {
        xpoverride = xp + xp * bonusmagnitude;
        pointsoverride = points + points * bonusmagnitude;
        thread points::doscoreevent(#"assist_ffa", objweapon, pointsoverride, xpoverride);
      } else {
        xpoverride = xp + xp * bonusmagnitude;
        pointsoverride = points + points * bonusmagnitude;
        thread points::doscoreevent([#"assist", eventtime], objweapon, pointsoverride, xpoverride);
      }

      callback::callback(#"hash_621398ae575f9a75", {
        #weaponobj: objweapon, #attacker: self
      });
    }

    if(isDefined(self.perks["specialty_killer_assistant"])) {
      if(!isDefined(self.perks["specialty_killstreak_to_scorestreak"])) {
        if(self.var_25d4504104dd20c9["assists"] == self.var_c9f6aba8d1d626a8) {
          if(!weapon::iskillstreakweapon(objweapon) && !weapon::issuperweapon(objweapon) && isDefined(self.perks["specialty_killer_assistant"])) {
            thread points::givestreakpointswithtext(#"assist_killer", objweapon, 1);
            thread points::doscoreevent(#"assist_killer", objweapon);
          }
        }
      } else if(!weapon::iskillstreakweapon(objweapon) && !weapon::issuperweapon(objweapon) && isDefined(self.perks["specialty_killer_assistant"])) {
        thread points::doscoreevent(#"assist_killer", objweapon);
      }

      self notify(#"assist_killer");
    }

    if(!var_67a0ce58a8449913) {
      function_8bac4c78118c9526(var_8cbc90174584ebb7);
      script::bufferednotify("assist_buffered", self.modifiers);
      additionalparams = undefined;

      if(!getdvarint(@ "hash_dda9d67c21b0f4b4", 0)) {
        additionalparams = [];
        additionalparams[#"attacked_before_downed"] = var_3e5becaa3a32aa4d;
      }

      thread challenges::function_3ef859e4837f4249(killedplayer, self, objweapon, additionalparams);
    }
  }

  var_e59bbecda0528f29 = 0;
  var_b1c4cd9e2ff15145 = 0;

  if(utility::issharedfuncdefined(#"game", #"hash_e9102cee294e5077")) {
    [var_e59bbecda0528f29, var_b1c4cd9e2ff15145] = utility::callsharedfunc(#"game", #"hash_e9102cee294e5077", killedplayer, killedplayer.laststandattacker);
  }

  if(var_e59bbecda0528f29 <= 0 && var_b1c4cd9e2ff15145 <= 0) {
    if(getdvarint(@ "hash_dda9d67c21b0f4b4", 0)) {
      if(isDefined(level.var_38896f7c8ea269da)) {
        self[[level.var_38896f7c8ea269da]]("assist", killedplayer);
      }
    } else if(isDefined(level.var_38896f7c8ea269da) && var_3e5becaa3a32aa4d) {
      self[[level.var_38896f7c8ea269da]]("assist", killedplayer);
    }
  }

  if(level.teambased) {
    nearplayers = utility::playersinsphere(self.origin, 300);

    foreach(player in nearplayers) {
      if(self.team != player.team || self == player) {
        continue;
      }

      if(!player::isreallyalive(player)) {
        continue;
      }

      self.modifiers["buddy_kill"] = 1;
      break;
    }
  }

  var_6c2c150894af98a9 = self getplayermovementstate();
  level callback::callback(#"hash_6c71d319dc089c27", {
    #var_6c2c150894af98a9: var_6c2c150894af98a9, #isprimary: weapon::isprimaryweapon(objweapon), #victim: killedplayer, #iskillstreak: weapon::iskillstreakweapon(objweapon), #objweapon: objweapon, #attacker: self, #event: #"hash_44cee0689be43248"});
}

function function_8bac4c78118c9526(var_8cbc90174584ebb7) {
  var_f583596cffdeda3d = self;

  if(!game_utility::function_245a95d184375f25()) {
    var_f583596cffdeda3d playerstats_interface::addtoplayerstat(1, "combatStats", "assists");
  }

  if(isDefined(var_f583596cffdeda3d.pers) && var_f583596cffdeda3d.pers["assists"] < 999) {
    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(var_f583596cffdeda3d))) {
      if(isDefined(var_f583596cffdeda3d.leaderboarddata["assists"])) {
        var_f583596cffdeda3d.leaderboarddata["assists"] = var_f583596cffdeda3d.leaderboarddata["assists"] + 1;
      }

      if(isDefined(level.leaderboardfunc["assists"])) {
        [[level.leaderboardfunc["assists"]]](var_f583596cffdeda3d, 1);
      }

      assert(isint(1) || isfloat(1), "<dev string:xbf>");

      if(isDefined(var_f583596cffdeda3d.pers["assists"])) {
        var_f583596cffdeda3d.pers["assists"] = var_f583596cffdeda3d.pers["assists"] + 1;
      }
    }

    if(var_8cbc90174584ebb7) {
      if(!isDefined(var_f583596cffdeda3d.pers["telemetry"].var_d9d66498ee21b40)) {
        var_f583596cffdeda3d.pers["telemetry"].var_d9d66498ee21b40 = 0;
      }

      var_f583596cffdeda3d.pers["telemetry"].var_d9d66498ee21b40++;
    }

    var_f583596cffdeda3d.assists = var_f583596cffdeda3d.pers["assists"];
    var_f583596cffdeda3d persistence::statsetchild("round", "assists", var_f583596cffdeda3d.assists, level.ignorekdrstats);
  }
}

function processshieldassist(killedplayer) {
  if(isDefined(level.assists_disabled)) {
    return;
  }

  processshieldassist_regularmp(killedplayer);
}

function processshieldassist_regularmp(killedplayer) {
  self endon(#"disconnect");
  killedplayer endon(#"disconnect");
  wait 0.05;
  script::waittillslowprocessallowed();

  if(!team_utility::isgameplayteam(self.pers["team"])) {
    return;
  }

  if(self.pers["team"] == killedplayer.pers["team"]) {
    return;
  }

  thread points::doscoreevent(#"shield_assist");

  if(!game_utility::function_245a95d184375f25()) {
    playerstats_interface::addtoplayerstat(1, "combatStats", "assists");
  }

  if(self.pers["assists"] < 998) {
    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
      if(isDefined(self.leaderboarddata["assists"])) {
        self.leaderboarddata["assists"] = self.leaderboarddata["assists"] + 1;
      }

      if(isDefined(level.leaderboardfunc["assists"])) {
        [[level.leaderboardfunc["assists"]]](self, 1);
      }

      assert(isint(1) || isfloat(1), "<dev string:xbf>");

      if(isDefined(self.pers["assists"])) {
        self.pers["assists"] = self.pers["assists"] + 1;
      }
    }

    self.assists = self.pers["assists"];
    persistence::statsetchild("round", "assists", self.assists, level.ignorekdrstats);
  }

  assistweapon = self getcurrentweapon();

  if(isDefined(killedplayer.attackerdata[self.guid])) {
    attackerdata = killedplayer.attackerdata[self.guid];

    if(isDefined(attackerdata.objweapon)) {
      assistweapon = attackerdata.objweapon;
    }
  }

  thread challenges::function_3ef859e4837f4249(killedplayer, self, assistweapon);

  if(isDefined(level.var_38896f7c8ea269da)) {
    self[[level.var_38896f7c8ea269da]]("assist");
  }
}

function initassisttrackers() {
  self notify(#"hash_524b32f68d901135");
  self.buffedbyplayers = [];
  self.debuffedbyplayers = [];
}

function trackdebuffassist(attacker, victim, weapon) {
  if(game_utility_mp::runleanthreadmode()) {
    return;
  }

  assert(isDefined(victim.debuffedbyplayers), "<dev string:xe5>");

  if(!isDefined(victim.debuffedbyplayers[weapon])) {
    victim.debuffedbyplayers[weapon] = [];
  }

  if(!isDefined(victim.debuffedbyplayers[weapon][attacker getentitynumber()])) {
    victim.debuffedbyplayers[weapon][attacker getentitynumber()] = 0;
  }

  victim.debuffedbyplayers[weapon][attacker getentitynumber()]++;
}

function untrackdebuffassist(attacker, victim, weapon) {
  if(game_utility_mp::runleanthreadmode()) {
    return;
  }

  assert(isDefined(victim.debuffedbyplayers), "<dev string:x12d>");

  if(isDefined(attacker)) {
    if(isDefined(victim.debuffedbyplayers[weapon][attacker getentitynumber()])) {
      victim.debuffedbyplayers[weapon][attacker getentitynumber()]--;
      assert(victim.debuffedbyplayers[weapon][attacker getentitynumber()] >= 0, "<dev string:x177>");
      canremove = 1;

      foreach(value in victim.debuffedbyplayers[weapon]) {
        if(value > 0) {
          canremove = 0;
          break;
        }
      }

      if(canremove && isDefined(weapon) && isDefined(victim.debuffedbyplayers)) {
        victim.debuffedbyplayers[weapon] = undefined;
      }

      return;
    }

    assertmsg("<dev string:x177>");
  }
}

function trackdebuffassistfortime(attacker, victim, weapon, duration) {
  if(game_utility_mp::runleanthreadmode()) {
    return;
  }

  victim endon(#"hash_524b32f68d901135");
  victim endon(#"disconnect");
  attacker endon(#"disconnect");
  level endon(#"game_ended");
  trackdebuffassist(attacker, victim, weapon);
  wait duration;
  untrackdebuffassist(attacker, victim, weapon);
}

function isdebuffedbyweapon(victim, weapon) {
  if(game_utility_mp::runleanthreadmode()) {
    return false;
  }

  assert(isDefined(victim.debuffedbyplayers), "<dev string:x1b5>");

  if(isDefined(victim.debuffedbyplayers[weapon])) {
    foreach(playerentitynumber, var_fb6e68fdd881f58f in victim.debuffedbyplayers[weapon]) {
      if(var_fb6e68fdd881f58f <= 0) {
        continue;
      }

      if(!isDefined(level.playersbyentitynumber[playerentitynumber])) {
        continue;
      }

      return true;
    }
  }

  return false;
}

function isdebuffedbyweaponandplayer(attacker, victim, weapon) {
  if(game_utility_mp::runleanthreadmode()) {
    return false;
  }

  assert(isDefined(victim.debuffedbyplayers), "<dev string:x1fe>");

  if(!isDefined(victim.debuffedbyplayers[weapon])) {
    return false;
  }

  if(!isDefined(victim.debuffedbyplayers[weapon][attacker getentitynumber()])) {
    return false;
  }

  if(victim.debuffedbyplayers[weapon][attacker getentitynumber()] <= 0) {
    return false;
  }

  return true;
}

function getdebuffattackersbyweapon(victim, weapon) {
  if(game_utility_mp::runleanthreadmode()) {
    return;
  }

  assert(isDefined(victim.debuffedbyplayers), "<dev string:x250>");
  var_4d3b2e72dbd09108 = [];

  if(isPlayer(victim)) {
    if(isDefined(victim.debuffedbyplayers[weapon])) {
      foreach(playerentitynumber, var_fb6e68fdd881f58f in victim.debuffedbyplayers[weapon]) {
        if(var_fb6e68fdd881f58f <= 0) {
          continue;
        }

        if(!isDefined(level.playersbyentitynumber[playerentitynumber])) {
          continue;
        }

        var_4d3b2e72dbd09108[var_4d3b2e72dbd09108.size] = level.playersbyentitynumber[playerentitynumber];
      }
    }
  }

  return var_4d3b2e72dbd09108;
}

function trackbuffassist(player, teammate, weapon) {
  if(game_utility_mp::runleanthreadmode()) {
    return;
  }

  assert(isDefined(teammate.buffedbyplayers), "<dev string:x2a1>");

  if(player != teammate) {
    if(!isDefined(teammate.buffedbyplayers[weapon])) {
      teammate.buffedbyplayers[weapon] = [];
    }

    if(!isDefined(teammate.buffedbyplayers[weapon][player getentitynumber()])) {
      teammate.buffedbyplayers[weapon][player getentitynumber()] = 0;
    }

    teammate.buffedbyplayers[weapon][player getentitynumber()]++;
  }
}

function untrackbuffassist(player, teammate, weapon) {
  if(game_utility_mp::runleanthreadmode()) {
    return;
  }

  assert(isDefined(teammate.buffedbyplayers), "<dev string:x2e7>");

  if(isDefined(teammate)) {
    if(isDefined(teammate.buffedbyplayers[weapon][player getentitynumber()])) {
      teammate.buffedbyplayers[weapon][player getentitynumber()]--;
      assert(teammate.buffedbyplayers[weapon][player getentitynumber()] >= 0, "<dev string:x32f>");
      return;
    }

    assert(teammate.buffedbyplayers[weapon][player getentitynumber()] >= 0, "<dev string:x32f>");
  }
}

function trackbuffassistfortime(player, teammate, weapon, duration) {
  if(game_utility_mp::runleanthreadmode()) {
    return;
  }

  teammate endon(#"hash_524b32f68d901135");
  teammate endon(#"disconnect");
  player endon(#"disconnect");
  level endon(#"game_ended");
  trackbuffassist(player, teammate, weapon);
  wait duration;
  untrackbuffassist(player, teammate, weapon);
}

function awardbuffdebuffassists(attacker, victim) {
  if(game_utility_mp::runleanthreadmode()) {
    return;
  }

  pendingassists = [];
  assert(isDefined(victim.debuffedbyplayers), "<dev string:x369>");

  foreach(weaponlist in victim.debuffedbyplayers) {
    foreach(playerentitynumber, var_fb6e68fdd881f58f in weaponlist) {
      if(var_fb6e68fdd881f58f <= 0) {
        continue;
      }

      player = level.playersbyentitynumber[playerentitynumber];

      if(isDefined(player) && player.team != "spectator" && player.team != "codcaster" && player player_utility::isenemy(victim)) {
        index = player.guid;

        if(!isDefined(pendingassists[index])) {
          pendingassists[index] = player;
        }
      }
    }
  }

  assert(isDefined(attacker.buffedbyplayers), "<dev string:x3b5>");

  foreach(weaponlist in attacker.buffedbyplayers) {
    foreach(playerentitynumber, buffcount in weaponlist) {
      if(buffcount <= 0) {
        continue;
      }

      player = level.playersbyentitynumber[playerentitynumber];

      if(isDefined(player) && player.team != "spectator" && player.team != "codcaster" && player player_utility::isenemy(victim)) {
        index = player.guid;

        if(!isDefined(pendingassists[index])) {
          pendingassists[index] = player;
        }
      }
    }
  }

  foreach(index, player in pendingassists) {
    if(!(isDefined(victim.attackerdata) && isDefined(victim.attackerdata[player.guid]))) {
      damage::addattacker(victim, player, undefined, nullweapon(), 0, undefined, undefined, "none", undefined, "MOD_UNKNOWN");
    }
  }
}

function function_6260e53553c84dbf(victim, var_380e1341c05f576b) {
  attacker = self;

  if(isDefined(attacker.team)) {
    teamplayers = "alivePlayers";

    if(getdvarint(@ "hash_c74a54cb044e2e9a", 1)) {
      teamplayers = "players";
    }

    attackersquad = teams::getteamdata(attacker.team, teamplayers);

    if(isDefined(var_380e1341c05f576b)) {
      if(!isarray(var_380e1341c05f576b)) {
        var_380e1341c05f576b = [var_380e1341c05f576b];
      }

      if(getdvarint(@ "hash_dda9d67c21b0f4b4", 0)) {
        attackersquad = arrayremove(attackersquad, var_380e1341c05f576b);
      } else {
        var_4ba378561e12db52 = [];

        foreach(var_30fcb423957c4d9a in var_380e1341c05f576b) {
          if(isDefined(var_30fcb423957c4d9a.guid)) {
            attackerdata = victim.attackerdata[var_30fcb423957c4d9a.guid];

            if(attackerdata.var_2a11f150d0e7dca4 > 0) {
              var_4ba378561e12db52[var_4ba378561e12db52.size] = var_30fcb423957c4d9a;
            }
          }
        }

        attackersquad = arrayremove(attackersquad, var_4ba378561e12db52);
      }
    }

    foreach(squadmate in attackersquad) {
      if(squadmate rejoin_utility::function_e421863f0f4de34() && level.var_d07d9cc2df831431) {
        continue;
      }

      squadmate function_95bd35d2bd07d736(attacker, victim);
    }
  }
}

function function_95bd35d2bd07d736(attacker, victim, team) {
  var_6b51ffd26be91dd7 = self;

  if(var_6b51ffd26be91dd7 != attacker) {
    if(isDefined(team) && var_6b51ffd26be91dd7.team != team) {
      return;
    }

    var_6b51ffd26be91dd7 thread challenges::function_42d341f05ad740f7(victim, var_6b51ffd26be91dd7, attacker);

    if(isDefined(level.var_38896f7c8ea269da)) {
      var_6b51ffd26be91dd7[[level.var_38896f7c8ea269da]]("unassisted", victim);
    }
  }
}