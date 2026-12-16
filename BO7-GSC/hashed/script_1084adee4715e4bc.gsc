/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1084adee4715e4bc.gsc
**********************************************/

#using scripts\mp\loot\common_item_database.gsc;
#using scripts\autotests\autotests;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\equipment;
#using scripts\mp\loot\common_item;

#namespace namespace_d31ca97059ae495f;

function function_35f02c66d294a91d() {
  if(!callback::exists(#"player_item_pickup", &function_64f32ebf873432a8)) {
    callback::add(#"player_item_pickup", &function_64f32ebf873432a8);
  }
}

function function_e3cf5980fe1badd6() {
  callback::remove(#"player_item_pickup", &function_64f32ebf873432a8);
}

function function_98e7b09d6010ef4b(player, var_24259f3078b646a0) {
  itemtype = undefined;

  if(common_item::items_isenabled()) {
    itembundle = common_item::function_cf68ad18114498b2(var_24259f3078b646a0);

    if(!isDefined(itembundle)) {
      autotests::function_9b1a7c6c9511053d("Item bundle not found for ref: " + var_24259f3078b646a0);
      return {
        #itemtype: undefined, #result: 0
      };
    }

    itemtype = common_item::function_16e8c106491eeaca(itembundle);
    bundlename = common_item_database::function_a4f0a21951180013(var_24259f3078b646a0);
    autotests::function_6e935ecca01c86b3(var_24259f3078b646a0);
    item = common_item::function_77600f92048df72d(itembundle, itembundle.spawncount);
    player common_item::function_2b5e2ff57d5f392(item, 0, 0, bundlename, itembundle, itemtype);
    player utility::waittill_any_timeout(1, "item_obtained");
  } else {
    if(isstartstr(var_24259f3078b646a0, "super_")) {
      itemtype = "super";
      player utility::callsharedfunc(#"supers", #"givesuper", var_24259f3078b646a0, 0, 1);
    } else if(isstartstr(var_24259f3078b646a0, "equip_")) {
      itemtype = equipment_mp::isequipmenttactical(var_24259f3078b646a0) ? "tactical" : "lethal";
      player utility::callsharedfunc(#"equipment", #"giveequipment", var_24259f3078b646a0, equipment_mp::getdefaultslot(var_24259f3078b646a0));
    } else {
      itemtype = "killstreak";
      player utility::callsharedfunc(#"killstreak", #"awardkillstreak", var_24259f3078b646a0);
    }

    wait 0.5;
  }

  return {
    #itemtype: itemtype, #result: 1
  };
}

function private function_64f32ebf873432a8(params) {
  self notify(#"item_obtained");
}