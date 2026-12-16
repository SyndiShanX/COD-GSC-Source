/******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\asm\soldier\patrol.gsc
******************************************/

#using scripts\asm\asm;

#namespace patrol;

function function_dc67338f3644087e() {
  self.var_dbed7de5e9371f9e = &attachflashlight;
  self.fnstealthflashlightdetach = &detachflashlight;
}

function playanim_patrolreact_internal(asmname, statename, arcstatename) {
  assert(isDefined(self.stealth));
  self.var_8bb2da6a6aef303 = self.var_6002aa8166897fd7;

  if(shouldpatrolreactaim()) {
    if(isDefined(self.var_dd6868ae78a8de98) && distance2dsquared(self.origin, self.var_dd6868ae78a8de98) > 1024) {
      self setlookat(self.var_dd6868ae78a8de98);
    }
  }

  reactanim = self asmgetanim(asmname, statename);
  assert(isDefined(reactanim));
  reactxanim = asm::asm_getxanim(arcstatename, reactanim);
  animrate = 1;

  if(isDefined(self.stealthreactendtime)) {
    endtime = 1;
    codemovetimes = getnotetracktimes(reactxanim, "code_move");

    if(codemovetimes.size > 0) {
      endtime = codemovetimes[0];
    }

    animlength = getanimlength(reactxanim) * endtime;
    desiredlength = 0.05 + (self.stealthreactendtime - gettime()) / 1000;

    if(desiredlength < 0.2) {
      desiredlength = 0.2;
    }

    animrate = clamp(animlength / desiredlength, 0.8, 1.3);
    self.stealthreactendtime = undefined;
  }

  self aisetanim(arcstatename, reactanim, animrate);
  self function_a03c28c47bbe8db6(reactanim, arcstatename);
  asm::asm_donotetrackswithinterceptor(asmname, statename, &flashlightreactionnotehandler, undefined, arcstatename);
}

function shouldpatrolreactaim(asmname, statename, tostatename, params) {
  assert(isDefined(self.var_6002aa8166897fd7));
  return self.var_6002aa8166897fd7 == "med";
}

function chooseanim_patrolreactlookaround(asmname, statename, params) {
  alias = "curious";

  if(self function_53599e4efc90b08b("med") || self[[self.fnisinstealthcombat]]()) {
    alias = "threat";
  }

  return asm::asm_lookupanimfromalias(statename, string(alias));
}

function chooseanim_patrolreactlookaround_checkflashlight(asmname, statename, params) {
  alias = string(getpatrolreactdirindex());

  if(self function_53599e4efc90b08b("med") || self[[self.fnisinstealthcombat]]()) {
    alias = "threat_" + alias;
  }

  return chooseanim_patrol_checkflashlight(asmname, statename, alias);
}

function getpatrolreactdirindex() {
  reactyaw = 0;

  if(isDefined(self.var_dd6868ae78a8de98)) {
    delta = self.var_dd6868ae78a8de98 - self.origin;

    if(length2dsquared(delta) < 36) {
      reactyaw = 0;
    } else {
      deltayaw = vectortoyaw(delta);
      reactyaw = self.angles[1] - deltayaw;
    }
  }

  return getreactangleindex(reactyaw);
}

function function_9c7d080daecb05ab() {
  reactyaw = 0;

  if(isDefined(self.var_dd6868ae78a8de98)) {
    delta = self.var_dd6868ae78a8de98 - self.origin;
    deltayaw = vectortoyaw(delta);
    reactyaw = self.angles[1] - deltayaw;
  }

  reactyaw = angleclamp180(reactyaw);
  directionindex = function_71a9f15871d4c043(reactyaw);
  suffix = string(directionindex);

  if(reactyaw < -120 && reactyaw >= -180) {
    suffix += "l";
  } else if(reactyaw > 120 && reactyaw <= 180) {
    suffix += "r";
  }

  return suffix;
}

function getpatrolreactalias() {
  assert(isDefined(self.var_6002aa8166897fd7));
  suffix = function_9c7d080daecb05ab();

  if(self.var_807317a89e75207b) {
    alias = self.var_6002aa8166897fd7 + "_close_" + suffix;
  } else {
    alias = self.var_6002aa8166897fd7 + "_" + suffix;
  }

  return alias;
}

function chooseanim_patrolreact(asmname, statename, params) {
  alias = getpatrolreactalias();
  animindex = asm::asm_lookupanimfromalias(statename, alias);

  if(!isDefined(animindex)) {
    if(asm::asm_hasalias(statename, "med_8")) {
      return asm::asm_lookupanimfromalias(statename, "med_8");
    } else {
      return asm::asm_lookupanimfromalias(statename, "small_8");
    }
  }

  return animindex;
}

function chooseanim_patrolreact_checkflashlight(asmname, statename, params) {
  alias = getpatrolreactalias();
  return chooseanim_patrol_checkflashlight(asmname, statename, alias);
}

function getreactangleindex(angle) {
  angle = angleclamp180(angle);

  if(angle > 135 || angle < -135) {
    index = 2;
  } else if(angle < -45) {
    index = 4;
  } else if(angle > 45) {
    index = 6;
  } else {
    index = 8;
  }

  return index;
}

function function_71a9f15871d4c043(angle) {
  angle = angleclamp180(angle);

  if(angle > 120 || angle < -120) {
    index = 2;
  } else if(angle < -30) {
    index = 4;
  } else if(angle > 30) {
    index = 6;
  } else {
    index = 8;
  }

  return index;
}

function function_b44dc7a862e03d53(turnanim, desiredyaw, beyondyaw, endtime) {
  currentanimtime = self aigetanimtime(turnanim);
  assert(currentanimtime < endtime);
  animyaw = getangledelta(turnanim, currentanimtime, endtime) + beyondyaw;
  totalyaw = self.angles[1] + animyaw;
  turnyaw = angleclamp180(desiredyaw - angleclamp(totalyaw));
  return turnyaw;
}

function handlefacegoalnotetrack(statename, note, params) {
  if(note == "face_goal" && isDefined(self.var_dd6868ae78a8de98)) {
    xanim = asm::asm_getxanim(self.var_9e39c400b0bfce6a, self.var_d67b0766153c9f9c);

    if(!isDefined(xanim)) {
      return false;
    }

    finishtime = getnotetracktimes(xanim, "finish");

    if(finishtime.size == 0) {
      finishtime[0] = 1;
    }

    var_858cc73104b46ce2 = getnotetracktimes(xanim, "combat_early_out");
    var_51be04f31218d7fe = 1;

    if(var_858cc73104b46ce2.size == 0 || !self[[self.fnisinstealthcombat]]()) {
      var_51be04f31218d7fe = 0;
      var_858cc73104b46ce2[0] = 1;
    }

    endtime = getnotetracktimes(xanim, "face_goal_end");

    if(endtime.size == 0) {
      endtime[0] = finishtime[0];
    }

    if(var_858cc73104b46ce2[0] < endtime[0]) {
      endtime[0] = var_858cc73104b46ce2[0];
    }

    [animtime] = getnotetracktimes(xanim, "face_goal");
    animrate = self getanimrate(xanim);
    assert(animrate != 0);

    if(animrate == 0) {
      animrate = 1;
    }

    anim_length = getanimlength(xanim) / animrate;
    turntime = endtime[0] - animtime;
    turntime *= anim_length;
    beyondyaw = 0;

    if(!var_51be04f31218d7fe && endtime[0] < finishtime[0]) {
      beyondyaw = getangledelta(xanim, endtime[0], finishtime[0]);
    }

    metopos = self.var_dd6868ae78a8de98 - self.origin;
    reactworldyaw = vectortoyaw(metopos);
    turnyaw = function_b44dc7a862e03d53(xanim, reactworldyaw, beyondyaw, endtime[0]);
    thread facegoalthread(statename, turnyaw, beyondyaw, self.var_dd6868ae78a8de98, reactworldyaw, turntime, xanim, endtime[0]);
    return true;
  }

  return false;
}

function facegoalthread(statename, turnyaw, beyondyaw, reactpos, reactworldyaw, turntime, turnanim, endtime) {
  self notify(#"facegoalthread");
  self endon(#"facegoalthread");
  self endon(#"death");
  self endon(statename + "_finished");
  frames = ceil(turntime * 1000 / level.frameduration);
  var_330512304e2a26a9 = turnyaw / frames;

  while(frames > 0) {
    overrideent = self.enemy;

    if(!isDefined(overrideent)) {
      if(isPlayer(self.stealth_investigate_entity)) {
        overrideent = self.stealth_investigate_entity;
      }
    }

    bcansee = 0;

    if(issentient(overrideent)) {
      lkp = self lastknownpos(overrideent);
      lktime = self lastknowntime(overrideent);

      if(!bcansee) {
        bcansee = self cansee(overrideent);
      }

      var_f1b07fc0947fb3f4 = 0;

      if(bcansee) {
        if(distancesquared(self.var_dd6868ae78a8de98, overrideent.origin) >= 225) {
          self.var_dd6868ae78a8de98 = overrideent.origin;
          var_f1b07fc0947fb3f4 = 1;
        }
      } else if(!bcansee) {
        if(isDefined(lkp) && lktime > 0) {
          self.var_dd6868ae78a8de98 = lkp;
          var_f1b07fc0947fb3f4 = 1;
        }
      }

      if(var_f1b07fc0947fb3f4) {
        metopos = self.var_dd6868ae78a8de98 - self.origin;
        newreactworldyaw = vectortoyaw(metopos);
        turnyaw = angleclamp180(newreactworldyaw - reactworldyaw - beyondyaw);
        reactworldyaw = newreactworldyaw;
        var_330512304e2a26a9 += turnyaw / frames;
      }
    }

    self orientmode("face angle", angleclamp(self.angles[1] + var_330512304e2a26a9));
    frames -= 1;

    if(frames < 1) {
      if(isDefined(overrideent)) {
        if(absangleclamp180(self.angles[1] - reactworldyaw) <= 10) {
          if(!self[[self.fnisinstealthcombat]]() && isPlayer(overrideent) && bcansee) {
            self aieventlistenerevent("sight", overrideent, overrideent.origin);
          }
        } else {
          self glanceatpos(self.var_dd6868ae78a8de98);
        }
      }
    }

    waitframe();
  }
}

function patrol_playanim_idlecurious(asmname, statename, params) {
  thread patrol_playanim_idlecurious_facelastknownhelper(statename, self.stealthidlecurioustarget);

  if(isDefined(level.battlechatter)) {
    addbattlechatternotify(self, self.var_41029b06299a2523, "curious");
  }

  asm::asm_playanimstate(asmname, statename);
}

function patrol_playanim_idlecurious_facelastknownhelper(statename, target) {
  self endon(statename + "_finished");
  self endon(#"death");

  while(isalive(target)) {
    lastknown = self lastknownpos(target);
    var_9e997b10adafbbac = lastknown - self.origin;
    self orientmode("face angle", vectortoyaw(var_9e997b10adafbbac));
    waitframe();
  }
}

function patrol_magicflashlightdetach(asmname, statename, params) {
  if(self.asmflashlight) {
    detachflashlight();
  }

  if(self._blackboard.bflashlight && !self.asmflashlight) {
    self[[self.fnstealthflashlighton]]();
  }
}

function patrol_magicflashlighton(asmname, statename, params) {
  if(self._blackboard.bflashlight) {
    self[[self.fnstealthflashlighton]]();
  }
}

function chooseanim_patrol_checkflashlight(asmname, statename, params) {
  assert(isDefined(params));
  alias = params;

  if(self.asmflashlight) {
    alias = "fl_" + alias;
  }

  return asm::asm_lookupanimfromalias(statename, alias);
}

function flashlightnotehandler(note) {
  if(note == "attach") {
    var_4a8f7480e817020c = self function_9179da2a3a57fec0();
    attachflashlight(var_4a8f7480e817020c);
    return;
  }

  if(note == "detach") {
    assert(isDefined(self.fnstealthflashlighton));
    detachflashlight();

    if(asm::asm_getdemeanor() != "patrol" && isDefined(self._blackboard.bflashlight) && self._blackboard.bflashlight) {
      self[[self.fnstealthflashlighton]]();
    }

    return;
  }

  if(note == "flashlight_on") {
    self[[self.fnstealthflashlighton]]();
    return;
  }

  if(note == "flashlight_off") {
    self[[self.fnstealthflashlightoff]](0);
  }
}

function setflashlightmodel(flashlightmodel) {
  if(isai(self)) {
    detachflashlight();
  }

  self.flashlightmodeloverride = flashlightmodel;

  if(isai(self) && self.asmflashlight) {
    attachflashlight(1);
  }
}

function getflashlightmodel() {
  modelname = "attachment_wm_tac_light_held";

  if(isDefined(self.flashlightmodeloverride)) {
    modelname = self.flashlightmodeloverride;
  } else if(isDefined(level.flashlightmodeloverride)) {
    modelname = level.flashlightmodeloverride;
  }

  return modelname;
}

function attachflashlight(var_840e027f457208a6) {
  assert(isDefined(self.fnstealthflashlightoff) && isDefined(self.fnstealthflashlighton));
  assert(!isDefined(self.asmflashlight) || self.asmflashlight == 0);
  self[[self.fnstealthflashlightoff]](0);
  modelname = getflashlightmodel();
  self attach(modelname, "tag_accessory_left", 1);
  self.flashlightmodel = modelname;
  self.asmflashlight = 1;
  self.flashlightfxoverridetag = "tag_light";

  if(var_840e027f457208a6) {
    self[[self.fnstealthflashlighton]]();
  }
}

function detachflashlight() {
  assert(isDefined(self.fnstealthflashlightoff));

  if(!self.asmflashlight) {
    return;
  }

  self[[self.fnstealthflashlightoff]](0);

  if(isDefined(self.flashlightmodel)) {
    self detach(self.flashlightmodel, "tag_accessory_left");
    self.flashlightmodel = undefined;
  }

  self.asmflashlight = 0;
  self.flashlightfxoverridetag = undefined;
}

function flashlightreactionnotehandler(statename, note, params) {
  flashlightnotehandler(note);
  return handlefacegoalnotetrack(statename, note, params);
}

function function_551bb83c03b259ba(asmname, statename, params) {
  return istrue(level.var_73c30592aeb74b6f);
}

function function_cfe81b209e59889e(asmname, statename, params) {
  alias = "curious";

  if(self function_53599e4efc90b08b("med") || self[[self.fnisinstealthcombat]]()) {
    alias = "threat";
  }

  return asm::asm_lookupanimfromalias(statename, string(alias));
}

function bc_notehandler(note, params) {
  if(isDefined(level.battlechatter) && isstartstr(note, "bc_")) {
    event = getsubstr(note, 3);

    addbattlechatternotify(self, undefined, event);
  }
}