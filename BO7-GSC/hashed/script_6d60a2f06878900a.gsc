/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6d60a2f06878900a.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_1f139695c61f1549;
#using scripts\common\activity_nexus\activity_reward_cache_settings.gsc;
#using scripts\common\rewards\managed_reward_cache.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\rewards\reward_cache_settings;

#namespace activity_rewards;

function function_a1243aea0ef35dd9(activityinstance, activitymoment, var_14d3c6aa1c479f1e, rewardstructoverride) {
  assert(isDefined(activitymoment));
  assert(isDefined(activityinstance));
  var_fc3b6deb224be83b = function_d94a5424dba80682(activityinstance, activitymoment, var_14d3c6aa1c479f1e);
  assert(isDefined(var_fc3b6deb224be83b));

  foreach(var_548228027aad4e18 in var_fc3b6deb224be83b) {
    var_88529cdf3789377f = namespace_1765c2319c5c4752::function_f9ff18532030ae0c(var_548228027aad4e18);
    function_8f63df8c390c6a2c(activityinstance, var_88529cdf3789377f, rewardstructoverride);
  }
}

function function_8f63df8c390c6a2c(activityinstance, var_88529cdf3789377f, rewardstructoverride) {
  rewardcachesettings = namespace_1765c2319c5c4752::function_673370ae370746f7(var_88529cdf3789377f);
  rewardcachebehaviorsettings = namespace_1765c2319c5c4752::function_c1dc1aba345d5b69(var_88529cdf3789377f);
  playerrewardgroups = function_b793d4d1a0d17570(activityinstance, var_88529cdf3789377f);
  rewardspawnlocation = rewardstructoverride ?? function_fdbc2b10df0a1eec(activityinstance, var_88529cdf3789377f);
  openlootablecontainerfunction = &function_ef319aeac2e5cbe;
  lootfunction = &function_b164be198374d294;
  lootfunctionargs = function_52e780f2892dc8c8(activityinstance);
  onitemtakenfunction = undefined;
  var_b8472ee7f6b2ecd6 = undefined;
  var_4a8ccb832c0d4a8 = spawnStruct();
  thread function_b44e08b6ef8d57ec(activityinstance, var_4a8ccb832c0d4a8);
  managed_reward_cache::function_62e1e9e8ae541941(rewardcachesettings, rewardcachebehaviorsettings, playerrewardgroups, rewardspawnlocation, openlootablecontainerfunction, lootfunction, lootfunctionargs, onitemtakenfunction, var_b8472ee7f6b2ecd6, var_4a8ccb832c0d4a8);
}

function function_19aa7c79ee51d3d5(activityinstance, rewardgrouptype, perplayerloot) {
  relevantinfostruct = spawnStruct();
  relevantinfostruct.rewardgrouptype = rewardgrouptype;
  relevantinfostruct.perplayerloot = perplayerloot;
  return activity_common::runactivityfunction(activityinstance, 6, relevantinfostruct);
}

function function_b793d4d1a0d17570(activityinstance, var_88529cdf3789377f) {
  rewardgrouptype = namespace_1765c2319c5c4752::getrewardgrouptype(var_88529cdf3789377f);
  perplayerloot = namespace_1765c2319c5c4752::getperplayerloot(var_88529cdf3789377f);
  return function_19aa7c79ee51d3d5(activityinstance, rewardgrouptype, perplayerloot);
}

function function_ed272537390fd69e(activityinstance, rewardspawnlocationtype) {
  relevantinfostruct = spawnStruct();
  relevantinfostruct.rewardspawnlocationtype = rewardspawnlocationtype;
  var_34a7c20640a74f0 = [];
  var_7b24d7b335d7f93e = activity_common::function_460fd843724fc9b1(activityinstance.type, 5);

  if(var_7b24d7b335d7f93e) {
    var_34a7c20640a74f0 = activity_common::runactivityfunction(activityinstance, 5, relevantinfostruct);

    if(!isarray(var_34a7c20640a74f0)) {
      var_34a7c20640a74f0 = [var_34a7c20640a74f0];
    }

    if(isDefined(var_34a7c20640a74f0[0].origin) && isDefined(var_34a7c20640a74f0[0].angles)) {
      return var_34a7c20640a74f0[0];
    }

    assert(isDefined(var_34a7c20640a74f0[0].origin), "<dev string:x24>");
    assert(isDefined(var_34a7c20640a74f0[0].angles), "<dev string:x7c>");
    assertmsg("<dev string:xd4>");
  } else if(rewardspawnlocationtype == "FunctionOverride" && !var_7b24d7b335d7f93e) {
    assertmsg("<dev string:x1a4>");
  }

  return activityinstance function_6d27add3b696f678(relevantinfostruct);
}

function function_fdbc2b10df0a1eec(activityinstance, var_88529cdf3789377f) {
  rewardspawnlocationtype = namespace_1765c2319c5c4752::function_fa83b236c4585c07(var_88529cdf3789377f);
  return function_ed272537390fd69e(activityinstance, rewardspawnlocationtype);
}

function function_ef319aeac2e5cbe(argstruct) {
  if(activity_common::function_e9bc8a898f05077d(9)) {
    activity_common::function_2ba08ba0c0544a1a(9, argstruct, 0);
    return;
  }

  assertmsg("<dev string:x25e>");
}

function function_6d27add3b696f678(relevantinfostruct) {
  activityinstance = self;
  var_33eb9ef7f002a82 = (0, 0, 0);
  var_38b7acc5e1c5dd00 = (0, 0, 0);
  rewardstructs = function_4695b849b6007a6d(activityinstance);

  if(rewardstructs.size > 0) {
    rewardstruct = rewardstructs[0];
    var_33eb9ef7f002a82 = rewardstruct.origin;
    var_38b7acc5e1c5dd00 = rewardstruct.angles;
  } else {
    var_33eb9ef7f002a82 = activity_instance_common::function_776ee11e7acc64a5(activityinstance);
  }

  return namespace_d2aa328dc866256c::function_5e18091e9e0bd7e0(var_33eb9ef7f002a82, var_38b7acc5e1c5dd00, undefined, undefined, undefined, undefined);
}

function function_4695b849b6007a6d(activityinstance) {
  rewardstructs = [];
  activityvariantname = activityinstance.varianttag;

  for(variantscriptstructinfo = activity_common::function_d54f02a6971bb9ab(activityvariantname); isDefined(variantscriptstructinfo); variantscriptstructinfo = undefined) {
    variantstruct = variantscriptstructinfo.variantstruct;
    linkedstructs = variantscriptstructinfo.linkedstructs;

    foreach(linkedstruct in linkedstructs) {
      var_ff905734abf13669 = linkedstruct.targetname === "activity_nexus_instance_reward";

      if(var_ff905734abf13669) {
        rewardstructs[rewardstructs.size] = linkedstruct;
      }
    }

    parentactivityvariantname = variantstruct.parent;

    if(isstring(parentactivityvariantname)) {
      variantscriptstructinfo = activity_common::function_d54f02a6971bb9ab(parentactivityvariantname);
      continue;
    }
  }

  return rewardstructs;
}

function private function_b164be198374d294(lootfunctionargs) {
  assert(isstruct(lootfunctionargs) && isDefined(lootfunctionargs.activity_instance));
  activityinstance = lootfunctionargs.activity_instance;
  relevantinfostruct = lootfunctionargs;
  var_a0f05682f112d967 = activity_common::function_c18ae2ea1e9c715a(7);

  if(activity_common::function_460fd843724fc9b1(activityinstance.type, 7) || isfunction(var_a0f05682f112d967)) {
    return activity_common::runactivityfunction(activityinstance, 7, relevantinfostruct);
  }

  assertmsg("<dev string:x30c>");
  return [];
}

function getrewardgroups(relevantinfostruct) {
  assert(isDefined(relevantinfostruct), "<dev string:x42b>");
  activityinstance = self;
  rewardgrouptype = relevantinfostruct.rewardgrouptype;
  perplayerloot = relevantinfostruct.perplayerloot;
  assert(isDefined(rewardgrouptype));
  assert(isDefined(perplayerloot));
  rewardgroups = function_a556b204230fb1d2(activityinstance, rewardgrouptype);

  if(perplayerloot) {
    return function_72d2d86277318d67(rewardgroups);
  }

  return rewardgroups;
}

function private function_72d2d86277318d67(rewardgroups) {
  perplayerrewardgroups = [];

  foreach(rewardgroup in rewardgroups) {
    foreach(player in rewardgroup) {
      perplayerrewardgroups[perplayerrewardgroups.size] = [player];
    }
  }

  return perplayerrewardgroups;
}

function private function_a556b204230fb1d2(activityinstance, rewardgrouptype) {
  var_86737cbe11bf496e = activityinstance.var_86737cbe11bf496e ?? [];
  playerrewardgroups = [];

  switch (rewardgrouptype) {
    case #"hash_172e3a33f45b462e":
      assert(isDefined(var_86737cbe11bf496e));
      playerrewardgroups = [var_86737cbe11bf496e];
      break;
    case #"hash_89ee46feec0f25b9":
      assertmsg("<dev string:x4b2>");
      break;
    default:
      assertmsg("<dev string:x539>" + rewardgrouptype + "<dev string:x54a>");
      break;
  }

  return playerrewardgroups;
}

function function_37f06bd4c02411fb(activityinstance, activitymoment, var_14d3c6aa1c479f1e) {
  var_951ee12063406129 = function_d94a5424dba80682(activityinstance, activitymoment, var_14d3c6aa1c479f1e);
  return var_951ee12063406129.size > 0;
}

function private function_d94a5424dba80682(activityinstance, activitymoment, var_14d3c6aa1c479f1e) {
  if(!isDefined(activityinstance.var_b99d0304e471ada)) {
    function_33d8d051b9881281(activityinstance);
  }

  mapkey = function_71e5271e5c38ba32(activitymoment, var_14d3c6aa1c479f1e);
  var_951ee12063406129 = activityinstance.var_b99d0304e471ada[mapkey];
  return var_951ee12063406129 ?? [];
}

function private function_71e5271e5c38ba32(activitymoment, var_14d3c6aa1c479f1e) {
  return isDefined(var_14d3c6aa1c479f1e) ? activitymoment + var_14d3c6aa1c479f1e : activitymoment;
}

function private function_33d8d051b9881281(activityinstance) {
  if(!isDefined(activityinstance.var_48c2202698ec0bc9)) {
    activityinstance.var_b99d0304e471ada = [];
  }

  var_29b041c6cefd658 = function_df566c54ecb01b03(activityinstance);

  foreach(bundlestruct in var_29b041c6cefd658) {
    cacheactivitymoment = namespace_548228027aad4e18::function_d94eefd0faaae460(bundlestruct);
    cacheactivationname = namespace_548228027aad4e18::function_cd1c6dd1f011d236(bundlestruct);
    mapkey = function_71e5271e5c38ba32(cacheactivitymoment, cacheactivationname);

    if(!isDefined(activityinstance.var_b99d0304e471ada[mapkey])) {
      activityinstance.var_b99d0304e471ada[mapkey] = [];
    }

    numelements = activityinstance.var_b99d0304e471ada[mapkey].size;
    activityinstance.var_b99d0304e471ada[mapkey][numelements] = bundlestruct;
  }
}

function private function_df566c54ecb01b03(activityinstance) {
  var_761525ac1f9b6c7 = activity_common::function_bfafd481c8062532();
  var_b2862aaf9e3c1d12 = var_761525ac1f9b6c7.var_91cc064b6ec8a6c;
  activitycategory = activityinstance.category;
  var_581d9909185f139 = var_761525ac1f9b6c7.var_3d3e562ecf5625f8;
  var_b0e805f4bf0c627c = var_581d9909185f139[activitycategory];
  var_5bcdb48884b2e38d = namespace_9085ae059032a84f::function_65cbe62d5b3c2c15(activityinstance);
  var_cb5afed83b152a6c = arraycombine(var_b2862aaf9e3c1d12, var_b0e805f4bf0c627c, var_5bcdb48884b2e38d);
  return var_cb5afed83b152a6c;
}

function private function_52e780f2892dc8c8(activityinstance) {
  lootfunctionargs = spawnStruct();
  lootfunctionargs.activity_instance = activityinstance;
  lootfunctionargs.reward_group = undefined;
  return lootfunctionargs;
}

function private function_b44e08b6ef8d57ec(activityinstance, var_4a8ccb832c0d4a8) {
  activity_instance_common::function_a1d94c2267cba15(activityinstance, "Any", "Cleanup", "REWARD CACHE SPAWN", "REWARD CACHE SPAWN START");
  var_4a8ccb832c0d4a8 waittill(#"hash_db90bb68b59b48ea");
  activity_instance_common::function_3e3a340f4b0f8f1e(activityinstance, "REWARD CACHE SPAWN", "REWARD CACHE SPAWN DONE");
}