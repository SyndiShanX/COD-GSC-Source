/*******************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis_boss_fight_twins.gsc
*******************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using script_1d947a67914036d6;
#using scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis_boss_fight.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_4739bc1bf6db3b96;
#using script_7573db1b78c0c729;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\math;
#using scripts\common\scene;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_c0ad15bbf86ee996;

function function_dc1f2f5a8607c47() {
  foreach(var_576d220b01160c72 in level.var_d61ad599a05754c7.var_dd5147eb36a3795b) {
    var_576d220b01160c72 namespace_cace12b3d18a26e6::function_3176083662ac618d(0, 0);
    var_576d220b01160c72.mdl.sbl setscriptablepartstate("vfx", "complete");
    var_576d220b01160c72.mdl.sbl setscriptablepartstate("defend", "complete");

    if(isDefined(var_576d220b01160c72.var_77134b30ec766478)) {
      var_576d220b01160c72.var_77134b30ec766478 thread scene::stop();
      var_576d220b01160c72.var_77134b30ec766478 = undefined;
    }

    if(isDefined(var_576d220b01160c72.var_2493d58589b9976)) {
      var_576d220b01160c72.var_2493d58589b9976 delete();
      var_576d220b01160c72.var_2493d58589b9976 = undefined;
    }

    var_576d220b01160c72 function_9732189d573c8d81();

    if(isDefined(var_576d220b01160c72.var_5ac3af3dfe03f618)) {
      var_576d220b01160c72.var_5ac3af3dfe03f618 delete();
      var_576d220b01160c72.var_5ac3af3dfe03f618 = undefined;
    }

    var_576d220b01160c72.var_79b398d3a94e2a7d = undefined;
    var_576d220b01160c72.var_f80ba8d2cdfd81c9 = undefined;
  }

  if(isalive(level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd)) {
    level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd namespace_de57904b5fe72d7d::function_8afab1d6f2ef922d();
  }
}

function function_59ca73d464acf47d(var_9c6946a8afcc045d) {
  level endon(#"game_ended");
  level endon(#"end_twins_charge_check");
  var_5ece366543d581c3 = undefined;

  while(true) {
    wait 3;
    var_7266749a13485d9f = function_7f95d1e98f031945();
    var_69fdc9692992e3dd = function_5d3e01181b50b579(var_5ece366543d581c3);
    thread zm_quest::update_guidance([[var_69fdc9692992e3dd]], #"hash_89e7be40d85af903", #"boss_defend");
    var_69fdc9692992e3dd thread function_b8fb29ed2fbdf605(var_7266749a13485d9f);

    if(utility::flag(var_7266749a13485d9f.script_noteworthy + "_defend_started")) {
      utility::flag_clear(var_7266749a13485d9f.script_noteworthy + "_defend_started");
    }

    while(!utility::flag(var_7266749a13485d9f.script_noteworthy + "_defend_started")) {
      if(distance2d(var_69fdc9692992e3dd.origin, var_7266749a13485d9f.origin) < 60) {
        level utility::flag_set(var_7266749a13485d9f.script_noteworthy + "_defend_started");
        break;
      }

      waitframe();
    }

    var_69fdc9692992e3dd thread function_134f0235503cab98();
    var_7266749a13485d9f function_d4e54ec76447ee4e();
    var_62a0ad0e30aa7867 = getdvarfloat(@ "hash_1f852d134b173fdc", 600);
    level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd namespace_de57904b5fe72d7d::function_1e49aa6db8b96807(var_7266749a13485d9f.origin, var_62a0ad0e30aa7867);
    wait 0.5;
    var_7266749a13485d9f namespace_cace12b3d18a26e6::function_3176083662ac618d(1, 0);
    thread zm_quest::update_guidance([[var_7266749a13485d9f, 100, undefined, &"zm_sat_mantis_post/protect"]], #"hash_89e7be40d85af903", #"boss_defend");
    level thread utility::thread_on_notify(var_7266749a13485d9f.script_noteworthy + "_finish_charge", &function_c140f2838f106c1c, undefined, undefined, undefined, var_7266749a13485d9f);
    var_7266749a13485d9f function_56648d813735a6dc(var_9c6946a8afcc045d);
    level utility::flag_wait(var_7266749a13485d9f.script_noteworthy + "_finish_charge");
    level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd namespace_de57904b5fe72d7d::function_fe781bbfbc5ebfd1();
    var_5ece366543d581c3 = var_7266749a13485d9f;
    level notify(#"boss_fight_instrument_defend_success", var_7266749a13485d9f);
  }
}

function private function_c140f2838f106c1c(var_fd0b3d0ef5a1f9f) {
  var_fd0b3d0ef5a1f9f namespace_cace12b3d18a26e6::function_3176083662ac618d(0, 0);
  var_fd0b3d0ef5a1f9f.mdl.sbl setscriptablepartstate("vfx", "complete");
  var_fd0b3d0ef5a1f9f.mdl.sbl setscriptablepartstate("defend", "complete");
}

function function_56648d813735a6dc(var_9c6946a8afcc045d) {
  level endon(#"game_ended");
  var_65bccce66144c1d3 = utility::array_random(self.var_b95e8831b9dd5f42);
  self.var_2493d58589b9976 = utility::spawn_model("sat_zm_gameplay_twins_collision_proxy", self.origin, self.angles);
  self.var_2493d58589b9976 setCanDamage(1);
  wait 1;
  thread function_f8bf4f2c7f0e6814(var_9c6946a8afcc045d, var_65bccce66144c1d3);
  thread function_55722f30e86c3340(var_9c6946a8afcc045d);
  function_1497200497185b09(var_9c6946a8afcc045d);
}

function function_f8bf4f2c7f0e6814(var_9c6946a8afcc045d, var_77134b30ec766478) {
  level endon(#"game_ended");
  self endon(#"twins_interrupted");
  self endon(#"hash_ac9772d9f24de85e");
  var_eaa4291dfe5f4af1 = arraycopy(self.var_b95e8831b9dd5f42);

  if(isDefined(var_77134b30ec766478)) {
    self.var_77134b30ec766478 = var_77134b30ec766478;
    var_eaa4291dfe5f4af1 = arrayremove(var_eaa4291dfe5f4af1, var_77134b30ec766478);
  } else {
    self.var_77134b30ec766478 = utility::array_random(var_eaa4291dfe5f4af1);
  }

  for(var_eaa4291dfe5f4af1 = arrayremove(var_eaa4291dfe5f4af1, self.var_77134b30ec766478); true; var_eaa4291dfe5f4af1 = arrayremove(var_eaa4291dfe5f4af1, self.var_77134b30ec766478)) {
    self.var_77134b30ec766478.script_scenescriptbundle = "sat_cin_zm_vig_mantis_sisters_draw_chalk";

    if(var_eaa4291dfe5f4af1.size == 0) {
      var_eaa4291dfe5f4af1 = arraycopy(self.var_b95e8831b9dd5f42);
    }

    self.var_77134b30ec766478 thread scene::play(undefined, "chalk_03");
    self.var_2a345ab3ef50328c = self.var_77134b30ec766478 scene::get_entities();

    foreach(model in self.var_2a345ab3ef50328c) {
      if(isDefined(model) && issubstr(model.model, "npc_sister")) {
        if(isDefined(level.var_d61ad599a05754c7) && !isDefined(level.var_d61ad599a05754c7.var_153630c0ec936e7b) && model.model == "body_c_sat_zmb_dlc2_npc_sister_spectral") {
          level.var_d61ad599a05754c7.var_153630c0ec936e7b = model;
        }

        if(isDefined(level.var_d61ad599a05754c7) && !isDefined(level.var_d61ad599a05754c7.var_b475dbc771be7074) && model.model == "body_c_sat_zmb_dlc2_npc_sister_skeletal") {
          level.var_d61ad599a05754c7.var_b475dbc771be7074 = model;
        }

        model utility::function_7c10ea82c1e305b8("reveal", "invisible");
      }
    }

    wait 0.5;

    foreach(model in self.var_2a345ab3ef50328c) {
      if(isDefined(model) && issubstr(model.model, "npc_sister")) {
        model castshadows();
        model utility::function_7c10ea82c1e305b8("reveal", "reveal_in");
      }
    }

    function_17e012098dda3f8e(var_9c6946a8afcc045d);
    var_e46fe972715a0978 = 3;
    wait level.var_d61ad599a05754c7.var_13479f929b9bc1de[var_9c6946a8afcc045d].var_3934681094ba96e3 - var_e46fe972715a0978;

    foreach(model in self.var_2a345ab3ef50328c) {
      if(isDefined(model) && issubstr(model.model, "npc_sister")) {
        model utility::function_7c10ea82c1e305b8("reveal", "reveal_out");
      }
    }

    wait var_e46fe972715a0978;

    if(self.var_77134b30ec766478) {
      self.var_77134b30ec766478 thread scene::stop();
    }

    function_9732189d573c8d81();
    self.var_77134b30ec766478 = utility::array_random(var_eaa4291dfe5f4af1);
  }
}

function function_5318b5a351d8177c() {
  if(isDefined(self.var_77134b30ec766478)) {
    function_9732189d573c8d81();
    var_2a345ab3ef50328c = self.var_77134b30ec766478 scene::get_entities();

    foreach(model in var_2a345ab3ef50328c) {
      if(isDefined(model) && issubstr(model.model, "npc_sister")) {
        model utility::function_7c10ea82c1e305b8("reveal", "reveal_out");
      }
    }

    var_e46fe972715a0978 = 3;
    wait var_e46fe972715a0978;
    self.var_77134b30ec766478 thread scene::stop();
  }
}

function function_1497200497185b09(var_9c6946a8afcc045d) {
  level endon(#"game_ended");
  level endon(#"end_twins_charge_check");
  var_dd91a89588e34e15 = gettime();
  thread function_ed06d60ac0352819(var_9c6946a8afcc045d);

  while(true) {
    if(utility::ent_flag("twins_interrupted")) {
      self.var_5ac3af3dfe03f618 delete();
      utility::ent_flag_clear("played_charge_beam_vfx");
      function_ca92ec6049b52b59(0);
      thread function_5318b5a351d8177c();
      self.var_79b398d3a94e2a7d = gettime();
      self.var_f80ba8d2cdfd81c9 = level.var_d61ad599a05754c7.var_13479f929b9bc1de[var_9c6946a8afcc045d].var_9c7f51aca0dd6e3c;
      wait self.var_f80ba8d2cdfd81c9;
      self.var_79b398d3a94e2a7d = undefined;
      self.var_f80ba8d2cdfd81c9 = undefined;
      function_d4e54ec76447ee4e();
      utility::ent_flag_clear("twins_interrupted");
      var_dd91a89588e34e15 = gettime();
      thread function_ed06d60ac0352819(var_9c6946a8afcc045d);
      thread function_f8bf4f2c7f0e6814(var_9c6946a8afcc045d);
      wait 1;
      namespace_cace12b3d18a26e6::function_3176083662ac618d(1, 0);
    }

    if(!utility::ent_flag("played_charge_beam_vfx")) {
      utility::ent_flag_set("played_charge_beam_vfx");
      self.var_5ac3af3dfe03f618 = playfxontagsbetweenclients(level._effect["dark_energy_beam"], self.var_2493d58589b9976, "tag_origin", self.mdl, "tag_origin");
    }

    if(gettime() - var_dd91a89588e34e15 > utility::function_4b74c15943231980(level.var_d61ad599a05754c7.var_13479f929b9bc1de[var_9c6946a8afcc045d].var_288bcccb53c9380c)) {
      self notify(#"hash_ac9772d9f24de85e");
      self.var_6eb21481f208c57f = 1;

      if(isDefined(self.var_5ac3af3dfe03f618)) {
        self.var_5ac3af3dfe03f618 delete();
      }

      self.var_2493d58589b9976 delete();

      if(isDefined(self.var_c433dfcc41ca3aba)) {
        self.var_c433dfcc41ca3aba freescriptable();
      }

      function_5318b5a351d8177c();
      function_ca92ec6049b52b59(0);
      utility::ent_flag_clear("played_charge_beam_vfx");
      level utility::flag_set(self.script_noteworthy + "_finish_charge");
      break;
    }

    waitframe();
  }
}

function function_ca92ec6049b52b59(var_ae740a76f0c8ef99) {
  if(var_ae740a76f0c8ef99) {
    zm_quest::function_fba942a1cfd85f5d(1, 1, #"mantis_mq", #"hash_d8e3443bb8a32f8");
    zm_quest::function_cd1f2fee4749fb0a(1, #"mantis_mq", #"hash_d8e3443bb8a32f8");
    zm_quest::function_9f49b2a045ece8ae(999, 1, #"mantis_mq", #"hash_d8e3443bb8a32f8");
    return;
  }

  zm_quest::function_fba942a1cfd85f5d(0, 1, #"mantis_mq", #"hash_d8e3443bb8a32f8");
}

function function_ed06d60ac0352819(var_9c6946a8afcc045d) {
  level endon(#"game_ended");
  self endon(#"hash_ac9772d9f24de85e");
  self.var_2493d58589b9976.maxhealth = level.var_d61ad599a05754c7.var_13479f929b9bc1de[var_9c6946a8afcc045d].twinshealth;
  self.var_2493d58589b9976.maxhealth *= 1 + (level.players.size - 1) * level.var_d61ad599a05754c7.var_13479f929b9bc1de[var_9c6946a8afcc045d].var_2670bde29175b63a;
  self.var_2493d58589b9976.var_cce7c67ea2da8902 = self.var_2493d58589b9976.maxhealth;
  self.var_2493d58589b9976 utility::function_7c10ea82c1e305b8("base", "idle");
  function_ca92ec6049b52b59(1);
  self.mdl.sbl utility::function_32b24db3127bff40("vfx", "shield");
  self.mdl.sbl utility::function_32b24db3127bff40("defend", "charging");

  while(true) {
    self.var_2493d58589b9976 waittill(#"damage", amount, attacker, direction_vec, damagelocation, meansofdeath, modelname, tagname, partname, dflags, objweapon);
    self.var_2493d58589b9976.var_cce7c67ea2da8902 -= 10;

    if(!isDefined(attacker) || isPlayer(attacker)) {
      continue;
    }

    health_percentage = self.var_2493d58589b9976.var_cce7c67ea2da8902 / self.var_2493d58589b9976.maxhealth;
    health_percentage = clamp(health_percentage, 0, 1);
    zm_quest::function_9f49b2a045ece8ae(health_percentage * 999, 1, #"mantis_mq", #"hash_d8e3443bb8a32f8");

    if(damagelocation) {
      playFX(utility::getfx("twins_shield_dmg"), damagelocation);
      playsoundatpos(damagelocation, #"hash_cf9d219d8ffe5510");
    }

    if(health_percentage <= 0.75 && health_percentage > 0.25) {
      self.mdl.sbl utility::function_32b24db3127bff40("vfx", "shield_75");
      level notify(#"twins_shield_75_percent_health");
    } else if(health_percentage <= 0.25 && health_percentage > 0) {
      self.mdl.sbl utility::function_32b24db3127bff40("vfx", "shield_25");
      level notify(#"hash_43ba060b09af25e1");
    }

    if(self.var_2493d58589b9976.var_cce7c67ea2da8902 <= 0) {
      self.mdl.sbl utility::function_32b24db3127bff40("vfx", "break");
      self.mdl.sbl utility::function_32b24db3127bff40("defend", "off");
      namespace_cace12b3d18a26e6::function_3176083662ac618d(0, 0);
      utility::ent_flag_set("twins_interrupted");
      level notify(#"boss_fight_defend_fail");
      self.var_2493d58589b9976.var_94bcef0b627f1aca = 0;
      break;
    }
  }
}

function function_17e012098dda3f8e(var_9c6946a8afcc045d) {
  if(!self.var_2493d58589b9976) {
    return;
  }

  self.var_5911abf1264f0db6 = function_e7c0e49a6dfb39a1(level.var_d61ad599a05754c7.var_13479f929b9bc1de[var_9c6946a8afcc045d]);
  self.var_9524d11c526b9612 = [];
  self.attractor = zombie_attractor_manager::add_attractor(self.var_2493d58589b9976, 0, 5000, 1, &function_80efae62daeafeb5, &function_16248599b926f7a3, undefined, undefined, undefined, &function_3023715435c56ff6);
  zombie_attractor_manager::function_a2aab3762aaa055f(self.attractor, self.var_2493d58589b9976.origin, (100, 100, 100), self.var_2493d58589b9976.angles);
  thread function_ef9c8deb26cb1006();
}

function function_9732189d573c8d81() {
  self notify(#"hash_95a419f4e1cd8c1");

  if(isDefined(self.attractor)) {
    zombie_attractor_manager::remove_attractor(self.attractor);
  }

  self.var_9524d11c526b9612 = [];
}

function function_ef9c8deb26cb1006() {
  self endon(#"hash_95a419f4e1cd8c1");
  level endon(#"game_ended");

  while(isDefined(self.attractor) && isDefined(self.var_2493d58589b9976)) {
    var_88d13efd88d2ed1 = getaiarrayinradius(self.var_2493d58589b9976.origin, 5000, zm_utility::function_bd2c15d9f0354e97());
    var_c317e68aa8ae7038 = [];

    foreach(zombie in var_88d13efd88d2ed1) {
      if(!isalive(zombie)) {
        continue;
      }

      if(zombie.aicategory == "hvt" || zombie.aicategory == "elite" || zombie.aicategory == "special") {
        continue;
      }

      if(!zombie.var_3560a025e5b8ce5f) {
        continue;
      }

      var_c317e68aa8ae7038[var_c317e68aa8ae7038.size] = zombie;
    }

    var_85824f5224da992b = [];

    foreach(zombie in var_c317e68aa8ae7038) {
      if(isDefined(zombie.subclass) && zombie.subclass != "zombie_methone") {
        var_85824f5224da992b[var_85824f5224da992b.size] = zombie;
      }
    }

    var_85824f5224da992b = sortbydistance(var_85824f5224da992b, self.var_2493d58589b9976.origin, 0);
    var_e30137a573592f8e = [];

    foreach(zombie in var_85824f5224da992b) {
      var_e30137a573592f8e[var_e30137a573592f8e.size] = zombie;
    }

    var_64d3b559c144e9f3 = [];

    for(i = 0; i < var_e30137a573592f8e.size && var_64d3b559c144e9f3.size < self.var_5911abf1264f0db6; i++) {
      zombie = var_e30137a573592f8e[i];

      if(!arraycontains(self.var_9524d11c526b9612, zombie)) {
        zombie thread function_4fe154ad5da80d6(self);
      }

      zombie val::set("mantis_boss_fight_twin", "ignore_cleanup", 1);
      var_64d3b559c144e9f3[var_64d3b559c144e9f3.size] = zombie;
    }

    self.var_9524d11c526b9612 = var_64d3b559c144e9f3;
    waitframe();
  }
}

function function_4fe154ad5da80d6(var_576d220b01160c72) {
  self notify(#"hash_fc97505b4752bbf6");
  self endon(#"hash_fc97505b4752bbf6");
  self waittill(#"death");

  if(isDefined(var_576d220b01160c72) && isDefined(var_576d220b01160c72.var_9524d11c526b9612)) {
    var_576d220b01160c72.var_9524d11c526b9612 = arrayremove(var_576d220b01160c72.var_9524d11c526b9612, self);
  }
}

function function_d4e54ec76447ee4e() {
  var_88228f48a187a03a = 100;
  var_1852ba9fa0ffcf45 = getplayersinradius(self.origin, var_88228f48a187a03a);

  foreach(player in var_1852ba9fa0ffcf45) {
    if(!isalive(player)) {
      continue;
    }

    var_20b53a735931960b = vectorNormalize(player.origin - self.origin);

    if(lengthsquared(var_20b53a735931960b) <= 0) {
      var_20b53a735931960b = (0, 1, 0);
    }

    var_b777a21fa7a249c0 = math::function_235fe1fdb403e4b2(var_20b53a735931960b, 45);
    player knockback(var_b777a21fa7a249c0, 500, 1);
  }

  var_c9649a1a2513de8e = getaiarrayinradius(self.origin, var_88228f48a187a03a, zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in var_c9649a1a2513de8e) {
    if(!isalive(zombie)) {
      continue;
    }

    zombie zombie_knockdown::function_6fc167d4a3590991(self.origin, 400, 45);
  }
}

function function_80efae62daeafeb5(attractor, zombie) {
  proxy = attractor.source;

  if(!isDefined(proxy)) {
    return zombie.origin;
  }

  var_43a5cb06ea27f68e = vectorNormalize(zombie.origin - proxy.origin);
  goal_pos = proxy.origin + var_43a5cb06ea27f68e * 100;
  return goal_pos;
}

function function_3023715435c56ff6(attractor, zombie) {
  proxy = attractor.source;

  if(!isDefined(proxy)) {
    return zombie.origin;
  }

  var_43a5cb06ea27f68e = vectorNormalize(zombie.origin - proxy.origin);
  var_43a1320e40ed2db = proxy.origin + var_43a5cb06ea27f68e * 60;
  return var_43a1320e40ed2db;
}

function function_16248599b926f7a3(attractor, zombie) {
  if(zombie.aicategory == "hvt" || zombie.aicategory == "elite" || zombie.aicategory == "special") {
    return 0;
  }

  proxy = attractor.source;

  if(!isDefined(proxy)) {
    return 0;
  }

  var_576d220b01160c72 = undefined;

  foreach(var_ed100f9a07836d02 in level.var_d61ad599a05754c7.var_dd5147eb36a3795b) {
    if(var_ed100f9a07836d02.var_2493d58589b9976 == proxy) {
      var_576d220b01160c72 = var_ed100f9a07836d02;
      break;
    }
  }

  if(!isDefined(var_576d220b01160c72)) {
    return 1;
  }

  var_b7581b3aa2f7fc6 = var_576d220b01160c72.origin - zombie.origin;

  if(zombie.enemy) {
    angle = math::anglebetweenvectors(var_b7581b3aa2f7fc6, zombie.enemy.origin - zombie.origin);

    if(angle < 30) {
      return 0;
    }
  }

  return arraycontains(var_576d220b01160c72.var_9524d11c526b9612, zombie);
}

function function_e7c0e49a6dfb39a1(var_13479f929b9bc1de) {
  values = [var_13479f929b9bc1de.var_a45451a4855642c3, var_13479f929b9bc1de.var_a4475fa485484d08, var_13479f929b9bc1de.var_a44b65a4854c5011, var_13479f929b9bc1de.var_a46163a485647ede];
  return values[clamp(level.players.size, 1, 4) - 1];
}

function private function_55722f30e86c3340(var_9c6946a8afcc045d) {
  level endon(#"game_ended");
  level endon(#"end_twins_charge_check");
  self endon(#"hash_ac9772d9f24de85e");

  if(var_9c6946a8afcc045d == "phase_2") {
    function_75e426eceaa09c05();
    return;
  }

  if(var_9c6946a8afcc045d == "phase_3") {
    function_8d99d647853e9a4f();
  }
}

function private function_75e426eceaa09c05() {
  level endon(#"game_ended");
  level endon(#"end_twins_charge_check");
  self endon(#"hash_ac9772d9f24de85e");

  while(true) {
    wait getdvarfloat(@ "hash_189f02e4362be76d", 4);

    if(utility::ent_flag("twins_interrupted")) {
      continue;
    }

    if(!isalive(level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd)) {
      continue;
    }

    player_radius = getdvarfloat(@ "hash_1b9d504fb600c1f4", 600);
    closest_player = undefined;
    closest_dist = player_radius;

    foreach(player in level.players) {
      if(!isalive(player) || player.sessionstate == "spectator") {
        continue;
      }

      dist = distance(player.origin, self.origin);

      if(dist < closest_dist) {
        closest_dist = dist;
        closest_player = player;
      }
    }

    if(isDefined(closest_player)) {
      level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd namespace_d04d766be51d04ca::function_c291d57fcba11539(closest_player);
    }
  }
}

function private function_8d99d647853e9a4f() {
  level endon(#"game_ended");
  level endon(#"end_twins_charge_check");
  self endon(#"hash_ac9772d9f24de85e");
  self endon(#"death");

  while(true) {
    wait getdvarfloat(@ "hash_5d3a6cf856329e1", 4);

    if(utility::ent_flag("twins_interrupted")) {
      continue;
    }

    if(!isalive(level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd)) {
      continue;
    }

    player_radius = getdvarfloat(@ "hash_1b9d504fb600c1f4", 600);
    var_7d3c1031c8e3dfd7 = 0;

    foreach(player in level.players) {
      if(!isalive(player) || player.sessionstate == "spectator") {
        continue;
      }

      if(distance(player.origin, self.origin) < player_radius) {
        var_7d3c1031c8e3dfd7 = 1;
        break;
      }
    }

    if(!var_7d3c1031c8e3dfd7) {
      continue;
    }

    level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd.var_5882e5e64b6302a7 = function_5713d46873b29625(level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd.var_5882e5e64b6302a7 ?? []);

    if(level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd.var_5882e5e64b6302a7.size > 0) {
      continue;
    }

    var_1cba294fbc5d954e = getdvarfloat(@ "hash_bdd4347ad0cb77bc", 512);
    spawn_pos = getrandomnavpoint(self.origin, var_1cba294fbc5d954e);

    if(isDefined(spawn_pos)) {
      level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd namespace_7bea111065a57544::function_8bbe02be5742aadb(spawn_pos, (0, 0, 0));
    }
  }
}

function private function_7f95d1e98f031945() {
  var_cd7737a3a875c433 = [];

  foreach(var_ed100f9a07836d02 in level.var_d61ad599a05754c7.var_dd5147eb36a3795b) {
    if(!var_ed100f9a07836d02.var_6eb21481f208c57f) {
      var_cd7737a3a875c433[var_cd7737a3a875c433.size] = var_ed100f9a07836d02;
    }
  }

  var_79568476e3c041 = 999999;
  var_4629425b6bba982f = level.players[0];

  foreach(player in level.players) {
    foreach(var_ed100f9a07836d02 in var_cd7737a3a875c433) {
      var_b6081b1b6ba5e8b5 = distance(player.origin, var_ed100f9a07836d02.origin);

      if(var_b6081b1b6ba5e8b5 < var_79568476e3c041) {
        var_79568476e3c041 = var_b6081b1b6ba5e8b5;
        var_4629425b6bba982f = player;
      }
    }
  }

  var_7266749a13485d9f = function_47c86977a18df38b(var_cd7737a3a875c433, var_4629425b6bba982f.origin);
  return var_7266749a13485d9f;
}

function private function_5d3e01181b50b579(var_6865251be0ab2f11) {
  model = level.var_d61ad599a05754c7.var_2d7524092817db6;
  origin = undefined;

  if(var_6865251be0ab2f11) {
    origin = var_6865251be0ab2f11.origin;
  } else {
    var_dc6eada085cb2c51 = playerphysicstrace(level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd.origin, level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd.origin - (0, 0, 1000));
    origin = var_dc6eada085cb2c51;
  }

  orb = utility::spawn_model(model, origin, (0, 0, 0));
  assert(orb);
  level utility::thread_on_notify("end_twins_charge_check", &function_134f0235503cab98, orb, orb, "death");
  return orb;
}

function private function_134f0235503cab98() {
  orb = self;
  orb endon(#"death");
  orb utility::function_32b24db3127bff40("base", "off");
  wait 0.2;
  orb delete();
}

function private function_b8fb29ed2fbdf605(var_347996ed06f3b3b6) {
  self endon(#"death");
  function_9fbff5eea6552666();
  start_pos = self.origin;
  goal_pos = var_347996ed06f3b3b6.origin + (0, 0, self.var_8af9d970a8903cb4);
  self.var_60a18c5f2be41b5a = goal_pos;
  self.var_7c4e3c3f24e80249 = start_pos;
  self.var_b42113496b2ef39d = distance(start_pos, goal_pos);
  self.var_342a3773efbbba86 = 0;
  self.var_b83dff08fe1cf88f = (0, 0, 0);
  self.var_9b8a5886d70936e4 = gettime();
  self.var_90223d894055c5cf = goal_pos;
  self.var_f4411affa8adb321 = function_ac9db6eb0771a101(start_pos, goal_pos);
  self.var_6cb21036bc3a353a = 0;
  var_48ee71281f56f926 = gettime();

  thread function_3623514a82882d59();

  while(true) {
    current_time = gettime();
    dt = (current_time - var_48ee71281f56f926) / 1000;
    var_48ee71281f56f926 = current_time;

    if(dt <= 0) {
      waitframe();
      continue;
    }

    new_goal = var_347996ed06f3b3b6.origin + (0, 0, self.var_8af9d970a8903cb4);

    if(distancesquared(new_goal, self.var_90223d894055c5cf) > 40000) {
      self.var_60a18c5f2be41b5a = new_goal;
      self.var_90223d894055c5cf = new_goal;
      self.var_f4411affa8adb321 = function_ac9db6eb0771a101(self.origin, new_goal);
      self.var_6cb21036bc3a353a = 0;
    }

    progress = clamp(self.var_342a3773efbbba86 / self.var_b42113496b2ef39d, 0, 1);
    var_13748fe339515297 = function_b66d1c9caf187370();

    if(!isDefined(var_13748fe339515297)) {
      var_13748fe339515297 = self.var_60a18c5f2be41b5a;
    }

    var_ea40e0af76de736d = var_13748fe339515297 - self.origin;
    var_a95487008e528dc0 = length(var_ea40e0af76de736d);

    if(var_a95487008e528dc0 > 0.1) {
      var_ea40e0af76de736d = vectorNormalize(var_ea40e0af76de736d);
    } else {
      var_ea40e0af76de736d = (0, 0, 0);
    }

    target_speed = function_a5ec6ce1deec9546(progress);
    var_cc08a46a97cb46f7 = function_ecbb4943ed884d22();

    if(isDefined(var_cc08a46a97cb46f7) && length(self.var_b83dff08fe1cf88f) > 0.1) {
      var_f9799ea0b30393bf = vectorNormalize(self.var_b83dff08fe1cf88f);
      var_483ecb9c911aebb7 = vectorNormalize(var_cc08a46a97cb46f7 - var_13748fe339515297);
      var_adc539164317feb6 = function_56d6de7704dd35ff(var_f9799ea0b30393bf, var_483ecb9c911aebb7);
      target_speed *= var_adc539164317feb6;
    }

    var_bc49bdf2afb2cba8 = distance(self.origin, self.var_60a18c5f2be41b5a);
    var_90fe1c096fd7b4a3 = target_speed * target_speed / 2 * self.var_8fa4788ccb40d964;

    if(var_bc49bdf2afb2cba8 < var_90fe1c096fd7b4a3 && var_90fe1c096fd7b4a3 > 0) {
      var_f0933ffe64d13d81 = sqrt(var_bc49bdf2afb2cba8 / var_90fe1c096fd7b4a3);
      var_f0933ffe64d13d81 = max(var_f0933ffe64d13d81, 0.1);
      target_speed *= var_f0933ffe64d13d81;
    }

    var_bc973bf67150a3d1 = function_6ad8ed189e04c33d(var_347996ed06f3b3b6.origin);

    if(!var_bc973bf67150a3d1) {
      target_speed *= self.var_29ab7a96cdecafba;
    }

    var_24795e5bce344006 = var_ea40e0af76de736d * target_speed;
    var_684bb82bc01c0a99 = var_24795e5bce344006 - self.var_b83dff08fe1cf88f;
    var_eb0aa50480cabe82 = self.var_8fa4788ccb40d964 * dt;

    if(length(var_684bb82bc01c0a99) <= var_eb0aa50480cabe82) {
      self.var_b83dff08fe1cf88f = var_24795e5bce344006;
    } else {
      var_6f44941112d9c77b = vectorNormalize(var_684bb82bc01c0a99);
      self.var_b83dff08fe1cf88f += var_6f44941112d9c77b * var_eb0aa50480cabe82;
    }

    current_speed = length(self.var_b83dff08fe1cf88f);

    if(current_speed > 0.1) {
      var_f9799ea0b30393bf = vectorNormalize(self.var_b83dff08fe1cf88f);
      var_8c41ceb327043734 = lerp(var_f9799ea0b30393bf, var_ea40e0af76de736d, self.var_6b06865d0f79e0ee);
      var_8c41ceb327043734 = vectorNormalize(var_8c41ceb327043734);
      self.var_b83dff08fe1cf88f = var_8c41ceb327043734 * current_speed;
    }

    movement = self.var_b83dff08fe1cf88f * dt;
    var_9b6964675145d117 = function_5a46a065642663b0(current_time) * dt;
    var_c818623cd33b9a99 = function_bb37821d68b19bd4(current_time) * dt;
    var_a5866773ecfc542c = (0, 0, 0);

    if(!var_bc973bf67150a3d1) {}

    new_pos = self.origin + movement + var_9b6964675145d117 + var_c818623cd33b9a99 + var_a5866773ecfc542c;
    var_ea486d5f57ea6b66 = function_8958569b9d068f64(self.origin, new_pos);
    new_pos = var_ea486d5f57ea6b66.position;

    if(var_ea486d5f57ea6b66.bounced) {
      self.var_b83dff08fe1cf88f = var_ea486d5f57ea6b66.velocity;
    }

    self.var_342a3773efbbba86 += distance(self.origin, new_pos);
    self.origin = new_pos;
    function_c725c45a74c00b8c();

    if(var_a95487008e528dc0 < 100) {
      self.var_6cb21036bc3a353a++;
    }

    if(distance2d(self.origin, self.var_60a18c5f2be41b5a) < 30) {}

    waitframe();
  }
}

function private function_9fbff5eea6552666() {
  settings = level.var_d61ad599a05754c7;
  self.var_6da40123bfffc53d = getdvarfloat(@ "hash_c61440b63331a053", settings.var_d07e037c6b464a34 ?? 200);
  self.var_39e94fcc05acdad2 = getdvarfloat(@ "hash_95ffaeadf1b55b54", settings.var_866c19b01728299d ?? 600);
  self.var_8fa4788ccb40d964 = getdvarfloat(@ "hash_bfeb599b5a71279a", settings.var_ed986d78eb317490 ?? 150);
  self.var_6b06865d0f79e0ee = getdvarfloat(@ "hash_f714e1844f75abe0", settings.var_ac3a72eca9614929 ?? 0.3);
  self.var_7eaf88aa07ce3d3b = getdvarfloat(@ "hash_1a593786a16118a5", settings.var_e6ce268bfd284469 ?? 0.4);
  self.var_cb1731eb6ddc8fee = getdvarfloat(@ "hash_b46703caa47553e8", settings.var_e3c2ac9fcfd8c969 ?? 0.6);
  self.var_5094bacba8c0637c = getdvarfloat(@ "hash_feac15967c65e2d6", settings.var_aef1ddbdd1302ad ?? 80);
  self.var_fb71e00274dd3a4c = getdvarfloat(@ "hash_781fba67fe9394a2", settings.var_f669562d26db78fb ?? 0.2);
  self.var_8af9d970a8903cb4 = getdvarfloat(@ "hash_9ba70bc61b3364b2", settings.var_5a7fba6ed06b555 ?? 80);
  self.var_ef3e5fd7b18a89ff = getdvarfloat(@ "hash_441213e90d43cd85", settings.var_51b0a88b4cbc8abd ?? 80);
  self.var_1de537e5e0b5ca81 = getdvarfloat(@ "hash_b1331d2ec5b3af73", settings.var_80b660108d58f4b ?? 0.3);
  self.var_c5d0730663f8c8e0 = getdvarfloat(@ "hash_3e42d783997995a6", settings.var_ebe0609bbd5a07fb ?? 300);
  self.var_15ebf1b04a316c80 = getdvarfloat(@ "hash_9b19112f5bc4b442", settings.var_44377bd2d6893340 ?? 600);
  self.var_662b2523f10998fa = getdvarfloat(@ "hash_e309d46c21557550", settings.var_b57ab356d9dfe739 ?? 0.5);
  self.var_29ab7a96cdecafba = getdvarfloat(@ "hash_a589e6237b4a26a8", settings.var_80e2f41143cffee8 ?? 0.3);
  self.var_b79c2ee82ed858cc = getdvarfloat(@ "hash_f6a579b62ef1ffe6", settings.var_19e016cb93c64f32 ?? 250);
  self.var_a53404ec5283b5af = getdvarfloat(@ "hash_ad60fe5279c4e849", settings.var_3df2fc04bcb8c892 ?? 80);
  self.var_6a1aa65966401791 = getdvarfloat(@ "hash_99ce1cd9060fd767", settings.var_f65206af4898988a ?? 200);
  self.var_673f87f906d5598a = getdvarfloat(@ "hash_3fedfbad0e97aba4", settings.var_b318cf494148e84a ?? 45);
}

function private function_ac9db6eb0771a101(start_pos, goal_pos) {
  var_bc49bdf2afb2cba8 = distance(start_pos, goal_pos);
  var_acd1d0de24cfedd6 = var_bc49bdf2afb2cba8 < 500 ? var_bc49bdf2afb2cba8 / 10 : 50;
  var_acd1d0de24cfedd6 = max(var_acd1d0de24cfedd6, 20);
  var_75d1a0bb28b6e60c = getclosestpointonnavmesh(start_pos, start_pos, 500);
  var_2b3b9b6ee4e5a573 = getclosestpointonnavmesh(goal_pos, goal_pos, 500);

  if(!isDefined(var_75d1a0bb28b6e60c)) {
    var_75d1a0bb28b6e60c = start_pos;
  }

  if(!isDefined(var_2b3b9b6ee4e5a573)) {
    var_2b3b9b6ee4e5a573 = goal_pos;
  }

  var_9efaf4c442dd3967 = self findsplinepath(var_75d1a0bb28b6e60c, var_2b3b9b6ee4e5a573, 200, 200, var_acd1d0de24cfedd6, (0, 0, 0), (0, 0, 0), 100, 0.25, 0, "small_veh_jump", undefined, 0, 2);

  if(!isDefined(var_9efaf4c442dd3967) || var_9efaf4c442dd3967.size <= 2) {
    var_9efaf4c442dd3967 = [];
    num_points = int(var_bc49bdf2afb2cba8 / 100);
    num_points = clamp(num_points, 3, 128);

    for(i = 0; i <= num_points; i++) {
      t = i / float(num_points);
      point = lerp(start_pos, goal_pos, t);
      height_offset = i == num_points ? self.var_8af9d970a8903cb4 * 0.5 : self.var_8af9d970a8903cb4;
      point = (point[0], point[1], point[2] + height_offset);
      var_9efaf4c442dd3967[var_9efaf4c442dd3967.size] = point;
    }

    return var_9efaf4c442dd3967;
  }

  if(var_9efaf4c442dd3967.size >= 128) {
    var_9efaf4c442dd3967 = utility::array_slice(var_9efaf4c442dd3967, 0, 127);
  }

  var_507a8770e2c0aede = [];
  last_index = var_9efaf4c442dd3967.size - 1;

  for(i = 0; i < var_9efaf4c442dd3967.size; i++) {
    point = var_9efaf4c442dd3967[i];

    if(isDefined(point)) {
      height_offset = i == last_index ? self.var_8af9d970a8903cb4 * 0.5 : self.var_8af9d970a8903cb4;
      var_91a3f663c804e3d9 = (point[0], point[1], point[2] + height_offset);
      var_507a8770e2c0aede[var_507a8770e2c0aede.size] = var_91a3f663c804e3d9;
    }
  }

  last_point = var_507a8770e2c0aede[var_507a8770e2c0aede.size - 1];
  var_507a8770e2c0aede[var_507a8770e2c0aede.size] = (goal_pos[0], goal_pos[1], last_point[2]);
  return var_507a8770e2c0aede;
}

function private function_b66d1c9caf187370() {
  if(!isDefined(self.var_f4411affa8adb321) || self.var_f4411affa8adb321.size == 0) {
    return;
  }

  index = clamp(self.var_6cb21036bc3a353a, 0, self.var_f4411affa8adb321.size - 1);
  return self.var_f4411affa8adb321[index];
}

function private function_ecbb4943ed884d22() {
  if(!isDefined(self.var_f4411affa8adb321) || self.var_f4411affa8adb321.size == 0) {
    return;
  }

  index = self.var_6cb21036bc3a353a + 1;

  if(index >= self.var_f4411affa8adb321.size) {
    return;
  }

  return self.var_f4411affa8adb321[index];
}

function private function_a5ec6ce1deec9546(progress) {
  var_14ffe7c7ff1f1f40 = sin(progress * 180);
  var_14ffe7c7ff1f1f40 = max(var_14ffe7c7ff1f1f40, 0.2);
  return math::lerp(self.var_6da40123bfffc53d, self.var_39e94fcc05acdad2, var_14ffe7c7ff1f1f40);
}

function private function_56d6de7704dd35ff(var_f9799ea0b30393bf, var_483ecb9c911aebb7) {
  dot = vectordot(var_f9799ea0b30393bf, var_483ecb9c911aebb7);
  return math::remap(dot, -1, 1, self.var_7eaf88aa07ce3d3b, 1);
}

function private function_5a46a065642663b0(current_time) {
  current_speed = length(self.var_b83dff08fe1cf88f);

  if(current_speed < 1) {
    return (0, 0, 0);
  }

  var_4e09b54e3981b420 = vectorNormalize(self.var_b83dff08fe1cf88f);
  var_8b69ebbd466a77c7 = vectorcross(var_4e09b54e3981b420, (0, 0, 1));

  if(length(var_8b69ebbd466a77c7) < 0.1) {
    var_8b69ebbd466a77c7 = vectorcross(var_4e09b54e3981b420, (1, 0, 0));
  }

  var_8b69ebbd466a77c7 = vectorNormalize(var_8b69ebbd466a77c7);
  var_2f8186549fe62e97 = self.var_39e94fcc05acdad2 - self.var_6da40123bfffc53d;

  if(var_2f8186549fe62e97 > 0) {
    var_a686aa55b20004d9 = (current_speed - self.var_6da40123bfffc53d) / var_2f8186549fe62e97;
    var_a686aa55b20004d9 = clamp(var_a686aa55b20004d9, 0, 1);
    var_5197382d6a340a65 = 0.2 + var_a686aa55b20004d9 * 0.8;
  } else {
    var_5197382d6a340a65 = 1;
  }

  time_s = (current_time - self.var_9b8a5886d70936e4) / 1000;
  var_e453cfa1e845f957 = self.var_fb71e00274dd3a4c * var_5197382d6a340a65;
  var_867abd4486f03443 = time_s * var_e453cfa1e845f957 * 360;
  var_9b6964675145d117 = var_8b69ebbd466a77c7 * sin(var_867abd4486f03443) * self.var_5094bacba8c0637c;
  return var_9b6964675145d117;
}

function private function_bb37821d68b19bd4(current_time) {
  current_speed = length(self.var_b83dff08fe1cf88f);
  var_2f8186549fe62e97 = self.var_39e94fcc05acdad2 - self.var_6da40123bfffc53d;

  if(var_2f8186549fe62e97 > 0) {
    var_a686aa55b20004d9 = (current_speed - self.var_6da40123bfffc53d) / var_2f8186549fe62e97;
    var_a686aa55b20004d9 = clamp(var_a686aa55b20004d9, 0, 1);
    var_5197382d6a340a65 = 0.2 + var_a686aa55b20004d9 * 0.8;
  } else {
    var_5197382d6a340a65 = 1;
  }

  time_s = (current_time - self.var_9b8a5886d70936e4) / 1000;
  var_e453cfa1e845f957 = self.var_1de537e5e0b5ca81 * var_5197382d6a340a65;
  var_32592ae204e65ab5 = time_s * var_e453cfa1e845f957 * 360;
  var_c818623cd33b9a99 = (0, 0, sin(var_32592ae204e65ab5) * self.var_ef3e5fd7b18a89ff);
  return var_c818623cd33b9a99;
}

function private function_dfd77d6c755c8f2f(current_time, var_d400165710de8af) {
  time_s = (current_time - self.var_9b8a5886d70936e4) / 1000;
  freq = 0.15;
  amplitude = 100;
  phase = time_s * freq * 360;

  if(length(var_d400165710de8af) < 0.1) {
    return (0, 0, 0);
  }

  var_dc6b0f6e8da7c9f0 = vectorNormalize(var_d400165710de8af);
  var_8b69ebbd466a77c7 = vectorcross(var_dc6b0f6e8da7c9f0, (0, 0, 1));

  if(length(var_8b69ebbd466a77c7) < 0.1) {
    var_8b69ebbd466a77c7 = vectorcross(var_dc6b0f6e8da7c9f0, (1, 0, 0));
  }

  var_8b69ebbd466a77c7 = vectorNormalize(var_8b69ebbd466a77c7);
  local_x = sin(phase) * amplitude;
  local_z = sin(phase * 2) * amplitude * 0.5;
  offset = var_8b69ebbd466a77c7 * local_x + (0, 0, local_z);
  return offset;
}

function private function_6ad8ed189e04c33d(var_f78abcfc51cda60) {
  var_d7cb9e828056b254 = distance(self.origin, var_f78abcfc51cda60);

  foreach(player in level.players) {
    if(!isalive(player)) {
      continue;
    }

    var_7e80951ba23b9b78 = distance(player.origin, self.origin);
    var_41089c54e7ced04e = distance(player.origin, var_f78abcfc51cda60);
    var_8b295775035496d7 = var_41089c54e7ced04e < var_d7cb9e828056b254;

    if(var_8b295775035496d7 || var_7e80951ba23b9b78 <= self.var_c5d0730663f8c8e0) {
      if(player math::point_in_fov(self.origin, self.var_662b2523f10998fa, 1)) {
        return true;
      }
    }

    if(var_41089c54e7ced04e <= self.var_15ebf1b04a316c80) {
      if(player math::point_in_fov(var_f78abcfc51cda60, self.var_662b2523f10998fa, 1)) {
        return true;
      }
    }
  }

  return false;
}

function private function_c725c45a74c00b8c() {
  current_speed = length(self.var_b83dff08fe1cf88f);

  if(current_speed < self.var_b79c2ee82ed858cc) {
    return;
  }

  zombies = getaiarrayinradius(self.origin, self.var_a53404ec5283b5af + self.var_8af9d970a8903cb4, zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in zombies) {
    if(!isalive(zombie)) {
      continue;
    }

    if(zombie zombie_knockdown::function_99b2020a564d9c7e(self.origin)) {
      zombie zombie_knockdown::function_6fc167d4a3590991(self.origin, self.var_6a1aa65966401791, self.var_673f87f906d5598a);
    }
  }
}

function private function_8958569b9d068f64(old_pos, new_pos) {
  result = spawnStruct();
  result.position = new_pos;
  result.velocity = self.var_b83dff08fe1cf88f;
  result.bounced = 0;
  trace_contents = trace::create_contents(0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0);
  trace_result = trace::ray_trace(old_pos, new_pos, self, trace_contents);

  if(trace_result["fraction"] < 1) {
    result.bounced = 1;
    hit_pos = trace_result["position"];
    var_3cb607c143ecc1a3 = trace_result["normal"];

    if(!isDefined(var_3cb607c143ecc1a3) || length(var_3cb607c143ecc1a3) < 0.1) {
      result.velocity = self.var_b83dff08fe1cf88f * self.var_cb1731eb6ddc8fee * -1;
      result.position = old_pos;
      return result;
    }

    var_4b93e11d422da79d = vectordot(self.var_b83dff08fe1cf88f, var_3cb607c143ecc1a3);
    var_57df1391be852456 = self.var_b83dff08fe1cf88f - var_3cb607c143ecc1a3 * 2 * var_4b93e11d422da79d;
    result.velocity = var_57df1391be852456 * self.var_cb1731eb6ddc8fee;
    result.position = hit_pos + var_3cb607c143ecc1a3 * 10;

    if(getdvarint(@ "hash_9a1170c932afb4ad")) {
      iprintln("<dev string:x24>");
    }
  }

  return result;
}

function private function_3623514a82882d59() {
  self endon(#"death");
  var_f2728ca108feaeef = (0, 1, 1);
  var_2c3ec8902aede9d1 = (1, 1, 0);
  var_11f3cf4ede658b4d = (0, 1, 0);
  var_7c61600d7c64fad9 = (0.5, 0.5, 1);
  var_45644e00e3c2965 = (1, 0, 0);

  while(true) {
    if(!getdvarint(@ "hash_9a1170c932afb4ad")) {
      waitframe();
      continue;
    }

    sphere(self.origin, 30, var_f2728ca108feaeef);

    if(length(self.var_b83dff08fe1cf88f) > 0.1) {
      var_27b1c06be5b555db = self.origin + vectorNormalize(self.var_b83dff08fe1cf88f) * 100;
      line(self.origin, var_27b1c06be5b555db, var_2c3ec8902aede9d1, 1);
    }

    var_1e6a03555127ef27 = function_b66d1c9caf187370();

    if(isDefined(var_1e6a03555127ef27)) {
      sphere(var_1e6a03555127ef27, 20, var_11f3cf4ede658b4d);
      line(self.origin, var_1e6a03555127ef27, var_11f3cf4ede658b4d, 1);
    }

    if(isDefined(self.var_f4411affa8adb321) && self.var_f4411affa8adb321.size > 1) {
      for(i = 0; i < self.var_f4411affa8adb321.size - 1; i++) {
        if(isDefined(self.var_f4411affa8adb321[i]) && isDefined(self.var_f4411affa8adb321[i + 1])) {
          line(self.var_f4411affa8adb321[i], self.var_f4411affa8adb321[i + 1], var_7c61600d7c64fad9, 1);
        }
      }
    }

    if(isDefined(self.var_60a18c5f2be41b5a)) {
      sphere(self.var_60a18c5f2be41b5a, 40, var_45644e00e3c2965);
    }

    progress = clamp(self.var_342a3773efbbba86 / self.var_b42113496b2ef39d, 0, 1);
    speed = length(self.var_b83dff08fe1cf88f);
    print3d(self.origin + (0, 0, 60), "<dev string:x40>" + int(progress * 100) + "<dev string:x4b>", var_f2728ca108feaeef, 1, 0.8, 1, 1);
    print3d(self.origin + (0, 0, 45), "<dev string:x4d>" + int(speed), var_2c3ec8902aede9d1, 1, 0.8, 1, 1);
    waitframe();
  }
}

function function_f482f48de1d461b0() {
  current = getdvarint(@ "hash_9a1170c932afb4ad", 0);
  new_value = !current;
  setDvar(@ "hash_9a1170c932afb4ad", new_value);

  if(new_value) {
    iprintlnbold("<dev string:x55>");
    return;
  }

  iprintlnbold("<dev string:x6a>");
}

function function_9f561d4f4d60fb3a() {
  foreach(var_576d220b01160c72 in level.var_d61ad599a05754c7.var_dd5147eb36a3795b) {
    level utility::flag_set(var_576d220b01160c72.script_noteworthy + "<dev string:x80>");
  }
}

function function_e98f3fbae03fdc2d() {
  if(!isDefined(level.var_824316f467dd5eab)) {
    level.var_824316f467dd5eab = 0;
  }

  level.var_824316f467dd5eab = !level.var_824316f467dd5eab;

  if(level.var_824316f467dd5eab) {
    iprintlnbold("<dev string:x8f>");
    level thread function_e94a01f58b3eed49();
    return;
  }

  iprintlnbold("<dev string:xa7>");
  level notify(#"hash_8424a1fb4970aa6a");
}

function private function_e94a01f58b3eed49() {
  level endon(#"game_ended");
  level endon(#"hash_8424a1fb4970aa6a");
  var_d1d7ebec14b2f5a3 = (0, 1, 0);
  var_fb186044fb9e3f6d = (1, 1, 0);
  var_caaeb2789ee7bfca = (1, 0, 0);
  var_84c38cd5976bac9b = (1, 0.5, 0);
  var_a920819323eb08a3 = (0, 1, 1);
  var_e0a954b1a01f1af1 = (1, 1, 1);
  var_5004323fe3bed28c = (1, 0, 1);

  while(true) {
    if(!isDefined(level.var_d61ad599a05754c7) || !isDefined(level.var_d61ad599a05754c7.var_dd5147eb36a3795b)) {
      waitframe();
      continue;
    }

    foreach(var_576d220b01160c72 in level.var_d61ad599a05754c7.var_dd5147eb36a3795b) {
      var_cf861766ba2efd44 = "<dev string:xc0>";
      var_c9e35826ee79c05c = var_d1d7ebec14b2f5a3;
      var_95d1c84f0d8adc5d = "<dev string:xca>";

      if(var_576d220b01160c72.var_6eb21481f208c57f) {
        var_cf861766ba2efd44 = "<dev string:xcb>";
        var_c9e35826ee79c05c = var_caaeb2789ee7bfca;
      } else if(isDefined(var_576d220b01160c72.var_79b398d3a94e2a7d) && isDefined(var_576d220b01160c72.var_f80ba8d2cdfd81c9)) {
        var_a083ba5abe9f37f = (gettime() - var_576d220b01160c72.var_79b398d3a94e2a7d) / 1000;
        var_b086e76cb5b8559f = var_576d220b01160c72.var_f80ba8d2cdfd81c9 - var_a083ba5abe9f37f;

        if(var_b086e76cb5b8559f < 0) {
          var_b086e76cb5b8559f = 0;
        }

        var_cf861766ba2efd44 = "<dev string:xd3>";
        var_95d1c84f0d8adc5d = "<dev string:xdf>" + int(var_b086e76cb5b8559f) + "<dev string:xe2>";
        var_c9e35826ee79c05c = var_84c38cd5976bac9b;
      } else if(isDefined(var_576d220b01160c72.var_2493d58589b9976)) {
        var_cf861766ba2efd44 = "<dev string:xe5>";
        var_c9e35826ee79c05c = var_fb186044fb9e3f6d;
      }

      sphere(var_576d220b01160c72.origin, 30, var_c9e35826ee79c05c);
      print3d(var_576d220b01160c72.origin + (0, 0, 80), var_576d220b01160c72.script_noteworthy + "<dev string:xee>" + var_cf861766ba2efd44 + "<dev string:xf1>" + var_95d1c84f0d8adc5d, var_c9e35826ee79c05c, 1, 1, 1, 1);
      var_b27479b9bddaae8c = 60;

      foreach(player in level.players) {
        var_b6081b1b6ba5e8b5 = int(distance(player.origin, var_576d220b01160c72.origin));
        print3d(var_576d220b01160c72.origin + (0, 0, var_b27479b9bddaae8c), "<dev string:xf3>" + player getentitynumber() + "<dev string:xf5>" + var_b6081b1b6ba5e8b5 + "<dev string:xf8>", var_e0a954b1a01f1af1, 1, 0.7, 1, 1);
        var_b27479b9bddaae8c -= 12;
      }

      if(isDefined(var_576d220b01160c72.var_b95e8831b9dd5f42)) {
        foreach(var_57a91cb59fdf08bf in var_576d220b01160c72.var_b95e8831b9dd5f42) {
          var_89a5574cb340ced7 = var_5004323fe3bed28c;

          if(var_576d220b01160c72.var_77134b30ec766478 == var_57a91cb59fdf08bf) {
            var_89a5574cb340ced7 = var_a920819323eb08a3;
            print3d(var_57a91cb59fdf08bf.origin + (0, 0, 30), "<dev string:xff>", var_89a5574cb340ced7, 1, 0.8, 1, 1);
          }

          sphere(var_57a91cb59fdf08bf.origin, 15, var_89a5574cb340ced7);
          line(var_576d220b01160c72.origin, var_57a91cb59fdf08bf.origin, var_89a5574cb340ced7);
        }
      }
    }

    waitframe();
  }
}

function function_47f12e7413a9f3ba() {
  if(!isDefined(level.var_d61ad599a05754c7) || !isDefined(level.var_d61ad599a05754c7.var_dd5147eb36a3795b)) {
    iprintlnbold("<dev string:x106>");
    return;
  }

  if(!isDefined(level.players) || level.players.size == 0) {
    iprintlnbold("<dev string:x128>");
    return;
  }

  player_origin = level.players[0].origin;
  var_16977da367f2ad2 = level.var_d61ad599a05754c7.var_dd5147eb36a3795b;
  var_c43308a565463b19 = undefined;
  closest_dist_sq = 999999999;

  foreach(var_fd0b3d0ef5a1f9f in var_16977da367f2ad2) {
    dist_sq = distancesquared(player_origin, var_fd0b3d0ef5a1f9f.origin);

    if(dist_sq < closest_dist_sq) {
      closest_dist_sq = dist_sq;
      var_c43308a565463b19 = var_fd0b3d0ef5a1f9f;
    }
  }

  if(!isDefined(var_c43308a565463b19)) {
    iprintlnbold("<dev string:x140>");
    return;
  }

  var_69fdc9692992e3dd = function_5d3e01181b50b579(undefined);
  var_69fdc9692992e3dd thread function_b8fb29ed2fbdf605(var_c43308a565463b19);
  iprintlnbold("<dev string:x159>" + var_c43308a565463b19.script_noteworthy);
  level thread function_e3747d32e4d50bca(var_69fdc9692992e3dd, var_c43308a565463b19);
}

function private function_e3747d32e4d50bca(var_69fdc9692992e3dd, var_7fc467e9dc7bc307) {
  level endon(#"game_ended");

  while(isDefined(var_69fdc9692992e3dd)) {
    if(distance2d(var_69fdc9692992e3dd.origin, var_7fc467e9dc7bc307.origin) < 30) {
      var_69fdc9692992e3dd thread function_134f0235503cab98();
      iprintlnbold("<dev string:x178>");
      return;
    }

    waitframe();
  }
}

# /