/********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\ai_vehicle_patrol.gsc
********************************************/

#using script_33e3590e7eb028f3;
#using scripts\mp\br\gametypes\br_dmz_radiation.gsc;
#using script_d63697598f8e713;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_ai;
#using scripts\common\vehicle_roads;
#using scripts\common\vehicle_spawn;
#using scripts\mp\ai_behavior;
#using scripts\mp\ai_mp_controller;

#namespace ai_vehicle_patrol;

function private autoexec init() {
  if(!getmatchrulesdata("commonOption", "spawnVehiclePatrols") || getdvarint(@ "hash_48d451af806ed83b", 0)) {
    return;
  }

  level.var_d444ccbc31b10404 = 0;
  ai_mp_controller::function_7f833bacb64445a6();
  utility::flag_wait("create_script_initialized");
  level.var_a5ea289ea9ded60c = false ? -1 : getmatchrulesdata("commonOption", "vehiclePatrolSpeed");
  function_b935a1e0d99ac0ff();
  utility::registersharedfunc(#"hash_e9a4faa118e3ee53", #"hash_5b711cc54847d209", &function_e4745fcb65df2ff2);

  utility::registersharedfunc(#"hash_e9a4faa118e3ee53", #"hash_c5d89b49f446b1db", &function_c9f230bf8fb77ac8);
  level thread function_655bc52b25fdc81c();

  if(isDefined(level.var_c4303b727f0cc395)) {
    [[level.var_c4303b727f0cc395]]();
  }

  level thread function_ec3e0bbec2c49b50();
  level.var_a3233307a29234c2 = [];
  function_1e61f19f79b19981();
}

function private function_b935a1e0d99ac0ff() {
  pathnodes = utility::getStructArray("vehicle_patrol_node", "script_noteworthy");
  var_9c51715ac8fd765d = getdvarint(@ "hash_9314fc4383c54041", 1) == 1;
  level.var_597ee951f620c8 = [];
  level.var_ad62714a6a03c370 = [];

  foreach(node in pathnodes) {
    if(node.processed) {
      continue;
    }

    pathstruct = ai_mp_controller::function_ad7994ce0f8a6d54(node, undefined, "vehicle_patrol_node");
    function_f31f29a4f8db7341(pathstruct.path);

    foreach(node in pathstruct.path) {
      if(var_9c51715ac8fd765d && !isDefined(node.var_196c7a99dc423815)) {
        goalorigin = node.origin;

        if(!isDefined(level.vehiclenodes)) {
          level.vehiclenodes = utility::create_partition(getallvehiclenodes(), 3500, 1);
        }

        var_ae98ea54b5bb34da = level.vehiclenodes utility::function_822c5feaca90abc1(goalorigin, 1000);
        var_ae98ea54b5bb34da = sortbydistance(var_ae98ea54b5bb34da, goalorigin);

        for(nodeindex = 0; nodeindex < var_ae98ea54b5bb34da.size; nodeindex++) {
          if(level.roads[var_ae98ea54b5bb34da[nodeindex].targetname]) {
            continue;
          }

          node.goalvehiclenode = var_ae98ea54b5bb34da[nodeindex];
          break;
        }
      }

      node.processed = 1;
    }

    if(pathstruct.path[0].script_parameters == "tank") {
      level.var_ad62714a6a03c370[level.var_ad62714a6a03c370.size] = pathstruct;
      continue;
    }

    level.var_597ee951f620c8[level.var_597ee951f620c8.size] = pathstruct;
  }

  if(getdvarint(@ "hash_a912c8e62538d2d0", 0) == 1) {
    level thread function_a746bea5168fcc1c();
  }
}

function private function_ec3e0bbec2c49b50() {
  utility::flag_wait("road_network_built");

  if(getdvarint(@ "hash_8afbce1868ddb1ab", 1) == 1 && -1) {
    foreach(var_c6c4c1448228eeb8, patrolpath in level.var_597ee951f620c8) {
      patrolpath.var_c6c4c1448228eeb8 = var_c6c4c1448228eeb8;
    }

    level.var_597ee951f620c8 = arrayrandomize(level.var_597ee951f620c8);
  }

  foreach(index, pathstruct in level.var_597ee951f620c8) {
    if(!pathstruct || index >= getdvarint(@ "hash_93833a6100a90a8c", 8) && -1) {
      break;
    }

    if(0 && -1 < level.var_597ee951f620c8.size && index != -1) {
      continue;
    }

    function_92b7d5474bc1628e(pathstruct, utility::array_random([%"hash_589e54b7d4954c7", %"hash_59c4340860e0302a", %"hash_66be4f4ee63df510"]), level.var_a5ea289ea9ded60c);
  }

  var_7c03b101fe77ce59 = getdvarint(@ "hash_1b6959c2a405de02", 3);

  if(var_7c03b101fe77ce59 > 0) {
    var_97058bc77aaef54b = randomint(var_7c03b101fe77ce59) + 1;

    foreach(index, pathstruct in level.var_ad62714a6a03c370) {
      if(!pathstruct || index >= var_97058bc77aaef54b) {
        break;
      }

      function_92b7d5474bc1628e(pathstruct, %"hash_69b25f1253af2c6b", 10);
    }
  }

  var_b3a007c448f9a9c3 = true ? getdvarint(@ "hash_a16103b825a3cb35", 10) : 0;

  if(var_b3a007c448f9a9c3 <= 0) {
    return;
  }

  var_ddfcdb502301411 = 0;
  vehicle_roads::function_d8c6e9644ca5eddd();
  var_fdbe7ea2d566668f = arrayrandomize(level.vehiclenodes utility::function_67292ed50d12c006());
  i = 0;

  while(var_ddfcdb502301411 < var_b3a007c448f9a9c3 && i < var_fdbe7ea2d566668f.size) {
    var_26566f1c8aa5c2b = arrayrandomize(var_fdbe7ea2d566668f[i]);
    i += 1;

    foreach(vehiclenode in var_26566f1c8aa5c2b) {
      if(vehiclenode.script_parameters == "infil_area") {
        continue;
      }

      roadstartvehiclenode = function_b38997095da36802(vehiclenode);

      if(!roadstartvehiclenode || !function_37a7168921a87467(roadstartvehiclenode)) {
        continue;
      }

      vehicle = utility::array_random([%"hash_589e54b7d4954c7", %"hash_59c4340860e0302a", %"hash_66be4f4ee63df510"]);

      if(!vehicle_spawn::function_c49e68f891a06e6f(vehiclenode.origin, vehicle)) {
        continue;
      }

      function_5b3313bc8b2069e(vehiclenode, roadstartvehiclenode.targetname, vehicle);
      var_ddfcdb502301411 += 1;
      break;
    }
  }
}

function private function_5b3313bc8b2069e(vehiclenode, var_4e929e6a688742de, vehiclebundle) {
  if(!vehicle::is_loaded(vehiclebundle)) {
    return;
  }

  vehicle = spawnpatrol(vehiclenode.origin, vehiclenode.angles, 1, vehiclebundle);

  if(!isDefined(vehicle)) {
    return;
  }

  vehicle.dontunloadonend = 1;
  var_5021df98f73d2050 = getdvarint(@ "hash_24cfee9a4aea8368", 1) == 1;
  vehicle vehicle_roads::function_b5bd79b51773c046(!var_5021df98f73d2050, 0, 1, vehicle vehicle::is_tank() ? 0 : 31);

  if(!var_5021df98f73d2050) {
    vehicle setconfigvalue("p2p", "stuckTime", 2);
    vehicle setconfigvalue("p2p", "reverseForBehindGoal", 0);
    vehicle setconfigvalue("p2p", "stuckForcedReverseTime", 1);
    vehicle setconfigvalue("p2p", "reverseGasWhileStuck", 0.3);
  }

  vehicle thread function_e4745fcb65df2ff2(level.var_a5ea289ea9ded60c, undefined, undefined, var_4e929e6a688742de, vehiclenode.targetname);

  if(getdvarint(@ "hash_a912c8e62538d2d0", 0) == 1 && 1) {
    vehicle thread function_c69a55f721c0fb13();
  }
}

function private function_92b7d5474bc1628e(pathdata, vehiclebundle, speed) {
  if(!vehicle::is_loaded(vehiclebundle)) {
    return;
  }

  pathdata.direction = 1;
  pathdata.index = 0;

  if(0 && -1 < pathdata.path.size) {
    pathdata.index = -1;
  } else if(true) {
    pathdata.index = randomint(pathdata.path.size - 1);
  }

  for(i = 0; i < pathdata.path.size; i++) {
    spawnnode = pathdata.path[(pathdata.index + i) % (pathdata.path.size - 1)];

    if(spawnnode.goalvehiclenode.script_parameters != "infil_area") {
      break;
    }
  }

  if(false) {
    wait - 1;
  }

  spawnangles = spawnnode.angles;

  if(spawnnode.goalvehiclenode) {
    nextnode = vehicle_roads::function_d5de32e196353afe(spawnnode.goalvehiclenode.target);

    if(nextnode) {
      var_16cc28d823abd48a = vectornormalize2(nextnode.origin - spawnnode.goalvehiclenode.origin);
      var_716c10236e9a3ea9 = vectorcross(var_16cc28d823abd48a, (0, 0, 1));
      spawnangles = axistoangles(var_16cc28d823abd48a, var_716c10236e9a3ea9, (0, 0, 1));
    }
  }

  vehicle = spawnpatrol(spawnnode.origin, spawnangles, pathdata.direction, vehiclebundle);

  if(!isDefined(vehicle)) {
    return;
  }

  vehicle endon(#"death");
  vehicle.pathdata = pathdata;

  if(br_dmz_radiation::function_23a851159c5fcbb2(pathdata.path)) {
    foreach(rider in vehicle.riders) {
      br_dmz_radiation::function_8976f4d93db5c4a9(rider);
    }
  }

  vehicle.dontunloadonend = 1;
  var_5021df98f73d2050 = getdvarint(@ "hash_24cfee9a4aea8368", 1) == 1;
  vehicle vehicle_roads::function_b5bd79b51773c046(!var_5021df98f73d2050, 0, 1, vehicle vehicle::is_tank() ? 0 : 31);

  if(!var_5021df98f73d2050) {
    vehicle setconfigvalue("p2p", "stuckTime", 2);
    vehicle setconfigvalue("p2p", "reverseForBehindGoal", 0);
    vehicle setconfigvalue("p2p", "stuckForcedReverseTime", 1);
    vehicle setconfigvalue("p2p", "reverseGasWhileStuck", 0.3);
  }

  vehicle thread function_e4745fcb65df2ff2(speed);

  if(getdvarint(@ "hash_a912c8e62538d2d0", 0) == 1 && 1) {
    vehicle thread function_c69a55f721c0fb13();
  }
}

function function_e4745fcb65df2ff2(speed, var_1c1d15e4d6d2083c = 0, var_8eb970d786fff9f7, var_c677a1872ed9e343, var_a013e99fabd91cd5, var_89ba907b4dd33b45 = 0) {
  self notify(#"hash_8124ee0a85f538a2");
  self endon(#"hash_8124ee0a85f538a2");
  self endon(#"death");
  self endon(#"stop_patrol");
  self.var_91114e9fbe47928 = 1;
  self.lastlocation = self.origin;
  self.var_b4a4d42e75cbc98e = gettime();
  istank = vehicle::is_tank();
  healthdamagetime = gettime();
  lasthealth = self.health;
  self.snapshotriders = function_46f9072493651dc9(self.riders ?? []);
  var_a8699b918718376c = undefined;
  wasloading = undefined;
  var_1bf96f166eb18378 = undefined;

  while(true) {
    if(vehicle_ai::function_eacf07ee193bd3a(wasloading)) {
      healthdamagetime = gettime();
      self.var_b4a4d42e75cbc98e = gettime();
      lasthealth = self.health;
      self.lastlocation = self.origin;
      self.snapshotriders = function_46f9072493651dc9(self.riders ?? []);
    }

    isloaded = vehicle_ai::function_e97eee217c57136e();

    if(vehicle_ai::function_7fb2807eb0dcc527(wasloading, 1, getdvarint(@ "hash_a912c8e62538d2d0", 0) == 1)) {
      if(self.pathcomplete && var_8eb970d786fff9f7) {
        self thread[[var_8eb970d786fff9f7]]();
      }

      if(isloaded) {
        thread unload();
      }

      vehicle_roads::stop_follow_roads();
      self notify(#"hash_4d73483d3bc2b1a");

      if(!istank) {
        level thread vehicle_spawn::function_d4bf495411e41abd(self);
      }

      return;
    }

    wasloading = self.loading;
    var_34be06b314592e6f = isloaded || istank && var_1bf96f166eb18378;
    var_4a0d533a8a44adb0 = var_34be06b314592e6f && lasthealth - self.health > 100;
    var_6cca322b4f7012f7 = !istank && vehicle_ai::function_d87f5ae34394bf32();
    var_69d1a29566882125 = var_34be06b314592e6f && !var_4a0d533a8a44adb0 && 1 && self.lastlocation && distancesquared(self.origin, self.lastlocation) < 22500 && gettime() - self.var_b4a4d42e75cbc98e > 8000;
    var_9bdc36bb34c752be = var_34be06b314592e6f && !var_69d1a29566882125 && self.goalpoint && br_dmz_radiation::radiation_isinradiation(self.goalpoint);
    var_9227091f360a6a96 = !var_a8699b918718376c || utility::time_has_passed(var_a8699b918718376c, 10);

    if(var_9227091f360a6a96 && (var_4a0d533a8a44adb0 || var_6cca322b4f7012f7 || var_69d1a29566882125 || var_9bdc36bb34c752be)) {
      if(getdvarint(@ "hash_a912c8e62538d2d0", 0) == 1) {
        print3d(self.origin + (0, 0, 100), "<dev string:x24>" + (var_4a0d533a8a44adb0 ? "<dev string:x44>" : var_6cca322b4f7012f7 ? "<dev string:x59>" : var_69d1a29566882125 ? "<dev string:x71>" : "<dev string:x7b>"), (1, 1, 1), 1, 4, 100000);
      }

      self.snapshotriders = function_46f9072493651dc9(self.riders ?? []);
      var_a8699b918718376c = gettime();
      var_1bf96f166eb18378 = undefined;
      vehicle_roads::stop_follow_roads();
      self notify(#"hash_4d73483d3bc2b1a");
      thread unload("combat_run");

      if(istank) {
        return;
      }
    } else if(var_34be06b314592e6f) {
      if(gettime() - healthdamagetime > 3000) {
        healthdamagetime = gettime();
        lasthealth = self.health;
      }

      if(!self.lastlocation || distancesquared(self.origin, self.lastlocation) > 22500) {
        self.var_b4a4d42e75cbc98e = gettime();
        self.lastlocation = self.origin;
      }
    }

    if((isloaded || istank) && !self.unloading && !var_1bf96f166eb18378) {
      var_1bf96f166eb18378 = 1;

      if(self.pathdata) {
        childthread function_f42c557b3feef4c8(self.pathdata, var_89ba907b4dd33b45, var_1c1d15e4d6d2083c, speed);
      } else {
        if(var_89ba907b4dd33b45) {
          [closestnode, var_c677a1872ed9e343] = vehicle_roads::function_a59922ce43367d92(self.origin, 4000, self.angles);
          var_a013e99fabd91cd5 = closestnode.targetname;
        }

        if(var_c677a1872ed9e343 && var_a013e99fabd91cd5) {
          vehicle_roads::function_b5bd79b51773c046(!getdvarint(@ "hash_24cfee9a4aea8368", 1) == 1, undefined, 1, vehicle::is_tank() ? 0 : 31);
          childthread vehicle_roads::follow_roads(var_c677a1872ed9e343, var_a013e99fabd91cd5, 0);
        } else {
          self.forcecancel = 1;
        }
      }

      var_89ba907b4dd33b45 = 1;
    }

    if(var_a8699b918718376c && utility::time_has_passed(var_a8699b918718376c, 10)) {
      var_b0f2ab4e25b5440 = 0;
      self.snapshotriders = function_46f9072493651dc9(self.snapshotriders);

      foreach(rider in self.snapshotriders) {
        if(rider.enemy) {
          var_b0f2ab4e25b5440 = 1;
          break;
        }
      }

      if(var_b0f2ab4e25b5440) {
        var_a8699b918718376c = gettime();
      } else {
        var_a8699b918718376c = undefined;
        thread loadAndReset(self, self.snapshotriders);
      }
    }

    waitframe();
  }
}

function private function_f42c557b3feef4c8(pathdata, var_89ba907b4dd33b45, var_1c1d15e4d6d2083c = 0, speed = "medium", var_8eb970d786fff9f7) {
  self notify(#"hash_6aa8c4b2ba0986c7");
  self endon(#"hash_6aa8c4b2ba0986c7");

  if(!isDefined(self.var_7e483aef312d0d6b)) {
    self.var_7e483aef312d0d6b = pathdata.index;
  }

  self endon(#"stop_patrol");
  self endon(#"hash_4d73483d3bc2b1a");

  if(!var_89ba907b4dd33b45) {
    if(pathdata.direction == -1) {
      self.var_7e483aef312d0d6b--;

      if(!pathdata.path[self.var_7e483aef312d0d6b]) {
        if(var_1c1d15e4d6d2083c) {
          self.pathcomplete = 1;
          return;
        }

        self.var_7e483aef312d0d6b = pathdata.path.size - 1;
      }
    } else {
      self.var_7e483aef312d0d6b++;

      if(!pathdata.path[self.var_7e483aef312d0d6b]) {
        if(var_1c1d15e4d6d2083c) {
          self.pathcomplete = 1;
          return;
        }

        self.var_7e483aef312d0d6b = 0;
      }
    }
  }

  for(node = pathdata.path[self.var_7e483aef312d0d6b]; true; node = pathdata.path[self.var_7e483aef312d0d6b]) {
    if(!node.origin) {
      assertmsg("<dev string:x93>" + (node.targetname ?? "<dev string:xcc>") + "<dev string:xd6>" + (self.origin ?? "<dev string:xcc>"));
      self.pathcomplete = 1;
      return;
    }

    vehicle_roads::function_b5bd79b51773c046(!getdvarint(@ "hash_24cfee9a4aea8368", 1) == 1, undefined, 1, vehicle::is_tank() ? 0 : 31);

    if(node.goalvehiclenode) {
      vehicle_roads::function_c64bd96044937781(node.goalvehiclenode, speed, 1, 1, 0, undefined, 1, undefined, undefined, getdvarint(@ "hash_a912c8e62538d2d0", 0) == 1);
    } else {
      vehicle_roads::function_c64bd96044937781(node.origin, speed, 1, 1, 0, undefined, 1, undefined, undefined, getdvarint(@ "hash_a912c8e62538d2d0", 0) == 1);
    }

    if(getdvarint(@ "hash_a912c8e62538d2d0", 0) == 1) {
      thread debug_utility::drawsphere(node.origin, 512, 30, (0, 1, 1));
    }

    starttime = gettime();
    vehicle::vehicle_paths();

    if(starttime == gettime()) {
      assertmsg("<dev string:xe9>" + self.origin + "<dev string:x12b>");
      self.pathcomplete = 1;
      return;
    }

    if(!function_42a13b2cff692e39(self, node)) {
      continue;
    }

    if(1 && node.var_196c7a99dc423815) {
      switch (node.var_196c7a99dc423815) {
        case #"hash_112771b601a19f38":
          getOutExplore(self, node);
          break;
        case #"hash_5ac1eba9538bbd70":
          function_d509b2b0a4ca3ac9(self, node);
          break;
        case #"hash_e33a99e7969767a7":
          getOutInteraction(self, node);
          break;
      }
    }

    if(pathdata.direction == -1) {
      self.var_7e483aef312d0d6b--;

      if(!pathdata.path[self.var_7e483aef312d0d6b]) {
        if(var_1c1d15e4d6d2083c) {
          self.pathcomplete = 1;
          return;
        }

        self.var_7e483aef312d0d6b = pathdata.path.size - 1;
      }

      continue;
    }

    self.var_7e483aef312d0d6b++;

    if(!pathdata.path[self.var_7e483aef312d0d6b]) {
      if(var_1c1d15e4d6d2083c) {
        self.pathcomplete = 1;
        return;
      }

      self.var_7e483aef312d0d6b = 0;
    }
  }
}

function function_42a13b2cff692e39(vehicle, node, tolerance = 512) {
  dist = distance2d(vehicle.origin, node.origin);

  if(getdvarint(@ "hash_a912c8e62538d2d0", 0) == 1 && 1) {
    thread debug_utility::drawsphere(vehicle.origin, 256, 30, (1, 0, 0));
    thread debug_utility::drawsphere(node.origin, 256, 30, (1, 0, 0));
    thread debug_utility::drawline(vehicle.origin, node.origin, 30, (1, 0, 0));
  }

  if(dist > tolerance) {
    return false;
  }

  return true;
}

function spawnpatrol(origin, angles = (0, 0, 0), direction, vehiclebundle, priority = "medium", category = "vehiclePatrol", riders) {
  subarea = utility::callsharedfunc(#"poi", #"hash_8dbb0d45f903ae1c", origin);
  isareaactive = utility::callsharedfunc(#"poi", #"hash_9b17147de3c397e2", subarea.areaname);

  if(!isareaactive) {
    if(getdvarint(@ "hash_a912c8e62538d2d0", 0) == 1) {
      thread debug_utility::drawsphere(origin, 512, 30, (1, 0, 0));
    }

    return;
  }

  if(isDefined(subarea.poiname)) {
    ispoiactive = utility::callsharedfunc(#"poi", #"poi_ispoiactive", subarea.poiname);

    if(!ispoiactive) {
      if(getdvarint(@ "hash_a912c8e62538d2d0", 0) == 1) {
        thread debug_utility::drawsphere(origin, 512, 30, (1, 0, 0));
      }

      return;
    }
  }

  var_7c056407894a2fd5 = utility::drop_to_ground(origin);

  if(distance(origin, var_7c056407894a2fd5) > 10000) {
    return;
  }

  if(!vehicle::is_tank(vehiclebundle) && !riders.size) {
    agenttypes = utility::callsharedfunc(#"ground", #"hash_fcd7e9fa4cb0879c", vehiclebundle);
    spawners = utility::callsharedfunc(#"ground", #"hash_c96151abc06cb1c1", vehiclebundle, 4, agenttypes, origin, subarea, priority, category);
    riders = utility::callsharedfunc(#"ground", #"hash_40335cd3e80a1fe9", spawners, 4, undefined, priority, category, "patrol", "team_hundred_ninety_four", undefined, vehiclebundle, subarea);

    if(!isDefined(riders) || riders.size == 0) {
      return;
    }

    foreach(rider in riders) {
      if(isent(rider)) {
        rider.var_4f8a92ebabf37ee = getdvarint(@ "hash_4deba55716c47c46", 0);
        rider.var_f60cb46dafea871e = 1;
        rider.var_cef5d8d02e0c6afd = 1;
      }
    }
  }

  spawndata = {
    #spawnmethod: "place_at_position_unsafe", #initai: 1, #showheadicon: 1, #team: "team_hundred_ninety_four", #spawntype: "GAME_MODE", #angles: direction > 0 ? angles : angles + (0, 180, 0), #origin: origin
  };
  vehicle = vehicle::spawn(vehiclebundle, spawndata);

  if(!isDefined(vehicle)) {
    return;
  }

  if(getdvarint(@ "hash_a912c8e62538d2d0", 0) == 1) {
    debugaxis(origin, angles, 500, 1, 0, 1000);
  }

  vehicle callback::add(#"hash_a66f22b6e512afda", &function_7c8e379d04917ede);
  vehicle.var_d1c265e59db4d5bf = getdvarint(@ "hash_9e4fff9024bd3a06", 1);

  if(vehicle vehicle::is_tank()) {
    vehicle utility::callsharedfunc(#"hash_75de7e42bbc49a9b", #"hash_e46f3cee0f643c3a");
  }

  waitframe();

  if(riders.size) {
    vehicle vehicle_ai::load(riders, 1, 1);
  }

  return vehicle;
}

function private function_77dbcaa6aa5cde1e(rider, isdriver) {
  vehicle = self;
  vehicle endon(#"death");
  vehicle endon(#"unloaded");
  rider waittill(#"death");

  if(!(isDefined(vehicle) && isDefined(vehicle.var_7a4124d351fc5184))) {
    return;
  }

  vehicle.var_7a4124d351fc5184 -= isdriver ? 2 : 1;
}

function private function_7c8e379d04917ede(params) {
  self.forcecancel = 1;
}

function private function_6f97c37b749d1539() {
  if(isDefined(self.var_c30f993528bf44af) && gettime() - self.var_c30f993528bf44af > 10000) {
    if(getdvarint(@ "hash_a912c8e62538d2d0", 0) == 1) {
      print3d(self.origin + (0, 0, 100), "<dev string:x171>", (1, 1, 1), 1, 4, 100000);
    }

    thread unload();
    return;
  }

  self.var_c30f993528bf44af = gettime();
  self.var_b4a4d42e75cbc98e = gettime();
  self.lastlocation = self.origin;
  self.pathdata.direction *= -1;
  vehicle_ai::function_d260dc8c71afa7a0(self.pathdata);
  thread vehicle_ai::function_1db0768558d44471(self.pathdata, level.var_a5ea289ea9ded60c, &function_6f97c37b749d1539);
}

function private function_34be06b314592e6f() {
  return distancesquared(self.origin, getclosestpointonnavmesh(self.origin)) < 10000;
}

function unload(var_bd250f90d97b67e5) {
  self notify(#"hash_ff603c86bbe07fdb");

  if(vehicle::is_tank()) {
    vehicle_ai::stop_moving();
    thread utility::callsharedfunc(#"hash_75de7e42bbc49a9b", #"hash_bd6dfdbe0a6cefc1");
    return;
  }

  if(!function_34be06b314592e6f()) {
    self.burndowntime = 4;
    vehicle_spawn::stuck_timeout();
    return;
  }

  vehicle_ai::unload(1, var_bd250f90d97b67e5, var_bd250f90d97b67e5 == "combat_run" ? "moving" : undefined);
}

function private function_f31f29a4f8db7341(path) {
  foreach(node in path) {
    var_ddbb99bd13bffb24 = utility::getStructArray(node.target, "targetname");

    foreach(targetnode in var_ddbb99bd13bffb24) {
      if(targetnode.script_noteworthy == "vehicle_get_out_destination") {
        node.var_59c607f64e2e808e = targetnode;
      }
    }
  }
}

function private getOutExplore(vehicle, node) {
  var_bcb1d4e8918d7d7b = !node.var_cddf5c258009bf57;
  riders = vehicle.riders;
  vehicle vehicle_ai::unload(var_bcb1d4e8918d7d7b);
  var_206bc0cf67753281 = riders;

  foreach(rider in var_206bc0cf67753281) {
    if(!rider || !isalive(rider)) {
      riders = arrayremove(riders, rider);
      continue;
    }

    var_ab137843fd8f6fc6 = node.var_59c607f64e2e808e.origin ?? rider.origin;
    rider ai_behavior::function_4a3c03bb49dd5d76(var_ab137843fd8f6fc6, 512, undefined, "getOutExplore");

    if(getdvarint(@ "hash_a912c8e62538d2d0", 0) == 1) {
      thread debug_utility::drawsphere(var_ab137843fd8f6fc6, 32, 30, (0, 1, 0));
    }

    rider thread ai_behavior::behavior_GuardWander(rider, 256, 32, var_ab137843fd8f6fc6);
  }

  if(var_bcb1d4e8918d7d7b) {
    return;
  }

  wait int(node.var_cddf5c258009bf57);
  loadAndReset(vehicle, riders);
}

function private function_d509b2b0a4ca3ac9(vehicle, node) {
  if(!node.var_afd6492a80b77435) {
    getOutExplore(vehicle, node);
    return;
  }

  riders = vehicle.riders;
  vehicle vehicle_ai::unload(0);
  waitframe();
  var_206bc0cf67753281 = riders;

  foreach(rider in var_206bc0cf67753281) {
    if(!rider || !isalive(rider)) {
      riders = arrayremove(riders, rider);
      continue;
    }

    if(node.var_59c607f64e2e808e.origin) {
      if(getdvarint(@ "hash_a912c8e62538d2d0", 0) == 1) {
        thread debug_utility::drawsphere(node.var_59c607f64e2e808e.origin, 32, 30, (0, 1, 0));
      }

      rider thread ai_behavior::behavior_combatRushOrigin(rider, node.var_59c607f64e2e808e.origin, 32, 32, undefined, undefined, undefined, undefined, &function_907a76462588fc20);
    }

    rider enemy::bt_set_stealth_state("combat", undefined);
    rider.var_34675b8a999ae793 = 10000;
    rider function_82940ab77128faa1(node.var_afd6492a80b77435);
  }

  wait int(node.var_cddf5c258009bf57);
  loadAndReset(vehicle, riders);
}

function function_907a76462588fc20(agent, targetent) {}

function getOutInteraction(vehicle, node) {
  if(!node.var_36d2f6af6369511a) {
    getOutExplore(vehicle, node);
    return;
  }

  riders = vehicle.riders;
  vehicle vehicle_ai::unload(0);
  var_206bc0cf67753281 = riders;

  foreach(rider in var_206bc0cf67753281) {
    if(!rider || !isalive(rider)) {
      riders = arrayremove(riders, rider);
      continue;
    }

    var_ab137843fd8f6fc6 = node.var_59c607f64e2e808e.origin ?? rider.origin;
    rider ai_behavior::function_4a3c03bb49dd5d76(var_ab137843fd8f6fc6, undefined, undefined, "getOutInteraction");

    if(getdvarint(@ "hash_a912c8e62538d2d0", 0) == 1) {
      thread debug_utility::drawsphere(var_ab137843fd8f6fc6, 32, 30, (0, 1, 0));
    }

    rider thread ai_behavior::function_5c6cec6f0ce57f4(rider, var_ab137843fd8f6fc6, node.var_36d2f6af6369511a, undefined, undefined, int(node.var_cddf5c258009bf57), int(node.var_cddf5c258009bf57) + 5, 1024);
  }

  wait int(node.var_cddf5c258009bf57);
  loadAndReset(vehicle, riders);
}

function loadAndReset(vehicle, riders) {
  var_206bc0cf67753281 = riders;

  foreach(rider in var_206bc0cf67753281) {
    if(!rider || !isalive(rider)) {
      riders = arrayremove(riders, rider);
      continue;
    }

    rider leaveinteraction();
    rider notify(#"hash_b82de4299d909fce");
    rider function_8dea53a2dfc74f94(0);
    rider ai_behavior::function_4a3c03bb49dd5d76(vehicle.origin, 128, undefined, "loadAndReset");
    rider enemy::bt_set_stealth_state("idle", undefined);
    rider.stealth_idledemeanor = "patrol";
    rider.var_b52fca22f7f1e144 = "alert";
    rider.var_7a84781005a5b751 = 0;
    rider function_82940ab77128faa1();

    if(rider.interactionnode) {
      rider ai_behavior::function_c60e67787847eadd(rider.interactionnode);
    }
  }

  wait 1;

  if(!vehicle vehicle_ai::can_load(riders)) {
    return;
  }

  var_206bc0cf67753281 = riders;

  foreach(rider in var_206bc0cf67753281) {
    if(!rider || !isalive(rider)) {
      riders = arrayremove(riders, rider);
    }
  }

  if(riders.size > 0) {
    vehicle vehicle_ai::load(riders);
  }

  wait 1;
  var_206bc0cf67753281 = riders;

  foreach(rider in var_206bc0cf67753281) {
    if(!rider || !isalive(rider)) {
      riders = arrayremove(riders, rider);
      continue;
    }

    rider enemy::bt_set_stealth_state("idle", undefined);
    rider.stealth_idledemeanor = "patrol";
    rider.var_b52fca22f7f1e144 = "alert";
    rider.var_7a84781005a5b751 = 0;
    rider function_82940ab77128faa1();
  }
}

function private function_1e61f19f79b19981() {
  pathnodes = utility::getStructArray("vehicle_one_shot_start", "script_noteworthy");

  foreach(node in pathnodes) {
    if(node.processed) {
      continue;
    }

    pathstruct = ai_mp_controller::function_ad7994ce0f8a6d54(node, undefined, "vehicle_one_shot_node");
    function_f31f29a4f8db7341(pathstruct.path);

    foreach(node in pathstruct.path) {
      node.processed = 1;
    }

    level.var_a3233307a29234c2[level.var_a3233307a29234c2.size] = pathstruct;
  }

  if(false) {
    level thread function_421a39e0220fb225();
  }
}

function function_b4a05b1d54751f47(pathdata, vehiclebundle, speed, var_8eb970d786fff9f7) {
  if(!vehicle::is_loaded(vehiclebundle)) {
    return;
  }

  if(isstring(pathdata)) {
    foreach(var_d7501760565ae5b5 in level.var_a3233307a29234c2) {
      if(var_d7501760565ae5b5.path[0].var_8569f07b3c72cd06 == pathdata) {
        pathdata = var_d7501760565ae5b5;
        break;
      }
    }
  }

  if(!pathdata || isstring(pathdata)) {
    return;
  }

  pathdata.direction = 1;
  pathdata.index = 0;
  reinforcenode = pathdata.path[pathdata.index];
  reinforcenode.origin = getgroundposition(reinforcenode.origin, 1, 128);
  vehicle = spawnpatrol(reinforcenode.origin, reinforcenode.angles, pathdata.direction, vehiclebundle);

  if(!isDefined(vehicle)) {
    return;
  }

  if(br_dmz_radiation::function_23a851159c5fcbb2(pathdata.path)) {
    foreach(rider in vehicle.riders) {
      br_dmz_radiation::function_8976f4d93db5c4a9(rider);
    }
  }

  vehicle.pathdata = pathdata;
  vehicle.dontunloadonend = 1;
  var_5021df98f73d2050 = getdvarint(@ "hash_24cfee9a4aea8368", 1) == 1;
  vehicle vehicle_roads::function_b5bd79b51773c046(!var_5021df98f73d2050, undefined, 1, vehicle vehicle::is_tank() ? 0 : 31);

  if(!var_5021df98f73d2050) {
    vehicle setconfigvalue("p2p", "stuckTime", 2);
    vehicle setconfigvalue("p2p", "reverseForBehindGoal", 0);
    vehicle setconfigvalue("p2p", "stuckForcedReverseTime", 1);
    vehicle setconfigvalue("p2p", "reverseGasWhileStuck", 0.3);
  }

  vehicle thread function_e4745fcb65df2ff2(speed, 1, var_8eb970d786fff9f7);

  if(getdvarint(@ "hash_a912c8e62538d2d0", 0) == 1 && 1) {
    vehicle thread function_c69a55f721c0fb13();
  }

  return vehicle;
}

function function_57acfbfbd0f9c0a4() {
  vehicle = self;
  vehicle.dontspawnhusk = 1;
  vehicle::death(vehicle);
}

function private function_421a39e0220fb225() {
  wait 1;

  if(!isDefined(level.var_a3233307a29234c2)) {
    return;
  }

  foreach(pathnum, pathdata in level.var_a3233307a29234c2) {
    if(0 && -1 < level.var_a3233307a29234c2.size && pathnum != -1) {
      continue;
    }

    for(i = 0; i < pathdata.path.size - 1; i++) {
      startnode = pathdata.path[i];
      endnode = pathdata.path[(i + 1) % pathdata.path.size];
      level thread debug_utility::drawline(startnode.origin, endnode.origin, 10000, istrue(pathdata.spawned) ? (0, 1, 0) : (0, 0, 1));
    }
  }

  while(isDefined(level.var_a3233307a29234c2)) {
    foreach(pathnum, pathdata in level.var_a3233307a29234c2) {
      if(0 && -1 < level.var_a3233307a29234c2.size && pathnum != -1) {
        continue;
      }

      foreach(var_3eaf222647f67228, node in pathdata.path) {
        if(isDefined(level.players[0]) && isDefined(level.players[0].origin) && distancesquared(node.origin, level.players[0].origin) < 9000000) {
          print3d(node.origin + (0, 0, 10 * pathnum), "<dev string:x198>" + pathnum + "<dev string:x19e>" + var_3eaf222647f67228, (1, 1, 1), 1, 3);
        }
      }
    }

    waitframe();
  }
}

function private function_655bc52b25fdc81c() {
  setDvar(@ "hash_708c27714785445c", 0);

  while(true) {
    wait 1;

    if(getdvarint(@ "hash_708c27714785445c", 0) == 1) {
      setDvar(@ "hash_708c27714785445c", 0);
      vehiclenode = vehicle_roads::function_a59922ce43367d92(level.players[0].origin, 3000);

      if(!vehiclenode[0]) {
        continue;
      }

      if(!vehicle_spawn::function_c49e68f891a06e6f(vehiclenode[0].origin, %"hash_59c4340860e0302a")) {
        continue;
      }

      function_5b3313bc8b2069e(vehiclenode[0], vehiclenode[1], %"hash_59c4340860e0302a");
    }
  }
}

function private function_a746bea5168fcc1c() {
  wait 1;
  var_c79ddb1779aee56 = 1;
  debugduration = var_c79ddb1779aee56 * 20 + 1;

  while(isDefined(level.var_597ee951f620c8)) {
    foreach(pathnum, pathdata in level.var_597ee951f620c8) {
      if(pathdata.var_c6c4c1448228eeb8) {
        pathnum = pathdata.var_c6c4c1448228eeb8;
      }

      if(0 && -1 < level.var_597ee951f620c8.size && pathnum != -1) {
        continue;
      }

      for(nodeindex = 0; nodeindex < pathdata.path.size; nodeindex++) {
        startnode = pathdata.path[nodeindex];
        endnode = pathdata.path[(nodeindex + 1) % pathdata.path.size];
        line(startnode.origin, endnode.origin, pathdata.spawned ? (0, 1, 0) : (0, 0, 1), 1, 0, debugduration);

        if(isDefined(level.players[0]) && isDefined(level.players[0].origin) && distancesquared(startnode.origin, level.players[0].origin) < 9000000) {
          if(getdvarint(@ "hash_8afbce1868ddb1ab", 1) == 1 && -1) {
            print3d(startnode.origin + (0, 0, 10 * pathnum), "<dev string:x1a5>" + nodeindex, (1, 1, 1), 1, 3, debugduration);
          } else {
            print3d(startnode.origin + (0, 0, 10 * pathnum), "<dev string:x198>" + pathnum + "<dev string:x19e>" + nodeindex, (1, 1, 1), 1, 3, debugduration);
          }
        }

        if(startnode.var_196c7a99dc423815) {
          debugcolor = (0.45, 0.99, 0);
          offset = (0, 0, 10);
          line(startnode.origin + offset, startnode.origin + offset + (0, 0, 2000), debugcolor, 1, 0, debugduration);
          sphere(startnode.origin, 30, debugcolor, 0, debugduration);
          continue;
        }

        if(startnode.goalvehiclenode) {
          debugcolor = (0.3, 0.73, 0.09);
          offset = (0, 0, 10);
          line(startnode.origin + offset, startnode.goalvehiclenode.origin + offset, debugcolor, 1, 0, debugduration);
          line(startnode.goalvehiclenode.origin + offset, startnode.goalvehiclenode.origin + offset + (0, 0, 700), debugcolor, 1, 0, debugduration);
          sphere(startnode.goalvehiclenode.origin, 30, debugcolor, 0, debugduration);

          if(startnode.goalvehiclenode.target) {
            nextnode = vehicle_roads::function_d5de32e196353afe(startnode.goalvehiclenode.target);
            line(startnode.goalvehiclenode.origin + offset, nextnode.origin + offset, debugcolor, 1, 0, debugduration);
          }
        }
      }
    }

    wait var_c79ddb1779aee56;
  }
}

function private function_c69a55f721c0fb13() {
  self endon(#"death");
  start = self.origin + (0, 0, 50);
  end = self.origin + anglesToForward(self.angles) * 400 + (0, 0, 50);

  for(prevpos = self.origin; true; prevpos = self.origin) {
    wait 1;
    level thread debug_utility::drawline(start, end, 10, (1, 1, 1));
    level thread debug_utility::drawsphere(start, 100, 10, (1, 1, 1));
    level thread debug_utility::drawline(self.origin + (0, 0, 200), self.origin + (0, 0, 2048), 1, (1, 0, 0));
    level thread debug_utility::drawline(self.origin, prevpos, 60, (1, 0, 1));

    if(isDefined(self.goalpoint)) {
      level thread debug_utility::drawline(self.origin, self.goalpoint, 1, (0, 1, 0));
    }
  }
}

function function_c9f230bf8fb77ac8() {
  assert(isDefined(level.var_597ee951f620c8), "<dev string:x1b2>");

  foreach(pathdata in level.var_597ee951f620c8) {
    function_ca9b5f189d88c36e(pathdata);
  }
}

function private function_ca9b5f189d88c36e(patroldata) {
  assert(patroldata && patroldata.path && patroldata.path.size > 0);
  result = 1;
  points = [];
  targets = [];
  ignore = [];

  foreach(patrolnode in patroldata.path) {
    if(patrolnode.goalvehiclenode && patrolnode.goalvehiclenode.target) {
      nextnode = vehicle_roads::function_d5de32e196353afe(patrolnode.goalvehiclenode.target);
      assert(nextnode);
      points[points.size] = patrolnode.origin;
      targets[targets.size] = nextnode.origin;
      ignore[ignore.size] = 0;
      continue;
    }

    points[points.size] = patrolnode.origin;
    targets[targets.size] = (0, 0, 0);
    ignore[ignore.size] = 1;
  }

  debugcolor = (0.3, 0.73, 0.09);
  debugduration = 6000;
  offset = (0, 0, 10);

  for(nodeindex = 0; nodeindex < points.size; nodeindex++) {
    var_3ca505999737f7a9 = points[(nodeindex + points.size - 1) % points.size];
    var_91dacb42cf8084e5 = points[nodeindex];
    var_dfaed70d6af5e3fd = points[(nodeindex + 1) % points.size];

    if(!ignore[nodeindex]) {
      nodedirection = vectornormalize2(targets[nodeindex] - var_91dacb42cf8084e5);
      var_1a2e74477f454c96 = vectornormalize2((var_dfaed70d6af5e3fd - var_91dacb42cf8084e5) * (1, 1, 0));
      var_9550f18660f53ff2 = vectornormalize2((var_3ca505999737f7a9 - var_91dacb42cf8084e5) * (1, 1, 0));
      var_4599a4329c42672 = math::anglebetweenvectors(nodedirection, var_9550f18660f53ff2);
      var_e357d93a1a574b96 = math::anglebetweenvectors(nodedirection, var_1a2e74477f454c96);
      var_99d959f42adc0a2 = debugcolor;

      if(var_4599a4329c42672 < var_e357d93a1a574b96) {
        var_99d959f42adc0a2 = (1, 0, 0);
        sphere(var_91dacb42cf8084e5 + offset, 100, var_99d959f42adc0a2, 0, debugduration);
        print3d(var_91dacb42cf8084e5 + offset, "<dev string:x1e6>" + patroldata.path[nodeindex].targetname, (1, 1, 1), 1, 3, debugduration);
        print3d(var_91dacb42cf8084e5 + offset + (0, 0, 150), "<dev string:x1fc>" + patroldata.path[nodeindex].goalvehiclenode.targetname, (1, 1, 1), 1, 3, debugduration);
        println("<dev string:x21e>" + patroldata.path[nodeindex].targetname + "<dev string:x25b>" + patroldata.path[nodeindex].goalvehiclenode.targetname);
        result = 0;
      }

      line(var_91dacb42cf8084e5 + offset, var_91dacb42cf8084e5 + nodedirection * 800 + offset, var_99d959f42adc0a2, 1, 0, debugduration);
    } else {
      var_99d959f42adc0a2 = (0.02, 0.25, 0.17);
    }

    line(var_91dacb42cf8084e5 + offset, var_dfaed70d6af5e3fd + offset + (5, 5, 15), var_99d959f42adc0a2, 1, 0, debugduration);
  }

  return result;
}

# /