/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_17fba692339e28db.gsc
**********************************************/

#using scripts\mp\loot\common_inventory.gsc;
#using script_1ad67fd5a48925d;
#using script_3b47f32d2aedd4e2;
#using scripts\mp\loot\common_item_database.gsc;
#using scripts\mp\loot\common_inventory_groups.gsc;
#using script_6276e85e5a96fa38;
#using scripts\common\system;
#using scripts\mp\armor;
#using scripts\mp\loot\common_item;

#namespace item_backpack;

function private autoexec __init__system__() {
  system::register(#"item_backpack", #"common_item", &function_77d8eaa98a921add, undefined);
}

function function_77d8eaa98a921add() {
  if(!common_item::items_isenabled()) {
    return;
  }

  level.var_3fa48f8ded6ca144 = [];
  level.var_3fa48f8ded6ca144["wz_consumable_satchel_armor"] = 0;
  level.var_3fa48f8ded6ca144["wz_consumable_satchel_ammo"] = 1;
  level.var_3fa48f8ded6ca144["wz_consumable_satchel_equipment"] = 2;
  level.var_3fa48f8ded6ca144["wz_consumable_satchel_killstreak"] = 3;
  common_item::function_4b30c091d3b04a25("backpack");
  common_item::function_84174b793b5fe9a7("backpack", #"use", &use_item_backpack);
  common_item::function_84174b793b5fe9a7("backpack", #"canautouse", &function_120cfe3dbed5f028);
  common_item::function_84174b793b5fe9a7("backpack", #"hash_9e49dfaa7c147654", &function_64134770726cfa85);
  common_item::function_84174b793b5fe9a7("backpack", #"hash_3b20384273982dc8", &function_d25e766d7774e5d);
  common_item::function_84174b793b5fe9a7("backpack", #"hash_3a8f206ff8490fd2", &function_c5e52fc7ce3c9f51);
  common_item::function_84174b793b5fe9a7("backpack", #"database_additem", &function_2c7a837d70afd3dc);
  common_item::function_4b30c091d3b04a25("backpack_upgrade");
  common_item::function_84174b793b5fe9a7("backpack_upgrade", #"use", &function_b3114f6ae4a1f22f);
  common_item::function_84174b793b5fe9a7("backpack_upgrade", #"hash_9e49dfaa7c147654", &function_6cf396a9205c798e);
  common_item::function_84174b793b5fe9a7("backpack_upgrade", #"hash_3a8f206ff8490fd2", &function_44ff74baae657d12);
  common_item::function_84174b793b5fe9a7("backpack_upgrade", #"hash_f813bdc63d43bd77", &function_e85ecd2bcd77e7a4);
  common_item::function_84174b793b5fe9a7("backpack_upgrade", #"database_additem", &function_fbd96eca1059d379);
  level.var_31d0e19b5cba5c30 = getdvarint(@ "hash_b9ad64318ad3dd83", 0) == 1;
}

function use_item_backpack(item_bundle, item, autouse, var_981c264073bf1154) {
  assert(isDefined(item_bundle) && common_item::function_16e8c106491eeaca(item_bundle) == "<dev string:x24>");
  common_inventory::function_4e7fa885e76e773e(function_cc7ccaef9adc582b(item_bundle), item_bundle);
  self.var_10c42a98edec6d14 = item.type;
  self.var_7ef1c7c994f9172b = item_bundle.ref;
  common_inventory::function_53c2eff14977db64();
  self setclientomnvar("backpack_lootid", common_item::function_779887309ec71dfe(item_bundle));
  function_dafbda061f5fa101();
  return item.count - 1;
}

function function_b3114f6ae4a1f22f(item_bundle, item, autouse, var_981c264073bf1154) {
  assert(isDefined(item_bundle) && common_item::function_16e8c106491eeaca(item_bundle) == "<dev string:x2d>");

  if(!isDefined(self.var_e2c0a1247ab3f471)) {
    self.var_e2c0a1247ab3f471 = spawnStruct();
    self.var_e2c0a1247ab3f471.var_9f469e8d2bc259d = [];
    self.var_e2c0a1247ab3f471.var_60e1dc4bd150b3a2 = [];
  }

  var_59bcc579e74b2634 = bots_util::function_deef484b5b3a3977() && (isbot(self) || isautopilot(self));
  self.var_e2c0a1247ab3f471.var_60e1dc4bd150b3a2[item_bundle.ref] = [];

  if(var_59bcc579e74b2634) {
    self function_ae183ea66a08a430(item_bundle.ref, 1);
  }

  var_9973044aa09b9f8a = 0;

  foreach(var_8ce77704bfbe461c in item_bundle.var_9f512e71af74e61d) {
    itemtype = getscriptbundlefieldvalue(var_8ce77704bfbe461c.loottype, #"typeref");

    if(itemtype == "ammo") {
      foreach(ammoref, spawncount in level.var_d157a47d96f8c663) {
        if(!isDefined(self.var_e2c0a1247ab3f471.var_9f469e8d2bc259d[ammoref])) {
          self.var_e2c0a1247ab3f471.var_9f469e8d2bc259d[ammoref] = 0;
        }

        var_bd9803328d40456c = spawncount * var_8ce77704bfbe461c.value;
        self.var_e2c0a1247ab3f471.var_9f469e8d2bc259d[ammoref] += var_bd9803328d40456c;
        self.var_e2c0a1247ab3f471.var_60e1dc4bd150b3a2[item_bundle.ref][ammoref] = var_bd9803328d40456c;

        if(var_59bcc579e74b2634) {
          self function_31ea9e1ebe399933(ammoref, self.var_e2c0a1247ab3f471.var_9f469e8d2bc259d[ammoref]);
        }
      }
    } else {
      if(!isDefined(self.var_e2c0a1247ab3f471.var_9f469e8d2bc259d[itemtype])) {
        self.var_e2c0a1247ab3f471.var_9f469e8d2bc259d[itemtype] = 0;
      }

      self.var_e2c0a1247ab3f471.var_9f469e8d2bc259d[itemtype] += var_8ce77704bfbe461c.value;
      self.var_e2c0a1247ab3f471.var_60e1dc4bd150b3a2[item_bundle.ref][itemtype] = var_8ce77704bfbe461c.value;

      if(var_59bcc579e74b2634) {
        self function_31ea9e1ebe399933(itemtype, self.var_e2c0a1247ab3f471.var_9f469e8d2bc259d[itemtype]);
      }
    }

    if(var_8ce77704bfbe461c.var_65859501bbd1e73f && !level.var_31d0e19b5cba5c30) {
      var_9973044aa09b9f8a = armor::function_22290101992e4874();
    }

    if(isDefined(var_8ce77704bfbe461c.initialgrant)) {
      callbackfunc = common_item::function_c6f3ef3dcb4c55c0(itemtype, #"hash_ec0d0fe4f16ad4e");

      if(isDefined(callbackfunc)) {
        self[[callbackfunc]](var_8ce77704bfbe461c.initialgrant);
        continue;
      }

      assertmsg("<dev string:x3e>" + itemtype + "<dev string:x69>");
    }
  }

  if(item_bundle.ref == "wz_consumable_satchel_ammo") {
    self setclientomnvar("ui_loot_backpack_type", 2);
  }

  packedids = function_92a1ba54cdebe830();
  self setclientomnvar("backpack_upgrade_ids", packedids);
  item_armor::function_c9053a543fb86d25();

  if(var_9973044aa09b9f8a > 0) {
    common_item::function_47324f290423b2d1(level.armorbundlename, self.origin, item.origin, var_9973044aa09b9f8a);
  }

  return item.count - 1;
}

function function_120cfe3dbed5f028(item_bundle, item, auto_use, allow_swap) {
  assert(isDefined(item_bundle) && common_item::function_16e8c106491eeaca(item_bundle) == "<dev string:x24>");
  return false;
}

function function_64134770726cfa85(item_bundle, item, auto_use, allow_swap) {
  assert(isDefined(item_bundle) && common_item::function_16e8c106491eeaca(item_bundle) == "<dev string:x24>");
  return self.var_10c42a98edec6d14 != item.type;
}

function private function_14aaeb2e1a0970c6(bundleref) {
  return isDefined(self.var_e2c0a1247ab3f471.var_60e1dc4bd150b3a2[bundleref]);
}

function function_6cf396a9205c798e(item_bundle, item, auto_use, allow_swap) {
  assert(isDefined(item_bundle) && common_item::function_16e8c106491eeaca(item_bundle) == "<dev string:x2d>");
  return !function_14aaeb2e1a0970c6(item_bundle.ref);
}

function function_d25e766d7774e5d(params) {
  if(isDefined(self.var_10c42a98edec6d14)) {
    name = common_item_database::function_ca9ca606e66b5911(self.var_10c42a98edec6d14);

    if(isDefined(name)) {
      return {
        #count: 1, #name: name
      };
    }
  }
}

function function_dafbda061f5fa101() {
  currentbackpack = function_d25e766d7774e5d().name ?? level.var_59c79945f4388ec9;

  if(!currentbackpack) {
    backpack::detachbag();
    return;
  }

  var_abd4b4c3288cc2c1 = level.var_71c3e6e95eb02352[currentbackpack];

  if(!isDefined(var_abd4b4c3288cc2c1)) {
    return;
  }

  backpack::attachbag(var_abd4b4c3288cc2c1);
}

function function_478a221971ec5e56(params) {
  foundref = undefined;

  foreach(upgraderef, index in level.var_3fa48f8ded6ca144) {
    if(params.index == index) {
      foundref = upgraderef;
      break;
    }
  }

  if(!function_14aaeb2e1a0970c6(foundref)) {
    return;
  }

  name = common_item_database::function_a4f0a21951180013(foundref);

  if(isDefined(name)) {
    return {
      #quantity: 1, #itembundlename: name, #ref: foundref
    };
  }
}

function function_c5e52fc7ce3c9f51(params) {
  var_8fb8e1fb220cca48 = function_d25e766d7774e5d(params);

  if(params.beingreplaced) {
    return var_8fb8e1fb220cca48;
  }

  if(isDefined(var_8fb8e1fb220cca48)) {
    common_inventory::function_4e7fa885e76e773e(common_inventory::function_538786216800afe9());
    self.var_10c42a98edec6d14 = undefined;
    self.var_7ef1c7c994f9172b = undefined;
    common_inventory::function_53c2eff14977db64();
    self setclientomnvar("backpack_lootid", 0);
  }

  function_dafbda061f5fa101();
  return var_8fb8e1fb220cca48;
}

function function_44ff74baae657d12(params) {
  var_8fb8e1fb220cca48 = function_478a221971ec5e56(params);

  if(params.beingreplaced) {
    return var_8fb8e1fb220cca48;
  }

  if(isDefined(var_8fb8e1fb220cca48)) {
    var_59bcc579e74b2634 = bots_util::function_deef484b5b3a3977() && (isbot(self) || isautopilot(self));

    foreach(itemtype, value in self.var_e2c0a1247ab3f471.var_60e1dc4bd150b3a2[var_8fb8e1fb220cca48.ref]) {
      capacity = self.var_e2c0a1247ab3f471.var_9f469e8d2bc259d[itemtype];
      var_88a8ce5257752f08 = int(max(capacity - value, 0));
      self.var_e2c0a1247ab3f471.var_9f469e8d2bc259d[itemtype] = var_88a8ce5257752f08 == 0 ? undefined : var_88a8ce5257752f08;

      if(var_59bcc579e74b2634) {
        self function_31ea9e1ebe399933(itemtype, var_88a8ce5257752f08);
      }
    }

    self.var_e2c0a1247ab3f471.var_60e1dc4bd150b3a2[var_8fb8e1fb220cca48.ref] = undefined;

    if(var_59bcc579e74b2634) {
      self function_ae183ea66a08a430(var_8fb8e1fb220cca48.ref, 0);
    }

    if(var_8fb8e1fb220cca48.ref == "wz_consumable_satchel_ammo") {
      self setclientomnvar("ui_loot_backpack_type", 1);
    }

    packedids = function_92a1ba54cdebe830();
    self setclientomnvar("backpack_upgrade_ids", packedids);
  }

  item_armor::function_c9053a543fb86d25();
  return var_8fb8e1fb220cca48;
}

function function_e85ecd2bcd77e7a4(backpackindex) {
  self.var_e2c0a1247ab3f471 = undefined;
  var_59bcc579e74b2634 = bots_util::function_deef484b5b3a3977() && (isbot(self) || isautopilot(self));

  if(var_59bcc579e74b2634) {
    self function_82583df0e48e5537();
  }

  item_armor::function_c9053a543fb86d25();
  self setclientomnvar("ui_loot_backpack_type", 1);
  self setclientomnvar("backpack_upgrade_ids", 0);
}

function function_cc7ccaef9adc582b(item_bundle) {
  if(isDefined(self.perks["specialty_trait_backpack_extra_slots"]) && isDefined(item_bundle.var_8e68df9684111673)) {
    groupbundle = common_inventory_groups::function_dffd0ba870098fc5(item_bundle.var_8e68df9684111673);
    return (common_inventory_groups::function_19a5a29f5cd0df45(groupbundle) ?? item_bundle.backpacksize);
  }

  if(isDefined(item_bundle.backpackgroup)) {
    groupbundle = common_inventory_groups::function_dffd0ba870098fc5(item_bundle.backpackgroup);
    return (common_inventory_groups::function_19a5a29f5cd0df45(groupbundle) ?? item_bundle.backpacksize);
  }

  return item_bundle.backpacksize;
}

function function_92a1ba54cdebe830() {
  var_36a0f1c9a3bec34a = 0;

  foreach(upgraderef, upgrade in self.var_e2c0a1247ab3f471.var_60e1dc4bd150b3a2) {
    bit = level.var_3fa48f8ded6ca144[upgraderef];

    if(isDefined(bit)) {
      var_36a0f1c9a3bec34a |= 1 << bit;
    }
  }

  return var_36a0f1c9a3bec34a;
}

function function_2c7a837d70afd3dc(itembundlename) {
  bundle = getscriptbundlefieldvalues(itembundlename, [#"hash_146dd41e6d0c890c", #"isbasebackpack"]);

  if(bundle.var_ab2df660ca22b8c5) {
    level.var_71c3e6e95eb02352[itembundlename] = bundle.var_ab2df660ca22b8c5;
  }

  if(bundle.isbasebackpack) {
    level.var_59c79945f4388ec9 = itembundlename;
  }
}

function function_fbd96eca1059d379(itembundlename) {
  var_9f512e71af74e61d = getscriptbundlefieldvalue(itembundlename, #"hash_3c9cb639d5cffeea");

  if(!isDefined(var_9f512e71af74e61d)) {
    bundlenamestring = getxhashsourcename(itembundlename);

    if(!isDefined(bundlenamestring)) {
      itembundle = common_item::function_90c3e0c1fd55d6b6(itembundlename);
      bundlenamestring = itembundle.ref;
    }

    assertmsg("<dev string:x8f>" + bundlenamestring + "<dev string:xba>");

    return;
  }

  foreach(var_8ce77704bfbe461c in var_9f512e71af74e61d) {
    itemtype = getscriptbundlefieldvalue(var_8ce77704bfbe461c.loottype, #"typeref");

    if(itemtype == "ammo") {
      foreach(ammoref, spawncount in level.var_d157a47d96f8c663) {
        var_bd9803328d40456c = spawncount * var_8ce77704bfbe461c.value;
        level.var_e2c0a1247ab3f471[ammoref] = var_bd9803328d40456c;
      }

      continue;
    }

    level.var_e2c0a1247ab3f471[itemtype] = var_8ce77704bfbe461c.value;
  }
}