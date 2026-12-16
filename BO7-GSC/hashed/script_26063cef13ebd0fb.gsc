/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_26063cef13ebd0fb.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_27623f7ac600060c;
#using script_3a9d7a7cfee99885;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\mp\damagefeedback;

#namespace traps;

function pre_init() {
  level.var_655315530ac9b6a1 = &function_e1ecf079d6d4a1c8;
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
    }

    if(isPlayer(attacker.activator)) {
      params = spawnStruct();
      params.var_59419e7814190b1d = attacker.var_59419e7814190b1d;
      attacker.activator callback::callback("trap_kill", params);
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

function function_80c9f68d350fb272(params) {
  if(!isPlayer(params.eattacker)) {
    if(isDefined(params.einflictor) && params.einflictor.targetname == "trap_attacker") {
      var_e200a98b1b05cfbf = spawnStruct();

      if(isDefined(params.einflictor.score_event)) {
        var_e200a98b1b05cfbf.scoreevent = params.einflictor.score_event;
      } else {
        var_e200a98b1b05cfbf.scoreevent = #"hash_20573dfa981f16f";
      }

      if(isDefined(params.einflictor.activator)) {
        params.einflictor.activator callback::callback("zombie_score_event", var_e200a98b1b05cfbf);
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

  var_7d6a5d59c7b0f5a5 = utility::getStructArray(str_targetname, "targetname");

  if(isDefined(var_86059bede0d95c63)) {
    foreach(var_701627f1f9c48fe in var_7d6a5d59c7b0f5a5) {
      var_701627f1f9c48fe.var_86059bede0d95c63 = var_86059bede0d95c63;
    }
  }

  if(isDefined(var_58af06fd7d991572)) {
    foreach(var_701627f1f9c48fe in var_7d6a5d59c7b0f5a5) {
      var_701627f1f9c48fe.var_58af06fd7d991572 = var_58af06fd7d991572;
    }
  }

  if(isDefined(var_93a1878f1901b4f7)) {
    foreach(var_701627f1f9c48fe in var_7d6a5d59c7b0f5a5) {
      var_701627f1f9c48fe.var_93a1878f1901b4f7 = var_93a1878f1901b4f7;
    }
  }

  if(isDefined(var_4dcbf485031cd3e6)) {
    foreach(var_701627f1f9c48fe in var_7d6a5d59c7b0f5a5) {
      var_701627f1f9c48fe.var_4dcbf485031cd3e6 = var_4dcbf485031cd3e6;
    }
  }

  if(isDefined(var_68aecb068aaf8bf7)) {
    foreach(var_701627f1f9c48fe in var_7d6a5d59c7b0f5a5) {
      var_701627f1f9c48fe.var_68aecb068aaf8bf7 = var_68aecb068aaf8bf7;
    }
  }

  if(isDefined(var_3964e8b061ce2c4)) {
    foreach(var_701627f1f9c48fe in var_7d6a5d59c7b0f5a5) {
      var_701627f1f9c48fe.var_3964e8b061ce2c4 = var_3964e8b061ce2c4;
    }
  }

  level.var_f301c0b95ea728e2 = arraycombineunique(level.var_f301c0b95ea728e2, var_7d6a5d59c7b0f5a5);
  utility::array_thread(var_7d6a5d59c7b0f5a5, &function_48918c7647532fea, params);
}

function function_84ce1d5572ecd46a(str_targetname, var_42ced0809531114b, var_2e7065969a05cfb1, var_58f9a9185c9e047b, var_52cb44b3fc30106b, var_99e8c174eac195e1, var_7470db667ed8ddd1, var_a9ba9315ad36acac, var_3f77d5fa92c1edbb) {
  var_7d6a5d59c7b0f5a5 = utility::getStructArray(str_targetname, "targetname");

  foreach(trap in var_7d6a5d59c7b0f5a5) {
    if(!isDefined(trap.var_3aa263ea8923b85e)) {
      trap.var_3aa263ea8923b85e = [];
    }

    if(isDefined(var_42ced0809531114b)) {
      trap.var_3aa263ea8923b85e["power"] = var_42ced0809531114b;
    }

    if(isDefined(var_2e7065969a05cfb1)) {
      trap.var_3aa263ea8923b85e["buyable"] = var_2e7065969a05cfb1;
    }

    if(isDefined(var_58f9a9185c9e047b)) {
      trap.var_3aa263ea8923b85e["activate"] = var_58f9a9185c9e047b;
    }

    if(isDefined(var_52cb44b3fc30106b)) {
      trap.var_3aa263ea8923b85e["cooldown"] = var_52cb44b3fc30106b;
    }

    if(isDefined(var_99e8c174eac195e1)) {
      trap.var_3aa263ea8923b85e["custom"] = var_99e8c174eac195e1;
    }

    if(isDefined(var_7470db667ed8ddd1)) {
      trap.var_3aa263ea8923b85e["not_enough_essence"] = var_7470db667ed8ddd1;
    }

    if(isDefined(var_a9ba9315ad36acac)) {
      trap.var_3aa263ea8923b85e["trap_title"] = var_a9ba9315ad36acac;
    }

    if(isDefined(var_3f77d5fa92c1edbb)) {
      trap.var_3aa263ea8923b85e["description"] = var_3f77d5fa92c1edbb;
    }
  }
}

function function_1bbf8ccfa1d3efa(str_targetname, var_ba501304b86b1487) {
  var_7d6a5d59c7b0f5a5 = utility::getStructArray(str_targetname, "targetname");

  foreach(trap in var_7d6a5d59c7b0f5a5) {
    foreach(var_d06072187e053746 in trap.var_243a1acc47edb76) {
      if(isDefined(var_d06072187e053746.attack_entity)) {
        var_d06072187e053746.attack_entity.score_event = var_ba501304b86b1487;
      }
    }
  }
}

function function_48918c7647532fea(params) {
  if(!isDefined(self.var_3aa263ea8923b85e)) {
    self.var_3aa263ea8923b85e = [];
  }

  self.var_8cb293bbcf96b67 = utility::getStructArray(self.target, "targetname");
  self.var_243a1acc47edb76 = utility::getStructArray(self.var_8cb293bbcf96b67[0].target, "targetname");

  foreach(var_2b90838a040513bb in self.var_8cb293bbcf96b67) {
    var_2b90838a040513bb thread function_e850a07052d734b9(self, params);
  }

  foreach(var_bcd2663b0711c8dc in self.var_243a1acc47edb76) {
    var_bcd2663b0711c8dc thread function_3e4b56ea7285c8ad(self);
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

  if(isDefined(self.script_modelname)) {
    self.var_8622ed559ae149a4 = utility::spawn_model(self.script_modelname, self.origin, self.angles);
  } else if(isDefined(self.script_label)) {
    self.var_8622ed559ae149a4 = spawnscriptable(self.script_label, self.origin, self.angles);
    self.var_1ed9309883ffd20d = 0;
  } else {
    self.var_8622ed559ae149a4 = spawnscriptable("t10_zm_trap_switch", self.origin, self.angles);
    self.var_1ed9309883ffd20d = 1;
  }

  utility::callsharedfunc(#"scriptable", #"hash_10d5e3bb8a551724", self.var_8622ed559ae149a4, "icon");
  assert(self.var_8622ed559ae149a4 getscriptablehaspart("<dev string:x24>"), "<dev string:x29>" + self.origin + "<dev string:x43>");
  assert(self.var_8622ed559ae149a4 getscriptableparthasstate("<dev string:x24>", "<dev string:x5f>"), "<dev string:x29>" + self.origin + "<dev string:x68>");
  assert(self.var_8622ed559ae149a4 getscriptableparthasstate("<dev string:x24>", "<dev string:x98>"), "<dev string:x29>" + self.origin + "<dev string:xa1>");
  assert(self.var_8622ed559ae149a4 getscriptableparthasstate("<dev string:x24>", "<dev string:xd1>"), "<dev string:x29>" + self.origin + "<dev string:xd7>");
  assert(self.var_8622ed559ae149a4 getscriptableparthasstate("<dev string:x24>", "<dev string:x104>"), "<dev string:x29>" + self.origin + "<dev string:x10d>");
  self.var_8622ed559ae149a4.var_32f1e7774266024b = var_5c5167560f751114;

  if(self.var_1ed9309883ffd20d) {
    self.var_551cb3bfeb279a1b = utility::spawn_model("tag_origin", self.origin, self.angles);
    self.var_8622ed559ae149a4 scriptablesetparententity(self.var_551cb3bfeb279a1b);
    self.var_551cb3bfeb279a1b rotateroll(90, 0.5, 0.1, 0.1);
  }

  self.radius = var_5c5167560f751114.radius ?? 50;
  self.script_cost = int(var_5c5167560f751114.script_cost ?? 500);
  self.script_currency = var_5c5167560f751114.script_currency ?? #"essence";
  self.script_duration = int(var_5c5167560f751114.script_duration ?? 60);
  self.script_timeout = int(var_5c5167560f751114.script_timeout ?? 15);
  var_dd642e56f6f6882d = var_5c5167560f751114.script_label ?? "small_white_dot";

  if(isDefined(params.var_5e130bba976c4cc1)) {
    fwd = anglesToForward(self.angles);
    var_6c22bc8fd556d095 = self.origin + fwd * params.var_5e130bba976c4cc1;
  } else {
    var_6c22bc8fd556d095 = self.origin;
  }

  self.interact = function_afebc76c388796fe(var_6c22bc8fd556d095, &function_c43839cbc52960ea, &function_c1d665c28c7c2175, var_dd642e56f6f6882d);
  self.interact.var_3604ebf28ebcdb39 = 1;
  self.interact.var_19fc1095bc89c329 = var_5c5167560f751114;
  self.interact.s_switch = self;

  if(params.var_25e31af90e9437ee && isDefined(self.var_32f1e7774266024b.script_flag_set)) {
    self.interact thread function_6da008af6330b88(self.var_32f1e7774266024b.script_flag_set);
  }

  if(params.var_d2f0379eae0e4e36 && params.var_9082dc2b9645cabb) {
    var_d80d3598b47e47b0 = params.var_9082dc2b9645cabb;
    self.var_a7053a7fb8126dca = spawnscriptable(params.var_d2f0379eae0e4e36, self.origin + anglesToForward(self.angles) * var_d80d3598b47e47b0, self.angles);
  }

  if(isDefined(var_5c5167560f751114.script_power) && !utility::flag(var_5c5167560f751114.script_power)) {
    self.interact.state = "power";
    thread function_8f18198a1c4e8d35(var_5c5167560f751114.script_power);
    function_ef7f83b5c18ca699("base", self.interact.state);
    return;
  }

  self.interact.state = "buyable";
  function_ef7f83b5c18ca699("base", self.interact.state);
}

function private function_6da008af6330b88(flag) {
  self setscriptablepartstate("base", "off");
  level endon(#"game_ended");
  level utility::flag_wait(flag);
  self setscriptablepartstate("base", self.var_dd642e56f6f6882d);
}

function function_afebc76c388796fe(org_or_ent, use_callback, var_b2107da793be51f7, var_dd642e56f6f6882d) {
  var_45b620bc30783968 = undefined;

  if(isvector(org_or_ent)) {
    var_45b620bc30783968 = spawnscriptable("zm_quest_scriptable_interact", org_or_ent);
  } else if(isvector(org_or_ent.origin)) {
    var_45b620bc30783968 = spawnscriptable("zm_quest_scriptable_interact", org_or_ent.origin);
  }

  if(!isDefined(var_45b620bc30783968)) {
    print("<dev string:x13d>");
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
  }

  self.var_8622ed559ae149a4 setscriptablepartstate(str_part, var_44dab05d87d13e07);
}

function function_3e4b56ea7285c8ad(var_5c5167560f751114) {
  self.var_32f1e7774266024b = var_5c5167560f751114;

  if(isDefined(self.script_modelname)) {
    self.var_7aec9808165fa725 = utility::spawn_model(self.script_modelname, self.origin, self.angles);
  } else if(isDefined(self.script_label)) {
    self.var_7aec9808165fa725 = spawnscriptable(self.script_label, self.origin, self.angles);
  }

  assert(isDefined(self.var_7aec9808165fa725), "<dev string:x164>" + self.origin + "<dev string:x183>");
  assert(self.var_7aec9808165fa725 getscriptablehaspart("<dev string:x24>"), "<dev string:x210>" + self.origin + "<dev string:x223>");
  assert(self.var_7aec9808165fa725 getscriptableparthasstate("<dev string:x24>", "<dev string:x5f>"), "<dev string:x210>" + self.origin + "<dev string:x68>");
  assert(self.var_7aec9808165fa725 getscriptableparthasstate("<dev string:x24>", "<dev string:x98>"), "<dev string:x210>" + self.origin + "<dev string:xa1>");
  assert(self.var_7aec9808165fa725 getscriptableparthasstate("<dev string:x24>", "<dev string:xd1>"), "<dev string:x210>" + self.origin + "<dev string:xd7>");
  assert(self.var_7aec9808165fa725 getscriptableparthasstate("<dev string:x24>", "<dev string:x104>"), "<dev string:x210>" + self.origin + "<dev string:x10d>");

  if(isent(self.var_7aec9808165fa725)) {
    self.attack_entity = self.var_7aec9808165fa725;
  } else {
    self.attack_entity = utility::spawn_model("tag_origin", self.origin, self.angles);
  }

  self.attack_entity.targetname = "trap_attacker";
  self.attack_entity.var_7aec9808165fa725 = self.var_7aec9808165fa725;
  self.attack_entity.var_fcda7168a743663a = self.var_32f1e7774266024b.targetname;

  if(isDefined(var_5c5167560f751114.script_power) && !utility::flag(var_5c5167560f751114.script_power)) {
    function_962dd996e58ee7d0("base", "no_power");
    level utility::flag_wait(var_5c5167560f751114.script_power);
    function_962dd996e58ee7d0("base", "ready");
    return;
  }

  function_962dd996e58ee7d0("base", "ready");
}

function function_962dd996e58ee7d0(str_part, str_state) {
  if(isDefined(self.var_7aec9808165fa725)) {
    self.var_7aec9808165fa725 setscriptablepartstate(str_part, str_state);
    return;
  }

  self setscriptablepartstate(str_part, str_state);
}

function function_8f18198a1c4e8d35(str_flag) {
  level endon(#"game_ended");

  if(isDefined(self.var_32f1e7774266024b.var_3964e8b061ce2c4)) {
    self[[self.var_32f1e7774266024b.var_3964e8b061ce2c4]]();
  }

  level utility::flag_wait(str_flag);
  self.interact.state = "buyable";
  function_ef7f83b5c18ca699("base", self.interact.state);
}

function function_c1d665c28c7c2175(interact, player) {
  var_4815cf7722667dab = 1;

  if(isDefined(player) && isDefined(interact.s_switch.script_cost) && !player currency::function_a1686337d9f29f1f(#"essence", interact.s_switch.script_cost)) {
    aux_text = &"shared_hintstrings/not_enough_essence";
    var_4815cf7722667dab = 0;
  }

  if(isDefined(interact.var_19fc1095bc89c329.script_power) && !utility::flag(interact.var_19fc1095bc89c329.script_power)) {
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

  if(level utility::flag("all_traps_disabled")) {
    return {
      #string: &"shared_hintstrings/traps_disabled", #type: "HINT_NOBUTTON"};
  } else if(interact utility::ent_flag("trap_disabled")) {
    return {
      #string: &"shared_hintstrings/trap_disabled", #type: "HINT_NOBUTTON"};
  }

  if(isDefined(interact.var_19fc1095bc89c329.var_4dcbf485031cd3e6) && interact.var_19fc1095bc89c329[[interact.var_19fc1095bc89c329.var_4dcbf485031cd3e6]](player)) {
    state = "custom";
  }

  var_ecf767a924f7425f = "HINT_BUTTON";
  var_bcfe0ed5ba4c9e74 = interact.s_switch.script_cost;
  var_d9c72856fe8c11c9 = &"shared_hintstrings/hint_buy";
  var_fab7a50d5b270a7f = &"shared_hintstrings/cost_essence";
  var_25ca4f7bf09cfe46 = interact.s_switch.script_cost;

  switch (state) {
    case #"hash_7b6614415d1b2e48":
      hint = interact function_2f771b7c8fca1d18("cooldown");
      var_4815cf7722667dab = 0;
      break;
    case #"hash_4fdec2979b2f4017":
      hint = interact function_2f771b7c8fca1d18("buyable", player);
      break;
    case #"hash_5ff4908e6e9a0426":
      hint = interact function_2f771b7c8fca1d18("power");
      var_4815cf7722667dab = 0;
      break;
    case #"hash_b389e7ddef378fd0":
      hint = interact function_2f771b7c8fca1d18("activate");
      var_4815cf7722667dab = 0;
      break;
    case #"hash_44e999799ff10fce":
      var_20bfce6f12aa6ba4 = interact function_2f771b7c8fca1d18("custom");
      return var_20bfce6f12aa6ba4;
  }

  trap_title = interact.trap_title ?? &"shared_hintstrings/trap_title";
  var_6d985618f065be43 = interact.var_6d985618f065be43 ?? "ui_icon_zm_ping_trap";
  var_ba6e7deb5680e897 = interact.var_ba6e7deb5680e897 ?? &"hash_38d0628731f81057";
  aux_text = interact.aux_text ?? "";
  return {
    #interactable: var_4815cf7722667dab, #var_d3e5c3e8160e26e1: var_25ca4f7bf09cfe46, #var_776a268784e089af: var_fab7a50d5b270a7f, #icon: var_6d985618f065be43, #buttoncallout: var_d9c72856fe8c11c9, #aux_text: aux_text, #description: var_ba6e7deb5680e897, #title: trap_title, #params: [var_bcfe0ed5ba4c9e74], #string: hint, #type: var_ecf767a924f7425f
  };
}

function function_2f771b7c8fca1d18(state, player) {
  if(isDefined(self.var_19fc1095bc89c329.var_3aa263ea8923b85e["trap_title"])) {
    self.trap_title = self.var_19fc1095bc89c329.var_3aa263ea8923b85e["trap_title"];
  }

  if(isDefined(self.var_19fc1095bc89c329.var_3aa263ea8923b85e["description"])) {
    self.var_ba6e7deb5680e897 = self.var_19fc1095bc89c329.var_3aa263ea8923b85e["description"];
  }

  switch (state) {
    case #"hash_7b6614415d1b2e48":
      if(isDefined(self.var_19fc1095bc89c329.var_3aa263ea8923b85e["cooldown"])) {
        hint = self.var_19fc1095bc89c329.var_3aa263ea8923b85e["cooldown"];
        self.aux_text = self.var_19fc1095bc89c329.var_3aa263ea8923b85e["cooldown"];
      } else {
        hint = &"shared_hintstrings/trap_cooldown_hint";
      }

      return hint;
    case #"hash_4fdec2979b2f4017":
      if(isDefined(self.s_switch.script_cost) && player currency::function_a1686337d9f29f1f(#"essence", self.s_switch.script_cost)) {
        if(isDefined(self.var_19fc1095bc89c329.var_3aa263ea8923b85e["buyable"])) {
          hint = self.var_19fc1095bc89c329.var_3aa263ea8923b85e["buyable"];
          self.aux_text = &"";
        } else {
          hint = &"shared_hintstrings/trap_essence_hint";
        }
      } else if(isDefined(self.var_19fc1095bc89c329.var_3aa263ea8923b85e["not_enough_essence"])) {
        hint = self.var_19fc1095bc89c329.var_3aa263ea8923b85e["not_enough_essence"];
        self.aux_text = &"shared_hintstrings/not_enough_essence";
      } else {
        hint = &"shared_hintstrings/trap_not_enough_essence_hint";
      }

      return hint;
    case #"hash_5ff4908e6e9a0426":
      if(isDefined(self.var_19fc1095bc89c329.var_3aa263ea8923b85e["power"])) {
        hint = self.var_19fc1095bc89c329.var_3aa263ea8923b85e["power"];
        self.aux_text = hint;
      } else {
        hint = &"shared_hintstrings/trap_switch_power_hint";
      }

      return hint;
    case #"hash_b389e7ddef378fd0":
      if(isDefined(self.var_19fc1095bc89c329.var_3aa263ea8923b85e["activate"])) {
        hint = self.var_19fc1095bc89c329.var_3aa263ea8923b85e["activate"];
        self.aux_text = &"shared_hintstrings/trap_activate_hint";
      } else {
        hint = &"shared_hintstrings/trap_activate_hint";
      }

      return hint;
    case #"hash_44e999799ff10fce":
      if(isDefined(self.var_19fc1095bc89c329.var_3aa263ea8923b85e["custom"])) {
        hint = self.var_19fc1095bc89c329.var_3aa263ea8923b85e["custom"];
        self.aux_text = &"";
      } else {
        iprintlnbold("<dev string:x241>");

        hint = {
          #string: &"", #type: "HINT_NOBUTTON"};
      }

      return hint;
    default:
      return;
  }
}

function private function_c43839cbc52960ea(player) {
  level endon(#"game_ended");

  if(self.var_94d1ab5da995e573 || level utility::flag("all_traps_disabled") || utility::ent_flag("trap_disabled")) {
    return;
  }

  if(isDefined(self.var_7ca5660b9d5ddbd5)) {
    self[[self.var_7ca5660b9d5ddbd5]]();
    return;
  }

  if(isDefined(self.var_19fc1095bc89c329.script_power)) {
    if(!utility::flag(self.var_19fc1095bc89c329.script_power)) {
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
  } else if(isDefined(player) && isDefined(self.s_switch.script_currency) && isDefined(self.s_switch.script_cost)) {
    if(!player currency::attempt_purchase(self.s_switch.script_currency, self.s_switch.script_cost, 1)) {
      iprintlnbold("<dev string:x260>");

      return;
    }
  }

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
  params = {};
  params.currency = self.s_switch.script_currency ?? "";
  params.cost = self.s_switch.script_cost ?? 0;
  params.position = self.s_switch.origin;
  params.trap_name = self.s_switch.var_32f1e7774266024b.targetname;
  params.activator = self.activator;
  player callback::callback("purchase_trap", params);

  if(self.var_19fc1095bc89c329.targetname == "oil_trap_ascent") {
    self.var_19fc1095bc89c329.var_243a1acc47edb76[0] function_962dd996e58ee7d0("base", "activate_2");
  } else {
    utility::array_thread(self.var_19fc1095bc89c329.var_243a1acc47edb76, &function_962dd996e58ee7d0, "base", "activate");
  }

  assert(isDefined(self.var_19fc1095bc89c329.var_86059bede0d95c63), "<dev string:x273>");
  utility::array_thread(self.var_19fc1095bc89c329.var_243a1acc47edb76, self.var_19fc1095bc89c329.var_86059bede0d95c63, player);

  foreach(var_d06072187e053746 in self.var_19fc1095bc89c329.var_243a1acc47edb76) {
    var_d06072187e053746.attack_entity.activator = player;
    var_d06072187e053746.attack_entity.var_59419e7814190b1d = 0;
  }

  if(isDefined(self.var_19fc1095bc89c329.script_flag_set)) {
    level utility::flag_set(self.var_19fc1095bc89c329.script_flag_set);
  }

  thread function_2dbb4bc4f83ee04f(self.s_switch.script_duration);
  level callback::add(#"on_ai_killed", &function_a475b7172c6d06e4, self.var_19fc1095bc89c329);
  self waittill(#"hash_c7730900e2b6214");
  level callback::remove(#"on_ai_killed", &function_a475b7172c6d06e4, self.var_19fc1095bc89c329);

  foreach(s_switch in self.var_19fc1095bc89c329.var_8cb293bbcf96b67) {
    s_switch.interact.state = "cooldown";
    s_switch function_ef7f83b5c18ca699("base", s_switch.interact.state);

    if(s_switch.var_1ed9309883ffd20d) {
      s_switch.var_551cb3bfeb279a1b rotateroll(180, 0.5, 0.1, 0.1);
    }
  }

  if(self.var_19fc1095bc89c329.var_dfcd26bbb344a0b0) {
    foreach(var_48fb688db8815cc1 in self.var_19fc1095bc89c329.var_243a1acc47edb76) {
      if(isDefined(level.var_e4f3ed554ddef1c3)) {
        var_48fb688db8815cc1 utility::delaythread(1, &function_962dd996e58ee7d0, "base", "cooldown");
        continue;
      }

      var_48fb688db8815cc1 utility::delaythread(26, &function_962dd996e58ee7d0, "base", "cooldown");
    }
  } else {
    utility::array_thread(self.var_19fc1095bc89c329.var_243a1acc47edb76, &function_962dd996e58ee7d0, "base", "cooldown");
  }

  assert(isDefined(self.var_19fc1095bc89c329.var_58af06fd7d991572), "<dev string:x2a2>");
  utility::array_thread(self.var_19fc1095bc89c329.var_243a1acc47edb76, self.var_19fc1095bc89c329.var_58af06fd7d991572, player);

  if(self.var_19fc1095bc89c329.var_dfcd26bbb344a0b0) {
    foreach(var_48fb688db8815cc1 in self.var_19fc1095bc89c329.var_243a1acc47edb76) {
      if(isDefined(level.var_e4f3ed554ddef1c3)) {
        var_48fb688db8815cc1 utility::delaythread(4, &function_962dd996e58ee7d0, "base", "ready");
        continue;
      }

      var_48fb688db8815cc1 utility::delaythread(45, &function_962dd996e58ee7d0, "base", "ready");
    }
  }

  if(isDefined(self.var_19fc1095bc89c329.var_68aecb068aaf8bf7)) {
    self.var_19fc1095bc89c329[[self.var_19fc1095bc89c329.var_68aecb068aaf8bf7]]();
  } else {
    if(isDefined(self.s_switch.script_timeout)) {
      var_1b91b0e87ee50587 = self.s_switch.script_timeout;
    }

    if(getdvarint(@ "hash_cfcdb945d0507870", 0) == 1) {
      var_1b91b0e87ee50587 = level.var_d6ac96657b3d40e7;
    }

    if(isDefined(var_1b91b0e87ee50587)) {
      self.var_19fc1095bc89c329 utility::waittill_notify_or_timeout("trap_finish_cooldown_early", var_1b91b0e87ee50587);
    }
  }

  foreach(var_d06072187e053746 in self.var_19fc1095bc89c329.var_243a1acc47edb76) {
    var_d06072187e053746.attack_entity.activator = undefined;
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
  var_6f88a6bfefadea5e = spawnStruct();
  var_6f88a6bfefadea5e.var_7aec9808165fa725 = self.s_switch.var_32f1e7774266024b.var_243a1acc47edb76[0].var_7aec9808165fa725;
  callback::callback("on_pop_ready", var_6f88a6bfefadea5e);
}

function function_a475b7172c6d06e4(sparams, var_89a4a63b9dd69b36) {
  if(!damagefeedback::isusingstackablehitmarker()) {
    return;
  }

  foreach(trap in var_89a4a63b9dd69b36.var_243a1acc47edb76) {
    if(!(isDefined(sparams.eattacker.activator) && isDefined(trap.attack_entity)) || trap.attack_entity != sparams.eattacker) {
      continue;
    }

    sparams.eattacker.activator damagefeedback::updatedamagefeedback("standard", sparams.idamage >= self.health, sparams.biscritical, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, 2);
  }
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
  devgui::function_9082edeb5db93280("<dev string:x2d4>");
  devgui::function_cd4e263c1f3018ae("<dev string:x2dd>", "<dev string:x2f7>", &function_db67b1af1206a2cd, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x311>", "<dev string:x32b>", &function_db67b1af1206a2cd, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x345>", "<dev string:x35f>", &function_db67b1af1206a2cd, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x379>", "<dev string:x394>", &function_db67b1af1206a2cd, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x3af>", "<dev string:x3ca>", &function_db67b1af1206a2cd, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x3e5>", "<dev string:x400>", &function_db67b1af1206a2cd, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x41b>", "<dev string:x436>", &function_db67b1af1206a2cd, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x451>", "<dev string:x46c>", &function_db67b1af1206a2cd, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x487>", "<dev string:x496>", &function_7d16ce3f30f4d998);
  devgui::function_cd4e263c1f3018ae("<dev string:x4a5>", "<dev string:x4bf>", &function_17c692f2e20a4ca1);
  devgui::function_cd4e263c1f3018ae("<dev string:x4d3>", "<dev string:x4ec>", &function_17c692f2e20a4ca1);
  devgui::function_77df7fe7dd273e10();
}

function function_17c692f2e20a4ca1(params) {
  var_94d1ab5da995e573 = params[0] == "<dev string:x500>";
  function_ba78c6a9a2d712f5(var_94d1ab5da995e573);
}

function function_db67b1af1206a2cd(params) {
  setDvar(@ "hash_cfcdb945d0507870", 1);
  level.var_d6ac96657b3d40e7 = int(params[0]);
}

function function_7d16ce3f30f4d998(params) {
  foreach(trap in level.var_f301c0b95ea728e2) {
    if(trap.interact.state == "<dev string:x98>") {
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