/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_318bf1750f5608d0.gsc
**********************************************/

#using script_109eecf951a8092b;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using script_2498b7c75f1dee2d;
#using script_380ce71bf263d28b;
#using scripts\mp\zm\zm_utility.gsc;
#using script_3d91366b290e8832;
#using script_451a85c4240fcc59;
#using script_5151aa1c43d055dc;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using script_54a05cbb2455bc6f;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_damage.gsc;
#using script_764cab28b23ab290;
#using script_76f5f1eaf33e3f1b;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\game_utility;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace namespace_652a29c8f9370278;

function init() {
  level.ztron.var_e0307192a35a7cb7 = [];
  utility::registersharedfunc(#"zombie", #"health_scaling_get_subclass_health", &namespace_775af9b7afedb6d1::function_2752feb3174ac65c);
  namespace_716664f8e46a5c3f::init();
  level callback::add(#"on_ai_killed", &function_9238338f068b6568);
  level thread function_8fd958e0a4986d81();
}

function function_8fd958e0a4986d81() {
  self notify(#"hash_434d55ca3b086bdc");
  self endon(#"hash_434d55ca3b086bdc");
  level endon(#"ztron_game_is_over");

  while(true) {
    level.ztron.zombies = getaiarray(zm_utility::function_bd2c15d9f0354e97());

    foreach(ally in level.players) {
      if(!isDefined(ally.ztron)) {
        continue;
      }

      ally.ztron.load = 0;
    }

    foreach(zombie in level.ztron.zombies) {
      foreach(ally in level.players) {
        if(!isDefined(ally.ztron)) {
          continue;
        }

        if(zombie.enemy === ally) {
          ally.ztron.load++;
          break;
        }
      }
    }

    waitframe();
  }
}

function function_7b975dd757ff36() {
  level.ztron.var_5e5187ffb2d931a2 = [];
  level.ztron.var_6fdc39ee25e5365e = [];
  level.ztron.var_a593aa94dc733518 = undefined;
  level.ztron.var_5c005c1cbe763ef0 = 0;

  if(level.ztron.var_95d8c7a469393957) {
    level.ztron.var_5c005c1cbe763ef0 = 50;
  }

  level.ztron.var_f1569c16a29ffcbf = 90;
  level.ztron.var_15eecf1e3a83a71f = 0;
  level.ztron.var_f1b94257edbb1edf = function_96eea0d09d5640d1("basic_zombie");
  function_16b9e1ff92e4fb4(level.ztron.var_f1b94257edbb1edf);
}

function main() {
  self notify(#"hash_edf3de87b334ae8f");
  self endon(#"hash_edf3de87b334ae8f");
  function_7b975dd757ff36();
}

function function_9238338f068b6568(params) {
  namespace_e4660467b9c59405::removefromcharactersarray();
}

function function_16b9e1ff92e4fb4(var_d91670033bbce75) {
  if(!arraycontains(level.ztron.var_6fdc39ee25e5365e, var_d91670033bbce75)) {
    level.ztron.var_6fdc39ee25e5365e[level.ztron.var_6fdc39ee25e5365e.size] = var_d91670033bbce75;
  }
}

function function_13596b7af6f5a4b5(var_d91670033bbce75) {
  if(arraycontains(level.ztron.var_6fdc39ee25e5365e, var_d91670033bbce75)) {
    level.ztron.var_6fdc39ee25e5365e = arrayremove(level.ztron.var_6fdc39ee25e5365e, var_d91670033bbce75);
    return true;
  }

  return false;
}

function function_6126d573e5775143(subclass, name, init, think, canspawn, var_4260c6a09331d4c6 = 0, chance = 100, boss = 0, var_c855f26d5d21b85b, var_c832e86d5cfb5aa5, cooldownsec = 60) {
  var_d91670033bbce75 = spawnStruct();
  var_d91670033bbce75.subclass = subclass;
  var_d91670033bbce75.name = name;
  var_d91670033bbce75.var_d135f928b19777ae = chance;
  var_d91670033bbce75.var_56fd5a2eeb6cab96 = chance;
  var_d91670033bbce75.var_4260c6a09331d4c6 = var_4260c6a09331d4c6;
  var_d91670033bbce75.var_362fd50503443720 = 0;

  if(!isDefined(init)) {
    init = &namespace_716664f8e46a5c3f::function_3ae4286f85e2ef9e;
  }

  if(!isDefined(think)) {
    think = &namespace_716664f8e46a5c3f::function_9a34c1b86e0eec7c;
  }

  if(!isDefined(canspawn)) {
    canspawn = &namespace_716664f8e46a5c3f::function_6f58a8788ecd236d;
  }

  var_d91670033bbce75.initfunc = init;
  var_d91670033bbce75.thinkFunc = think;
  var_d91670033bbce75.var_819742026172c51 = canspawn;
  var_d91670033bbce75.boss = boss;
  var_d91670033bbce75.var_c855f26d5d21b85b = var_c855f26d5d21b85b;
  var_d91670033bbce75.var_c832e86d5cfb5aa5 = var_c832e86d5cfb5aa5;
  var_d91670033bbce75.cooldownms = cooldownsec * 1000;
  var_d91670033bbce75.var_768612c84c1769ce = int(var_d91670033bbce75.cooldownms * 0.15);
  var_d91670033bbce75.var_de74cae86cad2e9b = 0;

  if(var_d91670033bbce75.var_768612c84c1769ce <= 0) {
    var_d91670033bbce75.var_768612c84c1769ce = 1000;
  }

  var_d91670033bbce75.var_c741bb4a0e1a028f = 0;
  level.ztron.var_e0307192a35a7cb7[level.ztron.var_e0307192a35a7cb7.size] = var_d91670033bbce75;

  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_cd4e263c1f3018ae(var_d91670033bbce75.name, "<dev string:x30>" + var_d91670033bbce75.name, &debug_spawnai);
  devgui::function_77df7fe7dd273e10();

  return var_d91670033bbce75;
}

function function_5c6c05b8c9688841(defname, chance = 10) {
  var_2ec04a3a0a77f002 = function_96eea0d09d5640d1(defname);

  if(isDefined(var_2ec04a3a0a77f002)) {
    var_2ec04a3a0a77f002.chance = chance;
  }
}

function function_be8fbd1178946a9(roundnumber, reset = 0) {
  if(reset) {
    level.ztron.var_6fdc39ee25e5365e = [];
  }

  foreach(entry in level.ztron.var_e0307192a35a7cb7) {
    if(entry.var_4260c6a09331d4c6 == -1) {
      continue;
    }

    if(entry.var_4260c6a09331d4c6 <= roundnumber) {
      var_d91670033bbce75 = function_96eea0d09d5640d1(entry.name);

      if(!isDefined(level.ztron.var_fa3d366b636efdb1) || !arraycontains(level.ztron.var_fa3d366b636efdb1, var_d91670033bbce75)) {
        function_16b9e1ff92e4fb4(var_d91670033bbce75);
      }
    }
  }
}

function function_15d12af6ebc93bf0(roundnumber) {
  foreach(entry in level.ztron.var_e0307192a35a7cb7) {
    if(entry.var_4260c6a09331d4c6 > roundnumber || entry.var_4260c6a09331d4c6 == -1) {
      var_d91670033bbce75 = function_96eea0d09d5640d1(entry.name);
      function_13596b7af6f5a4b5(var_d91670033bbce75);
    }
  }
}

function function_c432c192a10985ad(enemyname) {
  if(!isDefined(level.ztron.var_fa3d366b636efdb1)) {
    level.ztron.var_fa3d366b636efdb1 = [];
  }

  var_d91670033bbce75 = function_96eea0d09d5640d1(enemyname);

  if(function_13596b7af6f5a4b5(var_d91670033bbce75)) {
    level.ztron.var_fa3d366b636efdb1[level.ztron.var_fa3d366b636efdb1.size] = var_d91670033bbce75;
  }
}

function function_103f4348c83c32ce(enemyname) {
  var_d91670033bbce75 = function_96eea0d09d5640d1(enemyname);

  if(isDefined(level.ztron.var_fa3d366b636efdb1) && arraycontains(level.ztron.var_fa3d366b636efdb1, var_d91670033bbce75)) {
    level.ztron.var_fa3d366b636efdb1 = arrayremove(level.ztron.var_fa3d366b636efdb1, var_d91670033bbce75);
  }
}

function function_2f739d85a1ff88c0() {
  level.ztron.var_fa3d366b636efdb1 = [];
}

function debug_spawnai(params) {
  enemyname = params[0];
  var_d91670033bbce75 = function_96eea0d09d5640d1(enemyname);
  function_77e1bf43b991b4a(var_d91670033bbce75, 1, level.players[0].origin, 0, undefined, undefined, undefined, level.ztron.var_9b6f9b0f3846ad94, undefined, undefined, 1, 1);
}

function function_96eea0d09d5640d1(name) {
  foreach(def in level.ztron.var_e0307192a35a7cb7) {
    if(def.name === name) {
      return def;
    }
  }
}

function function_4fc9fecf51ad535(var_71c2b26838e90f44, count = 10, targetpoint, radius = 0, Generator, enemy, var_837ef02ca13b47bb, arena, groupid, var_94e75dccfe9c1c17) {
  queueitem = spawnStruct();
  queueitem.var_71c2b26838e90f44 = var_71c2b26838e90f44;
  queueitem.targetpoint = targetpoint;
  queueitem.radius = radius;
  queueitem.count = count;
  queueitem.enemy = enemy;
  queueitem.notifyent = var_837ef02ca13b47bb;
  queueitem.groupid = groupid;

  if(var_94e75dccfe9c1c17 != -1) {
    queueitem.var_ec438927b354793 = (var_94e75dccfe9c1c17 ?? gettime()) + 3000;
  }

  queueitem.arena = arena;

  if(!isDefined(arena) && !isDefined(level.ztron.var_6982ad00d2d1cb13) && namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1) {
    queueitem.arena = level.ztron.var_9b6f9b0f3846ad94;
  }

  return queueitem;
}

function function_77e1bf43b991b4a(var_71c2b26838e90f44, count = 10, targetpoint, radius = 0, Generator, enemy, var_837ef02ca13b47bb, arena, groupid, var_94e75dccfe9c1c17, var_4ab1eeb47f326f98 = 0, var_4d9f7c49b149f28d = 0, var_ae273b54cc493f32 = 0) {
  queueitem = function_4fc9fecf51ad535(var_71c2b26838e90f44, count, targetpoint, radius, Generator, enemy, var_837ef02ca13b47bb, arena, groupid, var_94e75dccfe9c1c17);
  ai = spawnai(queueitem, targetpoint, var_4ab1eeb47f326f98, var_4d9f7c49b149f28d);

  if(!isDefined(ai) && var_ae273b54cc493f32) {
    queueitem = function_4fc9fecf51ad535(level.ztron.var_f1b94257edbb1edf, count, targetpoint, radius, Generator, enemy, var_837ef02ca13b47bb, arena, groupid, var_94e75dccfe9c1c17);
    ai = spawnai(queueitem, targetpoint, var_4ab1eeb47f326f98, var_4d9f7c49b149f28d);
  }

  return ai;
}

function spawnai(spawnparams, spawnloc, var_4ab1eeb47f326f98 = 0, var_4d9f7c49b149f28d = 0) {
  ai = function_acee91c445fafd29(spawnparams.var_71c2b26838e90f44, spawnloc, spawnparams.enemy, undefined, var_4ab1eeb47f326f98, var_4d9f7c49b149f28d);

  if(isDefined(ai)) {
    namespace_af7c1b586821776b::function_e8706d29bfd056a0(spawnparams.var_71c2b26838e90f44.name);
  }

  return ai;
}

function function_565c759a8777bc7d(var_71c2b26838e90f44, var_51af43b13e132766, enemy, target) {
  if(!isDefined(self.ztron)) {
    self.ztron = spawnStruct();
  }

  self.ztron.var_71c2b26838e90f44 = var_71c2b26838e90f44;
  self.ztron.var_631a5627981088b5 = var_51af43b13e132766;
  self.target = target;

  if(isDefined(enemy) && !enemy.ignoreme && !namespace_5dacfe5e65973b06::function_baf22e7b5779b533(enemy)) {
    if(issentient(enemy)) {
      self.favoriteenemy = enemy;
    }

    self getenemyinfo(enemy);
  }

  self.var_e404556cbd0d36fd = &function_2d459ce49ce8b45e;
  initfunc = var_71c2b26838e90f44.initfunc;

  if(!isDefined(initfunc)) {
    initfunc = &namespace_716664f8e46a5c3f::function_3ae4286f85e2ef9e;
  }

  self[[initfunc]]();
  self.var_e0cbcec366dd1e8a = 1;

  if(isDefined(self.spawnloc)) {
    if(isai(self)) {
      self forceteleport(self.spawnloc.origin, self.spawnloc.angles);
    }
  }

  if(isDefined(var_71c2b26838e90f44.thinkFunc)) {
    self thread[[var_71c2b26838e90f44.thinkFunc]]();
  }

  thread function_97502c6f84e8e8af();
}

function function_97502c6f84e8e8af() {
  self endon(#"death");
  level utility::flag_wait("ztron_game_is_over");
  self setlookatpos((0, 0, 0));
}

function function_acee91c445fafd29(var_71c2b26838e90f44, var_51af43b13e132766, enemy, target, var_4ab1eeb47f326f98 = 0, var_4d9f7c49b149f28d = 0, var_ec53a18db3e4e78c = 0) {
  if(!isDefined(var_71c2b26838e90f44)) {
    assertmsg("<dev string:x3f>");
    return;
  }

  if(!var_4ab1eeb47f326f98) {
    if(!namespace_716664f8e46a5c3f::function_89146abeaa5fc021(var_71c2b26838e90f44)) {
      return;
    }
  }

  if(var_71c2b26838e90f44.var_d135f928b19777ae < 100 && !var_4d9f7c49b149f28d) {
    chance = var_71c2b26838e90f44.var_d135f928b19777ae;

    if([[var_71c2b26838e90f44.var_819742026172c51]](chance) == 0) {
      return;
    }

    if(var_71c2b26838e90f44.cooldownms > 0 && namespace_716664f8e46a5c3f::function_8e7da9909f1b2e92(var_71c2b26838e90f44)) {
      return;
    }
  }

  angles = (0, 0, 0);

  if(isDefined(enemy)) {
    angles = vectortoangles(enemy.origin - var_51af43b13e132766);
  }

  ai = agent_manager::spawn_agent(var_71c2b26838e90f44.subclass, var_51af43b13e132766, angles, zm_utility::function_bd2c15d9f0354e97());

  if(isDefined(ai)) {
    if(var_71c2b26838e90f44.cooldownms) {
      var_71c2b26838e90f44.var_c741bb4a0e1a028f = gettime() + var_71c2b26838e90f44.cooldownms + randomintrange(0, var_71c2b26838e90f44.var_768612c84c1769ce);
    }

    ai.var_71c2b26838e90f44 = var_71c2b26838e90f44;

    if(var_ec53a18db3e4e78c) {
      ai.var_ec53a18db3e4e78c = var_51af43b13e132766;
    }

    ai function_565c759a8777bc7d(var_71c2b26838e90f44, var_51af43b13e132766, enemy, target);
  }

  return ai;
}

function private is_explosive_damage(smeansofdeath, weapon) {
  if(smeansofdeath == "MOD_EXPLOSIVE" || smeansofdeath == "MOD_EXPLOSIVE_BULLET" || smeansofdeath == "MOD_GRENADE" || smeansofdeath == "MOD_GRENADE_SPLASH" || smeansofdeath == "MOD_PROJECTILE_SPLASH") {
    return true;
  }

  if(isDefined(weapon)) {
    if(weapon.basenamehash == % "sat_la_ztronpable3_mp") {
      return true;
    }

    if(weapon.basenamehash == % "sat_la_ztronwarmachine_mp") {
      return true;
    }
  }

  return false;
}

function function_2d459ce49ce8b45e(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_6e998899533df3cf) {
  time = gettime();
  playerattacker = namespace_52aba2f352ef9408::function_da4039e4c338f818(eattacker);
  idamage = eattacker.meleedamage ?? idamage;

  if(isDefined(objweapon) && issubstr(objweapon.basename, "fated_chicken")) {
    if(eattacker namespace_8ab6993a2b4bab2::function_c93d5c389d532c34(3, 4) || eattacker.ztron.var_2588c7465d7536b2 & 549755813888) {
      idamage = int(idamage * 1.35);
    }
  }

  if(isPlayer(eattacker) && sweapon.basenamehash != % "none") {
    if(sweapon.basenamehash == % "energy_mine" && !self.ztron.boss && self.ztron.Basic) {
      self.forceannihilate = 1;
      idamage = self.health;
    }

    if(sweapon.basenamehash == % "mary_paris_zm" && !self.ztron.boss && self.ztron.Basic) {
      idamage = self.health;
    }

    if(sweapon.basenamehash == % "dark_flare_zm" && !self.ztron.boss && self.ztron.Basic) {
      self.forceannihilate = 1;
      idamage = self.health;
    }

    if(sweapon.basenamehash == % "sat_remote_robot_arm_gun_mp_ztron") {
      if(!self.ztron.boss) {
        idamage = 250;

        if(self.ztron.Basic) {
          roll = randomint(100);

          if(roll < 25) {
            self.forceannihilate = 1;
            idamage = self.health;
          } else if(roll < 75) {
            if(!zombie_knockdown::function_19d6107cb6bdff5c()) {
              zombie_knockdown::function_6fc167d4a3590991(vpoint, 500, 40);
            }

            namespace_388683a08a841bc8::function_eefebf1b1fc7b2ce(self, idamage);
            namespace_388683a08a841bc8::function_31e05ef5fc91bb69(self, eattacker);
            thread namespace_52aba2f352ef9408::function_ea0a0be5c5468c48(randomint(8) + 1);
          }
        }
      } else {
        idamage = 125;
      }
    } else if(sweapon.basenamehash == % "sat_la_mutant_injection_cannon_mp") {
      idamage = 1000;
    } else {
      if(!eattacker namespace_8ab6993a2b4bab2::function_6fcf7828e56ddf78(1)) {
        if(eattacker.ztron.var_2588c7465d7536b2 & 8388608 && is_explosive_damage(smeansofdeath, sweapon)) {
          idamage = int(idamage * 1.25);
        }
      }

      if(sweapon.basenamehash == % "sat_lm_ztronlmg_mp") {
        if(eattacker.ztron.var_2588c7465d7536b2 & 16777216) {
          idamage = int(idamage * 1.15);
        }

        if(eattacker.ztron.var_2588c7465d7536b2 & 33554432) {
          idamage = int(idamage * 1.15);
        }
      }

      if(eattacker.ztron.var_2588c7465d7536b2 & 131072) {
        idamage = int(idamage * 1.25);
      }

      if(eattacker namespace_8ab6993a2b4bab2::function_c93d5c389d532c34(1, 2) && sweapon.basenamehash == % "sat_lm_ztrondeathmachine_mp") {
        idamage = int(idamage * 1.3);
      }

      if(eattacker.ztron.var_2588c7465d7536b2 & 34359738368 && sweapon.basenamehash == % "sat_lm_ztrondeathmachine_mp") {
        idamage = int(idamage * 1.3);
      }

      idamage = int(idamage * (1 + 0.05 * namespace_4f98d1d7dc3196d::function_996793ae2b9b6a3c(eattacker, "deadshot")));
    }
  }

  damage_multiplier = 1;

  if(isDefined(eattacker.damage_multiplier)) {
    damage_multiplier = eattacker.damage_multiplier;
  }

  if(isDefined(einflictor.damage_multiplier)) {
    damage_multiplier = einflictor.damage_multiplier;
  }

  if(damage_multiplier != 1) {
    idamage = int(idamage * damage_multiplier);
  }

  if(idamage >= self.health) {
    var_4cad834b06fa1d32 = self.forceannihilate;
  }

  if(isDefined(playerattacker)) {
    if(isDefined(playerattacker.ztron.var_6665afa32a182ee0)) {
      if(time < playerattacker.ztron.var_6665afa32a182ee0) {
        var_4cad834b06fa1d32 = 1;

        if(self.lifecount) {
          self.lifecount = 0;
        }
      } else {
        playerattacker.ztron.var_6665afa32a182ee0 = undefined;
      }
    }

    if(self.var_cb7d26c0b717bb94 || self.team == playerattacker.team) {
      return 0;
    }
  }

  dmg_struct = zombie_damage::function_a587aa40426102e2(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon);
  element = zombie_damage::get_element(dmg_struct.objweapon, dmg_struct.eattacker, dmg_struct.smeansofdeath);

  if(smeansofdeath == "MOD_RIFLE_BULLET" && isDefined(element) && !self.elementalweakness[element]) {
    element = "none";
  }

  dmg_struct.var_c564b7ec296fdcad = 1;
  zombie_damage::function_4c0271ca813287de(dmg_struct);
  zombie_damage::function_465118f4b59b23c5(dmg_struct);
  zombie_damage::function_1f965cbbc7f5d5e7(dmg_struct);
  function_639314bda2a9f068(dmg_struct);
  function_5a809bd8d74f9fa0(dmg_struct);
  function_a0c9f833dce0bf81(dmg_struct);

  if(eattacker.var_184c25daff35740e) {
    dmg_struct.idamage = 0;
    dmg_struct.var_c564b7ec296fdcad = 0;
  }

  if(element != "none") {
    dmg_struct.idamage = int(dmg_struct.idamage * 1.5);
  }

  completeweaponname = getcompleteweaponname(sweapon);

  if((function_ec5e321fe43d2fc(sweapon) || var_4cad834b06fa1d32) && !self.ztron.boss) {
    dmg_struct.idamage = int(self.maxhealth + 187);
    self.forceannihilate = 1;
  } else if(isDefined(level.ztron.var_de9d5d7398c6e43f[completeweaponname])) {
    var_144715c1d1d7d00c = level[[level.ztron.var_de9d5d7398c6e43f[completeweaponname]]](self, dmg_struct.idamage, eattacker, vdir, vpoint, smeansofdeath, sweapon);

    if(isDefined(var_144715c1d1d7d00c)) {
      dmg_struct.idamage += int(var_144715c1d1d7d00c);
    }
  }

  dmg_struct.idamage = dmg_struct.idamage >= self.health ? self.health : dmg_struct.idamage;
  var_f884e9570e57e971 = playerattacker;

  if(!isDefined(var_f884e9570e57e971)) {
    if(isPlayer(self.target)) {
      var_f884e9570e57e971 = self.target;
    }

    if(!isDefined(var_f884e9570e57e971)) {
      var_f884e9570e57e971 = namespace_5dacfe5e65973b06::function_55e798aacb02a82f(self.origin);
    }
  }

  if(isDefined(var_f884e9570e57e971) && var_f884e9570e57e971 isconnected() && dmg_struct.var_c564b7ec296fdcad && !self.var_a436a6789de5017c) {
    var_82f3e5d16cf998d7 = vpoint;

    if(!isDefined(vpoint) || distancesquared(self.origin, vpoint) > squared(128)) {
      var_82f3e5d16cf998d7 = self.origin + (0, 0, 32);
    }

    namespace_52aba2f352ef9408::function_eb8ba16055d6da7c(var_f884e9570e57e971, self, shitloc, smeansofdeath, sweapon, dmg_struct.idamage, var_82f3e5d16cf998d7, undefined, element, 0, dmg_struct.var_4f9d5587bf9a2b1e, undefined, level.var_de79f65048631206[element]);
  }

  if(isPlayer(playerattacker) && level.gametypebundle.var_451ef421f1fcc5ad) {
    ammo_mod::function_2b3d663bec0b9154(dmg_struct);
  }

  callback::callback("on_zombie_ai_damaged", dmg_struct);
  self.lastattacker = eattacker;
  self.lastdamagedtime = time;
  return int(dmg_struct.idamage);
}

function function_a0c9f833dce0bf81(dmg_struct) {
  if(self.ztron.boss && dmg_struct.idamage > 1000) {
    dmg_struct.idamage = 1000;
  }
}

function function_639314bda2a9f068(dmg_struct) {
  if(self.ztron.boss && (!isDefined(dmg_struct.eattacker) || dmg_struct.eattacker vehicle::ishelicopter())) {
    dmg_struct.idamage = 0;
    dmg_struct.var_c564b7ec296fdcad = 0;
  }

  if(!self.nogib && isDefined(dmg_struct.eattacker) && dmg_struct.eattacker vehicle::ishelicopter() && dmg_struct.smeansofdeath == "MOD_CRUSH") {
    namespace_b76ff2659823e89d::dismember_head(1);
  }
}

function function_5a809bd8d74f9fa0(dmg_struct) {
  if(self.ztron.boss && (!isDefined(dmg_struct.eattacker) || dmg_struct.eattacker vehicle::is_tank()) && dmg_struct.smeansofdeath == "MOD_CRUSH") {
    dmg_struct.idamage = 0;
    dmg_struct.var_c564b7ec296fdcad = 0;
  }
}

function function_72a544a5053399fb(enemyref) {
  if(isDefined(level.ztron.var_70fb254606790691) && isDefined(level.ztron.var_70fb254606790691[enemyref])) {
    return level.ztron.var_70fb254606790691[enemyref];
  }

  foreach(def in level.ztron.slayer.var_59862ae09b8060ab) {
    if(def.enemyref == enemyref && isDefined(def.tipref)) {
      return def.tipref;
    }
  }
}

function function_35cd7cda9fbadf39(enemyref, tipref) {
  if(!isDefined(level.ztron.var_70fb254606790691)) {
    level.ztron.var_70fb254606790691 = [];
  }

  level.ztron.var_70fb254606790691[enemyref] = tipref;
}