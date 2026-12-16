/**************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_weapons.gsc
**************************************************/

#using scripts\mp\loot\common_inventory.gsc;
#using script_1ade2fa7cae9593d;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using script_4bf0b4a1156254d0;
#using scripts\mp\br\gametypes\br_gametypes.gsc;
#using script_734dce84c468439b;
#using scripts\common\script;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\flags;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_ammo;
#using scripts\mp\loot\common_item_weapon;

#namespace br_weapons;

function weaponspawn(weaponobj, droppingplayer, dropinfo, firstspawn, showtrail) {
  completeweaponname = getcompleteweaponname(weaponobj);
  weaponpickup = br_pickups::spawnpickup(completeweaponname, dropinfo, 0, showtrail, weaponobj, undefined, undefined, undefined);
  level.onweapondropcreated callback_group::callback_trigger(weaponpickup, droppingplayer, weaponobj);
  return weaponpickup;
}

function function_e21fbe40c5ae575e(pickupent) {
  if(!isDefined(pickupent.weapon)) {
    attachments = [];
    newweapon = undefined;

    if(isDefined(pickupent.customweaponname)) {
      completeweaponname = pickupent.customweaponname;
      newweapon = makeweaponfromstring(completeweaponname);
    } else if(!isDefined(pickupent.completeweapon)) {
      newweapon = br_pickups::getfullweaponobjforpickup(pickupent);
      completeweaponname = getcompleteweaponname(newweapon);
    } else {
      newweapon = weapon::buildweapon(pickupent.loadoutprimaryfullname, attachments, "camo_none", "none", -1);
      completeweaponname = pickupent.loadoutprimaryfullname;
    }

    newweaponbasename = weapon::getweaponrootname(completeweaponname);
    weaponname = completeweaponname;
  } else {
    newweapon = pickupent.weapon;
    weaponname = getcompleteweaponname(newweapon);
    newweaponbasename = weapon::getweaponrootname(weaponname);
  }

  return [newweapon, newweaponbasename, weaponname];
}

function br_forcegivecustomweapon(player, weaponobj, weaponfullname, weaponbasename, var_3680410241359e3a, var_c284d9620d27fd06, overrideorigin, metadata, pastteam) {
  if(common_item::items_isenabled()) {
    var_ceb6c50f374074a0 = item_weapon::function_f75620a38a24072();
    var_d6a4b79e04be953 = utility::callsharedfunc(#"game", #"hash_2d6603ce4710caa8", var_ceb6c50f374074a0);

    if(isDefined(var_d6a4b79e04be953)) {
      ammocount = common_item::function_598dd39282efb544(weaponclipsize(weaponobj));
      weapondata = {
        #itembundlename: var_d6a4b79e04be953, #var_3df5b0fceaf91931: 1
      };
      item = {
        #var_6828becb300b1c44: weapondata, #count: ammocount, #type: var_ceb6c50f374074a0, #weaponobj: weaponobj
      };
      player common_item::function_2b5e2ff57d5f392(item, 1, 1);
      return 1;
    }

    return 0;
  }
}

function br_ammo_init() {}

function br_ammo_player_init() {}

function br_ammo_player_clear() {
  if(common_item::items_isenabled()) {
    if(isDefined(self.ammostock)) {
      foreach(ammotype, ammocount in self.ammostock) {
        lootid = common_item::items_getlootidfromref(ammotype);
        common_inventory::function_476110daf7b2ce9b(lootid);
      }
    }

    return;
  }

  if(br_gametypes::isfeaturedisabled(#"weapons")) {
    return;
  }

  foreach(ammotype in level.br_ammo_types) {
    self.br_ammo[ammotype] = 0;
  }

  self notify(#"hash_e0d94c11d39be7b1");
}

function br_ammo_player_max_out() {
  player = self;
  var_6ee44b03bc83d86e = [];
  var_ac2c6cf4b74ea5a5 = player getweaponslistprimaries();

  foreach(weap in var_ac2c6cf4b74ea5a5) {
    ammotype = br_ammo_type_for_weapon(weap);

    if(isDefined(ammotype)) {
      var_6ee44b03bc83d86e[ammotype] = "dummy_value";
      ammoclipsize = weaponclipsize(weap);
      player setweaponammoclip(weap, ammoclipsize);
    }
  }

  foreach(ammotype, unused in var_6ee44b03bc83d86e) {
    player.br_ammo[ammotype] = level.br_ammo_max_stock[ammotype];
  }
}

function br_ammo_give_type(player, ammotype, amount, dropleftovers, var_d9f9541680bd9bee = 1) {
  if(level.br_ammo_max.size == 0) {
    return 0;
  }

  if(!isDefined(dropleftovers)) {
    dropleftovers = 0;
  }

  if(!isDefined(ammotype)) {
    script::demoforcesre("br_ammo_give_type - ammoType undefined");
    return;
  }

  if(!isDefined(player.br_ammo)) {
    message = "br_ammo_give_type - player.br_ammo undefined";
    message += "; ammoType: " + ammotype;
    message += "; isPrematchDone: " + flags::gameflag("prematch_done");
    message += "; isCodcaster: " + player iscodcaster();
    message += "; isSpectating: " + player isspectatinganyone();
    message += "; playerName: " + player.name;
    script::demoforcesre(message);
    return;
  }

  if(!isDefined(player.br_ammo[ammotype])) {
    script::demoforcesre("br_ammo_give_type - player.br_ammo[ ammoType ] undefined for " + ammotype);
    return;
  }

  if(!isDefined(level.br_ammo_max[ammotype])) {
    script::demoforcesre("br_ammo_give_type - level.br_ammo_max is missing ammoType: " + ammotype);
  }

  leftoveramount = 0;
  player.br_ammo[ammotype] += amount;

  if(player.br_ammo[ammotype] > level.br_ammo_max[ammotype]) {
    leftoveramount = player.br_ammo[ammotype] - level.br_ammo_max[ammotype];

    if(common_inventory::function_7ec5937e3b3d86e0(ammotype)) {
      var_39c18626374a43e5 = leftoveramount;

      if(!var_d9f9541680bd9bee) {
        missingammo = player common_inventory::function_46997c9dfcd0ef43(ammotype);
        var_39c18626374a43e5 = int(min(leftoveramount, missingammo));
      }

      lootid = loot::function_d3e3bcaea591a6a2(ammotype);
      player common_inventory::function_d3959596f4031a1d(lootid, var_39c18626374a43e5);
      leftoveramount -= var_39c18626374a43e5;
    } else if(!dropleftovers && leftoveramount < level.br_ammo_clipsize[ammotype]) {
      leftoveramount = 0;
    }

    player.br_ammo[ammotype] = level.br_ammo_max[ammotype];
  }

  return leftoveramount;
}

function br_ammo_type_for_weapon(weapon) {
  if(utility::callsharedfunc(#"game", #"iscommonitemenabled")) {
    return item_ammo::function_b162feeed34a4640(weapon);
  }

  weapclass = undefined;

  if(weapon::function_33e74163843b348e(weapon)) {
    return;
  } else if(weapon.isalternate && function_46ec0ebc88b3a6fc(weapon)) {
    underbarrel = weapon.underbarrel;

    if(isDefined(underbarrel) && function_b7037bc0cf5c7a82(weapon)) {
      return "brloot_ammo_12g";
    } else if(weapon.classname == "throwingknife") {
      return;
    } else {
      weapclass = "weapon_projectile";
    }
  } else if(weapon::issuperuseweapon(weapon)) {
    return;
  } else {
    weapclass = weapon::getbaseweapongroup(weapon);

    if(!isDefined(weapclass)) {
      return;
    }
  }

  return level.var_2798bdeb35f6389d[weapclass];
}