/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5f501fbedf0953f.gsc
*********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using script_353e34c229ca1589;
#using script_5c67a8e3564266df;
#using scripts\common\spatial_zone_container.gsc;
#using script_7b1e082b2533e255;
#using script_96d3ed6f46e10f4;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\trace;
#using scripts\common\turret;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_aianim;
#using scripts\common\vehicle_code;
#using scripts\common\vehicle_interact;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_paths;
#using scripts\common\vehicle_roads;
#using scripts\common\vehicle_spawn;
#using scripts\mp\mp_agent;
#using scripts\mp\supers;

#namespace namespace_f384a0805440e6ab;

function function_8d04b6e332b104af() {
  activityvariantdefinition = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.var_a0646ea679e6a7ef = [];
  self.var_4f13b854ede001b3 = [];
  self.var_8dddd9255c93bd16 = [];
  self.var_24bfbee1af3220e3 = undefined;
  self.var_c4ba58fd936d79f1 = utility::getStruct(self.varianttag, "targetname");

  if(!self.var_c4ba58fd936d79f1) {
    throw ("Failed to find a struct with targetname: " + self.varianttag);
    return;
  }

  self.var_24bfbee1af3220e3 = function_2cde605d1452364a();
  assert(isDefined(self.var_24bfbee1af3220e3), "<dev string:x24>");
  function_18aa3d573c074e82(activityvariantdefinition);

  if(!isDefined(self.var_c4ba58fd936d79f1)) {
    assertmsg("<dev string:x4e>" + self.varianttag + "<dev string:x88>");
    return;
  }

  self.var_9b040b9c079e0aed = "sg_" + self.varianttag;

  if(!isDefined(function_ff2498f19618e5fa(self.var_9b040b9c079e0aed))) {
    stealthinitgroup(self.var_9b040b9c079e0aed);
  }

  iprintln("<dev string:x96>" + self.varianttag);

  var_a3ac6fb908f611b0 = undefined;
  self.var_d5ed03421f78dd64 = 0;
  self.var_f904fd9fe7b07a23 = 0;
  self.var_4b022c263b60c3d2 = [];
  self.var_89beb560ea6582d0 = self.defaultspeed;
  spatial_zone_container::function_11cd1f1428a0af78(0, &function_bea00b6807a5c751);
  self.var_4b022c263b60c3d2 = function_fe7ac887330b2634(var_a3ac6fb908f611b0);
  self.var_a0646ea679e6a7ef = arraycombine(self.var_a0646ea679e6a7ef, self.var_4b022c263b60c3d2);
  self.var_d5ed03421f78dd64 = self.var_a0646ea679e6a7ef.size;
  self.spawned_vehicles = self.var_a0646ea679e6a7ef;
  self.var_4b022c263b60c3d2 = utility::array_sort_by_script_index(self.var_4b022c263b60c3d2);

  foreach(var_d2b4492f50b7f3b7 in self.var_4b022c263b60c3d2) {
    var_d2b4492f50b7f3b7 thread function_d3546d9428bf0e4c(self);
    var_d2b4492f50b7f3b7 thread namespace_fc551ddb42d30e0b::function_2159092914a60ce0();
  }

  thread function_55ef927f56f1bebe();
  namespace_fc551ddb42d30e0b::function_9cdbb19f45afeec3();
  self.var_e814baa69305ee8a = namespace_fc551ddb42d30e0b::function_8ccf719b775fd5a0(self.var_4b022c263b60c3d2);

  foreach(veh in self.var_a0646ea679e6a7ef) {
    foreach(rider in veh.riders) {
      rider.lastvehicle = veh;
    }
  }

  activity_instance_common::function_46135a69bddfec2c(self);
}

function function_18aa3d573c074e82(var_9d6023f5007b33a6) {
  if(utility::issharedfuncdefined(#"hash_3d4481e54c199ae4", #"hash_a9b37ef5c1f86827")) {
    utility::callsharedfunc(#"hash_3d4481e54c199ae4", #"hash_a9b37ef5c1f86827", var_9d6023f5007b33a6);
  }

  self.ai_team = var_9d6023f5007b33a6.aiteam ?? "team_hundred_ninety";
  self.slowspeed = var_9d6023f5007b33a6.slowspeed ?? 12;
  self.highspeed = var_9d6023f5007b33a6.highspeed ?? 25;
  self.var_e90fa0d985dd486d = var_9d6023f5007b33a6.var_e90fa0d985dd486d ?? "ob_sat_items_activity_armoredconvoy_green";
  self.var_45008a5d7d3b0506 = var_9d6023f5007b33a6.var_45008a5d7d3b0506 ?? "ob_sat_items_activity_armoredconvoy_yellow";
  self.var_ef091d37dff54373 = var_9d6023f5007b33a6.var_ef091d37dff54373 ?? "sat_ob_loot_cache";
  self.var_8c0b9efa3145cbb4 = istrue(var_9d6023f5007b33a6.var_8c0b9efa3145cbb4);
  self.disablecaralarm = var_9d6023f5007b33a6.disablecaralarm;
  self.var_85991905917e913d = 0;
  self.var_6659ca8173670617 = var_9d6023f5007b33a6.var_6659ca8173670617 ?? "EXIT_VEHICLE";
  self.defaultspeed = self.slowspeed;
  self.var_7d7a32be78c7fc98 = [];

  for(i = 0; i < var_9d6023f5007b33a6.convoyvehicles.size; i++) {
    self.var_7d7a32be78c7fc98[i] = spawnStruct();
    self.var_7d7a32be78c7fc98[i].riderencounter = "ai_encounter:" + var_9d6023f5007b33a6.convoyvehicles[i].variant_object.riderencounter;
    self.var_7d7a32be78c7fc98[i].vehicleref = var_9d6023f5007b33a6.convoyvehicles[i].variant_object.vehicle;
  }

  targetindex = int(var_9d6023f5007b33a6.convoyvehicles.size / 2);
  var_7c9e908ff3a29665 = spawnStruct();
  var_7c9e908ff3a29665.riderencounter = "ai_encounter:" + var_9d6023f5007b33a6.var_83e013bcaf310285.riderencounter;
  var_7c9e908ff3a29665.vehicleref = var_9d6023f5007b33a6.var_83e013bcaf310285.vehicle;
  var_7c9e908ff3a29665.istarget = 1;
  arrayinsert(self.var_7d7a32be78c7fc98, var_7c9e908ff3a29665, targetindex);
}

function function_21f6ca10114ad007() {
  thread function_590fcbda347d8e04();
  thread function_9f5fb0faf43d34d9();
  thread function_ecbc6d95a98440c5();
  thread function_d79ac4eb8455ae56();
  thread function_4df5530d6d47e64b();
  thread function_5e4990b026365792();
  self.var_83e013bcaf310285 thread function_238b24b3bfaa0d87();
  self.var_83e013bcaf310285 thread function_5d41add3b5ee8b9d();
  namespace_fc551ddb42d30e0b::function_9846981f8d3b8539(self.var_83e013bcaf310285);
}

function function_aa78d0adc78609ef() {
  namespace_fc551ddb42d30e0b::function_27eb33c611286cd9(self.var_e814baa69305ee8a);

  if(isDefined(self.var_a0646ea679e6a7ef)) {
    foreach(vehicle in self.var_a0646ea679e6a7ef) {
      vehicle notify(#"hash_39988b7639fb364e");
      vehicle thread function_4832643e350f6a9(self);
    }
  }
}

function function_65cf1a7814dc05cc() {
  var_20b16b5f9272dea9 = self.var_9c4a0b2cae577c1b ?? [];

  foreach(request_id, var_aefbdf457b5e7280 in var_20b16b5f9272dea9) {
    function_64ac8c4e752f4dca(request_id, 1);
  }

  if(isDefined(self.var_8dddd9255c93bd16)) {
    foreach(loot_cache in self.var_8dddd9255c93bd16) {
      loot_cache thread namespace_20068dc888f24d36::function_16f13e7feb0abb24(3000, 30);
    }
  }

  thread namespace_76de21d55cf80789::function_cb88eba0bb17a5e4();

  if(isDefined(self.spawned_vehicles)) {
    foreach(vehicle in self.spawned_vehicles) {
      if(!vehicle.istarget) {
        vehicle thread namespace_20068dc888f24d36::function_16f13e7feb0abb24(3000, 30);
      }
    }
  }
}

function private function_f7dc0060fe39189e(var_2ce6b8a691499a8) {
  newarray = [];

  foreach(var_bb002b9a21dfc5dc in var_2ce6b8a691499a8) {
    if(!isalive(var_bb002b9a21dfc5dc) || !isalive(var_bb002b9a21dfc5dc.driver)) {
      continue;
    }

    newarray[newarray.size] = var_bb002b9a21dfc5dc;
  }

  return newarray;
}

function private function_4df5530d6d47e64b() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(self.var_4b022c263b60c3d2.size > 1) {
    self.var_a0646ea679e6a7ef = function_f7dc0060fe39189e(self.var_a0646ea679e6a7ef);
    self.var_4b022c263b60c3d2 = function_f7dc0060fe39189e(self.var_4b022c263b60c3d2);
    waitframe();
  }

  self notify(#"hash_da54f22db5499e74");
}

function private function_ecbc6d95a98440c5() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  if(self.var_6659ca8173670617 == "EXIT_VEHICLE") {
    utility::waittill_any("under_attack", "ai_combat");
    function_38609742a95bdd48();
    return;
  }

  if(issubstr(self.var_6659ca8173670617, "KEEP_DRIVING")) {
    msg = utility::waittill_any_in_array_return(["under_attack", "ai_combat"]);
    function_247a8d955d90097b(self.highspeed);
  }
}

function function_d79ac4eb8455ae56() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"ai_combat");

  while(true) {
    foreach(ai in self.var_4f13b854ede001b3) {
      if(isalive(ai) && ai isincombat()) {
        self.var_ea5b7a595a1f4f3 = 1;
        self notify(#"ai_combat");
      }
    }

    waitframe();
  }
}

function function_a02484466dfd0cdb() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  centerpoint = undefined;

  if(isalive(self.var_83e013bcaf310285)) {
    centerpoint = self.var_83e013bcaf310285.origin;
  }

  return centerpoint;
}

function function_590fcbda347d8e04() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  ai_array = self.var_4f13b854ede001b3;

  while(true) {
    ai_array = utility::array_removedead_or_dying(ai_array);

    if(ai_array.size <= 3) {
      break;
    }

    wait 1;
  }

  foreach(veh in self.var_a0646ea679e6a7ef) {
    params = spawnStruct();
    params.activity_instance = self;
    params.players = self.playerparticipants;
    veh callback::callback("veh_on_convoy_ended", params);
  }

  var_a667c5742cfca282 = function_46f9072493651dc9(self.var_a0646ea679e6a7ef);

  if(var_a667c5742cfca282.size > 0) {
    if(utility::issharedfuncdefined(#"hash_3d4481e54c199ae4", #"playvehdestroyedvo")) {
      utility::callsharedfunc(#"hash_3d4481e54c199ae4", #"playvehdestroyedvo", self, 1);
    }
  } else if(utility::issharedfuncdefined(#"hash_3d4481e54c199ae4", #"playvehdestroyedvo")) {
    utility::callsharedfunc(#"hash_3d4481e54c199ae4", #"playvehdestroyedvo", self);
  }

  waitframe();
  namespace_20068dc888f24d36::function_894ac80e038636c5("wcaconvoysuccess", undefined, undefined, undefined, undefined, &function_ed9347a0bc4b0d2b);
  activity_instance_common::endactivity(self, 1);
}

function function_5e4990b026365792() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_83e013bcaf310285 endon(#"death");
  self.var_83e013bcaf310285 waittill(#"hash_90c0d471c901c942", var_600ad0b82118b15f);
  activity_participation::function_bc67362dace4370c(self, var_600ad0b82118b15f);
  waitframe();
  namespace_20068dc888f24d36::function_894ac80e038636c5("wcaconvoysuccess", undefined, undefined, undefined, undefined, &function_ed9347a0bc4b0d2b);
  activity_instance_common::endactivity(self, 1);
}

function private function_238b24b3bfaa0d87() {
  self endon(#"death");
  wait 0.1;

  for(var_600ad0b82118b15f = vehicle_occupancy::get_driver(self, 1); !isPlayer(var_600ad0b82118b15f); var_600ad0b82118b15f = vehicle_occupancy::get_driver(self, 1)) {
    wait 0.1;
  }

  self notify(#"hash_90c0d471c901c942", var_600ad0b82118b15f);
}

function private function_5d41add3b5ee8b9d() {
  self endon(#"death");
  var_4727ad04ca8f2e00 = undefined;

  while(!var_4727ad04ca8f2e00) {
    waitframe();

    foreach(rider in self.riders) {
      if(rider.using_vehicle_turret) {
        var_4727ad04ca8f2e00 = rider;
        break;
      }
    }
  }

  var_4727ad04ca8f2e00 endon(#"death");
  self waittill(#"hash_90c0d471c901c942");

  if(var_4727ad04ca8f2e00.using_vehicle_turret) {
    var_4727ad04ca8f2e00 kill();
  }
}

function function_ed9347a0bc4b0d2b(var_73f4f05f29c6770a) {
  if(var_73f4f05f29c6770a == "wcaconvoysuccess_kagan" || var_73f4f05f29c6770a == "wcaconvoysuccess_razor") {
    return ["wcaconvoyclapback"];
  }
}

function private function_9f5fb0faf43d34d9() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"under_attack");
  self endon(#"hash_e8f0709128e49dd2");
  self endon(#"hash_515b5bdfddc2a3f3");

  while(!self.var_b472256ca5164546) {
    array = self.var_a0646ea679e6a7ef;

    foreach(member in array) {
      if(isDefined(member)) {
        players = player_utility::script_getplayersinradius(member.origin, 1500);

        if(players.size > 0) {
          foreach(player in players) {
            if(!player.notarget) {
              var_8eba82ead0f19157 = trace::ray_trace_passed(player getEye(), member.origin + (0, 0, 30), [player, member]);

              if(var_8eba82ead0f19157 == 1) {
                if(utility::issharedfuncdefined(#"hash_3d4481e54c199ae4", #"playengagevo")) {
                  utility::callsharedfunc(#"hash_3d4481e54c199ae4", #"playengagevo", self, 1, player);
                }

                self notify(#"hash_e8f0709128e49dd2");
                break;
              }
            }
          }
        }
      }
    }

    wait 1;
  }
}

function private function_7042ad6e488f911e() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"reached_path_end");
  wait 5;

  while(self.var_a0646ea679e6a7ef.size > 0) {
    if(self.var_e814baa69305ee8a.var_f3a3f0dcebe63aa6) {
      wait 0.1;
      continue;
    }

    foreach(vehicle in self.var_a0646ea679e6a7ef) {
      if(isDefined(vehicle)) {
        if(!isDefined(vehicle.lastposition)) {
          vehicle.lastposition = vehicle.origin;
          vehicle.stucktime = 0;
          continue;
        }

        var_4a9cacebf4290aee = vehicle.lastposition - vehicle.origin;
        difference = length2d(var_4a9cacebf4290aee);

        if(difference < 15) {
          vehicle.stucktime += 0.1;

          sphere(vehicle.origin, 50, (1, 0, 0), 0, 100);
        } else {
          vehicle.stucktime = 0;
        }

        drawdebug = getdvarint(@ "hash_67411f60c7ab4996", 0) > 0;

        if(drawdebug && vehicle.stucktime > 0) {
          print3d(vehicle getcentroid() + (0, 0, 100), string(vehicle.stucktime), (1, 1, 0), 1, 1, 1, 0);
        }

        if(vehicle.stucktime > 2) {
          vehicle thread function_73e24f6541b45003(self);
          self.var_a0646ea679e6a7ef = arrayremove(self.var_a0646ea679e6a7ef, vehicle);
        }

        vehicle.lastposition = vehicle.origin;
      }
    }

    wait 0.1;
  }
}

function private function_38609742a95bdd48() {
  var_22f2ba557caf1adf = self.var_a0646ea679e6a7ef;
  self.var_b472256ca5164546 = 1;

  foreach(vehicle in var_22f2ba557caf1adf) {
    if(!vehicle.var_a5f34fcc4fb8b328) {
      vehicle notify(#"engage");
      vehicle thread function_73e24f6541b45003(self);
    }

    n_wait = randomfloatrange(0.5, 1.1);
    wait n_wait;
  }
}

function private function_4832643e350f6a9(activityinstance) {
  self function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(0));
  self vehicle_setspeedimmediate(0, 1, 1);
  self vehicle_cleardrivingstate();

  if(self hascomponent("p2p")) {
    self removecomponent("p2p");
  }

  if(self hascomponent("path")) {
    self removecomponent("path");
  }

  if(self hascomponent("animator")) {
    self removecomponent("animator");
  }

  self vehphys_parkingbrake(1);

  if(activityinstance.var_e814baa69305ee8a) {
    activityinstance.var_e814baa69305ee8a.vehicles = arrayremove(activityinstance.var_e814baa69305ee8a.vehicles, self);
  }

  waitframe();

  if(self.riders.size) {
    if(activityinstance.var_8c0b9efa3145cbb4) {
      function_64ac8c4e752f4dca(self.var_7cb62ed461d8c370, 1);
      activityinstance namespace_76de21d55cf80789::function_1010ba035d94f9f1(self.var_7cb62ed461d8c370);
    }

    thread function_2980881f26c2e690();
    self endon(#"death");
    utility::waittill_notify_or_timeout("unloaded", 8);
    namespace_fc551ddb42d30e0b::function_1135e2200e03c5c5();
    thread namespace_fc551ddb42d30e0b::function_8d8088d29dcb67a2();
  }

  self.var_1f9d76cca64c48f6 = undefined;
  self.var_a5f34fcc4fb8b328 = 1;
  vehicle_occupancy::set_team(self, "neutral");
  function_ad7acf0db34cc62(self, 1);
  self notify(#"hash_7217903c2841edc2");
  self vehicleclearanims();
  self vehphys_parkingbrake(0);
}

function private function_73e24f6541b45003(activityinstance) {
  crash_speed = self vehicle_getspeed();
  var_b363a8cdd38c8d76 = randomfloatrange(150, 225);
  var_8c8c13c3c3a794e1 = randomfloatrange(15, 30);
  var_21de78005a63c185 = utility::cointoss() ? -1 * var_8c8c13c3c3a794e1 : var_8c8c13c3c3a794e1;
  var_287dd1eda5e53859 = (var_b363a8cdd38c8d76, 0, 0);
  var_bfa40987498bbd16 = self.angles + (0, var_21de78005a63c185, 0);
  var_84fbfb33b1b6b884 = self.origin + rotatevector(var_287dd1eda5e53859, var_bfa40987498bbd16);
  var_84fbfb33b1b6b884 = getgroundposition(var_84fbfb33b1b6b884, 128);
  self notify(#"hash_89cb3aad9261cf8a");
  self stoppath();
  self removecomponent("path");
  waitframe();
  self function_eb88c4e66edbc855("p2p", "throttleSpeedFarBelow", 1);
  self function_eb88c4e66edbc855("p2p", "throttleSpeedFarAbove", 4);
  self function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(crash_speed));
  self function_eb88c4e66edbc855("p2p", "goalPoint", var_84fbfb33b1b6b884);
  self function_eb88c4e66edbc855("p2p", "goalThreshold", 50);
  self function_eb88c4e66edbc855("p2p", "brakeAtGoal", 1);
  utility::waittill_any_timeout(2, "goal", "near_goal", "path_blocked");
  function_4832643e350f6a9(activityinstance);
}

function private function_d327ab4c0ad1af1(target, turretindex) {
  if(!isalive(target)) {
    return false;
  }

  if(target.notarget) {
    return false;
  }

  if(target.inlaststand) {
    return false;
  }

  if(target supers_mp::function_60dbd7e2f1b02c22()) {
    return false;
  }

  return true;
}

function function_fe7ac887330b2634(var_1ebf041fca0a7187, var_51e40484914ec439) {
  vehiclearray = [];
  spawndata = spawnStruct();
  spawndata.angles = self.var_24bfbee1af3220e3.angles;
  spawndata.team = self.ai_team;
  spawndata.initai = 1;
  spawndata vehicle_spawn::prevent_respawn();
  spawndata.var_499a16b493ff31ed = 1;
  spawndata.triggerrecycle = 1;
  offsetdirection = vectorNormalize(anglesToForward(self.var_24bfbee1af3220e3.angles) * (1, 1, 0));
  offsetstep = 640;
  var_ca9d60fd667eb5c1 = [%"hash_e2d0d366f55399e"];
  self.vehicle_ref = var_51e40484914ec439 ?? utility::array_random(var_ca9d60fd667eb5c1);
  self.var_3c36dd21087ec828 = [];

  for(index = 0; index < self.var_7d7a32be78c7fc98.size; index++) {
    var_77c8c5497c88f2e4 = randomfloatrange(10, 35);
    var_1b299177a948cca7 = offsetstep + var_77c8c5497c88f2e4;
    spawndata.origin = self.var_24bfbee1af3220e3.origin - offsetdirection * index * var_1b299177a948cca7 + (0, 0, 100);
    vehicle = undefined;
    self.var_3c36dd21087ec828[index] = spawnStruct();

    if(utility::issharedfuncdefined(#"hash_3d4481e54c199ae4", #"hash_a3a16920ec351b48")) {
      vehicle = utility::callsharedfunc(#"hash_3d4481e54c199ae4", #"hash_a3a16920ec351b48", self.var_7d7a32be78c7fc98[index].vehicleref, spawndata);
    } else {
      vehicle = vehicle::spawn(self.var_7d7a32be78c7fc98[index].vehicleref, spawndata);
    }

    assert(isDefined(vehicle), "<dev string:xb7>");
    vehicle forcenetfieldhighlod(1);
    vehicle.riders = [];
    vehicle.unloadque = [];
    vehicle.unload_group = "all";
    vehicle utility::ent_flag_init("armored_convoy_spawned");
    vehicle vehicle_aianim::handle_attached_guys();
    turrets = vehicle::get_turrets(vehicle);

    if(turrets.size > 0) {
      var_dc5156131000b997 = getarraykey(turrets, 0);
      vehicle.mgturret = [];
      vehicle.mgturret[0] = turrets[var_dc5156131000b997];
      vehicle turret::function_2e0a246d12d5e047(&function_d327ab4c0ad1af1);
      vehicle turret::function_40a195262f7f99ab(1, level.teamnamelist);
      vehicle.var_8d709d1797b48f07 = 1;
    }

    function_e0b8200dca0a89dd(self, self.var_3c36dd21087ec828[index], spawndata.origin, index, vehicle);
    assert(self.var_3c36dd21087ec828[index].var_20b91e17abb8a3a8.size > 0, "<dev string:xd6>");
    vehicledata = vehicle::get_data(self.var_7d7a32be78c7fc98[index].vehicleref);

    if(self.var_3c36dd21087ec828[index].var_20b91e17abb8a3a8.size > vehicledata.aiseats.size) {
      errormsg = "Error - AI encounter " + self.var_7d7a32be78c7fc98[index].riderencounter;
      errormsg = errormsg + " spawned " + self.var_3c36dd21087ec828[index].var_20b91e17abb8a3a8.size;
      errormsg = errormsg + " riders, but vehicle " + self.var_7d7a32be78c7fc98[index].vehicleref;
      errormsg = errormsg + " has only " + vehicledata.aiseats.size + " seats!";
      assertmsg(errormsg);
    }

    vehicle.script_index = index;
    vehicle.var_3a92d7abfab8b5d9 = 0;
    vehicle.var_1f9d76cca64c48f6 = 1;

    if(self.disablecaralarm) {
      vehicle.playedcaralarm = 1;
    }

    vehicle.var_a5f34fcc4fb8b328 = 0;
    vehicle_occupancy::set_team(vehicle, "team_hundred_ninety");
    function_ad7acf0db34cc62(vehicle, 0);
    vehicle setscriptablepartstate(#"single", #"vehicle_unusable_pingable");

    if(utility::issharedfuncdefined(#"hash_3d4481e54c199ae4", #"hash_e74a4c4cb94d0ad0")) {
      vehicle.lootcache = utility::callsharedfunc(#"hash_3d4481e54c199ae4", #"hash_e74a4c4cb94d0ad0", vehicle);
    }

    vehicle function_ea01347b46439aec();
    vehicle thread function_73900cd658e021db(self);
    vehicle thread function_45d9569deceffca(self);
    vehicle thread function_374161e48b410415(self);
    thread activity_participation::function_d041ee0ec570299d(vehicle);

    if(self.var_7d7a32be78c7fc98[index].istarget) {
      vehicle.istarget = 1;
      self.var_83e013bcaf310285 = vehicle;
      vehicle utility::ent_flag_set("vehicle_paths_scripted_speed");
    }

    vehiclearray[vehiclearray.size] = vehicle;
    waitframe();
  }

  if(utility::issharedfuncdefined(#"hash_f339f0b3bf8981c5", #"hash_a47d42c814ab1e20")) {
    [[utility::getsharedfunc(#"hash_f339f0b3bf8981c5", #"hash_a47d42c814ab1e20")]](self);
  }

  return vehiclearray;
}

function function_2cde605d1452364a() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_ca257099ad30b077 = self.var_c4ba58fd936d79f1 game_utility_mp::get_linked_vehicle_nodes();
  var_ca257099ad30b077 = arrayrandomize(var_ca257099ad30b077);

  foreach(startnode in var_ca257099ad30b077) {
    player = function_47c86977a18df38b(level.players, startnode.origin, 1500);

    if(isDefined(player)) {
      continue;
    }

    players = player_utility::script_getplayersinradius(startnode.origin, 3000);

    if(players.size == 0) {
      return startnode;
    }

    foreach(player in players) {
      var_8eba82ead0f19157 = trace::ray_trace_passed(player getEye(), startnode.origin + (0, 0, 30), [player]);

      if(var_8eba82ead0f19157 == 0) {
        return startnode;
      }
    }
  }

  return utility::array_random(var_ca257099ad30b077);
}

function function_374161e48b410415(activityinstance) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  self endon(#"death");
  self endon(#"entitydeleted");
  self endon(#"hash_7217903c2841edc2");

  while(!isDefined(self.driver)) {
    iprintln("<dev string:xeb>");

    waitframe();
  }

  msg = utility::waittill_any_ents_return(self.driver, "death", self, "damage_heavy");
  self notify(#"hash_8fac0587f6284d6b");
  thread function_a01d1e725ab15d94(activityinstance);
  activityinstance.var_a0646ea679e6a7ef = arrayremove(activityinstance.var_a0646ea679e6a7ef, self);
}

function function_73900cd658e021db(activityinstance) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  self endon(#"death");
  self endon(#"entitydeleted");
  self endon(#"hash_8fac0587f6284d6b");
  self endon(#"engage");
  var_2747cdcc610c7fd4 = [];
  n_distance = 16000000;

  if(!isDefined(activityinstance.var_35f3ffa518fd410e)) {
    activityinstance.var_35f3ffa518fd410e = 0;
  }

  while(true) {
    if(self.isdestroyed) {
      return;
    }

    self waittill(#"damage", amount, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(isPlayer(attacker) && spatial_zone_container::function_c6b163965cbc2caa(attacker, activityinstance, "Awareness_Zone")) {
      activity_participation::function_bc67362dace4370c(activityinstance, attacker, "PlayerJoinedDamage");
    }

    if(isPlayer(attacker) && distancesquared(self.origin, attacker.origin) <= n_distance && !activityinstance.var_35f3ffa518fd410e) {
      activityinstance notify(#"under_attack");
      activityinstance.var_35f3ffa518fd410e = 1;

      if(utility::issharedfuncdefined(#"hash_3d4481e54c199ae4", #"playengagevo")) {
        utility::callsharedfunc(#"hash_3d4481e54c199ae4", #"playengagevo", activityinstance, 0, attacker);
      }
    }

    if(self.health < self.maxhealth * 0.5) {
      self notify(#"damage_heavy");
      break;
    }

    waitframe();
  }
}

function function_45d9569deceffca(activityinstance) {
  self endon(#"entitydeleted");
  self waittill(#"death");
  earthquake(0.5, 1, self.origin, 1500);
}

function function_2980881f26c2e690() {
  foreach(rider in self.riders) {
    if(!utility::is_dead_or_dying(rider)) {
      rider thread namespace_20068dc888f24d36::function_798aace978e876b();
      turret = rider getturret();

      if(isDefined(turret)) {
        if(utility::flag("stealth_enabled") && isDefined(rider.stealth) && rider.stealth_enabled) {
          rider setstealthstate("combat");
        }
      } else {
        if(!isDefined(rider.vehicle_position) && isDefined(rider.script_startingposition)) {
          rider.vehicle_position = rider.script_startingposition;
        }

        if(isDefined(rider.vehicle_position)) {
          rider thread function_7a6d4258ae53956c(self.origin);
          thread vehicle_aianim::guy_unload(rider, rider.vehicle_position);
        }
      }

      n_wait = randomfloatrange(0.2, 0.3);
      wait n_wait;
    }
  }
}

function function_a01d1e725ab15d94(activityinstance) {
  self endon(#"death");
  self endon(#"entitydeleted");
  var_d33b58f599abbbbe = 0;

  if(self.script_index == activityinstance.var_4b022c263b60c3d2.size - 1) {
    var_d33b58f599abbbbe = 1;
  }

  crash_speed = 35;
  var_b363a8cdd38c8d76 = 768;

  iprintln("<dev string:x105>");

  var_8c8c13c3c3a794e1 = randomfloatrange(25, 35);
  var_21de78005a63c185 = utility::cointoss() ? -1 * var_8c8c13c3c3a794e1 : var_8c8c13c3c3a794e1;
  var_287dd1eda5e53859 = (var_b363a8cdd38c8d76, 0, 0);
  var_bfa40987498bbd16 = self.angles + (0, var_21de78005a63c185, 0);
  var_84fbfb33b1b6b884 = self.origin + rotatevector(var_287dd1eda5e53859, var_bfa40987498bbd16);
  var_84fbfb33b1b6b884 = getgroundposition(var_84fbfb33b1b6b884, 128);
  self notify(#"hash_89cb3aad9261cf8a");
  self stoppath();
  self removecomponent("path");
  activityinstance.var_e814baa69305ee8a.vehicles = arrayremove(activityinstance.var_e814baa69305ee8a.vehicles, self);
  waitframe();
  self function_eb88c4e66edbc855("p2p", "throttleSpeedFarBelow", 2);
  self function_eb88c4e66edbc855("p2p", "throttleSpeedFarAbove", 8);
  self function_eb88c4e66edbc855("p2p", "automaticFast", 1);
  self function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(crash_speed));
  self function_eb88c4e66edbc855("p2p", "goalPoint", var_84fbfb33b1b6b884);
  self function_eb88c4e66edbc855("p2p", "goalThreshold", 50);
  self function_eb88c4e66edbc855("p2p", "brakeAtGoal", 1);
  utility::waittill_any_timeout(5, "goal", "near_goal", "path_blocked");
  self removecomponent("p2p");
  waitframe();

  if(self.riders.size) {
    if(activityinstance.var_8c0b9efa3145cbb4) {
      function_64ac8c4e752f4dca(self.var_7cb62ed461d8c370, 1);
      activityinstance namespace_76de21d55cf80789::function_1010ba035d94f9f1(self.var_7cb62ed461d8c370);
    }

    thread function_2980881f26c2e690();
    self endon(#"death");
    utility::waittill_notify_or_timeout("unloaded", 8);
    namespace_fc551ddb42d30e0b::function_1135e2200e03c5c5();
    thread namespace_fc551ddb42d30e0b::function_8d8088d29dcb67a2();
  }

  vehicle_occupancy::set_team(self, "neutral");
  function_ad7acf0db34cc62(self, 1);
  self.var_a5f34fcc4fb8b328 = 1;
  self notify(#"hash_7217903c2841edc2");
  self vehicleclearanims();
}

function function_7a6d4258ae53956c(var_465b20e0d8be9bfd) {
  self endon(#"death");
  self waittill(#"unloaded");

  if(utility::flag("stealth_enabled") && isDefined(self.stealth) && self.stealth_enabled) {
    self setstealthstate("combat");
  }

  self setgoalpos(var_465b20e0d8be9bfd, 750);
}

function function_ad7acf0db34cc62(vehicle, var_bed9b53b2f85501d) {
  instancedataforvehicle = vehicle_interact::function_29894e0fa6bf739(vehicle, undefined, 1);

  if(!isDefined(instancedataforvehicle)) {
    return;
  }

  if(var_bed9b53b2f85501d) {
    if(instancedataforvehicle.disabledbyallow <= 0) {
      return;
    }
  }

  vehicle_interact::allow_use(vehicle, var_bed9b53b2f85501d);
}

function function_ea01347b46439aec(var_3c09ff595c6166a9 = 1, addpath = 1, var_d2b2b98d77c9c0 = 0) {
  if(var_3c09ff595c6166a9) {
    if(!self hascomponent("p2p")) {
      self addcomponent("p2p");
    }
  }

  if(addpath) {
    if(!self hascomponent("path")) {
      self addcomponent("path");
    }
  }

  if(var_d2b2b98d77c9c0) {
    if(!self hascomponent("animator")) {
      self addcomponent("animator");
    }
  }

  if(self hascomponent("p2p")) {
    self function_eb88c4e66edbc855("p2p", "checkStuck", 0);
    self function_eb88c4e66edbc855("p2p", "brakeAtGoal", 1);
    self function_eb88c4e66edbc855("p2p", "automaticNormal", 1);
    self function_eb88c4e66edbc855("p2p", "brakeOnGoalGasbrake", 1);
    self function_eb88c4e66edbc855("p2p", "goalPoint", self.origin);
    self function_eb88c4e66edbc855("p2p", "goalThreshold", 200);
    self function_eb88c4e66edbc855("p2p", "throttleSpeedClose", 1);
    self function_eb88c4e66edbc855("p2p", "throttleSpeedThreshold", 1);
    self function_eb88c4e66edbc855("p2p", "automaticFastTopspeedFraction", 1);
    self function_eb88c4e66edbc855("p2p", "throttleSpeedFarBelow", 1);
    self function_eb88c4e66edbc855("p2p", "throttleSpeedFarAbove", 4);
    self function_eb88c4e66edbc855("p2p", "throttleSpeedClose", 2);
    self function_eb88c4e66edbc855("p2p", "gasToStopMovement", 0.9);
    self function_eb88c4e66edbc855("p2p", "steeringMultiplier", 2);
  }

  if(self hascomponent("path")) {
    self function_eb88c4e66edbc855("path", "radiusToStep", 300);
  }

  self.dontunloadonend = 1;
}

function function_e0b8200dca0a89dd(activityinstance, var_3c36dd21087ec828, origin, vehicleindex, vehicle) {
  assert(vehicleindex >= 0 && vehicleindex < activityinstance.var_7d7a32be78c7fc98.size, "<dev string:x118>");
  var_3c36dd21087ec828.var_7cb62ed461d8c370 = activityinstance namespace_76de21d55cf80789::function_eb8506829193f5eb(activityinstance.var_7d7a32be78c7fc98[vehicleindex].riderencounter, origin, 128, 1, 0, 1, 2);
  vehicle.var_7cb62ed461d8c370 = var_3c36dd21087ec828.var_7cb62ed461d8c370;
  function_c505198907e0d306(var_3c36dd21087ec828.var_7cb62ed461d8c370, vehicle);

  if(isDefined(self.var_8ac4adf7bae6f45a)) {
    function_1a9d724a960fa19d(var_3c36dd21087ec828.var_7cb62ed461d8c370, self.var_8ac4adf7bae6f45a, 1);
  }

  if(!isDefined(var_3c36dd21087ec828.var_c7c801fd0b2bf1ee)) {
    var_3c36dd21087ec828.var_20b91e17abb8a3a8 = [];
  }

  if(isDefined(var_3c36dd21087ec828.var_7cb62ed461d8c370)) {
    activityinstance namespace_76de21d55cf80789::function_52d1342183200a8f(var_3c36dd21087ec828.var_7cb62ed461d8c370, &function_d312c852b407029c, var_3c36dd21087ec828);
    function_64ac8c4e752f4dca(var_3c36dd21087ec828.var_7cb62ed461d8c370, 0);
    activityinstance namespace_76de21d55cf80789::function_48582991402cac50(var_3c36dd21087ec828.var_7cb62ed461d8c370, 1);
    ai_spawn_director::function_3ce5298df1143d67("FinishedSpawningBucket", var_3c36dd21087ec828.var_7cb62ed461d8c370);

    foreach(agent in var_3c36dd21087ec828.var_20b91e17abb8a3a8) {
      agent thread function_3b3b4d4754d980ae(activityinstance);
      activityinstance thread activity_participation::function_d041ee0ec570299d(agent);
      activityinstance.var_4f13b854ede001b3[activityinstance.var_4f13b854ede001b3.size] = agent;
    }
  }
}

function function_d312c852b407029c(requestid, userdata, agent, data) {
  agent endon(#"death");

  if(isalive(agent)) {
    var_3c36dd21087ec828 = userdata;
    agent.vehiclerunexit = 1;
    var_3c36dd21087ec828.var_20b91e17abb8a3a8[var_3c36dd21087ec828.var_20b91e17abb8a3a8.size] = agent;
  }
}

function private function_b3ed9dde1885d4e4(var_5aedb7a67cad8b3d) {
  level notify(#"hash_a57c55e50e75bce3");
  level endon(#"hash_a57c55e50e75bce3");
  self endon(#"death");
  splinelength = function_a1c16b5acd0c1974(var_5aedb7a67cad8b3d);
  duration = 5000;

  while(true) {
    wait 1;
    var_eb2931f04b29ee05 = self function_15a3903f8135db46();

    print3d(self.origin, "<dev string:x154>" + var_eb2931f04b29ee05 / splinelength, (1, 1, 1), 1, 1, duration, 1);
  }
}

function function_d3546d9428bf0e4c(activityinstance) {
  self endon(#"death");
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  var_6faf532ba54370ae = activityinstance.var_24bfbee1af3220e3;
  nodeindex = getvehiclenodeindex(var_6faf532ba54370ae.targetname, #targetname);
  waitframe();

  if(isDefined(self)) {
    self function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(activityinstance.var_89beb560ea6582d0));
    self function_eb88c4e66edbc855("path", "radiantId", nodeindex);
    thread function_75f96f85a856b58a(var_6faf532ba54370ae);
    self vehicle_turnengineon();
  }
}

function function_75f96f85a856b58a(node) {
  assert(isDefined(node) || isDefined(self.attachedpath), "<dev string:x155>");
  self notify(#"newpath");

  if(isDefined(node)) {
    self.attachedpath = node;
  }

  pathstart = self.attachedpath;
  self.currentnode = self.attachedpath;

  if(!isDefined(pathstart)) {
    return;
  }

  self endon(#"newpath");
  self endon(#"death");
  pathpoint = pathstart;
  lastpoint = undefined;
  nextpoint = pathstart;
  get_func = vehicle_paths::get_path_getfunc(pathstart);
  dist_sq = 40000;

  while(isDefined(nextpoint)) {
    if(!isstruct(nextpoint)) {
      vehicle_paths::node_wait(nextpoint, lastpoint, get_func);
    } else {
      vehicle_paths::struct_wait(nextpoint, lastpoint, dist_sq);
    }

    if(!isDefined(self)) {
      return;
    }

    vehicle_paths::trigger_process_node(nextpoint);
    self.currentnode = nextpoint;

    if(!isDefined(self)) {
      return;
    }

    lastpoint = nextpoint;
    nextpoint = get_nextpoint(get_func, nextpoint);

    if(!isDefined(nextpoint)) {
      nextpoint = lastpoint;
      break;
    }
  }

  self notify(#"reached_dynamic_path_end");
}

function private get_nextpoint(get_func, point) {
  if(isstring(self.veh_pathdir) && self.veh_pathdir == "reverse") {
    return point.prevpoint;
  } else if(!point.target) {
    return;
  }

  next_point = [[get_func]](point);

  if(!isDefined(next_point)) {
    assertmsg("<dev string:x17a>" + point.origin);
  }

  return next_point;
}

function function_247a8d955d90097b(speed, var_35239c52dcbd4b1d = 1) {
  if(var_35239c52dcbd4b1d == 1) {
    vehicles = self.var_4b022c263b60c3d2;
  } else {
    vehicles = self.var_a0646ea679e6a7ef;
  }

  foreach(vehicle in vehicles) {
    self.var_89beb560ea6582d0 = speed;

    if(!isDefined(vehicle)) {
      continue;
    }

    if(vehicle hascomponent("p2p")) {
      vehicle function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(speed));
      vehicle.p2p_speed = speed;
      continue;
    }

    vehicle vehicle_setspeed(speed);
  }
}

function private function_55ef927f56f1bebe() {
  self notify(#"hash_a95f0a22266b696f");
  self endon(#"hash_a95f0a22266b696f");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"under_attack");
  self endon(#"unloaded");
  self endon(#"hash_515b5bdfddc2a3f3");
  assert(isDefined(self.var_a0646ea679e6a7ef));
  assert(isDefined(self.var_4b022c263b60c3d2));
  assert(isDefined(self.var_89beb560ea6582d0));
  thread function_7042ad6e488f911e();

  while(self.var_4b022c263b60c3d2.size > 1) {
    self.var_a0646ea679e6a7ef = function_46f9072493651dc9(self.var_a0646ea679e6a7ef);
    self.var_4b022c263b60c3d2 = function_46f9072493651dc9(self.var_4b022c263b60c3d2);
    convoyvehicles = self.var_4b022c263b60c3d2;

    if(self.var_e814baa69305ee8a.var_f3a3f0dcebe63aa6) {
      waitframe();
      continue;
    }

    drawdebug = getdvarint(@ "hash_67411f60c7ab4996", 0) > 0;

    if(drawdebug) {
      for(index = 0; index < convoyvehicles.size; index++) {
        print3d(convoyvehicles[index].origin, "<dev string:x154>" + convoyvehicles[index].veh_speed + "<dev string:x1ce>" + self.var_89beb560ea6582d0, (1, 1, 1), 1, 1, 1, 1);
      }
    }

    var_4adbd49fa8ee3cb5 = convoyvehicles[0].var_c533293b01e34038 < 2250000;

    if(self.var_89beb560ea6582d0 == 0 || convoyvehicles[0].veh_speed < self.var_89beb560ea6582d0 * 0.8 || var_4adbd49fa8ee3cb5) {
      if(var_4adbd49fa8ee3cb5) {
        for(index = 0; index < convoyvehicles.size; index++) {
          if(convoyvehicles[index].p2p_speed > self.var_89beb560ea6582d0) {
            convoyvehicles[index] function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(self.var_89beb560ea6582d0));
            convoyvehicles[index].p2p_speed = self.var_89beb560ea6582d0;
          }
        }
      }

      waitframe();
      continue;
    }

    offsetpositions = [];
    offsetdistance = 640;
    projectedpositions = [];

    for(index = 0; index < convoyvehicles.size; index++) {
      if(index > 0) {
        leadorigin = convoyvehicles[index - 1].origin;
        leadforward = vectorNormalize(anglesToForward(convoyvehicles[index - 1].angles * (0, 1, 0)));
        offsetpositions[offsetpositions.size] = leadorigin - leadforward * offsetdistance;
        vehicledirection = convoyvehicles[index].origin - leadorigin;
        var_45f4531f94229ec5 = vectordot2(vehicledirection, leadforward, 0);
        projectedpositions[projectedpositions.size] = leadorigin + leadforward * var_45f4531f94229ec5;
        continue;
      }

      offsetpositions[offsetpositions.size] = convoyvehicles[index].origin;
      projectedpositions[projectedpositions.size] = convoyvehicles[index].origin;
    }

    if(offsetpositions.size > 1) {
      drawdebug = getdvarint(@ "hash_67411f60c7ab4996", 0) > 0;

      if(drawdebug) {
        for(index = 1; index < offsetpositions.size; index++) {
          color = (1, 0.5, 0.1);
          line(convoyvehicles[index - 1].origin, offsetpositions[index], color, 1, 0, 1);
          sphere(offsetpositions[index], 10, color, 0, 1);
        }
      }

      for(index = 1; index < projectedpositions.size; index++) {
        if(convoyvehicles[index].var_d92971aa060653fd) {
          continue;
        }

        leadforward = vectorNormalize(anglesToForward(convoyvehicles[index - 1].angles * (0, 1, 0)));
        var_986b7951e7bc00e1 = vectorNormalize(projectedpositions[index] - offsetpositions[index]);
        var_415e27a7dd8fa602 = vectordot2(var_986b7951e7bc00e1, leadforward, 0);
        vehicleforward = vectorNormalize(anglesToForward(convoyvehicles[index].angles * (0, 1, 0)));
        var_505aba861041d728 = vectordot2(vehicleforward, leadforward, 0);

        if(var_505aba861041d728 > 0) {
          if(var_415e27a7dd8fa602 > cos(45)) {
            newspeed = self.var_89beb560ea6582d0 * 0.9;

            if(index > 1 && isDefined(convoyvehicles[index - 1].p2p_speed)) {
              newspeed = convoyvehicles[index - 1].p2p_speed * 0.9;
            }

            convoyvehicles[index] function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(newspeed));
            convoyvehicles[index].p2p_speed = newspeed;
          } else if(!var_4adbd49fa8ee3cb5) {
            newspeed = self.var_89beb560ea6582d0 * 1.1;
            convoyvehicles[index] function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(newspeed));
            convoyvehicles[index].p2p_speed = newspeed;
          }
        } else if(!var_4adbd49fa8ee3cb5) {
          var_a5c3db95671ed9af = distance2dsquared(convoyvehicles[index - 1].origin, convoyvehicles[index].origin);

          if(var_a5c3db95671ed9af > 1000000) {
            newspeed = self.var_89beb560ea6582d0 * 1.1;
            convoyvehicles[index] function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(newspeed));
            convoyvehicles[index].p2p_speed = newspeed;
          }
        }

        drawdebug = getdvarint(@ "hash_67411f60c7ab4996", 0) > 0;

        if(drawdebug) {
          color = (1, 0.75, 0.8);

          if(var_415e27a7dd8fa602 > cos(45)) {
            color = (0, 1, 0);
          }

          line(projectedpositions[index], convoyvehicles[index].origin, color, 1, 0, 1);

          if(var_505aba861041d728 > 0) {
            sphere(projectedpositions[index], 8, color, 0, 1);
          }
        }

      }
    }

    waitframe();
  }

  self notify(#"hash_da54f22db5499e74");
}

function function_3b3b4d4754d980ae(activityinstance) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  childthread function_8f1e2b9553af9646(activityinstance);
  childthread function_4934c05f6b2d609b(activityinstance);
}

function function_8f1e2b9553af9646(activityinstance) {
  while(true) {
    self waittill(#"death", attacker);

    if(arraycontains(level.players, attacker) && spatial_zone_container::function_c6b163965cbc2caa(attacker, activityinstance, "Awareness_Zone")) {
      activity_participation::function_bc67362dace4370c(activityinstance, attacker, "PlayerJoinedDamage");
    }

    break;
  }
}

function function_4934c05f6b2d609b(activityinstance) {
  self endon(#"death");

  while(true) {
    self waittill(#"bulletwhizby", attacker);

    if(arraycontains(level.players, attacker) && spatial_zone_container::function_c6b163965cbc2caa(attacker, activityinstance, "Awareness_Zone")) {
      activity_participation::function_bc67362dace4370c(activityinstance, attacker);
    }
  }
}

function function_4dcf44cdf76bb5ed(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
}

function function_d06081717767fc6d(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;

  if(utility::issharedfuncdefined(#"hash_3d4481e54c199ae4", #"onplayerleftactivity")) {
    utility::callsharedfunc(#"hash_3d4481e54c199ae4", #"onplayerleftactivity", self, var_8fb6571535ac1544);
  }
}

function function_bea00b6807a5c751(var_54c779cf281bb58d) {
  activity_type = activity_instance_common::getactivitytype(self);

  if(activity_type == "REV_OB_ARMORED_CONVOY") {
    if(var_54c779cf281bb58d.enteredzone && var_54c779cf281bb58d.firsttimeinzone && !self.var_b472256ca5164546) {
      player_list = [];
      player_list[player_list.size] = var_54c779cf281bb58d.player;

      if(utility::issharedfuncdefined(#"hash_3d4481e54c199ae4", #"playapproachconvoyvo")) {
        utility::callsharedfunc(#"hash_3d4481e54c199ae4", #"playapproachconvoyvo", self, player_list);
      }
    }
  }
}

function function_da8ee699f89950b4(var_9d6023f5007b33a6) {
  if(isDefined(var_9d6023f5007b33a6)) {
    self.var_c8ee5a53f2f41b41 = spawnStruct();
    self.var_c8ee5a53f2f41b41.var_85991905917e913d = var_9d6023f5007b33a6.convoyvehicles.size ?? 0;
    self.var_c8ee5a53f2f41b41.var_c466184829df94f0 = [];
    self.var_c8ee5a53f2f41b41.vehiclerefs = [];

    for(i = 0; i < var_9d6023f5007b33a6.convoyvehicles.size; i++) {
      self.var_c8ee5a53f2f41b41.var_c466184829df94f0[i] = "ai_encounter:" + var_9d6023f5007b33a6.convoyvehicles[i].variant_object.riderencounter;
      self.var_c8ee5a53f2f41b41.vehiclerefs[i] = var_9d6023f5007b33a6.convoyvehicles[i].variant_object.vehicle;
    }

    return;
  }

  assertmsg("<dev string:x1d0>");
}

function function_9dfc1f6914f4a7d5() {
  return self.var_c8ee5a53f2f41b41.var_85991905917e913d;
}

function function_deb352f09e1247cf(var_fbc9b9a942a814f9) {
  assert(var_fbc9b9a942a814f9 >= 0 && var_fbc9b9a942a814f9 < self.var_c8ee5a53f2f41b41.var_85991905917e913d, "<dev string:x205>" + var_fbc9b9a942a814f9 + "<dev string:x227>");
  return self.var_c8ee5a53f2f41b41.var_c466184829df94f0[var_fbc9b9a942a814f9];
}

function function_7fb97e96ec4d15a3(var_fbc9b9a942a814f9) {
  assert(var_fbc9b9a942a814f9 >= 0 && var_fbc9b9a942a814f9 < self.var_c8ee5a53f2f41b41.var_85991905917e913d, "<dev string:x205>" + var_fbc9b9a942a814f9 + "<dev string:x227>");
  return self.var_c8ee5a53f2f41b41.vehiclerefs[var_fbc9b9a942a814f9];
}

function function_4dddc12035678d79(vehicle) {}

function function_7a5db9c3add96f26() {
  function_b3abb33bdb57c35d();
}

function private function_2afc5d181eeb273e(targetname) {
  playerforward = anglesToForward(level.players[0].angles);
  spawndata = spawnStruct();
  spawndata.origin = level.players[0].origin + playerforward * 500 + (0, 0, 300);
  spawndata.angles = level.players[0].angles;
  spawndata.team = self.ai_team;
  spawndata.initai = 1;
  spawndata.var_499a16b493ff31ed = 1;
  spawndata.triggerrecycle = 1;
  vehicledata = vehicle::get_data(targetname);
  vehicle = vehicle::spawn(targetname, spawndata);
  vehicle vehicle_code::vehicle_disable_navobstacles();
  vehicle thread utility::script_func("<dev string:x22a>");

  if(!isDefined(level.spawnedvehicles)) {
    level.spawnedvehicles = [];
  }

  level.spawnedvehicles[level.spawnedvehicles.size] = vehicle;
  return vehicle;
}

function private function_33f4f8899307bc90(addpath, var_d2b2b98d77c9c0) {
  if(!isDefined(addpath)) {
    addpath = 0;
  }

  if(!isDefined(var_d2b2b98d77c9c0)) {
    var_d2b2b98d77c9c0 = 0;
  }

  if(!self hascomponent("<dev string:x239>")) {
    self addcomponent("<dev string:x239>");
  }

  if(addpath) {
    if(!self hascomponent("<dev string:x23d>")) {
      self addcomponent("<dev string:x23d>");
    }
  }

  if(var_d2b2b98d77c9c0) {
    if(!self hascomponent("<dev string:x242>")) {
      self addcomponent("<dev string:x242>");
    }
  }

  self function_eb88c4e66edbc855("<dev string:x239>", "<dev string:x24b>", 0);
  self function_eb88c4e66edbc855("<dev string:x239>", "<dev string:x256>", 1);
  self function_eb88c4e66edbc855("<dev string:x239>", "<dev string:x262>", 1);
  self function_eb88c4e66edbc855("<dev string:x239>", "<dev string:x272>", 1);
  self function_eb88c4e66edbc855("<dev string:x239>", "<dev string:x286>", self.origin);
  self function_eb88c4e66edbc855("<dev string:x239>", "<dev string:x290>", 200);
  self function_eb88c4e66edbc855("<dev string:x239>", "<dev string:x29e>", 1);
  self function_eb88c4e66edbc855("<dev string:x239>", "<dev string:x2b1>", 1);
  self function_eb88c4e66edbc855("<dev string:x239>", "<dev string:x2c8>", 1);
  self function_eb88c4e66edbc855("<dev string:x239>", "<dev string:x2e6>", 1);
  self function_eb88c4e66edbc855("<dev string:x239>", "<dev string:x2fc>", 4);
  self function_eb88c4e66edbc855("<dev string:x239>", "<dev string:x29e>", 2);
  self function_eb88c4e66edbc855("<dev string:x239>", "<dev string:x312>", 0.9);
  self function_eb88c4e66edbc855("<dev string:x239>", "<dev string:x324>", 2);
  self function_eb88c4e66edbc855("<dev string:x23d>", "<dev string:x337>", 300);
  self.stopping = 0;
}

function private function_f58660c39afe99d1(startpos, endpos, speed) {
  segmentlength = distance(startpos, endpos);
  moverate = segmentlength / speed;

  if(moverate < 0.05) {
    moverate = 0.05;
  }

  return moverate;
}

function private function_c3ee0922b548bb43(splinepoints, speedips) {
  durations = [];
  assert(splinepoints.size <= 48);

  if(splinepoints.size >= 2) {
    for(index = 0; index < splinepoints.size - 1; index++) {
      currentpoint = splinepoints[index];
      nextpoint = splinepoints[index + 1];
      durations[durations.size] = function_f58660c39afe99d1(currentpoint, nextpoint, speedips);
    }

    durations[durations.size] = durations[durations.size - 1];
  }

  return durations;
}

function private function_8f7758a0c98b4287(params) {
  if(!isDefined(level.spawnedvehicles)) {
    return;
  }

  level.spawnedvehicles = function_46f9072493651dc9(level.spawnedvehicles);

  if(level.spawnedvehicles.size == 0) {
    return;
  }

  vehicle = level.spawnedvehicles[0];
  startlocation = vehicle.origin;
  goallocation = level.players[0].origin;

  if(params[1] == "<dev string:x344>") {
    playerangles = level.players[0] getplayerangles();
    playerforward = anglesToForward(playerangles);
    playereyelocation = level.players[0] getEye();
    traceendlocation = playereyelocation + playerforward * 5000;
    traceresults = trace::ray_trace(playereyelocation, traceendlocation, level.players[0]);

    if(isDefined(traceresults)) {
      navmeshposition = getclosestpointonnavmesh(traceresults["<dev string:x346>"], level.var_9bf7404017a1db9b);

      color = (1, 0.65, 0);
      duration = 200;
      sphere(traceresults["<dev string:x346>"], 5, color, 0, duration);
      line(navmeshposition, traceresults["<dev string:x346>"], color, 1, 0, duration);

      goallocation = navmeshposition;
    }
  }

  vehicleforward = anglesToForward(vehicle.angles);
  var_9ed6c85de846a97c = isnavmeshloaded("<dev string:x34f>");
  var_7f0e92a7d2b854b2 = isnavmeshloaded("<dev string:x35d>");
  navmeshlayer = var_9ed6c85de846a97c ? "<dev string:x34f>" : var_7f0e92a7d2b854b2 ? "<dev string:x35d>" : undefined;
  var_59eaf0a3c2dd30be = params[0] == "<dev string:x344>" ? 2 : 1;
  splinepoints = vehicle findsplinepath(startlocation, goallocation, 50, 200, 100, vehicleforward, (0, 0, 0), 300, 0.4, 0, 1, navmeshlayer, 0, var_59eaf0a3c2dd30be);
  speedmph = 30;
  speedips = utility::mph_to_ips(speedmph);
  vehicle function_eb88c4e66edbc855("<dev string:x239>", "<dev string:x36a>", speedips);

  if(isDefined(splinepoints)) {
    if(params[0] == "<dev string:x344>") {
      if(splinepoints.size >= 48) {
        splinepoints = utility::array_slice(splinepoints, 0, 47);
      }

      var_f2031896fbadeb97 = function_c3ee0922b548bb43(splinepoints, speedips);
      splineid = function_53253e8ea222ed60(splinepoints, var_f2031896fbadeb97);
      vehicle function_eb88c4e66edbc855("<dev string:x23d>", "<dev string:x376>", splineid);
    }

    vehicle thread vehicle_roads::function_2b723e6a5a86a006(splinepoints, isDefined(navmeshlayer) ? (1, 1, 1) : (1, 0, 0));
  }

  vehicle thread vehicle_roads::watch_stuck();
  vehicle thread vehicle_roads::watch_interrupt();
}

function private function_99191cfee639a862(vehicleref) {
  adddebugcommand("<dev string:x383>");
  vehicle = function_2afc5d181eeb273e(vehicleref[0]);
  playerforward = anglesToForward(level.players[0].angles);
  var_56217c131fbd83ea = level.players[0].origin + playerforward * 500 + (0, 0, 300);
  var_5edf8ee733bc024d = vectorcross(playerforward, (0, 0, 1));
  startangles = axistoangles(playerforward, var_5edf8ee733bc024d, (0, 0, 1));
  vehicle vehicle_teleport(var_56217c131fbd83ea, startangles);
  wait 1;
  vehicle function_33f4f8899307bc90(1);
  return vehicle;
}

function private function_2e5c639691c17116(var_a185f14a01d55aeb) {
  self notify(#"hash_a7d8c9de19dda75d");
  self endon(#"hash_a7d8c9de19dda75d");
  assert(var_a185f14a01d55aeb > 0);
  self.riders = [];
  self.unloadque = [];
  self.unload_group = "<dev string:x3ab>";
  vehicleforward = anglesToForward(self.angles);
  vehicle_aianim::handle_attached_guys();
  vehicle_occupancy::set_team(self, "<dev string:x3af>");

  for(seatindex = var_a185f14a01d55aeb; seatindex >= 0; seatindex--) {
    spawnlocation = self.origin + vehicleforward * seatindex * 100 + (0, 0, 200);
    agent = mp_agent::spawnnewagentaitype("<dev string:x3c3>", spawnlocation, self.angles, "<dev string:x3af>", "<dev string:x3e8>");

    if(isDefined(agent)) {
      agent.script_startingposition = seatindex;
      thread vehicle_aianim::guy_enter(agent);
      agent.vehiclerunexit = 1;
    }

    wait 0.5;
  }
}

function private function_c81febcd38bd1c89(vehicleref) {
  vehicle = function_99191cfee639a862(vehicleref);
  vehicle forcenetfieldhighlod(1);
  vehicle thread function_2e5c639691c17116(5);
  return vehicle;
}

function private function_8d908ceb1c3ec1f2(vehicleref) {
  vehicle = function_c81febcd38bd1c89(vehicleref);
  var_9ed6c85de846a97c = isnavmeshloaded("<dev string:x34f>");
  var_7f0e92a7d2b854b2 = isnavmeshloaded("<dev string:x35d>");
  navmeshlayer = var_9ed6c85de846a97c ? "<dev string:x34f>" : var_7f0e92a7d2b854b2 ? "<dev string:x35d>" : undefined;
  vehicle thread vehicle_roads::function_46e7fc115379abb2(15, navmeshlayer, 1);
}

function private function_b3abb33bdb57c35d() {
  devgui::function_9082edeb5db93280("<dev string:x3f8>");
  devgui::function_581b7f2e243b8ae4("<dev string:x408>", "<dev string:x408>");
  devgui::function_581b7f2e243b8ae4("<dev string:x423>", "<dev string:x423>");
  devgui::function_581b7f2e243b8ae4("<dev string:x445>", "<dev string:x445>");
  devgui::function_cd4e263c1f3018ae("<dev string:x472>", "<dev string:x47f>" + "<dev string:x49b>", &function_99191cfee639a862);
  devgui::function_cd4e263c1f3018ae("<dev string:x4af>", "<dev string:x4ca>" + "<dev string:x49b>", &function_c81febcd38bd1c89);
  devgui::function_cd4e263c1f3018ae("<dev string:x4de>", "<dev string:x4ff>" + "<dev string:x49b>", &function_8d908ceb1c3ec1f2);
  devgui::function_cd4e263c1f3018ae("<dev string:x521>", "<dev string:x53c>" + 0 + "<dev string:x557>" + 0, &function_8f7758a0c98b4287);
  devgui::function_cd4e263c1f3018ae("<dev string:x559>", "<dev string:x53c>" + 1 + "<dev string:x557>" + 0, &function_8f7758a0c98b4287);
  devgui::function_cd4e263c1f3018ae("<dev string:x578>", "<dev string:x53c>" + 0 + "<dev string:x557>" + 1, &function_8f7758a0c98b4287);
  devgui::function_77df7fe7dd273e10();
}

# /