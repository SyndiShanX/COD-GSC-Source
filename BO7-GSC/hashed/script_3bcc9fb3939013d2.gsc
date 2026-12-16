/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3bcc9fb3939013d2.gsc
**********************************************/

#using script_208a12cbcccbfa63;
#using script_49ad4836e54c2e6b;
#using script_4f9ce8d249a99f4a;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_7c6dca53aabecd8e;

function init() {
  function_6e7226e19fa08bc5();
  function_f74fc4bd719c32e4();
  level.var_697ba496dd069d1b = 1;
  level thread function_8387cf0f03fb6346();
  callback::add(#"player_connect", &function_b5e8f72faa51650d);

  var_579f0804528a0dd2 = "<dev string:x24>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x6b>", "<dev string:x86>", &function_d908b51fb7a574e6, var_579f0804528a0dd2, "<dev string:x8a>", undefined);
  }

  var_579f0804528a0dd2 = "<dev string:x8d>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:xe1>", "<dev string:x86>", &function_e5a89a03fa4934ba, var_579f0804528a0dd2, "<dev string:x8a>", undefined);
  }
}

function private function_b5e8f72faa51650d(params) {
  thread function_6d3a60b4241c86fe();
  thread function_7c7cdc93fac3b8bf();
  thread function_d4f912ae2281c530();
  thread function_6c6a914ec3cd7e65();
  thread function_f144812e6346f249();
}

function private function_6e7226e19fa08bc5() {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_cc391870082dcf41.var_24471a67911d2acb = getdvarint(@ "hash_a0622946523d9eae", var_cc391870082dcf41.var_2fbbb592a4127a39.var_987051861db33b85 ?? 7000);
  var_cc391870082dcf41.var_4ac4ecc908907230 = getdvarfloat(@ "hash_4b3b42dd1bee1c6c", var_cc391870082dcf41.var_2fbbb592a4127a39.var_64bf48840b7332e9 ?? 0.5);
  var_cc391870082dcf41.var_9193c4e5a0063ed2 = [#"hidden_path", #"hash_c982c3c389e94830"];
  var_80f06f3206763fe3 = getEntArray("secret_path_trigger", "script_noteworthy");
  var_69eabcf4fb3c2a76 = getEntArray("secret_path_complete_trigger", "script_noteworthy");

  foreach(trigger in var_80f06f3206763fe3) {
    trigger::makeenterexittrigger(trigger, &function_e0e7d621712d6072, undefined, undefined, undefined, &function_2338094b60c86749);
  }

  foreach(trigger in var_69eabcf4fb3c2a76) {
    trigger::makeenterexittrigger(trigger, &function_e0e7d621712d6072, undefined, undefined, undefined, &function_2338094b60c86749);
  }
}

function private function_e0e7d621712d6072(triggeringent, var_d6499b55ed291c51) {
  if(var_d6499b55ed291c51.script_noteworthy == "secret_path_complete_trigger") {
    var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

    if(self.var_1ae950ea7671389d.var_b8ec11d5f312daf5.script_noteworthy == "secret_path_trigger" && self.var_1ae950ea7671389d.var_cca8f3cdd35916d8 && gettime() - self.var_1ae950ea7671389d.var_cca8f3cdd35916d8 < var_cc391870082dcf41.var_24471a67911d2acb) {
      function_62af58177c405e21();
    }
  }

  self.var_1ae950ea7671389d.var_b8ec11d5f312daf5 = var_d6499b55ed291c51;
  self.var_1ae950ea7671389d.var_cca8f3cdd35916d8 = gettime();
}

function private function_2338094b60c86749(triggeringent, var_d6499b55ed291c51) {
  return !isPlayer(triggeringent) || !player::isreallyalive(triggeringent);
}

function private function_62af58177c405e21() {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(randomfloat(1) < var_cc391870082dcf41.var_4ac4ecc908907230) {
    dialog::leaderdialogonplayer(var_cc391870082dcf41.var_9193c4e5a0063ed2[randomint(var_cc391870082dcf41.var_9193c4e5a0063ed2.size)]);
  }
}

function private function_f74fc4bd719c32e4() {
  var_dead930bc3c4635e = ["progress_90": {
    #bit: undefined, #voref: #"progress_90"}, "progress_50": {
    #bit: undefined, #voref: #"progress_50"}, "progress_25": {
    #bit: undefined, #voref: #"progress_25"}, "first_target_shooting": {
    #bit: 2, #voref: #"first_target_shooting"}, "first_dive": {
    #bit: 1, #voref: #"first_dive"}, "first_wall_jump": {
    #bit: 0, #voref: #"first_wall_jump"}];

  foreach(noteworthy, entry in var_dead930bc3c4635e) {
    trigger = getEnt(noteworthy, "script_noteworthy");

    if(trigger) {
      trigger.var_13d7ea3fa7724155 = entry.voref;
      trigger.var_2dd1483eff997493 = entry.bit;
      trigger::makeenterexittrigger(trigger, &function_91d6fd80e8c2f530, undefined, undefined, undefined, &function_2338094b60c86749);
    }
  }
}

function private function_91d6fd80e8c2f530(triggeringent, var_d6499b55ed291c51) {
  if(isDefined(var_d6499b55ed291c51.var_2dd1483eff997493)) {
    if(function_d88190283f548b0a(var_d6499b55ed291c51.var_2dd1483eff997493)) {
      return;
    }

    function_6edf51a291cf6be2(var_d6499b55ed291c51.var_2dd1483eff997493);
  }

  dialog::leaderdialogonplayer(var_d6499b55ed291c51.var_13d7ea3fa7724155);
}

function private function_6d3a60b4241c86fe() {
  self notify(#"hash_599777acfdacf8e4");
  self endon(#"hash_599777acfdacf8e4");
  level endon(#"game_ended");
  self endon(#"disconnect");
  self waittill(#"frun_killzone_death");
  dialog::leaderdialogonplayer(#"first_death");
}

function private function_7c7cdc93fac3b8bf() {
  self notify(#"hash_525b3c6c5c1d9955");
  self endon(#"hash_525b3c6c5c1d9955");
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(function_d88190283f548b0a(3)) {
    return;
  }

  while(true) {
    self waittill(#"hash_c4b3f6231bd9326d", ref);

    if(ref == "equip_grappling_hook") {
      function_6edf51a291cf6be2(3);
      dialog::leaderdialogonplayer(#"hash_402a00bfd92890ba");
      return;
    }
  }
}

function private function_d4f912ae2281c530() {
  self notify(#"hash_50338bea61b704a3");
  self endon(#"hash_50338bea61b704a3");
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(function_d88190283f548b0a(4)) {
    return;
  }

  self waittill(#"hash_2d24f0b2e15c3f12");
  function_6edf51a291cf6be2(4);
  dialog::leaderdialogonplayer(#"hash_1bc06b91ad858b31");
}

function private function_6c6a914ec3cd7e65() {
  self notify(#"hash_dc7e378e3a80dd1b");
  self endon(#"hash_dc7e378e3a80dd1b");
  level endon(#"game_ended");
  self endon(#"disconnect");
  self waittill(#"hash_9e9bf21e01b8eb5", place);
  var_cc5e2854e7317e16 = self.var_1ae950ea7671389d.var_cc5e2854e7317e16;
  var_9d3bc37eee7f5ce1 = self.var_1ae950ea7671389d.var_9d3bc37eee7f5ce1;

  if(place == 1 && var_cc5e2854e7317e16) {
    dialog::leaderdialogonplayer(#"hash_619e2916c3f5de5e");
    return;
  }

  if(var_cc5e2854e7317e16) {
    dialog::leaderdialogonplayer(#"hash_ca18082d1ca93842");
    return;
  }

  if(var_9d3bc37eee7f5ce1) {
    dialog::leaderdialogonplayer(#"hash_18de9c0f870ec35b");
    return;
  }

  if(place == 1) {
    dialog::leaderdialogonplayer(#"hash_eb764ca715a0725e");
    return;
  }

  if(place <= 3) {
    dialog::leaderdialogonplayer(#"hash_7232bc309cc2935d");
    return;
  }

  if(place <= 8) {
    dialog::leaderdialogonplayer(#"hash_a3fe2b30b858d73a");
    return;
  }

  if(place <= 10) {
    dialog::leaderdialogonplayer(#"hash_6fe8755dbf7433ca");
  }
}

function private function_8387cf0f03fb6346() {
  self notify(#"hash_5dd2ef7e630787d1");
  self endon(#"hash_5dd2ef7e630787d1");
  level waittill(#"game_ended");

  foreach(player in level.players) {
    if(player && !player.var_1ae950ea7671389d.var_328df64682b9ec5c) {
      player dialog::leaderdialogonplayer(#"match_timeout");
    }
  }
}

function private function_d88190283f548b0a(bit) {
  var_25e5e4539bbed4dc = int(self getplayerdata("mp", "frunTutorialVoPlayedBitmask") ?? 0);
  return (var_25e5e4539bbed4dc & 1 << bit) != 0;
}

function private function_6edf51a291cf6be2(bit) {
  var_25e5e4539bbed4dc = int(self getplayerdata("mp", "frunTutorialVoPlayedBitmask") ?? 0);
  self setplayerdata("mp", "frunTutorialVoPlayedBitmask", var_25e5e4539bbed4dc | 1 << bit);
}

function private function_f144812e6346f249() {
  self notify(#"hash_f224a10cb89c71f1");
  self endon(#"hash_f224a10cb89c71f1");
  level endon(#"game_ended");
  self endon(#"disconnect");
  utility::ent_flag_wait("loading_done");
  wait 0.5;

  if(!self) {
    return;
  }

  dialog::leaderdialogonplayer(#"prematch");
}

function private function_d908b51fb7a574e6(host, args) {
  host setplayerdata("<dev string:xfa>", "<dev string:xfd>", 0);
}

function private function_e5a89a03fa4934ba(host, args) {
  var_2e885c3402ea51ad = 31;
  host setplayerdata("<dev string:xfa>", "<dev string:xfd>", var_2e885c3402ea51ad);
}

# /