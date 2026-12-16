/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_147448f3f080c636.gsc
**********************************************/

#using scripts\asm\asm_bb;
#using scripts\asm\cap;
#using scripts\common\cap;
#using scripts\common\utility;

#namespace namespace_8697ebd0991a72bf;

function function_53d3c1f97a824955() {
  level.civreactdata = spawnStruct();
  level.civreactdata.var_df06511fe6a0ac60 = 4000;
  level.civreactdata.wasgunshot = 0;
  level.civreactdata.var_1ea6f6661155d38a = 0;
  level.civreactdata.var_41b3476b168773ec = 3000;
  level.civreactdata.aimatdelay = 2000;
  level.civreactdata.var_b45e861d4f3d498a = 0;
  level.civreactdata.var_372968252c7721ef = "relaxed";
  level.civreactdata.forcecooldown = 0;
  level.civreactdata.runawaycooldown = 20000;
  level.civreactdata.gunshotcooldown = 1000;
  level.civreactdata.meleecooldown = 1000;
  level.civreactdata.gunshottimer = 0;
  level.civreactdata.bulletwhizbyoccurred = [];
  level.civreactdata.bulletwhizbytimers = [];
  level.civreactdata.bulletwhizbycooldown = 200;
  level.civreactdata.meleetimer = 0;
  level.civreactdata.var_4648ace86760f803 = 64;
  level.civreactdata.var_4f71203a18caa3c = 108;
  level.civreactdata.attitudepriority = [];
  level.civreactdata.attitudepriority["relaxed"] = 0;
  level.civreactdata.attitudepriority["curious"] = 1;
  level.civreactdata.attitudepriority["staring"] = 1;
  level.civreactdata.attitudepriority["angered"] = 2;
  level.civreactdata.attitudepriority["scared"] = 3;
  level.civreactdata.attitudepriority["panicked"] = 4;
  level.civreactdata.attitudepriority["cower"] = 5;
  level.civreactdata.civs = [];
  level.civreactdata.events = utility::queue_create(5);
  level.civsightdata = spawnStruct();
  level.civsightdata.fov = 0.996;
  level.civsightdata.runfov = 0.975;
  level.civsightdata.starefov = 0.965;
  level.civsightdata.gunfov = 0.707;
  level.civsightdata.maxdistance = 400;
  level.civsightdata.averageheight = 6;
  level.civsightdata.aimatrange = 400;
  level.civsightdata.staredistance = 150;
  level.civsightdata.civilianfov = 0.02;
  level.civsightdata.approxeyepos = 60;
  level.civsightdata.unholsterdistance = 600;
  level.var_1e6f2cd4f8761b98 = spawnStruct();
  level.var_1e6f2cd4f8761b98.smalldelaymin = 0;
  level.var_1e6f2cd4f8761b98.smalldelaymax = 200;
  level.var_1e6f2cd4f8761b98.mediumdelaymin = 500;
  level.var_1e6f2cd4f8761b98.mediumdelaymax = 1500;
  level.var_1e6f2cd4f8761b98.largedelaymin = 1500;
  level.var_1e6f2cd4f8761b98.largedelaymax = 2500;
  level.var_1e6f2cd4f8761b98.var_23308ce42e85c46a = 0;
  level.var_1e6f2cd4f8761b98.var_235396e42eac2220 = 4500;
  level.var_1e6f2cd4f8761b98.var_707157f5fa38aa92 = 3000;
  level.var_1e6f2cd4f8761b98.var_704e61f5fa1278d8 = 5500;
  level.var_1e6f2cd4f8761b98.var_7c182f3ee5c3b108 = 256;
  level.var_1e6f2cd4f8761b98.var_7af9403345fa8428 = 2;
  level.var_1e6f2cd4f8761b98.var_1d04582289bbe49b = 1;
  level.var_1e6f2cd4f8761b98.var_a0b56d82f79f03ab = 0.5;
  level.var_1e6f2cd4f8761b98.var_5cff1a2eed9abcca = 0.6;
  level.var_1e6f2cd4f8761b98.var_7afb195e8cac4ba7 = 0.8;
  level.var_1e6f2cd4f8761b98.var_269e1092355de835 = 1;
  level.var_1e6f2cd4f8761b98.var_7f3f386b6781d979 = 3;
  level.var_1e6f2cd4f8761b98.var_d0388e6bb2b8d981 = 75;
  level.var_1e6f2cd4f8761b98.var_1148aa341f9ef778 = 230;
  level.var_1e6f2cd4f8761b98.var_d732075998899aed = 100;
  level.var_1e6f2cd4f8761b98.largedistance = 1500;
  level.var_1e6f2cd4f8761b98.mediumdistance = 400;
  level.var_1e6f2cd4f8761b98.smalldistance = 200;
  level.var_1e6f2cd4f8761b98.largecooldown = 10;
  level.var_1e6f2cd4f8761b98.mediumcooldown = 7;
  level.var_1e6f2cd4f8761b98.smallcooldown = 3;
  level.var_1e6f2cd4f8761b98.secsmultiplier = 1000;
  level.var_1e6f2cd4f8761b98.glancedelay = 1000;
  level.var_1e6f2cd4f8761b98.var_b730f2f4f75bf462 = level.var_1e6f2cd4f8761b98.glancedelay + 1000;
  setdvarifuninitialized(@ "hash_18f4855098e19194", 1);
  setdvarifuninitialized(@ "hash_4323dba64c360cf0", 0);
}

function function_90d35e942dca86b1(entity1, entity2, entity1fov, entity2fov) {
  return function_5546949fa60b8acf(entity1, entity2, entity1fov) && function_5546949fa60b8acf(entity2, entity1, entity2fov);
}

function function_5546949fa60b8acf(sourceentity, targetentity, fov) {
  sourceentforward = anglesToForward(sourceentity.angles);
  sourceentforward = vectorNormalize(sourceentforward);
  sourcetotarget = targetentity.origin - sourceentity.origin;
  sourcetotarget = vectorNormalize(sourcetotarget);
  return vectordot(sourceentforward, sourcetotarget) >= fov;
}

function function_6f4691748e66d173(civilian, attitude) {
  return civilian.attitude == attitude || civilian.var_a78eb8b4a908e645 == attitude || civilian.var_7a0e1aad2287457d == attitude;
}

function function_d8b548f38e802e2d(civilian, ent) {
  result = 0;

  if(isDefined(civilian)) {
    eyepos = (civilian.origin[0], civilian.origin[1], civilian.origin[2] + level.civsightdata.approxeyepos);
    enteyepos = ent getEye();

    if(sighttracepassed(eyepos, enteyepos, 0, civilian.sight_ignore, civilian, 0)) {
      result = 1;
    }
  }

  return result;
}

function civreact_glanceatentity(civilian, ent, time, speed) {
  civilian endon(#"death");
  civilian setlookatenabled(1);

  if(isDefined(level.players) && arraycontains(level.players, ent) || ent == level.player) {
    civilian lookat({
      #speed: utility::function_3cf801aa1d168fc8(speed), #entity: level.player
    });
    wait time + 1;
    civilian setlookatpos();
  } else {
    civilian glanceatentity(ent, time, speed);
  }

  civilian setlookatenabled(0);
}

function function_679a1004a1396e34(delaytype) {
  delaytemp = 0;

  switch (delaytype) {
    case #"hash_5971965ed985a26c":
      delaytemp = randomintrange(level.var_1e6f2cd4f8761b98.smalldelaymin, level.var_1e6f2cd4f8761b98.smalldelaymax);
      break;
    case #"hash_c71b112fe04823d6":
      delaytemp = randomintrange(level.var_1e6f2cd4f8761b98.mediumdelaymin, level.var_1e6f2cd4f8761b98.mediumdelaymax);
      break;
    case #"hash_4bf33d595d8f4894":
      delaytemp = randomintrange(level.var_1e6f2cd4f8761b98.largedelaymin, level.var_1e6f2cd4f8761b98.largedelaymax);
      break;
    case #"hash_862b9a06fd4c4c8d":
      delaytemp = randomintrange(level.var_1e6f2cd4f8761b98.var_23308ce42e85c46a, level.var_1e6f2cd4f8761b98.var_235396e42eac2220);
      break;
    case #"hash_3d34b62cda8bac2c":
      delaytemp = randomintrange(level.var_1e6f2cd4f8761b98.var_707157f5fa38aa92, level.var_1e6f2cd4f8761b98.var_704e61f5fa1278d8);
      break;
    default:
      break;
  }

  return delaytemp;
}

function civreact_run(path) {
  if(isDefined(path)) {
    thread civreact_forcerun(path);
    return;
  }

  function_5322bfa8148da4f4();
  self notify(#"hash_977aec9d89c91ee8");
}

function function_618187435e31d11d(sourceciv, maxdistance, reactiontype, fromplayer, shouldcheckfov) {
  if(reactiontype == "relaxed") {
    return;
  }

  for(civindex = 0; civindex < level.civreactdata.civs.size; civindex++) {
    civ = level.civreactdata.civs[civindex];

    if(!isDefined(civ) || civ == sourceciv) {
      continue;
    }

    if(isDefined(civ.capgroup) && isDefined(sourceciv.gapgroup)) {
      if(level.capgroups[civ.gapgroup] == level.capgroups[sourceciv.capgroup]) {
        continue;
      }
    }

    if(function_6f4691748e66d173(civ, reactiontype)) {
      continue;
    }

    if(level.civreactdata.attitudepriority[reactiontype] <= level.civreactdata.attitudepriority[civ.reactdata.triggeredreactiontype]) {
      continue;
    }

    if(civ.reactdata.isglancing == 1) {
      continue;
    }

    var_228e5851bf553acb = 0;
    player = getclosestplayer(civ.origin);

    if(!isDefined(player)) {
      continue;
    }

    if(fromplayer) {
      var_228e5851bf553acb = distance(player, civ.origin);
    } else {
      var_228e5851bf553acb = distance(sourceciv.origin, civ.origin);
    }

    if(var_228e5851bf553acb > maxdistance) {
      continue;
    }

    isinfov = !shouldcheckfov || function_5546949fa60b8acf(civ, sourceciv, level.civsightdata.civilianfov);

    if(isinfov) {
      civ.reactdata.triggeredreactiontype = reactiontype;

      if(level.civreactdata.attitudepriority[reactiontype] >= level.civreactdata.attitudepriority["scared"]) {
        civ.reactdata.triggeredtime = randomintrange(0, 200);
      } else {
        civ.reactdata.triggeredtime = randomintrange(int(level.var_1e6f2cd4f8761b98.var_b730f2f4f75bf462), level.var_1e6f2cd4f8761b98.var_b730f2f4f75bf462 + int(var_228e5851bf553acb));
      }

      civ.triggeredtimers = undefined;
      civ.reactdata.isglancing = 0;
      civ.var_192bd8fed5038d7a = undefined;
      civ.var_a78eb8b4a908e645 = undefined;
      civ.civreacttime = undefined;
      civ.var_376f25cf853e8893 = undefined;
      civ.var_7a0e1aad2287457d = undefined;
      civ.var_ba34e8878354b96a = undefined;
      civ.var_9e8032338a4aca9b = undefined;
      civ.attitudechangequeued = 0;
    }
  }
}

function function_53cab39b88be5351(sourceent, mindistance, reactiontype) {
  if(reactiontype == "relaxed") {
    return;
  }

  if(level.civreactdata.attitudepriority[reactiontype] <= level.civreactdata.attitudepriority[level.civreactdata.var_372968252c7721ef]) {
    return;
  }

  level.civreactdata.var_372968252c7721ef = reactiontype;

  for(civindex = 0; civindex < level.civreactdata.civs.size; civindex++) {
    civ = level.civreactdata.civs[civindex];

    if(!isDefined(civ) || civ == sourceent) {
      continue;
    }

    if(isDefined(civ.capgroup) && isDefined(sourceent.gapgroup)) {
      if(level.capgroups[civ.gapgroup] == level.capgroups[sourceent.capgroup]) {
        continue;
      }
    }

    if(function_6f4691748e66d173(civ, reactiontype)) {
      continue;
    }

    var_ce7887fe4424e4f0 = distance(sourceent.origin, civ.origin);

    if(var_ce7887fe4424e4f0 <= mindistance) {
      continue;
    }

    newreactiontype = "relaxed";
    var_a57138dbb73063e6 = 0;

    switch (reactiontype) {
      case #"hash_dd76edf4ebd198bd":
        if(var_ce7887fe4424e4f0 <= 800) {
          if(randomint(5) <= 2) {
            newreactiontype = "curious";
          } else {
            newreactiontype = "scared";
          }

          var_a57138dbb73063e6 = randomintrange(int(var_ce7887fe4424e4f0), int(2 * var_ce7887fe4424e4f0));
        } else {
          if(randomint(4) <= 2) {
            newreactiontype = "curious";
          } else {
            newreactiontype = "scared";
          }

          var_a57138dbb73063e6 = randomintrange(int(2 * var_ce7887fe4424e4f0), int(4 * var_ce7887fe4424e4f0));
        }

        break;
      case #"hash_ea9150ecc8538d74":
        if(var_ce7887fe4424e4f0 <= 800) {
          if(randomint(4) <= 2) {
            newreactiontype = "scared";
          } else {
            newreactiontype = "curious";
          }

          var_a57138dbb73063e6 = randomintrange(int(var_ce7887fe4424e4f0 / 2), int(var_ce7887fe4424e4f0));
        } else {
          randattitude = randomint(10);

          if(randattitude <= 7) {
            newreactiontype = "curious";
          } else {
            newreactiontype = "scared";
          }

          var_a57138dbb73063e6 = randomintrange(int(var_ce7887fe4424e4f0), int(2 * var_ce7887fe4424e4f0));
        }

        break;
      default:
        continue;
    }

    if(newreactiontype != "relaxed") {
      if(function_6f4691748e66d173(civ, newreactiontype)) {
        continue;
      }

      if(level.civreactdata.attitudepriority[newreactiontype] <= level.civreactdata.attitudepriority[civ.reactdata.var_372968252c7721ef]) {
        continue;
      }

      civ.reactdata.var_372968252c7721ef = newreactiontype;
      civ.reactdata.var_31f78bb756f22d = var_a57138dbb73063e6;
      civ.var_192bd8fed5038d7a = undefined;
      civ.reactdata.isglancing = 0;
      civ.var_a78eb8b4a908e645 = undefined;
      civ.civreacttime = undefined;
      civ.var_376f25cf853e8893 = undefined;
      civ.var_7a0e1aad2287457d = undefined;
      civ.var_ba34e8878354b96a = undefined;
      civ.var_9e8032338a4aca9b = undefined;
      civ.attitudechangequeued = 0;
    }
  }
}

function function_5b23c65f4d4aad2c(civilian) {
  time = gettime();
  player = getclosestplayer(civilian.origin);
  dist = distance(civilian.origin, player.origin);
  reactiondelay = randomintrange(0, int(level.var_1e6f2cd4f8761b98.glancedelay / 2));

  if(!isDefined(civilian.var_295cea0fa55f65d6)) {
    civilian.var_295cea0fa55f65d6 = spawnStruct();

    if(isai(civilian)) {
      if(civilian.attitude == "relaxed") {
        civilian.var_295cea0fa55f65d6.quickglance = time + randomintrange(reactiondelay, reactiondelay + int(dist));
        civilian.var_295cea0fa55f65d6.attitudechangetimer = civilian.var_295cea0fa55f65d6.quickglance + level.var_1e6f2cd4f8761b98.glancedelay;
      } else {
        civilian.var_295cea0fa55f65d6.attitudechangetimer = time + randomintrange(int(dist / 2), int(dist));
      }
    } else if(civilian.attitude == "relaxed") {
      civilian.var_295cea0fa55f65d6.attitudechangetimer = time + randomintrange(reactiondelay, reactiondelay + int(dist)) + level.var_1e6f2cd4f8761b98.glancedelay;
    } else {
      civilian.var_295cea0fa55f65d6.attitudechangetimer = time + randomintrange(int(dist / 2), int(dist));
    }

    return;
  }

  if(isDefined(civilian.var_295cea0fa55f65d6)) {
    if(time >= civilian.var_295cea0fa55f65d6.quickglance) {
      civilian.reactdata.isglancing = 1;

      if(isai(civilian)) {
        civilian thread civreact_glanceatentity(civilian, player, level.var_1e6f2cd4f8761b98.var_269e1092355de835, level.var_1e6f2cd4f8761b98.var_7afb195e8cac4ba7);
      }

      civilian.var_295cea0fa55f65d6.quickglance = undefined;
      return;
    }

    if(time >= civilian.var_295cea0fa55f65d6.attitudechangetimer) {
      civilian.civreacttime = time;
      civilian.var_a78eb8b4a908e645 = "scared";
      civilian.var_376f25cf853e8893 = 0;
      civilian._blackboard.var_8141bfd7b74a80f6 = player;
      civilian.reactdata.isglancing = 0;
      civilian.var_295cea0fa55f65d6 = undefined;
      civilian.attitudechangequeued = 1;
      function_618187435e31d11d(civilian, level.var_1e6f2cd4f8761b98.var_1148aa341f9ef778, "scared", 0, 0);
      function_53cab39b88be5351(player, level.civsightdata.unholsterdistance, "scared");
    }
  }
}

function function_fa3dbab2c2540443(civilian, sourceent) {
  time = gettime();
  dist = distance(civilian.origin, sourceent.origin);

  if(civilian.attitudechangequeued) {
    return;
  }

  player = getclosestplayer(civilian.origin);

  if(civilian.sightdata.sight_trace_passed && function_90d35e942dca86b1(player, civilian, level.civsightdata.gunfov, level.civsightdata.civilianfov)) {
    isaimedat = civilian.eventdistance <= level.civsightdata.aimatrange && function_5546949fa60b8acf(player, civilian, level.civsightdata.fov);

    if(isaimedat) {
      if(civilian.var_a78eb8b4a908e645 == "panicked") {
        return;
      }

      if(civilian.attitude == "cower") {
        level thread function_439c9042500af393(player);
        return;
      }

      if(civilian.attitude == "panicked") {
        if(!isDefined(civilian.cowertimer)) {
          civilian.cowertimer = time + randomintrange(int(dist), int(2 * dist));
          return;
        }

        if(time >= civilian.cowertimer) {
          civilian.civreacttime = time;
          civilian.var_a78eb8b4a908e645 = "cower";
          civilian.var_376f25cf853e8893 = 0;
          civilian.cowertimer = undefined;
          civilian._blackboard.var_8141bfd7b74a80f6 = player;
          civilian.reactdata.isglancing = 0;
          civilian.var_295cea0fa55f65d6 = undefined;
          civilian.attitudechangequeued = 1;
          level thread function_439c9042500af393(player);
          return;
        }
      } else {
        civilian.civreacttime = time + randomintrange(0, int(dist));
        civilian.var_a78eb8b4a908e645 = "panicked";
        civilian.var_376f25cf853e8893 = 0;
      }

      if(isDefined(civilian.var_7a0e1aad2287457d)) {
        civilian.var_7a0e1aad2287457d = undefined;
        civilian.var_ba34e8878354b96a = undefined;
        civilian.var_9e8032338a4aca9b = undefined;
      }

      civilian.reactdata.isglancing = 0;
      civilian.var_295cea0fa55f65d6 = undefined;
      civilian.attitudechangequeued = 1;
      function_618187435e31d11d(civilian, level.var_1e6f2cd4f8761b98.var_d732075998899aed, "scared", 0, 0);
      function_53cab39b88be5351(player, level.civsightdata.unholsterdistance, "panicked");
    } else {
      civilian.cowertimer = undefined;

      if(function_6f4691748e66d173(civilian, "scared")) {
        return;
      }

      function_5b23c65f4d4aad2c(civilian);
    }

    return;
  }

  if(civilian.reactdata.triggeredreactiontype != "relaxed" || civilian.reactdata.var_372968252c7721ef != "relaxed") {
    return;
  }

  if(function_5546949fa60b8acf(player, civilian, level.civsightdata.gunfov)) {
    return;
  }

  if(function_6f4691748e66d173(civilian, "curious")) {
    return;
  }

  multiplier = 3;
  civilianforward = anglesToForward(civilian.angles);
  civilianforward = vectorNormalize(civilianforward);
  civiliantoplayer = player.origin - civilian.origin;
  civiliantoplayer = vectorNormalize(civiliantoplayer);
  tempdelay = 1 - vectordot(civilianforward, civiliantoplayer);
  civilian.civreacttime = time + randomintrange(int(dist), int(2 * dist)) + tempdelay * multiplier * level.var_1e6f2cd4f8761b98.secsmultiplier;
  civilian.var_a78eb8b4a908e645 = "curious";
  civilian.var_376f25cf853e8893 = 0;
  civilian.reactdata.isglancing = 0;
  civilian.var_295cea0fa55f65d6 = undefined;
  civilian.attitudechangequeued = 1;
}

function function_f818ffe54656140c(civilian, var_fa442e4f494e065b) {
  if(civilian.var_cdcea9ec86fd9d84) {
    return;
  }

  if(civilian.sightdata.sight_trace_passed || civilian.sightdata.var_abfac0fefcae61c4) {
    time = gettime();
    player = getclosestplayer(civilian.origin);

    if(!isDefined(player)) {
      return;
    }

    if(!isDefined(civilian.var_bc7be003080bf0e7)) {
      civilian.var_bc7be003080bf0e7 = spawnStruct();

      if(isai(civilian)) {
        civilian.var_bc7be003080bf0e7.longerglance = time + randomintrange(500, 1000);
        civilian.var_bc7be003080bf0e7.attitudechangetimer = time + randomintrange(6000, 7000);
      } else {
        civilian.var_bc7be003080bf0e7.attitudechangetimer = time + randomintrange(1500, 3000);
      }
    } else if(isDefined(civilian.var_bc7be003080bf0e7)) {
      if(time >= civilian.var_bc7be003080bf0e7.quickglance) {
        civilian.reactdata.isglancing = 1;

        if(isai(civilian)) {
          civilian thread civreact_glanceatentity(civilian, player, level.var_1e6f2cd4f8761b98.var_269e1092355de835, level.var_1e6f2cd4f8761b98.var_5cff1a2eed9abcca);
        }

        civilian.var_bc7be003080bf0e7.quickglance = undefined;
      } else if(time >= civilian.var_bc7be003080bf0e7.longerglance) {
        civilian.reactdata.isglancing = 1;

        if(isai(civilian)) {
          civilian thread civreact_glanceatentity(civilian, player, level.var_1e6f2cd4f8761b98.var_7f3f386b6781d979, level.var_1e6f2cd4f8761b98.var_7afb195e8cac4ba7);
        }

        civilian.var_bc7be003080bf0e7.longerglance = undefined;
      } else if(time >= civilian.var_bc7be003080bf0e7.attitudechangetimer) {
        if(var_fa442e4f494e065b) {
          civilian.civreacttime = time;
          civilian.var_a78eb8b4a908e645 = "staring";
          civilian.var_376f25cf853e8893 = 0;
          civilian.attitudechangequeued = 1;
          civilian._blackboard.var_8141bfd7b74a80f6 = player;
        }

        civilian.reactdata.isglancing = 0;
        civilian.var_bc7be003080bf0e7 = undefined;

        if(var_fa442e4f494e065b) {
          function_618187435e31d11d(civilian, level.var_1e6f2cd4f8761b98.var_d0388e6bb2b8d981, "staring", 0, 1);
        }
      }
    }

    return;
  }

  if(isDefined(civilian.var_bc7be003080bf0e7)) {
    civilian.var_bc7be003080bf0e7 = undefined;
  }
}

function function_da91ba6e901b6915(civilian, sourceent) {
  civilian.sightdata.var_832db1be9e1934cf = undefined;

  if(civilian.attitude != "relaxed" || civilian.cooldownqueued) {
    return;
  }

  if(function_5546949fa60b8acf(sourceent, civilian, level.civsightdata.starefov)) {
    check = 0;

    if(!function_5546949fa60b8acf(civilian, sourceent, level.civsightdata.gunfov)) {
      if(isDefined(civilian.sightdata.var_80d8ae0f4aa5991d)) {
        return;
      }

      if(!isDefined(civilian.sightdata.var_abfac0fefcae61c4)) {
        civilian.sightdata.var_abfac0fefcae61c4 = 0;
      }

      level.civsightdata.var_2b460e353a55c70b = utility::queue_enqueue(level.civsightdata.var_2b460e353a55c70b, civilian);
      civilian.sightdata.var_80d8ae0f4aa5991d = 1;
      return;
    }

    civilian.sightdata.sight_trace_passed = function_d8b548f38e802e2d(civilian, sourceent);
    function_f818ffe54656140c(civilian, 1);
  }
}

function function_811af41d466e350d(civilian, sourceent) {
  civilian.sightdata.var_832db1be9e1934cf = undefined;
  civilian.sightdata.sight_trace_passed = function_d8b548f38e802e2d(civilian, sourceent);
  function_fa3dbab2c2540443(civilian, sourceent);
}

function function_6141ae9a9edd6be9(civilian) {
  time = gettime();
  player = getclosestplayer(civilian.origin);

  if(!isDefined(player)) {
    return;
  }

  dist = distance(civilian.origin, player.origin);
  heightdist = abs(civilian.origin[2] - player.origin[2]);

  if(heightdist > level.civreactdata.var_4f71203a18caa3c) {
    return;
  }

  reactiontimedelay = civilian.reactdata.triggeredtime;

  if(!isDefined(civilian.triggeredtimers)) {
    civilian.triggeredtimers = spawnStruct();

    if(isai(civilian)) {
      if(civilian.attitude == "relaxed") {
        civilian.triggeredtimers.quickglance = time + reactiontimedelay;
        civilian.triggeredtimers.attitudechangetimer = civilian.triggeredtimers.quickglance + reactiontimedelay;
      } else {
        civilian.triggeredtimers.attitudechangetimer = time + randomintrange(int(dist / 2), int(dist));
      }
    } else if(civilian.attitude == "relaxed") {
      civilian.triggeredtimers.attitudechangetimer = time + randomintrange(reactiontimedelay, reactiontimedelay + int(dist)) + level.var_1e6f2cd4f8761b98.var_b730f2f4f75bf462;
    } else {
      civilian.triggeredtimers.attitudechangetimer = time + randomintrange(int(dist / 2), int(dist));
    }

    return;
  }

  if(isDefined(civilian.triggeredtimers.quickglance)) {
    if(time >= civilian.triggeredtimers.quickglance) {
      civilian.reactdata.isglancing = 1;

      if(isai(civilian)) {
        civilian thread civreact_glanceatentity(civilian, player, level.var_1e6f2cd4f8761b98.var_269e1092355de835, 0.2);
      }

      civilian.triggeredtimers.quickglance = undefined;
    }

    return;
  }

  if(isDefined(civilian.triggeredtimers.attitudechangetimer)) {
    if(time >= civilian.triggeredtimers.attitudechangetimer) {
      civilian.civreacttime = time;
      civilian.var_a78eb8b4a908e645 = civilian.reactdata.triggeredreactiontype;
      civilian.var_376f25cf853e8893 = 0;
      civilian._blackboard.var_8141bfd7b74a80f6 = player;
      civilian.triggeredtimers = undefined;
      civilian.attitudechangequeued = 1;
      civilian.reactdata.triggeredreactiontype = "relaxed";
    }

    return;
  }

  civilian.triggeredtimers = undefined;
  civilian.reactdata.triggeredreactiontype = "relaxed";
}

function function_8fc79f736d301a3(civilian) {
  time = gettime();
  player = getclosestplayer(civilian.origin);

  if(!isDefined(player)) {
    return;
  }

  dist = distance(civilian.origin, player.origin);
  heightdist = abs(civilian.origin[2] - player.origin[2]);

  if(heightdist > level.civreactdata.var_4f71203a18caa3c) {
    return;
  }

  if(!isDefined(civilian.var_192bd8fed5038d7a)) {
    civilian.var_192bd8fed5038d7a = spawnStruct();

    if(isai(civilian)) {
      if(civilian.attitude == "relaxed") {
        civilian.var_192bd8fed5038d7a.quickglance = time + randomintrange(level.var_1e6f2cd4f8761b98.glancedelay, level.var_1e6f2cd4f8761b98.glancedelay + int(dist));
        civilian.var_192bd8fed5038d7a.attitudechangetimer = civilian.var_192bd8fed5038d7a.quickglance + level.var_1e6f2cd4f8761b98.glancedelay + civilian.reactdata.var_31f78bb756f22d;
      } else {
        civilian.var_192bd8fed5038d7a.attitudechangetimer = time + civilian.reactdata.var_31f78bb756f22d;
      }
    } else if(civilian.attitude == "relaxed") {
      civilian.var_192bd8fed5038d7a.attitudechangetimer = time + randomintrange(level.var_1e6f2cd4f8761b98.glancedelay, level.var_1e6f2cd4f8761b98.glancedelay + int(dist)) + level.var_1e6f2cd4f8761b98.glancedelay + civilian.reactdata.var_31f78bb756f22d;
    } else {
      civilian.var_192bd8fed5038d7a.attitudechangetimer = time + civilian.reactdata.var_31f78bb756f22d;
    }

    return;
  }

  if(isDefined(civilian.var_192bd8fed5038d7a)) {
    if(isDefined(civilian.var_192bd8fed5038d7a.quickglance)) {
      if(time >= civilian.var_192bd8fed5038d7a.quickglance) {
        civilian.reactdata.isglancing = 1;

        if(isai(civilian)) {
          civilian thread civreact_glanceatentity(civilian, player, level.var_1e6f2cd4f8761b98.var_269e1092355de835, level.var_1e6f2cd4f8761b98.var_7afb195e8cac4ba7);
        }

        civilian.var_192bd8fed5038d7a.quickglance = undefined;
      }

      return;
    }

    if(isDefined(civilian.var_192bd8fed5038d7a.attitudechangetimer)) {
      if(time >= civilian.var_192bd8fed5038d7a.attitudechangetimer) {
        civilian.civreacttime = time;
        civilian.var_a78eb8b4a908e645 = civilian.reactdata.var_372968252c7721ef;
        civilian.var_376f25cf853e8893 = 0;
        civilian._blackboard.var_8141bfd7b74a80f6 = player;
        civilian.var_192bd8fed5038d7a = undefined;
        civilian.attitudechangequeued = 1;
        civilian.reactdata.var_372968252c7721ef = "relaxed";
      }

      return;
    }

    civilian.var_192bd8fed5038d7a = undefined;
    civilian.reactdata.var_372968252c7721ef = "relaxed";
  }
}

function function_642470ce88c23636(civilian) {
  civilian.var_a78eb8b4a908e645 = undefined;
  civilian.civreacttime = undefined;
  civilian.var_376f25cf853e8893 = undefined;
  civilian.var_7a0e1aad2287457d = undefined;
  civilian.var_ba34e8878354b96a = undefined;
  civilian.var_9e8032338a4aca9b = undefined;
  civilian.civreacttime = gettime() + function_679a1004a1396e34("medium");
  civilian.var_a78eb8b4a908e645 = "panicked";
  civilian.var_376f25cf853e8893 = 0;
  civilian.attitudechangequeued = 1;
  civilian.var_295cea0fa55f65d6 = undefined;
  civilian.var_192bd8fed5038d7a = undefined;
  civilian.triggeredtimers = undefined;
  function_a4a7f4c58747eec6();
}

function function_8d0d529030536954() {
  self endon(#"death");
  level endon(#"hash_8336820b1596f990");
  self.reactdata.capreset = 1;

  if(self codemoverequested()) {
    self waittill(#"goal");
  }

  if(!(self isinscriptedstate() || asm_bb::bb_isanimScripted()) && isDefined(self.prevasmname) && isDefined(self.var_4e48f5af6ec54dcc)) {
    cap::cap_start(self.prevasmname, self.var_4e48f5af6ec54dcc);
  } else {
    self.prevasmname = undefined;
    self.var_4e48f5af6ec54dcc = undefined;
    self.var_a5dad66ec6d71cfa = 0;
  }

  self.reactdata.capreset = 0;
}

function function_5322bfa8148da4f4() {
  self.reactdata.forcerunactive = 1;
  function_d4fd8434c8bd5ab5(self);
  self.goalradius = 120;
  self.patrol_stop = 0;
  self.disableexits = 0;
  self._blackboard.blockcower = 1;
  self.doavoidanceblocking = 0;
  self.dosharpturnspeedscaling = 0;
  exitspeed = randomintrange(180, 220);
  utility::set_movement_speed(exitspeed);
  self.exitspeedtarget = exitspeed;
  wait randomfloatrange(0.05, 2);
}

function function_c81a9972af95b3cd(path) {
  newnode = path;
  patharray = [];

  while(true) {
    patharray[patharray.size] = newnode;

    if(isDefined(newnode.target)) {
      nodes = utility::getStructArray(newnode.target, "targetname");
      newnode = nodes.size == 1 ? nodes[0] : utility::array_random(nodes);
      continue;
    }

    break;
  }

  return patharray;
}

function function_a2fde0c0fb103c20() {
  self waittill(#"cap_exit_completed");

  if(level.arcchange) {
    self setoverridearchetype("default", "civilian_1");
    level.arcchange = 0;
    return;
  }

  level.arcchange = 1;
}

function function_2b7d52db5e4698f9(path, patharray) {
  percentage = 0;

  foreach(node in patharray) {
    dist = 40;

    if(isDefined(node.radius)) {
      dist = node.radius;
    }

    pointa = node.origin + anglestoleft(node.angles) * dist;
    pointb = node.origin + anglestoright(node.angles) * dist;

    if(node == path) {
      origin = pointonsegmentnearesttopoint(pointa, pointb, self.origin);
      origin = self getclosestreachablepointonnavmesh(origin);
      fulllength = length(pointa - pointb);
      originlength = length(pointa - origin);
      percentage = originlength / fulllength;
    } else {
      percdist = dist * 2 * percentage;
      origin = pointa + anglestoright(node.angles) * percdist;
      origin = self getclosestreachablepointonnavmesh(origin);
    }

    if(getdvarint(@ "hash_4323dba64c360cf0") == 1) {
      thread function_c58732ccaa03981c(pointa, pointb, origin);
    }

    self.last_set_goalnode = undefined;
    self.last_set_goalpos = origin;
    self.last_set_goalent = undefined;
    self setgoalpos(origin);

    if(getdvarint(@ "hash_126bbee19522aa10") == 1) {
      thread function_a2fde0c0fb103c20();
    }

    self waittill(#"goal");

    self notify(#"hash_16b40bb9cbf831f3");
  }
}

function function_1220c31f96d6111c(sorted, isgunshot, var_9c88d947f78eed87) {
  player = getclosestplayer(self.origin);

  if(!isDefined(player)) {
    return;
  }

  left = anglestoleft(player.angles);
  forward = anglesToForward(player.angles);
  var_29bb33e00c90bd48 = self.origin - player.origin;
  var_6557fb79453e727e = vectordot(left, var_29bb33e00c90bd48);
  var_3f03889cb70ee0a4 = vectordot(var_29bb33e00c90bd48, forward) >= 0;
  camerafov = 0.65;
  frontfov = 0.1;
  path = undefined;

  foreach(node in sorted) {
    if(var_9c88d947f78eed87 && isDefined(node.script_parameters) && node.script_parameters != "middle") {
      continue;
    }

    var_1ba279b7a3f5ad7e = vectorNormalize(node.origin - player.origin);
    var_bf75136d6e825898 = vectordot(left, var_1ba279b7a3f5ad7e);
    dot = vectordot(var_1ba279b7a3f5ad7e, forward);

    if(isgunshot) {
      pathcheck = var_3f03889cb70ee0a4 && dot > frontfov || !var_3f03889cb70ee0a4 && dot < -1 * frontfov;

      if(!pathcheck) {
        continue;
      }

      civforward = anglesToForward(self.angles);
      var_5fc16ac7db24b4f5 = vectorNormalize(node.origin - self.origin);

      if(vectordot(civforward, var_5fc16ac7db24b4f5) > -0.25) {
        continue;
      }
    } else {
      pathcheck1 = dot < camerafov;
      pathcheck2 = dot > frontfov;

      if(var_6557fb79453e727e * var_bf75136d6e825898 < 0 || !(pathcheck1 && pathcheck2)) {
        continue;
      }
    }

    nodetoplayer = vectorNormalize(player.origin - node.origin);
    nodeforward = anglesToForward(node.angles);
    nodedot = vectordot(nodetoplayer, nodeforward);

    if(nodedot > 0) {
      continue;
    }

    if(distance(node.origin, player.origin) < distance(self.origin, player.origin)) {
      continue;
    }

    dist = distancesquared(player.origin, node.origin);

    if(dist <= level.squarednum["player"]) {
      continue;
    }

    if(getdvarint(@ "hash_4323dba64c360cf0") == 1) {
      thread function_c761b5b24d78bcc2(dot, node);
    }

    path = node;
    break;
  }

  return path;
}

function function_e728e89ef5f5341f(isgunshot) {
  if(self.reactdata.forcerunactive) {
    return;
  }

  path = undefined;
  paths = utility::getStructArray("panicked_path", "script_noteworthy");

  if(!isDefined(paths)) {
    return;
  }

  var_9c88d947f78eed87 = 0;

  if(isgunshot && randomint(10) <= 8) {
    var_9c88d947f78eed87 = 1;
  }

  sorted = sortbydistance(paths, self.origin);
  path = function_1220c31f96d6111c(sorted, isgunshot, var_9c88d947f78eed87);
  return path;
}

function civreact_forcerun(path) {
  if(!isDefined(path) || isDefined(self.reactdata.forcerunbypass) || !isai(self)) {
    return;
  }

  function_5322bfa8148da4f4();
  patharray = function_c81a9972af95b3cd(path);
  function_2b7d52db5e4698f9(path, patharray);
  self delete();
}

function function_f0277c00364bac93() {
  level endon(#"hash_8336820b1596f990");
  self endon(#"hash_63ad17a1900508bc");

  while(true) {
    self waittill(#"bulletwhizby", shooter, whizbydist);
    civindex = function_f02c63b99c9614c9(level.civreactdata.civs, self);

    if(gettime() < level.civreactdata.bulletwhizbytimers[civindex]) {
      level.civreactdata.bulletwhizbytimers[civindex] = gettime() + level.civreactdata.bulletwhizbycooldown;
      continue;
    }

    level.civreactdata.bulletwhizbytimers[civindex] = gettime() + level.civreactdata.bulletwhizbycooldown;
    level.civreactdata.bulletwhizbyoccurred[civindex] = 1;
  }
}

function function_86f2d93939571e24() {
  level endon(#"hash_8336820b1596f990");
  self endon(#"hash_63ad17a1900508bc");
  self endon(#"death");

  while(true) {
    level waittill(#"civ_death", civ);

    if(isDefined(civ)) {
      if(distance(self.origin, civ.origin) < level.civreactdata.var_4648ace86760f803) {
        function_458d1b8439c74520();
        return;
      }
    }
  }
}

function function_458d1b8439c74520() {
  self.reactdata.var_ebe365d66ab22d01 = 1;
  self.attitude = "panicked";
  runpath = function_e728e89ef5f5341f(1);
  civreact_run(runpath);
}

function function_b8ce3d572f82dc94() {
  level endon(#"hash_8336820b1596f990");
  self endon(#"hash_63ad17a1900508bc");
  self waittill(#"death");
  level notify(#"civ_death", self);
}

function function_c761b5b24d78bcc2(dot, path) {
  self endon(#"death");

  while(true) {
    line(self.origin, path.origin, (1, 1, 1), 1, 0, 1);
    print3d(path.origin + (0, 0, 5), dot, (1, 1, 1), 1, 1, 0, 1);
    waitframe();
  }
}

function function_c58732ccaa03981c(pointa, pointb, origin) {
  self endon(#"death");
  self endon(#"hash_16b40bb9cbf831f3");

  while(true) {
    line(pointa, pointb, (1, 1, 1), 1, 0, 1);
    line(self.origin, origin, (0, 1, 0), 1, 0, 1);
    sphere(origin, 10, (1, 0, 0), 0, 1);
    waitframe();
  }
}

function function_439c9042500af393(sourceent) {
  if(isDefined(level.civreactdata.forcerun)) {
    return;
  }

  level.civreactdata.forcerun = 1;
  time = gettime();
  maxnumcivilian = randomint(2);

  for(civindex = 0; civindex < level.civreactdata.civs.size; civindex++) {
    civ = level.civreactdata.civs[civindex];

    if(!isai(civ)) {
      continue;
    }

    if(civ.reactdata.runawaycooldown > 0) {
      continue;
    }

    dist = distance(sourceent.origin, civ.origin);

    if(dist > level.var_1e6f2cd4f8761b98.mediumdistance) {
      continue;
    }

    if(level.civreactdata.attitudepriority[civ.attitude] < level.civreactdata.attitudepriority["scared"] || function_6f4691748e66d173(civ, "cower")) {
      continue;
    }

    if(function_5546949fa60b8acf(sourceent, civ, level.civsightdata.runfov)) {
      continue;
    }

    isinfront = function_5546949fa60b8acf(sourceent, civ, 0.7);

    if(!isinfront) {
      continue;
    }

    civ.reactdata.runawaycooldown = time + level.civreactdata.runawaycooldown;

    if(maxnumcivilian > 1) {
      continue;
    }

    multiplier = dist / level.var_1e6f2cd4f8761b98.mediumdistance;
    rand = (randomint(10) + 1) * multiplier;

    if(rand <= 0.2 && randomint(5) <= 3) {
      continue;
    }

    runpath = civ function_e728e89ef5f5341f(0);
    civreact_run(runpath);
    maxnumcivilian++;
    civ.reactdata.isglancing = 0;
    civ.var_295cea0fa55f65d6 = undefined;
    civ.attitudechangequeued = 0;
    function_a4a7f4c58747eec6();
  }

  level.civreactdata.forcerun = undefined;
}

function function_5f110ea884c38e80(event) {
  eventdistance = distance(self.origin, event.position);
  runpath = function_e728e89ef5f5341f(1);
  runcheck = getdvarint(@ "hash_18f4855098e19194") == 1 && isai(self) && eventdistance >= 800;
  runcheck2 = getdvarint(@ "hash_18f4855098e19194") == 1 && isai(self) && !function_6f4691748e66d173(self, "cower") && self.reactdata.runawaycooldown <= 0;
  var_530fc8da0023b2c8 = function_5546949fa60b8acf(event.originator, self, level.civsightdata.runfov);
  self.fleefromorigin = event.originator.origin;
  self.reactent = event.originator;
  var_79808faab747bba4 = getdvarint(@ "hash_e605a179ccf872", 500);
  var_700fceed5b9cada6 = getdvarint(@ "hash_79ead190d52f34da", 1000);
  var_f8d939c723a1bf8f = getdvarint(@ "hash_13259e908967df41", 4000);

  if(eventdistance <= var_79808faab747bba4) {
    if(runcheck2 && var_530fc8da0023b2c8 && randomint(10) <= 7) {
      civreact_run(runpath);
    } else if(self.attitude == "cower") {
      if(randomint(10) <= 3) {
        self.var_a78eb8b4a908e645 = "cower";
      }
    } else if(self.attitude != "panicked" && self.attitude != "scared") {
      randattitude = randomint(10);

      if(randattitude <= 2) {
        self.var_a78eb8b4a908e645 = "scared";
      } else if(runcheck && randattitude == 4) {
        civreact_run(runpath);
      } else {
        self.var_a78eb8b4a908e645 = "panicked";
      }
    } else if(self.attitude != "panicked") {
      if(runcheck && randomint(4) == 0) {
        civreact_run(runpath);
      } else {
        self.var_a78eb8b4a908e645 = "panicked";
      }
    } else {
      randattitude = randomint(3);

      if(var_530fc8da0023b2c8 || randattitude == 0) {
        self.var_a78eb8b4a908e645 = "cower";
      } else {
        self.var_a78eb8b4a908e645 = "panicked";
      }
    }

    self.civreacttime = gettime() + randomintrange(0, int(max(eventdistance / 2, 1)));
  } else if(eventdistance <= var_700fceed5b9cada6) {
    if(runcheck2 && var_530fc8da0023b2c8 && randomint(10) <= 6) {
      civreact_run(runpath);
    } else if(self.attitude == "cower") {
      if(randomint(10) <= 3) {
        self.var_a78eb8b4a908e645 = "cower";
      }
    } else if(self.attitude == "panicked") {
      randattitude = randomint(3);

      if(var_530fc8da0023b2c8 || randattitude == 0) {
        self.var_a78eb8b4a908e645 = "cower";
      } else {
        self.var_a78eb8b4a908e645 = "panicked";
      }
    } else if(self.attitude != "scared") {
      randattitude = randomint(10);

      if(randattitude <= 3) {
        self.var_a78eb8b4a908e645 = "scared";
      } else if(runcheck && randattitude <= 6) {
        civreact_run(runpath);
      } else {
        self.var_a78eb8b4a908e645 = "panicked";
      }
    } else if(runcheck && randomint(4) <= 1) {
      civreact_run(runpath);
    } else {
      self.var_a78eb8b4a908e645 = "panicked";
    }

    self.civreacttime = gettime() + randomintrange(0, int(max(eventdistance / 2, 1)));
  } else if(eventdistance < var_f8d939c723a1bf8f) {
    if(runcheck2 && var_530fc8da0023b2c8 && randomint(10) <= 3) {
      civreact_run(runpath);
    } else if(self.attitude == "cower") {
      if(randomint(10) <= 3) {
        self.var_a78eb8b4a908e645 = "cower";
      }
    } else if(self.attitude == "panicked") {
      randattitude = randomint(3);

      if(var_530fc8da0023b2c8 || randattitude == 0) {
        self.var_a78eb8b4a908e645 = "cower";
      } else {
        self.var_a78eb8b4a908e645 = "panicked";
      }
    } else if(self.attitude == "scared") {
      if(runcheck && randomint(4) <= 2) {
        civreact_run(runpath);
      } else {
        self.var_a78eb8b4a908e645 = "panicked";
      }
    } else if(self.attitude != "curious") {
      randattitude = randomint(10);

      if(randattitude <= 1) {
        self.var_a78eb8b4a908e645 = "curious";
      } else if(randattitude <= 2) {
        self.var_a78eb8b4a908e645 = "scared";
      } else if(runcheck && randattitude <= 8) {
        civreact_run(runpath);
      } else {
        self.var_a78eb8b4a908e645 = "panicked";
      }
    } else {
      self.var_a78eb8b4a908e645 = "scared";
    }

    self.civreacttime = gettime() + 500 + randomintrange(int(eventdistance / 2), int(max(eventdistance, 1)));
  }

  if(isDefined(self.var_a78eb8b4a908e645)) {
    self.reactdata.runawaycooldown = level.civreactdata.runawaycooldown;
    self.attitudechangequeued = 1;
    self.var_295cea0fa55f65d6 = undefined;
    self.var_192bd8fed5038d7a = undefined;
    self.triggeredtimers = undefined;
    self.reactdata.triggeredreactiontype = "relaxed";
    self.reactdata.var_372968252c7721ef = "relaxed";
    self._blackboard.var_8141bfd7b74a80f6 = event.originator;
    function_a4a7f4c58747eec6();
  }
}

function function_4a15bc64a2e37cb3(event) {
  eventdistance = distance(event.position, self.origin);
  heightdist = abs(self.origin[2] - event.position[2]);

  if(heightdist > level.civreactdata.var_4f71203a18caa3c) {
    return;
  }

  var_553544bc159eae96 = geteventdefaultdistance("silenced_shot", self);

  if(function_90d35e942dca86b1(self, event.originator, level.civsightdata.civilianfov, level.civsightdata.civilianfov)) {
    if(isDefined(level.stealth)) {
      var_553544bc159eae96 = getstealtheventrange("spotted", "silenced_shot");
    }

    attitudechange = "panicked";
  } else {
    if(isDefined(level.stealth)) {
      var_553544bc159eae96 = getstealtheventrange("hidden", "silenced_shot");
    }

    attitudechange = "curious";
  }

  if(eventdistance <= var_553544bc159eae96) {
    if(function_6f4691748e66d173(self, attitudechange)) {
      return;
    }

    self.civreacttime = gettime() + function_679a1004a1396e34("medium");
    self.var_a78eb8b4a908e645 = attitudechange;
    self.var_376f25cf853e8893 = 0;
    self.reactdata.isglancing = 0;
    self.var_295cea0fa55f65d6 = undefined;
    self.attitudechangequeued = 1;
    self._blackboard.var_8141bfd7b74a80f6 = event.originator;
  }
}

function function_29a829cc9ca08d6e(event) {
  eventdistance = distance(event.position, self.origin);

  if(function_5546949fa60b8acf(event.originator, self, level.civsightdata.starefov)) {
    if(eventdistance <= 50) {
      self.reactdata.waspunched = 1;
      self._blackboard.var_8141bfd7b74a80f6 = event.originator;
    }
  }
}

function function_58d1411304b4e71e(asmname, statename, tostatename, params) {
  return istrue(self.reactdata.waspunched);
}

function function_447ade496a40a005() {
  if(isDefined(self.reactdata.waspunched)) {
    self.reactdata.waspunched = 0;
  }
}

function function_c48f7e4a734c9562(event) {
  eventdistance = distance(event.position, self.origin);
  heightdist = abs(self.origin[2] - event.position[2]);

  if(heightdist > level.civreactdata.var_4f71203a18caa3c) {
    return;
  }

  target = spawnStruct();
  target.origin = event.position;

  if(event.stuckto == self) {
    self.civreacttime = gettime() + function_679a1004a1396e34("small");
    self.var_a78eb8b4a908e645 = "angered";
    return;
  }

  if(eventdistance <= 500) {
    self.civreacttime = gettime() + function_679a1004a1396e34("small");
    self.var_a78eb8b4a908e645 = "curious";
    self._blackboard.var_8141bfd7b74a80f6 = target;
    self.var_a42a3f28f6b212da = event.originator;
    self.var_9dab343794f778a7 = gettime() + function_679a1004a1396e34("medium");
    return;
  }

  if(eventdistance <= 1000 && randomint(3) == 1) {
    self.civreacttime = gettime() + function_679a1004a1396e34("small");
    self.var_a78eb8b4a908e645 = "curious";
  }
}

function function_f01fc66710b46847() {
  runpath = function_e728e89ef5f5341f(1);
  runcheck = getdvarint(@ "hash_18f4855098e19194") == 1 && isai(self) && self.reactdata.runawaycooldown <= 0;

  if(self.attitude == "cower") {
    if(runcheck && randomint(10) <= 3) {
      civreact_run(runpath);
    } else {
      self.var_a78eb8b4a908e645 = "cower";
    }
  } else if(self.attitude == "panicked" || self.attitude == "scared") {
    if(randomint(10) <= 7) {
      self.var_a78eb8b4a908e645 = "cower";
    } else if(runcheck) {
      civreact_run(runpath);
    }
  } else if(randomint(3) == 0) {
    self.var_a78eb8b4a908e645 = "cower";
  } else {
    self.var_a78eb8b4a908e645 = "panicked";
  }

  self.civreacttime = gettime() + function_679a1004a1396e34("small");

  if(isDefined(self.var_a78eb8b4a908e645)) {
    self.reactdata.runawaycooldown = level.civreactdata.runawaycooldown;
    self.attitudechangequeued = 1;
    self.var_295cea0fa55f65d6 = undefined;
    self.var_192bd8fed5038d7a = undefined;
    self.triggeredtimers = undefined;
    self.reactdata.triggeredreactiontype = "relaxed";
    self.reactdata.var_372968252c7721ef = "relaxed";
    function_a4a7f4c58747eec6();
  }
}

function function_5d409d4e4efb4b8f(event) {
  function_f898128922469e7d();
  checkdistance = level.civsightdata.staredistance;

  if(level.civreactdata.wasgunshot && !level.civreactdata.var_1ea6f6661155d38a) {
    return;
  }

  if(level.civreactdata.var_1ea6f6661155d38a) {
    checkdistance = self.civsightdata.unholsterdistance;
  }

  for(civindex = 0; civindex < level.civreactdata.civs.size; civindex++) {
    civ = level.civreactdata.civs[civindex];

    if(!level.civreactdata.var_1ea6f6661155d38a && isDefined(civ.attitudechangequeued) && civ.attitudechangequeued) {
      continue;
    }

    if(!(isDefined(event.position) && isDefined(event.originator))) {
      player = getclosestplayer(civ.origin);

      if(!isDefined(player)) {
        return;
      }

      event.position = player.origin;
      event.originator = player;
    }

    eventdistance = distance(civ.origin, event.position);

    if(eventdistance <= checkdistance) {
      civ.eventdistance = eventdistance;
      civ.fleefromorigin = event.position;
      civ.reactent = event.originator;

      if(civ.sightdata.var_832db1be9e1934cf) {
        continue;
      }

      if(!isDefined(civ.sightdata.sight_trace_passed)) {
        civ.sightdata.sight_trace_passed = 0;
      }

      level.civsightdata.sight_trace_queue = utility::queue_enqueue(level.civsightdata.sight_trace_queue, civ);
      civ.sightdata.var_832db1be9e1934cf = 1;
      continue;
    }

    civ.reactdata.isglancing = 0;
    civ.var_bc7be003080bf0e7 = undefined;
    civ.var_295cea0fa55f65d6 = undefined;
  }
}

function function_dcbefe4737d927a8(civilian) {
  if(civilian.attitudechangequeued || civilian.cooldownqueued) {
    return;
  }

  if(civilian.attitude == "relaxed") {
    return;
  }

  player = civilian.reactent;

  if(!isDefined(player)) {
    player = getclosestplayer(civilian.origin);
  }

  if(!isDefined(player)) {
    return;
  }

  var_a9db72d38afbddc8 = distancesquared(civilian.origin, player.origin);
  enemyinrange = 1;
  heightdelta = abs(civilian.origin[2] - player.origin[2]);

  if(heightdelta > 72) {
    enemyinrange = 0;
  }

  cooldowndistance = level.var_1e6f2cd4f8761b98.smalldistance;
  cooldowntime = level.var_1e6f2cd4f8761b98.largecooldown;
  newattitude = "relaxed";

  if(civilian.attitude == "panicked" || civilian.attitude == "cower") {
    cooldowntime = level.var_1e6f2cd4f8761b98.mediumcooldown;
    cooldowndistance = level.var_1e6f2cd4f8761b98.mediumdistance;
    newattitude = "scared";
  } else if(civilian.attitude == "scared") {
    cooldowntime = level.var_1e6f2cd4f8761b98.mediumcooldown;
    cooldowndistance = level.var_1e6f2cd4f8761b98.mediumdistance;
    newattitude = "curious";
  } else if(civilian.attitude == "angered") {
    cooldowntime = level.var_1e6f2cd4f8761b98.mediumcooldown;
    cooldowndistance = level.var_1e6f2cd4f8761b98.mediumdistance;
    newattitude = "relaxed";
  } else {
    cooldowntime = level.var_1e6f2cd4f8761b98.smallcooldown;
    newattitude = "relaxed";
  }

  if(enemyinrange && !level.civreactdata.forcecooldown) {
    if(var_a9db72d38afbddc8 < cooldowndistance * cooldowndistance) {
      return;
    }
  }

  if(level.civreactdata.forcecooldown) {
    cooldowndistance = 0;
    level.civreactdata.forcecooldown = 0;
  }

  civilian.cooldownqueued = 1;
  civilian.civreacttime = gettime() + cooldowntime * level.var_1e6f2cd4f8761b98.secsmultiplier + function_679a1004a1396e34("extra_large");
  civilian.var_a78eb8b4a908e645 = newattitude;
  civilian.var_376f25cf853e8893 = 1;
  civilian._blackboard.var_8141bfd7b74a80f6 = undefined;
}

function function_fd063b0a7afad6c8(eventname, originator, origin, radius) {
  entarray = getentarrayinradius("civ_cap", #target, origin, radius);

  for(capindex = 0; capindex < entarray.size; capindex++) {
    entarray[capindex] notify(#"cap_event", eventname, originator);
  }
}

function function_dda978395afc2f92(grenade, objweapon) {
  grenade waittill(#"missile_stuck", stuckto, null, null, null, position, hitnormal);
  eventname = "grenade";

  if(objweapon.basename == "bottle") {
    eventname = "bottleThrow";
  }

  function_a74bf203e97094a6(eventname, "civilian", level.player, position, objweapon, stuckto);
}

function function_f14c2ef843a49fad(offhand) {
  level endon(#"hash_8336820b1596f990");

  while(true) {
    self waittill(#"grenade_fire", grenade, objweapon);
    thread function_dda978395afc2f92(grenade, objweapon);
    waitframe();
  }
}

function function_f4015c4ce0334c57() {
  level endon(#"hash_8336820b1596f990");

  if(!utility::flag_exist("weapon_unholstered")) {
    return;
  }

  while(true) {
    while(!utility::flag("weapon_unholstered")) {
      waitframe();
    }

    if(!level.civreactdata.var_1ea6f6661155d38a) {
      level.civreactdata.var_1ea6f6661155d38a = 1;
      function_a4a7f4c58747eec6();
      function_a74bf203e97094a6("lookAt", "level");
    }

    while(utility::flag("weapon_unholstered")) {
      waitframe();
    }

    if(level.civreactdata.var_1ea6f6661155d38a) {
      level.civreactdata.var_1ea6f6661155d38a = 0;
      function_a4a7f4c58747eec6();
      function_a74bf203e97094a6("lookAt", "level");
    }

    waitframe();
  }
}

function function_c1c1f23e16126307() {
  level endon(#"hash_8336820b1596f990");

  while(true) {
    self waittill(#"weapon_fired", objweapon);
    bissilenced = objweapon issilenced();

    if(gettime() < level.civreactdata.gunshottimer) {
      level.civreactdata.gunshottimer = gettime() + level.civreactdata.gunshotcooldown;
      continue;
    }

    if(bissilenced) {
      function_a74bf203e97094a6("silenced_shot", "civilian", self, self.origin);
    } else {
      function_a74bf203e97094a6("gunshot", "civilian", self, self.origin);
      level.civreactdata.wasgunshot = 1;
    }

    level.civreactdata.gunshottimer = gettime() + level.civreactdata.gunshotcooldown;
  }
}

function function_453b16606f17eef() {
  level endon(#"hash_8336820b1596f990");

  while(true) {
    while(self meleeButtonPressed()) {
      waitframe();
    }

    self waittill(#"melee");

    if(gettime() < level.civreactdata.meleetimer) {
      level.civreactdata.meleetimer = gettime() + level.civreactdata.meleecooldown;
      continue;
    }

    function_a74bf203e97094a6("melee", "civilian", self, self.origin);
    level.civreactdata.meleetimer = gettime() + level.civreactdata.meleecooldown;
  }
}

function function_b647d1d55934a24d() {
  if(utility::issp()) {
    while(!isDefined(level.player)) {
      waitframe();
    }
  }

  if(isDefined(level.players)) {
    foreach(player in level.players) {
      player thread function_f14c2ef843a49fad();
      player thread function_c1c1f23e16126307();
      player thread function_453b16606f17eef();
    }

    return;
  }

  level.player thread function_f14c2ef843a49fad();
  level.player thread function_c1c1f23e16126307();
  level.player thread function_f4015c4ce0334c57();
  level.player thread function_453b16606f17eef();
}

function function_60c590615bb5fc80(civindex) {
  civ = level.civreactdata.civs[civindex];
  level.civreactdata.bulletwhizbytimers[civindex] = 0;
  level.civreactdata.bulletwhizbyoccurred[civindex] = 0;
  civ thread function_f0277c00364bac93();
}

function function_6a392d4a0dd1f50f(attitude, time, override, var_7db8cea9573820a0, followuptime) {
  if(isDefined(self.capgroup)) {
    group = level.capgroups[self.capgroup];

    foreach(ent in group) {
      ent function_8efab7549792a166(attitude, time, override, var_7db8cea9573820a0, followuptime);
    }

    return;
  }

  function_8efab7549792a166(attitude, time, override, var_7db8cea9573820a0, followuptime);
}

function function_8efab7549792a166(attitude, time, override, var_7db8cea9573820a0, followuptime) {
  self.civreacttime = time;
  self.var_a78eb8b4a908e645 = attitude;
  self.var_376f25cf853e8893 = override;

  if(var_7db8cea9573820a0 != attitude) {
    self.var_7a0e1aad2287457d = var_7db8cea9573820a0;
    self.var_ba34e8878354b96a = followuptime;
  }
}

function function_b78586966af25249() {
  function_53d3c1f97a824955();
  function_f898128922469e7d();
  level thread function_73dc89472766e93e();
  function_b647d1d55934a24d();
  function_a74bf203e97094a6("lookAt", "level");

  level thread function_6fe2915aa090802e();
}

function function_73dc89472766e93e() {
  level endon(#"hash_8336820b1596f990");
  eventhandlers = [];
  eventhandlers["gunshot"] = &function_5f110ea884c38e80;
  eventhandlers["silenced_shot"] = &function_4a15bc64a2e37cb3;
  eventhandlers["melee"] = &function_29a829cc9ca08d6e;
  eventhandlers["bottleThrow"] = &function_c48f7e4a734c9562;
  eventhandlers["lookAt"] = &function_5d409d4e4efb4b8f;

  while(true) {
    assert(level.civreactdata.events.array.size <= 5);
    eventhandler = undefined;
    event = undefined;
    time = gettime();
    level.civreactdata.civs = function_5713d46873b29625(level.civreactdata.civs);

    if(level.civreactdata.events.array.size > 0) {
      event = utility::queue_peek(level.civreactdata.events);
      eventhandler = eventhandlers[event.type];

      if(event.entitytype == "level") {
        level[[eventhandler]](event);
        eventhandler = undefined;
      }

      level.civreactdata.events = utility::function_6aa5e41ca11dd304(level.civreactdata.events);
    } else if(!isDefined(level.civsightdata.sight_trace_queue) || utility::queue_isempty(level.civsightdata.sight_trace_queue)) {
      function_a74bf203e97094a6("lookAt", "level");
    }

    for(civindex = 0; civindex < level.civreactdata.civs.size; civindex++) {
      civ = level.civreactdata.civs[civindex];

      if(!isDefined(civ)) {
        continue;
      }

      capanimset = self findoverridearchetype("animscript");

      if(isDefined(civ.var_4e48f5af6ec54dcc) && civ.var_4e48f5af6ec54dcc != capanimset && !civ.reactdata.capreset) {
        if(civ.var_a5dad66ec6d71cfa && isDefined(civ.reactdata)) {
          civ thread function_8d0d529030536954();
        } else {
          function_d4fd8434c8bd5ab5(civ);
          civ.var_4e48f5af6ec54dcc = undefined;
          break;
        }
      }

      if(civ.reactdata.var_ebe365d66ab22d01 || civ.reactdata.forcerunactive || civ.reactdata.walkback) {
        continue;
      }

      if(civ.ishostage) {
        continue;
      }

      if(level.civreactdata.bulletwhizbyoccurred[civindex]) {
        civ function_f01fc66710b46847();
        level.civreactdata.bulletwhizbyoccurred[civindex] = 0;
      } else if(isDefined(eventhandler)) {
        civ[[eventhandler]](event);
      }

      if(!isDefined(civ.var_a78eb8b4a908e645)) {
        if(isDefined(civ.attitudechangequeued)) {
          civ.attitudechangequeued = 0;
        }
      }

      if(isDefined(civ.var_a42a3f28f6b212da) && time >= civ.var_9dab343794f778a7) {
        civ._blackboard.var_8141bfd7b74a80f6 = civ.var_a42a3f28f6b212da;
        civ.var_a42a3f28f6b212da = undefined;
        civ.var_9dab343794f778a7 = undefined;
      }

      if(isDefined(civ.var_a78eb8b4a908e645) && time >= civ.civreacttime) {
        newattitude = civ.var_a78eb8b4a908e645;
        player = getclosestplayer(civ.origin);

        if(civ.cooldownqueued) {
          if(function_5546949fa60b8acf(player, civ, 0)) {
            if(level.civreactdata.attitudepriority[newattitude] <= level.civreactdata.attitudepriority[civ.attitude]) {
              continue;
            } else {
              civ.var_376f25cf853e8893 = undefined;
              civ.cooldownqueued = undefined;
            }
          } else {
            civ._blackboard.var_8141bfd7b74a80f6 = undefined;
          }
        }

        civ.reactdata.triggeredreactiontype = "relaxed";

        if(newattitude == "panicked" && civ.attitude == "panicked" || newattitude == "cower" && civ.attitude == "cower") {
          civ._blackboard.retriggerpanic = 1;
        } else if(level.civreactdata.attitudepriority[newattitude] > level.civreactdata.attitudepriority[civ.attitude] || civ.var_376f25cf853e8893) {
          civ.prevattitude = civ.attitude;
          civ.attitude = newattitude;
        }

        if(isDefined(civ.var_7a0e1aad2287457d)) {
          civ.var_a78eb8b4a908e645 = civ.var_7a0e1aad2287457d;
          civ.civreacttime = civ.var_ba34e8878354b96a;
          civ.var_376f25cf853e8893 = civ.var_9e8032338a4aca9b;
          civ.var_7a0e1aad2287457d = undefined;
          civ.var_ba34e8878354b96a = undefined;
          civ.var_9e8032338a4aca9b = undefined;
        } else {
          civ.var_a78eb8b4a908e645 = undefined;
          civ.civreacttime = undefined;
          civ.var_376f25cf853e8893 = undefined;

          if(isDefined(civ.attitudechangequeued)) {
            civ.attitudechangequeued = 0;
          }

          if(isDefined(civ.cooldownqueued)) {
            civ.cooldownqueued = 0;
          }
        }

        continue;
      }

      if(!level.civreactdata.wasgunshot && civ.reactdata.triggeredreactiontype != "relaxed") {
        function_6141ae9a9edd6be9(civ);
        continue;
      }

      if(!level.civreactdata.wasgunshot && civ.reactdata.var_372968252c7721ef != "relaxed") {
        function_8fc79f736d301a3(civ);
        continue;
      }

      if(!civ.cooldownqueued && !level.civreactdata.var_1ea6f6661155d38a) {
        function_dcbefe4737d927a8(civ);
      }
    }

    level.civreactdata.var_372968252c7721ef = "relaxed";
    waitframe();
  }
}

function function_ad802710fb357bc2(civ) {
  assert(isDefined(level.civreactdata));
  level.civreactdata.civs[level.civreactdata.civs.size] = civ;
  function_60c590615bb5fc80(level.civreactdata.civs.size - 1);
  civ thread function_b8ce3d572f82dc94();
  civ thread function_86f2d93939571e24();
}

function function_d4fd8434c8bd5ab5(civ) {
  assert(isDefined(level.civreactdata));
  civ notify(#"hash_63ad17a1900508bc");
  civindex = function_f02c63b99c9614c9(level.civreactdata.civs, civ);
  level.civreactdata.civs = arrayremove(level.civreactdata.civs, civ);
  level.civreactdata.bulletwhizbytimers[civindex] = undefined;

  if(isint(civindex)) {
    function_cdc669dbc8ea2101(level.civreactdata.bulletwhizbytimers);
  }

  level.civreactdata.bulletwhizbyoccurred[civindex] = undefined;

  if(isint(civindex)) {
    function_cdc669dbc8ea2101(level.civreactdata.bulletwhizbyoccurred);
  }
}

function function_6fe2915aa090802e() {
  while(true) {
    while(getdvarint(@ "hash_c544e07187fda60", 0) == 0) {
      wait 1;
    }

    while(getdvarint(@ "hash_c544e07187fda60", 0) != 0) {
      for(civindex = 0; civindex < level.civreactdata.civs.size; civindex++) {
        civ = level.civreactdata.civs[civindex];

        if(isalive(civ) && distancesquared(level.player.origin, civ.origin) < 1048576) {
          if(isDefined(civ.asmname)) {
            print3d(civ.origin + (0, 0, 80), string(civ.asmname), (1, 1, 0), 1, 0.3, 5);
          }

          if(isDefined(civ.animsetname)) {
            print3d(civ.origin + (0, 0, 72), string(civ.animsetname), (1, 1, 0), 1, 0.3, 5);
          }

          state = civ asmgetcurrentstate(civ.asmname);

          if(isDefined(state)) {
            print3d(civ.origin + (0, 0, 64), string(state), (1, 1, 0), 1, 0.3, 5);
          }
        }
      }

      wait 0.25;
    }
  }
}

function function_f898128922469e7d() {
  if(!isDefined(level.civsightdata.sight_trace_queue)) {
    level.civsightdata.sight_trace_queue = utility::queue_create(level.var_1e6f2cd4f8761b98.var_7c182f3ee5c3b108);
    level thread function_991fcf3ef0fd8c50();
  }

  if(!isDefined(level.civsightdata.var_2b460e353a55c70b)) {
    level.civsightdata.var_2b460e353a55c70b = utility::queue_create(level.var_1e6f2cd4f8761b98.var_7c182f3ee5c3b108);
    level thread function_4fb067561d0e9bc8();
  }
}

function function_a4a7f4c58747eec6() {
  if(isDefined(level.civsightdata.sight_trace_queue)) {
    while(!utility::queue_isempty(level.civsightdata.sight_trace_queue)) {
      civilian = utility::queue_peek(level.civsightdata.sight_trace_queue);
      level.civsightdata.sight_trace_queue = utility::function_6aa5e41ca11dd304(level.civsightdata.sight_trace_queue);

      if(isDefined(civilian)) {
        civilian.sightdata.var_832db1be9e1934cf = 0;
        civilian.sightdata.sight_trace_passed = 0;
        continue;
      }

      waitframe();
    }

    level.civsightdata.sight_trace_queue = undefined;
  }

  if(isDefined(level.civsightdata.var_2b460e353a55c70b)) {
    while(!utility::queue_isempty(level.civsightdata.var_2b460e353a55c70b)) {
      civilian = utility::queue_peek(level.civsightdata.var_2b460e353a55c70b);
      level.civsightdata.var_2b460e353a55c70b = utility::function_6aa5e41ca11dd304(level.civsightdata.var_2b460e353a55c70b);

      if(isDefined(civilian)) {
        civilian.sightdata.var_80d8ae0f4aa5991d = 0;
        civilian.sightdata.var_abfac0fefcae61c4 = 0;
        continue;
      }

      waitframe();
    }

    level.civsightdata.var_2b460e353a55c70b = undefined;
  }

  level notify(#"hash_54ffcc72f2ca38a6");
  level notify(#"hash_378fb02e5dc54b90");
}

function function_991fcf3ef0fd8c50() {
  level notify(#"hash_378fb02e5dc54b90");
  level endon(#"hash_378fb02e5dc54b90");
  var_20c6f4005cc6b4c0 = level.var_1e6f2cd4f8761b98.var_7af9403345fa8428;

  while(true) {
    numtraces = min(var_20c6f4005cc6b4c0, level.civsightdata.sight_trace_queue.array.size);

    for(i = 0; i < numtraces; i++) {
      civilian = utility::queue_peek(level.civsightdata.sight_trace_queue);
      level.civsightdata.sight_trace_queue = utility::function_6aa5e41ca11dd304(level.civsightdata.sight_trace_queue);

      if(isDefined(civilian)) {
        player = getclosestplayer(civilian.origin);

        if(!isDefined(player)) {
          continue;
        }

        if(level.civreactdata.var_1ea6f6661155d38a) {
          function_811af41d466e350d(civilian, player);
          continue;
        }

        function_da91ba6e901b6915(civilian, player);
      }
    }

    waitframe();
  }
}

function function_4fb067561d0e9bc8() {
  level notify(#"hash_54ffcc72f2ca38a6");
  level endon(#"hash_54ffcc72f2ca38a6");
  var_f712566f7620b223 = level.var_1e6f2cd4f8761b98.var_1d04582289bbe49b;

  while(true) {
    numtraces = min(var_f712566f7620b223, level.civsightdata.var_2b460e353a55c70b.array.size);

    for(i = 0; i < numtraces; i++) {
      civilian = utility::queue_peek(level.civsightdata.var_2b460e353a55c70b);
      level.civsightdata.var_2b460e353a55c70b = utility::function_6aa5e41ca11dd304(level.civsightdata.var_2b460e353a55c70b);

      if(isDefined(civilian)) {
        player = getclosestplayer(civilian.origin);

        if(!isDefined(player)) {
          continue;
        }

        civilian.sightdata.var_80d8ae0f4aa5991d = undefined;

        if(isai(civilian)) {
          tag_angles = civilian gettagangles("TAG_EYE");
        } else {
          tag_angles = civilian gettagangles("TAG_ORIGIN");
        }

        civilianforward = anglesToForward(tag_angles);
        civilianforward = vectorNormalize(civilianforward);
        sourcetotarget = player.origin - civilian.origin;
        sourcetotarget = vectorNormalize(sourcetotarget);

        if(vectordot(civilianforward, sourcetotarget) >= level.civsightdata.civilianfov) {
          civilian.sightdata.var_abfac0fefcae61c4 = 1;
          function_f818ffe54656140c(civilian, 1);
        }
      }
    }

    wait level.var_1e6f2cd4f8761b98.var_a0b56d82f79f03ab;
  }
}

function function_a74bf203e97094a6(eventtype, entitytype, originator, position, object, stuckto) {
  newevent = spawnStruct();
  newevent.type = eventtype;
  newevent.entitytype = entitytype;
  newevent.originator = originator;
  newevent.position = position;
  newevent.time = gettime();
  newevent.object = object;
  newevent.stuckto = stuckto;
  utility::queue_enqueue(level.civreactdata.events, newevent);
}

function function_b0c763e1afd651e5(asmname, statename, tostatename, params) {
  if(!isDefined(self.attitude)) {
    return 0;
  }

  if(self.attitude == "relaxed" || self.attitude == "panicked") {
    return asm_cap::function_5ba84486682aad55(asmname, statename, tostatename, params);
  }

  return 0;
}

function function_c3f616ad805bc864(asmname, statename, tostatename) {
  if(self.reactdata.var_ebe365d66ab22d01 && self.attitude == "panicked") {
    return true;
  }

  return false;
}

function function_3bb3b56b6519df8e() {
  level thread function_4272aff3d880c408();
}

function function_4272aff3d880c408() {
  level notify(#"hash_b4300299a4044473");
  level endon(#"hash_b4300299a4044473");

  while(true) {
    if(!isDefined(level.civs["ending_ai"]) || level.civs["ending_ai"].size == 0) {
      level notify(#"hash_b4300299a4044473");
      return;
    }

    level.civs["ending_ai"] = function_5713d46873b29625(level.civs["ending_ai"]);
    level.civs["ending_ai"] = utility::array_removedead_or_dying(level.civs["ending_ai"]);

    foreach(civ in level.civs["ending_ai"]) {
      if(!isalive(civ) || !isDefined(civ.using_goto_node) || civ.disableheadlook) {
        continue;
      }

      if(!isDefined(civ.headlooksetup)) {
        civ setlookatenabled(1);
        civ.headlooksetup = spawnStruct();
        civ.headlooksetup.timeout = 1000;
        civ.headlooksetup.looktime = 0;
        civ.headlooksetup.customtarget = 2;
        civ setlookatpos();
        civ setlookatenabled(0);
        timedelay = randomintrange(2000, 3000);
        civ.headlooksetup.looktime = gettime() + timedelay;
      }

      player = getclosestplayer(civ.origin);

      if(!isDefined(player)) {
        continue;
      }

      notwithinfov = !function_5546949fa60b8acf(civ, player, -0.707);

      if(civ.headlooksetup.customtarget == 1 && notwithinfov) {
        civ.headlooksetup.looktime = gettime();
      }

      if(gettime() > civ.headlooksetup.looktime && !civ.iscap) {
        civ setlookatenabled(1);
        civ function_7370d9a73cf2338a(utility::function_3cf801aa1d168fc8(0.2));
        timedelay = 0;

        if(civ.headlooksetup.customtarget == 1 || notwithinfov) {
          civ setlookatpos();
          civ setlookatenabled(0);
          civ.headlooksetup.customtarget = 2;
          timedelay = randomintrange(2000, 3000);
        } else {
          civ._blackboard.var_8141bfd7b74a80f6 = undefined;
          civ asm_cap::function_7061e465eb4117da(player);
          civ.headlooksetup.customtarget = 1;
          timedelay = randomintrange(500, 750);
        }

        civ.headlooksetup.looktime = gettime() + timedelay;
      }
    }

    waitframe();
  }
}

function function_c3d55a5077edd57e() {
  level notify(#"hash_2e1e26e687dc8a4a");
  level endon(#"hash_2e1e26e687dc8a4a");

  while(true) {
    time = gettime();
    level.civs["ending_cap"] = function_5713d46873b29625(level.civs["ending_cap"]);
    level.civs["ending_cap"] = utility::array_removedead_or_dying(level.civs["ending_cap"]);

    if(isDefined(level.civs["cellPhoneGuy"]) && isDefined(level.civs["cellPhoneGuy"].var_a78eb8b4a908e645) && time >= level.civs["cellPhoneGuy"].civreacttime) {
      newattitude = level.civs["cellPhoneGuy"].var_a78eb8b4a908e645;

      if(level.civreactdata.attitudepriority[newattitude] > level.civreactdata.attitudepriority[level.civs["cellPhoneGuy"].attitude] || level.civs["cellPhoneGuy"].var_376f25cf853e8893) {
        level.civs["cellPhoneGuy"].prevattitude = level.civs["cellPhoneGuy"].attitude;
        level.civs["cellPhoneGuy"].attitude = newattitude;
      }

      level.civs["cellPhoneGuy"].var_a78eb8b4a908e645 = undefined;
      level.civs["cellPhoneGuy"].civreacttime = undefined;
      level.civs["cellPhoneGuy"].var_376f25cf853e8893 = undefined;
    }

    if(level.civs["ending_church_grp"].size > 0) {
      level.civs["ending_church_grp"] = function_5713d46873b29625(level.civs["ending_church_grp"]);
      level.civs["ending_church_grp"] = utility::array_removedead_or_dying(level.civs["ending_church_grp"]);

      foreach(civ in level.civs["ending_church_grp"]) {
        if(isDefined(civ.var_a78eb8b4a908e645) && time >= civ.civreacttime) {
          newattitude = civ.var_a78eb8b4a908e645;

          if(level.civreactdata.attitudepriority[newattitude] > level.civreactdata.attitudepriority[civ.attitude] || civ.var_376f25cf853e8893) {
            civ.prevattitude = civ.attitude;
            civ.attitude = newattitude;
          }

          civ.var_a78eb8b4a908e645 = undefined;
          civ.civreacttime = undefined;
          civ.var_376f25cf853e8893 = undefined;
        }
      }
    }

    foreach(civ in level.civs["ending_cap"]) {
      if(isDefined(civ.var_a78eb8b4a908e645) && time >= civ.civreacttime) {
        newattitude = civ.var_a78eb8b4a908e645;

        if(newattitude == "panicked" && civ.attitude == "panicked") {
          civ._blackboard.retriggerpanic = 1;
        } else if(level.civreactdata.attitudepriority[newattitude] > level.civreactdata.attitudepriority[civ.attitude] || civ.var_376f25cf853e8893) {
          civ.prevattitude = civ.attitude;
          civ.attitude = newattitude;
        }

        civ.var_a78eb8b4a908e645 = undefined;
        civ.civreacttime = undefined;
        civ.var_376f25cf853e8893 = undefined;
      }
    }

    waitframe();
  }
}

function function_12ae55a77ad52fa6() {
  level thread function_2f054cbc55732840();
  level thread function_b7aec60b7287f2c9();
  level thread function_3fe38442bd75090a();
  level thread function_8df20b2a218f4f50();
  level thread function_af35ebed198229e4();
}

function function_2f054cbc55732840() {
  level notify(#"hash_7c4cc29883a6e5fe");
  level endon(#"hash_7c4cc29883a6e5fe");
  level endon(#"hash_8336820b1596f990");

  while(true) {
    level waittill(#"hash_1aca221299ba3ded");

    if(isDefined(level.civs["cellPhoneGuy"])) {
      level.civs["cellPhoneGuy"].var_a78eb8b4a908e645 = "panicked";
      level.civs["cellPhoneGuy"].civreacttime = gettime() + randomintrange(0, 500);
    }

    function_653b0a233bfc3721();
    function_30a25009bcf936dc(level.player);
    waitframe();
  }
}

function function_b7aec60b7287f2c9() {
  level notify(#"hash_abf86cfcb7e3537f");
  level endon(#"hash_abf86cfcb7e3537f");
  level endon(#"hash_8336820b1596f990");

  while(true) {
    level waittill(#"hash_934c39c8c453b66");
    function_30a25009bcf936dc(level.player, 1);
    waitframe();
  }
}

function function_3fe38442bd75090a() {
  level notify(#"hash_a5591a061b7737a0");
  level endon(#"hash_a5591a061b7737a0");
  level endon(#"hash_8336820b1596f990");

  while(true) {
    level waittill(#"hash_195845f6b5611b22");
    function_30a25009bcf936dc(level.carteltarget);
    waitframe();
  }
}

function function_8df20b2a218f4f50() {
  level notify(#"hash_b73f7cf84472c3fa");
  level endon(#"hash_b73f7cf84472c3fa");
  level endon(#"hash_8336820b1596f990");

  while(true) {
    level.player waittill(#"weapon_fired");
    function_30a25009bcf936dc(level.player);
    waitframe();
  }
}

function function_af35ebed198229e4() {
  level notify(#"hash_ce5ea864b4e6ba8a");
  level endon(#"hash_ce5ea864b4e6ba8a");
  level endon(#"hash_8336820b1596f990");

  while(true) {
    level waittill(#"hash_939cce09cb29412a");
    function_3e87a9817071d165();
    waitframe();
  }
}

function function_3e87a9817071d165() {
  level.civs["ending_cap"] = function_5713d46873b29625(level.civs["ending_cap"]);
  level.civs["ending_cap"] = utility::array_removedead_or_dying(level.civs["ending_cap"]);

  foreach(civ in level.civs["ending_cap"]) {
    if(distance(civ.origin, level.carteltarget.origin) <= 230) {
      civ._blackboard.var_8141bfd7b74a80f6 = level.carteltarget;
      continue;
    }

    civ._blackboard.var_8141bfd7b74a80f6 = undefined;
  }
}

function function_653b0a233bfc3721() {
  if(!isDefined(level.civs["ending_church_grp"]) || level.civs["ending_church_grp"].size == 0) {
    return;
  }

  foreach(civ in level.civs["ending_church_grp"]) {
    civ.var_a78eb8b4a908e645 = "panicked";
    civ.civreacttime = gettime() + randomintrange(1000, 1500);
  }
}

function function_9bbdd37a8868d3f2(animset) {
  if(animset == "cap_civ_react_4" || animset == "cap_civ_react_4_female") {
    return false;
  }

  return true;
}

function function_30a25009bcf936dc(source, var_9baf852a12b8843c) {
  source endon(#"death");
  level.civs["ending_cap"] = function_5713d46873b29625(level.civs["ending_cap"]);
  level.civs["ending_cap"] = utility::array_removedead_or_dying(level.civs["ending_cap"]);

  foreach(civ in level.civs["ending_cap"]) {
    if(!isDefined(civ)) {
      continue;
    }

    if(source == level.carteltarget || var_9baf852a12b8843c && isDefined(level.carteltarget) && distance(level.carteltarget.origin, civ.origin) <= 350 && randomint(4) <= 1) {
      civ._blackboard.var_8141bfd7b74a80f6 = level.carteltarget;
    } else {
      civ._blackboard.var_8141bfd7b74a80f6 = undefined;
    }

    dist = distance(civ.origin, source.origin);

    if(dist <= 500) {
      if(civ.attitude == "cower") {} else if(civ.attitude != "panicked" && civ.attitude != "scared") {
        randattitude = randomint(10);

        if(randattitude <= 2) {
          civ.var_a78eb8b4a908e645 = "scared";
        } else {
          civ.var_a78eb8b4a908e645 = "panicked";
        }
      } else if(civ.attitude != "panicked") {
        civ.var_a78eb8b4a908e645 = "panicked";
      } else if(!function_9bbdd37a8868d3f2(civ.animset) || randomint(3) == 0 && !function_5546949fa60b8acf(source, civ, level.civsightdata.gunfov)) {
        civ.var_a78eb8b4a908e645 = "cower";
      } else {
        civ.var_a78eb8b4a908e645 = "panicked";
      }

      civ.civreacttime = gettime() + randomintrange(0, int(dist / 2));
      continue;
    }

    if(dist <= 1000) {
      if(civ.attitude == "cower") {} else if(civ.attitude == "panicked") {
        if(!function_9bbdd37a8868d3f2(civ.animset) || randomint(3) == 0) {
          civ.var_a78eb8b4a908e645 = "cower";
        } else {
          civ.var_a78eb8b4a908e645 = "panicked";
        }
      } else if(civ.attitude != "scared") {
        randattitude = randomint(10);

        if(randattitude <= 4) {
          civ.var_a78eb8b4a908e645 = "scared";
        } else {
          civ.var_a78eb8b4a908e645 = "panicked";
        }
      } else {
        civ.var_a78eb8b4a908e645 = "panicked";
      }

      civ.civreacttime = gettime() + randomintrange(0, int(dist / 2));
      continue;
    }

    if(civ.attitude == "cower") {} else if(civ.attitude == "panicked") {
      if(!function_9bbdd37a8868d3f2(civ.animset) || randomint(3) == 0) {
        civ.var_a78eb8b4a908e645 = "cower";
      } else {
        civ.var_a78eb8b4a908e645 = "panicked";
      }
    } else if(civ.attitude == "scared") {
      civ.var_a78eb8b4a908e645 = "panicked";
    } else if(civ.attitude != "curious") {
      randattitude = randomint(10);

      if(randattitude <= 6) {
        civ.var_a78eb8b4a908e645 = "curious";
      } else if(randattitude <= 8) {
        civ.var_a78eb8b4a908e645 = "scared";
      } else {
        civ.var_a78eb8b4a908e645 = "panicked";
      }
    } else {
      civ.var_a78eb8b4a908e645 = "scared";
    }

    civ.civreacttime = gettime() + 500 + randomintrange(0, int(dist));
  }
}

function getclosestplayer(testorigin) {
  if(utility::ismp()) {
    possibleplayers = [];

    foreach(player in level.players) {
      if(!isalive(player) || isDefined(player.fauxdead) || player.delayedspawnedplayernotify) {
        continue;
      }

      possibleplayers[possibleplayers.size] = player;
    }

    if(possibleplayers.size == 0) {
      return sortbydistance(level.players, testorigin)[0];
    } else if(possibleplayers.size == 1) {
      return possibleplayers[0];
    } else {
      return sortbydistance(possibleplayers, testorigin)[0];
    }

    return;
  }

  return level.player;
}