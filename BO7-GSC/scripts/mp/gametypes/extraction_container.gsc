/*********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\extraction_container.gsc
*********************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\loot\common_inventory.gsc;
#using script_1ade2fa7cae9593d;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using script_63a08d721a3267bc;
#using script_69ea0c12304c130;
#using script_734dce84c468439b;
#using scripts\common\weapon;
#using scripts\mp\hud_message;
#using scripts\mp\loot;

#namespace extraction_container;

function function_e1dbb4b44225d9a2(instance, part, state, player, bautouse, usestring) {
  function_7f60632e32cf8b7c(player, instance);
  instance.playeropen[player.guid] = player;

  if(isDefined(instance.usedcallback)) {
    [[instance.usedcallback]](instance, part, state, player, bautouse, usestring);
  }

  loot_mp::openlootablecontainer(player, instance);
}

function function_2a28497226027a50(players, container, lootid, quantity, weaponobj, noextract, force) {
  foreach(player in players) {
    function_339e015d0d45f1a5(player, container, lootid, quantity, weaponobj, noextract, force);
  }
}

function function_7f60632e32cf8b7c(player, container) {
  if(!loot_mp::function_13a69e0034bdf2f9(player, container)) {
    containertype = function_4a93ddb93467f187(container.type);
    loot_mp::function_6ad125cf977e2e53(player, container, containertype);
    container.playercontents[player.guid].contents[0] = [];
    container.playercontents[player.guid].contents[0]["quantity"] = 0;
    container.playercontents[player.guid].contents[0]["lootID"] = 0;

    if(!container.noweaponslot) {
      container.playercontents[player.guid].weaponslotcontents = 0;
      container.playercontents[player.guid].weaponslotobj = undefined;
    }
  }
}

function function_339e015d0d45f1a5(player, container, lootid, quantity, weaponobj, noextract, force, var_7429e3346a2e1042) {
  function_7f60632e32cf8b7c(player, container);
  [items, lastvalidindex] = loot_mp::function_bd786d01398cca27(container.playercontents[player.guid].contents, player, container);
  container.playercontents[player.guid].contents = items;
  containersize = function_f40f1b8493967f01(container);

  for(i = lastvalidindex + 1; i < containersize; i++) {
    container.playercontents[player.guid].contents[i] = undefined;
  }

  if(lootid == 0 || quantity == 0) {
    return;
  }

  if(isDefined(weaponobj) && !container.noweaponslot) {
    if(function_7d765df3b451de6a(player, container)) {
      loot_mp::function_3d4987dd14eeffe0(player, container.playercontents[player.guid], weaponobj, lootid, quantity, undefined, noextract);
      return;
    }

    loot_mp::function_43b2ea123b58c1c4(container.playercontents[player.guid], lootid, weaponobj, undefined, noextract, quantity, undefined);
    return;
  }

  containerindex = container.playercontents[player.guid].contents.size;
  canstack = undefined;

  foreach(index, item in container.playercontents[player.guid].contents) {
    if(!(isDefined(item) && isDefined(item["quantity"]) && isDefined(item["lootID"]))) {
      continue;
    }

    if(item["lootID"] == 8395 && lootid == item["lootID"]) {
      containerindex = index;
      quantity += item["quantity"];
      canstack = 1;
      break;
    }

    scriptablename = loot::getscriptablefromlootid(lootid);
    maxcount = level.br_pickups.var_3444316dc55e4b0a[scriptablename];

    if(!isDefined(maxcount) || maxcount == 0) {
      maxcount = level.br_pickups.maxcounts[scriptablename];
    }

    if(!isDefined(maxcount) || maxcount == 0) {
      continue;
    }

    if(item["lootID"] == lootid && quantity + item["quantity"] <= maxcount) {
      containerindex = index;
      quantity += item["quantity"];
      canstack = 1;
      break;
    }
  }

  if(containerindex >= containersize && !isDefined(weaponobj) && !canstack) {
    if(force) {
      containerindex = 0;
      containerlootid = container.playercontents[player.guid].contents[containerindex]["lootID"];
      containerquantity = container.playercontents[player.guid].contents[containerindex]["quantity"];
      scriptablename = loot::getscriptablefromlootid(containerlootid);
      spawnoptions = namespace_9d8e359c3b1041e5::function_39104c6ed6c82786(container.origin, container.angles);
      namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc(scriptablename, containerquantity, spawnoptions);
    } else {
      player hud_message::showerrormessage(%"mp/balloon_extract_deny_no_room");
      return;
    }
  }

  if(isDefined(container.var_444df56487288e2a)) {
    [lootid, var_5e5e85156948df48] = [[container.var_444df56487288e2a]](container, player, lootid, quantity, undefined, undefined, containerindex);

    if(var_5e5e85156948df48) {
      noextract = var_5e5e85156948df48;
    }
  }

  container.playercontents[player.guid].contents[containerindex]["quantity"] = quantity;
  container.playercontents[player.guid].contents[containerindex]["lootID"] = lootid;

  if(noextract) {
    container.playercontents[player.guid].contents[containerindex]["noExtract"] = 1;
    return;
  }

  container.playercontents[player.guid].contents[containerindex]["noExtract"] = undefined;
}

function function_e1575793b130643f(itemtype, itemindex, noextract, dropall) {
  [items, lastvalidindex] = loot_mp::function_bd786d01398cca27(self.var_50f741a14f09a6.playercontents[self.guid].contents, self, self.var_50f741a14f09a6);
  self.var_50f741a14f09a6.playercontents[self.guid].contents = items;
  containersize = function_f40f1b8493967f01(self.var_50f741a14f09a6);

  for(i = lastvalidindex + 1; i < containersize; i++) {
    self.var_50f741a14f09a6.playercontents[self.guid].contents[i] = undefined;
  }

  container = self.var_50f741a14f09a6.playercontents[self.guid];
  weaponslotid = loot_mp::function_6d3e17fbc5d75dde("loot_container_weapon");

  if(weaponslotid && itemtype == 1) {
    hud_message::showerrormessage(%"mp/balloon_extract_deny_no_room");
    return;
  }

  [lootid, quantity, weaponobj] = function_f58dedc518edc462(itemtype, itemindex, dropall);

  if(!isDefined(lootid) || namespace_947907a9df1b18c7::function_49d1738f4bc74472(lootid)) {
    return;
  }

  if(lootid == 0 || quantity == 0 && !isDefined(weaponobj)) {
    return;
  }

  if(itemtype == 1 && isDefined(weaponobj)) {
    if(weapon::function_cc65a5476a9be92c(weaponobj)) {
      return;
    }

    metadata = undefined;

    if(namespace_947907a9df1b18c7::function_926a8f8643d34690()) {
      metadata = namespace_947907a9df1b18c7::function_6a05cf5689058e1f(self, itemindex);
    }

    altcount = undefined;

    if(weaponobj.hasalternate) {
      altweapon = weaponobj getaltweapon();

      if(isDefined(altweapon)) {
        altcount = self getweaponammoclip(altweapon);
      }
    }

    lefthandcount = undefined;

    if(weapon::isakimbo(weaponobj)) {
      lefthandcount = self getweaponammoclip(weaponobj, "left");
    }

    loot_mp::function_3d4987dd14eeffe0(self, self.var_50f741a14f09a6.playercontents[self.guid], weaponobj, lootid, itemtype, itemindex, quantity, metadata, noextract, altcount, lefthandcount);
    return;
  }

  containerindex = container.contents.size;
  canstack = undefined;
  droppedquantity = quantity;

  foreach(index, item in container.contents) {
    if(!(isDefined(item) && isDefined(item["quantity"]) && isDefined(item["lootID"]))) {
      continue;
    }

    totalquantity = quantity + item["quantity"];

    if(item["lootID"] == 8395 && lootid == item["lootID"] && totalquantity < 4095) {
      containerindex = index;
      quantity = totalquantity;
      canstack = 1;
      break;
    }

    scriptablename = loot::getscriptablefromlootid(lootid);
    maxcount = level.br_pickups.var_3444316dc55e4b0a[scriptablename];

    if(!isDefined(maxcount) || maxcount == 0) {
      maxcount = level.br_pickups.maxcounts[scriptablename];
    }

    if(!isDefined(maxcount) || maxcount == 0) {
      continue;
    }

    if(item["lootID"] == lootid && totalquantity <= maxcount && totalquantity < 4095) {
      containerindex = index;
      quantity = totalquantity;
      canstack = 1;
      break;
    }
  }

  if(containerindex >= containersize && itemtype != 1 && !canstack) {
    hud_message::showerrormessage(%"mp/balloon_extract_deny_no_room");
    return;
  }

  if(isDefined(self.var_50f741a14f09a6.var_444df56487288e2a)) {
    [lootid, var_5e5e85156948df48] = [[self.var_50f741a14f09a6.var_444df56487288e2a]](self.var_50f741a14f09a6, self, lootid, quantity, itemtype, itemindex, containerindex);

    if(var_5e5e85156948df48) {
      noextract = var_5e5e85156948df48;
    }
  }

  if(br_pickups::function_c1a47b070ee27c93(lootid)) {
    thread br_pickups::function_d313d44012131916(self, itemtype, undefined, 1, droppedquantity);
  } else if(dropall && !br_pickups::function_9839731fa9d707c0(lootid)) {
    thread br_pickups::quickdropall(itemtype, itemindex, 1);
  } else {
    thread br_pickups::quickdropitem(itemtype, itemindex, 1);
  }

  self.var_50f741a14f09a6.playercontents[self.guid].contents[containerindex]["quantity"] = quantity;
  self.var_50f741a14f09a6.playercontents[self.guid].contents[containerindex]["lootID"] = lootid;

  if(noextract) {
    self.var_50f741a14f09a6.playercontents[self.guid].contents[containerindex]["noExtract"] = 1;
  } else {
    self.var_50f741a14f09a6.playercontents[self.guid].contents[containerindex]["noExtract"] = undefined;
  }

  function_21eafe9722001305(self, self.var_50f741a14f09a6);
  scriptablename = loot::getscriptablefromlootid(lootid);

  if(br_pickups::function_fe0521864025d97e(scriptablename)) {
    br_pickups::function_58fb35e7414b9c05(undefined, undefined, scriptablename, itemindex);
  }
}

function function_21eafe9722001305(opener, container) {
  [items, lastvalidindex] = loot_mp::function_bd786d01398cca27(container.playercontents[opener.guid].contents, opener, container);
  container.playercontents[opener.guid].contents = items;
  containersize = function_f40f1b8493967f01(container);

  if(items.size > containersize) {
    println("<dev string:x24>" + items.size + "<dev string:x58>" + containersize + "<dev string:x71>");
  }

  for(itemindex = 0; itemindex < containersize; itemindex++) {
    loot_mp::function_8632ef63c71b6048(opener, itemindex);
  }

  for(itemindex = 0; itemindex < containersize; itemindex++) {
    if(itemindex <= lastvalidindex) {
      loot_mp::function_7875275a0511dfeb(opener, container.playercontents[opener.guid], itemindex, items[itemindex]["lootID"], items[itemindex]["quantity"], items[itemindex]["ref"]);
    }
  }
}

function function_4a93ddb93467f187(scriptablename) {
  containertype = 1;

  switch (scriptablename) {
    case #"hash_8387e0bfe22abc5d":
    case #"hash_f1db14019ca6a516":
      containertype = 15;
      break;
    case #"hash_884fc5db10bac9b3":
      containertype = 13;
      break;
    default:
      break;
  }

  return containertype;
}

function function_f40f1b8493967f01(container) {
  containertype = container.containertype;
  hasweaponslot = !container.noweaponslot ? 1 : 0;

  switch (containertype) {
    case 15:
      return (getdvarint(@ "hash_823c57ec4dac4069", 4) - hasweaponslot);
    case 13:
      return (getdvarint(@ "hash_780b498909ad7b76", 4) - hasweaponslot);
    default:
      return 55;
  }
}

function function_f58dedc518edc462(itemtype, itemindex, dropall) {
  switch (itemtype) {
    case 10:
      lootid = common_inventory::inventory_getlootidatbackpackindex(itemindex);

      if(!isDefined(lootid)) {
        return [0, 0];
      }

      scriptablename = loot::getscriptablefromlootid(lootid);
      quantity = 1;

      if(dropall || br_pickups::function_bcc6dc9b2b7365e0(lootid)) {
        quantity = common_inventory::inventory_getquantityatbackpackindex(itemindex);
      } else if(isDefined(scriptablename) && br_public::isammo(scriptablename)) {
        quantity = int(min(common_inventory::inventory_getquantityatbackpackindex(itemindex), level.br_pickups.counts[scriptablename]));
      } else {
        quantity = 1;
      }

      return [lootid, quantity];
    case 0:
    case 1:
    case 2:
    case 3:
    case 4:
    case 6:
    case 7:
      return namespace_b89e5a196c93a093::function_7efe1c7f7b48fea7(itemtype, itemindex, 1, 1, !istrue(dropall));
    default:
      assertmsg("<dev string:x73>" + itemtype);
      return;
  }
}

function function_e388824327a192fb(player) {
  if(!loot_mp::iscontaineropen(player)) {
    return 0;
  }

  if(!isDefined(player.var_50f741a14f09a6)) {
    return 0;
  }

  if(!isDefined(player.var_50f741a14f09a6.containertype)) {
    return 0;
  }

  containertype = player.var_50f741a14f09a6.containertype;

  switch (containertype) {
    case 13:
    case 15:
      return 1;
    default:
      return 0;
  }
}

function function_7d765df3b451de6a(player, container) {
  if(!function_e388824327a192fb(player)) {
    return false;
  }

  if(player.var_50f741a14f09a6.containertype != container.containertype) {
    return false;
  }

  if(!isDefined(container.playeropen[player.guid])) {
    return false;
  }

  return true;
}

function function_b241e22ad86550a1(player) {
  if(!loot_mp::iscontaineropen(player)) {
    return 0;
  }

  if(!isDefined(player.var_50f741a14f09a6)) {
    return 0;
  }

  if(!isDefined(player.var_50f741a14f09a6.containertype)) {
    return 0;
  }

  containertype = player.var_50f741a14f09a6.containertype;

  switch (containertype) {
    case 15:
      return getdvarint(@ "hash_6ee9465e13d271e5", 0);
    case 13:
      return getdvarint(@ "hash_1d7f857b2cd9dba2", 0);
    default:
      return 0;
  }
}

function function_1cf7382eb22db968(contents) {
  contentsarray = [];

  foreach(key, item in contents) {
    contentsarray[key] = spawnStruct();
    contentsarray[key].lootid = item["lootID"];
    contentsarray[key].quantity = item["quantity"];
    contentsarray[key].index = item["index"];

    if(isDefined(item["noExtract"])) {
      contentsarray[key].noextract = item["noExtract"];
    }
  }

  return contentsarray;
}