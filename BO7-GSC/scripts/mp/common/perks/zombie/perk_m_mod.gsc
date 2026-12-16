/*********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\perks\zombie\perk_m_mod.gsc
*********************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\agents\agent_utils.gsc;
#using scripts\mp\currency.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_762e73cd6088bff;
#using scripts\anim\utility;
#using scripts\common\callbacks;
#using scripts\common\metabone;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;

#namespace namespace_d3eea05efd01cb21;

function private autoexec __init__system__() {
  system::register("specialty_m_mod", undefined, &__init__, undefined);
}

function autoexec preinit() {
  level callback::add(#"register_perk", &function_3530ceeaeabd3af5);
}

function __init__() {
  level thread function_4d9f8718e4807b0();
}

function function_3530ceeaeabd3af5(params) {
  bundle = level.perkbundles["specialty_m_mod"];

  if(!bundle) {
    return;
  }

  if(isfunction(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_m_mod", &function_a83a14617a6b9969, &function_40be123087ac0173);
  }
}

function function_4d9f8718e4807b0() {
  if(!level.var_c86b662f976464a8) {
    return;
  }

  level endon(#"game_ended");
  level utility::flag_init("specialty_m_mod" + "init_complete");
  level utility::flag_wait_all("StartGameTypeCallbackFinished", "zombie_perks_init_complete");
  str_currency = currency::function_445f3db498a93435("specialty_m_mod");
  var_fcb7626c79b3c98f = currency::get_perk_machine_cost("specialty_m_mod");
  level._effect["m_mod_hit_zombie"] = loadfxasset("vfx_t10_gameplay_zm_perk_machine_melee_macchiato_gloves_hit_zombies");
  level._effect["zombie_blood"] = loadfxasset("vfx_t10_gameplay_zm_punching_blood");
  level._effect["player_camera_blood"] = loadfxasset("vfx_t10_gameplay_zm_punching_blood_camera");
  level._effect["player_punch_camera"] = loadfxasset("vfx_t10_gameplay_zm_punching_camera");
  level._effect["player_punch_nothing_camera"] = loadfxasset("vfx_t10_gameplay_zm_punching_variant_camera");
  var_7c0c0569bf2695fb = var_fcb7626c79b3c98f ?? 2000;
  level thread zombie_perks::function_a01321e09bcca843("specialty_m_mod", str_currency, var_7c0c0569bf2695fb, &function_a83a14617a6b9969, &function_40be123087ac0173, 1);
  zombie_utils::function_dfae6a5bd222c586(&function_17fdfda41f9aa95a);
  agent_utils::function_168d65b5587f8d40(&function_17fdfda41f9aa95a);
  scriptable::scriptable_addnotifycallback("m_mod_punch", &function_b4d54ecd0903cbe2);
  scriptable::scriptable_addnotifycallback("m_mod_punch_stop", &function_302051863d7df500);
  level utility::flag_set("specialty_m_mod" + "init_complete");
}

function function_a83a14617a6b9969() {
  utility::ent_flag_set("perk_m_mod_active");
  var_8c7b361d8e9ff6ba = 3;
  var_fbbb1259b16d80fc = 1.5;
  var_913e73538232df23 = 2;

  if(isDefined(var_8c7b361d8e9ff6ba)) {
    self.var_614432bb9af09520 = var_8c7b361d8e9ff6ba;
  }

  if(isDefined(var_fbbb1259b16d80fc)) {
    self.var_fbbb1259b16d80fc = var_fbbb1259b16d80fc;
  }

  if(isDefined(var_913e73538232df23)) {
    self.var_913e73538232df23 = var_913e73538232df23;
  }

  if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_m_mod", #"m_mod_panic_knife")) {
    if(!self hasperk("specialty_melee_without_swap")) {
      perk::giveperk("specialty_melee_without_swap");
    }
  }

  thread function_6038798636879789();
}

function function_40be123087ac0173(var_d93428f5ff5cb05d, str_perk, str_result, var_e97a4f4962bc3f25) {
  utility::ent_flag_clear("perk_m_mod_active");
  utility::ent_flag_clear("allow_play_punch_animations");
  self notify(#"hash_ddf4bf460bac1449");
  val::reset_all("specialty_m_mod");
  val::reset_all("specialty_m_mod_allow_fire");
  val::reset("specialty_m_mod", "melee");
  self.var_19b256d8ee3263aa = 0;
  self.var_23c08b8d00196b63 = 0;
  self.var_614432bb9af09520 = undefined;
  self.var_fbbb1259b16d80fc = undefined;
  self.var_913e73538232df23 = undefined;

  if(self hasperk("specialty_melee_without_swap")) {
    perk::removeperk("specialty_melee_without_swap");
  }
}

function function_6755e68908f3fde7() {
  return utility::ent_flag("perk_m_mod_active");
}

function function_dc2626f05ee229f9(weapon) {
  return weapon.basename == "sat_ar_falcon_mp" && weapon hasattachmenthash(%"sat_bar_spear_ar_falcon") || weapon.basename == "sat_sm_serval_mp" && weapon hasattachmenthash(%"sat_bar_spike_sm_serval");
}

function private function_17fdfda41f9aa95a(params) {
  if(isDefined(params.eattacker) && params.eattacker function_6755e68908f3fde7() && params.smeansofdeath == "MOD_MELEE") {
    damage = params.idamage ?? 0;
    return damage;
  }

  return -1;
}

function private function_6038798636879789() {
  self notify(#"hash_12fe19b8f29c1f2c");
  self endon(#"hash_12fe19b8f29c1f2c");
  self endon(#"hash_ddf4bf460bac1449");
  self endon(#"disconnect");

  if(isbot(self)) {
    return;
  }

  val::reset_all("specialty_m_mod");
  self notifyonplayercommand("use_m_mod", "-melee_zoom");
  anim_index = 0;
  var_cb8683d2309fbd81 = ["cer_zm_vm_ges_melee_macchiato_punch_01", "cer_zm_vm_ges_melee_macchiato_punch_02", "cer_zm_vm_ges_melee_macchiato_punch_03", "cer_zm_vm_ges_melee_macchiato_punch_04", "cer_zm_vm_ges_melee_macchiato_punch_05"];

  if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_m_mod", #"m_mod_faster_melee") || self.var_17f492ff119958ff) {
    for(n = 0; n < var_cb8683d2309fbd81.size; n++) {
      var_cb8683d2309fbd81[n] += "_speedup";
    }
  }

  thread function_bc7265e0ec7ea928();

  if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_m_mod", #"m_mod_panic_knife")) {
    if(!self hasperk("specialty_melee_without_swap")) {
      perk::giveperk("specialty_melee_without_swap");
    }
  }

  weapon = self getcurrentweapon();

  while(true) {
    self waittill(#"use_m_mod");
    waitframe();

    if(level.var_eeb6ebe322e71cd1 || self.var_eeb6ebe322e71cd1 || player::isinlaststand(self) || self isonladder() || self isonascender() || self.var_d1c4c78b9fb7d153 || self.is_crafting || self isoffhandweaponreadytothrow() || self isthrowinggrenade() || player::isreviving() || self ismantling() || self isswitchingweapon() || self isdiving() || self ismeleeing() || vehicle::is_in_vehicle() || self.var_70b59a1dc2f563d2.pulledout || self isgestureplaying() && !self issprintsliding() || self isemoteactive() || self.var_368d507d011a22b2 || !val::function_47773ece45ebba10("melee", ["specialty_m_mod"]) || player::isplayerads() || self isinexecutionattack() || self getcurrentweapon() === self.var_cc1262e66dbb1c79) {
      continue;
    }

    if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_m_mod", #"m_mod_panic_knife")) {
      return;
    }

    if(utility::ent_flag("allow_play_punch_animations") && !self.var_19b256d8ee3263aa) {
      val::set("specialty_m_mod_allow_fire", "fire", 0);
      self.var_19b256d8ee3263aa = 1;
      self takeweapon(var_cb8683d2309fbd81[anim_index ? anim_index - 1 : var_cb8683d2309fbd81.size - 1]);
      var_dd195f5f672109b7 = var_cb8683d2309fbd81[anim_index];
      anim_index++;

      if(anim_index > var_cb8683d2309fbd81.size - 1) {
        anim_index = 0;
      }

      callback::callback("on_m_mod_punch");
      level thread function_89c9432244f6c10(self, self issprinting());
      thread utility::function_72b6372d2d8c997(var_dd195f5f672109b7, 1, 1);
      var_caaca764beec6965 = strtoksubstr(var_dd195f5f672109b7, "cer_zm_vm_ges_melee_macchiato_punch");
      var_588252e253a8f603 = "cer_zm_vm_ges_m_mod_melee" + var_caaca764beec6965[0];
      var_2098f7bb5e8c6f96 = self getgestureanimlength(var_588252e253a8f603);
      wait var_2098f7bb5e8c6f96;
      self.var_19b256d8ee3263aa = 0;
      self.var_23c08b8d00196b63 = 0;
      val::reset_all("specialty_m_mod_allow_fire");
    }
  }
}

function function_bc7265e0ec7ea928() {
  level endon(#"game_ended");
  self endon(#"hash_ddf4bf460bac1449", #"disconnect");
  utility::ent_flag_init("allow_play_punch_animations");

  while(true) {
    if(!isDefined(self)) {
      waitframe();
      continue;
    }

    if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_m_mod", #"m_mod_panic_knife")) {
      if(!self hasperk("specialty_melee_without_swap")) {
        perk::giveperk("specialty_melee_without_swap");
      }

      val::set("specialty_m_mod", "melee", 1);
      utility::ent_flag_clear("allow_play_punch_animations");
      self notifyonplayercommandremove("use_m_mod", "+attack");
      self notifyonplayercommandremove("use_m_mod", "+speed_throw");
      return;
    }

    current_weapon = self getcurrentweapon();

    if(current_weapon === self.var_cc1262e66dbb1c79 || player::isinlaststand(self) || self isswimming() || current_weapon.basename == "t10_la_mangler_cannon_mp" || issubstr(current_weapon.basename, "t10_la_p19_opalww") || issubstr(current_weapon.basename, "sat_ww_firefly") || issubstr(current_weapon.basename, "sat_ww_hornet") || function_dc2626f05ee229f9(current_weapon) || utility::callsharedfunc(#"mutant_injection", #"hash_c578992dd449ebb6")) {
      val::set("specialty_m_mod", "melee", 1);
      utility::ent_flag_clear("allow_play_punch_animations");
      self notifyonplayercommandremove("use_m_mod", "+attack");
      self notifyonplayercommandremove("use_m_mod", "+speed_throw");
    } else if(current_weapon == level.defaultfist) {
      val::set("specialty_m_mod", "melee", 0);
      utility::ent_flag_set("allow_play_punch_animations");
      self notifyonplayercommand("use_m_mod", "+attack");
      self notifyonplayercommand("use_m_mod", "+speed_throw");
    } else {
      val::set("specialty_m_mod", "melee", 0);
      utility::ent_flag_set("allow_play_punch_animations");
      self notifyonplayercommandremove("use_m_mod", "+attack");
      self notifyonplayercommandremove("use_m_mod", "+speed_throw");
    }

    wait 0.1;
  }
}

function function_b4d54ecd0903cbe2(eattacker, note, param, var_64ffacba090c91be) {
  eattacker endon(#"hash_b4015e5ae9dc42df");
  level endon(#"game_ended");
  eattacker.var_c7c3ede192cffd26 = spawn("trigger_radius", eattacker.entity gettagorigin("j_base_hand_le"), 0, 25, 25);
  eattacker.var_222999b2d33d331f = spawn("trigger_radius", eattacker.entity gettagorigin("j_base_hand_ri"), 0, 25, 25);
  level thread function_6032a063926d1841(eattacker);
}

function function_6032a063926d1841(eattacker) {
  level endon(#"game_ended");
  eattacker endon(#"hash_b4015e5ae9dc42df");

  while(true) {
    level waittill(#"m_mod_punch", var_b3c36a0d3c8029f, var_b3c37a0d3c804d2, var_b3c38a0d3c80705);

    if(!isDefined(var_b3c36a0d3c8029f)) {
      continue;
    }

    iprintlnbold(var_b3c36a0d3c8029f);

    if(var_b3c36a0d3c8029f == "left" || var_b3c36a0d3c8029f == "right") {
      bone_name = var_b3c36a0d3c8029f == "left" ? "j_base_hand_le" : "j_base_hand_ri";
      trace_position = eattacker.entity gettagorigin(bone_name);
      level thread function_37adbcd36538ec37(eattacker, trace_position);
    }
  }
}

function function_89c9432244f6c10(eattacker, var_4320d5be338c5025) {
  level endon(#"game_ended");
  eattacker endon(#"death_or_disconnect");
  eattacker utility::waittill_any_timeout(2, "offhand_pullback");
  eattacker.var_23c08b8d00196b63 = 1;
  var_1cbb67ee01fc8fe4 = anglesToForward(eattacker getplayerangles()) * 10 + eattacker getEye();

  if(var_4320d5be338c5025) {
    var_4bb11d45f96aa15d = anglesToForward(eattacker getplayerangles()) * 60 + eattacker getEye();
  } else {
    var_4bb11d45f96aa15d = anglesToForward(eattacker getplayerangles()) * 20 + eattacker getEye();
  }

  level thread function_37adbcd36538ec37(eattacker, var_1cbb67ee01fc8fe4, var_4bb11d45f96aa15d);
}

function function_37adbcd36538ec37(eattacker, trace_position, var_4bb11d45f96aa15d) {
  level endon(#"game_ended");

  if(isPlayer(eattacker)) {
    eattacker endon(#"death_or_disconnect");
  }

  var_81b6b83a42342a15 = eattacker.var_eb77c92a37612604.var_81b6b83a42342a15 ?? level.perkbundles["specialty_m_mod"].punchradius ?? 30;
  var_6677f3ffeb648b5d = 0;

  if(!isDefined(var_4bb11d45f96aa15d)) {
    var_4bb11d45f96aa15d = trace_position;
  }

  if(isDefined(eattacker) && !isent(eattacker)) {
    trace = trace::sphere_trace_get_all_results(trace_position, var_4bb11d45f96aa15d, var_81b6b83a42342a15, eattacker.entity, undefined, undefined, 1);
  } else {
    trace = trace::sphere_trace_get_all_results(trace_position, var_4bb11d45f96aa15d, var_81b6b83a42342a15, eattacker, undefined, undefined, 1);
    var_1efd7938d10099c5 = getentarrayinradius("trigger_damage", #classname, trace_position, var_81b6b83a42342a15);

    foreach(trigger in var_1efd7938d10099c5) {
      trigger notify(#"damage", 50, eattacker, trace_position - eattacker.origin, trace_position, "MOD_MELEE");
      var_6677f3ffeb648b5d = 1;
    }
  }

  zombies = [];
  var_84308cbc0eb646f2 = [];
  var_fad35960c050269b = [];
  var_e4dd20fa757bcee4 = [];

  foreach(trace_result in trace) {
    if(isPlayer(trace_result["entity"]) && trace_result["entity"].team != eattacker.team) {
      var_84308cbc0eb646f2[var_84308cbc0eb646f2.size] = trace_result["entity"];
      var_6677f3ffeb648b5d = 1;
      continue;
    }

    if(isai(trace_result["entity"]) && isalive(trace_result["entity"]) && !isDefined(trace_result["entity"].var_bd22ba6c600a23a3)) {
      if(trace_result["entity"] val::get("damage")) {
        zombies[zombies.size] = trace_result["entity"];
        var_6677f3ffeb648b5d = 1;
      }

      continue;
    }

    if(isent(trace_result["entity"])) {
      var_fad35960c050269b[var_fad35960c050269b.size] = trace_result["entity"];
      var_6677f3ffeb648b5d = 1;
      continue;
    }

    if(isDefined(trace_result["scriptable"])) {
      var_e4dd20fa757bcee4[var_e4dd20fa757bcee4.size] = trace_result["scriptable"];
      var_6677f3ffeb648b5d = 1;
    }
  }

  if(isPlayer(eattacker) && isalive(eattacker) && !eattacker getcamerathirdperson()) {
    if(var_6677f3ffeb648b5d) {
      eattacker playRumbleOnEntity("damage_heavy");
      waitframe();

      if(isPlayer(eattacker) && isalive(eattacker)) {
        playfxontagforclients(level._effect["player_punch_camera"], eattacker, "j_head", eattacker);
      }
    } else {
      eattacker playRumbleOnEntity("damage_light");
      waitframe();

      if(isPlayer(eattacker) && isalive(eattacker)) {
        playfxontagforclients(level._effect["player_punch_nothing_camera"], eattacker, "j_head", eattacker);
      }
    }
  }

  waitframe();

  if(isPlayer(eattacker) && isalive(eattacker)) {
    eattacker radiusdamage(trace_position, var_81b6b83a42342a15, 100, 100, eattacker, "MOD_MELEE", "<explicitweaponnone>", 1);
  }

  foreach(player in var_84308cbc0eb646f2) {
    if(isalive(player)) {
      player dodamage(100, eattacker.origin, eattacker, eattacker, "MOD_MELEE", "<explicitweaponnone>");
    }
  }

  foreach(entity in var_fad35960c050269b) {
    if(isent(entity)) {
      if(entity vehicle::is_vehicle() && !entity vehicle::is_husk() && isPlayer(eattacker) && !entity.var_8839162ef17bfbc1) {
        if(entity vehicle_getspeed() < 1) {
          if(entity.occupants.size <= 0) {
            if(isDefined(entity.origin) && isDefined(trace_position)) {
              entity vehphys_impulse(vectornormalize2(entity.origin - trace_position), 30);
            }
          }
        }
      }

      entity dodamage(50, eattacker.origin, eattacker, eattacker, "MOD_MELEE", "<explicitweaponnone>");
    }
  }

  foreach(scriptable in var_e4dd20fa757bcee4) {
    if(isDefined(scriptable)) {
      scriptable scriptabledodamage(100, eattacker, eattacker, undefined, undefined, "MOD_MELEE", "<explicitweaponnone>");
    }
  }

  zombies = utility::array_removedead_or_dying(zombies);
  var_da9f3f27cd4e5ad6 = [];

  foreach(zombie in zombies) {
    if(zombie zombie_utils::function_bf1464d09f4e4b40() || zombie.team == eattacker.team) {
      continue;
    }

    var_da9f3f27cd4e5ad6[var_da9f3f27cd4e5ad6.size] = zombie;
  }

  zombies = var_da9f3f27cd4e5ad6;

  if(eattacker utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_m_mod", #"m_mod_overwhelming_force")) {
    var_81b6b83a42342a15 *= level.zombie_augments[#"m_mod_overwhelming_force"].var_be3537b487a3b954 ?? 15;
    var_9973c5963a2d8374 = 0;

    for(n = 0; n < 3; n++) {
      zombie = eattacker utility::function_4113d68e8e0a401f(zombies);

      if(isDefined(zombie)) {
        var_9973c5963a2d8374++;
      }

      if(var_9973c5963a2d8374 == 3) {
        eattacker playsoundonmovingent(#"hash_13e2d833079d2fbe");
      }

      level thread function_528fae578354c46a(zombie, eattacker, trace_position, var_81b6b83a42342a15);
      zombies = utility::array_removedead_or_dying(zombies);
    }
  } else {
    if(isent(eattacker)) {
      if(isPlayer(eattacker)) {
        var_d3cf98a0835cae29 = function_6c3cedaa21c9c8e0(zombies);
        zombies = utility::get_array_of_closest(eattacker.origin, zombies, undefined, undefined, 100);

        if(var_d3cf98a0835cae29.size > 0) {
          zombies = arraycombineunique(zombies, var_d3cf98a0835cae29);
        }

        var_f792509d72a84f58 = eattacker function_a6b07e59fe0d8016(zombies);
      } else {
        var_f792509d72a84f58 = eattacker utility::function_4113d68e8e0a401f(zombies);
      }
    } else {
      var_f792509d72a84f58 = eattacker.entity utility::function_4113d68e8e0a401f(zombies);
    }

    level thread function_528fae578354c46a(var_f792509d72a84f58, eattacker, trace_position, var_81b6b83a42342a15);
  }

  if(zombies.size != 0) {
    if(isPlayer(eattacker) && isalive(eattacker) && !eattacker getcamerathirdperson()) {
      waitframe();

      if(isPlayer(eattacker) && isalive(eattacker)) {
        playfxontagforclients(level._effect["player_camera_blood"], eattacker, "j_head", eattacker);
      }
    }
  }
}

function function_6c3cedaa21c9c8e0(zombies) {
  var_d3cf98a0835cae29 = [];

  foreach(zombie in zombies) {
    if(issubstr(zombie.subclass, "zombie_abom") || issubstr(zombie.subclass, "zombie_callisto")) {
      var_d3cf98a0835cae29[var_d3cf98a0835cae29.size] = zombie;
    }
  }

  return var_d3cf98a0835cae29;
}

function function_528fae578354c46a(zombie, eattacker, trace_position = undefined, var_81b6b83a42342a15) {
  if(isai(zombie) && isalive(zombie) && isDefined(zombie.subclass)) {
    if(isDefined(trace_position)) {
      playFX(level._effect["m_mod_hit_zombie"], trace_position);
    }

    if(!isDefined(eattacker.var_eb77c92a37612604.damage)) {
      var_a823de00778eea57 = level.perkbundles["specialty_m_mod"].maxdamageround ?? 30;
      current_round = undefined;

      if(zombie.type == "zombie") {
        current_round = zombie zombie_utils::function_4bf8f8029470b1a();
      } else {
        current_round = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(zombie.origin);
      }

      var_bf311a89c929edce = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", current_round);

      if(eattacker utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_m_mod", #"m_mod_pressure_points") && isDefined(level.zombie_augments[#"m_mod_pressure_points"].var_214cc1d3e160728c) && isPlayer(eattacker)) {
        var_3f03aa5d85b59f0b = level.zombie_augments[#"m_mod_pressure_points"].var_214cc1d3e160728c ?? 5;
        var_a823de00778eea57 += var_3f03aa5d85b59f0b;
      }

      var_6a02108301e17dc = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", int(var_a823de00778eea57)) ?? 1635;
      n_damage = current_round <= var_a823de00778eea57 ? int(var_bf311a89c929edce) : int(var_6a02108301e17dc);

      if(n_damage < 525) {
        n_damage = 525;
      }
    } else {
      n_damage = eattacker.var_eb77c92a37612604.damage;
    }

    var_f787c4352c571edd = zombie.aicategory;
    var_b224b23a0e5acc9d = zombie.subclass;
    zombie.var_df39243c50acee = 1;

    switch (zombie.subclass) {
      case #"hash_1380581f5144c465":
      case #"hash_44aaeb0edd152195":
      case #"hash_95ca02b3cab53ad5":
      case #"hash_c8364cded587d807":
        if(zombie.health > n_damage) {
          zombie dodamage(n_damage, trace_position, eattacker, eattacker, "MOD_MELEE", "<explicitweaponnone>", trace_position, undefined, 1073741824);
        } else {
          zombie thread impact_zombie(n_damage, eattacker.origin, eattacker, trace_position);
        }

        break;
      case #"hash_99a38be9e88b5244":
      case #"hash_f297af39454fdc7b":
        if(zombie.health > n_damage) {
          zombie dodamage(n_damage, trace_position, eattacker, eattacker, "MOD_MELEE", "<explicitweaponnone>", trace_position, undefined, 1073741824);
          zombie thread function_d7e2441210a5f41a();
        } else {
          zombie thread impact_zombie(n_damage, eattacker.origin, eattacker, trace_position);
        }

        break;
      case #"hash_495efa282c276f6a":
        zombie dodamage(n_damage, trace_position, eattacker, eattacker, "MOD_MELEE", "<explicitweaponnone>", trace_position, undefined, 1073741824);
        break;
      case #"hash_3d51cb1a1a5f356b":
      case #"hash_7ba1ac4906d2dfde":
        var_3cacca1f4c2fce02 = function_8157e5f47eb4f74b(zombie, trace_position, var_81b6b83a42342a15);
        function_d7400fc515dae67e(eattacker, zombie, var_3cacca1f4c2fce02);
        zombie dodamage(n_damage, trace_position, eattacker, eattacker, "MOD_MELEE", "<explicitweaponnone>", trace_position, undefined, 1073741824);
        break;
      case #"hash_2f5c52f1e6ef9284":
        if(!isDefined(zombie.var_f5b407724684cb72)) {
          zombie.var_f5b407724684cb72 = 0;
        }

        zombie.var_f5b407724684cb72++;

        if(zombie.var_f5b407724684cb72 == 1) {
          zombie dodamage(n_damage, trace_position, eattacker, eattacker, "MOD_MELEE", "<explicitweaponnone>", trace_position, undefined, 1073741824);
          zombie thread metabone::destroy_metabone("armored_head");
        } else if(zombie.var_f5b407724684cb72 >= 2 && zombie.health > n_damage) {
          zombie dodamage(n_damage, trace_position, eattacker, eattacker, "MOD_MELEE", "<explicitweaponnone>", trace_position, undefined, 1073741824);
          zombie thread metabone::destroy_metabone("armored_torso");
        } else {
          zombie thread impact_zombie(n_damage, eattacker.origin, eattacker, trace_position);
        }

        break;
      default:
        if(zombie.health > n_damage) {
          zombie dodamage(n_damage, trace_position, eattacker, eattacker, "MOD_MELEE");
        } else {
          zombie thread impact_zombie(n_damage, eattacker.origin, eattacker, trace_position);
        }

        break;
    }

    if(!isalive(zombie)) {
      params = spawnStruct();
      params.player = eattacker;
      params.var_f787c4352c571edd = var_f787c4352c571edd;
      params.var_b224b23a0e5acc9d = var_b224b23a0e5acc9d;
      callback::callback(#"melee_macchiato_kill", params);
      return;
    }

    zombie.var_df39243c50acee = undefined;
  }
}

function private function_dee7f642539eb113(damage) {
  level endon(#"game_ended");

  if(damage >= self.health) {
    while(true) {
      entity = self getcorpseentity();

      if(isDefined(entity)) {
        break;
      }

      waitframe();
    }

    if(entity && entity tagexists("j_head")) {
      playFXOnTag(level._effect["zombie_blood"], entity, "j_head");
    }
  }
}

function private impact_zombie(damage, original_pos, eattacker, trace_position, z_offset = 30, var_5a00c69ff86efe39 = 7000) {
  level endon(#"game_ended");
  aicategory = self.aicategory;
  subclass = self.subclass;

  if(val::get("allow_secondary_attack_damage")) {
    position_offset = (0, 0, z_offset);
    impact_vector = vectorNormalize(self.origin + position_offset - original_pos) * var_5a00c69ff86efe39;
    self.ragdollimpactvector = impact_vector;
    self.ragdollhitloc = "torso_upper";
    self.do_immediate_ragdoll = 1;
  }

  self dodamage(damage, trace_position, eattacker, eattacker, "MOD_MELEE", "<explicitweaponnone>", "body");

  if(self.subclass == "zombie_base") {
    function_dee7f642539eb113(damage);
  }
}

function private function_d7e2441210a5f41a() {
  var_7d8cbf3bab4a1695 = ["armored_head", "armored_torso"];

  foreach(part in var_7d8cbf3bab4a1695) {
    if(isDefined(self.metabones.info[part])) {
      thread metabone::destroy_metabone(part);
    }
  }

  if(self.health / 3 > 10) {
    self dodamage(self.health / 3, self.origin, self, self, "MOD_MELEE", "<explicitweaponnone>");
  }
}

function private function_8157e5f47eb4f74b(zombie, trace_position, var_81b6b83a42342a15) {
  closest_metabone = undefined;
  closest_metabone_dist_sq = 0;
  metabones_def = zombie metabone::get_metabones_def(zombie.metabones.bundle_name);

  foreach(metabone in metabones_def.metabones) {
    if(!zombie.metabones.info[metabone.name].is_active) {
      continue;
    }

    if(zombie metabone::is_metabone_destroyed(metabone.name)) {
      continue;
    }

    if(!isDefined(metabone.tags)) {
      continue;
    }

    foreach(tag in metabone.tags) {
      tag_origin = zombie gettagorigin(tag.tagname);
      tag_radius_sq = squared(var_81b6b83a42342a15);
      dist_sq = distancesquared(trace_position, tag_origin);

      if(dist_sq <= tag_radius_sq && (!isDefined(closest_metabone) || dist_sq < closest_metabone_dist_sq)) {
        closest_metabone = metabone;
        closest_metabone_dist_sq = dist_sq;
      }
    }
  }

  if(isDefined(closest_metabone)) {
    return closest_metabone;
  }
}

function private function_d7400fc515dae67e(eattacker, zombie, var_3cacca1f4c2fce02) {
  if(isDefined(var_3cacca1f4c2fce02)) {
    head = var_3cacca1f4c2fce02.name;
    var_e8b483d049d7276b = level.var_2aeaf66762db8e14[head];

    if(utility::issharedfuncdefined(#"zombie_abom_metabones", #"hash_7dd1871877d05ca4") && self[[utility::getsharedfunc(#"zombie_abom_metabones", #"hash_7dd1871877d05ca4")]](zombie, var_e8b483d049d7276b)) {
      if(zombie metabone::function_81906360882441d4(head) == "open") {
        var_d5fe158ae1ee58f6 = zombie metabone::function_81906360882441d4(head);
        health = zombie metabone::function_906751e54d1bf5b3(head, "open");
        zombie metabone::destroy_metabone(head, eattacker, eattacker);
        n_damage = health;
      }
    }
  }
}

function function_302051863d7df500(eattacker, note, param, var_64ffacba090c91be) {
  eattacker notify(#"hash_b4015e5ae9dc42df");
}

function function_a6b07e59fe0d8016(array) {
  assert(isDefined(self.origin) && isDefined(self.angles));
  closest_dot = -1;
  closest_object = undefined;

  if(isPlayer(self)) {
    forward = anglesToForward(self getplayerangles());

    foreach(object in array) {
      dir = vectorNormalize((object gettagorigin("j_spine4", 1) ?? object.origin) - self getEye());
      dot = vectordot(forward, dir);

      if(dot >= closest_dot) {
        closest_dot = dot;
        closest_object = object;
      }
    }
  }

  return closest_object;
}