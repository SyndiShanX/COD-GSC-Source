/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_11083f13727030d8.gsc
**********************************************/

#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using scripts\mp\flags;
#using scripts\mp\persistence;

#namespace stats;

function initleaderboardstat(dataname, functionptr) {
  if(!isDefined(self.leaderboarddata[dataname])) {
    self.leaderboarddata[dataname] = 0;
  }

  if(!isDefined(level.leaderboardfunc)) {
    level.leaderboardfunc = [];
  }

  if(isDefined(functionptr)) {
    if(!isDefined(level.leaderboardfunc[dataname])) {
      level.leaderboardfunc[dataname] = functionptr;
    }
  }
}

function setextrascore0(newvalue, label) {
  if(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self)) {
    return;
  }

  if(newvalue >= 65000) {
    newvalue = 65000;
  }

  if(isDefined(label)) {
    self.var_e572cd214d369c5e = label;
  }

  self.extrascore0 = newvalue;
  self.pers["extrascore0"] = newvalue;
}

function setextrascore1(newvalue, label) {
  if(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self)) {
    return;
  }

  if(newvalue >= 65000) {
    newvalue = 65000;
  }

  if(isDefined(label)) {
    self.var_e572ce214d369e91 = label;
  }

  self.extrascore1 = newvalue;
  self.pers["extrascore1"] = newvalue;
}

function setextrascore2(newvalue, label) {
  if(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self)) {
    return;
  }

  if(newvalue >= 65000) {
    newvalue = 65000;
  }

  if(isDefined(label)) {
    self.var_e572cb214d3697f8 = label;
  }

  self.extrascore2 = newvalue;
  self.pers["extrascore2"] = newvalue;
}

function setextrascore3(newvalue, label) {
  if(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self)) {
    return;
  }

  if(newvalue >= 65000) {
    newvalue = 65000;
  }

  if(isDefined(label)) {
    self.var_e572cc214d369a2b = label;
  }

  self.extrascore3 = newvalue;
  self.pers["extrascore3"] = newvalue;
}

function setextrascore4(newvalue, label) {
  if(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self)) {
    return;
  }

  if(newvalue >= 65000) {
    newvalue = 65000;
  }

  if(isDefined(label)) {
    self.var_e572d1214d36a52a = label;
  }

  self.extrascore4 = newvalue;
  self.pers["extrascore4"] = newvalue;
}

function function_fe615555f60e88b9(newvalue, label) {
  if(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self)) {
    return;
  }

  if(newvalue >= 65000) {
    newvalue = 65000;
  }

  if(isDefined(label)) {
    self.var_e572d2214d36a75d = label;
  }

  self.extrascore5 = newvalue;
  self.pers["extrascore5"] = newvalue;
}

function function_b5c9b8b7fb9fdd5() {
  if(level.leagueplaymatch) {
    return % "leagueplayprogression";
  }

  if(level.var_309e3d9dac389de6 && getdvarint(@ "wz_leagueplay_progression_enabled", 0)) {
    return % "leagueplayprogression";
  }

  if(isDefined(level.gamemodebundle.var_fd1643bae3e85d78)) {
    return getxhashasset(level.gamemodebundle.var_fd1643bae3e85d78);
  }

  return % "mp";
}

function function_95e4ba41ca8b4b00() {
  if(level.var_309e3d9dac389de6 && getdvarint(@ "wz_leagueplay_progression_enabled", 0)) {
    return % "leagueplayprogression";
  }

  if(isDefined(level.gametypebundle.var_871a21f236322cb3)) {
    return getxhashasset(level.gametypebundle.var_871a21f236322cb3);
  }

  if(isDefined(level.gamemodebundle.var_fd1643bae3e85d78)) {
    return getxhashasset(level.gamemodebundle.var_fd1643bae3e85d78);
  }

  return % "mp";
}

function function_bc8423945d1c63e8() {
  if(level.var_309e3d9dac389de6 && getdvarint(@ "wz_leagueplay_progression_enabled", 0)) {
    return % "leagueplayprogression";
  }

  if(isDefined(level.gametypebundle.var_927b4fdfd0215fdb)) {
    return getxhashasset(level.gametypebundle.var_927b4fdfd0215fdb);
  }

  if(isDefined(level.gamemodebundle.var_927b4fdfd0215fdb)) {
    return getxhashasset(level.gamemodebundle.var_927b4fdfd0215fdb);
  }

  if(isDefined(level.gamemodebundle.var_fd1643bae3e85d78)) {
    return getxhashasset(level.gamemodebundle.var_fd1643bae3e85d78);
  }

  return % "mp";
}

function getplayerdataloadoutgroup() {
  if(level.leagueplaymatch && getdvarint(@ "leagueplay_loadouts_enabled", 0)) {
    var_f9c08bd78f159de7 = getDvar(@ "hash_95872fa44e72fbd0", "");

    if(var_f9c08bd78f159de7) {
      return var_f9c08bd78f159de7;
    }
  } else if(level.var_309e3d9dac389de6 && getdvarint(@ "wz_leagueplay_loadouts_enabled", 0)) {
    var_5eea31d29d780a1d = getDvar(@ "hash_4df94d22bfa5afd4", "");

    if(var_5eea31d29d780a1d) {
      return var_5eea31d29d780a1d;
    }
  }

  if(isDefined(level.gamemodebundle)) {
    if(level.onlinestatsenabled && isDefined(level.gamemodebundle.var_55cb8587c011b581)) {
      return level.gamemodebundle.var_55cb8587c011b581;
    } else if(!level.onlinestatsenabled && isDefined(level.gamemodebundle.var_dea10674b6e3b9cd)) {
      return level.gamemodebundle.var_dea10674b6e3b9cd;
    }
  }

  var_17328f24521fd00d = isbrgamemode();

  if(level.rankedmatch && (!game_utility_mp::isanymlgmatch() || getdvarint(@ "hash_6037589ac3376ef3", 0))) {
    if(var_17328f24521fd00d) {
      return "wzrankedloadouts";
    } else {
      return "rankedloadouts";
    }
  }

  if(var_17328f24521fd00d) {
    return "wzprivateloadouts";
  }

  return "privateloadouts";
}

function function_5ca021d0e2c32abd() {
  return level.loadoutsgroup;
}

function function_dd74265211d350d4() {
  return game_utility::getgametype() == "dmz" && getdvarint(@ "hash_bb9178da63ce4b9", 1) == 1;
}

function setplayerdatagroups() {
  level.var_6f9b00680ed002d8 = function_b5c9b8b7fb9fdd5();
  level.var_9a28881cd69ccb5f = function_95e4ba41ca8b4b00();
  level.var_cd0f81c4b3df62f7 = function_bc8423945d1c63e8();
  level.loadoutsgroup = getplayerdataloadoutgroup();
  level.loadoutdata = function_5ca021d0e2c32abd();
}

function canrecordcombatrecordstats() {
  if(game_utility::isinfectedgametype()) {
    return false;
  }

  if(isbrgamemode() && !flags::gameflag("prematch_done")) {
    return false;
  }

  return level.rankedmatch && !level.ignorescoring;
}

function getstreakrecordtype(streakname) {
  if(isenumvaluevalid(level.var_6f9b00680ed002d8, #"lethalscorestreakstatitems", streakname)) {
    return #"lethalscorestreakstats";
  }

  if(isenumvaluevalid(level.var_6f9b00680ed002d8, #"hash_bccce2d30d0cbd3e", streakname)) {
    return #"supportscorestreakstats";
  }
}

function function_ee7ea2a7c2c198f3(increment = 1, victim) {
  var_42a557281949174a = self;

  if(!isDefined(var_42a557281949174a)) {
    return;
  }

  var_42a557281949174a.kills = var_42a557281949174a.pers["kills"];

  if(isDefined(var_42a557281949174a.kills) && var_42a557281949174a.kills + increment < 15000) {
    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(var_42a557281949174a))) {
      if(isDefined(var_42a557281949174a.leaderboarddata["kills"])) {
        var_42a557281949174a.leaderboarddata["kills"] = var_42a557281949174a.leaderboarddata["kills"] + increment;
      }

      if(isDefined(level.leaderboardfunc["kills"])) {
        [[level.leaderboardfunc["kills"]]](var_42a557281949174a, increment);
      }

      assert(isint(increment) || isfloat(increment), "<dev string:x24>");

      if(isDefined(var_42a557281949174a.pers["kills"])) {
        var_42a557281949174a.pers["kills"] = var_42a557281949174a.pers["kills"] + increment;
      }
    }

    var_42a557281949174a.kills = var_42a557281949174a.pers["kills"];
    var_42a557281949174a persistence::statsetchild("round", "kills", var_42a557281949174a.kills, level.ignorekdrstats);
  }

  if(isDefined(victim)) {
    if(isagent(victim)) {
      if(!isDefined(var_42a557281949174a.pers["telemetry"].var_48dab5b723588759)) {
        var_42a557281949174a.pers["telemetry"].var_48dab5b723588759 = 0;
      }

      var_42a557281949174a.pers["telemetry"].var_48dab5b723588759 = var_42a557281949174a.pers["telemetry"].var_48dab5b723588759 + increment;
      return;
    }

    if(isbot(victim)) {
      if(!isDefined(var_42a557281949174a.pers["telemetry"].var_ed81f3cc699604d5)) {
        var_42a557281949174a.pers["telemetry"].var_ed81f3cc699604d5 = 0;
      }

      var_42a557281949174a.pers["telemetry"].var_ed81f3cc699604d5 = var_42a557281949174a.pers["telemetry"].var_ed81f3cc699604d5 + increment;
      return;
    }

    if(!isDefined(var_42a557281949174a.pers["telemetry"].var_feae33f052d5f171)) {
      var_42a557281949174a.pers["telemetry"].var_feae33f052d5f171 = 0;
    }

    var_42a557281949174a.pers["telemetry"].var_feae33f052d5f171 = var_42a557281949174a.pers["telemetry"].var_feae33f052d5f171 + increment;
  }
}