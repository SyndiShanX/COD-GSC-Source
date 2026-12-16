/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5b21ba28a2525703.gsc
**********************************************/

#using script_208a12cbcccbfa63;
#using script_353e34c229ca1589;
#using script_405f357b051e0bc8;
#using script_44d041e3f6378fc4;
#using script_4f9ce8d249a99f4a;
#using script_60e83c26eb0cc317;
#using script_96c87e3da36868b;
#using scripts\common\callback_sequence;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\trigger_group;
#using scripts\common\utility;
#using scripts\mp\flags;
#using scripts\mp\matchdata;

#namespace gameobjects_common;

function function_22117b1fd559026f(var_7bea9a738a65e821, var_24290c36e2cab388, var_36671917263a4dfc, ...) {
  var_7bea9a738a65e821 = isxhash(var_7bea9a738a65e821) ? var_7bea9a738a65e821 : getxhash(var_7bea9a738a65e821);

  if(isDefined(level.var_93538358e814c907.var_a929f69e5aaaa308[var_7bea9a738a65e821])) {
    if(!istrue(0)) {
      assertmsg("<dev string:x24>" + "<dev string:x33>" + var_7bea9a738a65e821 + "<dev string:x72>");
      logstring("[GAME OBJECT] " + "ASSERT: " + "Initialization properties already registered for game object '" + var_7bea9a738a65e821 + "'");
    }

    return;
  }

  var_112235d348552d0 = game_utility_mp::function_4b7180ed8c2e9742(#"hash_14bb716c4b77c45a");

  if(!isDefined(var_112235d348552d0)) {
    if(!istrue(0)) {
      assertmsg("<dev string:x24>" + "<dev string:x74>");
      logstring("[GAME OBJECT] " + "ASSERT: " + "Failed to find a valid reference to a 'gameobjectdefinitions' bundle");
    }

    return;
  }

  var_c86dac2bd3e66ec4 = {};
  var_c86dac2bd3e66ec4.var_24290c36e2cab388 = var_24290c36e2cab388 ?? {
    #manual_drop: 1, #var_7f4958ce4e4277c3: #"hash_bb332da19f9944df", #var_ff4d17b64b5b06ae: 1, #var_333d3689d793bcc7: 0, #var_6d80c124ced63cd5: 0, #var_c68e9f43ed9cc918: #"hash_a1360b18943e920", #var_d7c90dc73c1dcba8: (0, 0, 0), #objective_icon_offset: (0, 0, 0), #angles: (0, 0, 0), #origin: (0, 0, 0)
  };
  var_c86dac2bd3e66ec4.var_5dfc2bbf7f69f6f0 = isarray(var_36671917263a4dfc) ? var_36671917263a4dfc[1] : undefined;
  var_c86dac2bd3e66ec4.var_abb7aac0e7708b72 = isDefined(var_c86dac2bd3e66ec4.var_5dfc2bbf7f69f6f0) ? var_36671917263a4dfc[0] : var_36671917263a4dfc;
  var_c86dac2bd3e66ec4.additional_params = {
    #varargcount: varargcount, #vararg: vararg
  };

  foreach(entry in var_112235d348552d0.list) {
    var_5b0840c67bd03e9e = entry.variant_object;

    if(getxhash(var_5b0840c67bd03e9e.var_80258cc5fb500cc8) == var_7bea9a738a65e821) {
      var_c86dac2bd3e66ec4.var_24290c36e2cab388.var_5b0840c67bd03e9e = var_5b0840c67bd03e9e;
      break;
    }
  }

  if(!isDefined(var_c86dac2bd3e66ec4.var_24290c36e2cab388.var_5b0840c67bd03e9e)) {
    if(!istrue(0)) {
      assertmsg("<dev string:x24>" + "<dev string:xb9>" + var_7bea9a738a65e821 + "<dev string:x72>");
      logstring("[GAME OBJECT] " + "ASSERT: " + "Failed to find a game object definition corresponding to '" + var_7bea9a738a65e821 + "'");
    }

    return;
  }

  if(!isDefined(level.var_93538358e814c907.var_a929f69e5aaaa308)) {
    level.var_93538358e814c907.var_a929f69e5aaaa308 = [];
  }

  level.var_93538358e814c907.var_a929f69e5aaaa308[var_7bea9a738a65e821] = var_c86dac2bd3e66ec4;
}

function function_73270cee679463ed(targetname) {
  triggers = getEntArray(targetname, #targetname);
  var_a37fdbf1f51b205b = [];

  foreach(trigger in triggers) {
    if(issubstr(trigger.classname, "trigger")) {
      if(level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) {
        foreach(instance_id, var_96128c1bc530ed4b in namespace_21da256f336c698f::function_332ac4c4192d950a()) {
          if(trigger.script_noteworthy == namespace_6c750c29e7368686::function_60f529ee14660726(var_96128c1bc530ed4b)) {
            if(!isDefined(var_a37fdbf1f51b205b[instance_id])) {
              var_a37fdbf1f51b205b[instance_id] = [];
            }

            var_a37fdbf1f51b205b[instance_id][var_a37fdbf1f51b205b[instance_id].size] = trigger;
          }
        }

        continue;
      }

      if(namespace_6c750c29e7368686::is_enabled()) {
        if(trigger.instance_id == namespace_6c750c29e7368686::function_db7cbb7031a478b4() || trigger.script_noteworthy == namespace_6c750c29e7368686::function_60f529ee14660726()) {
          if(!isDefined(var_a37fdbf1f51b205b[0])) {
            var_a37fdbf1f51b205b[0] = [];
          }

          var_a37fdbf1f51b205b[0][var_a37fdbf1f51b205b[0].size] = trigger;
        }

        continue;
      }

      if(!isDefined(var_a37fdbf1f51b205b[0])) {
        var_a37fdbf1f51b205b[0] = [];
      }

      var_a37fdbf1f51b205b[0][var_a37fdbf1f51b205b[0].size] = trigger;
    }
  }

  return var_a37fdbf1f51b205b;
}

function function_6936f35cb75b97c7(var_6c15d8da61d9688, var_24290c36e2cab388, var_1c1e374433af698d, var_abb7aac0e7708b72, ...) {
  if(!istrue(isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"]))) {
    assertmsg("<dev string:x24>" + "<dev string:xf4>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "No game object definitions found on game type bundle");
  }

  thread function_7a82b341701b1c88(var_6c15d8da61d9688, var_24290c36e2cab388, var_1c1e374433af698d, var_abb7aac0e7708b72, flat_args(vararg, varargcount));
}

function function_7c9155a2ff5f87a2(game_object) {
  deactivate(game_object);

  if(game_object.var_7301aa88d8833299) {
    trigger_group::function_29686027a52afd93(game_object.trigger_group);
  } else {
    trigger::function_29686027a52afd93(game_object.trigger);
  }

  level.var_93538358e814c907.list[game_object.name_hash] = undefined;
  function_a8aa190f6ace3789(game_object, #"hash_b9cd6b90f747164c", undefined, 0);
}

function activate(game_object) {
  if(game_object.activated) {
    return;
  }

  activate_trigger(game_object);
  game_object.activated = 1;
  function_14088ca905f052c3(game_object, #"hash_18df75cc57a54d20");
  function_a8aa190f6ace3789(game_object, #"hash_92c01688276809dc", undefined, 0);
}

function deactivate(game_object) {
  if(!game_object.activated) {
    return;
  }

  game_object notify(#"hash_1cce76267d4551f6");
  level notify(#"hash_1cce76267d4551f6", game_object.objective_key);
  game_object.var_7c1063f52ddc7189 = 1;
  function_ba8a38943c2a3b1f(game_object);

  if(isDefined(game_object.var_5e1116b38518519b)) {
    foreach(var_5e1116b38518519b in game_object.var_5e1116b38518519b) {
      foreach(player in var_5e1116b38518519b) {
        function_bb00dd80a5b5365c(game_object, player, 1);
      }
    }
  }

  game_object.activated = undefined;
  function_14088ca905f052c3(game_object, #"hash_53fdc082a3c4a3");
  function_a8aa190f6ace3789(game_object, #"hash_89cf712b23a4d7b5", undefined, 0);
}

function activate_trigger(game_object) {
  if(game_object.var_7301aa88d8833299) {
    trigger_group::enable(game_object.trigger_group);
    return;
  }

  game_object.trigger utility::trigger_on();
}

function function_ba8a38943c2a3b1f(game_object) {
  if(game_object.var_7301aa88d8833299) {
    trigger_group::disable(game_object.trigger_group);
    return;
  }

  game_object.trigger utility::trigger_off();
}

function function_4c118923f00e41e6(game_object, origin) {
  trigger_origin = function_7301aa88d8833299(game_object) ? game_object.trigger_group.origin : game_object.trigger.origin;
  function_8bd402a9663e9177(game_object, origin + trigger_origin - game_object.origin);

  if(isDefined(game_object.var_daaa29ac3e7ee276)) {
    function_d31ff650f04e754b(game_object, origin + game_object.var_daaa29ac3e7ee276.origin - game_object.origin);
  }

  game_object.origin = origin;
  function_a8aa190f6ace3789(game_object, #"hash_448cb8c640d827ef", {
    #origin: origin
  }, 0);
}

function function_37f390027536269c(game_object, var_311b32ae6897dc37) {
  trigger_origin = function_7301aa88d8833299(game_object) ? game_object.trigger_group.origin : game_object.trigger.origin;
  var_31ce0e5f4372e7b8 = rotatevectorinverted(trigger_origin - game_object.origin, game_object.angles);
  function_8bd402a9663e9177(game_object, game_object.origin + rotatevector(var_31ce0e5f4372e7b8, var_311b32ae6897dc37));
  var_58c34cd4cb486d6b = function_7301aa88d8833299(game_object) ? game_object.trigger_group.angles : game_object.trigger.angles;
  var_53f9b12fa8ce1fd2 = combineanglesinverted(game_object.angles, var_58c34cd4cb486d6b);
  function_49a353eeaf9354f9(game_object, combineangles(var_311b32ae6897dc37, var_53f9b12fa8ce1fd2));

  if(isDefined(game_object.var_daaa29ac3e7ee276)) {
    var_31ce0e5f4372e7b8 = rotatevectorinverted(game_object.var_daaa29ac3e7ee276.origin - game_object.origin, game_object.angles);
    function_d31ff650f04e754b(game_object, game_object.origin + rotatevector(var_31ce0e5f4372e7b8, var_311b32ae6897dc37));
    var_53f9b12fa8ce1fd2 = combineanglesinverted(game_object.angles, game_object.var_daaa29ac3e7ee276.angles);
    function_11fdc1eec18521c5(game_object, combineangles(var_311b32ae6897dc37, var_53f9b12fa8ce1fd2));
  }

  game_object.angles = var_311b32ae6897dc37;
  function_a8aa190f6ace3789(game_object, #"hash_ff7296e8b6b20aa5", {
    #angles: var_311b32ae6897dc37
  }, 0);
}

function function_8bd402a9663e9177(game_object, origin) {
  if(game_object.var_7301aa88d8833299) {
    trigger_group::function_4c118923f00e41e6(game_object.trigger_group, origin);
  } else {
    game_object.trigger.origin = origin;
  }

  function_a8aa190f6ace3789(game_object, #"hash_b87fa092b5f61da2", {
    #origin: origin
  }, 0);
}

function function_49a353eeaf9354f9(game_object, var_311b32ae6897dc37) {
  if(game_object.var_7301aa88d8833299) {
    trigger_group::function_37f390027536269c(game_object.trigger_group, var_311b32ae6897dc37);
  } else {
    game_object.trigger.angles = var_311b32ae6897dc37;
  }

  function_a8aa190f6ace3789(game_object, #"hash_bdeed53855d336bc", {
    #angles: var_311b32ae6897dc37
  }, 0);
}

function function_d31ff650f04e754b(game_object, origin) {
  if(!isDefined(game_object.var_daaa29ac3e7ee276)) {
    logstring("[GAME OBJECT] " + "No use prompt entity exists for game object" + " { name_hash: " + game_object.name_hash + " }");
    return;
  }

  game_object.var_daaa29ac3e7ee276.origin = origin;
  function_a8aa190f6ace3789(game_object, #"hash_25b47db5f4801aca", {
    #origin: origin
  }, 0);
}

function function_11fdc1eec18521c5(game_object, var_311b32ae6897dc37) {
  if(!isDefined(game_object.var_daaa29ac3e7ee276)) {
    logstring("[GAME OBJECT] " + "No use prompt entity exists for game object" + " { name_hash: " + game_object.name_hash + " }");
    return;
  }

  game_object.var_daaa29ac3e7ee276.angles = var_311b32ae6897dc37;
  function_a8aa190f6ace3789(game_object, #"hash_1d1902218ebcf9a4", {
    #angles: var_311b32ae6897dc37
  }, 0);
}

function is_activated(game_object) {
  return istrue(game_object.activated);
}

function function_4ef76e3b34a88a08(game_object) {
  return game_object.type_hash;
}

function function_48809435535d9dec(game_object) {
  return game_object.instance_id;
}

function function_ec6a6f9ce27e00d6(game_object) {
  return game_object.objective_key;
}

function function_66b85bbb5fcd2fb1(game_object) {
  return game_object.trigger;
}

function function_a4c8272a40b896dd(game_object) {
  return game_object.trigger_group;
}

function get_origin(game_object) {
  return game_object.origin;
}

function function_63e25df7cfbb206f(game_object) {
  return game_object.angles;
}

function function_10569d34241784a0(game_object) {
  return game_object.objective_icon_offset;
}

function function_273d5ec7dd391ec7(game_object) {
  return game_object.var_c68e9f43ed9cc918;
}

function function_2052dd40d382a114(game_object) {
  return game_object.var_c68e9f43ed9cc918 == #"hash_a1360b18943e920" ? "all" : game_object.var_c68e9f43ed9cc918 == #"hash_7118f9343873352b" ? game_utility_mp::function_6b1e94809b3989c8(game_object.instance_id) : game_object.var_c68e9f43ed9cc918 == #"hash_ce911e3bbe99421f" ? game_utility_mp::function_d403f266405b49dc(game_object.instance_id) : game_object.var_c68e9f43ed9cc918 == #"hash_bb332da19f9944df" ? "none" : undefined;
}

function function_e858bc2478d0444(game_object) {
  var_6d80c124ced63cd5 = function_14088ca905f052c3(game_object, #"hash_9ac4aa0c62e211d1");
  return var_6d80c124ced63cd5 ?? game_object.var_6d80c124ced63cd5;
}

function function_558c4b429ff652e4(game_object) {
  return game_object.var_a06b7c8aebbbff2d.progress ?? undefined;
}

function function_7ed0697b0eea44f8(game_object) {
  return game_object.var_a06b7c8aebbbff2d.progress > 0;
}

function function_8a27a916a385b65c(game_object, entity) {
  if(game_object.var_7301aa88d8833299) {
    return trigger_group::is_touching(game_object.trigger_group, entity);
  }

  return entity istouching(game_object.trigger);
}

function function_61563e90d683f4ee(game_object, point) {
  if(game_object.var_7301aa88d8833299) {
    return trigger_group::function_6bc607e6928aa098(game_object.trigger_group, point);
  }

  return ispointinvolume(point, game_object.trigger);
}

function function_7301aa88d8833299(game_object) {
  return istrue(game_object.var_7301aa88d8833299);
}

function function_889b1ef3d023e24c(game_object) {
  return isDefined(game_object.var_5e1116b38518519b);
}

function function_5e4346091ac030c0(game_object, player) {
  if(!flags::gameflag("prematch_done")) {
    return 0;
  }

  if(!isPlayer(player)) {
    return 0;
  }

  if(!game_object.var_45125cc488d8766a && !player::isreallyalive(player)) {
    return 0;
  }

  if(!game_object.var_c1b628bc3c716398 && player.disconnecting) {
    return 0;
  }

  if(game_object.var_c68e9f43ed9cc918 == #"hash_7118f9343873352b" && !game_utility_mp::function_32934fa4d14cb6bc(player.team)) {
    return 0;
  } else if(game_object.var_c68e9f43ed9cc918 == #"hash_ce911e3bbe99421f" && !game_utility_mp::function_a872fb59987d1e0(player.team)) {
    return 0;
  } else if(game_object.var_c68e9f43ed9cc918 == #"hash_bb332da19f9944df") {
    return 0;
  }

  if(!game_object callback::response(2, #"hash_dff7cb7b68f75deb", {
      #player: player, #game_object: game_object
    })) {
    return 0;
  }

  return function_14088ca905f052c3(game_object, #"hash_b9c66d4b9cc93bfb", player);
}

function function_6057f2c78ba2b3a2(game_object, player) {
  return isDefined(player.var_731e60cf67806edb[game_object.objective_key]);
}

function function_8ca4dd777670917b(player) {
  return player.var_731e60cf67806edb.size > 0 || isDefined(player.carry_object);
}

function function_b9ac5f2d0410c31c(game_object) {
  return game_object.var_5e1116b38518519b ?? [];
}

function function_de2f4638a165d21c(game_object, var_c68e9f43ed9cc918) {
  if(!istrue(isDefined(var_c68e9f43ed9cc918 == #"hash_a1360b18943e920" ? "all" : var_c68e9f43ed9cc918 == #"hash_7118f9343873352b" ? game_utility_mp::function_6b1e94809b3989c8(game_object.instance_id) : var_c68e9f43ed9cc918 == #"hash_ce911e3bbe99421f" ? game_utility_mp::function_d403f266405b49dc(game_object.instance_id) : var_c68e9f43ed9cc918 == #"hash_bb332da19f9944df" ? "none" : undefined))) {
    assertmsg("<dev string:x24>" + "<dev string:x129>" + var_c68e9f43ed9cc918 + "<dev string:x72>" + "<dev string:x14d>" + game_object.name_hash + "<dev string:x15c>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "Invalid game object use team hash '" + var_c68e9f43ed9cc918 + "'" + " { name_hash: " + game_object.name_hash + " }");
  }

  return game_object.var_5e1116b38518519b[var_c68e9f43ed9cc918] ?? [];
}

function function_c3218a3e4808e36c(game_object) {
  var_c135d887fc902fad = function_de2f4638a165d21c(game_object, #"hash_7118f9343873352b");
  var_a081fbeff5bb2091 = function_de2f4638a165d21c(game_object, #"hash_ce911e3bbe99421f");
  return arraycombine(var_c135d887fc902fad, var_a081fbeff5bb2091);
}

function function_15afd79eb673a2ed(game_object, var_45125cc488d8766a, var_c1b628bc3c716398) {
  game_object.var_45125cc488d8766a = var_45125cc488d8766a ? var_45125cc488d8766a : undefined;
  game_object.var_c1b628bc3c716398 = var_c1b628bc3c716398 ? var_c1b628bc3c716398 : undefined;
}

function function_a8aa190f6ace3789(game_object, event, params, instant) {
  if(!istrue(event == #"hash_be764a9e97b1cfc3" || event == #"hash_b9cd6b90f747164c" || event == #"hash_92c01688276809dc" || event == #"hash_89cf712b23a4d7b5" || event == #"hash_448cb8c640d827ef" || event == #"hash_ff7296e8b6b20aa5" || event == #"hash_b87fa092b5f61da2" || event == #"hash_bdeed53855d336bc" || event == #"hash_25b47db5f4801aca" || event == #"hash_1d1902218ebcf9a4" || event == #"hash_358d33b2497e2ce3" || event == #"hash_5d939c5f097361e9" || event == #"hash_3c955b1e6fcd76eb" || event == #"hash_45277be78cb54c51" || event == #"hash_47fedf1df6eafa30" || event == #"hash_a1e02ee2cc2ad28e" || event == #"hash_3aba7df6443df11d" || event == #"hash_2e3e0663aecb6f19" || event == #"hash_29eede2365f9349a" || event == #"hash_33ab895f04e4eec9" || event == #"hash_ae8f0f5e3b866b53" || event == #"hash_bc5f191157450d6b" || event == #"hash_a836ce9ab43d9e2" || event == #"hash_2daf3ace91057e84" || event == #"hash_300ad54dcc9beab1" || event == #"hash_629949853fbabab8" || event == #"hash_e3206e8d5d3df1e3" || event == #"hash_a4277d17a7a228c9" || event == #"hash_249e26f937238db4" || event == #"hash_a21546ba725310a2" || event == #"hash_754b791c5072837b")) {
    assertmsg("<dev string:x24>" + "<dev string:x15f>" + event + "<dev string:x183>" + "<dev string:x14d>" + game_object.name_hash + "<dev string:x15c>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "Invalid game object callback type (" + event + ")" + " { name_hash: " + game_object.name_hash + " }");
  }

  if(!isDefined(params)) {
    params = {};
  }

  params.game_object = game_object;
  params.instance_id = game_object.instance_id;

  if(instant) {
    if(level.var_93538358e814c907.var_1f53ebaf8dbac17d) {
      logstring("[GAME OBJECT] " + "CALLBACK { event: " + event + ", instant: true }" + " { name_hash: " + game_object.name_hash + " }");
    }

    game_object callback::callback_sequence(event, params);
    return;
  }

  thread function_b560f068802a681e(game_object, event, params);
}

function function_579ac2f7e66ed64f(game_object, skip) {
  game_object.var_79297145632d962d.var_f78a6245a4ee23c3 = istrue(skip);
}

function private autoexec function_7ccdb82a7dde8fc() {
  if(isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    setdevdvarifuninitialized(@ "hash_e16c8525c6680130", 0, 0, 1);

    level.var_93538358e814c907 = {};
    level.var_93538358e814c907.var_1f53ebaf8dbac17d = getdvarint(@ "hash_3b2378f12047a78b", 0) == 0;
    system::register(#"gameobjects_common", #"trigger_group", &function_a53b566f98941da2, &function_7772abdca2d7c70b);
  }
}

function private function_a53b566f98941da2() {
  callback_sequence = [#"hash_6947ec89a1af6d69", #"hash_abf23dc6100798bc", #"hash_7fa900bfddf4cbf6"];
  callback::register_sequence(#"hash_be764a9e97b1cfc3", callback_sequence);
  callback::register_sequence(#"hash_b9cd6b90f747164c", callback_sequence);
  callback::register_sequence(#"hash_92c01688276809dc", callback_sequence);
  callback::register_sequence(#"hash_89cf712b23a4d7b5", callback_sequence);
  callback::register_sequence(#"hash_448cb8c640d827ef", callback_sequence);
  callback::register_sequence(#"hash_ff7296e8b6b20aa5", callback_sequence);
  callback::register_sequence(#"hash_b87fa092b5f61da2", callback_sequence);
  callback::register_sequence(#"hash_bdeed53855d336bc", callback_sequence);
  callback::register_sequence(#"hash_25b47db5f4801aca", callback_sequence);
  callback::register_sequence(#"hash_1d1902218ebcf9a4", callback_sequence);
  callback::register_sequence(#"hash_358d33b2497e2ce3", callback_sequence);
  callback::register_sequence(#"hash_5d939c5f097361e9", callback_sequence);
  callback::register_sequence(#"hash_3c955b1e6fcd76eb", callback_sequence);
  callback::register_sequence(#"hash_45277be78cb54c51", callback_sequence);
  callback::register_sequence(#"hash_47fedf1df6eafa30", callback_sequence);
  callback::register_sequence(#"hash_a1e02ee2cc2ad28e", callback_sequence);
  callback::register_sequence(#"hash_3aba7df6443df11d", callback_sequence);
  callback::register_sequence(#"hash_2e3e0663aecb6f19", callback_sequence);
  callback::register_sequence(#"hash_29eede2365f9349a", callback_sequence);
  callback::register_sequence(#"hash_33ab895f04e4eec9", callback_sequence);
  callback::register_sequence(#"hash_bc5f191157450d6b", callback_sequence);
  callback::register_sequence(#"hash_ae8f0f5e3b866b53", callback_sequence);
  callback::register_sequence(#"hash_a836ce9ab43d9e2", callback_sequence);
  callback::register_sequence(#"hash_2daf3ace91057e84", callback_sequence);
  callback::register_sequence(#"hash_300ad54dcc9beab1", callback_sequence);
  callback::register_sequence(#"hash_629949853fbabab8", callback_sequence);
  callback::register_sequence(#"hash_e3206e8d5d3df1e3", callback_sequence);
  callback::register_sequence(#"hash_a4277d17a7a228c9", callback_sequence);
  callback::register_sequence(#"hash_249e26f937238db4", callback_sequence);
  callback::register_sequence(#"hash_a21546ba725310a2", callback_sequence);
  callback::register_sequence(#"hash_754b791c5072837b", callback_sequence);
  callback::register_sequence(#"hash_4b88ae7136a85bfd", callback_sequence);
  callback::register_sequence(#"hash_e19a9f3d97f3e18f", callback_sequence);
  callback::register_sequence(#"hash_3a1fe5e4df493585", callback_sequence);
  level.var_93538358e814c907.var_cce4fabe8192a953 = &function_cce4fabe8192a953;
  utility::flag_set("gameobject_system_pre_init");
}

function private function_7772abdca2d7c70b() {
  join_team_aggregator::registeronplayerjointeamnospectatorcallback(&function_d8f595b657e0431a);
  disconnect_event_aggregator::registerondisconnecteventcallback(&function_91415420e8b1b2b0);

  if(isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    function_61f93c0b00fdfe54();
  }

  level.var_93538358e814c907.var_cce4fabe8192a953 = undefined;
  thread function_55ec07aa7be6f17a();
}

function private function_55ec07aa7be6f17a() {
  self notify(#"hash_437e876f2a856223");
  self endon(#"hash_437e876f2a856223");
  level endon(#"game_ended");

  if(utility::flag_exist("create_script_initialized")) {
    utility::flag_wait("create_script_initialized");
    var_88bcefdfa11ef8cc = function_7e96b6eabedc43c9();

    if(var_88bcefdfa11ef8cc.size > 0) {
      level.var_93538358e814c907.var_5f329cd264226f08 = 1;

      foreach(var_1d3cc8802c46b60a in var_88bcefdfa11ef8cc) {
        function_31183ac8c02f4240(var_1d3cc8802c46b60a);
      }

      foreach(entity in getEntArray()) {
        if(isDefined(entity.script_gameobjectname) && !entity.var_68b13df70633c228) {
          entity delete();
        }
      }
    }
  }

  level.var_93538358e814c907.var_a929f69e5aaaa308 = undefined;
  waitframe();
  utility::flag_set("gameobject_system_post_init");
  waitframe();
  utility::flag_set("cs_gameobjects_constructed");
}

function private function_7e96b6eabedc43c9() {
  var_67809ca0d80838af = [];

  if(!isDefined(level.var_93538358e814c907.var_a929f69e5aaaa308)) {
    return var_67809ca0d80838af;
  }

  foreach(var_1d3cc8802c46b60a in utility::getStructArray("gameobject")) {
    if(var_1d3cc8802c46b60a.gametype != level.gametypebundle.namekey) {
      continue;
    }

    var_7bea9a738a65e821 = getxhash(var_1d3cc8802c46b60a.var_6c15d8da61d9688);

    if(!isDefined(level.var_93538358e814c907.var_a929f69e5aaaa308[var_7bea9a738a65e821])) {
      continue;
    }

    if(level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) {
      foreach(instance_id, var_96128c1bc530ed4b in namespace_21da256f336c698f::function_332ac4c4192d950a()) {
        if(var_1d3cc8802c46b60a.script_noteworthy == namespace_6c750c29e7368686::function_60f529ee14660726(var_96128c1bc530ed4b)) {
          if(!isDefined(var_67809ca0d80838af[var_7bea9a738a65e821])) {
            var_67809ca0d80838af[var_7bea9a738a65e821] = [];
          }

          if(!isDefined(var_67809ca0d80838af[var_7bea9a738a65e821][instance_id])) {
            var_67809ca0d80838af[var_7bea9a738a65e821][instance_id] = [];
          }

          var_67809ca0d80838af[var_7bea9a738a65e821][instance_id][var_67809ca0d80838af[var_7bea9a738a65e821][instance_id].size] = var_1d3cc8802c46b60a;
          break;
        }
      }
    } else if(namespace_6c750c29e7368686::is_enabled()) {
      var_8bd4e6130da271c5 = hashcat(#"multi_arena_map_", var_1d3cc8802c46b60a.instance_id);

      if(var_8bd4e6130da271c5 != namespace_6c750c29e7368686::function_60f529ee14660726()) {
        continue;
      }
    }

    if(!isDefined(var_67809ca0d80838af[var_7bea9a738a65e821])) {
      var_67809ca0d80838af[var_7bea9a738a65e821] = [];
    }

    var_67809ca0d80838af[var_7bea9a738a65e821][var_67809ca0d80838af[var_7bea9a738a65e821].size] = var_1d3cc8802c46b60a;
  }

  if(var_67809ca0d80838af.size == 0) {
    return var_67809ca0d80838af;
  }

  var_89c31eb6d606c334 = [];

  foreach(var_7bea9a738a65e821, var_c86dac2bd3e66ec4 in level.var_93538358e814c907.var_a929f69e5aaaa308) {
    var_88bcefdfa11ef8cc = var_67809ca0d80838af[var_7bea9a738a65e821];

    if(level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) {
      foreach(var_a0f937b0f17ba132 in var_88bcefdfa11ef8cc) {
        if(isDefined(var_c86dac2bd3e66ec4.var_5dfc2bbf7f69f6f0)) {
          var_a0f937b0f17ba132 = [[var_c86dac2bd3e66ec4.var_5dfc2bbf7f69f6f0]](var_a0f937b0f17ba132);
        }

        var_89c31eb6d606c334 = arraycombine(var_89c31eb6d606c334, var_a0f937b0f17ba132);
      }

      continue;
    }

    if(isDefined(var_c86dac2bd3e66ec4.var_5dfc2bbf7f69f6f0)) {
      var_88bcefdfa11ef8cc = [[var_c86dac2bd3e66ec4.var_5dfc2bbf7f69f6f0]](var_88bcefdfa11ef8cc);
    }

    var_89c31eb6d606c334 = arraycombine(var_89c31eb6d606c334, var_88bcefdfa11ef8cc);
  }

  return var_89c31eb6d606c334;
}

function private function_31183ac8c02f4240(var_1d3cc8802c46b60a) {
  if(!isDefined(var_1d3cc8802c46b60a.target)) {
    if(!istrue(0)) {
      assertmsg("<dev string:x24>" + "<dev string:x185>");
      logstring("[GAME OBJECT] " + "ASSERT: " + "Expects a defined 'target' KVP on the game object struct which corresponds to the trigger");
    }

    return;
  }

  if(isDefined(var_1d3cc8802c46b60a.trigger_override)) {
    var_c08d716432d4f960 = getentarrayinradius(var_1d3cc8802c46b60a.trigger_override, #targetname, var_1d3cc8802c46b60a.origin, 64);

    if(var_c08d716432d4f960.size > 0) {
      trigger = var_c08d716432d4f960[0];
      trigger.var_68b13df70633c228 = 1;
    }
  } else {
    trigger = utility::function_10d135e2ebebca29(var_1d3cc8802c46b60a.target, "targetname", var_1d3cc8802c46b60a.origin, 64);
    trigger.var_68b13df70633c228 = 1;
  }

  if(!isDefined(trigger)) {
    trigger_group = trigger_group::get(var_1d3cc8802c46b60a.trigger_override);
  }

  if(!isDefined(trigger) && !isDefined(trigger_group)) {
    if(!istrue(0)) {
      assertmsg("<dev string:x24>" + "<dev string:x1df>" + var_1d3cc8802c46b60a.target);
      logstring("[GAME OBJECT] " + "ASSERT: " + "Failed to find a trigger corresponding to the 'targetname' " + var_1d3cc8802c46b60a.target);
    }

    return;
  }

  var_c86dac2bd3e66ec4 = structcopy(level.var_93538358e814c907.var_a929f69e5aaaa308[getxhash(var_1d3cc8802c46b60a.var_6c15d8da61d9688)], 1);
  var_24290c36e2cab388 = var_c86dac2bd3e66ec4.var_24290c36e2cab388;
  var_abb7aac0e7708b72 = var_c86dac2bd3e66ec4.var_abb7aac0e7708b72;
  additional_params = var_c86dac2bd3e66ec4.additional_params;
  var_24290c36e2cab388.origin = var_1d3cc8802c46b60a.origin;
  var_24290c36e2cab388.angles = var_1d3cc8802c46b60a.angles;
  var_24290c36e2cab388.script_label = var_1d3cc8802c46b60a.script_label;
  var_24290c36e2cab388.script_noteworthy = var_1d3cc8802c46b60a.script_noteworthy;
  var_24290c36e2cab388.chevrons = var_1d3cc8802c46b60a.chevrons;
  var_24290c36e2cab388.instance_id = var_1d3cc8802c46b60a.instance_id;
  var_24290c36e2cab388.objective_icon_offset = var_1d3cc8802c46b60a.objective_icon_offset ?? (0, 0, 0);
  var_24290c36e2cab388.var_d7c90dc73c1dcba8 = var_1d3cc8802c46b60a.var_d7c90dc73c1dcba8 ?? (0, 0, 0);

  if(isstring(var_24290c36e2cab388.objective_icon_offset)) {
    tokens = strtok(var_24290c36e2cab388.objective_icon_offset, " ");
    var_24290c36e2cab388.objective_icon_offset = (float(tokens[0]), float(tokens[1]), float(tokens[2]));
  }

  if(isstring(var_24290c36e2cab388.var_d7c90dc73c1dcba8)) {
    tokens = strtok(var_24290c36e2cab388.var_d7c90dc73c1dcba8, " ");
    var_24290c36e2cab388.var_d7c90dc73c1dcba8 = (float(tokens[0]), float(tokens[1]), float(tokens[2]));
  }

  thread function_7a82b341701b1c88(var_1d3cc8802c46b60a.var_6c15d8da61d9688, var_24290c36e2cab388, trigger ?? trigger_group, var_abb7aac0e7708b72, flat_args(additional_params.vararg, additional_params.varargcount));
}

function private function_7a82b341701b1c88(var_6c15d8da61d9688, var_24290c36e2cab388, var_1c1e374433af698d, var_abb7aac0e7708b72, ...) {
  level endon(#"game_ended");
  utility::flag_wait("gameobject_system_post_init");
  var_112235d348552d0 = game_utility_mp::function_4b7180ed8c2e9742(#"hash_14bb716c4b77c45a");

  foreach(entry in var_112235d348552d0.list) {
    var_5b0840c67bd03e9e = entry.variant_object;

    if(var_5b0840c67bd03e9e.var_80258cc5fb500cc8 == var_6c15d8da61d9688) {
      var_24290c36e2cab388.var_5b0840c67bd03e9e = var_5b0840c67bd03e9e;

      if(!isDefined(var_24290c36e2cab388.origin)) {
        var_24290c36e2cab388.origin = var_1c1e374433af698d.origin;
      }

      if(!isDefined(var_24290c36e2cab388.angles)) {
        var_24290c36e2cab388.angles = var_1c1e374433af698d.angles;
      }

      if(!isDefined(var_24290c36e2cab388.script_label)) {
        var_24290c36e2cab388.script_label = var_1c1e374433af698d.script_label;
      }

      if(!isDefined(var_24290c36e2cab388.script_noteworthy)) {
        var_24290c36e2cab388.script_noteworthy = var_1c1e374433af698d.script_noteworthy;
      }

      profilestart();
      function_34df2614cca949a8(var_24290c36e2cab388, var_1c1e374433af698d, var_abb7aac0e7708b72, flat_args(vararg, varargcount));
      profilestop();
      return;
    }
  }

  if(!istrue(0)) {
    assertmsg("<dev string:x24>" + "<dev string:x21b>" + var_6c15d8da61d9688);
    logstring("[GAME OBJECT] " + "ASSERT: " + "Failed to construct game object " + var_6c15d8da61d9688);
  }
}

function private function_34df2614cca949a8(var_24290c36e2cab388, var_1c1e374433af698d, var_abb7aac0e7708b72, ...) {
  var_6c15d8da61d9688 = var_24290c36e2cab388.var_5b0840c67bd03e9e.var_80258cc5fb500cc8;

  if(isDefined(var_24290c36e2cab388.script_label)) {
    var_6c15d8da61d9688 += ":" + string(var_24290c36e2cab388.script_label);
  }

  if(level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) {
    foreach(instance_id, var_96128c1bc530ed4b in namespace_21da256f336c698f::function_332ac4c4192d950a()) {
      if(var_24290c36e2cab388.script_noteworthy == namespace_6c750c29e7368686::function_60f529ee14660726(var_96128c1bc530ed4b)) {
        var_24290c36e2cab388.instance_id = instance_id;
        var_6c15d8da61d9688 += ":" + string(instance_id);
        break;
      }
    }
  }

  var_7bea9a738a65e821 = getxhash(var_6c15d8da61d9688);

  if(!istrue(!isDefined(level.var_93538358e814c907.list[var_7bea9a738a65e821]))) {
    assertmsg("<dev string:x24>" + "<dev string:x23c>" + var_6c15d8da61d9688 + "<dev string:x249>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "Game object " + var_6c15d8da61d9688 + " has already been constructed");
  }

  if(!trigger_group::function_1535dbac7898bb9(var_1c1e374433af698d) && getdvarint(@ "hash_5f02fc18fbd1f61f", 0) != 0) {
    trigger_origin = utility::drop_to_ground(var_24290c36e2cab388.origin, 32, -1024);
    trigger_1 = spawn("noent_volume_trigger_rotatable_radius", trigger_origin + (32, 32, 0), 0, 64, 64);
    trigger_1.radius = 64;
    trigger_1.height = 64;
    trigger_1.targetname = var_1c1e374433af698d.targetname;
    trigger_2 = spawn("noent_volume_trigger_rotatable_radius", trigger_origin + (32, 0, 0), 0, 64, 64);
    trigger_2.radius = 64;
    trigger_2.height = 64;
    trigger_2.targetname = var_1c1e374433af698d.targetname;
    trigger_3 = spawn("noent_volume_trigger_rotatable_radius", trigger_origin + (0, 32, 0), 0, 64, 64);
    trigger_3.radius = 64;
    trigger_3.height = 64;
    trigger_3.targetname = var_1c1e374433af698d.targetname;
    var_1c1e374433af698d = trigger_group::create(var_7bea9a738a65e821, [trigger_1, trigger_2, trigger_3], var_1c1e374433af698d.origin, var_1c1e374433af698d.angles);
    var_1c1e374433af698d.script_label = var_24290c36e2cab388.script_label;
    var_1c1e374433af698d.script_noteworthy = var_24290c36e2cab388.script_noteworthy;
  }

  game_object = {};

  switch (var_24290c36e2cab388.var_5b0840c67bd03e9e.type) {
    case 0:
      game_object.type_hash = #"hash_3df288ea01f0cacf";
      break;
    case 1:
      game_object.type_hash = #"hash_2095ec3bdbd63649";
      break;
    case 2:
      game_object.type_hash = #"hash_eb89b7d1b92d26dd";
      break;
  }

  if(trigger_group::function_1535dbac7898bb9(var_1c1e374433af698d)) {
    game_object.var_7301aa88d8833299 = 1;
    game_object.trigger_group = var_1c1e374433af698d;
    trigger_group::disable(var_1c1e374433af698d);
  } else {
    game_object.trigger = var_1c1e374433af698d;
    var_1c1e374433af698d utility::trigger_off();
  }

  game_object.name_hash = var_7bea9a738a65e821;
  game_object.instance_id = var_24290c36e2cab388.instance_id;
  game_object.origin = var_24290c36e2cab388.origin;
  game_object.angles = var_24290c36e2cab388.angles;
  game_object.objective_key = var_24290c36e2cab388.script_label ?? var_6c15d8da61d9688;
  game_object.objective_icon_offset = var_24290c36e2cab388.objective_icon_offset;
  game_object.var_c68e9f43ed9cc918 = var_24290c36e2cab388.var_c68e9f43ed9cc918;
  game_object.var_6d80c124ced63cd5 = float(var_24290c36e2cab388.var_6d80c124ced63cd5);
  game_object.chevrons = var_24290c36e2cab388.chevrons ?? var_24290c36e2cab388.var_5b0840c67bd03e9e.var_7eea6a4d192284b4;
  game_object.var_5bf611fcc144cce6 = var_24290c36e2cab388.var_5b0840c67bd03e9e.var_2423e3de6556dd9b;

  if(!istrue(isDefined(var_24290c36e2cab388.var_c68e9f43ed9cc918 == #"hash_a1360b18943e920" ? "all" : var_24290c36e2cab388.var_c68e9f43ed9cc918 == #"hash_7118f9343873352b" ? game_utility_mp::function_6b1e94809b3989c8(game_object.instance_id) : var_24290c36e2cab388.var_c68e9f43ed9cc918 == #"hash_ce911e3bbe99421f" ? game_utility_mp::function_d403f266405b49dc(game_object.instance_id) : var_24290c36e2cab388.var_c68e9f43ed9cc918 == #"hash_bb332da19f9944df" ? "none" : undefined))) {
    assertmsg("<dev string:x24>" + "<dev string:x129>" + var_24290c36e2cab388.var_c68e9f43ed9cc918 + "<dev string:x72>" + "<dev string:x14d>" + game_object.name_hash + "<dev string:x15c>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "Invalid game object use team hash '" + var_24290c36e2cab388.var_c68e9f43ed9cc918 + "'" + " { name_hash: " + game_object.name_hash + " }");
  }

  if(!isDefined(level.var_93538358e814c907.list)) {
    level.var_93538358e814c907.list = [];
  }

  level.var_93538358e814c907.list[var_7bea9a738a65e821] = game_object;
  function_14088ca905f052c3(game_object, #"hash_aa89afe9cb4cc4a2", var_24290c36e2cab388);

  if(isDefined(game_object.var_a4866baf1da45542)) {
    game_object.var_daaa29ac3e7ee276 = spawn("script_origin", game_object.origin + var_24290c36e2cab388.var_d7c90dc73c1dcba8);
    game_object.var_daaa29ac3e7ee276 hide();

    foreach(player in level.players) {
      thread __interact_trigger_toggle_player_usability_thread__(game_object, player);
    }

    game_object thread function_9253ca80216fc1a4(game_object);
  } else if(game_object.var_7301aa88d8833299) {
    var_333384ff46564ab3 = getdvarint(@ "hash_b2edb988a224856c", 1) == 1;

    if(game_object.var_7301aa88d8833299) {
      trigger_group::function_b130b2b8d424652d(game_object.trigger_group, &function_fa225fd7cc22e305, &function_f8b4251137bf9d21, game_object, var_333384ff46564ab3);
    } else {
      trigger::makeenterexittrigger(game_object.trigger, &function_fa225fd7cc22e305, &function_f8b4251137bf9d21, game_object, var_333384ff46564ab3);
    }
  }

  game_object thread function_24e227a70d543f38(game_object, var_6c15d8da61d9688);

  function_14088ca905f052c3(game_object, #"hash_bff43ef3bcefe7fd", var_24290c36e2cab388);
  function_a8aa190f6ace3789(game_object, #"hash_be764a9e97b1cfc3", undefined, 0);
  [[var_abb7aac0e7708b72]](game_object, flat_args(vararg, varargcount));
}

function private function_cce4fabe8192a953(type_hash, var_abce42bc6a519a4e, var_60b1d215698f5667, ...) {
  if(!istrue(!utility::flag("gameobject_system_post_init"))) {
    assertmsg("<dev string:x24>" + "<dev string:x267>" + "<dev string:x2ad>" + "<dev string:x2c9>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "Game object internal function pointer must be registered before the '" + "gameobject_system_post_init" + "' flag is set");
  }

  if(!istrue(type_hash == #"hash_3df288ea01f0cacf" || type_hash == #"hash_2095ec3bdbd63649" || type_hash == #"hash_eb89b7d1b92d26dd")) {
    assertmsg("<dev string:x24>" + "<dev string:x2d7>" + type_hash + "<dev string:x72>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "Invalid game object type hash '" + type_hash + "'");
  }

  if(!istrue(var_abce42bc6a519a4e == #"hash_aa89afe9cb4cc4a2" || var_abce42bc6a519a4e == #"hash_bff43ef3bcefe7fd" || var_abce42bc6a519a4e == #"hash_18df75cc57a54d20" || var_abce42bc6a519a4e == #"hash_53fdc082a3c4a3" || var_abce42bc6a519a4e == #"hash_9ac4aa0c62e211d1" || var_abce42bc6a519a4e == #"hash_b9c66d4b9cc93bfb" || var_abce42bc6a519a4e == #"hash_42277c66f5bf6cbe" || var_abce42bc6a519a4e == #"hash_3f6e412bf6d9eee0" || var_abce42bc6a519a4e == #"hash_2ab47527155f279d" || var_abce42bc6a519a4e == #"hash_d7b0f53e6809c433" || var_abce42bc6a519a4e == #"hash_27094dd06893389b" || var_abce42bc6a519a4e == #"hash_8fb85d546a6d8844")) {
    assertmsg("<dev string:x24>" + "<dev string:x2f7>" + var_abce42bc6a519a4e + "<dev string:x72>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "Invalid game object internal function pointer hash '" + var_abce42bc6a519a4e + "'");
  }

  if(!istrue(!isDefined(level.var_93538358e814c907.var_820db61e65599dce[type_hash][var_abce42bc6a519a4e]))) {
    assertmsg("<dev string:x24>" + "<dev string:x32c>" + var_abce42bc6a519a4e + "<dev string:x72>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "A function pointer has already been registered for internal game object function pointer hash '" + var_abce42bc6a519a4e + "'");
  }

  var_acd56077a46a701f = {};
  var_acd56077a46a701f.var_60b1d215698f5667 = var_60b1d215698f5667;
  var_acd56077a46a701f.additional_params = {
    #varargcount: varargcount, #vararg: vararg
  };

  if(!isDefined(level.var_93538358e814c907.var_820db61e65599dce)) {
    level.var_93538358e814c907.var_820db61e65599dce = [];
  }

  if(!isDefined(level.var_93538358e814c907.var_820db61e65599dce[type_hash])) {
    level.var_93538358e814c907.var_820db61e65599dce[type_hash] = [];
  }

  if(!isDefined(level.var_93538358e814c907.var_820db61e65599dce[type_hash][var_abce42bc6a519a4e])) {
    level.var_93538358e814c907.var_820db61e65599dce[type_hash][var_abce42bc6a519a4e] = var_acd56077a46a701f;
  }
}

function private function_14088ca905f052c3(game_object, var_abce42bc6a519a4e, ...) {
  if(!istrue(var_abce42bc6a519a4e == #"hash_aa89afe9cb4cc4a2" || var_abce42bc6a519a4e == #"hash_bff43ef3bcefe7fd" || var_abce42bc6a519a4e == #"hash_18df75cc57a54d20" || var_abce42bc6a519a4e == #"hash_53fdc082a3c4a3" || var_abce42bc6a519a4e == #"hash_9ac4aa0c62e211d1" || var_abce42bc6a519a4e == #"hash_b9c66d4b9cc93bfb" || var_abce42bc6a519a4e == #"hash_42277c66f5bf6cbe" || var_abce42bc6a519a4e == #"hash_3f6e412bf6d9eee0" || var_abce42bc6a519a4e == #"hash_2ab47527155f279d" || var_abce42bc6a519a4e == #"hash_d7b0f53e6809c433" || var_abce42bc6a519a4e == #"hash_27094dd06893389b" || var_abce42bc6a519a4e == #"hash_8fb85d546a6d8844")) {
    assertmsg("<dev string:x24>" + "<dev string:x38c>" + var_abce42bc6a519a4e + "<dev string:x183>" + "<dev string:x14d>" + game_object.name_hash + "<dev string:x15c>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "Invalid game object internal function pointer hash (" + var_abce42bc6a519a4e + ")" + " { name_hash: " + game_object.name_hash + " }");
  }

  result = undefined;
  var_f0430f1cf9e9bff6 = level.var_93538358e814c907.var_820db61e65599dce[game_object.type_hash];

  if(isDefined(var_f0430f1cf9e9bff6)) {
    var_acd56077a46a701f = var_f0430f1cf9e9bff6[var_abce42bc6a519a4e];

    if(isDefined(var_acd56077a46a701f)) {
      var_60b1d215698f5667 = var_acd56077a46a701f.var_60b1d215698f5667;
      additional_params = var_acd56077a46a701f.additional_params;
      result = [[var_60b1d215698f5667]](game_object, flat_args(additional_params.vararg, additional_params.varargcount), flat_args(vararg, varargcount));
    }
  }

  if(var_abce42bc6a519a4e == #"hash_9ac4aa0c62e211d1") {
    return (isnumber(result) ? int(result) : undefined);
  }

  return result;
}

function private function_b560f068802a681e(game_object, event, params) {
  if(game_object.var_815d6837a699b29) {
    game_object waittill(#"hash_cbc24607437b9c12");
  }

  if(!isDefined(game_object.var_ea03c5db70ec561d)) {
    game_object.var_ea03c5db70ec561d = [];
  }

  game_object.var_ea03c5db70ec561d[game_object.var_ea03c5db70ec561d.size] = {
    #params: params, #event: event
  };
  game_object notify(#"hash_b2644b94a48acb47");
  level endon(#"game_ended");
  game_object endon(#"hash_b2644b94a48acb47");
  waittillframeend();
  game_object thread function_cfc80613bb8e321c(game_object);
}

function private function_cfc80613bb8e321c(game_object) {
  self notify(#"hash_94b9be2af3372769");
  self endon(#"hash_94b9be2af3372769");
  level endon(#"game_ended");
  game_object.var_815d6837a699b29 = 1;

  foreach(callback in game_object.var_ea03c5db70ec561d) {
    if(level.var_93538358e814c907.var_1f53ebaf8dbac17d) {
      logstring("[GAME OBJECT] " + "CALLBACK { event: " + callback.event + ", instant: false }" + " { name_hash: " + game_object.name_hash + " }");
    }

    game_object callback::callback_sequence(callback.event, callback.params);
  }

  game_object.var_ea03c5db70ec561d = undefined;
  game_object.var_815d6837a699b29 = undefined;
  game_object notify(#"hash_cbc24607437b9c12");
}

function private function_9253ca80216fc1a4(game_object) {
  self notify(#"hash_e1bdd027f3605a2a");
  self endon(#"hash_e1bdd027f3605a2a");
  level endon(#"game_ended");
  waittillframeend();
  game_object.var_daaa29ac3e7ee276 makeusable();
  game_object.var_daaa29ac3e7ee276 setusepriority(-4);
  game_object.var_daaa29ac3e7ee276 setuseholdduration("duration_none");

  if(game_object.var_a4866baf1da45542.var_21e894778072020f) {
    game_object.var_daaa29ac3e7ee276 setCursorHint("HINT_BUTTON");
  } else {
    game_object.var_daaa29ac3e7ee276 setCursorHint("HINT_NOICON");
  }

  if(game_object.var_a4866baf1da45542.var_9d50a9cdc2744d7b) {
    game_object.var_daaa29ac3e7ee276 sethintonobstruction("show");
  } else {
    game_object.var_daaa29ac3e7ee276 sethintonobstruction("hide");
  }

  if(isDefined(game_object.var_a4866baf1da45542.hinticon) && game_object.var_a4866baf1da45542.hinticon != "") {
    game_object.var_daaa29ac3e7ee276 sethinticon(game_object.var_a4866baf1da45542.hinticon);
  }

  if(isDefined(game_object.var_a4866baf1da45542.hintstring)) {
    game_object.var_daaa29ac3e7ee276 setHintString(game_object.var_a4866baf1da45542.hintstring);
  }

  if(isDefined(game_object.var_a4866baf1da45542.hintdisplayfov)) {
    game_object.var_daaa29ac3e7ee276 sethintdisplayfov(game_object.var_a4866baf1da45542.hintdisplayfov);
  }

  if(isDefined(game_object.var_a4866baf1da45542.hintdisplayrange)) {
    game_object.var_daaa29ac3e7ee276 sethintdisplayrange(game_object.var_a4866baf1da45542.hintdisplayrange);
  }

  if(isDefined(game_object.var_a4866baf1da45542.usefov)) {
    game_object.var_daaa29ac3e7ee276 setusefov(game_object.var_a4866baf1da45542.usefov);
  }

  if(isDefined(game_object.var_a4866baf1da45542.userange)) {
    game_object.var_daaa29ac3e7ee276 setuserange(game_object.var_a4866baf1da45542.userange);
  }

  while(true) {
    game_object.var_daaa29ac3e7ee276 waittill(#"trigger", player);
    player thread function_bedde0b15c5ca036(game_object, player);
  }
}

function private function_bedde0b15c5ca036(game_object, player) {
  self notify(#"hash_ca8a6628e557cb9a");
  self endon(#"hash_ca8a6628e557cb9a");
  level endon(#"game_ended");

  if(function_af7d5b7489a26bbc(game_object, player)) {
    game_object.var_daaa29ac3e7ee276 hidefromplayer(player);
    var_97d59c1b11c3cf1d = isDefined(game_object.used);

    while(function_6057f2c78ba2b3a2(game_object, player) && player useButtonPressed(1) && var_97d59c1b11c3cf1d == isDefined(game_object.used)) {
      waitframe();
    }

    function_bb00dd80a5b5365c(game_object, player);
    game_object.var_daaa29ac3e7ee276 showtoplayer(player);
  }
}

function private __interact_trigger_toggle_player_usability_thread__(game_object, player) {
  var_d0f995bbe1c0c967 = player getentitynumber();
  game_object notify("__interact_trigger_toggle_player_usability_thread__" + var_d0f995bbe1c0c967);
  level endon(#"game_ended");
  player endon(#"disconnect");
  game_object endon("__interact_trigger_toggle_player_usability_thread__" + var_d0f995bbe1c0c967);

  if(game_object.var_c68e9f43ed9cc918 == #"hash_bb332da19f9944df" || game_object.var_c68e9f43ed9cc918 == #"hash_7118f9343873352b" && !game_utility_mp::function_32934fa4d14cb6bc(player.team) || game_object.var_c68e9f43ed9cc918 == #"hash_ce911e3bbe99421f" && !game_utility_mp::function_a872fb59987d1e0(player.team)) {
    game_object.var_daaa29ac3e7ee276 disableplayeruse(player);
    game_object.var_daaa29ac3e7ee276 hidefromplayer(player);
    return;
  }

  waittillframeend();

  while(true) {
    if(game_object.carrier == player) {
      var_c7e8f37c220e9d96 = undefined;
      game_object.var_daaa29ac3e7ee276 disableplayeruse(player);
      game_object.var_daaa29ac3e7ee276 hidefromplayer(player);
      game_object waittill(#"hash_76554efebcbd888b");
      continue;
    }

    var_91f29fae216e40e2 = function_5e4346091ac030c0(game_object, player);

    if(!isDefined(var_c7e8f37c220e9d96)) {
      var_c7e8f37c220e9d96 = undefined;
    }

    if(var_c7e8f37c220e9d96 != var_91f29fae216e40e2) {
      if(var_91f29fae216e40e2) {
        game_object.var_daaa29ac3e7ee276 enableplayeruse(player);
        game_object.var_daaa29ac3e7ee276 showtoplayer(player);
      } else {
        game_object.var_daaa29ac3e7ee276 disableplayeruse(player);
        game_object.var_daaa29ac3e7ee276 hidefromplayer(player);
      }

      var_c7e8f37c220e9d96 = var_91f29fae216e40e2;
    }

    waitframe();
  }
}

function private function_fa225fd7cc22e305(player, trigger, game_object) {
  function_af7d5b7489a26bbc(game_object, player);
}

function private function_f8b4251137bf9d21(player, trigger, game_object) {
  function_bb00dd80a5b5365c(game_object, player);
}

function private function_9abee9cf873fd0bb(player, trigger, game_object) {
  return !function_5e4346091ac030c0(game_object, player);
}

function private function_43d4d17cde97f823(game_object) {
  game_object notify(#"hash_547fdc62fd416988");
  level endon(#"game_ended");
  game_object endon(#"hash_1cce76267d4551f6");
  game_object endon(#"hash_547fdc62fd416988");
  waittillframeend();

  while(function_6bfea8a5a1055c3f(game_object)) {
    var_af65d0cae1c7240 = game_object.var_a06b7c8aebbbff2d.var_536395db3d80fedb == #"hash_a1360b18943e920" ? "all" : game_object.var_a06b7c8aebbbff2d.var_536395db3d80fedb == #"hash_7118f9343873352b" ? game_utility_mp::function_6b1e94809b3989c8(game_object.instance_id) : game_object.var_a06b7c8aebbbff2d.var_536395db3d80fedb == #"hash_ce911e3bbe99421f" ? game_utility_mp::function_d403f266405b49dc(game_object.instance_id) : game_object.var_a06b7c8aebbbff2d.var_536395db3d80fedb == #"hash_bb332da19f9944df" ? "none" : undefined;
    var_b19ce51dfc12b7f8 = {
      #progress: game_object.var_a06b7c8aebbbff2d.progress, #var_af65d0cae1c7240: var_af65d0cae1c7240
    };
    function_a8aa190f6ace3789(game_object, #"hash_47fedf1df6eafa30", var_b19ce51dfc12b7f8, 0);
    waitframe();
  }

  if(game_object.var_a06b7c8aebbbff2d.status == #"hash_6b016a28066286ff") {
    if(isDefined(game_object.var_a4866baf1da45542)) {
      if(isDefined(game_object.used)) {
        game_object.used = undefined;
      } else {
        game_object.used = 1;
      }
    }

    var_dbd0d4c325a7ae15 = game_object.var_5e1116b38518519b[game_object.var_a06b7c8aebbbff2d.var_536395db3d80fedb][0];
    var_2b03add3a518dea6 = utility::array_slice(game_object.var_5e1116b38518519b[game_object.var_a06b7c8aebbbff2d.var_536395db3d80fedb], 1);
    var_b19ce51dfc12b7f8 = {
      #var_2b03add3a518dea6: var_2b03add3a518dea6, #var_dbd0d4c325a7ae15: var_dbd0d4c325a7ae15
    };
    function_a8aa190f6ace3789(game_object, #"hash_a1e02ee2cc2ad28e", var_b19ce51dfc12b7f8, 0);
    game_object.var_a06b7c8aebbbff2d = undefined;
  }
}

function private function_6bfea8a5a1055c3f(game_object) {
  if(!game_object.activated) {
    return false;
  }

  if(isDefined(game_object.var_5e1116b38518519b)) {
    foreach(var_5e1116b38518519b in game_object.var_5e1116b38518519b) {
      foreach(player in var_5e1116b38518519b) {
        if(!function_5e4346091ac030c0(game_object, player)) {
          function_bb00dd80a5b5365c(game_object, player);
        }
      }
    }
  }

  if(!isDefined(game_object.var_a06b7c8aebbbff2d)) {
    game_object.var_a06b7c8aebbbff2d = {
      #var_18a3bf3521fb80fb: 1, #var_9821a2ba01dbbc99: 0, #progress: 0
    };
  }

  function_14088ca905f052c3(game_object, #"hash_42277c66f5bf6cbe", game_object.var_a06b7c8aebbbff2d);

  if(game_object.var_a06b7c8aebbbff2d.var_18a3bf3521fb80fb) {
    var_a06b7c8aebbbff2d = game_object.var_a06b7c8aebbbff2d;
    var_a06b7c8aebbbff2d.var_58a6ef5e4c282ca4 = 1;
    var_a06b7c8aebbbff2d.status = #"hash_1a786ad33a1c9a9";
    var_a06b7c8aebbbff2d.var_18a3bf3521fb80fb = 0;
    var_6d80c124ced63cd5 = function_e858bc2478d0444(game_object);

    if(var_6d80c124ced63cd5 > 0) {
      var_a06b7c8aebbbff2d.var_58a6ef5e4c282ca4 /= var_6d80c124ced63cd5;
    }

    game_object.var_a06b7c8aebbbff2d = var_a06b7c8aebbbff2d;
  }

  function_14088ca905f052c3(game_object, #"hash_3f6e412bf6d9eee0", game_object.var_a06b7c8aebbbff2d);
  function_14088ca905f052c3(game_object, #"hash_2ab47527155f279d", game_object.var_a06b7c8aebbbff2d);
  game_object.var_a06b7c8aebbbff2d.var_18a3bf3521fb80fb |= game_object.var_a06b7c8aebbbff2d.status == #"hash_64b95fcceb630072";
  return game_object.var_a06b7c8aebbbff2d.status == #"hash_1a786ad33a1c9a9";
}

function private function_af7d5b7489a26bbc(game_object, player) {
  if(function_5e4346091ac030c0(game_object, player) && !function_6057f2c78ba2b3a2(game_object, player)) {
    var_c68e9f43ed9cc918 = player.team == "all" || player.team == "tie" ? #"hash_a1360b18943e920" : game_utility_mp::function_32934fa4d14cb6bc(player.team) ? #"hash_7118f9343873352b" : game_utility_mp::function_a872fb59987d1e0(player.team) ? #"hash_ce911e3bbe99421f" : player.team == "none" || player.team == "neutral" ? #"hash_bb332da19f9944df" : undefined;

    if(!istrue(var_c68e9f43ed9cc918 == #"hash_7118f9343873352b" || var_c68e9f43ed9cc918 == #"hash_ce911e3bbe99421f")) {
      assertmsg("<dev string:x24>" + "<dev string:x3c1>" + player.team + "<dev string:x72>" + "<dev string:x14d>" + game_object.name_hash + "<dev string:x15c>");
      logstring("[GAME OBJECT] " + "ASSERT: " + "Unsupported player team '" + player.team + "'" + " { name_hash: " + game_object.name_hash + " }");
    }

    if(!isDefined(game_object.var_5e1116b38518519b)) {
      game_object.var_5e1116b38518519b = [];
      function_a8aa190f6ace3789(game_object, #"hash_358d33b2497e2ce3", undefined, 0);
    }

    if(!isDefined(game_object.var_5e1116b38518519b[var_c68e9f43ed9cc918])) {
      game_object.var_5e1116b38518519b[var_c68e9f43ed9cc918] = [];
    }

    game_object.var_5e1116b38518519b[var_c68e9f43ed9cc918][game_object.var_5e1116b38518519b[var_c68e9f43ed9cc918].size] = player;

    if(!isDefined(player.var_731e60cf67806edb[game_object.objective_key])) {
      player.var_731e60cf67806edb[game_object.objective_key] = [];
    }

    player.var_731e60cf67806edb[game_object.objective_key][player.var_731e60cf67806edb[game_object.objective_key].size] = game_object;
    var_b19ce51dfc12b7f8 = {
      #player: player
    };
    function_a8aa190f6ace3789(game_object, #"hash_3c955b1e6fcd76eb", var_b19ce51dfc12b7f8, 0);
    thread function_43d4d17cde97f823(game_object);
    return true;
  }

  return false;
}

function private function_bb00dd80a5b5365c(game_object, player, var_bd9d14e99bab84c4) {
  if(isPlayer(player) && function_6057f2c78ba2b3a2(game_object, player)) {
    foreach(teamhash, players in game_object.var_5e1116b38518519b) {
      if(arraycontains(players, player)) {
        var_c68e9f43ed9cc918 = teamhash;
        break;
      }
    }

    if(!istrue(var_c68e9f43ed9cc918 == #"hash_7118f9343873352b" || var_c68e9f43ed9cc918 == #"hash_ce911e3bbe99421f")) {
      assertmsg("<dev string:x24>" + "<dev string:x3c1>" + player.team + "<dev string:x72>" + "<dev string:x14d>" + game_object.name_hash + "<dev string:x15c>");
      logstring("[GAME OBJECT] " + "ASSERT: " + "Unsupported player team '" + player.team + "'" + " { name_hash: " + game_object.name_hash + " }");
    }

    game_object.var_5e1116b38518519b[var_c68e9f43ed9cc918] = arrayremove(game_object.var_5e1116b38518519b[var_c68e9f43ed9cc918], player);

    if(game_object.var_5e1116b38518519b[var_c68e9f43ed9cc918].size == 0) {
      game_object.var_5e1116b38518519b[var_c68e9f43ed9cc918] = undefined;
    }

    if(game_object.var_5e1116b38518519b.size == 0) {
      game_object.var_5e1116b38518519b = undefined;
      function_a8aa190f6ace3789(game_object, #"hash_5d939c5f097361e9", undefined, istrue(var_bd9d14e99bab84c4));
    }

    player.var_731e60cf67806edb[game_object.objective_key] = undefined;

    if(player.var_731e60cf67806edb.size == 0) {
      player.var_731e60cf67806edb = undefined;
    }

    var_b19ce51dfc12b7f8 = {
      #player: player
    };
    function_a8aa190f6ace3789(game_object, #"hash_45277be78cb54c51", var_b19ce51dfc12b7f8, istrue(var_bd9d14e99bab84c4));
    thread function_43d4d17cde97f823(game_object);
    return true;
  }

  return false;
}

function private function_d8f595b657e0431a(player) {
  if(isDefined(level.var_93538358e814c907.list)) {
    foreach(game_object in level.var_93538358e814c907.list) {
      if(isDefined(game_object.var_a4866baf1da45542)) {
        thread __interact_trigger_toggle_player_usability_thread__(game_object, player);
      }

      function_14088ca905f052c3(game_object, #"hash_d7b0f53e6809c433", player);
    }
  }
}

function private function_91415420e8b1b2b0(player) {
  if(isDefined(level.var_93538358e814c907.list)) {
    foreach(game_object in level.var_93538358e814c907.list) {
      if(game_object.var_c1b628bc3c716398) {
        continue;
      }

      function_bb00dd80a5b5365c(game_object, player, 1);
      function_14088ca905f052c3(game_object, #"hash_27094dd06893389b", player);
    }
  }
}

function private function_24e227a70d543f38(game_object, var_59b043f279afe9f9) {
  self notify(#"hash_fdb901caed53d425");
  self endon(#"hash_fdb901caed53d425");
  level endon(#"game_ended");
  var_79297145632d962d = {};
  game_object.var_79297145632d962d = var_79297145632d962d;
  waittillframeend();

  while(true) {
    if(!(getdvarint(@ "hash_e16c8525c6680130", 0) != 0) || level.players.size == 0) {
      waitframe();
      continue;
    }

    var_79297145632d962d.var_1d1cdc486f89ee58 = is_activated(game_object) ? (0.235294, 0.862745, 0) : (0.862745, 0.235294, 0);

    if(!isDefined(game_object.var_79297145632d962d)) {
      game_object.var_79297145632d962d = {};
    }

    if(!isDefined(game_object.var_79297145632d962d.strings)) {
      game_object.var_79297145632d962d.strings = [];
    }

    game_object.var_79297145632d962d.strings[game_object.var_79297145632d962d.strings.size] = toupper("<dev string:x3db>") + "<dev string:x3e0>" + var_59b043f279afe9f9;

    if(!isDefined(game_object.var_79297145632d962d)) {
      game_object.var_79297145632d962d = {};
    }

    if(!isDefined(game_object.var_79297145632d962d.strings)) {
      game_object.var_79297145632d962d.strings = [];
    }

    game_object.var_79297145632d962d.strings[game_object.var_79297145632d962d.strings.size] = toupper("<dev string:x3e3>") + "<dev string:x3e0>" + game_object.objective_key;

    if(!isDefined(game_object.var_79297145632d962d)) {
      game_object.var_79297145632d962d = {};
    }

    if(!isDefined(game_object.var_79297145632d962d.strings)) {
      game_object.var_79297145632d962d.strings = [];
    }

    game_object.var_79297145632d962d.strings[game_object.var_79297145632d962d.strings.size] = toupper("<dev string:x3f1>") + "<dev string:x3e0>" + function_2052dd40d382a114(game_object);

    if(!isDefined(game_object.var_79297145632d962d)) {
      game_object.var_79297145632d962d = {};
    }

    if(!isDefined(game_object.var_79297145632d962d.strings)) {
      game_object.var_79297145632d962d.strings = [];
    }

    game_object.var_79297145632d962d.strings[game_object.var_79297145632d962d.strings.size] = toupper("<dev string:x3fa>") + "<dev string:x3e0>" + function_e858bc2478d0444(game_object);

    function_14088ca905f052c3(game_object, #"hash_8fb85d546a6d8844", var_79297145632d962d);
    waittillframeend();

    if(!var_79297145632d962d.var_f78a6245a4ee23c3) {
      var_5882f597d87f60f4 = game_object.origin + (0, 0, var_79297145632d962d.strings.size * 3.5);

      foreach(string in var_79297145632d962d.strings) {
        var_5882f597d87f60f4 -= (0, 0, 7);
        print3d(var_5882f597d87f60f4, string, var_79297145632d962d.var_1d1cdc486f89ee58, 1, 0.5, 1, 0);
      }

      if(game_object.var_7301aa88d8833299) {
        var_79297145632d962d.var_165d42d50591d151 = (0, 0.235294, 0.862745);
        var_5882f597d87f60f4 -= (0, 0, 7);
        print3d(var_5882f597d87f60f4, "<dev string:x409>" + game_object.trigger_group.var_a374d74390be2f16, var_79297145632d962d.var_165d42d50591d151, 1, 0.5, 1, 0);
        debug_player = level.players[0];
        var_ba3f0b69b288b5b3 = undefined;
        var_59c0e1ec2b42d42c = 262144;
        var_1c4f4e7badb8b031 = cos(30);

        foreach(trigger in game_object.trigger_group.triggers) {
          player_forward = anglesToForward(debug_player.angles);
          var_356f8718d2a1208 = trigger.origin - debug_player.origin;
          var_3723020619b1a840 = vectordot(player_forward, vectorNormalize(var_356f8718d2a1208));

          if(var_3723020619b1a840 > var_1c4f4e7badb8b031) {
            distance_squared = lengthsquared(var_356f8718d2a1208);

            if(distance_squared < var_59c0e1ec2b42d42c) {
              var_ba3f0b69b288b5b3 = trigger;
              var_59c0e1ec2b42d42c = distance_squared;
              var_1c4f4e7badb8b031 = var_3723020619b1a840;
            }
          }
        }

        foreach(trigger in game_object.trigger_group.triggers) {
          if(isent(trigger)) {
            drawentitybounds(trigger, var_79297145632d962d.var_1d1cdc486f89ee58, 0, 1);
          } else if(isDefined(trigger.radius)) {
            up = anglestoup(trigger.angles);
            end = trigger.origin + up * trigger.height;
            cylinder(trigger.origin, end, trigger.radius, var_79297145632d962d.var_1d1cdc486f89ee58, 0, 1);
          } else {
            dimensions = trigger.size_min + trigger.size_max;
            orientedbox(trigger.origin, dimensions, trigger.angles, var_79297145632d962d.var_1d1cdc486f89ee58, 0, 1);
          }

          if(isDefined(var_ba3f0b69b288b5b3) && trigger != var_ba3f0b69b288b5b3) {
            to = var_ba3f0b69b288b5b3.origin + (0, 0, 32);
            from = trigger.origin + (0, 0, 32);
            line(to, from, var_79297145632d962d.var_165d42d50591d151, 1, 0, 1);
          }
        }
      } else if(isDefined(game_object.trigger.radius)) {
        up_vector = anglestoup(game_object.trigger.angles);
        end_position = game_object.trigger.origin + up_vector * game_object.trigger.height;
        cylinder(game_object.trigger.origin, end_position, game_object.trigger.radius, var_79297145632d962d.var_1d1cdc486f89ee58, 0, 1);
      } else if(isent(game_object.trigger)) {
        drawentitybounds(game_object.trigger, var_79297145632d962d.var_1d1cdc486f89ee58, 0, 1);
      } else {
        dimensions = game_object.trigger.size_min + game_object.trigger.size_max;
        orientedbox(game_object.trigger.origin, dimensions, game_object.trigger.angles, var_79297145632d962d.var_1d1cdc486f89ee58, 0, 1);
      }

      if(isDefined(game_object.var_daaa29ac3e7ee276)) {
        debugaxis(game_object.var_daaa29ac3e7ee276.origin, game_object.var_daaa29ac3e7ee276.angles, undefined, undefined, undefined, 1);
      }
    }

    var_79297145632d962d.strings = undefined;
    waitframe();
  }
}

function private function_43e308cf8b1d189d(type_hash) {
  if(type_hash == #"hash_3df288ea01f0cacf") {
    return "capture_zone";
  } else if(type_hash == #"hash_2095ec3bdbd63649") {
    return "carry_object";
  } else if(type_hash == #"hash_eb89b7d1b92d26dd") {
    return "use_object";
  }

  return "unknown";
}

function private function_4f5136cd1d0f5062(game_object, var_d8b10ece87f7ab58) {
  if(!isDefined(var_d8b10ece87f7ab58)) {
    return "";
  }

  team_name = var_d8b10ece87f7ab58 == #"hash_a1360b18943e920" ? "all" : var_d8b10ece87f7ab58 == #"hash_7118f9343873352b" ? game_utility_mp::function_6b1e94809b3989c8(game_object.instance_id) : var_d8b10ece87f7ab58 == #"hash_ce911e3bbe99421f" ? game_utility_mp::function_d403f266405b49dc(game_object.instance_id) : var_d8b10ece87f7ab58 == #"hash_bb332da19f9944df" ? "none" : undefined;
  return team_name ?? "";
}

function private function_f6e3e519a18d835c(game_object) {
  players = [];

  if(isDefined(game_object.var_5e1116b38518519b)) {
    foreach(team_players in game_object.var_5e1116b38518519b) {
      foreach(player in team_players) {
        players = arraycombineunique(players, [player]);
      }
    }
  }

  return players;
}

function private function_8bb9f484284af65(players) {
  if(!isDefined(players) || players.size == 0) {
    return "[]";
  }

  ids = [];
  max = 8;

  foreach(player in players) {
    if(ids.size >= max) {
      break;
    }

    if(!isPlayer(player)) {
      continue;
    }

    uno_id = player getplayerunoid() ?? "";

    if(uno_id == "") {
      continue;
    }

    var_841342e89b803ad6 = "\"" + uno_id + "\"";
    ids = arraycombineunique(ids, [var_841342e89b803ad6]);
  }

  if(ids.size == 0) {
    return "[]";
  }

  result = "[";

  foreach(i, id in ids) {
    if(i > 0) {
      result += ",";
    }

    result += id;
  }

  result += "]";
  return result;
}

function private function_bd6038246460d92e(game_object, action, var_6a4e0c75ba6886a2, var_8b18780ca833bebe, var_3756a3126fd60e29) {
  origin = game_object.origin ?? (0, 0, 0);
  var_d7c1f29824eb83d1 = function_4f5136cd1d0f5062(game_object, var_8b18780ca833bebe ?? game_object.var_7f4958ce4e4277c3 ?? game_object.var_536395db3d80fedb ?? game_object.var_c68e9f43ed9cc918);
  prev_team = function_4f5136cd1d0f5062(game_object, var_6a4e0c75ba6886a2);
  is_contested = istrue(game_object.is_contested);
  var_6fe820c5294d73f = function_f6e3e519a18d835c(game_object);
  var_7311ff84fb8583b5 = function_8bb9f484284af65(var_6fe820c5294d73f);
  var_263cb55f2c6d11f1 = isDefined(var_3756a3126fd60e29) ? function_8bb9f484284af65(var_3756a3126fd60e29) : "";
  dlog_recordevent("dlog_event_mp_gameobject_state", ["gameobject_type", function_43e308cf8b1d189d(game_object.type_hash), "gameobject_name", game_object.objective_key ?? "", "gameobject_key", game_object.objective_key ?? "", "instance_id", game_object.instance_id ?? 0, "action", action, "team", var_d7c1f29824eb83d1, "previous_team", prev_team, "is_active", istrue(game_object.activated), "is_contested", is_contested, "origin_x", origin[0], "origin_y", origin[1], "origin_z", origin[2], "match_time_ms", matchdata::function_47550968a937b67e(gettime()), "active_player_uno_ids", var_7311ff84fb8583b5, "action_player_uno_ids", var_263cb55f2c6d11f1]);
}

function private function_5439bb855aad6788(game_object, action, player, var_6a4e0c75ba6886a2, var_8b18780ca833bebe) {
  if(!isPlayer(player)) {
    return;
  }

  origin = game_object.origin ?? (0, 0, 0);
  var_d7c1f29824eb83d1 = function_4f5136cd1d0f5062(game_object, var_8b18780ca833bebe ?? game_object.var_7f4958ce4e4277c3 ?? game_object.var_536395db3d80fedb ?? game_object.var_c68e9f43ed9cc918);
  prev_team = function_4f5136cd1d0f5062(game_object, var_6a4e0c75ba6886a2);
  player_team = player.team ?? "";
  is_contested = istrue(game_object.is_contested);
  player dlog_recordplayerevent("dlog_event_mp_gameobject_player_state", ["gameobject_type", function_43e308cf8b1d189d(game_object.type_hash), "gameobject_name", game_object.objective_key ?? "", "gameobject_key", game_object.objective_key ?? "", "instance_id", game_object.instance_id ?? 0, "action", action, "team", var_d7c1f29824eb83d1, "previous_team", prev_team, "player_team", player_team, "is_contested", is_contested, "origin_x", origin[0], "origin_y", origin[1], "origin_z", origin[2], "match_time_ms", matchdata::function_47550968a937b67e(gettime())]);
}

function private function_75393e6660417174(params) {
  function_bd6038246460d92e(params.game_object, "constructed");
}

function private function_54ba81456f0287e7(params) {
  function_bd6038246460d92e(params.game_object, "activated");
}

function private function_1264910f42c26b06(params) {
  params.game_object.var_7c1063f52ddc7189 = undefined;
  function_bd6038246460d92e(params.game_object, "deactivated");
}

function private function_58eac2caabdef3c7(params) {
  function_bd6038246460d92e(params.game_object, "destroyed");
}

function private function_e315979d6509705e(params) {
  function_bd6038246460d92e(params.game_object, "moved");
}

function private function_e11ada8f14f6965(params) {
  game_object = params.game_object;

  if(game_object.var_7c1063f52ddc7189 || game_object.var_3baec90fe19817b3) {
    return;
  }

  function_bd6038246460d92e(game_object, "claim_team_changed", game_object.var_feacd6e9542ddd64, game_object.var_536395db3d80fedb);
}

function private function_522324b02625598d(params) {
  game_object = params.game_object;

  if(game_object.var_7c1063f52ddc7189 || game_object.var_3baec90fe19817b3) {
    return;
  }

  function_bd6038246460d92e(game_object, "owning_team_changed", game_object.var_54c587af6e056efe, game_object.var_7f4958ce4e4277c3);
}

function private function_c147facdf026f049(params) {
  function_bd6038246460d92e(params.game_object, "contested", undefined, params.game_object.var_536395db3d80fedb);
}

function private function_493a87ac427cdb54(params) {
  function_bd6038246460d92e(params.game_object, "uncontested", undefined, params.game_object.var_536395db3d80fedb);
}

function private function_38a86e033cf96ff7(params) {
  function_bd6038246460d92e(params.game_object, "unoccupied");
}

function private function_65c8a8189b8fee75(params) {
  function_bd6038246460d92e(params.game_object, "neutralized");
}

function private function_68169fb3f4385863(params) {
  function_bd6038246460d92e(params.game_object, "returned_home");
}

function private function_8081273b32ddcdaf(params) {
  if(function_e858bc2478d0444(params.game_object) == 0) {
    return;
  }

  function_5439bb855aad6788(params.game_object, "use_complete", params.var_dbd0d4c325a7ae15);
}

function private function_df9002ec0a740144(params) {
  function_5439bb855aad6788(params.game_object, "picked_up", params.player);
}

function private function_e3b5a4c71ce8292e(params) {
  if(isDefined(params.player)) {
    function_5439bb855aad6788(params.game_object, "dropped", params.player);
  }
}

function private function_ba720c6f50b70b2a(params) {
  game_object = params.game_object;

  if(game_object.var_7c1063f52ddc7189 || game_object.var_3baec90fe19817b3) {
    return;
  }

  var_7d307cd9e037d28 = function_f6e3e519a18d835c(game_object);
  function_bd6038246460d92e(game_object, "using_players_changed", undefined, undefined, var_7d307cd9e037d28);
}

function private function_8ac5db2cb3c310f6(params) {
  params.game_object.var_3baec90fe19817b3 = undefined;
  var_3756a3126fd60e29 = [];

  if(isDefined(params.var_dbd0d4c325a7ae15)) {
    var_3756a3126fd60e29[var_3756a3126fd60e29.size] = params.var_dbd0d4c325a7ae15;

    if(isDefined(params.var_2b03add3a518dea6)) {
      foreach(var_bc5b68d5112061e6 in params.var_2b03add3a518dea6) {
        var_3756a3126fd60e29[var_3756a3126fd60e29.size] = var_bc5b68d5112061e6;
      }
    }
  }

  function_bd6038246460d92e(params.game_object, "captured", undefined, undefined, var_3756a3126fd60e29);
}

function private function_c1f0ff8c283649c3(params) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    return;
  }

  game_object = params.var_1b55994025b9dc25;

  if(isDefined(game_object) && isDefined(params.player)) {
    function_5439bb855aad6788(game_object, "bomb_planted", params.player);
  }
}

function private function_8951c9109e6ea965(params) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    return;
  }

  game_object = params.var_1b55994025b9dc25;

  if(isDefined(game_object) && isDefined(params.player)) {
    function_5439bb855aad6788(game_object, "bomb_defused", params.player);
  }
}

function private function_ffe6ccd4ca79fd8b(params) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    return;
  }

  game_object = params.var_1b55994025b9dc25;

  if(isDefined(game_object)) {
    function_bd6038246460d92e(game_object, "bomb_detonated");
  }
}

function private function_61f93c0b00fdfe54() {
  level callback::function_dc654a4d4126a928(#"hash_be764a9e97b1cfc3", #"hash_7fa900bfddf4cbf6", &function_75393e6660417174);
  level callback::function_dc654a4d4126a928(#"hash_92c01688276809dc", #"hash_7fa900bfddf4cbf6", &function_54ba81456f0287e7);
  level callback::function_dc654a4d4126a928(#"hash_89cf712b23a4d7b5", #"hash_7fa900bfddf4cbf6", &function_1264910f42c26b06);
  level callback::function_dc654a4d4126a928(#"hash_b9cd6b90f747164c", #"hash_7fa900bfddf4cbf6", &function_58eac2caabdef3c7);
  level callback::function_dc654a4d4126a928(#"hash_448cb8c640d827ef", #"hash_7fa900bfddf4cbf6", &function_e315979d6509705e);
  level callback::function_dc654a4d4126a928(#"hash_3aba7df6443df11d", #"hash_7fa900bfddf4cbf6", &function_e11ada8f14f6965);
  level callback::function_dc654a4d4126a928(#"hash_2e3e0663aecb6f19", #"hash_7fa900bfddf4cbf6", &function_522324b02625598d);
  level callback::function_dc654a4d4126a928(#"hash_300ad54dcc9beab1", #"hash_7fa900bfddf4cbf6", &function_c147facdf026f049);
  level callback::function_dc654a4d4126a928(#"hash_629949853fbabab8", #"hash_7fa900bfddf4cbf6", &function_493a87ac427cdb54);
  level callback::function_dc654a4d4126a928(#"hash_e3206e8d5d3df1e3", #"hash_7fa900bfddf4cbf6", &function_38a86e033cf96ff7);
  level callback::function_dc654a4d4126a928(#"hash_33ab895f04e4eec9", #"hash_7fa900bfddf4cbf6", &function_65c8a8189b8fee75);
  level callback::function_dc654a4d4126a928(#"hash_754b791c5072837b", #"hash_7fa900bfddf4cbf6", &function_68169fb3f4385863);
  level callback::function_dc654a4d4126a928(#"hash_a1e02ee2cc2ad28e", #"hash_7fa900bfddf4cbf6", &function_8081273b32ddcdaf);
  level callback::function_dc654a4d4126a928(#"hash_249e26f937238db4", #"hash_7fa900bfddf4cbf6", &function_df9002ec0a740144);
  level callback::function_dc654a4d4126a928(#"hash_a21546ba725310a2", #"hash_7fa900bfddf4cbf6", &function_e3b5a4c71ce8292e);
  level callback::function_dc654a4d4126a928(#"hash_3c955b1e6fcd76eb", #"hash_7fa900bfddf4cbf6", &function_ba720c6f50b70b2a);
  level callback::function_dc654a4d4126a928(#"hash_45277be78cb54c51", #"hash_7fa900bfddf4cbf6", &function_ba720c6f50b70b2a);
  level callback::function_dc654a4d4126a928(#"hash_a836ce9ab43d9e2", #"hash_7fa900bfddf4cbf6", &function_8ac5db2cb3c310f6);
  callback::add(#"hash_4b88ae7136a85bfd", &function_c1f0ff8c283649c3);
  callback::add(#"hash_e19a9f3d97f3e18f", &function_8951c9109e6ea965);
  callback::add(#"hash_3a1fe5e4df493585", &function_ffe6ccd4ca79fd8b);
}