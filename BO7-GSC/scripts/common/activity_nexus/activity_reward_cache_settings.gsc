/****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\activity_nexus\activity_reward_cache_settings.gsc
****************************************************************************/

#using script_1f139695c61f1549;
#using scripts\common\rewards\reward_cache_settings;

#namespace namespace_1765c2319c5c4752;

function function_f9ff18532030ae0c(var_548228027aad4e18) {
  struct = function_b8a68c7670d035c(namespace_548228027aad4e18::function_9cb4a154d3957d83(var_548228027aad4e18), namespace_548228027aad4e18::function_15f3f29887361cad(var_548228027aad4e18), namespace_548228027aad4e18::function_21cd9567e49d3263(var_548228027aad4e18), namespace_548228027aad4e18::function_834a856f1f56abad(var_548228027aad4e18), namespace_548228027aad4e18::function_9355d86d3e5d7b2(var_548228027aad4e18), namespace_548228027aad4e18::function_cd1c6dd1f011d236(var_548228027aad4e18), namespace_548228027aad4e18::function_d94eefd0faaae460(var_548228027aad4e18));
  return struct;
}

function function_b8a68c7670d035c(rewardcacheassetname, var_4b2c3f9949122eea, perplayerloot, rewardgrouptype, rewardspawnlocationtype, spawnactivationname, spawnactivitymoment) {
  struct = spawnStruct();
  struct.var_7094b689487b3a5b = 1;
  struct.rewardcacheassetname = rewardcacheassetname;
  struct.var_4b2c3f9949122eea = var_4b2c3f9949122eea;
  struct.perplayerloot = perplayerloot;
  struct.rewardgrouptype = rewardgrouptype;
  struct.rewardspawnlocationtype = rewardspawnlocationtype;
  struct.spawnactivationname = spawnactivationname;
  struct.spawnactivitymoment = spawnactivitymoment;
  return struct;
}

function function_945a03612b4457d0(var_88529cdf3789377f) {
  if(isDefined(var_88529cdf3789377f)) {
    return var_88529cdf3789377f.rewardcacheassetname;
  }
}

function function_7fcd1ec586dcd6da(var_88529cdf3789377f) {
  if(isDefined(var_88529cdf3789377f)) {
    return var_88529cdf3789377f.var_4b2c3f9949122eea;
  }
}

function getperplayerloot(var_88529cdf3789377f) {
  if(isDefined(var_88529cdf3789377f)) {
    return var_88529cdf3789377f.perplayerloot;
  }
}

function getrewardgrouptype(var_88529cdf3789377f) {
  if(isDefined(var_88529cdf3789377f)) {
    return var_88529cdf3789377f.rewardgrouptype;
  }
}

function function_fa83b236c4585c07(var_88529cdf3789377f) {
  if(isDefined(var_88529cdf3789377f)) {
    return var_88529cdf3789377f.rewardspawnlocationtype;
  }
}

function function_9c94783f98618d1a(var_88529cdf3789377f) {
  if(isDefined(var_88529cdf3789377f)) {
    return var_88529cdf3789377f.spawnactivationname;
  }
}

function function_f35099b22ace34c(var_88529cdf3789377f) {
  if(isDefined(var_88529cdf3789377f)) {
    return var_88529cdf3789377f.spawnactivitymoment;
  }
}

function function_673370ae370746f7(var_88529cdf3789377f) {
  rewardcachebundlename = function_945a03612b4457d0(var_88529cdf3789377f);

  if(!isDefined(rewardcachebundlename)) {
    return;
  }

  return reward_cache_settings::function_30b01f7700d12b96(rewardcachebundlename);
}

function function_c1dc1aba345d5b69(var_88529cdf3789377f) {
  var_a06b95284bc4fd0c = function_7fcd1ec586dcd6da(var_88529cdf3789377f);

  if(!isDefined(var_a06b95284bc4fd0c)) {
    return;
  }

  return namespace_15dfbdeb8b2ff6b9::function_73b34e1d8c583b0d(var_a06b95284bc4fd0c);
}