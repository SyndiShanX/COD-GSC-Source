/******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\traps\electro_shock_trap.gsc
******************************************************/

#using scripts\common\status_effects\effect_stun.gsc;
#using scripts\mp\zm\traps\trap_core.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;

#namespace electro_shock_trap;

function init() {
  level._effect["laser_trap_beam"] = loadfxasset("vfx_sat_levels_zm_ruby_laser_trap_red");
  level._effect["laser_trap_beam_trail"] = loadfxasset("vfx_sat_levels_zm_ruby_laser_trap_red_t");
  level._effect["laser_trap_mirror_impact"] = loadfxasset("vfx_sat_levels_zm_ruby_laser_trap_mirrors_impact");
  level._effect["trap_electric_player"] = loadfxasset("vfx_jup_ob_gameplay_zm_screen_elec_shock_bot");
  level utility::flag_wait("scriptables_ready");
  namespace_10a2622e5cab3909::function_63a557f0f22161af("electro_shock_trap_switch", &function_7000b62786de6a69, &function_30213d5608f1b2b4);
  namespace_10a2622e5cab3909::function_63a557f0f22161af("electro_shock_trap_garage_switch", &function_7000b62786de6a69, &function_30213d5608f1b2b4);
  level utility::flag_wait("electro_shock_trap_switch_init_finished");
}

function function_7000b62786de6a69(activator) {
  level endon(#"game_ended");
  self endon(#"deactivate_trap");
  self.var_d2d0ee3a076390e = getnoentvolumearray(self.target, #targetname)[0];

  if(isDefined(activator) && !activator utility::ent_flag("electro_shock_trap_first_kill_vo")) {
    if(!level callback::exists("on_zombie_ai_killed", &function_f00c0f833e8147fc)) {
      level callback::add("on_zombie_ai_killed", &function_f00c0f833e8147fc);
    }
  }

  while(true) {
    current_time = gettime();
    var_3e5df7c437647749 = getaiarrayinradius(self.var_d2d0ee3a076390e.origin, 300, level.var_ece703e3d116381c);

    foreach(zombie in var_3e5df7c437647749) {
      if(!isalive(zombie)) {
        continue;
      }

      if(zombie.var_9be2475c09610551 && level.var_65cedb384457695e.var_596590136b015a9e == % "hash_5fd98af539578121") {
        continue;
      }

      if(zombie istouching(self.var_d2d0ee3a076390e)) {
        zombie function_a3343db3df219663(current_time, activator, self);
        continue;
      }

      zombie function_4b94a47cbb910113(activator, self);
      zombie notify(#"hash_b57413cd7e10445f");
    }

    foreach(player in level.players) {
      if(!isDefined(player.var_8fa6ea0a3da3394e)) {
        player.var_8fa6ea0a3da3394e = 0;
      }

      if(current_time > player.var_8fa6ea0a3da3394e && isalive(player) && player istouching(self.var_d2d0ee3a076390e)) {
        player dodamage(20, player.origin, self.attack_entity, self.attack_entity, "MOD_UNKNOWN", undefined, "none", undefined, 65536);
        player.var_8fa6ea0a3da3394e = current_time + 500;
        player thread function_6a059e76eb0d6cce();
      }
    }

    waitframe();
  }
}

function function_30213d5608f1b2b4(activator) {
  self notify(#"deactivate_trap");
  params = spawnStruct();
  params.activator = activator;
  params.var_359a765be5422f83 = self;
  var_3e5df7c437647749 = getaiarrayinradius(self.var_d2d0ee3a076390e.origin, 300, level.var_ece703e3d116381c);

  foreach(zombie in var_3e5df7c437647749) {
    if(!isalive(zombie)) {
      continue;
    }

    if(zombie istouching(self.var_d2d0ee3a076390e)) {
      zombie namespace_f4f7019540228268::function_cf15e13610c1177("electro_shock_trap");
      zombie function_4b94a47cbb910113(activator, self);
      zombie notify(#"hash_b57413cd7e10445f");
    }
  }

  level callback::remove("on_zombie_ai_killed", &function_f00c0f833e8147fc);
}

function function_a3343db3df219663(current_time, attacker, var_359a765be5422f83) {
  if(!utility::ent_flag("electro_shock_trap_damaged")) {
    utility::ent_flag_set("electro_shock_trap_damaged");

    switch (self.aicategory) {
      case #"hash_84fcf5e68d7230b2":
        self.var_8d2325a3c1b80415 = 0.5;
        self.var_4d51ccca7bd4ed02 = 1;
        break;
      case #"hash_8c089e813083e510":
        self.var_8d2325a3c1b80415 = 0.1;
        self.var_4d51ccca7bd4ed02 = 1;
        break;
      case #"hash_7b0e2f2ed84f34":
        self.var_8d2325a3c1b80415 = 0.08;
        self.var_4d51ccca7bd4ed02 = 0;
        break;
      case #"hash_4e47eb6c32f5b165":
        self.var_8d2325a3c1b80415 = 0.06;
        self.var_4d51ccca7bd4ed02 = 0;
        break;
      case #"hash_7e8a002ed096276c":
        self.var_8d2325a3c1b80415 = 0;
        self.var_4d51ccca7bd4ed02 = 0;
        break;
      default:
        self.var_8d2325a3c1b80415 = 0;
        self.var_4d51ccca7bd4ed02 = 0;
        return;
    }

    if(self.var_4d51ccca7bd4ed02) {
      params = spawnStruct();
      params.attacker = attacker;
      callback::callback("shocked", params);
      namespace_f4f7019540228268::stun("electro_shock_trap", 1000, params.attacker, undefined, undefined, "electrical");
    }

    self.var_fcda6ada44e27b98 = current_time + utility::function_4b74c15943231980(2);
    thread function_207384b81fa7f7f5(attacker, var_359a765be5422f83);
  }
}

function function_6a059e76eb0d6cce() {
  self notify(#"hash_a189a8532403221e");
  self endon(#"hash_a189a8532403221e");
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(!self.var_b4d756413b7103ef) {
    playfxontagforclients(level._effect["trap_electric_player"], self, "j_head", self);
    self playsoundtoplayer(#"evt_deadwire_player", self);
    self.var_3a5e1f7e06d260d0 = self playLoopSound(#"hash_f2c677e2a71c39dd");
    self.var_b4d756413b7103ef = 1;
  }

  val::set("electric_trap", "move_speed_scale", 0.5);
  wait 2;
  val::reset("electric_trap", "move_speed_scale");
  stopfxontagforclients(level._effect["trap_electric_player"], self, "j_head", self);
  self stoploopsound(self.var_3a5e1f7e06d260d0);
  self.var_b4d756413b7103ef = undefined;
}

function function_207384b81fa7f7f5(attacker, var_359a765be5422f83) {
  self endon(#"death");

  while(gettime() <= self.var_fcda6ada44e27b98) {
    if(issubstr(self.subclass, "zombie_base")) {
      utility::function_7c10ea82c1e305b8("shocked_electric", "shocked_electric_on");
    } else {
      utility::function_7c10ea82c1e305b8("shocked", "shocked_on");
    }

    if(isalive(self)) {
      var_be54cac8928065d0 = int(self.maxhealth * self.var_8d2325a3c1b80415) + 1;

      if(self.health - var_be54cac8928065d0 <= 0) {
        var_1725d80f27ebf3e2 = randomfloat(1);

        if(var_1725d80f27ebf3e2 < 0.5) {
          self.forceannihilate = 1;
        }

        if(!utility::ent_flag("electro_shock_trap_kill")) {
          utility::ent_flag_set("electro_shock_trap_kill");
        }

        self kill(undefined, undefined, var_359a765be5422f83.attack_entity, "MOD_ELEMENTAL_ELEC", "<explicitweaponnone>");
        break;
      } else {
        if(!utility::ent_flag("electro_shock_trap_kill")) {
          utility::ent_flag_set("electro_shock_trap_kill");
        }

        self dodamage(var_be54cac8928065d0, self.origin, attacker, var_359a765be5422f83.attack_entity, "MOD_ELEMENTAL_ELEC", "<explicitweaponnone>");
      }
    }

    wait 0.5;
  }

  function_4b94a47cbb910113(attacker, var_359a765be5422f83);
}

function function_4b94a47cbb910113(attacker, var_359a765be5422f83) {
  params = spawnStruct();
  params.attacker = attacker;
  callback::callback("shocked_end", params);
  utility::ent_flag_clear("electro_shock_trap_damaged");

  if(issubstr(self.subclass, "zombie_base")) {
    utility::function_7c10ea82c1e305b8("shocked_electric", "shocked_electric_off");
  } else {
    utility::function_7c10ea82c1e305b8("shocked", "shocked_off");
  }

  if(isalive(self)) {
    if(utility::ent_flag("electro_shock_trap_kill")) {
      utility::ent_flag_clear("electro_shock_trap_kill");
    }
  }
}

function private function_f00c0f833e8147fc(params) {
  if(isDefined(params.einflictor) && (params.einflictor.var_fcda7168a743663a == "electro_shock_trap_garage_switch" || params.einflictor.var_fcda7168a743663a == "electro_shock_trap_switch")) {
    player = params.einflictor.activator;

    if(!isPlayer(player)) {
      return;
    }

    if(player utility::ent_flag("electro_shock_trap_first_kill_vo")) {
      return;
    }

    if(!(gettime() > (level.var_e8abfed5193da9da ?? 0))) {
      return;
    }

    player utility::ent_flag_set("electro_shock_trap_first_kill_vo");
    var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(#"hash_3a82a20a12b78bce");

    if(!var_db75d3de862ce072) {
      player utility::ent_flag_clear("electro_shock_trap_first_kill_vo");
      return;
    }

    level callback::remove("on_zombie_ai_killed", &function_f00c0f833e8147fc);
    level.var_e8abfed5193da9da = gettime() + 180000;
  }
}