/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_194f8050b4a6d3a1.gsc
**********************************************/

#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_596b87215f1ff115;
#using script_96c87e3da36868b;
#using scripts\mp\factions.gsc;
#using scripts\common\script;
#using scripts\mp\playerlogic;

#namespace teams;

function function_b00ab7e503f33379(team, property) {
  return isDefined(level.teamdata[team][property]);
}

function getteamdata(team, property) {
  var_7237854e3be197ca = level.teamdata[team][property];

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  assert(isDefined(level.teamdata[team]), "<dev string:x24>" + team + "<dev string:x3e>");
  assert(function_8f3d2f6628601447(team, property), "<dev string:x24>" + team + "<dev string:x41>" + property + "<dev string:x44>");
}

function setteamdata(team, property, value) {
  assert(isDefined(level.teamdata[team]), "<dev string:x24>" + team + "<dev string:x44>");
  assert(isDefined(value), "<dev string:x46>");
  level.teamdata[team][property] = value;
}

function function_7a3e8000e37ae33f(team, property) {
  assert(isDefined(level.teamdata[team]), "<dev string:x24>" + team + "<dev string:x44>");
  assert(function_8f3d2f6628601447(team, property), "<dev string:x24>" + team + "<dev string:x41>" + property + "<dev string:x44>");
  level.teamdata[team][property] = undefined;
}

function modifyteamdata(team, property, value) {
  assert(isDefined(level.teamdata[team]), "<dev string:x24>" + team + "<dev string:x44>");
  assert(function_8f3d2f6628601447(team, property), "<dev string:x24>" + team + "<dev string:x41>" + property + "<dev string:x44>");
  assert(isDefined(value), "<dev string:x46>");
  level.teamdata[team][property] += value;
}

function function_8f3d2f6628601447(team, property) {
  assert(isDefined(level.teamdata[team]), "<dev string:x24>" + team + "<dev string:x44>");
  return isDefined(level.teamdata[team][property]);
}

function function_72dd2533aa375cb8(team) {
  return isDefined(level.teamdata[team]);
}

function addplayertoteam(player, team, var_cba797a7110d6a43) {
  assert(!arraycontains(level.teamdata[team]["<dev string:x68>"], player), "<dev string:x70>");
  level.teamdata[team]["teamCount"]++;
  level.teamdata[team]["players"][level.teamdata[team]["players"].size] = player;

  if(level.teamdata[team]["<dev string:x68>"].size != level.teamdata[team]["<dev string:xaa>"]) {
    assertmsg("<dev string:xb4>");
  }

  if(var_cba797a7110d6a43) {
    addtoteamlives(player, team, undefined, "addPlayerToTeam");
  }
}

function removeplayerfromteam(player, team) {
  assert(arraycontains(level.teamdata[team]["<dev string:x68>"], player), "<dev string:xe4>");
  level.teamdata[team]["teamCount"]--;
  level.teamdata[team]["players"] = arrayremove(level.teamdata[team]["players"], player);

  if(level.teamdata[team]["<dev string:x68>"].size != level.teamdata[team]["<dev string:xaa>"]) {
    assertmsg("<dev string:xb4>");
  }
}

function addtoteamlives(player, team, var_68e08a7602d95dd9, context = "?") {
  assert(isDefined(player.connecttime));

  if(function_367247675ec0211e(player, team, context)) {
    level.teamdata[team]["aliveCount"]++;
    level.teamdata[team]["alivePlayers"][level.teamdata[team]["alivePlayers"].size] = player;
  }

  if(level.multiteambased) {
    level.teamdata[team]["deathEvent"] = 0;
  }

  validatealivecount("add", team, player, context);

  if(isDefined(level.modeaddtoteamlives)) {
    [[level.modeaddtoteamlives]](player, team, context);
  }

  if(game_utility_mp::lpcfeaturegated()) {
    return;
  }

  if(var_68e08a7602d95dd9 && team_utility::isgameplayteam(team)) {
    foreach(player in level.teamdata[team]["players"]) {
      player playlocalsound("mp_bodycount_tick_positive");
    }

    enemies = getenemyplayers(team);

    foreach(player in enemies) {
      player playlocalsound("mp_bodycount_tick_negative");
    }
  }
}

function function_367247675ec0211e(player, team, context) {
  found = arraycontains(level.teamdata[team]["alivePlayers"], player);

  if(found) {
    message = "[alivePlayers] Attempt to add duplicated player to alivePlayers array.";
    aliveplayers = level.teamdata[team]["alivePlayers"].size;
    alivecount = level.teamdata[team]["aliveCount"];
    dlog_recordevent("dlog_event_alive_count_mismatch", ["alive_players", aliveplayers, "alive_count", alivecount, "event", message, "team", team, "player_xuid", isDefined(player) ? player getxuid() : "", "player_name", player.name]);
    message = message + " name=" + player.name + " team=" + team + " context =" + context;
    assertmsg(message);
    logstring(message);
    return false;
  }

  return true;
}

function removefromteamlives(player, team, var_68e08a7602d95dd9, context = "?") {
  if(function_7b688c5a736fe0ec(player, team, context)) {
    level.teamdata[team]["aliveCount"]--;
    level.teamdata[team]["alivePlayers"] = arrayremove(level.teamdata[team]["alivePlayers"], player);
  }

  validatealivecount("remove", team, player, context);

  if(isDefined(level.moderemovefromteamlives)) {
    [[level.moderemovefromteamlives]](player, team, context);
  }

  var_a203168df4e14fd7 = getdvarint(@ "hash_dfd8480d3b3afa08", 0);

  if(var_a203168df4e14fd7 > 0 && function_d301e967593ece1b(team) > var_a203168df4e14fd7) {
    var_68e08a7602d95dd9 = 0;
  }

  if(var_68e08a7602d95dd9 && team_utility::isgameplayteam(team)) {
    var_98077cdff3557af4 = "mp_bodycount_tick_negative";
    var_6c2bedf88c75e10 = "mp_bodycount_tick_positive";

    if(level.teamdata[team]["aliveCount"] == 1) {
      var_98077cdff3557af4 = "mp_bodycount_tick_negative_final";
      var_6c2bedf88c75e10 = "mp_bodycount_tick_positive_final";
    }

    foreach(player in level.teamdata[team]["players"]) {
      player playlocalsound(var_98077cdff3557af4);
    }

    if(!game_utility_mp::lpcfeaturegated()) {
      enemies = getenemyplayers(team);

      foreach(player in enemies) {
        player playlocalsound(var_6c2bedf88c75e10);
      }
    }
  }
}

function function_7b688c5a736fe0ec(player, team, context) {
  if(level.teamdata[team]["aliveCount"] <= 0) {
    function_8725b5388ba88b85(player, team, context);
    return false;
  } else if(!arraycontains(level.teamdata[team]["alivePlayers"], player)) {
    function_4d0709e0da861383(player, team, context);
    return false;
  }

  return true;
}

function private function_8725b5388ba88b85(player, team, context) {
  if(!isDefined(player.connecttime)) {
    message = "[alivePlayers] Attempt to remove a player that did not fully connect yet. (aliveCount<=0)";
    var_21e7b6f2026e4f70 = 1;
  } else if(!player.hasspawned) {
    message = "[alivePlayers] Attempt to remove a player that did not actually spawn yet. (aliveCount<=0)";
    var_21e7b6f2026e4f70 = 1;
  } else {
    message = "[alivePlayers] Attempt to remove a player, but aliveCount<=0.";
  }

  function_3a9bfa9f703e74b2(player, team, context, message, var_21e7b6f2026e4f70);
}

function private function_4d0709e0da861383(player, team, context) {
  if(!isDefined(player.connecttime)) {
    message = "[alivePlayers] Attempt to remove a player that did not fully connect yet.";
    var_21e7b6f2026e4f70 = 1;
  } else if(!player.hasspawned) {
    message = "[alivePlayers] Attempt to remove a player that did not actually spawn yet.";
    var_21e7b6f2026e4f70 = 1;
  } else {
    message = "[alivePlayers] Attempt to remove a player which is not in alivePlayers array.";
  }

  function_3a9bfa9f703e74b2(player, team, context, message, var_21e7b6f2026e4f70);
}

function private function_3a9bfa9f703e74b2(player, team, context, message, var_21e7b6f2026e4f70) {
  aliveplayers = level.teamdata[team]["alivePlayers"].size ?? 0;
  alivecount = level.teamdata[team]["aliveCount"] ?? 0;
  dlog_recordevent("dlog_event_alive_count_mismatch", ["alive_players", aliveplayers, "alive_count", alivecount, "event", message, "team", team, "player_xuid", isDefined(player) ? player getxuid() : "", "player_name", player.name]);
  message = message + " name=" + player.name + " team=" + team + " context =" + context;
  logstring(message);

  if(!var_21e7b6f2026e4f70) {
    assertmsg(message);
  }
}

function validatealivecount(eventtype, team, player, context) {
  assert(isDefined(team));
  assert(isDefined(player));
  runfixup = getdvarint(@ "hash_2bfdcc415ed38338", 1);

  if(!isDefined(context)) {
    context = "?";
  }

  var_9405223fffd00a10 = 0;
  var_bac81e996e14b892 = 0;

  if(isDefined(eventtype)) {
    if(eventtype == "disconnect" || eventtype == "extract") {
      var_9405223fffd00a10 = arraycontains(level.teamdata[team]["alivePlayers"], player);

      if(var_9405223fffd00a10 && runfixup) {
        player playerlogic::removefromalivecount(1, "validateAliveCount");
      }
    } else if(eventtype == "add") {
      var_f97f7abcad48843b = arrayremoveduplicates(level.teamdata[team]["alivePlayers"]);

      if(var_f97f7abcad48843b.size < level.teamdata[team]["alivePlayers"].size) {
        var_bac81e996e14b892 = 1;
        eventtype += " duplicate";
      }

      var_2e0da82d93b15224 = function_5713d46873b29625(level.teamdata[team]["alivePlayers"]);

      if(var_2e0da82d93b15224.size < level.teamdata[team]["alivePlayers"].size) {
        context += " undefined";
      }
    }
  }

  if(!isDefined(player.var_24be19543bc8efc)) {
    player.var_24be19543bc8efc = "start";
  }

  aliveplayers = level.teamdata[team]["alivePlayers"].size;
  alivecount = level.teamdata[team]["aliveCount"];

  if(aliveplayers != alivecount || var_9405223fffd00a10 || var_bac81e996e14b892) {
    message = "";

    if(var_bac81e996e14b892) {
      message = "WARNING: Duplicate players in alive player array! context=" + context + " history=" + player.var_24be19543bc8efc;
      script::demoforcesre(message);
    } else if(var_9405223fffd00a10) {
      message = "WARNING: player in alive array after disconnect! context=" + context + " history=" + player.var_24be19543bc8efc;
      script::demoforcesre(message);
    } else {
      message = "WARNING: alivePlayers and aliveCount are out of sync! context=" + context + " history=" + player.var_24be19543bc8efc;
      message += "; alive_players: " + aliveplayers;
      message += "; alive_count: " + alivecount;
      message += "; event: " + eventtype;
      message += "; team: " + team;
      message += "; player_xuid: " + (isDefined(player) ? player getxuid() : "");
      message += "; player_name: " + player.name;
      var_672b0dffa61112e7 = getdvarint(@ "hash_2b1c389284b21136", 1);

      if(var_672b0dffa61112e7) {
        script::function_2e2007575f92910d(message);
      }
    }

    assertmsg(message);
    dlog_recordevent("dlog_event_alive_count_mismatch", ["alive_players", aliveplayers, "alive_count", alivecount, "event", eventtype, "team", team, "player_xuid", isDefined(player) ? player getxuid() : "", "player_name", player.name]);

    if(runfixup) {
      level.teamdata[team]["alivePlayers"] = arrayremoveduplicates(level.teamdata[team]["alivePlayers"]);
      level.teamdata[team]["aliveCount"] = level.teamdata[team]["alivePlayers"].size;
      [[level.updategameevents]]();
    }
  }

  if(alivecount == 0) {
    foreach(p in level.teamdata[team]["players"]) {
      p notify(#"hash_40778087ac7f4c9e");
    }
  }
}

function getteamcount(team, aliveonly) {
  if(aliveonly) {
    return level.teamdata[team]["alivePlayers"].size;
  }

  return level.teamdata[team]["players"].size;
}

function function_d301e967593ece1b(team) {
  players = level.teamdata[team]["players"];

  if(game_utility_mp::getgametypenumlives()) {
    count = 0;

    foreach(player in players) {
      if(player::isreallyalive(player) || player.pers["lives"] > 0) {
        count++;
      }
    }

    return count;
  }

  return players.size;
}

function getfriendlyplayers(testteam, aliveonly) {
  if(aliveonly) {
    friends = [];

    foreach(player in level.teamdata[testteam]["alivePlayers"]) {
      if(isalive(player) && !isDefined(player.fauxdead)) {
        friends[friends.size] = player;
      }
    }

    return friends;
  }

  return level.teamdata[testteam]["players"];
}

function function_44f7118a75adcad8(testteam, origin, radius) {
  return getplayersinradius(origin, radius, undefined, undefined, undefined, testteam);
}

function getenemyplayers(testteam, aliveonly = 0) {
  if(level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) {
    return namespace_21da256f336c698f::function_8e1d2ce10637b93f(testteam, aliveonly);
  }

  return function_1fde95278b981ddb(aliveonly, testteam);
}

function function_f4df3d3d69adab39(testteam) {
  return getenemyplayers(testteam, 1).size > 0;
}

function squadasteamenabled() {
  return getdvarint(@ "hash_61be9f6a05f64523", 0) != 0;
}

function function_d032b36d01bbbab3(team, squadindex, aliveonly) {
  if(squadasteamenabled()) {
    return getsquadmates(team, squadindex, aliveonly);
  }

  if(aliveonly) {
    return level.teamdata[team]["alivePlayers"];
  }

  return level.teamdata[team]["players"];
}

function getsquadmates(testteam, testsquadindex, aliveonly) {
  if(function_19884deb93dc0d0b(testteam, testsquadindex)) {
    if(aliveonly) {
      squadmates = [];

      foreach(player in level.squaddata[testteam][testsquadindex].players) {
        if(player::isreallyalive(player)) {
          squadmates[squadmates.size] = player;
        }
      }

      return squadmates;
    } else {
      return level.squaddata[testteam][testsquadindex].players;
    }
  }

  return getfriendlyplayers(testteam, aliveonly);
}

function function_bf897b798fb184b7(player) {
  return function_19884deb93dc0d0b(player.team, player.sessionsquadid);
}

function function_72b89edf6b47c40a(player) {
  return getsquaddata(player.team, player.sessionsquadid);
}

function function_19884deb93dc0d0b(team, squadindex) {
  return isDefined(getsquaddata(team, squadindex));
}

function getsquaddata(team, squadindex) {
  return level.squaddata[team][squadindex];
}

function getenemycount(testteam, aliveonly) {
  count = 0;
  enemyteams = team_utility::getenemyteams(testteam);

  foreach(team in enemyteams) {
    count += getteamcount(team, istrue(aliveonly));
  }

  return count;
}

function function_f2b980a5ef176703(team) {
  if(!isDefined(team)) {
    return false;
  }

  var_a3ec3f8a322ccc96 = game_utility::getgametype() == "dmz";
  var_4081b8b1191c67e2 = team == "team_hundred_ninety_four" || team == "team_hundred_ninety_two" || team == "team_hundred_ninety_three" || team == "team_hundred_ninety_four" || team == "team_hundred_ninety_five" || team == "team_hundred_ninety_six" || team == "team_hundred_ninety_seven" || team == "team_hundred_ninety_eight" || team == "team_hundred_ninety_nine";
  return var_a3ec3f8a322ccc96 && var_4081b8b1191c67e2;
}

function function_4890199ce55e3939(team) {
  if(!isDefined(team)) {
    return false;
  }

  var_56043d66c29080bc = game_utility::getgametype() == "ob";
  var_4081b8b1191c67e2 = team == "team_hundred_ninety";
  return var_56043d66c29080bc && var_4081b8b1191c67e2;
}

function function_4081b8b1191c67e2(team) {
  return function_f2b980a5ef176703(team) || function_4890199ce55e3939(team);
}

function getfaction(team) {
  return game[team];
}

function function_a5c04e4d6a5cc5d3(teamref) {
  bundle = factions::function_65475e03edad0e6(level.teamdata[teamref]["teamFaction"]);
  game[teamref] = bundle.ref;

  if(!isDefined(level.teamdata[teamref]["teamName"])) {
    level.teamdata[teamref]["teamName"] = bundle.name;
  }

  if(!isDefined(level.teamdata[teamref]["shortName"])) {
    level.teamdata[teamref]["shortName"] = bundle.shortname;
  }

  if(!isDefined(level.teamdata[teamref]["teamIcon"])) {
    level.teamdata[teamref]["teamIcon"] = bundle.var_ef7e3ab9ae5a35d0;
  }

  if(!isDefined(level.teamdata[teamref]["headIcon"])) {
    level.teamdata[teamref]["headIcon"] = bundle.headicon;
  }

  if(!isDefined(level.teamdata[teamref]["soundInfix"])) {
    level.teamdata[teamref]["soundInfix"] = bundle.var_c0ff6a29595ee4da;
  }

  if(!isDefined(level.teamdata[teamref]["customizationInfix"])) {
    level.teamdata[teamref]["customizationInfix"] = bundle.customizationinfix;
  }

  if(!isDefined(level.teamdata[teamref]["superFaction"])) {
    level.teamdata[teamref]["superFaction"] = bundle.var_163b6409eaa0ac00;
  }
}

function getteamname(teamref) {
  if(!isDefined(level.teamdata[teamref]["teamName"])) {
    faction = getfaction(teamref);
    level.teamdata[teamref]["teamName"] = factions::function_65475e03edad0e6(faction).name;
  }

  return level.teamdata[teamref]["teamName"];
}

function getteamshortname(teamref) {
  if(!isDefined(level.teamdata[teamref]["shortName"])) {
    faction = getfaction(teamref);
    level.teamdata[teamref]["shortName"] = factions::function_65475e03edad0e6(faction).shortname;
  }

  return level.teamdata[teamref]["shortName"];
}

function getteamicon(teamref) {
  if(!isDefined(level.teamdata[teamref]["teamIcon"])) {
    faction = getfaction(teamref);
    level.teamdata[teamref]["teamIcon"] = factions::function_65475e03edad0e6(faction).var_ef7e3ab9ae5a35d0;
  }

  return level.teamdata[teamref]["teamIcon"];
}

function getteamheadicon(teamref) {
  if(!isDefined(level.teamdata[teamref]["headIcon"])) {
    faction = getfaction(teamref);
    level.teamdata[teamref]["headIcon"] = factions::function_65475e03edad0e6(faction).headicon;
  }

  return level.teamdata[teamref]["headIcon"];
}

function getteamvoiceinfix(teamref) {
  if(!isDefined(level.teamdata[teamref]["soundInfix"])) {
    faction = getfaction(teamref);
    level.teamdata[teamref]["soundInfix"] = factions::function_65475e03edad0e6(faction).var_c0ff6a29595ee4da;
  }

  return level.teamdata[teamref]["soundInfix"];
}

function function_1f6fdae0bcdd5de1(teamref) {
  factionbundle = factions::function_65475e03edad0e6(level.teamdata[teamref]["teamFaction"]);

  if(factionbundle.var_3d3e96ae1761bfd4) {
    var_7237854e3be197ca = level.var_6149c575df2880e6[factionbundle.var_3d3e96ae1761bfd4];

    if(isDefined(var_7237854e3be197ca)) {
      return var_7237854e3be197ca;
    }

    bundle = getscriptbundle(factionbundle.var_3d3e96ae1761bfd4);
    level.var_6149c575df2880e6[factionbundle.var_3d3e96ae1761bfd4] = bundle;
    return bundle;
  }
}

function getcustomizationprefix(teamref) {
  if(!isDefined(level.teamdata[teamref]["customizationInfix"])) {
    faction = getfaction(teamref);
    level.teamdata[teamref]["customizationInfix"] = factions::function_65475e03edad0e6(faction).customizationinfix;
  }

  return level.teamdata[teamref]["customizationInfix"];
}

function function_9d9e01cee9e21a3a(teamref) {
  if(!isDefined(level.teamdata[teamref]["superFaction"])) {
    faction = getfaction(teamref);
    level.teamdata[teamref]["superFaction"] = factions::function_65475e03edad0e6(faction).var_163b6409eaa0ac00;
  }

  return level.teamdata[teamref]["superFaction"];
}

function getteamfactionsfrommap(teamref) {
  mapbundle = getmapscriptbundle();
  mapfaction = undefined;
  var_9666b85a60a27aab = % "hash_6a3e9234e0d7e26d";

  if(!isDefined(level.teamdata[teamref]["teamFaction"])) {
    if(isDefined(mapbundle) && !isbrgamemode()) {
      switch (teamref) {
        case #"hash_7c2d091e6337bf54":
          mapfaction = mapbundle.team1faction;
          break;
        case #"hash_5f54b9bf7583687f":
          mapfaction = mapbundle.team2faction;
          break;
        case #"hash_11f9d28d306ceab7":
          mapfaction = mapbundle.team3faction;
          break;
        case #"hash_de35e9ca17933bf1":
          mapfaction = mapbundle.team4faction;
          break;
        case #"hash_ec4dd0ca1ec42f41":
          mapfaction = mapbundle.team5faction;
          break;
        case #"hash_cb45d282427f65a7":
          mapfaction = mapbundle.team6faction;
          break;
        case #"hash_8a9d4436c70ae70a":
          mapfaction = mapbundle.team7faction;
          break;
        case #"hash_ef370c26555cab94":
          mapfaction = mapbundle.team8faction;
          break;
        case #"hash_8d23b0993c08e541":
          mapfaction = mapbundle.var_b2d0841e5fd9076;
          break;
        case #"hash_e32cf9824f75eaf8":
          mapfaction = mapbundle.var_c001b4c17fb4082a;
          break;
        default:
          mapfaction = mapbundle.team2faction;
          break;
      }

      if(!isDefined(mapfaction) || mapfaction == "") {
        println("<dev string:x11f>" + teamref + "<dev string:x12c>" + level.mapname);
        mapfaction = var_9666b85a60a27aab;
      }

      level.teamdata[teamref]["teamFaction"] = mapfaction;
    } else {
      println("<dev string:x151>" + level.mapname);
      projectscriptbundle = getprojectscriptbundle();

      if(teamref == "allies") {
        level.teamdata[teamref]["teamFaction"] = projectscriptbundle.var_4f9ccf29999eeeff;
      } else {
        level.teamdata[teamref]["teamFaction"] = projectscriptbundle.var_3dbff451234b4f52;
      }

      if(!isDefined(level.teamdata[teamref]["teamFaction"])) {
        level.teamdata[teamref]["teamFaction"] = var_9666b85a60a27aab;
      }
    }
  }

  return level.teamdata[teamref]["teamFaction"];
}

function getcustomgametypeteammax() {
  return getmatchrulesdata("commonOption", "teamCount");
}

function calculatenumteamswithplayers() {
  numteamswithplayers = 0;

  foreach(team in level.teamdata) {
    if(team["players"].size > 0) {
      numteamswithplayers++;
    }
  }

  level.numteamswithplayers = numteamswithplayers;
}

function getteamindex(team) {
  if(!isstring(team)) {
    team = team.team;
  }

  if(isDefined(team)) {
    foreach(index, teamname in level.allteamnamelist) {
      if(team == teamname) {
        return index;
      }
    }
  }

  return 0;
}