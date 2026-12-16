/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_30a19d5ee7e2506d.gsc
**********************************************/

#using scripts\mp\loot\common_inventory.gsc;
#using scripts\mp\common\equipment\molotov.gsc;
#using scripts\mp\loot\common_item_database.gsc;
#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_interact;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\equipment;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;

#namespace namespace_80cbeb966e2dcff0;

function private autoexec __init__system__() {
  system::register(#"hash_a2daff53f9e00da5", #"common_item_database", undefined, &function_88f5180dc0dce1ae);
}

function function_88f5180dc0dce1ae() {
  if(!common_item::items_isenabled()) {
    return;
  }

  var_49851887fd266ba0 = common_item::items_getlootidfromref("brloot_gascan");
  var_310b754ac600935e = common_item::items_getlootidfromref("brloot_valuable_blow_torch");

  if(!isDefined(var_49851887fd266ba0)) {
    return;
  }

  bundlename = common_item_database::function_a4f0a21951180013("brloot_gascan");

  if(!isDefined(bundlename)) {
    return;
  }

  bundle = common_item::function_90c3e0c1fd55d6b6(bundlename);

  if(!isDefined(bundle.scriptable)) {
    return;
  }

  level.var_49851887fd266ba0 = var_49851887fd266ba0;
  level.var_310b754ac600935e = var_310b754ac600935e;
  level.var_70e965a56e084054 = bundle.scriptable;
  common_item::function_4b30c091d3b04a25("gascan");
  common_item::function_84174b793b5fe9a7("gascan", #"use", &function_ba68a2ec21d4514a);
  common_item::function_84174b793b5fe9a7("gascan", #"hash_3b20384273982dc8", &function_1df7944042cb7473);
  common_item::function_84174b793b5fe9a7("gascan", #"hash_2d3b76ff260f2d68", &function_f4021140c34663c4);
  level thread function_8ed7c1e358574ae7();
  callback::add(#"hash_89555462d4b2ee9f", &function_12d69b30c882c98e);
  scriptable::scriptable_adddamagedcallback(&damaged);
}

function private function_ba68a2ec21d4514a(itembundle, item, autouse, var_981c264073bf1154) {
  return item.count;
}

function private function_12d69b30c882c98e(params) {
  if(params.lootid == 0) {
    if(isDefined(self.gascan_indexes)) {
      self.gascan_indexes[params.index] = undefined;

      if(isarray(self.gascan_indexes) && self.gascan_indexes.size == 0) {
        self.gascan_indexes = undefined;
      }
    }

    if(isDefined(self.var_7d311b5f0bd70241)) {
      self.var_7d311b5f0bd70241[params.index] = undefined;

      if(isarray(self.var_7d311b5f0bd70241) && self.var_7d311b5f0bd70241.size == 0) {
        self.var_7d311b5f0bd70241 = undefined;
      }
    }

    return;
  }

  if(params.lootid === level.var_49851887fd266ba0) {
    if(!isDefined(self.gascan_indexes)) {
      self.gascan_indexes = [];
    }

    self.gascan_indexes[params.index] = 1;
    return;
  }

  if(params.lootid === level.var_310b754ac600935e) {
    if(!isDefined(self.var_7d311b5f0bd70241)) {
      self.var_7d311b5f0bd70241 = [];
    }

    self.var_7d311b5f0bd70241[params.index] = 1;
  }
}

function private function_8ed7c1e358574ae7() {
  while(!isDefined(level.struct_class_names)) {
    waitframe();
  }

  utility::flag_wait("scriptables_ready");

  foreach(gascan in utility::getStructArray("gas_can_refuel", "targetname")) {
    spawned = spawnscriptable("gas_can_refuel", gascan.origin, gascan.angles);
    spawned setscriptablepartstate("gas_can_refuel", "hidden_usable");
  }

  scriptable::scriptable_addusedcallbackbypart("gas_can_refuel", &function_aee72d68ffa8e462);
}

function function_f4021140c34663c4(index, bundle, lootid, quantity, groupid) {
  item = common_item::function_77600f92048df72d(bundle, quantity);
  error = vehicle_interact::gas_can_refuel_vehicle(item, 0);

  if(isDefined(error)) {
    hud_message::showerrormessage(error);
  }

  return item.count;
}

function function_1df7944042cb7473(params) {
  if(isDefined(params.index)) {
    name = common_item_database::function_db2360bc1c33f6f9(common_inventory::inventory_getlootidatbackpackindex(params.index));

    if(isDefined(name)) {
      return {
        #count: common_inventory::inventory_getquantityatbackpackindex(params.index), #name: name
      };
    }

    return {};
  }
}

function gas_can_siphon(index, bundle, lootid, quantity, groupid) {
  if(lootid != level.var_49851887fd266ba0) {
    return false;
  }

  [error, newcount] = vehicle_interact::gas_can_siphon_vehicle(quantity);

  if(isDefined(error)) {
    hud_message::showerrormessage(error);
  } else {
    common_inventory::inventory_setbackpackitematindex(index, lootid, newcount);
    playsoundatpos(self.origin + (0, 0, 30), "eqp_gas_can_siphon");
  }

  return true;
}

function private function_aee72d68ffa8e462(instance, part, state, player, bautouse, usestring) {
  [backpackindex, backpackquantity] = player common_inventory::function_1f277d13c98bf3c1(level.var_49851887fd266ba0);

  if(!player common_inventory::function_3cd473ff8c027855(level.var_49851887fd266ba0, 1000)) {
    player hud_message::showerrormessage(%"hash_39144378171690c1");
    instance disablescriptableplayeruse(player);
    wait 1;

    if(isDefined(instance) && isDefined(player)) {
      instance enablescriptableplayeruse(player);
    }

    return;
  }

  instance setscriptablepartstate(part, "refueling");
  new_can = spawnscriptable(level.var_70e965a56e084054, instance.origin, instance.angles);
  new_can.count = backpackquantity;

  while(isDefined(new_can)) {
    if(new_can.count < 150) {
      new_can.count += 1;
      wait 0.05;
      continue;
    }

    wait 1;
  }

  wait 1;
  instance setscriptablepartstate(part, "hidden_usable");
}

function private damaged(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type == level.var_70e965a56e084054) {
    explode(instance, eattacker);
  }
}

function private explode(instance, eattacker) {
  instance notify(#"explode");
  waittillframeend();

  if(!isDefined(level.var_1b7719e8fe46996d)) {
    level.var_1b7719e8fe46996d = spawn("script_origin", (0, 0, 0));
  }

  damagesource = eattacker ?? level.var_1b7719e8fe46996d;
  radiusdamage(instance.origin, 250, 100, 50, damagesource, "MOD_EXPLOSIVE", "gas_can_mp");
  fire = undefined;

  if(instance.count > 15) {
    if(isPlayer(eattacker)) {
      molotovweapon = equipment_mp::getweaponfromequipmentref("equip_molotov");
      grenade = magicgrenademanual(molotovweapon.basename ?? "molotov_mp", instance.origin + (0, 0, 10), (0, 0, -1), 5);
      grenade.owner = eattacker;
      eattacker molotov::molotov_used(grenade, (0, 0, -1));
    } else {
      fire = spawnscriptable("equip_propane_tank_pool_br", instance.origin, instance.angles);
      fire setscriptablepartstate("effects", "coreCenter");
    }
  }

  wait 5;

  if(isDefined(fire)) {
    fire freescriptable();
  }

  if(isDefined(instance)) {
    common_item::function_869d7676e359a627(instance);
  }
}

function function_7cc4c87531b98831(index, itembundle, lootid, quantity, fromgroup) {
  vehicle = vehicle::get_vehicle();

  if(!isDefined(vehicle) || !vehicle_occupancy::function_3080323254ba6900(self)) {
    hud_message::showerrormessage(%"hash_42f1583b4dd85476");
    return;
  }

  if(isDefined(vehicle.playerlock)) {
    hud_message::showerrormessage(%"hash_f5d99ebbed72416");
    return;
  }

  utility::callsharedfunc(#"vehicle", #"hash_ded7427867ec3a", vehicle);
  common_inventory::inventory_setbackpackitematindex(index, 0, 0);
}

function function_9323d9f60a457f5d(index, itembundle, lootid, quantity, fromgroup) {
  vehicle = vehicle::get_vehicle();

  if(!isDefined(vehicle) || !vehicle_occupancy::function_3080323254ba6900(self)) {
    hud_message::showerrormessage(%"hash_5b86f606c329e8f2");
    return;
  }

  if(!vehicle vehicle_occupancy::is_locked()) {
    hud_message::showerrormessage(%"hash_7bffb989ba32bf43");
    return;
  }

  vehicle utility::callsharedfunc(#"vehicle", #"player_unlock");
  common_inventory::inventory_setbackpackitematindex(index, 0, 0);
}