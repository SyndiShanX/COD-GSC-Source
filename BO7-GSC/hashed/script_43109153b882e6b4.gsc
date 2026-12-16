/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_43109153b882e6b4.gsc
**********************************************/

#using scripts\mp\equipment;
#using scripts\mp\loot\common_item;

#namespace namespace_5cd3b17cc7cb290;

function function_b847a3344456118d() {
  common_item::function_4b30c091d3b04a25("lethal");
  common_item::function_84174b793b5fe9a7("lethal", #"use", &function_2eb6c3f2703e35e1);
  common_item::function_84174b793b5fe9a7("lethal", #"hash_7e229a719d57bfe1", &function_e294b0a684dbadf2);
  common_item::function_4b30c091d3b04a25("tactical");
  common_item::function_84174b793b5fe9a7("tactical", #"use", &function_2eb6c3f2703e35e1);
  common_item::function_84174b793b5fe9a7("tactical", #"hash_7e229a719d57bfe1", &function_e294b0a684dbadf2);
}

function function_e294b0a684dbadf2(itembundle, item, autouse, allowswap) {
  equipmentslot = function_14857141851a46e(common_item::function_16e8c106491eeaca(itembundle));
  currentequipment = equipment_mp::getcurrentequipment(equipmentslot);

  if(isDefined(currentequipment)) {
    if(autouse || !allowswap) {
      ammo = equipment_mp::getequipmentammo(currentequipment);

      if(currentequipment != itembundle.ref && ammo > 0) {
        return false;
      }
    }

    if(currentequipment == itembundle.ref) {
      ammo = equipment_mp::getequipmentammo(currentequipment);
      maxammo = equipment_mp::getequipmentmaxammo(currentequipment);
      return (ammo < maxammo);
    }
  }

  return true;
}

function function_2eb6c3f2703e35e1(itembundle, item, autouse, var_981c264073bf1154) {
  equipmentslot = function_14857141851a46e(common_item::function_16e8c106491eeaca(itembundle));
  currentequipment = equipment_mp::getcurrentequipment(equipmentslot);
  equipmentref = itembundle.ref;
  count = common_item::function_44eacd480abb5b94(item.count);

  if(isDefined(currentequipment)) {
    ammo = equipment_mp::getequipmentammo(currentequipment);
    maxammo = equipment_mp::getequipmentmaxammo(currentequipment);

    if(currentequipment == itembundle.ref) {
      if(ammo < maxammo) {
        count = ammo + count;
      } else {
        return true;
      }
    } else if(ammo > 0) {
      spawnoptions = common_item::function_b5f9898fe07a29f9(self);
      common_item::function_325e28c0fb65c36a(currentequipment, ammo, spawnoptions);
    }
  }

  equipment_mp::giveequipment(equipmentref, equipmentslot);
  equipment_mp::setequipmentammo(equipmentref, count);
  return false;
}

function function_fb733bc79550c91a(slot) {
  lootid = 0;
  quantity = 0;
  currentequipment = equipment_mp::getcurrentequipment(slot);

  if(isDefined(currentequipment)) {
    lootid = common_item::items_getlootidfromref(currentequipment);
    quantity = equipment_mp::getequipmentammo(currentequipment);
  }

  return [lootid, quantity];
}

function function_14857141851a46e(item_type) {
  switch (item_type) {
    case #"hash_339227cb650975db":
      return "primary";
    case #"hash_850999d7864fa3b4":
      return "secondary";
  }
}