/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_602ca7e7da67fb8d.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\zm\points.gsc;
#using script_3b6eb865087dc118;
#using scripts\mp\zm\zm_utility.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_77b3320b96286ddf;

function private autoexec __init__system__() {
  system::register(#"hash_23cfb51cc22a3c39", undefined, undefined, &init);
}

function init() {
  if(!getdvarint(@ "hash_70ef86ad43e08120", 0) && !level.var_8a98c33a6b47db4a) {
    return;
  }

  if(game_utility::getgametype() == "zm_rb_r_mod_survival") {
    return;
  }

  if(!getdvarint(@ "hash_be4855acac8d71e9", 0)) {
    level utility::flag_wait_or_timeout("cursed_mode_validation_set", 120);
  }

  if(!level.var_df10a374e4c21ceb && !getdvarint(@ "hash_be4855acac8d71e9", 0)) {
    return;
  }

  level utility::waittill_notify_or_timeout("relic_level_set", 15);
  level callback::add("on_round_start", &function_5aea60ff18d0f508);

  switch (level.var_7b4a8d359bf67f40) {
    case 0:
      function_487f9e5930842a56();
      logstring("[R_MOD] Firefly Relic EE's unlocked successfully, Tier 0");
      break;
    case 1:
      function_487f9e5930842a56();
      function_463fd72850c2f91b();
      logstring("[R_MOD] Firefly Relic EE's unlocked successfully, Tier 1");
      break;
    case 2:
      function_487f9e5930842a56();
      function_463fd72850c2f91b();
      function_162ad694402905d0();
      logstring("[R_MOD] Firefly Relic EE's unlocked successfully, Tier 2");
      break;
    case 3:
      function_487f9e5930842a56();
      function_463fd72850c2f91b();
      function_162ad694402905d0();
      logstring("[R_MOD] Firefly Relic EE's unlocked successfully, Tier 3");
      break;
  }

  level.var_951106abb7efa818 = [];
  level._effect["mrp_disappear"] = utility::load_fx("vfx_t10_gameplay_zm_magic_box_bunny_rarity_white_disappear");
  level callback::add(#"hash_cc320162d769daec", &function_f7f8879b0284af5c);
  level callback::add(#"hash_1c0d5271eaecb02d", &function_1ddd99ce98d6dab8);

  level thread function_73c9bcc0bccf708c();
}

function function_487f9e5930842a56() {
  level callback::add("aether_shroud_started", &function_b2ddadafae5ed025);
  level callback::add("aether_shroud_ended", &function_d37fac6ced805ecc);
  level callback::add("aether_shroud_group_set", &function_cef8a0295cfe5901);
  level callback::add("aether_shroud_group_remove", &function_6b3c448487f79b60);
  level.var_f62b600c884c1b84 = [];
  level.var_1d8b4211f078e98f = [];
  level.a_targets = [];
  level.var_6678c208c63a22 = utility::getStructArray("candle_relic", "targetname");
  level.var_d7fc07993be190c5 = utility::getStructArray("mrp_relics", "targetname");
  level.var_1db9471f8fd13538 = utility::getStructArray("target_pads_relics", "targetname");
  function_a4a90eec17b7d1a4();

  foreach(struct in level.var_6678c208c63a22) {
    Candle = utility::spawn_model("decor_candle_wax_01_red_no_dish_short_01", struct.origin, struct.angles);
    Candle.number = struct.script_label;
    Candle.var_acb9662e0368527a = spawnscriptable("zm_relic_fire_c_relic", Candle.origin + (0, 0, 3), Candle.angles);
    Candle.var_acb9662e0368527a setscriptablepartstate("vfx", "fire_vfx");
    level.var_f62b600c884c1b84[level.var_f62b600c884c1b84.size] = Candle;
  }

  foreach(struct in level.var_d7fc07993be190c5) {
    var_b35bd54fef916715 = utility::spawn_model("wm_ob_mrp", struct.origin, struct.angles);

    foreach(player in level.players) {
      var_b35bd54fef916715 hidefromplayer(player);
    }

    var_b35bd54fef916715 thread function_ba5c591c91a4a809();
    level.var_1d8b4211f078e98f[level.var_1d8b4211f078e98f.size] = var_b35bd54fef916715;
  }

  foreach(struct in level.var_1db9471f8fd13538) {
    var_b49807b09fde574d = utility::spawn_model("decor_training_target_01_big", struct.origin, struct.angles);

    foreach(player in level.players) {
      var_b49807b09fde574d hidefromplayer(player);
      var_b49807b09fde574d.scriptable = spawnscriptable("sat_zm_relic_jp_vfx", var_b49807b09fde574d.origin, var_b49807b09fde574d.angles);
      var_b49807b09fde574d.number = struct.script_label;
      level.a_targets[level.a_targets.size] = var_b49807b09fde574d;
      var_b49807b09fde574d thread function_90de8715cc298a8a();
    }
  }
}

function function_463fd72850c2f91b() {
  level.var_bf628a170269abfd = utility::getStruct("m_wine_b", "targetname");
  level.var_90e5e7c07bbf103 = utility::getStruct("m_wine_b_p", "targetname");
  level.var_7dc904e792c863da = [];
  level.var_6acf3cf8225c401e = [];
  level.var_95cd28beb42b867f = utility::getStructArray("r_wb", "script_noteworthy");

  foreach(index, struct in level.var_95cd28beb42b867f) {
    var_b70021b47a902bc9[index] = spawnscriptable("zm_relic_wb", struct.origin, struct.angles);
    level.var_7dc904e792c863da[level.var_7dc904e792c863da.size] = var_b70021b47a902bc9[index];
  }

  level scriptable::scriptable_adddamagedcallback(&function_c085c351c70cb705);
  function_a4a90eec17b7d1a4();
}

function function_162ad694402905d0() {
  level.var_23082479d2ae80e0 = [];
  level.var_c8fcaa39dcc5fe59 = 0;
  level thread function_3541a32ae8984bd3();
}

function function_5aea60ff18d0f508(params) {
  round_number = params.roundnumber;

  if(level.var_7b4a8d359bf67f40 >= 2) {
    if(round_number % 10 == 0 && round_number >= 20 && !level utility::flag("all_phones_answered")) {
      if(level.var_c8fcaa39dcc5fe59 < round_number) {
        level.var_c8fcaa39dcc5fe59 = round_number;
        function_81d4bb35b2d1bc08();
      }
    }
  }

  switch (round_number) {
    case 20:
      function_cbd9dd3a226ed4ff();
      break;
    case 40:
      function_9c595ed2d99d1855();
      break;
    case 60:
      function_e79f0c1a2068c143();
      break;
    default:
      break;
  }

  if(round_number > 20 && zm_save::function_1dda3554974a999e()) {
    function_69fcd5bba8fd8309(round_number);
  }
}

function function_69fcd5bba8fd8309(round) {
  if(zm_save::function_1dda3554974a999e()) {
    if(round > 20) {
      function_cbd9dd3a226ed4ff();
    }

    if(round > 40) {
      function_9c595ed2d99d1855();
    }

    if(round > 60) {
      function_e79f0c1a2068c143();
    }
  }
}

function function_cbd9dd3a226ed4ff() {
  if(!level utility::flag("rr_20_set")) {
    level utility::flag_set("rr_20_set");
    level callback::add("on_player_ft_jp_entered", &player_using_jumppad);
    level callback::add("on_player_ft_jp_exited", &function_9172666eef5f38bf);
    level.var_770d61bd444835ea = [];
    level.var_3c7be733106adab6 = [];
    var_68199d92c0048f62 = utility::getStruct("mrp_relics_final", "targetname");
    level.var_b956ec5f9c51743a = utility::spawn_model("wm_ob_mrp", var_68199d92c0048f62.origin, var_68199d92c0048f62.angles);

    foreach(player in level.players) {
      level.var_b956ec5f9c51743a hidefromplayer(player);
    }

    level.var_b956ec5f9c51743a thread function_ba5c591c91a4a809();
    level.var_76c45cae2094c966[level.var_76c45cae2094c966.size] = level.var_b956ec5f9c51743a;
    level.var_c3d1dbb101ebc936 = [];

    foreach(Candle in level.var_f62b600c884c1b84) {
      if(Candle.var_acb9662e0368527a) {
        Candle.var_acb9662e0368527a setscriptablepartstate("vfx", "off");
      }

      Candle thread function_2f722427d4b29fee(Candle.number + "_candle_hit");
    }
  }
}

function function_9c595ed2d99d1855() {
  if(level.var_7b4a8d359bf67f40 >= 1 && !level utility::flag("rr_40_set")) {
    level utility::flag_set("rr_40_set");
    level.var_600538b41630b28d = [];
    level callback::add("on_round_start", &function_cd418c115c6a447b);
    level callback::add(#"on_ai_killed", &function_330a90dc48760375);
    level callback::add(#"on_ai_killed", &function_ee984edcfb851400);
    level callback::add("teddtask_complete", &function_9a96a9ec78399bec);
    function_a0b75db68b019070();
  }
}

function function_e79f0c1a2068c143() {
  if(level.var_7b4a8d359bf67f40 >= 2 && !level utility::flag("rr_60_set")) {
    level utility::flag_set("rr_60_set");
    level callback::add("on_round_start", &function_dad117ff59dbc1c4);
    level callback::add("on_round_end", &function_8ec1e10f24b813d);
    level callback::add(#"on_ai_killed", &function_a3f4a04a648bba74);
  }
}

function function_f7f8879b0284af5c(params) {
  level utility::flag_set("relic_challenge_active");
}

function function_1ddd99ce98d6dab8(params) {
  var_2cec3a304ac8ac34 = params.var_2cec3a304ac8ac34;
  level utility::flag_clear("relic_challenge_active");

  switch (var_2cec3a304ac8ac34) {
    case % "relic:sat_zm_firefly_nu_relic":
      level utility::flag_clear("gp_already_spawned");
      break;
    case % "relic:sat_zm_firefly_epsilon_relic":
      level utility::flag_clear("gp_already_spawned");
      break;
    case % "relic:sat_zm_firefly_iota_relic":
      level utility::flag_clear("gp_already_spawned");
      break;
    case % "relic:sat_zm_firefly_xi_relic":
      level utility::flag_clear("yp_already_spawned");
      break;
    case % "relic:sat_zm_firefly_eta_relic":
      level utility::flag_clear("yp_already_spawned");
      break;
    case % "relic:sat_zm_firefly_mu_relic":
      level utility::flag_clear("yp_already_spawned");
      break;
    case % "relic:sat_zm_firefly_delta_relic":
      level utility::flag_clear("rp_already_spawned");
      break;
    case % "relic:sat_zm_firefly_kappa_relic":
      level utility::flag_clear("rp_already_spawned");
      break;
    case % "relic:sat_zm_firefly_beta_relic":
      level utility::flag_clear("rp_already_spawned");
      break;
    default:
      break;
  }
}

function function_2f722427d4b29fee(var_5f3f7af2721d1ab6) {
  if(utility::flag("relic_challenge_active")) {
    return;
  }

  self endon(#"death");
  val::set("candle_hit", "damage", 1);
  self.health = 999;

  while(isDefined(self)) {
    self waittill(#"damage", damage, eattacker, direction_vec, point, smeansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);
    var_5e5a2456deacd236 = points::function_d5196f9e5996c82e(objweapon, eattacker, smeansofdeath);

    if(isPlayer(eattacker) && var_5e5a2456deacd236 == "fire" && !level utility::flag(var_5f3f7af2721d1ab6)) {
      self.var_acb9662e0368527a = spawnscriptable("zm_relic_fire_c_relic", self.origin + (0, 0, 3), self.angles);
      self.var_acb9662e0368527a = utility::function_32b24db3127bff40("vfx", "fire_vfx");
      level.var_c3d1dbb101ebc936[level.var_c3d1dbb101ebc936.size] = self;
      level utility::flag_set(var_5f3f7af2721d1ab6);
      function_d7e317c8fff7a239();
      break;
    }
  }
}

function function_d7e317c8fff7a239() {
  if(level.var_c3d1dbb101ebc936.size == 3 && !level utility::flag("all_candles_lit")) {
    Relic = % "relic:sat_zm_firefly_iota_relic";
    index = level.var_c4ffb30e278ebec8[Relic].portalindex;
    namespace_a6c33b614364964::portal_spawn("easy" + "_" + index, level.var_90792de34fb52a71[index], Relic);
    level utility::flag_set("gp_already_spawned");
    level utility::flag_set("all_candles_lit");
    return;
  }

  return;
}

function function_ba5c591c91a4a809() {
  level endon(#"game_ended");
  self endon(#"death");
  utility::ent_flag_wait("fireflyww_is_retrieved");
  playFX(level._effect["mrp_disappear"], self.origin);
  self playSound("evt_relic_bunny_exit");
  level thread function_2e6298b59b786854(self);
  function_f1ad6c27c2e9692f();
  self delete();
}

function function_2e6298b59b786854(model) {
  level.var_951106abb7efa818[level.var_951106abb7efa818.size] = model;
  level.var_1d8b4211f078e98f = arrayremove(level.var_1d8b4211f078e98f, model);
}

function function_b2ddadafae5ed025(params) {
  if(utility::flag("relic_challenge_active")) {
    return;
  }

  player = params.player;

  foreach(var_9e22673b2ff1bae7 in level.var_1d8b4211f078e98f) {
    var_9e22673b2ff1bae7 showtoplayer(player);
    level.var_76c45cae2094c966[level.var_76c45cae2094c966.size] = var_9e22673b2ff1bae7;
  }

  if(isDefined(level.var_b956ec5f9c51743a)) {
    level.var_b956ec5f9c51743a showtoplayer(player);
    level.var_76c45cae2094c966[level.var_76c45cae2094c966.size] = level.var_b956ec5f9c51743a;
  }
}

function function_cef8a0295cfe5901(params) {
  if(utility::flag("relic_challenge_active")) {
    return;
  }

  foreach(player in level.players) {
    if(player.var_568623dc77af5450) {
      foreach(var_9e22673b2ff1bae7 in level.var_1d8b4211f078e98f) {
        var_9e22673b2ff1bae7 showtoplayer(player);
        level.var_76c45cae2094c966[level.var_76c45cae2094c966.size] = var_9e22673b2ff1bae7;
      }

      if(isDefined(level.var_b956ec5f9c51743a)) {
        level.var_b956ec5f9c51743a showtoplayer(player);
        level.var_76c45cae2094c966[level.var_76c45cae2094c966.size] = level.var_b956ec5f9c51743a;
      }
    }
  }
}

function function_d37fac6ced805ecc(params) {
  if(utility::flag("relic_challenge_active")) {
    return;
  }

  player = params.player;
  player thread function_c4b97818329b2791();
}

function function_c4b97818329b2791() {
  waitframe();

  foreach(player in level.players) {
    if(!player.var_1136ead1ffb2b240) {
      foreach(var_9e22673b2ff1bae7 in level.var_1d8b4211f078e98f) {
        level.var_76c45cae2094c966 = arrayremove(level.var_76c45cae2094c966, var_9e22673b2ff1bae7);
        var_9e22673b2ff1bae7 hidefromplayer(player);
      }

      if(isDefined(level.var_b956ec5f9c51743a)) {
        level.var_76c45cae2094c966 = arrayremove(level.var_76c45cae2094c966, level.var_b956ec5f9c51743a);
        level.var_b956ec5f9c51743a hidefromplayer(player);
      }
    }
  }
}

function function_6b3c448487f79b60(params) {
  if(utility::flag("relic_challenge_active")) {
    return;
  }

  foreach(player in level.players) {
    if(!player.var_568623dc77af5450 && !player.var_1136ead1ffb2b240) {
      foreach(var_9e22673b2ff1bae7 in level.var_1d8b4211f078e98f) {
        level.var_76c45cae2094c966 = arrayremove(level.var_76c45cae2094c966, var_9e22673b2ff1bae7);
        var_9e22673b2ff1bae7 hidefromplayer(player);
      }

      if(isDefined(level.var_b956ec5f9c51743a)) {
        level.var_76c45cae2094c966 = arrayremove(level.var_76c45cae2094c966, level.var_b956ec5f9c51743a);
        level.var_b956ec5f9c51743a hidefromplayer(player);
      }
    }
  }
}

function function_f1ad6c27c2e9692f() {
  if(level.var_951106abb7efa818.size == 10 && !level utility::flag("teddies_complete")) {
    level callback::remove("aether_shroud_started", &function_b2ddadafae5ed025);
    level callback::remove("aether_shroud_ended", &function_d37fac6ced805ecc);
    level callback::remove("aether_shroud_group_set", &function_cef8a0295cfe5901);
    level callback::remove("aether_shroud_group_remove", &function_6b3c448487f79b60);
    Relic = % "relic:sat_zm_firefly_nu_relic";
    index = level.var_c4ffb30e278ebec8[Relic].portalindex;
    namespace_a6c33b614364964::portal_spawn("easy" + "_" + index, level.var_90792de34fb52a71[index], Relic);
    level utility::flag_set("gp_already_spawned");
    level utility::flag_set("teddies_complete");
    return;
  }

  return;
}

function player_using_jumppad(params) {
  var_47aa52fbfb03fb03 = params.var_47aa52fbfb03fb03;
  player = params.player;

  if(var_47aa52fbfb03fb03.var_70cc9e94b7438f83 == "path_janustowers" && var_47aa52fbfb03fb03.script_noteworthy == "pad_farm" || var_47aa52fbfb03fb03.var_70cc9e94b7438f83 == "path_farm" && var_47aa52fbfb03fb03.script_noteworthy == "pad_janustowers") {
    foreach(var_b49807b09fde574d in level.a_targets) {
      var_b49807b09fde574d showtoplayer(player);
      var_b49807b09fde574d.scriptable setscriptablepartstate("vfx", "on");
      player utility::ent_flag_set("player_using_jumppad");
      level.var_3c7be733106adab6[level.var_3c7be733106adab6.size] = player;
    }
  }
}

function function_9172666eef5f38bf(params) {
  var_47aa52fbfb03fb03 = params.var_47aa52fbfb03fb03;
  player = params.player;

  if(var_47aa52fbfb03fb03.var_70cc9e94b7438f83 == "path_janustowers" && var_47aa52fbfb03fb03.script_noteworthy == "pad_farm" || var_47aa52fbfb03fb03.var_70cc9e94b7438f83 == "path_farm" && var_47aa52fbfb03fb03.script_noteworthy == "pad_janustowers") {
    foreach(var_b49807b09fde574d in level.a_targets) {
      var_b49807b09fde574d hidefromplayer(player);
      level.var_3c7be733106adab6 = arrayremove(level.var_3c7be733106adab6, player);
      player utility::ent_flag_clear("player_using_jumppad");

      if(level.var_3c7be733106adab6.size == 0) {
        var_b49807b09fde574d.scriptable setscriptablepartstate("vfx", "off");
      }
    }

    if(level.var_770d61bd444835ea.size < 3 && level.var_3c7be733106adab6.size == 0) {
      level.var_770d61bd444835ea = [];
    }
  }
}

function function_90de8715cc298a8a() {
  level endon(#"all_targets_hit");

  if(utility::flag("relic_challenge_active")) {
    return;
  }

  val::set("target_hit", "damage", 1);
  self.health = 999;

  while(true) {
    self waittill(#"damage", damage, eattacker, direction_vec, point, smeansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(isPlayer(eattacker) && eattacker utility::ent_flag("player_using_jumppad")) {
      eattacker playsoundtoplayer("evt_zm_firefly_ee_bullseye_target_hit_jumppad", eattacker, self);
      self.scriptable setscriptablepartstate("vfx", "hit");

      if(!arraycontains(level.var_770d61bd444835ea, self)) {
        level.var_770d61bd444835ea[level.var_770d61bd444835ea.size] = self;
      }

      level thread function_c6c55afef70d62b5();
      self hidefromplayer(eattacker);
    }
  }
}

function function_c6c55afef70d62b5() {
  if(level.var_770d61bd444835ea.size == 3 && !level utility::flag("all_targets_hit")) {
    level callback::remove("on_player_ft_jp_entered", &player_using_jumppad);
    level callback::remove("on_player_ft_jp_exited", &function_9172666eef5f38bf);

    if(level.var_770d61bd444835ea.size == 3) {
      foreach(var_b49807b09fde574d in level.a_targets) {
        var_b49807b09fde574d delete();
      }
    }

    level notify(#"all_targets_hit");
    Relic = % "relic:sat_zm_firefly_epsilon_relic";
    index = level.var_c4ffb30e278ebec8[Relic].portalindex;
    namespace_a6c33b614364964::portal_spawn("easy" + "_" + index, level.var_90792de34fb52a71[index], Relic);
    level utility::flag_set("gp_already_spawned");
    level utility::flag_set("all_targets_hit");
  }
}

function function_cd418c115c6a447b(params) {
  if(zm_round_spawning::function_2aca523b730669ad(zm_utility::get_round_number())) {
    return;
  }

  percent = randomintrange(1, 100);
  var_da0d218405edcb00 = arrayrandomize(level.players);
  var_77898ab40e53d0ae = zone_manager::function_90e5c3e2272b0130(var_da0d218405edcb00[0].origin);
  var_17701b6cda5a0d3a = function_b3988325430ce242("zombie_callisto");

  if(isDefined(var_77898ab40e53d0ae.script_zone_name)) {
    a_spawn_locs = zone_spawner::function_20c574a6ba7cc5c6(var_77898ab40e53d0ae.script_zone_name, var_17701b6cda5a0d3a);
    var_4d5b23254c377e5f = var_77898ab40e53d0ae zone_manager::function_9be530aafa9bf229();

    foreach(var_1211cf94fc6a6c76 in var_4d5b23254c377e5f) {
      var_6c8454b26dc2705f = zone_spawner::function_20c574a6ba7cc5c6(var_1211cf94fc6a6c76.script_zone_name, var_17701b6cda5a0d3a);
      a_spawn_locs = arraycombine(a_spawn_locs, var_6c8454b26dc2705f);
    }

    if(isDefined(a_spawn_locs)) {
      var_b232b3e9e6a47f50 = a_spawn_locs[0];
    }
  }

  if(isDefined(var_b232b3e9e6a47f50)) {
    if(percent <= 100) {
      Ghoul = agent_manager::spawn_agent("zombie_ghoul", var_b232b3e9e6a47f50.origin, (0, 0, 0), "team_two_hundred");

      if(isDefined(Ghoul)) {
        Ghoul.no_powerups = 1;
        Ghoul.ignore_enemy_count = 1;
        Ghoul.var_a13bed1ac47e1b2c = 1;
        Ghoul.var_33d9fb83f023e633 = 1;
        Ghoul.var_16347ea3a61cc834 = 1;

        if(isDefined(var_b232b3e9e6a47f50.script_animation)) {
          Ghoul thread zone_spawner::function_ce10e453e7f7bb8e(var_b232b3e9e6a47f50);
        }
      }
    }

    return;
  }

  return;
}

function function_330a90dc48760375(params) {
  level endon(#"game_ended");
  einflictor = params.einflictor;

  if(isstartstr(self.subclass, "zombie_ghoul") && utility::ent_flag("ft_jp_kill")) {
    function_a0466793c1785e5d();
  }
}

function function_a0466793c1785e5d() {
  level callback::remove(#"on_ai_killed", &function_330a90dc48760375);
  level callback::remove("on_round_start", &function_cd418c115c6a447b);

  if(!level utility::flag("jumppad_ghoul_killed")) {
    Relic = % "relic:sat_zm_firefly_xi_relic";
    index = level.var_c4ffb30e278ebec8[Relic].portalindex;
    namespace_a6c33b614364964::portal_spawn("medium" + "_" + index, level.var_6db8e79c25b8c282[index], Relic);
    level utility::flag_set("yp_already_spawned");
    level utility::flag_set("jumppad_ghoul_killed");
    return;
  }

  return;
}

function function_a0b75db68b019070() {
  var_a42d54db43e49122 = utility::getStruct("wb_interact_new");
  level.var_69a556eda12bded2 = zm_quest::function_91f9590e98d57ff6(var_a42d54db43e49122.origin, &function_86f7e4cf076c5c32, &function_cd306dca3ae82f45, "extrasmall");
  level.var_21096994a10739c = [];
}

function function_cd306dca3ae82f45(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_86f7e4cf076c5c32(player) {
  if(level.var_4efcd27b3901f68b && arraycontains(level.var_600538b41630b28d, level.var_4efcd27b3901f68b) && !level utility::flag("wb_b_placed")) {
    var_6f42210e37b79704 = utility::getStruct("r_wb_bear", "targetname");
    level.wb_bear = spawnscriptable("zm_relic_wb", var_6f42210e37b79704.origin, var_6f42210e37b79704.angles);
    level.var_7dc904e792c863da[level.var_7dc904e792c863da.size] = level.wb_bear;
    level utility::flag_set("wb_b_placed");

    foreach(Bottle in level.var_6acf3cf8225c401e) {
      Bottle setscriptablepartstate("vfx", "cover");
      Bottle setscriptablepartstate("model", "on");
    }
  }

  if(level.var_2dcd5e17bdbbdb7b && arraycontains(level.var_600538b41630b28d, level.var_2dcd5e17bdbbdb7b) && !level utility::flag("wb_t_placed")) {
    var_68774b684c76b9c2 = utility::getStruct("r_wb_trial", "targetname");
    level.wb_trial = spawnscriptable("zm_relic_wb", var_68774b684c76b9c2.origin, var_68774b684c76b9c2.angles);
    level.var_7dc904e792c863da[level.var_7dc904e792c863da.size] = level.wb_trial;
    level utility::flag_set("wb_t_placed");

    foreach(Bottle in level.var_6acf3cf8225c401e) {
      Bottle setscriptablepartstate("vfx", "cover");
      Bottle setscriptablepartstate("model", "on");
    }
  }

  wait 2;

  if(isDefined(level.wb_bear) && isDefined(level.wb_trial) && !level utility::flag("wb_pattern")) {
    level.var_9732cf5a56a83abf = arrayrandomize(level.var_7dc904e792c863da);

    foreach(var_3c96080682c1ee6b in level.var_9732cf5a56a83abf) {
      var_3c96080682c1ee6b setscriptablepartstate("model", "broken");
      wait 0.5;
    }

    foreach(var_3c96080682c1ee6b in level.var_9732cf5a56a83abf) {
      var_3c96080682c1ee6b setscriptablepartstate("vfx", "cover");
      var_3c96080682c1ee6b setscriptablepartstate("model", "on");
    }

    level utility::flag_set("wb_pattern");

    if(level.var_69a556eda12bded2) {
      level.var_69a556eda12bded2 freescriptable();
    }
  }
}

function function_ee984edcfb851400(params) {
  level endon(#"game_ended");
  eattacker = params.eattacker;
  smeansofdeath = params.smeansofdeath;
  einflictor = params.einflictor;

  if((isstartstr(self.subclass, "zombie_callisto") || isstartstr(self.subclass, "zombie_callisto_hvt")) && smeansofdeath == "MOD_MELEE" && !level utility::flag("wb_bear_spawned")) {
    ground_pos = utility::drop_to_ground(self.origin, 10);
    level.var_4efcd27b3901f68b = spawnscriptable("zm_relic_wb_spawn", ground_pos);
    level.var_4efcd27b3901f68b setscriptablepartstate("model", "pickup");
    level.var_4efcd27b3901f68b.var_3153badd94ce8a35 = "wb_bear";
    level thread object_cleanup(level.var_4efcd27b3901f68b);
    level.var_4efcd27b3901f68b scriptable::scriptable_addusedcallbackbypart("model", &function_7af7cbc3a0870511);
    level utility::flag_set("wb_bear_spawned");
  }
}

function function_7af7cbc3a0870511(instance, part, state, user, bautouse, usestring) {
  if(instance.var_3153badd94ce8a35 != "wb_bear") {
    return;
  }

  if(instance) {
    instance setscriptablepartstate("model", "hidden", 0);
  }

  player = user;
  level utility::flag_set("wb_bear_pickedup");
  player playsoundtoplayer("fly_zm_item_pickup_generic", player);
  level callback::remove(#"on_ai_killed", &function_ee984edcfb851400);
  level.var_600538b41630b28d[level.var_600538b41630b28d.size] = level.var_4efcd27b3901f68b;
  level.var_4efcd27b3901f68b scriptable::function_369a834929711390("model", &function_7af7cbc3a0870511);
}

function function_9a96a9ec78399bec(params) {
  reward_level = params.var_2fcb72615cb514bd;
  struct = params.struct;
  chest = params.chest;
  var_1fffbca07ddaae4e = utility::getStructArray(struct, "targetname");

  if(chest && var_1fffbca07ddaae4e) {
    switch (var_1fffbca07ddaae4e[0].targetname) {
      case #"hash_3bc67410fd4eaeff":
        var_781ef2dccf57c8ad = chest.origin + (-30, 0, 0);
        break;
      case #"hash_a13dcc7545006505":
        var_781ef2dccf57c8ad = chest.origin + (-30, 0, 0);
        break;
      case #"hash_2a64cb23733b5c97":
        var_781ef2dccf57c8ad = chest.origin + (20, -20, 0);
        break;
      case #"hash_fd0b07d9410a7ee7":
        var_781ef2dccf57c8ad = chest.origin + (0, 30, 0);
        break;
      case #"hash_c337e565ed564158":
        var_781ef2dccf57c8ad = chest.origin + (-10, -30, 0);
        break;
      case #"hash_63938182a8265c4b":
        var_781ef2dccf57c8ad = chest.origin + (-20, -15, 0);
        break;
      case #"hash_cf92e174c93d0480":
        var_781ef2dccf57c8ad = chest.origin + (0, 30, 0);
        break;
      case #"hash_dc44647f705288f1":
        var_781ef2dccf57c8ad = chest.origin + (0, -30, 0);
        break;
      case #"hash_62f3ccf495ca4f3b":
        var_781ef2dccf57c8ad = chest.origin + (25, 0, 0);
        break;
      case #"hash_95d280c5114601e0":
        var_781ef2dccf57c8ad = chest.origin + (15, 20, 0);
        break;
      case #"hash_1f05574be080585d":
        var_781ef2dccf57c8ad = chest.origin + (-30, 0, 0);
        break;
      default:
        break;
    }
  }

  if(reward_level == 3 && !level utility::flag("wb_trial_pickedup") && var_781ef2dccf57c8ad) {
    level.var_2dcd5e17bdbbdb7b = spawnscriptable("zm_relic_wb_spawn", var_781ef2dccf57c8ad);
    level.var_2dcd5e17bdbbdb7b setscriptablepartstate("vfx", "cover");
    level.var_2dcd5e17bdbbdb7b setscriptablepartstate("model", "pickup");
    level.var_2dcd5e17bdbbdb7b.var_3153badd94ce8a35 = "wb_trial";
    level thread object_cleanup(level.var_2dcd5e17bdbbdb7b);
    level.var_2dcd5e17bdbbdb7b scriptable::scriptable_addusedcallbackbypart("model", &function_4b7251f373a5e9);
    level utility::flag_set("wb_trial_spawned");
  }
}

function object_cleanup(scriptable) {
  level endon(#"game_ended");
  wait 90;

  if(isDefined(scriptable) && !level utility::flag("wb_bear_pickedup")) {
    level utility::flag_clear("wb_bear_spawned");
    scriptable freescriptable();
  }

  if(isDefined(scriptable) && !level utility::flag("wb_trial_pickedup")) {
    level utility::flag_clear("wb_trial_spawned");
    scriptable freescriptable();
  }
}

function function_4b7251f373a5e9(instance, part, state, user, bautouse, usestring) {
  if(level.var_2dcd5e17bdbbdb7b.var_3153badd94ce8a35 != "wb_trial") {
    return;
  }

  if(instance) {
    instance setscriptablepartstate("model", "hidden", 0);
  }

  player = user;
  level utility::flag_set("wb_trial_pickedup");
  level.var_600538b41630b28d[level.var_600538b41630b28d.size] = level.var_2dcd5e17bdbbdb7b;
  player playsoundtoplayer("fly_zm_item_pickup_generic", player);
  level.var_2dcd5e17bdbbdb7b scriptable::function_369a834929711390("model", &function_4b7251f373a5e9);
}

function function_c085c351c70cb705(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type == "zm_relic_wb") {
    if(isDefined(level.wb_bear) && isDefined(level.wb_trial)) {
      instance setscriptablepartstate("model", "broken");

      if(!arraycontains(level.var_21096994a10739c, instance)) {
        level.var_21096994a10739c[level.var_21096994a10739c.size] = instance;
      }
    } else {
      instance setscriptablepartstate("model", "broken");
      level.var_6acf3cf8225c401e[level.var_6acf3cf8225c401e.size] = instance;
    }
  }

  if(level.var_21096994a10739c.size == level.var_9732cf5a56a83abf.size) {
    function_d7a697b60611a198();
  }
}

function function_d7a697b60611a198() {
  for(i = 0; i < level.var_21096994a10739c.size; i++) {
    if(level.var_21096994a10739c[i].index == level.var_9732cf5a56a83abf[i].index) {
      level utility::flag_set("bottle_success");
      continue;
    }

    level utility::flag_clear("bottle_success");
    wait 1.5;
    level.var_21096994a10739c = [];

    foreach(Bottle in level.var_9732cf5a56a83abf) {
      Bottle setscriptablepartstate("vfx", "cover");
      Bottle setscriptablepartstate("model", "on");
    }

    break;
  }

  if(level utility::flag("bottle_success")) {
    function_70e1ae35b29a770e();
  }
}

function function_70e1ae35b29a770e() {
  if(!level utility::flag("bottle_puzzle_complete")) {
    Relic = % "relic:sat_zm_firefly_eta_relic";
    index = level.var_c4ffb30e278ebec8[Relic].portalindex;
    namespace_a6c33b614364964::portal_spawn("medium" + "_" + index, level.var_6db8e79c25b8c282[index], Relic);
    level utility::flag_set("yp_already_spawned");
    level utility::flag_set("bottle_puzzle_complete");
    return;
  }

  return;
}

function function_a4a90eec17b7d1a4() {
  level.var_20f294df9f40800b = [];

  if(!level callback::exists("chompy_eats_weapon", &function_b282e7f4388bdd77)) {
    level callback::add("chompy_eats_weapon", &function_b282e7f4388bdd77);
  }
}

function private function_b282e7f4388bdd77(params) {
  rarity = params.weapon_rarity;
  weapon = params.weapon;
  player = params.player;
  var_9e5fbe0f5cf8db21 = zm_utility::get_round_number();

  if(rarity == 0 && level.var_20f294df9f40800b.size == 0) {
    level.var_20f294df9f40800b[level.var_20f294df9f40800b.size] = rarity;
    return;
  }

  if(rarity == 1 && level.var_20f294df9f40800b.size == 1) {
    level.var_20f294df9f40800b[level.var_20f294df9f40800b.size] = rarity;
    return;
  }

  if(rarity == 2 && level.var_20f294df9f40800b.size == 2) {
    level.var_20f294df9f40800b[level.var_20f294df9f40800b.size] = rarity;
    return;
  }

  if(rarity == 3 && level.var_20f294df9f40800b.size == 3) {
    level.var_20f294df9f40800b[level.var_20f294df9f40800b.size] = rarity;
    return;
  }

  if(rarity == 4 && level.var_20f294df9f40800b.size == 4) {
    level.var_20f294df9f40800b[level.var_20f294df9f40800b.size] = rarity;
    return;
  }

  if((weapon.basename == "sat_ww_raygun_mp" || weapon.basename == "sat_ww_raygunmark2_mp") && level.var_20f294df9f40800b.size == 5 && var_9e5fbe0f5cf8db21 >= 40) {
    level.var_20f294df9f40800b[level.var_20f294df9f40800b.size] = rarity;
    function_dcf7341fb538725a();
    return;
  }

  level.var_20f294df9f40800b = [];
  return;
}

function function_dcf7341fb538725a() {
  if(level.var_20f294df9f40800b.size == 6) {
    if(!level utility::flag("chompy_complete")) {
      Relic = % "relic:sat_zm_firefly_mu_relic";
      index = level.var_c4ffb30e278ebec8[Relic].portalindex;
      namespace_a6c33b614364964::portal_spawn("medium" + "_" + index, level.var_6db8e79c25b8c282[index], Relic);
      level utility::flag_set("yp_already_spawned");
      level utility::flag_set("chompy_complete");
    } else {
      return;
    }

    return;
  }

  return;
}

function function_81d4bb35b2d1bc08() {
  var_f631c3f5ed939fd1 = utility::getStructArray("r_tp", "targetname");
  var_f631c3f5ed939fd1 = arrayrandomize(var_f631c3f5ed939fd1);
  var_78341215edf6ff2e = utility::array_random(var_f631c3f5ed939fd1);
  level.var_ca6f076becc7affd = spawnscriptable("zm_relic_telephone", var_78341215edf6ff2e.origin, var_78341215edf6ff2e.angles);
  level.var_ca6f076becc7affd setscriptablepartstate("model", "visible");
  level.var_ca6f076becc7affd setscriptablepartstate("audio", "ringing");
  level.var_6c5301842a5e4b28 = zm_quest::function_91f9590e98d57ff6(level.var_ca6f076becc7affd.origin, &function_ef2f971879be8fd2, &function_83c923b2d4b62342, "small");
}

function function_83c923b2d4b62342(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_ef2f971879be8fd2(player) {
  level endon(#"game_ended");

  if(level.var_6c5301842a5e4b28) {
    level.var_6c5301842a5e4b28 freescriptable();
  }

  level.var_ca6f076becc7affd setscriptablepartstate("audio", "laugh");
  wait 3;

  if(level.var_ca6f076becc7affd) {
    level.var_ca6f076becc7affd setscriptablepartstate("audio", "off");
  }

  waitframe();

  if(level.var_ca6f076becc7affd) {
    level.var_ca6f076becc7affd setscriptablepartstate("model", "hidden");
  }

  level.var_23082479d2ae80e0[level.var_23082479d2ae80e0.size] = 1;

  if(level.var_23082479d2ae80e0.size >= 5) {
    function_bdb31e410d926990();
  }
}

function function_bdb31e410d926990() {
  if(!level utility::flag("all_phones_answered")) {
    Relic = % "relic:sat_zm_firefly_beta_relic";
    index = level.var_c4ffb30e278ebec8[Relic].portalindex;
    namespace_a6c33b614364964::portal_spawn("hard" + "_" + index, level.var_6f3871e3c5318901[index], Relic);
    level utility::flag_set("rp_already_spawned");
    level utility::flag_set("all_phones_answered");
    return;
  }

  return;
}

function function_3541a32ae8984bd3() {
  level endon(#"game_ended");
  level utility::flag_wait_all("zm_quest_initialized", "scriptables_ready");
  waitframe();
  level.var_2b5fa68e6a533218 utility::ent_flag_wait("zm_quest_completed");

  if(level.var_dd5a72f42d9c38e) {
    function_ddce6083b6acdb12();
    return;
  }

  return;
}

function function_ddce6083b6acdb12() {
  if(!level utility::flag("mq_completed_r_60")) {
    wait 5;
    Relic = % "relic:sat_zm_firefly_delta_relic";
    index = level.var_c4ffb30e278ebec8[Relic].portalindex;
    namespace_a6c33b614364964::portal_spawn("hard" + "_" + index, level.var_6f3871e3c5318901[index], Relic);
    level utility::flag_set("rp_already_spawned");
    level utility::flag_set("mq_completed_r_60");
    level.var_dd5a72f42d9c38e = 0;
    level.var_ae96560687cb440 = 1;
    return;
  }

  return;
}

function function_dad117ff59dbc1c4(params) {
  if(level utility::flag("td_challenge_failed") && !level utility::flag_set("td_challenge_success")) {
    level utility::flag_clear("td_challenge_failed");
    return;
  }
}

function function_8ec1e10f24b813d(params) {
  if(level utility::flag("td_challenge_failed")) {
    return;
  }

  foreach(player in level.players) {
    if(player.var_8d1d0d504c72cca3["time_out"]) {
      return;
    }
  }

  level utility::flag_set("td_challenge_success");
  function_74a79e9435d476d8();
}

function function_a3f4a04a648bba74(params) {
  einflictor = params.einflictor;
  eattacker = params.eattacker;
  sweapon = params.sweapon;

  if(isPlayer(eattacker)) {
    if(einflictor.vehiclename == "veh_sat_firefly_pluto" || sweapon.basename == "sat_pluto_dg2") {
      return;
    }

    if(einflictor.classname == "trigger_hurt") {
      return;
    }

    level utility::flag_set("td_challenge_failed");
  }
}

function function_74a79e9435d476d8(vehicle) {
  if(!level utility::flag("tessie_challenge_complete")) {
    Relic = % "relic:sat_zm_firefly_kappa_relic";
    index = level.var_c4ffb30e278ebec8[Relic].portalindex;
    namespace_a6c33b614364964::portal_spawn("hard" + "_" + index, level.var_6f3871e3c5318901[index], Relic);
    level callback::remove(#"on_ai_killed", &function_a3f4a04a648bba74);
    level utility::flag_set("rp_already_spawned");
    level utility::flag_set("tessie_challenge_complete");
    return;
  }

  return;
}

function private function_73c9bcc0bccf708c() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2f>", "<dev string:x3c>", &function_bf7d3598a177d1f3);
  devgui::function_77df7fe7dd273e10();
}

function function_bf7d3598a177d1f3() {
  level utility::flag_set("<dev string:x49>");
  level utility::flag_set("<dev string:x5a>");
  level.var_4efcd27b3901f68b = spawnStruct();
  level.var_2dcd5e17bdbbdb7b = spawnStruct();
  level.var_600538b41630b28d[level.var_600538b41630b28d.size] = level.var_4efcd27b3901f68b;
  level.var_600538b41630b28d[level.var_600538b41630b28d.size] = level.var_2dcd5e17bdbbdb7b;
}

# /