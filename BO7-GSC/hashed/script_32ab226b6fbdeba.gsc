/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_32ab226b6fbdeba.gsc
*********************************************/

#using script_11083f13727030d8;
#using script_353e34c229ca1589;
#using script_37a945f9ae16cee7;
#using script_3c8ea7f78632414c;
#using script_44280f644740bac;
#using script_4f9ce8d249a99f4a;
#using script_791d33f366fa4602;
#using scripts\common\utility;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;

#namespace namespace_27888f54e9b5bb16;

function init() {
  level endon(#"game_ended");

  var_579f0804528a0dd2 = "<dev string:x24>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x45>", "<dev string:x58>", &function_6b14346b00be4ec5, var_579f0804528a0dd2, "<dev string:x5c>", undefined);
  }

  var_579f0804528a0dd2 = "<dev string:x62>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x97>", "<dev string:x58>", &function_47a6f1c8ef24d7a9, var_579f0804528a0dd2, "<dev string:x5c>", undefined);
  }

  var_579f0804528a0dd2 = "<dev string:xad>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:xde>", "<dev string:x58>", &function_2f3eecfa5a742d60, var_579f0804528a0dd2, "<dev string:x5c>", undefined);
  }

  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_cc391870082dcf41.var_44f7e6549b9e6660 = {
    #var_2432c465f4c82730: [], #var_3523439287b94b71: 0, #var_586f225864ecfb50: 0, #var_fd4537658eddb311: 0, #var_4b15c6bc82854648: 0
  };
  var_cc391870082dcf41.var_44f7e6549b9e6660.var_5b43e88a528bcbfd = utility::function_6f5d2e1f1ff70482(getdvarint(@ "hash_756e1b5cd766a0f4", var_cc391870082dcf41.var_2fbbb592a4127a39.var_7f464a02983f1fb ?? 100));
  var_cc391870082dcf41.var_44f7e6549b9e6660.var_bc27ac64ea592610 = getdvarint(@ "hash_ecede5d88f6deed", var_cc391870082dcf41.var_2fbbb592a4127a39.var_b613f90dec296780 ?? 720000);

  if(!isDefined(var_cc391870082dcf41.var_2750a906451d1008)) {
    var_cc391870082dcf41.var_2750a906451d1008 = [];
  }

  level thread function_becc3e076da59d8();
  setomnvar(o "hash_abf03ca7c59c275", -1);
}

function function_341bd1e1d757b178() {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_cc391870082dcf41.var_44f7e6549b9e6660.var_4b15c6bc82854648 = 1;
  var_cc391870082dcf41.var_44f7e6549b9e6660.var_586f225864ecfb50 = gettime();
}

function function_2cd83eafed2d9a50() {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_cc391870082dcf41.var_44f7e6549b9e6660.var_fd4537658eddb311 = 1;
  var_cc391870082dcf41.var_44f7e6549b9e6660.var_3523439287b94b71 = gettime();
}

function function_853cc26a8cd32347() {
  self notify(#"hash_7344fc9ce3390792");
  self endon(#"hash_7344fc9ce3390792");
  level endon(#"game_ended");
  var_44f7e6549b9e6660 = game[#"hash_afc5977efa9bd5cf"].var_44f7e6549b9e6660;

  while(true) {
    if(!var_44f7e6549b9e6660.var_4b15c6bc82854648) {
      continue;
    }

    if(var_44f7e6549b9e6660.var_fd4537658eddb311) {
      break;
    }

    var_da2142e8cf5376b6 = function_a3a4bf509f50b65e();

    foreach(player in level.players) {
      function_40f18858f93418b(player, var_da2142e8cf5376b6);
    }

    wait var_44f7e6549b9e6660.var_5b43e88a528bcbfd;
  }
}

function private function_becc3e076da59d8() {
  self notify(#"hash_3f4db8cf30a80239");
  self endon(#"hash_3f4db8cf30a80239");
  level endon(#"game_ended");
  flags::function_2f3408423ccc9b2e("prematch_done");
  var_4ed450b3c3cd419 = 0;

  while(true) {
    timeremaining = int(gamelogic_mp::gettimeremaining());

    if(timeremaining < 11000 && timeremaining >= 0) {
      setomnvar(o "hash_abf03ca7c59c275", int(utility::function_6f5d2e1f1ff70482(timeremaining)));

      if(!var_4ed450b3c3cd419) {
        var_4ed450b3c3cd419 = 1;

        foreach(player in level.players) {
          player namespace_26d230c726563961::playlocalsoundfx(#"countdown_warning");
        }
      }
    }

    waitframe();
  }
}

function function_a3a4bf509f50b65e() {
  var_44f7e6549b9e6660 = game[#"hash_afc5977efa9bd5cf"].var_44f7e6549b9e6660;

  if(!var_44f7e6549b9e6660.var_4b15c6bc82854648 || var_44f7e6549b9e6660.var_586f225864ecfb50 < 0) {
    return 0;
  }

  if(var_44f7e6549b9e6660.var_fd4537658eddb311) {
    var_da2142e8cf5376b6 = var_44f7e6549b9e6660.var_3523439287b94b71 - var_44f7e6549b9e6660.var_586f225864ecfb50;
    return var_da2142e8cf5376b6;
  }

  currenttimems = gettime();
  var_da2142e8cf5376b6 = currenttimems - var_44f7e6549b9e6660.var_586f225864ecfb50;

  if(var_da2142e8cf5376b6 < 0) {
    assertmsg("<dev string:xf7>");
    var_da2142e8cf5376b6 = 0;
  }

  return var_da2142e8cf5376b6;
}

function function_76ba268d368eed64(player) {
  currenttime = gettime();
  var_b6fb06989a9ed9c9 = currenttime - player.var_1ae950ea7671389d.var_a882e795141bf183;
  return var_b6fb06989a9ed9c9;
}

function function_99b4e6f99655aaf8(player) {
  currenttime = gettime();
  var_b6fb06989a9ed9c9 = currenttime - player.var_1ae950ea7671389d.var_2dbea8ea2c8af83b;
  return var_b6fb06989a9ed9c9;
}

function function_96f81f582f42c16c(player) {
  currenttime = gettime();
  var_2d10d7f654c64c81 = currenttime - player.var_1ae950ea7671389d.var_5271a39f8b21d4a3;
  return var_2d10d7f654c64c81;
}

function function_dd9b2c9be9a1c678(player) {
  currenttime = gettime();
  var_2d10d7f654c64c81 = currenttime - player.var_1ae950ea7671389d.var_b2c9df167adcea1b;
  return var_2d10d7f654c64c81;
}

function function_40f18858f93418b(player, var_da2142e8cf5376b6) {
  player setclientomnvar("ui_free_run_timer_time", player.var_1ae950ea7671389d.var_b84d513c2e04b50e ?? utility::function_6f5d2e1f1ff70482(var_da2142e8cf5376b6));
}

function function_b5fd5ae9eb439ed5(player) {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  guid = player player::getuniqueid();
  var_180d0632f74d285a = function_a3a4bf509f50b65e();
  var_7ae5e59ac5735b1d = {
    #var_da2142e8cf5376b6: var_180d0632f74d285a, #guid: guid
  };
  var_cc391870082dcf41.var_44f7e6549b9e6660.var_2432c465f4c82730[var_cc391870082dcf41.var_44f7e6549b9e6660.var_2432c465f4c82730.size] = var_7ae5e59ac5735b1d;
  var_1112a71b5834aa94 = var_cc391870082dcf41.var_44f7e6549b9e6660.var_2432c465f4c82730.size;
  var_eba2d71fb462c8e4 = function_dc67948b753f1bc6(var_1112a71b5834aa94);
  player.teamplacement = var_1112a71b5834aa94;
  var_cd9344241b3bfdd0 = max(var_180d0632f74d285a - player.var_1ae950ea7671389d.var_f5a96581fe746943, 0);

  if(!isDefined(player.pers[#"hash_44075ed7de742648"])) {
    player.pers[#"hash_44075ed7de742648"] = {};
  }

  player.pers[#"hash_44075ed7de742648"].totaltime = var_cd9344241b3bfdd0;

  if(var_eba2d71fb462c8e4) {
    player thread points::doscoreevent(var_eba2d71fb462c8e4);
  }

  function_e727d44909823051(player, var_180d0632f74d285a);
  function_b03b92a632497cb8(player);
  player notify(#"hash_9e9bf21e01b8eb5", var_1112a71b5834aa94);
  player.var_1ae950ea7671389d.var_b84d513c2e04b50e = utility::function_6f5d2e1f1ff70482(var_180d0632f74d285a);
  player.var_1ae950ea7671389d.var_328df64682b9ec5c = gettime();
  player stats::setextrascore3(int(var_180d0632f74d285a / 100));
  player setclientomnvar(o "hash_f8517f1f45d710d4", utility::function_6f5d2e1f1ff70482(player.var_1ae950ea7671389d.var_328df64682b9ec5c - var_cc391870082dcf41.var_44f7e6549b9e6660.var_586f225864ecfb50));
  player setclientomnvar(o "hash_27cd22e0f42aab0a", 1);
}

function function_b02442a42a7c59d9(player) {
  guid = player player::getuniqueid();

  foreach(index, var_7ae5e59ac5735b1d in game[#"hash_afc5977efa9bd5cf"].var_44f7e6549b9e6660.var_2432c465f4c82730) {
    if(var_7ae5e59ac5735b1d.guid == guid) {
      return index;
    }
  }
}

function function_bccf2e7ccbcd2299(player) {
  var_1112a71b5834aa94 = function_b02442a42a7c59d9(player);

  if(!isDefined(var_1112a71b5834aa94)) {
    return false;
  } else if(var_1112a71b5834aa94 > 2) {
    return false;
  }

  return true;
}

function private function_dc67948b753f1bc6(var_12ece92bc5316787) {
  switch (var_12ece92bc5316787) {
    case 1:
      return #"hash_9cba676c1f43dc1c";
    case 2:
      return #"hash_ccc1fc9876376e6a";
    case 3:
      return #"hash_5c58bc5356411a47";
    case 4:
      return #"hash_81dac381451ad85a";
    case 5:
      return #"hash_4a60916c81bbe8cb";
    default:
      return #"hash_2efc64d1008176b6";
  }
}

function function_28ad61cb6b5e840c(player) {
  var_2432c465f4c82730 = game[#"hash_afc5977efa9bd5cf"].var_44f7e6549b9e6660.var_2432c465f4c82730;
  guid = player player::getuniqueid();

  foreach(var_7ae5e59ac5735b1d in var_2432c465f4c82730) {
    if(var_7ae5e59ac5735b1d.guid == guid) {
      return true;
    }
  }

  return false;
}

function function_c590a853e39425f8() {
  foreach(player in level.players) {
    if(!function_28ad61cb6b5e840c(player)) {
      return false;
    }
  }

  return true;
}

function function_1705192ef6e67ca7(player, checkpoint) {
  guid = player player::getuniqueid();

  if(checkpoint.var_e7524bbf3eaa3688[guid]) {
    return true;
  }

  return false;
}

function function_ad72883c191a0570(player, checkpoint) {
  if(!isDefined(checkpoint.var_e7524bbf3eaa3688)) {
    checkpoint.var_e7524bbf3eaa3688 = [];
  }

  guid = player player::getuniqueid();
  var_e71edf491faa3f73 = namespace_ded8111a82138b68::function_2a11cd287cd4fdc1(checkpoint);
  checkpoint.var_e7524bbf3eaa3688[guid] = {
    #var_da2142e8cf5376b6: function_a3a4bf509f50b65e(), #var_c2f9f0ea2db1472f: checkpoint.var_e7524bbf3eaa3688.size, #var_e71edf491faa3f73: var_e71edf491faa3f73, #zoneindex: checkpoint.zoneindex, #var_9edcb06427e136cc: checkpoint.var_9edcb06427e136cc
  };
}

function function_5c97a2de0e27328a(player, checkpoint) {
  guid = player player::getuniqueid();
  var_4f0cd154217d588d = checkpoint.var_e7524bbf3eaa3688[guid];

  if(var_4f0cd154217d588d) {
    return var_4f0cd154217d588d.var_c2f9f0ea2db1472f;
  }
}

function private function_c732d7d380a7b861(player, checkpoint) {
  guid = player player::getuniqueid();
  var_4f0cd154217d588d = checkpoint.var_e7524bbf3eaa3688[guid];

  if(var_4f0cd154217d588d) {
    return var_4f0cd154217d588d.var_da2142e8cf5376b6;
  }
}

function function_a0cad25ab7e3540d() {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_cc391870082dcf41.var_2750a906451d1008 = [];
  var_7f6b8b00be70706 = var_cc391870082dcf41.var_afad088dc0cd7ba7.size;
  var_a6fd6dbb1080753a = [];

  for(var_aaa5f637dc883353 = var_7f6b8b00be70706; var_aaa5f637dc883353 > 0; var_aaa5f637dc883353--) {
    var_aa316401a0aed86 = var_cc391870082dcf41.var_afad088dc0cd7ba7[var_aaa5f637dc883353].size;

    for(var_b59cfe2ffa202553 = var_aa316401a0aed86; var_b59cfe2ffa202553 >= 0; var_b59cfe2ffa202553--) {
      var_a2a675cd5ce7825 = var_cc391870082dcf41.var_afad088dc0cd7ba7[var_aaa5f637dc883353][var_b59cfe2ffa202553].checkpoint;

      foreach(guid, var_d798c19f3f523323 in var_a2a675cd5ce7825.var_e7524bbf3eaa3688) {
        if(var_a6fd6dbb1080753a[guid]) {
          continue;
        }

        var_a6fd6dbb1080753a[guid] = 1;
        var_b2ceb6d5c790fba0 = {
          #var_da2142e8cf5376b6: var_d798c19f3f523323.var_da2142e8cf5376b6, #var_e71edf491faa3f73: var_d798c19f3f523323.var_e71edf491faa3f73, #zoneindex: var_d798c19f3f523323.zoneindex, #var_9edcb06427e136cc: var_d798c19f3f523323.var_9edcb06427e136cc, #guid: guid
        };
        var_cc391870082dcf41.var_2750a906451d1008[var_cc391870082dcf41.var_2750a906451d1008.size] = var_b2ceb6d5c790fba0;
      }
    }
  }
}

function function_a4e3a49755aa5bef() {
  function_a0cad25ab7e3540d();
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  foreach(var_8405081a1ab3b4a1, var_4f0cd154217d588d in var_cc391870082dcf41.var_2750a906451d1008) {
    player = player::getplayerforguid(var_4f0cd154217d588d.guid);

    if(!player) {
      continue;
    }

    function_5861820d8f05a959(var_8405081a1ab3b4a1, player);
  }

  function_2c7370cf70955488();
  var_e9c8be9a082a1f1e = max(var_cc391870082dcf41.var_2750a906451d1008.size ?? 0, level.players.size);
  totalplayers = clampint(var_e9c8be9a082a1f1e, 1, 99);
  setomnvar("ui_free_run_max_placement", totalplayers);
}

function private function_2c7370cf70955488() {
  var_2540a5c8c17aca22 = 8;
  var_ae55d10e91a863e3 = var_2540a5c8c17aca22 + 1;
  var_4a4aebaefc620173 = var_ae55d10e91a863e3 + 5;
  var_a20503675f83c69 = var_4a4aebaefc620173 + 5;
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  for(i = 0; i < 3; i++) {
    packeddata = 0;
    finishtime = 0;

    if(i < var_cc391870082dcf41.var_2750a906451d1008.size) {
      var_b2ceb6d5c790fba0 = var_cc391870082dcf41.var_2750a906451d1008[i];
      var_43074bb2945bb0a4 = var_b2ceb6d5c790fba0.var_9edcb06427e136cc ?? 1;
      var_192fd6574a1c198c = var_b2ceb6d5c790fba0.zoneindex ?? 1;
      finishtime = utility::function_6f5d2e1f1ff70482(var_b2ceb6d5c790fba0.var_da2142e8cf5376b6);
      var_5655b920414b65c0 = var_b2ceb6d5c790fba0.var_e71edf491faa3f73;
      var_aa7360970c117e2b = 0;
      clientnum = 0;
      player = player::getplayerforguid(var_b2ceb6d5c790fba0.guid);

      if(!player) {
        var_aa7360970c117e2b = 1;
      } else {
        clientnum = player getentitynumber() + 1;
      }

      var_3fc7127c4e103d23 = 255;
      var_dcde557148517ca2 = 31;
      var_4e7ebc0ada85059e = 31;
      packeddata |= var_aa7360970c117e2b << var_a20503675f83c69;
      packeddata |= (var_43074bb2945bb0a4 &var_4e7ebc0ada85059e) << var_4a4aebaefc620173;
      packeddata |= (var_192fd6574a1c198c &var_dcde557148517ca2) << var_ae55d10e91a863e3;
      packeddata |= var_5655b920414b65c0 << var_2540a5c8c17aca22;
      packeddata |= clientnum &var_3fc7127c4e103d23;
    }

    setomnvar("ui_free_run_finish_time_place_" + i + 1, finishtime ?? 0);
    setomnvar("ui_free_run_leaderboard_data_" + i + 1, packeddata);
  }
}

function private function_5861820d8f05a959(var_8405081a1ab3b4a1, player) {
  var_57c8103102ec6fd8 = isDefined(var_8405081a1ab3b4a1) ? var_8405081a1ab3b4a1 + 1 : clampint(level.players.size, 1, 99);
  player setclientomnvar("ui_free_run_current_placement", var_57c8103102ec6fd8);
}

function private function_4e54316673f6525(player) {
  if(getdvarint(@ "hash_6bd24a4ec4fcc4c3", 0)) {
    return 0;
  }

  return int(player getplayerdata("mp", "frunePersonalBestTimeMS") ?? 0);
}

function function_d1ac3daa005490d5(player) {
  var_f86607a638e6f785 = utility::function_6f5d2e1f1ff70482(function_4e54316673f6525(player));

  if(var_f86607a638e6f785 <= 0) {
    var_f86607a638e6f785 = utility::function_6f5d2e1f1ff70482(game[#"hash_afc5977efa9bd5cf"].var_44f7e6549b9e6660.var_bc27ac64ea592610);
  }

  return int(var_f86607a638e6f785);
}

function private function_9995282d1a213141(player, timems) {
  if(getdvarint(@ "hash_6bd24a4ec4fcc4c3", 0)) {
    return;
  }

  player setplayerdata("mp", "frunePersonalBestTimeMS", timems);
}

function private function_e727d44909823051(player, var_ec0762ff80df97e0) {
  var_1ec7808c395869f0 = function_4e54316673f6525(player);
  player.var_1ae950ea7671389d.var_cc5e2854e7317e16 = var_1ec7808c395869f0 == 0 || var_ec0762ff80df97e0 < var_1ec7808c395869f0;

  if(game_utility_mp::matchmakinggame() && player.var_1ae950ea7671389d.var_cc5e2854e7317e16) {
    player setclientomnvar(o "hash_e6a462a1e6dbba6c", var_1ec7808c395869f0 > 0);
    player setclientomnvar(o "hash_61698e6ba7900dbe", utility::function_6f5d2e1f1ff70482(var_1ec7808c395869f0));
    function_9995282d1a213141(player, var_ec0762ff80df97e0);
  }

  player.var_1ae950ea7671389d.var_9d3bc37eee7f5ce1 = var_ec0762ff80df97e0 < game[#"hash_afc5977efa9bd5cf"].var_44f7e6549b9e6660.var_bc27ac64ea592610;
}

function private function_64fe3557b4013d43(player, var_b372fa9b906c356b) {
  if(getdvarint(@ "hash_6bd24a4ec4fcc4c3", 0)) {
    return 0;
  }

  return int(player getplayerdata("mp", "fruneCheckpointBestTimesMS", var_b372fa9b906c356b) ?? 0);
}

function function_1d78941edaf8827e(player, var_b372fa9b906c356b, elapsedtimems) {
  if(var_b372fa9b906c356b < 0 || var_b372fa9b906c356b >= 256) {
    assertmsg("<dev string:x112>" + var_b372fa9b906c356b + "<dev string:x133>" + 255 + "<dev string:x14a>");
    return;
  }

  player.var_1ae950ea7671389d.var_f7f77add9ccca410[var_b372fa9b906c356b] = elapsedtimems;
}

function private function_b03b92a632497cb8(player) {
  if(!game_utility_mp::matchmakinggame()) {
    return;
  }

  if(getdvarint(@ "hash_6bd24a4ec4fcc4c3", 0)) {
    return;
  }

  foreach(index, elapsedtimems in player.var_1ae950ea7671389d.var_f7f77add9ccca410) {
    if(index < 0 || index >= 256) {
      assertmsg("<dev string:x112>" + index + "<dev string:x133>" + 255 + "<dev string:x14a>");
      continue;
    }

    var_ab70aa5b97af68ad = function_64fe3557b4013d43(player, index);

    if(var_ab70aa5b97af68ad == 0 || elapsedtimems < var_ab70aa5b97af68ad) {
      player setplayerdata("mp", "fruneCheckpointBestTimesMS", index, elapsedtimems);
    }
  }
}

function private function_47a6f1c8ef24d7a9(host, args) {
  function_9995282d1a213141(host, 0);
}

function private function_2f3eecfa5a742d60(host, args) {
  for(i = 0; i < 256; i++) {
    host setplayerdata("<dev string:x14c>", "<dev string:x14f>", i, 0);
  }
}

function private function_6b14346b00be4ec5(host, args) {
  var_8005b965951cc17 = namespace_ec33f26de741e14e::function_7fb3afaa98ee9eeb("<dev string:x58>");
  var_8005b965951cc17.var_58dbee33b4330156 = !var_8005b965951cc17.var_58dbee33b4330156;
  level thread function_cfcc327299bb3865(var_8005b965951cc17.var_58dbee33b4330156);
}

function private function_cfcc327299bb3865(enabled) {
  self notify(#"hash_94e40240f4247772");
  self endon(#"hash_94e40240f4247772");

  if(!enabled) {
    return;
  }

  while(true) {
    function_6664ee99684fe22d();
    waitframe();
  }
}

function private function_6664ee99684fe22d() {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_79a033234d11dea = "<dev string:x16a>" + utility::function_6f5d2e1f1ff70482(var_cc391870082dcf41.var_44f7e6549b9e6660.var_586f225864ecfb50) + "<dev string:x178>" + utility::function_6f5d2e1f1ff70482(function_a3a4bf509f50b65e());
  heightoffset = 100;
  printtoscreen2d(75, heightoffset, var_79a033234d11dea, (1, 1, 1), 1.5);
  var_20ae7748ef8c642 = 0;
  heightoffset += 50;
  printtoscreen2d(75, heightoffset, "<dev string:x18e>", (1, 1, 1), 1.5);
  heightoffset += 50;
  printtoscreen2d(75, heightoffset, "<dev string:x1ad>", (1, 1, 1), 1.5);

  foreach(var_7ae5e59ac5735b1d in var_cc391870082dcf41.var_44f7e6549b9e6660.var_2432c465f4c82730) {
    var_20ae7748ef8c642++;
    spacer = var_20ae7748ef8c642 < 10 ? "<dev string:x1bf>" : "<dev string:x1c4>";
    player = player::getplayerforguid(var_7ae5e59ac5735b1d.guid);
    var_2ba98395649d85cf = player ? player.name : var_7ae5e59ac5735b1d.guid;
    var_b507d94242756e22 = utility::function_6f5d2e1f1ff70482(var_7ae5e59ac5735b1d.var_da2142e8cf5376b6);
    var_af25f704dda49bf1 = var_20ae7748ef8c642 + spacer + var_2ba98395649d85cf + "<dev string:x1c8>" + var_b507d94242756e22;
    heightoffset += 50;
    printtoscreen2d(75, heightoffset, var_af25f704dda49bf1, (1, 1, 1), 1.5);
  }

  var_bf75ec0e958132f4 = 0;
  heightoffset += 50;
  printtoscreen2d(75, heightoffset, "<dev string:x18e>", (1, 1, 1), 1.5);
  heightoffset += 50;
  printtoscreen2d(75, heightoffset, "<dev string:x1cc>", (1, 1, 1), 1.5);

  foreach(var_4f0cd154217d588d in var_cc391870082dcf41.var_2750a906451d1008) {
    var_bf75ec0e958132f4++;
    spacer = var_bf75ec0e958132f4 < 10 ? "<dev string:x1bf>" : "<dev string:x1c4>";
    var_4cc7a4743eb7f2b2 = var_4f0cd154217d588d.zoneindex + "<dev string:x14a>" + var_4f0cd154217d588d.var_9edcb06427e136cc;
    player = player::getplayerforguid(var_4f0cd154217d588d.guid);
    var_2ba98395649d85cf = player ? player.name : var_4f0cd154217d588d.guid;
    var_3b621687dde772b2 = utility::function_6f5d2e1f1ff70482(var_4f0cd154217d588d.var_da2142e8cf5376b6);
    var_af25f704dda49bf1 = var_bf75ec0e958132f4 + spacer + var_2ba98395649d85cf + "<dev string:x1c8>" + var_4cc7a4743eb7f2b2 + "<dev string:x1dd>" + var_3b621687dde772b2;
    heightoffset += 50;
    printtoscreen2d(75, heightoffset, var_af25f704dda49bf1, (1, 1, 1), 1.5);
  }
}

# /