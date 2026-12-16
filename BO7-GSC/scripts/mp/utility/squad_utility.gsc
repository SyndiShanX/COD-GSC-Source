/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\utility\squad_utility.gsc
************************************************/

#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\utility\teams;

#namespace squad_utility;

function private autoexec __init__system__() {
  system::register(#"hash_1506d651f0d93ae7", undefined, undefined, &post_main);
}

function private post_main() {
  thread squad_utility_init();
}

function squad_utility_init() {
  utility::registersharedfunc(#"squad_utility", #"getsquadmembers", &getsquadmembers);

  if(utility::issharedfuncdefined(#"squad_utility", #"init")) {
    [[utility::getsharedfunc(#"squad_utility", #"init")]]();
  }
}

function getsquadmembers(team, aliveonly) {
  if(!isDefined(team) && !(isDefined(self) && isDefined(self.team))) {
    return [];
  }

  if(utility::issharedfuncdefined(#"squad_utility", #"hash_ca8a81a3ee73b2f6")) {
    return [[utility::getsharedfunc(#"squad_utility", #"hash_ca8a81a3ee73b2f6")]](team, aliveonly);
  }

  if(isDefined(team)) {
    var_b7a430ac6ac0a45e = aliveonly ? "alivePlayers" : "players";
    teammates = teams::getteamdata(team, var_b7a430ac6ac0a45e);

    if(isDefined(teammates)) {
      return teammates;
    }
  }

  return [];
}

function function_c0c042f61085310b(aliveonly) {
  squadmates = getsquadmembers(self.team, aliveonly);
  var_4ae65e852a5402d9 = utility::callsharedfunc(#"hash_7fb2e1e120e72d78", #"hash_9d96968e4defe402", self.team, self.sessionsquadid);

  if(isarray(var_4ae65e852a5402d9) && var_4ae65e852a5402d9.size > 0) {
    squadmates = arraycombineunique(var_4ae65e852a5402d9, squadmates);
  }

  if(squadmates.size <= 1) {
    return;
  }

  var_fbcdacbc86c740d4 = undefined;
  nearestdistsq = undefined;
  selforigin = self.origin;

  foreach(mate in squadmates) {
    if(mate == self) {
      continue;
    }

    if(!mate.origin) {
      continue;
    }

    distsq = distancesquared(selforigin, mate.origin);

    if(!var_fbcdacbc86c740d4 || distsq < nearestdistsq) {
      var_fbcdacbc86c740d4 = mate;
      nearestdistsq = distsq;
    }
  }

  return var_fbcdacbc86c740d4;
}

function getsquadalivecount(team, squadindex) {
  assert(isDefined(level.squaddata));
  assert(isDefined(level.squaddata[team]), "<dev string:x24>" + team);
  assert(isDefined(level.squaddata[team][squadindex]), "<dev string:x35>" + squadindex);

  if(!(isDefined(team) && isDefined(squadindex) && isDefined(level.squaddata[team][squadindex].players))) {
    return;
  }

  alivecount = 0;
  squadmembers = level.squaddata[team][squadindex].players;
  var_4ae65e852a5402d9 = utility::callsharedfunc(#"hash_7fb2e1e120e72d78", #"hash_9d96968e4defe402", team, squadindex);

  if(isarray(var_4ae65e852a5402d9) && var_4ae65e852a5402d9.size > 0) {
    squadmembers = arraycombineunique(var_4ae65e852a5402d9, squadmembers);
  }

  foreach(player in squadmembers) {
    if(isalive(player)) {
      alivecount++;
    }
  }

  return alivecount;
}

function function_9599490322af9407() {
  return level.maxsquadsize;
}

function getsquadleader(team, index) {
  if(!level.usesquadleader) {
    return;
  }

  if(!isDefined(level.squaddata[team][index])) {
    return;
  }

  return level.squaddata[team][index].squadleader;
}

function shouldmodesetsquads() {
  if(level.gametypebundle.issquadmode) {
    return 1;
  }

  if(isbrgamemode()) {
    if(utility::callsharedfunc(#"hash_d93593ad5fed1f13", #"isenabled")) {
      var_24a81510e3b3494f = utility::callsharedfunc(#"hash_d93593ad5fed1f13", #"getmaxassimilationteamsize");
      return (var_24a81510e3b3494f > 1);
    } else {
      return issquadmode();
    }
  }

  switch (level.gametype) {
    case #"hash_1e4846dca3ccf38":
    case #"hash_ca6516c10db2c95":
    case #"hash_25397d96e5bc8403":
    case #"hash_5ff8e011d5b9d1c8":
    case #"hash_7f9c384a34cc392f":
    case #"hash_8f01ce022684fbc8":
    case #"hash_9a6f07d0214a87db":
    case #"hash_a34aaabd92f0ff28":
    case #"hash_b7ddfbe1d0e2457a":
    case #"hash_b8aae84522ccf348":
    case #"hash_c065cef60f38490a":
    case #"hash_c4f97a56da3b7cde":
    case #"hash_c7f4420f385eeb3d":
    case #"hash_dcb9324af7bb9f35":
    case #"hash_fa2ae2f6bd652314":
      return issquadmode();
    default:
      return 0;
  }
}

function function_1df8c3bebd512a8c() {
  var_24738235084a4878 = 0;

  if(level.gametypebundle.var_24738235084a4878) {
    var_24738235084a4878 = 1;
  }

  return getdvarint(@ "hash_8713d15c2f16358a", var_24738235084a4878);
}

function issquadmode() {
  return level.maxsquadsize > 1;
}

function function_1cab5a91412434dd(team, index) {
  if(!isDefined(level.squaddata[team][index])) {
    return false;
  }

  squadsize = level.squaddata[team][index].players.size;
  var_4ae65e852a5402d9 = utility::callsharedfunc(#"hash_7fb2e1e120e72d78", #"hash_9d96968e4defe402", team, index);

  if(isarray(var_4ae65e852a5402d9) && var_4ae65e852a5402d9.size > 0) {
    squadsize += var_4ae65e852a5402d9.size;
  }

  return squadsize == level.maxsquadsize;
}

function function_6a77a8d0f8eb25b5(player1, player2) {
  var_32cdb742a2cc2c61 = player1 getsquadmembers(player1.team);
  return arraycontains(var_32cdb742a2cc2c61, player2);
}

function getsquadsize(player) {
  playerteam = player.team;
  playersquadindex = player.sessionsquadid;

  if(!(isDefined(playerteam) && isDefined(playersquadindex))) {
    return 0;
  }

  squadmembers = level.squaddata[playerteam][playersquadindex].players;
  var_4ae65e852a5402d9 = utility::callsharedfunc(#"hash_7fb2e1e120e72d78", #"hash_9d96968e4defe402", playerteam, playersquadindex);

  if(isarray(var_4ae65e852a5402d9) && var_4ae65e852a5402d9.size > 0) {
    squadmembers = arraycombineunique(var_4ae65e852a5402d9, squadmembers);
  }

  return squadmembers.size;
}

function function_9019b69d85af20ec() {
  var_49cb24c8621b10cf = 0;

  if(isDefined(level.gametypebundle)) {
    var_49cb24c8621b10cf = istrue(level.gametypebundle.var_4b6819fa0e2f84d);
  }

  return getdvarint(@ "scr_game_use_squad_ui", var_49cb24c8621b10cf);
}

function function_ed1cc36405244cd4(radius, var_d859a1aa09308c93) {
  assert(radius, "<dev string:x4c>");
  var_d26e82860d9e5bb6 = [];
  radius_sq = radius * radius;

  if(isbrgamemode()) {
    team = self.team;
  }

  squadmates = getsquadmembers(team, 1);

  foreach(player in squadmates) {
    if(var_d859a1aa09308c93 && player == self) {
      continue;
    }

    if(distancesquared(self.origin, player.origin) <= radius_sq) {
      var_d26e82860d9e5bb6[var_d26e82860d9e5bb6.size] = player;
    }
  }

  return var_d26e82860d9e5bb6;
}