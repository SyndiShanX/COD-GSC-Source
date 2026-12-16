/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\wm_objectives_util.gsc
*******************************************************/

#using script_194f8050b4a6d3a1;

#namespace wm_objectives_util;

function getobjectiveparam(member, defvalue) {
  if(isDefined(level.zone) && isDefined(level.zone.objective.params[member])) {
    return level.zone.objective.params[member];
  }

  return defvalue;
}

function function_1873b4024a26afb7(zone) {
  foreach(player in level.players) {
    if(player.isplanting) {
      return false;
    }
  }

  return true;
}

function function_8ee2d56dd607cfa7(zone) {
  sam_sites = zone.turrets;

  foreach(turret in sam_sites) {
    if(!isDefined(turret)) {
      continue;
    }

    if(turret.var_1d6569c949818a9b == "defuse") {
      return false;
    }
  }

  foreach(player in level.players) {
    if(player.var_656c75764302edc1) {
      return false;
    }
  }

  return true;
}

function function_67b316ac48344f73(zone) {
  foreach(capture_zone in zone.capture_zones) {
    if(capture_zone.touchlist[game["attackers"]].size > 0) {
      return false;
    }
  }

  return true;
}

function function_6aa161da52a5fbe6(zone) {
  if(!isDefined(level.escortvehicles[0])) {
    return true;
  }

  tank = level.escortvehicles[0];
  nearbyrange = getdvarint(@ "hash_9133c54c3f6aee07", 300);
  attackers = teams::getteamdata(game["attackers"], "alivePlayers");
  nearbyattackers = sortbydistancecullbyradius(attackers, tank.origin, nearbyrange);

  if(nearbyattackers.size > 0) {
    return false;
  }

  return true;
}

function function_efad2a9c9d82a0f4(zone) {
  foreach(hackzone in zone.hackzones) {
    if(hackzone.ishacking) {
      return false;
    }

    if(hackzone.hacked && !hackzone.complete) {
      return false;
    }
  }

  return true;
}

function function_5f3f1056cae339d1(zone) {
  foreach(contestzone in zone.contestzones) {
    if(contestzone.robbed) {
      return false;
    }
  }

  return true;
}