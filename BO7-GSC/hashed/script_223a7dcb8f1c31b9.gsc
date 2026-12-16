/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_223a7dcb8f1c31b9.gsc
**********************************************/

#using script_11083f13727030d8;
#using script_2be31009a4044baf;
#using script_3c8ea7f78632414c;
#using script_4d593e52458540f5;
#using scripts\mp\gametypes\frun_free_run.gsc;
#using script_76f51e444edfa58f;
#using script_77eccf1055ba6c0;
#using script_7c5632db7555b4f5;
#using scripts\common\utility;
#using scripts\mp\challenges;
#using scripts\mp\flags;
#using scripts\mp\hud_message;
#using scripts\mp\spawnlogic;

#namespace namespace_1b96644b28500f05;

function init() {
  level endon(#"game_ended");
  level waittill(#"hash_f75c923c050b621d");
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();
  var_cc391870082dcf41.var_246cf322625e8f25 = getdvarint(@ "hash_34c0c92e9277fe81", var_cc391870082dcf41.var_aba14e927341097a.var_571fdefd3bcdfe42 ?? 0);
  var_cc391870082dcf41.var_24aac20c8e5544c5 = getdvarint(@ "hash_2934252bd1dcfa9", var_cc391870082dcf41.var_aba14e927341097a.var_2d70b67f8defe1e2 ?? 0);
  var_cc391870082dcf41.var_71b7ca7563cc2b95 = getdvarint(@ "hash_47ce6c9fea1f675f", var_cc391870082dcf41.var_aba14e927341097a.var_5bed36d0dd8c8158 ?? 0);
  var_cc391870082dcf41.var_44a07aa875eb41 = getdvarfloat(@ "hash_24f2bad15dd5b38b", var_cc391870082dcf41.var_aba14e927341097a.var_159508ff2ba29e32 ?? 1000);
  function_1dce04c6eac1407();
  function_a5014cf09fbe8971();
  function_2391b41c53f9038f();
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
    var_efd314166d5226d.var_5fac99c61ce13251 = var_efd314166d5226d.script_parameters == "wingsuit_required";
    var_efd314166d5226d.var_b372fa9b906c356b = var_8d2785cd5614e129;
    var_8d2785cd5614e129 += 1;
    var_efd314166d5226d thread function_5364db96ccf17970();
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

  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();
  var_4c12e8da7de3835f = max(var_cc391870082dcf41.var_afad088dc0cd7ba7.size ?? 1, 1);
  setomnvar(o "hash_5a08f98a3ec15531", var_4c12e8da7de3835f);
  function_69fc6b1d75fe6daa();
}

function private function_9f32230402fa5453(checkpoint, zone, var_9edcb06427e136cc) {
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();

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

function function_127430c86dd7d88c(zoneindex, var_9edcb06427e136cc) {
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();
  return var_cc391870082dcf41.var_afad088dc0cd7ba7[zoneindex][var_9edcb06427e136cc];
}

function private function_2f33e2b4b9719312(checkpoint) {
  checkpoint.var_869e9b25183727a6 = namespace_e36fb96d2958d7cd::function_1801310b8744ec73(checkpoint.zoneindex, checkpoint.var_9edcb06427e136cc);
}

function private function_5364db96ccf17970() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"trigger", var_b37d5221d1f6697a);

    if(isalive(var_b37d5221d1f6697a) && isPlayer(var_b37d5221d1f6697a) && !var_b37d5221d1f6697a.var_1ae950ea7671389d.var_391bebe82698b3d4) {
      function_453eed18285c9df7(var_b37d5221d1f6697a, self, 0);

      if(function_2a11cd287cd4fdc1(self)) {
        var_b37d5221d1f6697a thread frun_free_run::function_e8f4bdacae514c81(var_b37d5221d1f6697a);
      }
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
  player utility::function_32b24db3127bff40(#"frun_checkpoint_reset", #"off");
  player utility::function_32b24db3127bff40(#"frun_checkpoint_reset", #"on");
  function_781cb0bf9fc5f096(player.var_1ae950ea7671389d.var_a2a675cd5ce7825, player);
}

function function_9896bb059895d97(player) {
  if(!player) {
    return;
  }

  player utility::function_32b24db3127bff40(#"frun_checkpoint_skip", #"on");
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
  var_1ae950ea7671389d = frun_free_run::function_97dc8f6dff0a9255();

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
  var_bbef77e21affe6c = frun_free_run::function_97dc8f6dff0a9255().var_afad088dc0cd7ba7[zoneindex][var_9edcb06427e136cc];
  return var_bbef77e21affe6c;
}

function private function_b87286f6bbfe0628() {
  self notify(#"hash_2cbe5424387be2be");
  self endon(#"hash_2cbe5424387be2be");
  flags::function_2f3408423ccc9b2e("prematch_done");
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();

  if(var_cc391870082dcf41.var_246cf322625e8f25 == 0 && var_cc391870082dcf41.var_24aac20c8e5544c5 == 0) {
    return;
  }

  var_a786d56bcce42b38 = var_cc391870082dcf41.var_afad088dc0cd7ba7[var_cc391870082dcf41.var_246cf322625e8f25][var_cc391870082dcf41.var_24aac20c8e5544c5];

  foreach(player in level.players) {
    function_781cb0bf9fc5f096(var_a786d56bcce42b38.checkpoint, player);
  }
}

function function_453eed18285c9df7(player, checkpoint, var_3d9410a387ca814d, var_bf0868dcb6a183fa) {
  if(checkpoint.zoneindex == player.var_1ae950ea7671389d.zoneindex && checkpoint.var_9edcb06427e136cc == player.var_1ae950ea7671389d.var_9edcb06427e136cc) {
    return;
  }

  if(!var_bf0868dcb6a183fa && checkpoint.var_5fac99c61ce13251 && !player.var_1ae950ea7671389d.var_bbe93c9fcd9344a5) {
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
    function_4a5568af18c10f6e(player, checkpoint, var_c8a1b8ec68dc0daf, var_493fa46b6c2816e7);
    function_5b1e5b2ea09adec1(player, var_c8a1b8ec68dc0daf, var_493fa46b6c2816e7);
  }

  if(var_3d9410a387ca814d) {
    function_f5d7a1e93e6ed0ef(player, checkpoint);
  } else if(var_493fa46b6c2816e7) {
    function_f5d7a1e93e6ed0ef(player, checkpoint);
    function_5a7e4eec54c799e8(player, checkpoint);
    player thread namespace_25e22408a6aea5c9::function_7dfa050e71fb01c1(player);
  }

  namespace_fcff552b98571df1::function_a4e3a49755aa5bef();
  namespace_e36fb96d2958d7cd::function_b90bc384cbf8537a(player, player.var_1ae950ea7671389d.var_caed4acc269c7041);
}

function private function_5a7e4eec54c799e8(player, checkpoint) {
  namespace_fcff552b98571df1::function_ad72883c191a0570(player, checkpoint);
  elapsedtimems = namespace_fcff552b98571df1::function_a3a4bf509f50b65e();

  if(elapsedtimems > 0) {
    namespace_fcff552b98571df1::function_1d78941edaf8827e(player, checkpoint.var_b372fa9b906c356b, elapsedtimems);
    var_2343880007e2c9f = int(player getplayerdata("mp", "frunCheckpointBestTimesMS", checkpoint.var_b372fa9b906c356b) ?? 0);

    if(var_2343880007e2c9f > 0) {
      delta = player.var_1ae950ea7671389d.var_f7f77add9ccca410[checkpoint.var_b372fa9b906c356b] - var_2343880007e2c9f;
      player setclientomnvar(o "hash_e098cc5f4658d042", utility::function_6f5d2e1f1ff70482(delta));
    }
  }
}

function private function_4a5568af18c10f6e(player, var_59b39999eaa6a73a, var_c8a1b8ec68dc0daf, var_493fa46b6c2816e7) {
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();

  for(var_54134b699a2e720a = player.var_1ae950ea7671389d.var_57182f65a2d0b140 ?? 0; var_54134b699a2e720a < var_cc391870082dcf41.var_42dbfbf02021b4db.size; var_54134b699a2e720a++) {
    if(var_54134b699a2e720a > var_59b39999eaa6a73a.var_b372fa9b906c356b) {
      return;
    }

    checkpoint = var_cc391870082dcf41.var_42dbfbf02021b4db[var_54134b699a2e720a];
    player.var_1ae950ea7671389d.var_57182f65a2d0b140 = var_54134b699a2e720a;
    function_d9f5c99b3209bbd9(player, checkpoint);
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
  var_4b8953535b8bf4da = frun_free_run::function_97dc8f6dff0a9255().var_150cbad0a1859804;

  if(var_c8a1b8ec68dc0daf) {
    player utility::function_32b24db3127bff40(#"frun_new_zone", #"on");
    return;
  }

  if(var_493fa46b6c2816e7 && var_4b8953535b8bf4da) {
    player utility::function_32b24db3127bff40(#"frun_new_checkpoint", #"on");
  }
}

function private function_dd8d273a50f39ba6(player, zoneindex, var_c8a1b8ec68dc0daf, var_f4ec16d7f40a032d) {
  level endon(#"game_ended");
  player endon(#"disconnect");

  if(!var_c8a1b8ec68dc0daf) {
    return;
  }

  var_1ae950ea7671389d = frun_free_run::function_97dc8f6dff0a9255();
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
  player.var_1ae950ea7671389d.var_caed4acc269c7041 = checkpoint.var_869e9b25183727a6;
  namespace_fcff552b98571df1::function_a0cad25ab7e3540d();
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
    var_f86607a638e6f785 = namespace_fcff552b98571df1::function_d1ac3daa005490d5(player);
    player stats::setextrascore2(var_f86607a638e6f785, "player_best_time_seconds");
  }
}

function private function_f1ff3437ca0de25b() {
  self notify(#"hash_3c5cfe717a3b130f");
  self endon(#"hash_3c5cfe717a3b130f");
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
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();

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
  self notify(#"hash_c9fcdf74ef8d0a7d");
  self endon(#"hash_c9fcdf74ef8d0a7d");
  level endon(#"game_ended");
  flags::function_2f3408423ccc9b2e("prematch_done");
  musicbank_utility::function_5aca66c390aa347d(level.players, #"mp_freerun_start");
  utility::delaycall(1, &musicbank_utility::function_5aca66c390aa347d, level.players, #"hash_9bdc077c73dd04f2");
  utility::flag_set("frun_music_start");
  namespace_fcff552b98571df1::function_341bd1e1d757b178();
  level thread namespace_fcff552b98571df1::function_853cc26a8cd32347();
  namespace_25e22408a6aea5c9::function_cda276c101c430d4();
  wait 1;

  foreach(player in level.players) {
    player hud_message::showsplash("free_run_benchmark");
  }
}

function private function_a5014cf09fbe8971() {
  var_5bf349e1e9de1a4f = (0, 0, 0);
  var_67ce164c6605b3f0 = (100, 300, 500);
  angles = (0, 0, 0);
  function_64ff19cdc4f4210e("<dev string:x8c>", var_5bf349e1e9de1a4f, var_67ce164c6605b3f0, angles, "<dev string:x9d>", 1, 1, 3);

  var_5bf349e1e9de1a4f = (-4350, -1800, 7250);
  var_67ce164c6605b3f0 = (150, 1600, 100);
  angles = (0, 0, 0);
  function_64ff19cdc4f4210e("pool_edge_01", var_5bf349e1e9de1a4f, var_67ce164c6605b3f0, angles, undefined, 0, undefined, undefined);
  var_5bf349e1e9de1a4f = (-2900, -3400, 7250);
  var_67ce164c6605b3f0 = (1600, 150, 100);
  angles = (0, 0, 0);
  function_64ff19cdc4f4210e("pool_edge_02", var_5bf349e1e9de1a4f, var_67ce164c6605b3f0, angles, undefined, 0, undefined, undefined);
  var_5bf349e1e9de1a4f = (-1600, -1800, 7250);
  var_67ce164c6605b3f0 = (150, 1600, 100);
  angles = (0, 0, 0);
  function_64ff19cdc4f4210e("pool_edge_03", var_5bf349e1e9de1a4f, var_67ce164c6605b3f0, angles, undefined, 0, undefined, undefined);
  var_5bf349e1e9de1a4f = (-2900, -200, 7250);
  var_67ce164c6605b3f0 = (1600, 150, 100);
  angles = (0, 0, 0);
  function_64ff19cdc4f4210e("pool_edge_04", var_5bf349e1e9de1a4f, var_67ce164c6605b3f0, angles, undefined, 0, undefined, undefined);
  var_5bf349e1e9de1a4f = (-6500, 1500, 11000);
  var_67ce164c6605b3f0 = (1800, 150, 700);
  angles = (0, 0, 0);
  function_64ff19cdc4f4210e("wingsuit_start_01", var_5bf349e1e9de1a4f, var_67ce164c6605b3f0, angles, undefined, 0, undefined, undefined);
  var_5bf349e1e9de1a4f = (-5700, 2600, 11000);
  var_67ce164c6605b3f0 = (2400, 150, 700);
  angles = (0, 0, 0);
  function_64ff19cdc4f4210e("wingsuit_start_02", var_5bf349e1e9de1a4f, var_67ce164c6605b3f0, angles, undefined, 0, undefined, undefined);
  var_5bf349e1e9de1a4f = (-8000, 2000, 11000);
  var_67ce164c6605b3f0 = (150, 2000, 700);
  angles = (0, 0, 0);
  function_64ff19cdc4f4210e("wingsuit_start_03", var_5bf349e1e9de1a4f, var_67ce164c6605b3f0, angles, undefined, 0, undefined, undefined);
  var_5bf349e1e9de1a4f = (-5300, 2000, 10900);
  var_67ce164c6605b3f0 = (500, 600, 300);
  angles = (0, 0, 0);
  function_64ff19cdc4f4210e("wingsuit_start_04", var_5bf349e1e9de1a4f, var_67ce164c6605b3f0, angles, undefined, 0, undefined, undefined);
}

function private function_64ff19cdc4f4210e(targetname, var_3941bc5c13322d9e, var_67ce164c6605b3f0, angles, var_3d6a1a85fa4c99e6, var_5fac99c61ce13251, var_9bdca9e20b45de1b, var_defa4e1809f8bd9b) {
  var_42cf502b6d79c11c = spawn("trigger_box", var_3941bc5c13322d9e, 0, var_67ce164c6605b3f0, var_67ce164c6605b3f0);
  var_42cf502b6d79c11c.targetname = targetname;
  var_42cf502b6d79c11c.angles = angles;
  var_42cf502b6d79c11c.script_noteworthy = "kill";
  var_42cf502b6d79c11c.script_label = var_5fac99c61ce13251 ? "wingsuit_required" : undefined;
  var_42cf502b6d79c11c.isscripted = 1;

  if(function_b6e966c8f8346c15(var_3d6a1a85fa4c99e6) && var_9bdca9e20b45de1b && var_defa4e1809f8bd9b) {
    var_42cf502b6d79c11c.script_parameters = var_3d6a1a85fa4c99e6;
    var_dbde0eb9148a5d9d = function_127430c86dd7d88c(var_9bdca9e20b45de1b, var_defa4e1809f8bd9b);
    var_42cf502b6d79c11c.target = var_dbde0eb9148a5d9d.checkpoint.targetname;
  }
}

function function_b6e966c8f8346c15(var_3d6a1a85fa4c99e6) {
  if(!var_3d6a1a85fa4c99e6) {
    return 0;
  }

  switch (var_3d6a1a85fa4c99e6) {
    case #"hash_adb1cd289479419c":
    case #"hash_b3c007b3f6f8b165":
    case #"hash_bf0b551225d7e040":
      return 1;
    default:
      assertmsg("<dev string:xc2>" + var_3d6a1a85fa4c99e6);
      return 0;
  }
}

function private function_2391b41c53f9038f() {
  var_9b3677ebddac30e4 = getEntArray("kill", "script_noteworthy");

  foreach(var_42cf502b6d79c11c in var_9b3677ebddac30e4) {
    targetname = var_42cf502b6d79c11c.targetname;

    if(targetname) {
      var_94f507c4cee24d37 = hashcat(@ "hash_1c73e8bf72bc26fd", targetname);
      var_5ba0687fdd5adcdb = getdvarint(var_94f507c4cee24d37, 0);

      if(var_5ba0687fdd5adcdb) {
        continue;
      }
    }

    if(isDefined(var_42cf502b6d79c11c.script_label)) {
      switch (var_42cf502b6d79c11c.script_label) {
        case #"hash_5212723eea4ea3a1":
          var_42cf502b6d79c11c.var_5fac99c61ce13251 = 1;
          break;
        default:
          assertmsg("<dev string:xef>" + var_42cf502b6d79c11c.script_group + "<dev string:x106>");
          break;
      }
    }

    if(isDefined(var_42cf502b6d79c11c.target) && var_42cf502b6d79c11c.target != "") {
      var_5a9c48a0186c1117 = getEnt(var_42cf502b6d79c11c.target, "targetname");

      if(function_b6e966c8f8346c15(var_42cf502b6d79c11c.script_parameters) && var_5a9c48a0186c1117) {
        switch (var_42cf502b6d79c11c.script_parameters) {
          case #"hash_bf0b551225d7e040":
            var_42cf502b6d79c11c.var_7d2a381382af2584 = var_5a9c48a0186c1117.zoneindex;
            var_42cf502b6d79c11c.var_23b6e02ec1962b54 = var_5a9c48a0186c1117.var_9edcb06427e136cc;
            break;
          case #"hash_b3c007b3f6f8b165":
            var_42cf502b6d79c11c.var_7f6b8b00be70706 = var_5a9c48a0186c1117.zoneindex;
            var_42cf502b6d79c11c.var_aa316401a0aed86 = var_5a9c48a0186c1117.var_9edcb06427e136cc;
            break;
          case #"hash_adb1cd289479419c":
            var_42cf502b6d79c11c.var_ba156ddd023dd332 = var_5a9c48a0186c1117.zoneindex;
            var_42cf502b6d79c11c.var_faff550e7091af5a = var_5a9c48a0186c1117.var_9edcb06427e136cc;
            break;
        }
      } else {
        var_33fb6384e0bc0010 = utility::getStructArray(var_42cf502b6d79c11c.target, "targetname");

        foreach(var_e3123fa5175bcee8 in var_33fb6384e0bc0010) {
          if(var_e3123fa5175bcee8.script_noteworthy == "killzone_on") {
            var_5a9c48a0186c1117 = getEnt(var_e3123fa5175bcee8.target, "targetname");
            var_42cf502b6d79c11c.var_7d2a381382af2584 = var_5a9c48a0186c1117.zoneindex;
            var_42cf502b6d79c11c.var_23b6e02ec1962b54 = var_5a9c48a0186c1117.var_9edcb06427e136cc;
            continue;
          }

          if(var_e3123fa5175bcee8.script_noteworthy == "killzone_off") {
            var_5a9c48a0186c1117 = getEnt(var_e3123fa5175bcee8.target, "targetname");
            var_42cf502b6d79c11c.var_7f6b8b00be70706 = var_5a9c48a0186c1117.zoneindex;
            var_42cf502b6d79c11c.var_aa316401a0aed86 = var_5a9c48a0186c1117.var_9edcb06427e136cc;
          }
        }
      }
    }

    function_639d5f2e618b926f(var_42cf502b6d79c11c);
    var_42cf502b6d79c11c thread function_100349365d8368c();
  }
}

function private function_639d5f2e618b926f(var_42cf502b6d79c11c) {
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();

  if(!isDefined(var_cc391870082dcf41.var_9b3677ebddac30e4)) {
    var_cc391870082dcf41.var_9b3677ebddac30e4 = [];
  }

  if(var_42cf502b6d79c11c.var_7d2a381382af2584 && var_42cf502b6d79c11c.var_23b6e02ec1962b54) {
    var_9083c1d9e333ef44 = var_cc391870082dcf41.var_afad088dc0cd7ba7[var_42cf502b6d79c11c.var_7d2a381382af2584][var_42cf502b6d79c11c.var_23b6e02ec1962b54];
  }

  if(var_42cf502b6d79c11c.var_7f6b8b00be70706 && var_42cf502b6d79c11c.var_aa316401a0aed86) {
    var_d9d2c167551d546a = var_cc391870082dcf41.var_afad088dc0cd7ba7[var_42cf502b6d79c11c.var_7f6b8b00be70706][var_42cf502b6d79c11c.var_aa316401a0aed86];
  }

  if(var_42cf502b6d79c11c.var_ba156ddd023dd332 && var_42cf502b6d79c11c.var_faff550e7091af5a) {
    var_3df6b9a672d36926 = var_cc391870082dcf41.var_afad088dc0cd7ba7[var_42cf502b6d79c11c.var_ba156ddd023dd332][var_42cf502b6d79c11c.var_faff550e7091af5a];
  }

  var_bc0625fe20b91e0 = {
    #var_3df6b9a672d36926: var_3df6b9a672d36926, #var_d9d2c167551d546a: var_d9d2c167551d546a, #var_9083c1d9e333ef44: var_9083c1d9e333ef44, #var_42cf502b6d79c11c: var_42cf502b6d79c11c
  };
  var_cc391870082dcf41.var_9b3677ebddac30e4[var_cc391870082dcf41.var_9b3677ebddac30e4.size] = var_bc0625fe20b91e0;
}

function private function_100349365d8368c() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"trigger", var_b37d5221d1f6697a);

    if(!isPlayer(var_b37d5221d1f6697a) || !isalive(var_b37d5221d1f6697a) || var_b37d5221d1f6697a.var_1ae950ea7671389d.var_59e2fdeca3342c99) {
      continue;
    }

    if(function_319f1cee3a98304f(var_b37d5221d1f6697a, self)) {
      function_aae76b5997fc6288(var_b37d5221d1f6697a);
      var_b37d5221d1f6697a notify(#"hash_af7caa25144de8d8");
    }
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
    function_453eed18285c9df7(player, checkpoint, 0, 1);
  }

  if(var_7a8da02a977c0e3e) {
    player utility::function_32b24db3127bff40(#"frun_fault", #"on");
  }

  function_789e1abc18068628(player, checkpoint, var_7a8da02a977c0e3e, var_7a413725eecdf52a);
  var_3123d6b1f5aa174 = player function_f9611ee0a0d07187();
  function_bbd98e9afa4895de(player, player.var_1ae950ea7671389d.var_a2a675cd5ce7825, var_3123d6b1f5aa174);
  namespace_e36fb96d2958d7cd::function_b90bc384cbf8537a(player, player.var_1ae950ea7671389d.var_caed4acc269c7041);
  namespace_e36fb96d2958d7cd::function_b51d5e13aaac51cf(player);
}

function private function_789e1abc18068628(player, checkpoint, var_7a8da02a977c0e3e, var_7a413725eecdf52a) {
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
  player thread namespace_25e22408a6aea5c9::function_3bca9cbf30164638(player, var_7a8da02a977c0e3e, var_7a413725eecdf52a);
}

function function_a5c43a91dc8632ab(player, checkpoint) {
  var_c33ed7e426f2a27d = player.var_1ae950ea7671389d.var_e9402cc2764ece1a[checkpoint.zoneindex][checkpoint.var_9edcb06427e136cc] ?? 0;
  return var_c33ed7e426f2a27d;
}

function function_998a0c9a3974ea3(player, zoneindex) {
  var_c33ed7e426f2a27d = player.var_1ae950ea7671389d.var_546094b50f04eeba[zoneindex] ?? 0;
  return var_c33ed7e426f2a27d;
}

function function_319f1cee3a98304f(player, var_42cf502b6d79c11c) {
  var_25aec1fa1cee3985 = player.var_1ae950ea7671389d.zoneindex;
  var_a2a675cd5ce7825 = player.var_1ae950ea7671389d.var_9edcb06427e136cc;

  if(isDefined(var_42cf502b6d79c11c.var_7d2a381382af2584) && isDefined(var_42cf502b6d79c11c.var_23b6e02ec1962b54)) {
    var_5356a009a56bbc32 = var_25aec1fa1cee3985 > var_42cf502b6d79c11c.var_7d2a381382af2584;
    var_cdc54b9b62bcc60e = var_25aec1fa1cee3985 == var_42cf502b6d79c11c.var_7d2a381382af2584 && var_a2a675cd5ce7825 >= var_42cf502b6d79c11c.var_23b6e02ec1962b54;
    var_a620f70b3a79368 = var_5356a009a56bbc32 || var_cdc54b9b62bcc60e;
  } else {
    var_a620f70b3a79368 = 1;
  }

  if(isDefined(var_42cf502b6d79c11c.var_7f6b8b00be70706) && isDefined(var_42cf502b6d79c11c.var_aa316401a0aed86)) {
    var_817e9dc6299e35f4 = var_25aec1fa1cee3985 < var_42cf502b6d79c11c.var_7f6b8b00be70706;
    var_13b7839d5357528 = var_25aec1fa1cee3985 == var_42cf502b6d79c11c.var_7f6b8b00be70706 && var_a2a675cd5ce7825 < var_42cf502b6d79c11c.var_aa316401a0aed86;
    var_24956f782cc46a12 = var_817e9dc6299e35f4 || var_13b7839d5357528;
  } else {
    var_24956f782cc46a12 = 1;
  }

  if(isDefined(var_42cf502b6d79c11c.var_ba156ddd023dd332) && isDefined(var_42cf502b6d79c11c.var_faff550e7091af5a)) {
    var_f770c1906521788e = var_42cf502b6d79c11c.var_ba156ddd023dd332 == var_25aec1fa1cee3985 && var_42cf502b6d79c11c.var_faff550e7091af5a == var_a2a675cd5ce7825;
  } else {
    var_f770c1906521788e = 1;
  }

  var_a84d4a7a164d2350 = !var_42cf502b6d79c11c.var_5fac99c61ce13251 || player.var_1ae950ea7671389d.var_bbe93c9fcd9344a5;
  return var_a620f70b3a79368 && var_24956f782cc46a12 && var_f770c1906521788e && var_a84d4a7a164d2350;
}

function private function_69fc6b1d75fe6daa() {
  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();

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
  player setOrigin(spawnpoint.origin);
  player setvelocity((0, 0, 0));
  player setplayerangles(spawnpoint.angles);
  player setstance("stand", 1, 1, 1);

  if(isDefined(checkpoint.var_635026ea67b026d1)) {
    player namespace_29443a521c37a7fc::function_1ca79e09e9f633d2();
    player namespace_29443a521c37a7fc::function_a144ec87d3acc2ad(checkpoint.var_635026ea67b026d1);
  }

  if(checkpoint.var_5fac99c61ce13251) {
    var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();
    playerangles = player getplayerangles(1);
    var_73eb507e59f8f61b = anglesToForward((0, playerangles[1], 0));
    var_dc42ce75fd2d0d0d = var_73eb507e59f8f61b * var_cc391870082dcf41.var_44a07aa875eb41;
    player setvelocity(var_dc42ce75fd2d0d0d);
    namespace_29443a521c37a7fc::function_105c09e54abd16c2(player);
  } else {
    player thread function_332c6380b92a56c2();
  }

  frun_free_run::function_c19956ed01128b1d(player);
}

function private function_332c6380b92a56c2() {
  self notify(#"hash_ba91dcf4109273f4");
  self endon(#"hash_ba91dcf4109273f4");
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
  self notify(#"hash_ecc16563f7231cd8");
  self endon(#"hash_ecc16563f7231cd8");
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
  var_b12e379fc5e202df = 5;
  var_b12e389fc5e20512 = 9;
  var_a7f9c0db5d3366b5 = 16;
  var_b12e399fc5e20745 = 9;
  var_766786c3d2b81050 = 17;
  var_88b466b50af2930a = 11;

  if(zoneindex == var_b12e379fc5e202df) {
    level musicbank_utility::function_5aca66c390aa347d(player, #"hash_9bdc067c73dd033f");
    return;
  }

  if(zoneindex == var_b12e389fc5e20512 && var_a7f9c0db5d3366b5 == var_9edcb06427e136cc) {
    level musicbank_utility::function_5aca66c390aa347d(player, #"hash_2679acd7d1676b26");
    return;
  }

  if(zoneindex == var_b12e399fc5e20745 && var_766786c3d2b81050 == var_9edcb06427e136cc) {
    level musicbank_utility::function_5aca66c390aa347d(player, #"hash_9bdc057c73dd018c");
    return;
  }

  if(zoneindex == var_88b466b50af2930a) {
    level musicbank_utility::function_5aca66c390aa347d(player, #"mp_freerun_complete");
  }
}

function private function_137f5e6b9158c3f3(player, zoneindex, var_9edcb06427e136cc) {
  if(zoneindex == 10) {
    if(var_9edcb06427e136cc >= 6 && var_9edcb06427e136cc < 9) {
      player setsoundsubmix("mp_sat_freerun_tunnel_submix");
      return;
    }

    player clearsoundsubmix("mp_sat_freerun_tunnel_submix");
  }
}