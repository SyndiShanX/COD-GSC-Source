/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_353e34c229ca1589.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using script_26f5997b01261edd;
#using script_3af635ec59e4f533;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_596b87215f1ff115;
#using script_5b21ba28a2525703;
#using scripts\mp\loot\common_instance_inventory.gsc;
#using script_96c87e3da36868b;
#using scripts\common\utility;
#using scripts\mp\ammorestock;
#using scripts\mp\class;
#using scripts\mp\codcaster_utils;
#using scripts\mp\emp_debuff;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\gamescore;
#using scripts\mp\matchdata;
#using scripts\mp\playerlogic;
#using scripts\mp\serversettings;

#namespace game_utility_mp;

function getroundlength() {
  if(!isDefined(level.starttime)) {
    return 0;
  }

  return gettime() - level.starttime;
}

function getgamelength() {
  if(!isDefined(game["gameLength"])) {
    return 0;
  }

  return getroundlength() + game["gameLength"];
}

function gettimepassedpercentage() {
  timelimit = gettimelimit();

  if(timelimit == 0) {
    return 0;
  }

  return game_utility::gettimepassed() / gettimelimit() * 1000 * 100;
}

function getsecondspassed() {
  return game_utility::gettimepassed() / 1000;
}

function getminutespassed() {
  return getsecondspassed() / 60;
}

function setuipostgamefade(fadetoblack, delay, var_c45d0627aeeb19c0) {
  self endon(#"disconnect");

  if(level.nukeinfo.detonated) {
    return;
  }

  if(level.var_9ea2f011b00a0134) {
    return;
  }

  if(!fadetoblack && !self.var_cebaea3f53226bfc) {
    return;
  }

  if(isDefined(delay)) {
    wait delay;
  }

  if(isDefined(var_c45d0627aeeb19c0) && fadetoblack) {
    self function_73788e9f76af4fad(var_c45d0627aeeb19c0);
    setDvar(@ "bg_cinematicfullscreen", "0");
  }

  self.var_cebaea3f53226bfc = fadetoblack;
  game_utility::fadetoblackforplayer(self, fadetoblack, 0.5);

  if(!fadetoblack) {
    self stopcinematicforplayer();
    setDvar(@ "bg_cinematicfullscreen", "1");
  }
}

function registerroundswitchdvar(dvarstring, defaultvalue, minvalue, maxvalue) {
  dvars::registerwatchdvarint("roundswitch", defaultvalue);
  dvarstring = hashcat(@ "scr_", dvarstring, "_roundswitch");
  level.roundswitchdvar = dvarstring;
  level.roundswitchmin = minvalue;
  level.roundswitchmax = maxvalue;
  level.roundswitch = getdvarint(dvarstring, defaultvalue);

  if(level.roundswitch < minvalue) {
    level.roundswitch = minvalue;
    return;
  }

  if(level.roundswitch > maxvalue) {
    level.roundswitch = maxvalue;
  }
}

function registerroundlimitdvar(dvarstring, defaultvalue) {
  dvars::registerwatchdvarint("roundlimit", defaultvalue);
}

function registernumteamsdvar(dvarstring, defaultvalue) {
  dvars::registerwatchdvarint("numTeams", defaultvalue);
}

function registerwinlimitdvar(dvarstring, defaultvalue) {
  dvars::registerwatchdvarint("winlimit", defaultvalue);
}

function registerwinbytwoenableddvar(dvarstring, defaultvalue) {
  dvars::registerwatchdvarint("winbytwoenabled", defaultvalue);
}

function registerwinbytwomaxroundsdvar(dvarstring, defaultvalue) {
  dvars::registerwatchdvarint("winbytwomaxrounds", defaultvalue);
}

function registerdogtagsenableddvar(dvarstring, defaultvalue) {
  dvars::registerwatchdvarint("dogtags", defaultvalue);
}

function registerscorelimitdvar(dvarstring, defaultvalue) {
  dvars::registerwatchdvarint("scorelimit", defaultvalue);
}

function registertimelimitdvar(dvarstring, defaultvalue) {
  dvars::registerwatchdvarfloat("timelimit", defaultvalue);
  setDvar(@ "ui_timelimit", gettimelimit());
}

function registerhalftimedvar(dvarstring, defaultvalue) {
  dvars::registerwatchdvarint("halftime", defaultvalue);
  setDvar(@ "ui_halftime", gethalftime());
}

function registernumlivesdvar(dvarstring, defaultvalue) {
  dvars::registerwatchdvarint("numlives", defaultvalue);
}

function registernumrevivesdvar(dvarstring, defaultvalue) {
  dvars::registerwatchdvarint("numrevives", defaultvalue);
}

function function_d582c4f1d2f80ada(dvarstring, defaultvalue) {
  dvars::registerwatchdvarint("pointsPerKill", defaultvalue);
}

function setovertimelimitdvar(value) {
  setDvar(@ "overtimetimelimit", value);
}

function registerlaststandtimerdvar(defaultvalue) {
  dvars::registerwatchdvarfloat("lastStandTimer", defaultvalue);
}

function registerlaststandweapondelaydvar(defaultvalue) {
  dvars::registerwatchdvarfloat("lastStandWeaponDelay", defaultvalue);
}

function registerlaststandsuicidetimerdvar(defaultvalue) {
  dvars::registerwatchdvarfloat("lastStandSuicideTimer", defaultvalue);
}

function getotherteam(team) {
  return team_utility::getenemyteams(team);
}

function isroundbased() {
  if(level.winlimit != 1 && level.roundlimit != 1) {
    return true;
  }

  return istrue(level.gametypebundle.roundbased);
}

function isfirstround() {
  if(game["roundsPlayed"] == 0) {
    return true;
  }

  return false;
}

function nextroundisfinalround() {
  if(level.nextroundisfinalround) {
    return [[level.nextroundisfinalround]]();
  }

  if(level.forcedend) {
    return 1;
  }

  if(level.roundlimit > 1 && game["roundsPlayed"] >= level.roundlimit - 1 && !istimetobeatrulegametype() && !isscoretobeatrulegametype()) {
    return 1;
  }

  if(isovertimesupportedgametype() && (hitroundlimit() || hitwinlimit())) {
    if(shouldplaywinbytwo() && islastwinbytwo()) {
      return 1;
    } else if(istimetobeatrulegametype() || isscoretobeatrulegametype()) {
      if(game["overtimeRoundsPlayed"] == 1) {
        return 1;
      }
    } else if(!level.playovertime) {
      return 1;
    }
  }

  var_d667f438fb7c43b7 = 0;

  foreach(entry in level.teamnamelist) {
    roundswon = getroundswon(entry);

    if(roundswon == level.winlimit - 1) {
      var_d667f438fb7c43b7 = 1;
      break;
    }
  }

  var_5568886b89ac2d3c = level.winlimit > 0 && var_d667f438fb7c43b7;

  if(var_5568886b89ac2d3c && allteamstied()) {
    if(isovertimesupportedgametype()) {
      return 0;
    } else {
      return 1;
    }
  }

  return 0;
}

function nextroundismatchpoint() {
  if(level.nextroundismatchpoint) {
    return [[level.nextroundismatchpoint]]();
  }

  if(level.forcedend) {
    return 1;
  }

  if(level.roundlimit > 1 && game["roundsPlayed"] >= level.roundlimit - 1 && !istimetobeatrulegametype() && !isscoretobeatrulegametype()) {
    return 1;
  }

  if(isovertimesupportedgametype() && (hitroundlimit() || hitwinlimit())) {
    if(shouldplaywinbytwo() && islastwinbytwo()) {
      return 1;
    } else if(istimetobeatrulegametype() || isscoretobeatrulegametype()) {
      if(game["overtimeRoundsPlayed"] == 1) {
        return 1;
      }
    } else if(!level.playovertime) {
      return 1;
    }
  }

  foreach(entry in level.teamnamelist) {
    roundswon = getroundswon(entry);

    if(roundswon == level.winlimit - 1) {
      if(shouldplaywinbytwo() && game["displayedMatchPoint"]) {
        game["displayedMatchPoint"] = 0;
      }

      return 1;
    }
  }

  return 0;
}

function wasonlyround() {
  if(level.playovertime) {
    return false;
  }

  if(isDefined(level.onlyroundoverride)) {
    return false;
  }

  if(level.roundlimit == 1) {
    return true;
  }

  if(level.winlimit == 1 && hitwinlimit()) {
    return true;
  }

  return false;
}

function waslastround() {
  if(level.forcedend || level.var_a5931bac58b16002) {
    return 1;
  }

  if(isDefined(level.nukeinfo) && level.nukeinfo.gameover) {
    return 1;
  }

  if(level.ctfnukeended) {
    return 1;
  }

  if(wasonlyround()) {
    return 1;
  }

  if(hitroundlimit() || hitwinlimit()) {
    return !level.playovertime;
  }

  if(level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) {
    return namespace_21da256f336c698f::function_ff882ffea0747336();
  }

  if(level.gametypebundle.scoringstrategy == #"teamhealth") {
    foreach(entry in level.teamnamelist) {
      if(game["teamScores"][entry] <= 0) {
        return 1;
      }
    }
  }

  if(game_utility::getgametype() == "wm") {
    if(game["roundsPlayed"] == 2) {
      return 1;
    }
  }

  if(level.var_c4b18d2a3ecf9526 && hitscorelimit()) {
    return 1;
  }

  return 0;
}

function iswinbytworulegametype() {
  return getmatchrulesdata("commonOption", "winByTwoEnabled");
}

function getmaxwinbytworounds() {
  return getmatchrulesdata("commonOption", "winByTwoMaxRounds");
}

function shouldplaywinbytwo() {
  alliesscore = game["roundsWon"]["allies"];
  axisscore = game["roundsWon"]["axis"];
  return iswinbytworulegametype() && abs(alliesscore - axisscore) < 2 && game["overtimeRoundsPlayed"] < getmaxwinbytworounds();
}

function islastwinbytwo() {
  return shouldplaywinbytwo() && game["overtimeRoundsPlayed"] == getmaxwinbytworounds() - 1;
}

function function_1c242e9b72b23687() {
  alliesscore = game["roundsWon"]["allies"];
  axisscore = game["roundsWon"]["axis"];
  return abs(alliesscore - axisscore) < 2;
}

function istimetobeatrulegametype() {
  switch (game_utility::getgametype()) {
    case #"hash_6ba8ca4fdff59c99":
      if(level.var_28c129113dbf6ccf) {
        return true;
      }
    case #"hash_1a5d186c17c00d3c":
    case #"hash_c749446269c21985":
      return true;
  }

  return false;
}

function intimetobeat() {
  return game["status"] == "recordTTB";
}

function settimetobeat(team) {
  if(!istimetobeatrulegametype()) {
    return false;
  }

  captime = getsecondspassed();
  score = gamescore::getteamscore(team);

  if(!istimetobeatvalid() || captime < game["timeToBeat"] && score >= game["timeToBeatScore"]) {
    if(game["timeToBeatTeam"] != "none" && game["timeToBeatTeam"] != team) {
      game["timeToBeatOld"] = game["timeToBeat"];
    }

    game["timeToBeat"] = captime;
    game["timeToBeatTeam"] = team;
    game["timeToBeatScore"] = score;
    return true;
  }

  return false;
}

function istimetobeatvalid() {
  return game["timeToBeat"] != 0;
}

function shouldplaytimetobeatot() {
  return istimetobeatvalid() && game["overtimeRoundsPlayed"] == 1;
}

function isscoretobeatrulegametype() {
  switch (game_utility::getgametype()) {
    case #"hash_8eb3658fb4985833":
      return true;
  }

  return false;
}

function setscoretobeat(team, score) {
  if(!isscoretobeatrulegametype()) {
    return 0;
  }

  istied = game["timeToBeatTeam"] != "none" && score == game["timeToBeatScore"];

  if(score >= game["timeToBeatScore"]) {
    if(game["timeToBeatTeam"] != "none" && game["timeToBeatTeam"] != team) {
      game["timeToBeatScoreOld"] = game["timeToBeatScore"];
    }

    game["timeToBeatTeam"] = team;
    game["timeToBeatScore"] = score;
  }

  foreach(player in level.players) {
    player setclientomnvar("ui_friendly_time_to_beat", player.team == game["timeToBeatTeam"] ? game["timeToBeatScore"] : game["timeToBeatScoreOld"]);
    player setclientomnvar("ui_enemy_time_to_beat", player.team != game["timeToBeatTeam"] ? game["timeToBeatScore"] : game["timeToBeatScoreOld"]);
  }

  if(level.codcasterenabled) {
    codcaster_utils::function_c2c643e0ac6e6a6(game["timeToBeatTeam"], game["timeToBeat"], game["timeToBeatOld"]);
  }

  if(istied) {
    return "tie";
  }

  return game["timeToBeatTeam"];
}

function shouldplayscoretobeatot() {
  return isscoretobeatrulegametype() && game["overtimeRoundsPlayed"] == 1;
}

function isovertimesupportedgametype() {
  if(level.gametypebundle.var_564b329400d9c3e9) {
    return 1;
  }

  switch (game_utility::getgametype()) {
    case #"hash_6ba8ca4fdff59c99":
      if(level.var_28c129113dbf6ccf) {
        return 1;
      }
    case #"hash_1a5d186c17c00d3c":
    case #"hash_1aac086c17fe5ccb":
    case #"hash_68e111ac56792b24":
    case #"hash_8eb3658fb4985833":
    case #"hash_c749446269c21985":
      return 1;
    case #"hash_53825b446469ac4c":
    case #"hash_5ff8e011d5b9d1c8":
    case #"hash_fa0ed2f6bd4f4395":
    case #"hash_fa50b0f6bd82e972":
      return iswinbytworulegametype();
  }

  return 0;
}

function getmaxovertimeroundsbygametype() {
  var_77adc7133af48b1a = 0;

  switch (game_utility::getgametype()) {
    case #"hash_6ba8ca4fdff59c99":
      if(level.var_28c129113dbf6ccf) {
        return level.var_16f41764c4fab65c;
      }
    case #"hash_1a5d186c17c00d3c":
    case #"hash_53825b446469ac4c":
    case #"hash_68e111ac56792b24":
    case #"hash_c749446269c21985":
    case #"hash_fa50b0f6bd82e972":
      var_77adc7133af48b1a = 2;
      break;
    case #"hash_1e4846dca3ccf38":
    case #"hash_1aac086c17fe5ccb":
    case #"hash_b9aaf1c4459d9a15":
    case #"hash_df78ea63c3b5eb8c":
    case #"hash_fa0ed2f6bd4f4395":
      var_77adc7133af48b1a = 1;
      break;
  }

  if(isanymlgmatch() && !istimetobeatrulegametype()) {
    return -1;
  }

  return var_77adc7133af48b1a;
}

function getwingamebytype() {
  if(!isDefined(level.wingamebytype)) {
    if(level.gametypebundle.scoringstrategy == #"teamscores" || level.gametypebundle.scoringstrategy == #"teamhealth") {
      level.wingamebytype = "teamScores";
    } else {
      level.wingamebytype = "roundsWon";
    }
  }

  return level.wingamebytype;
}

function issimultaneouskillenabled() {
  if(!isDefined(level.simultaneouskillenabled)) {
    level.simultaneouskillenabled = getdvarint(@ "killswitch_simultaneous_deaths", 0) == 0;
  }

  return level.simultaneouskillenabled;
}

function cantiebysimultaneouskill() {
  if(!issimultaneouskillenabled()) {
    return 0;
  }

  cantie = 0;

  switch (game_utility::getgametype()) {
    case #"hash_ca6516c10db2c95":
    case #"hash_4b8799075d3a89b8":
    case #"hash_7485fa6c474ec865":
    case #"hash_7f9c384a34cc392f":
    case #"hash_8f01ce022684fbc8":
    case #"hash_fa0ed9f6bd4f4e9a":
    case #"hash_fb5b5e6c07253005":
      cantie = 1;
      break;
  }

  return cantie;
}

function shouldplayovertime() {
  if(level.shouldplayovertime) {
    return [[level.shouldplayovertime]]();
  }

  tied = allteamstied();

  if(!hitroundlimit() && !hitwinlimit()) {
    return 0;
  }

  if(!isovertimesupportedgametype()) {
    return 0;
  }

  if(tied && inovertime()) {
    var_bf943926299735ae = getmaxovertimeroundsbygametype();
    tied = var_bf943926299735ae == -1 ? 1 : game["overtimeRoundsPlayed"] < var_bf943926299735ae;
  }

  var_59ff2b33862e49f6 = shouldplaywinbytwo();
  var_96820e6fc4ba021 = shouldplaytimetobeatot();
  var_4d4da8d716aff03c = shouldplayscoretobeatot();
  return !level.forcedend && (tied || var_59ff2b33862e49f6 || var_96820e6fc4ba021 || var_4d4da8d716aff03c);
}

function resetscoreonroundstart() {
  return level.gametypebundle.resetscoreonroundstart && !inovertime();
}

function canplayhalfwayvo() {
  if(!isDefined(level.didhalfscorevoboost)) {
    level.didhalfscorevoboost = 0;
  }

  if(level.didhalfscorevoboost) {
    return 0;
  }

  return level.gametypebundle.var_638603c9f126398e;
}

function hittimelimit() {
  if(level.timelimit <= 0) {
    return false;
  }

  timeleft = gamelogic_mp::gettimeremaining();

  if(timeleft > 0) {
    return false;
  }

  return true;
}

function hitroundlimit() {
  if(level.roundlimit <= 0) {
    return false;
  }

  return game["roundsPlayed"] >= level.roundlimit;
}

function hitscorelimit() {
  if(isobjectivebased()) {
    return false;
  }

  if(level.roundscorelimit <= 0) {
    return false;
  }

  if(level.teambased) {
    foreach(entry in level.teamnamelist) {
      if(game["teamScores"][entry] >= level.roundscorelimit) {
        return true;
      }
    }
  } else {
    for(i = 0; i < level.players.size; i++) {
      player = level.players[i];

      if(player.score >= level.roundscorelimit) {
        return true;
      }
    }
  }

  return false;
}

function hitwinlimit() {
  if(level.winlimit <= 0) {
    return false;
  }

  foreach(entry in level.teamnamelist) {
    if(getroundswon(entry) >= level.winlimit) {
      return true;
    }
  }

  return false;
}

function getscorelimit() {
  if(isroundbased()) {
    if(level.roundlimit) {
      return level.roundlimit;
    } else {
      return level.winlimit;
    }

    return;
  }

  return level.roundscorelimit;
}

function getroundswon(team) {
  return game["roundsWon"][team];
}

function allteamstied() {
  wingamebytype = getwingamebytype();
  winvalue = undefined;

  foreach(entry in level.teamnamelist) {
    if(!isDefined(winvalue)) {
      winvalue = game[wingamebytype][entry];
      continue;
    }

    if(winvalue != game[wingamebytype][entry]) {
      return false;
    }
  }

  return true;
}

function isobjectivebased() {
  return level.objectivebased;
}

function gettimelimit() {
  if(inovertime() && !game["inNukeOvertime"]) {
    if(game["timeToBeat"]) {
      return game["timeToBeat"];
    } else {
      overtimelimit = getdvarfloat(@ "overtimetimelimit");
      var_f8621b59f44b769c = level.var_f8621b59f44b769c && isDefined(level.extratime) && level.extratime > 0;

      if(overtimelimit > 0) {
        return (var_f8621b59f44b769c ? overtimelimit + level.extratime : overtimelimit);
      } else {
        return (var_f8621b59f44b769c ? level.timelimit + level.extratime : level.timelimit);
      }
    }

    return;
  }

  if(level.extratime > 0) {
    return (level.timelimit + level.extratime);
  }

  return level.timelimit;
}

function gethalftime() {
  if(inovertime()) {
    return 0;
  }

  if(game["inNukeOvertime"]) {
    return 0;
  }

  return dvars::getwatcheddvar("halftime");
}

function inovertime() {
  return game["status"] == "overtime";
}

function gamehasstarted() {
  var_7237854e3be197ca = level.gamehasstarted;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  if(level.teambased) {
    foreach(team in level.teamnamelist) {
      if(teams::getteamdata(team, "hasSpawned")) {
        return 1;
      }
    }

    return 0;
  }

  return level.maxplayercount > 1;
}

function getlivingplayers(team) {
  player_array = [];

  foreach(player in level.players) {
    if(!isalive(player)) {
      continue;
    }

    if(level.teambased && isDefined(team)) {
      if(team == player.pers["team"]) {
        player_array[player_array.size] = player;
      }

      continue;
    }

    player_array[player_array.size] = player;
  }

  return player_array;
}

function rankingenabled() {
  if(!isPlayer(self)) {
    return false;
  }

  return level.rankedmatch && !self.usingonlinedataoffline;
}

function onlinestatsenabled(gamemode) {
  if(!isPlayer(self)) {
    return false;
  }

  if(gamemode == "zm") {
    return (level.var_cc0c7bf608489ed8 && !self.usingonlinedataoffline);
  }

  return level.onlinestatsenabled && !self.usingonlinedataoffline;
}

function privatematch() {
  return level.onlinegame && getdvarint(@ "xblive_privatematch");
}

function lobbyteamselectenabled() {
  return level.systemlink || privatematch() && getdvarint(@ "lobby_team_select", 0) || function_697873d10bd047e4();
}

function matchmakinggame() {
  if(!isDefined(level.matchmakingmatch)) {
    level.matchmakingmatch = getdvarint(@ "onlinegame") && !getdvarint(@ "xblive_privatematch");
  }

  return level.matchmakingmatch;
}

function getgametypenumlives() {
  if(!isDefined(level.numlives)) {
    level.numlives = getmatchrulesdata("commonOption", "numLives");
  }

  return level.numlives;
}

function islifelimited() {
  if(!isDefined(level.numlifelimited)) {
    level.numlifelimited = getgametypenumlives();
  }

  return level.numlifelimited;
}

function function_57a25addb5327c1a() {
  return getgametypenumlives() != 0 || level.var_57a25addb5327c1a;
}

function getlastlivingplayer(team) {
  liveplayer = undefined;
  var_fab64ccfab4ae403 = function_4b15b7eb1dc364e7(team);

  foreach(player in var_fab64ccfab4ae403) {
    if(isDefined(team) && player.team != team) {
      continue;
    }

    if(!player player::isreallyalive() && !player playerlogic::mayspawn()) {
      continue;
    }

    if(player.switching_teams) {
      continue;
    }

    assert(!isDefined(liveplayer), "<dev string:x24>");
    liveplayer = player;
  }

  return liveplayer;
}

function trygetlastpotentiallivingplayer() {
  liveplayer = undefined;

  foreach(player in level.players) {
    if(!player player::isreallyalive() && !player playerlogic::mayspawn()) {
      continue;
    }

    if(level.codcasterenabled) {
      if(player iscodcaster()) {
        continue;
      }
    }

    if(isDefined(liveplayer)) {
      return;
    }

    liveplayer = player;
  }

  if(isDefined(liveplayer)) {
    return liveplayer;
  }

  return;
}

function getpotentiallivingplayers() {
  liveplayers = [];

  foreach(player in level.players) {
    if(!player player::isreallyalive() && !player playerlogic::mayspawn()) {
      continue;
    }

    if(level.codcasterenabled) {
      if(player iscodcaster()) {
        continue;
      }
    }

    liveplayers[liveplayers.size] = player;
  }

  return liveplayers;
}

function denysystemicteamchoice() {
  if(!isbot(self) && !istestclient(self)) {
    if(isintournament()) {
      return true;
    }

    if(level.codcasterenabled) {
      return false;
    }
  }

  if(getdvarint(@ "hash_c11db9baa9e5bc9b", 0) > 0) {
    return true;
  }

  return false;
}

function allowteamassignment() {
  if(isbrgamemode()) {
    return level.teambased;
  }

  allowed = doesmodesupportplayerteamchoice();
  return allowed;
}

function doesmodesupportplayerteamchoice() {
  return istrue(level.gametypebundle.var_1d36ef71b9839cc5);
}

function allowclasschoice(var_849c121253d3e9c5) {
  if(getdvarint(@ "hash_c11db9baa9e5bc9b", 0) > 0) {
    return 0;
  }

  if(isDefined(level.allowclasschoicefunc) && !var_849c121253d3e9c5) {
    callbackresult = self[[level.allowclasschoicefunc]]();

    if(isDefined(callbackresult)) {
      return callbackresult;
    }
  }

  if(flags::gameflag("infil_will_run") && isDefined(level.bypassclasschoicefunc)) {
    return 0;
  }

  if(level.denyclasschoice) {
    return 0;
  }

  return istrue(level.gametypebundle.allowclasschoice);
}

function showfakeloadout() {
  return false;
}

function setcommonrulesfrommatchrulesdata(skipfriendlyfire) {
  level.matchrules_allowcustomclasses = getmatchrulesdata("commonOption", "allowCustomClasses");
  level.supportintel = getmatchrulesdata("commonOption", "allowIntel");
  level.forcethirdperson = getmatchrulesdata("commonOption", "thirdPerson");

  if(getdvarint(@ "hash_ff21d0d18916f3a1", 0) == 1) {
    level.forcethirdperson = 1;
  }

  var_4c9675e73cfaae98 = 0;

  if(!level.onlinegame && getdvarint(@ "scr_skip_infils", 0)) {
    var_4c9675e73cfaae98 = 1;
  }

  if(getdvarint(@ "hash_74cacae425805743", 0) > 0) {
    var_4c9675e73cfaae98 = 1;
  }

  if(var_4c9675e73cfaae98) {
    level.infilskip = 1;
  } else {
    level.infilskip = getmatchrulesdata("commonOption", "infilSkip");
  }

  level.headshotsonly = getmatchrulesdata("commonOption", "headshotsOnly");

  if(!isDefined(skipfriendlyfire)) {
    serversettings::setfriendlyfire(getmatchrulesdata("commonOption", "friendlyFire"));
  }

  setdynamicdvar(@ "hash_6ce167f2cdc8ef7c", "");
  setdynamicdvar(@ "hash_29d45d6822a1cf6d", "");

  if(getdvarint(@ "hash_f06ae50014e12fe5") == 1) {
    level.var_f566aa14d3f1ee32 = getmatchrulesdata("commonOption", "dynamicMapElementsDisabled");
  }
}

function function_82e3606d184524fe() {
  if(getdvarint(@ "hash_7dfc9d99d9c1ff2f", 0) == 1) {
    println("<dev string:x63>");

    if(isDefined(game["gameStateRestore"]) && game["gameStateRestore"].enabled) {
      println("<dev string:x81>");
      return game["gameStateRestore"].gametime;
    }
  }

  return getmatchrulesdata("commonOption", "timeLimit");
}

function reinitializematchrulesonmigration() {
  assert(isusingmatchrulesdata());
  assert(isDefined(level.initializematchrules));

  while(true) {
    level waittill(#"host_migration_begin");
    [[level.initializematchrules]]();

    if(isDefined(level.var_9958ff2d716c4885)) {
      [[level.var_9958ff2d716c4885]]();
    }
  }
}

function reinitializethermal(ent) {
  self endon(#"disconnect");

  if(isDefined(ent)) {
    ent endon(#"death");
  }

  while(true) {
    level waittill(#"host_migration_begin");

    if(isDefined(self.lastvisionsetthermal)) {
      self visionsetthermalforplayer(self.lastvisionsetthermal);
    }
  }
}

function getmatchrulesspecialclass(team, index) {
  class = [];
  class ["loadoutPrimaryAttachment2"] = "none";
  class ["loadoutSecondaryAttachment2"] = "none";
  loadoutabilities = [];
  assert(isDefined(team) && team != "<dev string:x9a>", "<dev string:x9f>");
  class ["loadoutPrimary"] = getmatchrulesdatawithteamandindex("defaultClasses", team, index, "class", "weaponSetups", 0, "weapon");
  class ["loadoutPrimaryAttachment"] = getmatchrulesdatawithteamandindex("defaultClasses", team, index, "class", "weaponSetups", 0, "attachmentSetup");
  class ["loadoutPrimaryAttachment2"] = getmatchrulesdatawithteamandindex("defaultClasses", team, index, "class", "weaponSetups", 0, "attachmentSetup");
  class ["loadoutPrimaryCamo"] = getmatchrulesdatawithteamandindex("defaultClasses", team, index, "class", "weaponSetups", 0, "camo");
  class ["loadoutPrimaryReticle"] = getmatchrulesdatawithteamandindex("defaultClasses", team, index, "class", "weaponSetups", 0, "reticle");
  class ["loadoutSecondary"] = getmatchrulesdatawithteamandindex("defaultClasses", team, index, "class", "weaponSetups", 1, "weapon");
  class ["loadoutSecondaryAttachment"] = getmatchrulesdatawithteamandindex("defaultClasses", team, index, "class", "weaponSetups", 1, "attachmentSetup");
  class ["loadoutSecondaryAttachment2"] = getmatchrulesdatawithteamandindex("defaultClasses", team, index, "class", "weaponSetups", 1, "attachmentSetup");
  class ["loadoutSecondaryCamo"] = getmatchrulesdatawithteamandindex("defaultClasses", team, index, "class", "weaponSetups", 1, "camo");
  class ["loadoutSecondaryReticle"] = getmatchrulesdatawithteamandindex("defaultClasses", team, index, "class", "weaponSetups", 1, "reticle");
  class ["loadoutPerks"] = loadoutabilities;
  class ["loadoutKillstreak1"] = class::recipe_getkillstreak(team, index, 0);
  class ["loadoutKillstreak2"] = class::recipe_getkillstreak(team, index, 1);
  class ["loadoutKillstreak3"] = class::recipe_getkillstreak(team, index, 2);
  return class;
}

function isplayeroutsideofanybombsite(objweapon) {
  if(isDefined(level.objectives)) {
    foreach(bombzone in level.objectives) {
      if(isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
        if(gameobjects_common::function_8a27a916a385b65c(bombzone, self)) {
          return false;
        }

        continue;
      }

      if(self istouching(bombzone.noweapondropallowedtrigger)) {
        return false;
      }
    }
  }

  return true;
}

function gamehasneutralcrateowner(gametype) {
  switch (gametype) {
    case #"hash_415b79b2ee6a14d9":
    case #"hash_def61d8a0b05bf0d":
      return 1;
    default:
      return 0;
  }
}

function isanymlgmatch() {
  if(!isDefined(level.isanymlgmatch)) {
    level.isanymlgmatch = function_c0dd867e6bca022d();
  }

  return level.isanymlgmatch;
}

function private function_c0dd867e6bca022d() {
  if(isusingmatchrulesdata()) {
    if(getdvarint(@ "hash_65c2395ef96fc773") == 0 && getmatchrulesdata("cwlRulesEnabled") == 1) {
      return 1;
    }
  }

  return getdvarint(@ "xblive_competitionmatch");
}

function ismlgsystemlink() {
  if(level.systemlink && getdvarint(@ "xblive_competitionmatch")) {
    return true;
  }

  return false;
}

function ismlgprivatematch() {
  if(privatematch() && getdvarint(@ "xblive_competitionmatch")) {
    return true;
  }

  return false;
}

function ismlgmatch() {
  if(ismlgsystemlink() || ismlgprivatematch()) {
    return true;
  }

  return false;
}

function isusingdefaultclass(team, index) {
  usingdefaultclass = 0;

  if(isDefined(index)) {
    if(isusingmatchrulesdata() && getmatchrulesdatawithteamandindex("defaultClasses", team, index, "class", "inUse")) {
      usingdefaultclass = 1;
    }
  } else {
    for(index = 0; index < 6; index++) {
      if(isusingmatchrulesdata() && getmatchrulesdatawithteamandindex("defaultClasses", team, index, "class", "inUse")) {
        usingdefaultclass = 1;
        break;
      }
    }
  }

  return usingdefaultclass;
}

function getmatchrulesdatawithteamandindex(category, team, index, field, arg1, arg2, arg3) {
  if(team == "axis") {
    index += 6;
  }

  if(isDefined(arg3)) {
    return getmatchrulesdata(category, index, field, arg1, arg2, arg3);
  }

  if(isDefined(arg2)) {
    return getmatchrulesdata(category, index, field, arg1, arg2);
  }

  return getmatchrulesdata(category, index, field, arg1);
}

function function_153de18b888f365d() {
  self.var_b4300d21ff2d6a8e = undefined;
  self notify(#"hash_bfad9621a40b949");
}

function function_18eeb0e3becb75c2() {
  self.var_c19506b543ae5021 = undefined;
  self notify(#"hash_d9461c8b3a52ccb0");
}

function ismatchstartprotected() {
  return isDefined(level.starttime) && gettime() < level.starttime + level.equipmentmatchstartshieldms;
}

function getbasegametype() {
  var_7237854e3be197ca = level.var_9e4587c28c553fa9;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  gametype = game_utility::getgametype();
  tokens = strtok(gametype, "_");

  if(tokens[0] == "hc" || tokens[0] == "cdl" || tokens[0] == "lp") {
    gametype = tokens[tokens.size - 1];
  }

  if(tokens[1] == "snipers" || tokens[1] == "horde" || tokens[1] == "jugg") {
    gametype = tokens[0];
  }

  if(tokens[0] == "ob") {
    gametype = tokens[0];
  }

  if(!isDefined(level.var_9e4587c28c553fa9)) {
    level.var_9e4587c28c553fa9 = gametype;
  }

  return level.var_9e4587c28c553fa9;
}

function function_299e53027853be11() {
  if(level.leagueplaymatch) {
    return "mp_ranked";
  }

  return "mp";
}

function isteamplacementsbmmmode() {
  switch (game_utility::getgametype()) {
    case #"hash_3c1c1566d7b3b870":
    case #"hash_9196025f8ae8e51e":
    case #"hash_fa21c4f6bd5e3815":
      return true;
  }

  return false;
}

function isjuggermoshgamemode() {
  switch (game_utility::getgametype()) {
    case #"hash_2f5af599c5c220d3":
    case #"hash_b024b6bb2d9e8547":
    case #"hash_cf3000550ee7e8b3":
      return true;
  }

  return false;
}

function ismutationgamemode() {
  switch (game_utility::getgametype()) {
    case #"hash_df78ea63c3b5eb8c":
      return true;
  }

  return false;
}

function ismutationgamemodezombie() {
  return ismutationgamemode() && self[[utility::getsharedfunc(#"escort", #"hash_c5891d765038b60f")]]();
}

function function_57f7c589ea92d695() {
  switch (game_utility::getgametype()) {
    case #"hash_4cb5825e78aaa8c":
    case #"hash_a00cd1371d281532":
      return true;
  }

  return false;
}

function function_389f6e205b205e99() {
  switch (game_utility::getgametype()) {
    case #"hash_6699385db26a3083":
      return true;
  }

  return false;
}

function lpcfeaturegated() {
  if(runleanthreadmode()) {
    return true;
  }

  switch (game_utility::getgametype()) {
    case #"hash_ca6516c10db2c95":
    case #"hash_7f9c384a34cc392f":
    case #"hash_8f01ce022684fbc8":
    case #"hash_9a6f07d0214a87db":
    case #"hash_c065cef60f38490a":
    case #"hash_c7f4420f385eeb3d":
      return true;
  }

  return false;
}

function runleanthreadmode() {
  if(getdvarint(@ "hash_63b929c96913e1d") == 1) {
    return true;
  }

  if(isbrgamemode() || level.leanthread == 1) {
    return true;
  }

  return false;
}

function function_209185f1d1e9327c() {
  if(!isDefined(game["infil"])) {
    return 0;
  }

  var_5e08416c4ff940e4 = 1;

  foreach(entry in level.teamnamelist) {
    if(!isDefined(game["loadout"][entry])) {
      var_5e08416c4ff940e4 = 0;
      break;
    }
  }

  return var_5e08416c4ff940e4;
}

function gamehasinfil() {
  if(!isDefined(game["infil"])) {
    return 0;
  }

  var_1a244ca659432df0 = 1;

  foreach(entry in level.teamnamelist) {
    if(!(isDefined(game["infil"][entry]) && isDefined(game["infil"][entry][1]))) {
      var_1a244ca659432df0 = 0;
      break;
    }
  }

  return var_1a244ca659432df0;
}

function function_470832bd123bba03(team) {
  return function_209185f1d1e9327c() && team_utility::isgameplayteam(team) && isDefined(game["loadout"][team][1]);
}

function teamhasinfil(team) {
  return gamehasinfil() && team_utility::isgameplayteam(team) && isDefined(game["infil"][team][1]);
}

function iskillstreakdenied() {
  return emp_debuff::is_empd() || isairdenied();
}

function isairdenied() {
  if(self.team == "spectator") {
    return false;
  }

  return false;
}

function getmaxoutofboundstime() {
  return max(0, getdvarfloat(@ "scr_outofboundstime", 3));

  outofboundstime = level.outofboundstime;

  if(!isDefined(outofboundstime)) {
    outofboundstime = max(0, matchmakinggame() ? getdvarfloat(@ "scr_outofboundstime", 3) : 3);
    level.outofboundstime = outofboundstime;
  }

  return outofboundstime;
}

function function_31ae7ef740af6ecd() {
  return getdvarfloat(@ "hash_dd59793cdeddb43f", 15);
}

function function_8586b28631affd97() {
  return getdvarfloat(@ "hash_42b6042574c6086d", 5);
}

function function_c4391c75ac50e8c4() {
  return getdvarfloat(@ "hash_7ad0f1164d8e9214", 6);
}

function getmaxoutofboundscooldown() {
  return max(0, getdvarfloat(@ "scr_outofboundscooldown", 3));

  outofboundscooldown = level.outofboundscooldown;

  if(!isDefined(outofboundscooldown)) {
    outofboundscooldown = max(0, getdvarfloat(@ "scr_outofboundscooldown", 3));
    level.outofboundscooldown = outofboundscooldown;
  }

  return outofboundscooldown;
}

function getmaxoutofboundsminefieldtime() {
  return max(0, getdvarfloat(@ "scr_outofboundstimeminefield", 3));

  outofboundstimeminefield = level.outofboundstimeminefield;

  if(!isDefined(outofboundstimeminefield)) {
    outofboundstimeminefield = max(0, getdvarfloat(@ "scr_outofboundstimeminefield", 3));
    level.outofboundstimeminefield = outofboundstimeminefield;
  }

  return outofboundstimeminefield;
}

function getmaxoutofboundsrestrictedtime() {
  if(!isDefined(level.outofboundstimerestricted)) {
    level.outofboundstimerestricted = 10;
  }

  return level.outofboundstimerestricted;
}

function getmaxoutofboundsbrtime() {
  var_a33d01da66757aa5 = getdvarfloat(@ "scr_outofboundstime", 10);

  if(var_a33d01da66757aa5 > 0) {
    level.outofboundstimebr = var_a33d01da66757aa5;
  } else {
    level.outofboundstimebr = 10;
  }

  return level.outofboundstimebr;
}

function updateobjectivetext() {
  if(self.pers["team"] == "spectator") {
    self setclientdvar(@ "cg_objectivetext", "");
    return;
  }

  if(level.roundscorelimit > 0 && !isobjectivebased()) {
    if(isDefined(getobjectivescoretext(self.pers["team"]))) {
      self setclientdvar(@ "cg_objectivetext", getobjectivescoretext(self.pers["team"]));
    }

    return;
  }

  if(isDefined(getobjectivetext(self.pers["team"]))) {
    self setclientdvar(@ "cg_objectivetext", getobjectivetext(self.pers["team"]));
  }
}

function setobjectivetext(team, text) {
  game["strings"]["objective_" + team] = text;
}

function setobjectivescoretext(team, text) {
  game["strings"]["objective_score_" + team] = text;
}

function setobjectivehinttext(team, text) {
  game["strings"]["objective_hint_" + team] = text;
}

function getobjectivetext(team) {
  return game["strings"]["objective_" + team];
}

function getobjectivescoretext(team) {
  return game["strings"]["objective_score_" + team];
}

function getobjectivehinttext(team) {
  return game["strings"]["objective_hint_" + team];
}

function testgamemodestringlist(stringlist, gamemode) {
  if(!isDefined(stringlist) || stringlist == "" || !isDefined(gamemode) || gamemode == "") {
    return 0;
  }

  return issubstr(stringlist, gamemode);
}

function islaststandenabled() {
  return level.laststand == 1 || level.laststand == 3 || level.var_dce68d4837fb7c51;
}

function isteamreviveenabled() {
  return level.laststand == 2 || level.laststand == 3;
}

function function_78d7264eab1f870(enemy) {
  if(isDefined(level.cyberemp.carrier) && self.team == level.cyberemp.ownerteam && self != level.cyberemp.carrier) {
    var_82cfaaa93fed653 = distancesquared(level.cyberemp.carrier.origin, self.origin);
    var_aad363fd61214f7e = distancesquared(level.cyberemp.carrier.origin, enemy.origin);

    if(var_82cfaaa93fed653 < 90000 || var_aad363fd61214f7e < 90000) {
      return true;
    }
  }

  foreach(bombzone in level.objectives) {
    if(bombzone.trigger.trigger_off) {
      continue;
    }

    ownerteam = bombzone.ownerteam;

    if(ownerteam == self.team) {
      var_82cfaaa93fed653 = distancesquared(bombzone.trigger.origin, self.origin);
      var_aad363fd61214f7e = distancesquared(bombzone.trigger.origin, enemy.origin);

      if(var_82cfaaa93fed653 < 90000 || var_aad363fd61214f7e < 90000) {
        return true;
      }
    }
  }

  return false;
}

function function_587ce2553bfdb756(enemy) {
  if(self.team != game["defenders"]) {
    return false;
  }

  foreach(objective in level.objectives) {
    var_a156514c533bef07 = distancesquared(objective.trigger.origin, enemy.origin);

    if(var_a156514c533bef07 < 90000) {
      return true;
    }
  }

  return false;
}

function function_abefb3841cda328e(enemy) {
  assert(isDefined(enemy));

  foreach(gameobject in level.objectives) {
    owningteam = gameobjects_shared::function_623b07f4735aecb2(gameobject);

    if(self.team != owningteam) {
      continue;
    }

    if(function_f59c5fc8806cad16(gameobject, self.origin, enemy.origin)) {
      return true;
    }
  }

  return false;
}

function function_daab43ec23b14d5c(enemy) {
  assert(isDefined(enemy));

  foreach(gameobject in level.objectives) {
    owningteam = gameobjects_shared::function_623b07f4735aecb2(gameobject);

    if(self.team != owningteam) {
      continue;
    }

    objectiveorigin = gameobjects_shared::get_origin(gameobject);
    var_fd402f43451fe324 = distancesquared(objectiveorigin, self.origin);
    var_d6a6f5b8d132b222 = distancesquared(objectiveorigin, enemy.origin);

    if(var_fd402f43451fe324 <= 90000 || var_d6a6f5b8d132b222 <= 90000) {
      return gameobject;
    }
  }
}

function function_24298f56712800ff(enemy) {
  if(isDefined(level.zone)) {
    return (ispointinvolume(self.origin, level.zone.trigger) || ispointinvolume(enemy.origin, level.zone.trigger));
  }

  return false;
}

function isdefending(enemy) {
  if(isDefined(level.var_40cd999d911308e0)) {
    return [[level.var_40cd999d911308e0]](enemy);
  }

  return 0;
}

function function_f32f6f305882730(enemy) {
  if(isDefined(level.var_40ab710579539b1)) {
    return [[level.var_40ab710579539b1]](enemy);
  }
}

function function_1eb2797be76408e9(enemy) {
  if(enemy.isbombcarrier) {
    return true;
  }

  if(isDefined(level.cyberemp.carrier) && self.team == level.cyberemp.ownerteam && self != level.cyberemp.carrier) {
    var_82cfaaa93fed653 = distancesquared(level.cyberemp.carrier.origin, self.origin);
    var_aad363fd61214f7e = distancesquared(level.cyberemp.carrier.origin, enemy.origin);

    if(var_82cfaaa93fed653 < 90000 || var_aad363fd61214f7e < 90000) {
      return true;
    }
  }

  foreach(bombzone in level.objectives) {
    if(bombzone.trigger.trigger_off) {
      continue;
    }

    ownerteam = bombzone.ownerteam;

    if(ownerteam != self.team) {
      var_15732834a0ec0207 = distancesquared(bombzone.trigger.origin, self.origin);
      var_ecbe3f4c53ca9c32 = distancesquared(bombzone.trigger.origin, enemy.origin);

      if(var_15732834a0ec0207 < 90000 || var_ecbe3f4c53ca9c32 < 90000) {
        return true;
      }
    }
  }

  return false;
}

function function_50204bc2d6eb5ee9(enemy) {
  if(self.team == game["defenders"]) {
    return false;
  }

  foreach(objective in level.objectives) {
    var_a156514c533bef07 = distancesquared(objective.trigger.origin, enemy.origin);

    if(var_a156514c533bef07 < 90000) {
      return true;
    }
  }

  return false;
}

function function_90ed3e9fed444ef5(enemy) {
  assert(isDefined(enemy));

  foreach(gameobject in level.objectives) {
    owningteam = gameobjects_shared::function_623b07f4735aecb2(gameobject);

    if(self.team == owningteam) {
      continue;
    }

    if(function_f59c5fc8806cad16(gameobject, self.origin, enemy.origin)) {
      return true;
    }
  }

  return false;
}

function function_84968d430abf1672(enemy) {
  if(isDefined(level.zone)) {
    return (ispointinvolume(self.origin, level.zone.trigger) || ispointinvolume(enemy.origin, level.zone.trigger));
  }

  return false;
}

function isassaulting(enemy) {
  if(isDefined(level.var_e16ef107a3dd572b)) {
    return istrue([[level.var_e16ef107a3dd572b]](enemy));
  }

  return false;
}

function gametypesupportsbasejumping() {
  if(isDefined(level.gametypebundle) && level.gametypebundle.var_520237eb9ad2c19e) {
    return 1;
  }

  switch (game_utility::getgametype()) {
    case #"hash_1e4846dca3ccf38":
    case #"hash_ca6516c10db2c95":
    case #"hash_53825b446469ac4c":
    case #"hash_63fb0ba698c46db3":
    case #"hash_7485fa6c474ec865":
    case #"hash_7f9c384a34cc392f":
    case #"hash_8f01ce022684fbc8":
    case #"hash_9a6f07d0214a87db":
    case #"hash_b9458959b10637f8":
    case #"hash_c065cef60f38490a":
    case #"hash_c7f4420f385eeb3d":
    case #"hash_f4a9126c03d3385b":
      return 1;
    default:
      return 0;
  }
}

function mapsupportsbasejumping() {
  if(game_utility::isdonetskmap() || game_utility::islargemap()) {
    return 1;
  }

  switch (level.mapname) {
    case #"hash_1b3ccf154e387057":
      return 1;
    case #"hash_7b08e6b8f46bd733":
      return 1;
    case #"hash_7ff81f1cd6143d9d":
      return 1;
    case #"hash_1dda853d40d6f75e":
      return 1;
    case #"hash_5cfcc13994df1513":
      return 1;
    case #"hash_ab7026ed3aa8e85e":
      return 1;
    case #"hash_e0f4521889150186":
      return 1;
    case #"hash_2d70196d81f685bc":
      return 1;
    case #"hash_2d701c6d81f68a75":
      return 1;
    case #"hash_2d701b6d81f688e2":
      return 1;
    case #"hash_2d70166d81f68103":
      return 1;
    case #"hash_29da5cf015f908ce":
      return 1;
    default:
      return 0;
  }
}

function logannouncement(player, contester, message, zoneorigin, extrainfo) {
  time_from_match_start = matchdata::gettimefrommatchstart(gettime());

  if(!isDefined(message)) {
    return;
  }

  info = "";

  if(isDefined(extrainfo)) {
    info = extrainfo;
  } else {
    info = "none";
  }

  if(!isDefined(player)) {
    if(isDefined(zoneorigin)) {
      dlog_recordevent("dlog_event_announcement", ["time_from_match_start", time_from_match_start, "announcement", message, "extra_info", info, "player_team", "none", "contester_team", "none", "zone_x", zoneorigin[0], "zone_y", zoneorigin[1], "zone_z", zoneorigin[2]]);
    } else {
      dlog_recordevent("dlog_event_announcement", ["time_from_match_start", time_from_match_start, "announcement", message, "extra_info", info]);
    }

    return;
  }

  if(isDefined(contester)) {
    if(isDefined(zoneorigin)) {
      dlog_recordevent("dlog_event_announcement", ["player", player, "contester", contester, "time_from_match_start", time_from_match_start, "announcement", message, "extra_info", info, "player_team", player.team, "contester_team", contester.team, "zone_x", zoneorigin[0], "zone_y", zoneorigin[1], "zone_z", zoneorigin[2]]);
    } else {
      dlog_recordevent("dlog_event_announcement", ["player", player, "contester", contester, "time_from_match_start", time_from_match_start, "announcement", message, "extra_info", info, "player_team", player.team, "contester_team", contester.team]);
    }

    return;
  }

  if(isDefined(zoneorigin)) {
    dlog_recordevent("dlog_event_announcement", ["player", player, "time_from_match_start", time_from_match_start, "announcement", message, "extra_info", info, "player_team", player.team, "contester_team", "none", "zone_x", zoneorigin[0], "zone_y", zoneorigin[1], "zone_z", zoneorigin[2]]);
    return;
  }

  dlog_recordevent("dlog_event_announcement", ["player", player, "time_from_match_start", time_from_match_start, "announcement", message, "extra_info", info, "player_team", player.team]);
}

function isprophuntgametype() {
  return istrue(level.isprophunt);
}

function isgroundwarcoremode() {
  return level.isgroundwarinfected || level.isgroundwarsiege || level.isgroundwardom || level.var_bbafbc222fd80343;
}

function function_e9b3932d0481c856() {
  switch (game_utility::getgametype()) {
    case #"hash_1e4846dca3ccf38":
    case #"hash_ca6516c10db2c95":
    case #"hash_7f9c384a34cc392f":
    case #"hash_9a6f07d0214a87db":
    case #"hash_aac44b0b52bacb8e":
    case #"hash_c065cef60f38490a":
    case #"hash_c7f4420f385eeb3d":
    case #"hash_dd217fc2f74cbcdd":
    case #"hash_eb5e5f470e0c1dc2":
    case #"hash_ec086b911c1011ec":
    case #"hash_fa50b0f6bd82e972":
      return 1;
    default:
      return 0;
  }
}

function isverdansksubmap() {
  switch (game_utility::getmapname()) {
    case #"hash_12f3765ef24b4037":
    case #"hash_1bc93b88575e82eb":
    case #"hash_32eaa112f8caa7e4":
    case #"hash_3a8b050ff58578ad":
    case #"hash_50de71be6e7469ff":
    case #"hash_7a28db3c5928c489":
    case #"hash_924a3fbe9fbe15c6":
    case #"hash_e4ca6b73b5022b26":
      return 1;
    default:
      return 0;
  }
}

function function_166654fc96d0736a() {
  if(game_utility::islargemap()) {
    return true;
  } else if(game_utility::isdonetskmap()) {
    return true;
  } else if(isverdansksubmap()) {
    return true;
  } else if((level.gametypebundle.var_7e815436a1664a1e ?? #"hash_f12e4d8ed791ef21") != #"hash_f12e4d8ed791ef21") {
    return false;
  } else if(getdvarint(@ "hash_e35a761bc944e0f8", 0) != 1) {
    return true;
  }

  return false;
}

function canparachutebecut(player) {
  var_d9444cd2b8568101 = 0;
  var_ccebb1b0435468c = 0;
  gametype = game_utility::getgametype();

  if(isusingmatchrulesdata() && getmatchrulesdata("commonOption", "allowParachute") || (gametype == "arm" || gametype == "bigctf" || gametype == "conflict" || gametype == "gwbomb" || isgroundwarcoremode()) && game_utility::islargemap() || getdvarint(@ "hash_9365c7a237edaa2f", 0) == 1 || level.var_d9d68aeaf1fa45a7) {
    if(level.parachutecancutautodeploy) {
      var_d9444cd2b8568101 = 1;
    }

    if(level.parachutecancutparachute && !player.var_48fe61030a581373) {
      var_ccebb1b0435468c = 1;
    }
  }

  if(var_d9444cd2b8568101) {
    player skydive_cutautodeployon();
  } else {
    player skydive_cutautodeployoff();
  }

  if(var_ccebb1b0435468c) {
    player skydive_cutparachuteon();
    return;
  }

  player skydive_cutparachuteoff();
}

function function_4818e8dcc8c3ec96() {
  if(getdvarint(@ "hash_174506584f9d388e", 0) == 1) {
    return true;
  }

  return level.var_ac451a7698545a53 || level.var_129ae32cb395a9b2 || isusingmatchrulesdata() && getmatchrulesdata("commonOption", "allowParachute") || gametypesupportsbasejumping() && mapsupportsbasejumping();
}

function function_f24635ef11e449d1() {
  return matchmakinggame() && getmatchrulesdata("commonOption", "classTableOverride") != 0;
}

function function_4e472149e39356a3() {
  return matchmakinggame() && getmatchrulesdata("commonOption", "classTableOverride") == 1;
}

function function_7f1dcc0fc932f72a() {
  if(function_f24635ef11e449d1()) {
    return true;
  }

  if(function_57f7c589ea92d695()) {
    return true;
  }

  return false;
}

function function_7c72931977d640c5() {
  return namespace_8847b452ba111ea8::isenabled();
}

function function_de2aaa741c2234e7() {
  return getdvarint(@ "online_allowteamchange") || level.gametypebundle.var_f5242bb1aa8222f8;
}

function get_linked_vehicle_nodes() {
  array = [];

  if(isDefined(self.script_linkto)) {
    linknames = utility::get_links();

    if(linknames.size == 1) {
      return getvehiclenodearray(linknames[0], #script_linkname);
    } else if(linknames.size > 1) {
      return function_7013fcae2370dd95(linknames, #script_linkname);
    }
  }

  return array;
}

function function_4b7180ed8c2e9742(assettype) {
  if(!(isDefined(assettype) && isDefined(level.gametypebundle.var_ae100eea97c7fcc7))) {
    return;
  }

  if(!isxhash(assettype)) {
    assettype = getxhash(assettype);
  }

  return level.gametypebundle.var_ae100eea97c7fcc7[assettype];
}

function function_cb7ed8e67866f9d0(assettype) {
  if(!(isDefined(assettype) && isDefined(level.mapinfobundle.var_ae100eea97c7fcc7))) {
    return;
  }

  if(!isxhash(assettype)) {
    assettype = getxhash(assettype);
  }

  return level.mapinfobundle.var_ae100eea97c7fcc7[assettype];
}

function function_3e2a0e4a5bf03624() {
  if(isDefined(level.gametypebundle.var_60925f26791ed354)) {
    return level.gametypebundle.var_60925f26791ed354;
  }

  return "";
}

function function_7da4393c3da44f51() {
  var_7237854e3be197ca = level.var_31b8799fdffdd4a5;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  primaryflags = getEntArray("flag_primary", "targetname");

  foreach(flag in primaryflags) {
    if(flag.script_label == "_b") {
      level.var_31b8799fdffdd4a5 = flag.origin;
      break;
    }
  }

  return level.var_31b8799fdffdd4a5;
}

function function_271df163aca17bc1(movieassetname) {
  if(getdvarint(@ "hash_e6afce2cf5cf7515") == 1) {
    return;
  }

  assert(isDefined(movieassetname));
  level.var_9a8ee3d3bb77038a = movieassetname;
}

function function_72eee44b5c341138() {
  self endon(#"disconnect");

  if(!isDefined(level.var_9a8ee3d3bb77038a)) {
    return;
  }

  while(!self.pers["streamSyncComplete"]) {
    waitframe();
  }

  wait 3;

  while(true) {
    if(utility::flag("nuke_bink_done")) {
      break;
    }

    setDvar(@ "bg_cinematicfullscreen", "0");
    self function_73788e9f76af4fad(level.var_9a8ee3d3bb77038a, 1);
    wait 1;
  }
}

function private function_f59c5fc8806cad16(gameobject, attackerorigin, victimorigin) {
  assert(isDefined(gameobject) && isDefined(attackerorigin) && isDefined(victimorigin));
  origin = gameobjects_shared::get_origin(gameobject);
  var_bf527c1dac7b6503 = distancesquared(origin, attackerorigin);
  var_46d2631e2ffc1956 = distancesquared(origin, victimorigin);

  if(var_bf527c1dac7b6503 <= 90000 || var_46d2631e2ffc1956 <= 90000) {
    return (attackerorigin[2] - origin[2] < 100 || victimorigin[2] - origin[2] < 100);
  }

  return false;
}

function function_43d0b7eee27d70d(instanceid) {
  if((level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) && isDefined(instanceid)) {
    if(isPlayer(instanceid)) {
      instanceid = instanceid.instanceid;
    }

    return namespace_21da256f336c698f::function_3533973071fd9c29(instanceid);
  }

  return game["state"];
}

function function_2d6eda4bd30f6b52(player) {
  if(isDefined(player.instanceid)) {
    return namespace_21da256f336c698f::function_65b79de0e13026ab(player.instanceid);
  }

  return level.teamswithplayers;
}

function function_4b15b7eb1dc364e7(instance) {
  if((level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) && isDefined(instance)) {
    if(isstruct(instance)) {
      return namespace_21da256f336c698f::function_d970ee453f456e5(instance.id);
    } else if(isstring(instance) && team_utility::isgameplayteam(instance)) {
      instanceid = namespace_21da256f336c698f::function_48809435535d9dec(instance);
      return namespace_21da256f336c698f::function_d970ee453f456e5(instanceid);
    } else {
      return namespace_21da256f336c698f::function_d970ee453f456e5(instance);
    }

    return;
  }

  return level.players;
}

function function_cd6aa714027fb767(instance) {
  if((level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) && isDefined(instance)) {
    if(isstruct(instance)) {
      return namespace_21da256f336c698f::function_d0272ccf0c914931(instance.id);
    } else if(isstring(instance) && team_utility::isgameplayteam(instance)) {
      instanceid = namespace_21da256f336c698f::function_48809435535d9dec(instance);
      return namespace_21da256f336c698f::function_d0272ccf0c914931(instanceid);
    } else {
      return namespace_21da256f336c698f::function_d0272ccf0c914931(instance);
    }

    return;
  }

  return level.teamnamelist;
}

function function_6b1e94809b3989c8(instance_id) {
  if(level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) {
    return namespace_21da256f336c698f::function_bd5cb26c9c042b9b(instance_id);
  }

  return game["attackers"];
}

function function_d403f266405b49dc(instance_id) {
  if(level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) {
    return namespace_21da256f336c698f::function_9119a2a65201ef8f(instance_id);
  }

  return game["defenders"];
}

function function_32934fa4d14cb6bc(team_name) {
  if(level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) {
    instance_id = namespace_21da256f336c698f::function_48809435535d9dec(team_name);
    return (function_6b1e94809b3989c8(instance_id) == team_name);
  }

  return game["attackers"] == team_name;
}

function function_a872fb59987d1e0(team_name) {
  if(level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) {
    instance_id = namespace_21da256f336c698f::function_48809435535d9dec(team_name);
    return (function_d403f266405b49dc(instance_id) == team_name);
  }

  return game["defenders"] == team_name;
}

function function_7f2de1ed93948a27(team_name) {
  if(function_32934fa4d14cb6bc(team_name)) {
    return "attackers";
  }

  if(function_a872fb59987d1e0(team_name)) {
    return "defenders";
  }

  return;
}

function function_134923da824ee150(game_object, var_5cfe216327d3e91b) {
  objective_key = gameobjects_common::function_ec6a6f9ce27e00d6(game_object);
  instance_id = gameobjects_common::function_48809435535d9dec(game_object);
  game_object.objectivekey = objective_key;

  if(isDefined(instance_id) && namespace_21da256f336c698f::is_enabled()) {
    if(!isDefined(level.var_d5ff81083b4ea3d6)) {
      level.var_d5ff81083b4ea3d6 = [];
    }

    if(!isDefined(level.var_d5ff81083b4ea3d6[instance_id])) {
      level.var_d5ff81083b4ea3d6[instance_id] = [];
    }

    level.var_d5ff81083b4ea3d6[instance_id][var_5cfe216327d3e91b ?? objective_key] = game_object;
    return;
  }

  if(!isDefined(level.objectives)) {
    level.objectives = [];
  }

  level.objectives[var_5cfe216327d3e91b ?? objective_key] = game_object;
}

function function_4edce42eca6d1c95(game_object) {
  objective_key = gameobjects_common::function_ec6a6f9ce27e00d6(game_object);
  instance_id = gameobjects_common::function_48809435535d9dec(game_object);

  if(isDefined(instance_id)) {
    level.var_d5ff81083b4ea3d6[instance_id] = arrayremove(level.var_d5ff81083b4ea3d6[instance_id], game_object);
    return;
  }

  level.objectives = arrayremove(level.objectives, game_object);
}

function function_d32d987fe2a4d027(objective_key, instance_id) {
  if(isDefined(instance_id)) {
    level.var_d5ff81083b4ea3d6[objective_key] = undefined;
    return;
  }

  level.objectives[objective_key] = undefined;
}

function function_7c1efb9a061ed89e(instance_id) {
  if(level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) {
    return level.var_d5ff81083b4ea3d6[instance_id];
  }

  return level.objectives;
}

function function_7191a52d5619ccd5(var_958812bec5c7f6ab = []) {
  var_958812bec5c7f6ab[var_958812bec5c7f6ab.size] = "airdrop_pallet";

  foreach(entity in getEntArray()) {
    if(entity.targetname == "ammo_restock_location" || ammorestock::function_66c12ebdbc81570(entity) || entity.var_6e59fe5774bc665f) {
      if(isDefined(entity.target)) {
        foreach(target_entity in getEntArray(entity.target, #targetname)) {
          target_entity.var_6e59fe5774bc665f = 1;
        }
      }

      entity.var_6e59fe5774bc665f = 1;
      continue;
    }

    var_9cee31b7406c28bd = entity.script_gameobjectname;

    if(isDefined(var_9cee31b7406c28bd)) {
      var_5c6505c0659da91b = 0;
      matches = 0;

      if(getsubstr(var_9cee31b7406c28bd, 0, 1) == "!") {
        var_9cee31b7406c28bd = getsubstr(var_9cee31b7406c28bd, 1);
        var_5c6505c0659da91b = 1;
      }

      var_5268ac3cffe823eb = strtok(var_9cee31b7406c28bd, " ");

      foreach(var_b0b3a627e5fa71da in var_958812bec5c7f6ab) {
        foreach(var_858164e3672056f1 in var_5268ac3cffe823eb) {
          if(var_b0b3a627e5fa71da == var_858164e3672056f1) {
            matches = 1;
            break;
          }
        }

        if(matches) {
          break;
        }
      }

      if(var_5c6505c0659da91b) {
        if(matches) {
          entity delete();
        }

        continue;
      }

      if(!matches) {
        entity delete();
      }
    }
  }
}

function function_cd87fbce63057ef5(var_321c5ca3c34cf34d, allows) {
  dvar = hashcat(var_321c5ca3c34cf34d, "custom_script_gameobject_name_allow");

  if(isdvardefined(dvar)) {
    allows[allows.size] = getDvar(dvar);
  }
}