/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_405f357b051e0bc8.gsc
**********************************************/

#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using script_4ee44c794c53009e;
#using script_96c87e3da36868b;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\flags;
#using scripts\mp\spawnlogic;

#namespace namespace_6c750c29e7368686;

function private autoexec function_7ccdb82a7dde8fc() {
  var_c584793a50e5de07 = hashcat(%"hash_7f29fab305ee59e4", level.mapinfobundle.mapname + "_apconfig");
  var_262ff90ef3db112 = getscriptbundle(var_c584793a50e5de07);

  if(!var_262ff90ef3db112) {
    logstring("[ACTION PARK] " + "action_park_utility::__autoexec__" + ": " + "Failed to find actionparkmapdata bundle => " + var_c584793a50e5de07);
    return;
  }

  setdevdvarifuninitialized(@ "hash_a50342fdfb6e3610", 1);
  thread function_820edf9e4e15c54();
  thread function_9ed3e34c871b1e14();

  function_ff72d1b5d98835a2(var_262ff90ef3db112);
  function_4398b3ab43d67e06();
  function_7d8735b1e4355e76();
  function_195ac2c0f46d38f9();
  function_3ba258de774f7ff6();
  level.var_c0dd81d8b3b40fed = 1;
  level.var_ecc9a5fdfad46e14 = 1;
  callback::add(#"hash_672013bc979004c2", &function_2486360e72eebe23);
  spawnlogic::function_1c46bb1cf817b81c(#"hash_4ea6dfc8e7bb2936", &function_35b7f7f899261a9b);
  utility::registersharedfunc(#"hash_4ea6dfc8e7bb2936", #"hash_fdd6563b42678580", &function_60f529ee14660726);
  var_bd61d7d1d2ae3bb5 = function_ebbb3388880ace1d();
  setomnvar("ui_dev_action_park_combo_index", function_3394f356554f0a05());
  setomnvar("ui_dev_action_park_combo_left_index", var_bd61d7d1d2ae3bb5.var_439f8ce84a3c8038);
  setomnvar("ui_dev_action_park_combo_center_index", var_bd61d7d1d2ae3bb5.var_e794fff52a9443b0);
  setomnvar("ui_dev_action_park_combo_right_index", var_bd61d7d1d2ae3bb5.var_fea14f4ef480775b);
  flags::initlevelflags();
  flags::levelflaginit("action_park_utility_initialized", 1);
}

function is_enabled() {
  return flags::function_6125c2f37d92dee("action_park_utility_initialized") && flags::levelflag("action_park_utility_initialized");
}

function function_3394f356554f0a05(var_5cfe216327d3e91b) {
  var_10fa8902daebc8c5 = function_6f6fd25e6ab3fb00(var_5cfe216327d3e91b);
  return var_10fa8902daebc8c5.id;
}

function function_60f529ee14660726(var_5cfe216327d3e91b) {
  var_10fa8902daebc8c5 = function_6f6fd25e6ab3fb00(var_5cfe216327d3e91b);
  return var_10fa8902daebc8c5.label;
}

function function_984fc6624dcdf41a(var_5cfe216327d3e91b) {
  var_10fa8902daebc8c5 = function_6f6fd25e6ab3fb00(var_5cfe216327d3e91b);
  return var_10fa8902daebc8c5.origin;
}

function function_412fb68a48a53304(var_5cfe216327d3e91b) {
  var_10fa8902daebc8c5 = function_6f6fd25e6ab3fb00(var_5cfe216327d3e91b);
  return var_10fa8902daebc8c5.var_e74973c8b9b78c5a;
}

function function_ebbb3388880ace1d(var_5cfe216327d3e91b) {
  var_10fa8902daebc8c5 = function_6f6fd25e6ab3fb00(var_5cfe216327d3e91b);
  return var_10fa8902daebc8c5.var_e0d84c67f62c8c93;
}

function function_c576bfbce27d7270(var_5cfe216327d3e91b) {
  var_e5fd94d51e5762ee = function_a68a3dd70f4c7eb0(var_5cfe216327d3e91b);

  if(var_e5fd94d51e5762ee) {
    return getxhash(var_e5fd94d51e5762ee);
  }
}

function function_a68a3dd70f4c7eb0(var_5cfe216327d3e91b) {
  if(!level.var_545cb88c1a6ca273) {
    return;
  }

  if(!var_5cfe216327d3e91b) {
    return level.var_545cb88c1a6ca273.script_parameters;
  }

  var_e1828dfe3324ab7d = function_60f529ee14660726(var_5cfe216327d3e91b);

  foreach(var_9bd2e34860b0d301 in utility::getStructArray("arena_periph_origin", "targetname")) {
    if(getxhash(var_9bd2e34860b0d301.script_noteworthy) != var_e1828dfe3324ab7d) {
      continue;
    }

    return var_9bd2e34860b0d301.script_parameters;
  }
}

function function_db7cbb7031a478b4() {
  if(game[#"hash_215fe7424ed3fff"]) {
    return game[#"hash_215fe7424ed3fff"].var_96128c1bc530ed4b;
  }
}

function function_7e663773e83336cd() {
  return flags::gameflagexists("action_park_cycling_next_combo");
}

function function_e7058081c059c262() {
  if(function_7e663773e83336cd()) {
    flags::gameflagwait("action_park_cycling_next_combo");
  }
}

function function_fd32c02a56ebd02d(player) {
  if(player.var_b660cc1baffd76e8) {
    player waittill(#"hash_fd6047a5ddfdd8de");
  }
}

function function_d20ac38803fe561f() {
  if(!function_adef85cc33621725()) {
    logstring("[ACTION PARK] " + "action_park_utility::try_cycle_next_combo" + ": " + "Failed to cycle next combo");
    return;
  }

  function_b8835954665ded0d();
}

function function_b8835954665ded0d() {
  var_44bcc22cc1c86b5 = game[#"hash_215fe7424ed3fff"].var_96128c1bc530ed4b;

  if(function_ff90a833114ba0e4()) {
    var_db63bb9d7ac35718 = function_a6b92c710e6eec16();
    game[#"hash_215fe7424ed3fff"].var_96128c1bc530ed4b = function_d2083e2861a5afda(var_db63bb9d7ac35718);
    function_c29636d7088d320a(var_db63bb9d7ac35718);
  } else {
    game[#"hash_215fe7424ed3fff"].var_96128c1bc530ed4b++;

    if(game[#"hash_215fe7424ed3fff"].var_96128c1bc530ed4b >= game[#"hash_215fe7424ed3fff"].var_5c67cebb0143ea81.size) {
      if(game[#"hash_215fe7424ed3fff"].randomize) {
        game[#"hash_215fe7424ed3fff"].var_5c67cebb0143ea81 = function_afcf4ba62ef8b2d9(game[#"hash_215fe7424ed3fff"].var_5c67cebb0143ea81);
      }

      game[#"hash_215fe7424ed3fff"].var_96128c1bc530ed4b = 0;
    }
  }

  flags::gameflaginit("action_park_cycling_next_combo", 0);
  logstring("[ACTION PARK] " + "action_park_utility::force_cycle_next_combo" + ": " + "The combo will cycle from index " + var_44bcc22cc1c86b5 + " to index " + function_db7cbb7031a478b4() + " next round");
  logstring("[ACTION PARK] " + "action_park_utility::force_cycle_next_combo" + ": " + "The combo will cycle from " + function_60f529ee14660726(var_44bcc22cc1c86b5) + " to " + function_60f529ee14660726() + " next round");
  function_a361d1ab7b386f49();
}

function private function_6f6fd25e6ab3fb00(var_5cfe216327d3e91b) {
  if(game[#"hash_215fe7424ed3fff"]) {
    index = var_5cfe216327d3e91b ?? function_db7cbb7031a478b4();
    return game[#"hash_215fe7424ed3fff"].var_5c67cebb0143ea81[index];
  }
}

function private function_ff72d1b5d98835a2(var_262ff90ef3db112) {
  if(game[#"hash_215fe7424ed3fff"]) {
    logstring("[ACTION PARK] " + "action_park_utility::initialize_combo_data" + ": " + "Already initialized... skipping");
    return;
  }

  var_30f0749af09729b4 = [];

  foreach(entity in getEntArray()) {
    if(!entity.script_noteworthy || !issubstr(entity.script_noteworthy, "multi_arena_map_")) {
      continue;
    }

    if(entity.classname == "mp_global_intermission") {
      var_30f0749af09729b4[getxhash(entity.script_noteworthy)] = entity.origin;
    }
  }

  game[#"hash_215fe7424ed3fff"] = {};
  game[#"hash_215fe7424ed3fff"].var_5c67cebb0143ea81 = [];
  var_157a5c4321120241 = function_fddfff145e7dca5e(var_262ff90ef3db112);

  for(i = var_157a5c4321120241[0]; i <= var_157a5c4321120241[1]; i++) {
    var_e1828dfe3324ab7d = hashcat(#"multi_arena_map_", i);
    var_b93f849ca6169660 = {
      #var_e0d84c67f62c8c93: {
        #var_fea14f4ef480775b: var_262ff90ef3db112.combinations[i].var_e30070c601ae99a0.index, #var_e794fff52a9443b0: var_262ff90ef3db112.combinations[i].var_8922be80a24e11a3.index, #var_439f8ce84a3c8038: var_262ff90ef3db112.combinations[i].var_8ab089e384502aaf.index
      }, #var_e74973c8b9b78c5a: var_262ff90ef3db112.combinations[i].var_d977770e99319e7f, #origin: var_30f0749af09729b4[var_e1828dfe3324ab7d], #label: var_e1828dfe3324ab7d, #id: i
    };
    game[#"hash_215fe7424ed3fff"].var_5c67cebb0143ea81[game[#"hash_215fe7424ed3fff"].var_5c67cebb0143ea81.size] = var_b93f849ca6169660;
  }

  if(var_262ff90ef3db112.var_bb7b23371e56ba84) {
    game[#"hash_215fe7424ed3fff"].var_698d68a61e8da793 = {
      #var_78f0f63e7166815b: 0, #length: var_262ff90ef3db112.var_fdcc6db81f044a11
    };
  }

  if(function_ff90a833114ba0e4()) {
    var_db63bb9d7ac35718 = function_a6b92c710e6eec16();
    game[#"hash_215fe7424ed3fff"].var_96128c1bc530ed4b = function_d2083e2861a5afda(var_db63bb9d7ac35718);
    function_c29636d7088d320a(var_db63bb9d7ac35718);
  } else if(var_262ff90ef3db112.var_b63e1bcf34eac369) {
    game[#"hash_215fe7424ed3fff"].var_96128c1bc530ed4b = 0;

    if(var_262ff90ef3db112.var_b63e1bcf34eac369) {
      game[#"hash_215fe7424ed3fff"].var_5c67cebb0143ea81 = function_afcf4ba62ef8b2d9(game[#"hash_215fe7424ed3fff"].var_5c67cebb0143ea81);
      game[#"hash_215fe7424ed3fff"].var_86845ebede09cb7b = 1;
    }
  }

  logstring("[ACTION PARK] " + "action_park_utility::initialize_combo_data" + ": " + "Initialized with combo index " + game[#"hash_215fe7424ed3fff"].var_96128c1bc530ed4b);
  logstring("[ACTION PARK] " + "action_park_utility::initialize_combo_data" + ": " + "Initialized with combo " + function_60f529ee14660726());
}

function private function_4398b3ab43d67e06() {
  var_e19ef677c40839b2 = [];
  count = 0;

  if(level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) {
    flags::function_b0491bb92d5acbb6("gaminstanceDataSet");

    foreach(index in namespace_21da256f336c698f::function_332ac4c4192d950a()) {
      var_e19ef677c40839b2[var_e19ef677c40839b2.size] = function_60f529ee14660726(index);
    }
  } else {
    var_e19ef677c40839b2[var_e19ef677c40839b2.size] = function_60f529ee14660726();
  }

  foreach(entity in getEntArray()) {
    if(entity.script_noteworthy && !arraycontains(var_e19ef677c40839b2, getxhash(entity.script_noteworthy))) {
      entity delete();
      count++;
    }
  }

  logstring("[ACTION PARK] " + "action_park_utility::filter_inactive_entities" + ": " + count + " inactive entities removed");
}

function private function_727d9578b0c678c4(var_545cb88c1a6ca273) {
  if(isofflinetoolrun(1)) {
    var_7d2f1059472f8397 = 0;

    foreach(var_9bd2e34860b0d301 in utility::getStructArray("<dev string:x24>", "<dev string:x38>")) {
      var_8ac53f5c8a21da8f = function_412fb68a48a53304(var_7d2f1059472f8397);
      println("<dev string:x43>" + var_7d2f1059472f8397 + "<dev string:x5d>" + var_9bd2e34860b0d301.origin + "<dev string:x65>" + var_8ac53f5c8a21da8f);
      function_a628d1f117a53d95(var_9bd2e34860b0d301.origin);
      var_7d2f1059472f8397++;
    }

    function_e0dcff187ee18624(var_545cb88c1a6ca273);
  }
}

function private function_7d8735b1e4355e76() {
  if(getdvarint(@ "hash_26b68c3e2860620a", 0) != 0) {
    return;
  }

  var_e1828dfe3324ab7d = function_60f529ee14660726();

  foreach(var_9bd2e34860b0d301 in utility::getStructArray("arena_periph_origin", "targetname")) {
    if(getxhash(var_9bd2e34860b0d301.script_noteworthy) != var_e1828dfe3324ab7d) {
      continue;
    }

    level.var_545cb88c1a6ca273 = spawn("script_model", var_9bd2e34860b0d301.origin);
    level.var_545cb88c1a6ca273.angles = (0, 0, 0);
    level.var_545cb88c1a6ca273.script_parameters = var_9bd2e34860b0d301.script_parameters;
    level.var_545cb88c1a6ca273 setModel(%"mp_rex_actionpark_vista_xcomposite_01");
    logstring("[ACTION PARK] " + "action_park_utility::initialize_exterior_periph" + ": " + "Exterior periph found at " + var_9bd2e34860b0d301.origin);
    break;
  }

  function_727d9578b0c678c4(level.var_545cb88c1a6ca273);
}

function private function_195ac2c0f46d38f9() {
  foreach(var_69827d3537ae2289 in getEntArray("OutOfBounds", "targetname")) {
    var_69827d3537ae2289 delete();
  }

  level.outofboundstriggers = [];

  foreach(var_446c53515f292724 in getnoentvolumearray("noent_volume_minimap", #classname)) {
    if(getxhash(var_446c53515f292724.script_noteworthy) != function_60f529ee14660726()) {
      continue;
    }

    center_x = var_446c53515f292724.origin[0];
    center_y = var_446c53515f292724.origin[1];
    center_z = var_446c53515f292724.origin[2];
    var_6f351dda2c8394b5 = (center_x - 1950 - 6144, center_y, center_z);
    var_49955c39ec78d295 = (6144, 7204, 12288);
    var_89f8cd344f77262e = spawn("trigger_box", var_6f351dda2c8394b5, 0, var_49955c39ec78d295, var_49955c39ec78d295);
    var_89f8cd344f77262e.targetname = "OutOfBounds";
    level.outofboundstriggers[level.outofboundstriggers.size] = var_89f8cd344f77262e;
    var_27dc670d5e3e3894 = (center_x + 1950 + 6144, center_y, center_z);
    var_a6384270c00eac8c = (6144, 7204, 1060);
    var_5bd5d65fd734faa3 = spawn("trigger_box", var_27dc670d5e3e3894, 0, var_a6384270c00eac8c, var_a6384270c00eac8c);
    var_5bd5d65fd734faa3.targetname = "OutOfBounds";
    level.outofboundstriggers[level.outofboundstriggers.size] = var_5bd5d65fd734faa3;
    var_d26e93b52ea1c6b7 = (center_x, center_y + 1060 + 6144, center_z);
    var_b980b6c1ab38e9b = (8094, 6144, 1060);
    var_9f5630c720881f86 = spawn("trigger_box", var_d26e93b52ea1c6b7, 0, var_b980b6c1ab38e9b, var_b980b6c1ab38e9b);
    var_9f5630c720881f86.targetname = "OutOfBounds";
    level.outofboundstriggers[level.outofboundstriggers.size] = var_9f5630c720881f86;
    var_e7a6e23b454e30b7 = (center_x, center_y - 1060 - 6144, center_z);
    var_1e6186e45b45e89b = (8094, 6144, 1060);
    var_2b471c084e608118 = spawn("trigger_box", var_e7a6e23b454e30b7, 0, var_1e6186e45b45e89b, var_1e6186e45b45e89b);
    var_2b471c084e608118.targetname = "OutOfBounds";
    level.outofboundstriggers[level.outofboundstriggers.size] = var_2b471c084e608118;
    var_c129587e218f6a43 = (center_x, center_y, center_z + 1200 + 3072);
    var_6494ec946b1b1e4f = (1950, 1060, 3072);
    var_d14ef6c0393c5612 = spawn("trigger_box", var_c129587e218f6a43, 0, var_6494ec946b1b1e4f, var_6494ec946b1b1e4f);
    var_d14ef6c0393c5612.targetname = "OutOfBounds";
    level.outofboundstriggers[level.outofboundstriggers.size] = var_d14ef6c0393c5612;
    logstring("[ACTION PARK] " + "action_park_utility::initialize_oob_triggers" + ": " + "OOB triggers initialized");
    break;
  }
}

function private function_3ba258de774f7ff6() {
  var_e1828dfe3324ab7d = function_60f529ee14660726();
  var_1a21d1cc9149be20 = utility::getStructArray("infil_door_attackers", "targetname");
  var_503bbe0a31f23bc4 = utility::getStructArray("infil_door_defenders", "targetname");

  foreach(var_20b989944f149643 in var_1a21d1cc9149be20) {
    if(getxhash(var_20b989944f149643.script_noteworthy) == var_e1828dfe3324ab7d) {
      level.var_ca417da178d7c093 = spawnscriptable("actionpark_door_left", var_20b989944f149643.origin, var_20b989944f149643.angles);
      level.var_eea1c1831412959c = spawnscriptable("actionpark_door_right", var_20b989944f149643.origin, var_20b989944f149643.angles);
    }
  }

  foreach(var_20b989944f149643 in var_503bbe0a31f23bc4) {
    if(getxhash(var_20b989944f149643.script_noteworthy) == var_e1828dfe3324ab7d) {
      level.var_b2020b5d75cecf3 = spawnscriptable("actionpark_door_left", var_20b989944f149643.origin, var_20b989944f149643.angles);
      level.var_aa46efdfdf62ca7c = spawnscriptable("actionpark_door_right", var_20b989944f149643.origin, var_20b989944f149643.angles);
    }
  }
}

function private function_fddfff145e7dca5e(var_262ff90ef3db112) {
  var_5cf403fbacdce430 = 0;
  var_5cd0f9fbacb6867a = var_262ff90ef3db112.combinations.size - 1;

  if(game_utility_mp::matchmakinggame()) {
    return [var_5cf403fbacdce430, var_5cd0f9fbacb6867a];
  }

  var_d13236d27de486a4 = getdvarint(@ "hash_2e6e24fa707c7726", -1);

  if(var_d13236d27de486a4 >= var_262ff90ef3db112.startingindex && var_d13236d27de486a4 < var_262ff90ef3db112.combinations.size) {
    var_5cf403fbacdce430 = var_d13236d27de486a4;
    var_5cd0f9fbacb6867a = var_d13236d27de486a4;
  } else {
    var_5cf403fbacdce430 = getdvarint(@ "hash_b90f2003057e000d", 0);
    var_5cd0f9fbacb6867a = getdvarint(@ "hash_b8ec0a03055787f3", 2147483647);

    if(var_5cf403fbacdce430 > var_5cd0f9fbacb6867a) {
      assertmsg("<dev string:x6d>" + "<dev string:x7c>" + "<dev string:xa7>" + "<dev string:xaa>");
      var_5cf403fbacdce430 = var_5cd0f9fbacb6867a;
    }

    var_5cf403fbacdce430 = clampint(var_5cf403fbacdce430, var_262ff90ef3db112.startingindex, var_262ff90ef3db112.combinations.size - 1);
    var_5cd0f9fbacb6867a = clampint(var_5cd0f9fbacb6867a, var_262ff90ef3db112.startingindex, var_262ff90ef3db112.combinations.size - 1);
  }

  return [var_5cf403fbacdce430, var_5cd0f9fbacb6867a];
}

function private function_afcf4ba62ef8b2d9(var_5c67cebb0143ea81) {
  if(var_5c67cebb0143ea81.size < 2) {
    return var_5c67cebb0143ea81;
  }

  var_93362842123b94f4 = [];
  var_7c155525d614d12c = [];

  foreach(var_b93f849ca6169660 in var_5c67cebb0143ea81) {
    var_93362842123b94f4 = arraycombineunique(var_93362842123b94f4, [var_b93f849ca6169660.var_e0d84c67f62c8c93.var_e794fff52a9443b0]);

    if(!isDefined(var_7c155525d614d12c[var_b93f849ca6169660.var_e0d84c67f62c8c93.var_e794fff52a9443b0])) {
      var_7c155525d614d12c[var_b93f849ca6169660.var_e0d84c67f62c8c93.var_e794fff52a9443b0] = [];
    }

    var_7c155525d614d12c[var_b93f849ca6169660.var_e0d84c67f62c8c93.var_e794fff52a9443b0][var_7c155525d614d12c[var_b93f849ca6169660.var_e0d84c67f62c8c93.var_e794fff52a9443b0].size] = var_b93f849ca6169660;
  }

  var_749ff20de8e46659 = int(var_93362842123b94f4.size * 0.66);

  if(var_749ff20de8e46659 == 0) {
    assertmsg("<dev string:x6d>" + "<dev string:xec>" + "<dev string:xa7>" + "<dev string:x116>");
    return var_5c67cebb0143ea81;
  }

  var_f1cb76c02c713f87 = utility::queue_create(var_749ff20de8e46659);
  var_e7cd5b490c7e68f = [];

  while(var_93362842123b94f4.size > 0 && var_e7cd5b490c7e68f.size < var_5c67cebb0143ea81.size) {
    if(utility::queue_isfull(var_f1cb76c02c713f87)) {
      var_7f095744c731ab4f = utility::queue_peek(var_f1cb76c02c713f87);
      utility::function_6aa5e41ca11dd304(var_f1cb76c02c713f87);
      var_93362842123b94f4[var_93362842123b94f4.size] = var_7f095744c731ab4f;
    }

    random_index = randomint(var_93362842123b94f4.size);
    var_7f095744c731ab4f = var_93362842123b94f4[random_index];
    var_47c2714f2fab7657 = var_7c155525d614d12c[var_7f095744c731ab4f];
    var_93362842123b94f4[random_index] = undefined;

    if(isint(random_index)) {
      function_cdc669dbc8ea2101(var_93362842123b94f4);
    }

    random_index = randomint(var_47c2714f2fab7657.size);
    var_b93f849ca6169660 = var_47c2714f2fab7657[random_index];
    var_47c2714f2fab7657[random_index] = undefined;

    if(isint(random_index)) {
      function_cdc669dbc8ea2101(var_47c2714f2fab7657);
    }

    var_e7cd5b490c7e68f[var_e7cd5b490c7e68f.size] = var_b93f849ca6169660;

    if(var_47c2714f2fab7657.size == 0) {
      var_7c155525d614d12c[var_7f095744c731ab4f] = undefined;
      continue;
    }

    utility::queue_enqueue(var_f1cb76c02c713f87, var_7f095744c731ab4f);
  }

  logstring("[ACTION PARK] " + "action_park_utility::randomize_combo_list" + ": " + "Combo list successfully randomized");
  return var_e7cd5b490c7e68f;
}

function private function_adef85cc33621725() {
  if(game[#"hash_215fe7424ed3fff"].var_5c67cebb0143ea81.size > 1) {
    var_ab89b175e95b24ca = getmatchrulesdata("actionParkData", "roundsPerComboCycle");

    if(var_ab89b175e95b24ca > 0 && game["roundsPlayed"] % var_ab89b175e95b24ca == 0) {
      return !function_7e663773e83336cd();
    }
  }

  return false;
}

function private function_35b7f7f899261a9b(params) {
  if(!game[#"hash_215fe7424ed3fff"] || !level.var_545cb88c1a6ca273) {
    return params.spawnpointlist;
  }

  var_5cfe216327d3e91b = undefined;

  if(level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) {
    var_5cfe216327d3e91b = namespace_21da256f336c698f::function_ba7d3c5c3b78a1b4(params.instanceid);
  }

  var_e1828dfe3324ab7d = function_60f529ee14660726(var_5cfe216327d3e91b);
  var_195ea6ef6b6345c6 = getdvarint(@ "hash_aa140b40b98dd311", 3500);
  var_195ea6ef6b6345c6 *= var_195ea6ef6b6345c6;
  spawnpoints = [];

  foreach(spawnpoint in params.spawnpointlist) {
    if(!spawnpoint.script_noteworthy) {
      continue;
    }

    if(getxhash(spawnpoint.script_noteworthy) != var_e1828dfe3324ab7d) {
      continue;
    }

    if(distance2dsquared(spawnpoint.origin, level.var_545cb88c1a6ca273.origin) > var_195ea6ef6b6345c6) {
      logstring("[ACTION PARK] " + "action_park_utility::filter_spawnpoints" + ": " + "Invalid spawn at " + spawnpoint.origin + " => Combo: " + var_e1828dfe3324ab7d + ", Origin: " + level.var_545cb88c1a6ca273.origin);
      continue;
    }

    spawnpoints[spawnpoints.size] = spawnpoint;
  }

  logstring("[ACTION PARK] " + "action_park_utility::filter_spawnpoints" + ": " + params.spawnpointlist.size - spawnpoints.size + " of " + params.spawnpointlist.size + " spawnpoints filtered");
  return spawnpoints;
}

function private function_a361d1ab7b386f49() {
  var_bafc425df90dd00 = !getdvarint(@ "hash_2dad5e89223d52c3", 0);

  foreach(player in level.players) {
    if(var_bafc425df90dd00) {
      var_5cfe216327d3e91b = undefined;

      if(level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) {
        var_5cfe216327d3e91b = namespace_21da256f336c698f::function_48809435535d9dec(player.instanceid);
      }

      var_e74973c8b9b78c5a = function_412fb68a48a53304(var_5cfe216327d3e91b);
      var_9a6acf77c9fbb06d = function_984fc6624dcdf41a(var_5cfe216327d3e91b);
      player streamhint::playerstreamhintlocation(var_9a6acf77c9fbb06d, undefined, 1);

      if(function_7e663773e83336cd()) {
        function_8d3b06a0875abb3a(var_e74973c8b9b78c5a, player);
      } else {
        function_41ec1242557a961(var_e74973c8b9b78c5a, player);
      }

      continue;
    }

    player function_e0711492511cb04f();
    logstring("[ACTION PARK] " + "action_park_utility::district_streaming_update" + ": " + "All manually streamed districts cleared");
  }
}

function private function_8d3b06a0875abb3a(var_e74973c8b9b78c5a, player) {
  player function_da9eb65a82a157bb([var_e74973c8b9b78c5a], #"hash_cd6cf7380f3d5634");
  logstring("[ACTION PARK] " + "action_park_utility::district_streaming_load_and_hint_for_player" + ": " + "Manual streaming for district " + var_e74973c8b9b78c5a + " set to load_and_hinted");
}

function private function_41ec1242557a961(var_e74973c8b9b78c5a, player) {
  player setallstreamloaddist(10000);
  player function_11c632b7fbb6a0e7(#"hash_630dceaa6f488b60");
  player function_e0711492511cb04f();
  player function_da9eb65a82a157bb([var_e74973c8b9b78c5a], #"hash_1712763f03332516");
  player function_b998e77d4d3b925f(var_e74973c8b9b78c5a);
  logstring("[ACTION PARK] " + "action_park_utility::district_streaming_load_and_visible_for_player" + ": " + "Manual streaming for district " + var_e74973c8b9b78c5a + " set to load_and_visible");
}

function private function_b20c78b8506dbbbc(player) {
  game[#"hash_215fe7424ed3fff"].var_698d68a61e8da793.var_78f0f63e7166815b++;
  player.var_b660cc1baffd76e8 = 1;
  player game_utility::fadetoblackforplayer(player, 1, 0);
  player game_utility::fadetoblackforplayerkeepui(player, 1, 0);
  wait 0.5;
  player setclientomnvar("post_game_state", 17);
  wait 0.5;
  player game_utility::fadetoblackforplayer(player, 0, 0);
  player game_utility::fadetoblackforplayerkeepui(player, 0, 0.5);
  wait game[#"hash_215fe7424ed3fff"].var_698d68a61e8da793.length;
  player game_utility::fadetoblackforplayer(player, 1, 0.5);
  wait 0.5;
  player game_utility::fadetoblackforplayerkeepui(player, 1, 0);
  waitframe();
  player game_utility::fadetoblackforplayer(player, 0, 0);
  player setclientomnvar("post_game_state", 0);
  wait 0.5;

  if(isDefined(player.lastspawnpoint)) {
    player setplayerangles(player.lastspawnpoint.angles ?? (0, 0, 0));
  }

  player.var_b660cc1baffd76e8 = undefined;
  player notify(#"hash_fd6047a5ddfdd8de");
  game[#"hash_215fe7424ed3fff"].var_698d68a61e8da793.var_78f0f63e7166815b--;

  if(game[#"hash_215fe7424ed3fff"].var_698d68a61e8da793.var_78f0f63e7166815b == 0) {
    flags::gameflagset("action_park_cycling_next_combo");
    waitframe();
    flags::function_5a2cc698dcfaa82a("action_park_cycling_next_combo");
  }
}

function private function_ff90a833114ba0e4() {
  var_f1fc91e1566d5ee4 = getdvarint(@ "hash_734bc6bd602ff5c9", 0) != 0;
  return var_f1fc91e1566d5ee4 && game_utility_mp::matchmakinggame();
}

function private function_2486360e72eebe23(params) {
  self.pers["streamSyncComplete"] = 0;
  var_5cfe216327d3e91b = undefined;

  if(level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) {
    var_5cfe216327d3e91b = namespace_21da256f336c698f::function_48809435535d9dec(self.instanceid);
  }

  var_e74973c8b9b78c5a = function_412fb68a48a53304(var_5cfe216327d3e91b);
  function_41ec1242557a961(var_e74973c8b9b78c5a, self);

  if(function_7e663773e83336cd()) {
    function_b20c78b8506dbbbc(self);
  }
}

function private function_820edf9e4e15c54() {
  self notify(#"hash_f1591aa57a3a250a");
  self endon(#"hash_f1591aa57a3a250a");
  level endon(#"game_ended");
  setdevdvarifuninitialized(@ "hash_26b68c3e2860620a", 0);
  var_11e36482478b4263 = !getdvarint(@ "hash_26b68c3e2860620a", 0);

  do {
    wait 1;
    var_37b568e1bfc50072 = !getdvarint(@ "hash_26b68c3e2860620a", 0);

    if(var_11e36482478b4263 != var_37b568e1bfc50072) {
      if(var_37b568e1bfc50072) {
        function_7d8735b1e4355e76();
      } else if(level.var_545cb88c1a6ca273) {
        level.var_545cb88c1a6ca273 delete();
      }

      var_11e36482478b4263 = var_37b568e1bfc50072;
    }
  }
  while(true);
}

function private function_9ed3e34c871b1e14() {
  self notify(#"hash_87374503038c4c0a");
  self endon(#"hash_87374503038c4c0a");
  level endon(#"game_ended");
  setdevdvarifuninitialized(@ "hash_2dad5e89223d52c3", 0);
  var_1183b2b264c61bb6 = !getdvarint(@ "hash_2dad5e89223d52c3", 0);

  do {
    wait 1;
    var_132b5ce8a4725293 = !getdvarint(@ "hash_2dad5e89223d52c3", 0);

    if(var_1183b2b264c61bb6 != var_132b5ce8a4725293) {
      function_a361d1ab7b386f49();
      var_1183b2b264c61bb6 = var_132b5ce8a4725293;
    }
  }
  while(true);
}

function function_bee79cb6c06704e5(var_e5fd94d51e5762ee) {
  logstring("[ACTION PARK] " + "action_park_utility::activate_weather_exploders" + ": " + "activate_weather_exploders called with: " + var_e5fd94d51e5762ee);

  if(!var_e5fd94d51e5762ee) {
    logstring("[ACTION PARK] " + "action_park_utility::activate_weather_exploders" + ": " + "No script parameters provided, skipping weather exploders");
    return;
  }

  var_1d5367a8f8b2830f = function_984fc6624dcdf41a();

  if(!isDefined(var_1d5367a8f8b2830f)) {
    logstring("[ACTION PARK] " + "action_park_utility::activate_weather_exploders" + ": " + "No combo origin available, skipping weather exploders");
    return;
  }

  var_9729bf11a76acbec = strtok(var_e5fd94d51e5762ee, ":");
  logstring("[ACTION PARK] " + "action_park_utility::activate_weather_exploders" + ": " + "Parsed " + var_9729bf11a76acbec.size + " position tokens");

  foreach(token in var_9729bf11a76acbec) {
    parts = strtok(token, "_");
    position = parts[0];
    index = int(parts[1]);
    logstring("[ACTION PARK] " + "action_park_utility::activate_weather_exploders" + ": " + "Token: " + token + " => position: " + position + ", index: " + index);
    var_4eb28fc094ea8de1 = function_6eaed41c490da568(position, index);

    if(var_4eb28fc094ea8de1) {
      logstring("[ACTION PARK] " + "action_park_utility::activate_weather_exploders" + ": " + "Weather exploder rule matched for position: " + position + " index: " + index);
      function_5f8ed85c291191c9(var_4eb28fc094ea8de1, var_1d5367a8f8b2830f);
      continue;
    }

    logstring("[ACTION PARK] " + "action_park_utility::activate_weather_exploders" + ": " + "No weather type matched for position: " + position + " index: " + index);
  }
}

function function_6eaed41c490da568(position, index) {
  logstring("[ACTION PARK] " + "action_park_utility::get_weather_exploder_rule_for_position" + ": " + "get_weather_exploder_rule_for_position => position: " + position + ", index: " + index);

  if(position == "mid") {
    var_1e11dec84fbce141 = [38, 39, 40, 41, 42];
    var_7f80f37128ba4eb4 = [37, 43, 44, 45, 46, 47];
    logstring("[ACTION PARK] " + "action_park_utility::get_weather_exploder_rule_for_position" + ": " + "Checking mid rain indices [38-42], mid snow indices [43-47]");

    if(arraycontains(var_1e11dec84fbce141, index)) {
      logstring("[ACTION PARK] " + "action_park_utility::get_weather_exploder_rule_for_position" + ": " + "Index " + index + " matched RAIN whitelist");
      return function_92127ab6026d7876("actionpark_water_sprinkler", position, index);
    }

    if(arraycontains(var_7f80f37128ba4eb4, index)) {
      logstring("[ACTION PARK] " + "action_park_utility::get_weather_exploder_rule_for_position" + ": " + "Index " + index + " matched SNOW whitelist");
      return function_92127ab6026d7876("actionpark_snow_blower", position, index);
    }

    logstring("[ACTION PARK] " + "action_park_utility::get_weather_exploder_rule_for_position" + ": " + "Index " + index + " did NOT match any mid whitelist");
    return;
  }

  if(position == "left" || position == "right") {
    var_86dd8037714c4840 = [3];
    var_84d40a2393a0e199 = [6];
    logstring("[ACTION PARK] " + "action_park_utility::get_weather_exploder_rule_for_position" + ": " + "Checking end rain indices [3], end snow indices [6]");

    if(arraycontains(var_86dd8037714c4840, index)) {
      logstring("[ACTION PARK] " + "action_park_utility::get_weather_exploder_rule_for_position" + ": " + "Index " + index + " matched RAIN whitelist for position: " + position);
      return function_92127ab6026d7876("actionpark_water_sprinkler", position, index);
    }

    if(arraycontains(var_84d40a2393a0e199, index)) {
      logstring("[ACTION PARK] " + "action_park_utility::get_weather_exploder_rule_for_position" + ": " + "Index " + index + " matched SNOW whitelist for position: " + position);
      return function_92127ab6026d7876("actionpark_snow_blower", position, index);
    }

    logstring("[ACTION PARK] " + "action_park_utility::get_weather_exploder_rule_for_position" + ": " + "Index " + index + " did NOT match any end whitelist for position: " + position);
  }
}

function function_92127ab6026d7876(var_ee1b6e88c2fd2e1d, position, index) {
  var_127bb4be1ea64959 = function_f32f00270766dc9b(position, index);
  var_5748f44bb813783c = undefined;
  var_cb59978bca4e54b6 = [];

  if(isDefined(var_127bb4be1ea64959)) {
    var_5748f44bb813783c = var_127bb4be1ea64959.var_5748f44bb813783c;
    var_cb59978bca4e54b6 = var_127bb4be1ea64959.var_cb59978bca4e54b6;
  }

  return {
    #var_cb59978bca4e54b6: var_cb59978bca4e54b6, #var_5748f44bb813783c: var_5748f44bb813783c, #index: index, #position: position, #var_ee1b6e88c2fd2e1d: var_ee1b6e88c2fd2e1d
  };
}

function function_f32f00270766dc9b(position, index) {
  if(position == "mid") {
    if(index == 43) {
      return {
        #var_cb59978bca4e54b6: [2], #var_5748f44bb813783c: undefined
      };
    }
  }
}

function function_b4476e736809fef9(var_ee1b6e88c2fd2e1d, position) {
  if(var_ee1b6e88c2fd2e1d == "actionpark_snow_blower") {
    if(position == "mid") {
      return 3;
    }

    return 7;
  }

  if(var_ee1b6e88c2fd2e1d == "actionpark_water_sprinkler") {
    if(position == "mid") {
      return 4;
    }

    return 7;
  }

  return 0;
}

function function_5f8ed85c291191c9(var_f9880039b2bfb24e, var_1d5367a8f8b2830f) {
  var_7b30ffee99e532e3 = function_b4476e736809fef9(var_f9880039b2bfb24e.var_ee1b6e88c2fd2e1d, var_f9880039b2bfb24e.position);

  for(var_d1f7415b1e13f98c = 0; var_d1f7415b1e13f98c <= var_7b30ffee99e532e3; var_d1f7415b1e13f98c++) {
    if(isDefined(var_f9880039b2bfb24e.var_5748f44bb813783c) && !arraycontains(var_f9880039b2bfb24e.var_5748f44bb813783c, var_d1f7415b1e13f98c)) {
      continue;
    }

    if(arraycontains(var_f9880039b2bfb24e.var_cb59978bca4e54b6, var_d1f7415b1e13f98c)) {
      logstring("[ACTION PARK] " + "action_park_utility::activate_weather_exploders_for_position" + ": " + "Skipping exploder index " + var_d1f7415b1e13f98c + " for position: " + var_f9880039b2bfb24e.position + " slab index: " + var_f9880039b2bfb24e.index);
      continue;
    }

    exploder_name = var_f9880039b2bfb24e.var_ee1b6e88c2fd2e1d + "_" + var_f9880039b2bfb24e.position + "_" + var_d1f7415b1e13f98c;
    logstring("[ACTION PARK] " + "action_park_utility::activate_weather_exploders_for_position" + ": " + "Activating exploder: " + exploder_name + " with radius " + 5000 + " at origin " + var_1d5367a8f8b2830f);
    utility::exploder(exploder_name, undefined, undefined, 5000, var_1d5367a8f8b2830f);
  }
}