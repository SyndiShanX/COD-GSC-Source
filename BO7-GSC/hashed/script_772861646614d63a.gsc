/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_772861646614d63a.gsc
**********************************************/

#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_aianim;
#using scripts\common\vehicle_code;
#using scripts\mp\ai_mp_controller;
#using scripts\mp\utility\teams;
#using scripts\mp\weapons;
#using scripts\vehicle\vehicle_common;

#namespace namespace_112e5e9b0fbdf8a;

function function_7d86b1d8eb835027() {
  data = spawnStruct();
  data.spawnheli = &function_52e43f836440c67f;
  data.var_b1b3897987cfbae3 = &function_4d763cfe5c7cb1ae;
  data.flyaway = &function_a5f1508c99a6ae40;
  return data;
}

function function_52e43f836440c67f(guardvehicle) {
  heli = function_972372eb03a5fbd8();
  heli thread function_30aa5843e39c3893(guardvehicle);
  weapons::function_ef0cb557b1a93af9(heli);
  heli.var_d50863b2236f2052 = &function_28ed8b55c4857151;
  heli.flaresreservecount = 1;
  heli.flareslive = [];

  if(utility::issharedfuncdefined(#"flares", #"hash_c8c23ade5da7f4bb")) {
    heli thread[[utility::getsharedfunc(#"flares", #"hash_c8c23ade5da7f4bb")]](&function_1e7a2f9bf41a3894);
  }

  return heli;
}

function private function_972372eb03a5fbd8() {
  node = function_47c86977a18df38b(level.var_209035fc1e63a988, (self.vehicle.origin + self.end.origin) * 0.5);
  spawnnode = spawnStruct();
  spawnnode.origin = node.origin;
  spawnnode.angles = node.angles;
  spawnnode.classname_mp = "script_vehicle_heli_medium";
  spawnnode.vehicletype = "lbravo_infil_cp";
  heli = vehicle::spawn("little_bird", spawnnode);
  heli.var_4401c1e14c1111fe = 1;
  heli.gunners = [];
  heli.gunners[heli.gunners.size] = function_32be208fa62a1a01(heli, 3);
  heli.gunners[heli.gunners.size] = function_32be208fa62a1a01(heli, 4);
  heli.exitnode = node;
  return heli;
}

function function_3ee112121ff6c288(heli) {
  heli waittill(#"death");

  if(isalive(self)) {
    self.nocorpse = 1;
    ai_mp_controller::function_4e92866e05e4c204();
  }
}

function private function_32be208fa62a1a01(heli, startingpos) {
  origin = level.var_cbe4d28d28ae892a ?? heli.origin;
  aitype = ai_mp_controller::function_f7aef6871cda828("ar");
  agent = ai_mp_controller::ai_mp_requestspawnagent(aitype, origin, heli.angles, "absolute", "mission", "vehicleDriveHeliDriver", undefined, undefined, undefined, self.node.script_poi, 1, undefined, 0);

  if(!isDefined(agent)) {
    println("<dev string:x24>");
    return;
  }

  availablepositionsstruct = heli vehicle_aianim::get_availablepositions();
  agent.script_startingposition = startingpos;
  pos = heli vehicle_aianim::choose_vehicle_position(agent, availablepositionsstruct, 0);
  agent vehicle_common::entervehicle(heli, 1, pos, vehicle_aianim::anim_pos(heli, pos.vehicle_position));
  agent.vehicle_position = pos.vehicle_position;
  agent.goalradius = 10000;
  agent.maxsightdistsqrd = squared(10000);
  agent function_2ef9eb3349906d00(10000);
  agent.ignoreall = 1;
  return agent;
}

function function_30aa5843e39c3893(vehicle) {
  self endon(#"death");
  self endon(#"flyaway");
  self setmaxpitchroll(20, 20);
  self setneargoalnotifydist(150);
  idletick = 0;
  updaterate = 0.1;
  self.var_2e07a8d03a2bbf04 = 0;

  while(true) {
    wait updaterate;

    if(!isDefined(vehicle)) {
      thread function_a5f1508c99a6ae40();
      return;
    }

    if(self.var_1ed46072ba2e5b78) {
      continue;
    }

    veh_speed = vehicle vehicle_getspeed();
    idletick = 0;
    currdist = distance2dsquared(self.origin, vehicle.var_66abea5e2c913ea4);
    self vehicle_setspeed(150, 30, 30);

    if(currdist > 16777216) {
      thread function_dd9fe9f8ca1400b4(vehicle.var_66abea5e2c913ea4, 1, vehicle);
    } else if(currdist > 1048576) {
      thread function_dd9fe9f8ca1400b4(vehicle.var_66abea5e2c913ea4, 1, vehicle);
    }

    if(function_2935ab622159fd55()) {
      thread function_a5f1508c99a6ae40();
      return;
    }
  }
}

function function_322379979185eda(vehicle, heli) {
  heli endon(#"hash_d9104390d91902b2");
  heli endon(#"death");
  heli endon(#"flyaway");
  heli.var_1ed46072ba2e5b78 = 0;
  segmentstart = (0, 0, 0);
  segmentend = (0, 0, 0);
  var_9642042567bfc308 = 0;
  numbombs = 0;
  var_26e8fde45a4c67f9 = heli.origin;

  while(true) {
    if(!isDefined(vehicle)) {
      return;
    }

    if(heli function_2935ab622159fd55()) {
      heli thread function_a5f1508c99a6ae40();
      return;
    }

    diff = heli.origin - var_26e8fde45a4c67f9;
    var_26e8fde45a4c67f9 = heli.origin;
    currdist = distance2dsquared(heli.origin, vehicle.var_66abea5e2c913ea4);

    if(!heli.var_1ed46072ba2e5b78) {
      if(currdist < 1048576) {
        heli vehicle_setspeed(125, 20, 20);
        speed = vehicle vehicle_getspeed();
        segmentstart = vehicle.var_66abea5e2c913ea4 - 1000 * vectorNormalize(vehicle.var_66abea5e2c913ea4 - heli.origin);
        segmentend = vehicle.var_66abea5e2c913ea4 + 1000 * vectorNormalize(vehicle.var_66abea5e2c913ea4 - heli.origin);
        segmentstart = (segmentstart[0], segmentstart[1], heli.origin[2]);
        segmentend = (segmentend[0], segmentend[1], heli.origin[2]);
        startdist = distance2dsquared(heli.origin, segmentstart);

        if(startdist < 122500) {
          heli.var_1ed46072ba2e5b78 = 1;
          var_9642042567bfc308 = 0;
          numbombs = 0;
        } else {
          heli thread function_dd9fe9f8ca1400b4(segmentstart, 0, vehicle);
        }
      }
    }

    if(heli.var_1ed46072ba2e5b78) {
      heli vehicle_setspeed(120, 20, 20);
      heli thread function_dd9fe9f8ca1400b4(segmentend, 0, vehicle);

      if(currdist < squared(2500)) {
        var_9642042567bfc308 += length(diff);

        if(var_9642042567bfc308 > 500) {
          var_9642042567bfc308 -= 500;
          numbombs++;
          thread function_6cd78f666b67ef18(heli, vehicle);
        }
      } else {
        heli.var_1ed46072ba2e5b78 = 0;
      }

      if(numbombs > 8) {
        heli.var_1ed46072ba2e5b78 = 0;
      }
    }

    wait 0.1;
  }
}

function function_4d763cfe5c7cb1ae() {
  self.vehicle endon(#"death");
  self endon(#"task_ended");
  oldpositions = [self.vehicle.origin, self.vehicle.origin, self.vehicle.origin, self.vehicle.origin];
  maxindex = 3;
  currindex = 0;

  while(true) {
    speed = self.vehicle vehicle_getspeed();
    var_610e761bc99e7e93 = 17.6;
    forward = vectorNormalize(self.vehicle.origin - oldpositions[currindex]);
    oldpositions[currindex] = self.vehicle.origin;
    currindex = currindex < maxindex - 1 ? currindex + 1 : 0;
    self.vehicle.var_66abea5e2c913ea4 = self.vehicle.origin + forward * speed * var_610e761bc99e7e93 * 6;
    wait 0.5;
  }
}

function private function_6cd78f666b67ef18(heli, vehicle) {
  if(!heli.var_ed6412206fccc82e) {
    playersonteam = teams::getteamdata(vehicle.var_2e2ed02cfb0c625d, "players");
    utility::callsharedfunc(#"Overlord", #"hash_82f680233629c231", #"hash_7a3b89ff005c197a", playersonteam);
    heli.var_ed6412206fccc82e = 1;
  }

  if(heli function_2935ab622159fd55()) {
    heli thread function_a5f1508c99a6ae40();
    return;
  }

  gunner = function_47c86977a18df38b(heli.gunners, vehicle.origin);
  start = gunner.origin + (0, 0, 40) + anglesToForward(gunner.angles) * 10;
  thread function_40e100ba176bdd6a(start, heli);
}

function function_40e100ba176bdd6a(origin, heli) {
  level notify(#"hash_25ffa8ef0db8fc9a");
  c4 = magicgrenademanual("c4_dmz_heli", origin, (0, 0, -100));
  c4 setotherent(heli);
  c4.angles = (0, randomfloat(360), 0) + (-90, 180, 0);
  c4 setscriptablepartstate("effects", "neutral");
  c4 thread function_c0e630fefa1b7d7b();
  c4 utility::waittill_any_timeout(8, "detonate");
  c4 setscriptablepartstate("effects", "explode");
  wait 3;
  c4 delete();
}

function function_c0e630fefa1b7d7b(vehicle) {
  self endon(#"entitydeleted");
  playerdist = squared(200);
  vehicledist = squared(275);

  while(true) {
    shoulddetonate = 0;

    foreach(player in level.players) {
      if(!player vehicle::is_in_vehicle()) {
        if(distancesquared(self.origin, player.origin) < playerdist) {
          shoulddetonate = 1;
        }

        continue;
      }

      if(distancesquared(self.origin, player.vehicle.origin) < vehicledist) {
        shoulddetonate = 1;
      }
    }

    if(shoulddetonate) {
      break;
    }

    waitframe();
  }

  self notify(#"detonate");
}

function function_28ed8b55c4857151(damage_data) {
  if(isDefined(damage_data.meansofdeath)) {
    if(isexplosivedamagemod(damage_data.meansofdeath)) {
      vehicle::death(self, damage_data);
    } else if(utility::isbulletdamage(damage_data.meansofdeath)) {
      return 5;
    }
  }

  return damage_data.damage;
}

function function_1e7a2f9bf41a3894(player, missileteam, missiletarget, fxtagoverride) {
  self endon(#"death");

  while(true) {
    if(!isDefined(missiletarget)) {
      break;
    }

    center = missiletarget getpointinbounds(0, 0, 0);
    curdist = distance(self.origin, center);

    if(curdist < 4000 && missiletarget.flaresreservecount > 0) {
      missiletarget.flaresreservecount--;
      missiletarget thread function_694cc677dd17f97f(fxtagoverride);
      newtarget = undefined;

      if(utility::issharedfuncdefined(#"flares", #"deploy")) {
        newtarget = missiletarget[[utility::getsharedfunc(#"flares", #"deploy")]]();
      }

      self.var_458d8d6ca334fa52 = 1;
      self missile_settargetEnt(newtarget);
      self notify(#"missile_pairedwithflare");
      level notify(#"flares", player);
      return;
    }

    waitframe();
  }
}

function function_694cc677dd17f97f(fxtagoverride) {
  flarestag = "tag_origin";

  if(isDefined(fxtagoverride)) {
    flarestag = fxtagoverride;
  }

  playsoundatpos(self gettagorigin(flarestag), "ks_ac130_flares");
  playFXOnTag(utility::getfx("gunship_flares"), self, flarestag);
}

function function_a5f1508c99a6ae40() {
  self endon(#"death");

  if(self.flyingaway) {
    return;
  }

  self notify(#"flyaway");
  self.flyingaway = 1;
  self setvehgoalpos(self.exitnode.origin, 1);
  self vehicle_setspeed(80, 25, 25);
  self waittill(#"near_goal");
  vehicle_code::vehicle_deathcleanup();

  foreach(gunner in self.gunners) {
    gunner.nocorpse = 1;
    gunner ai_mp_controller::function_4e92866e05e4c204();
  }

  thread vehicle::death(self);
}

function private function_2935ab622159fd55() {
  alive = 0;

  foreach(gunner in self.gunners) {
    if(!isalive(gunner)) {
      continue;
    }

    alive++;
  }

  return alive == 0;
}

function private function_e1b22914d59fb6d0(point, numpositions, pathradius) {
  var_f2c7f3bde90b912c = 360 / numpositions;
  positions = [];
  fwd = (1, 0, 0);
  i = 0;

  while(i < 360) {
    altforward = fwd * pathradius;
    rotatedfwd = (cos(i) * altforward[0] - sin(i) * altforward[1], sin(i) * altforward[0] + cos(i) * altforward[1], altforward[2]);
    pos = point + rotatedfwd;
    position = spawnStruct();
    position.origin = pos;
    z = position function_c506d29e15f48af8();
    position.origin = (position.origin[0], position.origin[1], z);
    positions[positions.size] = position;
    i += var_f2c7f3bde90b912c;
  }

  return positions;
}

function private function_c506d29e15f48af8() {
  heliheight = getgroundposition(self.origin, 128, 10000, 2000) + (0, 0, 800);
  return heliheight[2];
}

function private function_dd9fe9f8ca1400b4(goal_pos, stopatgoal, vehicle) {
  self endon(#"death");
  self endon(#"flyaway");
  self endon(#"circle");
  self notify(#"gotopos");
  self endon(#"gotopos");
  path = function_f40b7aa48209d200(goal_pos, vehicle);

  foreach(index, node in path) {
    if(index == path.size - 1) {
      self setvehgoalpos(node, stopatgoal);
    } else {
      self setvehgoalpos(node);
    }

    self waittill(#"near_goal");
  }
}

function private function_f40b7aa48209d200(goal_pos, vehicle) {
  path = [];
  dir = vectortoangles(goal_pos - self.origin);
  fwd = anglesToForward(dir);
  dist = length(self.origin - goal_pos);

  if(dist > 250) {
    steps = dist / 250;

    for(i = 1; i < steps; i++) {
      if(i > 5) {
        break;
      }

      fwddist = i * 250;
      newpos = self.origin + fwd * fwddist;
      placedstruct = function_f10eacb2599dbcb(newpos);

      if(isDefined(placedstruct)) {
        path[path.size] = placedstruct.origin;
        continue;
      }

      ignored_ents = self.gunners;
      ignored_ents[ignored_ents.size] = self;
      trace = trace::ray_trace(newpos + (0, 0, 1000), newpos + (0, 0, -10000), ignored_ents, undefined, undefined, 1, 1);
      pos = getgroundposition(trace["position"] + (0, 0, 800), 32, 2000, 100);
      path[path.size] = pos + (0, 0, 800);

      if(isalive(vehicle)) {
        if(path[path.size - 1][2] < vehicle.origin[2]) {
          path[path.size - 1] = (path[path.size - 1][0], path[path.size - 1][1], vehicle.origin[2]) + (0, 0, 800);
        }
      }
    }
  }

  if(isalive(vehicle)) {
    if(goal_pos[2] < vehicle.origin[2]) {
      path[path.size] = (goal_pos[0], goal_pos[1], vehicle.origin[2]) + (0, 0, 800);
    }
  } else {
    path[path.size] = goal_pos;
  }

  path = function_1d15306bcf7166c2(path);
  return path;
}

function function_1d15306bcf7166c2(path) {
  thresh = 100;

  foreach(index, node in path) {
    if(index == path.size - 1) {
      break;
    }

    diff = path[index + 1][2] - node[2];

    if(diff > thresh) {
      node += (0, 0, node[2] + diff / 2);
    }
  }

  return path;
}

function function_f10eacb2599dbcb(pos) {
  if(!isDefined(level.var_ac7279cacc94501)) {
    return;
  }

  closest = function_47c86977a18df38b(level.var_ac7279cacc94501, pos);

  if(isDefined(closest) && distancesquared(closest.origin, pos) <= squared(closest.radius)) {
    return closest;
  }
}