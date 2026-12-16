/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_70843a09189799b6.gsc
**********************************************/

#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_omnvar_utility;
#using scripts\mp\emp_debuff;

#namespace namespace_7482da0ef97c9b6;

function clear() {
  emp_debuff::clear_emp(1);
}

function private function_9a290d9e2fe49276() {
  utility::function_7c10ea82c1e305b8("ddos", "disabled");

  if(getdvarint(@ "hash_10320e52e3e9ab5c", 0) == 0) {
    if(isDefined(self.occupants)) {
      if(getdvarint(@ "hash_6434c2bc75e4ba1", !isbrgamemode())) {
        occupants = vehicle_occupancy::function_8ed9bcd8e9ea74f5(self, 0);
        vehicle_omnvar::show_warning("DDoSed", occupants, vehicle::get_ref());
      }

      vehicle_occupancy::allow_movement(self, 0, 1);
      vehicle_occupancy::disable_engine();
    }
  }
}

function private function_26e7b2e184e20cd3(var_39bf183c57b8c062) {
  if(var_39bf183c57b8c062) {
    utility::function_7c10ea82c1e305b8("ddos", "neutral");
  }

  if(getdvarint(@ "hash_10320e52e3e9ab5c", 0) == 0) {
    occupants = vehicle_occupancy::function_8ed9bcd8e9ea74f5(self, 0);

    if(getdvarint(@ "hash_6434c2bc75e4ba1", !isbrgamemode())) {
      vehicle_omnvar::hide_warning("DDoSed", occupants, vehicle::get_ref());
    }

    vehicle_occupancy::allow_movement(self, 1, 1);
    vehicle_occupancy::enable_engine();

    if(occupants.size) {
      vehicle_occupancy::function_b901181db6fc2774();
    }
  }
}

function function_c0127e2aa29fa8b7() {
  if(!isDefined(self.var_ba1dad907bdda72c)) {
    self.var_ba1dad907bdda72c = 0;
  }

  self.var_ba1dad907bdda72c++;

  if(self.var_ba1dad907bdda72c == 1) {
    function_9a290d9e2fe49276();
  }
}

function function_719a8b957386c2a6(var_39bf183c57b8c062) {
  self.var_ba1dad907bdda72c--;

  if(self.var_ba1dad907bdda72c == 0) {
    function_26e7b2e184e20cd3(var_39bf183c57b8c062);
  }
}

function private function_1b7216464371dc72() {
  function_c0127e2aa29fa8b7();

  if(isDefined(self.reactivearmor)) {
    self.reactivearmordisabled = 1;
  }

  if(isDefined(self.occupants)) {
    vehicle_occupancy::allow_movement(self, 0, 0, self.var_61bbe14900381e41);
    vehicle_occupancy::function_92ebe8fd4c9a3c7e(0);
  }
}

function private function_60f16fdb9e479016(var_39bf183c57b8c062) {
  function_719a8b957386c2a6(var_39bf183c57b8c062);

  if(isDefined(self.reactivearmor)) {
    self.reactivearmordisabled = undefined;
  }

  vehicle_occupancy::allow_movement(self, 1);
  vehicle_occupancy::function_92ebe8fd4c9a3c7e(1);
  self.var_a3ee9268d358650a = undefined;
}

function private function_7b1b103aa7fb5210() {
  if(!isDefined(self.var_a3ee9268d358650a)) {
    self.var_a3ee9268d358650a = 0;
  }

  self.var_a3ee9268d358650a++;

  if(self.var_a3ee9268d358650a == 1) {
    function_1b7216464371dc72();
  }
}

function private function_79a287650c7855f1(var_39bf183c57b8c062) {
  if(!isDefined(self.var_a3ee9268d358650a)) {
    return;
  }

  self.var_a3ee9268d358650a--;

  if(self.var_a3ee9268d358650a == 0) {
    function_60f16fdb9e479016(var_39bf183c57b8c062);
  }
}

function function_7482da0ef97c9b6(hackeffect, attacker) {
  if(hackeffect.var_bdd964bba0312052) {
    thread function_b0ada8e8de0ef0e6(hackeffect);
    return;
  }

  if(isDefined(hackeffect.speedscale)) {
    thread function_dbcbd62d080e141(hackeffect);
  }
}

function private function_b0ada8e8de0ef0e6(hackeffect) {
  self notify(#"hash_db52baac53e5b246");
  self endon(#"hash_db52baac53e5b246");
  level endon(#"game_ended");
  self endon(#"death");
  function_74bb56b044d8ee81();
  self.var_dc7f55c0fbdacc8e = 1;
  function_7b1b103aa7fb5210();
  wait hackeffect.hackduration * 0.001;
  function_79a287650c7855f1(1);
  self.var_dc7f55c0fbdacc8e = undefined;
}

function private function_74bb56b044d8ee81() {
  if(self.var_dc7f55c0fbdacc8e) {
    function_79a287650c7855f1(1);
  }
}

function private function_dbcbd62d080e141(hackeffect) {
  self notify(#"hash_ad7a68dddb0811c4");
  self endon(#"hash_ad7a68dddb0811c4");
  level endon(#"game_ended");
  self endon(#"death");
  function_c823d34fdcfe2322();
  self.var_5874d4ade4d39f5c = 1;
  self.var_d92971aa060653fd = 1;
  function_c0127e2aa29fa8b7();
  hackduration = hackeffect.hackduration * 0.001;

  if(self hascomponent("p2p")) {
    if(!isDefined(self.var_cc53a6339232a74)) {
      self.var_cc53a6339232a74 = self function_24e10bf6894fa869("p2p", "manualSpeed") * 0.056818;
    }

    var_57a2a6e273ca3046 = self.var_cc53a6339232a74 * hackeffect.speedscale;
    vehicle::function_698648338e3e7b6d(var_57a2a6e273ca3046);
  } else {
    var_64995079a0bda966 = self vehicle_gettopspeedforward(1);
    var_b8b272237f683045 = var_64995079a0bda966 * hackeffect.speedscale;
    self vehicle_settopspeedforward(var_b8b272237f683045);
    var_7f602d542422fe8a = self vehicle_getspeed();

    if(var_7f602d542422fe8a > var_b8b272237f683045) {
      self vehicle_setspeedimmediate(var_b8b272237f683045);
    }
  }

  wait hackduration;

  if(self hascomponent("p2p")) {
    vehicle::function_698648338e3e7b6d(self.var_cc53a6339232a74);
    self.var_cc53a6339232a74 = undefined;
  } else if(var_64995079a0bda966) {
    self vehicle_settopspeedforward(var_64995079a0bda966);
  }

  function_719a8b957386c2a6(1);
  self.var_d92971aa060653fd = undefined;
  self.var_5874d4ade4d39f5c = undefined;
}

function private function_c823d34fdcfe2322() {
  if(self.var_5874d4ade4d39f5c) {
    function_719a8b957386c2a6(1);
  }
}

function function_75dc5d074b2b2b43(data) {
  if(isDefined(self.reactivearmor)) {
    self.reactivearmordisabled = 1;
  }

  utility::function_7c10ea82c1e305b8("ddos", "disabled");
  occupants = vehicle_occupancy::function_8ed9bcd8e9ea74f5(self, 0);
  vehicle_omnvar::show_warning("movementDisabled", occupants, vehicle::get_ref());
  vehicle_occupancy::allow_movement(self, 0, 0, self.var_61bbe14900381e41);
  vehicle_occupancy::function_92ebe8fd4c9a3c7e(0);
}

function function_c0b7001382e8c258(fromdeath) {
  if(!fromdeath) {
    utility::function_7c10ea82c1e305b8("ddos", "neutral");
  }

  if(isDefined(self.reactivearmor)) {
    self.reactivearmordisabled = undefined;
  }

  occupants = vehicle_occupancy::function_8ed9bcd8e9ea74f5(self, 0);
  vehicle_omnvar::hide_warning("movementDisabled", occupants, vehicle::get_ref());
  vehicle_occupancy::allow_movement(self, 1);
  vehicle_occupancy::function_92ebe8fd4c9a3c7e(1);
}

function function_db08eeaa2751554b(data) {
  if(utility::issharedfuncdefined(#"emp", #"onvehicleemped")) {
    self[[utility::getsharedfunc(#"emp", #"onvehicleemped")]](data);
  }

  function_7b1b103aa7fb5210();
}

function function_9bbdc002b60edf61(data) {
  if(!isDefined(data)) {
    return;
  }

  data.damage = 800;
  self dodamage(data.damage, data.attacker.origin, data.attacker, data.objweapon, "MOD_EXPLOSIVE", data.objweapon, "none", undefined, 524288, undefined);
}

function function_32d24e4014fe2829() {
  function_79a287650c7855f1(1);
}

function haywire_applied(data) {
  vehicle = data.victim;

  if(vehicle.ishaywire || vehicle.var_81ac52e14bcb4f1c) {
    return;
  }

  vehicle.ishaywire = 1;
  occupants = vehicle_occupancy::function_8ed9bcd8e9ea74f5(vehicle, 0);
  vehicle_omnvar::show_warning("shockStickAttached", occupants, vehicle vehicle::get_ref());
  vehicle.var_52dfac12181e4ef9 = vehicle vehicle_gettopspeedforward();
  vehicle.var_80f99dc346cf1422 = vehicle vehicle_gettopspeedreverse();
  vehicle vehicle_settopspeedforward(10);
  vehicle vehicle_settopspeedreverse(10);
  vehicle utility::function_7c10ea82c1e305b8("haywire", "on");
}

function haywire_cleared(data) {
  vehicle = data.victim;

  if(!isDefined(vehicle) || vehicle.var_81ac52e14bcb4f1c) {
    return;
  }

  occupants = vehicle_occupancy::function_8ed9bcd8e9ea74f5(vehicle, 0);
  vehicle_omnvar::hide_warning("shockStickAttached", occupants, vehicle vehicle::get_ref());
  maxspeedforward = vehicle vehicle_gettopspeedforward(1);
  maxspeedreverse = vehicle vehicle_gettopspeedreverse(1);
  vehicle vehicle_settopspeedforward(maxspeedforward);
  vehicle vehicle_settopspeedreverse(maxspeedreverse);
  vehicle utility::function_7c10ea82c1e305b8("haywire", "off");
}