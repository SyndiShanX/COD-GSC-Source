/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\matchdata.gsc
**************************************/

#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using script_734dce84c468439b;
#using scripts\common\progression_utility;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\gamelogic;
#using scripts\mp\rank;
#using scripts\mp\weaponrank;

#namespace matchdata;

function init() {
  if(getdvarint(@ "online_matchdata_enabled") != 0 && !isDefined(game["gamestarted"])) {
    function_93240747a1cb691e();
    setmatchdata("commonMatchData", "map", level.script);

    if(game_utility::function_ae97372c83da7acc()) {
      tmp = game_utility::getgametype() + " hc";
      setmatchdata("commonMatchData", "gametype", tmp);
    } else {
      setmatchdata("commonMatchData", "gametype", game_utility::getgametype());
    }

    setmatchdata("commonMatchData", "build_version", getbuildversion());
    setmatchdata("commonMatchData", "build_number", getbuildnumber());
    setmatchdata("commonMatchData", "is_private_match", game_utility_mp::privatematch());
    setmatchdata("firstOvertimeRoundIndex", -1);

    if(game_utility_mp::ismlgmatch()) {
      setmatchdata("codESportsRules", 1);
    }
  }

  if(getdvarint(@ "online_matchdata_enabled") != 0) {
    if(isbrgamemode()) {
      level.maxlogclients = 200;
    } else {
      level.maxlogclients = 30;
    }
  } else {
    level.maxlogclients = 0;
  }

  level.maxlives = 475;
  level.maxnamelength = 26;
  level.maxgameevents = 250;
  level.maxkillstreaks = 64;
  level.maxkillstreaksavailable = 64;
  level.maxnumchallengesperplayer = 10;
  level.maxnumawardsperplayer = 10;
  level.maxsupersavailable = 50;
  level.maxsupersactivated = 50;
  level.maxsupersexpired = 50;
  level.matchdata_onroundend = &onroundend;
  level.matchdata_logkillstreakevent = &logkillstreakevent;
  level.matchdata_logattackerkillevent = &logattackerkillevent;
  level.matchdata_logvictimkillevent = &logvictimkillevent;
  level.matchdata_logmultikill = &logmultikill;
  level.matchdata_logplayerdata = &logplayerdata;
  level.matchdata_recordrecentlyplayeddata = &recordrecentlyplayeddata;
  level.matchdata_buildweaponrootlist = &weapon::buildweaponrootlist;
  level.matchdata_logchallenge = &logchallenge;
  level.matchdata_logaward = &logaward;
  level thread endofgamesummarylogger();
}

function onroundend() {
  level.endtimeutcseconds = getsystemtime();
  setmatchdata("commonMatchData", "utc_end_time_s", level.endtimeutcseconds);
  setmatchdata("commonMatchData", "player_count_end", level.players.size);
  setmatchdata("globalPlayerXpModifier", int(rank::getglobalrankxpmultiplier()));
  setmatchdata("globalWeaponXpModifier", int(weaponrank::getglobalweaponrankxpmultiplier()));
}

function getmatchstarttimeutc() {
  if(getdvarint(@ "online_matchdata_enabled") == 0) {
    return level.starttimeutcseconds;
  }

  return getmatchdata("commonMatchData", "utc_start_time_s");
}

function getmatchendtimeutc() {
  if(getdvarint(@ "online_matchdata_enabled") == 0) {
    return level.endtimeutcseconds;
  }

  return getmatchdata("commonMatchData", "utc_end_time_s");
}

function gettimefrommatchstart(basetime) {
  timefrom = basetime;

  if(isDefined(level.starttimefrommatchstart)) {
    timefrom -= level.starttimefrommatchstart;

    if(timefrom < 0) {
      timefrom = 0;
    }
  } else {
    timefrom = 0;
  }

  return timefrom;
}

function function_47550968a937b67e(basetime) {
  timefrom = basetime;

  if(isDefined(game["startTimeFromMatchStart"])) {
    timefrom -= game["startTimeFromMatchStart"];

    if(timefrom < 0) {
      timefrom = 0;
    }
  } else {
    timefrom = 0;
  }

  return timefrom;
}

function logkillstreakevent(event, position) {
  println("<dev string:x24>");
}

function logattackerkillevent(lifeid, eventref) {
  println("<dev string:x71>");
}

function logvictimkillevent(lifeid, eventref) {
  println("<dev string:xdc>");
}

function logmultikill(lifeid, multikillcount) {
  println("<dev string:x145>");
}

function monitorweaponfire() {
  self endon(#"death_or_disconnect");

  while(true) {
    self waittill(#"begin_firing");
    thread monitorweaponfiretime();
    weaponobj = self.lastdroppableweaponobj;
    weaponobj = weapon::mapweapon(weaponobj);
    thread gamelogic_mp::threadedsetweaponstatbyname(weaponobj, 1, "trigger_pulls");
  }
}

function monitorweaponfiretime() {
  self endon(#"disconnect");
  self.lastweaponfiretimestart = gettime();
  self notify(#"hash_e4a084059c35a660");
  self endon(#"hash_e4a084059c35a660");
  utility::waittill_any("end_firing", "death");
  self.lastweaponfiretimeend = gettime();
}

function ctgs_recordmatchstats() {
  if(!game_utility_mp::onlinestatsenabled()) {
    return;
  }

  if(!game_utility_mp::rankingenabled()) {
    return;
  }

  if(!self hasplayerdata()) {
    return;
  }

  gamemode = game_utility::getgametype();
  kills = self.pers["kills"];
  deaths = self.pers["deaths"];
  headshots = self.pers["headshots"];
  assists = self.pers["assists"];
  suicides = self.pers["suicides"];
  score = self.pers["score"];
  rankxp = rank::getrankxp();
  rank = progression_utility::getrankforxp(rankxp);
  timejoined = self.pers["telemetry"].utc_connect_time_s;
  timeplayed = getsystemtime() - timejoined;
  self ctgsreportusermatchstats(gamemode, kills, deaths, headshots, assists, suicides, score, rank, timeplayed);
}

function logplayerdata(disconnectreason) {
  if(!isvalidclient(self)) {
    return;
  }

  ctgs_recordmatchstats();
  self sendclientnetworktelemetry();
  self sendcollectedclientanticheatdata();

  if(isbrgamemode()) {
    return;
  }

  shots = 0;
  hits = 0;

  foreach(datastruct in self.pers["matchdataWeaponStats"]) {
    var_94aede646cebd2fb = 0;
    var_870dd3794e5989b8 = 0;
    vardeaths = 0;
    varheadshots = 0;
    varhits = 0;
    varkills = 0;
    var_f65c04dd6e632638 = 0;
    varshots = 0;
    vartimeused = 0;
    vardamage = 0;
    varfriendlydamage = 0;

    if(isenumvaluevalid("common", "LoadoutWeapon", datastruct.weapon)) {
      var_94aede646cebd2fb = self getplayerdata(level.loadoutsgroup, "squadMembers", "weapon_xp", datastruct.weapon);
    }

    foreach(statname, value in datastruct.stats) {
      if(statname == "deaths") {
        vardeaths += value;
      }

      if(statname == "headshots") {
        varheadshots += value;
      }

      if(statname == "hits") {
        varhits += value;
        hits += value;
      }

      if(statname == "ads_kills") {
        var_f65c04dd6e632638 += value;
      }

      if(statname == "kills") {
        varkills += value;
      }

      if(statname == "shots") {
        varshots += value;
        shots += value;
      }

      if(statname == "xp_earned") {
        var_870dd3794e5989b8 += value;
      }

      if(statname == "damage") {
        vardamage += value;
      }

      if(statname == "friendly_fire_damage") {
        varfriendlydamage += value;
      }
    }

    self dlog_recordplayerevent("dlog_event_mp_player_weapon_stats", ["weapon", datastruct.weapon, "variant_id", datastruct.variantid, "loadout_index", datastruct.loadoutindex, "starting_weapon_xp", var_94aede646cebd2fb, "xp_earned", var_870dd3794e5989b8, "deaths", vardeaths, "headshots", varheadshots, "hits", varhits, "kills", varkills, "ads_kills", var_f65c04dd6e632638, "shots", varshots, "timeUsed", vartimeused, "damage", vardamage, "friendly_fire_damage", varfriendlydamage]);
  }
}

function endofgamesummarylogger() {
  level waittill(#"game_ended", winner);

  if(level.var_42440e0ca1525e31) {
    return;
  }

  foreach(player in level.players) {
    wait 0.05;

    if(!isDefined(player)) {
      continue;
    }

    function_5a1951caa8fc2b02(player);
  }
}

function function_5a1951caa8fc2b02(player) {
  if(isDefined(player.challengescompleted)) {
    player setplayerdata("common", "round", "challengeNumCompleted", player.challengescompleted.size);
  } else {
    player setplayerdata("common", "round", "challengeNumCompleted", 0);
  }

  for(i = 0; i < 20; i++) {
    if(isDefined(player.challengescompleted[i]) && player.challengescompleted[i] != "ch_prestige" && !issubstr(player.challengescompleted[i], "_daily") && !issubstr(player.challengescompleted[i], "_weekly")) {
      player setplayerdata("common", "round", "challengesCompleted", i, player.challengescompleted[i]);
      continue;
    }

    player setplayerdata("common", "round", "challengesCompleted", i, "ch_none");
  }

  current_map = tolower(getDvar(@ "g_mapname"));
  gametype = level.gametypebundle.var_fb4d0268626c6d18 ? level.gametypebundle.namekey : game_utility_mp::getbasegametype();
  player setplayerdata("common", "round", "gameMode", gametype);
  player setplayerdata("common", "round", "map", current_map);
}

function recordrecentlyplayeddata() {
  if(game_utility_mp::matchmakinggame()) {
    currentmap = tolower(getDvar(@ "g_mapname"));

    foreach(player in level.players) {
      for(i = 4; i > 0; i--) {
        map = player getplayerdata(level.var_6f9b00680ed002d8, "mapsPlayed", i - 1);
        player setplayerdata(level.var_6f9b00680ed002d8, "mapsPlayed", i, map);
      }

      player setplayerdata(level.var_6f9b00680ed002d8, "mapsPlayed", 0, currentmap);
    }
  }
}

function isvalidclient(client) {
  if(game["isLaunchChunk"]) {
    return false;
  }

  if(!isDefined(client)) {
    return false;
  } else if(isagent(client)) {
    return false;
  } else if(!isPlayer(client)) {
    return false;
  }

  return true;
}

function canlogclient(client) {
  if(isvalidclient(client)) {
    return (client.clientid < level.maxlogclients);
  }

  return 0;
}

function canloglife(lifeid) {
  return lifeid < level.maxlives;
}

function logchallenge(challengename, tier) {
  println("<dev string:x168>");
}

function logaward(awardname) {
  if(!isvalidclient(self)) {
    return;
  }

  if(isbot(self) || istestclient(self) || isai(self)) {
    return;
  }

  time_ms = gettimefrommatchstart(gettime());

  if(isxhash(awardname)) {
    awardname = getxhashhexname(awardname);
  }

  self dlog_recordplayerevent("dlog_event_player_award", ["time_ms_from_match_start", time_ms, "award", awardname]);
}