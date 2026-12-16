/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_76a5d8a6343e8c41.gsc
**********************************************/

#using scripts\mp\loot\common_item_database.gsc;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace item_perk;

function private autoexec __init__system__() {
  system::register(#"item_perk", #"common_item", &function_25345dc374999c2b, undefined);
}

function function_25345dc374999c2b() {
  if(!common_item::items_isenabled()) {
    return;
  }

  if(isDefined(level.var_d290474db0c22fc4)) {
    [[level.var_d290474db0c22fc4]]();
    return;
  }

  common_item::function_4b30c091d3b04a25("perk");
  common_item::function_84174b793b5fe9a7("perk", #"use", &use_perk);
  common_item::function_84174b793b5fe9a7("perk", #"canautouse", &utility::always_false);
  common_item::function_84174b793b5fe9a7("perk", #"hash_9e49dfaa7c147654", &can_use_perk);
  common_item::function_84174b793b5fe9a7("perk", #"hash_2d3b76ff260f2d68", &function_541e93a9762816e8);
  common_item::function_84174b793b5fe9a7("perk", #"database_additem", &function_f448700e00dfef8d);
}

function use_perk(itembundle, item, autouse, var_981c264073bf1154) {
  usedperk = 0;

  if(!item.fromcache) {
    usedperk = utility::callsharedfunc(#"loot_perks", #"hash_ab5f9559e80fdb52", itembundle.ref);
  } else if(!utility::callsharedfunc(#"loot_perks", #"has_perk", itembundle.ref)) {
    utility::callsharedfunc(#"loot_perks", #"hash_d60bebeaed508539", itembundle.ref, 1);
    usedperk = 1;
  }

  if(usedperk) {
    return (item.count - 1);
  }

  return item.count;
}

function can_use_perk(itembundle, item, autouse, allowswap) {
  return !utility::callsharedfunc(#"loot_perks", #"has_perk", itembundle.ref);
}

function function_541e93a9762816e8(index, itembundle, lootid, quantity, fromgroup) {
  if(!utility::callsharedfunc(#"loot_perks", #"has_perk", itembundle.ref)) {
    utility::callsharedfunc(#"loot_perks", #"hash_ab5f9559e80fdb52", itembundle.ref);
    return (quantity - 1);
  }

  return quantity;
}

function function_f448700e00dfef8d(bundlename) {
  if(!utility::issharedfuncdefined(#"hash_cbd3c460cd3d9ee8", #"isenabled") || !utility::callsharedfunc(#"hash_cbd3c460cd3d9ee8", #"isenabled") || !isDefined(level.gametypebundle.var_755920657e3e5d3e)) {
    return;
  }

  itembundle = getscriptbundlefieldvalues(bundlename, [#"subtype", #"hash_16233f16b2d0228b", #"hash_4306479c1f70cb13", #"ref", #"hash_8f5382637db60d4f"]);

  if(itembundle.subtype != "trait" || itembundle.var_414c2d08e8793c22 != "Minor") {
    return;
  }

  var_e7125a3eba193a4e = utility::callsharedfunc(#"hash_cbd3c460cd3d9ee8", #"hash_5e9abc50bf29c45c", itembundle.var_fe80de77aaf1564a);

  if(!isDefined(var_e7125a3eba193a4e)) {
    return;
  }

  if(!isDefined(level.var_2e9af223e05576b3)) {
    level.var_2e9af223e05576b3 = [];
  }

  if(!isDefined(level.var_2e9af223e05576b3[var_e7125a3eba193a4e])) {
    level.var_2e9af223e05576b3[var_e7125a3eba193a4e] = [];
  }

  if(!isDefined(level.var_2e9af223e05576b3[var_e7125a3eba193a4e])) {
    level.var_2e9af223e05576b3[var_e7125a3eba193a4e] = [];
  }

  level.var_2e9af223e05576b3[var_e7125a3eba193a4e][level.var_2e9af223e05576b3[var_e7125a3eba193a4e].size] = itembundle;
}

function function_8d67ffde3059c442(itembundle, item, autouse, var_981c264073bf1154) {
  utility::callsharedfunc(#"perk", #"giveperk", itembundle.ref);

  if(itembundle.subtype == "trait" && utility::issharedfuncdefined(#"hash_cbd3c460cd3d9ee8", #"hash_4ec5f0ff7d0a8be0")) {
    utility::callsharedfunc(#"hash_cbd3c460cd3d9ee8", #"hash_4ec5f0ff7d0a8be0", itembundle, item);
  }

  return false;
}

function function_450841566b1fc4aa(itembundle, item, autouse, allowswap) {
  return function_efc112554fb82a1(itembundle, item, autouse, allowswap);
}

function function_efc112554fb82a1(itembundle, item, autouse, allowswap) {
  if(!isDefined(itembundle.ref)) {
    return false;
  }

  return !isDefined(self.perks[itembundle.ref]);
}

function function_a75d14f9c4d648aa(item, name) {
  if(!isDefined(item.ref)) {
    return;
  }

  return common_item_database::function_a4f0a21951180013(item.ref);
}

function function_6acc72ac0ef67ec1(item, name) {
  if(!isDefined(item.ref)) {
    return;
  }

  return common_item::items_getlootidfromref(item.ref);
}