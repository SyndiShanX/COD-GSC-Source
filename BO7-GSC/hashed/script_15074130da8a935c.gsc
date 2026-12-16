/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_15074130da8a935c.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\structspawnconfig.gsc;
#using scripts\mp\loot\common_item_database.gsc;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\gasmask;
#using scripts\common\math;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\mp\flags;
#using scripts\mp\gametypes\br_bunker_utility;
#using scripts\mp\gametypes\br_pickups;
#using scripts\mp\loot\common_item;
#using scripts\mp\utility\debug;

#namespace namespace_7a356570d87c3c16;

function init(var_11ddf3e43aa50d97, var_71c94d55af81f98b, var_bc8440d18cdb0b34, spawnitemsratio) {
  if(getdvarint(@ "hash_2bd08bfff808053a", 1) && getdvarint(@ "scr_ssc_enabled", 1)) {
    var_a56c3c6b5bd927b5 = function_44e3ccf970763fcd();

    if(var_a56c3c6b5bd927b5) {
      assert(!isDefined(var_11ddf3e43aa50d97) && !isDefined(var_71c94d55af81f98b), "<dev string:x24>");
      return;
    }
  }

  init_debug(var_11ddf3e43aa50d97, var_71c94d55af81f98b);

  level waittill(#"prematch_over");

  if(!isDefined(level.brgametype)) {
    return;
  }

  level.stageditemsspawnthrottle = throttle::throttle_initialize("stagedItemsSpawnThrottle", 2, level.framedurationseconds, 16);

  if(getdvarint(@ "hash_22bdd6f7e2988733", 1) == 1) {
    if(isDefined(var_11ddf3e43aa50d97)) {
      level.brgametype.var_68629f99c73cc860 = getscriptbundle(var_11ddf3e43aa50d97);

      if(!isDefined(var_bc8440d18cdb0b34)) {
        var_bc8440d18cdb0b34 = getdvarfloat(@ "hash_c7995999ec4e8cf4", 0.6);
      }

      function_b35e8e616549c6d8(level.brgametype.var_68629f99c73cc860, var_bc8440d18cdb0b34);
    }
  }

  if(getdvarint(@ "hash_6f8a167abf7e11e0", 1) == 1) {
    if(isDefined(var_71c94d55af81f98b)) {
      var_6f52a5a96c337fe8 = getscriptbundle(var_71c94d55af81f98b);

      if(!isDefined(spawnitemsratio)) {
        spawnitemsratio = getdvarfloat(@ "hash_809ccd5453be062", 0.6);
      }

      function_b35e8e616549c6d8(var_6f52a5a96c337fe8, spawnitemsratio);
    }
  }
}

function function_b35e8e616549c6d8(var_6f52a5a96c337fe8, spawnratio) {
  if(!isDefined(var_6f52a5a96c337fe8)) {
    return;
  }

  var_2bf9eadd61d94110 = var_6f52a5a96c337fe8.var_40ba10300aa334b4;

  if(var_2bf9eadd61d94110.size == 0) {
    return;
  }

  totalspawns = math::round_float(spawnratio * var_2bf9eadd61d94110.size, 0, 0);
  spawnlist = [];
  spawnlistweight = 0;
  priorityspawns = 0;

  foreach(item in var_2bf9eadd61d94110) {
    if(item.forcespawn) {
      thread function_9d2dd66f2d2da9c5(item);
      priorityspawns++;
      continue;
    }

    spawnlist[spawnlist.size] = item;
    spawnlistweight += item.weight;
  }

  spawnlist = utility::array_randomize(spawnlist);

  for(i = priorityspawns; i < totalspawns; i++) {
    spawnitem = undefined;
    weighttarget = randomfloat(spawnlistweight);

    foreach(item in spawnlist) {
      weighttarget -= item.weight;

      if(weighttarget <= 0) {
        spawnitem = item;
        break;
      }
    }

    thread function_9d2dd66f2d2da9c5(spawnitem);
    spawnlistweight -= spawnitem.weight;
    spawnlist = arrayremove(spawnlist, item);
  }
}

function function_9d2dd66f2d2da9c5(stageditem) {
  if(!isDefined(stageditem)) {
    return;
  }

  var_ff8a64bbdcb0a928 = stageditem.var_e4d195d55f419770;

  if(!namespace_9d8e359c3b1041e5::function_a7918caa4f9819eb(var_ff8a64bbdcb0a928)) {
    return;
  }

  spawnpositions = stageditem.var_c1285968c167fdb;

  if(br_pickups::function_3d06a36003e339e4(var_ff8a64bbdcb0a928)) {
    count = undefined;
  } else if(br_pickups::isgasmask(var_ff8a64bbdcb0a928)) {
    count = gasmask::getmaxhealth(var_ff8a64bbdcb0a928);
  } else {
    count = br_bunker_utility::getitemcount(var_ff8a64bbdcb0a928);
  }

  randomspawnpos = randomint(spawnpositions.size);
  origin = function_1267d0eb5dcabedc(spawnpositions[randomspawnpos].spawnorigin);
  throttle::throttle_wait_in_queue(level.stageditemsspawnthrottle, stageditem);
  spawnoptions = common_item::function_65c7b093a7001815(origin);
  spawnoptions.critical = 1;
  scriptable = common_item::items_spawnitemfromscriptable(var_ff8a64bbdcb0a928, count, spawnoptions);
}

function function_1267d0eb5dcabedc(vector) {
  return (vector.x ?? 0, vector.y ?? 0, vector.z ?? 0);
}

function private function_44e3ccf970763fcd() {
  var_5b2cf4681042f093 = utility::getStructArray("staged_item", "script_noteworthy");
  var_d37fed4a867de20 = [];

  foreach(stageditem in var_5b2cf4681042f093) {
    var_4bacfc30939fc913 = stageditem.targetname;

    if(isDefined(var_4bacfc30939fc913)) {
      var_d37fed4a867de20 = arraycombineunique(var_d37fed4a867de20, [var_4bacfc30939fc913]);
    }
  }

  if(var_d37fed4a867de20.size == 0) {
    return false;
  }

  utility::flag_wait("ssc_initialized");

  foreach(var_4bacfc30939fc913 in var_d37fed4a867de20) {
    if(getdvarint(hashcat(@ "hash_ea224dc24c0b7e07", var_4bacfc30939fc913), 1)) {
      structspawnconfig::function_7418a260adaec05(var_4bacfc30939fc913, &function_25cd16d3f9a7e32);
      structspawnconfig::function_8c0a09968efe9138(var_4bacfc30939fc913, &function_4d95582da43898b3);
      structspawnconfig::function_36050499b5f48983(var_4bacfc30939fc913, &function_22c3b0628511d82b);
    }
  }

  return true;
}

function private function_4d95582da43898b3(structname, var_ed3e809a549ab852) {
  if(!isDefined(level.var_53ca2e0467fd5ffc)) {
    level.var_53ca2e0467fd5ffc = [];
  }

  if(!isDefined(level.var_53ca2e0467fd5ffc[structname])) {
    level.var_53ca2e0467fd5ffc[structname] = [];
  }

  level.var_53ca2e0467fd5ffc[structname][level.var_53ca2e0467fd5ffc[structname].size] = var_ed3e809a549ab852;
  return var_ed3e809a549ab852;
}

function private function_26061270b210b88b() {
  level.var_6282c384994f6c11 = [];
  assert(isDefined(level.commonitem.var_f4a0cd0e44af4832));
  var_16d763e03ef0bbc = getscriptbundlefieldvalues("itemspawnzonedef:" + level.commonitem.var_f4a0cd0e44af4832, [#"hash_ca6f316d7a8beef"]);

  if(!isDefined(var_16d763e03ef0bbc.var_88632f10666b4174)) {
    return;
  }

  var_5dc5600e6b578149 = getscriptbundlefieldvalues(hashcat(%"itemspawnlist:", var_16d763e03ef0bbc.var_88632f10666b4174), [#"itementries"]);

  if(!isDefined(var_5dc5600e6b578149.itementries)) {
    return;
  }

  foreach(item in var_5dc5600e6b578149.itementries) {
    if(!isDefined(item.itemspawnentry)) {
      continue;
    }

    level.var_6282c384994f6c11[item.itemspawnentry] = 1;
  }
}

function private function_38e12bb816cd39a4(itembundle, itembundlename) {
  if(!itembundle.baseweapon) {
    return true;
  }

  if(!level.var_6282c384994f6c11[itembundlename]) {
    return false;
  }

  return true;
}

function private function_83011eb4b8fb6343(var_ed3e809a549ab852) {
  if(!isDefined(var_ed3e809a549ab852.script_parameters)) {
    return;
  }

  scriptable = undefined;
  spawnlist = function_41bec0232e24ee41(var_ed3e809a549ab852.script_parameters, "itemspawnlist:");

  if(spawnlist != var_ed3e809a549ab852.script_parameters) {
    itemname = common_item::function_e36125b8d87d8baf(spawnlist, 1)[0];
    scriptable = getscriptbundlefieldvalue(itemname, #"scriptable");
  } else {
    scriptables = strtok(var_ed3e809a549ab852.script_parameters, " ");
    scriptable = utility::array_random(scriptables);
  }

  if(!isDefined(scriptable)) {
    return;
  }

  if(!namespace_9d8e359c3b1041e5::function_a7918caa4f9819eb(scriptable)) {
    return;
  }

  itembundlename = common_item_database::function_ca9ca606e66b5911(scriptable);

  if(!isDefined(itembundlename)) {
    assertmsg("<dev string:x6d>" + scriptable + "<dev string:x8e>");
    return;
  }

  itembundle = getscriptbundle(itembundlename);

  if(!isDefined(itembundle)) {
    assertmsg("<dev string:xaf>" + scriptable);
    return;
  }

  if(!function_38e12bb816cd39a4(itembundle, itembundlename)) {
    assertmsg("<dev string:xea>" + scriptable + "<dev string:x10b>" + level.commonitem.var_f4a0cd0e44af4832 + "<dev string:x14f>");
    return;
  }

  spawnoptions = common_item::function_bc5ff2958b71a708(var_ed3e809a549ab852.origin, var_ed3e809a549ab852.angles);
  spawnoptions.critical = 1;
  scriptable = common_item::function_61c2c0251e742ffd(itembundle, undefined, spawnoptions);

  if(isDefined(scriptable) && scriptable getscriptableparthasstate(scriptable.type, #"hash_f83f7d4eb7cb12d9")) {
    scriptable setscriptablepartstate(scriptable.type, #"hash_f83f7d4eb7cb12d9");
  }

  return var_ed3e809a549ab852;
}

function private function_22c3b0628511d82b(structname) {
  level endon(#"game_ended");
  flags::function_2f3408423ccc9b2e("prematch_fade_done");
  waitframe();

  if(!isDefined(level.var_53ca2e0467fd5ffc[structname]) || level.var_53ca2e0467fd5ffc[structname].size == 0) {
    return;
  }

  function_26061270b210b88b();

  uniquedebugcolor = (0, randomfloat(1), randomfloat(1));

  foreach(loc in level.var_53ca2e0467fd5ffc[structname]) {
    var_7e7ecf6d2277e522 = isDefined(loc.areaswap_name) && isDefined(loc.areaswap_state);

    if(var_7e7ecf6d2277e522 && !hasareaswap(loc.areaswap_name)) {
      assertmsg("<dev string:x178>" + loc.script_parameters + "<dev string:x185>" + loc.areaswap_name + "<dev string:x1a4>");
      continue;
    }

    if(var_7e7ecf6d2277e522) {
      statename = getareaswapstate(loc.areaswap_name);
      var_7e7ecf6d2277e522 = statename != getxhash(loc.areaswap_state);
    }

    if(var_7e7ecf6d2277e522) {
      function_5899b267b318c34e(loc, getxhash(loc.areaswap_name), getxhash(loc.areaswap_state));
    } else {
      function_83011eb4b8fb6343(loc);
    }

    if(getdvarint(@ "hash_61b94d31059f975", 0)) {
      thread debug::drawsphere(loc.origin, 128, 10000, uniquedebugcolor);
    }
  }

  if(isDefined(level.var_b611ad42e8b7548a)) {
    level thread function_8afdea0800fd8dba();
  }

  level.var_53ca2e0467fd5ffc[structname] = undefined;
  level.var_6282c384994f6c11 = undefined;
}

function private function_5899b267b318c34e(loc, areaswap_name, areaswap_state) {
  if(!isDefined(level.var_b611ad42e8b7548a)) {
    level.var_b611ad42e8b7548a = [];
  }

  if(!isDefined(level.var_b611ad42e8b7548a[areaswap_name])) {
    level.var_b611ad42e8b7548a[areaswap_name] = [];
  }

  if(!isDefined(level.var_b611ad42e8b7548a[areaswap_name][areaswap_state])) {
    level.var_b611ad42e8b7548a[areaswap_name][areaswap_state] = [];
  }

  level.var_b611ad42e8b7548a[areaswap_name][areaswap_state][level.var_b611ad42e8b7548a[areaswap_name][areaswap_state].size] = loc;
}

function private function_8afdea0800fd8dba() {
  level endon(#"game_ended");

  while(true) {
    level waittill(#"hash_4349cea485438144", areaswap_name, areaswap_state);

    if(isDefined(level.var_b611ad42e8b7548a[areaswap_name][areaswap_state])) {
      foreach(loc in level.var_b611ad42e8b7548a[areaswap_name][areaswap_state]) {
        function_83011eb4b8fb6343(loc);
      }

      level.var_b611ad42e8b7548a[areaswap_name][areaswap_state] = undefined;
    }
  }
}

function private function_25cd16d3f9a7e32(structname) {
  return utility::getStructArray(structname, "targetname");
}

function init_debug(var_11ddf3e43aa50d97, var_71c94d55af81f98b) {
  if(!isDefined(var_71c94d55af81f98b)) {
    return;
  }

  level.var_8818f0d84e34e2bb = spawnStruct();
  level.var_8818f0d84e34e2bb.staged_item_bundle = getscriptbundle(var_71c94d55af81f98b);
  devgui::function_9082edeb5db93280("<dev string:x1bb>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1cc>", "<dev string:x1dc>", &function_81a3dd1c9bf48a25);
  devgui::function_77df7fe7dd273e10();
}

function function_81a3dd1c9bf48a25() {
  if(level.var_8818f0d84e34e2bb.debug_active) {
    level.var_8818f0d84e34e2bb.debug_active = undefined;
    level notify(#"hash_e56e726aa5259eb1");
    return;
  }

  level.var_8818f0d84e34e2bb.debug_active = 1;

  if(isDefined(level.var_8818f0d84e34e2bb.staged_item_bundle.var_40ba10300aa334b4)) {
    var_2bf9eadd61d94110 = level.var_8818f0d84e34e2bb.staged_item_bundle.var_40ba10300aa334b4;

    foreach(item in var_2bf9eadd61d94110) {
      spawn_positions = item.var_c1285968c167fdb;
      debug_origin = function_1267d0eb5dcabedc(spawn_positions[0].spawnorigin);
      debug_str = item.var_e4d195d55f419770 + "<dev string:x203>" + debug_origin;
      debug::print3d(debug_origin, debug_str, (1, 0, 1), undefined, "<dev string:x205>", undefined, 1, 0.2);
    }
  }
}

# /