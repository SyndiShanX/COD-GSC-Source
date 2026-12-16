/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3e92f2666b75a897.gsc
**********************************************/

#using scripts\common\ai\aitypes\combat.gsc;
#using scripts\asm\asm_bb;
#using scripts\asm\shared\utility;
#using scripts\common\utility;

#namespace melee;

function initmeleefunctions(taskid) {
  self.meleerangesq = 6724;
  self.meleechargedistvsplayer = 100;
  self.meleeactorboundsradius = 32;
  self.acceptablemeleefraction = 0.98;
  self.fnismeleevalid = &ismeleevalid;
  self.fncanmovefrompointtopoint = &canmovefrompointtopoint;
  return anim.success;
}

function canmovefrompointtopoint(start, end) {
  return self maymovefrompointtopoint(start, end, 0, 1);
}

function meleedeathhandler(enemy) {
  self endon(#"melee_finished");
  self waittill(#"terminate_ai_threads");
  asm_bb::bb_clearmeleetarget();
}

function melee_destroy() {
  self clearbtgoal(3);
  self function_a227728f297b8669();
}

function getmeleechargerange(target) {
  if(isPlayer(target)) {
    var_a870a0f8f2ff58dc = self.meleechargedistvsplayer;
  } else {
    var_a870a0f8f2ff58dc = self.meleechargedist;
  }

  if(!combat::hasammoinclip()) {
    reloadmultiplier = self.meleechargedistreloadmultiplier;
    var_a870a0f8f2ff58dc *= reloadmultiplier;
  }

  return var_a870a0f8f2ff58dc;
}

function gettargetchargepos(target) {
  assert(isDefined(target));
  targetpos = target.origin;
  metotarget = target.origin - self.origin;
  metotarget = vectorNormalize(metotarget);
  targetpos -= metotarget * self.meleeactorboundsradius;
  targetposdropped = getclosestpointonnavmesh(targetpos, self);

  if(abs(targetpos[2] - targetposdropped[2]) > self.maxzdiff) {
    return;
  }

  traceresults = navtrace(self.origin, targetposdropped, self, 1);
  fraction = traceresults["fraction"];

  if(fraction < self.acceptablemeleefraction) {
    return;
  }

  return targetposdropped;
}

function canmeleeduringstealth() {
  if(isDefined(self.ent_flag["_stealth_enabled"]) && self.ent_flag["_stealth_enabled"]) {
    if(isDefined(self.ent_flag["_stealth_attack"]) && !self.ent_flag["_stealth_attack"]) {
      return 0;
    }
  }

  return anim.success;
}

function iseitherofusalreadyinmelee(optionaltargetoverride) {
  meleetarget = self.enemy;

  if(isDefined(optionaltargetoverride)) {
    meleetarget = optionaltargetoverride;
  }

  if(self.in_melee) {
    return true;
  }

  if(meleetarget.in_melee) {
    if(!isDefined(meleetarget.meleepartner)) {
      if(isPlayer(meleetarget)) {
        meleetarget function_a227728f297b8669();
      } else {
        assert(isDefined(meleetarget.var_a6aa8551fbd7eddd) || meleetarget.var_56a5b757af5bed42 || meleetarget.var_1acd684935b83642, "<dev string:x24>");
      }
    }

    if(meleetarget.in_melee) {
      return true;
    }
  }

  return false;
}

function ismeleerangevalid(target) {
  assert(isDefined(self.meleemaxzdiff));

  if(abs(target.origin[2] - self.origin[2]) > self.meleemaxzdiff) {
    return false;
  }

  chargedist = getmeleechargerange(target);
  chargedistsq = chargedist * chargedist;
  enemydistancesq = distancesquared(self.origin, target.origin);
  return enemydistancesq <= chargedistsq;
}

function ismeleevalid_common(target, var_fbcde6803574d9b4) {
  if(self.dontmelee) {
    return false;
  }

  if(!isDefined(target)) {
    return false;
  }

  if(target.dontmelee) {
    return false;
  }

  if(!isalive(self)) {
    return false;
  }

  if(!isalive(target)) {
    return false;
  }

  return true;
}

function ismeleevalid(target, var_fbcde6803574d9b4) {
  if(!ismeleevalid_common(target, var_fbcde6803574d9b4)) {
    return false;
  }

  if(var_fbcde6803574d9b4) {
    if(isDefined(self.a.onback) || self.currentpose == "prone") {
      return false;
    }

    if(!utility::melee_checktimer(self.unittype, 1)) {
      return false;
    }

    if(isDefined(self.pathgoalpos) && self.facemotion && lengthsquared(self.velocity) > 1) {
      metotarget = target.origin - self.origin;
      distmetotarget = length(metotarget);

      if(distmetotarget > 60) {
        metotarget /= distmetotarget;
        lookaheadpos = self getposonpath(30);
        var_4a183ef0098fd68f = vectorNormalize(lookaheadpos - self.origin);

        if(vectordot(var_4a183ef0098fd68f, metotarget) < -0.5) {
          return false;
        }
      }
    }
  }

  if(isDefined(self.grenade) && self.frontshieldanglecos == 1) {
    return false;
  }

  if(self.enemy == self.lastfailedmeleechargetarget && gettime() <= self.nextmeleechecktime) {
    return false;
  }

  if(target.dontattackme || target.ignoreme || target.dontmeleeme) {
    return false;
  }

  if(!isai(target) && !isPlayer(target)) {
    return false;
  }

  if(isDefined(self.meleealwayswin) && isDefined(target.meleealwayswin)) {
    return false;
  }

  if(isDefined(self.meleealwayswin) && isDefined(target.magic_bullet_shield) || isDefined(target.meleealwayswin) && isDefined(self.magic_bullet_shield)) {
    return false;
  }

  var_33c1e4a9127e8142 = 0;

  if(isagent(target)) {
    if(self.bsoldier) {
      var_33c1e4a9127e8142 = 1;
    }
  } else if(!isbot(target)) {
    var_33c1e4a9127e8142 = isai(target);
  }

  if(var_33c1e4a9127e8142) {
    if(target isinscriptedstate()) {
      return false;
    }

    if(target utility::doinglongdeath() || target.delayeddeath) {
      return false;
    }

    assert(isDefined(self.stairsstate));
    assert(isDefined(target.stairsstate));

    if(self.stairsstate != "none" || target.stairsstate != "none") {
      return false;
    }

    if(target.unittype != "soldier" && target.unittype != "civilian" && target.unittype != "juggernaut") {
      return false;
    }
  }

  if(!self.meleeignoreplayerstance || !isPlayer(target)) {
    if(isPlayer(target)) {
      enemypose = target getstance();
    } else {
      enemypose = target.currentpose;
    }

    if(enemypose != "stand" && enemypose != "crouch") {
      return false;
    }
  }

  if(isDefined(self.magic_bullet_shield) && isDefined(target.magic_bullet_shield)) {
    return false;
  }

  if(isDefined(target.grenade)) {
    return false;
  }

  if(isDefined(target.lowcovervolume) && target.underlowcover) {
    return false;
  }

  return true;
}