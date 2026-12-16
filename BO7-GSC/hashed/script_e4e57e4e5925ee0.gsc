/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_e4e57e4e5925ee0.gsc
*********************************************/

#using scripts\mp\zm\systems\zm_interaction.gsc;
#using script_49e4a4c208f44b76;
#using script_54d7585f0a1791e6;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;

#namespace namespace_9154afce9aa785d8;

function function_1260164a87e7fc50() {
  level endon(#"game_ended");

  if(getdvarint(@ "hash_a5dabc3ab9c77048", 1) == 0 || isDefined(level.var_c7a7158e7899268c)) {
    return;
  }

  function_d3f2f217f6d84475();
  var_841d055bfa1a7b3a = [];

  function_e90e75da43d6045c("<dev string:x24>");

  var_daf4f89bdfd95a60 = function_65ebfb549c92931e();

  if(isDefined(var_daf4f89bdfd95a60)) {
    function_e90e75da43d6045c("<dev string:x43>");

    var_841d055bfa1a7b3a[var_841d055bfa1a7b3a.size] = var_daf4f89bdfd95a60;
    function_785db8d7fdd82659(var_841d055bfa1a7b3a);
    level.var_841d055bfa1a7b3a = var_841d055bfa1a7b3a;
  }
}

function function_d3f2f217f6d84475() {
  var_c7a7158e7899268c = spawnStruct();
  var_c7a7158e7899268c.radius = getdvarint(@ "hash_648b519561e6f130", 525);
  var_c7a7158e7899268c.height = getdvarint(@ "hash_b0bc38edcd7a69d1", 1000);
  var_c7a7158e7899268c.var_30de6c56297ed04b = getdvarint(@ "hash_1463737441a791e3", 30);
  var_c7a7158e7899268c.var_938a1b3e201fddd6 = getdvarfloat(@ "hash_9188f6fa29a3f0fe", 0.25);
  var_c7a7158e7899268c.var_5e8394078b971e20 = getdvarfloat(@ "hash_9e1e7802a19e841b", 1.25);
  var_c7a7158e7899268c.origin = getdvarvector(@ "hash_525a82df7399c544", (3876.76, -1036.16, -328.86));

  if(game_utility::getmapname() == "mp_sat_coredev_vehicle_test") {
    function_e90e75da43d6045c("<dev string:x61>");

    var_c7a7158e7899268c.origin = getdvarvector(@ "hash_1580bdbd401e5cf5", (15190, -20995, 306));
  }

  level.var_c7a7158e7899268c = var_c7a7158e7899268c;
}

function function_65ebfb549c92931e() {
  level endon(#"game_ended");
  level utility::flag_wait("zm_sat_firefly_script_garage_cs_completed");

  if(getdvarint(@ "hash_25828ed43df92efe", 1)) {
    var_7d19d6c028fd64a3 = utility::getStruct("s_garage", "targetname");
    assert(isDefined(var_7d19d6c028fd64a3), "<dev string:x84>");
    repairShed = var_7d19d6c028fd64a3;
    repairShed.radiussquared = squared(var_7d19d6c028fd64a3.radius);
    repairShed.minheight = var_7d19d6c028fd64a3.origin[2] - 200;
    repairShed.maxheight = var_7d19d6c028fd64a3.origin[2] + level.var_c7a7158e7899268c.height - 200;
    repairShed.triggertargetname = "repairShed";
  } else if(getdvarint(@ "hash_6e0894913af25102", 0)) {
    radius = level.var_c7a7158e7899268c.radius;
    origin = level.var_c7a7158e7899268c.origin;
    repairShed = spawnStruct();
    repairShed.origin = origin;
    repairShed.radiussquared = squared(radius);
    repairShed.minheight = origin[2] - 200;
    repairShed.maxheight = origin[2] + level.var_c7a7158e7899268c.height - 200;
    repairShed.triggertargetname = "repairShed";
  }

  repairShed.var_804ff35085534191 = gettime();
  repairShed.var_e81821a6777b40bb = 0;
  repairShed.var_f1ee3f9bbc84009 = 0;
  repairShed.var_a670580200d319bf = 0;
  repairShed.var_34a8572d9d76db13 = 0;

  if(!isDefined(level.var_841d055bfa1a7b3a)) {
    level.var_841d055bfa1a7b3a = [];
  }

  level.var_841d055bfa1a7b3a[level.var_841d055bfa1a7b3a.size] = repairShed;
  return repairShed;
}

function private function_785db8d7fdd82659(var_841d055bfa1a7b3a) {
  foreach(SHED in var_841d055bfa1a7b3a) {
    radius = int(sqrt(SHED.radiussquared));
    SHED.trigger = spawn("noent_volume_trigger_radius", SHED.origin - (0, 0, 200), 0, radius, level.var_c7a7158e7899268c.height);
    SHED.trigger.radiussquared = SHED.radiussquared;
    SHED.var_c65e863a653ca3c7 = 0;
    SHED thread function_853c3587b64d8fe5(SHED.trigger);
    SHED thread function_f9c48b87d90a2aef(SHED.trigger);

    thread function_fbc11a7813edc0a2(SHED.trigger);
  }
}

function private function_45dcdc40b0b6f206(trigger, vehicle) {
  time = gettime();

  if(distance2dsquared(vehicle.origin, trigger.origin) > trigger.radiussquared) {
    if(self.var_f1ee3f9bbc84009) {
      function_e90e75da43d6045c("<dev string:xb2>");

      self.var_f1ee3f9bbc84009 = 0;
      self.var_34a8572d9d76db13 = vehicle.var_64e6b9756c30f33a + getdvarint(@ "hash_cc324b5cfea792c3", 45) * 1000;
    }

    if(self.var_e81821a6777b40bb) {
      function_e90e75da43d6045c("<dev string:xd4>");

      self.var_e81821a6777b40bb = 0;
      self.var_a670580200d319bf = vehicle.lastdamagetime + 5000;
    }

    return true;
  }

  if(self.var_34a8572d9d76db13 > time) {
    function_e90e75da43d6045c("<dev string:xfc>");

    self.var_f1ee3f9bbc84009 = 1;
    return true;
  } else if(self.var_a670580200d319bf > time) {
    function_e90e75da43d6045c("<dev string:x114>");

    self.var_e81821a6777b40bb = 1;
    return true;
  }

  return false;
}

function private function_853c3587b64d8fe5(trigger) {
  level endon(#"game_ended");

  while(!isDefined(level.wonder_veh.var_64e6b9756c30f33a)) {
    function_e90e75da43d6045c("<dev string:x12a>");

    waitframe();
    continue;
  }

  while(true) {
    vehicle = level.wonder_veh;
    time = gettime();

    if(function_45dcdc40b0b6f206(trigger, vehicle)) {
      waitframe();
      continue;
    }

    if(!self.var_f1ee3f9bbc84009) {
      self.var_e81821a6777b40bb = time < vehicle.lastdamagetime + 5000;

      if(!self.var_e81821a6777b40bb) {
        if(time < vehicle.var_d45be1ebedba5514 + getdvarint(@ "hash_21d30cf352d12378", 2500)) {
          function_e90e75da43d6045c("<dev string:x160>");

          self.var_f1ee3f9bbc84009 = 1;
        }
      } else {
        function_e90e75da43d6045c("<dev string:x17c>");
      }
    } else if(vehicle.var_64e6b9756c30f33a + getdvarint(@ "hash_cc324b5cfea792c3", 45) * 1000 < time) {
      function_e90e75da43d6045c("<dev string:x194>");

      self.var_f1ee3f9bbc84009 = 0;
      vehicle.lastdamagetime = time - 5000;
    }

    waitframe();
  }
}

function private function_f9c48b87d90a2aef(trigger) {
  level endon(#"game_ended");

  while(true) {
    wait 0.1;
    vehicle = level.wonder_veh;

    if(!(isDefined(vehicle) && isDefined(vehicle.health)) || !vehicle.maxhealth) {
      function_e90e75da43d6045c("<dev string:x1ac>");

      continue;
    }

    vehicle.var_6aa51360c14cccd5 = vehicle.health / vehicle.maxhealth;

    if(!utility::flag("enable_shed_repair")) {
      function_e90e75da43d6045c("<dev string:x1e2>");

      continue;
    }

    function_e90e75da43d6045c("<dev string:x203>");

    if(!vehicle vehicle::is_vehicle() || !isDefined(vehicle.origin)) {
      function_e90e75da43d6045c("<dev string:x21d>");

      continue;
    }

    if(vehicle vehicle::get_ref() != % "hash_62a07b56f29782f5") {
      function_e90e75da43d6045c("<dev string:x254>");

      continue;
    }

    if(!ispointinvolume(vehicle.origin, trigger)) {
      function_e90e75da43d6045c("<dev string:x266>");

      continue;
    }

    if(vehicle.var_ac12f393716b424b) {
      function_e90e75da43d6045c("<dev string:x28c>");

      continue;
    }

    if(self.var_e81821a6777b40bb || self.var_f1ee3f9bbc84009) {
      if(self.var_e81821a6777b40bb) {
        function_e90e75da43d6045c("<dev string:x2a8>");
      } else {
        function_e90e75da43d6045c("<dev string:x2d1>");
      }

      if(!self.var_c65e863a653ca3c7) {
        thread function_3400dad8da46329e(vehicle);
      }

      continue;
    }

    if(level utility::flag("salvage_repair_pluto")) {
      function_e90e75da43d6045c("<dev string:x2fc>");

      continue;
    }

    if(vehicle.health >= vehicle.maxhealth) {
      function_e90e75da43d6045c("<dev string:x318>");

      continue;
    }

    if(distance2dsquared(vehicle.origin, trigger.origin) > trigger.radiussquared) {
      function_e90e75da43d6045c("<dev string:x33c>");

      continue;
    }

    vehicle.var_64e6b9756c30f33a = gettime();
    thread function_18cd0f411baaf2ea(vehicle, trigger.origin, trigger.radiussquared);
  }
}

function private function_c460094a4d0fef5d(vehicle, point, sqradius) {
  if(distance2dsquared(vehicle.origin, point) > sqradius) {
    function_e90e75da43d6045c("<dev string:x35f>");

    return false;
  }

  if(vehicle.health >= vehicle.maxhealth) {
    function_e90e75da43d6045c("<dev string:x38a>");

    return false;
  }

  if(self.var_e81821a6777b40bb) {
    function_e90e75da43d6045c("<dev string:x3b3>");

    return false;
  }

  if(self.var_f1ee3f9bbc84009) {
    function_e90e75da43d6045c("<dev string:x3dc>");

    return false;
  }

  return true;
}

function private function_18cd0f411baaf2ea(vehicle, point, sqradius) {
  level endon(#"game_ended");

  function_e90e75da43d6045c("<dev string:x407>");

  vehicle.var_ac12f393716b424b = 1;
  vehicle thread function_e8e44af278d37592();

  if(vehicle isscriptable()) {
    vehicle setscriptablepartstate("repair_audio", "on");
    vehicle setscriptablepartstate("garage_repair_vfx", "on");
  }

  while(function_c460094a4d0fef5d(vehicle, point, sqradius)) {
    vehicle function_5c7765b200e8c1d5();
    function_43afee96b40257ac(vehicle, 1, 0);
    vehicle vehicle_damage::add_health(vehicle.maxhealth / level.var_c7a7158e7899268c.var_30de6c56297ed04b * level.var_c7a7158e7899268c.var_938a1b3e201fddd6);
    wait level.var_c7a7158e7899268c.var_938a1b3e201fddd6;
    continue;
  }

  if(vehicle isscriptable()) {
    vehicle setscriptablepartstate("garage_repair_vfx", "off");

    if(vehicle.health < vehicle.maxhealth) {
      vehicle setscriptablepartstate("repair_audio", "off");
    } else {
      vehicle setscriptablepartstate("repair_audio", "complete");
    }
  }

  function_e90e75da43d6045c("<dev string:x425>");

  if(vehicle.health < vehicle.maxhealth) {
    vehicle.var_d45be1ebedba5514 = gettime();
  }

  vehicle.var_ac12f393716b424b = 0;
  self.var_f1ee3f9bbc84009 = 0;
}

function private function_915cef37956c19fe(show, var_6aa51360c14cccd5) {
  if(self.var_461bbd46ebde67fa) {
    return;
  }

  if(show) {
    if(!zm_interaction::function_f575e8a9ce7d5b58() && vehicle::is_in_vehicle()) {
      function_e90e75da43d6045c("<dev string:x43e>");

      zm_interaction::function_307c21197e0798d4(&"zm_sat_firefly/pluto_cool_title");
      zm_interaction::function_45e51da251cd5e3a(var_6aa51360c14cccd5);
    }

    return;
  }

  if(zm_interaction::function_f575e8a9ce7d5b58()) {
    function_e90e75da43d6045c("<dev string:x457>");

    zm_interaction::function_7c7ed762cd4d0333();
  }
}

function private function_5d40c7fd9e0073d6(show, var_6aa51360c14cccd5) {
  if(self.var_461bbd46ebde67fa) {
    return;
  }

  if(show) {
    if(!zm_interaction::function_f575e8a9ce7d5b58()) {
      function_e90e75da43d6045c("<dev string:x46f>");

      zm_interaction::function_307c21197e0798d4(&"zm_sat_firefly/pluto_damage_title");
    }

    zm_interaction::function_45e51da251cd5e3a(var_6aa51360c14cccd5);
    return;
  }

  if(zm_interaction::function_f575e8a9ce7d5b58()) {
    function_e90e75da43d6045c("<dev string:x486>");

    zm_interaction::function_7c7ed762cd4d0333();
  }
}

function private function_1dc65b79125b259e(show, var_6aa51360c14cccd5) {
  if(self.var_461bbd46ebde67fa) {
    return;
  }

  if(show) {
    if(!zm_interaction::function_f575e8a9ce7d5b58() && vehicle::is_in_vehicle()) {
      function_e90e75da43d6045c("<dev string:x49c>");

      zm_interaction::function_307c21197e0798d4(&"zm_sat_firefly/pluto_r_caption");
      zm_interaction::function_45e51da251cd5e3a(var_6aa51360c14cccd5);
    }

    return;
  }

  if(zm_interaction::function_f575e8a9ce7d5b58()) {
    function_e90e75da43d6045c("<dev string:x4b0>");

    zm_interaction::function_7c7ed762cd4d0333();
  }
}

function private function_e8e44af278d37592(vehicle) {
  level endon(#"game_ended");

  while(self.var_ac12f393716b424b) {
    for(i = 0; i < level.players.size; i++) {
      if(level.players[i].vehicle.bundlename == % "hash_62a07b56f29782f5") {
        level.players[i] function_93eb821a3c11d075(1, self.var_6aa51360c14cccd5);
        continue;
      }

      level.players[i] function_93eb821a3c11d075(0, self.var_6aa51360c14cccd5);
    }

    waitframe();
  }

  for(i = 0; i < level.players.size; i++) {
    level.players[i] function_93eb821a3c11d075(0, self.var_6aa51360c14cccd5);
  }
}

function private function_3400dad8da46329e(vehicle) {
  level endon(#"game_ended");

  while(self.var_f1ee3f9bbc84009) {
    for(i = 0; i < level.players.size; i++) {
      if(level.players[i].vehicle.bundlename == % "hash_62a07b56f29782f5") {
        level.players[i] function_915cef37956c19fe(1, vehicle.var_6aa51360c14cccd5);
        continue;
      }

      level.players[i] function_915cef37956c19fe(0, vehicle.var_6aa51360c14cccd5);
    }

    function_8bfa93984ea696b0(vehicle);
    self.var_c65e863a653ca3c7 = 1;
    waitframe();
  }

  while(self.var_e81821a6777b40bb) {
    for(i = 0; i < level.players.size; i++) {
      if(level.players[i].vehicle.bundlename == % "hash_62a07b56f29782f5") {
        level.players[i] function_5d40c7fd9e0073d6(1, vehicle.var_6aa51360c14cccd5);
        continue;
      }

      level.players[i] function_5d40c7fd9e0073d6(0, vehicle.var_6aa51360c14cccd5);
    }

    self.var_c65e863a653ca3c7 = 1;
    waitframe();
  }

  for(i = 0; i < level.players.size; i++) {
    level.players[i] function_915cef37956c19fe(0, vehicle.var_6aa51360c14cccd5);
    level.players[i] function_5d40c7fd9e0073d6(0, vehicle.var_6aa51360c14cccd5);
  }

  self.var_c65e863a653ca3c7 = 0;
}

function private function_93eb821a3c11d075(visible, var_6aa51360c14cccd5) {
  function_e90e75da43d6045c("<dev string:x4c3>" + visible);

  function_1dc65b79125b259e(visible, var_6aa51360c14cccd5);
}

function private function_791504b7932b7a7d(var_d74b0bb7139b61ef) {
  return var_d74b0bb7139b61ef * 0.001;
}

function private function_8bfa93984ea696b0(vehicle) {
  currenttime = function_791504b7932b7a7d(gettime());
  var_903c9aa679ee4fe3 = function_791504b7932b7a7d(vehicle.var_64e6b9756c30f33a);
  var_d53798471ea8e125 = currenttime - var_903c9aa679ee4fe3;
  var_e484acb9f2ba4d25 = ceil(var_903c9aa679ee4fe3 + getdvarint(@ "hash_cc324b5cfea792c3", 45) - currenttime);

  for(i = 0; i < level.players.size; i++) {
    if(level.players[i] zm_interaction::function_f575e8a9ce7d5b58() && level.players[i] vehicle::is_in_vehicle()) {
      level.players[i] zm_interaction::function_307c21197e0798d4(&"zm_sat_firefly/pluto_cool_title", var_e484acb9f2ba4d25);
      level.players[i] zm_interaction::function_45e51da251cd5e3a(vehicle.var_6aa51360c14cccd5);
    }
  }
}

function private function_5c7765b200e8c1d5() {
  self.var_6aa51360c14cccd5 = self.health / self.maxhealth;

  function_e90e75da43d6045c("<dev string:x4e3>" + self.var_6aa51360c14cccd5);

  for(i = 0; i < level.players.size; i++) {
    if(level.players[i] zm_interaction::function_f575e8a9ce7d5b58() && level.players[i] vehicle::is_in_vehicle()) {
      level.players[i] zm_interaction::function_45e51da251cd5e3a(self.var_6aa51360c14cccd5);
    }
  }
}

function private function_999744ffddb8cad3() {
  currenttime = gettime();

  if(currenttime - 4000 > self.var_804ff35085534191) {
    function_e90e75da43d6045c("<dev string:x4f5>");

    var_9436e120295fed17 = "veh_pluto_repair_start";
    playsoundatpos(self.origin + (0, 0, 75), var_9436e120295fed17);
    self.var_804ff35085534191 = currenttime;
  }
}

function private function_fbc11a7813edc0a2(trigger) {
  level endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_a2efa748b708441d") == 1) {
      sphere(trigger.origin, level.var_c7a7158e7899268c.radius, (1, 1, 1));
    }

    waitframe();
  }
}

function private function_e90e75da43d6045c(message) {
  if(getdvarint(@ "hash_30a47bd07405bb23") == 1) {
    println(message);
  }
}

# /