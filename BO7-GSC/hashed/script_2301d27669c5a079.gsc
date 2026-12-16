/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2301d27669c5a079.gsc
**********************************************/

#using script_11083f13727030d8;
#using script_16ea1b94f0f381b3;
#using script_1e4284c6f878216d;
#using script_1ef7929fc3abf81c;
#using script_3a9d7a7cfee99885;
#using script_3c8ea7f78632414c;
#using script_4f9ce8d249a99f4a;
#using script_aa3bac81ad4fc8e;
#using scripts\common\callbacks;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\gamescore;
#using scripts\mp\rank;
#using scripts\mp\supers;

#namespace points;

function init() {
  utility::registersharedfunc(#"points", #"get_points", &function_8f0a9502ff7321a);
  utility::registersharedfunc(#"points", #"set_points", &function_40dc4b206b63ac2e);
  utility::registersharedfunc(#"points", #"take_points", &function_b660af7031bca4bd);
  utility::registersharedfunc(#"points", #"add_points", &function_95df551cd7179ba3);
  utility::registersharedfunc(#"medal", #"register_on_kill_medal_callback", &function_429c11ff072b7608);
  utility::registersharedfunc(#"medal", #"track_rapid_kill", &function_87a12dac23c58910);
  utility::registersharedfunc(#"medal", #"track_scorestreak_kill", &function_b1c028fc147828d1);
  utility::registersharedfunc(#"zombie", #"hash_c13524148c4a848b", &function_d5196f9e5996c82e);
  utility::registersharedfunc(#"player", #"doscoreevent", &zm_do_score_event);
  val::register("zm_points_scalar", 1, 1, "$self", &function_1390a3cc1d6223b, "$value");
  level.modifyunifiedpointscallback = &function_e0d2f2898ab66140;
  level.var_a3797ac7329f1d8d = &function_b4a37a41147ddca8;
  callback::add(#"player_connect", &on_player_connect);
  callback::add("on_round_end", &on_round_end);
  level.var_951445557a9211da = &function_ec295b0954b06e3;
  level callback::add(#"killstreak_finish_use", &function_63008f832dff2e72);
  level callback::add(#"killstreak_trigger_failed", &function_63008f832dff2e72);
  level callback::add(#"player_damaged", &on_player_damaged);
  level.var_91b219f8cc0ef1cc = throttle::throttle_initialize("zm_do_score_event", 2);
}

function private function_ec295b0954b06e3(var_953298f2bec03988) {
  if(player::isinlaststand(self)) {
    var_953298f2bec03988 = 1;
  }

  return var_953298f2bec03988;
}

function on_player_damaged(params) {
  if(isPlayer(params.victim)) {
    if(!isDefined(params.victim.var_26eefbe9f275b844)) {
      params.victim.var_26eefbe9f275b844 = 0;
    }

    params.victim.var_26eefbe9f275b844 = 0;

    if(isai(params.eattacker) && isalive(params.eattacker) && (params.eattacker.aicategory == "elite" || params.eattacker.aicategory == "hvt")) {
      params.eattacker.var_19376e76ef695878 = 1;
    }
  }
}

function on_player_connect(params) {
  callback::add("currency_add", &function_95091275685ffd3f);
  callback::add("currency_set", &function_99180276269bc16c);
  var_d78b30af2dfb0c8b = currency::function_ad84292aa04c4412(#"essence") ?? 500;

  var_d78b30af2dfb0c8b = getdvarint(@ "hash_fa72e80a5f2b2405", var_d78b30af2dfb0c8b);

  function_cb494c8841cbc533(var_d78b30af2dfb0c8b);
  cash::function_eb5a5549b0c6ecde(var_d78b30af2dfb0c8b);
  thread function_e8adbe513b8e8019();
}

function private function_63008f832dff2e72(params) {
  streakinfo = params.streakinfo;
  owner = streakinfo.owner;

  if(isDefined(owner)) {
    owner.var_4650ee788fee9334 = 0;
  }
}

function private on_round_end(params) {
  foreach(player in level.players) {
    player.var_e49672a0a37fdfa0 = 0;
  }
}

function function_e8adbe513b8e8019() {
  self endon(#"disconnect");
  self.var_30f392ef3b86faf0 = 0;
  self notifyonplayercommand("trigger_held", "+attack");

  while(true) {
    utility::waittill_any("trigger_held", "weapon_change", "reload_start");
    self.var_30f392ef3b86faf0++;
  }
}

function function_1ed7743cfc45bc90(eventstring, sweapon) {
  if(!isPlayer(self)) {
    return;
  }

  if(self.var_4b1dab79c77526cc) {
    return -1;
  }

  if(!isxhash(eventstring)) {
    eventstring = getxhash(eventstring);
  }

  xp = rank::getscoreinfoxp(eventstring);

  if(isDefined(xp) && xp != 0) {
    if(!isDefined(self.var_8379371012c369d9)) {
      self.var_8379371012c369d9 = 0;
    }

    var_bd6e26335200f91b = self.var_8379371012c369d9 / level.var_caeb00173dfb20f1.var_f01b6bea089e4b4b[level.players.size - 1];
    var_f5c9d1729859a3bd = 1;

    if(var_bd6e26335200f91b > 1) {
      if(var_bd6e26335200f91b < 1.25) {
        var_f5c9d1729859a3bd *= 0.5;
      } else if(var_bd6e26335200f91b < 1.5) {
        var_f5c9d1729859a3bd *= 0.25;
      } else {
        var_f5c9d1729859a3bd *= 0.1;
      }
    }

    xp *= level.var_caeb00173dfb20f1.scoreevent[level.players.size - 1];
    xp *= var_f5c9d1729859a3bd;
  }

  return xp;
}

function function_e0d2f2898ab66140(points, event, player, objweapon, eventinfo) {
  points += bgb::function_ed911cdbb38c6719(points, event);
  var_43d6ab181b1b91e1 = player function_15cce31ab56e45a4();

  if(!function_c17177fbb8dddf80(event)) {
    points *= var_43d6ab181b1b91e1;
  }

  if(utility::issharedfuncdefined(#"zombie", #"hash_f2c6034e2393f380")) {
    points = player utility::callsharedfunc(#"zombie", #"hash_f2c6034e2393f380", eventinfo, points);
  }

  if(player::isinlaststand(player)) {
    points = 0;
  }

  return int(points);
}

function zm_do_score_event(event, objweapon, pointsoverride, xpoverride, victim, var_ae2a12845c1ef7c1, dontwait, cankillchain, streakinfo, var_dd3dc966adfb966, eventinfo) {
  if(level.var_f54e14d0ca3af7ed) {
    return;
  }

  if(level.var_2d7cc4a226f6883f) {
    if(!eventinfo.var_46993e9f6a989d94) {
      return;
    }
  }

  var_cfa475c861d98850 = utility::callsharedfunc(#"zombie", #"hash_54d8f73c6da037e3", event);

  if((isPlayer(self) && self.var_cc1677771f64fd22 || isDefined(victim) && victim.var_698cf8d8d4a8cbb9) && var_cfa475c861d98850) {
    return;
  }

  if(!eventinfo.var_8bcb4a2be0e18c36 && !eventinfo.var_9d1684eeabdc4400) {
    if(eventinfo.smeansofdeath == "MOD_MELEE" && isPlayer(self) && utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_m_mod", #"m_mod_closing_argument")) {
      var_b96e04e016fc7f89 = rank::getscoreinfovalue(event) ?? 0;
      bonuspoints = level.zombie_augments[#"m_mod_closing_argument"].var_b27cab6c58e80e1e;

      if(var_b96e04e016fc7f89) {
        pointsoverride = var_b96e04e016fc7f89 + bonuspoints;
      } else if(pointsoverride) {
        pointsoverride += bonuspoints;
      }
    }

    if(eventinfo.biscritical && (eventinfo.aicategory == "special" || eventinfo.aicategory == "elite") && isPlayer(self) && utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_deadshot", #"hash_a78ae5e781262788")) {
      var_b96e04e016fc7f89 = rank::getscoreinfovalue(event) ?? 0;
      pointsoverride = var_b96e04e016fc7f89 * 2;
    }
  }

  thread function_cff4d5902542b639(event, objweapon, pointsoverride, xpoverride, victim, var_ae2a12845c1ef7c1, dontwait, cankillchain, streakinfo, var_dd3dc966adfb966, eventinfo);
}

function private function_cff4d5902542b639(event, objweapon, pointsoverride, xpoverride, victim, var_ae2a12845c1ef7c1, dontwait, cankillchain, streakinfo, var_dd3dc966adfb966, eventinfo) {
  throttle::throttle_wait_in_queue(level.var_91b219f8cc0ef1cc, self);

  if(!isPlayer(self)) {
    return;
  }

  if(getdvarint(@ "hash_827c38f8b953c541", 0) == 1) {
    xpoverride = function_1ed7743cfc45bc90(event, objweapon);
  }

  if(eventinfo) {
    if(!objweapon || objweapon.basenamehash == % "none") {
      eventinfo.var_ef32324b503188b8 = 1;
    }
  }

  if(!rank::getscoreinfoxp(event)) {
    xpoverride = -1;
  }

  doscoreevent(event, objweapon, pointsoverride, xpoverride, victim, var_ae2a12845c1ef7c1, dontwait, cankillchain, streakinfo, var_dd3dc966adfb966, eventinfo);

  if(player::isinlaststand(self)) {
    return;
  }

  var_d0f404e9d508eca2 = self.currency[#"essence"];
  var_1a4fb98d936f6e17 = function_8f0a9502ff7321a();
  var_733f6d51657bd10b = var_1a4fb98d936f6e17 - var_d0f404e9d508eca2;

  if(var_733f6d51657bd10b > 0) {
    if(!isDefined(self.var_261e247f6094462)) {
      self.var_261e247f6094462 = 0;
    }

    self.var_261e247f6094462 += var_733f6d51657bd10b;
    params = spawnStruct();
    params.points = var_733f6d51657bd10b;
    params.eventinfo = eventinfo;
    callback::callback("on_essence_gained", params);
  }

  function_cb494c8841cbc533(var_733f6d51657bd10b);
  self.currency[#"essence"] = var_1a4fb98d936f6e17;
  self setclientomnvar("zm_essence", function_8f0a9502ff7321a());

  if(utility::issharedfuncdefined(#"points", #"hash_f8ef1411750d5b3c")) {
    utility::callsharedfunc(#"points", #"hash_f8ef1411750d5b3c", event, pointsoverride, objweapon, eventinfo, 1, 1);
  }
}

function function_dba92d8d0d986e4d(eventstring, points, victim) {
  if(!isPlayer(self)) {
    return;
  }

  if(player::isinlaststand(self)) {
    return;
  }

  if(utility::issharedfuncdefined(#"points", #"hash_9098c241c7e960f")) {
    utility::callsharedfunc(#"points", #"hash_9098c241c7e960f", self, points, eventstring, undefined);
    return;
  }

  if(isDefined(points)) {
    points += bgb::function_ed911cdbb38c6719(points, eventstring);
  }

  zm_do_score_event(eventstring, undefined, points, undefined, victim, undefined, undefined, undefined, undefined, 1);
}

function function_b660af7031bca4bd(points) {
  if(!isPlayer(self)) {
    return;
  }

  currentpoints = gamescore::getplayerscore(self);

  if(!isDefined(currentpoints)) {
    currentpoints = int(0);
  }

  if(!isDefined(points)) {
    points = int(0);
  }

  points = currentpoints - points;

  if(points < 0) {
    points = 0;
  }

  gamescore::setplayerscore(self, points);
  self.currency[#"essence"] = function_8f0a9502ff7321a();
  self setclientomnvar("zm_essence", function_8f0a9502ff7321a());
}

function function_8f0a9502ff7321a() {
  if(!isPlayer(self)) {
    return;
  }

  currentpoints = gamescore::getplayerscore(self);
  cash::function_eb5a5549b0c6ecde(currentpoints);
  return currentpoints;
}

function function_95df551cd7179ba3(points = 0) {
  if(!isPlayer(self)) {
    return;
  }

  currentpoints = gamescore::getplayerscore(self);
  totalpoints = int(currentpoints + points);
  function_40dc4b206b63ac2e(totalpoints);

  if(!isDefined(self.var_261e247f6094462)) {
    self.var_261e247f6094462 = 0;
  }

  self.var_261e247f6094462 += points;
  function_cb494c8841cbc533(points);
  params = spawnStruct();
  params.points = points;
  callback::callback("on_essence_gained", params);
}

function function_40dc4b206b63ac2e(points) {
  if(!isPlayer(self)) {
    return;
  }

  gamescore::setplayerscore(self, points);
  self.currency[#"essence"] = function_8f0a9502ff7321a();
  self setclientomnvar("zm_essence", function_8f0a9502ff7321a());
}

function private function_1390a3cc1d6223b(var_8f05ca10ef7a203e) {
  scale = 1;
  valuestates = self.values["zm_points_scalar"];

  if(valuestates.size) {
    foreach(value in valuestates) {
      scale *= float(value);
    }
  }

  self.zombie_point_scalar = scale;
}

function function_39510422a7587608(value, id) {
  if(!isPlayer(self)) {
    assert(isPlayer(self), "<dev string:x24>");
    return;
  }

  if(!isDefined(id)) {
    id = "default";
  }

  if(value != 1) {
    val::set(id, "zm_points_scalar", value);
    return;
  }

  val::reset(id, "zm_points_scalar");
}

function function_15cce31ab56e45a4() {
  if(!isPlayer(self)) {
    assert(isPlayer(self), "<dev string:x51>");
    return 1;
  }

  if(isnumber(self.zombie_point_scalar)) {
    return self.zombie_point_scalar;
  }

  return 1;
}

function function_2b4273c6ce33f6eb() {
  if(!isPlayer(self)) {
    return;
  }

  level.modifyunifiedpointscallback = &function_e0d2f2898ab66140;
}

function function_429c11ff072b7608(identifier, callback_func) {
  if(!isDefined(level.var_46853bb7d9038d25[identifier])) {
    level.var_46853bb7d9038d25[identifier] = [];
  }

  level.var_46853bb7d9038d25[identifier][level.var_46853bb7d9038d25[identifier].size] = callback_func;
}

function function_b4a37a41147ddca8(victim, einflictor, smeansofdeath, sweapon) {
  if(isDefined(self.var_26eefbe9f275b844) && self.var_26eefbe9f275b844 != 0) {
    if(self.var_26eefbe9f275b844 == 200) {
      zm_do_score_event(#"medal_invincible");
    } else if(self.var_26eefbe9f275b844 == 100) {
      zm_do_score_event(#"medal_escapeartist");
    } else if(self.var_26eefbe9f275b844 == 75) {
      zm_do_score_event(#"medal_intangible");
    } else if(self.var_26eefbe9f275b844 == 50) {
      zm_do_score_event(#"medal_elusive");
    } else if(self.var_26eefbe9f275b844 == 30) {
      zm_do_score_event(#"medal_nimble");
    } else if(self.var_26eefbe9f275b844 == 15) {
      zm_do_score_event(#"medal_jackrabbit");
    }
  }

  if(isDefined(self.rapidkill_data)) {
    if(isDefined(self.rapidkill_data["general"]) && self.rapidkill_data["general"].rapidkill_count == 10 && (!self isvehicleactive() || self isinvehicleleanout())) {
      if(utility::issharedfuncdefined(#"sound", #"hash_4892dcefc1105c7c", 0)) {
        utility::callsharedfunc(#"sound", #"hash_4892dcefc1105c7c", self, #"bc_scoreevent_zm_multikill");
      }
    }

    if(function_928d3592c6e32060(victim, "MOD_MELEE") && victim.var_2b5f97163a596a41["MOD_MELEE"] && isDefined(self.rapidkill_data["MOD_MELEE"]) && self.rapidkill_data["MOD_MELEE"].rapidkill_count != 0) {
      if(self.rapidkill_data["MOD_MELEE"].rapidkill_count % 15 == 0) {
        zm_do_score_event(#"hash_934604e5ebee53a5");
      } else if(self.rapidkill_data["MOD_MELEE"].rapidkill_count % 10 == 0) {
        zm_do_score_event(#"hash_9345ffe5ebee4b26");
      } else if(self.rapidkill_data["MOD_MELEE"].rapidkill_count % 5 == 0) {
        zm_do_score_event(#"hash_d586c80f3dbf32a6");
      }
    }

    if(function_928d3592c6e32060(victim, "primary") && isDefined(self.rapidkill_data["primary"]) && self.rapidkill_data["primary"].rapidkill_count != 0) {
      if(self.rapidkill_data["primary"].rapidkill_count % 30 == 0) {
        zm_do_score_event(#"medal_rapidkill_30");
      } else if(self.rapidkill_data["primary"].rapidkill_count % 25 == 0) {
        zm_do_score_event(#"medal_rapidkill_25");
      } else if(self.rapidkill_data["primary"].rapidkill_count % 20 == 0) {
        zm_do_score_event(#"medal_rapidkill_20");
      } else if(self.rapidkill_data["primary"].rapidkill_count % 15 == 0) {
        zm_do_score_event(#"medal_rapidkill_15");
      } else if(self.rapidkill_data["primary"].rapidkill_count % 10 == 0) {
        zm_do_score_event(#"medal_rapidkill_10");
      } else if(self.rapidkill_data["primary"].rapidkill_count % 5 == 0) {
        zm_do_score_event(#"medal_rapidkill_5");

        if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
          utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_rapidkill_5");
        }
      }
    }

    if(function_928d3592c6e32060(victim, "vehicle_crush_or_kill") && isDefined(self.rapidkill_data["vehicle_crush_or_kill"]) && self.rapidkill_data["vehicle_crush_or_kill"].rapidkill_count != 0) {
      if(self.rapidkill_data["vehicle_crush_or_kill"].rapidkill_count % 20 == 0) {
        zm_do_score_event(#"hash_2ff2bec46b4deb91");
      } else if(self.rapidkill_data["vehicle_crush_or_kill"].rapidkill_count % 15 == 0) {
        zm_do_score_event(#"medal_rapidkill_vehicle_15");
      } else if(self.rapidkill_data["vehicle_crush_or_kill"].rapidkill_count % 10 == 0) {
        zm_do_score_event(#"hash_2ff644c46b51051a");
      }
    }

    if(function_928d3592c6e32060(victim, "single_explosive_kill") && isDefined(self.rapidkill_data["single_explosive_kill"]) && self.rapidkill_data["single_explosive_kill"].rapidkill_count != 0) {
      if(self.rapidkill_data["single_explosive_kill"].rapidkill_count % 20 == 0) {
        zm_do_score_event(#"hash_54f28fa9ddf9b769");
      } else if(self.rapidkill_data["single_explosive_kill"].rapidkill_count % 15 == 0) {
        zm_do_score_event(#"hash_54f592a9ddfbf259");
      } else if(self.rapidkill_data["single_explosive_kill"].rapidkill_count % 10 == 0) {
        zm_do_score_event(#"hash_54f595a9ddfbf772");
      }
    }

    if(function_928d3592c6e32060(victim, "killstreak_kill") && isDefined(self.rapidkill_data["killstreak_kill"]) && self.rapidkill_data["killstreak_kill"].rapidkill_count != 0) {
      if(self.rapidkill_data["killstreak_kill"].rapidkill_count % 20 == 0) {
        zm_do_score_event(#"hash_6ded9a614605c2b0");
      } else if(self.rapidkill_data["killstreak_kill"].rapidkill_count % 15 == 0) {
        zm_do_score_event(#"hash_6df7af61460e3ae4");
      } else if(self.rapidkill_data["killstreak_kill"].rapidkill_count % 10 == 0) {
        zm_do_score_event(#"hash_6df7ac61460e35cb");
      }
    }

    if(function_928d3592c6e32060(victim, "elemental_kill_fire") && isDefined(self.rapidkill_data["elemental_kill_fire"]) && self.rapidkill_data["elemental_kill_fire"].rapidkill_count != 0) {
      if(self.rapidkill_data["elemental_kill_fire"].rapidkill_count % 10 == 0) {
        zm_do_score_event(#"hash_1d16a90346898202");
      }
    }

    if(function_928d3592c6e32060(victim, "elemental_kill_cold") && isDefined(self.rapidkill_data["elemental_kill_cold"]) && self.rapidkill_data["elemental_kill_cold"].rapidkill_count != 0) {
      if(self.rapidkill_data["elemental_kill_cold"].rapidkill_count % 10 == 0) {
        zm_do_score_event(#"hash_a12b45eb4f1d0138");
      }
    }

    if(function_928d3592c6e32060(victim, "elemental_kill_electrical") && isDefined(self.rapidkill_data["elemental_kill_electrical"]) && self.rapidkill_data["elemental_kill_electrical"].rapidkill_count != 0) {
      if(self.rapidkill_data["elemental_kill_electrical"].rapidkill_count % 10 == 0) {
        zm_do_score_event(#"hash_deefad4fef3853c");
      }
    }

    if(function_928d3592c6e32060(victim, "elemental_kill_toxic") && isDefined(self.rapidkill_data["elemental_kill_toxic"]) && self.rapidkill_data["elemental_kill_toxic"].rapidkill_count != 0) {
      if(self.rapidkill_data["elemental_kill_toxic"].rapidkill_count % 10 == 0) {
        zm_do_score_event(#"hash_2d04f4b7c3b707");
      }
    }

    if(function_928d3592c6e32060(victim, "burn_kill") && isDefined(self.rapidkill_data["burn_kill"]) && self.rapidkill_data["burn_kill"].rapidkill_count == 5) {
      zm_do_score_event(#"medal_immolate");

      if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
        utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_immolate");
      }
    }

    if(function_928d3592c6e32060(victim, "freeze_kill") && isDefined(self.rapidkill_data["freeze_kill"]) && self.rapidkill_data["freeze_kill"].rapidkill_count == 5) {
      zm_do_score_event(#"medal_glaciate");

      if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
        utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_glaciate");
      }
    }

    if(function_928d3592c6e32060(victim, "electrocuted_kill") && isDefined(self.rapidkill_data["electrocuted_kill"]) && self.rapidkill_data["electrocuted_kill"].rapidkill_count == 5) {
      zm_do_score_event(#"medal_voltaic");

      if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
        utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_voltaic");
      }
    }

    if(function_928d3592c6e32060(victim, "multielement_kill") && isDefined(self.rapidkill_data["multielement_kill"]) && self.rapidkill_data["multielement_kill"].rapidkill_count == 5) {
      zm_do_score_event(#"medal_alchemist");

      if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
        utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_alchemist");
      }
    }

    if(function_928d3592c6e32060(victim, "decoy_grenade") && isDefined(self.rapidkill_data["decoy_grenade"]) && self.rapidkill_data["decoy_grenade"].rapidkill_count == 5) {
      zm_do_score_event(#"medal_fakeout");
    }

    if(function_928d3592c6e32060(victim, "combataxe") && isDefined(self.rapidkill_data["combataxe"]) && self.rapidkill_data["combataxe"].rapidkill_count == 3) {
      zm_do_score_event(#"medal_choppedup");
    }

    if(function_928d3592c6e32060(victim, "adrenaline_or_self_revive") && isDefined(self.rapidkill_data["adrenaline_or_self_revive"]) && self.rapidkill_data["adrenaline_or_self_revive"].rapidkill_count == 5) {
      zm_do_score_event(#"medal_adrenalinerush");
    }

    if(isDefined(self.rapidkill_data["critical"]) && self.rapidkill_data["critical"].rapidkill_count != 0) {
      if(isDefined(victim.last_dmg_struct) && victim.last_dmg_struct.biscritical) {
        if(isDefined(self.rapidkill_data["critical"]) && self.rapidkill_data["critical"].rapidkill_count % 20 == 0) {
          zm_do_score_event(#"medal_headhunter");
        } else if(isDefined(self.rapidkill_data["critical"]) && self.rapidkill_data["critical"].rapidkill_count % 5 == 0) {
          zm_do_score_event(#"medal_deadeye");
        }
      } else {
        if(isDefined(sweapon)) {
          callback::callback("on_rapid_kill_end", {
            #var_62a29b648adb460d: sweapon, #rapidkill_count: self.rapidkill_data["critical"].rapidkill_count, #var_21a2c50f743c2799: "critical", #player: self
          });
        }

        self.rapidkill_data["critical"].rapidkill_count = 0;
      }
    }

    if(function_928d3592c6e32060(victim, "MOD_UNKNOWN") && self.rapidkill_data["MOD_UNKNOWN"] && self.rapidkill_data["MOD_UNKNOWN"].weapon.var_1616e6fbba9a722d == % "mary_paris") {
      if(self.rapidkill_data["MOD_UNKNOWN"].rapidkill_count == 10) {
        zm_do_score_event(#"medal_rapidkill_mary_paris_10");
      }

      params = {
        #var_321aa5867f9b207a: 1, #stats: "kills", #inflictor: einflictor, #ref: "super_mary_paris", #field_upgrade: "mary_paris", #victim: victim, #player: self
      };
      callback::callback("on_field_upgrade_kill_track", params);
    }

    if(function_928d3592c6e32060(victim, "MOD_ELEMENTAL_DARK") && self.rapidkill_data["MOD_ELEMENTAL_DARK"] && self.rapidkill_data["MOD_ELEMENTAL_DARK"].weapon.var_1616e6fbba9a722d == % "mary_paris") {
      params = {
        #var_321aa5867f9b207a: 1, #stats: "kills", #inflictor: einflictor, #ref: "super_mary_paris", #field_upgrade: "mary_paris", #victim: victim, #player: self
      };
      callback::callback("on_field_upgrade_kill_track", params);
    }
  }

  if(sweapon.type == "bullet") {
    if(!isDefined(self.var_b1c4c1650be1aff5)) {
      self.var_b1c4c1650be1aff5 = 0;
    }

    if(self.var_b1c4c1650be1aff5 == 0) {
      thread function_3914e7e937b3fd9b();
    }

    self.var_b1c4c1650be1aff5++;

    if(self.var_b1c4c1650be1aff5 % 3 == 0) {
      zm_do_score_event(#"medal_excessiveforce");
    }
  }

  if(sweapon.type == "grenade" && function_b9dee86b9d62c42e(sweapon) && isDefined(einflictor.birthtime)) {
    if(!isDefined(self.grenade_kills)) {
      self.grenade_kills = [];
    }

    if(!isDefined(self.grenade_kills[einflictor.birthtime])) {
      self.grenade_kills[einflictor.birthtime] = 0;
    }

    victim.var_14d3b0ff6745363c = 1;

    if(self.grenade_kills[einflictor.birthtime] == 0) {
      thread function_90a02e964e5bdd73(einflictor.birthtime, einflictor.birthtime != 0 ? 15 : 0.1);
    }

    self.grenade_kills[einflictor.birthtime]++;

    if(self.grenade_kills[einflictor.birthtime] == 5) {
      zm_do_score_event(#"medal_popcorn");
    } else if(self.grenade_kills[einflictor.birthtime] == 10) {
      zm_do_score_event(#"medal_fulmination");

      if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
        utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_fulmination");
      }
    }
  }

  if(sweapon.type == "grenade" && function_a3e799c050518473(sweapon) && isDefined(einflictor.birthtime)) {
    if(!isDefined(self.grenade_kills)) {
      self.grenade_kills = [];
    }

    if(!isDefined(self.grenade_kills[einflictor.birthtime])) {
      self.grenade_kills[einflictor.birthtime] = 0;
    }

    victim.var_14d3b0ff6745363c = 1;

    if(self.grenade_kills[einflictor.birthtime] == 0) {
      thread function_90a02e964e5bdd73(einflictor.birthtime, einflictor.birthtime != 0 ? 15 : 0.1);
    }

    self.grenade_kills[einflictor.birthtime]++;

    if(self.grenade_kills[einflictor.birthtime] == 5) {
      zm_do_score_event(#"medal_crispy");
    }
  }

  if(isDefined(victim.var_1c715bf5ac0aa638) && victim namespace_f4f7019540228268::function_715dc69554c2d9ed(self, function_2f5082d7ee39b1dc("equip_concussion"))) {
    killstruct = function_a2de091492bdc588(victim.var_1c715bf5ac0aa638);
    victim.var_61902caaf7e51ea = 1;

    if(killstruct.kills == 5) {
      zm_do_score_event(#"medal_finished");
    }
  }

  if((victim.aicategory == "elite" || victim.aicategory == "hvt") && !victim.var_19376e76ef695878) {
    zm_do_score_event(#"medal_untouchable");
  }

  if(!(sweapon.type == "grenade") && isexplosivedamagemod(smeansofdeath)) {
    if(!isDefined(self.var_a4706024e14471d4)) {
      self.var_a4706024e14471d4 = 0;
    }

    if(self.var_a4706024e14471d4 == 0) {
      thread function_50b64498ccdb39df();
    }

    self.var_a4706024e14471d4++;

    if(self.var_a4706024e14471d4 % 10 == 0) {
      zm_do_score_event(#"medal_bigbang");
    }
  }

  if(victim.aicategory == "special" && (smeansofdeath == "MOD_RIFLE_BULLET" || smeansofdeath == "MOD_PISTOL_BULLET" || smeansofdeath == "MOD_EXPLOSIVE_BULLET" || smeansofdeath == "MOD_PROJECTILE")) {
    if(!isDefined(self.var_98c6ca439a88e6e6)) {
      self.var_98c6ca439a88e6e6 = 0;
    }

    if(self.var_98c6ca439a88e6e6 == 0) {
      thread function_222a50b1363f46b9();
    }

    self.var_98c6ca439a88e6e6++;

    if(self.var_98c6ca439a88e6e6 % 2 == 0) {
      zm_do_score_event(#"medal_biggame");
    }
  }

  if(isDefined(victim.var_e7352aa874d3a581) && victim.var_e7352aa874d3a581.owner === self) {
    if(!isDefined(self.grenade_kills)) {
      self.grenade_kills = [];
    }

    if(!isDefined(self.grenade_kills[einflictor.birthtime])) {
      self.grenade_kills[einflictor.birthtime] = 0;
    }

    victim.var_61902caaf7e51ea = 1;

    if(self.grenade_kills[einflictor.birthtime] == 0) {
      thread function_90a02e964e5bdd73(einflictor.birthtime, 5);
    }

    self.grenade_kills[einflictor.birthtime]++;

    if(self.grenade_kills[einflictor.birthtime] == 5) {
      zm_do_score_event(#"medal_wattchout");
    }
  }

  if(isDefined(self.var_83ab1a8d0c5b82cf)) {
    if(!isDefined(self.var_627b8caa0d7d2801)) {
      self.var_627b8caa0d7d2801 = 0;
    }

    self.var_627b8caa0d7d2801++;

    if(self.var_627b8caa0d7d2801 == 5) {
      zm_do_score_event(#"medal_smokedout");
    }
  }

  if(supers_mp::function_f863d9ef10bf403f()) {
    if(!isDefined(self.var_e664d7be9393c8ee)) {
      self.var_e664d7be9393c8ee = 0;
    }

    if(self.var_e664d7be9393c8ee == 0) {
      thread function_c26f4feeb49ec5ec();
    }

    self.var_e664d7be9393c8ee++;

    if(self.var_e664d7be9393c8ee == 20) {
      zm_do_score_event(#"medal_fullycharged");

      if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
        utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_fullycharged");
      }
    }
  }

  if(isDefined(level.var_46853bb7d9038d25[victim.animsetname])) {
    foreach(callback in level.var_46853bb7d9038d25[victim.animsetname]) {
      self[[callback]](victim, einflictor, smeansofdeath, sweapon);
    }
  }

  if(isDefined(level.var_46853bb7d9038d25[sweapon.basename])) {
    foreach(callback in level.var_46853bb7d9038d25[sweapon.basename]) {
      self[[callback]](victim, einflictor, smeansofdeath, sweapon);
    }
  }

  if(isDefined(level.var_46853bb7d9038d25[sweapon.basenamehash])) {
    foreach(callback in level.var_46853bb7d9038d25[sweapon.basenamehash]) {
      self[[callback]](victim, einflictor, smeansofdeath, sweapon);
    }
  }

  level callback::callback(#"on_ai_killed_medal", {
    #sweapon: sweapon, #smeansofdeath: smeansofdeath, #victim: victim, #attacker: self
  });

  if(victim.var_61902caaf7e51ea) {
    function_87a12dac23c58910("tatical_kill");

    if(isDefined(self.rapidkill_data["tatical_kill"]) && self.rapidkill_data["tatical_kill"].rapidkill_count == 10) {
      zm_do_score_event(#"medal_symphonicdeath");

      if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
        utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_symphonicdeath");
      }
    }
  }

  if(victim.var_14d3b0ff6745363c) {
    function_87a12dac23c58910("lethal_or_super_kill");

    if(isDefined(self.rapidkill_data["lethal_or_super_kill"]) && self.rapidkill_data["lethal_or_super_kill"].rapidkill_count == 20) {
      zm_do_score_event(#"medal_bombingrun");

      if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
        utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_bombingrun");
      }
    }
  }
}

function private function_50b64498ccdb39df() {
  wait 0.05;

  if(isPlayer(self)) {
    self.var_a4706024e14471d4 = 0;
  }
}

function private function_222a50b1363f46b9() {
  wait 0.05;

  if(isPlayer(self)) {
    self.var_98c6ca439a88e6e6 = 0;
  }
}

function private function_3914e7e937b3fd9b() {
  wait 0.05;

  if(isPlayer(self)) {
    self.var_b1c4c1650be1aff5 = 0;
  }
}

function private function_90a02e964e5bdd73(var_9577343e6ed74769, waittime) {
  wait waittime;

  if(isDefined(self)) {
    self.grenade_kills[var_9577343e6ed74769] = undefined;
  }
}

function private function_b1c028fc147828d1(var_530e5d7962ae22cb, victim) {
  if(!isDefined(self.var_e49672a0a37fdfa0)) {
    self.var_e49672a0a37fdfa0 = 0;
  }

  self.var_e49672a0a37fdfa0++;

  if(self.var_e49672a0a37fdfa0 == 50) {
    zm_do_score_event(#"medal_fireaway");

    if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
      utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_fireaway");
    }
  }

  if(isDefined(self.rapidkill_data)) {
    if(isDefined(self.rapidkill_data[var_530e5d7962ae22cb]) && self.rapidkill_data[var_530e5d7962ae22cb].rapidkill_count === 30) {
      zm_do_score_event(#"medal_obliterator");

      if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
        utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_obliterator");
      }
    }
  }

  if(victim.aicategory == "elite" || victim.aicategory == "hvt") {
    if(!isDefined(self.var_4650ee788fee9334)) {
      self.var_4650ee788fee9334 = 0;
    }

    self.var_4650ee788fee9334++;

    if(self.var_4650ee788fee9334 == 2) {
      zm_do_score_event(#"medal_scorchedearth");

      if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
        utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_scorchedearth");
      }
    }
  }
}

function function_2f5082d7ee39b1dc(equip_ref) {
  if(!isDefined(level.var_fb5c3ce05700d57f)) {
    level.var_fb5c3ce05700d57f = [];
  }

  if(!isDefined(level.var_fb5c3ce05700d57f[equip_ref])) {
    if(isDefined(level.equipment.table[equip_ref].weaponname)) {
      level.var_fb5c3ce05700d57f[equip_ref] = level.equipment.table[equip_ref].weaponname;
    }
  }

  return level.var_fb5c3ce05700d57f[equip_ref];
}

function private function_b9dee86b9d62c42e(sweapon) {
  return sweapon.basename === function_2f5082d7ee39b1dc("equip_frag") || sweapon.basename === function_2f5082d7ee39b1dc("equip_ied") || sweapon.basename === function_2f5082d7ee39b1dc("equip_impact_grenade") || sweapon.basename === function_2f5082d7ee39b1dc("equip_semtex") || sweapon.basename === function_2f5082d7ee39b1dc("equip_c4");
}

function private function_a3e799c050518473(sweapon) {
  return sweapon.basename === function_2f5082d7ee39b1dc("equip_molotov") || sweapon.basename === function_2f5082d7ee39b1dc("equip_thermobaric_grenade");
}

function private function_a2de091492bdc588(vpoint) {
  if(!isDefined(self.var_189e4af2b5e04821)) {
    self.var_189e4af2b5e04821 = [];
  }

  foreach(var_f5cd18e6570d0b26 in self.var_189e4af2b5e04821) {
    if(var_f5cd18e6570d0b26.vpoint == vpoint) {
      var_f5cd18e6570d0b26.kills++;
      return var_f5cd18e6570d0b26;
    }
  }

  var_f5cd18e6570d0b26 = {
    #kills: 1, #vpoint: vpoint
  };
  thread function_8a5e45dd6d046844(vpoint);
  self.var_189e4af2b5e04821[self.var_189e4af2b5e04821.size] = var_f5cd18e6570d0b26;
  return var_f5cd18e6570d0b26;
}

function private function_8a5e45dd6d046844(vpoint) {
  self endon(#"disconnect");
  wait 5;

  if(isDefined(self.var_189e4af2b5e04821.size)) {
    for(i = 0; i < self.var_189e4af2b5e04821.size; i++) {
      if(self.var_189e4af2b5e04821[i].vpoint == vpoint) {
        self.var_189e4af2b5e04821[i] = undefined;

        if(isint(i)) {
          function_cdc669dbc8ea2101(self.var_189e4af2b5e04821);
        }

        return;
      }
    }
  }
}

function private function_c26f4feeb49ec5ec() {
  self endon(#"death_or_disconnect");
  self waittill(#"super_use_finished_lb");
  self.var_e664d7be9393c8ee = 0;
}

function function_e636c39be3e6160a(var_21a2c50f743c2799) {
  self notify(var_21a2c50f743c2799 + "recent_zombie_rapid_kill");
  self endon(var_21a2c50f743c2799 + "recent_zombie_rapid_kill");
  self endon(#"disconnect");
  level endon(#"game_ended");
  wait 2;
  callback::callback("on_rapid_kill_end", {
    #var_62a29b648adb460d: self.rapidkill_data[var_21a2c50f743c2799].weapon, #rapidkill_count: self.rapidkill_data[var_21a2c50f743c2799].rapidkill_count, #var_21a2c50f743c2799: var_21a2c50f743c2799, #player: self
  });

  if(isDefined(self.rapidkill_data[var_21a2c50f743c2799])) {
    self.rapidkill_data[var_21a2c50f743c2799].rapidkill_count = 0;
    self.rapidkill_data[var_21a2c50f743c2799].weapon = undefined;
  }
}

function function_87a12dac23c58910(var_21a2c50f743c2799, sweapon, victim) {
  if(!isDefined(self.rapidkill_data[var_21a2c50f743c2799])) {
    self.rapidkill_data[var_21a2c50f743c2799] = spawnStruct();
  }

  if(!isDefined(self.rapidkill_data[var_21a2c50f743c2799].rapidkill_count)) {
    self.rapidkill_data[var_21a2c50f743c2799].rapidkill_count = 0;
  }

  if(isDefined(sweapon)) {
    if(!isDefined(self.rapidkill_data[var_21a2c50f743c2799].weapon)) {
      self.rapidkill_data[var_21a2c50f743c2799].weapon = sweapon;
    } else if(self.rapidkill_data[var_21a2c50f743c2799].weapon != sweapon) {
      self.rapidkill_data[var_21a2c50f743c2799].rapidkill_count = 0;
      return;
    }
  }

  if(victim) {
    victim.var_2b5f97163a596a41[var_21a2c50f743c2799] = 1;
  }

  self.rapidkill_data[var_21a2c50f743c2799].rapidkill_count++;
  callback::callback("on_rapid_kill_counted", {
    #weapon: sweapon, #rapidkill_count: self.rapidkill_data[var_21a2c50f743c2799].rapidkill_count, #var_21a2c50f743c2799: var_21a2c50f743c2799, #player: self
  });
  thread function_e636c39be3e6160a(var_21a2c50f743c2799);
}

function function_928d3592c6e32060(victim, var_21a2c50f743c2799) {
  return istrue(victim.var_2b5f97163a596a41[var_21a2c50f743c2799]);
}

function function_84b164d87263af(sweapon) {
  return isDefined(sweapon) && isDefined(sweapon.basename) && (issubstr(sweapon.basename, "cluster_spike") || issubstr(sweapon.basename, "toma_proj") || issubstr(sweapon.basename, "artillery_mp"));
}

function function_c743e3e3e524fc08(sweapon) {
  var_24b1dba23ae30495 = [%"energy_mine", %"tesla_storm", %"frost_blast"];

  if(isDefined(sweapon)) {
    foreach(field_upgrade in var_24b1dba23ae30495) {
      if(isDefined(level.weaponmetadata[field_upgrade]) && level.weaponmetadata[field_upgrade].weaponobj == sweapon) {
        return true;
      }
    }
  }

  return false;
}

function function_d5196f9e5996c82e(objweapon, eattacker, smeansofdeath) {
  element = "none";
  var_5a2a4c223665c4a5 = objweapon.var_1616e6fbba9a722d;

  if(isPlayer(eattacker) && level.var_63141d9a04f77f16 && eattacker namespace_9d8e359c3b1041e5::function_f3b72bf1c0b8c737(objweapon)) {
    ammomod_name = eattacker namespace_9d8e359c3b1041e5::function_30cd19b8533d27d2(objweapon);

    if(isDefined(level.ammo_mods[ammomod_name].element)) {
      element = level.ammo_mods[ammomod_name].element;
    }
  } else {
    weaponbundle = undefined;

    if(isDefined(level.weaponmetadata)) {
      weaponbundle = level.weaponmetadata[var_5a2a4c223665c4a5];
    }

    if(isDefined(weaponbundle.elementdamagetype)) {
      element = weaponbundle.elementdamagetype;
    }
  }

  if(isDefined(smeansofdeath)) {
    if(smeansofdeath == "MOD_FIRE" || smeansofdeath == "MOD_ELEMENTAL_FIRE") {
      element = "fire";
    }

    if(smeansofdeath == "MOD_ELEMENTAL_ELEC") {
      element = "electrical";
    }

    if(smeansofdeath == "MOD_ELEMENTAL_COLD") {
      element = "cold";
    }

    if(smeansofdeath == "MOD_ELEMENTAL_TOXIC") {
      element = "toxic";
    }

    if(smeansofdeath == "MOD_ELEMENTAL_DARK") {
      element = "dark";
    }

    if(smeansofdeath == "MOD_ELEMENTAL_LIGHT") {
      element = "light";
    }
  }

  return element;
}

function function_95091275685ffd3f(sparams) {
  if(isDefined(sparams.amount) && isDefined(sparams.currencytype)) {
    if(sparams.currencytype == #"essence") {
      function_cb494c8841cbc533(sparams.amount);
      return;
    }

    if(sparams.currencytype == #"salvage") {
      stats::setextrascore4(int(self.currency[#"salvage"] / 10));
      return;
    }

    stats::function_fe615555f60e88b9(int(self.currency[#"rare_salvage"] / 10));
  }
}

function function_99180276269bc16c(sparams) {
  if(sparams.originalamount < sparams.amount && sparams.currencytype == #"essence") {
    var_a56396fb3ad926b6 = sparams.amount - sparams.originalamount;
    function_cb494c8841cbc533(var_a56396fb3ad926b6);
  }

  if(isDefined(sparams.originalamount) && isDefined(sparams.amount) && isDefined(sparams.currencytype)) {
    if(sparams.currencytype == #"salvage") {
      stats::setextrascore4(int(self.currency[#"salvage"] / 10));
      return;
    }

    if(sparams.currencytype == #"rare_salvage") {
      stats::function_fe615555f60e88b9(int(self.currency[#"rare_salvage"] / 10));
    }
  }
}

function function_cb494c8841cbc533(increment) {
  if(level.var_6895525f56448bd5) {
    return;
  }

  if(!isDefined(self.total_score_earned)) {
    self.total_score_earned = 0;
  }

  self.total_score_earned += increment;
  stats::setextrascore0(self.total_score_earned & 65535);
  stats::setextrascore1(self.total_score_earned >> 16);
}

function private function_c17177fbb8dddf80(event) {
  if(isDefined(level.var_42c8bc93899add1b) && isDefined(event) && arraycontains(level.var_42c8bc93899add1b, event)) {
    return true;
  }

  return false;
}

function function_e2608820bbea3a5c(event) {
  if(!isDefined(level.var_42c8bc93899add1b)) {
    level.var_42c8bc93899add1b = [];
  }

  level.var_42c8bc93899add1b[level.var_42c8bc93899add1b.size] = event;
}