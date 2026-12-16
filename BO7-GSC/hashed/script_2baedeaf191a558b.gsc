/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2baedeaf191a558b.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_2ed4478111b4ea41;
#using script_3a9d7a7cfee99885;
#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\utility\perk;

#namespace namespace_dc9deaf619d688cc;

function private autoexec __init__system__() {
  system::register("specialty_z_mod", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_533f05480be78997();
}

function function_533f05480be78997() {
  level endon(#"game_ended");
  level utility::flag_init("specialty_z_mod" + "init_complete");
  level utility::flag_wait_all("StartGameTypeCallbackFinished", "zombie_perks_init_complete");
  str_currency = currency::function_445f3db498a93435("specialty_z_mod");
  var_fcb7626c79b3c98f = currency::get_perk_machine_cost("specialty_z_mod");
  var_7c0c0569bf2695fb = var_fcb7626c79b3c98f ?? 2000;
  level thread zombie_perks::function_a01321e09bcca843("specialty_z_mod", str_currency, var_7c0c0569bf2695fb, &function_7d7c6a7334105586, &function_fa18def5daddfa0c, 1);
  level utility::flag_set("specialty_z_mod" + "init_complete");
  utility::registersharedfunc(#"item_weapon", #"hash_7347b2185d2c7180", &function_5d233d31d5029ddf);
  callback::add(#"hash_73183322369e0f9c", &function_eb6b1705e61f6457);
  callback::add(#"hash_a53dbb54312833e9", &function_fce31d3ac8548a53);
  callback::add("zm_packed_weapon", &function_e2345f5588773afb);
  callback::add(#"hash_8a9074faaf7b732f", &function_b03c80ce399cdde9);
  callback::add(#"player_death", &function_f2982c4a7c913358);
  scriptable::scriptable_addnotifycallback("z_mod_shot", &function_236ccbe7713d4ca9);
  level.var_f8185688078b34a9 = [];
  var_57bad7a72f7d0037 = level.zombie_augments[#"z_mod_ol_reliable"].var_f4eee770994a896b;

  if(var_57bad7a72f7d0037) {
    var_57bad7a72f7d0037 = getscriptbundle("itemspawnlist:" + var_57bad7a72f7d0037);

    foreach(itementry in var_57bad7a72f7d0037.itementries) {
      if(!isDefined(itementry.itemspawnentry)) {
        continue;
      }

      itembundle = getscriptbundle(itementry.itemspawnentry);

      if(itembundle.baseweapon) {
        var_89c07515f5d1dba8 = getxhashasset(itembundle.baseweapon);
        function_36ca41dde96afcd3(var_89c07515f5d1dba8);
      }
    }
  }
}

function function_5d233d31d5029ddf() {
  if(zombie_perks::has_perk("specialty_z_mod")) {
    return 3;
  }
}

function function_7d7c6a7334105586() {
  zombie_perks::function_5d65c3d58cc084ec("specialty_z_mod");

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"z_mod_fully_equipped")) {
    perk::giveperk("specialty_extraoffhandammo");
  }

  var_b1a757fc9a331099 = utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"z_mod_ol_reliable");

  if(var_b1a757fc9a331099 && isDefined(self.var_3bf72dcd2775aa78)) {
    item_weapon::function_96add18b226ff731(self.var_3bf72dcd2775aa78);
    var_8bb1b2bde27b267c = self.var_a7acf43fb611891 ?? utility::get_max_stock_ammo(self.var_3bf72dcd2775aa78, 1);
    self setweaponammostock(self.var_3bf72dcd2775aa78, var_8bb1b2bde27b267c);

    if(isDefined(self.var_18988f80052a4d58)) {
      item_weapon::function_40e1cbd0e1f47d1a(self.var_3bf72dcd2775aa78, self.var_18988f80052a4d58);
    }

    if(isDefined(self.var_15c8a1faad39f870)) {
      utility::callsharedfunc(#"pack_a_punch", #"hash_4fb89d74adceafac", self.var_3bf72dcd2775aa78, self.var_15c8a1faad39f870, 0);
    }

    if(isDefined(self.var_bbc0991cb44019fc)) {
      if(utility::issharedfuncdefined(#"ammo_mod", #"add_ammo_mod_to_weapon")) {
        utility::callsharedfunc(#"ammo_mod", #"add_ammo_mod_to_weapon", self.var_3bf72dcd2775aa78, self.var_bbc0991cb44019fc, 0);
      }
    }
  }

  if(!self.var_b35729a9ecacd84f) {
    self.var_b35729a9ecacd84f = 1;
    currentweapon = self getcurrentweapon();
    var_5cb6bb85d5c5aee7 = utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"z_mod_pack_mule");
    var_be116b49a96aa33c = utility::get_max_stock_ammo(currentweapon, var_5cb6bb85d5c5aee7);

    if(!weapon::iskillstreakweapon(currentweapon)) {
      self setweaponammostock(currentweapon, var_be116b49a96aa33c);
    }
  }
}

function function_36ca41dde96afcd3(weaponname) {
  level.var_f8185688078b34a9[level.var_f8185688078b34a9.size] = weaponname;
}

function function_c935cae6fcb8ff28() {
  if(isDefined(self.var_3bf72dcd2775aa78)) {
    foreach(weapon in level.var_f8185688078b34a9) {
      if(weapon == self.var_3bf72dcd2775aa78.basenamehash) {
        return true;
      }
    }
  }

  return false;
}

function function_fa18def5daddfa0c(var_d93428f5ff5cb05d, str_perk, str_result, var_e97a4f4962bc3f25) {
  var_b1a757fc9a331099 = utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"z_mod_ol_reliable");
  var_2e670208c026bc55 = function_c935cae6fcb8ff28();

  if(var_b1a757fc9a331099 && !var_2e670208c026bc55) {
    if(isDefined(self.var_3bf72dcd2775aa78)) {
      self.var_a7acf43fb611891 = self getweaponammostock(self.var_3bf72dcd2775aa78);

      if(utility::issharedfuncdefined(#"zombie", #"getplayerweaponrarity")) {
        self.var_18988f80052a4d58 = namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(self.var_3bf72dcd2775aa78);
      }

      if(utility::issharedfuncdefined(#"zombie", #"get_pap_level")) {
        self.var_15c8a1faad39f870 = namespace_9d8e359c3b1041e5::function_1d4087075103b248(self.var_3bf72dcd2775aa78);
      }

      if(utility::issharedfuncdefined(#"zombie", #"get_ammo_mod_name") && utility::issharedfuncdefined(#"zombie", #"has_ammo_mod")) {
        if(namespace_9d8e359c3b1041e5::function_f3b72bf1c0b8c737(self.var_3bf72dcd2775aa78)) {
          self.var_bbc0991cb44019fc = namespace_9d8e359c3b1041e5::function_30cd19b8533d27d2(self.var_3bf72dcd2775aa78);
        }
      }
    }

    function_5dd230c7e6a65fc6(1);
  } else {
    function_5dd230c7e6a65fc6();
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"z_mod_fully_equipped")) {
    perk::removeperk("specialty_extraoffhandammo");
  }

  zombie_perks::function_25539251d02082("specialty_z_mod");
}

function function_e2345f5588773afb(sparams) {
  if(self.var_3bf72dcd2775aa78 == sparams.var_39044599845b54cf) {
    self.var_3bf72dcd2775aa78 = sparams.var_101633ed971732ba;
  }
}

function function_eb6b1705e61f6457(sparams) {
  numprimaries = item_weapon::function_db94c1441f6cd802();

  if(numprimaries == 3) {
    if(isDefined(sparams.oldweaponobj) && isDefined(self.var_3bf72dcd2775aa78) && isDefined(self.var_1dbdf5cd10dc5432)) {
      if(sparams.oldweaponobj == self.var_3bf72dcd2775aa78) {
        self.var_3bf72dcd2775aa78 = sparams.newweaponobj;
        self.var_1dbdf5cd10dc5432 = sparams.var_ab592b9195e8598f;
      }
    } else {
      self.var_3bf72dcd2775aa78 = sparams.newweaponobj;
      self.var_1dbdf5cd10dc5432 = sparams.var_ab592b9195e8598f;
    }

    if(self function_5c766d1d0140b86("ui_gameplay_telemetry_mule_weap_lootid")) {
      lootid = weapon::getweaponlootid(self.var_3bf72dcd2775aa78);
      self setclientomnvar("ui_gameplay_telemetry_mule_weap_lootid", lootid);
    }
  }
}

function function_fce31d3ac8548a53(sparams) {
  self endon(#"disconnect");
  waitframe();

  if(isPlayer(self) && isalive(self) && !self.var_8d728cf8ba72f5a6) {
    numprimaries = item_weapon::function_db94c1441f6cd802();

    if(numprimaries < 3 && isDefined(self.var_3bf72dcd2775aa78) && self hasweapon(self.var_3bf72dcd2775aa78)) {
      self.var_8d728cf8ba72f5a6 = 1;
      var_e1a80df47c1ad541 = self getweaponammoclip(self.var_3bf72dcd2775aa78);
      var_e8bf1fc3923add59 = self getweaponammostock(self.var_3bf72dcd2775aa78);
      item_weapon::function_d5633f7b51532440({
        #dontdrop: 1, #weapon: self.var_3bf72dcd2775aa78
      });
      waitframe();

      if(isPlayer(self) && isalive(self)) {
        item_weapon::function_35910aac16378fec(self.var_3bf72dcd2775aa78, var_e1a80df47c1ad541, var_e8bf1fc3923add59);
        self.var_3bf72dcd2775aa78 = undefined;
        self.var_1dbdf5cd10dc5432 = undefined;

        if(self function_5c766d1d0140b86("ui_gameplay_telemetry_mule_weap_lootid")) {
          self setclientomnvar("ui_gameplay_telemetry_mule_weap_lootid", -1);
        }
      }

      waitframe();

      if(isPlayer(self)) {
        self.var_7d16772ccd0f25ef = undefined;
      }
    }
  }
}

function function_5dd230c7e6a65fc6(var_fe2610aa2642bb5b = 0) {
  if(isDefined(self.var_3bf72dcd2775aa78) && self hasweapon(self.var_3bf72dcd2775aa78)) {
    var_ee77111e6584bdd9 = 0;

    if(!self.inlaststand && self.var_3bf72dcd2775aa78 == self getcurrentweapon()) {
      var_ee77111e6584bdd9 = 1;
    }

    if(self.inlaststand && self.var_3bf72dcd2775aa78 == self getcurrentweapon()) {
      self.var_b4b5b6ea04345176 = 1;
    }

    item_weapon::function_d5633f7b51532440({
      #dontdrop: var_fe2610aa2642bb5b, #weapon: self.var_3bf72dcd2775aa78
    });

    if(!var_fe2610aa2642bb5b) {
      self.var_3bf72dcd2775aa78 = undefined;
      self.var_1dbdf5cd10dc5432 = undefined;

      if(self function_5c766d1d0140b86("ui_gameplay_telemetry_mule_weap_lootid")) {
        self setclientomnvar("ui_gameplay_telemetry_mule_weap_lootid", -1);
      }
    }

    if(var_ee77111e6584bdd9) {
      self switchtoweaponimmediate(self.primaryweapons[0]);
    }
  }
}

function function_b03c80ce399cdde9(sparams) {
  if(self.var_b4b5b6ea04345176) {
    self.var_b4b5b6ea04345176 = undefined;
    self switchtoweaponimmediate(self.primaryweapons[0]);
  }
}

function function_f2982c4a7c913358(sparams) {
  if(isPlayer(self)) {
    self.var_b4b5b6ea04345176 = undefined;
  }
}

function function_236ccbe7713d4ca9(eattacker, note, param, var_64ffacba090c91be) {
  if(utility::percent_chance(15)) {
    spawn_options = common_item::function_65c7b093a7001815(eattacker.origin, eattacker.angles);
    spawn_options.var_c580c0e8b49f1fcc = 1;
    spawn_options.var_90cdc5dbcd319e5d = 1;
    spawn_options.var_4a4b419f66681601 = [];
    spawn_options.var_4a4b419f66681601[spawn_options.var_4a4b419f66681601.size] = var_64ffacba090c91be;
    item = level common_item::function_38cde6a6acb68ea6("zm_sat_items_z_mod_machine_equipment", 1, spawn_options);
  }

  round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
  zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);

  if(!isDefined(level.z_mod_machine_shoot_throttle)) {
    level.z_mod_machine_shoot_throttle = throttle::throttle_initialize("z_mod_machine_shoot_throttle", 1, level.framedurationseconds);
  }

  var_da240dd623954f38 = getaiarrayinradius(eattacker.origin, 256);
  var_a134472124fa2713 = spawnStruct();

  foreach(zombie in var_da240dd623954f38) {
    zombie dodamage(zombie_base_health, eattacker.origin, eattacker, eattacker, "MOD_RIFLE_BULLET", "<explicitweaponnone>", "none", undefined, 1073807360);
    throttle::throttle_wait_in_queue(level.z_mod_machine_shoot_throttle, var_a134472124fa2713);
  }
}