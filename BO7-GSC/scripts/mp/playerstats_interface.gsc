/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\playerstats_interface.gsc
************************************************/

#using scripts\mp\playerstats;

#namespace playerstats_interface;

function setplayerstat(value, path1, path2, path3, path4, path5, gamemode) {
  if(!areplayerstatsenabled(gamemode)) {
    return;
  }

  if(isai(self)) {
    return;
  }

  pathkey = playerstats::getplayerstatpathkey(path1, path2, path3, path4, path5);

  if(!playerstats::isstatwritable_internal(pathkey, gamemode)) {
    return;
  }

  playerstats::setplayerstat_internal(value, pathkey, path1, path2, path3, path4, path5, gamemode);
  playerstats::writeplayerstat(value, path1, path2, path3, path4, path5, gamemode);
  playerstats::updateparentratiosbuffered(pathkey, gamemode);
}

function setplayerstatbuffered(value, path1, path2, path3, path4, path5, gamemode) {
  if(!areplayerstatsenabled(gamemode)) {
    return;
  }

  if(isai(self)) {
    return;
  }

  pathkey = playerstats::getplayerstatpathkey(path1, path2, path3, path4, path5);

  if(!playerstats::isstatwritable_internal(pathkey, gamemode)) {
    return;
  }

  playerstats::setplayerstat_internal(value, pathkey, path1, path2, path3, path4, path5, gamemode);
  playerstats::flagstatforbufferedwrite(pathkey, gamemode);
  playerstats::updateparentratiosbuffered(pathkey, gamemode);
}

function addtoplayerstat(incrementamount, path1, path2, path3, path4, path5, gamemode) {
  if(!areplayerstatsenabled(gamemode)) {
    return;
  }

  if(isai(self)) {
    return;
  }

  if(game["practiceRound"]) {
    return;
  }

  if(!isDefined(incrementamount)) {
    incrementamount = 1;
  }

  pathkey = playerstats::getplayerstatpathkey(path1, path2, path3, path4, path5);

  if(!playerstats::isstatwritable_internal(pathkey, gamemode)) {
    return;
  }

  playerstats::addtoplayerstat_internal(incrementamount, pathkey, path1, path2, path3, path4, path5, gamemode);
  playerstats = function_e11e328ebfe147e(gamemode);
  playerstats::writeplayerstat(playerstats.values[pathkey], path1, path2, path3, path4, path5, gamemode);
  playerstats::updateparentratios(pathkey, gamemode);
}

function addtoplayerstatbuffered(incrementamount = 1, path1, path2, path3, path4, path5, gamemode) {
  if(!areplayerstatsenabled(gamemode)) {
    return;
  }

  if(isai(self)) {
    return;
  }

  pathkey = playerstats::getplayerstatpathkey(path1, path2, path3, path4, path5);

  if(!playerstats::isstatwritable_internal(pathkey, gamemode)) {
    return;
  }

  playerstats::addtoplayerstat_internal(incrementamount, pathkey, path1, path2, path3, path4, path5, gamemode);
  playerstats::flagstatforbufferedwrite(pathkey, gamemode);
  playerstats::updateparentratiosbuffered(pathkey, gamemode);
}

function getplayerstat(path1, path2, path3, path4, path5, gamemode) {
  if(!areplayerstatsenabled(gamemode)) {
    return;
  }

  if(isai(self)) {
    return 0;
  }

  playerstats = function_e11e328ebfe147e(gamemode);

  if(!isDefined(playerstats.values)) {
    return;
  }

  pathkey = playerstats::getplayerstatpathkey(path1, path2, path3, path4, path5);

  if(!isDefined(playerstats.values[pathkey])) {
    playerstats.values[pathkey] = playerstats::readplayerstat(path1, path2, path3, path4, path5, gamemode);
  }

  return playerstats.values[pathkey];
}

function areplayerstatsenabled(gamemode) {
  return function_39efb33b2ce235b4(gamemode).enabled;
}

function areplayerstatsreadonly(gamemode) {
  return function_39efb33b2ce235b4(gamemode).readonly > 0;
}

function makeallplayerstatsreadonly(gamemode) {
  globals = function_39efb33b2ce235b4(gamemode);
  globals.readonly++;
}

function makeallplayerstatswritable(gamemode) {
  globals = function_39efb33b2ce235b4(gamemode);
  assert(globals.readonly > 0, "<dev string:x24>");
  globals.readonly--;
}

function makeplayerstatreadonly(path1, path2, path3, path4, path5, gamemode) {
  pathkey = playerstats::getplayerstatpathkey(path1, path2, path3, path4, path5);
  return playerstats::modifystatwritability(pathkey, 0, gamemode);
}

function makeplayerstatwritable(path1, path2, path3, path4, path5, gamemode) {
  pathkey = playerstats::getplayerstatpathkey(path1, path2, path3, path4, path5);
  return playerstats::modifystatwritability(pathkey, 1, gamemode);
}

function isplayerstatwritable(path1, path2, path3, path4, path5, gamemode) {
  pathkey = playerstats::getplayerstatpathkey(path1, path2, path3, path4, path5);
  return playerstats::isstatwritable_internal(pathkey, gamemode);
}

function makeplayerstatgroupreadonly(statgroup, gamemode) {
  globals = function_39efb33b2ce235b4(gamemode);
  assert(isDefined(globals.statgroups[statgroup]), "<dev string:x7d>" + statgroup + "<dev string:xb8>");
  playerstats::modifystatgroupwritability(statgroup, 0, gamemode);
}

function makeplayerstatgroupwritable(statgroup, gamemode) {
  globals = function_39efb33b2ce235b4(gamemode);
  assert(isDefined(globals.statgroups[statgroup]), "<dev string:xba>" + statgroup + "<dev string:xb8>");
  playerstats::modifystatgroupwritability(statgroup, 1, gamemode);
}

function registerplayerstatratio(var_9f88431a7b4fad13, var_3a8b50e6561eba07, var_b317e339788a8f9b, gamemode) {
  globals = function_39efb33b2ce235b4(gamemode);
  var_d0a91d680873d219 = playerstats::getplayerstatpathkey(var_9f88431a7b4fad13[0], var_9f88431a7b4fad13[1], var_9f88431a7b4fad13[2], var_9f88431a7b4fad13[3], var_9f88431a7b4fad13[4]);
  globals.ratios[var_d0a91d680873d219] = [];
  globals.ratios[var_d0a91d680873d219]["numerator"] = var_3a8b50e6561eba07;
  globals.ratios[var_d0a91d680873d219]["denominator"] = var_b317e339788a8f9b;
  var_b69e0f4249c51ca5 = playerstats::getplayerstatpathkey(var_3a8b50e6561eba07[0], var_3a8b50e6561eba07[1], var_3a8b50e6561eba07[2], var_3a8b50e6561eba07[3], var_3a8b50e6561eba07[4]);
  var_7b232fad4818f991 = playerstats::getplayerstatpathkey(var_b317e339788a8f9b[0], var_b317e339788a8f9b[1], var_b317e339788a8f9b[2], var_b317e339788a8f9b[3], var_b317e339788a8f9b[4]);

  if(!isDefined(globals.ratiochildren[var_b69e0f4249c51ca5])) {
    globals.ratiochildren[var_b69e0f4249c51ca5] = [var_9f88431a7b4fad13];
  } else {
    globals.ratiochildren[var_b69e0f4249c51ca5][globals.ratiochildren[var_b69e0f4249c51ca5].size] = var_9f88431a7b4fad13;
  }

  if(!isDefined(globals.ratiochildren[var_7b232fad4818f991])) {
    globals.ratiochildren[var_7b232fad4818f991] = [var_9f88431a7b4fad13];
    return;
  }

  globals.ratiochildren[var_7b232fad4818f991][globals.ratiochildren[var_7b232fad4818f991].size] = var_9f88431a7b4fad13;
}

function function_39efb33b2ce235b4(gamemode) {
  if(gamemode == "zm") {
    return (level.var_cc0c7bf608489ed8 ? level.zmPlayerStats : undefined);
  }

  return level.onlinestatsenabled ? level.playerstats : undefined;
}

function function_e11e328ebfe147e(gamemode) {
  if(gamemode == "zm") {
    return (level.var_cc0c7bf608489ed8 ? self.zmPlayerStats : undefined);
  }

  return level.onlinestatsenabled ? self.playerstats : undefined;
}

function function_4b454cbef313e5f1(gamemode) {
  return gamemode == "zm" ? "zmPlayerStats" : "playerStats";
}