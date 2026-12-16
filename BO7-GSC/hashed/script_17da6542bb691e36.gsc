/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_17da6542bb691e36.gsc
**********************************************/

#using script_2202b0478c57bf0d;
#using script_26633cc19c31f1db;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\damagefeedback;
#using scripts\mp\weapons;

#namespace namespace_90d2baa44d8f3f78;

function private autoexec __init__system__() {
  system::register(#"hash_b6d8574c0a05ea39", #"hash_36a29236314b7c74", &pre_main, undefined);
}

function private pre_main() {
  if(!level.package_airdrop.enabled) {
    return;
  }

  level.package_airdrop.var_ced97a3033b9b333 = [];
  level thread function_8ed96706d3ef9e6f();
  level.package_airdrop.var_9299fde1eef86b5d = getdvarint(@ "hash_cca268ebf1268c98", 1) && getdvarint(@ "hash_35242ad4508afdb", 1);
  function_b98e63e9a97775ef();
  function_52dd8e34bdfa8178();
  scriptable::scriptable_adddamagedcallback(&function_1fc1ed9fb3640579);
  utility::registersharedfunc(#"hash_28a0b953fe991701", #"hash_41393b2b66aa7726", &function_6810b415ad2e23e5);
}

function private function_8ed96706d3ef9e6f() {
  level waittill(#"game_ended");

  foreach(drone in level.package_airdrop.var_ced97a3033b9b333) {
    if(!isDefined(drone)) {
      continue;
    }

    drone thread function_6905a67cd601eff2();
  }
}

function private function_b98e63e9a97775ef() {
  level.package_airdrop.patrols = [{
    #waypoints: [(2000, 0, 0), (2000, 2000, 0), (0, 2000, 0), (0, 0, 0)], #var_6b70686ee3dbedfc: [1.5, 1.5, 1.5, 1.5], #var_16bee1ccefdd6c10: [3, 3, 3, 3], #var_1f090efb48eb5ae5: 1, #patrolname: #"patrol_square"}, {
    #waypoints: [(3000, -500, 0), (1500, 1500, 0), (0, -1500, 0), (-1500, 1500, 0), (-3000, -500, 0), (0, 0, 0)], #var_6b70686ee3dbedfc: [2.31, 1.79, 2.63, 2.63, 1.79, 2.31], #var_16bee1ccefdd6c10: [4.12, 3.33, 4.58, 4.58, 3.33, 4.12], #var_1f090efb48eb5ae5: 0, #patrolname: #"patrol_zigzag_wide"}];
  level.package_airdrop.var_cbc5938a284238fd = trace::function_bbd81e56529ef225();
  level.package_airdrop.var_4beb547c30ae1aa0 = trace::function_95e6759db38fe94e();
}

function private function_52dd8e34bdfa8178() {
  var_ca27e2a3a378ebe5 = [{
    #var_ba493c8ae1b4b618: 1.53, #traveltime: 4.58, #offset: (2000, 2000, -500), #var_71e58195a6d88490: #"500", #var_d9ea87adf72ef5ce: #"spawn_x_y_500"}, {
    #var_ba493c8ae1b4b618: 1.53, #traveltime: 4.58, #offset: (-2000, -2000, -500), #var_71e58195a6d88490: #"500", #var_d9ea87adf72ef5ce: #"spawn_nx_ny_500"}, {
    #var_ba493c8ae1b4b618: 1.53, #traveltime: 4.58, #offset: (2000, -2000, -500), #var_71e58195a6d88490: #"500", #var_d9ea87adf72ef5ce: #"spawn_x_ny_500"}, {
    #var_ba493c8ae1b4b618: 1.53, #traveltime: 4.58, #offset: (-2000, 2000, -500), #var_71e58195a6d88490: #"500", #var_d9ea87adf72ef5ce: #"spawn_nx_y_500"}, {
    #var_ba493c8ae1b4b618: 0.27, #traveltime: 0.8, #offset: (0, 0, -500), #var_71e58195a6d88490: #"500", #var_d9ea87adf72ef5ce: #"spawn_c_500"}];
  var_66998b3be1f494f9 = [{
    #var_ba493c8ae1b4b618: 1.59, #traveltime: 4.78, #offset: (2000, 2000, -1000), #var_71e58195a6d88490: #"1000", #var_d9ea87adf72ef5ce: #"spawn_x_y_1000"}, {
    #var_ba493c8ae1b4b618: 1.59, #traveltime: 4.78, #offset: (-2000, -2000, -1000), #var_71e58195a6d88490: #"1000", #var_d9ea87adf72ef5ce: #"spawn_nx_ny_1000"}, {
    #var_ba493c8ae1b4b618: 1.59, #traveltime: 4.78, #offset: (2000, -2000, -1000), #var_71e58195a6d88490: #"1000", #var_d9ea87adf72ef5ce: #"spawn_x_ny_1000"}, {
    #var_ba493c8ae1b4b618: 1.59, #traveltime: 4.78, #offset: (-2000, 2000, -1000), #var_71e58195a6d88490: #"1000", #var_d9ea87adf72ef5ce: #"spawn_nx_y_1000"}, {
    #var_ba493c8ae1b4b618: 0.53, #traveltime: 1.6, #offset: (0, 0, -1000), #var_71e58195a6d88490: #"1000", #var_d9ea87adf72ef5ce: #"spawn_c_1000"}];
  var_cd4fb2850618cc88 = [{
    #var_ba493c8ae1b4b618: 1.84, #traveltime: 5.52, #offset: (2000, 2000, -2000), #var_71e58195a6d88490: #"2000", #var_d9ea87adf72ef5ce: #"spawn_x_y_2000"}, {
    #var_ba493c8ae1b4b618: 1.84, #traveltime: 5.52, #offset: (-2000, -2000, -2000), #var_71e58195a6d88490: #"2000", #var_d9ea87adf72ef5ce: #"spawn_nx_ny_2000"}, {
    #var_ba493c8ae1b4b618: 1.84, #traveltime: 5.52, #offset: (2000, -2000, -2000), #var_71e58195a6d88490: #"2000", #var_d9ea87adf72ef5ce: #"spawn_x_ny_2000"}, {
    #var_ba493c8ae1b4b618: 1.84, #traveltime: 5.52, #offset: (-2000, 2000, -2000), #var_71e58195a6d88490: #"2000", #var_d9ea87adf72ef5ce: #"spawn_nx_y_2000"}, {
    #var_ba493c8ae1b4b618: 1.07, #traveltime: 3.2, #offset: (0, 0, -2000), #var_71e58195a6d88490: #"2000", #var_d9ea87adf72ef5ce: #"spawn_c_2000"}];
  var_fda428f52c452da7 = [{
    #var_ba493c8ae1b4b618: 2.21, #traveltime: 6.62, #offset: (2000, 2000, -3000), #var_71e58195a6d88490: #"3000", #var_d9ea87adf72ef5ce: #"spawn_x_y_3000"}, {
    #var_ba493c8ae1b4b618: 2.21, #traveltime: 6.62, #offset: (-2000, -2000, -3000), #var_71e58195a6d88490: #"3000", #var_d9ea87adf72ef5ce: #"spawn_nx_ny_3000"}, {
    #var_ba493c8ae1b4b618: 2.21, #traveltime: 6.62, #offset: (2000, -2000, -3000), #var_71e58195a6d88490: #"3000", #var_d9ea87adf72ef5ce: #"spawn_x_ny_3000"}, {
    #var_ba493c8ae1b4b618: 2.21, #traveltime: 6.62, #offset: (-2000, 2000, -3000), #var_71e58195a6d88490: #"3000", #var_d9ea87adf72ef5ce: #"spawn_nx_y_3000"}, {
    #var_ba493c8ae1b4b618: 1.59, #traveltime: 4.78, #offset: (0, 0, -3000), #var_71e58195a6d88490: #"3000", #var_d9ea87adf72ef5ce: #"spawn_c_3000"}];
  level.package_airdrop.var_afc3b97ba5d5d1ea = [];
  level.package_airdrop.var_afc3b97ba5d5d1ea = arraycombine(level.package_airdrop.var_afc3b97ba5d5d1ea, var_cd4fb2850618cc88);
  level.package_airdrop.var_afc3b97ba5d5d1ea = arraycombine(level.package_airdrop.var_afc3b97ba5d5d1ea, var_ca27e2a3a378ebe5);
  level.package_airdrop.var_afc3b97ba5d5d1ea = arraycombine(level.package_airdrop.var_afc3b97ba5d5d1ea, var_66998b3be1f494f9);
  level.package_airdrop.var_afc3b97ba5d5d1ea = arraycombine(level.package_airdrop.var_afc3b97ba5d5d1ea, var_fda428f52c452da7);
  level.package_airdrop.var_1debc3ef63906c3c = [];
  level.package_airdrop.var_1debc3ef63906c3c[#"500"] = var_ca27e2a3a378ebe5;
  level.package_airdrop.var_1debc3ef63906c3c[#"1000"] = var_66998b3be1f494f9;
  level.package_airdrop.var_1debc3ef63906c3c[#"2000"] = var_cd4fb2850618cc88;
  level.package_airdrop.var_1debc3ef63906c3c[#"3000"] = var_fda428f52c452da7;
  level.package_airdrop.var_c8ac2b438d125683 = [{
    #offset: (7071, 7071, 0), #statename: #"spawn_x_y_10000"}, {
    #offset: (-7071, -7071, 0), #statename: #"spawn_nx_ny_10000"}, {
    #offset: (7071, -7071, 0), #statename: #"spawn_x_ny_10000"}, {
    #offset: (-7071, 7071, 0), #statename: #"spawn_nx_y_10000"}];
}

function private function_6810b415ad2e23e5(var_43afd42204b001ce) {
  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  dropinfo = function_3730d0f77a780d8d(var_43afd42204b001ce, var_ef8325c1086c2688);
  var_77f2139a6b65cfb7 = dropinfo.var_77f2139a6b65cfb7;
  droplocation = dropinfo.droplocation;
  var_80e8ae6a2d79183a = 0;

  switch (var_ef8325c1086c2688.var_1ff4338c0f2c21dc) {
    case #"hash_4839295dd56c99b6":
      Route = function_b04005f617b93a17(droplocation, var_ef8325c1086c2688);

      if(!isDefined(Route)) {
        return;
      }

      moveyaw = Route.moveyaw;
      spawnlocation = Route.spawnlocation;
      var_9ab6bcbb5d99dfa1 = Route.var_9ab6bcbb5d99dfa1;
      var_80e8ae6a2d79183a = 1;
      break;
    case #"hash_20977be0278d8286":
      var_f306101e28a71fd9 = function_6a78af33f9a214a1(var_43afd42204b001ce);
      var_5543605d9de4a325 = function_2958de8932b7dc50(var_43afd42204b001ce);
      var_9f0e1de2c62dca38 = function_11972d690de467dc(var_43afd42204b001ce, var_ef8325c1086c2688);
      var_791234c19ad182eb = function_30310de07801c07(var_9f0e1de2c62dca38);

      if(var_5543605d9de4a325.size) {
        var_3b16482f1c6e401d = function_e3aac1eb2e7fd3f1(droplocation, var_5543605d9de4a325);

        if(isDefined(var_3b16482f1c6e401d)) {
          tocenter = (var_3b16482f1c6e401d[0] - droplocation[0], var_3b16482f1c6e401d[1] - droplocation[1], 0);
          moveyaw = vectortoangles(tocenter)[1] - 45 + randomfloatrange(-20, 20);
        } else {
          moveyaw = randomfloat(360);
        }
      } else {
        moveyaw = randomfloat(360);
      }

      var_8af46db4ed9de27a = function_606b58d5cd4374ef(droplocation, var_791234c19ad182eb, var_f306101e28a71fd9, moveyaw, var_5543605d9de4a325);

      if(!isDefined(var_8af46db4ed9de27a)) {
        return;
      }

      spawnlocation = droplocation - var_8af46db4ed9de27a.offset;
      var_599c89611404fc2d = var_43afd42204b001ce.extradata.var_599c89611404fc2d == 1;
      var_9ab6bcbb5d99dfa1 = spawnlocation;

      if(var_599c89611404fc2d) {
        var_d6303925357aa29a = function_9f33f5f128fd7013(spawnlocation, moveyaw, var_f306101e28a71fd9, var_5543605d9de4a325);

        if(isDefined(var_d6303925357aa29a)) {
          var_9ab6bcbb5d99dfa1 = (spawnlocation[0] - var_d6303925357aa29a.offset[0], spawnlocation[1] - var_d6303925357aa29a.offset[1], spawnlocation[2] - var_d6303925357aa29a.offset[2]);
        }
      }

      break;
  }

  drone = spawnscriptable(var_ef8325c1086c2688.var_42f483d6f33f4bb7, var_9ab6bcbb5d99dfa1, (0, moveyaw, 0));

  drone function_42c90b9970abc83f((0, 1, 0));

  level.package_airdrop.var_ced97a3033b9b333[level.package_airdrop.var_ced97a3033b9b333.size] = drone;
  drone.health = var_ef8325c1086c2688.dronehealth;
  drone.maxhealth = drone.health;
  drone.var_21cf10766bd21be3 = 0;
  drone.owner = var_43afd42204b001ce.player;
  drone.team = var_43afd42204b001ce.team ?? "drone_dummy_team";
  drone.var_43afd42204b001ce = var_43afd42204b001ce;
  drone.moveyaw = moveyaw;
  drone.var_77f2139a6b65cfb7 = var_77f2139a6b65cfb7;
  drone.var_8af46db4ed9de27a = var_8af46db4ed9de27a;
  drone.droplocation = droplocation;

  if(isDefined(level.package_airdrop.var_3abdd882cee75b4f)) {
    [[level.package_airdrop.var_3abdd882cee75b4f]](drone);
  }

  drone.spawnlocation = spawnlocation;
  drone.var_d6303925357aa29a = var_d6303925357aa29a;
  drone.var_80e8ae6a2d79183a = var_80e8ae6a2d79183a;
  drone.var_9d6e5d4deec14357 = 0;
  drone.var_fe3437bbc52ad866 = var_ef8325c1086c2688.var_fe3437bbc52ad866;
  drone.var_9b90d67237793c7d = 1;
  drone.var_fa6206c41d748e7b = 0;
  drone.var_d8b4e96bdfa6d1a1 = undefined;

  drone function_4ab2b8a4672a716c();

  weapons::function_ef0cb557b1a93af9(drone);
  calloutmarkerping::function_6052d1ed5729bcfc(drone);
  drone namespace_9f3964457e09acb7::function_e9dbf2aaef9f1c96(var_43afd42204b001ce, #"hash_cb68d69fe85eb56f", drone);
  drone namespace_df4ff65d6946b16b::function_8eeb9413290d228a();

  if(drone.var_fe3437bbc52ad866) {
    utility::callsharedfunc(#"emp", #"hash_71bd51894f6f9085", drone, &function_977dafe3d7f3dc2a);

    if(level.var_36218e71baa7e689) {
      drone.var_c5ccf9dff3b5e393 = &function_9df8d8c8ffb546dd;
    }

    if(level.var_36218e71baa7e689) {
      level.var_89fe7f9fa2bc945d[level.var_89fe7f9fa2bc945d.size] = drone;
    }
  }

  return drone function_189d2f8a4ccd9ccf();
}

function private function_3730d0f77a780d8d(var_43afd42204b001ce, var_ef8325c1086c2688) {
  dropheight = var_43afd42204b001ce.var_ec8f5831d8e9e300.dropheight ?? var_ef8325c1086c2688.dropheight;
  var_77f2139a6b65cfb7 = function_682da3c4b5635012(var_43afd42204b001ce, var_ef8325c1086c2688);

  switch (var_ef8325c1086c2688.var_1ff4338c0f2c21dc) {
    case #"hash_4839295dd56c99b6":
      groundlocation = var_43afd42204b001ce.var_838640e7c9cf34be.origin;
      break;
    default:
      var_5543605d9de4a325 = function_2958de8932b7dc50(var_43afd42204b001ce);
      var_41907146691ecaa8 = var_43afd42204b001ce.var_838640e7c9cf34be.origin;

      if(var_5543605d9de4a325.size && !function_41b26ac2990baab0(var_41907146691ecaa8, var_5543605d9de4a325)) {
        var_3b16482f1c6e401d = function_e3aac1eb2e7fd3f1(var_41907146691ecaa8, var_5543605d9de4a325);

        if(isDefined(var_3b16482f1c6e401d)) {
          var_41907146691ecaa8 = (var_3b16482f1c6e401d[0], var_3b16482f1c6e401d[1], var_41907146691ecaa8[2]);
        }
      }

      var_2d366af32606e4f7 = var_41907146691ecaa8 + (0, 0, 5000);
      groundlocation = function_bc0cdc5c160889dd(var_2d366af32606e4f7);

      if(!isDefined(groundlocation)) {
        groundlocation = namespace_9f3964457e09acb7::function_9bb59dc8e54b24b6(var_43afd42204b001ce.var_838640e7c9cf34be);
      }

      if(!isDefined(groundlocation)) {
        logstring("[LIGHTWEIGHT_DRONE] Failed to resolve dry ground for " + var_43afd42204b001ce.var_80bfe8b1a7e67c58 + ". Falling back to dropArea.origin height.");
        groundlocation = var_41907146691ecaa8;
      }

      break;
  }

  droplocation = (groundlocation[0], groundlocation[1], groundlocation[2] + dropheight + var_77f2139a6b65cfb7);
  return {
    #droplocation: droplocation, #var_77f2139a6b65cfb7: var_77f2139a6b65cfb7
  };
}

function private function_c1dac0df96b713c(var_ef8325c1086c2688) {
  if(!isDefined(var_ef8325c1086c2688.var_c604442eba55b918)) {
    logstring("[LIGHTWEIGHT_DRONE] scriptedSpawnOffset is undefined for scripted behavior on drone scriptable " + var_ef8325c1086c2688.var_42f483d6f33f4bb7 + ". Scripted spawn aborted.");
    return;
  }

  var_c604442eba55b918 = utility::function_b73ecb08dfaa1bc5(var_ef8325c1086c2688.var_c604442eba55b918);

  if(var_c604442eba55b918 == (0, 0, 0)) {
    logstring("[LIGHTWEIGHT_DRONE] scriptedSpawnOffset is (0,0,0) for scripted behavior on drone scriptable " + var_ef8325c1086c2688.var_42f483d6f33f4bb7 + ". Scripted spawn aborted.");
    return;
  }

  return var_c604442eba55b918;
}

function private function_b04005f617b93a17(droplocation, var_ef8325c1086c2688) {
  var_c604442eba55b918 = function_c1dac0df96b713c(var_ef8325c1086c2688);

  if(!isDefined(var_c604442eba55b918)) {
    return;
  }

  var_9ab6bcbb5d99dfa1 = droplocation - var_c604442eba55b918;
  return {
    #droplocation: droplocation, #spawnlocation: var_9ab6bcbb5d99dfa1, #var_9ab6bcbb5d99dfa1: var_9ab6bcbb5d99dfa1, #moveyaw: 0
  };
}

function private function_6a78af33f9a214a1(var_43afd42204b001ce) {
  var_80bfe8b1a7e67c58 = var_43afd42204b001ce.var_80bfe8b1a7e67c58;
  return var_43afd42204b001ce.var_ec8f5831d8e9e300.extradata.var_f306101e28a71fd9 ?? level.package_airdrop.var_ef5d3eb1f3996c23[var_80bfe8b1a7e67c58] ?? [];
}

function private function_2958de8932b7dc50(var_43afd42204b001ce) {
  if(level.var_94ab8385b2c28a99.var_b24896085d43cca4 == 0) {
    return [];
  }

  if(isDefined(var_43afd42204b001ce.var_ec8f5831d8e9e300.extradata.var_5daaa4a6edccd264)) {
    return var_43afd42204b001ce.var_ec8f5831d8e9e300.extradata.var_5daaa4a6edccd264;
  }

  radius = level.var_94ab8385b2c28a99.var_4e91e5f74d569143;

  if(radius <= 0) {
    return [];
  }

  hotzones = function_e2a061fcb85d84b5();

  if(!hotzones.size) {
    return [];
  }

  radiussq = radius * radius;
  var_4628c183ffdaf4f1 = [];

  foreach(hotzone in hotzones) {
    var_744bec525373e5c7 = function_4e52a812b6d1d965(hotzone);

    if(!isDefined(var_744bec525373e5c7) || !isDefined(var_744bec525373e5c7.midpoint)) {
      continue;
    }

    center = var_744bec525373e5c7.midpoint;
    var_2e0ebb62620add34 = {
      #radiussq: radiussq, #radius: radius, #z: center[2], #y: center[1], #x: center[0]
    };
    var_4628c183ffdaf4f1[var_4628c183ffdaf4f1.size] = var_2e0ebb62620add34;
  }

  function_faeffeb7de6eab8f(var_4628c183ffdaf4f1);

  return var_4628c183ffdaf4f1;
}

function private function_41b26ac2990baab0(point, var_5543605d9de4a325 = undefined) {
  if(!var_5543605d9de4a325.size) {
    return true;
  }

  point2d = (point[0], point[1], 0);

  foreach(var_2e0ebb62620add34 in var_5543605d9de4a325) {
    if(distance2dsquared((var_2e0ebb62620add34.x, var_2e0ebb62620add34.y, 0), point2d) <= var_2e0ebb62620add34.radiussq) {
      return true;
    }
  }

  return false;
}

function private function_e3aac1eb2e7fd3f1(point, var_5543605d9de4a325 = undefined) {
  if(!var_5543605d9de4a325.size) {
    return;
  }

  var_3b16482f1c6e401d = undefined;
  nearestdistsq = undefined;

  foreach(var_2e0ebb62620add34 in var_5543605d9de4a325) {
    center = (var_2e0ebb62620add34.x, var_2e0ebb62620add34.y, 0);
    distsq = distance2dsquared(center, point);

    if(!isDefined(nearestdistsq) || distsq < nearestdistsq) {
      nearestdistsq = distsq;
      var_3b16482f1c6e401d = center;
    }
  }

  return var_3b16482f1c6e401d;
}

function private function_9f33f5f128fd7013(spawnlocation, moveyaw = 0, var_f306101e28a71fd9 = undefined, var_5543605d9de4a325 = undefined) {
  var_8aa6ab0ad5a9227a = level.package_airdrop.var_c8ac2b438d125683;

  if(!var_8aa6ab0ad5a9227a.size) {
    return;
  }

  indices = [];

  for(i = 0; i < var_8aa6ab0ad5a9227a.size; i++) {
    indices[indices.size] = i;
  }

  indices = arrayrandomize(indices);
  var_b7a45d330661e4e5 = var_f306101e28a71fd9.size;
  var_ff88d3cd6622f06a = var_5543605d9de4a325.size;

  foreach(idx in indices) {
    candidate = var_8aa6ab0ad5a9227a[idx];
    offset = function_a7a3c562775304ae(candidate.offset, moveyaw);
    farpos = (spawnlocation[0] - offset[0], spawnlocation[1] - offset[1], spawnlocation[2] - offset[2]);

    if(var_b7a45d330661e4e5 && function_b31bc78d7ea76317(farpos, spawnlocation, var_f306101e28a71fd9)) {
      continue;
    }

    if(var_ff88d3cd6622f06a && !function_41b26ac2990baab0(farpos, var_5543605d9de4a325)) {
      continue;
    }

    if(trace::ray_trace_passed(farpos, spawnlocation, undefined, level.package_airdrop.var_4beb547c30ae1aa0)) {
      return {
        #offset: offset, #statename: candidate.statename
      };
    }
  }
}

function private function_bc0cdc5c160889dd(origin) {
  result = trace::sphere_trace(origin, (origin[0], origin[1], -10000), 100, undefined, level.package_airdrop.var_4beb547c30ae1aa0);

  if(!isDefined(result) || result["hittype"] == "hittype_none") {
    return;
  }

  return (origin[0], origin[1], result["position"][2]);
}

function private function_e3d98a41bdf8695(eattacker, var_ef6ca27a752e4a4e) {
  drone = self;
  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  var_69597199acdefc98 = drone.origin + (0, 0, var_ef8325c1086c2688.var_e89bbdec27fe1979);
  var_8feb146a17105db2 = drone.angles;
  playsoundatpos(var_69597199acdefc98, "br_deployable_kiosk_detach");
  drone.var_43afd42204b001ce.var_c1a665690b72db5b = drone;
  package = namespace_9f3964457e09acb7::function_2c2cd0fc4ff63793(drone.var_43afd42204b001ce, var_69597199acdefc98, var_69597199acdefc98, var_8feb146a17105db2, var_ef6ca27a752e4a4e);
  drone.var_43afd42204b001ce.var_c1a665690b72db5b = undefined;

  if(!isDefined(package)) {
    return false;
  }

  drone.package = package;
  drone.package.eattacker = eattacker;
  drone.package.var_57eb671c310bb38e = drone namespace_df4ff65d6946b16b::function_c48a408d8c7eb9be();
  drone.var_a1e594c2cae42e0b = 1;
  drone setscriptablepartstate(#"model", #"unloaded");
  drone namespace_df4ff65d6946b16b::function_ac21134d994378d4();
  calloutmarkerping::function_9bd4bf4f8fe74b16(drone, drone.package, 9);
  calloutmarkerping::function_ab4e5514677fba94(drone);
  namespace_9f3964457e09acb7::function_e9dbf2aaef9f1c96(drone.var_43afd42204b001ce, #"hash_e9a6accd033eb4b9", drone, eattacker);
  return true;
}

function private function_11972d690de467dc(var_43afd42204b001ce, var_ef8325c1086c2688) {
  var_9c2067d292892ef0 = var_43afd42204b001ce.extradata.var_2cbebc93d68bfefd || var_43afd42204b001ce.extradata.var_85377ffd195d8d13 || var_43afd42204b001ce.extradata.var_4db60f8220ae9e28 || var_43afd42204b001ce.extradata.var_fa16e498496647f9;
  var_33493f1ab143704c = [];

  if(var_9c2067d292892ef0) {
    if(var_43afd42204b001ce.extradata.var_2cbebc93d68bfefd) {
      var_33493f1ab143704c[var_33493f1ab143704c.size] = #"500";
    }

    if(var_43afd42204b001ce.extradata.var_85377ffd195d8d13) {
      var_33493f1ab143704c[var_33493f1ab143704c.size] = #"1000";
    }

    if(var_43afd42204b001ce.extradata.var_4db60f8220ae9e28) {
      var_33493f1ab143704c[var_33493f1ab143704c.size] = #"2000";
    }

    if(var_43afd42204b001ce.extradata.var_fa16e498496647f9) {
      var_33493f1ab143704c[var_33493f1ab143704c.size] = #"3000";
    }
  } else {
    if(var_ef8325c1086c2688.var_62be558f061b447e) {
      var_33493f1ab143704c[var_33493f1ab143704c.size] = #"500";
    }

    if(var_ef8325c1086c2688.var_c0eabfa341859750) {
      var_33493f1ab143704c[var_33493f1ab143704c.size] = #"1000";
    }

    if(var_ef8325c1086c2688.var_57c84c7be05ecb69) {
      var_33493f1ab143704c[var_33493f1ab143704c.size] = #"2000";
    }

    if(var_ef8325c1086c2688.var_a478be6134fe75e2) {
      var_33493f1ab143704c[var_33493f1ab143704c.size] = #"3000";
    }
  }

  if(!var_33493f1ab143704c.size) {
    return #"2000";
  }

  return var_33493f1ab143704c[randomint(var_33493f1ab143704c.size)];
}

function private function_682da3c4b5635012(var_43afd42204b001ce, var_ef8325c1086c2688) {
  var_9c2067d292892ef0 = var_43afd42204b001ce.extradata.var_cf54e5b423652c8e || var_43afd42204b001ce.extradata.var_f7897b5ee9ec7ffb || var_43afd42204b001ce.extradata.var_311353120c9ce395;
  var_623a2f3a1f27aa4b = [];

  if(var_9c2067d292892ef0) {
    if(var_43afd42204b001ce.extradata.var_cf54e5b423652c8e) {
      var_623a2f3a1f27aa4b[var_623a2f3a1f27aa4b.size] = 0;
    }

    if(var_43afd42204b001ce.extradata.var_f7897b5ee9ec7ffb) {
      var_623a2f3a1f27aa4b[var_623a2f3a1f27aa4b.size] = 500;
    }

    if(var_43afd42204b001ce.extradata.var_311353120c9ce395) {
      var_623a2f3a1f27aa4b[var_623a2f3a1f27aa4b.size] = 1000;
    }
  } else {
    if(var_ef8325c1086c2688.var_2d0e310cb9e6794b) {
      var_623a2f3a1f27aa4b[var_623a2f3a1f27aa4b.size] = 0;
    }

    if(var_ef8325c1086c2688.var_deaa6125d8ecce08) {
      var_623a2f3a1f27aa4b[var_623a2f3a1f27aa4b.size] = 500;
    }

    if(var_ef8325c1086c2688.var_f15ccebaa2fd466) {
      var_623a2f3a1f27aa4b[var_623a2f3a1f27aa4b.size] = 1000;
    }
  }

  if(!var_623a2f3a1f27aa4b.size) {
    return 0;
  }

  return var_623a2f3a1f27aa4b[randomint(var_623a2f3a1f27aa4b.size)];
}

function private function_30310de07801c07(var_9f0e1de2c62dca38) {
  var_97da86b3055a8131 = [#"500", #"1000", #"2000", #"3000"];
  result = [];
  var_3c9e911d6e8e0a88 = 0;

  for(i = 0; i < var_97da86b3055a8131.size; i++) {
    if(var_97da86b3055a8131[i] == var_9f0e1de2c62dca38) {
      var_3c9e911d6e8e0a88 = 1;
    }

    if(var_3c9e911d6e8e0a88) {
      var_86845ebede09cb7b = arrayrandomize(level.package_airdrop.var_1debc3ef63906c3c[var_97da86b3055a8131[i]]);

      foreach(spawninfo in var_86845ebede09cb7b) {
        result[result.size] = spawninfo;
      }
    }
  }

  return result;
}

function private function_a7a3c562775304ae(offset, yaw) {
  if(!yaw) {
    return offset;
  }

  var_6f9d484a1df3ae9c = rotatepointaroundvector((0, 0, 1), (offset[0], offset[1], 0), yaw);
  return (var_6f9d484a1df3ae9c[0], var_6f9d484a1df3ae9c[1], offset[2]);
}

function private function_b31bc78d7ea76317(startpoint, endpoint, var_f306101e28a71fd9 = undefined) {
  if(!var_f306101e28a71fd9.size) {
    return false;
  }

  var_13b21346ba4f95c6 = (startpoint[0], startpoint[1], 0);
  var_721824c71aacc801 = (endpoint[0], endpoint[1], 0);
  var_b88ce031033a308b = min(var_13b21346ba4f95c6[0], var_721824c71aacc801[0]);
  var_2c1c343157bfbc65 = max(var_13b21346ba4f95c6[0], var_721824c71aacc801[0]);
  var_b88cdf31033a2e58 = min(var_13b21346ba4f95c6[1], var_721824c71aacc801[1]);
  var_2c1c333157bfba32 = max(var_13b21346ba4f95c6[1], var_721824c71aacc801[1]);

  foreach(var_672add1fe20fc1b0 in var_f306101e28a71fd9) {
    if(var_672add1fe20fc1b0.radius <= 0) {
      continue;
    }

    if(!isDefined(var_672add1fe20fc1b0.radiussq)) {
      var_672add1fe20fc1b0.radiussq = var_672add1fe20fc1b0.radius * var_672add1fe20fc1b0.radius;
      var_672add1fe20fc1b0.minx = var_672add1fe20fc1b0.x - var_672add1fe20fc1b0.radius;
      var_672add1fe20fc1b0.maxx = var_672add1fe20fc1b0.x + var_672add1fe20fc1b0.radius;
      var_672add1fe20fc1b0.miny = var_672add1fe20fc1b0.y - var_672add1fe20fc1b0.radius;
      var_672add1fe20fc1b0.maxy = var_672add1fe20fc1b0.y + var_672add1fe20fc1b0.radius;
    }

    if(var_2c1c343157bfbc65 < var_672add1fe20fc1b0.minx || var_b88ce031033a308b > var_672add1fe20fc1b0.maxx || var_2c1c333157bfba32 < var_672add1fe20fc1b0.miny || var_b88cdf31033a2e58 > var_672add1fe20fc1b0.maxy) {
      continue;
    }

    cylindercenter = (var_672add1fe20fc1b0.x, var_672add1fe20fc1b0.y, 0);
    closestpoint = pointonsegmentnearesttopoint(var_13b21346ba4f95c6, var_721824c71aacc801, cylindercenter);

    if(distance2dsquared(cylindercenter, closestpoint) <= var_672add1fe20fc1b0.radiussq) {
      return true;
    }
  }

  return false;
}

function private function_606b58d5cd4374ef(droplocation, var_afc3b97ba5d5d1ea, var_f306101e28a71fd9 = undefined, moveyaw = 0, var_5543605d9de4a325 = undefined) {
  var_cbc77a3592b205ae = var_afc3b97ba5d5d1ea ?? function_30310de07801c07(#"2000");
  var_b7a45d330661e4e5 = var_f306101e28a71fd9.size;
  var_ff88d3cd6622f06a = var_5543605d9de4a325.size;

  for(i = 0; i < var_cbc77a3592b205ae.size; i++) {
    var_8af46db4ed9de27a = var_cbc77a3592b205ae[i];
    offset = function_a7a3c562775304ae(var_8af46db4ed9de27a.offset, moveyaw);
    spawnlocation = (droplocation[0] - offset[0], droplocation[1] - offset[1], droplocation[2] - offset[2]);
    var_75714dbeba4e5a3a = {
      #var_ba493c8ae1b4b618: var_8af46db4ed9de27a.var_ba493c8ae1b4b618, #traveltime: var_8af46db4ed9de27a.traveltime, #offset: offset, #var_71e58195a6d88490: var_8af46db4ed9de27a.var_71e58195a6d88490, #var_d9ea87adf72ef5ce: var_8af46db4ed9de27a.var_d9ea87adf72ef5ce
    };

    if(var_b7a45d330661e4e5 && function_b31bc78d7ea76317(droplocation, spawnlocation, var_f306101e28a71fd9)) {
      continue;
    }

    if(var_ff88d3cd6622f06a && !function_41b26ac2990baab0(spawnlocation, var_5543605d9de4a325)) {
      continue;
    }

    groundpos = (spawnlocation[0], spawnlocation[1], spawnlocation[2] - 10000);

    if(!trace::ray_trace_passed(spawnlocation, groundpos, undefined, level.package_airdrop.var_cbc5938a284238fd)) {
      continue;
    }

    if(!trace::ray_trace_passed(droplocation, spawnlocation, undefined, level.package_airdrop.var_4beb547c30ae1aa0)) {
      continue;
    }

    if(isDefined(level.br_circle) && br_circle::function_6bf5d4e680297398(spawnlocation)) {
      var_e4e284950dcf6473 = var_75714dbeba4e5a3a;
      continue;
    }

    return var_75714dbeba4e5a3a;
  }

  if(var_e4e284950dcf6473) {
    return var_e4e284950dcf6473;
  }

  if(var_b7a45d330661e4e5) {
    return var_e4e284950dcf6473;
  }

  var_8af46db4ed9de27a = var_cbc77a3592b205ae[0];
  offset = function_a7a3c562775304ae(var_8af46db4ed9de27a.offset, moveyaw);
  var_cee0efaed91f2a7b = {
    #var_ba493c8ae1b4b618: var_8af46db4ed9de27a.var_ba493c8ae1b4b618, #traveltime: var_8af46db4ed9de27a.traveltime, #offset: offset, #var_71e58195a6d88490: var_8af46db4ed9de27a.var_71e58195a6d88490, #var_d9ea87adf72ef5ce: var_8af46db4ed9de27a.var_d9ea87adf72ef5ce
  };
  return var_cee0efaed91f2a7b;
}

function private function_f9cc05f73658cc0d(var_80bfe8b1a7e67c58) {
  while(!namespace_9f3964457e09acb7::function_c4567c2030476d19(var_80bfe8b1a7e67c58)) {
    wait 0.05;
  }
}

function private function_479abe036302b608(eattacker = undefined) {
  if(self.var_a1e594c2cae42e0b) {
    return 1;
  }

  while(!self.var_a1e594c2cae42e0b) {
    function_f9cc05f73658cc0d(self.var_43afd42204b001ce.var_80bfe8b1a7e67c58);

    if(self.var_a1e594c2cae42e0b) {
      break;
    }

    if(function_e3d98a41bdf8695(eattacker)) {
      break;
    }

    wait 0.05;
  }

  return self.var_a1e594c2cae42e0b;
}

function private function_825105aee5c06ef3() {
  if(isDefined(self.var_d8b4e96bdfa6d1a1)) {
    self setscriptablepartstate(self.var_d8b4e96bdfa6d1a1, #"0");
  }

  self.var_d8b4e96bdfa6d1a1 = undefined;
}

function private function_f7b0f5e58fad6317() {
  drone = self;

  if(!drone.var_ef786972af4cdf00) {
    return false;
  }

  if(drone.var_b53c0ab538b7a7f5) {
    return true;
  }

  if(!drone.var_fa6206c41d748e7b) {
    return false;
  }

  if(drone.var_43afd42204b001ce.extradata.skipdrop) {
    if(drone.var_9b90d67237793c7d) {
      drone thread function_90eac947a8eb3aef();
      return true;
    }

    return false;
  }

  if(drone.var_9b90d67237793c7d) {
    drone thread function_90eac947a8eb3aef();
    return true;
  }

  return false;
}

function private function_6905a67cd601eff2() {
  drone = self;

  if(drone.var_44f52ace6119ee1d) {
    return;
  }

  drone.var_21cf10766bd21be3 = 1;
  drone.var_9b90d67237793c7d = 1;
  drone.var_6c49c172ab28db01 = 1;
  drone thread function_7a48b23074c12bce(randomfloatrange(0.25, 1.5));
}

function private function_d4875264be415776(neworigin) {
  drone = self;
  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  moveyaw = drone.moveyaw ?? 0;
  var_bc86435748e292b6 = spawnscriptable(var_ef8325c1086c2688.var_42f483d6f33f4bb7, neworigin, (0, moveyaw, 0));
  var_bc86435748e292b6.health = drone.health;
  var_bc86435748e292b6.maxhealth = drone.maxhealth;
  var_bc86435748e292b6.var_21cf10766bd21be3 = drone.var_ef786972af4cdf00 == 1;
  var_bc86435748e292b6.owner = drone.owner;
  var_bc86435748e292b6.team = drone.team;
  var_bc86435748e292b6.var_43afd42204b001ce = drone.var_43afd42204b001ce;
  var_bc86435748e292b6.moveyaw = moveyaw;
  var_bc86435748e292b6.var_77f2139a6b65cfb7 = drone.var_77f2139a6b65cfb7;
  var_bc86435748e292b6.var_8af46db4ed9de27a = drone.var_8af46db4ed9de27a;
  var_bc86435748e292b6.droplocation = drone.droplocation;
  var_bc86435748e292b6.spawnlocation = drone.spawnlocation;
  var_bc86435748e292b6.var_80e8ae6a2d79183a = drone.var_80e8ae6a2d79183a;
  var_bc86435748e292b6.var_fe3437bbc52ad866 = drone.var_fe3437bbc52ad866;
  var_bc86435748e292b6.var_9d6e5d4deec14357 = drone.var_9d6e5d4deec14357;
  var_bc86435748e292b6.var_a1e594c2cae42e0b = drone.var_a1e594c2cae42e0b;
  var_bc86435748e292b6.var_904083cc887feb96 = drone.var_904083cc887feb96;
  var_bc86435748e292b6.var_1994a551a4e4de5b = drone.var_1994a551a4e4de5b;
  var_bc86435748e292b6.var_fc180128df7ac0f5 = drone.var_fc180128df7ac0f5;
  var_bc86435748e292b6.var_9b90d67237793c7d = drone.var_9b90d67237793c7d;
  var_bc86435748e292b6.var_fcded9561d2dc483 = drone.var_fcded9561d2dc483;
  var_bc86435748e292b6.var_fa6206c41d748e7b = drone.var_fa6206c41d748e7b;
  var_bc86435748e292b6.var_ef786972af4cdf00 = drone.var_ef786972af4cdf00;
  var_bc86435748e292b6.var_b53c0ab538b7a7f5 = drone.var_b53c0ab538b7a7f5;
  var_bc86435748e292b6.var_d8b4e96bdfa6d1a1 = drone.var_d8b4e96bdfa6d1a1;
  var_bc86435748e292b6.spawntime = drone.spawntime;
  var_bc86435748e292b6.var_57eb671c310bb38e = drone.var_57eb671c310bb38e;

  if(var_bc86435748e292b6.var_a1e594c2cae42e0b) {
    var_bc86435748e292b6 setscriptablepartstate(#"model", #"unloaded");
  }

  if(var_bc86435748e292b6.var_fe3437bbc52ad866) {
    utility::callsharedfunc(#"emp", #"hash_71bd51894f6f9085", var_bc86435748e292b6, &function_977dafe3d7f3dc2a);

    if(level.var_36218e71baa7e689) {
      var_bc86435748e292b6.var_c5ccf9dff3b5e393 = &function_9df8d8c8ffb546dd;
    }

    if(level.var_36218e71baa7e689) {
      level.var_89fe7f9fa2bc945d[level.var_89fe7f9fa2bc945d.size] = var_bc86435748e292b6;
    }
  }

  calloutmarkerping::function_6052d1ed5729bcfc(var_bc86435748e292b6);
  calloutmarkerping::function_9bd4bf4f8fe74b16(drone, var_bc86435748e292b6, 9);
  level.package_airdrop.var_ced97a3033b9b333[level.package_airdrop.var_ced97a3033b9b333.size] = var_bc86435748e292b6;

  if(isDefined(level.package_airdrop.var_3abdd882cee75b4f)) {
    [[level.package_airdrop.var_3abdd882cee75b4f]](var_bc86435748e292b6);
  }

  if(isDefined(level.package_airdrop.var_d3c29d521a5f9b9)) {
    [[level.package_airdrop.var_d3c29d521a5f9b9]](drone);
  }

  level.package_airdrop.var_ced97a3033b9b333 = arrayremove(level.package_airdrop.var_ced97a3033b9b333, drone);
  waitframe();

  if(!isDefined(var_bc86435748e292b6)) {
    level.package_airdrop.var_ced97a3033b9b333 = function_5713d46873b29625(level.package_airdrop.var_ced97a3033b9b333);
    return;
  }

  if(isDefined(drone)) {
    drone freescriptable();
  } else {
    if(isDefined(level.package_airdrop.var_d3c29d521a5f9b9)) {
      [[level.package_airdrop.var_d3c29d521a5f9b9]](var_bc86435748e292b6);
    }

    level.package_airdrop.var_ced97a3033b9b333 = arrayremove(level.package_airdrop.var_ced97a3033b9b333, var_bc86435748e292b6);
    var_bc86435748e292b6 freescriptable();
    return;
  }

  weapons::function_ef0cb557b1a93af9(var_bc86435748e292b6);
  return var_bc86435748e292b6;
}

function private function_a34aadb538efa08d(statename, duration) {
  if(duration <= 0 || !statename || statename == #"") {
    logstring("[LIGHTWEIGHT_DRONE] Invalid scripted spawn move state on airdrop " + self.var_43afd42204b001ce.var_80bfe8b1a7e67c58 + ".");
    return 0;
  }

  self.var_9b90d67237793c7d = 0;
  self setscriptablepartstate(#"move", statename);

  if(!(utility::waittill_notify_or_timeout(#"hash_cd60047b78d1d7a1", duration) != #"hash_cd60047b78d1d7a1")) {
    self.var_9b90d67237793c7d = 1;

    if(function_f7b0f5e58fad6317()) {
      return 1;
    }
  }

  if(!isDefined(self)) {
    return;
  }

  self.var_9b90d67237793c7d = 1;

  if(function_f7b0f5e58fad6317()) {
    return 1;
  }

  return 0;
}

function private function_3d1ab0b8f9c15ed(var_ef8325c1086c2688) {
  foreach(var_83d395de961866c7 in var_ef8325c1086c2688.var_2b94c8417a9dddc) {
    if(function_a34aadb538efa08d(var_83d395de961866c7.statename, var_83d395de961866c7.duration)) {
      return 1;
    }

    if(!isDefined(self)) {
      return;
    }
  }

  return 0;
}

function private function_189d2f8a4ccd9ccf() {
  drone = self;
  level endon(#"game_ended");
  drone endon(#"hash_de7d63119763ef43");
  drone endon(#"hash_23d2726520ea7988");
  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  drone.var_a1e594c2cae42e0b = 0;
  drone.var_9b90d67237793c7d = 1;

  if(drone.var_80e8ae6a2d79183a) {
    if(drone function_3d1ab0b8f9c15ed(var_ef8325c1086c2688)) {
      return [drone.package];
    }

    if(!isDefined(drone)) {
      return;
    }

    if(drone.var_43afd42204b001ce.extradata.skipdrop) {
      var_9ae4b3950522d64e = level.package_airdrop.var_7ddb05aec45027d8[drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58];

      if(isDefined(var_9ae4b3950522d64e.var_fa72dcb0e047f418)) {
        [[var_9ae4b3950522d64e.var_fa72dcb0e047f418]](drone);
      }

      drone thread function_7a48b23074c12bce();
      return [drone.package];
    }
  } else {
    if(isDefined(drone.var_d6303925357aa29a)) {
      drone.var_9b90d67237793c7d = 0;

      drone function_42c90b9970abc83f((0, 0.5, 1));

      drone function_4ab2b8a4672a716c();

      drone setscriptablepartstate(#"move", drone.var_d6303925357aa29a.statename);
      wait 15;

      if(!isDefined(drone)) {
        return;
      }

      drone.var_9b90d67237793c7d = 1;

      if(drone function_f7b0f5e58fad6317()) {
        return [drone.package];
      }

      waitframe();

      if(!isDefined(drone)) {
        return;
      }

      drone = drone function_d4875264be415776(drone.spawnlocation);

      if(!isDefined(drone)) {
        return;
      }

      drone endon(#"hash_de7d63119763ef43");
      drone endon(#"hash_23d2726520ea7988");
      drone.var_9b90d67237793c7d = 1;

      if(drone function_f7b0f5e58fad6317()) {
        return [drone.package];
      }
    }

    if(drone function_6d0fda186c067e6e()) {
      return [drone.package];
    }

    if(drone function_f7b0f5e58fad6317()) {
      return [drone.package];
    }

    if(!(drone utility::waittill_notify_or_timeout(#"hash_cd60047b78d1d7a1", randomfloatrange(var_ef8325c1086c2688.var_50102c78d3af9faa, var_ef8325c1086c2688.var_8ab2746b1a667f94)) != #"hash_cd60047b78d1d7a1")) {
      if(drone function_f7b0f5e58fad6317()) {
        return [drone.package];
      }
    }

    if(!isDefined(drone)) {
      return;
    }

    if(drone.var_43afd42204b001ce.extradata.skipdrop) {
      var_9ae4b3950522d64e = level.package_airdrop.var_7ddb05aec45027d8[drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58];

      if(isDefined(var_9ae4b3950522d64e.var_fa72dcb0e047f418)) {
        [[var_9ae4b3950522d64e.var_fa72dcb0e047f418]](drone);
      }

      drone thread function_7a48b23074c12bce();
      return [drone.package];
    }

    var_a0d943b91deeaab8 = drone.var_8af46db4ed9de27a;
    drone.var_9b90d67237793c7d = 0;

    drone function_42c90b9970abc83f((0, 0.5, 1));

    drone function_4ab2b8a4672a716c();

    drone setscriptablepartstate(#"move", drone.var_8af46db4ed9de27a.var_d9ea87adf72ef5ce);
    wait var_a0d943b91deeaab8.traveltime + var_a0d943b91deeaab8.var_ba493c8ae1b4b618;

    if(!isDefined(drone)) {
      return;
    }

    drone.var_9b90d67237793c7d = 1;

    if(drone function_f7b0f5e58fad6317()) {
      return [drone.package];
    }

    if(!isDefined(drone)) {
      return;
    }
  }

  drone function_a68f5ae9310ee04d();

  if(!(drone utility::waittill_notify_or_timeout(#"hash_cd60047b78d1d7a1", randomfloatrange(var_ef8325c1086c2688.var_75171c24a3eec53e, var_ef8325c1086c2688.var_2720c5ff328f0a94)) != #"hash_cd60047b78d1d7a1")) {
    if(drone function_f7b0f5e58fad6317()) {
      return [drone.package];
    }
  }

  if(!isDefined(drone)) {
    return;
  }

  var_77f2139a6b65cfb7 = drone.var_77f2139a6b65cfb7;

  if(var_77f2139a6b65cfb7) {
    drone.var_21cf10766bd21be3 = 1;
    drone = drone function_d4875264be415776(drone.droplocation);

    if(!isDefined(drone)) {
      return;
    }

    drone endon(#"hash_de7d63119763ef43");
    drone endon(#"hash_23d2726520ea7988");
    drone.var_9b90d67237793c7d = 1;

    if(drone function_f7b0f5e58fad6317()) {
      return [drone.package];
    }

    var_7c375183234efca = var_77f2139a6b65cfb7 == 500 ? #"descent_500" : #"Descent";
    drone.var_9b90d67237793c7d = 0;

    drone function_42c90b9970abc83f((1, 0, 0));

    drone function_4ab2b8a4672a716c();

    drone setscriptablepartstate(#"move", var_7c375183234efca);
    wait var_77f2139a6b65cfb7 == 500 ? 2 : 4;

    if(!isDefined(drone)) {
      return;
    }

    drone.var_9b90d67237793c7d = 1;

    if(drone function_f7b0f5e58fad6317()) {
      return [drone.package];
    }

    if(!(drone utility::waittill_notify_or_timeout(#"hash_cd60047b78d1d7a1", randomfloatrange(var_ef8325c1086c2688.var_30da358252911ed5, var_ef8325c1086c2688.var_971281789a49568b)) != #"hash_cd60047b78d1d7a1")) {
      if(drone function_f7b0f5e58fad6317()) {
        return [drone.package];
      }
    }

    if(!isDefined(drone)) {
      return;
    }
  }

  drone endon(#"death");

  if(drone function_f7b0f5e58fad6317()) {
    return [drone.package];
  }

  function_f9cc05f73658cc0d(drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58);

  if(!isDefined(drone)) {
    return;
  }

  if(drone.var_ef786972af4cdf00) {
    if(!drone.var_fa6206c41d748e7b) {
      if(!var_ef8325c1086c2688.var_8d7e5a7b809e8661 && !drone.var_43afd42204b001ce.extradata.skipdrop && !drone.var_a1e594c2cae42e0b) {
        if(!drone function_479abe036302b608(drone.var_fcded9561d2dc483)) {
          return [drone.package];
        }
      }

      drone.var_fa6206c41d748e7b = 1;
    }

    if(drone function_f7b0f5e58fad6317()) {
      return [drone.package];
    }
  }

  if(!var_ef8325c1086c2688.var_8d7e5a7b809e8661 && !drone.var_43afd42204b001ce.extradata.skipdrop && !drone.var_a1e594c2cae42e0b) {
    drone thread function_e3d98a41bdf8695();
  }

  drone thread function_7a48b23074c12bce();
  return [drone.package];
}

function private function_ba2451b3eed0f001(origin, patrol, var_6649f0c6f6b6a792 = 0, var_f306101e28a71fd9 = undefined, moveyaw = 0, var_5543605d9de4a325 = undefined) {
  if(!patrol.waypoints) {
    return true;
  }

  var_37ed0317829cd295 = origin[2] + -60;
  prevpoint = (origin[0], origin[1], var_37ed0317829cd295);
  var_c7ed7c6d7630ce6f = isDefined(level.br_circle);
  var_b7a45d330661e4e5 = var_f306101e28a71fd9.size;
  var_ff88d3cd6622f06a = isDefined(var_5543605d9de4a325) ? var_5543605d9de4a325.size : 0;

  drawdebug = getdvarint(@ "hash_98ece78f3d5b137b", 0) == 1;

  foreach(var_2969a8f04dd9b74e in patrol.waypoints) {
    var_65a6f2c199b29a83 = function_a7a3c562775304ae(var_2969a8f04dd9b74e, moveyaw);
    waypoint = (origin[0] + var_65a6f2c199b29a83[0], origin[1] + var_65a6f2c199b29a83[1], var_37ed0317829cd295);
    var_c0f8a76d5c99efc2 = var_b7a45d330661e4e5 && function_b31bc78d7ea76317(prevpoint, waypoint, var_f306101e28a71fd9);
    var_7bc7fbaa74ad27d6 = 0;

    if(var_6649f0c6f6b6a792) {
      var_7bc7fbaa74ad27d6 = !trace::ray_trace_passed(prevpoint, waypoint, undefined, level.package_airdrop.var_4beb547c30ae1aa0);
    }

    if(drawdebug && (var_6649f0c6f6b6a792 || var_b7a45d330661e4e5)) {
      line(prevpoint, waypoint, var_7bc7fbaa74ad27d6 || var_c0f8a76d5c99efc2 ? (1, 0, 0) : (0, 1, 0), 1, 0, 3000);
    }

    if(var_7bc7fbaa74ad27d6 || var_c0f8a76d5c99efc2) {
      return false;
    }

    if(var_c7ed7c6d7630ce6f && br_circle::function_6bf5d4e680297398(waypoint)) {
      return false;
    }

    prevpoint = waypoint;
  }

  return true;
}

function private function_6d0fda186c067e6e() {
  self endon(#"death");
  self endon(#"hash_23d2726520ea7988");
  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[self.var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;

  if(var_ef8325c1086c2688.var_7963aba6f607355c <= 0 || self.var_43afd42204b001ce.extradata.var_862f398e80cb8798) {
    return false;
  }

  var_6649f0c6f6b6a792 = 1;
  var_f306101e28a71fd9 = function_6a78af33f9a214a1(self.var_43afd42204b001ce);
  moveyaw = self.moveyaw ?? 0;
  var_5543605d9de4a325 = function_2958de8932b7dc50(self.var_43afd42204b001ce);
  var_ff88d3cd6622f06a = var_5543605d9de4a325.size;
  var_fc4123a1b6cde273 = [];

  foreach(patrol in level.package_airdrop.patrols) {
    if(var_ff88d3cd6622f06a && !patrol.var_1f090efb48eb5ae5) {
      continue;
    }

    if(function_ba2451b3eed0f001(self.origin, patrol, var_6649f0c6f6b6a792, var_f306101e28a71fd9, moveyaw, var_5543605d9de4a325)) {
      var_fc4123a1b6cde273[var_fc4123a1b6cde273.size] = patrol;
    }
  }

  if(!var_fc4123a1b6cde273.size) {
    return false;
  }

  var_c2f269e2359fe192 = self.origin;

  for(i = 0; i < var_ef8325c1086c2688.var_7963aba6f607355c; i++) {
    if(self.var_ef786972af4cdf00) {
      function_825105aee5c06ef3();
      return false;
    }

    var_c6c4c1448228eeb8 = randomint(var_fc4123a1b6cde273.size);
    patrol = var_fc4123a1b6cde273[var_c6c4c1448228eeb8];

    if(patrol) {
      patrolname = patrol.patrolname;
      var_d30ef0ef2abf559f = patrol.var_16bee1ccefdd6c10;
      var_233a7ffc91bf1c87 = patrol.var_6b70686ee3dbedfc;

      for(j = 0; j < var_d30ef0ef2abf559f.size; j++) {
        if(self.var_ef786972af4cdf00) {
          function_825105aee5c06ef3();
          return false;
        }

        if(var_ff88d3cd6622f06a && isDefined(patrol.waypoints) && j < patrol.waypoints.size && isDefined(level.br_circle)) {
          var_65a6f2c199b29a83 = function_a7a3c562775304ae(patrol.waypoints[j], moveyaw);
          var_f67ea04a90170998 = (var_c2f269e2359fe192[0] + var_65a6f2c199b29a83[0], var_c2f269e2359fe192[1] + var_65a6f2c199b29a83[1], var_c2f269e2359fe192[2]);

          if(br_circle::function_6bf5d4e680297398(var_f67ea04a90170998)) {
            function_825105aee5c06ef3();
            return false;
          }
        }

        function_751356cc5fbf04e1();
        self.var_d8b4e96bdfa6d1a1 = patrolname;
        self.var_9b90d67237793c7d = 0;

        function_42c90b9970abc83f((0, 0.5, 1));

        function_4ab2b8a4672a716c();

        self setscriptablepartstate(patrolname, getxhash("" + j + 1));

        if(!(utility::waittill_notify_or_timeout(#"hash_cd60047b78d1d7a1", var_d30ef0ef2abf559f[j]) != #"hash_cd60047b78d1d7a1")) {
          self.var_9b90d67237793c7d = 1;
          function_a68f5ae9310ee04d();
          function_825105aee5c06ef3();
          return false;
        }

        self.var_9b90d67237793c7d = 1;
        function_a68f5ae9310ee04d();

        if(self.var_ef786972af4cdf00) {
          function_825105aee5c06ef3();
          return false;
        }

        if(!(utility::waittill_notify_or_timeout(#"hash_cd60047b78d1d7a1", var_233a7ffc91bf1c87[j]) != #"hash_cd60047b78d1d7a1")) {
          function_825105aee5c06ef3();
          return false;
        }

        if(self.var_ef786972af4cdf00) {
          function_825105aee5c06ef3();
          return false;
        }

        if(!(utility::waittill_notify_or_timeout(#"hash_cd60047b78d1d7a1", randomfloatrange(var_ef8325c1086c2688.var_b512932ff1235d2f, var_ef8325c1086c2688.var_5436c9e68f0a80a9)) != #"hash_cd60047b78d1d7a1")) {
          function_825105aee5c06ef3();
          return false;
        }
      }

      self setscriptablepartstate(patrolname, #"0");
      self.var_d8b4e96bdfa6d1a1 = undefined;
    }
  }

  return false;
}

function private function_a68f5ae9310ee04d() {
  self setscriptablepartstate(#"relocation_sfx", #"idle");
}

function private function_751356cc5fbf04e1() {
  self setscriptablepartstate(#"relocation_sfx", #"moving");
}

function private function_42c90b9970abc83f(color) {
  if(!getdvarint(@ "hash_763b13be421f88d", 0)) {
    return;
  }

  sphere(self.origin, 96, color, 1, 800);
}

function private function_faeffeb7de6eab8f(var_5543605d9de4a325) {
  if(!getdvarint(@ "hash_763b13be421f88d", 0)) {
    return;
  }

  foreach(var_2e0ebb62620add34 in var_5543605d9de4a325) {
    var_985189fcf995cb9b = var_2e0ebb62620add34.z ?? 0;
    var_ae72a4375a0d5cd5 = (var_2e0ebb62620add34.x, var_2e0ebb62620add34.y, var_985189fcf995cb9b - 500);
    toppoint = (var_2e0ebb62620add34.x, var_2e0ebb62620add34.y, var_985189fcf995cb9b + 3000);
    cylinder(var_ae72a4375a0d5cd5, toppoint, var_2e0ebb62620add34.radius, (1, 0.5, 0), 1, 800);
  }
}

function private function_4ab2b8a4672a716c() {
  if(!getdvarint(@ "hash_763b13be421f88d", 0)) {
    return;
  }

  if(!isDefined(self.var_43afd42204b001ce)) {
    return;
  }

  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[self.var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  var_84f78695b05d457b = getxhashsourcename(self.var_43afd42204b001ce.var_80bfe8b1a7e67c58) ?? "<dev string:x24>" + self.var_43afd42204b001ce.var_80bfe8b1a7e67c58;
  var_2c659579445398f = getxhashsourcename(var_ef8325c1086c2688.type) ?? "<dev string:x24>" + var_ef8325c1086c2688.type;
  var_81ad046e18790f97 = getxhashsourcename(var_ef8325c1086c2688.var_1ff4338c0f2c21dc) ?? "<dev string:x24>" + var_ef8325c1086c2688.var_1ff4338c0f2c21dc;
  var_1dc1866e6d640bd3 = isDefined(self.var_8af46db4ed9de27a) ? getxhashsourcename(self.var_8af46db4ed9de27a.var_71e58195a6d88490) ?? "<dev string:x24>" + self.var_8af46db4ed9de27a.var_71e58195a6d88490 : "<dev string:x25>";
  var_a1c234a4a6bf5bfe = self.origin + (0, 0, 120);
  label = "<dev string:x27>" + var_84f78695b05d457b + "<dev string:x2f>" + var_2c659579445398f + "<dev string:x3b>" + var_81ad046e18790f97 + "<dev string:x3f>" + var_1dc1866e6d640bd3 + "<dev string:x4a>" + (self.var_77f2139a6b65cfb7 ?? 0);
  print3d(var_a1c234a4a6bf5bfe, label, (1, 1, 0), 1, 1.2, 900, 1);
}

function private function_1fc1ed9fb3640579(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(!level.package_airdrop.var_ced97a3033b9b333.size) {
    return;
  }

  if(!instance || !instance.var_43afd42204b001ce) {
    return;
  }

  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[instance.var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;

  if(var_ef8325c1086c2688.type != #"hash_41393b2b66aa7726" || !var_ef8325c1086c2688.var_c11f182c49a6ea82) {
    return;
  }

  if(instance.var_21cf10766bd21be3) {
    return;
  }

  var_71e9dc6d57cd0631 = isPlayer(eattacker) ? eattacker : eattacker.owner;
  var_a9083bbfa2c465e8 = isPlayer(var_71e9dc6d57cd0631);

  if(var_a9083bbfa2c465e8) {
    if(isDefined(objweapon) && objweapon.offhandtype == "secondary" && var_71e9dc6d57cd0631 getoffhandsecondaryclass() == "grapplinghook") {
      if(!level.package_airdrop.var_9299fde1eef86b5d) {
        var_71e9dc6d57cd0631 cancelgrapple();
      }

      return;
    }
  }

  instance.health -= idamage;

  if(var_a9083bbfa2c465e8) {
    var_795e8a31194a39ac = {
      #var_3e13d05260eee4e1: 1, #var_4dba57e6e29ded8e: 1, #var_f561a4dd442b0d91: 1
    };
    var_71e9dc6d57cd0631 damagefeedback::updatehitmarker("hitequip", instance.health <= 0, 0, 1, "hitequip", undefined, undefined, var_795e8a31194a39ac, 1);
  }

  if(instance.health <= 0) {
    instance thread function_e083636f4fa9aab3(var_71e9dc6d57cd0631);
    return;
  }

  if(var_a9083bbfa2c465e8) {
    instance namespace_df4ff65d6946b16b::function_c86427bd7d0b3189(var_71e9dc6d57cd0631);
    namespace_9f3964457e09acb7::function_e9dbf2aaef9f1c96(instance.var_43afd42204b001ce, #"hash_ad000e5ba06523ee", instance, var_71e9dc6d57cd0631);
  }
}

function private function_7a48b23074c12bce(predelay = 0) {
  if(self.var_44f52ace6119ee1d) {
    return;
  }

  self.var_44f52ace6119ee1d = 1;
  self endon(#"death");
  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[self.var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  function_825105aee5c06ef3();
  function_a68f5ae9310ee04d();
  wait predelay;

  if(!self.var_43afd42204b001ce.extradata.skipdrop) {
    self setscriptablepartstate(#"model", #"unloaded");
  }

  self setscriptablepartstate(#"move", #"exit");
  wait var_ef8325c1086c2688.var_3684447841b3ba58;
  namespace_9f3964457e09acb7::function_e9dbf2aaef9f1c96(self.var_43afd42204b001ce, #"hash_82fb75eefaf0a89a", self);
  namespace_df4ff65d6946b16b::function_526012cdc7caf315();

  if(level.package_airdrop.var_d3c29d521a5f9b9) {
    [[level.package_airdrop.var_d3c29d521a5f9b9]](self);
  }

  level.package_airdrop.var_ced97a3033b9b333 = arrayremove(level.package_airdrop.var_ced97a3033b9b333, self);
  level notify(#"hash_b725273b968f9756");
  self freescriptable();
}

function private function_90eac947a8eb3aef() {
  drone = self;
  level endon(#"game_ended");
  drone endon(#"death");

  if(drone.var_b53c0ab538b7a7f5) {
    return;
  }

  drone.var_b53c0ab538b7a7f5 = 1;

  if(!drone.var_a1e594c2cae42e0b) {
    function_f9cc05f73658cc0d(drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58);
    drone function_e3d98a41bdf8695(drone.var_fcded9561d2dc483);
  }

  drone notify(#"hash_23d2726520ea7988");
  drone function_825105aee5c06ef3();
  drone setscriptablepartstate(#"smoke", #"enabled");

  if(randomint(100) < 15) {
    wait randomfloatrange(0.1, 0.6);

    if(!isDefined(drone)) {
      return;
    }

    drone namespace_df4ff65d6946b16b::function_256f49a397e552ff();

    if(level.package_airdrop.var_d3c29d521a5f9b9) {
      [[level.package_airdrop.var_d3c29d521a5f9b9]](drone);
    }

    level.package_airdrop.var_ced97a3033b9b333 = arrayremove(level.package_airdrop.var_ced97a3033b9b333, drone);
    level notify(#"hash_b725273b968f9756");
    drone freescriptable();
    return;
  }

  wait randomfloatrange(0.25, 1.5);

  if(!isDefined(drone)) {
    return;
  }

  drone thread function_7a48b23074c12bce();
}

function private function_977dafe3d7f3dc2a(data) {
  drone = self;
  level endon(#"game_ended");
  drone endon(#"death");

  if(drone.var_ef786972af4cdf00) {
    return;
  }

  drone notify(#"hash_cd60047b78d1d7a1");
  drone.var_ef786972af4cdf00 = 1;
  drone.var_fcded9561d2dc483 = data.attacker;
  drone.var_21cf10766bd21be3 = 1;

  if(isDefined(drone.var_d8b4e96bdfa6d1a1)) {
    drone.var_9b90d67237793c7d = 1;
    drone function_a68f5ae9310ee04d();
    drone function_825105aee5c06ef3();
  }

  drone.var_fa6206c41d748e7b = 1;

  if(drone.var_9b90d67237793c7d) {
    drone thread function_90eac947a8eb3aef();
  }
}

function private function_9df8d8c8ffb546dd(data) {
  thread function_977dafe3d7f3dc2a(data);
}

function private function_e083636f4fa9aab3(eattacker) {
  drone = self;
  drone.var_21cf10766bd21be3 = 1;
  drone endon(#"death");
  drone notify(#"hash_de7d63119763ef43");
  drone namespace_df4ff65d6946b16b::function_ce8365a343fe648d(eattacker);
  drone namespace_df4ff65d6946b16b::function_fb19909cdff52447(eattacker);
  namespace_9f3964457e09acb7::function_e9dbf2aaef9f1c96(drone.var_43afd42204b001ce, #"hash_852023c9f529dca6", drone, eattacker);
  var_ef6ca27a752e4a4e = drone namespace_df4ff65d6946b16b::function_fe5e5ec4101d44dc();

  if(!drone.var_a1e594c2cae42e0b) {
    drone setscriptablepartstate(#"smoke", #"enabled");
    function_f9cc05f73658cc0d(drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58);
    drone function_e3d98a41bdf8695(eattacker, var_ef6ca27a752e4a4e);
  }

  drone namespace_df4ff65d6946b16b::function_256f49a397e552ff();

  if(level.package_airdrop.var_d3c29d521a5f9b9) {
    [[level.package_airdrop.var_d3c29d521a5f9b9]](drone);
  }

  level.package_airdrop.var_ced97a3033b9b333 = arrayremove(level.package_airdrop.var_ced97a3033b9b333, drone);
  level notify(#"hash_b725273b968f9756");
  drone freescriptable();
}