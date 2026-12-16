/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_654331b73425c043.gsc
**********************************************/

#using scripts\mp\loot\common_item_database.gsc;
#using scripts\mp\loot\common_inventory_groups.gsc;
#using script_762e73cd6088bff;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace common_item_rig;

function private autoexec __init__system__() {
  system::register(#"item_rig", #"common_item_database", undefined, &function_355b839b4ac3e514);
}

function function_355b839b4ac3e514() {
  if(!common_item::items_isenabled()) {
    return;
  }

  if(!hasomnvar("ui_perk_rig_index")) {
    return;
  }

  common_item::function_4b30c091d3b04a25("perk_rig");
  common_item::function_84174b793b5fe9a7("perk_rig", #"use", &function_345913acfca065c9);
  common_item::function_84174b793b5fe9a7("perk_rig", #"canautouse", &function_345913acfca065c9);
  common_item::function_84174b793b5fe9a7("perk_rig", #"hash_9e49dfaa7c147654", &function_7f4b195f9f5ac06f);
  common_item::function_84174b793b5fe9a7("perk_rig", #"hash_3b20384273982dc8", &function_15f8358a34a0e49b);
  common_item::function_84174b793b5fe9a7("perk_rig", #"hash_3a8f206ff8490fd2", &function_b0b92104f231af6b);
  common_item::function_84174b793b5fe9a7("perk_rig", #"getspawncount", &function_8a8fdcc39cb4a0b8);
  common_item::function_4b30c091d3b04a25("perk_rig_module");
  common_item::function_84174b793b5fe9a7("perk_rig_module", #"use", &function_77cf3c94e20111e5);
  common_item::function_84174b793b5fe9a7("perk_rig_module", #"canautouse", &utility::always_false);
  common_item::function_84174b793b5fe9a7("perk_rig_module", #"hash_9e49dfaa7c147654", &function_50e02e416f9dfceb);
  common_item::function_84174b793b5fe9a7("perk_rig_module", #"hash_3b20384273982dc8", &function_ad775440fdf9c17);
  level.commonitem.var_ed61472acfd82ccc = [];
  level.commonitem.var_88aaaf8c60ae10a4 = [];
  level.commonitem.var_b51521e94c6ae403 = [];
  var_a6a0718101d633c0 = undefined;
  moduleslist = common_item::function_62da977131eeed4a("PERK_RIG_MODULES");

  foreach(index, entry in moduleslist.itementries) {
    itembundlename = getxhashasset(entry.itemspawnentry);
    itembundle = getscriptbundlefieldvalues(itembundlename, [#"lootitemtype", #"ref"]);

    if(isDefined(itembundle.lootitemtype) && isDefined(itembundle.ref)) {
      level.commonitem.var_88aaaf8c60ae10a4[itembundle.ref] = index;

      if(!var_a6a0718101d633c0) {
        var_a6a0718101d633c0 = itembundle;
      }
    }
  }

  rigslist = common_item::function_62da977131eeed4a("PERK_RIG");

  foreach(index, entry in rigslist.itementries) {
    itembundlename = getxhashasset(entry.itemspawnentry);
    itembundle = getscriptbundlefieldvalues(itembundlename, [#"lootitemtype", #"ref", #"hash_7ca1db2e3e1ecce0"]);

    if(isDefined(itembundle.lootitemtype) && isDefined(itembundle.ref)) {
      level.commonitem.var_ed61472acfd82ccc[itembundle.ref] = index;

      if(itembundle.var_afa55a96caa00f3f && var_a6a0718101d633c0) {
        slots = common_inventory_groups::function_c8b5512ec6e3fe49(3, var_a6a0718101d633c0, itembundle.var_afa55a96caa00f3f);
        maxindex = 0;

        foreach(typedata in slots) {
          if(typedata.index > maxindex) {
            maxindex = typedata.index;
          }
        }

        level.commonitem.var_b51521e94c6ae403[itembundle.ref] = {
          #maxindex: maxindex, #var_d8beeb249c1f4380: slots.size
        };
      }
    }
  }

  callback::add(#"player_connect", &init_rigs);
}

function init_rigs(params) {
  self.rigslots = [];

  for(i = 1; i <= 3; i++) {
    self setclientomnvar("ui_perk_rig_module_index_" + i, 0);
  }
}

function function_77cf3c94e20111e5(itembundle, item, autouse, var_981c264073bf1154) {
  result = function_535c5cf271f73840(itembundle);
  return isDefined(result) ? 0 : 1;
}

function private function_535c5cf271f73840(itembundle) {
  if(self.rigslots.size >= self.var_88d8c84176b32fd2) {
    return;
  }

  currentdata = function_15f8358a34a0e49b();
  var_a8cd05a431f3bb9c = common_item::function_90c3e0c1fd55d6b6(currentdata.name);
  var_2bb2b005f8247dc = level.commonitem.var_b51521e94c6ae403[var_a8cd05a431f3bb9c.ref];
  slotindex = common_inventory_groups::function_76928b4f093ca1ad(3, itembundle);
  adjustedindex = slotindex - var_2bb2b005f8247dc.maxindex + var_2bb2b005f8247dc.var_d8beeb249c1f4380;
  moduleindex = level.commonitem.var_88aaaf8c60ae10a4[itembundle.ref] + 1;
  self setclientomnvar("ui_perk_rig_module_index_" + adjustedindex, moduleindex);
  self.rigslots[slotindex] = itembundle.ref;
  perk = itembundle.moduleperk;
  perk::giveperk(perk);
  return slotindex;
}

function function_6c3eff3c2dbd617c(itembundle, item, autouse, allowswap) {
  return false;
}

function function_50e02e416f9dfceb(itembundle, item, autouse, allowswap) {
  return isDefined(self.rigslots) && !arraycontains(self.rigslots, itembundle.ref);
}

function function_ad775440fdf9c17(params) {
  if(!self.rigslots || !isDefined(params.index) || !isDefined(self.rigslots[params.index])) {
    return;
  }

  name = common_item_database::function_a4f0a21951180013(self.rigslots[params.index]);

  if(name) {
    return {
      #count: 1, #name: name
    };
  }
}

function function_345913acfca065c9(itembundle, item, autouse, var_981c264073bf1154) {
  if(self.rigtype == itembundle.ref) {
    return item.count;
  }

  self.rigtype = itembundle.ref;
  self.var_88d8c84176b32fd2 = itembundle.var_88d8c84176b32fd2;

  foreach(ref in self.rigslots) {
    modulebundle = common_item::function_cf68ad18114498b2(ref);
    perk::removeperk(modulebundle.moduleperk);
  }

  self.rigslots = [];
  self setclientomnvar("ui_perk_rig_index", level.commonitem.var_ed61472acfd82ccc[itembundle.ref] + 1);
  counts = function_dece72af62af6c0e(item);
  var_b02eecc768215821 = 0;

  for(i = 1; i <= 3; i++) {
    if(!counts[i]) {
      continue;
    }

    listentry = common_item::function_5cfa00ddd006df3("PERK_RIG_MODULES", counts[i] - 1);
    modulebundle = common_item::function_90c3e0c1fd55d6b6(listentry.itemspawnentry);
    moduleindex = function_535c5cf271f73840(modulebundle);

    if(isDefined(moduleindex)) {
      var_b02eecc768215821++;
    }
  }

  for(i = 1; i <= 3; i++) {
    if(i >= var_b02eecc768215821 + 1) {
      self setclientomnvar("ui_perk_rig_module_index_" + i, 0);
    }
  }

  return 0;
}

function function_7f4b195f9f5ac06f(itembundle, item, autouse, allowswap) {
  return isDefined(itembundle.var_88d8c84176b32fd2);
}

function function_15f8358a34a0e49b(params) {
  if(!isDefined(self.var_88d8c84176b32fd2)) {
    self.var_88d8c84176b32fd2 = 0;
  }

  if(isDefined(self.rigtype)) {
    name = common_item_database::function_a4f0a21951180013(self.rigtype);

    if(isDefined(name)) {
      return {
        #count: function_9da8dc7fce8488ff(), #name: name
      };
    }
  }
}

function function_b0b92104f231af6b(params) {
  var_8fb8e1fb220cca48 = function_15f8358a34a0e49b(params);

  if(isDefined(var_8fb8e1fb220cca48)) {
    self.var_88d8c84176b32fd2 = 0;
    self.rigtype = undefined;

    foreach(ref in self.rigslots) {
      modulebundle = common_item::function_cf68ad18114498b2(ref);
      perk::removeperk(modulebundle.moduleperk);
    }

    self.rigslots = [];
    self setclientomnvar("ui_perk_rig_index", 0);

    for(i = 1; i <= 3; i++) {
      self setclientomnvar("ui_perk_rig_module_index_" + i, 0);
    }
  }

  return var_8fb8e1fb220cca48;
}

function function_8a8fdcc39cb4a0b8(itembundle, spawnoptions) {
  count = 1;

  if(isDefined(itembundle.includedmodules)) {
    i = 0;

    foreach(module in itembundle.includedmodules) {
      bundle = common_item::function_90c3e0c1fd55d6b6(module.var_8bbb531238903da4);

      if(isDefined(bundle.ref) && isDefined(level.commonitem.var_88aaaf8c60ae10a4[bundle.ref])) {
        index = level.commonitem.var_88aaaf8c60ae10a4[bundle.ref] + 1;
        count += index << 6 * i + 1;
        i++;
      }
    }
  }

  return count;
}

function private function_9da8dc7fce8488ff() {
  if(!isDefined(self.rigslots)) {
    return;
  }

  count = 1;
  i = 0;

  foreach(moduleref in self.rigslots) {
    index = level.commonitem.var_88aaaf8c60ae10a4[moduleref] + 1;
    count += index << 6 * i + 1;
    i++;
  }

  return count;
}

function private function_dece72af62af6c0e(item) {
  results = [];
  results[0] = item.count & 1;

  for(i = 0; i < 3; i++) {
    results[results.size] = item.count >> 6 * i + 1 & 63;
  }

  return results;
}