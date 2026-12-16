/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5abeb7e19040f2da.gsc
**********************************************/

#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using script_49e4a4c208f44b76;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_192f3280ae998cad;

function autoexec main() {
  init();
}

function private init() {
  if(level.var_bb86f77304f193c4.var_5e4c23be40eb8b55) {
    level thread function_9e2f10d0f090935f();

    scriptable::scriptable_addautousecallback(&function_b7553c6c20e4b836);
    var_57bf6d83a57236a9 = getentitylessscriptablearray("scriptable_" + "ob_sat_power_node", "classname");
    level.var_326e483ae9289d99 = {};
    level.var_326e483ae9289d99.bundledata = {};
    level.var_326e483ae9289d99.bundledata.var_1dd3bdd47efa64a9 = level.var_bb86f77304f193c4.var_1dd3bdd47efa64a9;

    if(getdvarint(@ "hash_82993c185c7c183d", 0)) {
      utility::flag_wait("scriptables_ready");
      waitframe();

      foreach(var_d09fef95c3eea0df in var_57bf6d83a57236a9) {
        function_97ba358a8e1dc678(var_d09fef95c3eea0df);
      }

      level.var_326e483ae9289d99.var_b6546d5421ba4e59 = var_57bf6d83a57236a9;
      return;
    }

    var_faf33e4dbb9c25dd = function_626dd3d638e91fb5(var_57bf6d83a57236a9);
    level.var_326e483ae9289d99.bundledata.var_bfd7b615865fbe1b = max(getdvarfloat(@ "hash_bbd7c864345c37f0", level.var_bb86f77304f193c4.var_89af1fc8bc7e9855 ?? 0.5), 1);
    level.var_326e483ae9289d99.var_2256a661aff11815 = getdvarint(@ "hash_c77153cacd447309", 0);
    var_7f2df02fb38ebf92 = int(ceil(var_faf33e4dbb9c25dd.size / 4));
    var_3e1a47ac71877758 = int(ceil(var_7f2df02fb38ebf92 * level.var_326e483ae9289d99.bundledata.var_bfd7b615865fbe1b));
    var_4ec83e9fa479336b = hashcat(@ "hash_4223258f9cd27738", "__", "power_node");
    setDvar(var_4ec83e9fa479336b, var_3e1a47ac71877758);
    var_4ec83e9fa479336b = hashcat(@ "hash_20d31e298a7c480d", "__", "power_node");
    setDvar(var_4ec83e9fa479336b, var_3e1a47ac71877758);
    var_4ec83e9fa479336b = hashcat(@ "hash_2ba1577e853f4dd7", "__", "power_node");
    setDvar(var_4ec83e9fa479336b, var_3e1a47ac71877758);
    var_4ec83e9fa479336b = hashcat(@ "hash_e6f6531887272c1c", "__", "power_node");
    setDvar(var_4ec83e9fa479336b, var_3e1a47ac71877758);
    thread function_1955fc5b1dbde123(var_faf33e4dbb9c25dd);
  }
}

function function_626dd3d638e91fb5(old_array) {
  new_array = [];
  var_9fcac97cfa5dca5 = [];
  array = arrayrandomize(old_array);

  foreach(element in array) {
    if(!element.script_noteworthy) {
      new_array[new_array.size] = element;
      continue;
    }

    if(!arraycontains(var_9fcac97cfa5dca5, element.script_noteworthy)) {
      new_array[new_array.size] = element;
      var_9fcac97cfa5dca5[var_9fcac97cfa5dca5.size] = element.script_noteworthy;
      continue;
    }
  }

  return new_array;
}

function private function_badb3ec184a3c74b(instance, player, var_bf7b575eb201a1fd = 0) {
  if(!isPlayer(player)) {
    return;
  }

  if(instance.var_7b7ce1cbb81fdfaf[player getguid()]) {
    return;
  }

  itembundle = common_item::function_33a2c00e46263d99(instance);

  if(!itembundle) {
    return;
  }

  subtype = getscriptbundlefieldvalue(itembundle, #"subtype");

  if(subtype != #"power_node") {
    return;
  }

  forward = anglesToForward(player getplayerangles());
  var_3345c1d37f86cce0 = length(player getvelocity()) * 0.2;
  var_e84304a7ae3651d8 = forward * var_3345c1d37f86cce0;
  spawnposition = instance.origin + var_e84304a7ae3651d8;
  spawnoptions = common_item::function_65c7b093a7001815(spawnposition, instance.angles);
  spawnoptions.var_90cdc5dbcd319e5d = 1;
  spawnoptions.var_8d4f327170228364 = 1;
  spawnoptions.var_9161cf0784b6951d = 1;
  spawnoptions.dropradiusscale = 0;
  spawnoptions.var_23d3495c57d61bdf = 1;
  spawnoptions.var_10a99b46418cef2 = [];
  spawnoptions.ignoreents = [instance];
  spawnoptions.var_4a4b419f66681601 = [player];
  spawnoptions.var_c580c0e8b49f1fcc = 1;
  itemdroplist = % "hash_50efa144bb9e0f08";
  dropquantity = 1;

  foreach(var_4a251b1c87c33279 in level.var_326e483ae9289d99.bundledata.var_1dd3bdd47efa64a9) {
    if(var_4a251b1c87c33279.regiondifficulty != getxhash(region_difficulty_manager::function_f9fbb630598afdc7(instance.origin).difficulty)) {
      continue;
    }

    itemdroplist = var_4a251b1c87c33279.lootlist;
    dropquantity = var_4a251b1c87c33279.lootquantity ?? 1;
    break;
  }

  if(level.var_326e483ae9289d99.var_2256a661aff11815) {
    dropquantity = level.var_326e483ae9289d99.var_2256a661aff11815;
  }

  if(!player isonground() || var_bf7b575eb201a1fd) {
    spawnoptions.var_8d4f327170228364 = 1;
  }

  var_e9564cd22ae43276 = player common_item::function_38cde6a6acb68ea6(itemdroplist, dropquantity, spawnoptions);

  if(spawnoptions.var_8d4f327170228364) {
    foreach(item in var_e9564cd22ae43276) {
      if(var_bf7b575eb201a1fd) {
        item.var_d4c462d596b35ef6 = 1;
        item utility::function_7c10ea82c1e305b8(item.type, #"hidden");
        player common_item::function_2b5e2ff57d5f392(item, 1, 0);
        continue;
      }

      item function_e3fcde595da2ca5f(player);
    }
  }

  if(instance scriptablemaskallowed()) {
    instance.var_7b7ce1cbb81fdfaf[player getguid()] = 1;
    instance function_d6a7b7ef13a57f38(player);
  } else {
    instance utility::function_7c10ea82c1e305b8(#"ob_sat_power_node", #"hidden");

    if(instance.var_ae3a1794c722c97c) {
      instance.var_ae3a1794c722c97c delete();
      instance.var_ae3a1794c722c97c = undefined;
    }
  }

  level callback::callback(#"hash_91f2a0e70afebfe1", {
    #instance: instance, #var_348c69fddae40dc6: #"hash_f68bb686d0f02577", #player: player
  });
}

function private function_b7553c6c20e4b836(instance, part, state, player, bautouse, usestring) {
  function_badb3ec184a3c74b(instance, player);
}

function function_1955fc5b1dbde123(var_326e483ae9289d99) {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  waitframe();
  level.var_326e483ae9289d99.var_b6546d5421ba4e59 = [[level.var_37ee95c5464d47be]]("power_node", var_326e483ae9289d99, &function_97ba358a8e1dc678);
}

function function_97ba358a8e1dc678(node, var_791afcd1e03316b4 = 0) {
  node utility::function_7c10ea82c1e305b8(#"ob_sat_power_node", #"visible");

  if((var_791afcd1e03316b4 || node.script_parameters == "a_trigger") && !node.var_ae3a1794c722c97c) {
    node.var_ae3a1794c722c97c = spawn("noent_volume_trigger_radius", node.origin, 512, 50, 80);
    node thread function_89746141a686e443();
  }
}

function function_89746141a686e443() {
  level endon(#"game_ended");
  self endon(#"death");
  self.var_ae3a1794c722c97c endon(#"death");

  while(true) {
    self.var_ae3a1794c722c97c waittill(#"trigger", ent);

    if(isPlayer(ent) && isalive(ent)) {
      if(ent isonascender() && !self.var_7b7ce1cbb81fdfaf[ent getguid()]) {
        function_badb3ec184a3c74b(self, ent, 1);
      }
    }
  }
}

function function_9b261dd8554ca232(origin) {
  if(function_479a91629c936167() == 0) {
    assertmsg("<dev string:x24>");
    return;
  }

  var_d09fef95c3eea0df = spawnscriptable("ob_sat_power_node", origin);
  function_97ba358a8e1dc678(var_d09fef95c3eea0df);
  level.var_326e483ae9289d99.var_b6546d5421ba4e59[level.var_326e483ae9289d99.var_b6546d5421ba4e59.size] = var_d09fef95c3eea0df;
  return var_d09fef95c3eea0df;
}

function private function_60251d3506f7495() {
  while(true) {
    waitframe();

    if(!isDefined(level.players)) {
      continue;
    }

    var_8dc1e280c03c37f1 = level.players;
    var_6e4cf32910d62e5b = getDvar(@ "hash_6680968c4b8d69c3");

    if(isDefined(var_6e4cf32910d62e5b)) {
      foreach(player in level.players) {
        if(player.name == var_6e4cf32910d62e5b) {
          var_8dc1e280c03c37f1 = [player];
          break;
        }
      }
    }

    var_79ab9254f57009f0 = function_d736a179632efa58();

    if(var_79ab9254f57009f0[#"hash_61eb0bd90073ded0"]) {
      function_3ae0bc2a697732da(var_8dc1e280c03c37f1);
    }

    if(var_79ab9254f57009f0[#"hash_1586a4c809728680"]) {
      function_3c0857ee1b2c0cfe();
    }

    if(var_79ab9254f57009f0[#"togglevisibility"]) {
      function_245da97d2fb46c03();
    }

    if(var_79ab9254f57009f0[#"hash_19dba3042b0e01fc"]) {
      level thread function_d875e719a38bd760();
    }
  }
}

function private function_d736a179632efa58() {
  return [#"hash_19dba3042b0e01fc": utility::function_53bb2e3fbe1dcc9e(@ "hash_74c5b2b7fbcd8d6c", 0), #"togglevisibility": utility::function_53bb2e3fbe1dcc9e(@ "hash_4c6015f5fcbaf9e6", 0), #"hash_1586a4c809728680": utility::function_53bb2e3fbe1dcc9e(@ "hash_e8114104db5d7937", 0), #"hash_61eb0bd90073ded0": utility::function_53bb2e3fbe1dcc9e(@ "hash_c7f18a93ba1882a8", 0)];
}

function private function_9e2f10d0f090935f() {
  waitframe();
  var_2007867e0cbe557a = game_utility::getgametype() != "<dev string:x64>";

  if(var_2007867e0cbe557a) {
    devgui::function_9082edeb5db93280("<dev string:x67>");
    devgui::function_502a7d5e4d9dfa5b("<dev string:x77>", "<dev string:x7d>", &function_3ae0bc2a697732da);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x8c>", "<dev string:xa2>", &function_245da97d2fb46c03);
    devgui::function_502a7d5e4d9dfa5b("<dev string:xb6>", "<dev string:xc9>", &function_3c0857ee1b2c0cfe, 1);
    devgui::function_502a7d5e4d9dfa5b("<dev string:xd8>", "<dev string:xf5>", &function_d875e719a38bd760, 1);
    devgui::function_77df7fe7dd273e10();
  }

  level thread function_60251d3506f7495();
}

function private function_3ae0bc2a697732da(var_8dc1e280c03c37f1) {
  if(!isDefined(var_8dc1e280c03c37f1)) {
    var_8dc1e280c03c37f1 = level.players;
  }

  if(!var_8dc1e280c03c37f1) {
    return;
  }

  castcontents = trace::create_contents(0, 1, 1, 0, 1, 0);

  foreach(player in var_8dc1e280c03c37f1) {
    if(!player.origin) {
      continue;
    }

    eyeposition = player getEye();
    playerforward = anglesToForward(player getplayerangles());
    castend = eyeposition + playerforward * 600;
    castresult = trace::ray_trace(eyeposition, castend, player, castcontents);

    if(!isDefined(castresult)) {
      continue;
    }

    if(castresult.size != 0) {
      castend = castresult["<dev string:x10c>"] + playerforward * 0.1;
    }

    if(function_479a91629c936167() > 0) {
      var_d09fef95c3eea0df = spawnscriptable("<dev string:x115>", castend);
      function_97ba358a8e1dc678(var_d09fef95c3eea0df, 1);
      level.var_326e483ae9289d99.var_b6546d5421ba4e59[level.var_326e483ae9289d99.var_b6546d5421ba4e59.size] = var_d09fef95c3eea0df;
      continue;
    }

    assertmsg("<dev string:x127>");
  }
}

function private function_245da97d2fb46c03() {
  foreach(var_d09fef95c3eea0df in level.var_326e483ae9289d99.var_b6546d5421ba4e59) {
    if(var_d09fef95c3eea0df utility::function_9f2c41c1dcc8c94(#"ob_sat_power_node", #"hidden")) {
      var_d09fef95c3eea0df utility::function_7c10ea82c1e305b8(#"ob_sat_power_node", #"visible");
      continue;
    }

    if(var_d09fef95c3eea0df utility::function_9f2c41c1dcc8c94(#"ob_sat_power_node", #"visible")) {
      var_d09fef95c3eea0df utility::function_7c10ea82c1e305b8(#"ob_sat_power_node", #"hidden");
    }
  }
}

function private function_3c0857ee1b2c0cfe() {
  level endon(#"game_ended");

  while(true) {
    foreach(var_be5c925de5cb5a44 in level.var_326e483ae9289d99.var_b6546d5421ba4e59) {
      debug::sphere(var_be5c925de5cb5a44.origin, 250, "<dev string:x14b>");
    }

    wait 5;
  }
}

function private function_d875e719a38bd760() {
  self notify(#"hash_4d2de8b340d602e8");
  self endon(#"hash_4d2de8b340d602e8");
  level endon(#"game_ended");

  while(true) {
    foreach(var_d09fef95c3eea0df in level.var_326e483ae9289d99.var_b6546d5421ba4e59) {
      if(var_d09fef95c3eea0df.var_ae3a1794c722c97c) {
        drawtrigger(var_d09fef95c3eea0df.var_ae3a1794c722c97c, (1, 0, 0), 0, 1, 0);
      }
    }

    waitframe();
  }
}

# /