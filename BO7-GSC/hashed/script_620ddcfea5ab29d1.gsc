/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_620ddcfea5ab29d1.gsc
**********************************************/

#using script_2b51dca51198db31;
#using script_49e4a4c208f44b76;
#using script_5ad24b30e5045cbe;
#using scripts\common\ai\aitypes\shared\zombie\zombie_damage.gsc;
#using scripts\common\callbacks;
#using scripts\common\game_utility;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\armor;
#using scripts\mp\damagefeedback;
#using scripts\mp\mp_agent_damage;

#namespace namespace_fc3386e9d08bcaa9;

function private autoexec __init__system__() {
  system::register(#"mp_damage", undefined, undefined, &init);
}

function private init() {
  level callback::add("on_zombie_ai_spawned", &function_9017dc37305f15e9);
  level callback::add("on_agent_spawned", &function_eb6d7153e51cc43a);
  level callback::add("on_zombie_ai_killed", &on_zombie_ai_killed);
  level callback::add(#"on_ai_killed", &function_9238338f068b6568);
  callback::get_template("zombie") callback::add("on_zombie_ai_damaged", &on_zombie_ai_damaged);
}

function private function_eb6d7153e51cc43a(params) {
  agent = params.agent;

  if(agent.unittype != "soldier") {
    return;
  }

  agent.var_e404556cbd0d36fd = &function_88e5812bbeba2168;
  agent.var_57700436ec65d38c = [];
  agent.var_d4b7ed447e2bf50c = [];
  agent callback::add("on_soldier_ai_damaged", &on_soldier_ai_damaged);
}

function private function_9017dc37305f15e9(params) {
  self.var_e404556cbd0d36fd = &function_ddf5f982ca376898;
}

function function_ddf5f982ca376898(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_6e998899533df3cf) {
  dmg_struct = zombie_damage::function_a587aa40426102e2(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon);

  if(isDefined(self.last_dmg_struct)) {
    dmg_struct.num_hits = self.last_dmg_struct.num_hits;
  } else {
    dmg_struct.num_hits = 0;
  }

  dmg_struct.num_hits++;

  if(zombie_damage::function_218789887de1faa7(eattacker, objweapon, smeansofdeath)) {
    if(isPlayer(eattacker) && self.team != eattacker.team) {
      eattacker damagefeedback::updatedamagefeedback("standard", 0);
    }

    return 0;
  }

  if(self.var_7037157e68c4992b == dmg_struct.idamage) {
    dmg_struct.var_d33b5d20cf3b0e9b = 1;
    self.var_7037157e68c4992b = undefined;
  }

  dmg_struct.idamage = zombie_damage::function_cef159ba09a96f98(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_b9821f08dcbdc9d0(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_881dfa87252ee0ea(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_579261f41dfd0572(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_e20f670a9518dbc0(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_e06f2d26a28d8093(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_2bf9dd60a4f921ca(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_bccc7eb65bfbb479(dmg_struct);
  assert(dmg_struct.idamage > 0 && int(dmg_struct.idamage) > 0);
  dmg_struct.idamage = zombie_damage::function_23f0f83c55de1ad(dmg_struct);

  if(isDefined(dmg_struct.eattacker) && isPlayer(dmg_struct.eattacker.owner)) {
    dmg_struct.eattacker = dmg_struct.eattacker.owner;
  }

  if(isexplosivedamagemod(smeansofdeath)) {
    if(utility::issharedfuncdefined(#"thermobaric_grenade", #"thermobaric_additional_explosive_damage")) {
      dmg_struct.idamage += [[utility::getsharedfunc(#"thermobaric_grenade", #"thermobaric_additional_explosive_damage")]](self, eattacker, dmg_struct.idamage);
    }
  }

  zombie_damage::function_4c0271ca813287de(dmg_struct);
  headshot = damage_utility::isheadshot(dmg_struct.shitloc, dmg_struct.smeansofdeath, dmg_struct.eattacker);

  if(!headshot && isDefined(self.armorhealth) && self.armorhealth > 0 && dmg_struct.smeansofdeath != "MOD_CRUSH" && (!isDefined(self.var_f424a6135c1dd01f) || !(isDefined(dmg_struct.einflictor) && arraycontains(self.var_f424a6135c1dd01f, dmg_struct.einflictor)))) {
    initial_damage = dmg_struct.idamage;
    unmodifieddamage = dmg_struct.idamage;
    [dmg_struct.idamage, lightarmordamage] = armor::function_4875d04d69b22ae(dmg_struct.eattacker, dmg_struct.einflictor, self, dmg_struct.idamage, dmg_struct.objweapon, dmg_struct.smeansofdeath, dmg_struct.shitloc, dmg_struct.idflags, initial_damage, unmodifieddamage);

    if(dmg_struct.idamage <= 0 && lightarmordamage > 0) {
      dmg_struct.idamage = 1;
      self.health += 1;
    }

    if(lightarmordamage > 0) {
      dmg_struct.var_4f9d5587bf9a2b1e = 1;
    }
  }

  thread zombie_damage::function_5e0726f38f46a382(dmg_struct, "hitarmorlight");
  zombie_damage::function_960f65c8626d199b(dmg_struct);
  zombie_damage::function_10e5fc0c6d63f99c(dmg_struct);
  zombie_damage::function_465118f4b59b23c5(dmg_struct);
  zombie_damage::function_1f965cbbc7f5d5e7(dmg_struct);
  zombie_damage::function_f02b21908b7bd90d(dmg_struct);

  if(self.killondamage) {
    dmg_struct.idamage = self.health;
  }

  dmg_struct.var_4a35b23c8f46b6dd = dmg_struct.idamage <= 0;

  if(isDefined(eattacker) && (isPlayer(eattacker) || isPlayer(eattacker.owner))) {
    eplayer = eattacker;
    var_b67d4fdd1ab59745 = undefined;
    var_2783eb34c3422e11 = undefined;

    if(isPlayer(eattacker.owner)) {
      eplayer = eattacker.owner;
    }

    if(level.gamemodebundle.var_7e288d244d3717ca || getdvarint(@ "hash_1661f35e34f544eb", 0)) {
      mp_agent_damage::function_eb8ba16055d6da7c(eplayer, self, shitloc, smeansofdeath, objweapon, int(dmg_struct.idamage), vpoint, dmg_struct.var_4a35b23c8f46b6dd, undefined, dmg_struct.biscritical, dmg_struct.var_4f9d5587bf9a2b1e);
    }

    if(isPlayer(eattacker) && dmg_struct.idamage > 0 && shitloc != "shield" && !isDefined(var_2783eb34c3422e11)) {
      eattacker damagefeedback::updatedamagefeedback("standard", dmg_struct.idamage >= self.health, dmg_struct.biscritical);
    }
  }

  self.last_dmg_struct = dmg_struct;
  callback::callback("on_zombie_ai_damaged", dmg_struct);

  if(isDefined(eattacker) && isDefined(eattacker.var_8fba9b5d0aba37e2)) {
    var_dda424c349037c52 = 200;

    if(isDefined(dmg_struct) && isDefined(dmg_struct.idamage)) {
      dmg_struct.idamage *= var_dda424c349037c52;
    }
  }

  var_c354cbe81abad2 = int(dmg_struct.idamage);

  if(!isDefined(var_c354cbe81abad2) || var_c354cbe81abad2 < 0) {
    assert(0);
    var_c354cbe81abad2 = 0;
  }

  return var_c354cbe81abad2;
}

function private on_zombie_ai_damaged(dmg_struct) {
  damage_utility::function_723dcec170ec23be(dmg_struct.eattacker);

  if(isDefined(dmg_struct.einflictor) && dmg_struct.einflictor vehicle::is_vehicle() && !dmg_struct.einflictor.var_1f9d76cca64c48f6 && dmg_struct.smeansofdeath == "MOD_CRUSH") {
    vehicle = dmg_struct.einflictor;
    player = dmg_struct.eattacker;
    vehicle.var_40354c82734c24cb = 1;

    if(isDefined(dmg_struct.idamage) && isDefined(self)) {
      n_damage = int(dmg_struct.idamage * 0.1);
      vehicle thread vehicle_collide(n_damage);
    }
  }

  thread zombie_damage::function_9238df0f5f57170a(dmg_struct);
}

function vehicle_collide(n_damage) {
  self endon(#"death");
  occupants = vehicle_occupancy::function_8ed9bcd8e9ea74f5(self, 0);

  if(isDefined(occupants)) {
    foreach(occupant in occupants) {
      if(isPlayer(occupant)) {
        occupant playrumbleonpositionforclient("artillery_rumble_heavy", self.origin);
      }
    }
  }

  self dodamage(n_damage, self.origin);
  wait 0.1;
  self.var_40354c82734c24cb = undefined;
}

function private function_fd5f6e73cbb5e11(dmg_struct, shitloc, var_951c89546ec50477) {
  if(shitloc == "head" || shitloc == "neck") {
    dmg_struct.biscritical = 1;
  }

  return dmg_struct.idamage;
}

function function_88e5812bbeba2168(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_6e998899533df3cf) {
  if(game_utility::getgametype() == "gwtdm") {
    attackerishittingteammate = damage::attackerishittingteam(self, eattacker);

    if(attackerishittingteammate) {
      return 0;
    }
  }

  if(self.var_a6ecefe6814132d4) {
    return 0;
  }

  dmg_struct = spawnStruct();
  dmg_struct.einflictor = einflictor;
  dmg_struct.eattacker = eattacker;
  dmg_struct.idamage = idamage;
  dmg_struct.idflags = idflags;
  dmg_struct.smeansofdeath = smeansofdeath;
  dmg_struct.sweapon = sweapon;
  dmg_struct.vpoint = vpoint;
  dmg_struct.vdir = vdir;
  dmg_struct.shitloc = shitloc;
  dmg_struct.timeoffset = timeoffset;
  dmg_struct.modelindex = modelindex;
  dmg_struct.partname = partname;
  dmg_struct.objweapon = objweapon;
  dmg_struct.biscritical = 0;
  dmg_struct.var_4f9d5587bf9a2b1e = 0;

  if(isDefined(self.last_dmg_struct)) {
    dmg_struct.num_hits = self.last_dmg_struct.num_hits;
  } else {
    dmg_struct.num_hits = 0;
  }

  dmg_struct.num_hits++;
  var_951c89546ec50477 = 0;

  if(utility::issharedfuncdefined(#"zombie", #"get_pap_level") && isPlayer(dmg_struct.eattacker)) {
    var_951c89546ec50477 = dmg_struct.eattacker utility::callsharedfunc(#"zombie", #"get_pap_level", dmg_struct.objweapon);
  }

  if(var_951c89546ec50477 >= 1) {
    dmg_struct.idamage /= 2;
  }

  dmg_struct.idamage = function_fd5f6e73cbb5e11(dmg_struct, shitloc, var_951c89546ec50477);

  if(isPlayer(eattacker) && utility::issharedfuncdefined(#"player", #"hash_b0979c1a1f9ea686")) {
    var_4346ca48d4b756d8 = eattacker[[utility::getsharedfunc(#"player", #"hash_b0979c1a1f9ea686")]](dmg_struct);

    if(var_4346ca48d4b756d8 != -1) {
      dmg_struct.idamage = var_4346ca48d4b756d8;
    }
  }

  final_damage = dmg_struct.idamage;

  if(isarray(level.var_e8f6b03121a2f56d)) {
    foreach(func in level.var_e8f6b03121a2f56d) {
      new_damage = self[[func]](dmg_struct);

      if(new_damage != -1) {
        final_damage = new_damage;
      }
    }
  }

  dmg_struct.var_4a35b23c8f46b6dd = final_damage <= 0;

  if(isDefined(eattacker) && (isPlayer(eattacker) || isPlayer(eattacker.owner))) {
    eplayer = eattacker;
    var_5e5a2456deacd236 = undefined;

    if(isPlayer(eattacker.owner)) {
      eplayer = eattacker.owner;
    }

    if(level.gamemodebundle.var_86012212da7b0935 || getdvarint(@ "hash_5e1b3bfc576b756", 0)) {
      mp_agent_damage::function_eb8ba16055d6da7c(eplayer, self, shitloc, smeansofdeath, sweapon, int(final_damage), vpoint, dmg_struct.var_4a35b23c8f46b6dd, var_5e5a2456deacd236, dmg_struct.biscritical, 0);
    }

    if(isPlayer(eattacker) && final_damage > 0 && shitloc != "shield") {
      eattacker damagefeedback::updatedamagefeedback("standard", final_damage >= self.health);
    }
  }

  self.last_dmg_struct = dmg_struct;

  if(isPlayer(dmg_struct.eattacker) && level.gametypebundle.var_451ef421f1fcc5ad && utility::issharedfuncdefined(#"ammomod", #"hash_e25552f4fe9568b3")) {
    utility::callsharedfunc(#"ammomod", #"hash_e25552f4fe9568b3", dmg_struct);
    dmg_struct.var_bd22ba6c600a23a3 = self.var_bd22ba6c600a23a3;
  }

  callback::callback("on_soldier_ai_damaged", dmg_struct);
  return int(final_damage);
}

function private on_soldier_ai_damaged(dmg_struct) {
  damage_utility::function_723dcec170ec23be(dmg_struct.eattacker);

  if(isDefined(dmg_struct.einflictor) && dmg_struct.einflictor vehicle::is_vehicle() && !isDefined(dmg_struct.einflictor.var_762b5d61c5ae33f) && dmg_struct.smeansofdeath == "MOD_CRUSH" && !isDefined(dmg_struct.einflictor.var_40354c82734c24cb) && !level.var_36fe9de96e296f76) {
    vehicle = dmg_struct.einflictor;
    vehicle.var_40354c82734c24cb = 1;
    vehicle playRumbleOnEntity("artillery_rumble_heavy");

    if(isDefined(dmg_struct.idamage) && isDefined(self)) {
      n_damage = int(dmg_struct.idamage * 0.1);
      vehicle thread vehicle_collide(n_damage);
    }
  }
}

function private on_zombie_ai_killed(params) {
  playerattacker = params.eattacker;

  if(isDefined(playerattacker) && !isPlayer(playerattacker) && isPlayer(playerattacker.owner)) {
    playerattacker = playerattacker.owner;
  }

  if(isPlayer(playerattacker)) {
    playerattacker thread mp_agent_damage::updaterecentagentkills(self, params.einflictor, params.objweapon);
  }
}

function private function_9238338f068b6568(params) {
  namespace_e4660467b9c59405::removefromcharactersarray();
}