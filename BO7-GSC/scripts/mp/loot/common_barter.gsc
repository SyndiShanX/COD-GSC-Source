/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\loot\common_barter.gsc
*********************************************/

#using scripts\mp\loot\common_inventory.gsc;
#using script_1ade2fa7cae9593d;
#using scripts\mp\loot\common_kiosk.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\loot\common_inventory_groups.gsc;
#using scripts\mp\loot\common_instance_inventory.gsc;
#using script_76a9469bdb2c8bb1;
#using scripts\common\system;
#using scripts\mp\challenges;
#using scripts\mp\loot\common_item;

#namespace common_barter;

function private autoexec __init__system__() {
  system::register(#"common_barter", #"common_item", &__init__, undefined);
}

function __init__() {
  thread function_b2dc58fdf066f70();
}

function function_b2dc58fdf066f70() {
  level endon(#"game_ended");

  if(!common_kiosk::function_5274212108b240d3()) {
    return;
  }

  if(!(isDefined(level.gametypebundle) && level.gametypebundle.var_301f2c93e4074020)) {
    return;
  }

  lui_game_event_aggregator::registeronluieventcallback(&function_20015982239e13af);
  level.var_683e47a3fd72d382 = spawnStruct();
  level.var_683e47a3fd72d382.var_9a6fe168b2191dda = level.gametypebundle.var_410b547a62771ea6;
  level.var_683e47a3fd72d382.barterrecipes = function_22eb041898617f68(level.var_683e47a3fd72d382.var_9a6fe168b2191dda);
  level.var_683e47a3fd72d382.var_aa977fc0c0489c53 = function_d0ac3f9622df5592(level.gametypebundle.var_7793d78466fef906);

  level thread function_7bb94c791bb482f8();
  level thread function_7f637685525c33c4();
}

function function_20015982239e13af(channel, var_6b0e6c390bade7b2) {
  if(channel == "barter_item") {
    result = function_83e0b6d9259f2be9(self, var_6b0e6c390bade7b2);

    if(result) {
      level thread function_f8796468359c3a7d(self, "ui_barter_success");
    }
  }
}

function isenabled() {
  return isDefined(level.var_683e47a3fd72d382);
}

function function_16bf5a111be3a491(kiosk, var_9a6fe168b2191dda) {
  if(!isenabled()) {
    return;
  }

  if(!(isDefined(kiosk) && isDefined(var_9a6fe168b2191dda) && isDefined(level.var_683e47a3fd72d382.var_aa977fc0c0489c53[var_9a6fe168b2191dda]))) {
    return;
  }

  overridestruct = level.var_683e47a3fd72d382.var_aa977fc0c0489c53[var_9a6fe168b2191dda];
  kiosk.var_1ce8e8bc9752a33 = overridestruct.index + 1;
  kiosk.var_eb78956f15efdafc = function_22eb041898617f68(overridestruct.var_add873a179d1dc40);
}

function function_1c9ff4e798cf2eee(players, kiosk, var_9a6fe168b2191dda) {
  foreach(player in players) {
    function_cdd8bf408668f329(player, kiosk, var_9a6fe168b2191dda);
  }
}

function function_cdd8bf408668f329(player, kiosk, var_9a6fe168b2191dda) {
  if(!isenabled()) {
    return;
  }

  if(!(isDefined(player) && isDefined(kiosk) && isDefined(var_9a6fe168b2191dda) && isDefined(level.var_683e47a3fd72d382.var_aa977fc0c0489c53[var_9a6fe168b2191dda]))) {
    return;
  }

  if(!isDefined(kiosk.var_bd2a623fad3c3aab)) {
    kiosk.var_bd2a623fad3c3aab = [];
  }

  overridestruct = level.var_683e47a3fd72d382.var_aa977fc0c0489c53[var_9a6fe168b2191dda];
  kiosk.var_bd2a623fad3c3aab[player.guid] = spawnStruct();
  kiosk.var_bd2a623fad3c3aab[player.guid].var_5380eb0c05c682e = overridestruct.index + 1;
  kiosk.var_bd2a623fad3c3aab[player.guid].barterrecipes = function_22eb041898617f68(overridestruct.var_add873a179d1dc40);
}

function function_95d9d0ef66d180e7(player, kiosk) {
  if(!isenabled()) {
    return false;
  }

  if(!(isDefined(player) && isDefined(kiosk))) {
    return false;
  }

  return isDefined(kiosk.var_bd2a623fad3c3aab) && isDefined(kiosk.var_bd2a623fad3c3aab[player.guid]) || isDefined(kiosk.var_1ce8e8bc9752a33);
}

function function_25c795dfd37affe4(player, kiosk) {
  if(!function_95d9d0ef66d180e7(player, kiosk)) {
    return 0;
  }

  if(isDefined(kiosk.var_bd2a623fad3c3aab[player.guid])) {
    return kiosk.var_bd2a623fad3c3aab[player.guid].var_5380eb0c05c682e;
  }

  return kiosk.var_1ce8e8bc9752a33;
}

function private function_22eb041898617f68(var_9a6fe168b2191dda) {
  var_92e152a29811b638 = getscriptbundle(var_9a6fe168b2191dda);
  barterrecipes = [];

  foreach(recipe in var_92e152a29811b638.recipelist) {
    if(isDefined(recipe.recipe)) {
      barterrecipes[barterrecipes.size] = getscriptbundle(hashcat(%"barterrecipes:", recipe.recipe));
    }
  }

  return barterrecipes;
}

function private function_d0ac3f9622df5592(listoverride) {
  bundleoverride = getscriptbundle(listoverride);
  outputoverrides = [];

  foreach(index, list in bundleoverride.listoverrides) {
    if(isDefined(list.list)) {
      struct = spawnStruct();
      struct.index = index;
      struct.var_add873a179d1dc40 = hashcat(%"hash_6c8907a65a40a6a9", list.list);
      outputoverrides[list.list] = struct;
    }
  }

  return outputoverrides;
}

function private function_f8796468359c3a7d(player, omnvar) {
  player notify(#"hash_23bf04d09d55d760");
  player setclientomnvar(omnvar, 1);
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  player endon(#"hash_23bf04d09d55d760");
  waitframe();
  player setclientomnvar(omnvar, 0);
}

function private function_83e0b6d9259f2be9(player, index) {
  recipes = function_9b02a3fcc6a8cd29(player);
  return function_afce2cc7ff0579ff(player, recipes[index]);
}

function private function_287773c9601bcdc4(player) {
  if(!isDefined(player)) {
    return false;
  }

  if(!player::isreallyalive(player)) {
    return false;
  }

  return true;
}

function private function_9b02a3fcc6a8cd29(player) {
  if(!(isDefined(player) && isDefined(player.common_kiosk))) {
    return level.var_683e47a3fd72d382.barterrecipes;
  }

  if(isDefined(player.common_kiosk.var_bd2a623fad3c3aab[player.guid])) {
    return player.common_kiosk.var_bd2a623fad3c3aab[player.guid].barterrecipes;
  }

  var_7237854e3be197ca = player.common_kiosk.var_eb78956f15efdafc;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  return level.var_683e47a3fd72d382.barterrecipes;
}

function private takeloadoutitem(player, amount, itemtype, itemindex) {
  if(itemtype == "weapon") {
    slotname = common_inventory_groups::function_acd97ba889776567(itemindex);
    player common_item::function_bbba261e6fdc7e52(itemtype, {
      #dontdrop: 1, #slotname: slotname
    });
    return;
  }

  player common_item::function_bbba261e6fdc7e52(itemtype, {
    #count: amount
  });
}

function private function_afce2cc7ff0579ff(player, recipe) {
  if(!function_287773c9601bcdc4(player)) {
    return false;
  }

  var_9711efc290030dc8 = [];

  if(recipe.unlocksublocation > 0) {
    if(!player namespace_8847b452ba111ea8::function_902ad22eabe0eeeb(recipe.unlocksublocation)) {
      return false;
    }
  }

  foreach(item in recipe.materials) {
    var_f7f8820aa2ab33ef = item.lootid;
    backpackamount = player common_inventory::function_99741e85ee9c3d18(var_f7f8820aa2ab33ef);
    var_40d483431f62fd1f = 0;
    loadoutamount = 0;
    loadoutindex = undefined;
    loadouttype = undefined;

    if(backpackamount < item.quantity) {
      var_40d483431f62fd1f = item.quantity - backpackamount;
      [loadoutgroup, _] = player common_inventory_groups::function_896ed3217a875f7d();
      var_eecc1b3a21621fad = common_inventory_groups::function_19a5a29f5cd0df45(loadoutgroup);

      for(i = 0; i < var_eecc1b3a21621fad; i++) {
        [callbacks, typeref, var_8fb8e1fb220cca48] = player common_inventory_groups::function_6dfdd28826ee7354(loadoutgroup, i);

        if(!isDefined(var_8fb8e1fb220cca48) || var_8fb8e1fb220cca48.count <= 0) {
          continue;
        }

        lootid = common_item::function_b01955b20c77371d(var_8fb8e1fb220cca48.name);

        if(lootid == var_f7f8820aa2ab33ef) {
          loadoutamount = var_8fb8e1fb220cca48.count;
          loadoutindex = i;
          loadouttype = typeref;
          break;
        }
      }
    }

    if(backpackamount + loadoutamount < item.quantity) {
      return false;
    }

    var_12a711f9969a4659 = player common_inventory::function_4436b2f08e588b8(var_f7f8820aa2ab33ef);

    if(var_12a711f9969a4659.size == 0 && loadoutamount <= 0) {
      return false;
    }

    backpackamount = int(min(backpackamount, item.quantity));

    if(var_40d483431f62fd1f > 0) {
      loadoutamount = int(min(loadoutamount, var_40d483431f62fd1f));
    }

    var_f3032e6a64317641 = spawnStruct();
    var_f3032e6a64317641.backpackamount = backpackamount;
    var_f3032e6a64317641.var_12a711f9969a4659 = var_12a711f9969a4659;
    var_f3032e6a64317641.loadoutamount = loadoutamount;
    var_f3032e6a64317641.loadoutindex = loadoutindex;
    var_f3032e6a64317641.loadouttype = loadouttype;
    var_9711efc290030dc8[var_9711efc290030dc8.size] = var_f3032e6a64317641;
  }

  foreach(item in var_9711efc290030dc8) {
    var_72b0814b09f1dd3 = item.backpackamount;

    foreach(itemslotindex in item.var_12a711f9969a4659) {
      quantity = player common_inventory::inventory_getquantityatbackpackindex(itemslotindex);
      remainingquantity = quantity - var_72b0814b09f1dd3;
      player common_inventory::inventory_setbackpackitematindex(itemslotindex, var_f7f8820aa2ab33ef, int(max(remainingquantity, 0)));
      var_72b0814b09f1dd3 = remainingquantity * -1;

      if(var_72b0814b09f1dd3 <= 0) {
        break;
      }
    }

    if(var_f3032e6a64317641.loadoutamount > 0) {
      takeloadoutitem(player, var_f3032e6a64317641.loadoutamount, var_f3032e6a64317641.loadouttype, var_f3032e6a64317641.loadoutindex);
    }
  }

  scriptablename = recipe.weaponscriptable;

  if(!isDefined(scriptablename) || scriptablename == "") {
    scriptablename = loot::getscriptablefromlootid(recipe.lootid);
  }

  if(!recipe.permanent) {
    var_dfe730c98aa8d77 = spawnStruct();
    var_dfe730c98aa8d77.type = scriptablename;
    var_dfe730c98aa8d77.count = common_item::function_598dd39282efb544(recipe.quantity);
    player common_item::function_96119bed8ab4c5d9(var_dfe730c98aa8d77, 0);
  }

  player challenges::function_c3ebaa8cc6842f83(undefined, scriptablename, recipe.lootid, recipe.quantity, 0);
  return true;
}

function private function_7bb94c791bb482f8() {
  level endon(#"game_ended");

  while(true) {
    player = level.players[0];
    var_6b0e6c390bade7b2 = getdvarint(@ "hash_d0372976df17d33a", 0);
    var_ec4cd86841489773 = getdvarint(@ "hash_df5d1d642bd121d0", 0);
    var_2895139d321f65bf = getdvarint(@ "hash_f77ca612090e125b", 0);
    var_43a650f725d0a8f6 = getDvar(@ "hash_d61b2e700fcd4a9", "<dev string:x24>");

    if(var_6b0e6c390bade7b2) {
      barterrecipes = function_9b02a3fcc6a8cd29(player);
      setDvar(@ "hash_ac9266111b154414", 0);

      if(!isDefined(barterrecipes[var_6b0e6c390bade7b2 - 1])) {
        waitframe();
        continue;
      }

      var_d7e27f5b87f7b750 = barterrecipes[var_6b0e6c390bade7b2 - 1];
      function_afce2cc7ff0579ff(player, var_d7e27f5b87f7b750);
    } else if(var_ec4cd86841489773) {
      barterrecipes = function_9b02a3fcc6a8cd29(player);
      setDvar(@ "hash_df5d1d642bd121d0", 0);

      if(!function_287773c9601bcdc4(player)) {
        waitframe();
        continue;
      }

      var_d7e27f5b87f7b750 = barterrecipes[var_ec4cd86841489773 - 1];

      foreach(materialitem in var_d7e27f5b87f7b750.materials) {
        scriptablename = loot::getscriptablefromlootid(materialitem.lootid);
        var_dfe730c98aa8d77 = spawnStruct();
        var_dfe730c98aa8d77.type = scriptablename;
        var_dfe730c98aa8d77.count = common_item::function_598dd39282efb544(materialitem.quantity);
        player common_item::function_96119bed8ab4c5d9(var_dfe730c98aa8d77, 0);
      }
    } else if(var_43a650f725d0a8f6 != "<dev string:x24>") {
      setDvar(@ "hash_d61b2e700fcd4a9", "<dev string:x24>");
      kioskinstances = common_kiosk::function_5c2447fa1580c330();
      mindist = 999999999999;
      closestkiosk = undefined;

      foreach(kiosk in kioskinstances) {
        if(!isDefined(kiosk.origin)) {
          continue;
        }

        currentdist = distance(kiosk.origin, player.origin);

        if(currentdist < mindist) {
          mindist = currentdist;
          closestkiosk = kiosk;
        }
      }

      if(isDefined(closestkiosk)) {
        if(var_2895139d321f65bf) {
          function_cdd8bf408668f329(player, closestkiosk, var_43a650f725d0a8f6);
        } else {
          function_16bf5a111be3a491(closestkiosk, var_43a650f725d0a8f6);
        }
      }
    }

    waitframe();
  }
}

function private function_7f637685525c33c4() {
  level endon(#"game_ended");

  while(true) {
    player = level.players[0];
    var_c327eac3b144b9d5 = getDvar(@ "hash_960392030358b954", "<dev string:x25>");
    var_369e5a648cbcab62 = getDvar(@ "hash_be729db8a6ea5ad9", "<dev string:x2c>");
    var_52e9b33096b69ec1 = getdvarint(@ "hash_4745328defe32d4a", 0);

    if(var_52e9b33096b69ec1) {
      setDvar(@ "hash_4745328defe32d4a", 0);
      var_c818f63cdb96d06f = spawnStruct();
      var_c818f63cdb96d06f.quantity = 1;
      var_c818f63cdb96d06f.lootid = int(var_c327eac3b144b9d5);
      materialstringlist = strtok(var_369e5a648cbcab62, "<dev string:x3c>");
      var_c818f63cdb96d06f.materials = [];

      foreach(str in materialstringlist) {
        materialitem = spawnStruct();
        materialitem.lootid = int(str);
        materialitem.quantity = 1;
        var_c818f63cdb96d06f.materials[var_c818f63cdb96d06f.materials.size] = materialitem;
      }

      function_afce2cc7ff0579ff(player, var_c818f63cdb96d06f);
    }

    waitframe();
  }
}

# /