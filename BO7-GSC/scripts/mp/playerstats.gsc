/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\playerstats.gsc
**************************************/

#using script_353e34c229ca1589;
#using scripts\common\utility;
#using scripts\mp\flags;
#using scripts\mp\playerstats_interface;

#namespace playerstats;

function init() {
  utility::registersharedfunc(#"player", #"hash_d89fce013242f931", &initplayer);

  if(!level.onlinestatsenabled) {
    return;
  }

  level.playerstats = function_3d300f501f20e5aa();
  playerstats_interface::registerplayerstatratio(["combatStats", "kdRatio"], ["combatStats", "kills"], ["combatStats", "deaths"]);
  playerstats_interface::registerplayerstatratio(["combatStats", "accuracy"], ["combatStats", "hits"], ["combatStats", "totalShots"]);
  playerstats_interface::registerplayerstatratio(["matchStats", "winLossRatio"], ["matchStats", "wins"], ["matchStats", "losses"]);
  addtostatgroup("kdr", "combatStats", "kills");
  addtostatgroup("kdr", "combatStats", "deaths");
  addtostatgroup("kdr", "combatStats", "kdRatio");
  addtostatgroup("winLoss", "matchStats", "wins");
  addtostatgroup("winLoss", "matchStats", "losses");
  addtostatgroup("winLoss", "matchStats", "winLossRatio");
  addtostatgroup("winLoss", "matchStats", "winStreak");
  addtostatgroup("winLoss", "matchStats", "ties");
  addtostatgroup("losses", "matchStats", "losses");
}

function function_3d300f501f20e5aa() {
  globals = spawnStruct();
  globals.statgroups = [];
  globals.disabledstats = [];
  globals.enabled = 1;
  globals.readonly = 0;
  globals.ratios = [];
  globals.ratiochildren = [];
  globals.disabledpaths = [];
  return globals;
}

function initplayer() {
  if(!level.onlinestatsenabled) {
    return;
  }

  if(isDefined(self.pers["playerstats"])) {
    self.playerstats = self.pers["playerstats"];
  } else {
    self.playerstats = function_66626e35d76bc952();
  }

  if(!game_utility_mp::runleanthreadmode()) {
    thread bufferedstatwritethink();
  }
}

function function_66626e35d76bc952() {
  playerstats = spawnStruct();
  playerstats.values = [];
  playerstats.paths = [];
  playerstats.bufferedstats = [];
  return playerstats;
}

function bufferedstatwritethink(gamemode) {
  self endon(#"disconnect");

  while(!flags::levelflag("game_over")) {
    writebufferedstats(gamemode);
    wait 2;
  }

  writebufferedstats(gamemode);
}

function writebufferedstats(gamemode) {
  if(isai(self)) {
    return;
  }

  playerstats = playerstats_interface::function_e11e328ebfe147e(gamemode);

  foreach(pathkey, unused in playerstats.bufferedstats) {
    patharray = playerstats.paths[pathkey];
    value = playerstats.values[pathkey];
    writeplayerstat(value, patharray[0], patharray[1], patharray[2], patharray[3], patharray[4], gamemode);
  }

  playerstats.bufferedstats = [];
}

function getplayerstatpathkey(path1, path2, path3, path4, path5) {
  pathstring = "";

  if(isDefined(path5)) {
    pathstring = path1 + "." + path2 + "." + path3 + "." + path4 + "." + path5;
  } else if(isDefined(path4)) {
    pathstring = path1 + "." + path2 + "." + path3 + "." + path4;
  } else if(isDefined(path3)) {
    pathstring = path1 + "." + path2 + "." + path3;
  } else if(isDefined(path2)) {
    pathstring = path1 + "." + path2;
  } else if(isDefined(path1)) {
    pathstring = path1;
  }

  return pathstring;
}

function writeplayerstat(value, path1, path2, path3, path4, path5, gamemode) {
  var_ad9bdfc068517e0d = playerstats_interface::function_4b454cbef313e5f1(gamemode);

  if(isDefined(path5)) {
    self setplayerdata(level.var_6f9b00680ed002d8, var_ad9bdfc068517e0d, path1, path2, path3, path4, path5, value);
    return;
  }

  if(isDefined(path4)) {
    self setplayerdata(level.var_6f9b00680ed002d8, var_ad9bdfc068517e0d, path1, path2, path3, path4, value);
    return;
  }

  if(isDefined(path3)) {
    self setplayerdata(level.var_6f9b00680ed002d8, var_ad9bdfc068517e0d, path1, path2, path3, value);
    return;
  }

  if(isDefined(path2)) {
    self setplayerdata(level.var_6f9b00680ed002d8, var_ad9bdfc068517e0d, path1, path2, value);
    return;
  }

  if(isDefined(path1)) {
    self setplayerdata(level.var_6f9b00680ed002d8, var_ad9bdfc068517e0d, path1, value);
  }
}

function readplayerstat(path1, path2, path3, path4, path5, gamemode) {
  var_ad9bdfc068517e0d = playerstats_interface::function_4b454cbef313e5f1(gamemode);

  if(isDefined(path5)) {
    return self getplayerdata(level.var_6f9b00680ed002d8, var_ad9bdfc068517e0d, path1, path2, path3, path4, path5);
  }

  if(isDefined(path4)) {
    return self getplayerdata(level.var_6f9b00680ed002d8, var_ad9bdfc068517e0d, path1, path2, path3, path4);
  }

  if(isDefined(path3)) {
    return self getplayerdata(level.var_6f9b00680ed002d8, var_ad9bdfc068517e0d, path1, path2, path3);
  }

  if(isDefined(path2)) {
    return self getplayerdata(level.var_6f9b00680ed002d8, var_ad9bdfc068517e0d, path1, path2);
  }

  if(isDefined(path1)) {
    return self getplayerdata(level.var_6f9b00680ed002d8, var_ad9bdfc068517e0d, path1);
  }
}

function flagstatforbufferedwrite(pathkey, gamemode) {
  playerstats = playerstats_interface::function_e11e328ebfe147e(gamemode);

  if(flags::levelflag("game_over")) {
    patharray = playerstats.paths[pathkey];
    value = playerstats.values[pathkey];
    writeplayerstat(value, patharray[0], patharray[1], patharray[2], patharray[3], patharray[4], gamemode);
    return;
  }

  playerstats.bufferedstats[pathkey] = 1;
}

function setplayerstat_internal(value, pathkey, path1, path2, path3, path4, path5, gamemode) {
  playerstats = playerstats_interface::function_e11e328ebfe147e(gamemode);
  playerstats.values[pathkey] = value;

  if(!isDefined(playerstats.paths[pathkey])) {
    playerstats.paths[pathkey] = [path1, path2, path3, path4, path5];
  }
}

function addtoplayerstat_internal(incrementamount, pathkey, path1, path2, path3, path4, path5, gamemode) {
  playerstats = playerstats_interface::function_e11e328ebfe147e(gamemode);

  if(!isDefined(playerstats.paths[pathkey])) {
    playerdatavalue = readplayerstat(path1, path2, path3, path4, path5, gamemode);
    playerstats.values[pathkey] = playerdatavalue + incrementamount;
    playerstats.paths[pathkey] = [path1, path2, path3, path4, path5];
    return;
  }

  playerstats.values[pathkey] += incrementamount;
}

function modifystatwritability(pathkey, writable, gamemode) {
  globals = playerstats_interface::function_39efb33b2ce235b4(gamemode);

  if(writable) {
    assert(globals.disabledstats[pathkey] > 0, "<dev string:x24>");
    globals.disabledstats[pathkey]--;

    if(globals.disabledstats[pathkey] <= 0) {
      globals.disabledstats[pathkey] = undefined;
    }

    return;
  }

  if(!isDefined(globals.disabledstats[pathkey])) {
    globals.disabledstats[pathkey] = 1;
    return;
  }

  globals.disabledstats[pathkey]++;
}

function isstatwritable_internal(pathkey, gamemode) {
  if(playerstats_interface::areplayerstatsreadonly(gamemode)) {
    return false;
  }

  globals = playerstats_interface::function_39efb33b2ce235b4(gamemode);
  assert(isDefined(globals));
  return !isDefined(globals.disabledstats[pathkey]);
}

function addtostatgroup(statgroup, path1, path2, path3, path4, path5, gamemode) {
  globals = playerstats_interface::function_39efb33b2ce235b4(gamemode);
  pathkey = getplayerstatpathkey(path1, path2, path3, path4, path5);

  if(!isDefined(globals.statgroups[statgroup])) {
    globals.statgroups[statgroup] = [];
  }

  globals.statgroups[statgroup][globals.statgroups[statgroup].size] = pathkey;
}

function modifystatgroupwritability(statgroup, writable, gamemode) {
  globals = playerstats_interface::function_39efb33b2ce235b4(gamemode);

  foreach(pathkey in globals.statgroups[statgroup]) {
    modifystatwritability(pathkey, writable, gamemode);
  }
}

function calculateplayerstatratio(path1, path2, path3, path4, path5, gamemode) {
  if(!playerstats_interface::areplayerstatsenabled(gamemode)) {
    return;
  }

  globals = playerstats_interface::function_39efb33b2ce235b4(gamemode);
  pathkey = getplayerstatpathkey(path1, path2, path3, path4, path5);

  if(!isDefined(globals.ratios[pathkey])) {
    assertmsg("<dev string:x72>" + pathkey + "<dev string:xa2>");
  }

  if(!isstatwritable_internal(pathkey, gamemode)) {
    return;
  }

  numarray = globals.ratios[pathkey]["numerator"];
  denomarray = globals.ratios[pathkey]["denominator"];
  numerator = playerstats_interface::getplayerstat(numarray[0], numarray[1], numarray[2], numarray[3], numarray[4], gamemode);
  denominator = playerstats_interface::getplayerstat(denomarray[0], denomarray[1], denomarray[2], denomarray[3], denomarray[4], gamemode);

  if(denominator == 0) {
    denominator = 1;
  }

  return numerator / denominator;
}

function updateplayerstatratio(path1, path2, path3, path4, path5, gamemode) {
  value = calculateplayerstatratio(path1, path2, path3, path4, path5, gamemode);
  playerstats_interface::setplayerstat(value, path1, path2, path3, path4, path5, gamemode);
}

function updateplayerstatratiobuffered(path1, path2, path3, path4, path5, gamemode) {
  value = calculateplayerstatratio(path1, path2, path3, path4, path5, gamemode);
  playerstats_interface::setplayerstatbuffered(value, path1, path2, path3, path4, path5, gamemode);
}

function updateparentratios(var_a7dbdacf58d4234b, gamemode) {
  globals = playerstats_interface::function_39efb33b2ce235b4(gamemode);

  if(!isDefined(globals.ratiochildren[var_a7dbdacf58d4234b])) {
    return;
  }

  foreach(var_38774812caeab256 in globals.ratiochildren[var_a7dbdacf58d4234b]) {
    updateplayerstatratio(var_38774812caeab256[0], var_38774812caeab256[1], var_38774812caeab256[2], var_38774812caeab256[3], var_38774812caeab256[4], gamemode);
  }
}

function updateparentratiosbuffered(var_a7dbdacf58d4234b, gamemode) {
  globals = playerstats_interface::function_39efb33b2ce235b4(gamemode);

  if(!isDefined(globals.ratiochildren[var_a7dbdacf58d4234b])) {
    return;
  }

  foreach(var_38774812caeab256 in globals.ratiochildren[var_a7dbdacf58d4234b]) {
    updateplayerstatratiobuffered(var_38774812caeab256[0], var_38774812caeab256[1], var_38774812caeab256[2], var_38774812caeab256[3], var_38774812caeab256[4], gamemode);
  }
}