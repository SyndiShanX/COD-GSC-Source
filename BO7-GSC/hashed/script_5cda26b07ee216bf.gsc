/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5cda26b07ee216bf.gsc
**********************************************/

#using script_14f857806c1ea0cc;
#using script_16ea1b94f0f381b3;
#using script_640b69521097c6a5;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_16f48c3a2853bf83;

function function_f7d097c7de4febee() {
  if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_709229aacf05d8ee) {
    utility::add_fx("weyward_shadow_soul_beam", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_709229aacf05d8ee);
  }

  level callback::add("weyward_restore_from_fake_death", &function_97402d7714fcc71a);

  function_ff9c5d5d0784a2cf();
}

function function_c4a59b3ac784e3f8() {
  self.var_14b016fe8b256eed = [];
  self.var_96eb4eec60875abc = 1;
  self.var_1516298348ea0b2b = 0;
  self.shadow_soul_immune = 0;
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  self.var_aebba24aed9f1efd[0] = 1;
  self.var_aebba24aed9f1efd[1] = settings.var_50c062396096fbdd ?? 0.7;
  self.var_aebba24aed9f1efd[2] = settings.var_d22cee76da733bf8 ?? 0.33;
  self.var_aebba24aed9f1efd[3] = 0;
  self.var_5520d84e885bb982 = [self.var_aebba24aed9f1efd[1], settings.var_2d655911ca393531 ?? 0.7, settings.var_fa516c2886bddd90 ?? 0.73, settings.var_61ff9ef1eea9764b ?? 0.75];
  thread function_9025ab7ef19a4be2();
  self.var_43d521bf94f61a76 = settings.var_c0218a0f3fc066f9 ?? 4;
  self.var_39ac8b5da987a635 = settings.var_c11e71aa14c04634 ?? 7;
  self.var_984fb0f3aeafa472 = [0, settings.var_c5bcaef5000a297c ?? 2, settings.var_4030c92494c8babd ?? 3, settings.var_2f6b96a83d64ef7e ?? 4];
  self.var_a82b9f0426b9c88f = [0, settings.var_8da95fb0dd321cab ?? 2, settings.var_4dff786b8f6b831a ?? 3, settings.var_dafe00a6d4b1f91 ?? 4];
  self.var_8933390072ef30cc = settings.var_d04abf288f4997dd ?? 200;
  self.var_642b369dca4060ed = settings.var_83681bde024ce7e0 ?? 60;
  self.var_b83cbd0be3bc2997 = settings.var_6ac93ea025b53b1f ?? 110;
  self.var_f1fc8ebda88addbe = settings.var_20dddd15bbdf6249 ?? 300;
  self.var_52d1141310b97f2 = settings.var_2acdf1ce3b349027 ?? 5;
  self.var_8067b94a30141e1d = settings.var_40578de1d1a6e500 ?? 20;
  self.var_98a3f148a538f09c = settings.var_32a3e56a5edb9067 ?? 2000;
  self.var_92d7a886edd44579 = settings.var_a0013bbd446a65b7 ?? 0.15;
  self.var_b132e4221924c798 = settings.var_348d74ab7126be91 ?? 0.75;
  self.var_ae7249c5d82bb562 = settings.var_cdcdc60c60db2ea ?? 1;
}

function private function_97402d7714fcc71a(params) {
  self endon(#"death");
  function_3164cfc53fa7ba78();
  count = getdvarint(@ "hash_a549f0be27bb52ef", self.var_39ac8b5da987a635);
  count += self.var_a82b9f0426b9c88f[int(clamp(level.players.size - 1, 0, 3))];
  positions = function_5cd8381640522f9c(count);

  for(i = 0; i < count; i++) {
    function_55bd5ce736b68df4(positions[i]);
  }

  function_a3c1cf14ebcc3e46();
  function_3164cfc53fa7ba78();
  function_de92f052633c1fa1();
  wait 1;

  foreach(var_76ff015046c9aa1 in self.var_14b016fe8b256eed) {
    if(isalive(var_76ff015046c9aa1)) {
      thread function_688679a6a88e6c01(var_76ff015046c9aa1);
    }
  }

  self.var_1516298348ea0b2b = 1;
  utility::function_7c10ea82c1e305b8("shadow_soul_shield", "on");
  namespace_cd8bbe65e9117660::function_3321fee4b8702a40();
  thread function_4895aa4bbe3a51bd();
}

function function_151f9dddd355a61c() {
  return self.var_96eb4eec60875abc;
}

function function_56db8ae62fa6ec66(var_bc8ec6ad2d11a1e6) {
  return self.var_96eb4eec60875abc >= var_bc8ec6ad2d11a1e6;
}

function function_20febd4353a82b70(var_731d124cb329469c) {
  if(self.var_96eb4eec60875abc == var_731d124cb329469c) {
    return;
  }

  self.var_96eb4eec60875abc = var_731d124cb329469c;
  callback::callback("new_weyward_phase");
}

function function_2d0e28a49756190e(damage) {
  if(self.var_96eb4eec60875abc >= 3) {
    return damage;
  }

  var_627f2d856eb38e10 = self.var_aebba24aed9f1efd[self.var_96eb4eec60875abc];
  var_eab9d49b6c271d50 = (self.health - damage) / self.maxhealth;

  if(!isDefined(var_627f2d856eb38e10)) {
    return damage;
  }

  if(var_eab9d49b6c271d50 <= var_627f2d856eb38e10) {
    return int(max(self.health - var_627f2d856eb38e10 * self.maxhealth, 1));
  }

  return damage;
}

function function_f4eba3e3630cd623(damage) {
  if(!getdvarint(@ "hash_171aed2fbc655bb0", self.var_ae7249c5d82bb562)) {
    return;
  }

  if(self.var_96eb4eec60875abc >= 3) {
    return;
  }

  if(utility::ent_flag("in_soul_phase_transition")) {
    return;
  }

  var_627f2d856eb38e10 = self.var_96eb4eec60875abc == 1 ? max(self.var_5520d84e885bb982[int(clamp(level.players.size - 1, 0, 3))], self.var_aebba24aed9f1efd[self.var_96eb4eec60875abc]) : self.var_aebba24aed9f1efd[self.var_96eb4eec60875abc];
  var_eab9d49b6c271d50 = (self.health - damage) / self.maxhealth;

  if(!isDefined(var_627f2d856eb38e10)) {
    return;
  }

  if(var_eab9d49b6c271d50 <= var_627f2d856eb38e10) {
    var_edc0adb3171d2afb = utility::ent_flag("in_dash") || self getaiblackboarddynamic("in_immune") || self getaiblackboarddynamic("in_move_turn");

    if(var_edc0adb3171d2afb) {
      return;
    }

    utility::ent_flag_set("in_soul_phase_transition");

    if(self.var_96eb4eec60875abc == 1) {
      count = getdvarint(@ "hash_de9472aada9eaa10", self.var_43d521bf94f61a76);
      count += self.var_984fb0f3aeafa472[int(clamp(level.players.size - 1, 0, 3))];
    } else {
      count = getdvarint(@ "hash_a549f0be27bb52ef", self.var_39ac8b5da987a635);
      count += self.var_a82b9f0426b9c88f[int(clamp(level.players.size - 1, 0, 3))];
    }

    thread function_beb4b6db05298dd8(count);
  }
}

function function_466c457115afa0e2(point) {
  self.var_87babd99816390fb = point;
}

function function_beb4b6db05298dd8(count, var_84e2dfa8660cffd7 = 0) {
  self endon(#"death");
  self endon(#"begin_fake_death");
  self endon(#"begin_real_death");
  level endon(#"playing_game_over_scene");

  if(isai(self)) {
    self notify(#"hash_6c95874bf42dd046");

    foreach(player in level.players) {
      player thread namespace_83b3fe93c7a4b9b4::function_e5a4de300c61a650(1);
    }

    self.shadow_soul_immune = 1;
    self function_786bb6aa1b76c7ee("shadow_soul_immune", 1);
    val::set("shadow_soul_summon", "special_pain", 0);
    thread function_f71fddf19c6ab63e();

    if(self.var_96eb4eec60875abc == 1) {
      utility::flag_set("scarab_powerup_firefly_activate");
    } else if(self.var_96eb4eec60875abc == 2) {
      utility::flag_set("scarab_powerup_ruby_activate");
    }
  } else {
    self.shadow_soul_immune = 1;
  }

  positions = function_5cd8381640522f9c(count);

  if(isai(self)) {
    animindex = asm::asm_lookupanimfromalias("animscripted", "teleport");
    xanim = asm::asm_getxanim("animscripted", animindex);
    var_24d1165d77669ed3 = getanimlength(xanim);
    animindex = asm::asm_lookupanimfromalias("shadow_soul_summon", "0");
    xanim = asm::asm_getxanim("shadow_soul_summon", animindex);
    var_9d2365afc15dedef = getanimlength(xanim);
    var_ac58030da4448abb = 1;

    if(getdvarint(@ "hash_8c0a90d834d8014a", 0)) {
      if(getdvarint(@ "hash_98f8e4d931159c0f", 0)) {
        namespace_fc8170c245b5da82::function_f8aee546f5ed4cfb("<dev string:x24>", "<dev string:x53>");
      }

      asm::function_7256f5ba459c840b("shadow_soul_summon");
      var_861eaddc09c62ddc = 0.3;
      var_ec03487ee54d543e = var_9d2365afc15dedef - var_861eaddc09c62ddc;
    } else {
      thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("teleport", "teleport");
      var_685ba178f1e87118 = 0.7;
      var_861eaddc09c62ddc = 0.25;
      var_ec03487ee54d543e = var_24d1165d77669ed3 - var_861eaddc09c62ddc - var_685ba178f1e87118;
      wait var_685ba178f1e87118;
    }
  }

  thread function_cec8a30a9e5a21a9(count, positions, var_84e2dfa8660cffd7, var_ac58030da4448abb, var_ec03487ee54d543e);
  utility::waittill_notify_or_timeout("shadow_souls_spawned_and_arrived", 20);

  if(isai(self)) {} else {
    var_52af378ab02bc1bb = getdvarfloat(@ "hash_165a028328a05c40", self.var_52d1141310b97f2);
    wait var_52af378ab02bc1bb;
  }

  utility::function_7c10ea82c1e305b8("portal", "on");

  if(isDefined(var_861eaddc09c62ddc)) {
    wait var_861eaddc09c62ddc;
  } else {
    wait 2;
  }

  if(isai(self)) {
    self clearpath();
    var_f4fb26ca919a4e7e = self.origin;
    callback::callback("weyward_enter_immune_phase", {});
    playworldsound(var_f4fb26ca919a4e7e, #"fly_ai_weyward_teleport_out");
    var_273bbd81583d158a = utility::array_random(utility::getStructArray("weyward_immune_pos", "script_noteworthy"));

    if(isDefined(var_273bbd81583d158a)) {
      self forceteleport(var_273bbd81583d158a.origin, var_273bbd81583d158a.angles);
    } else {
      self forceteleport(self.origin + (0, 0, 2000), self.angles);
    }

    function_681a1f043e1b7ab3(0);
    function_228f2c79c68827dd();
    waitframe();

    if(getdvarint(@ "hash_98f8e4d931159c0f", 0)) {
      namespace_fc8170c245b5da82::function_f8aee546f5ed4cfb("<dev string:x24>", "<dev string:x66>");
    }

    asm::function_7256f5ba459c840b("immune_in");
    playworldsound(self.origin, #"fly_ai_weyward_teleport_in");

    if(self.var_96eb4eec60875abc == 2) {
      thread function_257578735511440f();
    }
  }

  utility::delaythreadendon(0.5, "death", &utility::function_7c10ea82c1e305b8, "portal", "off");
  function_de92f052633c1fa1();

  if(isai(self)) {
    self notify(#"hash_b467aaddf42d31aa");
    self notify(#"hash_39311af639e2414d");
    var_6a0a1ad50a2b230c = getdvarfloat(@ "hash_10886013c37e67df", self.var_8067b94a30141e1d);
    wait max(var_6a0a1ad50a2b230c - 2, 0);
    self function_786bb6aa1b76c7ee("in_immune", 1);
    self function_f2df0257c63f229("shadow_soul_immune");
    wait 2.5;
    self notify(#"drain_beam_effect_end");
    utility::function_7c10ea82c1e305b8("drain_fx", "off");
    thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("teleport", "teleport", self.origin, self.angles);
    utility::function_7c10ea82c1e305b8("portal", "on");
    wait 2;
    playworldsound(self.origin, #"fly_ai_weyward_teleport_out");

    foreach(player in level.players) {
      player thread namespace_83b3fe93c7a4b9b4::function_e5a4de300c61a650(0);
    }

    self.var_32fb5961d98edf81 = gettime() - utility::function_4b74c15943231980(self.var_d5d2a9f12ebfa608) * 0.85;
    self.shadow_soul_immune = 0;
    self function_786bb6aa1b76c7ee("in_immune", 0);
    utility::delaythreadendon(0.5, "death", &utility::function_7c10ea82c1e305b8, "portal", "off");
    self forceteleport(var_f4fb26ca919a4e7e, self.angles);
    waitframe();
    self clearpath();
    self clearbtgoal(0);
    self clearbtgoal(4);
    playworldsound(var_f4fb26ca919a4e7e, #"fly_ai_weyward_teleport_out");
    function_228f2c79c68827dd();
    function_20febd4353a82b70(self.var_96eb4eec60875abc + 1);
    utility::ent_flag_clear("in_soul_phase_transition");
    val::reset("shadow_soul_summon", "special_pain");

    if(self.var_96eb4eec60875abc == 2) {
      utility::flag_set("scarab_powerup_locust_activate");
      self notify(#"hash_4d6abe6b52bd7278");
    } else if(self.var_96eb4eec60875abc == 3) {
      self notify(#"hash_45dc94ee93b06895");
    }
  } else {
    self.shadow_soul_immune = 0;
  }

  function_3164cfc53fa7ba78();

  foreach(var_76ff015046c9aa1 in self.var_14b016fe8b256eed) {
    if(isalive(var_76ff015046c9aa1) && var_76ff015046c9aa1.var_31ee4cc6f0acd713) {
      thread function_688679a6a88e6c01(var_76ff015046c9aa1);
    }
  }

  function_3164cfc53fa7ba78();
  var_6af532441c38f71e = 0;

  foreach(var_76ff015046c9aa1 in self.var_14b016fe8b256eed) {
    if(isalive(var_76ff015046c9aa1) && var_76ff015046c9aa1.var_31ee4cc6f0acd713) {
      var_6af532441c38f71e = 1;
      break;
    }
  }

  if(var_6af532441c38f71e) {
    self.var_1516298348ea0b2b = 1;
    utility::function_7c10ea82c1e305b8("shadow_soul_shield", "on");
    namespace_cd8bbe65e9117660::function_3321fee4b8702a40();
    thread function_4895aa4bbe3a51bd();
  }

  self notify(#"hash_deaf3443c48ca29d");
}

function private function_cec8a30a9e5a21a9(count, positions, var_84e2dfa8660cffd7, var_4bfd53d6f6b600e0, var_cc4a82bdde1a4b15) {
  self endon(#"death");
  self notify(#"hash_a413ec731a8d968");
  self endon(#"hash_a413ec731a8d968");

  for(i = 0; i < count; i++) {
    if(isai(self) && var_4bfd53d6f6b600e0) {
      function_681a1f043e1b7ab3(1, positions[i]);
    }

    function_55bd5ce736b68df4(positions[i], var_84e2dfa8660cffd7, var_4bfd53d6f6b600e0);

    if(var_4bfd53d6f6b600e0 && var_cc4a82bdde1a4b15) {
      wait var_cc4a82bdde1a4b15 / count;
    }
  }

  function_a3c1cf14ebcc3e46();
  self notify(#"shadow_souls_spawned_and_arrived");
}

function private function_f71fddf19c6ab63e() {
  self endon(#"hash_deaf3443c48ca29d");
  n_timeout = 20 + getdvarfloat(@ "hash_10886013c37e67df", self.var_8067b94a30141e1d) + 8.5;
  thread function_1ef86f9d4d212542();
  utility::waittill_any_timeout(n_timeout, "death", "begin_fake_death", "begin_real_death", "playing_game_over_scene");
  self notify(#"hash_f535f5b2855d0652");
  function_7787ad31ba861b5d();
}

function private function_1ef86f9d4d212542() {
  self endon(#"death");
  self endon(#"hash_deaf3443c48ca29d");
  self endon(#"hash_f535f5b2855d0652");
  level waittill(#"playing_game_over_scene");
  self notify(#"playing_game_over_scene");
}

function private function_7787ad31ba861b5d() {
  self.shadow_soul_immune = 0;
  self function_f2df0257c63f229("shadow_soul_immune");
  self function_786bb6aa1b76c7ee("in_immune", 0);
  val::reset("shadow_soul_summon", "special_pain");
  utility::ent_flag_clear("in_soul_phase_transition");

  foreach(player in level.players) {
    player thread namespace_83b3fe93c7a4b9b4::function_e5a4de300c61a650(0);
  }

  if(isalive(self)) {
    function_681a1f043e1b7ab3(0);
    utility::function_7c10ea82c1e305b8("portal", "off");
  }
}

function function_681a1f043e1b7ab3(var_f1fbc291f2430b1e, positions, var_6b27c1d89b34890e) {
  self endon(#"death");

  if(!isDefined(self.var_6c4a3c3fd15acbf)) {
    self.var_6c4a3c3fd15acbf = [];
  }

  if(var_f1fbc291f2430b1e) {
    if(isarray(positions)) {
      foreach(v_pos in positions) {
        var_7952e8621ae9e4de = utility::spawn_model("tag_origin", v_pos);
        beam = playfxontagsbetweenclients(utility::getfx("weyward_shadow_soul_beam"), self, "j_jaw", var_7952e8621ae9e4de, "tag_origin");
        self.var_6c4a3c3fd15acbf[self.var_6c4a3c3fd15acbf.size] = beam;
        self.var_6c4a3c3fd15acbf[self.var_6c4a3c3fd15acbf.size] = var_7952e8621ae9e4de;
        wait var_6b27c1d89b34890e ?? 0.5;
      }
    } else if(isvector(positions)) {
      v_pos = positions;
      var_7952e8621ae9e4de = utility::spawn_model("tag_origin", v_pos);
      beam = playfxontagsbetweenclients(utility::getfx("weyward_shadow_soul_beam"), self, "j_jaw", var_7952e8621ae9e4de, "tag_origin");
      self.var_6c4a3c3fd15acbf[self.var_6c4a3c3fd15acbf.size] = beam;
      self.var_6c4a3c3fd15acbf[self.var_6c4a3c3fd15acbf.size] = var_7952e8621ae9e4de;
    }

    return;
  }

  foreach(var_6eaba06e400e8633 in self.var_6c4a3c3fd15acbf) {
    if(isDefined(var_6eaba06e400e8633)) {
      var_6eaba06e400e8633 delete();
    }
  }

  self.var_6c4a3c3fd15acbf = function_5713d46873b29625(self.var_6c4a3c3fd15acbf);
}

function function_5d66577c87bc3423() {
  if(!self.var_1516298348ea0b2b) {
    return 1;
  }

  function_3164cfc53fa7ba78();
  alive_count = 0;

  foreach(var_76ff015046c9aa1 in self.var_14b016fe8b256eed) {
    if(isalive(var_76ff015046c9aa1) && var_76ff015046c9aa1.var_31ee4cc6f0acd713) {
      alive_count++;
    }
  }

  if(alive_count == 0) {
    return 1;
  }

  reduction = min(alive_count * self.var_92d7a886edd44579, self.var_b132e4221924c798);
  return 1 - reduction;
}

function function_55bd5ce736b68df4(target_pos, var_84e2dfa8660cffd7, var_4bfd53d6f6b600e0) {
  yaw = vectortoyaw(self.origin - target_pos);
  var_dd15aaf41d859c6c = (0, yaw, 0);

  if(var_4bfd53d6f6b600e0) {
    v_spawn_origin = target_pos;
  } else {
    v_spawn_origin = self.origin;
  }

  if(var_84e2dfa8660cffd7) {
    var_76ff015046c9aa1 = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc("sat_spawner_zombie_wither_zm_shadow_mq", v_spawn_origin, var_dd15aaf41d859c6c, self.team);

    if(!isDefined(var_76ff015046c9aa1)) {
      if(function_23d126f66eb065b0()) {
        println("<dev string:x70>");
      }

      return;
    }
  } else {
    var_76ff015046c9aa1 = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(function_b3988325430ce242("zombie_wither_shadow"), v_spawn_origin, var_dd15aaf41d859c6c, self.team);

    while(!var_76ff015046c9aa1) {
      zombies = arrayrandomize(getaiarray("team_two_hundred"));

      foreach(zombie in zombies) {
        if(!isalive(zombie) || zombie.subclass == "zombie_weyward" || zombie.subclass == "zombie_wither_shadow" || issubstr(zombie.subclass, "hvt")) {
          continue;
        }

        zombie.nocorpse = 1;
        zombie kill();
        waitframe();
        waitframe();
        break;
      }

      var_76ff015046c9aa1 = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(function_b3988325430ce242("zombie_wither_shadow"), v_spawn_origin, var_dd15aaf41d859c6c, self.team);

      if(var_76ff015046c9aa1) {
        break;
      }

      waitframe();
    }
  }

  var_76ff015046c9aa1.var_f39da9b7dff0e580 = self;
  var_76ff015046c9aa1.var_c60d9c7330ef1bb2 = 0;
  var_76ff015046c9aa1.var_31ee4cc6f0acd713 = 0;
  var_76ff015046c9aa1.var_772c1d46c61305f8 = 1;
  var_76ff015046c9aa1.var_15598d8e493afe88 = 1;
  var_76ff015046c9aa1.var_825b17c932865df = 1;
  var_76ff015046c9aa1.var_990324c31d3215c5 = 1;
  var_76ff015046c9aa1 val::set("shadow_soul_spawn", "damage", 0);
  var_76ff015046c9aa1 val::set("shadow_soul", "ignore_cleanup", 1);
  callback::callback("on_summoned_by_weyward", {
    #ent: var_76ff015046c9aa1
  });
  var_76ff015046c9aa1.var_5cbd68ae26bbcf9a = utility::function_1808878d1c511ce8(var_76ff015046c9aa1.origin, var_dd15aaf41d859c6c);
  var_76ff015046c9aa1 thread utility::delete_on_death(var_76ff015046c9aa1.var_5cbd68ae26bbcf9a);
  var_76ff015046c9aa1 utility::delaycallendon(level.framedurationseconds, "death", &linktoblendtotag, var_76ff015046c9aa1.var_5cbd68ae26bbcf9a, "tag_origin");
  self.var_14b016fe8b256eed[self.var_14b016fe8b256eed.size] = var_76ff015046c9aa1;
  thread function_53cb0174251a4270(var_76ff015046c9aa1, target_pos);
  thread function_42761ed3a6d63101(var_76ff015046c9aa1);
  thread function_c6c6821aab418c2(var_76ff015046c9aa1);

  if(var_84e2dfa8660cffd7) {
    var_76ff015046c9aa1 utility::delaythreadendon(0.95, "death", &utility::function_7c10ea82c1e305b8, "shadow_soul_fx", "ambient_mq");
  }

  if(function_23d126f66eb065b0()) {
    println("<dev string:x9b>" + v_spawn_origin + "<dev string:xb6>" + target_pos + "<dev string:xc3>" + self.var_14b016fe8b256eed.size);
  }

  return var_76ff015046c9aa1;
}

function function_5cd8381640522f9c(count) {
  if(self.var_924151b61b0c320a && self.var_924151b61b0c320a.size >= count) {
    return self.var_924151b61b0c320a;
  }

  var_2c075fa23c46910f = getdvarfloat(@ "hash_5e36d7da2cb62a72", self.var_8933390072ef30cc ?? 200);
  var_2766a6a31c116c60 = getdvarfloat(@ "hash_59912dc1103756fb", self.var_642b369dca4060ed ?? 60);
  center = self.origin + (0, 0, var_2c075fa23c46910f);

  if(count <= 1) {
    positions = [];
    positions[positions.size] = center;
    return positions;
  }

  angle_step = 360 / count;
  var_ea2ca20c280347b8 = sin(angle_step * 0.5);

  if(var_ea2ca20c280347b8 > 0) {
    radius = var_2766a6a31c116c60 / 2 * var_ea2ca20c280347b8;
  } else {
    radius = var_2766a6a31c116c60;
  }

  positions = [];

  for(i = 0; i < count; i++) {
    angle = angle_step * i;
    x = cos(angle) * radius;
    y = sin(angle) * radius;
    pos = center + (x, y, 0);
    positions[positions.size] = pos;
  }

  return positions;
}

function function_53cb0174251a4270(var_76ff015046c9aa1, target_pos, var_317b67686a1af3b8) {
  self endon(#"death");
  var_76ff015046c9aa1 notify(#"hash_1a10772d8288db20");
  var_76ff015046c9aa1 endon(#"death", #"hash_1a10772d8288db20");
  function_c6d9a0a40f1f7544(var_76ff015046c9aa1);
  fly_speed = var_317b67686a1af3b8 ?? getdvarfloat(@ "hash_a45b5ebaa24a3890", self.var_f1fc8ebda88addbe ?? 300);
  var_54878ce5e465278b = 5;

  while(true) {
    if(!isDefined(var_76ff015046c9aa1.var_5cbd68ae26bbcf9a)) {
      var_76ff015046c9aa1.var_5cbd68ae26bbcf9a = utility::spawn_model("tag_origin", var_76ff015046c9aa1.origin, var_76ff015046c9aa1.angles);
      var_76ff015046c9aa1 thread utility::delete_on_death(var_76ff015046c9aa1.var_5cbd68ae26bbcf9a);
      waitframe();
      var_76ff015046c9aa1 linktoblendtotag(var_76ff015046c9aa1.var_5cbd68ae26bbcf9a, "tag_origin");
    }

    if(!isalive(var_76ff015046c9aa1)) {
      break;
    }

    dir = target_pos - var_76ff015046c9aa1.var_5cbd68ae26bbcf9a.origin;
    dist = length(dir);

    if(dist <= var_54878ce5e465278b) {
      var_76ff015046c9aa1.var_5cbd68ae26bbcf9a.origin = target_pos;
      var_76ff015046c9aa1.var_c60d9c7330ef1bb2 = 1;
      function_605268b6f9d2ff4f(var_76ff015046c9aa1);

      if(function_23d126f66eb065b0()) {
        println("<dev string:xcd>" + target_pos);
      }

      return;
    }

    move_dist = fly_speed * level.framedurationseconds;

    if(move_dist >= dist) {
      var_76ff015046c9aa1.var_5cbd68ae26bbcf9a.origin = target_pos;
    } else {
      var_76ff015046c9aa1.var_5cbd68ae26bbcf9a.origin += vectorNormalize(dir) * move_dist;
    }

    waitframe();
  }
}

function function_d80fa2e6b8d59763(var_2778bb6ff98cdf65, max_count) {
  self endon(#"death");
  var_49adc4d6eda3ee88 = var_2778bb6ff98cdf65 ?? 0;

  if(var_49adc4d6eda3ee88 <= 0) {
    return;
  }

  var_8f975854d72e6c8a = self.var_14b016fe8b256eed.size;
  var_6b79f0e6fc15bce1 = max_count ?? var_2778bb6ff98cdf65;

  if(var_8f975854d72e6c8a >= var_6b79f0e6fc15bce1) {
    return;
  }

  var_9f6f7a56d272680e = min(var_8f975854d72e6c8a + var_49adc4d6eda3ee88, var_6b79f0e6fc15bce1);
  var_710d84547e2ac6b = function_5cd8381640522f9c(var_9f6f7a56d272680e);

  if(!var_710d84547e2ac6b.size) {
    return;
  }

  for(var_9fd91b9e801f009a = var_8f975854d72e6c8a; var_9fd91b9e801f009a < var_9f6f7a56d272680e; var_9fd91b9e801f009a++) {
    target_index = int(min(var_9fd91b9e801f009a, var_710d84547e2ac6b.size - 1));
    function_55bd5ce736b68df4(var_710d84547e2ac6b[target_index]);
  }

  function_a3c1cf14ebcc3e46();
  function_3164cfc53fa7ba78();
  function_de92f052633c1fa1();
  wait 1;
  self.var_1516298348ea0b2b = 1;
  utility::function_7c10ea82c1e305b8("shadow_soul_shield", "on");
  namespace_cd8bbe65e9117660::function_3321fee4b8702a40();
  thread function_4895aa4bbe3a51bd();
}

function private function_228f2c79c68827dd() {
  if(isDefined(self.var_bfec04d50947b318)) {
    foreach(var_82ea8e9c954842ad in self.var_bfec04d50947b318) {
      if(isalive(var_82ea8e9c954842ad)) {
        var_82ea8e9c954842ad.var_b4a2ac2812cf870e = 1;
      }
    }
  }
}

function private function_605268b6f9d2ff4f(var_76ff015046c9aa1) {
  if(isDefined(var_76ff015046c9aa1.var_5cbd68ae26bbcf9a)) {
    var_76ff015046c9aa1.var_5cbd68ae26bbcf9a bobbing((0, 0, 1), 6, 6);
  }
}

function private function_c6d9a0a40f1f7544(var_76ff015046c9aa1) {
  if(isDefined(var_76ff015046c9aa1.var_5cbd68ae26bbcf9a)) {
    var_76ff015046c9aa1.var_5cbd68ae26bbcf9a bobbing((0, 0, 0), 0, 1);
  }
}

function private function_a3c1cf14ebcc3e46() {
  self endon(#"death");

  while(true) {
    var_6b66b6589e5b94fb = 1;

    foreach(var_76ff015046c9aa1 in self.var_14b016fe8b256eed) {
      if(isalive(var_76ff015046c9aa1) && !var_76ff015046c9aa1.var_c60d9c7330ef1bb2) {
        var_6b66b6589e5b94fb = 0;
        break;
      }
    }

    if(var_6b66b6589e5b94fb) {
      self notify(#"hash_3c8f33cce596a88d");
      return;
    }

    waitframe();
  }
}

function private function_95a06c3af0070e78(dest) {
  if(self.var_87babd99816390fb.var_6b99b6542825bc05) {
    return self.var_87babd99816390fb.angles;
  }

  return vectortoangles(self.var_87babd99816390fb.origin - dest);
}

function private function_de92f052633c1fa1() {
  var_29e899cfacbede94 = utility::getStructArray(self.var_de4da4507fea9751 ?? "shadow_soul_pos", "script_noteworthy");
  var_95df117894cb06aa = [];

  if(isDefined(var_29e899cfacbede94)) {
    foreach(s in var_29e899cfacbede94) {
      var_95df117894cb06aa[var_95df117894cb06aa.size] = s;
    }
  }

  if(var_95df117894cb06aa.size > 1) {
    for(i = var_95df117894cb06aa.size - 1; i > 0; i--) {
      j = randomint(i + 1);
      temp = var_95df117894cb06aa[i];
      var_95df117894cb06aa[i] = var_95df117894cb06aa[j];
      var_95df117894cb06aa[j] = temp;
    }
  }

  position_index = 0;
  var_437229d4db3ff657 = getdvarfloat(@ "hash_d893671c8979caae", self.var_98a3f148a538f09c ?? 2000);

  foreach(var_76ff015046c9aa1 in self.var_14b016fe8b256eed) {
    if(!isalive(var_76ff015046c9aa1) || var_76ff015046c9aa1.var_31ee4cc6f0acd713) {
      continue;
    }

    dest = undefined;

    if(position_index < var_95df117894cb06aa.size) {
      dest = var_95df117894cb06aa[position_index].origin;
      var_6bd86757cb5c529d = isDefined(self.var_de4da4507fea9751) ? var_95df117894cb06aa[position_index].angles : undefined;
      position_index++;
    }

    if(!isDefined(dest)) {
      dest = function_3022252b3d4cc83b(self.origin, var_437229d4db3ff657);
    }

    if(!isDefined(dest)) {
      if(function_23d126f66eb065b0()) {
        println("<dev string:xf1>");
      }

      continue;
    }

    var_76ff015046c9aa1 utility::function_7c10ea82c1e305b8("shadow_soul_teleport", "teleport_out");
    wait 0.5;

    if(!isalive(var_76ff015046c9aa1)) {
      continue;
    }

    function_466c457115afa0e2({
      #var_6b99b6542825bc05: 1, #angles: vectortoangles(self.origin - dest)
    });
    var_56bb7a2692402004 = var_6bd86757cb5c529d ?? function_95a06c3af0070e78(dest);
    var_76ff015046c9aa1.var_5cbd68ae26bbcf9a.origin = dest;
    var_76ff015046c9aa1.var_5cbd68ae26bbcf9a.angles = var_56bb7a2692402004;
    var_76ff015046c9aa1.var_31ee4cc6f0acd713 = 1;
    var_76ff015046c9aa1.var_2a28dc6cba206399 = dest;
    var_76ff015046c9aa1.var_e59e24fbb46d7d5e = 1;
    var_76ff015046c9aa1.turnrate = 10;

    if(!var_6bd86757cb5c529d) {
      var_76ff015046c9aa1 orientmode("face angle 3d", var_56bb7a2692402004);
    }

    function_605268b6f9d2ff4f(var_76ff015046c9aa1);

    if(!self.var_87babd99816390fb.var_6b99b6542825bc05) {
      thread function_c6c6821aab418c2(var_76ff015046c9aa1, self.var_87babd99816390fb);
    }

    var_76ff015046c9aa1 val::reset_all("shadow_soul_spawn");
    waitframe();
    var_76ff015046c9aa1 utility::function_7c10ea82c1e305b8("shadow_soul_teleport", "teleport_in");

    if(isai(self)) {
      var_76ff015046c9aa1 utility::function_7c10ea82c1e305b8("shadow_soul_fx", "ambient_outside_arena");
    }

    var_76ff015046c9aa1 utility::delaythreadendon(1, "death", &utility::function_7c10ea82c1e305b8, "shadow_soul_teleport", "off");

    if(function_23d126f66eb065b0()) {
      println("<dev string:x124>" + dest);
    }
  }
}

function private function_3022252b3d4cc83b(origin, range) {
  for(attempt = 0; attempt < 10; attempt++) {
    var_47a8bf3b386be5a5 = randomfloat(360);
    random_dist = randomfloatrange(range * 0.5, range);
    target = origin + (cos(var_47a8bf3b386be5a5) * random_dist, sin(var_47a8bf3b386be5a5) * random_dist, 0);
    var_56ef6b553eeebefd = navtrace(origin, target, self, 1);
    var_c1d267c4624f01e6 = var_56ef6b553eeebefd["position"];

    if(distance(var_c1d267c4624f01e6, origin) > 100) {
      return var_c1d267c4624f01e6;
    }
  }
}

function private function_688679a6a88e6c01(var_76ff015046c9aa1) {
  self endon(#"death");
  var_76ff015046c9aa1 endon(#"death");
  var_2a55bb6ec946dc2e = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_709229aacf05d8ee;

  if(!isDefined(var_2a55bb6ec946dc2e) && !isDefined(level._effect["weyward_shadow_soul_beam"])) {
    if(function_23d126f66eb065b0()) {
      println("<dev string:x142>");
    }

    return;
  }

  if(isent(self)) {
    var_d506a97e12b6214b = self;
    var_19a9ce5bf62069b6 = "j_mainroot";
  } else {
    var_d506a97e12b6214b = self.var_d506a97e12b6214b;
    var_19a9ce5bf62069b6 = "tag_origin";

    if(!isent(var_d506a97e12b6214b)) {
      if(function_23d126f66eb065b0()) {
        println("<dev string:x178>");
      }

      return;
    }
  }

  if(!isDefined(var_76ff015046c9aa1.beam)) {}

  thread function_c6c6821aab418c2(var_76ff015046c9aa1);
}

function private function_c6c6821aab418c2(var_76ff015046c9aa1, target) {
  if(self.var_de4da4507fea9751) {
    return;
  }

  self endon(#"death");
  var_76ff015046c9aa1.var_5cbd68ae26bbcf9a notify(#"hash_51ef2007a63b6e3f");
  var_76ff015046c9aa1.var_5cbd68ae26bbcf9a endon(#"death", #"hash_51ef2007a63b6e3f");

  if(!isDefined(target)) {
    target = self;
  }

  yaw = vectortoyaw(target.origin - var_76ff015046c9aa1.var_5cbd68ae26bbcf9a.origin);
  var_76ff015046c9aa1 orientmode("face angle 3d", (var_76ff015046c9aa1.var_5cbd68ae26bbcf9a.angles[0] ?? 0, yaw, var_76ff015046c9aa1.var_5cbd68ae26bbcf9a.angles[2] ?? 0));

  while(true) {
    yaw = vectortoyaw(target.origin - var_76ff015046c9aa1.var_5cbd68ae26bbcf9a.origin);
    var_76ff015046c9aa1.var_5cbd68ae26bbcf9a rotateTo((var_76ff015046c9aa1.var_5cbd68ae26bbcf9a.angles[0] ?? 0, yaw, var_76ff015046c9aa1.var_5cbd68ae26bbcf9a.angles[2] ?? 0), 0.25);
    var_76ff015046c9aa1.var_5cbd68ae26bbcf9a waittill(#"rotatedone");
    var_76ff015046c9aa1 orientmode("face angle 3d", (var_76ff015046c9aa1.var_5cbd68ae26bbcf9a.angles[0] ?? 0, yaw, var_76ff015046c9aa1.var_5cbd68ae26bbcf9a.angles[2] ?? 0));
  }
}

function private function_4895aa4bbe3a51bd() {
  self notify(#"hash_1e8c01c733cc93c6");
  self endon(#"hash_1e8c01c733cc93c6");
  self endon(#"death");

  while(true) {
    function_3164cfc53fa7ba78();
    var_6af532441c38f71e = 0;

    foreach(var_76ff015046c9aa1 in self.var_14b016fe8b256eed) {
      if(isalive(var_76ff015046c9aa1) && var_76ff015046c9aa1.var_31ee4cc6f0acd713) {
        var_6af532441c38f71e = 1;
        break;
      }
    }

    if(!var_6af532441c38f71e) {
      self.var_1516298348ea0b2b = 0;
      utility::function_7c10ea82c1e305b8("shadow_soul_shield", "off");

      foreach(var_82ea8e9c954842ad in self.var_bfec04d50947b318) {
        if(isalive(var_82ea8e9c954842ad) && var_82ea8e9c954842ad.var_1516298348ea0b2b) {
          var_82ea8e9c954842ad.var_1516298348ea0b2b = 0;
          var_82ea8e9c954842ad utility::function_7c10ea82c1e305b8("boss_fight_shield", "vulnerable");
        }
      }

      if(function_23d126f66eb065b0()) {
        println("<dev string:x1ad>");
      }

      return;
    }

    waitframe();
  }
}

function private function_42761ed3a6d63101(var_76ff015046c9aa1) {
  self endon(#"death");
  var_76ff015046c9aa1 waittill(#"death");

  if(isDefined(var_76ff015046c9aa1.var_5cbd68ae26bbcf9a)) {
    var_76ff015046c9aa1.var_5cbd68ae26bbcf9a delete();
  }

  function_3164cfc53fa7ba78();

  if(function_23d126f66eb065b0()) {
    println("<dev string:x1df>" + self.var_14b016fe8b256eed.size);
  }
}

function private function_9025ab7ef19a4be2() {
  self waittill(#"death");

  foreach(var_76ff015046c9aa1 in self.var_14b016fe8b256eed) {
    if(isalive(var_76ff015046c9aa1)) {
      if(isDefined(var_76ff015046c9aa1.var_5cbd68ae26bbcf9a)) {
        var_76ff015046c9aa1 unlink();
        var_76ff015046c9aa1.var_5cbd68ae26bbcf9a delete();
      }

      var_76ff015046c9aa1.forceannihilate = 1;
      var_76ff015046c9aa1 kill(self.origin, self);
    }
  }

  self.var_14b016fe8b256eed = [];
}

function private function_257578735511440f() {
  if(isDefined(level.var_348a1070393d7e6a)) {
    [[level.var_348a1070393d7e6a]]({
      #source: "phase_immune"});
  }
}

function private function_3164cfc53fa7ba78() {
  var_26b9beddeee499ac = [];

  foreach(var_76ff015046c9aa1 in self.var_14b016fe8b256eed) {
    if(isalive(var_76ff015046c9aa1)) {
      var_26b9beddeee499ac[var_26b9beddeee499ac.size] = var_76ff015046c9aa1;
    }
  }

  self.var_14b016fe8b256eed = var_26b9beddeee499ac;
}

function private function_ff9c5d5d0784a2cf() {
  devgui::function_9082edeb5db93280("<dev string:x205>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x22a>", "<dev string:x244>", &function_26a39dbe77631496);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x265>", "<dev string:x27f>", &function_26a39ebe776316c9);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2a0>", "<dev string:x2b6>", &function_e83dc63bb63044cc);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2d6>", "<dev string:x2e8>", &function_8dbdc27023595c47);
  devgui::function_77df7fe7dd273e10();
}

function private function_26a39dbe77631496(params) {
  var_e6691189e2b9db57 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x309>");

  if(isDefined(var_e6691189e2b9db57)) {
    count = getdvarint(@ "hash_de9472aada9eaa10", var_e6691189e2b9db57.var_43d521bf94f61a76);
    count += var_e6691189e2b9db57.var_984fb0f3aeafa472[int(clamp(level.players.size - 1, 0, 3))];
    var_e6691189e2b9db57 thread function_beb4b6db05298dd8(count);
  }
}

function private function_26a39ebe776316c9(params) {
  var_e6691189e2b9db57 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x309>");

  if(isDefined(var_e6691189e2b9db57)) {
    count = getdvarint(@ "hash_a549f0be27bb52ef", var_e6691189e2b9db57.var_39ac8b5da987a635);
    count += var_e6691189e2b9db57.var_a82b9f0426b9c88f[int(clamp(level.players.size - 1, 0, 3))];
    var_e6691189e2b9db57 thread function_beb4b6db05298dd8(count);
  }
}

function private function_e83dc63bb63044cc(params) {
  var_e6691189e2b9db57 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x309>");

  if(isDefined(var_e6691189e2b9db57)) {
    foreach(var_76ff015046c9aa1 in var_e6691189e2b9db57.var_14b016fe8b256eed) {
      if(isalive(var_76ff015046c9aa1)) {
        if(isDefined(var_76ff015046c9aa1.var_5cbd68ae26bbcf9a)) {
          var_76ff015046c9aa1 unlink();
          var_76ff015046c9aa1.var_5cbd68ae26bbcf9a delete();
        }

        var_76ff015046c9aa1.forceannihilate = 1;
        var_76ff015046c9aa1 kill(var_e6691189e2b9db57.origin, var_e6691189e2b9db57);
      }
    }

    var_e6691189e2b9db57.var_14b016fe8b256eed = [];
  }
}

function private function_8dbdc27023595c47(params) {
  devgui::function_3f8a26ec96988e80("<dev string:x318>", @ "hash_8fa977f81e8b48a2");
}

function private function_23d126f66eb065b0() {
  return getdvarint(@ "hash_8fa977f81e8b48a2", 0) > 0;
}

# /