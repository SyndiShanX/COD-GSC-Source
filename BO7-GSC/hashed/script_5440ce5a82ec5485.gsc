/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5440ce5a82ec5485.gsc
**********************************************/

#using script_1ade2fa7cae9593d;
#using script_50bca8faff139478;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\equipment;
#using scripts\mp\loot\common_item;

#namespace item_equipment;

function private autoexec __init__system__() {
  system::register(#"item_equipment", #"common_item", &function_b847a3344456118d, undefined);
}

function function_b847a3344456118d() {
  if(!common_item::items_isenabled()) {
    return;
  }

  if(isDefined(level.var_3af6d17dcacde516)) {
    [[level.var_3af6d17dcacde516]]();
    return;
  }

  common_item::function_4b30c091d3b04a25("lethal");
  common_item::function_84174b793b5fe9a7("lethal", #"use", &use_equipment);
  common_item::function_84174b793b5fe9a7("lethal", #"hash_7e229a719d57bfe1", &function_d626232f300ceace);
  common_item::function_84174b793b5fe9a7("lethal", #"hash_3b20384273982dc8", &function_e9df1741d677f1bb);
  common_item::function_84174b793b5fe9a7("lethal", #"hash_3a8f206ff8490fd2", &remove_current_lethal);
  common_item::function_84174b793b5fe9a7("lethal", #"bundlenamefromlootid", &function_b0aeb46b6ba652ce);
  common_item::function_4b30c091d3b04a25("tactical");
  common_item::function_84174b793b5fe9a7("tactical", #"use", &use_equipment);
  common_item::function_84174b793b5fe9a7("tactical", #"hash_7e229a719d57bfe1", &function_d626232f300ceace);
  common_item::function_84174b793b5fe9a7("tactical", #"hash_3b20384273982dc8", &function_c6a7cabfb1d70632);
  common_item::function_84174b793b5fe9a7("tactical", #"hash_3a8f206ff8490fd2", &remove_current_tactical);
  common_item::function_84174b793b5fe9a7("tactical", #"bundlenamefromlootid", &function_b0aeb46b6ba652ce);
  common_item::function_84174b793b5fe9a7("tactical", #"hash_bbbee9a6b48de857", &function_c1153b41bc916961);
  utility::registersharedfunc(#"game", #"dropitem_equipment_lethal", &function_9284c2e247c9ac39);

  if(!isDefined(level.var_6b152f29f8944b74)) {
    level.var_6b152f29f8944b74 = &function_977e49cde3cbd864;
  }
}

function function_c877e2896418fa3e(currentequipment, newequipment) {
  if(currentequipment == newequipment) {
    return 1;
  } else if(utility::issharedfuncdefined(#"game", #"hash_f6616377f8919cc4")) {
    return [[utility::getsharedfunc(#"game", #"hash_f6616377f8919cc4")]](currentequipment, newequipment);
  }

  return 0;
}

function function_d626232f300ceace(itembundle, item, autouse, allowswap) {
  equipmentslot = function_14857141851a46e(common_item::function_16e8c106491eeaca(itembundle));
  currentequipment = equipment_mp::getcurrentequipment(equipmentslot);

  if(!isDefined(currentequipment) && autouse && level.gametypebundle.var_8226917cb16499e6) {
    return true;
  }

  if(isDefined(currentequipment)) {
    var_f38a66b01ff221c1 = function_c877e2896418fa3e(currentequipment, itembundle.ref);

    if(autouse && !var_f38a66b01ff221c1) {
      return false;
    }

    if(var_f38a66b01ff221c1) {
      ammo = equipment_mp::getequipmentammo(currentequipment);
      maxammo = equipment_mp::getequipmentmaxammo(currentequipment);
      return (ammo < maxammo);
    }
  }

  return false;
}

function use_equipment(itembundle, item, autouse, var_981c264073bf1154) {
  var_9bbd26cfd0cde740 = function_14857141851a46e(common_item::function_16e8c106491eeaca(itembundle));
  var_f4b0a2a06524db11 = itembundle.ref;
  var_3b70db2e052ec282 = common_item::function_974a788b833e282b(item);
  var_550fc828bcda6dbc = equipment_mp::getequipmentmaxammo(var_f4b0a2a06524db11, var_9bbd26cfd0cde740);
  var_862c75e398f063b9 = 0;
  var_81cb4c86e0b928b2 = equipment_mp::getcurrentequipment(var_9bbd26cfd0cde740);
  var_f38a66b01ff221c1 = function_c877e2896418fa3e(var_81cb4c86e0b928b2, var_f4b0a2a06524db11);
  var_a34a4a722e352a9e = var_81cb4c86e0b928b2;

  if(isDefined(var_81cb4c86e0b928b2) && var_f38a66b01ff221c1) {
    var_f09b72d01267fc3f = equipment_mp::getequipmentammo(var_81cb4c86e0b928b2);
    var_3b70db2e052ec282 += var_f09b72d01267fc3f;
  }

  if(var_3b70db2e052ec282 > var_550fc828bcda6dbc) {
    var_862c75e398f063b9 = var_3b70db2e052ec282 - var_550fc828bcda6dbc;
    var_3b70db2e052ec282 = var_550fc828bcda6dbc;
  }

  variantid = undefined;

  if(isDefined(self.var_8cf9648fae56099c)) {
    variantid = self.var_8cf9648fae56099c[var_f4b0a2a06524db11];
  }

  if(!isDefined(var_81cb4c86e0b928b2) || !var_f38a66b01ff221c1) {
    equipment_mp::giveequipment(var_f4b0a2a06524db11, var_9bbd26cfd0cde740, undefined, variantid);
    var_a34a4a722e352a9e = var_f4b0a2a06524db11;
  }

  if(itembundle.var_2b0a27d4be7d298b) {
    var_3b70db2e052ec282 = 1;
    var_862c75e398f063b9 = 0;
    var_1e85e11349b64813 = equipment_mp::getcallback(var_f4b0a2a06524db11, "equipmentDurabilitySet");

    if(isDefined(var_1e85e11349b64813)) {
      self thread[[var_1e85e11349b64813]](item.count);
    }
  }

  equipment_mp::setequipmentammo(var_a34a4a722e352a9e, var_3b70db2e052ec282);
  callback::callback(#"hash_c481ae16c77ea84b", {
    #ammo: var_3b70db2e052ec282, #ref: var_a34a4a722e352a9e, #slot: var_9bbd26cfd0cde740
  });
  self notify(#"hash_f3afbbb8bd22e17d");
  return var_862c75e398f063b9;
}

function function_14857141851a46e(itemtype) {
  switch (itemtype) {
    case #"hash_339227cb650975db":
      return "primary";
    case #"hash_850999d7864fa3b4":
      return "secondary";
  }
}

function function_ba3a484954eaadec(slot) {
  var_a34a4a722e352a9e = equipment_mp::getcurrentequipment(slot);

  if(isDefined(var_a34a4a722e352a9e)) {
    name = common_item_database::function_a4f0a21951180013(var_a34a4a722e352a9e);

    if(isDefined(name)) {
      durability = 0;
      itembundle = common_item::function_90c3e0c1fd55d6b6(name);

      if(itembundle.var_2b0a27d4be7d298b) {
        var_7e81aabe6ca3a45f = equipment_mp::getcallback(var_a34a4a722e352a9e, "equipmentDurabilityGet");

        if(isDefined(var_7e81aabe6ca3a45f)) {
          profilestart();
          durability = self[[var_7e81aabe6ca3a45f]]();
          profilestop();
        }
      }

      durability = durability == 0 ? undefined : durability;
      return {
        #durability: durability, #count: equipment_mp::getequipmentammo(var_a34a4a722e352a9e), #name: name
      };
    }
  }
}

function function_e9df1741d677f1bb(params) {
  return function_ba3a484954eaadec("primary");
}

function function_c6a7cabfb1d70632(params) {
  return function_ba3a484954eaadec("secondary");
}

function remove_current_lethal(params) {
  return remove_current("primary", params);
}

function remove_current_tactical(params) {
  return remove_current("secondary", params);
}

function remove_current(slot, params) {
  var_8fb8e1fb220cca48 = function_ba3a484954eaadec(slot);

  if(params.var_374a2fec695f49d8 || var_8fb8e1fb220cca48.count > 0) {
    currentref = equipment_mp::getcurrentequipment(slot);
    newcount = 0;

    if(params.count >= 0 && params.count <= var_8fb8e1fb220cca48.count) {
      newcount = var_8fb8e1fb220cca48.count - params.count;
    }

    var_37ff41a9be58a423 = 0;

    if(var_8fb8e1fb220cca48.durability >= 0) {
      var_37ff41a9be58a423 = var_8fb8e1fb220cca48.durability;
    }

    var_37ff41a9be58a423 = var_37ff41a9be58a423 == 0 ? undefined : var_37ff41a9be58a423;

    if(newcount == 0) {
      equipment_mp::takeequipment(slot);
    } else {
      equipment_mp::setequipmentammo(currentref, newcount);
    }

    return {
      #durability: var_37ff41a9be58a423, #count: var_8fb8e1fb220cca48.count - newcount, #name: var_8fb8e1fb220cca48.name
    };
  }
}

function function_9284c2e247c9ac39(quantity) {
  var_163d43f7c897290 = function_e9df1741d677f1bb();

  if(!isDefined(var_163d43f7c897290.name)) {
    return;
  }

  dropquantity = min(var_163d43f7c897290.count, quantity);

  if(dropquantity <= 0) {
    return;
  }

  spawnoptions = common_item::function_b5f9898fe07a29f9(self);
  common_item::function_61c2c0251e742ffd(var_163d43f7c897290.name, dropquantity, spawnoptions);
}

function function_c1153b41bc916961(params, var_8fb8e1fb220cca48) {
  var_9eefcc4457251a8c = params.count ?? var_8fb8e1fb220cca48.count;

  if(params.var_eb659d64b0476d5c === var_8fb8e1fb220cca48.ref || isDefined(var_8fb8e1fb220cca48.durability) && isDefined(params.count)) {
    var_9eefcc4457251a8c = 1;
  }

  return var_9eefcc4457251a8c;
}

function function_b0aeb46b6ba652ce(lootid) {
  blueprintindex = function_4d465a88a4c974d3(lootid);

  if(isDefined(blueprintindex) && blueprintindex != 0) {
    variantref = loot::function_f54ecb89dfab8e8c(lootid);
    baseref = equipment_mp::function_e7be0aab8fa729de(variantref);
    return level.commonitem.var_4d60369c227dcd1e[baseref];
  }

  return level.commonitem.var_47078f33898179f4[lootid];
}

function private function_977e49cde3cbd864(player, slot, ref) {
  thread function_7f67e0f9b0374138(player, slot, ref);
}

function private function_c152184acb935c40(ref) {
  return ref == "equip_c4";
}

function private function_7f67e0f9b0374138(player, slot, ref) {
  self notify(#"hash_82e33c81d4ddff6c");
  self endon(#"hash_82e33c81d4ddff6c");
  level endon(#"game_ended");
  player endon(#"disconnect");

  if(level.gametypebundle.var_fc1320d238ceacf7) {
    if(function_c152184acb935c40(ref)) {
      return;
    }

    while(player isthrowinggrenade() || player isgestureplaying()) {
      waitframe();
    }

    currentref = equipment_mp::getcurrentequipment(slot);
    bundle = equipment_mp::function_c90a9aa89b223dd7(currentref);

    if(currentref == ref) {
      if(player vehicle::is_in_vehicle() && bundle.var_68fab76d8d8dc6ce) {
        return;
      }

      player equipment_mp::takeequipment(slot);
    }
  }
}