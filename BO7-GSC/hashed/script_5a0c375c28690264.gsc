/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5a0c375c28690264.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\common\ai\aitypes\shared\zombie\zombie_bloat.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\status_effects\effect_burn;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\gametypes\common;
#using scripts\mp\weapons;

#namespace namespace_923cf551235ca152;

function main() {
  level.var_52412a9ae42a2461 = [];
  level.var_75f754b72d745ac3 = throttle::throttle_initialize("lava_flow_scorched_zombie", 1);
  level utility::flag_wait("scriptables_ready");
  level thread function_6de4d18cab066c88();
  level thread function_3022f0df31030b59();

  if(!level callback::exists("teddtask_hornet_lava_kill", &function_2da8f69cf9c352fb)) {
    level callback::add("teddtask_hornet_lava_kill", &function_2da8f69cf9c352fb);
  }

  function_5b9daca1efeb2d74();
}

function function_3022f0df31030b59() {
  level endon(#"game_ended");
  level utility::flag_wait("zm_init_done");
  var_5836c90831602233 = utility::getStructArray("border_lv", "targetname");

  foreach(var_d49bdc4a13e41add in var_5836c90831602233) {
    var_d49bdc4a13e41add.trigger = getEnt(var_d49bdc4a13e41add.target, #targetname);
    var_d49bdc4a13e41add thread function_5ebea98343759f73();
    level.var_52412a9ae42a2461[level.var_52412a9ae42a2461.size] = var_d49bdc4a13e41add.trigger;
    level utility::callsharedfunc(#"equipment", #"hash_72c7c53eb92e361f", var_d49bdc4a13e41add.trigger);
  }
}

function function_6de4d18cab066c88() {
  level endon(#"game_ended");
  level utility::flag_wait("zm_init_done");
  var_d9662461fbddd8e6 = utility::getStructArray("lf_parent", "targetname");

  foreach(idx, var_b4c1c1d2a952db62 in var_d9662461fbddd8e6) {
    var_b4c1c1d2a952db62 thread function_16683bc85226a92b(idx);
  }

  activateworldevent("we_vfx_hornet_lava_flow_dist_third");
  activateworldevent("we_vfx_hornet_cooled_lava_smk_third");
  level scriptable::scriptable_adddamagedcallback(&function_9832167762d2d817);
}

function function_16683bc85226a92b(var_20ed161fab8a68d1) {
  self.sbl = utility::function_30dbabe3200518b("scriptable_zm_sat_hornet_lava_flow" + "_" + self.script_noteworthy, #script_noteworthy);

  if(self.sbl) {
    self.sbl.var_c0c940b175bdf3ca = self;
  }

  self.collision = getEnt("col_" + self.script_noteworthy, #targetname);
  self.var_ac26e8b658d7debe = self.collision.origin;
  self.var_fc93913fa52ef7f1 = self.collision.origin - (0, 0, 16);
  self.trigger = getEnt(self.target, #targetname);
  thread function_5ebea98343759f73();
  level.var_52412a9ae42a2461[level.var_52412a9ae42a2461.size] = self.trigger;
  self.collision setCanDamage(1);
  self.collision.health = 999999999;
  self.var_b74c9f724c45a618 = [];
  self.world_event = "we_lgt_lava_" + self.script_noteworthy;
  self.var_720d76073251b89a = undefined;
  self.var_20ed161fab8a68d1 = var_20ed161fab8a68d1;
  function_4dc6f22761d067b0(0);
  wait 1;
  thread function_12cbd14aca639d83();
}

function function_12cbd14aca639d83() {
  level endon(#"game_ended");
  level endon(#"hash_aa3ae7713773ce31");
  level utility::flag_wait("map_features_can_be_reloaded");
  value = level zm_quest::function_73720cdf21c3cfd7(#"hash_5d06d71de9a9208e", #"hash_1c67b9218fe90863") ?? 0;
  var_63e81e55354f810a = utility::function_e98a690ce7443031(value, self.var_20ed161fab8a68d1) ?? 0;

  if(var_63e81e55354f810a) {
    wait randomfloatrange(600, 900);
  }

  while(true) {
    if(level utility::flag("lava_flow_changes_paused")) {
      level utility::flag_waitopen("lava_flow_changes_paused");
    }

    function_e30956766769423();
    wait randomfloatrange(480, 720);

    if(level utility::flag("lava_flow_changes_paused")) {
      level utility::flag_waitopen("lava_flow_changes_paused");
    }

    function_4dc6f22761d067b0(1, 3);
    utility::waittill_any_timeout(randomfloatrange(600, 600), "melt_override");
  }
}

function function_4dc6f22761d067b0(var_2f4f896bfa598df4 = 1, var_d7ff9afaf0ab6e8d = 0) {
  self notify(#"hash_e8c47b3f61951412");
  self endon(#"hash_e8c47b3f61951412");
  level endon(#"game_ended");

  if(self.var_720d76073251b89a) {
    return;
  }

  if(!(isDefined(self.collision) && isDefined(self.sbl))) {
    return;
  }

  level notify("lava_flow_started_cooling_" + self.script_noteworthy);
  self.sbl utility::function_7c10ea82c1e305b8("lava_state", "cooling");
  move_time = var_d7ff9afaf0ab6e8d > 0 ? var_d7ff9afaf0ab6e8d : 0.1;
  self.collision moveTo(self.var_ac26e8b658d7debe - (0, 0, 5), move_time);
  var_b0c3bafd9a00554a = getentitylessscriptablearray("lava_flow_sound_" + self.script_noteworthy, #script_noteworthy);

  foreach(var_71bec4fecd5de679 in var_b0c3bafd9a00554a) {
    var_71bec4fecd5de679 setscriptablepartstate("sound", "cooling");
  }

  var_61c9ced8b32d48c1 = getentitylessscriptablearray("lava_rocks_" + self.script_noteworthy, #script_noteworthy);

  foreach(var_c350104a8aeb43c4 in var_61c9ced8b32d48c1) {
    var_c350104a8aeb43c4 setscriptablepartstate("lava_state", "cooling");
  }

  wait var_d7ff9afaf0ab6e8d;

  if(self.sbl) {
    self.sbl utility::function_7c10ea82c1e305b8("collision", "on");
  }

  self.var_720d76073251b89a = 1;
  level utility::callsharedfunc(#"equipment", #"hash_b423513c70018ac2", self.trigger);

  foreach(zombie in getaiarray("team_two_hundred")) {
    if(zombie.var_d682d30b84057103) {
      zombie namespace_27d28dc1345f6289::function_2cd238f58ce9245b(5);
    }
  }

  level notify("lava_flow_cooled_" + self.script_noteworthy, self.var_720d76073251b89a);

  if(var_2f4f896bfa598df4) {
    value = level zm_quest::function_73720cdf21c3cfd7(#"hash_5d06d71de9a9208e", #"hash_1c67b9218fe90863") ?? 0;
    value = utility::function_5362640c80ccf9c5(value, self.var_20ed161fab8a68d1);
    level zm_quest::function_4eefe6de31f5ddab(#"hash_5d06d71de9a9208e", #"hash_1c67b9218fe90863", value);
  }
}

function function_e30956766769423(var_d7ff9afaf0ab6e8d = 0) {
  self notify(#"hash_71ee8d6ad259c759");
  self endon(#"hash_71ee8d6ad259c759");

  if(!self.var_720d76073251b89a) {
    return;
  }

  if(!(isDefined(self.collision) && isDefined(self.sbl))) {
    return;
  }

  level notify("lava_flow_started_melting_" + self.script_noteworthy);
  self.sbl utility::function_7c10ea82c1e305b8("lava_state", "melting");
  wait 0.5;

  if(self.sbl) {
    self.sbl utility::function_7c10ea82c1e305b8("collision", "off");
  }

  move_time = var_d7ff9afaf0ab6e8d > 0 ? var_d7ff9afaf0ab6e8d : 1;
  self.collision moveTo(self.var_fc93913fa52ef7f1, move_time);
  var_b0c3bafd9a00554a = getentitylessscriptablearray("lava_flow_sound_" + self.script_noteworthy, #script_noteworthy);

  foreach(var_71bec4fecd5de679 in var_b0c3bafd9a00554a) {
    var_71bec4fecd5de679 setscriptablepartstate("sound", "melting");
  }

  var_61c9ced8b32d48c1 = getentitylessscriptablearray("lava_rocks_" + self.script_noteworthy, #script_noteworthy);

  foreach(var_c350104a8aeb43c4 in var_61c9ced8b32d48c1) {
    var_c350104a8aeb43c4 setscriptablepartstate("lava_state", "melting");
  }

  wait var_d7ff9afaf0ab6e8d;
  self.var_720d76073251b89a = 0;
  level utility::callsharedfunc(#"equipment", #"hash_72c7c53eb92e361f", self.trigger);
  level notify("lava_flow_cooled_" + self.script_noteworthy, self.var_720d76073251b89a);
  value = level zm_quest::function_73720cdf21c3cfd7(#"hash_5d06d71de9a9208e", #"hash_1c67b9218fe90863") ?? 0;
  value = utility::function_911d2d3c6d773726(value, self.var_20ed161fab8a68d1);
  level zm_quest::function_4eefe6de31f5ddab(#"hash_5d06d71de9a9208e", #"hash_1c67b9218fe90863", value);
}

function function_5ebea98343759f73() {
  level endon(#"game_ended");
  level endon(#"hash_aa3ae7713773ce31");

  while(true) {
    self.trigger waittill(#"trigger", ent);

    if(self.var_720d76073251b89a) {
      waitframe();
      continue;
    }

    if(!ent.var_d682d30b84057103) {
      ent.var_d682d30b84057103 = 1;

      if(isPlayer(ent) && !player::isinlaststand()) {
        ent thread function_76024fb2f82f0bfc(self);
        continue;
      }

      ent thread function_dbd4e7781bf77c(self);
    }
  }
}

function function_dbd4e7781bf77c(var_5e7786ef4c179a5a) {
  self notify(#"hash_4917215eb3de3f39");
  self endon(#"hash_4917215eb3de3f39");
  level endon(#"game_ended");
  self endon(#"death");

  if(!isDefined(self)) {
    return;
  } else if(self.var_66f3cbed3259b86f) {
    return;
  } else if(!isDefined(self._blackboard)) {
    self.var_d682d30b84057103 = 0;
    return;
  }

  var_ec087502f3f30c3c = self.classname == "actor_sat_dawg" ? 1 : 0;

  if(!var_ec087502f3f30c3c) {
    function_6d0199df77d32abb(1);
    thread function_ecd280dbe19d9301();
  }

  dmg = function_bab5c6e5560fe328();
  var_a5f3b900d7c941e2 = randomfloatrange(0.5, 1);
  dmg *= var_a5f3b900d7c941e2;

  while(isalive(self) && self istouching(var_5e7786ef4c179a5a.trigger) && !var_5e7786ef4c179a5a.var_720d76073251b89a) {
    if(var_ec087502f3f30c3c) {
      if(self.crate.physicsactivated) {
        wait 0.75;
        continue;
      }
    }

    var_3ba154bfaf79a2f0 = !self.var_75afeb7d6a870ec0;

    if(!var_3ba154bfaf79a2f0) {
      wait 0.75;
      continue;
    }

    if(dmg > 0) {
      thread effect_burn::burn(0.75, dmg, 0.75, var_5e7786ef4c179a5a.trigger, "lf_val_string", undefined, undefined, undefined, 1);
    }

    wait 0.75;
  }

  if(!var_ec087502f3f30c3c) {
    function_6d0199df77d32abb(0);
  }

  self.var_d682d30b84057103 = 0;
}

function function_76024fb2f82f0bfc(var_5e7786ef4c179a5a) {
  self notify(#"hash_5d1d1a998acd95d6");
  self endon(#"hash_5d1d1a998acd95d6");
  level endon(#"game_ended");
  self endon(#"disconnect");
  function_aca0b303154a4d67(1);
  function_e4fdf8fdb769a73e(1);
  function_630b92e6c45437f0();
  utility::function_7c10ea82c1e305b8("burning", "active");
  dmg = function_bab5c6e5560fe328();
  function_55ce28419f71845b();

  while(self istouching(var_5e7786ef4c179a5a.trigger) && !var_5e7786ef4c179a5a.var_720d76073251b89a && !player::isinlaststand() && isalive(self)) {
    thread effect_burn::burn(0.75, dmg, 0.75, self, "lf_val_string");
    wait 0.75;
  }

  function_aca0b303154a4d67(0);
  function_e4fdf8fdb769a73e(0);
  utility::function_7c10ea82c1e305b8("burning", "neutral");
  self.var_d682d30b84057103 = 0;
}

function function_aca0b303154a4d67(state) {
  if(state) {
    weapons::function_4512b7715789e4cf("lf_val_string", 0.4);
    common::function_1f09590404e452e4("lf_val_string", 0.4);
    weapons::updatemovespeedscale();
    return;
  }

  weapons::function_986fc44dada307f4("lf_val_string");

  if(common::function_8ff835bf23198a0("lf_val_string")) {
    common::function_d85a92c557ea5a52("lf_val_string");
  }

  weapons::updatemovespeedscale();
}

function function_630b92e6c45437f0() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_phd_flopper", #"phdflopper_safe_slide")) {
    wait 0.5;
  }

  if(self issprintsliding()) {
    self function_64f1800c957cf63c();
  }
}

function function_e4fdf8fdb769a73e(state) {
  if(state) {
    val::set("lf_val_string", "allow_jump", 0);
    val::set("lf_val_string", "sprint", 0);
    val::set("lf_val_string", "supersprint", 0);
    val::set("lf_val_string", "killstreaks", 0);

    if(self isstanceallowed("stand")) {
      self setstance("stand");
      val::set("lf_val_string", "prone", 0);
      val::set("lf_val_string", "crouch", 0);
    }

    return;
  }

  val::reset_all("lf_val_string");
}

function function_6d0199df77d32abb(state) {
  self.var_a13bed1ac47e1b2c = state;
  self.no_powerups = state;
  self.forceannihilate = state;
}

function function_bab5c6e5560fe328() {
  if(isPlayer(self)) {
    if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_phd_flopper", #"phdflopper_safe_slide")) {
      if(self issprintsliding()) {
        dmg = 0;
      } else {
        dmg = 50;
      }
    } else {
      dmg = 50;
    }
  } else if(isai(self)) {
    var_cb81b182bdecb413 = isDefined(self._blackboard.var_e9288b4c21f355a9) ? zombie_utils::function_4bf8f8029470b1a() : zm_round_logic::function_c00961f92fc28240();
    var_36283cf7fdfe8b61 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", var_cb81b182bdecb413);

    if(isDefined(self.aicategory)) {
      switch (self.aicategory) {
        case #"hash_84fcf5e68d7230b2":
        default:
          dmg = var_36283cf7fdfe8b61 * 0.02;
          break;
        case #"hash_8c089e813083e510":
          dmg = var_36283cf7fdfe8b61 * 0.14;
          break;
        case #"hash_7b0e2f2ed84f34":
        case #"hash_4e47eb6c32f5b165":
          dmg = var_36283cf7fdfe8b61 * 0.14;
          break;
      }
    } else if(self.classname == "actor_sat_dawg") {
      dmg = self.maxhealth * 0.15;
    } else {
      dmg = 50;
    }

    if(self.subclass == "zombie_base_armored_agni") {
      dmg = 0;
    }

    if(self.subclass == "zombie_hellhound") {
      dmg = 0;
    }
  } else {
    dmg = 50;
  }

  return dmg;
}

function function_eaa9604ef6ee382() {
  level endon(#"game_ended");
  level endon(#"hash_aa3ae7713773ce31");

  while(true) {
    self.collision waittill(#"damage", idamage, eattacker, vdir, vpoint, smeansofdeath, smodelname, stagname, spartname, idflags, objweapon, origin, angles, normal, einflictor, eventid);
    self.collision.health = 999999999;

    if(!self.var_720d76073251b89a) {
      waitframe();
      continue;
    }

    if(function_de45bcf3d2a03ac2(objweapon, eattacker, smeansofdeath, idamage) && !function_f9aa48ce110f92c2(vpoint, self) && self.var_b74c9f724c45a618.size < 3) {
      level thread function_da0a4d751b519792(vpoint, self);
    }
  }
}

function function_9832167762d2d817(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(!(instance.type == "zm_sat_hornet_lava_flow" + "_secondbailey" || instance.type == "zm_sat_hornet_lava_flow" + "_westbailey")) {
    return;
  }

  if(!instance.var_c0c940b175bdf3ca.var_720d76073251b89a) {
    return;
  }

  if(function_de45bcf3d2a03ac2(objweapon, eattacker, smeansofdeath, idamage) && !function_f9aa48ce110f92c2(vpoint, instance.var_c0c940b175bdf3ca) && instance.var_c0c940b175bdf3ca.var_b74c9f724c45a618.size < 3 && ispointinvolume(vpoint + (0, 0, -2), instance.var_c0c940b175bdf3ca.trigger)) {
    level thread function_da0a4d751b519792(vpoint, instance.var_c0c940b175bdf3ca);
  }
}

function private function_de45bcf3d2a03ac2(objweapon, eattacker, smeansofdeath, idamage) {
  if(!isPlayer(eattacker)) {
    return false;
  }

  if(idamage < 10) {
    return false;
  }

  if(objweapon.inventorytype != "offhand" || issubstr(objweapon.basename, "sat_sl_crossbow_explosive_bolt")) {
    return false;
  }

  foreach(damage_type in ["MOD_EXPLOSIVE", "MOD_GRENADE", "MOD_IMPACT", "MOD_GRENADE_SPLASH", "MOD_PROJECTILE_SPLASH"]) {
    if(damage_type == smeansofdeath) {
      return true;
    }
  }

  return false;
}

function private function_f9aa48ce110f92c2(spawn_loc, parent_struct) {
  foreach(Plume in parent_struct.var_b74c9f724c45a618) {
    if(distance2dsquared(spawn_loc, Plume.origin) < 10000) {
      return true;
    }
  }

  return false;
}

function private function_d79ba5fa0ed599a(parent_struct, var_944a2fa2b3f43658 = 5) {
  self endon(#"death");
  wait var_944a2fa2b3f43658;

  if(self && self isscriptableinstance()) {
    if(parent_struct && isarray(parent_struct.var_b74c9f724c45a618) && arraycontains(parent_struct.var_b74c9f724c45a618, self)) {
      parent_struct.var_b74c9f724c45a618 = arrayremove(parent_struct.var_b74c9f724c45a618, self);
    }

    self freescriptable();
  }
}

function function_da0a4d751b519792(spawn_loc, parent_struct, var_f415f5c14034634 = 3.5, var_944a2fa2b3f43658 = 5) {
  level endon(#"game_ended");
  var_402653d154a75a2 = randomfloatrange(0, 360);
  Plume = spawnscriptable(%"hash_4da4b07d4870689a", spawn_loc, (0, var_402653d154a75a2, 0));

  if(isDefined(Plume)) {
    parent_struct.var_b74c9f724c45a618[parent_struct.var_b74c9f724c45a618.size] = Plume;
  }

  level notify(#"hash_5d12c982d0942ee5", spawn_loc);
  trig = spawn("trigger_radius", spawn_loc, 0, 32, 110);
  trig thread function_657afe79e13d5649();

  drawtrigger(trig, (1, 1, 1), 0, 100);

  waitframe();
  earthquake(0.61, var_f415f5c14034634, spawn_loc, 100);
  playrumbleonposition("heavy_2s", spawn_loc);
  Plume thread function_d79ba5fa0ed599a(parent_struct, var_944a2fa2b3f43658);
  wait var_f415f5c14034634;

  if(parent_struct.var_b74c9f724c45a618.size == 3) {
    parent_struct thread function_e30956766769423();
    parent_struct notify(#"melt_override");
  }

  if(isDefined(trig)) {
    trig delete();
  }
}

function function_657afe79e13d5649() {
  level endon(#"game_ended");
  self endon(#"death");

  while(isDefined(self)) {
    self waittill(#"trigger", ent);

    if(!ent.var_4ea953820e2f3a0) {
      ent.var_4ea953820e2f3a0 = 1;

      if(isPlayer(ent)) {
        ent thread function_4eb5569124d402b0(self);
        continue;
      }

      ent thread function_e83f2f7334385c14(self);
    }
  }
}

function function_e83f2f7334385c14(trigger) {
  level endon(#"game_ended");

  if(self.classname == "actor_sat_dawg") {
    return;
  }

  if(self.subclass == "zombie_base_armored_agni") {
    return;
  }

  function_6d0199df77d32abb(1);

  if(self.aicategory == "normal") {
    if(utility::percent_chance(50)) {
      namespace_b76ff2659823e89d::function_6903092d09bd9aa8();
    } else if(utility::percent_chance(50)) {
      namespace_b76ff2659823e89d::function_23662fef6059e456();
    } else {
      namespace_b76ff2659823e89d::function_5ffc67d5fab935e3();
    }

    if(self.magic_bullet_shield) {
      ai::stop_magic_bullet_shield();
    }

    self kill(self.origin, trigger, trigger, "MOD_UNKNOWN", level.weaponnone);
    corpse = self getcorpseentity();

    if(isDefined(corpse)) {
      var_175e0109a63f0a9b = vectorNormalize(self.origin + (randomfloatrange(-7, 7), randomfloatrange(-7, 7), 20) - self.origin);
      var_175e0109a63f0a9b *= randomfloatrange(5000, 7500);
      corpse startragdollfromimpact("torso_lower", var_175e0109a63f0a9b);
    }

    return;
  }

  dmg = function_bab5c6e5560fe328();

  while(isDefined(trigger) && isalive(self) && self istouching(trigger)) {
    thread effect_burn::burn(0.75, dmg, 0.75, trigger, "lf_val_string");
    wait 0.75;
  }

  function_6d0199df77d32abb(0);
  self.var_4ea953820e2f3a0 = 0;
}

function function_4eb5569124d402b0(trigger) {
  self endon(#"death_or_disconnect");
  dmg = function_bab5c6e5560fe328();
  thread effect_burn::burn(0.75, dmg, 0.75, self, "lf_val_string");
  var_a9b336bcf106c482 = utility::function_8ae0ea62537eafc5(self.origin, 50);
  var_a9b336bcf106c482 += (0, 0, 100);
  v_launch = var_a9b336bcf106c482 - self.origin;
  self knockback(v_launch, 400, 1);

  while(isDefined(trigger) && isalive(self) && self istouching(trigger)) {
    wait 0.1;
  }

  self.var_4ea953820e2f3a0 = 0;
}

function function_7f25ee6d0d34b270(params) {
  if(getdvarint(@ "hash_f5108c84be4f65ef", 0)) {
    return;
  }

  if(self.subclass != "zombie_base_armored_agni") {
    return;
  }

  level.var_4aec4c41dc99474c--;
}

function function_ecd280dbe19d9301() {
  level endon(#"game_ended");
  level endon(#"hash_f96017be0610902d");
  self endon(#"death");

  if(self.subclass != "zombie_base" || namespace_b76ff2659823e89d::is_crawling()) {
    return;
  }

  if(self.var_e4d72e3eca56adc8 || self.var_3ed8e4239fc22029) {
    return;
  }

  if(level.var_4aec4c41dc99474c >= 10) {
    return;
  }

  time_elapsed = self.var_a754da6dc6b5d7f0 ?? 0;
  var_3687116659add96b = 0;

  while(self.var_d682d30b84057103 && isalive(self)) {
    if(time_elapsed >= 17) {
      var_3687116659add96b = 1;
      break;
    }

    wait 0.1;
    time_elapsed += 0.1;
    self.var_a754da6dc6b5d7f0 = time_elapsed;
  }

  if(!var_3687116659add96b) {
    return;
  }

  throttle::throttle_wait_in_queue(level.var_75f754b72d745ac3, self);

  if(!isalive(self)) {
    return;
  }

  var_7acbf868c753ff75 = !self.var_75afeb7d6a870ec0;

  if(!var_7acbf868c753ff75) {
    return;
  }

  thread function_83ea6c91d2e15321();
}

function function_83ea6c91d2e15321() {
  old_origin = self.origin;
  var_bc17867937da92dc = self.angles;
  var_57716d4bf2caf734 = self.health / self.maxhealth;
  var_acb8c58d001d908e = getdvarint(@ "hash_f5108c84be4f65ef", 0) ? "zombie_base_armored_light" : "zombie_base_armored_agni";
  var_a64ec9034eeccaeb = agent_manager::spawn_agent(var_acb8c58d001d908e, old_origin, var_bc17867937da92dc, "team_two_hundred");

  if(level.var_65cedb384457695e && var_a64ec9034eeccaeb && isalive(var_a64ec9034eeccaeb)) {
    var_1c3d219b34d9181b = level.var_65cedb384457695e.bundle.var_618de9e73de3a48d;
    round_number = zm_round_logic::function_c00961f92fc28240();
    round_number = maxint(round_number, var_1c3d219b34d9181b);
    var_a64ec9034eeccaeb zombie_utils::function_b9f07a39b299f9d6(round_number, 1);
  }

  if(!var_a64ec9034eeccaeb) {
    return;
  }

  var_a64ec9034eeccaeb playSound("evt_lava_zmb_burned");

  if(!isDefined(level.var_4aec4c41dc99474c)) {
    level.var_4aec4c41dc99474c = 0;
  }

  level.var_4aec4c41dc99474c++;

  if(level.var_4aec4c41dc99474c >= 10) {
    level notify(#"hash_f96017be0610902d");
  }

  var_a64ec9034eeccaeb.var_e4d72e3eca56adc8 = 1;
  var_a64ec9034eeccaeb callback::add("on_zombie_ai_killed", &function_7f25ee6d0d34b270);
  level.var_a009ab14ee0d3223.var_939db9ccafac43a7[level.var_a009ab14ee0d3223.var_939db9ccafac43a7.size] = var_a64ec9034eeccaeb;

  if(self._blackboard.var_ea5eb773cb969ee1) {
    var_a64ec9034eeccaeb zombie_utils::function_f2e381737e46096(self._blackboard.var_1b77d9c7d397d112, 30, 1);
  }

  self.nocorpse = 1;

  if(self.magic_bullet_shield || val::get("damageshield")) {
    ai::stop_magic_bullet_shield();
  }

  self kill();

  debugstar(old_origin, (1, 0, 1), 9000);

  waitframe();

  if(isalive(var_a64ec9034eeccaeb)) {
    var_a64ec9034eeccaeb.health = int(ceil(var_a64ec9034eeccaeb.maxhealth * var_57716d4bf2caf734));
  }
}

function function_ae01ddf439656284() {
  level notify(#"hash_aa3ae7713773ce31");
}

function function_e368f5ca62c8b12c() {
  var_d9662461fbddd8e6 = utility::getStructArray("lf_parent", "targetname");

  foreach(var_b4c1c1d2a952db62 in var_d9662461fbddd8e6) {
    var_b4c1c1d2a952db62 thread function_12cbd14aca639d83();
    var_b4c1c1d2a952db62 thread function_5ebea98343759f73();
  }

  var_5836c90831602233 = utility::getStructArray("border_lv", "targetname");

  foreach(var_d49bdc4a13e41add in var_5836c90831602233) {
    var_d49bdc4a13e41add.trigger = getEnt(var_d49bdc4a13e41add.target, #targetname);
    var_d49bdc4a13e41add thread function_5ebea98343759f73();
  }
}

function function_697b336296162337(var_2712f83ce875a694, var_566a7ceaabdc0f16, var_fc600ec86ea290c0 = 10) {
  dir = vectorNormalize(var_566a7ceaabdc0f16 - var_2712f83ce875a694);
  increment = distance(var_2712f83ce875a694, var_566a7ceaabdc0f16) / var_fc600ec86ea290c0;
  var_86fe03bfab41d543 = (0, 0, -18);

  for(i = 0; i <= var_fc600ec86ea290c0; i++) {
    current_point = var_2712f83ce875a694 + dir * increment * i;
    var_4d7d4fdebb3384d2 = getclosestpointonnavmesh(current_point);

    if(!var_4d7d4fdebb3384d2) {
      continue;
    }

    var_5ae3f3c491a78ed8 = 0;

    foreach(var_5aefb2099cdb9cc5 in level.var_52412a9ae42a2461) {
      if(ispointinvolume(var_4d7d4fdebb3384d2 + var_86fe03bfab41d543, var_5aefb2099cdb9cc5)) {
        var_5ae3f3c491a78ed8 = 1;
        break;
      }
    }

    if(!var_5ae3f3c491a78ed8) {
      return var_4d7d4fdebb3384d2;
    }
  }

  return var_566a7ceaabdc0f16;
}

function private function_55ce28419f71845b() {
  if(utility::ent_flag("hornet_first_lava_damage")) {
    return;
  }

  utility::ent_flag_set("hornet_first_lava_damage");
  var_db75d3de862ce072 = zm_vo::function_8c1a12974bd11f01(#"hornet_first_lava_damage");

  if(!var_db75d3de862ce072) {
    utility::ent_flag_clear("hornet_first_lava_damage");
  }
}

function private function_2da8f69cf9c352fb(params) {
  var_d9662461fbddd8e6 = utility::getStructArray("lf_parent", "targetname");

  foreach(var_b4c1c1d2a952db62 in var_d9662461fbddd8e6) {
    var_b4c1c1d2a952db62 thread function_e30956766769423();
    var_b4c1c1d2a952db62 notify(#"melt_override");
  }
}

function function_1131b0421d97e24b(time) {
  level endon(#"game_ended");
  level utility::flag_set("lava_flow_changes_paused");
  var_d9662461fbddd8e6 = utility::getStructArray("lf_parent", "targetname");

  foreach(var_b4c1c1d2a952db62 in var_d9662461fbddd8e6) {
    var_b4c1c1d2a952db62 thread function_e30956766769423();
  }

  wait time;
  level utility::flag_clear("lava_flow_changes_paused");
}

function function_5b9daca1efeb2d74() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_cd4e263c1f3018ae("<dev string:x3b>", "<dev string:x50>", &function_bafd8769d6d5d65b, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x61>", "<dev string:x76>", &function_31a03153d30b528c, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x87>", "<dev string:x97>", &function_33a1a525910ef508, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x9f>", "<dev string:xb0>", &function_574c3e7e31b876e8, 1);
  devgui::function_77df7fe7dd273e10();
}

function function_bafd8769d6d5d65b(params) {
  var_d9662461fbddd8e6 = utility::getStructArray("<dev string:xb9>", "<dev string:xc3>");

  foreach(var_b4c1c1d2a952db62 in var_d9662461fbddd8e6) {
    var_b4c1c1d2a952db62 thread function_4dc6f22761d067b0(1, 3);
  }
}

function function_31a03153d30b528c(params) {
  var_d9662461fbddd8e6 = utility::getStructArray("<dev string:xb9>", "<dev string:xc3>");

  foreach(var_b4c1c1d2a952db62 in var_d9662461fbddd8e6) {
    var_b4c1c1d2a952db62 thread function_e30956766769423();
  }
}

function function_33a1a525910ef508(params) {
  function_ae01ddf439656284();
}

function function_574c3e7e31b876e8(params) {
  function_e368f5ca62c8b12c();
}

# /