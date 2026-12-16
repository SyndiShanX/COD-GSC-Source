/********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_dmz_inventory.gsc
********************************************************/

#using script_1ade2fa7cae9593d;
#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using script_63a08d721a3267bc;
#using script_6995a3eb7d571a9f;
#using script_69ea0c12304c130;
#using script_78fc8c746d423a6d;
#using scripts\common\ae_utility;
#using scripts\common\gasmask;
#using scripts\common\script;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\challenges;
#using scripts\mp\equipment;
#using scripts\mp\weapons;

#namespace br_dmz_inventory;

function snapshotinventory_initial() {
  if(isai(self)) {
    return;
  }

  if(!namespace_b89e5a196c93a093::function_b7b8a2d7ac9eb88b()) {
    return;
  }

  println(self.name + "<dev string:x24>");

  if(namespace_947907a9df1b18c7::function_926a8f8643d34690()) {
    namespace_947907a9df1b18c7::function_2c3478576a392389(self);
    var_f15881dead287f84 = namespace_947907a9df1b18c7::function_2b6831d1c23b80fd(self);

    if(var_f15881dead287f84 > 0) {
      namespace_b89e5a196c93a093::function_86f211f994ea95a3("brloot_armor_plate", var_f15881dead287f84);
    }
  }

  println(self.name + "<dev string:x40>");

  if(!function_8acb6b99e9082011()) {
    clearloadout();
  }

  namespace_b89e5a196c93a093::function_ba03dc5a721b978b(self);

  if(!isDefined(level.var_e28e7caa9d0d5eb8)) {
    filename = "mp/dmz_starting_inventory_ae_whitelist.csv";
    level.var_e28e7caa9d0d5eb8 = [];
    numrows = tablelookupgetnumrows(filename);

    for(row = 0; row < numrows; row++) {
      level.var_e28e7caa9d0d5eb8[level.var_e28e7caa9d0d5eb8.size] = int(tablelookupbyrow(filename, row, 1));
    }
  }

  method = challenges::function_a23641f33e985edb(0, ae_utility::function_2d1565a236387b2(#"loot_method_bitfield", #"starting_loadout"));

  foreach(item in snapshotinventory()) {
    comparelootid = item.lootid;

    if(isDefined(item.objweapon)) {
      baseweaponlootid = weapons::function_636e43f4bcdc20b5(item.lootid);

      if(isDefined(baseweaponlootid)) {
        comparelootid = baseweaponlootid;
      }
    }

    if(arraycontains(level.var_e28e7caa9d0d5eb8, comparelootid)) {
      challenges::reportlootitemevent(self, comparelootid, undefined, method, item.quantity);
    }
  }

  foreach(item in namespace_b89e5a196c93a093::snapshotbackpack()) {
    if(arraycontains(level.var_e28e7caa9d0d5eb8, item.lootid)) {
      challenges::reportlootitemevent(self, item.lootid, undefined, method, item.quantity);
    }
  }
}

function snapshotinventory_extract(var_b39e24994c29a086) {
  if(isai(self)) {
    return;
  }

  if(!namespace_b89e5a196c93a093::function_b7b8a2d7ac9eb88b()) {
    return;
  }

  println(self.name + "<dev string:x64>");
  self setplayerdata(level.var_6f9b00680ed002d8, "lootedCash", self.plundercount);
  var_f60a94cc05c2ed0f = namespace_b89e5a196c93a093::snapshotbackpack();

  foreach(item in var_f60a94cc05c2ed0f) {
    function_3c9057a7d6fa327e(item.lootid);
  }

  inventory = snapshotinventory();

  foreach(item in inventory) {
    function_3c9057a7d6fa327e(item.lootid);
  }

  inventory = snapshotinventory();
  backpackinventory = namespace_b89e5a196c93a093::snapshotbackpack();
  clipammo = snapshotclipammo();
  namespace_270efdbcaaeb3dab::function_487c6d8d32e756da(self);
  namespace_947907a9df1b18c7::function_7c3d5606261c1cc0(self);
  var_9ebee770c4d8cd27 = self getplayerdata(level.var_6f9b00680ed002d8, "dmzBankedCash");
  self setplayerdata(level.var_6f9b00680ed002d8, "dmzBankedCash", var_9ebee770c4d8cd27 + self.plundercount);
  utility::callsharedfunc(#"hash_9e153e25b8ced316", #"hash_d5d5e1d98bc1edc4", self, inventory, var_f60a94cc05c2ed0f, clipammo, self.plundercount, var_b39e24994c29a086);
  println(self.name + "<dev string:x8a>");
}

function getweaponcooldown() {
  cooldown = namespace_947907a9df1b18c7::function_8f6940f94f97b5aa();
  return getsystemtime() + cooldown;
}

function function_e342ce3749830a35(overrideinventory, alreadyremoved) {
  totalcash = 0;

  if(isDefined(overrideinventory)) {
    backpackinventory = overrideinventory;
  } else {
    backpackinventory = namespace_b89e5a196c93a093::snapshotbackpack();
  }

  self.var_76476d66e979cc4a = [];

  foreach(item in backpackinventory) {
    ref = loot::function_f54ecb89dfab8e8c(item.lootid);
    scriptableref = level.br_pickups.var_5515c706eaccd3[ref];
    itemtype = undefined;

    if(isDefined(scriptableref)) {
      itemtype = level.br_pickups.br_itemtype[scriptableref];
    }

    if(itemtype == #"plunder") {
      totalcash += item.quantity;
      continue;
    }

    if(isDefined(scriptableref) && isDefined(itemtype)) {
      cashvalue = level.br_pickups.br_value[scriptableref];

      if(itemtype == #"dogtag") {
        self.var_76476d66e979cc4a[self.var_76476d66e979cc4a.size] = item.quantity;
        value = level.br_pickups.br_value[scriptableref];
        totalcash += value;

        if(!alreadyremoved) {
          namespace_b89e5a196c93a093::function_39f0833282ad6f6(item.index, item.quantity);
        }

        continue;
      }

      if(!br_pickups::function_659a09a211112eaa(scriptableref)) {
        if(isDefined(cashvalue) && isDefined(itemtype)) {
          if(itemtype == #"valuable" || itemtype == #"personal" || itemtype == #"note") {
            totalcash += cashvalue * item.quantity;
          }
        }

        var_33a79b2c287b7771 = namespace_b89e5a196c93a093::function_bb231745c730734d(scriptableref);

        if(itemtype == #"valuable" && !var_33a79b2c287b7771 && !alreadyremoved) {
          namespace_b89e5a196c93a093::function_f0398a1e115d3553(item.lootid, item.quantity);
        }
      }
    }
  }

  totalcash += namespace_270efdbcaaeb3dab::function_90286fea6c965c26(self);
  return totalcash;
}

function function_8acb6b99e9082011() {
  if(!isDefined(level.var_68164e28828be923)) {
    level.var_68164e28828be923 = getdvarint(@ "hash_b3d354dab8da45d4", 0);
  }

  return level.var_68164e28828be923;
}

function function_2fd3b7be7693536b() {
  if(!isDefined(level.var_5dedefef7e34c2ed)) {
    level.var_5dedefef7e34c2ed = getdvarint(@ "hash_e28234d5ed130fb4", 1);
  }

  return level.var_5dedefef7e34c2ed;
}

function snapshotclipammo() {
  items = [];

  if(!isDefined(self.br_ammo)) {
    return items;
  }

  foreach(ammotype, count in self.br_ammo) {
    if(count == 0) {
      continue;
    }

    item = spawnStruct();
    item.lootid = loot::getlootidfromref(ammotype);
    item.quantity = count;
    items[items.size] = item;
  }

  return items;
}

function snapshotinventory() {
  items = [];
  script::demoforcesre("Removed a br_weapons function as br_weapons is deprecated. Add in common_item system logic instead to handle pastTeam and weapon metadata if this is used still");
  inventoryweapons = namespace_b89e5a196c93a093::getinventoryweapons(self);

  foreach(weapon in inventoryweapons) {
    lootid = weapon::getweaponlootid(weapon);

    if(lootid > 0) {
      item = spawnStruct();
      item.lootid = lootid;
      item.quantity = 1;
      item.objweapon = weapon;
      items[items.size] = item;
    }
  }

  ref = equipment_mp::getcurrentequipment("primary");

  if(isDefined(ref)) {
    equipmentammo = equipment_mp::getequipmentslotammo("primary");
    lootid = loot::getlootidfromref(ref);

    if(isDefined(lootid) && equipmentammo > 0) {
      item = spawnStruct();
      item.lootid = lootid;
      item.quantity = equipmentammo;
      items[items.size] = item;
    }
  }

  ref = equipment_mp::getcurrentequipment("secondary");

  if(isDefined(ref)) {
    equipmentammo = equipment_mp::getequipmentslotammo("secondary");
    lootid = loot::getlootidfromref(ref);

    if(isDefined(lootid) && equipmentammo > 0) {
      item = spawnStruct();
      item.lootid = lootid;
      item.quantity = equipmentammo;
      items[items.size] = item;
    }
  }

  ref = equipment_mp::getcurrentequipment("super");
  ref = loot::function_c0c6b52344a55671(ref);
  equipmentammo = br::getsuperweapondisabledammobr();
  lootid = loot::getlootidfromref(ref);

  if(isDefined(lootid) && equipmentammo > 0) {
    item = spawnStruct();
    item.lootid = lootid;
    item.quantity = equipmentammo;
    items[items.size] = item;
  }

  ref = killstreaks::getkillstreakinslot(1);

  if(isDefined(ref)) {
    lootid = loot::getlootidfromref(ref.streakname);

    if(isDefined(lootid)) {
      item = spawnStruct();
      item.lootid = lootid;
      item.quantity = 1;
      items[items.size] = item;
    }
  }

  if(br_public::hasplatepouch()) {
    lootid = loot::getlootidfromref("armor_satchel");

    if(isDefined(lootid)) {
      item = spawnStruct();
      item.lootid = lootid;
      item.quantity = 1;
      items[items.size] = item;
    }
  }

  if(gasmask::hasgasmask(self)) {
    lootid = loot::getlootidfromref("gas_mask");

    if(isDefined(lootid)) {
      item = spawnStruct();
      item.lootid = lootid;
      item.quantity = 1;
      items[items.size] = item;
    }
  }

  itemname = self.equipment["health"];
  itemcount = equipment_mp::getequipmentslotammo("health");

  if(isDefined(itemname) && isDefined(itemcount) && itemcount > 0) {
    item = spawnStruct();
    item.lootid = loot::getlootidfromref(level.armorref ?? "equip_armorplate");
    item.quantity = itemcount;
    items[items.size] = item;
  }

  return items;
}

function function_fff200ec7c3a153d(classindex, weaponindex, ref) {
  self setplayerdata(level.loadoutdata, "squadMembers", "loadouts", classindex, "weaponSetups", weaponindex, "weapon", ref);
}

function function_769ee45d8a280732(classindex, weaponindex, lootid) {
  self setplayerdata(level.loadoutdata, "squadMembers", "loadouts", classindex, "weaponSetups", weaponindex, "lootItemID", lootid);
}

function function_be4806daccb4a477(classindex, weaponindex) {
  function_fff200ec7c3a153d(classindex, weaponindex, level.defaultfist.var_1616e6fbba9a722d);
  function_769ee45d8a280732(classindex, weaponindex, 0);
  self setplayerdata(level.loadoutdata, "squadMembers", "loadouts", classindex, "weaponSetups", weaponindex, "camo", "none");
  self setplayerdata(level.loadoutdata, "squadMembers", "loadouts", classindex, "weaponSetups", weaponindex, "reticle", "none");
  self setplayerdata(level.loadoutdata, "squadMembers", "loadouts", classindex, "weaponSetups", weaponindex, "cosmeticAttachment", "none");
  self setplayerdata(level.loadoutdata, "squadMembers", "loadouts", classindex, "weaponSetups", weaponindex, "variantID", 0);
  self setplayerdata(level.loadoutdata, "squadMembers", "loadouts", classindex, "weaponSetups", weaponindex, "blueprintName", "");

  for(attachindex = 0; attachindex < 5; attachindex++) {
    self setplayerdata(level.loadoutdata, "squadMembers", "loadouts", classindex, "weaponSetups", weaponindex, "attachmentSetup", attachindex, "attachment", "none");
    self setplayerdata(level.loadoutdata, "squadMembers", "loadouts", classindex, "weaponSetups", weaponindex, "attachmentSetup", attachindex, "variantID", 0);
  }

  for(var_f8f0e2ce91694637 = 0; var_f8f0e2ce91694637 < 4; var_f8f0e2ce91694637++) {
    self setplayerdata(level.loadoutdata, "squadMembers", "loadouts", classindex, "weaponSetups", weaponindex, "sticker", var_f8f0e2ce91694637, "sticker_none");
  }
}

function function_f941e08a3b32d28b(classindex, equipindex, ref) {
  self setplayerdata(level.loadoutdata, "squadMembers", "loadouts", classindex, "equipmentSetups", equipindex, "equipment", ref);
}

function function_9ebc81242a633383(index, ref) {
  self setplayerdata(level.loadoutdata, "squadMembers", "killstreakSetups", index, "killstreak", ref);
}

function function_5ed7daacb0c67271(classindex, superindex, ref) {
  return self setplayerdata(level.loadoutdata, "squadMembers", "loadouts", classindex, "fieldUpgrades", superindex, ref);
}

function clearloadout() {
  function_be4806daccb4a477(0, 0);
  function_be4806daccb4a477(0, 1);
  function_f941e08a3b32d28b(0, 0, "none");
  function_f941e08a3b32d28b(0, 1, "none");
  function_5ed7daacb0c67271(0, 0, "none");
  function_9ebc81242a633383(0, "none");
}

function function_549c622be488bd0c() {
  weaponindex = 0;
  inventoryweapons = namespace_b89e5a196c93a093::getinventoryweapons(self);

  foreach(weapon in inventoryweapons) {
    if(weaponindex > 1) {
      continue;
    }

    rootname = weapon::getweaponrootname(weapon);
    lootid = weapon::getweaponlootid(weapon);
    function_fff200ec7c3a153d(0, weaponindex, rootname);

    if(!isDefined(lootid)) {
      lootid = 0;
    }

    function_769ee45d8a280732(0, weaponindex, lootid);
    weaponindex++;
  }

  ref = equipment_mp::getcurrentequipment("primary");
  equipmentammo = equipment_mp::getequipmentslotammo("primary");

  if(isDefined(ref) && equipmentammo > 0) {
    function_f941e08a3b32d28b(0, 0, ref);
  }

  ref = equipment_mp::getcurrentequipment("secondary");
  equipmentammo = equipment_mp::getequipmentslotammo("secondary");

  if(isDefined(ref) && equipmentammo > 0) {
    function_f941e08a3b32d28b(0, 1, ref);
  }

  ref = equipment_mp::getcurrentequipment("super");
  ref = loot::function_c0c6b52344a55671(ref);
  equipmentammo = br::getsuperweapondisabledammobr();

  if(isDefined(ref) && equipmentammo > 0) {
    function_5ed7daacb0c67271(0, 0, ref);
  }

  ref = killstreaks::getkillstreakinslot(1);

  if(isDefined(ref)) {
    function_9ebc81242a633383(0, ref.streakname);
  }
}

function function_8cd50c5d893b2696(lootid) {
  println(self.name + "<dev string:xae>" + "<dev string:xcc>" + lootid);

  if(!isDefined(lootid)) {
    return;
  }

  type = loot::function_52cf8374c44a4ff5(lootid);

  if(!isDefined(type)) {
    return;
  }

  ref = loot::function_f54ecb89dfab8e8c(lootid);

  switch (type) {
    case #"hash_1cac65e1b8bf24a7":
    case #"hash_27124c6c97ccffa1":
    case #"hash_325cb2e66f67d5b9":
    case #"hash_339227cb650975db":
    case #"hash_511d3c24fcedcdb1":
    case #"hash_850999d7864fa3b4":
    case #"hash_93c71e7b6c0b81d7":
    case #"hash_ab671284a3fc4e3d":
    case #"hash_b60679835e82a584":
    case #"hash_e534fd8ec73eafb4":
      return;
    case #"hash_7d516d84d0a82f2":
      if(isDefined(level.var_621f7bbf74943efa) && isDefined(level.var_621f7bbf74943efa["onMatchStart"]) && isDefined(level.var_621f7bbf74943efa["onMatchStart"][ref])) {
        [[level.var_621f7bbf74943efa["onMatchStart"][ref]]](self);
      }

      return;
  }
}

function function_3c9057a7d6fa327e(lootid) {
  if(!isDefined(lootid)) {
    return;
  }

  type = loot::function_52cf8374c44a4ff5(lootid);
  ref = loot::function_f54ecb89dfab8e8c(lootid);

  switch (type) {
    case #"hash_1cac65e1b8bf24a7":
    case #"hash_27124c6c97ccffa1":
    case #"hash_325cb2e66f67d5b9":
    case #"hash_339227cb650975db":
    case #"hash_511d3c24fcedcdb1":
    case #"hash_850999d7864fa3b4":
    case #"hash_93c71e7b6c0b81d7":
    case #"hash_ab671284a3fc4e3d":
    case #"hash_b60679835e82a584":
    case #"hash_e534fd8ec73eafb4":
      break;
    case #"hash_7d516d84d0a82f2":
      if(isDefined(level.var_621f7bbf74943efa) && isDefined(level.var_621f7bbf74943efa["onExtract"]) && isDefined(level.var_621f7bbf74943efa["onExtract"][ref])) {
        [[level.var_621f7bbf74943efa["onExtract"][ref]]](self);
      }

      break;
  }

  if(br_pickups::function_659a09a211112eaa(ref)) {
    namespace_947907a9df1b18c7::function_cf3a7f7cf63fd736(self, lootid);
  }
}