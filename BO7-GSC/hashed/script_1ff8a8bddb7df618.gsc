/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1ff8a8bddb7df618.gsc
**********************************************/

#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_ai;
#using scripts\common\vehicle_aianim;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_spawn;
#using scripts\mp\mp_agent;

#namespace namespace_d2892d7b52133981;

function private function_ed6b07a1b0e31dc1(var_10c304c0c72c6e4d, var_7dd6817047298ca2 = (0, 0, 0)) {
  spawndata = {
    #initai: 1, #showheadicon: 0, #angles: var_7dd6817047298ca2, #origin: var_10c304c0c72c6e4d
  };
  spawndata vehicle_spawn::prevent_respawn();
  return spawndata;
}

function private function_7c940924ed154432(patrolpath) {
  self vehicleshowonminimap(0);
  self setvehicleteam("team_hundred_ninety");
  thread function_f0fc3a66151150e9();

  if(!patrolpath) {
    return;
  }

  if(!self hascomponent("p2p")) {
    self addcomponent("p2p");
  }

  self function_c21d39b1929f7cb1(0);
  function_fe6d5c7fec35a9b2();
  self.state = "patrol";
  self.var_59c607f64e2e808e = patrolpath[0];
  self.var_8cadc5e84608a154 = 0;
  self.patrolpath = patrolpath;
  self.var_1d99511c6ec62a39 = undefined;
  self.var_ee9de9d71096ace4 = 0;
  self.var_1c0a13612f3f3865 = 0;
  self.var_452a18d640ad9b18 = 0;
  self.var_a285f1335840da07 = physics_createcontents(["physicscontents_clipshot", "physicscontents_trigger", "physicscontents_vehicleclip"]);
  self.var_be9e450693caf0f5 = [self];

  foreach(trigger in level.outofboundstriggers) {
    self.var_be9e450693caf0f5[self.var_be9e450693caf0f5.size] = trigger;
  }

  foreach(rider in self.riders) {
    self.var_be9e450693caf0f5[self.var_be9e450693caf0f5.size] = rider;
  }

  triggers = getnoentvolumearray("force_boat_on", #targetname);

  foreach(trigger in triggers) {
    self.var_be9e450693caf0f5[self.var_be9e450693caf0f5.size] = trigger;
  }
}

function function_797b8e8ba7a13e3e() {
  level.var_a83c9351c54618e = [];

  for(idx = 1; idx <= 6; idx++) {
    var_b20605098c424aa0 = function_99e6a1b1aaf9a40d(idx);

    if(!var_b20605098c424aa0) {
      continue;
    }

    var_a34344673aea891b = utility::getStruct(var_b20605098c424aa0, "targetname").angles;
    patrolpaths = function_36a1b0796d94c837(var_b20605098c424aa0);
    vehicle = vehicle::spawn(%"hash_322db96456afe350", function_ed6b07a1b0e31dc1(patrolpaths[0], var_a34344673aea891b));
    vehicle.var_cd5a2ae180c19bb6 = idx;
    vehicle function_8a79a376b311eee7(undefined, "sat_ob_enemy_basic_soldier_long", undefined, "sat_ob_enemy_basic_soldier_long", "sat_ob_enemy_basic_soldier_lmg");
    vehicle function_7c940924ed154432(patrolpaths);
    vehicle function_d9a5af880bb17076();
    vehicle thread function_7c56aea1554c34a9();

    vehicle thread function_e3dc36de2e5c703e();

    level.var_a83c9351c54618e[level.var_a83c9351c54618e.size] = vehicle;
  }

  var_ba0b6e1c1249ca44 = utility::getStruct("infil_bay_path_non_patrolling_boat");
  var_861e043b22aa6203 = vehicle::spawn(%"hash_322db96456afe350", function_ed6b07a1b0e31dc1(var_ba0b6e1c1249ca44.origin, var_ba0b6e1c1249ca44.angles));
  var_861e043b22aa6203 function_c21d39b1929f7cb1(-1);
  var_861e043b22aa6203 function_8a79a376b311eee7("undefined", undefined, undefined, "sat_ob_enemy_basic_soldier_long", "sat_ob_enemy_basic_soldier_lmg");
  var_861e043b22aa6203 function_7c940924ed154432(undefined);
  level.var_a83c9351c54618e[level.var_a83c9351c54618e.size] = var_861e043b22aa6203;
  utility::array_thread(level.var_a83c9351c54618e, &function_79b14452ada51993);
}

function private function_79b14452ada51993() {
  spotlight = utility::spawn_tag_origin(self gettagorigin("tag_body"), self gettagangles("tag_body"));
  spotlight linkTo(self, "tag_body");
  spotlight forcenetfieldhighlod(1);
  spotlight show();
  self.spotlight = spotlight;
  waitframe();
  playFXOnTag(utility::getfx("capricorn_boat_lights"), spotlight, "tag_origin");
}

function private function_36a1b0796d94c837(startstruct) {
  patharray = [];
  var_6796e216a881305e = utility::getStruct(startstruct, "targetname");

  if(!isDefined(var_6796e216a881305e)) {
    return;
  }

  patharray[patharray.size] = var_6796e216a881305e.origin;

  for(currentstruct = var_6796e216a881305e; true; currentstruct = var_b51612cf2ce2c9de) {
    if(!isDefined(currentstruct.target)) {
      break;
    }

    var_b51612cf2ce2c9de = utility::getStruct(currentstruct.target, "targetname");

    if(!isDefined(var_b51612cf2ce2c9de)) {
      break;
    }

    patharray[patharray.size] = var_b51612cf2ce2c9de.origin;
  }

  return patharray;
}

function private function_99e6a1b1aaf9a40d(index) {
  var_cbaecc029b219c7d = [4, 6];

  foreach(var_3a3b2b9dcac9ce83 in var_cbaecc029b219c7d) {
    if(index == var_3a3b2b9dcac9ce83) {
      return;
    }
  }

  var_b20605098c424aa0 = "infil_bay_path_";

  if(index < 10) {
    var_b20605098c424aa0 += "0";
  }

  var_b20605098c424aa0 = var_b20605098c424aa0 + string(index) + "_start";
  return var_b20605098c424aa0;
}

function private function_8a79a376b311eee7(...) {
  if(!isDefined(vararg[0])) {
    vararg[0] = "sat_ob_enemy_basic_grunt_long";
  }

  var_a843626593a3aa99 = vehicle_occupancy::function_8a8e1601e7e6610(self);

  for(var_b1c29acb1d3cfb22 = 0; var_b1c29acb1d3cfb22 < var_a843626593a3aa99.size; var_b1c29acb1d3cfb22++) {
    if(!vararg[var_b1c29acb1d3cfb22] || !isaitypenamevalid(vararg[var_b1c29acb1d3cfb22])) {
      continue;
    }

    rider = mp_agent::spawnnewagentaitype(vararg[var_b1c29acb1d3cfb22], (0, 0, 0), (0, 0, 0), "team_hundred_ninety");
    rider.var_a13bed1ac47e1b2c = 1;
    rider.script_startingposition = var_b1c29acb1d3cfb22;
    vehicle_aianim::guy_enter(rider);
    rider thread function_749c49dfb716a56a();
    rider thread function_2515635471dbadcf();
  }
}

function private function_7c56aea1554c34a9() {
  self endon(#"death");

  while(true) {
    if(!isalive(self.driver)) {
      self removecomponent("p2p");
      return;
    }

    function_b45fb67f156ef73e();

    if(self.state == "patrol") {
      function_3ccb9a085ab96241();
    } else {
      function_f3f8690e05a19bfb();
    }

    waitframe();
  }
}

function private function_d9a5af880bb17076() {
  if(self.state != "patrol") {
    self.var_59c607f64e2e808e = function_d775104b16415bc6();
    self.state = "patrol";
  }

  maxspeed = self vehicle_gettopspeedforward();
  var_c885ed4a66169c09 = utility::mph_to_ips(14);
  self function_eb88c4e66edbc855("p2p", "manualSpeed", var_c885ed4a66169c09);
  self function_eb88c4e66edbc855("p2p", "goalPoint", self.var_59c607f64e2e808e);
}

function private function_3ccb9a085ab96241() {
  if(self.var_1c0a13612f3f3865) {
    self.var_59c607f64e2e808e = self.patrolpath[self.var_8cadc5e84608a154];
    self function_eb88c4e66edbc855("p2p", "goalPoint", self.var_59c607f64e2e808e);
  }

  var_c5b65aef08be008e = function_bc1f5b2cd938b3ab(1100);

  if(var_c5b65aef08be008e) {
    function_d5b2f444279a3dde(var_c5b65aef08be008e);
  }

  if(distance(self.origin, self.var_59c607f64e2e808e) < 500) {
    self.var_ee9de9d71096ace4 = 0;
    self.var_8cadc5e84608a154 = (self.var_8cadc5e84608a154 + 1) % self.patrolpath.size;
    self.var_59c607f64e2e808e = self.patrolpath[self.var_8cadc5e84608a154];
    self function_eb88c4e66edbc855("p2p", "goalPoint", self.var_59c607f64e2e808e);
  }

  function_b2ba1c5fe7765953();
}

function private function_d775104b16415bc6() {
  closestnode = undefined;
  var_48becb931bf04e21 = 0;

  for(index = 0; index < self.patrolpath.size; index++) {
    patrolnode = self.patrolpath[index];

    if(!closestnode) {
      closestnode = patrolnode;
      self.var_8cadc5e84608a154 = index;
      continue;
    }

    var_7bf2fd8240cc058f = distance(self.origin, patrolnode);
    var_f544ab7403897006 = distance(closestnode, patrolnode);
    var_724dfd2ecc9e5628 = var_7bf2fd8240cc058f < var_f544ab7403897006;
    var_73acc0d78ffcbdd0 = vectordot(anglesToForward(self.angles), vectorNormalize(patrolnode - self.origin)) > 0.5;

    if(var_73acc0d78ffcbdd0 && var_724dfd2ecc9e5628) {
      var_48becb931bf04e21 = 1;
      closestnode = patrolnode;
      self.var_8cadc5e84608a154 = index;
      continue;
    }

    if(!var_48becb931bf04e21 && var_724dfd2ecc9e5628) {
      closestnode = patrolnode;
      self.var_8cadc5e84608a154 = index;
    }
  }

  return closestnode;
}

function private function_bc1f5b2cd938b3ab(var_eb7cb33d32bab1cf = 1100) {
  foreach(player in level.players) {
    if(player.notarget) {
      continue;
    }

    if(withinfov2d(self.origin, self.angles, player.origin, cos(60)) && distance(self.origin, player.origin) < var_eb7cb33d32bab1cf) {
      player_found = trace::ray_trace_passed(player getEye(), self.origin, self.var_be9e450693caf0f5, self.var_a285f1335840da07);

      if(player_found) {
        return player;
      }
    }
  }
}

function private function_d5b2f444279a3dde(player) {
  self.state = "chase";
  self.var_1d99511c6ec62a39 = player.vehicle ? player.vehicle : player;
  self.var_59c607f64e2e808e = player.origin;
  self.var_ee9de9d71096ace4 = 1;
  self function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(self vehicle_gettopspeedforward()));
}

function private function_f3f8690e05a19bfb() {
  var_fba7c4576ce9b815 = self.var_452a18d640ad9b18 < gettime() && distance(self.origin, self.var_59c607f64e2e808e) > 3000;
  var_c82578fbdab54945 = function_ca6514bc20f7946d();

  if(var_fba7c4576ce9b815 || !var_c82578fbdab54945) {
    self.var_37f1486860157037 = undefined;
    self.var_b6ac8ff654d7c55 = undefined;
    function_d9a5af880bb17076();
    return;
  }

  function_3a701cd14bdc7e18();

  if(!self.var_37f1486860157037) {
    self.var_b6ac8ff654d7c55 = (0, 0, 0);
    self.var_37f1486860157037 = gettime() + 1000;
  } else if(self.var_37f1486860157037 < gettime()) {
    self.var_b6ac8ff654d7c55 = function_67970a7a573974f4();
    self.var_37f1486860157037 = gettime();
  }

  self.var_59c607f64e2e808e = self.var_1d99511c6ec62a39.origin + self.var_b6ac8ff654d7c55;

  if(getdvarint(@ "hash_ea04b56bf0ddb214") == 1) {
    sphere(self.var_59c607f64e2e808e, 25, (1, 0, 0));
    line(self.var_59c607f64e2e808e, self.var_1d99511c6ec62a39.origin);
  }

  self function_eb88c4e66edbc855("p2p", "goalPoint", self.var_59c607f64e2e808e);
  self function_eb88c4e66edbc855("p2p", "goalAngles", self.angles);
}

function private function_67970a7a573974f4() {
  var_a8f353d2ccca9d18 = vectornormalize2(self.origin - self.var_1d99511c6ec62a39.origin);
  endpoint = self.var_1d99511c6ec62a39.origin + var_a8f353d2ccca9d18 * 300;
  return var_a8f353d2ccca9d18 * 300;
}

function private function_ca6514bc20f7946d() {
  if(!isDefined(self.var_1d99511c6ec62a39)) {
    return 0;
  }

  if(self.var_1d99511c6ec62a39 vehicle::is_vehicle()) {
    seatids = vehicle_occupancy::function_8a8e1601e7e6610(self.var_1d99511c6ec62a39);

    if(!isDefined(seatids)) {
      return 0;
    }

    foreach(seatid in seatids) {
      player = vehicle_occupancy::function_604f6aa3a5ef5250(self.var_1d99511c6ec62a39, seatid, 0);

      if(isDefined(player)) {
        return 1;
      }
    }

    return 0;
  }

  return isalive(self.var_1d99511c6ec62a39);
}

function function_b45fb67f156ef73e() {
  self.var_1c0a13612f3f3865 = 0;

  if(!self.var_ee9de9d71096ace4) {
    return;
  }

  var_3aeade417a4fba2f = self gettagorigin("tag_tire_right_01");
  var_f4a5662829a594f2 = self gettagorigin("tag_tire_left_01");
  var_d1732ee29fa08731 = var_3aeade417a4fba2f + vectornormalize2(anglesToForward(self.angles)) * 1000;
  var_d17338e29fa09d2f = var_f4a5662829a594f2 + vectornormalize2(anglesToForward(self.angles)) * 1000;
  TRACER = trace::sphere_trace(var_3aeade417a4fba2f, var_d1732ee29fa08731, 75, self.var_be9e450693caf0f5, self.var_a285f1335840da07);
  var_839f07241de92bed = trace::sphere_trace(var_f4a5662829a594f2, var_d17338e29fa09d2f, 75, self.var_be9e450693caf0f5, self.var_a285f1335840da07);
  traceresult = spawnStruct();
  traceresult.var_7833c3090c07ee1d = 1;
  traceresult.var_d2f33b387948471b = 1;
  traceresult.vehicle = undefined;

  if(TRACER && TRACER["hittype"] != "hittype_none") {
    traceresult.var_7833c3090c07ee1d = TRACER["fraction"];

    if(TRACER["entity"] && TRACER["entity"] vehicle::is_vehicle()) {
      traceresult.vehicle = TRACER["entity"];
    }
  }

  if(var_839f07241de92bed && var_839f07241de92bed["hittype"] != "hittype_none") {
    traceresult.var_d2f33b387948471b = var_839f07241de92bed["fraction"];

    if(var_839f07241de92bed["entity"] && var_839f07241de92bed["entity"] vehicle::is_vehicle()) {
      traceresult.vehicle = var_839f07241de92bed["entity"];
    }
  }

  function_e354f1c4c3a9ffdc(traceresult);
}

function function_e354f1c4c3a9ffdc(tracedata) {
  if(tracedata.var_d2f33b387948471b == 1 && tracedata.var_7833c3090c07ee1d == 1) {
    return;
  }

  self.var_1c0a13612f3f3865 = 1;

  if(tracedata.vehicle) {
    function_614886bb7a43ad38(tracedata);
  } else {
    var_17f67da927f056d9 = tracedata.var_d2f33b387948471b <= tracedata.var_7833c3090c07ee1d;
    var_1b0ee4308a61a961 = var_17f67da927f056d9 ? tracedata.var_d2f33b387948471b : tracedata.var_7833c3090c07ee1d;
    var_d2f3eeab40166793 = math::remap(var_1b0ee4308a61a961, 0, 1, 75, 15);
    var_73f7120e062f73fe = var_17f67da927f056d9 ? var_d2f3eeab40166793 * -1 : var_d2f3eeab40166793;
    self function_eb88c4e66edbc855("p2p", "goalPoint", function_f6076023ccdb8714(var_73f7120e062f73fe));
  }

  wait 0.5;
}

function function_614886bb7a43ad38(tracedata) {
  var_85cc80849bcb5388 = tracedata.vehicle;

  if(var_85cc80849bcb5388 && var_85cc80849bcb5388 vehicle_getspeed() < 5) {
    var_fe968d2b5bd24f32 = self.angles + (0, 45, 0);
    var_7cd013fd7e1fa950 = self.angles - (0, 45, 0);
    var_d1732ee29fa08731 = self.origin + vectornormalize2(anglesToForward(var_fe968d2b5bd24f32)) * 1000;
    var_d17338e29fa09d2f = self.origin + vectornormalize2(anglesToForward(var_7cd013fd7e1fa950)) * 1000;
    TRACER = trace::sphere_trace(self.origin, var_d1732ee29fa08731, 75, self.var_be9e450693caf0f5, self.var_a285f1335840da07);
    var_839f07241de92bed = trace::sphere_trace(self.origin, var_d17338e29fa09d2f, 75, self.var_be9e450693caf0f5, self.var_a285f1335840da07);

    if(TRACER && TRACER["fraction"] == 1) {
      self function_eb88c4e66edbc855("p2p", "goalPoint", var_d1732ee29fa08731);
    } else {
      self function_eb88c4e66edbc855("p2p", "goalPoint", var_d17338e29fa09d2f);
    }

    wait 0.5;
    return;
  }

  if(tracedata.var_d2f33b387948471b < 0.2 || tracedata.var_7833c3090c07ee1d < 0.2) {
    self function_eb88c4e66edbc855("p2p", "manualSpeed", 0);
    wait 0.5;
    self function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(self vehicle_gettopspeedforward()));
    return;
  }

  to = vectorNormalize(var_85cc80849bcb5388.origin + anglesToForward(var_85cc80849bcb5388.angles) * 100);
  dotproduct = vectordot(to, anglesToForward(self.angles));
  var_73f7120e062f73fe = math::remap(abs(dotproduct), -1, 1, 45, -45);
  self function_eb88c4e66edbc855("p2p", "goalPoint", function_f6076023ccdb8714(var_73f7120e062f73fe));
  wait 0.5;
}

function private function_fe6d5c7fec35a9b2() {
  self function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(14));
  self function_eb88c4e66edbc855("p2p", "goalThreshold", 50);
  self function_eb88c4e66edbc855("p2p", "reverseForBehindGoal", 0);
  self function_eb88c4e66edbc855("p2p", "stuckTime", 1);
  self function_eb88c4e66edbc855("p2p", "stuckForcedReverseTime", 2);
  self function_eb88c4e66edbc855("p2p", "reverseGasWhileStuck", 1);
}

function private function_f0fc3a66151150e9() {
  self endon(#"death");

  while(true) {
    self waittill(#"damage", idamage, eattacker, direction_vec, damagelocation, smeansofdeath, modelname, tagname, partname, dflags, objweapon);

    if(eattacker.classname == "worldspawn") {
      continue;
    }

    foreach(player in level.players) {
      if(eattacker == player) {
        self.var_452a18d640ad9b18 = gettime() + 7000;
        function_d5b2f444279a3dde(player);
        thread function_baac36a11de343e();
        break;
      }
    }
  }
}

function private function_3a701cd14bdc7e18() {
  var_5b3203877f965b62 = distance2d(self.origin, self.var_1d99511c6ec62a39.origin);

  if(var_5b3203877f965b62 < 1500) {
    var_92ecf69c98a03b05 = self vehicle_gettopspeedforward();
    frac = mapfloat(500, 1500, 0, 1, var_5b3203877f965b62);
    var_ae6c3bcb51e28cb5 = frac * var_92ecf69c98a03b05;
    self function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(var_ae6c3bcb51e28cb5));
  }
}

function private function_f6076023ccdb8714(var_73f7120e062f73fe) {
  var_34280a7c75a10f3a = math::wrap(0, 359, self.angles[1] + var_73f7120e062f73fe);
  var_9cbbc15457833da7 = (self.angles[0], var_34280a7c75a10f3a, self.angles[2]);
  var_318cffbcbdcd018b = self.origin + anglesToForward(var_9cbbc15457833da7) * 1000;
  return var_318cffbcbdcd018b;
}

function private function_749c49dfb716a56a() {
  self endon(#"death");

  while(true) {
    self waittill(#"weapon_fired");

    if(self.enemy) {
      if(self.ridingvehicle.state == "patrol") {
        self.ridingvehicle.var_452a18d640ad9b18 = gettime() + 7000;
        self.ridingvehicle function_d5b2f444279a3dde(self.enemy);
      }

      self.ridingvehicle thread function_baac36a11de343e();
    }
  }
}

function private function_2515635471dbadcf() {
  self endon(#"death");
  thread function_446c33de5c6c0c80(self.ridingvehicle);

  while(true) {
    self waittill(#"damage", amount, attacker);

    if(attacker) {
      if(self.ridingvehicle.state == "patrol") {
        self.ridingvehicle.var_452a18d640ad9b18 = gettime() + 7000;
        self.ridingvehicle function_d5b2f444279a3dde(attacker);
      }

      self.ridingvehicle thread function_baac36a11de343e();
    }
  }
}

function private function_446c33de5c6c0c80(vehicle) {
  self waittill(#"death");
  vehicle function_baac36a11de343e();
}

function private function_7e4dcdea360587a7() {
  self endon(#"death");
  self function_2ef9eb3349906d00(100000);
  self function_630eac6fd6900a61("sat_ob_combat_capricorn_high_vis", 1);
  self.baseaccuracy = 1000;
  waitframe();
  self function_2ef9eb3349906d00(3000);
}

function private function_baac36a11de343e() {
  self notify(#"hash_9223d9e6d1aff03e");
  self endon(#"hash_9223d9e6d1aff03e");
  self endon(#"death");
  seatids = vehicle_occupancy::function_8a8e1601e7e6610(self);

  if(!isDefined(seatids)) {
    return;
  }

  foreach(seatid in seatids) {
    agent = vehicle_ai::function_b74a31eb8af242a0(self, seatid);

    if(isagent(agent)) {
      agent thread function_7e4dcdea360587a7();
    }
  }
}

function private function_e3dc36de2e5c703e() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_5260f7bebee25f57");

  while(true) {
    if(getdvarint(@ "hash_ea04b56bf0ddb214") == 1) {
      if(self.var_1c0a13612f3f3865) {
        print3d(self.origin + (0, 0, 100), "<dev string:x24>");
      } else if(self.state == "<dev string:x47>") {
        print3d(self.origin + (0, 0, 100), "<dev string:x4e>");
      } else {
        print3d(self.origin + (0, 0, 100), "<dev string:x61>");
      }

      currentspeed = self vehicle_getspeed();
      print3d(self.origin + (0, 0, 75), "<dev string:x74>" + currentspeed + "<dev string:x7c>");
    }

    waitframe();
  }
}

function private function_b2ba1c5fe7765953() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_5260f7bebee25f57");

  if(getdvarint(@ "hash_ea04b56bf0ddb214") == 1 && self.state == "<dev string:x47>") {
    for(var_404258f523c1cd0b = 0; var_404258f523c1cd0b < self.patrolpath.size; var_404258f523c1cd0b++) {
      previousindex = int(mod(var_404258f523c1cd0b - 1 + self.patrolpath.size, self.patrolpath.size));

      if(var_404258f523c1cd0b == self.var_8cadc5e84608a154) {
        sphere(self.patrolpath[var_404258f523c1cd0b], 25, (0, 1, 0));
        line(self.patrolpath[previousindex], self.patrolpath[var_404258f523c1cd0b], (0, 1, 0));
      } else {
        sphere(self.patrolpath[var_404258f523c1cd0b], 25);
        line(self.patrolpath[previousindex], self.patrolpath[var_404258f523c1cd0b]);
      }

      print3d(self.patrolpath[var_404258f523c1cd0b] + (0, 0, 30), "<dev string:x81>" + self.var_cd5a2ae180c19bb6 + "<dev string:x88>" + var_404258f523c1cd0b, (1, 1, 1), 1, 3);
    }
  }
}

# /