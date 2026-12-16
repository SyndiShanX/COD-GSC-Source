/********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\items\zm_item_ammo.gsc
********************************************************/

#using script_72d1ece3cbd0884a;
#using script_734dce84c468439b;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\common\callbacks;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\loot\common_item;

#namespace namespace_7f8334b5f4a2e36;

function function_5799dc3336ba7d41() {
  common_item::function_4b30c091d3b04a25("ammo");
  common_item::function_84174b793b5fe9a7("ammo", #"use", &function_1a34e930468f0e5);
  common_item::function_84174b793b5fe9a7("ammo", #"canautouse", &function_81c4f8c09e6032c4);
  common_item::function_84174b793b5fe9a7("ammo", #"hash_9e49dfaa7c147654", &function_81c4f8c09e6032c4);
  common_item::function_84174b793b5fe9a7("ammo", #"database_additem", &function_87d214afcb21b724);

  if(getdvarint(@ "hash_1a0aac3eab65ce39", 1)) {
    namespace_4bd17a2ee56036fa::function_5cfef02beb796343("ammo");
  }

  level callback::add("on_zombie_ai_killed", &function_cae232367db4d671);
  level.var_5c0e54cf574efbb5 = throttle::throttle_initialize("ammo_drop", 1, level.framedurationseconds);
}

function function_ed7a337817f46e30(var_dda424c349037c52) {
  level.var_92f8a45e199f5366 = var_dda424c349037c52;
}

function function_331d2418b6cdd643() {
  level.var_92f8a45e199f5366 = undefined;
}

function function_81c4f8c09e6032c4(itembundle, item, auto_pickup, var_a0f59cb55797bb59) {
  primary_weapons = self getweaponslistprimaries();
  var_482e9999b75ed3d8 = istrue(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_z_mod", #"z_mod_pack_mule"));
  var_6f117b3580b7c9ea = [];

  foreach(primary_weapon in primary_weapons) {
    if(primary_weapon.inventorytype != "primary") {
      continue;
    }

    var_6f117b3580b7c9ea[var_6f117b3580b7c9ea.size] = primary_weapon;

    if(function_46ec0ebc88b3a6fc(primary_weapon)) {
      var_6f117b3580b7c9ea[var_6f117b3580b7c9ea.size] = primary_weapon getaltweapon();
    }
  }

  foreach(weapon in var_6f117b3580b7c9ea) {
    current_ammo = self getweaponammostock(weapon);
    var_bdc8dd5df33ebf9d = self getweaponammoclip(weapon);
    maxammo = utility::get_max_stock_ammo(weapon, var_482e9999b75ed3d8);

    if(current_ammo < maxammo && !weapon.ismelee) {
      return true;
    }

    if(weapon.reloaddisabled && var_bdc8dd5df33ebf9d < weapon.clipsize && !weapon.ismelee) {
      return true;
    }

    if(maxammo == 0 && !weapon.ismelee && var_bdc8dd5df33ebf9d < weapon.clipsize) {
      return true;
    }
  }

  return false;
}

function function_1a34e930468f0e5(itembundle, item, autouse, var_981c264073bf1154) {
  primary_weapons = self getweaponslistprimaries();

  foreach(primary_weapon in primary_weapons) {
    var_64693abe4f97988f = 0.1;

    if(primary_weapon.inventorytype == "primary" && !weapon::iskillstreakweapon(primary_weapon)) {
      if(isDefined(item.type) && isstartstr(item.type, "zmloot_ammo_lg")) {
        item.var_5efacbf4bc864893 = 0.2;
      }

      if(isDefined(item.var_5efacbf4bc864893)) {
        var_64693abe4f97988f = item.var_5efacbf4bc864893;
      }

      var_7ee2cd26e86a1ceb = weapon::iswonderweapon(primary_weapon);

      if(var_7ee2cd26e86a1ceb) {
        var_64693abe4f97988f = item.var_1a82ea81e4335d1a ?? 0.02;

        if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"vulture_aid_parting_gift")) {
          var_64693abe4f97988f = level.zombie_augments[#"vulture_aid_parting_gift"].var_6406bc09d53992e7 ?? 0.02;
        }
      }

      if(isDefined(level.var_92f8a45e199f5366)) {
        var_64693abe4f97988f *= level.var_92f8a45e199f5366;
      }

      var_482e9999b75ed3d8 = istrue(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_z_mod", #"z_mod_pack_mule"));

      if(primary_weapon.reloaddisabled) {
        maxclipammo = weaponclipsize(primary_weapon);
        new_amount = int(min(self getweaponammoclip(primary_weapon) + maxclipammo * var_64693abe4f97988f, maxclipammo));
        self setweaponammoclip(primary_weapon, new_amount);
      } else {
        maxammo = utility::get_max_stock_ammo(primary_weapon, var_482e9999b75ed3d8);

        if(maxammo == 0) {
          var_bdc8dd5df33ebf9d = self getweaponammoclip(primary_weapon);

          if(!primary_weapon.ismelee && var_bdc8dd5df33ebf9d < primary_weapon.clipsize) {
            new_amount = var_bdc8dd5df33ebf9d + max(1, maxammo * var_64693abe4f97988f);
            new_amount = min(new_amount, primary_weapon.clipsize);
            self setweaponammoclip(primary_weapon, int(new_amount));
          }
        } else {
          var_5d0c831b13e279b6 = self getweaponammostock(primary_weapon);
          new_amount = var_5d0c831b13e279b6 + max(1, maxammo * var_64693abe4f97988f);
          new_amount = min(new_amount, maxammo);
          self setweaponammostock(primary_weapon, int(new_amount));
        }
      }

      if(primary_weapon.hasalternate && !weapon::function_33e74163843b348e(primary_weapon)) {
        weaponaltobj = primary_weapon getaltweapon();
        var_be8947252ccd1331 = getweaponattachments(weaponaltobj);
        var_98f7b0d9701b51e7 = utility::get_max_stock_ammo(weaponaltobj, var_482e9999b75ed3d8);
        var_e729f3166d7760ff = weaponclipsize(weaponaltobj);
        var_fbbd9f6d8db91388 = self getweaponammoclip(weaponaltobj);

        if(function_46ec0ebc88b3a6fc(primary_weapon)) {
          var_64693abe4f97988f = item.var_c1fccb53c0121a8 ?? 0.1;
        }

        if(function_9955d5b2a1d97c43(primary_weapon) && !function_b7037bc0cf5c7a82(primary_weapon)) {
          foreach(attachment in var_be8947252ccd1331) {
            if(issubstr(attachment, "_ub_gl_smoke_")) {
              var_d02a3a6053af0838 = item.var_280e80414af5cabd ?? 0.1;
              break;
            }

            var_d02a3a6053af0838 = item.var_319af4bdf57f5b2f ?? 0.1;
          }
        }

        if(var_98f7b0d9701b51e7 > 0) {
          var_a965dfad792e80f0 = self getweaponammostock(weaponaltobj);
          addammo = isDefined(var_d02a3a6053af0838) ? var_d02a3a6053af0838 : max(1, var_98f7b0d9701b51e7 * var_64693abe4f97988f);
          var_be7a46a9aa22eff5 = int(min(var_a965dfad792e80f0 + addammo, var_98f7b0d9701b51e7));
          self setweaponammostock(weaponaltobj, var_be7a46a9aa22eff5);
        }

        if(var_fbbd9f6d8db91388 < var_e729f3166d7760ff) {
          addammo = isDefined(var_d02a3a6053af0838) ? var_d02a3a6053af0838 : max(1, var_e729f3166d7760ff * var_64693abe4f97988f);
          var_55be21aa1a6193db = int(min(var_fbbd9f6d8db91388 + addammo, var_e729f3166d7760ff));
          self setweaponammoclip(weaponaltobj, var_55be21aa1a6193db);
        }
      }
    }
  }

  return false;
}

function private function_87d214afcb21b724(itembundlename) {
  utility::callsharedfunc(#"hash_8a037cde6809e34c", #"hash_d0eb6ec4fdca3ecc", itembundlename);
}

function private function_cae232367db4d671(sparams) {
  if(isPlayer(sparams.eattacker) && !self.var_a13bed1ac47e1b2c && !level.gametypebundle.var_e8959b0d5b7cafad) {
    function_cb62072bbec9fa61(sparams.smeansofdeath, sparams.eattacker);
  }
}

function function_cb62072bbec9fa61(smeansofdeath, eattacker) {
  if(self.var_a13bed1ac47e1b2c || self.var_66f3cbed3259b86f || self.var_f895c28d17024434) {
    return;
  }

  unittype = self.unittype;
  origin = self.origin;
  angles = self.angles;
  aicategory = self.aicategory;
  var_8ba0342071539562 = self.var_57700436ec65d38c;
  var_3d166d714869e1c = spawnStruct();
  throttle::throttle_wait_in_queue(level.var_5c0e54cf574efbb5, var_3d166d714869e1c);
  n_round = zm_round_logic::function_c00961f92fc28240();
  var_cb3339676e766e86 = "zm_t10_items_lv1_ammo";

  switch (aicategory) {
    case #"hash_7b0e2f2ed84f34":
    case #"hash_8c089e813083e510":
      var_cb3339676e766e86 = "zm_t10_items_ammo_elite";
      break;
  }

  spawnoptions = common_item::function_65c7b093a7001815(origin);

  if(isDefined(level.var_597f31ee570896c0)) {
    self[[level.var_597f31ee570896c0]](spawnoptions, var_8ba0342071539562, self.origin);
  }

  itemsspawned = level common_item::function_38cde6a6acb68ea6(var_cb3339676e766e86, 1, spawnoptions);
}