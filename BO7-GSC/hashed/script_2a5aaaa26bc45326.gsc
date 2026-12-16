/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2a5aaaa26bc45326.gsc
**********************************************/

#using script_2202b0478c57bf0d;
#using script_26633cc19c31f1db;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\damagefeedback;
#using scripts\mp\weapons;

#namespace namespace_13d6a823fb364dea;

function private autoexec __init__system__() {
  system::register(#"hash_d32634bec6de2935", #"hash_36a29236314b7c74", &pre_main, undefined);
}

function private pre_main() {
  if(!level.package_airdrop.enabled) {
    return;
  }

  level.package_airdrop.var_20752dbe2e8b4a47 = [];
  level thread function_e383ac8d1544066b();
  utility::registersharedfunc(#"hash_28a0b953fe991701", #"hash_d03933715f9746cc", &function_a6b97d86b3d5be99);
}

function private function_e383ac8d1544066b() {
  level waittill(#"game_ended");

  foreach(drone in level.package_airdrop.var_20752dbe2e8b4a47) {
    if(!isDefined(drone) || drone.var_44f52ace6119ee1d || drone.var_dcf7b7678590b6c5 || drone.var_f97ddc37d2cacd36) {
      continue;
    }

    drone thread function_6905a67cd601eff2();
  }
}

function private function_6905a67cd601eff2() {
  drone = self;
  drone endon(#"main_drone_destroyed");

  if(drone.var_44f52ace6119ee1d || drone.var_dcf7b7678590b6c5 || drone.var_f97ddc37d2cacd36) {
    return;
  }

  behaviorsettings = level.package_airdrop.var_7ddb05aec45027d8[drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  drone.var_21cf10766bd21be3 = 1;
  drone setCanDamage(0);
  drone notify(#"hash_84941674cca5e76d");
  drone notify(#"stop_moving");

  if(!behaviorsettings.var_8d7e5a7b809e8661 && !drone.var_43afd42204b001ce.extradata.skipdrop && !drone.var_a1e594c2cae42e0b) {
    var_ef6ca27a752e4a4e = drone function_4c9331f364c0b70a();
    drone function_4e9df023166f6742(undefined, var_ef6ca27a752e4a4e);
  }

  if(randomint(100) < 35) {
    wait randomfloatrange(0.1, 0.6);

    if(!isDefined(drone)) {
      return;
    }

    drone namespace_df4ff65d6946b16b::function_256f49a397e552ff();
    drone namespace_df4ff65d6946b16b::function_3168a034ee7decb5();
    drone function_106af240fb18f2e0();
    drone delete();
    return;
  }

  drone thread function_7a48b23074c12bce(randomfloatrange(0.25, 1.5));
}

function private function_a6b97d86b3d5be99(var_43afd42204b001ce) {
  behaviorsettings = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;

  if(var_43afd42204b001ce.var_ec8f5831d8e9e300.var_7084bdfcc2baa617) {
    droplocation = var_43afd42204b001ce.var_ec8f5831d8e9e300.var_7084bdfcc2baa617;
  } else {
    groundlocation = namespace_9f3964457e09acb7::function_15ad4ce1fcf6748f(var_43afd42204b001ce.var_838640e7c9cf34be.origin) ?? var_43afd42204b001ce.var_838640e7c9cf34be.origin;
    dropheight = var_43afd42204b001ce.var_ec8f5831d8e9e300.dropheight ?? behaviorsettings.dropheight;
    droplocation = (groundlocation[0], groundlocation[1], groundlocation[2] + dropheight);
  }

  drone = spawn("script_model", droplocation);
  drone setModel(behaviorsettings.dronemodel);
  drone.angles = var_43afd42204b001ce.var_ec8f5831d8e9e300.var_b0cf0f4caf0b9499 ?? (0, 0, 0);
  drone setCanDamage(1);
  drone enableaimassist();
  drone.var_514172427acb20c1 = &function_bb490c52d8dffb3b;
  drone.health = var_43afd42204b001ce.var_ec8f5831d8e9e300.var_6e78597b2f37546c ?? behaviorsettings.dronehealth;
  drone.maxhealth = var_43afd42204b001ce.var_ec8f5831d8e9e300.var_ade9115bd059f056 ?? behaviorsettings.dronehealth;
  drone.owner = var_43afd42204b001ce.player;
  drone.team = var_43afd42204b001ce.team ?? "drone_dummy_team";
  drone.var_43afd42204b001ce = var_43afd42204b001ce;
  drone.var_a1e594c2cae42e0b = 0;
  drone.var_21cf10766bd21be3 = 0;
  drone.spawnlocation = droplocation;
  drone.var_fe3437bbc52ad866 = behaviorsettings.var_fe3437bbc52ad866;
  weapons::function_ef0cb557b1a93af9(drone);

  if(behaviorsettings.var_5a56c0c764b7a755) {
    drone.var_456cf4bf1b715118 = spawnscriptable(behaviorsettings.var_5a56c0c764b7a755, drone.origin);
    drone.var_456cf4bf1b715118 utility::scriptable_setparententity(drone, (0, 0, behaviorsettings.var_e89bbdec27fe1979));
  }

  drone namespace_df4ff65d6946b16b::function_9e7626e811447e42();
  function_8cea566167e35b04(drone, var_43afd42204b001ce.var_ec8f5831d8e9e300.var_d2feaf1e7079831d);
  level.package_airdrop.var_20752dbe2e8b4a47[level.package_airdrop.var_20752dbe2e8b4a47.size] = drone;
  calloutmarkerping::function_6052d1ed5729bcfc(drone);

  if(drone.var_fe3437bbc52ad866) {
    utility::callsharedfunc(#"emp", #"hash_71bd51894f6f9085", drone, &function_977dafe3d7f3dc2a);

    if(level.var_36218e71baa7e689) {
      drone.var_c5ccf9dff3b5e393 = &function_9df8d8c8ffb546dd;
    }

    if(level.var_36218e71baa7e689) {
      level.var_89fe7f9fa2bc945d[level.var_89fe7f9fa2bc945d.size] = drone;
    }
  }

  drone namespace_9f3964457e09acb7::function_e9dbf2aaef9f1c96(var_43afd42204b001ce, #"hash_cb68d69fe85eb56f", drone);
  drone namespace_df4ff65d6946b16b::function_8eeb9413290d228a();
  drone thread function_2e32e363bba89747();
  drone thread function_dd57a89fdf90c6cd();
}

function private function_8cea566167e35b04(drone, eattacker) {
  behaviorsettings = level.package_airdrop.var_7ddb05aec45027d8[drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  now = gettime();
  drone.targetplayer = eattacker;
  drone.lastattacker = eattacker;
  drone.var_431a541c919cfed1 = 0;
  drone.var_b2a55cf858bab65a = behaviorsettings.var_8139ce47dd06fbb0;
  drone.var_ea8113b034db4ba5 = drone.angles[1];
  drone.var_1ffe7021d6fdf7ca = drone.angles[1];
  drone.var_6e0dd18fd1037fec = drone.angles[1];
  drone.droporigin = drone.var_43afd42204b001ce.var_838640e7c9cf34be.origin;
  drone.var_c6f24c128f315724 = now;
  drone.var_7a128697215b4c97 = now;
  drone.var_8c1d0084a4f03151 = 0;
  drone.var_d811a597fd3a6771 = drone.origin[2];
  drone.var_8ef6e8c9d6d975af = 0;
  drone.var_70a270a9c36101ae = 0;
  drone.var_9bbfb47540ffd193 = 0;
  drone.var_505d58445149b0e5 = 0;
  drone.var_46abfca91bf4538f = 0;
  drone.var_7e234d45e587e24d = 0;
  drone.var_7543d7c29172e65f = 0;
  drone.var_d63af54b76276dfe = 0;
  drone.var_ab96b519cc3603d0 = 0;
  drone.var_1eb092b0eeac4d81 = drone.origin[2];
  drone.var_7629eac10ec2ee88 = behaviorsettings.var_6109d8ca45d6e5da;
  drone.var_c0fe0d0126ed0a63 = undefined;
  initialvelocity = drone.var_43afd42204b001ce.var_ec8f5831d8e9e300.var_5a1a4638f0b8eae1;

  if(initialvelocity) {
    var_a9d821f6f2fdb303 = distance((initialvelocity[0], initialvelocity[1], 0), (0, 0, 0));

    if(var_a9d821f6f2fdb303 > 1) {
      drone.var_431a541c919cfed1 = min(var_a9d821f6f2fdb303, behaviorsettings.var_8139ce47dd06fbb0);
      drone.var_1ffe7021d6fdf7ca = vectortoangles(vectornormalize2(initialvelocity))[1];
      drone.var_6e0dd18fd1037fec = drone.var_1ffe7021d6fdf7ca;
      tiltmag = drone.var_431a541c919cfed1 / behaviorsettings.var_8139ce47dd06fbb0;

      if(tiltmag > 1) {
        tiltmag = 1;
      }

      var_d40d553e25232d45 = anglesToForward((0, drone.var_ea8113b034db4ba5, 0));
      var_72ae21a1d0e13a0a = anglestoright((0, drone.var_ea8113b034db4ba5, 0));
      movedir = anglesToForward((0, drone.var_1ffe7021d6fdf7ca, 0));
      var_e00df220e589891e = behaviorsettings.var_4a1b493b08f85598 * tiltmag;
      drone.var_70a270a9c36101ae = var_e00df220e589891e * vectordot(movedir, var_d40d553e25232d45);
      drone.var_9bbfb47540ffd193 = var_e00df220e589891e * vectordot(movedir, var_72ae21a1d0e13a0a);
    }

    drone.var_8ef6e8c9d6d975af = initialvelocity[2];
  }
}

function private function_bb490c52d8dffb3b(drone, impulse) {
  if(!drone || drone.var_21cf10766bd21be3 || impulse <= 0) {
    return;
  }

  vehicle = self;
  attacker = vehicle_occupancy::get_driver(vehicle);

  if(!isDefined(attacker)) {
    attacker = vehicle;
  }

  drone dodamage(drone.health, drone.origin, attacker, vehicle, "MOD_CRUSH");
}

function private function_dd57a89fdf90c6cd() {
  drone = self;
  level endon(#"game_ended");
  drone endon(#"main_drone_destroyed");

  while(true) {
    waitframe();
    drone waittill(#"damage", idamage, eattacker, vdir, vpoint, smeansofdeath, smodelname, stagname, spartname, idflags, objweapon);

    if(drone.var_21cf10766bd21be3) {
      continue;
    }

    if(!isPlayer(eattacker)) {
      if(isPlayer(eattacker.owner)) {
        eattacker = eattacker.owner;
      } else {
        continue;
      }
    }

    drone.health -= int(idamage);
    drone.lastattacker = eattacker;
    var_795e8a31194a39ac = {
      #var_3e13d05260eee4e1: 1, #var_4dba57e6e29ded8e: 1, #var_f561a4dd442b0d91: 1
    };
    eattacker damagefeedback::updatehitmarker("hitequip", drone.health <= 0, 0, 1, "hitequip", undefined, undefined, var_795e8a31194a39ac, 1);
    drone namespace_df4ff65d6946b16b::function_c86427bd7d0b3189(eattacker);
    namespace_9f3964457e09acb7::function_e9dbf2aaef9f1c96(drone.var_43afd42204b001ce, #"hash_ad000e5ba06523ee", drone, eattacker);

    if(drone.health <= 0) {
      drone thread function_e083636f4fa9aab3(eattacker, vdir, vpoint);
      return;
    }

    drone.targetplayer = eattacker;
    drone.var_c6f24c128f315724 = gettime();
    drone thread function_b60d1001c5a03c14();
  }
}

function private function_e3d98a41bdf8695(eattacker, var_ef6ca27a752e4a4e) {
  drone = self;
  behaviorsettings = level.package_airdrop.var_7ddb05aec45027d8[drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;

  if(drone.var_a1e594c2cae42e0b) {
    return true;
  }

  var_69597199acdefc98 = drone.origin + (0, 0, behaviorsettings.var_e89bbdec27fe1979);
  var_8feb146a17105db2 = drone.angles;
  playsoundatpos(var_69597199acdefc98, "br_deployable_kiosk_detach");

  if(utility::issharedfuncdefined(#"hash_d03933715f9746cc", #"hash_a9a996be7041689a")) {
    drone utility::callsharedfunc(#"hash_d03933715f9746cc", #"hash_a9a996be7041689a", eattacker ?? drone.lastattacker);
  }

  package = namespace_9f3964457e09acb7::function_2c2cd0fc4ff63793(drone.var_43afd42204b001ce, var_69597199acdefc98, var_69597199acdefc98, var_8feb146a17105db2, var_ef6ca27a752e4a4e);

  if(!isDefined(package)) {
    return false;
  }

  drone namespace_df4ff65d6946b16b::function_3168a034ee7decb5();
  drone function_106af240fb18f2e0();
  drone.package = package;
  drone.package.eattacker = eattacker ?? drone.lastattacker;
  drone.package.var_57eb671c310bb38e = drone namespace_df4ff65d6946b16b::function_c48a408d8c7eb9be();
  drone.var_a1e594c2cae42e0b = 1;
  drone namespace_df4ff65d6946b16b::function_ac21134d994378d4();
  calloutmarkerping::function_9bd4bf4f8fe74b16(drone, drone.package, 9);
  calloutmarkerping::function_ab4e5514677fba94(drone);
  namespace_9f3964457e09acb7::function_e9dbf2aaef9f1c96(drone.var_43afd42204b001ce, #"hash_e9a6accd033eb4b9", drone, eattacker ?? drone.lastattacker);
  return true;
}

function private function_4c9331f364c0b70a() {
  forward = anglesToForward((0, self.var_1ffe7021d6fdf7ca ?? self.angles[1], 0));
  var_7d174cb43e804935 = self.var_431a541c919cfed1 ?? 0;
  verticalspeed = self.var_8ef6e8c9d6d975af ?? 0;
  return (forward[0] * var_7d174cb43e804935, forward[1] * var_7d174cb43e804935, verticalspeed);
}

function private function_f9cc05f73658cc0d(var_80bfe8b1a7e67c58) {
  while(!namespace_9f3964457e09acb7::function_c4567c2030476d19(var_80bfe8b1a7e67c58)) {
    waitframe();
  }
}

function private function_4e9df023166f6742(eattacker = undefined, var_ef6ca27a752e4a4e = undefined) {
  drone = self;

  while(true) {
    if(!isDefined(drone)) {
      return 0;
    }

    if(drone.var_a1e594c2cae42e0b) {
      return 1;
    }

    function_f9cc05f73658cc0d(drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58);

    if(!isDefined(drone)) {
      return 0;
    }

    if(drone.var_a1e594c2cae42e0b) {
      return 1;
    }

    if(drone function_e3d98a41bdf8695(eattacker, var_ef6ca27a752e4a4e)) {
      return 1;
    }

    waitframe();
  }
}

function private function_7a48b23074c12bce(predelay = 0) {
  drone = self;

  if(drone.var_44f52ace6119ee1d) {
    return;
  }

  drone.var_44f52ace6119ee1d = 1;
  drone endon(#"main_drone_destroyed");
  behaviorsettings = level.package_airdrop.var_7ddb05aec45027d8[drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  wait predelay;
  drone notify(#"hash_84941674cca5e76d");
  drone notify(#"stop_moving");
  lifetime = behaviorsettings.var_3684447841b3ba58;
  var_2024b9a8bb752418 = drone.origin + (0, 0, behaviorsettings.var_1564b16dac510452);
  drone moveTo(var_2024b9a8bb752418, lifetime, lifetime, 0);
  wait lifetime;

  if(!isDefined(drone)) {
    return;
  }

  namespace_9f3964457e09acb7::function_e9dbf2aaef9f1c96(drone.var_43afd42204b001ce, #"hash_82fb75eefaf0a89a", drone);
  drone delete();
}

function private function_977dafe3d7f3dc2a(data) {
  drone = self;
  drone endon(#"main_drone_destroyed");

  if(drone.var_dcf7b7678590b6c5 || drone.var_f97ddc37d2cacd36) {
    return;
  }

  drone.var_dcf7b7678590b6c5 = 1;
  drone.var_21cf10766bd21be3 = 1;
  drone setCanDamage(0);
  drone notify(#"hash_84941674cca5e76d");
  drone notify(#"stop_moving");

  if(!drone.var_a1e594c2cae42e0b) {
    var_ef6ca27a752e4a4e = drone function_4c9331f364c0b70a();
    drone function_4e9df023166f6742(data.attacker, var_ef6ca27a752e4a4e);
  }

  if(!isDefined(drone)) {
    return;
  }

  drone function_106af240fb18f2e0();

  if(!drone.var_a1e594c2cae42e0b) {
    return;
  }

  if(randomint(100) < 35) {
    wait randomfloatrange(0.1, 0.6);

    if(!isDefined(drone)) {
      return;
    }

    drone namespace_df4ff65d6946b16b::function_256f49a397e552ff();
    drone namespace_df4ff65d6946b16b::function_3168a034ee7decb5();
    drone function_106af240fb18f2e0();
    drone delete();
    return;
  }

  drone thread function_7a48b23074c12bce(randomfloatrange(0.25, 1.5));
}

function private function_9df8d8c8ffb546dd(data) {
  thread function_977dafe3d7f3dc2a(data);
}

function private function_e083636f4fa9aab3(eattacker, damagedir, impactpoint) {
  drone = self;

  if(drone.var_f97ddc37d2cacd36 || drone.var_dcf7b7678590b6c5) {
    return;
  }

  drone.var_f97ddc37d2cacd36 = 1;
  drone.var_21cf10766bd21be3 = 1;
  drone notify(#"hash_84941674cca5e76d");
  drone notify(#"stop_moving");
  drone notify(#"main_drone_destroyed");
  drone namespace_df4ff65d6946b16b::function_ce8365a343fe648d(eattacker);
  namespace_9f3964457e09acb7::function_e9dbf2aaef9f1c96(drone.var_43afd42204b001ce, #"hash_852023c9f529dca6", drone, eattacker);
  var_ef6ca27a752e4a4e = drone function_4c9331f364c0b70a();
  drone namespace_df4ff65d6946b16b::function_fb19909cdff52447(eattacker);

  if(!drone.var_a1e594c2cae42e0b) {
    drone function_4e9df023166f6742(eattacker, var_ef6ca27a752e4a4e);
  }

  drone namespace_df4ff65d6946b16b::function_256f49a397e552ff();
  drone namespace_df4ff65d6946b16b::function_3168a034ee7decb5();
  drone function_106af240fb18f2e0();
  drone delete();
}

function private function_106af240fb18f2e0() {
  if(self.var_456cf4bf1b715118) {
    self.var_456cf4bf1b715118 utility::scriptable_clearparententity();
    self.var_456cf4bf1b715118 freescriptable();
    self.var_456cf4bf1b715118 = undefined;
  }
}

function private function_82145ca370109644(behaviorsettings, var_32450519c578b5ff, avoidwater) {
  drone = self;
  players = getplayersinradius(drone.origin, behaviorsettings.var_93bcd261a63c2f96 + 1500);
  var_3963ad4cccc43c08 = (0, 0, 0);
  var_64e9ba7b5cf672b = 0;
  nearestdist = behaviorsettings.var_93bcd261a63c2f96;
  var_d76f0d7ee9c9df68 = undefined;

  foreach(player in players) {
    if(!isalive(player)) {
      continue;
    }

    dist = distance2d(drone.origin, player.origin);

    if(dist >= behaviorsettings.var_93bcd261a63c2f96) {
      continue;
    }

    dir = vectornormalize2(drone.origin - player.origin);
    weight = 1 - dist / behaviorsettings.var_93bcd261a63c2f96;
    var_3963ad4cccc43c08 += dir * weight;
    var_64e9ba7b5cf672b = 1;

    if(dist < nearestdist) {
      nearestdist = dist;
      var_d76f0d7ee9c9df68 = player;
    }
  }

  var_dacca04996fbcdf5 = drone.droporigin ?? drone.spawnlocation ?? drone.origin;
  var_1bdb0e1fd1eb5a1c = isDefined(level.br_circle) && (behaviorsettings.var_1bdb0e1fd1eb5a1c ?? 1);

  if(var_1bdb0e1fd1eb5a1c && br_circle::function_6bf5d4e680297398(var_dacca04996fbcdf5)) {
    var_dacca04996fbcdf5 = br_circle::getdangercircleorigin() ?? var_dacca04996fbcdf5;
  }

  var_6ffdf2ceff7e2473 = (var_dacca04996fbcdf5[0], var_dacca04996fbcdf5[1], drone.origin[2]);

  if(avoidwater && !function_bcf3b74a9bec88d7(var_6ffdf2ceff7e2473, var_32450519c578b5ff, avoidwater)) {
    var_dacca04996fbcdf5 = br_circle::getdangercircleorigin() ?? drone.spawnlocation ?? var_dacca04996fbcdf5;
  }

  var_68027916ca5c9297 = distance2d(drone.origin, var_dacca04996fbcdf5);
  now = gettime();
  var_1d87dabb054346df = (now - drone.var_7a128697215b4c97) / 1000;
  var_65357c024973b34 = var_1d87dabb054346df < behaviorsettings.var_a3ee243fee8d1cee;

  if(behaviorsettings.var_e1e339c5ed4ba5df) {
    drone.var_7629eac10ec2ee88 += 0.5;

    if(drone.var_7629eac10ec2ee88 >= behaviorsettings.var_6109d8ca45d6e5da) {
      drone.var_7629eac10ec2ee88 = 0;
      patrolangle = randomint(360);
      var_c1c9d65ebb7685e7 = anglesToForward((0, patrolangle, 0)) * behaviorsettings.patrolradius;
      var_e1f250344550e0f3 = (var_dacca04996fbcdf5[0] + var_c1c9d65ebb7685e7[0], var_dacca04996fbcdf5[1] + var_c1c9d65ebb7685e7[1], drone.origin[2]);
      drone.var_6e0dd18fd1037fec = vectortoangles(vectornormalize2(var_e1f250344550e0f3 - drone.origin))[1];
      drone.var_b2a55cf858bab65a = behaviorsettings.var_51c50719927c4f77;
    }

    if(!var_65357c024973b34 && !drone.var_8c1d0084a4f03151) {
      if(var_1d87dabb054346df >= behaviorsettings.var_33edd4c7a2707d3e) {
        drone.var_8c1d0084a4f03151 = 1;
        drone.var_c6f24c128f315724 = now;
        drone.var_b2a55cf858bab65a = 0;
      }
    } else if(drone.var_8c1d0084a4f03151) {
      drone.var_b2a55cf858bab65a = 0;
    }
  } else if(var_64e9ba7b5cf672b) {
    drone.var_8c1d0084a4f03151 = 0;
    drone.var_c6f24c128f315724 = now;
    drone.targetplayer = var_d76f0d7ee9c9df68;
    var_505c257ef144b7a5 = vectorNormalize(var_3963ad4cccc43c08);

    if(var_68027916ca5c9297 > behaviorsettings.var_a716abfaa090cb99 * 0.7) {
      var_18d8d54ffe71502b = vectornormalize2(var_dacca04996fbcdf5 - drone.origin);
      var_505c257ef144b7a5 = vectorNormalize(var_505c257ef144b7a5 + var_18d8d54ffe71502b);
    }

    if(drone.var_505d58445149b0e5 <= 0) {
      drone.var_6e0dd18fd1037fec = vectortoangles(var_505c257ef144b7a5)[1];
    }

    drone.var_b2a55cf858bab65a = behaviorsettings.var_8139ce47dd06fbb0;
  } else if(!drone.var_8c1d0084a4f03151 && var_68027916ca5c9297 > behaviorsettings.var_9a4e8b4861f72b6b) {
    if(drone.var_505d58445149b0e5 <= 0) {
      drone.var_6e0dd18fd1037fec = vectortoangles(vectornormalize2(var_dacca04996fbcdf5 - drone.origin))[1];
    }

    drone.var_b2a55cf858bab65a = behaviorsettings.var_8139ce47dd06fbb0;
  } else if(!var_65357c024973b34) {
    if(!drone.var_8c1d0084a4f03151) {
      drone.var_8c1d0084a4f03151 = 1;
      drone.var_c6f24c128f315724 = now;
    }

    drone.var_b2a55cf858bab65a = 0;
  }

  if(var_1bdb0e1fd1eb5a1c && br_circle::function_6bf5d4e680297398(drone.origin) || avoidwater && !function_bcf3b74a9bec88d7(drone.origin, var_32450519c578b5ff, avoidwater)) {
    drone.var_8c1d0084a4f03151 = 0;

    if(drone.var_505d58445149b0e5 <= 0 && distance2d(drone.origin, var_dacca04996fbcdf5) > 1) {
      drone.var_6e0dd18fd1037fec = vectortoangles(vectornormalize2(var_dacca04996fbcdf5 - drone.origin))[1];
    }

    drone.var_b2a55cf858bab65a = behaviorsettings.var_8139ce47dd06fbb0;
  }
}

function private function_69ee974c1d7ff927(behaviorsettings, var_ebd9a02eb90b0cb1, var_32450519c578b5ff, avoidwater) {
  drone = self;
  var_1bdb0e1fd1eb5a1c = isDefined(level.br_circle) && (behaviorsettings.var_1bdb0e1fd1eb5a1c ?? 1);
  var_92265ef5a9046593 = function_2dc20a79b0a204a3(drone.var_6e0dd18fd1037fec - drone.var_1ffe7021d6fdf7ca);
  var_df0a0846b5346e2 = var_92265ef5a9046593 >= 0 ? 1 : -1;
  var_16c4f18070aa5a23 = undefined;
  var_2cbb9e9029fdf253 = 30;

  while(var_2cbb9e9029fdf253 <= 180) {
    for(var_aed3b9469140a3d0 = 0; var_aed3b9469140a3d0 < 2; var_aed3b9469140a3d0++) {
      side = var_aed3b9469140a3d0 == 0 ? var_df0a0846b5346e2 : var_df0a0846b5346e2 * -1;
      var_33a5ad26f5d83ff6 = drone.var_1ffe7021d6fdf7ca + var_2cbb9e9029fdf253 * side;
      var_9fd934203bf0803d = anglesToForward((0, var_33a5ad26f5d83ff6, 0));
      var_9b21a1701b018035 = drone.origin + var_9fd934203bf0803d * behaviorsettings.var_3c1bd684f022141b;
      var_626e7fb234863ac6 = (var_9b21a1701b018035[0], var_9b21a1701b018035[1], drone.origin[2]);

      if(!trace::sphere_trace_passed(drone.origin, var_626e7fb234863ac6, 70, drone, var_ebd9a02eb90b0cb1)) {
        continue;
      }

      if(!function_bcf3b74a9bec88d7(var_626e7fb234863ac6, var_32450519c578b5ff, avoidwater)) {
        continue;
      }

      if(var_1bdb0e1fd1eb5a1c && br_circle::function_6bf5d4e680297398(var_626e7fb234863ac6)) {
        continue;
      }

      var_16c4f18070aa5a23 = var_33a5ad26f5d83ff6;
      break;
    }

    if(isDefined(var_16c4f18070aa5a23)) {
      break;
    }

    var_2cbb9e9029fdf253 += 30;
  }

  if(isDefined(var_16c4f18070aa5a23)) {
    return var_16c4f18070aa5a23;
  }

  var_1bf25048343dfdff = drone.var_1ffe7021d6fdf7ca + 180;
  var_60a21ef6f2ef7a26 = anglesToForward((0, var_1bf25048343dfdff, 0));
  var_e9293bbab07eec39 = drone.origin + var_60a21ef6f2ef7a26 * behaviorsettings.var_3c1bd684f022141b;
  var_e178486bbdade8da = (var_e9293bbab07eec39[0], var_e9293bbab07eec39[1], drone.origin[2]);

  if(!function_bcf3b74a9bec88d7(var_e178486bbdade8da, var_32450519c578b5ff, avoidwater)) {
    return;
  }

  if(!trace::sphere_trace_passed(drone.origin, var_e178486bbdade8da, 70, drone, var_ebd9a02eb90b0cb1)) {
    return;
  }

  if(var_1bdb0e1fd1eb5a1c && br_circle::function_6bf5d4e680297398(var_e178486bbdade8da)) {
    return;
  }

  return var_1bf25048343dfdff;
}

function private function_19d2cd91ffbc110e(behaviorsettings, forward, var_ebd9a02eb90b0cb1, var_373a5c3c9d962bfc, var_32450519c578b5ff, avoidwater, dt) {
  drone = self;
  var_1bdb0e1fd1eb5a1c = isDefined(level.br_circle) && (behaviorsettings.var_1bdb0e1fd1eb5a1c ?? 1);

  if(drone.var_505d58445149b0e5 > 0) {
    drone.var_505d58445149b0e5 -= dt;
  }

  var_a1b2b7c51b78e7b3 = drone.var_431a541c919cfed1 * var_373a5c3c9d962bfc;
  lookaheaddist = var_a1b2b7c51b78e7b3 > behaviorsettings.var_3c1bd684f022141b ? var_a1b2b7c51b78e7b3 : behaviorsettings.var_3c1bd684f022141b;
  var_ab3fc46a09b40825 = drone.origin + forward * lookaheaddist;
  var_a3234f9977de3ffa = (var_ab3fc46a09b40825[0], var_ab3fc46a09b40825[1], drone.origin[2]);
  drone.var_7e234d45e587e24d -= dt;

  if(drone.var_7e234d45e587e24d <= 0) {
    var_ce5f847dbffe1f02 = drone.var_431a541c919cfed1 > 1 ? 150 / drone.var_431a541c919cfed1 : 0.1;

    if(var_ce5f847dbffe1f02 < 0.033) {
      var_ce5f847dbffe1f02 = 0.033;
    }

    if(var_ce5f847dbffe1f02 > 0.1) {
      var_ce5f847dbffe1f02 = 0.1;
    }

    drone.var_7e234d45e587e24d = var_ce5f847dbffe1f02;
    var_89e6d6cf1ee0b92c = trace::sphere_trace(drone.origin, var_a3234f9977de3ffa, 70, drone, var_ebd9a02eb90b0cb1);
    var_a6c7470e71dd39e6 = 400 / lookaheaddist;
    drone.var_7543d7c29172e65f = var_89e6d6cf1ee0b92c["fraction"] < 1;
    drone.var_d63af54b76276dfe = var_89e6d6cf1ee0b92c["fraction"] < var_a6c7470e71dd39e6;

    if(!drone.var_7543d7c29172e65f && drone.var_505d58445149b0e5 <= 0 && !function_bcf3b74a9bec88d7(var_a3234f9977de3ffa, var_32450519c578b5ff, avoidwater)) {
      drone.var_7543d7c29172e65f = 1;
    }
  }

  var_453046713f5f7e31 = drone.var_7543d7c29172e65f;

  if(!var_453046713f5f7e31 && var_1bdb0e1fd1eb5a1c) {
    if(br_circle::function_6bf5d4e680297398(var_a3234f9977de3ffa)) {
      var_453046713f5f7e31 = 1;
    }
  }

  if(!var_453046713f5f7e31) {
    drone.var_ab96b519cc3603d0 = 0;
    drone.var_1eb092b0eeac4d81 = drone.origin[2];
  }

  if(var_453046713f5f7e31 && drone.var_505d58445149b0e5 <= 0) {
    drone function_5316d366dab71ca1(behaviorsettings, var_ebd9a02eb90b0cb1, var_32450519c578b5ff, avoidwater);
  }

  if(drone.var_d63af54b76276dfe || drone.var_ab96b519cc3603d0) {
    drone.var_b2a55cf858bab65a = 0;
  }
}

function private function_5316d366dab71ca1(behaviorsettings, var_ebd9a02eb90b0cb1, var_32450519c578b5ff, avoidwater) {
  drone = self;
  var_16c4f18070aa5a23 = drone function_69ee974c1d7ff927(behaviorsettings, var_ebd9a02eb90b0cb1, var_32450519c578b5ff, avoidwater);

  if(!isDefined(var_16c4f18070aa5a23)) {
    if(avoidwater && !function_bcf3b74a9bec88d7(drone.origin, var_32450519c578b5ff, avoidwater)) {
      drone.var_505d58445149b0e5 = 0.5;
      return;
    }

    drone.var_b2a55cf858bab65a = 0;
    drone.var_ab96b519cc3603d0 = 1;
    var_9084437e2f96479 = (drone.spawnlocation[2] ?? drone.origin[2]) + behaviorsettings.hoverheight;
    drone.var_1eb092b0eeac4d81 = min(var_9084437e2f96479, drone.origin[2] + behaviorsettings.hoverheight);

    if(drone.var_1eb092b0eeac4d81 < drone.origin[2]) {
      drone.var_1eb092b0eeac4d81 = drone.origin[2];
    }

    drone.var_505d58445149b0e5 = 0.5;
    return;
  }

  drone.var_ab96b519cc3603d0 = 0;
  drone.var_1eb092b0eeac4d81 = drone.origin[2];
  drone.var_46abfca91bf4538f = var_16c4f18070aa5a23;
  var_f746afbe0fed16b4 = function_2dc20a79b0a204a3(var_16c4f18070aa5a23 - drone.var_1ffe7021d6fdf7ca);
  drone.var_505d58445149b0e5 = abs(var_f746afbe0fed16b4) / behaviorsettings.var_bf8b23aec2406b5f + 0.5;
  drone.var_6e0dd18fd1037fec = drone.var_46abfca91bf4538f;
}

function private function_9243726cc369713b(behaviorsettings, groundpos, dt) {
  drone = self;
  var_b1798b71f0c28435 = groundpos ? groundpos[2] + behaviorsettings.hoverheight : drone.var_d811a597fd3a6771;

  if(drone.var_ab96b519cc3603d0 && drone.var_1eb092b0eeac4d81 > var_b1798b71f0c28435) {
    var_b1798b71f0c28435 = drone.var_1eb092b0eeac4d81;
  }

  var_d36d18c88251cb0 = var_b1798b71f0c28435 - drone.var_d811a597fd3a6771;
  var_359104934dd2eac3 = abs(var_d36d18c88251cb0);
  var_9ab00a7463d5e716 = var_d36d18c88251cb0 > 0 ? 0.15 : 0.05;
  drone.var_d811a597fd3a6771 += var_d36d18c88251cb0 * (var_9ab00a7463d5e716 + var_9ab00a7463d5e716 * var_359104934dd2eac3 / (var_359104934dd2eac3 + 200));

  if(drone.var_8c1d0084a4f03151) {
    if(drone.var_d811a597fd3a6771 > drone.origin[2]) {
      drone.var_d811a597fd3a6771 = drone.origin[2];
    }
  }

  var_e8a92dfad22d906 = drone.var_d811a597fd3a6771 - drone.origin[2];

  if(drone.var_431a541c919cfed1 < 50 && var_e8a92dfad22d906 > 0 && !drone.var_ab96b519cc3603d0) {
    var_e8a92dfad22d906 = 0;
  }

  var_abaeb2779e3915b8 = var_e8a92dfad22d906 * 1.5;

  if(var_abaeb2779e3915b8 > 2000) {
    var_abaeb2779e3915b8 = 2000;
  } else if(var_abaeb2779e3915b8 < -2000) {
    var_abaeb2779e3915b8 = -2000;
  }

  if(abs(drone.var_8ef6e8c9d6d975af) < abs(var_abaeb2779e3915b8) && drone.var_8ef6e8c9d6d975af * var_abaeb2779e3915b8 >= 0) {
    if(drone.var_8ef6e8c9d6d975af < var_abaeb2779e3915b8) {
      drone.var_8ef6e8c9d6d975af += 500 * dt;

      if(drone.var_8ef6e8c9d6d975af > var_abaeb2779e3915b8) {
        drone.var_8ef6e8c9d6d975af = var_abaeb2779e3915b8;
      }
    } else if(drone.var_8ef6e8c9d6d975af > var_abaeb2779e3915b8) {
      drone.var_8ef6e8c9d6d975af -= 500 * dt;

      if(drone.var_8ef6e8c9d6d975af < var_abaeb2779e3915b8) {
        drone.var_8ef6e8c9d6d975af = var_abaeb2779e3915b8;
      }
    }

    return;
  }

  drone.var_8ef6e8c9d6d975af = var_abaeb2779e3915b8;
}

function private function_7182d0850be56b12(behaviorsettings, var_4d1a8bbd4a19c026, dt) {
  drone = self;

  if(drone.var_431a541c919cfed1 > 50) {
    var_5c39d611c83c6a6e = function_2dc20a79b0a204a3(var_4d1a8bbd4a19c026 - drone.var_ea8113b034db4ba5);
    var_c00701534b7a5631 = behaviorsettings.var_9a4f3f6fb67f8843 * dt;

    if(abs(var_5c39d611c83c6a6e) <= var_c00701534b7a5631) {
      drone.var_ea8113b034db4ba5 += var_5c39d611c83c6a6e;
    } else if(var_5c39d611c83c6a6e > 0) {
      drone.var_ea8113b034db4ba5 += var_c00701534b7a5631;
    } else {
      drone.var_ea8113b034db4ba5 -= var_c00701534b7a5631;
    }
  }

  tiltmag = drone.var_431a541c919cfed1 / behaviorsettings.var_8139ce47dd06fbb0;

  if(tiltmag > 1) {
    tiltmag = 1;
  }

  if(tiltmag > 0) {
    var_d40d553e25232d45 = anglesToForward((0, drone.var_ea8113b034db4ba5, 0));
    var_72ae21a1d0e13a0a = anglestoright((0, drone.var_ea8113b034db4ba5, 0));
    movedir = anglesToForward((0, var_4d1a8bbd4a19c026, 0));
    var_e00df220e589891e = behaviorsettings.var_4a1b493b08f85598 * tiltmag;
    pitch = var_e00df220e589891e * vectordot(movedir, var_d40d553e25232d45);
    roll = var_e00df220e589891e * vectordot(movedir, var_72ae21a1d0e13a0a);
  } else {
    pitch = 0;
    roll = 0;
  }

  drone.var_70a270a9c36101ae += (pitch - drone.var_70a270a9c36101ae) * 0.08;
  drone.var_9bbfb47540ffd193 += (roll - drone.var_9bbfb47540ffd193) * 0.08;
}

function private function_2e32e363bba89747() {
  self notify(#"hash_4999fd3f5ce94f24");
  self endon(#"hash_4999fd3f5ce94f24");
  drone = self;
  level endon(#"game_ended");
  drone endon(#"main_drone_destroyed");
  drone endon(#"hash_84941674cca5e76d");
  behaviorsettings = level.package_airdrop.var_7ddb05aec45027d8[drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  var_ebd9a02eb90b0cb1 = trace::create_default_contents(1);
  var_5889598c70243dc6 = 0.5;
  var_8d89d7529dc698a8 = 0.2;
  var_8c9bf95bf3d19ff1 = behaviorsettings.var_e89bbdec27fe1979 * 2;
  var_373a5c3c9d962bfc = 90 / behaviorsettings.var_bf8b23aec2406b5f;
  var_32450519c578b5ff = trace::create_default_contents(1);
  prevtime = gettime();
  dt = 0.05;
  drone function_c5a388ac27bf9809();
  drone.var_b2a55cf858bab65a = behaviorsettings.var_8139ce47dd06fbb0;

  while(true) {
    var_c28339f5f985d7b6 = behaviorsettings.acceleration * dt;
    var_5e78a9102cd5bf49 = behaviorsettings.var_bf8b23aec2406b5f * dt;
    var_5889598c70243dc6 += dt;

    if(var_5889598c70243dc6 >= 0.5) {
      var_5889598c70243dc6 = 0;
      drone function_82145ca370109644(behaviorsettings, var_32450519c578b5ff, behaviorsettings.avoidwater);
    }

    if(drone.var_431a541c919cfed1 < drone.var_b2a55cf858bab65a) {
      drone.var_431a541c919cfed1 += var_c28339f5f985d7b6;

      if(drone.var_431a541c919cfed1 > drone.var_b2a55cf858bab65a) {
        drone.var_431a541c919cfed1 = drone.var_b2a55cf858bab65a;
      }
    } else if(drone.var_431a541c919cfed1 > drone.var_b2a55cf858bab65a) {
      drone.var_431a541c919cfed1 -= var_c28339f5f985d7b6;

      if(drone.var_431a541c919cfed1 < drone.var_b2a55cf858bab65a) {
        drone.var_431a541c919cfed1 = drone.var_b2a55cf858bab65a;
      }
    }

    if(drone.var_431a541c919cfed1 > 0 || drone.var_ab96b519cc3603d0) {
      forward = anglesToForward((0, drone.var_1ffe7021d6fdf7ca, 0));
      drone function_19d2cd91ffbc110e(behaviorsettings, forward, var_ebd9a02eb90b0cb1, var_373a5c3c9d962bfc, var_32450519c578b5ff, behaviorsettings.avoidwater, dt);
    }

    var_b93e64f2007f7d46 = drone.var_505d58445149b0e5 > 0 ? drone.var_46abfca91bf4538f : drone.var_6e0dd18fd1037fec;
    anglediff = function_2dc20a79b0a204a3(var_b93e64f2007f7d46 - drone.var_1ffe7021d6fdf7ca);

    if(abs(anglediff) <= var_5e78a9102cd5bf49) {
      drone.var_1ffe7021d6fdf7ca += anglediff;
    } else if(anglediff > 0) {
      drone.var_1ffe7021d6fdf7ca += var_5e78a9102cd5bf49;
    } else {
      drone.var_1ffe7021d6fdf7ca -= var_5e78a9102cd5bf49;
    }

    if(drone.var_431a541c919cfed1 > 0) {
      forward = anglesToForward((0, drone.var_1ffe7021d6fdf7ca, 0));
      newx = drone.origin[0] + forward[0] * drone.var_431a541c919cfed1 * dt;
      newy = drone.origin[1] + forward[1] * drone.var_431a541c919cfed1 * dt;

      if(!drone.var_8c1d0084a4f03151) {
        var_8d89d7529dc698a8 += dt;

        if(var_8d89d7529dc698a8 >= 0.2) {
          var_8d89d7529dc698a8 = 0;
          tracestart = (newx, newy, drone.origin[2] + var_8c9bf95bf3d19ff1);
          groundtrace = trace::ray_trace(tracestart, (tracestart[0], tracestart[1], tracestart[2] - 10000), drone, var_32450519c578b5ff);

          if(groundtrace["fraction"] < 1 && (!behaviorsettings.avoidwater || groundtrace["surfacetype"] != "surftype_water")) {
            drone.var_c0fe0d0126ed0a63 = groundtrace["position"];
          } else {
            drone.var_c0fe0d0126ed0a63 = undefined;
          }
        }
      }
    } else {
      newx = drone.origin[0];
      newy = drone.origin[1];
    }

    drone function_9243726cc369713b(behaviorsettings, drone.var_c0fe0d0126ed0a63, dt);
    newz = drone.origin[2] + drone.var_8ef6e8c9d6d975af * dt;

    if(drone.var_c0fe0d0126ed0a63 && newz < drone.var_c0fe0d0126ed0a63[2] + 50) {
      newz = drone.var_c0fe0d0126ed0a63[2] + 50;
      drone.var_8ef6e8c9d6d975af = 0;
    }

    if(drone.var_8c1d0084a4f03151 && !drone.var_a1e594c2cae42e0b) {
      if((gettime() - drone.var_c6f24c128f315724) / 1000 >= behaviorsettings.var_33edd4c7a2707d3e) {
        if(namespace_9f3964457e09acb7::function_c4567c2030476d19(drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58)) {
          if(!behaviorsettings.var_8d7e5a7b809e8661) {
            var_ef6ca27a752e4a4e = drone function_4c9331f364c0b70a();
            drone function_4e9df023166f6742(undefined, var_ef6ca27a752e4a4e);
          }

          drone thread function_7a48b23074c12bce();
          return;
        }
      }
    }

    drone function_7182d0850be56b12(behaviorsettings, drone.var_1ffe7021d6fdf7ca, dt);
    drone moveTo((newx, newy, newz), dt, 0, 0);
    drone.angles = (drone.var_70a270a9c36101ae, drone.var_ea8113b034db4ba5, drone.var_9bbfb47540ffd193);
    wait 0.05;
    now = gettime();
    dt = (now - prevtime) / 1000;
    prevtime = now;
  }
}

function private function_b60d1001c5a03c14() {
  self notify(#"hash_3a4c5d1af2730417");
  self endon(#"hash_3a4c5d1af2730417");
  drone = self;
  level endon(#"game_ended");
  drone endon(#"main_drone_destroyed");
  drone endon(#"hash_84941674cca5e76d");
  behaviorsettings = level.package_airdrop.var_7ddb05aec45027d8[drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;

  if(drone.targetplayer && drone.var_505d58445149b0e5 <= 0) {
    var_1bdb0e1fd1eb5a1c = isDefined(level.br_circle) && (behaviorsettings.var_1bdb0e1fd1eb5a1c ?? 1);
    var_505c257ef144b7a5 = vectornormalize2(drone.origin - drone.targetplayer.origin);
    var_e897743ce1431f4d = vectortoangles(var_505c257ef144b7a5)[1] + randomintrange(-30, 30);
    var_24f4e44e795856cc = trace::create_default_contents(1);
    var_78a251e44bc1c2bb = anglesToForward((0, var_e897743ce1431f4d, 0));
    var_34465563cb45bd34 = (drone.origin[0] + var_78a251e44bc1c2bb[0] * behaviorsettings.var_3c1bd684f022141b, drone.origin[1] + var_78a251e44bc1c2bb[1] * behaviorsettings.var_3c1bd684f022141b, drone.origin[2]);

    if(trace::sphere_trace_passed(drone.origin, var_34465563cb45bd34, 70, drone, var_24f4e44e795856cc) && function_bcf3b74a9bec88d7(var_34465563cb45bd34, var_24f4e44e795856cc, behaviorsettings.avoidwater) && (!var_1bdb0e1fd1eb5a1c || !br_circle::function_6bf5d4e680297398(var_34465563cb45bd34))) {
      drone.var_6e0dd18fd1037fec = var_e897743ce1431f4d;
    }
  }

  drone.var_b2a55cf858bab65a = behaviorsettings.var_59eff71399afe889;
  drone.var_c6f24c128f315724 = gettime();
  wait 1.5;

  if(!isDefined(drone)) {
    return;
  }

  drone.var_b2a55cf858bab65a = behaviorsettings.var_8139ce47dd06fbb0;
}

function private function_9cbf0900bdedcd8d() {
  drone = self;

  if(drone.targetplayer) {
    direction = vectornormalize2(drone.origin - drone.targetplayer.origin);
    angles = vectortoangles(direction) + (0, randomintrange(-90, 90), 0);
    return anglesToForward(angles);
  }

  return utility::randomvector(1);
}

function private function_c5a388ac27bf9809() {
  direction = function_9cbf0900bdedcd8d();
  self.var_6e0dd18fd1037fec = vectortoangles(direction)[1];
}

function private function_bcf3b74a9bec88d7(point, var_32450519c578b5ff, avoidwater = 0) {
  traceend = (point[0], point[1], point[2] - 10000);
  result = trace::ray_trace(point, traceend, undefined, var_32450519c578b5ff, avoidwater);

  if(result["fraction"] == 1) {
    return false;
  }

  return !avoidwater || result["surfacetype"] != "surftype_water";
}

function private function_2dc20a79b0a204a3(diff) {
  if(diff > 180) {
    return (diff - 360);
  }

  if(diff < -180) {
    return (diff + 360);
  }

  return diff;
}