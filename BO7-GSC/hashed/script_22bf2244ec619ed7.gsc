/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_22bf2244ec619ed7.gsc
**********************************************/

#using script_21a04df18edbd7c9;
#using scripts\mp\loot\common_item_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;

#namespace namespace_97c12caa4d416ca0;

function private autoexec __init__system__() {
  system::register(#"hash_eda4fce916bb5f5f", undefined, &pre_main, &post_main);
}

function private pre_main() {
  if(!isDefined(level.var_97c12caa4d416ca0)) {
    level.var_97c12caa4d416ca0 = {};
  }

  if(!isDefined(level.var_97c12caa4d416ca0.item_funcs)) {
    level.var_97c12caa4d416ca0.item_funcs = [];
  }
}

function private post_main() {
  if(function_7ba89b2f24296197()) {
    function_30d103f76830ec1f();
  }
}

function private function_30d103f76830ec1f() {
  callback::add(#"player_connect", &on_player_connect);
  callback::add(#"player_disconnect", &on_player_disconnect);
  callback::add(#"player_death", &on_player_death);
  rejoin_utility::function_70467cdf042579e5(&function_540ebfa562a2777b);
}

function private function_7ba89b2f24296197() {
  return utility::function_edc4cc03e9e60b3e(@ "br_quest_inventory_active", 1, level.gametypebundle.var_180cf541342782bd);
}

function function_6de76e05c2eed706() {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(!function_7ba89b2f24296197()) {
    return;
  }

  for(i = 0; i < 8; i++) {
    id = self getplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", i, "lootID");

    if(id != 0) {
      quantity = self getplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", i, "quantity");
      ownerid = self getplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", i, "owner");
      self setplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", i, "lootID", 0);
      self setplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", i, "quantity", 0);
      self setplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", i, "owner", self getentitynumber());
      waitframe();
      self setplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", i, "lootID", id);
      self setplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", i, "quantity", quantity);
      self setplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", i, "owner", ownerid);
    }
  }
}

function function_f034aa143bb9be34() {
  if(!function_7ba89b2f24296197()) {
    return;
  }

  player = self;

  for(i = 0; i < 8; i++) {
    player setplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", i, "lootID", 0);
    player setplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", i, "quantity", 0);
    player setplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", i, "owner", player getentitynumber());
  }

  player.var_3e44f73e8503e4d8 = undefined;
}

function function_93d24fdd85a5eb60() {
  return 8;
}

function function_b6b94b71f52f7da9() {
  if(!function_7ba89b2f24296197()) {
    return;
  }

  spawn_options = common_item::function_b5f9898fe07a29f9(self);

  for(i = 0; i < 8; i++) {
    id = self getplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", i, "lootID");

    if(id != 0) {
      quantity = self getplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", i, "quantity");
      ownerid = self getplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", i, "owner");
      bundle = common_item::function_b202b16941992cca(id);
      function_cfc1e3884ae813ac(bundle.ref, quantity, ownerid, spawn_options);
    }

    self setplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", i, "lootID", 0);
    self setplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", i, "quantity", 0);
    self setplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", i, "owner", self getentitynumber());
  }
}

function function_96204007f35d9ae5(item_ref, item_count = 1) {
  if(!function_7ba89b2f24296197()) {
    return;
  }

  return function_62b098d49777c11b(item_ref, item_count);
}

function function_98c2ae3c964a1fbb(item_ref, min_count = 1) {
  if(!function_7ba89b2f24296197()) {
    return;
  }

  slot = function_e5584a893a392326(item_ref);

  if(slot >= 0) {
    return (self getplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", slot, "quantity") >= min_count);
  }

  return 0;
}

function function_af13d37b0a69d8bc() {
  if(!function_7ba89b2f24296197()) {
    return;
  }

  for(i = 0; i < 8; i++) {
    if(self getplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", i, "lootID") != 0) {
      return 1;
    }
  }

  return 0;
}

function function_b223da9c0fe5b7dc(item_ref) {
  if(!function_7ba89b2f24296197()) {
    return;
  }

  if(function_98c2ae3c964a1fbb(item_ref)) {
    slot = function_e5584a893a392326(item_ref);

    if(slot >= 0) {
      return self getplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", slot, "quantity");
    }
  }

  return 0;
}

function function_63b71884f5ff70dd(slot) {
  if(!function_7ba89b2f24296197()) {
    return;
  }

  if(slot < 0 || slot >= 8) {
    return 0;
  }

  return self getplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", slot, "lootID");
}

function function_502f56c11e1dc2aa(item_ref, item_count = 1, override, params) {
  if(!function_7ba89b2f24296197()) {
    return;
  }

  item_bundle = common_item::function_cf68ad18114498b2(item_ref);
  max_count = common_item::function_38334193bd9b5956(item_bundle);
  ownerid = params.scriptable.ownerid ?? self getentitynumber();
  slot = function_e5584a893a392326(item_ref);

  if(slot >= 0) {
    count = self getplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", slot, "quantity");
    var_760a5cad841eb3c7 = self getplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", slot, "owner");
    self setplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", slot, "owner", ownerid);

    if(count >= max_count) {
      thread quest_item_delayed_respawn(item_ref, item_count, var_760a5cad841eb3c7, %"hash_1f1ba741624917ed");
      return;
    }

    var_c34df29e73b0213e = count + item_count;

    if(override) {
      var_c34df29e73b0213e = item_count;
    }

    remaining_count = maxint(0, var_c34df29e73b0213e - max_count);
    self setplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", slot, "quantity", minint(var_c34df29e73b0213e, max_count));
    self.var_3e44f73e8503e4d8 = 1;
    thread quest_item_delayed_respawn(item_ref, remaining_count, var_760a5cad841eb3c7, %"hash_5862a715bc03fa42");
    return;
  }

  slot = function_58d2f24fb6624294();

  if(slot >= 0) {
    remaining_count = maxint(0, item_count - max_count);
    id = common_item::items_getlootidfromref(item_ref);
    self setplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", slot, "lootID", id);
    self setplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", slot, "quantity", minint(item_count, max_count));
    self setplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", slot, "owner", ownerid);
    self.var_3e44f73e8503e4d8 = 1;

    if(remaining_count > 0) {
      thread quest_item_delayed_respawn(item_ref, remaining_count, ownerid, %"hash_1f1ba741624917ed");
    }

    return;
  }

  thread quest_item_delayed_respawn(item_ref, item_count, ownerid, %"hash_5862a715bc03fa42");
}

function function_599cbcea46396590(params) {
  if(!function_7ba89b2f24296197()) {
    return;
  }

  item = params.bundle.ref;
  count = params.scriptable.count;
  function_502f56c11e1dc2aa(item, count, undefined, params);
  lootid = params.bundle.ref ? common_item::function_779887309ec71dfe(params.bundle) : 0;
  typestring = common_item::function_16e8c106491eeaca(params.bundle);
  itemname = params.bundle.scriptable;
  itemorigin = params.scriptable.origin ?? self.origin;
  function_f2d0fa164765c9ad(undefined, lootid, typestring, itemorigin, itemname, params.scriptable.critical);

  if(isDefined(level.var_97c12caa4d416ca0.item_funcs[item])) {
    foreach(funcs in level.var_97c12caa4d416ca0.item_funcs[item]) {
      if(isDefined(funcs.used)) {
        profilestart();
        self[[funcs.used]](params);
        profilestop();
      }
    }
  }
}

function private on_player_connect(params) {
  if(!self.var_3de83f810a82a04c) {
    function_f034aa143bb9be34();
    self.var_3de83f810a82a04c = 1;
  }

  callback::add("quest_item_used", &function_599cbcea46396590);
}

function private on_player_disconnect(params) {
  if(!self.var_3e44f73e8503e4d8) {
    return;
  }

  function_b6b94b71f52f7da9();
  self.var_3e44f73e8503e4d8 = undefined;
}

function private on_player_death(params) {
  player = params.victim;

  if(!player.var_3e44f73e8503e4d8 || player.var_d4c84561f42b4612) {
    return;
  }

  player function_b6b94b71f52f7da9();
  player.var_3e44f73e8503e4d8 = undefined;
}

function private function_540ebfa562a2777b(player) {
  if(!player.var_3e44f73e8503e4d8 || player.var_d4c84561f42b4612 || !player function_af13d37b0a69d8bc()) {
    return;
  }

  player thread function_6de76e05c2eed706();
}

function private function_e5584a893a392326(item_ref) {
  id = common_item::items_getlootidfromref(item_ref);

  for(i = 0; i < 8; i++) {
    if(self getplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", i, "lootID") === id) {
      return i;
    }
  }

  return -1;
}

function private function_58d2f24fb6624294() {
  for(i = 0; i < 8; i++) {
    if(self getplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", i, "lootID") == 0) {
      return i;
    }
  }

  return -1;
}

function private function_2072313c0e4c867b() {
  slot = 7;
  lootid = 0;

  while(slot > 0) {
    lootid = self getplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", slot, "lootID");
    var_370baf5a6ea928bf = lootid == 0;

    if(!var_370baf5a6ea928bf) {
      return lootid;
    }

    slot -= 1;
  }

  return lootid;
}

function private function_62b098d49777c11b(item_ref, num_removed = 1) {
  slot = function_e5584a893a392326(item_ref);

  if(slot >= 0) {
    count = self getplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", slot, "quantity");

    if(count - num_removed < 0) {
      return false;
    }

    remainder = maxint(count - num_removed, 0);

    if(remainder == 0) {
      self setplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", slot, "lootID", 0);
      self setplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", slot, "owner", self getentitynumber());
    }

    self setplayerdata(level.var_6f9b00680ed002d8, "brQuestItems", slot, "quantity", remainder);
  } else {
    return false;
  }

  lootid = 0;

  if(!function_af13d37b0a69d8bc()) {
    self.var_3e44f73e8503e4d8 = undefined;
  } else {
    lootid = function_2072313c0e4c867b();
  }

  common_item_quest::function_19b7bcd568b698f3(lootid);
  return true;
}

function private function_cfc1e3884ae813ac(item_ref, item_count, ownerid, spawn_options) {
  params = {
    #spawn_options: spawn_options, #ownerid: ownerid, #ref: item_ref
  };

  if(isDefined(level.var_97c12caa4d416ca0.item_funcs[item_ref])) {
    foreach(funcs in level.var_97c12caa4d416ca0.item_funcs[item_ref]) {
      if(isDefined(funcs.on_drop)) {
        profilestart();
        self[[funcs.on_drop]](params);
        profilestop();
      }
    }
  }

  callback::callback(item_ref + "_" + "quest_item_on_drop", params);
  bundle = common_item::function_cf68ad18114498b2(item_ref);

  if(bundle.nonstackable && item_count > 1) {
    for(i = 0; i < item_count; i++) {
      scriptable = common_item::function_61c2c0251e742ffd(bundle, 1, spawn_options);
      scriptable.ownerid = params.ownerid;
      params = {
        #count: 1, #scriptable: scriptable, #bundle: bundle
      };

      if(isDefined(level.var_97c12caa4d416ca0.item_funcs[item_ref])) {
        foreach(funcs in level.var_97c12caa4d416ca0.item_funcs[item_ref]) {
          if(isDefined(funcs.dropped)) {
            profilestart();
            self[[funcs.dropped]](params);
            profilestop();
          }
        }
      }
    }
  } else {
    scriptable = common_item::function_61c2c0251e742ffd(bundle, item_count, params.spawn_options);
    scriptable.ownerid = params.ownerid;
    params = {
      #count: item_count, #scriptable: scriptable, #bundle: bundle
    };

    if(isDefined(level.var_97c12caa4d416ca0.item_funcs[item_ref])) {
      foreach(funcs in level.var_97c12caa4d416ca0.item_funcs[item_ref]) {
        if(isDefined(funcs.dropped)) {
          profilestart();
          self[[funcs.dropped]](params);
          profilestop();
        }
      }
    }
  }

  lootid = bundle.ref ? common_item::function_779887309ec71dfe(bundle) : 0;
  typestring = common_item::function_16e8c106491eeaca(bundle);
  itemname = bundle.scriptable;
  itemorigin = self.origin;
  function_f2d0fa164765c9ad(lootid, undefined, typestring, itemorigin, itemname, spawn_options.critical);
  function_62b098d49777c11b(item_ref);
}

function private quest_item_delayed_respawn(item_ref, count, ownerid, errormessage) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  waitframe();
  params = {
    #ownerid: ownerid, #spawn_options: common_item::function_b5f9898fe07a29f9(self)
  };

  if(isDefined(level.var_97c12caa4d416ca0.item_funcs[item_ref])) {
    foreach(funcs in level.var_97c12caa4d416ca0.item_funcs[item_ref]) {
      if(isDefined(funcs.var_65947cccbfcd7e1f)) {
        profilestart();
        self[[funcs.var_65947cccbfcd7e1f]](params);
        profilestop();
      }
    }
  }

  callback::callback(item_ref + "_" + "quest_item_delayed_respawn", params);

  if(count > 0) {
    iprintlnbold("<dev string:x24>");

    hud_message::showerrormessage(errormessage);
    bundle = common_item::function_cf68ad18114498b2(item_ref);
    scriptable = common_item::function_61c2c0251e742ffd(bundle, count, params.spawn_options);
    scriptable.ownerid = params.ownerid;
  }
}

function function_820f47792f5848d0(items, func) {
  if(!isarray(items)) {
    items = [items];
  }

  foreach(item in items) {
    if(!isDefined(level.var_97c12caa4d416ca0.item_funcs[item])) {
      level.var_97c12caa4d416ca0.item_funcs[item] = [];
    }

    level.var_97c12caa4d416ca0.item_funcs[item][self.name] = func;
  }
}

function function_636783f9390ac35d(items) {
  if(!isarray(items)) {
    items = [items];
  }

  foreach(item in items) {
    if(!isDefined(level.var_97c12caa4d416ca0.item_funcs[item])) {
      continue;
    }

    level.var_97c12caa4d416ca0.item_funcs[item][self.name] = undefined;
  }
}

function function_f2d0fa164765c9ad(var_c10d8005002fb98d, var_c7d9f66778e8e363, typestring, itemorigin, itemname, critical) {
  self dlog_recordplayerevent("dlog_event_player_br_quest_item", ["dropped", var_c10d8005002fb98d ?? 0, "stowed", var_c7d9f66778e8e363 ?? 0, "type", isxhashasset(typestring) ? typestring : getxhashasset(tolower(typestring) ?? ""), "item_x", itemorigin[0], "item_y", itemorigin[1], "item_z", itemorigin[2], "item_name", isxhashasset(itemname) ? itemname : getxhashasset(tolower(itemname) ?? ""), "circle_index", level.br_circle.circleindex ?? -1, "critical", critical ?? 0]);
}