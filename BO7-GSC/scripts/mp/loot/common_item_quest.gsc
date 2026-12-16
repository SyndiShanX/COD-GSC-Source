/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\loot\common_item_quest.gsc
*************************************************/

#using scripts\mp\loot\common_collectible.gsc;
#using scripts\mp\loot\common_inventory_groups.gsc;
#using scripts\mp\squads.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace common_item_quest;

function function_f132181929ae2ac3() {
  common_item::function_4b30c091d3b04a25("quest");
  common_item::function_84174b793b5fe9a7("quest", #"use", &use_quest);
  common_item::function_84174b793b5fe9a7("quest", #"canautouse", &function_36d32235ef960500);
  common_item::function_84174b793b5fe9a7("quest", #"hash_9e49dfaa7c147654", &function_36d32235ef960500);
  common_item::function_84174b793b5fe9a7("quest", #"caninteract", &function_2fa19b99f8af8db);
  common_item::function_84174b793b5fe9a7("quest", #"hash_f2486ea3c2669567", &function_ab6228cc33b47464);
  common_item::function_84174b793b5fe9a7("quest", #"hash_549c36915774594e", &utility::always_true);
}

function function_36d32235ef960500(itembundle, item, auto_use, var_51e0c31d31f04b31) {
  if(isDefined(item.type) && utility::issharedfuncdefined(item.type, #"canpickup")) {
    var_93ca4f09d0d5e3f8 = self[[utility::getsharedfunc(item.type, #"canpickup")]](itembundle, item, auto_use, var_51e0c31d31f04b31);
    return var_93ca4f09d0d5e3f8;
  }

  return 1;
}

function use_quest(itembundle, item, autouse, var_981c264073bf1154) {
  if(itembundle.subtype == "collectible") {
    result = namespace_acd51863d8e76fde::function_298fe524afe3c923(itembundle, item);

    if(result) {
      common_item::function_2e0436a8625e3515(itembundle, 1);
      common_item::function_e70f64f8d4664b9e(self, item, 1, undefined, undefined, undefined, autouse);
      self notify(#"self_pickedupitem", getxhashasset(item.type));
    }

    return true;
  }

  if(level.gamemodebundle.var_f3f1bc07a5a9a294) {
    funcs = common_inventory_groups::function_987405ff5ee23e99(7);

    if(isDefined(funcs.tofunc) && isDefined(funcs.var_65a6f7922d118cdd)) {
      index = common_inventory_groups::function_76928b4f093ca1ad(7, itembundle, undefined, item);

      if(index) {
        [groupbundle, _] = self[[funcs.var_65a6f7922d118cdd]]();
        [row, column] = common_inventory_groups::function_12ee5af12df204b4(groupbundle, index);
      }

      [[funcs.tofunc]](item, row, column);
    }
  }

  if(autouse) {
    callback::callback("quest_item_used", {
      #player: self, #scriptable: item, #bundle: itembundle
    });
  }

  if(isDefined(item.type) && utility::issharedfuncdefined(item.type, #"ONUSE")) {
    self[[utility::getsharedfunc(item.type, #"ONUSE")]](itembundle, item, autouse, var_981c264073bf1154);
  }

  return false;
}

function function_2fa19b99f8af8db(itemstruct) {
  item = itemstruct.item;

  if(isDefined(item.type) && utility::issharedfuncdefined(item.type, #"caninteract")) {
    caninteract = self[[utility::getsharedfunc(item.type, #"caninteract")]](itemstruct);
    return caninteract;
  }

  return 1;
}

function function_ab6228cc33b47464(itembundle, lootid) {
  function_19b7bcd568b698f3(lootid);
}

function function_19b7bcd568b698f3(lootid) {
  if(!isDefined(lootid)) {
    return;
  }

  [squadmemberindex, squadmates] = squads::function_53d0f06555f0036b();

  if(!isDefined(squadmemberindex) || !isDefined(squadmates) || squadmates.size == 1) {
    return;
  }

  foreach(player in squadmates) {
    if(isDefined(player)) {
      player setclientomnvar("ui_quest_item_squad_index_" + squadmemberindex, lootid);
    }
  }
}