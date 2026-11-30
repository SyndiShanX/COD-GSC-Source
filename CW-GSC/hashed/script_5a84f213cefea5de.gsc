/***********************************************
 * Decompiled by Ate47 and Edited by SyndiShanX
 * Script: hashed\script_5a84f213cefea5de.gsc
***********************************************/

#using scripts\core_common\callbacks_shared;
#using scripts\core_common\clientfield_shared;
#using scripts\core_common\hud_shared;
#using scripts\core_common\item_drop;
#using scripts\core_common\item_inventory;
#using scripts\core_common\item_inventory_util;
#using scripts\core_common\item_world;
#using scripts\core_common\item_world_util;
#using scripts\core_common\loadout_shared;
#using scripts\core_common\math_shared;
#using scripts\core_common\system_shared;
#using scripts\killstreaks\killstreaks_shared;
#using scripts\killstreaks\killstreaks_util;
#using scripts\weapons\weapons;

#namespace namespace_1d9319e5;

function private autoexec __init__system__() {
  system::register(#"hash_f11f051d1c7994a", &preinit, undefined, undefined, #"item_world");
}

function private preinit() {
  if(!item_inventory::function_7d5553ac()) {
    return;
  }

  level.var_174c7c61 = 1;
  function_116fd9a7();
}

function private function_116fd9a7() {
  item_world::function_861f348d(#"hash_1f0d729dc6dd1202", &function_898628ef);
  item_world::function_861f348d(#"generic_weapon_pickup", &function_a712496a);
  item_world::function_861f348d(#"generic_equipment_pickup", &function_2eebeff5);
  item_world::function_861f348d(#"self_revive_pickup", &function_6598f0a0);
  item_world::function_861f348d(#"generic_ammo_pickup", &function_d045e83b);
  item_world::function_861f348d(#"field_upgrade_pickup", &function_8c369ecb);
}

function private function_77512b90(killstreakbundle, hasscorestreak = 0) {
  assert(isPlayer(self));
  self notify(#"hash_5cd53481d07fa89c");
  self endon(#"death", #"disconnect", #"hash_5cd53481d07fa89c");

  if(isDefined(self.var_48590990)) {
    waittime = int(3 * 1000) - gettime() - self.var_48590990;

    if(waittime > 0) {
      wait float(waittime) / 1000;
    }
  }

  if(hasscorestreak) {
    wait 1;
  }

  self.var_48590990 = gettime();
  self killstreaks::add_to_notification_queue(level.killstreaks[killstreakbundle.kstype].menuname, undefined, killstreakbundle.kstype, undefined, 1);
}

function private function_898628ef(item, player, networkid, itemid, itemcount, itemamount, slotid) {
  if(itemcount isswitchingweapons()) {
    return itemamount;
  }

  killstreakbundle = getscriptbundle(itemid.itementry.killstreak);
  result = 0;
  killstreakname = undefined;

  if(isDefined(killstreakbundle) && isDefined(killstreakbundle.ksinventoryweapon) && isDefined(killstreakbundle.ksinventoryweapon.name)) {
    killstreakname = killstreakbundle.ksinventoryweapon.name;
  } else if(isDefined(killstreakbundle.kstype)) {
    killstreakname = killstreakbundle.kstype;
  }

  if(isDefined(killstreakname)) {
    hasscorestreak = 0;
    weapons = itemcount getweaponslist();

    foreach(weapon in weapons) {
      scorestreakitem = item_world_util::function_3531b9ba(weapon.name);

      if(!isDefined(scorestreakitem)) {
        continue;
      }

      ammo = itemcount getweaponammoclip(weapon);

      if(!weapon.iscliponly) {
        ammo += itemcount getweaponammostock(weapon);
      }

      hasammo = ammo > 0;

      if(hasammo) {
        itempoint = function_4ba8fde(scorestreakitem);
        var_390fc2d8 = getscriptbundle(itempoint.itementry.killstreak);

        if(var_390fc2d8.ksinventoryweapon.name == #"inventory_planemortar") {
          ammo = isDefined(itemcount.pers[#"hash_1aaccfe69e328d6e"][3]) ? itemcount.pers[#"hash_1aaccfe69e328d6e"][3] : 3;
        }

        level thread item_drop::drop_item(0, undefined, 1, ammo, itempoint.id, itemcount.origin + anglesToForward(itemcount.angles) * randomfloatrange(10, 30), itemcount.angles, 2);
        hasscorestreak = 1;
      }

      itemcount takeweapon(weapon);
    }

    itemcount.pers[#"killstreaks"] = [];
    itemcount.pers[#"hash_1aaccfe69e328d6e"] = [];
    result = killstreaks::give(killstreakname, undefined, undefined, undefined, undefined);

    if(isDefined(slotid) && slotid > 0 && isDefined(killstreakbundle.ksinventoryweapon)) {
      if(killstreakbundle.ksinventoryweapon.name == #"inventory_planemortar") {
        itemcount.pers[#"hash_1aaccfe69e328d6e"][3] = slotid;
        clientfield::set_player_uimodel("hudItems.planeMortarShotsRemaining", slotid);
        itemcount loadout::function_3ba6ee5d(killstreakbundle.ksinventoryweapon, 1);
        itemcount.pers[#"held_killstreak_ammo_count"][killstreakbundle.ksinventoryweapon] = 1;
      } else {
        itemcount loadout::function_3ba6ee5d(killstreakbundle.ksinventoryweapon, slotid);
        itemcount.pers[#"held_killstreak_ammo_count"][killstreakbundle.ksinventoryweapon] = slotid;
      }
    }

    itemcount thread function_77512b90(killstreakbundle, hasscorestreak);
  }

  if(result) {
    return (itemamount - 1);
  }

  return itemamount;
}

function private function_a712496a(item, player, networkid, itemid, itemcount, itemamount, slotid) {
  if(is_true(itemamount.var_8c9cccf2)) {
    return slotid;
  }

  primaryweapons = itemamount getweaponslistprimaries();
  primaryweapon = isDefined(primaryweapons[0]) ? primaryweapons[0] : level.weaponnone;
  stowedweapon = isDefined(primaryweapons[1]) ? primaryweapons[1] : level.weaponnone;

  if(primaryweapon != itemamount getcurrentweapon() || stowedweapon == getweapon(#"bare_hands")) {
    tempweapon = stowedweapon;
    stowedweapon = primaryweapon;
    primaryweapon = tempweapon;
  }

  var_4f3ed40 = function_9f1cc9a9(primaryweapon) != 0;
  var_8b94e68d = function_9f1cc9a9(stowedweapon) != 0;
  assert(!(var_4f3ed40 && var_8b94e68d));
  weapon = item_inventory_util::function_2b83d3ff(itemcount);

  if(var_4f3ed40 || !var_8b94e68d) {
    weapon = function_eeddea9a(weapon, 1);
  } else {
    weapon = function_eeddea9a(weapon, 0);
  }

  var_24835ffe = primaryweapon == weapon && (isDefined(itemcount.var_e91aba42) ? itemcount.var_e91aba42 : 0) === itemamount function_8cbd254d(primaryweapon);
  itemamount drop_weapon(0, primaryweapon);

  if(var_24835ffe) {
    if(isDefined(itemcount.stockammo)) {
      itemamount setweaponammoclip(primaryweapon, itemcount.amount);
      itemamount setweaponammostock(primaryweapon, itemcount.stockammo);
    } else {
      clipsize = itemamount getweaponammoclipsize(primaryweapon);
      itemamount setweaponammoclip(primaryweapon, clipsize);
      itemamount setweaponammostock(primaryweapon, itemamount function_5d951520(primaryweapon));
    }
  } else {
    itemamount replaceweapon(primaryweapon, 0, weapon, itemcount.weaponoptions, itemcount.var_e91aba42);
    itemamount takeweapon(primaryweapon);

    if(isDefined(itemcount.stockammo)) {
      itemamount setweaponammoclip(weapon, itemcount.amount);
      itemamount setweaponammostock(weapon, itemcount.stockammo);
    } else {
      itemamount setweaponammostock(weapon, itemamount function_5d951520(weapon));
    }
  }

  itemamount shoulddoinitialweaponraise(weapon, 1);
  itemamount switchtoweaponimmediate(weapon, 1);
  return slotid - 1;
}

function drop_weapon(var_4c42f7cf, weapon) {
  ammo = self getweaponammoclip(weapon) + self getweaponammostock(weapon);
  weaponitem = item_world_util::function_86cb6f2(weapon.name);

  if(isDefined(weaponitem)) {
    itempoint = function_4ba8fde(weaponitem);

    if(isDefined(itempoint)) {
      self thread item_drop::function_fd9026e4(var_4c42f7cf, weapon, 1, self getweaponammoclip(weapon), itempoint.id, self.origin + anglesToForward(self.angles) * randomfloatrange(10, 30), self.angles, 2, 0, 0, undefined, undefined, weapon.attachments, undefined, undefined, undefined, undefined, undefined, self getweaponammostock(weapon));
      return (var_4c42f7cf + 1);
    }
  }

  return var_4c42f7cf;
}

function private function_2eebeff5(item, player, networkid, itemid, itemcount, itemamount, slotid) {
  heldweapons = itemamount getweaponslist();
  weapon = item_inventory_util::function_2b83d3ff(itemcount);
  heldweapon = level.var_34d27b26;

  if(itemcount.itementry.itemtype == #"equipment") {
    heldweapon = isDefined(heldweapons[2]) ? heldweapons[2] : level.var_34d27b26;
  } else if(itemcount.itementry.itemtype == #"tactical") {
    heldweapon = isDefined(heldweapons[3]) ? heldweapons[3] : level.var_6388e216;
  } else {
    return slotid;
  }

  ammo = itemamount getweaponammoclip(heldweapon);

  if(heldweapon == weapon) {
    ammo = int(min(ammo + slotid, 5));
    itemamount setweaponammoclip(heldweapon, ammo);
    return int(max(ammo - 5, 0));
  } else if(heldweapon != level.var_34d27b26 && heldweapon != level.var_6388e216 && ammo > 0) {
    itemamount function_79270eec(0, heldweapon);
  }

  itemamount replaceweapon(heldweapon, 0, weapon);
  itemamount takeweapon(heldweapon);
  itemamount setweaponammoclip(weapon, int(min(slotid, 5)));
  return int(max(slotid - 5, 0));
}

function function_79270eec(var_4c42f7cf, weapon) {
  ammo = self getweaponammoclip(weapon);
  equipmentitem = item_world_util::function_5340375f(weapon.name);

  if(isDefined(equipmentitem)) {
    itempoint = function_4ba8fde(equipmentitem);

    if(isDefined(itempoint)) {
      level thread item_drop::drop_item(var_4c42f7cf, weapon, 1, ammo, itempoint.id, self.origin + anglesToForward(self.angles) * randomfloatrange(10, 30), self.angles, 2);
      return (var_4c42f7cf + 1);
    }
  }

  return var_4c42f7cf;
}

function private function_8c369ecb(item, player, networkid, itemid, itemcount, itemamount, slotid) {
  heldweapons = itemamount getweaponslist();
  weapon = item_inventory_util::function_2b83d3ff(itemcount);
  heldweapon = isDefined(heldweapons[4]) ? heldweapons[4] : level.var_43a51921;
  ammo = itemamount getweaponammoclip(heldweapon);

  if(heldweapon != level.var_43a51921 && ammo > 0) {
    itemamount function_3af40ef4(0, heldweapon);

    if(heldweapon == weapon) {
      return (slotid - 1);
    }
  }

  if(heldweapon != weapon) {
    itemamount replaceweapon(heldweapon, 0, weapon);
    itemamount takeweapon(heldweapon);
  }

  itemamount setweaponammoclip(weapon, 1);
  weaponindex = getitemindexfromref(weapon.name);
  self luinotifyevent(#"field_upgrade_received", 1, weaponindex);
  return slotid - 1;
}

function function_3af40ef4(var_4c42f7cf, weapon) {
  ammo = self getweaponammoclip(weapon);
  equipmentitem = item_world_util::function_58020907(weapon.name);

  if(isDefined(equipmentitem)) {
    itempoint = function_4ba8fde(equipmentitem);

    if(isDefined(itempoint)) {
      level thread item_drop::drop_item(var_4c42f7cf, weapon, 1, ammo, itempoint.id, self.origin + anglesToForward(self.angles) * randomfloatrange(10, 30), self.angles, 2);
      return (var_4c42f7cf + 1);
    }
  }

  return var_4c42f7cf;
}

function private function_6598f0a0(item, player, networkid, itemid, itemcount, itemamount, slotid) {
  hasselfrevive = itemamount clientfield::get_player_uimodel("hud_items.selfReviveAvailable");

  if(hasselfrevive) {
    return slotid;
  }

  itemamount clientfield::set_player_uimodel("hud_items.selfReviveAvailable", 1);
  return slotid - 1;
}

function private function_d045e83b(item, player, networkid, itemid, itemcount, itemamount, slotid) {
  weaponslist = itemamount getweaponslist();
  gaveammo = 0;

  for(i = 0; i < min(weaponslist.size, 2); i++) {
    weapon = weaponslist[i];
    currentammostock = itemamount getweaponammostock(weapon);

    if(currentammostock >= itemamount function_5d951520(weapon)) {
      continue;
    }

    gaveammo = 1;
    clipsize = itemamount getclipsize(weapon);
    itemamount setweaponammostock(weapon, currentammostock + clipsize);
  }

  if(gaveammo) {
    self hud::function_4a4de0de();
    return 0;
  }

  return slotid;
}