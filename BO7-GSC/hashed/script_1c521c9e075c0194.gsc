/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1c521c9e075c0194.gsc
**********************************************/

#using script_12f27689484d598;
#using script_16ea1b94f0f381b3;
#using scripts\mp\common\equipment\combataxe.gsc;
#using scripts\mp\common\equipment\mini_sentry.gsc;
#using scripts\mp\common\equipment\tac_insert.gsc;
#using scripts\mp\common\equipment\bunkerbuster.gsc;
#using script_35ea2ad71d73089b;
#using scripts\mp\common\equipment\sensor_grenade.gsc;
#using scripts\mp\common\equipment\trophy_system.gsc;
#using script_400030cfadc03f31;
#using scripts\mp\common\equipment\shock_stick.gsc;
#using script_4d0423a04b5e07d6;
#using scripts\mp\common\equipment\molotov.gsc;
#using scripts\mp\common\equipment\ied.gsc;
#using scripts\mp\common\equipment\c4.gsc;
#using scripts\mp\common\equipment\ammo_box.gsc;
#using script_5f79c84fc810da15;
#using scripts\mp\common\equipment\smart_seeker.gsc;
#using script_6dcf9f54cbf3594f;
#using scripts\mp\common\equipment\decoy_grenade.gsc;
#using script_72b7a9ef90d206fc;
#using scripts\mp\common\equipment\proximity_alarm.gsc;
#using script_d4343cc8d54c793;
#using scripts\common\active_env\utility;
#using scripts\common\utility;
#using scripts\mp\flags;
#using scripts\mp\juggernaut;

#namespace namespace_faf5c640e194ecde;

function main() {
  if(isofflinetoolrun(4)) {
    return;
  }

  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"train", &function_2883653ca6300d6f);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"gates", &function_c56ccb23ec4cf2a8);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_6a8e2e0b1fac1b63", &function_e025f75ff52c5dc7);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_c9b1cacfef8ded41", &function_a8a71dc181155f37);

  level thread function_b7555032599d6b48();
  level thread function_f66f95751c888ef2();
  level thread function_f8811ef20776826();

  var_31f92796ec1bdb5d = getdvarint(@ "hash_5e777e17fa080d85", 0);

  if(var_31f92796ec1bdb5d) {
    level.onplayerconnect = &on_player_connect;
  }
}

function on_player_connect(e_player) {
  if(isbot(e_player)) {
    return;
  }

  e_player thread function_257f2e0038a68596();
  e_player thread function_d09d80aebf9cc158();
  e_player notifyonplayercommand("<dev string:x24>", "<dev string:x31>");
  e_player notifyonplayercommand("<dev string:x24>", "<dev string:x3b>");
}

function private function_b7555032599d6b48() {
  level endon(#"game_ended");
  var_9b56c961bea4363f = getEnt("train_engine", "script_noteworthy");
  var_e62a3aa5d4922385 = function_be375ff430efa065(var_9b56c961bea4363f);
  var_ac2836e23cf100a9 = function_a8ea49d4c21c7c85("train_test");
  var_19b0ba69cf3b7054 = var_ac2836e23cf100a9 function_8e0379ca80bddc88();
  level.var_c47dc0ebcd40f588 = getEnt("train_nav_obstacle", #script_noteworthy);

  if(isDefined(level.var_c47dc0ebcd40f588)) {
    level.var_c47dc0ebcd40f588 thread function_13a5da870a56bf15();
  }

  if(getdvarint(@ "hash_78260c8f15c5000", 0)) {
    return;
  }

  level.var_9b56c961bea4363f = var_9b56c961bea4363f;
  level.var_20dc47089d1f8868 = var_ac2836e23cf100a9;
  level.var_e4fc95b309dcbf16 = var_e62a3aa5d4922385;
  level.var_27bfa909c7410481 = [(750, -2000, 400), (-50, -700, 350), (-50, 700, 350), (750, 2000, 350)];
  var_aaa4069fa53a6dae = getEntArray("gate", #script_noteworthy);
  var_b92c333e1cbede3c = getEnt("gate_clip", #script_noteworthy);
  var_b92c333e1cbede3c linkTo(var_aaa4069fa53a6dae[0]);
  level thread function_51b4b6125cecc777(var_aaa4069fa53a6dae);
  level thread function_448456a500bc4d6d();

  var_48d78dce83d16424 = getdvarint(@ "hash_e344bbfec76a4bae", 0);

  if(var_48d78dce83d16424) {
    var_c0b5d4340f370263 = 10;
    var_65805d061549d8f = var_ac2836e23cf100a9.var_507765af1b6118d2.size;
    var_955247ddf71c38e9 = [];
    level.var_d686e3c9eda313d7 = [];
    level.var_3af133cad5584c82 = [];

    for(i = 0; i < var_65805d061549d8f - 1; i++) {
      for(r = 0; r < var_c0b5d4340f370263; r++) {
        t = r / var_c0b5d4340f370263;
        var_ae1e9b6a93acecff = var_955247ddf71c38e9.size;
        var_955247ddf71c38e9[var_ae1e9b6a93acecff] = function_73867b4f369b65ee(var_ac2836e23cf100a9.var_7c00f823b7c297d4, i, t);

        if(var_ae1e9b6a93acecff > 1) {
          var_7c5e287d726facfa = vectorNormalize(var_955247ddf71c38e9[var_ae1e9b6a93acecff - 1] - var_955247ddf71c38e9[var_ae1e9b6a93acecff]);
          level.var_3af133cad5584c82[var_ae1e9b6a93acecff] = {
            #angles: vectortoangles(var_7c5e287d726facfa), #origin: var_955247ddf71c38e9[var_ae1e9b6a93acecff], #var_7c00f823b7c297d4: var_ae1e9b6a93acecff
          };
        }
      }
    }

    level thread function_2b693c046f1b9fc5(var_955247ddf71c38e9, (0, 1, 0));
    level thread function_36e191cf340244c3(var_e62a3aa5d4922385);
  }
}

function private crush_watcher() {
  level endon(#"game_ended");
  var_2a8e42ed430f1185 = self;
  var_2a8e42ed430f1185 thread utility::function_5ca354a4734a1bd8();
  level waittill(#"hash_83c0c90875c4e1f2");
  var_2a8e42ed430f1185 thread utility::function_9074f7fdf422f8e5();
}

function private function_f45049d6ba04e1f0(var_3f39464619c21e0e) {
  if(isDefined(level.var_c47dc0ebcd40f588)) {
    if(var_3f39464619c21e0e) {
      level.var_c47dc0ebcd40f588 disconnectPaths();
      return;
    }

    level.var_c47dc0ebcd40f588 connectpaths();
  }
}

function private function_13a5da870a56bf15() {
  level endon(#"game_ended");
  level waittill(#"scriptables_ready");
  waitframe();
  self connectpaths();
}

function private function_c56ccb23ec4cf2a8(params) {
  level notify(#"hash_25e8bd1a1836773b");
}

function private function_e025f75ff52c5dc7(params) {
  level notify(#"hash_bfd4b5b4a229ac0");
}

function private function_448456a500bc4d6d(params) {
  level endon(#"game_ended");

  while(true) {
    level waittill(#"hash_bfd4b5b4a229ac0");
    level.var_516a75519780598b = 0;
    level thread function_af8ad8886924f641();
    level thread function_9227e1292fc64cd7();
    level notify(#"hash_25e8bd1a1836773b");
    wait 2.5;
    level.var_516a75519780598b = 1;
    level waittill(#"hash_f1d7a74013de8050");
    level notify(#"hash_25e8bd1a1836773b");
  }
}

function private function_be375ff430efa065(var_48b2eade2737601c) {
  if(!isDefined(var_48b2eade2737601c)) {
    return [];
  }

  var_6dc692eb98feaee1 = [];
  var_3ec20c7ba40a5346 = getEntArray("train_clip", #script_noteworthy);
  var_dac8cc19e4195689 = [];
  level.var_7e467f468a45f847 = [];

  foreach(var_aa51443487c71c68 in var_3ec20c7ba40a5346) {
    var_dac8cc19e4195689[var_aa51443487c71c68.targetname] = var_aa51443487c71c68;
  }

  var_7b3d868807b3c67a = undefined;

  for(i = 0; i < 21; i++) {
    if(i == 0) {
      e_car = var_48b2eade2737601c;
    } else if(isDefined(var_7b3d868807b3c67a.target)) {
      e_car = getEnt(var_7b3d868807b3c67a.target, #targetname);
    }

    if(!isDefined(e_car)) {
      continue;
    }

    e_car markkeyframedmover();
    e_car function_2735e38f58370a0f(1);
    e_car.b_is_active = 0;
    var_8f3629ead0171ba8 = i == 0;
    var_44f037be7f65f270 = i == 20;
    n_length = var_8f3629ead0171ba8 || var_44f037be7f65f270 ? 612 : 511;
    var_dac75f4116c98678 = e_car.origin + anglestoup(e_car.angles) * 176 / 2;
    var_afd74bf62cde8434 = var_8f3629ead0171ba8 || var_44f037be7f65f270 ? "head" : "passenger";
    var_43b3395349221d23 = var_dac8cc19e4195689[var_afd74bf62cde8434];
    var_adc98449cacde534 = spawn("script_model", var_dac75f4116c98678);
    var_adc98449cacde534.angles = (0, 90, 0);

    if(var_44f037be7f65f270) {
      var_adc98449cacde534 addyaw(180);
    }

    var_adc98449cacde534 clonebrushmodeltoscriptmodel(var_43b3395349221d23, 0);
    var_adc98449cacde534 setmoveroptimized(1);
    var_adc98449cacde534 setmoverantilagged(1);
    var_adc98449cacde534 setmovingplatformdef("movingplatform_rotator");
    var_adc98449cacde534 linkTo(e_car);
    e_car.var_aa51443487c71c68 = var_adc98449cacde534;
    level.var_7e467f468a45f847[level.var_7e467f468a45f847.size] = e_car.var_aa51443487c71c68;
    e_car.count = level.var_7e467f468a45f847.size;
    e_car.var_f166f2009ce48f4 = 1;
    e_car.var_aa51443487c71c68.var_f166f2009ce48f4 = 1;
    var_adc98449cacde534 thread function_42950d4b7c7a34b8();
    var_6dc692eb98feaee1[i] = e_car;
    var_7b3d868807b3c67a = e_car;
  }

  return var_6dc692eb98feaee1;
}

function private function_42950d4b7c7a34b8() {
  level endon(#"game_ended");

  while(true) {
    a_params = utility::waittill_any_return_params("touch", "player_pushed");

    if(a_params.size == 0) {
      continue;
    }

    e_ent = a_params[0];

    if(!isPlayer(e_ent) && !isai(e_ent)) {
      e_ent kill(undefined, undefined, undefined, "MOD_CRUSH");
      continue;
    }

    if(isPlayer(e_ent) && isalive(e_ent) && !e_ent.var_68e45a37bdbbde) {
      var_7a68354819a2d519 = level.var_27bfa909c7410481[0];
      var_96083ef31aee47c5 = distancesquared(e_ent.origin, level.var_27bfa909c7410481[0]);

      for(i = 1; i < level.var_27bfa909c7410481.size; i++) {
        dist_sq = distancesquared(e_ent.origin, level.var_27bfa909c7410481[i]);

        if(var_96083ef31aee47c5 > dist_sq) {
          var_96083ef31aee47c5 = dist_sq;
          var_7a68354819a2d519 = level.var_27bfa909c7410481[i];
        }
      }

      e_ent lockdeathcamera(1);
      e_ent function_3d0aa95561289b03(var_7a68354819a2d519);
      e_ent function_6a623c74d49d4e61(e_ent.origin);

      if(e_ent.isjuggernaut && e_ent.var_e4dae87a649544c3) {
        damagedata = spawnStruct();
        damagedata.instantdeath = 1;
        e_ent thread function_99914abfea48e8dc();
        e_ent juggernaut::jugg_removejuggernaut(damagedata);
        e_ent thread function_5c49b4817cb738e1();
        continue;
      }

      function_fec9e972366e2fd6(e_ent);

      if(e_ent.isdeploying) {
        e_ent.nocorpse = 1;
        e_ent killstreakdeploy::streakdeploy_cancelalldeployments();
        e_ent kill(self.origin, e_ent, undefined, "MOD_CRUSH");
        e_ent thread function_5c49b4817cb738e1();
        continue;
      }

      if(e_ent.usingremote == "remote_turret") {
        e_ent thread function_d7843abb87930c9c(self.origin);
        continue;
      }

      e_ent dodamage(999999, e_ent.origin, self, self, "MOD_CRUSH");
    }
  }
}

function private function_fec9e972366e2fd6(player) {
  if(self == level.var_9b56c961bea4363f.var_aa51443487c71c68) {
    v_forward = anglestoright(self.angles);
    var_96d4bdbac5f68d92 = (player.origin[0], player.origin[1], self.origin[2]);
    var_bc999241a86c216c = vectorNormalize(var_96d4bdbac5f68d92 - self.origin);
    var_5edf198e0123e3ad = vectordot(v_forward, var_bc999241a86c216c);

    if(var_5edf198e0123e3ad >= 0.95) {
      player.nocorpse = 1;
    }
  }
}

function private function_d7843abb87930c9c(var_9cfdc7a5333f2638) {
  self notify(#"remoteSentry_deployTabletFinished");
  waitframe();
  self notify(#"hash_7e67061db4b45f79");
  waitframe();
  self notify(#"hash_597999d7b5a801e2");
  wait 1;
  self kill(var_9cfdc7a5333f2638, self, undefined, "MOD_CRUSH");
}

function private function_99914abfea48e8dc() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(isDefined(self)) {
    self.var_68e45a37bdbbde = 1;
    wait 0.3;
    self.var_68e45a37bdbbde = 0;
  }
}

function private function_5c49b4817cb738e1() {
  self stopcinematicforplayer(1, 1);
  wait 0.3;
  self setclientomnvar("ui_using_killstreak_remote", 0);
  self setclientomnvar("ui_mobile_killstreak_is_deploying", 0);
  self stopcinematicforplayer(1, 1);
}

function private function_af8ad8886924f641(params) {
  level endon(#"game_ended");
  level notify(#"hash_8baed298a712dfcb");

  if(!utility::flag_exist("train_is_running")) {
    utility::flag_init("train_is_running");
  }

  utility::flag_set("train_is_running");
  var_9373c01897ad049a = 0;
  level.var_510143b1a5d51d6a = 1;
  level.var_9b56c961bea4363f thread function_feb2954a60fd9e75();
  level thread function_75186a5ccaa487b2();
  level thread function_f45049d6ba04e1f0(1);
  var_57eeec9e996260fe = level.var_9b56c961bea4363f;
  var_ac2836e23cf100a9 = level.var_20dc47089d1f8868;
  var_1b99caa153c5074b = 0;
  var_7f04062d245ba887 = (0, 0, -500);
  var_fea41e0c7a8b1e5c = 52;
  var_96171315f1f3c129 = function_53f2fe0ea54a39d9(var_ac2836e23cf100a9, 4);
  level thread function_ca3318001b4e01f3(var_96171315f1f3c129);
  level thread function_686b120f315f286d(var_96171315f1f3c129);
  var_6a0199dd4514c38a = 21;

  while(true) {
    var_8582cfc8177b140b = undefined;
    var_8805192b840343cb = undefined;

    foreach(var_a45c4677c13cb962, e_car in level.var_e4fc95b309dcbf16) {
      if(var_a45c4677c13cb962 >= var_6a0199dd4514c38a) {
        break;
      }

      var_6036d2ac72b7c9c9 = var_a45c4677c13cb962 == var_6a0199dd4514c38a - 1;
      var_3743b757158dd1ba = 511;
      var_275427e3b77fd990 = var_3743b757158dd1ba / 2;
      var_414af99c676406d1 = var_1b99caa153c5074b + var_3743b757158dd1ba * (1 - var_a45c4677c13cb962);

      if(var_a45c4677c13cb962 == 0) {
        var_414af99c676406d1 += var_fea41e0c7a8b1e5c;
      } else if(var_6036d2ac72b7c9c9) {
        var_414af99c676406d1 -= var_fea41e0c7a8b1e5c;
      }

      if(var_414af99c676406d1 <= var_275427e3b77fd990) {
        continue;
      }

      var_cd1f973fcfb78d1d = var_414af99c676406d1 + var_275427e3b77fd990;
      var_6b00a3b2c643d23d = var_ac2836e23cf100a9.var_4a1fffe38e42262e - var_fea41e0c7a8b1e5c / 2;
      var_8e69c9108657ae63 = var_ac2836e23cf100a9.var_4a1fffe38e42262e * 0.74 - var_fea41e0c7a8b1e5c / 2;

      if(!e_car.b_is_active && !(var_cd1f973fcfb78d1d >= var_6b00a3b2c643d23d)) {
        e_car flagteleport();
        e_car.b_is_active = 1;
        e_car function_8dcc1f24954b4b7b(var_a45c4677c13cb962);
      }

      if(e_car.b_is_active) {
        if(var_cd1f973fcfb78d1d >= var_6b00a3b2c643d23d) {
          function_ab8230d40e82bc8f(e_car);
          e_car thread function_d0f929905bc10ae0(0);
          e_car flagteleport();
          e_car.origin = var_7f04062d245ba887;
          e_car.b_is_active = 0;
          e_car stoploopsound();

          if(var_a45c4677c13cb962 == 0) {
            var_8582cfc8177b140b = undefined;
            e_car notify(#"hash_a58a5f526363c769");
          }

          if(var_6036d2ac72b7c9c9) {
            var_8805192b840343cb = undefined;
            level.var_510143b1a5d51d6a = 0;
            utility::flag_clear("train_is_running");
            return;
          } else {
            continue;
          }
        } else if(var_cd1f973fcfb78d1d >= var_8e69c9108657ae63) {
          if(var_6036d2ac72b7c9c9) {
            level notify(#"hash_f1d7a74013de8050");
            var_9373c01897ad049a = 1;
            level thread function_f45049d6ba04e1f0(0);
          }
        }

        var_db4d9a20022eb10 = var_ac2836e23cf100a9 function_9d5911ddd78256d0(var_414af99c676406d1 + var_275427e3b77fd990, 1);
        var_ee1b07ef59447564 = var_ac2836e23cf100a9 function_9d5911ddd78256d0(var_414af99c676406d1 - var_275427e3b77fd990, 1);
        var_6f0ca03497fcc8a4 = var_db4d9a20022eb10.var_5fb4fe43f49ba675;
        var_dbc41ebf2610eb76 = var_ee1b07ef59447564.var_5fb4fe43f49ba675;

        if(var_a45c4677c13cb962 == 0) {
          var_9a2bc7375c3b1bbb = var_db4d9a20022eb10;
        } else if(var_6036d2ac72b7c9c9) {
          var_ce9dcb1e8a4cde09 = var_ee1b07ef59447564;
        }

        level notify(#"hash_39c3fd45b7ad02e1", var_9a2bc7375c3b1bbb, var_ce9dcb1e8a4cde09, var_9373c01897ad049a);

        if(var_6036d2ac72b7c9c9) {
          var_58e16c74d37240c3 = var_6f0ca03497fcc8a4;
          var_6f0ca03497fcc8a4 = var_dbc41ebf2610eb76;
          var_dbc41ebf2610eb76 = var_58e16c74d37240c3;
        }

        var_dac75f4116c98678 = (var_6f0ca03497fcc8a4 + var_dbc41ebf2610eb76) / 2;
        e_car.origin = var_dac75f4116c98678;
        e_car.angles = vectortoangles(var_6f0ca03497fcc8a4 - var_dbc41ebf2610eb76) - (0, 90, 0);
      }
    }

    if(level.var_516a75519780598b) {
      var_1b99caa153c5074b += 20;
    }

    waitframe();
  }
}

function private function_53f2fe0ea54a39d9(var_ac2836e23cf100a9, var_161d208d93842915 = 1) {
  var_eb8fc40490886d0a = var_ac2836e23cf100a9.var_507765af1b6118d2.size;
  var_5e2047bdbe660e45 = [];

  for(i = 0; i < var_eb8fc40490886d0a; i++) {
    for(j = 0; j < var_161d208d93842915; j++) {
      var_5fb4fe43f49ba675 = function_73867b4f369b65ee(var_ac2836e23cf100a9.var_7c00f823b7c297d4, i, j / var_161d208d93842915);
      var_841e828b8631dec = spawn("script_origin", var_5fb4fe43f49ba675);
      var_5e2047bdbe660e45[var_5e2047bdbe660e45.size] = var_841e828b8631dec;
    }
  }

  var_96171315f1f3c129 = {
    #var_161d208d93842915: var_161d208d93842915, #var_5e2047bdbe660e45: var_5e2047bdbe660e45
  };
  return var_96171315f1f3c129;
}

function private function_8dcc1f24954b4b7b(var_a45c4677c13cb962) {
  e_car = self;

  if(var_a45c4677c13cb962 == 20) {
    var_7fc12f2381b8c043 = "evt_train_end";
  } else {
    switch (var_a45c4677c13cb962 % 4) {
      case 0:
        var_9db120803f4a380f = "a";
        break;
      case 1:
        var_9db120803f4a380f = "b";
        break;
      case 2:
        var_9db120803f4a380f = "c";
        break;
      case 3:
        var_9db120803f4a380f = "d";
        break;
    }

    var_7fc12f2381b8c043 = "evt_train_lp_" + var_9db120803f4a380f;
  }

  e_car playLoopSound(var_7fc12f2381b8c043);
}

function private function_ca3318001b4e01f3(var_96171315f1f3c129) {
  self notify(#"hash_919067d402935477");
  self endon(#"hash_919067d402935477");
  level endon(#"game_ended");

  if(getdvarint(@ "hash_fe1dcc129483e6ad", 0)) {
    level thread function_33103ca1a0bee156(var_96171315f1f3c129.var_5e2047bdbe660e45);
  }

  foreach(var_841e828b8631dec in var_96171315f1f3c129.var_5e2047bdbe660e45) {
    var_841e828b8631dec.b_is_active = 0;
  }

  while(utility::flag("train_is_running")) {
    level waittill(#"hash_39c3fd45b7ad02e1", var_db4d9a20022eb10, var_ee1b07ef59447564, var_9373c01897ad049a);

    if(isDefined(var_db4d9a20022eb10)) {
      var_841e828b8631dec = function_bea2ef6c9ab6e045(var_96171315f1f3c129, var_db4d9a20022eb10);

      if(!var_841e828b8631dec.b_is_active) {
        var_841e828b8631dec.b_is_active = 1;
      }
    }

    if(isDefined(var_ee1b07ef59447564)) {
      var_841e828b8631dec = function_bea2ef6c9ab6e045(var_96171315f1f3c129, var_ee1b07ef59447564);

      if(var_841e828b8631dec.b_is_active) {
        var_841e828b8631dec.b_is_active = 0;
      }
    }
  }

  foreach(var_841e828b8631dec in var_96171315f1f3c129.var_a66713102ef82add) {
    var_841e828b8631dec.b_is_active = 0;
  }
}

function private function_686b120f315f286d(var_a3710ecf5d29662f) {
  self notify(#"hash_827b4292a6242383");
  self endon(#"hash_827b4292a6242383");
  level endon(#"game_ended");

  while(utility::flag("train_is_running")) {
    foreach(var_841e828b8631dec in var_a3710ecf5d29662f.var_5e2047bdbe660e45) {
      if(var_841e828b8631dec.b_is_active) {
        earthquake(0.15, getframeduration() / 1000, var_841e828b8631dec.origin, 300);
        playrumbleonposition("artillery_rumble_light", var_841e828b8631dec.origin);
      }
    }

    waitframe();
  }
}

function private function_bea2ef6c9ab6e045(var_a3710ecf5d29662f, var_746b90613069bc1d) {
  var_aa01d87a2df69eb9 = var_746b90613069bc1d.var_aa01d87a2df69eb9;
  var_af7925bf5051fb5e = var_746b90613069bc1d.var_af7925bf5051fb5e;
  var_b8cffb4446b35425 = var_a3710ecf5d29662f.var_161d208d93842915 * (var_aa01d87a2df69eb9 + var_af7925bf5051fb5e);
  var_b8cffb4446b35425 -= var_b8cffb4446b35425 % 1 / var_a3710ecf5d29662f.var_161d208d93842915;
  var_b8cffb4446b35425 = int(var_b8cffb4446b35425);
  var_841e828b8631dec = var_a3710ecf5d29662f.var_5e2047bdbe660e45[var_b8cffb4446b35425];
  return var_841e828b8631dec;
}

function private function_a8ea49d4c21c7c85(str_targetname) {
  var_7c00f823b7c297d4 = getcsplineid(str_targetname);

  if(!isDefined(var_7c00f823b7c297d4)) {
    return;
  }

  n_count = function_f98522888759e9fb(var_7c00f823b7c297d4);
  var_c143ab00a6021a3f = [];
  var_507765af1b6118d2 = [0];
  var_da8d57493746b8bd = 0;
  var_ebf190540f04053 = 0;
  var_af7925bf5051fb5e = 0;

  var_c84f6f958fdba553 = undefined;

  while(true) {
    v_tangent = function_60ab44df77792b6e(var_7c00f823b7c297d4, var_da8d57493746b8bd, var_af7925bf5051fb5e);
    var_ebf190540f04053 = length(v_tangent);

    if(!var_ebf190540f04053 || var_ebf190540f04053 == 0) {
      return;
    }

    var_c143ab00a6021a3f[var_c143ab00a6021a3f.size] = var_af7925bf5051fb5e;

    if(getdvarint(@ "hash_a05b593fbc6e50ed", 0) != 0) {
      v_origin = function_73867b4f369b65ee(var_7c00f823b7c297d4, var_da8d57493746b8bd, var_af7925bf5051fb5e);

      if(isDefined(var_c84f6f958fdba553)) {
        level thread utility::draw_line_for_time(var_c84f6f958fdba553, v_origin, 1, 1, 1, 1000);
      }

      var_c84f6f958fdba553 = v_origin;
    }

    var_af7925bf5051fb5e += 30 / var_ebf190540f04053;

    while(var_af7925bf5051fb5e > 1) {
      var_af7925bf5051fb5e -= 1;
      var_da8d57493746b8bd += 1;

      if(var_da8d57493746b8bd >= n_count - 1) {
        break;
      }

      var_507765af1b6118d2[var_da8d57493746b8bd] = var_c143ab00a6021a3f.size;
    }

    if(var_da8d57493746b8bd >= n_count - 1) {
      break;
    }
  }

  var_4a1fffe38e42262e = var_c143ab00a6021a3f.size * 30 + var_af7925bf5051fb5e * var_ebf190540f04053;
  return {
    #var_507765af1b6118d2: var_507765af1b6118d2, #var_c143ab00a6021a3f: var_c143ab00a6021a3f, #n_count: n_count, #var_4a1fffe38e42262e: var_4a1fffe38e42262e, #var_7c00f823b7c297d4: var_7c00f823b7c297d4
  };
}

function private function_9d5911ddd78256d0(var_b6081b1b6ba5e8b5, b_looping = 0) {
  assert(function_8e0379ca80bddc88());

  if(b_looping) {
    var_b6081b1b6ba5e8b5 = mod(var_b6081b1b6ba5e8b5, self.var_4a1fffe38e42262e);
  } else if(var_b6081b1b6ba5e8b5 > self.var_4a1fffe38e42262e) {
    return function_73867b4f369b65ee(self.var_7c00f823b7c297d4, self.n_count - 2, 1);
  }

  index = int(min(self.var_c143ab00a6021a3f.size - 1, var_b6081b1b6ba5e8b5 / 30));
  var_4cc526d494224a30 = var_b6081b1b6ba5e8b5 - index * 30;
  var_af7925bf5051fb5e = self.var_c143ab00a6021a3f[index];
  var_da8d57493746b8bd = 0;

  foreach(var_f054dbe0a28772a2, var_a5ed399343114b6d in self.var_507765af1b6118d2) {
    if(index < var_a5ed399343114b6d) {
      break;
    }

    var_da8d57493746b8bd = var_f054dbe0a28772a2;
  }

  var_af7925bf5051fb5e += var_4cc526d494224a30 / length(function_60ab44df77792b6e(self.var_7c00f823b7c297d4, var_da8d57493746b8bd, var_af7925bf5051fb5e));

  while(var_af7925bf5051fb5e > 1) {
    var_af7925bf5051fb5e -= 1;
    var_da8d57493746b8bd = (var_da8d57493746b8bd + 1) % (self.n_count - 1);
  }

  var_5fb4fe43f49ba675 = function_73867b4f369b65ee(self.var_7c00f823b7c297d4, var_da8d57493746b8bd, var_af7925bf5051fb5e);
  var_25244e005cc4431e = {
    #var_af7925bf5051fb5e: var_af7925bf5051fb5e, #var_aa01d87a2df69eb9: var_da8d57493746b8bd, #var_5fb4fe43f49ba675: var_5fb4fe43f49ba675
  };
  return var_25244e005cc4431e;
}

function private function_8e0379ca80bddc88() {
  return isDefined(self.var_7c00f823b7c297d4) && isDefined(self.var_4a1fffe38e42262e) && isDefined(self.var_c143ab00a6021a3f) && isDefined(self.var_507765af1b6118d2) && isDefined(self.n_count);
}

function function_2b693c046f1b9fc5(var_507765af1b6118d2, color) {
  if(!isDefined(color)) {
    color = (1, 1, 1);
  }

  level endon(#"game_ended");

  while(true) {
    var_5d105c69b8511c65 = var_507765af1b6118d2[0];

    for(i = 1; i < var_507765af1b6118d2.size; i++) {
      line(var_5d105c69b8511c65, var_507765af1b6118d2[i], color);
      var_5d105c69b8511c65 = var_507765af1b6118d2[i];
    }

    waitframe();
  }
}

function private function_9227e1292fc64cd7() {
  level endon(#"game_ended");
  var_f328c0d815f9b15 = utility::getStruct("alarm_inside", "script_noteworthy");

  if(!isDefined(var_f328c0d815f9b15)) {
    return;
  }

  playsoundatpos(var_f328c0d815f9b15.origin, "evt_train_alarm_in");
}

function private function_51b4b6125cecc777(var_aaa4069fa53a6dae) {
  level endon(#"game_ended");
  var_8f02ffaa7cc7316e = getnoentvolumearray("crush_zone", #script_noteworthy);
  utility::function_e73b16a1b35af044(var_8f02ffaa7cc7316e);

  for(var_2ffa446d1394a4a0 = 1; true; var_2ffa446d1394a4a0 = !var_2ffa446d1394a4a0) {
    level waittill(#"hash_25e8bd1a1836773b");

    foreach(var_2a8e42ed430f1185 in var_8f02ffaa7cc7316e) {
      var_2a8e42ed430f1185 thread crush_watcher();
    }

    var_b4ea30d31a5f63fc = -2 * var_2ffa446d1394a4a0 + 1;

    foreach(var_12dad7deb9f58051 in var_aaa4069fa53a6dae) {
      var_12dad7deb9f58051 thread function_73b9c132c6efea86(var_2ffa446d1394a4a0);
      var_12dad7deb9f58051 movez(var_b4ea30d31a5f63fc * 172, 5);
    }

    wait 5;
    level notify(#"hash_83c0c90875c4e1f2");
  }
}

function private function_73b9c132c6efea86(var_2ffa446d1394a4a0) {
  level endon(#"game_ended");
  var_12dad7deb9f58051 = self;
  var_12f69542f5329b11 = var_12dad7deb9f58051.origin + (0, 0, 86);
  var_593d66b6723663fb = var_12dad7deb9f58051.origin + (0, 0, 136);
  var_ffdaf28d46523b06 = spawn("script_origin", var_12f69542f5329b11);
  playsoundatpos(var_593d66b6723663fb, "evt_train_alarm_out");
  var_880992b7826eac9a = lookupsoundlength("evt_train_gate_start");
  var_ffdaf28d46523b06 playSound("evt_train_gate_start");
  wait var_880992b7826eac9a / 1000;
  var_ffdaf28d46523b06 playLoopSound("evt_train_gate_loop");
  level waittill(#"hash_83c0c90875c4e1f2");
  var_ffdaf28d46523b06 stoploopsound("evt_train_gate_loop");
  var_880992b7826eac9a = lookupsoundlength("evt_train_gate_end");
  var_ffdaf28d46523b06 playSound("evt_train_gate_end");
  wait var_880992b7826eac9a / 1000;
}

function private function_f66f95751c888ef2() {
  level endon(#"game_ended");

  if(getdvarint(@ "hash_2740fbc6f07d63fd", 0)) {
    return;
  }

  if(level.prematchperiod > 0) {
    flags::gameflagwait("prematch_done");
  }

  n_start_time = gettime();
  var_a3f6c14f3ac0f268 = getdvarint(@ "hash_742a8ac3dbea63fe", 150) * 1000;

  while(true) {
    var_4aecf4a42bd3345b = gettime() - n_start_time;

    if(var_4aecf4a42bd3345b >= var_a3f6c14f3ac0f268) {
      function_e025f75ff52c5dc7();
      n_start_time = gettime();
    }

    waitframe();
  }
}

function private function_f8811ef20776826() {
  level.var_4f976f4af41f874a = [];
  level.var_4f976f4af41f874a["equip_c4"] = &function_daa0d160fe0b404a;
  level.var_4f976f4af41f874a["equip_ied"] = &function_4b152e4e49c1e9ed;
  level.var_4f976f4af41f874a["equip_shockstick"] = &function_dcda743fff0571bb;
  level.var_4f976f4af41f874a["equip_thermobaric_grenade"] = &function_fb09304cb964c412;
  level.var_4f976f4af41f874a["equip_molotov"] = &function_c24ab978ee5d24f1;
  level.var_4f976f4af41f874a["equip_smoke"] = &function_dad8046a0d0bb95e;
  level.var_4f976f4af41f874a["equip_combataxe"] = &function_940b7cfda2a66aef;
  level.var_4f976f4af41f874a["equip_cluster_grenade"] = &function_c2c55411b0272894;
  level.var_4f976f4af41f874a["equip_bunkerbuster"] = &function_4f0195dd99a85af1;
  level.var_4f976f4af41f874a["equip_mini_sentry"] = &mini_sentry::function_ec8447ff35a8ead4;
  level.var_4f976f4af41f874a["equip_decoy"] = &decoy_grenade::_destroy;
  level.var_4f976f4af41f874a["equip_sensor_grenade"] = &sensor_grenade::destroy_sensor_grenade;
  level.var_4f976f4af41f874a["equip_proximity_alarm"] = &proximity_alarm::proximity_alarm_destroy;
  level.var_4f976f4af41f874a["equip_smart_seeker"] = &smart_seeker::function_16e1c3f278107106;
  level.var_4f976f4af41f874a["equip_drone_launcher"] = &function_ea0615f3b8d3ec16;
  level.var_4f976f4af41f874a["super_drone_launcher"] = &function_6ead10556500a837;
  level.var_4f976f4af41f874a["equip_combat_hologram"] = &function_37074b691b661ac1;
  level.var_4f976f4af41f874a["super_ammo_drop"] = &function_609bdc259a906fbc;
  level.var_4f976f4af41f874a["equip_tac_insert"] = &function_dfc8591f7c7023ed;
  level.var_4f976f4af41f874a["equip_trophy"] = &function_9ae3905c6a5c1b67;
  level.var_4f976f4af41f874a["equip_landmine"] = &function_36f1cdde50bcc897;
  level.var_4f976f4af41f874a["equip_gas_trap_plantable"] = &gas_trap::gas_trap_destroy;
  level.var_4f976f4af41f874a["equip_jammer"] = &jammer::jammer_destroy;
  level.var_4f976f4af41f874a["super_combat_link"] = &namespace_bd369e5c649bd92b::function_2591addd453cc91d;
  level.var_4f976f4af41f874a["dawg"] = &function_b82280a13ea43f14;
  level.var_4f976f4af41f874a["missile_turret"] = &function_85103ed458952b83;
  level.var_4f976f4af41f874a["remote_turret"] = &function_7740e864b7858226;
  level.var_4f976f4af41f874a["airdrop_crate"] = &function_5bdbd24ac8f02fa8;
  level.var_4f976f4af41f874a["sabattack_flag"] = &function_25ed35be50b8574;
}

function private destroy_ent(ent, var_215b31ffda04019b) {
  if(arraycontains(["equip_cluster_grenade_submunition", "equip_semtex", "equip_frag", "equip_emp"], var_215b31ffda04019b)) {
    ent detonate();
    return;
  }

  if(arraycontains(["rcxd", "sniper_drone", "tank_drone", "ground_drone_unit"], var_215b31ffda04019b)) {
    ent dodamage(999999, self.origin);
    return;
  }

  if(isDefined(level.var_4f976f4af41f874a[var_215b31ffda04019b])) {
    ent thread[[level.var_4f976f4af41f874a[var_215b31ffda04019b]]]();
  }
}

function private function_d0f929905bc10ae0(var_c349922ed8ad2007) {
  var_e3b5f9b5bbe75a4a = [[level.getactiveequipmentarray]]();
  var_dab072d2afa4788b = arraycombine(level.activekillstreaks, var_e3b5f9b5bbe75a4a, level.grenades, level.vehicle.all, level.cratedata.crates);
  var_dab072d2afa4788b = function_5713d46873b29625(var_dab072d2afa4788b);
  var_dab072d2afa4788b = arrayremoveduplicates(var_dab072d2afa4788b);

  if(0 && isDefined(level.var_e4d7f49e8039a388)) {
    var_dab072d2afa4788b[var_dab072d2afa4788b.size] = level.var_e4d7f49e8039a388;
  }

  foreach(ent in var_dab072d2afa4788b) {
    var_842c3f33040cc831 = function_5e9cd01d92881b38(ent);
    function_8951543f6006ab82(ent, var_842c3f33040cc831, var_c349922ed8ad2007);
  }
}

function private function_feb2954a60fd9e75() {
  level endon(#"game_ended");
  self endon(#"hash_a58a5f526363c769");

  while(level.var_510143b1a5d51d6a) {
    function_d0f929905bc10ae0(1);
    waitframe();
  }
}

function private function_75186a5ccaa487b2() {
  level endon(#"game_ended");

  while(level.var_510143b1a5d51d6a) {
    function_e064a0c1f1b3176b();
    waitframe();
  }
}

function private function_5e9cd01d92881b38(ent) {
  if(isDefined(ent.equipmentref)) {
    return ent.equipmentref;
  }

  if(isDefined(ent.streakname)) {
    return ent.streakname;
  }

  if(isDefined(ent.streakref)) {
    return ent.streakref;
  }

  if(isDefined(ent.superref)) {
    return ent.superref;
  }

  if(ent == level.var_e4d7f49e8039a388) {
    return "sabattack_flag";
  }
}

function private function_8951543f6006ab82(ent, targetref, var_c349922ed8ad2007) {
  var_9cc54dfa89450726 = distancesquared(self.origin, ent.origin);

  if(var_c349922ed8ad2007) {
    var_89beee78faf43c2d = 0.988;
    var_dbfbc334e0db80ec = ent.origin[2] - self.origin[2] > 150;

    if(var_dbfbc334e0db80ec) {
      return;
    }

    v_forward = anglestoright(self.angles);
    var_1b6f68f579f6fa58 = (ent.origin[0], ent.origin[1], self.origin[2]);
    var_5edf198e0123e3ad = vectordot(v_forward, vectorNormalize(self.origin - var_1b6f68f579f6fa58));
    var_6e6aa6f8a8b5c8e5 = targetref == "airdrop_crate";

    if(var_6e6aa6f8a8b5c8e5) {
      var_c4f22d2856d3e70b = abs(vectordot(v_forward, anglestoright(ent.angles)));
      var_89beee78faf43c2d -= var_c4f22d2856d3e70b * 0.2;
    }

    if(var_5edf198e0123e3ad >= var_89beee78faf43c2d && var_9cc54dfa89450726 < 150000) {
      ent.var_95bfba95499bb5ee = 0;
      destroy_ent(ent, targetref);
    }

    return;
  }

  if(var_9cc54dfa89450726 < 300000) {
    ent.var_95bfba95499bb5ee = 1;
    destroy_ent(ent, targetref);
  }
}

function private function_e064a0c1f1b3176b() {
  if(level.molotov.scriptables.size) {
    foreach(var_257b5a1695700f7f in level.molotov.scriptables) {
      foreach(var_e2f95457ce64cadf in level.var_7e467f468a45f847) {
        var_97c07ff9c9fb64b7 = distancesquared(var_e2f95457ce64cadf.origin, var_257b5a1695700f7f.origin);

        if(var_97c07ff9c9fb64b7 < 100000) {
          var_257b5a1695700f7f function_13e4627eee678242(var_e2f95457ce64cadf);
          return;
        }
      }
    }
  }
}

function function_bcb424fdeb938d96() {}

function function_daa0d160fe0b404a() {
  if(isDefined(self.var_95bfba95499bb5ee) && self.var_95bfba95499bb5ee) {
    c4::c4_delete(0, 0);
    return;
  }

  c4::c4_explode(self);
}

function function_4b152e4e49c1e9ed() {
  ied::ied_explode(self);
}

function function_fb09304cb964c412() {
  self notify(#"instant_explode");
}

function function_dcda743fff0571bb() {
  shock_stick::shockstick_destroy(0);
}

function function_c24ab978ee5d24f1() {
  molotov::function_884f345c3db7df55();
}

function function_13e4627eee678242(var_6188706888afc67) {
  thread molotov::molotov_pool_end(1);
}

function function_dad8046a0d0bb95e() {
  self detonate();
}

function function_c2c55411b0272894() {
  self stopsounds();
  self detonate();
}

function function_940b7cfda2a66aef() {
  level endon(#"game_ended");
  wait 0.1;
  combataxe::function_9d8f65a089e1b61();
}

function function_4f0195dd99a85af1() {
  bunkerbuster::_detonate(self);
}

function function_ea0615f3b8d3ec16() {
  drone_launcher::function_8ef85b782b966479(undefined, 0);
}

function function_6ead10556500a837() {
  drone_launcher::function_29a35e16524e5519(undefined, 1);
}

function function_37074b691b661ac1() {
  combat_hologram::function_a1760bfbab69a563(undefined, 1);
}

function function_609bdc259a906fbc() {
  ammo_box::ammobox_delete(1, 1);
}

function function_dfc8591f7c7023ed() {
  tac_insert::tacinsert_destroy(1);
}

function function_9ae3905c6a5c1b67() {
  trophy_system::trophy_destroy(1);
}

function function_36f1cdde50bcc897() {
  if(isDefined(self.var_95bfba95499bb5ee) && self.var_95bfba95499bb5ee) {
    thread utility::callsharedfunc(#"landmine", #"deletemine");
    return;
  }

  thread utility::callsharedfunc(#"landmine", #"hash_e6633009f3a8858a");
}

function function_85103ed458952b83() {
  self notify(#"kill_turret", 1, 1);
}

function function_b82280a13ea43f14() {
  self.var_c4e26a8fd03fdeea = 1;
  self.var_4e066f8aa40be1ae = 1;
  self dodamage(999999, self.origin, undefined, undefined, "MOD_CRUSH");
}

function function_7740e864b7858226() {
  self notify(#"kill_turret", 1, 1, 0, 1);
}

function function_5bdbd24ac8f02fa8() {
  level endon(#"game_ended");

  if(self.cratetype == "dawg") {
    dawg_mp::oncrateactivated(1);
    waitframe();
    self.dawg function_b82280a13ea43f14();
    return;
  }

  if(self.cratetype == "killstreak") {
    self.boobytrapped = 1;
    self.var_53caaa320dbae415 = 1;
    self.var_88529b256d95a199 = 0;
    thread airdrop::capturecrate(undefined);
    self notify(#"carepackage_detonated");
    thread airdrop::deletecrateimmediate();
  }
}

function function_25ed35be50b8574() {
  level endon(#"game_ended");
  wait 0.1;
  level.flagstate = "reset";
  level notify(#"flag_state_changed");
}

function function_fe0e76033247e089() {}

function private function_2883653ca6300d6f(params) {
  level.var_516a75519780598b = 1;
  level thread function_af8ad8886924f641();
}

function private function_257f2e0038a68596() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"hash_b8b1c5eee7eaa834");
    function_a8a71dc181155f37(undefined);
  }
}

function private function_d09d80aebf9cc158() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"weapon_inspect");
    function_e025f75ff52c5dc7();
  }
}

function private function_33103ca1a0bee156(var_12523d3da2c98f9b) {
  self notify(#"hash_8b52d9886a93d0f7");
  self endon(#"hash_8b52d9886a93d0f7");
  level endon(#"game_ended");

  while(utility::flag("<dev string:x45>")) {
    foreach(var_841e828b8631dec in var_12523d3da2c98f9b) {
      var_c9e35826ee79c05c = var_841e828b8631dec.b_is_active ? (0, 1, 0) : (1, 0, 0);
      str_text = var_841e828b8631dec.b_is_active ? "<dev string:x56>" : "<dev string:x5e>";
      debugstar(var_841e828b8631dec.origin, var_c9e35826ee79c05c, 1, str_text);
    }

    waitframe();
  }
}

function private function_36e191cf340244c3(var_6dc692eb98feaee1) {
  level endon(#"game_ended");
  var_cd55eea067c5cdf1 = (1, 1, 1);
  var_4956dc85af93f803 = (0, 1, 0);

  while(true) {
    for(i = 0; i < var_6dc692eb98feaee1.size; i++) {
      car = var_6dc692eb98feaee1[i];
      n_length = i == 0 || i == 20 ? 612 : 511;
      center = car.origin;
      front = car.origin + anglesToForward(car.angles + (0, 90, 0)) * n_length / 2;
      back = car.origin - anglesToForward(car.angles + (0, 90, 0)) * n_length / 2;
      debugstar(front, var_cd55eea067c5cdf1, 1, "<dev string:x62>" + i + "<dev string:x64>", 2);
      debugstar(back, var_cd55eea067c5cdf1, 1, "<dev string:x62>" + i + "<dev string:x6c>", 2);
      debugstar(center, var_4956dc85af93f803, 1, "<dev string:x62>" + i + "<dev string:x73>", 2);
    }

    waitframe();
  }
}

function private function_a8a71dc181155f37(params) {
  level.var_516a75519780598b = !level.var_516a75519780598b;
}

# /