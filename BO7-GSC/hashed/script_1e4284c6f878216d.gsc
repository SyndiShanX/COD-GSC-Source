/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1e4284c6f878216d.gsc
**********************************************/

#using script_49e4a4c208f44b76;
#using scripts\mp\codcasterclientmatchdata;

#namespace cash;

function playersetplunderomnvar(value) {
  assert(isDefined(value));

  if(!isDefined(value)) {
    return;
  }

  squadmemberindex = self.sessionuimemberindex;

  if(!(isDefined(squadmemberindex) && isDefined(self.team)) || self.isdisconnecting || squadmemberindex < 0 || squadmemberindex >= level.maxsquadsize) {
    return;
  }

  if(game_utility::function_a43ada404e8c591f()) {
    self setclientomnvar("ui_cash_squad_index_" + squadmemberindex, value);
  } else {
    squadmates = level.teamdata[self.team]["players"];

    if(isDefined(level.squaddata[self.team][self.sessionsquadid])) {
      squadmates = level.squaddata[self.team][self.sessionsquadid].players;
    }

    foreach(player in squadmates) {
      if(isDefined(player)) {
        player setclientomnvar("ui_cash_squad_index_" + squadmemberindex, value);
      }
    }
  }

  if(level.codcasterenabled && !self iscodcaster()) {
    codcasterclientmatchdata::function_ee35d29284860183(19, value);
  }

  self setclientomnvar("ui_cash_my_player", value);
}

function function_eb5a5549b0c6ecde(value, var_8cc12de13686f4e7 = 0) {
  assert(isDefined(value));

  if(!isDefined(value)) {
    return;
  }

  if(!var_8cc12de13686f4e7 && isDefined(self.var_3b6b25040b264bd0) && self.var_3b6b25040b264bd0 == value) {
    return;
  }

  squadmemberindex = self.sessionuimemberindex;

  if(!(isDefined(squadmemberindex) && isDefined(self.team)) || self.isdisconnecting) {
    return;
  }

  if(squadmemberindex >= level.var_b781dca6a607a0d) {
    return;
  }

  if(!isDefined(level.var_b781dca6a607a0d) && squadmemberindex >= level.maxsquadsize) {
    return;
  }

  if(squadmemberindex < 0) {
    return;
  }

  if(game_utility::function_a43ada404e8c591f()) {
    self setclientomnvar("ui_zm_essence_squad_index_" + squadmemberindex, value);
  } else {
    squadmates = level.teamdata[self.team]["players"];

    if(isDefined(level.squaddata[self.team][self.sessionsquadid])) {
      squadmates = level.squaddata[self.team][self.sessionsquadid].players;
    }

    foreach(player in squadmates) {
      player setclientomnvar("ui_zm_essence_squad_index_" + squadmemberindex, value);
    }
  }

  self.var_3b6b25040b264bd0 = value;
}

function function_3909082084ad6974() {
  if(!isDefined(self.plundercount)) {
    self.plundercount = 0;
  }

  if(isDefined(self.team) && !game_utility::function_a43ada404e8c591f()) {
    squadmates = level.teamdata[self.team]["players"];

    if(isDefined(level.squaddata[self.team][self.sessionsquadid])) {
      squadmates = level.squaddata[self.team][self.sessionsquadid].players;
    }

    foreach(player in squadmates) {
      squadmemberindex = player.sessionuimemberindex;

      if(self != player && isDefined(squadmemberindex)) {
        value = player getclientomnvar("ui_cash_squad_index_" + squadmemberindex);
        self setclientomnvar("ui_cash_squad_index_" + squadmemberindex, value);
        var_85452e31e7dd5d31 = player getclientomnvar("ui_zm_essence_squad_index_" + squadmemberindex);
        self setclientomnvar("ui_zm_essence_squad_index_" + squadmemberindex, var_85452e31e7dd5d31);
      }
    }
  }
}