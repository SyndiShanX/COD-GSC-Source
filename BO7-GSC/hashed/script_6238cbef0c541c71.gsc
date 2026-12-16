/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6238cbef0c541c71.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_2c40cbd3cca0a1d7;

function function_f93f570e9f229858() {
  assert(!isDefined(self.threatlist), "<dev string:x24>");
  self.threatlist = [];
  self.var_914f224900f864e8 = undefined;
  self.var_dffce5f0eeb96ff0 = undefined;
}

function function_9df30f252e7d31e9(var_31f17a3c3dc3de44, num) {
  players = [];

  if(!isDefined(num)) {
    num = 1;
  }

  foreach(var_b8473dbe73f190c2 in self.threatlist) {
    if(self[[var_31f17a3c3dc3de44]](var_b8473dbe73f190c2.player)) {
      players[players.size] = var_b8473dbe73f190c2.player;

      if(players.size >= num) {
        break;
      }
    }
  }

  if(num == 1 && players.size > 0) {
    return players[0];
  }

  return players.size == 0 ? undefined : players;
}

function function_2fc87c5e05aa88d5(player, value, ignoredist) {
  if(!(isDefined(player) && isDefined(player.guid))) {
    return;
  }

  if(!isDefined(self.threatlist[player.guid])) {
    self.threatlist[player.guid] = spawnStruct();
    self.threatlist[player.guid].player = player;
    self.threatlist[player.guid].threat = 0;
    self.threatlist[player.guid].ignoredist = 0;
  }

  if(self.threatlist[player.guid].player != player) {
    self.threatlist[player.guid].player = player;
  }

  if(ignoredist) {
    self.threatlist[player.guid].ignoredist = ignoredist;
  }

  if(!(isDefined(self.var_914f224900f864e8) && isDefined(self.var_dffce5f0eeb96ff0))) {
    self.var_914f224900f864e8 = player.guid;
    self.var_dffce5f0eeb96ff0 = player.guid;
  } else if(!isDefined(self.threatlist[player.guid].up) && !isDefined(self.threatlist[player.guid].down) && self.var_dffce5f0eeb96ff0 != player.guid) {
    self.threatlist[self.var_914f224900f864e8].down = player.guid;
    self.threatlist[player.guid].up = self.var_914f224900f864e8;
    self.var_914f224900f864e8 = player.guid;
  }

  self.threatlist[player.guid].threat += value;

  if(value > 0) {
    if(self.var_dffce5f0eeb96ff0 == player.guid) {
      return;
    }

    checkid = self.threatlist[player.guid].up;
    checkedids = [];

    while(self.threatlist[checkid].threat < self.threatlist[player.guid].threat) {
      if(arraycontains(checkedids, checkid)) {
        self.threatlist = [];
        self.var_dffce5f0eeb96ff0 = undefined;
        self.var_914f224900f864e8 = undefined;
        return;
      }

      checkedids[checkedids.size] = checkid;
      checkid = self.threatlist[checkid].up;
    }

    if(checkid != self.threatlist[player.guid].up) {
      function_a53ad3f1b4769ef7(player.guid);
      function_a066b6bd6c379f96(player.guid, checkid);
    }

    return;
  }

  if(self.threatlist[player.guid].threat <= 0) {
    function_a53ad3f1b4769ef7(player.guid);
    return;
  }

  if(self.var_914f224900f864e8 == player.guid) {
    return;
  }

  checkid = self.threatlist[player.guid].down;
  checkedids = [];

  while(self.threatlist[checkid].threat > self.threatlist[player.guid].threat) {
    if(arraycontains(checkedids, checkid)) {
      self.threatlist = [];
      self.var_dffce5f0eeb96ff0 = undefined;
      self.var_914f224900f864e8 = undefined;
      return;
    }

    checkedids[checkedids.size] = checkid;
    checkid = self.threatlist[checkid].down;
  }

  if(checkid != self.threatlist[player.guid].down) {
    function_a53ad3f1b4769ef7(player.guid);
    function_a066b6bd6c379f96(player.guid, self.threatlist[checkid].up);
  }
}

function private function_a53ad3f1b4769ef7(guid) {
  if(self.var_dffce5f0eeb96ff0 == guid && self.var_914f224900f864e8 == guid) {
    self.var_dffce5f0eeb96ff0 = undefined;
    self.var_914f224900f864e8 = undefined;
    return;
  }

  if(isDefined(self.threatlist[guid].down)) {
    if(!isDefined(self.threatlist[guid].up)) {
      self.var_dffce5f0eeb96ff0 = self.threatlist[guid].down;
    }

    self.threatlist[self.threatlist[guid].down].up = self.threatlist[guid].up;
  }

  if(isDefined(self.threatlist[guid].up)) {
    if(!isDefined(self.threatlist[guid].down)) {
      self.var_914f224900f864e8 = self.threatlist[guid].up;
    }

    self.threatlist[self.threatlist[guid].up].down = self.threatlist[guid].down;
  }
}

function private function_a066b6bd6c379f96(guid, guidbefore) {
  if(!isDefined(guidbefore)) {
    self.threatlist[self.var_dffce5f0eeb96ff0].up = guid;
    self.threatlist[guid].down = self.var_dffce5f0eeb96ff0;
    self.threatlist[guid].up = undefined;
    self.var_dffce5f0eeb96ff0 = guid;
    return;
  }

  if(isDefined(self.threatlist[guidbefore].down)) {
    self.threatlist[self.threatlist[guidbefore].down].up = guid;
  }

  self.threatlist[guid].down = self.threatlist[guidbefore].down;
  self.threatlist[guidbefore].down = guid;
  self.threatlist[guid].up = guidbefore;

  if(!isDefined(self.threatlist[guid].down)) {
    self.var_914f224900f864e8 = guid;
  }
}

function function_b4add70e0100a9ea() {
  while(true) {
    foreach(agent in level.agentarray) {
      if(!isDefined(agent.guid)) {
        continue;
      }

      if(utility::percent_chance(50)) {
        function_2fc87c5e05aa88d5(agent, randomint(400));
      }
    }

    wait 1;
  }
}

# /