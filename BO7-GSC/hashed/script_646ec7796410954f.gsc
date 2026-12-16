/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_646ec7796410954f.gsc
**********************************************/

#using script_173ce52127e2f80d;
#using script_4ca4a30b15eb95bb;
#using script_762e73cd6088bff;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\class;
#using scripts\mp\loot\common_item;

#namespace namespace_e23161b62724bb79;

function autoexec init() {
  if(common_item::items_isenabled() && isbrgamemode() && level.gametype != "bongo") {
    level.var_d290474db0c22fc4 = &function_ba9249686f2f5239;
  }
}

function function_ba9249686f2f5239() {
  common_item::function_4b30c091d3b04a25("perk");
  common_item::function_84174b793b5fe9a7("perk", #"use", &function_64940c9cf32e23d);
  common_item::function_84174b793b5fe9a7("perk", #"hash_7e229a719d57bfe1", &function_c2243f35e77648b2);
  common_item::function_84174b793b5fe9a7("perk", #"hash_9e49dfaa7c147654", &function_b61432f518934c0f);
  callback::add(#"player_death", &onplayerdeath);
  thread function_5a5ce83a5fc1c82c();
  utility::registersharedfunc(#"perk", #"hash_5d3a73dd61783fb1", &function_ee59ed919082db65);
  utility::registersharedfunc(#"perk", #"hash_497188f48811df36", &function_7f245ad6b70c39c9);
  utility::registersharedfunc(#"perk", #"hash_74e8b5fc11eb5789", &function_b6eab3b11516131e);
  utility::registersharedfunc(#"perk", #"hash_1a4664060aa77a25", &function_b8758c441bf9859e);
  utility::registersharedfunc(#"perk", #"hash_8a48ff3859f080ec", &function_ec503f4c3a80f26b);
  utility::registersharedfunc(#"perk", #"hash_ff6f8c52b04ef8c2", &function_173a7a25c20d9891);
  utility::registersharedfunc(#"perk", #"hash_33213c147fc82a20", &function_6a22240a701a68d3);
  utility::registersharedfunc(#"perk", #"hash_2a5ab737103ff341", &function_8453bf6d1d43d60a);
  utility::registersharedfunc(#"perk", #"hash_f15a1c0958b41b8b", &function_70a5afcd0e05c214);
  level callback::add(#"register_perk", &function_61cc3dc03e4c0b75);
  level callback::add("lootcache_looted", &function_971fe331e52e42bd);

  br_dev::registerhandlecommand(&handledevcommand);
}

function function_c2243f35e77648b2(itembundle, item, autouse, allowswap) {
  return false;
}

function function_64940c9cf32e23d(itembundle, item, autouse, var_981c264073bf1154) {
  if(function_b61432f518934c0f(itembundle, item, undefined, undefined)) {
    if(isDefined(itembundle.subtype)) {
      switch (itembundle.subtype) {
        case #"hash_2bee0bf604b15c84":
          function_b6eab3b11516131e(itembundle.ref);
          break;
        case #"hash_6c4c3516ab5ce943":
          function_ec3ad05aae1b3c22(item);
          return (isDefined(item.count) ? item.count - 1 : 0);
      }
    }

    perk::giveperk(itembundle.ref);

    if(itembundle.subtype == "field_guide") {
      if(!isDefined(self.var_6a9beffd53fe9b87)) {
        self.var_6a9beffd53fe9b87 = [];
      }

      self.var_6a9beffd53fe9b87[self.var_6a9beffd53fe9b87.size] = itembundle.ref;
    } else {
      if(!isDefined(self.var_af6bc38331c414d)) {
        self.var_af6bc38331c414d = [];
      }

      self.var_af6bc38331c414d[self.var_af6bc38331c414d.size] = itembundle.ref;
    }

    function_173a7a25c20d9891();
    return (isDefined(item.count) ? item.count - 1 : 0);
  }

  return item.count;
}

function function_b61432f518934c0f(itembundle, item, autouse, allowswap) {
  switch (itembundle.subtype) {
    case #"hash_7d9b08b8097be120":
      return !isDefined(self.perks[itembundle.ref]);
    default:
      return (!hasspecialist() && (itembundle.subtype == "loadout" || !isDefined(self.perks[itembundle.ref])));
  }
}

function function_5a5ce83a5fc1c82c() {
  level endon(#"game_ended");

  while(true) {
    level waittill(#"loadout_updateplayerperks", player);

    if(isDefined(player.var_af6bc38331c414d)) {
      foreach(perk in player.var_af6bc38331c414d) {
        if(!isDefined(player.perks[perk])) {
          player perk::giveperk(perk);
        }
      }

      if(!player hasspecialist()) {
        spawnoptions = common_item::function_65c7b093a7001815(player.origin, player.angles);

        foreach(perk in player getloadoutperks()) {
          if(arraycontains(player.var_af6bc38331c414d, perk)) {
            player function_19e456ae2c6452ec(perk, spawnoptions, 0);
          }
        }
      } else if(getdvarint(@ "br_perk_package_dropping_enabled", 1)) {
        player function_ef2b67ac76d8f44a();
      }
    }

    foreach(perk in player.var_6a9beffd53fe9b87) {
      if(!isDefined(player.perks[perk])) {
        player perk::giveperk(perk);
      }
    }

    if(isDefined(player)) {
      player function_173a7a25c20d9891();
    }
  }
}

function function_ee59ed919082db65(spawnoptions) {
  if(getdvarint(@ "br_perk_package_dropping_enabled", 1)) {
    function_ef2b67ac76d8f44a(spawnoptions);
  }

  if(!(isDefined(spawnoptions) && isDefined(level.var_d846c03ec30479ec)) || !spawnoptions.isdeathevent) {
    return;
  }

  if(hasspecialist()) {
    function_ec503f4c3a80f26b();
    bundlename = utility::callsharedfunc(#"game", #"getitembundlenamefromref", level.var_d846c03ec30479ec);

    if(bundlename && getscriptbundlefieldvalue(bundlename, #"droponground") && getdvarint(@ "hash_3efd089f56708aee", 1)) {
      function_b8758c441bf9859e(spawnoptions);
    }
  }

  function_70a5afcd0e05c214();
  function_c746cd65360d1ca();
}

function function_b6eab3b11516131e(perkref) {
  if(getdvarint(@ "br_perk_package_dropping_enabled", 1)) {
    function_ef2b67ac76d8f44a();
  }

  specialistperk = perkref;

  if(isDefined(self.var_af6bc38331c414d) && isDefined(specialistperk)) {
    spawnoptions = common_item::function_65c7b093a7001815(self.origin, self.angles);
    var_af6bc38331c414d = arraycopy(self.var_af6bc38331c414d);

    foreach(perk in var_af6bc38331c414d) {
      if(perk != specialistperk) {
        function_19e456ae2c6452ec(perk, spawnoptions);
      }
    }
  }
}

function function_ec503f4c3a80f26b() {
  if(self.hasspecialist && level.var_d846c03ec30479ec) {
    if(isDefined(self.perks[level.var_d846c03ec30479ec])) {
      perk::removeperk(level.var_d846c03ec30479ec);
    }

    if(self.var_af6bc38331c414d && arraycontains(self.var_af6bc38331c414d, level.var_d846c03ec30479ec)) {
      self.var_af6bc38331c414d = arrayremove(self.var_af6bc38331c414d, level.var_d846c03ec30479ec);
    }
  }
}

function function_b8758c441bf9859e(var_3b8f1509495546fd) {
  spawnoptions = var_3b8f1509495546fd ?? common_item::function_65c7b093a7001815(self.origin, self.angles);
  spawnoptions.critical = 1;
  common_item::function_325e28c0fb65c36a(level.var_d846c03ec30479ec, 1, spawnoptions);
}

function function_e8f7de6823c055cc(perk, var_c2b9c69e1af1dcf = 1) {
  if(isDefined(perk) && isDefined(self.var_af6bc38331c414d) && arraycontains(self.var_af6bc38331c414d, perk)) {
    self.var_af6bc38331c414d = arrayremove(self.var_af6bc38331c414d, perk);

    if(var_c2b9c69e1af1dcf && isDefined(self.perks[perk])) {
      perk::removeperk(perk);
    }

    return 1;
  }
}

function function_19e456ae2c6452ec(perk, var_3b8f1509495546fd, var_c2b9c69e1af1dcf = 1) {
  if(function_e8f7de6823c055cc(perk, var_c2b9c69e1af1dcf)) {
    spawnoptions = var_3b8f1509495546fd ?? common_item::function_65c7b093a7001815(self.origin, self.angles);
    common_item::function_325e28c0fb65c36a(perk, 1, spawnoptions);
    return 1;
  }
}

function function_70a5afcd0e05c214() {
  if(self.var_af6bc38331c414d) {
    foreach(perk in self.var_af6bc38331c414d) {
      if(isDefined(self.perks[perk])) {
        perk::removeperk(perk);
      }
    }
  }

  self.var_af6bc38331c414d = undefined;
}

function function_c746cd65360d1ca() {
  if(self.var_6a9beffd53fe9b87) {
    foreach(perk in self.var_6a9beffd53fe9b87) {
      if(isDefined(self.perks[perk])) {
        perk::removeperk(perk);
      }
    }
  }

  self.var_6a9beffd53fe9b87 = undefined;
}

function onplayerdeath(data) {
  data.victim function_173a7a25c20d9891();
}

function function_ec3ad05aae1b3c22(item) {
  function_ef2b67ac76d8f44a();

  if(isDefined(item.perks)) {
    spawnoptions = common_item::function_65c7b093a7001815(self.origin, self.angles);

    foreach(perk in item.perks) {
      class::loadout_giveperk(perk);

      if(isDefined(self.var_af6bc38331c414d) && arraycontains(self.var_af6bc38331c414d, perk)) {
        function_19e456ae2c6452ec(perk, spawnoptions);
      }
    }
  }

  function_173a7a25c20d9891();
}

function function_ef2b67ac76d8f44a(var_3b8f1509495546fd) {
  self notify(#"hash_7374678177842999");
  self endon(#"hash_7374678177842999");
  self endon(#"death_or_disconnect");
  loadoutperks = getloadoutperks();
  return function_874a3e1a75bd89a6(loadoutperks, 1, var_3b8f1509495546fd);
}

function function_874a3e1a75bd89a6(perks, var_c33859008560e477, var_3b8f1509495546fd) {
  if(perks.size > 0) {
    spawnoptions = var_3b8f1509495546fd ?? common_item::function_65c7b093a7001815(self.origin, self.angles);
    spawnoptions.payload = [#"customperkpackage"];
    perklist = [];

    foreach(perk in perks) {
      perkid = level.var_d97c85f03eff6eca[perk];

      if(isDefined(perkid)) {
        spawnoptions.payload[spawnoptions.payload.size] = perkid + 1;
        perklist[perklist.size] = perk;
      }

      if(var_c33859008560e477 && isDefined(self.perks[perk])) {
        class::loadout_removeperk(perk);
      }
    }

    while(spawnoptions.payload.size < 5) {
      spawnoptions.payload[spawnoptions.payload.size] = 0;
    }

    var_3a45c5855808ac54 = common_item::items_spawnitemfromscriptable("brloot_perk_custom_pack", 1, spawnoptions);
    var_3a45c5855808ac54.perks = perklist;
    spawnoptions.payload = undefined;
    return var_3a45c5855808ac54;
  }
}

function getloadoutperks() {
  var_d729a2def84cf0f6 = [];
  defaultperks = class::function_c8d9816a5c9f1f97(self);

  if(isDefined(self.loadoutperks)) {
    foreach(perk in self.loadoutperks) {
      if(isDefined(level.cacperks[perk]) && !arraycontains(defaultperks, perk) && !arraycontains(var_d729a2def84cf0f6, perk)) {
        var_d729a2def84cf0f6[var_d729a2def84cf0f6.size] = perk;
      }
    }
  }

  return var_d729a2def84cf0f6;
}

function function_7f245ad6b70c39c9() {
  var_9d16f7c3b9d75309 = isDefined(self.var_af6bc38331c414d) ? arraycopy(self.var_af6bc38331c414d) : [];

  foreach(perk in var_9d16f7c3b9d75309) {
    if(!isDefined(self.perks[perk])) {
      var_9d16f7c3b9d75309 = arrayremove(var_9d16f7c3b9d75309, perk);
    }
  }

  return var_9d16f7c3b9d75309;
}

function function_2dde7c1477a76dcf() {
  var_6e1c6af78ad9291a = self.var_6a9beffd53fe9b87 ? arraycopy(self.var_6a9beffd53fe9b87) : [];

  foreach(perk in var_6e1c6af78ad9291a) {
    if(!isDefined(self.perks[perk])) {
      var_6e1c6af78ad9291a = arrayremove(var_6e1c6af78ad9291a, perk);
    }
  }

  return var_6e1c6af78ad9291a;
}

function hasspecialist() {
  return isDefined(self.perks[level.var_d846c03ec30479ec]);
}

function function_173a7a25c20d9891() {
  var_2d17054e001732be = function_7f245ad6b70c39c9();
  var_6a9beffd53fe9b87 = function_2dde7c1477a76dcf();
  loadoutperks = getloadoutperks();

  if(var_6a9beffd53fe9b87) {
    var_2d17054e001732be = arraycombineunique(var_2d17054e001732be, var_6a9beffd53fe9b87);
  }

  packeddata = function_9d0b92ab2c1dac3c(var_2d17054e001732be, var_6a9beffd53fe9b87);
  self setclientomnvar("ui_br_perks_looted", packeddata);
  packeddata = function_9d0b92ab2c1dac3c(loadoutperks);
  self setclientomnvar("ui_br_perks_loadout", packeddata);

  if(hasspecialist()) {
    loadoutperks = ["specialty_specialist"];
  }

  perks::setomnvarsforperklist("ui_spawn_perk_", loadoutperks, []);

  if(self.var_ac16dedf8ba45d3a) {
    foreach(callback in self.var_ac16dedf8ba45d3a) {
      self[[callback]]();
    }
  }

}

function function_6a22240a701a68d3() {
  perk::giveperk("specialty_spawn_parachute_protection");

  if(!isDefined(self.var_6a9beffd53fe9b87)) {
    self.var_6a9beffd53fe9b87 = [];
  }

  self.var_6a9beffd53fe9b87[self.var_6a9beffd53fe9b87.size] = "specialty_spawn_parachute_protection";
  function_173a7a25c20d9891();
}

function function_8453bf6d1d43d60a() {
  perk::removeperk("specialty_spawn_parachute_protection");
  self.var_6a9beffd53fe9b87 = arrayremove(self.var_6a9beffd53fe9b87, "specialty_spawn_parachute_protection");
  function_173a7a25c20d9891();
}

function private function_9d0b92ab2c1dac3c(perks, var_6a9beffd53fe9b87) {
  packeddata = 0;

  if(hasspecialist()) {
    perkid = perks::function_6a1d4ff37648a594(level.var_d846c03ec30479ec);
    packeddata |= 1 << perkid;
  } else {
    foreach(perkref in perks) {
      perkid = perks::function_6a1d4ff37648a594(perkref);

      if(isDefined(perkid)) {
        packeddata |= 1 << perkid;
      }
    }
  }

  foreach(perkref in var_6a9beffd53fe9b87) {
    perkid = perks::function_6a1d4ff37648a594(perkref);

    if(isDefined(perkid)) {
      packeddata |= 1 << perkid;
    }
  }

  return packeddata;
}

function private function_61cc3dc03e4c0b75(params) {
  if(level.var_d97c85f03eff6eca.size > 32) {
    assertmsg("<dev string:x24>");
  }
}

function private function_971fe331e52e42bd(params) {
  if(params.spawnoptions.var_6907b0f7d628ff8f != #"br_loot_cache_locked") {
    return;
  }

  if(!isDefined(params.var_c02d32d609a4dcea)) {
    return;
  }

  foreach(item in params.var_c02d32d609a4dcea) {
    if(item.type == #"brloot_perk_specialist_saw") {
      item.critical = 1;
    }
  }
}

function private handledevcommand(command, args) {
  switch (command) {
    case #"hash_b402afe818d4c99":
      level.players[0] function_874a3e1a75bd89a6(args, 0);
      break;
  }
}

# /