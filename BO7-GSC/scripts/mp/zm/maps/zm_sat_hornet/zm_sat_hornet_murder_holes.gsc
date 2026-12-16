/***************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_murder_holes.gsc
***************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\interaction.gsc;
#using scripts\mp\ammomods\lightray.gsc;
#using scripts\mp\currency.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\traps\trap_core.gsc;
#using script_5560f3066718e34c;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_murder_holes_create_script.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\anim\dialogue;
#using scripts\common\callbacks;
#using scripts\common\create_script_utility;
#using scripts\common\devgui;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_2a44b5ee81b1439d;

function private autoexec __init__system__() {
  system::register(#"murder_holes", undefined, &function_7cf8dacb278a2665, &function_b6be002ded91274c);
}

function private function_7cf8dacb278a2665() {
  level._effect["vfx_sat_hornet_murder_holes_ghostly_rifle_muzzle_flash"] = loadfxasset("vfx_sat_hornet_murder_holes_ghostly_rifle_muzzle_flash");
}

function private function_b6be002ded91274c() {
  create_script_utility::register_cs_offsets("zm_sat_hornet_murder_holes_create_script", (0, -24576, 0), (0, 0, 0));
  zm_sat_hornet_murder_holes_create_script::main();
  level.var_c525aa1a6d99432e = throttle::throttle_initialize("murder_holes", 1);
  level.var_4997cc1b55c8102e = spawnStruct();
  level.var_4997cc1b55c8102e.var_e725bf9b59413d89 = 0;
  level utility::flag_wait("scriptables_ready");
  callback::add("on_zombie_ai_killed", &function_b0f916cb11863d33);
  namespace_10a2622e5cab3909::function_63a557f0f22161af("murder_holes_trap", &function_340882f745709b57, &function_7b8247c341cefb9e, &function_343a6b4ac5902fee, &function_18548d1612658dc1, &function_54696ded15a67a83);
  function_e8fc43c657f4b9d9();
  function_7ddc3bde71aa45ff();
  level thread function_df27d98c3e976541();

  function_d31b66456569393a();

  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_a1e5f0e244a46b3f", &function_24c840e3dfa09439);
}

function private function_e8fc43c657f4b9d9() {
  level.var_4997cc1b55c8102e.var_2747e0528b1f176 = [];
  var_d0c55a86aef7d451 = utility::getStructArray("murder_holes_trap", "targetname").size;
  var_4b5633bb09f45692 = 1;

  for(i = var_4b5633bb09f45692; i < var_4b5633bb09f45692 + var_d0c55a86aef7d451; i++) {
    var_2fe9ace9588585d1 = utility::getStruct("mh_root_" + i, "script_noteworthy");
    var_2fe9ace9588585d1.var_fc824b622a52db8d = utility::getStructArray("mh_komainu_" + i, "targetname");
    var_2fe9ace9588585d1.var_7c2b709771f7223c = [];

    foreach(struct in var_2fe9ace9588585d1.var_fc824b622a52db8d) {
      var_2fe9ace9588585d1.var_7c2b709771f7223c[var_2fe9ace9588585d1.var_7c2b709771f7223c.size] = struct.var_8622ed559ae149a4;

      if(struct.script_label == "alt") {
        struct.var_8622ed559ae149a4.var_33cd52a70a6e7b2b = 1;
      }

      struct.var_4d40b73592a8fc86 = &function_f90f0b102267b3a7;
    }

    var_2fe9ace9588585d1.var_86e98321458786e6 = getentitylessscriptablearray("mh_ghosts_" + i, "targetname");
    var_2fe9ace9588585d1.var_d81615913a3103cf = 0;
    var_2fe9ace9588585d1.var_3368e313a4353300 = 0;
    var_2fe9ace9588585d1.var_b26a86209fb2f105 = 0;
    var_2fe9ace9588585d1.var_b2daba095b281799 = 0;

    foreach(Ghost in var_2fe9ace9588585d1.var_86e98321458786e6) {
      Ghost.var_fd1c4fa8e9a59da2 = var_2fe9ace9588585d1;
    }

    level.var_4997cc1b55c8102e.var_2747e0528b1f176[level.var_4997cc1b55c8102e.var_2747e0528b1f176.size] = var_2fe9ace9588585d1;
    var_41484c9967627ea4 = utility::getStruct("mh_upg_" + i, "script_noteworthy");
    var_2fe9ace9588585d1.var_41484c9967627ea4 = var_41484c9967627ea4;
  }

  level utility::flag_set("mh_ready");
}

function private function_f90f0b102267b3a7(str_part, str_state) {
  function_73d62b7ad489e020(self.var_32f1e7774266024b, str_part, str_state);
}

function private function_7ddc3bde71aa45ff() {
  foreach(trap in level.var_4997cc1b55c8102e.var_2747e0528b1f176) {
    foreach(Komainu in trap.var_7c2b709771f7223c) {
      if(!Komainu.var_33cd52a70a6e7b2b) {
        Komainu setscriptablepartstate("model", "alt");
      }
    }
  }
}

function function_9ceca8d29317aa92(var_ff879b2ba2ca991c) {
  if(var_ff879b2ba2ca991c.var_df00f5fbf4a6d195) {
    return;
  }

  var_ff879b2ba2ca991c.var_df00f5fbf4a6d195 = 1;
  var_ff879b2ba2ca991c.var_4dcbf485031cd3e6 = &function_ebbc83ae5ae506d2;
  function_73d62b7ad489e020(var_ff879b2ba2ca991c, "glyph", "lock");
  function_73d62b7ad489e020(var_ff879b2ba2ca991c, "base", "no_power");
  function_d800e5849992e281(var_ff879b2ba2ca991c, "fx", "none");
}

function function_3564479f464a54bd(var_ff879b2ba2ca991c) {
  if(var_ff879b2ba2ca991c.var_df00f5fbf4a6d195) {
    return;
  }

  function_73d62b7ad489e020(var_ff879b2ba2ca991c, "damage", "pristine");
}

function function_1802c8377563dddf(var_ff879b2ba2ca991c) {
  if(var_ff879b2ba2ca991c.var_df00f5fbf4a6d195) {
    return;
  }

  function_73d62b7ad489e020(var_ff879b2ba2ca991c, "damage", "none");
}

function function_a5a77f6d33ed909(var_ff879b2ba2ca991c) {
  if(!var_ff879b2ba2ca991c.var_df00f5fbf4a6d195) {
    return;
  }

  var_ff879b2ba2ca991c.var_df00f5fbf4a6d195 = undefined;
  var_ff879b2ba2ca991c.var_4dcbf485031cd3e6 = undefined;
  function_73d62b7ad489e020(var_ff879b2ba2ca991c, "glyph", "none");
  function_73d62b7ad489e020(var_ff879b2ba2ca991c, "base", "ready");
  function_d800e5849992e281(var_ff879b2ba2ca991c, "fx", "ready");
}

function private function_340882f745709b57(activator) {
  self.var_32f1e7774266024b notify(#"trap_activated");
  self.var_32f1e7774266024b.var_711e3c9a288e87ff = 1;
  self.var_32f1e7774266024b.activator = activator;
  self.var_32f1e7774266024b.var_7aec9808165fa725 = self;

  if(isDefined(activator) && !activator utility::ent_flag("laser_trap_first_kill_vo")) {
    if(!level callback::exists("on_zombie_ai_killed", &function_f00c0f833e8147fc)) {
      level callback::add("on_zombie_ai_killed", &function_f00c0f833e8147fc);
    }
  }

  function_acdf38ad5093d64d(self.var_32f1e7774266024b);
}

function private function_7b8247c341cefb9e(activator) {
  self.var_32f1e7774266024b notify(#"hash_c8d203172f7b8d10");
  self.var_32f1e7774266024b.var_711e3c9a288e87ff = undefined;
  self.var_32f1e7774266024b.activator = undefined;
  self.var_32f1e7774266024b.var_9339b1b1ae6d30bd = undefined;
  function_d800e5849992e281(self, "fx", "none", 1);
}

function private function_343a6b4ac5902fee(activator, interact) {
  if(self.var_df00f5fbf4a6d195) {
    return false;
  }

  if(!level utility::flag("power_on") && !level utility::flag("force_traps_on")) {
    return false;
  }

  if(!activator currency::attempt_purchase(#"essence", 0)) {
    return false;
  }

  return true;
}

function private function_18548d1612658dc1(activator) {
  self.var_4dcbf485031cd3e6 = undefined;
  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_ebbc83ae5ae506d2(activator) {
  return {
    #string: &"ZM_SAT_HORNET/RECAP_REQUIRED", #type: "HINT_NOBUTTON"};
}

function private function_54696ded15a67a83(activator) {
  level endon(#"game_ended");
  function_d800e5849992e281(self, "fx", "none");

  if(self.var_df00f5fbf4a6d195) {
    function_73d62b7ad489e020(self, "base", "no_power");
  } else {
    function_73d62b7ad489e020(self, "base", "cooldown");
  }

  if(getdvarint(@ "hash_cfcdb945d0507870", 0) == 1) {
    var_1b91b0e87ee50587 = level.var_d6ac96657b3d40e7;
  }

  if(!isDefined(var_1b91b0e87ee50587)) {
    if(isDefined(level.var_228d4dde2f35bfcb)) {
      var_1b91b0e87ee50587 = 2;
    } else {
      var_1b91b0e87ee50587 = 60;
    }
  }

  utility::waittill_notify_or_timeout("trap_finish_cooldown_early", var_1b91b0e87ee50587);
  self notify(#"cooldown_finished");
  function_d800e5849992e281(self, "fx", "ready");

  if(self.var_df00f5fbf4a6d195) {
    function_73d62b7ad489e020(self, "base", "no_power");
    return;
  }

  function_73d62b7ad489e020(self, "base", "ready");
}

function private function_df27d98c3e976541() {
  level utility::flag_wait_any("power_on", "force_traps_on");
  wait 0.25;

  if(!level utility::flag("all_traps_disabled")) {
    function_53e8f28ae292bd06("fx", "ready");
  } else {
    level utility::flag_waitopen("all_traps_disabled");
    function_53e8f28ae292bd06("fx", "ready");
  }

  function_156db6bb06d3e3e6("base", "ready");
}

function private function_acdf38ad5093d64d(var_ff879b2ba2ca991c) {
  level thread function_42443638073c50f2(var_ff879b2ba2ca991c);
}

function private function_42443638073c50f2(var_ff879b2ba2ca991c) {
  var_ff879b2ba2ca991c endon(#"hash_c8d203172f7b8d10");
  var_6e2b4d51e22a7b81 = [];
  var_6e2b4a51e22a74e8 = [];
  var_e4b227e2fcccf4fb = var_ff879b2ba2ca991c.activator.team;

  foreach(Ghost in var_ff879b2ba2ca991c.var_86e98321458786e6) {
    if(Ghost.script_noteworthy == "1") {
      var_6e2b4d51e22a7b81[var_6e2b4d51e22a7b81.size] = Ghost;
      continue;
    }

    var_6e2b4a51e22a74e8[var_6e2b4a51e22a74e8.size] = Ghost;
  }

  while(true) {
    foreach(Ghost in var_6e2b4d51e22a7b81) {
      target = Ghost function_85660149be8f550(var_e4b227e2fcccf4fb);

      if(isalive(target)) {
        Ghost thread function_6d459758e3503c2e(target);
      }
    }

    var_4a51e5c73c92f230 = randomfloatrange(0.4, 0.6);
    wait var_4a51e5c73c92f230;

    foreach(Ghost in var_6e2b4a51e22a74e8) {
      target = Ghost function_85660149be8f550(var_e4b227e2fcccf4fb);

      if(isalive(target)) {
        Ghost thread function_6d459758e3503c2e(target);
      }
    }

    var_ed7744754b443618 = randomfloatrange(1.4, 1.8) - var_4a51e5c73c92f230;
    wait var_ed7744754b443618;
  }
}

function private function_85660149be8f550(var_e4b227e2fcccf4fb) {
  potential_targets = [];
  var_ce294a7649afea08 = getaiarrayinradius(self.origin, 500);

  foreach(ai in var_ce294a7649afea08) {
    var_9a9c457947ce96f2 = utility::within_fov(self.origin, self.angles, ai.origin, cos(45));

    if(var_9a9c457947ce96f2 && isalive(ai) && ai.team != var_e4b227e2fcccf4fb) {
      potential_targets[potential_targets.size] = ai;
    }
  }

  if(potential_targets.size > 0) {
    return utility::array_random(potential_targets);
  }
}

function private function_6d459758e3503c2e(target) {
  level endon(#"game_ended");

  if(!self.var_fd1c4fa8e9a59da2.var_9339b1b1ae6d30bd) {
    self.var_fd1c4fa8e9a59da2.var_9339b1b1ae6d30bd = 1;
    self.var_fd1c4fa8e9a59da2.speaker = utility::spawn_tag_origin(level.players[0].origin);
    self.var_fd1c4fa8e9a59da2.speaker dialogue::say("dx_zm_htrp_trft_ghrm_htfmdrhlcmm");
  }

  var_8f260641d6d1be04 = function_967374f4fced28e7(self.var_fd1c4fa8e9a59da2) ?? "rifle";

  switch (var_8f260641d6d1be04) {
    case #"hash_95de77bd9ef1f27f":
      thread function_9da13a1f1efee539(target, "red_ug_mh");
      self.var_fd1c4fa8e9a59da2.var_d81615913a3103cf = gettime();
      break;
    case #"hash_c83704da3472455f":
      thread shoot_rifle(target, "green_ug_mh");
      self.var_fd1c4fa8e9a59da2.var_3368e313a4353300 = gettime();
      break;
    case #"hash_577cc846df74818e":
      thread function_9da13a1f1efee539(target, "yellow_ug_mh");
      self.var_fd1c4fa8e9a59da2.var_b26a86209fb2f105 = gettime();
      break;
    case #"hash_89ad2801d88826a5":
      function_435e50542cd532e2();
      self.var_fd1c4fa8e9a59da2.var_b2daba095b281799 = gettime();
      break;
    case #"hash_badf8f8f263b2b7c":
      thread function_9da13a1f1efee539(target);
      break;
    case #"hash_8cdaf2e4ecfe5b51":
    default:
      thread shoot_rifle(target);
      break;
  }

  wait 0.8;
}

function private function_967374f4fced28e7(var_ff879b2ba2ca991c) {
  var_9b9e0e03acdd21b1 = 100;
  var_31bec983e44c8b05 = [];
  var_5dc7013c7fc5a551 = [];
  var_9f4268f53ccaff43 = [25, 15, 20, 10];

  if(var_ff879b2ba2ca991c utility::ent_flag("red_ug_mh") || level utility::flag("red_ug_mh")) {
    if(utility::time_has_passed(var_ff879b2ba2ca991c.var_d81615913a3103cf, 4)) {
      var_31bec983e44c8b05[var_31bec983e44c8b05.size] = "red_ug_mh";
      var_5dc7013c7fc5a551[var_5dc7013c7fc5a551.size] = 25;
      var_9b9e0e03acdd21b1 -= 25;
    }
  }

  if(var_ff879b2ba2ca991c utility::ent_flag("green_ug_mh") || level utility::flag("green_ug_mh")) {
    if(utility::time_has_passed(var_ff879b2ba2ca991c.var_3368e313a4353300, 6)) {
      var_31bec983e44c8b05[var_31bec983e44c8b05.size] = "green_ug_mh";
      var_5dc7013c7fc5a551[var_5dc7013c7fc5a551.size] = 15;
      var_9b9e0e03acdd21b1 -= 15;
    }
  }

  if(var_ff879b2ba2ca991c utility::ent_flag("yellow_ug_mh") || level utility::flag("yellow_ug_mh")) {
    if(utility::time_has_passed(var_ff879b2ba2ca991c.var_b26a86209fb2f105, 9)) {
      var_31bec983e44c8b05[var_31bec983e44c8b05.size] = "yellow_ug_mh";
      var_5dc7013c7fc5a551[var_5dc7013c7fc5a551.size] = 20;
      var_9b9e0e03acdd21b1 -= 20;
    }
  }

  if(var_ff879b2ba2ca991c utility::ent_flag("white_ug_mh") || level utility::flag("white_ug_mh")) {
    if(utility::time_has_passed(var_ff879b2ba2ca991c.var_b2daba095b281799, 15)) {
      var_31bec983e44c8b05[var_31bec983e44c8b05.size] = "white_ug_mh";
      var_5dc7013c7fc5a551[var_5dc7013c7fc5a551.size] = 10;
      var_9b9e0e03acdd21b1 -= 10;
    }
  }

  var_31bec983e44c8b05[var_31bec983e44c8b05.size] = "cannon";
  var_5dc7013c7fc5a551[var_5dc7013c7fc5a551.size] = 8;
  var_9b9e0e03acdd21b1 -= 8;
  var_31bec983e44c8b05[var_31bec983e44c8b05.size] = "rifle";
  var_5dc7013c7fc5a551[var_5dc7013c7fc5a551.size] = var_9b9e0e03acdd21b1;
  return utility::random_weighted(var_31bec983e44c8b05, var_5dc7013c7fc5a551);
}

function private shoot_rifle(target, upgrade_type) {
  level endon(#"game_ended");
  function_6b00a8e52989498e("shoot_rifle", upgrade_type);
  self.var_8bd50ab544e66903 = 1;
  waitframe();
  fire_projectile(target, "rifle", upgrade_type);
  wait 1.2;
  function_6e5a310c4831e287(upgrade_type);
  self.var_8bd50ab544e66903 = undefined;
}

function private function_9da13a1f1efee539(target, upgrade_type) {
  level endon(#"game_ended");
  function_6b00a8e52989498e("shoot_cannon", upgrade_type, "samurai_cannon");
  self.var_8bd50ab544e66903 = 1;
  waitframe();
  fire_projectile(target, "cannon", upgrade_type);
  wait 1.2;
  function_6e5a310c4831e287(upgrade_type);
  self.var_8bd50ab544e66903 = undefined;
}

function private fire_projectile(target, var_5921dd34bcb941a6 = "rifle", upgrade_type) {
  destination = target.origin;

  if(var_5921dd34bcb941a6 == "rifle" && !target._blackboard.var_6391b373c0f57a6d) {
    var_c47b57096e029b89 = (0, 0, 50) * randomfloatrange(0.75, 1.25);
    destination += var_c47b57096e029b89;
  }

  var_2b3937430c9a4a86 = makeweapon(utility::function_d0cb6b33aff40a94(hashcat(#"hash_a08196c5f0fc90b5", var_5921dd34bcb941a6)));
  var_184e6a6a89ede5e0 = utility::getStruct(self.targetname + "_" + self.script_parameters).origin;
  projectile = weapon_utility::_magicbullet(var_2b3937430c9a4a86, var_184e6a6a89ede5e0, destination);
  forward = destination - var_184e6a6a89ede5e0;
  right = vectorNormalize(vectorcross((0, 0, 1), forward));
  playFX(utility::getfx("vfx_sat_hornet_murder_holes_ghostly_rifle_muzzle_flash"), var_184e6a6a89ede5e0, right);
  projectile.targetname = "trap_attacker";
  projectile.activator = self.var_fd1c4fa8e9a59da2.activator;
  projectile.attack_entity = self.var_fd1c4fa8e9a59da2.var_7aec9808165fa725.attack_entity;
  projectile.attack_entity.var_a51015bf03dd4089 = 1;
  projectile.attack_entity.var_fd1c4fa8e9a59da2 = self.var_fd1c4fa8e9a59da2;
  wait 0.15;
  var_f1986aa4f7ed9c7f = projectile.origin;
  round_difficulty = zm_utility::get_round_number();
  zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
  function_b1c2600e423756e4(target, projectile, zombie_base_health);

  if(var_5921dd34bcb941a6 == "cannon") {
    if(upgrade_type == "red_ug_mh") {
      var_266e77e984cde083 = utility::spawn_model(%"hash_32f3a56db0eb308c", var_f1986aa4f7ed9c7f, (0, 0, 0));
      var_266e77e984cde083 setscriptablepartstate("impact_floor", "red");
      var_266e77e984cde083 utility::delaycall(3, &delete);
      thread function_ee010dc95b3a3127(var_f1986aa4f7ed9c7f, zombie_base_health, 250, 1, 0.5);
    } else if(upgrade_type == "yellow_ug_mh") {
      var_266e77e984cde083 = utility::spawn_model(%"hash_32f3a56db0eb308c", var_f1986aa4f7ed9c7f, (0, 0, 0));
      var_266e77e984cde083 setscriptablepartstate("impact_floor", "yellow");
      var_266e77e984cde083 utility::delaycall(5.5, &delete);
      function_d1db4121c9d73fe5(projectile);
    } else {
      thread function_ee010dc95b3a3127(var_f1986aa4f7ed9c7f, zombie_base_health);
    }

    return;
  }

  if(upgrade_type == "green_ug_mh") {
    function_4569c5dd9ac763e0(target);
  }
}

function private function_b1c2600e423756e4(zombie, projectile, zombie_base_health) {
  if(!isalive(zombie)) {
    return;
  }

  if(zombie.aicategory == "hvt") {
    damage_scalar = 0.1;
    zombie dodamage(int(zombie_base_health * damage_scalar), zombie.origin, projectile.attack_entity, projectile.attack_entity, "MOD_PROJECTILE", "<explicitweaponnone>", "none", undefined, 1073741824);
  }

  if(zombie.aicategory == "elite") {
    damage_scalar = 0.1;
    zombie dodamage(int(zombie_base_health * damage_scalar), zombie.origin, projectile.attack_entity, projectile.attack_entity, "MOD_PROJECTILE", "<explicitweaponnone>", "none", undefined, 1073741824);
    return;
  }

  if(zombie.aicategory == "special") {
    damage_scalar = 0.25;
    zombie dodamage(int(zombie_base_health * damage_scalar), zombie.origin, projectile.attack_entity, projectile.attack_entity, "MOD_PROJECTILE", "<explicitweaponnone>", "none", undefined, 1073741824);
    return;
  }

  if(zombie.aicategory == "normal") {
    zombie dodamage(int(zombie_base_health), zombie.origin, projectile.attack_entity, projectile.attack_entity, "MOD_PROJECTILE", "<explicitweaponnone>", "none", undefined, 1073741824);
  }
}

function private function_ee010dc95b3a3127(var_f1986aa4f7ed9c7f, zombie_base_health, var_ce7fb8f8d6b6b055 = 150, var_58ef58c46b24f5c6 = 0.5, var_bfd52c62496efc50 = 0.25) {
  level endon(#"game_ended");
  player = self.var_fd1c4fa8e9a59da2.activator ?? level.players[0];

  if(isDefined(player)) {
    player radiusdamage(var_f1986aa4f7ed9c7f, var_ce7fb8f8d6b6b055, var_58ef58c46b24f5c6 * zombie_base_health, var_bfd52c62496efc50 * zombie_base_health);
    wait 0.3;
    zm_utility::function_1d82e63812f9640a(var_f1986aa4f7ed9c7f, 300);
  }
}

function function_b0f916cb11863d33(sparams) {
  if(sparams.eattacker.var_a51015bf03dd4089) {
    if(isDefined(sparams.eattacker.var_fd1c4fa8e9a59da2)) {
      sparams.eattacker.var_fd1c4fa8e9a59da2 notify(#"hash_9dcf89f0e929dea6");
    }

    self.var_a13bed1ac47e1b2c = 1;
    self.no_powerups = 1;
    utility::ent_flag_set("murder_trap_kill");
    utility::ent_flag_set("dissolve_blue_burn");
  }
}

function private function_6b00a8e52989498e(var_80bc4c5327a02249 = "shoot_rifle", upgrade_type = "none", model_state = "samurai") {
  self setscriptablepartstate("model", model_state);
  self setscriptablepartstate("fx", "none");
  self setscriptablepartstate("anims", var_80bc4c5327a02249);

  switch (upgrade_type) {
    case #"hash_95de77bd9ef1f27f":
      self setscriptablepartstate("upgrade", "red");
      self setscriptablepartstate("spawn", "red");
      utility::delaythread(0.266667, &utility::function_32b24db3127bff40, "upgrade", "none");
      break;
    case #"hash_c83704da3472455f":
      self setscriptablepartstate("upgrade", "green");
      self setscriptablepartstate("spawn", "green");
      utility::delaythread(0.266667, &utility::function_32b24db3127bff40, "upgrade", "none");
      break;
    case #"hash_577cc846df74818e":
      self setscriptablepartstate("upgrade", "yellow");
      self setscriptablepartstate("spawn", "yellow");
      utility::delaythread(0.266667, &utility::function_32b24db3127bff40, "upgrade", "none");
      break;
    case #"hash_89ad2801d88826a5":
      self setscriptablepartstate("upgrade", "white");
      self setscriptablepartstate("spawn", "white");
      utility::delaythread(0.266667, &utility::function_32b24db3127bff40, "upgrade", "none");
      break;
    default:
      self setscriptablepartstate("spawn", "default");
      break;
  }
}

function private function_6e5a310c4831e287(upgrade_type = "none") {
  self setscriptablepartstate("anims", "none");
  self setscriptablepartstate("model", "invisible");
  utility::function_32b24db3127bff40("upgrade", "none");

  switch (upgrade_type) {
    case #"hash_95de77bd9ef1f27f":
      self setscriptablepartstate("despawn", "red");
      break;
    case #"hash_c83704da3472455f":
      self setscriptablepartstate("despawn", "green");
      break;
    case #"hash_577cc846df74818e":
      self setscriptablepartstate("despawn", "yellow");
      break;
    case #"hash_89ad2801d88826a5":
      self setscriptablepartstate("despawn", "white");
      break;
    default:
      self setscriptablepartstate("despawn", "default");
      break;
  }

  if(self.var_fd1c4fa8e9a59da2.var_711e3c9a288e87ff) {
    self setscriptablepartstate("fx", "ready");
    return;
  }

  self setscriptablepartstate("fx", "none");
}

function private function_4d5d8cd52e58668f(var_5921dd34bcb941a6 = "rifle") {
  switch (var_5921dd34bcb941a6) {
    case #"hash_badf8f8f263b2b7c":
      self setscriptablepartstate("visual", "blue_large");
      break;
    case #"hash_8cdaf2e4ecfe5b51":
    default:
      self setscriptablepartstate("visual", "blue_small");
      break;
  }
}

function private function_4e2a3ae1fb41a07(var_5921dd34bcb941a6 = "rifle", upgrade_type) {
  var_be108cfea6e0a252 = upgrade_type ?? var_5921dd34bcb941a6;

  switch (var_be108cfea6e0a252) {
    case #"hash_95de77bd9ef1f27f":
      self setscriptablepartstate("impact_floor", "red");
      break;
    case #"hash_577cc846df74818e":
      self setscriptablepartstate("impact_floor", "yellow");
      break;
    case #"hash_e32d2a49d1ac024c":
      self setscriptablepartstate("impact_body", "blue_large");
      break;
    case #"hash_badf8f8f263b2b7c":
      self setscriptablepartstate("visual", "invisible");
      self setscriptablepartstate("impact_floor", "200_unit_field_blue");
      break;
    case #"hash_8cdaf2e4ecfe5b51":
    default:
      self setscriptablepartstate("visual", "invisible");
      self setscriptablepartstate("impact_body", "blue_large");
      break;
  }
}

function private function_d800e5849992e281(trap, part, state, var_8760471bc0ebe87b = 0) {
  foreach(Ghost in trap.var_86e98321458786e6) {
    if(var_8760471bc0ebe87b) {
      if(!Ghost.var_8bd50ab544e66903) {
        Ghost setscriptablepartstate(part, state);
      }

      continue;
    }

    Ghost setscriptablepartstate(part, state);
  }
}

function private function_73d62b7ad489e020(trap, part, state) {
  foreach(Komainu in trap.var_7c2b709771f7223c) {
    if(!Komainu.var_33cd52a70a6e7b2b || !arraycontains(["ready", "cooldown", "activate"], state)) {
      Komainu setscriptablepartstate(part, state);
      continue;
    }

    Komainu setscriptablepartstate(part, state + "_alt");
  }
}

function private function_53e8f28ae292bd06(var_19e95916924a9178, var_f6739410fed19ecc) {
  part = var_19e95916924a9178 ?? "model";
  state = var_f6739410fed19ecc ?? "samurai";

  foreach(var_fd1c4fa8e9a59da2 in level.var_4997cc1b55c8102e.var_2747e0528b1f176) {
    foreach(Ghost in var_fd1c4fa8e9a59da2.var_86e98321458786e6) {
      if(Ghost.var_df00f5fbf4a6d195) {
        continue;
      }

      Ghost setscriptablepartstate(part, state);
    }
  }
}

function private function_156db6bb06d3e3e6(var_19e95916924a9178, var_f6739410fed19ecc) {
  part = var_19e95916924a9178 ?? "fx";
  state = var_f6739410fed19ecc ?? "red";

  foreach(var_fd1c4fa8e9a59da2 in level.var_4997cc1b55c8102e.var_2747e0528b1f176) {
    function_73d62b7ad489e020(var_fd1c4fa8e9a59da2, part, state);
  }
}

function private function_f00c0f833e8147fc(params) {
  if(!isDefined(params.eattacker.activator)) {
    return;
  }

  activator = params.eattacker.activator;

  if(activator utility::ent_flag("hornet_murder_hole_first_kill")) {
    return;
  }

  level callback::remove("on_zombie_ai_killed", &function_f00c0f833e8147fc);
  activator utility::ent_flag_set("hornet_murder_hole_first_kill");
  var_db75d3de862ce072 = activator zm_vo::function_8c1a12974bd11f01(#"hornet_murder_hole_first_kill");

  if(!var_db75d3de862ce072 && activator) {
    activator utility::ent_flag_clear("hornet_murder_hole_first_kill");
  }
}

function function_58f46e59c7861579(var_ff879b2ba2ca991c) {
  level endon(#"hash_a95f820df4cd73d1");
  level utility::flag_set("upg_rou_ac");
  var_8ad52ccf3dd98ecb = function_2e18f0231cfcedee(var_ff879b2ba2ca991c);
  var_4ab26c2ecd72d137 = function_849ed3a54a5232dc(var_ff879b2ba2ca991c, var_8ad52ccf3dd98ecb);
  var_d919595e90bf8b12 = [];
  circle_center = var_ff879b2ba2ca991c.var_41484c9967627ea4.origin + (0, 0, 48);
  slot = {
    #angles: var_ff879b2ba2ca991c.var_41484c9967627ea4.angles, #origin: circle_center + (0, 0, 24)
  };
  var_ff879b2ba2ca991c.var_d919595e90bf8b12 = var_d919595e90bf8b12;
  var_ff879b2ba2ca991c.circle_center = circle_center;

  foreach(upgrade in var_8ad52ccf3dd98ecb) {
    sbl = spawnscriptable(%"hash_38d4c60a959f6166", slot.origin, slot.angles);
    sbl setscriptablepartstate("wisp", upgrade.part);
    sbl.mover = utility::spawn_model(%"tag_origin", slot.origin, slot.angles);
    sbl scriptablesetparententity(sbl.mover);
    var_d919595e90bf8b12[var_d919595e90bf8b12.size] = sbl;
    level thread function_4b2237d18e939f65(sbl.mover, circle_center, slot);
    wait 3.6 / var_4ab26c2ecd72d137.size;
  }

  interact = interaction::register_interact(circle_center, 64, &function_c82f84ada372cb5e);
  interact.var_ff879b2ba2ca991c = var_ff879b2ba2ca991c;
}

function private function_41a74dff46155b5c(var_ff879b2ba2ca991c) {
  level endon(#"hash_a95f820df4cd73d1");
  level endon(#"hash_728df321137ade0f");
  wait 60;
  function_c65445b5e2a217fa(var_ff879b2ba2ca991c);
}

function private function_4b2237d18e939f65(mover, circle_center, slot) {
  level endon(#"hash_a95f820df4cd73d1");
  mover endon(#"hash_85eaafb1a4703057");
  axis = anglestoaxis(slot.angles);
  angles = axistoangles(axis["up"] * -1, axis["right"], axis["forward"]);

  while(true) {
    mover utility::follow_circle(24, 3.6, circle_center, 1, angles, undefined, undefined, 0);
  }
}

function private function_c65445b5e2a217fa(var_ff879b2ba2ca991c) {
  foreach(sbl in var_ff879b2ba2ca991c.var_d919595e90bf8b12) {
    sbl.mover delete();
    sbl freescriptable();
  }

  level notify(#"hash_a95f820df4cd73d1");
}

function private function_2e18f0231cfcedee(var_ff879b2ba2ca991c) {
  var_296defd0c383276b = [];

  if(!var_ff879b2ba2ca991c utility::ent_flag("red_ug_mh") && !level utility::flag("red_ug_mh")) {
    var_41484c9967627ea4 = {
      #part: "on_wrath", #flag: "red_ug_mh"};
    var_296defd0c383276b[var_296defd0c383276b.size] = var_41484c9967627ea4;
  }

  if(!var_ff879b2ba2ca991c utility::ent_flag("green_ug_mh") && !level utility::flag("green_ug_mh")) {
    var_41484c9967627ea4 = {
      #part: "on_benevolence", #flag: "green_ug_mh"};
    var_296defd0c383276b[var_296defd0c383276b.size] = var_41484c9967627ea4;
  }

  if(!var_ff879b2ba2ca991c utility::ent_flag("yellow_ug_mh") && !level utility::flag("yellow_ug_mh")) {
    var_41484c9967627ea4 = {
      #part: "on_distraction", #flag: "yellow_ug_mh"};
    var_296defd0c383276b[var_296defd0c383276b.size] = var_41484c9967627ea4;
  }

  if(!var_ff879b2ba2ca991c utility::ent_flag("white_ug_mh") && !level utility::flag("white_ug_mh")) {
    var_41484c9967627ea4 = {
      #part: "on_salvation", #flag: "white_ug_mh"};
    var_296defd0c383276b[var_296defd0c383276b.size] = var_41484c9967627ea4;
  }

  return var_296defd0c383276b;
}

function private function_849ed3a54a5232dc(var_ff879b2ba2ca991c, var_8ad52ccf3dd98ecb) {
  var_4ab26c2ecd72d137 = [];
  var_2ac82829e0015950 = var_ff879b2ba2ca991c.var_41484c9967627ea4;

  if(var_8ad52ccf3dd98ecb.size == 4) {
    right = anglestoright(var_2ac82829e0015950.angles);
    slot_1 = {
      #angles: var_2ac82829e0015950.angles, #origin: var_2ac82829e0015950.origin + (0, 0, 72)
    };
    slot_2 = {
      #angles: var_2ac82829e0015950.angles, #origin: var_2ac82829e0015950.origin + (0, 0, 24)
    };
    slot_3 = {
      #angles: var_2ac82829e0015950.angles, #origin: var_2ac82829e0015950.origin + (0, 0, 48) + right * 24
    };
    slot_4 = {
      #angles: var_2ac82829e0015950.angles, #origin: var_2ac82829e0015950.origin + (0, 0, 48) - right * 24
    };
    var_4ab26c2ecd72d137 = [slot_1, slot_2, slot_3, slot_4];
  } else if(var_8ad52ccf3dd98ecb.size == 3) {
    right = anglestoright(var_2ac82829e0015950.angles);
    slot_1 = {
      #angles: var_2ac82829e0015950.angles, #origin: var_2ac82829e0015950.origin + (0, 0, 72)
    };
    slot_2 = {
      #angles: var_2ac82829e0015950.angles, #origin: var_2ac82829e0015950.origin + (0, 0, 24)
    };
    slot_3 = {
      #angles: var_2ac82829e0015950.angles, #origin: var_2ac82829e0015950.origin + (0, 0, 48) + right * 24
    };
    var_4ab26c2ecd72d137 = [slot_1, slot_2, slot_3];
  } else if(var_8ad52ccf3dd98ecb.size == 2) {
    slot_1 = {
      #angles: var_2ac82829e0015950.angles, #origin: var_2ac82829e0015950.origin + (0, 0, 72)
    };
    slot_2 = {
      #angles: var_2ac82829e0015950.angles, #origin: var_2ac82829e0015950.origin + (0, 0, 24)
    };
    var_4ab26c2ecd72d137 = [slot_1, slot_2];
  } else if(var_8ad52ccf3dd98ecb.size == 1) {
    slot_1 = {
      #angles: var_2ac82829e0015950.angles, #origin: var_2ac82829e0015950.origin + (0, 0, 72)
    };
    var_4ab26c2ecd72d137 = [slot_1];
  }

  return var_4ab26c2ecd72d137;
}

function private function_c82f84ada372cb5e(player) {
  if(player currency::attempt_purchase(#"essence", 500, 1, 0, #"hash_a76471fdd38981f")) {
    level notify(#"hash_728df321137ade0f");
    self makeunusable();
    function_7b17a73a04475dfa(self.var_ff879b2ba2ca991c);
    level utility::flag_clear("upg_rou_ac");
    player thread utility::callsharedfunc(#"zombie_challenges", #"hash_87e01be9659e3568", #"hash_cfd61d3a394ba4eb");
    self delete();
  }
}

function private function_84d44cc985ea1bb6(player) {
  if(player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  }

  return {
    #string: &"", #type: "HINT_NOICON"};
}

function private function_7b17a73a04475dfa(var_ff879b2ba2ca991c) {
  if(var_ff879b2ba2ca991c.var_d919595e90bf8b12.size <= 0) {
    return;
  }

  var_a936585ed95b69c3 = function_2e18f0231cfcedee(var_ff879b2ba2ca991c);

  if(!level.var_4997cc1b55c8102e.var_e725bf9b59413d89) {
    level.var_4997cc1b55c8102e.var_e725bf9b59413d89 = 1;

    foreach(var_41e2efe6a4e858 in var_a936585ed95b69c3) {
      if(var_41e2efe6a4e858.flag == "yellow_ug_mh") {
        upgrade = var_41e2efe6a4e858;
        break;
      }
    }
  }

  if(!isDefined(upgrade)) {
    upgrade = utility::array_random(var_a936585ed95b69c3);
  }

  var_13b0d00d176aa1db = 1;
  var_bafcb39fafba70ad = 2;
  var_96e555ed5cbd3e59 = 1;
  var_bbd9050af7fb557a = 0.5;

  foreach(sbl in var_ff879b2ba2ca991c.var_d919595e90bf8b12) {
    sbl.mover notify(#"hash_85eaafb1a4703057");
    sbl.mover moveTo(var_ff879b2ba2ca991c.circle_center, var_13b0d00d176aa1db, var_13b0d00d176aa1db / 2, 0);
  }

  var_89a383d537d69574 = var_ff879b2ba2ca991c.var_d919595e90bf8b12[0];
  wait var_13b0d00d176aa1db;

  for(i = 1; i < var_ff879b2ba2ca991c.var_d919595e90bf8b12.size; i++) {
    var_ff879b2ba2ca991c.var_d919595e90bf8b12[i].mover delete();
    var_ff879b2ba2ca991c.var_d919595e90bf8b12[i] freescriptable();
  }

  var_89a383d537d69574 setscriptablepartstate("wisp", upgrade.part);
  var_ff879b2ba2ca991c utility::ent_flag_set(upgrade.flag);
  level utility::flag_set(upgrade.flag);
  wait var_bafcb39fafba70ad;
  var_895f080430649abe = averagepoint([var_ff879b2ba2ca991c.var_7c2b709771f7223c[0].origin, var_ff879b2ba2ca991c.var_7c2b709771f7223c[1].origin]);
  height_offset = (0, 0, 160);
  control_pos = averagepoint([var_895f080430649abe, var_89a383d537d69574.mover.origin]) + height_offset;
  var_89a383d537d69574.mover utility::function_8001268940441423(var_89a383d537d69574.mover.origin, var_895f080430649abe + height_offset, control_pos, var_96e555ed5cbd3e59, 1, 1);
  function_2af5710ce1d94e67(upgrade.flag, var_89a383d537d69574.mover.origin);
  var_abdaf74e8bf87942 = spawnscriptable(%"hash_38d4c60a959f6166", var_89a383d537d69574.mover.origin, var_89a383d537d69574.mover.angles);
  var_abdaf74e8bf87942 setscriptablepartstate("wisp", upgrade.part);
  var_abdaf74e8bf87942.mover = utility::spawn_model(%"tag_origin", var_89a383d537d69574.mover.origin, var_89a383d537d69574.mover.angles);
  var_abdaf74e8bf87942 scriptablesetparententity(var_abdaf74e8bf87942.mover);
  level thread function_8e852ae64798bc96(var_89a383d537d69574, var_ff879b2ba2ca991c.var_7c2b709771f7223c[0].origin + (0, 0, 42), var_bbd9050af7fb557a);
  level thread function_8e852ae64798bc96(var_abdaf74e8bf87942, var_ff879b2ba2ca991c.var_7c2b709771f7223c[1].origin + (0, 0, 42), var_bbd9050af7fb557a);
  level notify(#"hash_a95f820df4cd73d1");
}

function private function_8e852ae64798bc96(sbl, end_pos, var_bbd9050af7fb557a) {
  control_pos = averagepoint([sbl.mover.origin, end_pos]) + (0, 0, 60);
  sbl.mover utility::function_8001268940441423(sbl.mover.origin, end_pos, control_pos, var_bbd9050af7fb557a, 1);
  sbl.mover delete();
  sbl freescriptable();
}

function private function_2af5710ce1d94e67(var_43e392366464a31, pos) {
  switch (var_43e392366464a31) {
    case #"hash_577cc846df74818e":
      bundle_name = % "hash_4117299d22d8fe59";
      n_count = 4;
      break;
    case #"hash_89ad2801d88826a5":
      bundle_name = % "hash_428e5b0816d1da5f";
      n_count = 1;
      break;
    case #"hash_c83704da3472455f":
      bundle_name = % "hash_b7cc87910d43670";
      n_count = 4;
      break;
    case #"hash_95de77bd9ef1f27f":
      bundle_name = % "hash_7190196ea689f540";
      n_count = 4;
      break;
    default:
      return;
  }

  itembundle = getscriptbundle(bundle_name);
  spawnoptions = common_item::function_65c7b093a7001815(pos);
  common_item::function_61c2c0251e742ffd(itembundle, n_count, spawnoptions);
}

function private function_4569c5dd9ac763e0(target) {
  player = self.var_fd1c4fa8e9a59da2.activator ?? level.players[0];

  for(i = 0; i < 3; i++) {
    target lightray::function_1ffa747c8a87b592(undefined, player, "MOD_ELEMENTAL_LIGHT", "<explicitweaponnone>", undefined, undefined, undefined, undefined, 1);
  }

  if(level.var_aa68f0927495c6f6.current_target && isarray(level.var_aa68f0927495c6f6.current_target) && getxhashasset(level.var_aa68f0927495c6f6.current_target[0].type) == % "zm_sat_hornet_komainu") {
    var_7306b73201c61041 = int(level.var_aa68f0927495c6f6.var_f6a7d2f77343465d * 0.17);
    level.var_aa68f0927495c6f6.var_ba4b1d1c58e924c0 += var_7306b73201c61041;

    if(level.var_aa68f0927495c6f6.var_ba4b1d1c58e924c0 > level.var_aa68f0927495c6f6.var_f6a7d2f77343465d) {
      level.var_aa68f0927495c6f6.var_ba4b1d1c58e924c0 = level.var_aa68f0927495c6f6.var_f6a7d2f77343465d;
    }

    var_ff879b2ba2ca991c = level.var_aa68f0927495c6f6.var_2747e0528b1f176[level.var_aa68f0927495c6f6.var_af25b3c79b1063ba];
    function_73d62b7ad489e020(var_ff879b2ba2ca991c, "upgrade", "heal");
  }
}

function private function_d1db4121c9d73fe5(projectile) {
  attractor = zombie_attractor_manager::add_attractor(projectile, 2, 175, 0);
  wait 5;
  zombie_attractor_manager::remove_attractor(attractor);
}

function private function_435e50542cd532e2() {
  var_ff879b2ba2ca991c = self.var_fd1c4fa8e9a59da2;
  function_73d62b7ad489e020(var_ff879b2ba2ca991c, "upgrade", "slow");

  foreach(Komainu in var_ff879b2ba2ca991c.var_7c2b709771f7223c) {
    thread function_d127a553e16a02c7(Komainu);
  }
}

function private function_d127a553e16a02c7(Komainu) {
  end_time = gettime() + 10000;

  while(gettime() < end_time) {
    var_255232a5c5895cf6 = getaiarrayinradius(Komainu.origin, 150, zm_utility::function_bd2c15d9f0354e97());

    foreach(zombie in var_255232a5c5895cf6) {
      if(zombie.aicategory == "normal" && !zombie effect_slow::function_c1be3c9f2d0b92d2("mh_fox")) {
        zombie effect_slow::slow("mh_fox", 0.5, 0.55, Komainu);
      }
    }

    wait 0.5;
  }
}

function private function_d31b66456569393a() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_cd4e263c1f3018ae("<dev string:x44>", "<dev string:x61>", &function_c18571250aff5725, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x82>", "<dev string:xa3>", &function_c18571250aff5725, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:xc2>", "<dev string:xe4>", &function_c18571250aff5725, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x10a>", "<dev string:x122>", &function_c18571250aff5725, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x144>", "<dev string:x159>", &function_c18571250aff5725, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x172>", "<dev string:x187>", &function_c18571250aff5725, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x1a1>", "<dev string:x1b6>", &function_c18571250aff5725, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x1cf>", "<dev string:x1e8>", &function_c18571250aff5725, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x205>", "<dev string:x21c>", &function_c18571250aff5725, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x239>", "<dev string:x24e>", &function_c18571250aff5725, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x26d>", "<dev string:x284>", &function_c18571250aff5725, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x2a3>", "<dev string:x2bb>", &function_c18571250aff5725, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x2db>", "<dev string:x2f3>", &function_c18571250aff5725, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x316>", "<dev string:x32f>", &function_c18571250aff5725, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x353>", "<dev string:x36e>", &function_c18571250aff5725, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x394>", "<dev string:x3a1>", &function_1e5457aa36e496c5, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x3bc>", "<dev string:x3cb>", &function_1e5457aa36e496c5, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x3e3>", "<dev string:x3f3>", &function_1e5457aa36e496c5, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x40e>", "<dev string:x420>", &function_1e5457aa36e496c5, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x439>", "<dev string:x447>", &function_b345d101e5778f21, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x451>", "<dev string:x461>", &function_b345d101e5778f21, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x46d>", "<dev string:x47e>", &function_b345d101e5778f21, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x48b>", "<dev string:x49b>", &function_b345d101e5778f21, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x4a7>", "<dev string:x4b9>", &function_b345d101e5778f21, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x4c3>", "<dev string:x4d8>", &function_b345d101e5778f21, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x4e5>", "<dev string:x4f3>", &function_410057d978b01e08, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_c18571250aff5725(params) {
  if(!(isDefined(params[0]) && isDefined(params[1]))) {
    return;
  }

  function_53e8f28ae292bd06(params[0], params[1]);

  if(params[0] == "<dev string:x4ff>") {
    function_53e8f28ae292bd06("<dev string:x505>", "<dev string:x50b>");
  }
}

function private function_1e5457aa36e496c5(params) {
  if(!(isDefined(params[0]) && isDefined(params[1]))) {
    return;
  }

  function_156db6bb06d3e3e6(params[0], params[1]);
}

function private function_b345d101e5778f21(params) {
  if(!isDefined(params[0])) {
    return;
  }

  if(params[0] == "<dev string:x510>") {
    level utility::flag_set("<dev string:x514>");
    level utility::flag_set("<dev string:x51e>");
    level utility::flag_set("<dev string:x52a>");
    level utility::flag_set("<dev string:x537>");
    iprintlnbold("<dev string:x543>");
    return;
  }

  if(params[0] == "<dev string:x54f>") {
    level utility::flag_clear("<dev string:x514>");
    level utility::flag_clear("<dev string:x51e>");
    level utility::flag_clear("<dev string:x52a>");
    level utility::flag_clear("<dev string:x537>");
    iprintlnbold("<dev string:x556>");
    return;
  }

  level utility::flag_set(params[0] + "<dev string:x566>");
  iprintlnbold("<dev string:x56d>" + params[0]);
}

function private function_410057d978b01e08() {
  foreach(var_ff879b2ba2ca991c in level.var_4997cc1b55c8102e.var_2747e0528b1f176) {
    level thread function_58f46e59c7861579(var_ff879b2ba2ca991c);
  }
}

function private function_24c840e3dfa09439() {
  level utility::flag_set("red_ug_mh");
  level utility::flag_set("green_ug_mh");
  level utility::flag_set("yellow_ug_mh");
  level utility::flag_set("white_ug_mh");

  iprintlnbold("<dev string:x577>");
}