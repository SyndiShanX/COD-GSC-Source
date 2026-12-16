/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_27af1dac0930f28e.gsc
**********************************************/

#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_occupancy;

#namespace ftue_vehicles;

function function_1c71ac87e3897bdb(vehicles) {
  if(!isDefined(vehicles)) {
    return;
  }

  foreach(vehicle in vehicles) {
    function_6b4b71332b2587ca(vehicle);
  }
}

function function_6b4b71332b2587ca(vehicle) {
  if(!isDefined(vehicle)) {
    return;
  }

  if(isDefined(vehicle.spawnfunction) && isDefined(vehicle.spawnposition) && isDefined(vehicle.spawnrotation)) {
    vehicle.vehicleentity = [[vehicle.spawnfunction]](vehicle.spawnposition, vehicle.spawnrotation);
  }

  if(isDefined(vehicle.vehicleentity)) {
    if(isDefined(vehicle.spawndestroyed)) {
      vehicle.vehicleentity function_6b72156a7d62a1db();
    }

    if(isDefined(vehicle.initialdamage)) {
      vehicle.vehicleentity dodamage(vehicle.vehicleentity.health * vehicle.initialdamage, vehicle.spawnposition);
    }

    if(isDefined(vehicle.vfxdata)) {
      vehicle.vfx = spawnscriptable(vehicle.vfxdata[0], vehicle.vfxdata[1], vehicle.vfxdata[2]);
    }

    vehicle thread function_5dbdba256b4390f9();
  }
}

function private function_5dbdba256b4390f9() {
  while(isDefined(self.vehicleentity)) {
    wait 1;
  }

  if(isDefined(self.vfx)) {
    self.vfx.origin = (0, 0, 0);
  }
}

function function_d768b4001856b5cf(position, rotation) {
  if(!vehicle::is_loaded("atv")) {
    println("<dev string:x24>");
    return;
  }

  println("<dev string:x37>");
  spawndata = spawnStruct();
  faildata = spawnStruct();
  spawndata.origin = position;
  spawndata.angles = rotation;
  vehicle = vehicle::spawn("atv", spawndata, faildata);
  return vehicle;
}

function function_fa63e379a88891c5(position, rotation) {
  if(!vehicle::is_loaded("little_bird")) {
    println("<dev string:x45>");
    return;
  }

  println("<dev string:x57>");
  spawndata = spawnStruct();
  faildata = spawnStruct();
  spawndata.origin = position;
  spawndata.angles = rotation;
  vehicle = vehicle::spawn("little_bird", spawndata, faildata);
  return vehicle;
}

function function_ca3d501699df433a(position, rotation) {
  if(!vehicle::is_loaded("tac_rover")) {
    println("<dev string:x64>");
    return;
  }

  println("<dev string:x7d>");
  spawndata = spawnStruct();
  faildata = spawnStruct();
  spawndata.origin = position;
  spawndata.angles = rotation;
  vehicle = vehicle::spawn("tac_rover", spawndata, faildata);
  return vehicle;
}

function function_a110eec9c052ad79(position, rotation) {
  if(!vehicle::is_loaded("veh9_mil_cargo_truck")) {
    println("<dev string:x91>");
    return;
  }

  println("<dev string:xac>");
  spawndata = spawnStruct();
  faildata = spawnStruct();
  spawndata.origin = position;
  spawndata.angles = rotation;
  vehicle = vehicle::spawn("veh9_mil_cargo_truck", spawndata, faildata);
  return vehicle;
}

function function_9f2df602bfd047a1(position, rotation) {
  if(!vehicle::is_loaded("veh9_suv_1996")) {
    println("<dev string:xc2>");
    return;
  }

  println("<dev string:xda>");
  spawndata = spawnStruct();
  faildata = spawnStruct();
  spawndata.origin = position;
  spawndata.angles = rotation;
  vehicle = vehicle::spawn("veh9_suv_1996", spawndata, faildata);
  return vehicle;
}

function function_c1701d2d1b46b2ac(position, speed, acceleration, yaw, hovering) {
  if(!(isDefined(self) && isDefined(position) && isDefined(speed) && isDefined(acceleration))) {
    return;
  }

  self vehicle_turnengineon();
  self vehicle_setspeed(speed, acceleration);

  if(isDefined(hovering)) {
    self sethoverparams(hovering[0], hovering[1], hovering[2]);
  }

  self setvehgoalpos(position, 1);

  if(isDefined(yaw)) {
    self setgoalyaw(yaw);
  }
}

function function_6b72156a7d62a1db(callback) {
  if(!isDefined(self)) {
    return;
  }

  self dodamage(self.health, self.origin);

  if(isDefined(callback)) {
    self thread[[callback]]();
  }
}

function function_92f94cce3bbb7327(callback) {
  if(!isDefined(self)) {
    return;
  }

  thread function_61192e318001d9c9(callback);
}

function private function_61192e318001d9c9(callback) {
  initialhealth = self.health;

  while(self.health >= initialhealth) {
    waitframe();
  }

  function_6b72156a7d62a1db(callback);
}

function function_fd33d671ed5ae45b(position, speed) {
  if(!isDefined(self)) {
    return;
  }

  thread function_3ddae5081ae3f475(position, speed);
}

function private function_3ddae5081ae3f475(position, speed = 40) {
  if(self vehicle_isphysveh()) {
    self vehphys_crash();
  }

  self vehicle_setspeed(speed, 15, 10);
  self setvehgoalpos(position, 0);

  if(soundexists("hind_helicopter_dying_loop")) {
    self playLoopSound("hind_helicopter_dying_loop");
  }

  thread function_4eb538cf26587a34();
  self waittill(#"death");
  self notify(#"hash_f116e30324aad3ff");
}

function private function_4eb538cf26587a34() {
  self endon(#"hash_f116e30324aad3ff");
  self clearlookatent();
  self setmaxpitchroll(60, 90);
  self setyawspeed(700, 200, 200);

  for(;;) {
    if(!isDefined(self)) {
      return;
    }

    irand = randomintrange(140, 170);
    self settargetyaw(self.angles[1] + irand);
    wait 0.5;
  }
}

function function_441683b10aa68b57(vehicle) {
  assert(isDefined(vehicle));
  return vehicle_occupancy::get_driver(vehicle);
}

function function_f683c144c21c87eb(modifier) {
  if(!isDefined(self) || !vehicle::is_vehicle()) {
    return;
  }

  switch (modifier) {
    case #"hash_bdb6392e8750d9b0":
      vehicle_damage::set_pre_mod_damage_callback(vehicle::get_ref(), &function_7e0c28ef68326b53);
      break;
    case #"hash_db653a4972b3c13b":
      vehicle_damage::set_pre_mod_damage_callback(vehicle::get_ref(), &function_28d76e737729e584);
      break;
    default:
      vehicle_damage::set_pre_mod_damage_callback(vehicle::get_ref(), &function_28d76e737729e584);
      break;
  }
}

function function_7e0c28ef68326b53(data) {
  if(data.inflictor == level.player) {
    data.damage = 0;
  }

  return true;
}

function function_28d76e737729e584(data) {
  return false;
}