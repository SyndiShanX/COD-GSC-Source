/*************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis_boss_fight.gsc
*************************************************************************/

#using scripts\mp\overlord.gsc;
#using script_16ea1b94f0f381b3;
#using script_1c64a2d2dbfae714;
#using scripts\mp\zm\zm.gsc;
#using script_1d947a67914036d6;
#using scripts\mp\zm\systems\time_travel.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\crafting_table.gsc;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\zm\systems\zm_fasttravel_core.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\augments\zombie_augments.gsc;
#using script_292c039f763f4b94;
#using script_2c0d2bdaac4d051d;
#using scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis_boss_fight_twins.gsc;
#using scripts\mp\zm\systems\zm_armor.gsc;
#using scripts\mp\currency.gsc;
#using script_3b63a3e0026b877b;
#using scripts\mp\zm\zm_utility.gsc;
#using script_3ee737e622a49ddb;
#using script_4478f81b31480314;
#using scripts\mp\arsenal.gsc;
#using script_4739bc1bf6db3b96;
#using script_480bb8d22e030f14;
#using script_49e4a4c208f44b76;
#using scripts\mp\perk_machines.gsc;
#using scripts\mp\magicbox.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\pack_a_punch.gsc;
#using script_4f9ce8d249a99f4a;
#using script_50711a6f06e7b3a3;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using scripts\mp\ammo_cache.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using script_6995a3eb7d571a9f;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_6c3d015c4415b878;
#using scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis_radiation_cloud.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using script_747a3e7e01d497c7;
#using script_7573db1b78c0c729;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zm_exfil_sat.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis.gsc;
#using scripts\mp\wallbuy.gsc;
#using script_9b5f893c39bde3a;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\mp\zm\systems\zm_lighting_visionset.gsc;
#using script_d661692006989e6;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\powerups;
#using scripts\common\scene;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\armor;
#using scripts\mp\compass;
#using scripts\mp\equipment;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\playerlogic;

#namespace namespace_cace12b3d18a26e6;

function private autoexec __init__system__() {
  system::register(#"mantis_boss_fight", undefined, &pre_init, &function_92ee9a72d6e663b5);
}

function pre_init() {
  level._effect["dark_heart_cloud_vfx"] = loadfxasset("vfx_sat_levels_zm_mantis_boss_ff_cloud");
  level._effect["dark_heart_cloud_fade_out_vfx"] = loadfxasset("vfx_sat_levels_zm_mantis_boss_ff_cloud_fade_out");
  level._effect["dark_heart_shield_vfx"] = loadfxasset("vfx_sat_gameplay_zm_ai_galileo_shield");
  level._effect["dark_heart_shield_damaged_vfx"] = loadfxasset("vfx_sat_gameplay_zm_ai_galileo_shield_damaged");
  level._effect["dark_energy_default_beam"] = loadfxasset("vfx_sat_gameplay_zm_ai_aeon_tethers_beam");
  level._effect["dark_energy_activate_beam"] = loadfxasset("vfx_sat_gameplay_zm_ai_aeon_tethers_beam_activate");
  level._effect["musical_item_charged_vfx"] = loadfxasset("vfx_t10_gameplay_zm_resonator_elec_ball");
  level._effect["twins_shield_idle"] = loadfxasset("vfx_t10_levels_zm_topaz_limq_hvt_shield_start_light");
  level._effect["twins_shield_dmg"] = loadfxasset("vfx_sat_gameplay_aeon_twins_shield_zm_impact");
  level._effect["twins_shield_expo"] = loadfxasset("vfx_t10_levels_zm_topaz_limq_hvt_shield_break_light");
  level._effect["empowered_ai_beam"] = loadfxasset("vfx_sat_levels_zm_mantis_wwq_zombie_tether_beam");
  level._effect["empowered_ai_tornado"] = loadfxasset("vfx_sat_gameplay_zm_ai_aeon_flame_tornado");
  level._effect["empowered_ai_tornado_spawn"] = loadfxasset("vfx_sat_gameplay_zm_ai_aeon_flame_tornado_spawn");
  level._effect["empowered_ai_aura"] = loadfxasset("vfx_sat_levels_zm_mantis_wwq_zombie_tether_torso");
  level._effect["cyst_tether_beam"] = loadfxasset("vfx_sat_mantis_loot_cyst_tether_beam");
  level._effect["aeon_ball_hit_impact_heart"] = loadfxasset("vfx_sat_gameplay_aeon_ball_hit_impact_heart");
  scene::add_scene_func("sat_cin_zm_vig_plr_dth_drk_hrt", &function_4c5fef7fc72ae65a, "callback_play");
  scene::add_scene_func("sat_cin_zm_vig_plr_dth_drk_hrt", &function_db017c5415354548, "callback_done");
}

function function_92ee9a72d6e663b5() {
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_130703a175f70ccd", &function_e83b11eb8fabc062);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_7d1b4b7b23fd890d", &function_e83b11eb8fabc062);
  level.var_d61ad599a05754c7 = utility::getStruct("dark_heart", "targetname");
  function_aab4b169152f5aa();
  level callback::add("aeon_death_explosion", &function_ebeb87a0598ed2c2);

  if(!callback::exists(#"player_spawned", &on_player_spawned)) {
    level callback::add(#"player_spawned", &on_player_spawned);
  }

  function_6a90a91d05624680();
}

function start_boss_fight(params) {
  level endon(#"game_ended");
  function_9ed41066e44473e();
  var_a36292f447818455 = getnoentvolumearray("noent_volume_minimap", #classname);

  foreach(player in level.players) {
    minimap_image = "compass_map_zm_sat_mantis_floor_3";
    self.var_960f006bd6996332 = {
      #var_5997d48f8014791d: var_a36292f447818455[1], #var_6a81629284ab12f4: minimap_image
    };
    compass::setupminimap(minimap_image, undefined, undefined, var_a36292f447818455[1]);
    player setsoundsubmix("sat_zm_mantis_boss");
    player.var_7ab4c9acb317c405 = utility::getStruct("final_teleport_pos", "targetname").origin;
  }

  if(!utility::flag("start_boss_fight")) {
    utility::flag_set("start_boss_fight");
  }

  function_213ac91cf90bae85();
  zm_lighting_visionset::function_48532c8b58f4b0b3();
  level notify(#"hash_15b37960176646dd");
  utility::flag_set("disable_special_round_visionset");
  level.var_d61ad599a05754c7.var_d3d0d862358049c3 = spawnscriptable(%"sat_zm_mantis_boss_cloud", level.var_d61ad599a05754c7.origin);
  activateworldevent("we_vfx_nuke_town_future_boss_fight_area");
  deactivateworldevent("we_lgt_truck_future", 1);
  level thread zm_quest::function_97dffdc4f7e787fe(1, undefined, undefined, undefined, 0, 1, 0);
  function_8b15006049502df0();
  zm_sat_mantis::function_ae0561e420148611();
  zm_sat_mantis::function_97f071991b379f23();
  level thread zm_round_spawning::function_b1aacaee86092345(1, "mantis_boss_fight");
  function_199554ef8113dca1();

  if(getdvarint(@ "hash_febdbb4cb19936b2", 0) > 0) {
    level thread function_d1ae908624012179();
  }

  level.players[0] utility::waittill_notify_or_timeout("fasttravel_finished", 10);
  wait 2;
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"boss_start");
  level thread function_eb01f6136d951686();
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd = agent_manager::spawn_agent("zombie_aeon", level.var_d61ad599a05754c7.origin + (0, 0, 300), (0, 0, 0), zm_utility::function_bd2c15d9f0354e97());
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd playSound(#"vox_ai_aeon_vocal_intro");

  if(!level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd) {
    return;
  }

  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd callback::add(#"on_ai_killed", &function_462e8bdd6281a400);

  if(level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd zombie_utils::function_4bf8f8029470b1a() < function_b80976b7930587b4()) {
    level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd zombie_utils::function_b9f07a39b299f9d6(function_b80976b7930587b4());
  }

  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd.targetname = "dark_heart_boss";
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd.var_1f6335e27ced5dca = 1;
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd.var_5c002aff00d1b4ea = function_32ec661281f1622f();
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd.var_f83db376611adf7d = function_c4f4abcd0b650f8a();
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd zombie_aeon::function_2c0c6af12178f3c1(level.var_d61ad599a05754c7.origin + (0, 0, getdvarfloat(@ "hash_611134735972432f", -375)));
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd zombie_aeon::function_3a2847d85d4fa60d(level.var_d61ad599a05754c7.origin + (0, 0, getdvarfloat(@ "hash_3c1992b0e975fc3b", -300)));
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd zombie_aeon::function_71b88f65f500bd75(level.var_d61ad599a05754c7.origin + (0, 0, getdvarfloat(@ "hash_eba944342dc0b695", -375)));
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd thread function_92dfa2f6bc9a3a8();

  if(getdvarint(@ "hash_191b6dd4228fa507", 1) > 0) {
    level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd thread function_d3999cfbe98b40b4();
  }

  foreach(player in level.players) {
    player namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
  }

  namespace_de57904b5fe72d7d::function_b6071d0f69a1b445(level.var_d61ad599a05754c7.origin, level.var_d61ad599a05754c7.var_dd5147eb36a3795b);
  wait getdvarfloat(@ "hash_a0c1d695e6bad24f", 8);
  function_6b01801b08f66717();
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd thread namespace_83b3fe93c7a4b9b4::function_66e81c3fd801351d();
  waitframe();
  function_9cc2b48802345520();
  waitframe();
  function_9cc2b48802345520();
  level thread function_7a78d2ed3939a2e9();
  utility::callsharedfunc(#"zm_laststand", #"hash_7f936b8cb61507e7", level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd.subclass);
  level.var_9c0d12c8f8edeb3d = "sat_cin_zm_vig_plr_dth_drk_hrt";
  level.var_528647642745abab = utility::getStruct("sat_cin_zm_vig_plr_dth_drk_hrt", "targetname");
  level thread zm_quest::function_d5ef98341fd6a057([#"hash_a2930ec6cb893fb5", #"hash_a2930bc6cb893a9c", #"hash_a2930cc6cb893c4f", #"hash_a29309c6cb893736"]);
  level thread function_d55d67950127527f();
  level thread function_72b1eb65d3d1fda9();
  level thread function_279b889e364dad0d();
  level thread function_f8534495c90f25bb();
  level thread function_ff0253f22edf0d9a();
  level thread function_2740e3d5aa98d37d();

  if(!callback::exists(#"player_damaged", &function_d22fb7443c607c54)) {
    level callback::add(#"player_damaged", &function_d22fb7443c607c54);
  }

  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd waittill(#"death");
}

function private function_213ac91cf90bae85() {
  foreach(index, var_576d220b01160c72 in level.var_d61ad599a05754c7.var_dd5147eb36a3795b) {
    var_576d220b01160c72 thread namespace_a2abfdbbd7a98995::function_8f23de20cdf8d331(index);
  }
}

function function_d55d67950127527f() {
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd endon(#"death");
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd utility::ent_flag_wait("scar_exposed");
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd utility::function_adae3a467e19ce3("scar_exposed");
  wait 2;
  level thread zm_quest::function_841ccde84941aafa([#"hash_94617c3abb70226b"]);
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd utility::ent_flag_wait("scar_exposed");
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd utility::function_adae3a467e19ce3("scar_exposed");
  wait 2;
  zm_quest::function_841ccde84941aafa([#"hash_94617d3abb70241e"]);
}

function function_72b1eb65d3d1fda9() {
  var_c8de8ba475fc1ca3 = 45000;
  var_ed984f474b1be2f3 = 90000;
  var_e1fca5af87a7a98c = undefined;
  var_66ba259d593ffb88 = undefined;
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd endon(#"death");
  wait 6;

  while(true) {
    var_ced2dcf86077f1f0 = undefined;
    var_461bcdb2a9183d44 = undefined;
    level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd waittill(#"hash_a628d3786516c7ae", n_damage, attacker, var_4363d229cc4e663);

    if(n_damage == 0 && isPlayer(attacker) && !attacker.var_ced2dcf86077f1f0 && !zm_quest::function_94cf3a4f8da2b1b7() && (!isDefined(var_e1fca5af87a7a98c) || gettime() > var_e1fca5af87a7a98c + var_c8de8ba475fc1ca3)) {
      utility::flag_set("boss_fight_damage_vo_playing");
      wait 1;

      if(isPlayer(attacker)) {
        var_ced2dcf86077f1f0 = attacker zm_vo::function_8c1a12974bd11f01(#"boss_invulnerable", #"bc_flavor_player_negative");

        if(isPlayer(attacker)) {
          attacker.var_ced2dcf86077f1f0 = var_ced2dcf86077f1f0;
        }
      }

      if(var_ced2dcf86077f1f0) {
        var_e1fca5af87a7a98c = gettime();
      }

      continue;
    }

    if(var_4363d229cc4e663 && isPlayer(attacker) && !zm_quest::function_94cf3a4f8da2b1b7() && (!isDefined(var_66ba259d593ffb88) || gettime() > var_66ba259d593ffb88 + var_ed984f474b1be2f3)) {
      wait 1;

      if(isPlayer(attacker)) {
        var_461bcdb2a9183d44 = attacker zm_vo::function_8c1a12974bd11f01(#"hash_9c55697e84cc4df7", #"bc_flavor_player_positive");

        if(isPlayer(attacker)) {
          attacker.var_461bcdb2a9183d44 = var_461bcdb2a9183d44;
        }
      }

      if(var_461bcdb2a9183d44) {
        var_66ba259d593ffb88 = gettime();
      }
    }
  }
}

function function_279b889e364dad0d() {
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd endon(#"death");
  level waittill(#"hash_810948727828101d");
  a_alive_players = utility::get_alive_players(0);
  player = utility::array_random(a_alive_players);

  if(isPlayer(player)) {
    player thread zm_vo::function_8c1a12974bd11f01(#"hash_b85c3f95cb56d425", #"bc_flavor_player_positive", undefined, 1);
  }

  var_92d01eb9d5c0b03e = [#"hash_6b6298a75323ec44", #"hash_6b629ba75323f15d", #"hash_6b629aa75323efaa", #"hash_6b6295a75323e72b"];
  var_61f9dce5f8d8ccde = [#"hash_8f607003085cbad8", #"hash_8f607303085cbff1", #"hash_8f607203085cbe3e", #"hash_8f607503085cc357"];
  var_2d53e0892b387af4 = undefined;
  var_4b8f77c02b3b6200 = undefined;
  var_685e16c7e802c6b1 = 30000;
  var_92045e5c43b63df5 = 30000;

  while(true) {
    level waittill(#"hash_721d7ff7de674b6d");

    if(var_92d01eb9d5c0b03e.size && (!isDefined(var_2d53e0892b387af4) || gettime() > var_2d53e0892b387af4 + var_685e16c7e802c6b1)) {
      var_cb32765d0d4dcda9 = utility::array_random(var_92d01eb9d5c0b03e);
      var_92d01eb9d5c0b03e = arrayremove(var_92d01eb9d5c0b03e, var_cb32765d0d4dcda9);
      level thread zm_quest::function_d5ef98341fd6a057([var_cb32765d0d4dcda9]);
      var_2d53e0892b387af4 = gettime();
    }

    msg = level utility::waittill_any_return("boss_fight_defend_fail", "boss_fight_instrument_defend_success", "twins_shield_75_percent_health");

    if(msg == "twins_shield_75_percent_health" && var_61f9dce5f8d8ccde.size && (!isDefined(var_4b8f77c02b3b6200) || gettime() > var_4b8f77c02b3b6200 + var_92045e5c43b63df5)) {
      var_482c521e2b8daa1d = utility::array_random(var_61f9dce5f8d8ccde);
      var_61f9dce5f8d8ccde = arrayremove(var_61f9dce5f8d8ccde, var_482c521e2b8daa1d);
      level thread zm_quest::function_d5ef98341fd6a057([var_482c521e2b8daa1d]);
      var_4b8f77c02b3b6200 = gettime();
    }
  }
}

function function_f8534495c90f25bb() {
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd endon(#"death");
  var_d87deead03a3576 = 0;
  var_a0e7b46c4a113f52 = undefined;
  var_5be148743fd629b1 = undefined;
  var_c328a7c9ab83e533 = 30000;
  var_e0adeed92bfd42db = [#"hash_30401ea35f2fb4a2", #"hash_30401da35f2fb2ef", #"hash_30401ca35f2fb13c", #"hash_30401ba35f2faf89"];

  while(true) {
    msg = level utility::waittill_any_return("boss_fight_instrument_defend_success", "boss_fight_defend_fail", "boss_fight_phase3_release_musical_items");

    switch (msg) {
      case #"hash_46d98e7b55badb4c":
        var_d87deead03a3576++;

        if(var_d87deead03a3576 == 1) {
          level thread zm_quest::function_d5ef98341fd6a057([#"hash_cc0df4439f65e689", #"hash_cc0df1439f65e170", #"hash_cc0df2439f65e323", #"hash_cc0df7439f65eba2"]);
        } else if(var_d87deead03a3576 == 3) {
          level thread zm_quest::function_d5ef98341fd6a057([#"hash_6ac76bab21f1cf3", #"hash_6ac77bab21f1ea6", #"hash_6ac78bab21f2059", #"hash_6ac79bab21f220c"]);
        }

        break;
      case #"hash_bd28799f7e27fa73":
        if(var_e0adeed92bfd42db.size && (!isDefined(var_a0e7b46c4a113f52) || gettime() > var_a0e7b46c4a113f52 + var_c328a7c9ab83e533)) {
          var_3e38cbd9af6cfa2f = utility::array_random(var_e0adeed92bfd42db);
          var_e0adeed92bfd42db = arrayremove(var_e0adeed92bfd42db, var_3e38cbd9af6cfa2f);
          level thread zm_quest::function_d5ef98341fd6a057([var_3e38cbd9af6cfa2f]);
          var_a0e7b46c4a113f52 = gettime();
        }

        break;
      case #"hash_d1a0e162d5a064fa":
        if(!isDefined(var_5be148743fd629b1) || gettime() > var_5be148743fd629b1 + var_c328a7c9ab83e533) {
          a_players = utility::get_alive_players(0);
          player = utility::array_random(a_players);
          player thread zm_vo::function_8c1a12974bd11f01(#"hash_230bc8ab0cfdb9af", #"bc_flavor_player_positive", undefined, 1);
          var_5be148743fd629b1 = gettime();
        }

        break;
    }
  }
}

function function_2740e3d5aa98d37d() {
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd endon(#"death");
  var_64bb4229e38df4a6 = 30;

  while(true) {
    level waittill(#"hash_49a826a8a8eb3ea2", params);

    if(isPlayer(params.attacker)) {
      wait 1;
      var_db75d3de862ce072 = params.attacker zm_vo::function_8c1a12974bd11f01(#"hash_ff71e9ddcd2ae95b");

      if(var_db75d3de862ce072) {
        wait var_64bb4229e38df4a6;
      }
    }
  }
}

function function_d22fb7443c607c54(params) {
  var_64bb4229e38df4a6 = 60;

  if(!utility::flag("flame_tornado_damage_vo") && isDefined(level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd.var_5882e5e64b6302a7) && isDefined(params.einflictor) && arraycontains(level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd.var_5882e5e64b6302a7, params.einflictor)) {
    utility::flag_set("flame_tornado_damage_vo");
    wait 0.5;

    if(isPlayer(self)) {
      var_db75d3de862ce072 = zm_vo::function_8c1a12974bd11f01(#"boss_flame_tornado", #"bc_flavor_player_negative", undefined, 1);
    }

    if(var_db75d3de862ce072) {
      wait var_64bb4229e38df4a6;
      utility::flag_clear("flame_tornado_damage_vo");
      return;
    }

    utility::flag_clear("flame_tornado_damage_vo");
  }
}

function function_ff0253f22edf0d9a() {
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd endon(#"death");
  var_ea6bac88f1e89e1c = [#"hash_3db503046d83b3da", #"hash_3db502046d83b227", #"hash_3db501046d83b074", #"hash_3db500046d83aec1"];
  var_8d070faea3fb047d = undefined;
  var_c328a7c9ab83e533 = 30000;

  while(true) {
    level waittill(#"hash_c7c160a672d4726a");

    if(var_ea6bac88f1e89e1c.size && (!isDefined(var_8d070faea3fb047d) || gettime() > var_8d070faea3fb047d + var_c328a7c9ab83e533)) {
      var_8d668cbb8ad34540 = utility::array_random(var_ea6bac88f1e89e1c);
      var_ea6bac88f1e89e1c = arrayremove(var_ea6bac88f1e89e1c, var_8d668cbb8ad34540);
      level thread zm_quest::function_d5ef98341fd6a057([var_8d668cbb8ad34540]);
      var_8d070faea3fb047d = gettime();
    }
  }
}

function function_c491f976f5a0c24e(var_1d0b08fe550caf30) {
  wait 0.5;
  zm_quest::function_841ccde84941aafa([#"warden_zero_health"]);

  if(!isPlayer(var_1d0b08fe550caf30)) {
    a_alive_players = utility::get_alive_players(0);
    var_1d0b08fe550caf30 = utility::array_random(a_alive_players);
  }

  if(isPlayer(var_1d0b08fe550caf30)) {
    var_1d0b08fe550caf30 zm_vo::function_8c1a12974bd11f01(#"boss_defeated");
  }

  utility::flag_set("boss_fight_vo_done");
}

function function_4c5fef7fc72ae65a() {
  if(level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd) {
    level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd unlink();
    level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd.var_66127c9c960b6878 = 1;
  }

  if(!utility::flag("start_boss_fight")) {
    activateworldevent("we_vfx_nuke_town_future_boss_fight_area");
    deactivateworldevent("we_lgt_truck_future", 1);
    function_8b15006049502df0(1);
    zm_sat_mantis::function_ae0561e420148611();
    zm_sat_mantis::function_97f071991b379f23(0);
  }
}

function function_db017c5415354548() {
  if(level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd) {
    level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd.var_66127c9c960b6878 = undefined;

    if(level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd.mover) {
      level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd linktoblendtotag(level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd.mover, "tag_origin");
    }
  }

  if(!utility::flag("start_boss_fight")) {
    deactivateworldevent("we_vfx_nuke_town_future_boss_fight_area");
    activateworldevent("we_lgt_truck_future", 1);
    function_8b15006049502df0(0);
    zm_sat_mantis::function_a15e37d395e34804();
    zm_sat_mantis::function_97f071991b379f23(1);
  }
}

function private function_92dfa2f6bc9a3a8() {
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd endon(#"death");

  while(true) {
    level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd zombie_aeon::function_2c0c6af12178f3c1(level.var_d61ad599a05754c7.origin + (0, 0, getdvarfloat(@ "hash_611134735972432f", -375)));
    level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd zombie_aeon::function_3a2847d85d4fa60d(level.var_d61ad599a05754c7.origin + (0, 0, getdvarfloat(@ "hash_3c1992b0e975fc3b", -300)));
    level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd zombie_aeon::function_71b88f65f500bd75(level.var_d61ad599a05754c7.origin + (0, 0, getdvarfloat(@ "hash_eba944342dc0b695", -375)));
    waitframe();
  }
}

function private function_35cbed5ec70ac10e() {
  self endon(#"hash_fe42b70a485ecf86");
  self endon(#"death");
  var_da3a1cbbe694b617 = getdvarfloat(@ "hash_4c91c0e14db4e000", 660);

  while(true) {
    wait var_da3a1cbbe694b617;
    zombie_aeon::function_7059b85a384fcc35();
  }
}

function function_8b15006049502df0(b_hide = 1) {
  if(b_hide == level.var_87bccbaa031f150f) {
    return;
  }

  level.var_87bccbaa031f150f = b_hide;
  destructible::function_ab266a9164f6c8f6(b_hide);

  if(!isDefined(level.var_d61ad599a05754c7)) {
    level.var_d61ad599a05754c7 = utility::getStruct("dark_heart", "targetname");
  }

  if(!isDefined(level.var_d61ad599a05754c7.var_56914f94720cd6f)) {
    level.var_d61ad599a05754c7.var_56914f94720cd6f = [];
  }

  if(b_hide) {
    zm_sat_mantis::function_601b968c34f35caf(1);
    level.var_d88cef28da748af0 = [];
    level.var_d88cef28da748af0 = arraycombine(level.var_d88cef28da748af0, zone_manager::function_f9e008bb6267b256("house1"));
    level.var_d88cef28da748af0 = arraycombine(level.var_d88cef28da748af0, zone_manager::function_f9e008bb6267b256("house2"));

    foreach(s_magic_box in level.var_1bbb5557537e2c0c) {
      level.var_70c5979783790e1b = 1;

      if(s_magic_box.mdl_magicbox callback::exists(#"on_ping", &magicbox::function_13762399e2ab283f)) {
        s_magic_box.mdl_magicbox callback::remove(#"on_ping", &magicbox::function_13762399e2ab283f);
      }

      s_magic_box magicbox::hide_magicbox(1);

      if(isDefined(s_magic_box.mdl_magicbox)) {
        if(isent(s_magic_box.mdl_magicbox)) {
          s_magic_box.mdl_magicbox delete();
        } else {
          s_magic_box.mdl_magicbox freescriptable();
        }
      }

      if(!isDefined(level.var_d61ad599a05754c7.var_56914f94720cd6f["magic_box"])) {
        level.var_d61ad599a05754c7.var_56914f94720cd6f["magic_box"] = [];
      }

      level.var_d61ad599a05754c7.var_56914f94720cd6f["magic_box"][level.var_d61ad599a05754c7.var_56914f94720cd6f["magic_box"].size] = s_magic_box;
    }

    foreach(s_perk_machine in level.var_2ad433898c7f6057) {
      if(!isDefined(s_perk_machine.var_b69810c6c14b1634)) {
        continue;
      }

      if(isDefined(s_perk_machine.var_b69810c6c14b1634.var_5f3364830d0296e0)) {
        s_perk_machine.var_b69810c6c14b1634.var_5f3364830d0296e0 delete();
      }

      if(isent(s_perk_machine.var_b69810c6c14b1634)) {
        s_perk_machine.var_b69810c6c14b1634.interact delete();
      }

      if(isent(s_perk_machine.var_b69810c6c14b1634)) {
        s_perk_machine.var_b69810c6c14b1634 delete();
      } else if(s_perk_machine.var_b69810c6c14b1634) {
        s_perk_machine.var_b69810c6c14b1634 freescriptable();
      }

      level notify(s_perk_machine.script_noteworthy + "_power_thread_end");

      if(!isDefined(level.var_d61ad599a05754c7.var_56914f94720cd6f["perk_machine"])) {
        level.var_d61ad599a05754c7.var_56914f94720cd6f["perk_machine"] = [];
      }

      level.var_d61ad599a05754c7.var_56914f94720cd6f["perk_machine"][level.var_d61ad599a05754c7.var_56914f94720cd6f["perk_machine"].size] = s_perk_machine;
    }

    foreach(var_43d4a4c59415de2c in level.var_52e94a468e66d601) {
      if(isDefined(var_43d4a4c59415de2c.var_ed56d91af64d44bc)) {
        if(isent(var_43d4a4c59415de2c.var_ed56d91af64d44bc)) {
          var_43d4a4c59415de2c.var_ed56d91af64d44bc.interact freescriptable();
          var_43d4a4c59415de2c.var_ed56d91af64d44bc delete();
        } else {
          var_43d4a4c59415de2c.var_ed56d91af64d44bc.interact freescriptable();
          var_43d4a4c59415de2c.var_ed56d91af64d44bc freescriptable();
        }

        if(!isDefined(level.var_d61ad599a05754c7.var_56914f94720cd6f["arsenal"])) {
          level.var_d61ad599a05754c7.var_56914f94720cd6f["arsenal"] = [];
        }

        level.var_d61ad599a05754c7.var_56914f94720cd6f["arsenal"][level.var_d61ad599a05754c7.var_56914f94720cd6f["arsenal"].size] = var_43d4a4c59415de2c;
      }
    }

    foreach(var_6eb44bcc018fedcb in level.var_e0910c7bd4aab6fc) {
      if(isDefined(var_6eb44bcc018fedcb.var_31b963920e4331f3)) {
        if(isent(var_6eb44bcc018fedcb.var_31b963920e4331f3)) {
          var_6eb44bcc018fedcb.var_31b963920e4331f3.interact delete();

          if(isDefined(var_6eb44bcc018fedcb.var_31b963920e4331f3)) {
            var_6eb44bcc018fedcb.var_31b963920e4331f3 delete();
          }
        } else {
          var_6eb44bcc018fedcb.var_31b963920e4331f3 freescriptable();
        }

        if(!isDefined(level.var_d61ad599a05754c7.var_56914f94720cd6f["bgb"])) {
          level.var_d61ad599a05754c7.var_56914f94720cd6f["bgb"] = [];
        }

        level.var_d61ad599a05754c7.var_56914f94720cd6f["bgb"][level.var_d61ad599a05754c7.var_56914f94720cd6f["bgb"].size] = var_6eb44bcc018fedcb;
      }
    }

    foreach(instance in level.contentmanager.spawnedinstances["wallbuy"]) {
      if(isDefined(instance.var_1d6cddfc47031bff) && instance.var_1d6cddfc47031bff.size > 0) {
        foreach(wallbuy_spawn in instance.var_1d6cddfc47031bff["wallbuy_spawn"]) {
          if(isDefined(wallbuy_spawn.var_f9b6c5834058f21c)) {
            wallbuy_spawn.var_f9b6c5834058f21c freescriptable();

            if(!isDefined(level.var_d61ad599a05754c7.var_56914f94720cd6f["wallbuy"])) {
              level.var_d61ad599a05754c7.var_56914f94720cd6f["wallbuy"] = [];
            }

            level.var_d61ad599a05754c7.var_56914f94720cd6f["wallbuy"][level.var_d61ad599a05754c7.var_56914f94720cd6f["wallbuy"].size] = wallbuy_spawn;
          }
        }
      }
    }

    foreach(var_7de2633c8a3d7f29 in level.var_db52bcfd04d45a7a) {
      if(isent(var_7de2633c8a3d7f29.var_370acb837a3a86c3.interact)) {
        var_7de2633c8a3d7f29.var_370acb837a3a86c3.interact delete();
      } else if(isDefined(var_7de2633c8a3d7f29.var_370acb837a3a86c3.interact)) {
        var_7de2633c8a3d7f29.var_370acb837a3a86c3.interact freescriptable();
      }

      if(isDefined(var_7de2633c8a3d7f29.var_370acb837a3a86c3)) {
        if(isent(var_7de2633c8a3d7f29.var_370acb837a3a86c3)) {
          var_7de2633c8a3d7f29.var_370acb837a3a86c3 delete();
        } else {
          var_7de2633c8a3d7f29.var_370acb837a3a86c3 freescriptable();
        }

        var_7de2633c8a3d7f29.var_370acb837a3a86c3 = undefined;
      }

      if(!isDefined(level.var_d61ad599a05754c7.var_56914f94720cd6f["pap"])) {
        level.var_d61ad599a05754c7.var_56914f94720cd6f["pap"] = [];
      }

      level.var_d61ad599a05754c7.var_56914f94720cd6f["pap"][level.var_d61ad599a05754c7.var_56914f94720cd6f["pap"].size] = var_7de2633c8a3d7f29;
    }

    namespace_6538eb3d75c4239b::function_ca4b478da8448624(0);

    foreach(var_d3ca73a9b551e263 in level.var_d59cf14644e9665e.var_c7cfc464905e7bcd) {
      if(isDefined(var_d3ca73a9b551e263.scriptable)) {
        var_d3ca73a9b551e263.scriptable freescriptable();
      }

      if(isDefined(var_d3ca73a9b551e263.interact)) {
        var_d3ca73a9b551e263.interact freescriptable();
      }

      if(!isDefined(level.var_d61ad599a05754c7.var_56914f94720cd6f["exfil"])) {
        level.var_d61ad599a05754c7.var_56914f94720cd6f["exfil"] = [];
      }

      level.var_d61ad599a05754c7.var_56914f94720cd6f["exfil"][level.var_d61ad599a05754c7.var_56914f94720cd6f["exfil"].size] = var_d3ca73a9b551e263;
    }

    level callback::remove("on_round_start", &namespace_6538eb3d75c4239b::on_round_start);
    level callback::remove("on_round_end", &namespace_6538eb3d75c4239b::on_round_end);

    foreach(mdl_intel in level.var_bb461868542d6ed3) {
      if(mdl_intel utility::function_9f2c41c1dcc8c94(mdl_intel.type, "visible")) {
        mdl_intel utility::function_7c10ea82c1e305b8(mdl_intel.type, "hidden");
        mdl_intel.var_62a9bdaf94475db8 = 1;
      }
    }

    foreach(var_5e4c65c90e91f0c in level.var_6c83d1b7ba6fafa5.var_ea07e36d8fd28578) {
      if(var_5e4c65c90e91f0c function_b06e2126ef7c4b3c()) {
        if(isDefined(var_5e4c65c90e91f0c.var_38ab0335efaa5fa5)) {
          if(isDefined(var_5e4c65c90e91f0c.var_38ab0335efaa5fa5.var_a3338cc37b82b7b3)) {
            if(isent(var_5e4c65c90e91f0c.var_38ab0335efaa5fa5.var_a3338cc37b82b7b3)) {
              var_5e4c65c90e91f0c.var_38ab0335efaa5fa5.var_a3338cc37b82b7b3 delete();
            } else {
              var_5e4c65c90e91f0c.var_38ab0335efaa5fa5.var_a3338cc37b82b7b3 freescriptable();
            }

            if(!isDefined(level.var_d61ad599a05754c7.var_56914f94720cd6f["ammo_box"])) {
              level.var_d61ad599a05754c7.var_56914f94720cd6f["ammo_box"] = [];
            }

            level.var_d61ad599a05754c7.var_56914f94720cd6f["ammo_box"][level.var_d61ad599a05754c7.var_56914f94720cd6f["ammo_box"].size] = var_5e4c65c90e91f0c;
          }
        }
      }
    }

    foreach(var_4476cce099ed5a9d in level.var_fa3dd255ec3da526) {
      if(isDefined(var_4476cce099ed5a9d.var_7fac639c5e7fd54.interact)) {
        var_4476cce099ed5a9d.var_7fac639c5e7fd54.interact freescriptable();
      }

      if(isDefined(var_4476cce099ed5a9d.var_7fac639c5e7fd54)) {
        var_4476cce099ed5a9d.var_7fac639c5e7fd54 delete();
      }

      if(!isDefined(level.var_d61ad599a05754c7.var_56914f94720cd6f["crafting_table"])) {
        level.var_d61ad599a05754c7.var_56914f94720cd6f["crafting_table"] = [];
      }

      level.var_d61ad599a05754c7.var_56914f94720cd6f["crafting_table"][level.var_d61ad599a05754c7.var_56914f94720cd6f["crafting_table"].size] = var_4476cce099ed5a9d;
    }

    var_874f1a5a9c22585f = utility::getStructArray("electro_shock_trap_switch", "targetname");

    foreach(var_2b90838a040513bb in var_874f1a5a9c22585f) {
      foreach(var_5c8e651a28e9d554 in var_2b90838a040513bb.var_8cb293bbcf96b67) {
        if(isDefined(var_5c8e651a28e9d554.var_8622ed559ae149a4) && isDefined(var_5c8e651a28e9d554.interact)) {
          var_5c8e651a28e9d554.var_8622ed559ae149a4 setscriptablepartstate("icon", "idle");
        }
      }
    }

    var_874f1a5a9c22585f = utility::getStructArray("electro_shock_trap_garage_switch", "targetname");

    foreach(var_2b90838a040513bb in var_874f1a5a9c22585f) {
      foreach(var_5c8e651a28e9d554 in var_2b90838a040513bb.var_8cb293bbcf96b67) {
        if(isDefined(var_5c8e651a28e9d554.var_8622ed559ae149a4) && isDefined(var_5c8e651a28e9d554.interact)) {
          var_5c8e651a28e9d554.var_8622ed559ae149a4 setscriptablepartstate("icon", "idle");
        }
      }
    }

    var_26418a6c99f974fb = getEnt("ww_quest_crafting_table_future", "script_noteworthy");

    if(isent(var_26418a6c99f974fb)) {
      var_26418a6c99f974fb hide();

      if(!isDefined(level.var_d61ad599a05754c7.var_56914f94720cd6f["ww_crafting_table"])) {
        level.var_d61ad599a05754c7.var_56914f94720cd6f["ww_crafting_table"] = [];
      }

      level.var_d61ad599a05754c7.var_56914f94720cd6f["ww_crafting_table"][level.var_d61ad599a05754c7.var_56914f94720cd6f["ww_crafting_table"].size] = var_26418a6c99f974fb;
    }

    if(isDefined(level.var_a3eb428773fa9129)) {
      level.var_d61ad599a05754c7.var_56914f94720cd6f["teddtask"] = level.var_a3eb428773fa9129;
      level.var_d1b86166c79a010b = level.var_a3eb428773fa9129;
      level.var_8cff5e93e7f5e8 = undefined;
      level.var_a3eb428773fa9129 teddtasks::function_3d9183b4c60042fd(1);
      level.var_a3eb428773fa9129 = undefined;
      level.var_55239d3fb3c08d7a = 0;
    }

    if(level.var_f7b4ed545fb97f9b) {
      level.var_f7b4ed545fb97f9b.mdl hide();
      level.var_f7b4ed545fb97f9b.interact disableplayeruseforallplayers();
    }

    a_clips = getEntArray("interactable_clip", #targetname);

    foreach(clip in a_clips) {
      clip hide();
      clip connectpaths();
    }

    a_clips = getEntArray("perk_machine_choice_clip", #targetname);

    foreach(clip in a_clips) {
      clip hide();
      clip connectpaths();
    }

    namespace_24edb5d87524aa7f::function_1648acfd459e6d51();
    var_7d1749d76868cceb = utility::getStructArray("pu_ee_spawn", "targetname");

    foreach(var_675121b1c86fff6e in var_7d1749d76868cceb) {
      if(var_675121b1c86fff6e.scriptable) {
        var_675121b1c86fff6e.scriptable.origin = var_675121b1c86fff6e.origin - (0, 0, 50000);
      }
    }

    return;
  }

  zm_sat_mantis::function_601b968c34f35caf(0);

  if(isDefined(level.var_d88cef28da748af0)) {
    foreach(zone_name in level.var_d88cef28da748af0) {
      zone_manager::function_b59ce32b3b1a7b17(zone_name, 1);
    }

    level.var_d88cef28da748af0 = undefined;
  }

  if(isDefined(level.var_d61ad599a05754c7.var_56914f94720cd6f["magic_box"])) {
    level.var_70c5979783790e1b = 0;

    foreach(s_magic_box in level.var_d61ad599a05754c7.var_56914f94720cd6f["magic_box"]) {
      s_magic_box magicbox::function_ab59e6993557d5b6();

      if(s_magic_box.var_f14b2b4820b635e7) {
        s_magic_box magicbox::show_magicbox(0);
        continue;
      }

      s_magic_box magicbox::hide_magicbox(0);
    }
  }

  if(isDefined(level.var_d61ad599a05754c7.var_56914f94720cd6f["ammo_box"])) {
    foreach(var_5e4c65c90e91f0c in level.var_d61ad599a05754c7.var_56914f94720cd6f["ammo_box"]) {
      level thread ammo_cache::function_48881059553792e5(var_5e4c65c90e91f0c);
    }
  }

  if(isDefined(level.var_d61ad599a05754c7.var_56914f94720cd6f["perk_machine"])) {
    foreach(s_perk_machine in level.var_d61ad599a05754c7.var_56914f94720cd6f["perk_machine"]) {
      if(s_perk_machine.content_key == "perk_machine_choice_spawn") {
        s_perk_machine thread namespace_34fc1661493f2405::function_e3d3bfcc06c89350(s_perk_machine);
        continue;
      }

      s_perk_machine thread namespace_34fc1661493f2405::function_9a3e81eb8357ad32(s_perk_machine);
    }
  }

  if(isDefined(level.var_d61ad599a05754c7.var_56914f94720cd6f["arsenal"])) {
    foreach(var_43d4a4c59415de2c in level.var_d61ad599a05754c7.var_56914f94720cd6f["arsenal"]) {
      var_43d4a4c59415de2c thread ARSENAL::function_619c087f75c8b87b();
    }
  }

  if(isDefined(level.var_d61ad599a05754c7.var_56914f94720cd6f["bgb"])) {
    foreach(var_6eb44bcc018fedcb in level.var_d61ad599a05754c7.var_56914f94720cd6f["bgb"]) {
      var_6eb44bcc018fedcb thread namespace_adb04aeb7ba103ef::function_9a3e81eb8357ad32();
      namespace_45988aed0166403c::function_e335d0399f1f72c1(var_6eb44bcc018fedcb);
      namespace_45988aed0166403c::function_e335d0399f1f72c1(var_6eb44bcc018fedcb.var_31b963920e4331f3);
    }
  }

  if(isDefined(level.var_d61ad599a05754c7.var_56914f94720cd6f["wallbuy"])) {
    foreach(wallbuy_spawn in level.var_d61ad599a05754c7.var_56914f94720cd6f["wallbuy"]) {
      thread Wallbuy::function_c2a9b9b2e4b90c0a(wallbuy_spawn);
    }
  }

  if(isDefined(level.var_d61ad599a05754c7.var_56914f94720cd6f["pap"])) {
    foreach(pap_spawn in level.var_d61ad599a05754c7.var_56914f94720cd6f["pap"]) {
      pap_spawn thread pack_a_punch::function_168917014e423ee8();

      while(!isDefined(pap_spawn.var_370acb837a3a86c3)) {
        waitframe();
      }

      if(!isDefined(pap_spawn) || !isDefined(pap_spawn.var_370acb837a3a86c3)) {
        return;
      }

      namespace_45988aed0166403c::function_e335d0399f1f72c1(pap_spawn);
      namespace_45988aed0166403c::function_e335d0399f1f72c1(pap_spawn.var_370acb837a3a86c3);
    }
  }

  if(isDefined(level.var_d61ad599a05754c7.var_56914f94720cd6f["exfil"])) {
    foreach(var_bf46e459690b93ae in level.var_d61ad599a05754c7.var_56914f94720cd6f["exfil"]) {
      var_bf46e459690b93ae.states = "disable";
      var_bf46e459690b93ae namespace_6538eb3d75c4239b::function_50e4131b11f82b59();
      var_bf46e459690b93ae.scriptable = spawnscriptable(level.var_d59cf14644e9665e.var_60451de0b132b4cd, var_bf46e459690b93ae.origin, var_bf46e459690b93ae.angles);
      var_bf46e459690b93ae.interact = spawnscriptable("zm_sat_exfil_scriptable_interact", var_bf46e459690b93ae.var_b03fab8f4be015ad.origin);

      if(!isDefined(var_bf46e459690b93ae.script_radius)) {
        var_bf46e459690b93ae.script_radius = 10000;
      }

      var_bf46e459690b93ae.var_5542f497e2de8809 = level.var_d59cf14644e9665e.var_10c0281725395dde[var_bf46e459690b93ae.script_noteworthy].sublocationsize ?? 1250;

      if(isDefined(var_bf46e459690b93ae.interact)) {
        var_bf46e459690b93ae.interact.s_exfil = var_bf46e459690b93ae;
        interaction::function_2558ae94964fd952(var_bf46e459690b93ae.interact, &namespace_6538eb3d75c4239b::function_cc7cbc67cac45bf1, undefined, undefined, &namespace_6538eb3d75c4239b::function_ac8d0e7bd667ef23);
        var_bf46e459690b93ae.interact interaction::function_e4a4753e6eac02d7();
      }

      var_bf46e459690b93ae utility::callsharedfunc(#"zombie", #"hash_896b88a46f6a4c15", "exfil");
    }

    namespace_6538eb3d75c4239b::function_e6d25909c7962ebf("disable");
  }

  if(!level callback::exists("on_round_start", &namespace_6538eb3d75c4239b::on_round_start)) {
    level callback::add("on_round_start", &namespace_6538eb3d75c4239b::on_round_start);
  }

  if(!level callback::exists("on_round_end", &namespace_6538eb3d75c4239b::on_round_end)) {
    level callback::add("on_round_end", &namespace_6538eb3d75c4239b::on_round_end);
  }

  if(isDefined(level.var_d61ad599a05754c7.var_56914f94720cd6f["crafting_table"])) {
    foreach(var_4476cce099ed5a9d in level.var_d61ad599a05754c7.var_56914f94720cd6f["crafting_table"]) {
      var_4476cce099ed5a9d thread crafting_table::function_c9a2832b7bc2ef97();
    }
  }

  if(isDefined(level.var_d61ad599a05754c7.var_56914f94720cd6f["ww_crafting_table"])) {
    level.var_d61ad599a05754c7.var_56914f94720cd6f["ww_crafting_table"][0] show();
  }

  var_874f1a5a9c22585f = utility::getStructArray("electro_shock_trap_switch", "targetname");

  foreach(var_2b90838a040513bb in var_874f1a5a9c22585f) {
    foreach(var_5c8e651a28e9d554 in var_2b90838a040513bb.var_8cb293bbcf96b67) {
      if(isDefined(var_5c8e651a28e9d554.var_8622ed559ae149a4) && isDefined(var_5c8e651a28e9d554.interact)) {
        var_5c8e651a28e9d554.var_8622ed559ae149a4 setscriptablepartstate("icon", "active");
      }
    }
  }

  var_874f1a5a9c22585f = utility::getStructArray("electro_shock_trap_garage_switch", "targetname");

  foreach(var_2b90838a040513bb in var_874f1a5a9c22585f) {
    foreach(var_5c8e651a28e9d554 in var_2b90838a040513bb.var_8cb293bbcf96b67) {
      if(isDefined(var_5c8e651a28e9d554.var_8622ed559ae149a4) && isDefined(var_5c8e651a28e9d554.interact)) {
        var_5c8e651a28e9d554.var_8622ed559ae149a4 setscriptablepartstate("icon", "active");
      }
    }
  }

  if(level.var_f7b4ed545fb97f9b) {
    level.var_f7b4ed545fb97f9b.mdl show();
    level.var_f7b4ed545fb97f9b.interact enableplayeruseforallplayers();
  }

  a_clips = getEntArray("interactable_clip", #targetname);

  foreach(clip in a_clips) {
    clip show();
    clip disconnectPaths();
  }

  a_clips = getEntArray("perk_machine_choice_clip", #targetname);

  foreach(clip in a_clips) {
    clip show();
    clip disconnectPaths();
  }

  foreach(mdl_intel in level.var_bb461868542d6ed3) {
    if(mdl_intel.var_f6fb87fac0412713) {
      mdl_intel utility::function_7c10ea82c1e305b8(mdl_intel.type, "visible");
      mdl_intel.var_62a9bdaf94475db8 = undefined;
    }
  }

  namespace_24edb5d87524aa7f::function_d8e84003f6104768();
  var_7d1749d76868cceb = utility::getStructArray("pu_ee_spawn", "targetname");

  foreach(var_675121b1c86fff6e in var_7d1749d76868cceb) {
    if(var_675121b1c86fff6e.scriptable) {
      var_675121b1c86fff6e.scriptable.origin = var_675121b1c86fff6e.origin;
    }
  }
}

function function_34e1f438c139fd40() {
  level endon(#"game_ended");
  utility::ent_flag_wait("exfil_phone_booth_active");

  if(!objidpoolmanager::function_fb05d646a96ed99e(self.var_c6883f07ae9a466)) {
    objidpoolmanager::returnobjectiveid(self.var_c6883f07ae9a466);
  }

  self.var_c6883f07ae9a466 = undefined;
}

function function_b06e2126ef7c4b3c() {
  zone_struct = zone_manager::function_90e5c3e2272b0130(self.origin);
  var_74fcf906cce39d69 = ["zone_culdesac_4_f", "zone_culdesac_3_f", "zone_culdesac_2_f", "zone_culdesac_1_f"];

  if(arraycontains(var_74fcf906cce39d69, zone_struct.zone_name)) {
    return true;
  }

  return false;
}

function private function_5597c1d89e08301e() {
  var_fd21a16c6daf573f = [];

  if(isDefined(level.var_1e1564f4cf6aa674) || getdvarint(@ "hash_1dcf1f9afda7d384", 0)) {
    var_fd21a16c6daf573f[var_fd21a16c6daf573f.size] = "zm_guided";
  } else if(level.var_8a98c33a6b47db4a) {
    if(zm_utility::get_round_number() >= 100) {
      var_fd21a16c6daf573f[var_fd21a16c6daf573f.size] = "zm_rb_r_mod_round100";
    }

    var_fd21a16c6daf573f[var_fd21a16c6daf573f.size] = "zm_rb_r_mod";
  } else if(zm_utility::get_round_number() >= 100) {
    var_fd21a16c6daf573f[var_fd21a16c6daf573f.size] = "round100";
  }

  var_fd21a16c6daf573f[var_fd21a16c6daf573f.size] = "default";
  var_86976c7090853462 = getscriptbundlenames("mantisbossfightsetting");

  for(var_e6e766418633897a = 0; var_e6e766418633897a < var_86976c7090853462.size; var_e6e766418633897a++) {
    var_1f839ab22d85993e = var_fd21a16c6daf573f[var_e6e766418633897a];

    if(isDefined(var_1f839ab22d85993e)) {
      foreach(bundle_name in var_86976c7090853462) {
        selectorid = getscriptbundlefieldvalue(bundle_name, "selectorID");

        if(var_1f839ab22d85993e == selectorid) {
          return getscriptbundle(bundle_name);
        }
      }
    }
  }
}

function function_9ed41066e44473e() {
  if(!isDefined(level.var_d61ad599a05754c7)) {
    level.var_d61ad599a05754c7 = utility::getStruct("dark_heart", "targetname");
  }

  level.var_d61ad599a05754c7.var_3265c02e579208ea = utility::getStruct(level.var_d61ad599a05754c7.target, "targetname");
  level.var_d61ad599a05754c7.var_3265c02e579208ea.origin = playerphysicstrace(level.var_d61ad599a05754c7.var_3265c02e579208ea.origin, level.var_d61ad599a05754c7.var_3265c02e579208ea.origin - (0, 0, 2000));
  level.var_d61ad599a05754c7.var_dd5147eb36a3795b = utility::getStructArray("hold_out_pos", "targetname");
  var_713e58edbcfc94fd = function_5597c1d89e08301e();
  level.var_d61ad599a05754c7.var_6b7fb2da3cdf5121 = var_713e58edbcfc94fd.var_6b7fb2da3cdf5121;
  level.var_d61ad599a05754c7.var_6b83b8da3ce3542a = var_713e58edbcfc94fd.var_6b83b8da3ce3542a;
  level.var_d61ad599a05754c7.var_6b889eda3ce943d3 = var_713e58edbcfc94fd.var_6b889eda3ce943d3;
  level.var_d61ad599a05754c7.var_6b8ca4da3ced46dc = var_713e58edbcfc94fd.var_6b8ca4da3ced46dc;
  level.var_d61ad599a05754c7.var_83c9c894d37ea5fa = var_713e58edbcfc94fd.var_83c9c894d37ea5fa;
  level.var_d61ad599a05754c7.var_2d7524092817db6 = var_713e58edbcfc94fd.var_2d7524092817db6;
  level.var_d61ad599a05754c7.var_cca965b84c48b00f = var_713e58edbcfc94fd.var_cca965b84c48b00f;
  level.var_d61ad599a05754c7.var_e7ac82c3d3ba5912 = var_713e58edbcfc94fd.var_e7ac82c3d3ba5912;
  level.var_d61ad599a05754c7.var_d07e037c6b464a34 = var_713e58edbcfc94fd.var_d07e037c6b464a34;
  level.var_d61ad599a05754c7.var_866c19b01728299d = var_713e58edbcfc94fd.var_866c19b01728299d;
  level.var_d61ad599a05754c7.var_ed986d78eb317490 = var_713e58edbcfc94fd.var_ed986d78eb317490;
  level.var_d61ad599a05754c7.var_ac3a72eca9614929 = var_713e58edbcfc94fd.var_ac3a72eca9614929;
  level.var_d61ad599a05754c7.var_e6ce268bfd284469 = var_713e58edbcfc94fd.var_e6ce268bfd284469;
  level.var_d61ad599a05754c7.var_e3c2ac9fcfd8c969 = var_713e58edbcfc94fd.var_e3c2ac9fcfd8c969;
  level.var_d61ad599a05754c7.var_aef1ddbdd1302ad = var_713e58edbcfc94fd.var_aef1ddbdd1302ad;
  level.var_d61ad599a05754c7.var_f669562d26db78fb = var_713e58edbcfc94fd.var_f669562d26db78fb;
  level.var_d61ad599a05754c7.var_4d7e6e82d94ec102 = var_713e58edbcfc94fd.var_4d7e6e82d94ec102;
  level.var_d61ad599a05754c7.var_5a7fba6ed06b555 = var_713e58edbcfc94fd.var_5a7fba6ed06b555;
  level.var_d61ad599a05754c7.var_51b0a88b4cbc8abd = var_713e58edbcfc94fd.var_51b0a88b4cbc8abd;
  level.var_d61ad599a05754c7.var_80b660108d58f4b = var_713e58edbcfc94fd.var_80b660108d58f4b;
  level.var_d61ad599a05754c7.var_ebe0609bbd5a07fb = var_713e58edbcfc94fd.var_ebe0609bbd5a07fb;
  level.var_d61ad599a05754c7.var_44377bd2d6893340 = var_713e58edbcfc94fd.var_44377bd2d6893340;
  level.var_d61ad599a05754c7.var_b57ab356d9dfe739 = var_713e58edbcfc94fd.var_b57ab356d9dfe739;
  level.var_d61ad599a05754c7.var_80e2f41143cffee8 = var_713e58edbcfc94fd.var_80e2f41143cffee8;
  level.var_d61ad599a05754c7.var_19e016cb93c64f32 = var_713e58edbcfc94fd.var_19e016cb93c64f32;
  level.var_d61ad599a05754c7.var_3df2fc04bcb8c892 = var_713e58edbcfc94fd.var_3df2fc04bcb8c892;
  level.var_d61ad599a05754c7.var_f65206af4898988a = var_713e58edbcfc94fd.var_f65206af4898988a;
  level.var_d61ad599a05754c7.var_b318cf494148e84a = var_713e58edbcfc94fd.var_b318cf494148e84a;
  level.var_d61ad599a05754c7.var_6d40b3416ad02400 = var_713e58edbcfc94fd.var_6d40b3416ad02400;
  level.var_d61ad599a05754c7.var_b88224dba6887bbf = var_713e58edbcfc94fd.var_b88224dba6887bbf;
  level.var_d61ad599a05754c7.var_d605a9a2b97e045d = var_713e58edbcfc94fd.var_d605a9a2b97e045d;
  level.var_d61ad599a05754c7.var_c2bc6cf99d373c89 = var_713e58edbcfc94fd.var_c2bc6cf99d373c89;
  level.var_d61ad599a05754c7.var_4fb44c4b10c953f7 = var_713e58edbcfc94fd.var_4fb44c4b10c953f7;
  level.var_d61ad599a05754c7.var_309ee00c69f0c927 = var_713e58edbcfc94fd.var_309ee00c69f0c927;
  level.var_d61ad599a05754c7.var_3091ce0c69e28d0c = var_713e58edbcfc94fd.var_3091ce0c69e28d0c;
  level.var_d61ad599a05754c7.var_3095d40c69e69015 = var_713e58edbcfc94fd.var_3095d40c69e69015;
  level.var_d61ad599a05754c7.var_3088e20c69d89a5a = var_713e58edbcfc94fd.var_3088e20c69d89a5a;
  level.var_d61ad599a05754c7.var_f1523af5d7397654 = var_713e58edbcfc94fd.var_f1523af5d7397654;
  level.var_d61ad599a05754c7.var_f15f2cf5d7476c0f = var_713e58edbcfc94fd.var_f15f2cf5d7476c0f;
  level.var_d61ad599a05754c7.var_f15b26f5d7436906 = var_713e58edbcfc94fd.var_f15b26f5d7436906;
  level.var_d61ad599a05754c7.var_f14528f5d72b3a39 = var_713e58edbcfc94fd.var_f14528f5d72b3a39;
  level.var_d61ad599a05754c7.var_13479f929b9bc1de = [];
  level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_1"] = var_713e58edbcfc94fd.var_2853cead7dfe6e74;
  level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_2"] = var_713e58edbcfc94fd.var_e9eefe2f49d85025;
  level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_3"] = var_713e58edbcfc94fd.var_2c15462ad77ff0c2;

  foreach(var_576d220b01160c72 in level.var_d61ad599a05754c7.var_dd5147eb36a3795b) {
    var_3010f232fa3880d9 = utility::getStructArray(var_576d220b01160c72.target, "targetname");

    foreach(pos in var_3010f232fa3880d9) {
      if(pos.script_noteworthy == "phase_1") {
        var_576d220b01160c72.var_5374fb111c0954f1 = utility::getStructArray(pos.target, "targetname");
        continue;
      }

      if(pos.script_noteworthy == "phase_2") {
        var_576d220b01160c72.var_6b70d581e6e6843c = utility::getStructArray(pos.target, "targetname");
        continue;
      }

      if(pos.script_noteworthy == "twins_pos") {
        var_576d220b01160c72.var_b95e8831b9dd5f42 = utility::getStructArray(pos.target, "targetname");
      }
    }
  }

  if(level.timetravel) {
    foreach(var_937f4f603b0e375b in level.timetravel.var_320fca7b67b6b7d2) {
      if(var_937f4f603b0e375b.name == "future") {
        level.timetravel.timeline = var_937f4f603b0e375b;
        break;
      }
    }
  }
}

function function_199554ef8113dca1() {
  foreach(var_9c6946a8afcc045d, var_13479f929b9bc1de in level.var_d61ad599a05754c7.var_13479f929b9bc1de) {
    foreach(index, spawnlist in var_13479f929b9bc1de.zombiespawnlist) {
      var_9457e9e31482056a = function_d290ffaebf93d4d6(spawnlist);
      zm_quest::function_f3521e80c38a757e(var_9c6946a8afcc045d, index, var_9457e9e31482056a, spawnlist.spawninterval, spawnlist.type, spawnlist.spawnweight);
    }
  }
}

function function_7a78d2ed3939a2e9() {
  level endon(#"game_ended");

  iprintlnbold("<dev string:x24>");

  level thread function_5d40ef2065bdbe65("phase_1");
  thread zm_quest::update_guidance([[level.var_d61ad599a05754c7.var_dd5147eb36a3795b[0].var_5374fb111c0954f1[0]], [level.var_d61ad599a05754c7.var_dd5147eb36a3795b[1].var_5374fb111c0954f1[0]], [level.var_d61ad599a05754c7.var_dd5147eb36a3795b[2].var_5374fb111c0954f1[0]]], #"hash_89e7be40d85af903", #"hash_2779d097f29bfd9a");
  level utility::flag_wait("musical_item_ready");
  level utility::flag_set("boss_fight_phase_1_start");
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd thread function_35cbed5ec70ac10e();
  level utility::flag_wait("boss_fight_phase_1_done");
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_54533f623f808a30");
  level notify(#"hash_45dcf4b07078ed18");
  namespace_c0ad15bbf86ee996::function_dc1f2f5a8607c47();
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd notify(#"hash_fe42b70a485ecf86");
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd setscriptablepartstate("sound_spirit_converge_riser", "start");
  function_751266bed71d935b("phase_1");
  function_1d105e8b51d70eff("phase_1");
  level notify(#"hash_c7c160a672d4726a");
  function_9ac001a7367271d4(1, "phase_1");
  thread zm_quest::update_guidance(undefined, #"hash_89e7be40d85af903", #"boss_attack");

  if(level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd.var_c1a14ef3b76e22c5 <= 1) {
    level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd waittill(#"hash_c4a655aad0ea555b");
  }

  level zm_quest::function_317ab028e5aff982();
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_ec949966bce6b5e4");
  function_9ac001a7367271d4(0);
  level thread zm_quest::function_97dffdc4f7e787fe(1, undefined, undefined, undefined, 0, 1, 0, undefined, undefined, undefined, 1);
  zm_quest::stop_wave_spawner("phase_1", undefined, 1);
  wait 1;

  iprintlnbold("<dev string:x33>");

  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd thread function_35cbed5ec70ac10e();
  level thread function_5d40ef2065bdbe65("phase_2");
  powerup_origin = utility::getStruct("bf_fullammo_phase2", "script_noteworthy").origin;
  level powerups::powerup_drop("full_ammo", powerup_origin, 60, undefined, "boss");

  if(!level.var_8a98c33a6b47db4a) {
    level powerups::powerup_drop("full_armor", powerup_origin + utility::function_9e0df7b136ab833c() * 100, 60, undefined, "boss");
  }

  level utility::flag_wait("boss_fight_phase_2_done");
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_545342623f808f49");
  level notify(#"hash_45dcf4b07078ed18");
  namespace_c0ad15bbf86ee996::function_dc1f2f5a8607c47();
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd notify(#"hash_fe42b70a485ecf86");
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd setscriptablepartstate("sound_spirit_converge_riser", "start");
  function_751266bed71d935b("phase_2");
  function_1d105e8b51d70eff("phase_2");
  level notify(#"hash_c7c160a672d4726a");
  function_9ac001a7367271d4(1, "phase_2");
  thread zm_quest::update_guidance(undefined, #"hash_89e7be40d85af903", #"boss_attack");

  if(level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd.var_c1a14ef3b76e22c5 <= 2) {
    level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd waittill(#"hash_c4a655aad0ea555b");
  }

  level zm_quest::function_317ab028e5aff982();
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_ec949a66bce6b797");
  function_9ac001a7367271d4(0);
  level thread zm_quest::function_97dffdc4f7e787fe(1, undefined, undefined, undefined, 0, 1, 0, undefined, undefined, undefined, 1);
  zm_quest::stop_wave_spawner("phase_2", undefined, 1);
  wait 1;
  thread zm_quest::update_guidance(undefined, #"hash_89e7be40d85af903", #"hash_2779ce97f29bfa34");

  iprintlnbold("<dev string:x42>");

  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd thread function_35cbed5ec70ac10e();
  level thread function_5d40ef2065bdbe65("phase_3");
  powerup_origin = utility::getStruct("bf_fullammo_phase2", "script_noteworthy").origin;
  level powerups::powerup_drop("full_ammo", powerup_origin, 60, undefined, "boss");

  if(!level.var_8a98c33a6b47db4a) {
    level powerups::powerup_drop("full_armor", powerup_origin + utility::function_9e0df7b136ab833c() * 100, 60, undefined, "boss");
  }

  level utility::flag_wait("boss_fight_phase_3_done");
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_545341623f808d96");
  level notify(#"hash_45dcf4b07078ed18");
  namespace_c0ad15bbf86ee996::function_dc1f2f5a8607c47();
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd notify(#"hash_fe42b70a485ecf86");
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd setscriptablepartstate("sound_spirit_converge_riser", "start");
  function_751266bed71d935b("phase_3");
  function_1d105e8b51d70eff("phase_3");
  level notify(#"hash_c7c160a672d4726a");
  function_9ac001a7367271d4(1, "phase_3");
  thread zm_quest::update_guidance(undefined, #"hash_89e7be40d85af903", #"boss_attack");
}

function function_462e8bdd6281a400(params) {
  params = spawnStruct();
  params.timestamp = gettime();
  params.questname = #"zm_sat_mantis_mq";
  params.var_b109f2cfa7459e97 = 1;

  if(isDefined(level.players)) {
    level.players = function_5713d46873b29625(level.players);
    params.var_be82617e5e8087bd = level.players;
    level callback::callback(#"zm_mq_quest_complete", params);
    params.event = #"zm_mq_quest_complete";
    level callback::callback(#"hash_6c71d319dc089c27", params);
  }

  level thread function_63696a4351c63dd7();
  level thread function_c491f976f5a0c24e(params.eattacker);
  level zm_quest::function_317ab028e5aff982();
}

function function_63696a4351c63dd7() {
  function_eb01f6136d951686();
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"boss_outro");

  if(isDefined(level.var_d61ad599a05754c7.Fireball)) {
    level.var_d61ad599a05754c7.Fireball delete();
  }

  zm_quest::stop_wave_spawner("phase_1", 1, 0);
  zm_quest::stop_wave_spawner("phase_2", 1, 0);
  zm_quest::stop_wave_spawner("phase_3", 1, 0);
  level thread zm_quest::function_97dffdc4f7e787fe(1, undefined, undefined, undefined, 0, 1, 1);
  level.var_d61ad599a05754c7 notify(#"hash_f857d196d56ce06d");
  playsoundatpos(level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd.origin, #"evt_mantis_boss_heart_death");
  utility::flag_wait_or_timeout("boss_fight_vo_done", 20);
  wait 1;

  foreach(player in level.players) {
    level thread game_utility::fadetoblackforplayer(player, 1, 2);
  }

  wait 1.5;

  if(level.var_d61ad599a05754c7.black_ichor_puddle) {
    level.var_d61ad599a05754c7.black_ichor_puddle delete();
  }

  wait 0.5;
  deactivateworldevent("we_vfx_nuke_town_future_boss_fight_area");
  function_9504b8fbe743abec();

  foreach(player in level.players) {
    if(player::isinlaststand(player)) {
      player laststand::exit("last_stand_revived", player);
    }
  }

  foreach(player in level.players) {
    level thread game_utility::fadetoblackforplayer(player, 0, 0.5);
  }

  function_ff3aa5f98e12f37();
  level utility::flag_set("boss_fight_done");
}

function function_5d40ef2065bdbe65(var_9c6946a8afcc045d) {
  level endon(#"game_ended");
  var_1c98bd8307f669a3 = [];
  var_e3b8c9c29afc055a = [];

  foreach(var_576d220b01160c72 in level.var_d61ad599a05754c7.var_dd5147eb36a3795b) {
    var_576d220b01160c72.var_6eb21481f208c57f = 0;
    var_576d220b01160c72.var_e61c44d82036fd3e = 0;
    level utility::flag_clear(var_576d220b01160c72.script_noteworthy + "_finish_charge");
    var_1c98bd8307f669a3[var_1c98bd8307f669a3.size] = var_576d220b01160c72.script_noteworthy + "_finish_charge";
    level utility::flag_clear(var_576d220b01160c72.script_noteworthy + "_finish_released");
    var_e3b8c9c29afc055a[var_e3b8c9c29afc055a.size] = var_576d220b01160c72.script_noteworthy + "_finish_released";
  }

  foreach(var_576d220b01160c72 in level.var_d61ad599a05754c7.var_dd5147eb36a3795b) {
    var_576d220b01160c72.mdl.sbl setscriptablepartstate("vfx", "dome");
    var_576d220b01160c72.mdl.sbl setscriptablepartstate("defend", "off");
  }

  for(var_86a8b6de8f7a9ab7 = level.var_d61ad599a05754c7.var_dd5147eb36a3795b.size - 1; var_86a8b6de8f7a9ab7 >= 0; var_86a8b6de8f7a9ab7--) {
    var_576d220b01160c72 = level.var_d61ad599a05754c7.var_dd5147eb36a3795b[var_86a8b6de8f7a9ab7];
    var_576d220b01160c72 thread function_b7b948c5250821a4();
    wait 2;
  }

  if(var_9c6946a8afcc045d == "phase_2") {
    var_844a74aceafb732f = arrayrandomize(level.var_d61ad599a05754c7.var_dd5147eb36a3795b);
    level thread namespace_a2abfabbd7a982fc::function_a110c6bb969aea4d(var_844a74aceafb732f);
  }

  if(var_9c6946a8afcc045d == "phase_3") {
    level.var_d61ad599a05754c7 thread namespace_a2abfbbbd7a9852f::function_26586a1abc6350ac();
  }

  level thread function_1d105e8b51d70eff(var_9c6946a8afcc045d);
  level utility::flag_wait_all_array(var_e3b8c9c29afc055a);
  level notify(#"hash_45c8729688962b7d");
  level notify(#"hash_721d7ff7de674b6d");
  level thread namespace_c0ad15bbf86ee996::function_59ca73d464acf47d(var_9c6946a8afcc045d);
  level utility::flag_wait_all_array(var_1c98bd8307f669a3);
  level zm_quest::function_317ab028e5aff982();
  level utility::flag_set("boss_fight_" + var_9c6946a8afcc045d + "_done");

  iprintlnbold(var_9c6946a8afcc045d + "<dev string:x51>");
}

function function_ff3aa5f98e12f37() {
  level utility::flag_clear("start_boss_fight");
  level notify(#"hash_3f38892e27503973");

  if(level.var_d61ad599a05754c7.var_d04878becc8d2dbc) {
    level.var_d61ad599a05754c7.var_d04878becc8d2dbc delete();
  }

  if(level.var_d61ad599a05754c7.var_d3d0d862358049c3) {
    level.var_d61ad599a05754c7.var_d3d0d862358049c3 freescriptable();
  }

  foreach(var_576d220b01160c72 in level.var_d61ad599a05754c7.var_dd5147eb36a3795b) {
    foreach(souleater in var_576d220b01160c72.var_5374fb111c0954f1) {
      if(isDefined(souleater.sbl)) {
        souleater.sbl freescriptable();
      }
    }

    if(isDefined(var_576d220b01160c72.mdl.sbl)) {
      var_576d220b01160c72.mdl.sbl freescriptable();
    }

    if(isDefined(var_576d220b01160c72.mdl)) {
      var_576d220b01160c72.mdl delete();
    }

    if(isDefined(var_576d220b01160c72.var_a5f3683b57323812.mdl.sbl)) {
      var_576d220b01160c72.var_a5f3683b57323812.mdl.sbl freescriptable();
    }

    if(isDefined(var_576d220b01160c72.var_a5f3683b57323812.mdl)) {
      var_576d220b01160c72.var_a5f3683b57323812.mdl delete();
    }

    if(isDefined(var_576d220b01160c72.var_806a6496796186d5)) {
      var_576d220b01160c72.var_806a6496796186d5 freescriptable();
    }

    if(isDefined(var_576d220b01160c72.var_7db32c3cd53761ed.clip)) {
      var_576d220b01160c72.var_7db32c3cd53761ed.clip delete();
    }

    if(isDefined(var_576d220b01160c72.var_7db32c3cd53761ed)) {
      var_576d220b01160c72.var_7db32c3cd53761ed freescriptable();
    }
  }

  if(level.var_d61ad599a05754c7.black_ichor_puddle) {
    level.var_d61ad599a05754c7.black_ichor_puddle delete();
  }

  foreach(player in level.players) {
    player compass::function_d397f80372a5b227(1);
    player clearsoundsubmix("sat_zm_mantis_boss");
    player.var_7ab4c9acb317c405 = undefined;
  }

  removeallcorpses();
  zm_quest::function_2850bf8c7015dc92(["zone_culdesac_1_f", "zone_culdesac_2_f", "zone_culdesac_3_f", "zone_culdesac_4_f"]);
  level.var_9c0d12c8f8edeb3d = undefined;
  level.var_528647642745abab = undefined;

  if(callback::exists("wave_spawner_zombie_spawned", &function_333ec2b69dfebcc5)) {
    callback::remove("wave_spawner_zombie_spawned", &function_333ec2b69dfebcc5);
  }

  utility::flag_clear("disable_special_round_visionset");
}

function function_cf748d91cfe5fdcd(var_978b6f32c19d8abb) {
  level endon(#"game_ended");

  if(!isDefined(var_978b6f32c19d8abb)) {
    var_978b6f32c19d8abb = "dark_energy_default_beam";
  }

  foreach(var_576d220b01160c72 in level.var_d61ad599a05754c7.var_dd5147eb36a3795b) {
    var_576d220b01160c72.var_2a55bb6ec946dc2e = playfxontagsbetweenclients(level._effect[var_978b6f32c19d8abb], level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd, "tag_origin", var_576d220b01160c72.mdl, "tag_origin");
  }

  wait 3;

  foreach(var_576d220b01160c72 in level.var_d61ad599a05754c7.var_dd5147eb36a3795b) {
    var_576d220b01160c72.var_2a55bb6ec946dc2e delete();
  }
}

function function_751266bed71d935b(var_9c6946a8afcc045d) {
  level endon(#"game_ended");
  var_4fa1d94391c58b44 = [];
  var_2f053bc0c21de249 = ["tag_fx_artery_1", "tag_fx_artery_2", "tag_fx_artery_3"];
  var_da1be300c89d31f7 = function_3105bc9ab0403481(level.var_d61ad599a05754c7.var_dd5147eb36a3795b);
  var_da9bee5b8d66c99f = getdvarfloat(@ "hash_ae7defbb15fa51c3", 1000);
  var_a2ede77459b37af3 = getdvarfloat(@ "hash_ded3f6e6f85f62cf", 800);
  var_eeedbfdbd588502f = 1;

  foreach(var_576d220b01160c72 in var_da1be300c89d31f7) {
    if(var_eeedbfdbd588502f && isDefined(var_9c6946a8afcc045d)) {
      zm_quest::stop_wave_spawner(var_9c6946a8afcc045d, undefined, 1);
      var_eeedbfdbd588502f = 0;
    }

    function_1ba2391749408110(var_576d220b01160c72.origin, var_da9bee5b8d66c99f, var_a2ede77459b37af3);
    var_c84e4aa5d17eebe4 = function_2b72987abf6f2cc9(var_576d220b01160c72.origin, var_2f053bc0c21de249);
    orb = utility::spawn_model(level.var_d61ad599a05754c7.var_2d7524092817db6, var_576d220b01160c72.origin, (0, 0, 0));
    orb utility::ent_flag_init("arc_complete");
    var_4fa1d94391c58b44[var_4fa1d94391c58b44.size] = orb;
    beam = undefined;
    orb thread function_6d42cc056aa84b69(var_576d220b01160c72.origin, var_c84e4aa5d17eebe4, beam, 6);
    wait getdvarfloat(@ "hash_c02a53e2ed30521d", 1.5);
  }

  foreach(orb in var_4fa1d94391c58b44) {
    if(isDefined(orb)) {
      orb utility::ent_flag_wait("arc_complete");
    }
  }
}

function private function_1ba2391749408110(origin, radius, launch_force) {
  a_zombies = getaiarrayinradius(origin, radius, zm_utility::function_bd2c15d9f0354e97());
  var_4b0880417c5579d5 = 0;
  var_f92d4bcf277897e5 = undefined;

  foreach(zombie in a_zombies) {
    if(!isalive(zombie)) {
      continue;
    }

    if(zombie == level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd) {
      continue;
    }

    var_c42adcceb0d7a35c = vectorNormalize(zombie.origin - origin);
    var_c42adcceb0d7a35c = (var_c42adcceb0d7a35c[0], var_c42adcceb0d7a35c[1], randomfloatrange(0.5, 1));
    zombie.var_b6fba264632f0984 = "orb_kill";
    zombie kill();

    if(!var_f92d4bcf277897e5 || var_4b0880417c5579d5 < var_f92d4bcf277897e5) {
      corpse = zombie getcorpseentity();

      if(isDefined(corpse)) {
        corpse startragdollfromimpact("torso_lower", var_c42adcceb0d7a35c * launch_force);
        var_4b0880417c5579d5++;
      }
    }

    waitframe();
  }
}

function private function_2b72987abf6f2cc9(origin, var_2f053bc0c21de249) {
  closest_dist = 999999;
  var_2ef38f8026f65fe6 = var_2f053bc0c21de249[0];

  foreach(tag in var_2f053bc0c21de249) {
    tag_pos = level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd gettagorigin(tag);

    if(isDefined(tag_pos)) {
      dist = distance(tag_pos, origin);

      if(dist < closest_dist) {
        closest_dist = dist;
        var_2ef38f8026f65fe6 = tag;
      }
    }
  }

  return var_2ef38f8026f65fe6;
}

function private function_3105bc9ab0403481(var_ca064db41c1c93d1) {
  if(!isDefined(level.players) || level.players.size == 0) {
    return var_ca064db41c1c93d1;
  }

  var_f3973ed7eb303996 = [];

  foreach(var_576d220b01160c72 in var_ca064db41c1c93d1) {
    closest_dist = 999999;

    foreach(player in level.players) {
      if(isalive(player) && player.sessionstate != "spectator") {
        dist = distance(var_576d220b01160c72.origin, player.origin);

        if(dist < closest_dist) {
          closest_dist = dist;
        }
      }
    }

    var_f3973ed7eb303996[var_f3973ed7eb303996.size] = closest_dist;
  }

  var_d7baec3546ee66db = [];
  var_d26964b5b0d32d8c = [];

  for(i = 0; i < var_ca064db41c1c93d1.size; i++) {
    var_b179b2e1fe9f724 = var_ca064db41c1c93d1[i];
    dist = var_f3973ed7eb303996[i];
    var_292cb4482a891e33 = var_d7baec3546ee66db.size;

    for(j = 0; j < var_d7baec3546ee66db.size; j++) {
      if(dist < var_d26964b5b0d32d8c[j]) {
        var_292cb4482a891e33 = j;
        break;
      }
    }

    for(j = var_d7baec3546ee66db.size; j > var_292cb4482a891e33; j--) {
      var_d7baec3546ee66db[j] = var_d7baec3546ee66db[j - 1];
      var_d26964b5b0d32d8c[j] = var_d26964b5b0d32d8c[j - 1];
    }

    var_d7baec3546ee66db[var_292cb4482a891e33] = var_b179b2e1fe9f724;
    var_d26964b5b0d32d8c[var_292cb4482a891e33] = dist;
  }

  return var_d7baec3546ee66db;
}

function private function_6d42cc056aa84b69(start_pos, var_6671c38229c16500, beam, duration) {
  self endon(#"death");
  var_f93a6e65a08021db = getdvarfloat(@ "hash_d8831c0be0fa6d27", 400);
  var_5a68c198259c4086 = getdvarfloat(@ "hash_3ba725bbdf367f6a", 80);
  var_4dc4621ccdb8236f = getdvarfloat(@ "hash_f6d029ca87ec1bf3", 2);
  var_956c1fab341d0053 = getdvarfloat(@ "hash_b3ddf7099f8dda23", 100);
  max_speed = getdvarfloat(@ "hash_69f570adcb687b84", 800);
  accel = getdvarfloat(@ "hash_b5a8b719181d7676", 300);
  var_913034dd2a3a074c = getdvarfloat(@ "hash_bdd8154711cb7ed0", 0.3);
  var_c1cc55df874fb57a = getdvarfloat(@ "hash_4d28dc36b7582d2c", 200);
  var_e1d5569952aaf3f4 = getdvarfloat(@ "hash_621fd6552439ea8", 0.1);
  var_6cb939899733cabd = getdvarfloat(@ "hash_7cbdc6280e4995d1", 0.4);
  var_686aa6deacb3c649 = duration * var_e1d5569952aaf3f4;
  var_6849a10f0e79fa02 = duration * var_6cb939899733cabd;
  end_pos = level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd gettagorigin(var_6671c38229c16500);
  var_41ceac1dca877dd4 = start_pos + (0, 0, var_f93a6e65a08021db);
  var_1b79315579b1df73 = lerp(var_41ceac1dca877dd4, end_pos, 0.5);
  self.var_b83dff08fe1cf88f = (0, 0, var_f93a6e65a08021db / var_686aa6deacb3c649);
  start_time = gettime();
  var_48ee71281f56f926 = start_time;

  while(true) {
    current_time = gettime();
    dt = (current_time - var_48ee71281f56f926) / 1000;
    var_48ee71281f56f926 = current_time;

    if(dt <= 0) {
      waitframe();
      continue;
    }

    elapsed = (current_time - start_time) / 1000;

    if(elapsed < var_686aa6deacb3c649) {
      var_b7ab7ada06b508be = elapsed / var_686aa6deacb3c649;
      target_speed = max_speed * 0.6;
      angle = var_b7ab7ada06b508be * var_4dc4621ccdb8236f * 360;
      var_727821f6d272c203 = (cos(angle) * var_5a68c198259c4086 * (1 - var_b7ab7ada06b508be), sin(angle) * var_5a68c198259c4086 * (1 - var_b7ab7ada06b508be), 0);
      target_pos = lerp(start_pos, var_41ceac1dca877dd4, var_b7ab7ada06b508be) + var_727821f6d272c203;
    } else if(elapsed < var_686aa6deacb3c649 + var_6849a10f0e79fa02) {
      var_b7ab7ada06b508be = (elapsed - var_686aa6deacb3c649) / var_6849a10f0e79fa02;
      target_pos = var_1b79315579b1df73;
      target_speed = var_956c1fab341d0053;
      var_84dfa51406ba2f60 = 4 * var_c1cc55df874fb57a * var_b7ab7ada06b508be * (1 - var_b7ab7ada06b508be);
      target_pos += (0, 0, var_84dfa51406ba2f60);
    } else {
      end_pos = level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd gettagorigin(var_6671c38229c16500);
      target_pos = end_pos;
      target_speed = max_speed;
    }

    var_ea40e0af76de736d = target_pos - self.origin;
    dist_to_target = length(var_ea40e0af76de736d);

    if(dist_to_target > 1) {
      var_ea40e0af76de736d = vectorNormalize(var_ea40e0af76de736d);
    }

    var_24795e5bce344006 = var_ea40e0af76de736d * target_speed;
    var_684bb82bc01c0a99 = var_24795e5bce344006 - self.var_b83dff08fe1cf88f;
    var_eb0aa50480cabe82 = accel * dt;

    if(length(var_684bb82bc01c0a99) <= var_eb0aa50480cabe82) {
      self.var_b83dff08fe1cf88f = var_24795e5bce344006;
    } else {
      self.var_b83dff08fe1cf88f += vectorNormalize(var_684bb82bc01c0a99) * var_eb0aa50480cabe82;
    }

    current_speed = length(self.var_b83dff08fe1cf88f);

    if(current_speed > 1) {
      var_f9799ea0b30393bf = vectorNormalize(self.var_b83dff08fe1cf88f);
      var_8c41ceb327043734 = lerp(var_f9799ea0b30393bf, var_ea40e0af76de736d, var_913034dd2a3a074c);
      self.var_b83dff08fe1cf88f = vectorNormalize(var_8c41ceb327043734) * current_speed;
    }

    self.origin += self.var_b83dff08fe1cf88f * dt;

    if(distance(self.origin, end_pos) < 30) {
      break;
    }

    waitframe();
  }

  if(isDefined(beam)) {
    beam delete();
  }

  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd setscriptablepartstate("sound_spirit_converge_riser", "off");
  playFXOnTag(utility::getfx("aeon_ball_hit_impact_heart"), level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd, "tag_origin");
  playsoundatpos(self.origin, "evt_mantis_boss_spirit_impact_heart");
  namespace_1b588bdb5b6833ae::function_69ff524cca32dbff(level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd, start_pos);
  var_44565a0562dc1be7 = level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd gettagorigin("j_mainroot");
  var_7e73ee8f896fe29e = getdvarfloat(@ "hash_ac91a0d1b5a39789", 0.3);
  var_93aca2edcc4a7d52 = self.origin;
  var_fa8129de69f953b = gettime();

  while((gettime() - var_fa8129de69f953b) / 1000 < var_7e73ee8f896fe29e) {
    t = (gettime() - var_fa8129de69f953b) / 1000 / var_7e73ee8f896fe29e;
    t = clamp(t, 0, 1);
    var_44565a0562dc1be7 = level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd gettagorigin("j_mainroot");
    self.origin = lerp(var_93aca2edcc4a7d52, var_44565a0562dc1be7, t);
    waitframe();
  }

  utility::ent_flag_set("arc_complete");
  self delete();
}

function function_1d105e8b51d70eff(var_9c6946a8afcc045d) {
  level endon(#"game_ended");
  level utility::flag_wait("boss_fight_phase_1_start");

  if(!getdvarint(@ "hash_ffcbf794cfa6a866", 1)) {
    return;
  }

  var_6293cc2c83970c1 = function_fa97fb842a7ca263(level.var_d61ad599a05754c7.var_13479f929b9bc1de[var_9c6946a8afcc045d]);
  var_25968e87e65d6312 = level.var_d61ad599a05754c7.var_13479f929b9bc1de[var_9c6946a8afcc045d].var_f69a07035e9429ea;
  round_difficulty = function_b80976b7930587b4();

  if(var_25968e87e65d6312 == 0) {
    var_25968e87e65d6312 = undefined;
  }

  if(zm_utility::get_round_number() > round_difficulty) {
    round_difficulty = zm_utility::get_round_number();
  }

  if(!callback::exists("wave_spawner_zombie_spawned", &function_333ec2b69dfebcc5)) {
    callback::add("wave_spawner_zombie_spawned", &function_333ec2b69dfebcc5);
  }

  level thread zm_quest::function_c058b90bfd86cc05(var_9c6946a8afcc045d, var_6293cc2c83970c1, round_difficulty, 1, &function_23a351ccaacb44e7, 0, 0, var_25968e87e65d6312, 1);
}

function private function_333ec2b69dfebcc5(params) {
  params.zombie.no_powerups = 1;
  params.zombie.var_50c96a5c56dab386 = &function_23a351ccaacb44e7;
  params.zombie.var_3560a025e5b8ce5f = 1;

  if(params.zombie.subclass == "zombie_methone") {
    params.zombie zombie_utils::function_a8ce00e0448cb6f0("run", "zm_quest", 6);
  }
}

function private function_23a351ccaacb44e7() {
  var_91df80e0d510012c = level.var_d61ad599a05754c7.var_83c9c894d37ea5fa;
  var_245f1c4b1d5b3e81 = 1;
  zombie_droppos = self.origin;
  var_16bbbc8e16421337 = {
    #droppos: zombie_droppos ?? self.origin, #dropquantity: var_245f1c4b1d5b3e81, #droplist: var_91df80e0d510012c
  };
  return var_16bbbc8e16421337;
}

function function_3176083662ac618d(var_f1fbc291f2430b1e, var_5814fe12b7d50d9a = 1) {
  if(self.var_7db32c3cd53761ed && self.var_7db32c3cd53761ed.clip) {
    if(var_f1fbc291f2430b1e) {
      if(var_5814fe12b7d50d9a) {
        self.var_7db32c3cd53761ed setscriptablepartstate("model", "init");
      } else {
        self.var_7db32c3cd53761ed setscriptablepartstate("model", "hide");
        function_e011a38fb72082ab(self);
      }

      self.var_7db32c3cd53761ed.clip.origin = self.var_7db32c3cd53761ed.clip.original_position;
      self.var_7db32c3cd53761ed.origin = self.var_7db32c3cd53761ed.original_position;
      self.var_7db32c3cd53761ed.clip solid();
      self.var_7db32c3cd53761ed.clip disconnectPaths();
      thread function_673276582f1dc018();
      return;
    }

    self.var_7db32c3cd53761ed setscriptablepartstate("model", "hide");
    self notify(#"hash_96224f6d3d98da8b");
    function_e011a38fb72082ab(self);
    wait 4;
    self.var_7db32c3cd53761ed.origin = self.var_7db32c3cd53761ed.original_position + (0, 0, 1000);
    self.var_7db32c3cd53761ed.clip notsolid();
    self.var_7db32c3cd53761ed.clip connectpaths();
    self.var_7db32c3cd53761ed.clip.origin = self.var_7db32c3cd53761ed.clip.original_position + (0, 0, 1000);
  }
}

function private function_673276582f1dc018() {
  self endon(#"hash_96224f6d3d98da8b");
  wait 1;

  while(true) {
    var_1852ba9fa0ffcf45 = getplayersinradius(self.origin, 100);

    foreach(player in var_1852ba9fa0ffcf45) {
      direction = vectornormalize2(player.origin - self.origin);
      dist = distance2d(player.origin, self.origin);
      player setOrigin(getclosestpointonnavmesh(player.origin + direction * (150 - dist) + (0, 0, 20)), 0);
    }

    wait 0.5;
  }
}

function function_b7b948c5250821a4() {
  if(level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd.subclass != "zombie_aeon") {
    return;
  }

  namespace_1b588bdb5b6833ae::function_a31680b57c8f7950(level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd);
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd waittill(#"hash_e9c6fa4bf7e02350");
  target_pos = self.origin;
  var_2f053bc0c21de249 = ["tag_fx_artery_1", "tag_fx_artery_2", "tag_fx_artery_3"];
  var_4c19c47296b0ea53 = ["artery1_flash", "artery2_flash", "artery3_flash"];
  closest_dist = 999999;
  var_2b594ae1ca52c48 = level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd.origin;
  var_fe461e08bb25eb94 = undefined;

  for(idx = 0; idx < var_2f053bc0c21de249.size; idx++) {
    tag = var_2f053bc0c21de249[idx];
    tag_pos = level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd gettagorigin(tag);

    if(isDefined(tag_pos)) {
      dist = distance(tag_pos, target_pos);

      if(dist < closest_dist) {
        closest_dist = dist;
        var_2b594ae1ca52c48 = tag_pos;
        var_fe461e08bb25eb94 = idx;
      }
    }
  }

  if(isDefined(var_fe461e08bb25eb94)) {
    level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd utility::function_7c10ea82c1e305b8(var_4c19c47296b0ea53[var_fe461e08bb25eb94], "on_ichor");
  }

  ball = utility::spawn_model(level.var_d61ad599a05754c7.var_cca965b84c48b00f, var_2b594ae1ca52c48, (0, 0, 0));
  var_b7d16c56a5ef007c = 100;
  var_1110feb6d3ac4b27 = 2;
  playsoundatpos(var_2b594ae1ca52c48, #"hash_6c5264ff1c9cb011");
  ball thread function_ccddf77015a51d32(var_2b594ae1ca52c48, target_pos, var_b7d16c56a5ef007c, var_1110feb6d3ac4b27);
  ball waittill(#"arc_complete");
  ball.origin = target_pos;
  ball setscriptablepartstate("base", "explode");
  function_3176083662ac618d(1);
  wait 0.5;

  if(isDefined(ball)) {
    ball delete();
  }
}

function private function_ccddf77015a51d32(start_pos, end_pos, var_b7d16c56a5ef007c, duration) {
  self endon(#"death");
  start_time = gettime();
  end_time = start_time + duration * 1000;

  while(gettime() < end_time) {
    current_time = gettime();
    t = (current_time - start_time) / duration * 1000;
    t = clamp(t, 0, 1);
    var_d515817c5c182799 = lerp(start_pos, end_pos, t);
    var_84dfa51406ba2f60 = 4 * var_b7d16c56a5ef007c * t * (1 - t);
    self.origin = (var_d515817c5c182799[0], var_d515817c5c182799[1], var_d515817c5c182799[2] + var_84dfa51406ba2f60);
    waitframe();
  }

  self.origin = end_pos;
  self notify(#"arc_complete");
}

function function_e011a38fb72082ab(var_fd0b3d0ef5a1f9f) {
  var_1e2f9bd06aed5618 = var_fd0b3d0ef5a1f9f.script_noteworthy + "_finish_released";

  if(isDefined(var_1e2f9bd06aed5618)) {
    level utility::flag_set(var_1e2f9bd06aed5618);
  }

  var_fd0b3d0ef5a1f9f.var_e61c44d82036fd3e = 1;
}

function function_d1ae908624012179() {
  var_ebf5dd32e0a9ded3 = utility::getent_or_struct_array("boss_fight_barrier", "script_noteworthy");

  foreach(var_f2b4cfcb58285092 in var_ebf5dd32e0a9ded3) {
    var_f2b4cfcb58285092 show();
    var_f2b4cfcb58285092 disconnectPaths();
  }

  var_27ea46c324a867a6 = utility::getStructArray("boss_fight_barrier", "targetname");

  foreach(Barrier in var_27ea46c324a867a6) {
    if(!isDefined(Barrier.sbl)) {
      Barrier.sbl = spawnscriptable("sat_zm_sat_scriptable_mantis_boss_fight_energy_barrier", Barrier.origin, Barrier.angles);
      Barrier.sbl setscriptablepartstate("base", "boss_barrier");
    }
  }
}

function function_908d83d7abfab440() {
  var_ebf5dd32e0a9ded3 = utility::getent_or_struct_array("boss_fight_barrier", "script_noteworthy");

  foreach(var_f2b4cfcb58285092 in var_ebf5dd32e0a9ded3) {
    var_f2b4cfcb58285092 hide();
    var_f2b4cfcb58285092 connectpaths();
  }

  var_27ea46c324a867a6 = utility::getStructArray("boss_fight_barrier", "targetname");

  foreach(Barrier in var_27ea46c324a867a6) {
    if(isDefined(Barrier.sbl)) {
      Barrier.sbl freescriptable();
    }
  }
}

function function_9ac001a7367271d4(var_2b7348b1806f5bd3, var_9c6946a8afcc045d) {
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd thread utility::thread_on_notify("scar_exposed", &function_9cc2b48802345520);

  if(var_2b7348b1806f5bd3) {
    var_37f989f733c53ee1 = getdvarfloat(@ "hash_56251d7344b2f255", 3);
    level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd thread zombie_aeon::function_9c6c273abc4252f2(var_37f989f733c53ee1);
    var_13479f929b9bc1de = level.var_d61ad599a05754c7.var_13479f929b9bc1de[var_9c6946a8afcc045d];

    if(isDefined(var_13479f929b9bc1de)) {
      level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd namespace_7bea111065a57544::function_e20231e798d819c3(var_13479f929b9bc1de.var_f39854a7b3fd8dd8 ?? 1);
    }

    level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd thread utility::delaythread(5, &zombie_aeon::function_7059b85a384fcc35);
    level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd thread utility::delaythread(5, &namespace_d04d766be51d04ca::function_5ce011b9f8892d6d);
    level.var_d61ad599a05754c7 thread function_97832e2b1bc2aac7(var_9c6946a8afcc045d);
    return;
  }

  level.var_d61ad599a05754c7 notify(#"hash_f857d196d56ce06d");
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd thread namespace_d04d766be51d04ca::function_6315aec8c403efb5();
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd thread namespace_eafdfed25a469c69::function_54ad3980e4eebee7(level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd);
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd utility::ent_flag_clear("damage_phase_intro");
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd zombie_aeon::function_a34a5a90d0c71e7b(0);
}

function function_97832e2b1bc2aac7(var_9c6946a8afcc045d) {
  level endon(#"game_ended");
  self endon(#"hash_f857d196d56ce06d");

  while(true) {
    self.var_469a4c6b75d9c6cd waittill(#"hash_a628d3786516c7ae", amount, attacker);

    if(!isPlayer(attacker) || (amount ?? 0) == 0) {
      continue;
    }

    if(isDefined(var_9c6946a8afcc045d)) {
      var_f02dff8823714343 = self.var_469a4c6b75d9c6cd.health / self.var_469a4c6b75d9c6cd.maxhealth;

      if(var_f02dff8823714343 <= self.var_13479f929b9bc1de[var_9c6946a8afcc045d].healthpercentage) {
        self.var_469a4c6b75d9c6cd.health = clamp(self.var_469a4c6b75d9c6cd.health, int(self.var_13479f929b9bc1de[var_9c6946a8afcc045d].healthpercentage * self.var_469a4c6b75d9c6cd.maxhealth), self.var_469a4c6b75d9c6cd.maxhealth);
        var_494f354dfe56bbcb = 1;
      }
    }

    if(var_494f354dfe56bbcb) {
      level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd zombie_aeon::function_e81e91da9d7f3d31();
    }

    waitframe();
  }
}

function private function_ebeb87a0598ed2c2(params) {
  wait getdvarfloat(@ "hash_b0b9dc2378d3dcf2", 0.5);
  var_b0ea067682dddd6d = params.origin;
  var_26a6fc0148d48b18 = playerphysicstrace(var_b0ea067682dddd6d, var_b0ea067682dddd6d - (0, 0, 2000));
  var_a8095486e261d059 = utility::spawn_model("tag_origin_mantis_boss_death_energy", var_26a6fc0148d48b18);
  wait getdvarfloat(@ "hash_19ef9f03f3e1191b", 15.5);

  if(var_a8095486e261d059) {
    var_a8095486e261d059 delete();
  }
}

function private function_d3999cfbe98b40b4() {
  level endon(#"game_ended");
  ground_pos = playerphysicstrace(self.origin, self.origin - (0, 0, 2000));
  ground_pos -= (0, 0, getdvarint(@ "hash_deca469a3de25818", 5));
  var_fe35d80393ea7662 = utility::spawn_model(level.var_d61ad599a05754c7.var_e7ac82c3d3ba5912, ground_pos, (0, 0, 0));

  if(!isDefined(var_fe35d80393ea7662)) {
    return;
  }

  var_fe35d80393ea7662 endon(#"death");
  level.var_d61ad599a05754c7.black_ichor_puddle = var_fe35d80393ea7662;
  var_332c4a4eed24a275 = getdvarfloat(@ "hash_97219fd7cffa6f17", level.var_d61ad599a05754c7.var_6d40b3416ad02400 ?? 220);
  var_2800942f9de764f1 = getdvarfloat(@ "hash_dbc4ea863c5b9a8f", level.var_d61ad599a05754c7.var_d605a9a2b97e045d ?? 0.5);

  var_fe35d80393ea7662 thread function_ffe3de5b43881feb(var_332c4a4eed24a275);

  if(getdvarint(@ "hash_a38ca78064323ed9", 0) <= 0) {
    return;
  }

  while(isDefined(var_fe35d80393ea7662)) {
    var_332c4a4eed24a275 = getdvarfloat(@ "hash_97219fd7cffa6f17", level.var_d61ad599a05754c7.var_6d40b3416ad02400 ?? 300);
    var_a7af9f96cd73e606 = getdvarint(@ "hash_d9ca83948b225684", level.var_d61ad599a05754c7.var_b88224dba6887bbf ?? 60);
    var_18e74ff6f94ae249 = getdvarfloat(@ "hash_db2f7112ee24dae3", level.var_d61ad599a05754c7.var_c2bc6cf99d373c89 ?? 0.5);
    var_7ea92afcdfa95db7 = getdvarfloat(@ "hash_e39a5626287ab1e1", level.var_d61ad599a05754c7.var_4fb44c4b10c953f7 ?? 1);
    var_2800942f9de764f1 = getdvarfloat(@ "hash_dbc4ea863c5b9a8f", level.var_d61ad599a05754c7.var_d605a9a2b97e045d ?? 0.5);

    foreach(player in level.players) {
      if(!isalive(player)) {
        continue;
      }

      var_e0741adefdb3d35b = distance2d(player.origin, var_fe35d80393ea7662.origin);

      if(var_e0741adefdb3d35b <= var_332c4a4eed24a275) {
        var_f24666df89202d97 = player utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_phd_flopper", #"phdflopper_safe_slide") && player issprintsliding();

        if(player isonground() && !var_f24666df89202d97) {
          if(!player utility::ent_flag("ichor_puddle_damaged")) {
            player utility::ent_flag_set("ichor_puddle_damaged");
            player thread utility::ent_flag_clear_delayed("ichor_puddle_damaged", var_2800942f9de764f1);
            level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd.var_2a10eeffc2e8566e = 1;
            player dodamage(var_a7af9f96cd73e606, var_fe35d80393ea7662.origin, level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd, self, "MOD_TRIGGER_HURT", "none");
            level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd.var_2a10eeffc2e8566e = 0;
            player effect_slow::slow("black_ichor_puddle", var_18e74ff6f94ae249, var_7ea92afcdfa95db7, self);
          }
        } else if(player effect_slow::function_c1be3c9f2d0b92d2("black_ichor_puddle")) {
          player effect_slow::function_80a4bd13b5ba303a("black_ichor_puddle");
        }

        continue;
      }

      if(player effect_slow::function_c1be3c9f2d0b92d2("black_ichor_puddle")) {
        player effect_slow::function_80a4bd13b5ba303a("black_ichor_puddle");
      }
    }

    waitframe();
  }
}

function private function_6b01801b08f66717() {
  if(zm_utility::get_round_number() >= 100) {
    zm_lighting_visionset::function_f053ebab73d5907e();
    overlord::playevent("zm_special_round_start_vo", level.players, undefined, 1);
    namespace_87f0903b1036fcc3::function_a6c7368673e53767();
  }
}

function private function_9504b8fbe743abec() {
  if(zm_utility::get_round_number() >= 100) {
    zm_lighting_visionset::function_48532c8b58f4b0b3();
    level notify(#"hash_15b37960176646dd");
  }
}

function function_b80976b7930587b4() {
  assert(isDefined(level.var_d61ad599a05754c7));
  num_players = level.players.size;

  if(num_players <= 1) {
    return level.var_d61ad599a05754c7.var_6b7fb2da3cdf5121;
  }

  if(num_players <= 2) {
    return level.var_d61ad599a05754c7.var_6b83b8da3ce3542a;
  }

  if(num_players <= 3) {
    return level.var_d61ad599a05754c7.var_6b889eda3ce943d3;
  }

  return level.var_d61ad599a05754c7.var_6b8ca4da3ced46dc;
}

function private function_aab4b169152f5aa() {
  var_bad061196adfcf56 = getdvarfloat(@ "hash_9b67bd32fb2f3b8b", -300);
  var_c17b6de3dca9345b = utility::getStruct("final_teleport_pos", "targetname");
  var_4a9091b6877038c3 = utility::getStructArray(var_c17b6de3dca9345b.target, "targetname");

  foreach(pos in var_4a9091b6877038c3) {
    if(pos.script_noteworthy == "player_position") {
      var_4f83923d821b85b3 = level.var_d61ad599a05754c7.origin + (0, 0, var_bad061196adfcf56) - pos.origin;
      pos.angles = vectortoangles(var_4f83923d821b85b3);
    }
  }
}

function private on_player_spawned(params) {
  if(utility::flag("start_boss_fight")) {
    namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
    wait 1;
    function_9cc2b48802345520();
  }
}

function private function_9cc2b48802345520() {
  var_60c99a09945a608e = isalive(level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd) && !level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd utility::ent_flag("scar_exposed");

  if(!var_60c99a09945a608e && isalive(level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd)) {
    level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd thread namespace_83b3fe93c7a4b9b4::function_66e81c3fd801351d();
    return;
  }

  foreach(player in level.players) {
    if(isalive(level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd)) {
      if(var_60c99a09945a608e) {
        player namespace_83b3fe93c7a4b9b4::function_e5a4de300c61a650();
      }

      continue;
    }

    player namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
  }
}

function private function_eb01f6136d951686() {
  foreach(player in level.players) {
    if(!isalive(player) || player.sessionstate == "spectator") {
      player lower_message::setlowermessageomnvar("clear_lower_msg");
      player thread playerlogic::spawnplayer();

      if(!isalive(player) || player.sessionstate == "spectator") {
        player utility::waittill_any_timeout(5, "spawned_player");
      }
    }

    if(player::isinlaststand(player)) {
      player laststand::exit("last_stand_revived", player);
    }

    if(!isalive(player) || player.sessionstate == "spectator") {
      player thread playerlogic::spawnplayer();

      if(!isalive(player) || player.sessionstate == "spectator") {
        player utility::waittill_any_timeout(5, "spawned_player");
      }
    }
  }
}

function function_fa97fb842a7ca263(var_13479f929b9bc1de) {
  values = [var_13479f929b9bc1de.var_40e398426f4b9df9, var_13479f929b9bc1de.var_40e89e426f51d402, var_13479f929b9bc1de.var_40eca4426f55d70b, var_13479f929b9bc1de.var_40f0aa426f59da14];
  return values[clamp(level.players.size, 1, 4) - 1];
}

function function_d290ffaebf93d4d6(spawnlist) {
  values = [spawnlist.var_aa9fc89d1348d2a0, spawnlist.var_aaacda9d13570ebb, spawnlist.var_aaa7d49d1350d8b2, spawnlist.var_aab5e69d136147cd];
  return values[clamp(level.players.size, 1, 4) - 1];
}

function function_d15951201200bcaa(var_13479f929b9bc1de) {
  values = [var_13479f929b9bc1de.var_c45010eddd8b39bc, var_13479f929b9bc1de.var_c45d22eddd9975d7, var_13479f929b9bc1de.var_c4591ceddd9572ce, var_13479f929b9bc1de.var_c4431eeddd7d4401];
  return values[clamp(level.players.size, 1, 4) - 1];
}

function function_32ec661281f1622f() {
  values = [level.var_d61ad599a05754c7.var_309ee00c69f0c927, level.var_d61ad599a05754c7.var_3091ce0c69e28d0c, level.var_d61ad599a05754c7.var_3095d40c69e69015, level.var_d61ad599a05754c7.var_3088e20c69d89a5a];
  return values[clamp(level.players.size, 1, 4) - 1];
}

function function_c4f4abcd0b650f8a() {
  values = [level.var_d61ad599a05754c7.var_f1523af5d7397654, level.var_d61ad599a05754c7.var_f15f2cf5d7476c0f, level.var_d61ad599a05754c7.var_f15b26f5d7436906, level.var_d61ad599a05754c7.var_f14528f5d72b3a39];
  return values[clamp(level.players.size, 1, 4) - 1];
}

function private function_e83b11eb8fabc062(params = []) {
  if(arraycontains(params, "weapons")) {
    level thread function_5f0a50b61f3da74c();
    params = arrayremove(params, "weapons");
  }

  zm_utility::open_sesame();
  function_9ed41066e44473e();
  n_round = function_b80976b7930587b4();

  foreach(param in params) {
    if(issubstr(param, "round")) {
      n_round = int(removesubstr(param, "round"));
    }
  }

  zm_round_logic::function_68bdb49c82c0f892(n_round);

  if(arraycontains(params, "natural")) {
    wait 5;
    zm_quest::function_11b75e2232ce3d4(["prepare_final_fight", 1]);
    wait 2;
    level utility::flag_set("twins_warning_vo_done");
    level utility::flag_set("start_boss_fight");
    return;
  }

  var_c17b6de3dca9345b = utility::getStruct("final_teleport_pos", "targetname");

  foreach(player in level.players) {
    level thread namespace_152f7b00a4d40a84::function_cbb08198e7c84adf(var_c17b6de3dca9345b, player, undefined, undefined, 0.25, 0.25);
  }

  wait 1;
  level zm_quest::function_317ab028e5aff982();
  level thread start_boss_fight();
  level.players[0] waittill(#"fasttravel_finished");
}

function private function_5f0a50b61f3da74c() {
  foreach(player in level.players) {
    player thread function_e5292169f3b94171();
  }
}

function private function_8f794cbebf51923e(params) {
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd kill();
}

function private function_e5292169f3b94171() {
  self notify(#"hash_1fc5fbf429c777da");
  self endon(#"hash_1fc5fbf429c777da");
  player = self;
  player zombie_augments::function_eae5368ab01aaa9f();
  player zombie_augments::function_6dec499dd490fc54();
  player zombie_augments::function_ae34f860566cce0b(3, 1);
  player equipment_mp::giveequipment("equip_decoy", "secondary");

  if(getdvarint(@ "hash_348d280a97829389", 0) || getdvarint(@ "hash_6dc3ee14c4a05c36", 0)) {
    weapon_rarity = 3;
    var_86f6be54bad92b97 = 2;
  } else {
    weapon_rarity = 4;
    var_86f6be54bad92b97 = 3;
  }

  ammo_mods = ["brainrot", "deadwire", "napalmburst", "cryofreeze", "shadowvortex", "lightray"];
  killstreaks = ["dawg"];
  var_30d4e33cc4e1705f = utility::array_random(["super_aether_shroud"]);
  thread perkpackage::perkpackage_givedebug(var_30d4e33cc4e1705f);

  if(laststand::function_7072b516e6cffb7c() == 0) {
    player laststand::function_a2e03a85015b1897();
  }

  player zombie_perks::function_89001bef9994a3cb();
  player zombie_perks::give_perk("specialty_juggernog");
  player zombie_perks::give_perk("specialty_quickrevive");
  player zombie_perks::give_perk("specialty_speedcola");
  player zombie_perks::give_perk("specialty_staminup");
  player zombie_perks::give_perk("specialty_elemental_pop");
  player zombie_perks::give_perk("specialty_phd_flopper");
  player zombie_perks::give_perk("specialty_death_perception");
  player zombie_perks::give_perk("specialty_deadshot");
  player zombie_perks::give_perk("specialty_m_mod");
  player zombie_perks::give_perk("specialty_d_mod");
  player zombie_perks::give_perk("specialty_w_mod");
  player zombie_perks::give_perk("specialty_vulture_aid");
  player zombie_perks::give_perk("specialty_z_mod");
  player namespace_74c85f0ddf2d285f::function_fdbe2cad6d8bb7e7(3);
  player armor::setarmorhealth(player.maxarmorhealth);
  player armor::function_164c824617d7e8d7(armor::function_db9ebf086f67fe92());
  player currency::add_currency_amount(#"essence", 50000);
  player killstreaks::awardkillstreak(utility::array_random(killstreaks), "other", undefined, undefined, undefined, 1);
  player thread zm::function_a0f3dbdf8009cf91();
  weapon = player function_cb38c050042391c5();
  player item_weapon::function_40e1cbd0e1f47d1a(weapon, weapon_rarity);
  weapon = player pack_a_punch::pap_weapon(weapon, int(max(var_86f6be54bad92b97 - 1, 0)));
  player function_692765e1fece04ba(weapon, ammo_mods);

  if(isarray(weapon) && isweapon(weapon[1])) {
    weapon = weapon[1];
  } else {
    weapon = player function_cb38c050042391c5();
  }

  weapon = player pack_a_punch::pap_weapon(weapon, int(max(var_86f6be54bad92b97 - 1, 0)));
  player item_weapon::function_40e1cbd0e1f47d1a(weapon, weapon_rarity);
  player function_692765e1fece04ba(weapon, ammo_mods);
  wait 10;
  player thread zm::function_1693f9e934b707ea(undefined, var_86f6be54bad92b97);
  player thread zm::function_1693f9e934b707ea(undefined, var_86f6be54bad92b97);
  drop_pos = (0, 0, 0);
  forward = anglesToForward(player getplayerangles());
  drop_pos = player.origin + forward * 100;
  drop_pos = utility::drop_to_ground(drop_pos, 100) + (0, 0, 8);
  item_bundle_name = "zm_sat_item_weapon_ww_mantis_upgraded";
  item_bundle = getscriptbundle(hashcat(%"itemspawnentry:", item_bundle_name));
  spawn_options = common_item::function_b5f9898fe07a29f9(player);
  spawn_options.var_545526f5ef64607 = 3;
  common_item::function_61c2c0251e742ffd(item_bundle, 1, spawn_options);
}

function private function_692765e1fece04ba(weapon, ammo_mods) {
  ammomodname = utility::array_random(ammo_mods);
  var_ace202d0c6b9306a = 0;

  while(!isDefined(level.ammo_mods[ammomodname])) {
    ammomodname = utility::array_random(ammo_mods);
    var_ace202d0c6b9306a++;

    if(var_ace202d0c6b9306a > 10) {
      ammomodname = undefined;
    }
  }

  ammo_mod::add_ammo_mod_to_weapon(weapon, ammomodname);
}

function private function_cb38c050042391c5() {
  self endon(#"disconnect");
  currentweapon = self getcurrentweapon();

  while(isnullweapon(currentweapon)) {
    currentweapon = self getcurrentweapon();
    waitframe();
  }

  return currentweapon;
}

function function_6a90a91d05624680() {
  devgui::function_9082edeb5db93280("<dev string:x58>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x77>", "<dev string:x77>", &function_e83b11eb8fabc062);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x88>", "<dev string:x88>", &function_8f794cbebf51923e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x92>", "<dev string:x92>", &function_d1ae908624012179);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xa7>", "<dev string:xa7>", &function_908d83d7abfab440);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xbc>", "<dev string:xbc>", &function_d608e6ed62154c86);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xd1>", "<dev string:xd1>", &function_69cb12bb29bf866d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xe4>", "<dev string:xe4>", &function_80b35ac313e6a8e2);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xfb>", "<dev string:xfb>", &function_226bc3f3cca50b35);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x10a>", "<dev string:x10a>", &function_f322d9aa6676c4a6);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x11c>", "<dev string:x11c>", &zm_sat_mantis::function_a15e37d395e34804);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x12f>", "<dev string:x12f>", &zm_sat_mantis::function_ae0561e420148611);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x142>", "<dev string:x142>", &function_a1ec0ac5f4056638);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x15a>", "<dev string:x15a>", &function_8c47fd1ce0207927);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x172>", "<dev string:x172>", &function_8c5cef3223543e2b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x18a>", "<dev string:x18a>", &namespace_c0ad15bbf86ee996::function_9f561d4f4d60fb3a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1a2>", "<dev string:x1b9>", &function_cf8939edc623b5df);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1d0>", "<dev string:x1e1>", &function_3cd7c9d7154b92f5);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1f2>", "<dev string:x20d>", &namespace_c0ad15bbf86ee996::function_e98f3fbae03fdc2d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x228>", "<dev string:x240>", &namespace_c0ad15bbf86ee996::function_f482f48de1d461b0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x258>", "<dev string:x277>", &namespace_c0ad15bbf86ee996::function_47f12e7413a9f3ba);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x295>", "<dev string:x2b1>", &function_e0596c10bb37dba1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2ce>", "<dev string:x2e8>", &function_b6f95c18c9ad3d6d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x308>", "<dev string:x31c>", &function_73b6369b5929f91a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x330>", "<dev string:x349>", &function_594001b7886fd315);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x362>", "<dev string:x379>", &function_6e91b80c77b8fa47);
  devgui::function_77df7fe7dd273e10();
}

function private function_f322d9aa6676c4a6() {
  level.var_d61ad599a05754c7 thread namespace_a2abfbbbd7a9852f::function_26586a1abc6350ac();
}

function private function_69cb12bb29bf866d() {
  foreach(var_576d220b01160c72 in level.var_d61ad599a05754c7.var_dd5147eb36a3795b) {
    foreach(var_1e24c5c41e3bbe13 in var_576d220b01160c72.var_5374fb111c0954f1) {
      if(var_1e24c5c41e3bbe13.sbl) {
        var_1e24c5c41e3bbe13.sbl destructible::destroy();
      }
    }
  }

  foreach(var_576d220b01160c72 in level.var_d61ad599a05754c7.var_dd5147eb36a3795b) {
    function_e011a38fb72082ab(var_576d220b01160c72);
  }

  foreach(var_576d220b01160c72 in level.var_d61ad599a05754c7.var_dd5147eb36a3795b) {
    level utility::flag_set(var_576d220b01160c72.script_noteworthy + "<dev string:x39c>");
  }

  wait 5;
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd zombie_aeon::function_e81e91da9d7f3d31();
}

function private function_d608e6ed62154c86() {
  var_f7cae0277fefc0e4 = utility::getStruct("<dev string:x3ab>", "<dev string:x3b6>");
  playFX(level._effect["<dev string:x3c1>"], var_f7cae0277fefc0e4.origin);
}

function private function_80b35ac313e6a8e2() {
  foreach(var_576d220b01160c72 in level.var_d61ad599a05754c7.var_dd5147eb36a3795b) {
    foreach(var_d5cfbfa108129a4e in var_576d220b01160c72.var_6b70d581e6e6843c) {
      var_d5cfbfa108129a4e thread namespace_a2abfabbd7a982fc::function_28e89d5352ed47e2(5);
    }
  }
}

function private function_226bc3f3cca50b35() {
  foreach(var_576d220b01160c72 in level.var_d61ad599a05754c7.var_dd5147eb36a3795b) {
    foreach(var_d5cfbfa108129a4e in var_576d220b01160c72.var_6b70d581e6e6843c) {
      var_d5cfbfa108129a4e thread namespace_a2abfabbd7a982fc::function_2605e805cf8b8cc6(100, 5);
    }
  }
}

function function_a1ec0ac5f4056638() {
  function_8b15006049502df0();
}

function function_8c47fd1ce0207927() {
  function_8b15006049502df0(0);
}

function private function_8c5cef3223543e2b() {
  foreach(var_576d220b01160c72 in level.var_d61ad599a05754c7.var_dd5147eb36a3795b) {
    level utility::flag_set_array(var_576d220b01160c72.wait_flags);
    function_e011a38fb72082ab(var_576d220b01160c72);
  }
}

function private function_3cd7c9d7154b92f5() {
  spawnscriptable(%"sat_zm_sat_scriptable_mantis_boss_dome", devgui::function_97024c0a6d1256a6(), (0, 0, 0));
}

function private function_cf8939edc623b5df() {
  if(!isDefined(level.var_b7a212a3dc7dfc05)) {
    level.var_b7a212a3dc7dfc05 = 0;
  }

  if(!level utility::flag("<dev string:x3d6>")) {
    level thread start_boss_fight();
    level utility::flag_wait("<dev string:x3ec>");
    level utility::flag_set("<dev string:x3d6>");
  }

  level.var_b7a212a3dc7dfc05 = !level.var_b7a212a3dc7dfc05;

  if(level.var_b7a212a3dc7dfc05) {
    foreach(var_576d220b01160c72 in level.var_d61ad599a05754c7.var_dd5147eb36a3795b) {
      var_576d220b01160c72 function_3176083662ac618d(0, 0);
    }

    foreach(var_576d220b01160c72 in level.var_d61ad599a05754c7.var_dd5147eb36a3795b) {
      var_576d220b01160c72.var_2a55bb6ec946dc2e = playfxontagsbetweenclients(utility::getfx("<dev string:x405>"), level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd, "<dev string:x41f>", var_576d220b01160c72.mdl, "<dev string:x41f>");
    }

    return;
  }

  foreach(var_576d220b01160c72 in level.var_d61ad599a05754c7.var_dd5147eb36a3795b) {
    var_576d220b01160c72 function_3176083662ac618d(0, 0);
  }

  foreach(var_576d220b01160c72 in level.var_d61ad599a05754c7.var_dd5147eb36a3795b) {
    var_576d220b01160c72.var_2a55bb6ec946dc2e delete();
  }
}

function private function_73b6369b5929f91a() {
  var_55cf282fdf7d334a = getdvarint(@ "hash_ffcbf794cfa6a866", 1);
  var_cb5d7b0c84fd0441 = !var_55cf282fdf7d334a;
  setDvar(@ "hash_ffcbf794cfa6a866", var_cb5d7b0c84fd0441);

  if(var_cb5d7b0c84fd0441) {
    iprintlnbold("<dev string:x42a>");
    return;
  }

  iprintlnbold("<dev string:x446>");
}

function function_e0596c10bb37dba1() {
  if(!isDefined(level.var_d61ad599a05754c7) || !isDefined(level.var_d61ad599a05754c7.var_dd5147eb36a3795b)) {
    iprintlnbold("<dev string:x463>");
    return;
  }

  if(!isDefined(level.players) || level.players.size == 0) {
    iprintlnbold("<dev string:x485>");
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
    iprintlnbold("<dev string:x49d>");
    return;
  }

  var_c43308a565463b19 thread function_b7b948c5250821a4();
  iprintlnbold("<dev string:x4b6>" + var_c43308a565463b19.script_noteworthy);
}

function private function_ffe3de5b43881feb(var_3656a9fc677809da) {
  self endon(#"death");
  var_136f663ed8169796 = (0.2, 0, 0.3);

  while(true) {
    if(!getdvarint(@ "hash_8b28bd481a2fcf84")) {
      waitframe();
      continue;
    }

    radius = getdvarfloat(@ "hash_97219fd7cffa6f17", var_3656a9fc677809da);
    circle(self.origin + (0, 0, 5), radius, undefined, var_136f663ed8169796, 1);
    print3d(self.origin + (0, 0, 50), "<dev string:x4db>" + int(radius), var_136f663ed8169796, 1, 0.8, 1, 1);
    waitframe();
  }
}

function function_b6f95c18c9ad3d6d() {
  current = getdvarint(@ "hash_8b28bd481a2fcf84", 0);
  new_value = !current;
  setDvar(@ "hash_8b28bd481a2fcf84", new_value);

  if(new_value) {
    iprintlnbold("<dev string:x4eb>");
    return;
  }

  iprintlnbold("<dev string:x508>");
}

function function_594001b7886fd315() {
  if(!isDefined(level.var_d61ad599a05754c7) || !isDefined(level.var_d61ad599a05754c7.var_dd5147eb36a3795b)) {
    iprintlnbold("<dev string:x463>");
    return;
  }

  if(!isDefined(level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd)) {
    iprintlnbold("<dev string:x526>");
    return;
  }

  iprintlnbold("<dev string:x545>");
  level.var_d61ad599a05754c7.var_469a4c6b75d9c6cd setscriptablepartstate("<dev string:x565>", "<dev string:x581>");
  function_751266bed71d935b();
  iprintlnbold("<dev string:x587>");
}

function private function_6e91b80c77b8fa47() {
  level namespace_de57904b5fe72d7d::function_b6071d0f69a1b445(level.var_d61ad599a05754c7.origin, level.var_d61ad599a05754c7.var_dd5147eb36a3795b);
  iprintlnbold("<dev string:x5a4>");
}

# /