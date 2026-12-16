/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4ceb91afc83c5e1.gsc
*********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\zm_exfil.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_44cd18225e55c2ac;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\pack_a_punch.gsc;
#using scripts\mp\common\equipment\gas_grenade.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\challenges\zombie_challenges.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\challenges\zombie_shared_challenges.gsc;
#using scripts\common\ai;
#using scripts\common\ai\aitypes\zombie_abom\zombie_abom_metabones;
#using scripts\common\callbacks;
#using scripts\common\metabone;
#using scripts\common\powerups;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\equipment;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\mp_agent_damage;

#namespace namespace_1fd313b1d0d63e6b;

function spawn_hvt(var_28556ee6c399d291, var_8598f86bc56156d9, round_difficulty) {
  level endon(#"game_ended");
  round_number = (round_difficulty ?? zm_round_logic::function_c00961f92fc28240()) + 5;
  hvt = undefined;
  var_70a304b26d846d76 = 0.1;
  var_284dd4a2d8657560 = var_28556ee6c399d291 ?? utility::array_random(level.var_8bf06892f4be21c);
  ai_type = function_b3988325430ce242(var_284dd4a2d8657560);
  var_cfdcb332178e0755 = zone_manager::function_837775e52b9d5825();

  while(!isDefined(hvt)) {
    hvt = zone_spawner::spawn_agent(ai_type, {
      #zones: var_cfdcb332178e0755
    });
    waitframe();

    if(hvt) {
      var_804bd022dd245b4a = var_8598f86bc56156d9 ?? &function_881c1283d63accd6;
      hvt callback::add(#"on_ai_killed", var_804bd022dd245b4a);
      hvt zombie_utils::function_b9f07a39b299f9d6(round_number);
      hvt.var_a13bed1ac47e1b2c = 1;
      hvt.no_powerups = 1;
      hvt.var_15598d8e493afe88 = 1;
      hvt.var_772c1d46c61305f8 = 1;
      hvt.var_825b17c932865df = 1;
      hvt.var_7ee152b43c7188e1 = 1;
      hvt.ignore_enemy_count = 1;

      if(hvt.subclass == "zombie_viper_hvt" || hvt.subclass == "zombie_viper") {
        hvt.var_c3746c711044489d = 1;
      }

      return hvt;
    }

    wait var_70a304b26d846d76;
  }
}

function function_881c1283d63accd6(params) {
  level utility::flag_set("echo_challenge_complete");
}

function function_d3a5a539b3bb20e1() {
  while(!getdvarint(@ "hash_18098f3d9168a1cb", 0)) {
    wait 1;
  }

  level utility::flag_wait("<dev string:x24>");
  zm_round_spawning::function_b1aacaee86092345(1, "<dev string:x36>");

  while(true) {
    var_7654d704b9415bab = function_69c35de57141be08();
    var_7654d704b9415bab waittill(#"death");
    wait 30;
  }
}

function function_4af0d452f670d77b() {
  level endon(#"game_ended");
  boss = spawn_hvt("zombie_ghoul_hvt_echo", &function_f11715a475963b16, 40);
  boss callback::add(#"on_ai_killed", &function_14846c33c42e3fa1);
  function_4dfb202240ea2d44(#"hash_acacfa10b880f9c0");
  level.var_9c0d12c8f8edeb3d = "t10_cin_zm_vig_plr_dth_zmb_solo_01_global";
  level.var_528647642745abab = spawnStruct();
  level.var_528647642745abab.origin = (46504, -354, 12);
  level.var_528647642745abab.angles = (0, 0, 0);
  level thread function_722953bfc26da496();
  level thread function_96d329e01ffc873(boss);
  level utility::flag_wait("echo_challenge_complete");
  level.var_9c0d12c8f8edeb3d = undefined;
  level.var_528647642745abab = undefined;

  foreach(player in level.players) {
    player notify(#"cleanup_doppelgas_ai");
  }

  function_54207e09f68a2299(boss);
  wait 3;

  if(level.var_f55a0f728c0b515f) {
    zm_round_spawning::function_b1aacaee86092345(1, "last hvt killed");
    zm_round_spawning::function_b1aacaee86092345(0, "echo_boss_fight_adds");
    level thread function_efe34afb95b8c847();
    return;
  }

  zm_round_spawning::function_b1aacaee86092345(0, "echo_boss_fight_adds");
  zm_round_logic::function_895fdc21ab019efe();
  function_15973947e8d92140();
}

function function_722953bfc26da496() {
  while(!level utility::flag("echo_challenge_complete")) {
    foreach(player in level.players) {
      if(isalive(player)) {
        function_69c35de57141be08(player);
      }
    }

    wait 30;
  }
}

function private function_f11715a475963b16(params) {
  function_d690ddb7282b79d6();
  level utility::flag_set("echo_challenge_complete");
}

function function_d690ddb7282b79d6() {
  level.var_592e0ef82d974fe7++;

  iprintlnbold("<dev string:x43>" + level.var_592e0ef82d974fe7 + "<dev string:x5f>" + level.var_bcdcacffcfacfe95 + "<dev string:x61>");

  if(level.var_592e0ef82d974fe7 >= level.var_bcdcacffcfacfe95) {
    level.var_cf5927ac4c367a67 = 0;
    level.var_f55a0f728c0b515f = 1;

    iprintlnbold("<dev string:x63>");
  }
}

function private function_efe34afb95b8c847() {
  level endon(#"game_ended");
  function_4dfb202240ea2d44(#"hash_fa9503c32f7104a4");
  wait 5;

  foreach(player in level.players) {
    if(isalive(player)) {
      player zm_exfil::function_8f261015e4f861ae(1);
    }
  }

  level callback::callback("zm_exfil_success");

  foreach(player in level.players) {
    if(isalive(player)) {
      level utility::delaythreadendon(0.25, "disconnect", &game_utility::fadetoblackforplayerkeepui, player, 0, 0.25);
    }
  }

  wait 0.5;
  level.var_41e82ca9c2b4c55a = 1;
  level thread namespace_2c0a06b7d96890b6::endgame(getDvar(@ "scr_force_team", "allies"), game["end_reason"]["objective_completed"]);
}

function private function_15973947e8d92140() {
  foreach(player in level.players) {
    if(!isalive(player)) {
      continue;
    }

    v_origin = player.origin;
    var_3aec6088d4adb19 = getrandomnavpoints(v_origin, 200, 3);

    foreach(var_5fb4fe43f49ba675 in var_3aec6088d4adb19) {
      level thread powerups::powerup_drop("bonus_points_team", var_5fb4fe43f49ba675 + (0, 0, 10), undefined, undefined, "quest");
    }

    weapon = player getcurrentweapon();

    if(!isDefined(weapon) || weapon == level.weaponnone) {
      continue;
    }

    if(randomint(2) == 0) {
      if(player pack_a_punch::can_pap(weapon)) {
        var_d4c351a28cb71463 = player pack_a_punch::get_pap_level(weapon);

        if(var_d4c351a28cb71463 < 3) {
          var_ea77b73fc54f0a79 = var_d4c351a28cb71463 + 1;
          player pack_a_punch::pap_weapon(weapon, var_d4c351a28cb71463, undefined, undefined, undefined, undefined, undefined, var_ea77b73fc54f0a79);
          continue;
        }
      }

      player function_8cb236deb28cfac9(weapon);
      continue;
    }

    if(!player function_8cb236deb28cfac9(weapon)) {
      if(player pack_a_punch::can_pap(weapon)) {
        var_d4c351a28cb71463 = player pack_a_punch::get_pap_level(weapon);

        if(var_d4c351a28cb71463 < 3) {
          var_ea77b73fc54f0a79 = var_d4c351a28cb71463 + 1;
          player pack_a_punch::pap_weapon(weapon, var_d4c351a28cb71463, undefined, undefined, undefined, undefined, undefined, var_ea77b73fc54f0a79);
        }
      }
    }
  }
}

function private function_8cb236deb28cfac9(weapon) {
  if(weapon::isfistweapon(weapon) || weapon::iskillstreakweapon(weapon) || weapon::iswonderweapon(weapon)) {
    return false;
  }

  rarity = item_weapon::function_fb81bd2fe070faa6(weapon);

  if(rarity >= 4) {
    return false;
  }

  var_7c0d29caa7b948c6 = rarity + 1;
  item_weapon::function_40e1cbd0e1f47d1a(weapon, var_7c0d29caa7b948c6);
  return true;
}

function function_1682ed43380d6452() {
  utility::flag_wait("equipment_initialized");
  equipment_mp::registercallback("equip_gas_grenade_doppelgas", "onPlayerDamaged", &function_44f3167d0cb50b02);

  if(!isDefined(level.var_351191d92d73dbf9)) {
    level.var_351191d92d73dbf9 = [];
  }

  level.var_351191d92d73dbf9["doppelgas"] = &function_ee565b9345d41bc5;
}

function private function_69c35de57141be08(player) {
  level endon(#"game_ended");
  round_number = zm_round_logic::function_c00961f92fc28240();
  var_52c0369e7d25a237 = 0.1;
  ai_type = function_b3988325430ce242("zombie_ghoul");
  var_cfdcb332178e0755 = zone_manager::function_837775e52b9d5825();
  var_7654d704b9415bab = undefined;

  while(!isDefined(var_7654d704b9415bab)) {
    var_7654d704b9415bab = zone_spawner::spawn_agent(ai_type, {
      #zones: var_cfdcb332178e0755
    });
    waitframe();

    if(var_7654d704b9415bab) {
      var_7654d704b9415bab zombie_utils::function_b9f07a39b299f9d6(round_number);
      var_7654d704b9415bab.var_a13bed1ac47e1b2c = 1;
      var_7654d704b9415bab.no_powerups = 1;
      var_7654d704b9415bab.var_15598d8e493afe88 = 1;
      var_7654d704b9415bab.var_772c1d46c61305f8 = 1;
      var_7654d704b9415bab.var_825b17c932865df = 1;
      var_7654d704b9415bab.ignore_enemy_count = 1;
      var_7654d704b9415bab.forceannihilate = 1;
      var_7654d704b9415bab ai::function_38dbe69f03da5207(1000);
      var_7654d704b9415bab thread function_7eceb02483edd008(player);
      return var_7654d704b9415bab;
    }

    wait var_52c0369e7d25a237;
  }
}

function private function_7eceb02483edd008(player) {
  self endon(#"death");

  if(isDefined(player)) {
    zombie_utils::function_943c4490a2b966c8(player, "zm_echo_boss");
  }

  while(true) {
    if(isPlayer(self.enemy)) {
      n_distance = distancesquared(self.origin, self.enemy.origin);

      if(n_distance < 4096) {
        grenade = namespace_9d8e359c3b1041e5::launchgrenadesharedfunc(level.equipment.table["equip_gas_grenade_doppelgas"].objweapon, self.origin, (0, 0, 0));

        if(grenade) {
          grenade detonate();
        }

        self dodamage(self.maxhealth, self.origin);
      }
    }

    waitframe();
  }
}

function private function_44f3167d0cb50b02(data) {
  bundle = level.equipment.table["equip_gas_grenade_doppelgas"].bundle;

  if(!bundle) {
    return;
  }

  data.victim endon(#"death_or_disconnect");

  if(data.victim.var_4d71b356f97bb810) {
    return;
  }

  data.victim.var_4d71b356f97bb810 = 1;
  thread gas_grenade::gas_onplayerdamaged(data);
  data.victim thread gas_grenade::gas_applyblur(bundle);
  data.victim thread function_cd53009b9482ddfe();
  data.victim thread utility::delay_notify(30, "cleanup_doppelgas_ai");
  data.victim thread utility::delaythread(30, &gas_grenade::gas_clearblur);
  data.victim thread function_ec27e3b9bd1e0cb9();
}

function private function_ec27e3b9bd1e0cb9() {
  self endon(#"death_or_disconnect");
  self waittill(#"cleanup_doppelgas_ai");
  self.var_4d71b356f97bb810 = 0;
}

function private function_cd53009b9482ddfe() {
  self endon(#"death_or_disconnect");
  ai_type = function_b3988325430ce242("zombie_amalgam");
  var_7654d704b9415bab = undefined;

  while(!isDefined(var_7654d704b9415bab)) {
    spawn_pos = undefined;

    while(!spawn_pos) {
      var_e3bd7217410a2bdf = self.origin;
      spawn_pos = getrandomnavpoint(var_e3bd7217410a2bdf, 512);
      spawn_angles = anglesToForward(self.angles) * -1;
      waitframe();
    }

    var_7654d704b9415bab = agent_manager::spawn_agent(ai_type, spawn_pos, spawn_angles);
    waitframe();

    if(var_7654d704b9415bab) {
      var_7654d704b9415bab.var_7f06e54684fec633 = 1;
      var_7654d704b9415bab zombie_utils::function_b9f07a39b299f9d6(1);
      var_7654d704b9415bab.var_a13bed1ac47e1b2c = 1;
      var_7654d704b9415bab.no_powerups = 1;
      var_7654d704b9415bab.var_15598d8e493afe88 = 1;
      var_7654d704b9415bab.var_772c1d46c61305f8 = 1;
      var_7654d704b9415bab.var_825b17c932865df = 1;
      var_7654d704b9415bab.ignore_enemy_count = 1;
      var_7654d704b9415bab.forceannihilate = 1;
      var_7654d704b9415bab ai::function_38dbe69f03da5207(100);
      var_7654d704b9415bab setCanDamage(0);
      var_7654d704b9415bab zombie_utils::function_943c4490a2b966c8(self);

      foreach(player in level.players) {
        if(self != player) {
          var_7654d704b9415bab function_2194b5587d448a83(player);
        }
      }

      var_7654d704b9415bab thread function_59ccd718d7f1f691(self);
      continue;
    }

    wait 0.1;
  }

  thread function_95dcbf49de7392bf(var_7654d704b9415bab);
}

function private function_2194b5587d448a83(player) {
  if(!isDefined(self.var_750b739083708e95)) {
    self.var_750b739083708e95 = [];
  }

  foreach(var_38a11d6eccc18f1a in self.var_750b739083708e95) {
    if(var_38a11d6eccc18f1a == player) {
      return;
    }
  }

  self hidefromplayer(player, 1);
  self.var_750b739083708e95[self.var_750b739083708e95.size] = player;
}

function private function_bd3a27ec30188ec9() {
  if(!isDefined(self.var_750b739083708e95)) {
    return;
  }

  foreach(player in self.var_750b739083708e95) {
    if(isDefined(player)) {
      self showtoplayer(player);
    }
  }

  self.var_750b739083708e95 = undefined;
}

function function_95dcbf49de7392bf(var_7654d704b9415bab) {
  var_7654d704b9415bab endon(#"death");
  self waittill(#"cleanup_doppelgas_ai");
  var_7654d704b9415bab function_bd3a27ec30188ec9();
  var_7654d704b9415bab setCanDamage(1);
  var_7654d704b9415bab dodamage(var_7654d704b9415bab.maxhealth, var_7654d704b9415bab.origin);
}

function private function_59ccd718d7f1f691(var_a72078e89f0d96a5) {
  self endon(#"death");

  while(true) {
    level waittill(#"connected", player);

    if(player != var_a72078e89f0d96a5) {
      function_2194b5587d448a83(player);
    }
  }
}

function private function_ee565b9345d41bc5(einflictor, eattacker, idamage, idflags, smeansofdeath, objweapon, vpoint, vdir, shitloc, psoffsettime) {
  if(einflictor.var_7f06e54684fec633 || eattacker.var_7f06e54684fec633) {
    idamage = 0;
  }

  return idamage;
}

function function_bea07082371b1620() {
  level endon(#"game_ended");
  function_1cbd2cb2cfc8e2ec();
  boss = spawn_hvt("zombie_abom_hvt_echo", &function_2498eb3738db3cde, 35);
  boss callback::add(#"on_ai_killed", &function_14846c33c42e3fa1);
  function_4dfb202240ea2d44(#"hash_5821b81618cecd24");
  level.var_9c0d12c8f8edeb3d = "t10_cin_zm_vig_plr_dth_zmb_solo_01_global";
  level.var_528647642745abab = spawnStruct();
  level.var_528647642745abab.origin = (46504, -354, 12);
  level.var_528647642745abab.angles = (0, 0, 0);
  level.echo_abom_boss = boss;
  boss thread function_36240c70538f1d79();
  boss thread zombie_utils::function_a8ce00e0448cb6f0("sprint", "echo_abom_boss", 31);
  boss thread function_18f10fc17a56ac17();
  utility::registersharedfunc(#"zombie", #"hash_9390d4bfb2b44ab2", &function_e20ef6cd4da8f279);

  foreach(player in level.players) {
    if(isalive(player)) {
      player thread function_6d5b2c1d7244a063();
    }
  }

  level thread function_c8c792d605818cff();
  level thread function_96d329e01ffc873(boss);
  level thread function_c80ab9c82c6d630b();
  level utility::flag_wait("echo_challenge_complete");
  level.var_9c0d12c8f8edeb3d = undefined;
  level.var_528647642745abab = undefined;
  level.echo_abom_boss = undefined;
  function_54207e09f68a2299(boss);
  wait 3;

  if(level.var_f55a0f728c0b515f) {
    zm_round_spawning::function_b1aacaee86092345(1, "last hvt killed");
    level thread function_efe34afb95b8c847();
    return;
  }

  zm_round_spawning::function_b1aacaee86092345(0, "echo_boss_fight_adds");
  zm_round_logic::function_895fdc21ab019efe();
  function_15973947e8d92140();
}

function private function_2498eb3738db3cde(params) {
  function_d690ddb7282b79d6();
  level utility::flag_set("echo_challenge_complete");
}

function private function_1cbd2cb2cfc8e2ec() {
  level.var_6e43b5a06b57d4e = [];
  level.var_6e43b5a06b57d4e["specialty_quickrevive"] = % "itemspawnentry:zm_t10_item_perk_quickrevive";
  level.var_6e43b5a06b57d4e["specialty_m_mod"] = % "hash_342cb8b7ada6857d";
  level.var_6e43b5a06b57d4e["specialty_staminup"] = % "itemspawnentry:zm_t10_item_perk_staminup";
  level.var_6e43b5a06b57d4e["specialty_d_mod"] = % "itemspawnentry:zm_t10_item_perk_d_mod";
  level.var_6e43b5a06b57d4e["specialty_phd_flopper"] = % "hash_35bfcd79fa72f41a";
  level.var_6e43b5a06b57d4e["specialty_elemental_pop"] = % "itemspawnentry:zm_t10_item_perk_elementalpop";
  level.var_6e43b5a06b57d4e["specialty_death_perception"] = % "itemspawnentry:zm_t10_item_perk_death_perception";
  level.var_6e43b5a06b57d4e["specialty_deadshot"] = % "itemspawnentry:zm_t10_item_perk_deadshot";
  level.var_6e43b5a06b57d4e["specialty_juggernog"] = % "itemspawnentry:zm_t10_item_perk_juggernog";
  level.var_6e43b5a06b57d4e["specialty_vulture_aid"] = % "itemspawnentry:zm_t10_item_perk_vulture_aid";
  level.var_6e43b5a06b57d4e["specialty_speedcola"] = % "itemspawnentry:zm_t10_item_perk_speedcola";
  level.var_6e43b5a06b57d4e["specialty_w_mod"] = % "hash_52bfc7ae674793a6";
}

function private function_36240c70538f1d79() {
  self endon(#"death");
  var_32ea995abcda89f9 = zombie_abom_metabones::function_b8c9b0522d56f2a8(self);

  foreach(var_cc62445e986357e6 in var_32ea995abcda89f9) {
    metabone::function_13685edc76d22c67(var_cc62445e986357e6, self.maxhealth, "open");
  }
}

function private function_18f10fc17a56ac17() {
  self endon(#"death");
  self.var_13e66d0ca35a9595 = [];

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, objweapon);

    if(!isDefined(objweapon)) {
      continue;
    }

    if(!isDefined(self.var_13e66d0ca35a9595[objweapon.basename])) {
      self.var_13e66d0ca35a9595[objweapon.basename] = spawnStruct();
      self.var_13e66d0ca35a9595[objweapon.basename].count = 1;
      continue;
    }

    self.var_13e66d0ca35a9595[objweapon.basename].count = min(100, self.var_13e66d0ca35a9595[objweapon.basename].count + 1);

    foreach(weap_name, weapon in self.var_13e66d0ca35a9595) {
      if(weap_name != objweapon.basename) {
        weapon.count = max(0, weapon.count - 2);
      }
    }
  }
}

function private function_e20ef6cd4da8f279(dmg_struct) {
  idamage = dmg_struct.idamage;
  player = dmg_struct.eattacker;

  if(!isPlayer(player) || !isDefined(level.echo_abom_boss) || self != level.echo_abom_boss) {
    return idamage;
  }

  weapon = player getcurrentweapon();
  var_5447836cc5a983ea = weapon.basename;

  if(isDefined(level.echo_abom_boss.var_13e66d0ca35a9595[var_5447836cc5a983ea])) {
    new_damage = max(0, int((100 - level.echo_abom_boss.var_13e66d0ca35a9595[var_5447836cc5a983ea].count) * 0.01 * idamage));
    return new_damage;
  }

  return idamage;
}

function private function_6d5b2c1d7244a063() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(!level utility::flag("echo_challenge_complete")) {
    utility::ent_flag_wait("abom_bull_charge_hit");

    if(!self.inlaststand) {
      keys = getarraykeys(level._custom_perks);

      foreach(key in keys) {
        if(zombie_perks::has_perk(key) && !zombie_perks::function_b8960d650787a048(key)) {
          zombie_perks::take_perk(key);

          if(isDefined(level.var_6e43b5a06b57d4e[key])) {
            function_e4092c26edae2972(level.var_6e43b5a06b57d4e[key]);
          }
        }

        waitframe();
      }
    }

    utility::function_adae3a467e19ce3("abom_bull_charge_hit");
  }
}

function private function_e4092c26edae2972(var_2f43168b814290d2) {
  var_5e333b71b321925f = getscriptbundle(var_2f43168b814290d2);
  spawnoptions = common_item::function_b5f9898fe07a29f9(self);
  common_item::function_61c2c0251e742ffd(var_5e333b71b321925f, undefined, spawnoptions);
}

function private function_c8c792d605818cff() {
  level endon(#"game_ended");

  while(!level utility::flag("echo_challenge_complete")) {
    level waittill(#"connected", player);
    player thread function_6d5b2c1d7244a063();
  }
}

function private function_c80ab9c82c6d630b() {
  level.var_2bb97d7a00c8fda2 = [];
  callback::add(#"on_ai_killed", &function_997dd2ee888fcab0);
}

function private function_997dd2ee888fcab0(sparams) {
  if(!isDefined(level.echo_abom_boss)) {
    return;
  }

  if(!isagent(self)) {
    return;
  }

  if(self == level.echo_abom_boss) {
    return;
  }

  player = sparams.eattacker;

  if(!isPlayer(player)) {
    return;
  }

  if(randomint(100) >= 30) {
    return;
  }

  kill_weapon = sparams.sweapon;

  if(!isDefined(kill_weapon) || kill_weapon == level.weaponnone) {
    return;
  }

  n_rarity = player item_weapon::function_fb81bd2fe070faa6(kill_weapon);
  n_rarity = int(clamp(n_rarity, 0, 4));
  var_951c89546ec50477 = player pack_a_punch::get_pap_level(kill_weapon);
  var_9093d06b0f284ea = utility::array_random(["ar", "smg", "lmg", "sh", "sn", "dm", "pi"]);
  weapon_list = level.var_feed53d8447f7479[var_9093d06b0f284ea][n_rarity];

  if(!isDefined(weapon_list)) {
    return;
  }

  if(level.var_2bb97d7a00c8fda2.size >= 10) {
    oldest = level.var_2bb97d7a00c8fda2[0];

    if(isDefined(oldest)) {
      oldest freescriptable();
    }

    level.var_2bb97d7a00c8fda2 = arrayremove(level.var_2bb97d7a00c8fda2, oldest);
  }

  v_origin = self.origin;
  v_angles = self.angles ?? (0, 0, 0);
  spawn_options = common_item::function_65c7b093a7001815(v_origin, v_angles);
  spawn_options.var_545526f5ef64607 = var_951c89546ec50477;
  var_4569d8ac7cda047d = undefined;

  if(var_951c89546ec50477 > 0) {
    var_5d69f10cfff88c93 = common_item::function_e36125b8d87d8baf(weapon_list, 1);

    if(isDefined(var_5d69f10cfff88c93) && var_5d69f10cfff88c93.size > 0) {
      item_bundle = getscriptbundle(var_5d69f10cfff88c93[0]);

      if(isDefined(item_bundle)) {
        var_619aa3791b99968c = item_weapon::function_477bf1207c6672a5(item_bundle, spawn_options);

        if(isDefined(var_619aa3791b99968c)) {
          spawn_options.weapon = player pack_a_punch::function_e190a315803e2870(var_619aa3791b99968c, var_951c89546ec50477);
        }

        spawned = level common_item::function_61c2c0251e742ffd(item_bundle, undefined, spawn_options);
        var_4569d8ac7cda047d = isDefined(spawned) ? isarray(spawned) ? spawned : [spawned] : undefined;
      }
    }
  }

  if(!isDefined(var_4569d8ac7cda047d)) {
    spawn_options.weapon = undefined;
    var_4569d8ac7cda047d = level common_item::function_38cde6a6acb68ea6(weapon_list, 1, spawn_options);
  }

  if(isDefined(var_4569d8ac7cda047d)) {
    level.var_2bb97d7a00c8fda2[level.var_2bb97d7a00c8fda2.size] = var_4569d8ac7cda047d[0];
  }
}

function function_ce9bdad8e5c6360b() {
  level endon(#"game_ended");
  utility::add_fx("echo_amalgam_leach_tether", "vfx_sat_gameplay_zm_battle_tethering_variant_beam_green");
  boss = spawn_hvt("zombie_amalgam_hvt_echo", &function_6d9bd22a76070971, 40);
  boss callback::add(#"on_ai_killed", &function_14846c33c42e3fa1);
  function_4dfb202240ea2d44(#"hash_4f78ff01b67b142b");
  level.var_9c0d12c8f8edeb3d = "t10_cin_zm_vig_plr_dth_zmb_solo_01_global";
  level.var_528647642745abab = spawnStruct();
  level.var_528647642745abab.origin = (46504, -354, 12);
  level.var_528647642745abab.angles = (0, 0, 0);
  level.var_581e7d08b1f0633a = boss;
  utility::registersharedfunc(#"zombie", #"hash_9390d4bfb2b44ab2", &function_5396b903cf3fb08a);
  boss thread function_3c611096c2914aef();
  level thread function_96d329e01ffc873(boss);
  level utility::flag_wait("echo_challenge_complete");
  level.var_9c0d12c8f8edeb3d = undefined;
  level.var_528647642745abab = undefined;
  level.var_581e7d08b1f0633a = undefined;
  function_54207e09f68a2299(boss);
  wait 3;

  if(level.var_f55a0f728c0b515f) {
    zm_round_spawning::function_b1aacaee86092345(1, "last hvt killed");
    zm_round_spawning::function_b1aacaee86092345(0, "echo_boss_fight_adds");
    level thread function_efe34afb95b8c847();
    return;
  }

  zm_round_spawning::function_b1aacaee86092345(0, "echo_boss_fight_adds");
  zm_round_logic::function_895fdc21ab019efe();
  function_15973947e8d92140();
}

function private function_6d9bd22a76070971(params) {
  function_d690ddb7282b79d6();
  level utility::flag_set("echo_challenge_complete");
}

function private function_5396b903cf3fb08a(dmg_struct) {
  idamage = dmg_struct.idamage;
  player = dmg_struct.eattacker;

  if(!isPlayer(player) || !isDefined(level.var_581e7d08b1f0633a) || self != level.var_581e7d08b1f0633a) {
    return idamage;
  }

  if(function_73194a7d5c7769d1(dmg_struct.smeansofdeath)) {
    return int(idamage * 3);
  }

  return int(idamage * 0.2);
}

function private function_73194a7d5c7769d1(smeansofdeath) {
  switch (smeansofdeath) {
    case #"hash_1f00b716e2ac2e39":
    case #"hash_2966293823fb0656":
    case #"hash_2da6932bf991d10e":
    case #"hash_4bcded952fe44aeb":
    case #"hash_63c3623e159b1e83":
    case #"hash_9f8e4c1b4346dc4c":
    case #"hash_a26b8b3a83d4daae":
    case #"hash_ae0707fb5f8f9655":
    case #"hash_d8646db4e6ee3658":
      return 1;
    default:
      return 0;
  }
}

function private function_3c611096c2914aef() {
  self endon(#"death");
  level endon(#"game_ended");
  self.var_688b50fd908d9a69 = [];

  while(true) {
    a_zombies = zm_round_spawning::function_45bd2c072cb4631a();
    var_ce198bb8d19670cb = [];

    foreach(zombie in a_zombies) {
      if(!isalive(zombie) || zombie == self) {
        continue;
      }

      if(distancesquared(self.origin, zombie.origin) > 262144) {
        continue;
      }

      var_ce198bb8d19670cb[var_ce198bb8d19670cb.size] = zombie;

      if(var_ce198bb8d19670cb.size >= 5) {
        break;
      }
    }

    function_6eb9757517b1114f(var_ce198bb8d19670cb);

    foreach(zombie in var_ce198bb8d19670cb) {
      if(!isalive(zombie)) {
        continue;
      }

      function_80fcaa92e40419ea(zombie);
      var_8435a177e18f5f2d = 50;
      var_d6cba6380eaa5e0e = function_d7d108abd83e878d(zombie);

      if(var_d6cba6380eaa5e0e) {
        var_8435a177e18f5f2d = 50000;
      }

      var_cadb474508a30085 = min(var_8435a177e18f5f2d, zombie.health);

      if(var_cadb474508a30085 > 0) {
        zombie dodamage(var_cadb474508a30085, zombie.origin);
        function_7f1c5fee93c0de66(zombie, var_cadb474508a30085);

        if(var_d6cba6380eaa5e0e) {
          new_damage = var_cadb474508a30085 * 1000;
          self dodamage(new_damage, self.origin);
          function_7f1c5fee93c0de66(self, new_damage);
          continue;
        }

        self.health = min(self.maxhealth, self.health + var_cadb474508a30085);
      }
    }

    wait 2;
  }
}

function private function_80fcaa92e40419ea(zombie) {
  foreach(var_b4ed6962472eaca6 in self.var_688b50fd908d9a69) {
    if(var_b4ed6962472eaca6.zombie == zombie) {
      return;
    }
  }

  fx = playfxontagsbetweenclients(utility::getfx("echo_amalgam_leach_tether"), self, "j_spine4", zombie, "j_spine4");

  if(isDefined(fx)) {
    var_b4ed6962472eaca6 = {
      #zombie: zombie, #beam: fx
    };
    self.var_688b50fd908d9a69[self.var_688b50fd908d9a69.size] = var_b4ed6962472eaca6;
    zombie.var_a73bef107de8fc7a = fx;
    zombie callback::add(#"on_ai_killed", &function_f3f169ef1d8dc7e6);
  }
}

function private function_6eb9757517b1114f(var_de8805294d1db6b2) {
  var_8b795876390541a8 = [];

  foreach(var_b4ed6962472eaca6 in self.var_688b50fd908d9a69) {
    var_29ab0f4ac7126c8c = 0;

    foreach(zombie in var_de8805294d1db6b2) {
      if(var_b4ed6962472eaca6.zombie == zombie && isalive(zombie)) {
        var_29ab0f4ac7126c8c = 1;
        break;
      }
    }

    if(!var_29ab0f4ac7126c8c) {
      if(isDefined(var_b4ed6962472eaca6.beam)) {
        var_b4ed6962472eaca6.beam delete();
      }

      var_8b795876390541a8[var_8b795876390541a8.size] = var_b4ed6962472eaca6;
    }
  }

  foreach(var_b4ed6962472eaca6 in var_8b795876390541a8) {
    self.var_688b50fd908d9a69 = arrayremove(self.var_688b50fd908d9a69, var_b4ed6962472eaca6);

    if(var_b4ed6962472eaca6.zombie callback::exists(#"on_ai_killed", &function_f3f169ef1d8dc7e6)) {
      var_b4ed6962472eaca6.zombie callback::remove(#"on_ai_killed", &function_f3f169ef1d8dc7e6);
    }
  }
}

function private function_f3f169ef1d8dc7e6(params) {
  if(isDefined(self.var_a73bef107de8fc7a)) {
    self.var_a73bef107de8fc7a delete();
    self.var_a73bef107de8fc7a = undefined;
  }

  if(isDefined(level.var_581e7d08b1f0633a) && isDefined(level.var_581e7d08b1f0633a.var_688b50fd908d9a69)) {
    var_8b795876390541a8 = [];

    foreach(var_b4ed6962472eaca6 in level.var_581e7d08b1f0633a.var_688b50fd908d9a69) {
      if(var_b4ed6962472eaca6.zombie == self) {
        var_8b795876390541a8[var_8b795876390541a8.size] = var_b4ed6962472eaca6;
      }
    }

    foreach(var_b4ed6962472eaca6 in var_8b795876390541a8) {
      level.var_581e7d08b1f0633a.var_688b50fd908d9a69 = arrayremove(level.var_581e7d08b1f0633a.var_688b50fd908d9a69, var_b4ed6962472eaca6);
    }
  }
}

function private function_7f1c5fee93c0de66(target, n_damage) {
  var_5fb4fe43f49ba675 = target.origin + (0, 0, 40);

  foreach(player in level.players) {
    if(isalive(player)) {
      mp_agent_damage::function_eb8ba16055d6da7c(player, target, "none", "MOD_UNKNOWN", undefined, n_damage, var_5fb4fe43f49ba675, 0, undefined, 0, 0, 1);
    }
  }
}

function private function_d7d108abd83e878d(zombie) {
  if(zombie utility::ent_flag("cryofreeze_active")) {
    return true;
  }

  if(zombie utility::ent_flag("frost_blast_active")) {
    return true;
  }

  if(zombie utility::ent_flag("deadwire_stunned")) {
    return true;
  }

  if(zombie utility::ent_flag("napalm_burned")) {
    return true;
  }

  if(zombie utility::ent_flag("burned")) {
    return true;
  }

  if(zombie utility::ent_flag("poisoned")) {
    return true;
  }

  return false;
}

function private function_14846c33c42e3fa1(params) {
  additionaleventparams = [];
  additionaleventparams[#"zm_zombie_type_bitfield"] = namespace_b433f9a6ab521c93::function_f603dd218dbf4618(self);
  wait 1;

  foreach(player in level.players) {
    if(player != params.eattacker) {
      player namespace_b645faa035c740a7::function_8c4b87e9914a3388(#"none", additionaleventparams);
    }
  }

  if(self && callback::exists(#"on_ai_killed", &function_14846c33c42e3fa1)) {
    callback::remove(#"on_ai_killed", &function_14846c33c42e3fa1);
  }
}

function private function_4dfb202240ea2d44(var_4395d57e1f7a2a0a) {
  foreach(player in level.players) {
    player thread hud_message::showsplash(var_4395d57e1f7a2a0a);
  }
}

function private function_54207e09f68a2299(boss) {
  zombies = getaiarray(zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in zombies) {
    if(!isalive(zombie)) {
      continue;
    }

    if(zombie == boss) {
      continue;
    }

    if(zombie.magic_bullet_shield || zombie.damageshield) {
      zombie utility::callsharedfunc(#"ai", #"hash_c649178f35fe47cf");
    }

    zombie.var_a13bed1ac47e1b2c = 1;
    zombie.nocorpse = 1;
    zombie.var_b6fba264632f0984 = "echo_boss_fight_cleanup";
    zombie kill();
    waitframe();
  }
}

function function_96d329e01ffc873(boss) {
  boss endon(#"death");
  level endon(#"game_ended");
  zm_round_spawning::function_b1aacaee86092345(1, "echo_boss_fight_adds");
  var_92e11d2a535fb27 = ["zombie_base", "zombie_base_armored_heavy"];
  var_e610117008422e92 = [50, 50];

  while(true) {
    player_count = function_91a5223cfd542a71();
    var_71d09aa122ad036a = function_e31820655d0f700(player_count);
    var_cd419efa35900d63 = function_67e38b2a35159ad2(player_count);

    for(i = 0; i < var_71d09aa122ad036a; i++) {
      while(zm_utility::function_cf67225ad7a03071() >= 35) {
        waitframe();
      }

      subclass = utility::random_weighted(var_92e11d2a535fb27, var_e610117008422e92);
      var_395649a1ecde9e39 = zone_spawner::function_20c574a6ba7cc5c6(["zone_boss_arena"], subclass);

      if(!isDefined(var_395649a1ecde9e39) || var_395649a1ecde9e39.size == 0) {
        waitframe();
        continue;
      }

      spawn_loc = utility::array_random(var_395649a1ecde9e39);
      ai_type = function_b3988325430ce242(subclass);
      zombie = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(ai_type, spawn_loc.origin, spawn_loc.angles, zm_utility::function_bd2c15d9f0354e97());

      if(isDefined(zombie)) {
        zombie thread zone_spawner::function_ce10e453e7f7bb8e(spawn_loc);
        zombie zombie_utils::function_b9f07a39b299f9d6(30, 1, 1);
        zombie.no_powerups = 1;
        zombie.var_825b17c932865df = 1;
        zombie.var_772c1d46c61305f8 = 1;
        zombie.var_15598d8e493afe88 = 1;
      }

      waitframe();
    }

    wait var_cd419efa35900d63;
  }
}

function private function_91a5223cfd542a71() {
  count = 0;

  foreach(player in level.players) {
    if(zm_utility::function_de1e44f3eebff7d(player)) {
      count++;
    }
  }

  return count;
}

function private function_e31820655d0f700(player_count) {
  var_c7119cb0f9f0fe4b = [20, 24, 28, 32];
  return var_c7119cb0f9f0fe4b[int(clamp(player_count - 1, 0, 3))];
}

function private function_67e38b2a35159ad2(player_count) {
  var_b3a0406e5f107645 = [30, 15, 15, 15];
  return var_b3a0406e5f107645[int(clamp(player_count - 1, 0, 3))];
}