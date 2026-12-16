/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_66878054d141dbc0.gsc
**********************************************/

#using script_7b1e082b2533e255;
#using scripts\common\utility;
#using scripts\mp\emp_debuff;

#namespace namespace_a350a26c6d662a6a;

function autoexec init() {
  utility::registersharedfunc(#"hash_ee55a1b530df94ee", #"hash_da32d345fbc532ff", &function_9ac30cec520d32b6);

  if(!isDefined(level.var_e6bddd712411f4d4)) {
    level.var_e6bddd712411f4d4 = [];
  }

  assert(!level.var_e6bddd712411f4d4["<dev string:x24>"], "<dev string:x2a>");
  level.var_e6bddd712411f4d4["light"] = {
    #var_8def05725437e887: "cradle_influence_vfx_light", #var_fc96227a0770f8b: % "sat_mp_sat_lm_avalon_ob_cradle_md_01", #var_411a1ab78390e510: "light"};
  assert(!level.var_e6bddd712411f4d4["<dev string:x63>"], "<dev string:x6a>");
  level.var_e6bddd712411f4d4["medium"] = {
    #var_8def05725437e887: "cradle_influence_vfx_medium", #var_fc96227a0770f8b: % "sat_mp_sat_lm_avalon_ob_cradle_md_02", #var_411a1ab78390e510: "medium"};
  assert(!level.var_e6bddd712411f4d4["<dev string:xa4>"], "<dev string:xaa>");
  level.var_e6bddd712411f4d4["heavy"] = {
    #var_8def05725437e887: "cradle_influence_vfx_heavy", #var_fc96227a0770f8b: % "sat_mp_sat_lm_avalon_ob_cradle_md_03", #var_411a1ab78390e510: "heavy"};
  assert(!level.var_e6bddd712411f4d4["<dev string:xe3>"], "<dev string:xf0>");
  level.var_e6bddd712411f4d4["avalon_heavy"] = {
    #var_8def05725437e887: "cradle_influence_vfx_avalon_heavy", #var_fc96227a0770f8b: % "sat_mp_sat_lm_avalon_ob_cradle_md_03", #var_411a1ab78390e510: "heavy"};
}

function function_910fedc165e15ba(var_e208b6b7fc5a6f8d, var_411a1ab78390e510, var_fc96227a0770f8b, var_8def05725437e887) {
  if(!isDefined(level.var_e6bddd712411f4d4)) {
    level.var_e6bddd712411f4d4 = [];
  }

  if(level.var_e6bddd712411f4d4[var_e208b6b7fc5a6f8d]) {
    assertmsg("<dev string:x130>" + var_e208b6b7fc5a6f8d);
    return;
  }

  level.var_e6bddd712411f4d4[var_e208b6b7fc5a6f8d] = {
    #var_8def05725437e887: var_8def05725437e887, #var_fc96227a0770f8b: var_fc96227a0770f8b, #var_411a1ab78390e510: var_411a1ab78390e510
  };
}

function function_9ac30cec520d32b6(var_e208b6b7fc5a6f8d, var_4dc8a410e6a0d25b, var_68b32a8bafee7061, players, var_78f5727a506e9655, mix, var_347e9e950efbdd4b = 0) {
  level._effect["cradle_influence_vfx_light"] = loadfxasset("vfx_sat_levels_mp_sat_avalon_cradle_character_screen_md_01");
  level._effect["cradle_influence_vfx_medium"] = loadfxasset("vfx_sat_levels_mp_sat_avalon_cradle_character_screen_md_02");
  level._effect["cradle_influence_vfx_heavy"] = loadfxasset("vfx_sat_levels_mp_sat_avalon_cradle_character_screen_md_03");

  if(!isDefined(var_e208b6b7fc5a6f8d)) {
    return;
  }

  if(getdvarint(@ "hash_8bdd1528598419c0", 0)) {
    return;
  }

  cfg = level.var_e6bddd712411f4d4[var_e208b6b7fc5a6f8d];

  if(!cfg) {
    assertmsg("<dev string:x159>" + var_e208b6b7fc5a6f8d);
    return;
  }

  var_411a1ab78390e510 = cfg.var_411a1ab78390e510;
  var_fc96227a0770f8b = cfg.var_fc96227a0770f8b;
  var_8def05725437e887 = cfg.var_8def05725437e887;

  if(!isDefined(players)) {
    players = level.players;
  }

  if(!isarray(players)) {
    players = [players];
  }

  foreach(player in players) {
    if(player.var_d08730e986ceb8e4 || !isPlayer(player)) {
      continue;
    }

    player.var_d08730e986ceb8e4 = 1;

    if(var_347e9e950efbdd4b) {
      player thread function_4db19763b1ad0935(var_411a1ab78390e510, var_4dc8a410e6a0d25b, var_68b32a8bafee7061);
    }

    pbgpostfxbundlestart(player, var_fc96227a0770f8b, var_78f5727a506e9655, mix);
    player thread function_a4798ade77378643(var_411a1ab78390e510);

    if((player.model ?? "") != "" && modelhastag(player.model, "tag_eye")) {
      playfxontagforclients(level._effect[var_8def05725437e887], player, "tag_eye", player);
    }
  }

  if(isDefined(var_68b32a8bafee7061)) {
    level utility::flag_wait(var_68b32a8bafee7061);
  } else if(isDefined(var_4dc8a410e6a0d25b)) {
    if(var_4dc8a410e6a0d25b < 0) {
      return;
    } else {
      wait var_4dc8a410e6a0d25b;
    }
  } else {
    wait 3;
  }

  foreach(player in players) {
    function_10887bb6792fea1c(player, var_fc96227a0770f8b, var_78f5727a506e9655, var_8def05725437e887);
  }
}

function function_10887bb6792fea1c(player, var_fc96227a0770f8b, var_78f5727a506e9655, var_8def05725437e887) {
  if(getdvarint(@ "hash_8bdd1528598419c0", 0) || !isPlayer(player) || !player.var_d08730e986ceb8e4) {
    return;
  }

  pbgpostfxbundleend(player, var_fc96227a0770f8b, var_78f5727a506e9655);
  player thread function_15b0cc56469ea0a1(var_fc96227a0770f8b);

  if((player.model ?? "") != "" && modelhastag(player.model, "tag_eye")) {
    killfxontag(level._effect[var_8def05725437e887], player, "tag_eye");
  }

  player.var_d08730e986ceb8e4 = 0;
}

function function_df8118cc37c9e245(player, var_e208b6b7fc5a6f8d, var_78f5727a506e9655) {
  cfg = level.var_e6bddd712411f4d4[var_e208b6b7fc5a6f8d];

  if(!cfg) {
    assertmsg("<dev string:x199>" + var_e208b6b7fc5a6f8d);
    return;
  }

  var_fc96227a0770f8b = cfg.var_fc96227a0770f8b;
  var_8def05725437e887 = cfg.var_8def05725437e887;
  function_10887bb6792fea1c(player, var_fc96227a0770f8b, var_78f5727a506e9655, var_8def05725437e887);
}

function function_eeb93ccbcd519d8d() {
  if(!isDefined(level.audio)) {
    level.audio = spawnStruct();
  }

  level.audio.var_9ebd38594652fddd = 0;
  level.audio.var_1b2963bd4b1abd7b = 0;

  if(!isDefined(level.audio.var_11f7890d47fb9717)) {
    level.audio.var_11f7890d47fb9717 = 30000;
  }

  level thread function_b8e4a0061aced120();
}

function function_4ff13a4cce0794f6() {
  var_59ac72bd7a730e4b = 30000;

  if(isDefined(level.audio) && isDefined(level.audio.var_11f7890d47fb9717)) {
    var_59ac72bd7a730e4b = level.audio.var_11f7890d47fb9717;
  }

  dvar_value = getdvarint(@ "hash_cfd3d26f27361903", var_59ac72bd7a730e4b);
  return dvar_value;
}

function function_69c3d7e51b20d3df(player) {
  if(!isDefined(player.var_4ee87c0e4520c65c)) {
    return false;
  }

  var_fbe28fa0e579e6f7 = function_4ff13a4cce0794f6();
  now = gettime();
  return now - player.var_4ee87c0e4520c65c < var_fbe28fa0e579e6f7;
}

function function_b8e4a0061aced120() {
  level endon(#"game_ended");

  while(true) {
    var_9503e0f79c447998 = isDefined(level.audio.var_9ebd38594652fddd) && level.audio.var_9ebd38594652fddd;
    var_1361efc0c494da5c = isDefined(level.audio.var_1b2963bd4b1abd7b) && level.audio.var_1b2963bd4b1abd7b;

    if(var_1361efc0c494da5c && !var_9503e0f79c447998) {
      level thread function_b452ec6b80493a11();
    }

    level.audio.var_1b2963bd4b1abd7b = var_9503e0f79c447998;
    wait 0.1;
  }
}

function function_4db19763b1ad0935(var_411a1ab78390e510, var_4dc8a410e6a0d25b, var_68b32a8bafee7061) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(!isPlayer(self)) {
    return;
  }

  if(var_411a1ab78390e510 == "light") {
    var_1d38d06d1b0dc98 = 1;
    var_12b7f457b92dfdd2 = 0.1;
    var_57476f1ee63c2d75 = -5;
    rumble = "light_3s";
  } else if(var_411a1ab78390e510 == "medium") {
    var_1d38d06d1b0dc98 = 3;
    var_12b7f457b92dfdd2 = 0.3;
    var_57476f1ee63c2d75 = -10;
    rumble = "light_3s";
  } else if(var_411a1ab78390e510 == "heavy") {
    var_1d38d06d1b0dc98 = 5;
    var_12b7f457b92dfdd2 = 0.5;
    var_57476f1ee63c2d75 = -15;
    rumble = "heavy_3s";
  }

  player_utility::function_99d180c3f0ca93b8(self, "player_soundveil_shake_mp", 2);
  thread emp_debuff::play_emp_scramble(var_1d38d06d1b0dc98);
  self earthquakeforplayer(var_12b7f457b92dfdd2, 3, self.origin, 128);
  self playRumbleOnEntity(rumble);
  thread function_7b6f1f2eb40492be(var_411a1ab78390e510);

  if(isDefined(var_68b32a8bafee7061)) {
    level utility::flag_wait(var_68b32a8bafee7061);
  } else if(isDefined(var_4dc8a410e6a0d25b)) {
    if(var_4dc8a410e6a0d25b < 0) {
      return;
    } else {
      wait var_4dc8a410e6a0d25b;
    }
  } else {
    wait 3;
  }

  player_utility::function_c14762bb6e0b4edb(self);
  thread emp_debuff::stop_emp_scramble(var_1d38d06d1b0dc98);
}

function function_a4798ade77378643(var_fc96227a0770f8b) {
  assert(isPlayer(self), "<dev string:x1f0>");

  if(!isDefined(self.audio)) {
    self.audio = spawnStruct();
  }

  if(!isDefined(self.audio.var_32d44f1835b6a82a)) {
    self.audio.var_32d44f1835b6a82a = 0;
  }

  if(isDefined(level.audio.var_9ebd38594652fddd) && level.audio.var_9ebd38594652fddd) {
    self notify(#"hash_310b75cc6d2dd19a", var_fc96227a0770f8b);
    return;
  }

  now = gettime();

  if(!isDefined(self.var_4ee87c0e4520c65c) || now - self.var_4ee87c0e4520c65c > 3000) {
    var_7af0ee6c2b04ea52 = function_69c3d7e51b20d3df(self);
    var_6c86a27fb2549e77 = function_c3d7419126fe7ed2(self, var_fc96227a0770f8b, var_7af0ee6c2b04ea52);
    self playlocalsound(var_6c86a27fb2549e77);
    var_e51090002de513cb = function_addb058a228ada58(self, var_fc96227a0770f8b, var_7af0ee6c2b04ea52);
    var_5b9b62d333b9b980 = isnumber(level.audio.var_5b9b62d333b9b980) ? level.audio.var_5b9b62d333b9b980 : 1;
    self setclienttriggeraudiozone(var_e51090002de513cb, var_5b9b62d333b9b980);
    self.audio.var_32d44f1835b6a82a++;
    self notify(#"hash_310b75cc6d2dd19a", var_fc96227a0770f8b);

    if(!isDefined(self.audio)) {
      self.audio = spawnStruct();
    }

    self.audio.var_84f0b79924837ecb = "dosed";
    self notify(#"hash_56da7b1fc5da683a", self.audio.var_32d44f1835b6a82a);
  }

  self.var_4ee87c0e4520c65c = now;
  self notify(#"hash_1db42ab737f06897");
  thread function_ad6321062f18c362(6);
}

function function_c3d7419126fe7ed2(player, var_af522e94e37bb3cb, var_7af0ee6c2b04ea52) {
  if(var_7af0ee6c2b04ea52) {
    switch (var_af522e94e37bb3cb) {
      case #"hash_d582c3286e5c390f":
        return (isstring(level.audio.var_28e1d8d614115774) ? level.audio.var_28e1d8d614115774 : "amb_cradled_start_alt_light");
      case #"hash_c71b112fe04823d6":
        return (isstring(level.audio.var_a038f5ff6339051f) ? level.audio.var_a038f5ff6339051f : "amb_cradled_start_alt_medium");
      case #"hash_2453c9ffec9f5c20":
        return (isstring(level.audio.var_29e693dac13da06f) ? level.audio.var_29e693dac13da06f : "amb_cradled_start_alt_heavy");
      default:
        return (isstring(level.audio.var_a038f5ff6339051f) ? level.audio.var_a038f5ff6339051f : "amb_cradled_start_alt_medium");
    }

    return;
  }

  switch (var_af522e94e37bb3cb) {
    case #"hash_d582c3286e5c390f":
      return (isstring(level.audio.var_afd89f2efad592c0) ? level.audio.var_afd89f2efad592c0 : "amb_cradled_start_light");
    case #"hash_c71b112fe04823d6":
      return (isstring(level.audio.var_b54ae4dd0190953) ? level.audio.var_b54ae4dd0190953 : "amb_cradled_start_medium");
    case #"hash_2453c9ffec9f5c20":
      return (isstring(level.audio.var_54f6e9544c22dc3) ? level.audio.var_54f6e9544c22dc3 : "amb_cradled_start_heavy");
    default:
      return (isstring(level.audio.var_4083c1bf8eff0e8b) ? level.audio.var_4083c1bf8eff0e8b : "amb_cradled_start_medium");
  }
}

function function_addb058a228ada58(player, var_af522e94e37bb3cb, var_7af0ee6c2b04ea52) {
  if(var_7af0ee6c2b04ea52) {
    switch (var_af522e94e37bb3cb) {
      case #"hash_d582c3286e5c390f":
        return (isstring(level.audio.var_5e0449b3fdbff9a8) ? level.audio.var_5e0449b3fdbff9a8 : "cradle_light_alt");
      case #"hash_c71b112fe04823d6":
        return (isstring(level.audio.var_3e9f43df51bb7033) ? level.audio.var_3e9f43df51bb7033 : "cradle_medium_alt");
      case #"hash_2453c9ffec9f5c20":
        return (isstring(level.audio.var_b5beef1704e53383) ? level.audio.var_b5beef1704e53383 : "cradle_heavy_alt");
      default:
        return (isstring(level.audio.var_3e9f43df51bb7033) ? level.audio.var_3e9f43df51bb7033 : "cradle_medium_alt");
    }

    return;
  }

  switch (var_af522e94e37bb3cb) {
    case #"hash_d582c3286e5c390f":
      return (isstring(level.audio.var_8af083e7838b625c) ? level.audio.var_8af083e7838b625c : "cradle_light");
    case #"hash_c71b112fe04823d6":
      return (isstring(level.audio.var_e505b827fc3bc597) ? level.audio.var_e505b827fc3bc597 : "cradle_medium");
    case #"hash_2453c9ffec9f5c20":
      return (isstring(level.audio.var_e06681f0753bde67) ? level.audio.var_e06681f0753bde67 : "cradle_heavy");
    default:
      return (isstring(level.audio.var_9e0a49569b9d19a7) ? level.audio.var_9e0a49569b9d19a7 : "cradle_medium");
  }
}

function function_ad6321062f18c362(delay_time) {
  self endon(#"hash_1db42ab737f06897");
  self endon(#"disconnect");
  self endon(#"death");
  self endon(#"hash_a5911f28130f59d9");
  wait delay_time;

  if(!isPlayer(self)) {
    return;
  }

  if(isDefined(level.audio.var_9ebd38594652fddd) && level.audio.var_9ebd38594652fddd) {
    return;
  }

  var_4e7ca27ad7d70105 = isnumber(level.audio.var_4e7ca27ad7d70105) ? level.audio.var_4e7ca27ad7d70105 : 5;
  self clearclienttriggeraudiozone(var_4e7ca27ad7d70105);
}

function function_15b0cc56469ea0a1(var_fc96227a0770f8b) {
  assert(isPlayer(self), "<dev string:x218>");
  self notify(#"hash_842ff65d84c4b5ec", var_fc96227a0770f8b);

  if(isDefined(level.audio.var_9ebd38594652fddd) && level.audio.var_9ebd38594652fddd) {
    return;
  }
}

function function_7b6f1f2eb40492be(var_411a1ab78390e510) {
  assert(isPlayer(self), "<dev string:x240>");

  if(isDefined(level.audio.var_9ebd38594652fddd) && level.audio.var_9ebd38594652fddd) {
    return;
  }

  var_7af0ee6c2b04ea52 = function_69c3d7e51b20d3df(self);
  var_7336495db74f916a = function_16a94e51504127ef(var_411a1ab78390e510, var_7af0ee6c2b04ea52);
  self playlocalsound(var_7336495db74f916a);
}

function function_16a94e51504127ef(var_af522e94e37bb3cb, var_7af0ee6c2b04ea52) {
  if(var_7af0ee6c2b04ea52) {
    switch (var_af522e94e37bb3cb) {
      case #"hash_d582c3286e5c390f":
        return (isstring(level.audio.var_da19411ab0035170) ? level.audio.var_da19411ab0035170 : "amb_cradled_disorientation_alt_light");
      case #"hash_c71b112fe04823d6":
        return (isstring(level.audio.var_6d8958d6252b262b) ? level.audio.var_6d8958d6252b262b : "amb_cradled_disorientation_alt_medium");
      case #"hash_2453c9ffec9f5c20":
        return (isstring(level.audio.var_bddca696a16a3dfb) ? level.audio.var_bddca696a16a3dfb : "amb_cradled_disorientation_alt_heavy");
      default:
        return (isstring(level.audio.var_6d8958d6252b262b) ? level.audio.var_6d8958d6252b262b : "amb_cradled_disorientation_alt_medium");
    }

    return;
  }

  switch (var_af522e94e37bb3cb) {
    case #"hash_d582c3286e5c390f":
      return (isstring(level.audio.var_38be5817df870224) ? level.audio.var_38be5817df870224 : "amb_cradled_disorientation_light");
    case #"hash_c71b112fe04823d6":
      return (isstring(level.audio.var_f57232e5d6c8a5af) ? level.audio.var_f57232e5d6c8a5af : "amb_cradled_disorientation_medium");
    case #"hash_2453c9ffec9f5c20":
      return (isstring(level.audio.var_991f4d40c39291ff) ? level.audio.var_991f4d40c39291ff : "amb_cradled_disorientation_heavy");
    default:
      return (isstring(level.audio.var_d17174b37500760f) ? level.audio.var_d17174b37500760f : "amb_cradled_disorientation_medium");
  }
}

function function_e86e3be9023f00c9() {
  if(!isDefined(level.audio)) {
    level.audio = spawnStruct();
  }

  level.audio.var_9ebd38594652fddd = 1;
  level thread function_b452ec6b80493a11();
}

function function_be0e9dd8c09bbe32() {
  if(!isDefined(level.audio)) {
    level.audio = spawnStruct();
  }

  level.audio.var_9ebd38594652fddd = 0;
  level thread function_b452ec6b80493a11();
}

function function_b452ec6b80493a11() {
  foreach(player in level.players) {
    if(isPlayer(player)) {
      player thread function_b45995035ee16ebd();
    }
  }
}

function function_b45995035ee16ebd() {
  self endon(#"disconnect");
  self notify(#"hash_1db42ab737f06897");

  if(isDefined(level.audio.var_4e7ca27ad7d70105)) {
    fade_out_time = level.audio.var_4e7ca27ad7d70105;
  } else {
    fade_out_time = 1;
  }

  self clearclienttriggeraudiozone(fade_out_time);

  if(isDefined(self.audio)) {
    self.audio.var_84f0b79924837ecb = undefined;
  }

  self notify(#"hash_a5911f28130f59d9");
}

function function_30dccef06bac749b() {
  level thread function_b452ec6b80493a11();
}

function function_41fc6e53381a5ff4(instance, note, param, var_64ffacba090c91be) {
  if(isDefined(instance.origin) && var_64ffacba090c91be) {
    var_64ffacba090c91be thread function_32f3f30e2c1ccdac(instance.origin, 200, "medium", undefined, 100, 1);
  }
}

function function_32f3f30e2c1ccdac(org, radius, var_fc96227a0770f8b = "medium", var_8925d7e90df06109, height, includeplayers) {
  potentialtargets = utility::function_f754506ecfae9afb(org, radius, undefined, height, 1);

  if(potentialtargets.size > 0) {
    if(isPlayer(self)) {
      thread function_a451b31858caa654(potentialtargets, var_fc96227a0770f8b);
      return;
    }

    level thread function_a451b31858caa654(potentialtargets, var_fc96227a0770f8b);
  }
}

function private function_a451b31858caa654(potentialtargets, var_fc96227a0770f8b) {
  if(!isDefined(potentialtargets)) {
    return;
  }

  foreach(ent in potentialtargets) {
    if(ent.type == "zombie") {
      continue;
    }

    if(isagent(ent)) {
      if(issubstr(ent.classname, "guild_bot") || issubstr(ent.classname, "cradle")) {
        continue;
      }

      if(isPlayer(self)) {
        ent notify(#"flashbang", ent.origin, 1, undefined, self, self.team, randomfloatrange(4, 7));
      } else {
        ent notify(#"flashbang", ent.origin, 1, undefined, undefined, undefined, randomfloatrange(4, 7));
      }

      continue;
    }

    if(ent.classname == "player") {
      level thread function_9ac30cec520d32b6(var_fc96227a0770f8b, undefined, undefined, ent, undefined, undefined, 1);
    }
  }
}

function function_f2fc2090f6576eb7(var_507ae67f6b877306, var_b60496d5b429ae0f) {
  var_dd6573115c117362 = getEntArray(var_507ae67f6b877306, "targetname");
  var_18712cb628f59709 = getnoentvolumearray(var_507ae67f6b877306, "targetname");
  var_c94fa605f79ea7cc = arraycombine(var_dd6573115c117362, var_18712cb628f59709);
  utility::array_thread(var_c94fa605f79ea7cc, &function_6f63796dc4f549f0);

  if(isDefined(var_b60496d5b429ae0f)) {
    level thread function_d011c54ac6dfea8e(var_b60496d5b429ae0f, var_c94fa605f79ea7cc);
  }
}

function function_6f63796dc4f549f0(trigger) {
  self endon(#"death");
  self endon(#"hash_218651b3b4a525e5");

  while(true) {
    self waittill(#"trigger", player);

    if(!player.var_813d297a6ef27105) {
      player thread function_628b32294c6656f6(self);
    }

    waitframe();
  }
}

function function_628b32294c6656f6(trigger) {
  player = self;
  player endon(#"disconnect");
  player.var_813d297a6ef27105 = 1;
  function_9ac30cec520d32b6("medium", 3, undefined, player, undefined, undefined, 1);
  waitframe();

  if(isDefined(player)) {
    player.var_813d297a6ef27105 = 0;
  }
}

function function_d011c54ac6dfea8e(var_b60496d5b429ae0f, var_c94fa605f79ea7cc) {
  level utility::flag_wait(var_b60496d5b429ae0f);

  foreach(trig in var_c94fa605f79ea7cc) {
    trig notify(#"hash_218651b3b4a525e5");

    if(isent(trig)) {
      trig delete();
    }
  }
}