/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\br_perkpacks.gsc
*************************************************/

#using scripts\mp\loot\common_inventory.gsc;
#using script_3c9b67071a28b0ed;
#using scripts\mp\class;
#using scripts\mp\flags;
#using scripts\mp\hud_util;
#using scripts\mp\loot\common_item;
#using scripts\mp\perks\perks;
#using scripts\mp\utility\connect_event_aggregator;
#using scripts\mp\utility\disconnect_event_aggregator;
#using scripts\mp\utility\loot;
#using scripts\mp\utility\perk;
#using scripts\mp\utility\player;

#namespace br_perkpacks;

function function_11f314147ba649b5() {
  connect_event_aggregator::registeronconnectcallback(&onplayerconnect);
  disconnect_event_aggregator::registerondisconnecteventcallback(&onplayerdisconnect);
  function_1b51b4d8a088b488();
  level.var_13ae011cc0799458 = getdvarint(@ "hash_d676c30878594b5b", 1);
  level.var_66a4df12ef1a8c25 = &function_66a4df12ef1a8c25;
}

function function_43c57123ed24d409() {
  if(isbrgamemode()) {
    return (getdvarint(@ "br_perk_package_enabled", 1) > 0);
  }

  return 0;
}

function function_cdd20dc4a098f17() {
  return function_43c57123ed24d409() && getdvarint(@ "br_perk_package_dropping_enabled", 1);
}

function function_9636ab4181562460() {
  function_9477f4690296f31();
}

function function_66a4df12ef1a8c25(var_d2aa8eeadda7d8e9) {
  if(!level.var_13ae011cc0799458 || !isDefined(level.perkbundles)) {
    return true;
  }

  if(!isDefined(level.perkbundles[var_d2aa8eeadda7d8e9])) {
    return false;
  }

  return !level.perkbundles[var_d2aa8eeadda7d8e9].brdisabled;
}

function private function_1b51b4d8a088b488() {
  if(!isDefined(level.var_1fb5cc0c2fa6e2d8)) {
    level.var_1fb5cc0c2fa6e2d8 = [];
  }

  bundlename = getDvar(@ "hash_23b1b8f92f4a2d96", "perkpackagelist_wz");
  scriptbundle = getscriptbundle(hashcat(%"perkpackagelist:", bundlename));

  if(isDefined(scriptbundle)) {
    foreach(packagestruct in scriptbundle.packages) {
      packageref = packagestruct.package;

      if(isDefined(packageref)) {
        packagebundle = getscriptbundle(hashcat(%"perkpackage:", packageref));

        if(isDefined(packagebundle)) {
          if(isvalidperk(packagebundle.perks.baseperk1)) {
            level.var_1fb5cc0c2fa6e2d8[packageref]["perk" + 1] = packagebundle.perks.baseperk1;
          }

          if(isvalidperk(packagebundle.perks.baseperk2)) {
            level.var_1fb5cc0c2fa6e2d8[packageref]["perk" + 2] = packagebundle.perks.baseperk2;
          }

          if(isvalidperk(packagebundle.perks.bonusperk)) {
            level.var_1fb5cc0c2fa6e2d8[packageref]["perk" + 3] = packagebundle.perks.bonusperk;
          }

          if(isvalidperk(packagebundle.perks.ultimateperk)) {
            level.var_1fb5cc0c2fa6e2d8[packageref]["perk" + 4] = packagebundle.perks.ultimateperk;
          }
        }
      }
    }
  }
}

function function_f52cc8dddb3769c5() {
  return function_3047b58b80729e2f(function_6e89cf28e8010430());
}

function function_3047b58b80729e2f(perks) {
  if(perks.size > 0) {
    foreach(perk in perks) {
      if(isvalidperk(perk)) {
        return true;
      }
    }
  }

  return false;
}

function function_6e89cf28e8010430() {
  if(isDefined(self.var_24633d8241ca5c23) && isDefined(self.var_24633d8241ca5c23.perks) && self.var_24633d8241ca5c23.perks.size > 0) {
    return self.var_24633d8241ca5c23.perks;
  }

  return getloadoutperks();
}

function getloadoutperks() {
  if(!isDefined(self.pers)) {
    return;
  }

  perks = [];

  if(isDefined(self.loadoutperks)) {
    foreach(perk in self.loadoutperks) {
      slot = perks::getperkslot(perk);

      if(isDefined(slot)) {
        perks[perks.size] = perk;
      }
    }
  }

  return perks;
}

function private function_bbd1f6a6f748bb0c(backpackindex) {
  lootname = undefined;
  lootid = common_inventory::inventory_getlootidatbackpackindex(backpackindex);

  if(isDefined(lootid)) {
    lootname = loot::getscriptablefromlootid(lootid);

    if(!isDefined(lootname)) {
      lootname = loot::function_f54ecb89dfab8e8c(lootid);
    }

    if(function_e96bd96c3a428bb8(lootname)) {
      perkstruct = function_5c326b2975c5f49b(backpackindex);

      if(isDefined(perkstruct) && isDefined(perkstruct.perks)) {
        return [lootname, perkstruct.perks];
      }

      return;
    }

    perks = function_956a00060715cb3a(lootname);

    if(perks.size > 0) {
      return [lootname, perks];
    }
  }
}

function private function_7f729d536724f4f(scriptent) {
  entname = scriptent.scriptablename;
  perkarr = undefined;

  if(isDefined(scriptent.perks)) {
    perkarr = scriptent.perks;
  } else if(isDefined(scriptent.instance) && isDefined(scriptent.instance.perks)) {
    perkarr = scriptent.instance.perks;
  } else if(isDefined(entname)) {
    perks = function_956a00060715cb3a(entname);

    if(perks.size > 0) {
      perkarr = perks;
    }
  }

  return [entname, perkarr];
}

function private function_396a41763fd8610b() {
  return [self.var_24633d8241ca5c23.var_3cb7bc08e98113e2, self.var_24633d8241ca5c23.perks];
}

function private isvalidperk(perk) {
  return perk && perk != "none" && perk != "specialty_null";
}

function function_956a00060715cb3a(lootref) {
  if(isDefined(lootref) && isDefined(level.br_pickups) && isDefined(level.br_pickups.var_bc722094bd45cfd2[lootref])) {
    externalref = level.br_pickups.var_bc722094bd45cfd2[lootref];

    if(isDefined(externalref) && isDefined(level.var_1fb5cc0c2fa6e2d8[externalref]) && isDefined(level.var_1fb5cc0c2fa6e2d8[externalref])) {
      perks = [];

      for(i = 1; i <= 4; i++) {
        key = "perk" + i;

        if(isDefined(level.var_1fb5cc0c2fa6e2d8[externalref][key])) {
          perks[key] = level.var_1fb5cc0c2fa6e2d8[externalref][key];
        }
      }

      return perks;
    }
  }
}

function private giveperk(perk) {
  var_d561c51adcd2c614 = isvalidperk(perk) && !isDefined(self.perks[perk]);

  if(var_d561c51adcd2c614 && perkisrestricted(perk)) {
    return;
  }

  if(var_d561c51adcd2c614) {
    class::loadout_giveperk(perk);
  }

  slot = perks::getperkslot(perk);

  if(isDefined(slot)) {
    var_c9af326916e11f87 = ["loadoutPerks", "loadoutStandardPerks"];

    foreach(perskey in var_c9af326916e11f87) {
      if(isDefined(self.pers[perskey]) && !arraycontains(self.pers[perskey], perk)) {
        self.pers[perskey][self.pers[perskey].size] = perk;
      }
    }
  }
}

function private removeperk(perk) {
  if(isvalidperk(perk) && isDefined(self.perks[perk])) {
    if(isDefined(self.loadoutperks) && arraycontains(self.loadoutperks, perk)) {
      class::loadout_removeperk(perk);
    } else {
      perk::removeperk(perk);
    }

    if(!isDefined(self.perks[perk])) {
      if(isDefined(self.pers)) {
        foreach(perskey in ["loadoutPerks", "loadoutStandardPerks"]) {
          if(isDefined(self.pers[perskey]) && arraycontains(self.pers[perskey], perk)) {
            self.pers[perskey] = arrayremove(self.pers[perskey], perk);
          }
        }
      }
    }
  }
}

function function_1989761c60695d17(player) {
  return function_4369e50a95cc3940(player function_6e89cf28e8010430());
}

function function_4369e50a95cc3940(perks) {
  if(!function_3047b58b80729e2f(perks)) {
    return;
  }

  foreach(packref, perkpack in level.var_1fb5cc0c2fa6e2d8) {
    matchingpack = 1;

    if(perkpack.size > 0) {
      for(i = 0; i + 1 <= 4; i++) {
        packperk = "none";
        currentperk = "none";
        key = "perk" + i + 1;

        if(isvalidperk(perkpack[key])) {
          packperk = perkpack[key];
        } else if(i < perkpack.size && isvalidperk(perkpack[i])) {
          packperk = perkpack[i];
        }

        if(isvalidperk(perks[key])) {
          currentperk = perks[key];
        } else if(i < perks.size && isvalidperk(perks[i])) {
          currentperk = perks[i];
        }

        if(packperk != currentperk) {
          matchingpack = 0;
          break;
        }
      }
    } else {
      matchingpack = 0;
    }

    if(matchingpack) {
      var_7237854e3be197ca = function_5f9f617c656b5d34(packref);

      if(isDefined(var_7237854e3be197ca)) {
        return var_7237854e3be197ca;
      }
    }
  }

  return "brloot_perkpack_custom";
}

function function_b8607e1395b295a(perks, isspecialistbonus) {
  if(!isDefined(self.var_24633d8241ca5c23)) {
    self.var_24633d8241ca5c23 = spawnStruct();
  }

  if(!isDefined(self.var_24633d8241ca5c23.perks)) {
    self.var_24633d8241ca5c23.perks = [];
  } else {
    function_c4d49e61f2741723();
  }

  if(perks.size > 0) {
    var_93fafcc749c222a4 = function_4369e50a95cc3940(perks);
    self.var_24633d8241ca5c23.var_3cb7bc08e98113e2 = var_93fafcc749c222a4;

    for(i = 0; i + 1 <= 4; i++) {
      key = "perk" + i + 1;

      if(isvalidperk(perks[key])) {
        self.var_24633d8241ca5c23.perks[key] = perks[key];
        continue;
      }

      if(i < perks.size && isvalidperk(perks[i])) {
        self.var_24633d8241ca5c23.perks[key] = perks[i];
      }
    }

    function_de9d6c6a37213f43(isspecialistbonus);
    function_8d4aa4343657c235();

    function_83fa37eb26cd032d();

    return;
  }

  function_9477f4690296f31();
}

function function_9477f4690296f31() {
  function_c4d49e61f2741723();

  if(!isDefined(self.var_24633d8241ca5c23)) {
    self.var_24633d8241ca5c23 = spawnStruct();
  }

  if(!isDefined(self.var_24633d8241ca5c23.perks)) {
    self.var_24633d8241ca5c23.perks = [];
  }

  self.var_24633d8241ca5c23.var_3cb7bc08e98113e2 = undefined;

  for(i = 1; i <= 4; i++) {
    self.var_24633d8241ca5c23.perks["perk" + i] = undefined;
  }

  function_8d4aa4343657c235();

  function_83fa37eb26cd032d();
}

function function_8d4aa4343657c235() {
  perksarray = arraycopy(function_6e89cf28e8010430());
  function_cdc669dbc8ea2101(perksarray);
  perks::function_8165040202c6ebe5(perksarray);
  perks::setomnvarsforperklist("ui_spawn_perk_", perksarray, []);
}

function private function_de9d6c6a37213f43(isspecialistbonus) {
  if(isspecialistbonus) {
    perks::addspecialistbonus();
    return;
  }

  if(!(isDefined(self.var_24633d8241ca5c23) && isDefined(self.var_24633d8241ca5c23.perks))) {
    return;
  }

  for(i = 1; i <= 4; i++) {
    if(isDefined(self.var_24633d8241ca5c23.perks["perk" + i])) {
      perk = self.var_24633d8241ca5c23.perks["perk" + i];

      if(isvalidperk(perk) && !isDefined(self.perks[perk])) {
        giveperk(perk);
      }
    }
  }
}

function private function_c4d49e61f2741723() {
  if(isDefined(self.perks["specialty_specialist_bonus"])) {
    perks::removespecialistbonus();
  }

  if(!(isDefined(self.var_24633d8241ca5c23) && isDefined(self.var_24633d8241ca5c23.perks))) {
    return;
  }

  foreach(perk in self.var_24633d8241ca5c23.perks) {
    removeperk(perk);
  }

  self.var_24633d8241ca5c23.perks = [];
}

function function_5f9f617c656b5d34(ref) {
  if(isDefined(level.br_pickups.var_5515c706eaccd3[ref])) {
    return level.br_pickups.var_5515c706eaccd3[ref];
  }
}

function function_3a6825469c3df4a3() {
  return getdvarint(@ "br_perk_package_inventory_items_enabled", 1);
}

function function_d9e5280cbe50ff06(scriptent, var_aae9f097a53d9da7, bautouse, backpackindex, backpackequip) {
  lootname = undefined;
  perks = undefined;

  if(isDefined(backpackindex)) {
    if(bautouse && (!isDefined(backpackequip) || backpackequip == 0)) {
      [lootname, perks] = function_7f729d536724f4f(scriptent);
    } else {
      [lootname, perks] = function_bbd1f6a6f748bb0c(backpackindex);
    }
  } else if(isDefined(scriptent)) {
    [lootname, perks] = function_7f729d536724f4f(scriptent);
  }

  if(isDefined(scriptent)) {
    if(var_aae9f097a53d9da7) {
      overridedroporigin = undefined;

      if(isDefined(scriptent.origin)) {
        overridedroporigin = scriptent.origin;
      } else if(isDefined(scriptent.instance) && isDefined(scriptent.instance.origin)) {
        overridedroporigin = scriptent.instance.origin;
      }

      dropstruct = pickups::function_f71dd588dc4f6288();
      function_874a3e1a75bd89a6(undefined, undefined, undefined, overridedroporigin);
    } else if(isDefined(self.var_24633d8241ca5c23.var_3cb7bc08e98113e2)) {
      if(function_e96bd96c3a428bb8(self.var_24633d8241ca5c23.var_3cb7bc08e98113e2)) {
        function_62b6609bf67a7ad7(backpackindex, function_6e89cf28e8010430());
      }
    }
  }

  isspecialistbonus = lootname == "brloot_perkpack_specialist_jup";
  function_b8607e1395b295a(perks, isspecialistbonus);
  return true;
}

function function_874a3e1a75bd89a6(origin, angles, backpackindex, droporiginoverride) {
  assert(isDefined(self), "<dev string:x24>");
  scriptablename = undefined;
  item = undefined;

  if(function_cdd20dc4a098f17()) {
    if(!isDefined(backpackindex)) {
      scriptablename = function_1989761c60695d17(self);
    } else {
      lootid = common_inventory::inventory_getlootidatbackpackindex(backpackindex);
      scriptablename = loot::function_f54ecb89dfab8e8c(lootid);
    }

    if(isDefined(scriptablename)) {
      spawnoptions = common_item::function_65c7b093a7001815(self.origin, self.angles);
      perkset = undefined;

      if(function_e96bd96c3a428bb8(scriptablename)) {
        if(isDefined(backpackindex)) {
          perkdata = function_5c326b2975c5f49b(backpackindex);

          if(isDefined(perkdata)) {
            perkset = perkdata.perks;
          }

          function_23d779bf689b8a89(backpackindex);
        } else if(self.var_24633d8241ca5c23.perks.size > 0) {
          perkset = self.var_24633d8241ca5c23.perks;
        } else {
          perkset = getloadoutperks();
        }

        spawnoptions.payload = [#"customperkpackage"];

        if(isDefined(perkset)) {
          foreach(perk in perkset) {
            perkid = level.var_fadc1b38f6006441[perk];
            assert(isDefined(perkid), "<dev string:x4a>" + perk + "<dev string:x57>");

            if(isDefined(perkid)) {
              spawnoptions.payload[spawnoptions.payload.size] = perkid + 1;
            }
          }
        }
      }

      common_item::items_spawnnewitemfromscriptable(scriptablename, self.origin, self.angles, undefined, undefined, spawnoptions.payload);

      if(isDefined(item) && isDefined(perkset)) {
        item.perks = arraycopy(perkset);
      }
    }
  }

  if(!isDefined(backpackindex)) {
    function_9477f4690296f31();
  }

  return item;
}

function onplayerconnect() {
  function_9636ab4181562460();
  thread function_b8c53ddf3dec0666();

  if(getdvarint(@ "hash_157ce918a8602734", 0) == 1) {
    thread function_a86fbcae26f2f766();
  }
}

function onplayerdisconnect(player) {
  if(!isbot(player)) {
    player function_e0f0230ab16dedf7();
  }
}

function onplayerkilled(attacker, victim) {
  if(isbot(victim)) {
    return;
  }

  if(!flags::gameflag("prematch_done")) {
    return;
  }

  victim function_9477f4690296f31();
}

function function_f05e2b1cd574f56a() {
  self.var_24633d8241ca5c23 = undefined;
}

function function_61d9db25c63ec377() {
  self.var_c39f0af8e3ad1702 = undefined;
}

function function_84153bd067382799() {
  if(!isDefined(self.var_958fd4b0e1d59568)) {
    return;
  }

  if(self.var_958fd4b0e1d59568.size > 0) {
    foreach(elem in self.var_958fd4b0e1d59568) {
      if(isDefined(elem.parent)) {
        elem.parent hud_util::removechild(elem);
      }
    }
  }

  self.var_958fd4b0e1d59568 = undefined;
  self.var_c08dc700a855ef66 = undefined;
}

function function_e0f0230ab16dedf7() {
  function_f05e2b1cd574f56a();
  function_61d9db25c63ec377();
  function_fc44f7ff045237a2();
  function_84153bd067382799();
}

function function_e96bd96c3a428bb8(ref) {
  if(!isDefined(ref)) {
    return false;
  }

  return ref == "brloot_perkpack_custom";
}

function function_85f1b1e637ab489f(lootid) {
  scriptablename = loot::getscriptablefromlootid(lootid);
  return function_e96bd96c3a428bb8(scriptablename);
}

function function_d59a5b0983fff76b(lootref) {
  if(function_e96bd96c3a428bb8(lootref)) {
    return true;
  }

  if(isDefined(lootref) && isDefined(level.br_pickups) && isDefined(level.br_pickups.var_bc722094bd45cfd2[lootref])) {
    externalref = level.br_pickups.var_bc722094bd45cfd2[lootref];
    return (isDefined(externalref) && isDefined(level.var_1fb5cc0c2fa6e2d8[externalref]) && isDefined(level.var_1fb5cc0c2fa6e2d8[externalref]));
  }

  return false;
}

function function_1c1e64d89a28c070(lootid) {
  scriptablename = loot::getscriptablefromlootid(lootid);
  return function_d59a5b0983fff76b(scriptablename);
}

function function_b8c53ddf3dec0666() {
  level endon(#"game_ended");
  self endon(#"disconnect");

  while(true) {
    self waittill(#"giveloadout");

    if(!level.br_prematchffa || flags::gameflagexists("prematch_done") && flags::gameflag("prematch_done")) {
      if(!isDefined(self.perks["specialty_specialist_bonus"])) {
        if(player::isreallyalive(self) && function_f52cc8dddb3769c5()) {
          perks = getloadoutperks();
          function_b8607e1395b295a(perks);
        } else {
          function_9477f4690296f31();
        }
      }

      thread function_83fa37eb26cd032d();
    }

    waitframe();
  }
}

function function_dec1f5b8973708a9(backpackindex, itement) {
  perkdata = function_5c326b2975c5f49b(backpackindex);
  itement.perks = perkdata.perks;
  function_23d779bf689b8a89(backpackindex);
}

function function_564bc0f74d98e10(backpackindex, itement) {
  if(!isDefined(itement.perks)) {
    return;
  }

  function_62b6609bf67a7ad7(backpackindex, itement.perks);
}

function function_234be6c92a754af9(var_c36d67c827be7698, var_58915b9c0f14e794) {
  if(var_c36d67c827be7698.scriptablename != "brloot_perkpack_custom") {
    return;
  }

  if(!isDefined(var_58915b9c0f14e794) || var_58915b9c0f14e794.size <= 0) {
    [lootref, perks] = function_396a41763fd8610b();

    if(perks.size > 0) {
      var_c36d67c827be7698.perks = perks;
    } else {
      var_c36d67c827be7698.perks = getloadoutperks();
    }

    return;
  }

  var_c36d67c827be7698.perks = var_58915b9c0f14e794;
}

function function_5c326b2975c5f49b(backpackindex) {
  if(!(isDefined(self.var_b0b6e06db97e4775) && isDefined(backpackindex))) {
    return;
  }

  for(i = 0; i < self.var_b0b6e06db97e4775.size; i++) {
    if(self.var_b0b6e06db97e4775[i].index == backpackindex) {
      return self.var_b0b6e06db97e4775[i];
    }
  }
}

function function_62b6609bf67a7ad7(index, perks) {
  if(isDefined(function_5c326b2975c5f49b(index))) {
    function_23d779bf689b8a89(index);
  }

  if(!isDefined(self.var_b0b6e06db97e4775)) {
    self.var_b0b6e06db97e4775 = [];
  }

  perklist = [];
  perkarr = perks;

  if((!isDefined(perkarr) || perkarr.size <= 0) && function_f52cc8dddb3769c5()) {
    perkarr = getloadoutperks();
  }

  if(perkarr.size > 0) {
    for(i = 0; i + 1 <= 4; i++) {
      key = "perk" + i + 1;

      if(isDefined(perkarr[key])) {
        perklist[key] = perkarr[key];
        continue;
      }

      if(i < perkarr.size) {
        perklist[key] = perkarr[i];
      }
    }
  }

  if(perklist.size > 0) {
    arrindex = self.var_b0b6e06db97e4775.size;
    self.var_b0b6e06db97e4775[arrindex] = spawnStruct();
    self.var_b0b6e06db97e4775[arrindex].index = index;
    self.var_b0b6e06db97e4775[arrindex].perks = perklist;
  }
}

function function_23d779bf689b8a89(backpackindex) {
  if(!(isDefined(self.var_b0b6e06db97e4775) && isDefined(backpackindex))) {
    return;
  }

  removeitems = [];

  for(i = 0; i < self.var_b0b6e06db97e4775.size; i++) {
    if(self.var_b0b6e06db97e4775[i].index == backpackindex) {
      removeitems[removeitems.size] = self.var_b0b6e06db97e4775[i];
    }
  }

  if(removeitems.size > 0) {
    foreach(item in removeitems) {
      self.var_b0b6e06db97e4775 = arrayremove(self.var_b0b6e06db97e4775, item);
    }
  }
}

function function_fc44f7ff045237a2() {
  if(!isDefined(self.var_b0b6e06db97e4775)) {
    return;
  }

  self.var_b0b6e06db97e4775 = undefined;
}

function function_a86fbcae26f2f766() {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(isbot(self) || getdvarint(@ "hash_157ce918a8602734", 0) != 1) {
    return;
  }

  xoffset = 5;
  yoffset = -80;
  yoffsetincrement = 10;
  var_f1aa20864c57f70e = hud_util::createfontstring("<dev string:x6e>", 1);
  var_f1aa20864c57f70e hud_util::setpoint("<dev string:x76>", "<dev string:x76>", xoffset, yoffset);
  self.var_958fd4b0e1d59568["<dev string:x7b>"] = var_f1aa20864c57f70e;

  for(i = 1; i <= 4; i++) {
    var_34bfa480c4f8462 = hud_util::createfontstring("<dev string:x6e>", 1);
    var_34bfa480c4f8462 hud_util::setpoint("<dev string:x76>", "<dev string:x76>", xoffset, yoffset + yoffsetincrement * (i - 1 + 1));
    self.var_958fd4b0e1d59568["<dev string:x88>" + i] = var_34bfa480c4f8462;
  }

  self.var_c08dc700a855ef66 = 1;
  function_83fa37eb26cd032d();
}

function function_83fa37eb26cd032d() {
  if(!isPlayer(self) || isbot(self)) {
    return;
  }

  if(!function_43c57123ed24d409() || getdvarint(@ "hash_157ce918a8602734", 0) != 1) {
    return;
  }

  if(!isDefined(self.pers["<dev string:x8d>"])) {
    return;
  }

  if(!flags::gameflag("<dev string:x93>")) {
    return;
  }

  if(!self.var_c08dc700a855ef66) {
    function_a86fbcae26f2f766();
  }

  [lootref, perks] = function_396a41763fd8610b();
  var_3588b684abcc38d4 = 0;

  if(isDefined(lootref)) {
    self.var_958fd4b0e1d59568["<dev string:x7b>"] setdevtext("<dev string:xa1>" + lootref);
  } else {
    self.var_958fd4b0e1d59568["<dev string:x7b>"] setdevtext("<dev string:xad>");
  }

  for(i = 1; i <= 4; i++) {
    perkname = "<dev string:xba>";

    if(isDefined(perks["<dev string:x88>" + i])) {
      perkname = perks["<dev string:x88>" + i];
    }

    self.var_958fd4b0e1d59568["<dev string:x88>" + i] setdevtext("<dev string:xbb>" + i + "<dev string:xc1>" + perkname);
  }
}

# /