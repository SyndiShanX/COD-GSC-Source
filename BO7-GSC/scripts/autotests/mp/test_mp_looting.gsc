/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_looting.gsc
****************************************************/

#using script_117af1647d87ca8e;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\mp\loot\common_item;

#namespace test_mp_looting;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_looting.gsc", #"test", &function_749fab9fb8e11de7, &setup, &cleanup);
}

function function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();
  autotests::function_4ddb63d6ba60493b("Prematch completed");
  var_e0643153a905428 = player autotests_utility::function_45bd3f7c256d2e0e() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Prematch completed", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_looting.gsc", 33);
  autotests::function_6bea76bb2060a98a("Prematch completed");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  namespace_5f49e8ddde5637af::function_382210a9dfaa08ce();
  wait 0.1;
  bundle = level.autotests.var_2d8db9854390eecd.bundle;

  if(bundle.var_6f84aadd16f5ce88) {
    var_ebdc9397ab195484 = function_c9e4c8f17987bbf8(bundle.var_c9e301ab59cdd3e);
    var_63a718d91714219d = autotests::function_e5040106e5cc1c59("Valid reusable caches found?", var_ebdc9397ab195484.size, 0, "scripts/autotests/mp/test_mp_looting.gsc", 45);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    function_66805bf6ee9cc1cc(var_ebdc9397ab195484);
    namespace_5f49e8ddde5637af::function_382210a9dfaa08ce();
  }

  caches = function_4a110bc95b4f3150(undefined, bundle.var_d153ccf32da07df7);
  var_63a718d91714219d = autotests::function_e5040106e5cc1c59("Valid caches found?", caches.size, 0, "scripts/autotests/mp/test_mp_looting.gsc", 54);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  wait 0.1;
  function_f25a11b3d4f79344(caches);
  return 0;
}

function private setup() {
  autotests::function_5c8c87763724c132();
  autotests_utility::setup();
  namespace_5f49e8ddde5637af::function_382210a9dfaa08ce();
  player = autotests_utility_player::get_player();
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Player found?", player, "scripts/autotests/mp/test_mp_looting.gsc", 70);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  player namespace_5f49e8ddde5637af::function_379674618bc153e4();
  player common_item::function_bbba261e6fdc7e52("gulag_token");
  player function_ffb0711adb6d8d0d();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player is autopiloted?", isautopilot(player), "scripts/autotests/mp/test_mp_looting.gsc", 76);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  bundle = level.autotests.var_2d8db9854390eecd.bundle;

  if(bundle.var_3d5cd7c920f6e160) {
    autotests::function_236bde2f214dc486(@ "hash_cebc6af705aff95f", 1);
  }

  player callback::add(#"player_item_pickup", &function_3c236671bede9b84);
  autotests::function_236bde2f214dc486(@ "hash_fd0c403fee9dc217", 5);
  return 1;
}

function private cleanup() {
  namespace_5f49e8ddde5637af::function_382210a9dfaa08ce();
  autotests_utility::cleanup();
  player = autotests_utility_player::get_player();
  player playerexitautopilotmode();
  player function_8b20e85d1fc96cfc();
  autotests_utility::function_e1dde393cecb67b9();
  player callback::remove(#"player_item_pickup", &function_3c236671bede9b84);
}

function private function_4a110bc95b4f3150(cachename, var_d153ccf32da07df7) {
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Cache name valid type? ", !isDefined(cachename) || isstring(cachename), "scripts/autotests/mp/test_mp_looting.gsc", 115);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  player = autotests_utility_player::get_player();
  caches = getentitylessscriptablearray(cachename, undefined, player.origin, 1000000, "body");

  if(var_d153ccf32da07df7 && caches.size > var_d153ccf32da07df7) {
    var_e7a586e546b18833 = caches.size - var_d153ccf32da07df7;

    for(index = caches.size - 1; index >= var_d153ccf32da07df7; index--) {
      caches[caches.size - 1] = undefined;
    }
  }

  var_3dd4ea2f73c43dba = [];

  foreach(cache in caches) {
    if(cache.var_6fa75f5b8ee58f35) {
      continue;
    }

    state = cache getscriptablepartstate("body", 1);

    if(state == #"closed_usable" || state == #"closed_usable_no_collision") {
      var_3dd4ea2f73c43dba[var_3dd4ea2f73c43dba.size] = cache;
    }
  }

  return var_3dd4ea2f73c43dba;
}

function private function_c9e4c8f17987bbf8(var_d153ccf32da07df7) {
  return function_4a110bc95b4f3150("br_reusable_loot_cache", var_d153ccf32da07df7);
}

function private function_66805bf6ee9cc1cc(caches) {
  function_f25a11b3d4f79344(caches);
  namespace_5f49e8ddde5637af::function_382210a9dfaa08ce();
  autotests::function_9b1a7c6c9511053d("Waiting for reusable caches to close");
  wait 5;
  function_f25a11b3d4f79344(caches);
  autotests::function_d84657f448aaeef6("reusable caches work?", 1, "scripts/autotests/mp/test_mp_looting.gsc", 165);
}

function private function_f25a11b3d4f79344(caches) {
  foreach(cache in caches) {
    function_5344963be2d283df(cache);
  }
}

function private function_5344963be2d283df(cache) {
  player = autotests_utility_player::get_player();
  player function_4a16595b53d75b6a(cache);
  player namespace_7f6baf0172616aef::function_503367f224b96494();
  wait 1;
  player function_540ca32273f5c244(cache);
  player function_8b20e85d1fc96cfc();
}

function private function_8b20e85d1fc96cfc() {
  level.autotests.var_2d8db9854390eecd.var_43c23f2f5216496b = undefined;
  namespace_5f49e8ddde5637af::function_379674618bc153e4();
  common_item::function_bbba261e6fdc7e52("gulag_token");
}

function private function_4a16595b53d75b6a(cache) {
  forward = anglesToForward(cache.angles);
  position = cache.origin + forward * 40;
  self setOrigin(autotests_utility::function_78cce6d4dbd203c0(position));
  autotests_utility_player::function_81ff5eca0d622fb9(cache.origin);

  if(getdvarint(@ "hash_9326990549e007e4", 0)) {
    var_d0001bcf8f86189b = self getEye();
    sphere(var_d0001bcf8f86189b, 5, (0, 1, 1), undefined, 600);
    debug::line(var_d0001bcf8f86189b, cache.origin, (1, 1, 1), 20);
    sphere(cache.origin, 5, (1, 1, 1), undefined, 600);
  }
}

function private function_540ca32273f5c244(cache) {
  lootarray = getlootscriptablearrayinradius(undefined, undefined, self.origin, 200);
  var_ab3a1db2845e515f = 0;
  cachebundlename = common_item::function_33a2c00e46263d99(cache);

  if(cachebundlename) {
    var_ab3a1db2845e515f = getscriptbundlefieldvalue(cachebundlename, #"hash_9dcd1e50a04d9a36");
  }

  var_b1fc987a18f27ed = ["dmz_hidden_container", "br_loot_cache", "br_loot_cache_lege", "br_reusable_loot_cache"];

  for(index = lootarray.size - 1; index >= 0; index--) {
    loot = lootarray[index];

    if(loot.targetname == "loot_container" || arraycontains(var_b1fc987a18f27ed, loot.type)) {
      lootarray[index] = undefined;

      if(isint(index)) {
        function_cdc669dbc8ea2101(lootarray);
      }
    }
  }

  if(lootarray.size == 0 && var_ab3a1db2845e515f) {
    autotests::function_9b1a7c6c9511053d("No loot spawned as allowGroundLootAutoLoot was enabled for cache");
    return;
  }

  var_8cc2edd5fd88b626 = level.autotests.var_2d8db9854390eecd.var_43c23f2f5216496b;
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Loot spawned from " + cache.type + " [" + cache.index + "]?", lootarray.size || cache.contents.size == var_8cc2edd5fd88b626.size, "scripts/autotests/mp/test_mp_looting.gsc", 249);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  if(getdvarint(@ "hash_9326990549e007e4", 0)) {
    foreach(content in cache.contents) {
      logstring("test_mp_looting::test_loot_spawned - cache content " + common_item::function_105527001e21028d(content.lootid));
    }

    foreach(loot in var_8cc2edd5fd88b626) {
      logstring("test_mp_looting::test_loot_spawned - lootAutoPickedUp " + common_item::function_105527001e21028d(loot));
    }

    foreach(lootscriptable in lootarray) {
      logstring("test_mp_looting::test_loot_spawned - scriptable found nearby " + lootscriptable.type);
    }
  }

  var_c764ddc764a426c4 = lootarray.size;

  for(index = 0; index < var_c764ddc764a426c4; index++) {
    foreach(lootscriptable in lootarray) {
      if(!lootscriptable) {
        continue;
      }

      function_729ec39292fa4a8a(lootscriptable);
      break;
    }
  }

  var_216c9c8d0829ce2 = 1;
  var_43c23f2f5216496b = level.autotests.var_2d8db9854390eecd.var_43c23f2f5216496b;

  foreach(content in cache.contents) {
    if(!var_43c23f2f5216496b[content.lootid]) {
      var_216c9c8d0829ce2 = 0;
      break;
    }
  }

  if(getdvarint(@ "hash_9326990549e007e4", 0)) {
    foreach(var_ecefd058fb2e88d0 in var_43c23f2f5216496b) {
      logstring("test_mp_looting::test_loot_spawned - item picked up " + common_item::function_105527001e21028d(var_ecefd058fb2e88d0));
    }
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Correct loot spawned and picked up from " + cache.type + " [" + cache.index + "]?", var_216c9c8d0829ce2, "scripts/autotests/mp/test_mp_looting.gsc", 305);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function private function_729ec39292fa4a8a(item) {
  autotests_utility::flag_clear("picked_up");
  itemtype = item.type;
  partname = item function_84ad2f70189ee7c3();
  useposition = item function_4951de6fef532028(partname) ?? item.origin;
  position = useposition + (1, 0, 0) * 40;
  self setOrigin(autotests_utility::function_78cce6d4dbd203c0(position));
  autotests_utility_player::function_81ff5eca0d622fb9(useposition);

  if(getdvarint(@ "hash_9326990549e007e4", 0)) {
    var_d0001bcf8f86189b = self getEye();
    sphere(item.origin, 5, (1, 1, 1), undefined, 600);
    sphere(var_d0001bcf8f86189b, 5, (0, 1, 1), undefined, 600);
    sphere(useposition, 5, (0, 0, 1), undefined, 600);
    debug::line(var_d0001bcf8f86189b, item.origin, (1, 1, 1), 20);
  }

  var_5996384dd6f13c53 = namespace_7f6baf0172616aef::function_bc34af2956b87dca();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("test_mp_looting::test_loot_pickup Player interact " + itemtype, var_5996384dd6f13c53, "scripts/autotests/mp/test_mp_looting.gsc", 332);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function private function_3c236671bede9b84(params) {
  var_43c23f2f5216496b = level.autotests.var_2d8db9854390eecd.var_43c23f2f5216496b;
  lootid = common_item::function_779887309ec71dfe(params.itembundle);

  if(getdvarint(@ "hash_9326990549e007e4", 0)) {
    logstring("test_mp_looting::on_pickup - " + common_item::function_105527001e21028d(lootid));
  }

  level.autotests.var_2d8db9854390eecd.var_43c23f2f5216496b[lootid] = lootid;
  autotests_utility::flag_set("picked_up");
}