/***********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\asm\cap\interactions\cap_ai_revival.gsc
***********************************************************/

#using scripts\asm\asm;

#namespace cap_ai_revival;

function needtoturninplace(asmname, statename, params) {
  angletodyingguy = absangleclamp180(self.revivetargetangles[1] - self.angles[1]);
  turnthresh = 45;

  if(angletodyingguy > turnthresh) {
    return true;
  }

  return false;
}

function capchooseturnanim(asmname, statename, params) {
  angletodyingguy = angleclamp180(self.revivetargetangles[1] - self.angles[1]);
  animindex = asm::yawdiffto2468(angletodyingguy);
  turnanim = asm::asm_lookupanimfromalias(statename, animindex);
  return turnanim;
}

function function_509d9a38242217b5(asmname, statename, params) {
  dyingguy = getdyingguy();
  self.var_13951377932b459f = 6;
  self.damagedirsuffix = "_back";

  if(isDefined(dyingguy)) {
    self.var_13951377932b459f = function_a7df89d3e427d246(dyingguy, self);
    self.damagedirsuffix = dyingguy getdamagedirectionsuffix();
  }

  self notify(#"hash_6f77e24ce5299ac6");
  return asm::asm_lookupanimfromalias(statename, self.var_13951377932b459f + self.damagedirsuffix);
}

function function_440b92f86231cd2f(asmname, statename, params) {
  return asm::asm_lookupanimfromalias(statename, self.var_13951377932b459f + self.damagedirsuffix);
}

function function_6f436a1fac816907(asmname, statename, params) {
  return asm::asm_lookupanimfromalias(statename, self.var_13951377932b459f + self.damagedirsuffix);
}

function function_5311b1152330585a(asmname, statename, params) {
  helper = function_b213471c2682646b();
  self.var_13951377932b459f = 6;

  if(isDefined(helper)) {
    self.var_13951377932b459f = function_a7df89d3e427d246(self, helper);
  }

  self.damagedirsuffix = getdamagedirectionsuffix();
  return asm::asm_lookupanimfromalias(statename, self.var_13951377932b459f + self.damagedirsuffix);
}

function function_73a09405b4c2d93e(asmname, statename, params) {
  return asm::asm_lookupanimfromalias(statename, self.var_13951377932b459f + self.damagedirsuffix);
}

function function_7cfa5771ae890efe(asmname, statename, params) {
  return asm::asm_lookupanimfromalias(statename, self.var_13951377932b459f + self.damagedirsuffix);
}

function stimnotehandler(note, params) {
  scriptablepart = "revival_helper_stim";

  if(self isscriptable() && self getscriptablehaspart(scriptablepart)) {
    statename = self asmgetcurrentstate(self.asmname);
    notehandler_stim(note, statename);
  }
}

function function_64f1f71682790b2d(asmname, statename, params) {
  self.var_13951377932b459f = 8;

  if(isDefined(self.revivetarget)) {
    totarget = self.revivetarget.origin - self.origin;
    angletodyingguy = angleclamp180(vectortoyaw(totarget) - self.angles[1]);
    self.var_13951377932b459f = asm::yawdiffto2468(angletodyingguy);
  }

  stance = "";

  if(self.currentpose == "crouch") {
    stance = "_crouch";
  }

  return asm::asm_lookupanimfromalias(statename, self.var_13951377932b459f + stance);
}

function function_f3e13d02d401c4f9(asmname, statename, params) {
  self.var_13951377932b459f = 6;
  self.damagedirsuffix = getdamagedirectionsuffix();
  return asm::asm_lookupanimfromalias(statename, self.var_13951377932b459f + self.damagedirsuffix);
}

function remoterevivenotehandler(note, params) {
  switch (note) {
    case #"hash_2c1d80fc22d55f17":
      self shoot(100, self.revivetarget);
      self.var_3724cf9bb3ac6bf7 = gettime();
      self.revivetarget notify(#"hash_1b94f40624367639");
      return;
  }
}

function function_a7df89d3e427d246(from, to) {
  angle = getangle(from, to);
  index = 6;

  if(angle >= 0) {
    index = 4;
  }

  return index;
}

function getdamagedirectionsuffix() {
  forcedsuffix = function_d1e3731d257b871d();

  if(isDefined(forcedsuffix)) {
    return forcedsuffix;
  }

  if(self.longdeathanims_shootenabled) {
    return "";
  }

  if(!isDefined(self.damageyaw)) {
    return "_back";
  }

  yawabs = abs(self.damageyaw);

  if(yawabs > 135) {
    return "_belly";
  } else if(yawabs < 45) {
    return "_back";
  } else if(self.damageyaw < 0) {
    return "_r";
  }

  return "_l";
}

function private notehandler_stim(note, statename) {
  self endon(#"death");
  self endon(statename + "_finished");
  scriptablepart = "revival_helper_stim";

  if(isstartstr(note, "stim_attach")) {
    if(isrighthand(note)) {
      self setscriptablepartstate(scriptablepart, "active_right");
    } else {
      self setscriptablepartstate(scriptablepart, "active_left");
    }

    return;
  }

  if(isstartstr(note, "stim_detach")) {
    self setscriptablepartstate(scriptablepart, "default");
  }
}

function private isrighthand(note) {
  res = 1;
  hand = getsubstr(note, 12);

  if(hand == "left") {
    res = 0;
  }

  return res;
}

function private function_b213471c2682646b() {
  id = self getinteractionid();

  if(isint(id)) {
    users = getbsequserswithtag(id, "reviving_guy");
    return users[0];
  }
}

function private getdyingguy() {
  id = self getinteractionid();

  if(isint(id)) {
    users = getbsequserswithtag(id, "dying_guy");
    return users[0];
  }
}

function private getangle(guy, otherguy) {
  if(isDefined(guy) && isDefined(otherguy)) {
    pos = guy.origin;
    otherpos = otherguy.origin;
    var_e96569cd1898b64a = vectortoyaw(otherpos - pos);
    return angleclamp180(var_e96569cd1898b64a - guy.angles[1]);
  }

  return 0;
}

function private function_d1e3731d257b871d() {
  if(!isDefined(self.forcelongdeath)) {
    return;
  }

  switch (self.forcelongdeath) {
    case 37:
    case 38:
    case 47:
    case 48:
      return "";
    case 39:
    case 40:
      return "_back";
    case 41:
    case 42:
      return "_belly";
    case 43:
    case 45:
      return "_l";
    case 44:
    case 46:
      return "_r";
  }
}