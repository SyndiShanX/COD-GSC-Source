/*****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\ob\systems\ob_content_manager.gsc
*****************************************************/

#using scripts\ob\systems\region_difficulty_manager.gsc;
#using scripts\common\utility;

#namespace ob_content_manager;

function private autoexec init() {
  level.var_37ee95c5464d47be = &function_7b78585794aaac1;
}

function function_68099524fad557d0() {
  if(isDefined(level.var_fae6d1257d19cfb)) {
    assertmsg("<dev string:x24>");
    return;
  }

  level.var_fae6d1257d19cfb = spawnStruct();
  level.var_fae6d1257d19cfb.disable = getdvarint(@ "cm_disable", 0);
}

function function_aa3983ed3b4499a2() {
  if(!isDefined(level.var_fae6d1257d19cfb)) {
    function_68099524fad557d0();
  }

  level.var_fae6d1257d19cfb.disable = 1;
}

function function_e0e5e3b272d00553() {
  if(!isDefined(level.var_fae6d1257d19cfb)) {
    function_68099524fad557d0();
  }

  return level.var_fae6d1257d19cfb.disable;
}

function function_7b78585794aaac1(type, instances, spawnfunction) {
  if(!isstring(type)) {
    assertmsg("<dev string:x52>");
    return [];
  }

  if(!isarray(instances)) {
    assertmsg("<dev string:x9d>");
    return [];
  }

  var_7c7820e5a4403c33 = getdvarint(@ "hash_ef289541321ac02", 10);

  if(function_e0e5e3b272d00553()) {
    if(isDefined(spawnfunction)) {
      for(instanceindex = 0; instanceindex < instances.size; instanceindex++) {
        if(instanceindex % var_7c7820e5a4403c33 == 0) {
          waitframe();
        }

        [[spawnfunction]](instances[instanceindex]);
      }
    }

    return instances;
  }

  if(level.var_bb86f77304f193c4.regiondifficultyenabled) {
    var_b9d4e81fd1c91ce7 = [];
    var_b9d4e81fd1c91ce7["difficulty_easy"] = function_c8f4e6359af14767(@ "hash_dabb20898c754898", type, 1000);
    var_b9d4e81fd1c91ce7["difficulty_normal"] = function_c8f4e6359af14767(@ "hash_38145656dc86c56d", type, 1000);
    var_b9d4e81fd1c91ce7["difficulty_hard"] = function_c8f4e6359af14767(@ "hash_f9fd3aae4ac9fb7", type, 1000);
    var_b9d4e81fd1c91ce7["difficulty_darkaether"] = function_c8f4e6359af14767(@ "hash_f0e9cd5a5da0607c", type, 1000);
    var_b9d4e81fd1c91ce7["difficulty5"] = function_c8f4e6359af14767(@ "hash_fbf9adcc738deaf6", type, 1000);
    var_b9d4e81fd1c91ce7["difficulty6"] = function_c8f4e6359af14767(@ "hash_fbf9adcc738deaf6", type, 1000);
    var_5c93774efbec0ec5 = [];
    var_5c93774efbec0ec5["difficulty_easy"] = 0;
    var_5c93774efbec0ec5["difficulty_normal"] = 0;
    var_5c93774efbec0ec5["difficulty_hard"] = 0;
    var_5c93774efbec0ec5["difficulty_darkaether"] = 0;
    var_5c93774efbec0ec5["difficulty5"] = 0;
    var_5c93774efbec0ec5["difficulty6"] = 0;
    regions = region_difficulty_manager::function_663da53b4e5a434c();
    var_61085ef0a634d191 = function_c8f4e6359af14767(@ "cm_max_region", type, 1000);
    var_8028bccc4e2328e9 = [];

    foreach(region in regions) {
      regiondifficulty = region_difficulty_manager::function_d2213de17e7b3faf(region);

      if(var_5c93774efbec0ec5[regiondifficulty] >= var_b9d4e81fd1c91ce7[regiondifficulty]) {
        continue;
      }

      var_8028bccc4e2328e9[var_8028bccc4e2328e9.size] = region;
      var_5c93774efbec0ec5[regiondifficulty]++;

      if(var_8028bccc4e2328e9.size >= var_61085ef0a634d191) {
        break;
      }
    }

    regions = var_8028bccc4e2328e9;
    var_c97f4fb1a7665df5 = [];

    foreach(region in regions) {
      var_c97f4fb1a7665df5[region.index] = 0;
    }

    var_72875d193357db93 = function_c8f4e6359af14767(@ "hash_6032db8987c45dac", type, 1000);
    var_5d3db2d4ecc1b9fa = [];
    var_5d3db2d4ecc1b9fa["difficulty_easy"] = function_c8f4e6359af14767(@ "hash_4223258f9cd27738", type, 1000);
    var_5d3db2d4ecc1b9fa["difficulty_normal"] = function_c8f4e6359af14767(@ "hash_20d31e298a7c480d", type, 1000);
    var_5d3db2d4ecc1b9fa["difficulty_hard"] = function_c8f4e6359af14767(@ "hash_2ba1577e853f4dd7", type, 1000);
    var_5d3db2d4ecc1b9fa["difficulty_darkaether"] = function_c8f4e6359af14767(@ "hash_e6f6531887272c1c", type, 1000);
    var_5d3db2d4ecc1b9fa["difficulty5"] = function_c8f4e6359af14767(@ "hash_cbd25f21e04d1d16", type, 1000);
    var_5d3db2d4ecc1b9fa["difficulty6"] = function_c8f4e6359af14767(@ "hash_cbd25f21e04d1d16", type, 1000);
    var_4398f86b2eb07ee2 = [];
    var_4398f86b2eb07ee2["difficulty_easy"] = 0;
    var_4398f86b2eb07ee2["difficulty_normal"] = 0;
    var_4398f86b2eb07ee2["difficulty_hard"] = 0;
    var_4398f86b2eb07ee2["difficulty_darkaether"] = 0;
    var_4398f86b2eb07ee2["difficulty5"] = 0;
    var_4398f86b2eb07ee2["difficulty6"] = 0;
  }

  maxtotal = function_c8f4e6359af14767(@ "cm_max", type, 1000);
  var_31fe0f43cf0b0237 = function_c8f4e6359af14767(@ "cm_min_distance", type, 1000);
  var_b79e61b65b92d67 = var_31fe0f43cf0b0237 * var_31fe0f43cf0b0237;
  spawnedinstances = [];
  instances = utility::array_randomize(instances);

  for(instanceindex = 0; instanceindex < instances.size; instanceindex++) {
    if(instanceindex % var_7c7820e5a4403c33 == 0) {
      waitframe();
    }

    instance = instances[instanceindex];

    if(spawnedinstances.size >= maxtotal) {
      break;
    }

    if(level.var_bb86f77304f193c4.regiondifficultyenabled) {
      region = region_difficulty_manager::function_f9fbb630598afdc7(instance.origin);

      if(!isDefined(region)) {
        continue;
      }

      if(!isDefined(var_c97f4fb1a7665df5[region.index]) || var_c97f4fb1a7665df5[region.index] >= var_72875d193357db93) {
        continue;
      }

      regiondifficulty = region_difficulty_manager::function_d2213de17e7b3faf(region);

      if(var_4398f86b2eb07ee2[regiondifficulty] >= var_5d3db2d4ecc1b9fa[regiondifficulty]) {
        continue;
      }
    }

    var_e0e53c794c8ac628 = 0;

    for(var_ca642b34e8030830 = 0; var_ca642b34e8030830 < spawnedinstances.size; var_ca642b34e8030830++) {
      if(distance2dsquared(instance.origin, spawnedinstances[var_ca642b34e8030830].origin) < var_b79e61b65b92d67) {
        var_e0e53c794c8ac628 = 1;
        break;
      }
    }

    if(var_e0e53c794c8ac628) {
      continue;
    }

    if(isDefined(level.aether_storm) && isDefined(level.aether_storm.var_ddadcc992aaf985) && isvector(level.aether_storm.starting_origin)) {
      distancesquared = distance2dsquared(level.aether_storm.starting_origin, instance.origin);
      var_58a3187fd79e84ce = squared(max(level.aether_storm.var_ddadcc992aaf985, 0));

      if(distancesquared <= var_58a3187fd79e84ce) {
        continue;
      }
    }

    if(level.var_bb86f77304f193c4.regiondifficultyenabled) {
      var_c97f4fb1a7665df5[region.index]++;
      var_4398f86b2eb07ee2[regiondifficulty]++;
    }

    if(isDefined(spawnfunction)) {
      [[spawnfunction]](instance);
    }

    spawnedinstances[spawnedinstances.size] = instance;
  }

  return spawnedinstances;
}

function private function_c8f4e6359af14767(dvar, type, defaultvalue) {
  var_4ec83e9fa479336b = hashcat(dvar, "__" + type);

  if(isdvardefined(var_4ec83e9fa479336b)) {
    return getdvarint(var_4ec83e9fa479336b);
  }

  return getdvarint(dvar, defaultvalue);
}