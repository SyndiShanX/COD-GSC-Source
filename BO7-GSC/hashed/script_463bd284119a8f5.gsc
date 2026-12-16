/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_463bd284119a8f5.gsc
*********************************************/

#using script_2231df0146ba39c;
#using script_33cd8a7250381109;
#using script_353e34c229ca1589;
#using scripts\common\utility;

#namespace namespace_494f7b8cc7ba6ea7;

function init() {
  if(level.var_b5887d2493fadea5) {
    return;
  }

  level.var_b5887d2493fadea5 = spawnStruct();
  function_4c996ce225c8d2c5();
  level thread function_e2a659fdbfe68e12();
  level thread function_4f586958093486b9();
}

function function_2114675f9ffa581c(var_7f818f2478ec31c) {
  config = level.var_b5887d2493fadea5.config;
  state = level.var_b5887d2493fadea5.state;
  regionname = config.var_ba4384943f39b4c5[var_7f818f2478ec31c];

  if(!isDefined(regionname)) {
    return;
  }

  state.var_cc14bec5b48b3733--;
  state.var_cc14bec5b48b3733 = max(0, state.var_cc14bec5b48b3733);
  state.var_d05ae32d0c9bd66++;
  state.var_51f07495a9edda7b[regionname].var_5b110820daa2b673++;
  logstring("[SKIRMISH_OD] Objective activated on " + var_7f818f2478ec31c + " (Active: " + state.var_d05ae32d0c9bd66 + ", Pending: " + state.var_cc14bec5b48b3733 + ", Total: " + state.var_d05ae32d0c9bd66 + state.var_cc14bec5b48b3733 + ")");
  state.var_51f07495a9edda7b[regionname].lastspawntime = gettime();
}

function function_57c69d94c84eb0cb(var_7f818f2478ec31c, var_50a7e9d368b47e7d = 0) {
  config = level.var_b5887d2493fadea5.config;
  state = level.var_b5887d2493fadea5.state;
  regionname = config.var_ba4384943f39b4c5[var_7f818f2478ec31c];

  if(!isDefined(regionname)) {
    return;
  }

  state.var_d05ae32d0c9bd66--;
  state.var_51f07495a9edda7b[regionname].var_5b110820daa2b673--;
  logstring("[SKIRMISH_OD] Objective completed on " + var_7f818f2478ec31c + " (Active: " + state.var_d05ae32d0c9bd66 + ", Pending: " + state.var_cc14bec5b48b3733 + ", Total: " + state.var_d05ae32d0c9bd66 + state.var_cc14bec5b48b3733 + ")");
  state.var_d05ae32d0c9bd66 = max(0, state.var_d05ae32d0c9bd66);
  state.var_51f07495a9edda7b[regionname].var_5b110820daa2b673 = max(0, state.var_51f07495a9edda7b[regionname].var_5b110820daa2b673);

  if(var_50a7e9d368b47e7d) {
    state.var_f40e740af6304ede[var_7f818f2478ec31c] = gettime();
    return;
  }

  state.var_2fba060b22874665[var_7f818f2478ec31c] = gettime();
}

function private function_4c996ce225c8d2c5() {
  level.var_b5887d2493fadea5.config = spawnStruct();
  level.var_b5887d2493fadea5.var_f6e197390d7588a1 = game_utility_mp::function_cb7ed8e67866f9d0("skirmishmapsettings");
  level.var_b5887d2493fadea5.var_a373032416a5028c = [#"destroy"];

  if(level.var_85b177faa9935b2a.var_61c006b49d4bc07d) {
    if(!isDefined(level.var_b5887d2493fadea5.var_a373032416a5028c)) {
      level.var_b5887d2493fadea5.var_a373032416a5028c = [];
    }

    level.var_b5887d2493fadea5.var_a373032416a5028c[level.var_b5887d2493fadea5.var_a373032416a5028c.size] = #"secure";
  }

  function_e636d8eee069c1b();
  function_9d7c80a52b294c38();
  function_dc3b993ef45055b7();
  function_47eb6de101594fe9();
}

function private function_e636d8eee069c1b() {
  var_f6e197390d7588a1 = level.var_b5887d2493fadea5.var_f6e197390d7588a1;
  config = level.var_b5887d2493fadea5.config;

  foreach(var_1a7f5541a6ddbe6d in var_f6e197390d7588a1.regiondefinitions) {
    var_8b938e4e3dca3201 = var_1a7f5541a6ddbe6d.var_8b938e4e3dca3201 ? strtok(var_1a7f5541a6ddbe6d.var_8b938e4e3dca3201, ",") : [];
    region = {
      #iscenter: var_1a7f5541a6ddbe6d.iscenter ?? 0, #zones: var_8b938e4e3dca3201, #regionname: var_1a7f5541a6ddbe6d.regionname ?? ""};
    config.regions[region.regionname] = region;

    foreach(zone in var_8b938e4e3dca3201) {
      config.var_ba4384943f39b4c5[zone] = region.regionname;
    }
  }
}

function private function_9d7c80a52b294c38() {
  var_f6e197390d7588a1 = level.var_b5887d2493fadea5.var_f6e197390d7588a1;
  var_d1fbf563570a77e8 = [];

  foreach(phase in var_f6e197390d7588a1.var_d753732bc4681dd3) {
    var_e556f1a83d0d4a37 = [];
    var_e556f1a83d0d4a37["axis"] = phase.var_22acea759eb4f865 ?? 0;
    var_e556f1a83d0d4a37["centerAxis"] = phase.var_c101138add41cccc ?? 0;
    var_e556f1a83d0d4a37["centerAllies"] = phase.var_5d4fd641ccce6fa7 ?? 0;
    var_e556f1a83d0d4a37["allies"] = phase.var_dee58576a034ceb2 ?? 0;
    var_ecd5254b89a23ab0 = {
      #var_e556f1a83d0d4a37: var_e556f1a83d0d4a37, #targetcount: phase.targetobjectives ?? 0, #var_668d1f0fa31ff50f: phase.phaselength ?? 0
    };

    if(!isDefined(var_d1fbf563570a77e8)) {
      var_d1fbf563570a77e8 = [];
    }

    var_d1fbf563570a77e8[var_d1fbf563570a77e8.size] = var_ecd5254b89a23ab0;
  }

  level.var_b5887d2493fadea5.config.var_d1fbf563570a77e8 = var_d1fbf563570a77e8;
}

function private function_dc3b993ef45055b7() {
  var_f6e197390d7588a1 = level.var_b5887d2493fadea5.var_f6e197390d7588a1;
  var_db1851ed00a2f79f = [];

  foreach(tier in var_f6e197390d7588a1.var_7e8b062a58e5615e) {
    weights = [];
    weights["axis"] = tier.var_e37e9bc7e1054874 ?? 0;
    weights["centerAxis"] = tier.var_32acf7a2df79c16 ?? 0;
    weights["centerAllies"] = tier.var_6236ca3bf2424065 ?? 0;
    weights["allies"] = tier.var_1bc0130bf015b9b3 ?? 0;
    var_b13d330600ed3da3 = {
      #weights: weights, #scorediff: tier.scorediff ?? 0
    };

    if(!isDefined(var_db1851ed00a2f79f)) {
      var_db1851ed00a2f79f = [];
    }

    var_db1851ed00a2f79f[var_db1851ed00a2f79f.size] = var_b13d330600ed3da3;
  }

  level.var_b5887d2493fadea5.config.var_db1851ed00a2f79f = var_db1851ed00a2f79f;
}

function private function_47eb6de101594fe9() {
  state = {
    #var_51f07495a9edda7b: [], #var_cc14bec5b48b3733: 0, #var_d05ae32d0c9bd66: 0, #var_51c5b52b49a5aa71: 0, #var_c14f99f22705edf6: 0
  };
  config = level.var_b5887d2493fadea5.config;

  foreach(regionname, region in config.regions) {
    state.var_51f07495a9edda7b[regionname] = {
      #lastspawntime: 0, #var_5b110820daa2b673: 0
    };
  }

  state.var_2fba060b22874665 = [];
  state.var_f40e740af6304ede = [];
  inittime = gettime();

  foreach(regionname, region in config.regions) {
    foreach(zonename in region.zones) {
      state.var_2fba060b22874665[zonename] = inittime;
      state.var_f40e740af6304ede[zonename] = inittime;
    }
  }

  level.var_b5887d2493fadea5.state = state;
}

function private function_e2a659fdbfe68e12() {
  while(!namespace_b657d0f19fdfbb9e::function_4401e8c9415a6961()) {
    waitframe();
  }

  config = level.var_b5887d2493fadea5.config;
  state = level.var_b5887d2493fadea5.state;

  for(i = 0; i < config.var_d1fbf563570a77e8.size - 1; i++) {
    phase = config.var_d1fbf563570a77e8[i];

    if(phase.var_668d1f0fa31ff50f > 0) {
      wait phase.var_668d1f0fa31ff50f;
    }

    state.var_c14f99f22705edf6++;
    logstring("[SKIRMISH_OD] PhaseTimer: Advanced to phase " + state.var_c14f99f22705edf6);
  }
}

function private function_4f586958093486b9() {
  level endon(#"game_ended");

  if(level.var_b5887d2493fadea5.debugmode) {
    logstring("[SKIRMISH_OD] Main loop disabled - debug mode active");
    return;
  }

  if(level.var_85b177faa9935b2a.startdelay) {
    wait level.var_85b177faa9935b2a.startdelay;
  }

  while(true) {
    waitframe();
    function_e5c605c023cbaa4a();
    wait 0.5;
  }
}

function private function_e5c605c023cbaa4a() {
  if(!function_863e7606b98fa736()) {
    return;
  }

  state = level.var_b5887d2493fadea5.state;
  state.var_cc14bec5b48b3733++;
  logstring("[SKIRMISH_OD] Initiating spawn (Active: " + state.var_d05ae32d0c9bd66 + ", Pending: " + state.var_cc14bec5b48b3733 + ", Total: " + state.var_d05ae32d0c9bd66 + state.var_cc14bec5b48b3733 + ")");
  success = function_6a4e57a8eeddc86();

  if(!success) {
    state.var_cc14bec5b48b3733--;
    state.var_cc14bec5b48b3733 = max(0, state.var_cc14bec5b48b3733);
    logstring("[SKIRMISH_OD] Spawn failed, decremented pending " + "(Active: " + state.var_d05ae32d0c9bd66 + ", Pending: " + state.var_cc14bec5b48b3733 + ")");
  }
}

function private function_6a4e57a8eeddc86() {
  var_50a7e9d368b47e7d = function_c38614df15f4fdd();

  if(var_50a7e9d368b47e7d) {
    regionname = var_50a7e9d368b47e7d.regionname;
    zone = var_50a7e9d368b47e7d.zonename;
  } else {
    regionname = function_79e7bc94e9a26092();

    if(!isDefined(regionname)) {
      return;
    }

    zone = function_a1962096f5e93538(regionname, var_50a7e9d368b47e7d);

    if(!zone) {
      var_c2eec92aae3be0b5 = function_de30e6aa8921b7f4(regionname);

      if(!var_c2eec92aae3be0b5.size) {
        return;
      }

      var_e684de7f64ccb904 = function_79e7bc94e9a26092(var_c2eec92aae3be0b5);

      if(!isDefined(var_e684de7f64ccb904)) {
        return;
      }

      zone = function_a1962096f5e93538(var_e684de7f64ccb904, var_50a7e9d368b47e7d);

      if(zone) {
        logstring("[SKIRMISH_OD] Fallback: Selected region '" + var_e684de7f64ccb904 + "' after '" + regionname + "' had no valid zones");
        regionname = var_e684de7f64ccb904;
      }
    }
  }

  if(!isDefined(zone)) {
    return;
  }

  activitytype = function_72bddd6782c13013(zone, var_50a7e9d368b47e7d);

  if(!isDefined(activitytype)) {
    return;
  }

  activitystruct = function_380436aa1444d97b(zone, activitytype);

  if(!isDefined(activitystruct)) {
    return;
  }

  activitystruct.var_50a7e9d368b47e7d = var_50a7e9d368b47e7d;
  activitystruct.var_a9af37723effa9c5.var_51f5a92414c2f4f8 = var_50a7e9d368b47e7d;
  namespace_b657d0f19fdfbb9e::function_387d8b4109af4dc9(activitystruct);
  return 1;
}

function private function_a493b34c312d039f() {
  config = level.var_b5887d2493fadea5.config;
  regions = config.regions;
  var_c8beb0e277971de8 = [];

  foreach(regionname, region in regions) {
    if(region.iscenter) {
      if(!isDefined(var_c8beb0e277971de8)) {
        var_c8beb0e277971de8 = [];
      }

      var_c8beb0e277971de8[var_c8beb0e277971de8.size] = regionname;
    }
  }

  return var_c8beb0e277971de8;
}

function private function_de30e6aa8921b7f4(var_f64026fa6ad11ae3) {
  config = level.var_b5887d2493fadea5.config;
  var_728537a0f68c99de = getarraykeys(config.regions);
  var_a2f1a9d48d787932 = [];

  foreach(regionname in var_728537a0f68c99de) {
    if(regionname != var_f64026fa6ad11ae3) {
      if(!isDefined(var_a2f1a9d48d787932)) {
        var_a2f1a9d48d787932 = [];
      }

      var_a2f1a9d48d787932[var_a2f1a9d48d787932.size] = regionname;
    }
  }

  return var_a2f1a9d48d787932;
}

function private function_c38614df15f4fdd() {
  if(!namespace_ccc9a50b2d185e5::function_89260e62e38ccc70()) {
    return;
  }

  var_c8beb0e277971de8 = function_a493b34c312d039f();

  if(!var_c8beb0e277971de8.size) {
    return;
  }

  regionname = function_79e7bc94e9a26092(var_c8beb0e277971de8);

  if(!isDefined(regionname)) {
    return;
  }

  zonename = function_a1962096f5e93538(regionname, 1);

  if(zonename) {
    logstring("[SKIRMISH_OD] HVS: Selected center region '" + regionname + "', zone '" + zonename + "'");
    return {
      #zonename: zonename, #regionname: regionname
    };
  }

  foreach(var_e684de7f64ccb904 in var_c8beb0e277971de8) {
    if(var_e684de7f64ccb904 == regionname) {
      continue;
    }

    zonename = function_a1962096f5e93538(var_e684de7f64ccb904, 1);

    if(zonename) {
      logstring("[SKIRMISH_OD] HVS: Fallback to center region '" + var_e684de7f64ccb904 + "', zone '" + zonename + "'");
      return {
        #zonename: zonename, #regionname: var_e684de7f64ccb904
      };
    }
  }

  logstring("[SKIRMISH_OD] HVS: No valid HVS zones in center regions, falling back to normal spawn");
}

function private function_863e7606b98fa736() {
  if(!namespace_b657d0f19fdfbb9e::function_4401e8c9415a6961()) {
    return false;
  }

  state = level.var_b5887d2493fadea5.state;
  config = level.var_b5887d2493fadea5.config;
  currentphase = config.var_d1fbf563570a77e8[state.var_c14f99f22705edf6];

  if(currentphase.targetcount == 0) {
    logstring("[SKIRMISH_OD] canSpawn: Blocked - Phase " + state.var_c14f99f22705edf6 + " has targetCount = 0");
    return false;
  }

  if(state.var_d05ae32d0c9bd66 >= currentphase.targetcount) {
    return false;
  }

  return true;
}

function private function_79e7bc94e9a26092(var_ab12880123d6e503) {
  scorediff = function_8946254456ba9637();
  var_84e9fbd12e403e74 = function_3677608236533c32(scorediff);

  if(!isDefined(var_84e9fbd12e403e74)) {
    return;
  }

  var_e556f1a83d0d4a37 = function_ce8e276222079023();

  if(!isDefined(var_e556f1a83d0d4a37)) {
    return;
  }

  var_5a4e068ed1a2bff4 = function_6dba5e94a2c20c1b(var_ab12880123d6e503, var_84e9fbd12e403e74, var_e556f1a83d0d4a37);
  var_e89caad9ece8781f = function_89d3b13cb3456edd(var_5a4e068ed1a2bff4);
  return var_e89caad9ece8781f;
}

function private function_8946254456ba9637() {
  var_a8e5976b0faab9ea = getteamscore("allies");
  var_8d033565d00b886d = getteamscore("axis");
  return var_a8e5976b0faab9ea - var_8d033565d00b886d;
}

function private function_3677608236533c32(scorediff) {
  var_db1851ed00a2f79f = level.var_b5887d2493fadea5.config.var_db1851ed00a2f79f;

  if(!var_db1851ed00a2f79f.size) {
    logstring("[SKIRMISH_OD] Error: No weight tiers defined!");
    return;
  }

  var_99993af8ac8925a7 = scorediff >= 0 ? -1 : 1;

  foreach(tier in var_db1851ed00a2f79f) {
    var_4f45da8c14fb8877 = tier.scorediff;

    if(scorediff >= 0 && var_4f45da8c14fb8877 >= 0 || scorediff < 0 && var_4f45da8c14fb8877 <= 0) {
      if(scorediff >= 0) {
        if(var_4f45da8c14fb8877 <= scorediff && var_4f45da8c14fb8877 > var_99993af8ac8925a7) {
          var_84e9fbd12e403e74 = tier;
          var_99993af8ac8925a7 = var_4f45da8c14fb8877;
        }

        continue;
      }

      if(var_4f45da8c14fb8877 >= scorediff && var_4f45da8c14fb8877 < var_99993af8ac8925a7) {
        var_84e9fbd12e403e74 = tier;
        var_99993af8ac8925a7 = var_4f45da8c14fb8877;
      }
    }
  }

  if(!var_84e9fbd12e403e74) {
    logstring("[SKIRMISH_OD] Error: No matching tier for scoreDiff = " + scorediff);
    return;
  }

  var_a8e5976b0faab9ea = getteamscore("allies");
  var_8d033565d00b886d = getteamscore("axis");

  logstring("<dev string:x24>" + var_84e9fbd12e403e74.scorediff + "<dev string:x48>" + scorediff + "<dev string:x56>" + var_a8e5976b0faab9ea + "<dev string:x61>" + var_8d033565d00b886d + "<dev string:x6a>");

  return var_84e9fbd12e403e74;
}

function private function_ce8e276222079023() {
  var_78e9e97ed443f818 = level.var_b5887d2493fadea5.state.var_c14f99f22705edf6;
  var_d1fbf563570a77e8 = level.var_b5887d2493fadea5.config.var_d1fbf563570a77e8;

  if(var_78e9e97ed443f818 >= var_d1fbf563570a77e8.size) {
    logstring("[SKIRMISH_OD] Error: phaseIdx " + var_78e9e97ed443f818 + " out of bounds (size " + var_d1fbf563570a77e8.size + ")");
    return;
  }

  phase = var_d1fbf563570a77e8[var_78e9e97ed443f818];
  return phase.var_e556f1a83d0d4a37;
}

function private function_6dba5e94a2c20c1b(var_ab12880123d6e503, var_84e9fbd12e403e74, var_e556f1a83d0d4a37) {
  regions = level.var_b5887d2493fadea5.config.regions;

  if(!var_ab12880123d6e503) {
    var_ab12880123d6e503 = getarraykeys(regions);
  }

  var_51f07495a9edda7b = level.var_b5887d2493fadea5.state.var_51f07495a9edda7b;
  var_5a4e068ed1a2bff4 = [];
  totalweight = 0;

  foreach(regionname in var_ab12880123d6e503) {
    region = regions[regionname];

    if(!region) {
      continue;
    }

    weight = var_84e9fbd12e403e74.weights[regionname] ?? 0;
    cap = var_e556f1a83d0d4a37[regionname] ?? 0;
    active = var_51f07495a9edda7b[regionname].var_5b110820daa2b673 ?? 0;

    if(active >= cap) {
      weight = 0;
    }

    if(weight > 0) {
      var_7c392294d47cd3d7 = 0;

      foreach(zonename in region.zones) {
        var_82f63cdf6824b925 = level.var_85b177faa9935b2a.var_7f818f2478ec31c[zonename];

        if(!var_82f63cdf6824b925) {
          continue;
        }

        if(namespace_b657d0f19fdfbb9e::function_9c74a5326de344db(var_82f63cdf6824b925)) {
          var_7c392294d47cd3d7 = 1;
          break;
        }
      }

      if(!var_7c392294d47cd3d7) {
        weight = 0;
      }
    }

    if(weight > 0) {
      var_5a4e068ed1a2bff4[regionname] = weight;
      totalweight += weight;
    }
  }

  return var_5a4e068ed1a2bff4;
}

function private function_89d3b13cb3456edd(var_5a4e068ed1a2bff4) {
  totalweight = 0;

  foreach(regionname, weight in var_5a4e068ed1a2bff4) {
    totalweight += weight;
  }

  if(totalweight == 0) {
    logstring("[SKIRMISH_OD] No eligible regions (all weights = 0)");
    return;
  }

  pick = randomint(totalweight);
  accum = 0;

  foreach(regionname, weight in var_5a4e068ed1a2bff4) {
    accum += weight;

    if(pick < accum) {
      return regionname;
    }
  }
}

function private function_a1962096f5e93538(regionname, var_50a7e9d368b47e7d) {
  config = level.var_b5887d2493fadea5.config;
  region = config.regions[regionname];

  if(!isDefined(region)) {
    return;
  }

  if(!region.zones.size) {
    logstring("[SKIRMISH_OD] Error: Region '" + regionname + "' has no zones defined");
    return;
  }

  var_1961935b3532d670 = function_5d40215d89ef8ef7(region, regionname);

  if(!isDefined(var_1961935b3532d670)) {
    return;
  }

  var_7d1c9722d44e02c3 = function_708bffacfc5ba54d(var_1961935b3532d670, regionname, var_50a7e9d368b47e7d);

  if(!isDefined(var_7d1c9722d44e02c3)) {
    return;
  }

  var_7b34bd6593894875 = function_92c82ba6d5811f7a(var_7d1c9722d44e02c3, var_50a7e9d368b47e7d);
  return var_7b34bd6593894875;
}

function private function_5d40215d89ef8ef7(region, regionname) {
  var_1961935b3532d670 = [];

  foreach(zonename in region.zones) {
    var_82f63cdf6824b925 = level.var_85b177faa9935b2a.var_7f818f2478ec31c[zonename];

    if(!var_82f63cdf6824b925) {
      continue;
    }

    if(namespace_b657d0f19fdfbb9e::function_9c74a5326de344db(var_82f63cdf6824b925)) {
      if(!isDefined(var_1961935b3532d670)) {
        var_1961935b3532d670 = [];
      }

      var_1961935b3532d670[var_1961935b3532d670.size] = zonename;
    }
  }

  if(!var_1961935b3532d670.size) {
    logstring("[SKIRMISH_OD] Region '" + regionname + "': All " + region.zones.size + " zones on cooldown or active");
    return;
  }

  return var_1961935b3532d670;
}

function private function_708bffacfc5ba54d(var_1961935b3532d670, regionname, var_50a7e9d368b47e7d) {
  activezones = level.var_85b177faa9935b2a.var_6e5a676bf1a0208f;
  var_7d1c9722d44e02c3 = [];
  var_b76ecbf8181e68f8 = var_1961935b3532d670.size;

  function_51b2408ec54d0831(activezones, var_1961935b3532d670.size, regionname);

  foreach(zonename in var_1961935b3532d670) {
    var_82f63cdf6824b925 = level.var_85b177faa9935b2a.var_7f818f2478ec31c[zonename];

    if(!var_82f63cdf6824b925 || !var_82f63cdf6824b925.location) {
      continue;
    }

    if(var_50a7e9d368b47e7d && !function_f511afb183352273(var_82f63cdf6824b925)) {
      logstring("<dev string:x6c>" + zonename + "<dev string:x81>");

      continue;
    }

    if(function_1812fc68b72215f8(var_82f63cdf6824b925, activezones)) {
      if(!isDefined(var_7d1c9722d44e02c3)) {
        var_7d1c9722d44e02c3 = [];
      }

      var_7d1c9722d44e02c3[var_7d1c9722d44e02c3.size] = zonename;

      logstring("<dev string:x6c>" + zonename + "<dev string:xa2>");
    }
  }

  if(!var_7d1c9722d44e02c3.size) {
    if(var_b76ecbf8181e68f8 > 0) {
      logstring("[SKIRMISH_OD] Region '" + regionname + "': All " + var_b76ecbf8181e68f8 + " available zones too close to active objectives");
    }

    return;
  }

  return var_7d1c9722d44e02c3;
}

function private function_f511afb183352273(var_82f63cdf6824b925) {
  var_28d1b084ce1c7c80 = var_82f63cdf6824b925.activities[#"destroy"].size > 0;
  var_8d15df641ebf2623 = level.var_85b177faa9935b2a.var_61c006b49d4bc07d && var_82f63cdf6824b925.activities[#"secure"].size > 0;
  return var_28d1b084ce1c7c80 || var_8d15df641ebf2623;
}

function private function_51b2408ec54d0831(activezones, var_b7c3e05998ceb2df, regionname) {
  var_622ed0d9d4699e76 = "";

  foreach(activezone in activezones) {
    if(activezone.zonename) {
      var_622ed0d9d4699e76 += activezone.zonename + " ";
    }
  }

  logstring("<dev string:xba>" + regionname + "<dev string:xd4>" + var_b7c3e05998ceb2df + "<dev string:xe1>" + activezones.size + "<dev string:xf1>" + var_622ed0d9d4699e76 + "<dev string:x101>");
}

function private function_92c82ba6d5811f7a(var_7d1c9722d44e02c3, var_50a7e9d368b47e7d) {
  if(var_7d1c9722d44e02c3.size <= 0) {
    return;
  }

  if(var_7d1c9722d44e02c3.size == 1) {
    return var_7d1c9722d44e02c3[0];
  }

  state = level.var_b5887d2493fadea5.state;
  now = gettime();
  weights = [];
  totalweight = 0;
  var_b9164179cc19a5b9 = var_50a7e9d368b47e7d ? state.var_f40e740af6304ede : state.var_2fba060b22874665;

  foreach(zonename in var_7d1c9722d44e02c3) {
    last = var_b9164179cc19a5b9[zonename];
    var_be363ee24b7a4842 = (now - last) / 1000;
    weight = 1 + var_be363ee24b7a4842 / 60;
    weights[zonename] = weight;
    totalweight += weight;
  }

  var_8000f2fb82e0449f = "<dev string:x103>";

  foreach(zonename, weight in weights) {
    var_be363ee24b7a4842 = (now - var_b9164179cc19a5b9[zonename]) / 1000;
    var_8000f2fb82e0449f += zonename + "<dev string:x104>" + int(var_be363ee24b7a4842) + "<dev string:x106>" + int(weight * 100) / 100 + "<dev string:x109>";
  }

  logstring("<dev string:x10c>" + (var_50a7e9d368b47e7d ? "<dev string:x11b>" : "<dev string:x11f>") + "<dev string:x123>" + var_8000f2fb82e0449f + "<dev string:x133>" + int(totalweight * 100) / 100);

  roll = randomfloat(totalweight);
  accum = 0;

  foreach(zonename, weight in weights) {
    accum += weight;

    if(roll <= accum) {
      var_7b34bd6593894875 = zonename;
      break;
    }
  }

  if(var_7b34bd6593894875) {
    probability = int(weights[var_7b34bd6593894875] / totalweight * 10000) / 100;
    logstring("[SKIRMISH_OD] " + (var_50a7e9d368b47e7d ? "HVS" : "Dom") + " Selected: '" + var_7b34bd6593894875 + "' (roll=" + int(roll * 100) / 100 + ", probability=" + probability + "%)");
  }

  return var_7b34bd6593894875;
}

function private function_72bddd6782c13013(zone, var_50a7e9d368b47e7d) {
  if(!var_50a7e9d368b47e7d) {
    return #"dom";
  }

  var_82f63cdf6824b925 = level.var_85b177faa9935b2a.var_7f818f2478ec31c[zone];

  if(!isDefined(var_82f63cdf6824b925)) {
    return;
  }

  var_da08f352a3244e52 = level.var_b5887d2493fadea5.var_a373032416a5028c;
  supportedtypes = [];

  foreach(var_2d18a3093dacda15 in var_da08f352a3244e52) {
    if(var_82f63cdf6824b925.activities[var_2d18a3093dacda15].size > 0) {
      if(!isDefined(supportedtypes)) {
        supportedtypes = [];
      }

      supportedtypes[supportedtypes.size] = var_2d18a3093dacda15;
    }
  }

  if(!supportedtypes.size) {
    logstring("[SKIRMISH_OD] Zone '" + zone + "': No HVS activity types available");
    return;
  }

  if(supportedtypes.size == 1) {
    return supportedtypes[0];
  }

  lasttype = level.var_85b177faa9935b2a.var_5dedeaf91756ad1c;

  if(!lasttype) {
    return supportedtypes[randomint(supportedtypes.size)];
  }

  foreach(var_2d18a3093dacda15 in supportedtypes) {
    if(var_2d18a3093dacda15 != lasttype) {
      return var_2d18a3093dacda15;
    }
  }

  return supportedtypes[randomint(supportedtypes.size)];
}

function private function_380436aa1444d97b(zone, activitytype) {
  var_82f63cdf6824b925 = level.var_85b177faa9935b2a.var_7f818f2478ec31c[zone];

  if(!isDefined(var_82f63cdf6824b925)) {
    return;
  }

  activities = var_82f63cdf6824b925.activities[activitytype];

  if(!activities.size) {
    return;
  }

  var_9e846fb7dabc3bb5 = [];

  foreach(activity in activities) {
    var_c67b0d1efae62556 = utility::function_4b74c15943231980(activity.cooldowntime);

    if(activity.lastendtime) {
      elapsedtime = gettime() - activity.lastendtime;

      if(elapsedtime <= var_c67b0d1efae62556) {
        continue;
      }
    }

    if(!isDefined(var_9e846fb7dabc3bb5)) {
      var_9e846fb7dabc3bb5 = [];
    }

    var_9e846fb7dabc3bb5[var_9e846fb7dabc3bb5.size] = activity;
  }

  if(!var_9e846fb7dabc3bb5.size) {
    logstring("[SKIRMISH_OD] Zone '" + zone + "': All activities of type '" + activitytype + "' on cooldown");
    return;
  }

  var_31225c2ee4fd2026 = var_9e846fb7dabc3bb5[randomint(var_9e846fb7dabc3bb5.size)];
  return var_31225c2ee4fd2026;
}

function private function_1812fc68b72215f8(var_82f63cdf6824b925, activezones) {
  if(!isDefined(var_82f63cdf6824b925)) {
    return;
  }

  if(!isDefined(var_82f63cdf6824b925.location)) {
    return;
  }

  if(!activezones.size) {
    return 1;
  }

  var_44b6fac0db4c401a = level.var_fd5a14340d3320e9 * 2;
  var_44bad8c0db4feb2b = level.var_fd5a14340d3320e9;

  foreach(activezone in activezones) {
    if(!activezone.location) {
      continue;
    }

    var_706b8595a5393122 = distance(var_82f63cdf6824b925.location, activezone.location);

    if(var_706b8595a5393122 < var_44b6fac0db4c401a) {
      return 0;
    }

    distance2d = distance2d(var_82f63cdf6824b925.location, activezone.location);

    if(distance2d < var_44bad8c0db4feb2b) {
      return 0;
    }
  }

  return 1;
}