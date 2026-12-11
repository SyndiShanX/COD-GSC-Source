/***********************************************
 * Decompiled by ATE47 and Edited by SyndiShanX
 * Script: zm\zm_office.gsc
***********************************************/

#include scripts\zm_common\util\ai_nova_crawler_util;
#include scripts\zm\zm_office_ee_delusional_dempsey;
#include scripts\zm\zm_office_groom_lake_quest;
#include scripts\zm\zm_office_vo_hooks;
#include scripts\zm\zm_office_magicbox_screens;
#include scripts\core_common\array_shared;
#include scripts\core_common\clientfield_shared;
#include scripts\core_common\exploder_shared;
#include scripts\core_common\flag_shared;
#include scripts\core_common\laststand_shared;
#include scripts\core_common\scene_shared;
#include scripts\core_common\struct;
#include scripts\core_common\trigger_shared;
#include scripts\core_common\util_shared;
#include scripts\core_common\values_shared;
#include scripts\zm\weapons\zm_weap_cymbal_monkey;
#include scripts\zm\weapons\zm_weap_flamethrower;
#include scripts\zm\weapons\zm_weap_gravityspikes;
#include scripts\zm\weapons\zm_weap_katana;
#include scripts\zm\weapons\zm_weap_minigun;
#include scripts\zm\weapons\zm_weap_riotshield;
#include scripts\zm\zm_office_cleanup;
#include scripts\zm\zm_office_defcon;
#include scripts\zm\zm_office_elevators;
#include scripts\zm\zm_office_floors;
#include scripts\zm\zm_office_fx;
#include scripts\zm\zm_office_gamemodes;
#include scripts\zm\zm_office_sound;
#include scripts\zm\zm_office_special_rounds;
#include scripts\zm\zm_office_teleporters;
#include scripts\zm\zm_office_traps;
#include scripts\zm\zm_office_trials;
#include scripts\zm\zm_office_trophies;
#include scripts\zm\zm_office_ww_quest;
#include scripts\zm\zm_office_zones;
#include scripts\zm_common\bgbs\zm_bgb_nowhere_but_there;
#include scripts\zm_common\callbacks;
#include scripts\zm_common\load;
#include scripts\zm_common\util\ai_dog_util;
#include scripts\zm_common\zm;
#include scripts\zm_common\zm_audio;
#include scripts\zm_common\zm_characters;
#include scripts\zm_common\zm_customgame;
#include scripts\zm_common\zm_devgui;
#include scripts\zm_common\zm_hud;
#include scripts\zm_common\zm_loadout;
#include scripts\zm_common\zm_magicbox;
#include scripts\zm_common\zm_pack_a_punch;
#include scripts\zm_common\zm_pack_a_punch_util;
#include scripts\zm_common\zm_power;
#include scripts\zm_common\zm_sq;
#include scripts\zm_common\zm_trial;
#include scripts\zm_common\zm_ui_inventory;
#include scripts\zm_common\zm_utility;
#include scripts\zm_common\zm_vo;
#include scripts\zm_common\zm_wallbuy;
#include scripts\zm_common\zm_weapons;
#include scripts\zm_common\zm_zonemgr;

#namespace zm_office;

autoexec opt_in() {
  level.aat_in_use = 1;
  level.bgb_in_use = 1;
  level.bgb_machine_count = 2;
  level.random_pandora_box_start = 1;
  level.pack_a_punch_camo_index = 161;
  level.pack_a_punch_camo_index_number_variants = 5;
}

event_handler[level_init] main(eventstruct) {
  setclearanceceiling(17);
  level._uses_default_wallbuy_fx = 1;
  level._uses_sticky_grenades = 1;
  level._uses_taser_knuckles = 1;
  zm::init_fx();
  clientfield::register("clientuimodel", "player_lives", 1, 2, "int");
  clientfield::register("world", "flicker_function_controller", 1, 1, "int");
  clientfield::register("world", "flicker_function_controller_persistant", 1, 1, "int");
  level._effect[#"headshot"] = "zombie/fx_bul_flesh_head_fatal_zmb";
  level._effect[#"headshot_nochunks"] = "zombie/fx_bul_flesh_head_nochunks_zmb";
  level._effect[#"bloodspurt"] = "zombie/fx_bul_flesh_neck_spurt_zmb";
  level._effect[#"animscript_gib_fx"] = "zombie/fx_blood_torso_explo_zmb";
  level._effect[#"animscript_gibtrail_fx"] = "blood/fx_blood_gib_limb_trail";
  level._effect[#"switch_sparks"] = "electric/fx8_sparks_burst_dir_sm_orange_os";
  level.var_c1013f84 = 1;
  level._no_vending_machine_auto_collision = 1;
  level.default_start_location = "start_room";
  level.default_game_mode = "zclassic";
  level.disableclassselection = 0;
  level.var_22fda912 = &function_9f50079d;
  level.zombiemode_offhand_weapon_give_override = &offhand_weapon_give_override;
  level.var_d0ab70a2 = #"hash_2ed6ad41883dc026";
  level._allow_melee_weapon_switching = 1;
  level.zombiemode_reusing_pack_a_punch = 1;
  level.var_161cb00c = 1;
  level.var_ef785c4c = 0;
  level.pack_a_punch.custom_power_think = &zm_office_teleporters::function_9b917fd5;
  zm_pap_util::set_interaction_height(28);
  zm_pap_util::function_11fdb083(16);

  if(zm_utility::is_standard()) {
    var_6811b7e = struct::get_array("perk_vapor_altar");

    foreach(s_perk_machine in var_6811b7e) {
      s_perk_machine.power_source_index = -1;
    }
  }

  load::main();
  level.zones = [];
  level.zone_manager_init_func = &zm_office_zones::zone_init;
  init_zones[0] = "conference_level1";
  level thread zm_zonemgr::manage_zones(init_zones);
  level.random_pandora_box_start = 1;
  level.start_chest_name = "level3_chest1";
  level.open_chest_location = [];
  level.open_chest_location[0] = "level1_chest1";
  level.open_chest_location[1] = "level1_chest2";
  level.open_chest_location[2] = "level1_chest3";
  level.open_chest_location[3] = "level2_chest1";
  level.open_chest_location[4] = "level2_chest2";
  level.open_chest_location[5] = "level2_chest3";
  level.open_chest_location[6] = "level3_chest1";
  level.open_chest_location[7] = "level3_chest2";
  level.open_chest_location[8] = "level3_chest3";

  if(zm_utility::is_trials()) {
    level._zombiemode_custom_box_move_logic = &function_31085f45;
  }

  level thread sndfunctions();
  level thread metal_detectors();
  level thread zm_office_zones::init();
  level thread zm_office_floors::init();
  level thread zm_office_fx::init();
  level thread zm_office_elevators::init();
  level thread wait_for_power();
  level thread zm_office_traps::init();
  level thread zm_office_cleanup::init();
  level thread zm_office_special_rounds::init();
  level thread zm_office_groom_lake_quest::init();
  level thread zm_office_magicbox_screens::init();
  level thread zm_office_defcon::pentagon_packapunch_init();
  level thread zm_office_ww_quest::init();
  level thread zm_office_ee_delusional_dempsey::init();
  level thread zm_office_vo_hooks::init();
  level thread zm_office_sound::main();

  if(!zm_trial::is_trial_mode()) {
    level thread zm_office_trophies::init();
  }

  if(zm_utility::is_classic()) {
    level thread play_starting_vox();
  }

  level thread function_7437db04();

  level thread office_devgui();

  level thread registergondola_moving_watcher();
  level thread function_8aea12();
  level thread function_785cadc4();
  zm_sq::register(#"main_quest", #"step1", #"main_quest_step1", &main_quest_step1_setup, &main_quest_step1_cleanup, 1);
  zm_sq::start(#"main_quest");
  zm_custom::earing(undefined, undefined, &function_c8ce0a17, &function_e5086229);

  if(zm_custom::function_901b751c(#"zmenhancedstate") == 2) {
    level flag::set(#"hash_2a1fc2e349c48462");
  }

  level.registerquest_key_pickup_explode = &registerquest_key_pickup_explode;
  level.var_eeb98313 = &function_eeb98313;
  level.valid_poi_max_radius = 200;
}

main_quest_step1_setup(var_5ea5c94d) {
  if(!var_5ea5c94d) {
    scene::add_scene_func("cin_zm_office_outro", &function_a8b0b884, "play");
    scene::add_scene_func("cin_zm_office_outro", &function_335eca01, "done");
    scene::add_scene_func("cin_zm_office_outro", &function_335eca01, "stop");
    callback::on_round_begin(&outro_watcher);
    level waittill(#"main_quest_complete");
  }
}

main_quest_step1_cleanup(var_5ea5c94d, ended_early) {
  level thread scene::play("cin_zm_office_outro");
  callback::function_50fdac80(&outro_watcher);
}

function_7437db04() {
  if(getdvarint(#"splitscreen_playercount", 1) > 2) {
    var_43148fe7 = array("p8_fxanim_gp_wire_sparking_xlong_thick_bundle", "p8_fxanim_gp_wire_sparking_ground_01_bundle", "p8_fxanim_gp_wire_sparking_xsml_bundle");
    var_fa5ebd9 = array("p8_zm_off_caution_tape_f", "p8_zm_off_caution_tape_a", "p8_zm_off_caution_tape_b");
    a_script_models = getEntArray("script_model", "classname");

    foreach(str_model in var_fa5ebd9) {
      foreach(e_model in a_script_models) {
        if(e_model.model === str_model) {
          e_model delete();
        }
      }
    }

    wait 0.5;

    foreach(str_scene in var_43148fe7) {
      scene::stop(str_scene, 1);
    }
  }
}

function_c8ce0a17(var_404e4288, var_8dd554ee) {
  level flag::set(#"disable_special_rounds");
  ai = zm_office_special_rounds::function_dd836251();

  if(isDefined(ai)) {
    level.zombie_total--;
  }

  return true;
}

function_e5086229(var_404e4288, var_8dd554ee) {
  level flag::set(#"disable_special_rounds");
  ai = zombie_dog_util::function_62db7b1c(1);

  if(isDefined(ai)) {
    level.zombie_total--;
  }

  return true;
}

registergondola_moving_watcher() {
  level clientfield::set("flicker_function_controller", 1);
  level clientfield::set("flicker_function_controller_persistant", 1);
  level._effect[#"zombie_light_board"] = #"hash_e1d8f427f2f23c6";
  level.var_6579276 = level._effect[#"zombie_light_board"];
  var_4ef1324a = getEntArray("yellow_conf_screen_part", "script_noteworthy");
  var_4d8e3426 = getEnt("fx_light_origin", "script_noteworthy");
  var_4d8e3426.fx_ent = util::spawn_model("tag_origin", var_4d8e3426.origin);
  var_4d8e3426.fx_ent.angles = var_4d8e3426.angles;
  var_4d8e3426.var_72873bf = playFXOnTag(level.var_6579276, var_4d8e3426.fx_ent, "tag_origin");
  var_4d8e3426.var_72873bf linkTo(var_4ef1324a[0]);
  level waittill(#"hash_2124984d1ece329c");
  exploder::exploder("fxexp_script_power_on");
  level waittill(#"hash_21249b4d1ece37b5");
  exploder::exploder("fxexp_script_power_off");
  wait 2.5;
  var_4d8e3426.var_72873bf hide();
}

function_8aea12() {
  var_c6025348 = getEntArray("lab_light_spinning_off", "script_noteworthy");
  var_a8947e7c = getEntArray("lab_light_spinning_on", "script_noteworthy");
  wait 1;

  foreach(light in var_a8947e7c) {
    light hide();
  }

  level waittill(#"hash_2124984d1ece329c");

  foreach(light in var_a8947e7c) {
    light show();
  }

  foreach(light in var_c6025348) {
    light hide();
  }

  exploder::stop_exploder("fxexp_script_lgt_lab_spinning");
  exploder::exploder("fxexp_script_lgt_lab_spinning");
}

function_31085f45() {
  if(level.chest_moves > 1) {
    zm_magicbox::default_box_move_logic();
    return;
  }

  level.chests = array::randomize(level.chests);

  for(i = 0; i < level.chests.size; i++) {
    if(level.chests[i].script_noteworthy == "level1_chest1" || level.chests[i].script_noteworthy == "level1_chest2" || level.chests[i].script_noteworthy == "level1_chest3" || level.chests[i].script_noteworthy == "level2_chest3") {
      level.chest_index = i;
      break;
    }
  }
}

function_785cadc4() {
  level.var_678333a6 = #"maps/zm_office/fx8_barrier_buy_zmb";
  level._effect[#"chest_light"] = #"hash_1e8cb303d3103833";
  level._effect[#"chest_light_closed"] = #"hash_602f075818a2fb2e";
  level._effect[#"hash_2ff87d61167ea531"] = #"hash_1eb426cfbfef7486";
  level._effect[#"hash_4048cb4967032c4a"] = #"hash_7e272f1a9f143051";
  level._effect[#"lght_marker"] = #"hash_7dec2fde8393c0f4";
  level._effect[#"lght_marker_flare"] = #"maps/zm_office/fx8_barrier_buy_zmb";
  level._effect[#"poltergeist_magicbox"] = #"maps/zm_office/fx8_barrier_buy_zmb";
}

function_9f50079d() {
  zm_loadout::register_tactical_grenade_for_level(#"zhield_riot_dw", 1);
}

offhand_weapon_give_override(str_weapon) {
  self endon(#"death");

  if(zm_loadout::is_tactical_grenade(str_weapon) && isDefined(self zm_loadout::get_player_tactical_grenade()) && !self zm_loadout::is_player_tactical_grenade(str_weapon)) {
    self setweaponammoclip(self zm_loadout::get_player_tactical_grenade(), 0);
    self takeweapon(self zm_loadout::get_player_tactical_grenade());
  }

  return false;
}

wait_for_power() {
  level thread function_cbc7dc41();
  level thread function_65642571();
  level thread zm_office_teleporters::teleporter_init();
  level flag::wait_till("power_on");
  level thread zm_office_teleporters::function_ea199c46();
  util::wait_network_frame();
  level notify(#"hash_2124984d1ece329c");
  util::wait_network_frame();
  level notify(#"hash_21249b4d1ece37b5");
  level util::clientnotify("poa");
}

sndfunctions() {
  if(zm_utility::is_standard()) {
    level.zmannouncerprefix = "rush";
  } else {
    level.zmannouncerprefix = "zmba";
  }

  zm_utility::add_sound("zmb_heavy_door_open", "zmb_heavy_door_open");
  level thread setupmusic();
  level thread custom_add_vox();
  level thread setup_personality_character_exerts();
}

custom_add_vox() {
  zm_audio::loadplayervoicecategories(#"gamedata/audio/zm/zm_common_vox.csv");
  zm_audio::loadplayervoicecategories(#"gamedata/audio/zm/zm_story1_vox.csv");
  zm_audio::loadplayervoicecategories(#"gamedata/audio/zm/zm_office_vox.csv");
}

setup_personality_character_exerts() {
  level.exert_sounds[5][#"hitmed"] = "vox_plr_5_exert_pain";
  level.exert_sounds[6][#"hitmed"] = "vox_plr_6_exert_pain";
  level.exert_sounds[7][#"hitmed"] = "vox_plr_7_exert_pain";
  level.exert_sounds[8][#"hitmed"] = "vox_plr_8_exert_pain";
  level.exert_sounds[5][#"hitlrg"] = "vox_plr_5_exert_pain";
  level.exert_sounds[6][#"hitlrg"] = "vox_plr_6_exert_pain";
  level.exert_sounds[7][#"hitlrg"] = "vox_plr_6_exert_pain";
  level.exert_sounds[8][#"hitlrg"] = "vox_plr_7_exert_pain";
  level.exert_sounds[5][#"drowning"] = "vox_plr_5_exert_underwater_air_low";
  level.exert_sounds[6][#"drowning"] = "vox_plr_6_exert_underwater_air_low";
  level.exert_sounds[7][#"drowning"] = "vox_plr_7_exert_underwater_air_low";
  level.exert_sounds[8][#"drowning"] = "vox_plr_8_exert_underwater_air_low";
  level.exert_sounds[5][#"cough"] = "vox_plr_5_exert_gas_cough";
  level.exert_sounds[6][#"cough"] = "vox_plr_6_exert_gas_cough";
  level.exert_sounds[7][#"cough"] = "vox_plr_7_exert_gas_cough";
  level.exert_sounds[8][#"cough"] = "vox_plr_8_exert_gas_cough";
  level.exert_sounds[5][#"underwater_emerge"] = "vox_plr_5_exert_underwater_emerge_breath";
  level.exert_sounds[6][#"underwater_emerge"] = "vox_plr_6_exert_underwater_emerge_breath";
  level.exert_sounds[7][#"underwater_emerge"] = "vox_plr_7_exert_underwater_emerge_breath";
  level.exert_sounds[8][#"underwater_emerge"] = "vox_plr_8_exert_underwater_emerge_breath";
  level.exert_sounds[5][#"underwater_gasp"] = "vox_plr_5_exert_underwater_emerge_gasp";
  level.exert_sounds[6][#"underwater_gasp"] = "vox_plr_6_exert_underwater_emerge_gasp";
  level.exert_sounds[7][#"underwater_gasp"] = "vox_plr_7_exert_underwater_emerge_gasp";
  level.exert_sounds[8][#"underwater_gasp"] = "vox_plr_8_exert_underwater_emerge_gasp";
}

metal_detectors() {
  trigger1 = getEnt("metal_detector", "targetname");
  trigger2 = getEnt("metal_detector_2", "targetname");
  level thread function_4a3d7c9e(trigger1);
  level thread function_4a3d7c9e(trigger2);
}

function_4a3d7c9e(trigger) {
  while(true) {
    s_result = trigger trigger::wait_till();

    if(!isDefined(s_result.who)) {
      continue;
    }

    if(!isPlayer(s_result.who)) {
      continue;
    }

    e_player = s_result.who;

    if(!(isDefined(e_player.var_4eee81de) && e_player.var_4eee81de)) {
      e_player.var_4eee81de = 1;
      trigger playSound(#"evt_metal_detector");
      e_player thread function_f9229e0c(trigger);
      wait 2;
    }
  }
}

function_f9229e0c(e_trigger) {
  self endon(#"death");

  while(self istouching(e_trigger)) {
    wait 0.1;
  }

  self.var_4eee81de = 0;
}

setupmusic() {
  zm_audio::musicstate_create("round_start", 3, "office_roundstart_1", "office_roundstart_2", "office_roundstart_3");
  zm_audio::musicstate_create("round_start_first", 3, "office_roundstart_1");
  zm_audio::musicstate_create("round_end", 3, "office_roundend_1", "office_roundend_2", "office_roundend_3");
  zm_audio::musicstate_create("game_over", 5, "office_death");
  zm_audio::musicstate_create("round_start_special", 3, "round_start_special");
  zm_audio::musicstate_create("round_end_special", 3, "round_end_special");
  zm_audio::musicstate_create("ee_song", 4, "office_ee_song");
  zm_audio::musicstate_create("ee_song_2", 4, "office_ee_song_2");
}

play_starting_vox() {
  level flag::wait_till("start_zombie_round_logic");
  wait 6;
  level thread zm_office_vo_hooks::play_pentagon_announcer_vox(#"hash_4728c591d3ef4bea");
}

function_cbc7dc41() {
  poweroffscreens = getEntArray("power_off_tv_screens", "targetname");
  var_458dae44 = getEntArray("power_on_tv_screens", "targetname");
  var_828004fa = getEntArray("power_on_screens_glitch", "targetname");

  foreach(screen in var_458dae44) {
    screen hide();
  }

  foreach(screen in var_828004fa) {
    screen hide();
  }

  level waittill(#"hash_21249b4d1ece37b5");

  foreach(screen in poweroffscreens) {
    screen hide();
  }

  foreach(screen in var_458dae44) {
    screen show();
  }

  while(true) {
    foreach(screen in var_458dae44) {
      screen show();
    }

    wait 1 + randomfloat(5);

    foreach(screen in var_458dae44) {
      screen hide();
    }

    foreach(screen in var_828004fa) {
      screen show();
    }

    wait randomfloat(1);

    foreach(screen in var_828004fa) {
      screen hide();
    }

    foreach(screen in var_458dae44) {
      screen show();
    }
  }
}

function_65642571() {
  var_5314ba3e = getEntArray("monitor_feed_v2", "targetname");

  foreach(monitor in var_5314ba3e) {
    monitor hide();
  }

  level waittill(#"hash_21249b4d1ece37b5");

  foreach(monitor in var_5314ba3e) {
    monitor show();
  }
}

outro_watcher() {
  if(level.round_number == 150) {
    level notify(#"main_quest_complete");
  }
}

function_a8b0b884() {
  a_ai_zombies = getaiarray();

  foreach(ai in a_ai_zombies) {
    if(isalive(ai)) {
      util::stop_magic_bullet_shield(ai);
      ai.allowdeath = 1;
      ai kill();
    }
  }

  foreach(e_player in level.activeplayers) {
    e_player val::set(#"outro_scene", "freezecontrols", 1);
  }

  zm_vo::function_3c173d37();
  level flag::clear("spawn_zombies");
}

function_335eca01() {
  a_s_start_pos = struct::get_array("initial_spawn_points");

  for(i = 0; i < level.activeplayers.size; i++) {
    level.activeplayers[i] setOrigin(a_s_start_pos[i].origin);
    level.activeplayers[i] setplayerangles(a_s_start_pos[i].angles);
    level.activeplayers[i] val::set(#"outro_scene", "freezecontrols", 0);
  }

  wait 5;
  level flag::set("spawn_zombies");
}

registerquest_key_pickup_explode(e_player) {
  if(e_player != self && e_player laststand::player_is_in_laststand() && !(isDefined(e_player.var_16735873) && e_player.var_16735873) && !zm_office_floors::function_ee59e344(e_player)) {
    return true;
  }

  return false;
}

function_eeb98313(a_s_respawn_points) {
  var_5f7e6059 = [];
  var_c0a091bc = zm_office_floors::function_2fe0c64e(self.var_ca944973);

  if(isDefined(var_c0a091bc)) {
    foreach(s_point in a_s_respawn_points) {
      var_3193076f = zm_office_floors::function_2fe0c64e(s_point.origin);

      if(var_3193076f === var_c0a091bc) {
        if(!isDefined(var_5f7e6059)) {
          var_5f7e6059 = [];
        } else if(!isarray(var_5f7e6059)) {
          var_5f7e6059 = array(var_5f7e6059);
        }

        var_5f7e6059[var_5f7e6059.size] = s_point;
      }
    }

    return var_5f7e6059;
  }

  return a_s_respawn_points;
}

office_devgui() {
  adddebugcommand("<dev string:x38>");
  adddebugcommand("<dev string:x8b>");
  adddebugcommand("<dev string:xe5>");
  adddebugcommand("<dev string:x14f>");

  while(true) {
    waitframe(1);
    str_command = getdvarstring(#"zm_office_devgui_cmd", "<dev string:x1a9>");

    switch (str_command) {
      case #"go_defcon5":
        level thread zm_office_defcon::function_d2f6cecb();
        break;
      case #"hash_721e1a59dcdbed92":
        zm_office_groom_lake_quest::function_5642f347();
        break;
      case #"hash_3b41cd4492082280":
        zm_office_groom_lake_quest::function_f33d3ab5();
        break;
      case #"enable_ww_crate":
        level.s_ww_quest_reward zm_office_ww_quest::function_68f68bb4();
        break;
    }

    setDvar(#"zm_office_devgui_cmd", "<dev string:x1a9>");
  }
}