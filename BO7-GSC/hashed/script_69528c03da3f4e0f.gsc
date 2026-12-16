/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_69528c03da3f4e0f.gsc
**********************************************/

#using script_1ade2fa7cae9593d;
#using script_2b51dca51198db31;
#using scripts\mp\common\equipment\trophy_system.gsc;
#using scripts\mp\loot\common_inventory_groups.gsc;
#using script_762e73cd6088bff;
#using script_7b1e082b2533e255;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_omnvar_utility;
#using scripts\common\vehicle_upgrade;
#using scripts\common\weapon;
#using scripts\mp\flags;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;

#namespace namespace_613b018c29d57937;

function init() {
  utility::registersharedfunc(#"vehicle_upgrade", #"hash_709a849183e9aeac", &function_7ace093aa0c51aeb);
  utility::registersharedfunc(#"vehicle_upgrade", #"hash_cfb734e8d4dbc90e", &function_54304b649e8f99ef);
  utility::registersharedfunc(#"vehicle_upgrade", #"hash_969e1230c993fa5f", &function_968697fbe75bf8b1);
  utility::registersharedfunc(#"vehicle_upgrade", #"hash_b78b0a837c092ec9", &function_ef9f09a771f0d92e);
  utility::registersharedfunc(#"vehicle_upgrade", #"hash_8f2a7f9d99b4781c", &function_d8291c4f06138bc2);
  utility::registersharedfunc(#"vehicle_upgrade", #"hash_27e1b3f289df58ae", &function_968176bbd8f28e91);
  utility::registersharedfunc(#"vehicle_upgrade", #"hash_fea4e2b6ae3c3db6", &function_efcfacbdcb0ebdb7);
  utility::registersharedfunc(#"vehicle_upgrade", #"hash_fe4ab6f27fd8b223", &function_9dc6bd75359eed96);
  utility::registersharedfunc(#"vehicle_upgrade", #"hash_7865b38aec589d83", &function_2ac2535942ff6c58);
  utility::registersharedfunc(#"vehicle_upgrade", #"hash_3bbb5a2695442238", &function_69744922d8c68833);
  utility::registersharedfunc(#"vehicle_upgrade", #"hash_3a2675fedf7dd472", &function_8154cc889d56848b);
  utility::registersharedfunc(#"vehicle_upgrade", #"hash_e37e653224064a6e", &function_e7574a31a69c84d5);
  utility::registersharedfunc(#"vehicle_upgrade", #"launch_smoke_screen", &function_3ed4bcccd82bcf18);
  utility::registersharedfunc(#"vehicle_upgrade", #"hash_5fa634f22b7339b7", &function_57af00eab0aad5c0);
  utility::registersharedfunc(#"vehicle_upgrade", #"hash_6ce4c060253a4423", &function_d6d9d21e8090b438);
  utility::registersharedfunc(#"vehicle_upgrade", #"hash_935822980d8feac5", &function_5c60429eee32b798);
  utility::registersharedfunc(#"vehicle_upgrade", #"hash_18a511d87bcc9c48", &function_5a27c401f185a9ab);
  utility::registersharedfunc(#"vehicle_upgrade", #"activate_emp", &function_faef8aa30dd61ca6);
  utility::registersharedfunc(#"vehicle_upgrade", #"hash_4395b9640285946e", &function_292b0453887972df);
  utility::registersharedfunc(#"vehicle_upgrade", #"hash_3ed6ad10d8ca834", &function_b7dbdd81cb1d333b);
  utility::registersharedfunc(#"vehicle_upgrade", #"hash_e23f306f65b25de", &function_53646e9ae4f9ce1f);
  utility::registersharedfunc(#"vehicle_upgrade", #"hash_5559a03ad8c2a04b", &function_b4a6ff1e58474720);
  utility::registersharedfunc(#"vehicle_upgrade", #"hash_5d621ce51a25bcb1", &function_8f9de6fc66c687bf);
  utility::registersharedfunc(#"vehicle_upgrade", #"hash_44c93c33e390e0cf", &function_a36119c5fa855af6);
  function_48b897bf4c713532();
  level.var_36be026de354325b = [];
  level callback::add(#"player_spawned", &function_8d443c828822b4d2);

  thread function_1b31ab6d960e1972();
}

function function_54304b649e8f99ef() {
  self notify(#"hash_8878732bf2c9f2f4");
  function_74b08bcdc7ece083(self);
  self.var_b9c298004f109b81 = undefined;
  self.var_53457caf58b17961 = undefined;
  self.var_44ee127a56f17373 = undefined;
  self.var_4c1ee7d561f69528 = undefined;
}

function function_7ace093aa0c51aeb(upgradeentry) {
  config = function_4fe9815033bf1e7b(upgradeentry);
  self.var_b9c298004f109b81 = config;
  self.var_53457caf58b17961 = config.max_ammo;
  self.var_44ee127a56f17373 = 0;
  self.var_4c1ee7d561f69528 = 1;
  function_ce1258a89fcbbf70();
  thread function_e533822672d35ed();
  thread function_898589543c9a814f();
}

function private function_4fe9815033bf1e7b(upgradeentry) {
  config = spawnStruct();
  config.var_e6766cf1f545da94 = upgradeentry.var_122f9a3fc632629d ?? 325;
  config.var_809ada5c9c1026b1 = upgradeentry.var_45a93a3dbe74e624 ?? 45;
  config.max_ammo = upgradeentry.trophy_max_ammo ?? 0;

  if(upgradeentry.var_6bdba820ede0987f) {
    config.var_73ba4a5d351f5560 = loadfxasset(upgradeentry.var_6bdba820ede0987f);
  }

  config.var_87b039c5e0eb294b = upgradeentry.var_58cc53397845b782;
  return config;
}

function private function_e533822672d35ed() {
  self endon(#"death");
  self endon(#"hash_8878732bf2c9f2f4");
  config = self.var_b9c298004f109b81;
  castcontents = trophy_system::trophy_castcontents();
  protectiondistsqr = config.var_e6766cf1f545da94 * config.var_e6766cf1f545da94;

  while(self.var_4c1ee7d561f69528 == 1) {
    if(self.var_44ee127a56f17373 || config.max_ammo > 0 && self.var_53457caf58b17961 <= 0) {
      utility::waittill_any("veh_trophy_rearmed", "veh_trophy_enabled");
      continue;
    }

    castorigin = self.origin + anglestoup(self.angles) * config.var_809ada5c9c1026b1;

    if(getdvarint(@ "hash_68e23fb04bc4a80d", 0)) {
      debug::sphere(self.origin, config.var_e6766cf1f545da94, "<dev string:x24>", 0.05);
      debug::sphere(castorigin, 5, "<dev string:x2a>", 0.05);
    }

    arr2d = [];
    arr2d[0] = level.grenades;
    arr2d[1] = level.missiles;
    arr2d[2] = weapon::function_3aafcaf7ff6dea9e();
    arr2d[3] = level.mortars;
    trophytargets = utility::array_combine_multiple(arr2d);

    foreach(trophytarget in trophytargets) {
      if(!isDefined(trophytarget)) {
        continue;
      }

      if(trophytarget.exploding || trophytarget.destroyed) {
        continue;
      }

      if(trophytarget.var_be6e8f5c5d18acc) {
        continue;
      }

      if(trophy_system::trophy_checkignorelist(trophytarget)) {
        continue;
      }

      trophytargetowner = trophytarget.owner;

      if(!isDefined(trophytargetowner) && isDefined(trophytarget.vehicle)) {
        trophytargetowner = trophytarget.vehicle.owner;
      }

      if(!isDefined(trophytargetowner) && isvalidmissile(trophytarget)) {
        trophytargetowner = getmissileowner(trophytarget);
      }

      if(isDefined(trophytargetowner) && !player_utility::playersareenemies(self, trophytargetowner)) {
        continue;
      }

      if(trophytargetowner && self.occupants && vehicle_occupancy::function_338f50d73ebf6fe4(self, trophytargetowner)) {
        continue;
      }

      if(distancesquared(trophytarget.origin, self.origin) > trophy_system::trophy_modifiedprotectiondistsqr(trophytarget, protectiondistsqr)) {
        continue;
      }

      castresults = physics_raycast(castorigin, trophytarget.origin, castcontents, [self, trophytarget], 0, "physicsquery_closest");

      if(isDefined(castresults) && castresults.size > 0) {
        continue;
      }

      if(getdvarint(@ "hash_68e23fb04bc4a80d", 0)) {
        debug::line(castorigin, trophytarget.origin, "<dev string:x2a>", 1);
      }

      thread function_3be9c95869be0c62(trophytarget);
    }

    waitframe();
  }
}

function private function_3be9c95869be0c62(trophytarget) {
  self endon(#"death");
  self endon(#"hash_8878732bf2c9f2f4");

  if(!isDefined(trophytarget) || trophytarget.exploding) {
    return;
  }

  trophytarget.var_be6e8f5c5d18acc = 1;
  config = self.var_b9c298004f109b81;
  var_17a7eeceb6ffc9a8 = config.max_ammo == 0 || self.var_53457caf58b17961 >= 1;

  if(var_17a7eeceb6ffc9a8) {
    if(config.max_ammo > 0) {
      self.var_53457caf58b17961--;
    }

    castorigin = self.origin + anglestoup(self.angles) * config.var_809ada5c9c1026b1;
    function_e9930b6af52c26db(castorigin, trophytarget.origin);
    function_9980c06acdf0d2ca(self, castorigin, trophytarget.origin);
    function_28c185279623b088(trophytarget);
  }
}

function private function_28c185279623b088(trophytarget) {
  trophytarget setCanDamage(0);
  trophytarget.exploding = 1;
  trophytarget stopsounds();
  attacker = trophytarget.owner;
  trophytarget delete();

  if(isDefined(attacker)) {
    level notify(#"hash_9a65ee3a32904e16", attacker);
  }
}

function private function_898589543c9a814f() {
  self waittill(#"death");
  function_74b08bcdc7ece083(self);
  self.var_53457caf58b17961 = undefined;
  self.var_44ee127a56f17373 = undefined;
  self.var_4c1ee7d561f69528 = undefined;
}

function private function_e9930b6af52c26db(originpos, targetpos) {
  config = self.var_b9c298004f109b81;

  if(!isDefined(config.var_73ba4a5d351f5560)) {
    return;
  }

  var_9042983d5042a19e = function_f5f8abcd7522eee2(config.var_73ba4a5d351f5560, originpos, targetpos);
  thread function_f736d01b464aaa87(var_9042983d5042a19e);
}

function private function_f736d01b464aaa87(var_9042983d5042a19e) {
  wait 0.25;

  if(var_9042983d5042a19e) {
    var_9042983d5042a19e delete();
  }
}

function private function_ce1258a89fcbbf70() {
  config = self.var_b9c298004f109b81;

  if(!config.var_87b039c5e0eb294b) {
    return;
  }

  explosion = spawn("script_model", self.origin);
  explosion setModel(config.var_87b039c5e0eb294b);
  explosion.owner = self;
  explosion.explode1available = 1;
  self.var_6aaa17521878a0a = explosion;
}

function private function_9980c06acdf0d2ca(vehicle, castorigin, targetpos) {
  explosion = vehicle.var_6aaa17521878a0a;

  if(!explosion) {
    return;
  }

  directionangles = vectortoangles(castorigin - targetpos);
  var_c327662cf8021961 = combineangles(directionangles, (-90, 0, 0));
  explosion dontinterpolate();
  explosion.origin = targetpos;
  explosion.angles = var_c327662cf8021961;

  if(explosion isscriptable()) {
    if(explosion.explode1available) {
      explosion setscriptablepartstate(#"explode1", #"activeDirectional", 0);
      explosion.explode1available = 0;
      return;
    }

    explosion setscriptablepartstate(#"explode2", #"activeDirectional", 0);
    explosion.explode1available = 1;
  }
}

function private function_74b08bcdc7ece083(vehicle) {
  if(vehicle.var_6aaa17521878a0a) {
    vehicle.var_6aaa17521878a0a delete();
    vehicle.var_6aaa17521878a0a = undefined;
  }
}

function private function_2a08eb7b9007cd05() {
  if(!isDefined(self.operativeoutlineids)) {
    self.operativeoutlineids = [];
  }

  var_6865fca5966be685 = level.sharedfuncs[#"player"][#"isenemy"];
  var_3e58eb1d414b2ec3 = level.sharedfuncs[#"outline"][#"outlineenableforplayer"];

  if(!isDefined(var_6865fca5966be685) || !isDefined(var_3e58eb1d414b2ec3)) {
    return;
  }

  foreach(enemy in level.players) {
    if(!isPlayer(enemy) || !self[[var_6865fca5966be685]](enemy)) {
      continue;
    }

    self.operativeoutlineids[enemy getentitynumber()] = [[var_3e58eb1d414b2ec3]](enemy, self, "outlinefill_highvis_nodepth_enemy_deathperception_extended", "level_script");
  }

  level.var_36be026de354325b = arraycombineunique(level.var_36be026de354325b, [self]);
}

function private function_2a6813db1b4befd6() {
  if(isDefined(level.var_36be026de354325b)) {
    level.var_36be026de354325b = arrayremove(level.var_36be026de354325b, self);
  }

  if(!isarray(self.operativeoutlineids)) {
    return;
  }

  var_6865fca5966be685 = level.sharedfuncs[#"player"][#"isenemy"];
  var_9ad5823aef10d35a = level.sharedfuncs[#"outline"][#"outlinedisable"];

  if(!isDefined(var_6865fca5966be685) || !isDefined(var_9ad5823aef10d35a)) {
    return;
  }

  foreach(enemy in level.players) {
    if(!isPlayer(enemy) || !self[[var_6865fca5966be685]](enemy)) {
      continue;
    }

    enemyentnum = enemy getentitynumber();

    if(isDefined(self.operativeoutlineids[enemyentnum])) {
      [[var_9ad5823aef10d35a]](self.operativeoutlineids[enemyentnum], enemy);
    }
  }

  self.operativeoutlineids = undefined;
}

function private function_8d443c828822b4d2(params) {
  player = params.player;
  wait 1;

  if(!isDefined(level.var_36be026de354325b) || !level.var_36be026de354325b.size) {
    return;
  }

  if(!isPlayer(player) || !isalive(player)) {
    return;
  }

  var_6865fca5966be685 = level.sharedfuncs[#"player"][#"isenemy"];
  var_3e58eb1d414b2ec3 = level.sharedfuncs[#"outline"][#"outlineenableforplayer"];

  if(!isDefined(var_6865fca5966be685) || !isDefined(var_3e58eb1d414b2ec3)) {
    return;
  }

  foreach(var_3fc66ff0c7042929 in level.var_36be026de354325b) {
    if(!isDefined(var_3fc66ff0c7042929)) {
      continue;
    }

    if(!var_3fc66ff0c7042929[[var_6865fca5966be685]](player)) {
      continue;
    }

    if(!isDefined(var_3fc66ff0c7042929.operativeoutlineids)) {
      var_3fc66ff0c7042929.operativeoutlineids = [];
    }

    entnum = player getentitynumber();
    var_3fc66ff0c7042929.operativeoutlineids[entnum] = [[var_3e58eb1d414b2ec3]](player, var_3fc66ff0c7042929, "outlinefill_highvis_nodepth_enemy_deathperception_extended", "level_script");
  }
}

function private function_ad2aa91f41ab7ac5(effect) {
  if(!isDefined(level.var_c1ccc445c80a83c0)) {
    level.var_c1ccc445c80a83c0 = [];
  }

  if(level.var_c1ccc445c80a83c0[effect.name]) {
    return;
  }

  if(!level.var_4f9f950b6be730eb) {
    level.var_4f9f950b6be730eb = 1;
    level callback::add("onEnterVehicle", &function_ec13caa61ae04d48);
    level callback::add("onExitVehicle", &function_f14158fa586dc746);
  }

  effect.var_eb7d179a500d1b78 = "veh_occupant_effect_" + effect.name;
  effect.var_49f1289b52dc0a7e = "veh_occupant_auto_deact_" + effect.name;
  level.var_c1ccc445c80a83c0[effect.name] = effect;
}

function function_efcfacbdcb0ebdb7(name, upgradeentry) {
  if(!isDefined(self.var_c1ccc445c80a83c0)) {
    self.var_c1ccc445c80a83c0 = [];
  }

  state = spawnStruct();
  state.active = 0;
  state.players = [];
  state.var_8657c9dbba98ab75 = upgradeentry.var_c6a21beb6811e32d ?? 1;
  state.var_352973ea3b8ef597 = upgradeentry.var_9cd3f5bf57632c63 ?? 0;
  state.cooldown = upgradeentry.var_f47962feea1863e5 ?? 0;
  state.var_93129250a967ca8d = upgradeentry.var_7e949f3c821983cd ?? 1;
  state.var_b8f06fa01d832285 = upgradeentry.var_2b026b68f8df54c0 ?? 0;
  state.var_24d082b749054d17 = upgradeentry.var_bbaee3eee3405223 ?? 0;
  self.var_c1ccc445c80a83c0[name] = state;
  thread function_540c2aaa0eb3b62d(name);
}

function function_9dc6bd75359eed96(name) {
  if(!self.var_c1ccc445c80a83c0 || !self.var_c1ccc445c80a83c0[name]) {
    return;
  }

  function_e4bd93c0e2665b21(self, name);
  self.var_c1ccc445c80a83c0[name].active = 0;
}

function function_2ac2535942ff6c58(name) {
  if(!self.var_c1ccc445c80a83c0 || !self.var_c1ccc445c80a83c0[name]) {
    return;
  }

  state = self.var_c1ccc445c80a83c0[name];

  if(state.active && !state.var_8657c9dbba98ab75) {
    return;
  }

  if(!state.active && state.cooldown > 0 && state.var_e3691fb85dcc5b20 && gettime() < state.var_e3691fb85dcc5b20) {
    return;
  }

  state.active = !state.active;
  function_b63e874ca138a37b(self, name);

  if(state.active && state.var_352973ea3b8ef597 > 0) {
    thread function_38aaeca3733d8352(name);
  }
}

function function_69744922d8c68833(name, active) {
  if(!self.var_c1ccc445c80a83c0 || !self.var_c1ccc445c80a83c0[name]) {
    return;
  }

  state = self.var_c1ccc445c80a83c0[name];

  if(state.active == active) {
    return;
  }

  if(!active && !state.var_8657c9dbba98ab75) {
    return;
  }

  state.active = active;
  function_b63e874ca138a37b(self, name);

  if(active && state.var_352973ea3b8ef597 > 0) {
    thread function_38aaeca3733d8352(name);
  }
}

function private function_b63e874ca138a37b(vehicle, name) {
  state = vehicle.var_c1ccc445c80a83c0[name];
  effect = level.var_c1ccc445c80a83c0[name];

  if(state.active) {
    if(effect.var_bedd97f2a7601629) {
      [[effect.var_bedd97f2a7601629]](vehicle);
    }

    if(state.var_24d082b749054d17) {
      occupants = [];
      driver = vehicle_occupancy::get_driver(vehicle, 1);

      if(driver) {
        occupants[occupants.size] = driver;
      }
    } else {
      occupants = vehicle_occupancy::function_8ed9bcd8e9ea74f5(vehicle, 0);
    }

    foreach(occupant in occupants) {
      if(isPlayer(occupant) && isalive(occupant)) {
        function_9f56af63d0ce77b1(occupant, vehicle, name, effect, state);
      }
    }

    return;
  }

  if(effect.var_5684ad04747e30fc) {
    [[effect.var_5684ad04747e30fc]](vehicle);
  }

  function_e4bd93c0e2665b21(vehicle, name);
}

function private function_9f56af63d0ce77b1(player, vehicle, name, effect, state) {
  if(!isDefined(player.var_cc57ebb12c59c41d)) {
    player.var_cc57ebb12c59c41d = [];
  }

  if(!isDefined(player.var_6b458fc2b966b0a1)) {
    player.var_6b458fc2b966b0a1 = [];
  }

  if(player.var_cc57ebb12c59c41d[name]) {
    var_ad090a673d0554c4 = player.var_6b458fc2b966b0a1[name];

    if(var_ad090a673d0554c4 && var_ad090a673d0554c4.var_c1ccc445c80a83c0[name] && var_ad090a673d0554c4 != vehicle) {
      old_state = var_ad090a673d0554c4.var_c1ccc445c80a83c0[name];
      old_state.players = arrayremove(old_state.players, player);
    }
  }

  player notify(effect.var_eb7d179a500d1b78);
  [[effect.var_4beb0f8664d27bf6]](player, vehicle);
  player.var_cc57ebb12c59c41d[name] = 1;
  player.var_6b458fc2b966b0a1[name] = vehicle;
  state.players = arraycombineunique(state.players, [player]);
}

function private function_ec13caa61ae04d48(params) {
  vehicle = params.vehicle;
  player = params.player;

  if(!vehicle.var_c1ccc445c80a83c0) {
    return;
  }

  if(!isPlayer(player) || !isalive(player)) {
    return;
  }

  foreach(name, state in vehicle.var_c1ccc445c80a83c0) {
    if(!state.active) {
      continue;
    }

    effect = level.var_c1ccc445c80a83c0[name];

    if(state.var_24d082b749054d17 && vehicle_occupancy::get_driver(vehicle, 1) != player) {
      continue;
    }

    function_9f56af63d0ce77b1(player, vehicle, name, effect, state);
  }
}

function private function_f14158fa586dc746(params) {
  vehicle = params.vehicle;
  player = params.player;

  if(!vehicle.var_c1ccc445c80a83c0) {
    return;
  }

  if(!isPlayer(player)) {
    return;
  }

  foreach(name, state in vehicle.var_c1ccc445c80a83c0) {
    if(!player.var_cc57ebb12c59c41d || !player.var_cc57ebb12c59c41d[name]) {
      continue;
    }

    if(!player.var_6b458fc2b966b0a1 || player.var_6b458fc2b966b0a1[name] != vehicle) {
      continue;
    }

    effect = level.var_c1ccc445c80a83c0[name];

    if(!isalive(player) || params.data.playerdeath || params.data.playerdisconnect) {
      state.players = arrayremove(state.players, player);
      function_f0af5b1a32edae43(player, name, effect);
      continue;
    }

    if(state.var_b8f06fa01d832285 > 0) {
      player thread function_5e6e5eadf27f8773(vehicle, name);
      continue;
    }

    state.players = arrayremove(state.players, player);
    function_f0af5b1a32edae43(player, name, effect);
  }

  occupants = vehicle_occupancy::function_8ed9bcd8e9ea74f5(vehicle, 0);

  if(occupants.size == 0) {
    foreach(name, state in vehicle.var_c1ccc445c80a83c0) {
      if(state.active && state.var_93129250a967ca8d) {
        effect = level.var_c1ccc445c80a83c0[name];
        state.active = 0;

        if(effect.var_5684ad04747e30fc) {
          [[effect.var_5684ad04747e30fc]](vehicle);
        }

        function_e4bd93c0e2665b21(vehicle, name);
      }
    }
  }
}

function private function_f0af5b1a32edae43(player, name, effect) {
  [[effect.var_fd92e6ab5e2409d9]](player);
  player.var_cc57ebb12c59c41d[name] = 0;
  player.var_6b458fc2b966b0a1[name] = undefined;
}

function private function_e4bd93c0e2665b21(vehicle, name) {
  state = vehicle.var_c1ccc445c80a83c0[name];
  effect = level.var_c1ccc445c80a83c0[name];

  foreach(player in state.players) {
    if(player) {
      player notify(effect.var_eb7d179a500d1b78);
      function_f0af5b1a32edae43(player, name, effect);
    }
  }

  state.players = [];
}

function private function_540c2aaa0eb3b62d(name) {
  level endon(#"game_ended");
  self waittill(#"death");

  if(self.var_c1ccc445c80a83c0[name]) {
    function_e4bd93c0e2665b21(self, name);
  }
}

function private function_5e6e5eadf27f8773(vehicle, name) {
  effect = level.var_c1ccc445c80a83c0[name];
  state = vehicle.var_c1ccc445c80a83c0[name];
  self endon(effect.var_eb7d179a500d1b78);
  level endon(#"game_ended");
  utility::waittill_any_timeout(state.var_b8f06fa01d832285, "death_or_disconnect");

  if(!self.var_cc57ebb12c59c41d || !self.var_cc57ebb12c59c41d[name]) {
    return;
  }

  if(vehicle && vehicle.var_c1ccc445c80a83c0[name]) {
    vehicle.var_c1ccc445c80a83c0[name].players = arrayremove(vehicle.var_c1ccc445c80a83c0[name].players, self);
  }

  function_f0af5b1a32edae43(self, name, effect);
}

function private function_38aaeca3733d8352(name) {
  self endon(#"death");
  level endon(#"game_ended");
  effect = level.var_c1ccc445c80a83c0[name];
  state = self.var_c1ccc445c80a83c0[name];
  self notify(effect.var_49f1289b52dc0a7e);
  self endon(effect.var_49f1289b52dc0a7e);
  wait state.var_352973ea3b8ef597;

  if(state.active) {
    state.active = 0;

    if(effect.var_5684ad04747e30fc) {
      [[effect.var_5684ad04747e30fc]](self);
    }

    function_e4bd93c0e2665b21(self, name);

    if(state.cooldown > 0) {
      state.var_e3691fb85dcc5b20 = gettime() + int(state.cooldown * 1000);
    }
  }
}

function private function_48b897bf4c713532() {
  effect = spawnStruct();
  effect.name = "Constant_Radar";
  effect.var_4beb0f8664d27bf6 = &function_56e4c3eff4355493;
  effect.var_fd92e6ab5e2409d9 = &function_d8b01d293118d4f1;
  function_ad2aa91f41ab7ac5(effect);
  effect = spawnStruct();
  effect.name = "Active_Camo";
  effect.var_4beb0f8664d27bf6 = &function_64e64d10ace1abe3;
  effect.var_fd92e6ab5e2409d9 = &function_425b19b4a12627a1;
  effect.var_bedd97f2a7601629 = &function_9d68090fac42ced8;
  effect.var_5684ad04747e30fc = &function_9dd3d33d689b0983;
  function_ad2aa91f41ab7ac5(effect);
  effect = spawnStruct();
  effect.name = "Perception";
  effect.var_4beb0f8664d27bf6 = &function_fc5dd44e61006d27;
  effect.var_fd92e6ab5e2409d9 = &function_f0f54cdef64428dd;
  function_ad2aa91f41ab7ac5(effect);
  effect = spawnStruct();
  effect.name = "Engineer_Perk";
  effect.var_4beb0f8664d27bf6 = &function_2b2a700609b25434;
  effect.var_fd92e6ab5e2409d9 = &function_44fe751d1ea8fa32;
  function_ad2aa91f41ab7ac5(effect);
  effect = spawnStruct();
  effect.name = "See_Safes";
  effect.var_4beb0f8664d27bf6 = &function_52145bb944bdd7ec;
  effect.var_fd92e6ab5e2409d9 = &function_90c9d4176c3e628a;
  function_ad2aa91f41ab7ac5(effect);
}

function private function_56e4c3eff4355493(player, vehicle) {
  player.skipuavupdate = 1;
  player.radarstrength = level.uavnoneid + 1;
  player.isradarblocked = 0;
  player.hasradar = 1;
  player.radarshowenemydirection = 1;
  player.radarmode = "constant_radar";
}

function private function_d8b01d293118d4f1(player) {
  player.skipuavupdate = 0;
  level notify(#"uav_update");
}

function private function_64e64d10ace1abe3(player, vehicle) {
  if(utility::issharedfuncdefined(#"player", #"hash_104a5cd5cbb639b6")) {
    player thread utility::callsharedfunc(#"player", #"hash_104a5cd5cbb639b6");
  }

  player.ignoreme = 1;
  teams = vehicle function_f82cc3169d3af149();
  var_db9eb7b8d975edb0 = 0;

  foreach(team in teams) {
    if(team == player.team) {
      var_db9eb7b8d975edb0 = 1;
      break;
    }
  }

  if(!var_db9eb7b8d975edb0) {
    waitframe();
    function_5b006f33979d6909(vehicle, player.team, 1);
  }
}

function private function_425b19b4a12627a1(player) {
  if(utility::issharedfuncdefined(#"player", #"hash_64b07f4926bae8f8")) {
    player thread utility::callsharedfunc(#"player", #"hash_64b07f4926bae8f8");
  }

  player.ignoreme = 0;
  vehicle = player.var_6b458fc2b966b0a1["Active_Camo"];

  if(isDefined(vehicle) && isDefined(vehicle.var_c1ccc445c80a83c0["Active_Camo"]) && vehicle.var_c1ccc445c80a83c0["Active_Camo"].active) {
    occupants = vehicle_occupancy::function_8ed9bcd8e9ea74f5(vehicle, 0);
    var_8ce1c7e27dfa222 = 0;

    foreach(occupant in occupants) {
      if(isPlayer(occupant) && occupant.team == player.team) {
        var_8ce1c7e27dfa222 = 1;
        break;
      }
    }

    if(!var_8ce1c7e27dfa222) {
      waitframe();
      function_5b006f33979d6909(vehicle, player.team, 0);
    }
  }
}

function private function_5b006f33979d6909(vehicle, team, show) {
  if(!isDefined(team)) {
    return;
  }

  foreach(player in level.players) {
    if(!isPlayer(player)) {
      continue;
    }

    if(function_d2aadc4def6f75fc(team, player)) {
      vehicle vehicleshowonminimapforclient(player, show);
    }
  }
}

function private function_9d68090fac42ced8(vehicle) {
  if(vehicle getscriptablehaspart("active_camo")) {
    vehicle utility::function_7c10ea82c1e305b8("active_camo", "camo_fx_activate");
  }

  waitframe();
  function_b8cbdf85b4b1e820(vehicle);
}

function private function_9dd3d33d689b0983(vehicle) {
  if(vehicle getscriptablehaspart("active_camo")) {
    vehicle utility::function_7c10ea82c1e305b8("active_camo", "camo_fx_deactivate");
  }

  waitframe();

  foreach(player in level.players) {
    if(isPlayer(player)) {
      vehicle vehicleshowonminimapforclient(player, 1);
    }
  }
}

function private function_b8cbdf85b4b1e820(vehicle) {
  teams = vehicle function_f82cc3169d3af149();

  foreach(player in level.players) {
    if(!isPlayer(player)) {
      continue;
    }

    isfriendly = 0;

    foreach(team in teams) {
      if(function_d2aadc4def6f75fc(team, player)) {
        isfriendly = 1;
        break;
      }
    }

    vehicle vehicleshowonminimapforclient(player, isfriendly);
  }
}

function private function_fc5dd44e61006d27(player, vehicle) {
  player perk::giveperk("specialty_awareness");
  player perk::giveperk("specialty_paranoia");
  player perk::giveperk("specialty_squad_link");
  player perk::giveperk("specialty_tracker_pro");
  player function_2a08eb7b9007cd05();
}

function private function_f0f54cdef64428dd(player) {
  player perk::removeperk("specialty_awareness");
  player perk::removeperk("specialty_paranoia");
  player perk::removeperk("specialty_squad_link");
  player perk::removeperk("specialty_tracker_pro");
  player function_2a6813db1b4befd6();
}

function private function_2b2a700609b25434(player, vehicle) {
  player perk::giveperk("specialty_engineer");
}

function private function_44fe751d1ea8fa32(player) {
  player perk::removeperk("specialty_engineer");
}

function private function_52145bb944bdd7ec(player, vehicle) {
  if(!isDefined(vehicle.var_fcec16b638cd3151)) {
    return;
  }

  function_295d9752ce30b66a(player, vehicle.var_fcec16b638cd3151);
}

function private function_90c9d4176c3e628a(player) {
  if(!isDefined(player.var_dfeb19718453f917)) {
    return;
  }

  function_295d9752ce30b66a(player, []);
}

function private function_7f6ef8f9d15dfeff(upgradeentry) {
  config = spawnStruct();
  config.var_a20b9f7d1971fab6 = upgradeentry && upgradeentry.var_eda31f7d0614cc29;
  config.var_67f9e5a5f6aed92 = upgradeentry.var_7d355b9932ae7ea6 ?? 2000;
  config.var_8cac3e368d80309e = upgradeentry.var_10f151023266a122 ?? 2000;
  config.var_fa61b54c8f801df2 = upgradeentry.var_e4335d22cb79d776 ?? 1.5;
  config.strength = upgradeentry.sweep_radar_strength ?? 6;
  config.fade_time = upgradeentry.var_f3cd7baaa29a48a0 ?? 3;

  if(config.var_a20b9f7d1971fab6) {
    config.var_dd9ef83464df09e4 = upgradeentry.var_b193ce3a4bcb2a6c ?? 200;
  }

  offset = upgradeentry.var_ca76aac85a35c443;

  if(offset) {
    config.var_6527e24560660baf = (offset.x, offset.y, offset.z);
  } else {
    config.var_6527e24560660baf = (0, 0, 0);
  }

  return config;
}

function function_968697fbe75bf8b1(upgradeentry) {
  self.var_ca333417ada8e81c = function_7f6ef8f9d15dfeff(upgradeentry);
  self.var_1df5e86bf0b3eeb4 = 0;
  thread function_c801ff0cb3a1f8a2();
}

function function_ef9f09a771f0d92e() {
  self.var_1df5e86bf0b3eeb4 = 0;
  self notify(#"hash_510cb67c173bf32d");
}

function function_d8291c4f06138bc2() {
  self.var_1df5e86bf0b3eeb4 = !self.var_1df5e86bf0b3eeb4;
}

function function_968176bbd8f28e91(active) {
  self.var_1df5e86bf0b3eeb4 = active;
}

function private function_c801ff0cb3a1f8a2() {
  self endon(#"death");
  self endon(#"hash_510cb67c173bf32d");
  config = self.var_ca333417ada8e81c;

  while(true) {
    if(self.var_1df5e86bf0b3eeb4) {
      localoffset = config.var_6527e24560660baf;
      worldoffset = anglesToForward(self.angles) * localoffset[0] + anglestoright(self.angles) * localoffset[1] + anglestoup(self.angles) * localoffset[2];
      var_f052daec432a620e = self.origin + worldoffset;

      if(getdvarint(@ "hash_16f522e7e2aa662d", 0)) {
        debug::cylinder(var_f052daec432a620e + (0, 0, -500), var_f052daec432a620e + (0, 0, 500), config.var_67f9e5a5f6aed92, "<dev string:x2e>", config.var_fa61b54c8f801df2);

        if(config.var_a20b9f7d1971fab6) {
          debug::sphere(var_f052daec432a620e, config.var_dd9ef83464df09e4, "<dev string:x35>", config.var_fa61b54c8f801df2);
        }
      }

      if(config.var_a20b9f7d1971fab6) {
        teams = function_f82cc3169d3af149();

        foreach(team in teams) {
          triggerportableradarpingteam(var_f052daec432a620e, team, config.var_67f9e5a5f6aed92, config.var_8cac3e368d80309e, config.strength, config.fade_time, config.var_dd9ef83464df09e4);
        }
      } else {
        occupants = vehicle_occupancy::function_8ed9bcd8e9ea74f5(self, 0);

        foreach(occupant in occupants) {
          if(isPlayer(occupant)) {
            triggerportableradarping(var_f052daec432a620e, occupant, config.var_67f9e5a5f6aed92, config.var_8cac3e368d80309e, undefined, config.fade_time, 1, 0);
          }
        }
      }
    }

    wait config.var_fa61b54c8f801df2;
  }
}

function private function_f82cc3169d3af149() {
  teams = [];
  occupants = vehicle_occupancy::function_8ed9bcd8e9ea74f5(self, 0);

  foreach(occupant in occupants) {
    if(isPlayer(occupant) && isDefined(occupant.team)) {
      teams = arraycombineunique(teams, [occupant.team]);
    }
  }

  if(teams.size == 0) {
    owner = self getvehicleowner();

    if(isDefined(owner) && isDefined(owner.team)) {
      teams[teams.size] = owner.team;
    }
  }

  return teams;
}

function private function_5a27c401f185a9ab() {}

function private function_d5cfc267a19855e8() {
  return gettime() < (self.var_db6df428c5915f76 ?? 0);
}

function private function_faef8aa30dd61ca6() {
  self notify(#"hash_7e657f1e332a339a");
  self endon(#"hash_7e657f1e332a339a");
  self endon(#"death");
  level endon(#"game_ended");
  vehicle = self;
  player = vehicle.occupants["driver"];

  if(!isPlayer(player)) {
    return;
  }

  if(!vehicle function_d5cfc267a19855e8()) {
    vehicle setscriptablepartstate("upgrades", "levelup", 0);
    player function_41185448faed40ff(vehicle.origin, getdvarint(@ "hash_fe576e4e17463cd9", 1250), getdvarint(@ "hash_9190fa3f88a29f7f", 5));
    vehicle.var_db6df428c5915f76 = gettime() + getdvarint(@ "hash_6418505e6f1bdbfe", 5000);
    return;
  }

  if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
    player[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"mp/cannot_use_generic");
  }
}

function private function_41185448faed40ff(position, radius, duration) {
  if(utility::issharedfuncdefined(#"emp", #"hash_eaae99751be55dfa")) {
    profilestart();
    var_3d5d737bf9d49f13 = utility::callsharedfunc(#"emp", #"hash_eaae99751be55dfa", position, radius);
    profilestop();
  } else {
    return;
  }

  weaponobj = makeweapon("emp_grenade_mp");
  thread function_42d8d47ac22f8ca7(var_3d5d737bf9d49f13, position, weaponobj, duration);
  thread function_97d17619cca670b2(position, radius, weaponobj, duration);
}

function private function_d2aadc4def6f75fc(teamtocheck, var_5b415c263e1d902) {
  if(!level.teambased || !isPlayer(var_5b415c263e1d902) && !isDefined(var_5b415c263e1d902.team) || teamtocheck != var_5b415c263e1d902.team) {
    return false;
  }

  return true;
}

function function_97d17619cca670b2(position, radius, weaponobj, duration) {
  self endon(#"death");
  level endon(#"game_ended");
  players = getplayersinradius(position, radius);

  foreach(player in players) {
    if(player == self || player.iszombie || function_d2aadc4def6f75fc(self.team, player)) {
      continue;
    }

    if(utility::issharedfuncdefined(#"emp", #"hash_106f69968890541b")) {
      var_62e31b5eed893295 = player utility::callsharedfunc(#"emp", #"hash_106f69968890541b");
    }

    if(!var_62e31b5eed893295) {
      continue;
    }

    data = damage_utility::packdamagedata(self, player, 1, weaponobj, "MOD_EXPLOSIVE", undefined, position);
    data.var_33336f93dcce45c9 = 0;
    data.scoreevent = #"emped_player";
    data.var_f4132304d234213d = duration;
    thread applyempplayer(data);
  }
}

function function_a79afdc5a5701a04(var_ee06a62e6129c73f) {
  return var_ee06a62e6129c73f * getdvarfloat(@ "hash_15b437f546c5016", 0.25);
}

function function_42d8d47ac22f8ca7(var_3d5d737bf9d49f13, position, weaponobj, duration) {
  self endon(#"death");
  level endon(#"game_ended");

  foreach(entity in var_3d5d737bf9d49f13) {
    entowner = entity.owner;

    if(isDefined(entowner) && function_d2aadc4def6f75fc(self.team, entowner)) {
      continue;
    }

    if(entity vehicle::is_vehicle()) {
      var_9e06c404492356f4 = entity vehicle_gettopspeedforward(1);
      var_5dbbed941cd21aa3 = entity vehicle_gettopspeedreverse(1);

      if(!entity.var_ebb8ca518f99f18d) {
        entity.var_ebb8ca518f99f18d = 1;
        entity vehicle_settopspeedforward(function_a79afdc5a5701a04(var_9e06c404492356f4));
        entity vehicle_settopspeedreverse(function_a79afdc5a5701a04(var_5dbbed941cd21aa3));
        var_c8d21a15de45eac9 = getdvarint(@ "hash_9190fa3f88a29f7f", 10);
        occupants = vehicle_occupancy::function_8ed9bcd8e9ea74f5(entity, 0);
        vehicle_omnvar::show_warning("shockStickAttached", occupants, entity vehicle::get_ref());

        while(var_c8d21a15de45eac9 > 0) {
          wait 1;
          var_c8d21a15de45eac9 -= 1;
        }

        entity vehicle_settopspeedforward(var_9e06c404492356f4);
        entity vehicle_settopspeedreverse(var_5dbbed941cd21aa3);
        occupants = vehicle_occupancy::function_8ed9bcd8e9ea74f5(entity, 0);
        vehicle_omnvar::hide_warning("shockStickAttached", occupants, entity vehicle::get_ref());
        entity.var_ebb8ca518f99f18d = 0;
      }

      continue;
    }

    data = damage_utility::packdamagedata(self, entity, 10000, weaponobj, "MOD_EXPLOSIVE", undefined, position);
    data.var_33336f93dcce45c9 = 0;
    data.var_f4132304d234213d = duration;
    thread function_818b186fa9e01b1a(data);
  }
}

function private function_f78127dff6faa8fc(victim, durationseconds) {
  victim endon(#"death_or_disconnect");
  level endon(#"game_ended");
  wait durationseconds;
}

function private applyempplayer(data) {
  if(utility::issharedfuncdefined(#"emp", #"hash_5bc4b139d38210ad")) {
    utility::callsharedfunc(#"emp", #"hash_5bc4b139d38210ad", data);
  }

  if(utility::issharedfuncdefined(#"emp", #"hash_c22686576f84955f")) {
    data.victim utility::callsharedfunc(#"emp", #"hash_c22686576f84955f", 5);
  }

  data.victim shellshock("default", data.var_f4132304d234213d);
  data.victim playlocalsound("zxp_emp_impact_plr");
  data.victim utility::setplayerstunned();
  data.victim thread function_71e0b735fc915bb0(data.var_f4132304d234213d);
  function_1ffb4e19af4e9ac5(data);

  if(utility::issharedfuncdefined(#"emp", #"hash_fb0ad9860238a077")) {
    data.victim utility::callsharedfunc(#"emp", #"hash_fb0ad9860238a077", 5);
  }
}

function private function_71e0b735fc915bb0(time) {
  wait time;

  if(!self || !isDefined(self.isstunned)) {
    return;
  }

  utility::setplayerunstunned();
}

function private function_818b186fa9e01b1a(data) {
  if(utility::issharedfuncdefined(#"emp", #"hash_5bc4b139d38210ad")) {
    utility::callsharedfunc(#"emp", #"hash_5bc4b139d38210ad", data);
  }

  function_1ffb4e19af4e9ac5(data);
}

function private function_1ffb4e19af4e9ac5(data) {
  function_f78127dff6faa8fc(data.victim, data.var_f4132304d234213d);

  if(!isDefined(data.victim)) {
    return;
  }

  if(utility::issharedfuncdefined(#"emp", #"hash_9330c9a73c217db8")) {
    data.victim utility::callsharedfunc(#"emp", #"hash_9330c9a73c217db8");
  }
}

function private function_292b0453887972df() {}

function private function_b7dbdd81cb1d333b() {
  if(!isDefined(level.var_81350fe8269259c3)) {
    return;
  }

  self.var_fcec16b638cd3151 = [];
  thread function_48495f48d4685de6();
}

function private function_53646e9ae4f9ce1f() {
  self notify(#"hash_2e968ac04301fa5b");
  self.var_fcec16b638cd3151 = undefined;
}

function private function_48495f48d4685de6() {
  self endon(#"death");
  self endon(#"hash_2e968ac04301fa5b");
  level endon(#"game_ended");
  flags::gameflagwait("prematch_done");
  lastorigin = undefined;
  var_b96356d2d70dcc51 = 0;

  while(true) {
    state = self.var_c1ccc445c80a83c0["See_Safes"];

    if(!isDefined(state) || !isDefined(state.players) || !state.players.size) {
      wait 1;
      continue;
    }

    var_7ebbebac6d1d8a8d = 0;

    if(isDefined(level.var_c1e88774b14bd70d)) {
      var_7ebbebac6d1d8a8d = level.var_c1e88774b14bd70d.size;
    }

    var_79a8c616dd117b1d = !isDefined(lastorigin) || distance2dsquared(self.origin, lastorigin) > 10000;
    var_f9d6ae2f1841fa33 = var_7ebbebac6d1d8a8d != var_b96356d2d70dcc51;

    if(!var_79a8c616dd117b1d && !var_f9d6ae2f1841fa33) {
      wait 1;
      continue;
    }

    lastorigin = self.origin;
    var_b96356d2d70dcc51 = var_7ebbebac6d1d8a8d;
    sorted = sortbydistance(level.var_81350fe8269259c3, self.origin);
    newclosest = [];

    foreach(marker in sorted) {
      if(!isDefined(marker) || marker.obj_id == -1) {
        continue;
      }

      if(marker.var_8df89ed250ace0df === 1) {
        continue;
      }

      newclosest[newclosest.size] = marker;

      if(newclosest.size >= 10) {
        break;
      }
    }

    self.var_fcec16b638cd3151 = newclosest;
    var_437a7603447c677e = self.var_8af08224b892f5e1;

    if(isDefined(var_437a7603447c677e) && var_437a7603447c677e.size == newclosest.size) {
      changed = 0;

      for(i = 0; i < newclosest.size; i++) {
        if(newclosest[i] != var_437a7603447c677e[i]) {
          changed = 1;
          break;
        }
      }

      if(!changed) {
        wait 1;
        continue;
      }
    }

    self.var_8af08224b892f5e1 = newclosest;

    foreach(player in state.players) {
      if(!isDefined(player)) {
        continue;
      }

      function_295d9752ce30b66a(player, newclosest);
    }

    wait 1;
  }
}

function private function_295d9752ce30b66a(player, newclosest) {
  var_a01540c7eca3be82 = player.var_dfeb19718453f917;

  if(isDefined(var_a01540c7eca3be82)) {
    foreach(marker in var_a01540c7eca3be82) {
      if(isDefined(marker) && marker.obj_id != -1) {
        objidpoolmanager::objective_playermask_hidefrom(marker.obj_id, player);
      }
    }
  }

  foreach(marker in newclosest) {
    if(isDefined(marker) && marker.obj_id != -1) {
      objidpoolmanager::objective_playermask_addshowplayer(marker.obj_id, player);
    }
  }

  player.var_dfeb19718453f917 = arraycopy(newclosest);
}

function private function_8154cc889d56848b() {}

function private function_e7574a31a69c84d5() {}

function private function_57af00eab0aad5c0() {
  var_b98545a0b0b28e9 = 0;
  var_83ce8ff93b587ecb = undefined;

  if(self.var_c1ccc445c80a83c0) {
    var_83ce8ff93b587ecb = self.var_c1ccc445c80a83c0["Active_Camo"];
  }

  if(var_83ce8ff93b587ecb) {
    var_b98545a0b0b28e9 = var_83ce8ff93b587ecb.active;
  }

  function_2ac2535942ff6c58("Active_Camo");
  var_83ce8ff93b587ecb = self.var_c1ccc445c80a83c0["Active_Camo"];

  if(!var_b98545a0b0b28e9 && var_83ce8ff93b587ecb && var_83ce8ff93b587ecb.active) {
    function_3ed4bcccd82bcf18();
  }
}

function private function_3ed4bcccd82bcf18() {
  self notify(#"hash_b6cb0c03400dc010");
  self endon(#"hash_b6cb0c03400dc010");
  self endon(#"death");
  level endon(#"game_ended");
  speed = self vehicle_getspeed();
  topspeed = self vehicle_gettopspeedforward();
  var_f04248466d7813e2 = max(0, speed / topspeed);
  var_684cbc1836be52ac = getdvarfloat(@ "hash_3e9af40cc291f796", 750);
  var_8b0cc0990f3e2706 = getdvarfloat(@ "hash_5bec809047720b24", 1000);
  var_e69829f5725d6814 = mapfloat(0, 1, var_684cbc1836be52ac, var_8b0cc0990f3e2706, var_f04248466d7813e2);
  var_a75ac548b95c13fe = self.occupants.size;

  if(var_a75ac548b95c13fe > 0) {
    driver = self.occupants["driver"];
  }

  if(!driver) {
    return;
  }

  viewdirection = anglesToForward(driver getplayerangles());
  velocity = self vehicle_getvelocity();
  velocity += viewdirection * var_e69829f5725d6814;
  velocity = (velocity[0], velocity[1], velocity[2] * getdvarfloat(@ "hash_51dd064039040bdc", 0.85));
  magicgrenademanual("sat_smoke_grenade_wz_hp", self.origin + (0, 0, getdvarfloat(@ "hash_f410b6520edd6080", 25)), velocity, getdvarfloat(@ "hash_ec8020f9a186eb30", 0.005));
}

function private function_d6d9d21e8090b438() {
  self function_6d2086d31b79dc2b(999999);
}

function private function_5c60429eee32b798() {
  self function_6d2086d31b79dc2b(0);
}

function function_8f9de6fc66c687bf(vehicle) {
  if(vehicle.currentlevel >= 3) {
    return;
  }

  itemindex = function_b4a6ff1e58474720();

  if(self && itemindex != -1) {
    defaultlootid = loot::getlootidfromref("wz_consumable_vehicle_upgrade_card");

    if(defaultlootid) {
      defaultbundle = common_item::function_b202b16941992cca(defaultlootid);
      vehicle vehicle_upgrade::function_9df9728803989c17();
      common_inventory_groups::function_d493153270fca171(1, itemindex, defaultbundle, 1);
    }
  }
}

function function_a36119c5fa855af6() {}

function function_b4a6ff1e58474720() {
  if(!self) {
    return -1;
  }

  defaultlootid = loot::getlootidfromref("wz_consumable_vehicle_upgrade_card");

  if(common_inventory_groups::function_406c484eeb9cca87()) {
    if(defaultlootid) {
      defaultbundle = common_item::function_b202b16941992cca(defaultlootid);
      index = common_inventory_groups::function_e7c426ab761c55e4(1, defaultbundle, defaultlootid);

      if(isDefined(index)) {
        return index;
      }
    }
  }

  return -1;
}

function private function_1b31ab6d960e1972() {
  level endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_3d95f58f40f2b829", 0)) {
      function_2d298e5cc01a9051();
      setDvar(@ "hash_3d95f58f40f2b829", 0);
    }

    waitframe();
  }
}

function private function_2d298e5cc01a9051() {
  vehicles = vehicle_getarray();
  iprintln("<dev string:x3a>");
  iprintln("<dev string:x63>" + vehicles.size + "<dev string:x7e>");
  iprintln("<dev string:x3a>");

  foreach(vehicle in vehicles) {
    if(!vehicle) {
      continue;
    }

    name = vehicle vehicle::get_ref() ?? "<dev string:x89>";
    entnum = vehicle getentitynumber();
    iprintln("<dev string:x91>");
    iprintln("<dev string:xba>" + entnum + "<dev string:xc6>" + name + "<dev string:xc9>");
    iprintln("<dev string:x91>");

    if(!vehicle.upgradeinstalled || vehicle.upgradeinstalled.size == 0) {
      iprintln("<dev string:xcb>");
      continue;
    }

    foreach(upgradetype, Installed in vehicle.upgradeinstalled) {
      if(!Installed) {
        continue;
      }

      line = "<dev string:xe0>" + upgradetype;

      if(upgradetype == "<dev string:xe9>" && vehicle.var_4c1ee7d561f69528 == 1) {
        config = vehicle.var_b9c298004f109b81;
        var_5dfef9b7d7c30c4d = "<dev string:xf7>";

        if(config && config.max_ammo > 0) {
          var_5dfef9b7d7c30c4d = vehicle.var_53457caf58b17961 + "<dev string:x100>" + config.max_ammo;
        }

        disabled = vehicle.var_44ee127a56f17373;
        line += "<dev string:x102>" + var_5dfef9b7d7c30c4d + "<dev string:x10e>" + disabled;
      }

      iprintln(line);
    }
  }

  iprintln("<dev string:x3a>");
}

# /