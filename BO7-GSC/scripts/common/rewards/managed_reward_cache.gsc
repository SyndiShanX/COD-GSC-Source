/***********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\rewards\managed_reward_cache.gsc
***********************************************************/

#using scripts\common\callbacks;
#using scripts\common\rewards\reward_cache;
#using scripts\common\rewards\reward_cache_settings;
#using scripts\common\scriptable;

#namespace managed_reward_cache;

function function_62e1e9e8ae541941(rewardcachesettings, rewardcachebehaviorsettings, playergroups, placementstruct, func_openlootablecontainer, var_c74a1c6030ca10fb, lootfunctionargs, func_oncacheitemtaken, func_onitemadded, var_baee98df379448aa) {
  thread function_b0b4f3eb2302158a(rewardcachesettings, rewardcachebehaviorsettings, playergroups, placementstruct, func_openlootablecontainer, var_c74a1c6030ca10fb, lootfunctionargs, func_oncacheitemtaken, func_onitemadded, var_baee98df379448aa);
}

function function_c14ca9c329a7c858(var_b0629393c80574b2) {
  if(function_4860fbccb419e9f4(var_b0629393c80574b2)) {
    return;
  }

  thread function_ce78812f57b8f1fb(var_b0629393c80574b2);
}

function function_53efe036928052e8(var_b0629393c80574b2, player, lootcontents) {
  rewardcache = function_bb07ec7c683a525d(var_b0629393c80574b2);
  reward_cache::function_ded16316ebf40799(rewardcache, player, lootcontents);
}

function function_5faff0392b13a93f(var_b0629393c80574b2, player) {
  rewardcache = function_bb07ec7c683a525d(var_b0629393c80574b2);
  return reward_cache::function_1b634f56af4b2c30(rewardcache, player);
}

function function_e8b27e2b4f71c42a(var_b0629393c80574b2, player, reservedslotindex, item) {
  rewardcache = function_bb07ec7c683a525d(var_b0629393c80574b2);
  reward_cache::function_8cb9542d8aedb5f7(rewardcache, player, reservedslotindex, item);
}

function function_6c4b2bdaa921d609(var_b0629393c80574b2) {
  if(isDefined(var_b0629393c80574b2) && var_b0629393c80574b2.var_60d815cc9ea0ee96) {
    var_b0629393c80574b2.allowdespawn = 0;
  }
}

function function_91dcd938272d2758(var_b0629393c80574b2) {
  if(!isDefined(var_b0629393c80574b2) || !var_b0629393c80574b2.var_60d815cc9ea0ee96) {
    return;
  }

  if(var_b0629393c80574b2.allowdespawn) {
    return;
  }

  var_b0629393c80574b2.allowdespawn = 1;
  var_b0629393c80574b2 notify(#"hash_ae85b4a2ca4160db");
}

function function_4860fbccb419e9f4(var_b0629393c80574b2) {
  assert(isDefined(var_b0629393c80574b2));
  assert(var_b0629393c80574b2.var_60d815cc9ea0ee96);
  return !var_b0629393c80574b2.allowdespawn;
}

function private function_d3750a49184ae923(var_b0629393c80574b2) {
  if(function_4860fbccb419e9f4(var_b0629393c80574b2)) {
    var_b0629393c80574b2 waittill(#"hash_ae85b4a2ca4160db");
  }
}

function private function_338f7faf32cb3ea(var_b0629393c80574b2, durationseconds) {
  rewardcache = var_b0629393c80574b2.rewardcache;
  rewardcache endon(#"despawn");
  function_6c4b2bdaa921d609(var_b0629393c80574b2);
  wait durationseconds;
  function_91dcd938272d2758(var_b0629393c80574b2);
}

function private function_b0b4f3eb2302158a(rewardcachesettings, rewardcachebehaviorsettings, playergroups, placementstruct, func_openlootablecontainer, var_c74a1c6030ca10fb, lootfunctionargs, func_oncacheitemtaken, func_onitemadded, var_baee98df379448aa) {
  if(!function_26a4d001b3356088()) {
    function_402188db6a1d0870();
  }

  if(!isstruct(rewardcachesettings) || !rewardcachesettings.var_ed9af280ad7bd97c) {
    function_b700b19071b0f9c4(var_baee98df379448aa);
    return;
  }

  if(!isDefined(rewardcachebehaviorsettings) || !isstruct(rewardcachesettings) || !rewardcachebehaviorsettings.var_3a206bc82beee5c6) {
    function_b700b19071b0f9c4(var_baee98df379448aa);
    return;
  }

  function_6153d826a1dc1c2b(rewardcachesettings, rewardcachebehaviorsettings);
  spawndelayseconds = namespace_15dfbdeb8b2ff6b9::getspawndelayseconds(rewardcachebehaviorsettings);

  if(spawndelayseconds > 0) {
    wait spawndelayseconds;
  }

  var_2d262fd6dcf3a710 = rewardcachesettings;
  thread function_80188b36823c9f9(var_2d262fd6dcf3a710, var_baee98df379448aa, rewardcachebehaviorsettings);
  reward_cache::spawnrewardcache(rewardcachesettings, playergroups, placementstruct, func_openlootablecontainer, var_c74a1c6030ca10fb, lootfunctionargs, func_oncacheitemtaken, func_onitemadded, var_2d262fd6dcf3a710);
}

function private function_80188b36823c9f9(var_2d262fd6dcf3a710, var_baee98df379448aa, rewardcachebehaviorsettings) {
  var_2d262fd6dcf3a710 waittill(#"hash_4f4a891a302e4c2c", rewardcache);

  if(!isDefined(rewardcache)) {
    function_b700b19071b0f9c4(var_baee98df379448aa);
    return;
  }

  var_b0629393c80574b2 = function_be98659c5d0fae2f(rewardcache, rewardcachebehaviorsettings);
  function_2cbcdc4a24e62ef5(var_b0629393c80574b2);
  function_5e35e4ae1369b322(var_b0629393c80574b2);

  if(isDefined(var_baee98df379448aa)) {
    var_baee98df379448aa notify(#"hash_db90bb68b59b48ea", var_b0629393c80574b2);
  }
}

function private function_be98659c5d0fae2f(rewardcache, rewardcachebehaviorsettings) {
  if(!isDefined(level.var_35571fb95053f1c2)) {
    level.var_35571fb95053f1c2 = 0;
  } else {
    level.var_35571fb95053f1c2++;
  }

  var_b0629393c80574b2 = spawnStruct();
  var_b0629393c80574b2.rewardcache = rewardcache;
  var_b0629393c80574b2.behaviorsettings = rewardcachebehaviorsettings;
  var_b0629393c80574b2.allowdespawn = 1;
  var_b0629393c80574b2.id = level.var_35571fb95053f1c2;
  var_b0629393c80574b2.var_60d815cc9ea0ee96 = 1;
  return var_b0629393c80574b2;
}

function private function_26a4d001b3356088() {
  return isDefined(level.var_ee3f4f00e3ffc473);
}

function private function_402188db6a1d0870() {
  level.var_ee3f4f00e3ffc473 = [];
  callback::add(#"player_connect", &function_c00388453e7dc3aa);
  callback::add(#"player_disconnect", &function_f9e41a4119386314);
  scriptable::scriptable_addusedcallback(&reward_cache::function_b7a770407e22d02);
}

function private function_5e35e4ae1369b322(var_b0629393c80574b2) {
  level.var_ee3f4f00e3ffc473[level.var_ee3f4f00e3ffc473.size] = var_b0629393c80574b2;
}

function private function_5b8bc7acb8b3c4c3(var_b0629393c80574b2) {
  level.var_ee3f4f00e3ffc473 = arrayremove(level.var_ee3f4f00e3ffc473, var_b0629393c80574b2);
}

function private function_6153d826a1dc1c2b(rewardcachesettings, rewardcachebehaviorsettings) {
  if(namespace_15dfbdeb8b2ff6b9::function_1ea817783d320429(rewardcachebehaviorsettings)) {
    reward_cache_settings::function_d1085ce094e377e(rewardcachesettings, 0);
  }
}

function private function_2cbcdc4a24e62ef5(var_b0629393c80574b2) {
  rewardcache = var_b0629393c80574b2.rewardcache;
  despawnwhenempty = namespace_15dfbdeb8b2ff6b9::function_1ea817783d320429(var_b0629393c80574b2.behaviorsettings);

  if(despawnwhenempty) {
    foreach(grouprewardcache in rewardcache.grouprewardcaches) {
      thread function_9f36b8b0778bd3fe(var_b0629393c80574b2, grouprewardcache);
    }
  }

  thread function_93cdbf2e045e13d3(var_b0629393c80574b2);
  thread function_7d6dfc0f42ab5503(var_b0629393c80574b2);
  thread function_90fedd8f3a1d538a(var_b0629393c80574b2);
}

function private function_9f36b8b0778bd3fe(var_b0629393c80574b2, grouprewardcache) {
  rewardcache = grouprewardcache.rewardcacheowner;
  rewardcache endon(#"despawn");

  while(true) {
    grouprewardcache waittill(#"closed");
    function_d3750a49184ae923(var_b0629393c80574b2);

    if(reward_cache::grouprewardcache_isempty(grouprewardcache)) {
      reward_cache::function_5ce279fad829a1be(grouprewardcache);
    }

    function_58a0c9b4ebe9b5e2(var_b0629393c80574b2);
  }
}

function private function_93cdbf2e045e13d3(var_b0629393c80574b2) {
  despawntimerseconds = namespace_15dfbdeb8b2ff6b9::function_3b032208530a328e(var_b0629393c80574b2.behaviorsettings);
  rewardcache = var_b0629393c80574b2.rewardcache;
  rewardcache endon(#"despawn");
  wait despawntimerseconds;
  function_d3750a49184ae923(var_b0629393c80574b2);
  function_c14ca9c329a7c858(var_b0629393c80574b2);
}

function private function_7d6dfc0f42ab5503(var_b0629393c80574b2) {
  rewardcache = var_b0629393c80574b2.rewardcache;
  rewardcache endon(#"despawn");
  despawndistance = namespace_15dfbdeb8b2ff6b9::getdespawndistance(var_b0629393c80574b2.behaviorsettings);
  despawndistancesquared = despawndistance * despawndistance;

  while(true) {
    function_d3750a49184ae923(var_b0629393c80574b2);
    playerowners = reward_cache::getplayerowners(rewardcache);

    if(function_7e102644df9fb124(playerowners, reward_cache::function_f4cf6bc9ebcdf5ea(rewardcache), despawndistancesquared)) {
      function_c14ca9c329a7c858(var_b0629393c80574b2);
    }

    wait 3;
  }
}

function private function_90fedd8f3a1d538a(var_b0629393c80574b2) {
  rewardcache = var_b0629393c80574b2.rewardcache;
  rewardcache endon(#"despawn");
  visibilitydistance = namespace_15dfbdeb8b2ff6b9::function_5874e3ceb9d44ec4(var_b0629393c80574b2.behaviorsettings);
  visibilitydistancesquared = visibilitydistance * visibilitydistance;

  while(true) {
    var_cb79e4cd3d2f91e9 = 0;

    foreach(player in reward_cache::function_78b44dd54ba16bd8(rewardcache)) {
      if(!isPlayer(player)) {
        if(!var_cb79e4cd3d2f91e9) {
          reward_cache::function_6c5a222c320939f0(rewardcache);
          var_cb79e4cd3d2f91e9 = 1;
        }

        continue;
      }

      if(distance2dsquared(player.origin, reward_cache::function_f4cf6bc9ebcdf5ea(rewardcache)) > visibilitydistancesquared) {
        reward_cache::function_ea1c739324051b81(rewardcache, player);
        continue;
      }

      reward_cache::function_cf0329c600b38bc5(rewardcache, player);
    }

    wait 0.5;
  }
}

function private function_ce78812f57b8f1fb(var_b0629393c80574b2) {
  rewardcache = var_b0629393c80574b2.rewardcache;
  rewardcache notify(#"despawn");
  var_b0629393c80574b2 notify(#"hash_d5be2202f1586d69");
  rewardcache endon(#"despawn");
  despawntriggerdelayseconds = namespace_15dfbdeb8b2ff6b9::function_5934560c8b643240(var_b0629393c80574b2.behaviorsettings);
  reward_cache::function_68e0647bec178162(rewardcache);
  wait despawntriggerdelayseconds;
  reward_cache::cleanuprewardcache(rewardcache);
  function_5b8bc7acb8b3c4c3(var_b0629393c80574b2);
}

function private function_bb07ec7c683a525d(rewardcachevariant) {
  if(!isstruct(rewardcachevariant)) {
    return;
  }

  if(rewardcachevariant.isrewardcache) {
    return rewardcachevariant;
  }

  if(rewardcachevariant.var_60d815cc9ea0ee96) {
    return rewardcachevariant.rewardcache;
  }

  return;
}

function private function_58a0c9b4ebe9b5e2(var_b0629393c80574b2) {
  if(reward_cache::isempty(var_b0629393c80574b2.rewardcache)) {
    function_c14ca9c329a7c858(var_b0629393c80574b2);
  }
}

function private function_c00388453e7dc3aa(params) {
  connectedplayer = self;

  foreach(var_b0629393c80574b2 in level.var_ee3f4f00e3ffc473 ?? []) {
    reward_cache::function_83a7eac64f333f2(var_b0629393c80574b2.rewardcache, connectedplayer);
  }
}

function private function_f9e41a4119386314(params) {
  disconnectedplayer = self;

  foreach(var_b0629393c80574b2 in level.var_ee3f4f00e3ffc473 ?? []) {
    reward_cache::function_e4abcad98e325366(var_b0629393c80574b2.rewardcache, disconnectedplayer);
  }
}

function private function_b700b19071b0f9c4(var_d183fae00e665a75) {
  if(isDefined(var_d183fae00e665a75)) {
    var_d183fae00e665a75 notify(#"hash_db90bb68b59b48ea", undefined);
  }
}

function private function_7e102644df9fb124(players, origin, var_37dca7b18a971aaa) {
  foreach(player in players) {
    if(isPlayer(player) && distance2dsquared(player.origin, origin) <= var_37dca7b18a971aaa) {
      return false;
    }
  }

  return true;
}