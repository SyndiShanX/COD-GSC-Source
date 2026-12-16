/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5181bc20b17bf91.gsc
*********************************************/

#using scripts\mp\common\equipment\iodine_pills.gsc;
#using script_4ca4a30b15eb95bb;
#using scripts\mp\loot\common_inventory_groups.gsc;
#using script_5560f3066718e34c;
#using script_5fcd2d34484df23e;
#using scripts\mp\health_chunks.gsc;
#using scripts\common\callbacks;
#using scripts\common\dev;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\loot\common_item;
#using scripts\mp\playerhealth;

#namespace namespace_b321b11c40ceb45e;

function private autoexec __init__system__() {
  system::register(#"hash_639fbf247da7f09d", #"common_item", &init, undefined);
}

function private init() {
  if(!common_item::items_isenabled()) {
    return;
  }

  common_item::function_4b30c091d3b04a25("backpack_consumable");
  common_item::function_84174b793b5fe9a7("backpack_consumable", #"use", &function_dfe912348cc84452);
  common_item::function_84174b793b5fe9a7("backpack_consumable", #"canautouse", &utility::always_false);
  common_item::function_84174b793b5fe9a7("backpack_consumable", #"hash_9e49dfaa7c147654", &utility::always_false);
  common_item::function_84174b793b5fe9a7("backpack_consumable", #"hash_2d3b76ff260f2d68", &function_60de033329bbd305);

  level thread dev::devcommandwatcher(@ "backpack_consumable", &function_68a70c688341c838);
}

function private function_dfe912348cc84452(itembundle, item, autouse, var_981c264073bf1154) {
  return item.count;
}

function private function_60de033329bbd305(index, itembundle, lootid, quantity, fromgroup) {
  thread function_eddb0aeb3f2d9019(index, itembundle, lootid, quantity, fromgroup);
}

function private function_6e5a2a2216eb55ee(weapon, itembundle, var_e95de2f85c48d80a) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"last_stand_enter");
  self endon(#"hash_6c025249317f7ca8");
  starttime = gettime();
  thread function_ab9aa34b980f0e99(weapon, var_e95de2f85c48d80a);
  result = weapon_utility::giveandfireoffhandreliable(weapon);
  elapsedtime = gettime() - starttime;
  usetime = max(0, (itembundle.var_b3adca5c638d83ed ?? 0) - elapsedtime / 1000);
  wait usetime;
  var_e95de2f85c48d80a.result = result;
  var_e95de2f85c48d80a.usetime = usetime;
  self notify(#"hash_6c025249317f7ca8");
}

function private function_ab9aa34b980f0e99(weapon, var_e95de2f85c48d80a) {
  self notify(#"hash_fb12451e3f3b0881");
  self endon(#"hash_fb12451e3f3b0881");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"last_stand_enter");
  self endon(#"hash_6c025249317f7ca8");

  while(!self hasweapon(weapon)) {
    waitframe();
  }

  while(self hasweapon(weapon)) {
    waitframe();
  }

  var_e95de2f85c48d80a.result = 0;
  self notify(#"hash_6c025249317f7ca8");
}

function private function_7241bf302cb1a9da() {
  return self isparachuting() || self ismantling() || self ishanging() || self isonladder() || self isonascender() || self isdiving() || self issprintsliding() || self isinexecutionattack() || self isinexecutionvictim() || !val::get("allow_consumables");
}

function function_eddb0aeb3f2d9019(index, itembundle, lootid, quantity, fromgroup) {
  if(!common_inventory_groups::function_406c484eeb9cca87() || function_7241bf302cb1a9da()) {
    return;
  }

  if(itembundle.var_d3239fa3cd205b87 && health_chunks::isenabled() && !health_chunks::function_57d7450ef7a9c202()) {
    if(isDefined(itembundle.var_b044baa89081d029) && utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](itembundle.var_b044baa89081d029);
    }

    return;
  }

  itemtaken = 0;
  row = undefined;
  column = undefined;
  item = undefined;
  funcs = common_inventory_groups::function_987405ff5ee23e99(fromgroup);

  if(isDefined(funcs.fromfunc) && isDefined(funcs.var_65a6f7922d118cdd)) {
    [groupbundle, _] = self[[funcs.var_65a6f7922d118cdd]]();
    [row, column] = common_inventory_groups::function_12ee5af12df204b4(groupbundle, index);
    item = self[[funcs.getfunc]](row, column);

    if(!(isDefined(item) && isDefined(item.type))) {
      return;
    }

    currentlootid = common_item::function_6d301ac91c3cd13d(item);

    if(currentlootid != lootid) {
      return;
    }

    if(item.additionaldata) {
      item.additionaldata.var_ec66b34329c3a64e = 1;
    }

    self[[funcs.fromfunc]](1, 0, row, column);
    itemtaken = 1;

    if(item.additionaldata.var_ec66b34329c3a64e) {
      item.additionaldata.var_ec66b34329c3a64e = undefined;
    }
  }

  usetime = 0;

  if(isDefined(itembundle.var_6b00ac6543899789)) {
    common_item::function_ca1fd5f697b3b46(self, level.gametypebundle.pickupgestureweapon, level.gametypebundle.var_10688c489d4665d8);
    gestureweapon = makeweapon(itembundle.var_6b00ac6543899789);
    var_e95de2f85c48d80a = {};
    function_6e5a2a2216eb55ee(gestureweapon, itembundle, var_e95de2f85c48d80a);
    result = var_e95de2f85c48d80a.result;
    usetime = var_e95de2f85c48d80a.usetime ?? 0;

    if(!result && itemtaken && isDefined(row) && isDefined(column) && isDefined(item)) {
      self[[funcs.tofunc]](item, row, column);
      return;
    }
  }

  if(hasomnvar("ui_using_consumable")) {
    self setclientomnvar("ui_using_consumable", lootid);
  }

  function_6705303a9ca0a189(itembundle, usetime);
  callback::callback(#"hash_af86079511109cd5", {
    #itembundle: itembundle
  });
}

function function_6705303a9ca0a189(itembundle, usetime) {
  var_5b1545fe21d30a25 = itembundle.var_5b1545fe21d30a25;

  if(var_5b1545fe21d30a25) {
    var_5b1545fe21d30a25 = namespace_c936d2b26616ec38::function_14d05d73e63e1f9e(12, var_5b1545fe21d30a25);
  }

  if(itembundle.var_c26b00722940c613) {
    thread function_921a8cd334c93b13(itembundle);
  }

  if(var_5b1545fe21d30a25) {
    var_6edb9a263aa96f5f = function_7d1458b1b4f68367(itembundle, var_5b1545fe21d30a25);

    if(!isDefined(self.var_29f2ab97549acbef)) {
      self.var_29f2ab97549acbef = [];
    }

    self.var_29f2ab97549acbef[self.var_29f2ab97549acbef.size] = var_6edb9a263aa96f5f;
    thread function_f249af5453b94df5(var_6edb9a263aa96f5f);
  }

  if(itembundle.var_ad6f440daf82c2d9 && health_chunks::isenabled()) {
    health_chunks::function_137ee85a17945df0(self);
  }

  var_ee906a110c9ed4f6 = 0;

  if(itembundle.var_d3239fa3cd205b87 && health_chunks::isenabled()) {
    health_chunks::incrementchunks(self, itembundle.var_d3239fa3cd205b87, undefined, istrue(itembundle.var_c85f59aafda159b1), itembundle.var_de5b9d9cd4b15f57, itembundle.var_a8f51c439b70f42c);
    var_ee906a110c9ed4f6 = 1;
  }

  if(itembundle.var_ac2cd3fffbccdcd6) {
    playerhealth::function_fd91e6d94cab77e7(itembundle.ref, itembundle.var_ac2cd3fffbccdcd6);
  }

  if(itembundle.var_519b44128484c91a) {
    iodine_pills::function_a880610ef6c2556d(var_5b1545fe21d30a25, itembundle.var_d34414bd08c7fedc);
  }

  if(!var_ee906a110c9ed4f6 && itembundle.var_c85f59aafda159b1) {
    if(usetime > 0) {
      thread playerhealth::function_1d5af83d27328bf7(self, 1, usetime, itembundle.var_a8f51c439b70f42c);
    } else {
      playerhealth::forcehealthregen(self, 1, itembundle.var_a8f51c439b70f42c);
    }
  }

  perklist = [];

  if(isDefined(itembundle.var_cb9e733995f87c92) && !isDefined(self.perks[itembundle.ref])) {
    foreach(var_e08ac30e4e9ab87a in itembundle.var_cb9e733995f87c92) {
      if(var_e08ac30e4e9ab87a.perk) {
        perklist[perklist.size] = var_e08ac30e4e9ab87a.perk;
      }
    }

    if(perklist.size > 0) {
      if(!perks::function_ae69f867e887ac4a(itembundle.ref)) {
        perks::registerscriptperk(itembundle.ref, undefined, undefined, perklist);
      }

      self[[utility::getsharedfunc(#"perk", #"giveperk")]](itembundle.ref);
    }
  }

  if(itembundle.var_b036911ef17b8ef3.size > 0) {
    foreach(var_1162a571e6a08c35 in itembundle.var_b036911ef17b8ef3) {
      if(!var_1162a571e6a08c35.var_9dc3e06e7b1817a3) {
        val::set(itembundle.ref, var_1162a571e6a08c35.valuestring, var_1162a571e6a08c35.var_ff958acadb425e4f);
        continue;
      }

      val::set(itembundle.ref, var_1162a571e6a08c35.valuestring, var_1162a571e6a08c35.var_84a020d2b7ba1309);
    }
  }

  if(isDefined(itembundle.var_78c891a45f8f3b17)) {
    self visionsetnakedforplayer(itembundle.var_78c891a45f8f3b17, itembundle.var_1a15aa5bea6103b0 ?? 0.5);
    return;
  }

  if(isDefined(itembundle.var_9ae0351158245ac0)) {
    pbgpostfxbundlestart(self, itembundle.var_9ae0351158245ac0);
  }
}

function private function_7d1458b1b4f68367(itembundle, duration) {
  return {
    #endtime: gettime() + duration * 1000, #starttime: gettime(), #var_eedf885ad8cd27ba: duration, #bundle: itembundle
  };
}

function private function_f249af5453b94df5(var_6edb9a263aa96f5f) {
  itembundle = var_6edb9a263aa96f5f.bundle;
  self notify(itembundle.ref);
  self endon(itembundle.ref);
  self endon(#"disconnect");

  if(isDefined(level.var_68a70c688341c838.timeout)) {
    var_6edb9a263aa96f5f.endtime = gettime() + level.var_68a70c688341c838.timeout * 1000;
  }

  var_68d5c64e3eb8bc82 = var_6edb9a263aa96f5f.endtime - gettime();
  utility::waittill_any_timeout(var_68d5c64e3eb8bc82 / 1000, "death", "last_stand_enter");

  if(itembundle.var_cb9e733995f87c92.size > 0) {
    self[[utility::getsharedfunc(#"perk", #"removeperk")]](itembundle.ref);
  }

  if(itembundle.var_b036911ef17b8ef3.size > 0) {
    val::reset_all(itembundle.ref);
  }

  self.var_29f2ab97549acbef = arrayremove(self.var_29f2ab97549acbef, var_6edb9a263aa96f5f);

  if(isDefined(itembundle.var_78c891a45f8f3b17)) {
    self visionsetnakedforplayer("", itembundle.var_1a15aa5bea6103b0 ?? 0.5);
  } else if(isDefined(itembundle.var_9ae0351158245ac0)) {
    var_6066c454b24a081f = 1;

    foreach(consumable in self.var_29f2ab97549acbef) {
      if(consumable.bundle.var_9ae0351158245ac0 == itembundle.var_9ae0351158245ac0) {
        var_6066c454b24a081f = 0;
        break;
      }
    }

    if(var_6066c454b24a081f) {
      pbgpostfxbundleend(self, itembundle.var_9ae0351158245ac0);
    }
  }

  if(itembundle.var_ad6f440daf82c2d9 && health_chunks::isenabled()) {
    health_chunks::function_9834bbf38e7cf81(self);
  }

  if(itembundle.var_ac2cd3fffbccdcd6) {
    playerhealth::function_b1fb4d148779580e(itembundle.ref);
  }

  self notify(itembundle.ref + "_ended");
}

function function_ea2aa0911809c7f1(var_16c277bc3489516f) {
  if(!isDefined(self.var_29f2ab97549acbef) || !self.var_29f2ab97549acbef.size) {
    return;
  }

  foreach(var_6edb9a263aa96f5f in self.var_29f2ab97549acbef) {
    if(!(isDefined(var_6edb9a263aa96f5f) && isDefined(var_6edb9a263aa96f5f.bundle) && isDefined(var_6edb9a263aa96f5f.var_eedf885ad8cd27ba) && isDefined(var_6edb9a263aa96f5f.endtime))) {
      continue;
    }

    var_6b1bd66a035d0bc0 = var_6edb9a263aa96f5f.starttime + var_6edb9a263aa96f5f.var_eedf885ad8cd27ba * 2 * 1000;
    var_5af500b2d1d8b1fb = var_6edb9a263aa96f5f.var_eedf885ad8cd27ba * (var_16c277bc3489516f - 1) * 1000;
    var_6edb9a263aa96f5f.endtime = min(var_6edb9a263aa96f5f.endtime + var_5af500b2d1d8b1fb, var_6b1bd66a035d0bc0);
    thread function_f249af5453b94df5(var_6edb9a263aa96f5f);
  }
}

function private function_921a8cd334c93b13(itembundle) {
  self endon(#"death_or_disconnect");
  self endon(#"last_stand_enter");
  self endon(itembundle.ref + "_ended");

  while(true) {
    self refreshsprinttime();
    waitframe();
  }
}

function private function_68a70c688341c838(command, args) {
  if(!isDefined(level.var_68a70c688341c838)) {
    level.var_68a70c688341c838 = {};
  }

  switch (command) {
    case #"hash_d4dde12b38318c68":
      if(!isDefined(args[0])) {
        break;
      }

      level.var_68a70c688341c838.timeout = int(args[0]);
      break;
    default:
      break;
  }
}