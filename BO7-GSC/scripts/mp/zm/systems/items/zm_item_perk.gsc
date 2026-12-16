/********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\items\zm_item_perk.gsc
********************************************************/

#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\common\values;
#using scripts\mp\loot\common_item;

#namespace namespace_ad7ab9bb7572fe2c;

function function_25345dc374999c2b() {
  common_item::function_4b30c091d3b04a25("perk");
  common_item::function_84174b793b5fe9a7("perk", #"use", &function_af93f5340a696e9f);
  common_item::function_84174b793b5fe9a7("perk", #"canautouse", &function_d37d521f98011b3e);
  common_item::function_84174b793b5fe9a7("perk", #"hash_9e49dfaa7c147654", &function_d37d521f98011b3e);
  common_item::function_84174b793b5fe9a7("perk", #"hash_2d3b76ff260f2d68", &function_541e93a9762816e8);
}

function function_d37d521f98011b3e(itembundle, item, auto_pickup, var_a0f59cb55797bb59) {
  if(zombie_perks::has_perk(itembundle.ref) || !val::get("allow_zm_perks")) {
    return false;
  }

  return true;
}

function function_af93f5340a696e9f(itembundle, item, autouse, var_981c264073bf1154) {
  zombie_perks::grab_and_use_perk(itembundle.ref, 0, 1);
  return false;
}

function function_541e93a9762816e8(index, itembundle, lootid, quantity, fromgroup) {
  success = zombie_perks::grab_and_use_perk(itembundle.ref);
  return success ? quantity - 1 : quantity;
}