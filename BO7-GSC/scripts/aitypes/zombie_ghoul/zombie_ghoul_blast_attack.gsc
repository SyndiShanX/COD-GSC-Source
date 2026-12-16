/**********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\aitypes\zombie_ghoul\zombie_ghoul_blast_attack.gsc
**********************************************************************/

#using script_16ea1b94f0f381b3;
#using script_7edf952f8921aa6b;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\gametypes\common;

#namespace namespace_e6ca86cd83989b58;

function precache(aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);
  level.var_bfa8093807c5a2a2 = settings.var_daff6646ee413464;
  level.var_efa83f36ebf38260 = settings.var_2a8d98f00a41bb00;
}

function function_bb2be6939cc4c949() {
  level.var_b6738da2e3d920e1 = [];
  level.var_8e65f0dce5ac797b = [];
  function_aa9336931480472e("hallucination", &function_1270f287c4f22907, &function_1d583010e0b25d7f, 2);

  function_8ddf2c0d5efe3d00();
}

function function_cb340a217fe30f35() {
  assert(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb));
  self.var_54e2772e02f32c54 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_7386b42053170be9;
  self.var_41445aa8a5b2dd95 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_8c3640767d1af401;
  self.var_4b2ed608445245cb = cos(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_281e903fb75728f1 * 0.5);
  self.var_b9f334b58e3419b9 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_5267213b2feeca40 * (self.var_fe048a2106d8ef00[#"blast_attack"] ?? 1);
  self.var_972c06a5bbb9dbf2 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_d3361a399e28e1b6 * (self.var_fe048a2106d8ef00[#"death_blast_attack"] ?? 1);
  self.var_dd3490235860889c = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_e943720a0b27b0c9;
  self.var_dd117e23583a194e = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_8d6f4a9ed5a33ba3;
  self function_786bb6aa1b76c7ee("blast_attack_min_range", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_7d9b84d393bc9e38);
  self function_786bb6aa1b76c7ee("blast_attack_max_count", self.var_577dec43cf1caedf);
  thread function_4b62cdaed41bca68(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_7dbe9ad393e31652);
  thread function_4d5a3d0fa197b383();
  thread function_4d166e9d5a1634b();
}

function private function_4b62cdaed41bca68(max_range) {
  self endon(#"death");

  while(true) {
    self function_786bb6aa1b76c7ee("blast_attack_max_range", 0);
    self waittill(#"damage");
    self function_786bb6aa1b76c7ee("blast_attack_max_range", max_range);

    while(true) {
      wait 1;

      if(!isDefined(self.last_dmg_struct.timehit) || gettime() > self.last_dmg_struct.timehit + 10000) {
        break;
      }
    }
  }
}

function private function_8a0dc9e57c2c5397(player) {
  player endon(#"disconnect");
  player function_a58e1bd7ca9f6222("blast_attack");
  utility::waittill_any_timeout(5, "death", "blast_attack_start");

  if(!isalive(self)) {
    player function_31d0b50675d9d6e("blast_attack");
    return;
  }

  utility::waittill_any_timeout(2, "death");
  player function_31d0b50675d9d6e("blast_attack");
}

function private function_4d166e9d5a1634b() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_88d3c74336d50db6");

    if(isPlayer(self.enemy)) {
      thread function_8a0dc9e57c2c5397(self.enemy);
    }
  }
}

function private function_4d5a3d0fa197b383() {
  self endon(#"death");

  while(true) {
    self waittill(#"blast_attack_start");
    function_47d96a79b96dc12c();
    self setscriptablepartstate("blast_attack_fx", "off");
    cooldown_ms = randomfloatrange(self.var_dd3490235860889c, self.var_dd117e23583a194e) * 1000;
    self function_786bb6aa1b76c7ee("blast_attack_cooldown", cooldown_ms + gettime());
  }
}

function private function_47d96a79b96dc12c() {
  self endon(#"hash_9c2217afcd1e1da0");
  var_2cc7b99c0f989b37 = 0;

  if(isDefined(self.enemy)) {
    var_4b2ce735265d99f8 = vectorNormalize(self.enemy.origin - self.origin);
    var_e73169ca0b75e6d1 = vectortopitch(var_4b2ce735265d99f8);
    var_2cc7b99c0f989b37 = angleclamp180(self.angles[0] - var_e73169ca0b75e6d1);
    self setaimangles((var_2cc7b99c0f989b37, 0, 0));
  }

  self orientmode("face enemy");
  var_af36a59cc7bc2761 = 2;
  var_5b4eff275b24247d = utility::waittill_any_timeout(var_af36a59cc7bc2761, "fire_needle_blast");

  if(var_5b4eff275b24247d == "timeout") {
    return;
  }

  self orientmode("face current");
  self setscriptablepartstate("blast_attack_fx", "on");

  function_903258e78a2b7f9e(var_2cc7b99c0f989b37);

  while(true) {
    function_6de7b88d25e1e604(self.var_54e2772e02f32c54, self.var_4b2ed608445245cb, self.var_b9f334b58e3419b9, var_2cc7b99c0f989b37);
    wait 0.5;
  }
}

function function_6de7b88d25e1e604(max_dist, var_c98a4703340a477a, n_damage, var_2cc7b99c0f989b37) {
  var_497bdb658f1fb5a4 = getaiarrayinradius(self.origin, max_dist);
  potential_enemies = utility::get_array_of_closest(self.origin, level.players, undefined, 4, max_dist);
  potential_enemies = arraycombine(potential_enemies, var_497bdb658f1fb5a4);
  var_bed5cd1ce6bbb54c = self.angles - (var_2cc7b99c0f989b37 ?? 0, 0, 0);
  var_42e818468283f77b = anglesToForward(var_bed5cd1ce6bbb54c);
  damage_origin = self.origin + (0, 0, 48);
  current_round = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
  var_ef2908c875d4d0d8 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", current_round ?? 0);
  var_8984a43509cd36fd = max((var_ef2908c875d4d0d8 ?? 0) * 0.3, 600);

  foreach(enemy in potential_enemies) {
    if(!isalive(enemy) || enemy.team == self.team) {
      continue;
    }

    if(!enemy val::get("damage")) {
      continue;
    }

    var_2ef43e3a0ab027b2 = vectorNormalize(enemy.origin - self.origin);
    var_1a49e3673a3403b3 = vectordot(var_42e818468283f77b, var_2ef43e3a0ab027b2);

    if(var_1a49e3673a3403b3 < var_c98a4703340a477a) {
      continue;
    }

    if(enemy damageconetrace(damage_origin, self) <= 0) {
      continue;
    }

    if(isPlayer(enemy)) {
      enemy dodamage(n_damage, damage_origin, self, self, "MOD_EXPLOSIVE_BULLET", undefined, "none", undefined, 65536);
      enemy function_8ea31b9698792c75();
      continue;
    }

    if(var_8984a43509cd36fd >= enemy.health) {
      enemy.ragdollimpactvector = (vectorNormalize(enemy.origin - damage_origin) + (0, 0, 0.25)) * 4000;
      enemy.ragdollhitloc = "torso_upper";
      enemy.do_immediate_ragdoll = 1;
    }

    enemy dodamage(var_8984a43509cd36fd, damage_origin, self, self, "MOD_IMPACT", undefined, "none", undefined, 1073807360);
  }
}

function private function_aa9336931480472e(effect_name, var_ee6100f7391231e3, var_b11a916a09e1507, default_duration) {
  var_aebb2520aa2deb9 = {};
  var_aebb2520aa2deb9.effect_name = effect_name;
  var_aebb2520aa2deb9.var_ee6100f7391231e3 = var_ee6100f7391231e3;
  var_aebb2520aa2deb9.var_b11a916a09e1507 = var_b11a916a09e1507;
  var_aebb2520aa2deb9.default_duration = default_duration;
  level.var_8e65f0dce5ac797b[effect_name] = var_aebb2520aa2deb9;
  level.var_b6738da2e3d920e1[level.var_b6738da2e3d920e1.size] = effect_name;
}

function function_8ea31b9698792c75(duration) {
  var_b2e22d704f73057c = randomint(level.var_b6738da2e3d920e1.size);
  effect_name = level.var_b6738da2e3d920e1[var_b2e22d704f73057c];
  function_74e214b35450652b(effect_name, duration);
}

function function_74e214b35450652b(effect_name, duration) {
  thread function_e4bc34994566985(level.var_8e65f0dce5ac797b[effect_name], duration);
}

function private function_e4bc34994566985(var_aebb2520aa2deb9, duration) {
  self endon(#"death_or_disconnect");

  if(utility::ent_flag("ghoul_blast_effect") || utility::ent_flag("prevent_ghoul_blast_effect")) {
    return;
  }

  iprintlnbold("<dev string:x24>" + var_aebb2520aa2deb9.effect_name);

  utility::ent_flag_set("ghoul_blast_effect");
  utility::function_32b24db3127bff40("blast_attack_fx", "on");

  if(!isDefined(duration)) {
    duration = var_aebb2520aa2deb9.default_duration;
  }

  if(isDefined(var_aebb2520aa2deb9.var_ee6100f7391231e3)) {
    [[var_aebb2520aa2deb9.var_ee6100f7391231e3]](self, duration);
  }

  wait duration;

  if(isDefined(var_aebb2520aa2deb9.var_b11a916a09e1507)) {
    [[var_aebb2520aa2deb9.var_b11a916a09e1507]](self);
  }

  utility::ent_flag_clear("ghoul_blast_effect");
}

function private function_f2a851e509dd8f20(player, duration) {
  base_angles = player getplayerangles();
  var_927e4c2d5229aae8 = randomfloatrange(15, 30);
  var_d5baffb3ddabfdb1 = randomfloatrange(5, 20);
  var_927e4c2d5229aae8 *= utility::cointoss() ? 1 : -1;
  var_d5baffb3ddabfdb1 *= utility::cointoss() ? 1 : -1;
  player setplayerangles((base_angles[0] + var_927e4c2d5229aae8, base_angles[1] + var_d5baffb3ddabfdb1, base_angles[2]));
}

function private function_6743c069a59aa013(player, duration) {
  primary_weapons = player.primaryweapons;
  primary_weapons[primary_weapons.size] = player.var_cc1262e66dbb1c79;
  current_weapon = player getcurrentweapon();
  var_f8431926984bb559 = undefined;

  foreach(weapon in primary_weapons) {
    if(weapon === current_weapon) {
      continue;
    }

    if(weapon.classname == "fist") {
      continue;
    }

    if(!weapon.ismelee) {
      var_f8431926984bb559 = weapon;
      break;
    }

    var_f8431926984bb559 = weapon;
  }

  player switchtoweapon(var_f8431926984bb559);
}

function private function_28161c3b6a6e6611(player, duration) {
  if(!isDefined(self.movespeedscaler) || self.movespeedscaler == 1) {
    self.var_680c514ad2abe8b5 = 1;
    self.var_86539b167cc27115 = self.movespeedscaler;
    self.movespeedscaler = 0.6;
    common::function_a0f5c85d465c5f0a("moveSpeedScaler", self.movespeedscaler - 1);
    self setmovespeedscale(self.movespeedscaler);
  }
}

function private function_16099addd9539d39(player) {
  if(self.var_680c514ad2abe8b5) {
    self.movespeedscaler = self.var_86539b167cc27115;

    if(!isDefined(self.movespeedscaler) || self.movespeedscaler == 1) {
      common::function_d85a92c557ea5a52("moveSpeedScaler");
    } else {
      common::function_a0f5c85d465c5f0a("moveSpeedScaler", self.movespeedscaler - 1);
    }

    self setmovespeedscale(self.movespeedscaler ?? 1);
    self.var_680c514ad2abe8b5 = undefined;
    self.var_86539b167cc27115 = undefined;
  }
}

function private function_de19958fb75733b3(player, duration) {}

function private function_b9be9bcf0203befb(player) {}

function private function_afedbcb646fff911(player, duration) {
  player shellshock(level.var_bfa8093807c5a2a2, duration);
  function_28161c3b6a6e6611(player, duration);
}

function private function_443767461fe5ef59(player) {
  function_16099addd9539d39(player);
}

function private function_1270f287c4f22907(player, duration) {
  pbgpostfxbundlestart(player, level.var_efa83f36ebf38260);
  player setscriptablepartstate("snd_zm_hallucinate", "activate", 0);
  function_28161c3b6a6e6611(player, duration);
}

function private function_1d583010e0b25d7f(player) {
  player setscriptablepartstate("snd_zm_hallucinate", "deactivate", 0);
  function_16099addd9539d39(player);
}

function private function_8ddf2c0d5efe3d00() {
  devgui::function_9082edeb5db93280("<dev string:x38>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x56>", "<dev string:x69>", &function_ae16cfecd700cd75);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7c>", "<dev string:x90>", &function_717842a890e40210);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xa4>", "<dev string:xb6>", &function_835092fb57415fe1);

  foreach(effect_name in level.var_b6738da2e3d920e1) {
    devgui::function_cd4e263c1f3018ae("<dev string:xc8>" + effect_name, "<dev string:xd6>" + effect_name, &function_6ad49458e2bfa909);
  }

  devgui::function_77df7fe7dd273e10();
}

function private function_ae16cfecd700cd75() {
  var_14cbc576bb233b4b = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xeb>");

  if(isDefined(var_14cbc576bb233b4b)) {
    var_14cbc576bb233b4b utility::function_7c10ea82c1e305b8("<dev string:xf8>", "<dev string:xfd>");
    var_14cbc576bb233b4b function_786bb6aa1b76c7ee("<dev string:x109>", 1);
  }
}

function private function_717842a890e40210() {
  foreach(player in level.players) {
    if(isalive(player)) {
      player function_8ea31b9698792c75();
    }
  }
}

function private function_6ad49458e2bfa909(param) {
  foreach(player in level.players) {
    if(isalive(player)) {
      player function_74e214b35450652b(param[0]);
    }
  }
}

function private function_835092fb57415fe1() {
  if(level.var_61c87e0fffec0a08) {
    level.var_61c87e0fffec0a08 = 0;
  } else {
    level.var_61c87e0fffec0a08 = 1;
  }

  iprintlnbold(level.var_61c87e0fffec0a08 ? "<dev string:x119>" : "<dev string:x13c>");
}

function private function_903258e78a2b7f9e(var_2cc7b99c0f989b37) {
  if(!level.var_61c87e0fffec0a08) {
    return;
  }

  attack_origin = self gettagorigin("<dev string:x160>");
  var_c40e76cd889834ab = self.angles - (var_2cc7b99c0f989b37 ?? 0, 0, 0);
  var_ee6815b5739b5d0 = anglesToForward(var_c40e76cd889834ab);
  var_689c1280f697b592 = anglestoleft(var_c40e76cd889834ab);
  var_3e6bd751e7e8177e = anglestoup(var_c40e76cd889834ab);
  offset = self.var_54e2772e02f32c54 * sqrt(1 - squared(self.var_4b2ed608445245cb)) / self.var_4b2ed608445245cb;
  var_a4010d4e681c2351 = offset * sqrt(0.5);
  duration = 100;
  var_5930b93dbacab1be = attack_origin + var_ee6815b5739b5d0 * self.var_54e2772e02f32c54;
  line(attack_origin, var_5930b93dbacab1be, (0, 1, 0), 1, 1, 100);
  line(attack_origin, var_5930b93dbacab1be + var_3e6bd751e7e8177e * offset, (0, 1, 0), 1, 1, duration);
  line(attack_origin, var_5930b93dbacab1be - var_3e6bd751e7e8177e * offset, (0, 1, 0), 1, 1, duration);
  line(attack_origin, var_5930b93dbacab1be + var_689c1280f697b592 * offset, (0, 1, 0), 1, 1, duration);
  line(attack_origin, var_5930b93dbacab1be - var_689c1280f697b592 * offset, (0, 1, 0), 1, 1, duration);
  line(attack_origin, var_5930b93dbacab1be + var_3e6bd751e7e8177e * var_a4010d4e681c2351 + var_689c1280f697b592 * var_a4010d4e681c2351, (0, 1, 0), 1, 1, duration);
  line(attack_origin, var_5930b93dbacab1be + var_3e6bd751e7e8177e * var_a4010d4e681c2351 - var_689c1280f697b592 * var_a4010d4e681c2351, (0, 1, 0), 1, 1, duration);
  line(attack_origin, var_5930b93dbacab1be - var_3e6bd751e7e8177e * var_a4010d4e681c2351 + var_689c1280f697b592 * var_a4010d4e681c2351, (0, 1, 0), 1, 1, duration);
  line(attack_origin, var_5930b93dbacab1be - var_3e6bd751e7e8177e * var_a4010d4e681c2351 - var_689c1280f697b592 * var_a4010d4e681c2351, (0, 1, 0), 1, 1, duration);
}

# /