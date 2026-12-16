/******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\utility\outline.gsc
******************************************/

#using scripts\common\math;
#using scripts\mp\outline;
#using scripts\mp\utility\player;
#using scripts\mp\utility\squad_utility;
#using scripts\mp\utility\team_utility;
#using scripts\mp\utility\teams;

#namespace outline;

function outlineenableforall(var_72bacf1a84917ff4, hudoutlineassetname, prioritygroup, var_dee59419df84c9c4 = 0) {
  prioritygroup = getxhash(prioritygroup);
  return outlineenableinternal(var_72bacf1a84917ff4, level.players, hudoutlineassetname, prioritygroup, "ALL", undefined, undefined, undefined, var_dee59419df84c9c4);
}

function function_a60f67cb8f5b4ca5(var_72bacf1a84917ff4, hudoutlineassetname, prioritygroup) {
  prioritygroup = getxhash(prioritygroup);
  return function_b8b81b3d2c58f000(var_72bacf1a84917ff4, hudoutlineassetname, prioritygroup);
}

function function_cc0ba57bbdf62b90(var_72bacf1a84917ff4, playersvisibleto, hudoutlineassetname, prioritygroup) {
  prioritygroup = getxhash(prioritygroup);
  return outlineenableinternal(var_72bacf1a84917ff4, playersvisibleto, hudoutlineassetname, prioritygroup, "ALL");
}

function outlineenableforteam(var_72bacf1a84917ff4, var_471181657d3e58e6, hudoutlineassetname, prioritygroup, var_39608ff9f170fda3, var_d478999d804948f6, var_51b3f2faa57d7ee8) {
  prioritygroup = getxhash(prioritygroup);

  if(team_utility::isgameplayteam(var_471181657d3e58e6)) {
    playersvisibleto = teams::getteamdata(var_471181657d3e58e6, "players");
  } else {
    playersvisibleto = [];
  }

  if(isDefined(var_39608ff9f170fda3)) {
    var_7ca2ccbf7012c93 = [];

    if(isarray(var_39608ff9f170fda3)) {
      var_7ca2ccbf7012c93 = var_39608ff9f170fda3;
    } else if(isPlayer(var_39608ff9f170fda3)) {
      var_7ca2ccbf7012c93 = [var_39608ff9f170fda3];
    }

    foreach(var_8e335378083f60b4 in var_7ca2ccbf7012c93) {
      if(var_8e335378083f60b4.team == var_471181657d3e58e6) {
        playersvisibleto = arrayremove(playersvisibleto, var_8e335378083f60b4);
      }
    }
  }

  return outlineenableinternal(var_72bacf1a84917ff4, playersvisibleto, hudoutlineassetname, prioritygroup, "TEAM", var_471181657d3e58e6, undefined, var_d478999d804948f6, undefined, var_51b3f2faa57d7ee8);
}

function function_6901ecad424487e8(var_72bacf1a84917ff4, var_973dacb2daa897a3, hudoutlineassetname, prioritygroup, var_d478999d804948f6, var_51b3f2faa57d7ee8) {
  prioritygroup = getxhash(prioritygroup);
  assert(isarray(var_973dacb2daa897a3), "<dev string:x24>");
  playersvisibleto = [];

  foreach(team in var_973dacb2daa897a3) {
    if(team_utility::isgameplayteam(team)) {
      playersvisibleto = arraycombine(playersvisibleto, teams::getteamdata(team, "players"));
    }
  }

  return outlineenableinternal(var_72bacf1a84917ff4, playersvisibleto, hudoutlineassetname, prioritygroup, "TEAM", var_973dacb2daa897a3, undefined, var_d478999d804948f6, undefined, var_51b3f2faa57d7ee8);
}

function outlineenableforsquad(var_72bacf1a84917ff4, var_471181657d3e58e6, squadindex, hudoutlineassetname, prioritygroup) {
  prioritygroup = getxhash(prioritygroup);
  assert(squad_utility::issquadmode(), "<dev string:x41>");
  assert(isDefined(level.squaddata[var_471181657d3e58e6]), "<dev string:x76>" + var_471181657d3e58e6);
  assert(!isDefined(level.squaddata[var_471181657d3e58e6]) || isDefined(level.squaddata[var_471181657d3e58e6][squadindex]), "<dev string:xb8>" + squadindex);
  return outlineenableinternal(var_72bacf1a84917ff4, level.squaddata[var_471181657d3e58e6][squadindex].players, hudoutlineassetname, prioritygroup, "SQUAD", var_471181657d3e58e6, squadindex);
}

function outlineenableforplayer(var_72bacf1a84917ff4, var_7dd27c2ee8d854d6, hudoutlineassetname, prioritygroup, var_d478999d804948f6 = 0, var_dee59419df84c9c4 = 0) {
  prioritygroup = getxhash(prioritygroup);

  if(isagent(var_7dd27c2ee8d854d6) || !isent(var_72bacf1a84917ff4)) {
    return outlinegenerateuniqueid();
  }

  return outlineenableinternal(var_72bacf1a84917ff4, [var_7dd27c2ee8d854d6], hudoutlineassetname, prioritygroup, "ENTITY", undefined, undefined, var_d478999d804948f6, var_dee59419df84c9c4);
}

function function_e5be62c454a35e6c(ent, outlineid) {
  return isDefined(ent.var_716bb85de567f581[outlineid]);
}

function function_d922cfa94c5afc77(ent, outlineid) {
  return function_e5be62c454a35e6c(ent, outlineid) && !ent.var_716bb85de567f581[outlineid].isdisabled;
}

function function_546d21e688121132(ent, outlineid) {
  return isDefined(ent) && isDefined(outlineid) && isDefined(ent.outlines[outlineid]);
}

function isoutlineenabled(ent, outlineid) {
  return function_546d21e688121132(ent, outlineid) && !ent.outlines[outlineid].isdisabled;
}

function outlinedisable(id, var_a180bd51b09ab4ad) {
  assert(int(id) == id, "<dev string:x109>");
  outlinedisableinternal(id, var_a180bd51b09ab4ad);
}

function function_415935581857e2e(id, var_a180bd51b09ab4ad) {
  assert(int(id) == id, "<dev string:x12f>");
  function_e8a0016e4a4b5903(id, var_a180bd51b09ab4ad);
}

function outlinerefresh(var_a180bd51b09ab4ad) {
  assert(isDefined(var_a180bd51b09ab4ad), "<dev string:x15e>");
  outlinerefreshinternal(var_a180bd51b09ab4ad);
}

function initoutlineoccluders() {
  level.outlineoccluders = [];
  level.outlineoccludersid = 0;
}

function addoutlineoccluder(position, radius) {
  outlineoccluder = spawnStruct();
  outlineoccluder.position = position;
  outlineoccluder.radius = radius;
  id = level.outlineoccludersid;
  level.outlineoccluders[id] = outlineoccluder;
  level.outlineoccludersid++;
  return id;
}

function removeoutlineoccluder(id) {
  level.outlineoccluders[id] = undefined;
}

function outlineoccluded(startpoint, endpoint) {
  foreach(occluder in level.outlineoccluders) {
    if(!(isDefined(occluder.position) && isDefined(occluder.radius))) {
      continue;
    }

    if(math::segmentvssphere(startpoint, endpoint, occluder.position, occluder.radius)) {
      return true;
    }
  }

  return false;
}

function function_67e3226e79560595(victimgroup, attacker, var_35133ea1d74d7e08, duration, outlineassetname = "snapshotgrenade", prioritygroup = #"equipment") {
  prioritygroup = getxhash(prioritygroup);
  assert(isDefined(victimgroup), "<dev string:x18f>");
  assert(isDefined(attacker), "<dev string:x1e8>");

  if(!isDefined(var_35133ea1d74d7e08)) {
    var_35133ea1d74d7e08 = [attacker];
  }

  if(!isarray(var_35133ea1d74d7e08)) {
    var_35133ea1d74d7e08 = [var_35133ea1d74d7e08];
  }

  if(!isDefined(duration)) {
    duration = 1000;
  } else {
    duration *= 1000;
  }

  outlinedata = spawnStruct();
  outlinedata.owner = attacker;
  outlinedata.isalive = 1;
  outlinedata.targets = [];
  outlinedata.endtimes = [];
  outlinedata.outlineids = [];

  if(!isarray(victimgroup)) {
    victimgroup = [victimgroup];
  }

  foreach(victim in victimgroup) {
    if(!isent(victim)) {
      continue;
    }

    entnum = victim getentitynumber();
    outlinedata.targets[entnum] = victim;
    outlinedata.endtimes[entnum] = gettime() + duration;
    outlinedata.outlineids[entnum] = outlineenableinternal(victim, var_35133ea1d74d7e08, outlineassetname, prioritygroup, "ENTITY");
  }

  outlinedata thread function_8d69f64cf9423512();
}

function private function_8d69f64cf9423512() {
  self endon(#"death");
  self.owner endon(#"joined_team");
  self.owner endon(#"joined_spectators");
  level endon(#"game_ended");

  if(!self.isalive) {
    return;
  }

  while(self.targets.size > 0) {
    foreach(id, target in self.targets) {
      target = self.targets[id];
      endtime = self.endtimes[id];
      outlineid = self.outlineids[id];

      if(!isDefined(target) || !player::isreallyalive(target) || gettime() >= endtime) {
        outlinedisable(outlineid, target);

        if(isDefined(target) && (isPlayer(target) || isbot(target))) {
          target _hudoutlineviewmodeldisable();
        }

        self.targets[id] = undefined;
        self.endtimes[id] = undefined;
        self.outlineids[id] = undefined;
      }
    }

    waitframe();
  }

  function_83d33d0ef124673b();
}

function private function_83d33d0ef124673b() {
  self notify(#"death");
  self.isalive = 0;

  foreach(id, target in self.targets) {
    target = self.targets[id];
    outlineid = self.outlineids[id];
    outlinedisable(outlineid, target);

    if(isDefined(target) && (isPlayer(target) || isbot(target))) {
      target _hudoutlineviewmodeldisable();
    }
  }
}

function _hudoutlineviewmodeldisable() {
  if(!isPlayer(self)) {
    return;
  }

  if(!player::isreallyalive()) {
    return;
  }

  self hudoutlineviewmodeldisable();
}

function _hudoutlineviewmodelenable(hudoutlineassetname, var_5be36dcf589800d = 0) {
  if(!isPlayer(self)) {
    assertmsg("<dev string:x24e>");
    return;
  }

  if(!player::isreallyalive()) {
    if(!var_5be36dcf589800d) {
      assertmsg("<dev string:x266>");
      return;
    }

    thread hudoutlineviewmodelenableonnextspawn(hudoutlineassetname);
    return;
  }

  self hudoutlineviewmodelenable(hudoutlineassetname);
}

function hudoutlineviewmodelenableonnextspawn(hudoutlineassetname) {
  level endon(#"game_ended");
  self waittill(#"spawned");

  if(!isDefined(self)) {
    return;
  }

  if(!player::isreallyalive()) {
    return;
  }

  if(!isPlayer(self)) {
    return;
  }

  self hudoutlineviewmodelenable(hudoutlineassetname);
}