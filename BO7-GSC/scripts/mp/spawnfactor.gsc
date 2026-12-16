/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\spawnfactor.gsc
**************************************/

#using script_3528d80049ffbcc0;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_55797c5edb3221dd;
#using script_596b87215f1ff115;
#using script_7b1e082b2533e255;
#using scripts\common\callbacks;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\analyticslog;
#using scripts\mp\spawnlogic;
#using scripts\mp\spawnscoring;

#namespace spawnfactor;

function init_spawn_factors() {
  if(!isDefined(level.spawn_closeenemydistsq)) {
    level.spawn_closeenemydistsq = 250000;
  }

  if(!isDefined(level.enemyspawninfluencedistsq)) {
    level.enemyspawninfluencedistsq = 810000;
  }

  registerfactor("preferOptimalTTLOS", undefined, 0, undefined);
  registerfactor("avoidShortTimeToEnemySight", undefined, 0, undefined);
  registerfactor("preferAlliesByDistance", undefined, 0, undefined);
  registerfactor("preferCloseToAlly", undefined, 0, undefined);
  registerfactor("avoidRecentlyUsedByEnemies", undefined, 0, undefined);
  registerfactor("avoidEnemiesByDistance", undefined, 0, undefined);
  registerfactor("avoidEnemyInfluence", undefined, 0, undefined);
  registerfactor("avoidLastDeathLocation", undefined, 0, undefined);
  registerfactor("avoidLastAttackerLocation", undefined, 0, undefined);
  registerfactor("avoidShortTimeToJumpingEnemySight", undefined, 0, undefined);
  registerfactor("avoidVeryShortTimeToJumpingEnemySight", undefined, 0, undefined);
  registerfactor("avoidSameSpawn", undefined, 0, undefined);
  registerfactor("avoidRecentlyUsedByAnyone", undefined, 0, undefined);
  registerfactor("avoidUsedByAnyoneEver", undefined, 0, undefined);
  registerfactor("randomSpawnScore", undefined, 0, undefined);
  registerfactor("preferNearLastTeamSpawn", undefined, 0, undefined);
  registerfactor("preferNearGroupsOfTeamMates", undefined, 0, undefined);
  registerfactor("avoidClosestEnemy", undefined, 0, undefined);
  registerfactor("scriptOnlyTest", &scriptonlytest, 1, ["test"]);
  registerfactor("avoidClosestEnemyByDistance", &avoidclosestenemybydistance, 1, ["closestEnemyInfluenceDistSq"]);
  registerfactor("preferNearSinglePoint", &prefernearsinglepoint, 1, ["singlePointPos", "minDistToSinglePointSq", "maxDistToSinglePointSq", "distRangeToSinglePointSq"]);
  registerfactor("avoidCurrentSpawnTraps", &avoidcurrentspawntraps, 1, undefined);
  registerfactor("preferDomPoints", &preferdompoints, 1, ["preferredDomPoints", "secondaryDomPoints"]);
  registerfactor("preferShortestDistToZone", &prefershortestdisttozone, 1, [#"hash_6eb7aa82908790d4", #"hash_ff12ea926c094dde"]);
  registerfactor("avoidCloseToZone", &avoidclosetozone, 1, [#"hash_6eb7aa82908790d4", #"zonedeadzonedistsq"]);
  registerfactor("preferClosePoints", &preferclosepoints, 1, ["closestPoints"]);
  registerfactor("avoidRugbyOffsides", &avoidrugbyoffsides, 1, ["juggPos", "rugbyFieldDir2D"]);
  registerfactor("oneUseSpawns", &oneusespawns, 1, undefined);
  registerfactor("avoidCloseToDefenderFlag", &avoidclosetodefenderflag, 1, ["activeCarrierPosition", "defenderFlagPosition", "avoidDefenderFlagDeadZoneDistSq"]);
  registerfactor("avoidCloseToDefenderFlagSpawn", &avoidclosetodefenderflagspawn, 1, ["avoidDefenderFlagDeadZoneDistSq"]);
  registerfactor("avoidFrontlineOffsides", &avoidfrontlineoffsides, 1, undefined);
  registerfactor("preferOptimalFrontlineDist", &preferoptimalfrontlinedist, 1, undefined);
  registerfactor("preferUnoccupiedLanes", &preferunoccupiedlanes, 1, undefined);
  registerfactor("sprintChooseStartSpawn", &sprintChooseStartSpawn, 1, undefined);
  initfrontline();
  callback::add(#"player_spawned", &on_player_spawned);
  callback::add(#"player_damaged", &on_player_damaged);
  callback::add(#"player_death", &on_player_death);
}

function function_945477a9da2304d7() {
  function_cb21aef74637c075("avoidCloseEnemies");
  function_cb21aef74637c075("avoidCornerVisibleEnemies");
  function_cb21aef74637c075("avoidEnemySpawn");
  function_cb21aef74637c075("avoidFullVisibleEnemies");
  function_cb21aef74637c075("avoidTelefrag");
  function_cb21aef74637c075("considerInfluencePoints");
  function_cb21aef74637c075("respectFrontline");
  function_cb21aef74637c075("avoidSpawnTrap");
  function_cb21aef74637c075("scriptCriticalFactor");
}

function function_8fa336c5bdd6239(factorname) {
  if(function_42b0c947e4ef8f6e(factorname)) {
    return true;
  }

  if(!function_42b0c947e4ef8f6e("script")) {
    return false;
  }

  if(level.spawnglobals.factors[factorname] && level.spawnglobals.activescriptfactors[factorname]) {
    return true;
  }

  return false;
}

function registerfactor(factorname, factorfunction, isscriptonly, paramreflist) {
  if(!isDefined(level.spawnglobals.factors)) {
    level.spawnglobals.factors = [];
  }

  assert(!isfactorregistered(factorname), "<dev string:x24>" + factorname + "<dev string:x51>");
  factorinfo = spawnStruct();
  level.spawnglobals.factors[factorname] = factorinfo;
  factorinfo.function = factorfunction;
  factorinfo.paramreflist = paramreflist;
  factorinfo.isscriptonly = isscriptonly;
}

function function_cb21aef74637c075(factorname) {
  if(!isDefined(level.spawnglobals.criticalfactors)) {
    level.spawnglobals.criticalfactors = [];
  }

  assert(!function_23289b73822af6f4(factorname), "<dev string:x53>" + factorname + "<dev string:x51>");
  level.spawnglobals.criticalfactors[factorname] = 1;
}

function isfactorregistered(factorname) {
  return isDefined(level.spawnglobals.factors[factorname]);
}

function function_23289b73822af6f4(factorname) {
  return isDefined(level.spawnglobals.criticalfactors[factorname]);
}

function isfactorscriptonly(factorname) {
  assert(isfactorregistered(factorname), "<dev string:x89>" + factorname + "<dev string:x51>");
  return level.spawnglobals.factors[factorname].isscriptonly;
}

function getfactorfunction(factorname) {
  assert(isfactorregistered(factorname), "<dev string:xc0>" + factorname + "<dev string:x51>");
  return level.spawnglobals.factors[factorname].function;
}

function getfactorparamreflist(factorname) {
  assert(isfactorregistered(factorname), "<dev string:xf6>" + factorname + "<dev string:x51>");
  return level.spawnglobals.factors[factorname].paramreflist;
}

function calculatefactorscore(spawnpoint, factorname, weight) {
  if(!isfactorregistered(factorname)) {
    return 0;
  }

  factorfunction = getfactorfunction(factorname);
  factorparamreflist = getfactorparamreflist(factorname);
  spawncontext = level.spawnglobals.activespawncontext;

  if(isDefined(factorparamreflist)) {
    if(!isDefined(spawncontext.factorparams)) {
      assertmsg("<dev string:x130>" + factorname + "<dev string:x13f>");
    }

    outputparams = [];

    foreach(paramref in factorparamreflist) {
      foreach(var_a121ee91cf88efb0, var_1c0f804a6a7799f4 in spawncontext.factorparams) {
        if(var_a121ee91cf88efb0 == paramref) {
          outputparams[paramref] = var_1c0f804a6a7799f4;
          break;
        }
      }

      assert(isDefined(outputparams[paramref]), "<dev string:x130>" + factorname + "<dev string:x186>" + paramref + "<dev string:x1a4>");
    }
  }

  score = [[factorfunction]](spawnpoint);
  score = clamp(score, 0, 100);
  score *= weight;
  spawnpoint.totalpossiblescore += 100 * weight;
  spawnpoint.lastscore[self.team] += score;
  spawnpoint.totalscore += score;

  spawnpoint.debugscoredata[factorname] = score;
  spawnpoint.var_5e99fe457d74f39d[factorname] = 100 * weight;

  return score;
}

function critical_factor(var_2c72b6219ece7772, spawnpoint) {
  scorefactor = [[var_2c72b6219ece7772]](spawnpoint);
  scorefactor = clamp(scorefactor, 0, 100);

  if(isDefined(spawnpoint.var_5618820f8f5487f4)) {
    spawnpoint.var_5618820f8f5487f4[spawnpoint.var_5618820f8f5487f4.size] = scorefactor;
  }

  return scorefactor;
}

function avoidcarepackages(spawnpoint) {
  foreach(carepackage in level.carepackages) {
    if(!isDefined(carepackage)) {
      continue;
    }

    if(distancesquared(spawnpoint.origin, carepackage.origin) < 22500) {
      return 0;
    }
  }

  return 100;
}

function avoidbradleys(spawnpoint) {
  if(isDefined(level.bradley)) {
    foreach(bradley in level.bradley.activevehicles["total"]) {
      if(distancesquared(spawnpoint.origin, bradley.origin) < 50625) {
        return 0;
      }
    }

    foreach(bradley in level.bradley.inactivevehicles["total"]) {
      if(distancesquared(spawnpoint.origin, bradley.origin) < 50625) {
        return 0;
      }
    }
  }

  return 100;
}

function function_234c5bb0b629ba36(spawnpoint) {
  foreach(grenade in level.grenades) {
    if(!isDefined(grenade) || !grenade isexplosivedangeroustoplayer(self) || grenade.shouldnotblockspawns) {
      continue;
    }

    if(distancesquared(spawnpoint.origin, grenade.origin) < 122500) {
      return 0;
    }
  }

  return 100;
}

function function_1346227861145279(spawnpoint) {
  explosivearray = weapon::function_3aafcaf7ff6dea9e();

  if(level.traps.size > 0) {
    explosivearray = arraycombine(explosivearray, level.traps);
  }

  foreach(explosive in explosivearray) {
    if(!isDefined(explosive) || !explosive isexplosivedangeroustoplayer(self) || explosive.shouldnotblockspawns) {
      continue;
    }

    if(distancesquared(spawnpoint.origin, explosive.origin) < 122500) {
      return 0;
    }
  }

  return 100;
}

function isexplosivedangeroustoplayer(player) {
  if(!level.teambased || level.friendlyfire || !isDefined(player.team)) {
    return 1;
  }

  explosiveteam = undefined;

  if(isDefined(self.owner)) {
    if(player == self.owner) {
      return 1;
    }

    explosiveteam = self.owner.team;
  }

  if(isDefined(explosiveteam)) {
    return (explosiveteam != player.team);
  }

  return 1;
}

function function_ee2557d42e1f1f2a(spawnpoint) {
  enemyteam = "all";

  if(level.teambased) {
    enemyteam = team_utility::getotherteam(self.team);
  }

  assert(spawnpoint.hassightdata[enemyteam]);

  if(spawnpoint.cornersights[enemyteam] > 0) {
    return 0;
  }

  return 100;
}

function function_9458c22d717552de(spawnpoint) {
  enemyteam = "all";

  if(level.teambased) {
    enemyteam = team_utility::getotherteam(self.team);
  }

  assert(spawnpoint.hassightdata[enemyteam]);

  if(spawnpoint.fullsights[enemyteam] > 0) {
    return 0;
  }

  return 100;
}

function function_e48a260b1ebcccf(spawnpoint) {
  enemyteams = [];
  var_9d6911866fea5d9e = [];
  assert(spawnpoint.hasdistdata);

  if(level.teambased) {
    enemyteams[0] = team_utility::getotherteam(self.team);
  } else {
    enemyteams[enemyteams.size] = "all";
  }

  foreach(enemyteam in enemyteams) {
    if(spawnpoint.totalplayers[enemyteam] == 0) {
      continue;
    }

    var_9d6911866fea5d9e[var_9d6911866fea5d9e.size] = enemyteam;
  }

  if(var_9d6911866fea5d9e.size == 0) {
    return 100;
  }

  foreach(enemyteam in var_9d6911866fea5d9e) {
    if(spawnpoint.mindistsquared[enemyteam] < level.spawn_closeenemydistsq) {
      return 0;
    }
  }

  return 100;
}

function avoidtelefrag(spawnpoint) {
  return 100;
}

function avoidsamespawn_legacy(spawnpoint) {
  if(self.lastspawnpoint == spawnpoint) {
    return 0;
  }

  return 100;
}

function function_165bd49158282462(spawnpoint) {
  if(isDefined(self.team) && isDefined(spawnpoint.lastspawnteam) && (!level.teambased || spawnpoint.lastspawnteam != self.team)) {
    allowspawntime = spawnpoint.lastspawntime + 500;

    if(gettime() < allowspawntime) {
      return 0;
    }
  }

  return 100;
}

function function_10012afeff57529(spawnpoint) {
  var_3ef4bfd7b0bd4f85 = !level.teambased || isDefined(spawnpoint.lastspawnteam) && self.team != spawnpoint.lastspawnteam;

  if(var_3ef4bfd7b0bd4f85 && isDefined(spawnpoint.lastspawntime)) {
    timepassed = gettime() - spawnpoint.lastspawntime;
    spawnpoint.analytics.spawnusedbyenemies = timepassed / 1000;

    if(timepassed > 4000) {
      return 100;
    }

    return (timepassed / 4000 * 100);
  }

  return 100;
}

function function_f68fd668ccedd2bd(spawnpoint) {
  if(isDefined(spawnpoint.lastspawntime)) {
    timepassed = gettime() - spawnpoint.lastspawntime;
    spawnpoint.analytics.timesincelastspawn = timepassed / 1000;

    if(timepassed > 4000) {
      return 100;
    }

    return (timepassed / 4000 * 100);
  }

  return 100;
}

function function_f376cffbb98b7981() {
  return 100;
}

function function_a3aa0235fbe6aef6(spawnpoint) {
  if(!isDefined(self.lastdeathpos)) {
    return 100;
  }

  distsq = distancesquared(spawnpoint.origin, self.lastdeathpos);

  if(distsq > 810000) {
    return 100;
  }

  percentdist = distsq / 810000;
  return percentdist * 100;
}

function function_788836b5b732bbcf(spawnpoint) {
  if(!(isDefined(self.lastattacker) && isDefined(self.lastattacker.origin))) {
    return 100;
  }

  if(!player::isreallyalive(self.lastattacker)) {
    return 100;
  }

  distsq = distancesquared(spawnpoint.origin, self.lastattacker.origin);

  if(distsq > 810000) {
    return 100;
  }

  percentdist = distsq / 810000;
  return percentdist * 100;
}

function initfrontline() {
  frontlineinfo = getglobalfrontlineinfo();

  if(getdvarint(@ "scr_ignore_frontline_anchor", 0) == 1) {
    return;
  }

  anchorents = [];
  yaw = getdvarfloat(@ "hash_f0fc1446b9ab706d", -1);

  if(yaw != -1) {
    frontlineinfo.usinganchors = 1;
    frontlineinfo.anchordir = anglesToForward((0, yaw, 0));
    frontlineinfo.anchorrt = anglestoright((0, yaw, 0));

    if(isDefined(level.mapcenter)) {
      frontlineinfo.primaryanchorpos = (level.mapcenter[0], level.mapcenter[1], 0);
    } else {
      frontlineinfo.primaryanchorpos = (0, 0, 0);
    }

    return;
  }

  if(level.testtdmanywhere) {
    y = getdvarfloat(@ "hash_aa7892bb1de8f27d", randomfloatrange(0, 359));
    frontlineinfo.usinganchors = 1;
    frontlineinfo.anchordir = anglesToForward((0, y, 0));
    frontlineinfo.anchorrt = anglestoright((0, y, 0));
    frontlineinfo.heading = y;

    if(isDefined(level.mapcenter)) {
      frontlineinfo.primaryanchorpos = (level.mapcenter[0], level.mapcenter[1], 0);
    }

    level.tdmanywherefrontline = frontlineinfo;
    return;
  }

  anchorents = getEntArray("mp_frontline_anchor", #classname);

  if(isDefined(game_utility::getlocaleid())) {
    filteredents = [];

    foreach(ent in anchorents) {
      if(ent.script_noteworthy == level.localeid) {
        filteredents[filteredents.size] = ent;
        continue;
      }

      ent delete();
    }

    anchorents = filteredents;
  } else if(anchorents.size != 1) {
    var_4e79fe74a31fd6fa = [];

    foreach(ent in anchorents) {
      if(!isDefined(ent.script_noteworthy) || !issubstr(ent.script_noteworthy, "locale")) {
        var_4e79fe74a31fd6fa[var_4e79fe74a31fd6fa.size] = ent;
        continue;
      }

      ent delete();
    }

    anchorents = var_4e79fe74a31fd6fa;
  }

  if(anchorents.size != 0) {
    frontlineinfo.usinganchors = 1;
    frontlineinfo.anchordir = anglesToForward(anchorents[0].angles);
    frontlineinfo.primaryanchorpos = (anchorents[0].origin[0], anchorents[0].origin[1], 0);
  }
}

function updatefrontline(team) {
  if(!updatefrontlineposition()) {
    return;
  }

  runfrontlinespawntrapchecks(team);
  updatefrontlinedebug();
}

function updatefrontlineposition() {
  if(!currentspawnlogicsupportsfrontline()) {
    return false;
  }

  frontlineinfo = getglobalfrontlineinfo();
  curtime = gettime();

  if(!isDefined(frontlineinfo.lastupdatetime)) {
    frontlineinfo.lastupdatetime = curtime;
  } else if(frontlineinfo.isactive["allies"] && frontlineinfo.isactive["axis"]) {
    frontlineinfo.uptime += frontlineinfo.lastupdatetimedelta;
  } else {
    frontlineinfo.downtime += frontlineinfo.lastupdatetimedelta;
  }

  updatetimedelta = (curtime - frontlineinfo.lastupdatetime) / 1000;
  frontlineinfo.lastupdatetime = curtime;
  frontlineinfo.lastupdatetimedelta = updatetimedelta;
  alliesaverage = getfrontlineteamcenter("allies");

  if(!isDefined(alliesaverage)) {
    return false;
  }

  alliesaverage = (alliesaverage[0], alliesaverage[1], 0);
  frontlineinfo.alliesaverage = alliesaverage;
  axisaverage = getfrontlineteamcenter("axis");

  if(!isDefined(axisaverage)) {
    return false;
  }

  axisaverage = (axisaverage[0], axisaverage[1], 0);
  frontlineinfo.axisaverage = axisaverage;

  if(frontlineinfo.usinganchors) {
    var_decdb762f39cfc6f = alliesaverage - frontlineinfo.primaryanchorpos;
    var_c3fb6b84f4685978 = vectordot(frontlineinfo.anchordir, var_decdb762f39cfc6f);
    projectedalliescenter = frontlineinfo.anchordir * var_c3fb6b84f4685978 + frontlineinfo.primaryanchorpos;
    frontlineinfo.projectedalliescenter = projectedalliescenter;
    var_decdb762f39cfc6f = axisaverage - frontlineinfo.primaryanchorpos;
    var_105e340f626528a7 = vectordot(frontlineinfo.anchordir, var_decdb762f39cfc6f);
    projectedaxiscenter = frontlineinfo.anchordir * var_105e340f626528a7 + frontlineinfo.primaryanchorpos;
    frontlineinfo.projectedaxiscenter = projectedaxiscenter;
    var_e6e6087262659693 = abs(var_c3fb6b84f4685978 - var_105e340f626528a7);

    if(var_e6e6087262659693 < 600 && isDefined(frontlineinfo.teamdiffyaw)) {
      frontlineinfo.contested = 1;
    } else {
      frontlineinfo.contested = 0;
      frontlineinfo.midpoint = projectedalliescenter + (projectedaxiscenter - projectedalliescenter) * 0.5;
      frontlinedir = projectedaxiscenter - projectedalliescenter;
      frontlineinfo.teamdiffyaw = vectortoyaw(frontlinedir);
    }
  } else {
    var_df23d19af242b179 = axisaverage - alliesaverage;
    var_5d921b9e5b44792c = vectortoyaw(var_df23d19af242b179);
    frontlineinfo.teamdiffyaw = var_5d921b9e5b44792c;
    idealmidpoint = alliesaverage + var_df23d19af242b179 * 0.5;
    frontlineinfo.midpoint = idealmidpoint;
  }

  var_3c1518abbacd8dd5 = anglesToForward((0, frontlineinfo.teamdiffyaw, 0));
  spawnpoints = level.spawnpoints;
  spawnpoints = spawnscoring::checkdynamicspawns(spawnpoints);

  foreach(spawnpoint in spawnpoints) {
    var_a58550be32fe100 = frontlineinfo.midpoint - spawnpoint.origin;
    dotvalue = vectordot(var_a58550be32fe100, var_3c1518abbacd8dd5);
    spawnpoint.frontlineteam = dotvalue > 0 ? "allies" : "axis";
  }

  return true;
}

function updatefrontlinedebug() {
  var_896f84a51810869b = isDefined(level.matchrecording_logevent) && isDefined(level.matchrecording_generateid);

  if(!var_896f84a51810869b && !(level.var_dc61a9eb0da4d624 ?? analyticslog::function_f432eaae9387e0e4())) {
    return;
  }

  frontlineinfo = getglobalfrontlineinfo();

  if(!isDefined(frontlineinfo.logids) && isDefined(level.matchrecording_generateid)) {
    frontlineinfo.logids = [];
    frontlineinfo.logids["alliesCenter"] = [[level.matchrecording_generateid]]();
    frontlineinfo.logids["axisCenter"] = [[level.matchrecording_generateid]]();
  }

  if(!frontlineinfo.isactive["allies"] && !frontlineinfo.isactive["axis"]) {
    return;
  }

  drawmidpoint = (frontlineinfo.midpoint[0], frontlineinfo.midpoint[1], level.mapcenter[2]);
  var_dd215731ac65a9ba = anglestoright((0, frontlineinfo.teamdiffyaw, 0));
  logfrontlinetomatchrecording(drawmidpoint, var_dd215731ac65a9ba, frontlineinfo.isactive["allies"], frontlineinfo.isactive["axis"]);

  if(isDefined(level.matchrecording_logevent)) {
    axisaverage = frontlineinfo.isactive["axis"] ? frontlineinfo.axisaverage : (10000, 10000, 10000);
    [[level.matchrecording_logevent]](frontlineinfo.logids["axisCenter"], "axis", "ANCHOR", axisaverage[0], axisaverage[1], gettime());
    alliesaverage = frontlineinfo.isactive["allies"] ? frontlineinfo.alliesaverage : (10000, 10000, 10000);
    [[level.matchrecording_logevent]](frontlineinfo.logids["alliesCenter"], "allies", "ANCHOR", alliesaverage[0], alliesaverage[1], gettime());
  }
}

function logfrontlinetomatchrecording(midpoint, direction, var_a7a46a0d5d37467d, var_598163c56f820c12) {
  if(isDefined(level.matchrecording_logevent)) {
    var_ab0622c6d4fd8421 = midpoint + direction * 5000;
    var_ab061fc6d4fd7d88 = midpoint - direction * 5000;

    if(!isDefined(level.matchrecording_frontlinelogid)) {
      level.matchrecording_frontlinelogid = [[level.matchrecording_generateid]]();
    }

    frontlinetag = undefined;

    if(var_a7a46a0d5d37467d && var_598163c56f820c12) {
      frontlinetag = "FRONT_LINE";
    } else {
      frontlinetag = var_a7a46a0d5d37467d ? "FRONT_LINE_ALLIES" : "FRONT_LINE_AXIS";
    }

    [[level.matchrecording_logevent]](level.matchrecording_frontlinelogid, "allies", frontlinetag, var_ab0622c6d4fd8421[0], var_ab0622c6d4fd8421[1], gettime(), undefined, var_ab061fc6d4fd7d88[0], var_ab061fc6d4fd7d88[1]);
  }
}

function getfrontlineteamcenter(team) {
  players = [];

  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    if(!player::isreallyalive(player)) {
      continue;
    }

    if(!player val::get("player_for_spawn_logic")) {
      continue;
    }

    if(player.team == team) {
      players[players.size] = player;
    }
  }

  if(players.size == 0) {
    return;
  }

  playersorigin = entity::getaverageorigin(players);
  return playersorigin;
}

function runfrontlinespawntrapchecks(team) {
  if(!currentspawnlogicsupportsfrontline()) {
    return;
  }

  frontlineinfo = getglobalfrontlineinfo();
  frontlineinfo.isactive[team] = 1;

  if(getdvarint(@ "scr_frontline_trap_checks") == 0) {
    return;
  }

  var_5f8d34040d7bd46e = getdvarint(@ "scr_frontline_min_spawns", 0);

  if(var_5f8d34040d7bd46e == 0) {
    var_5f8d34040d7bd46e = 4;
  }

  enemyteam = team_utility::getotherteam(team);
  var_8c23b45408598395 = 0;
  spawnpoints = level.spawnpoints;
  spawnpoints = spawnscoring::checkdynamicspawns(spawnpoints);

  foreach(spawnpoint in spawnpoints) {
    if(spawnpoint.frontlineteam != team) {
      continue;
    }

    assert(spawnpoint.hassightdata[enemyteam]);

    if(!(isDefined(spawnpoint.fullsights) && isDefined(spawnpoint.fullsights[enemyteam])) || spawnpoint.fullsights[enemyteam] <= 0) {
      var_8c23b45408598395++;
    }
  }

  var_85c28d4a78ca88ca = var_8c23b45408598395 / spawnpoints.size;

  if(var_8c23b45408598395 < var_5f8d34040d7bd46e || var_85c28d4a78ca88ca < 0) {
    if(var_8c23b45408598395 < var_5f8d34040d7bd46e) {
      frontlineinfo.disabledreason[team] = 0;
    } else {
      frontlineinfo.disabledreason[team] = 1;
    }

    frontlineinfo.isactive[team] = 0;
  }
}

function currentspawnlogicsupportsfrontline() {
  return istrue(level.spawnglobals.frontlinelogictypes[level.spawnglobals.activespawnlogic]);
}

function getglobalfrontlineinfo() {
  if(!isDefined(level.frontlineinfo)) {
    level.frontlineinfo = spawnStruct();
    level.frontlineinfo.isactive = [];
    level.frontlineinfo.isactive["allies"] = 0;
    level.frontlineinfo.isactive["axis"] = 0;
    level.frontlineinfo.uptime = 0;
    level.frontlineinfo.downtime = 0;
    level.frontlineinfo.contested = 0;
    level.frontlineinfo.usinganchors = 0;
  }

  return level.frontlineinfo;
}

function function_67a121a82ec1b1e(spawnpoint) {
  assert(spawnpoint.hasdistdata);

  if(spawnpoint.totalplayers[self.team] == 0) {
    return 0;
  }

  allyaveragedist = spawnpoint.distsumsquared[self.team] / spawnpoint.totalplayers[self.team];
  allyaveragedist = min(allyaveragedist, 3240000);
  spawnpoint.analytics.allyaveragedist = allyaveragedist;
  scoringpercentage = 1 - allyaveragedist / 3240000;
  return scoringpercentage * 100;
}

function function_eee743462cd2d99f(spawnpoint) {
  assert(spawnpoint.hasdistdata);
  allydist = min(spawnpoint.mindistsquared[self.team], 3240000);
  scoringpercentage = 1 - allydist / 3240000;
  return scoringpercentage * 100;
}

function function_a2ac78d23092349f(spawnpoint) {
  enemyteams = [];
  var_9d6911866fea5d9e = [];
  assert(spawnpoint.hasdistdata);

  if(level.teambased) {
    enemyteams[0] = team_utility::getotherteam(self.team);
  } else {
    enemyteams[enemyteams.size] = "all";
  }

  foreach(enemyteam in enemyteams) {
    if(spawnpoint.totalplayers[enemyteam] == 0) {
      continue;
    }

    var_9d6911866fea5d9e[var_9d6911866fea5d9e.size] = enemyteam;
  }

  if(var_9d6911866fea5d9e.size == 0) {
    return 100;
  }

  foreach(enemyteam in var_9d6911866fea5d9e) {
    if(spawnpoint.mindistsquared[enemyteam] < 250000) {
      return 0;
    }
  }

  totaldistance = 0;
  totalenemies = 0;

  foreach(enemyteam in var_9d6911866fea5d9e) {
    totaldistance += spawnpoint.distsumsquaredcapped[enemyteam];
    totalenemies += spawnpoint.totalplayers[enemyteam];
  }

  var_28c27ff95bcdeaac = totaldistance / totalenemies;
  var_28c27ff95bcdeaac = min(var_28c27ff95bcdeaac, 7290000);
  scoringpercentage = var_28c27ff95bcdeaac / 7290000;
  spawnpoint.analytics.enemyaveragedist = var_28c27ff95bcdeaac;
  return scoringpercentage * 100;
}

function function_cff31e8b36062dfa(spawnpoint) {
  assert(spawnpoint.hasdistdata);
  enemyteam = undefined;

  if(level.teambased) {
    enemyteam = team_utility::getotherteam(self.team);
  } else {
    enemyteam = "all";
  }

  if(spawnpoint.mindistsquared[enemyteam] < level.enemyspawninfluencedistsq) {
    return 0;
  }

  return 100;
}

function function_9222a0eb7bde9dc0(spawnpoint) {
  assert(spawnpoint.hasdistdata);
  enemyteams = [];
  var_9d6911866fea5d9e = [];

  if(level.teambased) {
    enemyteams[0] = team_utility::getotherteam(self.team);
  } else {
    enemyteams[enemyteams.size] = "all";
  }

  foreach(enemyteam in enemyteams) {
    if(spawnpoint.totalplayers[enemyteam] == 0) {
      continue;
    }

    var_9d6911866fea5d9e[var_9d6911866fea5d9e.size] = enemyteam;
  }

  if(var_9d6911866fea5d9e.size == 0) {
    return 100;
  }

  scoretotal = 0;

  foreach(enemyteam in var_9d6911866fea5d9e) {
    if(spawnpoint.mindistsquared[enemyteam] < 250000) {
      return 0;
    }

    minenemydistsquared = min(spawnpoint.mindistsquared[enemyteam], 3240000);
    scoringpercentage = minenemydistsquared / 3240000;
    scoretotal += scoringpercentage * 100;
  }

  return scoretotal / var_9d6911866fea5d9e.size;
}

function avoidclosestenemybydistance(spawnpoint) {
  var_421fe949fcd1c649 = level.spawnglobals.activespawncontext.factorparams[#"closestenemyinfluencedistsq"];
  enemyteam = "all";

  if(level.teambased) {
    enemyteam = team_utility::getotherteam(self.team);
  }

  closestdist = 0;

  foreach(enemy in level.teamdata[enemyteam]["players"]) {
    distsq = distancesquared(spawnpoint.origin, enemy.origin);

    if(distsq < closestdist) {
      closestdist = distsq;
    }
  }

  if(closestdist < 250000) {
    return 0;
  }

  minenemydistsquared = min(closestdist, var_421fe949fcd1c649);
  scoringpercentage = minenemydistsquared / var_421fe949fcd1c649;
  return scoringpercentage * 100;
}

function function_6ee12c1c8b06235e(var_a92fbceda7b5d0c3, var_d55b2bd567d86532) {
  var_5604c97df7f05c1b = [];
  var_5604c97df7f05c1b["preferredDomPoints"] = var_a92fbceda7b5d0c3;
  var_5604c97df7f05c1b["secondaryDomPoints"] = var_d55b2bd567d86532;
  return var_5604c97df7f05c1b;
}

function preferdompoints(spawnpoint) {
  preferreddompoints = level.spawnglobals.activespawncontext.factorparams["preferredDomPoints"];
  secondarydompoints = level.spawnglobals.activespawncontext.factorparams["secondaryDomPoints"];
  scriptdata = spawnpoint.scriptdata;

  if(isDefined(scriptdata.domflagassignments)) {
    if(scriptdata.domflagassignments &preferreddompoints) {
      return 100;
    } else if(scriptdata.domflagassignments &secondarydompoints) {
      return 50;
    }
  }

  return 0;
}

function preferclosepoints(spawnpoint) {
  closestpoints = level.spawnglobals.activespawncontext.factorparams["closestPoints"];

  foreach(point in closestpoints) {
    if(spawnpoint == point) {
      return 100;
    }
  }

  return 0;
}

function function_a2156a6b6455e771(spawnpoint, team) {
  if(spawnpoint.teambase == team) {
    return 100;
  }

  return 0;
}

function function_33865217caa9b6ca(spawnpoint) {
  enemyteam = "all";

  if(level.teambased) {
    enemyteam = team_utility::getotherteam(self.team);
  }

  assert(spawnpoint.hassightdata[enemyteam]);
  sightfraction = 1 - spawnpoint.maxsightvalue[enemyteam];
  var_e65655ad357ce225 = spawnlogic::getmaxdistancetolos();
  distancetolos = sightfraction * var_e65655ad357ce225;

  if(distancetolos > 1200) {
    scorepercent = (var_e65655ad357ce225 - distancetolos) / (var_e65655ad357ce225 - 1200);
    return (100 * scorepercent);
  }

  scorepercent = distancetolos / 1200;
  return 100 * scorepercent;
}

function function_cc3f0271f6d938bc(spawnpoint) {
  enemyteam = "all";

  if(level.teambased) {
    enemyteam = team_utility::getotherteam(self.team);
  }

  assert(spawnpoint.hassightdata[enemyteam]);
  sightfraction = 1 - spawnpoint.maxsightvalue[enemyteam];
  spawnpoint.analytics.maxenemysightfraction = sightfraction;
  return (1 - sightfraction) * 0 + sightfraction * 100;
}

function function_878fda2d69acf2d6(spawnpoint) {
  enemyteam = "all";

  if(level.teambased) {
    enemyteam = team_utility::getotherteam(self.team);
  }

  assert(spawnpoint.hassightdata[enemyteam]);
  sightfraction = 1 - spawnpoint.maxjumpsightvalue[enemyteam];
  spawnpoint.analytics.maxjumpingenemysightfraction = sightfraction;
  return (1 - sightfraction) * 0 + sightfraction * 100;
}

function function_8e6b1934a865f43a(spawnpoint) {
  enemyteam = "all";

  if(level.teambased) {
    enemyteam = team_utility::getotherteam(self.team);
  }

  assert(spawnpoint.hassightdata[enemyteam]);
  sightfraction = 1 - spawnpoint.maxjumpsightvalue[enemyteam];
  var_28d1aefb290065b7 = sightfraction * spawnlogic::getmaxdistancetolos();

  if(var_28d1aefb290065b7 < 300) {
    return 0;
  }

  return 100;
}

function randomspawnscore(spawnpoint) {
  spawnpoint.analytics.randomscore = randomintrange(0, 99);
  return spawnpoint.analytics.randomscore;
}

function maxplayerspawninfluencedistsquared(spawnpoint) {
  return 3240000;
}

function function_daea503b73d07eed(var_360e40718a7a5093, var_2647c61cc3d3875a, var_5c9c9b4819784ca2, closestenemyinfluencedistsq) {
  var_5604c97df7f05c1b = [];
  var_5604c97df7f05c1b[#"hash_6eb7aa82908790d4"] = var_360e40718a7a5093;
  var_5604c97df7f05c1b[#"hash_ff12ea926c094dde"] = var_2647c61cc3d3875a;
  var_5604c97df7f05c1b[#"zonedeadzonedistsq"] = var_5c9c9b4819784ca2;
  var_5604c97df7f05c1b[#"closestenemyinfluencedistsq"] = closestenemyinfluencedistsq;
  return var_5604c97df7f05c1b;
}

function prefershortestdisttozone(spawnpoint) {
  spawncontext = level.spawnglobals.activespawncontext;
  var_cf42cbdac19596ab = spawncontext.factorparams[#"hash_6eb7aa82908790d4"];
  distsq = spawnpoint.scriptdata.var_a881d5343a45f1a6[var_cf42cbdac19596ab];
  maxdistancesquared = spawncontext.factorparams[#"hash_ff12ea926c094dde"];
  percent = 1 - distsq / maxdistancesquared;
  return 100 * percent + 0;
}

function avoidclosetozone(spawnpoint) {
  spawncontext = level.spawnglobals.activespawncontext;
  var_cf42cbdac19596ab = spawncontext.factorparams[#"hash_6eb7aa82908790d4"];
  distsq = spawnpoint.scriptdata.var_a881d5343a45f1a6[var_cf42cbdac19596ab];
  var_5c9c9b4819784ca2 = spawncontext.factorparams[#"zonedeadzonedistsq"];
  return distsq < var_5c9c9b4819784ca2 ? 0 : 100;
}

function function_ff378bba0b02d878(spawnpoint) {
  lastteamspawnpoint = level.spawnglobals.lastteamspawnpoints[self.team];

  if(!isDefined(lastteamspawnpoint)) {
    return 0;
  }

  distsq = distancesquared(lastteamspawnpoint.origin, spawnpoint.origin);
  distsq = int(min(distsq, 9000000));
  percent = 1 - distsq / 9000000;
  return 100 * percent + 0;
}

function function_96503a41b2479b4a(spawnpoint) {
  spawnglobals = level.spawnglobals;
  assert(isDefined(spawnglobals.hasclusterdata));
  assert(isDefined(spawnglobals.teamclusters[self.team]));
  var_7010280b1728a0c6 = -1;

  foreach(cluster in spawnglobals.teamclusters[self.team].clusterlist) {
    if(cluster.players.size <= 1) {
      continue;
    }

    distsq = distance2dsquared(cluster.center, spawnpoint.origin);

    if(var_7010280b1728a0c6 < 0 || distsq < var_7010280b1728a0c6) {
      var_7010280b1728a0c6 = distsq;
    }
  }

  if(var_7010280b1728a0c6 < 0) {
    return 0;
  }

  if(var_7010280b1728a0c6 < 10000) {
    return 100;
  }

  var_7010280b1728a0c6 = int(min(var_7010280b1728a0c6, 9000000));
  percent = 1 - (var_7010280b1728a0c6 - 10000) / 8990000;
  return 100 * percent + 0;
}

function scriptonlytest(spawnpoint) {
  return false;
}

function sprintChooseStartspawn(spawnpoint) {
  if(self.var_1951173f8967b02 == spawnpoint.script_noteworthy) {
    return 100;
  }

  return 0;
}

function prefernearsinglepoint(spawnpoint) {
  spawncontext = level.spawnglobals.activespawncontext;
  pointpos = spawncontext.factorparams["singlePointPos"];
  mindistsq = spawncontext.factorparams["minDistToSinglePointSq"];
  maxdistsq = spawncontext.factorparams["maxDistToSinglePointSq"];
  var_74a785d35d77468f = spawncontext.factorparams["distRangeToSinglePointSq"];
  assert(var_74a785d35d77468f + 0.1 <= maxdistsq - mindistsq && var_74a785d35d77468f - 0.1 >= maxdistsq - mindistsq);
  distsq = distance2dsquared(pointpos, spawnpoint.origin);

  if(distsq >= maxdistsq) {
    return 0;
  }

  if(distsq <= mindistsq) {
    return 100;
  }

  scorepercent = 1 - (distsq - mindistsq) / var_74a785d35d77468f;
  return 100 * scorepercent;
}

function avoidcurrentspawntraps(spawnpoint) {
  spawncontext = level.spawnglobals.activespawncontext;
  combo = function_d5911f4a65268b10(spawnpoint, spawncontext.team);
  pointratio = pow(0.25, combo);
  return 100 * pointratio;
}

function function_31211560fea609e4(spawnpoint) {
  spawnpoint.scriptdata.var_8c520c1d492c59c4 = [];
}

function function_3d2c185018b63696(player, callbackparams, attacker) {
  if(!player) {
    return;
  }

  if(isDefined(player.var_2fbd1e2a65dc3c11)) {
    return;
  }

  if((isPlayer(attacker) || isagent(attacker) && isalive(attacker)) && !player player_utility::isenemy(attacker)) {
    return;
  }

  if(gettime() - player.lastspawntime > (level.var_1dca48bea1e01274 ?? function_40efd43fe03633f0())) {
    return;
  }

  if(isDefined(player.lastspawnpoint)) {
    player.var_2fbd1e2a65dc3c11 = player.lastspawnpoint;
    function_2586c1c5a4c73ac5(player.lastspawnpoint, player.team);
  }
}

function function_2586c1c5a4c73ac5(spawnpoint, team) {
  currenttimems = gettime();

  if(!level.teambased) {
    team = "none";
  }

  scriptdata = level.spawnglobals.spawnpointscriptdata[spawnpoint.index];

  if(!isDefined(scriptdata.var_8c520c1d492c59c4)) {
    return;
  }

  combostruct = scriptdata.var_8c520c1d492c59c4[team] ?? undefined;

  if(!isDefined(combostruct)) {
    combostruct = spawnStruct();
    combostruct.starttimems = currenttimems;
    combostruct.var_da791ba9e5d034b8 = currenttimems;
    combostruct.trapcount = 1;
    scriptdata.var_8c520c1d492c59c4[team] = combostruct;
    return;
  }

  if(currenttimems - combostruct.var_da791ba9e5d034b8 > function_a3316d1c3759fc6c()) {
    combostruct.starttimems = currenttimems;
    combostruct.trapcount = 1;
  } else {
    combostruct.trapcount++;
  }

  combostruct.var_da791ba9e5d034b8 = currenttimems;
}

function function_d5911f4a65268b10(spawnpoint, team) {
  currenttimems = gettime();

  if(!level.teambased) {
    team = "none";
  }

  scriptdata = level.spawnglobals.spawnpointscriptdata[spawnpoint.index];
  combostruct = scriptdata.var_8c520c1d492c59c4[team] ?? undefined;

  if(isDefined(combostruct)) {
    if(currenttimems - combostruct.var_da791ba9e5d034b8 < function_a3316d1c3759fc6c()) {
      return combostruct.trapcount;
    }
  }

  return 0;
}

function function_b8c457d1ff48b5c8() {
  return level.var_1dca48bea1e01274 ?? function_40efd43fe03633f0();
}

function private function_40efd43fe03633f0() {
  timems = 2000;
  dvaroverride = getdvarfloat(@ "hash_851a3f508adcd1dd", -1);

  if(dvaroverride > 0) {
    timems = dvaroverride * 1000;
  }

  level.var_1dca48bea1e01274 = timems;
  return timems;
}

function function_a3316d1c3759fc6c() {
  timems = 6000;
  dvaroverride = getdvarfloat(@ "hash_3b2062ace30035", -1);

  if(dvaroverride > 0) {
    timems = dvaroverride * 1000;
  }

  return timems;
}

function avoidrugbyoffsides(spawnpoint) {
  spawncontext = level.spawnglobals.activespawncontext;
  juggpos = spawncontext.factorparams["juggPos"];
  var_70cca0bffac2893b = spawncontext.factorparams["rugbyFieldDir2D"];
  var_1fc0fa8d23402d75 = (spawnpoint.origin - juggpos) * (1, 1, 0);
  dot = vectordot(var_1fc0fa8d23402d75, var_70cca0bffac2893b);

  if(dot >= 0) {
    return 0;
  }

  return 100;
}

function oneusespawns(spawnpoint) {
  scriptdata = spawnpoint.scriptdata;

  if(scriptdata.used) {
    return 0;
  }

  return 100;
}

function avoidclosetodefenderflag(spawnpoint, paramlist) {
  var_76d589e19567fe6d = undefined;
  var_e4b7b818a9d56c2 = paramlist["activeCarrierPosition"];
  var_d977408b3452d2ce = paramlist["defenderFlagPosition"];
  var_5c9c9b4819784ca2 = paramlist["avoidDefenderFlagDeadZoneDistSq"];

  if(isDefined(var_e4b7b818a9d56c2)) {
    var_76d589e19567fe6d = var_e4b7b818a9d56c2;
  } else if(isDefined(var_d977408b3452d2ce)) {
    var_76d589e19567fe6d = var_d977408b3452d2ce;
  }

  if(isDefined(var_76d589e19567fe6d)) {
    distsquared = distancesquared(var_76d589e19567fe6d, spawnpoint.origin);
    return (distsquared < var_5c9c9b4819784ca2 ? 0 : 100);
  }

  return 100;
}

function avoidclosetodefenderflagspawn(spawnpoint, paramlist) {
  distsq = spawnpoint.scriptdata.distsqtodefenderfalgstart;
  var_5c9c9b4819784ca2 = paramlist["avoidDefenderFlagDeadZoneDistSq"];
  return distsq < var_5c9c9b4819784ca2 ? 0 : 100;
}

function avoidfrontlineoffsides(spawnpoint) {
  spawncontext = level.spawnglobals.activespawncontext;

  if(!(isDefined(spawncontext.factorparams) && isDefined(level.frontlinedata))) {
    return 100;
  }

  teamforward = spawncontext.factorparams["teamForward"];
  frontlinepoint = frontline::function_3d6018358065499a(spawnpoint.origin);
  tospawn = vectorNormalize(spawnpoint.origin - frontlinepoint);
  dot = vectordot(tospawn, teamforward);

  if(dot >= 0) {
    return 0;
  }

  return 100;
}

function preferoptimalfrontlinedist(spawnpoint) {
  spawncontext = level.spawnglobals.activespawncontext;

  if(!(isDefined(spawncontext.factorparams) && isDefined(level.frontlinedata))) {
    return 100;
  }

  idealdistsq = spawncontext.factorparams["idealDistSq"];
  distsq2d = frontline::function_319c43e923454d67(spawnpoint.origin);
  percent = clamp(1 - abs(distsq2d - idealdistsq) / idealdistsq, 0, 1);
  return 100 * percent + 0;
}

function preferunoccupiedlanes(spawnpoint) {
  spawncontext = level.spawnglobals.activespawncontext;
  maxdistancesquared = 67108864;
  distsq2d = frontline::function_d8ca994cf0504f9c(spawnpoint.origin, self.team);
  percent = clamp(1 - distsq2d / maxdistancesquared, 0, 1);
  return 100 * percent + 0;
}

function private on_player_spawned(params) {
  self.var_2fbd1e2a65dc3c11 = undefined;
}

function private on_player_death(params) {
  function_3d2c185018b63696(self, params, params.attacker);
}

function private on_player_damaged(params) {
  function_3d2c185018b63696(self, params, params.eattacker);
}