/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_56feaae2618bbfe2.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\loot\common_kiosk.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_airdrop;
#using scripts\common\vehicle_spawn;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\loot\common_item;

#namespace namespace_599c480a04b529d9;

function private autoexec __init__system__() {
  system::register(#"hash_2f896f4d2c04ade2", #"common_item", &function_9357db5112e72f2a, undefined);
}

function function_9357db5112e72f2a() {
  if(!common_item::items_isenabled()) {
    return;
  }

  common_item::function_4b30c091d3b04a25("vehicle_spawner");
  common_item::function_84174b793b5fe9a7("vehicle_spawner", #"use", &utility::empty_init_func);
  common_item::function_84174b793b5fe9a7("vehicle_spawner", #"hash_9e49dfaa7c147654", &utility::always_false);
  common_item::function_84174b793b5fe9a7("vehicle_spawner", #"hash_d2edc28305c6e147", &function_9ca4807c555521ff);
  callback::add(#"hash_440e335c78393d75", &function_26f67459cca2c108);
  level.var_31b239cd10f752c4 = utility::getStructArray("kiosk_spawn_vehicle", "script_noteworthy");
}

function function_9ca4807c555521ff(itembundle, count, spawnoptions) {
  purchasesuccess = _handlevehiclepurchase(itembundle);

  if(purchasesuccess) {
    thread namespace_9d8e359c3b1041e5::showsplashsharedfunc("vehicle_purchased");
  } else {
    namespace_9d8e359c3b1041e5::showerrormessagesharedfunc(%"mp/vehicle_purchase_failed");
  }

  return true;
}

function function_26f67459cca2c108(params) {
  if(params.itemdata.type != "vehicle") {
    return true;
  }

  assetname = getxhashasset("itemspawnentry:" + params.itemdata.ref);
  itemref = getscriptbundlefieldvalue(assetname, #"ref");

  if(!function_5418f260b5720258(itemref, params.player, params.kiosk)) {
    params.player namespace_9d8e359c3b1041e5::showerrormessagesharedfunc(%"mp/vehicle_purchase_failed");
    params.player common_kiosk::_closepurchasemenuwithresponse(2);
    return false;
  }

  return true;
}

function private function_5418f260b5720258(itemref, player, kiosk) {
  if(!vehicle::has_data(itemref) && !isxhashasset(itemref)) {
    itemref = getxhashasset(itemref);
  }

  if(!vehicle_spawn::can_spawn_vehicle(itemref, undefined, undefined, "KIOSK")) {
    return 0;
  }

  if(player vehicle::is_in_vehicle(1)) {
    return 0;
  }

  if(kiosk.var_4dc44fe4504ab3a1) {
    return 0;
  }

  spawndata = spawnStruct();

  if(!isDefined(kiosk.vehiclespawn)) {
    var_16405c61cde4d1f8 = function_47c86977a18df38b(level.var_31b239cd10f752c4, player.origin, 1000);
    kiosk.vehiclespawn = var_16405c61cde4d1f8;
  }

  if(isDefined(kiosk.vehiclespawn)) {
    spawndata.origin = kiosk.vehiclespawn.origin;
    spawndata.angles = kiosk.vehiclespawn.angles;
  } else {
    assertmsg("<dev string:x24>");
    spawndata.origin = kiosk.origin + anglesToForward(kiosk.angles) * 500 + (0, 0, 60);
    spawndata.angles = (0, kiosk.angles[1] + 90, 0);
    kiosk.vehiclespawn = spawndata;
  }

  return vehicle_spawn::function_c49e68f891a06e6f(spawndata.origin, itemref);
}

function _handlevehiclepurchase(itemdata) {
  assert(isDefined(self.common_kiosk), "<dev string:x84>");

  if(!vehicle::has_data(itemdata.ref) && !isxhashasset(itemdata.ref)) {
    itemdata.ref = getxhashasset(itemdata.ref);
  }

  if(!function_5418f260b5720258(itemdata.ref, self, self.common_kiosk)) {
    return false;
  }

  thread function_29e5da897c7fb1fa(itemdata, self.common_kiosk.vehiclespawn);
  return true;
}

function function_29e5da897c7fb1fa(itemdata, spawndata) {
  level endon(#"game_ended");
  kiosk = self.common_kiosk;
  kiosk.var_4dc44fe4504ab3a1 = 1;
  spawndata.spawntype = "KIOSK";

  if(vehicle_airdrop::can_airdrop(itemdata.ref)) {
    vehicle = vehicle_airdrop::vehicle_airdrop(itemdata.ref, spawndata);
  } else {
    vehicle = vehicle::spawn(itemdata.ref, spawndata);
  }

  team = self.team;
  callback::callback(#"hash_3aad9cf39ea1d0b5", {
    #team: team, #vehicle: vehicle
  });
  kiosk function_d035ea919d1c8f91(vehicle);
  callback::callback(#"hash_d887e9a56615924c", {
    #team: team, #vehicle: vehicle
  });

  if(!isDefined(vehicle)) {
    return;
  }

  vehicle vehicle_spawn::prevent_respawn();

  if(isDefined(self)) {
    newpingindex = calloutmarkerping::function_81aa43aad6e47820(vehicle getentitynumber());
    vehicle thread calloutmarkerping::function_3c501da3379eca0a(self, newpingindex, ["death"], ["vehicle_owner_update"]);
  }
}

function function_d035ea919d1c8f91(vehicle) {
  self notify(#"hash_5cf29b6d9e2b38df");
  self endon(#"hash_5cf29b6d9e2b38df");
  level endon(#"game_ended");

  if(!isDefined(vehicle)) {
    self.var_4dc44fe4504ab3a1 = 0;
    return;
  }

  vehicle utility::waittill_any_timeout(30, "death", "landed");
  self.var_4dc44fe4504ab3a1 = 0;
}