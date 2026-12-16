/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4bf17c7c52d3ed18.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_678806a161fee2b3;
#using script_9d7b1b99a878301;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_7d5ca6a8d30282e6;

function private autoexec __init__system__() {
  system::register(#"hash_7a5571decddbb1e1", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"Tornado", #"create", &function_a65aed73a5cdc122);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"Tornado", #"hash_8cebbcca8d2f6a77", &function_79751ddb57ba61df);
  level.ztron.var_2cf83acff55ad75d = [];
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_tornado_spinning_lp", "evt_ztron_hazard_tornado_lp", 1);
}

function function_79751ddb57ba61df() {
  var_20eee2a5921c6537 = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("tornado");

  foreach(hazard in var_20eee2a5921c6537) {
    function_a65aed73a5cdc122(hazard);
  }
}

function function_a65aed73a5cdc122(trap, var_d8cb42de70d3ce43) {
  function_5e41eb3e262f466(trap);
  trap thread function_428a48504a190006();
}

function function_428a48504a190006() {
  self.var_f024299ab90c2c36 = 0;
  self.var_ea4c8511f73c0117 = [];
  function_9ee825c3c83e3ab1();
  thread function_601528c4bfce7bd0(self.var_3f497c75a85b6183);
  thread function_49a7d380e0c1a799();
  thread function_84071e36a4c99c84();
  level.ztron.var_2cf83acff55ad75d[level.ztron.var_2cf83acff55ad75d.size] = self;
}

function function_9ee825c3c83e3ab1() {
  scriptable = spawnscriptable("ztron_tornado", self.origin);
  mover = spawn("script_model", self.origin);
  mover setModel("tag_origin");
  self.var_3f497c75a85b6183 = mover;
  self.scriptable = scriptable;
  self.var_234c25b58673e9b6 = 25;
  self.var_7a2b37fd58781e39 = 5;
  mover.script_noteworthy = "hazard_tornado";
  trigger = spawn("trigger_radius", self.origin, 0, 120, 200);
  trigger.owner = mover;
  trigger enablelinkTo();
  trigger linkTo(self.var_3f497c75a85b6183);
  self.trigger = trigger;

  thread function_86b1295d75bb64e3(trigger);

  waitframe();
  scriptable scriptablesetparententity(mover);
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_tornado_spinning_lp", undefined, self.var_3f497c75a85b6183);
  self.var_3f497c75a85b6183.var_94aa2bee2b8fd1c2 = squared(120);
  self.var_3f497c75a85b6183.var_9e9f4765a006b71c = &function_b8bbefc1e043bb4;
  level.ztron.var_8903038a140bdc6d[level.ztron.var_8903038a140bdc6d.size] = self.var_3f497c75a85b6183;
  self.var_3f497c75a85b6183 thread function_6b62b93629fb96e5();
  targetstate = self.elementtype + "_tornado_actived";

  if(scriptable getscriptableparthasstate("visual", targetstate)) {
    scriptable setscriptablepartstate("visual", targetstate);
  }

  switch (self.elementtype) {
    case #"hash_47276d6c2f4cfd60":
      self.var_25513b2a68d9dbb6 = "MOD_ELEMENTAL_COLD";
      break;
    default:
      return;
  }
}

function function_6b62b93629fb96e5() {
  self endon(#"death");
  var_5a4a9800c6694eec = 576;

  while(true) {
    if(level.ztron.itemdef.spawneditems.size > 0) {
      pickups = sortbydistance(level.ztron.itemdef.spawneditems, self.origin);

      foreach(pickup in pickups) {
        distsq = distancesquared(pickup.origin, self.origin);

        if(distsq > var_5a4a9800c6694eec) {
          break;
        }

        pickup thread namespace_bf36a39c10a995db::function_f580915d21ddba69(undefined, self.origin + (0, 0, 1400));
      }
    }

    wait 0.25;
  }
}

function function_5e41eb3e262f466(trap) {
  var_2c5099d703c7da38 = [];
  args = strtok(trap.script_label, ";");
  trap.var_6ca9922b7bb47752 = 0;

  if(args.size > 0) {
    if(args[0] == "loop") {
      trap.var_6ca9922b7bb47752 = 0;
    } else if(args[0] == "reverse") {
      trap.var_6ca9922b7bb47752 = 1;
    }
  }

  if(args.size > 1) {
    trap.elementtype = args[1];
  }

  if(args.size > 2) {
    trap.var_596fca30c9dbe1d4 = float(args[2]);
  }

  for(var_8eb4e8e8198e4341 = trap; true; var_8eb4e8e8198e4341 = next_node) {
    if(!isDefined(var_8eb4e8e8198e4341) || arraycontains(var_2c5099d703c7da38, var_8eb4e8e8198e4341)) {
      assert(0, "<dev string:x24>");
      break;
    }

    var_2c5099d703c7da38[var_2c5099d703c7da38.size] = var_8eb4e8e8198e4341;
    args = strtok(var_8eb4e8e8198e4341.script_parameters, ";");
    assert(args.size < 4, "<dev string:x3f>");
    var_8eb4e8e8198e4341.var_c6db5c05a5f1e16e = float(args[0]);

    if(!isDefined(trap.var_596fca30c9dbe1d4)) {
      var_8eb4e8e8198e4341.var_9b703e3ad83159ff = float(args[1]);
    }

    if(!isDefined(var_8eb4e8e8198e4341.target)) {
      break;
    }

    next_node = utility::getStruct(var_8eb4e8e8198e4341.target, "targetname");

    if(!isDefined(next_node)) {
      break;
    }

    next_node.var_2f239d4b89d29994 = var_8eb4e8e8198e4341;
    var_8eb4e8e8198e4341.next_node = next_node;
  }
}

function private function_b8bbefc1e043bb4(item) {
  return !item.inuse;
}

function function_601528c4bfce7bd0(var_18fa88692088f3c3) {
  self notify(#"hash_21018838eb7e9e29");
  self endon(#"hash_21018838eb7e9e29");
  self endon(#"destroy_hazard");
  var_18fa88692088f3c3 endon(#"death");
  var_8eb4e8e8198e4341 = self;
  var_c8ee3a2698889857 = 1;

  while(true) {
    if(!isDefined(var_8eb4e8e8198e4341)) {
      break;
    }

    next_node = namespace_7164796b1424405f::function_fa55b91e30114fe7(var_8eb4e8e8198e4341);

    if(!next_node) {
      break;
    }

    wait_time = function_35069fe49b882c34(var_8eb4e8e8198e4341.var_c6db5c05a5f1e16e);
    wait wait_time;
    var_8eb4e8e8198e4341.nodedistance = distance(next_node.origin, var_8eb4e8e8198e4341.origin);
    var_8eb4e8e8198e4341.forward = vectorNormalize(next_node.origin - var_8eb4e8e8198e4341.origin);
    up = (0, 0, 1);
    var_8eb4e8e8198e4341.rightdir = vectorcross(var_8eb4e8e8198e4341.forward, up);
    pathpoints = [];
    nodedistance = var_8eb4e8e8198e4341.nodedistance;
    totaldistance = 0;
    lastpoint = var_8eb4e8e8198e4341.origin;

    while(nodedistance > 0) {
      var_74cadbc5910f549e = nodedistance;

      if(nodedistance > 200) {
        var_74cadbc5910f549e = clamp(200, 0, nodedistance);

        if(var_74cadbc5910f549e + 200 > nodedistance) {
          var_74cadbc5910f549e = nodedistance;
        }
      }

      rightoffset = var_c8ee3a2698889857 * randomfloatrange(100, 140) * var_8eb4e8e8198e4341.rightdir;
      var_c8ee3a2698889857 *= -1;
      forwardoffset = 0.5 * var_74cadbc5910f549e * var_8eb4e8e8198e4341.forward;
      midpoint = lastpoint + forwardoffset;
      endpoint = lastpoint + 2 * forwardoffset;
      var_5136bd4333e0a4e8 = 18;

      for(pointindex = 1; pointindex <= 10; pointindex++) {
        var_4f83f542405d9b74 = -180 + var_5136bd4333e0a4e8 * pointindex;
        point = midpoint + rightoffset * sin(var_4f83f542405d9b74) + forwardoffset * cos(var_4f83f542405d9b74);
        pathpoints[pathpoints.size] = point;
        totaldistance += distance(lastpoint, point);
        lastpoint = point;
      }

      nodedistance -= var_74cadbc5910f549e;
    }

    startpoint = var_8eb4e8e8198e4341.origin;

    var_18fa88692088f3c3 thread function_4d6d49f5af12e9(pathpoints, startpoint);

    foreach(nextpoint in pathpoints) {
      move_time = undefined;
      var_414882bf94f4704c = distance(startpoint, nextpoint);

      if(isDefined(self.var_596fca30c9dbe1d4)) {
        move_time = var_414882bf94f4704c / self.var_596fca30c9dbe1d4;
      } else {
        move_time = var_8eb4e8e8198e4341.var_9b703e3ad83159ff * var_414882bf94f4704c / totaldistance;
      }

      move_time = function_776e394afde5b6e8(move_time);
      var_18fa88692088f3c3 moveTo(nextpoint, move_time);
      var_18fa88692088f3c3 waittill(#"movedone");
      startpoint = nextpoint;
    }

    var_18fa88692088f3c3 notify(#"hash_a328eb377101ca4b");
    var_8eb4e8e8198e4341 = next_node;
  }
}

function private function_35069fe49b882c34(waittime) {
  randomint = randomint(100);

  if(randomint < 30) {
    waittime *= 3;
  } else if(randomint < 80) {
    waittime *= 0;
  }

  return waittime;
}

function private function_776e394afde5b6e8(movetime) {
  randomint = randomint(100);

  if(randomint < 40) {
    movetime *= 2;
  } else if(randomint < 70) {
    movetime *= 0.6;
  }

  return movetime;
}

function function_84071e36a4c99c84() {
  self notify(#"hash_663dc37f19827514");
  self endon(#"hash_663dc37f19827514");
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647(1);
  level endon(#"ztron_game_is_over");
  self waittill(#"destroy_hazard");

  foreach(entdata in self.var_ea4c8511f73c0117) {
    ent = entdata.entity;
    ent function_25cecc0ae7c50b15();
  }

  foreach(player in level.players) {
    if(player isslowed()) {
      player function_25cecc0ae7c50b15();
    }
  }

  if(isDefined(self.trigger)) {
    self.trigger delete();
  }

  if(isDefined(self.scriptable)) {
    self.scriptable freescriptable();
    self.scriptable = undefined;
  }

  if(isDefined(self.var_3f497c75a85b6183)) {
    level.ztron.var_8903038a140bdc6d = arrayremove(level.ztron.var_8903038a140bdc6d, self.var_3f497c75a85b6183);
    namespace_c6844df2197438db::function_7f6675ec960961b3(self.var_3f497c75a85b6183);
    self.var_3f497c75a85b6183 delete();
    self.var_3f497c75a85b6183 = undefined;
  }

  level.ztron.var_2cf83acff55ad75d = arrayremove(level.ztron.var_2cf83acff55ad75d, self);
}

function function_49a7d380e0c1a799() {
  self notify(#"hash_6bda0c364d465e35");
  self endon(#"hash_6bda0c364d465e35");
  self endon(#"destroy_hazard");

  while(true) {
    var_a0f576b42874afc9 = self.var_3f497c75a85b6183.origin;
    currenttime = gettime();
    searchrange = max(120, 200) * 2;
    aiinrange = getaiarrayinradius(var_a0f576b42874afc9, searchrange);
    var_b2cc501b4bf8899d = [];

    foreach(ai in aiinrange) {
      if(ai istouching(self.trigger) && ai.health > 0) {
        var_b2cc501b4bf8899d[var_b2cc501b4bf8899d.size] = ai;
      }
    }

    foreach(player in level.players) {
      if(player istouching(self.trigger)) {
        var_b2cc501b4bf8899d[var_b2cc501b4bf8899d.size] = player;
        continue;
      }

      if(player isslowed()) {
        player function_f8ee5aaecf5989cf();
      }
    }

    foreach(entdata in self.var_ea4c8511f73c0117) {
      ent = entdata.entity;

      if(!arraycontains(var_b2cc501b4bf8899d, ent)) {
        if(isDefined(ent)) {
          ent function_f8ee5aaecf5989cf();
        }

        self.var_ea4c8511f73c0117 = arrayremove(self.var_ea4c8511f73c0117, entdata);
      }
    }

    foreach(ent in var_b2cc501b4bf8899d) {
      if(!isalive(ent)) {
        continue;
      }

      if(isbot(ent)) {
        continue;
      }

      if(ent.ztron.boss || ent.var_3729e99427f12e73) {
        continue;
      }

      if(self.var_25513b2a68d9dbb6 == "MOD_ELEMENTAL_COLD") {
        var_e5557a1483620915 = ent function_39bd7e33ebb3d54c();
        var_6fab6266b5f636c3 = ent isslowed();

        if(!var_6fab6266b5f636c3 && !var_e5557a1483620915) {
          ent function_18fb5f72990a31f0();
          waitframe();

          if(!isalive(ent)) {
            continue;
          }
        }

        if(!isDefined(ent.var_b280dbc19e9eaa3b)) {
          ent.var_b280dbc19e9eaa3b = gettime();
        }

        var_f6263875498fe4fd = 250;

        if(currenttime - ent.var_b280dbc19e9eaa3b >= var_f6263875498fe4fd) {
          if(!var_e5557a1483620915) {
            if(ent function_5e666cd92b35310b()) {
              ent function_9f4b70ca70e05253(2, self);
            }
          }
        }
      }

      if(!isDefined(self.var_ea4c8511f73c0117[ent getentitynumber()])) {
        var_c2fe17f46f198981 = spawnStruct();
        var_c2fe17f46f198981.entity = ent;
        var_c2fe17f46f198981.var_c0a676cdda251cae = 0;
        self.var_ea4c8511f73c0117[ent getentitynumber()] = var_c2fe17f46f198981;
      }

      entdata = self.var_ea4c8511f73c0117[ent getentitynumber()];
      deltatime = currenttime - entdata.var_c0a676cdda251cae;

      if(deltatime >= 500) {
        var_ca474cbf87a61fc8 = isPlayer(ent) ? self.var_234c25b58673e9b6 : self.var_7a2b37fd58781e39;
        ent dodamage(var_ca474cbf87a61fc8, ent.origin, undefined, undefined, self.var_25513b2a68d9dbb6);
        entdata.var_c0a676cdda251cae = currenttime;
      }
    }

    waitframe();
  }
}

function private function_18fb5f72990a31f0() {
  if(!isDefined(self)) {
    return;
  }

  if(self.var_3729e99427f12e73 || self.ztron.boss) {
    return;
  }

  if(isai(self) && self.health > 0) {
    if(self isscriptable() && self getscriptablehaspart("cryofreeze")) {
      utility::function_32b24db3127bff40("cryofreeze", "cryofreeze_on");
    }

    if(!effect_slow::function_6fab6266b5f636c3()) {
      effect_slow::slow("ztron_tornado_ice", 0.7, 9999, undefined, undefined, 1, "cold");
    }

    return;
  }

  if(isPlayer(self)) {
    if(self isscriptable() && self getscriptablehaspart("ltm_mode_fx")) {
      utility::function_32b24db3127bff40("ltm_mode_fx", "jh_freeze_on");
    }

    if(!namespace_8fc6e0acc4895634::function_8131aea7eb196354("ztron_tornado_ice")) {
      namespace_8fc6e0acc4895634::function_4512b7715789e4cf("ztron_tornado_ice", 0.7, 1);
    }
  }
}

function private function_25cecc0ae7c50b15() {
  if(!isDefined(self)) {
    return;
  }

  if(isai(self) && self.health > 0) {
    if(self isscriptable() && self getscriptablehaspart("cryofreeze")) {
      utility::function_32b24db3127bff40("cryofreeze", "cryofreeze_shatter");
    }

    if(effect_slow::function_6fab6266b5f636c3()) {
      effect_slow::function_80a4bd13b5ba303a("ztron_tornado_ice");
    }

    return;
  }

  if(isPlayer(self)) {
    if(self isscriptable() && self getscriptablehaspart("ltm_mode_fx")) {
      utility::function_32b24db3127bff40("ltm_mode_fx", "jh_freeze_off");
    }

    if(namespace_8fc6e0acc4895634::function_8131aea7eb196354("ztron_tornado_ice")) {
      namespace_8fc6e0acc4895634::function_986fc44dada307f4("ztron_tornado_ice", 1);
    }
  }
}

function function_9509010ecd2ce68(origin, points = []) {
  origin += (100, 100, 20);
  trap = spawnStruct();
  trap.origin = origin;
  trap.angles = (0, 0, 0);
  trap.var_c6db5c05a5f1e16e = 0;
  trap.var_9b703e3ad83159ff = 5;
  trap.var_6ca9922b7bb47752 = 0;
  trap.elementtype = "ice";

  if(points.size) {
    var_7bf76a8290e1694c = trap;

    foreach(point in points) {
      new_link = spawnStruct();
      new_link.origin = point;
      new_link.var_c6db5c05a5f1e16e = randomint(6);
      new_link.var_9b703e3ad83159ff = randomintrange(3, 12);
      new_link.var_2f239d4b89d29994 = var_7bf76a8290e1694c;
      var_7bf76a8290e1694c.next_node = new_link;
      var_7bf76a8290e1694c = new_link;
    }

    trap.var_2f239d4b89d29994 = var_7bf76a8290e1694c;
  } else {
    var_8e8c35e597ce9817 = spawnStruct();
    var_8e8c35e597ce9817.origin = origin + (300, 0, 0);
    var_8e8c35e597ce9817.var_c6db5c05a5f1e16e = 0;
    var_8e8c35e597ce9817.var_9b703e3ad83159ff = 5;
    var_8e8c36e597ce9a4a = spawnStruct();
    var_8e8c36e597ce9a4a.origin = origin + (-300, 0, 0);
    var_8e8c36e597ce9a4a.var_c6db5c05a5f1e16e = 0;
    var_8e8c36e597ce9a4a.var_9b703e3ad83159ff = 5;
    trap.next_node = var_8e8c35e597ce9817;
    var_8e8c35e597ce9817.var_2f239d4b89d29994 = trap;
    var_8e8c35e597ce9817.next_node = var_8e8c36e597ce9a4a;
    var_8e8c36e597ce9a4a.var_2f239d4b89d29994 = var_8e8c35e597ce9817;
  }

  trap thread function_428a48504a190006();
}

function private isslowed() {
  if(isai(self) && self.health > 0) {
    return effect_slow::function_6fab6266b5f636c3();
  } else if(isPlayer(self)) {
    return namespace_8fc6e0acc4895634::function_8131aea7eb196354("ztron_tornado_ice");
  }

  return 0;
}

function private function_f8ee5aaecf5989cf() {
  if(!isDefined(self)) {
    return;
  }

  var_136868e5bcb913a = 0;

  foreach(Tornado in level.ztron.var_2cf83acff55ad75d) {
    if(Tornado.elementtype == "ice" && distance(self.origin, Tornado.var_3f497c75a85b6183.origin) <= 120) {
      var_136868e5bcb913a = 1;
      break;
    }
  }

  if(!var_136868e5bcb913a && isslowed()) {
    function_25cecc0ae7c50b15();
  }
}

function function_5e666cd92b35310b() {
  if(self.aicategory === "normal") {
    return true;
  }

  return false;
}

function function_c2675bfd286f4264(...) {
  if(!isDefined(self)) {
    return;
  }

  function_b9f429160573e518(0);
}

function function_9f4b70ca70e05253(duration = 1, attacker) {
  if(!isai(self) || self.health <= 0) {
    return;
  }

  effect_slow::slow("ztron_tornado_ice", 0.0001, duration, attacker, &function_c2675bfd286f4264, undefined, "cold");
  function_b9f429160573e518(1);
}

function function_39bd7e33ebb3d54c() {
  return self.var_d38d54be3229c829;
}

function function_b9f429160573e518(value) {
  self.var_d38d54be3229c829 = value;
}

function private function_86b1295d75bb64e3(trigger) {
  level endon(#"ztron_game_is_over");
  self endon(#"destroy_hazard");
  trigger endon(#"death");

  while(isDefined(trigger)) {
    if(getdvarint(@ "hash_e0d1acd921d5fdb5", 0) >= 1) {
      drawtrigger(trigger, (0, 1, 0), 0, 0, 0, (0, 1, 0));
    }

    waitframe();
  }
}

function function_4d6d49f5af12e9(pathpoints, startpoint) {
  level endon(#"ztron_game_is_over");
  self endon(#"hash_a328eb377101ca4b");
  color = (1, 1, 0);

  if(getdvarint(@ "hash_e0d1acd921d5fdb5", 0) >= 1) {
    while(true) {
      lastposition = startpoint;

      foreach(nextpoint in pathpoints) {
        line(lastposition, nextpoint, color, 1, 0);
        lastposition = nextpoint;
      }

      waitframe();
    }
  }
}

# /