/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_buystation.gsc
*******************************************************/

#using script_117af1647d87ca8e;
#using scripts\mp\loot\common_inventory.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\mp\loot\common_kiosk.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\loot\common_item_database.gsc;
#using script_6395e6ab2f9d20a6;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace test_mp_buystation;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_buystation.gsc", #"test", &function_749fab9fb8e11de7, &setup, &cleanup);
}

function function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();
  kiosk = level.autotests.var_2d8db9854390eecd.kiosk;
  function_48f176458b753c6f(player, kiosk);
  function_365e3b7b730a05ae(player);
  function_822447ac9bd703ac(player);
  bundle = level.autotests.var_2d8db9854390eecd.bundle;

  if(bundle.var_47216c05499a19f) {
    autotests::function_4ddb63d6ba60493b("Can player buy all items?");
    var_e0643153a905428 = function_5bde9d1a66659121(player) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Can player buy all items?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_buystation.gsc", 43);
    autotests::function_6bea76bb2060a98a("Can player buy all items?");
    autotests::function_fd908a9139754710(var_e0643153a905428);
  }

  if(level.usegulag) {
    utility::callsharedfunc(#"gulag", #"hash_aac85e1d99ece289", "circle_index", 0);
  }

  if(bundle.testbuyback) {
    teammate = level.autotests.var_2d8db9854390eecd.teammates[0];
    autotests::function_4ddb63d6ba60493b("Teammate killed?");
    var_e0643153a905428 = kill_player(teammate) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Teammate killed?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_buystation.gsc", 54);
    autotests::function_6bea76bb2060a98a("Teammate killed?");
    autotests::function_fd908a9139754710(var_e0643153a905428);
    autotests::function_4ddb63d6ba60493b("Teammate bought back?");
    var_e0643153a905428 = function_c7dc0795de66655b(teammate, player) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Teammate bought back?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_buystation.gsc", 55);
    autotests::function_6bea76bb2060a98a("Teammate bought back?");
    autotests::function_fd908a9139754710(var_e0643153a905428);
    wait 3;
  }

  if(bundle.var_8342386e0502a424) {
    autotests::function_4ddb63d6ba60493b("Player's teammates killed?");
    var_e0643153a905428 = function_ee4971c710bc6e69(player) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Player's teammates killed?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_buystation.gsc", 63);
    autotests::function_6bea76bb2060a98a("Player's teammates killed?");
    autotests::function_fd908a9139754710(var_e0643153a905428);
    autotests::function_4ddb63d6ba60493b("Player's teammates bought back?");
    var_e0643153a905428 = function_aa182487b7b8454c(player) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Player's teammates bought back?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_buystation.gsc", 64);
    autotests::function_6bea76bb2060a98a("Player's teammates bought back?");
    autotests::function_fd908a9139754710(var_e0643153a905428);
  }

  return false;
}

function private setup() {
  autotests_utility::setup();
  function_b5d714e02b35e15e();
  player = autotests_utility_player::get_player();
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Player found?", player, "scripts/autotests/mp/test_mp_buystation.gsc", 77);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  autotests::function_4ddb63d6ba60493b("Prematch completed");
  var_e0643153a905428 = player autotests_utility::function_45bd3f7c256d2e0e() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Prematch completed", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_buystation.gsc", 78);
  autotests::function_6bea76bb2060a98a("Prematch completed");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  kiosk = function_1c5cd1be428bdec5();
  kiosk common_kiosk::function_b38c02465b74f76f(kiosk.overrideindex, kiosk.index);
  level.autotests.var_2d8db9854390eecd.kiosk = kiosk;
  player function_ffb0711adb6d8d0d();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player is autopiloted?", isautopilot(player), "scripts/autotests/mp/test_mp_buystation.gsc", 85);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  spawnoptions = common_item::function_65c7b093a7001815(player.origin, player.angles);
  spawnoptions.isdeathevent = 1;
  player common_inventory::function_71114c5adfb01f7b(spawnoptions);
  player common_item::function_bbba261e6fdc7e52("gulag_token");
  level callback::add(#"br_player_respawn", &function_dea19b99ffba4d9e);
  level autotests_utility::function_4104f641c0755805(#"br_player_respawn", "player_respawn");
  level autotests_utility::function_4104f641c0755805(#"hash_906ce08d1b0ca8ce", "team_revive_purchased");
  common_item::cleanup_all_items();
  return 1;
}

function private function_b5d714e02b35e15e() {
  player = autotests_utility_player::get_player();

  for(index = 0; index < 2; index++) {
    botdata = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 90 * (index + 1));
    bot = namespace_7f6baf0172616aef::function_b04d08d80ae08dcb(player, botdata);
    var_63a718d91714219d = autotests::function_36ed835262a19e53("Bot" + index + "spawned?", bot, "scripts/autotests/mp/test_mp_buystation.gsc", 112);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    level.autotests.var_2d8db9854390eecd.teammates[index] = bot;
  }
}

function private cleanup() {
  player = autotests_utility_player::get_player();
  player playerexitautopilotmode();
  player common_kiosk::_closepurchasemenuwithresponse(2);
  common_item::cleanup_all_items();
  autotests_utility::cleanup();
  namespace_7f6baf0172616aef::kick_all_bots();
  level callback::remove(#"br_player_respawn", &function_dea19b99ffba4d9e);
  level autotests_utility::function_d7024dbc3f1b86f5(#"br_player_respawn", "player_respawn");
  level autotests_utility::function_d7024dbc3f1b86f5(#"hash_906ce08d1b0ca8ce", "team_revive_purchased");
}

function private function_1c5cd1be428bdec5() {
  foreach(kiosk in level.var_4ace53e164079136.instances) {
    if(!kiosk.var_6fa75f5b8ee58f35) {
      var_5b0c0b13d222157f = kiosk;
      break;
    }
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Kiosk found?", var_5b0c0b13d222157f, "scripts/autotests/mp/test_mp_buystation.gsc", 143);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  return var_5b0c0b13d222157f;
}

function private function_48f176458b753c6f(player, kiosk) {
  kioskposition = anglesToForward(kiosk.angles) * 50 + kiosk.origin;
  player setOrigin(kioskposition);
  waitframe();
  partname = kiosk function_84ad2f70189ee7c3();
  useposition = kiosk function_4951de6fef532028(partname);
  player autotests_utility_player::function_81ff5eca0d622fb9(useposition);
}

function private function_822447ac9bd703ac(player) {
  player botpressbutton("use", 1);
  wait 1;
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player successfully interacted with kiosk?", player.common_kiosk && player.armorykioskpurchaseallowed, "scripts/autotests/mp/test_mp_buystation.gsc", 164);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function private kill_player(player) {
  autotests_utility_player::function_988b6029b82767d5(player, player, 1);
  var_63a718d91714219d = autotests::function_ae5837f8e14d9b71("Player dead?", player::isreallyalive(player), "scripts/autotests/mp/test_mp_buystation.gsc", 171);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function private function_ee4971c710bc6e69(player) {
  teamplayers = teams::getteamdata(player.team, "players");
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Player has correct number of teammates?", teamplayers.size - 1, 2, "scripts/autotests/mp/test_mp_buystation.gsc", 177);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  foreach(index, teamplayer in teamplayers) {
    if(teamplayer == player) {
      continue;
    }

    autotests_utility_player::function_988b6029b82767d5(teamplayer, teamplayer, 1);
    var_63a718d91714219d = autotests::function_ae5837f8e14d9b71("Teammate " + index + " dead?", player::isreallyalive(teamplayer), "scripts/autotests/mp/test_mp_buystation.gsc", 187);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }
}

function private function_365e3b7b730a05ae(player) {
  var_fbdae57064105fd1 = player item_currency::get_currency().count;
  amount = 40000;
  namespace_5f49e8ddde5637af::function_1434ac34b0a88b24(player, amount);
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Player received money?", player item_currency::get_currency().count - var_fbdae57064105fd1, amount, "scripts/autotests/mp/test_mp_buystation.gsc", 198);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function private function_c7dc0795de66655b(revivee, var_2d57baafb06041cd) {
  teamplayers = teams::getteamdata(var_2d57baafb06041cd.team, "players");
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Player has correct number of teammates?", teamplayers.size - 1, 2, "scripts/autotests/mp/test_mp_buystation.gsc", 204);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  foreach(index, player in teamplayers) {
    if(player == revivee) {
      var_a74bbdd15b98fa2a = index + 1;
      break;
    }
  }

  autotests_utility::flag_clear("player_respawn");
  var_2d57baafb06041cd common_kiosk::onarmorykioskpurchase("br_team_revive", var_a74bbdd15b98fa2a);
  autotests::function_9b1a7c6c9511053d("Buyback initiated");
  var_d6b63e33f7bced93 = autotests_utility::flag_wait_or_timeout("player_respawn", 4) != "timeout";
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player bought back?", player::isreallyalive(revivee) && var_d6b63e33f7bced93, "scripts/autotests/mp/test_mp_buystation.gsc", 221);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  level.autotests.var_2d8db9854390eecd.var_ecb9dfa630d808a9 = undefined;
}

function private function_aa182487b7b8454c(player) {
  player common_kiosk::onarmorykioskpurchase("br_team_revive_all", undefined);
  autotests::function_9b1a7c6c9511053d("Buyback initiated");
  var_63a718d91714219d = autotests::function_5a83667c07051e27("Team revive purchase went through?", level, ["team_revive_purchased"], 1, "scripts/autotests/mp/test_mp_buystation.gsc", 230);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  teamplayers = teams::getteamdata(player.team, "players");
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Player has correct number of teammates?", teamplayers.size - 1, 2, "scripts/autotests/mp/test_mp_buystation.gsc", 233);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  wait 4 + level.var_797b14a7ea4df55.var_92537005e91d2306 * 1;
  var_ecb9dfa630d808a9 = level.autotests.var_2d8db9854390eecd.var_ecb9dfa630d808a9;
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("All teammates were bought back?", var_ecb9dfa630d808a9, 2, "scripts/autotests/mp/test_mp_buystation.gsc", 237);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  foreach(index, teamplayer in teamplayers) {
    if(teamplayer == autotests_utility_player::get_player()) {
      continue;
    }

    var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player " + index + " alive?", player::isreallyalive(player), "scripts/autotests/mp/test_mp_buystation.gsc", 246);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }

  level.autotests.var_2d8db9854390eecd.var_ecb9dfa630d808a9 = undefined;
}

function private function_5bde9d1a66659121(player) {
  var_7aec506ac6322f52 = player.common_kiosk.overrideindex;
  var_cd084a943bd584cf = common_kiosk::function_c3950de54d46edf();

  foreach(kiosk in var_cd084a943bd584cf) {
    if(kiosk["index"] == var_7aec506ac6322f52) {
      items = kiosk["items"];
      break;
    }
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Buy station has items?", items.size, "scripts/autotests/mp/test_mp_buystation.gsc", 266);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  foreach(itemref, item in items) {
    autotests::function_4ddb63d6ba60493b("Can buy " + itemref + " item?");
    var_e0643153a905428 = function_ce797b2ff190267(player, itemref, item["cost"], player.common_kiosk.index) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Can buy " + itemref + " item?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_buystation.gsc", 270);
    autotests::function_6bea76bb2060a98a("Can buy " + itemref + " item?");
    autotests::function_fd908a9139754710(var_e0643153a905428);
  }
}

function private function_ce797b2ff190267(player, entryref, itemcost, kioskindex) {
  itemindex = common_kiosk::function_831cebfde57b193f(entryref);
  itemdata = common_kiosk::function_74433c19fcc10b90(itemindex);
  bundlename = common_item_database::function_a4f0a21951180013(itemdata.ref);

  if(!bundlename) {
    return 5;
  }

  itembundle = getscriptbundle(bundlename);
  oldcount = player namespace_5f49e8ddde5637af::get_item(itembundle).count ?? 0;
  var_cddf72fa2c71dc69 = player item_currency::get_currency().count;
  var_2a83425ce702a257 = level.var_7fb7160d09d1ef50[player.common_kiosk.index].stock[entryref];

  if(isDefined(var_2a83425ce702a257) && !var_2a83425ce702a257) {
    return 5;
  }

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
  autotests::function_9b1a7c6c9511053d("Money check: passed " + var_4e18a87bf8a4b5de + ", oldMoney " + var_cddf72fa2c71dc69 + ", newMoney " + var_344ebee585c4af58);
  autotests::function_9b1a7c6c9511053d("Count check: passed " + var_8d3e53f7a29904af + ", oldCount " + oldcount + ", newCount " + newcount);
  autotests::function_9b1a7c6c9511053d("Stock check: passed " + var_404a64d8f8388cb0 + ", oldStock " + var_2a83425ce702a257 + ", newStock " + newstock);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Item " + entryref + " bought?", var_4e18a87bf8a4b5de && var_8d3e53f7a29904af && var_404a64d8f8388cb0, "scripts/autotests/mp/test_mp_buystation.gsc", 319);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  spawnoptions = common_item::function_65c7b093a7001815(player.origin, player.angles);
  player common_item::function_df311537e0426654(item.type, itembundle, spawnoptions);
}

function private function_dea19b99ffba4d9e(params) {
  count = level.autotests.var_2d8db9854390eecd.var_ecb9dfa630d808a9 ?? 0;
  level.autotests.var_2d8db9854390eecd.var_ecb9dfa630d808a9 = count + 1;
  autotests::function_9b1a7c6c9511053d("Player respawned");
}