/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_24a724688d1b7b0a.gsc
**********************************************/

#using scripts\common\system;
#using scripts\mp\loot\common_item;

#namespace item_lootkey;

function private autoexec __init__system__() {
  system::register(#"item_key", #"common_item", &function_34d86f325f471f7a, undefined);
}

function function_34d86f325f471f7a() {
  if(!common_item::items_isenabled()) {
    return;
  }

  common_item::function_4b30c091d3b04a25("key");
  common_item::function_84174b793b5fe9a7("key", #"use", &function_52ea8c3ee17b8c3d);
}

function function_52ea8c3ee17b8c3d(itembundle, item, autouse, var_981c264073bf1154) {
  if(!level.gametypebundle.var_b9b9c4d8fbcad0e9) {
    return item.count;
  }

  if(!isDefined(self.var_abf83d64dfbab4d7)) {
    self.var_abf83d64dfbab4d7 = [];
  }

  if(!isDefined(self.var_abf83d64dfbab4d7[item.type])) {
    self.var_abf83d64dfbab4d7[item.type] = 0;
  }

  usedquantity = minint(item.count, itembundle.maxcount - self.var_abf83d64dfbab4d7[item.type]);
  self.var_abf83d64dfbab4d7[item.type] += usedquantity;
  return usedquantity;
}