/***********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis_quest_mq.gsc
***********************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using script_1c64a2d2dbfae714;
#using scripts\mp\zm\systems\time_travel.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\zm\systems\zm_fasttravel_core.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis_boss_fight.gsc;
#using script_4382611bb6bbf2a0;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using scripts\mp\zm\systems\zm_music.gsc;
#using script_56e2519a4d33f9a2;
#using script_5cdea9fec9d024f8;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_6da29e3ae241e21;
#using script_71028291285363d;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\ammomods\brainrot.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis.gsc;
#using script_7d8c56b1761da52e;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\asm\asm;
#using scripts\common\ai\subclass_to_aitype_map;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\powerups;
#using scripts\common\scene;
#using scripts\common\scripted_widgets;
#using scripts\common\system;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\visibility_mode;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\loot\common_item;
#using scripts\mp\movers;

#namespace namespace_2d09656773c0c203;

function private autoexec __init__system__() {
  system::register(#"mantis_mq", #"zm_quest", &pre_init, &init);
}

function pre_init() {
  setdvarifuninitialized(@ "hash_bb70729d568857dd", 0);
  scene::add_scene_func("sat_cin_zm_mantis_outro", &function_d94c34da496fb651, "callback_play");
  scene::add_scene_func("sat_cin_zm_mantis_outro", &function_795457ad2c6f9467, "callback_done");
  scene::add_scene_func("sat_cin_zm_vig_mantis_sisters_swing_02", &function_630160cd2e04c758, "swing");
  scene::add_scene_func("sat_cin_zm_vig_mantis_sisters_swing_02", &function_ff8d037638ae45ec, "intro");

  if(!getdvarint(@ "hash_bb70729d568857dd", 0)) {
    return;
  }

  zm_quest::function_3c363613c60958f5("progressing_mini_games");
  zm_quest::function_3c363613c60958f5("progressing_soul_charging");
  zm_quest::register_quest_step(#"mantis_mq", #"open_garage", &function_d263dbe0bc96aeb8, &function_84fa0b863bf0b245);
  zm_quest::register_quest_step(#"mantis_mq", #"collect_chalk", &function_682ea7d302b4ceea, &function_294bdd6f55fc144f);
  zm_quest::register_quest_step(#"mantis_mq", #"repair_seat", &function_690088e6af5473f7, &function_22b871f39102bfae);
  zm_quest::register_quest_step(#"mantis_mq", #"return_chalk", &function_3af799896b808bfe, &function_bffbb87e87467195);
  zm_quest::register_quest_step(#"mantis_mq", #"play_games", &function_8a7f2f009ff302fe, &function_6649cb0274f87769);
  zm_quest::register_quest_step(#"mantis_mq", #"play_hopscotch", &function_12070ed6e98c98d4, &function_974cc883d3f3db97);
  zm_quest::register_quest_step(#"mantis_mq", #"get_irradiated_seed", &function_20e63c8becf7d0c, &function_ef575b17eaf53f35);
  zm_quest::register_quest_step(#"mantis_mq", #"plant_irradiated_seed", &function_d35924eedd5ad7c1, &function_3d3bec60cca5f39c);
  zm_quest::register_quest_step(#"mantis_mq", #"hash_7079d8fdffd55404", &function_5df3d0c824a31e0d, &function_c68c8b2a2634c176);
  zm_quest::register_quest_step(#"mantis_mq", #"hash_f03d18a564573443", &function_1315aff4cb444bdc, &function_aff48a419de6fbe5);
  zm_quest::register_quest_step(#"mantis_mq", #"play_hopscotch_game", &function_be9411635c934edb, &function_4dd22669cace77ca);
  zm_quest::register_quest_step(#"mantis_mq", #"deliver_music_box", &function_a59c5f6fb0a7a633, &function_302dfb92e38a7236);
  zm_quest::register_quest_step(#"mantis_mq", #"play_foursquare", &function_93fa864aaa394ae8, &function_be5e68c266e21441);
  zm_quest::register_quest_step(#"mantis_mq", #"hash_2c7ed27332090bd9", &function_b57ded7687f9e4e6, &function_bc6b7cb4d876ee53);
  zm_quest::register_quest_step(#"mantis_mq", #"guide_ball", &function_daab36af3c775d78, &function_5374d7f660d30473);
  zm_quest::register_quest_step(#"mantis_mq", #"play_foursquare_game", &function_c44e8dbbcf925037, &function_e9208da6a254cc78);
  zm_quest::register_quest_step(#"mantis_mq", #"deliver_cymbals", &function_834b8742172a8501, &function_eed1bacc6a93026c);
  zm_quest::register_quest_step(#"mantis_mq", #"play_jacks", &function_5adfbe5f90e2db7d, &function_fea674b5c914274e);
  zm_quest::register_quest_step(#"mantis_mq", #"find_key", &function_c6ed94c8789e7a2f, &function_7f7c830f2769fc04);
  zm_quest::register_quest_step(#"mantis_mq", #"hash_55a0cf1444faaaa3", &function_f6ae1443906b989c, &function_75a72dc86a89e67d);
  zm_quest::register_quest_step(#"mantis_mq", #"play_music", &function_780afea30b556346, &function_319f7a8ef8323981);
  zm_quest::register_quest_step(#"mantis_mq", #"hash_e6cfb931cb2b8e3e", &function_a68464437eaa8a15, &function_edd5e6fdfc302c14);
  zm_quest::register_quest_step(#"mantis_mq", #"hash_6af4ca7cf78915e3", &function_5372649c775d1d0c, &function_e9f3c31fb31dbdf1);
  zm_quest::register_quest_step(#"mantis_mq", #"hash_e6d672d22b55286", &function_7dbb5eb7cca664e9, &function_20b10e4eed549fac);
  zm_quest::register_quest_step(#"mantis_mq", #"prepare_final_fight", &function_fa20fd923b0f9ce1, &function_14d4256a02410524);
  zm_quest::register_quest_step(#"mantis_mq", #"start_boss_fight", &function_83fe0d7999ba2745, &function_fa609d00b5b66252);
}

function init() {
  level utility::flag_wait("scriptables_ready");
  var_19bb49d5ec2dd7c6 = utility::getStruct("past_piano_pos");
  var_19bb49d5ec2dd7c6.sbl = spawnscriptable(var_19bb49d5ec2dd7c6.script_noteworthy, var_19bb49d5ec2dd7c6.origin, var_19bb49d5ec2dd7c6.angles);
  var_58a9644648fb9005 = utility::getStruct("future_piano_pos");
  var_58a9644648fb9005.sbl = spawnscriptable(var_58a9644648fb9005.script_noteworthy, var_58a9644648fb9005.origin, var_58a9644648fb9005.angles);
  var_3735e8a1f2557858 = getEnt("twins_swing_seat_future", #targetname);
  var_3735e8a1f2557858 hidepart("j_wood_le");
  var_ab7e751727cd7ef3 = utility::getStruct("twins_swing_seat_past", "targetname");
  var_ab7e751727cd7ef3 scene::init();
  growth_tree_clip = utility::getent_or_struct("growth_tree_clip", "targetname");

  if(isDefined(growth_tree_clip)) {
    growth_tree_clip connectpaths();
    growth_tree_clip hide();
  }

  function_577268566e7289b3("sapling_tree_clip");
  function_577268566e7289b3("swing_clip_future");
  function_577268566e7289b3("future_toy_box_clip");
  zone_spawner::function_2ce7db1d59b307d8("zone_street_5_f_garage");

  if(!getdvarint(@ "hash_bb70729d568857dd", 0)) {
    toy_box_clip = utility::getent_or_struct("toy_box_clip", "targetname");

    if(isDefined(toy_box_clip)) {
      toy_box_clip connectpaths();
      toy_box_clip hide();
    }

    return;
  }

  level._effect["new_zombie_soul_trail"] = loadfxasset("vfx_sat_mantis_loot_cyst_trail");
  level._effect["fireplace_ambient"] = loadfxasset("vfx_sat_levels_zm_mantis_hopscotch_fireplace_fire_green");
  level._effect["music_box_ambient"] = loadfxasset("vfx_sat_levels_zm_mantis_musical_ambient");
  level._effect["zombie_game_spawn"] = loadfxasset("vfx_jup_ob_gameplay_zm_zmb_despawn_torso");
  level._effect["zombiejacks_ball_disappear"] = loadfxasset("vfx_t10_gameplay_zm_magic_box_bunny_rarity_white_disappear");
  level._effect["zombie_ball_bounce"] = loadfxasset("vfx_sat_levels_zm_mantis_music_sheet_play_ball");
  level._effect["hopscotch_success"] = loadfxasset("vfx_sat_levels_zm_mantis_hopscotch_course_complete");
  level._effect["hopscotch_bad_cell"] = loadfxasset("vfx_sat_signage_graphic_chalk_drawing_shadow");
  level._effect["music_note_ball_drop"] = loadfxasset("vfx_sat_levels_zm_mantis_music_sheet_ball_drop_impact");
  level._effect["zombiejack_despawn"] = loadfxasset("vfx_sat_levels_zm_mantis_music_sheet_zombie_despawn");
  level._effect["irradiated_seed"] = loadfxasset("vfx_sat_levels_zm_mantis_pack_seeds_green");
  level._effect["magic_tree_full_grown"] = loadfxasset("vfx_sat_mantis_luminous_lone_cypress_mist_full_grown");
  level._effect["two_sister_scene_ambient"] = loadfxasset("vfx_sat_levels_zm_mantis_twins_location_amb");
  level._effect["two_sister_scene_energy_ball_spawn"] = loadfxasset("vfx_sat_levels_zm_mantis_twins_energy_ball_spawn");
  level._effect["two_sister_scene_energy_ball_despawn"] = loadfxasset("vfx_sat_levels_zm_mantis_twins_energy_ball_despawn");
  level._effect["two_sister_scene_energy_ball_trial"] = loadfxasset("vfx_sat_levels_zm_mantis_mq_step5b_guide_player_spirit");
  level._effect["seed_into_ground"] = loadfxasset("vfx_sat_mantis_luminous_lone_cypress_seed_into_ground");
  level._effect["goggles_pickup"] = loadfxasset("vfx_sat_levels_zm_mantis_goggles_pickup");
  level._effect["foursquare_success"] = loadfxasset("vfx_sat_levels_zm_mantis_foursquare_course_complete");
  level._effect["zombiejacks_success"] = loadfxasset("vfx_sat_levels_zm_mantis_music_sheet_chalk_circle_complete");
  level._effect["musical_item_spawn"] = loadfxasset("vfx_sat_levels_zm_mantis_musical_ground_portal");
  level._effect["musical_item_soul_impact"] = loadfxasset("vfx_sat_levels_zm_mantis_musical_soul_impact");
  level._effect["musical_item_despawn"] = loadfxasset("vfx_sat_levels_zm_mantis_musical_pulse");
  level._effect["music_note_interact_vfx"] = loadfxasset("vfx_sat_levels_zm_mantis_music_sheet_order_confirm");
  level._effect["chalk_stick_ambient"] = loadfxasset("vfx_sat_levels_mantis_chalk_stick_energy");
  level._effect["zombie_soul_trasition"] = loadfxasset("vfx_sat_gameplay_zm_ww_mantis2_soul_transition");
  level._effect["zombie_soul_trasition_dog"] = loadfxasset("vfx_sat_gameplay_zm_ww_mantis2_soul_transition_dog");
  level._effect["zombie_soul_trasition_mimic"] = loadfxasset("vfx_sat_gameplay_zm_ww_mantis2_soul_transition_mimic");
  level._effect["sapling_soul_impact"] = loadfxasset("vfx_sat_mantis_luminous_lone_cypress_souls_hit");
  level._effect["molotov_impact"] = loadfxasset("vfx_sat_zm_strange_firewood_molotov_impact");
  level._effect["lost_soul_orb"] = loadfxasset("vfx_sat_levels_zm_mantis_mq_step5b_guide_player_spirit");
  function_7df831acf7f85ab6();
  visibility_mode::function_ceeb7b4ab2524022("body_c_sat_zmb_dlc2_npc_sister_skeletal");
  visibility_mode::function_ceeb7b4ab2524022("body_c_sat_zmb_dlc2_npc_sister_spectral");
  visibility_mode::function_ceeb7b4ab2524022("head_c_sat_zmb_dlc2_npc_sister_skeletal");
  visibility_mode::function_ceeb7b4ab2524022("head_c_sat_zmb_dlc2_npc_sister_spectral");
  level callback::add("quest_item_used", &function_10d5490574837f85);

  if(!zm_quest::function_b0a5181ebe7bb905()) {
    level callback::add("special_round_start", &function_67676c5dcf086796);
  }

  if(zm_save::function_1dda3554974a999e()) {
    level utility::flag_wait("zm_save_level_restore_complete");
  }

  level thread zm_quest::start_quest(#"mantis_mq");
  level.var_ccd97ddd07028433 = zm_quest::get_quest(#"mantis_mq");
  level thread function_a42f003924c36a70();

  if(!threatbiasgroupexists("zm_mantis_zombie_regular_threat")) {
    createthreatbiasgroup("zm_mantis_zombie_regular_threat");
  }

  if(!threatbiasgroupexists("zm_mantis_player_threat")) {
    createthreatbiasgroup("zm_mantis_player_threat");
  }

  if(!threatbiasgroupexists("zm_mantis_progressing_minigame_threat")) {
    createthreatbiasgroup("zm_mantis_progressing_minigame_threat");
  }

  if(!threatbiasgroupexists("zm_mantis_quest_zombie_threat")) {
    createthreatbiasgroup("zm_mantis_quest_zombie_threat");
  }

  if(!callback::exists("on_zombie_ai_spawned", &function_c5bb4457f9b74f92)) {
    level callback::add("on_zombie_ai_spawned", &function_c5bb4457f9b74f92);
  }

  setignoremegroup("zm_mantis_progressing_minigame_threat", "zm_mantis_zombie_regular_threat");

  function_dd6a862dd4866a2e();
}

function private function_a42f003924c36a70() {
  level utility::flag_wait("wwu_weapon_retrieved");
  level callback::add("pre_timetravel_done", &function_e467ded5ec3df145);
  waitframe();
  function_4ef47d3c5c627fb6();
}

function function_4ef47d3c5c627fb6() {
  if(!utility::flag("wwu_weapon_retrieved") || utility::flag("start_boss_fight") || !zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  level.var_391881a2c9eb378e = undefined;

  if(!isDefined(level.var_3d600fedb9fb047c.mdl) && !utility::flag("rcxd_used")) {
    level.var_598ccb57b8de6bdc = #"next_round";
    level.var_c6b6e4871f5933d5 = "future";
  } else if(!utility::flag("rcxd_used")) {
    level.var_391881a2c9eb378e = [[level.var_3d600fedb9fb047c.mdl]];
    level.var_598ccb57b8de6bdc = #"remote";
    level.var_c6b6e4871f5933d5 = "future";
  } else if(!utility::flag("rcxd_wayp_1")) {
    level.var_391881a2c9eb378e = [[utility::getStruct("rcw0")]];
    level.var_598ccb57b8de6bdc = #"rc_course";
    level.var_c6b6e4871f5933d5 = "future";
  } else if(!utility::flag("rcxd_wayp_2")) {
    level.var_391881a2c9eb378e = [[utility::getStruct("rcw1")]];
    level.var_598ccb57b8de6bdc = #"rc_course";
    level.var_c6b6e4871f5933d5 = "future";
  } else if(!utility::flag("rcxd_wayp_3")) {
    level.var_391881a2c9eb378e = [[utility::getStruct("rcw2")]];
    level.var_598ccb57b8de6bdc = #"rc_course";
    level.var_c6b6e4871f5933d5 = "future";
  } else if(!utility::flag("garage_door_opened")) {
    level.var_391881a2c9eb378e = [[utility::getent_or_struct("flammable_in_garage", "targetname").origin]];
    level.var_598ccb57b8de6bdc = #"rc_course";
    level.var_c6b6e4871f5933d5 = "future";
  } else if(!utility::flag("burned_husk_dissolved")) {
    level.var_391881a2c9eb378e = [[utility::getStruct("s_gh_cd_in_ge", "targetname"), 50]];
    level.var_598ccb57b8de6bdc = #"garage";
    level.var_c6b6e4871f5933d5 = "future";
  } else if(!utility::flag("chalk_picked_up")) {
    level.var_391881a2c9eb378e = [[utility::getStruct("s_item_chalk", "targetname")]];
    level.var_598ccb57b8de6bdc = #"chalk_get";
    level.var_c6b6e4871f5933d5 = "future";
  } else if(!utility::flag("drop_past_swing_seat")) {
    level.var_391881a2c9eb378e = [[utility::getStruct("past_swing_seat", "targetname")]];
    level.var_598ccb57b8de6bdc = #"swing_break";
    level.var_c6b6e4871f5933d5 = "past";
  } else if(!utility::flag("swing_seat_picked_up")) {
    level.var_391881a2c9eb378e = [[utility::getStruct("past_seat_item_pos", "targetname"), 10]];
    level.var_598ccb57b8de6bdc = #"swing_get";
    level.var_c6b6e4871f5933d5 = "past";
  } else if(!utility::flag("placed_swing_seat")) {
    level.var_391881a2c9eb378e = [[utility::getStruct("future_ghost_child", "targetname"), -15]];
    level.var_598ccb57b8de6bdc = #"swing_fix";
    level.var_c6b6e4871f5933d5 = "future";
  } else if(!utility::flag("returned_chalk")) {
    level.var_391881a2c9eb378e = [[utility::getStruct("future_ghost_child", "targetname"), -15]];
    level.var_598ccb57b8de6bdc = #"chalk_give";
    level.var_c6b6e4871f5933d5 = "future";
  } else if(!utility::flag("pickup_magic_seed")) {
    level.var_391881a2c9eb378e = [[utility::getStruct("future_toolbox", "targetname")]];
    level.var_598ccb57b8de6bdc = #"seeds_get";
    level.var_c6b6e4871f5933d5 = "future";
  } else if(!utility::flag("planted_tree")) {
    level.var_391881a2c9eb378e = [[utility::getStruct("past_magic_tree_pos", "targetname")]];
    level.var_598ccb57b8de6bdc = #"seeds_plant";
    level.var_c6b6e4871f5933d5 = "past";
  } else if(!utility::flag("tree_charged")) {
    level.var_391881a2c9eb378e = [[utility::getStruct("past_magic_tree_pos", "targetname")], [utility::getStruct("past_magic_tree_pos", "targetname"), 0, 500]];
    level.var_598ccb57b8de6bdc = #"sapling_feed";
    level.var_c6b6e4871f5933d5 = "past";
    zm_quest::function_cd1f2fee4749fb0a(1, #"hash_89e7be40d85af903", #"sapling_feed");
    zm_quest::function_c2af37f835cd840b(30, 1, #"hash_89e7be40d85af903", #"sapling_feed");
  } else if(!utility::flag("all_strange_firewood_collected")) {
    level.var_391881a2c9eb378e = [[utility::getStruct("future_magic_tree_pos", "targetname")]];
    level.var_598ccb57b8de6bdc = #"tree_harvest";
    level.var_c6b6e4871f5933d5 = "future";
    level zm_quest::function_9f49b2a045ece8ae(zm_quest::function_73720cdf21c3cfd7(#"mantis_mq", #"hash_a0bc753abd1bbc2a") ?? 0, 1, #"hash_89e7be40d85af903", #"tree_harvest");
  } else if(!utility::flag("all_firewood_placed")) {
    level.var_391881a2c9eb378e = [[utility::getStruct("fireplace_interaction", "targetname")]];
    level.var_598ccb57b8de6bdc = #"place_lumber";
    level.var_c6b6e4871f5933d5 = "past";
  } else if(!utility::flag("fireplace_light_on")) {
    level.var_391881a2c9eb378e = [[utility::getStruct("fireplace_interaction", "targetname")]];
    level.var_598ccb57b8de6bdc = #"light_fire";
    level.var_c6b6e4871f5933d5 = "past";
  } else if(!utility::flag("can_start_hopscotch_game")) {
    level.var_391881a2c9eb378e = [[utility::getStruct("hopscotch_x_pos_future", "targetname")]];
    level.var_598ccb57b8de6bdc = #"mb_x";
    level.var_c6b6e4871f5933d5 = "future";
  } else if(!utility::flag("hopscotch_ready")) {
    level.var_391881a2c9eb378e = [[utility::getStruct("hopscotch_center", "targetname")]];
    level.var_598ccb57b8de6bdc = #"hash_88219d42adcb9e74";
    level.var_c6b6e4871f5933d5 = "past";
  } else if(!utility::flag("progressing_mini_games") && !utility::flag("hopscotch_success") && utility::flag("mini_game_cooldown")) {
    level.var_598ccb57b8de6bdc = #"wait_mb";
    level.var_c6b6e4871f5933d5 = "past";
  } else if(!utility::flag("progressing_mini_games") && !utility::flag("hopscotch_success")) {
    level.var_391881a2c9eb378e = [[utility::getStruct("hopscotch_start_pos", "targetname")]];
    level.var_598ccb57b8de6bdc = #"play_game";
    level.var_c6b6e4871f5933d5 = "past";
  } else if(utility::flag("progressing_mini_games") && !utility::flag("hopscotch_success")) {
    level.var_391881a2c9eb378e = [[utility::getStruct("hopscotch_center", "targetname")]];
    level.var_598ccb57b8de6bdc = #"hopscotch";
    level.var_c6b6e4871f5933d5 = "past";
  } else if(!utility::flag("music_box_delivered")) {
    level.var_391881a2c9eb378e = [[level.var_40066c69e7313ea5.mdl]];
    level.var_598ccb57b8de6bdc = #"mb_guide";
    level.var_c6b6e4871f5933d5 = "past";
  } else if(!utility::flag("toy_box_opened")) {
    level.var_391881a2c9eb378e = [[utility::getStruct("toy_box", "targetname")]];
    level.var_598ccb57b8de6bdc = #"box_open";
    level.var_c6b6e4871f5933d5 = "past";
  } else if(!utility::flag("goggles_fell")) {
    level.var_391881a2c9eb378e = [[level.var_2606c377482920a1.mdl]];
    level.var_598ccb57b8de6bdc = #"goggles_fall";
    level.var_c6b6e4871f5933d5 = "future";
  } else if(!utility::flag("pickup_maxis_goggles")) {
    level.var_391881a2c9eb378e = [[level.var_2606c377482920a1.mdl ?? level.var_91c2adbfffbfede5], [utility::getStruct("zm_sat_mantis_perk_machine_choice_instance", "target"), 110]];
    level.var_598ccb57b8de6bdc = #"goggles_wisp";
    level.var_c6b6e4871f5933d5 = "future";
  } else if(!utility::flag("pickup_maxis_headset")) {
    level.var_391881a2c9eb378e = [[level.var_21835960007b87e4.parent_struct], [utility::getStruct("zm_sat_mantis_perk_machine_choice_instance", "target"), 110]];
    level.var_598ccb57b8de6bdc = #"Headset";
    level.var_c6b6e4871f5933d5 = "future";
  } else if(!utility::flag("placed_maxis_goggles") || !utility::flag("placed_maxis_headset")) {
    level.var_391881a2c9eb378e = [[utility::getStruct("toy_box", "targetname")]];
    level.var_598ccb57b8de6bdc = #"box_place";
    level.var_c6b6e4871f5933d5 = "past";
  } else if(!utility::flag("ball_set")) {
    level.var_391881a2c9eb378e = [[level.start_pos.var_6fdd2f80be44e1bf], [utility::getStruct("foursquare_x_pos_future", "targetname")]];
    level.var_598ccb57b8de6bdc = #"ball";
    level.var_c6b6e4871f5933d5 = "future";
  } else if(!utility::flag("foursquare_ready")) {
    level.var_391881a2c9eb378e = [[utility::getStruct("foursquare_center", "targetname")]];
    level.var_598ccb57b8de6bdc = #"hash_37805b2cbf98d82";
    level.var_c6b6e4871f5933d5 = "past";
  } else if(!utility::flag("progressing_mini_games") && !utility::flag("foursquare_success") && utility::flag("mini_game_cooldown")) {
    level.var_598ccb57b8de6bdc = #"hash_9b8e3d090c5983ec";
    level.var_c6b6e4871f5933d5 = "past";
  } else if(!utility::flag("progressing_mini_games") && !utility::flag("foursquare_success")) {
    level.var_391881a2c9eb378e = [[utility::getStruct("foursquare_start_pos", "targetname")]];
    level.var_598ccb57b8de6bdc = #"play_game";
    level.var_c6b6e4871f5933d5 = "past";
  } else if(!utility::flag("monkey_cymbals_delivered")) {
    level.var_391881a2c9eb378e = [[level.var_87edc4844f7756db.mdl]];
    level.var_598ccb57b8de6bdc = #"hash_c817593a44b801ef";
    level.var_c6b6e4871f5933d5 = "past";
  } else if((!isalive(level.piano_teacher) || level.piano_teacher.subclass != "zombie_piano_teacher") && !utility::flag("piano_opened")) {
    level.var_391881a2c9eb378e = [[(54920, -29770, -65), 0, 400]];
    level.var_598ccb57b8de6bdc = #"teacher_wait";
    level.var_c6b6e4871f5933d5 = "future";
  } else if(isalive(level.piano_teacher) && !level.piano_teacher.var_923fd785fff9159b && !utility::flag("piano_opened")) {
    level.var_391881a2c9eb378e = [[level.piano_teacher, 90]];
    level.var_598ccb57b8de6bdc = #"teacher_rot";
    level.var_c6b6e4871f5933d5 = "future";
  } else if(!utility::flag("piano_teacher_teleport_to_past")) {
    level.var_391881a2c9eb378e = [[level.var_318f9e2681ca206e.instances[1], 110]];
    level.var_598ccb57b8de6bdc = #"teacher_jump";
    level.var_c6b6e4871f5933d5 = "future";
  } else if(!utility::flag("teacher_done")) {
    level.var_391881a2c9eb378e = [[utility::getStruct("past_piano_pos"), 70]];
    level.var_598ccb57b8de6bdc = #"teacher_return";
    level.var_c6b6e4871f5933d5 = "past";
  } else if(!utility::flag("music_notes_puzzle_completed") && utility::flag("notes_cooldown")) {
    level.var_598ccb57b8de6bdc = #"wait_sm";
    level.var_c6b6e4871f5933d5 = "future";
  } else if(!utility::flag("music_notes_puzzle_completed")) {
    level.var_391881a2c9eb378e = [[level.var_45b8a25dc0fa23a6.var_98ed75c61e984a2f[level.var_45b8a25dc0fa23a6.var_5856c7aa0b38499.size ?? 0]]];
    level.var_598ccb57b8de6bdc = #"notes_find";
    level.var_c6b6e4871f5933d5 = "future";
  } else if(!utility::flag("start_lost_soul_collection") && utility::flag("piano_cooldown")) {
    level.var_598ccb57b8de6bdc = #"wait_sm";
    level.var_c6b6e4871f5933d5 = "past";
  } else if(!utility::flag("start_lost_soul_collection")) {
    level.var_391881a2c9eb378e = [[utility::getStruct("past_piano_pos"), 40]];
    level.var_598ccb57b8de6bdc = #"notes_play";
    level.var_c6b6e4871f5933d5 = "past";
  } else if(!utility::flag("all_lost_soul_balls_arrived")) {
    level.var_598ccb57b8de6bdc = #"tortured";
    level.var_c6b6e4871f5933d5 = "future";
  } else if(!utility::flag("zombiejacks_ready")) {
    level.var_391881a2c9eb378e = [[utility::getStruct("zombiejacks_center")]];
    level.var_598ccb57b8de6bdc = #"hash_5808e8d409ef5b5d";
    level.var_c6b6e4871f5933d5 = "past";
  } else if(!utility::flag("progressing_mini_games") && !utility::flag("zombiejacks_success") && utility::flag("mini_game_cooldown")) {
    level.var_598ccb57b8de6bdc = #"wait_sm";
    level.var_c6b6e4871f5933d5 = "past";
  } else if(!utility::flag("progressing_mini_games") && !utility::flag("zombiejacks_success")) {
    level.var_391881a2c9eb378e = [[utility::getStruct("zombiejacks_start_pos")]];
    level.var_598ccb57b8de6bdc = #"play_game";
    level.var_c6b6e4871f5933d5 = "past";
  } else if(utility::flag("progressing_mini_games") && !utility::flag("zombiejacks_success")) {
    level.var_598ccb57b8de6bdc = #"jacks";
    level.var_c6b6e4871f5933d5 = "past";
  } else if(!utility::flag("sheet_music_delivered")) {
    level.var_391881a2c9eb378e = [[level.var_d0d58e1415a7a147.mdl]];
    level.var_598ccb57b8de6bdc = #"sm_guide";
    level.var_c6b6e4871f5933d5 = "past";
  } else if(!utility::flag("has_set_clock_time_for_mq")) {
    level.var_391881a2c9eb378e = [[level.var_1afbd4d6fe9ef1fe.var_5dc0cb5a45082cad[0]]];
    level.var_598ccb57b8de6bdc = #"clock";
    level.var_c6b6e4871f5933d5 = "future";
  } else if(!utility::flag("final_twins_scenes_complete")) {
    level.var_391881a2c9eb378e = [[level.var_dce65510aecfa2b1]];
    level.var_598ccb57b8de6bdc = #"Twins";
    level.var_c6b6e4871f5933d5 = "past";
  } else {
    level.var_391881a2c9eb378e = [[utility::getStruct("boss_fight_start")]];
    level.var_598ccb57b8de6bdc = #"boss_prepare";
    level.var_c6b6e4871f5933d5 = "past";
  }

  if(namespace_45988aed0166403c::function_c81048da0a68bc6e().name == "past" && level.var_c6b6e4871f5933d5 != "past") {
    if(!utility::flag("returned_chalk")) {
      level.var_391881a2c9eb378e = [[level.var_318f9e2681ca206e.instances[0], 110]];
      level.var_598ccb57b8de6bdc = #"hash_9556a3cace7b3f05";
    } else if(!utility::flag("music_box_delivered")) {
      level.var_391881a2c9eb378e = [[level.var_318f9e2681ca206e.instances[0], 110]];
      level.var_598ccb57b8de6bdc = #"hash_9556a0cace7b39ec";
    } else if(!utility::flag("monkey_cymbals_delivered")) {
      level.var_391881a2c9eb378e = [[level.var_318f9e2681ca206e.instances[0], 110]];
      level.var_598ccb57b8de6bdc = #"hash_9556a1cace7b3b9f";
    } else if(!utility::flag("sheet_music_delivered")) {
      level.var_391881a2c9eb378e = [[level.var_318f9e2681ca206e.instances[0], 110]];
      level.var_598ccb57b8de6bdc = #"hash_95569ecace7b3686";
    } else {
      level.var_391881a2c9eb378e = [[level.var_318f9e2681ca206e.instances[0], 110]];
      level.var_598ccb57b8de6bdc = #"hash_95569fcace7b3839";
    }
  } else if(namespace_45988aed0166403c::function_c81048da0a68bc6e().name == "future" && level.var_c6b6e4871f5933d5 != "future") {
    if(!utility::flag("returned_chalk")) {
      level.var_391881a2c9eb378e = [[level.var_318f9e2681ca206e.instances[1], 110]];
      level.var_598ccb57b8de6bdc = #"hash_13b514a7a5cc8e04";
    } else if(!utility::flag("music_box_delivered")) {
      level.var_391881a2c9eb378e = [[level.var_318f9e2681ca206e.instances[1], 110]];
      level.var_598ccb57b8de6bdc = #"hash_13b517a7a5cc931d";
    } else if(!utility::flag("monkey_cymbals_delivered")) {
      level.var_391881a2c9eb378e = [[level.var_318f9e2681ca206e.instances[1], 110]];
      level.var_598ccb57b8de6bdc = #"hash_13b516a7a5cc916a";
    } else if(!utility::flag("sheet_music_delivered")) {
      level.var_391881a2c9eb378e = [[level.var_318f9e2681ca206e.instances[1], 110]];
      level.var_598ccb57b8de6bdc = #"hash_13b511a7a5cc88eb";
    } else {
      level.var_391881a2c9eb378e = [[level.var_318f9e2681ca206e.instances[1], 110]];
      level.var_598ccb57b8de6bdc = #"hash_13b510a7a5cc8738";
    }
  }

  thread zm_quest::update_guidance(level.var_391881a2c9eb378e, #"hash_89e7be40d85af903", level.var_598ccb57b8de6bdc);
}

function function_c4348e073a6dd322() {
  if(!utility::flag("wwu_weapon_retrieved")) {
    return;
  }

  level zm_quest::function_317ab028e5aff982();
}

function function_e467ded5ec3df145(params) {
  function_c4348e073a6dd322();
  level waittill(#"timetravel_done");
  function_4ef47d3c5c627fb6();
}

function function_c5bb4457f9b74f92(params) {
  self endon(#"death");
  wait 1;

  if(self.var_9ee436be1a5adf9c) {
    return;
  }

  self setthreatbiasgroup("zm_mantis_zombie_regular_threat");
}

function function_67676c5dcf086796(params) {
  level utility::flag_set("gonna_timetravel_after_special_round");
  level utility::flag_wait("timetravel_ongoing");
  level utility::flag_waitopen("timetravel_ongoing");
  level utility::flag_clear("gonna_timetravel_after_special_round");
}

function function_7df831acf7f85ab6() {
  var_836bcab97d1da3f7 = utility::getStructArray("mq_models", "targetname");

  foreach(s_model in var_836bcab97d1da3f7) {
    s_model.sbl = spawnscriptable("sat_zm_sat_scriptable_mantis_mq_model_proxy", s_model.origin, s_model.angles);
    s_model.sbl setscriptablepartstate("base", s_model.script_noteworthy);
  }

  past_swing_seat = utility::getStruct("past_swing_seat", "targetname");
  past_swing_seat.mdl = utility::spawn_model(past_swing_seat.script_noteworthy, past_swing_seat.origin, past_swing_seat.angles);
  var_d7611a6af41f3f13 = utility::getStruct("future_toolbox", "targetname");
  var_d7611a6af41f3f13.sbl = spawnscriptable(var_d7611a6af41f3f13.script_noteworthy, var_d7611a6af41f3f13.origin, var_d7611a6af41f3f13.angles);
  function_97fc663d165aa881("plant_tree_pos");
  function_97fc663d165aa881("past_plant_tree_pos");
  var_80b1adc77493bb82 = utility::getStruct("toy_box");
  var_80b1adc77493bb82.sbl = utility::spawn_model(var_80b1adc77493bb82.script_noteworthy, var_80b1adc77493bb82.origin, var_80b1adc77493bb82.angles);
}

function function_10d5490574837f85(params) {
  itembundle = params.bundle;
  item = params.scriptable;
  player = params.player;

  switch (itembundle.ref) {
    case #"hash_5654ac66c391da29":
      level utility::flag_set("swing_seat_picked_up");
      zm_quest::function_55fa563df88a2834(#"Twins", #"swing", 1, player);
      player utility::delaythread(1.5, &zm_vo::function_8c1a12974bd11f01, #"pick_up_swing_seat", #"hash_5212ed7ec42f115a");
      playsoundatpos(item.origin, #"evt_mq_swing_pickup");
      function_4ef47d3c5c627fb6();
      break;
    case #"hash_62091767a1823c7c":
      zm_quest::function_55fa563df88a2834(#"music_box", #"firewood", 1, player);

      if(!utility::flag("picked_up_firewood_vo_played")) {
        level utility::flag_set("picked_up_firewood_vo_played");
        level utility::delaythread(1.5, &battlechatter_mp::trysaylocalsound, player, #"bc_flavor_player_positive");
      }

      level notify(#"hash_894b243c2f8a62a6");
      break;
    case #"hash_1f82b2c79dadb3b6":
      level utility::flag_set("pickup_maxis_goggles");
      zm_quest::function_b57dfe9625966b0b(#"child_cymbals", 0, #"maxis_goggles", 1, 1);
      zm_quest::function_4eefe6de31f5ddab(#"mantis_mq", #"hash_f0bfd917d9f254d9", 1);
      zm_quest::function_55fa563df88a2834(#"child_cymbals", #"maxis_goggles", 1, player);
      playFX(level._effect["goggles_pickup"], item.origin);

      foreach(other_player in level.players) {
        other_player thread utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_mantis_artifact_5");
      }

      utility::delaythread(1.5, &zm_quest::function_d5ef98341fd6a057, [#"hash_a6f5cdb601fcaf13", #"hash_a6f5ceb601fcb0c6"]);
      function_4ef47d3c5c627fb6();
      break;
  }
}

function function_d263dbe0bc96aeb8(b_skipped, var_9aa8051c29247bff) {
  if(var_9aa8051c29247bff) {
    level utility::flag_wait("scriptables_ready");
  }

  level thread function_38066b49d4ba831e();

  if(b_skipped) {
    return;
  }

  level thread function_5526463a5371e67();
  level callback::add("rcxd_exploded", &function_b0694091c8b4452f);
  level utility::flag_wait("garage_door_opened");
}

function light_twins() {
  lights = getEntArray("light_twins", #targetname);

  if(!isDefined(lights)) {
    return;
  }

  level utility::flag_wait("begin_round_logic");

  foreach(light in lights) {
    light function_fcf6b815538e1f54(1);
  }

  while(true) {
    if(zm_quest::function_33e20bfbb976c774("zone_street_5_f_garage")) {
      break;
    }

    waitframe();
  }

  activateworldevent("we_lgt_twins");

  foreach(light in lights) {
    light function_fcf6b815538e1f54(0);
  }

  function_cb97fa0cd1866090(1);
  wait 6;
  level utility::flag_set("burned_husk_dissolved");
  function_c4348e073a6dd322();
  wait 6;
  deactivateworldevent("we_lgt_twins");
  function_cb97fa0cd1866090(0);
  level utility::flag_set("twins_lights_movie_end");
}

function function_38066b49d4ba831e() {
  level endon(#"game_ended");
  var_ab7e751727cd7ef3 = utility::getStruct("twins_swing_seat_past", "targetname");
  model = var_ab7e751727cd7ef3 scene::get_entity("Prop 1");
  model setCanDamage(1);
  model thread function_c5e685fefd426d64();

  if(zm_quest::function_73720cdf21c3cfd7(#"mantis_mq", #"swing_seat_picked_up")) {
    level utility::flag_set("drop_past_swing_seat");
  }

  level utility::flag_wait("drop_past_swing_seat");
  model hidepart("j_wood_le");
  var_ab7e751727cd7ef3 thread scene::play();
  past_swing_seat = utility::getStruct("past_swing_seat", "targetname");
  item_drop = utility::getStruct("past_seat_item_pos", "targetname");

  if(!zm_quest::function_73720cdf21c3cfd7(#"mantis_mq", #"swing_seat_picked_up")) {
    level thread zm_quest::function_cfc1e3884ae813ac(past_swing_seat.origin, item_drop.origin, %"hash_5f013d3fefc7915e");
  }

  if(isDefined(past_swing_seat.mdl)) {
    past_swing_seat.mdl unlink();
    past_swing_seat.mdl delete();
  }

  function_577268566e7289b3("swing_clip_past");
  function_4ef47d3c5c627fb6();

  if(zm_quest::function_73720cdf21c3cfd7(#"mantis_mq", #"swing_seat_picked_up")) {
    level utility::flag_set("swing_seat_picked_up");
  }

  level utility::flag_wait("swing_seat_picked_up");
  zm_quest::function_b57dfe9625966b0b(#"Twins", 0, #"swing", 1, 1);
  zm_quest::function_4eefe6de31f5ddab(#"mantis_mq", #"swing_seat_picked_up", 1);
  var_c4b0f532aeab00ba = utility::getStruct("future_ghost_child", "targetname");
  var_c4b0f532aeab00ba.interaction = zm_quest::function_91f9590e98d57ff6(var_c4b0f532aeab00ba.origin, &function_bb6baf8aea3e404e, &function_1f185b3adfec07aa);

  if(zm_quest::function_73720cdf21c3cfd7(#"mantis_mq", #"placed_swing_seat")) {
    level utility::flag_set("placed_swing_seat");
  }

  level utility::flag_wait("placed_swing_seat");

  if(!zm_quest::function_73720cdf21c3cfd7(#"mantis_mq", #"placed_swing_seat")) {
    level thread zm_quest::function_841ccde84941aafa([#"hash_90e87ce4145b5ee3", #"hash_9ab977a28ab11c9b"]);
  }

  zm_quest::function_4eefe6de31f5ddab(#"mantis_mq", #"placed_swing_seat", 1);
  var_3735e8a1f2557858 = getEnt("twins_swing_seat_future", #targetname);

  if(isDefined(var_3735e8a1f2557858)) {
    var_3735e8a1f2557858 showpart("j_wood_le");
    var_3735e8a1f2557858 utility::playsoundontag(#"hash_c75a91ada275d94b", "j_wood_le");
  }

  var_c4b0f532aeab00ba.interaction zm_quest::function_9170db4686f796e2();
}

function function_5526463a5371e67() {
  level endon(#"game_ended");
  level.var_3d600fedb9fb047c = utility::getStruct("rcxd_controller");
  level.var_3d600fedb9fb047c.var_38b77197c6ee907c = utility::getStructArray(level.var_3d600fedb9fb047c.target);
  level.var_3d600fedb9fb047c.var_38b77197c6ee907c = arrayrandomize(level.var_3d600fedb9fb047c.var_38b77197c6ee907c);
  index = 0;

  while(!utility::flag("garage_door_opened")) {
    level waittill(#"on_round_end");

    if(utility::issharedfuncdefined(#"zm_quest", #"hash_9b839bc2ba7777ff")) {
      var_a81841bc137db5cd = utility::callsharedfunc(#"zm_quest", #"hash_9b839bc2ba7777ff");
    }

    if(!var_a81841bc137db5cd) {
      continue;
    }

    if(isDefined(level.var_3d600fedb9fb047c.mdl)) {
      continue;
    }

    var_6a359d5e434a35d6 = level.var_3d600fedb9fb047c.var_38b77197c6ee907c[index];
    level.var_3d600fedb9fb047c.mdl = utility::spawn_model(var_6a359d5e434a35d6.script_noteworthy, var_6a359d5e434a35d6.origin, var_6a359d5e434a35d6.angles);
    level.var_3d600fedb9fb047c.interaction = zm_quest::function_91f9590e98d57ff6(var_6a359d5e434a35d6.origin, &function_2f18c35a6dc1ab40, &function_1b9ae51bd4a451e0, "small_unusablewhenobstructed");
    function_4ef47d3c5c627fb6();
    level waittill(#"hash_ce2c37d2c3393ca5", player);
    level.var_3d600fedb9fb047c.mdl delete();
    level.var_3d600fedb9fb047c.interaction zm_quest::function_9170db4686f796e2();
    player function_70e46aeb1d4397aa();
    index++;

    if(index >= level.var_3d600fedb9fb047c.var_38b77197c6ee907c.size) {
      index = 0;
    }

    level utility::waittill_any("quest_rcxd_exploded", "garage_door_opened", "failed_spawn_quest_rcxd");

    if(isDefined(player)) {
      player thread function_3b1e8c1e2af73127(0, "mantis_rc_step");
    }
  }
}

function function_1b9ae51bd4a451e0(instance, player) {
  if(!zm_quest::function_f98968f17772726c(1) || !zm_quest::function_b0a5181ebe7bb905() || player.interactions_disabled) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"zm_sat_mantis/activate", #type: "HINT_BUTTON"};
}

function function_2f18c35a6dc1ab40(player) {
  if(!zm_quest::function_f98968f17772726c(zm_quest::function_b0a5181ebe7bb905()) || utility::flag("gonna_timetravel_after_special_round")) {
    return;
  }

  if(player isdiving()) {
    iprintlnbold("<dev string:x24>");

    return;
  }

  level notify(#"hash_ce2c37d2c3393ca5", player);
  level utility::flag_set("rcxd_used");
  function_4ef47d3c5c627fb6();
}

function function_70e46aeb1d4397aa() {
  level endon(#"game_ended");
  self playsoundtoplayer(#"hash_ed2a8163d0d38b59", self);
  level thread game_utility::fadetoblackforplayer(self, 1, 0.3);
  var_5376fa8b01a2f371 = utility::getStruct("rcxd_start_pos");
  streakinfo = killstreak_utility::createstreakinfo("rcxd", self);
  streakinfo.debug_state = "begin_use";
  var_62616ec2c4b920c = {
    #var_6199327e959a6fca: var_5376fa8b01a2f371.origin, #var_697ba588b4258b14: &function_f412d105abc0a104
  };
  level.var_6619e75ea5ba9238 = 1;
  b_success = rcxd_shared::function_bdbc99e904937454(streakinfo, var_62616ec2c4b920c);

  if(!b_success) {
    iprintlnbold("<dev string:x62>");

    level notify(#"failed_spawn_quest_rcxd");
  } else {
    thread function_3b1e8c1e2af73127(1, "mantis_rc_step");
  }

  waitframe();
  level thread game_utility::fadetoblackforplayer(self, 0, 0.3);
}

function function_f412d105abc0a104(rcxd) {
  var_5376fa8b01a2f371 = utility::getStruct("rcxd_start_pos");
  rcxd.var_e9bc398a262fed1d = utility::spawn_model(%"veh_sat_mil_drone_rcxd_aether_attach", rcxd gettagorigin("tag_body_animate"), rcxd gettagangles("tag_body_animate"));
  rcxd.var_e9bc398a262fed1d linkTo(rcxd, "tag_body_animate");
  rcxd.var_12acb9ede51e6bc8 = 1;
  rcxd.var_24715590a2643 = 1;
  leftvector = vectorNormalize(anglestoleft(var_5376fa8b01a2f371.angles));
  var_2458cad8e4cada36 = vectorNormalize(-1 * anglesToForward(var_5376fa8b01a2f371.angles));
  rcxd vehicle_teleport(var_5376fa8b01a2f371.origin + 40 * leftvector + 30 * var_2458cad8e4cada36, var_5376fa8b01a2f371.angles);
  rcxd thread function_c48e80340c50d644();
}

function function_c48e80340c50d644() {
  level endon(#"game_ended");
  level endon(#"quest_rcxd_exploded");
  level endon(#"garage_door_opened");
  var_98442ec862dc96b = 0;
  var_a7f3c8a47582635f = utility::getStructArray("rc_wayp", "script_noteworthy").size;
  var_49c9ca60ffc24507 = [];

  for(i = 0; i < var_a7f3c8a47582635f; i++) {
    var_49c9ca60ffc24507[i] = utility::getStruct("rcw" + i).origin;
  }

  while(var_98442ec862dc96b < var_a7f3c8a47582635f) {
    if(distance(var_49c9ca60ffc24507[var_98442ec862dc96b], self.origin) < 50) {
      var_98442ec862dc96b++;
      utility::flag_set("rcxd_wayp_" + var_98442ec862dc96b);
      function_4ef47d3c5c627fb6();
    }

    wait 0.1;
  }
}

function function_b0694091c8b4452f(params) {
  if(!params.rcxd.var_12acb9ede51e6bc8) {
    return;
  }

  if(isDefined(params.rcxd.var_e9bc398a262fed1d)) {
    params.rcxd.var_e9bc398a262fed1d unlink();
    params.rcxd.var_e9bc398a262fed1d delete();
  }

  level notify(#"quest_rcxd_exploded");
  var_ed8bab9657750de2 = params.rcxd.origin;
  var_b426b4d957e7413 = utility::getent_or_struct("flammable_in_garage", "targetname");

  if(distancesquared(var_ed8bab9657750de2, var_b426b4d957e7413.origin) > squared(250)) {
    level utility::flag_clear("rcxd_used");
    level utility::flag_clear("rcxd_wayp_1");
    level utility::flag_clear("rcxd_wayp_2");
    level utility::flag_clear("rcxd_wayp_3");
    function_4ef47d3c5c627fb6();
    return;
  }

  iprintlnbold("<dev string:x87>");

  level utility::flag_set("garage_door_opened");
}

function function_84fa0b863bf0b245(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped) {
    level utility::flag_set("garage_door_opened");
    level utility::flag_set("rcxd_used");
  }

  level utility::flag_set("rcxd_wayp_1");
  level utility::flag_set("rcxd_wayp_2");
  level utility::flag_set("rcxd_wayp_3");
  zone_spawner::function_8a020f24a3b73c79("zone_street_5_f_garage");
  level callback::remove("rcxd_exploded", &function_b0694091c8b4452f);
  var_4aa4a842013b93ba = utility::getStruct("garage_door", "targetname");

  if(isDefined(var_4aa4a842013b93ba.sbl)) {
    activateworldevent("we_lgt_mantis_explode_garage_door");
    var_4aa4a842013b93ba.sbl utility::function_7c10ea82c1e305b8("base", "expo");
    utility::delaythread(2, &function_6306e4b53a7a8db7);
  }

  var_b426b4d957e7413 = utility::getent_or_struct("flammable_in_garage", "targetname");
  var_b426b4d957e7413 delete();
  clip_garage_door = getEnt("clip_garage_door", #targetname);

  if(isDefined(clip_garage_door)) {
    clip_garage_door connectpaths();
    clip_garage_door delete();
  }

  var_3d600fedb9fb047c = utility::getStruct("rcxd_controller");

  if(isDefined(var_3d600fedb9fb047c.mdl)) {
    var_3d600fedb9fb047c.mdl delete();
  }

  if(isDefined(var_3d600fedb9fb047c.interaction)) {
    var_3d600fedb9fb047c.interaction zm_quest::function_9170db4686f796e2();
  }
}

function function_6306e4b53a7a8db7() {
  var_4693645a91c17b69 = utility::getStruct("garage_door_wood_shatter");
  var_3ae731e36d9a61df = spawnscriptable("sat_zm_sat_scriptable_mantis_mq_model_proxy", var_4693645a91c17b69.origin, var_4693645a91c17b69.angles);
  var_3ae731e36d9a61df utility::function_7c10ea82c1e305b8("base", "sat_zm_garage_door_wood_shatter");
}

function function_682ea7d302b4ceea(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped) {}

  function_4ef47d3c5c627fb6();
  var_bcd2af765d65a85e = utility::getStruct("s_gh_cd_in_ge", "targetname");
  var_bcd2af765d65a85e thread light_twins();
  var_da2f77eaa8b40312 = utility::getStruct("s_item_chalk", "targetname");
  var_bcd2af765d65a85e.mdl = spawnscriptable(var_bcd2af765d65a85e.script_noteworthy, var_bcd2af765d65a85e.origin, var_bcd2af765d65a85e.angles);
  var_65cf0f437ff2d050 = spawnscriptable("sat_zm_sat_scriptable_mantis_twins_clip", var_bcd2af765d65a85e.origin, var_bcd2af765d65a85e.angles);
  level utility::flag_wait("burned_husk_dissolved");
  var_bcd2af765d65a85e.mdl utility::function_7c10ea82c1e305b8("reveal", "reveal_out");
  wait 2.5;
  var_65cf0f437ff2d050 freescriptable();
  var_bcd2af765d65a85e.mdl freescriptable();
  wait 0.25;
  level thread dialogue::say("dx_zm_ffet_esdt_dtwn_ffesdtsgn");
  level utility::flag_wait("twins_lights_movie_end");
  function_4ef47d3c5c627fb6();
  activateworldevent("we_lgt_husk");
  var_da2f77eaa8b40312 = utility::getStruct("s_item_chalk", "targetname");
  var_da2f77eaa8b40312.mdl = utility::spawn_model(var_da2f77eaa8b40312.script_noteworthy, var_da2f77eaa8b40312.origin, var_da2f77eaa8b40312.angles);
  var_da2f77eaa8b40312 function_fafaf224bad8c988("chalk");
  playFXOnTag(level._effect["chalk_stick_ambient"], var_da2f77eaa8b40312.mdl, "tag_origin");
  playsoundatpos(var_da2f77eaa8b40312.origin, #"hash_bcbed56d1f9cab47");
  var_da2f77eaa8b40312.mdl bobbing(anglestoup(var_da2f77eaa8b40312.angles), 0.5, 3, 3);
  var_6277aadcd3eff4b1 = utility::getStruct(var_da2f77eaa8b40312.target, "targetname");
  var_e2fbbf369b8fed00 = zm_quest::function_91f9590e98d57ff6(var_6277aadcd3eff4b1.origin, &function_c164e49337ba5926, &function_18a0294547883120);
  level utility::flag_wait("chalk_picked_up");
  playsoundatpos(var_da2f77eaa8b40312.origin, #"hash_f06255d0df66b9fe");
  var_da2f77eaa8b40312.mdl delete();
  var_da2f77eaa8b40312 function_8ba297827d67c95c();
  var_e2fbbf369b8fed00 zm_quest::function_9170db4686f796e2();

  iprintlnbold("<dev string:xa5>");
}

function function_999e7efb043caee(interact, player) {
  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_c164e49337ba5926(player) {
  zm_quest::function_b57dfe9625966b0b(#"Twins", 0, #"Chalk", 1, 1);
  zm_quest::function_55fa563df88a2834(#"Twins", #"Chalk", 1, player);
  player utility::delaythread(0.5, &zm_vo::function_8c1a12974bd11f01, #"pick_up_chalk", #"hash_5212ed7ec42f115a");

  foreach(other_player in level.players) {
    other_player thread utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_mantis_artifact_1");
  }

  level utility::flag_set("chalk_picked_up");
  player thread function_3b1e8c1e2af73127(1, "mantis_chalk_picked_up");
  player thread utility::delaythreadendon(3, undefined, &function_3b1e8c1e2af73127, 0, "mantis_chalk_picked_up");
}

function function_294bdd6f55fc144f(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped || var_9aa8051c29247bff) {
    var_da2f77eaa8b40312 = utility::getStruct("s_item_chalk", "targetname");

    if(isDefined(var_da2f77eaa8b40312.item)) {
      var_da2f77eaa8b40312.item freescriptable();
    }

    s_model = utility::getStruct("s_gh_cd_in_ge", "targetname");

    if(isDefined(s_model.mdl)) {
      s_model.mdl freescriptable();
    }

    level utility::flag_set("burned_husk_dissolved");
    level utility::flag_set("chalk_picked_up");
    zm_quest::function_b57dfe9625966b0b(#"Twins", 0, #"Chalk", 1, 1);
  }
}

function function_690088e6af5473f7(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped) {
    return;
  }

  function_4ef47d3c5c627fb6();
  level utility::flag_wait("placed_swing_seat");
}

function function_c5e685fefd426d64() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, smeansofdeath, modelname, tagname, partname, idflags, objweapon);

    if(!isPlayer(attacker)) {
      continue;
    }

    if(objweapon == attacker getcurrentweapon()) {
      iprintlnbold("<dev string:xc2>");

      break;
    }
  }

  level utility::flag_set("drop_past_swing_seat");
}

function function_22b871f39102bfae(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped || var_9aa8051c29247bff) {
    level utility::flag_set("placed_swing_seat");
    past_swing_seat = utility::getStruct("past_swing_seat", "targetname");

    if(isDefined(past_swing_seat.mdl)) {
      past_swing_seat.mdl unlink();
      past_swing_seat.mdl delete();
    }
  }

  if(b_skipped) {
    level utility::flag_set("drop_past_swing_seat");
    wait 2;
    level utility::flag_set("swing_seat_picked_up");
    level utility::flag_set("placed_swing_seat");
    zm_quest::function_b57dfe9625966b0b(#"Twins", 0, #"swing", 1, 1);
  }
}

function function_3af799896b808bfe(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped) {
    return;
  }

  function_4ef47d3c5c627fb6();
  var_bcd2af765d65a85e = utility::getStruct("future_ghost_child", "targetname");
  waitframe();
  var_bcd2af765d65a85e.interaction = zm_quest::function_91f9590e98d57ff6(var_bcd2af765d65a85e.origin, &function_b582d341ec659aa, &function_ccffeb65023f2b0e);
  level utility::flag_wait("returned_chalk");
  level thread zm_round_spawning::function_b1aacaee86092345(1, "quest_return_chalk");

  if(utility::issharedfuncdefined(#"hash_35a8a38414b22d5", #"disable")) {
    utility::callsharedfunc(#"hash_35a8a38414b22d5", #"disable");
  }

  var_bcd2af765d65a85e.interaction zm_quest::function_9170db4686f796e2();
  var_92f5026215e46a29 = utility::spawn_model(var_bcd2af765d65a85e.script_noteworthy, var_bcd2af765d65a85e.origin, var_bcd2af765d65a85e.angles);
  var_92f5026215e46a29 bobbing(anglestoup(var_92f5026215e46a29.angles), 0.5, 3, 3);
  playFXOnTag(level._effect["chalk_stick_ambient"], var_92f5026215e46a29, "tag_origin");
  playsoundatpos(var_92f5026215e46a29.origin, #"hash_bcbed56d1f9cab47");
  wait 3;
  playFX(level._effect["two_sister_scene_energy_ball_despawn"], var_92f5026215e46a29.origin);
  waitframe();
  var_92f5026215e46a29 delete();
  wait 2;
  level thread zm_quest::function_97dffdc4f7e787fe(0, undefined, undefined, undefined, 0, 0, 1);
  function_f16a412242d2811c("swing_clip_future");
  level thread function_9c82acc06745d81a("swing_clip_future", "swing_safe_point_future");
  wait 1;
  var_e154960bdf50a35f = utility::getStruct("twins_swing_vig");
  var_e154960bdf50a35f thread scene::play();
  level utility::flag_wait("twins_swing_vig_finished");

  if(utility::issharedfuncdefined(#"hash_35a8a38414b22d5", #"enable")) {
    utility::callsharedfunc(#"hash_35a8a38414b22d5", #"enable");
  }

  level thread zm_round_spawning::function_b1aacaee86092345(0, "quest_return_chalk");
}

function function_9c82acc06745d81a(var_b062002063ae19e6, var_d6151594e6b55da4) {
  level endon(#"game_ended");
  var_738039a2ea47f52e = utility::getStructArray(var_d6151594e6b55da4, "targetname");
  clip = getEnt(var_b062002063ae19e6, #targetname);

  if(!clip || !var_738039a2ea47f52e) {
    return;
  }

  wait 1;

  foreach(player in level.players) {
    if(player istouching(clip)) {
      closest_point = sortbydistance(var_738039a2ea47f52e, player.origin)[0];
      player dontinterpolate();
      player setOrigin(closest_point.origin);

      if(!isDefined(closest_point.angles)) {
        closest_point.angles = (0, 0, 0);
      }

      player setplayerangles(closest_point.angles);
    }
  }
}

function function_ff8d037638ae45ec() {
  var_3735e8a1f2557858 = getEnt("twins_swing_seat_future", #targetname);

  if(isDefined(var_3735e8a1f2557858)) {
    var_3735e8a1f2557858 delete();
  }

  self.var_2a345ab3ef50328c = scene::get_entities();

  foreach(model in self.var_2a345ab3ef50328c) {
    if(isDefined(model) && issubstr(model.model, "npc_sister")) {
      model utility::function_7c10ea82c1e305b8("reveal", "invisible");
      model dontcastshadows();

      if(issubstr(model.model, "spectral")) {
        model.var_65cf0f437ff2d050 = spawnscriptable("sat_zm_sat_scriptable_mantis_twins_clip", model.origin, model.angles);
        model.var_65cf0f437ff2d050 thread function_59da914cbdb4429f(model);
      }
    }
  }
}

function function_9260e769f742ff45() {
  var_e59706fe1b81873f = getDvar(@ "scr_force_team", "allies");

  foreach(sceneobjectdata in self.scenedata.sceneobjectdata) {
    if(sceneobjectdata.entity.animname == "sister_skeletal" || sceneobjectdata.entity.animname == "sister_spectral") {
      sceneobjectdata.entity val::set("peck_scenes", "ignoreme", 1);
      sceneobjectdata.entity val::set("peck_scenes", "ignoreall", 1);
      sceneobjectdata.entity val::set("peck_scenes", "death", 0);
      sceneobjectdata.entity val::set("peck_scenes", "damage", 0);
      sceneobjectdata.entity val::set("peck_scenes", "ignore_cleanup", 1);
      sceneobjectdata.entity.ignore_enemy_count = 1;
      sceneobjectdata.entity.team = var_e59706fe1b81873f;
      sceneobjectdata.entity.agentteam = var_e59706fe1b81873f;
      sceneobjectdata.entity function_66dc8b6ae969f66d(1);
      sceneobjectdata.entity setcanusecover(0);
    }

    if(sceneobjectdata.entity.animname == "sister_skeletal") {
      level.var_80c539edc0ce231d = sceneobjectdata.entity;
      continue;
    }

    if(sceneobjectdata.entity.animname == "sister_spectral") {
      level.var_c02a14d3bc4b11c6 = sceneobjectdata.entity;
    }
  }

  level notify(#"hash_323ddea58a826636", var_e59706fe1b81873f, [level.var_80c539edc0ce231d, level.var_c02a14d3bc4b11c6]);
}

function function_630160cd2e04c758() {
  iprintlnbold("<dev string:xe6>");

  level endon(#"game_ended");
  waittime = scene::function_b3c7b792a7a154fa("swing");
  wait 1.5;

  iprintlnbold("<dev string:xfd>");

  foreach(model in self.var_2a345ab3ef50328c) {
    if(isDefined(model) && issubstr(model.model, "npc_sister")) {
      model castshadows();
      model utility::function_7c10ea82c1e305b8("reveal", "reveal_in");
    }
  }

  wait waittime - 3 - 1.5;

  foreach(model in self.var_2a345ab3ef50328c) {
    if(isDefined(model) && issubstr(model.model, "npc_sister")) {
      model utility::function_7c10ea82c1e305b8("reveal", "reveal_out");
      model dontcastshadows();
    }
  }

  wait 3;
  thread scene::play(undefined, "outro");
  waittime = scene::function_b3c7b792a7a154fa("outro");
  utility::delaythread(waittime, &scene::stop);
  wait 3;
  level utility::flag_set("twins_swing_vig_finished");
}

function function_6c91f658dc5e28d9() {
  level.var_80c539edc0ce231d dialogue::say(#"hash_f8a7f13df383aada");
  level.var_c02a14d3bc4b11c6 dialogue::say(#"hash_e42e59df651b0e04");
  level.var_c02a14d3bc4b11c6 dialogue::say(#"hash_e42e5adf651b0fb7");
  level.var_80c539edc0ce231d dialogue::say(#"hash_f8a7ee3df383a5c1");
}

function function_1f185b3adfec07aa(instance, player) {
  if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_mantis/repair_swing_seat", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_bb6baf8aea3e404e(player) {
  level utility::flag_set("placed_swing_seat");
}

function function_ccffeb65023f2b0e(instance, player) {
  if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_mantis/return_chalk", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_b582d341ec659aa(player) {
  level utility::flag_set("returned_chalk");
  callback::callback("returned_chalk", {});
  function_c4348e073a6dd322();
}

function function_bffbb87e87467195(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped) {
    level utility::flag_set("returned_chalk");
    callback::callback("returned_chalk", {});
  }

  level zm_quest::function_ad7936cf139a7fd7(9);
}

function function_8a7f2f009ff302fe(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped) {}
}

function function_6649cb0274f87769(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped) {}
}

function function_12070ed6e98c98d4(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped) {}
}

function function_20e63c8becf7d0c(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped || function_e47978231f7567bf()) {
    return;
  }

  function_4ef47d3c5c627fb6();
  future_toolbox = utility::getStruct("future_toolbox", "targetname");
  interaction = zm_quest::function_91f9590e98d57ff6(future_toolbox.origin, &function_c58a761eb7abfef0, &function_9ac6b58ce5c656ec, "small_unusablewhenobstructed");
  level utility::flag_wait("opened_toolbox");
  future_toolbox.sbl setscriptablepartstate("anim", "open");
  future_toolbox function_fafaf224bad8c988("irradiated_seed");
  interaction zm_quest::function_9170db4686f796e2();
  var_c82e92221508f010 = zm_quest::function_91f9590e98d57ff6(future_toolbox.origin, &function_c06115461f50e5e4, &function_18a0294547883120, "small_unusablewhenobstructed");
  level utility::flag_wait("pickup_magic_seed");
  future_toolbox function_8ba297827d67c95c();
  future_toolbox.sbl setscriptablepartstate("base", "hide_seed");
  var_c82e92221508f010 zm_quest::function_9170db4686f796e2();
}

function function_18a0294547883120(instance, player) {
  if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_mantis/pick_up", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_c06115461f50e5e4(player) {
  level utility::flag_set("pickup_magic_seed");
  level utility::delaythread(0.5, &battlechatter_mp::trysaylocalsound, player, #"bc_flavor_player_positive");
  zm_quest::function_b57dfe9625966b0b(#"music_box", 0, #"seed", 1, 1);
  zm_quest::function_55fa563df88a2834(#"music_box", #"seed", 1, player);
}

function function_ef575b17eaf53f35(b_skipped, var_9aa8051c29247bff) {
  var_9aa8051c29247bff = function_e47978231f7567bf();

  if(b_skipped || var_9aa8051c29247bff) {
    level utility::flag_set("pickup_magic_seed");
    zm_quest::function_b57dfe9625966b0b(#"music_box", 0, #"seed", 1, 1);
  }

  future_toolbox = utility::getStruct("future_toolbox", "targetname");

  if(isDefined(future_toolbox.sbl)) {
    future_toolbox.sbl setscriptablepartstate("anim", "open");
  }

  function_c54964758ba89b36();
}

function function_9ac6b58ce5c656ec(instance, player) {
  if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_mantis/future_toolbox_btn", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_c58a761eb7abfef0(player) {
  level utility::flag_set("opened_toolbox");
}

function function_d35924eedd5ad7c1(b_skipped, var_9aa8051c29247bff) {
  level endon(#"game_ended");

  if(b_skipped || function_e47978231f7567bf()) {
    return;
  }

  function_4ef47d3c5c627fb6();
  plant_tree_pos = utility::getStruct("past_magic_tree_pos", "targetname");
  interaction = zm_quest::function_91f9590e98d57ff6(plant_tree_pos.origin, &function_301f6bb916ceb36a, &function_8403b785ae915286);
  interaction.parent_struct = plant_tree_pos;
  level utility::flag_wait("planted_tree");
  function_4ef47d3c5c627fb6();
  interaction zm_quest::function_9170db4686f796e2();
  function_f16a412242d2811c("sapling_tree_clip");
  playsoundatpos(plant_tree_pos.origin, #"evt_mq_plant_seed");
  playFX(level._effect["seed_into_ground"], plant_tree_pos.origin + (0, 0, 20));
  wait 2;
  function_a3a3091dcd2a8848();
}

function function_3d3bec60cca5f39c(b_skipped, var_9aa8051c29247bff) {
  var_9aa8051c29247bff = function_e47978231f7567bf();
  level thread namespace_3a4065374e79757b::function_e9fd14ede793ef0d("sapling_defend");

  if(b_skipped || var_9aa8051c29247bff) {
    var_7d7970908cd0b46c = utility::getStruct("past_magic_tree_pos", "targetname");
    var_7d7970908cd0b46c.sbl = spawnscriptable(var_7d7970908cd0b46c.script_noteworthy, var_7d7970908cd0b46c.origin, var_7d7970908cd0b46c.angles);
    var_7d7970908cd0b46c.sbl setscriptablepartstate("base", "small");
    var_7d7970908cd0b46c.sbl setscriptablepartstate("fx", "finish");
    function_f16a412242d2811c("sapling_tree_clip");
    level utility::flag_set("planted_tree");
    level utility::flag_set("tree_charged");
  }

  function_c54964758ba89b36();
}

function function_8403b785ae915286(instance, player) {
  if(!zm_quest::function_b0a5181ebe7bb905() || !zm_quest::function_f98968f17772726c() || player.interactions_disabled) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(utility::flag("gonna_timetravel_after_special_round")) {
    return;
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"zm_sat_mantis/past_derbris_des", #type: "HINT_BUTTON"};
}

function function_301f6bb916ceb36a(player) {
  if(!zm_quest::function_f98968f17772726c()) {
    return;
  }

  if(utility::flag("gonna_timetravel_after_special_round")) {
    return;
  }

  level utility::flag_set("planted_tree");
  self.parent_struct.activator = player;
}

function function_a3a3091dcd2a8848(b_skipped, var_9aa8051c29247bff) {
  level endon(#"game_ended");

  if(b_skipped) {
    return;
  }

  var_f637f10828dd8eda = ["zone_street_7_p", "zone_street_5_p", "zone_street_6_p", "zone_street_4_p", "zone_street_3_p", "zone_street_2_p", "zone_street_1_p"];
  level thread zm_quest::function_97dffdc4f7e787fe(0, var_f637f10828dd8eda, undefined, undefined, 1);
  level thread namespace_3a4065374e79757b::function_c2dc5fbb02fcae3a("sapling_defend", var_f637f10828dd8eda, #"sapling_defend");
  var_7d7970908cd0b46c = utility::getStruct("past_magic_tree_pos", "targetname");
  playsoundatpos(var_7d7970908cd0b46c.origin, #"hash_43c8425d22e2fb1f");
  level utility::flag_clear("rbz_allow_exfil");
  wait 1;
  var_7d7970908cd0b46c.sbl = spawnscriptable(var_7d7970908cd0b46c.script_noteworthy, var_7d7970908cd0b46c.origin, var_7d7970908cd0b46c.angles);
  waitframe();
  var_7d7970908cd0b46c.sbl setscriptablepartstate("base", "small");
  var_7d7970908cd0b46c function_543c34973b1fe755("charge_magic_tree", 30, 500, "soul_charged", 20, 15, 1, zm_round_logic::function_c00961f92fc28240() + 2 + level.players.size, 0, 1, "sapling_soul_impact");
  var_7d7970908cd0b46c.sbl setscriptablepartstate("fx", "finish");
  level thread namespace_3a4065374e79757b::function_e9fd14ede793ef0d("sapling_defend");
  level thread zm_quest::function_97dffdc4f7e787fe(0, var_f637f10828dd8eda, undefined, undefined, 1);
  function_fc6586658f88be77(var_7d7970908cd0b46c.origin, 1);
  level utility::flag_set("rbz_allow_exfil");
  level utility::flag_set("tree_charged");
}

function function_5df3d0c824a31e0d(b_skipped, var_9aa8051c29247bff) {
  level endon(#"game_ended");
  var_52fe21160421c = utility::getStruct("future_magic_tree_pos", "targetname");
  var_52fe21160421c.mdl = utility::spawn_model(var_52fe21160421c.script_noteworthy, var_52fe21160421c.origin, var_52fe21160421c.angles);
  activateworldevent("we_lgt_tree");
  growth_tree_clip = utility::getent_or_struct("growth_tree_clip", "targetname");

  if(isDefined(growth_tree_clip)) {
    growth_tree_clip show();
    growth_tree_clip disconnectPaths();
  }

  var_52fe21160421c.vfx = function_5cb04c35b2faa393("magic_tree_full_grown", var_52fe21160421c.mdl);

  if(b_skipped || function_e47978231f7567bf()) {
    return;
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    spawnoptions = common_item::function_bc5ff2958b71a708(utility::getStruct("dm_axe").origin, utility::getStruct("dm_axe").angles);
    common_item::function_57b88e025e5fb03e("itemspawnentry:zm_sat_item_combataxe", 1, spawnoptions);
    function_4ef47d3c5c627fb6();
  }

  iprintln("<dev string:x10c>");

  var_52fe21160421c.mdl setCanDamage(1);
  var_52fe21160421c.mdl thread function_375bea17479eff41();

  if(zm_quest::function_73720cdf21c3cfd7(#"mantis_mq", #"hash_a0bc753abd1bbc2a")) {
    var_6dc5fe9101608d04 = zm_quest::function_73720cdf21c3cfd7(#"mantis_mq", #"hash_a0bc753abd1bbc2a");
    zm_quest::function_b57dfe9625966b0b(#"music_box", 0, #"firewood", var_6dc5fe9101608d04, 1);
  }

  if(!isDefined(var_6dc5fe9101608d04)) {
    var_6dc5fe9101608d04 = 0;
  }

  while(var_6dc5fe9101608d04 < 3) {
    level waittill(#"hash_894b243c2f8a62a6");
    var_6dc5fe9101608d04++;
    zm_quest::function_b57dfe9625966b0b(#"music_box", 0, #"firewood", var_6dc5fe9101608d04, 1);
    zm_quest::function_4eefe6de31f5ddab(#"mantis_mq", #"hash_a0bc753abd1bbc2a", var_6dc5fe9101608d04);

    if(zm_quest::function_b0a5181ebe7bb905()) {
      level zm_quest::function_9f49b2a045ece8ae(var_6dc5fe9101608d04, 1, #"hash_89e7be40d85af903", #"tree_harvest");
    }
  }

  level thread zm_quest::function_d5ef98341fd6a057([#"hash_10fd76e4c40c0520", #"hash_10fd79e4c40c0a39"]);
  level utility::flag_set("all_strange_firewood_collected");
}

function function_c68c8b2a2634c176(b_skipped, var_9aa8051c29247bff) {
  var_9aa8051c29247bff = function_e47978231f7567bf();

  if(b_skipped || var_9aa8051c29247bff) {
    level utility::flag_set("all_strange_firewood_collected");
    zm_quest::function_b57dfe9625966b0b(#"music_box", 0, #"firewood", 3, 1);
  }

  var_52fe21160421c = utility::getStruct("future_magic_tree_pos", "targetname");

  if(isDefined(var_52fe21160421c.vfx)) {
    var_52fe21160421c.vfx freescriptable();
  }

  function_c54964758ba89b36();
}

function function_375bea17479eff41() {
  level endon(#"game_ended");
  var_23e888a623e441d0 = 0;
  var_6bb97b57a2b109a1 = [-30, 0, 30];

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, smeansofdeath, modelname, tagname, partname, idflags, objweapon);

    if(isDefined(objweapon) && objweapon.basename && issubstr(objweapon.basename, "combataxe")) {
      playsoundatpos(point, #"hash_e08a4893a446e73d");

      while(true) {
        drop_pos = function_c13617e349224404(point, attacker.origin, 60, 80, var_6bb97b57a2b109a1[var_23e888a623e441d0]);

        if(isDefined(drop_pos)) {
          break;
        }

        waitframe();
      }

      item = zm_quest::function_cfc1e3884ae813ac(point, drop_pos, %"hash_275598440727b8d1");

      if(isDefined(item)) {
        var_23e888a623e441d0++;
      }

      if(var_23e888a623e441d0 >= 3) {
        break;
      }
    }

    wait 0.5;
  }

  var_52fe21160421c = utility::getStruct("future_magic_tree_pos", "targetname");

  if(isDefined(var_52fe21160421c.vfx)) {
    var_52fe21160421c.vfx freescriptable();
  }
}

function function_c13617e349224404(origin, attacker_origin, min_radius, max_radius, var_6bb97b57a2b109a1 = 0) {
  var_b6edabc4e1de4617 = vectornormalize2(attacker_origin - origin);
  var_b6edabc4e1de4617 = vectortoangles(var_b6edabc4e1de4617) + (0, var_6bb97b57a2b109a1, 0);
  var_b6edabc4e1de4617 = anglesToForward(var_b6edabc4e1de4617);

  line(origin, origin + var_b6edabc4e1de4617 * 30, (1, 0, 0), 1, 1, 500);

  var_b32a27eb085bbeef = randomintrange(min_radius, max_radius);
  drop_pos = self.origin + var_b6edabc4e1de4617 * var_b32a27eb085bbeef;
  return getgroundposition(drop_pos, 50) + (0, 0, 5);
}

function function_1315aff4cb444bdc(b_skipped, var_9aa8051c29247bff) {
  level endon(#"game_ended");

  if(b_skipped || function_e47978231f7567bf()) {
    return;
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    spawnoptions = common_item::function_bc5ff2958b71a708(utility::getStruct("dm_mol").origin, utility::getStruct("dm_mol").angles);
    common_item::function_57b88e025e5fb03e("itemspawnentry:zm_sat_item_molotov", 1, spawnoptions);
    function_4ef47d3c5c627fb6();
  }

  var_94bb4505ca428717 = utility::getStruct("fireplace_interaction", "targetname");
  interaction = zm_quest::function_91f9590e98d57ff6(var_94bb4505ca428717.origin, &function_b14560ac50603215, &function_1800b9db83d2f2d1, "small_unusablewhenobstructed");

  if(zm_quest::function_73720cdf21c3cfd7(#"mantis_mq", #"all_firewood_placed")) {
    level utility::flag_set("all_firewood_placed");
  }

  level utility::flag_wait("all_firewood_placed");
  zm_quest::function_4eefe6de31f5ddab(#"mantis_mq", #"all_firewood_placed", 1);
  function_4ef47d3c5c627fb6();
  interaction zm_quest::function_9170db4686f796e2();
  var_94bb4505ca428717 function_fafaf224bad8c988("strange_wood_complete");
  function_97fc663d165aa881("fireplace_ambient");
  var_94bb4505ca428717.var_1dd8cc7da5fcf950 = utility::spawn_model(var_94bb4505ca428717.script_noteworthy, var_94bb4505ca428717.origin);
  var_94bb4505ca428717.var_1dd8cc7da5fcf950 setCanDamage(1);
  playsoundatpos(var_94bb4505ca428717.origin, #"hash_17f0cf0546a6b8e3");
  var_94bb4505ca428717.var_1dd8cc7da5fcf950 thread function_6ab1d51d347d8198();
  level utility::flag_wait("fireplace_light_on");
  var_ebd97038913c6368 = utility::getStruct("fireplace_ambient", "targetname");
  function_5cb04c35b2faa393("green_fire", var_ebd97038913c6368);
  playsoundatpos(var_ebd97038913c6368.origin, #"hash_d9478c1bc5c7b3d0");
  var_ecd7c0bd61f12dc1 = utility::getStruct("fireplace_ambient_furture", "targetname");
  function_5cb04c35b2faa393("green_fire", var_ecd7c0bd61f12dc1);
  var_94bb4505ca428717.var_1dd8cc7da5fcf950 delete();
  activateworldevent("we_lgt_fireplace_future");
  activateworldevent("we_lgt_fireplace_past");
  wait 3.5;
  activateworldevent("we_lgt_fireplace_past_green");
  activateworldevent("we_lgt_fireplace_future_green");
}

function function_aff48a419de6fbe5(b_skipped, var_9aa8051c29247bff) {
  var_9aa8051c29247bff = function_e47978231f7567bf();
  var_94bb4505ca428717 = utility::getStruct("fireplace_interaction", "targetname");

  if(b_skipped || var_9aa8051c29247bff) {
    var_94bb4505ca428717 function_fafaf224bad8c988("strange_wood_complete");
    function_97fc663d165aa881("fireplace_ambient");

    if(isDefined(var_94bb4505ca428717.var_1dd8cc7da5fcf950)) {
      var_94bb4505ca428717.var_1dd8cc7da5fcf950 notify(#"hash_ce2f30dcb5a62215");
      var_94bb4505ca428717.var_1dd8cc7da5fcf950 delete();
    }

    var_ebd97038913c6368 = utility::getStruct("fireplace_ambient", "targetname");
    function_5cb04c35b2faa393("green_fire", var_ebd97038913c6368);
    var_ecd7c0bd61f12dc1 = utility::getStruct("fireplace_ambient_furture", "targetname");
    function_5cb04c35b2faa393("green_fire", var_ecd7c0bd61f12dc1);
    activateworldevent("we_lgt_fireplace_past_green");
    activateworldevent("we_lgt_fireplace_future_green");
    level utility::flag_set("all_firewood_placed");
    level utility::flag_set("fireplace_light_on");
  }

  function_c54964758ba89b36();
}

function function_1800b9db83d2f2d1(instance, player) {
  if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_mantis/fireplace_btn", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_b14560ac50603215(player) {
  level utility::flag_set("all_firewood_placed");
}

function function_6ab1d51d347d8198() {
  level endon(#"game_ended");
  self endon(#"hash_ce2f30dcb5a62215");

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, smeansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(isDefined(objweapon) && isDefined(inflictor) && objweapon.basename && (issubstr(objweapon.basename, "molotov") || issubstr(objweapon.basename, "thermobaric_grenade")) && smeansofdeath == "MOD_IMPACT" || utility::isbulletdamage(smeansofdeath) && attacker ammo_mod::function_ba9b2ecd18bdbdd8(objweapon, "napalmburst")) {
      if(isvalidmissile(inflictor)) {
        inflictor.exploding = 1;
        inflictor utility::function_7c10ea82c1e305b8("effects", "explode");
        inflictor missilehidetrail();
        inflictor.prevent_knockdown = 1;
        inflictor notify(#"death");
        inflictor delete();
      }

      iprintlnbold("<dev string:x12b>");

      level utility::flag_set("fireplace_light_on");
      attacker utility::delaythread(3, &zm_vo::function_8c1a12974bd11f01, #"light_on_fireplace", #"bc_flavor_player_positive");
      break;
    }
  }
}

function function_be9411635c934edb(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped || function_e47978231f7567bf()) {
    return;
  }

  function_4ef47d3c5c627fb6();

  if(!zm_quest::function_73720cdf21c3cfd7(#"mantis_mq", #"hash_4bbb2081cb2d4d66")) {
    var_6d913c68631c68f2 = utility::getStruct("hopscotch_x_pos_future", "targetname");
    var_6d913c68631c68f2.mdl = spawnscriptable("sat_zm_sat_scriptable_chalk_drawing", var_6d913c68631c68f2.origin, var_6d913c68631c68f2.angles);
    var_6d913c68631c68f2.mdl utility::function_7c10ea82c1e305b8("base", var_6d913c68631c68f2.script_noteworthy);
    var_6d913c68631c68f2.mdl utility::function_7c10ea82c1e305b8("fade", "fade_in");
    var_6d913c68631c68f2 thread function_28018450d66dae88();
    var_6d913c68631c68f2 function_f473ae00ed8872ee();
    level thread function_22372cf1c0fb1272();
  }

  level utility::flag_set("can_start_hopscotch_game");

  if(zm_quest::function_73720cdf21c3cfd7(#"mantis_mq", #"hash_4bbb2081cb2d4d66")) {
    function_4ef47d3c5c627fb6();
  }

  zm_quest::function_4eefe6de31f5ddab(#"mantis_mq", #"hash_4bbb2081cb2d4d66", 1);
  var_8129256dac77833 = utility::getStruct("hopscotch_center", "targetname");
  var_8129256dac77833 function_3ac40564c8d4a11b("hopscotch", 1);
}

function function_22372cf1c0fb1272() {
  level endon(#"game_ended");
  var_6d913c68631c68f2 = utility::getStruct("hopscotch_x_pos_future", "targetname");
  level notify(#"hash_288f771c7bd85c02");
  level utility::flag_waitopen("timetravel_ongoing");
  function_4ef47d3c5c627fb6();
  wait 3;
  var_6d913c68631c68f2.mdl freescriptable();
}

function function_28018450d66dae88() {
  level endon(#"game_ended");
  level endon(#"hash_288f771c7bd85c02");

  while(true) {
    var_c1907c050ca26d59 = 0;

    foreach(player in level.players) {
      if(distancesquared(player.origin, self.origin) < squared(50)) {
        var_c1907c050ca26d59 = 1;
        break;
      }
    }

    if(var_c1907c050ca26d59) {
      start_time = gettime();
      self.mdl utility::function_7c10ea82c1e305b8("fx", "glow");

      if(!level utility::flag("can_start_hopscotch_game")) {
        level utility::flag_set("can_start_hopscotch_game");
        function_4ef47d3c5c627fb6();
      }
    } else {
      var_892642c01944f9a7 = (zm_quest::function_b0a5181ebe7bb905() ? 9999 : 30) * 1000;

      if(isDefined(start_time) && gettime() - start_time >= var_892642c01944f9a7) {
        self.mdl utility::function_7c10ea82c1e305b8("fx", "off");

        if(level utility::flag("can_start_hopscotch_game")) {
          level utility::flag_clear("can_start_hopscotch_game");
          function_4ef47d3c5c627fb6();
        }
      }
    }

    wait 0.1;
  }
}

function delete_entity(ent) {
  if(isDefined(ent)) {
    ent delete();
  }
}

function function_f473ae00ed8872ee() {
  level endon(#"game_ended");

  while(true) {
    if(level utility::flag("timetravel_ongoing") && level utility::flag("can_start_hopscotch_game")) {
      return;
    }

    wait 1;
  }
}

function function_4dd22669cace77ca(b_skipped, var_9aa8051c29247bff) {
  var_9aa8051c29247bff = function_e47978231f7567bf();

  if(b_skipped || var_9aa8051c29247bff) {
    level utility::flag_set("can_start_hopscotch_game");
    level utility::flag_set("hopscotch_ready");
    level utility::flag_set("hopscotch_success");
    var_8129256dac77833 = utility::getStruct("hopscotch_center", "targetname");
    var_8129256dac77833 thread function_38fbefe3cbd41ad7("hopscotch", 0, 0);
  }

  if(isDefined(level.var_fced6cea364a9934) && isDefined(level.var_fced6cea364a9934.var_fa795a9c34416db2)) {
    var_b3f4db17a9ce9aab = utility::getStruct(level.var_fced6cea364a9934.var_fa795a9c34416db2.target, "targetname");
    playFX(level._effect["hopscotch_success"], var_b3f4db17a9ce9aab.origin, anglesToForward(var_b3f4db17a9ce9aab.angles));
  }

  function_c54964758ba89b36();
}

function function_a59c5f6fb0a7a633(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped || function_e47978231f7567bf()) {
    return;
  }

  level thread namespace_3a4065374e79757b::function_c2dc5fbb02fcae3a("deliver_box", level.var_59f211cd543ad7ea, #"hash_a25feafc46ce156a");
  level.var_40066c69e7313ea5 = utility::getStruct("music_box_start_pos", "targetname");
  level.var_40066c69e7313ea5 function_aab344b8fc8e34e("music_box");
  level thread namespace_3a4065374e79757b::function_e9fd14ede793ef0d("deliver_box");
  level utility::flag_set("music_box_delivered");
}

function function_aab344b8fc8e34e(item_name) {
  level endon(#"game_ended");
  level utility::flag_set("progressing_deliver_musical_items");
  namespace_24edb5d87524aa7f::activate();
  self.mdl = utility::spawn_model(self.script_noteworthy, self.origin, self.angles);
  self.mdl utility::function_7c10ea82c1e305b8("material", "ghost");
  playFX(level._effect["musical_item_spawn"], self.origin);
  playsoundatpos(self.origin, #"hash_465019cf3d9c2911");
  waitframe();
  self.mdl utility::function_7c10ea82c1e305b8("sound", "glow");
  self.mdl utility::function_7c10ea82c1e305b8("fx", "ambient");
  function_4ef47d3c5c627fb6();

  switch (item_name) {
    case #"hash_bcb317cd9dc102be":
      if(isDefined(level.var_fced6cea364a9934) && isDefined(level.var_fced6cea364a9934.activator)) {
        level.var_fced6cea364a9934.activator utility::delaythread(3, &zm_vo::function_8c1a12974bd11f01, #"complete_hopscotch", #"bc_flavor_player_positive");
      }

      break;
    case #"hash_939bc4136a94a244":
      if(isDefined(level.var_b49919ece4547e3e) && isDefined(level.var_b49919ece4547e3e.activator)) {
        level.var_b49919ece4547e3e.activator utility::delaythread(3, &zm_vo::function_8c1a12974bd11f01, #"complete_foursquare", #"bc_flavor_player_positive");
      }

      break;
    case #"hash_3fdfe334265cf2a4":
      if(isDefined(level.var_7837ac835106c029) && isDefined(level.var_7837ac835106c029.activator)) {
        level.var_7837ac835106c029.activator utility::delaythread(3, &zm_vo::function_8c1a12974bd11f01, #"complete_zombiejacks", #"bc_flavor_player_positive");
      }

      break;
    default:
      break;
  }

  thread function_e376d7fb1528e429(item_name, 7, item_name + "_charged");
  self waittill(item_name + "_charge_movement_done");
  wait 2;
  self.mdl utility::function_7c10ea82c1e305b8("sound", "off");
  waitframe();
  level thread zm_quest::function_97dffdc4f7e787fe(0, undefined, undefined, undefined, undefined, 0, 1);
  var_84da5bec0ceec81a = utility::getStruct(item_name + "_reward_pos", "targetname");
  var_fa2e5a0ae52718f4 = var_84da5bec0ceec81a.origin ?? self.mdl.origin;
  function_fc6586658f88be77(var_fa2e5a0ae52718f4);

  if(item_name == "music_box") {
    playsoundatpos(self.mdl.origin, #"hash_dcfe6a0796164c69");
  }

  playFX(level._effect["musical_item_despawn"], self.mdl.origin);
  waitframe();
  self.mdl delete();
  level utility::flag_clear("progressing_deliver_musical_items");
}

function function_bc5cfdf34bdb9324(event_name) {
  level endon(#"game_ended");
  level endon(event_name + "_charge_movement_done");
  level endon(#"hash_49ebe81e4505b503");

  while(true) {
    level utility::flag_wait("timetravel_ongoing");
    wait 1;
    level utility::flag_waitopen("timetravel_ongoing");
    var_f5a228ba6b1cbdbb = namespace_45988aed0166403c::function_c81048da0a68bc6e();

    if(var_f5a228ba6b1cbdbb.name == "past") {
      level thread zm_round_spawning::function_b1aacaee86092345(1, event_name);
      level thread zm_quest::function_9414c909ca3295c4(event_name, 5, zm_round_logic::function_c00961f92fc28240() + 2 * (level.players.size - 1), 1, undefined, undefined, undefined, undefined, undefined, 1);
      continue;
    }

    level thread zm_round_spawning::function_b1aacaee86092345(0, event_name);
    level thread zm_quest::stop_wave_spawner(event_name, 1, 0);
  }
}

function function_302dfb92e38a7236(b_skipped, var_9aa8051c29247bff) {
  var_9aa8051c29247bff = function_e47978231f7567bf();
  level zm_quest::function_ad7936cf139a7fd7(12);

  if(b_skipped) {
    level utility::flag_set("music_box_delivered");
  }

  function_4ef47d3c5c627fb6();
  function_c54964758ba89b36();
  var_67bc22ac1128ee0f = utility::getStruct("music_box_final_pos", "targetname");
  var_67bc22ac1128ee0f.sbl = spawnscriptable(var_67bc22ac1128ee0f.script_noteworthy, var_67bc22ac1128ee0f.origin, var_67bc22ac1128ee0f.angles);
  var_528f168fd7af4b34 = utility::getStruct("future_music_box", "targetname");
  var_528f168fd7af4b34.sbl = spawnscriptable(var_528f168fd7af4b34.script_noteworthy, var_528f168fd7af4b34.origin, var_528f168fd7af4b34.angles);
  wait 1;
  var_67bc22ac1128ee0f.sbl utility::function_7c10ea82c1e305b8("anim", "open");
  var_528f168fd7af4b34.sbl utility::function_7c10ea82c1e305b8("anim", "open");

  if(!var_9aa8051c29247bff && !b_skipped) {
    utility::delaythread(1.5, &zm_quest::function_d5ef98341fd6a057, [#"hash_c94e50a10644e3fc", #"hash_c94e53a10644e915"]);
  }

  wait 3;
  var_67bc22ac1128ee0f.sbl utility::function_7c10ea82c1e305b8("anim", "loop");
  var_528f168fd7af4b34.sbl utility::function_7c10ea82c1e305b8("anim", "loop");

  foreach(other_player in level.players) {
    other_player thread utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_mantis_artifact_3");
  }
}

function function_974cc883d3f3db97(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped) {}
}

function function_93fa864aaa394ae8(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped) {}
}

function function_be5e68c266e21441(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped) {}
}

function function_b57ded7687f9e4e6(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped || function_e47978231f7567bf()) {
    return;
  }

  if(!zm_quest::function_73720cdf21c3cfd7(#"mantis_mq", #"hash_f0bfd917d9f254d9")) {
    level.var_2606c377482920a1 = utility::getStruct("maxis_goggles", "targetname");
    level.var_2606c377482920a1 thread function_41ff23a3d6a442b9();
  } else {
    level utility::flag_set("goggles_fell");
    level utility::flag_set("pickup_maxis_goggles");
    zm_quest::function_b57dfe9625966b0b(#"child_cymbals", 0, #"maxis_goggles", 1, 1);
  }

  if(!zm_quest::function_73720cdf21c3cfd7(#"mantis_mq", #"hash_cd6f13e11a087e3b")) {
    level thread function_be3b34ac4a1d80fc();
  } else {
    level utility::flag_set("pickup_maxis_headset");
    zm_quest::function_b57dfe9625966b0b(#"child_cymbals", 0, #"maxis_headset", 1, 1);
  }

  var_80b1adc77493bb82 = utility::getStruct("toy_box", "targetname");
  interaction = zm_quest::function_91f9590e98d57ff6(var_80b1adc77493bb82.origin, &function_863c512f500750b9, &function_f2811bd5a0c234ed);

  if(zm_quest::function_73720cdf21c3cfd7(#"mantis_mq", #"toy_box_opened")) {
    level utility::flag_set("toy_box_opened");
  }

  level utility::flag_wait("toy_box_opened");
  zm_quest::function_4eefe6de31f5ddab(#"mantis_mq", #"toy_box_opened", 1);
  var_80b1adc77493bb82.sbl setscriptablepartstate("anim", "open");
  interaction zm_quest::function_9170db4686f796e2();
  interaction = zm_quest::function_91f9590e98d57ff6(var_80b1adc77493bb82.origin, &function_3abac75e648edd57, &function_23da4dae800b79cb);
  function_4ef47d3c5c627fb6();
  level utility::flag_wait_all("placed_maxis_goggles", "placed_maxis_headset");
  interaction zm_quest::function_9170db4686f796e2();
  var_80b1adc77493bb82.sbl setscriptablepartstate("fx", "on");
  activateworldevent("we_lgt_toy_box_past");
}

function function_be3b34ac4a1d80fc() {
  var_a81c6f2763506cd = utility::getStructArray("maxis_headset", "targetname");
  var_a42b9828c1c73adf = utility::array_random(var_a81c6f2763506cd);
  var_a42b9828c1c73adf.mdl = utility::spawn_model(var_a42b9828c1c73adf.script_noteworthy, var_a42b9828c1c73adf.origin, var_a42b9828c1c73adf.angles);
  var_a42b9828c1c73adf.mdl hide();
  var_a42b9828c1c73adf thread function_d5332f458e11f915();
  level.var_21835960007b87e4 = zm_quest::function_91f9590e98d57ff6(var_a42b9828c1c73adf.origin, &function_b4a516d50c40fd58, &function_dcacbaead3ef5ddc);
  level.var_21835960007b87e4.parent_struct = var_a42b9828c1c73adf;
  level utility::flag_wait("pickup_maxis_headset");
  zm_quest::function_b57dfe9625966b0b(#"child_cymbals", 0, #"maxis_headset", 1, 1);
  zm_quest::function_4eefe6de31f5ddab(#"mantis_mq", #"hash_cd6f13e11a087e3b", 1);

  foreach(player in level.players) {
    player thread utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_mantis_artifact_4");

    if(player utility::ent_flag("playing_headset_rumble")) {
      player utility::ent_flag_clear("playing_headset_rumble");
    }
  }

  playsoundatpos(var_a42b9828c1c73adf.origin, #"hash_e8c33093c724c82d");
  utility::delaythread(1.5, &zm_quest::function_d5ef98341fd6a057, [#"hash_28ea67d831d7ec09", #"hash_28ea64d831d7e6f0"]);
  level.var_21835960007b87e4 zm_quest::function_9170db4686f796e2();
  var_a42b9828c1c73adf.mdl delete();
}

function function_d5332f458e11f915() {
  level endon(#"game_ended");
  self.mdl endon(#"death");
  self.var_ab47d60368ed0380 = [];

  if(isDefined(self.target)) {
    var_b59c1561d8214b01 = utility::getStruct(self.target, "targetname");
    var_93690ef41c0ef3c3 = var_b59c1561d8214b01.origin;
  }

  if(!isDefined(var_93690ef41c0ef3c3)) {
    var_93690ef41c0ef3c3 = self.origin;
  }

  while(true) {
    foreach(player in level.players) {
      if(player zombie_perks::has_perk("specialty_death_perception") && namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player)) {
        if(distancesquared(player.origin, var_93690ef41c0ef3c3) < squared(48) && abs(player.origin[2] - var_93690ef41c0ef3c3[2]) < 20) {
          if(!arraycontains(self.var_ab47d60368ed0380, player)) {
            self.var_ab47d60368ed0380 = arraycombineunique(self.var_ab47d60368ed0380, [player]);
            self.mdl showtoplayer(player);
            self.mdl hudoutlineenableforclient(player, "death_perception_mantis_mq");
            function_fafaf224bad8c988("headphones");
          }
        } else if(arraycontains(self.var_ab47d60368ed0380, player)) {
          self.var_ab47d60368ed0380 = arrayremove(self.var_ab47d60368ed0380, player);
          self.mdl hudoutlinedisableforclient(player);
          self.mdl hidefromplayer(player);
          function_8ba297827d67c95c();
        }

        if(distancesquared(player.origin, self.origin) < squared(96)) {
          level thread function_a34a67eaa2d4950d(player, "damage_heavy", 0.5);
          continue;
        }

        if(distancesquared(player.origin, self.origin) < squared(256)) {
          level thread function_a34a67eaa2d4950d(player, "damage_light", 1.5);
        }
      }
    }

    wait 0.1;
  }
}

function function_a34a67eaa2d4950d(player, var_4152865202c85ac0, delay = 1.5) {
  if(!player utility::ent_flag("playing_headset_rumble")) {
    player utility::ent_flag_set("playing_headset_rumble");
    player playRumbleOnEntity(var_4152865202c85ac0);
    player utility::delaythread(delay, &utility::ent_flag_clear, "playing_headset_rumble");
  }
}

function function_dcacbaead3ef5ddc(instance, player) {
  if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled && arraycontains(instance.parent_struct.var_ab47d60368ed0380, player)) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_mantis/pick_up", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_b4a516d50c40fd58(player) {
  if(!isDefined(self.parent_struct) || !arraycontains(self.parent_struct.var_ab47d60368ed0380, player)) {
    return;
  }

  level utility::flag_set("pickup_maxis_headset");
  zm_quest::function_55fa563df88a2834(#"child_cymbals", #"maxis_headset", 1, player);
  function_4ef47d3c5c627fb6();
}

function function_f2811bd5a0c234ed(instance, player) {
  if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_mantis/toy_box_open_des", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_863c512f500750b9(player) {
  level utility::flag_set("toy_box_opened");
  level utility::delaythread(1.5, &battlechatter_mp::trysaylocalsound, player, #"hash_5212ed7ec42f115a");
}

function function_23da4dae800b79cb(instance, player) {
  if(!level utility::flag("pickup_maxis_goggles") && !level utility::flag("pickup_maxis_headset")) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_mantis/toy_box_place_btn", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_3abac75e648edd57(player) {
  if(level utility::flag("pickup_maxis_goggles") && !level utility::flag("placed_maxis_goggles")) {
    level utility::flag_set("placed_maxis_goggles");
    var_3ea3f9159ac03e2b = utility::getStruct("maxis_goggles_in_box", "targetname");
    var_3ea3f9159ac03e2b.mdl = utility::spawn_model(var_3ea3f9159ac03e2b.script_noteworthy, var_3ea3f9159ac03e2b.origin, var_3ea3f9159ac03e2b.angles);
    var_3ea3f9159ac03e2b.mdl thread start_bobbing(5, 5);
    playsoundatpos(var_3ea3f9159ac03e2b.origin, #"evt_mq_goggles_drop");
  }

  if(level utility::flag("pickup_maxis_headset") && !level utility::flag("placed_maxis_headset")) {
    level utility::flag_set("placed_maxis_headset");
    var_fdfaef4faed04e49 = utility::getStruct("maxis_headphone_in_box", "targetname");
    var_fdfaef4faed04e49.mdl = utility::spawn_model(var_fdfaef4faed04e49.script_noteworthy, var_fdfaef4faed04e49.origin, var_fdfaef4faed04e49.angles);
    var_fdfaef4faed04e49.mdl thread start_bobbing(5, 5, 1);
    playsoundatpos(var_fdfaef4faed04e49.origin, #"hash_910e905dbe56f3c4");
  }

  if(utility::flag("placed_maxis_headset") && utility::flag("placed_maxis_goggles")) {
    player utility::delaythread(1.5, &zm_vo::function_8c1a12974bd11f01, #"hash_e38a753c8ae0bbc8", #"bc_flavor_player_positive");
  }
}

function function_41ff23a3d6a442b9() {
  level endon(#"game_ended");
  self.mdl = utility::spawn_model(self.script_noteworthy, self.origin, self.angles);
  var_5660a35a29e9c53e = utility::getStruct(self.target, "targetname");
  var_eb0640e2a7ed873c = utility::spawn_model(var_5660a35a29e9c53e.script_noteworthy, var_5660a35a29e9c53e.origin, var_5660a35a29e9c53e.angles);
  var_eb0640e2a7ed873c setCanDamage(1);

  while(true) {
    var_eb0640e2a7ed873c waittill(#"damage", damage, attacker, direction_vec, point, smeansofdeath, modelname, tagname, partname, idflags, objweapon);

    if(isPlayer(attacker)) {
      break;
    }
  }

  var_eb0640e2a7ed873c delete();
  var_ea06528ef6399a94 = utility::getStruct("maxis_goggles_drop_pos", "targetname");
  playFXOnTag(level._effect["new_zombie_soul_trail"], self.mdl, "tag_origin");
  self.mdl moveTo(var_ea06528ef6399a94.origin, 2, 2, 0);
  self.mdl rotateTo(var_ea06528ef6399a94.angles, 1, 1, 0);
  self.mdl waittill(#"movedone");
  stopFXOnTag(level._effect["new_zombie_soul_trail"], self.mdl, "tag_origin");
  playsoundatpos(var_ea06528ef6399a94.origin, #"evt_mq_goggles_drop");
  level utility::flag_set("goggles_fell");
  function_4ef47d3c5c627fb6();
  thread function_cdbc82c989c13800(var_ea06528ef6399a94);
}

function function_cdbc82c989c13800(var_ea06528ef6399a94) {
  level endon(#"game_ended");
  level endon(#"hash_9a3b0d53b5aab134");
  level endon(#"hash_4dcc4e6028fe8160");
  dist2 = 62500;

  while(true) {
    foreach(player in level.players) {
      if(!player zombie_perks::has_perk("specialty_w_mod")) {
        continue;
      }

      if(distancesquared(player.origin, var_ea06528ef6399a94.origin) < dist2 && isDefined(player.var_4fd5ac47a9bd8c18) && isDefined(player.var_4fd5ac47a9bd8c18.e_mover)) {
        var_df3656faa65f9b9f = player;
        var_df3656faa65f9b9f utility::callsharedfunc(#"w_mod", #"hash_f5a9afab08f0dcea", self.mdl);
        var_df3656faa65f9b9f.var_4fd5ac47a9bd8c18.var_21c148796dcc185f = 0;
        thread function_87f99ca525b1fd0(var_df3656faa65f9b9f);
        break;
      }
    }

    if(isDefined(var_df3656faa65f9b9f)) {
      break;
    }

    wait 1;
  }

  thread function_acdd1010a3aed2c5(var_df3656faa65f9b9f);
}

function function_87f99ca525b1fd0(var_df3656faa65f9b9f) {
  level endon(#"game_ended");
  level endon(#"hash_9a3b0d53b5aab134");

  while(var_df3656faa65f9b9f.var_4fd5ac47a9bd8c18 && var_df3656faa65f9b9f.var_4fd5ac47a9bd8c18.e_mover) {
    waitframe();
  }

  var_ea06528ef6399a94 = utility::getStruct("maxis_goggles_drop_pos", "targetname");
  level notify(#"hash_4dcc4e6028fe8160");
  level.var_2606c377482920a1 thread function_cdbc82c989c13800(var_ea06528ef6399a94);
}

function function_acdd1010a3aed2c5(var_df3656faa65f9b9f) {
  level endon(#"game_ended");
  level endon(#"hash_9a3b0d53b5aab134");

  while(var_df3656faa65f9b9f.var_4fd5ac47a9bd8c18 && var_df3656faa65f9b9f.var_4fd5ac47a9bd8c18.e_mover) {
    if(distancesquared(var_df3656faa65f9b9f.var_4fd5ac47a9bd8c18.e_mover.origin, self.mdl.origin) < 25) {
      self.mdl linkTo(var_df3656faa65f9b9f.var_4fd5ac47a9bd8c18.e_mover);
      playsoundatpos(self.mdl.origin, #"evt_mq_goggles_pickup");
      var_df3656faa65f9b9f.var_4fd5ac47a9bd8c18.var_21c148796dcc185f = 1;
      var_df3656faa65f9b9f utility::callsharedfunc(#"w_mod", #"hash_f55a11e321b0a83d");
      thread function_360f3ce9554d976a(var_df3656faa65f9b9f);
      break;
    }

    wait 0.5;
  }
}

function function_360f3ce9554d976a(var_df3656faa65f9b9f) {
  level endon(#"game_ended");

  while(isDefined(var_df3656faa65f9b9f.var_4fd5ac47a9bd8c18) && isDefined(var_df3656faa65f9b9f.var_4fd5ac47a9bd8c18.e_mover)) {
    if(!isDefined(self.mdl) || !isDefined(self.mdl.origin)) {
      wait 0.1;
      continue;
    }

    zone_struct = zone_manager::function_90e5c3e2272b0130(self.mdl.origin);

    if(isDefined(zone_struct) && isDefined(zone_struct.zone_name)) {
      wait 2;
      zone_struct = zone_manager::function_90e5c3e2272b0130(self.mdl.origin);

      if(isDefined(zone_struct) && isDefined(zone_struct.zone_name)) {
        break;
      }
    }

    wait 0.1;
  }

  drop_pos = getrandomnavpoint(var_df3656faa65f9b9f.origin, 10);

  if(!isDefined(drop_pos)) {
    drop_pos = var_df3656faa65f9b9f.origin;
  }

  var_4331e43ebb80120e = zm_quest::function_cfc1e3884ae813ac(self.mdl.origin, drop_pos + (0, 0, 15), %"hash_48e6e1f630396901");
  playsoundatpos(self.mdl.origin, #"evt_mq_goggles_drop");
  utility::delaythread(1, &function_47af575f3c8d2ff7, var_4331e43ebb80120e);
  self.mdl delete();
  level notify(#"hash_9a3b0d53b5aab134");
}

function function_47af575f3c8d2ff7(var_4331e43ebb80120e) {
  level endon(#"game_ended");

  if(!isDefined(var_4331e43ebb80120e)) {
    return;
  }

  if(!isDefined(var_4331e43ebb80120e.angles)) {
    var_4331e43ebb80120e.angles = (0, 0, 0);
  }

  level.var_91c2adbfffbfede5 = utility::spawn_model("tag_origin", var_4331e43ebb80120e.origin, (0, 0, 0));
  localangles = combineangles(invertangles(level.var_91c2adbfffbfede5.angles), var_4331e43ebb80120e.angles);
  localorigin = rotatevectorinverted(var_4331e43ebb80120e.origin - level.var_91c2adbfffbfede5.origin, level.var_91c2adbfffbfede5.origin);
  var_4331e43ebb80120e scriptablesetparententity(level.var_91c2adbfffbfede5, localorigin, localangles);
  level.var_91c2adbfffbfede5 bobbing(anglestoup(level.var_91c2adbfffbfede5.angles), 3, 5, 5);
  function_4ef47d3c5c627fb6();
  level utility::flag_wait("pickup_maxis_goggles");
  level.var_91c2adbfffbfede5 delete();
}

function function_bc6b7cb4d876ee53(b_skipped, var_9aa8051c29247bff) {
  var_9aa8051c29247bff = function_e47978231f7567bf();

  if(b_skipped || var_9aa8051c29247bff) {
    var_3ea3f9159ac03e2b = utility::getStruct("maxis_goggles_in_box", "targetname");

    if(!isDefined(var_3ea3f9159ac03e2b.mdl)) {
      var_3ea3f9159ac03e2b.mdl = utility::spawn_model(var_3ea3f9159ac03e2b.script_noteworthy, var_3ea3f9159ac03e2b.origin, var_3ea3f9159ac03e2b.angles);
      var_3ea3f9159ac03e2b.mdl bobbing(anglestoup(var_3ea3f9159ac03e2b.mdl.angles), 3, 5, 5);
    }

    var_fdfaef4faed04e49 = utility::getStruct("maxis_headphone_in_box", "targetname");

    if(!isDefined(var_fdfaef4faed04e49.mdl)) {
      var_fdfaef4faed04e49.mdl = utility::spawn_model(var_fdfaef4faed04e49.script_noteworthy, var_fdfaef4faed04e49.origin, var_fdfaef4faed04e49.angles);
      var_fdfaef4faed04e49.mdl bobbing(anglestoup(var_fdfaef4faed04e49.mdl.angles), 3, 5, 5);
    }

    var_80b1adc77493bb82 = utility::getStruct("toy_box", "targetname");
    var_80b1adc77493bb82.sbl setscriptablepartstate("anim", "open");
    var_80b1adc77493bb82.sbl setscriptablepartstate("fx", "on");
    zm_quest::function_b57dfe9625966b0b(#"child_cymbals", 0, #"maxis_goggles", 1, 1);
    zm_quest::function_b57dfe9625966b0b(#"child_cymbals", 0, #"maxis_headset", 1, 1);
    level utility::flag_set("toy_box_opened");
    level utility::flag_set("goggles_fell");
    level utility::flag_set("pickup_maxis_goggles");
    level utility::flag_set("pickup_maxis_headset");
    level utility::flag_set("placed_maxis_goggles");
    level utility::flag_set("placed_maxis_headset");
  }

  function_c54964758ba89b36();
  var_396cac10056a53f2 = utility::getStruct("future_toy_box", "targetname");
  var_396cac10056a53f2.sbl = utility::spawn_model(var_396cac10056a53f2.script_noteworthy, var_396cac10056a53f2.origin, var_396cac10056a53f2.angles);
  var_396cac10056a53f2.sbl utility::function_7c10ea82c1e305b8("anim", "open");
  var_396cac10056a53f2.sbl utility::function_7c10ea82c1e305b8("fx", "on");
  function_f16a412242d2811c("future_toy_box_clip");
}

function function_daab36af3c775d78(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped || function_e47978231f7567bf()) {
    return;
  }

  var_b399577791a5fae4 = utility::getStruct("foursquare_x_pos_future", "targetname");
  var_b399577791a5fae4.mdl = spawnscriptable("sat_zm_sat_scriptable_chalk_drawing", var_b399577791a5fae4.origin, var_b399577791a5fae4.angles);
  var_b399577791a5fae4.mdl utility::function_7c10ea82c1e305b8("base", var_b399577791a5fae4.script_noteworthy);
  var_b399577791a5fae4.mdl utility::function_7c10ea82c1e305b8("fade", "fade_in");
  level thread function_50eb91766c602466();
  level utility::flag_wait("start_foursquare_game");
}

function function_5374d7f660d30473(b_skipped, var_9aa8051c29247bff) {
  var_9aa8051c29247bff = function_e47978231f7567bf();

  if(b_skipped || var_9aa8051c29247bff) {
    level utility::flag_set("mantis_mq_ball_set");
    level utility::flag_set("ball_set");
  }

  function_c54964758ba89b36();
}

function function_c44e8dbbcf925037(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped || function_e47978231f7567bf()) {
    return;
  }

  if(!level utility::flag("timetravel_ongoing")) {
    function_4ef47d3c5c627fb6();
  }

  var_918c868d2749723d = utility::getStruct("foursquare_center", "targetname");
  var_918c868d2749723d function_3ac40564c8d4a11b("foursquare", 1);
}

function function_e9208da6a254cc78(b_skipped, var_9aa8051c29247bff) {
  var_9aa8051c29247bff = function_e47978231f7567bf();

  if(b_skipped || var_9aa8051c29247bff) {
    level utility::flag_set("foursquare_ready");
    level utility::flag_set("foursquare_success");
    var_918c868d2749723d = utility::getStruct("foursquare_center", "targetname");
    var_918c868d2749723d thread function_38fbefe3cbd41ad7("foursquare", 0, 0);
  }

  function_c54964758ba89b36();

  if(isDefined(level.var_b49919ece4547e3e) && isDefined(level.var_b49919ece4547e3e.var_fa795a9c34416db2)) {
    playFX(level._effect["foursquare_success"], level.var_b49919ece4547e3e.var_fa795a9c34416db2.origin, anglesToForward(level.var_b49919ece4547e3e.var_fa795a9c34416db2.angles));
  }
}

function function_834b8742172a8501(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped || function_e47978231f7567bf()) {
    return;
  }

  level thread namespace_3a4065374e79757b::function_c2dc5fbb02fcae3a("deliver_cymbals", level.var_59f211cd543ad7ea, #"hash_a25feafc46ce156a");
  level.var_87edc4844f7756db = utility::getStruct("monkey_cymbals_start_pos", "targetname");
  level.var_87edc4844f7756db function_aab344b8fc8e34e("monkey_cymbals");
  level thread namespace_3a4065374e79757b::function_e9fd14ede793ef0d("deliver_cymbals");
  level utility::flag_set("monkey_cymbals_delivered");
}

function function_eed1bacc6a93026c(b_skipped, var_9aa8051c29247bff) {
  var_9aa8051c29247bff = function_e47978231f7567bf();
  level zm_quest::function_ad7936cf139a7fd7(15);

  if(b_skipped) {
    level utility::flag_set("monkey_cymbals_delivered");
  }

  function_4ef47d3c5c627fb6();
  function_c54964758ba89b36();
  var_e801abc2334822bd = utility::getStruct("monkey_cymbals_in_box");
  var_e801abc2334822bd.mdl = utility::spawn_model(var_e801abc2334822bd.script_noteworthy, var_e801abc2334822bd.origin, var_e801abc2334822bd.angles);
  var_e801abc2334822bd.mdl utility::function_7c10ea82c1e305b8("material", "remove");
  var_80b1adc77493bb82 = utility::getStruct("toy_box");
  var_80b1adc77493bb82.var_5074535cf36b7782 = function_5cb04c35b2faa393("toybox_complete", var_80b1adc77493bb82);
  var_396cac10056a53f2 = utility::getStruct("future_toy_box", "targetname");
  var_396cac10056a53f2.var_5074535cf36b7782 = function_5cb04c35b2faa393("toybox_complete", var_396cac10056a53f2);
  var_177f4904b7d9bed = utility::getStruct("future_monkey_cymbals_in_box");
  var_177f4904b7d9bed.mdl = utility::spawn_model(var_177f4904b7d9bed.script_noteworthy, var_177f4904b7d9bed.origin, var_177f4904b7d9bed.angles);
  var_177f4904b7d9bed.mdl utility::function_7c10ea82c1e305b8("material", "remove");
  var_3fef63e1d71c19c8 = utility::getStruct("future_maxis_goggles_in_box");
  var_3fef63e1d71c19c8.mdl = utility::spawn_model(var_3fef63e1d71c19c8.script_noteworthy, var_3fef63e1d71c19c8.origin, var_3fef63e1d71c19c8.angles);
  var_3fef63e1d71c19c8.mdl thread start_bobbing(5, 5);
  var_446c83597103a7de = utility::getStruct("future_maxis_headphone_in_box");
  var_446c83597103a7de.mdl = utility::spawn_model(var_446c83597103a7de.script_noteworthy, var_446c83597103a7de.origin, var_446c83597103a7de.angles);
  var_446c83597103a7de.mdl thread start_bobbing(5, 5, 1);
  activateworldevent("we_lgt_toy_box_future");

  if(!var_9aa8051c29247bff && !b_skipped) {
    utility::delaythread(1.5, &zm_quest::function_d5ef98341fd6a057, [#"hash_68d1c13883afa163", #"hash_68d1c23883afa316"]);
  }
}

function function_5adfbe5f90e2db7d(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped) {}
}

function function_fea674b5c914274e(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped) {}
}

function function_c6ed94c8789e7a2f(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped || function_e47978231f7567bf()) {
    return;
  }

  level thread function_eaa9d53e20c74cdf();
  level utility::flag_wait("piano_teacher_teleport_to_past");
}

function function_eaa9d53e20c74cdf() {
  level endon(#"game_ended");
  level endon(#"piano_teacher_teleport_to_past");
  var_49cd10719e1d4f50 = utility::getStruct("piano_teacher", "targetname");

  while(true) {
    wait 1;
    var_f5a228ba6b1cbdbb = namespace_45988aed0166403c::function_c81048da0a68bc6e();

    if(isDefined(var_49cd10719e1d4f50.teacher_zombie)) {
      var_49cd10719e1d4f50.var_ed06a437a3433802 = undefined;
      continue;
    }

    if(var_f5a228ba6b1cbdbb.name == "past") {
      var_49cd10719e1d4f50.var_ed06a437a3433802 = undefined;
      continue;
    }

    if(zm_round_spawning::function_2aca523b730669ad(zm_round_logic::function_c00961f92fc28240())) {
      var_49cd10719e1d4f50.var_ed06a437a3433802 = undefined;
      continue;
    }

    var_c1907c050ca26d59 = zm_quest::function_33e20bfbb976c774(["zone_backyard1_a_f", "zone_backyard1_b_f"]);

    if(var_c1907c050ca26d59) {
      if(!isDefined(var_49cd10719e1d4f50.var_ed06a437a3433802)) {
        var_49cd10719e1d4f50.var_ed06a437a3433802 = gettime();
      }

      if(gettime() - var_49cd10719e1d4f50.var_ed06a437a3433802 < utility::function_4b74c15943231980(60)) {
        continue;
      }
    } else {
      var_49cd10719e1d4f50.var_ed06a437a3433802 = undefined;
      continue;
    }

    iprintlnbold("<dev string:x14b>");

    var_49cd10719e1d4f50.teacher_zombie = zm_quest::function_75b5ce2a6ca0c943("sat_spawner_zombie_base_zm_mantis_piano_teacher", var_49cd10719e1d4f50.origin, 1, 0, undefined, 1, undefined, 1)[0];

    if(!isDefined(var_49cd10719e1d4f50.teacher_zombie)) {
      continue;
    }

    level.piano_teacher = var_49cd10719e1d4f50.teacher_zombie;
    function_4ef47d3c5c627fb6();
    var_49cd10719e1d4f50.teacher_zombie utility::callsharedfunc(#"w_mod", #"hash_7e27e1ea99105179", "teacher_zombie");
    var_49cd10719e1d4f50.teacher_zombie.var_825b17c932865df = 1;
    var_49cd10719e1d4f50.teacher_zombie.b_ignore_cleanup = 1;
    var_49cd10719e1d4f50.teacher_zombie.var_772c1d46c61305f8 = 1;
    var_49cd10719e1d4f50.teacher_zombie.var_a13bed1ac47e1b2c = 1;
    var_49cd10719e1d4f50.teacher_zombie.no_powerups = 1;
    var_49cd10719e1d4f50.teacher_zombie.var_15598d8e493afe88 = 1;
    var_49cd10719e1d4f50.teacher_zombie.ignore_enemy_count = 1;
    var_49cd10719e1d4f50.teacher_zombie.var_7ee152b43c7188e1 = 1;
    var_49cd10719e1d4f50.teacher_zombie.var_f4fe407b99f5aa39 = 1;
    var_49cd10719e1d4f50.teacher_zombie zombie_utils::function_a8ce00e0448cb6f0("wander", "zm_quest", 20);
    var_49cd10719e1d4f50.teacher_zombie thread function_41c3cbfc31ff8cdd(var_49cd10719e1d4f50);
    var_49cd10719e1d4f50.teacher_zombie utility::delaythread(180, &function_9f6af3f1fb32d9b);
    var_49cd10719e1d4f50.teacher_zombie callback::add("on_turned", &function_f10f36181253d02c);
    var_49cd10719e1d4f50.teacher_zombie callback::add("on_zombie_ai_damaged", &function_3a894a4bcf8b9989);
    var_49cd10719e1d4f50 thread function_4d511020fc12109e();
    var_49cd10719e1d4f50 function_c1e4a3383e70e556();
    var_49cd10719e1d4f50.var_ed06a437a3433802 = undefined;
    level waittill(#"on_round_start");
  }
}

function function_3a894a4bcf8b9989(params) {
  if(!isPlayer(params.eattacker)) {
    return;
  }

  if(params.eattacker ammo_mod::get_ammo_mod_name(params.sweapon) != "brainrot") {
    return;
  }

  brainrot::function_a8dd3ca93248e895(params.eattacker, undefined, 1);
  val::set(#"hash_c6bf777fefc9e7ec", "damage", 0);
}

function function_4d511020fc12109e() {
  level endon(#"game_ended");
  self.teacher_zombie endon(#"death");
  future_piano_pos = utility::getStruct("future_piano_pos_teacher", "targetname");

  while(true) {
    if(isDefined(self.teacher_zombie) && distancesquared(self.teacher_zombie.origin, future_piano_pos.origin) < squared(50)) {
      level waittill(#"pre_timetravel_done", var_e1602be2522e3e23);

      if(isDefined(self.teacher_zombie)) {
        self.teacher_zombie thread namespace_45988aed0166403c::function_b981ae62bbb5502f(var_e1602be2522e3e23.name);
        level utility::flag_set("piano_teacher_teleport_to_past");
        break;
      }
    }

    wait 0.1;
  }
}

function function_c1e4a3383e70e556() {
  level endon(#"game_ended");
  self.teacher_zombie waittill(#"death");
  self.teacher_zombie = undefined;
  function_4ef47d3c5c627fb6();
}

function function_f10f36181253d02c(params) {
  self notify(#"hash_52d43d32739fc81a");
  self.var_923fd785fff9159b = 1;
  self.var_7ee152b43c7188e1 = 1;

  if(isDefined(self._blackboard)) {
    self._blackboard.var_ea5eb773cb969ee1 = 0;
    self._blackboard.var_1b77d9c7d397d112 = undefined;
  }

  foreach(effects in self.status_effects) {
    foreach(effect in effects) {
      effect.end_time = gettime();
    }
  }

  self.var_772c1d46c61305f8 = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self.no_powerups = 1;
  self.var_15598d8e493afe88 = 1;
  self.var_825b17c932865df = 1;
  self function_54d3d4ceb3d0bc90();
  val::set(#"hash_c6bf777fefc9e7ec", "show_healthbar", 0);
  val::set(#"hash_c6bf777fefc9e7ec", "ignoreall", 1);
  val::set(#"hash_c6bf777fefc9e7ec", "ignore_ai_collision", 1);
  val::set(#"hash_c6bf777fefc9e7ec", "disallow_knockdown", 1);
  val::set(#"hash_c6bf777fefc9e7ec", "disallow_stun", 1);
  val::set(#"hash_c6bf777fefc9e7ec", "disallow_slow", 1);
  val::set(#"hash_c6bf777fefc9e7ec", "damage", 0);
  val::set(#"hash_c6bf777fefc9e7ec", "death", 0);
  val::set(#"hash_c6bf777fefc9e7ec", "collide_with_ai_allies", 0);
  val::set(#"hash_c6bf777fefc9e7ec", "script_pushable_by_ai", 0);
  val::set(#"hash_c6bf777fefc9e7ec", "script_pushable", 0);
  val::set(#"hash_c6bf777fefc9e7ec", "ignore_cleanup", 1);
  self function_7f8988ce63c1623d(0);

  if(isDefined(self.active_attractors)) {
    foreach(attractor in self.active_attractors) {
      zombie_attractor_manager::function_dcfb4c31f1d97cd2(attractor);
    }
  }

  wait 1;
  var_860924f6d3647d52 = utility::getStruct("future_piano_pos_teacher", "targetname");

  if(isDefined(var_860924f6d3647d52)) {
    var_860924f6d3647d52.team = level.players[0].team == "allies" ? "axis" : "allies";
    zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_860924f6d3647d52, 3, undefined, undefined, undefined, undefined, undefined, var_860924f6d3647d52.team);
  }

  thread function_978fb0445f7db3d(var_860924f6d3647d52);
}

function function_978fb0445f7db3d(var_860924f6d3647d52) {
  level endon(#"game_ended");
  level endon(#"piano_teacher_teleport_to_past");
  self endon(#"death");
  function_c4348e073a6dd322();
  var_216d73198c8bb722 = undefined;

  while(true) {
    if(distancesquared(self.origin, var_860924f6d3647d52.origin) < squared(50)) {
      if(!isDefined(var_216d73198c8bb722)) {
        function_4ef47d3c5c627fb6();
      }

      if(!isDefined(var_216d73198c8bb722)) {
        var_216d73198c8bb722 = gettime();
      }

      if(gettime() - var_216d73198c8bb722 > 30000) {
        childthread function_9f6af3f1fb32d9b();
        break;
      }
    }

    wait 0.1;
  }
}

function function_9f6af3f1fb32d9b() {
  level endon(#"game_ended");

  if(isDefined(self)) {
    self notify(#"stop_delay_thread");
    utility::function_7c10ea82c1e305b8("base", "base_off");
    utility::function_7c10ea82c1e305b8("simple_dissolve", "fade_out");
    playFX(level._effect["piano_teacher_despawn"], self gettagorigin("j_spine4"));
    wait 0.6;

    if(!isDefined(self)) {
      return;
    }

    self.nocorpse = 1;
    val::reset_all(#"hash_c6bf777fefc9e7ec");
    self kill();
  }
}

function function_41c3cbfc31ff8cdd(parent_struct) {
  self endon(#"death");
  self endon(#"hash_52d43d32739fc81a");
  var_3e766b44deee9016 = utility::getStructArray(parent_struct.target, "targetname");

  if(!isDefined(var_a9c19a4a835004f)) {
    var_a9c19a4a835004f = utility::array_random(var_3e766b44deee9016);
  }

  next_target = undefined;
  zm_quest::force_zombie_goal(var_a9c19a4a835004f);

  while(true) {
    next_target = utility::array_random(var_3e766b44deee9016);

    if(next_target != var_a9c19a4a835004f) {
      var_a9c19a4a835004f = next_target;
      zm_quest::force_zombie_goal(var_a9c19a4a835004f);
    }

    wait 0.1;
  }
}

function function_7f7c830f2769fc04(b_skipped, var_9aa8051c29247bff) {
  var_9aa8051c29247bff = function_e47978231f7567bf();

  if(b_skipped || var_9aa8051c29247bff) {
    level utility::flag_set("piano_teacher_teleport_to_past");
  }

  function_c54964758ba89b36();
  level utility::flag_set("piano_opened");
}

function function_f6ae1443906b989c(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped || function_e47978231f7567bf()) {
    return;
  }

  var_49cd10719e1d4f50 = utility::getStruct("piano_teacher", "targetname");
  var_53d0241d7a62a442 = utility::getStruct("zombie_open_piano");

  if(isDefined(var_49cd10719e1d4f50.teacher_zombie)) {
    var_49cd10719e1d4f50.teacher_zombie waittill(#"timetravel_entity_done");
    var_53d0241d7a62a442 scene::add_scene_func(var_53d0241d7a62a442, &function_8480d33544a5cf8d, "shot_010");
    var_53d0241d7a62a442 scene::play(var_49cd10719e1d4f50.teacher_zombie);
    var_53d0241d7a62a442 thread function_9c1a4956d22f2915();
    var_49cd10719e1d4f50.teacher_zombie thread function_9f6af3f1fb32d9b();
    level utility::flag_set("teacher_done");
  }
}

function function_9c1a4956d22f2915() {
  level endon(#"game_ended");
  wait 1;
  closest_player = utility::get_closest_player();
  level utility::delaythread(0.5, &battlechatter_mp::trysaylocalsound, closest_player, #"hash_5212ed7ec42f115a");
}

function function_8480d33544a5cf8d() {
  level endon(#"game_ended");
  level waittill(#"zombie_open_piano");
  var_19bb49d5ec2dd7c6 = utility::getStruct("past_piano_pos", "targetname");
  var_19bb49d5ec2dd7c6.sbl utility::function_7c10ea82c1e305b8("anim", "open");
  var_58a9644648fb9005 = utility::getStruct("future_piano_pos", "targetname");
  var_58a9644648fb9005.sbl utility::function_7c10ea82c1e305b8("anim", "open");
  wait 1;
  var_19bb49d5ec2dd7c6.sbl utility::function_7c10ea82c1e305b8("fx", "on");
  activateworldevent("we_lgt_piano");
}

function function_e31c6644bb642fec(instance, player) {
  if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_mantis/future_piano_btn", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_8a015819338bc408(player) {
  level utility::flag_set("returned_missing_piano_keys");
}

function function_75a72dc86a89e67d(b_skipped, var_9aa8051c29247bff) {
  var_9aa8051c29247bff = function_e47978231f7567bf();

  if(b_skipped || var_9aa8051c29247bff) {
    level utility::flag_set("teacher_done");
    var_19bb49d5ec2dd7c6 = utility::getStruct("past_piano_pos", "targetname");
    var_19bb49d5ec2dd7c6.sbl utility::function_7c10ea82c1e305b8("anim", "open");
    var_58a9644648fb9005 = utility::getStruct("future_piano_pos", "targetname");
    var_58a9644648fb9005.sbl utility::function_7c10ea82c1e305b8("anim", "open");
    wait 1;
    var_19bb49d5ec2dd7c6.sbl utility::function_7c10ea82c1e305b8("fx", "on");
    activateworldevent("we_lgt_piano");
  }

  function_c54964758ba89b36();
}

function function_780afea30b556346(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped || function_e47978231f7567bf()) {
    return;
  }

  level thread function_a105f6c337f9450();

  if(zm_quest::function_73720cdf21c3cfd7(#"mantis_mq", #"music_notes_puzzle_completed")) {
    level utility::flag_set("music_notes_puzzle_completed");
  }

  function_4ef47d3c5c627fb6();
  level utility::flag_wait("music_notes_puzzle_completed");
  zm_quest::function_4eefe6de31f5ddab(#"mantis_mq", #"music_notes_puzzle_completed", 1);

  foreach(var_d0cbe111f90228a4 in level.var_45b8a25dc0fa23a6.var_98ed75c61e984a2f) {
    var_d0cbe111f90228a4.interaction zm_quest::function_9170db4686f796e2();
    var_d0cbe111f90228a4.sbl freescriptable();
  }

  var_9902bc90a6febf32 = utility::getStruct("past_piano_pos");

  if(isDefined(var_9902bc90a6febf32.sbl)) {
    var_9902bc90a6febf32.sbl utility::function_7c10ea82c1e305b8("key_ambient", "dim");
  }

  var_e2126df2acc3c353 = utility::getStruct("music_low_note", "targetname");
  function_5cb04c35b2faa393("music_low_note", var_e2126df2acc3c353);
  var_304daba24914ef24 = utility::getStructArray("music_note_signs");

  foreach(var_d0cbe111f90228a4 in var_304daba24914ef24) {
    if(!isDefined(var_d0cbe111f90228a4.var_e4bb29bf15ad4c3)) {
      var_d0cbe111f90228a4.var_e4bb29bf15ad4c3 = spawnscriptable(%"sat_zm_sat_scriptable_music_note", var_d0cbe111f90228a4.origin, var_d0cbe111f90228a4.angles);
      var_d0cbe111f90228a4.var_e4bb29bf15ad4c3 setscriptablepartstate("base", string(var_d0cbe111f90228a4.script_noteworthy));
      activateworldevent("we_lgt_music_note" + string(var_d0cbe111f90228a4.script_noteworthy));
    }
  }

  level thread function_8be474f24a4a1bf1([8, 6, 7, 5, 6, 5, 3, 5]);
  var_9902bc90a6febf32.interaction = zm_quest::function_91f9590e98d57ff6(var_9902bc90a6febf32.origin, &function_25aa2b39a5a33950, &function_34d7879b4db0338c, "small_unusablewhenobstructed");
  level waittill(#"hash_819126740120ca8b");
  playsoundatpos(var_9902bc90a6febf32.origin, #"hash_dc22852594e2f1e0");
  var_9902bc90a6febf32.interaction zm_quest::function_9170db4686f796e2();

  if(isDefined(var_9902bc90a6febf32.sbl)) {
    var_9902bc90a6febf32.sbl utility::function_7c10ea82c1e305b8("key_ambient", "glow");
  }
}

function function_8be474f24a4a1bf1(var_fc3c9d553af65177) {
  level endon(#"game_ended");

  if(!isDefined(level.var_aaa29ee5b0d966bb)) {
    level.var_aaa29ee5b0d966bb = spawnStruct();
  }

  level.var_aaa29ee5b0d966bb.var_fc3c9d553af65177 = var_fc3c9d553af65177;
}

function function_25aa2b39a5a33950(player) {
  if(!zm_quest::function_f98968f17772726c(1)) {
    return;
  }

  if(utility::flag("gonna_timetravel_after_special_round")) {
    return;
  }

  if(self.var_92f889baf2287d16) {
    return;
  }

  if(utility::flag_exist("mq_piano_is_busy") && utility::flag("mq_piano_is_busy")) {
    return;
  }

  thread function_22da22005e2b11af(player);
}

function function_34d7879b4db0338c(instance, player) {
  if(!zm_quest::function_f98968f17772726c(1) || !zm_quest::function_b0a5181ebe7bb905() || player.interactions_disabled || instance.var_92f889baf2287d16) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"zm_sat_mantis/maintis_minigame_btn", #type: "HINT_BUTTON"};
}

function function_22da22005e2b11af(player) {
  level endon(#"game_ended");

  if(!isDefined(level.var_aaa29ee5b0d966bb)) {
    level.var_aaa29ee5b0d966bb = spawnStruct();
  }

  level.var_aaa29ee5b0d966bb.var_5e78435f8f0387fe = [];
  player.var_3a82de286e645d6e = 1;
  utility::flag_set("mq_piano_is_busy");
  player setsoundsubmix("sat_zm_mantis_play_piano");
  player thread function_cbdccce38bb68171();
  player thread function_241a5e17a7cda0e6();
  player thread function_63a57cf9f1f37cb7(self);
  player thread function_c18887309a21328e();
  level waittill(#"hash_8892174d5dd2be7f", var_6b7ddb30cb82d43, var_9f36c32043f72735);
  utility::flag_clear("mq_piano_is_busy");

  if(player) {
    player.var_3a82de286e645d6e = undefined;
    player thread function_7a242d6c4c3e8663(var_6b7ddb30cb82d43);
  }

  if(var_6b7ddb30cb82d43) {
    return;
  }

  level thread function_ab56db1a923c5801(var_9f36c32043f72735);
}

function function_ab56db1a923c5801(var_9f36c32043f72735) {
  level endon(#"game_ended");
  level endon(#"hash_819126740120ca8b");
  var_19bb49d5ec2dd7c6 = utility::getStruct("past_piano_pos", "targetname");

  if(!var_9f36c32043f72735) {
    var_19bb49d5ec2dd7c6.sbl utility::function_7c10ea82c1e305b8("fx", "off");
    var_19bb49d5ec2dd7c6.sbl utility::function_7c10ea82c1e305b8("key_ambient", "off");
    var_19bb49d5ec2dd7c6.interaction.var_92f889baf2287d16 = 1;
    utility::flag_set("piano_cooldown");
    function_4ef47d3c5c627fb6();
    wait 60;
    utility::flag_clear("piano_cooldown");
    var_19bb49d5ec2dd7c6.interaction.var_92f889baf2287d16 = 0;
  }

  var_19bb49d5ec2dd7c6.sbl utility::function_7c10ea82c1e305b8("fx", "on");
  var_19bb49d5ec2dd7c6.sbl utility::function_7c10ea82c1e305b8("key_ambient", "dim");
  function_4ef47d3c5c627fb6();
}

function function_241a5e17a7cda0e6() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  level endon(#"hash_8892174d5dd2be7f");
  wait 60;

  if(isDefined(self)) {
    thread function_7a242d6c4c3e8663();
    level notify(#"hash_8892174d5dd2be7f", 0, 1);
  }
}

function function_63a57cf9f1f37cb7(piano) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  level endon(#"hash_8892174d5dd2be7f");
  level endon(#"hash_9e8d9fc2115cc662");

  while(self && distance2dsquared(self.origin, piano.origin) < squared(150)) {
    wait 1;
  }

  if(self) {
    thread function_7a242d6c4c3e8663();
  }
}

function function_c18887309a21328e() {
  level endon(#"game_ended");
  level endon(#"hash_8892174d5dd2be7f");
  level endon(#"hash_9e8d9fc2115cc662");
  self waittill(#"death_or_disconnect");

  if(self) {
    thread function_7a242d6c4c3e8663();
    return;
  }

  level notify(#"hash_8892174d5dd2be7f", 0, 1);
  var_9902bc90a6febf32 = utility::getStruct("past_piano_pos");
  var_9902bc90a6febf32.interaction.var_92f889baf2287d16 = 0;
}

function function_3b1e8c1e2af73127(var_f1fbc291f2430b1e, id) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"mantis_set_player_ignoreme");

  if(var_f1fbc291f2430b1e) {
    val::set(id, "ignoreme", var_f1fbc291f2430b1e);
    thread utility::delaythreadendon(getdvarfloat(@ "hash_8c2b55836076c17", 300), "mantis_set_player_ignoreme", &function_3b1e8c1e2af73127, 0, id);
    self notify(#"mantis_set_player_ignoreme");
    return;
  }

  wait 2;
  val::reset(id, "ignoreme");
}

function function_a105f6c337f9450() {
  level.var_45b8a25dc0fa23a6 = utility::getStruct("music_notes", "targetname");
  var_49f6f935ef589df7 = utility::getStructArray(level.var_45b8a25dc0fa23a6.target, "targetname");
  var_49f6f935ef589df7 = arrayrandomize(var_49f6f935ef589df7);
  var_304daba24914ef24 = utility::getStructArray("music_note_signs");

  foreach(index, var_d0cbe111f90228a4 in var_49f6f935ef589df7) {
    var_d0cbe111f90228a4.sbl = spawnscriptable(var_d0cbe111f90228a4.script_noteworthy, var_d0cbe111f90228a4.origin, var_d0cbe111f90228a4.angles);
    var_d0cbe111f90228a4.index = index + 1;
    var_d0cbe111f90228a4.var_8fa2da1f88557039 = function_d629465dc8648c8c(var_d0cbe111f90228a4.index, var_304daba24914ef24);
    var_d0cbe111f90228a4.sbl setscriptablepartstate("base", string(var_d0cbe111f90228a4.index));
    var_22a7c32054bf4f4f = utility::getStruct(var_d0cbe111f90228a4.target, "targetname");
    var_d0cbe111f90228a4.interaction = zm_quest::function_91f9590e98d57ff6(var_22a7c32054bf4f4f.origin, &function_1dbe77dd37b90267, &function_8e95284d39a3424b, "small_unusablewhenobstructed");
    var_d0cbe111f90228a4.interaction.var_d0cbe111f90228a4 = var_d0cbe111f90228a4;
    var_d0cbe111f90228a4.interaction.var_f1fbc291f2430b1e = 1;

    if(!isDefined(level.var_45b8a25dc0fa23a6.var_98ed75c61e984a2f)) {
      level.var_45b8a25dc0fa23a6.var_98ed75c61e984a2f = [];
    }

    level.var_45b8a25dc0fa23a6.var_98ed75c61e984a2f[level.var_45b8a25dc0fa23a6.var_98ed75c61e984a2f.size] = var_d0cbe111f90228a4;

    print3d(var_d0cbe111f90228a4.origin, string(var_d0cbe111f90228a4.index), (0, 1, 0), 1, 1, 5000);
  }
}

function function_d629465dc8648c8c(n_index, var_304daba24914ef24) {
  level endon(#"game_ended");

  foreach(var_d0cbe111f90228a4 in var_304daba24914ef24) {
    if(var_d0cbe111f90228a4.script_noteworthy == string(n_index)) {
      return var_d0cbe111f90228a4;
    }
  }
}

function function_8e95284d39a3424b(instance, player) {
  if(!zm_quest::function_f98968f17772726c(1) || !zm_quest::function_b0a5181ebe7bb905() || player.interactions_disabled || instance.var_f1fbc291f2430b1e == 0) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"zm_sat_mantis/activate", #type: "HINT_BUTTON"};
}

function function_1dbe77dd37b90267(player) {
  if(!zm_quest::function_f98968f17772726c(1)) {
    return;
  }

  if(!self.var_f1fbc291f2430b1e) {
    return;
  }

  self.var_f1fbc291f2430b1e = 0;
  level thread function_8e26b2a0bf802991(self.var_d0cbe111f90228a4, player);
}

function function_8e26b2a0bf802991(var_d0cbe111f90228a4, player) {
  level endon(#"game_ended");

  if(!isDefined(level.var_45b8a25dc0fa23a6.var_5856c7aa0b38499)) {
    level.var_45b8a25dc0fa23a6.var_5856c7aa0b38499 = [];
  }

  level.var_45b8a25dc0fa23a6.var_5856c7aa0b38499 = arraycombineunique(level.var_45b8a25dc0fa23a6.var_5856c7aa0b38499, [var_d0cbe111f90228a4]);

  if(var_d0cbe111f90228a4 == level.var_45b8a25dc0fa23a6.var_98ed75c61e984a2f[level.var_45b8a25dc0fa23a6.var_5856c7aa0b38499.size - 1]) {
    var_d0cbe111f90228a4.sbl setscriptablepartstate("base", "off");
    playsoundatpos(var_d0cbe111f90228a4.origin, "evt_mq_piano_note_collect_" + var_d0cbe111f90228a4.index);
    playFX(level._effect["music_note_interact_vfx"], var_d0cbe111f90228a4.origin);

    if(level.var_45b8a25dc0fa23a6.var_5856c7aa0b38499.size == level.var_45b8a25dc0fa23a6.var_98ed75c61e984a2f.size) {
      level utility::flag_set("music_notes_puzzle_completed");
      level utility::delaythread(0.5, &battlechatter_mp::trysaylocalsound, player, #"bc_flavor_player_positive");
    }

    if(isDefined(var_d0cbe111f90228a4.var_8fa2da1f88557039)) {
      var_d0cbe111f90228a4.var_e4bb29bf15ad4c3 = spawnscriptable(%"sat_zm_sat_scriptable_music_note", var_d0cbe111f90228a4.var_8fa2da1f88557039.origin, var_d0cbe111f90228a4.var_8fa2da1f88557039.angles);
      var_d0cbe111f90228a4.var_e4bb29bf15ad4c3 setscriptablepartstate("base", string(var_d0cbe111f90228a4.var_8fa2da1f88557039.script_noteworthy));
      activateworldevent("we_lgt_music_note" + string(var_d0cbe111f90228a4.var_8fa2da1f88557039.script_noteworthy));
    }
  } else {
    playsoundatpos(var_d0cbe111f90228a4.origin, #"hash_c27b48417950257e");

    if(!player utility::ent_flag("played_wrong_music_note")) {
      player utility::ent_flag_set("played_wrong_music_note");
      level utility::delaythread(0.5, &battlechatter_mp::trysaylocalsound, player, #"bc_flavor_player_negative");
    }

    function_783d642c40c66c80();
  }

  function_4ef47d3c5c627fb6();
}

function function_783d642c40c66c80() {
  level endon(#"game_ended");

  foreach(var_d0cbe111f90228a4 in level.var_45b8a25dc0fa23a6.var_98ed75c61e984a2f) {
    var_d0cbe111f90228a4.sbl setscriptablepartstate("base", "off");
    playFX(level._effect["music_note_interact_vfx"], var_d0cbe111f90228a4.origin);

    if(isDefined(var_d0cbe111f90228a4.interaction)) {
      var_d0cbe111f90228a4.interaction.var_f1fbc291f2430b1e = 0;
    }

    if(isDefined(var_d0cbe111f90228a4.var_e4bb29bf15ad4c3)) {
      var_d0cbe111f90228a4.var_e4bb29bf15ad4c3 freescriptable();
      var_d0cbe111f90228a4.var_e4bb29bf15ad4c3 = undefined;
      deactivateworldevent("we_lgt_music_note" + string(var_d0cbe111f90228a4.var_8fa2da1f88557039.script_noteworthy));
    }
  }

  level.var_45b8a25dc0fa23a6.var_5856c7aa0b38499 = [];
  level utility::flag_set("notes_cooldown");
  function_4ef47d3c5c627fb6();
  wait 60;
  level utility::flag_clear("notes_cooldown");

  foreach(var_d0cbe111f90228a4 in level.var_45b8a25dc0fa23a6.var_98ed75c61e984a2f) {
    var_d0cbe111f90228a4.sbl setscriptablepartstate("base", string(var_d0cbe111f90228a4.index));

    if(isDefined(var_d0cbe111f90228a4.interaction)) {
      var_d0cbe111f90228a4.interaction.var_f1fbc291f2430b1e = 1;
    }
  }
}

function function_319f7a8ef8323981(b_skipped, var_9aa8051c29247bff) {
  var_9aa8051c29247bff = function_e47978231f7567bf();

  if(b_skipped || var_9aa8051c29247bff) {
    var_9902bc90a6febf32 = utility::getStruct("past_piano_pos");

    if(isDefined(var_9902bc90a6febf32.sbl)) {
      var_9902bc90a6febf32.sbl utility::function_7c10ea82c1e305b8("key_ambient", "glow");
    }

    var_e2126df2acc3c353 = utility::getStruct("music_low_note", "targetname");
    function_5cb04c35b2faa393("music_low_note", var_e2126df2acc3c353);
    var_304daba24914ef24 = utility::getStructArray("music_note_signs");

    foreach(var_d0cbe111f90228a4 in var_304daba24914ef24) {
      var_d0cbe111f90228a4.var_e4bb29bf15ad4c3 = spawnscriptable(%"sat_zm_sat_scriptable_music_note", var_d0cbe111f90228a4.origin, var_d0cbe111f90228a4.angles);
      var_d0cbe111f90228a4.var_e4bb29bf15ad4c3 setscriptablepartstate("base", string(var_d0cbe111f90228a4.script_noteworthy));
      activateworldevent("we_lgt_music_note" + string(var_d0cbe111f90228a4.script_noteworthy));
    }
  }

  function_c54964758ba89b36();
  var_58a9644648fb9005 = utility::getStruct("future_piano_pos", "targetname");

  if(isDefined(var_58a9644648fb9005.sbl)) {
    var_58a9644648fb9005.sbl utility::function_7c10ea82c1e305b8("key_ambient", "glow");
    var_58a9644648fb9005.sbl utility::function_7c10ea82c1e305b8("fx", "on");
  }

  level utility::flag_set("music_notes_puzzle_completed");
}

function function_a68464437eaa8a15(b_skipped, var_9aa8051c29247bff) {
  level utility::flag_set("start_lost_soul_collection");

  if(b_skipped || function_e47978231f7567bf()) {
    return;
  }

  function_4ef47d3c5c627fb6();
  var_2cfa0923a420e109 = utility::getStruct("zombiejacks_x_pos_future", "targetname");
  var_2cfa0923a420e109.mdl = spawnscriptable("sat_zm_sat_scriptable_chalk_drawing", var_2cfa0923a420e109.origin, var_2cfa0923a420e109.angles);
  var_2cfa0923a420e109.mdl utility::function_7c10ea82c1e305b8("base", var_2cfa0923a420e109.script_noteworthy);
  var_2cfa0923a420e109.mdl utility::function_7c10ea82c1e305b8("fade", "fade_in");
  var_2cfa0923a420e109 function_ccff9a47c3e958fd();
  var_2cfa0923a420e109.mdl thread utility::delaycall(6, &freescriptable);
}

function function_edd5e6fdfc302c14(b_skipped, var_9aa8051c29247bff) {
  var_9aa8051c29247bff = function_e47978231f7567bf();

  if(b_skipped || var_9aa8051c29247bff) {
    level utility::flag_set("has_hit_all_lost_soul_balls");
    level utility::flag_set("all_lost_soul_balls_arrived");
  }

  function_c54964758ba89b36();
}

function function_5372649c775d1d0c(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped || function_e47978231f7567bf()) {
    return;
  }

  var_4a47a6b485d3d87e = utility::getStruct("zombiejacks_center", "targetname");
  var_4a47a6b485d3d87e function_3ac40564c8d4a11b("zombiejacks", 1);
}

function function_c442449c28833212(var_3cfaf2c1ea620bf7, var_9a33e33d8e25ce67, var_206dde349aa84405) {
  level endon(#"game_ended");
  a_spawn_pos = utility::getStructArray(self.target, "targetname");
  current_pos = utility::array_random(a_spawn_pos);
  var_a1ccb0441a5c473 = subclass_to_aitype_map::function_427ae77ce1056e01("zombie_base", ["stam_zm_sat_mantis_fem_husk"]);
  self.var_200259e29e6b64c3 = [];

  if(!isDefined(var_3cfaf2c1ea620bf7)) {
    var_3cfaf2c1ea620bf7 = 10;
  }

  if(!isDefined(var_9a33e33d8e25ce67)) {
    var_9a33e33d8e25ce67 = 10;
  }

  if(!isDefined(var_206dde349aa84405)) {
    var_206dde349aa84405 = 15;
  }

  while(true) {
    var_f5a228ba6b1cbdbb = namespace_45988aed0166403c::function_c81048da0a68bc6e();

    if(var_f5a228ba6b1cbdbb.name == "past") {
      wait 1;
      continue;
    }

    self.var_200259e29e6b64c3 = function_5713d46873b29625(self.var_200259e29e6b64c3);
    self.var_200259e29e6b64c3 = function_46f9072493651dc9(self.var_200259e29e6b64c3);

    if(self.var_200259e29e6b64c3.size >= var_3cfaf2c1ea620bf7) {
      wait 1;
      continue;
    }

    var_f370b69d0d8846ba = utility::array_random(a_spawn_pos);

    if(current_pos != var_f370b69d0d8846ba) {
      zombie = zm_quest::function_75b5ce2a6ca0c943(var_a1ccb0441a5c473 ?? "zombie_base", var_f370b69d0d8846ba, 1, 0, undefined, 1, 99, 1)[0];

      if(isalive(zombie)) {
        zombie utility::function_7c10ea82c1e305b8("base", "base_off");
        zombie utility::function_7c10ea82c1e305b8("simple_dissolve", "hide_immediately");
        zombie utility::function_7c10ea82c1e305b8("simple_dissolve", "fade_in_long");
        zombie zombie_utils::function_a8ce00e0448cb6f0("wander", "zm_quest", 20);
        zombie utility::callsharedfunc(#"w_mod", #"hash_7e27e1ea99105179", "teacher_zombie");
        zombie val::set(#"hash_875f73d5e0e89362", "show_healthbar", 0);
        zombie val::set(#"hash_875f73d5e0e89362", "allow_brot", 0);
        zombie val::set(#"hash_875f73d5e0e89362", "ignoreme", 1);
        zombie.var_77e3d8b60993d1fa = 1;
        zombie function_66dc8b6ae969f66d(1);
        zombie.var_772c1d46c61305f8 = 1;
        zombie.var_a13bed1ac47e1b2c = 1;
        zombie.no_powerups = 1;
        zombie.var_15598d8e493afe88 = 1;
        zombie.var_825b17c932865df = 1;
        zombie callback::add("on_zombie_ai_damaged", &function_1ea5dba8632303df);
        zombie.nocorpse = 1;
        zombie.parent_struct = self;
        zombie utility::delaythread(30, &function_e163ef6a6430a80e, self);

        if(utility::flag("start_lost_soul_collection") && !level utility::flag("has_hit_all_lost_soul_balls")) {
          zombie thread function_dddb1b3a435e8c6a();
        } else {
          zombie thread function_41c3cbfc31ff8cdd(self);
        }

        current_pos = var_f370b69d0d8846ba;
        self.var_200259e29e6b64c3[self.var_200259e29e6b64c3.size] = zombie;
      }
    }

    wait randomintrange(var_9a33e33d8e25ce67, var_206dde349aa84405);
  }
}

function function_e163ef6a6430a80e(parent_struct) {
  level endon(#"game_ended");

  if(isDefined(parent_struct)) {
    parent_struct.var_200259e29e6b64c3 = function_5713d46873b29625(parent_struct.var_200259e29e6b64c3);
    parent_struct.var_200259e29e6b64c3 = function_46f9072493651dc9(parent_struct.var_200259e29e6b64c3);
    parent_struct.var_200259e29e6b64c3 = arrayremove(parent_struct.var_200259e29e6b64c3, self);
  }

  val::set(#"hash_875f73d5e0e89362", "damage", 0);
  utility::function_7c10ea82c1e305b8("base", "base_off");

  if(self.var_9acd9f766ba0edef) {
    utility::function_7c10ea82c1e305b8("simple_dissolve", "fade_out");
    playFX(level._effect["piano_teacher_despawn"], self gettagorigin("j_spine4"));
  } else {
    utility::function_7c10ea82c1e305b8("simple_dissolve", "fade_out_long");
  }

  if(self.var_9acd9f766ba0edef) {
    wait 0.6;
  } else {
    wait 2;
  }

  if(!isDefined(self)) {
    return;
  }

  val::nuke("damageshield");
  self.nocorpse = 1;
  self kill();
}

function function_1ea5dba8632303df(params) {
  if(!isPlayer(params.eattacker)) {
    function_e163ef6a6430a80e(self.parent_struct);
    return;
  }

  thread function_105bdb2377d901d7(params.eattacker);
}

function private function_dddb1b3a435e8c6a() {
  self motionwarpcancel();

  if(!isDefined(self.var_c408dfd1a3565dc0)) {
    var_c408dfd1a3565dc0 = utility::spawn_model("tag_origin", self.origin);
    var_c408dfd1a3565dc0.var_39dd77bc44c2d94f = self;
    self.var_c408dfd1a3565dc0 = var_c408dfd1a3565dc0;
  }

  if(!self islinked()) {
    self.var_c408dfd1a3565dc0.origin = self.origin;
    self.var_c408dfd1a3565dc0.angles = self.angles;
    self linkTo(self.var_c408dfd1a3565dc0);
  }

  thread function_67e100ddf3b88f28();
}

function function_67e100ddf3b88f28() {
  level endon(#"game_ended");
  self endon(#"death");
  var_4dd9c210b998e030 = "floatinplace_base_1";
  var_f32b2e445d0d23b6 = randomint(2);

  switch (var_f32b2e445d0d23b6) {
    case 0:
      var_4dd9c210b998e030 = "floatinplace_base_1";
      break;
    case 1:
      var_4dd9c210b998e030 = "floatinplace_base_2";
      break;
  }

  self function_695b8e1b655c2796("floatinplacetype", var_4dd9c210b998e030);

  if(self asmhasstate(self.asmname, "float_in_place_in")) {
    asm::function_7256f5ba459c840b("float_in_place_in");
  }

  z_offset = randomintrange(100, 150);
  self.var_c408dfd1a3565dc0 moveTo(self.origin + (0, 0, z_offset), 10, 5, 5);
  self.var_c408dfd1a3565dc0 waittill(#"movedone");
  var_b340b39b0fe27354 = randomintrange(3, 5);
  level utility::flag_wait_or_timeout("has_hit_all_lost_soul_balls", var_b340b39b0fe27354);

  if(!isDefined(self.var_c408dfd1a3565dc0)) {
    return;
  }

  self.var_c408dfd1a3565dc0 moveTo(self.origin - (0, 0, z_offset), 10, 5, 5);
  self.var_c408dfd1a3565dc0 waittill(#"movedone");
  asm::asm_fireevent(self.asmname, "float_in_place_end");
  self unlink();
  utility::delaythread(1, &delete_entity, self.var_c408dfd1a3565dc0);
  thread function_41c3cbfc31ff8cdd(self.parent_struct);
}

function function_105bdb2377d901d7(attacker) {
  level endon(#"game_ended");
  self endon(#"death");

  if(self.var_9acd9f766ba0edef) {
    return;
  }

  self.var_9acd9f766ba0edef = 1;

  if(self getlinkedparent()) {
    self unlink();
  }

  if(isDefined(self)) {
    if(!attacker utility::ent_flag("played_hit_lost_soul_zombie")) {
      attacker utility::ent_flag_set("played_hit_lost_soul_zombie");
      level utility::delaythread(0.5, &battlechatter_mp::trysaylocalsound, attacker, #"bc_flavor_player_positive");
    }

    if(level utility::flag("start_lost_soul_collection") && !level utility::flag("has_hit_all_lost_soul_balls") && isDefined(self.var_c408dfd1a3565dc0)) {
      level thread function_773e6cd13ecc2b49(self.origin);
    }

    if(isDefined(self.var_c408dfd1a3565dc0)) {
      self.var_c408dfd1a3565dc0 delete();
    }

    function_e163ef6a6430a80e(self.parent_struct);
  }
}

function function_773e6cd13ecc2b49(var_cdfa363b3f6cb01e) {
  level endon(#"game_ended");
  var_ecd903937e8b4aba = utility::spawn_model("tag_origin", var_cdfa363b3f6cb01e);
  playFXOnTag(level._effect["lost_soul_orb"], var_ecd903937e8b4aba, "tag_origin");
  level notify(#"hash_94f7b88acedc8d48", var_ecd903937e8b4aba);
  var_2cfa0923a420e109 = utility::getStruct("zombiejacks_x_pos_future", "targetname");

  if(!isDefined(var_2cfa0923a420e109.var_9b9e609dc553ae20)) {
    var_2cfa0923a420e109.var_9b9e609dc553ae20 = 0;
  }

  var_2cfa0923a420e109.var_9b9e609dc553ae20++;
  target_pos = var_2cfa0923a420e109.origin + anglesToForward((0, 120 * var_2cfa0923a420e109.var_9b9e609dc553ae20, 0)) * 50 + (0, 0, 50);
  var_ecd903937e8b4aba utility::function_8001268940441423(var_ecd903937e8b4aba.origin, target_pos, averagepoint([var_ecd903937e8b4aba.origin, target_pos]) + (0, 0, 700), 10, 0, 1);
  var_ecd903937e8b4aba utility::ent_flag_set("soul_ball_finish_move");
}

function function_ccff9a47c3e958fd() {
  level endon(#"game_ended");

  if(!isDefined(self.var_f29a1a3a4b49f9c5)) {
    self.var_f29a1a3a4b49f9c5 = [];
  }

  while(self.var_f29a1a3a4b49f9c5.size < 3) {
    level waittill(#"hash_94f7b88acedc8d48", var_ecd903937e8b4aba);
    self.var_f29a1a3a4b49f9c5 = arraycombineunique(self.var_f29a1a3a4b49f9c5, [var_ecd903937e8b4aba]);

    if(zm_quest::function_b0a5181ebe7bb905()) {
      level zm_quest::function_9f49b2a045ece8ae(self.var_f29a1a3a4b49f9c5.size, 1, #"hash_89e7be40d85af903", #"tortured");
    }
  }

  level utility::flag_set("has_hit_all_lost_soul_balls");

  while(true) {
    var_14cceeafed2138d = 1;

    foreach(var_ecd903937e8b4aba in self.var_f29a1a3a4b49f9c5) {
      if(!var_ecd903937e8b4aba utility::ent_flag("soul_ball_finish_move")) {
        var_14cceeafed2138d = 0;
        break;
      }
    }

    if(var_14cceeafed2138d) {
      level utility::flag_set("all_lost_soul_balls_arrived");
      function_4ef47d3c5c627fb6();
      self.mdl utility::function_7c10ea82c1e305b8("fx", "glow");
      level waittill(#"pre_timetravel_done", var_e1602be2522e3e23);

      foreach(var_ecd903937e8b4aba in self.var_f29a1a3a4b49f9c5) {
        var_ecd903937e8b4aba thread namespace_45988aed0166403c::function_b981ae62bbb5502f(var_e1602be2522e3e23.name);
      }

      self.var_f29a1a3a4b49f9c5[0] waittill(#"timetravel_entity_done");
      wait 3;

      foreach(var_ecd903937e8b4aba in self.var_f29a1a3a4b49f9c5) {
        v_ground_pos = getgroundposition(var_ecd903937e8b4aba.origin, 10);
        var_ecd903937e8b4aba moveTo((var_ecd903937e8b4aba.origin[0], var_ecd903937e8b4aba.origin[1], v_ground_pos[2]), 2, 2, 0);
      }

      wait 2;

      foreach(var_ecd903937e8b4aba in self.var_f29a1a3a4b49f9c5) {
        playFX(level._effect["music_note_ball_drop"], var_ecd903937e8b4aba.origin);
        var_ecd903937e8b4aba delete();
        waitframe();
      }

      return;
    }

    wait 1;
  }
}

function function_e9f3c31fb31dbdf1(b_skipped, var_9aa8051c29247bff) {
  var_9aa8051c29247bff = function_e47978231f7567bf();

  if(b_skipped || var_9aa8051c29247bff) {
    level utility::flag_set("zombiejacks_ready");
    level utility::flag_set("zombiejacks_success");
    var_4a47a6b485d3d87e = utility::getStruct("zombiejacks_center", "targetname");
    var_4a47a6b485d3d87e thread function_38fbefe3cbd41ad7("zombiejacks", 0, 0);
  }

  function_c54964758ba89b36();

  if(isDefined(level.var_7837ac835106c029) && isDefined(level.var_7837ac835106c029.var_fa795a9c34416db2)) {
    playFX(level._effect["zombiejacks_success"], level.var_7837ac835106c029.var_fa795a9c34416db2.origin, anglesToForward(level.var_7837ac835106c029.var_fa795a9c34416db2.angles));
  }
}

function function_7dbb5eb7cca664e9(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped || function_e47978231f7567bf()) {
    return;
  }

  level thread namespace_3a4065374e79757b::function_c2dc5fbb02fcae3a("deliver_sheet", level.var_59f211cd543ad7ea, #"hash_a25feafc46ce156a");
  level.var_d0d58e1415a7a147 = utility::getStruct("sheet_music_start_pos", "targetname");
  level.var_d0d58e1415a7a147 function_aab344b8fc8e34e("sheet_music");
  level thread namespace_3a4065374e79757b::function_e9fd14ede793ef0d("deliver_sheet");
  level utility::flag_set("sheet_music_delivered");
}

function function_20b10e4eed549fac(b_skipped, var_9aa8051c29247bff) {
  var_9aa8051c29247bff = function_e47978231f7567bf();

  if(b_skipped) {
    level utility::flag_set("sheet_music_delivered");
  }

  function_c54964758ba89b36();
  function_97fc663d165aa881("sheet_music_final_pos");
  function_97fc663d165aa881("future_sheet_music");
  var_19bb49d5ec2dd7c6 = utility::getStruct("past_piano_pos", "targetname");

  if(isDefined(var_19bb49d5ec2dd7c6.sbl)) {
    var_19bb49d5ec2dd7c6.sbl utility::function_7c10ea82c1e305b8("fx", "off");
  }

  if(!var_9aa8051c29247bff && !b_skipped) {
    level utility::delaythread(2.5, &zm_quest::function_d5ef98341fd6a057, [#"hash_9a51e826242e22be", #"hash_9a51e726242e210b"]);
  }
}

function function_fa20fd923b0f9ce1(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped) {
    return;
  }

  function_4ef47d3c5c627fb6();
  level thread function_32d659f05c8c7af5();
  zm_sat_mantis::function_4c205241ff09e996("0:1", "has_set_clock_time_for_mq", 0);
  function_d54ed84a70808738();
}

function function_32d659f05c8c7af5() {
  level endon(#"game_ended");
  level endon(#"has_started_pre_boss_two_sister_scenes");
  zm_sat_mantis::function_4c205241ff09e996("11:1", "has_set_clock_time_for_mq_sound_tell_0", 0, 1);
  zm_sat_mantis::function_4c205241ff09e996("0:0", "has_set_clock_time_for_mq_sound_tell_1", 0, 1);

  while(true) {
    utility::waittill_any("has_set_clock_time_for_mq_sound_tell_0", "has_set_clock_time_for_mq_sound_tell_1");
    playsoundatpos(level.var_1afbd4d6fe9ef1fe.var_b05d5ab7261f1292.origin, #"hash_8f1a6ad73cbb6359");
    waitframe();
    level utility::flag_clear("has_set_clock_time_for_mq_sound_tell_0");
    level utility::flag_clear("has_set_clock_time_for_mq_sound_tell_1");
  }
}

function function_2e1b2d4837b10adc(var_7995fbd49f05fc5d) {
  level endon(#"game_ended");
  var_e9770fd6f37dec3 = var_7995fbd49f05fc5d == "past" ? "twins_vignette_cloud" : "dark_heart";

  while(true) {
    level waittill(#"pre_timetravel_done", var_f1cf00aeb3bc3ac3);

    if(var_f1cf00aeb3bc3ac3.name == var_7995fbd49f05fc5d) {
      var_4e62614fc5172882 = utility::getStruct(var_e9770fd6f37dec3, "targetname");
      var_4e62614fc5172882.vfx = function_5cb04c35b2faa393("aether_cloud", var_4e62614fc5172882);
      break;
    }
  }
}

function function_8f757ac7f5b852a9(a, b) {
  return a.script_int < b.script_int;
}

function function_d54ed84a70808738(var_2f385dafed4699c8) {
  level endon(#"game_ended");
  var_b4d25cf0b85c5ea0 = utility::getStructArray("final_sister_scene", "targetname");
  var_b4d25cf0b85c5ea0 = arraysort(var_b4d25cf0b85c5ea0, undefined, &function_8f757ac7f5b852a9);
  level.var_dce65510aecfa2b1 = utility::spawn_model("tag_origin");

  if(var_2f385dafed4699c8) {
    var_4bd23b9af9d63930 = utility::getStruct("twins_vignette_cloud", "targetname");
    level.players[0] setOrigin(getgroundposition(var_4bd23b9af9d63930.origin, 16));
  } else {
    level utility::flag_wait("has_set_clock_time_for_mq");
  }

  level utility::flag_set("has_started_pre_boss_two_sister_scenes");
  function_c4348e073a6dd322();
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_2e58555c4232f47d");
  var_4bd23b9af9d63930 = utility::getStruct("twins_vignette_cloud", "targetname");
  level utility::flag_waitopen("timetravel_ongoing");
  utility::callsharedfunc(#"hash_35a8a38414b22d5", #"disable");
  level.var_dce65510aecfa2b1.origin = var_4bd23b9af9d63930.origin + (0, 0, -5);
  playFX(level._effect["two_sister_scene_energy_ball_spawn"], level.var_dce65510aecfa2b1.origin + (0, 0, -30));
  waitframe();
  playFXOnTag(level._effect["two_sister_scene_energy_ball_trial"], level.var_dce65510aecfa2b1, "tag_origin");
  var_4bd23b9af9d63930 zm_quest::function_86087eb932daecb9(var_4bd23b9af9d63930.radius);
  wait 1;
  function_4ef47d3c5c627fb6();
  var_83a8bc74af415b4e = utility::getStruct(var_4bd23b9af9d63930.target, "targetname");
  level.var_dce65510aecfa2b1 moveTo(var_83a8bc74af415b4e.origin + (0, 0, 30), 7, 3.5, 3.5);
  wait 7.5;
  level.var_dce65510aecfa2b1.origin = var_83a8bc74af415b4e.origin;
  level.var_dce65510aecfa2b1 function_820bc9251a7e97b0(var_b4d25cf0b85c5ea0[0].origin, 100);
  wait 1;
  stopFXOnTag(level._effect["two_sister_scene_energy_ball_trial"], level.var_dce65510aecfa2b1, "tag_origin");
  waitframe();
  playFX(level._effect["two_sister_scene_energy_ball_despawn"], level.var_dce65510aecfa2b1.origin);

  for(i = 0; i < var_b4d25cf0b85c5ea0.size; i++) {
    level.var_dce65510aecfa2b1.origin = var_b4d25cf0b85c5ea0[i].origin;
    wait 0.1;
    playFXOnTag(level._effect["two_sister_scene_ambient"], level.var_dce65510aecfa2b1, "tag_origin");
    var_b4d25cf0b85c5ea0[i] zm_quest::function_124b24d6d500ae55(300, 1);
    var_b4d25cf0b85c5ea0[i] function_6c35d300b51c9262();
    var_b4d25cf0b85c5ea0[i].var_db75d3de862ce072 = 1;

    if(isDefined(var_b4d25cf0b85c5ea0[i + 1])) {
      stopFXOnTag(level._effect["two_sister_scene_ambient"], level.var_dce65510aecfa2b1, "tag_origin");
      wait 0.5;

      if(isDefined(var_b4d25cf0b85c5ea0[i].var_80d5f812a1f62af2)) {
        level.var_dce65510aecfa2b1.origin = var_b4d25cf0b85c5ea0[i].var_80d5f812a1f62af2;
      }

      playFX(level._effect["two_sister_scene_energy_ball_spawn"], level.var_dce65510aecfa2b1.origin);
      waitframe();
      playFXOnTag(level._effect["two_sister_scene_energy_ball_trial"], level.var_dce65510aecfa2b1, "tag_origin");
      level.var_dce65510aecfa2b1 function_820bc9251a7e97b0(var_b4d25cf0b85c5ea0[i + 1].origin, 100);
      wait 0.5;
      stopFXOnTag(level._effect["two_sister_scene_energy_ball_trial"], level.var_dce65510aecfa2b1, "tag_origin");
      waitframe();
      playFX(level._effect["two_sister_scene_energy_ball_despawn"], level.var_dce65510aecfa2b1.origin);
      continue;
    }

    if(isDefined(var_b4d25cf0b85c5ea0[i].var_80d5f812a1f62af2)) {
      level.var_dce65510aecfa2b1.origin = var_b4d25cf0b85c5ea0[i].var_80d5f812a1f62af2;
    }

    stopFXOnTag(level._effect["two_sister_scene_ambient"], level.var_dce65510aecfa2b1, "tag_origin");
    wait 1;
    playFX(level._effect["two_sister_scene_energy_ball_spawn"], level.var_dce65510aecfa2b1.origin);
    var_52e5990527c0a9d7 = utility::getStruct("boss_fight_start", "targetname");
    waitframe();
    playFXOnTag(level._effect["two_sister_scene_energy_ball_trial"], level.var_dce65510aecfa2b1, "tag_origin");
    level.var_dce65510aecfa2b1 function_820bc9251a7e97b0(var_52e5990527c0a9d7.origin, 100);
    wait 1;
    stopFXOnTag(level._effect["two_sister_scene_energy_ball_trial"], level.var_dce65510aecfa2b1, "tag_origin");
    waitframe();
    playFX(level._effect["two_sister_scene_energy_ball_despawn"], level.var_dce65510aecfa2b1.origin);
    level.var_dce65510aecfa2b1 thread utility::function_439f7faeb95d2028(10);
    return;
  }
}

function function_d533eaae7d691f25(var_6f3448814b876f25, var_ddbe5c73bc2c7960) {
  level endon(#"game_ended");
  level utility::flag_set("played_first_meet_scene");
  var_ddbe5c73bc2c7960 dialogue::say("dx_zm_mamn_3otp_lvtw_mm3twvg2ln1");
  var_6f3448814b876f25 dialogue::say("dx_zm_mamn_3otp_detw_mm3twvg2ln2");
  var_6f3448814b876f25 dialogue::say("dx_zm_mamn_3otp_detw_mm3twvg2ln3");
  var_ddbe5c73bc2c7960 dialogue::say("dx_zm_mamn_3otp_lvtw_mm3twvg2ln4");
  level utility::flag_set("first_meet_sisters_vo_done");
}

function function_823c282842d2ad3e(var_6f3448814b876f25, var_ddbe5c73bc2c7960) {
  self notify(#"hash_442870b2bed407cf");
  self endon(#"hash_442870b2bed407cf");
  wait 2;
  function_c841b94609aaccd(undefined, var_6f3448814b876f25, var_ddbe5c73bc2c7960);

  if(utility::cointoss()) {
    var_ddbe5c73bc2c7960 thread dialogue::say("dx_zm_mamn_1stw_lvtw_mm1shdfd");
  } else {
    var_6f3448814b876f25 thread dialogue::say("dx_zm_mamn_1stw_detw_mm1shdfd");
  }

  level utility::flag_set("meet_sisters_generic_vo_done");
  wait 2;
  level utility::flag_clear("meet_sisters_generic_vo_done");
}

function function_820bc9251a7e97b0(target_position, move_speed = 50) {
  level endon(#"game_ended");
  var_ae5be1a2238765f3 = 0.5;
  path_accuracy = 0.5;
  var_360d3f0890420a2 = 1;
  var_64b5d34a4c778083 = 0;
  total_dist = 0;
  var_bdb4d234d7e3c00e = findpathcustom(self.origin, target_position, 1, 1);
  point_i = 1;

  while(point_i < var_bdb4d234d7e3c00e.size) {
    total_dist += distance(var_bdb4d234d7e3c00e[point_i - 1], var_bdb4d234d7e3c00e[point_i]);
    point_i += 1;
  }

  self.total_time = total_dist / move_speed;
  times = [];
  point_i = 1;

  while(point_i < var_bdb4d234d7e3c00e.size) {
    times[times.size] = distance(var_bdb4d234d7e3c00e[point_i - 1], var_bdb4d234d7e3c00e[point_i]) / total_dist * self.total_time;
    point_i += 1;
  }

  times[times.size] = level.framedurationseconds;
  tension = clamp(1 - var_ae5be1a2238765f3, 0.01, 1);
  alpha = clamp(path_accuracy, 0, 1);
  splineid = function_53253e8ea222ed60(var_bdb4d234d7e3c00e, times, 0, tension, alpha, 1);
  total_dist = function_176ae9ba12543764(splineid);
  var_c6b13c5ef8b9d064 = total_dist / self.total_time * level.framedurationseconds;
  thread function_8f5da7eab375e74a(splineid);

  if(var_64b5d34a4c778083) {
    childthread utility::function_9f777c9a7fffb9fc(splineid, self.total_time, "stop_curve");
  }

  self.current_time = 0;

  while(self.current_time < self.total_time) {
    if(self.current_time >= self.total_time) {
      self.current_time = self.total_time;
      break;
    }

    self.origin = function_2bf2352736fc6ac8(splineid, self.current_time) + (0, 0, 30);

    if(!var_360d3f0890420a2) {
      delta = function_b9f720559b798d98(splineid, self.current_time, var_c6b13c5ef8b9d064);
      self.current_time += delta;
    } else {
      self.current_time += level.framedurationseconds;
    }

    waitframe();
  }

  self notify(#"stop_curve");
}

function function_6c35d300b51c9262() {
  level endon(#"game_ended");
  function_cb97fa0cd1866090(1);
  scene::add_scene_func(self, &function_aa5d9f1bfd054ff5, self.script_noteworthy);
  scene::add_scene_func(self, &function_5f09f614edac1a35, "hold_idle_01");
  thread scene::play(undefined, "hold_idle_01");
  level thread zm_round_spawning::function_b1aacaee86092345(1, "final_twins_vigettes");

  if(!utility::flag("first_meet_sisters_vo_done")) {
    level utility::flag_wait("first_meet_sisters_vo_done");
  } else {
    level utility::flag_wait_or_timeout("meet_sisters_generic_vo_done", 10);
  }

  scene::play(undefined, self.script_noteworthy);
  function_cb97fa0cd1866090(0);
  level thread zm_round_spawning::function_b1aacaee86092345(0, "final_twins_vigettes");
}

function function_cb97fa0cd1866090(var_f1fbc291f2430b1e) {
  var_c591fb7e96678bc9 = zone_manager::function_90e5c3e2272b0130(self.origin);

  if(var_f1fbc291f2430b1e) {
    if(!level callback::exists("on_zombie_ai_damaged", &function_639522ef2f48f58c)) {
      level callback::add("on_zombie_ai_damaged", &function_639522ef2f48f58c);
    }

    foreach(player in level.players) {
      player thread function_9b5a5fd486708507(var_c591fb7e96678bc9.script_zone_name);
    }

    zone_spawner::function_2ce7db1d59b307d8(var_c591fb7e96678bc9.script_zone_name);
    return;
  }

  wait 1;

  foreach(player in level.players) {
    player notify(#"hash_2f4e0eb9125e97ce");
    player val::reset("mq_ignore_check", "ignoreme");
  }

  if(level callback::exists("on_zombie_ai_damaged", &function_639522ef2f48f58c)) {
    level callback::remove("on_zombie_ai_damaged", &function_639522ef2f48f58c);
  }

  zone_spawner::function_8a020f24a3b73c79(var_c591fb7e96678bc9.script_zone_name);
}

function function_9b5a5fd486708507(str_zone_name) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_2f4e0eb9125e97ce");

  while(true) {
    zone = zone_manager::get_current_zone();

    if(isDefined(zone)) {
      break;
    }

    wait 1;
  }

  if(zone.zone_name == str_zone_name) {
    val::set("mq_ignore_check", "ignoreme", 1);

    while(true) {
      zone = zone_manager::get_current_zone();

      if(!isDefined(zone)) {
        wait 0.1;
        continue;
      }

      if(zone.zone_name != str_zone_name) {
        val::reset("mq_ignore_check", "ignoreme");
        break;
      }

      wait 0.1;
    }

    return;
  }

  while(true) {
    zone = zone_manager::get_current_zone();

    if(!isDefined(zone)) {
      wait 0.1;
      continue;
    }

    if(zone.zone_name == str_zone_name) {
      val::set("mq_ignore_check", "ignoreme", 1);
      break;
    }

    wait 0.1;
  }

  while(true) {
    zone = zone_manager::get_current_zone();

    if(zone.zone_name != str_zone_name) {
      val::reset("mq_ignore_check", "ignoreme");
      break;
    }

    wait 0.1;
  }
}

function function_639522ef2f48f58c(params) {
  player = params.eattacker;
  self notify(#"hash_2f4e0eb9125e97ce");

  if(isPlayer(player)) {
    player val::reset("mq_ignore_check", "ignoreme");
  }
}

function function_56b43ef476942965() {
  self.var_2a345ab3ef50328c = scene::get_entities();

  if(!isDefined(self.var_80d5f812a1f62af2)) {
    self.var_80d5f812a1f62af2 = (0, 0, 0);
  }

  var_da07b511b8312f1b = 0;

  foreach(model in self.var_2a345ab3ef50328c) {
    if(isDefined(model) && issubstr(model.model, "npc_sister")) {
      self.var_80d5f812a1f62af2 += model.origin;
      var_da07b511b8312f1b++;
    }
  }

  self.var_80d5f812a1f62af2 /= var_da07b511b8312f1b;
}

function function_5f09f614edac1a35() {
  self.var_2a345ab3ef50328c = scene::get_entities();

  foreach(model in self.var_2a345ab3ef50328c) {
    if(isDefined(model) && issubstr(model.model, "npc_sister")) {
      model dontcastshadows();
      model utility::function_7c10ea82c1e305b8("reveal", "invisible");
      model.var_65cf0f437ff2d050 = spawnscriptable("sat_zm_sat_scriptable_mantis_twins_clip", model.origin, model.angles);
      model.var_65cf0f437ff2d050 thread function_59da914cbdb4429f(model);

      if(issubstr(model.model, "skeletal")) {
        var_6f3448814b876f25 = model;
        continue;
      }

      var_ddbe5c73bc2c7960 = model;
    }
  }

  wait 1;

  foreach(model in self.var_2a345ab3ef50328c) {
    model castshadows();
    model utility::function_7c10ea82c1e305b8("reveal", "reveal_in");
  }

  wait 1;

  if(!level utility::flag("played_first_meet_scene")) {
    level thread function_d533eaae7d691f25(var_6f3448814b876f25, var_ddbe5c73bc2c7960);
    return;
  }

  level thread function_823c282842d2ad3e(var_6f3448814b876f25, var_ddbe5c73bc2c7960);
}

function function_59da914cbdb4429f(model) {
  level endon(#"game_ended");

  while(isDefined(model)) {
    self.origin = model.origin;
    self.angles = model.angles;
    waitframe();
  }

  self freescriptable();
}

function function_aa5d9f1bfd054ff5() {
  waittime = scene::function_b3c7b792a7a154fa(self.script_noteworthy) - 3;
  waittime = clamp(waittime, 0.1, waittime);
  wait waittime;
  self.var_2a345ab3ef50328c = scene::get_entities();

  foreach(model in self.var_2a345ab3ef50328c) {
    model utility::function_7c10ea82c1e305b8("reveal", "reveal_out");
    model dontcastshadows();
  }

  wait 3;
  function_56b43ef476942965();
}

function function_74991ec3e33ba66() {
  var_7aff5953fd7753db = utility::getStruct("start_boss_sister_scene", "targetname");
  scene::add_scene_func(var_7aff5953fd7753db, &function_f23c806e7808e30e, "callback_play");
  var_7aff5953fd7753db thread scene::play(undefined, "idle_01");
  var_246eddca74f72c57 = utility::getStruct("boss_fight_start", "targetname");
  var_117ed16d66ce2022 = function_5cb04c35b2faa393("music_box_ambient", var_246eddca74f72c57);
  function_f16a412242d2811c("swing_clip_past");
  level thread function_9c82acc06745d81a("swing_clip_past", "swing_safe_point_past");
  level utility::flag_wait("twins_warning_vo_done");
  var_246eddca74f72c57.interaction = zm_quest::function_91f9590e98d57ff6(var_246eddca74f72c57.origin, &function_e278d62201d8dc21, &function_11a8fb387f0ade95);
  function_4ef47d3c5c627fb6();
  level utility::flag_wait("start_boss_fight");
  var_246eddca74f72c57.interaction zm_quest::function_9170db4686f796e2();
  var_117ed16d66ce2022 freescriptable();
  function_c4348e073a6dd322();
  var_396cac10056a53f2 = utility::getStruct("future_toy_box", "targetname");

  if(isDefined(var_396cac10056a53f2.sbl)) {
    var_396cac10056a53f2.sbl delete();
  }

  if(isDefined(var_396cac10056a53f2.var_5074535cf36b7782)) {
    var_396cac10056a53f2.var_5074535cf36b7782 freescriptable();
  }

  var_177f4904b7d9bed = utility::getStruct("future_monkey_cymbals_in_box");

  if(isDefined(var_177f4904b7d9bed.mdl)) {
    var_177f4904b7d9bed.mdl delete();
  }

  function_577268566e7289b3("future_toy_box_clip");
  var_177f4904b7d9bed = utility::getStruct("future_monkey_cymbals_in_box");

  if(isDefined(var_177f4904b7d9bed.mdl)) {
    var_177f4904b7d9bed.mdl delete();
  }

  var_3fef63e1d71c19c8 = utility::getStruct("future_maxis_goggles_in_box");

  if(isDefined(var_3fef63e1d71c19c8.mdl)) {
    var_3fef63e1d71c19c8.mdl delete();
  }

  var_446c83597103a7de = utility::getStruct("future_maxis_headphone_in_box");

  if(isDefined(var_446c83597103a7de.mdl)) {
    var_446c83597103a7de.mdl delete();
  }

  deactivateworldevent("we_lgt_toy_box_future");
  var_c17b6de3dca9345b = utility::getStruct("final_teleport_pos", "targetname");

  foreach(player in level.players) {
    level thread namespace_152f7b00a4d40a84::function_cbb08198e7c84adf(var_c17b6de3dca9345b, player, undefined, undefined, 0.25, 0.25);
  }

  wait 1;
  var_4e62614fc5172882 = utility::getStruct("twins_vignette_cloud", "targetname");

  if(isDefined(var_4e62614fc5172882.vfx)) {
    var_4e62614fc5172882.vfx freescriptable();
  }

  function_577268566e7289b3("swing_clip_past");
  level thread namespace_cace12b3d18a26e6::start_boss_fight();
  level.players[0] waittill(#"fasttravel_finished");
  wait 1;
  var_7aff5953fd7753db scene::stop();
}

function function_f23c806e7808e30e() {
  self.var_2a345ab3ef50328c = scene::get_entities();

  foreach(model in self.var_2a345ab3ef50328c) {
    if(isDefined(model) && issubstr(model.model, "npc_sister")) {
      model dontcastshadows();
      model utility::function_7c10ea82c1e305b8("reveal", "invisible");
    }

    if(issubstr(model.model, "skeletal")) {
      var_6f3448814b876f25 = model;
      continue;
    }

    var_ddbe5c73bc2c7960 = model;
  }

  wait 1;

  foreach(model in self.var_2a345ab3ef50328c) {
    model castshadows();
    model utility::function_7c10ea82c1e305b8("reveal", "reveal_in");
  }

  zm_quest::function_124b24d6d500ae55(200);

  foreach(player in level.players) {
    player val::set("final_twins_vo", "allow_battlechatter_vo", 0);
  }

  function_cb97fa0cd1866090(1);
  var_ddbe5c73bc2c7960 dialogue::say("dx_zm_mamn_3otp_lvtw_mm3bfwrnl1");
  var_6f3448814b876f25 dialogue::say("dx_zm_mamn_3otp_detw_mm3bfwrnl2");
  level utility::flag_set("twins_warning_vo_done");

  foreach(player in level.players) {
    player val::reset("final_twins_vo", "allow_battlechatter_vo");
  }

  function_cb97fa0cd1866090(0);
}

function function_11a8fb387f0ade95(interact, player) {
  if(!zm_quest::function_f98968f17772726c() || utility::flag("gonna_timetravel_after_special_round") || interact.disable) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"zm_sat_mantis/start_final_encounter", #type: "HINT_BUTTON"};
}

function function_e278d62201d8dc21(player) {
  if(!zm_quest::function_f98968f17772726c()) {
    return;
  }

  if(utility::flag("gonna_timetravel_after_special_round")) {
    return;
  }

  if(self.disable) {
    return;
  }

  self.disable = 1;

  if(utility::issharedfuncdefined(#"hash_35a8a38414b22d5", #"disable")) {
    utility::callsharedfunc(#"hash_35a8a38414b22d5", #"disable");
  }

  var_3faf858e79cd17bb = spawnStruct();
  var_3faf858e79cd17bb.var_13b821efe9485acc = &"hash_368ffead421750f5";
  var_3faf858e79cd17bb.description = &"zm_hud/start_final_encounter";
  b_passed = zm_quest::vote_think(player, var_3faf858e79cd17bb);

  if(b_passed) {
    level val::set("mantis_boss_fight", "task_logic_activate", 0);
    player zm_vo::function_8c1a12974bd11f01(#"boss_fight_vote", #"bc_flavor_player_positive");
    wait 1;
    level utility::flag_set("start_boss_fight");
    return;
  }

  self.disable = 0;

  if(utility::issharedfuncdefined(#"hash_35a8a38414b22d5", #"enable")) {
    utility::callsharedfunc(#"hash_35a8a38414b22d5", #"enable");
  }
}

function function_14d4256a02410524(b_skipped, var_9aa8051c29247bff) {
  level utility::flag_set("final_twins_scenes_complete");

  if(b_skipped || var_9aa8051c29247bff) {
    level utility::flag_set("has_set_clock_time_for_mq");
  }

  function_c4348e073a6dd322();
  utility::callsharedfunc(#"hash_35a8a38414b22d5", #"enable");
  namespace_24edb5d87524aa7f::activate();
}

function function_342fb29a371150ec(script_label) {
  models = [];
  var_836bcab97d1da3f7 = utility::getStructArray("mq_models", "targetname");

  foreach(s_model in var_836bcab97d1da3f7) {
    if(isDefined(s_model.script_label) && getxhash(s_model.script_label) == script_label) {
      models = arraycombineunique(models, [s_model]);
    }
  }

  return models;
}

function function_97fc663d165aa881(targetname) {
  var_b453415e118cb629 = utility::getStructArray(targetname, "targetname");

  foreach(s_model in var_b453415e118cb629) {
    s_model.sbl = spawnscriptable("sat_zm_sat_scriptable_mantis_mq_model_proxy", s_model.origin, s_model.angles);
    s_model.sbl setscriptablepartstate("base", s_model.script_noteworthy);
  }

  if(var_b453415e118cb629.size == 1) {
    return var_b453415e118cb629[0];
  }

  return var_b453415e118cb629;
}

function function_543c34973b1fe755(event_name, var_a2e61118462245b9, n_radius, var_966908610d169ffa, z_offset, target_z_offset, var_ee4ab17964b27fdc, var_50e589e2b2793cd5, var_6d2aa66278ae053a, var_dcec2de39056bd18, var_d491d990bbe18f9b) {
  level endon(#"game_ended");

  if(!isDefined(var_dcec2de39056bd18)) {
    var_dcec2de39056bd18 = 1;
  }

  if(!isDefined(level.var_d6f60091fc18cf8b)) {
    level.var_d6f60091fc18cf8b = [];
  }

  if(!isDefined(level.var_d6f60091fc18cf8b[event_name])) {
    level.var_d6f60091fc18cf8b[event_name] = self;
  }

  level.var_d6f60091fc18cf8b[event_name].var_a2e61118462245b9 = var_a2e61118462245b9;
  level.var_d6f60091fc18cf8b[event_name].n_radius = n_radius;
  level.var_d6f60091fc18cf8b[event_name].var_966908610d169ffa = var_966908610d169ffa;
  level.var_d6f60091fc18cf8b[event_name].z_offset = z_offset;
  level.var_d6f60091fc18cf8b[event_name].target_z_offset = target_z_offset;
  level.var_d6f60091fc18cf8b[event_name].var_dcec2de39056bd18 = var_dcec2de39056bd18;
  level.var_d6f60091fc18cf8b[event_name].var_d491d990bbe18f9b = var_d491d990bbe18f9b;
  level utility::flag_set("progressing_soul_charging");

  if(!level callback::exists("on_zombie_ai_killed", &function_a2e7acab7c5062d1, event_name)) {
    level callback::add("on_zombie_ai_killed", &function_a2e7acab7c5062d1, event_name);
  }

  if(utility::issharedfuncdefined(#"ww_mantis", #"hash_b3e97e9465134b1b")) {
    foreach(player in level.players) {
      utility::callsharedfunc(#"ww_mantis", #"hash_b3e97e9465134b1b", player, 1);
    }
  }

  if(var_6d2aa66278ae053a) {
    level thread zm_round_spawning::function_b1aacaee86092345(1, event_name);
  }

  while(level.var_d6f60091fc18cf8b[event_name].var_a2e61118462245b9 > 0) {
    self waittill(level.var_d6f60091fc18cf8b[event_name].var_966908610d169ffa);

    if(!self.var_c9007b3961e45062) {
      self.var_c9007b3961e45062 = 1;
      activator = self.activator ?? level.players[0];
      activator utility::delaythread(1.5, &zm_vo::function_8c1a12974bd11f01, #"plant_magic_seed", #"hash_5212ed7ec42f115a");
    }

    level.var_d6f60091fc18cf8b[event_name].var_a2e61118462245b9--;
    zm_quest::function_9f49b2a045ece8ae(30 - level.var_d6f60091fc18cf8b[event_name].var_a2e61118462245b9, 1, #"hash_89e7be40d85af903", #"sapling_feed");
  }

  level notify(#"hash_49ebe81e4505b503");

  if(level callback::exists("on_zombie_ai_spawned", &function_4fdde1d058dfa952, event_name)) {
    level callback::remove("on_zombie_ai_spawned", &function_4fdde1d058dfa952, event_name);
  }

  if(level callback::exists("on_zombie_ai_killed", &function_a2e7acab7c5062d1, event_name)) {
    level callback::remove("on_zombie_ai_killed", &function_a2e7acab7c5062d1, event_name);
  }

  if(utility::issharedfuncdefined(#"ww_mantis", #"hash_b3e97e9465134b1b")) {
    foreach(player in level.players) {
      utility::callsharedfunc(#"ww_mantis", #"hash_b3e97e9465134b1b", player, 0);
    }
  }

  level.var_d6f60091fc18cf8b = function_a5c1175d3ea3c25a(level.var_d6f60091fc18cf8b, level.var_d6f60091fc18cf8b[event_name]);
  level utility::flag_clear("progressing_soul_charging");
}

function function_4fdde1d058dfa952(params, event_name) {
  if(!isDefined(event_name) || !isDefined(level.var_d6f60091fc18cf8b[event_name])) {
    return;
  }

  if(self.var_9ee436be1a5adf9c) {
    if(randomintrange(0, 100) < 80) {
      utility::function_7c10ea82c1e305b8("base", "base_purple_eyes");
      self.var_18e6b5a5503b6d20 = 1;
    }
  }
}

function function_a2e7acab7c5062d1(params, event_name) {
  if(!isPlayer(params.eattacker) || !isDefined(event_name) || !isDefined(level.var_d6f60091fc18cf8b) || self.var_89125e347adf8723) {
    return;
  }

  if(!isDefined(level.var_d6f60091fc18cf8b[event_name]) || !isDefined(level.var_d6f60091fc18cf8b[event_name].var_a2e61118462245b9) || level.var_d6f60091fc18cf8b[event_name].var_a2e61118462245b9 <= 0) {
    return;
  }

  if(level.var_d6f60091fc18cf8b[event_name].var_dcec2de39056bd18 && !function_a5a51281116197be(params.objweapon)) {
    return;
  }

  if(distancesquared(self.origin, level.var_d6f60091fc18cf8b[event_name].origin) < squared(level.var_d6f60091fc18cf8b[event_name].n_radius)) {
    self.var_89125e347adf8723 = 1;
    level thread function_2739a81fb812849c(self.origin, event_name, self.subclass);
  }
}

function function_2739a81fb812849c(original_pos, event_name, var_c60105d2445aa45f) {
  level endon(#"game_ended");
  target_pos = level.var_d6f60091fc18cf8b[event_name].origin;
  var_117dfaa1ddb9e0b7 = level.var_d6f60091fc18cf8b[event_name].z_offset;
  str_notify = level.var_d6f60091fc18cf8b[event_name].var_966908610d169ffa;
  target_z_offset = level.var_d6f60091fc18cf8b[event_name].target_z_offset ?? 0;
  var_679b917165026a2f = utility::spawn_model("tag_origin", original_pos + (0, 0, var_117dfaa1ddb9e0b7));
  var_679b917165026a2f function_6358f47b17a2238a(var_679b917165026a2f.origin, target_pos + (0, 0, target_z_offset), 0.1, 30, 0, var_c60105d2445aa45f);
  waitframe();

  if(isDefined(level.var_d6f60091fc18cf8b[event_name].var_d491d990bbe18f9b)) {
    playFX(level._effect[level.var_d6f60091fc18cf8b[event_name].var_d491d990bbe18f9b], target_pos + (0, 0, target_z_offset));
  }

  waitframe();

  if(isDefined(str_notify) && isDefined(level.var_d6f60091fc18cf8b[event_name])) {
    level.var_d6f60091fc18cf8b[event_name] notify(str_notify);
  }

  var_679b917165026a2f delete();
}

function function_e376d7fb1528e429(event_name, var_3a02867df0104858, var_966908610d169ffa) {
  level endon(#"game_ended");
  self.var_d00b944707343dc9 = function_62a1e2a01bb2b285();
  self.start_point = utility::getStruct(self.target, "targetname");
  thread function_59dc61eb047a6759();
  self.mdl moveTo(self.start_point.origin, 3);
  self.mdl waittill(#"movedone");
  thread function_447000806dcbdae(event_name, var_3a02867df0104858, var_966908610d169ffa);
  thread function_1c5e502cd6d8b0c0(event_name, 0, 1, 0.5, 0.5, 0);
}

function function_447000806dcbdae(event_name, var_3a02867df0104858, var_966908610d169ffa) {
  level endon(#"game_ended");

  if(!isDefined(level.var_f30684042758e7ab)) {
    level.var_f30684042758e7ab = [];
  }

  if(!isDefined(level.var_f30684042758e7ab[event_name])) {
    level.var_f30684042758e7ab[event_name] = self;
  }

  level.var_f30684042758e7ab[event_name].var_3a02867df0104858 = var_3a02867df0104858;
  level.var_f30684042758e7ab[event_name].n_radius = 500;
  level.var_f30684042758e7ab[event_name].var_966908610d169ffa = var_966908610d169ffa;

  if(!isDefined(level.var_f30684042758e7ab[event_name].var_43c8ced92027a54a)) {
    level.var_f30684042758e7ab[event_name].var_43c8ced92027a54a = 0;
  }

  if(!level callback::exists("on_zombie_ai_killed", &function_2231a0cb42173871, event_name)) {
    level callback::add("on_zombie_ai_killed", &function_2231a0cb42173871, event_name);
  }

  if(utility::issharedfuncdefined(#"ww_mantis", #"hash_b3e97e9465134b1b")) {
    foreach(player in level.players) {
      utility::callsharedfunc(#"ww_mantis", #"hash_b3e97e9465134b1b", player, 1);
    }
  }

  while(true) {
    if(!isDefined(self.total_time) || !isDefined(self.current_time)) {
      wait 0.1;
      continue;
    }

    if(self.total_time <= self.current_time) {
      break;
    }

    message = utility::waittill_any_return(level.var_f30684042758e7ab[event_name].var_966908610d169ffa, event_name + "_charge_movement_done");

    if(message == event_name + "_charge_movement_done") {
      break;
    }

    level.var_f30684042758e7ab[event_name].var_43c8ced92027a54a += level.var_f30684042758e7ab[event_name].var_3a02867df0104858;
    level.var_f30684042758e7ab[event_name].var_43c8ced92027a54a = clamp(level.var_f30684042758e7ab[event_name].var_43c8ced92027a54a, 0, 12);
  }

  if(level callback::exists("on_zombie_ai_killed", &function_2231a0cb42173871, event_name)) {
    level callback::remove("on_zombie_ai_killed", &function_2231a0cb42173871, event_name);
  }

  if(utility::issharedfuncdefined(#"ww_mantis", #"hash_b3e97e9465134b1b")) {
    foreach(player in level.players) {
      utility::callsharedfunc(#"ww_mantis", #"hash_b3e97e9465134b1b", player, 0);
    }
  }
}

function function_2231a0cb42173871(params, event_name) {
  if(!isDefined(level.var_f30684042758e7ab[event_name]) || !isDefined(level.var_f30684042758e7ab) || !isDefined(event_name)) {
    return;
  }

  if(!isDefined(level.var_f30684042758e7ab[event_name].mdl)) {
    return;
  }

  if(!function_a5a51281116197be(params.objweapon, 1)) {
    return;
  }

  if(self.var_8a70691493cf1e58) {
    return;
  }

  if(distancesquared(self.origin, level.var_f30684042758e7ab[event_name].mdl.origin) < squared(level.var_f30684042758e7ab[event_name].n_radius)) {
    self.var_8a70691493cf1e58 = 1;
    level thread function_1b7c1aed4435e9e4(self.origin, event_name, params.eattacker, self.subclass);
  }
}

function function_59dc61eb047a6759(event_name) {
  level endon(#"game_ended");
  self endon(#"death");
  var_402653d154a75a2 = vectortoangles((0, 1, 0));

  while(true) {
    if(isDefined(self.mdl)) {
      self.mdl rotateby(var_402653d154a75a2, 2, 0, 0);
      wait 2;
    }

    waitframe();
  }
}

function function_62a1e2a01bb2b285() {
  var_d00b944707343dc9 = [];
  start_point = utility::getStruct(self.target, "targetname");
  var_d00b944707343dc9 = arraycombineunique(var_d00b944707343dc9, [start_point.origin]);
  var_5017d3b842a3898a = start_point;

  while(true) {
    next_point = utility::getStruct(var_5017d3b842a3898a.target, "targetname");

    if(next_point.script_noteworthy == "end") {
      self.var_53ee1d63dbf83a50 = distance(var_5017d3b842a3898a.origin, next_point.origin);
      var_d00b944707343dc9 = arraycombineunique(var_d00b944707343dc9, [next_point.origin]);
      break;
    }

    var_d00b944707343dc9 = arraycombineunique(var_d00b944707343dc9, [next_point.origin]);
    var_5017d3b842a3898a = next_point;
    waitframe();
  }

  return var_d00b944707343dc9;
}

function function_1c5e502cd6d8b0c0(event_name, var_64d7cc0c0b4ec7ed, var_360d3f0890420a2, var_ae5be1a2238765f3 = 0.5, path_accuracy = 0.5, var_64b5d34a4c778083 = 0) {
  level endon(#"game_ended");
  total_dist = 0;
  point_i = 1;

  while(point_i < self.var_d00b944707343dc9.size) {
    total_dist += distance(self.var_d00b944707343dc9[point_i - 1], self.var_d00b944707343dc9[point_i]);
    point_i += 1;
  }

  self.total_time = total_dist / 50;
  times = [];
  point_i = 1;

  while(point_i < self.var_d00b944707343dc9.size) {
    times[times.size] = distance(self.var_d00b944707343dc9[point_i - 1], self.var_d00b944707343dc9[point_i]) / total_dist * self.total_time;
    point_i += 1;
  }

  times[times.size] = level.framedurationseconds;
  tension = clamp(1 - var_ae5be1a2238765f3, 0.01, 1);
  alpha = clamp(path_accuracy, 0, 1);
  splineid = function_53253e8ea222ed60(self.var_d00b944707343dc9, times, 0, tension, alpha, 1);
  total_dist = function_176ae9ba12543764(splineid);
  var_c6b13c5ef8b9d064 = total_dist / self.total_time * level.framedurationseconds;
  thread function_8f5da7eab375e74a(splineid);

  if(var_64b5d34a4c778083) {
    childthread utility::function_9f777c9a7fffb9fc(splineid, self.total_time, "stop_curve");
  }

  self.current_time = 0;

  while(self.current_time < self.total_time) {
    if(level.var_f30684042758e7ab[event_name].var_43c8ced92027a54a <= 0) {
      wait 1;
      continue;
    }

    self.mdl.origin = function_2bf2352736fc6ac8(splineid, self.current_time);

    if(var_64d7cc0c0b4ec7ed) {
      self.mdl.angles = function_7062a9ae37ef4c8b(splineid, self.current_time);
    }

    if(!var_360d3f0890420a2) {
      delta = function_b9f720559b798d98(splineid, self.current_time, var_c6b13c5ef8b9d064);
      self.current_time += delta;
    } else {
      self.current_time += level.framedurationseconds;
      level.var_f30684042758e7ab[event_name].var_43c8ced92027a54a -= level.framedurationseconds;
    }

    waitframe();
  }

  self notify(event_name + "_charge_movement_done");
  self notify(#"stop_curve");
}

function private function_8f5da7eab375e74a(splineid) {
  utility::waittill_any("stop_curve", "death");
  spline_destroy(splineid);
}

function function_1b7c1aed4435e9e4(original_position, event_name, attacker, var_c60105d2445aa45f) {
  level endon(#"game_ended");
  var_679b917165026a2f = utility::spawn_model("tag_origin", original_position + (0, 0, 20));
  var_679b917165026a2f function_6358f47b17a2238a(var_679b917165026a2f.origin, level.var_f30684042758e7ab[event_name].mdl, 0.1, 5, 0, var_c60105d2445aa45f);

  if(isDefined(level.var_f30684042758e7ab[event_name].var_966908610d169ffa)) {
    level.var_f30684042758e7ab[event_name] notify(level.var_f30684042758e7ab[event_name].var_966908610d169ffa);
  }

  if(isDefined(level.var_f30684042758e7ab[event_name]) && !level.var_f30684042758e7ab[event_name].var_607b835f1055949c) {
    level.var_f30684042758e7ab[event_name].var_607b835f1055949c = 1;
    level utility::delaythread(1.5, &battlechatter_mp::trysaylocalsound, attacker, #"bc_flavor_player_positive");
  }

  if(isDefined(level.var_f30684042758e7ab[event_name].mdl)) {
    playFX(level._effect["musical_item_soul_impact"], level.var_f30684042758e7ab[event_name].mdl.origin);
  }

  waitframe();
  var_679b917165026a2f delete();
}

function function_3ac40564c8d4a11b(var_698c1d50ca43022a, var_51fc71a7fc018be) {
  level endon(#"game_ended");
  zm_quest::function_124b24d6d500ae55(400, 1);
  level zm_round_spawning::function_b1aacaee86092345(1, var_698c1d50ca43022a);
  var_63aeb14b9610de0 = utility::getStruct(var_698c1d50ca43022a + "_chalk_scene", "targetname");

  if(isDefined(var_63aeb14b9610de0)) {
    function_c4348e073a6dd322();
    scene::add_scene_func(var_63aeb14b9610de0, &function_ba183a9a6cc7c51b, var_63aeb14b9610de0.script_noteworthy);
    var_63aeb14b9610de0 thread scene::play(undefined, var_63aeb14b9610de0.script_noteworthy);
    thread function_38fbefe3cbd41ad7(var_698c1d50ca43022a, 3);
    var_63aeb14b9610de0 waittill(#"hash_727f747c3195bc81");
  }

  level utility::delaythread(5, &zm_round_spawning::function_b1aacaee86092345, 0, var_698c1d50ca43022a);
  wait 1;
  level utility::flag_set(var_698c1d50ca43022a + "_ready");

  while(true) {
    function_4ef47d3c5c627fb6();

    switch (var_698c1d50ca43022a) {
      case #"hash_e0a842eb40779b86":
        level thread namespace_3424894d82205bda::function_3e15fc362e2e4e1();
        break;
      case #"hash_185cfa0d529104c6":
        level thread namespace_6f62bde560f47748::function_91333c41fcf08041();
        break;
      case #"hash_fe40b12b6ecedf49":
        level thread namespace_6f8905547d0e74ed::function_5ffb332377e93258();
        break;
      default:
        break;
    }

    level waittill(var_698c1d50ca43022a + "_game_completed", var_6b7ddb30cb82d43);
    level utility::flag_clear("progressing_mini_games");

    iprintlnbold("<dev string:x169>" + var_698c1d50ca43022a + "<dev string:x173>" + (var_6b7ddb30cb82d43 ? "<dev string:x18c>" : "<dev string:x194>"));

    if(var_6b7ddb30cb82d43) {
      playsoundatpos(self.origin, #"evt_mq_game_success");
      level utility::flag_set(var_698c1d50ca43022a + "_success");
      return;
    }

    level utility::flag_set("mini_game_cooldown");
    function_4ef47d3c5c627fb6();
    function_4610a92c80703056(var_698c1d50ca43022a);

    switch (var_698c1d50ca43022a) {
      case #"hash_e0a842eb40779b86":
        waittime = 60;
        break;
      case #"hash_185cfa0d529104c6":
        waittime = 30;
        break;
      case #"hash_fe40b12b6ecedf49":
        waittime = 60;
        break;
      default:
        waittime = 60;
        break;
    }

    wait waittime;
    level utility::flag_clear("mini_game_cooldown");
  }
}

function function_38fbefe3cbd41ad7(var_698c1d50ca43022a, var_64344c2915be3ecc = 0, var_9082c38637dd9698 = 1) {
  level endon(#"game_ended");
  wait var_64344c2915be3ecc;

  switch (var_698c1d50ca43022a) {
    case #"hash_e0a842eb40779b86":
      if(!isDefined(self.var_92f5026215e46a29)) {
        self.var_92f5026215e46a29 = spawnscriptable("sat_zm_sat_scriptable_chalk_drawing", self.origin, self.angles);
        self.var_92f5026215e46a29 utility::function_7c10ea82c1e305b8("base", self.script_noteworthy);
        self.var_92f5026215e46a29 utility::function_7c10ea82c1e305b8("fade", "fade_in");
      }

      if(var_9082c38637dd9698) {
        sbl = function_5cb04c35b2faa393("foursquare_course_spawn", self);
      }

      break;
    case #"hash_185cfa0d529104c6":
      if(!isDefined(self.var_92f5026215e46a29)) {
        var_b3f4db17a9ce9aab = utility::getStruct(self.target, "targetname");
        self.var_92f5026215e46a29 = spawnscriptable("sat_zm_sat_scriptable_chalk_drawing", var_b3f4db17a9ce9aab.origin, var_b3f4db17a9ce9aab.angles);
        self.var_92f5026215e46a29 utility::function_7c10ea82c1e305b8("base", var_b3f4db17a9ce9aab.script_noteworthy);
        self.var_92f5026215e46a29 utility::function_7c10ea82c1e305b8("fade", "fade_in");
      }

      if(var_9082c38637dd9698) {
        sbl = function_5cb04c35b2faa393("hopscotch_course_spawn", var_b3f4db17a9ce9aab);
      }

      break;
    case #"hash_fe40b12b6ecedf49":
      if(!isDefined(self.var_92f5026215e46a29)) {
        self.var_92f5026215e46a29 = spawnscriptable("sat_zm_sat_scriptable_chalk_drawing", self.origin, self.angles);
        self.var_92f5026215e46a29 utility::function_7c10ea82c1e305b8("base", self.script_noteworthy);
        self.var_92f5026215e46a29 utility::function_7c10ea82c1e305b8("fade", "fade_in");
      }

      if(var_9082c38637dd9698) {
        sbl = function_5cb04c35b2faa393("zombiejacks_course_spawn", self);
      }

      break;
    default:
      break;
  }

  wait 10;

  if(isDefined(sbl) && var_9082c38637dd9698) {
    sbl freescriptable();
  }
}

function function_4610a92c80703056(var_698c1d50ca43022a) {
  level endon(#"game_ended");
  playsoundatpos(self.origin, #"evt_mq_game_failure");

  switch (var_698c1d50ca43022a) {
    case #"hash_e0a842eb40779b86":
      sbl = function_5cb04c35b2faa393("foursquare_course_spawn_red", self);
      break;
    case #"hash_185cfa0d529104c6":
      var_b3f4db17a9ce9aab = utility::getStruct(self.target, "targetname");
      sbl = function_5cb04c35b2faa393("hopscotch_course_spawn_red", var_b3f4db17a9ce9aab);
      break;
    case #"hash_fe40b12b6ecedf49":
      sbl = function_5cb04c35b2faa393("zombiejack_course_spawn_red", self);
      break;
    default:
      break;
  }

  wait 10;

  if(isDefined(sbl)) {
    sbl freescriptable();
  }
}

function function_ba183a9a6cc7c51b() {
  level endon(#"game_ended");

  foreach(player in level.players) {
    player setsoundsubmix("sat_zm_mantis_sister_appear");
  }

  self.var_2a345ab3ef50328c = scene::get_entities();

  foreach(model in self.var_2a345ab3ef50328c) {
    if(isDefined(model) && issubstr(model.model, "npc_sister")) {
      model utility::function_7c10ea82c1e305b8("reveal", "invisible");
      model dontcastshadows();
    } else {
      model hide();
    }

    if(issubstr(model.model, "skeletal")) {
      var_6f3448814b876f25 = model;
      continue;
    }

    var_ddbe5c73bc2c7960 = model;
  }

  wait 1;

  foreach(model in self.var_2a345ab3ef50328c) {
    if(isDefined(model) && issubstr(model.model, "npc_sister")) {
      model castshadows();
      model utility::function_7c10ea82c1e305b8("reveal", "reveal_in");
      continue;
    }

    model show();
  }

  level utility::delaythread(2.5, &function_c841b94609aaccd, self.script_label, var_6f3448814b876f25, var_ddbe5c73bc2c7960);
  wait 13;

  foreach(model in self.var_2a345ab3ef50328c) {
    if(isDefined(model) && issubstr(model.model, "npc_sister")) {
      model utility::function_7c10ea82c1e305b8("reveal", "reveal_out");
      model dontcastshadows();
      continue;
    }

    model hide();
  }

  wait 3;
  self notify(#"hash_727f747c3195bc81");
  scene::stop();
}

function function_c841b94609aaccd(var_8518ecf4b077c571, var_7c1f7a1b3a7f5edb, var_832cc7d439929822) {
  level endon(#"game_ended");

  if(!isDefined(level.var_9e0c181122f7e04d)) {
    level.var_9e0c181122f7e04d = ["dx_zm_mamn_2acm_lvtw_mm2ambdrplspa1", "dx_zm_mamn_2acm_detw_mm2ambdrplspa2", "dx_zm_mamn_2acm_lvtw_mm2ambdrplspa3ln1", "dx_zm_mamn_2acm_detw_mm2ambdrplspa4ln1", "dx_zm_mamn_2acm_lvtw_mm2ambdrplspa5", "dx_zm_mamn_2acm_detw_mm2ambdrplspa6"];
  }

  var_6c452b89967544d8 = utility::array_random(level.var_9e0c181122f7e04d);
  level.var_9e0c181122f7e04d = arrayremove(level.var_9e0c181122f7e04d, var_6c452b89967544d8);

  if(!isDefined(var_6c452b89967544d8)) {
    iprintlnbold("<dev string:x19c>");

    return;
  }

  if(var_6c452b89967544d8 == "dx_zm_mamn_2acm_lvtw_mm2ambdrplspa3ln1") {
    var_6c452b89967544d8 = ["dx_zm_mamn_2acm_lvtw_mm2ambdrplspa3ln1", "dx_zm_mamn_2acm_detw_mm2ambdrplspa3ln2"];
  } else if(var_6c452b89967544d8 == "dx_zm_mamn_2acm_detw_mm2ambdrplspa4ln1") {
    var_6c452b89967544d8 = ["dx_zm_mamn_2acm_detw_mm2ambdrplspa4ln1", "dx_zm_mamn_2acm_lvtw_mm2ambdrplspa4ln2"];
  } else {
    var_6c452b89967544d8 = [var_6c452b89967544d8];
  }

  foreach(str_vo in var_6c452b89967544d8) {
    if(issubstr(str_vo, "lvtw")) {
      var_832cc7d439929822 dialogue::say(str_vo);
      continue;
    }

    var_7c1f7a1b3a7f5edb dialogue::say(str_vo);
  }
}

function function_f42c289863cba909(instance, player) {
  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_50eb91766c602466() {
  level endon(#"game_ended");
  var_e7f23b81e59eab4c = utility::getStructArray("ball_start_pos", "targetname");
  level.start_pos = utility::array_random(var_e7f23b81e59eab4c);
  level.start_pos function_213295a3b3e2376c();
  level.start_pos thread function_1509fb0128dff87();
  level.start_pos thread function_9cdc28db98be4364();
  level utility::flag_wait("start_foursquare_game");
  wait 6;
  var_b399577791a5fae4 = utility::getStruct("foursquare_x_pos_future", "targetname");

  if(isDefined(var_b399577791a5fae4.mdl)) {
    var_b399577791a5fae4.mdl freescriptable();
  }

  if(isDefined(level.start_pos.var_6fdd2f80be44e1bf)) {
    level.start_pos.var_6fdd2f80be44e1bf delete();
  }
}

function function_1509fb0128dff87() {
  self.var_6fdd2f80be44e1bf = utility::spawn_model(%"sat_zm_game_ball", self.origin, (0, 0, 0));
  playFX(level._effect["goggles_pickup"], self.origin);
  self.var_6fdd2f80be44e1bf setCanDamage(1);
  thread function_2ef5aedf6795c70f();
  thread function_ba830cab5c2b4126();
  thread function_eb8a91896fc2383b();
  function_4ef47d3c5c627fb6();
}

function function_9cdc28db98be4364() {
  level endon(#"game_ended");

  while(true) {
    level utility::flag_wait("timetravel_ongoing");

    if(!isDefined(self.var_6fdd2f80be44e1bf)) {
      wait 1;
      continue;
    }

    if(utility::flag("mantis_mq_ball_set")) {
      level utility::flag_set("start_foursquare_game");
      return;
    }

    if(utility::flag("ball_set")) {
      level utility::flag_set("start_foursquare_game");
      return;
    }

    wait 1;
  }
}

function function_eb8a91896fc2383b() {
  level endon(#"game_ended");
  level endon(#"start_foursquare_game");
  self endon(#"hash_e6eb4c42e25dab2");
  self.var_b7143d458483c18a = gettime();

  while(true) {
    var_e5f9f676e0eeb2b2 = 120000 - gettime() - self.var_b7143d458483c18a;

    if(var_e5f9f676e0eeb2b2 < 0) {
      self notify(#"hash_9d7ab6f4bd2cd89f");
      playFX(level._effect["goggles_pickup"], self.var_6fdd2f80be44e1bf.origin);
      self.var_6fdd2f80be44e1bf delete();
      utility::delaythread(1, &function_1509fb0128dff87);
      return;
    }

    current_zone = zone_manager::function_90e5c3e2272b0130(self.var_6fdd2f80be44e1bf.origin);

    if(!isDefined(current_zone.script_zone_name)) {
      if(gettime() - self.var_e536ee4fdfbb50f6 > 10000) {
        self notify(#"hash_9d7ab6f4bd2cd89f");
        playFX(level._effect["goggles_pickup"], self.var_6fdd2f80be44e1bf.origin);
        self.var_6fdd2f80be44e1bf delete();
        utility::delaythread(1, &function_1509fb0128dff87);
        return;
      }
    } else {
      self.var_e536ee4fdfbb50f6 = gettime();
    }

    wait 0.1;
  }
}

function function_213295a3b3e2376c() {
  level endon(#"game_ended");

  if(!isDefined(self.var_d00b944707343dc9)) {
    self.var_d00b944707343dc9 = [];
  }

  self.var_d00b944707343dc9[self.var_d00b944707343dc9.size] = self;
  index = 0;
  self.index = index;

  while(true) {
    if(!isDefined(var_f370b69d0d8846ba)) {
      var_f370b69d0d8846ba = self;
    }

    if(!isDefined(var_f370b69d0d8846ba.target)) {
      break;
    }

    var_f370b69d0d8846ba = utility::getStruct(var_f370b69d0d8846ba.target, "targetname");
    index += 1;
    var_f370b69d0d8846ba.index = index;
    self.var_d00b944707343dc9[self.var_d00b944707343dc9.size] = var_f370b69d0d8846ba;
    waitframe();
  }
}

function function_ba830cab5c2b4126() {
  level endon(#"game_ended");
  self endon(#"hash_9d7ab6f4bd2cd89f");
  self endon(#"hash_e6eb4c42e25dab2");
  level endon(#"start_foursquare_game");

  while(true) {
    self.var_6fdd2f80be44e1bf waittill(#"damage", damage, attacker, direction_vec, point, smeansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(!isPlayer(attacker)) {
      continue;
    }

    if(!self.var_6fdd2f80be44e1bf.physicsactivated) {
      self.var_6fdd2f80be44e1bf physicslaunchserver((0, 0, 0), (0, 0, 0));
      self.var_6fdd2f80be44e1bf physics_registerforcollisioncallback();
      self.var_6fdd2f80be44e1bf.physicsactivated = 1;
    }

    self.var_49963d62e2c4c339 = 10;
    forward_dir = anglestoup(vectortoangles(self.var_6fdd2f80be44e1bf.origin - attacker.origin) + (30, 0, 0));
    self.var_6fdd2f80be44e1bf physics_applyimpulse(self.var_6fdd2f80be44e1bf.origin, forward_dir * 300);
    self.var_6fdd2f80be44e1bf utility::function_7c10ea82c1e305b8("sound", "impact");

    line(self.var_6fdd2f80be44e1bf.origin, self.var_6fdd2f80be44e1bf.origin + forward_dir * 30, (1, 0, 0), 1, 1, 500);

    wait 0.1;
  }
}

function function_2ef5aedf6795c70f() {
  level endon(#"game_ended");
  self endon(#"hash_9d7ab6f4bd2cd89f");
  level endon(#"start_foursquare_game");
  self.var_49963d62e2c4c339 = 0;
  var_b399577791a5fae4 = utility::getStruct("foursquare_x_pos_future", "targetname");

  while(true) {
    wait 0.5;

    if(!self.var_6fdd2f80be44e1bf.physicsactivated) {
      continue;
    }

    target_origin = self.var_d00b944707343dc9[self.var_d00b944707343dc9.size - 1].origin;

    if(distance(self.var_6fdd2f80be44e1bf.origin, target_origin) < 80) {
      self.var_6fdd2f80be44e1bf setCanDamage(0);
      self.var_6fdd2f80be44e1bf utility::function_7c10ea82c1e305b8("fx", "glow");

      iprintlnbold("<dev string:x1c2>");

      if(isDefined(var_b399577791a5fae4.mdl)) {
        var_b399577791a5fae4.mdl utility::function_7c10ea82c1e305b8("fx", "glow");
      }

      if(distance(self.var_6fdd2f80be44e1bf.origin, target_origin) >= 15) {
        self.var_5e2372975ec6cf70 = undefined;
        var_d23d4e00965d47bb = vectornormalize2(target_origin - self.var_6fdd2f80be44e1bf.origin);
        self.var_6fdd2f80be44e1bf physics_applyimpulse(self.var_6fdd2f80be44e1bf.origin, var_d23d4e00965d47bb * 30);
      } else {
        if(!isDefined(self.var_5e2372975ec6cf70)) {
          self.var_5e2372975ec6cf70 = gettime();
        }

        if(gettime() - self.var_5e2372975ec6cf70 >= 5000) {
          self notify(#"hash_e6eb4c42e25dab2");
          level utility::flag_set("mantis_mq_ball_set");
          level utility::flag_set("ball_set");
          function_4ef47d3c5c627fb6();
          self.var_6fdd2f80be44e1bf physicsstopserver();
          return;
        }
      }

      continue;
    }

    if(isDefined(var_b399577791a5fae4.mdl)) {
      var_b399577791a5fae4.mdl utility::function_7c10ea82c1e305b8("fx", "off");
    }

    if(self.var_49963d62e2c4c339 <= 0) {
      self.var_6fdd2f80be44e1bf utility::function_7c10ea82c1e305b8("fx", "off");
      continue;
    }

    self.var_b7143d458483c18a = gettime();
    self.var_5e2372975ec6cf70 = undefined;
    paths = findpathcustom(self.var_6fdd2f80be44e1bf.origin, target_origin, 1, 1);

    if(!isDefined(paths) || paths.size < 2) {
      continue;
    }

    var_d23d4e00965d47bb = vectornormalize2(paths[1] - self.var_6fdd2f80be44e1bf.origin);
    self.var_6fdd2f80be44e1bf physics_applyimpulse(self.var_6fdd2f80be44e1bf.origin, var_d23d4e00965d47bb * 15);

    iprintlnbold("<dev string:x1db>");

    self.var_6fdd2f80be44e1bf utility::function_7c10ea82c1e305b8("fx", "glow");
    self.var_49963d62e2c4c339--;
  }
}

function function_cbdccce38bb68171() {
  if(self.var_79cd0e3ed91687b9) {
    return;
  }

  position = {
    #vertical_anchor: 1, #horizontal_anchor: 1, #top: 0, #left: 0
  };
  widget_struct = {
    #position: position
  };
  ui::lui_registercallback("zm_piano_puzzle_pressed", &function_33247e9064cc31cf);
  ui::lui_registercallback("zm_piano_puzzle_close", &function_2536b5ae92e975b);
  function_3b1e8c1e2af73127(1, "mantis_piano_step");
  scripted_widgets::create("piano_puzzle", "scripted_widget_piano_puzzle_zm", widget_struct);
  self.var_79cd0e3ed91687b9 = 1;
}

function function_33247e9064cc31cf(value) {
  if(isPlayer(self)) {
    self playRumbleOnEntity("damage_heavy");
  }

  switch (value) {
    case #"hash_31100fbc01bd387c":
      self playSound("evt_mantis_piano_a_low");
      break;
    case #"hash_311012bc01bd3d35":
      self playSound("evt_mantis_piano_b");
      break;
    case #"hash_311011bc01bd3ba2":
      self playSound("evt_mantis_piano_c");
      break;
    case #"hash_31100cbc01bd33c3":
      self playSound("evt_mantis_piano_d");
      break;
    case #"hash_31100bbc01bd3230":
      self playSound("evt_mantis_piano_e");
      break;
    case #"hash_31100ebc01bd36e9":
      self playSound("evt_mantis_piano_f");
      break;
    case #"hash_31100dbc01bd3556":
      self playSound("evt_mantis_piano_g");
      break;
    case #"hash_311018bc01bd46a7":
      self playSound("evt_mantis_piano_a_high");
      break;
    default:
      break;
  }

  if(isDefined(level.var_aaa29ee5b0d966bb)) {
    level.var_aaa29ee5b0d966bb.var_5e78435f8f0387fe[level.var_aaa29ee5b0d966bb.var_5e78435f8f0387fe.size] = value;

    if(level.var_aaa29ee5b0d966bb.var_fc3c9d553af65177.size == level.var_aaa29ee5b0d966bb.var_5e78435f8f0387fe.size) {
      if(arraycompare(level.var_aaa29ee5b0d966bb.var_fc3c9d553af65177, level.var_aaa29ee5b0d966bb.var_5e78435f8f0387fe)) {
        level notify(#"hash_8892174d5dd2be7f", 1, 0);
        level notify(#"hash_819126740120ca8b");
        utility::delaythread(1.5, &zm_vo::function_8c1a12974bd11f01, #"hash_de022110823db3a9", #"bc_flavor_player_positive");
        return;
      }

      level notify(#"hash_8892174d5dd2be7f", 0, 0);
      level.var_aaa29ee5b0d966bb.var_5e78435f8f0387fe = [];
    }
  }
}

function function_2536b5ae92e975b(value) {
  level notify(#"hash_8892174d5dd2be7f", 0, 1);
  var_9902bc90a6febf32 = utility::getStruct("past_piano_pos");
  var_9902bc90a6febf32.interaction.var_92f889baf2287d16 = 0;
}

function function_7a242d6c4c3e8663(var_6b7ddb30cb82d43) {
  ui::function_c2505ff7b7fc55a4("zm_piano_puzzle_pressed", &function_33247e9064cc31cf);
  ui::function_c2505ff7b7fc55a4("zm_piano_puzzle_closed", &function_2536b5ae92e975b);
  self clearsoundsubmix("sat_zm_mantis_play_piano");

  if(var_6b7ddb30cb82d43) {
    thread utility::delaythreadendon(21, undefined, &function_3b1e8c1e2af73127, 0, "mantis_piano_step");
  } else {
    thread utility::delaythreadendon(3, undefined, &function_3b1e8c1e2af73127, 0, "mantis_piano_step");
  }

  scripted_widgets::destroy("piano_puzzle");
  self.var_79cd0e3ed91687b9 = undefined;
  self notify(#"hash_9e8d9fc2115cc662");
}

function function_5cb04c35b2faa393(fx_name, var_674764efc550b2a4, angles) {
  if(!isvector(var_674764efc550b2a4)) {
    origin = var_674764efc550b2a4.origin;
    angles = var_674764efc550b2a4.angles;
  } else {
    origin = var_674764efc550b2a4;

    if(!isDefined(angles)) {
      angles = (0, 0, 0);
    }
  }

  var_117ed16d66ce2022 = spawnscriptable("sat_zm_sat_scriptable_vfx_proxy", origin, angles);
  var_117ed16d66ce2022 utility::function_7c10ea82c1e305b8("base", fx_name);
  return var_117ed16d66ce2022;
}

function function_83fe0d7999ba2745(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped) {
    return;
  }

  level thread function_74991ec3e33ba66();
  level utility::flag_wait("boss_fight_done");
  level val::reset("mantis_boss_fight", "task_logic_activate");

  if(!level val::get("task_logic_activate")) {
    level val::set("task_mq", "task_logic_activate");
  }

  level musicbank_utility::function_5aca66c390aa347d(level.players, #"endigc");
  var_9b0d439715f9b77c = utility::getStruct("mantis_mq_outro", "targetname");
  var_9b0d439715f9b77c scene::play();
  level musicbank_utility::function_4f253fd35ec68cbc(level.players, #"endigc");
  utility::array_thread(level.players, &val::set, "final_vote", "ignoreme", 1);
  var_c17b6de3dca9345b = utility::getStruct("final_teleport_pos_past", "targetname");
  var_f8e901bebcdb4c05 = zm_quest::function_3477750f338de598(var_c17b6de3dca9345b, &"zm_sat_mantis/mission_complete_exfil", undefined, 0);
  utility::array_thread(level.players, &val::reset, "final_vote", "ignoreme");

  if(utility::issharedfuncdefined(#"hash_35a8a38414b22d5", #"enable")) {
    utility::callsharedfunc(#"hash_35a8a38414b22d5", #"enable");
  }

  if(!var_f8e901bebcdb4c05) {
    foreach(player in level.players) {
      level thread namespace_152f7b00a4d40a84::function_cbb08198e7c84adf(var_c17b6de3dca9345b, player);
    }
  }

  var_396cac10056a53f2 = utility::getStruct("future_toy_box", "targetname");
  var_396cac10056a53f2.sbl = utility::spawn_model(var_396cac10056a53f2.script_noteworthy, var_396cac10056a53f2.origin, var_396cac10056a53f2.angles);
  var_396cac10056a53f2.sbl utility::function_7c10ea82c1e305b8("anim", "open");
  var_396cac10056a53f2.sbl utility::function_7c10ea82c1e305b8("fx", "on");
  var_396cac10056a53f2.var_5074535cf36b7782 = function_5cb04c35b2faa393("toybox_complete", var_396cac10056a53f2);
  function_f16a412242d2811c("future_toy_box_clip");
  var_177f4904b7d9bed = utility::getStruct("future_monkey_cymbals_in_box");
  var_177f4904b7d9bed.mdl = utility::spawn_model(var_177f4904b7d9bed.script_noteworthy, var_177f4904b7d9bed.origin, var_177f4904b7d9bed.angles);
  var_177f4904b7d9bed.mdl utility::function_7c10ea82c1e305b8("material", "remove");
  var_3fef63e1d71c19c8 = utility::getStruct("future_maxis_goggles_in_box");
  var_3fef63e1d71c19c8.mdl = utility::spawn_model(var_3fef63e1d71c19c8.script_noteworthy, var_3fef63e1d71c19c8.origin, var_3fef63e1d71c19c8.angles);
  var_3fef63e1d71c19c8.mdl thread start_bobbing(5, 5);
  var_446c83597103a7de = utility::getStruct("future_maxis_headphone_in_box");
  var_446c83597103a7de.mdl = utility::spawn_model(var_446c83597103a7de.script_noteworthy, var_446c83597103a7de.origin, var_446c83597103a7de.angles);
  var_446c83597103a7de.mdl thread start_bobbing(5, 5, 1);
  activateworldevent("we_lgt_toy_box_future");

  if(level.timetravel) {
    foreach(var_937f4f603b0e375b in level.timetravel.var_320fca7b67b6b7d2) {
      if(var_937f4f603b0e375b.name == "past") {
        level.timetravel.timeline = var_937f4f603b0e375b;
        break;
      }
    }
  }

  namespace_24edb5d87524aa7f::function_a2c1c84be2b355cb("past");
  zm_sat_mantis::function_a15e37d395e34804();
  namespace_cace12b3d18a26e6::function_8b15006049502df0(0);
  zm_sat_mantis::function_97f071991b379f23(1);

  if(!var_f8e901bebcdb4c05) {
    var_98ec3e9d40924436 = 0;

    while(!var_98ec3e9d40924436) {
      var_98ec3e9d40924436 = 1;

      foreach(player in level.players) {
        if(player utility::flag("is_in_fasttravel")) {
          var_98ec3e9d40924436 = 0;
        }
      }

      wait 1;
    }

    var_cc15ff689e4f430a = utility::getStruct("reward_spawn_pos", "targetname");
    zm_quest::function_2e003fa13e881f92(var_cc15ff689e4f430a);
  }

  wait 10;
  level thread zm_round_spawning::function_b1aacaee86092345(0, "mantis_boss_fight");
}

function function_d94c34da496fb651() {
  if(!utility::flag("start_boss_fight") && !self.isskipping) {
    namespace_cace12b3d18a26e6::function_8b15006049502df0(1);
    zm_sat_mantis::function_ae0561e420148611();
    zm_sat_mantis::function_97f071991b379f23(0);
  }
}

function function_795457ad2c6f9467() {
  if(!utility::flag("start_boss_fight")) {
    namespace_cace12b3d18a26e6::function_8b15006049502df0(0);
    zm_sat_mantis::function_97f071991b379f23(1);
  }
}

function function_fa609d00b5b66252(b_skipped, var_9aa8051c29247bff) {
  namespace_24edb5d87524aa7f::activate();
}

function function_a5a51281116197be(objweapon, var_ae8d14938d476e16 = 0) {
  if(!(isDefined(objweapon) && isDefined(objweapon.basename)) || !issubstr(objweapon.basename, "sat_ww_mantis_zm")) {
    return false;
  }

  if(var_ae8d14938d476e16 && !namespace_a2016de4d550a293::function_cf3b80f045bee5e6(objweapon)) {
    return false;
  }

  return true;
}

function start_bobbing(n_offset, time, var_1a28649ecaa6b545) {
  level endon(#"game_ended");
  self endon(#"stop_bobbing");
  self endon(#"death");

  if(!isDefined(var_1a28649ecaa6b545)) {
    var_1a28649ecaa6b545 = 0;
  }

  if(isDefined(n_offset)) {
    offset = n_offset;
  } else {
    offset = 8;
  }

  if(var_1a28649ecaa6b545) {
    self.origin += (0, 0, offset);
    offset *= -1;
  }

  if(!isDefined(time)) {
    time = 10;
  }

  wait 0.5;

  while(true) {
    self movez(offset, time, time / 2, time / 2);
    self waittill(#"movedone");
    self movez(offset * -1, time, time / 2, time / 2);
    self waittill(#"movedone");
  }
}

function function_fc6586658f88be77(var_65382c542eb6f6d2, var_b0b3b10c65a30023 = 0) {
  if(!var_65382c542eb6f6d2) {
    return;
  }

  var_890eefee426668e6 = var_65382c542eb6f6d2;

  if(var_b0b3b10c65a30023) {
    var_890eefee426668e6 = utility::function_8ae0ea62537eafc5(var_65382c542eb6f6d2, 100);
  }

  if(var_890eefee426668e6) {
    var_890eefee426668e6 = getrandomnavpoint(var_890eefee426668e6, 50);
  }

  if(!var_890eefee426668e6) {
    return;
  }

  if(isvector(var_890eefee426668e6)) {
    powerups::powerup_drop("full_ammo", var_890eefee426668e6 + (0, 0, 15), undefined, undefined);
  }
}

function function_e7869eb42f086a53(var_af7f4f3591726f3c, var_66e4c9eb282803b6, var_72d3f5110d4aa84, activator, var_d001dfcce661070e, var_20edd4b5d319c149, var_b79a387a34ad558b, var_cf16460c5f637668) {
  level endon(#"game_ended");

  if(!isDefined(var_20edd4b5d319c149)) {
    var_20edd4b5d319c149 = 5;
  }

  if(!isDefined(var_d001dfcce661070e)) {
    var_d001dfcce661070e = 5;
  }

  if(!isDefined(var_b79a387a34ad558b)) {
    var_b79a387a34ad558b = zm_round_logic::function_c00961f92fc28240();
  }

  if(!isDefined(var_cf16460c5f637668)) {
    var_cf16460c5f637668 = 3;
  }

  activator setthreatbiasgroup("zm_mantis_progressing_minigame_threat");
  zm_quest::function_f3521e80c38a757e(var_af7f4f3591726f3c, 1, var_d001dfcce661070e, var_20edd4b5d319c149, "zombie_base");

  foreach(zone in var_66e4c9eb282803b6) {
    zone_spawner::function_2ce7db1d59b307d8(zone);
  }

  zm_quest::function_86c8e7751b4764f0(var_af7f4f3591726f3c, var_af7f4f3591726f3c + "_spawner", 0);
  level thread zm_quest::function_9414c909ca3295c4(var_af7f4f3591726f3c, var_cf16460c5f637668, var_b79a387a34ad558b, 0, undefined, undefined, undefined, undefined, undefined, 1);
  level waittill(var_72d3f5110d4aa84);
  zm_quest::stop_wave_spawner(var_af7f4f3591726f3c, 1);

  foreach(zone in var_66e4c9eb282803b6) {
    zone_spawner::function_8a020f24a3b73c79(zone);
  }

  if(isDefined(activator)) {
    activator setthreatbiasgroup("zm_mantis_player_threat");
  }
}

function function_6358f47b17a2238a(original_pos, targetpos, var_1c509d851cf11331, var_c813105f9c7e6ffc, var_f071a0344c75277a, var_c60105d2445aa45f) {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"delete");
  var_c3cd355859f2710e = ["evt_mantis_soul_charge_spawn", "evt_mantis_soul_charge_lp", "evt_mantis_soul_charge_impact"];
  self.angles = vectortoangles((0, 0, 1));
  waitframe();

  if(issubstr(var_c60105d2445aa45f, "zombie_base")) {
    playFXOnTag(level._effect["zombie_soul_trasition"], self, "tag_origin");
  } else if(issubstr(var_c60105d2445aa45f, "zombie_methone")) {
    playFXOnTag(level._effect["zombie_soul_trasition_dog"], self, "tag_origin");
  } else if(issubstr(var_c60105d2445aa45f, "zombie_mimic")) {
    playFXOnTag(level._effect["zombie_soul_trasition_mimic"], self, "tag_origin");
  } else {
    playFXOnTag(level._effect["zombie_soul_trasition"], self, "tag_origin");
  }

  if(isDefined(var_c3cd355859f2710e) && var_c3cd355859f2710e.size >= 2) {
    self playSound(var_c3cd355859f2710e[0]);
    waitframe();
    self playLoopSound(var_c3cd355859f2710e[1]);
  }

  var_3443665407cf98a6 = 10;

  if(!isDefined(var_403a2c563d4f6df1)) {
    var_403a2c563d4f6df1 = 0.05;
  }

  if(!isDefined(var_45b9225d3dbef0f2)) {
    var_45b9225d3dbef0f2 = 0.05;
  }

  fly_speed = var_3443665407cf98a6;
  angles_blend = 0;
  start_time = gettime();

  if(!isDefined(var_1c509d851cf11331)) {
    var_1c509d851cf11331 = 0.1;
  }

  self movez(30, 2);
  wait 2;

  while(isDefined(targetpos)) {
    if(isent(targetpos)) {
      v_destination = targetpos.origin;
    } else {
      v_destination = targetpos;
    }

    if(gettime() - start_time <= var_1c509d851cf11331) {
      fly_speed = var_3443665407cf98a6 * 0.1;
      var_45b9225d3dbef0f2 = var_403a2c563d4f6df1 * 0.5;
    } else {
      fly_speed = var_3443665407cf98a6;
      var_45b9225d3dbef0f2 = var_403a2c563d4f6df1;
    }

    face_angles = vectortoangles(v_destination - self.origin);
    new_angles = anglelerpquatfrac(self.angles, face_angles, angles_blend);
    self.angles = new_angles;
    self.origin = anglesToForward(self.angles) * fly_speed + self.origin;

    if(angles_blend <= 1) {
      angles_blend += var_45b9225d3dbef0f2;
      angles_blend = clamp(angles_blend, 0, 1);
    }

    dis = distancesquared(v_destination, self.origin);

    if(isDefined(var_c813105f9c7e6ffc)) {
      if(dis <= squared(var_c813105f9c7e6ffc)) {
        break;
      }
    } else if(dis <= squared(100)) {
      break;
    }

    waitframe();
  }

  self notify(#"curve_done");

  if(isDefined(var_c3cd355859f2710e) && var_c3cd355859f2710e.size >= 3) {
    self playSound(var_c3cd355859f2710e[2]);
    waitframe();
    self stoploopsound();
  }

  waitframe();

  if(!isDefined(var_f071a0344c75277a)) {
    var_f071a0344c75277a = 1;
  }

  if(isDefined(self) && var_f071a0344c75277a) {
    self delete();
  }
}

function function_fafaf224bad8c988(part_name) {
  if(!isDefined(self.var_29bf0bc896bca354)) {
    self.var_29bf0bc896bca354 = spawnscriptable("sat_zm_sat_scriptable_mantis_mq_ping", self.origin, self.angles);
    self.var_29bf0bc896bca354 utility::function_7c10ea82c1e305b8("base", part_name);
  }

  return self.var_29bf0bc896bca354;
}

function function_8ba297827d67c95c() {
  if(isDefined(self.var_29bf0bc896bca354)) {
    self.var_29bf0bc896bca354 freescriptable();
  }
}

function function_577268566e7289b3(targetname) {
  clip = utility::getent_or_struct(targetname, "targetname");

  if(isDefined(clip)) {
    if(!isDefined(clip.unresolved_collision_func)) {
      clip.unresolved_collision_func = &movers::unresolved_collision_void;
    }

    clip connectpaths();
    clip hide();
  }
}

function function_f16a412242d2811c(targetname) {
  clip = utility::getent_or_struct(targetname, "targetname");

  if(isDefined(clip)) {
    if(!isDefined(clip.unresolved_collision_func)) {
      clip.unresolved_collision_func = &movers::unresolved_collision_void;
    }

    clip show();
    clip disconnectPaths();
  }
}

function function_e47978231f7567bf() {
  if(!zm_save::function_1dda3554974a999e()) {
    return false;
  }

  step_index = function_56381860c96a8dd9();
  var_c4ae55f82e4886ca = zm_quest::function_73720cdf21c3cfd7(#"mantis_mq", self.var_d502348c16c8d691.ref);

  if(!isDefined(var_c4ae55f82e4886ca)) {
    return false;
  }

  if(step_index < var_c4ae55f82e4886ca) {
    return true;
  }

  return false;
}

function function_c54964758ba89b36() {
  if(function_e47978231f7567bf()) {
    return;
  }

  step_index = function_56381860c96a8dd9();
  zm_quest::function_4eefe6de31f5ddab(#"mantis_mq", self.var_d502348c16c8d691.ref, step_index + 1);
}

function function_56381860c96a8dd9() {
  if(isDefined(self.var_d502348c16c8d691) && isDefined(self.var_d502348c16c8d691.steps)) {
    foreach(index, var_ca114aa12dee1e8e in self.var_d502348c16c8d691.steps) {
      if(self.ref == var_ca114aa12dee1e8e.ref) {
        return index;
      }
    }
  }
}

function function_dd6a862dd4866a2e() {
  devgui::function_9082edeb5db93280("<dev string:x1e6>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1f3>", "<dev string:x1f3>", &function_80d96dc98a99a85);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x202>", "<dev string:x21a>", &function_34ff31afa85a21b3);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x231>", "<dev string:x231>", &start_foursquare_game);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x247>", "<dev string:x247>", &function_3e15fc362e2e4e1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x25c>", "<dev string:x25c>", &function_287c24a4064e3db2);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x273>", "<dev string:x273>", &function_5ffb332377e93258);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x289>", "<dev string:x289>", &function_91333c41fcf08041);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x29d>", "<dev string:x29d>", &function_f985588d062fc6cc);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2b2>", "<dev string:x2b2>", &function_edd9b58321724feb);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2c7>", "<dev string:x2c7>", &function_50eb91766c602466);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2dd>", "<dev string:x2dd>", &function_267fdee9425e40d4);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2f7>", "<dev string:x2f7>", &function_5843a564711cfe6f);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x302>", "<dev string:x302>", &function_648d32df89e6e737);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x314>", "<dev string:x314>", &function_83bc6ea03616b033);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x326>", "<dev string:x326>", &function_e9e2b7de198c75f0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x337>", "<dev string:x337>", &function_6fb49a657024a2bf);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x34d>", "<dev string:x34d>", &function_dc15634d267182c5);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x35d>", "<dev string:x35d>", &function_ad188abd2a941074);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x36d>", "<dev string:x36d>", &function_23d85123df976902);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x382>", "<dev string:x382>", &function_5a5b3f4378306087);
  devgui::function_77df7fe7dd273e10();
}

function function_23d85123df976902() {
  level thread zm_quest::function_841ccde84941aafa([#"hash_90e87ce4145b5ee3", #"hash_9ab977a28ab11c9b"]);
  level utility::flag_set("<dev string:x3a2>");
  wait 2;
  level utility::flag_set("<dev string:x3b7>");
}

function function_5a5b3f4378306087() {
  function_d54ed84a70808738(1);
  iprintlnbold("<dev string:x3cc>");
}

function function_ad188abd2a941074() {
  level.players[0] thread zm_vo::function_8c1a12974bd11f01(#"pick_up_chalk", #"hash_5212ed7ec42f115a");
}

function function_dc15634d267182c5() {
  zm_sat_mantis::function_288672b38940d8b1();
}

function function_e9e2b7de198c75f0() {
  level utility::flag_set("<dev string:x402>");
  level utility::flag_set("<dev string:x421>");
}

function function_6fb49a657024a2bf() {
  level utility::flag_set("<dev string:x421>");
  level thread function_83bc6ea03616b033();
}

function function_83bc6ea03616b033() {
  var_304daba24914ef24 = utility::getStructArray("<dev string:x43e>");

  foreach(var_d0cbe111f90228a4 in var_304daba24914ef24) {
    var_d0cbe111f90228a4.sbl = spawnscriptable(%"sat_zm_sat_scriptable_music_note", var_d0cbe111f90228a4.origin, var_d0cbe111f90228a4.angles);
    var_d0cbe111f90228a4.sbl setscriptablepartstate("<dev string:x44f>", string(var_d0cbe111f90228a4.script_noteworthy));
    activateworldevent("<dev string:x454>" + string(var_d0cbe111f90228a4.script_noteworthy));
  }
}

function function_648d32df89e6e737() {
  var_e154960bdf50a35f = utility::getStruct("<dev string:x466>");
  level.players[0] setOrigin(var_e154960bdf50a35f.origin);
  var_e154960bdf50a35f thread scene::play();
}

function function_5843a564711cfe6f() {
  level.players[0] thread function_70e46aeb1d4397aa();
}

function function_267fdee9425e40d4() {
  var_b3f4db17a9ce9aab = utility::getStruct(level.var_fced6cea364a9934.var_fa795a9c34416db2.target, "<dev string:x476>");
  playFX(level._effect["<dev string:x481>"], var_b3f4db17a9ce9aab.origin);
}

function function_edd9b58321724feb() {
  var_4331e43ebb80120e = zm_quest::function_cfc1e3884ae813ac(level.players[0].origin, level.players[0].origin + (0, 0, 15), %"hash_48e6e1f630396901");
  utility::delaythread(1, &function_47af575f3c8d2ff7, var_4331e43ebb80120e);
}

function function_f985588d062fc6cc() {
  var_9b0d439715f9b77c = utility::getStruct("<dev string:x493>", "<dev string:x476>");

  if(isDefined(var_9b0d439715f9b77c)) {
    namespace_cace12b3d18a26e6::function_a1ec0ac5f4056638();
    zm_sat_mantis::function_ae0561e420148611();
    level musicbank_utility::function_5aca66c390aa347d(level.players, #"endigc");
    var_9b0d439715f9b77c scene::play();
    level musicbank_utility::function_4f253fd35ec68cbc(level.players, #"endigc");
    zm_sat_mantis::function_a15e37d395e34804();
    namespace_cace12b3d18a26e6::function_8c47fd1ce0207927();
  }
}

function function_91333c41fcf08041() {
  var_8129256dac77833 = utility::getStruct("<dev string:x4a3>", "<dev string:x476>");
  var_8129256dac77833 thread function_38fbefe3cbd41ad7("<dev string:x4b4>");
  level utility::flag_clear("<dev string:x4be>");
  level thread namespace_6f62bde560f47748::function_91333c41fcf08041();
}

function function_80d96dc98a99a85() {
  zm_quest::function_b57dfe9625966b0b(#"music_box", 0, #"firewood", 1, 1);
}

function function_3e15fc362e2e4e1() {
  var_918c868d2749723d = utility::getStruct("<dev string:x4d5>", "<dev string:x476>");
  var_918c868d2749723d thread function_38fbefe3cbd41ad7("<dev string:x4e7>");
  level utility::flag_clear("<dev string:x4be>");
  namespace_3424894d82205bda::function_3e15fc362e2e4e1();
}

function function_34ff31afa85a21b3() {
  var_ebd97038913c6368 = utility::getStruct("<dev string:x4f2>", "<dev string:x476>");
  function_5cb04c35b2faa393("<dev string:x504>", var_ebd97038913c6368);
}

function start_foursquare_game() {
  if(!isDefined(level.var_b49919ece4547e3e)) {
    level.var_b49919ece4547e3e = spawnStruct();
  }

  if(!isDefined(level.var_b49919ece4547e3e.var_fa795a9c34416db2)) {
    level.var_b49919ece4547e3e.var_fa795a9c34416db2 = utility::getStruct("<dev string:x4d5>", "<dev string:x476>");
  }

  if(!isDefined(level.var_b49919ece4547e3e.var_d7471cf7f600bf44)) {
    level.var_b49919ece4547e3e.var_d7471cf7f600bf44 = utility::getStruct("<dev string:x50f>", "<dev string:x476>");
  }

  var_d7471cf7f600bf44 = utility::getStruct("<dev string:x50f>", "<dev string:x476>");
  level.var_b49919ece4547e3e.var_6fdd2f80be44e1bf = utility::spawn_model(var_d7471cf7f600bf44.script_noteworthy, var_d7471cf7f600bf44.origin, var_d7471cf7f600bf44.angles);
  level.var_b49919ece4547e3e.var_6fdd2f80be44e1bf notsolid();
  var_d04878becc8d2dbc = utility::spawn_model("<dev string:x524>", var_d7471cf7f600bf44.origin, var_d7471cf7f600bf44.angles);
  var_d04878becc8d2dbc linkTo(level.var_b49919ece4547e3e.var_6fdd2f80be44e1bf);
  var_d04878becc8d2dbc setCanDamage(1);
  var_d04878becc8d2dbc thread namespace_3424894d82205bda::function_b46bf153100093c4();
  level.var_b49919ece4547e3e.var_6fdd2f80be44e1bf thread namespace_3424894d82205bda::function_ebbb44d244ca0531();
}

function function_5ffb332377e93258() {
  var_4a47a6b485d3d87e = utility::getStruct("<dev string:x541>", "<dev string:x476>");
  var_4a47a6b485d3d87e thread function_38fbefe3cbd41ad7("<dev string:x554>");
  level utility::flag_clear("<dev string:x4be>");
  namespace_6f8905547d0e74ed::function_5ffb332377e93258();
}

function function_287c24a4064e3db2() {
  namespace_6f8905547d0e74ed::function_287c24a4064e3db2(level.players[0]);
  level.players[0] setOrigin(level.var_7837ac835106c029.var_fa795a9c34416db2.origin);
}

# /