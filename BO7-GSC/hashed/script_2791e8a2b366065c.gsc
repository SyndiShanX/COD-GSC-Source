/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2791e8a2b366065c.gsc
**********************************************/

#using scripts\mp\loot\common_inventory.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\loot\common_item_database.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\mp\hud_message;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;

#namespace item_revive;

function private autoexec __init__system__() {
  system::register(#"item_revive", #"common_item", &function_390dbcb5f7a7164a, undefined);
}

function function_390dbcb5f7a7164a() {
  if(!common_item::items_isenabled()) {
    return;
  }

  common_item::function_4b30c091d3b04a25("revive");
  common_item::function_84174b793b5fe9a7("revive", #"use", &use_revive);
  common_item::function_84174b793b5fe9a7("revive", #"canautouse", &function_f184dea31c227de3);
  common_item::function_84174b793b5fe9a7("revive", #"hash_9e49dfaa7c147654", &function_d97178d5e4eaf320);
  common_item::function_84174b793b5fe9a7("revive", #"hash_3b20384273982dc8", &function_b7597c8d2f248468);
  common_item::function_84174b793b5fe9a7("revive", #"hash_3a8f206ff8490fd2", &remove_current_revive);
  level callback::add(#"hash_8a9074faaf7b732f", &on_revived);
}

function on_revived(params) {
  if(self == params.reviver && common_inventory::inventory_isenabled()) {
    self setclientomnvar("ui_self_revive_advanced_acquired", 0);

    for(backpackindex = 0; backpackindex < common_inventory::function_9cd65c8312048802(); backpackindex++) {
      lootid = common_inventory::inventory_getlootidatbackpackindex(backpackindex);
      quantity = common_inventory::inventory_getquantityatbackpackindex(backpackindex);

      if(lootid > 0) {
        itembundlename = common_item_database::function_db2360bc1c33f6f9(lootid);
        itembundle = getscriptbundlefieldvalues(itembundlename, [#"lootitemtype"]);

        if(common_item::function_16e8c106491eeaca(itembundle) == "revive") {
          for(i = 0; i < quantity; i++) {
            if(laststand::function_ed4da7e5751eed47()) {
              common_inventory::inventory_equipbackpackitem(backpackindex);
            }
          }
        }
      }
    }
  }
}

function function_d97178d5e4eaf320(itembundle, item, autouse, allowswap) {
  return laststand::function_ed4da7e5751eed47() || itembundle.ref != self.var_c1cc5d06d218d38e.ref;
}

function function_f184dea31c227de3(itembundle, item, autouse, allowswap) {
  return player::isinlaststand(self) && laststand::function_ed4da7e5751eed47();
}

function use_revive(itembundle, item, autouse, var_981c264073bf1154) {
  var_e63e4b7d091190dc = item.count;

  for(i = 0; i < item.count; i++) {
    var_bda4730940f37120 = laststand::function_a40d280a3420d81();

    if(laststand::function_7072b516e6cffb7c() < var_bda4730940f37120) {
      laststand::function_a2e03a85015b1897();
      var_e63e4b7d091190dc--;

      if(issubstr(itembundle.ref, "_consumable_self_revive_advanced")) {
        self setclientomnvar("ui_self_revive_advanced_acquired", 1);
        continue;
      }

      self setclientomnvar("ui_self_revive_advanced_acquired", 0);
    }
  }

  if(item.count > 0) {
    self.var_c1cc5d06d218d38e = {
      #name: common_item_database::function_a4f0a21951180013(itembundle.ref), #ref: itembundle.ref
    };
  }

  if(isbrgamemode()) {
    if(itembundle.var_4391c2a234042527) {
      thread hud_message::showsplash(itembundle.var_4391c2a234042527);
    }

    if(player::isinlaststand(self)) {
      if(self.var_8bec82459b31fc31.owner) {
        self.var_8bec82459b31fc31 thread laststand::selfrevivethink();

        if(!player::getbeingrevivedinternal()) {
          self setclientomnvar("ui_securing_progress", 0.01);
          self setclientomnvar("ui_securing", 16);
        }
      }
    }
  }

  return var_e63e4b7d091190dc;
}

function function_b7597c8d2f248468(params) {
  if(self.var_c1cc5d06d218d38e) {
    return {
      #count: laststand::function_7072b516e6cffb7c(), #ref: self.var_c1cc5d06d218d38e.ref, #name: self.var_c1cc5d06d218d38e.name
    };
  }
}

function remove_current_revive(params) {
  var_8fb8e1fb220cca48 = function_b7597c8d2f248468(params);

  if(var_8fb8e1fb220cca48 && isDefined(self)) {
    if(issubstr(var_8fb8e1fb220cca48.ref, "advanced")) {
      self setclientomnvar("ui_self_revive_advanced_acquired", 0);
    }

    laststand::function_7a1a4fa42d3ac8e3();
  }

  return var_8fb8e1fb220cca48;
}