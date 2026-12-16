/*******************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc
*******************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_emergence_spawning.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm_bb;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\status_effects\status_effects;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_b76ff2659823e89d;

function autoexec init() {
  utility::registersharedfunc(#"zombie_dismemberment", #"dismemberhead", &dismember_head);
}

function function_9f251652627db524(aitypescriptbundle) {
  if(isDefined(aitypescriptbundle.zombieaisetting)) {
    settings = getscriptbundle(hashcat(%"zombieaisettings:", aitypescriptbundle.zombieaisetting));

    if(isDefined(settings)) {
      prefix = settings.vfxaliasprefix ?? "zombie";

      if(settings.annihilatevfx) {
        utility::add_fx(prefix + "_annihilate", settings.annihilatevfx);
      }

      if(settings.annihilatevfxsafe) {
        utility::add_fx(prefix + "_annihilate_safe", settings.annihilatevfxsafe);
      }
    }
  }

  utility::registersharedfunc(#"ai", #"islimbdismembered", &function_14e1e92de7877d1b);
}

function function_265b64fdb9da664e() {
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_f0c373b3e51514ee);
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_killed", &function_37c3fdb753020f80);
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_d53144e797d1857);
  callback::get_template(self.animsetname) callback::add("on_corpse_annihilated", &on_corpse_annihilated);
  utility::registersharedfunc(#"zombie", #"hash_a32faecccd434d84", &function_14463e39cc414bab);
}

function function_575a0f644a9c7498() {
  if(getdvarint(@ "hash_bcec05140f24d4a1", 0)) {
    return;
  }

  self._blackboard.var_e6eb6b873938dee6 = 0;
  self.var_73500be68a365094 = &dismember_head;
  self.var_cb7646dfc8fffd78 = &function_b8493889d87295a1;
  self.var_605d110f0fe59dbf = &function_61b75f09c6601780;
}

function function_a6a09861ae148e04() {
  assert(!isalive(self), "<dev string:x24>");
  function_3dbb939a31c859bb(16);
}

function dismember_head(is_lethal) {
  dismember(16, is_lethal);
}

function function_b8493889d87295a1() {
  if(!isDefined(self._blackboard.var_e6eb6b873938dee6)) {
    return 0;
  }

  return self._blackboard.var_e6eb6b873938dee6 & 16;
}

function function_14e1e92de7877d1b(str_location) {
  var_e091f42e39ec2715 = function_7838e35455091288(str_location);
  var_5d7ed42be5c6be17 = 0;

  if(isalive(self)) {
    if(isDefined(self._blackboard.var_e6eb6b873938dee6)) {
      var_5d7ed42be5c6be17 = self._blackboard.var_e6eb6b873938dee6;
    }
  } else {
    corpse = utility::callsharedfunc(#"ai", #"getcorpseentity");

    if(isDefined(corpse) && isDefined(corpse.var_5d7ed42be5c6be17)) {
      var_5d7ed42be5c6be17 = corpse.var_5d7ed42be5c6be17;
    }
  }

  return (var_5d7ed42be5c6be17 &var_e091f42e39ec2715) > 0;
}

function function_a3c15cd570e1bb61() {
  dismember(2, 0, 0);
}

function function_6b9f02ef952ce7bc() {
  dismember(1, 0, 0);
}

function function_ea9f5a702fae84ee() {
  dismember(3, 0, 0);
}

function function_5ffc67d5fab935e3(var_2b79cb74231ca97e) {
  dismember(8, var_2b79cb74231ca97e, 0);
}

function function_23662fef6059e456(var_2b79cb74231ca97e) {
  dismember(4, var_2b79cb74231ca97e, 0);
}

function function_6903092d09bd9aa8(var_2b79cb74231ca97e) {
  dismember(12, var_2b79cb74231ca97e, 0);
}

function function_61b75f09c6601780() {
  dismember(15, 1, 1);
}

function private function_23765d65341bf7be(shitloc) {
  if(!isalive(self)) {
    return false;
  }

  if(status_effects::function_98e705c3c729bbbc("charm")) {
    return false;
  }

  if(!val::get("allow_dismember")) {
    return false;
  }

  if(self.damageshield) {
    return false;
  }

  if(isDefined(shitloc) && self.var_711b6d4b0194162c && function_7838e35455091288(shitloc) == 16) {
    return false;
  }

  return true;
}

function private is_friendly_damage(agent, attacker) {
  if(isDefined(attacker) && isDefined(agent) && isDefined(agent.team)) {
    if(attacker.team == agent.team) {
      return true;
    }

    if(attacker.owner.team == agent.team) {
      return true;
    }
  }

  return false;
}

function private function_f0c373b3e51514ee(params) {
  if(is_friendly_damage(self, params.eattacker) || !function_23765d65341bf7be(params.shitloc) || function_de8d60e46de9dddf(params.sweapon)) {
    return;
  }

  var_2b79cb74231ca97e = params.idamage >= self.health;
  var_b50d874f4154101a = isexplosivedamagemod(params.smeansofdeath);
  var_ee5139c0318185a6 = function_7838e35455091288(params.shitloc);

  if(var_2b79cb74231ca97e) {
    if(function_29164cae62119e2f(params.eattacker, params.shitloc, params.sweapon, params.idamage)) {
      dismember(15, var_2b79cb74231ca97e, 1);
      return;
    }

    if(var_b50d874f4154101a) {
      function_14463e39cc414bab(var_2b79cb74231ca97e);

      if(var_2b79cb74231ca97e && (params.smeansofdeath != "MOD_PROJECTILE_SPLASH" && params.smeansofdeath != "MOD_PROJECTILE" && params.var_5e5a2456deacd236 != "fire" && params.sweapon.classname != "throwingknife" || function_94d6b4a927b1e0a0(params.sweapon))) {
        self.forceragdollimmediate = 1;
        var_13605a17fee734d5 = getdvarfloat(@ "hash_7203d10072b66cc9", 100);
        var_dc1d9d7f5f172f31 = getdvarfloat(@ "hash_b82aefef04f63ebd", 1500);
        var_457399733c8f983c = getdvarfloat(@ "hash_cd037fbfa057f118", 100);
        var_24674a480ef455b6 = getdvarfloat(@ "hash_6d2f434b6e94dbfa", 2500);
        var_9d418738f90e5a0a = clamp(math::remap(distance(self.origin, params.vpoint), 0, var_457399733c8f983c, 0, 1), 0, 1);
        up_vector = (0, 0, 1) * (var_dc1d9d7f5f172f31 + (1 - var_9d418738f90e5a0a) * var_24674a480ef455b6);
        self.ragdollimpactvector = (params.vdir ?? (0, 0, 0)) * var_13605a17fee734d5 + up_vector;
        self.ragdollhitloc = "torso_lower";
      }

      return;
    }

    if(var_ee5139c0318185a6 != 0 && var_ee5139c0318185a6 != 1) {
      dismember(var_ee5139c0318185a6, var_2b79cb74231ca97e);
      return;
    }

    if(!namespace_659599414270bd0a::function_7922b2bb1359d329() && randomint(100) < 50) {
      function_14463e39cc414bab(var_2b79cb74231ca97e);

      if(randomint(100) < 50) {
        function_14463e39cc414bab(var_2b79cb74231ca97e);
      }
    }

    return;
  }

  var_bfd9a1b518cc6aa6 = self.maxhealth > 0 ? self.health / self.maxhealth : 0;
  var_8d2325a3c1b80415 = self.maxhealth > 0 ? params.idamage / self.maxhealth : 1;

  if(var_b50d874f4154101a && var_bfd9a1b518cc6aa6 - var_8d2325a3c1b80415 < self.var_d6894f01a36b4ff3.var_ecf2834107695254 && utility::percent_chance(var_8d2325a3c1b80415 * 100)) {
    dismember(12, var_2b79cb74231ca97e);
  }

  if(var_ee5139c0318185a6 == 16) {
    if(var_bfd9a1b518cc6aa6 - var_8d2325a3c1b80415 < self.var_d6894f01a36b4ff3.var_b964a71d0bd52af && randomint(100) < 50) {
      dismember(16, var_2b79cb74231ca97e);
    }

    return;
  }

  if(var_ee5139c0318185a6 == 2 || var_ee5139c0318185a6 == 0) {
    if(var_8d2325a3c1b80415 > self.var_d6894f01a36b4ff3.var_e32dccf015c46ec4 / 100 && randomint(100) < 5) {
      dismember(2, var_2b79cb74231ca97e);
    }

    return;
  }

  if(var_ee5139c0318185a6 == 4 || var_ee5139c0318185a6 == 8) {
    if(var_8d2325a3c1b80415 >= self.var_d6894f01a36b4ff3.var_8bc498800d892ae3 && utility::percent_chance(30)) {
      dismember(var_ee5139c0318185a6, var_2b79cb74231ca97e);
    }
  }
}

function private function_37c3fdb753020f80(params) {
  if(self.var_65522105f3bdca37 || isDefined(self.var_bd22ba6c600a23a3) && !self.var_cbec80f89c82213a || self.forceannihilate) {
    if(!self.var_48960fedb514aedd) {
      annihilate();
    }
  }
}

function private function_d53144e797d1857(params) {
  if(!isDefined(params.body)) {
    return;
  }

  params.body.var_4ffaa2be1f30674d = self.var_4ffaa2be1f30674d;

  if(!isDefined(self._blackboard.var_e6eb6b873938dee6)) {
    return;
  }

  if(self._blackboard.var_e6eb6b873938dee6 == 0) {
    return;
  }

  params.body function_3dbb939a31c859bb(self._blackboard.var_e6eb6b873938dee6);
  params.body.var_5d7ed42be5c6be17 = self._blackboard.var_e6eb6b873938dee6;
}

function private on_corpse_annihilated(params) {
  level endon(#"game_ended");
  corpse = params.corpse;

  if(isDefined(corpse)) {
    if(isDefined(params.annihilate_time)) {
      wait_time = params.annihilate_time - level.framedurationseconds;

      if(wait_time >= level.framedurationseconds) {
        wait wait_time;
      } else {
        waittillframeend();
      }
    }

    if(isDefined(corpse)) {
      corpse annihilate();
    }
  }
}

function private function_7838e35455091288(str_location) {
  switch (str_location) {
    case #"hash_5d5aac570f6fd382":
    case #"hash_d42e71cd9f1e822f":
    case #"hash_da2f35145aa58933":
      return 1;
    case #"hash_da51cc36a471058":
    case #"hash_51d5d0b9add9cc5a":
    case #"hash_a7980c387477e7bb":
      return 2;
    case #"hash_1cbc508a2fe01b79":
    case #"hash_9536712388e65bce":
    case #"hash_a638fec9040cfcf4":
      return 4;
    case #"hash_168c74e879f0ba11":
    case #"hash_7b36142458a6c2d5":
    case #"hash_810a7426c8bac3ac":
      return 8;
    case #"hash_8a1772f5f912c880":
    case #"hash_92bbfe494d03d772":
    case #"hash_b107b5547c755d23":
      return 16;
  }

  return 0;
}

function function_14463e39cc414bab(var_4f107405071f198) {
  if(!function_23765d65341bf7be()) {
    return;
  }

  InvalidOpCode(0x5e, self._blackboard.var_e6eb6b873938dee6, 15);
}

function private function_3dbb939a31c859bb(var_9e27d6acdfd9536f, var_2b79cb74231ca97e) {
  if(var_9e27d6acdfd9536f & 1) {
    utility::function_7c10ea82c1e305b8("gib_arm_right", "gibbed");
  }

  if(var_9e27d6acdfd9536f & 2) {
    utility::function_7c10ea82c1e305b8("gib_arm_left", "gibbed");
  }

  if(var_9e27d6acdfd9536f & 4) {
    utility::function_7c10ea82c1e305b8("gib_leg_right", "gibbed");
  }

  if(var_9e27d6acdfd9536f & 8) {
    utility::function_7c10ea82c1e305b8("gib_leg_left", "gibbed");
  }

  if(var_9e27d6acdfd9536f & 16) {
    if(utility::function_9f2c41c1dcc8c94("base", "base_injected_eyes")) {
      utility::function_7c10ea82c1e305b8("base", "base_off");
    }

    if(var_2b79cb74231ca97e == 0) {
      utility::function_7c10ea82c1e305b8("gib_head", "gibbed_alive");
      callback::callback("zombie_base_dismember_head_alive");
      return;
    }

    utility::function_7c10ea82c1e305b8("gib_head", "gibbed");
  }
}

function private dismember(var_9e27d6acdfd9536f, var_2b79cb74231ca97e, annihilate) {
  self notify(#"hash_7398c786a2d39b84");

  if(!function_23765d65341bf7be()) {
    return;
  }

  var_94cab157d198225a = var_9e27d6acdfd9536f;
  var_94cab157d198225a &= ~self._blackboard.var_e6eb6b873938dee6;

  if(var_94cab157d198225a & 3 && self._blackboard.var_e6eb6b873938dee6 & 3) {
    var_94cab157d198225a &= ~3;
  }

  if(var_94cab157d198225a == 0) {
    return;
  }

  if(gettime() != level.var_7c9a95ee3f5c080f) {
    level.var_7c9a95ee3f5c080f = gettime();
    level.var_a1ff66b46fd88c30 = 1;
  } else {
    level.var_a1ff66b46fd88c30++;

    if(level.var_a1ff66b46fd88c30 > 5) {
      return;
    }
  }

  self._blackboard.var_e6eb6b873938dee6 |= var_94cab157d198225a;
  function_3dbb939a31c859bb(var_94cab157d198225a, var_2b79cb74231ca97e);

  if(var_94cab157d198225a & 16) {
    utility::function_7c10ea82c1e305b8("base", "base_off");
    utility::function_7c10ea82c1e305b8("ambient", "off");

    if(!var_2b79cb74231ca97e || !val::get("death")) {
      thread function_59ddc82751098cc4();
    }
  }

  if(var_94cab157d198225a & 12 && !var_2b79cb74231ca97e) {
    function_7c84cd973f7925ea(1);
    namespace_659599414270bd0a::function_80623a2279a4d888();
  }

  if(var_94cab157d198225a & 16) {
    namespace_659599414270bd0a::function_80623a2279a4d888();
  }

  if(annihilate) {
    annihilate();
  }
}

function annihilate(var_3ea297bb39182f77) {
  callback::callback("on_annihilated");
  self.nocorpse = 1;
  self.Annihilated = 1;

  if(isDefined(self.var_4ffaa2be1f30674d) && isDefined(level._effect[self.var_4ffaa2be1f30674d])) {
    effect_id = level._effect[self.var_4ffaa2be1f30674d];
  } else {
    prefix = self.var_d6894f01a36b4ff3.vfxaliasprefix ?? "zombie";

    if(var_3ea297bb39182f77 || !isdismembermentenabled()) {
      effect_id = level._effect[prefix + "_annihilate_safe"];
    } else {
      effect_id = level._effect[prefix + "_annihilate"];
    }
  }

  if(isDefined(effect_id)) {
    effect_pos = self gettagorigin("j_spine4");
    effect_angles = self gettagangles("j_spine4");

    if(isDefined(effect_pos) && isDefined(effect_angles)) {
      playFX(effect_id, effect_pos, anglesToForward(effect_angles), anglestoup(effect_angles));
    }
  }
}

function function_29164cae62119e2f(eattacker, var_a531c067af82927a, weapon, n_damage) {
  if(self.var_1dee334bf7b8a2d9 || utility::isweaponthrowingknife(weapon)) {
    return false;
  }

  if(isDefined(eattacker) && isDefined(eattacker.vehicle) && eattacker.vehicle.var_bddac78d141332cd) {
    return true;
  }

  if(isDefined(weapon) && n_damage > self.health && function_ec5e321fe43d2fc(weapon)) {
    return true;
  }

  if(isDefined(weapon) && weaponclass(weapon) == "spread" && !function_67768a27a6de2bf7(weapon)) {
    var_8d2325a3c1b80415 = (self.maxhealth > 0 ? n_damage / self.maxhealth : 1) * 100;
    return (n_damage > self.maxhealth && var_8d2325a3c1b80415 >= 75);
  }

  return false;
}

function private function_efc55d6c63e1db07(var_9e27d6acdfd9536f) {
  num_parts = 0;

  while(var_9e27d6acdfd9536f > 0) {
    num_parts++;
    var_9e27d6acdfd9536f -= var_9e27d6acdfd9536f & 0 - var_9e27d6acdfd9536f;
  }

  return num_parts;
}

function private function_59ddc82751098cc4() {
  self endon(#"death");
  self.var_1480bf6f03b7e0be = self.last_dmg_struct;

  if(!asm_bb::bb_movetyperequested("walk")) {
    zombie_utils::function_a8ce00e0448cb6f0("walk", "zombie_base_headless", 28);
  }

  utility::function_adae3a467e19ce3("stop_dismember_headless_dot");
  self._blackboard.var_5692974bb0dd3579 = 0;
  utility::ent_flag_set("zm_mod_health_regen_disable");
  wait 1;
  time = 4;
  damage_amount = self.health / max(time - 1, 1) + 1;

  while(true) {
    if(self.health == 1 || damage_amount >= self.health) {
      self.do_immediate_ragdoll = !self.noragdoll;
      self.ragdollhitloc = "head";
      self.ragdollimpactvector = (0, 0, -1);
      var_d85c6b92e2f088f0 = isDefined(self.last_dmg_struct) ? self.last_dmg_struct.eattacker : undefined;
      var_284de4bde8a5141b = isDefined(self.last_dmg_struct) ? self.last_dmg_struct.objweapon : undefined;

      if(var_284de4bde8a5141b == level.weaponnone && self.var_1480bf6f03b7e0be.sweapon != level.weaponnone) {
        var_284de4bde8a5141b = self.var_1480bf6f03b7e0be.sweapon;
      }

      if(self.magic_bullet_shield) {
        ai::stop_magic_bullet_shield();
      }

      if(val::get("damageshield")) {
        val::nuke("damageshield");
      }

      self kill(self.origin, var_d85c6b92e2f088f0, undefined, undefined, var_284de4bde8a5141b);
      return;
    }

    self.health = int(max(1, self.health - damage_amount));
    wait 1;
  }
}

function private function_94d6b4a927b1e0a0(weapon) {
  return utility::callsharedfunc(#"ai", #"hash_dc7f360ca2fd1558", weapon) ?? 0;
}

function function_7c84cd973f7925ea(is_crawling) {
  var_48506af732f234fa = is_crawling();
  assert(is_crawling || !var_48506af732f234fa, "<dev string:x35>");

  if(is_crawling != var_48506af732f234fa && isDefined(self._blackboard.var_6391b373c0f57a6d)) {
    self._blackboard.var_6391b373c0f57a6d = is_crawling;
    self.currentpose = "prone";
    callback::callback("on_is_crawling_changed");
  }
}

function is_crawling() {
  return istrue(self._blackboard.var_6391b373c0f57a6d);
}

function function_492d2dc824a8cf41() {
  devgui::function_9082edeb5db93280("<dev string:x60>");
  devgui::function_cd4e263c1f3018ae("<dev string:x71>", "<dev string:x80>", &function_c28752b97c5839f0);
  devgui::function_cd4e263c1f3018ae("<dev string:x92>", "<dev string:xa6>", &function_c28752b97c5839f0);
  devgui::function_cd4e263c1f3018ae("<dev string:xbd>", "<dev string:xd0>", &function_c28752b97c5839f0);
  devgui::function_cd4e263c1f3018ae("<dev string:xe6>", "<dev string:xfa>", &function_c28752b97c5839f0);
  devgui::function_cd4e263c1f3018ae("<dev string:x111>", "<dev string:x124>", &function_c28752b97c5839f0);
  devgui::function_cd4e263c1f3018ae("<dev string:x13a>", "<dev string:x14e>", &function_c28752b97c5839f0);
  devgui::function_cd4e263c1f3018ae("<dev string:x165>", "<dev string:x17a>", &function_c28752b97c5839f0);
  devgui::function_cd4e263c1f3018ae("<dev string:x192>", "<dev string:x1aa>", &function_28297dd48902dcdc);
  devgui::function_77df7fe7dd273e10();
}

function function_c28752b97c5839f0(param) {
  switch (param[0]) {
    case #"hash_b107b5547c755d23":
      function_a79f63ce2170e103(16, 0, 0);
      break;
    case #"hash_948f3990649345f0":
      function_a79f63ce2170e103(1, 0, 0);
      break;
    case #"hash_657829471a2d778d":
      function_a79f63ce2170e103(2, 0, 0);
      break;
    case #"hash_3341ee903158263a":
      function_a79f63ce2170e103(4, 0, 0);
      break;
    case #"hash_12529c46ee2fd68f":
      function_a79f63ce2170e103(8, 0, 0);
      break;
    case #"hash_e98e93069693d456":
      function_a79f63ce2170e103(12, 0, 0);
      break;
    case #"hash_b5ccd1af3942a54":
      function_a79f63ce2170e103(15, 1, 1);
      break;
  }
}

function private function_28297dd48902dcdc(params) {
  all_ai = getaiarray();

  foreach(ai in all_ai) {
    ai function_7c84cd973f7925ea(1);
  }
}

function function_a79f63ce2170e103(var_9e27d6acdfd9536f, var_2b79cb74231ca97e, annihilate) {
  player = level.players[0];
  all_ai = getaiarray();

  foreach(ai in all_ai) {
    if(!isDefined(ai._blackboard.var_e6eb6b873938dee6)) {
      continue;
    }

    ai dismember(var_9e27d6acdfd9536f, var_2b79cb74231ca97e, annihilate);

    if(var_2b79cb74231ca97e) {
      ai kill(player.origin, player);
    }
  }
}

# /