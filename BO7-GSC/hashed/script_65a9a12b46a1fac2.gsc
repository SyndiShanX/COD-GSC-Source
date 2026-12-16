/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_65a9a12b46a1fac2.gsc
**********************************************/

#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using scripts\common\callbacks;
#using scripts\common\scriptable_group;

#namespace namespace_ced282d18572587a;

function function_3d8f0445c920e8f7(group_size_max, var_9cdf4c1d415741eb) {
  if(!isDefined(level.var_85115ba1660b27ec)) {
    level.var_85115ba1660b27ec = spawnStruct();
    level.var_85115ba1660b27ec.maxcount = group_size_max;
    level.var_85115ba1660b27ec.batchsize = var_9cdf4c1d415741eb;
    level.var_a5a628bfce794894 = spawnStruct();
    level.var_a5a628bfce794894.var_f8e8dd24758b3513 = 0;
    level.var_a5a628bfce794894.var_86f31f99e5fd0a4c = 0;
    level.var_a5a628bfce794894.var_ed447719b208673f = 0;
    level.var_a5a628bfce794894.var_badf6169944edf43 = getdvarint(@ "hash_c0fbcba3cf212d0d", 4);
  }

  assert(level.var_85115ba1660b27ec.batchsize < level.var_85115ba1660b27ec.maxcount, "<dev string:x24>");

  if(level.commonitem.var_d9665d85ee830b4c == 1 || level.commonitem.var_d9665d85ee830b4c == 3) {
    br_circle::registercirclecallbacks(23, &function_81dce8004dc00087, &function_81dce8004dc00087);
    return;
  }

  if(level.commonitem.var_d9665d85ee830b4c == 4) {
    br_circle::registercirclecallbacks(23, &function_159a35ef54a81e98, &function_159a35ef54a81e98);
  }
}

function function_5c34c712fcfd241e(group_id) {
  if(!isDefined(level.scriptable_groups)) {
    level.scriptable_groups = [];
  }

  assert(!isDefined(level.scriptable_groups[group_id]), "<dev string:x92>" + group_id + "<dev string:xad>");
  group = spawnStruct();
  group.scriptables = [];
  group.start_id = 0;
  group.current_id = 0;
  group.group_id = group_id;
  level.scriptable_groups[group_id] = group;
  level thread scriptable_group::function_c9a139c16ff9d4e7(group);
}

function function_b7b6ffa8483b3c0b(group_id, instance) {
  if(!isDefined(level.scriptable_groups[group_id])) {
    assertmsg("<dev string:xcc>" + group_id + "<dev string:xf1>");
    return;
  }

  switch (level.commonitem.var_d9665d85ee830b4c) {
    case 1:
      function_cbc237df247ac413();
      break;
    case 2:
      function_9fb437df811b85c6();
      break;
    case 3:
      function_df2d119518956e81();
      break;
    case 4:
      function_7254d4c9c9b6b48a();
      break;
    default:
      break;
  }

  group = level.scriptable_groups[group_id];
  instance.var_ab2694e44d39e483 = group.current_id;
  group.scriptables[instance.var_ab2694e44d39e483] = instance;
  group.current_id++;
  instance callback::callback(#"scriptable_group_addition", group);

  if(level.commonitem.var_8be065896d711ba0) {
    instance.var_67c7b50cd56ec741 = gettime() / 1000;
  }
}

function function_81dce8004dc00087(dangercircleorigin, dangercircleradius, thresholdradius) {
  foreach(group in level.scriptable_groups) {
    var_1dc7286410aa5877 = 0;

    foreach(instance in group.scriptables) {
      if(var_1dc7286410aa5877 == 15) {
        break;
      }

      if(isDefined(instance)) {
        instance.isingas = function_de377264e8bc9b24(instance);
        var_1dc7286410aa5877++;
      }
    }
  }
}

function function_159a35ef54a81e98(dangercircleorigin, dangercircleradius, thresholdradius) {
  foreach(group in level.scriptable_groups) {
    var_1dc7286410aa5877 = 0;

    foreach(instance in group.scriptables) {
      if(var_1dc7286410aa5877 == 15) {
        break;
      }

      if(isDefined(instance)) {
        instance.isingas = function_3a22fefe9b5009fb(instance);
        var_1dc7286410aa5877++;
      }
    }
  }
}

function private function_cbc237df247ac413() {
  weapongroup = level.scriptable_groups["common_items_weapons"];
  var_673b5e7759f87e80 = level.scriptable_groups["common_items_nonweapons"];
  totalcount = weapongroup.scriptables.size + var_673b5e7759f87e80.scriptables.size;

  if(totalcount < level.var_85115ba1660b27ec.maxcount) {
    return;
  }

  var_c50cf94b61b0c9eb = function_cc27c9113d84c33f(var_c50cf94b61b0c9eb, var_673b5e7759f87e80, &function_de377264e8bc9b24);

  if(var_c50cf94b61b0c9eb == level.var_85115ba1660b27ec.batchsize) {
    return;
  }

  var_c50cf94b61b0c9eb = function_cc27c9113d84c33f(var_c50cf94b61b0c9eb, weapongroup, &function_de377264e8bc9b24);

  if(var_c50cf94b61b0c9eb == level.var_85115ba1660b27ec.batchsize) {
    return;
  }

  var_c50cf94b61b0c9eb = function_6bd0688bac81c719(var_c50cf94b61b0c9eb, var_673b5e7759f87e80);

  if(var_c50cf94b61b0c9eb == level.var_85115ba1660b27ec.batchsize) {
    return;
  }

  var_c50cf94b61b0c9eb = function_6bd0688bac81c719(var_c50cf94b61b0c9eb, weapongroup);

  if(var_c50cf94b61b0c9eb == level.var_85115ba1660b27ec.batchsize) {
    return;
  }

  assert(var_c50cf94b61b0c9eb != level.var_85115ba1660b27ec.batchsize, "<dev string:x11a>");
}

function private function_9fb437df811b85c6() {
  weapongroup = level.scriptable_groups["common_items_weapons"];
  var_673b5e7759f87e80 = level.scriptable_groups["common_items_nonweapons"];
  totalcount = weapongroup.scriptables.size + var_673b5e7759f87e80.scriptables.size;

  if(totalcount < level.var_85115ba1660b27ec.maxcount) {
    return;
  }

  var_c50cf94b61b0c9eb = function_6bd0688bac81c719(var_c50cf94b61b0c9eb, var_673b5e7759f87e80);

  if(var_c50cf94b61b0c9eb == level.var_85115ba1660b27ec.batchsize) {
    return;
  }

  var_c50cf94b61b0c9eb = function_6bd0688bac81c719(var_c50cf94b61b0c9eb, weapongroup);

  if(var_c50cf94b61b0c9eb == level.var_85115ba1660b27ec.batchsize) {
    return;
  }

  assert(var_c50cf94b61b0c9eb != level.var_85115ba1660b27ec.batchsize, "<dev string:x176>");
}

function function_50e6dd6d052fdd09(instancetypes) {
  level endon(#"game_ended");

  while(true) {
    var_22128a3dd8c6d0ed = 0;

    foreach(group in level.scriptable_groups) {
      var_22128a3dd8c6d0ed += function_cc27c9113d84c33f(0, group, &function_de377264e8bc9b24, instancetypes);
    }

    if(var_22128a3dd8c6d0ed == 0) {
      break;
    }

    wait 0.5;
  }
}

function private function_df2d119518956e81() {
  var_86799b15d26bf7d8 = level.scriptable_groups["common_items"];

  if(var_86799b15d26bf7d8.scriptables.size < level.var_85115ba1660b27ec.maxcount) {
    return;
  }

  var_c50cf94b61b0c9eb = function_cc27c9113d84c33f(var_c50cf94b61b0c9eb, var_86799b15d26bf7d8, &function_de377264e8bc9b24);

  if(var_c50cf94b61b0c9eb == level.var_85115ba1660b27ec.batchsize) {
    return;
  }

  var_c50cf94b61b0c9eb = function_6bd0688bac81c719(var_c50cf94b61b0c9eb, var_86799b15d26bf7d8);

  if(var_c50cf94b61b0c9eb == level.var_85115ba1660b27ec.batchsize) {
    return;
  }

  assert(var_c50cf94b61b0c9eb != level.var_85115ba1660b27ec.batchsize, "<dev string:x1ca>");
}

function private function_7254d4c9c9b6b48a() {
  var_86799b15d26bf7d8 = level.scriptable_groups["common_items"];

  if(var_86799b15d26bf7d8.scriptables.size < level.var_85115ba1660b27ec.maxcount) {
    return;
  }

  var_c50cf94b61b0c9eb = function_cc27c9113d84c33f(var_c50cf94b61b0c9eb, var_86799b15d26bf7d8, &function_3a22fefe9b5009fb);

  if(var_c50cf94b61b0c9eb == level.var_85115ba1660b27ec.batchsize) {
    return;
  }

  var_c50cf94b61b0c9eb = function_6bd0688bac81c719(var_c50cf94b61b0c9eb, var_86799b15d26bf7d8);

  if(var_c50cf94b61b0c9eb == level.var_85115ba1660b27ec.batchsize) {
    return;
  }

  assert(var_c50cf94b61b0c9eb != level.var_85115ba1660b27ec.batchsize, "<dev string:x21d>");
}

function function_cc27c9113d84c33f(var_d54079001a3e0806 = 0, group, var_bd77011348a39322, var_baa3deaa4abcfde3) {
  var_22128a3dd8c6d0ed = var_d54079001a3e0806;

  foreach(instance in group.scriptables) {
    if(var_22128a3dd8c6d0ed == level.var_85115ba1660b27ec.batchsize) {
      break;
    }

    if(isDefined(instance) && !instance.critical && (!isDefined(var_baa3deaa4abcfde3) || !isDefined(instance.type) || arraycontains(var_baa3deaa4abcfde3, instance.type))) {
      instance.isingas = [[var_bd77011348a39322]](instance);

      if(instance.isingas) {
        if(instance.var_ab2694e44d39e483 == group.current_id - 1 && !isDefined(var_baa3deaa4abcfde3)) {
          break;
        }

        function_17fc683477710789(instance, group, instance.var_ab2694e44d39e483);
        var_22128a3dd8c6d0ed++;
      }
    }
  }

  var_6301c1f6cf9c22f9 = var_22128a3dd8c6d0ed - var_d54079001a3e0806;

  if(level.var_a5a628bfce794894) {
    if(var_6301c1f6cf9c22f9 > 0) {
      level.var_a5a628bfce794894.var_86f31f99e5fd0a4c += 1;
    }

    level.var_a5a628bfce794894.var_ed447719b208673f += var_6301c1f6cf9c22f9;
    level.var_a5a628bfce794894.var_f8e8dd24758b3513 += var_6301c1f6cf9c22f9;
  }

  return var_22128a3dd8c6d0ed;
}

function private function_6bd0688bac81c719(var_d54079001a3e0806 = 0, group) {
  var_22128a3dd8c6d0ed = var_d54079001a3e0806;

  foreach(instance in group.scriptables) {
    if(var_22128a3dd8c6d0ed == level.var_85115ba1660b27ec.batchsize) {
      break;
    }

    if(isDefined(instance) && !instance.critical && !instance.var_22cae40c41e63f97) {
      function_17fc683477710789(instance, group, instance.var_ab2694e44d39e483);
      var_22128a3dd8c6d0ed++;
    }
  }

  var_6301c1f6cf9c22f9 = var_22128a3dd8c6d0ed - var_d54079001a3e0806;

  if(var_6301c1f6cf9c22f9 > 0) {
    level.var_a5a628bfce794894.var_86f31f99e5fd0a4c += 1;
  }

  level.var_a5a628bfce794894.var_ed447719b208673f += var_6301c1f6cf9c22f9;
  return var_22128a3dd8c6d0ed;
}

function private function_17fc683477710789(instance, group, id) {
  instance callback::callback(#"hash_c6a6fbc56f71a3b1", group);

  if(level.commonitem.var_8be065896d711ba0) {
    thread function_e1c8da45f937272c(instance.origin);
    logstring("<dev string:x28a>" + group.group_id + "<dev string:x2a2>" + group.scriptables.size + "<dev string:x2b2>");
    logstring("<dev string:x2bf>" + instance.type + "<dev string:x2f0>" + id + "<dev string:x303>" + group.group_id + "<dev string:x312>" + group.current_id + "<dev string:x331>");
    currenttime = gettime() / 1000;

    if(currenttime - instance.var_67c7b50cd56ec741 < 10) {
      logstring("<dev string:x333>" + instance.type + "<dev string:x361>");
    }
  }

  if(isent(instance)) {
    instance delete();
  } else {
    instance notify(#"death");
    instance freescriptable();
  }

  group.scriptables[id] = undefined;
}

function function_de377264e8bc9b24(instance) {
  if(br_circle_util::function_32ead8efde5943f5()) {
    return false;
  }

  origin = instance.origin;

  if(br_circle_util::function_4c6afbf2b757376a(origin, 0)) {
    return false;
  }

  return !br_circle_util::ispointindangercircle(origin, level.var_ea96217a33eb6457) || br_circle_util::function_4c6afbf2b757376a(origin, 1);
}

function private function_3a22fefe9b5009fb(instance) {
  if(br_circle_util::function_32ead8efde5943f5()) {
    return false;
  }

  origin = instance.origin;

  if(br_circle_util::function_4c6afbf2b757376a(origin, 0)) {
    return false;
  }

  return !br_circle_util::ispointindangercircle(origin);
}

function function_e1c8da45f937272c(origin) {
  level endon(#"hash_b5690f3bb0edd7b");

  while(true) {
    sphere(origin, 10, (1, 0, 0));

    waitframe();
  }
}