/********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7dcaab7026970c.gsc
********************************************/

#using script_117af1647d87ca8e;
#using scripts\mp\loot\common_inventory.gsc;
#using scripts\mp\loot\common_kiosk.gsc;
#using scripts\mp\loot\common_item_database.gsc;
#using script_6395e6ab2f9d20a6;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;
#using scripts\mp\utility\player;
#using scripts\mp\utility\teams;

#namespace namespace_9b3e525def37c0df;

function function_5a030dd4450c1448(var_e0643153a905428) {
  return !isDefined(var_e0643153a905428) || var_e0643153a905428 == 0 || var_e0643153a905428 == 5 || var_e0643153a905428 == 10 || var_e0643153a905428 == 9;
}

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_buystation.gsc", #"test", &function_749fab9fb8e11de7, &setup, &cleanup);
}

function function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();
  autotests::function_4ddb63d6ba60493b("Prematch completed");
  var_e0643153a905428 = player autotests_utility::function_45bd3f7c256d2e0e() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Prematch completed", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_buystation.gsc", 28);
  autotests::function_6bea76bb2060a98a("Prematch completed");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_18e62e2a69c9cea2();
  wait 0.1;
  function_d9c6e65e04a90da3();
  wait 0.1;
  bundle = level.autotests.var_2d8db9854390eecd.bundle;

  if(bundle.var_47216c05499a19f) {
    wait 1;
    autotests::function_4ddb63d6ba60493b("Bot 1 buy all items");
    var_e0643153a905428 = function_5bde9d1a66659121(level.autotests.var_2d8db9854390eecd.var_28d6bd6f401657d6) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Bot 1 buy all items", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_buystation.gsc", 43);
    autotests::function_6bea76bb2060a98a("Bot 1 buy all items");
    autotests::function_fd908a9139754710(var_e0643153a905428);
  }

  if(level.usegulag) {
    utility::callsharedfunc(#"gulag", #"hash_aac85e1d99ece289", "circle_index", 0);
  }

  if(bundle.testbuyback) {
    function_9e375cbb2415a0b4();
    wait 0.1;
    function_f2c7dcc6dc59ac61();
    wait 0.1;
  }

  if(bundle.var_8342386e0502a424) {
    function_4f88be5eff791e11();
    wait 0.1;
    function_2faa31da55ba1ada();
    wait 0.1;
  }

  return false;
}

function private setup() {
  autotests_utility::setup();
  function_b5d714e02b35e15e();
  player = autotests_utility_player::get_player();
  autotests::function_fd908a9139754710(autotests::function_36ed835262a19e53("Player found?", player, "scripts/autotests/mp/test_mp_buystation.gsc", 78));
  level.autotests.var_2d8db9854390eecd.player = player;
  common_item::cleanup_all_items();
  return true;
}

function private function_b5d714e02b35e15e() {
  player = autotests_utility_player::get_player();
  botdata = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 90);
  var_28d6be6f40165a09 = namespace_7f6baf0172616aef::function_b04d08d80ae08dcb(player, botdata);
  level.autotests.var_2d8db9854390eecd.var_28d6be6f40165a09 = var_28d6be6f40165a09;
  autotests::function_fd908a9139754710(autotests::function_36ed835262a19e53("Bot0 spawned?", var_28d6be6f40165a09, "scripts/autotests/mp/test_mp_buystation.gsc", 93));
  var_28d6bd6f401657d6 = namespace_7f6baf0172616aef::function_b04d08d80ae08dcb(player, botdata);
  level.autotests.var_2d8db9854390eecd.var_28d6bd6f401657d6 = var_28d6bd6f401657d6;
  var_28d6bd6f401657d6 common_inventory::function_71114c5adfb01f7b();
  autotests::function_fd908a9139754710(autotests::function_36ed835262a19e53("Bot1 spawned?", var_28d6bd6f401657d6, "scripts/autotests/mp/test_mp_buystation.gsc", 99));
}

function private cleanup() {
  common_item::cleanup_all_items();
  autotests_utility::cleanup();
  namespace_7f6baf0172616aef::kick_all_bots();
}

function private function_18e62e2a69c9cea2() {
  var_28d6bd6f401657d6 = level.autotests.var_2d8db9854390eecd.var_28d6bd6f401657d6;
  autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("Kiosk found?", level.var_4ace53e164079136.instances.size, "scripts/autotests/mp/test_mp_buystation.gsc", 113));
  kioskposition = level.var_4ace53e164079136.instances[0].origin;
  autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("Kiosk position defined?", isDefined(kioskposition), "scripts/autotests/mp/test_mp_buystation.gsc", 115));
  var_28d6bd6f401657d6 setOrigin(kioskposition);
  dir = var_28d6bd6f401657d6.origin - kioskposition;
  var_f094acecf74374db = anglesToForward(var_28d6bd6f401657d6.angles);
  angle = math::anglebetweenvectors(dir, var_f094acecf74374db);
  var_28d6bd6f401657d6.y = angle;
  return false;
}

function private function_9e375cbb2415a0b4() {
  var_28d6be6f40165a09 = level.autotests.var_2d8db9854390eecd.var_28d6be6f40165a09;
  autotests_utility_player::function_988b6029b82767d5(var_28d6be6f40165a09, var_28d6be6f40165a09, 1);
  return autotests::function_fd908a9139754710(autotests::function_36ed835262a19e53("bot0 dead?", !player::isreallyalive(var_28d6be6f40165a09), "scripts/autotests/mp/test_mp_buystation.gsc", 134));
}

function private function_4f88be5eff791e11() {
  var_28d6bd6f401657d6 = level.autotests.var_2d8db9854390eecd.var_28d6bd6f401657d6;
  teamplayers = teams::getteamdata(var_28d6bd6f401657d6.team, "players");

  foreach(index, player in teamplayers) {
    if(player == var_28d6bd6f401657d6) {
      continue;
    }

    autotests_utility_player::function_988b6029b82767d5(player, player, 1);
    autotests::function_fd908a9139754710(autotests::function_36ed835262a19e53("player " + index + "dead?", !player::isreallyalive(player), "scripts/autotests/mp/test_mp_buystation.gsc", 150));
  }
}

function private function_d9c6e65e04a90da3() {
  var_28d6bd6f401657d6 = level.autotests.var_2d8db9854390eecd.var_28d6bd6f401657d6;
  var_fbdae57064105fd1 = var_28d6bd6f401657d6 item_currency::get_currency().count;
  amount = 40000;
  namespace_5f49e8ddde5637af::function_1434ac34b0a88b24(var_28d6bd6f401657d6, amount);
  return autotests::function_fd908a9139754710(autotests::function_e50d1006e5d65c04("bot1 received money?", var_28d6bd6f401657d6 item_currency::get_currency().count - var_fbdae57064105fd1, amount, "scripts/autotests/mp/test_mp_buystation.gsc", 162));
}

function private function_f2c7dcc6dc59ac61() {
  var_28d6be6f40165a09 = level.autotests.var_2d8db9854390eecd.var_28d6be6f40165a09;
  var_28d6bd6f401657d6 = level.autotests.var_2d8db9854390eecd.var_28d6bd6f401657d6;
  var_28d6bd6f401657d6 namespace_7f6baf0172616aef::function_503367f224b96494();
  teamplayers = teams::getteamdata(var_28d6bd6f401657d6.team, "players");

  foreach(index, player in teamplayers) {
    if(player == var_28d6be6f40165a09) {
      var_7e64df280665517f = index + 1;
      break;
    }
  }

  var_28d6bd6f401657d6.armorykioskpurchaseallowed = 1;
  var_28d6bd6f401657d6 common_kiosk::onarmorykioskpurchase("br_team_revive", var_7e64df280665517f);
  wait 1;
  return autotests::function_fd908a9139754710(autotests::function_36ed835262a19e53("bot0 bought back?", player::isreallyalive(var_28d6be6f40165a09), "scripts/autotests/mp/test_mp_buystation.gsc", 189));
}

function private function_2faa31da55ba1ada() {
  var_28d6bd6f401657d6 = level.autotests.var_2d8db9854390eecd.var_28d6bd6f401657d6;
  var_28d6bd6f401657d6 namespace_7f6baf0172616aef::function_503367f224b96494();
  var_28d6bd6f401657d6.armorykioskpurchaseallowed = 1;
  var_28d6bd6f401657d6 common_kiosk::onarmorykioskpurchase("br_team_revive_all", undefined);
  wait 1;
  teamplayers = teams::getteamdata(var_28d6bd6f401657d6.team, "players");

  foreach(index, player in teamplayers) {
    autotests::function_fd908a9139754710(autotests::function_36ed835262a19e53("player " + index + " bought back?", player::isreallyalive(player), "scripts/autotests/mp/test_mp_buystation.gsc", 207));
  }
}

function private function_5bde9d1a66659121(player) {
  var_28d6bd6f401657d6 = level.autotests.var_2d8db9854390eecd.var_28d6bd6f401657d6;
  var_28d6bd6f401657d6 namespace_7f6baf0172616aef::function_503367f224b96494();
  var_28d6bd6f401657d6.armorykioskpurchaseallowed = 1;
  var_7aec506ac6322f52 = player.common_kiosk.overrideindex;
  var_cd084a943bd584cf = common_kiosk::function_c3950de54d46edf();

  foreach(kiosk in var_cd084a943bd584cf) {
    if(kiosk["index"] == var_7aec506ac6322f52) {
      items = kiosk["items"];
      break;
    }
  }

  foreach(item in items) {
    function_ce797b2ff190267(player, item["itemRef"], item["cost"], player.common_kiosk.index);
    wait 0.1;
  }
}

function private function_ce797b2ff190267(player, entryref, itemcost, kioskindex) {
  itemindex = common_kiosk::function_831cebfde57b193f(entryref);
  itemdata = common_kiosk::function_74433c19fcc10b90(itemindex);
  bundlename = common_item_database::function_a4f0a21951180013(itemdata.ref);

  if(!bundlename) {
    return;
  }

  itembundle = getscriptbundle(bundlename);
  oldcount = player namespace_5f49e8ddde5637af::get_item(itembundle).count ?? 0;
  var_cddf72fa2c71dc69 = player item_currency::get_currency().count;
  var_2a83425ce702a257 = level.var_7fb7160d09d1ef50[player.common_kiosk.index].stock[entryref];
  autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("item " + entryref + " has stock?", !isDefined(var_2a83425ce702a257) || var_2a83425ce702a257, "scripts/autotests/mp/test_mp_buystation.gsc", 258));
  player common_kiosk::onarmorykioskpurchase("br_item_purchase", itemindex);
  item = player namespace_5f49e8ddde5637af::get_item(itembundle);
  newcount = item.count ?? 0;
  var_344ebee585c4af58 = player item_currency::get_currency().count;
  newstock = level.var_7fb7160d09d1ef50[player.common_kiosk.index].stock[entryref];
  spawncount = itembundle.spawncount;

  if(!spawncount) {
    spawncount = 1;
  }

  var_4e18a87bf8a4b5de = var_cddf72fa2c71dc69 - var_344ebee585c4af58 == itemcost;
  var_8d3e53f7a29904af = newcount - oldcount == spawncount;
  var_404a64d8f8388cb0 = isDefined(var_2a83425ce702a257) && isDefined(newstock) ? var_2a83425ce702a257 - newstock == 1 : 1;
  logstring("item " + entryref + " moneyCheck: " + var_4e18a87bf8a4b5de + ", countCheck: " + var_8d3e53f7a29904af + ", stockCheck: " + var_404a64d8f8388cb0);
  autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("item " + entryref + " bought?", var_4e18a87bf8a4b5de && var_8d3e53f7a29904af && var_404a64d8f8388cb0, "scripts/autotests/mp/test_mp_buystation.gsc", 280));
  spawnoptions = common_item::function_65c7b093a7001815(player.origin, player.angles);
  player common_item::function_df311537e0426654(item.type, itembundle, spawnoptions);
}