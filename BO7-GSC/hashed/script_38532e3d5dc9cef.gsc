/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_38532e3d5dc9cef.gsc
*********************************************/

#using scripts\mp\agents\agent_utils.gsc;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\mp\ai_mp_controller;
#using scripts\mp\utility\killstreak_utility;

#namespace namespace_f116e00466557fa3;

function function_1aec4a820d3e2e58(poiname) {
  fakeowner = ai_mp_controller::function_3d6581dd2c928fbc(agent_utils::function_25b40f5accbca0dd("merc"));
  streakinfo = killstreak_utility::createstreakinfo("gunship", fakeowner);
  function_c5d1028ec4aed8ab(poiname, streakinfo, fakeowner);
}

function private function_87e64de4e2424f7b(poiname) {
  poiorigin = utility::callsharedfunc(#"poi", #"hash_fc858bd1017130aa", poiname);
  var_1b83e15b6116afd4 = level.var_1372dc8a151819ab.var_1b83e15b6116afd4;
  var_450dbcb64572b299 = level.var_1372dc8a151819ab.var_450dbcb64572b299;
  var_dbb2cbe83ef6045d = level.var_1372dc8a151819ab.var_674c69d5eebd2e82;
  numpoints = getdvarint(@ "hash_3b46315eaafe1a8c", 10);
  route = [];
  routeDurations = [];
  assert(numpoints >= 4, "<dev string:x24>");
  frac = 1 / numpoints;
  var_8e7543b016162475 = frac * var_dbb2cbe83ef6045d;
  initialangle = randomint(360);

  for(i = 0; i < numpoints; i++) {
    var_9f96ec255549eae = frac * i;
    theta = 360 * var_9f96ec255549eae + initialangle;
    xoffset = cos(theta) * var_450dbcb64572b299;
    yoffset = sin(theta) * var_450dbcb64572b299;
    var_6c8e8a796ceb93bc = poiorigin + (xoffset, yoffset, var_1b83e15b6116afd4);

    sphere(var_6c8e8a796ceb93bc, 30, (1, 1, 1), 0, 60);

    route[route.size] = var_6c8e8a796ceb93bc;
    routeDurations[routeDurations.size] = var_8e7543b016162475;
  }

  level.poi[poiname]["route"] = route;
  level.poi[poiname]["routeDurations"] = routeDurations;
  return route;
}

function function_cd81c3ea75384d7a(target, maxangle, turretindex) {
  turretforward = anglesToForward(self getturretworldangles(turretindex));
  totarget = vectorNormalize(target.origin + (0, 0, 25) - self function_6382f336b5e5cdca(turretindex));
  angle = math::anglebetweenvectors(turretforward, totarget);
  return angle < maxangle;
}

function function_1f4e400a476a53e5(target, turretindex) {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  offset = (0, 0, 0);

  if(isDefined(target)) {
    self setturrettargetEnt(target, offset, turretindex);

    while(true) {
      if(function_cd81c3ea75384d7a(target, 10, turretindex)) {
        break;
      }

      wait 0.25;
    }

    for(i = 0; i < 5; i++) {
      offset = (0, 0, 0);
      self setturrettargetEnt(target, offset, turretindex);
      wait 1;
      self fireweapon(turretindex, target, offset);
    }

    wait 4;
  }
}

function private function_910b446162e0339d() {
  randdist = randomint(300) + 50;
  randangle = randomint(360);
  x = randdist * cos(randangle);
  y = randdist * sin(randangle);
  z = 0;
  offset = (x, y, z);
  return offset;
}

function private function_98b8f922397e1972(poiname) {
  self addcomponent("path");
  self addcomponent("c2p");
  self.pathtype = "path_catmullrom";
  splineid = function_53253e8ea222ed60(level.poi[poiname]["route"], level.poi[poiname]["routeDurations"], 1);
  self function_eb88c4e66edbc855("path", "catmullRomId", splineid);
  self function_eb88c4e66edbc855("path", "advanceOnStart", 1);
  self function_eb88c4e66edbc855("path", "yawHelper", 0);
  self function_eb88c4e66edbc855("path", "useManualSpeed", 0);
}

function function_c5d1028ec4aed8ab(poiname, streakinfo, owner) {
  route = function_87e64de4e2424f7b(poiname);
  bundle = killstreak_utility::function_f943c0602acdc2af("gunship");
  var_91f00616b699ec2b = spawnStruct();
  var_91f00616b699ec2b.origin = route[0];
  var_91f00616b699ec2b.angles = vectortoangles(route[1] - route[0]);
  var_8313b410552b33ca = killstreak_utility::function_802f695dcbbeb824(owner, streakinfo, var_91f00616b699ec2b.origin, var_91f00616b699ec2b.angles, undefined);

  if(!isDefined(var_8313b410552b33ca)) {
    return;
  }

  level.var_1372dc8a151819ab.var_579e028883a31a65[level.var_1372dc8a151819ab.var_579e028883a31a65.size] = var_8313b410552b33ca;
  var_8313b410552b33ca.streakinfo = streakinfo;
  var_8313b410552b33ca.owner = owner;
  var_8313b410552b33ca.team = owner.team;
  var_8313b410552b33ca thread function_98b8f922397e1972(poiname);
  var_8313b410552b33ca thread function_338f758b101aef64();
}

function function_338f758b101aef64() {
  while(true) {
    waitframe();

    if(getdvarint(@ "hash_c88417ed4eef26e8", 0) == 1) {
      thread function_1f4e400a476a53e5(level.players[0], 2);
      setDvar(@ "hash_c88417ed4eef26e8", 0);
    }
  }
}