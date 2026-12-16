/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_44c033c00a89e56d.gsc
**********************************************/

#using scripts\mp\zm\zm_player.gsc;
#using script_53600bb9c82cbdf2;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\scene;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_fd7b16d2452999a9;

function init() {
  level.var_c9376b589ea0723 = {
    #var_a77dd9179d5947ce: [], #var_4263a2b92c50534a: utility::getStruct("bossSceneScriptStruct03", "targetname"), #var_1ad2de468ef57426: getdvarfloat(@ "hash_660e6a5688b7c76d", 1), #var_34af534a44fc6cb3: getdvarfloat(@ "hash_3461d93fe778c818", 2000), #var_cdce276a7ff32799: getdvarfloat(@ "hash_35ed5cd5a44f40f2", 1.2), #var_ff7e074e8944592c: getdvarfloat(@ "hash_573aca5dd156b251", 0.65), #var_d550c1576ea0446c: getdvarfloat(@ "hash_bb912ba8e2a4a024", 0.025), #var_da3a1cbbe694b617: getdvarint(@ "hash_c9a783444c6258f1", 6), #var_d112281256b3bcf: getdvarint(@ "hash_1b14136b5038f93e", 500), #var_6ed34c49f5baf418: getdvarint(@ "hash_dd370e452af2d6a1", 100), #var_e7808d146759ba71: [], #var_e919bed0c1d0ed1b: self
  };
  function_edd5df38a4ef1fc6();
  level.var_c9376b589ea0723.var_7494bbcfdeaed567 = 7;
  level.var_c9376b589ea0723.var_168bc891d46f24b3 = 3;
  level.var_c9376b589ea0723.var_e61f2ced69f9205b = 22;
  level.var_c9376b589ea0723.var_3c87de4ec640d314 = 5;
  level.var_c9376b589ea0723.var_d11d424a9369b797 = 2.65;
  level.var_c9376b589ea0723.var_e832d321e15e67f = 0;
  level.var_c9376b589ea0723.var_9d5a610c1fd3e652 = undefined;
  level.var_c9376b589ea0723.is_on_cooldown = 0;
  level.var_c9376b589ea0723.var_ae778f64a9db94d7 = ["sat_zombie_virgil_runic_volley_attack_slowest": 200, "sat_zombie_virgil_runic_volley_attack_slow": 250, "sat_zombie_virgil_runic_volley_attack_fastest": 1200, "sat_zombie_virgil_runic_volley_attack_faster_no_splash": 750, "sat_zombie_virgil_runic_volley_attack_faster": 750, "sat_zombie_virgil_runic_volley_attack_fast_no_splash": 475, "sat_zombie_virgil_runic_volley_attack_fast": 475, "sat_zombie_virgil_runic_volley_attack": 400];
  thread function_f179ba56ce151b02();

  level thread function_eca6f67c041ae4d6();
}

function function_f49c3fd08787f8d3(var_5921dd34bcb941a6, var_91c9b1cde1166322) {
  level.var_c9376b589ea0723.var_a77dd9179d5947ce[var_5921dd34bcb941a6] = var_91c9b1cde1166322;
}

function private function_2af01f48b0ad3ba1(var_6099f064d2c90ca7 = 1) {
  level endon(#"game_ended");
  level.var_c9376b589ea0723.var_e919bed0c1d0ed1b endon(#"hash_7ffd9295d37efbf1", #"death");
  level.var_c9376b589ea0723.var_e919bed0c1d0ed1b utility::ent_flag_set("flag_virgil_attack_runic_volley");
  zombie_boss_virgil::function_a52f4e48df1c61e1(#"hash_3e0f3d3b3eb51b");
  level.var_c9376b589ea0723.var_4263a2b92c50534a scene::play(self, "virgil_runic_volley_intro");
  var_6099f064d2c90ca7 = var_6099f064d2c90ca7 == 1 ? var_6099f064d2c90ca7 : var_6099f064d2c90ca7 + 1;

  for(i = 0; i < var_6099f064d2c90ca7; i++) {
    level.var_c9376b589ea0723.var_4263a2b92c50534a scene::play(self, "virgil_runic_volley_loop");

    if(function_6154e4722862b5d0()) {
      break;
    }
  }

  level.var_c9376b589ea0723.var_e919bed0c1d0ed1b zombie_boss_virgil::function_682e7757f916b296("virgil_runic_volley_outro", level.var_c9376b589ea0723.var_4263a2b92c50534a, undefined, 0);
  level.var_c9376b589ea0723.var_e919bed0c1d0ed1b utility::ent_flag_clear("flag_virgil_attack_runic_volley");
  zombie_boss_virgil::function_9c386609d0280bef(#"hash_3e0f3d3b3eb51b");
}

function private function_f179ba56ce151b02() {
  level endon(#"game_ended");
  level.var_c9376b589ea0723.var_e919bed0c1d0ed1b endon(#"death");

  while(true) {
    level.var_c9376b589ea0723.is_on_cooldown = 0;

    if(level.var_c9376b589ea0723.var_e919bed0c1d0ed1b function_c45daa1b5150d96d()) {
      level.var_c9376b589ea0723.var_e919bed0c1d0ed1b thread function_2af01f48b0ad3ba1(level.var_c9376b589ea0723.var_7494bbcfdeaed567);
      wait 1.5;
      var_17267d72970b85f9 = gettime();
      var_7758b2c0c6ff38e4 = var_17267d72970b85f9 + level.var_c9376b589ea0723.var_e61f2ced69f9205b * 1000;

      while(gettime() < var_7758b2c0c6ff38e4 && !level.var_c9376b589ea0723.var_e919bed0c1d0ed1b function_6154e4722862b5d0()) {
        var_ace2c73882414b8 = function_111dbd9220a7021c();

        if(isDefined(var_ace2c73882414b8)) {
          var_ace2c73882414b8.var_d8fd544a4ec91e2a = gettime();
          var_ed3435c6c21427d2 = undefined;

          if(var_ace2c73882414b8.var_2cf165fc067a5740 % 2 == 0) {
            if(var_ace2c73882414b8.var_2d8d22dd17acc374.size == 0) {
              var_ace2c73882414b8.var_2d8d22dd17acc374 = level.var_c9376b589ea0723.var_2df8f5ad10940d80;
            }

            var_ed3435c6c21427d2 = utility::array_random(var_ace2c73882414b8.var_2d8d22dd17acc374);
            var_ace2c73882414b8.var_2d8d22dd17acc374 = arrayremove(var_ace2c73882414b8.var_2d8d22dd17acc374, var_ed3435c6c21427d2);
          } else {
            if(var_ace2c73882414b8.var_2e6015c61b897a9b.size == 0) {
              var_ace2c73882414b8.var_2e6015c61b897a9b = level.var_c9376b589ea0723.var_673b4f2049f5fe07;
            }

            var_ed3435c6c21427d2 = utility::array_random(var_ace2c73882414b8.var_2e6015c61b897a9b);
            var_ace2c73882414b8.var_2e6015c61b897a9b = arrayremove(var_ace2c73882414b8.var_2e6015c61b897a9b, var_ed3435c6c21427d2);
          }

          if(var_ed3435c6c21427d2) {
            if(var_ed3435c6c21427d2 == &function_de74178a852afcc3) {
              var_ace2c73882414b8.var_d8fd544a4ec91e2a -= 500;
            }

            self thread[[var_ed3435c6c21427d2]](var_ace2c73882414b8);
            var_ace2c73882414b8.var_2cf165fc067a5740++;
          }
        }

        if(gettime() + level.var_c9376b589ea0723.var_d11d424a9369b797 * 1000 >= var_7758b2c0c6ff38e4) {
          break;
        }

        if(isDefined(var_ace2c73882414b8)) {
          wait level.var_c9376b589ea0723.var_d11d424a9369b797;
          continue;
        }

        waitframe();
      }

      level.var_c9376b589ea0723.is_on_cooldown = 1;

      while(level.var_c9376b589ea0723.var_e919bed0c1d0ed1b utility::ent_flag("flag_virgil_attack_runic_volley")) {
        waitframe();
      }

      wait level.var_c9376b589ea0723.var_168bc891d46f24b3;
      continue;
    }

    waitframe();
  }
}

function private function_c45daa1b5150d96d() {
  if(utility::ent_flag("flag_virgil_totems_state_active") || !utility::ent_flag("flag_virgil_runic_volley_enabled") || utility::ent_flag("flag_virgil_stop_attacking") || !zombie_boss_virgil::function_8fc422943bc5c65a()) {
    return false;
  }

  return true;
}

function private function_6154e4722862b5d0() {
  return utility::ent_flag("flag_virgil_stop_attacking") || !utility::ent_flag("flag_virgil_runic_volley_enabled") || utility::ent_flag("flag_virgil_in_pain") || utility::ent_flag("flag_virgil_attack_charge_bomb_interrupt_requested");
}

function function_d57975e99f570875(params) {
  if(getdvarint(@ "hash_ec565fb5cfd84b8c", 0) == 0) {
    return anim.failure;
  }

  if(!utility::ent_flag("zombie_asm_init_finished")) {
    return anim.failure;
  }

  if(utility::ent_flag("flag_virgil_totems_state_active") || !utility::ent_flag("flag_virgil_runic_volley_enabled")) {
    return anim.failure;
  }

  return anim.success;
}

function function_edd5df38a4ef1fc6() {
  level.var_c9376b589ea0723.var_7a8f2704e21624b5 = [ &function_de74178a852afcc3, &function_7c60c7ea879031a1, &function_a98e512486b39e1b, &function_5788cb35533ee34b, &function_496d5012f8de2596];
  level.var_c9376b589ea0723.var_673b4f2049f5fe07 = [ &function_a98e512486b39e1b, &function_496d5012f8de2596, &function_7c60c7ea879031a1];
  level.var_c9376b589ea0723.var_2df8f5ad10940d80 = [ &function_5788cb35533ee34b, &function_de74178a852afcc3];
}

function is_on_cooldown() {
  return level.var_c9376b589ea0723.is_on_cooldown;
}

function function_5ac5fa188f92dd3b() {
  return level.var_c9376b589ea0723.var_e7808d146759ba71;
}

function function_8dc03d228121adda(var_ace2c73882414b8) {
  level.var_c9376b589ea0723.var_9d5a610c1fd3e652 = var_ace2c73882414b8;
}

function function_9b44b0b758f8469a(var_d9986820232e66db, var_78bb52000d478193, var_1f9613ae80fa34b6) {
  level.var_c9376b589ea0723.var_168bc891d46f24b3 = var_d9986820232e66db ?? level.var_c9376b589ea0723.var_168bc891d46f24b3;
  level.var_c9376b589ea0723.var_e61f2ced69f9205b = var_78bb52000d478193 ?? level.var_c9376b589ea0723.var_e61f2ced69f9205b;
  level.var_c9376b589ea0723.var_7494bbcfdeaed567 = var_1f9613ae80fa34b6 ?? level.var_c9376b589ea0723.var_7494bbcfdeaed567;
}

function function_111dbd9220a7021c() {
  var_c910bf3474005992 = gettime();
  var_698da660e02bf7b7 = undefined;
  var_365fc219f917c36e = undefined;

  if(level.var_c9376b589ea0723.var_9d5a610c1fd3e652) {
    var_f433effe16d5d111 = var_c910bf3474005992 - level.var_c9376b589ea0723.var_9d5a610c1fd3e652.var_d8fd544a4ec91e2a;

    if(var_f433effe16d5d111 >= level.var_c9376b589ea0723.var_3c87de4ec640d314 * 1000) {
      return level.var_c9376b589ea0723.var_9d5a610c1fd3e652;
    }
  }

  foreach(var_ace2c73882414b8 in level.var_c9376b589ea0723.var_e7808d146759ba71) {
    var_f433effe16d5d111 = var_c910bf3474005992 - var_ace2c73882414b8.var_d8fd544a4ec91e2a;

    if(var_ace2c73882414b8.players.size > 0 && var_f433effe16d5d111 >= level.var_c9376b589ea0723.var_3c87de4ec640d314 * 1000) {
      if(!isDefined(var_365fc219f917c36e)) {
        var_698da660e02bf7b7 = var_ace2c73882414b8;
        var_365fc219f917c36e = var_f433effe16d5d111;
        continue;
      }

      if(var_365fc219f917c36e < var_f433effe16d5d111) {
        var_698da660e02bf7b7 = var_ace2c73882414b8;
        var_365fc219f917c36e = var_f433effe16d5d111;
      }
    }
  }

  return var_698da660e02bf7b7;
}

function function_a0cc966f5ca655d9(var_31a9d5a896e0741) {
  foreach(var_8f8f2b11f15bf00b in var_31a9d5a896e0741) {
    var_9c4bd81972cc5ff3 = utility::getStructArray(var_8f8f2b11f15bf00b.target, "targetname");

    foreach(var_eb4ed5fb0b1deb32 in var_9c4bd81972cc5ff3) {
      id = int(var_eb4ed5fb0b1deb32.id);
      var_ace2c73882414b8 = function_e64f1c508a94947e(var_8f8f2b11f15bf00b.origin, var_eb4ed5fb0b1deb32.origin, id);
      var_ace2c73882414b8.var_d8fd544a4ec91e2a = gettime();
      [var_ace2c73882414b8.volume] = getnoentvolumearray(var_eb4ed5fb0b1deb32.target, #targetname);
      var_ace2c73882414b8.players = [];
      var_ace2c73882414b8.var_2cf165fc067a5740 = randomint(6);
      var_ace2c73882414b8.var_2e6015c61b897a9b = level.var_c9376b589ea0723.var_673b4f2049f5fe07;
      var_ace2c73882414b8.var_2d8d22dd17acc374 = level.var_c9376b589ea0723.var_2df8f5ad10940d80;
    }
  }

  foreach(var_ace2c73882414b8 in level.var_c9376b589ea0723.var_e7808d146759ba71) {
    var_ace2c73882414b8.neighbors = [];
    id = var_ace2c73882414b8.id;
    var_38f5f86c1748ad7e = id - 1 < 0 ? undefined : id - 1;
    var_675df3ab405c2690 = id + 1 >= level.var_c9376b589ea0723.var_e7808d146759ba71.size ? undefined : id + 1;

    if(isDefined(var_38f5f86c1748ad7e)) {
      var_ace2c73882414b8.neighbors[var_ace2c73882414b8.neighbors.size] = level.var_c9376b589ea0723.var_e7808d146759ba71[var_38f5f86c1748ad7e];
    }

    if(isDefined(var_675df3ab405c2690)) {
      var_ace2c73882414b8.neighbors[var_ace2c73882414b8.neighbors.size] = level.var_c9376b589ea0723.var_e7808d146759ba71[var_675df3ab405c2690];
    }
  }
}

function private function_7580a88adb23a61a() {
  self notify(#"hash_3762d7b130b4fc1");
  self endon(#"hash_3762d7b130b4fc1");
  level endon(#"game_ended", #"hash_9a7f61a69ab68bec");
  level.var_c9376b589ea0723.var_e919bed0c1d0ed1b endon(#"death");

  level.var_c9376b589ea0723.var_c4619e08e1b8038d = 1;

  while(true) {
    foreach(var_ace2c73882414b8 in level.var_c9376b589ea0723.var_e7808d146759ba71) {
      var_ace2c73882414b8.players = [];

      foreach(player in level.players) {
        if(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player, 0, 0) && ispointinvolume(player.origin, var_ace2c73882414b8.volume)) {
          var_ace2c73882414b8.players[var_ace2c73882414b8.players.size] = player;
        }
      }

      wait 0.2;
    }
  }
}

function function_11135981b04b76d5() {
  self notify(#"hash_a7edd284b88d0c8c");
  self endon(#"hash_a7edd284b88d0c8c");
  level thread function_7580a88adb23a61a();
}

function function_fb1b5d4ec6ce76bd() {
  level notify(#"hash_9a7f61a69ab68bec");
}

function private function_9e4de9e8aa8444e2(var_50a88292323ed49) {
  var_dc4fa75655c6106d = [];
  var_a888609ec6190930 = undefined;
  var_47c6d35e31617783 = undefined;
  target_player = undefined;

  foreach(player in var_50a88292323ed49) {
    if(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player, 0, 0)) {
      if(!isDefined(player.var_a7d0d67e79faafea)) {
        var_47c6d35e31617783 = player;
        break;
      } else if(!isDefined(var_a888609ec6190930) || player.var_a7d0d67e79faafea < var_a888609ec6190930) {
        var_a888609ec6190930 = player.var_a7d0d67e79faafea;
        var_47c6d35e31617783 = player;
      }

      var_dc4fa75655c6106d[var_dc4fa75655c6106d.size] = player;
    }
  }

  if(var_dc4fa75655c6106d.size > 0 || isDefined(var_47c6d35e31617783)) {
    target_player = var_47c6d35e31617783 ?? utility::array_random(var_dc4fa75655c6106d);
    target_player.var_a7d0d67e79faafea = gettime();
  }

  return target_player;
}

function function_8c29dda2d755a106(var_ace2c73882414b8) {
  var_ace2c73882414b8 = function_c1b92be8c84e8b31(var_ace2c73882414b8);

  var_a16a02f1eb9c874c = 1100;
  spawn_position = var_ace2c73882414b8.right * var_a16a02f1eb9c874c / 2 + var_ace2c73882414b8.spawn_point;
  var_936c79ab18becce9 = function_2bf88cba25ec6ca0();
  var_936c79ab18becce9.var_ab4e5b77f4985a58 = &function_df5668c67d2a52ca;
  var_936c79ab18becce9.var_57adcd74fec4bfe6 = 1;
  function_37ebdbc8612729e6(var_936c79ab18becce9, spawn_position, var_ace2c73882414b8.left, var_a16a02f1eb9c874c);
  level.var_c9376b589ea0723.var_e919bed0c1d0ed1b thread function_f018a1fcd95aeea(var_936c79ab18becce9, var_ace2c73882414b8);
}

function function_de74178a852afcc3(var_ace2c73882414b8) {
  level endon(#"game_ended", #"projectile_casting_canceled");
  level.var_c9376b589ea0723.var_e919bed0c1d0ed1b endon(#"death");

  var_ace2c73882414b8 = function_c1b92be8c84e8b31(var_ace2c73882414b8);

  var_6eb073325d39b34a = 4;
  var_c1bac69262ecc0b0 = 0.3;
  var_4792d0dba184cc5a = 200;
  var_a16a02f1eb9c874c = 1350;
  var_57ade90ef7495ea2 = 12;
  var_6f12bc8a17440240 = 0.3;
  var_c6f8a2de1fd42d0c = 30;
  var_11ebdd9898f96259 = var_ace2c73882414b8.end_point + (0, 0, var_57ade90ef7495ea2);
  var_8077a68fe0fe2877 = function_87f7644632e40fd5(var_ace2c73882414b8.spawn_point, var_11ebdd9898f96259);

  for(i = 0; i < var_6eb073325d39b34a; i++) {
    spawn_position = var_8077a68fe0fe2877.right * var_a16a02f1eb9c874c / 2 + var_8077a68fe0fe2877.spawn_point;
    var_936c79ab18becce9 = function_2bf88cba25ec6ca0();
    var_936c79ab18becce9.var_ab4e5b77f4985a58 = &function_df5668c67d2a52ca;
    var_936c79ab18becce9.var_57adcd74fec4bfe6 = 1;
    var_936c79ab18becce9.var_91c9b1cde1166322 = level.var_c9376b589ea0723.var_a77dd9179d5947ce[1] ?? "sat_zombie_virgil_runic_volley_attack_fast_no_splash";
    var_936c79ab18becce9.var_2168b89bac4ac31c = var_6f12bc8a17440240;

    if(i % 2 == 1) {
      var_936c79ab18becce9.var_fab36371630b3c68 = var_8077a68fe0fe2877.left * var_4792d0dba184cc5a;
    } else {
      var_936c79ab18becce9.var_fab36371630b3c68 = var_8077a68fe0fe2877.right * var_4792d0dba184cc5a;
    }

    if(i > 0) {
      var_936c79ab18becce9.var_df83aeb6e680727 = 1;
    } else {
      level thread function_f24afc365c84479e(%"sat_zombie_virgil_runic_volley_isa", var_936c79ab18becce9, var_8077a68fe0fe2877);
    }

    function_37ebdbc8612729e6(var_936c79ab18becce9, spawn_position, var_8077a68fe0fe2877.left, var_a16a02f1eb9c874c, undefined, var_c6f8a2de1fd42d0c);
    level.var_c9376b589ea0723.var_e919bed0c1d0ed1b thread function_f018a1fcd95aeea(var_936c79ab18becce9, var_8077a68fe0fe2877);
    wait var_c1bac69262ecc0b0;
  }
}

function function_94936d06ed919c13(var_ace2c73882414b8) {
  var_ace2c73882414b8 = function_c1b92be8c84e8b31(var_ace2c73882414b8);

  var_ccc694c606d93d87 = 1100;
  var_3f1dfe9731b45471 = 4;
  var_914e0db4a2e73962 = var_ccc694c606d93d87 / var_3f1dfe9731b45471;
  var_bd1daddbcb0741a = 100;
  spawn_position = var_ace2c73882414b8.right * var_ccc694c606d93d87 / 2 + var_ace2c73882414b8.spawn_point;
  var_936c79ab18becce9 = function_2bf88cba25ec6ca0();
  var_936c79ab18becce9.var_ab4e5b77f4985a58 = &function_df5668c67d2a52ca;
  var_936c79ab18becce9.var_57adcd74fec4bfe6 = 1;
  function_37ebdbc8612729e6(var_936c79ab18becce9, spawn_position, var_ace2c73882414b8.left, var_914e0db4a2e73962);
  var_3be5ddb097e421dd = 1;

  for(var_ad1965190f7e7385 = var_3f1dfe9731b45471 - 1; var_ad1965190f7e7385 > 0; var_ad1965190f7e7385--) {
    spawn_position += var_ace2c73882414b8.left * var_914e0db4a2e73962;

    if(var_3be5ddb097e421dd) {
      var_18a045d73ddae02d = spawn_position + (0, 0, var_bd1daddbcb0741a);
      function_37ebdbc8612729e6(var_936c79ab18becce9, var_18a045d73ddae02d, var_ace2c73882414b8.left, var_914e0db4a2e73962);
    } else {
      function_37ebdbc8612729e6(var_936c79ab18becce9, spawn_position, var_ace2c73882414b8.left, var_914e0db4a2e73962);
    }

    var_3be5ddb097e421dd = !var_3be5ddb097e421dd;
  }

  level.var_c9376b589ea0723.var_e919bed0c1d0ed1b thread function_f018a1fcd95aeea(var_936c79ab18becce9, var_ace2c73882414b8);
}

function function_ea35954756fb6cf7(var_ace2c73882414b8) {
  var_ace2c73882414b8 = function_c1b92be8c84e8b31(var_ace2c73882414b8);

  var_2ae7b4e3ea6f31dc = 125;
  var_936c79ab18becce9 = function_2bf88cba25ec6ca0();
  var_936c79ab18becce9.var_ab4e5b77f4985a58 = &function_df5668c67d2a52ca;
  var_936c79ab18becce9.var_57adcd74fec4bfe6 = 1;
  var_936c79ab18becce9.var_47f02b413b18949e = var_2ae7b4e3ea6f31dc;
  function_a9d38f4674e47628(var_936c79ab18becce9, var_ace2c73882414b8, var_2ae7b4e3ea6f31dc);
  level.var_c9376b589ea0723.var_e919bed0c1d0ed1b thread function_f018a1fcd95aeea(var_936c79ab18becce9, var_ace2c73882414b8);
}

function function_9690a2e2cad899c7(var_ace2c73882414b8) {
  var_ace2c73882414b8 = function_c1b92be8c84e8b31(var_ace2c73882414b8);

  var_936c79ab18becce9 = function_2bf88cba25ec6ca0();
  function_cb10b0a77e7ca2c7(var_936c79ab18becce9, var_ace2c73882414b8.spawn_point, var_ace2c73882414b8, 250);
  level.var_c9376b589ea0723.var_e919bed0c1d0ed1b thread function_f018a1fcd95aeea(var_936c79ab18becce9, var_ace2c73882414b8);
}

function function_fa5336af0bbae879(var_ace2c73882414b8) {
  var_ace2c73882414b8 = function_c1b92be8c84e8b31(var_ace2c73882414b8);

  var_d5aae36f45fd0ea = 1100;
  var_936c79ab18becce9 = function_2bf88cba25ec6ca0();
  var_936c79ab18becce9.var_ab4e5b77f4985a58 = &function_df5668c67d2a52ca;
  var_936c79ab18becce9.var_57adcd74fec4bfe6 = 1;
  function_5629af373f20ea72(var_936c79ab18becce9, var_ace2c73882414b8, var_d5aae36f45fd0ea);
  level.var_c9376b589ea0723.var_e919bed0c1d0ed1b thread function_f018a1fcd95aeea(var_936c79ab18becce9, var_ace2c73882414b8);
}

function function_2c75577e29c3f76e(var_ace2c73882414b8) {
  var_ace2c73882414b8 = function_c1b92be8c84e8b31(var_ace2c73882414b8);

  var_4abe3e2d7721f813 = 350;
  var_936c79ab18becce9 = function_2bf88cba25ec6ca0();
  function_4a848b9733fef812(var_936c79ab18becce9, var_ace2c73882414b8, var_4abe3e2d7721f813);
  level.var_c9376b589ea0723.var_e919bed0c1d0ed1b thread function_f018a1fcd95aeea(var_936c79ab18becce9, var_ace2c73882414b8);
}

function function_623b1439ca23e6da(var_ace2c73882414b8) {
  var_ace2c73882414b8 = function_c1b92be8c84e8b31(var_ace2c73882414b8);

  var_936c79ab18becce9 = function_2bf88cba25ec6ca0();
  function_aab5434c9d8df856(var_936c79ab18becce9, var_ace2c73882414b8);
  level.var_c9376b589ea0723.var_e919bed0c1d0ed1b thread function_f018a1fcd95aeea(var_936c79ab18becce9, var_ace2c73882414b8);
}

function function_a3f94321ada8ceb(var_ace2c73882414b8) {
  var_ace2c73882414b8 = function_c1b92be8c84e8b31(var_ace2c73882414b8);

  var_936c79ab18becce9 = function_2bf88cba25ec6ca0();
  function_73faa9fe56de3ec3(var_936c79ab18becce9, var_ace2c73882414b8, 320);
  level.var_c9376b589ea0723.var_e919bed0c1d0ed1b thread function_f018a1fcd95aeea(var_936c79ab18becce9, var_ace2c73882414b8);
}

function function_a98e512486b39e1b(var_ace2c73882414b8) {
  level endon(#"game_ended", #"projectile_casting_canceled");
  level.var_c9376b589ea0723.var_e919bed0c1d0ed1b endon(#"death");

  var_ace2c73882414b8 = function_c1b92be8c84e8b31(var_ace2c73882414b8);

  var_1964f431d91f476b = 1.75;
  var_46737650a879100a = 3;

  for(i = 0; i < var_46737650a879100a; i++) {
    level thread function_ad68a9825d4838ae(var_ace2c73882414b8);
    wait var_1964f431d91f476b;
  }
}

function function_ad68a9825d4838ae(var_ace2c73882414b8) {
  level endon(#"game_ended", #"projectile_casting_canceled");
  level.var_c9376b589ea0723.var_e919bed0c1d0ed1b endon(#"death");

  var_ace2c73882414b8 = function_c1b92be8c84e8b31(var_ace2c73882414b8);

  var_495793f89e23c7ee = -100;
  var_acec48b6f96ffea8 = 800;
  var_ba77384f7bf3c545 = 50;
  SPAN = 300;
  var_d152cf7bb0a3d542 = 3;
  var_2083f44e47dfe64d = 0.2;
  var_2805de8cb95cd19c = 250;
  var_6f12bc8a17440240 = 0.2;
  var_ce5f93063397011b = 15;
  var_c6f8a2de1fd42d0c = 20;
  var_50a88292323ed49 = var_ace2c73882414b8.players;
  spawn_point = var_ace2c73882414b8.spawn_point;
  spawn_point += var_ace2c73882414b8.backward * var_ba77384f7bf3c545;
  spawn_point += vectorlerp(var_ace2c73882414b8.left * var_2805de8cb95cd19c, var_ace2c73882414b8.right * var_2805de8cb95cd19c, randomfloatrange(0, 1));
  spawn_point += var_ace2c73882414b8.up * randomintrange(var_495793f89e23c7ee, var_acec48b6f96ffea8);
  target_player = function_9e4de9e8aa8444e2(var_50a88292323ed49);

  if(!isDefined(target_player.origin)) {
    var_8077a68fe0fe2877 = function_87f7644632e40fd5(spawn_point, var_ace2c73882414b8.end_point);
  } else {
    target_position = target_player.origin + (randomintrange(var_ce5f93063397011b * -1, var_ce5f93063397011b), randomintrange(var_ce5f93063397011b * -1, var_ce5f93063397011b), 0);
    var_8077a68fe0fe2877 = function_87f7644632e40fd5(spawn_point, target_position);
  }

  for(i = 0; i < var_d152cf7bb0a3d542; i++) {
    var_936c79ab18becce9 = function_2bf88cba25ec6ca0();
    var_936c79ab18becce9.var_91c9b1cde1166322 = level.var_c9376b589ea0723.var_a77dd9179d5947ce[3] ?? "sat_zombie_virgil_runic_volley_attack_fastest";
    var_936c79ab18becce9.var_2168b89bac4ac31c = var_6f12bc8a17440240;
    function_93794e26584834d2(var_936c79ab18becce9, var_8077a68fe0fe2877, SPAN, undefined, var_c6f8a2de1fd42d0c);

    if(i > 0) {
      var_936c79ab18becce9.var_d550c1576ea0446c = 0;
      var_936c79ab18becce9.var_ff7e074e8944592c = var_2083f44e47dfe64d;
      var_936c79ab18becce9.var_df83aeb6e680727 = 1;
    }

    if(i == 0) {
      level thread function_f24afc365c84479e(%"sat_zombie_virgil_runic_volley_sowilo", var_936c79ab18becce9, var_8077a68fe0fe2877);
    }

    level.var_c9376b589ea0723.var_e919bed0c1d0ed1b thread function_f018a1fcd95aeea(var_936c79ab18becce9, var_8077a68fe0fe2877);

    if(!var_936c79ab18becce9.fired) {
      var_936c79ab18becce9 waittill(#"hash_462e7d9c4cc01609");
    }
  }
}

function function_5788cb35533ee34b(var_ace2c73882414b8) {
  level endon(#"game_ended", #"projectile_casting_canceled");
  level.var_c9376b589ea0723.var_e919bed0c1d0ed1b endon(#"death");

  var_ace2c73882414b8 = function_c1b92be8c84e8b31(var_ace2c73882414b8);

  var_37f926352f676f3c = 175;
  var_dde8b4fbbc72a9a9 = 30;
  var_80e2ad5200db28c1 = 400;
  var_e0b823bd56e8ec7 = 500;
  var_d112281256b3bcf = 1350;
  var_2c2e74ffbd350419 = var_d112281256b3bcf / 2;
  var_a827d56139b4e131 = 0.35;
  var_12f0a7b278a240a2 = 0.2;
  var_6427dd9f492a6b1b = 10;
  var_c864c3f7ef18c834 = var_6427dd9f492a6b1b * var_a827d56139b4e131;
  var_e21c5ef49a619079 = [[150, 450, 750, 1050, 150, 450, 750, 1050, 150, 450], [1050, 300, 600, 225, 675, 975, 375, 900, 375, 750], [375, 975, 675, 300, 1050, 600, 75, 525, 825, 375], [825, 450, 150, 750, 75, 675, 300, 1050, 525, 225], [450, 150, 825, 375, 900, 75, 750, 1050, 500, 150], [450, 150, 750, 375, 975, 675, 300, 1050, 75, 450], [225, 750, 1050, 600, 975, 150, 525, 75, 1050, 450]];
  trace_contents = trace::create_solid_ai_contents(1);
  var_936c79ab18becce9 = function_2bf88cba25ec6ca0();
  var_936c79ab18becce9.var_f86fbef37fe01b39 = 1;
  var_936c79ab18becce9.var_ff7e074e8944592c = var_c864c3f7ef18c834;
  var_d257fe1ceae5d800 = var_ace2c73882414b8.right * var_2c2e74ffbd350419 + var_ace2c73882414b8.spawn_point;
  function_37ebdbc8612729e6(var_936c79ab18becce9, var_d257fe1ceae5d800, var_ace2c73882414b8.left, var_d112281256b3bcf);
  level.var_c9376b589ea0723.var_e919bed0c1d0ed1b thread function_f018a1fcd95aeea(var_936c79ab18becce9, var_ace2c73882414b8);
  level thread function_f24afc365c84479e(%"sat_zombie_virgil_runic_volley_thurisaz", var_936c79ab18becce9, var_ace2c73882414b8);
  var_936c79ab18becce9 waittill(#"hash_b64e98d14f43d63e");
  var_6bb330674487800e = utility::array_random(var_e21c5ef49a619079);

  foreach(offset in var_6bb330674487800e) {
    var_dee1ed08315d0377 = function_2bf88cba25ec6ca0();
    var_dee1ed08315d0377.var_ab4e5b77f4985a58 = &function_df5668c67d2a52ca;
    var_dee1ed08315d0377.var_57adcd74fec4bfe6 = 1;
    var_dee1ed08315d0377.var_df83aeb6e680727 = 0;
    var_dee1ed08315d0377.var_ff7e074e8944592c = var_12f0a7b278a240a2;
    var_dee1ed08315d0377.var_47f02b413b18949e = var_37f926352f676f3c + var_dde8b4fbbc72a9a9;
    var_dee1ed08315d0377.var_91c9b1cde1166322 = level.var_c9376b589ea0723.var_a77dd9179d5947ce[4] ?? "sat_zombie_virgil_runic_volley_attack_faster_no_splash";
    var_d257fe1ceae5d800 = var_ace2c73882414b8.right * var_2c2e74ffbd350419 + var_ace2c73882414b8.spawn_point;
    var_1721ad395e23457a = var_ace2c73882414b8.right * var_2c2e74ffbd350419 + var_ace2c73882414b8.end_point;
    var_f32a495e6d841c2f = var_d257fe1ceae5d800 + var_ace2c73882414b8.left * offset;
    var_86108a9007f342ad = var_1721ad395e23457a + var_ace2c73882414b8.left * offset;
    var_86108a9007f342ad += var_ace2c73882414b8.var_bf30640a063c878e * var_80e2ad5200db28c1;
    result = trace::ray_trace(var_f32a495e6d841c2f, var_86108a9007f342ad + var_ace2c73882414b8.var_36482969bcf74245 * var_e0b823bd56e8ec7, undefined, trace_contents);
    var_86108a9007f342ad = result["hittype"] == "hittype_world" ? result["position"] : var_86108a9007f342ad;
    var_8077a68fe0fe2877 = function_87f7644632e40fd5(var_f32a495e6d841c2f, var_86108a9007f342ad);
    function_d85070bf169d204(var_dee1ed08315d0377, var_8077a68fe0fe2877, var_37f926352f676f3c);
    level thread function_f24afc365c84479e(%"sat_zombie_virgil_runic_volley_thurisaz_thorn", var_dee1ed08315d0377, var_8077a68fe0fe2877);
    level.var_c9376b589ea0723.var_e919bed0c1d0ed1b thread function_f018a1fcd95aeea(var_dee1ed08315d0377, var_8077a68fe0fe2877);
    wait var_a827d56139b4e131;
  }
}

function function_496d5012f8de2596(var_ace2c73882414b8) {
  level endon(#"game_ended", #"projectile_casting_canceled");
  level.var_c9376b589ea0723.var_e919bed0c1d0ed1b endon(#"death");

  var_ace2c73882414b8 = function_c1b92be8c84e8b31(var_ace2c73882414b8);

  SPAN = 800;
  var_2c04b367f8c987c5 = 3;
  var_8e87f8f9643ce19b = 200;
  var_287928d7ae660887 = 1.5;
  var_7ed8554a5062542d = 1.25;
  var_4e50d590d925a3d7 = 150;
  var_c45275327f14efbb = 0;
  var_558e2d53a62419d7 = 0;
  spawn_point = var_ace2c73882414b8.spawn_point;
  spawn_point += var_ace2c73882414b8.up * 300;

  for(i = 0; i < var_2c04b367f8c987c5; i++) {
    spawn_point += var_ace2c73882414b8.down * var_c45275327f14efbb;
    end_point = var_ace2c73882414b8.end_point + var_ace2c73882414b8.down * var_c45275327f14efbb;
    var_8077a68fe0fe2877 = function_87f7644632e40fd5(spawn_point, end_point);
    var_936c79ab18becce9 = function_2bf88cba25ec6ca0();
    var_936c79ab18becce9.var_dafadb505a321868 = var_ace2c73882414b8;
    var_936c79ab18becce9.var_ff7e074e8944592c += var_558e2d53a62419d7;
    var_936c79ab18becce9.var_ab4e5b77f4985a58 = &function_3a0edb61f00c2b59;
    var_936c79ab18becce9.var_91c9b1cde1166322 = level.var_c9376b589ea0723.var_a77dd9179d5947ce[5] ?? "sat_zombie_virgil_runic_volley_attack_faster";
    var_936c79ab18becce9.var_7ed8554a5062542d = var_7ed8554a5062542d;
    var_936c79ab18becce9.var_4e50d590d925a3d7 = var_4e50d590d925a3d7;
    var_936c79ab18becce9.spawn_point = spawn_point;
    var_936c79ab18becce9.end_point = end_point;
    var_936c79ab18becce9.var_2168b89bac4ac31c = randomfloat(0.5);
    function_b963ba444a18cbca(var_936c79ab18becce9, var_8077a68fe0fe2877, 0, SPAN);
    level thread function_f24afc365c84479e(%"sat_zombie_virgil_runic_volley_tyr", var_936c79ab18becce9, var_8077a68fe0fe2877);
    level.var_c9376b589ea0723.var_e919bed0c1d0ed1b thread function_f018a1fcd95aeea(var_936c79ab18becce9, var_8077a68fe0fe2877);
    var_c45275327f14efbb += var_8e87f8f9643ce19b;
    var_558e2d53a62419d7 += var_287928d7ae660887;
  }
}

function function_7c60c7ea879031a1(var_ace2c73882414b8) {
  var_ace2c73882414b8 = function_c1b92be8c84e8b31(var_ace2c73882414b8);

  height_offset = 300;
  SPAN = 500;
  var_cce6db0c5ba2d17 = 300;
  spawn_point = var_ace2c73882414b8.spawn_point;
  spawn_point += var_ace2c73882414b8.up * height_offset;
  end_point = var_ace2c73882414b8.end_point + var_ace2c73882414b8.var_bf30640a063c878e * var_cce6db0c5ba2d17;
  var_8077a68fe0fe2877 = function_87f7644632e40fd5(spawn_point, end_point);
  var_936c79ab18becce9 = function_2bf88cba25ec6ca0();
  var_936c79ab18becce9.var_f86fbef37fe01b39 = 1;
  function_ea52ee19847a4e4d(var_936c79ab18becce9, var_8077a68fe0fe2877, SPAN);
  level thread function_f24afc365c84479e(%"sat_zombie_virgil_runic_volley_hagalaz", var_936c79ab18becce9, var_8077a68fe0fe2877);
  level.var_c9376b589ea0723.var_e919bed0c1d0ed1b thread function_f018a1fcd95aeea(var_936c79ab18becce9, var_8077a68fe0fe2877);
  level thread function_c9fcb4d7f4c8fd74(var_936c79ab18becce9, var_8077a68fe0fe2877);
}

function function_c9fcb4d7f4c8fd74(var_936c79ab18becce9, var_ace2c73882414b8) {
  level endon(#"game_ended", #"projectile_casting_canceled");
  level.var_c9376b589ea0723.var_e919bed0c1d0ed1b endon(#"death");
  var_81cb28a61e76c30d = 90;
  var_936c79ab18becce9 waittill(#"hash_462e7d9c4cc01609");
  var_b3f24ecd8de21cef = ["sat_zombie_virgil_runic_volley_attack_fast", "sat_zombie_virgil_runic_volley_attack", "sat_zombie_virgil_runic_volley_attack_slow"];
  var_70a2bd3be3dded9a = int(var_81cb28a61e76c30d / var_b3f24ecd8de21cef.size);

  for(i = 0; i < var_b3f24ecd8de21cef.size; i++) {
    var_1cd24bbe2bac6f52 = function_2bf88cba25ec6ca0();
    var_448b4251341dd66f = 0;

    for(j = 0; j < var_70a2bd3be3dded9a; j++) {
      if(var_448b4251341dd66f < var_936c79ab18becce9.var_c010e19266f4f656.size) {
        function_b1699e684a9eabc5(var_1cd24bbe2bac6f52, var_936c79ab18becce9.var_c010e19266f4f656[var_448b4251341dd66f]);
        var_448b4251341dd66f++;
        continue;
      }

      function_b1699e684a9eabc5(var_1cd24bbe2bac6f52, utility::array_random(var_936c79ab18becce9.var_c010e19266f4f656));
    }

    var_1cd24bbe2bac6f52.var_ff7e074e8944592c = 0;
    var_1cd24bbe2bac6f52.var_d550c1576ea0446c = 0;
    var_1cd24bbe2bac6f52.var_2168b89bac4ac31c = 0.2;
    var_1cd24bbe2bac6f52.var_ab4e5b77f4985a58 = &function_463f885bfdea11e9;
    var_1cd24bbe2bac6f52.var_91c9b1cde1166322 = var_b3f24ecd8de21cef[i];
    var_1cd24bbe2bac6f52.var_df83aeb6e680727 = 1;
    level.var_c9376b589ea0723.var_e919bed0c1d0ed1b thread function_f018a1fcd95aeea(var_1cd24bbe2bac6f52, var_ace2c73882414b8);
    waitframe();
  }
}

function function_a9d38f4674e47628(var_936c79ab18becce9, var_ace2c73882414b8, SPAN = level.var_c9376b589ea0723.var_d112281256b3bcf) {
  var_165934b7a6978379 = 5;
  var_cbfa6d510670c945 = 2 * SPAN;
  var_9393adf3415a5188 = var_cbfa6d510670c945 * var_165934b7a6978379;
  var_c57711104033edbc = int(floor(var_165934b7a6978379 / 2));

  if(var_165934b7a6978379 % 2 == 0) {
    var_c57711104033edbc -= 0.5;
  }

  var_c57711104033edbc *= var_cbfa6d510670c945;
  var_e570699c2bbde45b = var_ace2c73882414b8.spawn_point + var_ace2c73882414b8.right * var_c57711104033edbc;
  function_cb10b0a77e7ca2c7(var_936c79ab18becce9, var_e570699c2bbde45b, var_ace2c73882414b8, SPAN);

  for(var_8d59fcbf173648d2 = var_165934b7a6978379 - 1; var_8d59fcbf173648d2 > 0; var_8d59fcbf173648d2--) {
    var_e570699c2bbde45b += var_cbfa6d510670c945 * var_ace2c73882414b8.left;
    function_cb10b0a77e7ca2c7(var_936c79ab18becce9, var_e570699c2bbde45b, var_ace2c73882414b8, SPAN);
  }
}

function function_5629af373f20ea72(var_936c79ab18becce9, var_ace2c73882414b8, SPAN = level.var_c9376b589ea0723.var_d112281256b3bcf) {
  var_9787898f4ce6ad19 = 11;
  var_f1f1f30f31a2ede3 = vectorNormalize((var_ace2c73882414b8.up - var_ace2c73882414b8.left) / var_9787898f4ce6ad19 + var_ace2c73882414b8.left);
  var_48ac356ca73cdf3e = vectorNormalize((var_ace2c73882414b8.up - var_ace2c73882414b8.right) / var_9787898f4ce6ad19 + var_ace2c73882414b8.right);
  function_37ebdbc8612729e6(var_936c79ab18becce9, var_ace2c73882414b8.spawn_point, var_f1f1f30f31a2ede3, SPAN / 2);
  function_37ebdbc8612729e6(var_936c79ab18becce9, var_ace2c73882414b8.spawn_point, var_48ac356ca73cdf3e, SPAN / 2);
}

function function_cb10b0a77e7ca2c7(var_936c79ab18becce9, spawn_pos, var_ace2c73882414b8, SPAN = level.var_c9376b589ea0723.var_d112281256b3bcf, offset = level.var_c9376b589ea0723.var_6ed34c49f5baf418) {
  height_offset = SPAN;
  var_878aeb488a850ac8 = spawn_pos + var_ace2c73882414b8.up * height_offset;
  var_21d9355069e13cfe = spawn_pos + var_ace2c73882414b8.down * height_offset;
  var_c4d1fb3e0ccd2ef0 = SPAN * 1.414;
  function_37ebdbc8612729e6(var_936c79ab18becce9, var_878aeb488a850ac8, var_ace2c73882414b8.left_down, var_c4d1fb3e0ccd2ef0, offset);
  function_37ebdbc8612729e6(var_936c79ab18becce9, var_878aeb488a850ac8, var_ace2c73882414b8.right_down, var_c4d1fb3e0ccd2ef0, offset);
  function_37ebdbc8612729e6(var_936c79ab18becce9, var_21d9355069e13cfe, var_ace2c73882414b8.right_up, var_c4d1fb3e0ccd2ef0, offset);
  function_37ebdbc8612729e6(var_936c79ab18becce9, var_21d9355069e13cfe, var_ace2c73882414b8.left_up, var_c4d1fb3e0ccd2ef0, offset);
}

function function_4a848b9733fef812(var_936c79ab18becce9, var_ace2c73882414b8, SPAN = level.var_c9376b589ea0723.var_d112281256b3bcf, offset = level.var_c9376b589ea0723.var_6ed34c49f5baf418) {
  var_19bfbcd20e7979c9 = var_ace2c73882414b8.left_up * SPAN + var_ace2c73882414b8.spawn_point;
  var_7e08081498a79ca6 = var_ace2c73882414b8.right_up * SPAN + var_ace2c73882414b8.spawn_point;
  var_1c81a59150f9e259 = var_ace2c73882414b8.left_up * SPAN;
  dot = vectordot(var_1c81a59150f9e259, var_ace2c73882414b8.left);
  var_e13e4747c8dcfdcd = sqrt(squared(SPAN) - squared(dot));
  var_6b989aa0dbe743a9 = var_e13e4747c8dcfdcd * 2;
  function_37ebdbc8612729e6(var_936c79ab18becce9, var_ace2c73882414b8.spawn_point, var_ace2c73882414b8.left_up, SPAN, offset);
  function_37ebdbc8612729e6(var_936c79ab18becce9, var_ace2c73882414b8.spawn_point, var_ace2c73882414b8.right_up, SPAN, offset);
  function_37ebdbc8612729e6(var_936c79ab18becce9, var_ace2c73882414b8.spawn_point, var_ace2c73882414b8.left_down, SPAN, offset);
  function_37ebdbc8612729e6(var_936c79ab18becce9, var_ace2c73882414b8.spawn_point, var_ace2c73882414b8.right_down, SPAN, offset);
  function_37ebdbc8612729e6(var_936c79ab18becce9, var_19bfbcd20e7979c9, var_ace2c73882414b8.down, var_6b989aa0dbe743a9, offset);
  function_37ebdbc8612729e6(var_936c79ab18becce9, var_7e08081498a79ca6, var_ace2c73882414b8.down, var_6b989aa0dbe743a9, offset);
}

function function_73faa9fe56de3ec3(var_936c79ab18becce9, var_ace2c73882414b8, SPAN = level.var_c9376b589ea0723.var_d112281256b3bcf, offset = level.var_c9376b589ea0723.var_6ed34c49f5baf418) {
  var_1c81a59150f9e259 = var_ace2c73882414b8.left_up * SPAN;
  dot = vectordot(var_1c81a59150f9e259, var_ace2c73882414b8.left);
  var_e13e4747c8dcfdcd = sqrt(squared(SPAN) - squared(dot));
  var_6b989aa0dbe743a9 = var_e13e4747c8dcfdcd * 2;
  start_pos = var_ace2c73882414b8.spawn_point + var_ace2c73882414b8.right * var_6b989aa0dbe743a9;
  var_2a4694e6a5bb573a = start_pos + var_ace2c73882414b8.left_up * SPAN;
  var_e2175bb0192cb657 = var_ace2c73882414b8.spawn_point + var_ace2c73882414b8.left_up * SPAN;
  function_37ebdbc8612729e6(var_936c79ab18becce9, start_pos, var_ace2c73882414b8.left, var_6b989aa0dbe743a9 * 2, offset);
  function_37ebdbc8612729e6(var_936c79ab18becce9, var_2a4694e6a5bb573a, var_ace2c73882414b8.left_down, SPAN, offset);
  function_37ebdbc8612729e6(var_936c79ab18becce9, var_2a4694e6a5bb573a, var_ace2c73882414b8.right_down, SPAN, offset);
  function_37ebdbc8612729e6(var_936c79ab18becce9, var_e2175bb0192cb657, var_ace2c73882414b8.left_down, SPAN, offset);
  function_37ebdbc8612729e6(var_936c79ab18becce9, var_e2175bb0192cb657, var_ace2c73882414b8.right_down, SPAN, offset);
}

function function_d85070bf169d204(var_936c79ab18becce9, var_ace2c73882414b8, SPAN = level.var_c9376b589ea0723.var_d112281256b3bcf, offset = level.var_c9376b589ea0723.var_6ed34c49f5baf418) {
  height = SPAN;
  angle = 30;
  var_2e25eba6092fe4fd = height / cos(angle);
  top = var_ace2c73882414b8.spawn_point + var_ace2c73882414b8.down * height;
  function_37ebdbc8612729e6(var_936c79ab18becce9, top, var_ace2c73882414b8.right_up, var_2e25eba6092fe4fd, offset);
  function_37ebdbc8612729e6(var_936c79ab18becce9, top, var_ace2c73882414b8.left_up, var_2e25eba6092fe4fd, offset);
}

function function_b963ba444a18cbca(var_936c79ab18becce9, var_ace2c73882414b8, var_c78b13a16bcfbd9f = 0, SPAN = level.var_c9376b589ea0723.var_d112281256b3bcf, offset = level.var_c9376b589ea0723.var_6ed34c49f5baf418) {
  height = SPAN;
  half_height = height / 2;
  angle = 30;
  var_2e25eba6092fe4fd = height / 3 / cos(angle);
  bottom = var_ace2c73882414b8.spawn_point + var_ace2c73882414b8.down * half_height;
  function_37ebdbc8612729e6(var_936c79ab18becce9, bottom, var_ace2c73882414b8.up, height - var_c78b13a16bcfbd9f, offset);
  top = bottom + var_ace2c73882414b8.up * (height - var_c78b13a16bcfbd9f);
  function_37ebdbc8612729e6(var_936c79ab18becce9, top, var_ace2c73882414b8.right_down, var_2e25eba6092fe4fd, offset);
  function_37ebdbc8612729e6(var_936c79ab18becce9, top, var_ace2c73882414b8.left_down, var_2e25eba6092fe4fd, offset);
}

function function_ea52ee19847a4e4d(var_936c79ab18becce9, var_ace2c73882414b8, SPAN = level.var_c9376b589ea0723.var_d112281256b3bcf, offset = level.var_c9376b589ea0723.var_6ed34c49f5baf418) {
  var_5680a446d5574cb8 = SPAN;
  var_49de4cc129941702 = var_5680a446d5574cb8 / 2;
  var_6b989aa0dbe743a9 = var_5680a446d5574cb8 * 2;
  var_e13e4747c8dcfdcd = var_6b989aa0dbe743a9 / 2;
  var_6527e24560660baf = var_6b989aa0dbe743a9 / 3;
  var_33c3c7a72830622d = var_ace2c73882414b8.spawn_point + var_ace2c73882414b8.right * var_49de4cc129941702;
  var_5ca99b29e55b60b3 = var_ace2c73882414b8.spawn_point + var_ace2c73882414b8.left * var_49de4cc129941702;
  var_d2002d766e269b87 = var_33c3c7a72830622d + var_ace2c73882414b8.up * var_e13e4747c8dcfdcd;
  var_29fc6ec58b685389 = var_5ca99b29e55b60b3 + var_ace2c73882414b8.up * var_e13e4747c8dcfdcd;
  var_16bd4643bb473a97 = var_d2002d766e269b87 + var_6527e24560660baf * var_ace2c73882414b8.down;
  var_77e293b35cc54b1f = var_29fc6ec58b685389 + var_6527e24560660baf * 2 * var_ace2c73882414b8.down;
  var_217d04468fc38eb = vectorNormalize(var_77e293b35cc54b1f - var_16bd4643bb473a97);
  var_e5353850c391afbc = distance(var_33c3c7a72830622d, var_16bd4643bb473a97);
  var_43b7208115dd9c30 = sqrt(squared(var_49de4cc129941702) + squared(var_e5353850c391afbc)) * 2;
  var_16bd4643bb473a97 += var_217d04468fc38eb * level.var_c9376b589ea0723.var_6ed34c49f5baf418;
  var_77e293b35cc54b1f += var_217d04468fc38eb * -1 * level.var_c9376b589ea0723.var_6ed34c49f5baf418;
  var_43b7208115dd9c30 -= level.var_c9376b589ea0723.var_6ed34c49f5baf418 * 2;
  function_37ebdbc8612729e6(var_936c79ab18becce9, var_d2002d766e269b87, var_ace2c73882414b8.down, var_6b989aa0dbe743a9, offset);
  function_37ebdbc8612729e6(var_936c79ab18becce9, var_29fc6ec58b685389, var_ace2c73882414b8.down, var_6b989aa0dbe743a9, offset);
  function_37ebdbc8612729e6(var_936c79ab18becce9, var_16bd4643bb473a97, var_217d04468fc38eb, var_43b7208115dd9c30, offset);
}

function function_93794e26584834d2(var_936c79ab18becce9, var_ace2c73882414b8, SPAN = level.var_c9376b589ea0723.var_d112281256b3bcf, offset = level.var_c9376b589ea0723.var_6ed34c49f5baf418, var_cf2f8f40f38887ff = 0) {
  var_5680a446d5574cb8 = SPAN;
  var_49de4cc129941702 = var_5680a446d5574cb8 / 2;
  var_367ed722597606f0 = int(0.75 * var_5680a446d5574cb8);
  var_16bd4643bb473a97 = var_ace2c73882414b8.spawn_point + var_ace2c73882414b8.right_up * var_49de4cc129941702;
  var_77e293b35cc54b1f = var_ace2c73882414b8.spawn_point + var_ace2c73882414b8.right_down * var_49de4cc129941702;
  var_6cf4c8b93551bf9f = var_16bd4643bb473a97 + var_ace2c73882414b8.left_up * var_367ed722597606f0;
  function_37ebdbc8612729e6(var_936c79ab18becce9, var_6cf4c8b93551bf9f, var_ace2c73882414b8.left_down, var_367ed722597606f0, offset, var_cf2f8f40f38887ff);
  function_37ebdbc8612729e6(var_936c79ab18becce9, var_16bd4643bb473a97, var_ace2c73882414b8.right_down, var_5680a446d5574cb8, offset, var_cf2f8f40f38887ff);
  function_37ebdbc8612729e6(var_936c79ab18becce9, var_77e293b35cc54b1f, var_ace2c73882414b8.left_down, var_367ed722597606f0, offset, var_cf2f8f40f38887ff);
}

function function_aab5434c9d8df856(var_936c79ab18becce9, var_ace2c73882414b8, SPAN = level.var_c9376b589ea0723.var_d112281256b3bcf, offset = level.var_c9376b589ea0723.var_6ed34c49f5baf418) {
  var_19bfbcd20e7979c9 = var_ace2c73882414b8.left_down * SPAN + var_ace2c73882414b8.spawn_point;
  var_7e08081498a79ca6 = var_ace2c73882414b8.right_down * SPAN + var_ace2c73882414b8.spawn_point;
  function_37ebdbc8612729e6(var_936c79ab18becce9, var_ace2c73882414b8.spawn_point, var_ace2c73882414b8.right_down, SPAN, offset);
  function_37ebdbc8612729e6(var_936c79ab18becce9, var_7e08081498a79ca6, var_ace2c73882414b8.left_down, SPAN * 2, offset);
  function_37ebdbc8612729e6(var_936c79ab18becce9, var_ace2c73882414b8.spawn_point, var_ace2c73882414b8.left_down, SPAN, offset);
  function_37ebdbc8612729e6(var_936c79ab18becce9, var_19bfbcd20e7979c9, var_ace2c73882414b8.right_down, SPAN * 2, offset);
}

function function_37ebdbc8612729e6(var_936c79ab18becce9, start_pos, direction, SPAN = level.var_c9376b589ea0723.var_d112281256b3bcf, offset = level.var_c9376b589ea0723.var_6ed34c49f5baf418, var_cf2f8f40f38887ff = 0) {
  var_1a4f3a64a7f979cd = SPAN / offset;
  var_ce16ac20c47bdba6 = ceil(var_1a4f3a64a7f979cd);
  var_226349724812b7a2 = SPAN / var_ce16ac20c47bdba6;
  var_81cb28a61e76c30d = int(SPAN / var_226349724812b7a2) + 1;
  var_c45275327f14efbb = 0;

  while(var_81cb28a61e76c30d > 0) {
    var_27bf268ca6071c5 = var_c45275327f14efbb + randomfloatrange(var_cf2f8f40f38887ff * -1, var_cf2f8f40f38887ff);
    pos = start_pos + var_27bf268ca6071c5 * direction;
    function_b1699e684a9eabc5(var_936c79ab18becce9, pos);
    var_c45275327f14efbb += var_226349724812b7a2;
    var_81cb28a61e76c30d--;
  }
}

function function_b1699e684a9eabc5(var_936c79ab18becce9, pos) {
  if(function_8e94427fac672b3(var_936c79ab18becce9, pos)) {
    var_936c79ab18becce9.var_c010e19266f4f656[var_936c79ab18becce9.var_c010e19266f4f656.size] = pos;
  }
}

function private function_e64f1c508a94947e(spawn_point, end_point, id) {
  var_ace2c73882414b8 = function_87f7644632e40fd5(spawn_point, end_point);
  var_ace2c73882414b8.id = id;

  var_3225c1b0f9000c60 = (randomfloatrange(0, 1), randomfloatrange(0, 1), randomfloatrange(0, 1));
  var_ace2c73882414b8.color = var_3225c1b0f9000c60;

  level.var_c9376b589ea0723.var_e7808d146759ba71[id] = var_ace2c73882414b8;
  return var_ace2c73882414b8;
}

function private function_87f7644632e40fd5(spawn_point, end_point) {
  var_36482969bcf74245 = vectorNormalize(end_point - spawn_point);
  var_46d5f5d2fab76dd0 = vectornormalize2(end_point - spawn_point);
  var_925b811fece938f2 = vectortoangles(var_36482969bcf74245);
  var_e928745efd7f3aa1 = vectortoangles(var_46d5f5d2fab76dd0);
  right = anglestoright(var_925b811fece938f2);
  up = anglestoup(var_925b811fece938f2);
  forward = anglesToForward(var_925b811fece938f2);
  var_a186a7c6b7b53436 = anglesToForward(var_e928745efd7f3aa1);
  left = right * -1;
  backward = forward * -1;
  var_bf30640a063c878e = var_a186a7c6b7b53436 * -1;
  down = up * -1;
  left_up = vectorNormalize((up - left) / 2 + left);
  right_up = vectorNormalize((up - right) / 2 + right);
  left_down = left_up * -1;
  right_down = right_up * -1;
  return {
    #right_down: right_down, #left_down: left_down, #right_up: right_up, #left_up: left_up, #var_bf30640a063c878e: var_bf30640a063c878e, #var_a186a7c6b7b53436: var_a186a7c6b7b53436, #backward: backward, #forward: forward, #down: down, #up: up, #left: left, #right: right, #var_925b811fece938f2: var_925b811fece938f2, #var_46d5f5d2fab76dd0: var_46d5f5d2fab76dd0, #var_36482969bcf74245: var_36482969bcf74245, #end_point: end_point, #spawn_point: spawn_point, #id: level.var_c9376b589ea0723.var_e7808d146759ba71.size
  };
}

function private function_7a077332ac1a9d15(var_936c79ab18becce9, position) {
  projectile = {
    #var_2986a465d7c323a1: 0, #direction: (0, 0, 0), #ent: undefined, #origin: position
  };
  return projectile;
}

function private function_298e7c899a1b398b(var_936c79ab18becce9, projectile) {
  projectile endon(#"projectile_fired");
  projectile.ent = magicbullet(var_936c79ab18becce9.var_91c9b1cde1166322, projectile.origin, projectile.origin + (0, 0, 1), level.var_c9376b589ea0723.var_e919bed0c1d0ed1b);
  projectile.ent endon(#"death");
  original_origin = projectile.ent.origin;

  while(true) {
    projectile.ent.origin = original_origin;
    waitframe();
  }
}

function private function_2bf88cba25ec6ca0() {
  var_936c79ab18becce9 = {
    #var_2168b89bac4ac31c: 0, #var_91c9b1cde1166322: "sat_zombie_virgil_runic_volley_attack", #var_df83aeb6e680727: 0, #var_f86fbef37fe01b39: 0, #var_d550c1576ea0446c: level.var_c9376b589ea0723.var_d550c1576ea0446c, #var_ff7e074e8944592c: level.var_c9376b589ea0723.var_ff7e074e8944592c, #var_57adcd74fec4bfe6: 0, #var_ab4e5b77f4985a58: &function_33db937b622c0c69, #var_47f02b413b18949e: 0, #var_fab36371630b3c68: (0, 0, 0), #var_6a1d94b54f83d888: [], #var_c010e19266f4f656: [], #projectiles: []
  };
  return var_936c79ab18becce9;
}

function private fire_projectile(var_936c79ab18becce9, projectile, var_ace2c73882414b8, var_ab4e5b77f4985a58 = undefined) {
  if(var_936c79ab18becce9.var_f86fbef37fe01b39) {
    return;
  }

  if(!isDefined(var_ab4e5b77f4985a58)) {
    var_ab4e5b77f4985a58 = var_936c79ab18becce9.var_ab4e5b77f4985a58;
  }

  if(var_936c79ab18becce9.var_2168b89bac4ac31c && var_936c79ab18becce9.var_2168b89bac4ac31c > 0) {
    wait randomfloat(var_936c79ab18becce9.var_2168b89bac4ac31c);
  }

  projectile.ent = magicbullet(var_936c79ab18becce9.var_91c9b1cde1166322, projectile.origin, projectile.origin + var_ace2c73882414b8.var_46d5f5d2fab76dd0, level.var_c9376b589ea0723.var_e919bed0c1d0ed1b);
  self thread[[var_ab4e5b77f4985a58]](var_936c79ab18becce9, projectile, var_ace2c73882414b8);
  projectile notify(#"projectile_fired");
}

function private function_f018a1fcd95aeea(var_936c79ab18becce9, var_ace2c73882414b8) {
  self endon(#"death");
  var_cfe5b9bcce72e125 = 0;

  foreach(position in var_936c79ab18becce9.var_c010e19266f4f656) {
    var_936c79ab18becce9.projectiles[var_936c79ab18becce9.projectiles.size] = function_7a077332ac1a9d15(var_936c79ab18becce9, position);

    if(utility::ent_flag("flag_virgil_in_pain")) {
      var_cfe5b9bcce72e125 = 1;
      break;
    }

    if(var_936c79ab18becce9.var_d550c1576ea0446c > 0) {
      wait var_936c79ab18becce9.var_d550c1576ea0446c;
    }
  }

  if(var_cfe5b9bcce72e125) {
    level notify(#"projectile_casting_canceled");
    var_936c79ab18becce9 notify(#"projectile_casting_canceled");
    var_936c79ab18becce9.cancelled = 1;

    foreach(projectile in var_936c79ab18becce9.projectiles) {
      if(isent(projectile.ent)) {
        projectile.ent delete();
      }
    }

    return;
  }

  var_936c79ab18becce9 notify(#"hash_b64e98d14f43d63e");

  if(var_936c79ab18becce9.var_ff7e074e8944592c > 0) {
    wait var_936c79ab18becce9.var_ff7e074e8944592c;
  }

  var_936c79ab18becce9 notify(#"hash_8496d38e9dc210dd");

  foreach(projectile in var_936c79ab18becce9.projectiles) {
    thread fire_projectile(var_936c79ab18becce9, projectile, var_ace2c73882414b8);
  }

  var_936c79ab18becce9.fired = 1;
  var_936c79ab18becce9 notify(#"hash_462e7d9c4cc01609");
}

function private function_463f885bfdea11e9(var_936c79ab18becce9, projectile, var_ace2c73882414b8) {
  var_fc5028259feca0da = 0.75;
  var_a4739a9c80dd346f = randomfloatrange(var_fc5028259feca0da, 1);
  forward_direction = var_936c79ab18becce9.var_57adcd74fec4bfe6 ? vectornormalize2(var_ace2c73882414b8.var_a186a7c6b7b53436) : vectorNormalize(var_ace2c73882414b8.forward);
  var_ad49cf978b575d83 = forward_direction;
  var_df1b7464345b8970 = randomint(2) ? var_ace2c73882414b8.left : var_ace2c73882414b8.right;
  var_b86be1e105caac3a = randomint(2) ? var_ace2c73882414b8.up : var_ace2c73882414b8.down;
  var_ad49cf978b575d83 = vectorlerp(var_df1b7464345b8970, var_ad49cf978b575d83, var_a4739a9c80dd346f);
  var_ad49cf978b575d83 = vectorlerp(var_b86be1e105caac3a, var_ad49cf978b575d83, var_a4739a9c80dd346f);
  var_da3a1cbbe694b617 = level.var_c9376b589ea0723.var_da3a1cbbe694b617;
  target_position = projectile.ent.origin + level.var_c9376b589ea0723.var_ae778f64a9db94d7[var_936c79ab18becce9.var_91c9b1cde1166322] * vectorNormalize(var_ad49cf978b575d83) * var_da3a1cbbe694b617;
  projectile.ent missile_settargetpos(target_position);
  projectile.ent missile_setflightmodedirect();
}

function private function_33db937b622c0c69(var_936c79ab18becce9, projectile, var_ace2c73882414b8) {
  if(!isDefined(var_936c79ab18becce9.movement_direction)) {
    var_3820152e9f3889cf = var_ace2c73882414b8.end_point + (0, 0, var_936c79ab18becce9.var_47f02b413b18949e);
    var_3820152e9f3889cf += var_936c79ab18becce9.var_fab36371630b3c68;
    direction = var_3820152e9f3889cf - var_ace2c73882414b8.spawn_point;
    var_936c79ab18becce9.movement_direction = var_936c79ab18becce9.var_57adcd74fec4bfe6 ? vectornormalize2(direction) : vectorNormalize(direction);
  }

  var_da3a1cbbe694b617 = level.var_c9376b589ea0723.var_da3a1cbbe694b617;
  target_position = projectile.ent.origin + level.var_c9376b589ea0723.var_ae778f64a9db94d7[var_936c79ab18becce9.var_91c9b1cde1166322] * var_936c79ab18becce9.movement_direction * var_da3a1cbbe694b617;
  projectile.ent missile_settargetpos(target_position);
  projectile.ent missile_setflightmodedirect();
}

function private function_df5668c67d2a52ca(var_936c79ab18becce9, projectile, var_ace2c73882414b8) {
  self endon(#"death");
  projectile.ent endon(#"death");
  var_3820152e9f3889cf = var_ace2c73882414b8.end_point + (0, 0, var_936c79ab18becce9.var_47f02b413b18949e);
  z_offset = var_3820152e9f3889cf[2] - var_ace2c73882414b8.spawn_point[2];
  target_position = projectile.ent.origin + var_ace2c73882414b8.up * z_offset;
  target_position += level.var_c9376b589ea0723.var_ae778f64a9db94d7[var_936c79ab18becce9.var_91c9b1cde1166322] * var_ace2c73882414b8.var_46d5f5d2fab76dd0 * level.var_c9376b589ea0723.var_cdce276a7ff32799;
  projectile.ent missile_settargetpos(target_position);
  projectile.ent missile_setflightmodedirect();

  while(projectile.ent.origin[2] > target_position[2]) {
    waitframe();
  }

  function_33db937b622c0c69(var_936c79ab18becce9, projectile, var_ace2c73882414b8);
}

function private function_832ca5add42d6c39(var_936c79ab18becce9, projectile, direction) {
  self endon(#"death");
  projectile.ent endon(#"death");
  var_61189e050912337f = level.var_c9376b589ea0723.var_34af534a44fc6cb3;
  var_90a9fba5073b6a06 = projectile.origin[2];

  while(isDefined(projectile.ent)) {
    var_da3a1cbbe694b617 = level.var_c9376b589ea0723.var_da3a1cbbe694b617;
    target_position = projectile.ent.origin + level.var_c9376b589ea0723.var_ae778f64a9db94d7[var_936c79ab18becce9.var_91c9b1cde1166322] * direction * var_da3a1cbbe694b617;
    target_position = (target_position[0], target_position[1], var_90a9fba5073b6a06 + var_61189e050912337f);
    projectile.ent missile_settargetpos(target_position);
    projectile.ent missile_setflightmodedirect();
    wait level.var_c9376b589ea0723.var_1ad2de468ef57426;
    var_61189e050912337f *= -1;
  }
}

function private function_3a0edb61f00c2b59(var_936c79ab18becce9, projectile, direction) {
  self endon(#"death");
  projectile.ent endon(#"death");
  var_832af57119044364 = 1000;
  var_d7a2ef4218323458 = 900;
  var_6bfb80503de9fd77 = 1000;
  var_5a436dece605234 = 2;
  target_ent = function_9e4de9e8aa8444e2(var_936c79ab18becce9.var_dafadb505a321868.players);
  target_pos = target_ent.origin ?? var_936c79ab18becce9.end_point;
  direction = vectorNormalize(target_pos - projectile.origin);
  mid = projectile.origin + direction * var_832af57119044364;
  control = mid + (0, 0, 1) * var_d7a2ef4218323458;

  if(vectordot(projectile.origin - var_936c79ab18becce9.spawn_point, (0, 1, 0)) > 0) {
    control += (0, 1, 0) * randomintrange(0, var_6bfb80503de9fd77);
  } else {
    control += (0, 1, 0) * randomintrange(0, var_6bfb80503de9fd77) * -1;
  }

  start = projectile.origin;
  end = target_pos;
  var_5a436dece605234 = var_5a436dece605234;
  var_df7ad6e3495b329a = 0;
  var_49b4ef410550d6e3 = gettime();

  while(var_df7ad6e3495b329a <= var_5a436dece605234) {
    frac = math::lerp_fraction(0, var_5a436dece605234, var_df7ad6e3495b329a);
    a = math::lerp(start, control, frac);
    b = math::lerp(control, end, frac);
    new_pos = math::lerp(a, b, frac);
    projectile.ent missile_settargetpos(new_pos);
    projectile.ent missile_setflightmodedirect();
    waitframe();
    var_df7ad6e3495b329a = (gettime() - var_49b4ef410550d6e3) * 0.001;
  }
}

function private function_8e94427fac672b3(var_936c79ab18becce9, pos) {
  var_a99742fed1a3f08e = (int(pos[0]), int(pos[1]), int(pos[2]));
  var_b72e1b6e90f82c5d = string(var_a99742fed1a3f08e);

  if(!var_936c79ab18becce9.var_6a1d94b54f83d888[var_b72e1b6e90f82c5d]) {
    var_936c79ab18becce9.var_6a1d94b54f83d888[var_b72e1b6e90f82c5d] = 1;
    return true;
  }

  return false;
}

function private function_f24afc365c84479e(var_570adf05842ae792, var_936c79ab18becce9, var_ace2c73882414b8) {
  level endon(#"game_ended");
  var_53ec55a8457af8ae = spawnscriptable(var_570adf05842ae792, var_ace2c73882414b8.spawn_point, vectortoangles(var_ace2c73882414b8.forward), undefined);
  var_53ec55a8457af8ae thread function_19fd9ce38ebebcf9(var_936c79ab18becce9);
  var_53ec55a8457af8ae endon(#"hash_7c0994ea068c0896");
  var_936c79ab18becce9 waittill(#"hash_b64e98d14f43d63e");
  var_936c79ab18becce9 waittill(#"hash_8496d38e9dc210dd");
  var_53ec55a8457af8ae setscriptablepartstate(#"fx", #"release");
  wait 5;
  var_53ec55a8457af8ae freescriptable();
}

function private function_19fd9ce38ebebcf9(var_936c79ab18becce9) {
  level endon(#"game_ended");
  level utility::waittill_any_timeout(10, "projectile_casting_canceled");
  self notify(#"hash_7c0994ea068c0896");

  if(var_936c79ab18becce9.cancelled && isDefined(self)) {
    self setscriptablepartstate(#"fx", #"release");
    wait 5;
  }

  if(isDefined(self)) {
    self freescriptable();
  }
}

function private function_c1b92be8c84e8b31(var_ace2c73882414b8) {
  if(!level.var_c9376b589ea0723.var_c4619e08e1b8038d) {
    function_11135981b04b76d5();
  }

  var_434c97aff8de484 = getdvarint(@ "hash_374132d448fd1b28", -1);

  if(var_434c97aff8de484 >= 0) {
    var_ace2c73882414b8 = level.var_c9376b589ea0723.var_e7808d146759ba71[var_434c97aff8de484];
  } else if(!isDefined(var_ace2c73882414b8) && level.var_c9376b589ea0723.var_e7808d146759ba71.size > 0) {
    var_ace2c73882414b8 = function_111dbd9220a7021c();

    if(!isDefined(var_ace2c73882414b8)) {
      var_ace2c73882414b8 = level.var_c9376b589ea0723.var_e7808d146759ba71[randomint(level.var_c9376b589ea0723.var_e7808d146759ba71.size)];
    }
  }

  return var_ace2c73882414b8;
}

function private function_a1acc9e0c94e4899() {
  var_936c79ab18becce9 = function_2bf88cba25ec6ca0();
  var_a6d4519c9449550b = function_c1b92be8c84e8b31(undefined);
  function_b1699e684a9eabc5(var_936c79ab18becce9, var_a6d4519c9449550b.spawn_point);
  level.var_c9376b589ea0723.var_e919bed0c1d0ed1b thread function_f018a1fcd95aeea(var_936c79ab18becce9, var_a6d4519c9449550b);
}

function private function_eca6f67c041ae4d6() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x62>", "<dev string:x75>", &function_7af928da36f7b2ff);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x88>", "<dev string:x9d>", &function_f1a30930eb70c7a3);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xb8>", "<dev string:xcf>", &function_bdb48751d06307f4);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:xec>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x12f>", "<dev string:x14f>", &function_a1acc9e0c94e4899);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x16e>", "<dev string:x184>", &function_9690a2e2cad899c7);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x19c>", "<dev string:x1b9>", &function_8c29dda2d755a106);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1d8>", "<dev string:x1f4>", &function_94936d06ed919c13);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x212>", "<dev string:x228>", &function_ea35954756fb6cf7);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x240>", "<dev string:x257>", &function_fa5336af0bbae879);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x269>", "<dev string:x284>", &function_2c75577e29c3f76e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x29a>", "<dev string:x2b6>", &function_623b1439ca23e6da);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2cd>", "<dev string:x2ea>", &function_a3f94321ada8ceb);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x302>", "<dev string:x31e>", &function_ad68a9825d4838ae);
  devgui::function_cd4e263c1f3018ae("<dev string:x335>", "<dev string:x344>" + "<dev string:x361>", &function_b7ddc6005993a9f4);
  devgui::function_cd4e263c1f3018ae("<dev string:x36a>", "<dev string:x344>" + "<dev string:x375>", &function_b7ddc6005993a9f4);
  devgui::function_cd4e263c1f3018ae("<dev string:x37a>", "<dev string:x344>" + "<dev string:x389>", &function_b7ddc6005993a9f4);
  devgui::function_cd4e263c1f3018ae("<dev string:x392>", "<dev string:x344>" + "<dev string:x3a2>", &function_b7ddc6005993a9f4);
  devgui::function_cd4e263c1f3018ae("<dev string:x3ac>", "<dev string:x344>" + "<dev string:x3b7>", &function_b7ddc6005993a9f4);
  devgui::function_77df7fe7dd273e10();
  level thread function_7767a28b34c55fd1();
}

function private function_f1a30930eb70c7a3(params) {
  level thread function_11135981b04b76d5();
  level.var_c9376b589ea0723.var_e919bed0c1d0ed1b utility::ent_flag_set("<dev string:x3bc>");
}

function private function_bdb48751d06307f4(params) {
  level.var_c9376b589ea0723.var_e919bed0c1d0ed1b utility::ent_flag_clear("<dev string:x3bc>");
}

function private function_b7ddc6005993a9f4(params) {
  if(isDefined(level.var_c9376b589ea0723.var_e919bed0c1d0ed1b)) {
    level.var_c9376b589ea0723.var_e919bed0c1d0ed1b thread zombie_boss_virgil::function_682e7757f916b296(["<dev string:x3dd>", "<dev string:x3f7>", "<dev string:x410>"], undefined);
  }

  if(!level.var_c9376b589ea0723.var_c4619e08e1b8038d) {
    function_11135981b04b76d5();
  }

  wait 1.5;

  switch (params[0]) {
    case #"hash_f4d1cf27213f17b7":
      level thread function_a98e512486b39e1b();
      break;
    case #"hash_4759916c2f74457c":
      level thread function_de74178a852afcc3();
      break;
    case #"hash_84f3c2edbf452d59":
      level thread function_7c60c7ea879031a1();
      break;
    case #"hash_96321d9124476345":
      level thread function_5788cb35533ee34b();
      break;
    case #"hash_6d5c9f6c439f8fb4":
      level thread function_496d5012f8de2596();
      break;
  }
}

function private function_7af928da36f7b2ff() {
  if(level.var_b4e8a4f08652d6f4) {
    level notify(#"hash_cbb273f381cba0d4");
    level.var_b4e8a4f08652d6f4 = 0;
    return;
  }

  level thread function_ff174883ca1bb914();
  level.var_b4e8a4f08652d6f4 = 1;
}

function private function_ff174883ca1bb914() {
  self notify(#"hash_22b276344614cc94");
  self endon(#"hash_22b276344614cc94");
  level endon(#"hash_cbb273f381cba0d4");
  sphere_radius = 50;

  while(true) {
    foreach(var_ace2c73882414b8 in level.var_c9376b589ea0723.var_e7808d146759ba71) {
      sphere(var_ace2c73882414b8.spawn_point, sphere_radius, var_ace2c73882414b8.color);
      sphere(var_ace2c73882414b8.end_point, sphere_radius, var_ace2c73882414b8.color);
      print3d(var_ace2c73882414b8.spawn_point + (0, 0, sphere_radius), "<dev string:x44b>" + var_ace2c73882414b8.id, var_ace2c73882414b8.color);
      print3d(var_ace2c73882414b8.end_point + (0, 0, sphere_radius), "<dev string:x456>" + var_ace2c73882414b8.end_point + "<dev string:x45f>" + var_ace2c73882414b8.id, var_ace2c73882414b8.color);
      line(var_ace2c73882414b8.spawn_point, var_ace2c73882414b8.end_point, var_ace2c73882414b8.color);
      line(var_ace2c73882414b8.spawn_point, var_ace2c73882414b8.spawn_point + var_ace2c73882414b8.var_a186a7c6b7b53436 * 2000, var_ace2c73882414b8.color);
    }

    waitframe();
  }
}

function private function_7767a28b34c55fd1() {
  self notify(#"hash_c463662e6d66fac6");
  self endon(#"hash_c463662e6d66fac6");
  level endon(#"game_ended");

  while(true) {
    level.var_c9376b589ea0723.var_da3a1cbbe694b617 = getdvarint(@ "hash_c9a783444c6258f1", 6);
    level.var_c9376b589ea0723.var_6ed34c49f5baf418 = getdvarint(@ "hash_dd370e452af2d6a1", 100);
    level.var_c9376b589ea0723.var_d112281256b3bcf = getdvarint(@ "hash_1b14136b5038f93e", 500);
    level.var_c9376b589ea0723.var_d550c1576ea0446c = getdvarfloat(@ "hash_bb912ba8e2a4a024", 0.025);
    level.var_c9376b589ea0723.var_ff7e074e8944592c = getdvarfloat(@ "hash_573aca5dd156b251", 0.65);
    level.var_c9376b589ea0723.var_cdce276a7ff32799 = getdvarfloat(@ "hash_35ed5cd5a44f40f2", 1.2);
    level.var_c9376b589ea0723.var_34af534a44fc6cb3 = getdvarfloat(@ "hash_3461d93fe778c818", 2000);
    level.var_c9376b589ea0723.var_1ad2de468ef57426 = getdvarfloat(@ "hash_660e6a5688b7c76d", 1);
    wait 0.5;
  }
}

# /