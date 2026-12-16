/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5c67a8e3564266df.gsc
**********************************************/

#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_ai;
#using scripts\common\vehicle_code;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_omnvar_utility;
#using scripts\mp\objidpoolmanager;

#namespace namespace_fc551ddb42d30e0b;

function function_9cdbb19f45afeec3() {
  if(level.var_99cdf69284448a5) {
    return;
  }

  callbacks[#"enterend"] = &function_db5de1312a59cf74;
  callbacks[#"exitend"] = &function_4c68f26446e3ddb0;
  bundle = % "hash_3de7997ce7ce8832";
  function_3b74919c0298e75b(bundle, callbacks);
  bundle = % "hash_56311b5cc8c94835";
  function_3b74919c0298e75b(bundle, callbacks);
  level.var_adee8f81b16c31af = [];

  if(getdvarint(@ "hash_5f8163198f38f41", 1)) {
    level.var_bd16e383a707fe36 = throttle::throttle_initialize("traffic_triggers", 1);
    level.var_db9fadab93994277 = getnoentvolumearray("CONVOY_TRAFFIC_TRIGGER", #targetname);
    utility::array_thread(level.var_db9fadab93994277, &function_17d81d775f362e3f);

    function_b8b7f62c80e0f4b8();
  }

  level.var_99cdf69284448a5 = 1;
}

function private function_3b74919c0298e75b(vehicleref, callbacks) {
  foreach(key, func in callbacks) {
    utility::registersharedfunc(vehicleref, key, func);
  }
}

function private function_4c68f26446e3ddb0(vehicle, seatid, newseatid, player, data) {
  if(data.success) {
    function_ddbcc0d1996aa4f1(vehicle, seatid, newseatid, player, data);
  }
}

function private function_ddbcc0d1996aa4f1(vehicle, seatid, newseatid, player, data) {
  if(vehicle.occupants.size == 0) {
    if(!isDefined(vehicle.var_1a5d5e09b4d07bd5)) {
      vehicle.var_1a5d5e09b4d07bd5 = 0;
    }

    if(!vehicle.var_1a5d5e09b4d07bd5) {
      vehicle function_1135e2200e03c5c5();
    }
  }

  if(!data.playerdisconnect) {
    success = vehicle_occupancy::function_d198a4322db28cf4(vehicle, seatid, newseatid, player, data);

    if(!success) {
      if(utility::issharedfuncdefined(#"vehicle_occupancy", #"handlesuicidefromvehicles")) {
        [[utility::getsharedfunc(#"vehicle_occupancy", #"handlesuicidefromvehicles")]](player);
      } else if(utility::issharedfuncdefined(#"player", #"suicide")) {
        player utility::callsharedfunc(#"player", #"suicide");
      } else {
        player kill();
      }
    }

    if(vehicle.istarget && vehicle.var_ebc1fba7906655b0 && !vehicle.var_f5cb4dd2e863ee9c) {
      objidpoolmanager::objective_playermask_addshowplayer(vehicle.var_ebc1fba7906655b0, player);
    }
  }

  vehicle_omnvar::function_1f2d7e52383cc345(vehicle, seatid, newseatid, player);
}

function private function_db5de1312a59cf74(vehicle, seatid, oldseatid, player, data) {
  if(data.success) {
    function_9e1407026fa4715d(vehicle, seatid, oldseatid, player, data);
  }
}

function private function_9e1407026fa4715d(vehicle, seatid, oldseatid, player, data) {
  if(vehicle.var_b2f8e5c576d3e25f.size > 0) {
    vehicle function_efed3b94b1f93a();
  }

  if(vehicle.istarget && vehicle.var_ebc1fba7906655b0 && !vehicle.var_f5cb4dd2e863ee9c) {
    objidpoolmanager::objective_playermask_hidefrom(vehicle.var_ebc1fba7906655b0, player);
  }

  vehicle_omnvar::function_e0aa0be8e3297e0d(vehicle, oldseatid, seatid, player);
}

function function_190a050fdcaf678f(activityinstance) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  self.var_2f8e34c10b66c791 = (0, 0, 0);
  self.last_position = (0, 0, 0);

  while(true) {
    if(self.origin == self.last_position && self.origin != self.var_2f8e34c10b66c791) {
      function_1135e2200e03c5c5();
    }

    if(self.origin != self.last_position && isDefined(self.var_b2f8e5c576d3e25f) && self.var_b2f8e5c576d3e25f.size > 0) {
      function_efed3b94b1f93a();
    }

    self.last_position = self.origin;
    wait 1;
  }
}

function function_1135e2200e03c5c5() {
  self.var_b2f8e5c576d3e25f = [];

  if(!getdvarint(@ "hash_296b75d39f3b15b3", 1)) {
    return;
  }

  var_567703fd470c9f91 = [];

  if(isDefined(self.model)) {
    var_567703fd470c9f91 = function_1448ce3a67eb70ff(self.model);
  }

  foreach(data in var_567703fd470c9f91) {
    if(!isDefined(self.angles)) {
      self.angles = (0, 0, 0);
    }

    var_12ef0eb32b573cf1 = coordtransform(data[0], self.origin, self.angles);

    if(!isDefined(findclosesttacpoint(var_12ef0eb32b573cf1))) {
      assertmsg("<dev string:x24>" + var_12ef0eb32b573cf1);
      continue;
    }

    var_bf3e21e5d4373139 = self.angles + data[1];
    nd = spawncovernode(var_12ef0eb32b573cf1, var_bf3e21e5d4373139, data[2]);

    if(isDefined(nd)) {
      nd connectnode();
      self.var_b2f8e5c576d3e25f = arraycombineunique(self.var_b2f8e5c576d3e25f, [nd]);
    }
  }

  if(self.var_b2f8e5c576d3e25f.size > 0) {
    self.var_1a5d5e09b4d07bd5 = 1;
  }
}

function function_efed3b94b1f93a() {
  foreach(nd in self.var_b2f8e5c576d3e25f) {
    nd disconnectnode();

    if(nd isspawnedcovernode()) {
      despawncovernode(nd);
    }
  }

  self.var_1a5d5e09b4d07bd5 = 0;
}

function function_2159092914a60ce0() {
  level endon(#"game_ended");
  self endon(#"entitydeleted");
  utility::waittill_any("death", "activity_end");

  if(isDefined(self) && isDefined(self.var_b2f8e5c576d3e25f) && self.var_b2f8e5c576d3e25f.size > 0) {
    function_efed3b94b1f93a();
  }
}

function function_8d8088d29dcb67a2() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"activity_end");

  while(true) {
    player = function_47c86977a18df38b(level.players, self.origin, 3000);

    if(!isDefined(player)) {
      break;
    }

    wait 1;
  }

  if(self.var_b2f8e5c576d3e25f.size > 0) {
    function_efed3b94b1f93a();
  }
}

function private function_1448ce3a67eb70ff(var_1479f07b528e4ff7) {
  var_567703fd470c9f91 = [];

  switch (var_1479f07b528e4ff7) {
    case #"hash_87bb213ae239c335":
      var_567703fd470c9f91[0] = [(118, -31, 18), (0, 180, 0), "Cover Left"];
      var_567703fd470c9f91[1] = [(119, 30, 18), (0, 180, 0), "Cover Right"];
      var_567703fd470c9f91[2] = [(86, -66, 18), (0, 90, 0), "Cover Right"];
      var_567703fd470c9f91[3] = [(85, 64, 18), (0, 270, 0), "Cover Left"];
      var_567703fd470c9f91[4] = [(-89, 64, 18), (0, 270, 0), "Cover Right"];
      var_567703fd470c9f91[5] = [(-120, 31, 18), (0, 0, 0), "Cover Left"];
      var_567703fd470c9f91[6] = [(-126, -31, 18), (0, 0, 0), "Cover Right"];
      var_567703fd470c9f91[7] = [(-92, -66, 18), (0, 90, 0), "Cover Left"];
      break;
    case #"hash_d44cb989edc40ab3":
      var_567703fd470c9f91[0] = [(0, 0, 18), (0, 0, 0), "Exposed"];
    default:
      break;
  }

  return var_567703fd470c9f91;
}

function function_1b365c78e86f6916(vehicle) {
  if(!level.var_5c9861f3ea2c4283) {
    level.var_5c9861f3ea2c4283 = [];
  }

  level.var_5c9861f3ea2c4283[level.var_5c9861f3ea2c4283.size] = vehicle;
  vehicle vehicle_turnengineon();
  vehicle function_d8119f3de8eaa9c9();
}

function function_d8119f3de8eaa9c9() {
  level endon(#"game_ended");
  utility::waittill_any("death", "unloading", "entitydeleted");
  level.var_5c9861f3ea2c4283 = arrayremove(level.var_5c9861f3ea2c4283, self);
}

function function_8ccf719b775fd5a0(vehicles) {
  var_e814baa69305ee8a = spawnStruct();
  var_e814baa69305ee8a.vehicles = arraycopy(vehicles);
  var_e814baa69305ee8a.var_f3a3f0dcebe63aa6 = 0;
  level.var_adee8f81b16c31af[level.var_adee8f81b16c31af.size] = var_e814baa69305ee8a;
  return var_e814baa69305ee8a;
}

function function_27eb33c611286cd9(var_e814baa69305ee8a) {
  level.var_adee8f81b16c31af = arrayremove(level.var_adee8f81b16c31af, var_e814baa69305ee8a);
  var_e814baa69305ee8a notify(#"hash_6cb5d6e66c783610");
}

function function_978e208865b97175(var_e814baa69305ee8a) {
  var_e814baa69305ee8a.origin_speed = var_e814baa69305ee8a.vehicles[0] function_24e10bf6894fa869("p2p", "manualSpeed");

  foreach(vehicle in var_e814baa69305ee8a.vehicles) {
    vehicle function_eb88c4e66edbc855("p2p", "manualSpeed", 0);
  }

  var_e814baa69305ee8a.var_f3a3f0dcebe63aa6 = 1;
}

function function_fdab731a33f8d2f2(var_e814baa69305ee8a) {
  foreach(vehicle in var_e814baa69305ee8a.vehicles) {
    vehicle function_eb88c4e66edbc855("p2p", "manualSpeed", var_e814baa69305ee8a.origin_speed);
  }

  var_e814baa69305ee8a.var_f3a3f0dcebe63aa6 = 0;
}

function function_beed28c14c0553d9(var_e814baa69305ee8a) {
  var_4939b73cafc98c33 = var_e814baa69305ee8a.vehicles[0];

  if(!var_4939b73cafc98c33) {
    var_e814baa69305ee8a.vehicles = function_5713d46873b29625(var_e814baa69305ee8a.vehicles);

    if(var_e814baa69305ee8a.vehicles.size == 0) {
      return;
    }

    var_4939b73cafc98c33 = var_e814baa69305ee8a.vehicles[0];
  }

  return var_4939b73cafc98c33;
}

function function_17d81d775f362e3f() {
  level endon(#"game_ended");
  self endon(#"entitydeleted");

  if(getdvarint(@ "hash_7069ffd0db1861f7", 0) > 0) {
    level thread function_7e00ed344fb484c3(self);
  }

  while(true) {
    foreach(var_e814baa69305ee8a in level.var_adee8f81b16c31af) {
      var_4939b73cafc98c33 = function_beed28c14c0553d9(var_e814baa69305ee8a);

      if(!var_4939b73cafc98c33) {
        continue;
      }

      if(ispointinvolume(var_4939b73cafc98c33.origin, self)) {
        if(!var_e814baa69305ee8a.var_f3a3f0dcebe63aa6 && function_8dcfdda51d47cfeb(self, var_4939b73cafc98c33)) {
          function_978e208865b97175(var_e814baa69305ee8a);
          thread function_3c0d94996db03ce3(self, var_e814baa69305ee8a, var_4939b73cafc98c33.activity_instance);
        }
      }
    }

    wait 0.1;
    throttle::throttle_wait_in_queue(level.var_bd16e383a707fe36, self);
  }
}

function function_8dcfdda51d47cfeb(trigger, var_d2b4492f50b7f3b7) {
  var_e35bbc99961e65d8 = var_d2b4492f50b7f3b7 function_24e10bf6894fa869("p2p", "manualSpeed");
  var_1ed98def51761653 = function_4b696423cd6db165(trigger);

  if(var_1ed98def51761653) {
    if(!function_6b60b4f13cb61029(var_d2b4492f50b7f3b7, var_1ed98def51761653)) {
      return false;
    }

    var_9e8400b810372b0e = distance(var_1ed98def51761653.origin, trigger.origin);
    var_3aaeb20f4e89b6a8 = var_1ed98def51761653 function_24e10bf6894fa869("p2p", "manualSpeed");

    if(var_3aaeb20f4e89b6a8) {
      var_9e54f4b0339d1c57 = var_9e8400b810372b0e / var_3aaeb20f4e89b6a8;
    } else {
      var_9e54f4b0339d1c57 = 999999;
    }

    var_a2255f1667b4dca = distance(var_d2b4492f50b7f3b7.origin, trigger.origin) + 2000;
    var_e18cd54d04f6ec6c = var_a2255f1667b4dca / var_e35bbc99961e65d8;

    if(var_9e54f4b0339d1c57 < var_e18cd54d04f6ec6c) {
      return true;
    } else {
      return false;
    }
  }

  return false;
}

function function_4b696423cd6db165(trigger) {
  var_1ed98def51761653 = undefined;
  var_9e8400b810372b0e = 999999;

  foreach(vehicle in level.var_5c9861f3ea2c4283) {
    distance = distance(vehicle.origin, trigger.origin);

    if(distance < var_9e8400b810372b0e) {
      var_1ed98def51761653 = vehicle;
      var_9e8400b810372b0e = distance;
    }
  }

  if(var_9e8400b810372b0e > 3600) {
    return;
  }

  return var_1ed98def51761653;
}

function function_6b60b4f13cb61029(var_c4af2031f7dfe86, var_c4af1031f7dfc53) {
  delta = var_c4af1031f7dfc53.origin - var_c4af2031f7dfe86.origin;
  var_27556aa9a30367a0 = anglesToForward(var_c4af2031f7dfe86.angles);
  var_72cf30a5d801ad49 = anglesToForward(var_c4af1031f7dfc53.angles);
  var_11569d3c8558d30f = var_27556aa9a30367a0[0] * var_72cf30a5d801ad49[1] - var_27556aa9a30367a0[1] * var_72cf30a5d801ad49[0];

  if(abs(var_11569d3c8558d30f) < 0.001) {
    return false;
  }

  t1 = (delta[0] * var_72cf30a5d801ad49[1] - delta[1] * var_72cf30a5d801ad49[0]) / var_11569d3c8558d30f;
  t2 = (delta[0] * var_27556aa9a30367a0[1] - delta[1] * var_27556aa9a30367a0[0]) / var_11569d3c8558d30f;
  return t1 > 0 && t2 > 0;
}

function function_3c0d94996db03ce3(trigger, var_e814baa69305ee8a, activity_instance) {
  level endon(#"game_ended");
  trigger endon(#"entitydeleted");
  var_e814baa69305ee8a endon(#"hash_6cb5d6e66c783610");
  timeout = 0;
  var_b05b953a473cbaac = undefined;

  while(timeout < 20) {
    var_1ed98def51761653 = function_4b696423cd6db165(trigger);

    if(!var_1ed98def51761653) {
      function_fdab731a33f8d2f2(var_e814baa69305ee8a);
      return;
    }

    var_f3be698044d11578 = function_beed28c14c0553d9(var_e814baa69305ee8a);

    if(!var_f3be698044d11578) {
      return;
    }

    forward = anglesToForward(var_f3be698044d11578.angles);
    right = vectorcross(forward, (0, 0, 1));
    var_ee6433c31961982d = var_1ed98def51761653.origin - var_f3be698044d11578.origin;

    if(!var_b05b953a473cbaac) {
      var_b05b953a473cbaac = vectordot(right, var_ee6433c31961982d);
    } else {
      side = vectordot(right, var_ee6433c31961982d);

      if(side * var_b05b953a473cbaac < 0) {
        function_fdab731a33f8d2f2(var_e814baa69305ee8a);
        return;
      }
    }

    wait 0.1;
    timeout += 0.1;
  }
}

function function_9ce1eb1748c8b4fa() {
  vehicle = self;
  vehicle endon(#"death");

  if(!getdvarint(@ "hash_5d48bd36115fc2a8", 1)) {
    return;
  }

  wait 5;
  vehicleinfo = level.vehicle.templates.aianims[vehicle vehicle_code::get_vehicle_classname()];

  if(!vehicleinfo) {
    return;
  }

  while(true) {
    vehicle waittill(#"collision", body0, body1, flag0, flag1, position, normal, impulse, ent);

    if(!vehicle.riders || vehicle.riders.size == 0) {
      return;
    }

    if(ent vehicle::is_vehicle() && isPlayer(vehicle_occupancy::get_driver(ent, 1))) {
      attacker = vehicle_occupancy::get_driver(ent);
      var_feb7d5e7c0ab7056 = ent;
      data = vehicle::get_data(var_feb7d5e7c0ab7056 vehicle::get_ref());

      if(!data || data.canfly || data.isboat) {
        continue;
      }

      var_9aae693893b9a9a2 = vehicle function_9cbba1ae667c3483();
      var_a1401a91dc4b1c8d = var_feb7d5e7c0ab7056 function_9cbba1ae667c3483();

      if(var_a1401a91dc4b1c8d < var_9aae693893b9a9a2 * 0.8) {
        continue;
      }

      var_2eda7d91e58a3b6a = var_feb7d5e7c0ab7056 getboundshalfsize();
      var_604cde2047782867 = (0, 20, 5);
      var_fedf7dcb3f62b0fa = var_2eda7d91e58a3b6a + var_604cde2047782867;
      var_fb6e663749c56349 = 0.5;
      var_bb60c7365ed7c3d9 = gettime() + var_fb6e663749c56349 * 1000;

      while(true) {
        if(gettime() > var_bb60c7365ed7c3d9) {
          break;
        }

        var_53b917216fbc80a8 = 0;
        var_51999339ba00aaae = var_feb7d5e7c0ab7056.angles[1];
        var_d894c1ba7bfede36 = var_feb7d5e7c0ab7056 getcentroid();

        orientedbox(var_d894c1ba7bfede36, var_fedf7dcb3f62b0fa * 2, var_feb7d5e7c0ab7056.angles, (1, 0, 0), 0, 1000);

        var_f01e56ddfce13cd6 = [];

        foreach(rider in vehicle.riders) {
          if(isalive(rider) && rider._blackboard.chosenvehicleanimpos_seatalias) {
            var_64bbd5e0cb8e2152 = int(rider._blackboard.chosenvehicleanimpos_seatalias);
            currentseat = vehicleinfo[var_64bbd5e0cb8e2152];
            var_93ecb85b8b30a792 = currentseat.var_14f441f730dc229d;

            if(var_93ecb85b8b30a792) {
              var_795b09a8ad6da1af = rider gettagorigin("j_head");
              var_80d417c885723875 = math::function_4cf4185ddbaca596(var_795b09a8ad6da1af, var_51999339ba00aaae, var_d894c1ba7bfede36, var_fedf7dcb3f62b0fa);

              debugstar(var_795b09a8ad6da1af, (0, 1, 0), 1000, "<dev string:x61>" + var_80d417c885723875, 0.5);

              if(var_80d417c885723875) {
                damage = max(100, rider.maxhealth * 0.3);
                var_3c9f14680f174676 = rider gettagorigin("j_mainroot");
                rider dodamage(damage, var_795b09a8ad6da1af, attacker, undefined, "MOD_IMPACT", undefined, var_3c9f14680f174676);
                var_53b917216fbc80a8 = 1;
              }

              var_f01e56ddfce13cd6[var_f01e56ddfce13cd6.size] = rider;
            }
          }
        }

        if(var_53b917216fbc80a8) {
          if(vehicle::get_turrets(vehicle).size == 0) {
            foreach(rider in var_f01e56ddfce13cd6) {
              rider thread function_27b5ea17ddf1fb25(vehicle);
            }
          }

          wait 0.15;
          continue;
        }

        waitframe();
      }
    }
  }
}

function private function_27b5ea17ddf1fb25(vehicle) {
  self notify(#"hash_a037c30dc597c199");
  self endon(#"hash_a037c30dc597c199");
  agent = self;
  agent endon(#"death");
  wait randomfloatrange(0.2, 0.8);
  agent.var_3d189aa22108290c = 1;
  wait randomfloatrange(7, 12);

  while(true) {
    if(!vehicle || !vehicle.riders || !arraycontains(vehicle.riders, agent)) {
      return;
    }

    if(agent.enemy && distance(agent.enemy.origin, agent.origin) > 500) {
      agent.var_3d189aa22108290c = 0;
      return;
    }

    wait 1;
  }
}

function function_4b9cb0a28bb6273f() {
  vehicle = self;
  vehicle endon(#"death");

  if(vehicle hascomponent("p2p")) {
    vehicle.var_e534fd117fc8fea4 = vehicle function_24e10bf6894fa869("p2p", "steeringMultiplier");
  }

  vehicle childthread function_1bc1f0fe29a36da1();
  vehicle waittill(#"hash_1902fa36c8689f67");
  vehicle notify(#"hash_70aedcda548f1e89");

  if(vehicle hascomponent("p2p")) {
    vehicle setconfigvalue("p2p", "steeringMultiplier", vehicle.var_e534fd117fc8fea4);
  }
}

function private function_1bc1f0fe29a36da1() {
  vehicle = self;
  vehicle endon(#"death");
  vehicle endon(#"hash_70aedcda548f1e89");

  while(true) {
    vehicle waittill(#"collision", body0, body1, flag0, flag1, position, normal, impulse, ent);
    speedmph = vehicle vehicle_getspeed();

    if(getdvarint(@ "hash_959bc8918394ee37", 0)) {
      debugstar(position, (1, 0, 0), 1000, "<dev string:x70>" + ent getentitynumber() + "<dev string:x75>" + impulse + "<dev string:x7b>" + speedmph, 0.5);
      line(position, position + normal * 100, (1, 0, 0), 1, 0, 1000);
      var_ee7375312c0cb1f = function_decb653c5689e4ca(vehicle.model);
      orientedbox(vehicle.origin, var_ee7375312c0cb1f * 2, vehicle.angles, (0, 0, 1), 0, 1000);
      var_ee7375312c0cb1f = vehicle getboundshalfsize();
      orientedbox(vehicle.origin, var_ee7375312c0cb1f * 2, vehicle.angles, (0, 1, 1), 0, 1000);
      br = vehicle gettagorigin("<dev string:x83>");
      BL = vehicle gettagorigin("<dev string:x9f>");
      debugstar(br, (1, 1, 0), 1000, "<dev string:xba>" + distance(br, position), 0.5);
      debugstar(BL, (1, 1, 0), 1000, "<dev string:xc5>" + distance(BL, position), 0.5);
    }

    var_fd86e706b651994 = 8;

    if(ent vehicle::is_vehicle() && isPlayer(vehicle_occupancy::get_driver(ent, 1)) && speedmph >= var_fd86e706b651994) {
      var_feb7d5e7c0ab7056 = ent;
      var_9aae693893b9a9a2 = vehicle function_9cbba1ae667c3483();
      var_a1401a91dc4b1c8d = var_feb7d5e7c0ab7056 function_9cbba1ae667c3483();

      if(var_a1401a91dc4b1c8d < var_9aae693893b9a9a2 * 0.8) {
        continue;
      }

      var_7ce2d31cd9500636 = vehicle gettagorigin("tag_wheel_center_front_right");
      var_7ce2cd1cd94ff904 = vehicle gettagorigin("tag_wheel_center_front_left");
      var_7cf3eb1cd962455a = vehicle gettagorigin("tag_wheel_center_back_right");
      var_7cf3cd1cd9620360 = vehicle gettagorigin("tag_wheel_center_back_left");
      var_2fae9f52c543d92a = distance(position, var_7cf3cd1cd9620360);
      var_2faea152c543dd90 = distance(position, var_7cf3eb1cd962455a);
      var_2f9ca952c52fb1cc = distance(position, var_7ce2d31cd9500636);
      var_2f9cbf52c52fe22e = distance(position, var_7ce2cd1cd94ff904);
      var_da73e6df551f172b = distance(var_7ce2d31cd9500636, var_7cf3eb1cd962455a);
      var_e91a835817241b24 = var_2faea152c543dd90 < var_2fae9f52c543d92a;
      var_6521a3028dd2d10b = undefined;
      var_7dad858453aec9e4 = 18;
      var_f812c1f61eae852f = 50;

      if(var_e91a835817241b24) {
        if(var_2f9ca952c52fb1cc <= var_da73e6df551f172b && var_2faea152c543dd90 <= var_7dad858453aec9e4) {
          var_6521a3028dd2d10b = var_2faea152c543dd90;
        } else if(var_2f9ca952c52fb1cc >= var_da73e6df551f172b && var_2faea152c543dd90 <= var_f812c1f61eae852f) {
          var_6521a3028dd2d10b = var_2faea152c543dd90 * -1;
        }
      } else if(var_2f9cbf52c52fe22e <= var_da73e6df551f172b && var_2fae9f52c543d92a <= var_7dad858453aec9e4) {
        var_6521a3028dd2d10b = var_2fae9f52c543d92a;
      } else if(var_2f9cbf52c52fe22e >= var_da73e6df551f172b && var_2fae9f52c543d92a <= var_f812c1f61eae852f) {
        var_6521a3028dd2d10b = var_2fae9f52c543d92a * -1;
      }

      if(!var_6521a3028dd2d10b) {
        continue;
      }

      vehicle notify(#"hash_b9acb9c26bd92ca8");

      if(vehicle hascomponent("p2p")) {
        var_9e6992033559cdf8 = vehicle.var_92396dcf30699c66.var_9e6992033559cdf8 ?? getdvarfloat(@ "hash_536a158c8f38d74e", 0);

        if(randomfloat(1) >= var_9e6992033559cdf8) {
          vehicle setconfigvalue("p2p", "steeringMultiplier", 0.0002);
        } else {
          Steer = randomfloatrange(1, max(2, vehicle.var_e534fd117fc8fea4));
          vehicle setconfigvalue("p2p", "steeringMultiplier", Steer);

          if(getdvarint(@ "hash_959bc8918394ee37", 0)) {
            debugstar(vehicle.origin, (1, 0.5, 0), 1000, "<dev string:xd0>" + var_9e6992033559cdf8 + "<dev string:xdf>" + Steer, 0.5);
          }
        }
      }

      vehicle function_110418aa73f1197b(var_e91a835817241b24, var_6521a3028dd2d10b, var_a1401a91dc4b1c8d);
      var_59e159d510e65b8a = 1000;
      timeend = gettime() + var_59e159d510e65b8a;

      while(true) {
        waitframe();

        if(gettime() > timeend) {
          break;
        }

        lv = vehicle vehicle_getvelocity();
        var_b972701f5c177b5 = vehicle vehicle_getangularvelocity();
        var_f023185e5b40efa5 = vehicle vehicle_gettopspeedforward();
        var_7607bf718c718ce = min(utility::mph_to_ips(30), utility::mph_to_ips(var_f023185e5b40efa5));
        var_56ca10798fbcd7c4 = coordtransformtranspose(lv, (0, 0, 0), vehicle.angles);
        var_3ad17fa1c074b4b = abs(var_56ca10798fbcd7c4[1]) / var_7607bf718c718ce;
        var_f1a75ac75380c2e0 = 0.6;

        if(var_3ad17fa1c074b4b > var_f1a75ac75380c2e0) {
          vehicle vehphys_force((0, 0.1, 0), (0, 0, 0), 0);

          if(getdvarint(@ "hash_959bc8918394ee37", 0)) {
            var_ee7375312c0cb1f = vehicle getboundshalfsize();
            orientedbox(vehicle.origin, var_ee7375312c0cb1f * 2, vehicle.angles, (1, 1, 1), 0, 1000);
          }

          break;
        }

        vehicle function_110418aa73f1197b(var_e91a835817241b24, var_6521a3028dd2d10b, var_a1401a91dc4b1c8d);
      }

      if(vehicle hascomponent("p2p")) {
        vehicle setconfigvalue("p2p", "steeringMultiplier", vehicle.var_e534fd117fc8fea4);
      }

      vehicle notify(#"hash_72dbb531156002e4");
      wait 1;
    }
  }
}

function private function_110418aa73f1197b(var_e91a835817241b24, var_6521a3028dd2d10b, var_a1401a91dc4b1c8d) {
  veh = self;

  var_e3d75e57058e00ea = 1000;
  var_c087ae2f28d65ff = 0.5;

  var_7ce2d31cd9500636 = veh gettagorigin("tag_wheel_center_front_right");
  var_7ce2cd1cd94ff904 = veh gettagorigin("tag_wheel_center_front_left");
  var_7cf3eb1cd962455a = veh gettagorigin("tag_wheel_center_back_right");
  var_7cf3cd1cd9620360 = veh gettagorigin("tag_wheel_center_back_left");
  var_ebbbc2e767e53e43 = var_6521a3028dd2d10b;
  var_93df8b04f0cbf571 = getdvarint(@ "hash_263d12241703526e", 150);

  if(var_e91a835817241b24) {
    var_32a81372d13d83ec = var_7cf3eb1cd962455a + vectorNormalize(var_7ce2d31cd9500636 - var_7cf3eb1cd962455a) * var_ebbbc2e767e53e43;
    var_9c87548a821968ff = var_32a81372d13d83ec - vectorNormalize(var_7cf3cd1cd9620360 - var_7cf3eb1cd962455a) * var_93df8b04f0cbf571;
  } else {
    var_32a81372d13d83ec = var_7cf3cd1cd9620360 + vectorNormalize(var_7ce2cd1cd94ff904 - var_7cf3cd1cd9620360) * var_ebbbc2e767e53e43;
    var_9c87548a821968ff = var_32a81372d13d83ec - vectorNormalize(var_7cf3eb1cd962455a - var_7cf3cd1cd9620360) * var_93df8b04f0cbf571;
  }

  if(getdvarint(@ "hash_959bc8918394ee37", 0)) {
    line(var_32a81372d13d83ec, var_9c87548a821968ff, (0, 1, 1), 1, 0, var_e3d75e57058e00ea);
    debugstar(var_32a81372d13d83ec, (0, 1, 1), var_e3d75e57058e00ea, "<dev string:xe7>", var_c087ae2f28d65ff);
    debugstar(var_9c87548a821968ff, (0, 1, 1), var_e3d75e57058e00ea, "<dev string:xfd>", var_c087ae2f28d65ff);
  }

  var_d1500d8d60ee6e7b = veh physics_getentitycenterofmass()["unscaled"];
  var_fbd8618d7fbedb7f = anglesToForward(veh.angles);
  var_34ff6a6e6cfed70e = coordtransformtranspose(var_fbd8618d7fbedb7f, (0, 0, 0), veh.angles);
  var_5fdeabc61933baab = getdvarfloat(@ "hash_7f408a6d89db0021", 10);
  impulse = var_5fdeabc61933baab * var_a1401a91dc4b1c8d;
  var_32345f295d0a4dd5 = var_34ff6a6e6cfed70e * -1 * impulse / level.framedurationseconds;
  var_9c605c8a81ef3d08 = coordtransformtranspose(var_9c87548a821968ff, veh.origin, veh.angles);
  veh vehphys_force(var_32345f295d0a4dd5, var_9c605c8a81ef3d08, level.framedurationseconds);

  if(getdvarint(@ "hash_959bc8918394ee37", 0)) {
    var_d5b5b44449476817 = var_32345f295d0a4dd5 * level.framedurationseconds;
    var_d5d49c4449698530 = coordtransform(var_d5b5b44449476817, (0, 0, 0), veh.angles);
    var_31fec64091f44803 = (5, 0, 23);
    var_9c87548a821968ff += var_31fec64091f44803;
    var_4d069d276827da73 = var_9c87548a821968ff - var_d1500d8d60ee6e7b;
    var_66ec02f0494bce43 = vectorcross(var_4d069d276827da73, var_d5d49c4449698530);
    line(var_d1500d8d60ee6e7b, var_d1500d8d60ee6e7b + var_fbd8618d7fbedb7f * 200, (0, 0, 1), 1, 0, 1000);
    debugstar(var_d1500d8d60ee6e7b + var_fbd8618d7fbedb7f * 200, (0, 0, 1), var_e3d75e57058e00ea, "<dev string:x107>", var_c087ae2f28d65ff);
    line(var_9c87548a821968ff, var_9c87548a821968ff + vectorNormalize(var_d5d49c4449698530) * 200, (1, 1, 1), 1, 0, 1000);
    debugstar(var_9c87548a821968ff + vectorNormalize(var_d5d49c4449698530) * 200, (1, 1, 1), var_e3d75e57058e00ea, "<dev string:x10f>", var_c087ae2f28d65ff);
    line(var_d1500d8d60ee6e7b, var_d1500d8d60ee6e7b + vectorNormalize(var_4d069d276827da73) * length(var_4d069d276827da73), (1, 1, 0), 1, 0, 1000);
    debugstar(var_d1500d8d60ee6e7b + vectorNormalize(var_4d069d276827da73) * length(var_4d069d276827da73), (1, 1, 0), var_e3d75e57058e00ea, "<dev string:x117>", var_c087ae2f28d65ff);
    line(var_d1500d8d60ee6e7b, var_d1500d8d60ee6e7b + vectorNormalize(var_66ec02f0494bce43) * 100, (1, 0.5, 1), 1, 0, 1000);
    var_b0a06630341800c5 = undefined;

    if(var_b0a06630341800c5) {
      debugstar(var_d1500d8d60ee6e7b + vectorNormalize(var_66ec02f0494bce43) * 100, (1, 0.5, 1), var_e3d75e57058e00ea, "<dev string:x122>" + length(var_66ec02f0494bce43) + "<dev string:x12b>" + var_b0a06630341800c5, var_c087ae2f28d65ff);
    } else {
      debugstar(var_d1500d8d60ee6e7b + vectorNormalize(var_66ec02f0494bce43) * 100, (1, 0.5, 1), var_e3d75e57058e00ea, "<dev string:x122>" + length(var_66ec02f0494bce43), var_c087ae2f28d65ff);
    }

    dot = vectordot(vectorNormalize(var_4d069d276827da73), vectorNormalize(var_d5d49c4449698530));
    angle = acos(dot);
    debugstar(var_d1500d8d60ee6e7b, (1, 0.5, 1), var_e3d75e57058e00ea, "<dev string:x137>" + dot + "<dev string:x13c>" + angle, var_c087ae2f28d65ff);
  }
}

function function_9846981f8d3b8539(vehicle) {
  gunner = vehicle_ai::function_b74a31eb8af242a0(vehicle, "gunner");

  if(gunner) {
    gunner.var_e59e24fbb46d7d5e = 1;
  }
}

function function_7e00ed344fb484c3(trigger) {
  level endon(#"game_ended");
  trigger endon(#"entitydeleted");

  while(true) {
    if(trigger) {
      drawtrigger(trigger, (0, 0, 1));
    }

    waitframe();
  }
}

function function_d352c25eba3c82b8() {
  var_ecee4c7a40a5452a = 999999;
  var_e5c5de56a4d0cb77 = undefined;

  foreach(var_e814baa69305ee8a in level.var_adee8f81b16c31af) {
    var_4939b73cafc98c33 = function_beed28c14c0553d9(var_e814baa69305ee8a);

    if(var_4939b73cafc98c33) {
      distance = distance(var_4939b73cafc98c33.origin, level.players[0].origin);

      if(distance < var_ecee4c7a40a5452a) {
        var_ecee4c7a40a5452a = distance;
        var_e5c5de56a4d0cb77 = var_e814baa69305ee8a;
      }
    }
  }

  return var_e5c5de56a4d0cb77;
}

function function_972d1cbfe75e4b55() {
  var_e5c5de56a4d0cb77 = function_d352c25eba3c82b8();

  if(!var_e5c5de56a4d0cb77) {
    return;
  }

  function_978e208865b97175(var_e5c5de56a4d0cb77);
}

function function_4fa54136f480b252() {
  var_e5c5de56a4d0cb77 = function_d352c25eba3c82b8();

  if(!var_e5c5de56a4d0cb77) {
    return;
  }

  function_fdab731a33f8d2f2(var_e5c5de56a4d0cb77);
}

function function_b8b7f62c80e0f4b8() {
  devgui::function_9082edeb5db93280("<dev string:x145>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x151>", "<dev string:x15f>", &function_972d1cbfe75e4b55);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x16d>", "<dev string:x17c>", &function_4fa54136f480b252);
  devgui::function_77df7fe7dd273e10();
}

function function_8f20be5c36d00164() {
  self endon(#"death");
  veh = self;
  var_f646066634df681c = (1, 1, 1);

  while(true) {
    if(getdvarint(@ "hash_959bc8918394ee37", 0)) {
      lv = veh vehicle_getvelocity();
      var_b972701f5c177b5 = veh vehicle_getangularvelocity();
      var_f023185e5b40efa5 = veh vehicle_gettopspeedforward();
      speedmph = veh vehicle_getspeed();
      var_7607bf718c718ce = min(utility::mph_to_ips(30), utility::mph_to_ips(var_f023185e5b40efa5));
      var_56ca10798fbcd7c4 = coordtransformtranspose(lv, (0, 0, 0), veh.angles);
      var_3ad17fa1c074b4b = var_56ca10798fbcd7c4[1] / var_7607bf718c718ce;
      posx = getdvarint(@ "hash_1881e8d17b53dec8", 1900);
      posy = getdvarint(@ "hash_1881e9d17b53e0fb", 500);
      linespacing = 20;
      scale = 1.4;
      printtoscreen2d(posx, posy, "<dev string:x18b>", var_f646066634df681c, scale);
      posy += linespacing;
      printtoscreen2d(posx, posy, "<dev string:x195>" + lv + "<dev string:x1a7>" + length(lv), var_f646066634df681c, scale);
      posy += linespacing;
      printtoscreen2d(posx, posy, "<dev string:x1ad>" + var_56ca10798fbcd7c4, var_f646066634df681c, scale);
      posy += linespacing;
      printtoscreen2d(posx, posy, "<dev string:x1c2>" + var_b972701f5c177b5, var_f646066634df681c, scale);
      posy += linespacing;
      printtoscreen2d(posx, posy, "<dev string:x1d5>" + speedmph + "<dev string:x1e0>" + var_f023185e5b40efa5, var_f646066634df681c, scale);
      posy += linespacing;
      printtoscreen2d(posx, posy, "<dev string:x1e2>" + var_7607bf718c718ce, var_f646066634df681c, scale);
      posy += linespacing;
      printtoscreen2d(posx, posy, "<dev string:x1ef>" + var_3ad17fa1c074b4b, var_f646066634df681c, scale);
      posy += linespacing;
      var_bdcf053750b32333 = veh physics_getentitycenterofmass()["<dev string:x1fa>"];
      debugstar(var_bdcf053750b32333, (1, 1, 1), 1, "<dev string:x203>", 0.5);
    }

    waitframe();
  }
}

# /