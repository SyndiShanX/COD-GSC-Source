/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3b47f32d2aedd4e2.gsc
**********************************************/

#using script_50bca8faff139478;
#using script_6276e85e5a96fa38;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\armor;
#using scripts\mp\loot\common_item;

#namespace item_armor;

function private autoexec __init__system__() {
  system::register(#"item_armor", #"common_item", &function_cbcd7e6da76a5262, undefined);
}

function function_cbcd7e6da76a5262() {
  if(!common_item::items_isenabled()) {
    return;
  }

  if(isDefined(level.var_22064d9de4434e37)) {
    [[level.var_22064d9de4434e37]]();
  } else {
    common_item::function_4b30c091d3b04a25("armor");
    common_item::function_84174b793b5fe9a7("armor", #"use", &use_armor_plate);
    common_item::function_84174b793b5fe9a7("armor", #"hash_7e229a719d57bfe1", &function_8620d9d8ce3aaf36);
    common_item::function_84174b793b5fe9a7("armor", #"hash_9e49dfaa7c147654", &function_aca0b701e15e0d7f);
    common_item::function_84174b793b5fe9a7("armor", #"hash_3b20384273982dc8", &function_fb48805588341e87);
    common_item::function_84174b793b5fe9a7("armor", #"hash_3a8f206ff8490fd2", &function_a3b79e7b8cd5cbfb);
    common_item::function_84174b793b5fe9a7("armor", #"hash_2d3b76ff260f2d68", &function_332bec1984512059);
    common_item::function_4b30c091d3b04a25("plate_carrier");
    common_item::function_84174b793b5fe9a7("plate_carrier", #"use", &function_43ec22ff67329ea1);
    common_item::function_84174b793b5fe9a7("plate_carrier", #"hash_7e229a719d57bfe1", &function_b678258172d3c849);
    common_item::function_84174b793b5fe9a7("plate_carrier", #"hash_9e49dfaa7c147654", &function_c9f52bfb88194ea0);
    common_item::function_84174b793b5fe9a7("plate_carrier", #"hash_3b20384273982dc8", &function_f43cfa6854f9bc18);
    common_item::function_84174b793b5fe9a7("plate_carrier", #"hash_3a8f206ff8490fd2", &function_cd5ab3cc49a0c94);
  }

  level.var_f65356c6fd0d4607 = 1;
  utility::registersharedfunc(#"game", #"hash_fb0cbf750a27a0bc", &function_e448b5ab56311cb4);
  common_item::function_84174b793b5fe9a7("plate_carrier", #"database_additem", &function_9c7a8dd8de585051);
  common_item::function_84174b793b5fe9a7("armor", #"database_additem", &function_b9848f236c842ec1);
  common_item::function_84174b793b5fe9a7("armor", #"hash_ec0d0fe4f16ad4e", &function_7cc1f52a6322ab84);
  callback::add(#"player_connect", &on_player_connect);
}

function on_player_connect(params) {
  callback::add("instance_inventory_item_equipped", &function_a6c15a66ae67b6de);
}

function function_a6c15a66ae67b6de(params) {
  if(params.type && common_item::function_9621774ab5ce6f82(params.type) == "plate_carrier") {
    armor::setarmorhealth(self.maxarmorhealth);
  }
}

function function_7cc1f52a6322ab84(initialgrant) {
  self setclientomnvar("ui_br_has_plate_pouch", 1);

  if(utility::issharedfuncdefined(#"br", #"hash_ccc082092db526b8")) {
    self[[utility::getsharedfunc(#"br", #"hash_ccc082092db526b8")]]("hasArmorSatchel", 1);
  }

  use_armor_plate(undefined, {
    #count: initialgrant
  });
}

function use_armor_plate(itembundle, item, autouse, var_981c264073bf1154) {
  platecount = armor::function_22290101992e4874();
  platemax = armor::function_db9ebf086f67fe92();
  var_665d743b06806225 = platemax - platecount;
  var_365794f149abb0de = min(var_665d743b06806225, item.count);
  plateleft = item.count - var_365794f149abb0de;
  armor::function_164c824617d7e8d7(var_365794f149abb0de);
  armor::function_df9c3f3288ff004f(var_365794f149abb0de);

  if(self function_ced0cb60f8a65db4()) {
    if(self.armorqueued > 0) {
      armor::function_b072d0355af6e535(self.armorqueued + 1);
    }
  }

  return plateleft;
}

function function_8620d9d8ce3aaf36(itembundle, item, autouse, allowswap) {
  return function_aca0b701e15e0d7f(itembundle, item, autouse, allowswap);
}

function function_aca0b701e15e0d7f(itembundle, item, autouse, allowswap) {
  platecount = armor::function_22290101992e4874();
  platemax = armor::function_db9ebf086f67fe92();
  return platecount < platemax;
}

function function_fb48805588341e87(params) {
  name = level.armorbundlename ?? common_item_database::function_ca9ca606e66b5911(%"brloot_armor_plate");

  if(isDefined(name)) {
    return {
      #count: armor::function_22290101992e4874(), #name: name
    };
  }
}

function function_a3b79e7b8cd5cbfb(params) {
  var_8fb8e1fb220cca48 = function_fb48805588341e87(params);

  if(isDefined(var_8fb8e1fb220cca48)) {
    removedcount = var_8fb8e1fb220cca48.count;

    if(params.count > 0 && params.count < var_8fb8e1fb220cca48.count) {
      removedcount = params.count;
    }

    if(params.spawnoptions.isdeathevent && level.droparmorondeath) {
      var_6c179f1943aca93d = 0;

      if(level.var_1bd712f9520609c8 > 0) {
        var_6c179f1943aca93d = level.var_1bd712f9520609c8;
      } else {
        var_6c179f1943aca93d = level.armordropamount;
      }

      removedcount = maxint(var_6c179f1943aca93d, removedcount);
    }

    if(removedcount > 0) {
      armor::function_164c824617d7e8d7(-1 * removedcount, 1);
      return {
        #count: removedcount, #name: var_8fb8e1fb220cca48.name
      };
    }
  }
}

function function_43ec22ff67329ea1(itembundle, item, autouse, var_981c264073bf1154) {
  if(!isDefined(item)) {
    return 0;
  }

  if(!isDefined(itembundle.platecarrierlevel)) {
    return item.count;
  }

  carrierlevel = itembundle.platecarrierlevel;
  self.var_6cd76dd9c2f16e6 = itembundle.ref;
  self.platecarrierlevel = carrierlevel;
  self.maxarmorhealth = armor::function_3988e68b87d5acc0() * level.var_1bfbe247e8d32b1b;
  var_8b090b9c6b6c8ae = armor::function_cb22658f54166b6b();
  var_1d3960bff54ad3a9 = 0;

  if(self.var_a877e400842dab9b) {
    foreach(perk in self.var_a877e400842dab9b) {
      if(isDefined(self.perks[perk])) {
        if(perk == "specialty_plate_carrier_gel") {
          var_1d3960bff54ad3a9 = 1;
        }

        utility::callsharedfunc(#"perk", #"removeperk", perk);
      }
    }
  }

  if(!var_1d3960bff54ad3a9) {
    function_a42cc776fafc9239(carrierlevel);
  }

  self.var_a877e400842dab9b = [];

  if(itembundle.var_a877e400842dab9b.size > 0) {
    foreach(perkstruct in itembundle.var_a877e400842dab9b) {
      if(perkstruct.perk) {
        utility::callsharedfunc(#"perk", #"giveperk", perkstruct.perk);
        self.var_a877e400842dab9b[self.var_a877e400842dab9b.size] = perkstruct.perk;
      }
    }
  }

  var_2dd7c88bb63c3ced = self.armorhealth;

  if(level.gametypebundle.var_d53201e169d3f0eb) {
    var_e324ab2945389a71 = armor::function_cb22658f54166b6b();
    var_596fe07f08e8ad41 = var_e324ab2945389a71 / var_8b090b9c6b6c8ae;
    var_2dd7c88bb63c3ced = int(min(self.maxarmorhealth, var_2dd7c88bb63c3ced * var_596fe07f08e8ad41));
  }

  armor::setarmorhealth(int(var_2dd7c88bb63c3ced), undefined, 1);
  carrierleft = item.count - 1;
  callback::callback(#"hash_2e196020fbbbe5a8");
  return carrierleft;
}

function function_b678258172d3c849(itembundle, item, autouse, allowswap) {
  if(!itembundle.autopickupenabled) {
    return 0;
  }

  return function_c9f52bfb88194ea0(itembundle, item, autouse, allowswap);
}

function function_c9f52bfb88194ea0(itembundle, item, autouse, allowswap) {
  if(!isDefined(itembundle.platecarrierlevel)) {
    return false;
  }

  return self.platecarrierlevel < itembundle.platecarrierlevel || self.var_6cd76dd9c2f16e6 && itembundle.ref && itembundle.ref != self.var_6cd76dd9c2f16e6;
}

function function_94b1ce9c97119a3a(params) {
  var_73625056e93f2156 = function_f43cfa6854f9bc18(params);

  if(!isDefined(var_73625056e93f2156.name)) {
    return;
  }

  return common_item::function_b01955b20c77371d(var_73625056e93f2156.name);
}

function function_f43cfa6854f9bc18(params) {
  if(self.platecarrierlevel > (level.platecarrierstartlevel ?? 1) && isDefined(self.var_6cd76dd9c2f16e6)) {
    name = common_item_database::function_a4f0a21951180013(self.var_6cd76dd9c2f16e6);

    if(isDefined(name)) {
      return {
        #count: 1, #name: name
      };
    }
  }
}

function function_cd5ab3cc49a0c94(params) {
  if(params.beingreplaced) {
    return function_f43cfa6854f9bc18(params);
  }

  var_8fb8e1fb220cca48 = function_f43cfa6854f9bc18(params);
  var_1d3960bff54ad3a9 = 0;

  if(isDefined(var_8fb8e1fb220cca48)) {
    var_8b090b9c6b6c8ae = armor::function_cb22658f54166b6b();

    if(self.var_a877e400842dab9b) {
      foreach(perk in self.var_a877e400842dab9b) {
        if(isDefined(self.perks[perk])) {
          if(perk == "specialty_plate_carrier_gel") {
            var_1d3960bff54ad3a9 = 1;
          }

          utility::callsharedfunc(#"perk", #"removeperk", perk);
        }
      }
    }

    newlevel = level.platecarrierstartlevel ?? 1;

    if(!var_1d3960bff54ad3a9) {
      function_a42cc776fafc9239(newlevel);
    }

    self.platecarrierlevel = newlevel;
    self.var_6cd76dd9c2f16e6 = undefined;
    self.maxarmorhealth = armor::function_3988e68b87d5acc0() * level.var_1bfbe247e8d32b1b;
    var_2dd7c88bb63c3ced = self.armorhealth;

    if(level.gametypebundle.var_d53201e169d3f0eb) {
      var_e324ab2945389a71 = armor::function_cb22658f54166b6b();
      var_596fe07f08e8ad41 = var_e324ab2945389a71 / var_8b090b9c6b6c8ae;
      var_2dd7c88bb63c3ced = int(min(self.maxarmorhealth, var_2dd7c88bb63c3ced * var_596fe07f08e8ad41));
    }

    armor::setarmorhealth(var_2dd7c88bb63c3ced, undefined, 1);
    callback::callback(#"hash_53881fc7cd6e3503");
    return var_8fb8e1fb220cca48;
  }

  callback::callback(#"hash_53881fc7cd6e3503");
}

function function_e448b5ab56311cb4() {
  platecount = armor::function_22290101992e4874();
  platemax = armor::function_db9ebf086f67fe92();

  if(platecount >= platemax) {
    return;
  }

  var_4f752d05f825e85c = common_item::items_getlootidfromref(level.armorref ?? "equip_armorplate");
  var_1be44e49abbaef27 = 0;

  if(utility::issharedfuncdefined(#"game", #"hash_1368462c2bde97a7")) {
    var_1be44e49abbaef27 = utility::callsharedfunc(#"game", #"hash_1368462c2bde97a7", var_4f752d05f825e85c);
  }

  if(var_1be44e49abbaef27) {
    armor::function_164c824617d7e8d7(1);
  }
}

function function_b9848f236c842ec1(itembundlename) {
  level.armorbundlename = itembundlename;
  level.armorref = getscriptbundlefieldvalue(itembundlename, #"ref");
  utility::callsharedfunc(#"hash_8a037cde6809e34c", #"hash_d0eb6ec4fdca3ecc", itembundlename);
}

function function_9c7a8dd8de585051(itembundlename) {
  if(!isDefined(level.var_24f2fe5e7b8ea9af)) {
    level.var_24f2fe5e7b8ea9af = [];
  }

  itembundle = getscriptbundlefieldvalues(itembundlename, [#"platecarriertype", #"ref"]);

  if(isDefined(itembundle.ref)) {
    level.var_24f2fe5e7b8ea9af[itembundle.ref] = itembundle.var_6cd76dd9c2f16e6 ?? 0;
  }
}

function function_a42cc776fafc9239(var_eba311a10487d31e) {
  if(!level.gametypebundle.var_d160eda1f3532e31) {
    return;
  }

  plateamount = armor::function_cb22658f54166b6b();
  var_167cfbb69ae1d367 = self.armorhealth - var_eba311a10487d31e * level.var_1bfbe247e8d32b1b;

  if(self.platecarrierlevel > var_eba311a10487d31e && plateamount <= var_167cfbb69ae1d367) {
    armorbundlename = level.armorbundlename ?? common_item_database::function_ca9ca606e66b5911(%"brloot_armor_plate");

    if(isDefined(armorbundlename)) {
      var_cfd942ce8ce270e3 = int(floor(var_167cfbb69ae1d367 / plateamount));
      armorbundle = common_item::function_90c3e0c1fd55d6b6(armorbundlename);

      if(isDefined(armorbundle)) {
        var_a0106b681ac9a0b2 = common_item::function_b5f9898fe07a29f9(self);
        armoritem = common_item::function_77600f92048df72d(armorbundle, var_cfd942ce8ce270e3);
        var_b6938e1e3d520d7f = common_item::function_96119bed8ab4c5d9(armoritem, 1, 1);

        if(var_b6938e1e3d520d7f == 0) {
          common_item::function_61c2c0251e742ffd(armorbundle, var_cfd942ce8ce270e3, var_a0106b681ac9a0b2);
        }
      }
    }
  }
}

function function_c9053a543fb86d25() {
  if(isDefined(self._blackboard) && bots_util::function_deef484b5b3a3977()) {
    self._blackboard.var_3c9b8cee9fb2782a = armor::function_db9ebf086f67fe92();
  }
}

function function_332bec1984512059(index, bundle, lootid, quantity, fromgroup) {
  armor::tryusearmor(1);
  return max(0, quantity - 1);
}