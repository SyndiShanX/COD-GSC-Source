/**************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\zm_telemetry.gsc
**************************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using script_16ea1b94f0f381b3;
#using script_1ade2fa7cae9593d;
#using scripts\mp\zm\points.gsc;
#using scripts\mp\augments\zombie_augments.gsc;
#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using script_4f69ac46e7de953a;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using script_5560f3066718e34c;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_734dce84c468439b;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7cab86232cdd30ba;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\progression_utility;
#using scripts\common\script;
#using scripts\common\status_effects\status_effects;
#using scripts\common\system;
#using scripts\common\telemetry;
#using scripts\common\telemetry_utils;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vortex;
#using scripts\common\weapon;
#using scripts\mp\challenges;
#using scripts\mp\class;
#using scripts\mp\equipment;
#using scripts\mp\matchdata;
#using scripts\mp\telemetry_mp;

#namespace namespace_26d663378124a997;

function private autoexec __init__system__() {
  system::register(#"hash_d8f13b8ee5230aa8", undefined, &init, undefined);
}

function private init() {
  telemetry_utils::function_5995f9c2ef729dbd("callback_match_start", &ON_MATCH_START);
  telemetry_utils::function_5995f9c2ef729dbd("callback_on_player_first_connect", &on_player_connect);
  telemetry_utils::function_5995f9c2ef729dbd("callback_on_player_disconnect", &on_player_disconnect);
  telemetry_utils::function_5995f9c2ef729dbd("callback_on_player_spawned", &on_player_spawned);
  telemetry_utils::function_5995f9c2ef729dbd("callback_update_weapon_stats", &update_weapon_stats);
  telemetry_utils::function_5995f9c2ef729dbd("callback_operator_vo", &function_5b217bffe8d1fa92);
  telemetry_utils::function_5995f9c2ef729dbd("callback_player_score_event", &function_9c6fe018641ab71);
  callback::add("on_round_end", &on_round_end);
  callback::add("on_round_start", &on_round_start);
  callback::add("on_gobblegum_used", &function_766c4069ad4a29c7);
  callback::add("on_gobblegum_consumed", &function_c18475e82ab32c64);
  callback::add("on_gobblegum_purchased", &function_6ccba15d54db4f13);
  callback::add("gobble_gum_on_round_end", &gobble_gum_on_round_end);
  callback::add("gobblegum_changed", &function_95155715712f4760);
  callback::add("zm_perk_purchased", &function_7f5716af327d3cf6);
  callback::add("zm_perk_obtained", &function_edb006348eeeef66);
  callback::add("zm_perk_lost", &function_de55ca564792d31f);
  callback::add("perk_stats_track", &perk_stats_track);
  callback::add("zm_perk_elemental_pop_proc", &function_d92e2eb78c1a6e05);
  callback::add("ammomod_proc", &function_8c5361cd0081124f);
  callback::add("ammo_mod_equipped", &function_3f5e17f12740964a);
  callback::add("ammo_mod_removed", &function_4561441f2d1cb2a5);
  callback::add(#"player_weapon_change", &function_19c65878a0db112b);
  callback::add("ammomod_stats_track", &ammomod_stats_track);
  callback::add("napalmburst_proc", &function_52e88c9d699f50e2);
  callback::add("on_enemy_cryofreeze", &on_enemy_cryofreeze);
  callback::add("deadwire_stunned", &function_27165913099fc21f);
  callback::add("shadowvortex_kill", &function_966146219a0cd569);
  callback::add("shatterblast_explosion", &function_3c1837b2039e64c1);
  callback::add("on_turned", &function_c4ef4340645cbc56);
  callback::add("lightray_healing", &function_aca0144dec72535d);
  callback::add("field_upgrade_used", &function_e20e87f531206b19);
  callback::add("field_upgrade_ended", &function_6d57e8205720ff58);
  callback::add("on_field_upgrade_kill_track", &field_upgrade_stats_track);
  callback::add("field_upgrade_stats_track", &field_upgrade_stats_track);
  callback::add("energy_mine_subtype_landed", &energy_mine_subtype_landed);
  callback::add("energy_mine_delay_ended", &function_78ea20c03d7f979);
  callback::add("energy_mine_carousel_ended", &energy_mine_carousel_ended);
  callback::add("energy_mine_scatter_started", &energy_mine_scatter_started);
  callback::add("on_crafting_item_success", &on_crafting_item_success);
  callback::add("arsenal_craft_weapon_tier", &function_4ffb3e65f0d4c9a3);
  callback::add("arsenal_craft_ammo_mod", &function_4ffb3e65f0d4c9a3);
  callback::add("on_pap_machine_purchase", &function_4ffb3e65f0d4c9a3);
  callback::add("wallbuy_armor_purchased", &function_a2c77de96cbab18c);
  callback::add("wallbuy_purchase", &function_581e31151545a6c6);
  callback::add(#"player_item_pickup", &on_item_pickup);
  callback::add("player_match_end", &function_64c897e55107f435);
  callback::add("zm_exfil_success", &function_e56b816cb993cd62);
  callback::add("zm_exfil_started", &function_bec4471aa87cccfa);
  callback::add(#"on_ai_killed", &function_7e4e1c6c39fc475d);
  callback::add("on_zombie_ai_damaged", &function_b5178a27f638123b);
  callback::add(#"zm_mq_quest_complete", &function_7381d07e8ca09412);
  callback::add("zm_mq_final_fight_start", &zm_mq_final_fight_start);
  callback::add("doorbuy_contributed", &function_cee0e52302f3a66a);
  callback::add("doorbuy_bought", &function_70cd0f5854ee8ace);
  callback::add("magicbox_purchase", &function_b058d24b1919f6);
  callback::add("zm_packed_weapon", &function_6dfa1ca9bed88c13);
  callback::add("purchase_trap", &function_9ef029035323bc57);
  callback::add(#"hash_476fcd5501956e2c", &function_7dab4f86803b3e25);
  callback::add("on_agent_spawned", &on_agent_spawned);
  callback::add("agent_fake_defeat_health", &agent_fake_defeat_health);
  callback::add(#"player_damaged", &on_player_damaged);
  callback::add(#"hash_8a9074faaf7b732f", &function_b0f8cce4da821455);
  callback::add("gobblegum_selected_pack_changed", &function_7747e521f3cd55c3);
  callback::add("on_rapid_kill_counted", &function_66e4331d67455370);
  callback::add("on_rapid_kill_end", &function_b5108f2aac060a9f);
  callback::add(#"player_laststand", &function_b1a70274e9508a18);
  callback::add(#"hash_dddba5a09a399291", &function_21396bf10feb0abc);
  callback::add("on_player_augment_given", &function_f7a043c6404dcadb);
  callback::add(#"player_death", &on_player_death);
  callback::add("currency_add", &function_6501cbe1558ebef5);
  callback::add("currency_sub", &function_2e33f9e1e8570d84);
  callback::add(#"hash_5d197f6c9b862419", &function_359b8f55dd2e8186);
  callback::add(#"hash_653c8d8c75c5f228", &function_3defc7c11ee265dd);
  callback::add(#"hash_8d01d5b76b0739a3", &function_9a0dd10580b95432);
  callback::add(#"hash_2aa5b4d8cc07dff0", &function_3f7664e7bf3c0c45);
  callback::add("samtrial_used", &function_37cf06ba687c5dbe);
  callback::add("sam_trial_end", &function_49030e451e16fb37);
  callback::add("teddtask_used", &function_37cf06ba687c5dbe);
  callback::add("tedd_task_end", &function_49030e451e16fb37);
  callback::add(#"player_powerup", &function_1b88dbde3c6640a2);
  callback::add(#"grenade_fire", &function_53c7d7c6d68a5fc7);
  callback::add(#"vehicle_spawn", &function_a35bac0965cd088e);
  callback::add("on_essence_gained", &on_essence_gained);
  callback::add(#"hash_15f7f10acc723bdf", &function_f31dcfe65053dc25);
  callback::add(#"hash_e0046e014f9385eb", &function_f8823b43af695910);
  setdvarifuninitialized(@ "hash_817f686503ccdecf", 5);
  setdvarifuninitialized(@ "hash_e742008972155619", 1);
  level.zm_ai_stats_event_throttle = throttle::throttle_initialize("zm_ai_stats_event_throttle");
}

function private function_a0c1fda904125e64() {
  game_type = game_utility::getgametype();
  game_type = function_a203d120e5593df5(game_type);
  map_name = game_utility::getmapname();
  playlist_id = 0;
  playlist_name = "";

  if(game_utility_mp::matchmakinggame()) {
    playlist_id = getplaylistid();
    playlist_name = getplaylistname();
  }

  if(isDefined(level.var_d4736425f1d990a2)) {
    round_number = [[level.var_d4736425f1d990a2]]();
  } else {
    round_number = level.var_6781718da4f78d1c.roundnumber ?? 0;
  }

  time = matchdata::gettimefrommatchstart(gettime());
  time = int(clamp(time, 0, 2147483647));
  is_ranked = 0;

  if(level.leagueplaymatch || level.var_309e3d9dac389de6) {
    is_ranked = 1;
  }

  season = getdvarint(@ "current_season", -1);
  return {
    #season: season, #is_ranked: is_ranked, #time: time, #round_number: round_number, #playlist_name: playlist_name, #playlist_id: playlist_id, #map_name: map_name, #game_type: game_type
  };
}

function private function_a203d120e5593df5(game_type) {
  if(getmatchrulesdata("zmData", "useModeRulesZombieSnacks")) {
    game_type += "_snacks";
  }

  return game_type;
}

function private function_469682891f0123ee() {
  if(game_utility_mp::rankingenabled()) {
    prestige = player_progression_achievements::getprestige();
  } else {
    prestige = 0;
  }

  return prestige;
}

function private ON_MATCH_START() {
  telemetry_mp::ON_MATCH_START();
  function_348dfb9fc1e31f61();

  if(isDefined(game["telemetry"])) {
    game["telemetry"].start_time_ms = gettime();
  }
}

function private on_player_connect(player) {
  level endon(#"game_ended");
  player endon(#"disconnect");

  if(!telemetry_utils::is_valid_client(player)) {
    return;
  }

  if(isDefined(player.pers["telemetry"].connected)) {
    return;
  }

  player thread function_8d01070b9d9b396f();
  player thread function_d88b148852f4e558();

  if(!isDefined(player.pers["telemetry"])) {
    player.pers["telemetry"] = {};
  }

  telemetry = player.pers["telemetry"];

  if(isDefined(game["telemetry"].total_player_connections)) {
    telemetry.connect_index = game["telemetry"].total_player_connections;
    game["telemetry"].total_player_connections++;
  } else {
    println("<dev string:x24>");
    return;
  }

  if(isDefined(game["telemetry"].total_bot_count) && isbot(player)) {
    game["telemetry"].total_bot_count++;
  }

  if(isDefined(game["telemetry"].var_dc7626f2d8e50082) && !isbot(player)) {
    game["telemetry"].var_dc7626f2d8e50082 = arraycombineunique(game["telemetry"].var_dc7626f2d8e50082, [player.guid]);
  }

  telemetry.utc_connect_time_s = getsystemtime();
  telemetry.connected = 1;

  if(player game_utility_mp::rankingenabled()) {
    telemetry.prestige_at_start = player player_progression_achievements::getprestige();
  } else {
    telemetry.prestige_at_start = 0;
  }

  telemetry.progression_verified = 0;
  info_struct = function_a0c1fda904125e64();
  lobby_id = getlobbyid() ?? "";
  is_controller = function_ce16447ef1f1b7ff(player);
  client_ip_address_array = player getplayerip();
  client_ip_address = client_ip_address_array[0] + "." + client_ip_address_array[1] + "." + client_ip_address_array[2] + "." + client_ip_address_array[3];

  if(utility::issharedfuncdefined(#"bgb", #"hash_115aa98d3b2427aa") && player hasplayerdata()) {
    var_37dc0376726efd20 = player utility::callsharedfunc(#"bgb", #"hash_115aa98d3b2427aa");
  } else {
    var_37dc0376726efd20 = [#"", #"", #"", #"", #""];
  }

  prestige_level = telemetry.prestige_at_start;

  if(!isDefined(telemetry.reached_match_end)) {
    telemetry.reached_match_end = 0;
  }

  if(!isDefined(telemetry.eliminations)) {
    telemetry.eliminations = 0;
  }

  if(!isDefined(telemetry.kills)) {
    telemetry.kills = 0;
  }

  if(!isDefined(telemetry.assists)) {
    telemetry.assists = 0;
  }

  if(!isDefined(telemetry.normal_eliminations)) {
    telemetry.normal_eliminations = 0;
  }

  if(!isDefined(telemetry.elite_eliminations)) {
    telemetry.elite_eliminations = 0;
  }

  if(!isDefined(telemetry.special_eliminations)) {
    telemetry.special_eliminations = 0;
  }

  if(!isDefined(telemetry.boss_eliminations)) {
    telemetry.boss_eliminations = 0;
  }

  if(!isDefined(telemetry.critical_kills)) {
    telemetry.critical_kills = 0;
  }

  if(!isDefined(telemetry.non_critical_kills)) {
    telemetry.non_critical_kills = 0;
  }

  if(!isDefined(telemetry.pap_weapon_elims)) {
    telemetry.pap_weapon_elims = 0;
  }

  if(!isDefined(telemetry.legendary_weapon_elims)) {
    telemetry.legendary_weapon_elims = 0;
  }

  if(!isDefined(telemetry.one_shot_kills)) {
    telemetry.one_shot_kills = 0;
  }

  if(!isDefined(telemetry.base_zombie_kills)) {
    telemetry.base_zombie_kills = 0;
  }

  if(!isDefined(telemetry.base_zombie_eliminations)) {
    telemetry.base_zombie_eliminations = 0;
  }

  if(!isDefined(telemetry.light_armor_zombie_kills)) {
    telemetry.light_armor_zombie_kills = 0;
  }

  if(!isDefined(telemetry.light_armor_zombie_eliminations)) {
    telemetry.light_armor_zombie_eliminations = 0;
  }

  if(!isDefined(telemetry.heavy_armor_zombie_kills)) {
    telemetry.heavy_armor_zombie_kills = 0;
  }

  if(!isDefined(telemetry.heavy_armor_zombie_eliminations)) {
    telemetry.heavy_armor_zombie_eliminations = 0;
  }

  if(!isDefined(telemetry.vermin_kills)) {
    telemetry.vermin_kills = 0;
  }

  if(!isDefined(telemetry.vermin_eliminations)) {
    telemetry.vermin_eliminations = 0;
  }

  if(!isDefined(telemetry.abomination_kills)) {
    telemetry.abomination_kills = 0;
  }

  if(!isDefined(telemetry.abomination_eliminations)) {
    telemetry.abomination_eliminations = 0;
  }

  if(!isDefined(telemetry.mangler_kills)) {
    telemetry.mangler_kills = 0;
  }

  if(!isDefined(telemetry.mangler_eliminations)) {
    telemetry.mangler_eliminations = 0;
  }

  if(!isDefined(telemetry.parasite_kills)) {
    telemetry.parasite_kills = 0;
  }

  if(!isDefined(telemetry.parasite_eliminations)) {
    telemetry.parasite_eliminations = 0;
  }

  if(!isDefined(telemetry.amalgam_kills)) {
    telemetry.amalgam_kills = 0;
  }

  if(!isDefined(telemetry.amalgam_eliminations)) {
    telemetry.amalgam_eliminations = 0;
  }

  if(!isDefined(telemetry.var_4d8921ec69b211ad)) {
    telemetry.var_4d8921ec69b211ad = 0;
  }

  if(!isDefined(telemetry.var_e64805a264d4c5b2)) {
    telemetry.var_e64805a264d4c5b2 = 0;
  }

  if(!isDefined(telemetry.var_eefda9d57707cf1)) {
    telemetry.var_eefda9d57707cf1 = 0;
  }

  if(!isDefined(telemetry.var_f7c700bc586f7b66)) {
    telemetry.var_f7c700bc586f7b66 = 0;
  }

  if(!isDefined(telemetry.var_324d7d5019b9c6c3)) {
    telemetry.var_324d7d5019b9c6c3 = 0;
  }

  if(!isDefined(telemetry.var_a62d62362a5bd624)) {
    telemetry.var_a62d62362a5bd624 = 0;
  }

  if(!isDefined(telemetry.boss_kala_kills)) {
    telemetry.boss_kala_kills = 0;
  }

  if(!isDefined(telemetry.boss_kala_eliminations)) {
    telemetry.boss_kala_eliminations = 0;
  }

  if(!isDefined(telemetry.var_6ac2c6490dd67adc)) {
    telemetry.var_6ac2c6490dd67adc = 0;
  }

  if(!isDefined(telemetry.mq_completed)) {
    telemetry.mq_completed = 0;
  }

  if(!isDefined(telemetry.player_weapon_stats_count)) {
    telemetry.player_weapon_stats_count = 0;
  }

  if(!isDefined(telemetry.player_equipment_stats_count)) {
    telemetry.player_equipment_stats_count = 0;
  }

  telemetry.join_round_number = info_struct.round_number;

  if(!isDefined(telemetry.var_d6e5bf2becd1494e)) {
    telemetry.var_d6e5bf2becd1494e = 0;
  }

  if(!isDefined(telemetry.player_killstreak_stats_count)) {
    telemetry.player_killstreak_stats_count = 0;
  }

  if(!isDefined(telemetry.player_field_upgrade_stats_count)) {
    telemetry.player_field_upgrade_stats_count = 0;
  }

  if(!isDefined(telemetry.player_perk_stats_count)) {
    telemetry.player_perk_stats_count = 0;
  }

  if(!isDefined(telemetry.player_ammo_mod_stats_count)) {
    telemetry.player_ammo_mod_stats_count = 0;
  }

  if(!isDefined(telemetry.player_augment_stats_count)) {
    telemetry.player_augment_stats_count = 0;
  }

  telemetry.var_efd960f3c3cf6f19 = {};
  telemetry.var_b386b2299a1214b9 = [];
  telemetry.var_a46ebf03a8e6779a = [];
  telemetry.var_2f850fc70ee6e694 = [];
  telemetry.var_8836670526ccde31 = [];
  telemetry.var_935d069f7575cae = ["round_time": info_struct.time];
  player.pers["weaponStats"] = [];
  waitframe();
  telemetry.var_1763b45c55dffe25 = player.pers["rankxp"];
  telemetry.var_51d27f89e38d9317 = player progression_utility::getrank();

  while(!player.team) {
    waitframe();
  }

  telemetry.party_id = player getpartyid();
  var_7c8d2e910cd5d9f0 = #"";

  if(utility::issharedfuncdefined(#"hash_efe8522d8b2513b7", #"hash_b06a933c350e9601")) {
    var_8377b018168c57a3 = utility::callsharedfunc(#"hash_efe8522d8b2513b7", #"hash_b06a933c350e9601");
    var_7c8d2e910cd5d9f0 = getxhash(var_8377b018168c57a3);
  }

  is_using_vcon = player function_837cf56ce8e59b00();
  player dlog_recordplayerevent("dlog_event_zm_player_match_start", ["utc_connect_time_s", telemetry.utc_connect_time_s, "map", info_struct.map_name, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "game_type", info_struct.game_type, "lobby_id", lobby_id, "is_ranked", info_struct.is_ranked, "current_season", info_struct.season, "prestige_level", prestige_level, "is_controller", is_controller, "client_ip_address", client_ip_address, "gobblegum_loadout_1", var_37dc0376726efd20[0], "gobblegum_loadout_2", var_37dc0376726efd20[1], "gobblegum_loadout_3", var_37dc0376726efd20[2], "gobblegum_loadout_4", var_37dc0376726efd20[3], "gobblegum_loadout_5", var_37dc0376726efd20[4], "join_round_number", info_struct.round_number, "team", player.team, "party_id", telemetry.party_id, "survival_poi", var_7c8d2e910cd5d9f0, "is_using_vcon", is_using_vcon]);
}

function private function_ce16447ef1f1b7ff(player) {
  return isbot(player) || istestclient(player) || isai(player) ? 0 : player usinggamepad();
}

function on_player_spawned(player) {
  if(!telemetry_utils::is_valid_client(player)) {
    return;
  }

  if(!isDefined(player.pers["telemetry"])) {
    player.pers["telemetry"] = {};
  }

  if(!isDefined(game["telemetry"].life_count)) {
    game["telemetry"].life_count = 0;
  }

  if(!isDefined(player.pers["telemetry"].life)) {
    player.pers["telemetry"].life = {};
  }

  player.pers["telemetry"].life.life_index = game["telemetry"].life_count;
  game["telemetry"].life_count++;
  player thread function_f98058533d9911cf();
}

function private function_348dfb9fc1e31f61() {
  level.var_a8be60db2713d67 = [];
}

function private function_766c4069ad4a29c7(params) {
  if(!isDefined(params.name)) {
    return;
  }

  var_4da6e3a7f5f34043 = params.name;
  level.var_a8be60db2713d67[var_4da6e3a7f5f34043] = level.var_a8be60db2713d67[var_4da6e3a7f5f34043] ?? 0;
  level.var_a8be60db2713d67[var_4da6e3a7f5f34043]++;
  function_214f92eb5902b858(var_4da6e3a7f5f34043);
}

function private function_41722f8aca3979cd() {
  if(!isDefined(level.var_a8be60db2713d67) || !level.var_a8be60db2713d67.size) {
    return;
  }

  info_struct = function_a0c1fda904125e64();

  foreach(var_4da6e3a7f5f34043, quantity in level.var_a8be60db2713d67) {
    var_1447381476e08ab4 = var_4da6e3a7f5f34043;

    if(!isxhash(var_4da6e3a7f5f34043)) {
      var_1447381476e08ab4 = getxhash(var_4da6e3a7f5f34043);
    }

    dlog_recordevent("dlog_event_zm_gobble_gum_used_total", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "matchtime_ms", info_struct.time, "gobblegum_name_s", var_1447381476e08ab4, "quantity", quantity]);
  }
}

function private function_214f92eb5902b858(var_4da6e3a7f5f34043) {
  info_struct = function_a0c1fda904125e64();

  if(!isxhash(var_4da6e3a7f5f34043)) {
    var_4da6e3a7f5f34043 = getxhash(var_4da6e3a7f5f34043);
  }

  client_uno_id = self getplayerunoid();
  dlog_recordevent("dlog_event_zm_gobble_gum_used", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round", info_struct.round_number, "matchtime_ms", info_struct.time, "gobblegum_name_s", var_4da6e3a7f5f34043, "quantity", 1, "client_uno_id", client_uno_id]);
}

function private function_7747e521f3cd55c3(params) {
  var_ad51538d36de61f4 = params.var_ad51538d36de61f4;

  if(utility::issharedfuncdefined(#"bgb", #"hash_906f42b697e67e35")) {
    var_37dc0376726efd20 = utility::callsharedfunc(#"bgb", #"hash_906f42b697e67e35", var_ad51538d36de61f4);
  } else {
    var_37dc0376726efd20 = [#"", #"", #"", #"", #""];
  }

  earn_timer_remaining = 2147483647;

  if(utility::issharedfuncdefined(#"hash_be28122e3a96907e", #"hash_ced75e023f3c8a20")) {
    earn_timer_remaining = utility::callsharedfunc(#"hash_be28122e3a96907e", #"hash_ced75e023f3c8a20");
  }

  info_struct = function_a0c1fda904125e64();
  self dlog_recordplayerevent("dlog_event_zm_player_gobble_gum_loadout", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round", info_struct.round_number, "matchtime_ms", info_struct.time, "gobblegum_loadout_1", var_37dc0376726efd20[0], "gobblegum_loadout_2", var_37dc0376726efd20[1], "gobblegum_loadout_3", var_37dc0376726efd20[2], "gobblegum_loadout_4", var_37dc0376726efd20[3], "gobblegum_loadout_5", var_37dc0376726efd20[4], "earn_timer_remaining", earn_timer_remaining]);
}

function private function_c18475e82ab32c64(params) {
  level endon(#"game_ended");
  var_4da6e3a7f5f34043 = params.name;

  if(!isxhash(var_4da6e3a7f5f34043)) {
    var_4da6e3a7f5f34043 = getxhash(var_4da6e3a7f5f34043);
  }

  earn_timer_remaining = 2147483647;

  if(utility::issharedfuncdefined(#"hash_be28122e3a96907e", #"hash_ced75e023f3c8a20")) {
    earn_timer_remaining = utility::callsharedfunc(#"hash_be28122e3a96907e", #"hash_ced75e023f3c8a20");
  }

  pos = self.origin;

  if(isDefined(level.var_1a336d099bb1cf9a)) {
    zone_name = [[level.var_1a336d099bb1cf9a]]();
  } else {
    current_zone = zone_manager::get_current_zone();
    zone_name = current_zone.script_zone_name ?? #"";

    if(!isxhash(zone_name)) {
      zone_name = getxhash(zone_name);
    }
  }

  info_struct = function_a0c1fda904125e64();
  convert_essence_reward = 0;

  if(params.var_46993e9f6a989d94) {
    result = utility::function_61754ffd8e0a4959(1, "player_convert_gobblegum_essence_reward", "disconnect");

    if(result["message"] == "player_convert_gobblegum_essence_reward" && result[0]) {
      convert_essence_reward = result[0];
    }
  }

  self dlog_recordplayerevent("dlog_event_zm_player_gobble_gum_consume", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round", info_struct.round_number, "matchtime_ms", info_struct.time, "gobblegum_name_s", var_4da6e3a7f5f34043, "earn_timer_remaining", earn_timer_remaining, "pos_x", pos[0], "pos_y", pos[1], "pos_z", pos[2], "map_location_name", zone_name, "convert_essence_reward", convert_essence_reward]);
}

function private on_essence_gained(params) {
  if(params.points > 0 && params.eventinfo.var_46993e9f6a989d94) {
    self notify(#"player_convert_gobblegum_essence_reward", params.points);
  }
}

function private function_6ccba15d54db4f13(params) {
  info_struct = function_a0c1fda904125e64();
  var_4da6e3a7f5f34043 = params.name;

  if(!isxhash(var_4da6e3a7f5f34043)) {
    var_4da6e3a7f5f34043 = getxhash(var_4da6e3a7f5f34043);
  }

  client_uno_id = self getplayerunoid();
  pos = self.origin;
  cost = params.cost ?? 0;
  self notify(#"temeletry_gobblegum_purchased");
  waitframe();

  if(!self) {
    return;
  }

  result = utility::waittill_any_ents_or_timeout_return(10, self, "user_grabbed_bgb", self, "temeletry_gobblegum_purchased", self, "disconnect", level, "game_ended");
  gumball_taken = result == "user_grabbed_bgb";
  dlog_recordevent("dlog_event_zm_gobble_gum_purchased", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round", info_struct.round_number, "matchtime_ms", info_struct.time, "client_uno_id", client_uno_id, "gobblegum_name_s", var_4da6e3a7f5f34043, "quantity", 1, "cost", cost, "pos_x", pos[0], "pos_y", pos[1], "pos_z", pos[2], "gumball_taken", gumball_taken]);
}

function function_a35a6fc963c6bcd5() {
  thread function_1ca81a53e0cc5ac(1);
}

function private gobble_gum_on_round_end(params) {
  thread gobble_gum_round_end_summary(0, params);
}

function private function_81d8f2ac727607bc(var_6cd423f71748c668, params, var_91392d3e84e5a76f) {
  if(!isPlayer(self)) {
    return;
  }

  earn_timer_remaining = 2147483647;

  if(utility::issharedfuncdefined(#"hash_be28122e3a96907e", #"hash_ced75e023f3c8a20")) {
    earn_timer_remaining = utility::callsharedfunc(#"hash_be28122e3a96907e", #"hash_ced75e023f3c8a20");
  }

  info_struct = function_a0c1fda904125e64();
  self.var_3c234268ba458c77 = {
    #earn_timer_remaining: earn_timer_remaining, #matchtime_ms: info_struct.time, #round: info_struct.round_number
  };
  self.var_690b889cd594025f = [];

  if(level.onlinegame) {
    wait var_91392d3e84e5a76f;
  }

  function_9492dbcd8d575601(var_6cd423f71748c668);
  function_dc5e9a38d8b1fd1e();
}

function private function_1ca81a53e0cc5ac(var_6cd423f71748c668, params) {
  function_81d8f2ac727607bc(var_6cd423f71748c668, params, 5);
}

function private gobble_gum_round_end_summary(var_6cd423f71748c668, params) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  function_81d8f2ac727607bc(var_6cd423f71748c668, params, 5);
}

function private function_6b71084f09b3fd18(player) {
  if(!isPlayer(player)) {
    return false;
  }

  if(!isDefined(player.var_3c234268ba458c77)) {
    return false;
  }

  return true;
}

function private function_c4a02a906105b45c(var_f3c596c023842c74, function_name) {
  if(var_f3c596c023842c74 >= 6) {
    println("<dev string:x8e>" + function_name + "<dev string:x9b>" + self.var_690b889cd594025f.size + "<dev string:xb6>" + 6 + "<dev string:xc8>");
    assertmsg("<dev string:x8e>" + function_name + "<dev string:x9b>" + self.var_690b889cd594025f.size + "<dev string:xb6>" + 6);

    return true;
  }

  return false;
}

function private function_9492dbcd8d575601(var_abc8e35a871d8870) {
  if(!function_6b71084f09b3fd18(self)) {
    return;
  }

  if(self.var_690b889cd594025f.size > 0) {
    var_6f9b00680ed002d8 = level.var_6f9b00680ed002d8;
    var_32454c422c71c555 = self getplayerdata(var_6f9b00680ed002d8, "gobblegumMilestoneReached");
    isLastGobblegumRewardMatchReward = var_abc8e35a871d8870 ?? 0;
    id = 0;

    foreach(var_e57f715581ecf825 in self.var_690b889cd594025f) {
      if(function_c4a02a906105b45c(id, "update_gobble_gum_milestone_omnvars")) {
        break;
      }

      self setplayerdata(var_6f9b00680ed002d8, "milestoneAcquiredGums", var_32454c422c71c555, "milestoneAcquiredGumsData", id, "lootID", var_e57f715581ecf825.loot_id);
      self setplayerdata(var_6f9b00680ed002d8, "milestoneAcquiredGums", var_32454c422c71c555, "milestoneAcquiredGumsData", id, "amount", var_e57f715581ecf825.count);
      id++;
    }

    self setplayerdata(var_6f9b00680ed002d8, "milestoneAcquiredGums", var_32454c422c71c555, "milestoneDifferentGumsAmount", self.var_690b889cd594025f.size);
    self setplayerdata(var_6f9b00680ed002d8, "gobblegumMilestoneReached", var_32454c422c71c555 + 1);
    self setplayerdata(var_6f9b00680ed002d8, "isLastGobblegumRewardMatchReward", isLastGobblegumRewardMatchReward);
  }
}

function private function_dc5e9a38d8b1fd1e() {
  if(!function_6b71084f09b3fd18(self)) {
    return;
  }

  var_88ba1838d47c68c9 = [#"", #"", #"", #"", #"", #""];
  var_c73a950577cbc0f6 = [0, 0, 0, 0, 0, 0];
  gobblegum_loot_id = [0, 0, 0, 0, 0, 0];

  if(self.var_690b889cd594025f.size) {
    id = 0;

    foreach(gobblegum, var_e57f715581ecf825 in self.var_690b889cd594025f) {
      if(function_c4a02a906105b45c(id, "gobble_gum_round_end_summary")) {
        break;
      }

      var_88ba1838d47c68c9[id] = gobblegum;
      var_c73a950577cbc0f6[id] = var_e57f715581ecf825.count;
      gobblegum_loot_id[id] = var_e57f715581ecf825.loot_id;
      id++;
    }
  }

  self.var_690b889cd594025f = undefined;
  info_struct = function_a0c1fda904125e64();
  self dlog_recordplayerevent("dlog_event_zm_player_gobble_gum_round_summary", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round", self.var_3c234268ba458c77.round, "matchtime_ms", self.var_3c234268ba458c77.matchtime_ms, "earn_timer_remaining", self.var_3c234268ba458c77.earn_timer_remaining, "gobblegum_earned_1", var_88ba1838d47c68c9[0] ?? #"", "gobblegum_earned_1_count", var_c73a950577cbc0f6[0] ?? 0, "gobblegum_earned_1_loot_id", gobblegum_loot_id[0] ?? 0, "gobblegum_earned_2", var_88ba1838d47c68c9[1] ?? #"", "gobblegum_earned_2_count", var_c73a950577cbc0f6[1] ?? 0, "gobblegum_earned_2_loot_id", gobblegum_loot_id[1] ?? 0, "gobblegum_earned_3", var_88ba1838d47c68c9[2] ?? #"", "gobblegum_earned_3_count", var_c73a950577cbc0f6[2] ?? 0, "gobblegum_earned_3_loot_id", gobblegum_loot_id[2] ?? 0, "gobblegum_earned_4", var_88ba1838d47c68c9[3] ?? #"", "gobblegum_earned_4_count", var_c73a950577cbc0f6[3] ?? 0, "gobblegum_earned_4_loot_id", gobblegum_loot_id[3] ?? 0, "gobblegum_earned_5", var_88ba1838d47c68c9[4] ?? #"", "gobblegum_earned_5_count", var_c73a950577cbc0f6[4] ?? 0, "gobblegum_earned_5_loot_id", gobblegum_loot_id[4] ?? 0, "gobblegum_earned_6", var_88ba1838d47c68c9[5] ?? #"", "gobblegum_earned_6_count", var_c73a950577cbc0f6[5] ?? 0, "gobblegum_earned_6_loot_id", gobblegum_loot_id[5] ?? 0]);
  self.var_3c234268ba458c77 = undefined;
}

function private function_95155715712f4760(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(!isDefined(params.gobblegum)) {
    println("<dev string:x11b>");
    return;
  }

  var_4da6e3a7f5f34043 = params.gobblegum;
  lootid = params.item_id ?? level.gobblegums[var_4da6e3a7f5f34043].lootid ?? 0;
  count = params.count ?? 1;
  source = #"gameplay";
  pos = self.origin;

  if(count > 0) {
    if(isDefined(self.var_690b889cd594025f)) {
      if(!isDefined(self.var_690b889cd594025f[var_4da6e3a7f5f34043])) {
        self.var_690b889cd594025f[var_4da6e3a7f5f34043] = {
          #count: 0, #loot_id: lootid
        };
      }

      self.var_690b889cd594025f[var_4da6e3a7f5f34043].count += count;
    }
  }

  if(!isxhash(var_4da6e3a7f5f34043)) {
    var_4da6e3a7f5f34043 = getxhash(var_4da6e3a7f5f34043);
  }

  earn_timer_remaining = 2147483647;

  if(utility::issharedfuncdefined(#"hash_be28122e3a96907e", #"hash_ced75e023f3c8a20")) {
    earn_timer_remaining = utility::callsharedfunc(#"hash_be28122e3a96907e", #"hash_ced75e023f3c8a20");
  }

  zone_name = #"";

  if(level.zone_manager) {
    current_zone = zone_manager::get_current_zone();
    zone_name = current_zone.script_zone_name ?? #"";
  }

  if(!isxhash(zone_name)) {
    zone_name = getxhash(zone_name);
  }

  info_struct = function_a0c1fda904125e64();
  earn_rate_multiplier = getdvarfloat(@ "hash_a4bd3657b64a4479", 1);

  if(count > 0) {
    self dlog_recordplayerevent("dlog_event_zm_player_gobble_gum_gain", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round", info_struct.round_number, "matchtime_ms", info_struct.time, "gobblegum_name_s", var_4da6e3a7f5f34043, "gobblegum_loot_id", lootid, "earn_timer_remaining", earn_timer_remaining, "source", source, "pos_x", pos[0], "pos_y", pos[1], "pos_z", pos[2], "map_location_name", zone_name, "count", count, "earn_rate_multiplier", earn_rate_multiplier]);
  }

  Consumed = count < 0 ? 1 : 0;
  inventory_count = params.inventory_count ?? 0;

  if(Consumed) {
    count *= -1;
  }

  self dlog_recordplayerevent("zm_gobble_gum_player_inventory_snapshot", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round", info_struct.round_number, "matchtime_ms", info_struct.time, "gobblegum_name", var_4da6e3a7f5f34043, "consumed", Consumed, "count", count, "inventory_count", inventory_count]);
}

function private on_crafting_item_success(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(!isDefined(params.item.itemref)) {
    println("<dev string:x15d>");
    return;
  }

  item_ref = params.item.itemref;

  if(!isxhash(item_ref)) {
    item_ref = getxhash(item_ref);
  }

  info_struct = function_a0c1fda904125e64();
  client_uno_id = self getplayerunoid();
  cost = params.item.cost ?? 0;
  currency = function_5500181132dcbc51(params.item.currency);
  dlog_recordevent("dlog_event_zm_crafting_item", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round", info_struct.round_number, "matchtime_ms", info_struct.time, "crafting_item_s", item_ref, "quantity", 1, "client_uno_id", client_uno_id, "purchase_cost", cost, "currency", currency, "pos_x", self.origin[0], "pos_y", self.origin[1], "pos_z", self.origin[2]]);
}

function private function_ea66d883fce134f3() {
  round_number = level.var_6781718da4f78d1c.roundnumber ?? 0;

  if(level.var_f7889be36863fb43 == round_number) {
    return;
  }

  level.var_f7889be36863fb43 = round_number;
  map_name = game_utility::getmapname();
  var_863d84e9f8293f69 = getxhashasset(map_name);

  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    if(!player game_utility_mp::rankingenabled() || !player hasplayerdata()) {
      println("<dev string:x19e>");
      continue;
    }

    if(player function_54e27e310decc20e()) {
      println("<dev string:x1d0>" + player.name + "<dev string:x1da>");
      continue;
    }

    var_d6d19bb959114fd4 = int(player getplayerdata(level.var_6f9b00680ed002d8, "mapsHighestRound", var_863d84e9f8293f69) ?? 0);

    if(round_number > var_d6d19bb959114fd4) {
      println("<dev string:x221>" + player.name + "<dev string:x239>" + var_d6d19bb959114fd4 + "<dev string:x25a>" + round_number);
      player setplayerdata(level.var_6f9b00680ed002d8, "mapsHighestRound", var_863d84e9f8293f69, round_number);
      var_d6d19bb959114fd4 = round_number;
    }

    var_b4f557ec285dc5f1 = int(player getplayerdata(level.var_6f9b00680ed002d8, "highestRound") ?? 0);

    if(var_d6d19bb959114fd4 > var_b4f557ec285dc5f1) {
      println("<dev string:x221>" + player.name + "<dev string:x25f>" + var_b4f557ec285dc5f1 + "<dev string:x25a>" + round_number);
      player setplayerdata(level.var_6f9b00680ed002d8, "highestRound", var_d6d19bb959114fd4);
    }
  }
}

function private function_9ea44a04b8b3fff(endreason) {
  function_cd15bd922e271ec6(endreason);
  function_66e4dab1aabdabb4(undefined, undefined, endreason);
  info_struct = function_a0c1fda904125e64();
  is_ranked = 0;

  if(level.leagueplaymatch || level.var_309e3d9dac389de6) {
    is_ranked = 1;
  }

  utc_start_time_s = game["telemetry"].utc_start_time_s ?? 0;
  utc_end_time_s = getsystemtime();
  total_player_connections = game["telemetry"].total_player_connections ?? 0;
  is_save_reload = level.var_a61a85ad97fb6fae.var_cccdb0a426251ee0 ?? 0;
  life_count = game["telemetry"].life_count ?? 0;
  is_solo_match = isdedicatedserver() ? zm_save::function_7f95062d1bfe23b5() : 0;
  solo_paused_time_ms = function_e3cd85eead6e1fc7();
  is_one_party_playlist = function_7a3d4348b3110c54();
  pause_timer_expired = game["telemetry"].var_dfe2eb9a94da993c ?? 0;
  save_and_end_game_for_pause_expired = game["telemetry"].save_and_end_game_for_pause_expired ?? 0;
  dlog_recordevent("dlog_event_zm_server_match_end", ["utc_start_time_s", utc_start_time_s, "utc_end_time_s", utc_end_time_s, "map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "matchtime_ms", info_struct.time, "is_ranked", is_ranked, "round_number", info_struct.round_number, "end_reason", endreason, "total_player_connections", total_player_connections, "is_save_reload", is_save_reload, "life_count", life_count, "is_solo_match", is_solo_match, "solo_paused_time_ms", solo_paused_time_ms, "pause_timer_expired", pause_timer_expired, "save_and_end_game_for_pause_expired", save_and_end_game_for_pause_expired, "is_one_party_playlist", is_one_party_playlist]);
}

function function_765b8058cc2bd0a4() {
  info_struct = function_a0c1fda904125e64();
  is_save_reload = level.var_a61a85ad97fb6fae.var_cccdb0a426251ee0 ?? 0;
  is_solo_match = isdedicatedserver() ? zm_save::function_7f95062d1bfe23b5() : 0;
  is_one_party_playlist = function_7a3d4348b3110c54();
  var_1563f28588e5b73b = 0;
  is_godmode_detected = 0;

  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    if(!player val::get("damage")) {
      is_godmode_detected = 1;
    }

    if(player val::get("ignoreme")) {
      var_1563f28588e5b73b = 1;
    }
  }

  dlog_recordevent("dlog_event_zm_server_time_limit_reached", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "matchtime_ms", info_struct.time, "round_number", info_struct.round_number, "is_save_reload", is_save_reload, "is_solo_match", is_solo_match, "is_notarget_detected", var_1563f28588e5b73b, "is_godmode_detected", is_godmode_detected, "is_one_party_playlist", is_one_party_playlist]);
}

function private function_7f5716af327d3cf6(params) {
  if(!isPlayer(self)) {
    return;
  }

  var_1f9051c606e4fd18 = params.perkref;

  if(!isDefined(var_1f9051c606e4fd18)) {
    println("<dev string:x284>");
    return;
  }

  if(!isxhash(var_1f9051c606e4fd18)) {
    var_1f9051c606e4fd18 = getxhash(var_1f9051c606e4fd18);
  }

  info_struct = function_a0c1fda904125e64();
  client_uno_id = self getplayerunoid();
  cost = params.cost ?? 0;
  currency = function_5500181132dcbc51(params.currency);
  source = params.source ? getxhash(params.source) : #"unknown";
  dlog_recordevent("dlog_event_zm_perk_purchased", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round", info_struct.round_number, "matchtime_ms", info_struct.time, "perk_name_s", var_1f9051c606e4fd18, "quantity", 1, "client_uno_id", client_uno_id, "purchase_cost", cost, "currency", currency, "source", source, "pos_x", self.origin[0], "pos_y", self.origin[1], "pos_z", self.origin[2]]);
}

function on_round_start(params) {
  function_ea66d883fce134f3();
  function_47e6a28fd2e41e7();
}

function on_round_end(params) {
  function_918d05a240510f66();
  function_6f017376470f06e2();
  wait 0.1;
  function_ea66d883fce134f3();
}

function private function_b1a70274e9508a18(params) {
  self.var_35e9ae50a0fb2492 = 1;

  if(isent(self.attacker) && isagent(self.attacker)) {
    subclass = self.attacker.subclass ?? "unknown";
    weapon_name = params.objweapon.basename ?? self.attacker.weapon.basename ?? "none";
    telemetry = self.pers["telemetry"];
    telemetry.var_e550ff4c99e1b348 = {
      #weapon_name: weapon_name, #subclass: subclass
    };
    function_fd02e404e7ca62dc(1, 0, 0);
  }
}

function private function_918d05a240510f66() {
  foreach(player in level.players) {
    function_31af6ca7b959eeec(player);
  }
}

function function_31af6ca7b959eeec(player) {
  if(!isDefined(player.pers["telemetry"].life.life_index)) {
    return;
  }

  round_number = level.var_6781718da4f78d1c.roundnumber ?? 0;

  if(player.pers["telemetry"].var_6b2273b21d7d8bb7 >= round_number) {
    return;
  }

  if(!player.var_35e9ae50a0fb2492) {
    player.pers["telemetry"].var_d6e5bf2becd1494e++;
  }

  player.pers["telemetry"].var_6b2273b21d7d8bb7 = round_number;
  player.var_35e9ae50a0fb2492 = undefined;
}

function private function_47e6a28fd2e41e7() {
  info_struct = function_a0c1fda904125e64();

  foreach(player in level.players) {
    telemetry = player.pers["telemetry"];
    summary = player.pers["summary"];
    var_935d069f7575cae = [];
    var_935d069f7575cae["door_buys"] = player.var_dca93285457bf509 ?? 0;
    var_935d069f7575cae["revives"] = player.revivecount ?? 0;
    var_935d069f7575cae["eliminations"] = telemetry.eliminations;
    var_935d069f7575cae["normal_eliminations"] = telemetry.normal_eliminations;
    var_935d069f7575cae["elite_eliminations"] = telemetry.elite_eliminations;
    var_935d069f7575cae["special_eliminations"] = telemetry.special_eliminations;
    var_935d069f7575cae["boss_eliminations"] = telemetry.boss_eliminations;
    var_935d069f7575cae["critical_kills"] = telemetry.critical_kills;
    var_935d069f7575cae["non_critical_kills"] = telemetry.non_critical_kills;
    var_935d069f7575cae["pap_weapon_elims"] = telemetry.pap_weapon_elims;
    var_935d069f7575cae["legendary_weapon_elims"] = telemetry.legendary_weapon_elims;
    var_935d069f7575cae["one_shot_kills"] = telemetry.one_shot_kills;
    var_935d069f7575cae["base_zombie_kills"] = telemetry.base_zombie_kills;
    var_935d069f7575cae["base_zombie_eliminations"] = telemetry.base_zombie_eliminations;
    var_935d069f7575cae["light_armor_zombie_kills"] = telemetry.light_armor_zombie_kills;
    var_935d069f7575cae["light_armor_zombie_eliminations"] = telemetry.light_armor_zombie_eliminations;
    var_935d069f7575cae["heavy_armor_zombie_kills"] = telemetry.heavy_armor_zombie_kills;
    var_935d069f7575cae["heavy_armor_zombie_eliminations"] = telemetry.heavy_armor_zombie_eliminations;
    var_935d069f7575cae["vermin_kills"] = telemetry.vermin_kills;
    var_935d069f7575cae["vermin_eliminations"] = telemetry.vermin_eliminations;
    var_935d069f7575cae["abomination_kills"] = telemetry.abomination_kills;
    var_935d069f7575cae["abomination_eliminations"] = telemetry.abomination_eliminations;
    var_935d069f7575cae["mangler_kills"] = telemetry.mangler_kills;
    var_935d069f7575cae["mangler_eliminations"] = telemetry.mangler_eliminations;
    var_935d069f7575cae["parasite_kills"] = telemetry.parasite_kills;
    var_935d069f7575cae["parasite_eliminations"] = telemetry.parasite_eliminations;
    var_935d069f7575cae["amalgam_kills"] = telemetry.amalgam_kills;
    var_935d069f7575cae["amalgam_eliminations"] = telemetry.amalgam_eliminations;
    var_935d069f7575cae["gh_kills"] = telemetry.var_4d8921ec69b211ad;
    var_935d069f7575cae["gh_eliminations"] = telemetry.var_e64805a264d4c5b2;
    var_935d069f7575cae["mi_kills"] = telemetry.var_eefda9d57707cf1;
    var_935d069f7575cae["mi_eliminations"] = telemetry.var_f7c700bc586f7b66;
    var_935d069f7575cae["di_kills"] = telemetry.var_324d7d5019b9c6c3;
    var_935d069f7575cae["di_eliminations"] = telemetry.var_a62d62362a5bd624;
    var_935d069f7575cae["boss_kala_kills"] = telemetry.boss_kala_kills;
    var_935d069f7575cae["boss_kala_eliminations"] = telemetry.boss_kala_eliminations;
    var_935d069f7575cae["weapon_stats_count"] = telemetry.player_weapon_stats_count;
    var_935d069f7575cae["equipment_stats_count"] = telemetry.player_equipment_stats_count;
    var_935d069f7575cae["killstreak_stats_count"] = telemetry.player_killstreak_stats_count;
    var_935d069f7575cae["field_upgrade_stats_count"] = telemetry.player_field_upgrade_stats_count;
    var_935d069f7575cae["perk_stats_count"] = telemetry.player_perk_stats_count;
    var_935d069f7575cae["ammo_mod_stats_count"] = telemetry.player_ammo_mod_stats_count;
    var_935d069f7575cae["augment_stats_count"] = telemetry.player_augment_stats_count;
    var_935d069f7575cae["rankxp"] = player utility::callsharedfunc(#"stats", #"getpersstat", "rankxp") ?? 0;
    var_935d069f7575cae["rank"] = player progression_utility::getrank() ?? 0;
    var_935d069f7575cae["total_xp"] = player.pers["rankXpEarnedThisMatch"] ?? 0;
    var_935d069f7575cae["score_xp"] = summary["score"] ?? 0;
    var_935d069f7575cae["challenge_xp"] = summary["challenge"] ?? 0;
    var_935d069f7575cae["match_xp"] = summary["match"] ?? 0;
    var_935d069f7575cae["medal_xp"] = summary["medal"] ?? 0;
    var_935d069f7575cae["bonus_xp"] = summary["bonusXP"] ?? 0;
    var_935d069f7575cae["misc_xp"] = summary["misc"] ?? 0;
    var_935d069f7575cae["accolade_xp"] = summary["accolade"] ?? 0;
    var_935d069f7575cae["weapon_xp"] = summary["weaponXP"] ?? 0;
    var_935d069f7575cae["operator_xp"] = summary["operatorXP"] ?? 0;
    var_935d069f7575cae["clan_xp"] = summary["clanXP"] ?? 0;
    var_935d069f7575cae["battlepass_xp"] = summary["battlepassXP"] ?? 0;
    var_935d069f7575cae["essence_acquired"] = summary["essence_acquired"] ?? 0;
    var_935d069f7575cae["essence_spent"] = summary["essence_spent"] ?? 0;
    var_935d069f7575cae["salvage_acquired"] = summary["salvage_acquired"] ?? 0;
    var_935d069f7575cae["salvage_spent"] = summary["salvage_spent"] ?? 0;
    var_935d069f7575cae["round_time"] = info_struct.time;
    telemetry.var_935d069f7575cae = var_935d069f7575cae;
    round_dup_times = telemetry.round_dup_times ?? 0;

    if(telemetry.var_5ce6c8eefe9a167b == info_struct.round_number) {
      round_dup_times++;
      telemetry.round_dup_times = round_dup_times;
    } else {
      telemetry.round_dup_times = 0;
      round_dup_times = 0;
    }

    telemetry.var_5ce6c8eefe9a167b = info_struct.round_number;
    var_935d069f7575cae["round_dup_times"] = round_dup_times;
    var_df2ad4e0f57c34eb = ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round_number", info_struct.round_number];

    foreach(k, v in var_935d069f7575cae) {
      var_df2ad4e0f57c34eb[var_df2ad4e0f57c34eb.size] = k;
      var_df2ad4e0f57c34eb[var_df2ad4e0f57c34eb.size] = v;
    }

    player dlog_recordplayerevent("dlog_event_zm_player_round_start", var_df2ad4e0f57c34eb);
  }
}

function private function_6f017376470f06e2() {
  foreach(player in level.players) {
    function_694e0e4840da1b95(player);
  }
}

function private function_694e0e4840da1b95(player) {
  info_struct = function_a0c1fda904125e64();
  telemetry = player.pers["telemetry"];
  summary = player.pers["summary"];
  var_75996ab55fff67c1 = [];
  var_75996ab55fff67c1["door_buys"] = player.var_dca93285457bf509 ?? 0;
  var_75996ab55fff67c1["revives"] = player.revivecount ?? 0;
  var_75996ab55fff67c1["eliminations"] = telemetry.eliminations;
  var_75996ab55fff67c1["normal_eliminations"] = telemetry.normal_eliminations;
  var_75996ab55fff67c1["elite_eliminations"] = telemetry.elite_eliminations;
  var_75996ab55fff67c1["special_eliminations"] = telemetry.special_eliminations;
  var_75996ab55fff67c1["boss_eliminations"] = telemetry.boss_eliminations;
  var_75996ab55fff67c1["critical_kills"] = telemetry.critical_kills;
  var_75996ab55fff67c1["non_critical_kills"] = telemetry.non_critical_kills;
  var_75996ab55fff67c1["pap_weapon_elims"] = telemetry.pap_weapon_elims;
  var_75996ab55fff67c1["legendary_weapon_elims"] = telemetry.legendary_weapon_elims;
  var_75996ab55fff67c1["one_shot_kills"] = telemetry.one_shot_kills;
  var_75996ab55fff67c1["base_zombie_kills"] = telemetry.base_zombie_kills;
  var_75996ab55fff67c1["base_zombie_eliminations"] = telemetry.base_zombie_eliminations;
  var_75996ab55fff67c1["light_armor_zombie_kills"] = telemetry.light_armor_zombie_kills;
  var_75996ab55fff67c1["light_armor_zombie_eliminations"] = telemetry.light_armor_zombie_eliminations;
  var_75996ab55fff67c1["heavy_armor_zombie_kills"] = telemetry.heavy_armor_zombie_kills;
  var_75996ab55fff67c1["heavy_armor_zombie_eliminations"] = telemetry.heavy_armor_zombie_eliminations;
  var_75996ab55fff67c1["vermin_kills"] = telemetry.vermin_kills;
  var_75996ab55fff67c1["vermin_eliminations"] = telemetry.vermin_eliminations;
  var_75996ab55fff67c1["abomination_kills"] = telemetry.abomination_kills;
  var_75996ab55fff67c1["abomination_eliminations"] = telemetry.abomination_eliminations;
  var_75996ab55fff67c1["mangler_kills"] = telemetry.mangler_kills;
  var_75996ab55fff67c1["mangler_eliminations"] = telemetry.mangler_eliminations;
  var_75996ab55fff67c1["parasite_kills"] = telemetry.parasite_kills;
  var_75996ab55fff67c1["parasite_eliminations"] = telemetry.parasite_eliminations;
  var_75996ab55fff67c1["amalgam_kills"] = telemetry.amalgam_kills;
  var_75996ab55fff67c1["amalgam_eliminations"] = telemetry.amalgam_eliminations;
  var_75996ab55fff67c1["gh_kills"] = telemetry.var_4d8921ec69b211ad;
  var_75996ab55fff67c1["gh_eliminations"] = telemetry.var_e64805a264d4c5b2;
  var_75996ab55fff67c1["mi_kills"] = telemetry.var_eefda9d57707cf1;
  var_75996ab55fff67c1["mi_eliminations"] = telemetry.var_f7c700bc586f7b66;
  var_75996ab55fff67c1["di_kills"] = telemetry.var_324d7d5019b9c6c3;
  var_75996ab55fff67c1["di_eliminations"] = telemetry.var_a62d62362a5bd624;
  var_75996ab55fff67c1["boss_kala_kills"] = telemetry.boss_kala_kills;
  var_75996ab55fff67c1["boss_kala_eliminations"] = telemetry.boss_kala_eliminations;
  var_75996ab55fff67c1["weapon_stats_count"] = telemetry.player_weapon_stats_count;
  var_75996ab55fff67c1["equipment_stats_count"] = telemetry.player_equipment_stats_count;
  var_75996ab55fff67c1["killstreak_stats_count"] = telemetry.player_killstreak_stats_count;
  var_75996ab55fff67c1["field_upgrade_stats_count"] = telemetry.player_field_upgrade_stats_count;
  var_75996ab55fff67c1["perk_stats_count"] = telemetry.player_perk_stats_count;
  var_75996ab55fff67c1["ammo_mod_stats_count"] = telemetry.player_ammo_mod_stats_count;
  var_75996ab55fff67c1["augment_stats_count"] = telemetry.player_augment_stats_count;
  var_75996ab55fff67c1["rankxp"] = player utility::callsharedfunc(#"stats", #"getpersstat", "rankxp") ?? 0;
  var_75996ab55fff67c1["rank"] = player progression_utility::getrank() ?? 0;
  var_75996ab55fff67c1["total_xp"] = player.pers["rankXpEarnedThisMatch"] ?? 0;
  var_75996ab55fff67c1["score_xp"] = summary["score"] ?? 0;
  var_75996ab55fff67c1["challenge_xp"] = summary["challenge"] ?? 0;
  var_75996ab55fff67c1["match_xp"] = summary["match"] ?? 0;
  var_75996ab55fff67c1["medal_xp"] = summary["medal"] ?? 0;
  var_75996ab55fff67c1["bonus_xp"] = summary["bonusXP"] ?? 0;
  var_75996ab55fff67c1["misc_xp"] = summary["misc"] ?? 0;
  var_75996ab55fff67c1["accolade_xp"] = summary["accolade"] ?? 0;
  var_75996ab55fff67c1["weapon_xp"] = summary["weaponXP"] ?? 0;
  var_75996ab55fff67c1["operator_xp"] = summary["operatorXP"] ?? 0;
  var_75996ab55fff67c1["clan_xp"] = summary["clanXP"] ?? 0;
  var_75996ab55fff67c1["battlepass_xp"] = summary["battlepassXP"] ?? 0;
  var_75996ab55fff67c1["essence_acquired"] = summary["essence_acquired"] ?? 0;
  var_75996ab55fff67c1["essence_spent"] = summary["essence_spent"] ?? 0;
  var_75996ab55fff67c1["salvage_acquired"] = summary["salvage_acquired"] ?? 0;
  var_75996ab55fff67c1["salvage_spent"] = summary["salvage_spent"] ?? 0;
  var_75996ab55fff67c1["round_time"] = info_struct.time;
  var_91018d7427dd8ab9 = [];

  foreach(k, v in var_75996ab55fff67c1) {
    var_91018d7427dd8ab9[k] = v - (telemetry.var_935d069f7575cae[k] ?? 0);
  }

  var_df2ad4e0f57c34eb = ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round_number", info_struct.round_number];
  round_dup_times = telemetry.round_dup_times ?? 0;
  var_91018d7427dd8ab9["round_dup_times"] = round_dup_times;

  foreach(k, v in var_91018d7427dd8ab9) {
    var_df2ad4e0f57c34eb[var_df2ad4e0f57c34eb.size] = k;
    var_df2ad4e0f57c34eb[var_df2ad4e0f57c34eb.size] = v;
  }

  player dlog_recordplayerevent("dlog_event_zm_player_round_end", var_df2ad4e0f57c34eb);
}

function function_49c8ff5d61750ef(endreason) {
  data = {
    #endreason: endreason
  };
  telemetry_mp::function_3e3ec98784419a9f(data);
  function_9ea44a04b8b3fff(endreason);
  function_41722f8aca3979cd();
}

function function_4ffb3e65f0d4c9a3(params) {
  if(!isPlayer(self)) {
    return;
  }

  info_struct = function_a0c1fda904125e64();
  weapon = isweapon(params.weapon) ? params.weapon : self getcurrentweapon();
  weapon_name = weapon::getweaponrootname(weapon);
  var_6b13d236db23ec83 = weapon_name != "" ? getxhash(weapon_name) : #"";
  rarity = 0;
  pap_level = 0;
  ammo_mod = #"";
  upgrade_type = undefined;

  if(isDefined(params.rarity)) {
    upgrade_type = 1;
    rarity = params.rarity;
  } else if(isDefined(params.var_951c89546ec50477)) {
    upgrade_type = 2;
    pap_level = params.var_951c89546ec50477;
  } else if(isDefined(params.item)) {
    upgrade_type = 0;
    ammo_mod = getxhash(params.item);
  }

  cost = params.cost ?? 0;
  currency = function_5500181132dcbc51(params.currency);
  assert(isDefined(upgrade_type));
  self dlog_recordplayerevent("dlog_event_zm_player_weapon_upgrade", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round", info_struct.round_number, "matchtime_ms", info_struct.time, "weapon", var_6b13d236db23ec83, "upgrade_type", upgrade_type, "ammo_mod", ammo_mod, "rarity", rarity, "pap_level", pap_level, "purchase_cost", cost, "currency", currency]);
}

function function_a2c77de96cbab18c(params) {
  if(!isDefined(params.armor_level)) {
    println("<dev string:x2be>");
    return;
  }

  info_struct = function_a0c1fda904125e64();
  client_uno_id = self getplayerunoid();
  cost = params.cost ?? 0;
  currency = function_5500181132dcbc51(params.currency);
  dlog_recordevent("dlog_event_zm_armor_upgrade", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round", info_struct.round_number, "matchtime_ms", info_struct.time, "armor_level", params.armor_level, "client_uno_id", client_uno_id, "purchase_cost", cost, "currency", currency]);
}

function function_581e31151545a6c6(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(isweapon(params.objweapon)) {
    function_e378427de2038cad(params.objweapon);
    wallbuy_purchase(params);
  }
}

function private wallbuy_purchase(params) {
  info_struct = function_a0c1fda904125e64();
  var_1e6451e203b5ece3 = weapon::getweaponrootname(params.objweapon);
  var_6b13d236db23ec83 = var_1e6451e203b5ece3 != "" ? getxhash(var_1e6451e203b5ece3) : #"";
  client_uno_id = self getplayerunoid();
  cost = params.cost ?? 0;
  currency = function_5500181132dcbc51(params.currency);
  origin = self.origin;
  dlog_recordevent("dlog_event_zm_wall_buy_purchased", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round", info_struct.round_number, "matchtime_ms", info_struct.time, "client_uno_id", client_uno_id, "weapon", var_6b13d236db23ec83, "purchase_cost", cost, "currency", currency, "pos_x", origin[0], "pos_y", origin[1], "pos_z", origin[2]]);
}

function on_item_pickup(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(isweapon(params.item.weaponobj)) {
    function_e378427de2038cad(params.item.weaponobj);
  }
}

function private function_e378427de2038cad(weapon) {
  if(isnullweapon(weapon)) {
    return;
  }

  if(weapon.isalternate) {
    weapon = weapon getnoaltweapon();
  }

  if(weapon::iskillstreakweapon(weapon)) {
    return;
  }

  if(weapon_utility::isgrenadeweapon(weapon) || weapon_utility::isoffhandweapon(weapon)) {
    return;
  }

  if(weapon::isunderwaterweapon(weapon) || weapon::isclimbweapon(weapon)) {
    return;
  }

  function_894edd1f1f9a48e7(weapon);
  namespace_9f83e1fc3fb8a496::function_3e91d2222fa2419f();
}

function private function_d88b148852f4e558() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self waittill(#"giveloadout");

  if(isDefined(self.primaryweaponobj)) {
    function_894edd1f1f9a48e7(self.primaryweaponobj);
  }

  if(isDefined(self.secondaryweaponobj)) {
    function_894edd1f1f9a48e7(self.secondaryweaponobj);
  }
}

function private function_894edd1f1f9a48e7(weapon) {
  info_struct = function_a0c1fda904125e64();
  var_1e6451e203b5ece3 = weapon::getweaponrootname(weapon);
  var_6b13d236db23ec83 = var_1e6451e203b5ece3 != "" ? getxhash(var_1e6451e203b5ece3) : #"";
  self dlog_recordplayerevent("dlog_event_zm_player_weapon_acquire", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round", info_struct.round_number, "matchtime_ms", info_struct.time, "weapon", var_6b13d236db23ec83]);
}

function private function_8d01070b9d9b396f() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self waittill(#"giveloadout");
  favoriteloadout = class::savefavoriteloadout();
  info_struct = function_a0c1fda904125e64();

  if(!isDefined(favoriteloadout)) {
    return;
  }

  self dlog_recordplayerevent("dlog_event_zm_player_favorite_loadout", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "is_copied_class", favoriteloadout.iscopiedclass ?? 0, "accessory_data", getxhash(favoriteloadout.loadoutaccessorydata ?? "none"), "accessory_weapon", getxhash(favoriteloadout.loadoutaccessoryweapon ?? "none"), "archetype", getxhash(favoriteloadout.loadoutarchetype ?? "none"), "climb_weapon", getxhash(favoriteloadout.loadoutclimbweapon ?? "none"), "swim_weapon", getxhash(favoriteloadout.loadoutswimweapon ?? "none"), "equipment_primary", getxhash(favoriteloadout.loadoutequipmentprimary ?? "none"), "equipment_primary_variant_id", favoriteloadout.var_a1191d5606e653f0 ?? 0, "is_extra_equipment_primary", favoriteloadout.loadoutextraequipmentprimary ?? 0, "equipment_secondary", getxhash(favoriteloadout.loadoutequipmentsecondary ?? "none"), "equipment_secondary_variant_id", favoriteloadout.var_9481e959139fe88 ?? 0, "is_extra_equipment_secondary", favoriteloadout.loadoutextraequipmentsecondary ?? 0, "fieldupgrade1", getxhash(favoriteloadout.loadoutfieldupgrade1 ?? "none"), "fieldupgrade1_blueprintindex", favoriteloadout.var_6b08217cbc33ea5c ?? 0, "fieldupgrade2", getxhash(favoriteloadout.loadoutfieldupgrade2 ?? "none"), "fieldupgrade2_blueprintindex", favoriteloadout.var_5e73e76f67b0afed ?? 0, "super", getxhash(favoriteloadout.loadoutsuper ?? "none"), "gesture", getxhash(favoriteloadout.loadoutgesture ?? "none"), "killstreak1", getxhash(favoriteloadout.loadoutkillstreak1 ?? "none"), "killstreak1_blueprintindex", favoriteloadout.loadoutKillstreak1BlueprintIndex ?? 0, "killstreak2", getxhash(favoriteloadout.loadoutkillstreak2 ?? "none"), "killstreak2_blueprintindex", favoriteloadout.loadoutKillstreak2BlueprintIndex ?? 0, "killstreak3", getxhash(favoriteloadout.loadoutkillstreak3 ?? "none"), "killstreak3_blueprintindex", favoriteloadout.loadoutKillstreak3BlueprintIndex ?? 0, "melee_slot", getxhash(favoriteloadout.loadoutmeleeslot ?? "none"), "rigtrait", getxhash(favoriteloadout.loadoutrigtrait ?? "none"), "is_perks_from_gamemode", favoriteloadout.loadoutperksfromgamemode ?? 0, "perks", function_80ad82484296e583(favoriteloadout.loadoutperks), "extra_perks", function_80ad82484296e583(favoriteloadout.loadoutextraperks), "standard_perks", function_80ad82484296e583(favoriteloadout.loadoutstandardperks), "weapon_primary_fullname", favoriteloadout.loadoutprimaryfullname ?? "", "weapon_primary_camo", getxhash(favoriteloadout.loadoutprimarycamo ?? "none"), "weapon_primary_chroma", favoriteloadout.var_69ae546f481034e2 ?? #"", "weapon_primary_cosmetic", getxhash(favoriteloadout.loadoutprimarycosmeticattachment ?? "none"), "weapon_primary_reticle", getxhash(favoriteloadout.loadoutprimaryreticle ?? "none"), "weapon_primary_stickers", function_80ad82484296e583(favoriteloadout.loadoutprimarystickers), "weapon_primary_loot_id", favoriteloadout.loadoutprimarylootitemid ?? 0, "weapon_primary_variant_id", favoriteloadout.loadoutprimaryvariantid ?? 0, "weapon_secondary_fullname", favoriteloadout.loadoutsecondaryfullname ?? "", "weapon_secondary_camo", getxhash(favoriteloadout.loadoutsecondarycamo ?? "none"), "weapon_secondary_chroma", favoriteloadout.var_2bab3f4f3d38584a ?? #"", "weapon_secondary_cosmetic", getxhash(favoriteloadout.loadoutsecondarycosmeticattachment ?? "none"), "weapon_secondary_reticle", getxhash(favoriteloadout.loadoutsecondaryreticle ?? "none"), "weapon_secondary_stickers", function_80ad82484296e583(favoriteloadout.loadoutsecondarystickers), "weapon_secondary_loot_id", favoriteloadout.loadoutsecondarylootitemid ?? 0, "weapon_secondary_variant_id", favoriteloadout.loadoutsecondaryvariantid ?? 0, "weapon_tertiary_fullname", favoriteloadout.var_441e64c50e9d846a ?? "", "weapon_tertiary_camo", getxhash(favoriteloadout.loadouttertiarycamo ?? "none"), "weapon_tertiary_chroma", favoriteloadout.var_de6bc6d1e7c111ea ?? #"", "weapon_tertiary_cosmetic", getxhash(favoriteloadout.loadoutTertiaryCosmeticAttachment ?? "none"), "weapon_tertiary_reticle", getxhash(favoriteloadout.loadouttertiaryreticle ?? "none"), "weapon_tertiary_stickers", function_80ad82484296e583(favoriteloadout.loadoutTertiaryStickers), "weapon_tertiary_loot_id", favoriteloadout.loadoutTertiaryLootItemID ?? 0, "weapon_tertiary_variant_id", favoriteloadout.loadouttertiaryvariantid ?? 0, "is_streaks_filled", favoriteloadout.loadoutstreaksfilled ?? 0, "streak_type", getxhash(favoriteloadout.loadoutstreaktype ?? "none"), "is_using_specialist", favoriteloadout.loadoutusingspecialist ?? 0, "wildcard", getxhash(favoriteloadout.loadoutwildcard ?? "none")]);
}

function private function_80ad82484296e583(array) {
  if(!array || array.size == 0) {
    return "";
  }

  if(array.size == 1) {
    return array[0];
  }

  return function_5d044133536d0766(",", array);
}

function function_64c897e55107f435(data) {
  player = data.player;

  if(isDefined(player.pers["telemetry"].var_fa7df34e464eabdf)) {
    return;
  }

  if(!telemetry_utils::is_valid_client(player)) {
    return;
  }

  if(player.var_5a792f9fdacf9283 && !level.gameended) {
    return;
  }

  function_31af6ca7b959eeec(player);
  function_694e0e4840da1b95(player);
  function_abf3fae8f87a753f(player);
  function_bd9a8673e8cdd22d(player);
  function_9729f4a9b1d8e2c4(player);
  function_fde6233651fb779b(player);

  if(isDefined(self.var_3c234268ba458c77)) {
    function_dc5e9a38d8b1fd1e();
  }

  function_d72ad5241bab766b(player);
  function_a9ed7700ad7180b8(player);
  function_7aab4ba517a6671a(player);
  function_d81132e4ca605e4e(player);
  telemetry = player.pers["telemetry"];
  summary = player.pers["summary"];
  utc_connect_time = telemetry.utc_connect_time_s ?? 0;
  var_5526b256c7c41ec5 = getsystemtime();
  time_played = var_5526b256c7c41ec5 - utc_connect_time;
  disconnect_reason = data.disconnectreason ?? #"";
  is_ranked = 0;

  if(level.leagueplaymatch || level.var_309e3d9dac389de6) {
    is_ranked = 1;
  }

  reached_match_end = telemetry.reached_match_end ?? 0;
  exfil_success = telemetry.exfil_success ?? 0;
  exfil_failure = game["telemetry"].var_e2bafd0323376640 || telemetry.var_e2bafd0323376640 ? !exfil_success : 0;
  exfil_forced_ending = istrue(game["telemetry"].exfil_forced_ending);
  reached_match_end |= exfil_success;
  Essence = player.total_score_earned ?? 0;
  salvage = summary["salvage_acquired"] ?? 0;
  door_buys = player.var_dca93285457bf509 ?? 0;
  revives = player.revivecount ?? 0;
  is_save_reload = level.var_a61a85ad97fb6fae.var_cccdb0a426251ee0 ?? 0;
  match_id = getonlinematchid();
  mq_complete_time_ms = telemetry.mq_complete_time_ms ?? 0;

  if(is_save_reload) {
    var_efd960f3c3cf6f19 = telemetry.var_efd960f3c3cf6f19;
    Essence -= var_efd960f3c3cf6f19.Essence ?? 0;
    door_buys -= var_efd960f3c3cf6f19.door_buys ?? 0;
    revives -= var_efd960f3c3cf6f19.revives ?? 0;

    if(var_efd960f3c3cf6f19.mq_completed) {
      mq_complete_time_ms = 0;
    }

    if(isDefined(var_efd960f3c3cf6f19.match_id)) {
      match_id = var_efd960f3c3cf6f19.match_id;
    }
  }

  eliminations = telemetry.eliminations ?? 0;
  normal_eliminations = telemetry.normal_eliminations ?? 0;
  elite_eliminations = telemetry.elite_eliminations ?? 0;
  special_eliminations = telemetry.special_eliminations ?? 0;
  boss_eliminations = telemetry.boss_eliminations ?? 0;
  critical_kills = telemetry.critical_kills ?? 0;
  non_critical_kills = telemetry.non_critical_kills ?? 0;
  pap_weapon_elims = telemetry.pap_weapon_elims ?? 0;
  legendary_weapon_elims = telemetry.legendary_weapon_elims ?? 0;
  one_shot_kills = telemetry.one_shot_kills ?? 0;
  base_zombie_kills = telemetry.base_zombie_kills ?? 0;
  base_zombie_eliminations = telemetry.base_zombie_eliminations ?? 0;
  light_armor_zombie_kills = telemetry.light_armor_zombie_kills ?? 0;
  light_armor_zombie_eliminations = telemetry.light_armor_zombie_eliminations ?? 0;
  heavy_armor_zombie_kills = telemetry.heavy_armor_zombie_kills ?? 0;
  heavy_armor_zombie_eliminations = telemetry.heavy_armor_zombie_eliminations ?? 0;
  vermin_kills = telemetry.vermin_kills ?? 0;
  vermin_eliminations = telemetry.vermin_eliminations ?? 0;
  abomination_kills = telemetry.abomination_kills ?? 0;
  abomination_eliminations = telemetry.abomination_eliminations ?? 0;
  mangler_kills = telemetry.mangler_kills ?? 0;
  mangler_eliminations = telemetry.mangler_eliminations ?? 0;
  parasite_kills = telemetry.parasite_kills ?? 0;
  parasite_eliminations = telemetry.parasite_eliminations ?? 0;
  amalgam_kills = telemetry.amalgam_kills ?? 0;
  amalgam_eliminations = telemetry.amalgam_eliminations ?? 0;
  var_4d8921ec69b211ad = telemetry.var_4d8921ec69b211ad ?? 0;
  var_e64805a264d4c5b2 = telemetry.var_e64805a264d4c5b2 ?? 0;
  var_eefda9d57707cf1 = telemetry.var_eefda9d57707cf1 ?? 0;
  var_f7c700bc586f7b66 = telemetry.var_f7c700bc586f7b66 ?? 0;
  var_324d7d5019b9c6c3 = telemetry.var_324d7d5019b9c6c3 ?? 0;
  var_a62d62362a5bd624 = telemetry.var_a62d62362a5bd624 ?? 0;
  boss_kala_kills = telemetry.boss_kala_kills ?? 0;
  boss_kala_eliminations = telemetry.boss_kala_eliminations ?? 0;
  prestige_at_start = telemetry.prestige_at_start;
  player_weapon_stats_count = telemetry.player_weapon_stats_count ?? 0;
  player_equipment_stats_count = telemetry.player_equipment_stats_count ?? 0;
  player_killstreak_stats_count = telemetry.player_killstreak_stats_count ?? 0;
  player_field_upgrade_stats_count = telemetry.player_field_upgrade_stats_count ?? 0;
  prestige_at_end = player function_469682891f0123ee();
  is_solo_match = isdedicatedserver() ? zm_save::function_7f95062d1bfe23b5() : 0;
  join_later_rounds = player function_54e27e310decc20e();
  var_1e27e95550df1c60 = player.pers["rankxp"];
  current_rank = player progression_utility::getrank();
  player_xp_scale = game_utility::function_c6e89e9bd38dba2c();
  weapon_xp_scale = game_utility::function_52f600c9a675164c();
  battlepass_xp_scale = game_utility::function_846dc4e6907bc44b();
  operator_xp_scale = game_utility::function_de67813d104116b6();
  clan_xp_scale = game_utility::function_9780a6a356d5aa72();
  is_mq_complete = zm_quest::function_c52ca8306fbde85f() || telemetry.mq_completed;
  is_papq_complete = zm_quest::function_374f7d357f13d4ed();
  is_wwq_complete = zm_quest::function_bb129b51b3f383ae();
  wwuq_complete_name = zm_quest::function_fce1c478766746db() ?? "";
  wwuq_complete_name = getxhash(wwuq_complete_name);
  boss_subclass = game["telemetry"].boss_subclass ?? #"";
  var_d12dc2681c62432a = [];
  var_b47e206b19eff22f = [];
  var_6b3be541cfa5fab9 = zm_quest::function_65aed91d2528a76e();
  var_c593acc218da1c7f = 0;

  foreach(var_9141b198d93fdae2 in var_6b3be541cfa5fab9) {
    var_d12dc2681c62432a[var_c593acc218da1c7f] = var_9141b198d93fdae2.completed;
    var_b47e206b19eff22f[var_c593acc218da1c7f] = var_9141b198d93fdae2.ref;
    var_c593acc218da1c7f++;

    if(var_c593acc218da1c7f == 13) {
      break;
    }
  }

  for(i = var_c593acc218da1c7f; i < 13; i++) {
    var_d12dc2681c62432a[i] = 0;
    var_b47e206b19eff22f[i] = #"";
  }

  var_cd5c1364d1c05796 = function_14b0bdf73d37af53(player);
  solo_paused_time_ms = function_e3cd85eead6e1fc7();
  pause_timer_expired = game["telemetry"].var_dfe2eb9a94da993c ?? 0;
  save_and_end_game_for_pause_expired = game["telemetry"].save_and_end_game_for_pause_expired ?? 0;
  save_and_end_game = data.endreason == game["end_reason"]["save_and_end_game"];
  info_struct = function_a0c1fda904125e64();
  assert(var_6b3be541cfa5fab9.size <= 13, "<dev string:x2fa>" + 13 + "<dev string:x30a>" + info_struct.map_name + "<dev string:x36b>" + var_6b3be541cfa5fab9.size + "<dev string:x371>");
  var_1763b45c55dffe25 = telemetry.progression_verified ? telemetry.xp_at_start : telemetry.var_1763b45c55dffe25;
  var_51d27f89e38d9317 = telemetry.progression_verified ? telemetry.rank_at_start : telemetry.var_51d27f89e38d9317;
  lobby_id = getlobbyid() ?? "";
  is_one_party_playlist = function_7a3d4348b3110c54();
  blackcell_loyalty = telemetry.blackcell_loyalty ?? 0;
  won_grief_game = info_struct.game_type == "zm_grief" && data.winner == player.team;
  player dlog_recordplayerevent("dlog_event_zm_player_match_end", ["utc_connect_time_s", utc_connect_time, "utc_disconnect_time_s", var_5526b256c7c41ec5, "disconnect_reason", disconnect_reason, "map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "player_quit_round_number", info_struct.round_number, "matchtime_ms", info_struct.time, "is_ranked", is_ranked, "reached_match_end", reached_match_end, "exfil_success", exfil_success, "exfil_failure", exfil_failure, "exfil_forced_ending", exfil_forced_ending, "essence", Essence, "salvage", salvage, "eliminations", eliminations, "normal_eliminations", normal_eliminations, "elite_eliminations", elite_eliminations, "special_eliminations", special_eliminations, "boss_eliminations", boss_eliminations, "critical_kills", critical_kills, "non_critical_kills", non_critical_kills, "pap_weapon_elims", pap_weapon_elims, "legendary_weapon_elims", legendary_weapon_elims, "one_shot_kills", one_shot_kills, "mq_complete_time_ms", mq_complete_time_ms, "current_season", info_struct.season, "prestige_at_start", prestige_at_start, "prestige_at_end", prestige_at_end, "base_zombie_kills", base_zombie_kills, "base_zombie_eliminations", base_zombie_eliminations, "light_armor_zombie_kills", light_armor_zombie_kills, "light_armor_zombie_eliminations", light_armor_zombie_eliminations, "heavy_armor_zombie_kills", heavy_armor_zombie_kills, "heavy_armor_zombie_eliminations", heavy_armor_zombie_eliminations, "vermin_kills", vermin_kills, "vermin_eliminations", vermin_eliminations, "abomination_kills", abomination_kills, "abomination_eliminations", abomination_eliminations, "mangler_kills", mangler_kills, "mangler_eliminations", mangler_eliminations, "parasite_kills", parasite_kills, "parasite_eliminations", parasite_eliminations, "amalgam_kills", amalgam_kills, "amalgam_eliminations", amalgam_eliminations, "gh_kills", var_4d8921ec69b211ad, "gh_eliminations", var_e64805a264d4c5b2, "mi_kills", var_eefda9d57707cf1, "mi_eliminations", var_f7c700bc586f7b66, "di_kills", var_324d7d5019b9c6c3, "di_eliminations", var_a62d62362a5bd624, "boss_kala_kills", boss_kala_kills, "boss_kala_eliminations", boss_kala_eliminations, "door_buys", door_buys, "revives", revives, "is_save_reload", is_save_reload, "time_played", time_played, "player_weapon_stats_count", player_weapon_stats_count, "is_solo_match", is_solo_match, "player_equipment_stats_count", player_equipment_stats_count, "join_later_rounds", join_later_rounds, "player_killstreak_stats_count", player_killstreak_stats_count, "player_field_upgrade_stats_count", player_field_upgrade_stats_count, "player_perk_stats_count", telemetry.player_perk_stats_count ?? 0, "player_ammo_mod_stats_count", telemetry.player_ammo_mod_stats_count ?? 0, "player_augment_stats_count", telemetry.player_augment_stats_count ?? 0, "rank_at_start", var_51d27f89e38d9317 ?? 0, "rank_at_end", current_rank ?? 0, "xp_at_start", var_1763b45c55dffe25 ?? 0, "xp_at_end", var_1e27e95550df1c60 ?? 0, "total_xp", player.pers["rankXpEarnedThisMatch"] ?? 0, "score_xp", summary["score"] ?? 0, "challenge_xp", summary["challenge"] ?? 0, "match_xp", summary["match"] ?? 0, "medal_xp", summary["medal"] ?? 0, "bonus_xp", summary["bonusXP"] ?? 0, "misc_xp", summary["misc"] ?? 0, "accolade_xp", summary["accolade"] ?? 0, "player_xp_scale", player_xp_scale, "weapon_xp", summary["weaponXP"] ?? 0, "weapon_xp_scale", weapon_xp_scale, "operator_xp", summary["operatorXP"] ?? 0, "operator_xp_scale", operator_xp_scale, "clan_xp", summary["clanXP"] ?? 0, "clan_xp_scale", clan_xp_scale, "battlepass_xp", summary["battlepassXP"] ?? 0, "battlepass_xp_scale", battlepass_xp_scale, "initial_match_id", match_id, "is_mq_complete", is_mq_complete, "is_papq_complete", is_papq_complete, "is_wwq_complete", is_wwq_complete, "is_sq1_complete", var_d12dc2681c62432a[0], "sq1_name", var_b47e206b19eff22f[0], "is_sq2_complete", var_d12dc2681c62432a[1], "sq2_name", var_b47e206b19eff22f[1], "deadliest_weapon", var_cd5c1364d1c05796.deadliest_weapon, "deadliest_weapon_paplvl", var_cd5c1364d1c05796.deadliest_weapon_paplvl, "deadliest_weapon_elims", var_cd5c1364d1c05796.deadliest_weapon_elims, "deadliest_weapon_elims_pap", var_cd5c1364d1c05796.deadliest_weapon_elims_pap, "deadliest_weapon_critcal_kills", var_cd5c1364d1c05796.deadliest_weapon_critcal_kills, "deadliest_weapon_rarity", var_cd5c1364d1c05796.deadliest_weapon_rarity, "is_sq3_complete", var_d12dc2681c62432a[2], "sq3_name", var_b47e206b19eff22f[2], "is_sq4_complete", var_d12dc2681c62432a[3], "sq4_name", var_b47e206b19eff22f[3], "is_sq5_complete", var_d12dc2681c62432a[4], "sq5_name", var_b47e206b19eff22f[4], "progression_verified", telemetry.progression_verified, "solo_paused_time_ms", solo_paused_time_ms, "lobby_id", lobby_id, "pause_timer_expired", pause_timer_expired, "save_and_end_game_for_pause_expired", save_and_end_game_for_pause_expired, "save_and_end_game", save_and_end_game, "is_one_party_playlist", is_one_party_playlist, "blackcell_loyalty", blackcell_loyalty, "team", player.team ?? "allies", "won_grief_game", won_grief_game, "minor_augments_unlocked", telemetry.minor_augments_unlocked ?? 0, "major_augments_unlocked", telemetry.major_augments_unlocked ?? 0, "wwuq_complete_name", wwuq_complete_name, "boss_subclass", boss_subclass, "party_id", telemetry.party_id ?? "", "is_sq6_complete", var_d12dc2681c62432a[5], "sq6_name", var_b47e206b19eff22f[5], "is_sq7_complete", var_d12dc2681c62432a[6], "sq7_name", var_b47e206b19eff22f[6], "is_sq8_complete", var_d12dc2681c62432a[7], "sq8_name", var_b47e206b19eff22f[7], "is_sq9_complete", var_d12dc2681c62432a[8], "sq9_name", var_b47e206b19eff22f[8], "is_sq10_complete", var_d12dc2681c62432a[9], "sq10_name", var_b47e206b19eff22f[9], "is_sq11_complete", var_d12dc2681c62432a[10], "sq11_name", var_b47e206b19eff22f[10], "is_sq12_complete", var_d12dc2681c62432a[11], "sq12_name", var_b47e206b19eff22f[11], "is_sq13_complete", var_d12dc2681c62432a[12], "sq13_name", var_b47e206b19eff22f[12]]);

  if(is_save_reload && data.endreason != game["end_reason"]["save_and_end_game"]) {
    var_efd960f3c3cf6f19 = telemetry.var_efd960f3c3cf6f19;
    Essence = player.total_score_earned ?? 0;
    salvage += var_efd960f3c3cf6f19.salvage ?? 0;
    eliminations += var_efd960f3c3cf6f19.eliminations ?? 0;
    special_eliminations += var_efd960f3c3cf6f19.special_eliminations ?? 0;
    elite_eliminations += var_efd960f3c3cf6f19.elite_eliminations ?? 0;
    boss_eliminations += var_efd960f3c3cf6f19.boss_eliminations ?? 0;
    critical_kills += var_efd960f3c3cf6f19.critical_kills ?? 0;
    pap_weapon_elims += var_efd960f3c3cf6f19.pap_weapon_elims ?? 0;
    legendary_weapon_elims += var_efd960f3c3cf6f19.legendary_weapon_elims ?? 0;
    one_shot_kills += var_efd960f3c3cf6f19.one_shot_kills ?? 0;
    time_played += var_efd960f3c3cf6f19.var_d5e7b4081071bd31 ?? 0;
    door_buys = player.var_dca93285457bf509 ?? 0;
    revives = player.revivecount ?? 0;
    mq_complete_time_ms = telemetry.mq_complete_time_ms ?? 0;
    solo_paused_time_ms += var_efd960f3c3cf6f19.solo_paused_time_ms ?? 0;
    player dlog_recordplayerevent("dlog_event_zm_player_match_end_aggregated", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "essence", Essence, "salvage", salvage, "eliminations", eliminations, "elite_eliminations", elite_eliminations, "special_eliminations", special_eliminations, "boss_eliminations", boss_eliminations, "critical_kills", critical_kills, "pap_weapon_elims", pap_weapon_elims, "legendary_weapon_elims", legendary_weapon_elims, "one_shot_kills", one_shot_kills, "mq_complete_time_ms", mq_complete_time_ms, "time_played", time_played, "door_buys", door_buys, "revives", revives, "initial_match_id", match_id, "is_mq_complete", is_mq_complete, "is_papq_complete", is_papq_complete, "is_wwq_complete", is_wwq_complete, "is_sq1_complete", var_d12dc2681c62432a[0], "sq1_name", var_b47e206b19eff22f[0], "is_sq2_complete", var_d12dc2681c62432a[1], "sq2_name", var_b47e206b19eff22f[1], "is_sq3_complete", var_d12dc2681c62432a[2], "sq3_name", var_b47e206b19eff22f[2], "is_sq4_complete", var_d12dc2681c62432a[3], "sq4_name", var_b47e206b19eff22f[3], "is_sq5_complete", var_d12dc2681c62432a[4], "sq5_name", var_b47e206b19eff22f[4], "solo_paused_time_ms", solo_paused_time_ms, "wwuq_complete_name", wwuq_complete_name, "boss_subclass", boss_subclass, "is_sq6_complete", var_d12dc2681c62432a[5], "sq6_name", var_b47e206b19eff22f[5], "is_sq7_complete", var_d12dc2681c62432a[6], "sq7_name", var_b47e206b19eff22f[6], "is_sq8_complete", var_d12dc2681c62432a[7], "sq8_name", var_b47e206b19eff22f[7], "is_sq9_complete", var_d12dc2681c62432a[8], "sq9_name", var_b47e206b19eff22f[8], "is_sq10_complete", var_d12dc2681c62432a[9], "sq10_name", var_b47e206b19eff22f[9], "is_sq11_complete", var_d12dc2681c62432a[10], "sq11_name", var_b47e206b19eff22f[10], "is_sq12_complete", var_d12dc2681c62432a[11], "sq12_name", var_b47e206b19eff22f[11], "is_sq13_complete", var_d12dc2681c62432a[12], "sq13_name", var_b47e206b19eff22f[12]]);
  }

  telemetry.var_fa7df34e464eabdf = 1;
}

function private function_14b0bdf73d37af53(player) {
  deadliest_weapon = #"none";
  deadliest_weapon_paplvl = 0;
  deadliest_weapon_elims = 0;
  deadliest_weapon_elims_pap = 0;
  deadliest_weapon_critcal_kills = 0;
  deadliest_weapon_rarity = 0;
  var_992769da1fcb6f42 = player.pers[#"hash_7d015fca55bb5c7"].weaponstats;

  if(isDefined(var_992769da1fcb6f42)) {
    foreach(weaponname, weaponstats in var_992769da1fcb6f42) {
      if(!(isDefined(weaponstats.elims) && isDefined(weaponstats.var_ef4475d810a1ca18))) {
        continue;
      }

      if(!isDefined(deadliest_weapon) || weaponstats.elims > deadliest_weapon_elims || weaponstats.elims == deadliest_weapon_elims && deadliest_weapon_critcal_kills < weaponstats.var_ef4475d810a1ca18) {
        deadliest_weapon = getxhash(weaponname);
        deadliest_weapon_paplvl = weaponstats.PAPlvl ?? 0;
        deadliest_weapon_elims = weaponstats.elims ?? 0;
        deadliest_weapon_elims_pap = weaponstats.var_2b26ae69b9f6c39b ?? 0;
        deadliest_weapon_critcal_kills = weaponstats.var_ef4475d810a1ca18 ?? 0;
        deadliest_weapon_rarity = weaponstats.rarity ?? 0;
      }
    }
  }

  return {
    #deadliest_weapon_rarity: deadliest_weapon_rarity, #deadliest_weapon_critcal_kills: deadliest_weapon_critcal_kills, #deadliest_weapon_elims_pap: deadliest_weapon_elims_pap, #deadliest_weapon_elims: deadliest_weapon_elims, #deadliest_weapon_paplvl: deadliest_weapon_paplvl, #deadliest_weapon: deadliest_weapon
  };
}

function function_54e27e310decc20e() {
  return self.pers["telemetry"].join_round_number >= 10;
}

function on_player_disconnect(data) {
  if(data.player.hasseenendgamesplash) {
    telemetry_utils::function_c54601d44e7b8e8a(data.player);
  }

  function_64c897e55107f435(data);
}

function function_e56b816cb993cd62(params) {
  var_957e9d25e3f9e03 = params.var_957e9d25e3f9e03 ?? level.players;

  foreach(player in var_957e9d25e3f9e03) {
    if(!isPlayer(player)) {
      continue;
    }

    player.pers["telemetry"].exfil_success = 1;
  }
}

function function_bec4471aa87cccfa(params) {
  if(isDefined(params.var_957e9d25e3f9e03)) {
    foreach(player in params.var_957e9d25e3f9e03) {
      if(!isPlayer(player)) {
        continue;
      }

      player.pers["telemetry"].var_e2bafd0323376640 = 1;
    }

    return;
  }

  if(isDefined(game["telemetry"])) {
    game["telemetry"].var_e2bafd0323376640 = 1;
  }
}

function private on_agent_spawned(params) {
  agent = params.agent;

  if(!isagent(agent)) {
    return;
  }

  agent.var_64bc824ee1db7366 = {
    #var_d8127c3215b4655b: [], #damage_dealt: 0
  };
}

function private function_b5178a27f638123b(sparams) {
  if(!isDefined(self.var_27e019fe6697c4a2)) {
    self.var_27e019fe6697c4a2 = [];
  }

  if(isPlayer(sparams.eattacker) && isDefined(sparams.sweapon) && !isnullweapon(sparams.sweapon)) {
    weapon = sparams.sweapon;
    playerid = sparams.eattacker getentitynumber();

    if(!isDefined(self.var_27e019fe6697c4a2[playerid])) {
      self.var_27e019fe6697c4a2[playerid] = [];
    }

    if(isweapon(sparams.einflictor.glgrenadeparent)) {
      weapon = sparams.einflictor.glgrenadeparent;
    }

    var_1e6451e203b5ece3 = weapon::getweaponrootname(weapon);
    found = 0;

    foreach(i, weaponobj in self.var_27e019fe6697c4a2[playerid]) {
      var_701f659dbd27e3e2 = weapon::getweaponrootname(weapon);

      if(var_1e6451e203b5ece3 == var_701f659dbd27e3e2) {
        self.var_27e019fe6697c4a2[playerid][i] = weapon;
        found = 1;
        break;
      }
    }

    if(!found) {
      self.var_27e019fe6697c4a2[playerid][self.var_27e019fe6697c4a2[playerid].size] = weapon;
    }

    if(getdvarint(@ "hash_e742008972155619", 0)) {
      var_1e6451e203b5ece3 = weapon.basename;
    }

    if(sparams.var_ac6da6d4896af068) {
      sparams.eattacker callback::callback("perk_stats_track", {
        #highest_critical_damage: sparams.idamage, #var_ffc1674def575bfa: "specialty_deadshot"});
    }

    function_1229570834a73bba(sparams);
  }

  if(challenges::challengesenabled()) {
    return;
  }

  if(!isent(self) || !isagent(self)) {
    return;
  }

  if(isDefined(self.health) && isDefined(self.maxhealth) && self.health >= self.maxhealth) {
    self.var_d3a7b3f093df2ff1 = gettime();
  }

  if(sparams.idamage > 0 && isDefined(self.var_64bc824ee1db7366)) {
    if(!isDefined(self.var_64bc824ee1db7366.var_56d69f6ef35661b0)) {
      self.var_64bc824ee1db7366.var_56d69f6ef35661b0 = gettime();
    }

    if(isPlayer(sparams.eattacker)) {
      entity_number = sparams.eattacker getentitynumber();

      if(!arraycontains(self.var_64bc824ee1db7366.var_d8127c3215b4655b, entity_number)) {
        self.var_64bc824ee1db7366.var_d8127c3215b4655b[self.var_64bc824ee1db7366.var_d8127c3215b4655b.size] = entity_number;
      }
    }
  }
}

function private function_7a5163f949747413(ai) {
  if(!isDefined(ai.var_64bc824ee1db7366) || ai.var_48960fedb514aedd) {
    return;
  }

  var_273839cb1ba89548 = 0;

  if(isDefined(ai.aicategory)) {
    switch (ai.aicategory) {
      case #"hash_7b0e2f2ed84f34":
      case #"hash_4e47eb6c32f5b165":
      case #"hash_7e8a002ed096276c":
        var_273839cb1ba89548 = 1;
        break;
      case #"hash_8c089e813083e510":
        var_273839cb1ba89548 = randomfloat(100) < 10;
        break;
      case #"hash_84fcf5e68d7230b2":
        var_273839cb1ba89548 = randomfloat(100) < 1;
        break;
    }
  }

  if(getdvarint(@ "hash_f31ea109eb616f10", 0)) {
    var_273839cb1ba89548 = 1;
  }

  if(var_273839cb1ba89548) {
    info_struct = function_a0c1fda904125e64();
    agent_type = isDefined(ai.agent_type) ? getxhash(ai.agent_type) : #"";
    subclass = isDefined(ai.subclass) ? getxhash(ai.subclass) : #"";
    ai_category = isDefined(ai.aicategory) ? getxhash(ai.aicategory) : #"";
    survival_time_while_damaged = isDefined(ai.var_64bc824ee1db7366.var_56d69f6ef35661b0) ? gettime() - ai.var_64bc824ee1db7366.var_56d69f6ef35661b0 : 0;
    damage_dealt_during_lifespan = ai.var_64bc824ee1db7366.damage_dealt;
    number_of_player_inflictors = ai.var_64bc824ee1db7366.var_d8127c3215b4655b.size;
    throttle::throttle_wait_in_queue(level.zm_ai_stats_event_throttle, ai.var_64bc824ee1db7366);
    dlog_recordevent("dlog_event_zm_ai_stats", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round", info_struct.round_number, "agent_type", agent_type, "subclass", subclass, "ai_category", ai_category, "survival_time_while_damaged", survival_time_while_damaged, "damage_dealt_during_lifespan", damage_dealt_during_lifespan, "number_of_player_inflictors", number_of_player_inflictors]);
  }
}

function private agent_fake_defeat_health(params) {
  if(!isagent(self) || !isalive(self)) {
    return;
  }

  if(params.health_percentage > 0) {
    self.var_62e68eab9778709e = params.health_percentage;
  }
}

function private function_1229570834a73bba(sparams) {
  if(!isPlayer(sparams.eattacker) || !sparams.sweapon || isnullweapon(sparams.sweapon) || sparams.idamage == 0) {
    return;
  }

  if(!isalive(self) || self.var_d100d4b0abe9c628) {
    return;
  }

  if(self.var_62e68eab9778709e > 0 && self.maxhealth > 0) {
    health_percentage = (self.health - sparams.idamage) / self.maxhealth * 100;

    if(health_percentage <= self.var_62e68eab9778709e) {
      function_7e4e1c6c39fc475d(sparams);
      self.var_d100d4b0abe9c628 = 1;
    }
  }
}

function private function_7e4e1c6c39fc475d(sparams) {
  if(!isagent(self)) {
    return;
  }

  if(self.var_5f1f874776178f2) {
    return;
  }

  if(self.var_d100d4b0abe9c628) {
    return;
  }

  thread function_7a5163f949747413(self);
  attacker = sparams.eattacker;
  var_8a5436f40ecec352 = isPlayer(sparams.eattacker);
  var_96081149d963d11c = 0;
  var_3cfad46c36210201 = 0;
  var_b0584ef866f9e82 = 0;

  if(!var_8a5436f40ecec352 && isagent(attacker)) {
    if(attacker zombie_utils::function_bf1464d09f4e4b40()) {
      if(isPlayer(attacker.var_bd22ba6c600a23a3) || isPlayer(attacker.var_fb2e0070ae6f04e4)) {
        var_96081149d963d11c = isPlayer(attacker.var_bd22ba6c600a23a3);
        var_3cfad46c36210201 = isPlayer(attacker.var_fb2e0070ae6f04e4);
        var_b0584ef866f9e82 = var_96081149d963d11c | var_3cfad46c36210201;
        attacker = attacker.var_bd22ba6c600a23a3 ?? attacker.var_fb2e0070ae6f04e4;
        var_8a5436f40ecec352 = 1;
      }
    }
  }

  if(getdvarint(@ "hash_105995ad023048a", 0)) {
    category = self.aicategory ?? "<dev string:x37e>";
    subclass = self.subclass ?? "<dev string:x37e>";
    ent_num = self getentitynumber();

    if(var_8a5436f40ecec352) {
      println("<dev string:x383>" + ent_num + "<dev string:x3ab>" + category + "<dev string:x3b9>" + subclass + "<dev string:x3c7>" + attacker.name + "<dev string:x3d5>");
    } else {
      println("<dev string:x383>" + ent_num + "<dev string:x3ab>" + category + "<dev string:x3b9>" + subclass + "<dev string:x3d7>");
    }
  }

  if(!var_8a5436f40ecec352) {
    return;
  }

  var_1c0f36f9138191f1 = 0;
  var_5f5aa1958d08730d = 0;
  var_4d2550342c7ee775 = 0;
  var_b93d4850fa904bb7 = 0;

  if(isDefined(self.aicategory)) {
    switch (self.aicategory) {
      case #"hash_7b0e2f2ed84f34":
      case #"hash_4e47eb6c32f5b165":
        var_1c0f36f9138191f1 = 1;
        break;
      case #"hash_8c089e813083e510":
        var_5f5aa1958d08730d = 1;
        break;
      case #"hash_7e8a002ed096276c":
        if(utility::issharedfuncdefined(#"zombie", #"hash_f89adaba1f005b01")) {
          boss = utility::callsharedfunc(#"zombie", #"hash_f89adaba1f005b01");

          if(boss != self) {
            if(getdvarint(@ "hash_105995ad023048a", 0)) {
              ent_num = self getentitynumber();
              println("<dev string:x40a>" + ent_num + "<dev string:x42b>");
            }

            return;
          }
        }

        var_4d2550342c7ee775 = 1;
        break;
      default:
        var_b93d4850fa904bb7 = 1;
        break;
    }
  }

  if(!isDefined(self.var_57700436ec65d38c)) {
    self.var_57700436ec65d38c = [];
  }

  if(!isDefined(self.var_27e019fe6697c4a2)) {
    self.var_27e019fe6697c4a2 = [];
  }

  if(isweapon(sparams.einflictor.glgrenadeparent)) {
    sparams.sweapon = sparams.einflictor.glgrenadeparent;
  }

  var_3c1db2f22d068efc = isDefined(sparams.einflictor) && sparams.einflictor.weapon_name == "hellhound_molotov";

  if(var_8a5436f40ecec352 && !arraycontains(self.var_57700436ec65d38c, attacker)) {
    var_57700436ec65d38c = arraycopy(self.var_57700436ec65d38c);
    var_57700436ec65d38c[var_57700436ec65d38c.size] = attacker;

    if(isDefined(sparams.sweapon) && !isnullweapon(sparams.sweapon) && !var_b0584ef866f9e82 && !var_3c1db2f22d068efc) {
      playerid = attacker getentitynumber();
      var_27e019fe6697c4a2 = arraycopy(self.var_27e019fe6697c4a2);
      var_27e019fe6697c4a2[playerid] = [];
      var_27e019fe6697c4a2[playerid][var_27e019fe6697c4a2[playerid].size] = sparams.sweapon;
    }
  } else {
    var_57700436ec65d38c = self.var_57700436ec65d38c;
    var_27e019fe6697c4a2 = self.var_27e019fe6697c4a2;
  }

  foreach(player in var_57700436ec65d38c) {
    if(!isPlayer(player)) {
      continue;
    }

    telemetry = player.pers["telemetry"];
    telemetry.eliminations++;
    telemetry.elite_eliminations += var_1c0f36f9138191f1 ? 1 : 0;
    telemetry.special_eliminations += var_5f5aa1958d08730d ? 1 : 0;
    telemetry.boss_eliminations += var_4d2550342c7ee775 ? 1 : 0;
    telemetry.normal_eliminations += var_b93d4850fa904bb7 ? 1 : 0;
    isattacker = attacker === (player ?? 0);
    function_f5573694c8f7151e(player, isattacker);

    if(!isattacker) {
      player function_66391f59b8a839e8(self);
    }

    playerid = player getentitynumber();

    if(!var_3c1db2f22d068efc && isDefined(var_27e019fe6697c4a2[playerid]) && var_27e019fe6697c4a2[playerid].size) {
      foreach(weapon in var_27e019fe6697c4a2[playerid]) {
        if(!isnullweapon(weapon)) {
          player function_834838e020f72470(weapon, 0, var_5f5aa1958d08730d);
          var_e95a347912cfb111 = player function_e95a347912cfb111(weapon);
          var_93c23a92e9c63625 = player function_c0cf70fe5894f947(weapon, 4);
          telemetry.pap_weapon_elims += var_e95a347912cfb111 ? 1 : 0;
          telemetry.legendary_weapon_elims += var_93c23a92e9c63625 ? 1 : 0;
          telemetry_data = function_93fcb4d9faad2968(weapon);
          telemetry::function_6367d060fde50007(telemetry_data, "agent_eliminations", 1);
          var_fd561439a0bb840d = 0;

          if(function_119afdf13342bcae(weapon)) {
            var_fd561439a0bb840d = 3;
          } else if(isDefined(telemetry_data.group)) {
            switch (telemetry_data.group) {
              case #"hash_bef5ec0b3e197ae":
              case #"hash_16cf6289ab06bd30":
              case #"hash_34340d457a63e7f1":
              case #"hash_47368bc0d2ef1565":
              case #"hash_8af0086b038622b5":
              case #"hash_ab10f9c080fe4faf":
              case #"hash_c095d67337b1f5a1":
              case #"hash_cd7f87dc1cdeaa54":
                var_fd561439a0bb840d = 3;
                break;
              case #"hash_9d18adab1b65a661":
                var_fd561439a0bb840d = 1;
                break;
              case #"hash_2535634d8bb5c955":
                var_fd561439a0bb840d = 29;
                break;
              default:
                break;
            }
          }

          if(var_e95a347912cfb111 && var_fd561439a0bb840d & 1) {
            telemetry::function_6367d060fde50007(telemetry_data, "pap_eliminations", 1);
          }

          if(var_93c23a92e9c63625 && var_fd561439a0bb840d & 2) {
            telemetry::function_6367d060fde50007(telemetry_data, "legendary_eliminations", 1);
          }

          if(var_5f5aa1958d08730d && var_fd561439a0bb840d & 4) {
            telemetry::function_6367d060fde50007(telemetry_data, "special_eliminations", 1);
          }

          if(var_1c0f36f9138191f1 && var_fd561439a0bb840d & 8) {
            telemetry::function_6367d060fde50007(telemetry_data, "elite_eliminations", 1);
          }

          if(var_4d2550342c7ee775 && var_fd561439a0bb840d & 16) {
            telemetry::function_6367d060fde50007(telemetry_data, "boss_eliminations", 1);
          }

          if(isDefined(telemetry_data.var_9a1c789422e802e2) && telemetry_data.var_9a1c789422e802e2.size) {
            player update_weapon_stats(telemetry_data);
          }
        }
      }
    }
  }

  attacker function_43abe65717792893(self, sparams, var_96081149d963d11c);

  if(var_b0584ef866f9e82) {
    if(var_3cfad46c36210201) {
      function_c7fef6c6e1d8efe9({
        #inflictor: sparams.einflictor, #attacker: attacker, #victim: self
      });
    }

    return;
  }

  var_3f6f269a29e50a37 = 0;

  if(isDefined(self.last_dmg_struct)) {
    if(self.last_dmg_struct.biscritical || self.var_1480bf6f03b7e0be.biscritical) {
      attacker.pers["telemetry"].critical_kills++;
      var_3f6f269a29e50a37 = 1;

      if(!var_3c1db2f22d068efc && isDefined(sparams.sweapon) && !isnullweapon(sparams.sweapon)) {
        attacker function_834838e020f72470(sparams.sweapon, 1);
      }

      if(self.last_dmg_struct.var_ac6da6d4896af068) {
        attacker callback::callback("perk_stats_track", {
          #highest_critical_damage: self.last_dmg_struct.idamage, #stats: "critical_kills", #var_ffc1674def575bfa: "specialty_deadshot"});
      }
    } else {
      attacker.pers["telemetry"].non_critical_kills++;
    }
  }

  if(sparams.smeansofdeath == "MOD_MELEE") {
    attacker function_ff7549c2f477fdec(self);
  }

  attacker function_84059f6fafa8103e(sparams);
  attacker function_8db5dd88389306f1();
  attacker function_8838716c2c847527(sparams);
  attacker function_930c80156fab6f8(sparams);

  if(isDefined(sparams.sweapon) && !isnullweapon(sparams.sweapon)) {
    if(var_3c1db2f22d068efc) {
      return;
    }

    function_31c8a2ca329ed197({
      #weapon: sparams.sweapon, #attacker: attacker, #victim: self
    });
    weapon = sparams.sweapon;
    weapongroup = weapon::getweapongroup(weapon);
    victimstruct = spawnStruct();
    victimstruct.var_d3a7b3f093df2ff1 = self.var_d3a7b3f093df2ff1;
    victimstruct.var_e26538d32bf084ea = gettime();

    if(function_75bc0d7afac9c681(victimstruct, weapon, sparams.smeansofdeath, gettime(), weapongroup)) {
      attacker.pers["telemetry"].one_shot_kills++;
    }

    telemetry_data = function_93fcb4d9faad2968(weapon);
    var_fd561439a0bb840d = 32;

    if(!function_119afdf13342bcae(weapon) && isDefined(weapongroup)) {
      switch (weapongroup) {
        case #"hash_bef5ec0b3e197ae":
        case #"hash_16cf6289ab06bd30":
        case #"hash_34340d457a63e7f1":
        case #"hash_47368bc0d2ef1565":
        case #"hash_8af0086b038622b5":
        case #"hash_ab10f9c080fe4faf":
        case #"hash_c095d67337b1f5a1":
        case #"hash_cd7f87dc1cdeaa54":
          var_fd561439a0bb840d |= 64;
          break;
        case #"hash_9d18adab1b65a661":
          var_fd561439a0bb840d |= 1024;
          break;
        case #"hash_86b11ac21f992552":
        case #"hash_a1f27f97be15d620":
          var_fd561439a0bb840d |= 896;
          break;
        case #"hash_2535634d8bb5c955":
          var_fd561439a0bb840d |= 1024;
          break;
        default:
          break;
      }
    }

    if(var_fd561439a0bb840d & 32) {
      telemetry::function_6367d060fde50007(telemetry_data, "kills", 1);
    }

    if(var_3f6f269a29e50a37 && var_fd561439a0bb840d & 64) {
      telemetry::function_6367d060fde50007(telemetry_data, "critical_kills", 1);
    }

    if(self.Annihilated && var_fd561439a0bb840d & 1024) {
      telemetry::function_6367d060fde50007(telemetry_data, "gibs", 1);
    }

    if(var_5f5aa1958d08730d && var_fd561439a0bb840d & 128) {
      telemetry::function_6367d060fde50007(telemetry_data, "special_kills", 1);
    }

    if(var_1c0f36f9138191f1 && var_fd561439a0bb840d & 256) {
      telemetry::function_6367d060fde50007(telemetry_data, "elite_kills", 1);
    }

    if(var_4d2550342c7ee775 && var_fd561439a0bb840d & 512) {
      telemetry::function_6367d060fde50007(telemetry_data, "boss_kills", 1);
    }

    function_ecb08689b89b3df5({
      #inflictor: sparams.einflictor, #telemetry_data: telemetry_data, #weapon: weapon, #attacker: attacker, #victim: self
    });

    if(isDefined(telemetry_data.var_9a1c789422e802e2) && telemetry_data.var_9a1c789422e802e2.size) {
      attacker update_weapon_stats(telemetry_data);
    }
  }
}

function private function_93fcb4d9faad2968(weapon) {
  telemetry_data = {};
  telemetry_data.weaponname = weapon::getweaponrootname(weapon);
  telemetry_data.fullweaponname = getcompleteweaponname(weapon);
  telemetry_data.variantid = getweaponvariantindex(weapon);
  telemetry_data.weaponobj = weapon;
  weapongroup = weapon::getweapongroup(weapon);

  if(isDefined(weapongroup)) {
    telemetry_data.group = weapongroup;
  }

  return telemetry_data;
}

function private function_119afdf13342bcae(weapon) {
  weaponrootname = weapon::getweaponrootname(weapon);
  return weaponrootname == "t10_sn_p08_ultiger" || weaponrootname == "t10_pi_p14_mable" || weaponrootname == "t10_pi_p13_usugar9";
}

function private function_e95a347912cfb111(weapon) {
  if(utility::issharedfuncdefined(#"zombie", #"get_pap_level")) {
    var_951c89546ec50477 = namespace_9d8e359c3b1041e5::function_1d4087075103b248(weapon);

    if(var_951c89546ec50477 > 0) {
      return true;
    }
  }

  return false;
}

function private function_c0cf70fe5894f947(weapon, weapon_rarity) {
  rarity = namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(weapon);
  return rarity == weapon_rarity;
}

function private function_66e4331d67455370(params) {
  player = params.player;
  var_21a2c50f743c2799 = params.var_21a2c50f743c2799;
  rapidkill_count = params.rapidkill_count;
  weapon = params.weapon;

  if(!(isDefined(player) && isDefined(weapon)) || params.rapidkill_count != 5) {
    return;
  }

  if(isstring(weapon) && weapon == "none") {
    return;
  }

  if(isnullweapon(weapon)) {
    return;
  }

  if(function_683c99957f26b33f(var_21a2c50f743c2799, weapon)) {
    telemetry_data = function_93fcb4d9faad2968(weapon);
    telemetry::function_6367d060fde50007(telemetry_data, "multi_kills", 1);
    player update_weapon_stats(telemetry_data);
  }
}

function private function_683c99957f26b33f(var_21a2c50f743c2799, weapon) {
  var_1b12592aec3ad513 = 0;

  if(!weapon::isweaponequipment(weapon)) {
    if(var_21a2c50f743c2799 != "primary") {
      return;
    }

    var_1b12592aec3ad513 = 1;
  } else if(var_21a2c50f743c2799 == "combataxe_single_throw") {
    var_1b12592aec3ad513 = 1;
  }

  return var_1b12592aec3ad513;
}

function private function_b5108f2aac060a9f(params) {
  player = params.player;
  var_21a2c50f743c2799 = params.var_21a2c50f743c2799;
  rapidkill_count = params.rapidkill_count;
  weapon = params.var_62a29b648adb460d;

  if(!isDefined(player.pers["weaponStats"])) {
    return;
  }

  if(!(isDefined(player) && isDefined(weapon)) || rapidkill_count < 5) {
    return;
  }

  if(isstring(weapon) && weapon == "none") {
    return;
  }

  if(isnullweapon(weapon)) {
    return;
  }

  if(!function_683c99957f26b33f(var_21a2c50f743c2799, weapon)) {
    return;
  }

  if(weapon::iskillstreakweapon(weapon) || vehicle::isvehicleweapon(weapon) || weapon::isfistsonly(weapon)) {
    return;
  }

  weaponname = weapon::getweaponrootname(weapon);

  if(!isDefined(player.pers["weaponStats"][weaponname])) {
    return;
  }

  weaponstats = player.pers["weaponStats"][weaponname];

  if(!isDefined(weaponstats.stats["highest_multi_kills"]) || weaponstats.stats["highest_multi_kills"] < rapidkill_count) {
    weaponstats.stats["highest_multi_kills"] = rapidkill_count;
  }
}

function function_75bc0d7afac9c681(victimstruct, objweapon, meansofdeath, curtime, weapongroup) {
  if(weapongroup == "other" || weapongroup == "weapon_projectile") {
    return false;
  }

  if(meansofdeath == "MOD_MELEE" || meansofdeath == "MOD_EXPLOSIVE") {
    return false;
  }

  if(isDefined(victimstruct.var_d3a7b3f093df2ff1) && isDefined(victimstruct.var_e26538d32bf084ea)) {
    timediff = abs(victimstruct.var_d3a7b3f093df2ff1 - victimstruct.var_e26538d32bf084ea);

    if(timediff <= 25) {
      return true;
    }
  }

  return false;
}

function private function_f5573694c8f7151e(player, isattacker) {
  telemetry = player.pers["telemetry"];

  if(isattacker) {
    telemetry.kills++;
  } else {
    telemetry.assists++;
  }

  if(!isDefined(self.subclass)) {
    return;
  }

  if(issubstr(self.subclass, "zombie_base_armored_light")) {
    telemetry.light_armor_zombie_eliminations++;

    if(isattacker) {
      telemetry.light_armor_zombie_kills++;
    }

    return;
  }

  if(issubstr(self.subclass, "zombie_base_armored_heavy")) {
    telemetry.heavy_armor_zombie_eliminations++;

    if(isattacker) {
      telemetry.heavy_armor_zombie_kills++;
    }

    return;
  }

  if(issubstr(self.subclass, "zombie_base") || issubstr(self.subclass, "zombie_groundskeeper")) {
    telemetry.base_zombie_eliminations++;

    if(isattacker) {
      telemetry.base_zombie_kills++;
    }

    return;
  }

  if(issubstr(self.subclass, "zombie_vermin")) {
    telemetry.vermin_eliminations++;

    if(isattacker) {
      telemetry.vermin_kills++;
    }

    return;
  }

  if(issubstr(self.subclass, "zombie_abom")) {
    telemetry.abomination_eliminations++;

    if(isattacker) {
      telemetry.abomination_kills++;
    }

    return;
  }

  if(issubstr(self.subclass, "zombie_mangler")) {
    telemetry.mangler_eliminations++;

    if(isattacker) {
      telemetry.mangler_kills++;
    }

    return;
  }

  if(issubstr(self.subclass, "zombie_parasite")) {
    telemetry.parasite_eliminations++;

    if(isattacker) {
      telemetry.parasite_kills++;
    }

    return;
  }

  if(issubstr(self.subclass, "zombie_amalgam")) {
    telemetry.amalgam_eliminations++;

    if(isattacker) {
      telemetry.amalgam_kills++;
    }

    return;
  }

  if(issubstr(self.subclass, "zombie_ghoul")) {
    telemetry.var_e64805a264d4c5b2++;

    if(isattacker) {
      telemetry.var_4d8921ec69b211ad++;
    }

    return;
  }

  if(issubstr(self.subclass, "zombie_mimic")) {
    telemetry.var_f7c700bc586f7b66++;

    if(isattacker) {
      telemetry.var_eefda9d57707cf1++;
    }

    return;
  }

  if(issubstr(self.subclass, "zombie_disciple")) {
    telemetry.var_a62d62362a5bd624++;

    if(isattacker) {
      telemetry.var_324d7d5019b9c6c3++;
    }

    return;
  }

  if(issubstr(self.subclass, "zombie_boss_kala")) {
    telemetry.boss_kala_eliminations++;

    if(isattacker) {
      telemetry.boss_kala_kills++;
    }
  }
}

function private function_7381d07e8ca09412(params) {
  var_676da4c503aae554 = params.timestamp ?? gettime();
  start_time_ms = game["telemetry"].start_time_ms ?? 0;
  var_944f25b53d470f3f = var_676da4c503aae554 - start_time_ms;
  a_players = params.var_be82617e5e8087bd ?? level.players;

  foreach(player in a_players) {
    if(!isPlayer(player)) {
      return;
    }

    mq_progress_time_ms = player.pers["telemetry"].var_efd960f3c3cf6f19.mq_progress_time_ms ?? 0;
    player.pers["telemetry"].mq_complete_time_ms = var_944f25b53d470f3f + mq_progress_time_ms;
    player.pers["telemetry"].mq_completed = 1;
  }

  level function_66e4dab1aabdabb4(1, var_676da4c503aae554);
}

function private zm_mq_final_fight_start(params) {
  if(isDefined(game["telemetry"])) {
    info_struct = function_a0c1fda904125e64();
    game["telemetry"].var_c39fae9beec212b5 = params.timestamp ?? gettime();
    game["telemetry"].var_d58b4a901671e4c = info_struct.round_number;
    game["telemetry"].boss_subclass = getxhash(params.boss_subclass ?? "");
  }
}

function private function_66e4dab1aabdabb4(succeeded, var_676da4c503aae554, end_reason) {
  if(!isDefined(game["telemetry"].var_c39fae9beec212b5)) {
    return;
  }

  info_struct = function_a0c1fda904125e64();

  if(end_reason == game["end_reason"]["mp_faction_eliminated"]) {
    boss_fight_result = 3;
  } else {
    boss_fight_result = succeeded ? 1 : 2;
  }

  var_9c765940465788f7 = var_676da4c503aae554 ?? gettime();
  duration = var_9c765940465788f7 - game["telemetry"].var_c39fae9beec212b5;
  dlog_recordevent("dlog_event_zm_boss_fight", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "start_time_ms", game["telemetry"].var_c39fae9beec212b5, "round_number", game["telemetry"].var_d58b4a901671e4c ?? 1, "boss_fight_result", boss_fight_result, "boss_fight_duration_ms", duration, "boss_subclass", game["telemetry"].boss_subclass ?? #""]);
  game["telemetry"].var_c39fae9beec212b5 = undefined;
  game["telemetry"].var_d58b4a901671e4c = undefined;
}

function private function_5500181132dcbc51(currency) {
  if(!isstring(currency)) {
    return 0;
  }

  switch (currency) {
    case #"essence":
      return 1;
    case #"salvage":
      return 2;
    default:
      return 0;
  }
}

function private function_cee0e52302f3a66a(params) {
  function_cfc033c4a0289512(params, 0);
}

function private function_70cd0f5854ee8ace(params) {
  function_cfc033c4a0289512(params, 1);
}

function private function_cfc033c4a0289512(params, purchase_type) {
  if(!isPlayer(self)) {
    return;
  }

  info_struct = function_a0c1fda904125e64();
  client_uno_id = self getplayerunoid();
  cost = params.cost ?? 0;
  currency = function_5500181132dcbc51(params.currency);
  var_d7d2b4b8f48f6639 = params.var_d7d2b4b8f48f6639 ?? (0, 0, 0);
  dlog_recordevent("dlog_event_zm_door_buy_purchased", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round", info_struct.round_number, "matchtime_ms", info_struct.time, "client_uno_id", client_uno_id, "purchase_cost", cost, "currency", currency, "pos_x", var_d7d2b4b8f48f6639[0], "pos_y", var_d7d2b4b8f48f6639[1], "pos_z", var_d7d2b4b8f48f6639[2], "purchase_type", purchase_type]);
}

function private on_player_damaged(params) {
  attacker = params.eattacker;

  if(isagent(attacker) && isDefined(attacker.var_64bc824ee1db7366)) {
    attacker.var_64bc824ee1db7366.damage_dealt += params.idamage;
  }
}

function private function_b0f8cce4da821455(params) {
  if(!isPlayer(self)) {
    return;
  }

  info_struct = function_a0c1fda904125e64();
  reason = params.reason ?? #"";
  self_revive = params.selfrevive ?? 0;
  super_revive = params.var_7a31cd6d73e2e170 ?? 0;

  if(!isxhash(reason)) {
    reason = getxhash(reason);
  }

  dlog_recordevent("dlog_event_zm_player_revived", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round", info_struct.round_number, "matchtime_ms", info_struct.time, "reason", reason, "self_revive", self_revive, "super_revive", super_revive]);
  function_fd02e404e7ca62dc(0, 0, 1);
}

function private function_b058d24b1919f6(params) {
  if(!isPlayer(self)) {
    return;
  }

  info_struct = function_a0c1fda904125e64();
  client_uno_id = self getplayerunoid();
  is_score_streak = params.var_4e0aa9a7c35d4dce == 1;
  item_name = isDefined(params.itembundle.ref) ? getxhash(params.itembundle.ref) : #"";
  item_id = params.lootid ?? 0;
  rarity = params.itembundle.rarity ?? 0;
  cost = params.cost ?? 0;
  currency = function_5500181132dcbc51(params.currency);
  origin = self.origin;
  dlog_recordevent("dlog_event_zm_magic_box_purchased", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round", info_struct.round_number, "matchtime_ms", info_struct.time, "client_uno_id", client_uno_id, "is_score_streak", is_score_streak, "item_name", item_name, "item_id", item_id, "rarity", rarity, "purchase_cost", cost, "currency", currency, "pos_x", origin[0], "pos_y", origin[1], "pos_z", origin[2]]);
}

function private function_6dfa1ca9bed88c13(params) {
  if(!isPlayer(self)) {
    return;
  }

  info_struct = function_a0c1fda904125e64();
  client_uno_id = self getplayerunoid();
  pap_level = params.var_951c89546ec50477 ?? 0;
  cost = params.cost ?? 0;
  currency = function_5500181132dcbc51(params.currency);
  origin = self.origin;
  weapon_name = #"";
  alt_weapon = #"";

  if(isDefined(params.var_101633ed971732ba)) {
    weapon_name = weapon::getweaponrootname(params.var_101633ed971732ba);
    weapon_name = weapon_name != "" ? getxhash(weapon_name) : #"";
  }

  if(isDefined(params.var_e820435c7b93f782)) {
    alt_weapon = weapon::getweaponrootname(params.var_e820435c7b93f782);
    alt_weapon = alt_weapon != "" ? getxhash(alt_weapon) : #"";
  }

  dlog_recordevent("dlog_event_zm_pack_a_punch", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round", info_struct.round_number, "matchtime_ms", info_struct.time, "client_uno_id", client_uno_id, "weapon", weapon_name, "alt_weapon", alt_weapon, "pap_level", pap_level, "purchase_cost", cost, "currency", currency, "pos_x", origin[0], "pos_y", origin[1], "pos_z", origin[2]]);
}

function private function_9ef029035323bc57(params) {
  if(!isPlayer(self)) {
    return;
  }

  info_struct = function_a0c1fda904125e64();
  client_uno_id = self getplayerunoid();
  trap_name = isDefined(params.trap_name) ? getxhash(params.trap_name) : #"";
  cost = params.cost ?? 0;
  currency = function_5500181132dcbc51(params.currency);
  origin = params.position;
  dlog_recordevent("dlog_event_zm_trap_purchased", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round", info_struct.round_number, "matchtime_ms", info_struct.time, "client_uno_id", client_uno_id, "trap_name", trap_name, "purchase_cost", cost, "currency", currency, "pos_x", origin[0], "pos_y", origin[1], "pos_z", origin[2]]);
}

function private function_7dab4f86803b3e25(params) {
  if(!isPlayer(self)) {
    return;
  }

  var_4c952907fca5f153 = utility::getsharedfunc(#"intel", #"hash_ae79a668b3bc0aeb");

  if(!var_4c952907fca5f153) {
    script::demoforcesre("No shared function defined for sending 'collected Zombie Intel' dlog, this event will be dropped!");
    return;
  }

  info_struct = function_a0c1fda904125e64();
  [[var_4c952907fca5f153]](self, params, info_struct.map_name, info_struct.game_type, info_struct.playlist_id, info_struct.playlist_name, info_struct.time);
}

function private update_weapon_stats(data) {
  if(isDefined(data.statname) && isDefined(data.incvalue)) {
    assertmsg("<dev string:x45a>");
    telemetry::function_6367d060fde50007(data, data.statname, data.incvalue);
  }

  currenttime = telemetry_utils::function_7f67db3f792cdc72(data.stattime ?? gettime());

  if(isnullweapon(data.weaponobj)) {
    assertmsg("<dev string:x4bf>");
    return;
  }

  if(currenttime <= 0 && (!isDefined(self.loadoutindex) || self.loadoutindex == -1)) {
    return;
  }

  if(!isDefined(self.pers["weaponStats"])) {
    return;
  }

  if(weapon::iskillstreakweapon(data.weaponobj ?? data.weaponname) || vehicle::isvehicleweapon(data.weaponobj ?? data.weaponname) || weapon::isfistsonly(data.weaponobj ?? data.weaponname)) {
    return;
  }

  if(isDefined(data.weaponobj)) {
    var_a836626b3eb16832 = weapon::getweaponrootname(data.weaponobj);
  } else {
    var_a836626b3eb16832 = weapon::getweaponrootname(data.weaponname);
  }

  weaponstats = self.pers["weaponStats"];

  if(!isDefined(weaponstats[var_a836626b3eb16832])) {
    var_e6f236e7660502a6 = getdvarint(@ "hash_817f686503ccdecf", 5);

    if(weaponstats.size >= var_e6f236e7660502a6) {
      var_37f2610a3fed6fbf = function_abf3fae8f87a753f(self);

      if(var_37f2610a3fed6fbf == weaponstats.size) {
        self.pers["weaponStats"] = [];
      }

      foreach(key, datastruct in self.pers["weaponStats"]) {
        if(datastruct.var_4facc5510da9cbee) {
          self.pers["weaponStats"][key] = undefined;
        }
      }
    }

    function_4c767a4d1e07f6a9(var_a836626b3eb16832, data);
    weaponstats = self.pers["weaponStats"];
  } else if(isDefined(data.weaponobj) && (!isDefined(weaponstats[var_a836626b3eb16832].weaponobj) || data.weaponobj != weaponstats[var_a836626b3eb16832].weaponobj)) {
    weaponstats[var_a836626b3eb16832].weaponobj = data.weaponobj;
  }

  var_a82cecb4f86a7d08 = weaponstats[var_a836626b3eb16832];
  telemetry::function_25f6c2a46443f597(data, var_a82cecb4f86a7d08);
}

function private function_4c767a4d1e07f6a9(var_a836626b3eb16832, data) {
  var_9499c7cbd4b3f5d1 = self isdualwielding() == 1;

  if(isDefined(data.weaponobj)) {
    var_9499c7cbd4b3f5d1 = self function_1ea59633649ae3dd(data.weaponobj);
  } else if(isDefined(data.fullweaponname)) {
    var_9499c7cbd4b3f5d1 = self function_1ea59633649ae3dd(data.fullweaponname);
  }

  weaponobj = data.weaponobj;
  isequipment = data.isequipment;

  if(!isDefined(isequipment)) {
    if(isDefined(weaponobj)) {
      isequipment = weapon::isweaponequipment(weaponobj);
    } else {
      weaponname = strtok(data.fullweaponname, "+")[0];
      ref = equipment_mp::function_fdc4a655fbde0dec(weaponname);
      isequipment = isDefined(ref);

      if(isequipment) {
        weaponobj = equipment_mp::getweaponfromequipmentref(ref);
      }
    }
  }

  var_298ce6d21dbc7049 = telemetry_utils::is_valid_client(self) ? isDefined(weaponobj) ? weapon::ispickedupweapon(weaponobj) : 0 : 0;
  newloadoutindex = isDefined(self.loadoutindex) && !var_298ce6d21dbc7049 ? self.loadoutindex : -1;
  self.pers["weaponStats"][var_a836626b3eb16832] = {
    #isequipment: isequipment, #fullweaponname: data.fullweaponname, #isdualwielding: var_9499c7cbd4b3f5d1, #variantid: data.variantid ?? -1, #weaponobj: weaponobj, #ispickedup: var_298ce6d21dbc7049, #loadoutindex: newloadoutindex, #weapon: var_a836626b3eb16832, #stats: []
  };

  if(isDefined(weaponobj)) {
    weapongroup = weapon::getweapongroup(weaponobj);

    if(isDefined(weapongroup)) {
      self.pers["weaponStats"][var_a836626b3eb16832].group = weapongroup;
    }
  }
}

function private function_abf3fae8f87a753f(player) {
  if(!telemetry_utils::is_valid_client(player)) {
    return 0;
  }

  if(isbot(player) || istestclient(player) || isai(player)) {
    return 0;
  }

  weaponstats = player.pers["weaponStats"];
  var_37f2610a3fed6fbf = 0;

  foreach(datastruct in weaponstats) {
    var_4facc5510da9cbee = function_5a6d4232d59c729a(player, datastruct);
    var_4facc5510da9cbee |= function_ef8941386866e7c8(player, datastruct);

    if(var_4facc5510da9cbee) {
      var_37f2610a3fed6fbf++;
      datastruct.var_4facc5510da9cbee = var_4facc5510da9cbee;
    }

    if(var_4facc5510da9cbee && isDefined(player.pers["telemetry"].var_6ac2c6490dd67adc)) {
      player.pers["telemetry"].var_6ac2c6490dd67adc++;
    }
  }

  return var_37f2610a3fed6fbf;
}

function private function_5a6d4232d59c729a(player, datastruct) {
  if(datastruct.isequipment) {
    return false;
  }

  info_struct = function_a0c1fda904125e64();
  var_1e6451e203b5ece3 = datastruct.weapon;
  var_6b13d236db23ec83 = var_1e6451e203b5ece3 != "" ? getxhash(var_1e6451e203b5ece3) : #"";
  agent_eliminations = datastruct.stats["agent_eliminations"] ?? 0;
  prestige_level = player function_469682891f0123ee();

  if(agent_eliminations == 0) {
    return true;
  }

  weapon_group = isDefined(datastruct.group) ? getxhash(datastruct.group) : #"";
  pap_eliminations = datastruct.stats["pap_eliminations"] ?? 0;
  legendary_eliminations = datastruct.stats["legendary_eliminations"] ?? 0;
  special_eliminations = datastruct.stats["special_eliminations"] ?? 0;
  elite_eliminations = datastruct.stats["elite_eliminations"] ?? 0;
  boss_eliminations = datastruct.stats["boss_eliminations"] ?? 0;
  kills = datastruct.stats["kills"] ?? 0;
  critical_kills = datastruct.stats["critical_kills"] ?? 0;
  multi_kills = datastruct.stats["multi_kills"] ?? 0;
  special_kills = datastruct.stats["special_kills"] ?? 0;
  elite_kills = datastruct.stats["elite_kills"] ?? 0;
  boss_kills = datastruct.stats["boss_kills"] ?? 0;
  Gibs = datastruct.stats["gibs"] ?? 0;
  highest_multi_kills = datastruct.stats["highest_multi_kills"] ?? 0;
  var_da6175121f0769cb = player dlog_recordplayerevent("dlog_event_zm_player_weapon_stats", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "weapon", var_6b13d236db23ec83, "weapon_group", weapon_group, "eliminations", agent_eliminations, "pap_eliminations", pap_eliminations, "legendary_eliminations", legendary_eliminations, "special_eliminations", special_eliminations, "elite_eliminations", elite_eliminations, "boss_eliminations", boss_eliminations, "kills", kills, "critical_kills", critical_kills, "multi_kills", multi_kills, "special_kills", special_kills, "elite_kills", elite_kills, "boss_kills", boss_kills, "gibs", Gibs, "is_ranked", info_struct.is_ranked, "season", info_struct.season, "prestige_level", prestige_level, "weapon_base", var_6b13d236db23ec83, "is_a_weapon", 1, "highest_multi_kills", highest_multi_kills]);

  if(isDefined(player.pers["telemetry"].player_weapon_stats_count) && var_da6175121f0769cb) {
    player.pers["telemetry"].player_weapon_stats_count++;
  }

  return true;
}

function private function_ecb08689b89b3df5(data) {
  function_4e50b50cdbf5746d(data);
  function_fc2facc692b7f938(data);
  function_ca2ec5a3d59ddc7d(data);
  function_15c2f75612e8679(data);
  function_d2b8cb41bc78ed03(data);
  function_bea4261e169abc62(data);
  function_ae93b82eaed571ce(data);
  function_1f212ccf5d7d594d(data);
}

function private function_4e50b50cdbf5746d(data) {
  if(!data.victim.ishaywire || !isDefined(data.victim.var_81b406cea4293e1d)) {
    return;
  }

  victim = data.victim;
  attacker = data.attacker;
  weapon = data.weapon;
  var_81b406cea4293e1d = data.victim.var_81b406cea4293e1d;
  var_45c5e70ba814a98b = [];

  foreach(shockstick in var_81b406cea4293e1d) {
    if(!shockstick.isequipment || shockstick.equipmentref != "equip_shockstick") {
      continue;
    }

    if(shockstick.owner === attacker) {
      var_3f62de18931d1da4 = 0;

      if(isDefined(weapon) && weapon::isweaponequipment(weapon)) {
        equipmentref = weapon.equipmentref ?? equipment_mp::getequipmentreffromweapon(weapon);

        if(equipmentref == "equip_shockstick") {
          telemetry::function_6367d060fde50007(data.telemetry_data, "electrocuted_kills", 1);
          var_3f62de18931d1da4 = 1;
        }
      }

      if(!var_3f62de18931d1da4 && isDefined(shockstick.weapon_name)) {
        telemetry_data = function_6c479efe55ad79fa(shockstick.weapon_name, shockstick.weapon_object);
        telemetry::function_6367d060fde50007(telemetry_data, "electrocuted_kills", 1);
        attacker update_weapon_stats(telemetry_data);
      }

      continue;
    }

    if(isPlayer(shockstick.owner) && isDefined(shockstick.weapon_name)) {
      var_45c5e70ba814a98b[var_45c5e70ba814a98b.size] = shockstick;
    }
  }

  if(var_45c5e70ba814a98b.size) {
    foreach(shockstick in var_45c5e70ba814a98b) {
      telemetry_data = function_6c479efe55ad79fa(shockstick.weapon_name, shockstick.weapon_object);
      telemetry::function_6367d060fde50007(telemetry_data, "electrocuted_assists", 1);
      shockstick.owner update_weapon_stats(telemetry_data);
    }
  }
}

function private function_fc2facc692b7f938(data) {
  if(!isDefined(data.attacker.var_83ab1a8d0c5b82cf)) {
    return;
  }

  attacker = data.attacker;
  weapon = equipment_mp::getweaponfromequipmentref("equip_smoke");

  if(isDefined(weapon)) {
    telemetry_data = function_93fcb4d9faad2968(weapon);
    telemetry::function_6367d060fde50007(telemetry_data, "smoke_kills", 1);
    attacker update_weapon_stats(telemetry_data);
  }
}

function private function_ca2ec5a3d59ddc7d(data) {
  debug_print = getdvarint(@ "hash_f12f6f51a952373d", 0);

  if(!isDefined(data.victim.target_attractor.source)) {
    if(debug_print) {
      println("<dev string:x531>");
    }

    return;
  }

  source = data.victim.target_attractor.source;

  if(debug_print) {
    var_49701458407d4208 = source getentitynumber();
    message = "<dev string:x574>" + var_49701458407d4208 + "<dev string:x3d5>";
  }

  if(source.equipmentref === "equip_decoy" && isPlayer(source.owner)) {
    var_58339bdc70cf38fa = source.owner === data.attacker ? "distracted_kills" : "distracted_assists";
    weapon = undefined;

    if(debug_print) {
      println(message + "<dev string:x5aa>" + var_58339bdc70cf38fa);
    }

    if(isDefined(source.weapon_object)) {
      weapon = source.weapon_object;
    } else {
      weapon = equipment_mp::getweaponfromequipmentref("equip_decoy");
    }

    if(isDefined(weapon)) {
      telemetry_data = function_93fcb4d9faad2968(weapon);
      telemetry::function_6367d060fde50007(telemetry_data, var_58339bdc70cf38fa, 1);
      source.owner update_weapon_stats(telemetry_data);
    } else {
      if(debug_print) {
        println(message + "<dev string:x5b6>");
      }
    }

    return;
  }

  if(debug_print) {
    if(source.equipmentref == "<dev string:x5d2>") {
      msg = "<dev string:x5de>";

      if(!source.owner) {
        msg = "<dev string:x5ea>";
      } else if(!isPlayer(source.owner)) {
        msg = "<dev string:x5f7>";
      }

      println(message + "<dev string:x607>" + msg);
    }
  }

}

function private function_15c2f75612e8679(data) {
  victim = data.victim;

  if(!isDefined(victim.var_1c715bf5ac0aa638) || !victim status_effects::function_98e705c3c729bbbc("stun")) {
    return;
  }

  weapon_name = points::function_2f5082d7ee39b1dc("equip_concussion");
  weapon = equipment_mp::getweaponfromequipmentref("equip_concussion");

  foreach(var_c6321cb8cd32b6a0 in self.status_effects["stun"]) {
    if(var_c6321cb8cd32b6a0.unique_id === weapon_name && isPlayer(var_c6321cb8cd32b6a0.var_1e4624a03ea41715)) {
      var_58339bdc70cf38fa = var_c6321cb8cd32b6a0.var_1e4624a03ea41715 === data.attacker ? "stunned_kills" : "stunned_assists";
      telemetry_data = function_6c479efe55ad79fa(weapon_name, weapon);
      telemetry::function_6367d060fde50007(telemetry_data, var_58339bdc70cf38fa, 1);
      var_c6321cb8cd32b6a0.var_1e4624a03ea41715 update_weapon_stats(telemetry_data);
    }
  }
}

function private function_d2b8cb41bc78ed03(data) {
  if(!data.attacker.adrenalinepoweractive) {
    return;
  }

  weapon_name = points::function_2f5082d7ee39b1dc("equip_adrenaline");
  weapon = equipment_mp::getweaponfromequipmentref("equip_adrenaline");

  if(isDefined(weapon_name)) {
    telemetry_data = function_6c479efe55ad79fa(weapon_name, weapon);
    telemetry::function_6367d060fde50007(telemetry_data, "stimshot_kills", 1);
    data.attacker update_weapon_stats(telemetry_data);
  }
}

function private function_bea4261e169abc62(data) {
  if(!isDefined(data.victim.target_attractor.source)) {
    return;
  }

  source = data.victim.target_attractor.source;

  if(source.equipmentref === "equip_monkey_bomb" && isPlayer(source.owner) && !(data.attacker === source.owner)) {
    weapon_name = points::function_2f5082d7ee39b1dc("equip_monkey_bomb");
    weapon = equipment_mp::getweaponfromequipmentref("equip_monkey_bomb");

    if(isDefined(weapon_name)) {
      telemetry_data = function_6c479efe55ad79fa(weapon_name, weapon);
      telemetry::function_6367d060fde50007(telemetry_data, "cm_distracted_assists", 1);
      source.owner update_weapon_stats(telemetry_data);
    }
  }
}

function private function_ae93b82eaed571ce(data) {
  if(isDefined(data.victim) && data.victim vortex::is_pulled()) {
    victim = data.victim;

    if(isPlayer(victim.var_4489c3598c4d53e4) && !(data.attacker === victim.var_4489c3598c4d53e4)) {
      weapon_name = points::function_2f5082d7ee39b1dc("equip_blackhole_bomb");
      weapon = equipment_mp::getweaponfromequipmentref("equip_blackhole_bomb");

      if(isDefined(weapon_name)) {
        telemetry_data = function_6c479efe55ad79fa(weapon_name, weapon);
        telemetry::function_6367d060fde50007(telemetry_data, "pull_assists", 1);
        victim.var_4489c3598c4d53e4 update_weapon_stats(telemetry_data);
      }
    }
  }
}

function private function_6c479efe55ad79fa(weapon_name, weapon) {
  telemetry_data = {};
  telemetry_data.weaponname = weapon::getweaponrootname(weapon_name);
  telemetry_data.fullweaponname = weapon_name;
  telemetry_data.weaponobj = weapon;
  telemetry_data.isequipment = 1;
  weapongroup = weapon::getweapongroup(weapon);

  if(isDefined(weapongroup)) {
    telemetry_data.group = weapongroup;
  }

  return telemetry_data;
}

function private function_ef8941386866e7c8(player, datastruct) {
  if(isDefined(datastruct.weapon) && weapon::issuperweapon(datastruct.weapon)) {
    return false;
  }

  if(!datastruct.isequipment) {
    return false;
  }

  weaponref = equipment_mp::getequipmentreffromweapon(datastruct.weaponobj);

  if(equipment_mp::function_e4d1f5399e3d9e7a(weaponref)) {
    return false;
  }

  if(!datastruct.weaponobj && datastruct.fullweaponname) {
    basename = strtok(datastruct.fullweaponname, "+")[0];
    ref = equipment_mp::function_fdc4a655fbde0dec(basename);

    if(ref) {
      datastruct.weaponobj = equipment_mp::getweaponfromequipmentref(ref);
    }
  }

  if(!datastruct.weaponobj) {
    return false;
  }

  if(points::function_c743e3e3e524fc08(datastruct.weaponobj)) {
    return false;
  }

  if(datastruct.stats["processing_one_shot_kills"] > 0) {
    return false;
  }

  weapon_name = telemetry_mp::function_730ff856cab87e50(datastruct.weaponobj, 0);

  if(weapon_name == "invalid_unified_weapon_name") {
    return false;
  }

  equipment_name = getxhash(weapon_name);
  kills = datastruct.stats["kills"] ?? 0;
  shots = datastruct.stats["shots"] ?? 0;
  multi_kills = datastruct.stats["multi_kills"] ?? 0;
  electrocuted_kills = datastruct.stats["electrocuted_kills"] ?? 0;
  electrocuted_assists = datastruct.stats["electrocuted_assists"] ?? 0;
  smoke_kills = datastruct.stats["smoke_kills"] ?? 0;
  distracted_kills = datastruct.stats["distracted_kills"] ?? 0;
  distracted_assists = datastruct.stats["distracted_assists"] ?? 0;
  stunned_kills = datastruct.stats["stunned_kills"] ?? 0;
  stunned_assists = datastruct.stats["stunned_assists"] ?? 0;
  stimshot_kills = datastruct.stats["stimshot_kills"] ?? 0;
  cm_distracted_assists = datastruct.stats["cm_distracted_assists"] ?? 0;
  pull_assists = datastruct.stats["pull_assists"] ?? 0;
  prestige_level = player function_469682891f0123ee();
  highest_kills_per_use = datastruct.stats["highest_kills_per_use"] ?? 0;
  info_struct = function_a0c1fda904125e64();
  var_da6175121f0769cb = player dlog_recordplayerevent("dlog_event_zm_player_equipment_stats", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "equipment_name", equipment_name, "kills", kills, "shots", shots, "multi_kills", multi_kills, "electrocuted_kills", electrocuted_kills, "electrocuted_assists", electrocuted_assists, "smoke_kills", smoke_kills, "distracted_kills", distracted_kills, "distracted_assists", distracted_assists, "stunned_kills", stunned_kills, "stunned_assists", stunned_assists, "stimshot_kills", stimshot_kills, "cm_distracted_assists", cm_distracted_assists, "pull_assists", pull_assists, "is_ranked", info_struct.is_ranked, "season", info_struct.season, "prestige_level", prestige_level, "highest_kills_per_use", highest_kills_per_use]);

  if(isDefined(player.pers["telemetry"].player_equipment_stats_count) && var_da6175121f0769cb) {
    player.pers["telemetry"].player_equipment_stats_count++;
  }

  return true;
}

function private function_a35bac0965cd088e(params) {
  if(!isPlayer(self.owner)) {
    return;
  }

  if(!self.weapon_object) {
    return;
  }

  weaponobj = self.weapon_object;
  weaponrootname = getweaponrootstring(weaponobj);

  if(weaponrootname != "mini_sentry") {
    return;
  }

  weaponname = weapon::getweaponrootname(weaponobj);
  var_c22371621fd4ad90 = self.bundle.mini_sentry_lifetime ?? 45;
  self.owner thread function_7d8c01fcb0cb0434(params.vehicle, weaponname, var_c22371621fd4ad90);
}

function private function_53c7d7c6d68a5fc7(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(!isDefined(params.grenade.weapon_object)) {
    return;
  }

  weaponobj = params.grenade.weapon_object;
  weaponname = weapon::getweaponrootname(weaponobj);
  weaponrootname = getweaponrootstring(weaponobj);

  if(weaponname == "none") {
    return;
  }

  telemetry_data = function_93fcb4d9faad2968(weaponobj);
  telemetry::function_6367d060fde50007(telemetry_data, "processing_one_shot_kills", 1);
  update_weapon_stats(telemetry_data);

  switch (weaponrootname) {
    case #"hash_c9a436974fe60919":
      thread function_3868d5e09e12afb5(params.grenade, weaponname, 10);
      break;
    case #"hash_e83e513b51626f93":
      thread function_3868d5e09e12afb5(params.grenade, weaponname, 20);
      break;
    case #"hash_1cd346c1ee356308":
      break;
    default:
      thread function_82ec152771ea0c9a(params.grenade, weaponname, weaponrootname);
      break;
  }
}

function private function_e56966149cd49575(weaponname) {
  if(isDefined(self.pers["weaponStats"][weaponname].stats["processing_one_shot_kills"])) {
    if(self.pers["weaponStats"][weaponname].stats["processing_one_shot_kills"] > 0) {
      self.pers["weaponStats"][weaponname].stats["processing_one_shot_kills"]--;
    }
  }
}

function private function_1f212ccf5d7d594d(params) {
  if(!(isDefined(params.weapon) && isDefined(params.inflictor) && isDefined(params.attacker))) {
    return;
  }

  if(!(weapon::isweaponequipment(params.weapon) || params.inflictor.isequipment)) {
    return;
  }

  if(!isent(params.inflictor) || params.inflictor.classname == "worldspawn") {
    return;
  }

  player = params.attacker;
  weaponname = weapon::getweaponrootname(params.weapon);
  entnum = params.inflictor getentitynumber();
  telemetry = player.pers["telemetry"];

  if(!isDefined(telemetry.var_e6d7850ca1f5a138)) {
    telemetry.var_e6d7850ca1f5a138 = [];
  }

  if(!isDefined(telemetry.var_e6d7850ca1f5a138[entnum])) {
    telemetry.var_e6d7850ca1f5a138[entnum] = 0;
  }

  telemetry.var_e6d7850ca1f5a138[entnum]++;
}

function private function_3868d5e09e12afb5(grenade, weaponname, timeout) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  msg = grenade utility::waittill_any_timeout(10, "death", "missile_stuck", "missile_water_impact");

  if(msg != "missile_stuck") {
    function_e56966149cd49575(weaponname);
    return;
  }

  entnum = grenade getentitynumber();
  telemetry = self.pers["telemetry"];

  if(!isDefined(telemetry.var_e6d7850ca1f5a138)) {
    telemetry.var_e6d7850ca1f5a138 = [];
  }

  telemetry.var_e6d7850ca1f5a138[entnum] = 0;
  grenade utility::waittill_notify_or_timeout("entitydeleted", timeout);
  weaponstats = self.pers["weaponStats"][weaponname];
  one_shot_kills = telemetry.var_e6d7850ca1f5a138[entnum];

  if(one_shot_kills > 0 && (!isDefined(weaponstats.stats["highest_kills_per_use"]) || weaponstats.stats["highest_kills_per_use"] < one_shot_kills)) {
    weaponstats.stats["highest_kills_per_use"] = one_shot_kills;
  }

  telemetry.var_e6d7850ca1f5a138[entnum] = undefined;
  function_e56966149cd49575(weaponname);
}

function private function_7d8c01fcb0cb0434(vehicle, weaponname, timeout) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  entnum = vehicle getentitynumber();
  telemetry = self.pers["telemetry"];

  if(!isDefined(telemetry.var_e6d7850ca1f5a138)) {
    telemetry.var_e6d7850ca1f5a138 = [];
  }

  telemetry.var_e6d7850ca1f5a138[entnum] = 0;
  vehicle utility::waittill_notify_or_timeout("entitydeleted", timeout);
  weaponstats = self.pers["weaponStats"][weaponname];

  if(!weaponstats) {
    assertmsg("<dev string:x60f>" + weaponname + "<dev string:x62c>");
    return;
  }

  one_shot_kills = telemetry.var_e6d7850ca1f5a138[entnum];

  if(one_shot_kills > 0 && (!isDefined(weaponstats.stats["highest_kills_per_use"]) || weaponstats.stats["highest_kills_per_use"] < one_shot_kills)) {
    weaponstats.stats["highest_kills_per_use"] = one_shot_kills;
  }

  telemetry.var_e6d7850ca1f5a138[entnum] = undefined;
  function_e56966149cd49575(weaponname);
}

function private function_82ec152771ea0c9a(grenade, weaponname, weaponrootname) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  var_29d87c181fdfb2d5 = undefined;
  weaponstats = self.pers["weaponStats"][weaponname];
  telemetry = self.pers["telemetry"];
  entnum = grenade getentitynumber();
  var_6c775fd85b144546 = 1;
  var_242302572dee91d = 0;

  if(weaponrootname == "c4") {
    var_29d87c181fdfb2d5 = weaponstats.stats["kills"] ?? 0;
    var_6c775fd85b144546 = 0;
    msg = grenade utility::waittill_any_return("death", "explode", "detonateExplosive", "equipment_pickup", "pre_detonate");
    delay = 0.5;
  } else {
    msg = grenade utility::waittill_any_timeout(10, "death", "explode", "detonateExplosive", "equipment_pickup");
    delay = 0.2;

    switch (weaponrootname) {
      case #"hash_2d5c96c5718a6446":
      case #"hash_4714926c2f3e2d15":
        var_242302572dee91d = 1;
        break;
      case #"hash_606cb2a6a1a3bd0a":
        delay = 3;
        break;
    }
  }

  if(msg == "timeout" || msg == "equipment_pickup") {
    function_e56966149cd49575(weaponname);
    return;
  }

  if(!isDefined(weaponstats)) {
    weaponstats = self.pers["weaponStats"][weaponname];
  }

  if(!isDefined(var_29d87c181fdfb2d5)) {
    var_29d87c181fdfb2d5 = weaponstats.stats["kills"] ?? 0;
  }

  wait delay;

  if(!isDefined(self.pers["weaponStats"][weaponname])) {
    function_e56966149cd49575(weaponname);
    return;
  }

  if(!isDefined(weaponstats)) {
    weaponstats = self.pers["weaponStats"][weaponname];
  }

  if(!isDefined(weaponstats.stats)) {
    weaponstats.stats = [];
  }

  var_ac59acecbb5adb61 = weaponstats.stats["kills"] ?? 0;
  kills = var_ac59acecbb5adb61 - var_29d87c181fdfb2d5;

  if(var_6c775fd85b144546) {
    one_shot_kills = telemetry.var_e6d7850ca1f5a138[entnum] ?? 0;

    if(var_242302572dee91d) {
      kills = one_shot_kills;
    } else {
      kills += one_shot_kills;
    }
  }

  if(isDefined(telemetry.var_e6d7850ca1f5a138[entnum])) {
    telemetry.var_e6d7850ca1f5a138[entnum] = undefined;
  }

  if(kills > 0) {
    if(!isDefined(weaponstats.stats["highest_kills_per_use"]) || weaponstats.stats["highest_kills_per_use"] < kills) {
      weaponstats.stats["highest_kills_per_use"] = kills;
    }
  }

  function_e56966149cd49575(weaponname);
}

function private function_c7fef6c6e1d8efe9(params) {
  weapon = equipment_mp::getweaponfromequipmentref("equip_gas_grenade");

  if(isDefined(weapon)) {
    attacker = params.attacker;
    telemetry_data = function_93fcb4d9faad2968(weapon);
    telemetry::function_6367d060fde50007(telemetry_data, "kills", 1);
    attacker update_weapon_stats(telemetry_data);
  }
}

function private function_21396bf10feb0abc(params) {
  if(!isDefined(params.streakinfo.owner)) {
    return;
  }

  player = params.streakinfo.owner;
  streakname = params.streakinfo.streakname;
  telemetry = player.pers["telemetry"];

  if(!isDefined(telemetry.var_1c42383686322adc)) {
    telemetry.var_1c42383686322adc = [];
  }

  if(!isDefined(telemetry.var_1c42383686322adc[streakname])) {
    telemetry.var_1c42383686322adc[streakname] = {};
  }

  if(!isDefined(telemetry.var_1c42383686322adc[streakname].USES)) {
    telemetry.var_1c42383686322adc[streakname].USES = 0;
  }

  telemetry.var_1c42383686322adc[streakname].USES++;
  telemetry.var_1c42383686322adc[streakname].var_85020c21934fec67 = 0;
}

function private function_31c8a2ca329ed197(data) {
  if(!isDefined(data.weapon) || !weapon::iskillstreakweapon(data.weapon)) {
    return;
  }

  weaponname = weapon::getweaponname(data.weapon);
  streakname = level.killstreakweaponmap[weaponname];
  attacker = data.attacker;
  telemetry = attacker.pers["telemetry"];

  if(!isDefined(telemetry.var_1c42383686322adc[streakname])) {
    println("<dev string:x65e>" + weaponname + "<dev string:x6ab>" + streakname + "<dev string:x6e6>");
    return;
  }

  if(!isDefined(telemetry.var_1c42383686322adc[streakname].kills)) {
    telemetry.var_1c42383686322adc[streakname].kills = 0;
  }

  telemetry.var_1c42383686322adc[streakname].kills++;

  if(!isDefined(telemetry.var_1c42383686322adc[streakname].var_85020c21934fec67)) {
    telemetry.var_1c42383686322adc[streakname].var_85020c21934fec67 = 0;
  }

  telemetry.var_1c42383686322adc[streakname].var_85020c21934fec67++;

  if(!isDefined(telemetry.var_1c42383686322adc[streakname].highest_kills_per_use)) {
    telemetry.var_1c42383686322adc[streakname].highest_kills_per_use = 0;
  }

  if(telemetry.var_1c42383686322adc[streakname].var_85020c21934fec67 >= telemetry.var_1c42383686322adc[streakname].highest_kills_per_use) {
    telemetry.var_1c42383686322adc[streakname].highest_kills_per_use = telemetry.var_1c42383686322adc[streakname].var_85020c21934fec67;
  }
}

function private function_bd9a8673e8cdd22d(player) {
  if(!telemetry_utils::is_valid_client(player)) {
    return;
  }

  if(isbot(player) || istestclient(player) || isai(player)) {
    return;
  }

  telemetry = player.pers["telemetry"];

  if(!isDefined(telemetry.var_1c42383686322adc)) {
    return;
  }

  info_struct = function_a0c1fda904125e64();
  prestige_level = player function_469682891f0123ee();

  foreach(streakname, stats in telemetry.var_1c42383686322adc) {
    var_da6175121f0769cb = player dlog_recordplayerevent("dlog_event_zm_player_killstreak_stats", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "killstreak_name", getxhash(streakname), "kills", stats.kills ?? 0, "uses", stats.USES ?? 0, "is_ranked", info_struct.is_ranked, "season", info_struct.season, "prestige_level", prestige_level, "highest_kills_per_use", stats.highest_kills_per_use ?? 0]);

    if(isDefined(telemetry.player_killstreak_stats_count) && var_da6175121f0769cb) {
      telemetry.player_killstreak_stats_count++;
    }
  }
}

function private function_834838e020f72470(weapon, critical, var_5f5aa1958d08730d) {
  self endon(#"disconnect");

  if(!getdvarint(@ "hash_e742008972155619", 0)) {
    return;
  }

  if(!isDefined(critical)) {
    critical = 0;
  }

  var_47e83eaa95a97eb9 = critical ? "weap_critical_kills" : "weap_kills";
  weapon_name = weapon.basename;
  namespace_9f83e1fc3fb8a496::function_3b8d40426c725ea0(var_47e83eaa95a97eb9, weapon_name, 4);

  if(var_5f5aa1958d08730d) {
    namespace_9f83e1fc3fb8a496::function_3b8d40426c725ea0("weap_special_kills", weapon_name, 4);
  }

  if(critical) {
    namespace_9f83e1fc3fb8a496::function_383cde919fd850c4("critical_kills", 4);
  }

  function_25149c1488817598(weapon_name);
}

function private function_1c14eaa277714138(sparams, var_1e6451e203b5ece3) {
  level endon(#"game_ended");

  if(!isDefined(sparams.eattacker)) {
    return;
  }

  sparams.eattacker endon(#"disconnect");
  sparams.eattacker namespace_9f83e1fc3fb8a496::function_3b8d40426c725ea0("weap_damagedealt", var_1e6451e203b5ece3, 4, sparams.idamage);

  if(!isDefined(sparams.eattacker.lasthittime)) {
    sparams.eattacker.lasthittime = [];
  }

  if(!isDefined(sparams.eattacker.lasthittime[var_1e6451e203b5ece3])) {
    sparams.eattacker.lasthittime[var_1e6451e203b5ece3] = 0;
  }
}

function private function_25149c1488817598(weapon_name) {
  var_32e7e408b8fe5978 = self.pers["weap_critical_kills"][weapon_name] ?? 0;
  var_33e35f65f75a1c33 = self.pers["weap_kills"][weapon_name] ?? 0;
  var_eeade0d2993f8ed9 = var_32e7e408b8fe5978 / max(var_33e35f65f75a1c33, 1) * 100;
  namespace_9f83e1fc3fb8a496::function_83a6a8db9fcbb065("weap_critical_accuracy", weapon_name, 4, var_eeade0d2993f8ed9, 0);
}

function private function_f98058533d9911cf() {
  self notify(#"hash_4dbd09939ec310a2");
  self endon(#"hash_4dbd09939ec310a2");
  self endon(#"death_or_disconnect");
  var_141a8092a5da2647 = 0;

  while(true) {
    currentweapon = self getcurrentweapon();
    var_1e6451e203b5ece3 = currentweapon.basename;

    if(self ismeleeing() && !var_141a8092a5da2647) {
      if(!isDefined(self.pers["weap_shotFired"][var_1e6451e203b5ece3])) {
        self.pers["weap_shotFired"][var_1e6451e203b5ece3] = 0;
      }

      self.pers["weap_shotFired"][var_1e6451e203b5ece3]++;

      if(!isDefined(self.pers["weap_shotHit"][var_1e6451e203b5ece3])) {
        self.pers["weap_shotHit"][var_1e6451e203b5ece3] = 0;
      }

      var_3970848492533df4 = self.pers["weap_shotHit"][var_1e6451e203b5ece3] / max(self.pers["weap_shotFired"][var_1e6451e203b5ece3], 1) * 100;
      self.pers["weap_accuracy"][var_1e6451e203b5ece3] = var_3970848492533df4;
      thread namespace_9f83e1fc3fb8a496::function_83a6a8db9fcbb065("weap_accuracy", var_1e6451e203b5ece3, 4, var_3970848492533df4);
      var_141a8092a5da2647 = 1;
    } else if(!self ismeleeing() && var_141a8092a5da2647) {
      var_141a8092a5da2647 = 0;
    }

    waitframe();
  }
}

function function_5b217bffe8d1fa92(data) {
  speaker_name = "";
  speaker_voice = "";
  speaker_sessionstate = "";
  speaker_origin_x = -1;
  speaker_origin_y = -1;
  speaker_origin_z = -1;

  if(isDefined(data.speaker)) {
    speaker = data.speaker;
    speaker_name = speaker.suit;
    speaker_sessionstate = speaker.sessionstate;
    speaker_origin_x = speaker.origin[0];
    speaker_origin_y = speaker.origin[1];
    speaker_origin_z = speaker.origin[2];

    if(isDefined(speaker.operatorcustomization)) {
      speaker_voice = speaker.operatorcustomization.voice;
    }
  }

  info_struct = function_a0c1fda904125e64();
  dlog_recordevent("dlog_event_zm_operator_vo", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round", info_struct.round_number, "matchtime_ms", info_struct.time, "sound_type", data.sound_type ?? "", "sound_event", data.sound_event, "speaker_name", speaker_name, "speaker_voice", speaker_voice, "speaker_origin_x", speaker_origin_x, "speaker_origin_y", speaker_origin_y, "speaker_origin_z", speaker_origin_z, "speaker_sessionstate", speaker_sessionstate]);
}

function private function_e20e87f531206b19(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(!isDefined(params.ref)) {
    println("<dev string:x6f0>");
    return;
  }

  field_upgrade = params.ref;
  weapon_name = params.weaponname;
  info_struct = function_a0c1fda904125e64();

  if(field_upgrade != "super_energy_mine") {
    self.pers["telemetry"].var_b386b2299a1214b9[field_upgrade] = {
      #weapon_name: weapon_name, #stats: [], #time: info_struct.time, #round_number: info_struct.round_number
    };
  } else {
    self.pers["telemetry"].var_b386b2299a1214b9[field_upgrade] = {
      #weapon_name: weapon_name, #var_b0cacf1e714f6e47: []
    };
  }

  function_d351fe7d177ce831(field_upgrade, 1);
  println("<dev string:x729>" + self.name + "<dev string:x741>" + field_upgrade + "<dev string:x75d>");
}

function private function_6d57e8205720ff58(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(!isDefined(params.ref)) {
    println("<dev string:x760>");
    return;
  }

  field_upgrade = params.ref;
  telemetry = self.pers["telemetry"];

  if(!isDefined(telemetry.var_b386b2299a1214b9[field_upgrade])) {
    println("<dev string:x729>" + self.name + "<dev string:x79a>" + field_upgrade + "<dev string:x6e6>");
    return;
  }

  function_d351fe7d177ce831(field_upgrade, 0);
  function_cd1171e1f8e07ffb(field_upgrade, 1);
}

function private function_d351fe7d177ce831(field_upgrade, is_active) {
  var_dcf665a83765f1bf = zombie_augments::function_43a77f7693248e26(field_upgrade);

  if(isDefined(var_dcf665a83765f1bf) && isDefined(var_dcf665a83765f1bf.MAJOR)) {
    var_4c411197d5638fd4 = getscriptbundlefieldvalue(var_dcf665a83765f1bf.MAJOR, #"augmentname");

    if(isDefined(var_4c411197d5638fd4)) {
      function_b49409ee06b8d6e9(var_4c411197d5638fd4, is_active);
    }
  }

  if(isDefined(var_dcf665a83765f1bf) && isDefined(var_dcf665a83765f1bf.MINOR)) {
    var_4d84340989ac7ec0 = getscriptbundlefieldvalue(var_dcf665a83765f1bf.MINOR, #"augmentname");

    if(isDefined(var_4d84340989ac7ec0)) {
      function_b49409ee06b8d6e9(var_4d84340989ac7ec0, is_active);
    }
  }
}

function private function_cd1171e1f8e07ffb(field_upgrade, var_943a5fe64f8a6430) {
  telemetry = self.pers["telemetry"];
  var_9fc0d380a6fb8f4a = telemetry.var_b386b2299a1214b9[field_upgrade];

  if(isDefined(var_9fc0d380a6fb8f4a.var_b0cacf1e714f6e47)) {
    if(var_9fc0d380a6fb8f4a.var_b0cacf1e714f6e47.size) {
      var_73b7213f18ccec32 = 0;
      var_a40e016333beb294 = 0;

      foreach(key, data in var_9fc0d380a6fb8f4a.var_b0cacf1e714f6e47) {
        if(field_upgrade == "super_energy_mine") {
          if(data.subtype == "scatter") {
            var_73b7213f18ccec32 = 1;
            continue;
          }

          if(data.subtype == "carousel") {
            var_a40e016333beb294 = 1;
            continue;
          }
        }

        data.weapon_name = var_9fc0d380a6fb8f4a.weapon_name;
        function_3f9e7f68775f6a22(field_upgrade, data);

        if(var_943a5fe64f8a6430) {
          var_9fc0d380a6fb8f4a.var_b0cacf1e714f6e47[key] = undefined;
        }
      }

      if(var_73b7213f18ccec32) {
        function_1e014c09ffbb194f(field_upgrade, var_9fc0d380a6fb8f4a, var_943a5fe64f8a6430);
      }

      if(var_a40e016333beb294) {
        function_458bc02e3b37e443(field_upgrade, var_9fc0d380a6fb8f4a, var_943a5fe64f8a6430);
      }
    }

    return;
  }

  function_3f9e7f68775f6a22(field_upgrade, var_9fc0d380a6fb8f4a);

  if(var_943a5fe64f8a6430) {
    telemetry.var_b386b2299a1214b9[field_upgrade] = undefined;
  }
}

function private function_1e014c09ffbb194f(field_upgrade, var_9fc0d380a6fb8f4a, var_943a5fe64f8a6430) {
  var_618af1e80ccdc68a = 4000;
  var_4c61994cb7b1e6ba = undefined;
  var_d4a690ac2f790c7b = undefined;

  foreach(key, data in var_9fc0d380a6fb8f4a.var_b0cacf1e714f6e47) {
    if(field_upgrade == "super_energy_mine" && data.subtype == "scatter") {
      if(!isDefined(var_4c61994cb7b1e6ba)) {
        var_4c61994cb7b1e6ba = data;

        if(!isDefined(var_4c61994cb7b1e6ba.stats["kills"])) {
          var_4c61994cb7b1e6ba.stats["kills"] = 0;
        }

        var_d4a690ac2f790c7b = data.time;
      } else if(data.time < var_d4a690ac2f790c7b + var_618af1e80ccdc68a) {
        var_4c61994cb7b1e6ba.stats["kills"] = var_4c61994cb7b1e6ba.stats["kills"] + (data.stats["kills"] ?? 0);

        if(data.var_20b212feae9af689) {
          var_4c61994cb7b1e6ba.var_20b212feae9af689 = 1;
        }
      } else {
        var_4c61994cb7b1e6ba.weapon_name = var_9fc0d380a6fb8f4a.weapon_name;
        function_3f9e7f68775f6a22(field_upgrade, var_4c61994cb7b1e6ba);
        var_4c61994cb7b1e6ba = data;

        if(!isDefined(var_4c61994cb7b1e6ba.stats["kills"])) {
          var_4c61994cb7b1e6ba.stats["kills"] = 0;
        }

        var_d4a690ac2f790c7b = data.time;
      }

      if(var_943a5fe64f8a6430) {
        var_9fc0d380a6fb8f4a.var_b0cacf1e714f6e47[key] = undefined;
      }
    }
  }

  if(isDefined(var_4c61994cb7b1e6ba)) {
    function_3f9e7f68775f6a22(field_upgrade, var_4c61994cb7b1e6ba);
  }
}

function private function_458bc02e3b37e443(field_upgrade, var_9fc0d380a6fb8f4a, var_943a5fe64f8a6430) {
  var_c0deca7fb18d553c = undefined;

  foreach(key, data in var_9fc0d380a6fb8f4a.var_b0cacf1e714f6e47) {
    if(field_upgrade == "super_energy_mine" && data.subtype == "carousel") {
      if(!isDefined(var_c0deca7fb18d553c)) {
        var_c0deca7fb18d553c = data;

        if(!isDefined(var_c0deca7fb18d553c.stats["kills"])) {
          var_c0deca7fb18d553c.stats["kills"] = 0;
        }
      } else {
        var_c0deca7fb18d553c.stats["kills"] = var_c0deca7fb18d553c.stats["kills"] + (data.stats["kills"] ?? 0);

        if(data.var_20b212feae9af689) {
          var_c0deca7fb18d553c.var_20b212feae9af689 = 1;
        }
      }

      if(var_943a5fe64f8a6430) {
        var_9fc0d380a6fb8f4a.var_b0cacf1e714f6e47[key] = undefined;
      }
    }
  }

  if(isDefined(var_c0deca7fb18d553c)) {
    var_c0deca7fb18d553c.weapon_name = var_9fc0d380a6fb8f4a.weapon_name;
    function_3f9e7f68775f6a22(field_upgrade, var_c0deca7fb18d553c);
  }
}

function private function_3f9e7f68775f6a22(field_upgrade, var_9fc0d380a6fb8f4a) {
  telemetry = self.pers["telemetry"];
  weaponobj = makeweapon(var_9fc0d380a6fb8f4a.weapon_name);
  var_6d0d996545e276ee = getxhash(telemetry_mp::function_730ff856cab87e50(weaponobj));
  client_uno_id = self getplayerunoid();
  prestige_level = function_469682891f0123ee();
  info_struct = function_a0c1fda904125e64();

  if(var_9fc0d380a6fb8f4a.var_20b212feae9af689) {
    if(var_9fc0d380a6fb8f4a.stats["kills"] >= 5) {
      var_9fc0d380a6fb8f4a.stats["highest_multi_kills"] = var_9fc0d380a6fb8f4a.stats["kills"];
    }
  }

  var_da6175121f0769cb = dlog_recordevent("dlog_event_zm_field_upgrade_used", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round", var_9fc0d380a6fb8f4a.round_number, "matchtime_ms", var_9fc0d380a6fb8f4a.time, "field_upgrade_s", var_6d0d996545e276ee, "quantity", 1, "client_uno_id", client_uno_id, "kills", var_9fc0d380a6fb8f4a.stats["kills"] ?? 0, "revives", var_9fc0d380a6fb8f4a.stats["revives"] ?? 0, "kills_while_active", var_9fc0d380a6fb8f4a.stats["kills_while_active"] ?? 0, "revives_while_shrouded", var_9fc0d380a6fb8f4a.stats["revives_while_shrouded"] ?? 0, "uses", 1, "highest_multi_kills", var_9fc0d380a6fb8f4a.stats["highest_multi_kills"] ?? 0, "taunts", var_9fc0d380a6fb8f4a.stats["taunts"] ?? 0, "enemies_frozen", var_9fc0d380a6fb8f4a.stats["enemies_frozen"] ?? 0, "highest_electrocutions", var_9fc0d380a6fb8f4a.stats["electrocutions"] ?? 0, "is_ranked", info_struct.is_ranked, "season", info_struct.season, "prestige_level", prestige_level, "kills_while_slowed", var_9fc0d380a6fb8f4a.stats["kills_while_slowed"] ?? 0, "slow_assist", var_9fc0d380a6fb8f4a.stats["slow_assist"] ?? 0]);

  if(isDefined(telemetry.player_field_upgrade_stats_count) && var_da6175121f0769cb) {
    telemetry.player_field_upgrade_stats_count++;
  }
}

function private function_9729f4a9b1d8e2c4(player) {
  if(player.pers["telemetry"].var_b386b2299a1214b9.size) {
    foreach(field_upgrade, data in player.pers["telemetry"].var_b386b2299a1214b9) {
      player function_cd1171e1f8e07ffb(field_upgrade, 0);
    }
  }
}

function private function_6a40d868fc8c645f(field_upgrade, inflictor, var_52c44c1067f26c9b, ent_number) {
  telemetry = self.pers["telemetry"];

  if(!isDefined(telemetry.var_b386b2299a1214b9[field_upgrade])) {
    println("<dev string:x7c8>" + self.name + "<dev string:x79a>" + field_upgrade + "<dev string:x6e6>");
    return;
  }

  var_9fc0d380a6fb8f4a = telemetry.var_b386b2299a1214b9[field_upgrade];
  weapon_name = telemetry.var_b386b2299a1214b9[field_upgrade].weapon_name;

  if(isDefined(var_9fc0d380a6fb8f4a.var_b0cacf1e714f6e47)) {
    var_e527a919afe2f2a5 = 0;

    if(!isDefined(ent_number)) {
      ent_number = -1;
    }

    if(var_9fc0d380a6fb8f4a.var_b0cacf1e714f6e47.size) {
      if(ent_number == -1 && isent(inflictor)) {
        ent_number = inflictor getentitynumber();
      }

      if(isDefined(var_9fc0d380a6fb8f4a.var_b0cacf1e714f6e47[ent_number])) {
        data = var_9fc0d380a6fb8f4a.var_b0cacf1e714f6e47[ent_number];
        var_e527a919afe2f2a5 = 1;

        if(var_52c44c1067f26c9b) {
          var_9fc0d380a6fb8f4a.var_b0cacf1e714f6e47[ent_number] = undefined;
        }

        var_9fc0d380a6fb8f4a = data;
        var_9fc0d380a6fb8f4a.weapon_name = weapon_name;
      }
    }

    if(!var_e527a919afe2f2a5) {
      println("<dev string:x7f7>" + self.name + "<dev string:x827>" + ent_number + "<dev string:x6e6>");
      return;
    }
  } else if(var_52c44c1067f26c9b) {
    telemetry.var_b386b2299a1214b9[field_upgrade] = undefined;
  }

  return var_9fc0d380a6fb8f4a;
}

function private function_72e8422dd3369547(field_upgrade, ent_number) {
  var_9fc0d380a6fb8f4a = function_6a40d868fc8c645f(field_upgrade, undefined, 1, ent_number);
}

function private field_upgrade_stats_track(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(!isDefined(params.ref)) {
    println("<dev string:x85e>");
    return;
  }

  var_9fc0d380a6fb8f4a = function_6a40d868fc8c645f(params.ref, params.inflictor, 0);

  if(!isDefined(var_9fc0d380a6fb8f4a)) {
    return;
  }

  stats = params.stats;
  count = params.count ?? 1;

  if(!isDefined(var_9fc0d380a6fb8f4a.stats[stats])) {
    var_9fc0d380a6fb8f4a.stats[stats] = 0;
  }

  var_9fc0d380a6fb8f4a.stats[stats] += count;

  if(params.highest_multi_kills) {
    var_9fc0d380a6fb8f4a.var_20b212feae9af689 = 1;
  }
}

function private energy_mine_subtype_landed(params) {
  if(!isPlayer(params.player)) {
    return;
  }

  if(!isDefined(params.ref)) {
    println("<dev string:x89b>");
    return;
  }

  field_upgrade = params.ref;
  player = params.player;
  telemetry = player.pers["telemetry"];
  ent_number = self getentitynumber();
  info_struct = function_a0c1fda904125e64();
  subtype = params.subtype ?? "base";
  println("<dev string:x8d9>" + ent_number + "<dev string:x921>" + subtype + "<dev string:x3d5>");

  if(!isDefined(telemetry.var_b386b2299a1214b9[field_upgrade])) {
    telemetry.var_b386b2299a1214b9[field_upgrade] = {
      #var_b0cacf1e714f6e47: []
    };
  }

  telemetry.var_b386b2299a1214b9[field_upgrade].var_b0cacf1e714f6e47[ent_number] = {
    #subtype: subtype, #stats: [], #time: info_struct.time, #round_number: info_struct.round_number
  };

  if(isPlayer(params.player) && subtype == "scatter") {
    params.player notify(#"energy_mine_scatter_landed", self);
  }
}

function private function_78ea20c03d7f979(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(!isDefined(params.ref)) {
    println("<dev string:x92d>");
    return;
  }

  field_upgrade = params.ref;
  var_6aadd35070da0362 = !params.delay_time;
  var_9fc0d380a6fb8f4a = function_6a40d868fc8c645f(field_upgrade, params.var_47c3df8697d4f26, var_6aadd35070da0362);

  if(isDefined(var_9fc0d380a6fb8f4a)) {
    if(isDefined(params.delay_time)) {
      utility::delaythread(params.delay_time, &function_3f9e7f68775f6a22, field_upgrade, var_9fc0d380a6fb8f4a);

      if(isDefined(params.var_47c3df8697d4f26)) {
        ent_number = params.var_47c3df8697d4f26 getentitynumber();
      }

      utility::delaythread(params.delay_time, &function_72e8422dd3369547, field_upgrade, ent_number);
      return;
    }

    function_3f9e7f68775f6a22("super_energy_mine", var_9fc0d380a6fb8f4a);
  }
}

function private energy_mine_carousel_ended(params) {
  function_1d13cb76dfc367de(params, "carousel");
}

function private energy_mine_scatter_started(params) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  var_ae233b834ebfd607 = 4;
  var_6de9db8ad748f5d3 = [];
  var_c7f1122d3ec1e8f6 = [];
  endtime = gettime() + int(var_ae233b834ebfd607 * 1000);

  while(gettime() < endtime) {
    msg = utility::function_22939e0bc589604e(var_ae233b834ebfd607, self, "energy_mine_scatter_landed");

    if(msg["message"] == "energy_mine_scatter_landed") {
      mine = msg[0];

      if(isDefined(mine)) {
        var_6de9db8ad748f5d3[var_6de9db8ad748f5d3.size] = mine;
        var_c7f1122d3ec1e8f6[var_c7f1122d3ec1e8f6.size] = mine getentitynumber();
      }
    }
  }

  while(true) {
    var_6de9db8ad748f5d3 = function_5713d46873b29625(var_6de9db8ad748f5d3);

    if(!var_6de9db8ad748f5d3.size) {
      break;
    }

    waitframe();
  }

  function_1d13cb76dfc367de(params, "scatter", var_c7f1122d3ec1e8f6);
}

function private function_1d13cb76dfc367de(params, subtype, var_c7f1122d3ec1e8f6) {
  if(!isPlayer(self)) {
    return;
  }

  if(!isDefined(params.ref)) {
    println("<dev string:x96b>");
    return;
  }

  field_upgrade = params.ref;
  struct = function_e7f217ed9f42a54c(field_upgrade, subtype, var_c7f1122d3ec1e8f6, 1);
  data_array = struct.data_array;
  weapon_name = struct.weapon_name;

  if(data_array.size) {
    var_ea14a23bf5395741 = undefined;

    foreach(data in data_array) {
      if(!isDefined(var_ea14a23bf5395741)) {
        var_ea14a23bf5395741 = data;

        if(!isDefined(var_ea14a23bf5395741.stats["kills"])) {
          var_ea14a23bf5395741.stats["kills"] = 0;
        }

        continue;
      }

      var_ea14a23bf5395741.stats["kills"] = var_ea14a23bf5395741.stats["kills"] + (data.stats["kills"] ?? 0);

      if(data.var_20b212feae9af689) {
        var_ea14a23bf5395741.var_20b212feae9af689 = 1;
      }
    }

    var_ea14a23bf5395741.weapon_name = weapon_name;
    function_3f9e7f68775f6a22(field_upgrade, var_ea14a23bf5395741);
  }
}

function private function_e7f217ed9f42a54c(field_upgrade, subtype, var_c7f1122d3ec1e8f6, var_52c44c1067f26c9b) {
  telemetry = self.pers["telemetry"];

  if(!isDefined(telemetry.var_b386b2299a1214b9[field_upgrade])) {
    println("<dev string:x9a8>" + self.name + "<dev string:x79a>" + field_upgrade + "<dev string:x6e6>");
    return;
  }

  var_9fc0d380a6fb8f4a = telemetry.var_b386b2299a1214b9[field_upgrade];
  data_array = [];

  if(isDefined(var_9fc0d380a6fb8f4a.var_b0cacf1e714f6e47)) {
    foreach(ent_number, data in var_9fc0d380a6fb8f4a.var_b0cacf1e714f6e47) {
      if(data.subtype == subtype) {
        if(isDefined(var_c7f1122d3ec1e8f6)) {
          if(!arraycontains(var_c7f1122d3ec1e8f6, ent_number)) {
            continue;
          }
        }

        data_array[ent_number] = data;

        if(var_52c44c1067f26c9b) {
          var_9fc0d380a6fb8f4a.var_b0cacf1e714f6e47[ent_number] = undefined;
        }
      }
    }
  }

  weapon_name = var_9fc0d380a6fb8f4a.weapon_name;
  return {
    #weapon_name: weapon_name, #data_array: data_array
  };
}

function private function_edb006348eeeef66(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(!isDefined(params.var_ffc1674def575bfa)) {
    println("<dev string:x9ea>");
    return;
  }

  var_1f9051c606e4fd18 = params.var_ffc1674def575bfa;
  info_struct = function_a0c1fda904125e64();
  self.pers["telemetry"].var_a46ebf03a8e6779a[var_1f9051c606e4fd18] = {
    #stats: [], #start_time: info_struct.time
  };
  function_46fa1fb527f6ea7a(var_1f9051c606e4fd18, 1);
}

function private function_de55ca564792d31f(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(!isDefined(params.var_ffc1674def575bfa)) {
    println("<dev string:xa24>");
    return;
  }

  var_1f9051c606e4fd18 = params.var_ffc1674def575bfa;

  if(!isDefined(self.pers["telemetry"].var_a46ebf03a8e6779a[var_1f9051c606e4fd18])) {
    return;
  }

  function_46fa1fb527f6ea7a(var_1f9051c606e4fd18, 0);
  function_f3d50c5a806592ee(var_1f9051c606e4fd18, self.pers["telemetry"].var_a46ebf03a8e6779a[var_1f9051c606e4fd18]);
  self.pers["telemetry"].var_a46ebf03a8e6779a[var_1f9051c606e4fd18] = undefined;
}

function private function_46fa1fb527f6ea7a(var_1f9051c606e4fd18, is_active) {
  if(var_1f9051c606e4fd18 == "specialty_choice") {
    return;
  }

  var_d54d849df345ef7f = zombie_augments::function_47bee6c8496154b3(var_1f9051c606e4fd18);

  if(isDefined(var_d54d849df345ef7f) && isDefined(var_d54d849df345ef7f.MAJOR)) {
    var_4c411197d5638fd4 = getscriptbundlefieldvalue(var_d54d849df345ef7f.MAJOR, #"augmentname");

    if(isDefined(var_4c411197d5638fd4)) {
      function_b49409ee06b8d6e9(var_4c411197d5638fd4, is_active);
    }
  }

  if(isDefined(var_d54d849df345ef7f) && isDefined(var_d54d849df345ef7f.MINOR)) {
    var_4d84340989ac7ec0 = getscriptbundlefieldvalue(var_d54d849df345ef7f.MINOR, #"augmentname");

    if(isDefined(var_4d84340989ac7ec0)) {
      function_b49409ee06b8d6e9(var_4d84340989ac7ec0, is_active);
    }
  }
}

function private perk_stats_track(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(!isDefined(params.var_ffc1674def575bfa)) {
    println("<dev string:xa5f>");
    return;
  }

  var_1f9051c606e4fd18 = params.var_ffc1674def575bfa;

  if(!isDefined(self.pers["telemetry"].var_a46ebf03a8e6779a[var_1f9051c606e4fd18])) {
    return;
  }

  var_a46ebf03a8e6779a = self.pers["telemetry"].var_a46ebf03a8e6779a[var_1f9051c606e4fd18];

  if(isDefined(params.stats)) {
    stats = params.stats;
    count = params.count ?? 1;

    if(!isDefined(var_a46ebf03a8e6779a.stats[stats])) {
      var_a46ebf03a8e6779a.stats[stats] = 0;
    }

    var_a46ebf03a8e6779a.stats[stats] += count;
  }

  if(isDefined(params.highest_critical_damage)) {
    if(!isDefined(var_a46ebf03a8e6779a.highest_critical_damage)) {
      var_a46ebf03a8e6779a.highest_critical_damage = 0;
    }

    var_a46ebf03a8e6779a.highest_critical_damage = max(var_a46ebf03a8e6779a.highest_critical_damage, params.highest_critical_damage);
  }
}

function private function_f3d50c5a806592ee(var_1f9051c606e4fd18, var_a46ebf03a8e6779a) {
  info_struct = function_a0c1fda904125e64();
  time_active = info_struct.time - var_a46ebf03a8e6779a.start_time;
  prestige_level = function_469682891f0123ee();
  var_da6175121f0769cb = self dlog_recordplayerevent("dlog_event_zm_player_perk_stats", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "perk_name", getxhash(var_1f9051c606e4fd18), "time_active", time_active, "revives", var_a46ebf03a8e6779a.stats["revives"] ?? 0, "kills", var_a46ebf03a8e6779a.stats["kills"] ?? 0, "multi_kills", var_a46ebf03a8e6779a.stats["multi_kills"] ?? 0, "critical_kills", var_a46ebf03a8e6779a.stats["critical_kills"] ?? 0, "highest_critical_damage", int(var_a46ebf03a8e6779a.highest_critical_damage ?? 0), "melee_kills", var_a46ebf03a8e6779a.stats["melee_kills"] ?? 0, "special_zombie_kills", var_a46ebf03a8e6779a.stats["special_zombie_kills"] ?? 0, "elite_zombie_kills", var_a46ebf03a8e6779a.stats["elite_zombie_kills"] ?? 0, "is_ranked", info_struct.is_ranked, "season", info_struct.season, "prestige_level", prestige_level, "uses", 1, "wmod_kills", var_a46ebf03a8e6779a.stats["wmod_kills"] ?? 0, "kills_while_active", var_a46ebf03a8e6779a.stats["kills_while_active"] ?? 0, "third_primary_weapons_kills", var_a46ebf03a8e6779a.stats["third_primary_weapons_kills"] ?? 0]);

  if(isDefined(self.pers["telemetry"].player_perk_stats_count) && var_da6175121f0769cb) {
    self.pers["telemetry"].player_perk_stats_count++;
  }
}

function private function_fde6233651fb779b(player) {
  if(player.pers["telemetry"].var_a46ebf03a8e6779a.size) {
    foreach(var_1f9051c606e4fd18, stats in player.pers["telemetry"].var_a46ebf03a8e6779a) {
      player function_f3d50c5a806592ee(var_1f9051c606e4fd18, stats);
    }
  }
}

function private function_d1223236eb5bd4e6(var_1f9051c606e4fd18) {
  return utility::issharedfuncdefined(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb") && self[[utility::getsharedfunc(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb")]](var_1f9051c606e4fd18);
}

function private function_ff7549c2f477fdec(victim) {
  if(function_d1223236eb5bd4e6("specialty_m_mod")) {
    callback::callback("perk_stats_track", {
      #stats: "melee_kills", #var_ffc1674def575bfa: "specialty_m_mod"});

    if(victim.aicategory == "special") {
      callback::callback("perk_stats_track", {
        #stats: "special_zombie_kills", #var_ffc1674def575bfa: "specialty_m_mod"});
      return;
    }

    if(victim.aicategory == "elite" || victim.aicategory == "hvt") {
      callback::callback("perk_stats_track", {
        #stats: "elite_zombie_kills", #var_ffc1674def575bfa: "specialty_m_mod"});
    }
  }
}

function private function_84059f6fafa8103e(sparams) {
  if(function_d1223236eb5bd4e6("specialty_w_mod")) {
    if(sparams.victim.var_dd22e69947766504) {
      callback::callback("perk_stats_track", {
        #stats: "wmod_kills", #var_ffc1674def575bfa: "specialty_w_mod"});
    }
  }
}

function private function_930c80156fab6f8(sparams) {
  if(function_d1223236eb5bd4e6("specialty_vulture_aid")) {
    if(sparams.smeansofdeath == "MOD_MELEE") {
      callback::callback("perk_stats_track", {
        #stats: "melee_kills", #var_ffc1674def575bfa: "specialty_vulture_aid"});
    }
  }
}

function private function_8db5dd88389306f1() {
  if(function_d1223236eb5bd4e6("specialty_d_mod")) {
    callback::callback("perk_stats_track", {
      #stats: "kills_while_active", #var_ffc1674def575bfa: "specialty_d_mod"});
  }
}

function private function_8838716c2c847527(sparams) {
  if(function_d1223236eb5bd4e6("specialty_z_mod")) {
    if(sparams.sweapon == self.var_3bf72dcd2775aa78) {
      callback::callback("perk_stats_track", {
        #stats: "third_primary_weapons_kills", #var_ffc1674def575bfa: "specialty_z_mod"});
    }
  }
}

function private function_d92e2eb78c1a6e05(params) {
  telemetry = self.pers["telemetry"];

  if(isDefined(telemetry.var_a46ebf03a8e6779a["specialty_elemental_pop"])) {
    telemetry.var_a46ebf03a8e6779a["specialty_elemental_pop"].var_ed3de5bf0b51882b = gettime();
  }
}

function private function_8c5361cd0081124f(params) {
  if(!isDefined(params.ammomod_name)) {
    println("<dev string:xa9d>");
    return;
  }

  telemetry = self.pers["telemetry"];
  ammomod_name = params.ammomod_name;
  telemetry.var_576a1e4f1651c107 = ammomod_name;

  if(isDefined(telemetry.var_a46ebf03a8e6779a["specialty_elemental_pop"]) && telemetry.var_a46ebf03a8e6779a["specialty_elemental_pop"].var_ed3de5bf0b51882b == gettime()) {
    var_a46ebf03a8e6779a = telemetry.var_a46ebf03a8e6779a["specialty_elemental_pop"];

    if(getdvarint(@ "hash_944f45658d897fd3", 0)) {
      println("<dev string:xad9>" + ammomod_name + "<dev string:x3d5>");
    }

    var_a46ebf03a8e6779a.var_195467f6f37a1265 = ammomod_name;
    var_a46ebf03a8e6779a.var_4abf57ed986e2a6 = 0;
    var_a46ebf03a8e6779a.var_703cb2018fa29a11 = 0;

    if(isent(params.victim) && isagent(params.victim)) {
      var_a46ebf03a8e6779a.victim = params.victim;
    }
  }

  if(isDefined(telemetry.var_2f850fc70ee6e694[ammomod_name])) {
    var_2f850fc70ee6e694 = telemetry.var_2f850fc70ee6e694[ammomod_name];
    var_2f850fc70ee6e694.var_c023dcd573054011 = gettime();
    var_2f850fc70ee6e694.var_4abf57ed986e2a6 = 0;

    if(isent(params.victim) && isagent(params.victim)) {
      var_2f850fc70ee6e694.victim = params.victim;
    }
  }
}

function private function_43abe65717792893(victim, sparams, var_96081149d963d11c) {
  telemetry = self.pers["telemetry"];
  ammomod_name = telemetry.var_576a1e4f1651c107;

  if(!isDefined(ammomod_name)) {
    return;
  }

  var_907d0e8bd27c2eee = 0;
  var_3a7992faa5245a4c = 0;
  var_40dd87e63932ce83 = 0;
  var_2c02a7cb28759083 = 0;

  switch (ammomod_name) {
    case #"hash_ac0effad69e31045":
      if(victim.var_ac25c83cc83c04c5 || sparams.smeansofdeath == "MOD_ELEMENTAL_DARK") {
        var_907d0e8bd27c2eee = 1;
        var_3a7992faa5245a4c = 1;
      }

      break;
    case #"hash_853faa00a9ff1020":
      if(var_96081149d963d11c) {
        var_907d0e8bd27c2eee = 1;
        var_2c02a7cb28759083 = 1;
      }

      break;
    case #"hash_fe0fd5228eda0f07":
      if(victim utility::ent_flag("cryofreeze_active")) {
        var_907d0e8bd27c2eee = 1;
      }

      break;
    case #"hash_afaaf053b2461f8a":
      if(victim utility::ent_flag("deadwire_stunned")) {
        var_907d0e8bd27c2eee = 1;
        var_3a7992faa5245a4c = 1;
      }

      break;
    case #"hash_646d6f8aee3339b1":
      if(sparams.smeansofdeath == "MOD_ELEMENTAL_LIGHT") {
        var_907d0e8bd27c2eee = 1;
      }

      break;
    case #"hash_4f5cd54aaf7f106":
      if(victim status_effects::function_fa35fc2723e956eb("burn", "napalmburst")) {
        var_907d0e8bd27c2eee = 1;
      }

      break;
    case #"hash_41d942d30dd3f804":
      if(victim utility::ent_flag("is_shatterblast_target") || victim.var_232e2d8941b0fabf && victim utility::ent_flag("shatterblast_damage")) {
        var_907d0e8bd27c2eee = 1;
        var_3a7992faa5245a4c = 1;
        var_40dd87e63932ce83 = 1;
      }

      break;
    case #"hash_181a8e483a8ecc93":
      if(victim utility::ent_flag("fw_damage")) {
        var_907d0e8bd27c2eee = 1;
        var_3a7992faa5245a4c = 1;
      }

      break;
    default:
      break;
  }

  if(ammomod_name == telemetry.var_a46ebf03a8e6779a["specialty_elemental_pop"].var_195467f6f37a1265) {
    var_a46ebf03a8e6779a = telemetry.var_a46ebf03a8e6779a["specialty_elemental_pop"];

    var_3e7418bfc87190cf = getdvarint(@ "hash_944f45658d897fd3", 0);

    if(var_a46ebf03a8e6779a.var_703cb2018fa29a11 > 0 && gettime() - var_a46ebf03a8e6779a.var_703cb2018fa29a11 > 2000) {
      var_a46ebf03a8e6779a.var_4abf57ed986e2a6 = 0;

      if(var_3e7418bfc87190cf) {
        println("<dev string:xb1a>" + ammomod_name + "<dev string:x3d5>");
      }
    }

    var_a46ebf03a8e6779a.var_703cb2018fa29a11 = gettime();
    callback::callback("perk_stats_track", {
      #stats: "kills", #var_ffc1674def575bfa: "specialty_elemental_pop"});

    if(var_3e7418bfc87190cf) {
      println("<dev string:xb66>" + ammomod_name + "<dev string:x3d5>");
    }

    var_a46ebf03a8e6779a.var_4abf57ed986e2a6++;

    if(var_a46ebf03a8e6779a.var_4abf57ed986e2a6 == 5) {
      callback::callback("perk_stats_track", {
        #stats: "multi_kills", #var_ffc1674def575bfa: "specialty_elemental_pop"});

      if(var_3e7418bfc87190cf) {
        println("<dev string:xbb0>" + ammomod_name + "<dev string:x3d5>");
      }
    }
  }

  if(!isDefined(telemetry.var_2f850fc70ee6e694[ammomod_name])) {
    return;
  }

  var_2f850fc70ee6e694 = telemetry.var_2f850fc70ee6e694[ammomod_name];

  if(victim.aicategory == "special") {
    callback::callback("ammomod_stats_track", {
      #stats: "special_zombie_kills", #ammo_mod_name: ammomod_name
    });
  } else if(victim.aicategory == "elite" || victim.aicategory == "hvt") {
    callback::callback("ammomod_stats_track", {
      #stats: "elite_zombie_kills", #ammo_mod_name: ammomod_name
    });
  }

  if(var_907d0e8bd27c2eee) {
    callback::callback("ammomod_stats_track", {
      #stats: "kills", #ammo_mod_name: ammomod_name
    });
  }

  if(var_3a7992faa5245a4c) {
    var_2f850fc70ee6e694.var_4abf57ed986e2a6++;
    var_cc9559120cd5428d = 5;

    if(ammomod_name == "shatterblast") {
      var_cc9559120cd5428d = 2;
    } else if(ammomod_name == "fw_ammomod") {
      var_cc9559120cd5428d = 2;
    }

    if(var_2f850fc70ee6e694.var_4abf57ed986e2a6 == var_cc9559120cd5428d) {
      callback::callback("ammomod_stats_track", {
        #stats: "multi_kills", #ammo_mod_name: ammomod_name
      });
    }

    if(var_40dd87e63932ce83) {
      if(var_2f850fc70ee6e694.var_4abf57ed986e2a6 >= 5) {
        if(!isDefined(var_2f850fc70ee6e694.highest_multi_kills)) {
          var_2f850fc70ee6e694.highest_multi_kills = 5;
        }

        var_2f850fc70ee6e694.highest_multi_kills = int(max(var_2f850fc70ee6e694.highest_multi_kills, var_2f850fc70ee6e694.var_4abf57ed986e2a6));
      }
    }
  }

  if(var_2c02a7cb28759083) {
    var_2f850fc70ee6e694.var_4abf57ed986e2a6++;
    var_2f850fc70ee6e694.var_628943444abd02a4 = int(max(var_2f850fc70ee6e694.var_628943444abd02a4, var_2f850fc70ee6e694.var_4abf57ed986e2a6));
  }
}

function private function_66391f59b8a839e8(victim) {
  if(victim status_effects::function_fa35fc2723e956eb("burn", "napalmburst")) {
    foreach(var_c6321cb8cd32b6a0 in victim.status_effects["burn"]) {
      if(var_c6321cb8cd32b6a0.unique_id == "napalmburst" && var_c6321cb8cd32b6a0.attacker == self) {
        callback::callback("ammomod_stats_track", {
          #stats: "assists", #ammo_mod_name: "napalmburst"});
        break;
      }
    }
  }
}

function private function_cd23d4716776897e(var_7bc40c776026388a, is_active) {
  var_7cf3f9cd5adb0489 = zombie_augments::function_63dfe50717ac9ecf(var_7bc40c776026388a);

  if(isDefined(var_7cf3f9cd5adb0489) && isDefined(var_7cf3f9cd5adb0489.MAJOR)) {
    var_4c411197d5638fd4 = getscriptbundlefieldvalue(var_7cf3f9cd5adb0489.MAJOR, #"augmentname");

    if(isDefined(var_4c411197d5638fd4)) {
      function_b49409ee06b8d6e9(var_4c411197d5638fd4, is_active);
    }
  }

  if(isDefined(var_7cf3f9cd5adb0489) && isDefined(var_7cf3f9cd5adb0489.MINOR)) {
    var_4d84340989ac7ec0 = getscriptbundlefieldvalue(var_7cf3f9cd5adb0489.MINOR, #"augmentname");

    if(isDefined(var_4d84340989ac7ec0)) {
      function_b49409ee06b8d6e9(var_4d84340989ac7ec0, is_active);
    }
  }
}

function private function_3f5e17f12740964a(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(!isDefined(params.ammo_mod_name)) {
    println("<dev string:xc00>");
    return;
  }

  var_7bc40c776026388a = params.ammo_mod_name;
  info_struct = function_a0c1fda904125e64();

  if(!isDefined(self.pers["telemetry"].var_2f850fc70ee6e694[var_7bc40c776026388a])) {
    self.pers["telemetry"].var_2f850fc70ee6e694[var_7bc40c776026388a] = {
      #time_active: 0, #stats: [], #start_time: info_struct.time
    };
  } else {
    self.pers["telemetry"].var_2f850fc70ee6e694[var_7bc40c776026388a].start_time = info_struct.time;
  }

  function_cd23d4716776897e(var_7bc40c776026388a, 1);
}

function private function_4561441f2d1cb2a5(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(!isDefined(params.ammo_mod_name)) {
    println("<dev string:xc41>");
    return;
  }

  var_7bc40c776026388a = params.ammo_mod_name;
  telemetry = self.pers["telemetry"];

  if(!isDefined(telemetry.var_2f850fc70ee6e694[var_7bc40c776026388a])) {
    return;
  }

  function_cd23d4716776897e(var_7bc40c776026388a, 0);
  info_struct = function_a0c1fda904125e64();
  var_2f850fc70ee6e694 = telemetry.var_2f850fc70ee6e694[var_7bc40c776026388a];
  time_active = isDefined(var_2f850fc70ee6e694.start_time) ? max(info_struct.time - var_2f850fc70ee6e694.start_time, level.frameduration) : level.frameduration;
  var_2f850fc70ee6e694.time_active += int(time_active);
  var_2f850fc70ee6e694.start_time = undefined;
}

function private function_19c65878a0db112b(params) {
  lastweapon = params.lastweapon;
  weapon = params.weapon;

  if(ammo_mod::function_8f59fe6e051356ce(lastweapon)) {
    ammo_mod_name = ammo_mod::get_ammo_mod_name(lastweapon);

    if(ammo_mod_name != "") {
      function_4561441f2d1cb2a5({
        #ammo_mod_name: ammo_mod_name
      });
    }
  }

  if(ammo_mod::function_8f59fe6e051356ce(weapon)) {
    ammo_mod_name = ammo_mod::get_ammo_mod_name(weapon);

    if(ammo_mod_name != "") {
      function_3f5e17f12740964a({
        #ammo_mod_name: ammo_mod_name
      });
    }
  }
}

function private ammomod_stats_track(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(!isDefined(params.ammo_mod_name)) {
    println("<dev string:xc81>");
    return;
  }

  var_7bc40c776026388a = params.ammo_mod_name;

  if(!isDefined(self.pers["telemetry"].var_2f850fc70ee6e694[var_7bc40c776026388a])) {
    return;
  }

  var_2f850fc70ee6e694 = self.pers["telemetry"].var_2f850fc70ee6e694[var_7bc40c776026388a];

  if(isDefined(params.stats)) {
    stats = params.stats;
    count = params.count ?? 1;

    if(!isDefined(var_2f850fc70ee6e694.stats[stats])) {
      var_2f850fc70ee6e694.stats[stats] = 0;
    }

    var_2f850fc70ee6e694.stats[stats] += count;
  }
}

function private function_ca4776ce7f4cc1ee(var_7bc40c776026388a, var_2f850fc70ee6e694) {
  info_struct = function_a0c1fda904125e64();
  time_active = var_2f850fc70ee6e694.time_active ?? 0;
  prestige_level = function_469682891f0123ee();

  if(isDefined(var_2f850fc70ee6e694.start_time)) {
    var_ea351dc941b35135 = max(info_struct.time - var_2f850fc70ee6e694.start_time, level.frameduration);
    time_active += int(var_ea351dc941b35135);
  }

  var_da6175121f0769cb = self dlog_recordplayerevent("dlog_event_zm_player_ammo_mod_stats", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "ammo_mod_name", getxhash(var_7bc40c776026388a), "time_active", time_active, "kills", var_2f850fc70ee6e694.stats["kills"] ?? 0, "zombies_ignited", var_2f850fc70ee6e694.stats["zombies_ignited"] ?? 0, "assists", var_2f850fc70ee6e694.stats["assists"] ?? 0, "zombies_frozen", var_2f850fc70ee6e694.stats["zombies_frozen"] ?? 0, "special_zombies_frozen", var_2f850fc70ee6e694.stats["special_zombies_frozen"] ?? 0, "zombies_electrocuted", var_2f850fc70ee6e694.stats["zombies_electrocuted"] ?? 0, "multi_kills", var_2f850fc70ee6e694.stats["multi_kills"] ?? 0, "gibs", var_2f850fc70ee6e694.stats["gibs"] ?? 0, "highest_multi_kills", var_2f850fc70ee6e694.highest_multi_kills ?? 0, "highest_kills_by_zombie_brain_rotted", var_2f850fc70ee6e694.var_628943444abd02a4 ?? 0, "zombies_brain_rotted", var_2f850fc70ee6e694.stats["zombies_brain_rotted"] ?? 0, "is_ranked", info_struct.is_ranked, "season", info_struct.season, "prestige_level", prestige_level, "elite_zombie_kills", var_2f850fc70ee6e694.stats["elite_zombie_kills"] ?? 0, "special_zombie_kills", var_2f850fc70ee6e694.stats["special_zombie_kills"] ?? 0, "health_healed", var_2f850fc70ee6e694.stats["health_healed"] ?? 0]);

  if(isDefined(self.pers["telemetry"].player_ammo_mod_stats_count) && var_da6175121f0769cb) {
    self.pers["telemetry"].player_ammo_mod_stats_count++;
  }
}

function private function_d72ad5241bab766b(player) {
  if(player.pers["telemetry"].var_2f850fc70ee6e694.size) {
    foreach(var_7bc40c776026388a, stats in player.pers["telemetry"].var_2f850fc70ee6e694) {
      player function_ca4776ce7f4cc1ee(var_7bc40c776026388a, stats);
    }
  }
}

function private function_52e88c9d699f50e2(params) {
  if(isPlayer(params.attacker)) {
    params.attacker callback::callback("ammomod_stats_track", {
      #stats: "zombies_ignited", #ammo_mod_name: "napalmburst"});
  }
}

function private on_enemy_cryofreeze(params) {
  if(isPlayer(params.attacker)) {
    params.attacker callback::callback("ammomod_stats_track", {
      #stats: "zombies_frozen", #ammo_mod_name: "cryofreeze"});

    if(self.aicategory == "special") {
      params.attacker callback::callback("ammomod_stats_track", {
        #stats: "special_zombies_frozen", #ammo_mod_name: "cryofreeze"});
    }
  }
}

function private function_27165913099fc21f(params) {
  if(isPlayer(params.attacker)) {
    params.attacker callback::callback("ammomod_stats_track", {
      #stats: "zombies_electrocuted", #ammo_mod_name: "deadwire"});
  }
}

function private function_966146219a0cd569(params) {
  if(isPlayer(params.attacker) && params.zombie.forceannihilate) {
    params.attacker callback::callback("ammomod_stats_track", {
      #stats: "gibs", #ammo_mod_name: "shadowvortex"});
  }
}

function private function_3c1837b2039e64c1(params) {
  if(isPlayer(params.attacker)) {
    player = params.attacker;

    if(isDefined(player.pers["telemetry"].var_2f850fc70ee6e694["shatterblast"])) {
      player.pers["telemetry"].var_2f850fc70ee6e694["shatterblast"].var_4abf57ed986e2a6 = 0;
    }
  }
}

function private function_c4ef4340645cbc56(params) {
  if(isPlayer(params.attacker)) {
    player = params.attacker;
    player callback::callback("ammomod_stats_track", {
      #stats: "zombies_brain_rotted", #ammo_mod_name: "brainrot"});

    if(isDefined(player.pers["telemetry"].var_2f850fc70ee6e694["brainrot"])) {
      var_2f850fc70ee6e694 = player.pers["telemetry"].var_2f850fc70ee6e694["brainrot"];
      var_2f850fc70ee6e694.var_4abf57ed986e2a6 = 0;

      if(!isDefined(var_2f850fc70ee6e694.var_628943444abd02a4)) {
        var_2f850fc70ee6e694.var_628943444abd02a4 = 0;
      }
    }
  }
}

function private function_aca0144dec72535d(params) {
  if(isPlayer(self)) {
    callback::callback("ammomod_stats_track", {
      #count: params.count, #stats: "health_healed", #ammo_mod_name: "lightray"});
  }
}

function private function_9c6fe018641ab71(params) {
  if(isDefined(self.pers["summary"]["essence_acquired"])) {
    self.pers["summary"]["essence_acquired"] = self.pers["summary"]["essence_acquired"] + params.points;
    return;
  }

  self.pers["summary"]["essence_acquired"] = params.points;
}

function private function_6501cbe1558ebef5(params) {
  if(params.currencytype == #"salvage") {
    if(!isDefined(self.pers["summary"]["salvage_acquired"])) {
      self.pers["summary"]["salvage_acquired"] = 0;
    }

    self.pers["summary"]["salvage_acquired"] = self.pers["summary"]["salvage_acquired"] + params.amount;
    return;
  }

  if(params.currencytype == #"essence") {
    if(!isDefined(self.pers["summary"]["essence_acquired"])) {
      self.pers["summary"]["essence_acquired"] = 0;
    }

    self.pers["summary"]["essence_acquired"] = self.pers["summary"]["essence_acquired"] + params.amount;
  }
}

function private function_2e33f9e1e8570d84(params) {
  if(params.currencytype == #"salvage") {
    if(!isDefined(self.pers["summary"]["salvage_spent"])) {
      self.pers["summary"]["salvage_spent"] = 0;
    }

    self.pers["summary"]["salvage_spent"] = self.pers["summary"]["salvage_spent"] + params.amount;
  } else if(params.currencytype == #"essence") {
    if(!isDefined(self.pers["summary"]["essence_spent"])) {
      self.pers["summary"]["essence_spent"] = 0;
    }

    self.pers["summary"]["essence_spent"] = self.pers["summary"]["essence_spent"] + params.amount;
  }

  if(params.reason == #"fast_travel") {
    function_ce4d11576d624ee5(params);
    return;
  }

  if(params.reason == #"ammo_cache") {
    function_9f239038e3f63ae5(params);
  }
}

function private function_f7a043c6404dcadb(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(!isDefined(params.augmentname)) {
    println("<dev string:xcc2>");
    return;
  }

  augmentname = params.augmentname;
  info_struct = function_a0c1fda904125e64();

  if(!isDefined(self.pers["telemetry"].var_8836670526ccde31[augmentname])) {
    self.pers["telemetry"].var_8836670526ccde31[augmentname] = {
      #reason: params.reason, #ismajor: params.ismajor, #augmenttype: params.augmenttype, #time_active: 0
    };
  }
}

function private function_b49409ee06b8d6e9(augmentname, is_active) {
  if(!(isDefined(augmentname) && isDefined(self.pers["telemetry"].var_8836670526ccde31[augmentname]))) {
    return;
  }

  stats = self.pers["telemetry"].var_8836670526ccde31[augmentname];

  if(is_active) {
    if(!isDefined(stats.var_1e45d44e1ebca0bf)) {
      info_struct = function_a0c1fda904125e64();
      stats.var_1e45d44e1ebca0bf = info_struct.time;
    }

    return;
  }

  if(isDefined(stats.var_1e45d44e1ebca0bf)) {
    info_struct = function_a0c1fda904125e64();
    time_active = int(max(info_struct.time - stats.var_1e45d44e1ebca0bf, level.frameduration));

    if(!isDefined(stats.time_active)) {
      stats.time_active = 0;
    }

    stats.time_active += time_active;
    stats.var_1e45d44e1ebca0bf = undefined;
  }
}

function private function_a9ed7700ad7180b8(player) {
  if(player.pers["telemetry"].var_8836670526ccde31.size) {
    foreach(augmentname, stats in player.pers["telemetry"].var_8836670526ccde31) {
      player function_a7b4a2b4efecbdbf(augmentname, stats);
    }
  }
}

function private function_a7b4a2b4efecbdbf(augmentname, stats) {
  info_struct = function_a0c1fda904125e64();
  time_active = stats.time_active;
  prestige_level = function_469682891f0123ee();

  if(isDefined(stats.var_1e45d44e1ebca0bf)) {
    time_active += info_struct.time - stats.var_1e45d44e1ebca0bf;
  }

  if(time_active == 0) {
    return;
  }

  var_da6175121f0769cb = self dlog_recordplayerevent("dlog_event_zm_player_augment_stats", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "augment_name", getxhash(augmentname), "time_active", time_active, "augment_type", getxhash(stats.augmenttype), "is_major", stats.ismajor == 1 ? 1 : 0, "is_ranked", info_struct.is_ranked, "season", info_struct.season, "prestige_level", prestige_level, "augment_loadout_type", stats.reason ?? #"unknown"]);

  if(isDefined(self.pers["telemetry"].player_augment_stats_count) && var_da6175121f0769cb) {
    self.pers["telemetry"].player_augment_stats_count++;
  }
}

function private function_359b8f55dd2e8186(params) {
  if(!isDefined(params.quest_name)) {
    println("<dev string:xd04>");
    return;
  }

  if(!isDefined(params.step_name)) {
    println("<dev string:xd3f>");
    return;
  }

  utility::flag_wait("onStartGameTypeFinished");

  if(!game["telemetry"].var_13dc416954d89c27) {
    game["telemetry"].var_13dc416954d89c27 = {
      #steps: [], #quest_name: params.quest_name
    };
  }

  info_struct = function_a0c1fda904125e64();

  if(isDefined(game["telemetry"].var_13dc416954d89c27.steps[params.step_name])) {
    stats = game["telemetry"].var_13dc416954d89c27.steps[params.step_name];
    stats.start_time = info_struct.time;
    stats.start_round = info_struct.round_number;
    return;
  }

  stats = {
    #start_round: info_struct.round_number, #start_time: info_struct.time
  };
  game["telemetry"].var_13dc416954d89c27.steps[params.step_name] = stats;
}

function private function_3defc7c11ee265dd(params) {
  if(!isDefined(params.quest_name)) {
    println("<dev string:xd79>");
    return;
  }

  if(!isDefined(params.step_name)) {
    println("<dev string:xdb7>");
    return;
  }

  if(!game["telemetry"].var_13dc416954d89c27) {
    println("<dev string:xdf4>");
    return;
  }

  info_struct = function_a0c1fda904125e64();
  step_name = params.step_name;

  if(isDefined(game["telemetry"].var_13dc416954d89c27.steps[step_name])) {
    stats = game["telemetry"].var_13dc416954d89c27.steps[step_name];
    stats.end_time = info_struct.time;
    stats.end_round = info_struct.round_number;
    stats.var_79c108833c8e3b9 = 1;
    function_a9666c01ce6659fd(game["telemetry"].var_13dc416954d89c27.quest_name, step_name, stats);
    game["telemetry"].var_13dc416954d89c27.steps[step_name] = undefined;
  }
}

function private function_a9666c01ce6659fd(quest_name, step_name, stats) {
  info_struct = function_a0c1fda904125e64();
  is_solo_match = isdedicatedserver() ? zm_save::function_7f95062d1bfe23b5() : 0;
  is_save_reload = level.var_a61a85ad97fb6fae.var_cccdb0a426251ee0 ?? 0;
  is_one_party_playlist = function_7a3d4348b3110c54();
  dlog_recordevent("dlog_event_zm_mq_tracking", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "mq_name", getxhash(quest_name), "quest_step_name", getxhash(step_name), "quest_step_start_time", stats.start_time, "quest_step_start_round", stats.start_round, "quest_step_end_time", stats.end_time ?? -1, "quest_step_end_round", stats.end_round ?? -1, "quest_step_end_result", stats.var_79c108833c8e3b9 ?? 0, "is_solo_match", is_solo_match, "is_save_reload", is_save_reload, "is_one_party_playlist", is_one_party_playlist]);
}

function private function_cd15bd922e271ec6(endreason) {
  if(!game["telemetry"].var_13dc416954d89c27) {
    return;
  }

  var_7c56af0c6707b34c = endreason == 6 ? 3 : undefined;

  foreach(step_name, stats in game["telemetry"].var_13dc416954d89c27.steps) {
    if(var_7c56af0c6707b34c) {
      stats.var_79c108833c8e3b9 = var_7c56af0c6707b34c;
    }

    function_a9666c01ce6659fd(game["telemetry"].var_13dc416954d89c27.quest_name, step_name, stats);
  }
}

function private on_player_death(params) {
  if(level.var_41e82ca9c2b4c55a && params.meansofdeath == "MOD_SUICIDE") {
    return;
  }

  function_fd02e404e7ca62dc(0, 1, 0);
}

function private function_fd02e404e7ca62dc(was_knocked, was_killed, was_revived) {
  if(!isPlayer(self)) {
    return;
  }

  info_struct = function_a0c1fda904125e64();
  var_6cc17c32c1d9442b = self.pers["telemetry"].var_e550ff4c99e1b348.subclass ?? "unknown";
  weapon_name = self.pers["telemetry"].var_e550ff4c99e1b348.weapon_name ?? "none";
  self dlog_recordplayerevent("dlog_event_zm_player_death", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round", info_struct.round_number, "matchtime_ms", info_struct.time, "was_knocked", was_knocked, "was_killed", was_killed, "was_revived", was_revived, "location_x", self.origin[0], "location_y", self.origin[1], "location_z", self.origin[2], "attacker", getxhash(var_6cc17c32c1d9442b), "weapon_name", getxhash(weapon_name)]);
}

function private function_ce4d11576d624ee5(params) {
  if(!isPlayer(self)) {
    return;
  }

  info_struct = function_a0c1fda904125e64();
  cost = params.amount ?? 0;
  currency = function_5500181132dcbc51(params.currencytype);
  self dlog_recordplayerevent("dlog_event_zm_player_fast_travel", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round", info_struct.round_number, "matchtime_ms", info_struct.time, "cost", cost, "currency", currency, "pos_x", self.origin[0], "pos_y", self.origin[1], "pos_z", self.origin[2]]);
}

function private function_9f239038e3f63ae5(params) {
  if(!isPlayer(self)) {
    return;
  }

  info_struct = function_a0c1fda904125e64();
  cost = params.amount ?? 0;
  currency = function_5500181132dcbc51(params.currencytype);
  self dlog_recordplayerevent("dlog_event_zm_player_ammo_cache", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round", info_struct.round_number, "matchtime_ms", info_struct.time, "cost", cost, "currency", currency, "pos_x", self.origin[0], "pos_y", self.origin[1], "pos_z", self.origin[2]]);
}

function private function_9a0dd10580b95432(params) {
  if(!isPlayer(self)) {
    return;
  }

  info_struct = function_a0c1fda904125e64();
  self.pers["telemetry"].var_2f0e29a85a4939d9 = info_struct.time;
  self.pers["telemetry"].var_69eb99d2aefe5978 = info_struct.round_number;
}

function private function_3f7664e7bf3c0c45(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(!isDefined(self.pers["telemetry"].var_2f0e29a85a4939d9)) {
    println("<dev string:xe35>");
    return;
  }

  info_struct = function_a0c1fda904125e64();
  duration = info_struct.time - self.pers["telemetry"].var_2f0e29a85a4939d9;
  self dlog_recordplayerevent("dlog_event_zm_player_rampage_inducer", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "start_time", self.pers["telemetry"].var_2f0e29a85a4939d9, "start_round", self.pers["telemetry"].var_69eb99d2aefe5978 ?? 1, "duration", duration, "end_round", info_struct.round_number]);
  self.pers["telemetry"].var_2f0e29a85a4939d9 = undefined;
  self.pers["telemetry"].var_69eb99d2aefe5978 = undefined;
}

function private function_7aab4ba517a6671a(player) {
  if(!isDefined(player.pers["telemetry"].var_2f0e29a85a4939d9)) {
    return;
  }

  player function_3f7664e7bf3c0c45({});
}

function private function_1b88dbde3c6640a2(params) {
  powerup = params.powerup;
  player = params.player;

  if(!isPlayer(player) || !isDefined(powerup.str_powerup)) {
    return;
  }

  info_struct = function_a0c1fda904125e64();
  player dlog_recordplayerevent("dlog_event_zm_player_power_up_collect", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round", info_struct.round_number, "matchtime_ms", info_struct.time, "power_up", getxhash(powerup.str_powerup), "pos_x", player.origin[0], "pos_y", player.origin[1], "pos_z", player.origin[2]]);
}

function private function_37cf06ba687c5dbe(params) {
  if(!isPlayer(params.player)) {
    return;
  }

  player = params.player;
  trial_name = params.var_c2afe1a671205584;
  trial_list_id = params.var_19cd9b8d08f8a7c9;
  trial_struct_id = params.var_7c00f823b7c297d4;
  currency = isDefined(params.currency) ? function_5500181132dcbc51(params.currency) : 0;
  cost = params.cost ?? 0;
  round_scaler = params.round_scaler ?? 1;
  client_uno_id = player getplayerunoid();
  info_struct = function_a0c1fda904125e64();
  dlog_recordevent("dlog_event_zm_sam_trial_triggered", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round", info_struct.round_number, "matchtime_ms", info_struct.time, "trial_name", trial_name, "trial_list_id", trial_list_id, "trial_struct_id", trial_struct_id, "client_uno_id", client_uno_id, "currency", currency, "cost", cost, "pos_x", player.origin[0], "pos_y", player.origin[1], "pos_z", player.origin[2], "round_scaler", round_scaler]);
}

function private function_49030e451e16fb37(params) {
  level thread function_e48e19097e5f7506(params);
}

function private function_e48e19097e5f7506(params) {
  level endon(#"game_ended");
  trial_name = params.var_c2afe1a671205584;
  trial_list_id = params.var_19cd9b8d08f8a7c9;
  trial_struct_id = params.var_7c00f823b7c297d4;
  trial_result = 0;
  round_scaler = params.round_scaler ?? 1;
  mastery_achieved = params.mastery_achieved ? 1 : 0;
  info_struct = function_a0c1fda904125e64();
  result = level utility::function_61754ffd8e0a4959(5, "trial_result");

  if(result["message"] != "timeout" && isDefined(result[0])) {
    trial_result = result[0];
  }

  dlog_recordevent("dlog_event_zm_sam_trial_ended", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "round", info_struct.round_number, "matchtime_ms", info_struct.time, "trial_name", trial_name, "trial_list_id", trial_list_id, "trial_struct_id", trial_struct_id, "result", trial_result, "round_scaler", round_scaler, "mastery_achieved", mastery_achieved]);
}

function private function_d81132e4ca605e4e(player) {
  if(!level.var_ce5e5942087ede11.size || !level.var_c4ffb30e278ebec8.size) {
    return;
  }

  info_struct = function_a0c1fda904125e64();
  prestige_level = player function_469682891f0123ee();

  foreach(relic_name in level.var_ce5e5942087ede11) {
    if(relic_name && level.var_c4ffb30e278ebec8[relic_name]) {
      lootid = level.var_c4ffb30e278ebec8[relic_name].lootid;
      var_b4972287fb8f7b83 = loot::function_f54ecb89dfab8e8c(lootid);
      relic_tier = level.var_c4ffb30e278ebec8[relic_name].tier;

      if(!isDefined(var_b4972287fb8f7b83)) {
        println("<dev string:xe8d>" + lootid + "<dev string:xece>" + getxhashsourcename(relic_name));
        continue;
      }

      var_596590136b015a9e = getxhash(var_b4972287fb8f7b83);
      player dlog_recordplayerevent("dlog_event_zm_player_relic_stats", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "playlist_name", info_struct.playlist_name, "is_ranked", info_struct.is_ranked, "season", info_struct.season, "prestige_level", prestige_level, "match_relic_tier", level.var_7b4a8d359bf67f40 ?? 0, "relic_name", var_596590136b015a9e, "relic_tier", relic_tier]);
    }
  }
}

function private function_f31dcfe65053dc25(params) {
  if(!level.var_c4ffb30e278ebec8.size > 0) {
    return;
  }

  player = params.player ?? self;
  var_29c7001cc55ded5a = params.var_29c7001cc55ded5a ?? player;

  if(!isPlayer(player)) {
    return;
  }

  info_struct = function_a0c1fda904125e64();
  relic_tier = params.relic_tier ?? 0;
  var_a15f9ff2ad315eba = player getxuid() ?? 0;
  var_906f44f723217a03 = var_29c7001cc55ded5a getxuid() ?? 0;
  player dlog_recordplayerevent("dlog_event_zm_player_connected_relics_info", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "relic_tier", relic_tier, "player_xuid", var_a15f9ff2ad315eba, "partyleader_xuid", var_906f44f723217a03]);
}

function private function_f8823b43af695910(params) {
  if(!level.var_c4ffb30e278ebec8.size > 0) {
    return;
  }

  player = params.player ?? self;

  if(!isPlayer(player)) {
    return;
  }

  info_struct = function_a0c1fda904125e64();
  relic_tier = params.relic_tier ?? 0;
  var_a15f9ff2ad315eba = player getxuid() ?? 0;
  player dlog_recordplayerevent("dlog_event_zm_player_host_relics_chosen", ["map", info_struct.map_name, "game_type", info_struct.game_type, "playlist_id", info_struct.playlist_id, "relic_tier", relic_tier ?? 0, "player_xuid", var_a15f9ff2ad315eba ?? 0]);
}