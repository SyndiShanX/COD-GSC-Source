/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_39d11000e476a42a.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\common\rewards\reward_cache_settings;
#using scripts\ob\activities\ob_activity_definition_utils;
#using scripts\ob\activities\ob_objective_rewards;

#namespace ob_activity_rewards;

function function_38ec8c47588d4211(relevantparameters) {
  grouprewardcache = relevantparameters.cache;
  player = relevantparameters.player;

  if(!isDefined(grouprewardcache)) {
    return;
  }

  if(!isDefined(player)) {
    return;
  }

  grouprewardcache.minimumslots = function_c1e5e2430937d1dc(grouprewardcache);
  common_cache::openlootablecontainer(grouprewardcache, player);
}

function function_d5422be66a10dac0(relevantinfostruct) {
  currentopener = relevantinfostruct.currentopener;

  if(!isPlayer(currentopener)) {
    return;
  }

  lootid = relevantinfostruct.lootid;
  quantity = relevantinfostruct.quantity;
  containerindex = relevantinfostruct.containerindex;
  common_cache::function_25bee1f5701a0786(currentopener, containerindex, lootid, quantity);
}

function function_91481a82c41f9021(relevantinfostruct) {
  activityinstance = self;
  category = activity_instance_common::getactivitycategory(activityinstance);

  if(category == "Contract") {
    var_c8ded34eca00f0b9 = spawnStruct();
    var_c8ded34eca00f0b9.difficulty_region = activityinstance namespace_34bb2a33b8502c64::function_978e3550d9f0313f();
    var_c8ded34eca00f0b9.activity_instance = activityinstance;
    var_c8ded34eca00f0b9.reward_group = relevantinfostruct.reward_group;
    cache = spawnStruct();
    var_c8ded34eca00f0b9 namespace_34bb2a33b8502c64::function_f87ed5526b8f404e(cache);
    return cache.contents;
  }

  return [];
}

function function_f23d5e30cd73e104(origin, var_c786523ebe9c85c0, var_e9aeea7e0ebb0b56) {
  return namespace_d2aa328dc866256c::function_5e18091e9e0bd7e0(origin, (0, 0, 0), var_c786523ebe9c85c0 ?? 0, var_e9aeea7e0ebb0b56 ?? 100, 22, 36);
}

function private function_c1e5e2430937d1dc(grouprewardcache) {
  return int(max(grouprewardcache.contents.size, 4));
}

function private function_1d36ad9a59be4525(activityinstance) {
  var_880b2b26b9114f94 = ob_activity_definition_utils::function_b6096bc924663393(activityinstance);

  if(var_880b2b26b9114f94.size > 0) {
    var_ca21418e617c2723 = var_880b2b26b9114f94[0];
    return var_ca21418e617c2723;
  }

  return;
}