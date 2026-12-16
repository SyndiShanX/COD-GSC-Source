/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_281f743dd62ba3d7.gsc
**********************************************/

#using scripts\mp\loot\common_inventory.gsc;
#using script_2d7afcaab397c334;
#using scripts\mp\loot\common_item_database.gsc;
#using script_56e2519a4d33f9a2;
#using script_6995a3eb7d571a9f;
#using scripts\common\system;
#using scripts\mp\loot\common_item;

#namespace item_killstreak;

function private autoexec __init__system__() {
  system::register(#"item_killstreak", #"common_item", &function_5d69deec312136fd, undefined);
}

function function_5d69deec312136fd() {
  if(!common_item::items_isenabled()) {
    return;
  }

  common_item::function_4b30c091d3b04a25("killstreak");
  common_item::function_84174b793b5fe9a7("killstreak", #"use", &use_killstreak);
  common_item::function_84174b793b5fe9a7("killstreak", #"canautouse", &function_304e314f76418110);
  common_item::function_84174b793b5fe9a7("killstreak", #"hash_9e49dfaa7c147654", &can_use_killstreak);
  common_item::function_84174b793b5fe9a7("killstreak", #"hash_3b20384273982dc8", &function_10455a493907eeff);
  common_item::function_84174b793b5fe9a7("killstreak", #"hash_3a8f206ff8490fd2", &remove_current_killstreak);
  common_item::function_84174b793b5fe9a7("killstreak", #"hash_f6ad22d767ebd714", &function_2e4a5eb715b516ea);
  common_item::function_84174b793b5fe9a7("killstreak", #"hash_bbbee9a6b48de857", &function_74d5a9db851ea0c9);

  if(!isDefined(level.var_5c489f2dd81149e9)) {
    level.var_5c489f2dd81149e9 = common_inventory::inventory_isenabled();
  }

  level.deathretainstreaks = 1;
}

function use_killstreak(itembundle, item, autouse, var_981c264073bf1154) {
  if(iskillstreakavailable()) {
    var_8fb8e1fb220cca48 = function_10455a493907eeff();

    if(function_f5e8b104c25141e3(var_8fb8e1fb220cca48, itembundle) && !itembundle.useCountAsKillstreakAmmo) {
      if(!killstreaks::function_ce0ad321aa7e1461()) {
        assertmsg("<dev string:x24>");
        return item.count;
      }

      newcount = var_8fb8e1fb220cca48.count + 1;
      killstreaks::function_3e9a1bf9f40e3614(1, newcount);
      return (item.count - 1);
    }

    if(function_12f628d536965d9()) {
      self notify(#"hash_9594de332bd9c38c", "weapon_change");
    }

    if(item.var_9d84756796dfbd69) {
      spawnoptions = var_981c264073bf1154;

      if(!isDefined(spawnoptions)) {
        spawnoptions = common_item::function_b5f9898fe07a29f9(self);
      }

      common_item::function_61c2c0251e742ffd(var_8fb8e1fb220cca48.name, var_8fb8e1fb220cca48.count, spawnoptions);
    }

    killstreaks::removekillstreak(1);
  }

  source = item.loot_source ?? "other";
  blueprintindex = equipment_utility::function_9b440a99b2f01ec9(itembundle.ref);
  killstreaks::awardkillstreak(itembundle.ref, source, undefined, undefined, undefined, 1, blueprintindex, item.var_245b79f81d8bea18);

  if(itembundle.useCountAsKillstreakAmmo) {
    itemcount = common_item::function_974a788b833e282b(item);

    if(isbrgamemode()) {
      self setclientomnvar("ui_br_weapon_streak_ammo", itemcount);
    }

    self.pers["held_killstreak_init_count"] = itemcount;
    return 0;
  }

  return item.count - 1;
}

function can_use_killstreak(itembundle, item, autouse, allowswap) {
  if((isDefined(self.triggeringstreak) || self.enabledequipdeployvfx || function_12f628d536965d9()) && self.interactions_disabled) {
    return false;
  }

  if(iskillstreakavailable()) {
    var_8fb8e1fb220cca48 = function_10455a493907eeff();

    if(!isDefined(var_8fb8e1fb220cca48)) {
      assertmsg("<dev string:xb0>");
      return false;
    }

    if(!function_f5e8b104c25141e3(var_8fb8e1fb220cca48, itembundle)) {
      return false;
    }
  }

  return true;
}

function function_304e314f76418110(itembundle, item, autouse, allowswap) {
  if(isDefined(self.triggeringstreak) || self.enabledequipdeployvfx || function_12f628d536965d9()) {
    return 0;
  }

  if(iskillstreakavailable()) {
    var_8fb8e1fb220cca48 = function_10455a493907eeff();
    return function_f5e8b104c25141e3(var_8fb8e1fb220cca48, itembundle);
  }

  return 1;
}

function function_10455a493907eeff(params) {
  if(isDefined(self.streakdata.streaks) && iskillstreakavailable()) {
    streakitem = killstreaks::getkillstreakinslot(1);
    ref = streakitem.streakname;

    if(isDefined(ref)) {
      name = common_item_database::function_a4f0a21951180013(ref);

      if(isDefined(name)) {
        useCountAsKillstreakAmmo = getscriptbundlefieldvalue(name, #"useCountAsKillstreakAmmo");
        itemcount = streakitem.quantity;
        weaponname = streakitem.streaksetupinfo.weaponname;

        if(useCountAsKillstreakAmmo && isDefined(weaponname)) {
          if(isDefined(self.pers["held_killstreak_init_count"])) {
            itemcount = self.pers["held_killstreak_init_count"];
          } else if(isDefined(self.pers["held_killstreak_clip_count"][weaponname]) && isDefined(self.pers["held_killstreak_ammo_count"][weaponname])) {
            itemcount = self.pers["held_killstreak_clip_count"][weaponname] + (self.pers["held_killstreak_clip_count_left"][weaponname] ?? 0) + (function_fbb6adbc1a89658a(weaponname) ? 0 : self.pers["held_killstreak_ammo_count"][weaponname]);
          }
        }

        return {
          #ref: ref, #count: itemcount, #name: name
        };
      }
    }
  }
}

function remove_current_killstreak(params) {
  var_8fb8e1fb220cca48 = function_10455a493907eeff(params);
  var_c1323cd2e3ddb1cb = 0;

  if(var_8fb8e1fb220cca48) {
    if(params.count) {
      var_c1323cd2e3ddb1cb = var_8fb8e1fb220cca48.count - params.count;
    }

    var_872f54566a2cfa33 = 0;

    if(var_c1323cd2e3ddb1cb > 0) {
      killstreaks::function_3e9a1bf9f40e3614(1, var_c1323cd2e3ddb1cb);
    } else {
      streakitem = self.streakdata.streaks[1];

      if(streakitem.streakname == self.var_f1883f6e151e0ab.streakname) {
        streakinfo = self.var_f1883f6e151e0ab;
      } else if(self.var_ec0bb630fbaa253a[streakitem.streaksetupinfo.weaponname]) {
        streakinfo = self.var_ec0bb630fbaa253a[streakitem.streaksetupinfo.weaponname];
      } else if(streakitem.streakname == self.streakinfo.streakname) {
        streakinfo = self.streakinfo;
      }

      if(streakinfo) {
        var_872f54566a2cfa33 = !killstreaks::function_8145b006d0b9ee93(streakinfo);
      }

      killstreaks::removekillstreak(1, streakinfo);
      killstreaks::updatekillstreakuislot(1);
    }

    useCountAsKillstreakAmmo = getscriptbundlefieldvalue(var_8fb8e1fb220cca48.name, "useCountAsKillstreakAmmo");

    if(useCountAsKillstreakAmmo == 1) {
      return {
        #var_245b79f81d8bea18: streakinfo.var_245b79f81d8bea18, #count: var_8fb8e1fb220cca48.count, #name: var_8fb8e1fb220cca48.name
      };
    }

    var_42698d12fe8d2dd9 = var_8fb8e1fb220cca48.count - var_c1323cd2e3ddb1cb;

    if(var_872f54566a2cfa33 && var_42698d12fe8d2dd9 > 0) {
      var_42698d12fe8d2dd9 -= 1;
    }

    return {
      #count: var_42698d12fe8d2dd9, #name: var_8fb8e1fb220cca48.name
    };
  }

  return {};
}

function hasanykillstreak() {
  return isDefined(self.streakdata.streaks[1]);
}

function haskillstreak(killstreakref) {
  return self.streakdata.streaks[1].streakname == killstreakref;
}

function iskillstreakavailable() {
  streakitem = self.streakdata.streaks[1];
  return streakitem.streakname && streakitem.available == 1;
}

function function_12f628d536965d9() {
  return killstreak_utility::iskillstreakdeployweapon(self.currentweapon);
}

function private function_f5e8b104c25141e3(currentitem, newitembundle) {
  if(!currentitem) {
    return true;
  }

  if(currentitem.ref == newitembundle.ref) {
    maxcount = common_item::function_38334193bd9b5956(newitembundle);
    return (currentitem.count < maxcount);
  }

  return true;
}

function function_2e4a5eb715b516ea(newitembundle) {
  currentitem = function_10455a493907eeff();

  if(!currentitem || currentitem.ref != newitembundle.ref) {
    return false;
  }

  return function_f5e8b104c25141e3(currentitem, newitembundle);
}

function function_74d5a9db851ea0c9(params, var_8fb8e1fb220cca48) {
  return true;
}