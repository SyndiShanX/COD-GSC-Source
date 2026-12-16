/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7a53ddb7df5cd06.gsc
*********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\common\callbacks;
#using scripts\common\powerups;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_b1797f4171ca4f10;

function autoexec main() {
  if(getdvarint(@ "hash_7bb53daa26b41b60", 0)) {
    return;
  }

  init();
}

function init() {
  powerups::register_powerup("loot_master", &function_6638234b060fb05d);
  level callback::add("lootcache_looted", &function_e6f3970223d386dc);
  level.var_2db504e5beb73396 = getdvarint(@ "hash_68e9b8d89e502dcf", 100);
  level.var_81cb0fc51674f5ba = getdvarint(@ "hash_2d46605c811f73eb", 30);
}

function function_6638234b060fb05d(str_powerup, ent_powerup) {
  var_18bd5ce3edc41956 = powerups::function_d9e236f6cd5a99a4(str_powerup);

  foreach(player in var_18bd5ce3edc41956) {
    player thread function_96c1303278cb0d77();
  }
}

function function_96c1303278cb0d77(n_lifetime) {
  self notify(#"powerup_loot_master");
  self endon(#"powerup_loot_master");
  self endon(#"disconnect");
  level endon(#"game_ended");
  self.var_70d0384ed60e64f7 = 1;

  if(!isDefined(n_lifetime)) {
    n_lifetime = powerups::function_f379817a62e3850c("loot_master");
  }

  thread namespace_9d8e359c3b1041e5::showpoweruphudsharedfunc("loot_master", n_lifetime);
  utility::waittill_any_timeout(n_lifetime, "end_powerup_loot_master", "death");
  function_fb826031718b1621();
}

function function_fb826031718b1621() {
  self.var_70d0384ed60e64f7 = undefined;
  self notify(#"end_powerup_loot_master");
}

function function_e6f3970223d386dc(params) {
  if(params.player.var_29a41377838fcaef) {
    return;
  }

  if(params.cacheinstance.type != "br_loot_cache" && params.cacheinstance.type != "br_loot_cache_lege" && params.cacheinstance.type != "br_reusable_loot_cache") {
    return;
  }

  if(params.player.var_70d0384ed60e64f7) {
    roll = randomint(100);
    thread function_5c5a1700f8da6ac(params.player, "powerup_sat_loot_master_cache_fx", params.cacheinstance, 5);

    if(roll < level.var_2db504e5beb73396) {
      wait 0.5;
      s_spawn = spawnStruct();
      s_spawn.origin = params.cacheinstance.origin + anglestoleft(params.cacheinstance.angles + (0, 20, 0)) * 30;
      s_spawn.angles = (0, randomint(360), 0);
      var_f67995529827f79 = common_cache::function_73fc13f2febd3a2("br_loot_cache_loot_master");

      if(isDefined(var_f67995529827f79.spawnlist) && isDefined(var_f67995529827f79.spawncount)) {
        spawnoptions = common_item::function_bc5ff2958b71a708(s_spawn.origin, s_spawn.angles);
        spawnoptions.var_8d4f327170228364 = 0;
        spawnoptions.var_789c456dda9c8572 = params.cacheinstance.origin + (0, 0, 40);
        common_item::function_38cde6a6acb68ea6(var_f67995529827f79.spawnlistname, var_f67995529827f79.spawncount, spawnoptions);
      }
    }

    if(roll < level.var_81cb0fc51674f5ba) {
      wait 0.5;
      s_spawn = spawnStruct();
      s_spawn.origin = params.cacheinstance.origin + anglestoleft(params.cacheinstance.angles + (0, -20, 0)) * 30;
      s_spawn.angles = (0, randomint(360), 0);
      var_f67995529827f79 = common_cache::function_73fc13f2febd3a2("br_loot_cache_lege_loot_master");

      if(isDefined(var_f67995529827f79.spawnlist) && isDefined(var_f67995529827f79.spawncount)) {
        spawnoptions = common_item::function_bc5ff2958b71a708(s_spawn.origin, s_spawn.angles);
        spawnoptions.var_8d4f327170228364 = 0;
        spawnoptions.var_789c456dda9c8572 = params.cacheinstance.origin + (0, 0, 40);
        common_item::function_38cde6a6acb68ea6(var_f67995529827f79.spawnlistname, var_f67995529827f79.spawncount, spawnoptions);
      }
    }
  }
}

function function_5c5a1700f8da6ac(owner, var_acb9662e0368527a, cache, duration) {
  level endon(#"game_ended");
  payload = [#"teamselect", owner getentitynumber()];
  scriptable = spawnscriptable(var_acb9662e0368527a, cache.origin, cache.angles, undefined, payload);
  scriptable setscriptablepartstate("vfx", "spawn");

  if(!isDefined(level.brgametype) || !level.brgametype.var_f9db3bc1f9b3dac4) {
    scriptable setscriptablepartstate("sfx", "spawn");
  }

  if(isDefined(cache.var_37bf28e977662d28)) {
    localorigin = rotatevectorinverted(scriptable.origin - cache.var_37bf28e977662d28.origin, cache.var_37bf28e977662d28.angles);
    localangles = combineangles(invertangles(cache.var_37bf28e977662d28.angles), cache.angles);
    scriptable utility::scriptable_setparententity(cache.var_37bf28e977662d28, localorigin, localangles);
  }

  wait duration;
  scriptable freescriptable();
}