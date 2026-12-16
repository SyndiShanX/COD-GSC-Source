/********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_quest_pap.gsc
********************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\zm\systems\zm_fasttravel.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\pack_a_punch.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\doorbuy.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7ebf3468c1644f46;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\loot\common_item;

#namespace namespace_704560e808b959da;

function init() {
  if(!(isusingmatchrulesdata() && getmatchrulesdata("zmData", "papQuest"))) {
    return;
  }

  logstring("zm_quest_initialize start");
  function_9bc1265b1ebf0aaf();
  level.var_5a5d8193365abd09 = [];
  level utility::flag_wait("zm_quest_initialized");
  level utility::flag_wait("zm_sat_ruby_quest_pap_cs_completed");
  logstring("zm_quest_initialize flag_wait Complete");
  level.pap_quest = zm_quest::get_quest(#"ruby_pap");
  level.pap_quest.var_b4defd80335ee36e = 0;
  zm_quest::register_quest_step(#"ruby_pap", #"reach_observatory", &function_6bdd7c5b623befd0, &function_f237fc5ca2ff9789);
  zm_quest::register_quest_step(#"ruby_pap", #"head_to_power_station", &function_abe40d1cb9ba12b7, &function_3e97cfd365ddf9f6);
  zm_quest::register_quest_step(#"ruby_pap", #"hash_7e5df252f2978add", &function_9cface0930f8cea6, &function_797af6526caec313);
  zm_quest::register_quest_step(#"ruby_pap", #"repair_device", &function_3048dd118e01ceb4, &function_51cc9d48c7e90ead);
  zm_quest::register_quest_step(#"ruby_pap", #"holdout_fight_start", &function_d61d011e32deeba5, &function_8ab67a3c283a1ea0);
  zm_quest::register_quest_step(#"ruby_pap", #"ending", &function_8e49baf5d7cfb38f, &cleanup_ending);
  utility::registersharedfunc(#"zm_quest", #"hash_9b839bc2ba7777ff", &function_374f7d357f13d4ed);
  level utility::flag_wait("begin_round_logic");
  level thread zm_quest::start_quest(#"ruby_pap");

  if(!utility::flag("ruby_papq_complete")) {
    level val::set("trial_ruby_pap", "task_logic_activate", 0);
  }

  logstring("zm_quest_initialize start_quest");
  function_c52d78f1e65f149f();
  function_23bb58bee629a1cb();
  level thread function_37b1be0dcede9301();

  level thread function_9182446f96cfc313();
}

function function_9bc1265b1ebf0aaf() {
  utility::add_fx("mq_blast", "vfx_t10_gameplay_zm_device_blast_clean");
  utility::add_fx("power_station_spark", "vfx_t10_levels_zm_quartz_machine_amp_zombie_hit_elec_spark_set");
  utility::add_fx("pap_move_in", "vfx_t10_levels_zm_opal_pap_move_land");
  utility::add_fx("pap_move_away", "vfx_t10_levels_zm_opal_pap_move_away");
  level._effect["cooldown_smoke"] = loadfxasset("vfx_sat_core_vehicle_dmg_pgb_prop_smoke_med");
}

function private function_6bdd7c5b623befd0(b_skipped, var_97787b06ac7d7c0f) {
  var_cfe58a2b73b6dfbd = zm_quest::function_73720cdf21c3cfd7(#"ruby_pap", #"piece_1");

  if(var_cfe58a2b73b6dfbd) {
    zm_quest::function_b57dfe9625966b0b(#"ruby_pap", 0, #"piece_1", 1);
    level.pap_quest.var_b4defd80335ee36e++;
    level utility::flag_set("papq_have_piece_1");
  }

  var_cfe5872b73b6d924 = zm_quest::function_73720cdf21c3cfd7(#"ruby_pap", #"piece_2");

  if(var_cfe5872b73b6d924) {
    zm_quest::function_b57dfe9625966b0b(#"ruby_pap", 0, #"piece_2", 1);
    level.pap_quest.var_b4defd80335ee36e++;
    level utility::flag_set("papq_have_piece_2");
  }

  function_10759c1a7b9ac76a();
  var_958fa10beff3ac20 = utility::getStructArray("pap_path_a", "targetname");
  var_90710a3299577935 = utility::getStructArray("pap_path_b", "targetname");
  var_e54bde9d4a4b06f = arraycombine(var_958fa10beff3ac20, var_90710a3299577935);
  level thread function_ec00029c19cbcb83(var_e54bde9d4a4b06f);
  level utility::flag_wait_any("papq_near_telescope", "papq_player_reach_observatory");
  function_bc09e387bd9ef978();
}

function private function_f237fc5ca2ff9789(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("papq_near_telescope");
    level utility::flag_set("papq_player_reach_observatory");
  }

  function_bc09e387bd9ef978();
}

function private function_10759c1a7b9ac76a() {
  level utility::flag_wait("scriptables_ready");
  s_loc = utility::getStruct("papq_power_device_interact", "script_noteworthy");
  level.var_5a7d30d3f1a656e5 = zm_quest::function_91f9590e98d57ff6(s_loc.origin, &function_3cec73edd9edbb4a, &function_319a395a9a43d43e, "extrasmallnohint");
  var_9855b2c6c0767cdc = getEnt("power_station", "script_noteworthy");
  level.power_station = var_9855b2c6c0767cdc;
  s_loc = utility::getStruct("papq_power_station_interact", "script_noteworthy");
  level.var_194246ad3773f563 = zm_quest::function_91f9590e98d57ff6(s_loc.origin, &function_25cface4a2ea490c, &function_727df7803e790dbc, "extrasmallnohint");
  var_45b96cc128a2c9bf = utility::getStructArray("pap_corpse_1", "targetname");
  var_37c0e4c6b1996465 = randomint(3);
  var_92f3dc731288ca58 = var_45b96cc128a2c9bf[var_37c0e4c6b1996465];
  corpse1 = utility::spawn_model("c_sat_zmb_zombie_male_robed_corpse_1", var_92f3dc731288ca58.origin, var_92f3dc731288ca58.angles);

  if(!level utility::flag("papq_have_piece_1")) {
    var_760bd4d0bea9d8c2 = utility::getStruct(var_92f3dc731288ca58.script_noteworthy, "targetname");
    spawnoptions = common_item::function_bc5ff2958b71a708(var_760bd4d0bea9d8c2.origin, var_760bd4d0bea9d8c2.angles);
    spawnoptions.var_fd47e835523b473f = 1;
    spawnoptions.critical = 1;
    level.var_4c1ad485606cfd7 = common_item::items_spawnitemfromscriptable(%"ruby_pap_component_scriptable", 1, spawnoptions);
  }

  var_c435b489ea1691c0 = utility::getStructArray("pap_corpse_2", "targetname");
  var_af4066532de92324 = randomint(3);
  var_92f3df731288d0f1 = var_c435b489ea1691c0[var_af4066532de92324];
  var_e453162374602ae8 = utility::spawn_model("c_sat_zmb_zombie_male_robed_corpse_3", var_92f3df731288d0f1.origin, var_92f3df731288d0f1.angles);

  if(!level utility::flag("papq_have_piece_2")) {
    var_760bd3d0bea9d68f = utility::getStruct(var_92f3df731288d0f1.script_noteworthy, "targetname");
    spawnoptions = common_item::function_bc5ff2958b71a708(var_760bd3d0bea9d68f.origin, var_760bd3d0bea9d68f.angles);
    spawnoptions.var_fd47e835523b473f = 1;
    spawnoptions.critical = 1;
    level.var_4c1ae485606d20a = common_item::items_spawnitemfromscriptable(%"ruby_pap_component_scriptable_2", 1, spawnoptions);
  }

  level callback::add("quest_item_used", &function_4013629fe1ab7416);
  level utility::flag_set("papq_objects_init_complete");
}

function function_2f895c9137d2534() {
  level endon(#"game_ended");
  level endon(#"open_sesame");
  s_loc = utility::getStruct("reach_observatory_loc", "script_noteworthy");
  function_b3ad0f548ba2607c("reach_observatory", s_loc.origin);

  while(true) {
    a_players = getplayersinradius(s_loc.origin, s_loc.radius, undefined, undefined);

    if(a_players && a_players.size > 0) {
      level utility::flag_set("papq_player_reach_observatory");
      break;
    }

    wait 0.1;
  }
}

function private function_abe40d1cb9ba12b7(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  function_b3ad0f548ba2607c("head_to_power_station", level.var_194246ad3773f563.origin + (0, 0, 24));
  level utility::flag_wait("papq_first_use_power_station");
}

function private function_3e97cfd365ddf9f6(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("papq_first_use_power_station");
  }

  function_bc09e387bd9ef978();
}

function function_3cec73edd9edbb4a(player) {
  if(isDefined(player) && player.interactions_disabled) {
    return;
  }

  if(zm_quest::function_374f7d357f13d4ed() || level utility::flag("actively_repairing_pap_station")) {
    return;
  }

  if(level utility::flag("papq_first_use_power_station")) {
    if(level utility::flag("papq_have_piece_1") && level utility::flag("papq_have_piece_2")) {
      level utility::flag_set("actively_repairing_pap_station");
      params = {
        #var_c606ae2ef145f67e: &"zm_sat_ruby/papq_repairing", #use_object: self, #hold_time: 2.5, #var_d7c6a535c5ff30e1: #"ruby_pap"};
      result = player zm_quest::function_e4eb2d1c1bd8fc4e(params);
      level utility::flag_clear("actively_repairing_pap_station");

      if(result) {
        self freescriptable();
        level utility::flag_set("papq_pieces_are_returned");
        battlechatter_mp::trysaylocalsound(player, #"bc_flavor_player_positive");
      }
    }
  }
}

function function_319a395a9a43d43e(interact, player) {
  if(isDefined(player) && player.interactions_disabled) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(level utility::flag("papq_have_piece_1") && level utility::flag("papq_have_piece_2") && level utility::flag("papq_first_use_power_station")) {
    return {
      #interactable: 1, #icon: "sat_ui_icon_zm_oculus", #buttoncallout: &"zm_sat_ruby/return_pieces", #description: &"zm_sat_ruby/papq_power_desc", #title: &"zm_sat_ruby/papq_power_title", #type: "HINT_BUTTON"};
  }

  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_25cface4a2ea490c(player) {
  if(isDefined(player) && player.interactions_disabled) {
    return;
  }

  if(zm_quest::function_374f7d357f13d4ed()) {
    return;
  }

  if(!level utility::flag("papq_first_use_power_station")) {
    level utility::flag_set("papq_first_use_power_station");
    playsoundatpos(self.origin, "evt_papq_device_turn_on_fail");
    player zm_vo::function_8c1a12974bd11f01(#"hash_7718fcad919caf90", #"bc_flavor_player_negative");
    return;
  }

  if(level utility::flag("papq_second_use_power_station")) {
    if(level utility::flag("papq_in_holdout") || level utility::flag("papq_holdout_failed")) {
      return;
    } else if(!level utility::flag("papq_holdout_failed")) {
      level utility::flag_set("papq_holdout_killoff");
    }

    return;
  }

  if(level utility::flag("papq_pieces_are_returned") && !level utility::flag("papq_holdout_killoff")) {
    level utility::flag_set("papq_second_use_power_station");
    level utility::flag_set("papq_holdout_killoff");
    player zm_vo::function_8c1a12974bd11f01(#"hash_1dd9dd8e8ceaebcc", #"hash_5212ed7ec42f115a");
  }
}

function function_727df7803e790dbc(interact, player) {
  if(isDefined(player) && player.interactions_disabled) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(level utility::flag("papq_have_piece_1") && level utility::flag("papq_have_piece_2") && level utility::flag("papq_first_use_power_station") && !level utility::flag("papq_pieces_are_returned")) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  hintstring_obj = {
    #interactable: 1, #icon: "sat_ui_icon_zm_oculus", #buttoncallout: &"zm_sat_ruby/papq_turn_on_power", #description: &"zm_sat_ruby/papq_power_desc", #title: &"zm_sat_ruby/papq_power_title", #type: "HINT_BUTTON"};

  if(level utility::flag("papq_in_holdout") || level utility::flag("papq_holdout_succeed")) {
    hintstring_obj.type = "HINT_NOBUTTON";
    hintstring_obj.interactable = 0;
  } else if(level utility::flag("papq_holdout_failed")) {
    hintstring_obj.aux_text = &"zm_sat_ruby/papq_power_cooldown";
    hintstring_obj.interactable = 0;
    return hintstring_obj;
  }

  if(!level utility::flag("papq_pieces_are_returned") && level utility::flag("papq_first_use_power_station")) {
    hintstring_obj.aux_text = &"zm_sat_ruby/papq_power_need_fix";
    hintstring_obj.interactable = 0;
    return hintstring_obj;
  }

  return hintstring_obj;
}

function private function_9cface0930f8cea6(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  if(!level utility::flag("papq_have_piece_1")) {
    var_d1df935c862b7d36 = utility::getStruct("papq_piece_1_circle", "script_noteworthy");
    function_b3ad0f548ba2607c("found_pieces_1", var_d1df935c862b7d36.origin, 0);
    var_d1df935c862b7d36 game_utility::questcircle_create("zm_sat_ruby_papq", var_d1df935c862b7d36.origin, var_d1df935c862b7d36.radius);
    var_d1df935c862b7d36 game_utility::questcircle_showtoall();
    level.var_4c1ad485606cfd7 thread function_3c07f2f3711691e4("search_for_pieces_1", "found_pieces_1");
    level thread function_26a4bed5c119ee4e("found_pieces_1", var_d1df935c862b7d36, ["zone_planetarium_hallway_01_active", "zone_planetarium_hallway_02_active", "zone_planetarium_hallway_03_active"]);
  }

  if(!level utility::flag("papq_have_piece_2")) {
    var_d1df925c862b7b03 = utility::getStruct("papq_piece_2_circle", "script_noteworthy");
    function_b3ad0f548ba2607c("found_pieces_2", var_d1df925c862b7b03.origin, 0);
    var_d1df925c862b7b03 game_utility::questcircle_create("zm_sat_ruby_papq", var_d1df925c862b7b03.origin, var_d1df925c862b7b03.radius);
    var_d1df925c862b7b03 game_utility::questcircle_showtoall();
    level.var_4c1ae485606d20a thread function_3c07f2f3711691e4("search_for_pieces_2", "found_pieces_2");
    level thread function_26a4bed5c119ee4e("found_pieces_2", var_d1df925c862b7b03, ["zone_orrery_active", "zone_orrery_upper_floor_active", "zone_orrery_close_to_courtyard_active"]);
  }

  zm_quest::function_9f49b2a045ece8ae(level.pap_quest.var_b4defd80335ee36e, 1, #"ruby_pap", #"hash_7e5df252f2978add");
  level function_bcd6fad129699254();
}

function private function_797af6526caec313(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("papq_have_piece_1");
    level utility::flag_set("papq_have_piece_2");

    if(isDefined(level.var_4c1ad485606cfd7)) {
      level.var_4c1ad485606cfd7 freescriptable();
    }

    if(isDefined(level.var_4c1ae485606d20a)) {
      level.var_4c1ae485606d20a freescriptable();
    }

    function_3ee5d8e12db60f30();
  }

  function_bc09e387bd9ef978();
  level callback::remove("quest_item_used", &function_4013629fe1ab7416);
}

function function_3c07f2f3711691e4(var_430b2250c968430a, var_9b1f620add7c1320) {
  level endon(#"game_ended");
  level endon(#"open_sesame");
  self endon(#"death");
  radiussq = 40000;

  while(true) {
    sphere(self.origin, 64, (1, 0, 0), 0, 180);

    foreach(player in level.players) {
      distancesq = distance2dsquared(self.origin, player.origin);

      if(distancesq <= radiussq) {
        if(var_430b2250c968430a) {
          function_b3ad0f548ba2607c(var_430b2250c968430a, self.origin + (0, 0, 24), 0);
        }

        if(var_9b1f620add7c1320) {
          level utility::flag_set(var_9b1f620add7c1320);
        }

        return;
      }
    }

    wait 0.1;
  }
}

function function_26a4bed5c119ee4e(var_9b1f620add7c1320, var_ed60cf2e0330a70c, var_36d111777242349b) {
  level endon(#"game_ended");
  level endon(#"open_sesame");

  if(!level.var_9f1a99651fbbbe72) {
    level.var_9f1a99651fbbbe72 = [];
  }

  level.var_9f1a99651fbbbe72[level.var_9f1a99651fbbbe72.size] = var_ed60cf2e0330a70c;
  level thread function_72b78a50cff02814(var_9b1f620add7c1320, var_ed60cf2e0330a70c, var_36d111777242349b);
  level utility::flag_wait(var_9b1f620add7c1320);

  if(var_ed60cf2e0330a70c) {
    var_ed60cf2e0330a70c game_utility::questcircle_delete();
  }
}

function function_72b78a50cff02814(var_9b1f620add7c1320, var_ed60cf2e0330a70c, var_36d111777242349b) {
  level endon(#"game_ended");
  level endon(#"open_sesame");
  level endon(var_9b1f620add7c1320);
  var_c1dcd5cd17e4baf6 = 0;

  while(true) {
    foreach(zone in var_36d111777242349b) {
      foreach(player in level.players) {
        if(zone_manager::function_9058d1a09243c6d1(zone, player)) {
          var_c1dcd5cd17e4baf6 = 1;
          break;
        }
      }
    }

    if(!var_c1dcd5cd17e4baf6) {
      function_b3ad0f548ba2607c(var_9b1f620add7c1320, var_ed60cf2e0330a70c.origin, 0);
    }

    level utility::flag_wait_any_array(var_36d111777242349b);
    function_c0cf34da0bb458db(var_9b1f620add7c1320);
    wait 0.1;
  }
}

function private function_3048dd118e01ceb4(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  if(isDefined(level.var_5a7d30d3f1a656e5)) {
    function_b3ad0f548ba2607c("repair_power_device", level.var_5a7d30d3f1a656e5.origin + (0, 0, 24));
  }

  level utility::flag_wait("papq_pieces_are_returned");
}

function private function_51cc9d48c7e90ead(b_skipped, var_97787b06ac7d7c0f) {
  level.power_station setscriptablepartstate("fx", "repaired");

  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("papq_pieces_are_returned");
  }

  function_bc09e387bd9ef978();
}

function private function_4013629fe1ab7416(params) {
  switch (params.bundle.scriptable) {
    case % "ruby_pap_component_scriptable":
      level utility::flag_set("papq_have_piece_1");
      function_c0cf34da0bb458db("search_for_pieces_1");
      zm_quest::function_b57dfe9625966b0b(#"ruby_pap", 0, #"piece_1", 1);
      zm_quest::function_4eefe6de31f5ddab(#"ruby_pap", #"piece_1", 1);
      zm_quest::function_55fa563df88a2834(#"ruby_pap", #"piece_1", 1, params.player);
      break;
    case % "ruby_pap_component_scriptable_2":
      level utility::flag_set("papq_have_piece_2");
      function_c0cf34da0bb458db("search_for_pieces_2");
      zm_quest::function_b57dfe9625966b0b(#"ruby_pap", 0, #"piece_2", 1);
      zm_quest::function_4eefe6de31f5ddab(#"ruby_pap", #"piece_2", 1);
      zm_quest::function_55fa563df88a2834(#"ruby_pap", #"piece_2", 1, params.player);
      break;
    default:
      return;
  }

  level.pap_quest.var_b4defd80335ee36e++;
  zm_quest::function_9f49b2a045ece8ae(level.pap_quest.var_b4defd80335ee36e, 1, #"ruby_pap", #"hash_7e5df252f2978add");

  if(level.pap_quest.var_b4defd80335ee36e >= 2 && level utility::flag("papq_first_use_power_station")) {
    params.player zm_vo::function_8c1a12974bd11f01(#"hash_b11eca0d0f250b54", #"bc_flavor_player_positive");
    return;
  }

  battlechatter_mp::trysaylocalsound(params.player, #"bc_flavor_player_positive");
}

function function_bcd6fad129699254() {
  level endon(#"game_ended");
  level endon(#"open_sesame");
  level utility::flag_wait_all("papq_have_piece_1", "papq_have_piece_2");
}

function private function_20b7e62a4d9f90a(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }
}

function private function_15f4470b79c650bb(b_skipped, var_97787b06ac7d7c0f) {}

function private function_d61d011e32deeba5(b_skipped, var_97787b06ac7d7c0f) {
  level.var_d4d3b5b9c13ddd56 = utility::spawn_model("tag_origin", utility::getStruct("smoke_vfx", "targetname").origin);

  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  zm_quest::function_fba942a1cfd85f5d(1, 1, #"ruby_pap", #"holdout_fight_start");
  zm_quest::function_fb3af5600f6a9441(2, 1, #"ruby_pap", #"holdout_fight_start");
  function_b3ad0f548ba2607c("holdout_fight", level.var_194246ad3773f563.origin);
  wait 2;
  level.var_194246ad3773f563 function_e203bba36cfb19d0();
  level utility::flag_wait("papq_second_use_power_station");
  function_bc09e387bd9ef978();
  zm_quest::function_fba942a1cfd85f5d(1, 1, #"ruby_pap", #"hash_e026ba353abdf86e");
  zm_quest::function_fb3af5600f6a9441(2, 1, #"ruby_pap", #"hash_e026ba353abdf86e");
  s_loc = utility::getStruct("papq_power_device_interact", "script_noteworthy");
  function_b3ad0f548ba2607c("defend_power_device", s_loc.origin + (0, 0, 24));
  level callback::add("on_round_start", &on_round_start);
  level function_e1265700e2da9cee();
}

function private function_8ab67a3c283a1ea0(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    if(!level utility::flag("papq_first_use_power_station")) {
      level utility::flag_set("papq_first_use_power_station");
    }

    if(!level utility::flag("papq_second_use_power_station")) {
      level utility::flag_set("papq_second_use_power_station");
    }

    if(!level utility::flag("papq_holdout_succeed")) {
      level utility::flag_set("papq_holdout_succeed");
    }
  }

  level.power_station function_d68a7070d22fb42(2000);

  if(isDefined(level.var_267d02eed5e32b4)) {
    level.var_267d02eed5e32b4 utility::function_7c10ea82c1e305b8("base", "init");
  }

  function_bc09e387bd9ef978();
}

function function_e1265700e2da9cee() {
  level endon(#"game_ended");
  level endon(#"open_sesame");
  var_5a59e4113644766b = 0;

  while(!level utility::flag("papq_holdout_succeed")) {
    if(var_5a59e4113644766b > 0) {
      level waittill(#"on_round_start");
      level zm_quest::function_fba942a1cfd85f5d(0, 1, #"ruby_pap", #"hash_105baae0a0895c87");
      level zm_quest::function_fba942a1cfd85f5d(1, 1, #"ruby_pap", #"holdout_fight_start");
      level zm_quest::function_fb3af5600f6a9441(2, 1, #"ruby_pap", #"holdout_fight_start");
      level utility::flag_wait("papq_holdout_killoff");
      function_bc09e387bd9ef978();
      s_loc = getEnt("power_station", "script_noteworthy");
      function_b3ad0f548ba2607c("defend_power_device", s_loc.origin + (0, 0, 72));
    }

    zm_round_spawning::function_b1aacaee86092345(1, "ruby_pap");
    level.power_station function_d68a7070d22fb42(2000, 1);
    level thread function_e3ac3b32e69013cd(level.power_station, 2000);
    level utility::flag_set("papq_in_holdout");
    function_861532df5769725d();
    level thread function_df5f7929401c3b31(1);
    level thread function_e49a06d63e479f2a();
    level thread function_9547a5e8cb3e6380();
    level thread function_6b50b5fefafe57b3();
    level thread function_49778f003aedaa56();
    level thread function_a7fedfa2938ee25e();
    level.power_station thread function_205a34f89287f822();
    level.var_316f2923d9c0cf05.scriptable utility::function_7c10ea82c1e305b8("beam", "pap_beam_start");
    level.ruby_pap_ghost utility::function_7c10ea82c1e305b8("fx", "start");
    level.power_station setscriptablepartstate("fx", "charging");
    level thread function_5d1aec8f97da7f2a();
    level utility::waittill_any("papq_holdout_succeed", "papq_holdout_failed");
    level.var_316f2923d9c0cf05.scriptable utility::function_7c10ea82c1e305b8("beam", "pap_beam_end");

    if(level utility::flag("papq_holdout_failed")) {
      playFXOnTag(utility::getfx("cooldown_smoke"), level.var_d4d3b5b9c13ddd56, "tag_origin");
    }

    remove_attractor();
    level thread function_df5f7929401c3b31(0);
    level.power_station function_d68a7070d22fb42(2000);
    level thread function_e3ac3b32e69013cd(level.power_station, 2000);
    var_5a59e4113644766b++;
    level utility::flag_clear("papq_in_holdout");
    zm_round_spawning::function_b1aacaee86092345(0, "ruby_pap");
    level thread function_bc09e387bd9ef978();
  }
}

function function_5d1aec8f97da7f2a() {
  level endon(#"game_ended");
  level endon(#"open_sesame");
  level endon(#"papq_holdout_succeed");
  level endon(#"papq_holdout_failed");
  var_7cec2a2338ef2610 = utility::getStruct("papq_beam_end", "targetname").origin;

  while(true) {
    foreach(var_1466cdb55a861ea3 in level.players) {
      if(distance2dsquared(var_1466cdb55a861ea3.origin, var_7cec2a2338ef2610) < 10000) {
        var_1466cdb55a861ea3 earthquakeforplayer(0.3, 0.5, var_7cec2a2338ef2610, 100);

        if(!var_1466cdb55a861ea3.var_dbdba8ffdfea9811) {
          var_1466cdb55a861ea3.var_dbdba8ffdfea9811 = 1;
          var_1466cdb55a861ea3 playrumblelooponentity("damage_light");
        }

        continue;
      }

      if(var_1466cdb55a861ea3.var_dbdba8ffdfea9811 && distance2dsquared(var_1466cdb55a861ea3.origin, var_7cec2a2338ef2610) > 10000) {
        var_1466cdb55a861ea3.var_dbdba8ffdfea9811 = 0;
        var_1466cdb55a861ea3 stoprumble("damage_light");
      }
    }

    wait 0.5;
  }
}

function function_a7fedfa2938ee25e() {
  level endon(#"game_ended");
  level endon(#"open_sesame");
  level endon(#"papq_holdout_failed");
  wait 20;
  var_2bf0e2da288fda6b = getplayersinradius(level.power_station.origin, 700);

  if(var_2bf0e2da288fda6b.size > 0 && utility::cointoss()) {
    var_9339bbb1ae6d46bb = utility::array_random(var_2bf0e2da288fda6b);
    var_9339bbb1ae6d46bb zm_vo::function_8c1a12974bd11f01(#"hash_231314b47113f00a");
  }
}

function function_b3ab671e3c531a1e() {
  level endon(#"game_ended");
  level endon(#"open_sesame");
  wait 5.5;
  var_2bf0e2da288fda6b = getplayersinradius(level.power_station.origin, 700);

  if(var_2bf0e2da288fda6b.size > 0) {
    var_9339bbb1ae6d46bb = utility::array_random(var_2bf0e2da288fda6b);
    var_9339bbb1ae6d46bb zm_vo::function_8c1a12974bd11f01(#"hash_2cc33d5fcc4fe373");
  }
}

function function_861532df5769725d() {
  attractor = zombie_attractor_manager::add_attractor(level.power_station, 1, 1024, 1, undefined, &function_cc6605aa869c9c71);
  var_a4828c4150e9c8df = utility::getStructArray("papq_attractor");
  zombie_attractor_manager::function_4c34b0f066a9d9fe(attractor, 240);
  zombie_attractor_manager::function_a46b4b348405aec3(attractor, var_a4828c4150e9c8df);
  zombie_attractor_manager::function_a2aab3762aaa055f(attractor, level.power_station.origin + (0, 0, 50), (35, 60, 50), level.power_station.angles);
  level.power_station setCanDamage(1);
  level.power_station.health = 100000;
  level.power_station.var_cce7c67ea2da8902 = 1000;
  level.power_station.attractor = attractor;
}

function remove_attractor() {
  zombie_attractor_manager::remove_attractor(level.power_station.attractor);
}

function function_df5f7929401c3b31(var_e2830ebf6c46df92) {
  if(var_e2830ebf6c46df92) {
    level zm_quest::function_fba942a1cfd85f5d(1, 1, #"ruby_pap", #"hash_e026ba353abdf86e");
    level zm_quest::function_fb3af5600f6a9441(1, 1, #"ruby_pap", #"hash_e026ba353abdf86e");
    level zm_quest::function_9f49b2a045ece8ae(level.power_station.var_cce7c67ea2da8902, 1, #"ruby_pap", #"hash_e026ba353abdf86e");
    return;
  }

  if(level utility::flag("papq_holdout_failed")) {
    level zm_quest::function_fba942a1cfd85f5d(0, 1, #"ruby_pap", #"hash_e026ba353abdf86e");
    level zm_quest::function_fba942a1cfd85f5d(1, 1, #"ruby_pap", #"hash_105baae0a0895c87");
    level zm_quest::function_fb3af5600f6a9441(2, 1, #"ruby_pap", #"hash_105baae0a0895c87");
    return;
  }

  if(level utility::flag("papq_holdout_succeed")) {
    level zm_quest::function_fba942a1cfd85f5d(0, 1, #"ruby_pap", #"holdout_fight_start");
    level zm_quest::function_fb3af5600f6a9441(4, 1, #"ruby_pap", #"hash_e026ba353abdf86e");
    waitframe();
    level zm_quest::function_fb3af5600f6a9441(0, 1, #"ruby_pap", #"hash_e026ba353abdf86e");
    level zm_quest::function_fba942a1cfd85f5d(0, 1, #"ruby_pap", #"hash_e026ba353abdf86e");
  }
}

function function_205a34f89287f822() {
  level endon(#"game_ended");
  level endon(#"papq_holdout_failed");
  level endon(#"papq_holdout_succeed");
  level endon(#"open_sesame");

  while(true) {
    self waittill(#"damage", idamage, eattacker, vdir, vpoint, smeansofdeath, smodelname, stagname, spartname, idflags, objweapon, origin, angles, normal, einflictor, eventid);

    if(level.power_station.attractor.var_fc48cc6608c8d82c) {
      foreach(slot in level.power_station.attractor.var_fc48cc6608c8d82c) {
        if(eattacker == slot.var_80be1da0fa595ce1 && slot.script_noteworthy) {
          deactivateworldevent("we_ruby_papq_oculus_hit_" + slot.script_noteworthy);
          activateworldevent("we_ruby_papq_oculus_hit_" + slot.script_noteworthy);
          playsoundatpos(vpoint, "dst_papq_device_impact_zombie");
          break;
        }
      }
    }

    self.health = 100000;

    if(isai(eattacker) && eattacker.team == "team_two_hundred") {
      self.var_cce7c67ea2da8902 -= 66.6667;
    }

    if(self.var_cce7c67ea2da8902 < 0) {
      self.var_cce7c67ea2da8902 = 0;
    }

    level zm_quest::function_9f49b2a045ece8ae(self.var_cce7c67ea2da8902, 1, #"ruby_pap", #"hash_e026ba353abdf86e");

    if(self.var_cce7c67ea2da8902 == 0) {
      playsoundatpos(self.origin, "evt_papq_telescope_defend_fail_lr");

      if(!level utility::flag("holdout_fail_vo_played")) {
        level utility::flag_set("holdout_fail_vo_played");
        level thread zm_quest::function_d5ef98341fd6a057([#"hash_efd72060728c3574"]);
      }

      level.ruby_pap_ghost utility::function_7c10ea82c1e305b8("fx", "off");
      level.power_station setscriptablepartstate("fx", "cooldown");
      playrumbleonposition("heavy_1s", self.origin);
      level utility::flag_set("papq_holdout_failed");
      level notify(#"papq_holdout_failed");
    }
  }
}

function function_49778f003aedaa56() {
  level endon(#"game_ended");
  level endon(#"open_sesame");
  level endon(#"papq_holdout_failed");
  level endon(#"papq_holdout_succeed");

  if(zm_quest::function_209ca091001f4c64(#"ruby_pap")) {
    step = zm_quest::function_878e500f7d327f32(#"ruby_pap", #"hash_e026ba353abdf86e");
    step thread function_28b04cb647ca8631();
    step utility::waittill_any("zm_quest_step_tracker_showing", "splash_before_tracker_timeout");
  }

  wait 44.4;
  level.ruby_pap_ghost utility::function_7c10ea82c1e305b8("fx", "off");
  level thread function_b3ab671e3c531a1e();
  level utility::flag_set("papq_holdout_succeed");
}

function private function_28b04cb647ca8631() {
  level endon(#"game_ended");
  self endon(#"zm_quest_step_tracker_showing");
  wait 10;
  self notify(#"splash_before_tracker_timeout");
}

function function_e49a06d63e479f2a() {
  level endon(#"game_ended");
  level endon(#"papq_holdout_failed");
  level endon(#"papq_holdout_succeed");
  level endon(#"open_sesame");
  var_a65a556e144e8c0b = utility::getStructArray("papq_holdout_spawner", "script_noteworthy");
  var_ce6a410aecf1bc0f = 0;
  var_89c87b746bc34d8c = 0;

  switch (level.players.size) {
    case 1:
      var_89c87b746bc34d8c = 3;
      break;
    case 2:
      var_89c87b746bc34d8c = 4;
      break;
    case 3:
      var_89c87b746bc34d8c = 5;
      break;
    case 4:
      var_89c87b746bc34d8c = 6;
      break;
  }

  while(var_ce6a410aecf1bc0f < var_89c87b746bc34d8c) {
    s_spawn_loc = var_a65a556e144e8c0b[randomint(var_a65a556e144e8c0b.size)];
    function_5129dbbea0b32416(s_spawn_loc, "run");
    var_ce6a410aecf1bc0f++;
    waitframe();
  }
}

function function_9547a5e8cb3e6380() {
  level endon(#"game_ended");
  level endon(#"papq_holdout_failed");
  level endon(#"papq_holdout_succeed");
  level endon(#"open_sesame");
  var_a65a556e144e8c0b = utility::getStructArray("papq_holdout_spawner", "script_noteworthy");
  var_8571e26402db38ba = [];
  var_2067e9fef6f2f083 = 0;

  switch (level.players.size) {
    case 1:
      var_2067e9fef6f2f083 = 3;
      break;
    case 2:
      var_2067e9fef6f2f083 = 5;
      break;
    case 3:
      var_2067e9fef6f2f083 = 7;
      break;
    case 4:
      var_2067e9fef6f2f083 = 9;
      break;
  }

  while(true) {
    var_8571e26402db38ba = function_46f9072493651dc9(var_8571e26402db38ba);

    if(var_8571e26402db38ba.size < var_2067e9fef6f2f083) {
      s_spawn_loc = var_a65a556e144e8c0b[randomint(var_a65a556e144e8c0b.size)];

      if(!isDefined(var_8571e26402db38ba)) {
        var_8571e26402db38ba = [];
      }

      var_8571e26402db38ba[var_8571e26402db38ba.size] = function_5129dbbea0b32416(s_spawn_loc, "run");
    }

    wait 2;
  }
}

function function_6b50b5fefafe57b3() {
  level endon(#"game_ended");
  level endon(#"papq_holdout_failed");
  level endon(#"papq_holdout_succeed");
  level endon(#"open_sesame");
  var_a65a556e144e8c0b = utility::getStructArray("papq_holdout_spawner", "script_noteworthy");
  var_98163ce8d71babf1 = [];
  var_9875b8bfe04e3c45 = 0;

  switch (level.players.size) {
    case 1:
      var_9875b8bfe04e3c45 = 3;
      break;
    case 2:
      var_9875b8bfe04e3c45 = 3;
      break;
    case 3:
      var_9875b8bfe04e3c45 = 4;
      break;
    case 4:
      var_9875b8bfe04e3c45 = 5;
      break;
  }

  while(true) {
    var_98163ce8d71babf1 = function_46f9072493651dc9(var_98163ce8d71babf1);

    if(var_98163ce8d71babf1.size < var_9875b8bfe04e3c45) {
      s_spawn_loc = var_a65a556e144e8c0b[randomint(var_a65a556e144e8c0b.size)];
      agent = function_5129dbbea0b32416(s_spawn_loc, "sprint");
      agent.var_52576d86e5d19ab3 = 1;

      if(!isDefined(var_98163ce8d71babf1)) {
        var_98163ce8d71babf1 = [];
      }

      var_98163ce8d71babf1[var_98163ce8d71babf1.size] = agent;
    }

    wait 4;
  }
}

function function_cc6605aa869c9c71(attractor, zombie) {
  if(zombie.var_52576d86e5d19ab3) {
    return true;
  }

  return false;
}

function private function_8e49baf5d7cfb38f(b_skipped, var_97787b06ac7d7c0f) {
  level thread function_e0fb436e0eb821a7();
  level utility::flag_set("power_on");
  level thread doorbuy::function_f036c23977df35fc(1);
  level.power_station utility::function_32b24db3127bff40("fx", "active");
  level.power_station utility::function_32b24db3127bff40("telescope_screens", "on");
  zm_round_spawning::function_b1aacaee86092345(0, "ruby_pap");
  activateworldevent("we_vfx_coil_ambient");
  activateworldevent("we_lgt_teleporter");
}

function private cleanup_ending(b_skipped, var_97787b06ac7d7c0f) {
  level callback::remove("on_round_start", &on_round_start);
  function_bc09e387bd9ef978();

  if(level.var_5a7d30d3f1a656e5) {
    level.var_5a7d30d3f1a656e5 zm_quest::function_9170db4686f796e2();
  }

  if(level.var_194246ad3773f563) {
    level.var_194246ad3773f563 zm_quest::function_9170db4686f796e2();
  }

  if(level.ruby_pap_ghost) {
    level.ruby_pap_ghost freescriptable();
  }

  level utility::flag_set("ruby_papq_complete");
  level val::reset("trial_ruby_pap", "task_logic_activate");
  params = spawnStruct();
  params.timestamp = gettime();
  params.questname = #"ruby_pap";
  params.var_be82617e5e8087bd = level.players;
  params.event = #"zm_sq_quest_complete";
  level callback::callback("zm_sq_quest_complete", params);
}

function function_ad6f6e01509b2fb3() {
  s_portal = utility::getStruct("portal_temple_a", "script_noteworthy");
  e_trigger = getEnt("portal_temple_a_trigger", "script_noteworthy");

  if(s_portal) {
    s_portal thread function_b9559ccd6eef0293(e_trigger);
  }
}

function function_b9559ccd6eef0293(e_trigger) {
  self endon(#"death");

  if(!e_trigger) {
    return;
  }

  while(true) {
    e_trigger waittill(#"trigger", player);

    while(isalive(player) && player istouching(e_trigger)) {
      waitframe();
    }

    self.interact function_b017430474bd77a7(player);
  }
}

function function_b017430474bd77a7(player) {
  level endon(#"game_ended");

  if(isDefined(player) && player.interactions_disabled) {
    return;
  }

  if(isDefined(self.var_7899dd4d8ac31d1a.var_2ef127ef5e8d76fc)) {
    if(!level utility::flag(self.var_7899dd4d8ac31d1a.var_2ef127ef5e8d76fc)) {
      return;
    }
  }

  if(isDefined(self.var_7899dd4d8ac31d1a.var_f0e4330fc19232d3)) {
    if(!level utility::flag(self.var_7899dd4d8ac31d1a.var_f0e4330fc19232d3)) {
      return;
    }
  }

  player.var_d1c4c78b9fb7d153 = 1;

  if(isDefined(self.var_7899dd4d8ac31d1a.var_de895690737c3241)) {
    level utility::flag_set(self.var_7899dd4d8ac31d1a.var_de895690737c3241);
  }

  var_e5ec0b53f065e95f = self.var_7899dd4d8ac31d1a.var_57c31258748ae730;

  if(!isDefined(var_e5ec0b53f065e95f)) {
    var_e5ec0b53f065e95f = self.var_7899dd4d8ac31d1a.var_e5ec0b53f065e95f;
  }

  s_destination = player zm_fasttravel::function_cd8e115248d0de9b(var_e5ec0b53f065e95f);
  self.var_7899dd4d8ac31d1a.var_5a5626a7d4b2feb = player;

  if(isent(self)) {
    self playsoundevent(%"sndevent_teleportation_begin_3d", player);
  }

  level thread zm_fasttravel::function_cbb08198e7c84adf(s_destination, player);
  player thread zm_fasttravel::function_3ad68ae46b7b9bce(self);
}

function private function_d68a7070d22fb42(var_2a9029c4dff4dca, var_74292dbfd1a437c0) {
  playFX(level._effect["mq_blast"], self.origin);
  a_zombies = getaiarray(zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in a_zombies) {
    if(distance(zombie.origin, self.origin) < var_2a9029c4dff4dca) {
      if(zombie.var_448e341eabe9a3f5) {
        continue;
      }

      if(zombie.magic_bullet_shield || zombie.damageshield) {
        if(!zombie val::get("damageshield_allow_delete")) {
          continue;
        }

        zombie utility::callsharedfunc(#"ai", #"hash_c649178f35fe47cf");
      }

      zombie.var_a13bed1ac47e1b2c = 1;

      if(var_74292dbfd1a437c0) {
        zombie zm_cleanup_manager::function_dd62e2042418b7e5(0);
      }

      zombie kill();
    }
  }
}

function private function_e3ac3b32e69013cd(var_74e5ff44bcadcf72, n_radius) {
  foreach(player in level.players) {
    if(distance(player.origin, var_74e5ff44bcadcf72.origin) < n_radius) {
      player thread function_c473ef2ca3032767();
      player stoprumble("damage_light");
    }
  }
}

function private function_c473ef2ca3032767() {
  self notify(#"hash_31f34c053e21f6c3");
  self endon(#"death_or_disconnect");
  self endon(#"hash_31f34c053e21f6c3");

  if(!isDefined(self.var_893a22cc81088643)) {
    self.var_893a22cc81088643 = newclienthudelem(self);
    self.var_893a22cc81088643.x = 0;
    self.var_893a22cc81088643.y = 0;
    self.var_893a22cc81088643 setshader("white", 640, 480);
    self.var_893a22cc81088643.alignx = "left";
    self.var_893a22cc81088643.aligny = "top";
    self.var_893a22cc81088643.sort = 1;
    self.var_893a22cc81088643.horzalign = "fullscreen";
    self.var_893a22cc81088643.vertalign = "fullscreen";
    self.var_893a22cc81088643.alpha = 0;
    self.var_893a22cc81088643.foreground = 1;
    self.var_893a22cc81088643.archived = 0;
  }

  var_24c3037417857a23 = 0.2;
  n_target_alpha = 0.8;
  self.var_893a22cc81088643 fadeovertime(var_24c3037417857a23);
  self.var_893a22cc81088643.alpha = n_target_alpha;
  wait 1;
  var_24c3037417857a23 = 0.5;
  self.var_893a22cc81088643 fadeovertime(var_24c3037417857a23);
  self.var_893a22cc81088643.alpha = 0;
  wait var_24c3037417857a23;

  if(isDefined(self.var_893a22cc81088643)) {
    self.var_893a22cc81088643 destroy();
  }
}

function function_5129dbbea0b32416(spawner, var_be10289044c6269d) {
  zone = zone_manager::function_90e5c3e2272b0130(spawner.origin);
  zombie_type = function_b3988325430ce242("zombie_base");
  agent = zone_spawner::spawn_agent(zombie_type, {
    #zones: [zone]
  });
  agent.var_36a117d7034025b8 = 1;
  agent val::set("ruby_pap", "ignore_cleanup", 1);
  agent.no_powerups = 1;
  agent.kiastring = #"zombie_kia_mission_kill";

  if(zm_round_logic::function_c00961f92fc28240() < 8) {
    agent zombie_utils::function_b9f07a39b299f9d6(8);
  }

  agent zombie_utils::function_a8ce00e0448cb6f0(level.gametypebundle.var_25934546ad2751f3 && level.gametypebundle.var_ed84de94958fe6c0 && (var_be10289044c6269d == "super_sprint" || var_be10289044c6269d == "sprint") ? "run" : level.gametypebundle.var_25934546ad2751f3 && var_be10289044c6269d == "super_sprint" ? "sprint" : level.gametypebundle.var_ed84de94958fe6c0 && var_be10289044c6269d == "sprint" ? "run" : var_be10289044c6269d, "opal_mq", 6);
  agent setscriptablepartstate("base", "base_purple_eyes");
  return agent;
}

function function_c52d78f1e65f149f() {
  if(level utility::flag("ruby_papq_complete")) {
    return;
  }

  level.ruby_pap_ghost = spawnscriptable("ruby_pap_ghost", level.var_db52bcfd04d45a7a[0].origin, level.var_db52bcfd04d45a7a[0].angles);

  foreach(loc in level.var_db52bcfd04d45a7a) {
    loc.var_72ee3a4eceafc252 = utility::spawn_model("tag_origin", loc.var_370acb837a3a86c3.origin, loc.var_370acb837a3a86c3.angles);

    if(isDefined(loc.var_72ee3a4eceafc252)) {
      loc.var_370acb837a3a86c3 pack_a_punch::function_d38459448f4fef64(loc.var_72ee3a4eceafc252);

      if(loc.var_370acb837a3a86c3) {
        loc.var_370acb837a3a86c3 utility::function_7c10ea82c1e305b8("collision", "off");
      }
    }

    if(loc.var_72ee3a4eceafc252 && loc.var_370acb837a3a86c3) {
      loc.var_72ee3a4eceafc252 moveTo(loc.origin + (0, 0, -9999), 0.1);
      loc.var_370acb837a3a86c3 utility::function_7c10ea82c1e305b8("minimap_icon", "idle");
      loc.var_370acb837a3a86c3 utility::function_7c10ea82c1e305b8("warp", "warp_out");
    }
  }
}

function function_e0fb436e0eb821a7(var_41dcc092f720eb4a = 1) {
  if(isarray(level.var_db52bcfd04d45a7a)) {
    if(var_41dcc092f720eb4a) {
      foreach(loc in level.var_db52bcfd04d45a7a) {
        if(loc && loc.var_72ee3a4eceafc252 && loc.var_370acb837a3a86c3) {
          var_2c8520fd9497f8ad = utility::getStruct("pap_knockback_pos");
          a_players = getplayersinradius(var_2c8520fd9497f8ad.origin, var_2c8520fd9497f8ad.radius);

          foreach(player in a_players) {
            var_a160ade2cb0107d4 = vectorNormalize(player.origin - var_2c8520fd9497f8ad.origin);
            var_5fe32f6908c41762 = distance2d(player.origin, var_2c8520fd9497f8ad.origin);
            player setOrigin(getclosestpointonnavmesh(player.origin + var_a160ade2cb0107d4 * (120 - var_5fe32f6908c41762) + (0, 0, 20)), 0);
          }

          loc.var_72ee3a4eceafc252 moveTo(loc.origin, 0.01);
          loc.var_370acb837a3a86c3 utility::function_7c10ea82c1e305b8("minimap_icon", "active");
          loc.var_370acb837a3a86c3 utility::function_7c10ea82c1e305b8("warp", "warp_in");
          loc.var_370acb837a3a86c3 utility::function_7c10ea82c1e305b8("collision", "on");
          loc.var_370acb837a3a86c3 thread function_43c227800e848176();
          playFX(level._effect["pap_move_in"], loc.origin, anglesToForward(loc.var_370acb837a3a86c3.angles));
          playsoundatpos(loc.origin + (0, 0, 30), #"evt_zm_sat_pap_teleport_in");
          wait 0.1;

          if(level.pap_quest.clip_pap) {
            level.pap_quest.clip_pap solid();
            level.pap_quest.clip_pap moveTo(level.pap_quest.clip_pap.origin + (0, 0, 9999), 0.01);
            wait 0.1;
            level.pap_quest.clip_pap disconnectPaths();
          }
        }
      }

      return;
    }

    foreach(loc in level.var_db52bcfd04d45a7a) {
      if(loc && loc.var_72ee3a4eceafc252 && loc.var_370acb837a3a86c3) {
        loc.var_370acb837a3a86c3 utility::function_7c10ea82c1e305b8("collision", "off");
        loc.var_72ee3a4eceafc252 moveTo(loc.origin + (0, 0, -9999), 0.1);
        loc.var_370acb837a3a86c3 utility::function_7c10ea82c1e305b8("minimap_icon", "idle");
        loc.var_370acb837a3a86c3 utility::function_7c10ea82c1e305b8("warp", "warp_out");
        loc.var_370acb837a3a86c3 thread function_967524c1c124a7c2();
        playFX(level._effect["pap_move_away"], loc.var_370acb837a3a86c3.origin, anglesToForward(loc.var_370acb837a3a86c3.angles));
        playsoundatpos(loc.origin + (0, 0, 30), #"evt_zm_sat_pap_teleport_out");
      }
    }
  }
}

function function_23bb58bee629a1cb() {
  var_93d3d5b8a146c78 = getEnt("papq_clp_power_device", "script_noteworthy");

  if(var_93d3d5b8a146c78) {
    var_93d3d5b8a146c78 solid();
    var_93d3d5b8a146c78 disconnectPaths();
  }

  clip_pap = getEnt("papq_pap_clip", "script_noteworthy");

  if(clip_pap) {
    clip_pap moveTo(clip_pap.origin + (0, 0, -9999), 0.1);
    level.pap_quest.clip_pap = clip_pap;
  }
}

function on_round_start(params) {
  if(level utility::flag("papq_holdout_failed")) {
    level utility::flag_clear("papq_holdout_failed");
  }

  if(level utility::flag("papq_holdout_killoff")) {
    level utility::flag_clear("papq_holdout_killoff");
  }

  if(level utility::flag("papq_second_use_power_station") && !level utility::flag("papq_in_holdout") && level.var_194246ad3773f563) {
    function_b3ad0f548ba2607c("holdout_fight_start", level.var_194246ad3773f563.origin);
    stopFXOnTag(utility::getfx("cooldown_smoke"), level.var_d4d3b5b9c13ddd56, "tag_origin");
    level.power_station setscriptablepartstate("fx", "repaired");
  }
}

function function_ec00029c19cbcb83(var_b3a3b3ac8ebccb6) {
  level endon(#"game_ended");
  level endon(#"open_sesame");
  level endon(#"papq_near_telescope");
  level endon(#"papq_player_reach_observatory");
  var_ca965f74193b681c = 0;
  var_d5acd759f53ad963 = 0;
  var_db8a8c411c535cd = [];

  foreach(struct in var_b3a3b3ac8ebccb6) {
    var_db8a8c411c535cd[var_db8a8c411c535cd.size] = struct.script_parameters;
  }

  while(maxint(var_ca965f74193b681c, var_d5acd759f53ad963) < 3) {
    if(var_ca965f74193b681c == var_d5acd759f53ad963) {
      var_81e665e681639dd6 = utility::getStructArray("breadcrumb" + var_ca965f74193b681c, "script_noteworthy");
      function_b3ad0f548ba2607c("pap_path_a", var_81e665e681639dd6[0].origin, !var_ca965f74193b681c);
      function_b3ad0f548ba2607c("pap_path_b", var_81e665e681639dd6[1].origin, !var_ca965f74193b681c);
    } else {
      var_67b73be22ca38972 = utility::getStructArray("breadcrumb" + maxint(var_ca965f74193b681c, var_d5acd759f53ad963), "script_noteworthy");

      foreach(var_c564045ae566f0a1 in var_67b73be22ca38972) {
        if(var_ca965f74193b681c > var_d5acd759f53ad963 && var_c564045ae566f0a1.targetname == "pap_path_a" || var_d5acd759f53ad963 > var_ca965f74193b681c && var_c564045ae566f0a1.targetname == "pap_path_b") {
          var_b192dadc95d65720 = var_c564045ae566f0a1.origin;
        }
      }

      function_b3ad0f548ba2607c("pap_path", var_b192dadc95d65720, 0);
    }

    door_opened = level utility::flag_wait_any_array(var_db8a8c411c535cd);
    var_db8a8c411c535cd = arrayremove(var_db8a8c411c535cd, door_opened);

    if(door_opened == "doorbuy_landing_to_planetarium_bought" || door_opened == "doorbuy_planetarium_to_cliff_bought" || door_opened == "zone_telescope_enabled_left") {
      var_ca965f74193b681c++;
    } else {
      var_d5acd759f53ad963++;
    }

    function_bc09e387bd9ef978();
  }

  level thread function_2f895c9137d2534();
}

function private function_b3ad0f548ba2607c(quest, var_10902a11e78437dc, var_4379bac2f2824e94 = 1) {
  if(isarray(var_10902a11e78437dc)) {
    foreach(loc in var_10902a11e78437dc) {
      objectiveindex = zm_quest::function_b98d4144845ffc13(quest, 1, "ui_icon_zm_objective", "icon_small_medium", "current", loc, undefined, undefined, undefined, 1, var_4379bac2f2824e94);
      var_3c961a0682c21601 = spawnStruct();
      var_3c961a0682c21601.objectiveindex = objectiveindex;
      var_3c961a0682c21601.quest = quest;
      level.var_5a5d8193365abd09[var_3c961a0682c21601.quest] = var_3c961a0682c21601;
    }

    return;
  }

  if(level.var_5a5d8193365abd09[quest]) {
    return;
  }

  objectiveindex = zm_quest::function_b98d4144845ffc13(quest, 1, "ui_icon_zm_objective", "icon_small_medium", "current", var_10902a11e78437dc, undefined, undefined, undefined, 1, var_4379bac2f2824e94);
  var_3c961a0682c21601 = spawnStruct();
  var_3c961a0682c21601.objectiveindex = objectiveindex;
  var_3c961a0682c21601.quest = quest;
  level.var_5a5d8193365abd09[quest] = var_3c961a0682c21601;
}

function private function_c0cf34da0bb458db(quest) {
  if(level.var_5a5d8193365abd09[quest]) {
    zm_quest::function_935902a323ff8f4a(quest);
    level.var_5a5d8193365abd09[quest] = undefined;
  }
}

function private function_bc09e387bd9ef978() {
  if(level.var_5a5d8193365abd09.size > 0) {
    foreach(var_3c961a0682c21601 in level.var_5a5d8193365abd09) {
      zm_quest::function_935902a323ff8f4a(var_3c961a0682c21601.objectiveindex);
      level.var_5a5d8193365abd09[var_3c961a0682c21601.quest] = undefined;
    }
  }
}

function private function_3ee5d8e12db60f30() {
  foreach(var_ed60cf2e0330a70c in level.var_9f1a99651fbbbe72) {
    if(var_ed60cf2e0330a70c) {
      var_ed60cf2e0330a70c game_utility::questcircle_delete();
    }
  }

  level.var_9f1a99651fbbbe72 = undefined;
}

function function_374f7d357f13d4ed() {
  return zm_quest::function_99235977fdf12feb(#"ruby_pap");
}

function function_63796209d730453f(a_flags, var_cdb665c03b873a33) {
  level endon(#"game_ended");
  level endon(#"open_sesame");

  if(isarray(a_flags)) {
    level utility::flag_wait_any_array(a_flags);
  }

  if(isDefined(var_cdb665c03b873a33)) {
    level utility::flag_set(var_cdb665c03b873a33);
  }
}

function private function_37b1be0dcede9301() {
  level endon(#"game_ended");
  level utility::flag_wait("open_sesame");
  wait 3;

  foreach(step in level.pap_quest.steps) {
    level zm_quest::function_e65609834444650c(step, 0);
  }
}

function private function_43c227800e848176() {
  wait 0.2;
  thread function_5b5d259380f19b29();
}

function private function_967524c1c124a7c2() {
  if(isDefined(self.var_5f3364830d0296e0)) {
    self.var_5f3364830d0296e0 function_bdb3cd9488bdadd2();
  }
}

function function_5b5d259380f19b29() {
  trigger = spawn("noent_volume_trigger_radius", self.origin - 400, 0, 1500, 800);
  trigger.var_9f9432741e058419 = self;
  trigger.var_fa2ade654f006368 = 0;
  self.var_5f3364830d0296e0 = trigger;

  if(utility::issharedfuncdefined(#"game", #"makeenterexittrigger")) {
    [[utility::getsharedfunc(#"game", #"makeenterexittrigger")]](trigger, &function_649a2bdbddbbbd58, &function_d3a78ff7491224f6, undefined, undefined, &function_534b782ad8a9c04f);
  }
}

function private function_649a2bdbddbbbd58(player, trigger) {
  waitframe();

  if(!trigger.var_fa2ade654f006368) {
    trigger.var_fa2ade654f006368 = 1;
    trigger.var_9f9432741e058419 thread function_14f9586eb59f5550();
  }
}

function private function_d3a78ff7491224f6(player, trigger) {
  waitframe();

  if(isDefined(trigger)) {
    if(trigger.triggerenterents.size <= 0) {
      trigger.var_fa2ade654f006368 = 0;
      trigger.var_9f9432741e058419 notify(#"hash_fd1062382b3d7c69");

      if(trigger.var_9f9432741e058419 isscriptableinstance()) {
        trigger.var_9f9432741e058419 setscriptablepartstate("music", "off");
      }
    }
  }
}

function private function_534b782ad8a9c04f(enteringentity, trigger) {
  return !isPlayer(enteringentity) || !isDefined(trigger);
}

function private function_bdb3cd9488bdadd2() {
  self.var_9f9432741e058419 notify(#"hash_fd1062382b3d7c69");

  if(self.var_9f9432741e058419 isscriptableinstance()) {
    self.var_9f9432741e058419 setscriptablepartstate("music", "off");
  }

  self delete();
}

function function_14f9586eb59f5550() {
  self endon(#"death");
  self endon(#"hash_fd1062382b3d7c69");

  if(!self isscriptableinstance()) {
    return;
  }

  if(self getscriptablepartstate("music") != "off") {
    wait 30;
  }

  while(self.var_5f3364830d0296e0.triggerenterents.size > 0) {
    wait randomintrange(10, 20);

    if(self getscriptablehaspart("music")) {
      if(self getscriptablepartstate("music") == "off") {
        self setscriptablepartstate("music", "specialty_pap_jingle", 0);

        while(self getscriptablepartstate("music") != "off") {
          wait 2;
        }

        wait 60;
      }
    }
  }
}

function function_9182446f96cfc313() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_77df7fe7dd273e10();
}

# /