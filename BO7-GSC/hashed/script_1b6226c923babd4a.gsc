/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1b6226c923babd4a.gsc
**********************************************/

#using script_44280f644740bac;
#using script_4f9ce8d249a99f4a;
#using script_791d33f366fa4602;
#using scripts\common\utility;

#namespace namespace_1cac7a6a80266fcc;

function init() {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_cc391870082dcf41.var_959c1669e73471ab = {};
  var_cc391870082dcf41.var_959c1669e73471ab.var_d62576017c9dee6 = getdvarfloat(@ "hash_d07c2a8a987b7f27", var_cc391870082dcf41.var_2fbbb592a4127a39.var_3258fb8fb97b3634 ?? 1);
  var_cc391870082dcf41.var_959c1669e73471ab.var_7808919dab0f2904 = [10: "ui_free_run_race_display_10", 9: "ui_free_run_race_display_09", 8: "ui_free_run_race_display_08", 7: "ui_free_run_race_display_07", 6: "ui_free_run_race_display_06", "ui_free_run_race_display_05", 4: "ui_free_run_race_display_04", 3: "ui_free_run_race_display_03", 2: "ui_free_run_race_display_02", 1: "ui_free_run_race_display_01"];
  var_cc391870082dcf41.var_959c1669e73471ab.var_ea180186d55694ae = [10: #"dynamic_percent_display_10", 9: #"dynamic_percent_display_09", 8: #"dynamic_percent_display_08", 7: #"dynamic_percent_display_07", 6: #"dynamic_percent_display_06", #"dynamic_percent_display_05", 4: #"dynamic_percent_display_04", 3: #"dynamic_percent_display_03", 2: #"dynamic_percent_display_02", 1: #"dynamic_percent_display_01"];
  function_85d94fa24a917ac2();

  var_579f0804528a0dd2 = "<dev string:x24>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x42>", "<dev string:x4f>", &function_240fd8f26de8cce9, var_579f0804528a0dd2, "<dev string:x53>", [0]);
  }

  var_579f0804528a0dd2 = "<dev string:x5f>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x7e>", "<dev string:x4f>", &function_240fd8f26de8cce9, var_579f0804528a0dd2, "<dev string:x53>", [0.25]);
  }

  var_579f0804528a0dd2 = "<dev string:x8c>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:xab>", "<dev string:x4f>", &function_240fd8f26de8cce9, var_579f0804528a0dd2, "<dev string:x53>", [0.5]);
  }

  var_579f0804528a0dd2 = "<dev string:xb9>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:xd8>", "<dev string:x4f>", &function_240fd8f26de8cce9, var_579f0804528a0dd2, "<dev string:x53>", [0.75]);
  }

  var_579f0804528a0dd2 = "<dev string:xe6>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x106>", "<dev string:x4f>", &function_240fd8f26de8cce9, var_579f0804528a0dd2, "<dev string:x53>", [1]);
  }

  var_579f0804528a0dd2 = "<dev string:x115>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x163>", "<dev string:x4f>", &function_ae056d66a7387f83, var_579f0804528a0dd2, "<dev string:x53>", undefined);
  }

  var_579f0804528a0dd2 = "<dev string:x178>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x1a1>", "<dev string:x4f>", &function_6182053aed2aadf2, var_579f0804528a0dd2, "<dev string:x53>", undefined);
  }

  level thread function_c97c8f5679a81135();
}

function private function_85d94fa24a917ac2() {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_cc391870082dcf41.var_959c1669e73471ab.var_57b87e2c378e0cc4 = [];
  var_b3a4f5cbec52e2fb = getEntArray("race_display", #script_noteworthy);

  foreach(display in var_b3a4f5cbec52e2fb) {
    display.var_917385c5e4a38af8 = int(display.targetname);
    var_88f7ccafb78a02b9 = var_cc391870082dcf41.var_959c1669e73471ab.var_ea180186d55694ae[display.var_917385c5e4a38af8];
    display setscriptablepartstate(#"race_display_meter", var_88f7ccafb78a02b9);
    var_cc391870082dcf41.var_959c1669e73471ab.var_57b87e2c378e0cc4[var_cc391870082dcf41.var_959c1669e73471ab.var_57b87e2c378e0cc4.size] = display;
  }
}

function private function_c97c8f5679a81135() {
  self notify(#"hash_e58cfe864b7905c4");
  self endon(#"hash_e58cfe864b7905c4");
  level endon(#"game_ended");
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_d62576017c9dee6 = var_cc391870082dcf41.var_959c1669e73471ab.var_d62576017c9dee6;

  while(true) {
    if(var_cc391870082dcf41.var_959c1669e73471ab.var_8eafd12dc13edffb) {
      waitframe();
      continue;
    }

    function_78c33980e6ad7fa7();
    function_26a2a4606ac74951();
    wait var_d62576017c9dee6;
  }
}

function private function_26a2a4606ac74951() {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  foreach(player in level.players) {
    foreach(display in var_cc391870082dcf41.var_959c1669e73471ab.var_57b87e2c378e0cc4) {
      progress = function_fb759e54e4fb8a8f(player, display);
      function_78d9f259081f7ca7(player, display, progress);
    }

    waitframe();
  }
}

function private function_78c33980e6ad7fa7() {
  sortedplayers = arraycombine([], level.players);
  sortedplayers = arraysort(sortedplayers, undefined, &function_7e87c26c1e0631f1);

  foreach(player in level.players) {
    player.var_1ae950ea7671389d.var_9cf035229789a830 = [];
    var_917385c5e4a38af8 = 1;
    var_1aa44b8fb8539707 = undefined;

    foreach(enemyplayer in sortedplayers) {
      if(player == enemyplayer) {
        continue;
      }

      var_1aa44b8fb8539707 = enemyplayer player::getuniqueid();
      player.var_1ae950ea7671389d.var_9cf035229789a830[var_917385c5e4a38af8] = var_1aa44b8fb8539707;
      var_917385c5e4a38af8++;
    }

    enemycount = sortedplayers.size - 1;

    if(enemycount > 0 && enemycount % 2 != 0) {
      player.var_1ae950ea7671389d.var_9cf035229789a830[var_917385c5e4a38af8] = var_1aa44b8fb8539707;
    }

    player.var_1ae950ea7671389d.var_9cf035229789a830[10] = player player::getuniqueid();
    waitframe();
  }
}

function private function_7e87c26c1e0631f1(a, b) {
  var_55c0eaada3c4ab4a = a.var_1ae950ea7671389d.var_a2a675cd5ce7825.var_b372fa9b906c356b ?? 0;
  var_4cfb5d944855b9b = b.var_1ae950ea7671389d.var_a2a675cd5ce7825.var_b372fa9b906c356b ?? 0;
  return var_55c0eaada3c4ab4a >= var_4cfb5d944855b9b;
}

function private function_fb759e54e4fb8a8f(player, display) {
  guid = player.var_1ae950ea7671389d.var_9cf035229789a830[display.var_917385c5e4a38af8];
  var_f884e9570e57e971 = player::getplayerforguid(guid);

  if(!isPlayer(var_f884e9570e57e971)) {
    return 0;
  }

  var_d57f7751c8fd4e02 = function_8af007babef47246(var_f884e9570e57e971);
  return var_d57f7751c8fd4e02;
}

function private function_78d9f259081f7ca7(player, display, progress) {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  omnvarname = var_cc391870082dcf41.var_959c1669e73471ab.var_7808919dab0f2904[display.var_917385c5e4a38af8];
  player setclientomnvar(omnvarname, progress);
}

function private function_8af007babef47246(player) {
  if(!isPlayer(player)) {
    return 0;
  }

  var_8041bf9296ea3c20 = namespace_ded8111a82138b68::function_879e36be517c8598();
  var_32147001ee219f7c = var_8041bf9296ea3c20.var_b372fa9b906c356b ?? 1;
  currentindex = player.var_1ae950ea7671389d.var_a2a675cd5ce7825.var_b372fa9b906c356b ?? 0;
  var_4a62b0f6788ba18e = min(1, currentindex / var_32147001ee219f7c);
  var_d57f7751c8fd4e02 = function_b25817cae82671d3(20 * var_4a62b0f6788ba18e);
  return var_d57f7751c8fd4e02;
}

function private function_240fd8f26de8cce9(host, args) {
  function_3c2bfa3cbaab91f1();
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_d3ae268f69a0a03 = float(args[0]);
  var_f36062ad3097bc8b = function_b25817cae82671d3(20 * var_d3ae268f69a0a03);

  foreach(player in level.players) {
    foreach(display in var_cc391870082dcf41.var_959c1669e73471ab.var_57b87e2c378e0cc4) {
      function_78d9f259081f7ca7(player, display, var_f36062ad3097bc8b);
    }
  }
}

function private function_ae056d66a7387f83(host, args) {
  function_3c2bfa3cbaab91f1();
  var_e192ef1147f518ac = namespace_ec33f26de741e14e::function_7fb3afaa98ee9eeb("<dev string:x4f>");
  var_e192ef1147f518ac.var_c81f5c980304c8ef = !var_e192ef1147f518ac.var_c81f5c980304c8ef;
  level thread function_5e91f3c5c658a1a3(var_e192ef1147f518ac.var_c81f5c980304c8ef);
}

function private function_5e91f3c5c658a1a3(enabled) {
  self notify(#"hash_1447e1a0a368e43a");
  self endon(#"hash_1447e1a0a368e43a");

  if(!enabled) {
    return;
  }

  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  while(true) {
    foreach(player in level.players) {
      for(var_917385c5e4a38af8 = 1; var_917385c5e4a38af8 <= 10; var_917385c5e4a38af8++) {
        delayseconds = var_917385c5e4a38af8 * 0.3;

        foreach(display in var_cc391870082dcf41.var_959c1669e73471ab.var_57b87e2c378e0cc4) {
          if(display.var_917385c5e4a38af8 == var_917385c5e4a38af8) {
            display thread function_67f2bdd7fe7a3eac(delayseconds, player, display, 20);
          }
        }
      }
    }

    wait delayseconds + 1;

    foreach(player in level.players) {
      for(var_917385c5e4a38af8 = 1; var_917385c5e4a38af8 <= 10; var_917385c5e4a38af8++) {
        delayseconds = var_917385c5e4a38af8 * 0.3;

        foreach(display in var_cc391870082dcf41.var_959c1669e73471ab.var_57b87e2c378e0cc4) {
          if(display.var_917385c5e4a38af8 == var_917385c5e4a38af8) {
            display thread function_67f2bdd7fe7a3eac(delayseconds, player, display, 0);
          }
        }
      }
    }

    wait delayseconds + 1;
  }
}

function private function_67f2bdd7fe7a3eac(delayseconds, player, display, var_d57f7751c8fd4e02) {
  self notify(#"hash_de7cca1161a94386");
  self endon(#"hash_de7cca1161a94386");
  wait delayseconds;
  function_78d9f259081f7ca7(player, display, var_d57f7751c8fd4e02);
}

function private function_3c2bfa3cbaab91f1() {
  game[#"hash_afc5977efa9bd5cf"].var_959c1669e73471ab.var_8eafd12dc13edffb = 1;
}

function private function_6182053aed2aadf2(host, args) {
  game[#"hash_afc5977efa9bd5cf"].var_959c1669e73471ab.var_8eafd12dc13edffb = 0;
}

# /