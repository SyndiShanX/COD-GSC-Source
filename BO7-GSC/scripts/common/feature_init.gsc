/*******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\feature_init.gsc
*******************************************/

#namespace feature_init;

function function_ad79f973e2bd4636(key, initcallback, dependencies) {
  if(!isDefined(level.initlist)) {
    level.initlist = [];
  }

  if(isDefined(level.initlist[key])) {
    assertmsg("<dev string:x24>" + key);
    return;
  }

  if(isDefined(dependencies) && !isarray(dependencies)) {
    dependencies = [dependencies];
  }

  initdata = spawnStruct();
  initdata.callback = initcallback;
  initdata.dependencies = dependencies;
  level.initlist[key] = initdata;

  function_45a468a1b002d10c(key);
}

function processinitlist() {
  if(!isDefined(level.initlist)) {
    return;
  }

  level.initcount = 0;
  level.var_f534d6df1fb0cbb4 = [];

  foreach(key, initdata in level.initlist) {
    function_84adc5c425524feb(key);

    callinitfunction(key, initdata);
  }

  level.initcount = undefined;
}

function private function_769527dc7dcdb21a(key) {
  if(!isDefined(level.initlist[key])) {
    return;
  }

  function_84adc5c425524feb(key);

  callinitfunction(key, level.initlist[key]);
  level.initlist[key] = undefined;
}

function private callinitfunction(key, initdata) {
  if(!isDefined(initdata.callback)) {
    assertmsg("<dev string:x62>" + key);
    return;
  }

  cancall = function_87cace81bb7c856b(key, initdata);

  if(!cancall) {
    return;
  }

  level[[initdata.callback]]();
  level.var_f534d6df1fb0cbb4[key] = 1;
  level.initcount++;
}

function private function_87cace81bb7c856b(key, initdata) {
  if(!isDefined(initdata.dependencies)) {
    return true;
  }

  foreach(dependency in initdata.dependencies) {
    if(!level.var_f534d6df1fb0cbb4[dependency]) {
      assertmsg("<dev string:x91>" + key + "<dev string:xc6>" + dependency);
      return false;
    }
  }

  return true;
}

function function_f80239852101a07c() {
  if(isDefined(level.var_dd109c82134a26dd) && isfunction(level.var_dd109c82134a26dd.init)) {
    [[level.var_dd109c82134a26dd.init]]();
  }
}

function function_45a468a1b002d10c(key) {
  println("<dev string:xee>" + level.initlist.size - 1 + "<dev string:xfe>" + key);
}

function function_84adc5c425524feb(key) {
  println("<dev string:xee>" + level.initcount + "<dev string:x11f>" + key);
}

# /