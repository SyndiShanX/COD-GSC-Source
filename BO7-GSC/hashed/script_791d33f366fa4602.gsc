/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_791d33f366fa4602.gsc
**********************************************/

#using script_11083f13727030d8;
#using script_32ab226b6fbdeba;
#using script_3b5f1fa53313feda;
#using script_3c8ea7f78632414c;
#using scripts\mp\gametypes\frune_free_run_evo.gsc;
#using script_7c5632db7555b4f5;
#using script_7e874027fd36f44f;
#using script_d462bf8415aa69a;
#using scripts\common\utility;
#using scripts\mp\challenges;
#using scripts\mp\flags;
#using scripts\mp\hud_message;
#using scripts\mp\spawnlogic;

#namespace namespace_ded8111a82138b68;

function init() {
  level endon(#"game_ended");
  level waittill(#"hash_f75c923c050b621d");
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_cc391870082dcf41.var_246cf322625e8f25 = getdvarint(@ "hash_f14ead5fcfe846ec", var_cc391870082dcf41.var_2fbbb592a4127a39.var_6e5f3d3a97e786c5 ?? 0);
  var_cc391870082dcf41.var_24aac20c8e5544c5 = getdvarint(@ "hash_a2f5d985e2697704", var_cc391870082dcf41.var_2fbbb592a4127a39.var_8f0e55d6c8a55465 ?? 0);
  var_cc391870082dcf41.var_71b7ca7563cc2b95 = getdvarint(@ "hash_7db45d42a0d27ec2", var_cc391870082dcf41.var_2fbbb592a4127a39.var_d1082a34e52a37f3 ?? 1);
  var_cc391870082dcf41.var_44a07aa875eb41 = getdvarfloat(@ "hash_8e81785a62a46190", var_cc391870082dcf41.var_2fbbb592a4127a39.var_baafab3cc3e87e47 ?? 1000);
  function_1dce04c6eac1407();
  level notify(#"hash_557be8499a49cc19");
  level thread function_b87286f6bbfe0628();
  level thread function_de9a70e5fb87150d();
}

function private function_1dce04c6eac1407() {
  spawnkey = spawnlogic::function_d5c160a4110b573e();
  var_89475558b1b34e8d = spawnlogic::function_491fcfcdc1232e11(spawnkey);

  if(!isDefined(var_57fa145072c696b6)) {
    var_57fa145072c696b6 = [];
  }

  foreach(spawnpoint in var_89475558b1b34e8d) {
    spawnpoint.var_94373324515af0b7 = 0;

    if(!isDefined(var_57fa145072c696b6[spawnpoint.target])) {
      var_57fa145072c696b6[spawnpoint.target] = [];
    }

    var_57fa145072c696b6[spawnpoint.target][var_57fa145072c696b6[spawnpoint.target].size] = spawnpoint;
  }

  var_9edcb06427e136cc = 0;
  zoneindex = 0;
  var_508724d56bc4fc88 = getEnt("start_line", "script_noteworthy");
  var_efd314166d5226d = var_508724d56bc4fc88;
  var_8d2785cd5614e129 = 0;

  while(var_efd314166d5226d) {
    if(var_efd314166d5226d.script_noteworthy == "zone_start" || var_efd314166d5226d.script_noteworthy == "start_line") {
      var_9edcb06427e136cc = 1;
      zoneindex++;
    } else {
      var_9edcb06427e136cc++;
    }

    var_efd314166d5226d.zoneindex = zoneindex;
    var_efd314166d5226d.var_9edcb06427e136cc = var_9edcb06427e136cc;
    var_efd314166d5226d.var_59e2fdeca3342c99 = var_efd314166d5226d.script_label == "backtrack";
    var_efd314166d5226d.var_5fac99c61ce13251 = var_efd314166d5226d.script_noteworthy == "wingsuit_checkpoint";
    var_efd314166d5226d.var_b372fa9b906c356b = var_8d2785cd5614e129;
    var_8d2785cd5614e129 += 1;
    var_efd314166d5226d thread function_2422938f1b6a12b7();
    var_efd314166d5226d.a_spawn_points = var_57fa145072c696b6[var_efd314166d5226d.targetname];
    var_121c99dd2d19a431 = "zone_" + var_efd314166d5226d.zoneindex + "_checkpoint_" + var_efd314166d5226d.var_9edcb06427e136cc;

    if(var_efd314166d5226d.a_spawn_points) {
      spawnlogic::registerspawnset(var_121c99dd2d19a431, var_efd314166d5226d.a_spawn_points, level.teams, var_121c99dd2d19a431);
      spawnlogic::function_2e4fbfaa2e5bf603(var_121c99dd2d19a431, var_121c99dd2d19a431);
    } else {
      assertmsg("<dev string:x24>" + var_121c99dd2d19a431 + "<dev string:x31>");
    }

    function_2f33e2b4b9719312(var_efd314166d5226d);
    function_9f32230402fa5453(var_efd314166d5226d, var_efd314166d5226d.zoneindex, var_efd314166d5226d.var_9edcb06427e136cc);
    var_efd314166d5226d = getEnt(var_efd314166d5226d.target, "targetname");
  }

  var_4c12e8da7de3835f = max(game[#"hash_afc5977efa9bd5cf"].var_afad088dc0cd7ba7.size ?? 1, 1);
  setomnvar(o "hash_5a08f98a3ec15531", var_4c12e8da7de3835f);
  function_69fc6b1d75fe6daa();
}

function private function_9f32230402fa5453(checkpoint, zone, var_9edcb06427e136cc) {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(!isDefined(var_cc391870082dcf41.var_afad088dc0cd7ba7)) {
    var_cc391870082dcf41.var_afad088dc0cd7ba7 = [];
  }

  if(!isDefined(var_cc391870082dcf41.var_afad088dc0cd7ba7[zone])) {
    var_cc391870082dcf41.var_afad088dc0cd7ba7[zone] = [];
  }

  var_bbef77e21affe6c = {
    #checkpoint: checkpoint
  };
  var_cc391870082dcf41.var_afad088dc0cd7ba7[zone][var_9edcb06427e136cc] = var_bbef77e21affe6c;

  if(!isDefined(var_cc391870082dcf41.var_42dbfbf02021b4db)) {
    var_cc391870082dcf41.var_42dbfbf02021b4db = [];
  }

  var_cc391870082dcf41.var_42dbfbf02021b4db[checkpoint.var_b372fa9b906c356b] = checkpoint;
}

function function_879e36be517c8598() {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_8041bf9296ea3c20 = var_cc391870082dcf41.var_42dbfbf02021b4db[var_cc391870082dcf41.var_42dbfbf02021b4db.size - 1];
  return var_8041bf9296ea3c20;
}

function function_127430c86dd7d88c(zoneindex, var_9edcb06427e136cc) {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  return var_cc391870082dcf41.var_afad088dc0cd7ba7[zoneindex][var_9edcb06427e136cc];
}

function private function_2f33e2b4b9719312(checkpoint) {
  checkpoint.var_869e9b25183727a6 = namespace_c41f357b2d127aee::function_1801310b8744ec73(checkpoint.zoneindex, checkpoint.var_9edcb06427e136cc);
}

function function_689377905ae386ba(vehicle) {
  vehicleowner = vehicle.owningplayer;

  if(vehicleowner && vehicle.classname == "script_vehicle" && isalive(vehicleowner) && isPlayer(vehicleowner)) {
    return vehicleowner;
  }
}

function private function_2422938f1b6a12b7() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"trigger", var_b37d5221d1f6697a);
    targetplayer = function_689377905ae386ba(var_b37d5221d1f6697a);

    if(!targetplayer && isalive(var_b37d5221d1f6697a) && isPlayer(var_b37d5221d1f6697a)) {
      targetplayer = var_b37d5221d1f6697a;
    }

    if(!targetplayer) {
      continue;
    }

    if(targetplayer.var_1ae950ea7671389d.var_391bebe82698b3d4) {
      continue;
    }

    function_453eed18285c9df7(targetplayer, self, 0);

    if(function_2a11cd287cd4fdc1(self)) {
      targetplayer thread frune_free_run_evo::function_e8f4bdacae514c81(targetplayer);
    }
  }
}

function function_2a11cd287cd4fdc1(checkpoint) {
  return checkpoint.targetname == "final_line_checkpoint";
}

function function_829dfb8cf6166f33(player) {
  if(!player) {
    return;
  }

  player.var_1ae950ea7671389d.var_88b6290864fae386++;
  player utility::function_32b24db3127bff40(#"frune_checkpoint_reset", #"off");
  player utility::function_32b24db3127bff40(#"frune_checkpoint_reset", #"on");
  function_781cb0bf9fc5f096(player.var_1ae950ea7671389d.var_a2a675cd5ce7825, player);
}

function function_9896bb059895d97(player) {
  if(!player) {
    return;
  }

  player utility::function_32b24db3127bff40(#"frune_checkpoint_skip", #"on");
  var_eccc074cdf6009bd = function_d3a1f0eaf94950a5(player.var_1ae950ea7671389d.var_a2a675cd5ce7825);
  player.var_1ae950ea7671389d.var_b068e106117c8b4e++;
  player.var_1ae950ea7671389d.var_f3f0c8973953f4d5 = 1;
  var_b372fa9b906c356b = var_eccc074cdf6009bd.checkpoint.var_b372fa9b906c356b;
  player.var_1ae950ea7671389d.var_a29dd559ee99f24d[var_b372fa9b906c356b] = 1;
  function_781cb0bf9fc5f096(var_eccc074cdf6009bd.checkpoint, player);
}

function private function_d3a1f0eaf94950a5(checkpoint) {
  var_428d1d0f5659eff3 = function_d48afbc252add92b(checkpoint.zoneindex, checkpoint.var_9edcb06427e136cc);
  var_eccc074cdf6009bd = function_93836aea1333e750(var_428d1d0f5659eff3.zoneindex, var_428d1d0f5659eff3.var_9edcb06427e136cc);
  return var_eccc074cdf6009bd;
}

function private function_d48afbc252add92b(zoneindex, var_9edcb06427e136cc) {
  var_1ae950ea7671389d = game[#"hash_afc5977efa9bd5cf"];

  if(var_1ae950ea7671389d.var_afad088dc0cd7ba7[zoneindex].size > var_9edcb06427e136cc) {
    nextzoneindex = zoneindex;
    var_428d1d0f5659eff3 = var_9edcb06427e136cc + 1;
  } else if(var_1ae950ea7671389d.var_afad088dc0cd7ba7.size > zoneindex) {
    nextzoneindex = zoneindex + 1;
    var_428d1d0f5659eff3 = 1;
  } else {
    nextzoneindex = 1;
    var_428d1d0f5659eff3 = 1;
  }

  return {
    #var_9edcb06427e136cc: var_428d1d0f5659eff3, #zoneindex: nextzoneindex
  };
}

function function_93836aea1333e750(zoneindex, var_9edcb06427e136cc) {
  var_bbef77e21affe6c = game[#"hash_afc5977efa9bd5cf"].var_afad088dc0cd7ba7[zoneindex][var_9edcb06427e136cc];
  return var_bbef77e21affe6c;
}

function private function_b87286f6bbfe0628() {
  self notify(#"hash_7dd63569800d8c6b");
  self endon(#"hash_7dd63569800d8c6b");
  flags::function_2f3408423ccc9b2e("prematch_done");
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(var_cc391870082dcf41.var_246cf322625e8f25 == 0 && var_cc391870082dcf41.var_24aac20c8e5544c5 == 0) {
    return;
  }

  var_a786d56bcce42b38 = var_cc391870082dcf41.var_afad088dc0cd7ba7[var_cc391870082dcf41.var_246cf322625e8f25][var_cc391870082dcf41.var_24aac20c8e5544c5];

  foreach(player in level.players) {
    function_781cb0bf9fc5f096(var_a786d56bcce42b38.checkpoint, player);
  }
}

function function_453eed18285c9df7(player, checkpoint, var_bf0868dcb6a183fa) {
  if(!var_bf0868dcb6a183fa && checkpoint.var_5fac99c61ce13251 && !player.var_1ae950ea7671389d.var_bbe93c9fcd9344a5) {
    return;
  }

  player.var_1ae950ea7671389d.var_caed4acc269c7041 = checkpoint.var_869e9b25183727a6;
  namespace_c41f357b2d127aee::function_b90bc384cbf8537a(player, player.var_1ae950ea7671389d.var_caed4acc269c7041);

  if(checkpoint.zoneindex == player.var_1ae950ea7671389d.zoneindex && checkpoint.var_9edcb06427e136cc == player.var_1ae950ea7671389d.var_9edcb06427e136cc) {
    return;
  }

  var_4c50d2ec45f2389b = player.var_1ae950ea7671389d.zoneindex;
  var_b7a5d0257436641b = player.var_1ae950ea7671389d.var_9edcb06427e136cc;
  var_c8a1b8ec68dc0daf = player.var_1ae950ea7671389d.zoneindex < checkpoint.zoneindex;
  var_f30a019cb17e645 = var_4c50d2ec45f2389b == checkpoint.zoneindex && var_b7a5d0257436641b < checkpoint.var_9edcb06427e136cc;
  var_493fa46b6c2816e7 = var_c8a1b8ec68dc0daf || var_f30a019cb17e645;
  var_e71edf491faa3f73 = function_2a11cd287cd4fdc1(checkpoint);
  thread function_dd8d273a50f39ba6(player, checkpoint.zoneindex, var_c8a1b8ec68dc0daf, var_e71edf491faa3f73);

  if(!var_bf0868dcb6a183fa) {
    player thread function_b077483858a3fd5c(player, checkpoint, var_c8a1b8ec68dc0daf, var_493fa46b6c2816e7);
    function_5b1e5b2ea09adec1(player, var_c8a1b8ec68dc0daf, var_493fa46b6c2816e7);
  }

  var_42ed1da533f72298 = !namespace_27888f54e9b5bb16::function_1705192ef6e67ca7(player, checkpoint);

  if(var_493fa46b6c2816e7 && var_42ed1da533f72298) {
    function_f5d7a1e93e6ed0ef(player, checkpoint);
    function_5a7e4eec54c799e8(player, checkpoint);
    player thread namespace_ba75067bc2bf92bc::function_7dfa050e71fb01c1(player);
  } else if(var_493fa46b6c2816e7 || var_bf0868dcb6a183fa) {
    function_f5d7a1e93e6ed0ef(player, checkpoint);
  }

  namespace_27888f54e9b5bb16::function_a4e3a49755aa5bef();
}

function private function_5a7e4eec54c799e8(player, checkpoint) {
  namespace_27888f54e9b5bb16::function_ad72883c191a0570(player, checkpoint);
  elapsedtimems = namespace_27888f54e9b5bb16::function_a3a4bf509f50b65e();

  if(elapsedtimems > 0) {
    namespace_27888f54e9b5bb16::function_1d78941edaf8827e(player, checkpoint.var_b372fa9b906c356b, elapsedtimems);

    if(getdvarint(@ "hash_6bd24a4ec4fcc4c3", 0)) {
      var_2343880007e2c9f = 0;
    } else {
      var_2343880007e2c9f = int(player getplayerdata("mp", "fruneCheckpointBestTimesMS", checkpoint.var_b372fa9b906c356b) ?? 0);
    }

    if(var_2343880007e2c9f > 0) {
      delta = player.var_1ae950ea7671389d.var_f7f77add9ccca410[checkpoint.var_b372fa9b906c356b] - var_2343880007e2c9f;
      player setclientomnvar(o "hash_e098cc5f4658d042", utility::function_6f5d2e1f1ff70482(delta));
    }
  }
}

function private function_b077483858a3fd5c(player, var_59b39999eaa6a73a, var_c8a1b8ec68dc0daf, var_493fa46b6c2816e7) {
  self notify(#"hash_524f99b21f46572e");
  self endon(#"hash_524f99b21f46572e");
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_c6177408d5751090 = 0;

  for(var_54134b699a2e720a = player.var_1ae950ea7671389d.var_57182f65a2d0b140 ?? 0; var_54134b699a2e720a < var_cc391870082dcf41.var_42dbfbf02021b4db.size; var_54134b699a2e720a++) {
    if(var_54134b699a2e720a > var_59b39999eaa6a73a.var_b372fa9b906c356b) {
      return;
    }

    checkpoint = var_cc391870082dcf41.var_42dbfbf02021b4db[var_54134b699a2e720a];
    player.var_1ae950ea7671389d.var_57182f65a2d0b140 = var_54134b699a2e720a;
    function_d9f5c99b3209bbd9(player, checkpoint);
    var_c6177408d5751090 = (var_c6177408d5751090 + 1) % 8;

    if(var_c6177408d5751090 == 0) {
      waitframe();
    }
  }
}

function private function_d9f5c99b3209bbd9(player, checkpoint) {
  var_7e0c073eb0716e19 = !player.var_1ae950ea7671389d.var_a29dd559ee99f24d[checkpoint.var_b372fa9b906c356b];

  if(var_7e0c073eb0716e19) {
    player thread points::doscoreevent(#"hash_272e8355ecacb5c6");
    challenges::function_20d2d944fbb9e725(player);
    player.var_1ae950ea7671389d.var_a29dd559ee99f24d[checkpoint.var_b372fa9b906c356b] = 1;
  }

  var_105fcfed0ce985be = checkpoint.var_9edcb06427e136cc == 1;

  if(var_105fcfed0ce985be) {
    var_2b49eab638f9c2f1 = !player.var_1ae950ea7671389d.var_dd64197455956651[checkpoint.zoneindex];

    if(checkpoint.zoneindex > 1 && var_2b49eab638f9c2f1) {
      player thread points::doscoreevent(#"hash_4f2c4febed5ba073");
      player.var_1ae950ea7671389d.var_dd64197455956651[checkpoint.zoneindex] = 1;
    }
  }
}

function private function_5b1e5b2ea09adec1(player, var_c8a1b8ec68dc0daf, var_493fa46b6c2816e7) {
  var_4b8953535b8bf4da = game[#"hash_afc5977efa9bd5cf"].var_150cbad0a1859804;

  if(var_c8a1b8ec68dc0daf) {
    player utility::function_32b24db3127bff40(#"frune_new_zone", #"on");
    return;
  }

  if(var_493fa46b6c2816e7 && var_4b8953535b8bf4da) {
    player utility::function_32b24db3127bff40(#"frune_new_checkpoint", #"on");
  }
}

function private function_dd8d273a50f39ba6(player, zoneindex, var_c8a1b8ec68dc0daf, var_f4ec16d7f40a032d) {
  level endon(#"game_ended");
  player endon(#"disconnect");

  if(!var_c8a1b8ec68dc0daf) {
    return;
  }

  var_1ae950ea7671389d = game[#"hash_afc5977efa9bd5cf"];
  player setclientomnvar(o "hash_19ee6baaea3fc325", var_1ae950ea7671389d.var_afad088dc0cd7ba7[zoneindex].size ?? 0);

  if(!var_f4ec16d7f40a032d) {
    if(zoneindex == 1) {
      wait 4;
    }

    if(player && isalive(player)) {
      player hud_message::showsplash("free_run_zone_tracker");
    }
  }
}

function private function_f5d7a1e93e6ed0ef(player, checkpoint) {
  currenttimems = gettime();
  player.var_1ae950ea7671389d.var_2dbea8ea2c8af83b = player.var_1ae950ea7671389d.var_a882e795141bf183;
  player.var_1ae950ea7671389d.var_a882e795141bf183 = currenttimems;
  frune_free_run_evo::function_6f77d9609644f225(player);

  if(player.var_1ae950ea7671389d.zoneindex != checkpoint.zoneindex) {
    player.var_1ae950ea7671389d.var_b2c9df167adcea1b = player.var_1ae950ea7671389d.var_5271a39f8b21d4a3;
    player.var_1ae950ea7671389d.var_5271a39f8b21d4a3 = currenttimems;
    var_2be5df0217d16c9e = player.var_1ae950ea7671389d.zoneindex;

    if(var_2be5df0217d16c9e > 0) {
      if(!player.var_1ae950ea7671389d.var_f3f0c8973953f4d5) {
        player.var_1ae950ea7671389d.var_18293adcc77e8ac5++;
      } else {
        player.var_1ae950ea7671389d.var_18293adcc77e8ac5 = 0;
      }
    }

    player.var_1ae950ea7671389d.var_f3f0c8973953f4d5 = 0;

    if(player.var_1ae950ea7671389d.var_18293adcc77e8ac5 >= 3) {
      challenges::function_bfa6ec40ac588a76(player);
      player.var_1ae950ea7671389d.var_18293adcc77e8ac5 = 0;
    }
  }

  player.var_1ae950ea7671389d.zoneindex = checkpoint.zoneindex;
  player.var_1ae950ea7671389d.var_9edcb06427e136cc = checkpoint.var_9edcb06427e136cc;
  player.var_1ae950ea7671389d.var_a2a675cd5ce7825 = checkpoint;
  player.var_1ae950ea7671389d.var_59e2fdeca3342c99 = checkpoint.var_59e2fdeca3342c99;
  namespace_27888f54e9b5bb16::function_a0cad25ab7e3540d();
  function_21ed31a9df94acb7(player, checkpoint.zoneindex, checkpoint.var_9edcb06427e136cc);
  function_137f5e6b9158c3f3(player, checkpoint.zoneindex, checkpoint.var_9edcb06427e136cc);
  function_c550caa7c086c7d2(player);
  function_378cb66b0a4cbe3d(player, checkpoint);
  player setclientomnvar("ui_free_run_current_zone", checkpoint.zoneindex);
  player setclientomnvar("ui_free_run_current_checkpoint", checkpoint.var_9edcb06427e136cc);
  player thread function_f1ff3437ca0de25b();
}

function function_c550caa7c086c7d2(player) {
  player stats::setextrascore0(player.var_1ae950ea7671389d.zoneindex ?? 1, "player_zone_index");
  player stats::setextrascore1(player.var_1ae950ea7671389d.var_84b9cdcdd98678cb ?? 0, "player_fault_count");

  if(!player.var_1ae950ea7671389d.var_e86126071016f584) {
    player.var_1ae950ea7671389d.var_e86126071016f584 = 1;
    var_f86607a638e6f785 = namespace_27888f54e9b5bb16::function_d1ac3daa005490d5(player);
    player stats::setextrascore2(var_f86607a638e6f785, "player_best_time_seconds");
  }
}

function private function_f1ff3437ca0de25b() {
  self notify(#"hash_125501edb102784e");
  self endon(#"hash_125501edb102784e");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self setclientomnvar("ui_free_run_show_checkpoint_hit", 1);
  wait 1;

  if(!self) {
    return;
  }

  self setclientomnvar("ui_free_run_show_checkpoint_hit", 0);
}

function private function_378cb66b0a4cbe3d(player, checkpoint) {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(var_cc391870082dcf41.var_71b7ca7563cc2b95) {
    player.var_1ae950ea7671389d.var_5d2808acb2baf0ab = checkpoint.a_spawn_points[0];
    return;
  }

  var_7688cc70770b2a51 = 0;

  foreach(spawnpoint in checkpoint.a_spawn_points) {
    if(!spawnpoint.var_94373324515af0b7) {
      if(player.var_1ae950ea7671389d.var_5d2808acb2baf0ab) {
        player.var_1ae950ea7671389d.var_5d2808acb2baf0ab.var_94373324515af0b7 = 0;
      }

      var_7688cc70770b2a51 = 1;
      spawnpoint.var_94373324515af0b7 = 1;
      player.var_1ae950ea7671389d.var_5d2808acb2baf0ab = spawnpoint;
    }
  }

  assert(var_7688cc70770b2a51, "<dev string:x52>");
}

function function_f9611ee0a0d07187() {
  if(self.var_1ae950ea7671389d.var_5d2808acb2baf0ab) {
    return self.var_1ae950ea7671389d.var_5d2808acb2baf0ab;
  }

  var_9ef48d240280a1c4 = spawnlogic::getstartspawnpoints();
  return spawnlogic::getspawnpoint_startspawn(var_9ef48d240280a1c4);
}

function private function_de9a70e5fb87150d() {
  self notify(#"hash_9494df8fbf93baf1");
  self endon(#"hash_9494df8fbf93baf1");
  level endon(#"game_ended");
  flags::function_2f3408423ccc9b2e("prematch_done");
  musicbank_utility::function_5aca66c390aa347d(level.players, #"mp_freerun_start");
  utility::delaycall(1, &musicbank_utility::function_5aca66c390aa347d, level.players, #"hash_9bdc077c73dd04f2");
  utility::flag_set("frune_music_start");
  namespace_27888f54e9b5bb16::function_341bd1e1d757b178();
  level thread namespace_27888f54e9b5bb16::function_853cc26a8cd32347();
  namespace_ba75067bc2bf92bc::function_cda276c101c430d4();
  wait 1;

  foreach(player in level.players) {
    player hud_message::showsplash("free_run_evo_benchmark");
  }
}

function function_781cb0bf9fc5f096(checkpoint, player) {
  function_fac532e61f9e8351(checkpoint, player, 0, 0);
}

function function_aae76b5997fc6288(player) {
  function_fac532e61f9e8351(player.var_1ae950ea7671389d.var_a2a675cd5ce7825, player, 1, 0);
}

function function_6c7105f996cfb744(player) {
  function_fac532e61f9e8351(player.var_1ae950ea7671389d.var_a2a675cd5ce7825, player, 0, 1);
}

function private function_fac532e61f9e8351(checkpoint, player, var_7a8da02a977c0e3e, var_7a413725eecdf52a) {
  if(!player) {
    return;
  }

  if(!isalive(player)) {
    return;
  }

  if(player isspectatinganyone() || player.team == "spectator" || player.sessionstate == "spectator") {
    return;
  }

  if(!checkpoint) {
    return;
  }

  if(player.var_1ae950ea7671389d.var_a2a675cd5ce7825 != checkpoint) {
    function_453eed18285c9df7(player, checkpoint, 1);
  }

  if(var_7a8da02a977c0e3e) {
    player utility::function_32b24db3127bff40(#"frune_fault", #"on");
  }

  function_789e1abc18068628(player, checkpoint, var_7a8da02a977c0e3e, var_7a413725eecdf52a);
  var_3123d6b1f5aa174 = player function_f9611ee0a0d07187();
  function_bbd98e9afa4895de(player, player.var_1ae950ea7671389d.var_a2a675cd5ce7825, var_3123d6b1f5aa174);
  namespace_94a725a4853ac529::function_f6c7f9bb7bb8881d(player);
  namespace_c41f357b2d127aee::function_b90bc384cbf8537a(player, checkpoint.var_869e9b25183727a6);
  namespace_c41f357b2d127aee::function_b51d5e13aaac51cf(player);
}

function private function_789e1abc18068628(player, checkpoint, var_7a8da02a977c0e3e, var_7a413725eecdf52a) {
  nowms = gettime();

  if(player.var_1ae950ea7671389d.var_481884b28566a5d7 == nowms) {
    return;
  }

  player.var_1ae950ea7671389d.var_481884b28566a5d7 = nowms;
  player.var_1ae950ea7671389d.var_84b9cdcdd98678cb++;
  player.var_1ae950ea7671389d.var_f3f0c8973953f4d5 = 1;

  if(!isDefined(player.var_1ae950ea7671389d.var_e9402cc2764ece1a[checkpoint.zoneindex])) {
    player.var_1ae950ea7671389d.var_e9402cc2764ece1a[checkpoint.zoneindex] = [];
  }

  if(!isDefined(player.var_1ae950ea7671389d.var_e9402cc2764ece1a[checkpoint.zoneindex][checkpoint.var_9edcb06427e136cc])) {
    player.var_1ae950ea7671389d.var_e9402cc2764ece1a[checkpoint.zoneindex][checkpoint.var_9edcb06427e136cc] = 0;
  }

  player.var_1ae950ea7671389d.var_e9402cc2764ece1a[checkpoint.zoneindex][checkpoint.var_9edcb06427e136cc] += 1;

  if(!isDefined(player.var_1ae950ea7671389d.var_546094b50f04eeba[checkpoint.zoneindex])) {
    player.var_1ae950ea7671389d.var_546094b50f04eeba[checkpoint.zoneindex] = 0;
  }

  player.var_1ae950ea7671389d.var_546094b50f04eeba[checkpoint.zoneindex] += 1;
  function_c550caa7c086c7d2(player);
  player thread namespace_ba75067bc2bf92bc::function_3bca9cbf30164638(player, var_7a8da02a977c0e3e, var_7a413725eecdf52a);
}

function function_a5c43a91dc8632ab(player, checkpoint) {
  var_c33ed7e426f2a27d = player.var_1ae950ea7671389d.var_e9402cc2764ece1a[checkpoint.zoneindex][checkpoint.var_9edcb06427e136cc] ?? 0;
  return var_c33ed7e426f2a27d;
}

function function_998a0c9a3974ea3(player, zoneindex) {
  var_c33ed7e426f2a27d = player.var_1ae950ea7671389d.var_546094b50f04eeba[zoneindex] ?? 0;
  return var_c33ed7e426f2a27d;
}

function private function_69fc6b1d75fe6daa() {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  foreach(checkpoint in var_cc391870082dcf41.var_42dbfbf02021b4db) {
    var_fae2935c1daf6c69 = checkpoint.zoneindex + "_" + checkpoint.var_9edcb06427e136cc;
    var_6dd46e040aed68c4 = getDvar(hashcat(@ "hash_1245eff96c8ca5c4", var_fae2935c1daf6c69), "");

    if(!var_6dd46e040aed68c4) {
      continue;
    }

    fields = strtok(var_6dd46e040aed68c4, ",");

    if(fields.size < 3) {
      continue;
    }

    x = float(fields[0]);
    y = float(fields[1]);
    z = float(fields[2]);
    checkpoint.origin += (x, y, z);
  }
}

function function_bbd98e9afa4895de(player, checkpoint, spawnpoint) {
  player thread function_8f2ed93c786cb2b7();
  player utility::function_bed40b09860f8227(1);
  player setvelocity((0, 0, 0));
  player function_5c764e554642cf04();
  player cancelmantle();
  player dropoffascender();
  player skydive_interrupt();
  player function_64f1800c957cf63c();

  while(player && player isonascender()) {
    waitframe();
  }

  if(!player) {
    return;
  }

  pbgpostfxbundlestart(player, "frun_teleport_death");
  player stopgestureviewmodel();
  player utility::function_bed40b09860f8227(0);
  player dontinterpolate();

  if(player.spawnedvehicle) {
    if(player islinked()) {
      player lerpviewangleclamp(0, 0, 0, 0, 0, 0, 0, 1);
    }

    player.spawnedvehicle vehicle_teleport(spawnpoint.origin, spawnpoint.angles);
    player function_322635f31e0cf293(1);
  } else {
    player setOrigin(spawnpoint.origin);
    player setvelocity((0, 0, 0));
    player setplayerangles(spawnpoint.angles);
    player setstance("stand", 1, 1, 1);
  }

  namespace_94a725a4853ac529::function_2e7b310429c9cfe5(player, checkpoint);

  if(checkpoint.var_5fac99c61ce13251) {
    var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
    var_73eb507e59f8f61b = anglesToForward((0, spawnpoint.angles[1], 0));
    var_dc42ce75fd2d0d0d = var_73eb507e59f8f61b * var_cc391870082dcf41.var_44a07aa875eb41;
    player setvelocity(var_dc42ce75fd2d0d0d);
    namespace_94a725a4853ac529::function_105c09e54abd16c2(player, checkpoint.var_a66b1fa9a85ebac8.var_ac8ee80b02649fcd);
  } else {
    player thread function_332c6380b92a56c2();
  }

  frune_free_run_evo::function_c19956ed01128b1d(player);
}

function private function_332c6380b92a56c2() {
  self notify(#"hash_3cb8cd8c8869a167");
  self endon(#"hash_3cb8cd8c8869a167");
  level endon(#"game_ended");
  self endon(#"disconnect");
  endtimems = gettime() + 250;

  while(self) {
    if(gettime() > endtimems) {
      return;
    }

    if(self isonground()) {
      self setstance("stand", 1, 1, 1);
      return;
    }

    waitframe();
  }
}

function private function_8f2ed93c786cb2b7() {
  self notify(#"hash_59b943004805a567");
  self endon(#"hash_59b943004805a567");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self.falldamageprotection = 1;
  wait 1;

  if(!self) {
    return;
  }

  self.falldamageprotection = 0;
}

function private function_21ed31a9df94acb7(player, zoneindex, var_9edcb06427e136cc) {
  var_b12e379fc5e202df = 3;
  var_b12e389fc5e20512 = 5;
  var_a7f9c0db5d3366b5 = 14;
  var_b12e399fc5e20745 = 6;
  var_88b466b50af2930a = 7;

  if(zoneindex == var_b12e379fc5e202df) {
    level musicbank_utility::function_5aca66c390aa347d(player, #"hash_9bdc067c73dd033f");
    return;
  }

  if(zoneindex == var_b12e389fc5e20512 && var_a7f9c0db5d3366b5 == var_9edcb06427e136cc) {
    level musicbank_utility::function_5aca66c390aa347d(player, #"hash_2679acd7d1676b26");
    return;
  }

  if(zoneindex == var_b12e399fc5e20745) {
    level musicbank_utility::function_5aca66c390aa347d(player, #"hash_9bdc057c73dd018c");
    return;
  }

  if(zoneindex == var_88b466b50af2930a) {
    level musicbank_utility::function_5aca66c390aa347d(player, #"mp_freerun_complete");
  }
}

function private function_137f5e6b9158c3f3(player, zoneindex, var_9edcb06427e136cc) {
  if(zoneindex == 5 && var_9edcb06427e136cc >= 15) {
    player setsoundsubmix("mp_sat_freerun_tunnel_submix");
    return;
  }

  player clearsoundsubmix("mp_sat_freerun_tunnel_submix");
}