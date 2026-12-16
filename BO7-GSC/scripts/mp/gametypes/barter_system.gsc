/**************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\barter_system.gsc
**************************************************/

#using script_16ea1b94f0f381b3;
#using script_1ade2fa7cae9593d;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using script_4f9ce8d249a99f4a;
#using script_5ae27f052cdec39;
#using script_63a08d721a3267bc;
#using script_6995a3eb7d571a9f;
#using script_69ea0c12304c130;
#using scripts\mp\br\gametypes\br_plunder.gsc;
#using scripts\mp\challenges;
#using scripts\mp\equipment;
#using scripts\mp\flags;
#using scripts\mp\locksandkeys;

#namespace barter_system;

function init() {
  level endon(#"game_ended");
  level.var_e1d939a2d51cf2cb = getdvarint(@ "hash_ae537ea74ad94bf6", 0);

  if(!level.var_e1d939a2d51cf2cb) {
    return;
  }

  level.var_9a6fe168b2191dda = getDvar(@ "hash_d02bf26d7b888c7b", "barter_recipe_list_iw9");
  level.var_aa977fc0c0489c53 = function_df2a1467bfd585cb(getDvar(@ "hash_25dbdc95ff3e3da5", "barter_list_overrides_iw9"));
  flags::gameflagwait("prematch_done");
  level.barterrecipes = function_4d7ec2695024775(level.var_9a6fe168b2191dda);

  level thread function_8716e00af94c2e33();
}

function function_f3f18d69f62ea154(player, index) {
  recipes = function_d30b8279bbe76922(player);
  return function_f88f4ed07d1e4ec8(player, recipes[index]);
}

function function_fc83ad8339a189a4(player) {
  player notify(#"hash_992314d221b0a993");
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  player endon(#"hash_992314d221b0a993");
  waitframe();
  player setclientomnvar("ui_barter_success", 0);
}

function function_db5ceab7d99a46ac(kiosk, var_9a6fe168b2191dda) {
  if(!(isDefined(kiosk) && isDefined(var_9a6fe168b2191dda) && isDefined(level.var_aa977fc0c0489c53[var_9a6fe168b2191dda]))) {
    return;
  }

  kiosk.var_1ce8e8bc9752a33 = level.var_aa977fc0c0489c53[var_9a6fe168b2191dda] + 1;
  kiosk.var_eb78956f15efdafc = function_4d7ec2695024775(var_9a6fe168b2191dda);
}

function function_ff330c29ba25dd3(players, kiosk, var_9a6fe168b2191dda) {
  foreach(player in players) {
    function_410af70c2b04d592(player, kiosk, var_9a6fe168b2191dda);
  }
}

function function_410af70c2b04d592(player, kiosk, var_9a6fe168b2191dda) {
  if(!(isDefined(player) && isDefined(kiosk) && isDefined(var_9a6fe168b2191dda) && isDefined(level.var_aa977fc0c0489c53[var_9a6fe168b2191dda]))) {
    return;
  }

  if(!isDefined(kiosk.var_bd2a623fad3c3aab)) {
    kiosk.var_bd2a623fad3c3aab = [];
  }

  kiosk.var_bd2a623fad3c3aab[player.guid] = spawnStruct();
  kiosk.var_bd2a623fad3c3aab[player.guid].var_5380eb0c05c682e = level.var_aa977fc0c0489c53[var_9a6fe168b2191dda] + 1;
  kiosk.var_bd2a623fad3c3aab[player.guid].barterrecipes = function_4d7ec2695024775(var_9a6fe168b2191dda);
}

function function_25bcc6f5616288b4(player, kiosk) {
  if(!level.var_e1d939a2d51cf2cb) {
    return false;
  }

  if(!(isDefined(player) && isDefined(kiosk))) {
    return false;
  }

  return isDefined(kiosk.var_bd2a623fad3c3aab) && isDefined(kiosk.var_bd2a623fad3c3aab[player.guid]) || isDefined(kiosk.var_1ce8e8bc9752a33);
}

function function_8ebfd8cb7a429c23(player, kiosk) {
  if(!function_25bcc6f5616288b4(player, kiosk)) {
    return 0;
  }

  if(isDefined(kiosk.var_bd2a623fad3c3aab[player.guid])) {
    return kiosk.var_bd2a623fad3c3aab[player.guid].var_5380eb0c05c682e;
  }

  return kiosk.var_1ce8e8bc9752a33;
}

function private function_4d7ec2695024775(var_9a6fe168b2191dda) {
  var_92e152a29811b638 = getscriptbundle(hashcat(%"hash_6c8907a65a40a6a9", var_9a6fe168b2191dda));
  barterrecipes = [];

  foreach(recipe in var_92e152a29811b638.recipelist) {
    if(isDefined(recipe.recipe)) {
      barterrecipes[barterrecipes.size] = getscriptbundle("barterrecipes:" + recipe.recipe);
    }
  }

  return barterrecipes;
}

function private function_df2a1467bfd585cb(listoverride) {
  bundleoverride = getscriptbundle(hashcat(%"hash_283f419bc25a568b", listoverride));
  outputoverrides = [];

  foreach(index, list in bundleoverride.listoverrides) {
    if(isDefined(list.list)) {
      outputoverrides[list.list] = index;
    }
  }

  return outputoverrides;
}

function private function_d30b8279bbe76922(player) {
  if(!(isDefined(player) && isDefined(player.br_kiosk))) {
    return level.barterrecipes;
  }

  if(isDefined(player.br_kiosk.var_bd2a623fad3c3aab[player.guid])) {
    return player.br_kiosk.var_bd2a623fad3c3aab[player.guid].barterrecipes;
  }

  var_7237854e3be197ca = player.br_kiosk.var_eb78956f15efdafc;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  return level.barterrecipes;
}

function private function_7e272103090039b3(player) {
  if(!isDefined(player)) {
    return false;
  }

  if(!player::isreallyalive(player)) {
    return false;
  }

  return true;
}

function private function_93cbd9900c485194(player, matchlootid) {
  loadoutitems = player namespace_b89e5a196c93a093::function_af60747a2da55b77(1, 1, 1);

  if(isDefined(loadoutitems)) {
    foreach(indextype, itemtype in loadoutitems) {
      if(!itemtype.size) {
        continue;
      }

      foreach(slotindex, slot in itemtype) {
        if(!isDefined(slot)) {
          continue;
        }

        lootid = slot[0];
        quantity = slot[1];

        if(!lootid || !quantity) {
          continue;
        }

        if(lootid != matchlootid) {
          continue;
        }

        if(br_pickups::function_bcc6dc9b2b7365e0(matchlootid) && quantity > 0) {
          quantity = 1;
        }

        return [quantity, indextype, slotindex];
      }
    }
  }

  return [0, 0, 0];
}

function private function_2b229b12e5c2523f(player, amount, itemtype, itemindex) {
  switch (itemtype) {
    case 0:
      plundercount = player.plundercount - amount;
      player br_plunder::playersetplundercount(plundercount);
      break;
    case 1:
      break;
    case 2:
      slot = equipment_mp::function_b1928e5713e81b5e(itemindex);
      player equipment_mp::decrementequipmentslotammo(slot, amount);
      break;
    case 3:
      player killstreaks::removekillstreak(1);
      break;
    case 4:
      player br_pickups::resetsuper();
      player.equipment["super"] = undefined;
      break;
    case 6:
      player br_pickups::function_1190855e1ea8f90f();
      namespace_947907a9df1b18c7::function_bf3288672a33d4a2(player);
      break;
    case 7:
      player br_pickups::removeselfrevivetoken();
      break;
    default:
      assertmsg("<dev string:x24>" + itemtype);
      return;
  }
}

function private function_f88f4ed07d1e4ec8(player, recipe) {
  if(!function_7e272103090039b3(player)) {
    return false;
  }

  var_9711efc290030dc8 = [];

  if(recipe.unlocksublocation > 0) {
    if(!namespace_947907a9df1b18c7::function_902ad22eabe0eeeb(player, recipe.unlocksublocation)) {
      return false;
    }
  }

  foreach(item in recipe.materials) {
    scriptablename = loot::getscriptablefromlootid(item.lootid);
    var_f7f8820aa2ab33ef = item.lootid;

    if(br_pickups::iskey(scriptablename)) {
      rootkeyname = locksandkeys::function_741733f682405a26(scriptablename);
      [scriptablename, _] = locksandkeys::function_d39456776fcadb79(rootkeyname, player, 1);
      var_f7f8820aa2ab33ef = loot::function_d3e3bcaea591a6a2(scriptablename);
    }

    backpackamount = player namespace_b89e5a196c93a093::function_1c4df4a60ee9b86a(var_f7f8820aa2ab33ef);
    [loadoutamount, loadouttype, loadoutindex] = function_93cbd9900c485194(player, var_f7f8820aa2ab33ef);
    var_a0737a490d461968 = undefined;

    if(dmz_dog_tag::hasdogtag(player) && br_pickups::isdogtag(scriptablename)) {
      currentdogtag = dmz_dog_tag::function_a084b2fcf3307a37(player);

      if(currentdogtag == scriptablename) {
        loadoutamount++;
        var_a0737a490d461968 = 1;
      }
    }

    if(backpackamount + loadoutamount < item.quantity) {
      return false;
    }

    var_12a711f9969a4659 = player namespace_b89e5a196c93a093::function_2dea722d6c0344(var_f7f8820aa2ab33ef);

    if(var_12a711f9969a4659.size == 0 && loadoutamount < item.quantity) {
      return false;
    }

    if(backpackamount >= item.quantity) {
      loadoutamount = undefined;
      loadoutindex = undefined;
      loadouttype = undefined;
      var_a0737a490d461968 = undefined;
    } else {
      loadoutamount = item.quantity - backpackamount;
    }

    backpackamount = int(min(backpackamount, item.quantity));

    if(isDefined(loadoutamount)) {
      loadoutamount = int(min(loadoutamount, item.quantity));
    }

    var_9711efc290030dc8[var_9711efc290030dc8.size] = [backpackamount, var_12a711f9969a4659, loadoutamount, loadoutindex, loadouttype, var_a0737a490d461968];
  }

  foreach(item in var_9711efc290030dc8) {
    var_72b0814b09f1dd3 = item[0];

    foreach(index in item[1]) {
      [lootid, quantity] = player namespace_b89e5a196c93a093::function_c022fc696a9c0db2(index);

      if(br_pickups::function_bcc6dc9b2b7365e0(lootid)) {
        var_72b0814b09f1dd3 = quantity;
      }

      player namespace_b89e5a196c93a093::function_39f0833282ad6f6(index, var_72b0814b09f1dd3);
      var_72b0814b09f1dd3 -= quantity;

      if(var_72b0814b09f1dd3 <= 0) {
        break;
      }
    }

    if(item[5]) {
      dmz_dog_tag::function_ff4a0e3c9d3674dc(player, 0);
      continue;
    }

    if(!(isDefined(item[2]) && isDefined(item[3]) && isDefined(item[4]))) {
      continue;
    }

    function_2b229b12e5c2523f(player, item[2], item[4], item[3]);
  }

  scriptablename = recipe.weaponscriptable;

  if(!isDefined(scriptablename)) {
    scriptablename = loot::getscriptablefromlootid(recipe.lootid);
  }

  result = undefined;

  if(!recipe.permanent) {
    result = player br_pickups::lootitem(recipe.lootid, recipe.quantity, recipe.weaponscriptable);
  }

  if(!result && !recipe.permanent) {
    baseorigin = player.origin;
    baseangles = player.angles;

    if(isDefined(player.br_kiosk)) {
      baseorigin = player.br_kiosk.centerbottom ?? player.br_kiosk.origin;
      baseangles = player.br_kiosk.angles;
    }

    spawnoptions = namespace_9d8e359c3b1041e5::function_39104c6ed6c82786(baseorigin, baseangles);
    namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc(scriptablename, recipe.quantity, spawnoptions);
  }

  player challenges::function_c3ebaa8cc6842f83(undefined, scriptablename, recipe.lootid, recipe.quantity, 0);
  return true;
}

function private function_8716e00af94c2e33() {
  level endon(#"game_ended");
  player = level.players[0];

  while(true) {
    var_6b0e6c390bade7b2 = getdvarint(@ "hash_d0372976df17d33a", 0);
    var_ec4cd86841489773 = getdvarint(@ "hash_df5d1d642bd121d0", 0);
    var_2895139d321f65bf = getdvarint(@ "hash_f77ca612090e125b", 0);
    var_43a650f725d0a8f6 = getDvar(@ "hash_d61b2e700fcd4a9", "<dev string:x47>");

    if(var_6b0e6c390bade7b2) {
      setDvar(@ "hash_ac9266111b154414", 0);

      if(!isDefined(level.barterrecipes[var_6b0e6c390bade7b2 - 1])) {
        waitframe();
        continue;
      }

      var_d7e27f5b87f7b750 = level.barterrecipes[var_6b0e6c390bade7b2 - 1];
      function_f88f4ed07d1e4ec8(player, var_d7e27f5b87f7b750);
    } else if(var_ec4cd86841489773) {
      setDvar(@ "hash_df5d1d642bd121d0", 0);

      if(!function_7e272103090039b3(player)) {
        waitframe();
        continue;
      }

      var_d7e27f5b87f7b750 = level.barterrecipes[var_ec4cd86841489773 - 1];

      foreach(item in var_d7e27f5b87f7b750.materials) {
        player br_pickups::lootitem(item.lootid, item.quantity, undefined, 1);
      }
    } else if(var_43a650f725d0a8f6 != "<dev string:x47>") {
      setDvar(@ "hash_d61b2e700fcd4a9", "<dev string:x47>");

      if(!(isDefined(level.var_4ace53e164079136) && isDefined(level.var_4ace53e164079136.instances))) {
        waitframe();
        continue;
      }

      mindist = 999999999999;
      closestkiosk = undefined;

      foreach(kiosk in level.var_4ace53e164079136.instances) {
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
          function_410af70c2b04d592(player, closestkiosk, var_43a650f725d0a8f6);
        } else {
          function_db5ceab7d99a46ac(closestkiosk, var_43a650f725d0a8f6);
        }
      }
    }

    waitframe();
  }
}

# /