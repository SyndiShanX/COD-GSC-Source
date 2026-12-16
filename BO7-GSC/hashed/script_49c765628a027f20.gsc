/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_49c765628a027f20.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using scripts\mp\killstreaks\chopper_support.gsc;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_tracking;
#using scripts\mp\gametypes\br_gametype_dmz;
#using scripts\mp\mp_agent_damage;
#using scripts\mp\outofbounds;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\supers;
#using scripts\mp\utility\player;
#using scripts\mp\vehicles\damage;

#namespace namespace_7161222aac9ca916;

function function_99bd6dec05f43457(pos, vehicle, model, var_ae630d36801c220a, name, var_ec517b09275f391, var_330cc8c49ebc685a, speed, accel) {
  if(!self.var_8c78435105a9f582) {
    startingposition = pos;
    startingposition = chopper_support::getpathstart(pos);
    startingposition = utility::drop_to_ground(startingposition);
    startingposition += (0, 0, function_8910c2ed5165b312());
    startingposition = function_be4318402c9c1594(startingposition);
  }

  if(!isDefined(startingposition)) {
    startingposition = pos;
  }

  startingangles = vectortoangles(var_ae630d36801c220a.origin - startingposition);
  startingposition += anglesToForward(startingangles) * 10;
  chopper = spawnVehicle(model, "dmz_ai_chopper", vehicle, startingposition, startingangles);

  if(!isDefined(chopper)) {
    return;
  }

  chopper.speed = speed ?? 60;
  chopper.originalspeed = chopper.speed;
  chopper.accel = accel ?? 50;
  chopper.originalaccel = chopper.accel;
  chopper.lifetime = 9999;
  chopper.team = "team_hundred_ninety";
  chopper.angles = startingangles;
  chopper.flaresreservecount = 2;
  chopper.pathstart = startingposition;
  chopper.pathgoal = var_ae630d36801c220a.origin;
  chopper.currentaction = "patrol";
  chopper.currenttarget = undefined;
  chopper.heightoffset = (0, 0, 1500);
  chopper.ignoreengagedist = getdvarint(@ "hash_db1f71003929b40e", 1) == 1;
  chopper.fpatrol = 1;
  chopper.handleeventcallback = &function_f0595c5a54f75fd4;
  chopper setmaxpitchroll(15, 15);
  chopper vehicle_setspeed(chopper.speed, chopper.accel);
  chopper sethoverparams(50, 5, 2.5);
  chopper setturningability(0.5);
  chopper setyawspeed(100, 25, 25, 0.1);
  chopper setCanDamage(1);
  chopper setneargoalnotifydist(768);
  chopper setvehicleteam(chopper.team);
  chopper.ignorelist = [chopper];
  chopper.stage3accradius = undefined;
  chopper.crashoffset = chopper.heightoffset[2] - 250;
  chopper.currenthealth = getdvarint(@ "hash_1aa7b5e371cd7fe5", level.var_adaaa86b7b5a18b6);
  chopper.health = getdvarint(@ "hash_1aa7b5e371cd7fe5", level.var_adaaa86b7b5a18b6);
  chopper.maxhealth = getdvarint(@ "hash_1aa7b5e371cd7fe5", level.var_adaaa86b7b5a18b6);
  chopper.damagestate = 0;
  chopper sentientpoolmanager::registersentient("Level_Vehicle", chopper.team);
  chopper.threatlist = [];
  chopper.patrolwaittime = 0;
  chopper.var_6fee42a3380d1319 = 6;
  chopper.currentstate = "patrol";
  chopper.var_8e260af4c760d45c = var_ae630d36801c220a;
  chopper.funcs["patrol"] = &chopper_patrol;
  chopper.funcs["idle"] = &chopper_idle;
  chopper.funcs["attack"] = &chopper_attack;

  if(var_ec517b09275f391) {
    chopper.funcs["patrol"] = var_ec517b09275f391;
  }

  chopper thread chopper_think();

  if(var_330cc8c49ebc685a) {
    chopper thread[[var_330cc8c49ebc685a]]();
  } else {
    chopper thread function_aae5c9b932a13dab();
  }

  chopper thread function_9106137eab34ff48();
  chopper vehicleshowonminimap(0);
  chopper.vehiclename = name;
  damage::set_post_mod_damage_callback(chopper vehicle::get_ref(), &chopper_postmodifydamage);
  damage::set_death_callback(chopper vehicle::get_ref(), &chopper_handledeathdamage);

  if(utility::issharedfuncdefined(#"flares", #"hash_c8c23ade5da7f4bb")) {
    chopper thread[[utility::getsharedfunc(#"flares", #"hash_c8c23ade5da7f4bb")]](&chopper_support::choppersupport_handlemissiledetection);
  }

  chopper thread function_bec3ea3b8a70e2c1();

  return chopper;
}

function function_f0595c5a54f75fd4(vehicle) {
  driver = vehicle_occupancy::get_driver(vehicle);

  if(isDefined(driver)) {
    function_c585f17cc1fba955(driver, 500, 1);

    if(self.currentstate != "attack") {
      function_5593697f8fdd7ac6("idle");
    }
  }
}

function function_bfaacd2d206fbda3(value) {
  self.var_60c99a09945a608e = value;
}

function function_bcc82514dd1dd6ff() {
  return self.var_60c99a09945a608e;
}

function chopper_postmodifydamage(data) {
  immune = function_bcc82514dd1dd6ff();

  if(immune) {
    data.damage = 0;
  }

  if(isDefined(self.postmodifydamage)) {
    self thread[[self.postmodifydamage]](data);
  }

  if(isPlayer(data.attacker)) {
    function_c585f17cc1fba955(data.attacker, data.damage, 1);

    if(self.currentstate != "attack" && !self.var_9bd743060e96497e) {
      function_5593697f8fdd7ac6("idle");
    }
  }

  if(data.attacker && isPlayer(data.attacker)) {
    if(immune) {
      mp_agent_damage::function_eb8ba16055d6da7c(data.attacker, self, "tag_origin", undefined, undefined, 0, data.point, 1, undefined, undefined, undefined, undefined);
    } else if(function_95411c97fcf77b79()) {
      mp_agent_damage::function_eb8ba16055d6da7c(data.attacker, self, data.hitloc, data.meansofdeath, data.objweapon, int(data.damage), data.point, 0, undefined, 0, 0);
    }
  }

  chopper_support::function_f2cab866c4cfacf4(data);
  return true;
}

function chopper_think() {
  self endon(#"death");
  self endon(#"explode");
  self endon(#"leaving");

  if(getdvarint(@ "hash_9bff76a6ceff93d3", 0)) {
    thread function_860a6983b648afb5();
  }

  while(true) {
    if(isDefined(self.funcs[self.currentstate])) {
      [[self.funcs[self.currentstate]]]();
    }

    waitframe();
  }
}

function private function_860a6983b648afb5() {
  self endon(#"death");
  self endon(#"explode");
  self endon(#"leaving");
  level endon(#"game_ended");

  while(true) {
    if(self.currentstate) {
      print3d(self.origin + (0, 0, 10), self.currentstate, (1, 1, 1), 1, 20, 1, 1);
    }

    waitframe();
  }
}

function chopper_handledeathdamage(data) {
  chopper_support::choppersupport_handledeathdamage(data);
  self notify(#"death");
  return true;
}

function function_aae5c9b932a13dab() {
  self endon(#"death");
  self endon(#"leaving");

  while(true) {
    players = function_553324034f30c65b();

    foreach(player in players) {
      function_c585f17cc1fba955(player, 10);
    }

    wait 10;
  }
}

function chopper_patrol() {
  self endon(#"death");
  self endon(#"state_change");
  self clearlookatent();
  self setneargoalnotifydist(300);

  if(!self.fpatrol) {
    self vehicle_setspeed(20, 20);
  }

  self.fpatrol = 0;

  if(!isDefined(self.next_target)) {
    self.next_target = self.var_8e260af4c760d45c;
  }

  chopper_movetolocation(self.next_target, self.patrolwaittime > 0, (0, 0, 0));

  if(self.next_target.target) {
    self.next_target = utility::getStruct(self.next_target.target, "targetname");
  } else {
    self.next_target = undefined;
  }

  wait self.patrolwaittime;
  self vehicle_setspeed(self.originalspeed, self.originalaccel);
  self.currentstate = "idle";
}

function function_5593697f8fdd7ac6(state) {
  self.currentstate = state;
  self vehicle_setspeed(self.originalspeed, self.originalaccel);
  self notify(#"state_change");
}

function chopper_idle() {
  self endon(#"death");
  self endon(#"state_change");

  if(self.var_739dc5b5cc2a65e9) {
    return;
  }

  target = function_a9d1a5abfbc6a6fa();

  if(isDefined(target)) {
    self.currenttarget = target;
    self.currentstate = "attack";
    return;
  }

  self.currentstate = "patrol";
}

function chopper_attack() {
  self endon(#"death");
  self endon(#"state_change");
  self.fpatrol = 1;

  if(!function_46e55b7fc7a1f265()) {
    function_5593697f8fdd7ac6("patrol");
    return;
  }

  if(!self.var_e3dbb0a02ec8a8fe) {
    self.var_e3dbb0a02ec8a8fe = 1;
    thread function_d84fd72f33c51981();
  }

  if(isDefined(self.attackfunc)) {
    self[[self.attackfunc]](self.threatlist[self.currenttarget].player);
    return;
  }

  self.currentstate = "patrol";
}

function function_c585f17cc1fba955(player, value, ignoredist) {
  if(!(isDefined(player) && isDefined(player.guid))) {
    return;
  }

  if(!isDefined(self.threatlist[player.guid])) {
    self.threatlist[player.guid] = spawnStruct();
    self.threatlist[player.guid].player = player;
    self.threatlist[player.guid].threat = 0;
    self.threatlist[player.guid].ignoredist = 0;
  }

  if(ignoredist) {
    self.threatlist[player.guid].ignoredist = ignoredist;
  }

  if(!(isDefined(self.var_914f224900f864e8) && isDefined(self.var_dffce5f0eeb96ff0))) {
    self.var_914f224900f864e8 = player.guid;
    self.var_dffce5f0eeb96ff0 = player.guid;
  } else if(!isDefined(self.threatlist[player.guid].up) && !isDefined(self.threatlist[player.guid].down) && self.var_dffce5f0eeb96ff0 != player.guid) {
    self.threatlist[self.var_914f224900f864e8].down = player.guid;
    self.threatlist[player.guid].up = self.var_914f224900f864e8;
    self.var_914f224900f864e8 = player.guid;
  }

  self.threatlist[player.guid].threat += value;

  if(value > 0) {
    if(self.var_dffce5f0eeb96ff0 == player.guid) {
      return;
    }

    checkid = self.threatlist[player.guid].up;
    checkedids = [];

    while(self.threatlist[checkid].threat < self.threatlist[player.guid].threat) {
      if(arraycontains(checkedids, checkid)) {
        self.threatlist = [];
        self.var_dffce5f0eeb96ff0 = undefined;
        self.var_914f224900f864e8 = undefined;
        return;
      }

      checkedids[checkedids.size] = checkid;
      checkid = self.threatlist[checkid].up;
    }

    if(checkid != self.threatlist[player.guid].up) {
      function_b461f760b09b955b(player.guid);
      function_af845f9b5f99770a(player.guid, checkid);
    }

    return;
  }

  if(self.threatlist[player.guid].threat <= 0) {
    function_b461f760b09b955b(player.guid);
    return;
  }

  if(self.var_914f224900f864e8 == player.guid) {
    return;
  }

  checkid = self.threatlist[player.guid].down;
  checkedids = [];

  while(self.threatlist[checkid].threat > self.threatlist[player.guid].threat) {
    if(arraycontains(checkedids, checkid)) {
      self.threatlist = [];
      self.var_dffce5f0eeb96ff0 = undefined;
      self.var_914f224900f864e8 = undefined;
      return;
    }

    checkedids[checkedids.size] = checkid;
    checkid = self.threatlist[checkid].down;
  }

  if(checkid != self.threatlist[player.guid].down) {
    function_b461f760b09b955b(player.guid);
    function_af845f9b5f99770a(player.guid, self.threatlist[checkid].up);
  }
}

function function_d3d7a122e05f263a(player) {
  function_b461f760b09b955b(player.guid);

  if(self.currenttarget == player.guid) {
    self.currenttarget = undefined;
  }
}

function function_b461f760b09b955b(guid) {
  if(self.var_dffce5f0eeb96ff0 == guid && self.var_914f224900f864e8 == guid) {
    self.var_dffce5f0eeb96ff0 = undefined;
    self.var_914f224900f864e8 = undefined;
    return;
  }

  if(isDefined(self.threatlist[guid].down)) {
    if(!isDefined(self.threatlist[guid].up)) {
      self.var_dffce5f0eeb96ff0 = self.threatlist[guid].down;
    }

    self.threatlist[self.threatlist[guid].down].up = self.threatlist[guid].up;
  }

  if(isDefined(self.threatlist[guid].up)) {
    if(!isDefined(self.threatlist[guid].down)) {
      self.var_914f224900f864e8 = self.threatlist[guid].up;
    }

    self.threatlist[self.threatlist[guid].up].down = self.threatlist[guid].down;
  }
}

function function_af845f9b5f99770a(guid, guidbefore) {
  if(!isDefined(guidbefore)) {
    self.threatlist[self.var_dffce5f0eeb96ff0].up = guid;
    self.threatlist[guid].down = self.var_dffce5f0eeb96ff0;
    self.threatlist[guid].up = undefined;
    self.var_dffce5f0eeb96ff0 = guid;
    return;
  }

  if(isDefined(self.threatlist[guidbefore].down)) {
    self.threatlist[self.threatlist[guidbefore].down].up = guid;
  }

  self.threatlist[guid].down = self.threatlist[guidbefore].down;
  self.threatlist[guidbefore].down = guid;
  self.threatlist[guid].up = guidbefore;

  if(!isDefined(self.threatlist[guid].down)) {
    self.var_914f224900f864e8 = guid;
  }
}

function function_1a3a98ddf3586916() {
  while(true) {
    foreach(agent in level.agentarray) {
      if(!isDefined(agent.guid)) {
        continue;
      }

      if(utility::percent_chance(50)) {
        function_c585f17cc1fba955(agent, randomint(400));
      }
    }

    wait 1;
  }
}

function function_bec3ea3b8a70e2c1() {
  while(true) {
    if(getdvarint(@ "hash_9fea139a8dd1eaae", 0) == 1) {
      self notify(#"death");
      choppersupport_crash(100, level.players[0].origin);
      setDvar(@ "hash_9fea139a8dd1eaae", 0);
    }

    wait 1;
  }
}

function function_a9d1a5abfbc6a6fa() {
  checkedids = [];

  for(checktargetid = self.var_dffce5f0eeb96ff0; isDefined(checktargetid) && isDefined(self.threatlist[checktargetid]); checktargetid = self.threatlist[checktargetid].down) {
    if(arraycontains(checkedids, checktargetid)) {
      self.threatlist = [];
      self.var_dffce5f0eeb96ff0 = undefined;
      self.var_914f224900f864e8 = undefined;
      return;
    }

    checkedids[checkedids.size] = checktargetid;
    threatinfo = self.threatlist[checktargetid];

    if(function_9f1d8b27372c42f5(threatinfo)) {
      canseetarget = chopper_canseetarget(threatinfo.player);

      if(canseetarget) {
        return checktargetid;
      }
    }
  }
}

function chopper_canseetarget(targetplayer, overridetestpoint, var_66ede5a42be94f53, var_f43c352f1d3b500) {
  if(self.var_4dd1731c54a1396b) {
    return true;
  }

  if(!targetplayer) {
    return false;
  }

  threatinfo = self.threatlist[targetplayer.guid];

  if(targetplayer.notarget) {
    return false;
  }

  if(var_66ede5a42be94f53) {
    if(threatinfo && threatinfo.lastseentime) {
      if(!isDefined(var_f43c352f1d3b500)) {
        var_f43c352f1d3b500 = 4000;
      }

      if(gettime() - threatinfo.lastseentime <= var_f43c352f1d3b500) {
        return true;
      }
    }
  }

  contentsoverride = trace::create_contents(0, 1, 0, 1, 0, 0, 0, 1, 1, 0);
  ignorelist = [self];

  if(isDefined(targetplayer.externalvehicle)) {
    ignorelist[ignorelist.size] = targetplayer.externalvehicle;

    if(isDefined(targetplayer.externalvehicle.turrets)) {
      ignorelist = arraycombine(ignorelist, targetplayer.externalvehicle.turrets);
    }
  }

  linkedchildren = self getlinkedchildren();

  if(isDefined(linkedchildren)) {
    foreach(child in linkedchildren) {
      ignorelist[ignorelist.size] = child;
    }
  }

  if(isDefined(targetplayer.vehicle)) {
    ignorelist[ignorelist.size] = targetplayer.vehicle;
  }

  endpoint = targetplayer tagexists("j_head") ? targetplayer gettagorigin("j_head") : targetplayer.origin;

  if(trace::ray_trace_passed(overridetestpoint ?? self.origin, endpoint, ignorelist, contentsoverride)) {
    threatinfo.lastseentime = gettime();
    return true;
  }

  return false;
}

function function_d84fd72f33c51981() {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"state_change");
  level endon(#"game_ended");
  var_66a17286852a78c8 = 9999;
  var_55bb58fa5bfa23d5 = [];

  while(true) {
    wait 1;
    var_66a17286852a78c8 += 1;

    if(self.strafing) {
      continue;
    }

    if(!isDefined(self.currenttarget) || !isDefined(self.threatlist[self.currenttarget])) {
      continue;
    }

    if(var_66a17286852a78c8 < 6 || var_66a17286852a78c8 < 8) {
      continue;
    }

    var_7cbcc610f8cc3ea7 = [];
    checked = [];

    for(guid = self.var_dffce5f0eeb96ff0; isDefined(guid) && isDefined(self.threatlist[guid]); guid = self.threatlist[guid].down) {
      if(arraycontains(checked, guid)) {
        break;
      }

      checked[checked.size] = guid;
      var_7cbcc610f8cc3ea7[var_7cbcc610f8cc3ea7.size] = guid;
    }

    if(var_7cbcc610f8cc3ea7.size <= 1) {
      continue;
    }

    candidates = [];

    foreach(candidate in var_7cbcc610f8cc3ea7) {
      if(candidate == self.currenttarget) {
        continue;
      }

      info = self.threatlist[candidate];

      if(!function_9f1d8b27372c42f5(info)) {
        continue;
      }

      if(arraycontains(var_55bb58fa5bfa23d5, candidate)) {
        info.threat *= 0.6;
      }

      if(chopper_canseetarget(info.player, undefined, 1, undefined)) {
        candidates[candidates.size] = candidate;
      }
    }

    if(candidates.size <= 0) {
      continue;
    }

    var_d5adfa65163ec261 = function_69dd9fd0e76128af(candidates);
    var_9eaf87c1f2fc496e = self.currenttarget;
    self.currenttarget = var_d5adfa65163ec261;
    var_55bb58fa5bfa23d5[var_55bb58fa5bfa23d5.size] = var_9eaf87c1f2fc496e;

    if(var_55bb58fa5bfa23d5.size > 2) {
      var_55bb58fa5bfa23d5 = arrayremove(var_55bb58fa5bfa23d5, var_55bb58fa5bfa23d5[0]);
    }

    var_66a17286852a78c8 = 0;
  }
}

function function_69dd9fd0e76128af(candidates) {
  total = 0;

  foreach(guid in candidates) {
    total += max(1, self.threatlist[guid].threat);
  }

  roll = randomfloatrange(1, total + 1);
  accum = 0;

  foreach(guid in candidates) {
    accum += max(1, self.threatlist[guid].threat);

    if(roll <= accum) {
      return guid;
    }
  }

  return candidates[0];
}

function tracegroundpoint(x, y) {
  self endon(#"death");
  self endon(#"hash_d6128769f16bac7d");
  self endon(#"leaving");
  z = -99999;
  currz = self.origin[2] + 120;
  minz = level.averagealliesz;
  ignorelist = self.ignorelist ?? [self];

  if(isDefined(self.dropcrates)) {
    foreach(crate in self.dropcrates) {
      ignorelist[ignorelist.size] = crate;
    }
  }

  traceradius = 120;
  contentsoverride = trace::create_contents(0, 1, 0, 0, 0, 0, 0, 0, 0);
  trc = trace::sphere_trace((x, y, currz), (x, y, z), traceradius, ignorelist, contentsoverride, 1);

  if(trc["position"][2] < minz) {
    hightrace = minz;
  } else {
    hightrace = trc["position"][2];
  }

  return hightrace;
}

function getcorrectheight(x, y, rand) {
  offgroundheight = self.heightoffset[2];
  groundheight = tracegroundpoint(x, y);
  trueheight = groundheight + offgroundheight;
  trueheight += randomint(rand);
  return trueheight;
}

function function_d8d365ee7036c02d(target, dist, checks, startrot) {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"state_change");

  if(!isDefined(startrot)) {
    startrot = 0;
  }

  toheli = self.origin - target.origin;
  toheli = vectorNormalize((toheli[0], toheli[1], 0)) * dist;
  rot = startrot;

  while(rot < startrot + 360) {
    testpos = rotatevector(toheli, (0, rot, 0));
    testpos += target.origin + self.heightoffset;

    if(outofbounds::ispointinoutofbounds(testpos)) {} else {
      contentsoverride = trace::create_contents(0, 1, 0, 1, 0, 0, 0, 1, 1);
      canseetarget = chopper_canseetarget(target, testpos);

      if(canseetarget) {
        self setlookatent(target);
        chopper_movetolocation(testpos, 1);
        return true;
      }
    }

    rot += 360 / checks;
  }

  return false;
}

function function_b7c8e62904e632c(target, dist, checks, startrot, overrideheight, var_86477c055566a85, var_2156f7dfa224de7f) {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"state_change");

  if(function_15ef53278f060bfe(target)) {
    return false;
  }

  toheli = self.origin - target.origin;
  toheli = vectorNormalize((toheli[0], toheli[1], 0)) * dist;

  if(!isDefined(var_86477c055566a85)) {
    var_86477c055566a85 = 2;
  }

  if(!isDefined(startrot)) {
    startrot = 0;
  }

  rot = startrot;

  while(rot < startrot + 360) {
    testdir = rotatevector(toheli, (0, rot, 0));
    testpos = testdir + target.origin + (isDefined(overrideheight) ? (0, 0, overrideheight) : self.heightoffset);
    contentsoverride = trace::create_contents(0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1);
    canseetarget = chopper_canseetarget(target);
    canpathforward = self.var_eaed425e2364940c || trace::ray_trace_passed(testpos, testpos - testdir * var_86477c055566a85, self.ignorelist, contentsoverride);

    if(canseetarget && canpathforward) {
      startpos = testpos;
      endpos = startpos - testdir * var_86477c055566a85;

      if(getdvarint(@ "hash_9bff76a6ceff93d3", 0)) {
        sphere(startpos, 50, (1, 1, 1), 1, 200);
        sphere(endpos, 50, (0, 1, 0), 1, 200);
        line(startpos, endpos, (1, 1, 1), 1, 1, 200);
      }

      self notify(#"hash_1594931fcf4c515d");
      self.strafing = 1;
      chopper_movetolocation(startpos, 1, (0, 0, 0), 1);
      self vehicle_setspeed(self.originalspeed * 2, self.accel);
      wait 1.5;
      self clearlookatent();
      self notify(#"strafe_start");

      if(self.var_13ef9da9892328b7) {
        self thread[[self.var_13ef9da9892328b7]](target);
      }

      chopper_movetolocation(endpos, !isDefined(var_2156f7dfa224de7f), undefined, 1);
      self notify(#"hash_a21da07fb29772b0");
      self vehicle_setspeed(self.originalspeed, self.accel);
      self.strafing = 0;
      return true;
    } else {
      if(getdvarint(@ "hash_9bff76a6ceff93d3", 0)) {
        sphere(testpos, 50, (1, 0, 0), 1, 200);
      }
    }

    rot += 360 / checks;
  }

  return false;
}

function function_15ef53278f060bfe(target) {
  return !isDefined(target) || !player::isreallyalive(target) || target supers_mp::function_60dbd7e2f1b02c22() || target.notarget;
}

function chopper_movetolocation(target, forcestopatgoal, forceheight, var_e8b80f0fc30f320c, desiredyaw) {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  self endon(#"state_change");
  newpos = undefined;
  var_86df004d2aa1e17b = undefined;
  unload = 0;
  var_e16e53b6a3b7749d = 0;
  var_5bdcdba698716361 = 0;
  goalyaw = desiredyaw;
  yaw = 0;
  testtarget = target;

  if(!isvector(target)) {
    testtarget = target.origin;
    goalyaw = target.script_goalyaw;
    var_86df004d2aa1e17b = target.script_anglevehicle;
    var_e16e53b6a3b7749d = isDefined(target.script_flag_wait);
    var_5bdcdba698716361 = isDefined(target.target);

    if(target.script_unload) {
      unload = target.script_unload;
    }

    if(isDefined(target.var_3a96266a5ecb8629)) {
      yaw = target.var_3a96266a5ecb8629;
    }
  }

  ignorelist = arraycopy(self.ignorelist);
  linkedchildren = self getlinkedchildren();

  if(isDefined(linkedchildren)) {
    foreach(child in linkedchildren) {
      ignorelist[ignorelist.size] = child;
    }
  }

  if(self.var_fa73f24b92eb3e10) {
    testtarget = [[self.var_fa73f24b92eb3e10]](testtarget);
  } else {
    testtarget = function_8148f8acfcef5b01(testtarget);
  }

  currentpos = self.origin;
  initialgoalpos = testtarget * (1, 1, 0) + (0, 0, self.origin[2]);
  obstructed = 0;
  xpos = testtarget[0];
  ypos = testtarget[1];

  if(var_e8b80f0fc30f320c) {
    var_4dc9a98b0aa99ec3 = 512;
    contentsoverride = trace::create_contents(0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1);
    obstructiontrace = trace::sphere_trace(currentpos, initialgoalpos, var_4dc9a98b0aa99ec3, ignorelist, contentsoverride);

    if(isDefined(obstructiontrace)) {
      if(obstructiontrace["hittype"] != "hittype_none") {
        xpos = obstructiontrace["shape_position"][0];
        ypos = obstructiontrace["shape_position"][1];
        obstructed = 1;

        if(getdvarint(@ "hash_9bff76a6ceff93d3", 0)) {
          sphere(obstructiontrace["<dev string:x24>"], var_4dc9a98b0aa99ec3, (1, 0, 0), 1, 200);
        }
      }
    }

    if(getdvarint(@ "hash_9bff76a6ceff93d3", 0)) {
      sphere(currentpos, var_4dc9a98b0aa99ec3, (1, 1, 1), 1, 200);
      sphere(initialgoalpos, var_4dc9a98b0aa99ec3, (0, 0, 1), 1, 200);
      line(currentpos, initialgoalpos, (1, 1, 1), 1, 1, 200);
    }
  }

  if(isDefined(forceheight)) {
    newpos = testtarget + forceheight;
  } else if(self.evasivemaneuvers) {
    newx = xpos + randomintrange(-500, 500);
    newy = ypos + randomintrange(-500, 500);
    properz = getcorrectheight(newx, newy, 350);
    newpos = (newx, newy, properz);
  } else {
    properz = getcorrectheight(xpos, ypos, 20);
    newpos = (xpos, ypos, properz);
  }

  stopatgoal = 0;

  if(forcestopatgoal && !obstructed) {
    stopatgoal = forcestopatgoal;
  }

  speed = undefined;

  if(!isvector(target) && target.speed) {
    speed = target.speed;
  }

  self vehicle_helisetai(newpos, speed, undefined, undefined, goalyaw, var_86df004d2aa1e17b, yaw, undefined, 0, stopatgoal, unload, var_e16e53b6a3b7749d, var_5bdcdba698716361);
  utility::waittill_any("near_goal", "begin_evasive_maneuvers");
}

function function_9f1d8b27372c42f5(targetinfo) {
  if(!isPlayer(targetinfo.player)) {
    return false;
  }

  extracheck = !isDefined(self.var_197abd6744fcd8bf) || self[[self.var_197abd6744fcd8bf]](targetinfo.player);
  extracheck &= targetinfo.ignoredist || player::isreallyalive(targetinfo.player) && function_e26d3a902c1fc7e3(targetinfo.player);
  extracheck &= !targetinfo.player supers_mp::function_60dbd7e2f1b02c22();
  targetinfo.ignoredist = 0;
  return !targetinfo.player.notarget && player::isreallyalive(targetinfo.player) && extracheck;
}

function function_9106137eab34ff48() {
  level endon(#"game_ended");
  self endon(#"choppersupport_gone");
  self endon(#"flyaway");
  owner = self.owner;
  self waittill(#"death");

  if(!isDefined(self)) {
    return;
  }

  if(utility::issharedfuncdefined(#"killstreak", #"iskillstreakweapon") && self.killedbyweapon) {
    if(![[utility::getsharedfunc(#"killstreak", #"iskillstreakweapon")]](self.killedbyweapon)) {
      choppersupport_crash(100);
    }
  }

  chopper_explode();
}

function chopper_explode() {
  self notify(#"explode");
  self notify(#"state_change");
  self radiusdamage(self.origin, 1000, 200, 200, self, "MOD_EXPLOSIVE", "chopper_support_turret_mp");
  self setscriptablepartstate("explode", "on", 0);

  if(isDefined(self.lootfunc)) {
    self[[self.lootfunc]](self.activityinstance.var_99cc94dcf7b36166, "activity_gunship_commmander");
  }

  wait 0.35;
  chopper_cleanup(1);
}

function choppersupport_crash(speed, var_865f8f844b0c099) {
  self endon(#"explode");
  self setscriptablepartstate("crash", "on", 0);

  if(isDefined(self.killcament)) {
    self.killcament unlink();
    self.killcament.origin = self.origin + (0, 0, 100);
  }

  self clearlookatent();
  self notify(#"crashing");
  self.iscrashing = 1;
  self vehicle_setspeed(speed, 20, 20);
  self setneargoalnotifydist(100);
  var_61f902b2dd6fc262 = chopper_findcrashposition(3500, 500, 1000);

  if(isDefined(var_865f8f844b0c099)) {
    var_61f902b2dd6fc262 = var_865f8f844b0c099;
  }

  if(!isDefined(var_61f902b2dd6fc262)) {
    return;
  }

  self setvehgoalpos(var_61f902b2dd6fc262, 0);
  thread chopper_spinout(speed);
  self vehicle_turnengineoff();
  utility::waittill_any_timeout(5, "collision", "near_goal");
}

function chopper_findcrashposition(crashdist, var_21829f1a765d61f3, var_21a5b51a7683da0d) {
  crashstart = self.origin;
  crashoffset = self.crashoffset;
  crashpos = undefined;
  jetforward = anglesToForward(self.angles);
  jetright = anglestoright(self.angles);
  crashend = crashstart + jetforward * crashdist - (0, 0, crashoffset);

  if(trace::ray_trace_passed(crashstart, crashend, self) && !outofbounds::ispointinoutofbounds(crashend)) {
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart - jetforward * crashdist - (0, 0, crashoffset);

  if(trace::ray_trace_passed(crashstart, crashend, self) && !outofbounds::ispointinoutofbounds(crashend)) {
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart + jetright * crashdist - (0, 0, crashoffset);

  if(trace::ray_trace_passed(crashstart, crashend, self) && !outofbounds::ispointinoutofbounds(crashend)) {
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart - jetright * crashdist - (0, 0, crashoffset);

  if(trace::ray_trace_passed(crashstart, crashend, self) && !outofbounds::ispointinoutofbounds(crashend)) {
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart + 0.707 * crashdist * (jetforward + jetright) - (0, 0, crashoffset);

  if(trace::ray_trace_passed(crashstart, crashend, self) && !outofbounds::ispointinoutofbounds(crashend)) {
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart + 0.707 * crashdist * (jetforward - jetright) - (0, 0, crashoffset);

  if(trace::ray_trace_passed(crashstart, crashend, self) && !outofbounds::ispointinoutofbounds(crashend)) {
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart + 0.707 * crashdist * (jetright - jetforward) - (0, 0, crashoffset);
  crashtrace = trace::ray_trace(crashstart, crashend, self);

  if(trace::ray_trace_passed(crashstart, crashend, self) && !outofbounds::ispointinoutofbounds(crashend)) {
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart + 0.707 * crashdist * (-1 * jetforward - jetright) - (0, 0, crashoffset);

  if(trace::ray_trace_passed(crashstart, crashend, self) && !outofbounds::ispointinoutofbounds(crashend)) {
    crashpos = crashend;
    return crashpos;
  }

  return crashpos;
}

function chopper_spinout(speed) {
  self endon(#"death");
  self setyawspeed(speed, 50, 50, 0.5);

  while(isDefined(self)) {
    self settargetyaw(self.angles[1] + speed * 0.4);
    wait 0.5;
  }
}

function chopper_splash(bossorigin, poiname) {
  if(level.var_1c413c0f520b77a1 < 0) {
    return;
  }

  if(level.var_1c413c0f520b77a1 > 0) {
    playerlist = [];

    foreach(player in level.players) {
      if(distance2dsquared(player.origin, bossorigin) < level.var_1c413c0f520b77a1) {
        playerlist[playerlist.size] = player;
      }
    }
  } else {
    playerlist = level.players;
  }

  br_gametype_dmz::showdmzsplash("dmz_boss_chopper_inbound", playerlist, poiname);
  overlord::playevent("boss_near", playerlist);
}

function chopper_cleanup(wasdestroyed) {
  if(isDefined(self.frontturret)) {
    self.frontturret setentityowner(undefined);
    self.frontturret.groundtargetent delete();
    self.frontturret delete();
  }

  if(isDefined(self.rearturret)) {
    self.rearturret setentityowner(undefined);
    self.rearturret.groundtargetent delete();
    self.rearturret delete();
  }

  vehicle_tracking::deregister_instance(self);
  vehicle_tracking::delete_vehicle(self);
}

function function_5a585a17c61e0e4d() {
  self endon(#"death");

  if(self.flyingaway) {
    return;
  }

  self.flyingaway = 1;
  function_5593697f8fdd7ac6("idle");
  self notify(#"leaving");
  waitframe();
  self clearturrettarget();
  self clearlookatent();
  self vehicle_setspeed(80, 25, 25);
  self setvehgoalpos(self.pathstart, 1);
  self waittill(#"near_goal");
  self notify(#"flyaway");
  waitframe();
  chopper_cleanup(0);
}

function function_8148f8acfcef5b01(var_34601fa29adc0f65) {
  if(!self.var_3574b7a060d661f5) {
    return var_34601fa29adc0f65;
  }

  chopperinstance = self.activityinstance;

  if(!chopperinstance || !chopperinstance.var_3574b7a060d661f5 || !chopperinstance.customsettings.var_35b35d059b17b988) {
    return var_34601fa29adc0f65;
  }

  var_2ce8baa3c076d66c = chopperinstance.var_2ce8baa3c076d66c;

  if(distance2dsquared(chopperinstance.spawnloc, var_34601fa29adc0f65) < var_2ce8baa3c076d66c) {
    return var_34601fa29adc0f65;
  }

  var_ec0430ac7f32cbf = var_34601fa29adc0f65 - chopperinstance.spawnloc;
  var_8c018271cdf7e08a = vectorNormalize(var_ec0430ac7f32cbf);
  newposition = chopperinstance.spawnloc + var_8c018271cdf7e08a * chopperinstance.tetherradius;
  return newposition;
}

function function_5834da79eb51fa88() {
  if(self && self.var_3574b7a060d661f5 && self.customsettings.var_ef819189ba3c6250) {
    return self.customsettings.var_ef819189ba3c6250;
  }

  return level.var_ef819189ba3c6250;
}

function function_e26d3a902c1fc7e3(player) {
  if(!player.origin) {
    return false;
  }

  if(self.var_3574b7a060d661f5) {
    chopperinstance = self.activityinstance;

    if(chopperinstance && chopperinstance.var_3574b7a060d661f5 && chopperinstance.customsettings.var_35b35d059b17b988) {
      if(distance2dsquared(chopperinstance.spawnloc, player.origin) < chopperinstance.var_2ce8baa3c076d66c) {
        return true;
      }
    }
  }

  if(distance2dsquared(self.origin, player.origin) < 36000000) {
    return true;
  }

  return false;
}

function function_553324034f30c65b() {
  if(self.var_3574b7a060d661f5) {
    chopperinstance = self.activityinstance;

    if(chopperinstance && chopperinstance.var_3574b7a060d661f5 && chopperinstance.customsettings.var_35b35d059b17b988) {
      warningradius = function_5834da79eb51fa88();
      return getplayersinradius(chopperinstance.spawnloc, warningradius);
    }
  }

  return getplayersinradius(self.origin, level.var_ef819189ba3c6250);
}

function function_46e55b7fc7a1f265() {
  if(self.var_270d17ea2e935e32) {
    return [[self.var_270d17ea2e935e32]]();
  }

  if(!self.currenttarget) {
    self.currenttarget = function_a9d1a5abfbc6a6fa();
  }

  if(self.currenttarget && self.threatlist[self.currenttarget]) {
    return self.threatlist[self.currenttarget].player;
  }
}

function function_8910c2ed5165b312() {
  if(self.var_3574b7a060d661f5 && self.customsettings.spawnheight) {
    return self.customsettings.spawnheight;
  }

  return level.var_be17f6f2696e1d1a;
}

function function_95411c97fcf77b79() {
  if(self.var_3574b7a060d661f5 && self.customsettings.var_99cc0ae0a9c90f54) {
    return self.customsettings.var_99cc0ae0a9c90f54;
  }

  return level.var_99cc0ae0a9c90f54;
}