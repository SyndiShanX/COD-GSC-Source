/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_96c87e3da36868b.gsc
*********************************************/

#using script_194f8050b4a6d3a1;
#using script_353e34c229ca1589;
#using script_405f357b051e0bc8;
#using script_49ad4836e54c2e6b;
#using script_49e4a4c208f44b76;
#using script_596b87215f1ff115;
#using script_60e83c26eb0cc317;
#using scripts\common\callbacks;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\gamescore;
#using scripts\mp\spectating;

#namespace namespace_21da256f336c698f;

function initialize() {
  flags::levelflaginit("gaminstanceDataSet", 0);
  level.var_37f76e0d23d783e4 = getdvarint(@ "hash_9a5ef3002dc6cd74", 0) == 1;

  if(!level.var_37f76e0d23d783e4) {
    return;
  }

  join_team_aggregator::registeronplayerjointeamcallback(&onplayerjoinedteam);
  callback::add(#"register_team_data", &function_44627a4291f7af8d);

  if(!isDefined(game[#"hash_1416f96bd943bf3c"])) {
    var_e47c1e39ba32f717 = spawnStruct();
    game[#"hash_1416f96bd943bf3c"] = var_e47c1e39ba32f717;
  }

  var_e47c1e39ba32f717 = game[#"hash_1416f96bd943bf3c"];
  var_e47c1e39ba32f717.instancedata = [];
  var_e47c1e39ba32f717.var_d902799e0338c9b8 = [];
  var_e47c1e39ba32f717.var_dbae5446cc6c991 = [];
  var_e47c1e39ba32f717.attackerteams = [];
  var_e47c1e39ba32f717.var_22318124889c3a45 = [];
  var_e47c1e39ba32f717.var_48b1210015962d20 = [];

  if(!isDefined(game["roundsPlayedWithLoadouts"])) {
    game["roundsPlayedWithLoadouts"] = 0;
    return;
  }

  game["roundsPlayedWithLoadouts"]++;
}

function function_44627a4291f7af8d(params) {
  var_e47c1e39ba32f717 = game[#"hash_1416f96bd943bf3c"];
  function_20f2b05bfee06390();
  var_4cf458cfd1b92eb8 = namespace_6c750c29e7368686::function_db7cbb7031a478b4();

  foreach(currentinstance, teams in game[#"hash_e7f85fbe659d562"].var_b99b72e4184d03bd[var_4cf458cfd1b92eb8]) {
    if(!isDefined(var_e47c1e39ba32f717.instancedata[currentinstance])) {
      var_e47c1e39ba32f717.instancedata[currentinstance] = spawnStruct();
    }

    var_e47c1e39ba32f717.instancedata[currentinstance].id = currentinstance;
    var_e47c1e39ba32f717.instancedata[currentinstance].teams = [];
    var_e47c1e39ba32f717.instancedata[currentinstance].teamswithplayers = [];
    var_e47c1e39ba32f717.instancedata[currentinstance].winner = undefined;
    var_e47c1e39ba32f717.instancedata[currentinstance].endreason = undefined;
    var_e47c1e39ba32f717.instancedata[currentinstance].state = "playing";
    var_e47c1e39ba32f717.var_48b1210015962d20[var_e47c1e39ba32f717.var_48b1210015962d20.size] = game[#"hash_e7f85fbe659d562"].var_2839de8289c4150e[var_4cf458cfd1b92eb8][currentinstance];

    foreach(team in teams) {
      var_e47c1e39ba32f717.instancedata[currentinstance].teams[var_e47c1e39ba32f717.instancedata[currentinstance].teams.size] = team;
      var_e47c1e39ba32f717.var_d902799e0338c9b8[team] = currentinstance;
      switchedsides = game["switchedsides"] ? 1 : 0;
      relativeteam = var_e47c1e39ba32f717.instancedata[currentinstance].teams.size % 2 == switchedsides ? "defenders" : "attackers";
      var_e47c1e39ba32f717.var_dbae5446cc6c991[team] = relativeteam;

      if(relativeteam == "attackers") {
        var_e47c1e39ba32f717.instancedata[currentinstance].attackers = team;
        var_e47c1e39ba32f717.attackerteams[var_e47c1e39ba32f717.attackerteams.size] = team;
        continue;
      }

      var_e47c1e39ba32f717.instancedata[currentinstance].defenders = team;
      var_e47c1e39ba32f717.var_22318124889c3a45[var_e47c1e39ba32f717.var_22318124889c3a45.size] = team;
    }
  }

  flags::levelflagset("gaminstanceDataSet");

  level thread function_cc40ed56a71295b3();
  level thread function_46b75adffc1481c1();
}

function onplayerjoinedteam(player) {
  if(!team_utility::isgameplayteam(player.team)) {
    return;
  }

  player.instanceid = function_48809435535d9dec(player.team);

  if(!game["eliminated"][player.team]) {
    enemyteam = team_utility::getotherteam(player.team);
  }

  player.var_3d082e06b9339948 = enemyteam ?? "none";
}

function is_enabled() {
  if(!isDefined(level.var_37f76e0d23d783e4)) {
    level.var_37f76e0d23d783e4 = getdvarint(@ "hash_9a5ef3002dc6cd74", 0) == 1;
  }

  return level.var_37f76e0d23d783e4;
}

function function_1d3a8144ddb36029() {
  return game[#"hash_1416f96bd943bf3c"].instancedata;
}

function function_48809435535d9dec(team) {
  return game[#"hash_1416f96bd943bf3c"].var_d902799e0338c9b8[team];
}

function function_d0272ccf0c914931(instanceid) {
  return game[#"hash_1416f96bd943bf3c"].instancedata[instanceid].teams;
}

function function_ba7d3c5c3b78a1b4(instanceid) {
  currentroundindex = namespace_6c750c29e7368686::function_db7cbb7031a478b4();
  return game[#"hash_e7f85fbe659d562"].var_2839de8289c4150e[currentroundindex][instanceid];
}

function function_8e1d2ce10637b93f(testteam, aliveonly = 0) {
  enemyteam = team_utility::getotherteam(testteam);

  if(aliveonly) {
    return teams::getteamdata(enemyteam, "alivePlayers");
  }

  return teams::getteamdata(enemyteam, "players");
}

function function_d970ee453f456e5(instanceid) {
  instancedata = game[#"hash_1416f96bd943bf3c"].instancedata[instanceid];
  assert(isDefined(instancedata));
  players = [];

  foreach(team in instancedata.teams) {
    players = arraycombine(players, teams::getteamdata(team, "players"));
  }

  return players;
}

function function_e934bda31466d491() {
  return game[#"hash_1416f96bd943bf3c"].attackerteams;
}

function function_46849ab004145bad() {
  return game[#"hash_1416f96bd943bf3c"].var_22318124889c3a45;
}

function function_bd5cb26c9c042b9b(instance_id) {
  return game[#"hash_1416f96bd943bf3c"].instancedata[instance_id].attackers;
}

function function_9119a2a65201ef8f(instance_id) {
  return game[#"hash_1416f96bd943bf3c"].instancedata[instance_id].defenders;
}

function function_332ac4c4192d950a() {
  return game[#"hash_1416f96bd943bf3c"].var_48b1210015962d20;
}

function function_33e89da81bb07592(instanceid) {
  game[#"hash_1416f96bd943bf3c"].instancedata[instanceid].completed = 1;
  spectating::updatespectatesettings(instanceid);
}

function function_f0d5c9bf7a35bc2a(instanceid) {
  return istrue(game[#"hash_1416f96bd943bf3c"].instancedata[instanceid].completed);
}

function function_22af978e6bfea368() {
  foreach(instance in game[#"hash_1416f96bd943bf3c"].instancedata) {
    if(!isDefined(instance.winner)) {
      return false;
    }
  }

  return true;
}

function function_472f835355b3cd1c() {
  return game["roundsPlayedWithLoadouts"] % level.loadoutchangeround == 0;
}

function function_2c23a0e05668ac9d() {
  foreach(instance in game[#"hash_1416f96bd943bf3c"].instancedata) {
    var_40f76c803ba16907 = 0;

    foreach(team in instance.teams) {
      if(game["eliminated"][team]) {
        var_40f76c803ba16907 = 1;
        break;
      }
    }

    if(!var_40f76c803ba16907) {
      return false;
    }
  }

  game["roundsPlayedWithLoadouts"] = -1;
  return true;
}

function function_3533973071fd9c29(instanceid) {
  return game[#"hash_1416f96bd943bf3c"].instancedata[instanceid].state;
}

function function_9bd2b9c1b60d6a0d(state, instanceid) {
  game[#"hash_1416f96bd943bf3c"].instancedata[instanceid].state = state;
}

function function_65b79de0e13026ab(instanceid) {
  return game[#"hash_1416f96bd943bf3c"].instancedata[instanceid].teamswithplayers;
}

function function_eb2e61a6592cedf3(team, allowtie) {
  instance = game[#"hash_1416f96bd943bf3c"].var_d902799e0338c9b8[team];
  assert(isDefined(instance));
  instancedata = game[#"hash_1416f96bd943bf3c"].instancedata[instance];
  assert(isDefined(instancedata));
  function_1934f293a39cf093(team);
  scorelimittext = "score_limit_reached";

  if(isDefined(level.var_28acb43c77eacf08)) {
    scorelimittext = level.var_28acb43c77eacf08;
  }

  if(allowtie) {
    level notify("roundEnd_CheckScoreLimit_" + instance);
    level endon("roundEnd_CheckScoreLimit_" + instance);
    waitframe();
  }

  if(level.roundscorelimit > 0) {
    var_38a598c9ed7fae70 = [];

    foreach(entry in instancedata.teams) {
      if(game["teamScores"][entry] >= level.roundscorelimit) {
        var_38a598c9ed7fae70[var_38a598c9ed7fae70.size] = entry;
      }
    }

    if(var_38a598c9ed7fae70.size > 0) {
      if(var_38a598c9ed7fae70.size > 1) {
        highestscore = 0;
        highestteam = undefined;
        var_5ceab315837aa834 = 0;

        foreach(entry in var_38a598c9ed7fae70) {
          teamscore = game["teamScores"][entry];

          if(!isDefined(highestteam)) {
            highestscore = teamscore;
            highestteam = entry;
            var_5ceab315837aa834 = 0;
            continue;
          }

          if(teamscore > highestscore) {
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
          function_3979f6a43aa329b(instance, "tie", game["end_reason"][scorelimittext]);
        } else {
          function_3979f6a43aa329b(instance, highestteam, game["end_reason"][scorelimittext]);
        }

        return;
      }

      function_3979f6a43aa329b(instance, var_38a598c9ed7fae70[0], game["end_reason"][scorelimittext]);
    }
  }
}

function function_1934f293a39cf093(team) {
  assert(isDefined(team));

  if(level.roundscorelimit <= 0 || level.objectivebased) {
    return;
  }

  if(level.scorelimitoverride) {
    return;
  }

  if(!level.teambased) {
    return;
  }

  shouldnotify = 0;

  if(isDefined(level.var_d26b0e3f803ec32f)) {
    shouldnotify = [[level.var_d26b0e3f803ec32f]](team);
  } else if(game_utility::gettimepassed() > 45000) {
    shouldnotify = gamelogic_mp::estimatedtimetillscorelimit(team) < 0.5;
  }

  instance = game[#"hash_1416f96bd943bf3c"].var_d902799e0338c9b8[team];
  instancedata = game[#"hash_1416f96bd943bf3c"].instancedata[instance];

  if(!isDefined(instancedata.playedmatchendingsoon)) {
    instancedata.playedmatchendingsoon = 0;
  }

  if(!isDefined(instancedata.didhalfscorevoboost)) {
    instancedata.didhalfscorevoboost = 0;
  }

  if(!instancedata.playedmatchendingsoon && shouldnotify) {
    instancedata.playedmatchendingsoon = 1;
    level notify(#"match_ending_soon", "score");
  }

  if(!level.playedmatchendingsoon && !canplayhalfwayvo(team)) {
    if(getteamscore(team) >= int(level.scorelimit * level.currentround - level.scorelimit / 2)) {
      dialog::leaderdialog(#"halfway_friendly_score", team, "status");
      level callback::callback(#"music_event", {
        #team: team, #event_type: #"midpoint"});
      enemyteam = team_utility::getotherteam(team);
      dialog::leaderdialog(#"halfway_enemy_score", enemyteam, "status");
      level.didhalfscorevoboost = 1;
    }
  }
}

function canplayhalfwayvo(team) {
  instance = game[#"hash_1416f96bd943bf3c"].var_d902799e0338c9b8[team];
  instancedata = game[#"hash_1416f96bd943bf3c"].instancedata[instance];

  if(!isDefined(instancedata.didhalfscorevoboost)) {
    instancedata.didhalfscorevoboost = 0;
  }

  if(instancedata.didhalfscorevoboost) {
    return 0;
  }

  return level.gametypebundle.var_638603c9f126398e;
}

function function_3979f6a43aa329b(instance, winner, endreason) {
  if(isDefined(instance.winner)) {
    return;
  }

  instance.winner = winner;
  instance.endreason = endreason;
  level thread gamelogic_mp::endgame(winner, endreason, undefined, undefined, undefined, instance);
}

function updategameevents(var_a2a9e9f59179c88b) {
  var_a2a9e9f59179c88b = 1;

  foreach(instance in game[#"hash_1416f96bd943bf3c"].instancedata) {
    if(instance.completed) {
      continue;
    }

    var_fab64ccfab4ae403 = function_d970ee453f456e5(instance.id);
    var_5a675fd60cf44fab = function_d0272ccf0c914931(instance.id);
    instance.teamswithplayers = [];

    foreach(team in var_5a675fd60cf44fab) {
      teamcount = teams::getteamdata(team, "teamCount");

      if(teamcount && !game["eliminated"][team]) {
        instance.teamswithplayers[instance.teamswithplayers.size] = team;
      }
    }

    if(flags::gameflag("prematch_done")) {
      if(instance.state == "playing" && instance.teamswithplayers.size == 1) {
        function_3979f6a43aa329b(instance, "bye_round", game["end_reason"]["advance_to_next_round"]);
        continue;
      }
    }

    if(instance.teamswithplayers.size == 1 && (level.br_debugsolotest || !isbrgamemode() && !isdmzgamemode()) && !level.var_edec83ec6da8ff87) {
      continue;
    }

    if(!game_utility_mp::getgametypenumlives() && !game_utility_mp::ismutationgamemode() && !level.disablespawning) {
      continue;
    }

    if(!game_utility_mp::gamehasstarted()) {
      continue;
    }

    if(level.ingraceperiod && !isDefined(level.overrideingraceperiod)) {
      continue;
    }

    if(level.teambased) {
      livescount = [];

      foreach(entry in var_5a675fd60cf44fab) {
        livescount[entry] = 0;
      }

      var_ee1c174ea76190d2 = [];

      foreach(player in var_fab64ccfab4ae403) {
        if(isbot(player) && !player.hasspawned) {
          var_ee1c174ea76190d2[player.team] = 1;
        }

        if(!player.hasspawned || player.team == "spectator" || player.team == "codcaster" || player.team == "free") {
          continue;
        }

        livescount[player.team] += player.pers["lives"];
      }

      if(level.disablespawning) {
        foreach(entry in var_5a675fd60cf44fab) {
          livescount[entry] = 0;
        }
      }

      hasalivecount = 0;
      teamsalive = var_5a675fd60cf44fab.size;

      foreach(entry in var_5a675fd60cf44fab) {
        if(teams::getteamdata(entry, "aliveCount")) {
          hasalivecount = 1;
          break;
        }

        teamsalive--;
      }

      haslivescount = 0;

      foreach(count in livescount) {
        if(count) {
          haslivescount = 1;
          break;
        }
      }

      if(!hasalivecount && !haslivescount) {
        if(level.postgameexfil && level.gameended) {
          level notify(#"hash_f0907ae54d01c4aa");
        }

        if(level.nukeinfo.incoming) {
          continue;
        }

        [[level.ondeadevent]]("all", instance);
        continue;
      }

      foreach(entry in var_5a675fd60cf44fab) {
        if(!teams::getteamdata(entry, "aliveCount") && !livescount[entry]) {
          if(level.var_edec83ec6da8ff87) {
            if(teamsalive > 0) {
              continue;
            }
          }

          if(var_ee1c174ea76190d2[entry]) {
            continue;
          }

          if(level.postgameexfil && level.gameended) {
            level notify(#"hash_f0907ae54d01c4aa");
          }

          if(!level.skipondeadevent) {
            if(level.nukeinfo.incoming) {
              continue;
            }

            [[level.ondeadevent]](entry, instance);
          }
        }
      }

      foreach(entry in var_5a675fd60cf44fab) {
        var_ebfcf7b2dc2973a0 = teams::getteamdata(entry, "aliveCount");

        if(var_ebfcf7b2dc2973a0 == 1 || var_ebfcf7b2dc2973a0 == 2 || game_utility_mp::getbasegametype() == "control") {
          teammatelives = 0;
          players = teams::getteamdata(entry, "players");
          aliveplayers = [];

          foreach(player in players) {
            if(!isalive(player)) {
              teammatelives += player.pers["lives"];
              continue;
            }

            aliveplayers[aliveplayers.size] = player;
          }

          if(var_ebfcf7b2dc2973a0 != 1) {
            teams::setteamdata(entry, "oneLeft", 0);
          }

          var_c14b7e0b2afb198a = 0;
          var_79fefc8c98a60f55 = game_utility_mp::getbasegametype();

          if(var_79fefc8c98a60f55 == "control") {
            livescount = teams::getteamdata(entry, "livesCount");
            alivecount = teams::getteamdata(entry, "aliveCount");
            total_lives = livescount + alivecount;

            if(total_lives == 1 && level.numteamlives != 0) {
              var_c14b7e0b2afb198a = 1;
            }
          } else if(var_79fefc8c98a60f55 == "prop") {
            var_c14b7e0b2afb198a = teammatelives == 0 && entry != game["attackers"];
          } else if(teammatelives == 0) {
            var_c14b7e0b2afb198a = 1;
          }

          if(var_c14b7e0b2afb198a) {
            if(var_ebfcf7b2dc2973a0 == 1 && !teams::getteamdata(entry, "oneLeft") && gettime() > teams::getteamdata(entry, "oneLeftTime") + 5000) {
              teams::setteamdata(entry, "oneLeftTime", gettime());
              teams::setteamdata(entry, "oneLeft", 1);

              if(players.size > 1) {
                if(!level.multiteambased) {
                  lastplayer = game_utility_mp::getlastlivingplayer(entry);
                  lastplayer dialog::leaderdialogonplayer(#"hash_49bc2cf61f404ea5", "status");
                  otherteam = team_utility::getotherteam(entry);
                  dialog::leaderdialog(#"enemy_last_alive", otherteam, "status");
                }

                [[level.ononeleftevent]](entry);
              }
            }
          }

          continue;
        }

        teams::setteamdata(entry, "oneLeft", 0);
      }

      continue;
    }

    livescount = 0;

    foreach(player in var_fab64ccfab4ae403) {
      if(player.team == "spectator" || player.team == "codcaster") {
        continue;
      }

      livescount += player.pers["lives"];
    }

    alivecounttotal = 0;

    foreach(entry in var_5a675fd60cf44fab) {
      alivecounttotal += teams::getteamdata(entry, "aliveCount");
    }

    if(!alivecounttotal && !livescount) {
      if(level.nukeinfo.incoming) {
        return;
      }

      return [[level.ondeadevent]]("all");
    }

    liveplayers = game_utility_mp::getpotentiallivingplayers();

    if(liveplayers.size == 1) {
      return [[level.ononeleftevent]]("all");
    }
  }
}

function timelimitthread() {
  level endon(#"game_ended");
  prevtimepassed = game_utility::gettimepassed();

  while(!level.gameended) {
    waittillframeend();

    foreach(instance in game[#"hash_1416f96bd943bf3c"].instancedata) {
      if(instance.state == "playing") {
        thread checktimelimit(prevtimepassed, instance);
      }
    }

    prevtimepassed = game_utility::gettimepassed();

    if(isDefined(level.starttime)) {
      if(gamelogic_mp::gettimeremaining() < 3000 || level.forceotlogictorun) {
        waitframe();
        continue;
      }
    }

    wait 1;
  }
}

function checktimelimit(prevtimepassed, instance) {
  if(level.timelimitoverride) {
    return;
  }

  if(instance.state != "playing") {
    setgameendtime(0);
    return;
  }

  gamelogic_mp::runjiprules();

  if(game_utility_mp::gettimelimit() <= 0) {
    if(isDefined(level.starttime)) {
      setgameendtime(level.starttime);
      return;
    }

    setgameendtime(0);
    return;
  }

  if(!flags::gameflag("prematch_done")) {
    setgameendtime(0);
    return;
  }

  if(!isDefined(level.starttime)) {
    return;
  }

  if(level.timerstopped) {
    return;
  }

  timeleft = gamelogic_mp::gettimeremaining();
  var_fab64ccfab4ae403 = function_d970ee453f456e5(instance.id);
  setgameendtime(gettime() + int(timeleft));
  var_9546989e041b3a3f = istrue(level.ontimelimitgraceperiod);

  if(timeleft > 0 && !isDefined(level.forceotlogictorun)) {
    if(var_9546989e041b3a3f) {
      if(flags::levelflag("over_time_entered")) {
        flags::levelflagclear("over_time_entered");
      }

      if(level.setallclientomnvarot) {
        setomnvarforallclients("ui_overtime_timer_show", 0);
      } else {
        setomnvar("ui_overtime_timer_show", 0);
      }
    }

    if(!isDefined(instance.var_f50bca4128052a2e) && isDefined(level.initialtimelimit) && level.initialtimelimit > 180 && int(timeleft / 1000) < int(level.initialtimelimit / 2)) {
      instance.var_f50bca4128052a2e = 1;
      function_bb2339fb210b8667(instance);
    }

    return;
  }

  if(var_9546989e041b3a3f) {
    flags::gameflagset("overtime_started");

    if(!isDefined(level.overtimetotal)) {
      level.overtimetotal = 0;
    } else {
      level.overtimetotal += level.frameduration;
    }

    if(isDefined(level.ontimelimitot)) {
      [[level.ontimelimitot]]();
      level.ontimelimitot = undefined;
    }

    if(level.canprocessot) {
      level.currenttimelimitdelay += level.framedurationseconds;
    } else {
      level.currenttimelimitdelay = 0;
    }

    progress = clamp(1 - level.currenttimelimitdelay / level.ontimelimitgraceperiod, 0, 1);

    if(level.currenttimelimitdelay < level.ontimelimitgraceperiod) {
      if(level.setallclientomnvarot) {
        if(!isDefined(level.forcehideottimer)) {
          foreach(player in var_fab64ccfab4ae403) {
            setomnvarforallclients("ui_overtime_timer_show", 1);
            setomnvarforallclients("ui_overtime_timer", progress);
          }
        }
      } else {
        setomnvar("ui_overtime_timer_show", 1);
        setomnvar("ui_overtime_timer", progress);
        setgameendtime(gettime() + int((level.ontimelimitgraceperiod - level.currenttimelimitdelay) * 1000));
      }

      if(game_utility::getgametype() == "champion") {
        setomnvar("ui_overtime_time", gettime() + (level.ontimelimitgraceperiod - level.currenttimelimitdelay) * 1000);
      } else {
        setomnvar("ui_overtime_time", gettime() + level.ontimelimitgraceperiod * 1000);
      }
    } else {
      if(level.setallclientomnvarot) {
        setomnvarforallclients("ui_overtime_timer_show", 0);
        setomnvarforallclients("ui_overtime_timer", progress);
      } else {
        setomnvar("ui_overtime_timer_show", 0);
        setomnvar("ui_overtime_timer", progress);
      }

      if(game_utility::getgametype() == "champion") {
        setomnvar("ui_overtime_time", gettime());
      } else {
        setomnvar("ui_overtime_time", gettime() + level.ontimelimitgraceperiod * 1000);
      }
    }

    if(level.currenttimelimitdelay < level.ontimelimitgraceperiod) {
      return;
    }
  }

  [[level.ontimelimit]](instance);
}

function function_bb2339fb210b8667(instance) {
  if(level.teambased) {
    if(game_utility_mp::inovertime() || game_utility_mp::intimetobeat()) {
      if(game_utility_mp::isscoretobeatrulegametype()) {
        score = game["overtimeProgress"] + game["overtimeProgressFrac"];
        winner = game_utility_mp::setscoretobeat(game["attackers"], score * 60);
      } else if(game_utility_mp::istimetobeatvalid()) {
        winner = game["timeToBeatTeam"];
      }
    } else {
      winner = gamescore::gethighestscoringteam(instance);
    }

    if(winner != "tie") {
      level thread function_3d337afee42972e3(winner);
    }

    return;
  }

  winningplayer = gamescore::gethighestscoringplayer();
  level thread function_3d337afee42972e3(winningplayer);
}

function function_3d337afee42972e3(winner) {
  if(!isDefined(winner)) {
    return;
  }

  if(!isPlayer(winner)) {
    dialog::leaderdialog(#"halfway_friendly_time", winner, "status");
    dialog::leaderdialog(#"halfway_enemy_time", team_utility::getotherteam(winner), "status");
    return;
  }

  if(isDefined(winner)) {
    winner thread dialog::leaderdialogonplayer(#"halfway_friendly_time");
  }

  losingplayers = gamescore::getlosingplayers();

  foreach(player in losingplayers) {
    if(player == winner) {
      continue;
    }

    player thread dialog::leaderdialogonplayer(#"halfway_enemy_time");
  }
}

function function_20f2b05bfee06390() {
  if(!isDefined(game["roundsLost"])) {
    foreach(entry in level.teamnamelist) {
      game["roundsLost"][entry] = 0;
      game["roundsTied"][entry] = 0;
      game["eliminated"][entry] = 0;
      game["byeRounds"][entry] = 0;
    }
  }

  if(!isDefined(game[#"hash_e7f85fbe659d562"])) {
    data = spawnStruct();
    data.var_b99b72e4184d03bd = [];
    data.var_2839de8289c4150e = [];
    data.var_95b6628f01c7720e = [];
    data.var_f3a0b084415d4a5e = [];
    data.var_8105752b09eee18f = getdvarint(@ "hash_ce672cf6f6db033e", 1);
    data.var_a83bd5cc60a532ba = getdvarint(@ "hash_b49f7939bf6fc0da", 0);

    foreach(entry in level.teamnamelist) {
      data.var_95b6628f01c7720e[entry] = [];
      data.var_f3a0b084415d4a5e[entry] = [];

      foreach(opponent in level.teamnamelist) {
        if(entry == opponent) {
          continue;
        }

        data.var_f3a0b084415d4a5e[entry][opponent] = 0;
      }
    }

    data.var_733eb07e89a1357c = getdvarint(@ "hash_7fa800d933b647c2", 3);
    game[#"hash_e7f85fbe659d562"] = data;
  } else {
    data = game[#"hash_e7f85fbe659d562"];
  }

  roundindex = namespace_6c750c29e7368686::function_db7cbb7031a478b4();

  if(isDefined(data.var_b99b72e4184d03bd[roundindex])) {
    return;
  } else {
    data.var_b99b72e4184d03bd[roundindex] = [];
    data.var_2839de8289c4150e[roundindex] = [];
  }

  var_20bfb65014b3e4a9 = [];

  foreach(team in level.teamnamelist) {
    if(!game["eliminated"][team]) {
      var_20bfb65014b3e4a9[var_20bfb65014b3e4a9.size] = team;

      if(game[#"hash_e7f85fbe659d562"].var_8105752b09eee18f) {
        game["roundsLost"][team] = 0;
      }
    }
  }

  if(game[#"hash_e7f85fbe659d562"].var_a83bd5cc60a532ba && var_20bfb65014b3e4a9.size == 2) {
    foreach(team in var_20bfb65014b3e4a9) {
      game["roundsLost"][team] = 0;
    }
  }

  var_fb7d0b48a255033e = 1;

  if(var_fb7d0b48a255033e) {
    var_29c5b23bc801d004 = int(ceil(var_20bfb65014b3e4a9.size / 2));

    if(!isDefined(data.var_b99b72e4184d03bd[roundindex])) {
      data.var_b99b72e4184d03bd[roundindex] = [];
    }

    var_3660e8960271bfbc = function_9cf399964293aeca(var_20bfb65014b3e4a9);

    for(instanceid = 0; instanceid < var_29c5b23bc801d004; instanceid++) {
      if(!isDefined(data.var_b99b72e4184d03bd[roundindex][instanceid])) {
        data.var_b99b72e4184d03bd[roundindex][instanceid] = [];
      }

      currentteam = var_3660e8960271bfbc[0];
      var_d82b4b18cc2f950d = var_3660e8960271bfbc;
      var_d82b4b18cc2f950d = arrayremove(var_d82b4b18cc2f950d, currentteam);
      var_b5ae1895e5296e07 = function_56667adf9bff22a2(data.var_f3a0b084415d4a5e[currentteam], var_d82b4b18cc2f950d);
      data.var_b99b72e4184d03bd[roundindex][instanceid][data.var_b99b72e4184d03bd[roundindex][instanceid].size] = currentteam;
      var_5a087dc566764e5a = undefined;

      if(isDefined(var_b5ae1895e5296e07[0])) {
        var_5a087dc566764e5a = var_b5ae1895e5296e07[0];
      }

      if(isDefined(var_5a087dc566764e5a)) {
        data.var_f3a0b084415d4a5e[currentteam][var_5a087dc566764e5a]++;
        data.var_f3a0b084415d4a5e[var_5a087dc566764e5a][currentteam]++;
        data.var_b99b72e4184d03bd[roundindex][instanceid][data.var_b99b72e4184d03bd[roundindex][instanceid].size] = var_5a087dc566764e5a;
        var_3660e8960271bfbc = arrayremove(var_3660e8960271bfbc, var_5a087dc566764e5a);
      } else {
        game["byeRounds"][currentteam]++;
      }

      var_3660e8960271bfbc = arrayremove(var_3660e8960271bfbc, currentteam);
    }
  }

  var_e2512648aacbcf6b = [];

  foreach(instance, teams in data.var_b99b72e4184d03bd[roundindex]) {
    if(!isDefined(var_e2512648aacbcf6b[instance])) {
      var_e2512648aacbcf6b[instance] = [];
    }

    foreach(team in teams) {
      var_e2512648aacbcf6b[instance] = arraycombineunique(var_e2512648aacbcf6b[instance], data.var_95b6628f01c7720e[team]);
    }

    if(var_e2512648aacbcf6b[instance].size == game[#"hash_215fe7424ed3fff"].labels.size) {
      var_e2512648aacbcf6b[instance] = [];
    }
  }

  var_61d9f90f0d601210 = [];
  highest = -1;
  best = -1;

  while(var_61d9f90f0d601210.size < var_e2512648aacbcf6b.size) {
    foreach(instance, arenas in var_e2512648aacbcf6b) {
      if(arraycontains(var_61d9f90f0d601210, instance)) {
        continue;
      }

      count = arenas.size;

      if(count > highest) {
        highest = count;
        best = instance;
      }
    }

    var_61d9f90f0d601210[var_61d9f90f0d601210.size] = best;
    highest = -1;
  }

  var_4a84591a2c4b537b = [];

  for(i = 0; i < var_61d9f90f0d601210.size; i++) {
    instance = var_61d9f90f0d601210[i];
    arenas = var_e2512648aacbcf6b[instance];

    if(isDefined(data.var_2839de8289c4150e[roundindex][instance])) {
      continue;
    }

    foreach(arenaindex, arenaname in game[#"hash_215fe7424ed3fff"].labels) {
      if(!var_4a84591a2c4b537b[arenaindex] && !arraycontains(arenas, arenaindex)) {
        data.var_2839de8289c4150e[roundindex][instance] = arenaindex;

        foreach(team in data.var_b99b72e4184d03bd[roundindex][instance]) {
          data.var_95b6628f01c7720e[team][data.var_95b6628f01c7720e[team].size] = arenaindex;
        }

        var_4a84591a2c4b537b[arenaindex] = 1;
        break;
      }
    }
  }
}

function function_9cf399964293aeca(var_f716796da8e83c56) {
  for(var_689cd1f6df97b033 = []; var_689cd1f6df97b033.size < var_f716796da8e83c56.size; var_689cd1f6df97b033 = arraycombine(var_689cd1f6df97b033, bestteams)) {
    bestteams = [];
    var_5c1a63a334ac25c7 = undefined;

    foreach(team in var_f716796da8e83c56) {
      if(arraycontains(var_689cd1f6df97b033, team)) {
        continue;
      }

      count = game["byeRounds"][team];

      if(!isDefined(var_5c1a63a334ac25c7) || count >= var_5c1a63a334ac25c7) {
        if(count > var_5c1a63a334ac25c7) {
          bestteams = [];
        }

        var_5c1a63a334ac25c7 = count;
        bestteams[bestteams.size] = team;
      }
    }
  }

  return var_689cd1f6df97b033;
}

function function_56667adf9bff22a2(var_f716796da8e83c56, var_d82b4b18cc2f950d) {
  var_689cd1f6df97b033 = [];

  foreach(team, count in var_f716796da8e83c56) {
    if(!arraycontains(var_d82b4b18cc2f950d, team)) {
      var_f716796da8e83c56[team] = undefined;

      if(isint(team)) {
        function_cdc669dbc8ea2101(var_f716796da8e83c56);
      }
    }
  }

  while(var_689cd1f6df97b033.size < var_f716796da8e83c56.size) {
    var_d4438261545d7600 = [];
    var_5c1a63a334ac25c7 = undefined;

    foreach(team, count in var_f716796da8e83c56) {
      if(arraycontains(var_689cd1f6df97b033, team)) {
        continue;
      }

      if(!isDefined(var_5c1a63a334ac25c7) || count <= var_5c1a63a334ac25c7) {
        if(count < var_5c1a63a334ac25c7) {
          var_d4438261545d7600 = [];
        }

        var_5c1a63a334ac25c7 = count;
        var_d4438261545d7600[var_d4438261545d7600.size] = team;
      }
    }

    var_689cd1f6df97b033 = arraycombine(var_689cd1f6df97b033, var_d4438261545d7600);
  }

  return var_689cd1f6df97b033;
}

function function_68947b684b21c63a(team) {
  if(!isDefined(team)) {
    return;
  }

  game["roundsLost"][team]++;

  if(game["roundsLost"][team] == game[#"hash_e7f85fbe659d562"].var_733eb07e89a1357c) {
    game["eliminated"][team] = 1;
  }
}

function function_ff882ffea0747336() {
  teamsremaining = 0;

  foreach(team in level.teamnamelist) {
    if(!game["eliminated"][team]) {
      teamsremaining++;

      if(teamsremaining > 1) {
        return false;
      }
    }
  }

  return true;
}

function function_cc40ed56a71295b3() {
  wait 5;

  while(true) {
    foreach(instance in game[#"hash_1416f96bd943bf3c"].instancedata) {
      spawnset = level.spawnglobals.spawnsets[hashcat(#"hash_1e696c158c9a3795", instance.id)];

      foreach(spawn in spawnset.spawnpoints) {
        print3d(spawn.origin, "<dev string:x24>" + instance.id + "<dev string:x26>" + instance.attackers, (1, 0, 0), 1, 1, 1000, 1);
      }

      spawnset = level.spawnglobals.spawnsets[hashcat(#"hash_7d6286d39a08d82d", instance.id)];

      foreach(spawn in spawnset.spawnpoints) {
        print3d(spawn.origin, "<dev string:x24>" + instance.id + "<dev string:x32>" + instance.defenders, (0, 0, 1), 1, 1, 1000, 1);
      }

      spawnset = level.spawnglobals.spawnsets[hashcat(#"hash_644d887195259852", instance.id)];

      foreach(spawn in spawnset.spawnpoints) {
        print3d(spawn.origin, "<dev string:x24>" + instance.id + "<dev string:x3e>", (0, 1, 0), 1, 1, 1000, 1);
      }
    }

    wait 1;
  }
}

function function_46b75adffc1481c1() {
  stepy = 25;

  while(true) {
    if(getdvarint(@ "hash_4839a0559718f849", 0) == 0) {
      waitframe();
      continue;
    }

    scale = 1.5;
    startx = 400;
    starty = 100;
    linecount = 1;
    teamcount = 0;
    printtoscreen2d(startx, starty + stepy * linecount, "<dev string:x48>", (1, 1, 1), scale);
    linecount++;

    foreach(team in level.teamnamelist) {
      Wins = game["<dev string:x5e>"][team] ?? 0;
      Losses = game["<dev string:x68>"][team] ?? 0;
      var_b131e57fdc5c0d09 = game["<dev string:x73>"] - Wins - Losses;
      eliminated = game["<dev string:x80>"][team] ?? 0;
      color = eliminated ? (1, 0, 0) : (1, 1, 1);
      printtoscreen2d(startx, starty + stepy * linecount, team + "<dev string:x8b>" + Wins + "<dev string:x8d>" + Losses + "<dev string:x90>" + var_b131e57fdc5c0d09 + "<dev string:x93>", color, scale);
      linecount++;
    }

    linecount++;
    printtoscreen2d(startx, starty + stepy * linecount, "<dev string:x95>", (1, 1, 1), scale);
    linecount++;

    foreach(var_3568d76eb9bc55e9, data in game[#"hash_e7f85fbe659d562"].var_b99b72e4184d03bd) {
      printtoscreen2d(startx, starty + stepy * linecount, "<dev string:xa2>" + var_3568d76eb9bc55e9, (1, 1, 1), scale);
      linecount++;

      foreach(teams in game[#"hash_e7f85fbe659d562"].var_b99b72e4184d03bd[var_3568d76eb9bc55e9]) {
        mapname = getxhashsourcename(game[#"hash_215fe7424ed3fff"].labels[game[#"hash_e7f85fbe659d562"].var_95b6628f01c7720e[teams[0]][var_3568d76eb9bc55e9]]);
        var_4eae9f822d6f1030 = "<dev string:xa9>";

        foreach(count, team in teams) {
          var_4eae9f822d6f1030 += team;

          if(count == 0) {
            var_4eae9f822d6f1030 += "<dev string:xaa>";
          }

          if(teams.size == 1) {
            var_4eae9f822d6f1030 += "<dev string:xaf>";
          }
        }

        printtoscreen2d(startx, starty + stepy * linecount, "<dev string:x24>" + mapname + "<dev string:xb9>" + var_4eae9f822d6f1030, (1, 1, 1), scale);
        linecount++;
      }
    }

    startx += 600;
    starty = 200;

    foreach(instance in game[#"hash_1416f96bd943bf3c"].instancedata) {
      linecount = 1;
      color = instance.completed ? (0, 1, 0) : (1, 1, 0);
      mapname = getxhashsourcename(namespace_6c750c29e7368686::function_60f529ee14660726(function_ba7d3c5c3b78a1b4(instance.id)));
      printtoscreen2d(startx, starty + stepy * linecount, "<dev string:xbc>" + instance.id + "<dev string:xc7>" + mapname, color, scale);
      linecount++;
      printtoscreen2d(startx, starty + stepy * linecount, "<dev string:xd0>" + instance.state + "<dev string:xd8>" + (instance.winner ?? "<dev string:xa9>") + "<dev string:xe4>" + (instance.endreason ?? "<dev string:xa9>"), (1, 1, 1), scale);
      linecount++;

      foreach(team in instance.teams) {
        color = game[#"hash_1416f96bd943bf3c"].var_dbae5446cc6c991[team] == "<dev string:xf3>" ? (1, 0, 0) : (0, 0, 1);
        printtoscreen2d(startx, starty + stepy * linecount, team + "<dev string:xfd>" + (game["<dev string:x101>"][team] ?? 0), color, scale);
        linecount++;

        foreach(player in level.teamdata[team]["<dev string:x10c>"]) {
          var_aa10c84c28371101 = player.health == player.maxhealth;
          dead = !isalive(player);

          if(var_aa10c84c28371101) {
            color = (0, 1, 0);
          } else if(dead) {
            color = (1, 0, 0);
          } else {
            frac = player.health / player.maxhealth;
            color = vectorlerp((1, 0, 0), (1, 1, 0), frac);
          }

          printtoscreen2d(startx + 25, starty + stepy * linecount, "<dev string:x24>" + player getentitynumber() + "<dev string:x114>" + player.health + "<dev string:x117>" + player.name, color, scale);
          linecount++;
          print3d(player.origin + (0, 0, 60), team, (1, 1, 1), 1, 0.5, undefined, 1);
        }
      }

      starty = starty + stepy * linecount + 50;
      teamcount++;

      if(teamcount == 4) {
        teamcount = 0;
        startx += 200;
        starty = 200;
      }
    }

    waitframe();
  }
}

# /