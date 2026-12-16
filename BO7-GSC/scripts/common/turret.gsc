/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\turret.gsc
**************************************/

#using scripts\common\math;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace turret;

function turret_vm_playeranims_think() {
  self endon(#"death");

  while(true) {
    self waittill(#"turretownerchange");
    player = self getturretowner();
    weap = undefined;

    if(isPlayer(player) && !isbot(player)) {
      player giveweapon(self.weaponinfo);
      weap = player getcurrentweapon();
      player switchtoweaponimmediate(self.weaponinfo);
    }

    self waittill(#"turretownerchange");

    if(isPlayer(player) && !isbot(player)) {
      player switchtoweaponimmediate(weap);
      player takeweapon(self.weaponinfo);
    }
  }
}

function function_9b1f535339c80a4(turretindex = 0) {
  thread turret_update_targeting(turretindex);
  thread function_1210e1b3a51df4a(turretindex);
  thread function_912c602e8d3066fe(turretindex);
}

function function_9a0fa09f3acbc0cd(turretindex = 0) {
  self notify(#"turret_disable");

  if(!isDefined(self)) {
    return;
  }

  self.turret_target = undefined;
  self clearturrettarget(turretindex);
  self function_dc687ac632f02272(0, turretindex);
  self.shootstate = 0;
}

function function_40a195262f7f99ab(turretindex, targetteams) {
  if(!isarray(self.turret_target_teams)) {
    self.turret_target_teams = [];
  }

  if(!isarray(targetteams)) {
    targetteams = [targetteams];
  }

  self.turret_target_teams[turretindex] = targetteams;
}

function turret_update_targeting(turretindex) {
  self endon(#"death");
  self endon(#"turret_disable");

  if(!isDefined(level.turret_update_targeting_throttle)) {
    level.turret_update_targeting_throttle = throttle::throttle_initialize("turret_update_targeting", 1);
  }

  while(true) {
    throttle::throttle_wait_in_queue(level.turret_update_targeting_throttle, self);

    if(!self.turret_target) {
      if(!getdvarint(@ "hash_caf688a941666600", 0) || self.shootstate == 0) {
        self.turret_target = function_cd54e45808e43fd2(turretindex);
      }

      if(self.turret_target) {
        thread function_120a01902f184185(turretindex);
      } else if(self getturrettargetEnt(turretindex)) {
        self clearturrettarget(turretindex);
      }
    }

    if(self.turret_target && getdvarint(@ "hash_cb665e9de213e524")) {
      origin = self.turret_target getcentroid();
      radius = 40;
      color = (0, 0.8, 0);
      duration = 1;
      sphere(origin, radius, color, duration);
    }

    waitframe();
  }
}

function private function_120a01902f184185(turretindex) {
  self endon(#"death");
  self endon(#"turret_disable");
  starttime = gettime();
  lockondelay = self function_880261ce60d8a415(turretindex);

  while(self.turret_target && function_83d3d1b4438e0282(self.turret_target, turretindex) && gettime() - starttime < lockondelay) {
    waitframe();
  }

  if(!function_83d3d1b4438e0282(self.turret_target, turretindex)) {
    self.turret_target = undefined;
    return;
  }

  targetoffset = get_target_origin(self.turret_target) - self.turret_target.origin;
  self setturrettargetEnt(self.turret_target, targetoffset, turretindex);
  starttime = gettime();
  lockonduration = self function_684ad5c041f6c5de(turretindex);

  while(self getturrettargetEnt(turretindex) && function_83d3d1b4438e0282(self.turret_target, turretindex) && gettime() - starttime < lockonduration) {
    waitframe();
  }

  self.turret_target = undefined;
}

function function_cd54e45808e43fd2(turretindex = 0) {
  targetlist = function_59f86fe04b48ff46(turretindex);
  output = undefined;

  foreach(target in targetlist) {
    if(!function_83d3d1b4438e0282(target, turretindex)) {
      continue;
    }

    var_eb12f4e776f82ef9 = self.turret_target_teams[turretindex];

    if(isarray(var_eb12f4e776f82ef9) && !arraycontains(var_eb12f4e776f82ef9, target.team)) {
      continue;
    }

    if(!output || distancesquared(self.origin, target.origin) < distancesquared(self.origin, output.origin)) {
      output = target;
    }
  }

  return output;
}

function function_59f86fe04b48ff46(turretindex) {
  if(self.force_target) {
    return [self.force_target];
  }

  maxrange = self function_e7e25c06b8cfce7b(turretindex);
  targetlist = utility::charactersnear(self.origin, maxrange);

  if(self.turret_target_list) {
    self.turret_target_list = function_5713d46873b29625(self.turret_target_list);
    targetlist = arraycombine(targetlist, self.turret_target_list);
  }

  if(level.var_d143ed72b6b8509c) {
    level.var_d143ed72b6b8509c = function_5713d46873b29625(level.var_d143ed72b6b8509c);
    targetlist = arraycombine(targetlist, level.var_d143ed72b6b8509c);
  }

  if(self.var_88e272c580223f56) {
    vehicles = vehicle_getarrayinradius(self.origin, maxrange);

    if(!isDefined(enemyvehicles)) {
      enemyvehicles = [];
    }

    foreach(vehicle in vehicles) {
      if(vehicle.team && arraycontains(self.turret_target_teams[turretindex], vehicle.team)) {
        enemyvehicles[enemyvehicles.size] = vehicle;
      }
    }

    if(enemyvehicles.size > 0) {
      targetlist = arraycombine(targetlist, enemyvehicles);
    }
  }

  return targetlist;
}

function function_b5596fc90f262f21(target) {
  return self.var_88e272c580223f56 && target && (target.vehiclename || target.vehicletype);
}

function private function_d00befe8adb73b06(point, target, turretindex) {
  if(self.var_6446335ac46dd806) {
    blocked = function_8fcd9c4dc13ebc85(self function_6382f336b5e5cdca(turretindex), point, self.var_6446335ac46dd806);

    if(blocked) {
      return false;
    }
  }

  if(self vehicle_canturrettargetpoint(point, 1, self, turretindex) || isPlayer(target) && target vehicle::is_in_vehicle() || function_b5596fc90f262f21(target)) {
    return true;
  }

  return false;
}

function function_83d3d1b4438e0282(target, turretindex) {
  if(!self) {
    return 0;
  }

  if(!target || !isent(target)) {
    return 0;
  }

  if(target == self) {
    return 0;
  }

  if(isai(target) && !isalive(target)) {
    target = undefined;
    return 0;
  }

  if(target.var_f9c94f16f6e7c13c) {
    return 0;
  }

  if(self.riders) {
    foreach(rider in self.riders) {
      if(rider.vehicle_turret_index == turretindex && rider.team == target.team) {
        return 0;
      }
    }
  }

  if(self.var_d327ab4c0ad1af1) {
    valid = self[[self.var_d327ab4c0ad1af1]](target, turretindex);

    if(valid == 0 || self.var_1c7945832f1b0fec) {
      return valid;
    }
  }

  if(!self isturrettargetvalid(target, turretindex)) {
    return 0;
  }

  if(self function_6c8b5f034cb28a1(turretindex)) {
    players = getEntArray("player", #classname);

    foreach(player in players) {
      if(function_ac9a46e7219dab04(target, player, turretindex)) {
        return 0;
      }
    }
  }

  if(!self.force_target) {
    foreach(tag in level.var_149c6f9e292662bf) {
      if(tag && target tagexists(tag)) {
        point = target gettagorigin(tag);

        if(function_d00befe8adb73b06(point, target, turretindex)) {
          return 1;
        }
      }
    }
  }

  var_629c9240efe855c = isai(target) || isPlayer(target);
  point = var_629c9240efe855c ? target getEye() : target.origin;

  if(self.force_target && target.var_e4951b26b66770ee) {
    point = target.var_e4951b26b66770ee;
  }

  return function_d00befe8adb73b06(point, target, turretindex);
}

function private get_target_origin(target) {
  if(self.force_target && target.var_e4951b26b66770ee) {
    return target.var_e4951b26b66770ee;
  }

  foreach(tag in level.var_149c6f9e292662bf) {
    if(tag && target tagexists(tag)) {
      return (target gettagorigin(tag, 1) ?? target.origin);
    }
  }

  if(isai(target) || isPlayer(target)) {
    return target getEye();
  }

  return target.origin;
}

function private function_ac9a46e7219dab04(target, friendly_player, turretindex) {
  turretowner = self.owner;

  if(!isDefined(friendly_player.team) || !isDefined(turretowner.team)) {
    return false;
  }

  if(friendly_player.team != turretowner.team) {
    return false;
  }

  sourceorigin = self function_6382f336b5e5cdca(turretindex);
  playercenter = friendly_player getcentroid();
  targetcenter = target getcentroid();
  playerdelta = playercenter - sourceorigin;
  playerdist = length(playerdelta);

  if(playerdist < 0.001) {
    return true;
  }

  targetdelta = targetcenter - sourceorigin;
  anglebetween = math::anglebetweenvectors(playerdelta, targetdelta);
  avoiddistance = self function_c1d45ed8527ca93e(turretindex);
  safeangle = atan(avoiddistance / playerdist);

  if(anglebetween <= safeangle) {
    return true;
  }

  return false;
}

function function_2e0a246d12d5e047(func, overridecheck) {
  self.var_d327ab4c0ad1af1 = func;
  self.var_1c7945832f1b0fec = overridecheck;
}

function function_3ca888c6dfade34b(init_callback, start_callback, update_callback) {
  assert(isDefined(self.scanmode), "<dev string:x24>");
  assert(self.scanmode == 4, "<dev string:x83>");
  self.var_9ca58e7e70dee60f = init_callback;
  self.var_db53e8fd42b7b31b = start_callback;
  self.var_fc63db88d80b1a32 = update_callback;
  self notify(#"hash_c8537b1fdaba0f31");
}

function function_99ed6a1bb065a301(pause = 1) {
  self.var_3e5eef8c1f6d60ff = pause;
}

function function_1210e1b3a51df4a(turretindex) {
  self endon(#"death");
  self endon(#"turret_disable");
  self.scanmode = self getturretscanningmode(turretindex);

  switch (self.scanmode) {
    case 0:
      return;
    case 1:
      self.var_db53e8fd42b7b31b = &function_965db87094ca8c55;
      break;
    case 2:
      self.var_9ca58e7e70dee60f = &function_3ce881663be017aa;
      self.var_db53e8fd42b7b31b = &function_8d530d727f476a04;
      self.var_fc63db88d80b1a32 = &function_d5e5609d2823a59;
      break;
    case 3:
      self.var_fc63db88d80b1a32 = &function_29d8d1f12d502d4d;
      break;
    case 4:
      self waittill(#"hash_c8537b1fdaba0f31");
      break;
  }

  if(isDefined(self.var_9ca58e7e70dee60f)) {
    self[[self.var_9ca58e7e70dee60f]](turretindex);
  }

  var_65171929a435f0b7 = self function_ea39c0ebe91167dc(turretindex) * 1000;
  pausedtime = var_65171929a435f0b7 * -1;
  self.scanstate = 1;

  while(true) {
    if(self getturrettargetEnt(turretindex) || self.var_3e5eef8c1f6d60ff || self.shootstate && self.shootstate != 0) {
      if(self.scanstate == 1 || self.scanstate == 2) {
        self function_dc687ac632f02272(0, turretindex);
      }

      self.scanstate = 0;
      waitframe();
      continue;
    }

    switch (self.scanstate) {
      case 0:
        self.scanstate = 1;
        pausedtime = gettime();
        break;
      case 1:
        if(gettime() - pausedtime >= var_65171929a435f0b7) {
          self.scanstate = 2;
          self function_dc687ac632f02272(1, turretindex);

          if(isDefined(self.var_db53e8fd42b7b31b)) {
            self[[self.var_db53e8fd42b7b31b]](turretindex);
          }
        }

        break;
      case 2:
        if(isDefined(self.var_fc63db88d80b1a32)) {
          self[[self.var_fc63db88d80b1a32]](turretindex);
        }

        break;
    }

    waitframe();
  }
}

function function_3ce881663be017aa(turretindex) {
  self.var_4f459d9242bc26c7 = self function_dacab85c937113ec(turretindex);
  self.var_89ee8a2a5206fad6 = 0;
}

function function_8d530d727f476a04(turretindex) {
  self.targetangle = function_23d8726f2f7090bd(turretindex);
  self setturrettargetlocalangles(self.targetangle, turretindex);
}

function function_d5e5609d2823a59(turretindex) {
  if(!self isturretrotating(turretindex)) {
    if(!self.var_89ee8a2a5206fad6) {
      self.var_89ee8a2a5206fad6 = 1;
      self.pausedtime = gettime();
      return;
    }

    if(gettime() - self.pausedtime >= self.var_4f459d9242bc26c7) {
      self.var_89ee8a2a5206fad6 = 0;
      self.targetangle = self.targetangle == function_23d8726f2f7090bd(turretindex) ? function_769c06c642b7459(turretindex) : function_23d8726f2f7090bd(turretindex);
      self setturrettargetlocalangles(self.targetangle, turretindex);
    }
  }
}

function function_965db87094ca8c55(turretindex) {
  self setturrettargetlocalangles(function_d985fd6089567a4e(turretindex), turretindex);
}

function function_4913664506477ce0(turretindex) {
  var_5d9554d97272ef8a = combineanglesinverted(self.angles, self getturretworldangles(turretindex));
  targetpitch = function_23d8726f2f7090bd(turretindex)[0];
  self.targetangle = (targetpitch, var_5d9554d97272ef8a[1], var_5d9554d97272ef8a[2]);
  self setturrettargetlocalangles(self.targetangle, turretindex);
}

function function_29d8d1f12d502d4d(turretindex) {
  assert(self getturretleftarc() + self getturretrightarc() >= 360 || self getturrettoparc() + self getturretbottomarc() >= 360, "<dev string:xdf>");

  if(self.targetangle) {
    if(self isturretrotating(turretindex)) {
      return;
    } else {
      self.targetangle = undefined;
    }
  }

  yawoffset = 120;
  var_5d9554d97272ef8a = combineanglesinverted(self.angles, self getturretworldangles(turretindex));
  var_9f14cb68372709ed = (function_23d8726f2f7090bd(turretindex)[1] > 0 ? 1 : -1) * yawoffset;
  targetlocalangles = var_5d9554d97272ef8a + (0, var_9f14cb68372709ed, 0);
  self setturrettargetlocalangles(targetlocalangles, turretindex);
}

function function_23d8726f2f7090bd(turretindex) {
  if(!isDefined(self.var_18ebdbfa122a4a18)) {
    self.var_18ebdbfa122a4a18 = (0, self getturretleftarc(turretindex), 0);
  }

  return self.var_18ebdbfa122a4a18;
}

function function_769c06c642b7459(turretindex) {
  if(!isDefined(self.var_3fc8b804838c5f6a)) {
    self.var_3fc8b804838c5f6a = (0, self getturretrightarc(turretindex) * -1, 0);
  }

  return self.var_3fc8b804838c5f6a;
}

function function_d985fd6089567a4e(turretindex) {
  return (function_23d8726f2f7090bd(turretindex) + function_769c06c642b7459(turretindex)) / 2;
}

function function_e2d699d813d8eac1(scanangle) {
  self.var_18ebdbfa122a4a18 = scanangle;
}

function function_42ec7ba446a3e025(scanangle) {
  self.var_3fc8b804838c5f6a = scanangle;
}

function function_fa954b6b6aadaec0(smoketype) {
  if(!smoketype) {
    smoketype = "all";
  }

  self.var_6446335ac46dd806 = smoketype;
}

function function_42cbdea0305c3246(target) {
  if(!self.turret_target_list) {
    self.turret_target_list = [];
  }

  if(!arraycontains(self.turret_target_list, target)) {
    self.turret_target_list[self.turret_target_list.size] = target;
  }
}

function function_6697525b8034338a(target) {
  if(!level.var_d143ed72b6b8509c) {
    level.var_d143ed72b6b8509c = [];
  }

  if(!arraycontains(level.var_d143ed72b6b8509c, target)) {
    level.var_d143ed72b6b8509c[level.var_d143ed72b6b8509c.size] = target;
  }
}

function function_c5399067c9aded68(target) {
  if(!level.var_d143ed72b6b8509c) {
    level.var_d143ed72b6b8509c = [];
  }

  if(!arraycontains(level.var_d143ed72b6b8509c, target)) {
    level.var_d143ed72b6b8509c = arrayremove(level.var_d143ed72b6b8509c, target);
  }
}

function function_ed71b42f05d4d7d7(bonetag, cleararray) {
  if(cleararray || !level.var_149c6f9e292662bf) {
    level.var_149c6f9e292662bf = [];
  }

  level.var_149c6f9e292662bf[level.var_149c6f9e292662bf.size] = bonetag;
}

function function_b1f9869724ef3655(var_8bed03034cd26489, cleararray) {
  if(cleararray || !level.var_149c6f9e292662bf) {
    level.var_149c6f9e292662bf = [];
  }

  level.var_149c6f9e292662bf = arraycombine(level.var_149c6f9e292662bf, var_8bed03034cd26489);
}

function function_912c602e8d3066fe(turretindex) {
  self endon(#"death");
  self endon(#"kill_turret");
  self endon(#"turret_disable");
  weapon = self getturretweapon(turretindex);

  if(!isDefined(weapon) || isnullweapon(weapon)) {
    if(!isDefined(turretindex)) {
      turretindex = 0;
    }

    assertmsg("<dev string:x128>" + turretindex);
    return;
  }

  assert(self function_4a982264b67c1076(turretindex) == -1, "<dev string:x15f>");
  self.shootstate = 0;
  targetorigin = undefined;
  nextfiretime = 0;
  var_d32eab37e3674f4c = 0;
  totalshotsfired = 0;
  var_4b5db818db78e154 = 0;
  self.var_db9866782a912974 = self.turretoverrides[turretindex].var_f1c93ce3fcc75a1c ?? self function_1b900f8f8b28d016(turretindex);
  self.var_dbbb54782ab74996 = self.turretoverrides[turretindex].var_f1a62ae3fca0eace ?? self function_1bb4018f8b512c04(turretindex);
  self.var_2f7bafbafd2e9525 = self.turretoverrides[turretindex].var_2362505b36930b0e ?? self function_6ba877f4ddccdd97(turretindex);
  self.var_2f9eb9bafd54f2db = self.turretoverrides[turretindex].var_233f425b366ca48c ?? self function_6bcb85f4ddf34419(turretindex);
  self.var_5ddb53a32812c124 = self.turretoverrides[turretindex].var_4f189248a397f8c3 ?? self getturretsuppressiontime(turretindex);

  while(true) {
    turrettarget = self getturrettargetEnt(turretindex);

    if(!turrettarget) {
      if(self.shootstate == 1) {
        var_4b5db818db78e154 = gettime();
        self.shootstate = 3;

        if(targetorigin) {
          self setturrettargetvec(targetorigin);
        }
      }

      var_a6bcbebb3767f5df = gettime() - var_4b5db818db78e154;

      if(self.shootstate == 3 && var_a6bcbebb3767f5df >= self.var_5ddb53a32812c124) {
        self clearturrettarget(turretindex);
        self function_2a84c3ee0ee33baf(turretindex);
        self.shootstate = 0;
      }

      if(self.shootstate == 0) {
        waitframe();
        continue;
      }
    } else {
      if(self function_9529088545f3371a(turretindex)) {
        dist = distance(turrettarget.origin, self.origin);
        self.var_db9866782a912974 = self function_8e488d5f14718068(turretindex, dist);
        self.var_dbbb54782ab74996 = self function_19bb8d2438b3852e(turretindex, dist);
        self.var_2f7bafbafd2e9525 = self function_6c65d0b9769c29bd(turretindex, dist);
        self.var_2f9eb9bafd54f2db = self function_6e9d24c2d7fa119b(turretindex, dist);
      }

      if(self.shootstate == 3) {
        self function_2a84c3ee0ee33baf(turretindex);
        self.shootstate = 0;
      }
    }

    if(self.shootstate == 0) {
      var_d32eab37e3674f4c = randomintrange(self.var_db9866782a912974, self.var_dbbb54782ab74996 + 1);
      self.shootstate = 1;
    }

    if(self.shootstate == 1 && var_d32eab37e3674f4c <= 0) {
      if(self.var_2f7bafbafd2e9525 < self.var_2f9eb9bafd54f2db) {
        nextfiretime = gettime() + randomfloatrange(self.var_2f7bafbafd2e9525, self.var_2f9eb9bafd54f2db);
      } else {
        nextfiretime = gettime() + self.var_2f7bafbafd2e9525;
      }

      self function_2a84c3ee0ee33baf(turretindex);
      self.shootstate = 2;
    }

    if(gettime() < nextfiretime) {
      waitframe();
      continue;
    }

    if(self.shootstate == 2) {
      var_d32eab37e3674f4c = randomintrange(self.var_db9866782a912974, self.var_dbbb54782ab74996 + 1);
      self.shootstate = 1;
    }

    if(self.shootstate == 1) {
      canshoottarget = function_d2a9430b5ab39ab1(turretindex);
    }

    if(self.shootstate == 3 || canshoottarget) {
      currentshotsfired = self function_bdbb3ebff33d06(turretindex);
      var_d32eab37e3674f4c -= currentshotsfired - totalshotsfired;
      totalshotsfired = currentshotsfired;

      if(var_d32eab37e3674f4c > 0) {
        if(weapontype(weapon) == "bullet") {
          self requestfireweapon(turretindex, var_d32eab37e3674f4c);
        } else if(weapontype(weapon) == "projectile") {
          thread function_a8a80d80a9bad3c6();
          self fireweapon(turretindex);
        }

        nextfiretime = gettime() + weaponfiretime(weapon) * 1000;
      }
    }

    waitframe();
  }
}

function private function_a8a80d80a9bad3c6() {
  self waittill(#"vehicle_turret_fire", index, firebarrel, projectile);
  projectile.streakinfo = self.streakinfo;
}

function function_d2a9430b5ab39ab1(turretindex) {
  targetorigin = undefined;
  turrettargetent = self getturrettargetEnt(turretindex);

  if(turrettargetent) {
    if(isai(turrettargetent) && !isalive(turrettargetent)) {
      return false;
    }

    targetorigin = get_target_origin(turrettargetent);
  } else if(self getturrettargetvec(turretindex)) {
    targetorigin = self getturrettargetvec(turretindex);
  } else {
    return false;
  }

  turretorigin = self function_6382f336b5e5cdca(turretindex);
  turretangles = self getturretworldangles(turretindex);
  turretdir = anglesToForward(turretangles);
  targetdir = vectorNormalize(targetorigin - turretorigin);
  deltaangle = math::anglebetweenvectorsunit(turretdir, targetdir);
  return deltaangle <= self function_18782539d1486456(turretindex);
}

function is_turret_firing(turretindex) {
  if(!turretindex) {
    turretindex = 0;
  }

  return self.shootstate == 1 || self.shootstate == 3;
}