/**************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_items.gsc
**************************************************/

#using script_117af1647d87ca8e;
#using scripts\mp\loot\common_inventory.gsc;
#using script_353e34c229ca1589;
#using scripts\mp\loot\common_item_database.gsc;
#using script_762e73cd6088bff;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;

#namespace test_mp_items;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_items.gsc", #"test", &function_749fab9fb8e11de7, &setup, &cleanup, &parameterize);
}

function private parameterize(datasets) {
  bundle = autotests::function_7e5880a960bfb79c(self.var_b7e05896f5147704);
  var_36c6199c9dd1a9b1 = namespace_5f49e8ddde5637af::function_5ac354a32140c47d(bundle.var_4dacd80f693331dd, bundle.var_738aec820910dd90, bundle.var_62043d3d7251ad39);
  return var_36c6199c9dd1a9b1.bundlenames;
}

function private function_749fab9fb8e11de7() {
  bundlename = self.parameters[0];
  itembundle = common_item::function_90c3e0c1fd55d6b6(hashcat(%"itemspawnentry:", bundlename));

  if(itembundle.ref) {
    refname = common_item_database::function_a4f0a21951180013(itembundle.ref);
    var_63a718d91714219d = autotests::function_36ed835262a19e53("Item ( ref: " + bundlename + ") bundle name from ref found?", refname, "scripts/autotests/mp/test_mp_items.gsc", 39);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }

  if(itembundle.scriptable) {
    scriptablename = common_item_database::function_ca9ca606e66b5911(itembundle.scriptable);
    var_63a718d91714219d = autotests::function_36ed835262a19e53("Item ( ref: " + bundlename + ") bundle name from scriptable found?", scriptablename, "scripts/autotests/mp/test_mp_items.gsc", 45);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }

  friendlybot = level.autotests.var_2d8db9854390eecd.friendlybot;
  friendlybot laststand::exit("last_stand_self_revive");
  autotests::function_4ddb63d6ba60493b("Spawn item?");
  var_e0643153a905428 = friendlybot function_a0c2fac94a72c984(bundlename, itembundle) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Spawn item?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_items.gsc", 54);
  autotests::function_6bea76bb2060a98a("Spawn item?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Pickup and drop item?");
  var_e0643153a905428 = friendlybot function_5f654a14ce7db2f7(bundlename, itembundle) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Pickup and drop item?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_items.gsc", 55);
  autotests::function_6bea76bb2060a98a("Pickup and drop item?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  testname = "Item " + bundlename + " " + (itembundle.canpickupinlaststand ? "can" : "can NOT") + " be picked up during last stand";
  autotests::function_4ddb63d6ba60493b(testname);
  var_e0643153a905428 = friendlybot function_a23d54e7b47d1b4e(itembundle) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25(testname, var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_items.gsc", 59);
  autotests::function_6bea76bb2060a98a(testname);
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return 0;
}

function private setup() {
  autotests::function_5c8c87763724c132();
  autotests_utility::setup();
  player = autotests_utility_player::get_player();

  if(player autotests_utility::function_45bd3f7c256d2e0e() != 0) {
    return false;
  }

  function_b5d714e02b35e15e();
  wait 2;
  bundle = autotests::function_7e5880a960bfb79c(self.test.var_b7e05896f5147704);
  level.autotests.var_2d8db9854390eecd.bundle = bundle;
  namespace_5f49e8ddde5637af::function_92d66ed1629b0979(level.autotests.var_2d8db9854390eecd.testposition, 150);
  return true;
}

function private function_b5d714e02b35e15e() {
  player = autotests_utility_player::get_player();
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Player found?", player, "scripts/autotests/mp/test_mp_items.gsc", 87);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  namespace_7f6baf0172616aef::kick_all_bots();
  testposition = level.autotests.var_2d8db9854390eecd.testposition;
  offset = (50, 0, 0);
  spawnposition = testposition - offset;
  spawnangles = vectortoangles(offset);
  botdata = namespace_7f6baf0172616aef::function_eff1eda5936d8d57(spawnposition, spawnangles);
  friendlybot = namespace_7f6baf0172616aef::function_e4afe0f2cd6331a6(player.team, botdata);
  friendlybot common_inventory::function_71114c5adfb01f7b(undefined, {});
  level.autotests.var_2d8db9854390eecd.friendlybot = friendlybot;
  standbyposition = level.autotests.var_2d8db9854390eecd.standbyposition;
  player setOrigin(standbyposition);
  player setplayerangles(vectortoangles(testposition - standbyposition));
}

function private cleanup() {
  namespace_5f49e8ddde5637af::function_382210a9dfaa08ce();
  autotests_utility::cleanup();
  namespace_7f6baf0172616aef::kick_all_bots();
  level.autotests.var_2d8db9854390eecd.friendlybot = undefined;
}

function private function_a0c2fac94a72c984(bundlename, itembundle) {
  namespace_5f49e8ddde5637af::function_382210a9dfaa08ce();
  itemtype = common_item::function_16e8c106491eeaca(itembundle);
  isweapon = itemtype == "weapon";

  if(isweapon) {
    common_inventory::function_bcb3b52008443a44();
  } else {
    common_item::function_bbba261e6fdc7e52(itemtype);
  }

  itemorigin = level.autotests.var_2d8db9854390eecd.testposition;
  spawnoptions = common_item::function_bc5ff2958b71a708(itemorigin);
  scriptable = common_item::function_61c2c0251e742ffd(itembundle, undefined, spawnoptions);
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Item ( ref: " + bundlename + ", type: " + itemtype + ") spawned", scriptable, "scripts/autotests/mp/test_mp_items.gsc", 137);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  level.autotests.var_2d8db9854390eecd.var_63adf46285358417 = {
    #weapon: scriptable.weaponobj
  };
  waitframe();
  namespace_5f49e8ddde5637af::function_382210a9dfaa08ce();
}

function private function_5f654a14ce7db2f7(bundlename, itembundle) {
  namespace_5f49e8ddde5637af::function_382210a9dfaa08ce();
  itemorigin = level.autotests.var_2d8db9854390eecd.testposition;
  spawnoptions = common_item::function_bc5ff2958b71a708(itemorigin);
  common_item::function_61c2c0251e742ffd(itembundle, undefined, spawnoptions);
  var_63adf46285358417 = level.autotests.var_2d8db9854390eecd.var_63adf46285358417;
  var_39f1710228dd531 = common_item::function_16e8c106491eeaca(itembundle);
  isweapon = var_39f1710228dd531 == "weapon";
  oldcount = function_d1d59ab40e3502ec(itembundle, var_63adf46285358417, var_39f1710228dd531);
  var_5996384dd6f13c53 = namespace_7f6baf0172616aef::function_bc34af2956b87dca();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player interact", var_5996384dd6f13c53, "scripts/autotests/mp/test_mp_items.gsc", 165);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  if(isweapon) {
    autotests::function_5a83667c07051e27("Equip weapon?", self, ["weapon_change"], 1, "scripts/autotests/mp/test_mp_items.gsc", 169);
  }

  newcount = function_d1d59ab40e3502ec(itembundle, var_63adf46285358417, var_39f1710228dd531);
  spawncount = itembundle.spawncount;

  if(!spawncount) {
    spawncount = 1;
  }

  var_8d3e53f7a29904af = newcount - oldcount == spawncount;
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Item ( ref: " + bundlename + ", type: " + var_39f1710228dd531 + ") was picked up. Expected " + spawncount + " got " + newcount - oldcount + ")", var_8d3e53f7a29904af, "scripts/autotests/mp/test_mp_items.gsc", 180);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  autotests::function_4ddb63d6ba60493b("Drop item?");
  var_e0643153a905428 = function_c35c341414d2fbf0(var_39f1710228dd531, itembundle) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Drop item?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_items.gsc", 182);
  autotests::function_6bea76bb2060a98a("Drop item?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
}

function private function_c35c341414d2fbf0(itemtype, itembundle) {
  var_63adf46285358417 = level.autotests.var_2d8db9854390eecd.var_63adf46285358417;
  itemtype = common_item::function_16e8c106491eeaca(itembundle);
  var_f0a4f0a9967a62ba = function_d1d59ab40e3502ec(itembundle, var_63adf46285358417, itemtype);
  spawnoptions = common_item::function_65c7b093a7001815(self.origin, self.angles);
  itemsdropped = common_item::function_df311537e0426654(itemtype, itembundle, spawnoptions, undefined, itemtype == "currency" ? var_f0a4f0a9967a62ba : undefined);
  dropcount = 0;

  if(!isDefined(itemsdropped)) {
    return 5;
  }

  foreach(droppeditem in itemsdropped) {
    var_63a718d91714219d = autotests::function_36ed835262a19e53("Unable to drop ", droppeditem, "scripts/autotests/mp/test_mp_items.gsc", 207);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    dropcount += itemtype != "weapon" ? droppeditem.count : 1;
  }

  namespace_5f49e8ddde5637af::function_382210a9dfaa08ce();
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Item dropped? Expected " + var_f0a4f0a9967a62ba + " dropped " + dropcount, dropcount, var_f0a4f0a9967a62ba, "scripts/autotests/mp/test_mp_items.gsc", 213);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function private function_a23d54e7b47d1b4e(itembundle) {
  if(!game_utility_mp::islaststandenabled()) {
    return 5;
  }

  var_63adf46285358417 = level.autotests.var_2d8db9854390eecd.var_63adf46285358417;
  itemtype = common_item::function_16e8c106491eeaca(itembundle);
  itemorigin = level.autotests.var_2d8db9854390eecd.testposition;
  spawnoptions = common_item::function_bc5ff2958b71a708(itemorigin);
  common_item::function_61c2c0251e742ffd(itembundle, 1, spawnoptions);

  if(itemtype == "weapon") {
    common_inventory::function_bcb3b52008443a44();
  } else {
    common_item::function_bbba261e6fdc7e52(itemtype);
  }

  perk::removeperk("specialty_shroud");
  autotests_utility_player::function_988b6029b82767d5(self, self, 0);
  oldcount = function_d1d59ab40e3502ec(itembundle, var_63adf46285358417, itemtype);
  waitframe();
  namespace_7f6baf0172616aef::function_bc34af2956b87dca();
  newcount = function_d1d59ab40e3502ec(itembundle, var_63adf46285358417, itemtype);
  spawncount = itembundle.spawncount;

  if(!spawncount) {
    spawncount = 1;
  }

  waspickedup = newcount - oldcount == spawncount;

  if(itemtype == "weapon") {
    common_inventory::function_bcb3b52008443a44();
  } else {
    common_item::function_bbba261e6fdc7e52(itemtype);
  }

  laststand::exit("last_stand_self_revive");
  namespace_5f49e8ddde5637af::function_382210a9dfaa08ce();
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Picked up as expected?", waspickedup, itembundle.canpickupinlaststand ?? 0, "scripts/autotests/mp/test_mp_items.gsc", 261);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function private function_d1d59ab40e3502ec(itembundle, var_63adf46285358417, itemtype) {
  item = namespace_5f49e8ddde5637af::get_item(itembundle, var_63adf46285358417);
  count = namespace_5f49e8ddde5637af::function_322b5c81a9941a9(item);

  if(itemtype == "weapon" && item) {
    count = 1;
  }

  return count;
}