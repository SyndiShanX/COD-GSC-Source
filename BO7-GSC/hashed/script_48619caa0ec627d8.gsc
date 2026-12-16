/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_48619caa0ec627d8.gsc
**********************************************/

#using script_1069786fefca321e;
#using script_169d47bdecd29782;
#using script_16ea1b94f0f381b3;
#using script_194f8050b4a6d3a1;
#using script_2b51dca51198db31;
#using script_3e14de319bce19ea;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_damage.gsc;
#using scripts\mp\ob\systems\ob_humans.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\game_utility;
#using scripts\common\metabone;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_occupancy;
#using scripts\common\weapon;
#using scripts\mp\armor;
#using scripts\mp\damagefeedback;
#using scripts\mp\gametypes\ob;
#using scripts\mp\mp_agent_damage;
#using scripts\mp\vehicles\damage;
#using scripts\mp\weapons;

#namespace namespace_f2445a4de17ee25;

function function_1f15847c0cdeb124() {
  level.modifyplayerdamage = &function_5ee53cd7d343f5;
  level.var_7879aa3e617f6484 = [];
  level.var_a8be3cca85c8b037 = getdvarint(@ "hash_f6c436971939cdb2", 200);
  setdvarifuninitialized(@ "hash_14ab1422df231908", level.var_bb86f77304f193c4.var_72d9dfb860aed30c ?? 1);
  setdvarifuninitialized(@ "hash_77cd6cb575e98646", level.var_bb86f77304f193c4.var_faec3914eea60d3b ?? 1);
  setdvarifuninitialized(@ "hash_77cd6bb575e98413", level.var_bb86f77304f193c4.var_faec3a14eea60f6e ?? 1);
  setdvarifuninitialized(@ "hash_77cd6ab575e981e0", level.var_bb86f77304f193c4.var_faec3b14eea611a1 ?? 1);
  setdvarifuninitialized(@ "hash_77cd71b575e99145", level.var_bb86f77304f193c4.var_faec3c14eea613d4 ?? 1);
  setdvarifuninitialized(@ "hash_a368b0b00437628a", level.var_bb86f77304f193c4.var_7c6ebeff7b3b1ade ?? 1);
  setdvarifuninitialized(@ "hash_85449c0ffa0bf789", level.var_bb86f77304f193c4.var_294208a9830068be ?? 1);
  setdvarifuninitialized(@ "hash_8d8dd60f44118792", level.var_bb86f77304f193c4.var_e8db2aaa108bd871 ?? 1);
  setdvarifuninitialized(@ "hash_74ad710fed1eb5af", level.var_bb86f77304f193c4.var_8bfbc192af1ec214 ?? 1);
  setdvarifuninitialized(@ "hash_74c3650fed36ce7e", level.var_bb86f77304f193c4.var_8bfbbe92af1ebb7b ?? 1);
  setdvarifuninitialized(@ "hash_942a0c5b99958579", level.var_bb86f77304f193c4.var_a431fc83747baced ?? 0);

  if(level.var_6488d1fb560a08fb && ob::nightmare()) {
    setdvarifuninitialized(@ "hash_e0e770048a0edc4", level.var_bb86f77304f193c4.var_d257ca6b8f90ea61 ?? 1);
  }

  level callback::add("on_zombie_ai_spawned", &function_9017dc37305f15e9);
  level callback::add("on_agent_spawned", &function_eb6d7153e51cc43a);
  level callback::add("on_zombie_ai_killed", &on_zombie_ai_killed);
  level callback::add(#"on_ai_killed", &function_9238338f068b6568);
  level callback::add(#"register_perk", &registerperks);
  level.var_19dac4c03e6cd6cb = "evt_zm_core_zombie_objective_impact";
  level.var_e6d6d55c30c55761 = &function_2020d8f8c3d295a8;
  callback::get_template("zombie") callback::add("on_zombie_ai_damaged", &on_zombie_ai_damaged);
  utility::registersharedfunc(#"damage", #"hash_1962174a5b426182", &function_63d5acc94b1705e5);
  utility::registersharedfunc(#"damage_effects", #"hash_10afaf820ce5cf12", &function_78483e0471fc768c);
  utility::registersharedfunc(#"zombie_damage", #"hash_d276db87d69299de", &function_521e3a9651f4745f);
  level callback::add(#"hash_2346898712859996", &function_78c83af1285b73ae);
  level callback::add(#"hash_6d4c447a77cf9501", &function_c2ba2dacbaea351c);

  level thread function_b6570fb5e3cf972a();
}

function function_5ee53cd7d343f5(einflictor, victim, eattacker, idamage, smeansofdeath, objweapon, vpoint, vdir, shitloc, idflags, var_cdd29ad5d1362c2) {
  var_d2aaf3f10d93c7e9 = getdvarfloat(@ "hash_a368b0b00437628a", level.var_bb86f77304f193c4.var_7c6ebeff7b3b1ade ?? 1);

  if(isDefined(einflictor)) {
    var_67ba7030514c585 = idamage;
    var_3082076e0d180f53 = eattacker.difficulty ?? einflictor.difficulty ?? "difficulty_easy";

    if(einflictor.basearchetype == "soldier" || einflictor.basearchetype == "juggerbot") {
      switch (objweapon.classname) {
        case #"hash_6191aaef9f922f96":
          switch (var_3082076e0d180f53) {
            case #"hash_651f76c0ad6741ec":
              var_67ba7030514c585 = min(200, idamage);
              break;
            case #"hash_5343b465e56ec9a4":
              var_67ba7030514c585 = min(150, idamage);
              break;
            case #"hash_af83e47edfa8900a":
              var_67ba7030514c585 = min(120, idamage);
              break;
            default:
              var_67ba7030514c585 = min(90, idamage);
              break;
          }

          if(einflictor.agent_type == "actor_sat_ob_enemy_basic_soldier_dmr") {
            var_67ba7030514c585 = int(var_67ba7030514c585 * getdvarfloat(@ "hash_8d8dd60f44118792", level.var_bb86f77304f193c4.var_e8db2aaa108bd871 ?? 1));
          }

          break;
        case #"hash_690c0d6a821b42e":
          var_d2aaf3f10d93c7e9 = getdvarfloat(@ "hash_85449c0ffa0bf789", level.var_bb86f77304f193c4.var_294208a9830068be ?? 1);
        default:
          if(var_3082076e0d180f53 == "difficulty_easy" && !level.var_bb86f77304f193c4.var_aab22481530ff9ff) {
            var_d2aaf3f10d93c7e9 = getdvarfloat(@ "hash_74ad710fed1eb5af", level.var_bb86f77304f193c4.var_8bfbc192af1ec214 ?? 1);
          } else if(var_3082076e0d180f53 == "difficulty_darkaether") {
            var_d2aaf3f10d93c7e9 = getdvarfloat(@ "hash_74c3650fed36ce7e", level.var_bb86f77304f193c4.var_8bfbbe92af1ebb7b ?? 1);
          }

          var_67ba7030514c585 = int(idamage * var_d2aaf3f10d93c7e9);
          break;
      }
    } else if(isDefined(eattacker) && eattacker.basearchetype == "soldier") {
      if(objweapon.classname == "rocketlauncher") {
        switch (var_3082076e0d180f53) {
          case #"hash_651f76c0ad6741ec":
            var_67ba7030514c585 = min(200, idamage);
            break;
          case #"hash_5343b465e56ec9a4":
            var_67ba7030514c585 = min(175, idamage);
            break;
          case #"hash_af83e47edfa8900a":
            var_67ba7030514c585 = min(150, idamage);
            break;
          default:
            var_67ba7030514c585 = min(125, idamage);
            break;
        }
      }
    }

    if(einflictor.sentrytype == "ai_sentry_turret" || einflictor.vehiclename == "veh_dag_turret_ob") {
      var_67ba7030514c585 = int(idamage * var_d2aaf3f10d93c7e9);
    }

    if(getdvarint(@ "hash_14ab1422df231908", level.var_bb86f77304f193c4.var_72d9dfb860aed30c ?? 1)) {
      squad = teams::function_72b89edf6b47c40a(self);

      if(squad.players && squad.players.size == 1) {
        switch (var_3082076e0d180f53) {
          case #"hash_651f76c0ad6741ec":
            var_67ba7030514c585 *= getdvarfloat(@ "hash_77cd71b575e99145", level.var_bb86f77304f193c4.var_faec3c14eea613d4 ?? 1);
            break;
          case #"hash_5343b465e56ec9a4":
            var_67ba7030514c585 *= getdvarfloat(@ "hash_77cd6ab575e981e0", level.var_bb86f77304f193c4.var_faec3b14eea611a1 ?? 1);
            break;
          case #"hash_af83e47edfa8900a":
            var_67ba7030514c585 *= getdvarfloat(@ "hash_77cd6bb575e98413", level.var_bb86f77304f193c4.var_faec3a14eea60f6e ?? 1);
            break;
          default:
            var_67ba7030514c585 *= getdvarfloat(@ "hash_77cd6cb575e98646", level.var_bb86f77304f193c4.var_faec3914eea60d3b ?? 1);
            break;
        }
      }
    }

    if(getdvarfloat(@ "hash_942a0c5b99958579", level.var_bb86f77304f193c4.var_a431fc83747baced ?? 0)) {
      squad = teams::function_72b89edf6b47c40a(self);

      if(squad.players && squad.players.size == 4) {
        var_67ba7030514c585 *= getdvarfloat(@ "hash_942a0c5b99958579", level.var_bb86f77304f193c4.var_a431fc83747baced ?? 1);
      }
    }

    idamage = var_67ba7030514c585;
  }

  if(isDefined(eattacker) && isDefined(eattacker.var_22fbdb1d237060d1)) {
    return 0;
  }

  foreach(func in level.var_7879aa3e617f6484) {
    idamage = [[func]](einflictor, victim, eattacker, idamage, smeansofdeath, objweapon, vpoint, vdir, shitloc, idflags, var_cdd29ad5d1362c2);
  }

  return idamage;
}

function function_316cb76449f3acf7(key, func) {
  assert(!isDefined(level.var_7879aa3e617f6484[key]), "<dev string:x24>");
  level.var_7879aa3e617f6484[key] = func;
}

function function_9ba96eafac5e5404(key, func) {
  level.var_7879aa3e617f6484[key] = undefined;
}

function function_7ffefdc47a564d4c() {
  assert(isDefined(level.vehicles), "<dev string:x66>");
  setdvarifuninitialized(@ "hash_9cf7e7a1964e81cc", 0.65);
  level.vehicles.damagecallback = &function_d4c7e333bbad9e98;
}

function private function_eb6d7153e51cc43a(params) {
  agent = params.agent;

  if(agent.unittype != "soldier" && agent.unittype != "juggernaut" && agent.unittype != "dog") {
    return;
  }

  agent.var_e404556cbd0d36fd = &function_88e5812bbeba2168;
  var_98972365aa476fb = ["molotov", "flashbang", "tear_gas", "thermobaric"];
  agent.var_1a61fee8c309f5f3 = [];

  foreach(exclusion in var_98972365aa476fb) {
    agent.var_1a61fee8c309f5f3[exclusion] = 1;
  }

  agent.var_57700436ec65d38c = [];
  agent.var_d4b7ed447e2bf50c = [];
  agent callback::add("on_soldier_ai_damaged", &on_soldier_ai_damaged);
}

function private function_9017dc37305f15e9(params) {
  self.var_e404556cbd0d36fd = &function_ddf5f982ca376898;
}

function function_ddf5f982ca376898(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_6e998899533df3cf) {
  if(isPlayer(eattacker)) {
    eattacker thread namespace_4c6ef5221f3fa284::function_788c4ebdd65b5c58(self, shitloc, idamage);
  }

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

    var_801b8ba167677ba4 = level.gametypebundle.var_a2b029d0cb1a61cc ?? 15;

    if((level.var_7c526b990a6af27b < var_801b8ba167677ba4 || var_801b8ba167677ba4 == -1) && var_5861616f59906e99 > 0 && utility::percent_chance(var_5861616f59906e99) && !(self.aicategory == "elite" || self.aicategory == "hvt")) {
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
  dmg_struct.var_5e5a2456deacd236 = zombie_damage::function_d6b3758de76a3b86(dmg_struct);
  assert(isDefined(dmg_struct.idamage));
  var_81e8481c464e91b3 = function_8bd440fef2c377bf(dmg_struct) == 0;

  if(zombie_damage::function_218789887de1faa7(eattacker, objweapon, smeansofdeath) || var_81e8481c464e91b3) {
    if(isPlayer(eattacker) && self.team != eattacker.team) {
      eattacker damagefeedback::updatedamagefeedback("standard", 0);
    }

    return 0;
  }

  if(self.var_7037157e68c4992b == dmg_struct.idamage) {
    dmg_struct.var_d33b5d20cf3b0e9b = 1;
    self.var_7037157e68c4992b = undefined;
  }

  function_df20523c91ab226c(dmg_struct);
  dmg_struct.idamage *= function_dc1ae9a333356966(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_cef159ba09a96f98(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_40c3998760e0b954(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_e01c2c6191f04821(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_5fc0f527cde63905(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_b9821f08dcbdc9d0(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_881dfa87252ee0ea(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_579261f41dfd0572(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_e20f670a9518dbc0(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_e06f2d26a28d8093(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_2bf9dd60a4f921ca(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_87aebf397086e82f(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_eb7d5e5b35444c8b(dmg_struct);
  assert(dmg_struct.idamage > 0 && int(dmg_struct.idamage) > 0);
  dmg_struct.idamage = zombie_damage::function_23f0f83c55de1ad(dmg_struct);

  if(!isalive(self)) {
    return 0;
  }

  if(isDefined(dmg_struct.eattacker) && isPlayer(dmg_struct.eattacker.owner)) {
    dmg_struct.eattacker = dmg_struct.eattacker.owner;
  }

  if(isPlayer(dmg_struct.eattacker)) {
    ammo_mod::function_2b3d663bec0b9154(dmg_struct);
    dmg_struct.var_bd22ba6c600a23a3 = self.var_bd22ba6c600a23a3;
  }

  if(isexplosivedamagemod(smeansofdeath)) {
    if(utility::issharedfuncdefined(#"thermobaric_grenade", #"thermobaric_additional_explosive_damage")) {
      dmg_struct.idamage += [[utility::getsharedfunc(#"thermobaric_grenade", #"thermobaric_additional_explosive_damage")]](self, eattacker, dmg_struct.idamage);
    }
  }

  var_c488acc56a931385 = zombie_damage::function_4c0271ca813287de(dmg_struct);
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
      var_c488acc56a931385 = 1;
    }
  }

  thread zombie_damage::function_5e0726f38f46a382(dmg_struct.eattacker, var_c488acc56a931385, "hitarmorlight");
  zombie_damage::function_40c3998760e0b954(dmg_struct);
  zombie_damage::function_960f65c8626d199b(dmg_struct);
  zombie_damage::function_10e5fc0c6d63f99c(dmg_struct);
  zombie_damage::function_465118f4b59b23c5(dmg_struct);
  zombie_damage::function_bccc7eb65bfbb479(dmg_struct);
  zombie_damage::function_1f965cbbc7f5d5e7(dmg_struct);
  function_6229eec46b16b31f(dmg_struct.eattacker.var_2951937606aa477a, dmg_struct);
  zombie_damage::function_f02b21908b7bd90d(dmg_struct);

  if(self.killondamage) {
    dmg_struct.idamage = self.health;
  }

  dmg_struct.var_4a35b23c8f46b6dd = dmg_struct.idamage <= 0;

  if(!val::get("damage_knockback")) {
    self.modifiedidflags |= 4;
  }

  if(isDefined(eattacker) && (isPlayer(eattacker) || isPlayer(eattacker.owner))) {
    eplayer = eattacker;
    var_b67d4fdd1ab59745 = undefined;
    var_2783eb34c3422e11 = undefined;

    if(isPlayer(eattacker.owner)) {
      eplayer = eattacker.owner;
    }

    if(isarray(self.elementalweakness) && isDefined(dmg_struct.var_5e5a2456deacd236)) {
      var_b67d4fdd1ab59745 = self.elementalweakness[dmg_struct.var_5e5a2456deacd236];
    }

    if(!dmg_struct.var_d20799805edf0194 && mp_agent_damage::function_dc9f82a74577dbd9() && mp_agent_damage::function_e7d118eb7b017fa4()) {
      mp_agent_damage::function_eb8ba16055d6da7c(eplayer, self, shitloc, smeansofdeath, objweapon, int(dmg_struct.idamage), vpoint, dmg_struct.var_4a35b23c8f46b6dd, dmg_struct.var_5e5a2456deacd236, dmg_struct.biscritical, var_c488acc56a931385, undefined, 0, einflictor);
    } else if(var_b67d4fdd1ab59745 && shitloc != "shield") {
      var_2783eb34c3422e11 = level.var_7f713ff739629360[dmg_struct.var_5e5a2456deacd236];
      eattacker damagefeedback::updatedamagefeedback(var_2783eb34c3422e11, dmg_struct.idamage >= self.health, dmg_struct.biscritical);
    }

    if(isPlayer(eattacker) && dmg_struct.idamage > 0 && shitloc != "shield" && !isDefined(var_2783eb34c3422e11)) {
      eattacker damagefeedback::updatedamagefeedback("standard", dmg_struct.idamage >= self.health, dmg_struct.biscritical);
    }
  }

  if(isDefined(eattacker) && eattacker vehicle::is_vehicle()) {
    eattacker notify(#"hash_7bafb4378d0bb015", self);
  }

  self.last_dmg_struct = dmg_struct;
  callback::callback("on_zombie_ai_damaged", dmg_struct);

  if(isDefined(eattacker) && (isDefined(eattacker.var_8fba9b5d0aba37e2) || isDefined(eattacker.var_76ac6088f875328a))) {
    var_dda424c349037c52 = 1;

    if(isDefined(eattacker.var_8fba9b5d0aba37e2)) {
      var_dda424c349037c52 = 200;
    } else if(isDefined(eattacker.var_76ac6088f875328a)) {
      var_dda424c349037c52 = eattacker.var_76ac6088f875328a;
    }

    if(isDefined(dmg_struct.idamage)) {
      dmg_struct.idamage *= var_dda424c349037c52;
    }
  }

  var_c354cbe81abad2 = int(dmg_struct.idamage);

  if(!isDefined(var_c354cbe81abad2) || var_c354cbe81abad2 < 0) {
    assert(0);
    var_c354cbe81abad2 = 0;
  }

  if(level.var_6488d1fb560a08fb && ob::nightmare() && (isPlayer(eattacker) || isPlayer(eattacker.owner))) {
    var_c354cbe81abad2 *= getdvarfloat(@ "hash_e0e770048a0edc4", level.var_bb86f77304f193c4.var_d257ca6b8f90ea61 ?? 1);
  }

  return var_c354cbe81abad2;
}

function private on_zombie_ai_damaged(dmg_struct) {
  if(isPlayer(dmg_struct.eattacker) && isDefined(self.var_57700436ec65d38c)) {
    self.var_57700436ec65d38c = arraycombineunique(self.var_57700436ec65d38c, [dmg_struct.eattacker]);
  }

  if(isPlayer(dmg_struct.eattacker) && isDefined(self.var_d4b7ed447e2bf50c) && isDefined(dmg_struct.sweapon)) {
    playernum = dmg_struct.eattacker getentitynumber();
    self.var_d4b7ed447e2bf50c[playernum] = dmg_struct.sweapon;
  }

  vehicle_damage::function_182f0b7ab120aa9b(dmg_struct);
  thread zombie_damage::function_9238df0f5f57170a(dmg_struct);
}

function private function_df20523c91ab226c(dmg_struct) {
  if(dmg_struct.eattacker && dmg_struct.eattacker callback::exists_any(#"hash_6d4c447a77cf9501")) {
    params = {
      #einflictor: dmg_struct.einflictor, #shitloc: dmg_struct.shitloc, #objweapon: dmg_struct.objweapon, #smeansofdeath: dmg_struct.smeansofdeath
    };
    var_8c7a04852bea0618 = dmg_struct.eattacker callback::response(0, #"hash_6d4c447a77cf9501", params);
  }

  if(var_8c7a04852bea0618) {
    dmg_struct.var_25fe7f0c967938d9 = 1;
    dmg_struct.biscritical = 1;
  }
}

function private function_63d5acc94b1705e5(var_8a871acb1f1990b7, vehicle, zombie, var_e2135a579d15e713, bundledata) {
  if(vehicle.var_8104535d1b0b4e4) {
    return var_8a871acb1f1990b7;
  }

  regiondifficulty = "difficulty_easy";

  if(isfunction(level.var_bb131187d6741752)) {
    regiondifficulty = [[level.var_bb131187d6741752]](vehicle.origin);
  }

  switch (regiondifficulty) {
    case #"hash_af83e47edfa8900a":
      var_8a871acb1f1990b7 *= 2;
      break;
    case #"hash_5343b465e56ec9a4":
      var_8a871acb1f1990b7 *= 5;
      break;
    case #"hash_651f76c0ad6741ec":
      var_8a871acb1f1990b7 *= 10;
      break;
    case #"hash_c0250ffc2e87f2ff":
    case #"hash_c02510fc2e87f492":
      var_8a871acb1f1990b7 *= 20;
      break;
  }

  return var_8a871acb1f1990b7;
}

function private function_ebf195b764552e41() {
  if(!self) {
    return 0;
  }

  if(self == level.weaponnone) {
    return 1;
  }

  hash_weapon_name = self.var_1616e6fbba9a722d;

  if(!hash_weapon_name) {
    return 0;
  }

  if(level.weaponmetadata) {
    metadata = level.weaponmetadata[hash_weapon_name];

    if(metadata.var_ebf195b764552e41) {
      return metadata.var_ebf195b764552e41;
    }
  }

  return 0;
}

function private function_3db4be0f92fc26e1(dmg_struct) {
  if(dmg_struct.smeansofdeath == "MOD_MELEE" && !level.gamemodebundle.var_a6ddfde4d8752843) {
    return;
  }

  return dmg_struct.var_25fe7f0c967938d9 || isPlayer(dmg_struct.eattacker) && !dmg_struct.objweapon weapon::function_ebf195b764552e41();
}

function private function_fd5f6e73cbb5e11(dmg_struct, shitloc, var_951c89546ec50477) {
  if(!function_3db4be0f92fc26e1(dmg_struct)) {
    return dmg_struct.idamage;
  }

  if(shitloc == "head" || shitloc == "neck" || shitloc == "helmet") {
    dmg_struct.biscritical = 1;
  }

  if(!dmg_struct.biscritical) {
    if(dmg_struct.eattacker callback::exists_any(#"hash_6d4c447a77cf9501")) {
      params = {
        #einflictor: dmg_struct.einflictor, #shitloc: dmg_struct.shitloc, #objweapon: dmg_struct.objweapon, #smeansofdeath: dmg_struct.smeansofdeath
      };
      var_8c7a04852bea0618 = dmg_struct.eattacker callback::response(0, #"hash_6d4c447a77cf9501", params);
    }

    if(var_8c7a04852bea0618) {
      dmg_struct.biscritical = 1;

      if(dmg_struct.idflags & 262144) {
        weapondamagetype = 2;
      } else {
        weapondamagetype = 0;
      }

      var_ea007afa6a78065 = weapongetdamagelocationmodifier(dmg_struct.objweapon, "head", weapondamagetype);

      if(var_ea007afa6a78065) {
        dmg_struct.idamage *= var_ea007afa6a78065;
      }
    }
  }

  var_a04c11d813c699f7 = dmg_struct.biscritical && dmg_struct.smeansofdeath == "MOD_MELEE";

  if(dmg_struct.eattacker.var_81dcc244c7c4591e) {
    dmg_struct.eattacker.var_81dcc244c7c4591e = undefined;

    if(self.aicategory != "boss") {
      dmg_struct.biscritical = 1;
      var_a04c11d813c699f7 = 1;
    }
  }

  if(dmg_struct.biscritical) {
    if(dmg_struct.eattacker.var_92a742437d824533) {
      dmg_struct.idamage *= dmg_struct.eattacker.var_92a742437d824533;
      dmg_struct.var_ac6da6d4896af068 = 1;
    }
  }

  if(var_a04c11d813c699f7) {
    if(dmg_struct.idflags & 262144) {
      weapondamagetype = 2;
    } else {
      weapondamagetype = 0;
    }

    var_713e64982542ebdd = !(isweapon(dmg_struct.objweapon) && dmg_struct.objweapon.ismelee) && dmg_struct.smeansofdeath === "MOD_MELEE";

    if(var_713e64982542ebdd) {
      var_ea007afa6a78065 = 1.5;
    } else {
      var_ea007afa6a78065 = weapongetdamagelocationmodifier(dmg_struct.objweapon, "head", weapondamagetype);
    }

    if(var_ea007afa6a78065) {
      var_25ebc911e358603c = dmg_struct.idamage * (var_ea007afa6a78065 - 1);
      dmg_struct.idamage += var_25ebc911e358603c;
    }
  }

  return dmg_struct.idamage;
}

function private function_a84fd8fb924f64d9(dmg_struct) {
  if(dmg_struct.idflags & 1073741824 && level.var_bb86f77304f193c4.var_17b1c9f21dc77c5a) {
    dmg_struct.idamage *= level.var_bb86f77304f193c4.var_17b1c9f21dc77c5a;
  }

  if(!(dmg_struct.idflags & 65536)) {
    eattacker = dmg_struct.eattacker;

    if(isPlayer(eattacker)) {
      objweapon = zombie_damage::function_2a4a7ff773fb9d07(dmg_struct.objweapon, eattacker);
      smeansofdeath = dmg_struct.smeansofdeath;

      if(utility::issharedfuncdefined(#"zombie_damage", #"hash_d276db87d69299de")) {
        var_b92817d29e3cb812 = utility::callsharedfunc(#"zombie_damage", #"hash_d276db87d69299de", objweapon, eattacker);
        dmg_struct.idamage *= var_b92817d29e3cb812;
      }

      rarity = eattacker zombie_damage::function_af20e81da38c49bc(objweapon);
      var_b92817d29e3cb812 = zombie_damage::function_6786d0923b8261db(objweapon, smeansofdeath, rarity);
      dmg_struct.idamage *= var_b92817d29e3cb812;
    }
  }

  return dmg_struct.idamage;
}

function private function_dc1ae9a333356966(dmg_struct) {
  if(dmg_struct.sweapon.basename == "t10_hed_gasoline_barrel_01" || dmg_struct.sweapon.basename == "t10_hed_gasoline_tank_01" || dmg_struct.sweapon.basename == "t10_hed_acetylene_tank_01" || dmg_struct.sweapon.basename == "t10_hed_propane_tank_01") {
    scalar = namespace_6280c51a6036a58a::function_dab547bbe5a5731e(self.difficulty);
    return scalar;
  }

  return 1;
}

function function_88e5812bbeba2168(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_6e998899533df3cf) {
  if(self.var_a6ecefe6814132d4) {
    return 0;
  }

  if(eattacker.var_bc3aafee8dfa99f5 && isPlayer(eattacker.var_bd22ba6c600a23a3) && eattacker.var_bd22ba6c600a23a3 utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"brainrot_plague")) {
    ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();

    if(ai_tier == 2) {
      var_5861616f59906e99 = level.zombie_augments[#"brainrot_plague"].var_19e1bcd5e5d7f5fc ?? 0;
    } else {
      var_5861616f59906e99 = level.zombie_augments[#"brainrot_plague"].var_5861616f59906e99 ?? 0;
    }

    var_5861616f59906e99 *= 100;
    var_801b8ba167677ba4 = level.gametypebundle.var_a2b029d0cb1a61cc ?? 15;
    var_22ace50f473043a1 = level.var_7c526b990a6af27b < var_801b8ba167677ba4 || var_801b8ba167677ba4 == -1;
    validtarget = ai_tier && ai_tier != 3;

    if(var_22ace50f473043a1 && validtarget && var_5861616f59906e99 > 0 && utility::percent_chance(var_5861616f59906e99)) {
      if(utility::callsharedfunc(#"zombie", #"brainrot_zombie", 0, eattacker.var_bd22ba6c600a23a3, undefined, undefined, undefined, undefined, undefined, 1)) {
        sparams = spawnStruct();
        sparams.ammomod_name = "brainrot";
        sparams.sweapon = sweapon;
        sparams.victim = self;
        eattacker.var_bd22ba6c600a23a3 callback::callback("ammomod_proc", sparams);
        return 0;
      }
    }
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

  if(metabone::function_83525a0b05843168()) {
    dmg_struct.metabonename = metabone::function_b7f4a00525689bee(dmg_struct);
  } else {
    dmg_struct.metabonename = metabone::get_metabone_name(shitloc, partname, vpoint, vdir);

    if(!isDefined(dmg_struct.metabonename) && smeansofdeath == "MOD_EXPLOSIVE" || smeansofdeath == "MOD_GRENADE_SPLASH" || smeansofdeath == "MOD_PROJECTILE_SPLASH") {
      var_d906f3558dfa031f = metabone::function_30d906ccb9fe2142("Types_Armor");

      if(var_d906f3558dfa031f.size > 0) {
        dmg_struct.metabonename = utility::array_random(var_d906f3558dfa031f);
      }
    }
  }

  if(metabone::function_3866ce438fcee825()) {
    dmg_struct.var_25fe7f0c967938d9 = metabone::function_d985a5fbf5939161(dmg_struct);
  }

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

  dmg_struct.idamage = function_8bd440fef2c377bf(dmg_struct);

  if(var_951c89546ec50477 >= 1) {
    dmg_struct.idamage /= 2;
  }

  if(dmg_struct.smeansofdeath == "MOD_PROJECTILE" && isDefined(eattacker) && isDefined(eattacker.var_5234da73eeab6e09)) {
    dmg_struct.idamage *= eattacker.var_5234da73eeab6e09;
  }

  dmg_struct.idamage = function_a84fd8fb924f64d9(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_e01c2c6191f04821(dmg_struct);
  dmg_struct.idamage = function_fd5f6e73cbb5e11(dmg_struct, shitloc, var_951c89546ec50477);

  if(isPlayer(eattacker) && utility::issharedfuncdefined(#"player", #"hash_b0979c1a1f9ea686")) {
    var_4346ca48d4b756d8 = eattacker[[utility::getsharedfunc(#"player", #"hash_b0979c1a1f9ea686")]](dmg_struct);

    if(var_4346ca48d4b756d8 != -1) {
      dmg_struct.idamage = var_4346ca48d4b756d8;
    }
  }

  if(level.var_37f0dad872bed468 && utility::issharedfuncdefined(#"zombie", #"hash_8a860cb98efd603a")) {
    dmg_struct.idamage = utility::callsharedfunc(#"zombie", #"hash_8a860cb98efd603a", dmg_struct);
  }

  dmg_struct.idamage *= function_dc1ae9a333356966(dmg_struct);
  function_6229eec46b16b31f(level.var_e8f6b03121a2f56d, dmg_struct);
  function_6229eec46b16b31f(self.var_e8f6b03121a2f56d, dmg_struct);
  function_6229eec46b16b31f(dmg_struct.eattacker.var_a6b60fbbf92080ed, dmg_struct);
  final_damage = dmg_struct.idamage;
  dmg_struct.var_4a35b23c8f46b6dd = final_damage <= 0;
  dmg_struct.var_4f9d5587bf9a2b1e = self.armorhealth > 0 && !dmg_struct.biscritical;

  if(self.bhasriotshieldattached && smeansofdeath == "MOD_MELEE" && (eattacker || vpoint) && !namespace_3d78262d89dbe647::function_892b05acb2029575(shitloc, eattacker, vpoint)) {
    dmg_struct.var_4f9d5587bf9a2b1e = 1;
    final_damage = 0;
  }

  if(isDefined(eattacker) && (isPlayer(eattacker) || isPlayer(eattacker.owner)) && eattacker.team != self.team) {
    eplayer = eattacker;
    var_5e5a2456deacd236 = zombie_damage::get_element(sweapon);

    if(isPlayer(eattacker.owner)) {
      eplayer = eattacker.owner;
    }

    if(mp_agent_damage::function_e257c518b45c4dbb()) {
      mp_agent_damage::function_eb8ba16055d6da7c(eplayer, self, shitloc, smeansofdeath, sweapon, int(final_damage), vpoint, dmg_struct.var_4a35b23c8f46b6dd, var_5e5a2456deacd236, dmg_struct.biscritical, dmg_struct.var_4f9d5587bf9a2b1e, undefined, 0, einflictor);
    }
  }

  self.last_dmg_struct = dmg_struct;

  if(isPlayer(dmg_struct.eattacker) && level.gametypebundle.var_451ef421f1fcc5ad) {
    ammo_mod::function_2b3d663bec0b9154(dmg_struct);
    dmg_struct.var_bd22ba6c600a23a3 = self.var_bd22ba6c600a23a3;
  }

  callback::callback("on_soldier_ai_damaged", dmg_struct);

  if(isDefined(eattacker) && isDefined(eattacker.var_8fba9b5d0aba37e2)) {
    var_dda424c349037c52 = 180;

    if(isDefined(final_damage)) {
      final_damage *= var_dda424c349037c52;
    }
  }

  if(self.bhasriotshieldattached && shitloc == "shield") {
    if(isagent(eattacker) && eattacker.unittype == "zombie") {
      self.forcehitlocation = "none";
      final_damage *= 0.5;
    }
  }

  dmg_struct.idamage = final_damage;
  zombie_damage::function_465118f4b59b23c5(dmg_struct);

  if(level.var_6488d1fb560a08fb && ob::nightmare() && (isPlayer(eattacker) || isPlayer(eattacker.owner))) {
    final_damage *= getdvarfloat(@ "hash_e0e770048a0edc4", level.var_bb86f77304f193c4.var_d257ca6b8f90ea61 ?? 1);
  }

  return int(final_damage);
}

function private function_6229eec46b16b31f(var_f10bf13538ca77c6, dmg_struct) {
  foreach(func in var_f10bf13538ca77c6) {
    new_damage = self[[func]](dmg_struct);

    if(new_damage && new_damage != -1) {
      dmg_struct.idamage = new_damage;
    }
  }
}

function private on_soldier_ai_damaged(dmg_struct) {
  if(isPlayer(dmg_struct.eattacker) && isDefined(self.var_57700436ec65d38c)) {
    self.var_57700436ec65d38c = arraycombineunique(self.var_57700436ec65d38c, [dmg_struct.eattacker]);
  }

  if(isPlayer(dmg_struct.eattacker) && isDefined(self.var_d4b7ed447e2bf50c) && isDefined(dmg_struct.sweapon)) {
    playernum = dmg_struct.eattacker getentitynumber();
    self.var_d4b7ed447e2bf50c[playernum] = dmg_struct.sweapon;
  }

  vehicle_damage::function_182f0b7ab120aa9b(dmg_struct);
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

function function_d4c7e333bbad9e98(inflictor, attacker, damage, dflags, meansofdeath, objweapon, point, dir, hitloc, timeoffset, modelindex, attachtagname, partname, eventid) {
  if(isPlayer(attacker)) {
    if(utility::issharedfuncdefined(#"zombie", #"get_pap_level")) {
      var_951c89546ec50477 = attacker utility::callsharedfunc(#"zombie", #"get_pap_level", objweapon);

      if(var_951c89546ec50477 > 0) {
        damage *= getdvarfloat(@ "hash_9cf7e7a1964e81cc", 0.65);
      }
    }

    if(isDefined(self.team) && self.team != "neutral" && isenemyteam(self.team, attacker.team)) {
      var_bda53394c108f2e = getcompleteweaponname(objweapon);

      if(issubstr(var_bda53394c108f2e, "jup_jp22_la_dromeo")) {
        occupants = vehicle_occupancy::function_8ed9bcd8e9ea74f5(self, 0);

        if(occupants.size > 0) {
          ob::function_d77d6c8f2ed70000(10, attacker);
        }
      }
    }
  }

  if(attacker.var_c0b2e8ebae7fced0) {
    if(attacker[[attacker.var_c0b2e8ebae7fced0]](self)) {
      return;
    }
  }

  if(self.var_7316d111af7090c5) {
    if(self.owner.team == attacker.team) {
      return;
    }
  }

  damage::callback_vehicledamage(inflictor, attacker, damage, dflags, meansofdeath, objweapon, point, dir, hitloc, timeoffset, modelindex, attachtagname, partname, eventid);
}

function private function_8bd440fef2c377bf(dmg_struct) {
  if(dmg_struct.smeansofdeath == "MOD_CRUSH" && isDefined(dmg_struct.einflictor) && dmg_struct.einflictor vehicle::is_vehicle()) {
    if(utility::time_has_passed(self.var_18f3fd4230326451 ?? 0, getdvarfloat(@ "hash_52fc7da1ba4e9d11", 1))) {
      self.var_18f3fd4230326451 = gettime();
      return dmg_struct.idamage;
    }

    self.var_18f3fd4230326451 = gettime();
    return 0;
  }

  return dmg_struct.idamage;
}

function private function_78483e0471fc768c() {
  if(self.health > 90) {
    return true;
  }

  return false;
}

function private function_521e3a9651f4745f(objweapon, eattacker) {
  if(isPlayer(eattacker)) {
    rarity = eattacker namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(objweapon);
    var_56af95c2bb8c7c4e = level.var_bb86f77304f193c4;

    if(var_56af95c2bb8c7c4e && isDefined(rarity)) {
      switch (rarity) {
        case 0:
          return (var_56af95c2bb8c7c4e.var_460d34a62bbac1bb ?? 1);
        case 1:
          return (var_56af95c2bb8c7c4e.var_448dace96c35cbd2 ?? 1.25);
        case 2:
          return (var_56af95c2bb8c7c4e.var_404e6c13dae2f5e4 ?? 1.5);
        case 3:
          return (var_56af95c2bb8c7c4e.var_8284b277999b0053 ?? 1.75);
        case 4:
          return (var_56af95c2bb8c7c4e.var_738587d51901f61d ?? 2);
        case 5:
          return (var_56af95c2bb8c7c4e.var_5366b51fd2a111e2 ?? 2.25);
        case 6:
          return (var_56af95c2bb8c7c4e.var_5366b51fd2a111e2 ?? 2.25);
      }
    }
  }

  return true;
}

function private function_78c83af1285b73ae(params) {
  if(isPlayer(params.eattacker)) {
    rarity = params.eattacker namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(params.objweapon);
    var_56af95c2bb8c7c4e = level.var_bb86f77304f193c4;

    if(var_56af95c2bb8c7c4e && isDefined(rarity)) {
      switch (rarity) {
        case 0:
          params.idamage *= var_56af95c2bb8c7c4e.var_58c02437c15f04 ?? 1;
          break;
        case 1:
          params.idamage *= var_56af95c2bb8c7c4e.var_2ab08888379f9539 ?? 1.05;
          break;
        case 2:
          params.idamage *= var_56af95c2bb8c7c4e.var_8a69e095d3b4b49b ?? 1.1;
          break;
        case 3:
          params.idamage *= var_56af95c2bb8c7c4e.var_f0e343496ca3fdfc ?? 1.15;
          break;
        case 4:
          params.idamage *= var_56af95c2bb8c7c4e.var_607eeaa754af492e ?? 1.2;
          break;
        case 6:
          params.idamage *= var_56af95c2bb8c7c4e.var_1b0268ddc254f269 ?? 1.25;
          break;
      }
    }
  }
}

function function_2020d8f8c3d295a8(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(!instance.health) {
    return idamage;
  }

  dmg_struct = {
    #partname: partname, #modelindex: modelindex, #shitloc: "none", #vpoint: vpoint, #vdir: vdir, #objweapon: objweapon, #sweapon: objweapon, #smeansofdeath: smeansofdeath, #idflags: idflags, #idamage: idamage, #instance: instance, #eattacker: eattacker, #einflictor: einflictor
  };
  idamage = instance zombie_damage::function_cef159ba09a96f98(dmg_struct);
  idamage = instance zombie_damage::function_b9821f08dcbdc9d0(dmg_struct);
  idamage = instance zombie_damage::function_881dfa87252ee0ea(dmg_struct);
  idamage = instance zombie_damage::function_e06f2d26a28d8093(dmg_struct);
  idamage = instance zombie_damage::function_fe961b174c288da0(dmg_struct);
  idamage = instance zombie_damage::function_6da586fdebc81509(dmg_struct);
  idamage = instance zombie_damage::function_eb7d5e5b35444c8b(dmg_struct);
  return idamage;
}

function private function_c2ba2dacbaea351c(params) {
  var_96f6ae60550f7956 = isDefined(self.perks["sat_wc_mod_headshot"]);

  if(var_96f6ae60550f7956) {
    var_751ba5b89237eb36 = weapons::weapon_hasperk("sat_wc_mod_headshot");

    if(var_751ba5b89237eb36) {
      if(!isweapon(params.objweapon)) {
        return false;
      }

      var_8cff028a994ff9f4 = params.objweapon function_4effdad40704b4c5() ?? [];

      if(!arraycontains(var_8cff028a994ff9f4, "sat_wc_mod_headshot")) {
        return false;
      }
    }

    if(params.shitloc == "neck" || params.shitloc == "torso_upper") {
      return true;
    }
  }

  return false;
}

function private registerperks(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("sat_wc_mod_headshot");
  }
}

function function_707b336d4ba92d9b(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_6e998899533df3cf) {
  if(self.var_a6ecefe6814132d4) {
    return 0;
  }

  if(eattacker.var_bc3aafee8dfa99f5 && isPlayer(eattacker.var_bd22ba6c600a23a3) && eattacker.var_bd22ba6c600a23a3 utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"brainrot_plague")) {
    ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();

    if(ai_tier == 2) {
      var_5861616f59906e99 = level.zombie_augments[#"brainrot_plague"].var_19e1bcd5e5d7f5fc ?? 0;
    } else {
      var_5861616f59906e99 = level.zombie_augments[#"brainrot_plague"].var_5861616f59906e99 ?? 0;
    }

    var_5861616f59906e99 *= 100;
    var_801b8ba167677ba4 = level.gametypebundle.var_a2b029d0cb1a61cc ?? 15;
    var_22ace50f473043a1 = level.var_7c526b990a6af27b < var_801b8ba167677ba4 || var_801b8ba167677ba4 == -1;
    validtarget = ai_tier && ai_tier != 3;

    if(var_22ace50f473043a1 && validtarget && var_5861616f59906e99 > 0 && utility::percent_chance(var_5861616f59906e99)) {
      if(utility::callsharedfunc(#"zombie", #"brainrot_zombie", 0, eattacker.var_bd22ba6c600a23a3, undefined, undefined, undefined, undefined, undefined, 1)) {
        sparams = spawnStruct();
        sparams.ammomod_name = "brainrot";
        sparams.sweapon = sweapon;
        sparams.victim = self;
        eattacker.var_bd22ba6c600a23a3 callback::callback("ammomod_proc", sparams);
        return 0;
      }
    }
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

  if(metabone::function_83525a0b05843168()) {
    dmg_struct.metabonename = metabone::function_b7f4a00525689bee(dmg_struct);
  } else {
    dmg_struct.metabonename = metabone::get_metabone_name(shitloc, partname, vpoint, vdir);

    if(!isDefined(dmg_struct.metabonename) && smeansofdeath == "MOD_EXPLOSIVE" || smeansofdeath == "MOD_GRENADE_SPLASH" || smeansofdeath == "MOD_PROJECTILE_SPLASH") {
      var_d906f3558dfa031f = metabone::function_30d906ccb9fe2142("Types_Armor");

      if(var_d906f3558dfa031f.size > 0) {
        dmg_struct.metabonename = utility::array_random(var_d906f3558dfa031f);
      }
    }
  }

  if(metabone::function_3866ce438fcee825()) {
    dmg_struct.var_25fe7f0c967938d9 = metabone::function_d985a5fbf5939161(dmg_struct);
  }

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

  dmg_struct.idamage = function_8bd440fef2c377bf(dmg_struct);

  if(var_951c89546ec50477 >= 1) {
    dmg_struct.idamage /= 2;
  }

  if(dmg_struct.smeansofdeath == "MOD_PROJECTILE" && isDefined(eattacker) && isDefined(eattacker.var_5234da73eeab6e09)) {
    dmg_struct.idamage *= eattacker.var_5234da73eeab6e09;
  }

  dmg_struct.idamage = function_a84fd8fb924f64d9(dmg_struct);
  dmg_struct.idamage = zombie_damage::function_e01c2c6191f04821(dmg_struct);
  dmg_struct.idamage = function_fd5f6e73cbb5e11(dmg_struct, shitloc, var_951c89546ec50477);

  if(isPlayer(eattacker) && utility::issharedfuncdefined(#"player", #"hash_b0979c1a1f9ea686")) {
    var_4346ca48d4b756d8 = eattacker[[utility::getsharedfunc(#"player", #"hash_b0979c1a1f9ea686")]](dmg_struct);

    if(var_4346ca48d4b756d8 != -1) {
      dmg_struct.idamage = var_4346ca48d4b756d8;
    }
  }

  if(level.var_37f0dad872bed468 && utility::issharedfuncdefined(#"zombie", #"hash_8a860cb98efd603a")) {
    dmg_struct.idamage = utility::callsharedfunc(#"zombie", #"hash_8a860cb98efd603a", dmg_struct);
  }

  dmg_struct.idamage *= function_dc1ae9a333356966(dmg_struct);
  function_6229eec46b16b31f(level.var_e8f6b03121a2f56d, dmg_struct);
  function_6229eec46b16b31f(self.var_e8f6b03121a2f56d, dmg_struct);
  function_6229eec46b16b31f(dmg_struct.eattacker.var_a6b60fbbf92080ed, dmg_struct);
  final_damage = dmg_struct.idamage;
  dmg_struct.var_4a35b23c8f46b6dd = final_damage <= 0;
  dmg_struct.var_4f9d5587bf9a2b1e = self.armorhealth > 0 && !dmg_struct.biscritical;

  if(isDefined(eattacker) && (isPlayer(eattacker) || isPlayer(eattacker.owner)) && eattacker.team != self.team) {
    eplayer = eattacker;
    var_5e5a2456deacd236 = zombie_damage::get_element(sweapon);

    if(isPlayer(eattacker.owner)) {
      eplayer = eattacker.owner;
    }

    if(mp_agent_damage::function_e257c518b45c4dbb()) {
      mp_agent_damage::function_eb8ba16055d6da7c(eplayer, self, shitloc, smeansofdeath, sweapon, int(final_damage), vpoint, dmg_struct.var_4a35b23c8f46b6dd, var_5e5a2456deacd236, dmg_struct.biscritical, dmg_struct.var_4f9d5587bf9a2b1e, undefined, 0, einflictor);
    }
  }

  self.last_dmg_struct = dmg_struct;

  if(isPlayer(dmg_struct.eattacker) && level.gametypebundle.var_451ef421f1fcc5ad) {
    ammo_mod::function_2b3d663bec0b9154(dmg_struct);
    dmg_struct.var_bd22ba6c600a23a3 = self.var_bd22ba6c600a23a3;
  }

  callback::callback("on_soldier_ai_damaged", dmg_struct);

  if(isDefined(eattacker) && isDefined(eattacker.var_8fba9b5d0aba37e2)) {
    var_dda424c349037c52 = 180;

    if(isDefined(final_damage)) {
      final_damage *= var_dda424c349037c52;
    }
  }

  if(self.bhasriotshieldattached && shitloc == "shield") {
    if(isagent(eattacker) && eattacker.unittype == "zombie") {
      self.forcehitlocation = "none";
      final_damage *= 0.5;
    }
  }

  dmg_struct.idamage = final_damage;
  zombie_damage::function_465118f4b59b23c5(dmg_struct);

  if(level.var_6488d1fb560a08fb && ob::nightmare() && (isPlayer(eattacker) || isPlayer(eattacker.owner))) {
    final_damage *= getdvarfloat(@ "hash_e0e770048a0edc4", level.var_bb86f77304f193c4.var_d257ca6b8f90ea61 ?? 1);
  }

  if(self.var_4bca89197422bf85 && isDefined(self.var_1b5e87bd56ab3e6b) && isDefined(self.maxhealth)) {
    final_damage = clamp(final_damage, 0, self.maxhealth * self.var_1b5e87bd56ab3e6b);
  }

  return int(final_damage);
}

function function_48a33238da7cf2f5() {
  if(getdvarint(@ "hash_8a8ff6ed00ccc7a", 0)) {
    setDvar(@ "hash_8a8ff6ed00ccc7a", 0);
  } else {
    setDvar(@ "hash_8a8ff6ed00ccc7a", 1);
  }

  iprintlnbold("<dev string:xb0>" + getdvarint(@ "hash_8a8ff6ed00ccc7a", 0));
}

function function_4253f4aae0942bb7() {
  var_845a25b1d22883b5 = "<dev string:xcc>";

  if(getdvarint(@ "hash_1661f35e34f544eb", 0)) {
    setDvar(@ "hash_1661f35e34f544eb", 0);
  } else {
    setDvar(@ "hash_1661f35e34f544eb", 1);

    if(!getdvarint(@ "hash_8a8ff6ed00ccc7a", 0)) {
      setDvar(@ "hash_8a8ff6ed00ccc7a", 1);
      var_845a25b1d22883b5 = "<dev string:xcd>";
    }
  }

  iprintlnbold(var_845a25b1d22883b5 + "<dev string:xff>" + getdvarint(@ "hash_1661f35e34f544eb", 0));
}

function function_d2b79b41e04a890a() {
  var_845a25b1d22883b5 = "<dev string:xcc>";

  if(getdvarint(@ "hash_5e1b3bfc576b756", 0)) {
    setDvar(@ "hash_5e1b3bfc576b756", 0);
  } else {
    setDvar(@ "hash_5e1b3bfc576b756", 1);

    if(!getdvarint(@ "hash_8a8ff6ed00ccc7a", 0)) {
      setDvar(@ "hash_8a8ff6ed00ccc7a", 1);
      var_845a25b1d22883b5 = "<dev string:xcd>";
    }
  }

  iprintlnbold(var_845a25b1d22883b5 + "<dev string:xff>" + getdvarint(@ "hash_1661f35e34f544eb", 0));
}

function function_b6570fb5e3cf972a() {
  devgui::function_9082edeb5db93280("<dev string:x121>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x12c>", "<dev string:x14b>", &function_48a33238da7cf2f5, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x16a>", "<dev string:x18d>", &function_4253f4aae0942bb7, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1a9>", "<dev string:x1cb>", &function_d2b79b41e04a890a, 0);
  devgui::function_77df7fe7dd273e10();
}

# /