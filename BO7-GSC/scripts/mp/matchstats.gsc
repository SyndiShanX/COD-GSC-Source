/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\matchstats.gsc
**************************************/

#using scripts\mp\flags;

#namespace matchstats;

function init() {
  if(!level.rankedmatch) {
    return;
  }

  level.matchstats = spawnStruct();
  level.matchstats.datawritten = 0;
  loadgamemodestatmap();
  thread watchplayerconnect();
  thread watchgameend();
  level.matchstats.enabled = 1;
}

function loadgamemodestatmap() {
  gametype = isbrgamemode() ? "br" : level.gametype;
  row = tablelookuprownum("mp/gameModeMatchStats.csv", 0, gametype);
  var_46a86101f7e54403 = level.matchstats;

  if(!isDefined(row) || row < 0) {
    println("<dev string:x24>");
    var_46a86101f7e54403.modestatsenabled = 0;
    return;
  }

  var_46a86101f7e54403.modestatsenabled = 1;
  var_46a86101f7e54403.modestatmap = [];

  for(columnindex = 1; columnindex < 7; columnindex++) {
    statname = tablelookupbyrow("mp/gameModeMatchStats.csv", row, columnindex);

    if(!isDefined(statname) || statname == "") {
      continue;
    }

    var_46a86101f7e54403.modestatmap[statname] = columnindex - 1;
  }
}

function watchplayerconnect() {
  while(true) {
    level waittill(#"connected", player);

    if(isai(player)) {
      continue;
    }

    player thread initplayer();
  }
}

function initplayer() {
  if(isDefined(self.pers["matchstats"])) {
    self.matchstats = self.pers["matchstats"];
    return;
  }

  self.matchstats = spawnStruct();
  var_610f555d57b53683 = self.matchstats;
  self.matchstats.values = [];
  self.matchstats.paths = [];
}

function watchgameend() {
  flags::levelflagwait("game_over");
  players = level.players;

  foreach(player in players) {
    if(!isDefined(player)) {
      continue;
    }

    player writeplayerinfo();
    waitframe();
  }

  level.matchstats.datawritten = 1;
}

function writeplayerinfo() {
  var_610f555d57b53683 = self.matchstats;

  if(!isDefined(var_610f555d57b53683)) {
    return;
  }

  assert(var_610f555d57b53683.paths.size == var_610f555d57b53683.values.size);

  foreach(statkey, value in var_610f555d57b53683.values) {
    patharray = var_610f555d57b53683.paths[statkey];

    switch (patharray.size) {
      case 1:
        self setplayerdata(level.var_6f9b00680ed002d8, "matchStats", patharray[0], value);
        break;
      case 2:
        self setplayerdata(level.var_6f9b00680ed002d8, "matchStats", patharray[0], patharray[1], value);
        break;
      case 3:
        self setplayerdata(level.var_6f9b00680ed002d8, "matchStats", patharray[0], patharray[1], patharray[2], value);
        break;
      case 4:
        self setplayerdata(level.var_6f9b00680ed002d8, "matchStats", patharray[0], patharray[1], patharray[2], patharray[3], value);
        break;
      case 5:
        self setplayerdata(level.var_6f9b00680ed002d8, "matchStats", patharray[0], patharray[1], patharray[2], patharray[3], patharray[4], value);
        break;
    }
  }
}

function getmatchstatpathkey(patharray) {
  pathstring = "";

  for(i = 0; i < patharray.size; i++) {
    if(isDefined(patharray[i])) {
      pathstring += patharray[i] + ".";
    }
  }

  return pathstring;
}

function setmatchstat(value, path1, path2, path3, path4, path5) {
  if(!arematchstatsenabled()) {
    return;
  }

  assert(!level.matchstats.datawritten, "<dev string:x6e>");
  patharray = [path1];

  if(isDefined(path2)) {
    patharray[patharray.size] = path2;
  }

  if(isDefined(path3)) {
    patharray[patharray.size] = path3;
  }

  if(isDefined(path4)) {
    patharray[patharray.size] = path4;
  }

  if(isDefined(path5)) {
    patharray[patharray.size] = path5;
  }

  pathkey = getmatchstatpathkey(patharray);
  self.matchstats.values[pathkey] = value;
  self.matchstats.paths[pathkey] = patharray;
}

function addtomatchstat(incrementamount, path1, path2, path3, path4, path5) {
  if(!arematchstatsenabled()) {
    return;
  }

  assert(!level.matchstats.datawritten, "<dev string:x6e>");

  if(!isDefined(incrementamount)) {
    incrementamount = 1;
  }

  patharray = [path1];

  if(isDefined(path2)) {
    patharray[patharray.size] = path2;
  }

  if(isDefined(path3)) {
    patharray[patharray.size] = path3;
  }

  if(isDefined(path4)) {
    patharray[patharray.size] = path4;
  }

  if(isDefined(path5)) {
    patharray[patharray.size] = path5;
  }

  pathkey = getmatchstatpathkey(patharray);

  if(!isDefined(self.matchstats.paths[pathkey])) {
    self.matchstats.values[pathkey] = incrementamount;
    self.matchstats.paths[pathkey] = patharray;
    return;
  }

  self.matchstats.values[pathkey] += incrementamount;
}

function getmatchstat(path1, path2, path3, path4, path5) {
  if(!arematchstatsenabled()) {
    return;
  }

  patharray = [path1, path2, path3, path4, path5];
  pathkey = getmatchstatpathkey(patharray);

  if(!isDefined(self.matchstats.values[pathkey])) {
    return 0;
  }

  return self.matchstats.values[pathkey];
}

function getmodestatindex(statname) {
  var_46a86101f7e54403 = level.matchstats;

  if(!isDefined(var_46a86101f7e54403.modestatsenabled)) {
    return;
  }

  return var_46a86101f7e54403.modestatmap[statname];
}

function setgamemodestat(statname, newvalue) {
  if(!arematchstatsenabled()) {
    return;
  }

  statindex = getmodestatindex(statname);

  if(!isDefined(statindex)) {
    assertmsg("<dev string:xb7>" + statname + "<dev string:xd6>");
    return;
  }

  setmatchstat(newvalue, "modeStats", statindex);
}

function addtogamemodestat(statname, incrementamount) {
  if(!arematchstatsenabled()) {
    return;
  }

  statindex = getmodestatindex(statname);

  if(!isDefined(statindex)) {
    assertmsg("<dev string:x112>" + statname + "<dev string:xd6>");
    return;
  }

  addtomatchstat(incrementamount, "modeStats", statindex);
}

function getgamemodestat(statname) {
  if(!arematchstatsenabled()) {
    return;
  }

  statindex = getmodestatindex(statname);

  if(!isDefined(statindex)) {
    assertmsg("<dev string:x112>" + statname + "<dev string:xd6>");
    return;
  }

  return getmatchstat("modeStats", statindex);
}

function arematchstatsenabled() {
  return isDefined(level.matchstats) && level.matchstats.enabled;
}