/*********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\loot\common_instance_inventory.gsc
*********************************************************/

#using scripts\mp\loot\common_inventory.gsc;
#using script_1937f17b21d2cfb9;
#using script_1ade2fa7cae9593d;
#using script_2bf5529af94c9a0;
#using scripts\mp\currency.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\loot\common_item_database.gsc;
#using scripts\mp\loot\common_inventory_groups.gsc;
#using script_5fcd2d34484df23e;
#using script_77f7bab3424bb943;
#using script_bc9158c8b87c0b1;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\challenges;
#using scripts\mp\class;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\operator;

#namespace namespace_8847b452ba111ea8;

function init() {
  if(!isenabled()) {
    return;
  }

  if(!level.var_8671749938fb45db && !getdvarint(@ "ob_sm_reload", 0)) {
    function_5efeefe42cb80e59(1);
  }

  function_94ca2f60d212be9f();
  callback::add(#"player_connect", &onplayerconnect);
  callback::add(#"player_spawned", &onplayerspawned);
  callback::add(#"player_disconnect", &onplayerdisconnect);
  utility::registersharedfunc(#"instanceinventory", #"isenabled", &isenabled);
  utility::registersharedfunc(#"instanceinventory", #"inventoryisvalid", &inventoryisvalid);
  utility::registersharedfunc(#"instanceinventory", #"hash_10edfd81317fb1b4", &function_f40306de6384b50);
  utility::registersharedfunc(#"instanceinventory", #"hash_4cd131c09ba7529a", &function_834357b6721a42ff);
  utility::registersharedfunc(#"instanceinventory", #"hash_22f8ae7cbaae85d7", &function_f33e3fa40fc0faf2);

  if(function_810ff28b87bdefcc()) {
    utility::registersharedfunc(#"instanceinventory", #"getactiveoperatorlootid", &function_9e0fd7c396c4ab1b);
    utility::registersharedfunc(#"instanceinventory", #"getactiveoperatorskinlootid", &function_28900b4cd4bb46d2);
    utility::registersharedfunc(#"instanceinventory", #"getactiveoperatorexecutionlootid", &function_d549c4f3d148fd19);
    utility::registersharedfunc(#"player", #"hash_c631568a218d88a6", &function_71d5424a56326d82);
    utility::registersharedfunc(#"player", #"hash_3f6034cbc65791c3", &function_4cf88b6754916a38);
    utility::registersharedfunc(#"rank", #"hash_6aead767a74875f5", &function_8d761e58e114e5c4);
  }

  thread function_6e270c527f88639a();

  level.var_dd675d2bd46d6e5f = function_21b3e0d31a0e475e();
}

function function_21b3e0d31a0e475e() {
  var_dd675d2bd46d6e5f = [];
  var_dd675d2bd46d6e5f["Cash"] = 0;
  var_dd675d2bd46d6e5f["Synthetics"] = 2;
  var_dd675d2bd46d6e5f["Electronics"] = 4;
  var_dd675d2bd46d6e5f["Chemicals"] = 3;
  var_dd675d2bd46d6e5f["Metals"] = 1;
  var_dd675d2bd46d6e5f["RareMetals"] = 5;
  return var_dd675d2bd46d6e5f;
}

function function_4e9663fa969f9a97(classindex) {
  tablename = level.classtablename;
  operator = class::function_1446f6ac59acb34a(tablename, 1).operator;
  return operator;
}

function function_f3d18ca2f6800bfe(classindex) {
  tablename = level.classtablename;
  operator = class::function_1446f6ac59acb34a(tablename, 1).operator;
  skin = operator::function_447fce2531e40d0e(operator);
  return skin;
}

function isenabled() {
  if(!isDefined(level.instanceinventoryenabled)) {
    if(getdvarint(@ "online_is_devmapping", 0)) {
      level.instanceinventoryenabled = 0;
      println("<dev string:x24>");
    } else {
      level.instanceinventoryenabled = isDefined(level.gamemodebundle) ? istrue(level.gamemodebundle.var_b1e6ec706428fa46) : 0;
    }
  }

  return level.instanceinventoryenabled;
}

function function_9003ead622d55c1c() {
  return level.gamemodebundle.var_8ce969c710598bce;
}

function function_4e5bcac59dca0bd() {
  if(!isDefined(level.var_4e5bcac59dca0bd)) {
    level.var_4e5bcac59dca0bd = getdvarint(@ "hash_6da7630c95f567aa", 1);
  }

  return level.var_4e5bcac59dca0bd;
}

function function_b1b5b47fe399f1e7(keeploot) {
  self.var_ccf86e5648a4b600 = keeploot;
}

function function_e29d054f46b7548f() {
  return istrue(self.var_ccf86e5648a4b600);
}

function private function_94ca2f60d212be9f() {
  if(isDefined(level.gamemodebundle) && level.gamemodebundle.var_ed590077848588c2) {
    scriptbundle = getscriptbundle(level.gamemodebundle.var_ed590077848588c2);
  }

  if(isDefined(scriptbundle)) {
    level.var_dbfa02b2281d0b30 = [];

    if(scriptbundle.locationdata.size > 0 && scriptbundle.locationdata[0].instanceslots.size > 0) {
      foreach(locationdata in scriptbundle.locationdata) {
        foreach(instanceslot in locationdata.instanceslots) {
          level.var_dbfa02b2281d0b30[instanceslot.ref] = instanceslot;
        }
      }

      return;
    }

    foreach(instanceslot in scriptbundle.instanceslots) {
      level.var_dbfa02b2281d0b30[instanceslot.ref] = instanceslot;
    }
  }
}

function function_28e60cf07393549d(var_85e0a8cff5331603) {
  if(!isDefined(level.var_dbfa02b2281d0b30)) {
    function_94ca2f60d212be9f();
  }

  return isDefined(level.var_dbfa02b2281d0b30[var_85e0a8cff5331603]);
}

function function_4c1e57c205fb4b91(player, var_85e0a8cff5331603, var_16e703d46e75b118 = 0) {
  instanceslot = function_6e525a83b773221(var_85e0a8cff5331603);

  if(isDefined(instanceslot)) {
    return player function_41f811caf4053d98(instanceslot.location, instanceslot.sublocation + var_16e703d46e75b118);
  }
}

function function_6e525a83b773221(var_85e0a8cff5331603) {
  if(!isDefined(level.var_dbfa02b2281d0b30)) {
    function_94ca2f60d212be9f();
  }

  if(isDefined(level.var_dbfa02b2281d0b30[var_85e0a8cff5331603])) {
    return level.var_dbfa02b2281d0b30[var_85e0a8cff5331603];
  }

  assert(0, "<dev string:x77>" + getxhashsourcename(var_85e0a8cff5331603) + "<dev string:xb1>");
}

function private inventoryisValid(player) {
  return player function_bcc29d70f0e86b37();
}

function private onplayerconnect(params) {
  self.var_eddebed5872b3b52 = [];
}

function private onplayerspawned(params) {
  if(!isPlayer(self) || isbot(self)) {
    return;
  }

  if(self.var_c72cb0043263a756) {
    return;
  }

  if(isDefined(self.primaryweapons)) {
    foreach(weapon in self.primaryweapons) {
      if(!isnullweapon(weapon) && isDefined(weapon) && isDefined(weapon.receiverblueprint) && isDefined(weapon.receiverblueprint.attachmentdata) && weapon.receiverblueprint.attachmentdata == "iw9_rec_mike4_v35") {
        itembundle = getscriptbundle("itemspawnentry:" + "ob_jup_item_ammomod_deadwire");

        if(isDefined(itembundle)) {
          item = spawnStruct();
          item.type = itembundle.scriptable;
          item.count = 1;
          item_upgrade::function_951e0669fdee416a(weapon, itembundle, item);
        }
      }
    }
  }

  common_inventory::function_1202b827227d4ad2();
  common_inventory::function_4e7fa885e76e773e(common_inventory::function_538786216800afe9());
  function_7784f775ef81d303();
  function_7db102f337c4fe73();

  if(self.classstruct && self.classstruct.backpackitems) {
    common_inventory::function_23e6c4f7cc3350d3(self.classstruct);
  }

  callback::add(#"player_item_drop", &function_db5d35a47ac2e15c);
  callback::add(#"player_item_pickup", &function_b3b00a69365acc69);

  if(hasomnvar("ui_wallet_amount")) {
    self setclientomnvar("ui_wallet_amount", function_d9382cb4b4fd3cfe());
  }

  self.var_c72cb0043263a756 = 1;
  callback::callback(#"hash_15947965d1eded7f", {});
}

function private function_7784f775ef81d303() {
  if(utility::issharedfuncdefined(#"instanceinventory", #"hash_b4203b4404eb0127")) {
    utility::callsharedfunc(#"instanceinventory", #"hash_b4203b4404eb0127", self);
    return;
  }

  if(!function_9003ead622d55c1c()) {
    return;
  }

  if(!isDefined(level.var_dcf14cc71588a322)) {
    level.var_dcf14cc71588a322 = 0;
  }

  if(!isDefined(self.var_1fa81a0e31f08222)) {
    self.var_1fa81a0e31f08222 = level.var_dcf14cc71588a322;
    level.var_dcf14cc71588a322 += 1;
  }

  var_549d5d76fc055575 = [];
  instanceslot = function_6e525a83b773221(#"primaryweapon");
  primaryweaponinstance = function_4c1e57c205fb4b91(self, #"primaryweapon");

  if(function_ae3907698ee6e6f1(primaryweaponinstance) && primaryweaponinstance.kind != 11) {
    var_549d5d76fc055575[var_549d5d76fc055575.size] = {
      #slotname: #"hash_95573b006ee1ee86", #instance: primaryweaponinstance, #sublocation: instanceslot.sublocation, #location: instanceslot.location
    };
  }

  instanceslot = function_6e525a83b773221(#"secondaryweapon");
  secondaryweaponinstance = function_4c1e57c205fb4b91(self, #"secondaryweapon");

  if(function_ae3907698ee6e6f1(secondaryweaponinstance) && secondaryweaponinstance.kind != 11) {
    var_549d5d76fc055575[var_549d5d76fc055575.size] = {
      #slotname: #"hash_95573c006ee1f039", #instance: secondaryweaponinstance, #sublocation: instanceslot.sublocation, #location: instanceslot.location
    };
  }

  instanceslot = function_6e525a83b773221(#"backpackweapon");
  var_1827e45669a6c403 = function_4c1e57c205fb4b91(self, #"backpackweapon");

  if(function_ae3907698ee6e6f1(var_1827e45669a6c403) && var_1827e45669a6c403.kind != 11) {
    var_549d5d76fc055575[var_549d5d76fc055575.size] = {
      #slotname: #"hash_bb118ed9439dfc4", #instance: var_1827e45669a6c403, #sublocation: instanceslot.sublocation, #location: instanceslot.location
    };
  }

  if(getdvarint(@ "hash_1b1ec093041f3814", 1) != 0) {
    var_3a5eefa6c4a5557c = [];
    ismaptomapinfil = istrue(utility::callsharedfunc(#"instanceinventory", #"ismaptomapinfil"));

    for(backpackindex = 0; backpackindex < common_inventory::function_7d8024a0beed38ae(); backpackindex++) {
      iteminstance = function_4c1e57c205fb4b91(self, #"backpackcontents", backpackindex);

      if(!function_ae3907698ee6e6f1(iteminstance) || iteminstance.kind != 17) {
        continue;
      }

      if(ismaptomapinfil) {
        continue;
      }

      var_fbd13e01aac60ff0 = function_9513862f69ec0498(15, iteminstance, 1);

      if(!isDefined(var_fbd13e01aac60ff0)) {
        self function_1fe0234f56138fe1(iteminstance.instanceid);
        assertmsg("<dev string:xb3>" + self.name + "<dev string:xda>" + iteminstance.instanceid + "<dev string:x100>" + iteminstance.lootid + "<dev string:x110>" + "<dev string:x162>");
        continue;
      }

      var_7fed4344e9606a07 = function_bc8e9ab9a89df0bf(iteminstance);

      if(var_7fed4344e9606a07.var_4a5a5bf2e8b42f6e > getsystemtime()) {
        self function_1fe0234f56138fe1(iteminstance.instanceid);
        assertmsg("<dev string:xb3>" + self.name + "<dev string:x1c1>" + iteminstance.instanceid + "<dev string:x200>");
        continue;
      }

      if(isDefined(var_3a5eefa6c4a5557c[var_fbd13e01aac60ff0])) {
        self function_1fe0234f56138fe1(iteminstance.instanceid);
        assertmsg("<dev string:xb3>" + self.name + "<dev string:xda>" + var_7fed4344e9606a07.instanceid + "<dev string:x241>" + var_3a5eefa6c4a5557c[var_fbd13e01aac60ff0] + "<dev string:x283>");
        continue;
      }

      itembundle = common_item::function_b202b16941992cca(iteminstance.lootid, [#"schematiccooldown"]);

      if(!itembundle.var_3862578f6218c48e) {
        continue;
      }

      newcooldown = getsystemtime() + itembundle.var_3862578f6218c48e;
      self function_86c4417b398dd00(var_7fed4344e9606a07.instanceid, int(newcooldown));
      var_3a5eefa6c4a5557c[var_fbd13e01aac60ff0] = var_7fed4344e9606a07.instanceid;

      function_661cb619c4f68d2(var_7fed4344e9606a07, self, "<dev string:x2a9>");
    }
  }

  var_3a5eefa6c4a5557c = [];
  self.var_e6495f88793f9119 = [];

  foreach(var_802ecd743c9856e0 in var_549d5d76fc055575) {
    var_fbd13e01aac60ff0 = function_9513862f69ec0498(15, var_802ecd743c9856e0.instance, 1);

    if(!isDefined(var_fbd13e01aac60ff0)) {
      continue;
    }

    var_7fed4344e9606a07 = function_77826520a07b6812(var_802ecd743c9856e0.instance);

    if(var_7fed4344e9606a07.var_4a5a5bf2e8b42f6e > getsystemtime()) {
      self function_1fe0234f56138fe1(var_802ecd743c9856e0.instance.instanceid);
      assertmsg("<dev string:xb3>" + self.name + "<dev string:x2cc>" + "<dev string:x31f>" + var_802ecd743c9856e0.instance.instanceid + "<dev string:x34e>");
      continue;
    }

    if(isDefined(var_3a5eefa6c4a5557c[var_fbd13e01aac60ff0])) {
      self function_1fe0234f56138fe1(var_802ecd743c9856e0.instance.instanceid);
      assertmsg("<dev string:xb3>" + self.name + "<dev string:x350>" + "<dev string:x3b5>" + var_3a5eefa6c4a5557c[var_fbd13e01aac60ff0] + "<dev string:x3d6>" + var_802ecd743c9856e0.instance.instanceid + "<dev string:x34e>");
      continue;
    }

    function_a568f4d2f7413a60([1], [self.var_1fa81a0e31f08222], var_802ecd743c9856e0.instance, 0);
    var_802ecd743c9856e0.instance = self function_41f811caf4053d98(var_802ecd743c9856e0.location, var_802ecd743c9856e0.sublocation);
    self.var_e6495f88793f9119[self.var_e6495f88793f9119.size] = var_802ecd743c9856e0.instance;

    if(isDefined(var_802ecd743c9856e0.slotname)) {
      self.var_eddebed5872b3b52[var_802ecd743c9856e0.slotname] = {
        #var_399f8f1ed1aefa0: function_dba82bdee30f1799(var_802ecd743c9856e0.instance.var_c11bbd62e8f23645), #secure: function_dba82bdee30f1799(var_802ecd743c9856e0.instance.metadata)
      };
    }

    var_3a5eefa6c4a5557c[var_fbd13e01aac60ff0] = var_802ecd743c9856e0.instance.instanceid;

    function_661cb619c4f68d2(var_802ecd743c9856e0.instance, self, "<dev string:x3fb>");
  }
}

function private function_7db102f337c4fe73() {
  if(utility::callsharedfunc(#"dmz", #"hash_8ba44ea29695fe01", self)) {
    return;
  }

  if(utility::issharedfuncdefined(#"instanceinventory", #"hash_4b6cf455b07fc7a7")) {
    utility::callsharedfunc(#"instanceinventory", #"hash_4b6cf455b07fc7a7", self);
    return;
  }

  common_inventory::function_1202b827227d4ad2();
  function_3e0c3e937f1b144f();
  function_32dfd67f56a5499();
  function_e229a8e5e3673309();
  function_df41cac36eb507d1();
  function_15ddb9a423b85e92();
}

function function_79183cad3c7b34e5() {
  iteminstance = function_4c1e57c205fb4b91(self, #"operator");
  bountyScore = function_9513862f69ec0498(7, iteminstance, 1);

  if(isDefined(bountyScore)) {
    namespace_491a227798b0f629::function_79183cad3c7b34e5(int(bountyScore), 1);
  }
}

function private function_bdcb0463bd7f5e70(lootid, instanceid) {
  var_eb17b44f95ecb1e7 = common_item_database::function_db2360bc1c33f6f9(lootid);

  if(!isDefined(var_eb17b44f95ecb1e7) || function_99a3c189718cdd9e(var_eb17b44f95ecb1e7)) {
    return;
  }

  if(!level.var_97db93a6b414090d) {
    var_6400ce73760d266a = function_b617404fdc090121(var_eb17b44f95ecb1e7);

    if(var_6400ce73760d266a.var_1d1583780b2c6606) {
      if(isDefined(var_6400ce73760d266a.var_1e3e1bca444e9636)) {
        var_eb17b44f95ecb1e7 = var_6400ce73760d266a.var_1e3e1bca444e9636;
      } else {
        return;
      }
    }
  }

  itembundle = getscriptbundle(var_eb17b44f95ecb1e7);

  if(!isDefined(itembundle)) {
    return;
  }

  if(!itembundle.var_74fdf8cd1e01b989) {
    assertmsg("<dev string:xb3>" + self.name + "<dev string:x42c>" + common_item::function_d43f27b1302f1c44(lootid) + "<dev string:x44f>" + instanceid + "<dev string:x496>");
    return;
  }

  count = common_item::function_598dd39282efb544(itembundle.spawncount ?? 1);
  params = common_item::function_77600f92048df72d(itembundle, count);
  params.var_b63192f61121f97 = 1;
  return params;
}

function function_9b6359ceeed71197(player, lootid, instanceid = 0, quantity, autouse) {
  params = function_bdcb0463bd7f5e70(lootid, instanceid);

  if(!isDefined(params)) {
    return;
  }

  params.count = quantity ?? params.count;
  common_item::function_2b5e2ff57d5f392(params, autouse, 1);
  callback::callback("instance_inventory_item_equipped", params);
}

function function_b49be02162262bdf(player) {
  var_8fb8e1fb220cca48 = common_item::function_c4c43ebb7aa636dc("weapon", {
    #slotname: #"hash_95573b006ee1ee86"});

  if(isDefined(var_8fb8e1fb220cca48)) {
    if(!class::ismeleeweapon(var_8fb8e1fb220cca48.weaponobj)) {
      inventory_utility::_switchtoweaponimmediate(var_8fb8e1fb220cca48.weaponobj);
      return;
    }
  }

  var_8fb8e1fb220cca48 = common_item::function_c4c43ebb7aa636dc("weapon", {
    #slotname: #"hash_95573c006ee1f039"});

  if(isDefined(var_8fb8e1fb220cca48)) {
    if(!class::ismeleeweapon(var_8fb8e1fb220cca48.weaponobj)) {
      inventory_utility::_switchtoweaponimmediate(var_8fb8e1fb220cca48.weaponobj);
    }
  }
}

function function_3e0c3e937f1b144f() {
  if(!isDefined(level.var_dbfa02b2281d0b30)) {
    function_94ca2f60d212be9f();
  }

  foreach(slot in level.var_dbfa02b2281d0b30) {
    if(slot.location == 0) {
      continue;
    }

    iteminstance = self function_41f811caf4053d98(slot.location, slot.sublocation);

    if(!function_ae3907698ee6e6f1(iteminstance)) {
      if(slot.var_eeadcc32b1a82cbb && slot.var_74b30c282949fe5a) {
        function_9b6359ceeed71197(self, common_item::items_getlootidfromref(slot.var_74b30c282949fe5a), -1, 1, slot.var_ba3b6aef6c804b36);
      }

      continue;
    }

    if(slot.var_54116755ee2cf69c) {
      quantity = iteminstance.quantity;

      if(isDefined(quantity)) {
        quantity = int(quantity);
      }

      function_9b6359ceeed71197(self, iteminstance.lootid, iteminstance.instanceid, quantity);
    }

    if(slot.var_246041c61730fe9b) {
      if(isDefined(iteminstance.var_a834790f492b07f8)) {
        foreach(childid in iteminstance.var_a834790f492b07f8) {
          if(childid <= 0) {
            continue;
          }

          function_9b6359ceeed71197(self, childid);
        }
      }
    }
  }

  function_b49be02162262bdf(self);
}

function private function_15ddb9a423b85e92() {
  weaponinstance = function_4c1e57c205fb4b91(self, #"backpackweapon");

  if(!function_ae3907698ee6e6f1(weaponinstance)) {
    return;
  }

  blueprintindex = function_4d465a88a4c974d3(weaponinstance.lootid);
  struct = function_4da778f38e8b3044(weaponinstance, blueprintindex);

  if(!struct) {
    return;
  }

  backpackweapon = weapon::buildweapon(struct.weaponref, struct.attachmentrefs, struct.weaponcamo, struct.weaponreticle, struct.weaponvariant, struct.attachmentids, struct.weaponcosmetic, struct.weaponstickers, undefined, struct.var_b3ca7b468de89ea3, 1, struct.var_daad5d0a48a7283e);

  if(!backpackweapon) {
    return;
  }

  itembundle = common_item::function_b202b16941992cca(weaponinstance.lootid);
  validslots = common_inventory_groups::function_8b575930cbcb2457(1, itembundle);

  if(validslots.size == 1) {
    slot = validslots[0];
    common_inventory::function_1923cd40e1b4efc8(backpackweapon);
    count = item_weapon::function_40acef7fe7fe290(backpackweapon);
    common_inventory::inventory_setbackpackitematindex(slot.index, weaponinstance.lootid, common_item::function_44eacd480abb5b94(count));
  }
}

function private function_df41cac36eb507d1() {
  var_650893b22d069c38 = function_6e525a83b773221(#"hash_50f543d584b67a14");
  var_a2cb6b9874562834 = function_6e525a83b773221(#"hash_a96a906081cf6dcd");

  for(i = var_650893b22d069c38.sublocation; i <= var_a2cb6b9874562834.sublocation; i++) {
    var_e94b6ebb9949c60d = function_4c1e57c205fb4b91(self, #"hash_50f543d584b67a14", i - var_650893b22d069c38.sublocation);

    if(!function_ae3907698ee6e6f1(var_e94b6ebb9949c60d)) {
      continue;
    }

    for(var_6e373c286fcaa866 = 0; var_6e373c286fcaa866 < 22; var_6e373c286fcaa866++) {
      if(var_e94b6ebb9949c60d.var_a834790f492b07f8[var_6e373c286fcaa866] && var_e94b6ebb9949c60d.var_a834790f492b07f8[var_6e373c286fcaa866] != 0) {
        var_93a8c9228a15ffb = int(function_9513862f69ec0498(var_6e373c286fcaa866 + 1, var_e94b6ebb9949c60d, 1) ?? 0);

        if(!var_93a8c9228a15ffb) {
          continue;
        }

        function_9b6359ceeed71197(self, var_e94b6ebb9949c60d.var_a834790f492b07f8[var_6e373c286fcaa866]);
      }
    }
  }
}

function private function_fe21365fc0794b1b() {
  [groupbundle, _] = common_inventory_groups::function_ecbef11f7cab32fa();

  if(!groupbundle) {
    return;
  }

  ismaptomapexfil = istrue(utility::callsharedfunc(#"instanceinventory", #"hash_ccc5f2dafff95dea", self));
  var_3e8f826139ed4001 = common_inventory_groups::function_19a5a29f5cd0df45(groupbundle) ?? 0;

  for(i = 0; i < var_3e8f826139ed4001; i++) {
    [row, column] = common_inventory_groups::function_12ee5af12df204b4(groupbundle, i);
    item = common_inventory_groups::function_26e8d89c0e534760(row, column);

    if(!item) {
      continue;
    }

    lootid = common_item::function_6d301ac91c3cd13d(item);
    newinstance = function_52847cc4624e1a94(lootid, item.count ?? 1, #"hash_67e3368f14a3272e", 5, i, ismaptomapexfil);
  }
}

function private function_e229a8e5e3673309() {
  [groupbundle, _] = common_inventory_groups::function_ecbef11f7cab32fa();

  if(!isDefined(groupbundle)) {
    return;
  }

  var_40544e729a946c9c = function_6e525a83b773221(#"hash_67e3368f14a3272e");

  if(!isDefined(var_40544e729a946c9c) || var_40544e729a946c9c.location == 0) {
    return;
  }

  var_3e8f826139ed4001 = common_inventory_groups::function_19a5a29f5cd0df45(groupbundle) ?? 0;

  for(i = 0; i < var_3e8f826139ed4001; i++) {
    var_4d7ae559462ffa95 = self function_41f811caf4053d98(var_40544e729a946c9c.location, var_40544e729a946c9c.sublocation + i);

    if(function_ae3907698ee6e6f1(var_4d7ae559462ffa95)) {
      itembundle = common_item::function_b202b16941992cca(var_4d7ae559462ffa95.lootid);
      quantity = var_4d7ae559462ffa95.quantity;

      if(isDefined(quantity)) {
        quantity = int(quantity);
      }

      item = common_item::function_77600f92048df72d(itembundle, quantity);
      common_inventory_groups::function_41fe07e971a7e566(item, 0, i);
    }
  }
}

function private function_32dfd67f56a5499() {
  ismaptomapinfil = istrue(utility::callsharedfunc(#"instanceinventory", #"ismaptomapinfil"));
  var_4375d83555c8dd6f = undefined;
  offset = undefined;

  for(backpackindex = 0; backpackindex < common_inventory::function_7d8024a0beed38ae(); backpackindex++) {
    lootinstance = function_4c1e57c205fb4b91(self, #"backpackcontents", backpackindex);

    if(!function_ae3907698ee6e6f1(lootinstance)) {
      continue;
    }

    var_eb17b44f95ecb1e7 = common_item_database::function_db2360bc1c33f6f9(lootinstance.lootid);

    if(!isDefined(var_eb17b44f95ecb1e7) || function_99a3c189718cdd9e(var_eb17b44f95ecb1e7)) {
      continue;
    }

    itembundle = getscriptbundle(var_eb17b44f95ecb1e7);

    if(!isDefined(itembundle)) {
      continue;
    }

    if(!ismaptomapinfil && !itembundle.var_de7f3047419a5c39) {
      assertmsg("<dev string:xb3>" + self.name + "<dev string:x42c>" + common_item::function_d43f27b1302f1c44(lootinstance.lootid) + "<dev string:x44f>" + lootinstance.instanceid + "<dev string:x496>");
      continue;
    }

    if(isDefined(itembundle) && common_item::function_16e8c106491eeaca(itembundle) == "schematic" && getdvarint(@ "hash_1b1ec093041f3814", 1) != 0) {
      if(ismaptomapinfil) {
        common_inventory::inventory_setbackpackitematindex(backpackindex, lootinstance.lootid, 1);
        continue;
      }

      var_b494e99d4c8a06b5 = itembundle.var_a0dfcfe7a32af7b2;

      if(!isDefined(var_b494e99d4c8a06b5)) {
        assertmsg("<dev string:x499>" + common_item::function_d43f27b1302f1c44(lootinstance.lootid) + "<dev string:x4da>");
        continue;
      }

      var_29ea0ab82b7f46ae = getscriptbundle(var_b494e99d4c8a06b5);

      if(!isDefined(var_29ea0ab82b7f46ae)) {
        assertmsg("<dev string:x50f>" + getxhashsourcename(var_b494e99d4c8a06b5) + "<dev string:x55a>" + "<dev string:x5a7>");
        continue;
      }

      var_fef6db33a1fe9322 = common_item::function_779887309ec71dfe(var_29ea0ab82b7f46ae);

      if(!isDefined(var_fef6db33a1fe9322)) {
        continue;
      }

      if(lootinstance.kind != 17) {
        assertmsg("<dev string:x5e3>" + lootinstance.instanceid + "<dev string:x34e>" + "<dev string:x615>" + common_item::function_d43f27b1302f1c44(lootinstance.lootid) + "<dev string:x34e>" + "<dev string:x626>");
        continue;
      }

      common_inventory::inventory_setbackpackitematindex(backpackindex, var_fef6db33a1fe9322, 1);
      continue;
    }

    if(!ismaptomapinfil && lootinstance.kind == 17) {
      assertmsg("<dev string:x5e3>" + lootinstance.instanceid + "<dev string:x34e>" + "<dev string:x679>" + lootinstance.lootid + "<dev string:x687>" + "<dev string:x6b9>");
      continue;
    }

    quantity = 1;
    itemquantity = lootinstance.quantity;

    if(isDefined(itemquantity)) {
      itemquantity = int(itemquantity);

      if(itemquantity > 1) {
        quantity = itemquantity;
      }
    }

    if(common_inventory_groups::function_406c484eeb9cca87()) {
      if(!isDefined(var_4375d83555c8dd6f)) {
        var_4375d83555c8dd6f = common_inventory_groups::function_c27ac785b5373b73()[0];
      }

      if(!isDefined(offset)) {
        for(j = 0; j < common_inventory::function_7d8024a0beed38ae(); j++) {
          if(common_inventory_groups::function_d9dc48ec3cc713b4(itembundle, var_4375d83555c8dd6f, j, lootinstance.lootid)) {
            offset = j;
            break;
          }
        }
      }

      startindex = backpackindex + offset;

      for(j = startindex; j < common_inventory::function_7d8024a0beed38ae(); j++) {
        if(common_inventory_groups::function_d9dc48ec3cc713b4(itembundle, var_4375d83555c8dd6f, j, lootinstance.lootid)) {
          common_inventory::inventory_setbackpackitematindex(j, lootinstance.lootid, quantity);
          offset += j - startindex;
          break;
        }
      }

      continue;
    }

    common_inventory::function_1a85f583119d9740(var_eb17b44f95ecb1e7, itembundle, common_item::function_77600f92048df72d(itembundle, quantity), undefined, lootinstance.lootid);
  }
}

function private onplayerdisconnect(params) {
  if(!self hasplayerdata()) {
    return;
  }

  if(utility::issharedfuncdefined(#"instanceinventory", #"onPlayerDisconnect")) {
    utility::callsharedfunc(#"instanceinventory", #"onPlayerDisconnect", params);
    return;
  }

  if(!self.inventoryfinalized) {
    function_8fd84f733b81e456();
  }
}

function function_8fd84f733b81e456() {
  if(!isenabled()) {
    return;
  }

  if(!isPlayer(self) || isbot(self)) {
    return;
  }

  if(self.inventoryfinalized) {
    assertmsg("<dev string:x70d>" + self.name + "<dev string:x752>");
    return;
  }

  var_39b6fb8e4ff7b6ee = function_e29d054f46b7548f();
  callback::callback(#"hash_7e070a8c7f137ece", {
    #var_39b6fb8e4ff7b6ee: var_39b6fb8e4ff7b6ee
  });

  if(var_39b6fb8e4ff7b6ee) {
    if(isdmzgamemode()) {
      operatorinstance = function_4c1e57c205fb4b91(self, #"operator");

      if(function_ae3907698ee6e6f1(operatorinstance)) {
        function_a568f4d2f7413a60([6], [0], operatorinstance, 0);
      }
    }

    utility::callsharedfunc(#"instanceinventory", #"hash_1ea36aea7859a35d", self);
    function_6e160e5d0d25bd49();
    utility::callsharedfunc(#"instanceinventory", #"hash_5e6dae73583ffa98", self);
    unlockitems();
  } else {
    if(isdmzgamemode()) {
      operatorinstance = function_4c1e57c205fb4b91(self, #"operator");

      if(function_ae3907698ee6e6f1(operatorinstance)) {
        var_e5b900fc7bd1a2cc = 1;
        var_3b9fc30e30de93c2 = 0;

        if(var_3b9fc30e30de93c2) {
          var_e5b900fc7bd1a2cc = 999;
        } else {
          var_e5b900fc7bd1a2cc = (function_8d64eb5ec00a1818(self) ?? 0) + 1;
        }

        function_a568f4d2f7413a60([6], [var_e5b900fc7bd1a2cc], operatorinstance, 0);
      }
    }

    if(function_4e5bcac59dca0bd()) {
      function_3170decee5857e88();
    }
  }

  function_b0ee9317bf6219();
  function_1b9949fdb11cd517();
  function_fe21365fc0794b1b();
  callback::callback(#"hash_24b3cb793ce0fba3", {
    #var_39b6fb8e4ff7b6ee: var_39b6fb8e4ff7b6ee
  });
  self function_2b6ded790c955ccb();
  self.inventoryfinalized = 1;
}

function function_ff7ae483d1728aae(player, var_56017c89236a7670) {
  if(player function_d2d396f77637ea86(var_56017c89236a7670) == 0) {
    player function_73c179b18f6c2ed8(var_56017c89236a7670, 1);
    return 1;
  }
}

function private function_52847cc4624e1a94(lootid, quantity, var_85e0a8cff5331603, var_2af20c725b6b8724, index, ismaptomapexfil) {
  function_295a263162af11ac(var_85e0a8cff5331603, index);

  if(!lootid) {
    return;
  }

  itembundle = common_item::function_b202b16941992cca(lootid);

  if(!itembundle) {
    return;
  }

  if(itembundle.var_976db38cf3a0b7b9) {
    if(function_ff7ae483d1728aae(self, itembundle.var_976db38cf3a0b7b9)) {
      if(!isDefined(self.var_67d01b6b98b0f8b5)) {
        self.var_67d01b6b98b0f8b5 = 0;
      }

      self.var_67d01b6b98b0f8b5 += 1;
      return;
    }
  }

  if(!ismaptomapexfil && !itembundle.var_de7f3047419a5c39) {
    return;
  }

  kind = 13;

  if(itembundle.var_b22f7855894dc6a0) {
    switch (itembundle.var_b22f7855894dc6a0) {
      case #"hash_78e8e9a60d7025a7":
        kind = 13;
        break;
      case #"hash_61d9379cb6db8320":
        kind = 12;
        break;
      case #"hash_5fe9df5902455824":
        kind = 18;
        break;
    }
  }

  if(!ismaptomapexfil) {
    function_dfecd60c4938fd9(self, itembundle, quantity);
    typeref = common_item::function_16e8c106491eeaca(itembundle);

    if(typeref == "dogtag" && common_inventory_groups::function_406c484eeb9cca87()) {
      additionaldata = common_inventory_groups::function_af51bdd9c1c5acd3(var_2af20c725b6b8724, index);

      if(additionaldata.bountyScore) {
        cashamount = namespace_491a227798b0f629::function_90c77fff71f390d7(additionaldata.bountyScore);
        function_c74fbad95ae19935(self, cashamount);

        if(!isDefined(self.var_95d6a65f7e13eb0)) {
          self.var_95d6a65f7e13eb0 = 0;
        }

        self.var_95d6a65f7e13eb0 += 1;

        if(!isDefined(self.var_30d7fb61c48d3ccf)) {
          self.var_30d7fb61c48d3ccf = 0;
        }

        self.var_30d7fb61c48d3ccf += cashamount;
      }
    }
  }

  if(itembundle.var_5bfb1d2b2e3e656f) {
    function_295a263162af11ac(var_85e0a8cff5331603, index);
    return;
  }

  function_faae73a378ff8c45(lootid, kind, var_85e0a8cff5331603, [], [], [], index);
  newinstance = function_4c1e57c205fb4b91(self, var_85e0a8cff5331603, index);
  bundlename = common_item_database::function_db2360bc1c33f6f9(lootid);

  if(bundlename) {
    function_b17acc4a951e49f5(bundlename, newinstance);
  }

  if(function_ae3907698ee6e6f1(newinstance)) {
    self function_c17a2151cfca6224(newinstance.instanceid, quantity);
  }

  return newinstance;
}

function private function_6e160e5d0d25bd49() {
  if(utility::issharedfuncdefined(#"instanceinventory", #"hash_2909084e33f03baa")) {
    utility::callsharedfunc(#"instanceinventory", #"hash_2909084e33f03baa", self);
    return;
  }

  function_1ce404f00d7b49f6(#"hash_95573b006ee1ee86", #"primaryweapon");
  function_1ce404f00d7b49f6(#"hash_95573c006ee1f039", #"secondaryweapon");
  function_1ce404f00d7b49f6(#"hash_bb118ed9439dfc4", #"backpackweapon");
  function_1ce404f00d7b49f6(#"hash_c6ec28944cfa9eec", #"tertiaryweapon");
  function_c6b78d397d7be030("lethal", 13, #"lethal");
  function_c6b78d397d7be030("tactical", 13, #"tactical");
  function_c6b78d397d7be030("super", 13, #"fieldupgrade");

  if(isDefined(level.gamemodebundle) && level.gamemodebundle.var_11b58b36c8e3f5e5) {
    function_a09ca489c9212e4c();
  }

  function_c6b78d397d7be030("killstreak", 13, #"killstreak");
  function_c6b78d397d7be030("backpack", 13, #"backpack");
  function_c6b78d397d7be030("plate_carrier", 13, #"platecarrier");
  function_c6b78d397d7be030("revive", 13, #"selfrevive");
  function_c6b78d397d7be030("gasmask", 13, #"head");
  function_c6b78d397d7be030("armor", 13, #"armor");
  function_c6b78d397d7be030("parachute", 13, #"parachute");
  operatorinstance = function_4c1e57c205fb4b91(self, #"operator");

  if(function_ae3907698ee6e6f1(operatorinstance)) {
    function_a568f4d2f7413a60([7], [namespace_491a227798b0f629::function_90db6f6e5ee89a2e(1)], operatorinstance, 0);

    if(self.kills && self.kills > 0) {
      function_1f613da4ed6f2986(2, self.kills, operatorinstance, 0);
    }

    if(!isDefined(self.var_aa57cbc2a1b17c3c)) {
      self.var_aa57cbc2a1b17c3c = 0;
    }

    if(!isDefined(self.var_d7f459ddfc9c1533)) {
      self.var_d7f459ddfc9c1533 = 0;
    }

    if(self.var_aa57cbc2a1b17c3c + self.var_d7f459ddfc9c1533 > 0) {
      function_1f613da4ed6f2986(3, self.var_aa57cbc2a1b17c3c + self.var_d7f459ddfc9c1533, operatorinstance, 0);
    }

    function_1f613da4ed6f2986(5, 1, operatorinstance, 0);
  }

  var_50783f1b82f8595e = function_4c1e57c205fb4b91(self, #"hash_86569ab4deba3250");
  var_f6b3b0947267f31e = "0";

  if(function_ae3907698ee6e6f1(var_50783f1b82f8595e)) {
    var_f6b3b0947267f31e = function_9513862f69ec0498(1, var_50783f1b82f8595e, 0) ?? 0;
  } else {
    function_faae73a378ff8c45(function_28764917512a41cd(#"hash_86569ab4deba3250"), 13, #"hash_86569ab4deba3250");
    var_50783f1b82f8595e = function_4c1e57c205fb4b91(self, #"hash_86569ab4deba3250");
  }

  var_1023f178c0e10ccd = 1;
  var_e54495a1cfcfb0b1 = getdvarint(@ "hash_6e14d30b84c33938", 0);

  if(var_e54495a1cfcfb0b1) {
    var_1023f178c0e10ccd = var_e54495a1cfcfb0b1;
  }

  function_a568f4d2f7413a60([1], [int(var_f6b3b0947267f31e) + var_1023f178c0e10ccd], var_50783f1b82f8595e, 0);
  ismaptomapexfil = istrue(utility::callsharedfunc(#"instanceinventory", #"hash_ccc5f2dafff95dea", self));
  var_3c0d935925b79ec = 0;

  for(backpackindex = 0; backpackindex < common_inventory::function_7d8024a0beed38ae(); backpackindex++) {
    lootid = common_inventory::inventory_getlootidatbackpackindex(backpackindex);
    quantity = common_inventory::inventory_getquantityatbackpackindex(backpackindex);
    itemtype = common_item::function_9deb822f286163b1(lootid);

    if(!isDefined(lootid) || lootid == 0 || itemtype == "weapon") {
      function_295a263162af11ac(#"backpackcontents", backpackindex);
      continue;
    }

    newinstance = function_52847cc4624e1a94(lootid, quantity, #"backpackcontents", 1, var_3c0d935925b79ec, ismaptomapexfil);
    var_3c0d935925b79ec++;
  }

  function_33120d622c8fa763(self);
  var_cfa53eed63bbf088 = common_item::function_c6f3ef3dcb4c55c0("currency", #"hash_3b20384273982dc8");

  if(isDefined(var_cfa53eed63bbf088)) {
    var_7ae260b14d9bedcc = self[[var_cfa53eed63bbf088]]();

    if(isDefined(var_7ae260b14d9bedcc.count)) {
      cash = namespace_c936d2b26616ec38::function_14d05d73e63e1f9e(3, var_7ae260b14d9bedcc.count);

      if(function_ae3907698ee6e6f1(operatorinstance)) {
        function_1f613da4ed6f2986(4, cash, operatorinstance, 0);
      }

      function_c74fbad95ae19935(self, cash);
    }
  }
}

function function_1ce404f00d7b49f6(weaponslot, var_85e0a8cff5331603) {
  instanceslot = function_6e525a83b773221(var_85e0a8cff5331603);

  if(!isDefined(instanceslot) || instanceslot.location == 0) {
    return;
  }

  location = instanceslot.location;
  sublocation = instanceslot.sublocation;
  function_b86acd5b5496f84d(location, sublocation);
  var_8fb8e1fb220cca48 = common_item::function_c4c43ebb7aa636dc("weapon", {
    #slotname: weaponslot
  });

  if(!isDefined(var_8fb8e1fb220cca48)) {
    return;
  }

  lootid = function_c05f6e2368edac4(var_8fb8e1fb220cca48.weaponobj, var_8fb8e1fb220cca48.name);

  if(!lootid) {
    return;
  }

  itembundle = getscriptbundle(var_8fb8e1fb220cca48.name);

  if(isDefined(itembundle) && !utility::callsharedfunc(#"instanceinventory", #"hash_ccc5f2dafff95dea", self)) {
    if(weaponslot == #"hash_bb118ed9439dfc4" && !itembundle.var_de7f3047419a5c39 || weaponslot != #"hash_bb118ed9439dfc4" && !itembundle.var_74fdf8cd1e01b989) {
      return;
    }
  }

  components = function_1e555380baacc77f(var_8fb8e1fb220cca48.weaponobj);
  function_faae73a378ff8c45(lootid, 11, var_85e0a8cff5331603, components);
  instance = self function_41f811caf4053d98(location, sublocation);

  if(isDefined(self.var_eddebed5872b3b52[weaponslot])) {
    self function_c0d5d134ef5e068(instance.instanceid, 0, self.var_eddebed5872b3b52[weaponslot].secure);
    self function_c0d5d134ef5e068(instance.instanceid, 1, self.var_eddebed5872b3b52[weaponslot].var_399f8f1ed1aefa0);
  }

  index = common_inventory_groups::function_e7c426ab761c55e4(2, itembundle, undefined, undefined, var_8fb8e1fb220cca48.weaponobj);
  data = common_inventory_groups::function_af51bdd9c1c5acd3(2, index);

  if(data.attachmentslots) {
    function_a568f4d2f7413a60([9], [data.attachmentslots], instance, 0);
  }

  var_ec96f3fca615049 = 0;

  if(isDefined(var_8fb8e1fb220cca48.weaponobj.stickerslot0) && var_8fb8e1fb220cca48.weaponobj.stickerslot0 != "none") {
    var_ec96f3fca615049 |= 1;
  }

  if(isDefined(var_8fb8e1fb220cca48.weaponobj.stickerslot1) && var_8fb8e1fb220cca48.weaponobj.stickerslot1 != "none") {
    var_ec96f3fca615049 |= 2;
  }

  if(isDefined(var_8fb8e1fb220cca48.weaponobj.stickerslot2) && var_8fb8e1fb220cca48.weaponobj.stickerslot2 != "none") {
    var_ec96f3fca615049 |= 4;
  }

  if(isDefined(var_8fb8e1fb220cca48.weaponobj.stickerslot3) && var_8fb8e1fb220cca48.weaponobj.stickerslot3 != "none") {
    var_ec96f3fca615049 |= 8;
  }

  if(isDefined(var_8fb8e1fb220cca48.weaponobj.var_73762c7cb8b2063) && var_8fb8e1fb220cca48.weaponobj.var_73762c7cb8b2063 != "none") {
    var_ec96f3fca615049 |= 16;
  }

  if(var_ec96f3fca615049 > 0) {
    function_a568f4d2f7413a60([13], [var_ec96f3fca615049], instance, 1);
  }

  if(isDefined(var_8fb8e1fb220cca48.name)) {
    function_b17acc4a951e49f5(var_8fb8e1fb220cca48.name, instance);
  }
}

function private function_a09ca489c9212e4c() {
  instanceslot = function_6e525a83b773221(#"perk");

  if(!isDefined(instanceslot) || instanceslot.location == 0) {
    return;
  }

  location = instanceslot.location;
  sublocation = instanceslot.sublocation;
  function_b86acd5b5496f84d(location, sublocation);
  var_8fb8e1fb220cca48 = common_item::function_c4c43ebb7aa636dc("perk_rig");

  if(!isDefined(var_8fb8e1fb220cca48)) {
    return;
  }

  itembundle = getscriptbundlefieldvalues(var_8fb8e1fb220cca48.name, [#"ref", #"hash_a3136e2196e1d61a"]);

  if(!itembundle.var_74fdf8cd1e01b989) {
    return;
  }

  lootid = common_item::items_getlootidfromref(itembundle.ref);

  if(!isDefined(lootid)) {
    return;
  }

  components = function_d40581772670a3e(self);
  function_faae73a378ff8c45(lootid, 13, #"perk", components);
}

function function_c6b78d397d7be030(itemtype, kind, var_85e0a8cff5331603, var_d24418c5f1645453, optionalindex, var_fd5667b97a79a6ef = 1) {
  instanceslot = function_6e525a83b773221(var_85e0a8cff5331603);

  if(!isDefined(instanceslot) || instanceslot.location == 0) {
    return;
  }

  location = instanceslot.location;
  sublocation = instanceslot.sublocation;
  function_b86acd5b5496f84d(location, sublocation);
  var_8fb8e1fb220cca48 = common_item::function_c4c43ebb7aa636dc(itemtype, {
    #index: optionalindex
  });

  if(!var_8fb8e1fb220cca48.name || !var_d24418c5f1645453 && (!isDefined(var_8fb8e1fb220cca48.count) || var_8fb8e1fb220cca48.count <= 0)) {
    return;
  }

  itembundle = getscriptbundlefieldvalues(var_8fb8e1fb220cca48.name, [#"ref", #"hash_a3136e2196e1d61a"]);

  if(!itembundle.var_74fdf8cd1e01b989 && !utility::callsharedfunc(#"instanceinventory", #"hash_ccc5f2dafff95dea", self)) {
    return;
  }

  lootid = common_item::items_getlootidfromref(itembundle.ref);

  if(!isDefined(lootid)) {
    return;
  }

  if(isDefined(self.var_8cf9648fae56099c[itembundle.ref])) {
    lootid = self.var_92c60993d80d57b5[itembundle.ref];
  }

  function_faae73a378ff8c45(lootid, kind, var_85e0a8cff5331603, var_8fb8e1fb220cca48.components);
  newinstance = function_4c1e57c205fb4b91(self, var_85e0a8cff5331603);

  if(isDefined(var_8fb8e1fb220cca48.name)) {
    function_b17acc4a951e49f5(var_8fb8e1fb220cca48.name, newinstance);
  }

  if(var_fd5667b97a79a6ef && !var_d24418c5f1645453) {
    self function_c17a2151cfca6224(newinstance.instanceid, var_8fb8e1fb220cca48.count);
  }
}

function private function_4e8215d304ae789a(instance, paramoffset, params, var_b2ecb2fdbc4d09e1) {
  if(function_ae3907698ee6e6f1(instance)) {
    params[params.size] = paramoffset;
    params[params.size] = instance.lootid;

    if(var_b2ecb2fdbc4d09e1 && instance.count == 1) {
      paramoffset += 2;
    } else if(var_b2ecb2fdbc4d09e1 && instance.count > 1) {
      params[params.size] = paramoffset;
      params[params.size] = instance.count;
      paramoffset += 1;
    } else {
      paramoffset += 1;
    }
  }

  return [params, paramoffset];
}

function function_f33e3fa40fc0faf2(player, params, var_29220e1d48b1eba, startid, var_b2ecb2fdbc4d09e1, var_2dab25dbef1e27ac, var_552e549f1aca8ad) {
  paramoffset = startid;
  primaryinstance = function_4c1e57c205fb4b91(player, #"primaryweapon");
  [params, paramoffset] = player function_5ad28e9208ba97b7(primaryinstance, paramoffset, params, var_b2ecb2fdbc4d09e1, var_2dab25dbef1e27ac, var_552e549f1aca8ad);
  secondaryinstance = function_4c1e57c205fb4b91(player, #"secondaryweapon");
  [params, paramoffset] = player function_5ad28e9208ba97b7(secondaryinstance, paramoffset, params, var_b2ecb2fdbc4d09e1, var_2dab25dbef1e27ac, var_552e549f1aca8ad);
  var_1827e45669a6c403 = function_4c1e57c205fb4b91(player, #"backpackweapon");
  [params, paramoffset] = player function_5ad28e9208ba97b7(var_1827e45669a6c403, paramoffset, params, var_b2ecb2fdbc4d09e1, var_2dab25dbef1e27ac, var_552e549f1aca8ad);
  var_624838825e6e6732 = [];
  lethalinstance = function_4c1e57c205fb4b91(player, #"lethal");
  var_624838825e6e6732[var_624838825e6e6732.size] = lethalinstance;
  tacticalinstance = function_4c1e57c205fb4b91(player, #"tactical");
  var_624838825e6e6732[var_624838825e6e6732.size] = tacticalinstance;
  var_4233efaa7bdec091 = function_4c1e57c205fb4b91(player, #"fieldupgrade");
  var_624838825e6e6732[var_624838825e6e6732.size] = var_4233efaa7bdec091;
  killstreakinstance = function_4c1e57c205fb4b91(player, #"killstreak");
  var_624838825e6e6732[var_624838825e6e6732.size] = killstreakinstance;

  for(backpackindex = 0; backpackindex < common_inventory::function_7d8024a0beed38ae(); backpackindex++) {
    backpackinstance = function_4c1e57c205fb4b91(player, #"backpackcontents", backpackindex);
    var_624838825e6e6732[var_624838825e6e6732.size] = backpackinstance;
  }

  numitems = paramoffset - startid;

  foreach(instance in var_624838825e6e6732) {
    if(numitems == 40) {
      paramoffset = startid;
    }

    if(numitems >= 40) {
      [var_29220e1d48b1eba, paramoffset] = player function_4e8215d304ae789a(instance, paramoffset, var_29220e1d48b1eba, var_b2ecb2fdbc4d09e1);
      continue;
    }

    [params, paramoffset] = player function_4e8215d304ae789a(instance, paramoffset, params, var_b2ecb2fdbc4d09e1);
  }

  return [params, var_29220e1d48b1eba];
}

function private unlockitems() {
  if(!isDefined(level.gametypebundle.var_5dd5f3ca4d3a1ea4)) {
    return;
  }

  if(utility::callsharedfunc(#"instanceinventory", #"hash_ccc5f2dafff95dea", self)) {
    return;
  }

  if(utility::issharedfuncdefined(#"instanceinventory", #"hash_a66c90fafb6dab1f")) {
    utility::callsharedfunc(#"instanceinventory", #"hash_a66c90fafb6dab1f", self);
    return;
  }

  aeeventname = level.gametypebundle.var_5dd5f3ca4d3a1ea4;
  aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
  unlockeventparams = [];
  unlockeventparams[unlockeventparams.size] = ae_utility::function_70b8bc68f3d8031e(aeeventname, #"version");
  unlockeventparams[unlockeventparams.size] = 1;
  var_b5e0bc8772b58b40 = ae_utility::function_70b8bc68f3d8031e(aeeventname, #"loot_id");
  var_552e549f1aca8ad = getdvarint(@ "hash_a79d3b965878a390", 0);
  unlockeventparams = function_f33e3fa40fc0faf2(unlockeventparams, undefined, var_b5e0bc8772b58b40, 0, 1, var_552e549f1aca8ad);
  self function_4daae137c098c6b8(aeeventid, unlockeventparams);
}

function private function_5ad28e9208ba97b7(instance, paramoffset, params, var_b2ecb2fdbc4d09e1, var_2dab25dbef1e27ac, var_552e549f1aca8ad) {
  if(!function_ae3907698ee6e6f1(instance)) {
    return [params, paramoffset];
  }

  offset = 1;

  if(var_b2ecb2fdbc4d09e1) {
    offset = 2;
  }

  weaponlootid = instance.lootid;
  baseweaponlootid = undefined;
  baseweapon = function_357526af7a89075f(instance.lootid);

  if(isDefined(baseweapon)) {
    baseweaponref = weapon::getweaponrootname(baseweapon);
    iteminfo = getlootiteminfofromref(baseweaponref);

    if(isDefined(iteminfo)) {
      baseweaponlootid = iteminfo.itemid;
    }
  }

  if(var_552e549f1aca8ad) {
    params[params.size] = paramoffset;
    params[params.size] = weaponlootid;
    paramoffset += offset;
  }

  params[params.size] = paramoffset;
  params[params.size] = baseweaponlootid;
  paramoffset += offset;
  variantref = loot::function_f54ecb89dfab8e8c(baseweaponlootid ? baseweaponlootid : weaponlootid);
  rootname = weapon::getweaponrootname(variantref);
  assetname = weapon::getweaponassetname(rootname);
  var_6da9218884498e4d = function_d71c82dac3ffb910(assetname);

  foreach(bundle in var_6da9218884498e4d) {
    if(isDefined(bundle)) {
      attachmentlootid = bundle.lootid;
    }

    if(!isDefined(attachmentlootid)) {
      continue;
    }

    params[params.size] = paramoffset;
    params[params.size] = attachmentlootid;
    paramoffset += offset;
  }

  return [params, paramoffset];
}

function function_9eb28fa08e379699(player) {
  primaryweaponinstance = function_4c1e57c205fb4b91(self, #"primaryweapon");

  if(function_ae3907698ee6e6f1(primaryweaponinstance)) {
    return 1;
  }

  if(game_utility::getgametype() != "ob") {
    secondaryweaponinstance = function_4c1e57c205fb4b91(self, #"secondaryweapon");

    if(function_ae3907698ee6e6f1(secondaryweaponinstance)) {
      return 1;
    }
  }
}

function function_e453c5c6c15c0374(player) {
  if(function_9eb28fa08e379699(player)) {
    return true;
  }

  if(function_28e60cf07393549d(#"tertiaryweapon")) {
    var_dd4830c9142c8e9f = function_4c1e57c205fb4b91(self, #"tertiaryweapon");

    if(function_ae3907698ee6e6f1(var_dd4830c9142c8e9f)) {
      return true;
    }
  }

  if(function_28e60cf07393549d(#"backpackweapon")) {
    var_1827e45669a6c403 = function_4c1e57c205fb4b91(self, #"backpackweapon");

    if(function_ae3907698ee6e6f1(var_1827e45669a6c403)) {
      return true;
    }
  }

  return false;
}

function private function_1b9949fdb11cd517() {
  if(!isDefined(self.keyring)) {
    return;
  }

  instanceslot = function_6e525a83b773221(#"hash_9c96d56491d2453c");

  if(!isDefined(instanceslot) || instanceslot.location == 0) {
    return;
  }

  [groupbundle, _] = common_inventory_groups::function_db5a1ed29a9116b2();
  maxkeys = common_inventory_groups::function_19a5a29f5cd0df45(groupbundle) ?? 8;
  location = instanceslot.location;

  for(i = 0; i < maxkeys; i++) {
    function_b86acd5b5496f84d(location, i);
  }

  sublocation = 0;

  foreach(keydata in self.keyring) {
    if(!isDefined(keydata.lootid)) {
      continue;
    }

    itembundle = common_item::function_b202b16941992cca(keydata.lootid);

    if(!itembundle.var_74fdf8cd1e01b989) {
      continue;
    }

    function_faae73a378ff8c45(keydata.lootid, 13, #"hash_9c96d56491d2453c", undefined, undefined, undefined, sublocation);
    newinstance = function_4c1e57c205fb4b91(self, #"hash_9c96d56491d2453c", sublocation);
    bundlename = common_item::function_e044c3e813daec3a(itembundle);

    if(isDefined(bundlename)) {
      function_b17acc4a951e49f5(bundlename, newinstance);
    }

    self function_c17a2151cfca6224(newinstance.instanceid, keydata.quantity);
    sublocation++;
  }
}

function private function_b0ee9317bf6219() {
  if(utility::issharedfuncdefined(#"instanceinventory", #"hash_edd08039698295a5")) {
    utility::callsharedfunc(#"instanceinventory", #"hash_edd08039698295a5", self);
    return;
  }

  if(!function_9003ead622d55c1c()) {
    return;
  }

  if(!isDefined(self.var_e6495f88793f9119)) {
    assertmsg("<dev string:x785>");
    return;
  }

  var_f0177fdb6fe5ce4f = [];
  primaryweaponinstance = function_4c1e57c205fb4b91(self, #"primaryweapon");

  if(function_ae3907698ee6e6f1(primaryweaponinstance)) {
    var_f0177fdb6fe5ce4f[var_f0177fdb6fe5ce4f.size] = primaryweaponinstance;
  }

  secondaryweaponinstance = function_4c1e57c205fb4b91(self, #"secondaryweapon");

  if(function_ae3907698ee6e6f1(secondaryweaponinstance)) {
    var_f0177fdb6fe5ce4f[var_f0177fdb6fe5ce4f.size] = secondaryweaponinstance;
  }

  var_1827e45669a6c403 = function_4c1e57c205fb4b91(self, #"backpackweapon");

  if(function_ae3907698ee6e6f1(var_1827e45669a6c403)) {
    var_f0177fdb6fe5ce4f[var_f0177fdb6fe5ce4f.size] = var_1827e45669a6c403;
  }

  foreach(var_d39e76292a80cbf0 in self.var_e6495f88793f9119) {
    var_5d6e192cde2e5074 = undefined;

    foreach(var_6c9b13167b43769b in var_f0177fdb6fe5ce4f) {
      var_85b1ae31949abce8 = function_9513862f69ec0498(1, var_d39e76292a80cbf0, 0);
      var_11d1e2ccd1d0520e = function_9513862f69ec0498(1, var_6c9b13167b43769b, 0);
      var_415e93408c0a9ba = function_9513862f69ec0498(15, var_d39e76292a80cbf0, 1);
      var_da1bf7543df43f1c = function_9513862f69ec0498(15, var_6c9b13167b43769b, 1);

      if(var_85b1ae31949abce8 == var_11d1e2ccd1d0520e && isDefined(var_415e93408c0a9ba) && isDefined(var_da1bf7543df43f1c) && var_415e93408c0a9ba == var_da1bf7543df43f1c) {
        var_5d6e192cde2e5074 = var_6c9b13167b43769b;
        break;
      }
    }

    if(!isDefined(var_5d6e192cde2e5074)) {
      var_7fed4344e9606a07 = function_77826520a07b6812(var_d39e76292a80cbf0);

      if(!isDefined(var_7fed4344e9606a07.var_4a5a5bf2e8b42f6e) || var_7fed4344e9606a07.var_4a5a5bf2e8b42f6e <= getsystemtime()) {
        newcooldown = getdvarint(@ "hash_40eb514e313dd3ef", 14400);

        if(getdvarint(@ "hash_6dc2f0452c76707d", 1)) {
          var_fbd13e01aac60ff0 = function_9513862f69ec0498(15, var_d39e76292a80cbf0, 1);

          if(isDefined(var_fbd13e01aac60ff0)) {
            switch (var_fbd13e01aac60ff0) {
              case #"hash_31100fbc01bd387c":
                newcooldown = getdvarint(@ "hash_618c3ca8c4897d2c", 7200);
                break;
              case #"hash_311012bc01bd3d35":
                newcooldown = getdvarint(@ "hash_618c3fa8c48983c5", 14400);
                break;
              case #"hash_311011bc01bd3ba2":
                newcooldown = getdvarint(@ "hash_618c3ea8c4898192", 21600);
                break;
            }
          }
        }

        newcooldown = getsystemtime() + newcooldown;
        self function_86c4417b398dd00(var_7fed4344e9606a07.instanceid, int(newcooldown));
      }

      continue;
    }

    if(var_5d6e192cde2e5074.kind != 14) {
      self function_1fe0234f56138fe1(var_5d6e192cde2e5074.instanceid);
      function_7467cfa870b97b5a(var_5d6e192cde2e5074.lootid, 14, var_5d6e192cde2e5074.location, var_5d6e192cde2e5074.sublocation, var_5d6e192cde2e5074.var_a834790f492b07f8);
      var_39e25c243a9df71e = self function_41f811caf4053d98(var_5d6e192cde2e5074.location, var_5d6e192cde2e5074.sublocation);

      if(isDefined(var_5d6e192cde2e5074.metadata) && function_ae3907698ee6e6f1(var_39e25c243a9df71e)) {
        var_2c0156b755dc476 = function_dba82bdee30f1799(var_5d6e192cde2e5074.metadata);
        self function_c0d5d134ef5e068(var_39e25c243a9df71e.instanceid, 0, var_2c0156b755dc476);
      }

      if(isDefined(var_5d6e192cde2e5074.var_c11bbd62e8f23645) && function_ae3907698ee6e6f1(var_39e25c243a9df71e)) {
        var_2c0156b755dc476 = function_dba82bdee30f1799(var_5d6e192cde2e5074.var_c11bbd62e8f23645);
        self function_c0d5d134ef5e068(var_39e25c243a9df71e.instanceid, 1, var_2c0156b755dc476);
      }
    }
  }
}

function function_dfecd60c4938fd9(player, itembundle, quantity = 1) {
  if(!itembundle.resources) {
    return;
  }

  foreach(resource in itembundle.resources) {
    if(resource.printtype) {
      resourceamount = resource.value * quantity;
      resourcebundle = getscriptbundle(resource.printtype);

      if(isDefined(resourcebundle)) {
        function_9176bef1ef34015a(player, resourcebundle, resourceamount);
      }
    }
  }
}

function private function_33120d622c8fa763(player) {
  if(!isDefined(player.var_f9027633b61e4fb7) || player.var_f9027633b61e4fb7.size == 0) {
    return;
  }

  foreach(ref, count in player.var_f9027633b61e4fb7) {
    itembundle = player namespace_37392b592b910192::function_f117580b04feee18(ref);

    foreach(resource in itembundle.resources) {
      if(resource.printtype) {
        resourcebundle = getscriptbundle(resource.printtype);

        if(resourcebundle) {
          function_9176bef1ef34015a(player, resourcebundle, count);
        }
      }
    }
  }
}

function function_189efb9dddbaac9c() {
  instance = function_4c1e57c205fb4b91(self, #"hash_57851388f6988a54");

  if(!function_ae3907698ee6e6f1(instance) || !instance.var_c11bbd62e8f23645[1] || !instance.var_c11bbd62e8f23645[1].value) {
    return;
  }

  function_295a263162af11ac(#"hash_57851388f6988a54");
  return int(function_9513862f69ec0498(1, instance, 1));
}

function function_5972859e700c5d59() {
  instance = function_4c1e57c205fb4b91(self, #"infil");

  if(function_ae3907698ee6e6f1(instance)) {
    function_295a263162af11ac(#"infil");
    return instance.lootid;
  }
}

function private function_f40306de6384b50(player, struct, class, var_4d5575c6f9ec8a5b) {
  if(!isPlayer(player) || isbot(player)) {
    return;
  }

  if(isDefined(player.changedarchetypeinfo)) {
    struct.loadoutarchetype = player.changedarchetypeinfo.archetype;
  } else {
    struct.loadoutarchetype = "archetype_assault";
  }

  if(player.var_c72cb0043263a756) {
    return;
  }

  wildcard = player class::function_facf39de1a82731a();
  weaponinstance = function_4c1e57c205fb4b91(player, #"primaryweapon");

  if(function_69b794916cb34595(player, weaponinstance)) {
    blueprintindex = function_4d465a88a4c974d3(weaponinstance.lootid);
    weaponstruct = player function_4da778f38e8b3044(weaponinstance, blueprintindex);
    struct.loadoutprimary = weaponstruct.weaponref;
    maxprimaryattachments = weapon::getmaxprimaryattachments(wildcard);

    for(attachmentindex = 0; attachmentindex < maxprimaryattachments; attachmentindex++) {
      struct.loadoutprimaryattachments[attachmentindex] = weaponstruct.attachmentrefs[attachmentindex];
      struct.loadoutprimaryattachmentids[attachmentindex] = weaponstruct.attachmentids[attachmentindex];
      tuningvalues = weaponstruct.var_b3ca7b468de89ea3[attachmentindex];

      if(isDefined(tuningvalues)) {
        struct.var_57a15af46a205668[struct.loadoutprimaryattachments[attachmentindex]] = tuningvalues;
      }
    }

    struct.loadoutprimarycamo = weaponstruct.weaponcamo;
    struct.loadoutprimaryreticle = weaponstruct.weaponreticle;
    struct.loadoutprimarylootitemid = weaponstruct.lootitemid;
    struct.loadoutprimaryvariantid = weaponstruct.weaponvariant;
    struct.loadoutprimarycosmeticattachment = weaponstruct.weaponcosmetic;

    for(var_f8f0e2ce91694637 = 0; var_f8f0e2ce91694637 < 5; var_f8f0e2ce91694637++) {
      struct.loadoutprimarystickers[var_f8f0e2ce91694637] = weaponstruct.weaponstickers[var_f8f0e2ce91694637];
    }

    struct.loadoutPrimaryBlueprintAttachmentIgnoreList = weaponstruct.var_daad5d0a48a7283e;
    player.var_eddebed5872b3b52[#"hash_95573b006ee1ee86"] = {
      #var_399f8f1ed1aefa0: function_dba82bdee30f1799(weaponinstance.var_c11bbd62e8f23645), #secure: function_dba82bdee30f1799(weaponinstance.metadata)
    };
  }

  weaponinstance = function_4c1e57c205fb4b91(player, #"secondaryweapon");

  if(function_69b794916cb34595(player, weaponinstance)) {
    blueprintindex = function_4d465a88a4c974d3(weaponinstance.lootid);
    weaponstruct = player function_4da778f38e8b3044(weaponinstance, blueprintindex);
    struct.loadoutsecondary = weaponstruct.weaponref;
    maxprimaryattachments = weapon::getmaxprimaryattachments(wildcard);

    for(attachmentindex = 0; attachmentindex < maxprimaryattachments; attachmentindex++) {
      struct.loadoutsecondaryattachments[attachmentindex] = weaponstruct.attachmentrefs[attachmentindex];
      struct.loadoutsecondaryattachmentids[attachmentindex] = weaponstruct.attachmentids[attachmentindex];
      tuningvalues = weaponstruct.var_b3ca7b468de89ea3[attachmentindex];

      if(isDefined(tuningvalues)) {
        struct.var_57a15af46a205668[struct.loadoutprimaryattachments[attachmentindex]] = tuningvalues;
      }
    }

    struct.loadoutsecondarycamo = weaponstruct.weaponcamo;
    struct.loadoutsecondaryreticle = weaponstruct.weaponreticle;
    struct.loadoutsecondarylootitemid = weaponstruct.lootitemid;
    struct.loadoutsecondaryvariantid = weaponstruct.weaponvariant;
    struct.loadoutsecondarycosmeticattachment = weaponstruct.weaponcosmetic;

    for(var_f8f0e2ce91694637 = 0; var_f8f0e2ce91694637 < 5; var_f8f0e2ce91694637++) {
      struct.loadoutsecondarystickers[var_f8f0e2ce91694637] = weaponstruct.weaponstickers[var_f8f0e2ce91694637];
    }

    struct.loadoutSecondaryBlueprintAttachmentIgnoreList = weaponstruct.var_daad5d0a48a7283e;
    player.var_eddebed5872b3b52[#"hash_95573c006ee1f039"] = {
      #var_399f8f1ed1aefa0: function_dba82bdee30f1799(weaponinstance.var_c11bbd62e8f23645), #secure: function_dba82bdee30f1799(weaponinstance.metadata)
    };
  }

  weaponinstance = function_4c1e57c205fb4b91(player, #"tertiaryweapon");
  var_ac4ec0de41e9893c = function_6e525a83b773221(#"tertiaryweapon");

  if(function_69b794916cb34595(player, weaponinstance) && !var_ac4ec0de41e9893c.var_54116755ee2cf69c) {
    blueprintindex = function_4d465a88a4c974d3(weaponinstance.lootid);
    weaponstruct = player function_4da778f38e8b3044(weaponinstance, blueprintindex);
    struct.loadouttertiary = weaponstruct.weaponref;
    maxprimaryattachments = weapon::getmaxprimaryattachments(wildcard);

    for(attachmentindex = 0; attachmentindex < maxprimaryattachments; attachmentindex++) {
      struct.loadoutTertiaryAttachments[attachmentindex] = weaponstruct.attachmentrefs[attachmentindex];
      struct.loadoutTertiaryAttachmentIDs[attachmentindex] = weaponstruct.attachmentids[attachmentindex];
      tuningvalues = weaponstruct.var_b3ca7b468de89ea3[attachmentindex];

      if(isDefined(tuningvalues)) {
        struct.var_57a15af46a205668[struct.loadoutprimaryattachments[attachmentindex]] = tuningvalues;
      }
    }

    struct.loadouttertiarycamo = weaponstruct.weaponcamo;
    struct.loadouttertiaryreticle = weaponstruct.weaponreticle;
    struct.loadoutTertiaryLootItemID = weaponstruct.lootitemid;
    struct.loadouttertiaryvariantid = weaponstruct.weaponvariant;
    struct.loadoutTertiaryCosmeticAttachment = weaponstruct.weaponcosmetic;

    for(var_f8f0e2ce91694637 = 0; var_f8f0e2ce91694637 < 5; var_f8f0e2ce91694637++) {
      struct.loadoutTertiaryStickers[var_f8f0e2ce91694637] = weaponstruct.weaponstickers[var_f8f0e2ce91694637];
    }

    struct.loadoutTertiaryBlueprintAttachmentIgnoreList = weaponstruct.var_daad5d0a48a7283e;
    player.var_eddebed5872b3b52[#"hash_c6ec28944cfa9eec"] = {
      #var_399f8f1ed1aefa0: function_dba82bdee30f1799(weaponinstance.var_c11bbd62e8f23645), #secure: function_dba82bdee30f1799(weaponinstance.metadata)
    };
  }

  function_4f399bf42d809c64(player, struct, 1);
}

function function_69b794916cb34595(player, weaponinstance) {
  if(!function_ae3907698ee6e6f1(weaponinstance)) {
    return false;
  }

  blueprintindex = function_4d465a88a4c974d3(weaponinstance.lootid);
  ismaptomapinfil = istrue(utility::callsharedfunc(#"instanceinventory", #"ismaptomapinfil"));

  if(blueprintindex == 0) {
    var_eb17b44f95ecb1e7 = common_item_database::function_db2360bc1c33f6f9(weaponinstance.lootid);

    if(isDefined(var_eb17b44f95ecb1e7)) {
      if(function_99a3c189718cdd9e(var_eb17b44f95ecb1e7)) {
        return false;
      } else {
        itembundle = getscriptbundle(var_eb17b44f95ecb1e7);

        if(isDefined(itembundle)) {
          if(!ismaptomapinfil && !itembundle.var_74fdf8cd1e01b989) {
            assertmsg("<dev string:xb3>" + player.name + "<dev string:x42c>" + common_item::function_d43f27b1302f1c44(weaponinstance.lootid) + "<dev string:x44f>" + weaponinstance.instanceid + "<dev string:x496>");
            return false;
          }
        }
      }
    }
  }

  return true;
}

function private function_356b34bdd1523108(player, struct, prefix, weaponslot) {}

function private function_834357b6721a42ff(player, struct) {
  function_4f399bf42d809c64(player, struct, 0);
}

function private function_4f399bf42d809c64(player, struct, var_9bd8db90f8939b0c) {
  if(!isPlayer(player) || isbot(player)) {
    return;
  }

  if(self.var_c72cb0043263a756) {
    return;
  }

  instanceslot = function_6e525a83b773221(#"lethal");
  iteminstance = function_4c1e57c205fb4b91(player, #"lethal");

  if(function_ae3907698ee6e6f1(iteminstance) && (!var_9bd8db90f8939b0c || instanceslot.var_54116755ee2cf69c)) {
    lootinfo = getlootiteminfofromid(iteminstance.lootid);

    if(isDefined(lootinfo) && isDefined(lootinfo.itemref)) {
      struct.loadoutequipmentprimary = lootinfo.itemref;
      struct.var_a1191d5606e653f0 = function_4d465a88a4c974d3(iteminstance.lootid);

      if(!isDefined(struct.var_a1191d5606e653f0)) {
        struct.var_a1191d5606e653f0 = 0;
      }

      if(struct.var_a1191d5606e653f0 > 0) {
        if(!isDefined(player.var_8cf9648fae56099c)) {
          player.var_8cf9648fae56099c = [];
        }

        if(!isDefined(player.var_92c60993d80d57b5)) {
          player.var_92c60993d80d57b5 = [];
        }

        player.var_8cf9648fae56099c[lootinfo.itemref] = struct.var_a1191d5606e653f0;
        player.var_92c60993d80d57b5[lootinfo.itemref] = iteminstance.lootid;
      }
    }
  }

  iteminstance = function_4c1e57c205fb4b91(player, #"tactical");

  if(function_ae3907698ee6e6f1(iteminstance) && (!var_9bd8db90f8939b0c || instanceslot.var_54116755ee2cf69c)) {
    lootinfo = getlootiteminfofromid(iteminstance.lootid);

    if(isDefined(lootinfo) && isDefined(lootinfo.itemref)) {
      struct.loadoutequipmentsecondary = lootinfo.itemref;
      struct.var_9481e959139fe88 = function_4d465a88a4c974d3(iteminstance.lootid);

      if(!isDefined(struct.var_9481e959139fe88)) {
        struct.var_9481e959139fe88 = 0;
      }

      if(struct.var_9481e959139fe88 > 0) {
        if(!isDefined(player.var_8cf9648fae56099c)) {
          player.var_8cf9648fae56099c = [];
        }

        if(!isDefined(player.var_92c60993d80d57b5)) {
          player.var_92c60993d80d57b5 = [];
        }

        player.var_8cf9648fae56099c[lootinfo.itemref] = struct.var_9481e959139fe88;
        player.var_92c60993d80d57b5[lootinfo.itemref] = iteminstance.lootid;
      }
    }
  }

  iteminstance = function_4c1e57c205fb4b91(player, #"fieldupgrade");

  if(function_ae3907698ee6e6f1(iteminstance) && (!var_9bd8db90f8939b0c || instanceslot.var_54116755ee2cf69c)) {
    lootinfo = getlootiteminfofromid(iteminstance.lootid);

    if(isDefined(lootinfo) && isDefined(lootinfo.itemref)) {
      struct.loadoutfieldupgrade1 = lootinfo.itemref;
    }
  }
}

function function_4da778f38e8b3044(instance, blueprintindex) {
  struct = spawnStruct();
  struct.attachmentrefs = [];
  struct.attachmentids = [];
  struct.var_b3ca7b468de89ea3 = [];
  struct.weaponcamo = "camo_none";
  struct.weaponreticle = "none";
  struct.weaponcosmetic = "charm_none";
  struct.var_c325d12dda0a389b = int(function_9513862f69ec0498(8, instance, 1) ?? 0);
  struct.weaponstickers = [];
  struct.attachmentslots = function_9513862f69ec0498(9, instance, 0);
  lootinfo = getlootiteminfofromid(instance.lootid);
  weaponassetname = function_357526af7a89075f(instance.lootid);
  assert(weaponassetname, "<dev string:x7f8>" + instance.lootid);

  if(isDefined(blueprintindex) && isDefined(lootinfo.itemref)) {
    struct.lootitemid = instance.lootid;
    struct.weaponref = weapon::getweaponrootname(weaponassetname);
    struct.weaponvariant = blueprintindex;
  } else {
    itembundle = common_item::function_b202b16941992cca(instance.lootid, [#"lootitemtype", #"ref"]);

    if(isDefined(itembundle)) {
      loottype = common_item::function_16e8c106491eeaca(itembundle);

      if(loottype == "weapon") {
        struct.lootitemid = instance.lootid;
        struct.weaponref = itembundle.ref;
        struct.weaponvariant = function_4d465a88a4c974d3(instance.lootid);
      } else {
        assertmsg("<dev string:x81d>" + "<dev string:x892>" + instance.lootid + "<dev string:x8aa>" + loottype + "<dev string:x496>");
      }
    }
  }

  if(!isDefined(struct.lootitemid) || struct.lootitemid == 0) {
    struct.lootitemid = 0;
    struct.weaponref = level.defaultfist.basename;
    struct.weaponvariant = 0;
    return struct;
  }

  numattachments = 0;

  if(isDefined(instance.var_a834790f492b07f8)) {
    var_ec96f3fca615049 = int(function_9513862f69ec0498(13, instance, 1) ?? 0);
    defaultattachments = getweapondefaultattachments(weaponassetname);
    var_ae71f5b7a842cc31 = 0;

    while(var_ae71f5b7a842cc31 < 22) {
      childlootid = instance.var_a834790f492b07f8[var_ae71f5b7a842cc31];

      if(childlootid == 0) {} else {
        var_ed0e14e14d25ff36 = loot::function_52cf8374c44a4ff5(childlootid);

        if(!isDefined(var_ed0e14e14d25ff36)) {} else {
          var_f0c55b0f7e5ef927 = loot::function_f54ecb89dfab8e8c(childlootid);

          if(!isDefined(var_f0c55b0f7e5ef927)) {
            assertmsg("<dev string:x8b9>" + var_ed0e14e14d25ff36 + "<dev string:x8f1>" + childlootid + "<dev string:x8fb>" + instance.instanceid + "<dev string:x496>");
          } else {
            switch (var_ed0e14e14d25ff36) {
              case #"hash_4a01666eb6c388c8":
                attachmentref = loot::function_5fea6a6dee392b8(childlootid, weaponassetname);

                if(!isDefined(attachmentref)) {
                  assertmsg("<dev string:x931>" + childlootid + "<dev string:x97c>" + weaponassetname + "<dev string:x8fb>" + instance.instanceid + "<dev string:x496>");
                  break;
                }

                var_4ac84104531b60f7 = weapon::function_e0801e95ac4c4925(attachmentref, [#"lootid"]);

                if(!isDefined(var_4ac84104531b60f7)) {
                  assertmsg("<dev string:x98e>" + attachmentref + "<dev string:x8fb>" + instance.instanceid + "<dev string:x496>");
                  break;
                }

                attachmentslot = getattachmentslot(weaponassetname, attachmentref);

                if(attachmentslot == "") {
                  assertmsg("<dev string:x9df>" + attachmentref + "<dev string:x97c>" + weaponassetname + "<dev string:x8fb>" + instance.instanceid + "<dev string:x496>");
                  break;
                }

                if(arraycontains(defaultattachments, attachmentref)) {
                  break;
                }

                if(attachmentslot != "conversionkit" && [[utility::getsharedfunc(#"weapons", #"attachmentisselectable")]](struct.weaponref, attachmentref)) {
                  numattachments++;
                }

                if(numattachments > weapon::getmaxprimaryattachments(class::function_facf39de1a82731a())) {
                  assertmsg("<dev string:xa1d>" + instance.instanceid + "<dev string:xa5e>" + struct.attachmentrefs.size + "<dev string:xa6b>");
                  break;
                }

                struct.attachmentrefs[struct.attachmentrefs.size] = attachmentref;
                struct.attachmentids[struct.attachmentids.size] = function_5a8beea9d65ebe8f(weaponassetname, attachmentref, childlootid);
                break;
              case #"hash_a12afa2995fb2059":
                if(struct.weaponcamo != "camo_none") {
                  assertmsg("<dev string:xa1d>" + instance.instanceid + "<dev string:xaa8>");
                  break;
                }

                bundledata = getscriptbundlefieldvalues(hashcat(%"hash_1345cc24140e89b8", var_f0c55b0f7e5ef927), [#"ref", #"weaponref"]);

                if(!(isDefined(bundledata) && isDefined(bundledata.ref))) {
                  assertmsg("<dev string:xac8>" + childlootid + "<dev string:x8fb>" + instance.instanceid + "<dev string:x496>");
                  break;
                }

                struct.weaponcamo = bundledata.ref;

                if(bundledata.weaponref) {
                  if(!isDefined(level.var_d2196df9bcc1f0ce)) {
                    level.var_d2196df9bcc1f0ce = [];
                  }

                  if(!isDefined(level.var_d2196df9bcc1f0ce[bundledata.ref])) {
                    level.var_d2196df9bcc1f0ce[bundledata.ref] = [];
                  }

                  level.var_d2196df9bcc1f0ce[bundledata.ref][bundledata.weaponref] = childlootid;
                }

                break;
              case #"hash_3945637d52ccf689":
              case #"hash_aca593b48f7018c2":
                if(struct.weaponcosmetic != "charm_none" && struct.weaponcosmetic != "gunscreen_none") {
                  assertmsg("<dev string:xa1d>" + instance.instanceid + "<dev string:xb0d>");
                  break;
                }

                struct.weaponcosmetic = var_f0c55b0f7e5ef927;
                break;
              case #"hash_4b155f83e05788f7":
                if(struct.weaponreticle != "none") {
                  assertmsg("<dev string:xa1d>" + instance.instanceid + "<dev string:xb31>");
                }

                struct.weaponreticle = var_f0c55b0f7e5ef927;
                break;
              case #"hash_249ba0b9f7d065fc":
                if(struct.weaponstickers.size >= 5) {
                  assertmsg("<dev string:xa1d>" + instance.instanceid + "<dev string:xb54>");
                  break;
                }

                while(!(var_ec96f3fca615049 & 1 << struct.weaponstickers.size) && struct.weaponstickers.size < 5) {
                  struct.weaponstickers[struct.weaponstickers.size] = "none";
                }

                struct.weaponstickers[struct.weaponstickers.size] = var_f0c55b0f7e5ef927;
                break;
              default:
                assertmsg("<dev string:xb81>" + var_ed0e14e14d25ff36 + "<dev string:xbbb>" + instance.instanceid + "<dev string:x496>");
                break;
            }
          }
        }
      }

      var_ae71f5b7a842cc31 += 1;
    }
  }

  if(struct.weaponvariant > 0) {
    struct.var_daad5d0a48a7283e = weapon::function_2374da6f1b4fad4e(weaponassetname, struct.weaponvariant);
    struct.var_daad5d0a48a7283e = arrayremove(struct.var_daad5d0a48a7283e, struct.attachmentrefs);
  }

  if(isDefined(instance.var_c11bbd62e8f23645)) {
    for(i = 2; i <= 6; i++) {
      value = function_9513862f69ec0498(i, instance, 1);

      if(isDefined(value) && int(value) != 0) {
        value = int(value);
        valuex = value & 255;
        valuey = value >> 8;
        struct.var_b3ca7b468de89ea3[i - 2] = [function_4bd7309db3ebaf5c(valuex), function_4bd7309db3ebaf5c(valuey)];
      }
    }
  }

  return struct;
}

function private function_5a8beea9d65ebe8f(weaponassetname, attachment, variantlootid) {
  blueprints = function_d3cb2c9aad7e9c4(weaponassetname, attachment);

  foreach(variantindex, attachmentdata in blueprints) {
    attachmentlootid = attachmentdata.lootid;

    if(variantlootid == attachmentlootid) {
      return variantindex;
    }
  }

  return 0;
}

function private function_1136b3843dc9e18d(weaponassetname, attachment, variantid) {
  blueprints = function_d3cb2c9aad7e9c4(weaponassetname, attachment);

  foreach(variantindex, attachmentdata in blueprints) {
    if(variantindex == variantid) {
      return attachmentdata.lootid;
    }
  }
}

function function_810ff28b87bdefcc() {
  if(!isDefined(level.var_c45078ea3ac015d5)) {
    gametypescriptbundle = getgametypescriptbundle();
    level.var_c45078ea3ac015d5 = gametypescriptbundle.var_43d9ad0c052515ea ?? 1;
  }

  return level.var_c45078ea3ac015d5;
}

function function_71d5424a56326d82(...) {
  operatorlootid = function_9e0fd7c396c4ab1b();

  if(operatorlootid != 0) {
    return loot::function_f54ecb89dfab8e8c(operatorlootid);
  }
}

function function_4cf88b6754916a38(...) {
  operatorskinlootid = function_28900b4cd4bb46d2();

  if(operatorskinlootid != 0) {
    return loot::function_f54ecb89dfab8e8c(operatorskinlootid);
  }
}

function function_9e0fd7c396c4ab1b(...) {
  operatorinstance = function_4c1e57c205fb4b91(self, #"operator");

  if(function_ae3907698ee6e6f1(operatorinstance)) {
    return operatorinstance.lootid;
  }

  return 0;
}

function function_28900b4cd4bb46d2(...) {
  operatorinstance = function_4c1e57c205fb4b91(self, #"operator");

  if(function_ae3907698ee6e6f1(operatorinstance)) {
    if(isDefined(operatorinstance.var_a834790f492b07f8[0])) {
      return operatorinstance.var_a834790f492b07f8[0];
    }
  }

  return 0;
}

function function_d549c4f3d148fd19(player) {
  operatorinstance = function_4c1e57c205fb4b91(self, #"operator");

  if(function_ae3907698ee6e6f1(operatorinstance)) {
    if(isDefined(operatorinstance.var_a834790f492b07f8[1])) {
      return operatorinstance.var_a834790f492b07f8[1];
    }
  }

  return 0;
}

function function_8d761e58e114e5c4() {
  operatorinstance = function_4c1e57c205fb4b91(self, #"operator");

  if(function_ae3907698ee6e6f1(operatorinstance)) {
    var_1ded60fe37423660 = function_9513862f69ec0498(2, operatorinstance, 1);

    if(var_1ded60fe37423660) {
      return var_1ded60fe37423660;
    }
  }

  return 0;
}

function function_9513862f69ec0498(key, instance, var_75ff6bcc38c69d41, var_fdb039ad3e8ca8ba) {
  if(!isDefined(key) || !isDefined(instance)) {
    return;
  }

  metadata = instance.metadata;

  if(var_75ff6bcc38c69d41) {
    metadata = instance.var_c11bbd62e8f23645;
  }

  if(!isDefined(metadata)) {
    return;
  }

  foreach(data in metadata) {
    if(key == data.key) {
      if(var_fdb039ad3e8ca8ba) {
        return [data.value, data.valuelow, data.valuehigh];
      }

      return data.value;
    }
  }
}

function function_1f613da4ed6f2986(key, quantity, instance, var_75ff6bcc38c69d41) {
  oldvalue = function_9513862f69ec0498(key, instance, var_75ff6bcc38c69d41, 0);

  if(!isDefined(oldvalue)) {
    oldvalue = 0;
  } else {
    oldvalue = int(oldvalue);
  }

  function_a568f4d2f7413a60([key], [oldvalue + quantity], instance, var_75ff6bcc38c69d41);
}

function function_b17acc4a951e49f5(itemspawnentry, instance) {
  stringindex = function_43b5ed5a14a56573(#"hash_80fe616a66bc2b79", itemspawnentry);

  if(isDefined(stringindex)) {
    function_a568f4d2f7413a60([14], [stringindex], instance, 1);
  }
}

function function_a568f4d2f7413a60(keys, values, instance, var_75ff6bcc38c69d41) {
  if(!(isDefined(keys) && isDefined(values) && isDefined(instance))) {
    assert(isDefined(keys), "<dev string:xbf3>");
    assert(isDefined(values), "<dev string:xc51>");
    assert(isDefined(instance), "<dev string:xcb1>");

    return;
  }

  if(!isarray(keys)) {
    keys = [keys];
  }

  if(!isarray(values)) {
    values = [values];
  }

  assert(keys.size == values.size, "<dev string:xd0d>");
  var_747d95d8c40a796 = instance.metadata;
  var_214e98cb05c744bf = 0;
  var_6a8192f6dc846d84 = 0;

  if(var_75ff6bcc38c69d41) {
    var_747d95d8c40a796 = instance.var_c11bbd62e8f23645;
    var_214e98cb05c744bf = 1;
    var_6a8192f6dc846d84 = 0;
  }

  var_6eabc1c697a96269 = [];

  foreach(data in var_747d95d8c40a796) {
    if(data.key == var_6a8192f6dc846d84) {
      continue;
    }

    var_ee2a8abe9f45ac18 = var_6eabc1c697a96269.size;
    var_6eabc1c697a96269[var_ee2a8abe9f45ac18] = [];
    var_6eabc1c697a96269[var_ee2a8abe9f45ac18][0] = data.key;
    var_6eabc1c697a96269[var_ee2a8abe9f45ac18][1] = int(data.value);
  }

  foreach(keyindex, key in keys) {
    overriden = 0;

    foreach(index, kvp in var_6eabc1c697a96269) {
      if(key == kvp[0]) {
        var_6eabc1c697a96269[index][1] = values[keyindex];
        overriden = 1;
        break;
      }
    }

    if(!overriden) {
      var_ee2a8abe9f45ac18 = var_6eabc1c697a96269.size;
      var_6eabc1c697a96269[var_ee2a8abe9f45ac18] = [];
      var_6eabc1c697a96269[var_ee2a8abe9f45ac18][0] = key;
      var_6eabc1c697a96269[var_ee2a8abe9f45ac18][1] = values[keyindex];
    }
  }

  self function_c0d5d134ef5e068(instance.instanceid, var_214e98cb05c744bf, var_6eabc1c697a96269);
}

function function_dba82bdee30f1799(instancemetadata) {
  var_92b09215dc7116db = [];

  foreach(data in instancemetadata) {
    offset = var_92b09215dc7116db.size;
    var_92b09215dc7116db[offset] = [];
    var_92b09215dc7116db[offset][0] = data.key;
    var_92b09215dc7116db[offset][1] = int(data.value);
  }

  return var_92b09215dc7116db;
}

function function_5b445333c898cc36(kind, var_85e0a8cff5331603, weaponobj) {
  instanceslot = function_6e525a83b773221(var_85e0a8cff5331603);

  if(!isDefined(instanceslot) || instanceslot.location == 0) {
    return;
  }

  location = instanceslot.location;
  sublocation = instanceslot.sublocation;
  lootid = weapon::getweaponlootid(weaponobj);
  subcomponents = function_1e555380baacc77f(weaponobj);
  self function_c178641b0ba5bf6f(lootid, kind, location, sublocation, subcomponents);
}

function private function_db5d35a47ac2e15c(params) {
  utility::ent_flag_set("dropped_item");

  if(isDefined(params.item) && isDefined(params.item.weaponobj)) {
    weaponobj = item_weapon::function_e7484276ad85f220(#"hash_95573b006ee1ee86");

    if(isDefined(weaponobj) && issameweapon(weaponobj, params.item.weaponobj, 1)) {
      if(isDefined(self.var_eddebed5872b3b52[#"hash_95573b006ee1ee86"])) {
        params.item.var_eddebed5872b3b52 = self.var_eddebed5872b3b52[#"hash_95573b006ee1ee86"];
        self.var_eddebed5872b3b52[#"hash_95573b006ee1ee86"] = undefined;
      }

      return;
    }

    weaponobj = item_weapon::function_e7484276ad85f220(#"hash_95573c006ee1f039");

    if(isDefined(weaponobj) && issameweapon(weaponobj, params.item.weaponobj, 1)) {
      if(isDefined(self.var_eddebed5872b3b52[#"hash_95573c006ee1f039"])) {
        params.item.var_eddebed5872b3b52 = self.var_eddebed5872b3b52[#"hash_95573c006ee1f039"];
        self.var_eddebed5872b3b52[#"hash_95573c006ee1f039"] = undefined;
      }

      return;
    }

    weaponobj = item_weapon::function_e7484276ad85f220(#"hash_c6ec28944cfa9eec");

    if(isDefined(weaponobj) && issameweapon(weaponobj, params.item.weaponobj, 1)) {
      if(isDefined(self.var_eddebed5872b3b52[#"hash_c6ec28944cfa9eec"])) {
        params.item.var_eddebed5872b3b52 = self.var_eddebed5872b3b52[#"hash_c6ec28944cfa9eec"];
        self.var_eddebed5872b3b52[#"hash_c6ec28944cfa9eec"] = undefined;
      }

      return;
    }

    weaponobj = item_weapon::function_e7484276ad85f220(#"hash_bb118ed9439dfc4");

    if(isDefined(weaponobj) && issameweapon(weaponobj, params.item.weaponobj, 1)) {
      if(isDefined(self.var_eddebed5872b3b52[#"hash_bb118ed9439dfc4"])) {
        params.item.var_eddebed5872b3b52 = self.var_eddebed5872b3b52[#"hash_bb118ed9439dfc4"];
        self.var_eddebed5872b3b52[#"hash_bb118ed9439dfc4"] = undefined;
      }

      return;
    }
  }
}

function private function_b3b00a69365acc69(params) {
  if(isDefined(params.item) && isDefined(params.item.var_eddebed5872b3b52)) {
    if(params.tobackpack) {
      weaponobj = item_weapon::function_e7484276ad85f220(#"hash_bb118ed9439dfc4");

      if(isDefined(weaponobj) && issameweapon(weaponobj, params.item.weaponobj, 1)) {
        self.var_eddebed5872b3b52[#"hash_bb118ed9439dfc4"] = params.item.var_eddebed5872b3b52;
        return;
      }

      return;
    }

    weaponobj = item_weapon::function_e7484276ad85f220(#"hash_95573b006ee1ee86");

    if(isDefined(weaponobj) && issameweapon(weaponobj, params.item.weaponobj, 1)) {
      self.var_eddebed5872b3b52[#"hash_95573b006ee1ee86"] = params.item.var_eddebed5872b3b52;
      return;
    }

    weaponobj = item_weapon::function_e7484276ad85f220(#"hash_95573c006ee1f039");

    if(isDefined(weaponobj) && issameweapon(weaponobj, params.item.weaponobj, 1)) {
      self.var_eddebed5872b3b52[#"hash_95573c006ee1f039"] = params.item.var_eddebed5872b3b52;
      return;
    }

    weaponobj = item_weapon::function_e7484276ad85f220(#"hash_c6ec28944cfa9eec");

    if(isDefined(weaponobj) && issameweapon(weaponobj, params.item.weaponobj, 1)) {
      self.var_eddebed5872b3b52[#"hash_c6ec28944cfa9eec"] = params.item.var_eddebed5872b3b52;
      return;
    }
  }
}

function function_3170decee5857e88() {
  if(utility::issharedfuncdefined(#"instanceinventory", #"hash_8c18cf11004c69a2")) {
    utility::callsharedfunc(#"instanceinventory", #"hash_8c18cf11004c69a2", self);
    return;
  }

  var_ada4fa53db68ba89 = getdvarint(@ "hash_5c869b8df5b17357", 0);

  if(var_ada4fa53db68ba89 > 0 && !utility::ent_flag("dropped_item")) {
    if(gettime() <= utility::function_4b74c15943231980(var_ada4fa53db68ba89)) {
      return;
    }
  }

  function_c6d8b10d084c2004();
  function_9e6c1e3a398e502d();
}

function function_c6d8b10d084c2004(var_2eb465b3a0ffa520) {
  foreach(slot in level.var_dbfa02b2281d0b30) {
    if(slot.location == 0 || !var_2eb465b3a0ffa520 && !slot.wipeondeath) {
      continue;
    }

    iteminstance = self function_41f811caf4053d98(slot.location, slot.sublocation);

    if(!function_ae3907698ee6e6f1(iteminstance)) {
      continue;
    }

    function_b86acd5b5496f84d(slot.location, slot.sublocation);
  }
}

function function_9e6c1e3a398e502d() {
  for(backpackindex = 0; backpackindex < common_inventory::function_7d8024a0beed38ae(); backpackindex++) {
    function_295a263162af11ac(#"backpackcontents", backpackindex);
  }
}

function function_37fdf19667fcb5f6() {
  function_295a263162af11ac(#"scratchprimary");
  function_295a263162af11ac(#"scratchsecondary");
}

function function_295a263162af11ac(var_85e0a8cff5331603, var_16e703d46e75b118 = 0) {
  instanceslot = function_6e525a83b773221(var_85e0a8cff5331603);

  if(!isDefined(instanceslot) || instanceslot.location == 0) {
    return;
  }

  instance = self function_41f811caf4053d98(instanceslot.location, instanceslot.sublocation + var_16e703d46e75b118);

  if(function_ae3907698ee6e6f1(instance)) {
    self function_1fe0234f56138fe1(instance.instanceid);
  }
}

function function_b86acd5b5496f84d(location, sublocation) {
  instance = self function_41f811caf4053d98(location, sublocation);

  if(function_ae3907698ee6e6f1(instance)) {
    self function_1fe0234f56138fe1(instance.instanceid);
  }
}

function function_daebd5f98ef84efd(weaponslot) {
  switch (weaponslot) {
    case 1:
      return #"secondaryweapon";
    case 2:
      return #"tertiaryweapon";
    case 3:
      return #"backpackweapon";
    case 0:
    default:
      return #"primaryweapon";
  }
}

function function_1e5fd659146e4d80(weaponslot) {
  if(!isenabled()) {
    return;
  }

  instanceslot = function_daebd5f98ef84efd(weaponslot);
  function_295a263162af11ac(instanceslot);
}

function function_843e185e3cd37eb1(weaponslot) {
  if(!isenabled()) {
    return;
  }

  instanceslot = function_daebd5f98ef84efd(weaponslot);
  return function_4c1e57c205fb4b91(self, instanceslot);
}

function private function_e19d6e094a0f9a89() {
  if(!isDefined(level.var_10aa664933a3ead0)) {
    level.var_10aa664933a3ead0 = getdvarint(@ "hash_3a0b46b826670c2b", 0);
  }

  return level.var_10aa664933a3ead0;
}

function private getupgradecount(sublocation) {
  if(function_e19d6e094a0f9a89()) {
    return 1;
  }

  return self function_d2d396f77637ea86(sublocation) ?? 0;
}

function function_902ad22eabe0eeeb(sublocation) {
  return getupgradecount(sublocation) > 0;
}

function function_9605bf8a150ed652(player, var_85e0a8cff5331603) {
  instanceslot = function_6e525a83b773221(var_85e0a8cff5331603);
  return player function_902ad22eabe0eeeb(instanceslot.sublocation);
}

function private function_558bd431b283bbab() {
  if(!isDefined(level.var_4398e1e72f9e4002)) {
    level.var_4398e1e72f9e4002 = getdvarfloat(@ "hash_4d31327236448d75", 0.05);
  }

  return level.var_4398e1e72f9e4002;
}

function function_e8c80d2fa9b2512e() {
  if(!isenabled()) {
    return 0;
  }

  upgradecount = getupgradecount(14);
  return upgradecount * function_558bd431b283bbab();
}

function function_faae73a378ff8c45(lootid, kind, var_85e0a8cff5331603, components, metadata, var_c11bbd62e8f23645, var_16e703d46e75b118 = 0) {
  instanceslot = function_6e525a83b773221(var_85e0a8cff5331603);

  if(!isDefined(instanceslot) || instanceslot.location == 0) {
    return;
  }

  function_7467cfa870b97b5a(lootid, kind, instanceslot.location, instanceslot.sublocation + var_16e703d46e75b118, components, metadata, var_c11bbd62e8f23645);
}

function function_7467cfa870b97b5a(lootid, kind, location, sublocation, components = [], metadata = [], var_c11bbd62e8f23645 = []) {
  self function_c178641b0ba5bf6f(lootid, kind, location, sublocation, components, metadata, var_c11bbd62e8f23645);
}

function function_7529ec37c096b680() {
  return {
    #lootid: 0, #instanceid: "0"};
}

function function_ae3907698ee6e6f1(instance) {
  return isDefined(instance) && instance.instanceid != "0" && instance.lootid != 0;
}

function private function_77826520a07b6812(iteminstance) {
  if(isDefined(iteminstance) && isDefined(iteminstance.var_c11bbd62e8f23645)) {
    if(iteminstance.kind == 17) {
      assertmsg("<dev string:xd8b>");
      return function_7529ec37c096b680();
    }

    foreach(metadata in iteminstance.var_c11bbd62e8f23645) {
      if(metadata.key == 15) {
        return self function_41f811caf4053d98(5, int(metadata.value) - 1);
      }
    }
  }

  return function_7529ec37c096b680();
}

function private function_bc8e9ab9a89df0bf(iteminstance) {
  if(isDefined(iteminstance) && isDefined(iteminstance.var_c11bbd62e8f23645)) {
    if(iteminstance.kind != 17) {
      assertmsg("<dev string:xe09>");
      return function_7529ec37c096b680();
    }

    foreach(metadata in iteminstance.var_c11bbd62e8f23645) {
      if(metadata.key == 15) {
        return self function_41f811caf4053d98(6, int(metadata.value) - 1);
      }
    }
  }

  return function_7529ec37c096b680();
}

function function_2874be8df9b65535(iteminstance) {
  if(!function_ae3907698ee6e6f1(iteminstance)) {
    return;
  }

  return common_item::function_b202b16941992cca(iteminstance.lootid);
}

function function_b258e1b57fbb92f3(slotname) {
  if(!isDefined(self.var_eddebed5872b3b52)) {
    self.var_eddebed5872b3b52 = [];
  }

  weaponmetadata = self.var_eddebed5872b3b52[slotname];

  if(isDefined(weaponmetadata)) {
    var_f4c73fbd6866b07 = 0;

    foreach(data in weaponmetadata.secure) {
      if(data[0] == 1) {
        if(data[1] == self.var_1fa81a0e31f08222) {
          var_f4c73fbd6866b07 = 1;
        }

        break;
      }
    }

    if(var_f4c73fbd6866b07) {
      foreach(data in weaponmetadata.var_399f8f1ed1aefa0) {
        if(data[0] == 15) {
          return data[1];
        }
      }
    }
  }
}

function function_414fe7abd6cb9cdc(location, sublocation, reductionseconds) {
  instance = self function_41f811caf4053d98(location, sublocation);

  if(!function_ae3907698ee6e6f1(instance)) {
    return;
  }

  currentcooldown = instance.var_4a5a5bf2e8b42f6e ?? 0;

  if(currentcooldown <= getsystemtime()) {
    return;
  }

  self function_86c4417b398dd00(instance.instanceid, int(max(currentcooldown - reductionseconds, 0)));
}

function private function_b476039704194ec4() {
  if(!isDefined(level.var_75f5a342c888c093)) {
    level.var_75f5a342c888c093 = getdvarint(@ "hash_9f2df0e295940dc4", 0);
  }

  return istrue(level.var_75f5a342c888c093);
}

function function_a9c1208833ddfc8e(var_d1e58031a710f96a) {
  if(!isPlayer(self)) {
    assertmsg("<dev string:xe9a>");
    return false;
  }

  if(function_b476039704194ec4()) {
    return true;
  }

  if(!isenabled()) {
    return false;
  }

  return function_40ebf70d26a3b7eb(var_d1e58031a710f96a) > 0;
}

function function_40ebf70d26a3b7eb(var_d1e58031a710f96a) {
  if(function_b476039704194ec4()) {
    return 1;
  }

  if(!isenabled()) {
    return 0;
  }

  return self function_3bf6be64d239b853(var_d1e58031a710f96a);
}

function function_c05f6e2368edac4(weaponobj, bundlename) {
  lootid = weapon::getweaponlootid(weaponobj);

  if(lootid == 0 && isDefined(bundlename)) {
    lootid = common_item::function_b01955b20c77371d(bundlename);
  }

  return lootid;
}

function function_34f09daaeaad639e(weaponobj, bundlename, instanceid = -1) {
  lootid = function_c05f6e2368edac4(weaponobj, bundlename);
  var_a834790f492b07f8 = function_1e555380baacc77f(weaponobj);
  rarity = undefined;

  if(isDefined(weaponobj.basename) && weaponobj.basename != "none" && isPlayer(self)) {
    rarity = item_weapon::function_fb81bd2fe070faa6(weaponobj);
  }

  return {
    #rarity: rarity, #instanceid: instanceid, #var_a834790f492b07f8: var_a834790f492b07f8, #lootid: lootid
  };
}

function function_ba123c1855fc926(instance) {
  blueprintindex = function_4d465a88a4c974d3(instance.lootid);
  weaponinfo = function_4da778f38e8b3044(instance, blueprintindex);
  weapon = weapon::function_a972ae5c8fb5933(weaponinfo);
  return weapon;
}

function function_1e555380baacc77f(weaponobj) {
  weaponrootname = weapon::getweaponrootname(weaponobj);
  subcomponents = [];

  if(isDefined(weaponobj.attachments)) {
    defaultattachments = getweapondefaultattachments(weaponobj);

    foreach(attachment in weaponobj.attachments) {
      isdefault = arraycontains(defaultattachments, attachment);
      isselectable = utility::callsharedfunc(#"weapons", #"attachmentisselectable", weaponobj, attachment);

      if(weaponobj.attachmentvarindices[attachment] > 0) {
        attachmentlootid = function_1136b3843dc9e18d(weaponobj.basename, attachment, weaponobj.attachmentvarindices[attachment]);

        if(!isDefined(attachmentlootid)) {
          attachmentlootid = weapon::getattachmentlootid(weaponrootname, attachment);
        }

        subcomponents[subcomponents.size] = attachmentlootid;
        continue;
      }

      if(!isdefault && isselectable) {
        subcomponents[subcomponents.size] = weapon::getattachmentlootid(weaponrootname, attachment);
      }
    }
  }

  if(isDefined(weaponobj.camo)) {
    var_d2196df9bcc1f0ce = level.var_d2196df9bcc1f0ce[weaponobj.camo][weaponrootname];

    if(var_d2196df9bcc1f0ce) {
      subcomponents[subcomponents.size] = var_d2196df9bcc1f0ce;
    } else {
      subcomponents[subcomponents.size] = loot::getlootidfromref(weaponobj.camo);
    }
  }

  if(isDefined(weaponobj.reticle)) {
    var_36afc0adc8510fbe = function_64144d3177c6bcce(weaponobj);

    if(var_36afc0adc8510fbe) {
      reticleLootID = getscriptbundlefieldvalue(var_36afc0adc8510fbe, #"lootid") ?? 0;

      if(reticleLootID != 0) {
        subcomponents[subcomponents.size] = reticleLootID;
      }
    }
  }

  if(isDefined(weaponobj.var_d6c5c33b303588a)) {
    subcomponents[subcomponents.size] = loot::getlootidfromref(weaponobj.var_d6c5c33b303588a.charmref);
  }

  if(isDefined(weaponobj.stickerslot0) && weaponobj.stickerslot0 != "sticker_none") {
    subcomponents[subcomponents.size] = loot::getlootidfromref(function_41bec0232e24ee41(weaponobj.stickerslot0, "i/"));
  }

  if(isDefined(weaponobj.stickerslot1) && weaponobj.stickerslot1 != "sticker_none") {
    subcomponents[subcomponents.size] = loot::getlootidfromref(function_41bec0232e24ee41(weaponobj.stickerslot1, "i/"));
  }

  if(isDefined(weaponobj.stickerslot2) && weaponobj.stickerslot2 != "sticker_none") {
    subcomponents[subcomponents.size] = loot::getlootidfromref(function_41bec0232e24ee41(weaponobj.stickerslot2, "i/"));
  }

  if(isDefined(weaponobj.stickerslot3) && weaponobj.stickerslot3 != "sticker_none") {
    subcomponents[subcomponents.size] = loot::getlootidfromref(function_41bec0232e24ee41(weaponobj.stickerslot3, "i/"));
  }

  if(isDefined(weaponobj.var_73762c7cb8b2063) && weaponobj.var_73762c7cb8b2063 != "sticker_none") {
    subcomponents[subcomponents.size] = loot::getlootidfromref(function_41bec0232e24ee41(weaponobj.var_73762c7cb8b2063, "i/"));
  }

  utility::callsharedfunc(#"instanceinventory", #"hash_33b349611dba5601", weaponobj, subcomponents);
  return subcomponents;
}

function function_d40581772670a3e(player) {
  subcomponents = [];
  var_ee25febfa78c91e = player.rigslots;

  foreach(module in var_ee25febfa78c91e) {
    name = common_item_database::function_a4f0a21951180013(module);

    if(!name) {
      continue;
    }

    itembundle = getscriptbundlefieldvalues(name, [#"ref", #"hash_a3136e2196e1d61a"]);

    if(!itembundle.var_74fdf8cd1e01b989) {
      continue;
    }

    lootid = common_item::items_getlootidfromref(itembundle.ref);

    if(!isDefined(lootid)) {
      continue;
    }

    subcomponents[subcomponents.size] = lootid;
  }

  return subcomponents;
}

function private function_9176bef1ef34015a(player, resourcebundle, quantity) {
  resourceid = level.var_dd675d2bd46d6e5f[resourcebundle.var_898b66f2326be513];

  if(isDefined(resourceid)) {
    before = player function_b68ced2de078c8cc(resourceid);
    player function_7de0e979b2a80889(resourceid, quantity);
    after = player function_b68ced2de078c8cc(resourceid);
    added = after - before;

    if(added < quantity) {
      if(!isDefined(self.var_f98e688273793859)) {
        self.var_f98e688273793859 = 0;
      }

      self.var_f98e688273793859 += quantity - added;
    }
  }

  if(isDefined(resourcebundle.challengebit)) {
    challenges::function_f28537541380c90a(player, quantity, resourcebundle.challengebit);
  }
}

function function_d9382cb4b4fd3cfe() {
  if(!isenabled()) {
    return currency::get_currency_amount("<dev string:xed5>");
  }

  var_1330369031ef7c04 = level.var_dd675d2bd46d6e5f["Cash"];

  if(isDefined(var_1330369031ef7c04)) {
    return max(self function_b68ced2de078c8cc(var_1330369031ef7c04), 0);
  }

  return 0;
}

function function_8d64eb5ec00a1818(player) {
  iteminstance = function_4c1e57c205fb4b91(player, #"operator");
  var_8f6ad16e6938ef5c = function_9513862f69ec0498(3, iteminstance, 1);

  if(!isDefined(var_8f6ad16e6938ef5c) || var_8f6ad16e6938ef5c == "") {
    var_8f6ad16e6938ef5c = 0;
  }

  return int(var_8f6ad16e6938ef5c);
}

function function_dfc147e06c587c4b(player) {
  var_8f6ad16e6938ef5c = function_8d64eb5ec00a1818(player);
  scriptbundle = getscriptbundle(%"hash_20b5e550f589c11");
  return scriptbundle.ranklist[var_8f6ad16e6938ef5c].rank;
}

function function_e2bf67c04711b64f(player) {
  var_68c255e20b102940 = function_dfc147e06c587c4b(player);
  values = getscriptbundlefieldvalues(var_68c255e20b102940, [#"relatedlootid"]);
  return values.relatedlootid;
}

function function_c74fbad95ae19935(player, quantity) {
  if(!isenabled()) {
    return;
  }

  var_1330369031ef7c04 = level.var_dd675d2bd46d6e5f["Cash"];
  quantity = int(quantity);

  if(quantity < 0 && player function_d9382cb4b4fd3cfe() < quantity) {
    assertmsg("<dev string:xeda>");
    player function_49a1dccd48042b08(var_1330369031ef7c04, 0);
  } else {
    player function_7de0e979b2a80889(var_1330369031ef7c04, quantity);
  }

  if(quantity > 0) {
    if(!isDefined(player.var_a398ec81a1426439)) {
      player.var_a398ec81a1426439 = 0;
    }

    player.var_a398ec81a1426439 += quantity;
    challenges::function_f28537541380c90a(player, quantity, var_1330369031ef7c04);
  }

  if(hasomnvar("ui_wallet_amount")) {
    player setclientomnvar("ui_wallet_amount", player function_d9382cb4b4fd3cfe());
  }
}

function private function_28764917512a41cd(var_85e0a8cff5331603) {
  instance = function_6e525a83b773221(var_85e0a8cff5331603);
  return common_item::items_getlootidfromref(instance.var_74b30c282949fe5a) ?? 0;
}

function function_dbacd0955ecf31c9() {
  instanceslot = function_6e525a83b773221(#"hash_50f543d584b67a14");
  instance = self function_41f811caf4053d98(instanceslot.location, instanceslot.sublocation);
  return function_ae3907698ee6e6f1(instance);
}

function function_caff1c402df5dae8(var_cad53c7c16a2e99d, index) {
  instanceslot = function_6e525a83b773221(#"hash_50f543d584b67a14");
  var_67b5c2a186b5eab5 = instanceslot.sublocation + index;
  function_b86acd5b5496f84d(instanceslot.location, var_67b5c2a186b5eab5);
  function_7467cfa870b97b5a(93581, 1800 + int(function_8d761e58e114e5c4()) - 1, instanceslot.location, var_67b5c2a186b5eab5, var_cad53c7c16a2e99d);
}

function private function_6e270c527f88639a() {
  devgui::function_9082edeb5db93280("<dev string:xf09>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xf29>", "<dev string:xf43>", &function_d11ecbff540faf23);
  devgui::function_77df7fe7dd273e10();
}

function private function_d11ecbff540faf23() {
  foreach(player in level.players) {
    player.inventoryfinalized = 0;
    player function_b1b5b47fe399f1e7(1);
    player function_8fd84f733b81e456();
    player function_2b6ded790c955ccb();
  }
}

function private function_661cb619c4f68d2(instance, player, context) {
  if(getdvarint(@ "hash_613933303e1174d5", 0) == 0) {
    return;
  }

  println("<dev string:xf6b>" + instance.instanceid + "<dev string:xf8a>");

  if(isDefined(player)) {
    println("<dev string:xf91>" + player.name);
  }

  if(isDefined(context)) {
    println("<dev string:xf9a>" + context);
  }

  if(isDefined(instance.metadata)) {
    println("<dev string:xfa4>");

    foreach(data in instance.metadata) {
      println("<dev string:xfb5>" + data.key + "<dev string:xfbb>" + data.value);
    }
  }

  if(isDefined(instance.var_c11bbd62e8f23645)) {
    println("<dev string:xfc5>");

    foreach(data in instance.var_c11bbd62e8f23645) {
      println("<dev string:xfb5>" + data.key + "<dev string:xfbb>" + data.value);
    }
  }

  println("<dev string:xfd8>" + instance.instanceid + "<dev string:xf8a>");
}

function function_66bcea0d95d6c4e() {
  return isDefined(level.gamemodebundle) ? istrue(level.gamemodebundle.var_b1e6ec706428fa46) : 0;
}

# /