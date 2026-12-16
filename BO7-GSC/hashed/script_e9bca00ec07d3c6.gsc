/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_e9bca00ec07d3c6.gsc
*********************************************/

#using scripts\common\ai;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_ai;
#using scripts\common\vehicle_code;
#using scripts\common\vehicle_paths;
#using scripts\common\vehicle_tracking;

#namespace namespace_37f5741ccbccb7a;

function function_c2d182d5a2dfe516() {
  level.var_c821aa8c43e82f34 = &function_a174c5b055dd5e62;
  level.var_72afad3b18c5afeb = &function_5ee27fe2dcf1d668;
  level.var_c93b79fe56d4bc24 = &function_2cbc50426f50c9d2;
  level.var_9493b2d912494ad4 = &function_d3c71c9947aada0b;
  level.var_9cb9fae12c50f1da = &function_c2902224b0903337;
  level.var_1f934f93ea828060 = &ai_spawn_director_heli_land;
  level.var_a31dffeac0119947 = &function_f04f59d2046db4a1;
}

function function_a174c5b055dd5e62(spawnnode, is_landed, heli_ref, var_b3d18d4778197ab5, heli_team, model_name, skinoverride, requestid) {
  assert(isDefined(heli_ref));
  heli = undefined;

  if(!isDefined(is_landed)) {
    is_landed = 0;
  }

  if(!isDefined(var_b3d18d4778197ab5)) {
    var_b3d18d4778197ab5 = 1;
  }

  spawndata = spawnStruct();
  spawndata.origin = spawnnode.origin + (0, 0, 128);
  spawndata.angles = (0, 0, 0);
  spawndata.initai = 1;

  if(isDefined(skinoverride)) {
    spawndata.var_305ce2bb6ec0993d = skinoverride;
  }

  if(isDefined(spawnnode.angles)) {
    spawndata.angles = (0, spawnnode.angles[1], 0);
  }

  spawndata.team = heli_team;

  if(isDefined(level.var_bda580f876415726)) {
    [[level.var_bda580f876415726]](requestid, heli_ref, spawndata);
  }

  heli = vehicle::spawn(heli_ref, spawndata);
  assert(isDefined(heli), "<dev string:x24>");

  if(isDefined(heli)) {
    heli.directorrequestid = requestid;
    heli.is_landed = is_landed;
    heli.vehiclename = heli_ref;
    function_3b2957f0d5f9eb4a(requestid, heli);
    level.var_ad5e0ea91bb718a4 = gettime();
  }

  return heli;
}

function function_99ec70ad28b12d1() {
  self.speed = 100;
  self.usedpositions = [];
  self.originalspeed = self.speed;
  self.accel = 50;
  self.heightoffset = (0, 0, 1280);
  self setmaxpitchroll(15, 15);
  self vehicle_setspeed(self.speed, self.accel);

  if(self.is_landed) {
    self sethoverparams(0, 0, 0);
  } else {
    self sethoverparams(50, 5, 2.5);
  }

  self setturningability(0.5);
  self setyawspeed(100, 25, 25, 0.1);
  self setCanDamage(1);
  self setneargoalnotifydist(512);

  if(isDefined(self.team)) {
    self setvehicleteam(self.team);
  }

  self.ignorelist = [self];
  self.crashoffset = 1030;
  self.currenthealth = 1250;
  self.health = 1250;
  self.maxhealth = 1250;
  self.damagestate = 0;
  self.attackers = [];
  thread function_aa011ecec9dae661();

  if(!isDefined(level.averagealliesz)) {
    level.averagealliesz = 0;
  }
}

function function_670ac829be02c2e9(target_location) {
  self notify(#"hash_86ee8e43d2d01263");
  self endon(#"hash_86ee8e43d2d01263");
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");

  if(!isDefined(target_location)) {
    target_location = self.origin;
  }

  self sethoverparams(50, 5, 2.5);
  self vehicle_setspeed(40, 15);
  wait 2;
  function_b9ae49c583ce9344(target_location, 1);
  self.is_landed = 0;
  self vehicle_setspeed(self.originalspeed, self.accel);
}

function ai_spawn_director_heli_land(target_location) {
  self notify(#"hash_86ee8e43d2d01263");
  self endon(#"hash_86ee8e43d2d01263");
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");

  if(!isDefined(target_location)) {
    target_location = self.origin;
  }

  if(!isvector(target_location)) {
    target_location = target_location.origin;
  }

  function_b9ae49c583ce9344(target_location, 1, 2000);

  while(distance2dsquared(self.origin, target_location) > 65536) {
    waitframe();
  }

  self vehicle_setspeed(40, 15);
  function_b9ae49c583ce9344(target_location, 1, 128);
  self.is_landed = 1;
  self notify(#"hash_64f2d42c669910ce");
  self sethoverparams(0, 0, 0);
}

function function_5ee27fe2dcf1d668(start_node, activityinstance) {
  self notify(#"hash_86ee8e43d2d01263");
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  self endon(#"hash_86ee8e43d2d01263");
  self.next_target = start_node;
  path_end = 0;

  while(!path_end) {
    if(!isDefined(self.next_target.target)) {
      path_end = 1;
      self notify(#"hash_f9c98fc69d6a7e14");
    }

    function_b9ae49c583ce9344(self.next_target, path_end, 2000);

    if(!path_end) {
      self.next_target = getvehiclenode(self.next_target.target, #targetname);
    }

    waitframe();
  }
}

function function_b9ae49c583ce9344(target, forcestopatgoal, forceheight, ignoreblocks, goalyaw) {
  self notify(#"state_change");
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  self endon(#"state_change");
  newpos = undefined;
  testtarget = target;

  if(!isvector(target)) {
    testtarget = target.origin;
  }

  while(!isDefined(self.ignorelist)) {
    waitframe();
  }

  heli_ref = vehicle_code::get_vehicle_classname();

  while(true) {
    currentpos = self.origin;
    initialgoalpos = testtarget * (1, 1, 0) + (0, 0, self.origin[2]);
    obstructed = 0;
    xpos = testtarget[0];
    ypos = testtarget[1];

    if(ignoreblocks) {
      obstructiontrace = trace::sphere_trace(currentpos, initialgoalpos, 256, self.ignorelist);

      if(isDefined(obstructiontrace)) {
        if(obstructiontrace["hittype"] != "hittype_none") {
          xpos = obstructiontrace["position"][0];
          ypos = obstructiontrace["position"][1];
          obstructed = 1;
        }
      }
    }

    if(isDefined(forceheight)) {
      newpos = testtarget + (0, 0, forceheight);
    } else {
      properz = function_4fc127c587aea192(xpos, ypos, 20);
      newpos = (xpos, ypos, properz);
    }

    stopatgoal = 0;

    if(forcestopatgoal && !obstructed) {
      stopatgoal = forcestopatgoal;
    }

    if(utility::issharedfuncdefined(heli_ref, #"movetoposition")) {
      self[[utility::getsharedfunc(heli_ref, #"movetoposition")]](newpos, stopatgoal);
    } else {
      self setvehgoalpos(newpos, stopatgoal);
    }

    if(isDefined(goalyaw)) {
      self setgoalyaw(goalyaw);
    }

    utility::waittill_any("goal", "near_goal", "begin_evasive_maneuvers");

    if(!obstructed) {
      break;
    }
  }
}

function function_4fc127c587aea192(x, y, rand) {
  offgroundheight = 1280;
  groundheight = function_9c086ba1d4acc93f(x, y);
  trueheight = groundheight + offgroundheight;
  trueheight += randomint(rand);
  return trueheight;
}

function function_9c086ba1d4acc93f(x, y) {
  self endon(#"death");
  self endon(#"hash_d6128769f16bac7d");
  self endon(#"leaving");
  z = -99999;
  currz = self.origin[2] + 2000;
  minz = level.averagealliesz;
  ignorelist = [self];

  if(isDefined(self.dropcrates)) {
    foreach(crate in self.dropcrates) {
      ignorelist[ignorelist.size] = crate;
    }
  }

  trc = trace::sphere_trace((x, y, currz), (x, y, z), 800, ignorelist, undefined, 1);

  if(trc["position"][2] < minz) {
    hightrace = minz;
  } else {
    hightrace = trc["position"][2];
  }

  return hightrace;
}

function function_aa011ecec9dae661() {
  level endon(#"game_ended");
  self endon(#"hash_64f2d42c669910ce");

  while(isDefined(self) && self.health > 0) {
    waitframe();
  }

  if(!isDefined(self)) {
    return;
  }

  if(utility::issharedfuncdefined(#"killstreak", #"iskillstreakweapon")) {
    if(![[utility::getsharedfunc(#"killstreak", #"iskillstreakweapon")]](self.killedbyweapon)) {
      function_a82e99893a86d9da(100);
    }
  }

  function_32cd74df1e15ead8();
}

function function_32cd74df1e15ead8() {
  self notify(#"explode");
  self notify(#"state_change");
  self radiusdamage(self.origin, 1000, 200, 200, undefined, "MOD_EXPLOSIVE", "chopper_support_turret_mp");
  self setscriptablepartstate("explode", "on", 0);
  wait 0.35;

  if(isDefined(self)) {
    self dodamage(self.maxhealth + 100000, self.origin, undefined, undefined, "MOD_SUICIDE");
    self radiusdamage(self.origin, 1000, 200, 200, undefined, "MOD_EXPLOSIVE", "chopper_support_turret_mp");
  }
}

function function_a82e99893a86d9da(speed) {
  self endon(#"explode");
  self setscriptablepartstate("crash", "on", 0);

  if(isDefined(self.killcament)) {
    self.killcament unlink();
    self.killcament.origin = self.origin + (0, 0, 100);
  }

  self clearlookatent();
  self notify(#"crashing");
  self.iscrashing = 1;
  self vehicle_setspeed(speed, 20, 20);
  self setneargoalnotifydist(100);

  foreach(rider in self.riders) {
    rider ai::function_dd7b3233e5b07718();
  }

  var_61f902b2dd6fc262 = function_6731e50e003ea3a4(2000, 500, 1000);

  if(!isDefined(var_61f902b2dd6fc262)) {
    return;
  }

  self setvehgoalpos(var_61f902b2dd6fc262, 0);
  thread function_37913b78def3210d(speed);
  self vehicle_turnengineoff();
  self waittill(#"near_goal");
}

function function_6731e50e003ea3a4(crashdist, var_21829f1a765d61f3, var_21a5b51a7683da0d) {
  crashstart = self.origin;
  crashoffset = self.crashoffset;
  crashpos = undefined;
  jetforward = anglesToForward(self.angles);
  jetright = anglestoright(self.angles);
  crashend = crashstart + jetforward * crashdist - (0, 0, crashoffset);

  if(trace::ray_trace_passed(crashstart, crashend, self)) {
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart - jetforward * crashdist - (0, 0, crashoffset);

  if(trace::ray_trace_passed(crashstart, crashend, self)) {
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart + jetright * crashdist - (0, 0, crashoffset);

  if(trace::ray_trace_passed(crashstart, crashend, self)) {
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart - jetright * crashdist - (0, 0, crashoffset);

  if(trace::ray_trace_passed(crashstart, crashend, self)) {
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart + 0.707 * crashdist * (jetforward + jetright) - (0, 0, crashoffset);

  if(trace::ray_trace_passed(crashstart, crashend, self)) {
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart + 0.707 * crashdist * (jetforward - jetright) - (0, 0, crashoffset);

  if(trace::ray_trace_passed(crashstart, crashend, self)) {
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart + 0.707 * crashdist * (jetright - jetforward) - (0, 0, crashoffset);

  if(trace::ray_trace_passed(crashstart, crashend, self)) {
    crashpos = crashend;
    return crashpos;
  }

  crashend = crashstart + 0.707 * crashdist * (-1 * jetforward - jetright) - (0, 0, crashoffset);

  if(trace::ray_trace_passed(crashstart, crashend, self)) {
    crashpos = crashend;
    return crashpos;
  }

  return crashpos;
}

function function_37913b78def3210d(speed) {
  self endon(#"death");
  self setyawspeed(speed, 50, 50, 0.5);

  while(isDefined(self)) {
    self settargetyaw(self.angles[1] + speed * 0.4);
    wait 0.5;
  }
}

function function_f04f59d2046db4a1() {
  foreach(rider in self.riders) {
    if(!utility::issp()) {
      rider[[level.var_322ef03826a64697]](0);
      continue;
    }

    rider delete();
  }

  if(isDefined(level.vehicles)) {
    vehicle_tracking::deregister_instance(self);
  }

  vehicle_tracking::delete_vehicle(self);
}

function function_2cbc50426f50c9d2(droplocation) {
  endtrace = droplocation - (0, 0, 20000);
  starttrace = droplocation + (0, 0, 200);
  ignorelist = [self];
  trace = trace::ray_trace(starttrace, endtrace, ignorelist);

  if(isDefined(trace) && trace["hittype"] != "hittype_none") {
    return trace["position"];
  }

  return droplocation;
}

function function_7198e305c2867f4e(ai_group) {
  var_b085ee3bd7384ecf = 0;
  var_c79c5565febb87cd = [];
  usedpositions = [];

  foreach(rider in ai_group) {
    if(isDefined(rider.var_e7dd375985ff5ff2) && rider.var_e7dd375985ff5ff2 != -1) {
      if(!isDefined(usedpositions[rider.var_e7dd375985ff5ff2])) {
        if(rider.var_e7dd375985ff5ff2 == 5) {
          var_b085ee3bd7384ecf = 1;
        }

        usedpositions[rider.var_e7dd375985ff5ff2] = 1;
        rider.script_startingposition = rider.var_e7dd375985ff5ff2;
        rider.vehicle_position = rider.script_startingposition;
        rider thread function_aca6e5ab85c2cffa(int(rider.var_e7dd375985ff5ff2));
      } else {
        assertmsg("<dev string:x40>" + rider.var_e7dd375985ff5ff2);
      }

      continue;
    }

    var_c79c5565febb87cd[var_c79c5565febb87cd.size] = rider;
  }

  seatindex = 2;
  vehicleclassname = vehicle_code::get_vehicle_classname();
  var_f37ac0ff85289907 = level.vehicle.templates.aianims[vehicleclassname].size;
  maxpos = var_f37ac0ff85289907 ?? 10;

  foreach(rider in var_c79c5565febb87cd) {
    if(!var_b085ee3bd7384ecf) {
      usedpositions[5] = 1;
      var_b085ee3bd7384ecf = 1;
      rider.script_startingposition = 5;
      rider.vehicle_position = rider.script_startingposition;
      rider thread function_aca6e5ab85c2cffa(int(5));
      continue;
    }

    while(seatindex < maxpos) {
      if(!isDefined(usedpositions[seatindex])) {
        usedpositions[seatindex] = 1;
        rider.script_startingposition = seatindex;
        rider.vehicle_position = rider.script_startingposition;
        rider thread function_aca6e5ab85c2cffa(int(seatindex));
        break;
      }

      seatindex++;
    }
  }

  vehicle_ai::load(ai_group, 1, 1);
}

function function_d3c71c9947aada0b(unload_location) {
  dropoff_height = self.unload_hover_offset ?? 650;
  function_b9ae49c583ce9344(unload_location, 1, dropoff_height);
  thread function_7ac76e1b9d949c1e(unload_location, self.directorrequestid);
  var_9a90df07a9fe1a03 = vehicle_code::_vehicle_unload();
  self waittill(#"unloaded");

  foreach(guy in var_9a90df07a9fe1a03) {
    guy.var_a6ecefe6814132d4 = undefined;
  }

  return var_9a90df07a9fe1a03;
}

function function_aca6e5ab85c2cffa(pos) {
  self endon(#"death");
  wait 2;
  self.vehicle_position = pos;
  self.script_startingposition = pos;
}

function function_7ac76e1b9d949c1e(var_21730a634bc1aede, requestid) {
  self endon(#"death");

  if(isDefined(var_21730a634bc1aede)) {
    if(!isvector(var_21730a634bc1aede)) {
      unloadorigin = var_21730a634bc1aede.origin;
    } else {
      unloadorigin = var_21730a634bc1aede;
    }
  }

  if(level.var_fe60ebaf5e21a892) {
    return;
  }

  dist = 500;
  dist_sq = dist * dist;
  pos = getgroundposition(unloadorigin, 1, 1000, 0);

  while(distance2dsquared(unloadorigin, self.origin) > dist_sq) {
    wait 0.1;
  }

  if(vehicle_ai::has_anim_intro()) {
    wait 2;
  } else {
    wait 10;
  }

  [[level.var_3db6b836941d6d4d]](pos, requestid);
}

function function_c2902224b0903337(start_node, var_e6f5daf00befee81) {
  self notify(#"hash_86ee8e43d2d01263");
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  self endon(#"hash_86ee8e43d2d01263");

  for(unloadnode = start_node; isDefined(unloadnode.target); unloadnode = getvehiclenode(unloadnode.target, #targetname)) {}

  self.currentnode = unloadnode;
  ground_pos = utility::drop_to_ground(unloadnode.origin, 100, -1000);
  scenenode = spawnStruct();
  scenenode.origin = ground_pos;
  scenenode.angles = unloadnode.angles;
  self.scenenode = scenenode;
  animation = level.vehicle.templates.aianims[vehicle_code::get_vehicle_classname()][0].vehicle_getoutanim;
  neworg = getstartorigin(scenenode.origin, scenenode.angles, animation);
  newangles = getstartangles(scenenode.origin, scenenode.angles, animation);

  for(currentnode = start_node; isDefined(currentnode.target); currentnode = nextnode) {
    nextnode = getvehiclenode(currentnode.target, #targetname);

    if(!isDefined(nextnode)) {
      break;
    }

    unloadorg = (neworg[0], neworg[1], 0);
    currentnodeorg = (currentnode.origin[0], currentnode.origin[1], 0);
    nextnodeorg = (nextnode.origin[0], nextnode.origin[1], 0);
    var_77b2e25bf873456d = unloadorg - currentnodeorg;
    var_b2dbfd09c0c8c8a5 = unloadorg - nextnodeorg;

    if(vectordot(var_77b2e25bf873456d, var_b2dbfd09c0c8c8a5) < 0) {
      break;
    }

    function_b9ae49c583ce9344(nextnode, 0);
  }

  function_b9ae49c583ce9344(neworg, 1, 0, undefined, newangles[1]);
  wait randomfloatrange(3, 5);
  self vehicle_cleardrivingstate();
  self function_d2b8ee2e1275daaf(1);
  self vehphys_forcekeyframedmotion();
  thread function_7ac76e1b9d949c1e(unloadnode, self.directorrequestid);
  var_9a90df07a9fe1a03 = vehicle_paths::unload_node(unloadnode);

  if(!isDefined(var_9a90df07a9fe1a03)) {
    var_9a90df07a9fe1a03 = [];
  }

  self function_d2b8ee2e1275daaf(0);
  self vehphys_setdefaultmotion();
  self cleargoalyaw();
  return var_9a90df07a9fe1a03;
}

function function_2ca63bc8e2eee252(requestid) {
  self endon(#"death");
  thread function_e2e7f02e75808fa2(requestid);

  while(self.riders.size > 0) {
    wait 1;
  }

  self notify(#"hash_c4d2e1673d610884");
  function_2479114e5ee014dc(requestid);
  self function_d2b8ee2e1275daaf(0);
  self.var_937263baf40c151 = 1;
}

function function_e2e7f02e75808fa2(requestid) {
  self endon(#"hash_c4d2e1673d610884");
  self waittill(#"death");
  function_2479114e5ee014dc(requestid);
}

function function_224b7b468e4613ec(start) {
  node = start;
  node.timeused = gettime();

  while(isDefined(node) && !isDefined(node.script_unload)) {
    node = vehicle_paths::function_f535f086527bcb5c(node);
    node.timeused = gettime();
  }
}

function function_64a3eecc00994003() {
  node = self;

  for(mostrecent = node.timeused ?? -600; isDefined(node) && !isDefined(node.script_unload); mostrecent = min(mostrecent, node.timeused)) {
    node = vehicle_paths::function_f535f086527bcb5c(node);

    if(isDefined(node.timeused)) {
      if(!isDefined(mostrecent)) {
        mostrecent = node.timeused;
        continue;
      }
    }
  }

  return mostrecent;
}

function function_b13c15ac4de13156() {
  if(!isDefined(self.rootnodes)) {
    if(!vehicle_paths::function_f497e27675f2993a()) {
      return;
    }
  }

  if(self.rootnodes.size == 1) {
    start = self.rootnodes[0];
  } else {
    start = undefined;
    starttime = undefined;

    foreach(potentialstart in self.rootnodes) {
      potentialstarttime = potentialstart function_64a3eecc00994003();

      if(!isDefined(start) || potentialstarttime < starttime) {
        start = potentialstart;
        starttime = potentialstarttime;
      }
    }
  }

  return start;
}