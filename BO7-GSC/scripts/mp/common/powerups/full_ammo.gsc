/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\powerups\full_ammo.gsc
****************************************************/

#using script_16ea1b94f0f381b3;
#using script_734dce84c468439b;
#using scripts\common\powerups;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\equipment;

#namespace full_ammo;

function autoexec main() {
  if(getdvarint(@ "hash_39efbbcf50eaa5", 0)) {
    return;
  }

  function_c74d81fde7dc0e93();
}

function function_c74d81fde7dc0e93() {
  powerups::register_powerup("full_ammo", &function_bc9950cc826d680f, &function_221d39e8091d9b86, &function_10ea51ee8ff1a4f5);
}

function function_bc9950cc826d680f(str_powerup, ent_powerup) {
  a_players = powerups::function_d9e236f6cd5a99a4(str_powerup);

  foreach(player in a_players) {
    if(!player val::get("allow_full_ammo_powerup")) {
      continue;
    }

    player function_cf46f312587658ee();
    player thread namespace_9d8e359c3b1041e5::showpoweruphudsharedfunc(str_powerup);
  }

  level notify(#"zmb_max_ammo_level");
}

function function_221d39e8091d9b86() {
  if(utility::issharedfuncdefined(#"powerup_full_ammo", #"should_drop")) {
    return utility::callsharedfunc(#"powerup_full_ammo", #"should_drop");
  }

  root = powerups::function_8ee77fc699f9d8c3();
  return root.var_e976cc211ff8126 == 0;
}

function function_10ea51ee8ff1a4f5(chance, context) {
  if(utility::issharedfuncdefined(#"powerup_full_ammo", #"hash_e4345b51bb8f8242")) {
    return utility::callsharedfunc(#"powerup_full_ammo", #"hash_e4345b51bb8f8242", chance, context);
  }

  return chance;
}

function function_cf46f312587658ee() {
  if(utility::issharedfuncdefined(#"powerup_full_ammo", #"give_ammo")) {
    utility::callsharedfunc(#"powerup_full_ammo", #"give_ammo");
    return;
  }

  weapons = self getweaponslistprimaries();
  var_482e9999b75ed3d8 = istrue(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_z_mod", #"z_mod_pack_mule"));

  foreach(weapon in weapons) {
    if(!weapon::iskillstreakweapon(weapon)) {
      max_ammo = utility::get_max_stock_ammo(weapon, var_482e9999b75ed3d8);
      self setweaponammostock(weapon, max_ammo);
      self cancelreload();
      var_83e55048826dcd05 = self getweaponammoclip(weapon);
      var_b11feea92c35d08e = weaponclipsize(weapon);

      if(var_83e55048826dcd05 < var_b11feea92c35d08e) {
        self setweaponammoclip(weapon, weaponclipsize(weapon));
      }

      if(weapon::isakimbo(weapon)) {
        if(!isDefined(lefthandquantity)) {
          lefthandquantity = weaponclipsize(weapon);
        }

        self setweaponammoclip(weapon, lefthandquantity, "left");
      }

      if(weapon.hasalternate && !weapon::function_33e74163843b348e(weapon)) {
        weaponaltobj = weapon getaltweapon();
        max_ammo = utility::get_max_stock_ammo(weaponaltobj, var_482e9999b75ed3d8);
        self setweaponammostock(weaponaltobj, max_ammo);
        var_83e55048826dcd05 = self getweaponammoclip(weaponaltobj);
        var_b11feea92c35d08e = weaponclipsize(weaponaltobj);

        if(var_83e55048826dcd05 < var_b11feea92c35d08e) {
          self setweaponammoclip(weaponaltobj, weaponclipsize(weaponaltobj));
        }
      }
    }
  }

  var_34c4dd9d4544b3b1 = equipment_mp::getcurrentequipment("primary");
  var_382c92ced2f61c35 = equipment_mp::getequipmentmaxammo(var_34c4dd9d4544b3b1);
  equipment_mp::setequipmentammo(var_34c4dd9d4544b3b1, var_382c92ced2f61c35, var_382c92ced2f61c35);
  var_d1a0fa1d6b601ee1 = equipment_mp::getcurrentequipment("secondary");
  var_f9720a7bbc3dc8a5 = equipment_mp::getequipmentmaxammo(var_d1a0fa1d6b601ee1);
  equipment_mp::setequipmentammo(var_d1a0fa1d6b601ee1, var_f9720a7bbc3dc8a5, var_f9720a7bbc3dc8a5);
  self notify(#"zmb_max_ammo");
}