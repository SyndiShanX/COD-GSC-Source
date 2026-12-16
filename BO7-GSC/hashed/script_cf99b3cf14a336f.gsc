/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_cf99b3cf14a336f.gsc
*********************************************/

#using scripts\mp\loot\common_item_database.gsc;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\weapons;

#namespace namespace_59f541aa58338894;

function private autoexec __init__system__() {
  system::register(#"hash_58ac7a593c248a81", #"common_item", &function_717ebfc96d2731a5, undefined);
}

function private function_717ebfc96d2731a5() {
  if(!common_item::items_isenabled()) {
    return;
  }

  common_item::function_4b30c091d3b04a25("aether_upgrade");
  common_item::function_84174b793b5fe9a7("aether_upgrade", #"use", &function_8e3f598397e9125a);
  common_item::function_84174b793b5fe9a7("aether_upgrade", #"hash_9e49dfaa7c147654", &function_7c48445076c96ef6);
}

function private function_eeeae0ac9eca8816(player, var_ab3d86fd09bad221) {
  itembundlename = common_item_database::function_ca9ca606e66b5911(var_ab3d86fd09bad221.scriptable);
  var_9ffea708a12df7c3 = function_43b5ed5a14a56573(#"hash_80fe616a66bc2b79", itembundlename);
  player setclientomnvar("ui_br_upgraded_weapon_item_bundle", var_9ffea708a12df7c3 ?? 0);
  thread utility::callsharedfunc(#"challenges", #"hash_6f27f58883286481", player, var_ab3d86fd09bad221);
}

function function_8e3f598397e9125a(itembundle, item, autouse, spawnoptions) {
  weapon = function_b90608854b53b2df(self);
  var_ab3d86fd09bad221 = function_16e691241286a5d5(self, weapon);

  if(!var_ab3d86fd09bad221) {
    return item.count;
  }

  pastteam = item_weapon::function_af299135a62729b8(weapon);
  var_1dd5fd3c089a62d8 = self isalternatemode(weapon) && weapons::shouldweaponsavealtstate(weapon);
  var_655d50058af3cb04 = {
    #weapon: weapon, #dontdrop: 1
  };
  var_9365dd79ea80061d = item_weapon::function_d5633f7b51532440(var_655d50058af3cb04);
  weaponitem = {
    #count: common_item::function_598dd39282efb544(var_9365dd79ea80061d.ammoclipright, var_9365dd79ea80061d.ammoclipleft, var_9365dd79ea80061d.ammoclipalt)
  };
  function_eeeae0ac9eca8816(self, var_ab3d86fd09bad221);

  if(getdvarint(@ "hash_3d61c95afeee3d5e", 1)) {
    self.var_2e6e138927b1b4b7 = weapon.camo;
  }

  [_item, newweapon] = item_weapon::function_5be1bc100827adc7(var_ab3d86fd09bad221, weaponitem);
  self.var_2e6e138927b1b4b7 = undefined;

  if(newweapon) {
    if(pastteam) {
      item_weapon::function_59db11f47705f704(newweapon, pastteam);
    }

    if(itembundle.var_a67a1b969e8fea3) {
      item_weapon::function_165956c3013b4abf(newweapon);
    }

    if(var_1dd5fd3c089a62d8 && newweapon.hasalternate) {
      self setalternatemode(newweapon, 1);
    }
  }

  if(!isDefined(self.endmatchstats["weaponUpgradesUsed"])) {
    self.endmatchstats["weaponUpgradesUsed"] = 0;
  }

  self.endmatchstats["weaponUpgradesUsed"]++;
  return item.count - 1;
}

function function_7c48445076c96ef6(itembundle, item, autouse, allowswap) {
  weapon = function_b90608854b53b2df(self);
  var_ab3d86fd09bad221 = function_16e691241286a5d5(self, weapon);

  if(!var_ab3d86fd09bad221) {
    hud_message::showerrormessage(%"hash_3abbf0058f5a7ec6");
    return false;
  }

  return true;
}

function function_2e03bb7a00789440(var_b9af2aa63e8b8169, var_b9af27a63e8b7ad0) {
  if(var_b9af2aa63e8b8169 == var_b9af27a63e8b7ad0) {
    return 1;
  }

  var_cbb01a38897941b3 = getscriptbundlefieldvalue(var_b9af2aa63e8b8169, #"rarity") ?? 0;
  var_fb7f1a8cfc52b69e = getscriptbundlefieldvalue(var_b9af27a63e8b7ad0, #"rarity") ?? 0;

  if(var_cbb01a38897941b3 > var_fb7f1a8cfc52b69e) {
    return function_7ef1566b9f1d810f(var_b9af2aa63e8b8169, var_b9af27a63e8b7ad0);
  } else {
    return function_7ef1566b9f1d810f(var_b9af27a63e8b7ad0, var_b9af2aa63e8b8169);
  }

  return 0;
}

function function_7ef1566b9f1d810f(var_9873c6a8c0262af2, var_43d2493830f3b85b) {
  for(bundlename = getscriptbundlefieldvalue(var_43d2493830f3b85b, #"weaponupgradeitem"); bundlename; bundlename = getscriptbundlefieldvalue(bundlename, #"weaponupgradeitem")) {
    if(bundlename == var_9873c6a8c0262af2) {
      return true;
    }
  }

  return false;
}

function private function_b90608854b53b2df(player) {
  return player.currentprimaryweapon;
}

function private function_16e691241286a5d5(player, weapon) {
  weapon = weapon getnoaltweapon();

  if(weapon::isbackuppistol(weapon)) {
    return;
  }

  if(weapon::isunderwaterweaponobject(weapon)) {
    return;
  }

  if(weapon::isclimbweaponobject(weapon)) {
    return;
  }

  var_8459853d6162511f = common_item::function_b297a2bfcaccc713(#"exotic");

  if(weapon.var_e4de3f79b4ac164f < var_8459853d6162511f) {
    itemname = player item_weapon::function_3c60845f4139b91d(weapon);

    if(itemname) {
      var_24e0fe8c7eaf03da = getscriptbundlefieldvalue(itemname, #"weaponupgradeitem");

      if(var_24e0fe8c7eaf03da) {
        return common_item::function_90c3e0c1fd55d6b6(var_24e0fe8c7eaf03da);
      }
    }
  }
}