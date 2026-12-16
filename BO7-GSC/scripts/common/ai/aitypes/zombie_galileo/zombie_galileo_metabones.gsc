/*********************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_galileo\zombie_galileo_metabones.gsc
*********************************************************************************/

#using scripts\common\metabone;

#namespace zombie_galileo_metabones;

function autoexec main() {
  metabone::function_cd947f1a3391c065("zombie_galileo", &on_metabone_destroyed);
}

function function_a65462969ca9f506() {
  level.var_ebdd7f5c86437212 = metabone::function_30d906ccb9fe2142();
}

function function_db82cd1d362b32bd() {
  var_37ab185f5c5d6c0a = metabone::function_30d906ccb9fe2142();

  foreach(metabone_name in level.var_ebdd7f5c86437212) {
    var_37ab185f5c5d6c0a = arrayremove(var_37ab185f5c5d6c0a, metabone_name);
    self setscriptablepartstate(metabone_name, "armored");
  }

  foreach(metabone_name in var_37ab185f5c5d6c0a) {
    metabone::function_169ab69956ed127(metabone_name, 0);
  }
}

function private on_metabone_destroyed(params) {
  function_6f9f3a371b224bac(params.metabone_name);
}

function private function_6f9f3a371b224bac(metabone_name) {
  if(self getscriptablehaspart(metabone_name)) {
    self setscriptablepartstate(metabone_name, "exposed");
    metabone::set_metabone_state(metabone_name, "exposed");
    level.var_ebdd7f5c86437212 = arrayremove(level.var_ebdd7f5c86437212, metabone_name);
    return;
  }

  assertmsg("<dev string:x24>" + metabone_name);
}