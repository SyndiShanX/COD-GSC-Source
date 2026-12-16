/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_781de0ee4cd5153.gsc
*********************************************/

#using scripts\mp\br\gametypes\br_weapons.gsc;
#using script_376710f138a3aae7;
#using scripts\common\weapon;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace ftue_weapon;

function function_2b043353c56db43(weaponname, attachmentsstring, position, angles) {
  weapattachments = strtok(attachmentsstring, "+");
  weaponobj = weapon::buildweapon(weaponname, weapattachments, undefined, undefined, -1, undefined, undefined, undefined, 0);
  weaponinfostruct = spawnStruct();
  weaponinfostruct.ammoclipright = weaponclipsize(weaponobj);
  weaponinfostruct.ammoclipleft = weaponclipsize(weaponobj);
  weaponinfostruct.ammoclipalt = weaponclipsize(weaponobj);
  weaponinfostruct.ammostock = weaponmaxammo(weaponobj);
  spawnoptions = common_item::function_bc5ff2958b71a708(position, angles);
  weaponpickup = item_weapon::function_53da2af5697709f8(weaponobj, weaponinfostruct, spawnoptions);
  return weaponpickup;
}

function function_2d46aef28ae9a3de(ammoposition) {
  objweapon = level.player getcurrentweapon();
  weaponammotype = br_weapons::br_ammo_type_for_weapon(objweapon);
  spawnedammo = spawnscriptable(weaponammotype, ammoposition);
  return spawnedammo;
}

function function_ee6218ff39f233ea(var_32c7fe63bd4d1ee1) {
  self endon(#"death");
  self endon(#"disconnect");

  while(!self isreloading()) {
    waitframe();
  }

  self[[var_32c7fe63bd4d1ee1]]();
}

function function_f17ccf5633ebd537() {
  firstweapon = inventory::getfirstprimaryweapon();

  if(isDefined(firstweapon) && firstweapon.basename != "iw9_me_fists_mp") {
    return true;
  }

  return false;
}