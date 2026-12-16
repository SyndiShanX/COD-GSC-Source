/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_599653855a4317f1.gsc
**********************************************/

#using script_12443be69148a4fa;
#using script_1924b557dd30ebee;
#using script_1f9db1ea1ffd6741;
#using script_299b5dbadaf2b146;
#using script_45583617ae826370;
#using script_4cf6e8a5c419dee5;
#using script_68fc38d757ac68d3;
#using script_7439d62b3781dc9f;
#using script_75e52fe033895595;
#using script_770669934978bef0;
#using script_79e727c8633026e2;
#using scripts\common\utility;
#using scripts\common\vehicle_spawn;
#using scripts\mp\flags;
#using scripts\mp\matchdata;

#namespace namespace_7d364f5c25c0e483;

function function_b20a9b3532ebf922() {
  if(function_9ad9cb8f9a72e86c()) {
    level thread function_c082b4acd2eafc3d();
  }

  utility::registersharedfunc(#"logging", #"addevent", &function_da3c97d1c3fcb277);
  setdvarifuninitialized(@ "hash_9f23e8d498251b68", 0);

  while(!isDefined(level.struct_class_names)) {
    waitframe();
  }

  while(true) {
    if(getdvarint(@ "hash_9f23e8d498251b68", 0) == 1) {
      setDvar(@ "hash_9f23e8d498251b68", 0);
      function_60c56b44dbe3562f();
    }

    waitframe();
  }
}

function private function_c082b4acd2eafc3d() {
  level endon(#"game_ended");
  waitframe();

  while(!flags::gameflagexists("<dev string:x24>")) {
    waitframe();
  }

  flags::gameflagwait("<dev string:x24>");
  wait 5;
  fileid = openfile("<dev string:x32>" + matchdata::getmatchstarttimeutc() + "<dev string:x5b>", "<dev string:x60>");
  linenum = 0;

  foreach(stringlist in [function_7b647322f0855416(1), function_e18b39342fae0f3d(1), function_4490e63e222073f4(), level.var_9568bc294f8516b0]) {
    foreach(string in stringlist) {
      linenum++;
      fprintln(fileid, string);

      if(linenum > 2500) {
        linenum = 0;
        waitframe();
      }
    }
  }

  fileid = closefile(fileid);
  level.var_643b2685e70f4b6d = 1;
  level.var_9568bc294f8516b0 = undefined;
}

function function_da3c97d1c3fcb277(identifier, classname, script_noteworthy, model, targetname, target, poi, origin) {
  if(function_9ad9cb8f9a72e86c()) {
    if(!isDefined(level.var_9568bc294f8516b0)) {
      level.var_9568bc294f8516b0 = [];
    }

    level.var_9568bc294f8516b0[level.var_9568bc294f8516b0.size] = function_9baa28f3ab6e1341(identifier) + function_452dda2303628275(gettime()) + function_825f0b882f5dedbd(classname) + function_c19de4bbb8b968a2(script_noteworthy) + function_151d3291017b0823(model) + function_c03d5552a9cbb468(targetname) + function_7ee1762e5e805553(target) + function_a7be8b2ca84f6292(poi) + function_8f1d8af21717ee2c(origin);
  }
}

function private function_9ad9cb8f9a72e86c() {
  return getdvarint(@ "hash_1a2b4309113c3e63", 0) == 1 && !level.var_643b2685e70f4b6d;
}

function private function_4490e63e222073f4() {
  strings = [];
  lootcount = getlootspawnpointcount();
  linenum = 0;

  for(i = 0; i < lootcount; i++) {
    loot = getlootspawnpoint(i);

    if(!loot.game_extrainfo) {
      continue;
    }

    if(loot.type == 0) {
      strings[strings.size] = "<dev string:x66>" + function_8f1d8af21717ee2c(loot.origin);
    } else if(loot.type == 1) {
      strings[strings.size] = "<dev string:x8e>" + function_8f1d8af21717ee2c(loot.origin);
    }

    linenum++;

    if(linenum > 2500) {
      linenum = 0;
      waitframe();
    }
  }

  return strings;
}

function private function_60c56b44dbe3562f() {
  fileid = openfile("<dev string:xb7>" + "<dev string:xce>" + matchdata::getmatchstarttimeutc() + "<dev string:x5b>", "<dev string:x60>");
  funcs = [ &function_7b647322f0855416, &function_e18b39342fae0f3d, &function_d52409d981937562, &function_5286d6d9a3cb23e4, &function_485eeffeefc88acf, &function_158947764fbe1b23, &function_9ec34166f0b1f88a, &function_d120e92ba0ae275b, &function_c0ad2c307af4056c, &function_1e2a974650803205, &function_c08b65c9bfeb7e0b, &function_1a2719733138f3d1, &function_e7c005e7e7f259e6, &function_bf65566024b954e2];
  linenum = 0;

  foreach(func in funcs) {
    foreach(string in [[func]]()) {
      fprintln(fileid, string);
      linenum++;

      if(linenum % 2500 == 0) {
        waitframe();
      }
    }
  }

  fileid = closefile(fileid);
}

function private function_d52409d981937562() {
  startpointstrings = [];

  foreach(startpoint in utility::getStructArray("<dev string:xe4>", "<dev string:xf8>")) {
    startpointstrings[startpointstrings.size] = "<dev string:x10a>" + "<dev string:xe4>" + "<dev string:x146>" + function_a7be8b2ca84f6292(startpoint.script_poi) + function_8f1d8af21717ee2c(startpoint.origin);
  }

  for(i = 1; utility::getStructArray("<dev string:x14d>" + i, "<dev string:xf8>").size > 0; i++) {
    foreach(startpoint in utility::getStructArray("<dev string:x14d>" + i, "<dev string:xf8>")) {
      startpointstrings[startpointstrings.size] = "<dev string:x16d>" + i + "<dev string:x185>" + "<dev string:xe4>" + i + "<dev string:x146>" + function_a7be8b2ca84f6292(startpoint.script_poi) + function_8f1d8af21717ee2c(startpoint.origin);
    }
  }

  return startpointstrings;
}

function private function_5286d6d9a3cb23e4() {
  var_c7b428311a7125fc = [];

  foreach(exfil in utility::getStructArray("<dev string:x1b1>", "<dev string:xf8>")) {
    var_c7b428311a7125fc[var_c7b428311a7125fc.size] = "<dev string:x1c5>" + "<dev string:x1b1>" + "<dev string:x146>" + function_a7be8b2ca84f6292(exfil.script_poi) + function_8f1d8af21717ee2c(exfil.origin);
  }

  for(i = 1; utility::getStructArray("<dev string:x20a>" + i, "<dev string:xf8>").size > 0; i++) {
    foreach(exfil in utility::getStructArray("<dev string:x20a>" + i, "<dev string:xf8>")) {
      var_c7b428311a7125fc[var_c7b428311a7125fc.size] = "<dev string:x221>" + i + "<dev string:x185>" + "<dev string:x20a>" + i + "<dev string:x146>" + function_a7be8b2ca84f6292(exfil.script_poi) + function_8f1d8af21717ee2c(exfil.origin);
    }
  }

  return var_c7b428311a7125fc;
}

function private function_485eeffeefc88acf() {
  uavstrings = [];

  foreach(uav in utility::getStructArray("<dev string:x23c>", "<dev string:x246>")) {
    uavstrings[uavstrings.size] = "<dev string:x251>" + function_a7be8b2ca84f6292(uav.script_poi) + function_8f1d8af21717ee2c(uav.origin);
  }

  return uavstrings;
}

function private function_9ec34166f0b1f88a() {
  var_8937b899b4009442 = [];

  foreach(fortress in utility::getStructArray("<dev string:x2b3>", "<dev string:x246>")) {
    var_8937b899b4009442[var_8937b899b4009442.size] = "<dev string:x2bc>" + fortress.script_noteworthy + "<dev string:x2fb>" + fortress.target + "<dev string:x31a>" + function_8f1d8af21717ee2c(fortress.origin);
  }

  return var_8937b899b4009442;
}

function private function_d120e92ba0ae275b() {
  var_b054c1155e44d23f = [];

  foreach(zoneindex in level.var_46f30051a3b6b270) {
    zoneinfo = function_4e52a812b6d1d965(zoneindex);

    if(zoneinfo.var_ad229101f9cc0793) {
      var_b054c1155e44d23f[var_b054c1155e44d23f.size] = "<dev string:x31d>" + zoneinfo.name + "<dev string:x356>" + function_8f1d8af21717ee2c(zoneinfo.midpoint);
    }
  }

  return var_b054c1155e44d23f;
}

function private function_c0ad2c307af4056c() {
  var_9d7ccf59bbf905c = [];

  foreach(buystation in utility::getStructArray("<dev string:x35f>", "<dev string:x246>")) {
    var_9d7ccf59bbf905c[var_9d7ccf59bbf905c.size] = "<dev string:x36b>" + function_a7be8b2ca84f6292(buystation.script_poi) + function_8f1d8af21717ee2c(buystation.origin);
  }

  return var_9d7ccf59bbf905c;
}

function private function_1e2a974650803205() {
  var_f8416ed24e0cc251 = [];

  foreach(gasstation in utility::getStructArray("<dev string:x3e3>", "<dev string:x246>")) {
    var_f8416ed24e0cc251[var_f8416ed24e0cc251.size] = "<dev string:x3ef>" + function_a7be8b2ca84f6292(gasstation.script_poi) + function_8f1d8af21717ee2c(gasstation.origin);
  }

  foreach(gasstation in utility::getStructArray("<dev string:x43b>", "<dev string:x246>")) {
    var_f8416ed24e0cc251[var_f8416ed24e0cc251.size] = "<dev string:x44e>" + function_a7be8b2ca84f6292(gasstation.script_poi) + function_8f1d8af21717ee2c(gasstation.origin);
  }

  return var_f8416ed24e0cc251;
}

function private function_c08b65c9bfeb7e0b() {
  reinforcestrings = [];

  foreach(node in utility::getStructArray("<dev string:x4a8>", "<dev string:xf8>")) {
    reinforcestrings[reinforcestrings.size] = "<dev string:x4b4>" + function_c03d5552a9cbb468(node.targetname) + "<dev string:x31a>" + function_a7be8b2ca84f6292(node.script_poi) + function_8f1d8af21717ee2c(node.origin);
  }

  return reinforcestrings;
}

function private function_1a2719733138f3d1() {
  var_6198537893417e39 = [];

  foreach(vehicleref, vehicledata in level.var_a7bf93687486b5ba) {
    if(!isstring(vehicleref)) {
      continue;
    }

    foreach(spawnstruct in vehicle_spawn::function_8edce56318b85be7(vehicleref)) {
      vehicletype = spawnstruct.vehicletype;

      if(!isDefined(vehicletype)) {
        vehicletype = vehicleref;
      }

      var_6198537893417e39[var_6198537893417e39.size] = "<dev string:x520>" + vehicletype + "<dev string:x52c>" + vehicletype + "<dev string:x31a>" + function_151d3291017b0823(vehicledata.model) + "<dev string:x146>" + function_8f1d8af21717ee2c(spawnstruct.origin);
    }
  }

  return var_6198537893417e39;
}

function private function_e7c005e7e7f259e6() {
  struct = spawnStruct();
  struct.strings = [];
  getaiarraystrings(level.firstkillfoddernodes, struct, "<dev string:x538>");
  getaiarraystrings(level.looseguardnodes, struct, "<dev string:x54a>");
  getaiarraystrings(level.var_97796c8ddfa2ed4a, struct, "<dev string:x550>");
  getaiarraystrings(utility::getStructArray("<dev string:x558>", "<dev string:xf8>"), struct, "<dev string:x56e>");

  foreach(path in level.patrolpaths) {
    getaiarraystrings(path.path, struct, "<dev string:x57c>");
  }

  return struct.strings;
}

function private getaiarraystrings(array, struct, identifier) {
  foreach(node in array) {
    struct.strings[struct.strings.size] = "<dev string:x520>" + identifier + "<dev string:x588>" + function_c19de4bbb8b968a2(node.script_noteworthy) + "<dev string:x31a>" + function_c03d5552a9cbb468(node.targetname) + function_7ee1762e5e805553(node.target) + function_a7be8b2ca84f6292(node.script_poi) + function_8f1d8af21717ee2c(node.origin);
  }
}

function private function_bf65566024b954e2() {
  strings = [];
  lootcount = getlootspawnpointcount();
  linenum = 0;

  for(i = 0; i < lootcount; i++) {
    loot = getlootspawnpoint(i);

    if(loot.type == 0) {
      strings[strings.size] = "<dev string:x5a1>" + function_8f1d8af21717ee2c(loot.origin);
    } else if(loot.type == 1) {
      strings[strings.size] = "<dev string:x5c2>" + function_8f1d8af21717ee2c(loot.origin);
    }

    linenum++;

    if(linenum > 2500) {
      linenum = 0;
      waitframe();
    }
  }

  return strings;
}

function private function_158947764fbe1b23() {
  activitystrings = [];
  activityfuncs = [];
  activityfuncs["<dev string:x5e4>"] = &namespace_521b355ce75f6eac::function_746bdfc760ec9b18;
  activityfuncs["<dev string:x5e8>"] = &namespace_4c5dd9edb2d6e4a8::function_746bdfc760ec9b18;
  activityfuncs["<dev string:x5ef>"] = &namespace_9db1e12416591c99::function_746bdfc760ec9b18;
  activityfuncs["<dev string:x5f4>"] = &namespace_76299fb251d3aacd::function_746bdfc760ec9b18;
  activityfuncs["<dev string:x5f9>"] = &namespace_1ff0dda307309968::function_746bdfc760ec9b18;
  activityfuncs["<dev string:x5ff>"] = &namespace_5ab652de57e3c043::function_746bdfc760ec9b18;
  activityfuncs["<dev string:x604>"] = &namespace_137eb3a00b0ea8c6::function_746bdfc760ec9b18;
  activityfuncs["<dev string:x608>"] = &namespace_87e5a35991b973ad::function_746bdfc760ec9b18;
  activityfuncs["<dev string:x610>"] = &namespace_a7cd3da1542a2432::function_746bdfc760ec9b18;
  activityfuncs["<dev string:x615>"] = &namespace_b0d5e7f43c6af238::function_746bdfc760ec9b18;
  activityfuncs["<dev string:x622>"] = &namespace_84d989e8789e6a05::function_746bdfc760ec9b18;

  foreach(name, func in activityfuncs) {
    foreach(node in [[func]]()) {
      activitystrings[activitystrings.size] = function_e30de8569abdf322(node, name);

      if(activitystrings.size % 2500 == 0) {
        waitframe();
      }
    }
  }

  return activitystrings;
}

function private function_e30de8569abdf322(node, name) {
  return "<dev string:x520>" + name + "<dev string:x62f>" + name + function_c19de4bbb8b968a2(node.script_noteworthy) + function_151d3291017b0823(node.model) + function_c03d5552a9cbb468(node.targetname) + "<dev string:x31a>" + function_a7be8b2ca84f6292(node.script_poi) + function_8f1d8af21717ee2c(node.origin);
}

function private function_7b647322f0855416(includetime) {
  return ["<dev string:x644>" + (istrue(includetime) ? "<dev string:x658>" : "<dev string:x660>") + "<dev string:x52c>" + 2 + "<dev string:x661>"];
}

function private function_e18b39342fae0f3d(includetime) {
  assert(isDefined(level.mapcorners) && isDefined(level.minimapmaterial));
  strings = [];

  foreach(corner in level.mapcorners) {
    strings[strings.size] = "<dev string:x671>" + (includetime ? "<dev string:x658>" : "<dev string:x660>") + "<dev string:x52c>" + level.minimapmaterial + "<dev string:x68b>" + function_8f1d8af21717ee2c(corner.origin);
  }

  return strings;
}

function private function_9baa28f3ab6e1341(identifier) {
  if(isDefined(identifier)) {
    return ("<dev string:x520>" + identifier);
  }

  return "<dev string:x696>";
}

function private function_452dda2303628275(timestep) {
  if(isDefined(timestep)) {
    return ("<dev string:x698>" + timestep);
  }

  return "<dev string:x31a>";
}

function private function_825f0b882f5dedbd(classname) {
  if(isDefined(classname)) {
    return ("<dev string:x52c>" + classname);
  }

  return "<dev string:x31a>";
}

function private function_c19de4bbb8b968a2(script_noteworthy) {
  if(isDefined(script_noteworthy)) {
    return ("<dev string:x69f>" + script_noteworthy);
  }

  return "<dev string:x31a>";
}

function private function_151d3291017b0823(model) {
  if(isDefined(model)) {
    return ("<dev string:x6b3>" + model);
  }

  return "<dev string:x31a>";
}

function private function_c03d5552a9cbb468(targetname) {
  if(isDefined(targetname)) {
    return ("<dev string:x6bb>" + targetname);
  }

  return "<dev string:x31a>";
}

function private function_7ee1762e5e805553(target) {
  if(isDefined(target)) {
    return ("<dev string:x6c8>" + target);
  }

  return "<dev string:x31a>";
}

function private function_8f1d8af21717ee2c(origin) {
  assert(isDefined(origin));
  return "<dev string:x6d1>" + origin[0] + "<dev string:x6d1>" + origin[1] + "<dev string:x6d1>" + origin[2];
}

function private function_a7be8b2ca84f6292(poi) {
  if(isDefined(poi)) {
    return ("<dev string:x6d3>" + poi);
  }

  return "<dev string:x31a>";
}

# /