/************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\rewards\reward_cache_settings.gsc
************************************************************/

#using script_159e727e83aed322;
#using scripts\common\rewards\reward_cache;

#namespace reward_cache_settings;

function function_30b01f7700d12b96(bundlename) {
  bundlestruct = getscriptbundle(hashcat(%"rewardcache:", bundlename));

  if(!isDefined(bundlestruct)) {
    assertmsg("<dev string:x24>" + bundlename + "<dev string:x45>");
    return;
  }

  return function_5bf529a4289db099(bundlestruct);
}

function function_5bf529a4289db099(bundlestruct) {
  var_799e7804a717e759 = bundle_rewardcache::function_e260208d36d45f87(bundlestruct);
  interactionpointscriptablename = bundle_rewardcache::function_23fc4be9b3177424(bundlestruct);
  lootcachescriptablename = bundle_rewardcache::function_37b8aee93c29abec(bundlestruct);
  var_94132b2c5008d349 = reward_cache::function_74471f8245ac348c(var_799e7804a717e759, 0);
  var_8b555827f1fb0bf0 = reward_cache::function_74471f8245ac348c(interactionpointscriptablename, 1);
  var_41001281e434e29a = reward_cache::function_74471f8245ac348c(lootcachescriptablename, 2);
  struct = function_86b3b63e156acaf7(bundle_rewardcache::function_9b30144f35838d02(bundlestruct), bundle_rewardcache::function_d5b246809c38148a(bundlestruct), var_94132b2c5008d349, var_8b555827f1fb0bf0, var_41001281e434e29a);
  return struct;
}

function function_86b3b63e156acaf7(objectivemarkerbundlename, objectivemarkerzoffset, var_94132b2c5008d349, var_8b555827f1fb0bf0, var_41001281e434e29a) {
  struct = spawnStruct();
  struct.var_ed9af280ad7bd97c = 1;
  struct.objectivemarkerbundlename = objectivemarkerbundlename;
  struct.objectivemarkerzoffset = objectivemarkerzoffset;
  struct.var_94132b2c5008d349 = var_94132b2c5008d349;
  struct.var_8b555827f1fb0bf0 = var_8b555827f1fb0bf0;
  struct.var_41001281e434e29a = var_41001281e434e29a;
  struct.var_e8df3d15a9262e76 = undefined;
  return struct;
}

function getobjectivemarkerbundlename(rewardcachesettings) {
  if(isDefined(rewardcachesettings)) {
    return rewardcachesettings.objectivemarkerbundlename;
  }
}

function function_951d16c76d05ac34(rewardcachesettings) {
  if(isDefined(rewardcachesettings)) {
    return rewardcachesettings.objectivemarkerzoffset;
  }
}

function function_d5a2c090a6cf9fdd(rewardcachesettings) {
  if(isDefined(rewardcachesettings)) {
    return rewardcachesettings.var_94132b2c5008d349;
  }
}

function function_6c5d8e4be0979384(rewardcachesettings) {
  if(isDefined(rewardcachesettings)) {
    return rewardcachesettings.var_8b555827f1fb0bf0;
  }
}

function function_94deaff283e30496(rewardcachesettings) {
  if(isDefined(rewardcachesettings)) {
    return rewardcachesettings.var_41001281e434e29a;
  }
}

function function_bf5102d23412c9fa(rewardcachesettings) {
  if(isDefined(rewardcachesettings)) {
    return rewardcachesettings.var_e8df3d15a9262e76;
  }
}

function function_d1085ce094e377e(rewardcachesettings, boolvaluetoset) {
  if(isDefined(rewardcachesettings)) {
    rewardcachesettings.var_e8df3d15a9262e76 = boolvaluetoset;
  }
}

#namespace namespace_15dfbdeb8b2ff6b9;

function function_73b34e1d8c583b0d(bundlename) {
  bundlestruct = getscriptbundle(hashcat(%"hash_2ad645e0d0c60ba7", bundlename));

  if(!isDefined(bundlestruct)) {
    assertmsg("<dev string:x5a>" + bundlename + "<dev string:x45>");
    return;
  }

  return function_7d96f9640c446bd3(bundlestruct);
}

function function_7d96f9640c446bd3(var_bcf1771c5e3ca245, var_e2ea97666fd35a94) {
  struct = function_604c70eb43095f69(namespace_8e6ef44222999fac::function_a5de17fb37fe8a9e(var_bcf1771c5e3ca245), namespace_8e6ef44222999fac::function_f831b0d8640be65b(var_bcf1771c5e3ca245), namespace_8e6ef44222999fac::function_f276f67dab4c31a3(var_bcf1771c5e3ca245), namespace_8e6ef44222999fac::function_eaca57655e891af6(var_bcf1771c5e3ca245), namespace_8e6ef44222999fac::function_a37a850d9f190f59(var_bcf1771c5e3ca245), namespace_8e6ef44222999fac::function_f06d205ee72b25bc(var_bcf1771c5e3ca245), var_e2ea97666fd35a94);
  return struct;
}

function function_604c70eb43095f69(despawndistance, despawntimerseconds, despawntriggerdelayseconds, despawnwhenempty, objectivemarkervisibilitydistance, spawndelayseconds, var_e2ea97666fd35a94 = 1) {
  struct = spawnStruct();
  struct.var_3a206bc82beee5c6 = 1;
  struct.despawndistance = despawndistance;
  struct.despawntimerseconds = despawntimerseconds;
  struct.despawntriggerdelayseconds = despawntriggerdelayseconds;
  struct.despawnwhenempty = despawnwhenempty;
  struct.objectivemarkervisibilitydistance = objectivemarkervisibilitydistance;
  struct.spawndelayseconds = spawndelayseconds;

  if(var_e2ea97666fd35a94) {
    function_66dbba235a7147ab(struct);
  }

  return struct;
}

function getdespawndistance(rewardcachebehaviorsettings) {
  if(isDefined(rewardcachebehaviorsettings)) {
    return rewardcachebehaviorsettings.despawndistance;
  }
}

function function_3b032208530a328e(rewardcachebehaviorsettings) {
  if(isDefined(rewardcachebehaviorsettings)) {
    return rewardcachebehaviorsettings.despawntimerseconds;
  }
}

function function_5934560c8b643240(rewardcachebehaviorsettings) {
  if(isDefined(rewardcachebehaviorsettings)) {
    return rewardcachebehaviorsettings.despawntriggerdelayseconds;
  }
}

function function_1ea817783d320429(rewardcachebehaviorsettings) {
  if(isDefined(rewardcachebehaviorsettings)) {
    return rewardcachebehaviorsettings.despawnwhenempty;
  }
}

function function_5874e3ceb9d44ec4(rewardcachebehaviorsettings) {
  if(isDefined(rewardcachebehaviorsettings)) {
    return rewardcachebehaviorsettings.objectivemarkervisibilitydistance;
  }
}

function getspawndelayseconds(rewardcachebehaviorsettings) {
  if(isDefined(rewardcachebehaviorsettings)) {
    return rewardcachebehaviorsettings.spawndelayseconds;
  }
}

function private function_66dbba235a7147ab(rewardcachebehaviorsettings) {
  function_5fe14c0b36daa65e(rewardcachebehaviorsettings);
  function_a49156cde5c1e01b(rewardcachebehaviorsettings);
  function_97dc74024c9ccd63(rewardcachebehaviorsettings);
  function_d1042df75203f5b6(rewardcachebehaviorsettings);
  function_73dc2eb031fe3219(rewardcachebehaviorsettings);
  function_3901a07ff65fd77c(rewardcachebehaviorsettings);
}

function private function_73dc2eb031fe3219(rewardcachebehaviorsettings) {
  objectivemarkervisibilitydistance = function_5874e3ceb9d44ec4(rewardcachebehaviorsettings);
  validationcondition = objectivemarkervisibilitydistance > 0;

  if(!validationcondition) {
    rewardcachebehaviorsettings.objectivemarkervisibilitydistance = 7500;
  }
}

function private function_97dc74024c9ccd63(rewardcachebehaviorsettings) {
  despawntriggerdelayseconds = rewardcachebehaviorsettings.despawntriggerdelayseconds;
  validationcondition = despawntriggerdelayseconds >= 0;

  if(!validationcondition) {
    rewardcachebehaviorsettings.despawntriggerdelayseconds = 5;
  }
}

function private function_d1042df75203f5b6(rewardcachebehaviorsettings) {
  despawnwhenempty = rewardcachebehaviorsettings.despawnwhenempty;
  validationcondition = isDefined(despawnwhenempty);

  if(!validationcondition) {
    rewardcachebehaviorsettings.despawnwhenempty = 0;
  }
}

function private function_a49156cde5c1e01b(rewardcachebehaviorsettings) {
  despawntimerseconds = rewardcachebehaviorsettings.despawntimerseconds;
  validationcondition = isDefined(despawntimerseconds);

  if(!validationcondition) {
    rewardcachebehaviorsettings.despawntimerseconds = 180;
  }
}

function private function_5fe14c0b36daa65e(rewardcachebehaviorsettings) {
  despawndistance = rewardcachebehaviorsettings.despawndistance;
  validationcondition = despawndistance > 0;

  if(!validationcondition) {
    rewardcachebehaviorsettings.despawndistance = 12500;
  }
}

function private function_3901a07ff65fd77c(rewardcachebehaviorsettings) {
  spawndelayseconds = rewardcachebehaviorsettings.spawndelayseconds;
  validationcondition = spawndelayseconds >= 0;

  if(!validationcondition) {
    rewardcachebehaviorsettings.spawndelayseconds = 0;
  }
}

#namespace namespace_d2aa328dc866256c;

function function_5e18091e9e0bd7e0(origin, angles, var_c786523ebe9c85c0, var_e9aeea7e0ebb0b56, var_f83c775d5ca290e7, var_b4cc49efb805e0ad) {
  struct = spawnStruct();
  struct.origin = origin;
  struct.angles = angles;
  struct.var_c786523ebe9c85c0 = var_c786523ebe9c85c0 ?? 0;
  struct.var_e9aeea7e0ebb0b56 = var_e9aeea7e0ebb0b56 ?? 100;
  struct.var_f83c775d5ca290e7 = var_f83c775d5ca290e7 ?? 1;
  struct.var_b4cc49efb805e0ad = var_b4cc49efb805e0ad ?? 0;
  return struct;
}

function getplacementorigin(rewardcacheplacementstruct) {
  if(isDefined(rewardcacheplacementstruct)) {
    return rewardcacheplacementstruct.origin;
  }
}

function function_a8eeb78f35811f89(rewardcacheplacementstruct) {
  if(isDefined(rewardcacheplacementstruct)) {
    return rewardcacheplacementstruct.angles;
  }
}

function function_b1657d4dc2601384(rewardcacheplacementstruct) {
  if(isDefined(rewardcacheplacementstruct)) {
    return rewardcacheplacementstruct.var_c786523ebe9c85c0;
  }
}

function function_ddb9d24a4c20769e(rewardcacheplacementstruct) {
  if(isDefined(rewardcacheplacementstruct)) {
    return rewardcacheplacementstruct.var_e9aeea7e0ebb0b56;
  }
}

function function_12c151c4aad6a1af(rewardcacheplacementstruct) {
  if(isDefined(rewardcacheplacementstruct)) {
    return rewardcacheplacementstruct.var_f83c775d5ca290e7;
  }
}

function function_da4e4df9e44f22a5(rewardcacheplacementstruct) {
  if(isDefined(rewardcacheplacementstruct)) {
    return rewardcacheplacementstruct.var_b4cc49efb805e0ad;
  }
}