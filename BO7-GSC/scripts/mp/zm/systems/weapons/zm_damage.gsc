/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\weapons\zm_damage.gsc
*******************************************************/

#using script_11083f13727030d8;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using script_5560f3066718e34c;
#using scripts\common\ai\aitypes\shared\zombie\zombie_damage.gsc;
#using script_734dce84c468439b;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\game_utility;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;
#using scripts\common\weapon;
#using scripts\mp\damagefeedback;
#using scripts\mp\events;
#using scripts\mp\mp_agent_damage;

#namespace namespace_d50fa30cd4ed0709;

function function_908a2dcbd3569390() {
  level callback::add("on_zombie_ai_spawned", &function_9017dc37305f15e9);
  level callback::add("on_agent_spawned", &function_eb6d7153e51cc43a);
  level callback::add("on_zombie_ai_killed", &on_zombie_ai_killed);
  level callback::add(#"on_ai_killed", &function_9238338f068b6568);
  scriptable::scriptable_adddamagedcallback(&function_baa87485292b417);
  level.var_19dac4c03e6cd6cb = "evt_zm_core_zombie_objective_impact";
  level.var_e6d6d55c30c55761 = &function_2020d8f8c3d295a8;
  utility::registersharedfunc(#"damage", #"hash_1962174a5b426182", &function_cf13c44da0be1c67);
  utility::registersharedfunc(#"damage", #"hash_537f8ab65c181efd", &function_b9480d70719e3987);

  level thread function_9dbd516a2db8adde();
}

function private function_9017dc37305f15e9(params) {
  self.var_e404556cbd0d36fd = &function_ddf5f982ca376898;
  callback::add("on_zombie_ai_damaged", &on_zombie_ai_damaged);
}

function private function_eb6d7153e51cc43a(params) {
  agent = params.agent;

  if(agent.unittype != "soldier") {
    return;
  }

  agent.var_57700436ec65d38c = [];
  agent.var_d4b7ed447e2bf50c = [];
  agent.var_e404556cbd0d36fd = &function_e404556cbd0d36fd;
  agent callback::add("on_soldier_ai_damaged", &on_agent_ai_damaged);
}

function function_ddf5f982ca376898(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_6e998899533df3cf) {
  if(utility::issharedfuncdefined(#"zombie", #"hash_5b5c73998683a47") && isPlayer(eattacker) && eattacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"aether_shroud_shadow_blade")) {
    if(eattacker.var_1136ead1ffb2b240 && smeansofdeath == "MOD_MELEE") {
      smeansofdeath = "MOD_ELEMENTAL_DARK";
    }
  }

  if(eattacker.var_bc3aafee8dfa99f5 && utility::issharedfuncdefined(#"zombie", #"hash_5b5c73998683a47") && isPlayer(eattacker.var_bd22ba6c600a23a3) && eattacker.var_bd22ba6c600a23a3 utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"brainrot_plague")) {
    var_5861616f59906e99 = level.zombie_augments[#"brainrot_plague"].var_5861616f59906e99 ?? 0;
    var_5861616f59906e99 *= 100;

    if(isDefined(self.aicategory)) {
      if(self.aicategory == "special") {
        var_5861616f59906e99 = level.zombie_augments[#"brainrot_plague"].var_19e1bcd5e5d7f5fc ?? 0;
        var_5861616f59906e99 *= 100;
      }
    }

    if(var_5861616f59906e99 > 0 && utility::percent_chance(var_5861616f59906e99) && self[[level.ammo_mods["brainrot"].var_866744e27c70eb1c]]() && !(self.aicategory == "elite" || self.aicategory == "hvt")) {
      if(utility::issharedfuncdefined(#"zombie", #"brainrot_zombie")) {
        utility::callsharedfunc(#"zombie", #"brainrot_zombie", 0, eattacker.var_bd22ba6c600a23a3, undefined, undefined, undefined, undefined, undefined, 1);
        sparams = spawnStruct();
        sparams.ammomod_name = "brainrot";
        sparams.sweapon = sweapon;
        sparams.victim = self;
        eattacker.var_bd22ba6c600a23a3 callback::callback("ammomod_proc", sparams);
        return 0;
      }
    }
  }

  dmg_struct = zombie_damage::function_a587aa40426102e2(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon);

  if(isDefined(self.last_dmg_struct)) {
    dmg_struct.num_hits = self.last_dmg_struct.num_hits;
  } else {
    dmg_struct.num_hits = 0;
  }

  dmg_struct.num_hits++;

  if(self.aicategory === "boss" && isDefined(eattacker.var_7bf6812e0ef8bdc9)) {
    eattacker.var_7bf6812e0ef8bdc9++;
  }

  var_f701773818298fb4 = 1;

  if(isPlayer(eattacker) && utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
    var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](eattacker, self);
  }

  if(var_f701773818298fb4) {
    dmg_struct.var_5e5a2456deacd236 = zombie_damage::function_d6b3758de76a3b86(dmg_struct);
  }

  assert(isDefined(dmg_struct.idamage));

  if(zombie_damage::function_218789887de1faa7(eattacker, objweapon, smeansofdeath)) {
    attacker_team = dmg_struct.eattacker.owner.team ?? dmg_struct.eattacker.team;

    if(!dmg_struct.eattacker.allowfriendlyfire && self.team == attacker_team && self.var_43c7f6cb12eee2ee) {
      callback::callback("friendly_zombie_damage", dmg_struct);
    }

    if(isPlayer(eattacker) && self.team != attacker_team) {
      if(self.var_698cf8d8d4a8cbb9) {
        eattacker damagefeedback::updatedamagefeedback("none");
      } else {
        eattacker damagefeedback::updatedamagefeedback("standard", 0);
      }
    }

    return 0;
  }

  if(self.var_7037157e68c4992b == dmg_struct.idamage) {
    dmg_struct.var_d33b5d20cf3b0e9b = 1;
    self.var_7037157e68c4992b = undefined;
  }

  dmg_struct.idamage = zombie_damage::function_cef159ba09a96f98(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_40c3998760e0b954(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_e01c2c6191f04821(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_5fc0f527cde63905(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_b9821f08dcbdc9d0(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_881dfa87252ee0ea(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_579261f41dfd0572(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_e20f670a9518dbc0(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_e06f2d26a28d8093(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_fe961b174c288da0(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_6da586fdebc81509(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_87aebf397086e82f(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_920710da910e04e8(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_eb7d5e5b35444c8b(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_a5d75273b1b77ffb(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_e031bc5b6d914320(dmg_struct);
  assert(isDefined(dmg_struct.idamage));
  dmg_struct.idamage = zombie_damage::function_23f0f83c55de1ad(dmg_struct);

  if(!isalive(self)) {
    return 0;
  }

  if(isPlayer(dmg_struct.eattacker)) {
    ammo_mod::function_2b3d663bec0b9154(dmg_struct);
    dmg_struct.var_bd22ba6c600a23a3 = self.var_bd22ba6c600a23a3;
  }

  zombie_damage::function_4c0271ca813287de(dmg_struct);
  thread zombie_damage::function_5e0726f38f46a382(dmg_struct.eattacker, dmg_struct.var_4f9d5587bf9a2b1e, dmg_struct.metabonename);
  zombie_damage::function_40c3998760e0b954(dmg_struct);
  zombie_damage::function_960f65c8626d199b(dmg_struct);
  zombie_damage::function_10e5fc0c6d63f99c(dmg_struct);
  zombie_damage::function_465118f4b59b23c5(dmg_struct);
  zombie_damage::function_bccc7eb65bfbb479(dmg_struct);
  zombie_damage::function_1f965cbbc7f5d5e7(dmg_struct);
  zombie_damage::function_f02b21908b7bd90d(dmg_struct);

  if(self.killondamage) {
    dmg_struct.idamage = self.health;
  }

  zombie_damage::function_412edc11feba5a17(dmg_struct);
  dmg_struct.var_4a35b23c8f46b6dd = dmg_struct.idamage <= 0;

  if(level.var_cdca5e730e05bc39) {
    dmg_struct.var_4a35b23c8f46b6dd = val::get("damageshield");
  }

  if(!val::get("damage_knockback")) {
    self.modifiedidflags |= 4;
  }

  if(isDefined(eattacker) && (isPlayer(eattacker) || isPlayer(eattacker.owner))) {
    eplayer = eattacker;
    var_b67d4fdd1ab59745 = undefined;
    var_2783eb34c3422e11 = undefined;
    var_872441d0c7141a22 = dmg_struct.var_5e5a2456deacd236;

    if(eplayer.var_525de68277d988e5) {
      var_872441d0c7141a22 = eplayer.var_525de68277d988e5;
      eplayer.var_525de68277d988e5 = undefined;
    }

    if(eattacker.classname === "misc_turret" && isPlayer(eattacker.occupants["gunner"])) {
      eplayer = eattacker.occupants["gunner"];
    } else if(isPlayer(eattacker.owner)) {
      eplayer = eattacker.owner;
    }

    if(isPlayer(eplayer)) {
      if(isDefined(eplayer.pers["participation"])) {
        if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(eplayer))) {
          if(isDefined(eplayer.leaderboarddata["participation"])) {
            eplayer.leaderboarddata["participation"] = eplayer.leaderboarddata["participation"] + 1;
          }

          if(isDefined(level.leaderboardfunc["participation"])) {
            [[level.leaderboardfunc["participation"]]](eplayer, 1);
          }

          assert(isint(1) || isfloat(1), "<dev string:x24>");

          if(isDefined(eplayer.pers["participation"])) {
            eplayer.pers["participation"] = eplayer.pers["participation"] + 1;
          }
        }
      } else {
        eplayer.pers["participation"] = 1;
      }
    }

    if(isarray(self.elementalweakness) && isDefined(var_872441d0c7141a22)) {
      var_b67d4fdd1ab59745 = self.elementalweakness[var_872441d0c7141a22];
    }

    if(!dmg_struct.var_d20799805edf0194 && mp_agent_damage::function_e7d118eb7b017fa4()) {
      mp_agent_damage::function_eb8ba16055d6da7c(eplayer, self, shitloc, smeansofdeath, objweapon, int(dmg_struct.idamage), vpoint, dmg_struct.var_4a35b23c8f46b6dd, var_872441d0c7141a22, dmg_struct.biscritical, dmg_struct.var_4f9d5587bf9a2b1e || dmg_struct.var_bf04190d02308ec8, undefined, 0, einflictor);
    }

    if(isPlayer(eattacker) && dmg_struct.idamage > 0 && shitloc != "shield" && !isDefined(var_2783eb34c3422e11)) {
      if(damagefeedback::isusingstackablehitmarker()) {
        isbulletdamage = utility::isbulletdamage(smeansofdeath);
        isweaponkillstreak = weapon::iskillstreakweapon(objweapon);
        var_c3b5e08c98a28e3a = isweaponkillstreak && (eattacker utility::isusingremote() || weapon::function_1344ad15d2d7bd21(objweapon));
        var_795e8a31194a39ac = damagefeedback::function_63bdec1d3fd95d25(0, self, isbulletdamage, objweapon, smeansofdeath == "MOD_EXECUTION", smeansofdeath == "MOD_EXPLOSIVE_BULLET", isweaponkillstreak, var_c3b5e08c98a28e3a);
        var_53656931dee7c08e = 0;

        if(isnullweapon(objweapon)) {
          var_53656931dee7c08e = 0;
        } else {
          var_53656931dee7c08e = weapon::isprimaryweapon(objweapon);
        }

        hitmarkercategory = damagefeedback::function_a2c239c0552433dd(eattacker, sweapon, smeansofdeath, isbulletdamage, weapon::iskillstreakweapon(objweapon), var_53656931dee7c08e, weapon::iswonderweapon(objweapon), var_c3b5e08c98a28e3a);

        if(self.var_698cf8d8d4a8cbb9) {
          eattacker damagefeedback::updatedamagefeedback("none");
        } else {
          eattacker damagefeedback::updatedamagefeedback("standard", dmg_struct.idamage >= self.health, dmg_struct.biscritical, undefined, undefined, undefined, undefined, undefined, var_795e8a31194a39ac, undefined, undefined, hitmarkercategory);
        }
      } else if(self.var_698cf8d8d4a8cbb9) {
        eattacker damagefeedback::updatedamagefeedback("none");
      } else {
        eattacker damagefeedback::updatedamagefeedback("standard", dmg_struct.idamage >= self.health);
      }
    }
  }

  if(isDefined(eattacker) && eattacker vehicle::is_vehicle()) {
    eattacker notify(#"hash_7bafb4378d0bb015", self);
  }

  self.var_f8128ec93742e435 = self.var_f8128ec93742e435 ? self.var_f8128ec93742e435 + dmg_struct.idamage : dmg_struct.idamage;
  self.last_dmg_struct = dmg_struct;
  callback::callback("on_zombie_ai_damaged", dmg_struct);
  callback::callback("on_agent_ai_damaged", dmg_struct);
  return int(dmg_struct.idamage);
}

function private on_zombie_ai_damaged(dmg_struct) {
  if(isPlayer(dmg_struct.eattacker) && isDefined(self.var_57700436ec65d38c)) {
    self.var_57700436ec65d38c = arraycombineunique(self.var_57700436ec65d38c, [dmg_struct.eattacker]);
  }

  if(dmg_struct.eattacker && self.var_57700436ec65d38c && dmg_struct.eattacker vehicle::is_vehicle() && isPlayer(dmg_struct.eattacker.occupants["driver"])) {
    self.var_57700436ec65d38c = arraycombineunique(self.var_57700436ec65d38c, [dmg_struct.eattacker.occupants["driver"]]);
  }

  if(isPlayer(dmg_struct.eattacker) && isDefined(self.var_d4b7ed447e2bf50c) && isDefined(dmg_struct.sweapon)) {
    playernum = dmg_struct.eattacker getentitynumber();
    weapon = dmg_struct.eattacker weapon_utility::function_8097c50c526bd683(dmg_struct.sweapon) ?? dmg_struct.sweapon;
    self.var_d4b7ed447e2bf50c[playernum] = weapon;
  }

  vehicle_damage::function_182f0b7ab120aa9b(dmg_struct);
  thread zombie_damage::function_9238df0f5f57170a(dmg_struct);
}

function private function_87313ec79ffb904b(vehicle, zombie, bpbundle, vehbundle) {
  if(vehicle.owner && vehicle.owner utility::ent_flag("powerup_insta_kill_active")) {
    if(zombie.aicategory == "normal") {
      return (bpbundle.var_912e17053cb5355b ?? vehbundle.damage.var_912e17053cb5355b ?? 0);
    }
  }

  return false;
}

function private function_cf13c44da0be1c67(var_8a871acb1f1990b7, vehicle, zombie, var_e2135a579d15e713, var_a3284cac5767137e) {
  if(var_e2135a579d15e713.var_c4ad89374f89e4fa < 100 && vehicle isboosting()) {
    var_8a871acb1f1990b7 *= var_e2135a579d15e713.var_c4ad89374f89e4fa / 100;
  }

  var_912e17053cb5355b = function_87313ec79ffb904b(vehicle, zombie, var_e2135a579d15e713, var_a3284cac5767137e);
  var_8a871acb1f1990b7 *= 1 - var_912e17053cb5355b;
  return var_8a871acb1f1990b7;
}

function private function_b9480d70719e3987(vehicle, zombie, bpbundle, vehbundle) {
  if(zombie.aicategory == "hvt") {
    if(zombie.var_698cf8d8d4a8cbb9) {
      var_1889ca0c89277604 = bpbundle.var_fa48302c37050304 ?? vehbundle.damage.var_fa48302c37050304 ?? 0;
    } else {
      var_1889ca0c89277604 = bpbundle.var_63e605add1ac73ba ?? vehbundle.damage.var_63e605add1ac73ba ?? 0;
    }
  } else if(zombie.aicategory == "normal") {
    if(zombie.var_698cf8d8d4a8cbb9) {
      var_1889ca0c89277604 = bpbundle.var_64b24ab0b2b62645 ?? vehbundle.damage.var_64b24ab0b2b62645 ?? 0;
    } else {
      var_1889ca0c89277604 = bpbundle.var_629984d018f37877 ?? vehbundle.damage.var_629984d018f37877 ?? 0;
    }
  } else if(zombie.aicategory == "special") {
    if(zombie.var_698cf8d8d4a8cbb9) {
      var_1889ca0c89277604 = bpbundle.var_51958896b0e42223 ?? vehbundle.damage.var_51958896b0e42223 ?? 0;
    } else {
      var_1889ca0c89277604 = bpbundle.var_67ee6478ec16e55d ?? vehbundle.damage.var_67ee6478ec16e55d ?? 0;
    }
  } else if(zombie.aicategory == "elite") {
    if(zombie.var_698cf8d8d4a8cbb9) {
      var_1889ca0c89277604 = bpbundle.var_5eeb3e9d4656cc4f ?? vehbundle.damage.var_5eeb3e9d4656cc4f ?? 0;
    } else {
      var_1889ca0c89277604 = bpbundle.var_c628f12f50dc18e1 ?? vehbundle.damage.var_c628f12f50dc18e1 ?? 0;
    }
  }

  return var_1889ca0c89277604;
}

function private on_zombie_ai_killed(params) {
  playerattacker = params.eattacker;

  if(isDefined(playerattacker) && !isPlayer(playerattacker) && isPlayer(playerattacker.owner)) {
    playerattacker = playerattacker.owner;
  }

  if(!isPlayer(playerattacker)) {
    return;
  }

  function_fd3a7fe5f596880d(playerattacker, params.einflictor, params.objweapon, params.smeansofdeath);
}

function function_fd3a7fe5f596880d(playerattacker, einflictor, objweapon, smeansofdeath) {
  if(!isPlayer(playerattacker) || self.var_4ed7db6a0182ca99) {
    return;
  }

  playerattacker stats::function_ee7ea2a7c2c198f3();
  playerattacker thread mp_agent_damage::updaterecentagentkills(self, einflictor, objweapon);

  if(isDefined(objweapon)) {
    events::function_6c7ad7001bc34550(objweapon, smeansofdeath, einflictor);
  }

  self.var_4ed7db6a0182ca99 = 1;
}

function function_e404556cbd0d36fd(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_6e998899533df3cf) {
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
  dmg_struct.timehit = gettime();

  if(isDefined(self.last_dmg_struct)) {
    dmg_struct.num_hits = self.last_dmg_struct.num_hits;
  } else {
    dmg_struct.num_hits = 0;
  }

  dmg_struct.num_hits++;
  final_damage = dmg_struct.idamage;

  if(isarray(level.var_e8f6b03121a2f56d)) {
    foreach(func in level.var_e8f6b03121a2f56d) {
      new_damage = self[[func]](dmg_struct);

      if(new_damage != -1) {
        final_damage = new_damage;
      }
    }
  }

  if(dmg_struct.eattacker.var_81dcc244c7c4591e) {
    dmg_struct.eattacker.var_81dcc244c7c4591e = undefined;

    if(self.aicategory != "boss") {
      dmg_struct.biscritical = 1;

      if(dmg_struct.idflags & 262144) {
        weapondamagetype = 2;
      } else {
        weapondamagetype = 0;
      }

      var_ea007afa6a78065 = weapongetdamagelocationmodifier(dmg_struct.objweapon, "head", weapondamagetype);

      if(isDefined(var_ea007afa6a78065)) {
        var_25ebc911e358603c = dmg_struct.idamage * (var_ea007afa6a78065 - 1);
        final_damage = dmg_struct.idamage + var_25ebc911e358603c;
      }
    }
  }

  dmg_struct.idamage = final_damage;
  dmg_struct.var_4a35b23c8f46b6dd = dmg_struct.idamage <= 0;

  if(isPlayer(dmg_struct.eattacker) && dmg_struct.idamage >= 0 && dmg_struct.shitloc != "shield") {
    if(dmg_struct.shitloc == "head" || dmg_struct.shitloc == "helmet" || dmg_struct.shitloc == "neck") {
      dmg_struct.biscritical = 1;
    }

    if(!dmg_struct.var_e221bd97b44a30c6) {
      dmg_struct.eattacker damagefeedback::updatedamagefeedback("standard", dmg_struct.idamage >= self.health, dmg_struct.biscritical);
    }

    if(!self.doinglongdeath && !dmg_struct.var_d20799805edf0194 && mp_agent_damage::function_e257c518b45c4dbb()) {
      mp_agent_damage::function_eb8ba16055d6da7c(dmg_struct.eattacker, self, dmg_struct.shitloc, dmg_struct.smeansofdeath, dmg_struct.sweapon, int(dmg_struct.idamage), dmg_struct.vpoint, dmg_struct.var_4a35b23c8f46b6dd, dmg_struct.var_5e5a2456deacd236, dmg_struct.biscritical, dmg_struct.var_4f9d5587bf9a2b1e);
    }
  }

  self.last_dmg_struct = dmg_struct;

  if(isPlayer(dmg_struct.eattacker) && level.gametypebundle.var_451ef421f1fcc5ad) {
    ammo_mod::function_2b3d663bec0b9154(dmg_struct);
    dmg_struct.var_bd22ba6c600a23a3 = self.var_bd22ba6c600a23a3;
  }

  callback::callback("on_soldier_ai_damaged", dmg_struct);
  callback::callback("on_agent_ai_damaged", dmg_struct);
  return int(final_damage);
}

function private on_agent_ai_damaged(dmg_struct) {
  if(isPlayer(dmg_struct.eattacker) && isDefined(self.var_57700436ec65d38c)) {
    self.var_57700436ec65d38c = arraycombineunique(self.var_57700436ec65d38c, [dmg_struct.eattacker]);
  }

  if(isPlayer(dmg_struct.eattacker) && isDefined(self.var_d4b7ed447e2bf50c) && isDefined(dmg_struct.sweapon)) {
    playernum = dmg_struct.eattacker getentitynumber();
    weapon = dmg_struct.eattacker weapon_utility::function_8097c50c526bd683(dmg_struct.sweapon) ?? dmg_struct.sweapon;
    self.var_d4b7ed447e2bf50c[playernum] = weapon;
  }
}

function private function_9238338f068b6568(params) {
  namespace_e4660467b9c59405::removefromcharactersarray();
}

function function_616a001ab0405289(func, var_af70f02bb9462edd) {
  if(!isDefined(self.var_4f006656feac822d)) {
    self.var_4f006656feac822d = [];
  }

  self.var_4f006656feac822d[self.var_4f006656feac822d.size] = func;

  if(isDefined(var_af70f02bb9462edd)) {
    self.var_af70f02bb9462edd = var_af70f02bb9462edd;
  }
}

function function_c31f9d79d5ceb7ec(func, var_af70f02bb9462edd) {
  if(isDefined(var_af70f02bb9462edd)) {
    self.var_af70f02bb9462edd = var_af70f02bb9462edd;
  }

  if(!isDefined(self.var_4f006656feac822d)) {
    return;
  }

  self.var_4f006656feac822d = arrayremove(self.var_4f006656feac822d, func);
}

function private function_4a51e3a9b7f9ab58(dmg_struct) {
  if(isarray(self.var_4f006656feac822d)) {
    for(var_1cc7f3cdaac35cf7 = 0; var_1cc7f3cdaac35cf7 < self.var_4f006656feac822d.size; var_1cc7f3cdaac35cf7++) {
      func = self.var_4f006656feac822d[var_1cc7f3cdaac35cf7];
      profilestart();
      new_damage = self[[func]](dmg_struct);
      profilestop();
      assert(isDefined(new_damage));

      if(isDefined(new_damage) && new_damage != -1) {
        dmg_struct.idamage = new_damage;
        dmg_struct.var_4a35b23c8f46b6dd = new_damage <= 0;
        dmg_struct.killingblow = dmg_struct.idamage >= self.health;
      }
    }
  }
}

function private function_baa87485292b417(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  profilestart();

  if(!isDefined(instance) || !instance.var_af70f02bb9462edd) {
    profilestop();
    return;
  }

  if(isai(eattacker) && instance.attractor) {
    profilestop();
    return;
  }

  var_7b5337d2b1e44bdc = isDefined(instance.health);

  if(var_7b5337d2b1e44bdc && instance.health <= 0) {
    profilestop();
    return;
  }

  shitloc = "none";
  timeoffset = undefined;
  dmg_struct = instance zombie_damage::function_a587aa40426102e2(einflictor, eattacker, idamage, idflags, smeansofdeath, objweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon);
  dmg_struct.var_4a35b23c8f46b6dd = dmg_struct.idamage <= 0;
  dmg_struct.killingblow = var_7b5337d2b1e44bdc && dmg_struct.idamage >= instance.health;
  dmg_struct.instance = instance;
  dmg_struct.var_5e5a2456deacd236 = instance zombie_damage::get_element(dmg_struct.objweapon, dmg_struct.eattacker, dmg_struct.smeansofdeath, dmg_struct.einflictor);
  instance function_4a51e3a9b7f9ab58(dmg_struct);
  isbulletdamage = utility::isbulletdamage(dmg_struct.smeansofdeath);
  hitmarkercategory = instance.var_f1cea18296af82be ?? 3;
  var_795e8a31194a39ac = damagefeedback::function_63bdec1d3fd95d25(0, undefined, isbulletdamage, dmg_struct.objweapon);

  if(!instance.var_436fc13baa7377d8) {
    mp_agent_damage::function_eb8ba16055d6da7c(dmg_struct.eattacker, dmg_struct.instance, dmg_struct.shitloc, dmg_struct.smeansofdeath, dmg_struct.objweapon, int(dmg_struct.idamage), dmg_struct.vpoint, dmg_struct.var_4a35b23c8f46b6dd, dmg_struct.var_5e5a2456deacd236, dmg_struct.biscritical, dmg_struct.var_4f9d5587bf9a2b1e);
  }

  if(!instance.var_18d4007b123c953a) {
    eattacker damagefeedback::updatedamagefeedback(!dmg_struct.var_4a35b23c8f46b6dd ? "standard" : "hitspawnprotect", dmg_struct.killingblow, dmg_struct.biscritical, undefined, 0, 1, undefined, undefined, var_795e8a31194a39ac, undefined, undefined, hitmarkercategory);
  }

  if(var_7b5337d2b1e44bdc && !dmg_struct.var_4a35b23c8f46b6dd) {
    if(dmg_struct.killingblow) {
      instance.health = 0;
      instance.var_af70f02bb9462edd = 0;
      instance callback::callback(#"hash_11e40a4909e138f7", dmg_struct);
    } else {
      instance.health -= dmg_struct.idamage;
    }
  }

  profilestop();
}

function function_2020d8f8c3d295a8(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(!instance.health) {
    return idamage;
  }

  dmg_struct = {
    #partname: partname, #modelindex: modelindex, #shitloc: "none", #vpoint: vpoint, #vdir: vdir, #objweapon: objweapon, #sweapon: objweapon, #smeansofdeath: smeansofdeath, #idflags: idflags, #idamage: idamage, #instance: instance, #eattacker: eattacker, #einflictor: einflictor
  };
  dmg_struct.idamage = instance zombie_damage::function_cef159ba09a96f98(dmg_struct);
  dmg_struct.idamage = instance zombie_damage::function_b9821f08dcbdc9d0(dmg_struct);
  dmg_struct.idamage = instance zombie_damage::function_881dfa87252ee0ea(dmg_struct);
  dmg_struct.idamage = instance zombie_damage::function_e06f2d26a28d8093(dmg_struct);
  dmg_struct.idamage = instance zombie_damage::function_fe961b174c288da0(dmg_struct);
  dmg_struct.idamage = instance zombie_damage::function_6da586fdebc81509(dmg_struct);
  dmg_struct.idamage = instance zombie_damage::function_eb7d5e5b35444c8b(dmg_struct);
  dmg_struct.idamage = instance zombie_damage::function_e031bc5b6d914320(dmg_struct);
  return dmg_struct.idamage;
}

function function_48a33238da7cf2f5() {
  if(getdvarint(@ "hash_8a8ff6ed00ccc7a", 0)) {
    setDvar(@ "hash_8a8ff6ed00ccc7a", 0);
  } else {
    setDvar(@ "hash_8a8ff6ed00ccc7a", 1);
  }

  iprintlnbold("<dev string:x4a>" + getdvarint(@ "hash_8a8ff6ed00ccc7a", 0));
}

function function_4253f4aae0942bb7() {
  var_845a25b1d22883b5 = "<dev string:x66>";

  if(getdvarint(@ "hash_1661f35e34f544eb", 0)) {
    setDvar(@ "hash_1661f35e34f544eb", 0);
  } else {
    setDvar(@ "hash_1661f35e34f544eb", 1);

    if(!getdvarint(@ "hash_8a8ff6ed00ccc7a", 0)) {
      setDvar(@ "hash_8a8ff6ed00ccc7a", 1);
      var_845a25b1d22883b5 = "<dev string:x67>";
    }
  }

  iprintlnbold(var_845a25b1d22883b5 + "<dev string:x99>" + getdvarint(@ "hash_1661f35e34f544eb", 0));
}

function function_9dbd516a2db8adde() {
  devgui::function_9082edeb5db93280("<dev string:xbb>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xc6>", "<dev string:xe5>", &function_48a33238da7cf2f5, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x104>", "<dev string:x127>", &function_4253f4aae0942bb7, 0);
  devgui::function_77df7fe7dd273e10();
}

# /