/********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\ammomods\lightray.gsc
********************************************/

#using script_169d47bdecd29782;
#using script_16ea1b94f0f381b3;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\playerhealth;

#namespace lightray;

function private autoexec __init__system__() {
  system::register("lightray", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_afed3976eb476479();
}

function function_afed3976eb476479() {
  if(!level.var_63141d9a04f77f16) {
    return;
  }

  level endon(#"game_ended");
  level.var_8e1b84ead3b0ff5 = [];
  var_a024721d5bed90ce = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["lightray"];

  if(!isDefined(var_a024721d5bed90ce)) {
    return;
  }

  level._effect["lightray_orb_proc_vfx"] = loadfxasset(var_a024721d5bed90ce.var_9005722bd19e7d91);
  utility::flag_wait("ammo_mods_ready");

  if(!isDefined(level.var_519f0369159ef5a)) {
    level.var_519f0369159ef5a = [];
  }

  if(!isDefined(level.var_85adceac3c2d4598)) {
    level.var_85adceac3c2d4598 = [];
  }

  procpercent = var_a024721d5bed90ce.procpercent;
  var_a3e31d9c9d0c8ca6 = var_a024721d5bed90ce.var_9225566c1a61c6ca;
  cooldownentity = var_a024721d5bed90ce.cooldownentity;
  cooldownattacker = var_a024721d5bed90ce.cooldownattacker;
  cooldownglobal = var_a024721d5bed90ce.cooldownglobal;
  var_92c00cb857963986 = var_a024721d5bed90ce.occursondeath;
  var_2d38a15555828531 = var_a024721d5bed90ce.var_2d38a15555828531 ?? "";
  var_1c73b60ea00808df = var_a024721d5bed90ce.var_1c73b60ea00808df ?? "";
  element = var_a024721d5bed90ce.element;
  ammo_mod::function_6375ba921e1ad6ed("lightray", var_a024721d5bed90ce.id ?? 7, procpercent, var_a3e31d9c9d0c8ca6, cooldownentity, cooldownattacker, cooldownglobal, var_92c00cb857963986, &function_9a8b7cf7a04bce0a, var_2d38a15555828531, var_1c73b60ea00808df, &function_5c1d9e478c1acac4, element);
  playerhealth::function_d7d82c8b22e0a4fe(&function_ab66c108a87bd1f7);
  level.lightray_damage_throttle = throttle::throttle_initialize("lightray_damage_throttle");
  utility::registersharedfunc(#"lightray", #"hash_c333c3a1e7aa8b2d", &function_1ffa747c8a87b592);
  utility::flag_set("lightray_ready");

  level thread function_e0986ef747639fe3();
}

function function_939364b3082f1a07(func) {
  if(!isDefined(level.var_519f0369159ef5a)) {
    level.var_519f0369159ef5a = [];
  }

  level.var_519f0369159ef5a[level.var_519f0369159ef5a.size] = func;
}

function function_163c462ac0112d19(func) {
  if(!isDefined(level.var_85adceac3c2d4598)) {
    level.var_85adceac3c2d4598 = [];
  }

  level.var_85adceac3c2d4598[level.var_85adceac3c2d4598.size] = func;
}

function function_5c1d9e478c1acac4() {
  if(level.ammo_mods["lightray"].var_619b827d8f50a2bf[self.basearchetype]) {
    return false;
  }

  if(self.var_66f3cbed3259b86f || !ispointonnavmesh(self.origin)) {
    return false;
  }

  if(!isDefined(level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["lightray"])) {
    return false;
  }

  var_b9c254de6e2289f = utility::callsharedfunc(#"zombie", #"hash_bad01cbc996e3dba", self.origin);

  if(isDefined(var_b9c254de6e2289f) && !var_b9c254de6e2289f) {
    return false;
  }

  if(isDefined(self.var_24f0936e5c7c45bc)) {
    var_8da9dbcebe81f45a = [[self.var_24f0936e5c7c45bc]]();

    if(!var_8da9dbcebe81f45a) {
      return false;
    }
  }

  foreach(var_511d306b51d343a2 in level.var_85adceac3c2d4598) {
    if(![[var_511d306b51d343a2]]()) {
      return false;
    }
  }

  return true;
}

function function_9a8b7cf7a04bce0a(var_496ddc075f150eb2) {
  death = var_496ddc075f150eb2.death;
  attacker = var_496ddc075f150eb2.attacker;
  mod = var_496ddc075f150eb2.mod;
  sweapon = var_496ddc075f150eb2.sweapon;
  vpoint = var_496ddc075f150eb2.vpoint;
  shitloc = var_496ddc075f150eb2.shitloc;
  modelindex = var_496ddc075f150eb2.modelindex;

  if(level.var_519f0369159ef5a.size > 0) {
    foreach(var_511d306b51d343a2 in level.var_519f0369159ef5a) {
      [[var_511d306b51d343a2]](death, attacker, mod, sweapon, vpoint, shitloc, modelindex);
    }

    return;
  }

  function_1ffa747c8a87b592(death, attacker, mod, sweapon, vpoint, shitloc, modelindex);
}

function function_1ffa747c8a87b592(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_571f9ead03bab01 = 0, var_9f3ca9dcada2e0ef = 0, var_e0efbf29b9f2961d, ignorelaststand, desiredteam) {
  ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();
  var_6dd5668d17e3ceaf = ai_tier == 3;
  var_e1ef465cb063fa35 = isPlayer(attacker) && attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"lightray_big_game");

  if(!isDefined(level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["lightray"])) {
    return;
  }

  if(!isDefined(self)) {
    return;
  }

  if(var_9f3ca9dcada2e0ef) {
    var_e1ef465cb063fa35 = 0;
  }

  if(!isPlayer(attacker) || var_6dd5668d17e3ceaf && !var_e1ef465cb063fa35) {
    return;
  }

  var_c0f04f3d44cf98f7 = function_9b135de478dfb1b6(attacker);
  utility::function_7c10ea82c1e305b8("lightray_fx", "on");
  utility::delaythreadendon(1, "death", &utility::function_7c10ea82c1e305b8, "lightray_fx", "off");

  if(!isDefined(vpoint)) {
    vpoint = self.origin;
  }

  v_offset = (0, 0, 16);
  v_landing = getgroundposition(vpoint + (0, 0, 2), 4, 320, 16) + v_offset;
  thread function_9c8ebf8544e749c5(vpoint, self.angles, attacker, sweapon, vpoint, shitloc, v_landing, var_571f9ead03bab01, var_9f3ca9dcada2e0ef, var_e0efbf29b9f2961d, ignorelaststand, desiredteam);

  if(var_6dd5668d17e3ceaf && var_e1ef465cb063fa35) {
    var_aff4fbb07bd4a4c3 = level.zombie_augments[#"lightray_big_game"].var_7e820c33499c7f26 ?? 3;

    if(var_c0f04f3d44cf98f7) {
      var_aff4fbb07bd4a4c3 += level.zombie_augments[#"lightray_mitosis"].var_44d8839448ec73e5 ?? 1;
    }

    var_9ecdc016dfd72c15 = 125;
  } else if(var_c0f04f3d44cf98f7) {
    var_aff4fbb07bd4a4c3 = level.zombie_augments[#"lightray_mitosis"].var_44d8839448ec73e5 ?? 1;
    var_9ecdc016dfd72c15 = 80;
  }

  if(var_aff4fbb07bd4a4c3 > 0) {
    var_10bb1ba4c77832af = math::function_2f40252ef1a28501(v_landing, var_9ecdc016dfd72c15, var_aff4fbb07bd4a4c3 * 2, self.angles[1], 1);
    var_10bb1ba4c77832af = arrayrandomize(var_10bb1ba4c77832af);

    for(i = 0; i < var_aff4fbb07bd4a4c3; i++) {
      v_landing = var_10bb1ba4c77832af[i];

      if(!ispointonnavmesh(v_landing)) {
        v_landing = getclosestpointonnavmesh(v_landing) ?? self.origin;
        var_c532c86b092e5c8d = getrandomnavpoints(v_landing, 64, 10);
        v_landing = utility::array_random(var_c532c86b092e5c8d) ?? self.origin;
        v_landing = getgroundposition(v_landing + (0, 0, 2), 4, 320, 16) + v_offset;
      }

      thread function_9c8ebf8544e749c5(vpoint, self.angles, attacker, sweapon, vpoint, shitloc, v_landing, var_571f9ead03bab01, var_9f3ca9dcada2e0ef, 1);
    }
  }
}

function private function_9b135de478dfb1b6(attacker) {
  if(!isDefined(level.zombie_augments[#"lightray_mitosis"])) {
    return false;
  }

  var_729add1ebed1ac88 = isPlayer(attacker) && attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"lightray_mitosis");
  var_eea5b0071268d6e4 = level.zombie_augments[#"lightray_mitosis"].var_97eae1b172a042da ?? 50;

  if(var_729add1ebed1ac88 && utility::percent_chance(var_eea5b0071268d6e4)) {
    return true;
  }

  return false;
}

function private function_4d272dd038f5eba2(origin, v_landing) {
  if(isDefined(v_landing)) {
    self endon(#"death");
    var_aff3d5a71c72c13d = 500;
    gravity = getdvarfloat(@ "bg_gravity", 0) * -1;
    dist = distance(origin, v_landing);
    time = max(dist / var_aff3d5a71c72c13d, 0.5);
    delta = v_landing - origin;
    drop = 0.5 * gravity * time * time;
    velocity = (delta[0] / time, delta[1] / time, (delta[2] - drop) / time);
    self movegravity(velocity, time);
    wait time;
    self moveTo(v_landing, 0.25);
  }
}

function private function_9c8ebf8544e749c5(origin, angles, attacker, sweapon, vpoint, shitloc, v_landing, var_571f9ead03bab01 = 0, var_9f3ca9dcada2e0ef = 0, var_9a26c2107e14fedb, ignorelaststand, desiredteam) {
  scriptable = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["lightray"].var_65e0d6eacd0dca9c;
  var_86ca1f938dc10140 = spawnscriptable(scriptable, origin, angles);
  var_86ca1f938dc10140.e_mover = utility::spawn_model("tag_origin", origin, angles);
  utility::callsharedfunc(#"jetgun", #"hash_f5c28d458e95c1fc", var_86ca1f938dc10140.e_mover);
  waitframe();
  var_86ca1f938dc10140 utility::scriptable_setparententity(var_86ca1f938dc10140.e_mover);
  var_86ca1f938dc10140.owner = attacker;
  var_d59cd2c32ab310c5 = undefined;
  var_86ca1f938dc10140.e_mover thread function_4d272dd038f5eba2(origin, v_landing);
  var_86ca1f938dc10140 endon(#"hash_1688190be800abe0");

  if(level.var_8e1b84ead3b0ff5.size >= 16) {
    var_f6e41da71382fca8 = level.var_8e1b84ead3b0ff5[0];
    level.var_8e1b84ead3b0ff5 = arrayremove(level.var_8e1b84ead3b0ff5, var_f6e41da71382fca8);
    var_f6e41da71382fca8 function_9b2873b3f6e6a440();
  }

  var_dc58879cfee40e71 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["lightray"].ammomodduration;

  if(!var_9f3ca9dcada2e0ef) {
    if(attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"lightray_longer_life")) {
      var_dc58879cfee40e71 += var_dc58879cfee40e71 * (level.zombie_augments[#"lightray_longer_life"].var_c558c77e31f23192 ?? 0.15);
    }
  }

  var_9556e171797927e7 = gettime() + utility::function_4b74c15943231980(var_dc58879cfee40e71);
  var_86ca1f938dc10140.n_time_left = var_dc58879cfee40e71;
  level.var_8e1b84ead3b0ff5[level.var_8e1b84ead3b0ff5.size] = var_86ca1f938dc10140;
  utility::callsharedfunc(#"jetgun", #"hash_f5c28d458e95c1fc", var_86ca1f938dc10140.e_mover);

  if(isalive(self) && !var_9a26c2107e14fedb) {
    ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();

    if(ai_tier) {
      switch (ai_tier) {
        case 1:
          var_da0f07c1090c50d4 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["lightray"].var_a9ad3c62dfcc8a47;
          break;
        case 2:
          var_da0f07c1090c50d4 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["lightray"].var_51d66b79243599fd;
          break;
        case 3:
          var_da0f07c1090c50d4 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["lightray"].var_1f56a5bf31d3ae89;
          break;
        default:
          break;
      }

      if(isDefined(var_da0f07c1090c50d4)) {
        var_9b6b45a8209e52b8 = level.gametypebundle.var_e039e3d3a8e46ee6 ?? "health_zombie_base";
        n_round = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
        var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_bb9b98eb7368a15a(var_9b6b45a8209e52b8, n_round);
        n_damage = var_1a1c333cb875e7e1 * var_da0f07c1090c50d4;
        function_7d2ed88e3e2bee8d(n_damage);
        self dodamage(n_damage, vpoint, attacker, var_86ca1f938dc10140, "MOD_ELEMENTAL_LIGHT", sweapon, "torso_upper", undefined, 65536);
      }
    } else if(self.type != "zombie") {
      function_7d2ed88e3e2bee8d(self.health);
      self dodamage(self.health, vpoint, attacker, var_86ca1f938dc10140, "MOD_ELEMENTAL_LIGHT", sweapon, "torso_upper", undefined, 65536);
    }
  }

  var_86ca1f938dc10140 utility::function_7c10ea82c1e305b8("orb", "on");
  var_86ca1f938dc10140.var_2f18597e47853914 = 0;
  var_550bb8ffb0baf9da = var_571f9ead03bab01 || !var_9f3ca9dcada2e0ef && attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"lightray_antibiotic");
  var_21a5c1a57192d5a5 = !var_9f3ca9dcada2e0ef && attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"lightray_express_remedy");
  var_601ec4817c239d72 = 0;

  while(isDefined(var_86ca1f938dc10140) && var_86ca1f938dc10140.n_time_left > 0) {
    if(var_550bb8ffb0baf9da && (!isDefined(var_86ca1f938dc10140.var_85ac8bafd14ecd58) || gettime() >= var_86ca1f938dc10140.var_85ac8bafd14ecd58 + 1000)) {
      var_89c43704d2af425e = 0;
      a_ai = getaiarrayinradius(var_86ca1f938dc10140.origin, 60, level.var_ece703e3d116381c);

      foreach(ai in a_ai) {
        if(isalive(ai)) {
          var_89c43704d2af425e = 1;
          ai thread function_31ae164767bfbbbf(var_86ca1f938dc10140, attacker, sweapon);
        }
      }

      if(var_89c43704d2af425e) {
        var_86ca1f938dc10140.n_time_left -= level.zombie_augments[#"lightray_antibiotic"].var_1c860cf3ff67aaf3 ?? 5;
        var_86ca1f938dc10140.var_85ac8bafd14ecd58 = gettime();
      }
    }

    if(!isDefined(var_86ca1f938dc10140.var_5e61b70591153ed5)) {
      var_86ca1f938dc10140.var_5e61b70591153ed5 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["lightray"].var_a225d81c3bcf601d ?? 0;

      if(var_21a5c1a57192d5a5) {
        var_86ca1f938dc10140.var_5e61b70591153ed5 += var_86ca1f938dc10140.var_5e61b70591153ed5 * (level.zombie_augments[#"lightray_express_remedy"].var_d88a0f7b896341f ?? 0.5);
      }
    }

    if(isDefined(var_d59cd2c32ab310c5)) {
      var_a973697b8fe90e80 = level.players;
    } else {
      var_a973697b8fe90e80 = getplayersinradius(var_86ca1f938dc10140.origin, var_86ca1f938dc10140.var_5e61b70591153ed5, undefined, ignorelaststand, undefined, desiredteam);
      var_a973697b8fe90e80 = utility::get_array_of_closest(var_86ca1f938dc10140.origin, var_a973697b8fe90e80);
    }

    var_2f8f8419c9ba51d3 = 0;

    foreach(player in var_a973697b8fe90e80) {
      if(isDefined(var_86ca1f938dc10140.e_mover) && (player function_95279a4aca686cac(var_86ca1f938dc10140) || isDefined(var_d59cd2c32ab310c5))) {
        v_destination = var_d59cd2c32ab310c5 ?? player getcentroid();
        var_d59cd2c32ab310c5 = undefined;
        vector_to_target = v_destination - var_86ca1f938dc10140.e_mover.origin;
        normal_vector = vectorNormalize(vector_to_target);
        move_distance = 350 * level.framedurationseconds;
        move_vector = move_distance * normal_vector;
        move_to_point = var_86ca1f938dc10140.e_mover.origin + move_vector;
        var_2f8f8419c9ba51d3 = 1;
        var_86ca1f938dc10140.e_mover moveTo(move_to_point, level.framedurationseconds);
        break;
      }
    }

    if(!var_2f8f8419c9ba51d3) {
      if(utility::issharedfuncdefined(#"zombie", #"hash_bad01cbc996e3dba")) {
        if(!ispointonnavmesh(var_86ca1f938dc10140.e_mover.origin) || !utility::callsharedfunc(#"zombie", #"hash_bad01cbc996e3dba", var_86ca1f938dc10140.e_mover.origin)) {
          a_alive_players = utility::get_alive_players();
          closest_player = utility::get_array_of_closest(var_86ca1f938dc10140.e_mover.origin, a_alive_players)[0];

          if(isDefined(closest_player.origin) && closest_player function_95279a4aca686cac(var_86ca1f938dc10140, 0)) {
            var_d59cd2c32ab310c5 = closest_player.origin + (0, 0, 36);
          }
        }
      } else if(!ispointonnavmesh(var_86ca1f938dc10140.e_mover.origin)) {
        a_alive_players = utility::get_alive_players();
        closest_player = utility::get_array_of_closest(var_86ca1f938dc10140.e_mover.origin, a_alive_players)[0];

        if(isDefined(closest_player.origin) && closest_player function_95279a4aca686cac(var_86ca1f938dc10140, 0)) {
          var_d59cd2c32ab310c5 = closest_player.origin + (0, 0, 36);
        }
      }
    }

    if(var_601ec4817c239d72) {
      break;
    }

    var_a973697b8fe90e80 = getplayersinradius(var_86ca1f938dc10140.origin, 80, undefined, 1);

    foreach(player in var_a973697b8fe90e80) {
      if(player function_95279a4aca686cac(var_86ca1f938dc10140, 1)) {
        player function_31df69b2634c978c(var_86ca1f938dc10140, self);
        var_601ec4817c239d72 = 1;
        break;
      }
    }

    if(var_601ec4817c239d72) {
      break;
    }

    if(!var_86ca1f938dc10140.var_2f18597e47853914 && var_86ca1f938dc10140.n_time_left <= 5) {
      var_86ca1f938dc10140.var_2f18597e47853914 = 1;
      var_86ca1f938dc10140 utility::function_7c10ea82c1e305b8("orb", "flicker");
    }

    wait level.framedurationseconds;

    if(!isDefined(var_86ca1f938dc10140)) {
      break;
    }

    var_86ca1f938dc10140.n_time_left -= level.framedurationseconds;
  }

  if(!isDefined(var_86ca1f938dc10140)) {
    return;
  }

  if(!var_601ec4817c239d72) {
    var_86ca1f938dc10140.n_time_left = 0;
    var_86ca1f938dc10140 utility::function_7c10ea82c1e305b8("orb", "off");
  }

  level.var_8e1b84ead3b0ff5 = arrayremove(level.var_8e1b84ead3b0ff5, var_86ca1f938dc10140);
  wait 1;

  if(var_86ca1f938dc10140) {
    var_86ca1f938dc10140 thread function_9b2873b3f6e6a440();
  }
}

function private function_9b2873b3f6e6a440() {
  if(isDefined(self.e_mover)) {
    self.e_mover delete();
  }

  self notify(#"hash_1688190be800abe0");
  self freescriptable();
}

function function_7d2ed88e3e2bee8d(damage) {
  var_508b8e476f4ac9a9 = self.health - damage < 1;

  if(var_508b8e476f4ac9a9) {
    self.var_e797f68de73ece4e = "_lray";
  }
}

function private function_31df69b2634c978c(var_86ca1f938dc10140, var_ce36d2cade262350) {
  if(var_86ca1f938dc10140.owner utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"lightray_booster_shot")) {
    var_8ab870567662310 = level.zombie_augments[#"lightray_booster_shot"].var_97d993a6b33a902a ?? 1;
    var_aac416b0e53fa0d1 = 1;
  } else {
    var_8ab870567662310 = 0;
  }

  var_2a7f7427cff52c34 = int(min(level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["lightray"].var_b26bd67489b7c45d, self.maxhealth - self.health));
  var_2a7f7427cff52c34 = int(max(var_8ab870567662310, var_2a7f7427cff52c34));

  if(var_86ca1f938dc10140.owner utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"lightray_extra_strength")) {
    var_de348803a1e9e6bc = level.zombie_augments[#"lightray_extra_strength"].var_a72745d39b35f512 ?? 0.25;
    var_2a7f7427cff52c34 += var_2a7f7427cff52c34 * var_de348803a1e9e6bc;

    if(var_aac416b0e53fa0d1) {
      var_2a7f7427cff52c34 = int(var_2a7f7427cff52c34);
    } else {
      var_2a7f7427cff52c34 = int(min(var_2a7f7427cff52c34, self.maxhealth - self.health));
    }
  }

  if(utility::issharedfuncdefined(#"zombie", #"hash_252104638def5b45")) {
    var_2a7f7427cff52c34 = var_86ca1f938dc10140.owner utility::callsharedfunc(#"zombie", #"hash_252104638def5b45");

    if(var_aac416b0e53fa0d1) {
      var_2a7f7427cff52c34 = int(var_2a7f7427cff52c34);
    } else {
      var_2a7f7427cff52c34 = int(min(var_2a7f7427cff52c34, self.maxhealth - self.health));
    }
  }

  if(var_aac416b0e53fa0d1) {
    utility::callsharedfunc(#"health", #"hash_291dc25cfb86af01", self, #"lightray_booster_shot", var_2a7f7427cff52c34);
  } else {
    self.health += var_2a7f7427cff52c34;
  }

  playerhealth::function_7d6457fb2e45f88c();
  var_86ca1f938dc10140 utility::function_7c10ea82c1e305b8("orb", "grabbed");
  thread function_417a16d0eab1737();
  callback::callback("lightray_healing", {
    #count: var_2a7f7427cff52c34
  });
  level thread battlechatter_mp::trysaylocalsound(self, #"bc_ammomod_lightray_heal");
  var_86ca1f938dc10140.e_mover.origin = self getcentroid();
  var_86ca1f938dc10140.e_mover linkTo(self, "J_Spine4", (0, 0, 0), (0, 0, 0));

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"lightray_dual_action")) {
    thread function_fab5777bc750b80c(var_86ca1f938dc10140);
  }

  params = {
    #var_b4935d32f8c1d806: var_2a7f7427cff52c34, #player: self
  };
  var_ce36d2cade262350 callback::callback(#"hash_a6fef0a8a142afb1", params);
}

function private function_fab5777bc750b80c(var_86ca1f938dc10140) {
  self notify(#"hash_a712626ed46d03d");
  self endon(#"hash_a712626ed46d03d");
  self endon(#"disconnect");
  n_timeout = level.zombie_augments[#"lightray_dual_action"].var_2934fa872dc2fd21 ?? 15;
  var_8d1b35eb859a53bd = n_timeout * 1000;
  playerhealth::function_fd91e6d94cab77e7(#"lightray_dual_action", 5, 1000);
  var_4e26a3aee3442097 = gettime() + var_8d1b35eb859a53bd;
  self.var_cca0c8973424675a["lightray"] = var_4e26a3aee3442097 / 1000;
  thread function_1eacff45d4749c9f(var_4e26a3aee3442097);
}

function private function_ab66c108a87bd1f7(healthperframe) {
  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"lightray_dual_action") && (self.var_891afbe3020a9caf || getdvarint(@ "hash_ed772581718ae81", 0))) {
    var_bae9e443204a668 = 1 + (level.zombie_augments[#"lightray_dual_action"].var_a7c750505b0db993 ?? 0.5);
    return var_bae9e443204a668;
  }
}

function private function_1eacff45d4749c9f(var_4e26a3aee3442097) {
  self notify(#"hash_68445f2ec9e1879b");
  self endon(#"hash_68445f2ec9e1879b");
  self endon(#"disconnect");
  self notify(#"hash_dd1c9db3d0d11163");
  self.var_891afbe3020a9caf = 1;
  utility::function_32b24db3127bff40("lightray_fx", "looping");

  while(var_4e26a3aee3442097 > gettime()) {
    var_77be3669189a4fe3 = (var_4e26a3aee3442097 - gettime()) / 1000;
    iprintlnbold("<dev string:x24>" + int(var_77be3669189a4fe3));

    wait 1;
  }

  utility::function_32b24db3127bff40("lightray_fx", "off");
  self.var_891afbe3020a9caf = undefined;
}

function private function_31ae164767bfbbbf(var_86ca1f938dc10140, attacker, sweapon) {
  self endon(#"death");
  var_86ca1f938dc10140 endon(#"hash_1688190be800abe0");
  throttle::throttle_wait_in_queue(level.lightray_damage_throttle, self);
  var_86ca1f938dc10140 thread function_611488cace9bf3fe(self);
  var_6e17851fda2e0314 = level.zombie_augments[#"lightray_antibiotic"].var_787e29310af8e9b4 ?? 0.5;
  round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
  zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
  n_damage = int(var_6e17851fda2e0314 * zombie_base_health);
  utility::ent_flag_set("lightray_damage");

  if(!isalive(self)) {
    return;
  }

  function_7d2ed88e3e2bee8d(n_damage);
  self dodamage(n_damage, var_86ca1f938dc10140.origin, attacker, var_86ca1f938dc10140, "MOD_ELEMENTAL_LIGHT", sweapon, "torso_upper", undefined, 1073807360);

  if(isalive(self)) {
    utility::ent_flag_clear("lightray_damage");
  }
}

function private function_611488cace9bf3fe(ai) {
  self endon(#"hash_1688190be800abe0");
  ai_tier = ai namespace_56c17948148b183f::function_feef09f91455fd5a();

  if(ai.subclass == "zombie_abom") {
    utility::function_7c10ea82c1e305b8("orb", "damage_ai_abom");
  } else if(ai_tier == 2 || ai_tier == 3) {
    utility::function_7c10ea82c1e305b8("orb", "damage_ai_general");
  } else {
    utility::function_7c10ea82c1e305b8("orb", "damage_ai_normal");
  }

  wait 0.5;

  if(self.var_2f18597e47853914) {
    utility::function_7c10ea82c1e305b8("orb", "flicker");
    return;
  }

  utility::function_7c10ea82c1e305b8("orb", "resume");
}

function private function_417a16d0eab1737() {
  self notify(#"hash_489e668a2cf365bf");
  self endon(#"hash_489e668a2cf365bf");
  self endon(#"disconnect", #"hash_dd1c9db3d0d11163");

  if(self.var_891afbe3020a9caf) {
    return;
  }

  if(utility::function_9f2c41c1dcc8c94("lightray_fx", "on")) {
    utility::function_7c10ea82c1e305b8("lightray_fx", "off");
    waitframe();
  }

  utility::function_7c10ea82c1e305b8("lightray_fx", "on");
  wait 2;
  utility::function_7c10ea82c1e305b8("lightray_fx", "off");
}

function private function_95279a4aca686cac(var_86ca1f938dc10140, var_1c4f15471a16fbe8 = 0) {
  if(var_1c4f15471a16fbe8 && distance(self getcentroid(), var_86ca1f938dc10140.origin) > 8) {
    return false;
  }

  if(self.team != var_86ca1f938dc10140.owner.team) {
    return false;
  }

  if(var_86ca1f938dc10140.owner && utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
    if(!level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](var_86ca1f938dc10140.owner, self)) {
      return false;
    }
  }

  if(getdvarint(@ "hash_bf8543d2afc9c3ab", 0)) {
    return true;
  }

  if(!isalive(self) || player::isinlaststand(self)) {
    return false;
  }

  var_d6c59b9aa651329 = 0;

  if(isarray(self.var_68e0e97561171104.var_26c23587d612a939)) {
    foreach(amount in self.var_68e0e97561171104.var_26c23587d612a939) {
      var_d6c59b9aa651329 += amount;
    }
  }

  if(var_d6c59b9aa651329 > 0 || self.health >= self.maxhealth && !utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"lightray_booster_shot")) {
    return false;
  }

  if(utility::ent_flag("disable_player_heal_items")) {
    return false;
  }

  return true;
}

function function_c30183685c5a8fe4() {
  foreach(player in level.players) {
    currentweapon = player getcurrentweapon();
    player ammo_mod::add_ammo_mod_to_weapon(currentweapon, "<dev string:x4c>");
    player iprintlnbold("<dev string:x55>");
  }
}

function function_e0986ef747639fe3() {
  devgui::function_9082edeb5db93280("<dev string:x6d>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7e>", "<dev string:x8d>", &function_c30183685c5a8fe4);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x9b>", "<dev string:xc1>", &function_e1c7fd18d75acc8c, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xd6>", "<dev string:x107>", &function_9c7b86a08cddc261);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x127>", "<dev string:x148>", &function_f8e6835ccd04843);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x15d>", "<dev string:x17d>", &function_a0999efa5f16e386);
  devgui::function_77df7fe7dd273e10();
}

function private function_f8e6835ccd04843() {
  foreach(orb in level.var_8e1b84ead3b0ff5) {
    orb.n_time_left = 5;
  }
}

function private function_a0999efa5f16e386() {
  foreach(orb in level.var_8e1b84ead3b0ff5) {
    orb.n_time_left = 0;
  }
}

function private function_9c7b86a08cddc261() {
  devgui::function_3f8a26ec96988e80("<dev string:x191>", @ "hash_bf8543d2afc9c3ab");
}

function private function_e1c7fd18d75acc8c() {
  while(true) {
    foreach(orb in level.var_8e1b84ead3b0ff5) {
      n_radius = orb.var_5e61b70591153ed5 ?? 0;
      print3d(orb.origin, "<dev string:x1a2>" + orb.n_time_left, (1, 1, 1), undefined, 0.25, undefined, 1);
      print3d(orb.origin + (0, 0, -10), "<dev string:x1b2>" + n_radius, (1, 1, 1), undefined, 0.25, undefined, 1);
      sphere(orb.origin, n_radius, (1, 1, 1));
    }

    waitframe();
  }
}

# /