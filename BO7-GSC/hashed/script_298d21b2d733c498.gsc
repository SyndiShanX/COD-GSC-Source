/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_298d21b2d733c498.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\equipment;

#namespace namespace_9a55388c9191eb1b;

function init() {
  level.var_bc017a8d71349d84 = {
    #var_97dc4f45a05e882e: 0, #var_8eebda501f24df16: [], #var_c8f88c51591a60a4: []
  };
  utility::flag_wait("equipment_initialized");
  function_50394df4170a4045();
  function_35f02c66d294a91d();
}

function private function_50394df4170a4045() {
  if(level.var_4e147a96a4a5740d.var_4e5947b5de95e77f) {
    foreach(entry in level.var_4e147a96a4a5740d.var_4e5947b5de95e77f) {
      if(!entry.weapon) {
        continue;
      }

      weaponobj = utility::function_64003742d8f5c781(entry.weapon);

      if(!isweapon(weaponobj) || weaponobj == level.weaponnone) {
        continue;
      }

      var_26eec689699a7c08 = {
        #weight: entry.weight ?? 1, #weaponname: weaponobj.basename
      };
      level.var_bc017a8d71349d84.var_c8f88c51591a60a4[level.var_bc017a8d71349d84.var_c8f88c51591a60a4.size] = var_26eec689699a7c08;
    }
  }

  if(level.var_4e147a96a4a5740d.var_cc520e02f757a41) {
    foreach(entry in level.var_4e147a96a4a5740d.var_cc520e02f757a41) {
      if(!entry.equipment) {
        continue;
      }

      var_98425c392d79cbae = {
        #weight: entry.weight ?? 1, #ref: entry.equipment
      };
      level.var_bc017a8d71349d84.var_8eebda501f24df16[level.var_bc017a8d71349d84.var_8eebda501f24df16.size] = var_98425c392d79cbae;
    }
  }
}

function private function_35f02c66d294a91d() {
  if(level.var_bc017a8d71349d84.var_97dc4f45a05e882e) {
    return;
  }

  level.var_bc017a8d71349d84.var_97dc4f45a05e882e = 1;
  level callback::add("on_zombie_ai_killed", &function_36e82b3eaa874d78);

  if(level.var_bc017a8d71349d84.var_c8f88c51591a60a4.size > 0) {
    level callback::add(#"hash_40b53e494e67a409", &function_89dcc2fb4a6b7fc6);
    level callback::add(#"hash_28245a6d2061f779", &function_4ae9a049d40ec16f);
  }
}

function function_36e82b3eaa874d78(params) {
  zombie = self;
  attacker = params.eattacker;

  if(attacker && !isPlayer(attacker) && isPlayer(attacker.owner)) {
    attacker = attacker.owner;
  }

  if(!isPlayer(attacker)) {
    return;
  }

  if(zombie.var_cf9882e99c9bc0e4.var_7957a5f65931aaea) {
    zombie function_9a433475b1404d4d(attacker);
  }
}

function function_9a433475b1404d4d(attacker) {
  zombie = self;

  if(!isPlayer(attacker) || !isDefined(attacker.team)) {
    return;
  }

  rewardteam = attacker.team;

  if(level.var_bc017a8d71349d84.var_c8f88c51591a60a4.size > 0) {
    weaponref = function_84d03a5cd94f9c2e(level.var_bc017a8d71349d84.var_c8f88c51591a60a4);

    if(weaponref) {
      spawnorigin = getclosestpointonnavmesh(zombie.origin) ?? zombie.origin;
      function_8eee14bab22f61f4(spawnorigin, rewardteam, weaponref);
    }
  }

  if(level.var_bc017a8d71349d84.var_8eebda501f24df16.size > 0) {
    var_496015306dcf69b5 = function_84d03a5cd94f9c2e(level.var_bc017a8d71349d84.var_8eebda501f24df16);

    if(var_496015306dcf69b5) {
      function_50ffea504a44cc95(rewardteam, var_496015306dcf69b5);
    }
  }
}

function private function_84d03a5cd94f9c2e(pool) {
  if(pool.size == 0) {
    return;
  }

  weights = [];

  foreach(entry in pool) {
    weights[weights.size] = entry.weight;
  }

  selected = utility::random_weighted(pool, weights);
  return selected.ref ?? selected.weaponname;
}

function private function_8eee14bab22f61f4(origin, team, weaponname) {
  weaponobj = weapon_utility::function_d2c8356dc369d9ce(weaponname);

  if(weaponobj === level.weaponnone) {
    assertmsg("<dev string:x24>" + weaponname);
    return;
  }

  spawnorigin = origin + (0, 0, 32);
  spawnflags = 1;
  weaponentity = utility::function_a0b2f814bf08507f(weaponname, spawnorigin, [], (45, 45, 45), spawnflags);

  if(!weaponentity) {
    assertmsg("<dev string:x65>");
    return;
  }

  weaponentity makeunusable();
  weaponentity hudoutlineenable("outlinefill_golden_gun");
  pickup = {};
  pickup.weaponname = weaponobj.basename;
  pickup.weaponobj = weaponobj;
  pickup.team = team;
  pickup.claimed = 0;
  pickup.weaponentity = weaponentity;
  pickup.useobject = spawn("script_model", weaponentity.origin);
  pickup.useobject setModel("tag_origin");
  pickup.useobject linkTo(weaponentity);
  pickup.useobject makeusable();
  pickup.useobject setuserange(96);
  pickup.useobject setuseholdduration("duration_none");
  pickup.useobject setCursorHint("HINT_NOICON");
  pickup.useobject sethintdisplayrange(96);
  pickup.useobject setHintString(&"mp_ingame_only/roulette_gun_pick_up");
  level thread function_6a57c6709b599326(pickup);
  level thread function_8637f87bbc38d9f1(pickup);
}

function private function_6a57c6709b599326(pickup) {
  level endon(#"game_ended");

  while(true) {
    pickup.useobject waittill(#"trigger", player);

    if(pickup.claimed) {
      return;
    }

    if(!isPlayer(player) || !player::isreallyalive(player) || player utility::isusingremote()) {
      continue;
    }

    if(player.team != pickup.team) {
      continue;
    }

    player function_8bbe69c014a26ed1(pickup);
    return;
  }
}

function private function_8637f87bbc38d9f1(pickup) {
  level endon(#"game_ended");
  wait 45;

  if(pickup.claimed) {
    return;
  }

  function_aea1d72c449fe71d(pickup);
}

function private function_8bbe69c014a26ed1(pickup) {
  if(function_2a4d0fa223098ec3(self)) {
    self takeweapon(self.var_aef0b9d8492125ef);
  }

  function_a0c27e82735f79(self);
  self giveweapon(pickup.weaponobj);

  if(!self hasweapon(pickup.weaponobj)) {
    return;
  }

  self switchtoweaponimmediate(pickup.weaponobj);
  self.var_aef0b9d8492125ef = pickup.weaponobj;
  self.var_3adad58c3dd27659 = pickup.weaponname;
  self notify(#"hash_6f87885fa9c990ad");
  pickup.claimed = 1;
  function_aea1d72c449fe71d(pickup);
}

function private function_aea1d72c449fe71d(pickup) {
  pickup.claimed = 1;

  if(pickup.useobject) {
    pickup.useobject makeunusable();
    pickup.useobject delete();
  }

  if(pickup.weaponentity) {
    pickup.weaponentity delete();
  }
}

function private function_50ffea504a44cc95(team, var_496015306dcf69b5) {
  var_db6e0a8707bbb347 = teams::getteamdata(team, "alivePlayers") ?? [];

  foreach(player in var_db6e0a8707bbb347) {
    if(!player::isreallyalive(player)) {
      continue;
    }

    player equipment_mp::giveequipment(var_496015306dcf69b5, "primary");
    player equipment_mp::setequipmentslotammo("primary", 1);
  }
}

function private function_89dcc2fb4a6b7fc6(params) {
  player = self;

  if(!params.weapon || !function_99c30e2806cebd97(player)) {
    return;
  }

  if(!function_1a5b34bf2e930437(player, params.weapon)) {
    return;
  }

  if(params.instance) {
    params.instance freescriptable();
  }

  function_a0c27e82735f79(player);
}

function private function_4ae9a049d40ec16f(params) {
  function_a0c27e82735f79(self);
}

function private function_99c30e2806cebd97(player) {
  return player.var_aef0b9d8492125ef && player.var_3adad58c3dd27659;
}

function private function_2a4d0fa223098ec3(player) {
  if(!function_99c30e2806cebd97(player)) {
    return false;
  }

  if(!player hasweapon(player.var_aef0b9d8492125ef)) {
    function_a0c27e82735f79(player);
    return false;
  }

  return true;
}

function private function_1a5b34bf2e930437(player, weaponobj) {
  if(!function_99c30e2806cebd97(player)) {
    return false;
  }

  return player.var_aef0b9d8492125ef == weaponobj || player.var_3adad58c3dd27659 == weaponobj.basename;
}

function private function_a0c27e82735f79(player) {
  if(!player) {
    return;
  }

  player.var_aef0b9d8492125ef = undefined;
  player.var_3adad58c3dd27659 = undefined;
}