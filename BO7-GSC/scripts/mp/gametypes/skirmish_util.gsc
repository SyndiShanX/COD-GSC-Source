/**************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\skirmish_util.gsc
**************************************************/

#using script_11083f13727030d8;
#using scripts\mp\common\equipment\grappling_hook.gsc;
#using script_194f8050b4a6d3a1;
#using script_3c8ea7f78632414c;
#using script_49ad4836e54c2e6b;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\gametypes\skirmish_bounty.gsc;
#using script_7af4b8f37e520205;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\gameobjects;
#using scripts\mp\gamescore;
#using scripts\mp\hud_message;
#using scripts\mp\objidpoolmanager;

#namespace skirmish_util;

function function_27e85aa699653fa1(var_37102807505a05e2, var_a88f943caf3ae831, objid) {
  var_a5e839d615113421 = isDefined(var_a88f943caf3ae831);

  if(function_afc407a06438534e(self)) {
    var_37102807505a05e2 += "_hot";

    if(var_a5e839d615113421) {
      var_a88f943caf3ae831 += "_hot";
    }
  }

  gameobjects::setobjectivestatusicons(var_37102807505a05e2, var_a88f943caf3ae831, objid);
  objidpoolmanager::function_a9c7f671147b1e21(self.objidnum, level.var_1552790994371de7);
}

function function_afc407a06438534e(gameobject) {
  return level.var_85b177faa9935b2a.running[gameobject.activitytype][gameobject.activityname].var_51f5a92414c2f4f8;
}

function function_9bc92b9d0f473f97(teamscore, scoreeventname, var_b0d9dc17393ef989) {
  if(scoreeventname) {
    if(var_b0d9dc17393ef989.team && level.var_45f6a6e0fdf53f22) {
      foreach(player in teams::getteamdata(var_b0d9dc17393ef989.team, "players")) {
        player thread points::doscoreevent(getxhash(scoreeventname));
      }
    } else if(isPlayer(var_b0d9dc17393ef989)) {
      var_b0d9dc17393ef989 points::doscoreevent(getxhash(scoreeventname));
    }

    if(var_b0d9dc17393ef989.team && teamscore) {
      function_2c1f06acea1703d6(var_b0d9dc17393ef989.team, teamscore, scoreeventname);
    }
  }

  if(!var_b0d9dc17393ef989.team) {
    return;
  }

  level gamescore::giveteamscoreforobjective(var_b0d9dc17393ef989.team, teamscore);
  function_832b8e2dbca95a6b();

  if(level.var_bd070f6dcd0b310e) {
    skirmish_bounty::function_98bac91f9c3ec633(var_b0d9dc17393ef989.team, var_b0d9dc17393ef989.sessionsquadid);
  }
}

function function_55c12155a11106a0(player) {
  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
    if(isDefined(player.leaderboarddata["objectives_completed"])) {
      player.leaderboarddata["objectives_completed"] = player.leaderboarddata["objectives_completed"] + 1;
    }

    if(isDefined(level.leaderboardfunc["objectives_completed"])) {
      [[level.leaderboardfunc["objectives_completed"]]](player, 1);
    }

    assert(isint(1) || isfloat(1), "<dev string:x24>");

    if(isDefined(player.pers["objectives_completed"])) {
      player.pers["objectives_completed"] = player.pers["objectives_completed"] + 1;
    }
  }

  player stats::setextrascore0(player.pers["objectives_completed"]);
}

function function_512ad9c4c66229de(player) {
  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
    if(isDefined(player.leaderboarddata["top_squad_kills"])) {
      player.leaderboarddata["top_squad_kills"] = player.leaderboarddata["top_squad_kills"] + 1;
    }

    if(isDefined(level.leaderboardfunc["top_squad_kills"])) {
      [[level.leaderboardfunc["top_squad_kills"]]](player, 1);
    }

    assert(isint(1) || isfloat(1), "<dev string:x24>");

    if(isDefined(player.pers["top_squad_kills"])) {
      player.pers["top_squad_kills"] = player.pers["top_squad_kills"] + 1;
    }
  }

  player stats::setextrascore1(player.pers["top_squad_kills"]);
}

function function_d3edf86605109102(player) {
  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
    if(isDefined(player.leaderboarddata["supplies_retrieved"])) {
      player.leaderboarddata["supplies_retrieved"] = player.leaderboarddata["supplies_retrieved"] + 1;
    }

    if(isDefined(level.leaderboardfunc["supplies_retrieved"])) {
      [[level.leaderboardfunc["supplies_retrieved"]]](player, 1);
    }

    assert(isint(1) || isfloat(1), "<dev string:x24>");

    if(isDefined(player.pers["supplies_retrieved"])) {
      player.pers["supplies_retrieved"] = player.pers["supplies_retrieved"] + 1;
    }
  }

  player stats::setextrascore2(player.pers["supplies_retrieved"]);
}

function function_832b8e2dbca95a6b() {
  gamescore::updateteamscoreplacements();

  foreach(teamname in level.teamnamelist) {
    setteamplacement(teamname, gamescore::getteamscoreplacements()[teamname]);
  }

  foreach(player in level.players) {
    player setclientomnvar("ui_skrTeamPlacementUpdateTimeStamp", gettime() % 2097151);
  }
}

function function_3059ce0968f29709(var_b5510ea667f7442c, owner, winningteam) {
  foreach(player in level.players) {
    if(player.team == winningteam) {
      player thread hud_message::showsplash("splash_skirmish_" + var_b5510ea667f7442c + "complete_callout", undefined, owner);
      continue;
    }

    player thread hud_message::showsplash("splash_skirmish_" + var_b5510ea667f7442c + "enemy_complete_callout", undefined, owner);
  }
}

function getcustomstartandtargetposition(var_cbaab2ed6edf8fc7, forwardvector) {
  missileoffset = self.origin + (0, 0, 10000);
  startpos = missileoffset - forwardvector * var_cbaab2ed6edf8fc7;
  targetpos = self.origin + (0, 0, int(5000));
  return [startpos, targetpos];
}

function function_113800972c457040(dialogref) {
  foreach(team in level.teamnamelist) {
    dialog::statusdialog(dialogref, team);
  }
}

function function_f0219df3de59b8fc(dialogalias, location, radius, team = undefined) {
  if(!location) {
    return;
  }

  foreach(player in level.players) {
    if(isDefined(team) && player.team != team) {
      continue;
    }

    if(distance2d(player.origin, location) <= radius) {
      player dialog::leaderdialogonplayer(dialogalias);
    }
  }
}

function function_812f0dfc302a4016() {
  level endon(#"game_ended");
  level.var_20a88e26990ef70a = [#"bomb_planting", #"bomb_planted", #"enemy_bomb_planted"];
  var_3c432707732d0c3e = [#"hash_9cc676667dc7937c", #"losing_", #"hash_6f2e47764875bb73", #"hash_937cb130d9449c99", #"hash_eecd3c83eb700792", #"hash_e1cfc37edd9ac809"];
  objectives = strtok(level.var_85b177faa9935b2a.var_f6e197390d7588a1.var_b245829613dc71b4, ",");

  foreach(prefix in var_3c432707732d0c3e) {
    foreach(letter in objectives) {
      level.var_20a88e26990ef70a[level.var_20a88e26990ef70a.size] = hashcat(prefix, tolower(letter));
    }
  }
}

function function_7691fe63b803b07e(teamplayers, team, scoreeventmsg, mainplayer, var_51f847aef825ec26) {
  foreach(player in teamplayers) {
    if(player.team == team && player != mainplayer) {
      player points::doscoreevent(scoreeventmsg);
    }

    if(var_51f847aef825ec26) {
      player function_362ad591e19a35be();
    }
  }
}

function function_362ad591e19a35be() {
  self endon(#"death_or_disconnect");

  if(!level.var_85b177faa9935b2a.var_d49149722a9853be) {
    return;
  }

  grenade = makeweapon("sat_grappling_hook_mp_skr");

  if(self hasweapon(grenade)) {
    grappling_hook::function_51f847aef825ec26(self);
    return;
  }

  item = self dropitem(grenade);

  if(!item) {
    return;
  }

  item showonlytoplayer(self);
  var_f97d42f076ad0ffe = 4000;
  var_21060ccead987aae = 1000;
  launchvelocity = (0, 0, 0);
  launchvelocity += anglesToForward(self.angles) * var_f97d42f076ad0ffe;
  launchvelocity += anglestoup(self.angles) * var_21060ccead987aae;
  item physicslaunchserveritem(self.origin + (0, 0, 50), launchvelocity);
  item_id = calloutmarkerping::createcallout(7, undefined, item getentitynumber(), undefined, undefined, undefined);
  item thread calloutmarkerping::function_3c501da3379eca0a(self, item_id, ["remove_grappling_hook"], undefined, 10);
  item thread function_29f1622fba0109b2();
  item thread function_229f1e57d74ed59d(self);
  outline::outlineenableforplayer(item, self, "shimmer_default", "level_script");
}

function private function_29f1622fba0109b2() {
  self endon(#"remove_grappling_hook");
  self waittill(#"trigger", player, ent);
  grappling_hook::function_51f847aef825ec26(player);
  thread function_a0a3886b0ccbb6bf();
}

function private function_34c4f255b1c044eb() {
  wait 10;
  thread function_a0a3886b0ccbb6bf();
}

function private function_229f1e57d74ed59d(player) {
  self endon(#"remove_grappling_hook");
  childthread function_34c4f255b1c044eb();

  while(true) {
    if(!player player::isreallyalive()) {
      break;
    }

    waitframe();
  }

  thread function_a0a3886b0ccbb6bf();
}

function private function_a0a3886b0ccbb6bf() {
  self notify(#"remove_grappling_hook");

  if(!self) {
    return;
  }

  self delete();
}

function function_8809d0eb94bca9ac() {
  if(!level.var_207d4b16a82a6682) {
    level.var_207d4b16a82a6682 = [];

    foreach(teamname in level.teamnamelist) {
      level.var_207d4b16a82a6682[teamname] = spawnStruct();
      level.var_207d4b16a82a6682[teamname].var_9ad819fa8c6b4fba = 0;
      level.var_207d4b16a82a6682[teamname].var_940d7feff93d46f8 = 0;
      level.var_207d4b16a82a6682[teamname].var_498019d2749991af = 0;
    }
  }
}

function function_2c1f06acea1703d6(team, points, scoreeventname) {
  if(!team || !points || !scoreeventname) {
    return;
  }

  if(!level.var_207d4b16a82a6682[team]) {
    return;
  }

  var_6166fcb619d30863 = string(scoreeventname);

  if(issubstr(var_6166fcb619d30863, "kill")) {
    level.var_207d4b16a82a6682[team].var_940d7feff93d46f8 += points;
    return;
  }

  if(issubstr(var_6166fcb619d30863, "hvs")) {
    level.var_207d4b16a82a6682[team].var_498019d2749991af += points;
    return;
  }

  level.var_207d4b16a82a6682[team].var_9ad819fa8c6b4fba += points;
}

function function_e415d518bd1916f() {
  foreach(teamname in level.teamnamelist) {
    if(level.var_207d4b16a82a6682[teamname]) {
      dlog_recordevent("dlog_event_mp_skr_team_match_points", ["skr_team", teamname, "skr_points_objective", level.var_207d4b16a82a6682[teamname].var_9ad819fa8c6b4fba, "skr_points_elimination", level.var_207d4b16a82a6682[teamname].var_940d7feff93d46f8, "skr_points_hvs_objective", level.var_207d4b16a82a6682[teamname].var_498019d2749991af]);
    }
  }
}

function function_3b79123608a6ac3e(teammate) {
  if(!teammate || !teammate.origin || !player::isreallyalive(teammate) || !level.var_85b177faa9935b2a.running) {
    return false;
  }

  foreach(activitytype in level.var_85b177faa9935b2a.running) {
    foreach(objective in activitytype) {
      if(!objective.var_abeeeb468698d789.origin) {
        continue;
      }

      if(distance2d(teammate.origin, objective.var_abeeeb468698d789.origin) <= 787) {
        return true;
      }
    }
  }

  return false;
}