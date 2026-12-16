/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6003ca7a94b38d64.gsc
**********************************************/

#using scripts\mp\loot\common_inventory.gsc;
#using scripts\mp\loot\common_item_database.gsc;
#using scripts\mp\loot\common_inventory_groups.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace item_nvg;

function private autoexec __init__system__() {
  system::register(#"item_nvg", #"common_item", &init, undefined);
}

function init() {
  if(!common_item::items_isenabled()) {
    return;
  }

  level.var_54c2ccf8f15cf718 = [];
  common_item::function_4b30c091d3b04a25("nvg");
  common_item::function_84174b793b5fe9a7("nvg", #"use", &function_9c16d4cc3937168);
  common_item::function_84174b793b5fe9a7("nvg", #"hash_9e49dfaa7c147654", &function_cf3350f913b08398);
  common_item::function_84174b793b5fe9a7("nvg", #"hash_3b20384273982dc8", &function_ae3cbdd48d98d97c);
  common_item::function_84174b793b5fe9a7("nvg", #"hash_3a8f206ff8490fd2", &function_d179e965a8c649ee);
  common_item::function_84174b793b5fe9a7("nvg", #"hash_2d3b76ff260f2d68", &function_ea85f950fdcb9d61);
  common_item::function_84174b793b5fe9a7("nvg", #"database_additem", &function_31d6d99317bd8b80);
  callback::add(#"player_item_drop", &function_50f1976c13a20949);
}

function function_31d6d99317bd8b80(itembundlename) {
  var_4bc9924c2df54322 = getscriptbundlefieldvalue(itembundlename, #"hash_879d1abc3d186cfa");

  if(var_4bc9924c2df54322) {
    itembundle = getscriptbundlefieldvalues(itembundlename, [#"ref", #"scriptable"]);
    data = {
      #itembundle: itembundle, #itembundlename: itembundlename, #var_4bc9924c2df54322: var_4bc9924c2df54322
    };
    level.var_54c2ccf8f15cf718[level.var_54c2ccf8f15cf718.size] = data;
  }

  if(utility::issharedfuncdefined(#"hash_8367e525f77f66b0", #"hash_e0da15da6bb956cd")) {
    utility::callsharedfunc(#"hash_8367e525f77f66b0", #"hash_e0da15da6bb956cd", itembundlename);
  }
}

function function_9c16d4cc3937168(itembundle, item, autouse, var_981c264073bf1154) {
  self.var_b2392d23746104fb = itembundle.ref;
  self notify(#"hash_22b8cb49a7613a02");
  thread function_cee1d9564bb323da();

  foreach(data in level.var_54c2ccf8f15cf718) {
    if(data.itembundle.ref == itembundle.ref) {
      var_4bc9924c2df54322 = data.var_4bc9924c2df54322;

      if(var_4bc9924c2df54322) {
        function_3113d4503f5e9341(var_4bc9924c2df54322, self);
      }
    }
  }

  if(hasomnvar("ui_loadout_gear_index") && common_inventory_groups::function_406c484eeb9cca87()) {
    index = common_item::function_4af7d245e50939e7("LOADOUT_GEAR", itembundle);

    if(isDefined(index)) {
      self setclientomnvar("ui_loadout_gear_index", index + 1);
    }
  }

  if(function_2dea7cc4a3c56d1d() || isDefined(self.var_a7a18d0e9d96f58a) && self.var_a7a18d0e9d96f58a + 1000 > gettime()) {
    return (item.count - 1);
  }

  if(itembundle.var_836b828a56b23751) {
    self.var_a7a18d0e9d96f58a = gettime();
    function_cd0a74c0fa209426(itembundle);
  }

  return item.count - 1;
}

function private function_cee1d9564bb323da() {
  self notify(#"hash_a4618f6db6e25ee7");
  self endon(#"hash_a4618f6db6e25ee7");
  self endon(#"disconnect");
  dvar = getdvarint(@ "hash_6966aadc0ddbfb98", 0);

  if(!dvar) {
    return;
  }

  self notifyonplayercommand("equip_nvgs_dvar", "+actionslot 4");

  while(true) {
    self waittill(#"equip_nvgs_dvar");

    self iprintlnbold("<dev string:x24>");

    item = {
      #additionaldata: {
        #slotindex: 3, #scriptable: "rex_loot_nvg", #originalowner: level.players[0], #groupindex: 2, #count: 1
      }, #type: % "rex_loot_nvg", #count: 1
    };
    bundle = common_item::function_6b8ff3d5f2688336(item);
    function_ea85f950fdcb9d61(3, bundle);
  }
}

function function_cf3350f913b08398(itembundle, item, autouse, allowswap) {
  typeref = common_item::function_16e8c106491eeaca(itembundle);
  return typeref != "nvg" || !isDefined(self.var_b2392d23746104fb);
}

function function_ae3cbdd48d98d97c(params) {
  if(isDefined(self.var_b2392d23746104fb)) {
    name = common_item_database::function_a4f0a21951180013(self.var_b2392d23746104fb);

    if(isDefined(name)) {
      return {
        #count: 1, #name: name
      };
    }
  }
}

function function_d179e965a8c649ee(params) {
  var_8fb8e1fb220cca48 = function_ae3cbdd48d98d97c(params);

  if(isDefined(var_8fb8e1fb220cca48)) {
    if(hasomnvar("ui_loadout_gear_index")) {
      self setclientomnvar("ui_loadout_gear_index", 0);
    }

    if(function_2dea7cc4a3c56d1d()) {
      function_2d134361bab43d4b();
    }

    self.var_b2392d23746104fb = undefined;
  }

  return var_8fb8e1fb220cca48;
}

function function_ea85f950fdcb9d61(index, bundle, lootid, quantity, groupid) {
  if(isDefined(self.var_a7a18d0e9d96f58a) && self.var_a7a18d0e9d96f58a + 1000 > gettime()) {
    return;
  }

  typeref = common_item::function_16e8c106491eeaca(bundle);

  if(typeref != "nvg") {
    return;
  }

  self.var_a7a18d0e9d96f58a = gettime();

  if(function_2dea7cc4a3c56d1d()) {
    function_2d134361bab43d4b();
    thread function_3326301201862bf9(0);
  } else {
    function_cd0a74c0fa209426(bundle);
    thread function_3326301201862bf9(1);
  }

  if(groupid == 1) {
    item = common_item::function_77600f92048df72d(bundle, 1, undefined, groupid, index);
    result = common_item::function_2b5e2ff57d5f392(item, undefined, 1);

    if(result) {
      common_inventory::inventory_setbackpackitematindex(index, 0, 0, undefined, item);
    }
  }
}

function private function_2dea7cc4a3c56d1d() {
  dvar = getdvarint(@ "hash_75e625b71e37cfb1", 0);

  if(dvar) {
    return self.var_93714c13c193a745;
  }

  return self isnightvisionon();
}

function private function_cd0a74c0fa209426(itembundlename) {
  self.var_93714c13c193a745 = 1;
  dvar = getdvarint(@ "hash_75e625b71e37cfb1", 0);

  if(dvar) {
    var_4bc9924c2df54322 = itembundlename.var_e16068e0bffa69cd;

    if(var_4bc9924c2df54322) {
      function_55af6d015c4cb895(self, var_4bc9924c2df54322);
    }

    return;
  }

  self nightvisionviewon();
}

function private function_2d134361bab43d4b() {
  self.var_93714c13c193a745 = undefined;
  dvar = getdvarint(@ "hash_75e625b71e37cfb1", 0);

  if(dvar) {
    function_fe2123dba85371ec(self);
    return;
  }

  self nightvisionviewoff();
}

function private function_3326301201862bf9(var_82d1fb0c1f335b6f) {
  self notify(#"hash_8a8b54f92a5a7828");
  self endon(#"hash_8a8b54f92a5a7828");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"last_stand_enter");

  while(function_2dea7cc4a3c56d1d() != var_82d1fb0c1f335b6f) {
    waitframe();
  }

  if(utility::issharedfuncdefined(#"hash_8367e525f77f66b0", #"hash_ccaff0c8d05d796")) {
    utility::callsharedfunc(#"hash_8367e525f77f66b0", #"hash_ccaff0c8d05d796");
  }
}

function function_50f1976c13a20949(params) {
  if(!isPlayer(self)) {
    return;
  }

  typeref = common_item::function_3cba34a99d02cd9(params.itembundlename);

  if(typeref != "nvg") {
    return;
  }

  childthread function_583b9394d6463b7c();

  if(common_inventory_groups::function_406c484eeb9cca87() && !params.item.additionaldata.var_11b199560241ade0) {
    return;
  }

  if(function_2dea7cc4a3c56d1d()) {
    if(isDefined(params.item.additionaldata.var_11b199560241ade0)) {
      params.item.additionaldata.var_11b199560241ade0 = undefined;
    }

    function_2d134361bab43d4b();
  }
}

function function_583b9394d6463b7c() {
  waitframe();

  if(self.var_a7a18d0e9d96f58a && self.var_a7a18d0e9d96f58a + 1000 > gettime()) {
    while(!self isnightvisionon()) {
      waitframe();
    }

    self nightvisionviewoff(1);
  }
}