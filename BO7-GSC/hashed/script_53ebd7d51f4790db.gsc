/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_53ebd7d51f4790db.gsc
**********************************************/

#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\armor;

#namespace namespace_6b344adb0115be67;

function private autoexec __init__system__() {
  system::register(#"hash_b3ddeac1cd00bc72", undefined, undefined, &post_main);
}

function post_main() {
  utility::registersharedfunc(#"zombie_neptune", #"hash_ac8eb8136345157e", &function_6791d47c0d2178fe);
  utility::registersharedfunc(#"zombie_neptune", #"hash_42faa336e7782fac", &function_d7095fd0c1b75d1c);
  utility::registersharedfunc(#"zombie_neptune", #"hash_4ad26c2e9c84ce0d", &function_31955b8c6a69313d);
  utility::registersharedfunc(#"zombie_neptune", #"hash_d8982ad6d42f3c36", &function_18631629eca705b6);
  utility::registersharedfunc(#"zombie_neptune", #"hash_175433f148bd8ff3", &function_414181fdea1fdf23);
}

function function_6791d47c0d2178fe() {
  setdvarifuninitialized(@ "hash_104da41f6b6b190f", 0);

  if(getdvarint(@ "hash_104da41f6b6b190f", 0)) {
    return;
  }

  level.zombie_neptune thread function_63fd4af482f4d46d();
}

function function_d7095fd0c1b75d1c() {
  setdvarifuninitialized(@ "hash_104da41f6b6b190f", 0);

  if(getdvarint(@ "hash_104da41f6b6b190f", 0)) {
    return;
  }

  level.zombie_neptune thread function_17ade4af1ae9fa08();
}

function function_31955b8c6a69313d() {
  self.var_31229a7445d7e320 = 0;
  self notify(#"hash_1ffbd53c0ae24df0");
}

function private function_63fd4af482f4d46d() {
  self notify(#"hash_e44649a500c5b1d9");
  self endon(#"hash_e44649a500c5b1d9");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_50970dbed772e95d");

  if(!isDefined(level.zombie_neptune.zombies)) {
    level.zombie_neptune.zombies = [];
  }

  if(!isDefined(level.zombie_neptune.var_c1a14ef3b76e22c5)) {
    level.zombie_neptune.var_c1a14ef3b76e22c5 = 1;
  }

  self.var_8a4a028d85dfb5c7 = 1;
  var_761c4e659842d833 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  arena_center = level.var_4cf3138664b652b6.origin ?? self.origin;

  while(true) {
    var_5b1a0bb30a3f9f8 = var_761c4e659842d833.phases[level.zombie_neptune.var_c1a14ef3b76e22c5 - 1].var_e9fe33047720af8f[level.players.size - 1];

    if(!isDefined(var_5b1a0bb30a3f9f8)) {
      return;
    }

    var_f99653cb971f7164 = getaiarrayinradius(arena_center, 2000, "team_two_hundred").size;

    if(var_5b1a0bb30a3f9f8.var_8e490e61485c47af > var_f99653cb971f7164) {
      function_fcc576ce75ae207c(var_761c4e659842d833.phases[level.zombie_neptune.var_c1a14ef3b76e22c5 - 1].spawnlist);
    }

    wait var_5b1a0bb30a3f9f8.var_8f17fcdb8088a8c6 ?? 3;
  }
}

function private function_17ade4af1ae9fa08() {
  self notify(#"hash_948450d9d90781e4");
  self endon(#"hash_948450d9d90781e4");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_1ffbd53c0ae24df0");

  if(!isDefined(level.zombie_neptune.zombies)) {
    level.zombie_neptune.zombies = [];
  }

  self.var_31229a7445d7e320 = 1;
  var_761c4e659842d833 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  arena_center = level.var_4cf3138664b652b6.origin ?? self.origin;

  while(true) {
    var_5b1a0bb30a3f9f8 = var_761c4e659842d833.var_409389bb200ba165[level.zombie_neptune.var_c1a14ef3b76e22c5 - 2].var_e9fe33047720af8f[level.players.size - 1];

    if(!isDefined(var_5b1a0bb30a3f9f8)) {
      return;
    }

    var_f99653cb971f7164 = getaiarrayinradius(arena_center, 2000, "team_two_hundred").size;

    if(var_5b1a0bb30a3f9f8.var_8e490e61485c47af > var_f99653cb971f7164) {
      function_fcc576ce75ae207c(var_761c4e659842d833.var_409389bb200ba165[level.zombie_neptune.var_c1a14ef3b76e22c5 - 2].spawnlist);
    }

    wait var_5b1a0bb30a3f9f8.var_8f17fcdb8088a8c6 ?? 3;
  }
}

function private function_fcc576ce75ae207c(spawnlist) {
  if(!spawnlist) {
    return;
  }

  zone = zone_manager::function_90e5c3e2272b0130(level.zombie_neptune.origin);

  do {
    spawn = utility::random_weighted_struct(spawnlist);
    zombie_type = function_b3988325430ce242(spawn.aitype);
  }
  while(zm_utility::function_205b7482cb035d0e(spawn.aitype).size >= spawn.typemax);

  agent = zone_spawner::spawn_agent(zombie_type, {
    #zones: [zone]
  });

  if(!agent) {
    return;
  }

  agent.var_36a117d7034025b8 = 1;
  agent val::set("ruby_boss", "ignore_cleanup", 1);
  agent.no_powerups = 1;
  agent zombie_utils::function_b9f07a39b299f9d6(zm_round_logic::function_c00961f92fc28240());

  if(agent) {
    agent.var_825b17c932865df = 1;
    agent.var_15598d8e493afe88 = 1;
    agent.ignore_enemy_count = 1;
    agent.b_ignore_cleanup = 1;
    agent.var_e7095781f14d8c2d = 1;
    agent.var_50c96a5c56dab386 = &function_b2e05e824c4148c2;
    agent thread zombie_utils::function_a8ce00e0448cb6f0("super_sprint", "ruby_boss", 40);

    if(spawn.var_790754450bafbc7a != "" && spawn.var_9319a7e87de7830f != "") {
      agent utility::function_32b24db3127bff40(spawn.var_790754450bafbc7a, spawn.var_9319a7e87de7830f);
    }
  }

  return agent;
}

function private function_b2e05e824c4148c2() {
  var_6e30eb840c024a84 = "zm_sat_ruby_boss_fight_item_list";
  attacker = isDefined(self.last_dmg_struct) ? self.last_dmg_struct.eattacker : undefined;
  var_55f94a869dd7e4d5 = isPlayer(attacker) && attacker armor::function_22290101992e4874() <= 1;

  if(isstartstr(self.subclass, "zombie_base_armored") && var_55f94a869dd7e4d5) {
    var_6e30eb840c024a84 = "zm_sat_ruby_boss_fight_armored_item_list";
  }

  var_16bbbc8e16421337 = {
    #droppos: self.origin, #dropquantity: 1, #droplist: var_6e30eb840c024a84
  };
  return var_16bbbc8e16421337;
}

function private function_18631629eca705b6() {
  self.var_8a4a028d85dfb5c7 = 0;
  self notify(#"hash_50970dbed772e95d");
}

function private function_414181fdea1fdf23() {
  center = level.var_4cf3138664b652b6.origin ?? level.zombie_neptune.origin;

  if(!center) {
    return;
  }

  foreach(zombie in getaiarrayinradius(center, 4000, "team_two_hundred")) {
    if(isDefined(level.var_5813417cdbda6704)) {
      throttle::throttle_wait_in_queue(level.var_5813417cdbda6704, zombie);
    }

    if(zombie != level.zombie_neptune) {
      zombie kill();
    }
  }
}