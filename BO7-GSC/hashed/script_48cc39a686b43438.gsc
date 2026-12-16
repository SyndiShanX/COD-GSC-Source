/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_48cc39a686b43438.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_27623f7ac600060c;
#using script_3a9d7a7cfee99885;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\damagefeedback;

#namespace namespace_10a2622e5cab3909;

function private autoexec __init__system__() {
  system::register(#"hash_9aef2bc1f7bb632a", undefined, &pre_init, &post_init);
}

function pre_init() {
  if(!isDefined(level.gametypebundle.var_be8dd79dbae34be5)) {
    return;
  }

  var_20e6d5f71971041b = getscriptbundle(level.gametypebundle.var_be8dd79dbae34be5);

  if(isDefined(var_20e6d5f71971041b.var_48f2306bf59068da) && var_20e6d5f71971041b.var_48f2306bf59068da.size != 0) {
    foreach(data in var_20e6d5f71971041b.var_48f2306bf59068da) {
      if(level.mapname == data.mapname) {
        var_cddf60a846b42aa8 = data.trapsettings;
      }
    }
  }

  if(!isDefined(var_cddf60a846b42aa8)) {
    return;
  }

  var_aaa94c03f536a51 = getscriptbundle(hashcat(%"hash_1b5fcaae6dc93d42", var_cddf60a846b42aa8));

  if(!isDefined(var_aaa94c03f536a51)) {
    return;
  }

  if(!isDefined(level.var_1bc31921d079dc44)) {
    level.var_1bc31921d079dc44 = [];
  }

  foreach(var_f1a32beb7defea56 in var_aaa94c03f536a51.trapsettings) {
    level.var_1bc31921d079dc44[var_f1a32beb7defea56.scripttag] = spawnStruct();
    level.var_1bc31921d079dc44[var_f1a32beb7defea56.scripttag] = var_f1a32beb7defea56;
  }

  level.var_655315530ac9b6a1 = &function_e1ecf079d6d4a1c8;
}

function post_init() {
  level utility::registersharedfunc(#"hash_deff78a6c51cd2a3", #"hash_bec4853d43d80950", &function_ba78c6a9a2d712f5);
  level callback::add(#"firesale_start", &function_9371cba2ebdb7096);
  level callback::add(#"firesale_end", &function_c7c93a70fd920593);
}

function function_e1ecf079d6d4a1c8(victim, attacker) {
  if(attacker.targetname == "trap_attacker" && isDefined(attacker.var_7aec9808165fa725)) {
    if(!isDefined(attacker.var_59419e7814190b1d)) {
      attacker.var_59419e7814190b1d = 0;
    }

    if(attacker.var_59419e7814190b1d == 0) {
      attacker thread function_9720aa8a9eb0ba21();
    }

    attacker.var_59419e7814190b1d++;

    if(attacker.var_59419e7814190b1d == 25) {
      if(isalive(attacker.activator)) {
        attacker.activator namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_ambush");
      }

      if(isPlayer(attacker.var_114edc6e5d40553c) && isalive(attacker.var_114edc6e5d40553c)) {
        attacker.var_114edc6e5d40553c namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_ambush");
      }
    }

    switch (attacker.var_fcda7168a743663a) {
      case #"hash_542e3bc12e7679e0":
        var_ce318cb2d931ad92 = 5;
        var_1138df91bb544b71 = #"hash_ebd44d089398fc62";
        break;
      case #"hash_a25f8da842014a15":
        var_ce318cb2d931ad92 = 10;
        var_1138df91bb544b71 = #"medal_fire";
        break;
      case #"hash_6ba8e38bd7446481":
        var_ce318cb2d931ad92 = 10;
        var_1138df91bb544b71 = #"medal_caustic";
        break;
      case #"hash_221db8e89a49ea54":
        var_ce318cb2d931ad92 = 5;
        var_1138df91bb544b71 = #"hash_ae98cd4e8f59b4a";
        break;
      default:
        var_ce318cb2d931ad92 = 99;
        var_1138df91bb544b71 = #"medal_ambush";
        break;
    }

    if(attacker.var_59419e7814190b1d == var_ce318cb2d931ad92) {
      if(isalive(attacker.activator)) {
        attacker.activator namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(var_1138df91bb544b71);
      }

      if(isPlayer(attacker.var_114edc6e5d40553c) && isalive(attacker.var_114edc6e5d40553c)) {
        attacker.var_114edc6e5d40553c namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(var_1138df91bb544b71);
      }
    }

    if(isPlayer(attacker.activator)) {
      params = spawnStruct();
      params.var_59419e7814190b1d = attacker.var_59419e7814190b1d;
      attacker.activator callback::callback("trap_kill", params);

      if(isPlayer(attacker.var_114edc6e5d40553c)) {
        attacker.var_114edc6e5d40553c callback::callback("trap_kill", params);
      }
    }
  }
}

function function_9720aa8a9eb0ba21() {
  while(true) {
    if(self.var_7aec9808165fa725 getscriptablepartstate("base", 1) != "activate") {
      break;
    }

    waitframe();
  }

  self.var_59419e7814190b1d = 0;
}

function function_80c9f68d350fb272(params, var_4bfdf12fc2336913) {
  if(!isPlayer(params.eattacker)) {
    if(isDefined(params.einflictor) && params.einflictor.targetname == "trap_attacker") {
      switch (self.aicategory) {
        case #"hash_84fcf5e68d7230b2":
          scoreevent = level.var_1bc31921d079dc44[var_4bfdf12fc2336913.targetname].var_b5f16184fd6e2f34;
          break;
        case #"hash_8c089e813083e510":
          scoreevent = level.var_1bc31921d079dc44[var_4bfdf12fc2336913.targetname].var_91f9ac7056573a14;
          break;
        case #"hash_7b0e2f2ed84f34":
          scoreevent = level.var_1bc31921d079dc44[var_4bfdf12fc2336913.targetname].var_a9e37da9ab33c4b4;
          break;
        case #"hash_4e47eb6c32f5b165":
          scoreevent = level.var_1bc31921d079dc44[var_4bfdf12fc2336913.targetname].var_b8d1c96823de6683;
          break;
        default:
          scoreevent = undefined;
          break;
      }

      if(isDefined(scoreevent) && isPlayer(params.einflictor.activator)) {
        var_e200a98b1b05cfbf = spawnStruct();
        var_e200a98b1b05cfbf.scoreevent = scoreevent;
        params.einflictor.activator callback::callback("zombie_score_event", var_e200a98b1b05cfbf);

        if(isDefined(params.einflictor.var_114edc6e5d40553c)) {
          params.einflictor.var_114edc6e5d40553c callback::callback("zombie_score_event", var_e200a98b1b05cfbf);
        }
      }

      if(isDefined(level.var_1bc31921d079dc44[var_4bfdf12fc2336913.targetname].var_9cc1755ff1836d17) && level.var_1bc31921d079dc44[var_4bfdf12fc2336913.targetname].var_9cc1755ff1836d17 != "") {
        utility::ent_flag_set(level.var_1bc31921d079dc44[var_4bfdf12fc2336913.targetname].var_9cc1755ff1836d17);
      }
    }
  }
}

function function_63a557f0f22161af(str_targetname, var_86059bede0d95c63, var_58af06fd7d991572, var_93a1878f1901b4f7, var_4dcbf485031cd3e6, var_68aecb068aaf8bf7, var_3964e8b061ce2c4, params) {
  if(!isDefined(level.var_f301c0b95ea728e2)) {
    if(!isDefined(level.var_f301c0b95ea728e2)) {
      level.var_f301c0b95ea728e2 = [];
    }
  }

  if(!level.gametypebundle.var_b19993a744636fb5) {
    return;
  }

  if(!isDefined(level.var_1bc31921d079dc44[str_targetname])) {
    assertmsg("<dev string:x24>" + str_targetname + "<dev string:x43>");
    return;
  }

  var_6145b677e35bf7c = utility::getStructArray(str_targetname, "targetname");

  if(isDefined(var_86059bede0d95c63)) {
    foreach(var_f5d93163bb80f7b in var_6145b677e35bf7c) {
      var_f5d93163bb80f7b.var_86059bede0d95c63 = var_86059bede0d95c63;
    }
  }

  if(isDefined(var_58af06fd7d991572)) {
    foreach(var_f5d93163bb80f7b in var_6145b677e35bf7c) {
      var_f5d93163bb80f7b.var_58af06fd7d991572 = var_58af06fd7d991572;
    }
  }

  if(isDefined(var_93a1878f1901b4f7)) {
    foreach(var_f5d93163bb80f7b in var_6145b677e35bf7c) {
      var_f5d93163bb80f7b.var_93a1878f1901b4f7 = var_93a1878f1901b4f7;
    }
  }

  if(isDefined(var_4dcbf485031cd3e6)) {
    foreach(var_f5d93163bb80f7b in var_6145b677e35bf7c) {
      var_f5d93163bb80f7b.var_4dcbf485031cd3e6 = var_4dcbf485031cd3e6;
    }
  }

  if(isDefined(var_68aecb068aaf8bf7)) {
    foreach(var_f5d93163bb80f7b in var_6145b677e35bf7c) {
      var_f5d93163bb80f7b.var_68aecb068aaf8bf7 = var_68aecb068aaf8bf7;
    }
  }

  if(isDefined(var_3964e8b061ce2c4)) {
    foreach(var_f5d93163bb80f7b in var_6145b677e35bf7c) {
      var_f5d93163bb80f7b.var_3964e8b061ce2c4 = var_3964e8b061ce2c4;
    }
  }

  level.var_f301c0b95ea728e2 = arraycombineunique(level.var_f301c0b95ea728e2, var_6145b677e35bf7c);
  utility::array_thread(var_6145b677e35bf7c, &function_48918c7647532fea, params);
}

function function_48918c7647532fea(params) {
  self.script_cost = level.var_1bc31921d079dc44[self.targetname].trapcost;
  self.script_duration = level.var_1bc31921d079dc44[self.targetname].trapduration;
  self.script_timeout = level.var_1bc31921d079dc44[self.targetname].var_204569adc9c61cb9;
  self.script_currency = self.script_currency ?? #"essence";
  self.var_2ef127ef5e8d76fc = level.var_1bc31921d079dc44[self.targetname].var_3304f793d93f0819;
  self.var_edb06a64c1fbf4e6 = level.var_1bc31921d079dc44[self.targetname].var_99a361d2e3902966;

  if(isDefined(level.var_1bc31921d079dc44[self.targetname].var_13661690410a598c) && isDefined(self.script_noteworthy)) {
    foreach(data in level.var_1bc31921d079dc44[self.targetname].var_13661690410a598c) {
      if(data.scripttag == self.script_noteworthy) {
        self.var_2ef127ef5e8d76fc = data.var_1831d6a1ac1bfac1;
        break;
      }
    }
  }

  var_3010f232fa3880d9 = utility::getStructArray(self.target, "targetname");

  foreach(pos in var_3010f232fa3880d9) {
    if(pos.script_noteworthy == "switch") {
      if(!isDefined(self.var_8cb293bbcf96b67)) {
        self.var_8cb293bbcf96b67 = [];
      }

      self.var_8cb293bbcf96b67[self.var_8cb293bbcf96b67.size] = pos;
      pos thread function_e850a07052d734b9(self, params);
      continue;
    }

    if(pos.script_noteworthy == "trap") {
      if(!isDefined(self.var_243a1acc47edb76)) {
        self.var_243a1acc47edb76 = [];
      }

      self.var_243a1acc47edb76[self.var_243a1acc47edb76.size] = pos;
      pos thread function_3e4b56ea7285c8ad(self);
    }
  }

  function_6ddc0b65d69cf40c();
  level utility::flag_set(self.targetname + "_trap_init_finished");

  level.var_d6ac96657b3d40e7 = 5;
  function_97779f3254c4cd8a();
}

function function_6ddc0b65d69cf40c() {
  level endon(#"game_ended");

  while(true) {
    var_b7b9bb70a79aaab1 = 1;

    foreach(var_2b90838a040513bb in self.var_8cb293bbcf96b67) {
      if(!isDefined(var_2b90838a040513bb.interact)) {
        var_b7b9bb70a79aaab1 = 0;
      }
    }

    if(var_b7b9bb70a79aaab1) {
      break;
    }

    wait 1;
  }
}

function function_e850a07052d734b9(var_5c5167560f751114, params) {
  self.var_32f1e7774266024b = var_5c5167560f751114;

  if(!isDefined(self.angles)) {
    self.angles = (0, 0, 0);
  }

  if(isDefined(level.var_1bc31921d079dc44[self.var_32f1e7774266024b.targetname].var_d4beef0c08a6c468)) {
    self.var_8622ed559ae149a4 = utility::spawn_model(level.var_1bc31921d079dc44[self.var_32f1e7774266024b.targetname].var_d4beef0c08a6c468, self.origin, self.angles);
  } else if(isDefined(level.var_1bc31921d079dc44[self.var_32f1e7774266024b.targetname].var_1067f1cccca81dfa)) {
    self.var_8622ed559ae149a4 = spawnscriptable(level.var_1bc31921d079dc44[self.var_32f1e7774266024b.targetname].var_1067f1cccca81dfa, self.origin, self.angles);
    self.var_1ed9309883ffd20d = 0;
  } else {
    self.var_8622ed559ae149a4 = spawnscriptable("t10_zm_trap_switch", self.origin, self.angles);
    self.var_1ed9309883ffd20d = 1;
  }

  if(self.script_parameters != "no_minimap") {
    utility::callsharedfunc(#"scriptable", #"hash_10d5e3bb8a551724", self.var_8622ed559ae149a4, "icon");
  }

  assert(self.var_8622ed559ae149a4 getscriptablehaspart("<dev string:x64>"), "<dev string:x69>" + self.origin + "<dev string:x83>");
  assert(self.var_8622ed559ae149a4 getscriptableparthasstate("<dev string:x64>", "<dev string:x9f>"), "<dev string:x69>" + self.origin + "<dev string:xa8>");
  assert(self.var_8622ed559ae149a4 getscriptableparthasstate("<dev string:x64>", "<dev string:xd8>"), "<dev string:x69>" + self.origin + "<dev string:xe1>");
  assert(self.var_8622ed559ae149a4 getscriptableparthasstate("<dev string:x64>", "<dev string:x111>"), "<dev string:x69>" + self.origin + "<dev string:x117>");
  assert(self.var_8622ed559ae149a4 getscriptableparthasstate("<dev string:x64>", "<dev string:x144>"), "<dev string:x69>" + self.origin + "<dev string:x14d>");
  self.var_8622ed559ae149a4.var_32f1e7774266024b = var_5c5167560f751114;

  if(self.var_1ed9309883ffd20d) {
    self.var_551cb3bfeb279a1b = utility::spawn_model("tag_origin", self.origin, self.angles);
    self.var_8622ed559ae149a4 scriptablesetparententity(self.var_551cb3bfeb279a1b);
    self.var_551cb3bfeb279a1b rotateroll(90, 0.5, 0.1, 0.1);
  }

  var_6c22bc8fd556d095 = self.origin;

  if(isDefined(level.var_1bc31921d079dc44[self.var_32f1e7774266024b.targetname].var_7f7ba716eedc26f)) {
    fwd = anglesToForward(self.angles);
    var_6c22bc8fd556d095 += fwd * level.var_1bc31921d079dc44[self.var_32f1e7774266024b.targetname].var_7f7ba716eedc26f;
  }

  if(isDefined(level.var_1bc31921d079dc44[self.var_32f1e7774266024b.targetname].var_38a595a0a10c2d2b)) {
    up = anglestoup(self.angles);
    var_6c22bc8fd556d095 += up * level.var_1bc31921d079dc44[self.var_32f1e7774266024b.targetname].var_38a595a0a10c2d2b;
  }

  var_dd642e56f6f6882d = level.var_1bc31921d079dc44[self.var_32f1e7774266024b.targetname].var_817b9ac7d992a7cf;
  self.interact = function_afebc76c388796fe(var_6c22bc8fd556d095, &function_c43839cbc52960ea, &function_c1d665c28c7c2175, var_dd642e56f6f6882d);
  self.interact.var_3604ebf28ebcdb39 = 1;
  self.interact.var_19fc1095bc89c329 = var_5c5167560f751114;
  self.interact.s_switch = self;
  self.interact.var_cfb168905b4e59ca = var_dd642e56f6f6882d == "large" ? 120 : 80;

  if(isDefined(var_5c5167560f751114.var_2ef127ef5e8d76fc) && !utility::flag(var_5c5167560f751114.var_2ef127ef5e8d76fc)) {
    if(level.var_1bc31921d079dc44[self.var_32f1e7774266024b.targetname].var_7873b2187ef33f8) {
      self.interact.state = "power";
    } else {
      self.interact.state = "off";
    }

    thread function_8f18198a1c4e8d35(var_5c5167560f751114.var_2ef127ef5e8d76fc);
    function_ef7f83b5c18ca699("base", self.interact.state);
    return;
  }

  self.interact.state = "buyable";
  function_ef7f83b5c18ca699("base", self.interact.state);
}

function function_afebc76c388796fe(org_or_ent, use_callback, var_b2107da793be51f7, var_dd642e56f6f6882d) {
  var_45b620bc30783968 = undefined;

  if(isvector(org_or_ent)) {
    var_45b620bc30783968 = spawnscriptable("zm_t10_trap_scriptable_interact", org_or_ent);
  } else if(isvector(org_or_ent.origin)) {
    var_45b620bc30783968 = spawnscriptable("zm_t10_trap_scriptable_interact", org_or_ent.origin);
  }

  if(!isDefined(var_45b620bc30783968)) {
    print("<dev string:x17d>");
    return;
  }

  var_45b620bc30783968.var_dd642e56f6f6882d = var_dd642e56f6f6882d;
  var_45b620bc30783968 utility::function_7c10ea82c1e305b8("base", var_dd642e56f6f6882d);

  if(isfunction(var_b2107da793be51f7)) {
    var_45b620bc30783968 interaction::function_316e9b54139e4683(var_b2107da793be51f7);
  }

  if(isfunction(use_callback)) {
    var_45b620bc30783968 = interaction::function_2558ae94964fd952(var_45b620bc30783968, use_callback);
  }

  return var_45b620bc30783968;
}

function function_ef7f83b5c18ca699(str_part, str_state) {
  if(isDefined(self.interact) && self.interact.var_94d1ab5da995e573) {
    return;
  }

  switch (str_state) {
    case #"hash_5ff4908e6e9a0426":
    case #"hash_e0b47474a33283f0":
      var_44dab05d87d13e07 = "no_power";
      break;
    case #"hash_4fdec2979b2f4017":
    case #"hash_8818ed9a4ecf6ed4":
      var_44dab05d87d13e07 = "ready";
      break;
    case #"hash_b389e7ddef378fd0":
      var_44dab05d87d13e07 = "activate";
      break;
    case #"hash_7b6614415d1b2e48":
    case #"hash_a018e6f02f48c018":
      var_44dab05d87d13e07 = "cooldown";
      break;
    case #"hash_f2cd9b714333fcd4":
      var_44dab05d87d13e07 = "update";
      break;
    case #"hash_3699ac6c262c25ea":
      var_44dab05d87d13e07 = "off";
      break;
  }

  self.var_8622ed559ae149a4 setscriptablepartstate(str_part, var_44dab05d87d13e07);
}

function function_3e4b56ea7285c8ad(var_5c5167560f751114) {
  self.var_32f1e7774266024b = var_5c5167560f751114;

  if(isDefined(level.var_1bc31921d079dc44[self.var_32f1e7774266024b.targetname].var_6e73ddc4a8d0d23f)) {
    self.var_7aec9808165fa725 = utility::spawn_model(level.var_1bc31921d079dc44[self.var_32f1e7774266024b.targetname].var_6e73ddc4a8d0d23f, self.origin, self.angles);
  } else if(isDefined(level.var_1bc31921d079dc44[self.var_32f1e7774266024b.targetname].trapscriptable)) {
    self.var_7aec9808165fa725 = spawnscriptable(level.var_1bc31921d079dc44[self.var_32f1e7774266024b.targetname].trapscriptable, self.origin, self.angles);
  }

  assert(isDefined(self.var_7aec9808165fa725), "<dev string:x1a4>" + self.origin + "<dev string:x1c3>");
  assert(self.var_7aec9808165fa725 getscriptablehaspart("<dev string:x64>"), "<dev string:x250>" + self.origin + "<dev string:x263>");
  assert(self.var_7aec9808165fa725 getscriptableparthasstate("<dev string:x64>", "<dev string:x9f>"), "<dev string:x250>" + self.origin + "<dev string:xa8>");
  assert(self.var_7aec9808165fa725 getscriptableparthasstate("<dev string:x64>", "<dev string:xd8>"), "<dev string:x250>" + self.origin + "<dev string:xe1>");
  assert(self.var_7aec9808165fa725 getscriptableparthasstate("<dev string:x64>", "<dev string:x111>"), "<dev string:x250>" + self.origin + "<dev string:x117>");
  assert(self.var_7aec9808165fa725 getscriptableparthasstate("<dev string:x64>", "<dev string:x144>"), "<dev string:x250>" + self.origin + "<dev string:x14d>");

  if(isent(self.var_7aec9808165fa725)) {
    self.attack_entity = self.var_7aec9808165fa725;
  } else {
    self.attack_entity = utility::spawn_model("tag_origin", self.origin, self.angles);
  }

  self.attack_entity.targetname = "trap_attacker";
  self.attack_entity.var_7aec9808165fa725 = self.var_7aec9808165fa725;
  self.attack_entity.var_fcda7168a743663a = self.var_32f1e7774266024b.targetname;
  self.attack_entity.var_19fc1095bc89c329 = self.var_32f1e7774266024b;

  if(isDefined(var_5c5167560f751114.var_2ef127ef5e8d76fc) && !utility::flag(var_5c5167560f751114.var_2ef127ef5e8d76fc)) {
    function_962dd996e58ee7d0("base", "no_power");
    level utility::flag_wait(var_5c5167560f751114.var_2ef127ef5e8d76fc);
    function_962dd996e58ee7d0("base", "ready");
    return;
  }

  function_962dd996e58ee7d0("base", "ready");
}

function function_962dd996e58ee7d0(str_part, str_state) {
  if(isfunction(self.var_4d40b73592a8fc86)) {
    return [[self.var_4d40b73592a8fc86]](str_part, str_state);
  }

  if(isDefined(self.var_7aec9808165fa725)) {
    self.var_7aec9808165fa725 setscriptablepartstate(str_part, str_state);
    return;
  }

  self setscriptablepartstate(str_part, str_state);
}

function function_8f18198a1c4e8d35(str_flag) {
  level endon(#"game_ended");
  self.interact endon(#"death");

  if(isDefined(self.var_32f1e7774266024b.var_3964e8b061ce2c4)) {
    self[[self.var_32f1e7774266024b.var_3964e8b061ce2c4]]();
  }

  level utility::flag_wait(str_flag);
  self.interact.state = "buyable";
  function_ef7f83b5c18ca699("base", self.interact.state);
}

function function_9371cba2ebdb7096(params) {
  foreach(trap in level.var_f301c0b95ea728e2) {
    trap.var_5d9c9cc665da8323 = trap.script_cost;
    trap.script_cost = 10;

    foreach(var_2b90838a040513bb in self.var_8cb293bbcf96b67) {
      var_2b90838a040513bb.script_cost = 10;
    }
  }
}

function function_c7c93a70fd920593(params) {
  foreach(trap in level.var_f301c0b95ea728e2) {
    trap.script_cost = trap.var_5d9c9cc665da8323;

    foreach(var_2b90838a040513bb in self.var_8cb293bbcf96b67) {
      var_2b90838a040513bb.script_cost = trap.var_5d9c9cc665da8323;
    }
  }
}

function function_c1d665c28c7c2175(interact, player) {
  var_4815cf7722667dab = 1;
  hint_data = {};
  var_f5d93163bb80f7b = interact.var_19fc1095bc89c329;

  if(isDefined(var_f5d93163bb80f7b.var_2ef127ef5e8d76fc) && !utility::flag(var_f5d93163bb80f7b.var_2ef127ef5e8d76fc)) {
    state = "power";
  } else {
    state = interact.state;
  }

  if(!isDefined(state)) {
    return;
  }

  if(isDefined(player) && player.interactions_disabled || interact.var_94d1ab5da995e573) {
    return {
      #string: &"", #type: "HINT_NOICON"};
  }

  if(isDefined(interact.var_19fc1095bc89c329.var_4dcbf485031cd3e6)) {
    return interact.var_19fc1095bc89c329[[interact.var_19fc1095bc89c329.var_4dcbf485031cd3e6]](player);
  }

  if(interact.var_19fc1095bc89c329.script_cost) {
    var_bcfe0ed5ba4c9e74 = interact.var_19fc1095bc89c329.script_cost;
  } else {
    var_bcfe0ed5ba4c9e74 = level.var_1bc31921d079dc44[var_f5d93163bb80f7b.targetname].trapcost;
  }

  if(isDefined(player) && isDefined(level.var_1bc31921d079dc44[var_f5d93163bb80f7b.targetname].trapcost)) {
    if(var_f5d93163bb80f7b.var_edb06a64c1fbf4e6 && !player.var_1131da0d530e7946 && !var_f5d93163bb80f7b.var_6b6c1bfda2809bae && level.players.size > 1) {
      player function_892718809a2147f3(interact);
    }

    if(state == "buyable") {
      hint_data = function_f3f0095f295c63ae(player, var_f5d93163bb80f7b);
      aux_text = hint_data.aux_text;
      var_4815cf7722667dab = hint_data.interactable;
    }
  }

  hint_data.var_d3e5c3e8160e26e1 = var_bcfe0ed5ba4c9e74;

  if(hint_data.var_d3e5c3e8160e26e1 == 0) {
    hint_data.var_776a268784e089af = &"";
    hint_data.var_d3e5c3e8160e26e1 = undefined;
  }

  switch (state) {
    case #"hash_7b6614415d1b2e48":
      aux_text = level.var_1bc31921d079dc44[var_f5d93163bb80f7b.targetname].var_bd2515d409a23c21;
      var_4815cf7722667dab = 0;
      break;
    case #"hash_4fdec2979b2f4017":
      break;
    case #"hash_5ff4908e6e9a0426":
      aux_text = level.var_1bc31921d079dc44[var_f5d93163bb80f7b.targetname].var_d4e63793cbc4c264;
      var_4815cf7722667dab = 0;
      break;
    case #"hash_b389e7ddef378fd0":
      aux_text = level.var_1bc31921d079dc44[var_f5d93163bb80f7b.targetname].var_2b5efbe74b39722c;
      var_4815cf7722667dab = 0;
      break;
  }

  return {
    #interactable: var_4815cf7722667dab, #var_d3e5c3e8160e26e1: hint_data.var_d3e5c3e8160e26e1, #var_776a268784e089af: hint_data.var_776a268784e089af ?? &"shared_hintstrings/cost_essence", #icon: level.var_1bc31921d079dc44[var_f5d93163bb80f7b.targetname].var_f9ca3a75bceb8df2 ?? "ui_icon_zm_ping_trap", #var_492f94db590aab17: hint_data.var_492f94db590aab17, #var_8057007f1447410b: hint_data.var_8057007f1447410b, #buttoncallout: level.var_1bc31921d079dc44[var_f5d93163bb80f7b.targetname].var_9f3f87dc1b5775d0, #aux_text: aux_text ?? &"", #description: level.var_1bc31921d079dc44[var_f5d93163bb80f7b.targetname].var_d8acbd60dd6575e7 ?? &"hash_38d0628731f81057", #title: level.var_1bc31921d079dc44[var_f5d93163bb80f7b.targetname].var_e34e31814ded5ec3 ?? &"shared_hintstrings/trap_title", #params: [var_bcfe0ed5ba4c9e74], #string: &"", #type: "HINT_BUTTON"};
}

function function_892718809a2147f3(interact) {
  if(!function_c396a28e4a9bf134(interact)) {
    return;
  }

  self.var_1131da0d530e7946 = 1;
  thread function_2ea14a06ae8cfadb(interact);
  thread function_aae6f40fd1ab83d6(interact);

  if(!isbot(self)) {
    self notifyonplayercommand("try_partial_doorbuy_kbm", "+reload");
    self notifyonplayercommand("try_partial_doorbuy_gpad", "-usereload");
  }
}

function function_c396a28e4a9bf134(interact) {
  if(isDefined(interact) && distancesquared(self.origin, interact.origin) <= squared(interact.var_cfb168905b4e59ca + 16)) {
    return 1;
  }

  thread function_3fbb163ddce8dc27();
  return 0;
}

function private function_2ea14a06ae8cfadb(interact) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_4941ba1cb93cff9d");

  while(function_c396a28e4a9bf134(interact)) {
    wait 0.1;
  }
}

function private function_aae6f40fd1ab83d6(interact) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_e3d7b5dd2028efc0");

  while(true) {
    notifies = ["try_partial_doorbuy_kbm", "try_partial_doorbuy_gpad"];
    event = utility::waittill_any_in_array_return(notifies);
    isvalidinput = 0;

    if(event == "try_partial_doorbuy_kbm" && !self usinggamepad()) {
      isvalidinput = 1;
    }

    if(event == "try_partial_doorbuy_gpad" && self usinggamepad()) {
      isvalidinput = 1;
    }

    if(isvalidinput && isDefined(interact)) {
      interact thread function_c43839cbc52960ea(self, 1);
    }

    wait 0.2;
  }
}

function private function_f3f0095f295c63ae(player, var_f5d93163bb80f7b) {
  var_b4dab724fa2a3943 = 0;
  var_c6d4f1e2f85e7b7d = 0;
  hint_data = spawnStruct();
  hint_data.interactable = 1;

  if(isPlayer(player) && isDefined(var_f5d93163bb80f7b.script_currency) && isDefined(var_f5d93163bb80f7b.script_cost)) {
    if(var_f5d93163bb80f7b.var_edb06a64c1fbf4e6 && player currency::function_a1686337d9f29f1f(var_f5d93163bb80f7b.script_currency, int(var_f5d93163bb80f7b.script_cost / 2)) && !var_f5d93163bb80f7b.var_6b6c1bfda2809bae && level.players.size > 1) {
      var_b4dab724fa2a3943 = 1;
      hint_data.var_8057007f1447410b = &"shared_hintstrings/hint_buy_half";
      hint_data.var_492f94db590aab17 = 1;
    }

    if(!player currency::function_a1686337d9f29f1f(var_f5d93163bb80f7b.script_currency, var_f5d93163bb80f7b.script_cost)) {
      if(var_f5d93163bb80f7b.var_edb06a64c1fbf4e6 && level.players.size > 1) {
        if(player currency::function_a1686337d9f29f1f(var_f5d93163bb80f7b.script_currency, int(var_f5d93163bb80f7b.script_cost / 2)) && !var_f5d93163bb80f7b.var_6b6c1bfda2809bae) {
          var_c6d4f1e2f85e7b7d = 1;
          hint_data.var_8057007f1447410b = &"shared_hintstrings/hint_buy_half";
          hint_data.var_492f94db590aab17 = 1;
          var_b4dab724fa2a3943 = 1;
        } else {
          hint_data.aux_text = &"shared_hintstrings/not_enough_essence";
          hint_data.interactable = 0;
        }
      } else {
        hint_data.aux_text = &"shared_hintstrings/not_enough_essence";
        hint_data.interactable = 0;
      }
    }
  }

  if(player.var_1131da0d530e7946) {
    player setclientomnvar("ui_zm_doorbuy_can_afford_only_half_buy", var_c6d4f1e2f85e7b7d);
    player setclientomnvar("ui_zm_doorbuy_is_doorbuy", var_b4dab724fa2a3943);

    if(!isbot(player)) {
      player allowreload(!var_b4dab724fa2a3943);
    }
  }

  return hint_data;
}

function private function_3fbb163ddce8dc27() {
  self notify(#"hash_cb6f0cb5504ea221");
  self endon(#"hash_cb6f0cb5504ea221");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self.var_1131da0d530e7946 = 0;
  self setclientomnvar("ui_zm_doorbuy_can_afford_only_half_buy", 0);
  self setclientomnvar("ui_zm_doorbuy_is_doorbuy", 0);

  if(!isbot(self)) {
    self notifyonplayercommandremove("try_partial_doorbuy_kbm", "+reload");
    self notifyonplayercommandremove("try_partial_doorbuy_gpad", "-usereload");
  }

  self notify(#"hash_4941ba1cb93cff9d");
  self notify(#"hash_e3d7b5dd2028efc0");
  wait 0.1;

  if(self && !isbot(self)) {
    self allowreload(1);
  }
}

function private function_c43839cbc52960ea(player, var_3179be4efbed0577 = 0) {
  level endon(#"game_ended");
  self endon(#"hash_955a9472d9eab0a1");

  if(self.var_94d1ab5da995e573) {
    return;
  }

  if(isDefined(self.var_7ca5660b9d5ddbd5)) {
    self[[self.var_7ca5660b9d5ddbd5]]();
    return;
  }

  if(isDefined(self.var_19fc1095bc89c329.var_2ef127ef5e8d76fc)) {
    if(!utility::flag(self.var_19fc1095bc89c329.var_2ef127ef5e8d76fc)) {
      return;
    }
  }

  if(isDefined(player) && player.interactions_disabled) {
    return;
  }

  if(!self.var_3604ebf28ebcdb39) {
    return;
  }

  if(isDefined(self.var_19fc1095bc89c329.var_93a1878f1901b4f7)) {
    if(!self.var_19fc1095bc89c329[[self.var_19fc1095bc89c329.var_93a1878f1901b4f7]](player, self)) {
      return;
    }
  } else if(isDefined(player) && isDefined(self.var_19fc1095bc89c329.script_currency) && isDefined(self.var_19fc1095bc89c329.script_cost)) {
    if(var_3179be4efbed0577) {
      if(!self.var_19fc1095bc89c329.var_6b6c1bfda2809bae && player currency::attempt_purchase(self.var_19fc1095bc89c329.script_currency, int(self.var_19fc1095bc89c329.script_cost / 2), 1)) {
        self.var_19fc1095bc89c329.var_6b6c1bfda2809bae = 1;
        player playRumbleOnEntity("damage_heavy");
        self.var_19fc1095bc89c329.script_cost = int(self.var_19fc1095bc89c329.script_cost / 2);
        player function_3fbb163ddce8dc27();
        self.var_19fc1095bc89c329.var_114edc6e5d40553c = player;
        player playsoundtoplayer("ui_zm_core_door_purchase_partial", player);
      }

      return;
    }

    if(!player currency::attempt_purchase(self.var_19fc1095bc89c329.script_currency, self.var_19fc1095bc89c329.script_cost, 1)) {
      iprintlnbold("<dev string:x281>");

      return;
    }
  }

  player function_3fbb163ddce8dc27();
  player playRumbleOnEntity("damage_heavy");

  foreach(s_switch in self.var_19fc1095bc89c329.var_8cb293bbcf96b67) {
    s_switch.interact.state = "activate";
    s_switch.interact.var_3604ebf28ebcdb39 = 0;
    s_switch function_ef7f83b5c18ca699("base", s_switch.interact.state);

    if(s_switch.var_1ed9309883ffd20d) {
      s_switch.var_551cb3bfeb279a1b rotateroll(-180, 0.5, 0.1, 0.1);
    }
  }

  self.activator = player;

  if(self.var_19fc1095bc89c329.var_114edc6e5d40553c == player) {
    self.var_19fc1095bc89c329.var_114edc6e5d40553c = undefined;
  }

  params = {};
  params.currency = self.var_19fc1095bc89c329.script_currency ?? "";
  params.cost = self.var_19fc1095bc89c329.script_cost ?? 0;
  params.position = self.s_switch.origin;
  params.trap_name = self.s_switch.var_32f1e7774266024b.targetname;
  params.activator = self.activator;
  player callback::callback("purchase_trap", params);

  if(self.var_19fc1095bc89c329.var_edb06a64c1fbf4e6) {
    self.var_19fc1095bc89c329.script_cost = level.var_1bc31921d079dc44[self.var_19fc1095bc89c329.targetname].trapcost;
  }

  utility::array_thread(self.var_19fc1095bc89c329.var_243a1acc47edb76, &function_962dd996e58ee7d0, "base", "activate");
  assert(isDefined(self.var_19fc1095bc89c329.var_86059bede0d95c63), "<dev string:x294>");
  utility::array_thread(self.var_19fc1095bc89c329.var_243a1acc47edb76, self.var_19fc1095bc89c329.var_86059bede0d95c63, player);

  foreach(var_d06072187e053746 in self.var_19fc1095bc89c329.var_243a1acc47edb76) {
    var_d06072187e053746.attack_entity.activator = player;
    var_d06072187e053746.attack_entity.var_114edc6e5d40553c = self.var_19fc1095bc89c329.var_114edc6e5d40553c;
    var_d06072187e053746.attack_entity.var_59419e7814190b1d = 0;
  }

  thread function_2dbb4bc4f83ee04f(self.var_19fc1095bc89c329.script_duration);

  if(!level callback::exists(#"on_ai_killed", &function_a475b7172c6d06e4, self.var_19fc1095bc89c329)) {
    level callback::add(#"on_ai_killed", &function_a475b7172c6d06e4, self.var_19fc1095bc89c329);
  }

  self waittill(#"hash_c7730900e2b6214");

  if(level callback::exists(#"on_ai_killed", &function_a475b7172c6d06e4, self.var_19fc1095bc89c329)) {
    level callback::remove(#"on_ai_killed", &function_a475b7172c6d06e4, self.var_19fc1095bc89c329);
  }

  foreach(s_switch in self.var_19fc1095bc89c329.var_8cb293bbcf96b67) {
    s_switch.interact.state = "cooldown";
    s_switch function_ef7f83b5c18ca699("base", s_switch.interact.state);

    if(s_switch.var_1ed9309883ffd20d) {
      s_switch.var_551cb3bfeb279a1b rotateroll(180, 0.5, 0.1, 0.1);
    }
  }

  utility::array_thread(self.var_19fc1095bc89c329.var_243a1acc47edb76, &function_962dd996e58ee7d0, "base", "cooldown");
  assert(isDefined(self.var_19fc1095bc89c329.var_58af06fd7d991572), "<dev string:x2c3>");
  utility::array_thread(self.var_19fc1095bc89c329.var_243a1acc47edb76, self.var_19fc1095bc89c329.var_58af06fd7d991572, player);

  if(isDefined(self.var_19fc1095bc89c329.var_68aecb068aaf8bf7)) {
    self.var_19fc1095bc89c329[[self.var_19fc1095bc89c329.var_68aecb068aaf8bf7]]();
  } else {
    if(isDefined(self.var_19fc1095bc89c329.script_timeout)) {
      var_1b91b0e87ee50587 = self.var_19fc1095bc89c329.script_timeout;
    }

    if(getdvarint(@ "hash_cfcdb945d0507870", 0) == 1) {
      var_1b91b0e87ee50587 = level.var_d6ac96657b3d40e7;
    }

    if(isDefined(var_1b91b0e87ee50587)) {
      self.var_19fc1095bc89c329 utility::waittill_notify_or_timeout("trap_finish_cooldown_early", var_1b91b0e87ee50587);
    }
  }

  if(self.var_19fc1095bc89c329.var_edb06a64c1fbf4e6) {
    self.var_19fc1095bc89c329.var_114edc6e5d40553c = undefined;
    self.var_19fc1095bc89c329.var_6b6c1bfda2809bae = 0;
  }

  foreach(var_d06072187e053746 in self.var_19fc1095bc89c329.var_243a1acc47edb76) {
    var_d06072187e053746.attack_entity.activator = undefined;
    var_d06072187e053746.attack_entity.var_114edc6e5d40553c = undefined;
  }

  foreach(s_switch in self.var_19fc1095bc89c329.var_8cb293bbcf96b67) {
    s_switch.interact.state = "buyable";
    s_switch function_ef7f83b5c18ca699("base", s_switch.interact.state);
    s_switch.interact.var_3604ebf28ebcdb39 = 1;
  }

  if(!self.var_19fc1095bc89c329.var_dfcd26bbb344a0b0) {
    utility::array_thread(self.var_19fc1095bc89c329.var_243a1acc47edb76, &function_962dd996e58ee7d0, "base", "ready");
  }

  self.activator = undefined;
  sparams = spawnStruct();
  sparams.trap = self.var_19fc1095bc89c329;
  callback::callback("on_trap_ready", sparams);
}

function function_a475b7172c6d06e4(sparams, var_4bfdf12fc2336913) {
  if(!damagefeedback::isusingstackablehitmarker()) {
    return;
  }

  foreach(trap in var_4bfdf12fc2336913.var_243a1acc47edb76) {
    if(!(isDefined(sparams.eattacker.activator) && isDefined(trap.attack_entity)) || trap.attack_entity != sparams.eattacker) {
      continue;
    }

    sparams.eattacker.activator damagefeedback::updatedamagefeedback("standard", sparams.idamage >= self.health, sparams.biscritical, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, 2);
  }

  self.var_a13bed1ac47e1b2c = level.var_1bc31921d079dc44[var_4bfdf12fc2336913.targetname].var_208214f9a6a61809;
  function_80c9f68d350fb272(sparams, var_4bfdf12fc2336913);
}

function function_2dbb4bc4f83ee04f(var_dc58879cfee40e71) {
  level endon(#"game_ended");
  self endon(#"hash_c7730900e2b6214");
  wait var_dc58879cfee40e71;
  self notify(#"hash_c7730900e2b6214");
}

function function_477b6dafe486c6b0(var_2f22441f4bf37e9f, var_94d1ab5da995e573) {
  level endon(#"game_ended");
  var_874f1a5a9c22585f = utility::getStructArray(var_2f22441f4bf37e9f, "targetname");

  foreach(var_2b90838a040513bb in var_874f1a5a9c22585f) {
    foreach(var_5c8e651a28e9d554 in var_2b90838a040513bb.var_8cb293bbcf96b67) {
      if(isDefined(var_5c8e651a28e9d554.var_8622ed559ae149a4) && isDefined(var_5c8e651a28e9d554.interact)) {
        if(var_94d1ab5da995e573) {
          var_5c8e651a28e9d554 function_ef7f83b5c18ca699("base", "power");
          var_5c8e651a28e9d554.var_bf504c4b092b49d2 = var_5c8e651a28e9d554.interact.state;
          var_5c8e651a28e9d554.interact.var_94d1ab5da995e573 = var_94d1ab5da995e573;

          if(isDefined(var_5c8e651a28e9d554.var_ce72993ecfa880f4)) {
            var_5c8e651a28e9d554[[var_5c8e651a28e9d554.var_ce72993ecfa880f4]]();
          }

          continue;
        }

        var_5c8e651a28e9d554.interact.var_94d1ab5da995e573 = var_94d1ab5da995e573;

        if(var_5c8e651a28e9d554.var_bf504c4b092b49d2 == "activate" && var_5c8e651a28e9d554.interact.state == "buyable") {
          var_5c8e651a28e9d554 function_ef7f83b5c18ca699("base", "cooldown");

          if(isDefined(var_5c8e651a28e9d554.var_602abdfe6392b6eb)) {
            var_5c8e651a28e9d554[[var_5c8e651a28e9d554.var_602abdfe6392b6eb]]();
          }

          wait 1;
          var_5c8e651a28e9d554 function_ef7f83b5c18ca699("base", var_5c8e651a28e9d554.interact.state);
          continue;
        }

        var_5c8e651a28e9d554 function_ef7f83b5c18ca699("base", var_5c8e651a28e9d554.interact.state);

        if(isDefined(var_5c8e651a28e9d554.var_602abdfe6392b6eb)) {
          var_5c8e651a28e9d554[[var_5c8e651a28e9d554.var_602abdfe6392b6eb]]();
        }
      }
    }
  }
}

function function_12640169421ca5e7(var_2f22441f4bf37e9f, var_e187252c277f51b1, var_eeb9a3815362758c) {
  var_874f1a5a9c22585f = utility::getStructArray(var_2f22441f4bf37e9f, "targetname");

  foreach(var_2b90838a040513bb in var_874f1a5a9c22585f) {
    foreach(var_5c8e651a28e9d554 in var_2b90838a040513bb.var_8cb293bbcf96b67) {
      var_5c8e651a28e9d554.var_ce72993ecfa880f4 = var_e187252c277f51b1;
      var_5c8e651a28e9d554.var_602abdfe6392b6eb = var_eeb9a3815362758c;
    }
  }
}

function function_ba78c6a9a2d712f5(var_94d1ab5da995e573) {
  level endon(#"game_ended");

  if(!isarray(level.var_f301c0b95ea728e2) || level.var_f301c0b95ea728e2.size == 0) {
    return;
  }

  foreach(var_2b90838a040513bb in level.var_f301c0b95ea728e2) {
    foreach(var_5c8e651a28e9d554 in var_2b90838a040513bb.var_8cb293bbcf96b67) {
      if(isDefined(var_5c8e651a28e9d554.var_8622ed559ae149a4) && isDefined(var_5c8e651a28e9d554.interact)) {
        if(var_94d1ab5da995e573) {
          var_5c8e651a28e9d554 function_ef7f83b5c18ca699("base", "power");
          var_5c8e651a28e9d554.var_bf504c4b092b49d2 = var_5c8e651a28e9d554.interact.state;
          var_5c8e651a28e9d554.interact.var_94d1ab5da995e573 = var_94d1ab5da995e573;

          if(isDefined(var_5c8e651a28e9d554.var_ce72993ecfa880f4)) {
            var_5c8e651a28e9d554[[var_5c8e651a28e9d554.var_ce72993ecfa880f4]]();
          }

          continue;
        }

        var_5c8e651a28e9d554.interact.var_94d1ab5da995e573 = var_94d1ab5da995e573;

        if(var_5c8e651a28e9d554.var_bf504c4b092b49d2 == "activate" && var_5c8e651a28e9d554.interact.state == "buyable") {
          var_5c8e651a28e9d554 function_ef7f83b5c18ca699("base", "cooldown");

          if(isDefined(var_5c8e651a28e9d554.var_602abdfe6392b6eb)) {
            var_5c8e651a28e9d554[[var_5c8e651a28e9d554.var_602abdfe6392b6eb]]();
          }

          wait 1;
          var_5c8e651a28e9d554 function_ef7f83b5c18ca699("base", var_5c8e651a28e9d554.interact.state);
          continue;
        }

        var_5c8e651a28e9d554 function_ef7f83b5c18ca699("base", var_5c8e651a28e9d554.interact.state);

        if(isDefined(var_5c8e651a28e9d554.var_602abdfe6392b6eb)) {
          var_5c8e651a28e9d554[[var_5c8e651a28e9d554.var_602abdfe6392b6eb]]();
        }
      }
    }
  }
}

function function_a19b9fabde9c5075(var_2f22441f4bf37e9f, var_954ab25ca7274839, var_9741f4677ed6e16, var_cbeb829c335b047b) {
  var_874f1a5a9c22585f = utility::getStructArray(var_2f22441f4bf37e9f, "targetname");

  if(var_9741f4677ed6e16) {
    foreach(var_2b90838a040513bb in var_874f1a5a9c22585f) {
      var_2b90838a040513bb.var_8f7b30ae6520029c = [spawnscriptable(var_954ab25ca7274839, var_2b90838a040513bb.origin, var_2b90838a040513bb.angles)];
    }

    return;
  }

  foreach(var_2b90838a040513bb in var_874f1a5a9c22585f) {
    var_2b90838a040513bb.var_8f7b30ae6520029c = [];
    var_ea12205a88b107cd = var_cbeb829c335b047b ? [utility::array_random(var_2b90838a040513bb.var_8cb293bbcf96b67)] : var_2b90838a040513bb.var_8cb293bbcf96b67;

    foreach(var_8f3b4bff34b5874 in var_ea12205a88b107cd) {
      minimap_icon = spawnscriptable(var_954ab25ca7274839, var_8f3b4bff34b5874.origin, var_8f3b4bff34b5874.angles);
      var_2b90838a040513bb.var_8f7b30ae6520029c[var_2b90838a040513bb.var_8f7b30ae6520029c.size] = minimap_icon;
    }
  }
}

function private function_97779f3254c4cd8a() {
  devgui::function_9082edeb5db93280("<dev string:x2f5>");
  devgui::function_cd4e263c1f3018ae("<dev string:x2fe>", "<dev string:x318>", &function_db67b1af1206a2cd, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x332>", "<dev string:x34c>", &function_db67b1af1206a2cd, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x366>", "<dev string:x380>", &function_db67b1af1206a2cd, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x39a>", "<dev string:x3b5>", &function_db67b1af1206a2cd, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x3d0>", "<dev string:x3eb>", &function_db67b1af1206a2cd, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x406>", "<dev string:x421>", &function_db67b1af1206a2cd, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x43c>", "<dev string:x457>", &function_db67b1af1206a2cd, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x472>", "<dev string:x48d>", &function_db67b1af1206a2cd, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x4a8>", "<dev string:x4b7>", &function_7d16ce3f30f4d998);
  devgui::function_cd4e263c1f3018ae("<dev string:x4c6>", "<dev string:x4e0>", &function_17c692f2e20a4ca1);
  devgui::function_cd4e263c1f3018ae("<dev string:x4f4>", "<dev string:x50d>", &function_17c692f2e20a4ca1);
  devgui::function_77df7fe7dd273e10();
}

function function_17c692f2e20a4ca1(params) {
  var_94d1ab5da995e573 = params[0] == "<dev string:x521>";
  function_ba78c6a9a2d712f5(var_94d1ab5da995e573);
}

function function_db67b1af1206a2cd(params) {
  setDvar(@ "hash_cfcdb945d0507870", 1);
  level.var_d6ac96657b3d40e7 = int(params[0]);
}

function function_7d16ce3f30f4d998(params) {
  foreach(trap in level.var_f301c0b95ea728e2) {
    if(trap.interact.state == "<dev string:xd8>") {
      trap.interact notify(#"hash_c7730900e2b6214");
    }
  }
}

function function_daabee83b751549f(interact, player) {
  if(isDefined(interact) && isDefined(player)) {
    interact function_c43839cbc52960ea(player);
  }
}

# /