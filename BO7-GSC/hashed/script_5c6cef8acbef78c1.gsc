/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5c6cef8acbef78c1.gsc
**********************************************/

#using scripts\mp\zm\zm_utility.gsc;
#using script_7ebf3468c1644f46;
#using scripts\common\math;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\calloutmarkerping;

#namespace namespace_9154afce9aa785d8;

function function_4d7343cf17860004() {
  self setscriptablepartstate("turret_fx", "turret_fx_on");
  thread function_8497f937e7e1099f();
  thread function_6f070e5d11b6e804();
  self.var_fa86cbacaf912d02 = utility::spawn_script_origin();
  self.var_fa86cbacaf912d02.var_74828b8c6990f0b2 = 1;

  if(!isDefined(level.var_d17cd222751c475e)) {
    level.var_d17cd222751c475e = throttle::throttle_initialize("pluto_mg_autofire", 2);
  }

  if(!isDefined(level.var_3bcb3c1cbfd1e8fd.var_d0449be91ab49769)) {
    level.var_3bcb3c1cbfd1e8fd.var_d0449be91ab49769 = &function_3fd83d0e2e13b310;
  }
}

function private function_3fd83d0e2e13b310() {
  if(self.type == "zombie" && isDefined(self.aicategory)) {
    if(self.aicategory == "elite" || self.aicategory == "hvt") {
      return false;
    }
  }

  return true;
}

function private function_6f070e5d11b6e804() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    if(self isturretoverheated(1) || utility::function_9f2c41c1dcc8c94("single", "vehicle_unusable")) {
      self setscriptablepartstate("turret_fx", "turret_fx_off");
    } else {
      self setscriptablepartstate("turret_fx", "turret_fx_on");
    }

    waitframe();
  }
}

function private function_8497f937e7e1099f() {
  self notify(#"hash_f0761cd7d72ecfdc");
  self endon(#"hash_f0761cd7d72ecfdc");
  level endon(#"game_ended");
  self endon(#"death");
  var_bd099b14b19d612e = 0;
  vehicle = self;
  var_8b912660d02c65d2 = vehicle::get_data(%"hash_62a07b56f29782f5");
  turret = var_8b912660d02c65d2.occupancy.seatdata["gunner"].turretobjweapon;
  vehicle setturretaispread(vehicle.bundledata.var_31ae616c1f8fd4fe);
  vehicle thread function_46bf89fea453f5c7();

  while(true) {
    if(!vehicle function_a696e387e55be7f4()) {
      vehicle function_5e378584994a8a0b();
      wait 1;
      continue;
    }

    if(isDefined(turret)) {
      turret_target = vehicle function_6bcdf1b6ca7e182a();

      if(isDefined(turret_target)) {
        if(isai(turret_target) && turret_target.aicategory == "normal" && !turret_target.var_698cf8d8d4a8cbb9 && zm_cleanup_manager::function_2aa25a812d802967() <= vehicle.bundledata.var_4af57cb2bdf15875) {
          var_bd099b14b19d612e++;

          if(var_bd099b14b19d612e >= 120) {
            vehicle function_5e378584994a8a0b();
            var_bd099b14b19d612e = 0;
            wait 1;
          }

          waitframe();
          continue;
        }

        var_bd099b14b19d612e = 0;
        target_offset = function_b456e223cf63e81f(turret_target);

        if(isai(turret_target)) {
          vehicle setturrettargetEnt(turret_target, target_offset, 1);
        } else if(!isent(turret_target)) {
          vehicle setturrettargetvec(turret_target.origin + target_offset, 1);
        } else {
          vehicle setturrettargetEnt(turret_target, target_offset, 1);
        }

        wait 1.5;

        if(vehicle function_a696e387e55be7f4()) {
          vehicle.var_41dc639e7561a25a = vehicle.occupants["driver"];
          thread function_d3b34845336b343c();
          vehicle fireweapon(1);
          vehicle thread function_93b11f794f502aea();
          wait 1;
        }
      } else {
        var_bd099b14b19d612e++;

        if(var_bd099b14b19d612e >= 120) {
          vehicle function_5e378584994a8a0b();
          var_bd099b14b19d612e = 0;
          wait 1;
        }
      }
    }

    waitframe();
  }
}

function private function_d3b34845336b343c() {
  self waittill(#"vehicle_turret_fire", index, firebarrel, projectile);
  projectile.var_37bfd777035f3bd5 = 1;
}

function private function_46bf89fea453f5c7() {
  level endon(#"game_ended");
  self endon(#"death");
  vehicle = self;

  while(true) {
    if(vehicle isturretoverheated(1) && !vehicle utility::ent_flag("overheat_autofire_delay_active")) {
      vehicle thread function_280cd96e92fb175d();
    }

    waitframe();
  }
}

function private function_280cd96e92fb175d() {
  self notify(#"hash_8a0a505cc9755827");
  self endon(#"hash_8a0a505cc9755827");
  level endon(#"game_ended");
  self endon(#"death");
  utility::ent_flag_set("overheat_autofire_delay_active");
  wait self.bundledata.var_36ebae75be6fee9e;
  utility::ent_flag_clear("overheat_autofire_delay_active");
}

function private function_a696e387e55be7f4() {
  vehicle = self;

  if(vehicle.var_7493baa2cd62443 < 4) {
    return false;
  }

  if(isPlayer(vehicle.occupants["gunner"])) {
    return false;
  }

  if(!isPlayer(vehicle.occupants["driver"])) {
    return false;
  }

  if(vehicle utility::ent_flag("overheat_autofire_delay_active")) {
    return false;
  }

  return true;
}

function private function_5e378584994a8a0b() {
  level endon(#"game_ended");
  vehicle = self;
  vehicle clearturrettarget(1);
  vehicle setturrettargetlocalangles((0, 0, 0), 1);
}

function private function_6bcdf1b6ca7e182a() {
  level endon(#"game_ended");
  vehicle = self;
  turret_target = vehicle function_c9935ce7d3447ee2();

  if(!isDefined(turret_target)) {
    var_7d122e2a94f2cef5 = getaiarrayinradius(vehicle.origin, 1500, zm_utility::function_bd2c15d9f0354e97());
    turret_target = vehicle function_2684357bc8c7ecf3(var_7d122e2a94f2cef5);

    if(!isDefined(turret_target)) {
      turret_target = vehicle function_88617c8fc88b01bf(var_7d122e2a94f2cef5);
    }

    if(!isDefined(turret_target)) {
      turret_target = vehicle function_d45c58cb3d8286b7(var_7d122e2a94f2cef5);
    }
  }

  return turret_target;
}

function private function_c9935ce7d3447ee2() {
  level endon(#"game_ended");
  self endon(#"death");
  vehicle = self;
  var_e456f7da90a899c5 = [];

  if(isPlayer(vehicle.occupants["driver"])) {
    driver = vehicle.occupants["driver"];

    for(pingindex = 0; pingindex < 10; pingindex++) {
      isowner = driver calloutmarkerping::isowner(pingindex);

      if(isowner) {
        pingent = driver calloutmarkerping_getEnt(pingindex);

        if(pingent) {
          if(isai(pingent) && isalive(pingent) && pingent.team == zm_utility::function_bd2c15d9f0354e97()) {
            var_e456f7da90a899c5[var_e456f7da90a899c5.size] = pingent;
            continue;
          }

          if(pingent.type && pingent isscriptableinstance() && arraycontains([%"zm_sat_urchin_large"], pingent.type)) {
            var_e456f7da90a899c5[var_e456f7da90a899c5.size] = pingent;
          }
        }
      }
    }
  }

  return vehicle function_992d8a27261d3edd(var_e456f7da90a899c5);
}

function private function_2684357bc8c7ecf3(var_7d122e2a94f2cef5) {
  vehicle = self;
  var_a56a3831f8d577bf = [];

  foreach(var_bd2c4ac1948d79c6 in var_7d122e2a94f2cef5) {
    if(var_bd2c4ac1948d79c6.subclass == "zombie_shade" && var_bd2c4ac1948d79c6.var_c2244a336e1c23aa) {
      var_a56a3831f8d577bf[var_a56a3831f8d577bf.size] = var_bd2c4ac1948d79c6;
      continue;
    }

    if(var_bd2c4ac1948d79c6.subclass == "zombie_callisto" && distance2dsquared(var_bd2c4ac1948d79c6.origin, vehicle.origin) <= squared(500)) {
      var_a56a3831f8d577bf[var_a56a3831f8d577bf.size] = var_bd2c4ac1948d79c6;
      continue;
    }

    if(var_bd2c4ac1948d79c6.subclass == "zombie_hermes") {
      var_a56a3831f8d577bf[var_a56a3831f8d577bf.size] = var_bd2c4ac1948d79c6;
    }
  }

  return vehicle function_992d8a27261d3edd(var_a56a3831f8d577bf);
}

function private function_88617c8fc88b01bf(var_7d122e2a94f2cef5) {
  vehicle = self;
  var_4191170c276c3fbe = getentitylessscriptablearray(undefined, undefined, vehicle.origin, 3000);

  foreach(sbl in var_4191170c276c3fbe) {
    if(sbl.type != % "zm_sat_urchin_large") {
      var_4191170c276c3fbe = arrayremove(var_4191170c276c3fbe, sbl);
    }
  }

  if(vehicle vehicle_getspeed() >= 10) {
    var_aa99aeaec1cf8b2e = [];

    foreach(var_918dfe40e4ccc2a1 in var_4191170c276c3fbe) {
      if(math::within_fov_2d(vehicle gettagorigin("tag_gunner_flash1"), vehicle.angles, var_918dfe40e4ccc2a1.origin, cos(100)) && distance2dsquared(vehicle.origin, var_918dfe40e4ccc2a1.origin) >= squared(500)) {
        var_aa99aeaec1cf8b2e[var_aa99aeaec1cf8b2e.size] = var_918dfe40e4ccc2a1;
      }
    }

    turret_target = vehicle function_992d8a27261d3edd(var_aa99aeaec1cf8b2e, 0);

    if(isDefined(turret_target)) {
      return turret_target;
    }
  }

  var_a56a3831f8d577bf = [];

  foreach(var_bd2c4ac1948d79c6 in var_7d122e2a94f2cef5) {
    if(var_bd2c4ac1948d79c6.var_698cf8d8d4a8cbb9) {
      var_a56a3831f8d577bf[var_a56a3831f8d577bf.size] = var_bd2c4ac1948d79c6;
    }
  }

  a_targets = arraycombine(var_4191170c276c3fbe, var_a56a3831f8d577bf);
  return vehicle function_992d8a27261d3edd(var_a56a3831f8d577bf);
}

function private function_d45c58cb3d8286b7(var_7d122e2a94f2cef5) {
  vehicle = self;
  var_a56a3831f8d577bf = [];

  foreach(var_bd2c4ac1948d79c6 in var_7d122e2a94f2cef5) {
    if(!var_bd2c4ac1948d79c6.var_698cf8d8d4a8cbb9) {
      var_a56a3831f8d577bf[var_a56a3831f8d577bf.size] = var_bd2c4ac1948d79c6;
    }
  }

  return vehicle function_992d8a27261d3edd(var_a56a3831f8d577bf);
}

function private function_992d8a27261d3edd(var_b4dbc9b37bb761ed, var_89abc5ee22d5b0a1 = 1) {
  level endon(#"game_ended");
  self endon(#"death");
  vehicle = self;

  if(var_89abc5ee22d5b0a1) {
    var_b4dbc9b37bb761ed = function_628bac9faa9d1e86(var_b4dbc9b37bb761ed, vehicle.origin);
  } else {
    var_b4dbc9b37bb761ed = arrayrandomize(var_b4dbc9b37bb761ed);
  }

  a_targets = [];

  foreach(target in var_b4dbc9b37bb761ed) {
    var_fbd8618d7fbedb7f = anglesToForward(self.angles);
    var_f458168cec218041 = vectorNormalize(target.origin - self.origin + var_fbd8618d7fbedb7f * 30);
    dot_product = vectordot(var_fbd8618d7fbedb7f, var_f458168cec218041);

    if(dot_product > cos(45)) {
      a_targets[a_targets.size] = target;
    }
  }

  a_targets = arraycombineunique(a_targets, var_b4dbc9b37bb761ed);
  var_f1e2f97cb1ef5ea5 = squared(4500);

  foreach(target in a_targets) {
    if(distance2dsquared(target.origin, vehicle.origin) > var_f1e2f97cb1ef5ea5) {
      continue;
    }

    target_offset = function_b456e223cf63e81f(target);
    target_origin = target.origin + target_offset;
    trace = trace::ray_trace(vehicle gettagorigin("tag_gunner_flash1"), target_origin, [vehicle], undefined, 0, 0, 1);

    if(trace["hittype"] == "hittype_none") {
      return target;
    } else if(trace["hittype"] == "hittype_entity" && (trace["entity"] == target || trace["entity"].owner == target)) {
      return target;
    } else if(trace["hittype"] == "hittype_scriptable" && trace["scriptable"] == target) {
      return target;
    }

    throttle::throttle_wait_in_queue(level.var_d17cd222751c475e, vehicle);
  }
}

function private function_b456e223cf63e81f(target) {
  if(isai(target)) {
    switch (target.subclass) {
      case #"hash_615dbf7f92e4de09":
        target_offset = (0, 0, 10);
        break;
      case #"hash_2acd09119803cd7e":
        target_offset = (0, 0, 200);
        break;
      default:
        target_offset = (0, 0, 40);
        break;
    }

    return target_offset;
  }

  return (0, 0, 40);
}

function private function_93b11f794f502aea() {
  level endon(#"game_ended");
  self endon(#"death");
  vehicle = self;
  curr_time = gettime();

  if(!vehicle.tedd.var_f15a9c4c57622a9 || curr_time - vehicle.tedd.var_f15a9c4c57622a9 >= utility::function_4b74c15943231980(60)) {
    vehicle.tedd.var_f15a9c4c57622a9 = curr_time;
    vehicle utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_df3c234ed94054f7", #"hash_7c03ecd3c23d7246");
  }
}