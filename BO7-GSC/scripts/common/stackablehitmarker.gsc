/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\stackablehitmarker.gsc
*************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\ui;
#using scripts\common\utility;

#namespace stackablehitmarker;

function autoexec init() {
  utility::registersharedfunc(#"hud", #"initstackablehitmarker", &initstackablehitmarker);
  utility::registersharedfunc(#"hud", #"hash_82fe4f75d53751e1", &function_58319ead445cea90);
  utility::registersharedfunc(#"hud", #"hash_43bff838e7c0cf81", &function_4b0d6c761edcad8);
  utility::registersharedfunc(#"hud", #"hash_84d4f784de00c6af", &function_bdc354bab03394ce);
  utility::registersharedfunc(#"hud", #"hash_eb86447382b1de03", &function_cd971c7b846f69e8);
  utility::registersharedfunc(#"hud", #"hash_c8c81e6b434c4313", &function_ea26d70758b3a166);
  utility::registersharedfunc(#"hud", #"hash_785d65fc31ffd85", &function_6156498227616d88);
}

function function_58319ead445cea90(omnvarname, flag, var_1f79005287503a96) {
  switch (omnvarname ?? "") {
    case #"hash_e242f25739127d9f":
      var_a804030c1c40f173 = "damage_feedback_weapon_notify";
      break;
    case #"hash_3e06e6c0a0e00af9":
      var_a804030c1c40f173 = "damage_feedback_equipment_notify";
      break;
    case #"hash_1cb96e49c1e03381":
      var_a804030c1c40f173 = "damage_feedback_hardobject_notify";
      break;
  }

  now = gettime();

  if(var_1f79005287503a96 || self.var_37b8c52eeea01de5[var_a804030c1c40f173] != now || getdvarint(@ "hash_605c8c06483a99ac", 1) != 1) {
    self setclientomnvar(omnvarname, flag);
    self setclientomnvar(var_a804030c1c40f173, now);
    self.var_37b8c52eeea01de5[var_a804030c1c40f173] = now;
  }
}

function initstackablehitmarker() {
  level thread function_500b3154293fc161();

  if(function_3f246fcb668b2e7b()) {
    function_44d79c5d14c93b48();
    level callback::add(#"player_connect", &function_5a7f52267fb53d52);
  }
}

function function_bdc354bab03394ce(hitmarkersoundtype, var_795e8a31194a39ac, killingblow) {
  if(!function_3f246fcb668b2e7b()) {
    return;
  }

  victim = var_795e8a31194a39ac.victimentity;

  if(isDefined(victim) && function_773423a0f51dc31e(victim)) {
    if(isDefined(victim.var_1f5c3835df679814)) {
      alias = victim.var_1f5c3835df679814;
    } else if(isDefined(victim.var_2a0bcfaae7400f6f) && !killingblow) {
      alias = victim.var_2a0bcfaae7400f6f;
    } else if(isDefined(victim.var_959d9bf0d800e404) && killingblow) {
      alias = victim.var_959d9bf0d800e404;
    }
  }

  if(!isDefined(alias)) {
    alias = function_6156498227616d88(hitmarkersoundtype);
  }

  if(!isDefined(alias)) {
    return;
  }

  if(isDefined(victim)) {
    result = namespace_9d8e359c3b1041e5::playsoundtoplayersharedfunc(alias, self, victim);

    if(isinfrontend() && !result) {
      playsoundatpos(victim.origin, alias);
    }

    return;
  }

  self playlocalsound(alias);
}

function private function_773423a0f51dc31e(victim) {
  return victim.var_aab5beb67c1704ec;
}

function function_6156498227616d88(hitmarkersoundtype) {
  if(!isDefined(level.var_f8f3ff001f9b39ca)) {
    function_44d79c5d14c93b48();
  }

  return level.var_f8f3ff001f9b39ca[(self.var_928fdcf0c3bebba3 ?? 1) - 1][hitmarkersoundtype];
}

function function_4b0d6c761edcad8(killingblow, isfriendlyhit, headshot, isenemydown, isarmorhit, isarmorbreak, var_8582969205d20a3b, var_b60f6b5bf306f37b) {
  if(isfriendlyhit) {
    if(killingblow) {
      return 5;
    } else {
      return 4;
    }
  } else if(headshot && killingblow) {
    return 8;
  } else if(headshot && !var_b60f6b5bf306f37b) {
    if(isarmorhit) {
      return 10;
    } else if(isarmorbreak) {
      return 11;
    } else {
      return 7;
    }
  } else if(isenemydown) {
    return 9;
  } else if(killingblow) {
    return 3;
  } else if(var_b60f6b5bf306f37b && !isarmorbreak) {
    return ([3: 25, 2: 24, 1: 23][var_b60f6b5bf306f37b] ?? 10);
  } else if(var_b60f6b5bf306f37b && isarmorbreak) {
    return ([3: 28, 2: 27, 1: 26][var_b60f6b5bf306f37b] ?? 10);
  } else if(isarmorhit) {
    return 10;
  } else if(isarmorbreak) {
    return 11;
  } else if(var_8582969205d20a3b) {
    return 21;
  }

  return 2;
}

function function_cd971c7b846f69e8(killingblow, stackablehitmarkerdata) {
  if(isDefined(stackablehitmarkerdata.soundtypeoverride)) {
    return function_665ce5417676c728(stackablehitmarkerdata.soundtypeoverride);
  }

  if(killingblow) {
    return 1;
  }

  return 0;
}

function function_ea26d70758b3a166(killingblow, var_795e8a31194a39ac) {
  if(var_795e8a31194a39ac.var_3e13d05260eee4e1) {
    return (killingblow ? 19 : 18);
  }

  if(killingblow) {
    return 17;
  }

  return 16;
}

function private function_665ce5417676c728(var_3406319376dc2514) {
  switch (var_3406319376dc2514) {
    case 1:
      return 12;
    case 2:
      return 13;
    case 3:
      return 14;
    case 4:
      return 15;
    default:
      return;
  }
}

function private function_44d79c5d14c93b48() {
  level.var_f8f3ff001f9b39ca = [];
  configlist = getscriptbundle(level.gamemodebundle.var_acb3274dd686326);
  level.var_f8f3ff001f9b39ca[0] = function_af9ea8a4fe22dd81(configlist.defaultset);
  level.var_f8f3ff001f9b39ca[1] = function_af9ea8a4fe22dd81(configlist.classicset);
}

function private function_5a7f52267fb53d52(params) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(isDefined(self)) {
    if(isbot(self)) {
      var_928fdcf0c3bebba3 = randomintrange(1, 3);
    } else {
      var_928fdcf0c3bebba3 = utility::requestgamerprofile("sndHitmarkerPreset");
      ui::lui_registercallback("hitmarker_sound_preset_update", &hitmarker_sound_preset_update);
    }

    self.var_928fdcf0c3bebba3 = var_928fdcf0c3bebba3;
  }
}

function private hitmarker_sound_preset_update(val) {
  self.var_928fdcf0c3bebba3 = val;
}

function private function_af9ea8a4fe22dd81(configbundlename) {
  configbundle = getscriptbundle(configbundlename);
  config = [];
  config[0] = configbundle.equiphit;
  config[1] = configbundle.equipkill;
  config[12] = configbundle.equipmentburn;
  config[13] = configbundle.equipmentgas;
  config[14] = configbundle.equipmentelectric;
  config[15] = configbundle.equipmentblunt;
  config[2] = configbundle.var_14b4e5782406eb3b;
  config[3] = configbundle.var_86e5942268956a2e;
  config[4] = configbundle.friendlyhit;
  config[5] = configbundle.friendlykill;
  config[7] = configbundle.headshotregular;
  config[8] = configbundle.headshotkill;
  config[9] = configbundle.enemydowned;
  config[10] = configbundle.armorhit;
  config[11] = configbundle.armordestroy;
  config[21] = configbundle.var_9643a60ce906b1eb;
  config[16] = configbundle.var_b669562b251d2b33;
  config[17] = configbundle.var_edc1b76ab0f250ac;
  config[18] = configbundle.hardobjecthit;
  config[19] = configbundle.hardobjectdestroy;
  return config;
}

function private function_3f246fcb668b2e7b() {
  return istrue(level.gamemodebundle.var_c94c36b93b3c2863.var_41a7d1d90d2f9424);
}

function function_500b3154293fc161() {
  if(level.gamemodebundle.var_ff5875c91bf48d60) {
    devgui::function_9082edeb5db93280("<dev string:x24>");
    devgui::function_502a7d5e4d9dfa5b("<dev string:x3a>", "<dev string:x4a>", &function_5b411e590a03f868);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x69>", "<dev string:x7a>", &function_b2b8038e3dd76b87);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x9a>", "<dev string:xb3>", &function_bfe4bcc4e64ee077);
    devgui::function_502a7d5e4d9dfa5b("<dev string:xda>", "<dev string:xf4>", &function_4fe985ea5d63364a);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x11c>", "<dev string:x135>", &function_f7c06326d39830d9);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x15c>", "<dev string:x176>", &function_142ce1a8c6eb7974);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x19e>", "<dev string:x1c0>", &function_ed096b768fd8c535);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x1eb>", "<dev string:x20e>", &function_f2688d0272c12980);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x23a>", "<dev string:x250>", &function_3e27a77f375049ff);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x274>", "<dev string:x28c>", &function_5945399f04853b55);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x2b2>", "<dev string:x2c9>", &function_c88f2526206f9e45);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x2ee>", "<dev string:x30a>", &function_c06f056d291f2df4);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x333>", "<dev string:x342>", &function_6d0a3adbbc7be108);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x360>", "<dev string:x370>", &function_4c5016fcc0619fa7);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x38f>", "<dev string:x3a7>", &function_b328138b77d07579);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x3cd>", "<dev string:x3e6>", &function_717a2efdeea9d894);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x40d>", "<dev string:x421>", &function_7ecc5ccb4dc7f292);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x444>", "<dev string:x45c>", &function_145f6f48b36d02ed);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x483>", "<dev string:x4a6>", &function_23de81655e8da825);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x4dd>", "<dev string:x4f7>", &function_f8f713aecfc22d5c);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x525>", "<dev string:x544>", &function_9285f95b96669b14);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x577>", "<dev string:x590>", &function_377dd24de7f87340);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x5bd>", "<dev string:x5d7>", &function_303bb46c6128dffe);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x605>", "<dev string:x61f>", &function_42884c79675224e0);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x64e>", "<dev string:x66c>", &function_e5fa03c8651f32d7);
    devgui::function_77df7fe7dd273e10();
    devgui::function_9082edeb5db93280("<dev string:x69e>");
    listbundle = getscriptbundle(level.gamemodebundle.hitmarkericonlist);
    list = listbundle.hitmarkericonlist;

    for(i = 0; i < list.size; i++) {
      typename = list[i].typename;
      devgui::function_cd4e263c1f3018ae("<dev string:x6b8>" + typename, "<dev string:x6be>" + typename, &function_5c75837c70153bd7);
    }

    devgui::function_77df7fe7dd273e10();
  }
}

function function_5b411e590a03f868() {
  markerflag = 0;
  markerflag |= 1;

  foreach(player in level.players) {
    player function_58319ead445cea90("<dev string:x6de>", markerflag);
  }
}

function function_b2b8038e3dd76b87() {
  markerflag = 0;
  markerflag |= 1;
  markerflag |= 2;

  foreach(player in level.players) {
    player function_58319ead445cea90("<dev string:x6de>", markerflag, 1);
  }
}

function function_bfe4bcc4e64ee077() {
  markerflag = 0;
  markerflag |= 1;
  markerflag |= 8;

  foreach(player in level.players) {
    player function_58319ead445cea90("<dev string:x6de>", markerflag);
  }
}

function function_4fe985ea5d63364a() {
  markerflag = 0;
  markerflag |= 1;
  markerflag |= 8;
  markerflag |= 2;

  foreach(player in level.players) {
    player function_58319ead445cea90("<dev string:x6de>", markerflag, 1);
  }
}

function function_f7c06326d39830d9() {
  markerflag = 0;
  markerflag |= 1;
  markerflag |= 4;

  foreach(player in level.players) {
    player function_58319ead445cea90("<dev string:x6de>", markerflag);
  }
}

function function_142ce1a8c6eb7974() {
  markerflag = 0;
  markerflag |= 1;
  markerflag |= 4;
  markerflag |= 2;

  foreach(player in level.players) {
    player function_58319ead445cea90("<dev string:x6de>", markerflag, 1);
  }
}

function function_ed096b768fd8c535() {
  markerflag = 0;
  markerflag |= 1;
  markerflag |= 4;
  markerflag |= 8;

  foreach(player in level.players) {
    player function_58319ead445cea90("<dev string:x6de>", markerflag);
  }
}

function function_f2688d0272c12980() {
  markerflag = 0;
  markerflag |= 1;
  markerflag |= 4;
  markerflag |= 8;
  markerflag |= 2;

  foreach(player in level.players) {
    player function_58319ead445cea90("<dev string:x6de>", markerflag, 1);
  }
}

function function_c06f056d291f2df4() {
  markerflag = 0;
  markerflag |= 1;
  markerflag |= 256;

  foreach(player in level.players) {
    player function_58319ead445cea90("<dev string:x6de>", markerflag);
  }
}

function function_3e27a77f375049ff() {
  markerflag = 0;
  markerflag |= 1;
  markerflag |= 16;

  foreach(player in level.players) {
    player function_58319ead445cea90("<dev string:x6de>", markerflag);
  }
}

function function_5945399f04853b55() {
  markerflag = 0;
  markerflag |= 1;
  markerflag |= 32;

  foreach(player in level.players) {
    player function_58319ead445cea90("<dev string:x6de>", markerflag);
  }
}

function function_c88f2526206f9e45() {
  markerflag = 0;
  markerflag |= 1;
  markerflag |= 64;

  foreach(player in level.players) {
    player function_58319ead445cea90("<dev string:x6de>", markerflag);
  }
}

function function_6d0a3adbbc7be108() {
  markerflag = 0;
  markerflag |= 1;

  foreach(player in level.players) {
    player function_58319ead445cea90("<dev string:x6f5>", markerflag);
  }
}

function function_4c5016fcc0619fa7() {
  markerflag = 0;
  markerflag |= 1;
  markerflag |= 2;

  foreach(player in level.players) {
    player function_58319ead445cea90("<dev string:x6f5>", markerflag, 1);
  }
}

function function_b328138b77d07579() {
  markerflag = 0;
  markerflag |= 1;
  markerflag |= 4;

  foreach(player in level.players) {
    player function_58319ead445cea90("<dev string:x6f5>", markerflag);
  }
}

function function_717a2efdeea9d894() {
  markerflag = 0;
  markerflag |= 1;
  markerflag |= 4;
  markerflag |= 2;

  foreach(player in level.players) {
    player function_58319ead445cea90("<dev string:x6f5>", markerflag, 1);
  }
}

function function_7ecc5ccb4dc7f292() {
  markerflag = 0;
  markerflag |= 1;

  foreach(player in level.players) {
    player function_58319ead445cea90("<dev string:x70b>", markerflag);
  }
}

function function_145f6f48b36d02ed() {
  markerflag = 0;
  markerflag |= 1;
  markerflag |= 2;

  foreach(player in level.players) {
    player function_58319ead445cea90("<dev string:x70b>", markerflag, 1);
  }
}

function function_23de81655e8da825() {
  function_145f6f48b36d02ed();
  function_4c5016fcc0619fa7();
}

function function_f8f713aecfc22d5c() {
  function_5b411e590a03f868();
  function_4c5016fcc0619fa7();
}

function function_9285f95b96669b14() {
  function_b2b8038e3dd76b87();
  function_7ecc5ccb4dc7f292();
}

function function_377dd24de7f87340() {
  function_6d0a3adbbc7be108();
  function_3e27a77f375049ff();
}

function function_303bb46c6128dffe() {
  function_6d0a3adbbc7be108();
  function_b2b8038e3dd76b87();
}

function function_42884c79675224e0() {
  function_6d0a3adbbc7be108();
  function_b2b8038e3dd76b87();
}

function function_e5fa03c8651f32d7() {
  function_6d0a3adbbc7be108();
  function_7ecc5ccb4dc7f292();
}

function function_5c75837c70153bd7(param) {
  foreach(player in level.players) {
    player setclientomnvar("<dev string:x726>", param[0]);
    player setclientomnvar("<dev string:x73b>", gettime());
  }
}

# /