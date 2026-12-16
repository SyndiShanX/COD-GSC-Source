/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_475890b524950005.gsc
**********************************************/

#using script_96c87e3da36868b;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\flags;
#using scripts\mp\spawnlogic;

#namespace namespace_47ee6fae81ff246b;

function is_enabled() {
  return isDefined(game[#"hash_4ea6dfc8e7bb2936"]);
}

function function_2d42662bfb66daa3() {
  if(!is_enabled()) {
    return;
  }

  return game[#"hash_4ea6dfc8e7bb2936"].index;
}

function private function_17ba30e977edba1e(indexoverride) {
  if(!is_enabled()) {
    return;
  }

  if(isDefined(indexoverride)) {
    index = indexoverride;
  } else {
    index = function_2d42662bfb66daa3();
  }

  var_10fa8902daebc8c5 = game[#"hash_4ea6dfc8e7bb2936"].var_5c67cebb0143ea81[index];
  return var_10fa8902daebc8c5;
}

function function_3cab43ab9573d4c5(indexoverride) {
  var_10fa8902daebc8c5 = function_17ba30e977edba1e(indexoverride);
  return var_10fa8902daebc8c5.label;
}

function function_31caacded182832f(indexoverride) {
  var_10fa8902daebc8c5 = function_17ba30e977edba1e(indexoverride);
  return var_10fa8902daebc8c5.id;
}

function function_18b200a2584e530a(indexoverride) {
  var_10fa8902daebc8c5 = function_17ba30e977edba1e(indexoverride);
  return var_10fa8902daebc8c5.var_e0d84c67f62c8c93;
}

function function_c745dd04405362fb(indexoverride) {
  var_10fa8902daebc8c5 = function_17ba30e977edba1e(indexoverride);
  return var_10fa8902daebc8c5.var_e74973c8b9b78c5a;
}

function function_153f15eb6940045f(indexoverride) {
  var_3a0828e1b2a8237a = function_22a3808dd88516c9(indexoverride);

  if(isDefined(var_3a0828e1b2a8237a)) {
    return getxhash(var_3a0828e1b2a8237a);
  }
}

function function_22a3808dd88516c9(indexoverride) {
  if(!is_enabled()) {
    return;
  }

  if(isDefined(level.var_545cb88c1a6ca273)) {
    var_cbcb6ac05087df0c = utility::getStructArray("arena_periph_origin", "targetname");

    for(i = 0; i < var_cbcb6ac05087df0c.size; i++) {
      ent = var_cbcb6ac05087df0c[i];

      if(getxhash(ent.script_noteworthy) == function_3cab43ab9573d4c5(indexoverride)) {
        if(isDefined(ent.script_parameters)) {
          return ent.script_parameters;
        }

        break;
      }
    }

    logstring("<dev string:x24>" + "<dev string:x41>" + "<dev string:x85>" + "<dev string:x88>");
  }
}

function function_9559d4eaf1457ca0() {
  if(!function_fbbab3f465b33c89()) {
    logstring("<dev string:x24>" + "<dev string:xbc>" + "<dev string:x85>" + "<dev string:xe6>");

    return;
  }

  logstring("<dev string:x24>" + "<dev string:xbc>" + "<dev string:x85>" + "<dev string:x101>");

  var_687ab88d936a2e32 = function_3cab43ab9573d4c5();
  game[#"hash_4ea6dfc8e7bb2936"].index++;

  if(game[#"hash_4ea6dfc8e7bb2936"].index == game[#"hash_4ea6dfc8e7bb2936"].var_5c67cebb0143ea81.size) {
    if(game[#"hash_4ea6dfc8e7bb2936"].randomize) {
      game[#"hash_4ea6dfc8e7bb2936"].var_5c67cebb0143ea81 = function_9edee49a53f1d359(game[#"hash_4ea6dfc8e7bb2936"].var_5c67cebb0143ea81);
    }

    game[#"hash_4ea6dfc8e7bb2936"].index = 0;
  }

  var_72a6739db5c6a3f6 = function_3cab43ab9573d4c5();

  logstring("<dev string:x24>" + "<dev string:xbc>" + "<dev string:x85>" + "<dev string:x11a>" + getxhashsourcename(var_687ab88d936a2e32) + "<dev string:x131>" + getxhashsourcename(var_72a6739db5c6a3f6) + "<dev string:x136>");

  var_1bbc8f4f0650544d = function_18b200a2584e530a();
  setomnvar("ui_dev_action_park_combo_index", function_31caacded182832f());
  setomnvar("ui_dev_action_park_combo_left_index", var_1bbc8f4f0650544d.var_439f8ce84a3c8038);
  setomnvar("ui_dev_action_park_combo_center_index", var_1bbc8f4f0650544d.var_e794fff52a9443b0);
  setomnvar("ui_dev_action_park_combo_right_index", var_1bbc8f4f0650544d.var_fea14f4ef480775b);
  level.var_602d6b67e5340ddf = 1;
  function_2d800fdb20cae045();
}

function function_ae163002de33c76d(instanceid) {
  instanceindex = undefined;

  if((level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) && instanceid) {
    instanceindex = namespace_21da256f336c698f::function_ba7d3c5c3b78a1b4(instanceid);
  }

  label = function_3cab43ab9573d4c5(instanceindex);
  return game[#"hash_4ea6dfc8e7bb2936"].origins[label];
}

function private autoexec function_6788bbd04190f80() {
  scriptbundle = getscriptbundle(hashcat(%"hash_7f29fab305ee59e4", level.mapinfobundle.mapname + "_apconfig"));

  if(!isDefined(scriptbundle)) {
    return;
  }

  var_f93decba89bad505 = scriptbundle.combinations.size;
  var_b39a5353eced37d6 = scriptbundle.var_b63e1bcf34eac369;
  var_ac4ea5562756ef1d = scriptbundle.startingindex;
  combinations = scriptbundle.combinations;

  setdevdvarifuninitialized(@ "hash_a50342fdfb6e3610", 1);

  logstring("<dev string:x24>" + "<dev string:x138>" + "<dev string:x85>" + "<dev string:x160>");

  level callback::add(#"player_connect", &function_38d1dd5b72ed4f4c);
  function_a07ebbd58e1f4a7f(var_f93decba89bad505, var_b39a5353eced37d6, var_ac4ea5562756ef1d, combinations);
  thread function_e480f810b58b51b();
  var_cbcb6ac05087df0c = utility::getStructArray("arena_periph_origin", "targetname");

  if(!scriptbundle) {
    foreach(var_28e7f1e6be4880bb in game[#"hash_4ea6dfc8e7bb2936"].var_5c67cebb0143ea81) {
      foreach(entity in var_cbcb6ac05087df0c) {
        if(getxhash(entity.script_noteworthy) == var_28e7f1e6be4880bb.label) {
          if(isDefined(entity.script_parameters)) {
            var_28e7f1e6be4880bb.var_e0d84c67f62c8c93 = {};
            string_tokens = strtok(entity.script_parameters, "_", 0);
            string_tokens = strtok(string_tokens[1], ":", 0);
            var_28e7f1e6be4880bb.var_e0d84c67f62c8c93.var_439f8ce84a3c8038 = int(string_tokens[0]);
            string_tokens = strtok(entity.script_parameters, "_", 0);
            string_tokens = strtok(string_tokens[2], ":", 0);
            var_28e7f1e6be4880bb.var_e0d84c67f62c8c93.var_e794fff52a9443b0 = int(string_tokens[0]);
            string_tokens = strtok(entity.script_parameters, "_", 0);
            var_28e7f1e6be4880bb.var_e0d84c67f62c8c93.var_fea14f4ef480775b = int(utility::function_f1933af772476229(string_tokens));
          }
        }
      }
    }
  }

  spawnlogic::function_1c46bb1cf817b81c(#"hash_4ea6dfc8e7bb2936", &function_c0ff57857e157d07);
  utility::registersharedfunc(#"hash_4ea6dfc8e7bb2936", #"hash_fdd6563b42678580", &function_3cab43ab9573d4c5);

  logstring("<dev string:x24>" + "<dev string:x138>" + "<dev string:x85>" + "<dev string:x170>" + game[#"hash_4ea6dfc8e7bb2936"].var_5c67cebb0143ea81.size + "<dev string:x182>" + var_ac4ea5562756ef1d + "<dev string:x136>");

  var_72a6739db5c6a3f6 = function_3cab43ab9573d4c5();

  logstring("<dev string:x24>" + "<dev string:x138>" + "<dev string:x85>" + "<dev string:x1a1>" + getxhashsourcename(var_72a6739db5c6a3f6));

  var_8bfbfe02a2476164 = utility::getStructArray("infil_door_defenders", "targetname");
  var_3ff0d99f6efef444 = utility::getStructArray("infil_door_attackers", "targetname");

  foreach(var_ce293d82224d6935 in var_8bfbfe02a2476164) {
    if(getxhash(var_ce293d82224d6935.script_noteworthy) == function_3cab43ab9573d4c5()) {
      var_6d8859d68b7a69cb = var_ce293d82224d6935;
      break;
    }
  }

  foreach(var_d0394fe037f689d5 in var_3ff0d99f6efef444) {
    if(getxhash(var_d0394fe037f689d5.script_noteworthy) == function_3cab43ab9573d4c5()) {
      var_4f25f52ddd337e2b = var_d0394fe037f689d5;
      break;
    }
  }

  if(isDefined(var_6d8859d68b7a69cb)) {
    level.var_b2020b5d75cecf3 = spawnscriptable("actionpark_door_left", var_6d8859d68b7a69cb.origin, var_6d8859d68b7a69cb.angles);
    level.var_aa46efdfdf62ca7c = spawnscriptable("actionpark_door_right", var_6d8859d68b7a69cb.origin, var_6d8859d68b7a69cb.angles);
  }

  if(isDefined(var_4f25f52ddd337e2b)) {
    level.var_ca417da178d7c093 = spawnscriptable("actionpark_door_left", var_4f25f52ddd337e2b.origin, var_4f25f52ddd337e2b.angles);
    level.var_eea1c1831412959c = spawnscriptable("actionpark_door_right", var_4f25f52ddd337e2b.origin, var_4f25f52ddd337e2b.angles);
  }

  if(!isDefined(level.var_545cb88c1a6ca273)) {
    for(i = 0; i < var_cbcb6ac05087df0c.size; i++) {
      ent = var_cbcb6ac05087df0c[i];

      if(ent.script_noteworthy == function_3cab43ab9573d4c5()) {
        var_7047444136fa022a = ent.origin;
        break;
      }
    }

    if(isDefined(var_7047444136fa022a)) {
      level.var_545cb88c1a6ca273 = spawn("script_model", var_7047444136fa022a);
      level.var_545cb88c1a6ca273.angles = (0, 0, 0);

      if(getdvarint(@ "hash_26b68c3e2860620a", 0) != 1) {
        level.var_545cb88c1a6ca273 setModel(%"mp_rex_actionpark_vista_xcomposite_01");
      }
    }

    function_c28a69d7ef3ed57();
  }

  var_1bbc8f4f0650544d = function_18b200a2584e530a();
  setomnvar("ui_dev_action_park_combo_index", function_31caacded182832f());
  setomnvar("ui_dev_action_park_combo_left_index", var_1bbc8f4f0650544d.var_439f8ce84a3c8038);
  setomnvar("ui_dev_action_park_combo_center_index", var_1bbc8f4f0650544d.var_e794fff52a9443b0);
  setomnvar("ui_dev_action_park_combo_right_index", var_1bbc8f4f0650544d.var_fea14f4ef480775b);

  thread function_4f0bfdee1b707288();
}

function function_c28a69d7ef3ed57() {
  if(isDefined(level.var_545cb88c1a6ca273)) {
    level.outofboundstriggers = getEntArray("OutOfBounds", "targetname");

    foreach(oobtrigger in level.outofboundstriggers) {
      oobtrigger delete();
    }

    var_a36292f447818455 = getnoentvolumearray("noent_volume_minimap", #classname);

    foreach(var_446c53515f292724 in var_a36292f447818455) {
      if(var_446c53515f292724.script_noteworthy == function_3cab43ab9573d4c5()) {
        level.var_c713cbe31924120f = var_446c53515f292724;
      }
    }

    if(isDefined(level.var_c713cbe31924120f)) {
      var_501d3276508e82b3 = level.var_c713cbe31924120f.origin;
      var_3ab159df18cc6d50 = 1950;
      var_905f59f832d4d1e7 = 1060;
      var_89f2f4ff38dade9d = 12288;
      var_e9a291ad02cefa7b = 12288;
      var_84d694dd9948117c = 1200;
      var_f6910d4bcc791ce8 = 6144;
      centerx = var_501d3276508e82b3[0];
      centery = var_501d3276508e82b3[1];
      var_985189fcf995cb9b = var_501d3276508e82b3[2];
      var_6f351dda2c8394b5 = (centerx - var_3ab159df18cc6d50 - var_e9a291ad02cefa7b / 2, centery, var_985189fcf995cb9b);
      var_49955c39ec78d295 = (var_e9a291ad02cefa7b / 2, var_905f59f832d4d1e7 + var_e9a291ad02cefa7b / 2, var_89f2f4ff38dade9d / 2);
      level.var_89f8cd344f77262e = spawn("trigger_box", var_6f351dda2c8394b5, 0, var_49955c39ec78d295, var_49955c39ec78d295);
      level.var_89f8cd344f77262e.targetname = "OutOfBounds";
      var_27dc670d5e3e3894 = (centerx + var_3ab159df18cc6d50 + var_e9a291ad02cefa7b / 2, centery, var_985189fcf995cb9b);
      var_a6384270c00eac8c = (var_e9a291ad02cefa7b / 2, var_905f59f832d4d1e7 + var_e9a291ad02cefa7b / 2, var_89f2f4ff38dade9d / 2);
      level.var_5bd5d65fd734faa3 = spawn("trigger_box", var_27dc670d5e3e3894, 0, var_a6384270c00eac8c, var_a6384270c00eac8c);
      level.var_5bd5d65fd734faa3.targetname = "OutOfBounds";
      var_d26e93b52ea1c6b7 = (centerx, centery + var_905f59f832d4d1e7 + var_e9a291ad02cefa7b / 2, var_985189fcf995cb9b);
      var_b980b6c1ab38e9b = (var_3ab159df18cc6d50 + var_e9a291ad02cefa7b / 2, var_e9a291ad02cefa7b / 2, var_89f2f4ff38dade9d / 2);
      level.var_9f5630c720881f86 = spawn("trigger_box", var_d26e93b52ea1c6b7, 0, var_b980b6c1ab38e9b, var_b980b6c1ab38e9b);
      level.var_9f5630c720881f86.targetname = "OutOfBounds";
      var_e7a6e23b454e30b7 = (centerx, centery - var_905f59f832d4d1e7 - var_e9a291ad02cefa7b / 2, var_985189fcf995cb9b);
      var_1e6186e45b45e89b = (var_3ab159df18cc6d50 + var_e9a291ad02cefa7b / 2, var_e9a291ad02cefa7b / 2, var_89f2f4ff38dade9d / 2);
      level.var_2b471c084e608118 = spawn("trigger_box", var_e7a6e23b454e30b7, 0, var_1e6186e45b45e89b, var_1e6186e45b45e89b);
      level.var_2b471c084e608118.targetname = "OutOfBounds";
      var_c129587e218f6a43 = (centerx, centery, var_985189fcf995cb9b + var_84d694dd9948117c + var_f6910d4bcc791ce8 / 2);
      var_6494ec946b1b1e4f = (var_3ab159df18cc6d50, var_905f59f832d4d1e7, var_f6910d4bcc791ce8 / 2);
      level.var_d14ef6c0393c5612 = spawn("trigger_box", var_c129587e218f6a43, 0, var_6494ec946b1b1e4f, var_6494ec946b1b1e4f);
      level.var_d14ef6c0393c5612.targetname = "OutOfBounds";
    }

    level.outofboundstriggers = getEntArray("OutOfBounds", "targetname");
  }
}

function private function_368d31ccf346f27b(index, combinations) {
  var_28e7f1e6be4880bb = {};
  var_28e7f1e6be4880bb.label = hashcat(#"multi_arena_map_", index);
  var_28e7f1e6be4880bb.id = index;

  if(combinations && index < combinations.size) {
    var_28e7f1e6be4880bb.var_e74973c8b9b78c5a = combinations[index].var_d977770e99319e7f;
    var_28e7f1e6be4880bb.var_e0d84c67f62c8c93 = {};
    var_28e7f1e6be4880bb.var_e0d84c67f62c8c93.var_439f8ce84a3c8038 = combinations[index].var_ff18935cac4a96b5;
    var_28e7f1e6be4880bb.var_e0d84c67f62c8c93.var_e794fff52a9443b0 = combinations[index].var_3853116907bbe319;
    var_28e7f1e6be4880bb.var_e0d84c67f62c8c93.var_fea14f4ef480775b = combinations[index].var_f568b807dbee87fc;
  }

  return var_28e7f1e6be4880bb;
}

function private function_a07ebbd58e1f4a7f(var_f93decba89bad505, randomize, var_ac4ea5562756ef1d, combinations) {
  if(is_enabled()) {
    return;
  }

  game[#"hash_4ea6dfc8e7bb2936"] = {};
  game[#"hash_4ea6dfc8e7bb2936"].var_5c67cebb0143ea81 = [];
  game[#"hash_4ea6dfc8e7bb2936"].index = 0;
  game[#"hash_4ea6dfc8e7bb2936"].origins = [];

  if(level.mapinfobundle.mapname == "mp_rex_actionpark_arena_test_2") {
    var_28e7f1e6be4880bb = function_368d31ccf346f27b(var_ac4ea5562756ef1d, combinations);
    game[#"hash_4ea6dfc8e7bb2936"].var_5c67cebb0143ea81[game[#"hash_4ea6dfc8e7bb2936"].var_5c67cebb0143ea81.size] = var_28e7f1e6be4880bb;
    var_28e7f1e6be4880bb = function_368d31ccf346f27b(var_ac4ea5562756ef1d + 1, combinations);
    game[#"hash_4ea6dfc8e7bb2936"].var_5c67cebb0143ea81[game[#"hash_4ea6dfc8e7bb2936"].var_5c67cebb0143ea81.size] = var_28e7f1e6be4880bb;
    var_28e7f1e6be4880bb = function_368d31ccf346f27b(var_ac4ea5562756ef1d + 4, combinations);
    game[#"hash_4ea6dfc8e7bb2936"].var_5c67cebb0143ea81[game[#"hash_4ea6dfc8e7bb2936"].var_5c67cebb0143ea81.size] = var_28e7f1e6be4880bb;
    var_28e7f1e6be4880bb = function_368d31ccf346f27b(var_ac4ea5562756ef1d + 2, combinations);
    game[#"hash_4ea6dfc8e7bb2936"].var_5c67cebb0143ea81[game[#"hash_4ea6dfc8e7bb2936"].var_5c67cebb0143ea81.size] = var_28e7f1e6be4880bb;
    var_28e7f1e6be4880bb = function_368d31ccf346f27b(var_ac4ea5562756ef1d + 3, combinations);
    game[#"hash_4ea6dfc8e7bb2936"].var_5c67cebb0143ea81[game[#"hash_4ea6dfc8e7bb2936"].var_5c67cebb0143ea81.size] = var_28e7f1e6be4880bb;
    var_28e7f1e6be4880bb = function_368d31ccf346f27b(var_ac4ea5562756ef1d + 5, combinations);
    game[#"hash_4ea6dfc8e7bb2936"].var_5c67cebb0143ea81[game[#"hash_4ea6dfc8e7bb2936"].var_5c67cebb0143ea81.size] = var_28e7f1e6be4880bb;
    game[#"hash_4ea6dfc8e7bb2936"].var_21f3174a42b28792 = 1;
    return;
  }

  var_9e5b9f521d3fe285 = getdvarint(@ "hash_2e6e24fa707c7726", -1);

  if(var_9e5b9f521d3fe285 >= var_ac4ea5562756ef1d && var_9e5b9f521d3fe285 < var_f93decba89bad505) {
    var_28e7f1e6be4880bb = function_368d31ccf346f27b(var_9e5b9f521d3fe285, combinations);
    game[#"hash_4ea6dfc8e7bb2936"].var_5c67cebb0143ea81[game[#"hash_4ea6dfc8e7bb2936"].var_5c67cebb0143ea81.size] = var_28e7f1e6be4880bb;
  } else {
    var_a4901fd5f6b3a54f = getdvarint(@ "hash_b90f2003057e000d", 0);
    var_a46d0dd5f68d3601 = getdvarint(@ "hash_b8ec0a03055787f3", 2147483647);

    if(var_a4901fd5f6b3a54f > var_a46d0dd5f68d3601) {
      assertmsg("<dev string:x1b1>");
      var_a4901fd5f6b3a54f = var_a46d0dd5f68d3601;
    }

    var_ca1966f1998da4d7 = var_ac4ea5562756ef1d;
    var_f44dc071b13e63b6 = var_ac4ea5562756ef1d + var_f93decba89bad505;
    var_a4901fd5f6b3a54f = int(clamp(var_a4901fd5f6b3a54f, var_ca1966f1998da4d7, var_f44dc071b13e63b6 - 1));
    var_a46d0dd5f68d3601 = int(clamp(var_a46d0dd5f68d3601, var_ca1966f1998da4d7, var_f44dc071b13e63b6));

    for(i = var_a4901fd5f6b3a54f; i < var_a46d0dd5f68d3601; i++) {
      var_28e7f1e6be4880bb = function_368d31ccf346f27b(i, combinations);
      game[#"hash_4ea6dfc8e7bb2936"].var_5c67cebb0143ea81[game[#"hash_4ea6dfc8e7bb2936"].var_5c67cebb0143ea81.size] = var_28e7f1e6be4880bb;
    }
  }

  if(randomize) {
    game[#"hash_4ea6dfc8e7bb2936"].var_5c67cebb0143ea81 = function_9edee49a53f1d359(game[#"hash_4ea6dfc8e7bb2936"].var_5c67cebb0143ea81);
    game[#"hash_4ea6dfc8e7bb2936"].randomize = 1;
  }
}

function private function_9edee49a53f1d359(var_5c67cebb0143ea81) {
  logstring("<dev string:x24>" + "<dev string:x222>" + "<dev string:x85>" + "<dev string:x250>");

  var_93362842123b94f4 = [];
  var_7c155525d614d12c = [];

  foreach(var_28e7f1e6be4880bb in var_5c67cebb0143ea81) {
    var_93362842123b94f4 = arraycombineunique(var_93362842123b94f4, [var_28e7f1e6be4880bb.var_e0d84c67f62c8c93.var_e794fff52a9443b0]);

    if(!isDefined(var_7c155525d614d12c[var_28e7f1e6be4880bb.var_e0d84c67f62c8c93.var_e794fff52a9443b0])) {
      var_7c155525d614d12c[var_28e7f1e6be4880bb.var_e0d84c67f62c8c93.var_e794fff52a9443b0] = [];
    }

    var_7c155525d614d12c[var_28e7f1e6be4880bb.var_e0d84c67f62c8c93.var_e794fff52a9443b0][var_7c155525d614d12c[var_28e7f1e6be4880bb.var_e0d84c67f62c8c93.var_e794fff52a9443b0].size] = var_28e7f1e6be4880bb;
  }

  var_749ff20de8e46659 = int(var_93362842123b94f4.size * 0.66);
  assert(var_749ff20de8e46659 > 0, "<dev string:x26c>");
  var_f1cb76c02c713f87 = utility::queue_create(var_749ff20de8e46659);
  var_89c31eb6d606c334 = [];

  while(var_93362842123b94f4.size > 0 && var_89c31eb6d606c334.size < var_5c67cebb0143ea81.size) {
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
    var_28e7f1e6be4880bb = var_47c2714f2fab7657[random_index];
    var_47c2714f2fab7657[random_index] = undefined;

    if(isint(random_index)) {
      function_cdc669dbc8ea2101(var_47c2714f2fab7657);
    }

    var_89c31eb6d606c334[var_89c31eb6d606c334.size] = var_28e7f1e6be4880bb;

    if(var_47c2714f2fab7657.size == 0) {
      var_7c155525d614d12c[var_7f095744c731ab4f] = undefined;
    } else {
      utility::queue_enqueue(var_f1cb76c02c713f87, var_7f095744c731ab4f);
    }

    debug_string = "<dev string:x2a9>" + var_28e7f1e6be4880bb.id;
    debug_string += "<dev string:x2ae>" + var_28e7f1e6be4880bb.var_e0d84c67f62c8c93.var_439f8ce84a3c8038;
    debug_string += "<dev string:x2b7>" + var_28e7f1e6be4880bb.var_e0d84c67f62c8c93.var_e794fff52a9443b0;
    debug_string += "<dev string:x2c2>" + var_28e7f1e6be4880bb.var_e0d84c67f62c8c93.var_fea14f4ef480775b;

    logstring("<dev string:x24>" + "<dev string:x222>" + "<dev string:x85>" + debug_string);
  }

  logstring("<dev string:x24>" + "<dev string:x222>" + "<dev string:x85>" + var_89c31eb6d606c334.size + "<dev string:x2cc>");

  return var_89c31eb6d606c334;
}

function private function_fbbab3f465b33c89() {
  logstring("<dev string:x24>" + "<dev string:x2df>" + "<dev string:x85>" + "<dev string:x30f>");

  if(!is_enabled()) {
    return false;
  }

  roundsPerComboCycle = getmatchrulesdata("actionParkData", "roundsPerComboCycle");

  if(roundsPerComboCycle == 0 || game["roundsPlayed"] % roundsPerComboCycle != 0) {
    return false;
  }

  return !level.var_602d6b67e5340ddf;
}

function private function_e480f810b58b51b() {
  if(!is_enabled()) {
    return;
  }

  var_cb9b35cb1b6048bf = [];

  if(level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) {
    flags::function_b0491bb92d5acbb6("gaminstanceDataSet");

    foreach(index in namespace_21da256f336c698f::function_332ac4c4192d950a()) {
      var_cb9b35cb1b6048bf[var_cb9b35cb1b6048bf.size] = function_3cab43ab9573d4c5(index);
    }
  } else {
    var_cb9b35cb1b6048bf[0] = function_3cab43ab9573d4c5();
  }

  var_2fc31b7b80053b25 = getEntArray();

  var_aef2a65aaf122c8e = var_2fc31b7b80053b25.size;
  var_d4ad04bf539986a0 = 0;

  foreach(entity in var_2fc31b7b80053b25) {
    if(!isDefined(entity.script_noteworthy)) {
      continue;
    }

    if(!issubstr(entity.script_noteworthy, "multi_arena_map_")) {
      continue;
    }

    if(entity.classname == "mp_global_intermission") {
      game[#"hash_4ea6dfc8e7bb2936"].origins[getxhash(entity.script_noteworthy)] = entity.origin;
    }

    if(!arraycontains(var_cb9b35cb1b6048bf, getxhash(entity.script_noteworthy))) {
      entity delete();

      var_d4ad04bf539986a0++;
    }
  }

  logstring("<dev string:x24>" + "<dev string:x339>" + "<dev string:x85>" + "<dev string:x36c>" + var_d4ad04bf539986a0 + "<dev string:x375>" + var_aef2a65aaf122c8e + "<dev string:x37e>");
}

function private function_c0ff57857e157d07(params) {
  if(!is_enabled()) {
    return params.spawnpointlist;
  }

  if(isDefined(params.instanceid)) {
    arenaindex = namespace_21da256f336c698f::function_ba7d3c5c3b78a1b4(params.instanceid);
    var_aa5ff8b29b1a8b36 = function_3cab43ab9573d4c5(arenaindex);
  } else {
    var_aa5ff8b29b1a8b36 = function_3cab43ab9573d4c5();
  }

  var_95ada10030c96596 = [];

  var_918f75af4f825b9a = params.spawnpointlist.size;
  var_92894287a1cd3c34 = var_918f75af4f825b9a;

  var_53f6a93742068644 = getdvarint(@ "hash_aa140b40b98dd311", 3500);
  var_53f6a93742068644 *= var_53f6a93742068644;

  foreach(spawnpoint in params.spawnpointlist) {
    if(!isDefined(spawnpoint.script_noteworthy)) {
      continue;
    }

    if(getxhash(spawnpoint.script_noteworthy) == var_aa5ff8b29b1a8b36) {
      if(distance2dsquared(spawnpoint.origin, level.var_545cb88c1a6ca273.origin) > var_53f6a93742068644) {
        logstring("<dev string:x24>" + "<dev string:x389>" + "<dev string:x85>" + "<dev string:x3b9>" + spawnpoint.origin + "<dev string:x3ca>" + getxhashsourcename(var_aa5ff8b29b1a8b36) + "<dev string:x3da>" + level.var_545cb88c1a6ca273.origin);
      } else {
        if(!isDefined(var_95ada10030c96596)) {
          var_95ada10030c96596 = [];
        }

        var_95ada10030c96596[var_95ada10030c96596.size] = spawnpoint;
      }

      var_92894287a1cd3c34--;
    }
  }

  logstring("<dev string:x24>" + "<dev string:x389>" + "<dev string:x85>" + "<dev string:x36c>" + var_92894287a1cd3c34 + "<dev string:x375>" + var_918f75af4f825b9a + "<dev string:x3ec>");

  return var_95ada10030c96596;
}

function private function_38d1dd5b72ed4f4c(params) {
  function_b3c1081ea73035b(self);
}

function private function_2d800fdb20cae045() {
  var_132b5ce8a4725293 = getdvarint(@ "hash_2dad5e89223d52c3", 0) == 0;

  foreach(player in level.players) {
    if(var_132b5ce8a4725293) {
      function_b3c1081ea73035b(player);
      continue;
    }

    player function_e0711492511cb04f();
  }
}

function private function_b3c1081ea73035b(player) {
  var_e74973c8b9b78c5a = function_c745dd04405362fb();

  if(level.var_602d6b67e5340ddf) {
    var_9a6acf77c9fbb06d = function_ae163002de33c76d(player.instanceid);
    player setadditionalstreamposuntilcleared(var_9a6acf77c9fbb06d);
    player function_da9eb65a82a157bb([var_e74973c8b9b78c5a], #"hash_cd6cf7380f3d5634");
    return;
  }

  player setallstreamloaddist(10000);
  player function_11c632b7fbb6a0e7(#"hash_630dceaa6f488b60");
  player function_e0711492511cb04f();
  player function_da9eb65a82a157bb([var_e74973c8b9b78c5a], #"hash_1712763f03332516");
}

function private function_4f0bfdee1b707288() {
  self notify("2fedf77dea680725");
  self endon("2fedf77dea680725");
  level endon(#"game_ended");
  var_1183b2b264c61bb6 = getdvarint(@ "hash_2dad5e89223d52c3", 0) == 0;

  while(true) {
    var_132b5ce8a4725293 = getdvarint(@ "hash_2dad5e89223d52c3", 0) == 0;

    if(var_132b5ce8a4725293 != var_1183b2b264c61bb6) {
      function_2d800fdb20cae045();
      var_1183b2b264c61bb6 = var_132b5ce8a4725293;
    }

    wait 1;
  }
}

# /