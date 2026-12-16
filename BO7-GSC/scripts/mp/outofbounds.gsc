/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\outofbounds.gsc
**************************************/

#using script_30a611dc97bb45c;
#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_596b87215f1ff115;
#using script_5ad24b30e5045cbe;
#using script_629fd7d4479d556d;
#using script_734dce84c468439b;
#using script_7ca947eb17954434;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\flags;
#using scripts\mp\hostmigration;

#namespace outofbounds;

function registerentforoob(ent, ref) {
  ent.oobref = ref;

  ignoreoob = getdvarint(@ "hash_d197b236ea8564e", 0);

  if(ignoreoob) {
    enableoobimmunity(ent);
  }
}

function function_676cf3ab5a90bec2() {
  assert(self != level);
  self.var_99191a90df859498 = "VTOL_OutOfBounds";
}

function function_4cb3ccaabd7eedf9() {
  assert(self != level);
  self.var_99191a90df859498 = "Drone_OutOfBounds";
}

function deregisterentforoob(ent) {
  ent.oobref = undefined;
}

function registeroobentercallback(ref, callback) {
  struct = getoobdata();
  struct.entercallbacks[ref] = callback;
}

function registeroobexitcallback(ref, callback) {
  struct = getoobdata();
  struct.exitcallbacks[ref] = callback;
}

function registerooboutoftimecallback(ref, callback) {
  struct = getoobdata();
  struct.outoftimecallbacks[ref] = callback;
}

function registeroobclearcallback(ref, callback) {
  struct = getoobdata();
  struct.clearcallbacks[ref] = callback;
}

function isoob(ent, var_68a6985a3d87d31b) {
  if(isoobimmune(ent)) {
    return false;
  }

  if(var_68a6985a3d87d31b && isoobimmune(ent)) {
    return false;
  }

  return ent.oob > 0;
}

function enableoob(ent) {
  if(!isDefined(ent.oob)) {
    ent.oob = 0;
  }

  ent.oob++;

  if(!isDefined(ent.oobimmunity) || ent.oobimmunity <= 0) {
    onenteroob(ent);
  }

  if(isDefined(ent.ontouchoob)) {
    [[ent.ontouchoob]](ent);
  }
}

function disableoob(ent) {
  if(!isDefined(ent.oob)) {
    return;
  }

  assert(isDefined(ent.oob), "<dev string:x24>");
  assert(ent.oob > 0, "<dev string:x5f>");
  ent.oob--;

  if(ent.oob == 0) {
    ent.oob = undefined;
  }

  if(!isDefined(ent.oobimmunity) || ent.oobimmunity <= 0) {
    onexitoob(ent, 0);
  }
}

function isoobimmune(ent) {
  return ent.oobimmunity > 0;
}

function enableoobimmunity(ent) {
  if(!isDefined(ent.oobimmunity)) {
    ent.oobimmunity = 0;
  }

  ent.oobimmunity++;

  if(ent.oobimmunity == 1) {
    if(ent.oob > 0) {
      onexitoob(ent, 0);
    }
  }
}

function disableoobimmunity(ent) {
  assert(isDefined(ent.oobimmunity), "<dev string:x85>");
  assert(ent.oobimmunity > 0, "<dev string:xcc>");
  ent.oobimmunity--;

  if(ent.oobimmunity == 0) {
    ent.oobimmunity = undefined;

    if(ent.oob > 0) {
      onenteroob(ent);
    }
  }
}

function function_9aa3ce7806e04201(ent) {
  if(!isDefined(ent.oobimmunity)) {
    return;
  }

  var_8ae6212bb5e68817 = ent.oobimmunity;

  for(i = 0; i < var_8ae6212bb5e68817; i++) {
    disableoobimmunity(ent);
  }
}

function clearoob(ent, fromdeath) {
  ent notify(#"clear_oob");

  if(isoob(ent, 1)) {
    onexitoob(ent, fromdeath, 1);
  }

  clearcallback = undefined;

  if(isPlayer(ent)) {
    clearcallback = &playerclearcallback;
  } else if(isDefined(ent.oobref)) {
    struct = getoobdata();
    clearcallback = struct.clearcallbacks[ent.oobref];
  }

  if(isDefined(clearcallback)) {
    ent[[clearcallback]]();
  }

  ent.oobref = undefined;
  ent.oob = undefined;
  ent.oobimmunity = undefined;
  ent.oobtimeleft = undefined;
  ent.oobendtime = undefined;
  ent.oobtriggertype = undefined;
  ent.oobtype = undefined;

  if(isDefined(ent.oobtriggers)) {
    foreach(trigger in ent.oobtriggers) {
      trigger.entstouching[ent getentitynumber()] = undefined;
    }

    ent.oobtriggers = undefined;
  }

  if(isDefined(ent.oobsupressiontriggers)) {
    foreach(trigger in ent.oobsupressiontriggers) {
      trigger.entstouching[ent getentitynumber()] = undefined;
    }

    ent.oobsupressiontriggers = undefined;
  }
}

function istouchingoobtrigger() {
  if(isDefined(level.var_a4c5ebbd12c68ae2) && self[[level.var_a4c5ebbd12c68ae2]]()) {
    return true;
  }

  if(self.allowedintrigger) {
    return false;
  }

  if(!isDefined(level.outofboundstriggers)) {
    return false;
  }

  foreach(trigger in level.outofboundstriggers) {
    if(!interactswithgivenoobtrigger(trigger, self)) {
      continue;
    }

    if(self istouching(trigger)) {
      return true;
    }
  }

  return false;
}

function ispointinoutofbounds(pointtocheck, teamtocheck) {
  if(isDefined(level.var_c1a620f177a2ea74) && [[level.var_c1a620f177a2ea74]](pointtocheck, teamtocheck)) {
    return 1;
  }

  pointinoutofbounds = function_78602d7d56db9bf(pointtocheck, teamtocheck, level.outofboundstriggers);
  return pointinoutofbounds;
}

function function_ea64b5c2bd16e0f5(trigger) {
  if(isDefined(level.outofboundstriggers)) {
    level.outofboundstriggers[level.outofboundstriggers.size] = trigger;
    level notify(#"hash_f82cae19d50eef9e");
    thread watchoobtrigger(trigger);
  }
}

function function_73faa310ef29036a(trigger) {
  if(!isDefined(level.outofboundstriggers)) {
    return;
  }

  level.outofboundstriggers = arrayremove(level.outofboundstriggers, trigger);
  level notify(#"hash_f82cae19d50eef9e");
  trigger notify(#"hash_de6b408a0015e410");

  foreach(player in level.players) {
    onexitoobtrigger(trigger, player);
  }
}

function initoob() {
  thread watchoobtriggers();
  val::group_register("enterOOB", ["killstreaks", "supers"]);
}

function onenteroob(ent) {
  var_da14dcd9a519f27f = [];
  trigger = self;

  if(!isDefined(trigger)) {
    trigger = self;
  }

  triggertype = gettriggertype(ent, trigger);

  if(isPlayer(ent)) {
    var_da14dcd9a519f27f[var_da14dcd9a519f27f.size] = &playerentercallback;
  }

  if(isDefined(ent.oobref)) {
    struct = getoobdata();
    var_da14dcd9a519f27f[var_da14dcd9a519f27f.size] = struct.entercallbacks[ent.oobref];
  }

  ent notify(#"oob_cooldown_end");

  if(isDefined(ent.oobtimeleft) && previouslytouchedtriggertype(ent, triggertype) && !isDefined(ent.vehicle)) {
    outofboundstime = ent.oobtimeleft / 1000;
    ent.oobendtime = int(gettime() + ent.oobtimeleft);
    ent.oobtimeleft = undefined;
    thread watchooboutoftime(ent, outofboundstime);
  } else {
    outofboundstime = undefined;

    if(isDefined(ent.var_2b1659fc7a1fc9cb)) {
      outofboundstime = ent.var_2b1659fc7a1fc9cb;
    } else if(trigger.var_d20621085b2961c0) {
      outofboundstime = trigger[[trigger.var_d20621085b2961c0]](ent);
    } else {
      outofboundstime = getoutofboundstime(triggertype);
    }

    if(isPlayer(ent) && isDefined(ent.vehicle) && isDefined(ent.vehicle.oobendtime)) {
      outofboundstime = (ent.vehicle.oobendtime - gettime()) / 1000;
    } else if(isDefined(ent.oobtimeleft)) {
      outofboundstime = min(ent.oobtimeleft / 1000, outofboundstime);
    } else if(isDefined(ent.oobendtime)) {
      outofboundstime = min((ent.oobendtime - gettime()) / 1000, outofboundstime);
    }

    ent.oobtimeleft = undefined;
    ent.oobtriggertype = triggertype;

    if(getdvarint(@ "hash_682dbdb70d434a29", 0) != 0) {
      outofboundstime += getdvarint(@ "hash_682dbdb70d434a29", 0);
    }

    ent.oobendtime = int(gettime() + outofboundstime * 1000);
    thread watchooboutoftime(ent, outofboundstime);
  }

  foreach(cb in var_da14dcd9a519f27f) {
    if(isDefined(cb)) {
      ent thread[[cb]]("exit_oob", "clear_oob", triggertype);
    }
  }

  if(ent vehicle::is_vehicle() && !isDefined(ent.streakinfo)) {
    occupants = vehicle_occupancy::get_all_occupants(ent, 0);

    foreach(occupant in occupants) {
      onenteroobtrigger(self, occupant);
    }
  }
}

function onexitoob(ent, fromdeath, fromclear) {
  trigger = self;
  ent notify(#"exit_oob");
  exitcallback = undefined;

  if(!isDefined(ent.oob)) {
    ent notify(#"oob_timeout_end");

    if(isPlayer(ent)) {
      exitcallback = &playerexitcallback;
    } else if(isDefined(ent.oobref)) {
      struct = getoobdata();
      exitcallback = struct.exitcallbacks[ent.oobref];
    }

    if(!fromclear) {
      if(isDefined(ent.oobendtime)) {
        ent.oobtimeleft = int(max(0, ent.oobendtime - gettime()));
        ent.oobendtime = undefined;
        triggertype = gettriggertype(ent, trigger);

        if(trigger.var_7e83060d607ae3ce) {
          cooldowntime = trigger[[trigger.var_7e83060d607ae3ce]](ent, triggertype);
        } else {
          cooldowntime = getcooldowntime(triggertype);
        }

        thread watchoobcooldown(ent, cooldowntime);
      }
    }
  }

  if(isDefined(exitcallback)) {
    ent thread[[exitcallback]](fromdeath, fromclear, "clear_oob");
  }

  if(ent vehicle::is_vehicle() && !isDefined(ent.streakinfo)) {
    occupants = vehicle_occupancy::get_all_occupants(ent, 0);

    foreach(occupant in occupants) {
      if(isDefined(occupant)) {
        onexitoobtrigger(trigger, occupant);
      }
    }
  }

  level callback::callback(#"on_exit_oob", {
    #fromclear: fromclear, #fromdeath: fromdeath, #trigger: trigger, #ent: ent
  });
}

function onooboutoftime(ent) {
  outoftimecallback = undefined;

  if(isPlayer(ent)) {
    var_b6885bdd4baa8ce2 = 1;

    if(isbrgamemode()) {
      if(level.infilcinematicactive) {
        var_b6885bdd4baa8ce2 = 0;
      } else if(level.matchcountdowntime < 2) {
        var_b6885bdd4baa8ce2 = 0;
      }
    }

    if(var_b6885bdd4baa8ce2) {
      if(isDefined(level.var_d1e3e0e075671fee)) {
        outoftimecallback = level.var_d1e3e0e075671fee;
      } else {
        outoftimecallback = &playeroutoftimecallback;
      }
    }
  }

  if(ent vehicle::is_vehicle()) {
    ref = ent vehicle::get_ref();

    if(utility::issharedfuncdefined(ref, #"hash_3365a912c11d2ba0")) {
      ent utility::callsharedfunc(ref, #"hash_3365a912c11d2ba0");
      return;
    }
  }

  if(isDefined(ent.oobref)) {
    struct = getoobdata();
    outoftimecallback = struct.outoftimecallbacks[ent.oobref];
  }

  if(isDefined(outoftimecallback)) {
    ent thread[[outoftimecallback]]("oob_timeout_end", "clear_oob");
  }
}

function watchooboutoftime(ent, timeleft) {
  if(isPlayer(ent)) {
    ent endon(#"death_or_disconnect");
  } else {
    ent endon(#"death");
  }

  ent notify(#"oob_timeout_end");
  ent endon(#"oob_timeout_end");
  ent endon(#"clear_oob");
  wait max(0, timeleft);

  if(isPlayer(ent)) {
    logstring("[OOB] watchOOBOutOfTime EXPIRING: " + ent.name + " | time=" + gettime());
  }

  thread onooboutoftime(ent);
}

function watchoobcooldown(ent, timeleft) {
  if(isPlayer(ent)) {
    ent endon(#"death_or_disconnect");
  } else {
    ent endon(#"death");
  }

  ent notify(#"oob_cooldown_end");
  ent endon(#"oob_cooldown_end");
  ent endon(#"clear_oob");
  wait timeleft;
  ent.oobtimeleft = undefined;
  ent.oobtriggertype = undefined;
}

function playerentercallback(exitnotify, clearnotify, triggertype) {
  var_6965ef9712a0fc8d = function_2af2589fd93e7c26(triggertype);
  self.oobtype = var_6965ef9712a0fc8d;
  self setclientomnvar("ui_out_of_bounds_type", var_6965ef9712a0fc8d);
  self setclientomnvar("ui_out_of_bounds_countdown", self.oobendtime);
  val::group_set("enterOOB", 0);

  if(isDefined(self.offhandweapon) && self isthrowinggrenade() && weapon::issuperweapon(self.offhandweapon)) {
    self canceloffhands();
  }

  if(!isDefined(self.vehicle)) {
    thread function_6d47eb1641919040();
  }
}

function playerexitcallback(fromdeath, fromclear, clearnotify) {
  self setclientomnvar("ui_out_of_bounds_type", 0);
  self setclientomnvar("ui_out_of_bounds_countdown", 0);
  val::group_reset("enterOOB");

  if(self.var_65c6b1940f2e9d1f) {
    self.var_65c6b1940f2e9d1f = undefined;
  }
}

function playeroutoftimecallback(timeoutendnotify, clearnotify) {
  trigger = getlastoobtrigger(self);
  triggertype = gettriggertype(self, trigger);

  if(triggertype == "minefield") {
    thread playeroutoftimeminefield(timeoutendnotify, clearnotify);
    return;
  }

  if(self.isjuggernaut && self.var_dc35d76e762774ed) {
    damagedata = spawnStruct();
    damagedata.damageflags = 2097152;
    damagedata.instantdeath = 1;
    utility::callsharedfunc(#"player", #"hash_896c9a2df0338ae3", damagedata);
    clearoob(self);
    return;
  }

  self.oobdeath = 1;
  damage::_suicide(undefined, 1, 2097152);
  self.oobdeath = undefined;
}

function playerclearcallback(clearnotify) {
  self setclientomnvar("ui_out_of_bounds_type", 0);
  self setclientomnvar("ui_out_of_bounds_countdown", 0);
  val::group_reset("enterOOB");
}

function playeroutoftimeminefield(timeoutendnotify, clearnotify) {
  minespawnpos = self.origin;
  minetrace = trace::ray_trace(self.origin, self.origin - (0, 0, 1000), self);

  if(isDefined(minetrace["hittype"] != "hittype_none") && isDefined(minetrace["position"])) {
    minespawnpos = minetrace["position"];
  }

  mine = spawn("script_model", minespawnpos);
  mine setModel("ks_minefield_mp");
  mine setentityowner(self);
  mine setotherent(self);
  mine setscriptablepartstate("warning_click", "on", 0);
  mineexploded = playeroutoftimeminefieldinternal(mine, timeoutendnotify, clearnotify);

  if(mineexploded) {
    wait 2;
  }

  mine delete();
}

function playeroutoftimeminefieldinternal(mine, timeoutendnotify, clearnotify) {
  self endon(#"death_or_disconnect");

  if(isDefined(timeoutendnotify)) {
    self endon(timeoutendnotify);
  }

  if(isDefined(clearnotify)) {
    self endon(clearnotify);
  }

  hostmigration::waitlongdurationwithhostmigrationpause(0.3);
  mine setscriptablepartstate("explosion", "on", 0);
  wait 0.05;
  self dodamage(2000, self.origin, self, mine, "MOD_EXPLOSIVE", "minefield_mp", undefined, undefined, 2097152);
  return true;
}

function function_6d47eb1641919040() {
  self endon(#"death_or_disconnect");
  self endon(#"exit_oob");
  self waittill(#"vehicle_enter");

  if(isDefined(self.vehicle) && !vehicle::function_72ad20c452340b5c(self.vehicle, 1)) {
    self.var_65c6b1940f2e9d1f = 1;
  }
}

function checkinvalidoobtriggers() {
  foreach(trigger in self.oobtriggers) {
    if(!function_eb469d67f092a59c(self, trigger)) {
      onexitoobtrigger(trigger, self);
    }
  }
}

function killstreakentercallback(exitnotify, clearnotify, triggertype) {
  var_6965ef9712a0fc8d = function_2af2589fd93e7c26(triggertype);
  self.oobtype = var_6965ef9712a0fc8d;

  if(isDefined(self.owner) && self.ispiloted) {
    self.owner setclientomnvar("ui_out_of_bounds_type", var_6965ef9712a0fc8d);
    self.owner setclientomnvar("ui_out_of_bounds_countdown", self.oobendtime);
  }
}

function killstreakexitcallback(fromdeath, fromclear, clearnotify) {
  if(isDefined(self.owner) && self.ispiloted) {
    self.owner setclientomnvar("ui_out_of_bounds_type", 0);
    self.owner setclientomnvar("ui_out_of_bounds_countdown", 0);
  }
}

function killstreakoutoftimecallback(timeoutendnotify, clearnotify) {
  clearoob(self, 1);
  killstreak::dodamagetokillstreak(10000, self.owner, self, self.team, self.origin, "MOD_EXPLOSIVE");
}

function killstreakclearcallback() {
  if(isDefined(self.owner) && self.ispiloted) {
    self.owner setclientomnvar("ui_out_of_bounds_type", 0);
    self.owner setclientomnvar("ui_out_of_bounds_countdown", 0);
  }
}

function killstreakregisteroobcallbacks() {
  registeroobentercallback("killstreak", &killstreakentercallback);
  registeroobexitcallback("killstreak", &killstreakexitcallback);
  registerooboutoftimecallback("killstreak", &killstreakoutoftimecallback);
  registeroobclearcallback("killstreak", &killstreakclearcallback);
}

function watchoobtriggers() {
  if(game_utility_mp::lpcfeaturegated() && !game_utility_mp::function_486a77b9c5d2bd09() && !isbrgamemode() && !isdmzgamemode()) {
    return;
  }

  if(isDefined(level.outofboundstriggers)) {
    foreach(trigger in level.outofboundstriggers) {
      thread watchoobtrigger(trigger);
    }

    if(isDefined(level.outofboundstriggerpatches)) {
      foreach(trigger in level.outofboundstriggerpatches) {
        thread watchoobsuppressiontrigger(trigger);
      }
    }
  }

  foreach(trigger in level.var_750dbf45607817fd) {
    thread watchoobtrigger(trigger);
  }

  foreach(trigger in level.var_f11fa8013d4e241c) {
    thread watchoobtrigger(trigger);
  }
}

function watchoobtrigger(trigger) {
  trigger.entstouching = [];

  if(!isbrgamemode()) {
    flags::gameflagwait("prematch_done");
  }

  thread watchoobtriggerexit(trigger);
  thread watchoobtriggerenter(trigger);
}

function watchoobtriggerenter(trigger) {
  level endon(#"game_ended");
  level endon(#"hash_f67db04924b11956");
  trigger endon(#"hash_de6b408a0015e410");

  while(true) {
    trigger waittill(#"trigger", ent);

    if(!function_eb469d67f092a59c(ent, trigger) && !ent.var_4dcb2fffc1cc639f) {
      continue;
    }

    onenteroobtrigger(trigger, ent);
  }
}

function function_eb469d67f092a59c(ent, trigger) {
  if(trigger.isdisabled) {
    return false;
  }

  triggertargetname = level.var_b7c2a92ffb41344 ? level.var_b7c2a92ffb41344 : "OutOfBounds";

  if(trigger.targetname != triggertargetname) {
    if(ent.var_99191a90df859498) {
      return (ent.var_99191a90df859498 == trigger.targetname);
    }

    return false;
  }

  if(isPlayer(ent) && isDefined(ent.c130)) {
    return false;
  }

  if(!interactswithgivenoobtrigger(trigger, ent)) {
    return false;
  }

  if(!interactswithoobtriggers(ent)) {
    return false;
  }

  return true;
}

function watchoobtriggerexit(trigger) {
  level endon(#"game_ended");
  level endon(#"hash_f67db04924b11956");
  trigger endon(#"hash_de6b408a0015e410");
  var_311969b342f4e437 = isent(trigger);

  while(true) {
    if(!isarray(trigger.entstouching)) {
      return;
    }

    if(trigger.entstouching.size == 0) {
      waitframe();
      continue;
    }

    temparr = trigger.entstouching;

    foreach(id, ent in temparr) {
      if(!isDefined(ent)) {
        trigger.entstouching[id] = undefined;
      }

      var_49d8138e771c9d0e = 0;

      if(isDefined(ent.vehicle)) {
        occupants = vehicle_occupancy::get_all_occupants(ent.vehicle, 0);
        var_49d8138e771c9d0e = isarray(occupants) && arraycontains(occupants, ent);
      }

      if(isDefined(ent) && (ent.var_65c6b1940f2e9d1f || !trigger istouchingtrigger(ent, var_311969b342f4e437) && !var_49d8138e771c9d0e)) {
        onexitoobtrigger(trigger, ent);
      }
    }

    waitframe();
  }
}

function private istouchingtrigger(ent, var_93bd913a023ad8d5) {
  return var_93bd913a023ad8d5 && self istouching(ent) || !var_93bd913a023ad8d5 && ispointinvolume(ent.origin, self);
}

function onenteroobtrigger(trigger, ent, forceentry) {
  entnum = ent getentitynumber();

  if(isDefined(trigger.entstouching[entnum]) && !forceentry) {
    return;
  }

  trigger.entstouching[entnum] = ent;

  if(!isDefined(ent.oobtriggers)) {
    ent.oobtriggers = [];
  }

  ent.oobtriggers = arraycombine([trigger], ent.oobtriggers);
  trigger enableoob(ent);

  if(isPlayer(ent)) {
    logstring("[OOB] onEnterOOBTrigger: " + ent.name + " | oobImmunity=" + ent.oobimmunity + " | time=" + gettime());
  }
}

function onexitoobtrigger(trigger, ent) {
  if(!isDefined(ent)) {
    return;
  }

  entnum = ent getentitynumber();
  trigger.entstouching[entnum] = undefined;
  trigger disableoob(ent);

  if(!isDefined(ent.oobtriggers)) {
    return;
  }

  ent.oobtriggers = arrayremove(ent.oobtriggers, trigger);

  if(ent.oobtriggers.size == 0) {
    ent.oobtriggers = undefined;
  }
}

function watchoobsuppressiontrigger(trigger) {
  trigger.entstouching = [];
  flags::gameflagwait("prematch_done");
  thread watchoobsuppressiontriggerexit(trigger);
  thread watchoobsupressiontriggerenter(trigger);
}

function watchoobsupressiontriggerenter(trigger) {
  level endon(#"game_ended");

  while(true) {
    trigger waittill(#"trigger", ent);

    if(!interactswithoobtriggers(ent)) {
      continue;
    }

    onenteroobsuppressiontrigger(trigger, ent);
  }
}

function watchoobsuppressiontriggerexit(trigger) {
  level endon(#"game_ended");

  while(true) {
    temparr = trigger.entstouching;

    if(isDefined(temparr)) {
      foreach(id, ent in temparr) {
        if(!isDefined(ent)) {
          trigger.entstouching[id] = undefined;
        }

        if(isDefined(ent) && !trigger istouching(ent)) {
          onexitoobsupressiontrigger(trigger, ent);
        }
      }
    }

    waitframe();
  }
}

function onenteroobsuppressiontrigger(trigger, ent) {
  entnum = ent getentitynumber();

  if(isDefined(trigger.entstouching[entnum])) {
    return;
  }

  trigger.entstouching[entnum] = ent;

  if(!isDefined(ent.oobsupressiontriggers)) {
    ent.oobsupressiontriggers = [];
  }

  temparr = [trigger];

  foreach(oobsuppressiontrigger in ent.oobsupressiontriggers) {
    temparr[temparr.size] = oobsuppressiontrigger;
  }

  ent.oobsupressiontriggers = temparr;
  enableoobimmunity(ent);
}

function onexitoobsupressiontrigger(trigger, ent) {
  entnum = ent getentitynumber();
  trigger.entstouching[entnum] = undefined;
  ent.oobsupressiontriggers[trigger getentitynumber()] = undefined;

  if(ent.oobsupressiontriggers.size == 0) {
    ent.oobsupressiontriggers = undefined;
  }

  disableoobimmunity(ent);
}

function interactswithgivenoobtrigger(trigger, ent) {
  isvehicle = ent vehicle::is_vehicle();

  if(trigger.var_91ce3dd12a4d9e22) {
    if(!trigger[[trigger.var_91ce3dd12a4d9e22]](ent)) {
      return false;
    }
  }

  if(isDefined(trigger.script_team)) {
    if(game_utility_mp::isgroundwarcoremode() || level.ignoreteamoob) {
      return false;
    }

    var_db71ba80224b99e6 = game["switchedsides"] ? team_utility::getotherteam(trigger.script_team) : trigger.script_team;

    if(isvehicle) {
      if(isDefined(ent.team) && ent.team != "neutral" && ent.team != var_db71ba80224b99e6) {
        return false;
      }

      if(isDefined(ent.owner) && ent.owner.team != var_db71ba80224b99e6) {
        return false;
      }

      if(isDefined(ent.occupants)) {
        foreach(occupant in ent.occupants) {
          if(isDefined(occupant.team) && occupant.team != var_db71ba80224b99e6) {
            return false;
          }
        }
      }
    } else if(ent.team != var_db71ba80224b99e6) {
      return false;
    }
  }

  if(isvehicle) {
    ref = ent vehicle::get_ref();

    if(vehicle::has_data(ref) && vehicle::get_data(ref).damage.ignoreoob) {
      return false;
    }

    if(utility::issharedfuncdefined(ref, #"interactswithoobtrigger")) {
      if(!utility::callsharedfunc(ref, #"interactswithoobtrigger", trigger, ent)) {
        return false;
      }
    }
  }

  if(trigger.script_noteworthy == "onlyVehOOB") {
    if(!isvehicle) {
      return false;
    }
  }

  return true;
}

function interactswithoobtriggers(ent) {
  if(isDefined(ent)) {
    if(isPlayer(ent)) {
      if(ent player::isreallyalive() && ent val::get("interacts_with_oob_triggers")) {
        return true;
      }
    }

    if(isDefined(ent.oobref)) {
      if(ent vehicle::is_vehicle()) {
        if(!ent.isdestroyed) {
          return true;
        }
      }

      if(isDefined(ent.streakinfo) && iskillstreakaffectedbyobb(ent.streakinfo.streakname)) {
        return true;
      }
    }
  }

  return false;
}

function getoobdata() {
  struct = level.oobdata;

  if(!isDefined(struct)) {
    struct = spawnStruct();
    struct.entercallbacks = [];
    struct.exitcallbacks = [];
    struct.outoftimecallbacks = [];
    struct.clearcallbacks = [];
    level.oobdata = struct;
  }

  return struct;
}

function iskillstreakaffectedbyobb(streakname) {
  affectedbyobb = 0;

  switch (streakname) {
    case #"hash_8ef5b52c9e784884":
    case #"hash_9e36e3bd3a9dd00d":
    case #"hash_cf0ef5bef19a311b":
    case #"hash_e40585107590f016":
      affectedbyobb = 1;
      break;
  }

  return affectedbyobb;
}

function gettriggertype(ent, trigger) {
  triggertype = "default";

  if(getdvarint(@ "hash_ccf33384cae119ae", 0) && !trigger) {
    return "default";
  }

  if(trigger.targetname == "Drone_OutOfBounds") {
    return "Drone_OutOfBounds";
  }

  if(trigger.targetname == "VTOL_OutOfBounds") {
    return "VTOL_OutOfBounds";
  }

  if(trigger vehicle::is_vehicle()) {
    return "vehicle";
  }

  if(isbrgamemode()) {
    return "br";
  }

  if(isDefined(trigger) && isDefined(trigger.script_team)) {
    return "restricted";
  }

  if(isDefined(ent) && ent vehicle::is_vehicle()) {
    return "default";
  }

  if(isDefined(ent) && isDefined(ent.streakinfo)) {
    return "default";
  }

  if(isDefined(trigger) && trigger.script_noteworthy == "MineField") {
    triggertype = "minefield";
  }

  return triggertype;
}

function private function_2af2589fd93e7c26(triggertype) {
  oobtype = 1;
  var_73f17b05ab4c76ac = 0;

  if(level.var_73f17b05ab4c76ac) {
    var_73f17b05ab4c76ac = 1;
  } else if(game_utility::islargemap()) {
    gametype = game_utility::getgametype();

    switch (gametype) {
      case #"hash_ca6516c10db2c95":
      case #"hash_7f9c384a34cc392f":
      case #"hash_9a6f07d0214a87db":
      case #"hash_c065cef60f38490a":
        var_73f17b05ab4c76ac = 1;
        break;
    }

    if(game_utility_mp::isgroundwarcoremode()) {
      var_73f17b05ab4c76ac = 1;
    }
  }

  if(var_73f17b05ab4c76ac) {
    if(triggertype == "restricted") {
      oobtype = 2;
    }
  }

  return oobtype;
}

function getcooldowntime(triggertype) {
  switch (triggertype) {
    case #"hash_18ad1d5da2e56d4c":
    case #"hash_2bec602136ef613a":
    case #"hash_4ef2abae46004697":
    case #"hash_6b15362474c2e2b2":
    case #"hash_7038dec66d8275be":
    case #"hash_b9c0ff6cd406fe0f":
    case #"hash_fa21c4f6bd5e3815":
      return game_utility_mp::getmaxoutofboundscooldown();
  }

  assertmsg("<dev string:x102>" + triggertype);
}

function getoutofboundstime(triggertype) {
  switch (triggertype) {
    case #"hash_6b15362474c2e2b2":
      return game_utility_mp::getmaxoutofboundsminefieldtime();
    case #"hash_18ad1d5da2e56d4c":
      return game_utility_mp::getmaxoutofboundsrestrictedtime();
    case #"hash_fa21c4f6bd5e3815":
      return game_utility_mp::getmaxoutofboundsbrtime();
    case #"hash_7038dec66d8275be":
      return game_utility_mp::getmaxoutofboundstime();
    case #"hash_b9c0ff6cd406fe0f":
      return game_utility_mp::function_31ae7ef740af6ecd();
    case #"hash_2bec602136ef613a":
      return game_utility_mp::function_8586b28631affd97();
    case #"hash_4ef2abae46004697":
      return game_utility_mp::function_c4391c75ac50e8c4();
  }
}

function getlastoobtrigger(ent) {
  if(isDefined(ent.oobtriggers)) {
    return ent.oobtriggers[0];
  }
}

function previouslytouchedtriggertype(var_8aed0568bba4554a, currenttriggertype) {
  var_c10882fc422ac25b = 0;

  if(isDefined(var_8aed0568bba4554a.oobtriggertype)) {
    previoustriggertype = var_8aed0568bba4554a.oobtriggertype;

    if(currenttriggertype == previoustriggertype) {
      var_c10882fc422ac25b = 1;
    } else if((currenttriggertype == "default" || currenttriggertype == "minefield") && (previoustriggertype == "default" || previoustriggertype == "minefield")) {
      var_c10882fc422ac25b = 1;
    }
  }

  return var_c10882fc422ac25b;
}

function function_d4abf4015480464a(triggertype, origin, angles, radius, height, drawdebug) {
  trigger = spawn(triggertype, origin, 0, radius, height);
  trigger.angles = angles;
  level.outofboundstriggers[level.outofboundstriggers.size] = trigger;
  level notify(#"hash_f82cae19d50eef9e");

  if(drawdebug == 1) {
    thread debug::drawsphere(trigger.origin, radius, 1000, (1, 1, 0));
  }
}

function function_842f3d4bd0e4c5b3() {
  drawdebug = 0;
  oobspawns = utility::getStructArray("OutOfBounds", "targetname");

  if(isDefined(oobspawns)) {
    foreach(oobspawn in oobspawns) {
      function_d4abf4015480464a("trigger_rotatable_radius", oobspawn.origin, oobspawn.angles, oobspawn.radius, oobspawn.height, drawdebug);
    }
  }
}

function function_4a73410e756cd839(triggers) {
  foreach(trigger in triggers) {
    if(isDefined(trigger.script_team)) {
      trigger.script_team = game[trigger.script_team];
    }
  }
}