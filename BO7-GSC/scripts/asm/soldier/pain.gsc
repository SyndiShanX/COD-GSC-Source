/****************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\asm\soldier\pain.gsc
****************************************/

#using scripts\anim\battlechatter_events;
#using scripts\anim\face;
#using scripts\anim\shared;
#using scripts\anim\utility_common;
#using scripts\asm\asm;
#using scripts\asm\shared\utility;
#using scripts\asm\soldier\death;
#using scripts\asm\soldier\script_funcs;
#using scripts\common\utility;

#namespace pain;

function isdamagelocation_rarm(asmname, statename, tostatename, params) {
  if(!self.damageshield) {
    return utility::damagelocationisany("right_arm_upper", "right_arm_lower", "right_hand");
  }

  return 0;
}

function isdamagelocation_rleg(asmname, statename, tostatename, params) {
  if(!self.damageshield) {
    return utility::damagelocationisany("right_leg_upper", "right_foot", "right_leg_lower");
  }

  return 0;
}

function isdamagelocation_lleg(asmname, statename, tostatename, params) {
  if(!self.damageshield) {
    return utility::damagelocationisany("left_leg_upper", "left_foot", "left_leg_lower");
  }

  return 0;
}

function isdamagelocation_larm(asmname, statename, tostatename, params) {
  if(!self.damageshield) {
    return utility::damagelocationisany("left_arm_upper", "left_arm_lower", "left_hand");
  }

  return 0;
}

function isdamagelocation_torso(asmname, statename, tostatename, params) {
  if(!self.damageshield) {
    return utility::damagelocationisany("torso_upper", "torso_lower");
  }

  return 0;
}

function isdamagelocation_head(asmname, statename, tostatename, params) {
  if(!self.damageshield) {
    return utility::damagelocationisany("head", "neck", "helmet");
  }

  return 0;
}

function isdamagelocation_larmcrouch(asmname, statename, tostatename, params) {
  return utility::damagelocationisany("left_hand", "left_arm_upper", "left_arm_lower", "left_leg_upper", "left_leg_lower", "left_foot", "torso_lower");
}

function isdamagelocation_back(asmname, statename, tostatename, params) {
  if(!self.damageshield) {
    if(utility::gethumandamagedirstring() == 1 && !utility::damagelocationisany("left_leg_upper", "left_leg_lower", "left_foot", "right_leg_upper", "right_leg_lower", "right_foot")) {
      return true;
    }
  }

  return false;
}

function isdamagelocation_torsocovercrouch(asmname, statename, tostatename, params) {
  return utility::damagelocationisany("right_arm_upper", "right_arm_lower", "right_hand", "left_hand", "left_arm_upper", "left_arm_lower", "left_leg_upper", "left_leg_lower", "left_foot", "right_leg_upper", "right_leg_lower", "right_foot");
}

function choosepainanimshock(asmname, statename, params) {
  return asm::asm_lookupanimfromalias(statename, "shock_loop_" + self.currentpose);
}

function playsonicshockfx() {}

function playshockpainloop(asmname, statename, params) {
  self endon(#"death");
  self endon(statename + "_finished");
  painanim = asm::asm_getanim(asmname, statename);
  loop_time = self.empstuntime ?? 3.5;
  playsonicshockfx();
  self animmode("zonly_physics");
  wait randomfloat(0.3);

  if(self.asmname == "c6" || self.asmname == "c6_worker") {
    thread shockpainloop_internal(self.asmname, statename, 1, 0, 1);
    self playSound("generic_flashbang_c6_1");
  } else {
    thread shockpainloop_internal(self.asmname, statename, 1, 0);
  }

  wait loop_time;
  self notify(#"hash_fd41fd5c5db03181");
  asm::asm_fireevent(asmname, "stop_loop_pain");
  self.emplooptime = undefined;
  finishpain(asmname, statename, params);
}

function shockpainloop_c6_cleanup(asmname, statename, params) {
  self stopsounds();
}

function shockpainloop_internal(asmname, statename, playbackrate, ismovestate, allowrandom) {
  self endon(statename + "_finished");
  self endon(#"hash_fd41fd5c5db03181");

  if(ismovestate) {
    moveknob = asm::asm_lookupanimfromaliasifexists("knobs", "move");

    if(isDefined(moveknob)) {
      self setmoveanimknob(moveknob);
    }
  }

  prevanim = asm::asm_getbodyknob();
  curanim = asm::asm_getanim(asmname, statename);

  while(true) {
    if(isDefined(allowrandom)) {
      curanim = asm::asm_getanim(asmname, statename);
    }

    curxanim = asm::asm_getxanim(statename, curanim);
    self aisetanim(statename, curanim, playbackrate);
    asm::asm_playfacialanim(asmname, statename, curxanim);
    prevanim = curanim;
    asm::asm_donotetrackssingleloop(asmname, statename, curxanim, asm::asm_getnotehandler(asmname, statename));
  }
}

function chooseshockpainrecovery(asmname, statename, params) {
  return asm::asm_lookupanimfromalias(statename, "shock_finish_" + self.currentpose);
}

function playpainanim(asmname, statename, params) {
  playpainaniminternal(asmname, statename, params, 0);
}

function playpainanimwithadditives(asmname, statename, params) {
  playpainaniminternal(asmname, statename, params, 1);
}

function playpainanimlmg(asmname, statename, params) {
  self._blackboard.inlmgstate = 1;
  playpainaniminternal(asmname, statename, params, 0);
}

function pain_can_use_handler(note, params) {
  if(note == "pain_can_end") {
    return 1;
  }
}

function getpainweaponsize() {
  size = "_md";
  weaponsize = "rifle";
  objweapon = self.damageweapon;

  if(isDefined(objweapon) && objweapon.basename != "iw8_sn_mike14") {
    weaponsize = objweapon.classname;
  }

  if(weaponsize == "pistol" || weaponsize == "smg") {
    size = "_md";
  } else if(weaponsize == "spread") {
    size = "_md";

    if(isDefined(self.lastattacker) && distancesquared(self.lastattacker.origin, self.origin) <= 62500) {
      size = "_lg";
    }
  } else if(weaponsize == "sniper" || weaponsize == "mg") {
    size = "_lg";
  } else if(weaponsize == "grenade" && isDefined(self.damagemod) && self.damagemod == "MOD_IMPACT") {
    size = "_lg";
  }

  if(isDefined(level.fnasmsoldiergetpainweaponsize)) {
    size = self[[level.fnasmsoldiergetpainweaponsize]](size);
  }

  return size;
}

function getpaindirectiontoactor() {
  if(self.damageyaw >= -45 && self.damageyaw <= 45) {
    dir = "_b";
    return dir;
  }

  if(self.damageyaw < -45 && self.damageyaw > -135) {
    dir = "_l";
    return dir;
  }

  if(self.damageyaw > 45 && self.damageyaw < 135) {
    dir = "_r";
    return dir;
  }

  dir = "_f";
  return dir;
}

function choosedirectionalpainanim_transition(asmname, statename, params) {
  if(isDefined(self.var_a82df882e2a61d97)) {
    var_f0bc2e0ac08694f3 = self.var_a82df882e2a61d97;
    return asm::asm_lookupanimfromalias(statename, var_f0bc2e0ac08694f3);
  }

  return asm::asm_getrandomanim(asmname, statename);
}

function playpainaniminternal(asmname, statename, params, shouldplayadditives, var_ccc36424805a94f2, statenameoverride, dontsetorientmode, var_9460a944b35e984) {
  self endon(statename + "_finished");
  self.var_3b3c56eeb617f219 = 1;

  if(isDefined(self.a.paintime)) {
    self.a.lastpaintime = self.a.paintime;
  } else {
    self.a.lastpaintime = 0;
  }

  self.a.paintime = gettime();

  if(self.stairsstate != "none") {
    self.a.painonstairs = 1;
  } else {
    self.a.painonstairs = undefined;
  }

  self.a.painplaying = 1;

  if(isDefined(self.painfunction)) {
    shouldcontinue = [[self.painfunction]]();

    if(!shouldcontinue) {
      self.a.painplaying = undefined;
      return;
    }
  }

  self animmode("gravity");

  if(!dontsetorientmode) {
    self orientmode("face angle", self.angles[1]);
  }

  if(!isDefined(self.no_pain_sound)) {
    face::saygenericdialogue("pain");
  }

  if(death::shouldhelmetpoponpain(utility::wasdamagedbyexplosive())) {
    death::helmetpop();
  }

  animstatename = statename;

  if(isDefined(statenameoverride)) {
    animstatename = statenameoverride;
  }

  painanim = asm::asm_getanim(asmname, statename, params);
  assert(isDefined(painanim));
  self aisetanim(animstatename, painanim);
  painxanim = asm::asm_getxanim(animstatename, painanim);
  asm::asm_playfacialanim(asmname, statename, painxanim);

  if(isDefined(var_9460a944b35e984)) {
    self thread[[var_9460a944b35e984]](asmname, statename, painanim, painxanim);
  }

  self.requestdifferentcover = 1;

  if(animhasnotetrack(painxanim, "code_move")) {
    asm::asm_donotetracks(asmname, statename, undefined, undefined, animstatename);
  }

  asm::asm_donotetracks(asmname, statename, asm::asm_getnotehandler(asmname, statename), undefined, animstatename);

  if(var_ccc36424805a94f2) {
    finishpain(asmname, statename, params);
    return;
  }

  finishpain(asmname, statename);
}

function paincanend(statename, notename) {
  switch (notename) {
    case #"hash_b28f889d3f68dd76":
      return 1;
  }
}

function coverexppainselectreturna(asmname, statename, params) {
  if(self._blackboard.coverexposetype == "A") {
    return 1;
  }

  return 0;
}

function finishpain(asmname, statename, params) {
  self.a.painplaying = undefined;
  self notify(#"killanimscript");
  returnstate = undefined;

  if(isDefined(params)) {
    if(isarray(params)) {
      returnstate = params[0];
    } else {
      returnstate = params;
    }
  }

  if(!isDefined(returnstate)) {
    return;
  }

  thread asm::asm_setstate(returnstate, undefined);
}

function playcoverpainanimwithadditives(asmname, statename, params) {
  self.keepclaimednodeifvalid = 1;
  playpainaniminternal(asmname, statename, params, 1);
}

function playcoverpainanim(asmname, statename, params) {
  self.keepclaimednodeifvalid = 1;
  playpainanim(asmname, statename, params);
}

function choosepainanim_standtorsotoexposed(asmname, statename, params) {
  assert(isDefined(self.lasttorsoanim));

  if(self.lasttorsoanim == "torso_upper") {
    transitionanim = asm::asm_lookupanimfromalias(statename, "torso_upper");
  } else if(self.lasttorsoanim == "torso_lower") {
    transitionanim = asm::asm_lookupanimfromalias(statename, "torso_lower");
  } else {
    transitionanim = asm::asm_lookupanimfromalias(statename, "default");
  }

  self.lasttorsoanim = undefined;
  return transitionanim;
}

function choosepainanim_standtorso(asmname, statename, params) {
  if(utility::damagelocationisany("torso_upper")) {
    self.lasttorsoanim = "torso_upper";
    return asm::asm_lookupanimfromalias(statename, "torso_upper");
  }

  if(utility::damagelocationisany("torso_lower")) {
    self.lasttorsoanim = "torso_lower";
    return asm::asm_lookupanimfromalias(statename, "torso_lower");
  }

  self.lasttorsoanim = "default";
  return asm::asm_lookupanimfromalias(statename, "default");
}

function choosepainanim_stand(asmname, statename, params) {
  if(utility_common::isusingsidearm()) {
    return choosepainanim_pistol(asmname, statename, params);
  }

  painarray = [];

  if(utility::damagelocationisany("torso_upper")) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "torso_upper");
  } else if(utility::damagelocationisany("torso_lower")) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "torso_lower");
  } else if(utility::damagelocationisany("head", "helmet", "neck")) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "head");
  } else if(utility::damagelocationisany("right_arm_upper", "right_arm_lower")) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "right_arm");
  } else if(utility::damagelocationisany("left_arm_upper", "left_arm_lower")) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "left_arm");
  } else if(utility::damagelocationisany("left_leg_upper", "left_leg_lower", "left_foot")) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "left_leg");
  } else if(utility::damagelocationisany("right_leg_upper", "right_leg_lower", "right_foot")) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "right_leg");
  }

  if(painarray.size < 2) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "default");
  }

  assert(painarray.size > 0, painarray.size);
  return painarray[randomint(painarray.size)];
}

function choosepainanim_damageshield(asmname, statename, params) {
  painarray = [];

  if(painarray.size < 2) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "default");
  }

  assert(painarray.size > 0, painarray.size);
  return painarray[randomint(painarray.size)];
}

function choosedynamicpainanim_expcrouchlegs(asmname, statename, params) {
  painarray = [];
  painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "default");
  assert(painarray.size > 0, painarray.size);
  return painarray[randomint(painarray.size)];
}

function choosepainanim_crouch(asmname, statename, params) {
  painarray = [];
  painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "default");

  if(utility::damagelocationisany("left_hand", "left_arm_lower", "left_arm_upper")) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "left_arm");
  }

  if(utility::damagelocationisany("right_hand", "right_arm_lower", "right_arm_upper")) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "right_arm");
  }

  assert(painarray.size > 0, painarray.size);
  return painarray[randomint(painarray.size)];
}

function choosepainanim_pistol(asmname, statename, params) {
  painarray = [];

  if(utility::damagelocationisany("torso_upper")) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "pistol_torso_upper");
  } else if(utility::damagelocationisany("torso_lower")) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "pistol_torso_lower");
  } else if(utility::damagelocationisany("neck")) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "pistol_neck");
  } else if(utility::damagelocationisany("head")) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "pistol_head");
  } else if(utility::damagelocationisany("left_leg_upper", "right_leg_upper")) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "pistol_leg");
  } else if(utility::damagelocationisany("left_arm_upper")) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "pistol_left_arm_upper");
  } else if(utility::damagelocationisany("left_arm_lower")) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "pistol_left_arm_lower");
  } else if(utility::damagelocationisany("right_arm_upper")) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "pistol_right_arm_upper");
  } else if(utility::damagelocationisany("right_arm_lower")) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "pistol_right_arm_lower");
  }

  if(painarray.size < 2) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "pistol_default");
  }

  assert(painarray.size > 0, painarray.size);
  return painarray[randomint(painarray.size)];
}

function choosepainanim_covercorner_helper(asmname, statename, params, angles) {
  if(isDefined(params[1])) {
    return asm::asm_lookupanimfromalias(statename, params[1]);
  }

  if(self.currentpose == "crouch") {
    return asm::asm_lookupanimfromalias(statename, "crouch");
  }

  return asm::asm_lookupanimfromalias(statename, "stand");
}

function choosepainanim_covercorner(asmname, statename, params) {
  return choosepainanim_covercorner_helper(asmname, statename, params, undefined);
}

function choosedynamicpainanim_back(asmname, statename, params) {
  alias = "back";
  return asm::asm_lookupanimfromalias(statename, alias);
}

function choosedynamicpainanim_covercrouch(asmname, statename, params) {
  painarray = [];

  if(utility::damagelocationisany("torso_upper", "torso_lower")) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "torso");
  } else if(utility::damagelocationisany("head", "helmet", "neck")) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "head");
  }

  if(painarray.size < 2) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "default");
  }

  assert(painarray.size > 0, painarray.size);
  return painarray[randomint(painarray.size)];
}

function choosedynamicpainanim_coverstand(asmname, statename, params) {
  painarray = [];

  if(utility::damagelocationisany("torso_upper")) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "torso_upper");
  } else if(utility::damagelocationisany("torso_lower")) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "torso_lower");
  } else if(utility::damagelocationisany("head", "helmet", "neck")) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "head");
  } else if(utility::damagelocationisany("right_arm_upper", "right_arm_lower")) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "right_arm");
  } else if(utility::damagelocationisany("left_arm_upper", "left_arm_lower")) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "left_arm");
  } else if(utility::damagelocationisany("left_leg_upper", "left_leg_lower", "left_foot")) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "left_leg");
  } else if(utility::damagelocationisany("right_leg_upper", "right_leg_lower", "right_foot")) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "right_leg");
  }

  if(painarray.size < 2) {
    painarray[painarray.size] = asm::asm_lookupanimfromalias(statename, "default");
  }

  assert(painarray.size > 0, painarray.size);
  return painarray[randomint(painarray.size)];
}

function function_b7ef46b50fa40f6a(asmname, statename, params) {
  self aisettargetspeed(length(self.velocity));
  cleanuppainanim(asmname, statename, params);
}

function cleanuppainanim(asmname, statename, params) {
  if(self.script == "pain") {
    self notify(#"killanimscript");
  }

  self.a.painplaying = undefined;

  if(isDefined(self.damageshieldpain)) {
    self.damageshieldcounter = undefined;
    self.damageshieldpain = undefined;
    self.allowpain = 1;

    if(!isDefined(self.predamageshieldignoreme)) {
      self.ignoreme = 0;
    }

    self.predamageshieldignoreme = undefined;
  }

  if(isDefined(self.blockingpain)) {
    self.blockingpain = undefined;
    self.allowpain = 1;
  }

  self._blackboard.var_49f45af6d499f832 = 0;
  self.var_3b3c56eeb617f219 = 0;
  self.shouldstumble = 0;
  self.var_67421246a59a131b = 0;
  clearpainturnrate(asmname, statename, params);

  if(self.leavecasualkiller) {
    namespace_fcb50a41dde46fde::terminate_casualkiller(asmname, statename, params);
  }

  if(!self.ignoreall) {
    if(isDefined(self.enemy) && isDefined(self.weapon) && lengthsquared(self.velocity) < 1 && !self.enemy.ignoreme && self cansee(self.enemy)) {
      self.remainexposedendtime = gettime() + 2000;
    }
  }
}

function transition_flashfinished(asmname, fromstate, tostate, params) {
  if(!utility::isflashed()) {
    return true;
  }

  if(gettime() > self.flashendtime) {
    return true;
  }

  return asm::asm_eventfired(asmname, "end") || asm::asm_eventfired(asmname, "finish");
}

function playanim_stunned(asmname, statename, params) {
  if(isDefined(self.stunnedcallback)) {
    self[[self.stunnedcallback]]();
  }

  self.var_3b3c56eeb617f219 = 1;
  stunnedanim = asm::asm_getanim(asmname, statename, params);
  self aisetanim(statename, stunnedanim);
  asm::asm_donotetracks(asmname, statename);
}

function function_4cfa0ccbbc7c12cf(asmname, statename, params) {
  stunnedanim = asm::asm_getanim(asmname, statename, params);
  self aisetanim(statename, stunnedanim);
  asm::asm_donotetracks(asmname, statename);
}

function function_43beedc91c08023f(asmname, statename, params) {
  if(utility::isstunned()) {
    return false;
  }

  cleanuppainanim(asmname, statename, params);
  return true;
}

function playanim_flashed(asmname, statename, params) {
  self endon(statename + "_finished");
  playanim_flashed_internal(asmname, statename);
  thread playanim_monitorflashrestart(asmname, statename);
  asm::asm_donotetracks(asmname, statename);
}

function playanim_flashed_internal(asmname, statename) {
  flashanim = asm::asm_getanim(asmname, statename);
  self.var_3b3c56eeb617f219 = 1;

  if(self.covernode) {
    self.keepclaimednodeifvalid = 1;
  }

  rate = 1;

  if(isDefined(self.flashendtime)) {
    flashlength = self.flashendtime - gettime();
    xanim = asm::asm_getxanim(statename, flashanim);
    animlength = getanimlength(xanim) * 1000;

    if(flashlength > 0) {
      rate = animlength / flashlength;
    }

    rate += randomfloatrange(-0.1, 0.05);
    rate = clamp(rate, 0.65, 1.2);
    self.flashendtime = gettime() + int(animlength / rate);
  }

  self aisetanim(statename, flashanim, rate);
}

function playanim_monitorflashrestart(asmname, statename) {
  self endon(statename + "_finished");
  prevflashendtime = self.flashendtime;

  while(isDefined(self.flashendtime)) {
    if(prevflashendtime != self.flashendtime) {
      playanim_flashed_internal(asmname, statename);
      prevflashendtime = self.flashendtime;
    }

    waitframe();
  }
}

function cleanupflashanim(asmname, statename, params) {
  if(self.covernode) {
    self.keepclaimednodeifvalid = 0;
  }

  cleanuppainanim(asmname, statename, params);
  utility::flashbangstop();
}

function playanim_burning(asmname, statename, params) {
  self endon(statename + "_finished");

  if(isDefined(level.battlechatter)) {
    bcs_subcategory = battlechatter_events::function_e08b029c30762ab3(self.damageweapon);

    if(isDefined(bcs_subcategory)) {
      addbattlechatternotify(self, undefined, "burn", bcs_subcategory);
    }
  }

  self.var_3b3c56eeb617f219 = 1;
  burninganim = asm::asm_getanim(asmname, statename, params);
  playrate = randomfloatrange(0.8, 1.2);
  self orientmode("face angle", self.angles[1]);
  self aisetanim(statename, burninganim, playrate);
  asm::asm_donotetracks(asmname, statename, &burn_notetrack_handler);
}

function burn_notetrack_handler(note) {
  if(isDefined(self.semtexstuckto)) {
    return;
  }

  switch (note) {
    case #"hash_b3c1b4729e0c6d1a":
      if(level.g_effect["vfx_burn_sml_head_low"]) {
        playFXOnTag(level.g_effect["vfx_burn_sml_head_low"], self, "j_helmet");
      }

      break;
    case #"hash_91b66b1e7d9268f1":
      if(level.g_effect["vfx_burn_sml_low"]) {
        playFXOnTag(level.g_effect["vfx_burn_sml_low"], self, "j_elbow_le");
      }

      break;
    case #"hash_91b6751e7d9278af":
      if(level.g_effect["vfx_burn_sml_low"]) {
        playFXOnTag(level.g_effect["vfx_burn_sml_low"], self, "j_shoulder_ri");
      }

      break;
    case #"hash_72c435d66be93437":
      if(level.g_effect["vfx_burn_med_low"]) {
        playFXOnTag(level.g_effect["vfx_burn_med_low"], self, "j_knee_le");
      }

      break;
    case #"hash_72c43bd66be93da9":
      if(level.g_effect["vfx_burn_med_low"]) {
        playFXOnTag(level.g_effect["vfx_burn_med_low"], self, "j_knee_ri");
      }

      break;
  }
}

function painanimfaceenemy(asmname, statename, animid, xanim) {
  self endon(statename + "_finished");
  enemy = self.enemy;
  animlength = getanimlength(xanim);
  endtime = animlength * 0.8;
  var_cc7dfd8c89067cad = getnotetracktimes(xanim, "face_enemy")[0];

  if(isDefined(var_cc7dfd8c89067cad)) {
    endtime = var_cc7dfd8c89067cad * animlength;
  } else {
    if(asm::asm_currentstatehasflag(asmname, "notetrackAim")) {
      startaimfrac = getnotetracktimes(xanim, "start_aim")[0];

      if(isDefined(startaimfrac)) {
        endtime = min(endtime, max(0, startaimfrac - 0.3) * animlength);
        startaimtime = startaimfrac * animlength;
      }
    }

    endtime = min(endtime, max(0, animlength - 0.5));
  }

  wait endtime;

  if(isalive(enemy)) {
    var_c788c77640e2f802 = getnotetracktimes(xanim, "face_enemy_end")[0];
    var_7e04c317a0347e0f = 1;

    if(isDefined(var_c788c77640e2f802)) {
      var_7e04c317a0347e0f = var_c788c77640e2f802;
    }

    turnduration = getanimlength(xanim) * var_7e04c317a0347e0f - endtime;
    var_447f8a149a80442a = gettime() + turnduration * 1000;

    while(gettime() < var_447f8a149a80442a && isalive(enemy)) {
      metoenemy = enemy.origin - self.origin;
      angletoenemy = vectortoyaw(metoenemy);
      anglediff = angleclamp180(angletoenemy - self.angles[1]);
      curt = self getanimtime(xanim);
      remainingrot = getangledelta(xanim, curt, var_7e04c317a0347e0f);
      delta = anglediff - remainingrot;
      self orientmode("face angle", self.angles[1] + delta);
      waitframe();
    }
  }
}

function playpainanim_faceplayer(asmname, statename, params) {
  self endon(statename + "_finished");
  fnthread = undefined;

  if(isalive(self.enemy) && isDefined(self.lastattacker) && self.enemy == self.lastattacker) {
    fnthread = &painanimfaceenemy;
  }

  playpainaniminternal(asmname, statename, params, 0, 1, undefined, 1, fnthread);
}

function playpainanim_exposedstand(asmname, statename, params) {
  self endon(statename + "_finished");
  fnthread = undefined;

  if(isalive(self.enemy) && isDefined(self.lastattacker) && self.enemy == self.lastattacker) {
    fnthread = &painanimfaceenemy;
  }

  playpainaniminternal(asmname, statename, params, 0, 1, undefined, 0, fnthread);
}

function playpainanim_exposedcrouch(asmname, statename, params) {
  self endon(statename + "_finished");
  self.painattacker = self.lastattacker;
  playpainaniminternal(asmname, statename, params, 0, 1);
}

function playpainanim_exposedcrouchtransition(asmname, statename, params) {
  self endon(statename + "_finished");
  animid = asm::asm_getanim(asmname, statename);
  self aisetanim(statename, animid);
  asm::asm_playfacialanim(asmname, statename, asm::asm_getxanim(statename, animid));

  if(isalive(self.enemy) && isDefined(self.painattacker) && self.enemy == self.painattacker) {
    thread painanimfaceenemy(asmname, statename, animid, asm::asm_getxanim(statename, animid));
  }

  self.painattacker = undefined;
  asm::asm_donotetracks(asmname, statename, asm::asm_getnotehandler(asmname, statename));
}

function clearpainturnrate(asmname, statename, params) {
  if(isDefined(self.painoldturnrate)) {
    self.turnrate = self.painoldturnrate;
    self.painoldturnrate = undefined;
  }
}

function function_32a18757e1b21733(asmname, statename, params) {
  animaliasparam = undefined;

  if(isstring(params)) {
    animaliasparam = params;
  }

  self endon(statename + "_finished");
  self orientmode("face current");
  self animmode("live_ragdoll");

  if(isDefined(animaliasparam)) {
    animid = asm::asm_getanim(asmname, statename, animaliasparam);
  } else {
    animid = asm::asm_getanim(asmname, statename);
  }

  thread function_5a48c34424f696eb();
  self aisetanim(statename, animid);
  endnote = asm::asm_donotetracks(asmname, statename, asm::asm_getnotehandler(asmname, statename));

  if(endnote == "code_move") {
    endnote = asm::asm_donotetracks(asmname, statename, asm::asm_getnotehandler(asmname, statename));
  }
}

function function_3c18ca2cedef736c(asmname, statename, blendtime, params) {
  self endon(statename + "_finished");
  animid = asm::asm_getanim(asmname, statename);
  animname = asm::asm_getxanim(statename, animid);
  thread function_9dfbfeb50836baa4();
  self aisetanim(statename, animid);
  asm::asm_playfacialanim(asmname, statename, animname);
  self setliveragdollrecoveryanim(animname);
  endnote = asm::asm_donotetracks(asmname, statename, asm::asm_getnotehandler(asmname, statename));

  if(endnote == "code_move") {
    endnote = asm::asm_donotetracks(asmname, statename, asm::asm_getnotehandler(asmname, statename));
  }
}

function function_5a48c34424f696eb() {
  if(!isDefined(self.weapon)) {
    return;
  }

  self endon(#"death");
  self waittillmatch(#"live_ragdoll_test", #"ragdoll_gun_stow");
  shared::placeweaponon(self.weapon, "chest");
}

function function_9dfbfeb50836baa4() {
  if(!isDefined(self.weapon)) {
    return;
  }

  self endon(#"death");
  self waittillmatch(#"live_ragdoll_recover", #"ragdoll_gun_unstow");
  shared::placeweaponon(self.weapon, "right");
}

function disablerunpain(asmname, statename, tostatename, params) {
  return istrue(self.disablerunpain);
}

function function_e582aef87a1c9df2(asmname, statename, params) {
  painalias = "pain_popup" + getpaindirectiontoactor();
  painanim = asm::asm_lookupanimfromalias(statename, painalias);
  return painanim;
}

function function_aa3735e4c6bbbca4(asmname, statename, params) {
  painalias = "pain_popup_recover" + getpaindirectiontoactor();
  painanim = asm::asm_lookupanimfromalias(statename, painalias);
  return painanim;
}