/****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\shared\zombie\zombie_dismemberment.gsc
****************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm_bb;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\status_effects\status_effects;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_61dff66555a7651d;

function function_34d752e68cd41288() {
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_killed", &function_37c3fdb753020f80);
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_d53144e797d1857);
  callback::get_template(self.animsetname) callback::add("on_corpse_annihilated", &on_corpse_annihilated);
}

function function_7b2641c0e57631fe() {
  if(getdvarint(@ "hash_7ffbc35f9f67972", 0)) {
    return;
  }

  self._blackboard.var_e6eb6b873938dee6 = 0;
  self.var_73500be68a365094 = &dismember_head;
  self.var_cb7646dfc8fffd78 = &function_b8493889d87295a1;
  self.var_605d110f0fe59dbf = &function_61b75f09c6601780;
}

function function_317b7e2ce1f441ed(is_lethal, var_ee5139c0318185a6, str_location) {
  assert(isDefined(is_lethal), "<dev string:x24>");
  assert(isDefined(var_ee5139c0318185a6) || isDefined(str_location), "<dev string:x59>");
  assert(function_4c732b58646bcdb8(), "<dev string:x8a>");

  if(isDefined(var_ee5139c0318185a6)) {
    dismember(var_ee5139c0318185a6, is_lethal, 0);
    return;
  }

  if(isDefined(str_location)) {
    dismember(function_7838e35455091288(str_location), is_lethal, 0);
  }
}

function function_7838e35455091288(str_location) {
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
  assert(function_4c732b58646bcdb8(), "<dev string:x8a>");

  if(!function_4c732b58646bcdb8()) {
    return;
  }

  InvalidOpCode(0x5e, self._blackboard.var_e6eb6b873938dee6, 15);
}

function dismember_head(is_lethal) {
  assert(function_4c732b58646bcdb8(), "<dev string:x8a>");
  dismember(16, is_lethal);
}

function function_a6a09861ae148e04() {
  assert(!isalive(self), "<dev string:xab>");
  assert(function_4c732b58646bcdb8(), "<dev string:x8a>");
  function_3dbb939a31c859bb(16);
}

function function_61b75f09c6601780() {
  dismember(15, 1, 1);
}

function function_4c732b58646bcdb8(shitloc) {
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

function function_b8493889d87295a1() {
  if(!isDefined(self._blackboard.var_e6eb6b873938dee6)) {
    return 0;
  }

  return self._blackboard.var_e6eb6b873938dee6 & 16;
}

function function_ef98436f345764e3() {
  self.var_711b6d4b0194162c = 1;
}

function function_29164cae62119e2f(eattacker, var_a531c067af82927a, weapon, n_damage) {
  if(self.var_1dee334bf7b8a2d9 || utility::isweaponthrowingknife(weapon)) {
    return false;
  }

  if(self.var_65522105f3bdca37 || isDefined(self.var_bd22ba6c600a23a3) || self.forceannihilate || self.var_48960fedb514aedd) {
    return true;
  }

  if(isDefined(eattacker) && isDefined(eattacker.vehicle) && eattacker.vehicle.var_bddac78d141332cd) {
    return true;
  }

  if(isDefined(weapon) && function_ec5e321fe43d2fc(weapon)) {
    return true;
  }

  if(isDefined(weapon) && isDefined(n_damage) && weaponclass(weapon) == "spread" && !function_67768a27a6de2bf7(weapon)) {
    var_8d2325a3c1b80415 = (self.maxhealth > 0 ? n_damage / self.maxhealth : 1) * 100;
    return (n_damage > self.maxhealth && var_8d2325a3c1b80415 >= 75);
  }

  return false;
}

function is_crawling() {
  return istrue(self._blackboard.var_6391b373c0f57a6d);
}

function function_7c84cd973f7925ea() {
  if(!is_crawling()) {
    self._blackboard.var_6391b373c0f57a6d = 1;
    self.currentpose = "prone";
    callback::callback("on_is_crawling_changed");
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
  body = zombie_utils::function_4e99fb1239980783(params);

  if(!isDefined(body)) {
    return;
  }

  body.var_4ffaa2be1f30674d = self.var_4ffaa2be1f30674d;

  if(!isDefined(self._blackboard.var_e6eb6b873938dee6) || self._blackboard.var_e6eb6b873938dee6 == 0) {
    return;
  }

  body function_3dbb939a31c859bb(self._blackboard.var_e6eb6b873938dee6);
  body.var_5d7ed42be5c6be17 = self._blackboard.var_e6eb6b873938dee6;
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
    if(var_2b79cb74231ca97e == 0) {
      utility::function_7c10ea82c1e305b8("gib_head", "gibbed_alive");
      return;
    }

    utility::function_7c10ea82c1e305b8("gib_head", "gibbed");
  }
}

function private dismember(var_9e27d6acdfd9536f, var_2b79cb74231ca97e, annihilate) {
  self notify(#"hash_7398c786a2d39b84");

  if(!function_4c732b58646bcdb8()) {
    return;
  }

  var_94cab157d198225a = var_9e27d6acdfd9536f;
  var_94cab157d198225a &= ~self._blackboard.var_e6eb6b873938dee6;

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

    if(!var_2b79cb74231ca97e || !val::get("death")) {
      thread function_8187a3a57993af4a();
    }
  }

  if(var_94cab157d198225a & 12 && !var_2b79cb74231ca97e) {
    function_7c84cd973f7925ea();
  }

  if(annihilate) {
    annihilate();
  }
}

function annihilate() {
  callback::callback("on_annihilated");
  utility::function_32b24db3127bff40("death", "death_annihilate");
}

function private function_efc55d6c63e1db07(var_9e27d6acdfd9536f) {
  num_parts = 0;

  while(var_9e27d6acdfd9536f > 0) {
    num_parts++;
    var_9e27d6acdfd9536f -= var_9e27d6acdfd9536f & 0 - var_9e27d6acdfd9536f;
  }

  return num_parts;
}

function private function_8187a3a57993af4a() {
  self endon(#"death");
  self._blackboard.var_5692974bb0dd3579 = 0;
  self.var_1480bf6f03b7e0be = self.last_dmg_struct;

  if(!asm_bb::bb_movetyperequested("walk")) {
    zombie_utils::function_a8ce00e0448cb6f0("walk", "zombie_shade_headless", 28);
  }

  wait 1;
  self function_786bb6aa1b76c7ee("shade_headless_last_moments", 1);
  time = 4;
  damage_amount = self.health / max(time - 1, 1) + 1;

  while(true) {
    if(self.health == 1 || damage_amount >= self.health) {
      self.do_immediate_ragdoll = !self.noragdoll;
      self.ragdollhitloc = "head";
      self.ragdollimpactvector = (0, 0, -1);
      var_d85c6b92e2f088f0 = isDefined(self.last_dmg_struct) ? self.last_dmg_struct.eattacker : undefined;
      var_284de4bde8a5141b = isDefined(self.last_dmg_struct) ? self.last_dmg_struct.objweapon : undefined;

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