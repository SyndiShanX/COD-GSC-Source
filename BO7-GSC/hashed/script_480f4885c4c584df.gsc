/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_480f4885c4c584df.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_33e3590e7eb028f3;
#using script_3c8ea7f78632414c;
#using script_785265c2027066bf;
#using script_7af4b8f37e520205;
#using script_7b1e082b2533e255;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_roads;
#using scripts\common\vehicle_tracking;
#using scripts\mp\damagefeedback;
#using scripts\mp\hostmigration;
#using scripts\mp\outofbounds;

#namespace namespace_e5f292390c7c3ad6;

function function_995a83bf25d44995(ref, super_name, bundle) {
  var_20996247cfcf0b62 = spawnStruct();
  var_20996247cfcf0b62.supername = super_name;
  var_20996247cfcf0b62.superbundle = bundle;
  var_20996247cfcf0b62.speed = bundle.var_cd4c82b3b10ba1f6 ?? 10;
  var_20996247cfcf0b62.accel = bundle.var_aa7f0d0f7ad45b65 ?? 30;
  var_20996247cfcf0b62.goal_radius = bundle.var_caf562c8eb9623ef ?? 300;
  var_20996247cfcf0b62.heightoffset = bundle.var_400cc1a4debaf73e ?? 30;
  var_20996247cfcf0b62.var_b66835a41e671b42 = bundle.var_4c0033ff1f819624 ?? 5.18;
  var_20996247cfcf0b62.var_4c6f08e5a3f24ed5 = bundle.var_1b3657b383814383 ?? 21.1;
  var_20996247cfcf0b62.var_37876852d7ff6f5f = bundle.var_6b0d31f9432fc4d ?? 3.84;
  var_20996247cfcf0b62.callbacks = [];
  var_b03acffd35fb1d7f = spawnStruct();
  var_b03acffd35fb1d7f.maxhealth = bundle.maxhealth ?? 10;
  var_b03acffd35fb1d7f.hitstokill = 1;
  var_b03acffd35fb1d7f.spawndist = 30;
  var_b03acffd35fb1d7f.vehicleinfo = bundle.var_d9a7a81faf90219;
  var_b03acffd35fb1d7f.modelbase = bundle.var_1703f90d7e184d88;
  var_b03acffd35fb1d7f.timeout = bundle.var_783db5101c19ba77 ?? 45;
  var_b03acffd35fb1d7f.premoddamagefunc = undefined;
  var_b03acffd35fb1d7f.postmoddamagefunc = &helper_drone::function_b6dec9528eb0126c;
  var_b03acffd35fb1d7f.targetname = ref;
  var_b03acffd35fb1d7f.var_17e473e12ced7138 = 1;
  var_b03acffd35fb1d7f.var_47cefc5b1c8b888f = physics_createcontents(["physicscontents_glass", "physicscontents_vehicleclip", "physicscontents_missileclip", "physicscontents_itemclip", "physicscontents_clipshot"]);
  level.var_fb2d88183a73cdbc[ref] = var_20996247cfcf0b62;
  level.helperdronesettings[ref] = var_b03acffd35fb1d7f;
}

function function_5c1dec5deefca293(ref, event, callback) {
  level.var_fb2d88183a73cdbc[ref].callbacks[event] = callback;
}

function function_fd568f1170ca636b() {
  self endon(#"hash_53104ce06d3b320f");
  utility::waittill_any_ents(level, "game_ended", self, "disconnect");
  vehicle_tracking::function_4f76f5b4541acef1(1);
}

function function_361319d3f2dbf376(var_b608e101c59bdee0, spawndata) {
  var_379d73ba7ebbf076 = level.helperdronesettings[var_b608e101c59bdee0.var_6d68f1fe783fada2];
  var_3508242ef0e23669 = level.var_fb2d88183a73cdbc[var_b608e101c59bdee0.var_6d68f1fe783fada2];

  if(var_379d73ba7ebbf076.var_5656d6269df25e83) {
    level thread debug_utility::drawsphere(spawndata.origin, 5, 30, (0, 1, 0));
  }

  spawndata.owner = self;
  spawndata.team = self.team;
  streakinfo = undefined;
  dronespeed = getdvarfloat(@ "hash_27414ffeb1f39e41", var_3508242ef0e23669.speed);
  droneaccel = getdvarfloat(@ "hash_45d02fb56e7f79b2", var_3508242ef0e23669.accel);
  height = var_3508242ef0e23669.heightoffset;
  speedmph = dronespeed;
  speedips = utility::mph_to_ips(speedmph);
  newvel = vectorNormalize(spawndata.velocity);
  coeff = clamp(length(spawndata.velocity), 0, speedips);
  coeff *= getdvarfloat(@ "hash_908b6d31ec13c71b", 1);
  newvel *= coeff;
  var_e5f292390c7c3ad6 = helper_drone::createhelperdrone(spawndata.origin, spawndata.angles, var_b608e101c59bdee0.var_6d68f1fe783fada2, streakinfo, 0, 0, newvel);
  var_e5f292390c7c3ad6.streakinfo = streakinfo;
  var_e5f292390c7c3ad6.owner.vehicle = undefined;
  var_e5f292390c7c3ad6.deathcallback = &function_2950a0430ac86172;
  var_e5f292390c7c3ad6.var_a94bc4d31cd64b2f = 1;
  var_b608e101c59bdee0.drone = var_e5f292390c7c3ad6;
  var_e5f292390c7c3ad6 sethoverparams(1, 5, 5);
  waitframe();
  var_e5f292390c7c3ad6.superref = level.var_fb2d88183a73cdbc[var_b608e101c59bdee0.var_6d68f1fe783fada2].supername;
  var_e5f292390c7c3ad6 addcomponent("p2p");
  var_e5f292390c7c3ad6 addcomponent("path");
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "checkStuck", 1);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "stuckDistanceThreshold", 10);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "reverseGasWhileStuck", 0.8);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "reverseGasNormal", 0.4);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "brakeAtGoal", 0);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "automaticNormal", 1);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "brakeOnGoalGasbrake", 1);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "goalPoint", spawndata.var_1aca040d13a96ec4);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "goalAngles", angleclamp180(spawndata.angles));
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "goalThreshold", getdvarint(@ "hash_753ce9ff871a1745", 4));
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "goalThresholdMin", getdvarint(@ "hash_f6c34b8f88ed3e9a", 2));
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "throttleSpeedClose", 1);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "throttleSpeedThreshold", 1);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "automaticFastTopspeedFraction", 1);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "throttleSpeedFarBelow", 1);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "throttleSpeedFarAbove", 4);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "throttleSpeedClose", 2);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "gasToStopMovement", 0.9);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "steeringMultiplier", 2.5);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "stopAtGoal", 0);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "stopAtGoalOscillationFrequency", getdvarfloat(@ "hash_bc1777d27fa04c39", 1.2));
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "aimAtGoal", 0);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "lookAtEntityNum", -1);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "vtol3DLiftValSlowDownHeight", 30);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "vtol3DGoalAngleAlignmentEnable", 1);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "vtol3DGoalAngleAlignmentInfluenceRange", getdvarfloat(@ "hash_fe3346abebe17ebd", 40));
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "vtol3DStrafeInputEnable", 1);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "vtol3DStrafeInputSlowDownDistance", getdvarfloat(@ "hash_ce2f0ae6be536f6b", 4));
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "vtol3DReachGoalHeightEnable", 1);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "vtol3DReachGoalHeightThreshold", 20);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "vtol3DReachGoalYawEnable", 0);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "vtol3DReachGoalYawThreshold", 15);
  bundle = level.var_fb2d88183a73cdbc[var_b608e101c59bdee0.var_6d68f1fe783fada2].superbundle;
  outlineasset = bundle.var_9d17baea56fc2d2a ?? "sweeper_drone_outline";
  var_e5f292390c7c3ad6 thread outline::outlineenableforteam(var_e5f292390c7c3ad6, self.team, outlineasset, "perk_superior");

  debugcolor = (0, 0, 1);

  var_e5f292390c7c3ad6.debugcolor = debugcolor;
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("p2p", "manualSpeed", speedips);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("path", "navSplinePathHeightOffset", height);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("path", "navSplineUseDroneStepMethod", 1);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("path", "advanceOnStart", 1);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("path", "radiusToStep", 120);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("path", "stepSpeedFactor", 0);
  var_e5f292390c7c3ad6 function_eb88c4e66edbc855("path", "stepProximityFactor", 0);
  var_e5f292390c7c3ad6 vehicle_setvelocity(spawndata.velocity);
  var_e5f292390c7c3ad6 vehicle_setspeed(dronespeed, droneaccel, droneaccel);
  var_e5f292390c7c3ad6.pathspeed = dronespeed;
  vehicle_tracking::function_4f76f5b4541acef1();
  namespace_9d8e359c3b1041e5::function_9b4fb0a03905926d(var_e5f292390c7c3ad6, &function_4f35c86a97c85473);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"push_zone"][#"hash_4f146fe3a20624d1"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    var_e5f292390c7c3ad6[[var_32dbca3143d9c4a5]](&function_2950a0430ac86172);
  }

  var_e5f292390c7c3ad6 thread function_9f859850c9d180bb(var_b608e101c59bdee0.timeout);
  var_e5f292390c7c3ad6 thread function_ebc86daf151664d9();

  if(getdvarint(@ "hash_e544d208acff452f", 0)) {
    var_e5f292390c7c3ad6 thread function_449e78f0d8465133(var_379d73ba7ebbf076);
  }

  if(getdvarint(@ "hash_6a23cf050245af32", 1) == 1 && bundle.var_8b30cddb8450ae89) {
    var_e5f292390c7c3ad6 thread function_c665ac5d97cf0fb3();
  }

  self notify(#"hash_53104ce06d3b320f");
  callback = level.var_fb2d88183a73cdbc[var_b608e101c59bdee0.var_6d68f1fe783fada2].callbacks["onSpawn"];

  if(callback) {
    var_e5f292390c7c3ad6 thread[[callback]](var_b608e101c59bdee0);
  }

  return var_e5f292390c7c3ad6;
}

function function_449e78f0d8465133(var_379d73ba7ebbf076) {
  self endon(#"death");
  level endon(#"game_ended");
  defaultaccel = level.var_fb2d88183a73cdbc[var_379d73ba7ebbf076.var_6d68f1fe783fada2].accel;

  while(self.owner) {
    minspeed = getdvarint(@ "hash_cdcb4ce91692d2a", 5);
    maxspeed = var_379d73ba7ebbf076.speed;
    var_dcea9e7ca9583ed7 = getdvarint(@ "hash_6749c433183892a4", 1250);
    var_f62f21678ce291fd = getdvarint(@ "hash_3173a8fea3d48913", 750);
    var_898048eebb335725 = self.owner.origin;
    var_68eb41e2faed7772 = self.origin;
    dist = distance(var_898048eebb335725, var_68eb41e2faed7772);
    t = clamp((dist - var_f62f21678ce291fd) / (var_dcea9e7ca9583ed7 - var_f62f21678ce291fd), 0, 1);

    if(t > 0) {
      var_20d29a946b991d5a = 1 - t;
      newspeed = math::lerp(minspeed, maxspeed, var_20d29a946b991d5a);
      self vehicle_setspeed(newspeed, defaultaccel);
      speedips = utility::mph_to_ips(newspeed);
      self function_eb88c4e66edbc855("p2p", "manualSpeed", speedips);
    }

    wait 0.25;
  }
}

function function_c665ac5d97cf0fb3() {
  self endon(#"death");
  self.doorsopened = [];

  while(true) {
    var_38738ca0abd6cf9d = getdvarint(@ "hash_f3d0b016c34bf38c", 75);
    var_826acd1159827062 = getentitylessscriptablearray(undefined, undefined, self.origin, var_38738ca0abd6cf9d);
    doors = [];

    foreach(foundentity in var_826acd1159827062) {
      if(foundentity scriptableisdoor() || foundentity scriptabledoorisdouble()) {
        doors[doors.size] = foundentity;
      }
    }

    foreach(door in doors) {
      if(arraycontains(self.doorsopened, door)) {
        continue;
      }

      door childthread function_361d3b04e892435f(self);
      self.doorsopened[self.doorsopened.size] = door;
    }

    wait 0.25;
  }
}

function function_361d3b04e892435f(drone) {
  var_9f1f9965afa63fb9 = undefined;
  doorstate = self getscriptablepartstate("door", 1);

  if(!isDefined(doorstate) || issubstr(doorstate, "_90") || issubstr(doorstate, "ajar")) {
    return;
  }

  while(true) {
    doorstate = self getscriptablepartstate("door", 1);

    if(!isDefined(doorstate)) {
      return;
    } else if(issubstr(doorstate, "closed") || issubstr(doorstate, "closing") || issubstr(doorstate, "opening") || issubstr(doorstate, "0") && !issubstr(doorstate, "90")) {
      var_9f1f9965afa63fb9 = self.angles;

      if(doorstate != "frozen" && doorstate != "locked") {
        self scriptabledoorbashopen("away", drone.origin);
      } else {
        return;
      }
    } else if(issubstr(doorstate, "_90") || issubstr(doorstate, "ajar")) {
      var_2611f56edca50857 = getdvarint(@ "hash_628a3e14532039bf", 15);
      fwdoffset = getdvarint(@ "hash_7f58e35f0f366a3a", 50);
      origin = self.origin + anglesToForward(var_9f1f9965afa63fb9) * var_2611f56edca50857 + anglesToForward(self.angles) * fwdoffset;
      drone.var_676faec94ee7fa19 = origin;
      drone.var_31b997151792f9ab = 1;
      drone notify(#"pathingDrone_repath");
      return;
    }

    waittime = getdvarfloat(@ "hash_86a2dc6687d42a4e", 1);
    wait waittime;
  }
}

function function_4f35c86a97c85473(data) {
  attacker = data.attacker;

  if(player_utility::playersareenemies(self.owner, attacker)) {
    attacker thread points::doscoreevent(#"hash_5c7aad185db39626");
  }

  if(isPlayer(attacker)) {
    attacker damagefeedback::updatedamagefeedback("");
  }

  thread function_2950a0430ac86172(undefined, attacker);
}

function function_9f859850c9d180bb(lifetime) {
  self endon(#"death");
  function_db2621c74989e87a(lifetime ?? 45);
  thread function_2950a0430ac86172(undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, 1);
}

function function_db2621c74989e87a(lifetime) {
  self.owner endon(#"disconnect");
  level endon(#"game_ended");
  hostmigration::waitlongdurationwithhostmigrationpause(lifetime);
}

function private function_ebc86daf151664d9() {
  self endon(#"death");
  var_4a0acaf5f5403144 = getdvarfloat(@ "hash_719faa210312193d", 3);
  var_53b36fc6d267ac30 = 0.5;
  self.var_be2dfc582f71acfa = 0;

  while(true) {
    wait var_53b36fc6d267ac30;

    if(outofbounds::istouchingoobtrigger()) {
      self.var_be2dfc582f71acfa += var_53b36fc6d267ac30;

      if(self.var_be2dfc582f71acfa >= var_4a0acaf5f5403144) {
        thread function_2950a0430ac86172();
        return;
      }

      continue;
    }

    self.var_be2dfc582f71acfa = 0;
  }
}

function function_c16277c5bf2c724e(var_6d68f1fe783fada2) {
  if(!var_6d68f1fe783fada2) {
    assert(var_6d68f1fe783fada2, "<dev string:x24>");
    var_6d68f1fe783fada2 = "default";
  }

  if(!level.var_50a3dd5e4f6f9d8f[var_6d68f1fe783fada2]) {
    level.var_50a3dd5e4f6f9d8f[var_6d68f1fe783fada2] = [];
  }

  if(!level.var_50a3dd5e4f6f9d8f[var_6d68f1fe783fada2][self getentitynumber()]) {
    var_50a3dd5e4f6f9d8f = spawnStruct();
    var_50a3dd5e4f6f9d8f.owner = self;
    var_50a3dd5e4f6f9d8f.startingorientation = self.angles;
    var_50a3dd5e4f6f9d8f.startingposition = self.origin;
    var_50a3dd5e4f6f9d8f.markedtargets = [];
    var_50a3dd5e4f6f9d8f.var_6d68f1fe783fada2 = var_6d68f1fe783fada2;
    var_50a3dd5e4f6f9d8f.bundle = level.var_fb2d88183a73cdbc[var_6d68f1fe783fada2].superbundle;
    var_50a3dd5e4f6f9d8f.timeout = var_50a3dd5e4f6f9d8f.bundle.var_783db5101c19ba77;
    level.var_50a3dd5e4f6f9d8f[var_6d68f1fe783fada2][self getentitynumber()] = var_50a3dd5e4f6f9d8f;
  }

  return level.var_50a3dd5e4f6f9d8f[var_6d68f1fe783fada2][self getentitynumber()];
}

function function_85c6fe4d792db7d1(var_6d68f1fe783fada2) {
  if(!var_6d68f1fe783fada2) {
    assert(var_6d68f1fe783fada2, "<dev string:x5e>");
    var_6d68f1fe783fada2 = "default";
  }

  level.var_50a3dd5e4f6f9d8f[var_6d68f1fe783fada2][self getentitynumber()] notify(#"death");
  level.var_50a3dd5e4f6f9d8f[var_6d68f1fe783fada2][self getentitynumber()] = undefined;
}

function function_f350c33a57a4da3(var_68eb41e2faed7772, dims, ang) {
  orientedbox(var_68eb41e2faed7772, dims, ang, (1, 0, 0), 0, 1000);
}

function function_73a843ddccd4b09() {
  length = level.var_fb2d88183a73cdbc[self.var_6d68f1fe783fada2].var_4c6f08e5a3f24ed5;
  var_68eb41e2faed7772 = self.drone.origin + self.currentdirection * length * -1;
  dims = (40, 250, 100);
  ang = vectortoangles(self.currentdirection);
  self.var_bd806bf6f46d689e = createnavbadplacebybounds(var_68eb41e2faed7772, dims, ang);
  level thread function_f350c33a57a4da3(var_68eb41e2faed7772, dims, ang);
}

function function_d614d561430658a(a, b) {
  if(a.dist < b.dist) {
    return 1;
  }

  return 0;
}

function function_e0b93f4007bd29ee(enemy, var_68eb41e2faed7772) {
  var_379d73ba7ebbf076 = level.helperdronesettings[self.var_6d68f1fe783fada2];
  pathdistance = findclosestpointbyapproxpathdist([var_68eb41e2faed7772], enemy.origin, 1);

  if(!isDefined(pathdistance)) {
    return false;
  }

  entnum = enemy getentitynumber();
  self.var_140568b1b133d3f3[entnum] = {
    #player: enemy, #dist: pathdistance
  };
  return true;
}

function function_d0d273e359b931b2() {
  self.owner endon(#"disconnect");
  self endon(#"death");
  level endon(#"game_ended");
  self.currentdirection = anglesToForward(self.startingorientation);
  self.startingposition = self.owner.origin;

  setdevdvarifuninitialized(@ "hash_4c803ba16ed42bb1", 0);

  while(true) {
    if(getdvarint(@ "hash_4c803ba16ed42bb1", 0) == 1) {
      wait 1;
      continue;
    }

    if(!self.currenttarget) {
      self.onpath = 0;
    }

    if(self.onpath) {
      function_a8757141586574de(self.currenttarget);
      self.onpath = 0;
    }

    waitframe();
  }
}

function function_a8757141586574de(target) {
  directiondata = function_345f38a6f524a7dd(target);
  self.drone thread function_a2fc59f27f0e6f28(target, self, directiondata.destination);
  self waittill(#"hash_bb263c881ca88aff", msg);
  print("<dev string:x9a>" + gettime());
}

function function_345f38a6f524a7dd(target) {
  directiondata = spawnStruct();
  var_87a274365692685b = getdvarint(@ "hash_e2b27aa5d9e8ec96", self.bundle.var_caf562c8eb9623ef ?? 300);
  angstep = getdvarint(@ "hash_9975870114032849", 30);
  maxsteps = 360 / angstep;
  var_379d73ba7ebbf076 = level.helperdronesettings[self.var_6d68f1fe783fada2];
  var_3508242ef0e23669 = level.var_fb2d88183a73cdbc[self.var_6d68f1fe783fada2];
  heightoffset = var_3508242ef0e23669.heightoffset;
  stepcount = 0;

  if(isent(target)) {
    startpos = target.origin + (0, 0, heightoffset);
    var_c181c49a76d5ff57 = vectorNormalize(target getvelocity());

    if(length(var_c181c49a76d5ff57) == 0) {
      var_c181c49a76d5ff57 = anglesToForward(target.angles);
    }

    ignorearray = [self.drone, target];
  } else {
    startpos = target + (0, 0, heightoffset);
    var_c181c49a76d5ff57 = (0, 0, 0);
    ignorearray = [self.drone];
  }

  startorientation = vectortoangles(var_c181c49a76d5ff57);
  radius = 2;

  debugmode = getdvarint(@ "hash_e0dd29213037f6e9", 0);

  while(stepcount < maxsteps) {
    polarity = 1;

    if(stepcount % 2 == 1) {
      polarity = -1;
    }

    currentorientation = startorientation + (0, angstep * stepcount * polarity, 0);
    testvec = anglesToForward(currentorientation);
    dest = startpos + testvec * var_87a274365692685b;
    tracepassed = trace::sphere_trace_passed(startpos, dest, radius, ignorearray, var_379d73ba7ebbf076.var_47cefc5b1c8b888f);
    success = 1;

    if(!tracepassed) {
      success = 0;

      level thread utility::draw_line_for_time(startpos, dest, 1, 0, 0, 10);
    } else if(outofbounds::ispointinoutofbounds(dest)) {
      success = 0;

      if(debugmode) {
        level thread utility::draw_line_for_time(startpos, dest, 1, 0, 1, 10);
      }
    } else {
      if(debugmode) {
        level thread debug_utility::drawsphere(dest, 2, 10, (0, 0, 1));
      }

      downoffset = (0, 0, -200);
      tracedown = trace::ray_trace(dest, dest + downoffset, ignorearray, var_379d73ba7ebbf076.var_47cefc5b1c8b888f);
      var_b1fb3b2aba1dcbcf = tracedown["position"];

      if(!ispointonnavmesh(var_b1fb3b2aba1dcbcf)) {
        if(debugmode) {
          level thread utility::draw_line_for_time(dest, var_b1fb3b2aba1dcbcf, 1, 0, 0, 10);
        }

        success = 0;
      } else {
        destination = var_b1fb3b2aba1dcbcf;

        if(debugmode) {
          level thread utility::draw_line_for_time(startpos, dest, 0, 1, 0, 10);
        }
      }
    }

    if(!success) {
      stepcount++;
      continue;
    }

    break;
  }

  if(!destination) {
    if(isent(target)) {
      destination = target.origin;
    } else {
      destination = target;
    }
  }

  if(target == self.owner) {
    destination = self.drone.spawndata.origin;
  }

  directiondata.destination = destination;
  return directiondata;
}

function function_e0d353c57e505877() {
  return self.var_84c118df363d5d65;
}

function function_da17c6c20b4d0211(target, destination) {
  enemydata = spawnStruct();
  enemydata.target = target;
  enemydata.destination = destination;
  self.var_84c118df363d5d65 = enemydata;
}

function function_9d40f3cfe8a21abb(target, destination) {
  self.var_84c118df363d5d65.target = target;
  self.var_84c118df363d5d65.destination = destination;
  return self.var_84c118df363d5d65;
}

function function_ecff7f571478e9d0(target, destination) {
  if(!target) {
    return 0;
  }

  if(!destination) {
    if(isent(target)) {
      destination = self.origin;
    } else {
      destination = target;
    }
  }

  icansee = 0;
  tracecontents = physics_createcontents(["physicscontents_itemclip", "physicscontents_item", "physicscontents_clipshot", "physicscontents_missileclip", "physicscontents_vehicle", "physicscontents_ainosight"]);

  if(isent(target)) {
    defaultorigin = target.origin;
  } else {
    defaultorigin = target;
  }

  tracepoints = [defaultorigin];

  if(isPlayer(target)) {
    headpos = target utility::function_f02ebab438642e16();
    centerpos = target utility::function_68061c3d21a6d57a();
    tracepoints = [headpos, centerpos, defaultorigin];
  } else if(isagent(target)) {
    tracepoints = [defaultorigin + (0, 0, 1)];
  } else {
    tracepoints = [defaultorigin + (0, 0, 10)];
  }

  ignorelist = [self];

  if(isent(target)) {
    ignorelist[ignorelist.size] = target;
    vehicle = target vehicle::get_vehicle();
  }

  if(vehicle) {
    ignorelist[ignorelist.size] = vehicle;
    vehiclechildren = vehicle getlinkedchildren(1);

    foreach(child in vehiclechildren) {
      ignorelist[ignorelist.size] = child;
    }
  }

  icansee = 0;

  for(i = 0; i < tracepoints.size; i++) {
    trace = trace::sphere_trace(destination, tracepoints[i], 0.01, ignorelist, tracecontents, undefined, 1);

    if(trace["hittype"] == "hittype_none") {
      icansee = 1;
      break;
    }
  }

  return icansee;
}

function function_f5e493dd258735d1(enemydata, newtarget, newdestination) {
  currentdestination = enemydata.destination;
  currenttarget = enemydata.target;

  if(self.var_31b997151792f9ab) {
    self.var_31b997151792f9ab = undefined;
    return 1;
  }

  if(newtarget != currenttarget) {
    return 1;
  }

  isvisible = 1;

  if(self.splinepoints) {
    isvisible = function_ecff7f571478e9d0(currenttarget, self.splinepoints[self.splinepoints.size - 1]);
  }

  var_8ee6ea4a2ddd5a54 = distancesquared(self.origin, currentdestination);

  if(!isvisible) {
    var_bd50e9adf64db363 = level.var_fb2d88183a73cdbc[self.helperdronetype].var_c1174d0d728bf9f0 ?? getdvarint(@ "hash_450a64c213d21839", 100);
    var_be0979d89d64497c = var_bd50e9adf64db363 * var_bd50e9adf64db363;

    if(var_8ee6ea4a2ddd5a54 <= var_be0979d89d64497c) {
      return 1;
    }
  }

  repaththreshold = getdvarint(@ "hash_5d002dd4b59e344e", 100);
  repaththresholdsq = repaththreshold * repaththreshold;

  if(distancesquared(currentdestination, newdestination) >= repaththresholdsq) {
    return 1;
  }

  return 0;
}

function function_a2fc59f27f0e6f28(target, var_b608e101c59bdee0, destination) {
  self notify(#"hash_6ff5bbb02d1b1e1c");
  self endon(#"hash_6ff5bbb02d1b1e1c");
  self endon(#"hash_bb263c881ca88aff");
  self endon(#"death");
  self.owner endon(#"disconnect");

  if(!destination) {
    if(isent(target)) {
      destination = target.origin;
    } else {
      destination = target;
    }
  }

  shouldpath = 0;

  if(!self.var_84c118df363d5d65) {
    enemydata = function_da17c6c20b4d0211(target, destination);
    shouldpath = 1;
  } else {
    enemydata = function_e0d353c57e505877();
    shouldpath = function_f5e493dd258735d1(enemydata, target, destination);
  }

  if(shouldpath) {
    enemydata = function_9d40f3cfe8a21abb(target, destination);
  }

  if(isent(target)) {
    thread function_fa2d10b0cd8dd8e8(target, var_b608e101c59bdee0);
  }

  thread function_a0e63053d32cb546(target, var_b608e101c59bdee0);
  thread function_e980919f21305f2d(var_b608e101c59bdee0);
  var_379d73ba7ebbf076 = level.helperdronesettings[var_b608e101c59bdee0.var_6d68f1fe783fada2];
  debugdraw = 0;

  debugdraw = getdvarint(@ "hash_c059c9b22bfc94a6", 0);

  if(var_379d73ba7ebbf076.var_c02363ae8581320a) {
    level thread debug_utility::drawsphere(destination, 5, 1, self.debugcolor);
  }

  self.splinedistance = 0;

  if(shouldpath) {
    self function_eb88c4e66edbc855("p2p", "stopAtGoal", 0);
    self function_eb88c4e66edbc855("p2p", "aimAtGoal", 0);
    self function_eb88c4e66edbc855("p2p", "lookAtEntityNum", -1);
    splinepoints = function_cc77c0e59446225b(destination, target, self.pathspeed, "soldier", debugdraw, var_b608e101c59bdee0);
    self.splinepoints = splinepoints;

    if(!splinepoints) {
      var_b608e101c59bdee0 notify(#"hash_bb263c881ca88aff", "repath");
      return;
    }

    splinedistance = 0;
    currentpoint = self.origin;

    foreach(point in splinepoints) {
      splinedistance += distance(currentpoint, point);
      currentpoint = point;
    }

    self.splinedistance = splinedistance;
  }

  waittime = getdvarfloat(@ "hash_c3a4407bf1393e48", 0.25);
  msg = utility::waittill_any_timeout(waittime, "vehicleNavSplineInterrupted", "vehicleStuckNavSpline", "pathingDrone_cancelSearch", "pathingDrone_usingtraversal", "pathingDrone_repath");

  if(msg == "timeout" || msg == "vehicleNavSplineInterrupted" || msg == "vehicleStuckNavSpline" || msg == "pathingDrone_cancelSearch" || msg == "pathingDrone_repath") {
    var_b608e101c59bdee0 notify(#"hash_bb263c881ca88aff", "repath");
    return;
  }

  if(msg == "pathingDrone_usingtraversal") {
    while(self issplinepathusingtraversallink()) {
      waitframe();
    }

    var_b608e101c59bdee0 notify(#"hash_bb263c881ca88aff", "repath");
    return;
  }
}

function function_2950a0430ac86172(inflictor, attacker, damage, idflags, meansofdeath, objweapon, point, dir, hitloc, timeoffset, modelindex, partname, var_9c59d77c78951729) {
  level endon(#"game_ended");
  self notify(#"death");

  if(self.isdestroyed) {
    return 0;
  }

  self.isdestroyed = 1;
  callback = level.var_fb2d88183a73cdbc[self.helperdronetype].callbacks["onDestroy"];

  if(callback) {
    var_b608e101c59bdee0 = level.var_fb2d88183a73cdbc[self.helperdronetype];
    self thread[[callback]](var_b608e101c59bdee0, inflictor, attacker, damage, idflags, meansofdeath, objweapon, point, dir, hitloc, timeoffset, modelindex, partname, var_9c59d77c78951729);
  }

  if(self.owner) {
    self.owner function_85c6fe4d792db7d1(self.helperdronetype);
  }

  self removecomponent("path");
  self removecomponent("p2p");

  if(isDefined(damage)) {
    maximpulse = 20;
    var_ada681e7f13d46e1 = 5;
    maxdamage = 40;
    mindamage = 1;
    var_3a1c75ad96e097fa = var_ada681e7f13d46e1 + (maximpulse - var_ada681e7f13d46e1) * (damage - mindamage) / (maxdamage - mindamage);
    var_3a1c75ad96e097fa = clamp(var_3a1c75ad96e097fa, var_ada681e7f13d46e1, maximpulse);
  }

  var_f49e724693423d4c = dir ?? (randomint(8), randomint(8), 1);
  impulsestrength = var_3a1c75ad96e097fa ?? randomint(5);
  self vehphys_impulse(var_f49e724693423d4c, impulsestrength, 0);
  self vehphys_enablecollisioncallback(1);
  utility::waittill_notify_or_timeout("collision", 0.5);
  wait 0.25;

  if(self) {
    self delete();
  }
}

function function_e980919f21305f2d(var_b608e101c59bdee0) {
  self endon(#"hash_b92e95aeb973e43c");
  self endon(#"death");
  var_b608e101c59bdee0 endon(#"hash_bb263c881ca88aff");

  while(true) {
    if(self issplinepathusingtraversallink()) {
      self notify(#"pathingDrone_usingtraversal");
      break;
    }

    waitframe();
  }
}

function function_fa2d10b0cd8dd8e8(enemyplayer, var_b608e101c59bdee0) {
  self endon(#"death");
  self endon(#"hash_b92e95aeb973e43c");
  var_b608e101c59bdee0 endon(#"hash_bb263c881ca88aff");
  enemyplayer waittill(#"death_or_disconnect");
  self notify(#"pathingDrone_cancelSearch");
}

function function_cc77c0e59446225b(goallocation, target, speedmph, var_9bf7404017a1db9b, debugdraw, var_b608e101c59bdee0) {
  var_379d73ba7ebbf076 = level.helperdronesettings[var_b608e101c59bdee0.var_6d68f1fe783fada2];
  var_3508242ef0e23669 = level.var_fb2d88183a73cdbc[var_b608e101c59bdee0.var_6d68f1fe783fada2];
  offset = var_3508242ef0e23669.heightoffset;

  if(self.var_676faec94ee7fa19) {
    startlocation = self.var_676faec94ee7fa19;
    self.var_676faec94ee7fa19 = undefined;
  } else {
    startlocation = self.origin + (0, 0, offset) * -1;
  }

  if(!ispointonnavmesh(startlocation)) {
    contents = var_379d73ba7ebbf076.var_47cefc5b1c8b888f;
    tracestart = startlocation;
    traceend = self.origin + (0, 0, -300);
    height = level.var_fb2d88183a73cdbc[var_b608e101c59bdee0.var_6d68f1fe783fada2].var_b66835a41e671b42;
    trace = trace::sphere_trace(tracestart, traceend, height, [self], contents);

    if(trace["hittype"] != "hittype_none" && ispointonnavmesh(trace["position"])) {
      startlocation = trace["position"];

      level thread debug_utility::drawsphere(trace["<dev string:xb4>"], height, 1, (0, 1, 0));
    } else {
      print("<dev string:xbd>");
      level thread debug_utility::drawsphere(trace["<dev string:xb4>"], height, 1, (1, 0, 0));

      startlocation = self.origin;
    }
  } else {
    tracestart = self.origin + (0, 0, 0.5);
    traceend = startlocation + (0, 0, 200) * -1;
    trace = trace::ray_trace(tracestart, traceend, self, var_379d73ba7ebbf076.var_47cefc5b1c8b888f);

    if(trace["hittype"] != "hittype_none") {
      startlocation = trace["position"];
    }
  }

  vehicleforward = anglesToForward(self.angles);
  var_306d0b39dc282209 = getdvarfloat(@ "hash_d7e9993c12c93e49", 5);
  var_e50eac7530b5c126 = getdvarfloat(@ "hash_5a3fc3bf6a3e5166", 0.25);
  var_ddb976ef32bc756f = getdvarint(@ "hash_fa67eeaebc6f49ee", 0);
  var_6ba7397cdf0f5a11 = getdvarint(@ "hash_cf1ffa3d4f428ae6", 1);
  var_1544bb14383864b5 = getdvarint(@ "hash_b11122390844709c", 2);
  var_2ec8339a7c5a1395 = goallocation;

  if(target) {
    if(isent(target)) {
      var_2ec8339a7c5a1395 = target.origin;
    } else {
      var_2ec8339a7c5a1395 = target;
    }
  }

  if(var_b608e101c59bdee0.bundle.var_415a7eb88487b2f6) {
    goallocation = var_2ec8339a7c5a1395;
  }

  toenemy = var_2ec8339a7c5a1395 - goallocation;
  toenemydir = (0, 0, 0);

  if(length2d(toenemy) > 0.01) {
    toenemydir = vectornormalize2(toenemy);
  }

  splinepoints = self findsplinepath(startlocation, goallocation, var_6ba7397cdf0f5a11, var_1544bb14383864b5, 2, vehicleforward, toenemydir, var_306d0b39dc282209, var_e50eac7530b5c126, 0, var_ddb976ef32bc756f, var_9bf7404017a1db9b, 0, 1);

  if(splinepoints && debugdraw) {
    thread vehicle_roads::function_2b723e6a5a86a006(splinepoints, var_9bf7404017a1db9b ? (1, 1, 1) : (1, 0, 0));
  }

  thread vehicle_roads::watch_stuck();
  thread vehicle_roads::watch_interrupt();
  return splinepoints;
}

function function_a0e63053d32cb546(target, var_b608e101c59bdee0) {
  var_b608e101c59bdee0 endon(#"hash_bb263c881ca88aff");
  self endon(#"hash_b92e95aeb973e43c");
  self endon(#"death");

  if(isent(target)) {
    target endon(#"death_or_disconnect");
  }

  lostime = getdvarfloat(@ "hash_f8baba21409d6e44", 1);
  var_2ed656b6fae28ae9 = level.var_fb2d88183a73cdbc[var_b608e101c59bdee0.var_6d68f1fe783fada2].goal_radius ?? getdvarint(@ "hash_450a64c213d21839", 100);
  var_754e5191b88d5a6d = var_2ed656b6fae28ae9 * var_2ed656b6fae28ae9;

  if(!self.lostimer) {
    self.lostimer = 0;
  }

  if(self.currenttarget != target) {
    self.lostimer = 0;
  }

  while(true) {
    var_f5fe77e4c026c620 = self.var_84c118df363d5d65.destination + (0, 0, level.var_fb2d88183a73cdbc[var_b608e101c59bdee0.var_6d68f1fe783fada2].heightoffset);
    isvisible = function_ecff7f571478e9d0(target, var_f5fe77e4c026c620);
    var_c8b8ca16f67d1fc = distancesquared(self.origin, self.var_84c118df363d5d65.destination) <= var_754e5191b88d5a6d;

    if(var_c8b8ca16f67d1fc && isvisible) {
      self function_eb88c4e66edbc855("p2p", "stopAtGoal", 1);
      self function_eb88c4e66edbc855("p2p", "aimAtGoal", 1);

      if(isent(target)) {
        self function_eb88c4e66edbc855("p2p", "lookAtEntityNum", target getentitynumber());
      }
    } else {
      self function_eb88c4e66edbc855("p2p", "stopAtGoal", 0);
      self function_eb88c4e66edbc855("p2p", "aimAtGoal", 0);
      self function_eb88c4e66edbc855("p2p", "lookAtEntityNum", -1);
    }

    waitframe();
  }
}