/**************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\traps\saw_blade_trap.gsc
**************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\traps\trap_core.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_dismemberment.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_c56dee34ea6899f8;

function init() {
  level._effect["saw_blade_trap_kill_explo"] = loadfxasset("vfx_sat_levels_zm_saw_blade_trap_cyclone_blood_explo");
  level utility::flag_wait("scriptables_ready");
  namespace_10a2622e5cab3909::function_63a557f0f22161af("saw_blade_trap_switch", &function_f2326364489f2cce, &function_9900b432ee2b3fd3);
  level utility::flag_wait("saw_blade_trap_switch_trap_init_finished");
  var_bb37cfa5b54c79c4 = getEntArray("saw_blade_clip_base", "script_noteworthy");

  foreach(clip in var_bb37cfa5b54c79c4) {
    clip solid();
    clip disconnectPaths();
  }

  level.var_da53b5a26cef6ee4 = getEntArray("sb_trap_blade_clip", "script_noteworthy");

  foreach(clip in level.var_da53b5a26cef6ee4) {
    clip solid();
  }

  level callback::add("on_zombie_ai_killed", &function_700076fbcf0ce6de);
}

function function_f2326364489f2cce(activator) {
  level thread function_99a2f2d6cfadc5af(activator);
  self.var_74e5ff44bcadcf72 = utility::getStruct(self.target, "targetname");
  add_attractor();
  thread function_9f5103995a6c2cff(activator);

  if(!isDefined(self.var_d4d8eb6f65469588)) {
    self.var_d4d8eb6f65469588 = function_47c86977a18df38b(level.var_da53b5a26cef6ee4, self.origin);
  }

  self.var_d4d8eb6f65469588 notsolid();
  self.var_7aec9808165fa725 utility::function_7c10ea82c1e305b8("fx", "on_ambient");
  thread function_a697c2e608abf60e();
}

function function_9900b432ee2b3fd3(activator) {
  self notify(#"hash_c37d874984c49556");
  thread remove_attractor();
  function_b7a7859ed228f613(self);
  self.var_d4d8eb6f65469588 solid();
  self.var_7aec9808165fa725 utility::function_7c10ea82c1e305b8("fx", "off");
}

function private function_95ace6e6876c7791(trap) {
  var_57ded0f64802de5d = trap.var_74e5ff44bcadcf72.origin[2] - self.origin[2];

  if(var_57ded0f64802de5d >= 0 && var_57ded0f64802de5d <= 36) {
    return (distance2dsquared(trap.var_74e5ff44bcadcf72.origin, self.origin) <= 4096);
  }

  return false;
}

function function_9f5103995a6c2cff(activator) {
  level endon(#"game_ended");
  self endon(#"hash_c37d874984c49556");

  while(true) {
    a_zombies = getaiarray(zm_utility::function_bd2c15d9f0354e97());

    foreach(zombie in a_zombies) {
      if(zombie function_95ace6e6876c7791(self)) {
        if(zombie.var_a0638b4666757d60 != self) {
          zombie.var_a0638b4666757d60 = self;

          if(level.var_2e54bebec956dfed) {
            zombie.var_a13bed1ac47e1b2c = undefined;
          } else {
            zombie.var_a13bed1ac47e1b2c = 1;
          }

          zombie thread function_2e684bfb51cc62c0(self, activator);
        }

        continue;
      }

      zombie.var_a0638b4666757d60 = undefined;
      zombie.var_a13bed1ac47e1b2c = 0;
    }

    var_ba294fe54814e3a = [];

    foreach(player in level.players) {
      var_ba294fe54814e3a = arraycombineunique(var_ba294fe54814e3a, [player.team]);

      if(player function_95ace6e6876c7791(self)) {
        player utility::function_32b24db3127bff40("saw_blade_trap_approximate", "on");

        if(!player function_8132a0acf1bf4dc0()) {
          if(player.var_a0638b4666757d60 != self) {
            player.var_a0638b4666757d60 = self;
            player thread function_2e684bfb51cc62c0(self, activator);
            player playsoundtoplayer("evt_trap_sawblade_cut_plr", player);
          }
        }

        continue;
      }

      player.var_a0638b4666757d60 = undefined;
      player utility::function_32b24db3127bff40("saw_blade_trap_approximate", "off");
    }

    allies = getaiarray(var_ba294fe54814e3a);

    foreach(ally in allies) {
      if(ally function_95ace6e6876c7791(self)) {
        if(ally.var_a0638b4666757d60 != self) {
          ally.var_a0638b4666757d60 = self;
          ally thread function_2e684bfb51cc62c0(self, activator);
        }

        continue;
      }

      ally.var_a0638b4666757d60 = undefined;
    }

    if(getdvarint(@ "hash_6bddf33a449ba831", 0)) {
      cylinder(self.var_74e5ff44bcadcf72.origin, self.var_74e5ff44bcadcf72.origin - (0, 0, 36), sqrt(4096), (1, 0, 0), 1);
    }

    waitframe();
  }
}

function function_2e684bfb51cc62c0(var_359a765be5422f83, activator) {
  level endon(#"game_ended");
  var_359a765be5422f83 endon(#"hash_c37d874984c49556");
  self endon(#"death");

  while(true) {
    if(!isalive(self)) {
      return;
    }

    if(!isDefined(self.var_a0638b4666757d60)) {
      return;
    }

    if(isPlayer(self)) {
      utility::function_32b24db3127bff40("saw_blade_trap_hit", "on");
      self dodamage(self.maxhealth * 0.08, self.origin, var_359a765be5422f83.attack_entity, var_359a765be5422f83.attack_entity, undefined);
      var_799e410adc0b11e3 = (self.origin[0], self.origin[1], 0) - (var_359a765be5422f83.origin[0], var_359a765be5422f83.origin[1], 0);
      self knockback(var_799e410adc0b11e3, 800);
    } else if(isai(self)) {
      if(namespace_61dff66555a7651d::is_crawling()) {
        return;
      }

      var_b429b98b1e9d21 = isstartstr(self.subclass, "zombie_base");

      if(var_b429b98b1e9d21) {
        function_2d86b75c5dc72867(var_359a765be5422f83);
      }

      if(var_b429b98b1e9d21 || self.aicategory == "normal") {
        utility::ent_flag_set("saw_blade_trap_kill");

        if(self.magic_bullet_shield) {
          ai::stop_magic_bullet_shield();
        }

        self kill(undefined, undefined, var_359a765be5422f83.attack_entity);
      } else {
        if(issubstr(self.subclass, "hvt") || self.aicategory == "hvt") {
          damage_ratio = 0.05;
        } else if(self.aicategory == "special") {
          damage_ratio = 0.09;
        } else if(self.aicategory == "elite") {
          damage_ratio = 0.07;
        }

        if(damage_ratio) {
          self dodamage(self.maxhealth * damage_ratio, self.origin, activator, var_359a765be5422f83.attack_entity, undefined);
        }
      }
    }

    callback::callback("callback_on_saw_blade_trap_hit", {
      #trap: var_359a765be5422f83
    });
    wait 1;
  }
}

function function_2d86b75c5dc72867(trap) {
  level endon(#"game_ended");
  self endon(#"dealth");
  v_offset = (0, 0, 50);
  impact_vector = vectorNormalize(self.origin + v_offset - trap.origin) * 3500;
  self.ragdollimpactvector = impact_vector;
  self.ragdollhitloc = "torso_lower";
  self.do_immediate_ragdoll = 1;
  self playsoundonmovingent("evt_trap_sawblade_cut_zmb");
  waitframe();

  if(namespace_61dff66555a7651d::function_4c732b58646bcdb8()) {
    namespace_61dff66555a7651d::function_317b7e2ce1f441ed(1, 15);
  }
}

function function_b7a7859ed228f613(var_359a765be5422f83) {
  a_zombies = getaiarray(zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in a_zombies) {
    if(zombie.var_a0638b4666757d60 == var_359a765be5422f83) {
      zombie.var_a0638b4666757d60 = undefined;
    }
  }

  foreach(player in level.players) {
    player.var_a0638b4666757d60 = undefined;
    player utility::function_32b24db3127bff40("saw_blade_trap_approximate", "off");
  }
}

function function_8132a0acf1bf4dc0() {
  if(self getstance() == "prone" || self issprintsliding()) {
    return true;
  }

  return false;
}

function add_attractor() {
  zombie_attractor_manager::add_attractor(self, 2, 240, 0, undefined, &function_cc6605aa869c9c71);
}

function remove_attractor() {
  zombie_attractor_manager::remove_attractor(self);
}

function function_cc6605aa869c9c71(attractor, zombie) {
  if(zombie.var_bce0df8eeb62e23) {
    return false;
  }

  if(zombie.aicategory == "hvt" || zombie.aicategory == "elite" || zombie.aicategory == "special") {
    return false;
  }

  zombie.var_11af7ad9ab49375a = 1;
  return true;
}

function function_a697c2e608abf60e() {
  level endon(#"game_ended");
  self endon(#"hash_c37d874984c49556");
  self.var_7aec9808165fa725.var_dcda067e9619e14b = 0;

  while(true) {
    if(self.var_7aec9808165fa725.var_dcda067e9619e14b >= 1) {
      self.var_7aec9808165fa725 utility::function_7c10ea82c1e305b8("fx", "on_ambient_blood");
      self notify(#"hash_a89700892bf5c892");
      thread function_e54bc6bf258b288a();
      self.var_7aec9808165fa725.var_dcda067e9619e14b = 0;
    }

    waitframe();
  }
}

function function_e54bc6bf258b288a() {
  level endon(#"game_ended");
  self endon(#"hash_c37d874984c49556");
  self endon(#"hash_a89700892bf5c892");
  wait 3;
  self.var_7aec9808165fa725 utility::function_7c10ea82c1e305b8("fx", "on_ambient");
}

function function_700076fbcf0ce6de(params) {
  if(isDefined(params.einflictor) && params.einflictor.var_fcda7168a743663a == "saw_blade_trap_switch") {
    playFXOnTag(level._effect["saw_blade_trap_kill_explo"], self, "j_spine4");

    if(isDefined(params.einflictor.var_7aec9808165fa725.var_dcda067e9619e14b)) {
      params.einflictor.var_7aec9808165fa725.var_dcda067e9619e14b++;
    }
  }
}

function private function_99a2f2d6cfadc5af(player) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");

  if(player utility::ent_flag("saw_trap_activated_first_time_vo")) {
    return;
  }

  player utility::ent_flag_set("saw_trap_activated_first_time_vo");
  var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(#"hash_51c2876fe7df2983");

  if(!var_db75d3de862ce072) {
    player utility::ent_flag_clear("saw_trap_activated_first_time_vo");
  }
}