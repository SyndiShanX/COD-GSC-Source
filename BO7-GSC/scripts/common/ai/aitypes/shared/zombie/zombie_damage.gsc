/*********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\shared\zombie\zombie_damage.gsc
*********************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\status_effects\effect_stun.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_734dce84c468439b;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\metabone;
#using scripts\common\status_effects\effect_burn;
#using scripts\common\status_effects\effect_charm;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\status_effects\status_effects;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\common\weapon;
#using scripts\mp\damagefeedback;

#namespace zombie_damage;

function autoexec function_654dc558755fa60f() {
  utility::registersharedfunc(#"zombie_damage", #"builddamagestruct", &function_a3c35706f9e298e);
  utility::registersharedfunc(#"zombie_damage", #"shouldskipdamage", &function_218789887de1faa7);
  utility::registersharedfunc(#"zombie_damage", #"checkdamagedarmor", &function_4c0271ca813287de);
  utility::registersharedfunc(#"zombie_damage", #"checkarmorhitmarker", &function_5e0726f38f46a382);
  utility::registersharedfunc(#"zombie_damage", #"adjustdamageexposedhead", &function_960f65c8626d199b);
  utility::registersharedfunc(#"zombie_damage", #"adjustdamagearmor", &function_1f965cbbc7f5d5e7);
  utility::registersharedfunc(#"zombie_damage", #"adjustdamageunderbarrel", &function_b9821f08dcbdc9d0);
  utility::registersharedfunc(#"zombie_damage", #"adjustdamagerarity", &function_881dfa87252ee0ea);
  utility::registersharedfunc(#"zombie_damage", #"adjustdamagespecific", &function_e06f2d26a28d8093);
  utility::registersharedfunc(#"zombie_damage", #"adjustdamagemercs", &function_2bf9dd60a4f921ca);
  utility::registersharedfunc(#"zombie_damage", #"hash_db261451b4d687b", &function_87aebf397086e82f);
  utility::registersharedfunc(#"zombie_damage", #"adjustdamagekillcallbacks", &function_23f0f83c55de1ad);
  utility::registersharedfunc(#"zombie_damage", #"hash_5e54d804a8307343", &function_579261f41dfd0572);
  utility::registersharedfunc(#"zombie_damage", #"hash_77e033ee0b438081", &function_e20f670a9518dbc0);
  utility::registersharedfunc(#"zombie_damage", #"hash_ae192973716b5437", &function_10e5fc0c6d63f99c);
  utility::registersharedfunc(#"zombie_damage", #"hash_fd3334fda5a6750e", &function_eb7d5e5b35444c8b);
  utility::registersharedfunc(#"zombie_damage", #"damagemetabone", &function_465118f4b59b23c5);
  utility::registersharedfunc(#"zombie_damage", #"hash_a2995441fc4e5822", &function_bccc7eb65bfbb479);
  utility::registersharedfunc(#"zombie_damage", #"hash_3a2f9b37a2a2d1e2", &function_9238df0f5f57170a);
  utility::registersharedfunc(#"zombie_damage", #"hash_854b475a5070719a", &function_2a4a7ff773fb9d07);
  utility::registersharedfunc(#"zombie_damage", #"hash_5c15fd29ca6d7906", &function_85e93f8d55a27ac4);
}

function function_a3c35706f9e298e(params) {
  return function_a587aa40426102e2(params.einflictor, params.eattacker, params.idamage, params.idflags, params.smeansofdeath, params.sweapon, params.vpoint, params.vdir, params.shitloc, params.timeoffset, params.modelindex, params.partname, params.objweapon);
}

function function_a587aa40426102e2(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon) {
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
  dmg_struct.var_ff33243f5be1fe3b = function_802d419e92379eb3();
  dmg_struct.timehit = gettime();

  if(metabone::function_83525a0b05843168()) {
    dmg_struct.metabonename = metabone::function_b7f4a00525689bee(dmg_struct);
  } else {
    dmg_struct.metabonename = metabone::get_metabone_name(shitloc, partname, vpoint, vdir);

    if(is_explosive_damage(smeansofdeath) && !isDefined(dmg_struct.metabonename)) {
      var_d906f3558dfa031f = metabone::function_30d906ccb9fe2142("Types_Armor");

      if(var_d906f3558dfa031f.size > 0) {
        dmg_struct.metabonename = utility::array_random(var_d906f3558dfa031f);
      }
    }
  }

  if(metabone::function_3866ce438fcee825()) {
    dmg_struct.var_25fe7f0c967938d9 = metabone::function_d985a5fbf5939161(dmg_struct);
  }

  return dmg_struct;
}

function is_explosive_damage(smeansofdeath) {
  if(!isDefined(smeansofdeath)) {
    return false;
  }

  return smeansofdeath == "MOD_EXPLOSIVE" || smeansofdeath == "MOD_GRENADE_SPLASH" || smeansofdeath == "MOD_PROJECTILE_SPLASH";
}

function function_218789887de1faa7(eattacker, objweapon, smeansofdeath) {
  attacker_team = eattacker.owner.team ?? eattacker.team;

  if(!eattacker.allowfriendlyfire && self.team == attacker_team) {
    return true;
  }

  if(eattacker == self && status_effects::function_98e705c3c729bbbc("charm")) {
    return true;
  }

  if(self.var_dbe8744e6b0a0409 && smeansofdeath == "MOD_TRIGGER_HURT") {
    return true;
  }

  if(self.var_a9e9679c0535fe1b) {
    eattacker namespace_9d8e359c3b1041e5::updatedamagefeedback_sharedfunc("hitimmune");
    return true;
  }

  return false;
}

function function_d6b3758de76a3b86(dmg_struct) {
  var_5e5a2456deacd236 = get_element(dmg_struct.objweapon, dmg_struct.eattacker, dmg_struct.smeansofdeath, dmg_struct.einflictor);
  statuseffecttype = function_d225c1a77a00a37f(dmg_struct);
  statuseffectonimpact = function_e1bf6f05865e63f8(dmg_struct.objweapon);
  meansofdeath = dmg_struct.smeansofdeath;
  var_a7141b4927be63bf = 0;

  if(zombie_utils::function_bf1464d09f4e4b40() && isPlayer(dmg_struct.eattacker)) {
    var_a7141b4927be63bf = 1;
  }

  if(meansofdeath == "MOD_IMPACT" && !statuseffectonimpact) {
    return var_5e5a2456deacd236;
  }

  if(!var_a7141b4927be63bf && isDefined(statuseffecttype) && statuseffecttype != "none") {
    duration = function_9e9edc288e1291ce(dmg_struct.objweapon);
    var_8d2325a3c1b80415 = function_5ae55fba5cd34951(dmg_struct.objweapon);
    tick = function_9398cb075f24ef37(dmg_struct.objweapon);
    var_af36bda453df2d8e = function_3f46ef04c082496b(dmg_struct.objweapon);

    switch (statuseffecttype) {
      case #"hash_23f2c68a2fc41281":
        namespace_f4f7019540228268::stun(dmg_struct.objweapon.basename, duration, dmg_struct.eattacker, "stunned_on", undefined, var_5e5a2456deacd236);
        self.var_1c715bf5ac0aa638 = dmg_struct.vpoint;
        break;
      case #"hash_e8f0758a10ec7618":
        effect_slow::slow(dmg_struct.objweapon.basename, tick, duration, dmg_struct.eattacker, undefined, 0, var_5e5a2456deacd236);
        break;
      case #"hash_185c93a22da79530":
        effect_charm::charm(duration, dmg_struct.eattacker, undefined, var_5e5a2456deacd236);
        break;
      case #"hash_ab2e692ee80521f8":
        isdragonsbreath = function_7616e0b62f4d6337(dmg_struct);
        uniqueid = dmg_struct.objweapon.basename ?? "weapon_burn";
        var_544477e253154482 = 0;

        if(isdragonsbreath && !self.var_183f4d5d5cc70f29) {
          uniqueid = "dragonsbreath";

          if(getdvarint(@ "hash_666ee7d4e70b4c1c", 0) && meansofdeath != "MOD_UNKNOWN") {
            duration = level.weaponmetadata["dragonbreath_settings"].var_d9c9f4cef8ff3657;
            tick = level.weaponmetadata["dragonbreath_settings"].var_777d257be1a4bbc8;
            var_951c89546ec50477 = 0;

            if(dmg_struct.eattacker) {
              var_951c89546ec50477 = dmg_struct.eattacker namespace_9d8e359c3b1041e5::function_1d4087075103b248(dmg_struct.objweapon);
            }

            if(var_951c89546ec50477 > 0) {
              switch (var_951c89546ec50477) {
                case 1:
                  var_7900180c1d905dc5 = level.weaponmetadata["dragonbreath_settings"].var_731ad3a238456f7a;
                  break;
                case 2:
                  var_7900180c1d905dc5 = level.weaponmetadata["dragonbreath_settings"].var_731ad2a238456d47;
                  break;
                case 3:
                  var_7900180c1d905dc5 = level.weaponmetadata["dragonbreath_settings"].var_731ad1a238456b14;
                  break;
                case 4:
                  var_7900180c1d905dc5 = level.weaponmetadata["dragonbreath_settings"].var_731ad0a2384568e1;
                  break;
              }
            } else {
              var_7900180c1d905dc5 = level.weaponmetadata["dragonbreath_settings"].var_b80060d1548328f2;
            }

            var_3983a012332b5f23 = 1;

            if(isPlayer(dmg_struct.eattacker)) {
              rarity = dmg_struct.eattacker function_af20e81da38c49bc(dmg_struct.objweapon);

              switch (rarity) {
                case #"hash_1393412d7401c646":
                  var_3983a012332b5f23 = level.weaponmetadata["dragonbreath_settings"].var_1a184b016fc08792;
                  break;
                case #"hash_883ff07272b4f9c":
                  var_3983a012332b5f23 = level.weaponmetadata["dragonbreath_settings"].var_794b911765c9a6db;
                  break;
                case #"hash_778bb52ecd08072d":
                  var_3983a012332b5f23 = level.weaponmetadata["dragonbreath_settings"].var_3d9a237b6a338282;
                  break;
                case #"hash_598a30e44f53045f":
                  var_3983a012332b5f23 = level.weaponmetadata["dragonbreath_settings"].var_dbea0094be1481d3;
                  break;
                case #"hash_35bb3bd014c77f4b":
                  var_3983a012332b5f23 = level.weaponmetadata["dragonbreath_settings"].var_fd572e316130fca1;
                  break;
                case #"hash_2ac407c1cd5943a9":
                  var_3983a012332b5f23 = level.weaponmetadata["dragonbreath_settings"].var_e87ad34435a5d344;
                  break;
              }
            }

            damage = var_3983a012332b5f23 * var_7900180c1d905dc5;
          }
        } else {
          var_544477e253154482 = 1;
          damage = var_8d2325a3c1b80415;
        }

        if(isalive(self) && dmg_struct.smeansofdeath != "MOD_UNKNOWN") {
          effect_burn::burn(duration, damage, tick, dmg_struct.eattacker, uniqueid, var_af36bda453df2d8e, dmg_struct.einflictor, var_5e5a2456deacd236, 1, dmg_struct.objweapon, var_544477e253154482, 1, 1);
        }

        break;
    }
  }

  return var_5e5a2456deacd236;
}

function get_element(objweapon, eattacker, smeansofdeath, einflictor = undefined) {
  element = "none";
  var_5a2a4c223665c4a5 = objweapon.var_1616e6fbba9a722d;
  var_8fac6d1378c6ac9e = objweapon.weaponblueprint.var_9a7975cd0d0f0d6;

  if(isPlayer(eattacker) && level.var_63141d9a04f77f16 && eattacker namespace_9d8e359c3b1041e5::function_f3b72bf1c0b8c737(objweapon, einflictor)) {
    ammomod_name = eattacker namespace_9d8e359c3b1041e5::function_30cd19b8533d27d2(objweapon, einflictor);

    if(isDefined(level.ammo_mods[ammomod_name].element)) {
      element = level.ammo_mods[ammomod_name].element;
    }

    if(isDefined(var_8fac6d1378c6ac9e)) {
      if(element == "none" || isDefined(self.elementalweakness) && self.elementalweakness[var_8fac6d1378c6ac9e] && !self.elementalweakness[element]) {
        element = var_8fac6d1378c6ac9e;
      }
    }
  } else {
    weaponbundle = undefined;

    if(isDefined(level.weaponmetadata)) {
      weaponbundle = level.weaponmetadata[var_5a2a4c223665c4a5];
    }

    if(isDefined(weaponbundle.elementdamagetype)) {
      element = weaponbundle.elementdamagetype;
    }

    if(isDefined(var_8fac6d1378c6ac9e)) {
      element = var_8fac6d1378c6ac9e;
    }
  }

  if(isDefined(smeansofdeath)) {
    if(smeansofdeath == "MOD_FIRE" || smeansofdeath == "MOD_ELEMENTAL_FIRE") {
      element = "fire";
    }

    if(smeansofdeath == "MOD_ELEMENTAL_ELEC") {
      element = "electrical";
    }

    if(smeansofdeath == "MOD_ELEMENTAL_COLD") {
      element = "cold";
    }

    if(smeansofdeath == "MOD_ELEMENTAL_TOXIC") {
      element = "toxic";
    }

    if(smeansofdeath == "MOD_ELEMENTAL_DARK") {
      element = "dark";
    }

    if(smeansofdeath == "MOD_ELEMENTAL_LIGHT") {
      element = "light";
    }
  }

  return element;
}

function function_e1bf6f05865e63f8(objweapon) {
  var_5a2a4c223665c4a5 = objweapon.var_1616e6fbba9a722d;
  weaponbundle = undefined;

  if(isDefined(level.weaponmetadata)) {
    weaponbundle = level.weaponmetadata[var_5a2a4c223665c4a5];
  }

  if(isDefined(weaponbundle) && weaponbundle.statuseffectonimpact) {
    return true;
  }

  return false;
}

function function_7616e0b62f4d6337(dmg_struct) {
  objweapon = dmg_struct.objweapon;
  smeansofdeath = dmg_struct.smeansofdeath;

  if(smeansofdeath == "MOD_MELEE") {
    return false;
  }

  if(smeansofdeath == "MOD_ELEMENTAL_FIRE") {
    return false;
  }

  if(getdvarint(@ "hash_666ee7d4e70b4c1c", 0)) {
    if(utility::issharedfuncdefined(#"dragonsbreath", #"hash_b3b9e769b19108fd")) {
      if(utility::callsharedfunc(#"dragonsbreath", #"hash_b3b9e769b19108fd", objweapon)) {
        return true;
      }
    } else if(isDefined(objweapon.modifier) && issubstr(objweapon.modifier, "_db_") || getweaponhasperk(objweapon, "specialty_ub_flamethrower") && objweapon.isalternate) {
      return true;
    }
  }

  return false;
}

function function_d225c1a77a00a37f(dmg_struct) {
  objweapon = dmg_struct.objweapon;
  var_5a2a4c223665c4a5 = objweapon.var_1616e6fbba9a722d;
  weaponbundle = undefined;

  if(isDefined(level.weaponmetadata)) {
    weaponbundle = level.weaponmetadata[var_5a2a4c223665c4a5];
  }

  effect = "none";

  if(isDefined(weaponbundle.statuseffecttype)) {
    effect = weaponbundle.statuseffecttype;
  }

  if(function_7616e0b62f4d6337(dmg_struct)) {
    effect = "burn";
  }

  return effect;
}

function function_9e9edc288e1291ce(objweapon) {
  var_5a2a4c223665c4a5 = objweapon.var_1616e6fbba9a722d;
  weaponbundle = level.weaponmetadata[var_5a2a4c223665c4a5];
  duration = 0;

  if(isDefined(weaponbundle.statuseffectduration)) {
    duration = weaponbundle.statuseffectduration;
  }

  return duration;
}

function function_5ae55fba5cd34951(objweapon) {
  var_5a2a4c223665c4a5 = objweapon.var_1616e6fbba9a722d;
  weaponbundle = level.weaponmetadata[var_5a2a4c223665c4a5];
  var_8d2325a3c1b80415 = 0;

  if(isDefined(weaponbundle.statuseffectdamage)) {
    var_8d2325a3c1b80415 = weaponbundle.statuseffectdamage / 100;
  }

  return var_8d2325a3c1b80415;
}

function function_9398cb075f24ef37(objweapon) {
  var_5a2a4c223665c4a5 = objweapon.var_1616e6fbba9a722d;
  weaponbundle = level.weaponmetadata[var_5a2a4c223665c4a5];
  tick = 0;

  if(isDefined(weaponbundle.statuseffecttick)) {
    tick = weaponbundle.statuseffecttick;
  }

  return tick;
}

function function_3f46ef04c082496b(objweapon) {
  var_5a2a4c223665c4a5 = objweapon.var_1616e6fbba9a722d;
  weaponbundle = level.weaponmetadata[var_5a2a4c223665c4a5];
  return weaponbundle.var_484d08002b62439;
}

function function_40c3998760e0b954(dmg_struct) {
  damage = dmg_struct.idamage;
  var_13518fb33ec73cc = self.var_13518fb33ec73cc;

  if((dmg_struct.idflags & 2147483648) > 0) {
    round_difficulty = var_13518fb33ec73cc ?? namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
    var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
    damage *= var_1a1c333cb875e7e1;
    dmg_struct.idflags &= ~2147483648;
  } else if((dmg_struct.idflags & 1073741824) > 0) {
    if(isDefined(var_13518fb33ec73cc)) {
      round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
      var_d7bb797536e48a72 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
      var_25150c622a55e40 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", var_13518fb33ec73cc);
      damage *= var_25150c622a55e40 / var_d7bb797536e48a72;
    }

    dmg_struct.idflags &= ~1073741824;
  }

  return damage;
}

function function_cef159ba09a96f98(dmg_struct) {
  if((dmg_struct.idflags & 1073741824) <= 0) {
    if(utility::issharedfuncdefined(#"zombie", #"hash_8a860cb98efd603a")) {
      return utility::callsharedfunc(#"zombie", #"hash_8a860cb98efd603a", dmg_struct);
    }
  }

  return dmg_struct.idamage;
}

function function_e01c2c6191f04821(dmg_struct) {
  if((dmg_struct.idflags & 137438953472) <= 0) {
    owner = dmg_struct.eattacker.var_bd22ba6c600a23a3;

    if(isPlayer(owner) && owner.var_9c11bc04d8c7b2e5) {
      var_53b917216fbc80a8 = dmg_struct.eattacker.var_cab75db7e9e5b64c ?? dmg_struct.idamage;
      return (var_53b917216fbc80a8 * owner.var_9c11bc04d8c7b2e5);
    }

    if(isDefined(dmg_struct.eattacker.var_cab75db7e9e5b64c)) {
      return dmg_struct.eattacker.var_cab75db7e9e5b64c;
    }
  }

  return dmg_struct.idamage;
}

function function_5fc0f527cde63905(dmg_struct) {
  gunbutt = !dmg_struct.sweapon.ismelee && dmg_struct.smeansofdeath === "MOD_MELEE";
  elementtype = dmg_struct.var_5e5a2456deacd236;
  eattacker = dmg_struct.eattacker;
  var_92b79be05c18641f = isPlayer(eattacker) && eattacker utility::callsharedfunc(#"bgb", #"is_enabled", "elementary");

  if(isPlayer(eattacker) && (eattacker utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_elemental_pop", #"elemental_pop_rainbow_pop") || var_92b79be05c18641f)) {
    w_current = eattacker getcurrentweapon();

    if(eattacker namespace_9d8e359c3b1041e5::function_f3b72bf1c0b8c737(w_current) && w_current == dmg_struct.sweapon || var_92b79be05c18641f) {
      chance = level.zombie_augments[#"elemental_pop_rainbow_pop"].var_5c7cbab055e56fa3 ?? 0.5;
      chance *= 100;

      if(var_92b79be05c18641f) {
        chance = 100;
      }

      if(utility::percent_chance(chance)) {
        foreach(var_811808a0b6413d21, var_1d30dfe6df63e1cb in self.elementalweakness) {
          elementtype = var_811808a0b6413d21;
          break;
        }

        eattacker.var_525de68277d988e5 = elementtype;
      }
    }
  }

  if(!gunbutt && isarray(self.elementalweakness) && self.elementalweakness[elementtype] && elementtype != "none") {
    var_46876de127afad77 = 1.5;

    if(utility::issharedfuncdefined(#"zombie", #"hash_c79aa134f08a6b6a")) {
      if(isDefined(eattacker)) {
        var_19d30c60c2997876 = eattacker utility::callsharedfunc(#"zombie", #"hash_c79aa134f08a6b6a");

        if(var_19d30c60c2997876 > 0) {
          var_46876de127afad77 = var_19d30c60c2997876;
        }
      }
    }

    return (dmg_struct.idamage * var_46876de127afad77);
  }

  return dmg_struct.idamage;
}

function function_2bf9dd60a4f921ca(dmg_struct) {
  agent = dmg_struct.eattacker;
  isheadshot = dmg_struct.smeansofdeath == "MOD_HEAD_SHOT";

  if(isagent(agent) && agent.type == "human") {
    if(isheadshot && isDefined(agent.var_9e3471b72f72f196)) {
      dmg_struct.idamage *= agent.var_9e3471b72f72f196;
    } else if(!isheadshot && isDefined(agent.var_3761ee502c4a6baa)) {
      dmg_struct.idamage *= agent.var_3761ee502c4a6baa;
    }

    if(isDefined(agent.var_1cabc40f1f97e378) && dmg_struct.smeansofdeath == "MOD_MELEE" && issubstr(agent.agent_type, "shielded")) {
      dmg_struct.idamage *= agent.var_1cabc40f1f97e378;
    } else if(isDefined(agent.var_c87430f3a1036549) && dmg_struct.smeansofdeath == "MOD_MELEE" && issubstr(agent.agent_type, "schematic_soldier_buddy")) {
      dmg_struct.idamage *= agent.var_c87430f3a1036549;
    }
  }

  return dmg_struct.idamage;
}

function function_23f0f83c55de1ad(dmg_struct) {
  adjusteddamage = dmg_struct.idamage;
  assert(isDefined(adjusteddamage));

  if(isarray(level.var_f3f3b4d926db02c7)) {
    for(var_1cc7f3cdaac35cf7 = 0; var_1cc7f3cdaac35cf7 < level.var_f3f3b4d926db02c7.size; var_1cc7f3cdaac35cf7++) {
      func = level.var_f3f3b4d926db02c7[var_1cc7f3cdaac35cf7];
      new_damage = self[[func]](dmg_struct);
      function_f7dee2255370a93e(func, new_damage);

      if(isDefined(new_damage) && new_damage >= 0) {
        dmg_struct.idamage = new_damage;
        adjusteddamage = new_damage;
      }
    }
  }

  if(isarray(self.var_f3f3b4d926db02c7)) {
    for(var_1cc7f3cdaac35cf7 = 0; var_1cc7f3cdaac35cf7 < self.var_f3f3b4d926db02c7.size; var_1cc7f3cdaac35cf7++) {
      func = self.var_f3f3b4d926db02c7[var_1cc7f3cdaac35cf7];
      new_damage = self[[func]](dmg_struct);
      function_f7dee2255370a93e(func, new_damage);

      if(isDefined(new_damage) && new_damage >= 0) {
        dmg_struct.idamage = new_damage;
        adjusteddamage = new_damage;
      }
    }
  }

  if(isPlayer(dmg_struct.eattacker) && isarray(dmg_struct.eattacker.var_f3f3b4d926db02c7)) {
    for(var_1cc7f3cdaac35cf7 = 0; var_1cc7f3cdaac35cf7 < dmg_struct.eattacker.var_f3f3b4d926db02c7.size; var_1cc7f3cdaac35cf7++) {
      func = dmg_struct.eattacker.var_f3f3b4d926db02c7[var_1cc7f3cdaac35cf7];
      new_damage = self[[func]](dmg_struct);
      function_f7dee2255370a93e(func, new_damage);

      if(isDefined(new_damage) && new_damage >= 0) {
        dmg_struct.idamage = new_damage;
        adjusteddamage = new_damage;
      }
    }
  }

  if(isDefined(dmg_struct.sweapon)) {
    weapon_basename = dmg_struct.sweapon.basename;

    if(isarray(level.var_ad4a0c0e90a75e96)) {
      func = level.var_ad4a0c0e90a75e96[weapon_basename];

      if(isDefined(func)) {
        new_damage = self[[func]](dmg_struct);
        function_f7dee2255370a93e(func, new_damage);

        if(isDefined(new_damage) && new_damage >= 0) {
          dmg_struct.idamage = new_damage;
          adjusteddamage = new_damage;
        }
      }
    }

    if(isarray(self.var_ad4a0c0e90a75e96)) {
      func = self.var_ad4a0c0e90a75e96[weapon_basename];

      if(isDefined(func)) {
        new_damage = self[[func]](dmg_struct);
        function_f7dee2255370a93e(func, new_damage);

        if(isDefined(new_damage) && new_damage >= 0) {
          dmg_struct.idamage = new_damage;
          adjusteddamage = new_damage;
        }
      }
    }
  }

  return adjusteddamage;
}

function private function_f7dee2255370a93e(func, damage) {
  if(!isDefined(damage) || damage < 0 && damage != -1) {
    msg = "[Zombie Damage] Invalid damage: " + damage + " from function: " + func;
    logstring(msg);
    assertmsg(msg);
  }
}

function function_465118f4b59b23c5(dmg_struct) {
  if(self.damageshield) {
    return;
  }

  if(isDefined(dmg_struct.metabonename)) {
    var_20049f434bd68701 = dmg_struct.idamage;

    if(dmg_struct.var_4f9d5587bf9a2b1e && isPlayer(dmg_struct.eattacker) && utility::issharedfuncdefined(#"zombie", #"hash_dcff2d0c4d9b34ce")) {
      var_20049f434bd68701 = dmg_struct.eattacker utility::callsharedfunc(#"zombie", #"hash_dcff2d0c4d9b34ce", var_20049f434bd68701);
    }

    b_destroyed = metabone::damage_metabone(dmg_struct.metabonename, var_20049f434bd68701, dmg_struct.eattacker, dmg_struct.einflictor, dmg_struct.vdir);

    if(dmg_struct.var_4f9d5587bf9a2b1e && isDefined(self.modifiedidflags)) {
      self.modifiedidflags |= 512;

      if(b_destroyed) {
        self.modifiedidflags |= 1024;
        thread function_1ef393476e86ff99(dmg_struct.eattacker, dmg_struct.var_4f9d5587bf9a2b1e, dmg_struct.metabonename);
      }
    }
  }
}

function function_881dfa87252ee0ea(dmg_struct) {
  if(!isDefined(dmg_struct.idflags) || !(dmg_struct.idflags & 65536)) {
    eattacker = dmg_struct.eattacker;
    objweapon = dmg_struct.objweapon;

    if(isPlayer(eattacker) && objweapon) {
      objweapon = function_2a4a7ff773fb9d07(objweapon, eattacker);
    }

    if(utility::issharedfuncdefined(#"bunkerbuster", #"isbunkerbustergl")) {
      if(utility::callsharedfunc(#"bunkerbuster", #"isbunkerbustergl", objweapon)) {
        if(isDefined(eattacker.var_41d1470f095bbfc8)) {
          objweapon = eattacker.var_41d1470f095bbfc8 getnoaltweapon();
        }
      }
    }

    if(utility::issharedfuncdefined(#"zombie_damage", #"hash_d276db87d69299de")) {
      var_b92817d29e3cb812 = utility::callsharedfunc(#"zombie_damage", #"hash_d276db87d69299de", objweapon, eattacker);
      dmg_struct.idamage *= var_b92817d29e3cb812;
    }

    if(isPlayer(eattacker)) {
      rarity = eattacker function_af20e81da38c49bc(objweapon);
      var_b92817d29e3cb812 = function_6786d0923b8261db(objweapon, dmg_struct.smeansofdeath, rarity);
      dmg_struct.idamage *= var_b92817d29e3cb812;
    }

    if(function_b8d8d8bfe4fa2158(objweapon, dmg_struct)) {
      new_damage = utility::callsharedfunc(#"zombie_damage", #"hash_8a5422fcea1951e4", dmg_struct.idamage, objweapon, eattacker);

      if(new_damage && new_damage != -1) {
        dmg_struct.idamage = new_damage;
      }
    } else {
      var_27e0ee95c282b66c = function_968dcf03f8aacaae(objweapon, dmg_struct.smeansofdeath, eattacker);
      dmg_struct.idamage *= var_27e0ee95c282b66c;
    }

    dmg_struct.idamage = function_f618f57aa5bae72a(dmg_struct);
  }

  return dmg_struct.idamage;
}

function function_2a4a7ff773fb9d07(objweapon, eattacker) {
  if(objweapon.isalternate) {
    objweapon = objweapon getnoaltweapon();
  }

  weaponrootname = getweaponrootstring(objweapon);

  if(level.var_e1b9ad5126850403[weaponrootname]) {
    var_a89f9ad30d96ad41 = level.var_e1b9ad5126850403[weaponrootname];

    foreach(weapon in eattacker.weaponlist) {
      rootname = getweaponrootstring(weapon);

      if(rootname == var_a89f9ad30d96ad41) {
        objweapon = weapon;
        break;
      }
    }
  }

  return objweapon;
}

function private function_b8d8d8bfe4fa2158(objweapon, dmg_struct) {
  var_fb3572c43266ac8e = utility::issharedfuncdefined(#"zombie_damage", #"hash_8a5422fcea1951e4");

  if(!var_fb3572c43266ac8e) {
    return 0;
  }

  iskillstreak = weapon::iskillstreakweapon(objweapon);

  if(iskillstreak) {
    return 0;
  }

  var_d1c259205d70761f = dmg_struct.eattacker.isequipment;

  if(var_d1c259205d70761f) {
    return 0;
  }

  isweaponequipment = weapon::isweaponequipment(objweapon);

  if(!isweaponequipment) {
    return 1;
  } else {
    var_897afd39d0a1399c = dmg_struct.eattacker.super.weaponobj;
    var_28ad4d962dc90b43 = dmg_struct.eattacker.tacticalsuper.weaponobj;
    issuperweapon = var_897afd39d0a1399c == objweapon || var_28ad4d962dc90b43 == objweapon;
    return issuperweapon;
  }

  return 0;
}

function function_af20e81da38c49bc(objweapon) {
  var_343a39a8a26818a7 = "white";

  if(objweapon) {
    var_d1ad847a3b590336 = namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(objweapon);

    if(isDefined(var_d1ad847a3b590336)) {
      switch (var_d1ad847a3b590336) {
        case 0:
          var_343a39a8a26818a7 = "white";
          break;
        case 1:
          var_343a39a8a26818a7 = "green";
          break;
        case 2:
          var_343a39a8a26818a7 = "blue";
          break;
        case 3:
          var_343a39a8a26818a7 = "purple";
          break;
        case 4:
          var_343a39a8a26818a7 = "orange";
          break;
        case 5:
          var_343a39a8a26818a7 = "yellow";
          break;
        case 6:
          var_343a39a8a26818a7 = "red";
          break;
      }
    }
  }

  return var_343a39a8a26818a7;
}

function function_6786d0923b8261db(objweapon, smeansofdeath, rarity) {
  var_8b2d7f75c0e810a9 = utility::callsharedfunc(#"weapon", #"hash_ae9beb9893470d3a", objweapon);

  if(smeansofdeath == "MOD_MELEE" && !objweapon.ismelee && !var_8b2d7f75c0e810a9) {
    return 1;
  }

  var_b7cbf0415150b077 = function_3be09bd80aadd132(objweapon, rarity);
  var_da5d00e3a8a522c4 = function_64636dac18fcb593(rarity);
  return isnumber(var_b7cbf0415150b077) ? var_b7cbf0415150b077 : var_da5d00e3a8a522c4;
}

function function_3be09bd80aadd132(objweapon, rarity) {
  switch (rarity) {
    case #"hash_1393412d7401c646":
      if(isDefined(objweapon.var_192285613ae5c1d3.var_2c3223c008ec28d5)) {
        return objweapon.var_192285613ae5c1d3.var_2c3223c008ec28d5;
      }

      break;
    case #"hash_883ff07272b4f9c":
      if(isDefined(objweapon.var_192285613ae5c1d3.var_31993b0404457e7b)) {
        return objweapon.var_192285613ae5c1d3.var_31993b0404457e7b;
      }

      break;
    case #"hash_778bb52ecd08072d":
      if(isDefined(objweapon.var_192285613ae5c1d3.var_32a06fdbe7dd754a)) {
        return objweapon.var_192285613ae5c1d3.var_32a06fdbe7dd754a;
      }

      break;
    case #"hash_598a30e44f53045f":
      if(isDefined(objweapon.var_192285613ae5c1d3.var_65467efeff657bac)) {
        return objweapon.var_192285613ae5c1d3.var_65467efeff657bac;
      }

      break;
    case #"hash_35bb3bd014c77f4b":
      if(isDefined(objweapon.var_192285613ae5c1d3.var_624115c7e1aa4478)) {
        return objweapon.var_192285613ae5c1d3.var_624115c7e1aa4478;
      }

      break;
    case #"hash_97430f6c58e61cbc":
      if(isDefined(objweapon.var_192285613ae5c1d3.var_7d9779d9e7b4db6b)) {
        return objweapon.var_192285613ae5c1d3.var_7d9779d9e7b4db6b;
      }

      break;
    case #"hash_2ac407c1cd5943a9":
      if(isDefined(objweapon.var_192285613ae5c1d3.var_973a085c08a1d4ea)) {
        return objweapon.var_192285613ae5c1d3.var_973a085c08a1d4ea;
      }

      break;
    default:
      return;
  }
}

function function_64636dac18fcb593(rarity) {
  var_9eeac31b76fd859d = 1;

  if(isDefined(level.weaponmetadata)) {
    switch (rarity) {
      case #"hash_1393412d7401c646":
      default:
        var_9eeac31b76fd859d = level.weaponmetadata["rarity_settings"].var_92f45d84303abef2 ?? 1;
        break;
      case #"hash_883ff07272b4f9c":
        var_9eeac31b76fd859d = level.weaponmetadata["rarity_settings"].var_2550ce6fe8f5f078 ?? 1.25;
        break;
      case #"hash_778bb52ecd08072d":
        var_9eeac31b76fd859d = level.weaponmetadata["rarity_settings"].var_5a183b53e6638a8f ?? 1.5;
        break;
      case #"hash_598a30e44f53045f":
        var_9eeac31b76fd859d = level.weaponmetadata["rarity_settings"].var_479d2715b4197011 ?? 1.75;
        break;
      case #"hash_35bb3bd014c77f4b":
        var_9eeac31b76fd859d = level.weaponmetadata["rarity_settings"].var_39165759050c65f5 ?? 2;
        break;
      case #"hash_97430f6c58e61cbc":
        var_9eeac31b76fd859d = level.weaponmetadata["rarity_settings"].var_1cee31acf45cd3e8 ?? 2.25;
        break;
      case #"hash_2ac407c1cd5943a9":
        break;
    }
  }

  return var_9eeac31b76fd859d;
}

function function_b61c9fb801149e7c(var_951c89546ec50477) {
  var_6fab33bbf1ca1428 = 1;

  if(isDefined(var_951c89546ec50477)) {
    switch (var_951c89546ec50477) {
      case 1:
        var_6fab33bbf1ca1428 = level.weaponmetadata["pap_settings"].var_7d839c8d6b962468 ?? 2;
        break;
      case 2:
        var_6fab33bbf1ca1428 = level.weaponmetadata["pap_settings"].var_77a38153acdfba05 ?? 2.5;
        break;
      case 3:
        var_6fab33bbf1ca1428 = level.weaponmetadata["pap_settings"].var_23ec616b8fded652 ?? 3;
        break;
      case 4:
        var_6fab33bbf1ca1428 = level.weaponmetadata["pap_settings"].var_ec149227ba79bc67 ?? 4;
        break;
    }
  }

  return var_6fab33bbf1ca1428;
}

function function_dcee44724d9edddd(objweapon, var_951c89546ec50477) {
  var_2e08e94c9cb1747c = objweapon.var_1616e6fbba9a722d;
  var_5b3d437e33a1c935 = undefined;

  switch (var_951c89546ec50477) {
    case 1:
      if(isDefined(objweapon.var_9bcd339f8886ba09.var_4a86dfc10defb0eb)) {
        return objweapon.var_9bcd339f8886ba09.var_4a86dfc10defb0eb;
      }

      break;
    case 2:
      if(isDefined(objweapon.var_9bcd339f8886ba09.var_7de2bfbb7e8a0508)) {
        return objweapon.var_9bcd339f8886ba09.var_7de2bfbb7e8a0508;
      }

      break;
    case 3:
      if(isDefined(objweapon.var_9bcd339f8886ba09.var_89325e970f236b5)) {
        return objweapon.var_9bcd339f8886ba09.var_89325e970f236b5;
      }

      break;
    case 4:
      if(isDefined(objweapon.var_9bcd339f8886ba09.var_9d7832eac1af3ed2)) {
        return objweapon.var_9bcd339f8886ba09.var_9d7832eac1af3ed2;
      }

      break;
  }

  if(isDefined(level.weaponmetadata[var_2e08e94c9cb1747c])) {
    switch (var_951c89546ec50477) {
      case 1:
        var_5b3d437e33a1c935 = level.weaponmetadata[var_2e08e94c9cb1747c].var_ac146f11cae40f98;
        break;
      case 2:
        var_5b3d437e33a1c935 = level.weaponmetadata[var_2e08e94c9cb1747c].var_c4c8f234a781c67d;
        break;
      case 3:
        var_5b3d437e33a1c935 = level.weaponmetadata[var_2e08e94c9cb1747c].var_ce0f5d5d8aa3ad5e;
        break;
      case 4:
        var_5b3d437e33a1c935 = level.weaponmetadata[var_2e08e94c9cb1747c].var_8d5c35acf7442453;
        break;
    }
  }

  return var_5b3d437e33a1c935;
}

function function_968dcf03f8aacaae(objweapon, smeansofdeath, player) {
  if(!isPlayer(player)) {
    return 1;
  }

  var_8b2d7f75c0e810a9 = player utility::callsharedfunc(#"weapon", #"hash_ae9beb9893470d3a", objweapon);

  if(smeansofdeath == "MOD_MELEE" && !objweapon.ismelee && !var_8b2d7f75c0e810a9) {
    return 1;
  }

  var_eb93c8b47f055f23 = 1;
  var_951c89546ec50477 = undefined;

  if(utility::issharedfuncdefined(#"zombie", #"get_pap_level")) {
    var_951c89546ec50477 = player namespace_9d8e359c3b1041e5::function_1d4087075103b248(objweapon);
  }

  if(isDefined(var_951c89546ec50477)) {
    var_43ed2f0ac3ccd3e8 = function_dcee44724d9edddd(objweapon, var_951c89546ec50477);
    var_9a2aa3c33ee4bd25 = function_b61c9fb801149e7c(var_951c89546ec50477);

    if(isDefined(var_43ed2f0ac3ccd3e8)) {
      var_eb93c8b47f055f23 = var_43ed2f0ac3ccd3e8;
    } else {
      var_eb93c8b47f055f23 = var_9a2aa3c33ee4bd25;
    }
  }

  return var_eb93c8b47f055f23;
}

function function_412edc11feba5a17(dmg_struct) {
  if(dmg_struct.idamage >= self.health && !dmg_struct.biscritical && isDefined(dmg_struct.metabonename) && function_3db4be0f92fc26e1(dmg_struct)) {
    var_acce083aee0fa46b = metabone::function_ae1fbe819833ff94(dmg_struct.metabonename, "Types_Weakspot");

    if(isDefined(var_acce083aee0fa46b)) {
      dmg_struct.biscritical = 1;
    }
  }
}

function private function_3db4be0f92fc26e1(dmg_struct) {
  if(dmg_struct.smeansofdeath == "MOD_MELEE" && !level.gamemodebundle.var_a6ddfde4d8752843) {
    return;
  }

  return dmg_struct.var_25fe7f0c967938d9 || isPlayer(dmg_struct.eattacker) && !dmg_struct.objweapon weapon::function_ebf195b764552e41();
}

function function_f618f57aa5bae72a(dmg_struct) {
  if(!function_3db4be0f92fc26e1(dmg_struct)) {
    return dmg_struct.idamage;
  }

  if(isDefined(dmg_struct.metabonename)) {
    var_acce083aee0fa46b = metabone::function_ae1fbe819833ff94(dmg_struct.metabonename, "Types_Weakspot");

    if(isDefined(var_acce083aee0fa46b)) {
      if(!getdvarint(@ "hash_2cbf00f3fb539237", 1)) {
        iprintln("<dev string:x24>" + dmg_struct.metabonename);
      }

      dmg_struct.biscritical = 1;
    }
  }

  if(dmg_struct.eattacker.var_81dcc244c7c4591e) {
    dmg_struct.eattacker.var_81dcc244c7c4591e = undefined;

    if(self.aicategory != "boss") {
      dmg_struct.biscritical = 1;
    }
  }

  if(dmg_struct.biscritical) {
    if(isDefined(self._blackboard)) {
      self._blackboard.var_d922503bad49d017 = gettime();
    }

    var_25ebc911e358603c = 0;

    if(isDefined(dmg_struct.idflags) && dmg_struct.idflags & 262144) {
      weapondamagetype = 2;
    } else {
      weapondamagetype = 0;
    }

    var_ea007afa6a78065 = 1;

    if(!self.var_bfa7ca2a8740bf7b) {
      gunbutt = !(isweapon(dmg_struct.objweapon) && dmg_struct.objweapon.ismelee) && dmg_struct.smeansofdeath === "MOD_MELEE";

      if(gunbutt) {
        var_ea007afa6a78065 = 1.5;
      } else {
        var_ea007afa6a78065 = weapongetdamagelocationmodifier(dmg_struct.objweapon, "head", weapondamagetype);
      }
    }

    if(isDefined(var_acce083aee0fa46b)) {
      if((var_acce083aee0fa46b.additionaldamagemod ?? 0) > 0) {
        var_25ebc911e358603c += dmg_struct.idamage * var_acce083aee0fa46b.additionaldamagemod;
      } else {
        var_ea007afa6a78065 = ((var_acce083aee0fa46b.additionaldamagemod ?? 0) + 1) * ((var_ea007afa6a78065 ?? 1) - 1) + 1;
      }
    }

    if(isDefined(var_ea007afa6a78065)) {
      var_25ebc911e358603c += dmg_struct.idamage * (var_ea007afa6a78065 - 1);
    }

    var_ba621935918835d = dmg_struct.idamage + var_25ebc911e358603c;
    var_bbd59a8545b993c7 = self.health == self.maxhealth;
    var_fb1b5d1499df98c4 = dmg_struct.eattacker utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_deadshot", #"deadshot_first_strike");
    var_c55ff9156bc43d7a = var_fb1b5d1499df98c4 && var_bbd59a8545b993c7;

    if(!dmg_struct.sweapon.ismelee && dmg_struct.smeansofdeath != "MOD_MELEE" && isDefined(dmg_struct.eattacker.var_92a742437d824533) && !var_c55ff9156bc43d7a) {
      var_ba621935918835d *= dmg_struct.eattacker.var_92a742437d824533;
      dmg_struct.var_ac6da6d4896af068 = 1;
    }

    return var_ba621935918835d;
  }

  return dmg_struct.idamage;
}

function function_4c0271ca813287de(dmg_struct) {
  if(self.damageshield) {
    return 0;
  }

  if(isPlayer(dmg_struct.eattacker) && isDefined(dmg_struct.metabonename)) {
    armor_data = metabone::function_ae1fbe819833ff94(dmg_struct.metabonename, "Types_Armor");

    if(isDefined(armor_data)) {
      dmg_struct.var_d5020ae6ddd07b6e = is_explosive_damage(dmg_struct.smeansofdeath) ? armor_data.explosivedamagemod : armor_data.damagemod;
      dmg_struct.var_4f9d5587bf9a2b1e = isDefined(dmg_struct.var_d5020ae6ddd07b6e);
      assert(isDefined(dmg_struct.var_d5020ae6ddd07b6e), self.subclass + "<dev string:x3d>" + dmg_struct.metabonename + "<dev string:x64>" + metabone::function_81906360882441d4(dmg_struct.metabonename) + "<dev string:x70>" + (metabone::is_metabone_destroyed(dmg_struct.metabonename) ? "<dev string:x81>" : "<dev string:x86>"));
    }
  }

  return dmg_struct.var_4f9d5587bf9a2b1e;
}

function function_1f965cbbc7f5d5e7(dmg_struct) {
  if(dmg_struct.var_4f9d5587bf9a2b1e && dmg_struct.metabonename && isDefined(dmg_struct.var_d5020ae6ddd07b6e)) {
    assert(dmg_struct.var_d5020ae6ddd07b6e <= 1);
    attacker = dmg_struct.eattacker;
    var_ab126c42e1b801f6 = dmg_struct.var_d5020ae6ddd07b6e;

    if(attacker.var_a48163c16d11e1b1) {
      dmg_struct.idamage = attacker[[attacker.var_a48163c16d11e1b1]](dmg_struct.idamage, attacker, undefined);
    }

    if(isPlayer(dmg_struct.eattacker) && dmg_struct.eattacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"shatterblast_blast_off") && dmg_struct.eattacker utility::callsharedfunc(#"ammo_mod", #"hash_dd0e24457cb788c3", dmg_struct.sweapon, "shatterblast")) {
      var_a6bc16811db725c2 = level.zombie_augments[#"shatterblast_blast_off"].var_7f355000760f6f1f ?? 0.1;
      var_ab126c42e1b801f6 = dmg_struct.var_d5020ae6ddd07b6e + var_a6bc16811db725c2;
    }

    dmg_struct.idamage *= var_ab126c42e1b801f6;
  }

  return dmg_struct.idamage;
}

function function_10e5fc0c6d63f99c(dmg_struct) {
  if(dmg_struct.var_4f9d5587bf9a2b1e && dmg_struct.var_d5020ae6ddd07b6e > 0) {
    assert(dmg_struct.var_d5020ae6ddd07b6e <= 1);
    var_30235f9622a692ae = 1;

    if(dmg_struct.shitloc != "armor") {
      if(dmg_struct.idflags & 262144) {
        weapondamagetype = 2;
      } else {
        weapondamagetype = 0;
      }

      var_30235f9622a692ae = weapongetdamagelocationmodifier(dmg_struct.objweapon, "armor", weapondamagetype);
    }

    var_30235f9622a692ae = min(1 / dmg_struct.var_d5020ae6ddd07b6e, var_30235f9622a692ae ?? 1);
    dmg_struct.idamage *= var_30235f9622a692ae;
  }

  return dmg_struct.idamage;
}

function function_960f65c8626d199b(dmg_struct) {
  if((dmg_struct.shitloc == "head" || dmg_struct.shitloc == "neck" || dmg_struct.shitloc == "helmet") && dmg_struct.smeansofdeath != "MOD_MELEE" && !dmg_struct.sweapon.ismelee && !dmg_struct.var_d3006097a8584457) {
    if(dmg_struct.idflags & 262144) {
      weapondamagetype = 2;
    } else {
      weapondamagetype = 0;
    }

    var_e2a1baffd8978f47 = weapongetdamagelocationmodifier(dmg_struct.objweapon, dmg_struct.shitloc, weapondamagetype);

    if(isDefined(var_e2a1baffd8978f47) && var_e2a1baffd8978f47 != 0) {
      dmg_struct.idamage /= var_e2a1baffd8978f47;
    }
  }

  return dmg_struct.idamage;
}

function function_5e0726f38f46a382(eattacker, var_4f9d5587bf9a2b1e, var_c3d8bfb2fb7c1749 = "hitarmor") {
  self endon(#"death");
  self endon(#"metabone_destroyed");
  msg = utility::waittill_any_timeout(0.5, "metabone_damaged_not_destroyed");

  if(msg == "timeout") {
    return;
  }

  if(isPlayer(eattacker) && var_4f9d5587bf9a2b1e && !self.var_698cf8d8d4a8cbb9) {
    eattacker namespace_9d8e359c3b1041e5::updatedamagefeedback_sharedfunc(var_c3d8bfb2fb7c1749);
  }
}

function function_1ef393476e86ff99(eattacker, var_4f9d5587bf9a2b1e, metabonename, var_47d50d6126bd4f8c = "hitarmorbreak") {
  self endon(#"death");

  if(isPlayer(eattacker) && var_4f9d5587bf9a2b1e && isDefined(metabonename) && !self.var_698cf8d8d4a8cbb9) {
    eattacker namespace_9d8e359c3b1041e5::updatedamagefeedback_sharedfunc(var_47d50d6126bd4f8c);
  }
}

function function_e06f2d26a28d8093(dmg_struct) {
  if(isDefined(dmg_struct.objweapon) && isDefined(dmg_struct.objweapon.basename) && isDefined(level.var_f7d8c385fccc43b4[dmg_struct.objweapon.basename])) {
    dmg_struct.idamage = [[level.var_f7d8c385fccc43b4[dmg_struct.objweapon.basename]]](dmg_struct);
  }

  return dmg_struct.idamage;
}

function function_87aebf397086e82f(dmg_struct) {
  attackent = undefined;
  var_de1f53206b410ff1 = dmg_struct.idamage;

  if(isDefined(dmg_struct.eattacker)) {
    attackent = dmg_struct.eattacker;
  } else {
    attackent = dmg_struct.einflictor;
  }

  if(isDefined(dmg_struct.smeansofdeath)) {
    if(dmg_struct.smeansofdeath == "MOD_CRUSH") {
      if(isDefined(attackent.vehicletype)) {
        if(isDefined(level.var_104ab5d510e3e884[attackent.vehicletype])) {
          var_de1f53206b410ff1 = [[level.var_104ab5d510e3e884[attackent.vehicletype]]](dmg_struct);
        } else if(getdvarint(@ "hash_52daf1fb76b3dd86", 0) != 1) {
          regiondifficulty = "difficulty_easy";

          if(isfunction(level.var_bb131187d6741752)) {
            regiondifficulty = [[level.var_bb131187d6741752]](attackent.origin);
          }

          switch (regiondifficulty) {
            case #"hash_af83e47edfa8900a":
              var_de1f53206b410ff1 *= getdvarfloat(@ "hash_c07028410287f458", 2);
              break;
            case #"hash_5343b465e56ec9a4":
              var_de1f53206b410ff1 *= getdvarfloat(@ "hash_c07029410287f68b", 5);
              break;
            case #"hash_651f76c0ad6741ec":
              var_de1f53206b410ff1 *= getdvarfloat(@ "hash_c0702e410288018a", 10);
              break;
            case #"hash_c0250ffc2e87f2ff":
            case #"hash_c02510fc2e87f492":
              var_de1f53206b410ff1 *= getdvarfloat(@ "hash_c0702f41028803bd", 20);
              break;
          }
        }

        var_e2135a579d15e713 = attackent.var_429d5e520209434f;
        ref = attackent vehicle::get_ref();
        bundledata = vehicle::get_data(ref);

        if(var_e2135a579d15e713 || bundledata) {
          var_4a476503463c1c7b = 100;

          if(self.aicategory == "hvt") {
            var_4a476503463c1c7b = var_e2135a579d15e713.var_fb358cd27991fb1b ?? bundledata.damage.var_fb358cd27991fb1b;
          } else if(self.aicategory == "special") {
            var_4a476503463c1c7b = var_e2135a579d15e713.var_fa778571b5999562 ?? bundledata.damage.var_fa778571b5999562;
          } else if(self.aicategory == "elite") {
            var_4a476503463c1c7b = var_e2135a579d15e713.var_38e56640caa6c9ee ?? bundledata.damage.var_38e56640caa6c9ee;
          }

          var_de1f53206b410ff1 = min(self.maxhealth * var_4a476503463c1c7b / 100, var_de1f53206b410ff1);
        }

        driver = vehicle_occupancy::get_driver(attackent);

        if(isDefined(driver)) {
          if(self.var_698cf8d8d4a8cbb9) {
            driver damagefeedback::updatedamagefeedback("none");
          } else {
            driver damagefeedback::updatehitmarker("standard", self.health - var_de1f53206b410ff1 <= 0, 0, 0, undefined);
          }
        }

        if(self.aicategory == "normal") {
          if(var_e2135a579d15e713.var_8f17a0069f3a1e6c) {
            if(randomintrange(1, 100) <= var_e2135a579d15e713.var_c8b4ff1e9f8a9df1) {
              var_fbd8618d7fbedb7f = anglesToForward(attackent.angles);
              var_69c3c9cf523eb29a = vectorNormalize(self.origin - attackent.origin);
              dot_product = vectordot(var_fbd8618d7fbedb7f, var_69c3c9cf523eb29a);

              if(dot_product > cos(var_e2135a579d15e713.var_521f07901f126b2b)) {
                self.forceannihilate = 1;
                attackent callback::callback("gib_frontal_zombie");
              }
            }
          }
        }
      }
    }
  }

  return var_de1f53206b410ff1;
}

function function_920710da910e04e8(dmg_struct) {
  if(!isDefined(dmg_struct.einflictor) || !isDefined(level.rockablecars.cars)) {
    return dmg_struct.idamage;
  }

  if(self.aicategory != "normal" || !dmg_struct.einflictor.var_680baa076be6d8b) {
    return dmg_struct.idamage;
  }

  var_54947169f4c42939 = dmg_struct.einflictor;

  if(isDefined(var_54947169f4c42939.origin) && isDefined(self.origin) && distance(var_54947169f4c42939.origin, self.origin) < 300) {
    return self.health;
  }

  return dmg_struct.idamage;
}

function function_b9821f08dcbdc9d0(dmg_struct) {
  if(!isDefined(dmg_struct.objweapon) || !dmg_struct.objweapon.isalternate) {
    return dmg_struct.idamage;
  }

  if(utility::issharedfuncdefined(#"zombie", #"scaleunderbarreldamagebyround")) {
    dmg_struct.idamage = namespace_9d8e359c3b1041e5::function_d14f9550ec3c9c39(dmg_struct);
  }

  return dmg_struct.idamage;
}

function function_fe961b174c288da0(dmg_struct) {
  if(isPlayer(dmg_struct.eattacker)) {
    if(utility::issharedfuncdefined(#"zombie", #"hash_f5dd6051946ae612")) {
      dmg_struct.idamage = dmg_struct.eattacker utility::callsharedfunc(#"zombie", #"hash_f5dd6051946ae612", dmg_struct.idamage);
    }

    if(dmg_struct.eattacker utility::ent_flag("frenzied_guard_active") && dmg_struct.eattacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frenzied_guard_fists_of_frenzy") && dmg_struct.smeansofdeath == "MOD_MELEE") {
      var_13518fb33ec73cc = self.var_13518fb33ec73cc;
      var_75c71b8526dd55dc = level.zombie_augments[#"frenzied_guard_fists_of_frenzy"].var_2067d3ca905b9ebb ?? 2;
      round_difficulty = var_13518fb33ec73cc ?? namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
      zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
      dmg_struct.idamage = var_75c71b8526dd55dc * zombie_base_health;
    }

    if(dmg_struct.eattacker utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_deadshot", #"deadshot_dead_to_rights")) {
      if(weapon::isprimaryweapon(dmg_struct.sweapon) && dmg_struct.smeansofdeath != "MOD_MELEE") {
        distance = distance2dsquared(dmg_struct.eattacker.origin, self.origin);
        var_919311023721c88 = level.zombie_augments[#"deadshot_dead_to_rights"].var_ab8056560075a76d ?? 45;
        var_919311023721c88 *= var_919311023721c88;
        var_70f3b1487733156d = level.zombie_augments[#"deadshot_dead_to_rights"].var_ef04ebdf63c8ebe1 ?? 0.25;
        var_f7950ba72dbf2c53 = dmg_struct.idamage * var_70f3b1487733156d;

        if(distance <= var_919311023721c88) {
          dmg_struct.idamage += var_f7950ba72dbf2c53;
        }
      }
    }

    if(dmg_struct.eattacker utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_d_mod", #"d_mod_double_dealer") && (dmg_struct.smeansofdeath == "MOD_RIFLE_BULLET" || dmg_struct.smeansofdeath == "MOD_PISTOL_BULLET") && !weapon::iskillstreakweapon(dmg_struct.sweapon)) {
      if(dmg_struct.eattacker.var_abcd1ec7d2a92572 >= 3) {
        dmg_struct.idamage += dmg_struct.idamage * (level.zombie_augments[#"d_mod_double_dealer"].var_b3b79783144e82b9 ?? 1);
      }
    }
  }

  return dmg_struct.idamage;
}

function function_6da586fdebc81509(dmg_struct) {
  if(isPlayer(dmg_struct.eattacker) || isPlayer(dmg_struct.eattacker.activator) || dmg_struct.eattacker && dmg_struct.eattacker status_effects::function_98e705c3c729bbbc("charm") || dmg_struct.eattacker.var_fb2e0070ae6f04e4) {
    if(utility::issharedfuncdefined(#"zombie", #"hash_9390d4bfb2b44ab2")) {
      dmg_struct.idamage = utility::callsharedfunc(#"zombie", #"hash_9390d4bfb2b44ab2", dmg_struct);
    }
  }

  return dmg_struct.idamage;
}

function function_e031bc5b6d914320(dmg_struct) {
  if(isPlayer(dmg_struct.eattacker) || isPlayer(dmg_struct.eattacker.activator) || isPlayer(dmg_struct.eattacker.owner) || dmg_struct.eattacker && dmg_struct.eattacker status_effects::function_98e705c3c729bbbc("charm")) {
    if(utility::issharedfuncdefined(#"zombie", #"hash_890056d50c508463")) {
      dmg_struct.idamage = utility::callsharedfunc(#"zombie", #"hash_890056d50c508463", dmg_struct);
    }
  }

  return dmg_struct.idamage;
}

function function_a5d75273b1b77ffb(dmg_struct) {
  if(isPlayer(dmg_struct.eattacker)) {
    if(utility::issharedfuncdefined(#"zombie", #"hash_d71c2ec0ff424be4")) {
      dmg_struct.idamage = utility::callsharedfunc(#"zombie", #"hash_d71c2ec0ff424be4", dmg_struct);
    }
  }

  return dmg_struct.idamage;
}

function private function_b58e2d156f9236cf(dmg_struct) {
  if(!self.var_d6894f01a36b4ff3.var_62e9f54bccaa0009) {
    return false;
  }

  if((dmg_struct.idflags & 536870912) > 0) {
    return false;
  }

  if(dmg_struct.biscritical) {
    return false;
  }

  if(dmg_struct.smeansofdeath == "MOD_CRUSH") {
    return false;
  }

  if(isDefined(self.var_81239cbfa6fb7d8b)) {
    if(![[self.var_81239cbfa6fb7d8b]](dmg_struct)) {
      return false;
    }
  }

  return true;
}

function function_579261f41dfd0572(dmg_struct) {
  if(function_b58e2d156f9236cf(dmg_struct)) {
    if(isexplosivedamagemod(dmg_struct.smeansofdeath)) {
      dmg_struct.idamage *= self.var_d6894f01a36b4ff3.var_746a8e537e09f7bb;
    } else {
      dmg_struct.idamage *= self.var_d6894f01a36b4ff3.var_507832c5bdc559e0;
    }

    dmg_struct.var_ff33243f5be1fe3b = min(self.var_d6894f01a36b4ff3.var_3def56580ba5fc3, dmg_struct.var_ff33243f5be1fe3b);
  }

  return dmg_struct.idamage;
}

function function_e20f670a9518dbc0(dmg_struct) {
  if(self.var_d6894f01a36b4ff3.var_825cbb9c164f0fe9) {
    var_3f2e530d6e2c76c0 = (self.health - dmg_struct.idamage) / self.maxhealth;

    if(var_3f2e530d6e2c76c0 <= self.var_d6894f01a36b4ff3.var_e82334da5c9d18be) {
      var_772a15ececa4778d = gettime() - self.birthtime;
      var_bd9622e4f3893443 = self.var_9dd11279d5e371c7 ?? self.var_d6894f01a36b4ff3.var_ee14f8e645a86f09;
      var_e9e82b3d01691bba = utility::function_4b74c15943231980(var_bd9622e4f3893443 * 60);
      var_83e349af1577cbff = 1 - min(var_772a15ececa4778d / var_e9e82b3d01691bba, 1);

      if(var_3f2e530d6e2c76c0 <= var_83e349af1577cbff) {
        var_6b6e39555723e40e = self.var_d6894f01a36b4ff3.var_c707a1d525396e78;
        var_e1665e4058b75110 = self.var_d6894f01a36b4ff3.var_e13a895e0ec9a588;
        var_47fad6d93e7815a5 = max(math::remap(var_3f2e530d6e2c76c0, var_83e349af1577cbff, var_83e349af1577cbff - var_6b6e39555723e40e, 1, var_e1665e4058b75110), var_e1665e4058b75110);
        dmg_struct.idamage *= var_47fad6d93e7815a5;
      }
    }
  }

  return dmg_struct.idamage;
}

function function_802d419e92379eb3(dmg_struct) {
  if(isDefined(self.var_d6894f01a36b4ff3.var_630a75d0d7b8e87d)) {
    return self.var_d6894f01a36b4ff3.var_630a75d0d7b8e87d;
  }

  return 1;
}

function function_f02b21908b7bd90d(dmg_struct) {
  if(!dmg_struct.var_d33b5d20cf3b0e9b) {
    if(dmg_struct.var_ff33243f5be1fe3b >= 0 && dmg_struct.var_ff33243f5be1fe3b < 1 && isDefined(self.maxhealth)) {
      dmg_struct.idamage = min(dmg_struct.idamage, dmg_struct.var_ff33243f5be1fe3b * self.maxhealth);
    }

    return;
  }

  logstring("Damage being pushed through without damage max health cap applied: " + dmg_struct.idamage);
  logstring("Damage if damage max health cap was applied: " + min(dmg_struct.idamage, dmg_struct.var_ff33243f5be1fe3b * self.maxhealth));
}

function private function_b1972eb8e4bd7e8f(dmg_struct) {
  n_damage = dmg_struct.idamage;

  if(dmg_struct.smeansofdeath == "MOD_MELEE" && isPlayer(dmg_struct.eattacker) && dmg_struct.eattacker utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_m_mod", #"m_mod_panic_knife")) {
    var_a823de00778eea57 = level.perkbundles["specialty_m_mod"].maxdamageround ?? 20;
    current_round = undefined;
    current_round = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
    var_bf311a89c929edce = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", current_round);

    if(dmg_struct.eattacker utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_m_mod", #"m_mod_pressure_points") && isDefined(level.zombie_augments[#"m_mod_pressure_points"].var_214cc1d3e160728c) && isPlayer(dmg_struct.eattacker)) {
      var_3f03aa5d85b59f0b = level.zombie_augments[#"m_mod_pressure_points"].var_214cc1d3e160728c ?? 5;
      var_a823de00778eea57 += var_3f03aa5d85b59f0b;
    }

    var_6a02108301e17dc = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", int(var_a823de00778eea57)) ?? 1635;
    n_damage = current_round <= var_a823de00778eea57 ? int(var_bf311a89c929edce) : int(var_6a02108301e17dc);

    if(n_damage < 525) {
      n_damage = 525;
    }
  }

  return n_damage;
}

function function_eb7d5e5b35444c8b(dmg_struct) {
  attacker = dmg_struct.eattacker;

  if(isDefined(attacker) && attacker utility::callsharedfunc(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb", "specialty_m_mod") && !(dmg_struct.idflags & 65536)) {
    weaponrootname = getweaponrootstring(dmg_struct.objweapon);

    if(isDefined(weaponrootname)) {
      weaponrootname = getxhash(weaponrootname);
    }

    if(dmg_struct.objweapon === attacker.var_cc1262e66dbb1c79 && (dmg_struct.objweapon.ismelee || weaponrootname === #"sat_me_ballisticknife") || utility::callsharedfunc(#"hash_e7a7d049d5f06935", #"hash_9cc974404dd11cf3", dmg_struct.objweapon)) {
      if(isDefined(attacker.var_fbbb1259b16d80fc) && weapon::iswonderweapon(dmg_struct.objweapon)) {
        scaled_damage = dmg_struct.idamage * attacker.var_fbbb1259b16d80fc;
        var_1ac82a16cb548691 = function_b1972eb8e4bd7e8f(dmg_struct);

        if(scaled_damage < var_1ac82a16cb548691) {
          scaled_damage = var_1ac82a16cb548691;
        }

        return scaled_damage;
      } else if(isDefined(attacker.var_913e73538232df23) && weaponrootname === #"sat_me_ballisticknife" && dmg_struct.smeansofdeath == "MOD_MELEE") {
        scaled_damage = dmg_struct.idamage * attacker.var_913e73538232df23;
        var_1ac82a16cb548691 = function_b1972eb8e4bd7e8f(dmg_struct);

        if(scaled_damage < var_1ac82a16cb548691) {
          scaled_damage = var_1ac82a16cb548691;
        }

        return scaled_damage;
      } else if(isDefined(attacker.var_614432bb9af09520) && dmg_struct.smeansofdeath == "MOD_MELEE") {
        scaled_damage = dmg_struct.idamage * attacker.var_614432bb9af09520;
        var_1ac82a16cb548691 = function_b1972eb8e4bd7e8f(dmg_struct);

        if(scaled_damage < var_1ac82a16cb548691) {
          scaled_damage = var_1ac82a16cb548691;
        }

        return scaled_damage;
      }
    }
  }

  return dmg_struct.idamage;
}

function function_9238df0f5f57170a(params) {
  if(!isDefined(self.var_442059c1bb4edac1) || !self.var_442059c1bb4edac1.size) {
    return;
  }

  if(params.idamage == 0) {
    return;
  }

  var_3773b5f3cf1455d2 = 0;
  var_442059c1bb4edac1 = self.var_442059c1bb4edac1;
  newhealth = self.health - int(params.idamage);

  for(i = var_442059c1bb4edac1.size - 1; i >= 0; i--) {
    var_6fcb51fd383c5fa = var_442059c1bb4edac1[i];
    var_35069c22d08b1f24 = int(var_6fcb51fd383c5fa.var_35069c22d08b1f24 * self.maxhealth);

    if(newhealth <= var_35069c22d08b1f24) {
      if(!var_3773b5f3cf1455d2) {
        var_3773b5f3cf1455d2 = 1;
        self[[var_6fcb51fd383c5fa.callback]](var_6fcb51fd383c5fa.var_35069c22d08b1f24, params);
      }

      self.var_442059c1bb4edac1 = arrayremove(self.var_442059c1bb4edac1, var_6fcb51fd383c5fa);
      continue;
    }

    break;
  }
}

function function_bccc7eb65bfbb479(dmg_struct) {
  if(self.var_2127b832226be646 > 0) {
    var_ea33a05f2c9765a1 = 1;

    if(isDefined(self.var_45f2beaaf602ef55) && (isDefined(dmg_struct.shitloc) && arraycontains(self.var_45f2beaaf602ef55, dmg_struct.shitloc) || isDefined(dmg_struct.partname) && arraycontains(self.var_45f2beaaf602ef55, dmg_struct.partname) || isDefined(dmg_struct.metabonename) && arraycontains(self.var_45f2beaaf602ef55, dmg_struct.metabonename))) {
      var_ea33a05f2c9765a1 = 0;
    }

    if(var_ea33a05f2c9765a1) {
      dmg_struct.idamage *= self.var_2127b832226be646;
      dmg_struct.var_bf04190d02308ec8 = 1;
    }
  }

  return dmg_struct.idamage;
}

function function_85e93f8d55a27ac4(weaponrootname, var_a89f9ad30d96ad41) {
  if(!isDefined(level.var_e1b9ad5126850403)) {
    level.var_e1b9ad5126850403 = [];
  }

  level.var_e1b9ad5126850403[weaponrootname] = var_a89f9ad30d96ad41;
}