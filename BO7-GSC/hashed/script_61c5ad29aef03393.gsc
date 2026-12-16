/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_61c5ad29aef03393.gsc
**********************************************/

#using scripts\common\system;
#using scripts\mp\loot\common_item;

#namespace namespace_3209c6facee0930e;

function private autoexec __init__system__() {
  system::register(#"hash_138b0786756f8e25", #"common_item", &function_7dcc19e3fc726c9d, undefined);
}

function function_7dcc19e3fc726c9d() {
  if(!common_item::items_isenabled()) {
    return;
  }

  common_item::function_4b30c091d3b04a25("recipe");
  common_item::function_84174b793b5fe9a7("recipe", #"use", &function_a3bef738c113ad0c);
  common_item::function_84174b793b5fe9a7("recipe", #"hash_7e229a719d57bfe1", &function_edf300bc9ca85484);
  common_item::function_84174b793b5fe9a7("recipe", #"hash_9e49dfaa7c147654", &function_edf300bc9ca85484);
}

function function_edf300bc9ca85484(itembundle, item, auto_use, var_51e0c31d31f04b31) {
  return false;
}

function function_a3bef738c113ad0c(itembundle, item, autouse, var_981c264073bf1154) {
  return false;
}