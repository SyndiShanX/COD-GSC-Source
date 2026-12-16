/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\sentientpoolmanager.gsc
**********************************************/

#using scripts\common\utility;

#namespace sentientpoolmanager;

function init() {
  utility::flag_init("sentientpoolmanager_initialized");
  createthreatbiasgroup("Tactical_Static");
  createthreatbiasgroup("Tactical_Moving");
  createthreatbiasgroup("Lethal_Static");
  createthreatbiasgroup("Lethal_Moving");
  createthreatbiasgroup("Level_Vehicle");
  createthreatbiasgroup("Killstreak_Static");
  createthreatbiasgroup("Killstreak_Air");
  createthreatbiasgroup("Killstreak_Ground");
  createthreatbiasgroup("Drone");
  setignoremegroup("Killstreak_Ground", "Killstreak_Ground");
  setignoremegroup("Killstreak_Air", "Killstreak_Ground");
  setignoremegroup("Killstreak_Air", "Killstreak_Air");
  setignoremegroup("Killstreak_Ground", "Killstreak_Air");
  level.sentientpools = [];
  level.sentientpools[level.sentientpools.size] = "Tactical_Static";
  level.sentientpools[level.sentientpools.size] = "Tactical_Moving";
  level.sentientpools[level.sentientpools.size] = "Lethal_Static";
  level.sentientpools[level.sentientpools.size] = "Lethal_Moving";
  level.sentientpools[level.sentientpools.size] = "Level_Vehicle";
  level.sentientpools[level.sentientpools.size] = "Killstreak_Static";
  level.sentientpools[level.sentientpools.size] = "Killstreak_Air";
  level.sentientpools[level.sentientpools.size] = "Killstreak_Ground";
  level.sentientpools[level.sentientpools.size] = "Drone";
  level.activesentients = [];

  for(i = 0; i < level.sentientpools.size; i++) {
    level.activesentients[level.sentientpools[i]] = [];
  }

  utility::flag_set("sentientpoolmanager_initialized");
}

function registersentient(threatbiasgroup, var_7abeff39c291fc41, isexplosive, var_29232a9774002e87, var_3b8ee7e3e8397398, var_d1d5db309b77a8bb) {
  var_3b4e3a6091c7c218 = -1;

  for(i = 0; i < level.sentientpools.size; i++) {
    if(level.sentientpools[i] == threatbiasgroup) {
      var_3b4e3a6091c7c218 = i;
      break;
    }
  }

  if(var_3b4e3a6091c7c218 == -1) {
    assert(var_3b4e3a6091c7c218, "<dev string:x24>" + threatbiasgroup);
    return;
  }

  if(isDefined(self.sentientpool)) {
    return;
  }

  sentientcounts = getsentientcounts();
  sentientlimits = getsentientlimits();

  if(sentientcounts["other"] + sentientcounts["expendable"] >= sentientlimits["other"]) {
    maderoom = level removebestsentient(var_3b4e3a6091c7c218);

    if(!maderoom) {
      return;
    }
  }

  self.sentientpool = threatbiasgroup;
  self.sentientaddedtime = gettime();
  self.sentientpoolindex = self getentitynumber();
  team = undefined;

  if(isstring(var_7abeff39c291fc41)) {
    team = var_7abeff39c291fc41;
  } else if(isPlayer(var_7abeff39c291fc41)) {
    team = var_7abeff39c291fc41.team;
  }

  succeeded = undefined;

  if(isDefined(team) && !isagent(self)) {
    originalteam = self.team;
    self.team = undefined;
    succeeded = self makeentitysentient(team, undefined, var_3b8ee7e3e8397398, var_d1d5db309b77a8bb);

    if(!succeeded) {
      self.team = originalteam;
    }
  }

  if(succeeded) {
    self setthreatbiasgroup(threatbiasgroup);

    if(isexplosive) {
      self makeentitynomeleetarget();
    }

    level.activesentients[threatbiasgroup][self.sentientpoolindex] = self;
    thread monitorsentient(var_29232a9774002e87);
  }
}

function monitorsentient(var_29232a9774002e87) {
  level endon(#"game_ended");
  poolid = self.sentientpool;
  keyid = self.sentientpoolindex;
  utility::waittill_any("death", "remove_sentient", var_29232a9774002e87);
  unregistersentient(poolid, keyid);
}

function removebestsentient(var_64f835837d091607) {
  assert(var_64f835837d091607 >= 0 && var_64f835837d091607 < level.sentientpools.size);
  bestsentient = undefined;

  for(i = 0; i <= var_64f835837d091607; i++) {
    assert(isDefined(level.sentientpools[i]));
    bestsentient = getbestsentientfrompool(level.sentientpools[i]);

    if(isDefined(bestsentient)) {
      break;
    }
  }

  if(!isDefined(bestsentient)) {
    return false;
  }

  bestsentient unregistersentient(bestsentient.sentientpool, bestsentient.sentientpoolindex);
  return true;
}

function getbestsentientfrompool(pooltype) {
  bestsentient = undefined;
  oldesttime = undefined;

  foreach(sentient in level.activesentients[pooltype]) {
    if(!isDefined(oldesttime) || sentient.sentientaddedtime < oldesttime) {
      oldesttime = sentient.sentientaddedtime;
      bestsentient = sentient;
    }
  }

  return bestsentient;
}

function unregistersentient(poolid, keyid) {
  if(!(isDefined(poolid) && isDefined(keyid))) {
    return;
  }

  level.activesentients[poolid][keyid] = undefined;

  if(isDefined(self)) {
    self.sentientpool = undefined;
    self.sentientpoolindex = undefined;

    if(!isagent(self)) {
      self freeentitysentient();
    }
  }
}

function function_ad3d873516899a0e() {
  var_f089e9fea8462fc5 = [];

  foreach(pooltype in level.activesentients) {
    var_f089e9fea8462fc5 = arraycombineunique(var_f089e9fea8462fc5, pooltype);
  }

  return var_f089e9fea8462fc5;
}