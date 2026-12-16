/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\asm\soldier\grenade_response.gsc
****************************************************/

#using scripts\anim\shared;
#using scripts\asm\asm;

#namespace grenade_response;

function playgrenadereturnthrowanim(asmname, statename, params) {
  self endon(statename + "_finished");
  throwanim = asm::asm_getanim(asmname, statename);
  throwxanim = asm::asm_getxanim(statename, throwanim);
  self animmode("zonly_physics");

  if(isDefined(self.grenade) && distancesquared(self.grenade.origin, self.origin) > 36) {
    self orientmode("face angle", vectortoyaw(self.grenade.origin - self.origin));
  }

  self aisetanim(statename, throwanim);
  var_d7dc30ad9015a913 = animhasnotetrack(throwxanim, "grenade_left");
  var_17c2051a3138e71c = animhasnotetrack(throwxanim, "grenade_right");
  var_3ccb0ddc5c7936bc = var_d7dc30ad9015a913 || var_17c2051a3138e71c;

  if(var_3ccb0ddc5c7936bc) {
    shared::placeweaponon(self.weapon, "left");
    thread asm::asm_donotetracks(asmname, statename);

    if(var_d7dc30ad9015a913) {
      self waittillmatch(statename, #"grenade_left");
    } else {
      self waittillmatch(statename, #"grenade_right");
    }

    self pickupgrenade();
    addbattlechatternotify(self, undefined, "use", "frag_grenade");
    grenadevel = self getgrenadetossvel();

    if(isDefined(grenadevel)) {
      grenadeangle = vectortoyaw(grenadevel);
      self orientmode("face angle", grenadeangle);
    }

    self waittillmatch(statename, #"grenade_throw");
  } else {
    thread asm::asm_donotetracks(asmname, statename);
    self waittillmatch(statename, #"grenade_throw");
    self pickupgrenade();
    addbattlechatternotify(self, undefined, "use", "frag_grenade");
  }

  if(isDefined(self.grenade)) {
    self throwgrenade();
  }

  wait 1;
  self notify(#"killanimscript");
}

function terminategrenadereturnthrowanim(asmname, statename, params) {
  asm::asm_fireephemeralevent("grenade_response", "return throw complete");
  shared::placeweaponon(self.weapon, "right");

  if(isDefined(self.oldgrenadeweapon)) {
    self.grenadeweapon = self.oldgrenadeweapon;
    self.oldgrenadeweapon = undefined;
  }
}

function islowthrowsafe() {
  start = (self.origin[0], self.origin[1], self.origin[2] + 20);
  end = start + anglesToForward(self.angles) * 50;
  return sighttracepassed(start, end, 0, undefined);
}

function choosegrenadereturnthrowanim(asmname, statename, params) {
  throwdist = 1000;

  if(isDefined(self.enemy)) {
    throwdist = distance(self.origin, self.enemy.origin);
  }

  if(throwdist < 600 && islowthrowsafe()) {
    if(throwdist < 300) {
      return asm::asm_lookupanimfromalias(statename, "throw_short");
    } else {
      return asm::asm_lookupanimfromalias(statename, "throw_long");
    }
  }

  return asm::asm_lookupanimfromalias(statename, "throw_default");
}

function playgrenadeavoidanim(asmname, statename, params) {
  self.asm.bshouldattemptdive = randomint(100) > 50;
}

function shouldgrenadedive(asmname, statename, tostatename, params) {
  if(!self.asm.bshouldattemptdive) {
    return false;
  }

  if(self.currentpose != "stand") {
    return false;
  }

  if(!isDefined(self.grenade)) {
    return false;
  }

  var_ba0732f6d1b27284 = 0;
  var_ba0732f6d1b27284 = angleclamp180(vectortoangles(self.grenade.origin - self.origin)[1] - self.angles[1]);

  if(abs(var_ba0732f6d1b27284) < 90 && params == "backward") {
    return false;
  }

  diveanim = asm::asm_getanim(asmname, tostatename);
  divexanim = asm::asm_getxanim(tostatename, diveanim);
  moveby = getmovedelta(divexanim, 0, 0.5);
  divetopos = self localtoworldcoords(moveby);

  if(!self maymovetopoint(divetopos)) {
    return false;
  }

  return true;
}

function grenadeavoid_terminate(asmname, statename, params) {
  self.asm.bshouldattemptdive = undefined;
}