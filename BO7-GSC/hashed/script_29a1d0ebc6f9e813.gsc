/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_29a1d0ebc6f9e813.gsc
**********************************************/

#using script_3c8ea7f78632414c;
#using script_3ceee332bf1eaf4b;
#using scripts\mp\structspawnconfig.gsc;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using scripts\common\scriptable;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\loot\common_item;

#namespace br_breakable_loot_cache;

function autoexec init() {
  if(!getdvarint(@ "hash_50661a2e735c4ff4", 1)) {
    return;
  }

  if(getdvarint(@ "scr_ssc_enabled", 1)) {
    utility::flag_wait("ssc_initialized");
    structspawnconfig::function_7418a260adaec05("breakable_cache", &function_139d58d75da4222);
    structspawnconfig::function_8c0a09968efe9138("breakable_cache", &function_8104420d7fe7348b);
    structspawnconfig::function_36050499b5f48983("breakable_cache", &function_2581b0af6a936ab1);
    br_circle::registercirclecallbacks(19, &dangercircletick, &dangermulticircletick);
  }
}

function function_139d58d75da4222(structname) {
  allspawnlocations = utility::getStructArray(structname, "targetname");
  return allspawnlocations;
}

function function_8104420d7fe7348b(structname, cachestruct) {
  if(!isDefined(level.var_166e2370c66f5fb6)) {
    level.var_166e2370c66f5fb6 = [];
  }

  level.var_166e2370c66f5fb6[level.var_166e2370c66f5fb6.size] = cachestruct;
  return cachestruct;
}

function function_2581b0af6a936ab1(structname) {
  level endon(#"game_ended");
  utility::flag_wait("br_prematchEnded");
  waitframe();

  if(!isDefined(level.var_166e2370c66f5fb6) || level.var_166e2370c66f5fb6.size == 0) {
    return;
  }

  foreach(cachestruct in level.var_166e2370c66f5fb6) {
    function_3bc34aa2066b18e1(cachestruct);
  }

  scriptable::scriptable_adddamagedcallback(&function_71d0fffa1fa44929);
  level.var_da7a5ba26e49d7de = throttle::throttle_initialize_gate("br_breakable_cache_restock", 2, level.framedurationseconds);
  thread function_41a5e1ee9aa11c43();
}

function function_41a5e1ee9aa11c43() {
  level waittill(#"hash_f68c476314315946");

  if(!isDefined(level.var_1596b10e3ae45c5c) || level.var_1596b10e3ae45c5c.size == 0) {
    return;
  }

  foreach(cache in level.var_1596b10e3ae45c5c) {
    if(isDefined(cache)) {
      cache pickups::deletescriptableinstance(1);
    }
  }
}

function function_3bc34aa2066b18e1(cachestruct) {
  if(!isDefined(level.var_1596b10e3ae45c5c)) {
    level.var_1596b10e3ae45c5c = [];
  }

  cache = spawncachesinglebase(cachestruct.origin, cachestruct.angles);
  level.var_1596b10e3ae45c5c[level.var_1596b10e3ae45c5c.size] = cache;
}

function spawncachesinglebase(origin, angles) {
  cache = spawnscriptable("br_breakable_loot_cache", origin, angles);
  cache setscriptablepartstate("base", "visible");
  return cache;
}

function function_9175b4f5270c16b9() {
  self notify(#"hash_cf9586accaa1d8b5");
  self endon(#"hash_cf9586accaa1d8b5");

  if(!isDefined(level.var_166e2370c66f5fb6)) {
    return;
  }

  var_7ba3e8b6c175c7af = level.var_1596b10e3ae45c5c;

  foreach(cachestruct in level.var_166e2370c66f5fb6) {
    throttle::function_793863e476bf1524(level.var_da7a5ba26e49d7de);

    if(var_7ba3e8b6c175c7af.size > 0) {
      var_b4ee197b037f1afe = function_c44b31a67523b336(var_7ba3e8b6c175c7af, cachestruct.origin, 40, 0);

      if(var_b4ee197b037f1afe.size > 0) {
        continue;
      }
    }

    function_3bc34aa2066b18e1(cachestruct);
  }
}

function function_71d0fffa1fa44929(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  cache = instance;

  if(!isDefined(cache) || cache.type != "br_breakable_loot_cache") {
    return;
  }

  level thread function_5a73c31f2dd6ccdc(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname);
}

function function_5a73c31f2dd6ccdc(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  cache = instance;
  waittillframeend();

  if(eattacker vehicle::is_vehicle()) {
    eattacker = eattacker.owner;
  }

  if(!isDefined(eattacker)) {
    return;
  }

  if(!isDefined(cache)) {
    level.var_1596b10e3ae45c5c = function_5713d46873b29625(level.var_1596b10e3ae45c5c);
    return;
  }

  if(common_item::items_isenabled()) {
    var_f67995529827f79 = common_cache::function_73fc13f2febd3a2("br_breakable_cache");

    if(isDefined(var_f67995529827f79.spawnlistname) && isDefined(var_f67995529827f79.spawncount)) {
      cachespawnlist = var_f67995529827f79.spawnlistname;
      spawncount = var_f67995529827f79.spawncount;
      spawnoptions = common_item::function_65c7b093a7001815(instance.origin, instance.angles);
      common_item::function_38cde6a6acb68ea6(cachespawnlist, spawncount, spawnoptions);
      eattacker thread points::doscoreevent(#"br_cacheopen");
    }
  }

  cache function_1ce0386e1f4170fa();
}

function private scriptablehide() {
  cache = self;
  cache setscriptablepartstate("base", "dead");
  cache function_1ce0386e1f4170fa();
}

function private function_1ce0386e1f4170fa() {
  level endon(#"game_ended");
  self endon(#"death");
  level.var_1596b10e3ae45c5c = arrayremove(level.var_1596b10e3ae45c5c, self);
  waitframe();
  self freescriptable();
}

function dangercircletick(dangercircleorigin, dangercircleradius, thresholdradius) {
  if(!level.var_1596b10e3ae45c5c || level.var_1596b10e3ae45c5c.size == 0) {
    br_circle::function_e441e2dbc58966e8(19);
    return;
  }

  var_38121c1776b71ce3 = function_c44b31a67523b336(level.var_1596b10e3ae45c5c, dangercircleorigin, dangercircleradius + thresholdradius, 1);

  foreach(cache in var_38121c1776b71ce3) {
    cache thread scriptablehide();
  }
}

function private dangermulticircletick() {
  if(br_circle_util::function_7c3401c47d505872() == 1) {
    dangercircleorigin = br_circle::getdangercircleorigin();
    dangercircleradius = br_circle::getdangercircleradius();
    dangercircletick(dangercircleorigin, dangercircleradius, level.var_ea96217a33eb6457);
    return;
  }

  if(!level.var_1596b10e3ae45c5c || level.var_1596b10e3ae45c5c.size == 0) {
    br_circle::function_e441e2dbc58966e8(19);
    return;
  }

  foreach(cache in level.var_1596b10e3ae45c5c) {
    if(br_circle_util::ispointinmulticircledanger(cache.origin, level.var_ea96217a33eb6457)) {
      cache thread scriptablehide();
    }
  }
}