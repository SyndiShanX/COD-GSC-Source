/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4e799892aa6878b1.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_30a611dc97bb45c;
#using scripts\mp\structspawnconfig.gsc;
#using scripts\mp\loot\common_item_database.gsc;
#using scripts\common\utility;
#using scripts\mp\flags;
#using scripts\mp\loot\common_item;

#namespace namespace_7a356570d87c3c16;

function init() {
  if(!getdvarint(@ "hash_2bd08bfff808053a", 1) || !getdvarint(@ "scr_ssc_enabled", 1)) {
    return;
  }

  function_44e3ccf970763fcd();

  utility::callsharedfunc(#"staged_items_debug", #"init_debug");
  utility::callsharedfunc(#"staged_items_debug", #"hash_3cb77d76691c1485");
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
    assertmsg("<dev string:x24>" + scriptable + "<dev string:x45>");
    return;
  }

  itembundle = getscriptbundle(itembundlename);

  if(!isDefined(itembundle)) {
    assertmsg("<dev string:x66>" + scriptable);
    return;
  }

  if(!function_38e12bb816cd39a4(itembundle, itembundlename)) {
    assertmsg("<dev string:xa1>" + scriptable + "<dev string:xc2>" + level.commonitem.var_f4a0cd0e44af4832 + "<dev string:x106>");
    return;
  }

  spawnoptions = common_item::function_bc5ff2958b71a708(var_ed3e809a549ab852.origin, var_ed3e809a549ab852.angles);
  spawnoptions.critical = 1;
  spawnoptions.staged = 1;
  scriptable = common_item::function_61c2c0251e742ffd(itembundle, undefined, spawnoptions);

  if(scriptable) {
    visiblestate = utility::callsharedfunc(#"staged_items", #"hash_11115aeb1542dcb9") ?? #"visible_staged_weapon";

    if(visiblestate && scriptable getscriptableparthasstate(scriptable.type, visiblestate)) {
      scriptable setscriptablepartstate(scriptable.type, visiblestate);
    }

    if(level.var_478e2a05269c0d46) {
      scriptable.var_35de80c7b58c9a95 = 1;
    }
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
      assertmsg("<dev string:x12f>" + loc.script_parameters + "<dev string:x13c>" + loc.areaswap_name + "<dev string:x15b>");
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