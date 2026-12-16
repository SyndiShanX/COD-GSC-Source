/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2c937b3e8ba10a4d.gsc
**********************************************/

#using scripts\mp\loot\common_item;

#namespace namespace_db8c5801116b7d52;

function function_5799dc3336ba7d41() {
  common_item::function_4b30c091d3b04a25("ammo");
  common_item::function_84174b793b5fe9a7("ammo", #"use", &function_8bd793b0e49846d8);
  common_item::function_84174b793b5fe9a7("ammo", #"hash_7e229a719d57bfe1", &function_380b1678c9f2110);
}

function function_380b1678c9f2110(var_f35ca3abacda4f11, item, auto_pickup, var_a0f59cb55797bb59) {
  foreach(primary_weapon in self.primaryweapons) {
    if(primary_weapon.inventorytype == "primary" && !primary_weapon.ismelee) {
      current_ammo = self getweaponammostock(primary_weapon);

      if(current_ammo < primary_weapon.maxammo) {
        return true;
      }
    }
  }

  return false;
}

function function_8bd793b0e49846d8(var_f35ca3abacda4f11, item, autouse, var_981c264073bf1154) {
  foreach(primary_weapon in self.primaryweapons) {
    if(primary_weapon.inventorytype == "primary" && !primary_weapon.ismelee) {
      ammoamount = item.count ?? 20;
      maxammo = primary_weapon.maxammo;
      var_8bb1b2bde27b267c = maxammo * ammoamount / 100;
      var_da5b372f327ba5dd = self getweaponammostock(primary_weapon);
      var_8bb1b2bde27b267c = var_da5b372f327ba5dd + var_8bb1b2bde27b267c;
      var_8bb1b2bde27b267c = clamp(var_8bb1b2bde27b267c, 0, maxammo);
      self setweaponammostock(primary_weapon, int(var_8bb1b2bde27b267c));
    }
  }

  return false;
}