/********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_quest_wwq.gsc
********************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\common\status_effects\effect_stun.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_telescope.gsc;
#using scripts\mp\zm\traps\traps.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_galileo.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\common\status_effects\effect_wound.gsc;
#using scripts\mp\magicbox.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\common\ai\aitypes\zombie_shade\zombie_shade_loot_consume.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\ammomods\cryofreeze.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\spawners\agent_spawner.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\common\ai;
#using scripts\common\ai\aitypes\zombie_galileo\zombie_galileo;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\hud_util;
#using scripts\common\scriptable;
#using scripts\common\status_effects\effect_burn;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\damagefeedback;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_b89d1ee83dae80f2;

function init() {
  if(!getdvarint(@ "hash_3a9ff30b9c2ea1f1", 0)) {
    return;
  }

  if(isusingmatchrulesdata() && !getmatchrulesdata("zmData", "wwQuest")) {
    return;
  }

  level thread function_786a796ac43ea95b();
  level utility::flag_wait("zm_quest_initialized");
  level utility::flag_wait("zm_sat_ruby_quest_wwq_cs_completed");
  level callback::add("quest_item_used", &function_f50c14c277e59d6e);
  level callback::add("on_zombie_ai_spawned", &function_612d2be546d16155);
  level callback::add("on_zombie_ai_killed", &function_f12fd00a1031d504);
  level._effect["ice_trap_fx"] = loadfxasset("vfx_sat_zm_ruby_wwq_museum_ice_trap_thruster_impact");
  level._effect["heat_beam_end"] = loadfxasset("vfx_sat_zm_ruby_wwq_telescope_heat_beam_loop_impact");
  level._effect["sun_flare"] = loadfxasset("vfx_sat_zm_ruby_wwq_telescope_sunflare");
  level magicbox::function_2e49cd8681e36211(1);
  level.var_53d1f22abed2d7bc = zm_quest::get_quest(#"ruby_wwq");
  zm_quest::register_quest_step(#"ruby_wwq", #"unlock_scope", &function_d3dcc769d7e543c, &function_61e5b348e99af311);
  zm_quest::register_quest_step(#"ruby_wwq", #"heat_trap", &function_e510f3083ac0a49f, &function_61e5b048e99aec78);
  zm_quest::register_quest_step(#"ruby_wwq", #"ice_trap", &function_a7a4e1453a6c767e, &function_61e5b148e99aeeab);
  zm_quest::register_quest_step(#"ruby_wwq", #"collect_wiring", &function_f6bb9e28336e7c99, &function_61e5b648e99af9aa);
  zm_quest::register_quest_step(#"ruby_wwq", #"collect_battery", &function_28ba7d8a3ea17038, &function_61e5b748e99afbdd);
  zm_quest::register_quest_step(#"ruby_wwq", #"collect_drone", &function_26a3e16a73985cdb, &function_61e5b448e99af544);
  zm_quest::register_quest_step(#"ruby_wwq", #"electric_trap", &function_48267b097b3b433a, &function_ad3ef189af8b4373);
  level.var_53d1f22abed2d7bc.var_e5c94f867b9ccfd3 = 0;
  level.var_53d1f22abed2d7bc.var_4def85738bdd9da6 = throttle::throttle_initialize("frozen_zombies", 1, level.framedurationseconds ?? 0.1);
  level utility::flag_wait("begin_round_logic");
  level utility::flag_wait("ruby_papq_complete");
  level thread zm_quest::start_quest(#"ruby_wwq");

  function_433c32532761fa5e();
}

function function_af37f1cf8a3e9a22() {
  if(!utility::flag("ruby_papq_complete") || utility::flag("ruby_wwq_complete") || !zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  if(!utility::flag("wwq_step_1_complete")) {
    thread zm_quest::update_guidance([[level.var_53d1f22abed2d7bc.var_2ad6fa4b187840ee]], #"hash_6096668f62f32a2e", #"hash_ad7723b4b10b90ef");
    return;
  }

  if(!utility::flag("wwq_step_2_complete") && level.var_53d1f22abed2d7bc.var_363a4555fd893a82) {
    thread zm_quest::update_guidance(undefined, #"hash_6096668f62f32a2e", #"cooldown");
    return;
  }

  if(!isalive(level.var_53d1f22abed2d7bc.oscar) && !utility::flag("wwq_step_2_complete")) {
    thread zm_quest::update_guidance(undefined, #"hash_6096668f62f32a2e", #"oscar_return");
    return;
  }

  if(!utility::flag("wwq_step_2_complete") && !level.var_53d1f22abed2d7bc.var_6a61a3b8d520aafb) {
    thread zm_quest::update_guidance([[utility::getStruct("telescope_interact", "targetname")], [level.var_53d1f22abed2d7bc.oscar, 110]], #"hash_6096668f62f32a2e", #"hash_ad7724b4b10b92a2");
    return;
  }

  if(!utility::flag("wwq_step_2_complete")) {
    thread zm_quest::update_guidance([[utility::getStruct("heat_beam_target"), 0, 130], [level.var_53d1f22abed2d7bc.oscar, 110]], #"hash_6096668f62f32a2e", #"hash_ad7725b4b10b9455");
    return;
  }

  if(!isalive(level.var_53d1f22abed2d7bc.oscar) && !utility::flag("drone_dropped")) {
    thread zm_quest::update_guidance(undefined, #"hash_6096668f62f32a2e", #"oscar_return");
    return;
  }

  if(!utility::flag("drone_dropped")) {
    thread zm_quest::update_guidance([[level.var_53d1f22abed2d7bc.oscar, 110]], #"hash_6096668f62f32a2e", #"hash_2c331a6b53b37e88", 1);
    return;
  }

  if(!utility::flag("wwq_step_6_complete")) {
    thread zm_quest::update_guidance([[level.var_53d1f22abed2d7bc.items[%"ruby_wwq_drone_scriptable"]]], #"hash_6096668f62f32a2e", #"hash_2c331a6b53b37e88", 1);
    return;
  }

  if(!utility::flag("wiring_dropped")) {
    thread zm_quest::update_guidance([[level.var_53d1f22abed2d7bc.aberrant_lamp]], #"hash_6096668f62f32a2e", #"hash_2c331d6b53b383a1");
    return;
  }

  if(!utility::flag("wwq_step_4_complete")) {
    thread zm_quest::update_guidance([[level.var_53d1f22abed2d7bc.items[%"ruby_wwq_wiring_scriptable"]]], #"hash_6096668f62f32a2e", #"hash_2c331d6b53b383a1");
    return;
  }

  if(!utility::flag("battery_dropped")) {
    thread zm_quest::update_guidance([[utility::getStruct("battery_spawn", "targetname").origin], [level.var_53d1f22abed2d7bc.var_3507280b31511341, 0, 300]], #"hash_6096668f62f32a2e", #"hash_2c331c6b53b381ee");
    return;
  }

  if(!utility::flag("wwq_step_5_complete")) {
    thread zm_quest::update_guidance([[level.var_53d1f22abed2d7bc.items[%"ruby_wwq_battery_scriptable"]]], #"hash_6096668f62f32a2e", #"hash_2c331c6b53b381ee");
    return;
  }

  if(!utility::flag("wwq_step_7_complete") && !isDefined(level.var_53d1f22abed2d7bc.var_9e9630b22532eabd)) {
    thread zm_quest::update_guidance([[level.var_53d1f22abed2d7bc.var_4864846e68915351, 0]], #"hash_6096668f62f32a2e", #"hash_2c331f6b53b38707");
    return;
  }

  if(!utility::flag("wwq_step_7_complete") && level.var_53d1f22abed2d7bc.var_95a8fed5b6fd9d47) {
    thread zm_quest::update_guidance(undefined, #"hash_6096668f62f32a2e", #"cooldown");
    return;
  }

  if(!isalive(level.var_53d1f22abed2d7bc.oscar) && !utility::flag("wwq_step_7_complete")) {
    thread zm_quest::update_guidance(undefined, #"hash_6096668f62f32a2e", #"oscar_return");
    return;
  }

  if(!utility::flag("wwq_step_7_complete")) {
    thread zm_quest::update_guidance([[utility::getStruct("megalaser_center", "targetname"), 0, 400], [level.var_53d1f22abed2d7bc.oscar, 110], [level.var_53d1f22abed2d7bc.megalaser_interact, 0]], #"hash_6096668f62f32a2e", #"hash_2c331e6b53b38554");
    return;
  }

  if(!utility::flag("wwq_step_3_complete") && level.var_53d1f22abed2d7bc.var_82d0405caaf0f78f < 3) {
    thread zm_quest::update_guidance(undefined, #"hash_6096668f62f32a2e", #"hash_9c16327689b65d14");
    level zm_quest::function_9f49b2a045ece8ae(level.var_53d1f22abed2d7bc.var_82d0405caaf0f78f, 1, #"hash_6096668f62f32a2e", #"hash_9c16327689b65d14");
    level zm_quest::function_c2af37f835cd840b(3, 1, #"hash_6096668f62f32a2e", #"hash_9c16327689b65d14");
    return;
  }

  if(!isalive(level.var_53d1f22abed2d7bc.oscar) && !utility::flag("wwq_step_3_complete")) {
    thread zm_quest::update_guidance(undefined, #"hash_6096668f62f32a2e", #"oscar_return");
    return;
  }

  if(!utility::flag("wwq_step_3_complete")) {
    thread zm_quest::update_guidance([[utility::getStruct("ice_trap", "targetname"), 0, 160], [utility::getStruct("ruby_museum_rocket", "script_noteworthy")], [level.var_53d1f22abed2d7bc.oscar, 110], [utility::getStruct("vo_rocket", "script_noteworthy")]], #"hash_6096668f62f32a2e", #"hash_9c16357689b6622d");
    return;
  }

  thread zm_quest::update_guidance([[level.var_53d1f22abed2d7bc.wonder_weapon]], #"hash_6096668f62f32a2e", #"grab_ww");
}

function private function_d3dcc769d7e543c(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  iprintlnbold("<dev string:x24>");

  level.var_53d1f22abed2d7bc.var_9279453cb366b683 = 0;
  level scriptable::scriptable_adddamagedcallback(&function_88fd0f2660076d74);
  level thread function_c3d61371c8ea9c88();
  waitframe();
  function_af37f1cf8a3e9a22();
  level utility::flag_wait("wwq_step_1_complete");

  iprintlnbold("<dev string:x39>");
}

function private function_c3d61371c8ea9c88(var_a0ef139323508e38 = 0.01) {
  level endon(#"game_ended");
  level.var_53d1f22abed2d7bc.var_df89fab950c8f474 = getentitylessscriptablearray("observatory_panel", #script_noteworthy);
  level.var_53d1f22abed2d7bc.var_52d387ba6dca1409 = 0;

  foreach(panel in level.var_53d1f22abed2d7bc.var_df89fab950c8f474) {
    panel setscriptablepartstate("fx", "off");
    panel setscriptablepartstate("health", "idle");
  }

  wait var_a0ef139323508e38;

  if(!utility::flag("wwq_step_1_complete")) {
    function_e5798fa0ef1652cc();
  }
}

function private function_e5798fa0ef1652cc() {
  level.var_53d1f22abed2d7bc.var_2ad6fa4b187840ee = utility::array_random(level.var_53d1f22abed2d7bc.var_df89fab950c8f474);
  level.var_53d1f22abed2d7bc.var_2ad6fa4b187840ee setscriptablepartstate("fx", "next");
  level.var_53d1f22abed2d7bc.var_2ad6fa4b187840ee setscriptablepartstate("health", "damageable");
  level.var_53d1f22abed2d7bc.var_df89fab950c8f474 = arrayremove(level.var_53d1f22abed2d7bc.var_df89fab950c8f474, level.var_53d1f22abed2d7bc.var_2ad6fa4b187840ee);
  function_af37f1cf8a3e9a22();
}

function private function_88fd0f2660076d74(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != % "ruby_wwq_observatory_panel" || !isDefined(smeansofdeath)) {
    return;
  }

  if(!isPlayer(eattacker)) {
    instance setscriptablepartstate("health", "damageable");
    return;
  }

  eattacker damagefeedback::updatehitmarker("standard", 0, 0, 0, undefined);
  instance setscriptablepartstate("fx", "shot");
  level.var_53d1f22abed2d7bc.var_52d387ba6dca1409++;

  iprintlnbold("<dev string:x4e>" + level.var_53d1f22abed2d7bc.var_52d387ba6dca1409);

  if(level.var_53d1f22abed2d7bc.var_52d387ba6dca1409 >= 5) {
    level utility::flag_set("wwq_step_1_complete");
    playsoundatpos(utility::getStruct("telescope_interact", "targetname").origin, "evt_wwq_panel_success_on_telescope");
    eattacker zm_vo::function_8c1a12974bd11f01(#"hash_4e68a048f9c38129", #"bc_flavor_player_positive");
    return;
  }

  if(level.var_53d1f22abed2d7bc.var_52d387ba6dca1409 == 1 && level.var_53d1f22abed2d7bc.var_9279453cb366b683 == 0) {
    level thread battlechatter_mp::trysaylocalsound(eattacker, #"bc_flavor_player_positive");
  }

  level function_e5798fa0ef1652cc();
  level thread function_b21ff63da19f656e();
}

function private function_b21ff63da19f656e() {
  self notify(#"hash_894584303b8a9129");
  self endon(#"hash_894584303b8a9129");
  level endon(#"game_ended");
  reset_time = 15 + minint(level.var_53d1f22abed2d7bc.var_9279453cb366b683, 5);

  if(level.players.size == 1) {
    reset_time += 5;
  }

  wait reset_time;

  if(!utility::flag("wwq_step_1_complete")) {
    zm_quest::function_b5d75b34f712db9a();
    var_f6ef1a31438751bd = utility::getStruct("heat_beam_target").origin;
    level thread zm_utility::function_1d82e63812f9640a(var_f6ef1a31438751bd, 1500, 1, "heavy_1s", 0.3, 1500, "heavy_1s", 0.3);
    playsoundatpos(utility::getStruct("telescope_interact", "targetname").origin, "evt_wwq_panel_fail_on_telescope");
    level.var_53d1f22abed2d7bc.var_9279453cb366b683++;
    level thread function_c3d61371c8ea9c88(30);
    wait 2;

    if(isalive(level.var_53d1f22abed2d7bc.oscar)) {
      if(distance2d(level.var_53d1f22abed2d7bc.oscar.origin, var_f6ef1a31438751bd) > 1000) {
        level.var_53d1f22abed2d7bc.oscar namespace_1e78a1f1fee5e56b::function_84919f8f8db67077(var_f6ef1a31438751bd);
      }

      level.var_53d1f22abed2d7bc.oscar zombie_galileo::function_d317ff95fb386140(level.var_53d1f22abed2d7bc.oscar utility::get_closest_player(), 5);
    }
  }
}

function private function_61e5b348e99af311(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("wwq_step_1_complete");
    level thread function_c3d61371c8ea9c88();
  }

  level scriptable::function_dc174fecebb79952(&function_88fd0f2660076d74);
}

function private function_e510f3083ac0a49f(b_skipped, var_97787b06ac7d7c0f) {
  function_3a5f51cf6031c10();

  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level utility::flag_wait("wwq_step_1_complete");
  function_af37f1cf8a3e9a22();

  iprintlnbold("<dev string:x60>");

  level utility::flag_wait("wwq_step_2_complete");

  iprintlnbold("<dev string:x75>");
}

function private function_3a5f51cf6031c10() {
  level.var_53d1f22abed2d7bc.var_77f8e537a62f3650 = utility::spawn_model("sat_zm_pipe_organ_regurgirator_sun");
  playFXOnTag(utility::getfx("sun_flare"), level.var_53d1f22abed2d7bc.var_77f8e537a62f3650, "tag_origin");
  namespace_d5b50a63442b1dde::function_b095db21aed570fe(level.var_53d1f22abed2d7bc.var_77f8e537a62f3650, 1);
  level callback::add("telescope_target_acquired", &function_c810aa4c944745da);
}

function private function_c810aa4c944745da(params) {
  if(params.ent == level.var_53d1f22abed2d7bc.var_77f8e537a62f3650) {
    iprintlnbold("<dev string:x8a>");

    level.var_53d1f22abed2d7bc.var_6a61a3b8d520aafb = 1;
    function_af37f1cf8a3e9a22();
    wait 0.5;
    namespace_d5b50a63442b1dde::function_c86d4e4710ad6541();

    if(isalive(level.var_53d1f22abed2d7bc.oscar) && level.players.size == 1) {
      var_1ef12d041f68b1f0 = distance2d(level.var_53d1f22abed2d7bc.oscar.origin, level.players[0].origin);

      if(var_1ef12d041f68b1f0 < 1300) {
        if(var_1ef12d041f68b1f0 > 600) {
          var_734b965ef923a489 = utility::getStructArray("oscar_solo_telescope_teleport", "targetname");
          level.var_53d1f22abed2d7bc.oscar.origin = utility::array_random(var_734b965ef923a489).origin;
          waitframe();
        }

        level.var_53d1f22abed2d7bc.oscar thread zombie_galileo::function_d317ff95fb386140(level.players[0], 5);
      }
    }

    wait 1;
    level thread function_c5a24f2e41ed87c4();

    if(!utility::flag("sun_spotted_vo_played")) {
      var_db75d3de862ce072 = params.spotter zm_vo::function_8c1a12974bd11f01(#"hash_cfc4460246280085", #"hash_5212ed7ec42f115a");

      if(var_db75d3de862ce072) {
        utility::flag_set("sun_spotted_vo_played");
      }
    }
  }
}

function private function_c5a24f2e41ed87c4() {
  level endon(#"game_ended");
  var_7cec2a2338ef2610 = utility::getStruct("heat_beam_target").origin;
  level.var_316f2923d9c0cf05.scriptable utility::function_7c10ea82c1e305b8("beam", "wwq_beam_active");
  level.var_53d1f22abed2d7bc.heat_beam_end = utility::spawn_model("tag_origin", var_7cec2a2338ef2610);
  playFXOnTag(utility::getfx("heat_beam_end"), level.var_53d1f22abed2d7bc.heat_beam_end, "tag_origin");
  var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", zm_round_logic::function_c00961f92fc28240());
  var_4bf266c7658a7d24 = 0;
  level.var_53d1f22abed2d7bc.var_2df3a575292743 = 0;

  while(var_4bf266c7658a7d24 < 40 && !utility::flag("wwq_step_2_complete")) {
    var_a91cb4fd9318cb2a = getaiarrayinradius(var_7cec2a2338ef2610, 130, "team_two_hundred");

    foreach(zombie in var_a91cb4fd9318cb2a) {
      zombie thread effect_burn::burn(3, var_1a1c333cb875e7e1 * 0.05, 1);

      if(zombie.subclass == "zombie_galileo_drone") {
        zombie kill();
      }
    }

    foreach(player in getplayersinradius(var_7cec2a2338ef2610, 130)) {
      player dodamage(10, var_7cec2a2338ef2610, player, player, "MOD_FIRE", level.weaponnone, "none", undefined, 65536);
    }

    function_76df56b3bea5dd45(var_7cec2a2338ef2610);
    wait 0.5;
    var_4bf266c7658a7d24 += 0.5;
  }

  function_4352f1e653568efb();
}

function private function_76df56b3bea5dd45(var_d526ac6e8b8500c0) {
  if(!isalive(level.var_53d1f22abed2d7bc.oscar) || utility::flag("wwq_step_2_complete")) {
    return;
  }

  if(distance2dsquared(level.var_53d1f22abed2d7bc.oscar.origin, var_d526ac6e8b8500c0) < 16900) {
    level.var_53d1f22abed2d7bc.var_2df3a575292743 += 0.5;
    level.var_53d1f22abed2d7bc.oscar.aisettings.var_3dae55586fee0a61 = 1;
    level.var_53d1f22abed2d7bc.oscar effect_slow::slow("heat_beam", 0.5, 0.5);
  } else {
    level.var_53d1f22abed2d7bc.var_2df3a575292743 = max(level.var_53d1f22abed2d7bc.var_2df3a575292743 - 0.15, 0);

    if(utility::flag("wwq_step_3_complete")) {
      level.var_53d1f22abed2d7bc.oscar.aisettings.var_3dae55586fee0a61 = 0;
    }
  }

  var_f0ec7cd0830eeba0 = round(level.var_53d1f22abed2d7bc.var_2df3a575292743 / 8, 0.01);

  iprintln("<dev string:x96>" + var_f0ec7cd0830eeba0);

  var_683a48799da9b3a6 = string(round(var_f0ec7cd0830eeba0, 0.2) * 100);
  level.var_53d1f22abed2d7bc.oscar function_70576dbab4f88e19("snd_modifier_oscar_heat_pct", var_f0ec7cd0830eeba0);
  level.var_53d1f22abed2d7bc.oscar utility::function_32b24db3127bff40("heat_glow", var_683a48799da9b3a6);
  level.var_53d1f22abed2d7bc.oscar utility::function_32b24db3127bff40("sfx_overheat", "on");

  if(level.var_53d1f22abed2d7bc.var_2df3a575292743 >= 8) {
    level utility::flag_set("wwq_step_2_complete");
    level.var_53d1f22abed2d7bc.oscar playSound("evt_wwq_oscar_overheat_disappear");
    level.var_53d1f22abed2d7bc.oscar thread function_2dfdc65b0a07a785("heat");

    foreach(zombie in getaiarrayinradius(var_d526ac6e8b8500c0, 250, "team_two_hundred")) {
      if(zombie.subclass != "zombie_galileo") {
        zombie kill();
      }
    }
  }
}

function private function_4352f1e653568efb() {
  if(isDefined(level.var_53d1f22abed2d7bc.oscar)) {
    level.var_53d1f22abed2d7bc.oscar utility::function_32b24db3127bff40("heat_glow", "0");
    level.var_53d1f22abed2d7bc.oscar utility::function_32b24db3127bff40("sfx_overheat", "off");
  }

  level.var_316f2923d9c0cf05.scriptable utility::function_7c10ea82c1e305b8("beam", "wwq_beam_end");
  stopFXOnTag(utility::getfx("heat_beam_end"), level.var_53d1f22abed2d7bc.heat_beam_end, "tag_origin");
  playFXOnTag(utility::getfx("cooldown_smoke"), level.var_d4d3b5b9c13ddd56, "tag_origin");
  namespace_d5b50a63442b1dde::function_e31deed3aaa2f253(5, 5);
  level.var_53d1f22abed2d7bc.var_6a61a3b8d520aafb = 0;
  level.var_53d1f22abed2d7bc.var_363a4555fd893a82 = 1;

  if(!utility::flag("wwq_step_2_complete")) {
    function_af37f1cf8a3e9a22();
  }

  level callback::add("on_round_start", &function_cb2f2db9895ebda);
}

function private function_cb2f2db9895ebda(var_8582cc5f29b6732c) {
  namespace_d5b50a63442b1dde::function_b3590bc167617aa6();
  level.var_53d1f22abed2d7bc.var_363a4555fd893a82 = 0;
  stopFXOnTag(utility::getfx("cooldown_smoke"), level.var_d4d3b5b9c13ddd56, "tag_origin");

  if(utility::flag("wwq_step_2_complete")) {
    level.var_d4d3b5b9c13ddd56 delete();
  } else {
    function_af37f1cf8a3e9a22();
  }

  level callback::remove("on_round_start", &function_cb2f2db9895ebda);
}

function private function_61e5b048e99aec78(b_skipped, var_97787b06ac7d7c0f) {
  namespace_d5b50a63442b1dde::function_b28785f5286548e3(level.var_53d1f22abed2d7bc.var_77f8e537a62f3650);
  level callback::remove("telescope_target_acquired", &function_c810aa4c944745da);
  level.var_53d1f22abed2d7bc.var_e5c94f867b9ccfd3++;
  level thread zm_quest::function_ad7936cf139a7fd7(7 + level.var_53d1f22abed2d7bc.var_e5c94f867b9ccfd3 * 2);

  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("wwq_step_2_complete");
    waitframe();
    function_af37f1cf8a3e9a22();
  }
}

function private function_a7a4e1453a6c767e(b_skipped, var_97787b06ac7d7c0f) {
  level.var_53d1f22abed2d7bc.var_e8979f64de7b469a = zm_quest::function_73720cdf21c3cfd7(#"ruby_wwq", #"ice_fragment") ?? 0;
  level.var_53d1f22abed2d7bc.var_82d0405caaf0f78f = zm_quest::function_73720cdf21c3cfd7(#"ruby_wwq", #"ice_fragment") ?? 0;
  zm_quest::function_b57dfe9625966b0b(#"ruby_ww", 0, #"ice_fragment", level.var_53d1f22abed2d7bc.var_82d0405caaf0f78f);
  function_dadcb143a9732f0f();

  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  iprintlnbold("<dev string:xa9>");

  level utility::flag_wait("wwq_step_3_complete");

  iprintlnbold("<dev string:xbe>");
}

function private function_8efd50efec540ede(params) {
  if(isPlayer(params.var_64ffacba090c91be) && level.var_53d1f22abed2d7bc.var_e8979f64de7b469a < 3) {
    if(params.var_64ffacba090c91be namespace_9d8e359c3b1041e5::function_30cd19b8533d27d2(params.var_64ffacba090c91be.currentweapon) == "cryofreeze") {
      level thread function_d3fce780a8c0a776(%"ruby_wwq_abs_zero_fragment_scriptable", params.instance.origin, undefined, &function_ac58634bab644e1d);
      level.var_53d1f22abed2d7bc.var_e8979f64de7b469a++;
      return;
    }

    if(zm_quest::function_b0a5181ebe7bb905() && utility::flag("wwq_step_2_complete") && utility::flag("wwq_step_7_complete") && level.var_53d1f22abed2d7bc.var_e8979f64de7b469a == 0 && !level.var_53d1f22abed2d7bc.var_1d021d8a5b078d11) {
      foreach(player in level.players) {
        foreach(weap in player.equippedweapons) {
          if(player namespace_9d8e359c3b1041e5::function_30cd19b8533d27d2(weap) == "cryofreeze") {
            return;
          }
        }
      }

      level.var_53d1f22abed2d7bc.var_1d021d8a5b078d11 = 1;
      spawnoptions = common_item::function_b5f9898fe07a29f9(params.instance);
      common_item::items_spawnitemfromscriptable("zmloot_ammomod_cryofreeze", 1, spawnoptions);
    }
  }
}

function private function_ac58634bab644e1d() {
  self freescriptable();
  level.var_53d1f22abed2d7bc.var_e8979f64de7b469a = maxint(level.var_53d1f22abed2d7bc.var_e8979f64de7b469a - 1, 0);
}

function private function_dadcb143a9732f0f() {
  level.var_53d1f22abed2d7bc.var_4db2173a4266a9d0 = getentitylessscriptablearray("rocket_exhibit", #targetname)[0];
  level callback::add("museum_exhibit_interact", &function_ccfd5a9ccc131031);
  level callback::add("loot_crystal_destroyed", &function_8efd50efec540ede);
}

function private function_ccfd5a9ccc131031(params) {
  if(params.var_b9831a011c9a507b != "ruby_museum_rocket") {
    return;
  }

  if(level.var_53d1f22abed2d7bc.var_82d0405caaf0f78f == 3) {
    level.var_53d1f22abed2d7bc.var_4db2173a4266a9d0 thread function_c30575e55c3fdf74();
  }
}

function private function_c30575e55c3fdf74() {
  level endon(#"game_ended");
  level.var_53d1f22abed2d7bc.var_e8979f64de7b469a = 0;
  level.var_53d1f22abed2d7bc.var_82d0405caaf0f78f = 0;
  zm_quest::function_b57dfe9625966b0b(#"ruby_ww", 0, #"ice_fragment", 0);
  zm_quest::function_4eefe6de31f5ddab(#"ruby_wwq", #"ice_fragment", level.var_53d1f22abed2d7bc.var_82d0405caaf0f78f);
  self setscriptablepartstate("fx", "countdown");
  var_92707d61cd57d04c = utility::getStruct("ice_trap", "targetname").origin;
  wait 7.25;
  self setscriptablepartstate("fx", "blastoff");
  playFX(utility::getfx("ice_trap_fx"), var_92707d61cd57d04c);
  var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", zm_round_logic::function_c00961f92fc28240());
  var_90906b9b3ebacc81 = getaiarrayinradius(var_92707d61cd57d04c, 160);

  foreach(zombie in var_90906b9b3ebacc81) {
    if(isalive(zombie)) {
      if(zombie == level.var_53d1f22abed2d7bc.oscar) {
        level utility::flag_set("wwq_step_3_complete");
        level.var_53d1f22abed2d7bc.oscar thread function_2dfdc65b0a07a785("ice");
      } else {
        zombie dodamage(var_1a1c333cb875e7e1 * 0.5, zombie.origin, undefined, undefined, undefined, undefined, undefined, undefined, 1073741824);
        zombie cryofreeze::function_78dcfeb8fef113fb(0, self, undefined, "<explicitweaponnone>", zombie getcentroid(), undefined, undefined, 20, 0.01);
      }
    }

    throttle::throttle_wait_in_queue(level.var_53d1f22abed2d7bc.var_4def85738bdd9da6, zombie);
  }

  if(!utility::flag("wwq_step_3_complete") && zm_quest::function_b0a5181ebe7bb905()) {
    function_af37f1cf8a3e9a22();
    level zm_quest::function_9f49b2a045ece8ae(level.var_53d1f22abed2d7bc.var_82d0405caaf0f78f, 1, #"hash_6096668f62f32a2e", #"hash_9c16327689b65d14");
  }

  wait 5;
  level.var_53d1f22abed2d7bc.var_4db2173a4266a9d0 setscriptablepartstate("fx", "idle");
}

function private function_61e5b148e99aeeab(b_skipped, var_97787b06ac7d7c0f) {
  level callback::remove("loot_crystal_destroyed", &function_8efd50efec540ede);
  level callback::remove("museum_exhibit_interact", &function_ccfd5a9ccc131031);
  level.var_53d1f22abed2d7bc.var_e5c94f867b9ccfd3++;
  level thread zm_quest::function_ad7936cf139a7fd7(7 + level.var_53d1f22abed2d7bc.var_e5c94f867b9ccfd3 * 2);

  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("wwq_step_3_complete");
    function_af37f1cf8a3e9a22();
  }
}

function private function_f6bb9e28336e7c99(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  function_969d3224ff3d0546();

  iprintlnbold("<dev string:xd3>");

  level utility::flag_wait("wwq_step_4_complete");

  iprintlnbold("<dev string:xe8>");
}

function private function_969d3224ff3d0546() {
  var_c2337e7a2071bde7 = utility::getStructArray("aberrant_lamp", "targetname");
  var_f253084ee644f3ba = utility::array_random(var_c2337e7a2071bde7);
  level.var_53d1f22abed2d7bc.aberrant_lamp = spawnscriptable("ruby_wwq_aberrant_lamp", var_f253084ee644f3ba.origin, var_f253084ee644f3ba.angles);
  level.var_53d1f22abed2d7bc.aberrant_lamp.noteworthy = var_f253084ee644f3ba.script_noteworthy;
  level.var_53d1f22abed2d7bc.aberrant_lamp.var_34071b85fa632507 = utility::getStruct(var_f253084ee644f3ba.script_noteworthy + "_landing", "targetname").origin;
  scriptable::scriptable_adddamagedcallback(&function_af0df59b2eca61a9);
  activateworldevent("we_lgt_wwq_" + var_f253084ee644f3ba.script_noteworthy);
  level callback::add(#"player_connect", &function_d46296fb140ba54e, var_f253084ee644f3ba.script_noteworthy);
}

function private function_d46296fb140ba54e(params, var_77370fbfd915fa28) {
  self waittill(#"spawned_player");
  activateworldevent("we_lgt_wwq_" + var_77370fbfd915fa28, 1, self);
}

function private function_af0df59b2eca61a9(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance getscriptablehaspart("aberrant_lamp_base")) {
    if(instance getscriptablepartstate("aberrant_lamp_base") == "intact") {
      iprintlnbold("<dev string:xfd>");

      instance setscriptablepartstate("aberrant_lamp_base", "destroyed");
      deactivateworldevent("we_lgt_wwq_" + instance.noteworthy);
      level callback::remove(#"player_connect", &function_d46296fb140ba54e);
      scriptable::function_dc174fecebb79952(&function_af0df59b2eca61a9);
      level thread function_d3fce780a8c0a776(%"ruby_wwq_wiring_scriptable", instance.origin, instance.var_34071b85fa632507);
      level utility::flag_set("wiring_dropped");
      wait 1;
      function_af37f1cf8a3e9a22();
    }
  }
}

function private function_61e5b648e99af9aa(b_skipped, var_97787b06ac7d7c0f) {
  if(isDefined(level.var_53d1f22abed2d7bc.aberrant_lamp)) {
    level.var_53d1f22abed2d7bc.aberrant_lamp freescriptable();
  }

  if(b_skipped || var_97787b06ac7d7c0f) {
    zm_quest::function_b57dfe9625966b0b(#"ruby_ww", 0, #"wiring", 1);
    zm_quest::function_4eefe6de31f5ddab(#"ruby_wwq", #"wiring", 1);
    scriptable::function_dc174fecebb79952(&function_af0df59b2eca61a9);
    level utility::flag_set("wiring_dropped");
    level utility::flag_set("wwq_step_4_complete");
  }

  function_af37f1cf8a3e9a22();
}

function private function_28ba7d8a3ea17038(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level.var_53d1f22abed2d7bc.var_3507280b31511341 = getEnt("vehicle_damage_trigger", #targetname);

  if(isDefined(level.var_53d1f22abed2d7bc.var_3507280b31511341)) {
    level.var_53d1f22abed2d7bc.var_3507280b31511341 thread function_6aeba3c3f7c8344();
  }

  iprintlnbold("<dev string:x110>");

  level utility::flag_wait("wwq_step_5_complete");

  iprintlnbold("<dev string:x125>");
}

function private function_6aeba3c3f7c8344() {
  self endon(#"death");
  level endon(#"hash_e1fba10c82375793");
  var_66ee1e18b1273da3 = 0;
  Tessie = getEnt("ruby_crashed_vehicle", #targetname);

  while(var_66ee1e18b1273da3 == 0) {
    self waittill(#"damage", idamage, eattacker, vdir, vpoint, smeansofdeath, smodelname, stagname, spartname, idflags, objweapon, origin, angles, normal, einflictor, eventid);

    if(eattacker namespace_9d8e359c3b1041e5::function_1d4087075103b248(objweapon) > 0 && distance2dsquared(self.origin, eattacker.origin) < 90000) {
      Tessie utility::function_7c10ea82c1e305b8("hood", "hood_pop");
      playsoundatpos(self.origin, "evt_wwq_tessie_alarm");
      level thread function_d3fce780a8c0a776(%"ruby_wwq_battery_scriptable", utility::getStruct("battery_spawn", "targetname").origin, utility::getStruct("battery_landing", "targetname").origin);
      level thread function_f16409a53c5a6aa(eattacker);
      thread function_38f816afbfe2eef2();
      var_66ee1e18b1273da3 = 1;
    }
  }

  level utility::flag_set("battery_dropped");
  wait 1;
  function_af37f1cf8a3e9a22();
}

function private function_38f816afbfe2eef2() {
  wait 15;
  self delete();
}

function private function_f16409a53c5a6aa(var_64ffacba090c91be) {
  level endon(#"game_ended");
  zombie_type = function_b3988325430ce242("zombie_base");
  zone_spawners = zone_spawner::function_20c574a6ba7cc5c6(["zone_landing", "zone_landing_upper"], zombie_type);

  for(i = 0; i < 12 + level.players.size * 2; i++) {
    function_16c90682b43cace7(zombie_type, utility::array_random(zone_spawners));
  }

  wait 2;

  if(isalive(level.var_53d1f22abed2d7bc.oscar) && !level.var_53d1f22abed2d7bc.oscar zombie_galileo::is_in_combat()) {
    if(distance2d(level.var_53d1f22abed2d7bc.oscar.origin, utility::getStruct("battery_spawn", "targetname").origin) > 2000) {
      level.var_53d1f22abed2d7bc.oscar namespace_1e78a1f1fee5e56b::function_84919f8f8db67077(utility::getStruct("tessie_ambush_oscar_spawn", "targetname").origin, 0);
    }

    level.var_53d1f22abed2d7bc.oscar zombie_galileo::function_d317ff95fb386140(var_64ffacba090c91be, 5);
  }
}

function private function_61e5b748e99afbdd(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    zm_quest::function_b57dfe9625966b0b(#"ruby_ww", 0, #"battery", 1);
    zm_quest::function_4eefe6de31f5ddab(#"ruby_wwq", #"battery", 1);
    level notify(#"hash_e1fba10c82375793");
    level utility::flag_set("battery_dropped");
    level utility::flag_set("wwq_step_5_complete");

    if(isDefined(level.var_53d1f22abed2d7bc.var_3507280b31511341)) {
      level.var_53d1f22abed2d7bc.var_3507280b31511341 delete();
    }
  }

  function_af37f1cf8a3e9a22();
}

function private function_26a3e16a73985cdb(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level callback::add("on_zombie_ai_killed", &function_631adee9b13ab24e);

  iprintlnbold("<dev string:x13a>");

  level utility::flag_wait("wwq_step_6_complete");

  iprintlnbold("<dev string:x14f>");
}

function private function_631adee9b13ab24e(params) {
  if(self.subclass == "zombie_galileo_drone" && !utility::flag("drone_dropped")) {
    if(isPlayer(params.eattacker) || self.var_8e2942547fce40f1 == 1) {
      level utility::flag_set("drone_dropped");
      level thread function_d3fce780a8c0a776(%"ruby_wwq_drone_scriptable", self.origin, undefined, &function_948bb6daba32a705);
      wait 1;
      function_af37f1cf8a3e9a22();
    }
  }
}

function private function_948bb6daba32a705() {
  self notify(#"hash_8cfe73f340ac0f12");
  self endon(#"hash_8cfe73f340ac0f12");
  self freescriptable();
  level utility::flag_clear("drone_dropped");
  function_af37f1cf8a3e9a22();
}

function private function_61e5b448e99af544(b_skipped, var_97787b06ac7d7c0f) {
  level callback::remove("on_zombie_ai_killed", &function_631adee9b13ab24e);

  if(b_skipped || var_97787b06ac7d7c0f) {
    zm_quest::function_b57dfe9625966b0b(#"ruby_ww", 0, #"drone", 1);
    zm_quest::function_4eefe6de31f5ddab(#"ruby_wwq", #"drone", 1);
    level utility::flag_set("drone_dropped");
    level utility::flag_set("wwq_step_6_complete");
  }

  function_af37f1cf8a3e9a22();
}

function private function_48267b097b3b433a(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level utility::flag_wait_all("wwq_step_4_complete", "wwq_step_5_complete", "wwq_step_6_complete", "laser_trap_switch_trap_init_finished");
  function_e2a23a86729a1c79();
  function_af37f1cf8a3e9a22();

  iprintlnbold("<dev string:x164>");

  level utility::flag_wait("wwq_step_7_complete");

  iprintlnbold("<dev string:x179>");
}

function private function_e2a23a86729a1c79() {
  traps::function_477b6dafe486c6b0("laser_trap_switch", 1);
  level.var_f301c0b95ea728e2[1].var_8cb293bbcf96b67[0].var_8622ed559ae149a4 setscriptablepartstate("base", "ready");
  level.var_53d1f22abed2d7bc.var_4864846e68915351 = spawnscriptable("ruby_scriptable_interact", utility::getStruct("megalaser_parts_interact", "targetname").origin, utility::getStruct("megalaser_parts_interact", "targetname").angles);
  level.var_53d1f22abed2d7bc.var_4864846e68915351 = interaction::function_2558ae94964fd952(level.var_53d1f22abed2d7bc.var_4864846e68915351, &function_7f0fae8c158847de);
  level.var_53d1f22abed2d7bc.var_4864846e68915351 interaction::function_316e9b54139e4683(&function_55d07d0249a680c2);
}

function private function_55d07d0249a680c2(usable, player) {
  if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/wwq_step_7_parts", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_7f0fae8c158847de(player) {
  level.var_53d1f22abed2d7bc.var_9e9630b22532eabd = utility::spawn_model("sat_zm_projector_laser_trap_battery", utility::getStruct("battery_insert", "targetname").origin, utility::getStruct("battery_insert", "targetname").angles);
  level.var_53d1f22abed2d7bc.var_205312413664b812 = utility::spawn_model("offhand_sat_zm_ufo_small_01_fxanim", utility::getStruct("drone_insert", "targetname").origin, utility::getStruct("drone_insert", "targetname").angles);
  playsoundatpos(utility::getStruct("battery_insert", "targetname").origin, #"hash_b410eb3153bce48b");
  level.var_53d1f22abed2d7bc.megalaser_interact = spawnscriptable("ruby_scriptable_interact", utility::getStruct("megalaser_interact", "targetname").origin, utility::getStruct("megalaser_interact", "targetname").angles);
  level.var_53d1f22abed2d7bc.megalaser_interact = interaction::function_2558ae94964fd952(level.var_53d1f22abed2d7bc.megalaser_interact, &function_37c015d306aa6209);
  level.var_53d1f22abed2d7bc.megalaser_interact interaction::function_316e9b54139e4683(&function_1ef72ac1ba5e87aa);
  level.var_53d1f22abed2d7bc.var_2c9ab4e8cbdf0a24 = utility::spawn_model("tag_origin", self.origin);
  function_af37f1cf8a3e9a22();
  self freescriptable();
}

function private function_1ef72ac1ba5e87aa(usable, player) {
  if(!player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/wwq_step_7_activate", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_37c015d306aa6209(params) {
  iprintlnbold("<dev string:x18e>");

  activateworldevent("we_lgt_laser_trap");
  level.var_d43e5f933178d434 setscriptablepartstate("fx", "megalaser_on");
  level.var_3d275f9882a97e05 setscriptablepartstate("fx", "megalaser_start");
  level.var_f301c0b95ea728e2[1].var_8cb293bbcf96b67[0].var_8622ed559ae149a4 setscriptablepartstate("base", "activate");
  level.var_53d1f22abed2d7bc.megalaser_interact function_7653c765b6c7b815();
  level.var_53d1f22abed2d7bc.var_12b8c6edf03c8465 = 1;
  zm_quest::function_5b5c737326035ea(2);
  var_c1589f0d75fd7e32 = utility::getStruct("megalaser_center", "targetname").origin;
  level thread function_fe2b2362b43c1c5(var_c1589f0d75fd7e32);
  level thread function_3839773166e3f987(var_c1589f0d75fd7e32);
  wait 40.5;

  iprintlnbold("<dev string:x1a6>");

  deactivateworldevent("we_lgt_laser_trap");
  level.var_d43e5f933178d434 setscriptablepartstate("fx", "off");
  level.var_3d275f9882a97e05 setscriptablepartstate("fx", "end");
  level.var_f301c0b95ea728e2[1].var_8cb293bbcf96b67[0].var_8622ed559ae149a4 setscriptablepartstate("base", "cooldown");
  level.var_53d1f22abed2d7bc.var_12b8c6edf03c8465 = 0;
  level notify(#"hash_570de63088a84169");

  if(level.var_53d1f22abed2d7bc.var_ed0b6e3a754977ce >= 39) {
    level utility::flag_set("wwq_step_7_complete");

    if(!zm_quest::function_b0a5181ebe7bb905()) {
      waitframe();
      level zm_quest::function_fb3af5600f6a9441(4, 1, #"ruby_wwq", #"electric_trap_progress");
    }

    level.var_53d1f22abed2d7bc.oscar thread function_2dfdc65b0a07a785("elec");

    foreach(zombie in getaiarrayinradius(var_c1589f0d75fd7e32, 400, "team_two_hundred")) {
      zombie thread function_aa922ceb1e4c4ea(15, 17);
    }

    foreach(zombie in getaiarrayinradius(var_c1589f0d75fd7e32, 1600, "team_two_hundred")) {
      if(zombie.kiastring == #"zombie_kia_mission_kill" && distance2d(zombie.origin, var_c1589f0d75fd7e32) > 400) {
        zombie kill();
      }
    }

    return;
  }

  level callback::add("on_round_start", &function_b8926011170d55e2);
  level.var_53d1f22abed2d7bc.var_95a8fed5b6fd9d47 = 1;
  playFXOnTag(utility::getfx("cooldown_smoke"), level.var_53d1f22abed2d7bc.var_2c9ab4e8cbdf0a24, "tag_origin");
  level zm_quest::function_fb3af5600f6a9441(3, 1, #"ruby_wwq", #"electric_trap_progress");
  function_af37f1cf8a3e9a22();
}

function private function_fe2b2362b43c1c5(var_c1589f0d75fd7e32) {
  level endon(#"game_ended");
  level endon(#"hash_570de63088a84169");
  var_e04d9cfdf75617a = 0;
  level.var_53d1f22abed2d7bc.var_ed0b6e3a754977ce = 0;

  while(level.var_53d1f22abed2d7bc.var_12b8c6edf03c8465) {
    if(isalive(level.var_53d1f22abed2d7bc.oscar)) {
      if(distance2dsquared(level.var_53d1f22abed2d7bc.oscar.origin, var_c1589f0d75fd7e32) < 160000) {
        if(var_e04d9cfdf75617a == 0) {
          var_e04d9cfdf75617a = 1;
          zm_quest::function_cd1f2fee4749fb0a(1, #"ruby_wwq", #"electric_trap_progress");
          zm_quest::function_c2af37f835cd840b(39, 1, #"ruby_wwq", #"electric_trap_progress");
        } else {
          zm_quest::function_9f49b2a045ece8ae(level.var_53d1f22abed2d7bc.var_ed0b6e3a754977ce, 1, #"ruby_wwq", #"electric_trap_progress");
          level.var_53d1f22abed2d7bc.var_ed0b6e3a754977ce += 0.25;
        }
      }
    }

    wait 0.25;
  }
}

function private function_3839773166e3f987(var_c1589f0d75fd7e32) {
  level endon(#"game_ended");
  level endon(#"hash_570de63088a84169");
  zombie_type = function_b3988325430ce242("zombie_base");
  var_37ac2951821817c4 = zone_spawner::function_20c574a6ba7cc5c6(["zone_planetarium", "zone_planetarium_hallway_01", "zone_planetarium_hallway_03"], zombie_type);

  while(level.var_53d1f22abed2d7bc.var_12b8c6edf03c8465) {
    var_621546103ea41273 = getaiarrayinradius(var_c1589f0d75fd7e32, 400, "team_two_hundred");

    for(i = 0; i < int(var_621546103ea41273.size / 4); i++) {
      var_fbf41305ee9474ec = utility::array_random(var_621546103ea41273);
      var_fbf41305ee9474ec thread function_aa922ceb1e4c4ea(1, 3);
    }

    if(isalive(level.var_53d1f22abed2d7bc.oscar)) {
      var_f229e374c6e20aa2 = getaiarrayinradius(var_c1589f0d75fd7e32, 1000, "team_two_hundred") ?? [];

      if(var_f229e374c6e20aa2.size < 6 + level.players.size && arraycontains(var_f229e374c6e20aa2, level.var_53d1f22abed2d7bc.oscar)) {
        var_9e37364c702ba134 = 6 + level.players.size - var_f229e374c6e20aa2.size;

        for(i = 0; i < minint(var_9e37364c702ba134, level.players.size + 1); i++) {
          function_16c90682b43cace7(zombie_type, utility::array_random(var_37ac2951821817c4));
        }
      }
    }

    wait 2;
  }
}

function private function_aa922ceb1e4c4ea(var_f1acc2b2d9cfea3f, var_f189d0b2d9a9c151) {
  self endon(#"death");
  level endon(#"game_ended");

  if(self.subclass != "zombie_galileo") {
    wait randomfloat(1);

    if(!isalive(self)) {
      return;
    }

    var_de8d5e310408f840 = randomfloatrange(var_f1acc2b2d9cfea3f, var_f189d0b2d9a9c151);
    namespace_f4f7019540228268::stun("deadwire", var_de8d5e310408f840, undefined, "shocked_on", undefined, "electrical");
    base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", zm_round_logic::function_c00961f92fc28240());
    namespace_7cd53dfa8f0a2c1b::wound(var_de8d5e310408f840, var_de8d5e310408f840, 0, 0, base_health * 0.04, 0.5);
    utility::function_7c10ea82c1e305b8("shocked", "shocked_on");
    wait var_de8d5e310408f840;

    if(isalive(self)) {
      utility::function_7c10ea82c1e305b8("shocked", "shocked_off");
    }
  }
}

function private function_b8926011170d55e2(params) {
  iprintlnbold("<dev string:x1c0>");

  level.var_53d1f22abed2d7bc.var_95a8fed5b6fd9d47 = 0;
  level.var_53d1f22abed2d7bc.megalaser_interact function_e203bba36cfb19d0();
  level.var_f301c0b95ea728e2[1].var_8cb293bbcf96b67[0].var_8622ed559ae149a4 setscriptablepartstate("base", "ready");
  stopFXOnTag(utility::getfx("cooldown_smoke"), level.var_53d1f22abed2d7bc.var_2c9ab4e8cbdf0a24, "tag_origin");
  function_af37f1cf8a3e9a22();
  level callback::remove("on_round_start", &function_b8926011170d55e2);
}

function private function_ad3ef189af8b4373(b_skipped, var_97787b06ac7d7c0f) {
  level callback::remove("on_round_start", &function_b8926011170d55e2);
  traps::function_477b6dafe486c6b0("laser_trap_switch", 0);
  level.var_53d1f22abed2d7bc.var_e5c94f867b9ccfd3++;
  level thread zm_quest::function_ad7936cf139a7fd7(7 + level.var_53d1f22abed2d7bc.var_e5c94f867b9ccfd3 * 2);

  if(isDefined(level.var_53d1f22abed2d7bc.var_2c9ab4e8cbdf0a24)) {
    level.var_53d1f22abed2d7bc.var_2c9ab4e8cbdf0a24 delete();
  }

  if(isDefined(level.var_53d1f22abed2d7bc.var_9e9630b22532eabd)) {
    level.var_53d1f22abed2d7bc.var_9e9630b22532eabd delete();
  }

  if(isDefined(level.var_53d1f22abed2d7bc.var_205312413664b812)) {
    level.var_53d1f22abed2d7bc.var_205312413664b812 delete();
  }

  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("wwq_step_7_complete");

    if(isDefined(level.var_53d1f22abed2d7bc.var_4864846e68915351)) {
      level.var_53d1f22abed2d7bc.var_4864846e68915351 freescriptable();
    }

    function_af37f1cf8a3e9a22();
  }
}

function private function_786a796ac43ea95b() {
  level endon(#"game_ended");
  utility::flag_wait_all("wwq_step_2_complete", "wwq_step_3_complete", "wwq_step_7_complete");
  magicbox::function_2e49cd8681e36211(0);

  if(!isDefined(level.var_53d1f22abed2d7bc.oscar)) {
    utility::flag_set("ruby_wwq_complete");
    utility::flag_set("wwq_oscar_gone");
  }
}

function private function_612d2be546d16155(params) {
  if(self.subclass === "zombie_galileo") {
    if(utility::flag("wwq_step_2_complete")) {
      self.aisettings.var_652102b804cce911 = 0;
      self.var_471cead65a38b788 = 1;
    }

    if(utility::flag("wwq_step_3_complete")) {
      self.aisettings.var_3dae55586fee0a61 = 0;
    }

    if(utility::flag("wwq_step_7_complete")) {
      self.aisettings.var_b11b8458c44f3024 = 0;
      self.var_91eefe62b94cf0c6 = 1;
    }

    if(self.var_104b92bfbd83cbbb != "zm_cleanup") {
      ai::function_38dbe69f03da5207(int(self.maxhealth * (2 + 0.5 * level.var_53d1f22abed2d7bc.var_e5c94f867b9ccfd3)));
      self.health = self.maxhealth;
    }

    if(isDefined(level.var_53d1f22abed2d7bc.var_42965453ccff4b8)) {
      switch (level.var_53d1f22abed2d7bc.var_42965453ccff4b8) {
        case #"hash_b107a5547c7543f3":
          dialogue::say("dx_zm_ruwn_rbyw_gali_rw1hbr", 1);
          break;
        case #"hash_47276d6c2f4cfd60":
          dialogue::say("dx_zm_ruwn_rbyw_gali_rw2rrtn", 1);
          break;
        case #"hash_7590cd03ed93bd30":
          dialogue::say("dx_zm_ruwn_rbyw_gali_rw3ptr", 1);
          break;
      }

      level.var_53d1f22abed2d7bc.var_42965453ccff4b8 = undefined;
    }

    level.var_53d1f22abed2d7bc.oscar = self;
    function_af37f1cf8a3e9a22();
  }
}

function private function_f12fd00a1031d504(params) {
  if(self.subclass === "zombie_galileo") {
    function_af37f1cf8a3e9a22();
  }
}

function private function_2dfdc65b0a07a785(var_fbfd49f3c5adf5b4) {
  zm_quest::function_317ab028e5aff982();
  level.var_53d1f22abed2d7bc.oscar namespace_1e78a1f1fee5e56b::function_b7fa26641ae94e30();
  level thread zm_utility::function_1d82e63812f9640a(self.origin, 600, 1, "heavy_1s", 0.3, 600, "heavy_1s", 0.3);
  thread function_bf33cb5a241f324f(var_fbfd49f3c5adf5b4);
  var_6704836566a2e713 = 6;

  if(utility::flag("wwq_step_2_complete") && utility::flag("wwq_step_3_complete") && utility::flag("wwq_step_7_complete")) {
    var_41f60341f17a4d5 = 1;
    var_6704836566a2e713 += 10;
  }

  foreach(player in level.players) {
    player thread function_c473ef2ca3032767(0.3, 1);

    if(distance2d(self.origin, player.origin) < 400) {
      player thread function_677fe9c5c769777b(var_6704836566a2e713);
    }
  }

  if(var_41f60341f17a4d5) {
    self.var_b2712afddb13f3a4 = 2;
    level callback::remove("on_zombie_ai_spawned", &function_612d2be546d16155);
    level callback::remove("on_zombie_ai_killed", &function_f12fd00a1031d504);
    wait 3;
    self function_68f2f6fd8a4ffcae(0, 2);
    function_af44ace8529b6ce9(self.origin);
    wait 1;
    function_af37f1cf8a3e9a22();
    wait 30;
    level utility::flag_set("wwq_oscar_gone");
  } else {
    level.var_53d1f22abed2d7bc.var_42965453ccff4b8 = var_fbfd49f3c5adf5b4;
    var_4bf237523633a0de = getaiarrayinradius(self.origin, 100);

    foreach(var_676a784e20a4627 in var_4bf237523633a0de) {
      if(var_676a784e20a4627.subclass == "zombie_galileo_drone") {
        var_676a784e20a4627.var_8e2942547fce40f1 = 1;
        var_676a784e20a4627 kill();
      }
    }

    self.var_b2712afddb13f3a4 = 1;
    wait 1.5;
  }

  level callback::callback("oscar_trap_success", {
    #oscar: self
  });
  namespace_1e78a1f1fee5e56b::function_84919f8f8db67077(utility::getStruct("oscar_retreat", "targetname").origin, 1);
  wait 2;
  self kill();
}

function private function_677fe9c5c769777b(var_18fba7946b7095fa) {
  val::set("oscar_flee", "ignoreme", 1);
  wait var_18fba7946b7095fa;
  val::reset_all("oscar_flee");
}

function private function_bf33cb5a241f324f(var_fbfd49f3c5adf5b4) {
  level endon(#"game_ended");
  var_16083aac51a14898 = getplayersinradius(self.origin, 700);

  if(var_16083aac51a14898.size > 0) {
    var_9339bbb1ae6d46bb = utility::array_random(var_16083aac51a14898);
    wait 3;

    switch (var_fbfd49f3c5adf5b4) {
      case #"hash_b107a5547c7543f3":
        var_9339bbb1ae6d46bb zm_vo::function_8c1a12974bd11f01(#"hash_e01cc1b6aae17f22", #"bc_flavor_player_positive");
        break;
      case #"hash_47276d6c2f4cfd60":
        var_9339bbb1ae6d46bb zm_vo::function_8c1a12974bd11f01(#"hash_3acb0a8af13d633b", #"bc_flavor_player_positive");
        break;
      case #"hash_7590cd03ed93bd30":
        var_9339bbb1ae6d46bb zm_vo::function_8c1a12974bd11f01(#"hash_b7ba4bd5f9a614bb", #"bc_flavor_player_positive");
        break;
    }
  }
}

function private function_af44ace8529b6ce9(location) {
  var_afdb8b8004a4da94 = getscriptbundle("itemspawnentry:zm_sat_item_weapon_ww_ruby");
  spawnoptions = common_item::function_f5dfaa3bbdf99a33(getclosestpointonnavmesh(location + anglesToForward(level.var_53d1f22abed2d7bc.oscar.angles) * 50), location + (0, 0, 38));
  spawnoptions.var_fd47e835523b473f = 1;
  spawnoptions.critical = 1;
  level.var_53d1f22abed2d7bc.wonder_weapon = item_weapon::function_b960bc85ea91de14(var_afdb8b8004a4da94, spawnoptions);
  level namespace_5b17cb78d88b124c::function_2c1c775b372991b0(0, undefined, undefined, undefined, [level.var_53d1f22abed2d7bc.wonder_weapon]);
  level.var_53d1f22abed2d7bc.wonder_weapon.var_ba4e68a561950eac = 1;
  level callback::add(#"hash_73183322369e0f9c", &function_424373572bd861ac);
}

function private function_424373572bd861ac(params) {
  if(issubstr(params.item.customweaponname, "ww_ruby") && params.loot_source != "magicbox") {
    level callback::remove(#"hash_73183322369e0f9c", &function_424373572bd861ac);
    utility::flag_set("ruby_wwq_complete");

    foreach(player in level.players) {
      player utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_ruby_artifact_2");
    }

    if(zm_quest::function_b0a5181ebe7bb905()) {
      zm_quest::function_fb3af5600f6a9441(4, 1, #"hash_6096668f62f32a2e", #"grab_ww");
      zm_quest::function_5b5c737326035ea(0);
    }

    zm_vo::function_8c1a12974bd11f01(#"hash_a5a63e7faf9798de", #"bc_flavor_player_positive");
  }
}

function private function_d3fce780a8c0a776(item, spawn_pos, end_pos, var_f2934570fab148aa) {
  waitframe();

  if(isDefined(end_pos)) {
    spawnoptions = common_item::function_f5dfaa3bbdf99a33(end_pos, spawn_pos);
  } else {
    spawnoptions = common_item::function_65c7b093a7001815(spawn_pos, (0, 200, 0));
  }

  spawnoptions.var_fd47e835523b473f = 1;
  spawnoptions.critical = 1;
  var_7e03606c14a6558a = common_item::items_spawnitemfromscriptable(item, 1, spawnoptions);
  level.var_53d1f22abed2d7bc.items[item] = var_7e03606c14a6558a;

  if(isDefined(var_f2934570fab148aa)) {
    wait 300;

    if(isDefined(var_7e03606c14a6558a)) {
      var_7e03606c14a6558a thread[[var_f2934570fab148aa]]();
    }
  }
}

function private function_f50c14c277e59d6e(params) {
  switch (params.bundle.scriptable) {
    case % "ruby_wwq_abs_zero_fragment_scriptable":
      level.var_53d1f22abed2d7bc.var_82d0405caaf0f78f++;
      zm_quest::function_b57dfe9625966b0b(#"ruby_ww", 0, #"ice_fragment", level.var_53d1f22abed2d7bc.var_82d0405caaf0f78f);
      zm_quest::function_55fa563df88a2834(#"ruby_ww", #"ice_fragment", level.var_53d1f22abed2d7bc.var_82d0405caaf0f78f, params.player);
      zm_quest::function_4eefe6de31f5ddab(#"ruby_wwq", #"ice_fragment", level.var_53d1f22abed2d7bc.var_82d0405caaf0f78f);

      if(level.var_53d1f22abed2d7bc.var_82d0405caaf0f78f == 1) {
        level thread battlechatter_mp::trysaylocalsound(params.player, #"hash_5212ed7ec42f115a");
      }

      if(zm_quest::function_b0a5181ebe7bb905()) {
        level zm_quest::function_9f49b2a045ece8ae(level.var_53d1f22abed2d7bc.var_82d0405caaf0f78f, 1, #"hash_6096668f62f32a2e", #"hash_9c16327689b65d14");
      }

      if(level.var_53d1f22abed2d7bc.var_82d0405caaf0f78f >= 3) {
        function_af37f1cf8a3e9a22();
      }

      break;
    case % "ruby_wwq_wiring_scriptable":
      zm_quest::function_b57dfe9625966b0b(#"ruby_ww", 0, #"wiring", 1);
      zm_quest::function_55fa563df88a2834(#"ruby_ww", #"wiring", 1, params.player);
      zm_quest::function_4eefe6de31f5ddab(#"ruby_wwq", #"wiring", 1);
      level thread battlechatter_mp::trysaylocalsound(params.player, #"bc_flavor_player_positive");
      level utility::flag_set("wwq_step_4_complete");
      break;
    case % "ruby_wwq_battery_scriptable":
      zm_quest::function_b57dfe9625966b0b(#"ruby_ww", 0, #"battery", 1);
      zm_quest::function_55fa563df88a2834(#"ruby_ww", #"battery", 1, params.player);
      zm_quest::function_4eefe6de31f5ddab(#"ruby_wwq", #"battery", 1);
      level thread battlechatter_mp::trysaylocalsound(params.player, #"bc_flavor_player_positive");
      level utility::flag_set("wwq_step_5_complete");
      break;
    case % "ruby_wwq_drone_scriptable":
      zm_quest::function_b57dfe9625966b0b(#"ruby_ww", 0, #"drone", 1);
      zm_quest::function_55fa563df88a2834(#"ruby_ww", #"drone", 1, params.player);
      zm_quest::function_4eefe6de31f5ddab(#"ruby_wwq", #"drone", 1);
      level thread battlechatter_mp::trysaylocalsound(params.player, #"hash_5212ed7ec42f115a");
      level utility::flag_set("wwq_step_6_complete");

      foreach(player in level.players) {
        player utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_ruby_artifact_1");
      }

      break;
  }
}

function private function_16c90682b43cace7(zombie_type, s_spawn, var_c431b33916b5c427) {
  zombie = agent_manager::spawn_agent(zombie_type, s_spawn.origin, s_spawn.angles, "team_two_hundred");

  if(!isDefined(var_c431b33916b5c427)) {
    var_c431b33916b5c427 = zm_round_logic::function_c00961f92fc28240();
  }

  if(isDefined(zombie)) {
    zombie utility::function_7c10ea82c1e305b8("base", "base_purple_eyes");
    zombie.no_powerups = 1;
    zombie zombie_utils::function_b9f07a39b299f9d6(var_c431b33916b5c427);
    zombie.var_772c1d46c61305f8 = 1;
    zombie.var_825b17c932865df = 1;
    zombie.var_15598d8e493afe88 = 1;
    zombie.ignore_enemy_count = 1;
    zombie.var_1dee334bf7b8a2d9 = 1;
    zombie.var_5a9c952260ab1cf = 1;
    zombie.var_f7fb30c6fe83c8e3 = 1;
    zombie.kiastring = #"zombie_kia_mission_kill";
    zombie thread agent_spawner::function_ce10e453e7f7bb8e(s_spawn);
    zombie zombie_utils::function_a8ce00e0448cb6f0(level.gametypebundle.var_25934546ad2751f3 && level.gametypebundle.var_ed84de94958fe6c0 && ("sprint" == "super_sprint" || "sprint" == "sprint") ? "run" : level.gametypebundle.var_25934546ad2751f3 && "sprint" == "super_sprint" ? "sprint" : level.gametypebundle.var_ed84de94958fe6c0 && "sprint" == "sprint" ? "run" : "sprint", "default", 6);
  }

  return zombie;
}

function private function_c473ef2ca3032767(fade_out_time, fade_in_time, var_280fc6a5f41ac78 = "white") {
  hud_util::fade_out(fade_out_time, var_280fc6a5f41ac78);
  hud_util::fade_in(fade_in_time, var_280fc6a5f41ac78);
}

function private function_433c32532761fa5e() {
  devgui::function_9082edeb5db93280("<dev string:x1d8>");
  devgui::function_cd4e263c1f3018ae("<dev string:x1f1>", "<dev string:x203>", &function_3823514641479f54, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x215>", "<dev string:x222>", &function_afbcbbe64f27d141, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x22c>", "<dev string:x23d>", &function_3f17c54f52b4a36c, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x248>", "<dev string:x25a>", &function_cff5403e4f690114, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_3823514641479f54(params) {
  level.var_53d1f22abed2d7bc.var_e8979f64de7b469a = 3;
  level.var_53d1f22abed2d7bc.var_82d0405caaf0f78f = 3;
  zm_quest::function_b57dfe9625966b0b(#"ruby_ww", 0, #"ice_fragment", 3);
  zm_quest::function_4eefe6de31f5ddab(#"ruby_wwq", #"ice_fragment", 3);
  function_af37f1cf8a3e9a22();
}

function private function_afbcbbe64f27d141(params) {
  var_b02e3c4fc7b60ecd = getclosestpointonnavmesh(level.var_53d1f22abed2d7bc.aberrant_lamp.origin);
  level.players[0] setOrigin(var_b02e3c4fc7b60ecd);
}

function private function_3f17c54f52b4a36c(params) {
  if(isalive(level.var_53d1f22abed2d7bc.oscar)) {
    level.var_53d1f22abed2d7bc.oscar.origin = level.players[0].origin;
    return;
  }

  iprintln("<dev string:x26c>");
}

function private function_cff5403e4f690114(params) {
  foreach(step in level.var_53d1f22abed2d7bc.steps) {
    level zm_quest::function_e65609834444650c(step, 0);
  }

  utility::flag_set("<dev string:x288>");
  utility::flag_set("<dev string:x29a>");
}

# /