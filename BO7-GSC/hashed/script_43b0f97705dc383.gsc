/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_43b0f97705dc383.gsc
*********************************************/

#using scripts\common\system;
#using scripts\mp\loot\common_item;

#namespace namespace_e0bb7280c8079c5e;

function private autoexec __init__system__() {
  system::register(#"hash_7b7496b14c64896d", #"common_item", &function_4d03c9482a4d3385, undefined);
}

function function_4d03c9482a4d3385() {
  if(!common_item::items_isenabled()) {
    return;
  }

  common_item::function_4b30c091d3b04a25("manual");
  common_item::function_84174b793b5fe9a7("manual", #"use", &function_a53550613428d9c0);
  common_item::function_84174b793b5fe9a7("manual", #"hash_7e229a719d57bfe1", &function_d5474de460fb3038);
  common_item::function_84174b793b5fe9a7("manual", #"hash_9e49dfaa7c147654", &function_d5474de460fb3038);
}

function function_d5474de460fb3038(itembundle, item, auto_use, var_51e0c31d31f04b31) {
  return false;
}

function function_a53550613428d9c0(itembundle, item, autouse, var_981c264073bf1154) {
  return false;
}