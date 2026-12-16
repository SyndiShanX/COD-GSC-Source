/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\javelin.gsc
**************************************/

#using script_16ea1b94f0f381b3;
#using script_30a611dc97bb45c;
#using script_33e3590e7eb028f3;
#using script_3528d80049ffbcc0;
#using script_5560f3066718e34c;
#using scripts\common\targetmarkergroups;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\emp_debuff;
#using scripts\mp\ent_manager;
#using scripts\mp\weapons;

#namespace javelin;

function javelinusageloop() {
  self endon(#"death_or_disconnect");
  self endon(#"faux_spawn");
  self endon(#"end_launcher");
  javelin_init();
  thread function_b3a9719fa45e5750();

  while(true) {
    weapon = self getcurrentweapon();

    if(issubstr(weapon.basename, "la_juliet_mp") || issubstr(weapon.basename, "la_maryland_mp") || issubstr(weapon.basename, "la_louisiana_mp") && javelin_shouldjavelinthink()) {
      self.javelin.stopthinking = 0;
      thread javelin_think();
    } else {
      self.javelin.stopthinking = 1;
    }

    self waittill(#"weapon_change");
  }
}

function function_b3a9719fa45e5750() {
  self endon(#"death_or_disconnect");
  self endon(#"faux_spawn");
  self waittill(#"end_launcher");
  javelin_forceclear();
}

function javelin_init() {
  self.javelin = spawnStruct();

  if(!isDefined(level.javelin)) {
    level.javelin = spawnStruct();
    level.javelin.states = [];
    level.javelin.states["off"] = [];
    level.javelin.states["off"]["enter"] = &javelin_offstateenter;
    level.javelin.states["off"]["update"] = &javelin_offstateupdate;
    level.javelin.states["off"]["exit"] = &javelin_offstateexit;
    level.javelin.states["scanning"] = [];
    level.javelin.states["scanning"]["enter"] = &javelin_scanningstateenter;
    level.javelin.states["scanning"]["update"] = &javelin_scanningstateupdate;
    level.javelin.states["hold"] = [];
    level.javelin.states["hold"]["enter"] = &javelin_holdstateenter;
    level.javelin.states["hold"]["update"] = &javelin_holdstateupdate;
    level.javelin.states["hold"]["exit"] = &javelin_holdstateexit;
    level.javelin.states["fire"] = [];
    level.javelin.states["fire"]["enter"] = &javelin_firestateenter;
    level.javelin.states["fire"]["update"] = &javelin_firestateupdate;
    level.javelin.states["fire"]["exit"] = &javelin_firestateexit;
    level.javelin.states["too_close"] = [];
    level.javelin.states["too_close"]["enter"] = &javelin_tooclosestateenter;
    level.javelin.states["too_close"]["update"] = &javelin_tooclosestateupdate;
  }
}

function javelin_reset() {
  if(!isDefined(self.javelin)) {
    return;
  }

  self.javelin.adsraisedelaytimer = undefined;
  self.javelin.target = undefined;
  self.javelin.lockstarttime = undefined;
  self.javelin.vehiclelostsightlinetime = undefined;
  self.javelin.groundlockmisses = 0;
  self.javelin.targetnormal = undefined;

  if(isDefined(self.javelin.groundlockonent)) {
    self.javelin.groundlockonent ent_manager::deregisterspawn();
    self.javelin.groundlockonent delete();
  }

  self.javelin.groundlockonent = undefined;
  self.javelin.groundpoints = undefined;
  self.javelin.state = undefined;
  self.javelin.queuedstate = undefined;
}

function javelin_offstateenter(fromstate) {
  if(isDefined(self.javelin.target)) {
    weapon_utility::removelockedon(self.javelin.target, self);
    self.javelin.target = undefined;
  }

  if(isDefined(self.javelin.groundlockonent)) {
    self.javelin.groundlockonent ent_manager::deregisterspawn();
    self.javelin.groundlockonent delete();
  }

  self.javelin.groundlockonent = undefined;
  javelin_hidenormalhud(0);
  javelin_setuistate(0);
}

function javelin_offstateupdate() {
  if(self playerads() >= 0.9) {
    javelin_queuestate("scanning");
  }
}

function javelin_offstateexit() {
  javelin_hidenormalhud(1);
}

function function_bfd375d331f0b81c() {
  self endon(#"disconnect");
  utility::waittill_any("death", "end_launcher", "faux_spawn");
  javelin_hidenormalhud(0);
  javelin_setuistate(0);
}

function function_a3233a51e0fd6405() {
  self endon(#"weapon_change");
  self waittill(#"death_or_disconnect");

  if(isDefined(self.javelin)) {
    if(isDefined(self.javelin.target)) {
      weapon_utility::removelockedon(self.javelin.target, self);

      if(isDefined(self)) {
        self weaponlockfree();
      }

      self.javelin.target = undefined;
    }

    if(isDefined(self.javelin.groundlockonent)) {
      self.javelin.groundlockonent ent_manager::deregisterspawn();
      self.javelin.groundlockonent delete();
      self.javelin.groundlockonent = undefined;
    }
  }
}

function javelin_scanningstateenter(fromstate) {
  javelin_setuistate(1);
  self.javelin.adsraisedelaytimer = gettime() + 100;
}

function javelin_scanningstateupdate() {
  if(gettime() < self.javelin.adsraisedelaytimer) {
    return;
  }

  vehicletarget = javelin_scanforvehicletarget();

  if(isDefined(vehicletarget)) {
    if(javelin_targetpointtooclose(vehicletarget.origin)) {
      javelin_queuestate("too_close");
      return;
    }

    javelin_debugtext("<dev string:x24>");

    self.javelin.target = vehicletarget;

    if(isDefined(self.javelin.target)) {
      weapon_utility::addlockedon(self.javelin.target, self);
    }

    if(!isDefined(self.javelinlocationtargeted)) {
      marklocation(self.javelin.target);
    }

    javelin_queuestate("hold");
    return;
  }

  if(self attackButtonPressed()) {
    if(self.javelin.groundlockmisses >= 1) {
      self.javelin.groundlockmisses = 0;
      self.javelin.groundpoints = undefined;
      return;
    }

    if(getDvar(@ "missiledebugdraw") == "<dev string:x4f>" && isDefined(self.javelin.groundpoints)) {
      foreach(var_f5d679bfe5b028f7 in self.javelin.groundpoints) {
        function_c42e09ce8592aa74(var_f5d679bfe5b028f7, (0.8, 1, 0.8));
      }

      function_c42e09ce8592aa74(self.javelin.groundpoints[self.javelin.groundpoints.size - 1], (1, 1, 0.2));
      function_c42e09ce8592aa74(averagepoint(self.javelin.groundpoints), (0.2, 0.2, 1));
    }

    traceresults = javelin_eyetraceforward();

    if(!isDefined(traceresults)) {
      self.javelin.groundlockmisses++;
      return;
    }

    if(javelin_targetpointtooclose(traceresults[0])) {
      javelin_queuestate("too_close");
      return;
    }

    if(isDefined(self.javelin.groundpoints)) {
      var_b3a0cc161ca878c1 = averagepoint(self.javelin.groundpoints);
      dist = distance(var_b3a0cc161ca878c1, traceresults[0]);

      if(dist > 400) {
        self.javelin.groundlockmisses++;
        return;
      }
    } else {
      self.javelin.groundpoints = [];
      self.javelin.groundnormals = [];
    }

    self.javelin.groundpoints[self.javelin.groundpoints.size] = traceresults[0];
    self.javelin.groundnormals[self.javelin.groundnormals.size] = traceresults[1];
    self.javelin.groundlockmisses = 0;

    if(self.javelin.groundpoints.size < 2) {
      return;
    }

    targetpoint = averagepoint(self.javelin.groundpoints);
    self.javelin.groundlockonent = utility::spawn_tag_origin(targetpoint);
    self.javelin.groundlockonent ent_manager::registerspawncount(1);
    self.javelin.target = self.javelin.groundlockonent;
    self.javelin.target.firsthitent = utility::spawn_tag_origin(traceresults[2]);
    self.javelin.target.firsthitent ent_manager::registerspawncount(1);
    self.javelin.groundlockmisses = 0;
    self.javelin.groundpoints = undefined;
    self.javelin.groundnormals = undefined;

    if(!isDefined(self.javelinlocationtargeted)) {
      marklocation(self.javelin.target.firsthitent);
    }

    javelin_queuestate("hold");
  }
}

function javelin_holdstateenter(fromstate) {
  if(!isDefined(self.javelin.target)) {
    return;
  }

  javelin_setuistate(2);
  self.javelin.lockstarttime = gettime();
  self.javelin.lostsightlinetime = 0;

  if(isent(self.javelin.target)) {
    self weaponlockstart(self.javelin.target);
  } else {
    self weaponlockstart(self.javelin.target.origin);
  }

  thread javelin_looplocalseeksound("javelin_clu_acquiring_lock", 0.5);
}

function javelin_holdstateupdate() {
  var_215f461ee332af42 = 0;

  var_215f461ee332af42 = getdvarint(@ "hash_10368af4dee3ba2c", 0);

  if(getDvar(@ "missiledebugdraw") == "<dev string:x4f>") {
    function_c42e09ce8592aa74(self.javelin.target.origin, (0.5, 1, 0.6));
  }

  if(!isDefined(self.javelin.target)) {
    javelin_queuestate("scanning");
    return;
  }

  losthold = 0;

  if(!var_215f461ee332af42 && self.javelin.target vehicle::is_vehicle() && vehicle::function_8957ae4cd340941c(self.javelin.target, self)) {
    if(!isDefined(self.javelin.target.sentientpool)) {
      javelin_queuestate("scanning");
      losthold = 1;
    }
  }

  if(!javelin_checktargetstillheld(self.javelin.target)) {
    javelin_queuestate("scanning");
    losthold = 1;
  }

  if(javelin_targetpointtooclose(self.javelin.target.origin)) {
    javelin_queuestate("too_close");
    losthold = 1;
  }

  if(losthold) {
    if(isDefined(self.javelin.target)) {
      weapon_utility::removelockedon(self.javelin.target, self);
    }

    self weaponlockfree();
    self.javelin.target = undefined;

    if(isDefined(self.javelin.groundlockonent)) {
      self.javelin.groundlockonent delete();
    }
  }

  timepassed = gettime() - self.javelin.lockstarttime;
  var_ee4f753d3cd04848 = isDefined(self.perks["specialty_fasterlockon"]) ? 575 : 1150;

  if(timepassed < var_ee4f753d3cd04848) {
    return;
  }

  javelin_queuestate("fire");
}

function javelin_holdstateexit() {
  self notify(#"stop_lockon_sound");
  self stoplocalsound("javelin_clu_acquiring_lock");
}

function javelin_firestateenter(fromstate) {
  javelin_setuistate(3);

  if(!isDefined(self.javelin.target)) {
    return;
  }

  isentity = isent(self.javelin.target);

  if(isentity && isPlayer(self.javelin.target)) {
    self weaponlockfinalize(self.javelin.target, (0, 0, 64), 0);
  } else if(isDefined(self.javelin.groundlockonent)) {
    self weaponlockfinalize(self.javelin.target, (0, 0, 0), 1);
  } else if(!isentity) {
    self weaponlockfinalize(self.javelin.target.origin, (0, 0, 0), 1);
    thread function_334271d632d69f25(self.javelin.target);
  } else {
    vehicleoffset = javelin_getvehicleoffset(self.javelin.target);
    self weaponlockfinalize(self.javelin.target, vehicleoffset, 0);
  }

  weapon = self getcurrentweapon();

  if(getdvarint(@ "hash_bae35c7ba8597786", weapon.basenamehash == % "hash_497b10869f411d57")) {
    ent = spawn("script_model", self.javelin.target.origin);
    thread function_1c773c89f3a7aacf(ent);
  }

  thread javelin_looplocalseeksound("javelin_clu_lock", 1.6);
}

function javelin_firestateupdate() {
  var_215f461ee332af42 = 0;

  var_215f461ee332af42 = getdvarint(@ "hash_10368af4dee3ba2c", 0);

  if(!isDefined(self.javelin.target)) {
    javelin_queuestate("scanning");
    return;
  }

  if(!var_215f461ee332af42 && self.javelin.target vehicle::is_vehicle() && vehicle::function_8957ae4cd340941c(self.javelin.target, self)) {
    if(!isDefined(self.javelin.target.sentientpool)) {
      javelin_queuestate("scanning");
    }
  }

  if(!javelin_checktargetstillheld(self.javelin.target)) {
    javelin_queuestate("scanning");
  }

  if(javelin_targetpointtooclose(self.javelin.target.origin)) {
    javelin_queuestate("too_close");
  }
}

function javelin_firestateexit() {
  if(isDefined(self.javelin.target)) {
    weapon_utility::removelockedon(self.javelin.target, self);
  }

  self weaponlockfree();
  self.javelin.target = undefined;

  if(isDefined(self.javelin.groundlockonent)) {
    self.javelin.groundlockonent delete();
  }

  self notify(#"stop_lockon_sound");

  if(soundexists("javelin_clu_lock")) {
    self stoplocalsound("javelin_clu_lock");
  }
}

function private function_334271d632d69f25(target) {
  self endon(#"death_or_disconnect");
  self waittill(#"missile_fire", missile, weapon);

  while(isDefined(missile) && isDefined(target)) {
    missile missile_settargetpos(target.origin);
    wait 0.05;
  }
}

function javelin_tooclosestateenter(fromstate) {
  javelin_setuistate(4);
}

function javelin_tooclosestateupdate() {
  vehicletarget = javelin_scanforvehicletarget();

  if(isDefined(vehicletarget)) {
    if(!javelin_targetpointtooclose(vehicletarget.origin)) {
      javelin_queuestate("scanning");
      return;
    }

    return;
  }

  traceresults = javelin_eyetraceforward();

  if(!isDefined(traceresults) || isDefined(traceresults) && javelin_targetpointtooclose(traceresults[0]) == 0) {
    javelin_queuestate("scanning");
    return;
  }
}

function javelin_preupdate() {
  if(isDefined(self.javelin.state) && self.javelin.state != "off") {
    if(self playerads() < 0.9) {
      javelin_queuestate("off");
    }
  }
}

function javelin_checktargetstillheld(targetent) {
  if(!isDefined(targetent)) {
    return false;
  }

  var_421c8c0fd6dc541f = targetent;

  if(isDefined(targetent.firsthitent)) {
    var_421c8c0fd6dc541f = targetent.firsthitent;
  }

  insidereticle = self worldpointinreticle_rect(var_421c8c0fd6dc541f.origin, 35, 120, 80);

  if(!insidereticle) {
    return false;
  }

  if(!isDefined(self.javelin.groundlockonent) && !javelin_softsighttest(targetent)) {
    return false;
  }

  if(isDefined(self.javelin.groundlockonent)) {
    if(!self attackButtonPressed()) {
      return false;
    }
  }

  return true;
}

function javelin_eyetraceforward() {
  origin = self getEye();
  gunangles = self getgunangles();
  gunforward = anglesToForward(gunangles);
  endpoint = origin + gunforward * 15000;
  firsthit = trace::ray_trace(origin, endpoint, undefined, undefined, 1);

  if(!isDefined(firsthit) || firsthit["surfacetype"] == "surftype_none" && firsthit["hittype"] == "hittype_none" || firsthit["surfacetype"] == "default") {
    return;
  }

  var_1e20f4f281aeff9d = firsthit;
  var_829d892004a2f986 = function_70fd8d2d8bcb50b7(firsthit, gunforward);

  if(isDefined(var_829d892004a2f986)) {
    var_1e20f4f281aeff9d = var_829d892004a2f986;
  }

  if(getDvar(@ "missiledebugdraw") == "<dev string:x4f>") {
    thread trace::draw_trace(firsthit, (1, 1, 0), 0, 1000);
    thread debug::drawsphere(var_1e20f4f281aeff9d["<dev string:x51>"], 5, 20, (1, 0, 1));
    iprintlnbold(distance(origin, var_1e20f4f281aeff9d["<dev string:x51>"]));
  }

  results = [];
  results[0] = var_1e20f4f281aeff9d["position"];
  results[1] = var_1e20f4f281aeff9d["normal"];
  results[2] = firsthit["position"];
  return results;
}

function function_70fd8d2d8bcb50b7(firsthit, gunforward) {
  var_16e6f91834f3da84 = 5000;
  var_bbe7e864340549c = getdvarint(@ "hash_a0cf49119410b52", 100);
  var_e6966279cb36b2ed = getdvarint(@ "hash_f14add14ff4c308b", 100);

  if(abs(firsthit["normal"][2]) > 0.1) {
    return;
  }

  firsthitpos = firsthit["position"];
  testpoint = firsthitpos + gunforward * var_e6966279cb36b2ed;
  var_a7966d62200bd021 = trace::ray_trace_get_all_results(testpoint + (0, 0, 100000), testpoint - (0, 0, var_16e6f91834f3da84), undefined, undefined, 1);
  var_3c7baa1404d4fa69 = undefined;

  for(i = 0; i < var_a7966d62200bd021.size - 1; i++) {
    hit = var_a7966d62200bd021[i];

    if(hit["surfacetype"] == "surftype_none") {
      continue;
    }

    var_3c7baa1404d4fa69 = hit;
    break;
  }

  if(!isDefined(var_3c7baa1404d4fa69)) {
    return;
  }

  var_fe2332a9b1d583fd = var_3c7baa1404d4fa69["position"];
  var_a241b4075547d19b = var_fe2332a9b1d583fd[2] - firsthitpos[2];

  if(isDefined(var_3c7baa1404d4fa69) && var_a241b4075547d19b < var_bbe7e864340549c && pointinbounds(var_3c7baa1404d4fa69["position"])) {
    return var_3c7baa1404d4fa69;
  }
}

function pointinbounds(point) {
  if(!isDefined(level.outofboundstriggers)) {
    return true;
  }

  foreach(trigger in level.outofboundstriggers) {
    if(ispointinvolume(point + (0, 0, 20), trigger)) {
      return false;
    }
  }

  return true;
}

function javelin_targetpointtooclose(targetpoint) {
  dist = distance(self.origin, targetpoint);

  if(dist < 850) {
    return true;
  }

  return false;
}

function javelin_looplocalseeksound(alias, interval) {
  self endon(#"death_or_disconnect");
  self endon(#"stop_lockon_sound");

  for(;;) {
    self playlocalsound(alias);
    wait interval;
  }
}

function javelin_queuestate(statename) {
  self.javelin.queuedstate = statename;
}

function javelin_getqueuedstate() {
  return self.javelin.queuedstate;
}

function javelin_enterstate(statename) {
  assert(isDefined(level.javelin.states[statename]), "<dev string:x5a>" + statename + "<dev string:x8d>");

  javelin_debugtext("<dev string:x91>" + statename + "<dev string:xaa>");

  fromstate = self.javelin.state;

  if(isDefined(fromstate) && isDefined(level.javelin.states[fromstate]["exit"])) {
    self[[level.javelin.states[fromstate]["exit"]]]();
  }

  self.javelin.state = statename;

  if(isDefined(level.javelin.states[statename]["enter"])) {
    self[[level.javelin.states[statename]["enter"]]](fromstate);
  }

  self.javelin.queuedstate = undefined;
}

function javelin_shouldjavelinthink() {
  return !emp_debuff::is_empd();
}

function javelin_think() {
  self endon(#"death_or_disconnect");
  self endon(#"faux_spawn");
  self endon(#"weapon_change");
  self notify(#"hash_5d3f4897243f627f");
  self endon(#"hash_5d3f4897243f627f");
  javelin_reset();
  javelin_enterstate("off");
  thread function_bfd375d331f0b81c();
  thread function_a3233a51e0fd6405();
  var_47f4d9ebd1e5cd8e = 0;

  while(true) {
    if(self.javelin.stopthinking) {
      javelin_enterstate("off");
      return;
    }

    blockthink = !javelin_shouldjavelinthink();

    if(blockthink) {
      if(!var_47f4d9ebd1e5cd8e) {
        var_47f4d9ebd1e5cd8e = 1;
        javelin_enterstate("off");
      }
    } else {
      var_47f4d9ebd1e5cd8e = 0;
      javelin_preupdate();
      queuedstate = javelin_getqueuedstate();

      if(isDefined(queuedstate)) {
        javelin_enterstate(queuedstate);
      }

      self[[level.javelin.states[self.javelin.state]["update"]]]();
    }

    wait 0.05;
  }
}

function javelin_scanforvehicletarget() {
  targets = weapons::lockonlaunchers_gettargetarray();
  var_88d32cd3e0617979 = getdvarint(@ "hash_eb7d16d9fa10a208", 625000000);

  if(targets.size != 0) {
    var_e1c18214523cd849 = [];

    foreach(target in targets) {
      if(!isDefined(target)) {
        continue;
      }

      insidereticle = self worldpointinreticle_rect(target.origin, 35, 120, 80);

      if(insidereticle && distancesquared(target.origin, self.origin) <= var_88d32cd3e0617979) {
        var_e1c18214523cd849[var_e1c18214523cd849.size] = target;
      }
    }

    if(var_e1c18214523cd849.size != 0) {
      sortedtargets = sortbydistance(var_e1c18214523cd849, self.origin);

      foreach(target in sortedtargets) {
        if(javelin_vehiclelocksighttest(target)) {
          return target;
        }
      }
    }
  }
}

function javelin_vehiclelocksighttest(target) {
  eyepos = self getEye();

  if(!isent(target)) {
    contents = physics_createcontents(["physicscontents_glass", "physicscontents_water", "physicscontents_item", "physicscontents_playernosight"]);
    ignorearr = [self];
    castresults = physics_raycast(eyepos, target.origin, contents, ignorearr, 0, "physicsquery_closest", 1);

    if(!isDefined(castresults) || castresults.size == 0) {
      return true;
    }

    return false;
  }

  center = target getpointinbounds(0, 0, 1);
  passed = sighttracepassed(eyepos, center, 0, target);

  function_dd9c145af9b4dbd4(eyepos, center, passed);

  if(passed) {
    return true;
  }

  front = target getpointinbounds(1, 0, 0);
  passed = sighttracepassed(eyepos, front, 0, target);

  function_dd9c145af9b4dbd4(eyepos, front, passed);

  if(passed) {
    return true;
  }

  back = target getpointinbounds(-1, 0, 0);
  passed = sighttracepassed(eyepos, back, 0, target);

  function_dd9c145af9b4dbd4(eyepos, back, passed);

  if(passed) {
    return true;
  }

  return false;
}

function javelin_getvehicleoffset(vehicletarget) {
  offset = (0, 0, 0);

  if(!isDefined(vehicletarget)) {
    return offset;
  }

  if(entity::ischoppergunner(vehicletarget)) {
    offset = (0, 0, -50);
  } else if(entity::issupporthelo(vehicletarget)) {
    offset = (0, 0, -100);
  } else if(entity::isgunship(vehicletarget)) {
    offset = (0, 0, 50);
  } else if(entity::isclusterstrike(vehicletarget)) {
    offset = (0, 0, 40);
  } else if(entity::isradardrone(vehicletarget)) {
    offset = (0, 0, 10);
  } else if(entity::isassaultdrone(vehicletarget)) {
    offset = (0, 0, 10);
  } else if(entity::isscramblerdrone(vehicletarget)) {
    offset = (0, 0, 10);
  } else if(entity::isradarhelicopter(vehicletarget)) {
    offset = (0, 0, -30);
  } else if(isDefined(vehicletarget vehicle::get_ref()) && vehicletarget vehicle::get_ref() == "loot_chopper") {
    offset = (0, 0, -100);
  }

  return offset;
}

function javelin_softsighttest(targetent) {
  if(javelin_vehiclelocksighttest(targetent)) {
    self.javelin.lostsightlinetime = 0;
    return true;
  }

  if(self.javelin.lostsightlinetime == 0) {
    self.javelin.lostsightlinetime = gettime();
  }

  timepassed = gettime() - self.javelin.lostsightlinetime;

  if(timepassed >= 500) {
    return false;
  }

  return true;
}

function javelin_hidenormalhud(enable) {
  if(!isDefined(self)) {
    return;
  }

  if(enable) {
    self setclientomnvar("ui_javelin_view", 1);

    if(getdvarint(@ "missiledebugtext") == 1) {
      self setclientomnvar("<dev string:xad>", 0);
    }

    return;
  }

  self setclientomnvar("ui_javelin_view", 0);
}

function javelin_setuistate(state) {
  self setclientomnvar("ui_javelin_state", state);

  if(getdvarint(@ "missiledebugtext") == 1) {
    if(state == 0) {
      iprintlnbold("<dev string:xbd>");
      return;
    }

    if(state == 1) {
      iprintlnbold("<dev string:xcc>");
      return;
    }

    if(state == 2) {
      iprintlnbold("<dev string:xe0>");
      return;
    }

    if(state == 3) {
      iprintlnbold("<dev string:xf0>");
      return;
    }

    if(state == 4) {
      iprintlnbold("<dev string:x100>");
    }
  }

}

function marklocation(markpos) {
  if(!isDefined(markpos.owner)) {
    markpos.owner = self;
  }

  if(markpos.model == "tag_origin") {
    markpos show();
  }

  var_f06a0a0b3f4d46b9 = targetmarkergroups::targetmarkergroup_on(%"javelincrosshair", self, markpos, self);
  self.javelinlocationtargeted = 1;
  thread watchtargetmarkerentstatus(markpos, var_f06a0a0b3f4d46b9, 1);
}

function watchtargetmarkerentstatus(var_74edcdf8b319dfa4, targetmarkergroup, istag) {
  level endon(#"game_ended");

  while(isDefined(self.javelin.target) && self.javelin.state != "off") {
    waitframe();
  }

  if(isDefined(targetmarkergroup)) {
    targetmarkergroups::targetmarkergroup_off(targetmarkergroup);
  }

  self.javelinlocationtargeted = undefined;
}

function javelin_debugtext(text) {
  if(getdvarint(@ "missiledebugtext") == 1) {
    iprintln(text);
  }
}

function function_c42e09ce8592aa74(point, color) {
  line(point + (10, 0, 0), point - (10, 0, 0), color);
  line(point + (0, 10, 0), point - (0, 10, 0), color);
  line(point + (0, 0, 10), point - (0, 0, 10), color);
}

function function_dd9c145af9b4dbd4(start, end, passed) {
  if(getDvar(@ "missiledebugdraw") != "<dev string:x4f>") {
    return;
  }

  if(passed) {
    color = (0.3, 1, 0.3);
  } else {
    color = (1, 0.2, 0.2);
  }

  my_offset = (0, 0, 5);
  line(start + my_offset, end, color);
}

function javelin_forceclear() {
  javelin_hidenormalhud(0);
  javelin_setuistate(0);

  if(isDefined(self.javelin)) {
    if(isDefined(self.javelin.target)) {
      weapon_utility::removelockedon(self.javelin.target, self);
      self weaponlockfree();
      self.javelin.target = undefined;
    }

    if(isDefined(self.javelin.groundlockonent)) {
      self.javelin.groundlockonent ent_manager::deregisterspawn();
      self.javelin.groundlockonent delete();
      self.javelin.groundlockonent = undefined;
    }
  }

  self notify(#"stop_lockon_sound");

  if(soundexists("javelin_clu_lock")) {
    self stoplocalsound("javelin_clu_lock");
  }
}

function private function_1c773c89f3a7aacf(target) {
  self endon(#"death_or_disconnect");
  self waittill(#"missile_fire", missile, weapon);
  wait 1.4;
  var_5b7481443927b56d = function_819467f103f41e74(missile);
  var_f252dd61b118d295 = [];
  var_7470cc6f77e43d3f = makeweapon(%"hash_17c500d3d25887ed");

  if(!missile) {
    return;
  }

  spawnorigin = missile.origin;
  missile notify(#"explode");
  missile delete();
  spawnorigin += var_5b7481443927b56d * 0.5;

  for(i = 0; i < 3; i++) {
    spawnloc = spawnorigin + utility::randomonunitsphere() * 50;
    var_f252dd61b118d295[i] = namespace_9d8e359c3b1041e5::magicbulletsharedfunc(var_7470cc6f77e43d3f, spawnloc, function_6ce6a8d71fd1202c(spawnloc, vectorNormalize(var_5b7481443927b56d), 45));
  }

  foreach(child in var_f252dd61b118d295) {
    wait randomfloat(0.2);
    child missile_settargetEnt(target);
  }

  wait 10;
  target delete();
}

function private function_819467f103f41e74(missile) {
  from = missile.origin;
  wait 0.1;
  to = missile.origin;
  return (to - from) / 0.1;
}

function private function_6ce6a8d71fd1202c(spawnloc, dir, angle) {
  a = abs(dir[2]) < 1 ? (0, 0, 1) : (0, 1, 0);
  u = vectorNormalize(vectorcross(a, dir));
  v = vectorcross(dir, u);
  var_c1efce0a183025c7 = cos(angle);
  z = lerp(var_c1efce0a183025c7, 1, randomfloat(1));
  phi = 360 * randomfloat(1);
  r = sqrt(max(0, 1 - z * z));
  x = r * cos(phi);
  y = r * sin(phi);
  newdir = x * u + y * v + z * dir;

  level thread debug_utility::drawline(spawnloc, spawnloc + newdir * 1000, 10, (1, 1, 0));

  return spawnloc + newdir * 1000;
}