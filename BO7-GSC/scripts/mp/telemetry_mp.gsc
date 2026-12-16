/***************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\telemetry_mp.gsc
***************************************/

#using script_16ea1b94f0f381b3;
#using script_194f8050b4a6d3a1;
#using script_1ade2fa7cae9593d;
#using script_2ca476d6cde2b048;
#using script_30e61fa8c96e13b3;
#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_596b87215f1ff115;
#using script_629fd7d4479d556d;
#using script_649f7f2fcf79b9a9;
#using script_734dce84c468439b;
#using script_7b1e082b2533e255;
#using script_7cab86232cdd30ba;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\game_utility;
#using scripts\common\progression_utility;
#using scripts\common\script;
#using scripts\common\telemetry;
#using scripts\common\telemetry_utils;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\weapon;
#using scripts\mp\class;
#using scripts\mp\equipment;
#using scripts\mp\gamelogic;
#using scripts\mp\gamescore;
#using scripts\mp\operator;
#using scripts\mp\persistence;
#using scripts\mp\playerstats_interface;
#using scripts\mp\rank;
#using scripts\mp\supers;
#using scripts\mp\weaponrank;
#using scripts\mp\weapons;

#namespace telemetry_mp;

function init() {
  telemetry_utils::function_5995f9c2ef729dbd("callback_match_start", &ON_MATCH_START);
  telemetry_utils::function_5995f9c2ef729dbd("callback_match_end", &function_3e3ec98784419a9f);
  telemetry_utils::function_5995f9c2ef729dbd("callback_round_start", &on_round_start);
  telemetry_utils::function_5995f9c2ef729dbd("callback_round_end", &on_round_end);
  telemetry_utils::function_5995f9c2ef729dbd("callback_server_exit_level", &function_f8ac77476d140859);
  telemetry_utils::function_5995f9c2ef729dbd("callback_server_post_exit_level", &function_1225d74b02c47ba);
  telemetry_utils::function_5995f9c2ef729dbd("callback_on_player_first_connect", &on_player_connect);
  telemetry_utils::function_5995f9c2ef729dbd("callback_on_player_spawned", &on_player_spawned);
  telemetry_utils::function_5995f9c2ef729dbd("callback_player_death", &on_player_death);
  telemetry_utils::function_5995f9c2ef729dbd("callback_on_player_disconnect", &on_player_disconnect);
  telemetry_utils::function_5995f9c2ef729dbd("callback_player_new_loadout_used", &function_73fbc313c1652179);
  telemetry_utils::function_5995f9c2ef729dbd("callback_update_weapon_stats", &update_weapon_stats);
  telemetry_utils::function_5995f9c2ef729dbd("callback_player_score_event", &function_d9afb0406ae935cb);
  telemetry_utils::function_5995f9c2ef729dbd("callback_on_game_event", &on_game_event);
  telemetry_utils::function_5995f9c2ef729dbd("callback_on_player_armor_auto_apply", &on_player_armor_auto_apply);
  telemetry_utils::function_5995f9c2ef729dbd("callback_on_reload_cancel", &on_reload_cancel);
  telemetry_utils::function_5995f9c2ef729dbd("callback_operator_vo", &function_5b217bffe8d1fa92);
  telemetry_utils::function_5995f9c2ef729dbd("callback_dmz_on_exfil", &dmz_on_exfil);
  telemetry_utils::function_5995f9c2ef729dbd("callback_dmz_on_reinforce", &dmz_on_reinforce);
  telemetry_utils::function_5995f9c2ef729dbd("callback_dmz_on_lpcon_alert", &function_36adeffaa952e72);
  telemetry_utils::function_5995f9c2ef729dbd("callback_dmz_on_container", &dmz_on_container);
  telemetry_utils::function_5995f9c2ef729dbd("callback_dmz_contract", &dmz_contract);
  telemetry_utils::function_5995f9c2ef729dbd(#"hash_969ba76cf0434de0", &function_c5eca3da8c74bf06);
  telemetry_utils::function_5995f9c2ef729dbd(#"hash_751cd4a063920b00", &function_1f4211e0341b8ce);
  telemetry_utils::function_5995f9c2ef729dbd("currency_pickup", &function_1f4211e0341b8ce);
  telemetry_utils::function_5995f9c2ef729dbd("loot_drop_on_death", &function_49f54e00529f2bf6);
  telemetry_utils::function_5995f9c2ef729dbd("callback_the_hunt_eom", &function_c1db69208074fca9);
  telemetry_utils::function_5995f9c2ef729dbd("callback_countdown_eom", &function_ff3a9866a9f1757d);
  telemetry_utils::function_5995f9c2ef729dbd("callback_example", &function_ccaa57587d66e80a);
  level callback::add(#"on_ai_killed", &on_ai_killed);

  if(!isDefined(level.mp_ai_killed_telemetry_throttle)) {
    level.mp_ai_killed_telemetry_throttle = throttle::throttle_initialize("mp_ai_killed_telemetry_throttle", 1, level.framedurationseconds);
  }

  setdvarifuninitialized(@ "hash_817f686503ccdecf", 15);
  telemetry_utils::function_5995f9c2ef729dbd("callback_bots_set_proportion", &function_ef10df305126b130);
}

function ON_MATCH_START() {
  level callback::add(#"player_death", &function_86e895b998e94aac);
  level callback::add(#"hash_5da51e054f563a20", &function_17f67c882fe2f6c);
  level callback::add(#"player_vehicle_enter", &on_vehicle_enter);
  level callback::add(#"hash_42a07c459e05796d", &function_5bd3b4eeec2f3204);
  level callback::add("currency_pickup", &function_9e55d6e64116767f);
  utc_start_time_s = getmatchdata("commonMatchData", "utc_start_time_s") ?? 0;

  if(utc_start_time_s == 0) {
    utc_start_time_s = getsystemtime();
    setmatchdata("commonMatchData", "utc_start_time_s", utc_start_time_s);
    assert(utc_start_time_s > 0, "<dev string:x24>");
  } else {
    assert(utc_start_time_s > 0, "<dev string:x24>");
  }

  if(isDefined(game["telemetry"])) {
    game["telemetry"].utc_start_time_s = utc_start_time_s;
  }

  setmatchdata("commonMatchData", "player_count_start", level.players.size);
  game_type = game_utility::getgametype();
  game_type_variant = game_utility::function_e9de4eeab29754c3();
  game_mode_key = function_22c2831dc71d262();
  playlist_id = 0;
  playlist_name = "";

  if(game_utility_mp::matchmakinggame()) {
    playlist_id = getplaylistid();
    playlist_name = getplaylistname();
  }

  is_ranked = level.leagueplaymatch || level.var_309e3d9dac389de6;
  max_players_allowed = getdvarint(@ "party_maxplayers", -1);
  frame_duration = getframeduration();
  sub_game_type = level.var_7ca18ab899076acf ?? "";

  if(function_97de808fe549b3b7()) {
    function_ad05aed95a44741e(1996680956793016933, [17: game_mode_key, 16: sub_game_type, 15: is_ranked, 14: frame_duration, 13: max_players_allowed, 12: !level.onlinegame, 11: playlist_name, 10: playlist_id, 9: getdediserverguid(), 8: getDvar(@ "experiment_name"), 7: getdvarint(@ "dlog_is_playtest") && getdvarint(@ "hash_51f11c2e135abc7"), 6: game_type_variant, 5: game_type, 4: level.script, 3: utc_start_time_s]);
  } else {
    dlog_recordevent("dlog_event_mp_server_match_start", ["utc_start_time_s", utc_start_time_s, "map", level.script, "game_type", game_type, "game_type_variant", game_type_variant, "is_playtest", getdvarint(@ "dlog_is_playtest") && getdvarint(@ "hash_51f11c2e135abc7"), "experiment_name", getDvar(@ "experiment_name"), "dedi_server_guid", getdediserverguid(), "playlist_id", playlist_id, "playlist_name", playlist_name, "is_offline", !level.onlinegame, "max_players_allowed", max_players_allowed, "frame_duration", frame_duration, "is_ranked", is_ranked, "sub_game_type", sub_game_type, "game_mode_key", game_mode_key]);
  }

  var_ef414121cc2240a4 = "{\"game_type\":\"" + game_type + "\",\"map\":\"" + level.script + "\"}";
  recordeventforsreparser("server_match_start", var_ef414121cc2240a4);

  if(isbrgamemode()) {
    utility::trycall(level.matchdata_br_onmatchstart);
  }

  onmatchbegin();
}

function function_3e3ec98784419a9f(data) {
  utc_start_time_s = 0;
  total_player_connections = 0;
  life_count = 0;
  game_event_count = 0;
  end_reason = 0;
  total_bot_count = 0;
  unique_player_count_wo_bots = 0;

  if(isDefined(game["telemetry"].utc_start_time_s)) {
    utc_start_time_s = game["telemetry"].utc_start_time_s;
  }

  if(isDefined(game["telemetry"].total_player_connections)) {
    total_player_connections = game["telemetry"].total_player_connections;
  }

  if(isDefined(game["telemetry"].life_count)) {
    life_count = game["telemetry"].life_count;
  }

  if(isDefined(game["telemetry"].game_event_count)) {
    game_event_count = game["telemetry"].game_event_count;
  }

  if(isDefined(data.endreason)) {
    end_reason = data.endreason;
  }

  if(isDefined(game["telemetry"].total_bot_count)) {
    total_bot_count = game["telemetry"].total_bot_count;
  }

  if(isDefined(game["telemetry"].var_dc7626f2d8e50082)) {
    unique_player_count_wo_bots = game["telemetry"].var_dc7626f2d8e50082.size;
  }

  game_type = game_utility::getgametype();
  game_type_variant = game_utility::function_e9de4eeab29754c3();
  playlist_id = 0;
  playlist_name = "";

  if(game_utility_mp::matchmakinggame()) {
    playlist_id = getplaylistid();
    playlist_name = getplaylistname();
  }

  allies_score = 0;
  axis_score = 0;
  team_three_score = 0;

  if(level.teambased) {
    allies_score = getteamscore("allies");
    axis_score = getteamscore("axis");

    if(team_utility::isgameplayteam("team_three")) {
      team_three_score = getteamscore("team_three");
    }
  }

  max_players_allowed = getdvarint(@ "party_maxplayers", -1);
  is_ranked = 0;

  if(level.leagueplaymatch || level.var_309e3d9dac389de6) {
    is_ranked = 1;
  }

  var_9b5613cdc9fcde58 = function_53609df45841c88c();

  if(function_97de808fe549b3b7()) {
    function_ad05aed95a44741e(-1086202344808314726, [23: unique_player_count_wo_bots, 22: total_bot_count, 21: end_reason, 20: var_9b5613cdc9fcde58, 19: is_ranked, 18: max_players_allowed, 17: function_2cc62c2072d5a7a2(), 16: game_event_count, 15: team_three_score, 14: axis_score, 13: allies_score, 12: !level.onlinegame, 11: level.script, 10: game_type_variant, 9: game_type, 8: playlist_name, 7: playlist_id, 6: life_count, 5: total_player_connections, 4: getsystemtime(), 3: utc_start_time_s]);
  } else {
    dlog_recordevent("dlog_event_mp_server_match_end", ["utc_start_time_s", utc_start_time_s, "utc_end_time_s", getsystemtime(), "total_player_connections", total_player_connections, "life_count", life_count, "playlist_id", playlist_id, "playlist_name", playlist_name, "game_type", game_type, "game_type_variant", game_type_variant, "map", level.script, "is_offline", !level.onlinegame, "allies_score", allies_score, "axis_score", axis_score, "team_three_score", team_three_score, "game_event_count", game_event_count, "weapon_map_watermark", function_2cc62c2072d5a7a2(), "max_players_allowed", max_players_allowed, "is_ranked", is_ranked, "is_archive_replay_recorded", var_9b5613cdc9fcde58, "end_reason", end_reason, "total_bot_count", total_bot_count, "unique_player_count_wo_bots", unique_player_count_wo_bots]);
  }

  dlog_recordevent("dlog_event_mp_server_match_end_archive", ["utc_start_time_s", utc_start_time_s, "utc_end_time_s", getsystemtime(), "total_player_connections", total_player_connections, "life_count", life_count, "playlist_id", playlist_id, "playlist_name", playlist_name, "game_type", game_type, "game_type_variant", game_type_variant, "map", level.script, "is_offline", !level.onlinegame, "allies_score", allies_score, "axis_score", axis_score, "team_three_score", team_three_score, "game_event_count", game_event_count, "weapon_map_watermark", function_2cc62c2072d5a7a2(), "max_players_allowed", max_players_allowed, "is_ranked", is_ranked, "is_archive_replay_recorded", var_9b5613cdc9fcde58, "end_reason", end_reason]);

  if(!isDefined(level.var_5fad8e5a9c0f5118)) {
    level.var_5fad8e5a9c0f5118 = 0;
  }

  if(!isDefined(level.var_8b935d1f6cdc1b6)) {
    level.var_8b935d1f6cdc1b6 = 0;
  }

  dlog_recordevent("dlog_event_mp_server_meat_shield", ["meat_shield_count", level.var_5fad8e5a9c0f5118, "interrupted_meat_shield_count", level.var_8b935d1f6cdc1b6]);
}

function on_round_start(data) {
  if(isDefined(game["telemetry"])) {
    game["telemetry"].round_start_time_ms = telemetry_utils::function_7f67db3f792cdc72(gettime());
  }
}

function on_round_end(data) {
  round_start_time_ms = 0;

  if(isDefined(game["telemetry"].round_start_time_ms)) {
    round_start_time_ms = game["telemetry"].round_start_time_ms;
  }

  allies_score = 0;
  axis_score = 0;

  if(level.teambased) {
    allies_score = getteamscore("allies");
    axis_score = getteamscore("axis");
  }

  round_end_time_ms = telemetry_utils::function_7f67db3f792cdc72(gettime());
  dlog_recordevent("dlog_event_mp_server_round_end", ["round_start_time_ms", round_start_time_ms, "round_end_time_ms", round_end_time_ms, "allies_score", allies_score, "axis_score", axis_score]);
  function_5c45d02d1a36cf5c(round_start_time_ms, round_end_time_ms);
}

function function_ce16447ef1f1b7ff(player) {
  return isbot(player) || istestclient(player) || isai(player) ? 0 : player usinggamepad();
}

function function_5f57eef0097a3091() {
  self endon(#"disconnect");
  match_end_selection_map = ["Main Menu", "Play Again", "Play Again with Squad", ""];

  while(true) {
    self waittill(#"luinotifyserver", channel, val);

    if(channel == "ui_match_end_selection") {
      self.pers["telemetry"].match_end_selection = match_end_selection_map[val];
      return;
    }
  }
}

function on_player_connect(player) {
  if(!telemetry_utils::is_valid_client(player)) {
    return;
  }

  if(isDefined(player.pers["telemetry"].connected)) {
    return;
  }

  if(!isDefined(player.pers["telemetry"])) {
    player.pers["telemetry"] = spawnStruct();
  }

  if(isDefined(game["telemetry"].total_player_connections)) {
    player.pers["telemetry"].connect_index = game["telemetry"].total_player_connections;
    game["telemetry"].total_player_connections++;
  } else {
    println("<dev string:x9e>");
    return;
  }

  if(isDefined(game["telemetry"].total_bot_count) && isbot(player)) {
    game["telemetry"].total_bot_count++;
  }

  if(isDefined(game["telemetry"].var_dc7626f2d8e50082) && !isbot(player)) {
    game["telemetry"].var_dc7626f2d8e50082 = arraycombineunique(game["telemetry"].var_dc7626f2d8e50082, [player.guid]);
  }

  var_9b9f7cc860f634f = getsystemtime() ?? 0;
  player.pers["telemetry"].utc_connect_time_s = var_9b9f7cc860f634f;
  player.pers["telemetry"].connected = 1;
  player.pers["telemetry"].shots = 0;
  player.pers["telemetry"].hits = 0;

  if(player game_utility_mp::rankingenabled()) {
    player.pers["telemetry"].xp_at_start = player player_progression_achievements::function_ad429e448c443545();
    player.pers["telemetry"].rank_at_start = player player_progression_achievements::function_1f72ecc33fd16c37();
    player.pers["telemetry"].prestige_at_start = player player_progression_achievements::function_89de54a4f43714a4();
    player.pers["telemetry"].progression_verified = 0;
    player.pers["telemetry"].score_at_start = player getplayerdata(level.var_6f9b00680ed002d8, "playerStats", "matchStats", "score");
  } else {
    player.pers["telemetry"].xp_at_start = 0;
    player.pers["telemetry"].rank_at_start = 0;
    player.pers["telemetry"].prestige_at_start = 0;
    player.pers["telemetry"].progression_verified = 0;
    player.pers["telemetry"].score_at_start = 0;
  }

  is_party_host = level.onlinegame ? player isfireteamleader() : 0;
  operator_allies = "";
  operator_axis = "";
  operator_allies_skin = -1;
  operator_axis_skin = -1;
  operator_allies_execution_ref = "none";
  operator_axis_execution_ref = "none";
  game_type = game_utility::getgametype();
  game_type_variant = game_utility::function_e9de4eeab29754c3();
  playlist_id = 0;
  playlist_name = "";
  is_veto_voting_type = 0;

  if(game_utility_mp::matchmakinggame()) {
    playlist_id = getplaylistid();
    playlist_name = getplaylistname();
    is_veto_voting_type = function_c2613a20dae966e3();
  }

  connect_index = player.pers["telemetry"].connect_index ?? 0;
  lobby_id = getlobbyid() ?? "";
  current_team = player.team ?? player.sessionteam ?? "unset";
  is_ranked = level.leagueplaymatch || level.var_309e3d9dac389de6;
  is_controller = function_ce16447ef1f1b7ff(player);
  client_ip_address_array = player getplayerip();
  client_ip_address = client_ip_address_array[0] + "." + client_ip_address_array[1] + "." + client_ip_address_array[2] + "." + client_ip_address_array[3];
  prestige_level = player player_progression_achievements::getprestige();
  is_using_vcon = player function_837cf56ce8e59b00();

  if(function_97de808fe549b3b7()) {
    player function_ad05aed95a44741e(607679409895575221, [34: is_using_vcon, 33: is_veto_voting_type, 32: client_ip_address, 31: is_controller, 30: player function_694baff5e636c8d3(), 29: player function_270290a172b9c73c() ?? [""], 28: player function_90690ef42343d0cc(), 27: player function_87c3530d6dcd1ec7(), 26: prestige_level, 25: getdvarint(@ "current_season", -1), 24: is_ranked, 23: lobby_id, 22: connect_index, 21: game_type_variant, 20: game_type, 19: playlist_name, 18: playlist_id, level.script, 16: operator_axis_execution_ref, 15: operator_allies_execution_ref, 14: operator_axis_skin, 13: operator_allies_skin, 12: operator_axis, 11: operator_allies, 10: player function_a36eded60cdc3922() != 1, 9: is_party_host, 8: player getpartyid(), 7: player getskill(), 6: player getjointype(), 5: current_team, 4: var_9b9f7cc860f634f]);
  } else {
    player dlog_recordplayerevent("dlog_event_mp_player_match_start", ["utc_connect_time_s", var_9b9f7cc860f634f, "team", current_team, "join_type", player getjointype(), "skill", player getskill(), "party_id", player getpartyid(), "is_party_host", is_party_host, "was_keyboardmouse", player function_a36eded60cdc3922() != 1, "operator_allies", operator_allies, "operator_axis", operator_axis, "operator_allies_skin", operator_allies_skin, "operator_axis_skin", operator_axis_skin, "operator_allies_execution_ref", operator_allies_execution_ref, "operator_axis_execution_ref", operator_axis_execution_ref, "map", level.script, "playlist_id", playlist_id, "playlist_name", playlist_name, "game_type", game_type, "game_type_variant", game_type_variant, "connect_index", connect_index, "lobby_id", lobby_id, "is_ranked", is_ranked, "current_season", getdvarint(@ "current_season", -1), "prestige_level", prestige_level, "map_voting_options", player function_87c3530d6dcd1ec7(), "map_voted_for", player function_90690ef42343d0cc(), "mode_voting_options", player function_270290a172b9c73c() ?? "", "mode_voted_for", player function_694baff5e636c8d3(), "is_controller", is_controller, "client_ip_address", client_ip_address, "is_veto_voting_type", is_veto_voting_type, "is_using_vcon", is_using_vcon]);
  }

  recordeventforsreparser("player_match_start", "");

  if(level.gamemodebundle.var_2fc669d4ccb1f63e) {
    if(!isDefined(player.pers["telemetry"].eliminations)) {
      player.pers["telemetry"].eliminations = 0;
    }
  }

  if(!isDefined(player.pers["telemetry"].var_66d40dcc3e2ce088)) {
    player.pers["telemetry"].var_66d40dcc3e2ce088 = 0;
  }

  if(!isDefined(player.pers["telemetry"].one_shot_kills)) {
    player.pers["telemetry"].one_shot_kills = 0;
  }

  if(!isDefined(player.pers["telemetry"].player_score_event_count)) {
    player.pers["telemetry"].player_score_event_count = 0;
  }

  if(!isDefined(player.pers["telemetry"].player_weapon_stats_count)) {
    player.pers["telemetry"].player_weapon_stats_count = 0;
  }

  if(!isDefined(player.pers["telemetry"].player_field_upgrade_stats_count)) {
    player.pers["telemetry"].player_field_upgrade_stats_count = 0;
  }

  if(!isDefined(player.pers["telemetry"].player_equipment_stats_count)) {
    player.pers["telemetry"].player_equipment_stats_count = 0;
  }

  if(!isDefined(player.pers["telemetry"].kill_streak_expired_count)) {
    player.pers["telemetry"].kill_streak_expired_count = 0;
  }

  if(!isDefined(player.pers["telemetry"].player_loadout_count)) {
    player.pers["telemetry"].player_loadout_count = 0;
  }

  if(!isDefined(player.pers["telemetry"].ai_agent_kills)) {
    player.pers["telemetry"].ai_agent_kills = 0;
  }

  if(!isDefined(player.pers["telemetry"].armor_collected)) {
    player.pers["telemetry"].armor_collected = 0;
  }

  if(!isDefined(player.pers["telemetry"].armor_equipped)) {
    player.pers["telemetry"].armor_equipped = 0;
  }

  if(!isDefined(player.pers["telemetry"].armor_destroyed)) {
    player.pers["telemetry"].armor_destroyed = 0;
  }

  if(!isDefined(player.pers["telemetry"].vehicle_autofwd_count)) {
    player.pers["telemetry"].vehicle_autofwd_count = 0;
  }

  if(!isDefined(player.pers["telemetry"].ground_vehicle_used_count)) {
    player.pers["telemetry"].ground_vehicle_used_count = 0;
  }

  if(!isDefined(player.pers["telemetry"].air_vehicle_used_count)) {
    player.pers["telemetry"].air_vehicle_used_count = 0;
  }

  if(!isDefined(player.pers["telemetry"].reached_match_end)) {
    player.pers["telemetry"].reached_match_end = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_6ac2c6490dd67adc)) {
    player.pers["telemetry"].var_6ac2c6490dd67adc = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_5e3c149e52083bdb)) {
    player.pers["telemetry"].var_5e3c149e52083bdb = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_31fbb715354cacb4)) {
    player.pers["telemetry"].var_31fbb715354cacb4 = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_59ca292fcf406148)) {
    player.pers["telemetry"].var_59ca292fcf406148 = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_f70f35c0f51f8f0c)) {
    player.pers["telemetry"].var_f70f35c0f51f8f0c = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_d0d338af214b4950)) {
    player.pers["telemetry"].var_d0d338af214b4950 = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_90ab4e486d171e04)) {
    player.pers["telemetry"].var_90ab4e486d171e04 = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_522a9bfd5c6f728)) {
    player.pers["telemetry"].var_522a9bfd5c6f728 = 0;
  }

  if(!isDefined(player.pers["telemetry"].player_kills)) {
    player.pers["telemetry"].player_kills = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_ed81f3cc699604d5)) {
    player.pers["telemetry"].var_ed81f3cc699604d5 = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_48dab5b723588759)) {
    player.pers["telemetry"].var_48dab5b723588759 = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_d9d66498ee21b40)) {
    player.pers["telemetry"].var_d9d66498ee21b40 = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_6f940234a2479a77)) {
    player.pers["telemetry"].var_6f940234a2479a77 = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_c3b1029e084f610b)) {
    player.pers["telemetry"].var_c3b1029e084f610b = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_98a5205ed62c93d)) {
    player.pers["telemetry"].var_98a5205ed62c93d = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_e3103b223b34ee91)) {
    player.pers["telemetry"].var_e3103b223b34ee91 = 0;
  }

  if(!isDefined(player.pers["telemetry"].player_hits)) {
    player.pers["telemetry"].player_hits = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_b75e3910565d260e)) {
    player.pers["telemetry"].var_b75e3910565d260e = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_f5b2dda8ac395362)) {
    player.pers["telemetry"].var_f5b2dda8ac395362 = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_596bc72160ba30dd)) {
    player.pers["telemetry"].var_596bc72160ba30dd = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_ed8397fa350b0793)) {
    player.pers["telemetry"].var_ed8397fa350b0793 = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_36ab2b1350da7ffb)) {
    player.pers["telemetry"].var_36ab2b1350da7ffb = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_af5fee48115acc2c)) {
    player.pers["telemetry"].var_af5fee48115acc2c = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_10c1b854abd32824)) {
    player.pers["telemetry"].var_10c1b854abd32824 = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_1b735d40cbf8c158)) {
    player.pers["telemetry"].var_1b735d40cbf8c158 = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_aaefe63e2908cf61)) {
    player.pers["telemetry"].var_aaefe63e2908cf61 = 0;
  }

  player.pers["telemetry"].var_61c7f7fc343e033b = [];

  if(!isDefined(player.pers["telemetry"].var_61c7f7fc343e033b["ar"])) {
    player.pers["telemetry"].var_61c7f7fc343e033b["ar"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_61c7f7fc343e033b["br"])) {
    player.pers["telemetry"].var_61c7f7fc343e033b["br"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_61c7f7fc343e033b["dmr"])) {
    player.pers["telemetry"].var_61c7f7fc343e033b["dmr"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_61c7f7fc343e033b["sniper"])) {
    player.pers["telemetry"].var_61c7f7fc343e033b["sniper"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_61c7f7fc343e033b["launcher"])) {
    player.pers["telemetry"].var_61c7f7fc343e033b["launcher"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_61c7f7fc343e033b["lmg"])) {
    player.pers["telemetry"].var_61c7f7fc343e033b["lmg"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_61c7f7fc343e033b["melee"])) {
    player.pers["telemetry"].var_61c7f7fc343e033b["melee"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_61c7f7fc343e033b["pistol"])) {
    player.pers["telemetry"].var_61c7f7fc343e033b["pistol"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_61c7f7fc343e033b["shotgun"])) {
    player.pers["telemetry"].var_61c7f7fc343e033b["shotgun"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_61c7f7fc343e033b["smg"])) {
    player.pers["telemetry"].var_61c7f7fc343e033b["smg"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_61c7f7fc343e033b["other"])) {
    player.pers["telemetry"].var_61c7f7fc343e033b["other"] = 0;
  }

  player.pers["telemetry"].var_aedba93c9726c98f = [];

  if(!isDefined(player.pers["telemetry"].var_aedba93c9726c98f["ar"])) {
    player.pers["telemetry"].var_aedba93c9726c98f["ar"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_aedba93c9726c98f["br"])) {
    player.pers["telemetry"].var_aedba93c9726c98f["br"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_aedba93c9726c98f["dmr"])) {
    player.pers["telemetry"].var_aedba93c9726c98f["dmr"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_aedba93c9726c98f["sniper"])) {
    player.pers["telemetry"].var_aedba93c9726c98f["sniper"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_aedba93c9726c98f["launcher"])) {
    player.pers["telemetry"].var_aedba93c9726c98f["launcher"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_aedba93c9726c98f["lmg"])) {
    player.pers["telemetry"].var_aedba93c9726c98f["lmg"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_aedba93c9726c98f["melee"])) {
    player.pers["telemetry"].var_aedba93c9726c98f["melee"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_aedba93c9726c98f["pistol"])) {
    player.pers["telemetry"].var_aedba93c9726c98f["pistol"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_aedba93c9726c98f["shotgun"])) {
    player.pers["telemetry"].var_aedba93c9726c98f["shotgun"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_aedba93c9726c98f["smg"])) {
    player.pers["telemetry"].var_aedba93c9726c98f["smg"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_aedba93c9726c98f["other"])) {
    player.pers["telemetry"].var_aedba93c9726c98f["other"] = 0;
  }

  player.pers["telemetry"].var_defc700e2a933403 = [];

  if(!isDefined(player.pers["telemetry"].var_defc700e2a933403["ar"])) {
    player.pers["telemetry"].var_defc700e2a933403["ar"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_defc700e2a933403["br"])) {
    player.pers["telemetry"].var_defc700e2a933403["br"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_defc700e2a933403["dmr"])) {
    player.pers["telemetry"].var_defc700e2a933403["dmr"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_defc700e2a933403["sniper"])) {
    player.pers["telemetry"].var_defc700e2a933403["sniper"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_defc700e2a933403["launcher"])) {
    player.pers["telemetry"].var_defc700e2a933403["launcher"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_defc700e2a933403["lmg"])) {
    player.pers["telemetry"].var_defc700e2a933403["lmg"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_defc700e2a933403["melee"])) {
    player.pers["telemetry"].var_defc700e2a933403["melee"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_defc700e2a933403["pistol"])) {
    player.pers["telemetry"].var_defc700e2a933403["pistol"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_defc700e2a933403["shotgun"])) {
    player.pers["telemetry"].var_defc700e2a933403["shotgun"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_defc700e2a933403["smg"])) {
    player.pers["telemetry"].var_defc700e2a933403["smg"] = 0;
  }

  if(!isDefined(player.pers["telemetry"].var_defc700e2a933403["other"])) {
    player.pers["telemetry"].var_defc700e2a933403["other"] = 0;
  }

  if(getdvarint(@ "hash_5ce3657bc4920adc", 1) == 1) {
    player.pers["telemetry"].var_60732ceefa307a22 = [];
  }

  if(!isDefined(player.pers["telemetry"].reached_match_end)) {
    player.pers["telemetry"].reached_match_end = 0;
  }

  if(!isDefined(player.pers["telemetry"].is_early_disconnect)) {
    player.pers["telemetry"].is_early_disconnect = 1;
  }
}

function on_player_spawned(player) {
  if(!telemetry_utils::is_valid_client(player)) {
    return;
  }

  if(!isDefined(player.pers["telemetry"])) {
    player.pers["telemetry"] = spawnStruct();
  }

  if(!isDefined(player.pers["telemetry"].life)) {
    player.pers["telemetry"].life = spawnStruct();
  }

  if(isDefined(game["telemetry"].life_count)) {
    player.pers["telemetry"].life.life_index = game["telemetry"].life_count;
    game["telemetry"].life_count++;
  }

  if(isDefined(player.pers["summary"]["xp"])) {
    player.pers["telemetry"].life.var_cf1e1f502926dd46 = player.pers["summary"]["xp"];
  } else {
    player.pers["telemetry"].life.var_cf1e1f502926dd46 = 0;
  }

  if(isDefined(player.score)) {
    player.pers["telemetry"].life.var_18c9be0a7e4ab2ac = player.score;
  } else {
    player.pers["telemetry"].life.var_18c9be0a7e4ab2ac = 0;
  }

  if(player game_utility_mp::rankingenabled() && !player.pers["telemetry"].progression_verified) {
    player.pers["telemetry"].xp_at_start = player player_progression_achievements::function_fbde1ca37c2aeeb6();
    player.pers["telemetry"].rank_at_start = player player_progression_achievements::function_1682192f91884908();
    player.pers["telemetry"].prestige_at_start = player player_progression_achievements::getprestige();
    player.pers["telemetry"].progression_verified = player player_progression_achievements::function_a14a1871d0fbd201();
    player.pers["telemetry"].score_at_start = player getplayerdata(level.var_6f9b00680ed002d8, "playerStats", "matchStats", "score");
    return;
  }

  player.pers["telemetry"].xp_at_start = 0;
  player.pers["telemetry"].rank_at_start = 0;
  player.pers["telemetry"].score_at_start = 0;
  player.pers["telemetry"].prestige_at_start = 0;
  player.pers["telemetry"].progression_verified = 0;
}

function function_f8ac77476d140859() {
  foreach(player in level.players) {
    data = spawnStruct();
    data.player = player;
    telemetry_utils::function_c54601d44e7b8e8a(player);
    player thread function_a14faf358a5c3feb(data);
  }
}

function function_b0f4fb2573fbd1dd() {
  if(level.gametypebundle.var_43f596fe9c6cb4bb == #"throttle") {
    var_621e3c23c92372c6 = 1;

    while(var_621e3c23c92372c6) {
      var_621e3c23c92372c6 = 0;

      if(!throttle::is_empty(level.send_player_match_end_event_throttle) && !throttle::function_eed893c053dbf304(level.send_player_match_end_event_throttle)) {
        var_621e3c23c92372c6 = 1;
      }

      waitframe();
    }
  }
}

function function_a14faf358a5c3feb(data) {
  player = data.player;

  if(!isDefined(player)) {
    return;
  }

  if(!player.disconnecting) {
    if(level.gametypebundle.var_43f596fe9c6cb4bb == #"throttle") {
      if(!isDefined(level.send_player_match_end_event_throttle)) {
        level.send_player_match_end_event_throttle = throttle::throttle_initialize("send_player_match_end_event_throttle", 1);
      }

      throttle::throttle_wait_in_queue(level.send_player_match_end_event_throttle, player);
    }
  }

  function_94f05072b22783c5(data);
}

function private function_94f05072b22783c5(data) {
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

  team_xp_modifier = level.teambased ? int(player rank::getteamrankxpmultiplier(player.team)) : 0;

  if(player game_utility_mp::onlinestatsenabled()) {
    var_48da42e4b6d426b9 = {
      #battlepass_xp: int(player.pers["summary"]["battlepassXP"]) ?? 0, #clan_xp: player.pers["summary"]["clanXP"] ?? 0, #operator_xp: player.pers["summary"]["operatorXP"] ?? 0, #weapon_xp: player.pers["summary"]["weaponXP"] ?? 0, #accolade_xp: player.pers["summary"]["accolade"] ?? 0, #misc_xp: player.pers["summary"]["misc"] ?? 0, #bonus_xp: player.pers["summary"]["bonusXP"] ?? 0, #medal_xp: player.pers["summary"]["medal"] ?? 0, #match_xp: player.pers["summary"]["match"] ?? 0, #challenge_xp: player.pers["summary"]["challenge"] ?? 0, #score_xp: player.pers["summary"]["score"] ?? 0, #total_xp: player.pers["summary"]["xp"] ?? 0
    };
  }

  lifetimedata = {
    #prestige_at_start: player.pers["telemetry"].prestige_at_start ?? 0, #score_at_start: player.pers["telemetry"].score_at_start ?? 0, #xp_at_start: player.pers["telemetry"].xp_at_start ?? 0, #rank_at_start: player.pers["telemetry"].rank_at_start ?? 0
  };

  if(player game_utility_mp::rankingenabled() && player hasplayerdata()) {
    lifetimedata.xp_at_end = player.pers["rankxp"];
    lifetimedata.rank_at_end = player progression_utility::getrankforxp(lifetimedata.xp_at_end);
    lifetimedata.prestige_at_end = player player_progression_achievements::getprestige();
    lifetimedata.score_at_end = player getplayerdata(level.var_6f9b00680ed002d8, "playerStats", "matchStats", "score");
    lifetimedata.lifetime_kills = player getplayerdata(level.var_6f9b00680ed002d8, "playerStats", "combatStats", "kills");
    lifetimedata.lifetime_deaths = player getplayerdata(level.var_6f9b00680ed002d8, "playerStats", "combatStats", "deaths");
    lifetimedata.lifetime_wins = player getplayerdata(level.var_6f9b00680ed002d8, "playerStats", "matchStats", "wins");
    lifetimedata.lifetime_losses = player getplayerdata(level.var_6f9b00680ed002d8, "playerStats", "matchStats", "losses");
    lifetimedata.lifetime_hits = player getplayerdata(level.var_6f9b00680ed002d8, "playerStats", "combatStats", "hits");
    lifetimedata.lifetime_misses = player getplayerdata(level.var_6f9b00680ed002d8, "playerStats", "combatStats", "misses");
    lifetimedata.lifetime_wall_bangs = player getplayerdata(level.var_6f9b00680ed002d8, "playerStats", "combatStats", "wallbangs");
    lifetimedata.lifetime_near_misses = player getplayerdata(level.var_6f9b00680ed002d8, "playerStats", "combatStats", "nearMisses");
    lifetimedata.lifetime_games_played = player getplayerdata(level.var_6f9b00680ed002d8, "playerStats", "matchStats", "gamesPlayed");
    lifetimedata.lifetime_time_played_total = player getplayerdata(level.var_6f9b00680ed002d8, "playerStats", "matchStats", "timePlayedTotal");
  }

  if(isDefined(data.disconnectreason)) {
    if(game_utility_mp::isroundbased()) {
      player_quit_round_number = game["roundsPlayed"];
    }

    if(level.teambased && isDefined(player.team)) {
      if(player.team == "allies") {
        player_quit_team_score = getteamscore("allies");
        player_quit_opposing_team_score = getteamscore("axis");
      } else if(player.team == "axis") {
        player_quit_team_score = getteamscore("axis");
        player_quit_opposing_team_score = getteamscore("allies");
      }
    }
  }

  if(player.pers["movementUpdateCount"] >= 30) {
    percent_time_moving = player.pers["movingTotal"] / player.pers["movementUpdateCount"] / 5 * 100;
    average_speed_during_match = player.pers["distanceTotal"] / player.pers["movementUpdateCount"];
  }

  weapon_accuracy = 0;
  totalshots = player playerstats_interface::getplayerstat("combatStats", "totalShots");
  totalhits = player playerstats_interface::getplayerstat("combatStats", "hits");

  if(isDefined(totalhits) && totalshots > 0) {
    weapon_accuracy = float(totalhits / totalshots * 100);
  }

  if((game_utility::getgametype() == "arm" || game_utility::getgametype() == "conflict") && isDefined(player.gwinputtypesused)) {
    gw_spawn_method_press_rclick = istrue(player.gwinputtypesused["rightmouseup"]);
    gw_spawn_method_press_lclick = istrue(player.gwinputtypesused["leftmouseup"]);
    gw_spawn_method_press_activate = istrue(player.gwinputtypesused["activate"]);
    gw_spawn_method_press_gostand = istrue(player.gwinputtypesused["gostand"]);
  }

  game_type = game_utility::getgametype();
  game_type_variant = game_utility::function_e9de4eeab29754c3();

  if(game_utility_mp::matchmakinggame()) {
    playlist_id = getplaylistid();
    playlist_name = getplaylistname();
  }

  player weapons::function_8a7193fb82f2181b();
  player persistence::updateweaponbufferedstats();
  function_abf3fae8f87a753f(player, #"hash_ffe986ec2b69c991");

  if(isDefined(player) && isDefined(player.team) && (getdvarint(@ "hash_3f7dbd03a63a2aa", 0) == 1 || !isbot(player))) {
    operatorstruct = {
      #operator_execution_ref: player operator::function_4308bc9472e8e835() ?? "none", #operator_skin: player operator::function_cc5d60d5178c5007(), #operator: player operator::getoperatorref()
    };

    if(operatorstruct.operator && !isxhashasset(operatorstruct.operator)) {
      operatorstruct.operator = getxhashasset(operatorstruct.operator);
    }

    if(operatorstruct.operator_skin && !isxhashasset(operatorstruct.operator_skin)) {
      operatorstruct.operator_skin = getxhashasset(operatorstruct.operator_skin);
    }
  }

  lobby_id = getlobbyid() ?? "";
  current_season = getdvarint(@ "current_season", -1);
  current_team = player.team ?? player.sessionteam ?? "unset";
  is_ranked = level.leagueplaymatch || level.var_309e3d9dac389de6;
  is_controller = function_ce16447ef1f1b7ff(player);
  holding_weapon_case = namespace_9d8e359c3b1041e5::didextractwithweaponcasesharedfunc(player);

  if(isDefined(player.team) && teams::function_8f3d2f6628601447(player.team, "best_squad_wipes")) {
    best_squad_wipe_streak = teams::getteamdata(player.team, "best_squad_wipes");
  }

  reached_match_end = istrue(player.pers["telemetry"].reached_match_end);

  if(reached_match_end) {
    player.pers["telemetry"].is_early_disconnect = 0;
  }

  is_early_disconnect = player.pers["telemetry"].is_early_disconnect ?? 1;
  is_prematch = gamelogic_mp::inprematch();
  player_placement = player.pers["telemetry"].teamplacement;

  if(!isDefined(player_placement)) {
    if(is_early_disconnect) {
      player_placement = -1;
    } else {
      player_placement = gamescore::function_ca38b93f32c7b685(player) ?? -1;
    }
  }

  if(utility::issharedfuncdefined(#"deadliestweapon", #"hash_a4f0254e8a3abe2a")) {
    var_7d284148c7e252c1 = [[utility::getsharedfunc(#"deadliestweapon", #"hash_a4f0254e8a3abe2a")]](player);
  }

  teamsize = getmatchrulesdata("commonOption", "teamSize");
  botdifficulty = "";

  if(isbot(player)) {
    botdifficulty = player botgetdifficulty();
  }

  var_3662cc13cbfcc812 = player.pers["deaths"] ?? 0;
  suicides = player.pers["suicides"] ?? 0;
  var_98a5205ed62c93d = player.pers["telemetry"].var_98a5205ed62c93d ?? 0;
  var_e3103b223b34ee91 = player.pers["telemetry"].var_e3103b223b34ee91 ?? 0;
  var_7598537d562e7aa3 = suicides + var_98a5205ed62c93d + var_e3103b223b34ee91;
  deaths_by_player = max(0, var_3662cc13cbfcc812 - var_7598537d562e7aa3);

  if(function_97de808fe549b3b7()) {
    player function_ad05aed95a44741e(4087066007766107809, [130: botdifficulty, 129: player.pers["wallbangsdamage"], 128: player.pers["telemetry"].blackcell_loyalty ?? 0, 127: teamsize, 126: is_prematch, 125: player.loss_forgiven ?? 0, 123: istrue(level.var_d7be75388b125a1c), 122: is_early_disconnect, 121: reached_match_end, 120: best_squad_wipe_streak ?? 0, 119: player.pers["wallbangs"], 118: holding_weapon_case, 117: istrue(player.extracted), 116: is_controller, 115: player.pers["telemetry"].air_vehicle_used_count ?? 0, 114: player.pers["telemetry"].ground_vehicle_used_count ?? 0, 113: player.pers["telemetry"].vehicle_autofwd_count ?? 0, 112: player.pers["telemetry"].var_bd01ba2a79bcab95 ?? 0, 111: player.pers["telemetry"].armor_destroyed ?? 0, 110: player.pers["telemetry"].armor_equipped ?? 0, 109: player.pers["telemetry"].armor_collected ?? 0, 108: is_ranked, 107: current_season, 106: lobby_id, 105: var_7d284148c7e252c1.accuracy ?? 0, 104: var_7d284148c7e252c1.deaths ?? 0, 103: var_7d284148c7e252c1.eliminations ?? 0, 102: var_7d284148c7e252c1.name ?? "", 101: operatorstruct.operator_execution_ref ?? "none", 100: operatorstruct.operator_skin ?? "", 99: operatorstruct.operator ?? "", 98: player.pers["telemetry"].player_loadout_count ?? 0, 97: player.pers["telemetry"].kill_streak_expired_count ?? 0, 96: player.pers["telemetry"].player_equipment_stats_count ?? 0, 95: player.pers["telemetry"].player_field_upgrade_stats_count ?? 0, 94: player.pers["telemetry"].player_weapon_stats_count ?? 0, 93: player.pers["telemetry"].player_score_event_count ?? 0, 92: player.pers["telemetry"].hits ?? 0, 91: player.pers["telemetry"].shots ?? 0, 90: var_48da42e4b6d426b9.battlepass_xp ?? 0, 89: var_48da42e4b6d426b9.clan_xp ?? 0, 88: var_48da42e4b6d426b9.operator_xp ?? 0, 87: var_48da42e4b6d426b9.weapon_xp ?? 0, 86: var_48da42e4b6d426b9.accolade_xp ?? 0, 85: var_48da42e4b6d426b9.misc_xp ?? 0, 84: var_48da42e4b6d426b9.bonus_xp ?? 0, 83: var_48da42e4b6d426b9.medal_xp ?? 0, 82: var_48da42e4b6d426b9.match_xp ?? 0, 81: var_48da42e4b6d426b9.challenge_xp ?? 0, 80: var_48da42e4b6d426b9.score_xp ?? 0, 79: var_48da42e4b6d426b9.total_xp ?? 0, 78: lifetimedata.lifetime_time_played_total ?? 0, 77: lifetimedata.lifetime_games_played ?? 0, 76: lifetimedata.lifetime_near_misses ?? 0, 75: lifetimedata.lifetime_wall_bangs ?? 0, 74: lifetimedata.lifetime_misses ?? 0, 73: lifetimedata.lifetime_hits ?? 0, 72: lifetimedata.lifetime_losses ?? 0, 71: lifetimedata.lifetime_wins ?? 0, 70: lifetimedata.lifetime_deaths ?? 0, 69: lifetimedata.lifetime_kills ?? 0, 68: lifetimedata.prestige_at_end ?? 0, 67: lifetimedata.prestige_at_start ?? 0, 66: lifetimedata.score_at_end ?? 0, 65: lifetimedata.score_at_start ?? 0, 124: player.pers["telemetry"].progression_verified ?? 0, 64: lifetimedata.xp_at_end ?? 0, 63: lifetimedata.xp_at_start ?? 0, 62: lifetimedata.rank_at_end ?? 0, 61: lifetimedata.rank_at_start ?? 0, 60: player.pers["match_outcome"] ?? "loss", 59: player.pers["telemetry"].connect_index ?? 0, 58: level.script, 57: playlist_name ?? "", 56: playlist_id ?? 0, 55: gw_spawn_method_press_rclick ?? 0, 54: gw_spawn_method_press_lclick ?? 0, 53: gw_spawn_method_press_gostand ?? 0, 52: gw_spawn_method_press_activate ?? 0, 51: game_type_variant, 50: game_type, 49: suicides, 48: weapon_accuracy, 47: float(player.pers["totalDistTraveled"] ?? 0), 46: player.pers["damageTaken"] ?? 0, 45: player.pers["damage"] ?? 0, 44: percent_time_moving ?? 0, 43: average_speed_during_match ?? 0, 42: player_quit_opposing_team_score ?? 0, 41: player_quit_team_score ?? 0, 40: player_quit_round_number ?? -1, 39: data.disconnectreason ?? #"", 38: int(player weaponrank::getweaponrankxpmultiplier()), 37: team_xp_modifier, 36: int(player rank::getrankxpmultiplier()), 35: player.pers["enemiesCrushedByCarePackages"] ?? 0, 34: player.pers["stolenCarePackages"] ?? 0, 33: player.pers["executions"] ?? 0, 32: player.pers["headshots"] ?? 0, 31: var_e3103b223b34ee91, 30: var_98a5205ed62c93d, 29: deaths_by_player, 28: var_3662cc13cbfcc812, 27: player.pers["telemetry"].player_kills ?? 0, 26: player.pers["telemetry"].ai_bot_kills ?? 0, 25: player.pers["telemetry"].ai_agent_kills ?? 0, 24: player.pers["telemetry"].eliminations ?? 0, 23: player.pers["telemetry"].one_shot_kills ?? 0, 22: player.pers["kills"], 21: player.pers["longestStreak"], 20: player.pers["assists"], 19: player_placement, 18: player.var_e572d1214d36a52a ?? "", 17: player.var_e572cc214d369a2b ?? "", 16: player.var_e572cb214d3697f8 ?? "", 15: player.var_e572ce214d369e91 ?? "", 14: player.var_e572cd214d369c5e ?? "", 13: player.pers["extrascore4"] ?? 0, 12: player.pers["extrascore3"] ?? 0, 11: player.pers["extrascore2"] ?? 0, 10: player.pers["extrascore1"] ?? 0, 9: player.pers["extrascore0"] ?? 0, 8: player.pers["objectivescore"] ?? 0, 7: player.pers["score"], 6: current_team, 5: getsystemtime(), 4: player.pers["telemetry"].utc_connect_time_s ?? 0]);
  } else {
    player dlog_recordplayerevent("dlog_event_mp_player_match_end", ["utc_connect_time_s", player.pers["telemetry"].utc_connect_time_s ?? 0, "utc_disconnect_time_s", getsystemtime(), "team", current_team, "score", player.pers["score"], "objective_score", player.pers["objectivescore"] ?? 0, "extra_score_0", player.pers["extrascore0"] ?? 0, "extra_score_1", player.pers["extrascore1"] ?? 0, "extra_score_2", player.pers["extrascore2"] ?? 0, "extra_score_3", player.pers["extrascore3"] ?? 0, "extra_score_4", player.pers["extrascore4"] ?? 0, "extra_score_info_0", player.var_e572cd214d369c5e ?? "", "extra_score_info_1", player.var_e572ce214d369e91 ?? "", "extra_score_info_2", player.var_e572cb214d3697f8 ?? "", "extra_score_info_3", player.var_e572cc214d369a2b ?? "", "extra_score_info_4", player.var_e572d1214d36a52a ?? "", "placement", player_placement, "assists", player.pers["assists"], "longest_streak", player.pers["longestStreak"], "kills", player.pers["kills"], "one_shot_kills", player.pers["telemetry"].one_shot_kills ?? 0, "eliminations", player.pers["telemetry"].eliminations ?? 0, "ai_agent_kills", player.pers["telemetry"].ai_agent_kills ?? 0, "ai_bot_kills", player.pers["telemetry"].ai_bot_kills ?? 0, "player_kills", player.pers["telemetry"].player_kills ?? 0, "deaths", var_3662cc13cbfcc812, "deaths_by_player", deaths_by_player, "deaths_by_ai_bot", var_98a5205ed62c93d, "deaths_by_ai_agent", var_e3103b223b34ee91, "headshots", player.pers["headshots"] ?? 0, "executions", player.pers["executions"] ?? 0, "stolen_care_packages", player.pers["stolenCarePackages"] ?? 0, "enemies_crushed_by_care_packages", player.pers["enemiesCrushedByCarePackages"] ?? 0, "player_xp_modifier", int(player rank::getrankxpmultiplier()), "team_xp_modifier", team_xp_modifier, "weapon_xp_modifier", int(player weaponrank::getweaponrankxpmultiplier()), "disconnect_reason", data.disconnectreason ?? #"", "player_quit_round_number", player_quit_round_number ?? -1, "player_quit_team_score", player_quit_team_score ?? 0, "player_quit_opposing_team_score", player_quit_opposing_team_score ?? 0, "average_speed_during_match", average_speed_during_match ?? 0, "percent_time_moving", percent_time_moving ?? 0, "damage_done", player.pers["damage"] ?? 0, "damage_taken", player.pers["damageTaken"] ?? 0, "distance_traveled", float(player.pers["totalDistTraveled"] ?? 0), "weapon_accuracy", weapon_accuracy, "suicides", suicides, "game_type", game_type, "game_type_variant", game_type_variant, "gw_spawn_method_press_activate", gw_spawn_method_press_activate ?? 0, "gw_spawn_method_press_gostand", gw_spawn_method_press_gostand ?? 0, "gw_spawn_method_press_lclick", gw_spawn_method_press_lclick ?? 0, "gw_spawn_method_press_rclick", gw_spawn_method_press_rclick ?? 0, "playlist_id", playlist_id ?? 0, "playlist_name", playlist_name ?? "", "map", level.script, "connect_index", player.pers["telemetry"].connect_index ?? 0, "match_outcome", player.pers["match_outcome"] ?? "loss", "rank_at_start", lifetimedata.rank_at_start ?? 0, "rank_at_end", lifetimedata.rank_at_end ?? 0, "xp_at_start", lifetimedata.xp_at_start ?? 0, "xp_at_end", lifetimedata.xp_at_end ?? 0, "progression_verified", player.pers["telemetry"].progression_verified ?? 0, "score_at_start", lifetimedata.score_at_start ?? 0, "score_at_end", lifetimedata.score_at_end ?? 0, "prestige_at_start", lifetimedata.prestige_at_start ?? 0, "prestige_at_end", lifetimedata.prestige_at_end ?? 0, "lifetime_kills", lifetimedata.lifetime_kills ?? 0, "lifetime_deaths", lifetimedata.lifetime_deaths ?? 0, "lifetime_wins", lifetimedata.lifetime_wins ?? 0, "lifetime_losses", lifetimedata.lifetime_losses ?? 0, "lifetime_hits", lifetimedata.lifetime_hits ?? 0, "lifetime_misses", lifetimedata.lifetime_misses ?? 0, "lifetime_wall_bangs", lifetimedata.lifetime_wall_bangs ?? 0, "lifetime_near_misses", lifetimedata.lifetime_near_misses ?? 0, "lifetime_games_played", lifetimedata.lifetime_games_played ?? 0, "lifetime_time_played_total", lifetimedata.lifetime_time_played_total ?? 0, "total_xp", var_48da42e4b6d426b9.total_xp ?? 0, "score_xp", var_48da42e4b6d426b9.score_xp ?? 0, "challenge_xp", var_48da42e4b6d426b9.challenge_xp ?? 0, "match_xp", var_48da42e4b6d426b9.match_xp ?? 0, "medal_xp", var_48da42e4b6d426b9.medal_xp ?? 0, "bonus_xp", var_48da42e4b6d426b9.bonus_xp ?? 0, "misc_xp", var_48da42e4b6d426b9.misc_xp ?? 0, "accolade_xp", var_48da42e4b6d426b9.accolade_xp ?? 0, "weapon_xp", var_48da42e4b6d426b9.weapon_xp ?? 0, "operator_xp", var_48da42e4b6d426b9.operator_xp ?? 0, "clan_xp", var_48da42e4b6d426b9.clan_xp ?? 0, "battlepass_xp", var_48da42e4b6d426b9.battlepass_xp ?? 0, "shots", player.pers["telemetry"].shots ?? 0, "hits", player.pers["telemetry"].hits ?? 0, "player_score_event_count", player.pers["telemetry"].player_score_event_count ?? 0, "player_weapon_stats_count", player.pers["telemetry"].player_weapon_stats_count ?? 0, "player_field_upgrade_stats_count", player.pers["telemetry"].player_field_upgrade_stats_count ?? 0, "player_equipment_stats_count", player.pers["telemetry"].player_equipment_stats_count ?? 0, "kill_streak_expired_count", player.pers["telemetry"].kill_streak_expired_count ?? 0, "player_loadout_count", player.pers["telemetry"].player_loadout_count ?? 0, "operator", operatorstruct.operator ?? "", "operator_skin", operatorstruct.operator_skin ?? "", "operator_execution_ref", operatorstruct.operator_execution_ref ?? "none", "deadliest_weapon_name", var_7d284148c7e252c1.name ?? "", "deadliest_weapon_eliminations", var_7d284148c7e252c1.eliminations ?? 0, "deadliest_weapon_deaths", var_7d284148c7e252c1.deaths ?? 0, "deadliest_weapon_accuracy", var_7d284148c7e252c1.accuracy ?? 0, "lobby_id", lobby_id, "current_season", current_season, "is_ranked", is_ranked, "armor_collected", player.pers["telemetry"].armor_collected ?? 0, "armor_equipped", player.pers["telemetry"].armor_equipped ?? 0, "armor_destroyed", player.pers["telemetry"].armor_destroyed ?? 0, "win_challenge_points_earned", player.pers["telemetry"].var_bd01ba2a79bcab95 ?? 0, "vehicle_autofwd_count", player.pers["telemetry"].vehicle_autofwd_count ?? 0, "ground_vehicle_used_count", player.pers["telemetry"].ground_vehicle_used_count ?? 0, "air_vehicle_used_count", player.pers["telemetry"].air_vehicle_used_count ?? 0, "is_controller", is_controller, "secondary_victory", istrue(player.extracted), "holding_weapon_case", holding_weapon_case, "wall_bangs", player.pers["wallbangs"], "best_squad_wipe_streak", best_squad_wipe_streak ?? 0, "reached_match_end", reached_match_end, "is_early_disconnect", is_early_disconnect, "has_bounty_royal_played", istrue(level.var_d7be75388b125a1c), "loss_forgiven", player.loss_forgiven ?? 0, "is_prematch", is_prematch, "team_size", teamsize, "blackcell_loyalty", player.pers["telemetry"].blackcell_loyalty ?? 0, "wall_bangs_damage", player.pers["wallbangsdamage"], "bot_difficulty", botdifficulty]);
  }

  if(utility::issharedfuncdefined(#"telemetry", #"hash_c2ff97bbe61f0a3f")) {
    player[[utility::getsharedfunc(#"telemetry", #"hash_c2ff97bbe61f0a3f")]]();
  }

  disconnect_reason_string = "";

  if(isDefined(data.disconnectreason)) {
    if(isxhash(data.disconnectreason) || isxhashasset(data.disconnectreason) || isxhash32(data.disconnectreason)) {
      disconnect_reason_string = getxhashhexname(data.disconnectreason);
    } else {
      disconnect_reason_string = data.disconnectreason;
    }
  }

  var_ef414121cc2240a4 = "{\"disconnect_reason\":\"" + disconnect_reason_string + "\"}";
  recordeventforsreparser("player_match_end", var_ef414121cc2240a4);
  player.pers["telemetry"].var_fa7df34e464eabdf = 1;
}

function function_1225d74b02c47ba() {
  foreach(player in level.players) {
    function_cda560a73c457824(player);
  }
}

function function_cda560a73c457824(player) {
  if(!isDefined(player.pers["telemetry"].var_33fd5d5e0836fe64)) {
    if(!telemetry_utils::is_valid_client(player)) {
      return;
    }

    if(player.var_5a792f9fdacf9283 && !level.gameended) {
      return;
    }

    if(isDefined(level.var_c9483c125e3413d8) && level.var_c9483c125e3413d8) {
      var_751b996019708441 = "OPTED_OUT";

      if(player function_d0fae6719e9018ee()) {
        var_751b996019708441 = "OPTED_IN";
      }

      is_party_host = 0;

      if(level.onlinegame) {
        is_party_host = player isfireteamleader();
      }

      player dlog_recordplayerevent("dlog_event_mp_player_rematch_opt_in", ["selection", var_751b996019708441, "party_id", player getpartyid(), "is_party_host", is_party_host, "timed_out", 0]);
    }

    player.pers["telemetry"].var_33fd5d5e0836fe64 = 1;
  }
}

function function_730ff856cab87e50(weaponobj, var_bf9e81b9aed1f6b1 = 1) {
  if(!weaponobj) {
    assertmsg("<dev string:x108>");
    return "invalid_unified_weapon_name";
  }

  var_463ec502171eeecc = level.var_408d62ecdaa48b0d[weaponobj.basenamehash];

  if(var_463ec502171eeecc) {
    return var_463ec502171eeecc;
  }

  refname = supers_mp::getsuperrefforsuperweapon(weaponobj.basenamehash) ?? equipment_mp::function_fdc4a655fbde0dec(weaponobj.basenamehash);

  if(!refname) {
    if(var_bf9e81b9aed1f6b1) {
      assertmsg("<dev string:x131>" + weaponobj.basename + "<dev string:x155>");
    }

    return "invalid_unified_weapon_name";
  }

  var_463ec502171eeecc = level.gamemodebundle.var_52709b1931d7bc48 ? refname + "_" + level.gamemodebundle.var_52709b1931d7bc48 : refname;

  if(!isDefined(level.var_408d62ecdaa48b0d)) {
    level.var_408d62ecdaa48b0d = [];
  }

  level.var_408d62ecdaa48b0d[weaponobj.basenamehash] = var_463ec502171eeecc;
  return var_463ec502171eeecc;
}

function function_80a95f340a7c8f67(var_b55ce0dcce6c4627, var_fbf2d5654460e542, weaponobj, instanceid) {
  if(!isDefined(weaponobj)) {
    assertmsg("<dev string:x18e>");
    return;
  }

  if(!(isDefined(var_b55ce0dcce6c4627) && isDefined(var_fbf2d5654460e542))) {
    return;
  }

  if(!isDefined(var_fbf2d5654460e542.var_74868f8ad35ef7db)) {
    var_fbf2d5654460e542.var_74868f8ad35ef7db = [];
  }

  if(!isDefined(var_fbf2d5654460e542.var_74868f8ad35ef7db[weaponobj.basenamehash])) {
    var_fbf2d5654460e542.var_74868f8ad35ef7db[weaponobj.basenamehash] = [];
  }

  var_fbf2d5654460e542.var_74868f8ad35ef7db[weaponobj.basenamehash][var_fbf2d5654460e542.var_74868f8ad35ef7db[weaponobj.basenamehash].size] = {
    #instanceid: instanceid, #var_b55ce0dcce6c4627: var_b55ce0dcce6c4627, #weaponobj: weaponobj
  };
}

function function_c4080f7bf60d4131(var_fbf2d5654460e542, weaponobj, instanceid) {
  if(!isDefined(weaponobj)) {
    assertmsg("<dev string:x18e>");
    return;
  }

  if(!isDefined(var_fbf2d5654460e542.var_74868f8ad35ef7db[weaponobj.basenamehash])) {
    return;
  }

  foreach(key, var_790353670e72b12c in var_fbf2d5654460e542.var_74868f8ad35ef7db[weaponobj.basenamehash]) {
    if(var_790353670e72b12c.instanceid != instanceid) {
      continue;
    }

    var_fbf2d5654460e542.var_74868f8ad35ef7db[weaponobj.basenamehash][key] = undefined;
  }
}

function function_e097bffa2fd8f2a0(player, weaponobj, instanceid, delayseconds = level.framedurationseconds) {
  delayseconds = max(delayseconds, level.framedurationseconds);
  var_d6e9778e6b9b6d1a = level utility::waittill_notify_or_timeout("game_ended", delayseconds);

  if(!(isDefined(player) && isDefined(weaponobj) && isDefined(instanceid))) {
    return;
  }

  function_c4080f7bf60d4131(player, weaponobj, instanceid);
}

function function_c66882927ed29e53(player, weaponobj, instanceid, delayseconds = level.framedurationseconds) {
  delayseconds = max(delayseconds, level.framedurationseconds);
  var_d6e9778e6b9b6d1a = level utility::waittill_notify_or_timeout("game_ended", delayseconds);

  if(!(isDefined(player) && isDefined(weaponobj) && isDefined(instanceid))) {
    return;
  }

  function_edb43d25c7bd56c6(player, weaponobj, instanceid);
}

function function_75399aefea54c661(attacker, victim, var_c71e5ce8918eda01) {
  foreach(var_b09f4280daaf720a in attacker.var_74868f8ad35ef7db) {
    foreach(var_790353670e72b12c in var_b09f4280daaf720a) {
      var_b55ce0dcce6c4627 = var_790353670e72b12c.var_b55ce0dcce6c4627;
      var_6174d9c6337324c4 = var_790353670e72b12c.weaponobj;

      if(!player_utility::playersareenemies(attacker, victim)) {
        continue;
      }

      if(function_629810b8aa596911(var_c71e5ce8918eda01, var_6174d9c6337324c4, attacker, "buff_death")) {
        if(attacker == var_b55ce0dcce6c4627) {
          attacker function_89a5d8fb8ed3a4fe(var_c71e5ce8918eda01, attacker, var_790353670e72b12c.instanceid, var_6174d9c6337324c4);
          attacker thread gamelogic_mp::threadedsetweaponstatbyname(var_6174d9c6337324c4, 1, "buff_kills");
        } else {
          var_b55ce0dcce6c4627 thread gamelogic_mp::threadedsetweaponstatbyname(var_6174d9c6337324c4, 1, "buff_assists");
        }

        victim thread gamelogic_mp::threadedsetweaponstatbyname(var_6174d9c6337324c4, 1, "killed_by_player_buffed_by", undefined, var_b55ce0dcce6c4627);
      }
    }
  }

  victim.var_74868f8ad35ef7db = undefined;
}

function function_594cbdc6a4d8098a(victim, attacker, weaponobj, instanceid) {
  if(!isDefined(weaponobj)) {
    assertmsg("<dev string:x18e>");
    return;
  }

  if(!isDefined(victim.var_d67dc380fc0f8c7c)) {
    victim.var_d67dc380fc0f8c7c = [];
  }

  if(!isDefined(victim.var_d67dc380fc0f8c7c[weaponobj.basenamehash])) {
    victim.var_d67dc380fc0f8c7c[weaponobj.basenamehash] = [];
  }

  victim.var_d67dc380fc0f8c7c[weaponobj.basenamehash][victim.var_d67dc380fc0f8c7c[weaponobj.basenamehash].size] = {
    #instanceid: instanceid, #attacker: attacker, #weaponobj: weaponobj
  };
}

function function_edb43d25c7bd56c6(victim, weaponobj, instanceid) {
  if(!isDefined(weaponobj)) {
    assertmsg("<dev string:x18e>");
    return;
  }

  if(!isDefined(victim.var_d67dc380fc0f8c7c[weaponobj.basenamehash])) {
    return;
  }

  foreach(key, var_d7488609e107605b in victim.var_d67dc380fc0f8c7c[weaponobj.basenamehash]) {
    if(var_d7488609e107605b.instanceid != instanceid) {
      continue;
    }

    victim.var_d67dc380fc0f8c7c[weaponobj.basenamehash][key] = undefined;
  }
}

function function_6b08bb7eb0006e2e(attacker, victim, var_c71e5ce8918eda01) {
  foreach(var_aacf9b300eee2783 in victim.var_d67dc380fc0f8c7c) {
    foreach(var_d7488609e107605b in var_aacf9b300eee2783) {
      var_70834fba2ddc72ab = var_d7488609e107605b.attacker;
      var_7b609195052d70a9 = var_d7488609e107605b.weaponobj;

      if(!player_utility::playersareenemies(var_70834fba2ddc72ab, victim)) {
        continue;
      }

      if(function_629810b8aa596911(var_c71e5ce8918eda01, var_7b609195052d70a9, var_70834fba2ddc72ab, "debuff_death")) {
        if(attacker == var_70834fba2ddc72ab) {
          var_70834fba2ddc72ab function_89a5d8fb8ed3a4fe(var_c71e5ce8918eda01, var_70834fba2ddc72ab, var_d7488609e107605b.instanceid, var_7b609195052d70a9);
          var_70834fba2ddc72ab thread gamelogic_mp::threadedsetweaponstatbyname(var_7b609195052d70a9, 1, "debuff_kills");
        } else {
          var_70834fba2ddc72ab thread gamelogic_mp::threadedsetweaponstatbyname(var_7b609195052d70a9, 1, "debuff_assists");
        }

        var_7754a4583dbe5809 = var_70834fba2ddc72ab.var_ec0bb630fbaa253a[var_7b609195052d70a9.basename];

        if(var_7754a4583dbe5809) {
          victim killstreak::function_7acb73c1355e75ce(attacker, var_70834fba2ddc72ab, var_7754a4583dbe5809);
        }

        victim thread gamelogic_mp::threadedsetweaponstatbyname(var_7b609195052d70a9, 1, "killed_while_debuffed_by", undefined, attacker);
      }
    }
  }

  victim.var_d67dc380fc0f8c7c = undefined;
}

function private function_629810b8aa596911(var_c71e5ce8918eda01, weaponobj, attacker, recordname) {
  attackerid = attacker getentitynumber();

  if(!isDefined(var_c71e5ce8918eda01) || isDefined(var_c71e5ce8918eda01.var_608907f43548904a[weaponobj.basename][attackerid][recordname])) {
    return false;
  }

  if(!isDefined(var_c71e5ce8918eda01.var_608907f43548904a)) {
    var_c71e5ce8918eda01.var_608907f43548904a = [];
  }

  if(!isDefined(var_c71e5ce8918eda01.var_608907f43548904a[weaponobj.basename])) {
    var_c71e5ce8918eda01.var_608907f43548904a[weaponobj.basename] = [];
  }

  if(!isDefined(var_c71e5ce8918eda01.var_608907f43548904a[weaponobj.basename][attackerid])) {
    var_c71e5ce8918eda01.var_608907f43548904a[weaponobj.basename][attackerid] = [];
  }

  var_c71e5ce8918eda01.var_608907f43548904a[weaponobj.basename][attackerid][recordname] = 1;
  return true;
}

function private function_3712c682831fec38(var_c71e5ce8918eda01, weaponobj, attacker, recordname) {
  attackerid = attacker getentitynumber();

  if(isDefined(var_c71e5ce8918eda01.var_608907f43548904a[weaponobj.basename][attackerid][recordname])) {
    return true;
  }

  return false;
}

function private function_f4fffcd0724c3950(attacker, instanceid, weaponobj, var_e369faffe72ce40d) {
  foreach(entry in attacker.var_83ddb6f721a2b638[weaponobj.basename]) {
    if(entry.id == instanceid) {
      return entry;
    }
  }
}

function private function_d980c63c830a7c1d(var_c71e5ce8918eda01, attacker, instanceid, weaponobj, var_e369faffe72ce40d) {
  if(isDefined(var_c71e5ce8918eda01) && !function_629810b8aa596911(var_c71e5ce8918eda01, weaponobj, attacker, var_e369faffe72ce40d)) {
    return;
  }

  if(!isDefined(weaponobj.basename)) {
    assertmsg("<dev string:x1b6>");
    return;
  }

  if(!isDefined(attacker.var_83ddb6f721a2b638)) {
    attacker.var_83ddb6f721a2b638 = [];
  }

  if(!isDefined(attacker.var_83ddb6f721a2b638[weaponobj.basename])) {
    attacker.var_83ddb6f721a2b638[weaponobj.basename] = [];
  }

  foreach(entry in attacker.var_83ddb6f721a2b638[weaponobj.basename]) {
    if(entry.id == instanceid) {
      return entry;
    }
  }

  if(attacker.var_83ddb6f721a2b638[weaponobj.basename].size >= 4) {
    attacker.var_83ddb6f721a2b638[weaponobj.basename][attacker.var_83ddb6f721a2b638[weaponobj.basename].size - 1] = undefined;
  }

  attacker.var_83ddb6f721a2b638[weaponobj.basename] = arraycombine([{
    #id: instanceid, #stats: []
  }], attacker.var_83ddb6f721a2b638[weaponobj.basename]);
  return attacker.var_83ddb6f721a2b638[weaponobj.basename][0];
}

function private function_b1339e980e0933f(var_c71e5ce8918eda01, attacker, instanceid, weaponobj, var_e369faffe72ce40d) {
  var_9c9f0890480e4748 = function_d980c63c830a7c1d(var_c71e5ce8918eda01, attacker, instanceid, weaponobj, var_e369faffe72ce40d);

  if(!isDefined(var_9c9f0890480e4748)) {
    return;
  }

  if(!isDefined(var_9c9f0890480e4748.stats[var_e369faffe72ce40d])) {
    var_9c9f0890480e4748.stats[var_e369faffe72ce40d] = 0;
  }

  var_9c9f0890480e4748.stats[var_e369faffe72ce40d] += 1;
}

function private function_26a2672bba04b96c(var_c71e5ce8918eda01, attacker, instanceid, weaponobj, var_e369faffe72ce40d, var_96e1298aef4a261a) {
  var_9c9f0890480e4748 = function_d980c63c830a7c1d(var_c71e5ce8918eda01, attacker, instanceid, weaponobj, var_e369faffe72ce40d);

  if(!isDefined(var_9c9f0890480e4748)) {
    return;
  }

  if(var_96e1298aef4a261a > (var_9c9f0890480e4748.stats[var_e369faffe72ce40d] ?? 0)) {
    var_9c9f0890480e4748.stats[var_e369faffe72ce40d] = var_96e1298aef4a261a;
  }
}

function function_89a5d8fb8ed3a4fe(deathdata, attacker, instanceid, weaponobj) {
  self notify(#"hash_b7d271092eeeddba");
  self endon(#"hash_b7d271092eeeddba");
  function_c30275046afb21e5(deathdata, attacker, instanceid, weaponobj, "most_kills_per_use", 0);
}

function function_36100e50dccb52fa(attacker, instanceid, weaponobj) {
  self notify(#"hash_10d08b7d7174a4e4");
  self endon(#"hash_10d08b7d7174a4e4");
  function_c30275046afb21e5(undefined, attacker, instanceid, weaponobj, "most_equipment_destructions_per_use", 0);
}

function function_b653df8a1833e78d(attacker, instanceid, weaponobj) {
  self notify(#"hash_13b135c5c68d1cac");
  self endon(#"hash_13b135c5c68d1cac");
  function_c30275046afb21e5(undefined, attacker, instanceid, weaponobj, "most_restocks_per_use", 0);
}

function function_7640fb4384ba46fa(attacker, weaponobj, killdistance) {
  self notify(#"hash_c4e62cfab5232f9b");
  self endon(#"hash_c4e62cfab5232f9b");
  function_275d40cd6d41061a(undefined, attacker, weaponobj, "furthest_kill", killdistance, 1);
}

function private function_9b7edd35439c67a4(var_c71e5ce8918eda01, attacker, instanceid, weaponobj, var_e369faffe72ce40d, var_c87a85c8f61f6965) {
  issuper = weapon::issuperweapon(weaponobj);
  var_1e16d16e6da8beb5 = supers_mp::shouldtracksuperweaponstats(weaponobj);

  if(issuper && !var_1e16d16e6da8beb5) {
    return;
  }

  if(!var_c87a85c8f61f6965) {
    isequipment = equipment_mp::function_65ff545a795c7f55(weaponobj);

    if(!(issuper || isequipment)) {
      return;
    }
  }

  if(!isDefined(instanceid)) {
    return;
  }

  var_3546ccb81708d7ce = equipment_mp::getequipmentreffromweapon(weaponobj);
  var_33057efa72a9b2fc = equipment_mp::getweaponfromequipmentref(var_3546ccb81708d7ce);

  if(!isDefined(var_33057efa72a9b2fc)) {
    if(isequipment) {
      assertmsg("<dev string:x200>" + (weaponobj.basename ?? "<dev string:x267>"));
      return;
    } else {
      var_33057efa72a9b2fc = weaponobj;
    }
  }

  if(function_3712c682831fec38(var_c71e5ce8918eda01, var_33057efa72a9b2fc, attacker, var_e369faffe72ce40d)) {
    return;
  }

  return var_33057efa72a9b2fc;
}

function private function_c30275046afb21e5(var_c71e5ce8918eda01, attacker, instanceid, weaponobj, var_e369faffe72ce40d, var_64c72e7816d35b0b) {
  var_33057efa72a9b2fc = function_9b7edd35439c67a4(var_c71e5ce8918eda01, attacker, instanceid, weaponobj, var_e369faffe72ce40d, var_64c72e7816d35b0b);

  if(!isDefined(var_33057efa72a9b2fc)) {
    return;
  }

  function_b1339e980e0933f(var_c71e5ce8918eda01, attacker, instanceid, var_33057efa72a9b2fc, var_e369faffe72ce40d);
  entry = function_f4fffcd0724c3950(attacker, instanceid, var_33057efa72a9b2fc, var_e369faffe72ce40d);
  var_faae48336b943203 = entry.stats[var_e369faffe72ce40d] ?? 0;
  fullweaponname = getcompleteweaponname(var_33057efa72a9b2fc);
  var_9503a876588adab0 = attacker.pers["weaponStats"][fullweaponname].stats[var_e369faffe72ce40d] ?? 0;
  additional = var_faae48336b943203 - var_9503a876588adab0;

  if(additional > 0) {
    attacker gamelogic_mp::setweaponstat(var_33057efa72a9b2fc, additional, var_e369faffe72ce40d);
  }
}

function private function_275d40cd6d41061a(var_c71e5ce8918eda01, attacker, weaponobj, var_e369faffe72ce40d, var_96e1298aef4a261a, var_64c72e7816d35b0b) {
  var_33057efa72a9b2fc = function_9b7edd35439c67a4(var_c71e5ce8918eda01, attacker, 0, weaponobj, var_e369faffe72ce40d, var_64c72e7816d35b0b);

  if(!isDefined(var_33057efa72a9b2fc)) {
    return;
  }

  function_26a2672bba04b96c(var_c71e5ce8918eda01, attacker, 0, var_33057efa72a9b2fc, var_e369faffe72ce40d, var_96e1298aef4a261a);
  entry = function_f4fffcd0724c3950(attacker, 0, var_33057efa72a9b2fc, var_e369faffe72ce40d);
  var_faae48336b943203 = entry.stats[var_e369faffe72ce40d] ?? 0;
  fullweaponname = getcompleteweaponname(var_33057efa72a9b2fc);
  var_9503a876588adab0 = attacker.pers["weaponStats"][fullweaponname].stats[var_e369faffe72ce40d] ?? 0;
  additional = var_faae48336b943203 - var_9503a876588adab0;

  if(additional > 0) {
    attacker gamelogic_mp::setweaponstat(var_33057efa72a9b2fc, additional, var_e369faffe72ce40d);
  }
}

function function_cbf4eaf678a574e3(victim, killstreakname, var_d38711dabd8d9b5e) {
  if(!victim) {
    return;
  }

  victim dlog_recordplayerevent("dlog_event_kill_streak_killed_by", ["killstreak_name", killstreakname ?? "", "streak_source", var_d38711dabd8d9b5e ?? ""]);
}

function function_3a70f4799d2d7acc(victim) {
  var_de389f3084363e91 = uav::function_48f6c3c47f835e04(victim);

  if(var_de389f3084363e91.var_12767a1b38aa5cfd) {
    function_cbf4eaf678a574e3(victim, var_de389f3084363e91.var_93d3341a759026a5 ?? "empty_auav_name", "");
  } else if(var_de389f3084363e91.var_2346079f5ac9d337) {
    function_cbf4eaf678a574e3(victim, var_de389f3084363e91.var_1bdaf6fcb3cd5db5 ?? "empty_uav_name", "");
  }

  if(var_de389f3084363e91.var_46e10151815ffaaa) {
    function_cbf4eaf678a574e3(victim, var_de389f3084363e91.var_a6a18268a321061b ?? "empty_cuav_name", "");
  }
}

function on_ai_killed(params) {
  if(!level.disablestattracking) {
    if(self.var_b6fba264632f0984 == "despawn") {
      return;
    }

    if(!telemetry_utils::is_valid_client(params.eattacker)) {
      return;
    }

    ai_killed_event = spawnStruct();
    throttle::throttle_wait_in_queue(level.mp_ai_killed_telemetry_throttle, ai_killed_event);

    if(!isDefined(params.eattacker)) {
      return;
    }

    if(isnullweapon(params.sweapon)) {
      return;
    }

    if(isDefined(params.eattacker.pers["telemetry"].ai_agent_kills)) {
      params.eattacker.pers["telemetry"].ai_agent_kills++;
    }

    telemetry_data = {
      #weaponobj: params.sweapon, #variantid: getweaponvariantindex(params.sweapon), #var_9a1c789422e802e2: [{
        #value: 1, #name: "ai_agent_kills"}], #fullweaponname: getcompleteweaponname(params.sweapon), #weaponname: weapon::getweaponrootname(params.sweapon)
    };
    assert(level.telemetry_callbacks["<dev string:x268>"].size == 1, "<dev string:x285>");

    if(params.smeansofdeath != "MOD_EXECUTION") {
      params.eattacker update_weapon_stats(telemetry_data);
    }
  }
}

function private function_ea796f5a715af435() {
  if(!isDefined(level.gametypebundle.var_162edba954f66870)) {
    level.gametypebundle.var_162edba954f66870 = #"nowait";
  }

  switch (level.gametypebundle.var_162edba954f66870) {
    case #"nowait":
      return;
    case #"slowprocessing":
    default:
      script::waittillslowprocessallowed(1, 1);
      return;
  }
}

function on_player_death(data, called_from) {
  profilestart();
  attacker = data.attacker;
  victim = data.victim;

  if(!telemetry_utils::is_valid_client(victim)) {
    profilestop();
    return;
  }

  weapon_string = data.weaponfullstring ?? "";
  means_of_death = data.meansofdeath ?? "";
  spawntime = victim.spawntime ?? 0;
  time = gettime();
  spawn_time_from_match_start_ms = telemetry_utils::function_7f67db3f792cdc72(spawntime);
  death_time_from_match_start_ms = telemetry_utils::function_7f67db3f792cdc72(time);
  life_index = victim.pers["telemetry"].life.life_index ?? -1;

  if(victim.pers["telemetry"].life.var_b9df4af82e4b39e9 == life_index) {
    profilestop();
    return;
  }

  attacker_death_modifiers = [];
  victimorigin = victim.origin;
  victimangles = victim.angles;
  var_66ca5d2c052ac026 = telemetry_utils::is_valid_client(attacker);

  if(var_66ca5d2c052ac026) {
    attacker_weapon = getweaponbasename(weapon_string);
    var_88517351cae22e7e = attacker;
    attacker_weapon_picked_up = attacker weapon::ispickedupweapon(weapon_string, data.weapongroup);
    attacker_weapon_alt_mode = attacker isalternatemode(weapon_string);

    if(weapon::iscacprimaryorsecondary(weapon_string, data.weapongroup)) {
      attacker_ads_value = attacker playerads();
    }

    attacker_pos = attacker.origin;
    attacker_angles = attacker.angles;
    attacker_mount_type = attacker telemetry_utils::function_cae236c583ce98fe();
    attacker_life_index = attacker.pers["telemetry"].life.life_index;
    attacker_loadout_index = attacker.loadoutindex;
    attacker_death_modifiers = attacker telemetry_utils::function_2777557b6a9a3472();

    if(attacker.perks.size > 0) {
      attacker function_1b4c783911ce25d6(attacker.perks);
    }
  } else {
    var_88517351cae22e7e = undefined;

    if(isagent(attacker)) {
      attacker_was_ai = 1;
      ai_tier = attacker.agent_type;
      attacker_pos = attacker.origin;
      attacker_angles = attacker.angles;
    } else {
      attacker_pos = (0, 0, 0);
      attacker_angles = (0, 0, 0);
    }
  }

  victim_death_modifiers = victim telemetry_utils::function_2777557b6a9a3472();
  victimcurrentweapon = player::isinlaststand(victim) && isDefined(victim.laststandoldweaponobj) ? victim.laststandoldweaponobj : victim.lastweaponused;

  if(isDefined(victimcurrentweapon)) {
    victim_weapon_picked_up = victim weapon::ispickedupweapon(victimcurrentweapon);
    victim_weapon_alt_mode = victim isalternatemode(victimcurrentweapon, 0, 1);
    victim_ads_value = victim playerads();
  } else {
    victim_weapon_picked_up = 0;
    victim_weapon_alt_mode = 0;
    victim_ads_value = 0;
  }

  victim_mount_type = victim telemetry_utils::function_cae236c583ce98fe();
  victim_loadout_index = victim.loadoutindex;
  xp_earned = 0;
  currentxp = victim.pers["summary"]["xp"];

  if(isDefined(currentxp)) {
    xp_earned = currentxp - victim.pers["telemetry"].life.var_cf1e1f502926dd46;
  }

  score_earned = victim.score - victim.pers["telemetry"].life.var_18c9be0a7e4ab2ac;
  round = -1;

  if(game_utility_mp::isroundbased()) {
    round = game["roundsPlayed"];

    if(means_of_death == "MOD_GAME_ENDED" || means_of_death == "MOD_ROUND_ENDED") {
      round--;

      if(round < 0) {
        round = 0;
      }
    }
  }

  is_hipfire = attacker.modifiers["hipfire"];
  spawn_pos = victim.spawnpos;
  was_tactical_insertion = victim.wasti;
  spawn_evaluation_id = victim.var_af6d8f2a60e3cf4a;

  if(isDefined(attacker)) {
    attacker_shooting_mode = attacker.pers["shootingMode"];
  }

  victim_shooting_mode = victim.pers["shootingMode"];

  if(isDefined(victim.var_c8e77c8b66f05eaa)) {
    first_damage_delivered_time_ms = telemetry_utils::function_7f67db3f792cdc72(victim.var_c8e77c8b66f05eaa);
  }

  if(isDefined(victim.var_d15047abc75b9fb7)) {
    first_damage_received_time_ms = telemetry_utils::function_7f67db3f792cdc72(victim.var_d15047abc75b9fb7);
  }

  first_engagement_per_life_ms = victim.var_13e00284b1601b70;
  incomingdamage = victim.var_52134643987847ec;
  var_c7a9b37d19e15d69 = victim.lifetimedamage;
  victimteam = victim.team;
  victimishost = victim ishost();
  victim_was_reloading = victim isreloading();
  victim_was_executing = victim isinexecutionattack();
  victimxuid = victim getxuid();
  victimclientid = victim.clientid;
  attackerteam = attacker.team;
  attackerxuid = var_66ca5d2c052ac026 ? attacker getxuid() : 0;
  attackerclientid = attacker.clientid;

  if(isDefined(var_88517351cae22e7e)) {
    var_6c2c150894af98a9 = var_88517351cae22e7e getplayermovementstate();
  }

  profilestop();
  var_ee31475fb5cc7e82 = 1;

  if(called_from == #"on_player_disconnect") {
    var_ee31475fb5cc7e82 = 0;
  }

  if(var_ee31475fb5cc7e82) {
    function_ea796f5a715af435();
  }

  if(victim.pers["telemetry"].life.var_b9df4af82e4b39e9 === life_index) {
    return;
  }

  var_231e3765675f5316 = getxhash(means_of_death);

  if(var_66ca5d2c052ac026 || attacker_was_ai) {
    attacker_was_in_victim_fov = withinfov(victimorigin, victimangles, attacker_pos, 0.4226);
    victim_was_in_attacker_fov = withinfov(attacker_pos, attacker_angles, victimorigin, 0.4226);
  }

  if(weapon_string == "agent_mp") {
    attacker_weapon_attachments = [];
  } else {
    var_472e8411f3728998 = getweaponattachments(weapon_string);
    attacker_weapon_attachments = weapon::attachmentsfilterforstats(var_472e8411f3728998, weapon_string);
  }

  victim_weapon_attachments = [];
  victim_weapon = "";

  if(isDefined(victimcurrentweapon)) {
    var_fe424b2ef187de97 = getweaponattachments(victimcurrentweapon);
    victim_weapon_attachments = weapon::attachmentsfilterforstats(var_fe424b2ef187de97, victimcurrentweapon);
    victim_weapon = getweaponbasename(victimcurrentweapon);

    if(victim_weapon == "<dev string:x2bb>") {
      InvalidOpCode(0x2);
    }
  }

  victim_star_level = -1;
  victim_poi = #"unknown";
  var_953342a74b68e3b2 = -1;

  if(isPlayer(victim)) {
    if(utility::issharedfuncdefined(#"hash_3bfdf237455fbfb", #"hash_929bc8c3a66a1c9b")) {
      victim_star_level = [[utility::getsharedfunc(#"hash_3bfdf237455fbfb", #"hash_929bc8c3a66a1c9b")]](victim);
    }

    if(utility::issharedfuncdefined(#"hash_7160a636b947b0d", #"hash_f14c637523d65993")) {
      victim_poi = [[utility::getsharedfunc(#"hash_7160a636b947b0d", #"hash_f14c637523d65993")]](victimorigin, 1);
    }

    if(utility::issharedfuncdefined(#"hash_3bfdf237455fbfb", #"hash_87cef5439a4b9eda")) {
      var_953342a74b68e3b2 = [[utility::getsharedfunc(#"hash_3bfdf237455fbfb", #"hash_87cef5439a4b9eda")]](victim_poi);
    }
  }

  if(!isDefined(victim)) {
    return;
  }

  if(!isDefined(var_88517351cae22e7e)) {
    var_88517351cae22e7e = undefined;
  }

  if(function_97de808fe549b3b7()) {
    victim function_ad05aed95a44741e(-7285091616948939839, [86: var_953342a74b68e3b2 ?? -1, 85: victim_poi ?? #"unknown", 84: victim_star_level ?? -1, 83: var_6c2c150894af98a9.isdoublejump ?? 0, 82: var_6c2c150894af98a9.var_b65dc803e336d8b6 ?? 0, 81: var_6c2c150894af98a9.isjump ?? 0, 80: var_6c2c150894af98a9.isinair ?? 0, 79: var_6c2c150894af98a9.iswallrun ?? 0, 78: var_6c2c150894af98a9.var_970e028f986ace43 ?? 0, 77: var_6c2c150894af98a9.var_b470e64cd4f4930f ?? 0, 76: var_6c2c150894af98a9.isslide ?? 0, 75: var_6c2c150894af98a9.var_50a5c93322d764b6 ?? 0, 74: var_6c2c150894af98a9.issprint ?? 0, 73: var_6c2c150894af98a9.iswalk ?? 0, 72: var_6c2c150894af98a9.var_b30d6737b826b6d9 ?? 0, 71: var_6c2c150894af98a9.isdivetoprone ?? 0, 70: var_6c2c150894af98a9.ismantle ?? 0, 69: var_6c2c150894af98a9.iscrouch ?? 0, 68: var_6c2c150894af98a9.isprone ?? 0, 67: var_6c2c150894af98a9.var_20b1dcd0f2be8bb8 ?? 0, 66: var_6c2c150894af98a9.ismeatshieldattacker ?? 0, 65: var_6c2c150894af98a9.ismeatshieldvictim ?? 0, 64: var_6c2c150894af98a9.var_c291d7998832c184 ?? 0, 61: first_engagement_per_life_ms ?? 0, 60: ai_tier ?? "", 59: float(incomingdamage ?? -1), 58: float(var_c7a9b37d19e15d69 ?? -1), 57: istrue(attacker_was_ai), 56: first_damage_received_time_ms ?? 0, 55: first_damage_delivered_time_ms ?? 0, 54: victim_shooting_mode ?? "1st", 53: attacker_shooting_mode ?? "1st", 52: istrue(is_hipfire), 51: round, 50: victim_was_executing, 49: victim_was_reloading, 48: attacker_loadout_index ?? -1, 47: attacker_life_index ?? -1, 46: victim_loadout_index ?? -1, 45: score_earned, 44: xp_earned, 43: victim_mount_type, attacker_mount_type ?? "MOUNT_NONE", 41: istrue(victim_was_in_attacker_fov), 40: istrue(attacker_was_in_victim_fov), 39: victim_ads_value, 38: attacker_ads_value ?? 0, 37: victim_weapon_picked_up, 36: victim_weapon_alt_mode, 35: istrue(attacker_weapon_picked_up), 34: istrue(attacker_weapon_alt_mode), 33: var_231e3765675f5316, 32: attacker_angles[2], 31: attacker_angles[1], 30: attacker_angles[0], 29: attacker_pos[2], 28: attacker_pos[1], 27: attacker_pos[0], 26: victimangles[2], 25: victimangles[1], 24: victimangles[0], 23: victimorigin[2], 22: victimorigin[1], 21: victimorigin[0], 20: attacker_death_modifiers, 19: victim_death_modifiers, 18: attacker_weapon_attachments, 17: attacker_weapon ?? "", 16: victim_weapon_attachments, 15: victim_weapon, 14: death_time_from_match_start_ms, 13: istrue(was_tactical_insertion), 12: victimishost, 11: victimteam, 10: spawn_pos[2] ?? 0, 9: spawn_pos[1] ?? 0, 8: spawn_pos[0] ?? 0, 7: spawn_evaluation_id ?? 0, 6: life_index, 5: spawn_time_from_match_start_ms, 4: var_88517351cae22e7e]);
  } else {
    victim dlog_recordplayerevent("dlog_event_mp_life", ["attacker", var_88517351cae22e7e, "spawn_time_from_match_start_ms", spawn_time_from_match_start_ms, "life_index", life_index, "spawn_evaluation_id", spawn_evaluation_id ?? 0, "spawn_pos_x", spawn_pos[0] ?? 0, "spawn_pos_y", spawn_pos[1] ?? 0, "spawn_pos_z", spawn_pos[2] ?? 0, "team", victimteam, "is_host", victimishost, "was_tactical_insertion", istrue(was_tactical_insertion), "death_time_from_match_start_ms", death_time_from_match_start_ms, "victim_weapon", victim_weapon, "victim_weapon_attachments", victim_weapon_attachments, "attacker_weapon", attacker_weapon ?? "", "attacker_weapon_attachments", attacker_weapon_attachments, "victim_death_modifiers", victim_death_modifiers, "attacker_death_modifiers", attacker_death_modifiers, "death_pos_x", victimorigin[0], "death_pos_y", victimorigin[1], "death_pos_z", victimorigin[2], "death_angle_x", victimangles[0], "death_angle_y", victimangles[1], "death_angle_z", victimangles[2], "attacker_pos_x", attacker_pos[0], "attacker_pos_y", attacker_pos[1], "attacker_pos_z", attacker_pos[2], "attacker_angle_x", attacker_angles[0], "attacker_angle_y", attacker_angles[1], "attacker_angle_z", attacker_angles[2], "means_of_death", var_231e3765675f5316, "attacker_weapon_alt_mode", istrue(attacker_weapon_alt_mode), "attacker_weapon_picked_up", istrue(attacker_weapon_picked_up), "victim_weapon_alt_mode", victim_weapon_alt_mode, "victim_weapon_picked_up", victim_weapon_picked_up, "attacker_ads_value", attacker_ads_value ?? 0, "victim_ads_value", victim_ads_value, "attacker_was_in_victim_fov", istrue(attacker_was_in_victim_fov), "victim_was_in_attacker_fov", istrue(victim_was_in_attacker_fov), "attacker_mount_type", attacker_mount_type ?? "MOUNT_NONE", "victim_mount_type", victim_mount_type, "xp_earned", xp_earned, "score_earned", score_earned, "victim_loadout_index", victim_loadout_index ?? -1, "attacker_life_index", attacker_life_index ?? -1, "attacker_loadout_index", attacker_loadout_index ?? -1, "victim_was_reloading", victim_was_reloading, "victim_was_executing", victim_was_executing, "round", round, "is_hipfire", istrue(is_hipfire), "attacker_shooting_mode", attacker_shooting_mode ?? "1st", "victim_shooting_mode", victim_shooting_mode ?? "1st", "first_damage_delivered_time_ms", first_damage_delivered_time_ms ?? 0, "first_damage_received_time_ms", first_damage_received_time_ms ?? 0, "attacker_was_ai", istrue(attacker_was_ai), "lifetime_damage_dealt", float(var_c7a9b37d19e15d69 ?? -1), "lifetime_damage_received", float(incomingdamage ?? -1), "ai_tier", ai_tier ?? "", "first_engagement_per_life_ms", first_engagement_per_life_ms ?? 0, "attacker_is_meat_shield", var_6c2c150894af98a9.var_c291d7998832c184 ?? 0, "attacker_is_meat_shield_victim", var_6c2c150894af98a9.ismeatshieldvictim ?? 0, "attacker_is_meat_shield_attacker", var_6c2c150894af98a9.ismeatshieldattacker ?? 0, "attacker_is_supine", var_6c2c150894af98a9.var_20b1dcd0f2be8bb8 ?? 0, "attacker_is_prone", var_6c2c150894af98a9.isprone ?? 0, "attacker_is_crouch", var_6c2c150894af98a9.iscrouch ?? 0, "attacker_is_mantle", var_6c2c150894af98a9.ismantle ?? 0, "attacker_is_dtp", var_6c2c150894af98a9.isdivetoprone ?? 0, "attacker_is_non_forward_dtp", var_6c2c150894af98a9.var_b30d6737b826b6d9 ?? 0, "attacker_is_walk", var_6c2c150894af98a9.iswalk ?? 0, "attacker_is_sprint", var_6c2c150894af98a9.issprint ?? 0, "attacker_is_non_forward_sprint", var_6c2c150894af98a9.var_50a5c93322d764b6 ?? 0, "attacker_is_slide", var_6c2c150894af98a9.isslide ?? 0, "attacker_is_non_forward_slide", var_6c2c150894af98a9.var_b470e64cd4f4930f ?? 0, "attacker_is_active_roll", var_6c2c150894af98a9.var_970e028f986ace43 ?? 0, "attacker_is_wall_run", var_6c2c150894af98a9.iswallrun ?? 0, "attacker_is_in_air", var_6c2c150894af98a9.isinair ?? 0, "attacker_is_jump", var_6c2c150894af98a9.isjump ?? 0, "attacker_is_wall_jump", var_6c2c150894af98a9.var_b65dc803e336d8b6 ?? 0, "attacker_is_double_jump", var_6c2c150894af98a9.isdoublejump ?? 0, "victim_star_level", victim_star_level ?? -1, "victim_poi", victim_poi ?? #"unknown", "victim_poi_star_level", var_953342a74b68e3b2 ?? -1]);
  }

  if(isDefined(victim)) {
    victim.pers["telemetry"].life.var_b9df4af82e4b39e9 = life_index;
  }

  if(var_66ca5d2c052ac026) {
    logtournamentdeath(victimxuid, attackerxuid, weapon_string, means_of_death == "MOD_HEAD_SHOT");

    if(isDefined(level.matchrecording_logevent)) {
      [[level.matchrecording_logevent]](victimclientid, victimteam, "DEATH", victimorigin[0], victimorigin[1], time);

      if(issubstr(tolower(means_of_death), "bullet") && isDefined(weapon_string) && !weapon::iskillstreakweapon(weapon_string)) {
        [[level.matchrecording_logevent]](attackerclientid, attackerteam, "BULLET", attacker_pos[0], attacker_pos[1], time, undefined, victimorigin[0], victimorigin[1]);
      }
    }
  }
}

function on_player_disconnect(data) {
  if(data.player.hasseenendgamesplash) {
    telemetry_utils::function_c54601d44e7b8e8a(data.player);
  }

  function_a14faf358a5c3feb(data);
  var_6ab7801525ff3aca = -1;

  if(telemetry_utils::function_ac165ec93ebac8d5(data) && isDefined(data.player.pers["telemetry"].life.var_b9df4af82e4b39e9)) {
    var_6ab7801525ff3aca = data.player.pers["telemetry"].life.var_b9df4af82e4b39e9;
  }

  lifeindex = -1;

  if(telemetry_utils::function_ac165ec93ebac8d5(data) && isDefined(data.player.pers["telemetry"].life.life_index)) {
    lifeindex = data.player.pers["telemetry"].life.life_index;
  }

  if(var_6ab7801525ff3aca != lifeindex) {
    lifedata = spawnStruct();
    lifedata.victim = data.player;
    lifedata.attacker = undefined;
    lifedata.weaponfullstring = "none";
    lifedata.meansofdeath = "";

    if(isDefined(data.disconnectreason)) {
      lifedata.meansofdeath = "MOD_DISCONNECTED";
    }

    on_player_death(lifedata, #"on_player_disconnect");
  }

  data.player function_63c6fc21f87b8553();
}

function function_73fbc313c1652179(data) {
  var_5d0b26f3397efa9f = data.lifeindex ?? -1;
  timemsfrommatchstart = telemetry_utils::function_7f67db3f792cdc72(gettime());
  classstruct = data.classstruct;
  var_a5fa738197c1be9d = classstruct.loadoutprimary;
  primaryweaponobj = classstruct.loadoutprimaryobject;
  var_19a580b93c461872 = [];
  maxprimaryattachments = weapon::getmaxprimaryattachments(classstruct.loadoutwildcard);
  loadoutprimaryattachments = classstruct.loadoutprimaryattachments;

  for(attachmentindex = 0; attachmentindex < maxprimaryattachments; attachmentindex++) {
    primaryattach = loadoutprimaryattachments[attachmentindex];
    var_ffdab5b82356387a = isDefined(primaryattach) ? getxhash(primaryattach) : #"";
    var_19a580b93c461872[attachmentindex] = var_ffdab5b82356387a;
  }

  var_31540bc577c277d5 = classstruct.loadoutprimarycamo ?? #"";
  var_71304495a88c79cb = classstruct.loadoutprimaryreticle;
  var_b94211ac9e01b409 = classstruct.loadoutprimarylootitemid ?? -1;
  var_c1f6ba6dc5ef1f9f = classstruct.loadoutprimaryvariantid ?? -1;
  var_d8925ee05522ac2d = classstruct.loadoutsecondary;
  secondaryweaponobj = classstruct.loadoutsecondaryobject;
  var_665bc65c68d769a2 = [];
  maxsecondaryattachments = weapon::getmaxsecondaryattachments(classstruct.loadoutwildcard);
  loadoutsecondaryattachments = classstruct.loadoutsecondaryattachments;

  for(attachmentindex = 0; attachmentindex < maxsecondaryattachments; attachmentindex++) {
    secondaryattach = loadoutsecondaryattachments[attachmentindex];
    var_fd487f317dce334a = isDefined(secondaryattach) ? getxhash(secondaryattach) : #"";
    var_665bc65c68d769a2[attachmentindex] = var_fd487f317dce334a;
  }

  var_9410a5cdeb6c96e5 = classstruct.loadoutsecondarycamo ?? #"";
  var_60d050d6ee74813b = classstruct.loadoutsecondaryreticle;
  var_401a5cb0f665d019 = classstruct.loadoutsecondarylootitemid ?? -1;
  var_d670158ed732b6af = classstruct.loadoutsecondaryvariantid ?? -1;
  primarygrenade = classstruct.loadoutequipmentprimary ?? #"undefined";
  var_ea20c7184fdcd2b8 = classstruct.loadoutEquipmentPrimaryAttachments ?? [];
  tacticalgear = classstruct.loadoutequipmentsecondary ?? #"undefined";
  var_4e7152bf0b07fa26 = classstruct.loadoutEquipmentSecondaryAttachments ?? [];
  var_5b397d2662abb2c3 = classstruct.loadoutperks[0] ?? #"specialty_null";
  var_a7d5362756173b4d = classstruct.loadoutperks[1] ?? #"specialty_null";
  var_b143e083376701d7 = classstruct.loadoutperks[2] ?? #"specialty_null";
  var_c692263758d05e71 = classstruct.loadoutperks[3] ?? #"specialty_null";
  var_e04e8d376a798ce1 = data.player.var_8ce8d93781ae0220 ?? #"specialty_null";
  var_52880d7762f60ea6 = classstruct.loadoutextraperks[0] ?? #"specialty_null";
  var_bd4a34786ce4f3dc = classstruct.loadoutextraperks[1] ?? #"specialty_null";
  var_72a2b82d0cca846e = classstruct.loadoutextraperks[2] ?? #"specialty_null";
  var_4a7c41349470d596 = classstruct.loadoutextraperks[3] ?? #"specialty_null";
  var_f53252345690e47e = classstruct.loadoutextraperks[4] ?? #"specialty_null";
  loadoutwildcard = classstruct.loadoutwildcard ?? #"wildcard_none";
  vest_perk = #"specialty_null";
  glove_perk = #"specialty_null";
  boot_perk = #"specialty_null";
  var_2182bbc697dfc11 = #"specialty_null";
  var_ce36e4bb86a1af9b = #"specialty_null";

  foreach(perk in classstruct.loadoutstandardperks) {
    perkbundle = level.perkbundles[perk];

    if(isDefined(perkbundle.var_bd1b34729a3981d5) == 0) {
      continue;
    }

    switch (perkbundle.var_bd1b34729a3981d5) {
      case #"hash_8cbf71797441f513":
        vest_perk = perk;
        break;
      case #"hash_6fb5d66c124bebf7":
        glove_perk = perk;
        break;
      case #"hash_998e90e64af76252":
        boot_perk = perk;
        break;
      case #"hash_60a8910f025fc58e":
        if(var_2182bbc697dfc11 == #"specialty_null") {
          var_2182bbc697dfc11 = perk;
        } else {
          var_ce36e4bb86a1af9b = perk;
        }

        break;
    }
  }

  var_8c952b21d655649e = data.player.loadoutfieldupgrade1 ?? #"none";
  var_592812d20fb33ba8 = data.player.loadoutFieldUpgrade1Attachments ?? [];
  var_3f267220e201fac4 = data.player.loadoutfieldupgrade2 ?? #"none";
  var_cb16661cc8a61066 = data.player.loadoutFieldUpgrade2Attachments ?? [];
  primarytuning = function_fa62c051bd819627(primaryweaponobj);
  secondarytuning = function_fa62c051bd819627(secondaryweaponobj);

  if(isDefined(data.primaryblueprint)) {
    primary_blueprint = data.primaryblueprint.blueprintname;
    primaryblueprintname = primary_blueprint;
    primaryblueprintid = data.primaryblueprint.lootid;
    var_965e6472036ee206 = 1;
  } else {
    primary_blueprint = #"";
    primaryblueprintid = 0;
    primaryblueprintname = #"";
    var_965e6472036ee206 = 0;
  }

  if(isDefined(data.secondaryblueprint)) {
    secondary_blueprint = data.secondaryblueprint.blueprintname;
    secondaryblueprintname = secondary_blueprint;
    secondaryblueprintid = data.secondaryblueprint.lootid;
    var_618379aa7c8e1116 = 1;
  } else {
    secondary_blueprint = #"";
    secondaryblueprintid = 0;
    secondaryblueprintname = #"";
    var_618379aa7c8e1116 = 0;
  }

  isdefaultloadout = isDefined(self.loadoutclass) && getsubstr(self.loadoutclass, 0, 7) == "default";
  var_4b39f3d90e9d668d = isDefined(primaryweaponobj.var_32fd4fb74b0a0502) && primaryweaponobj.var_32fd4fb74b0a0502.size > 0;
  var_28e13a9ff83c709d = isDefined(secondaryweaponobj.var_32fd4fb74b0a0502) && secondaryweaponobj.var_32fd4fb74b0a0502.size > 0;
  killstreak1 = classstruct.loadoutkillstreak1 ?? "none";
  killstreak2 = classstruct.loadoutkillstreak2 ?? "none";
  killstreak3 = classstruct.loadoutkillstreak3 ?? "none";
  shooting_mode = self.pers["shootingMode"] ?? "1st";
  streaktype = self.scorestreaktype ? "Points" : "Killstreaks";
  primaryampdata = function_56db95c628b43903(primaryweaponobj);
  secondaryampdata = function_56db95c628b43903(secondaryweaponobj);
  operator_ref = data.classstruct.operator ?? % "Unknown";
  operator_skin = data.classstruct.operatorskin ?? % "Unknown";

  if(!isdmzgamemode()) {
    if(!isxhashasset(operator_ref) && isstring(operator_ref)) {
      operator_ref = getxhashasset(operator_ref);
    }

    if(!isxhashasset(operator_skin) && isstring(operator_skin)) {
      operator_skin = getxhashasset(operator_skin);
    }
  }

  var_fa7672d66f10b2aa = data.player utility::callsharedfunc(#"player", #"hash_e67978577988fba");

  if(!isDefined(var_fa7672d66f10b2aa)) {
    var_fa7672d66f10b2aa = [];
  }

  telemetry_data = ["loadout_index", data.loadoutindex, "class_type", getxhash(data.classtype), "mid_match_edit_count", data.var_e09c81b2bbdea49b, "first_use_life_index", var_5d0b26f3397efa9f, "time_from_match_start_ms", timemsfrommatchstart, "primary_weapon_setup_camo", getxhash(var_31540bc577c277d5), "primary_weapon_setup_reticle", var_71304495a88c79cb, "primary_weapon_setup_loot_item_id", var_b94211ac9e01b409, "primary_weapon_setup_variant_id", var_c1f6ba6dc5ef1f9f, "secondary_weapon_setup_camo", getxhash(var_9410a5cdeb6c96e5), "secondary_weapon_setup_reticle", var_60d050d6ee74813b, "secondary_weapon_setup_loot_item_id", var_401a5cb0f665d019, "secondary_weapon_setup_variant_id", var_d670158ed732b6af, "primary_grenade", getxhash(primarygrenade), "primary_grenade_attachments", var_ea20c7184fdcd2b8, "tactical_gear", getxhash(tacticalgear), "tactical_gear_attachments", var_4e7152bf0b07fa26, "base_perk_1", getxhash(var_5b397d2662abb2c3), "base_perk_2", getxhash(var_a7d5362756173b4d), "base_perk_3", getxhash(var_b143e083376701d7), "base_perk_4", getxhash(var_c692263758d05e71), "base_perk_5", getxhash(var_e04e8d376a798ce1), "extra_perk_1", getxhash(var_52880d7762f60ea6), "extra_perk_2", getxhash(var_bd4a34786ce4f3dc), "extra_perk_3", getxhash(var_72a2b82d0cca846e), "extra_perk_4", getxhash(var_4a7c41349470d596), "extra_perk_5", getxhash(var_f53252345690e47e), "killstreak_0", getxhash(getxhash(killstreak1)), "killstreak_1", getxhash(getxhash(killstreak2)), "killstreak_2", getxhash(getxhash(killstreak3)), "field_upgrade_0", getxhash(var_8c952b21d655649e), "field_upgrade_0_attachments", var_592812d20fb33ba8, "field_upgrade_1", getxhash(var_3f267220e201fac4), "field_upgrade_1_attachments", var_cb16661cc8a61066, "shooting_mode", getxhash(shooting_mode), "primary_blueprint", getxhash(primary_blueprint), "secondary_blueprint", getxhash(secondary_blueprint), "primary_weapon_receiver", getxhash(primarytuning.weapon_receiver), "primary_weapon_front_piece", getxhash(primarytuning.weapon_front_piece), "primary_weapon_back_piece", getxhash(primarytuning.weapon_back_piece), "primary_weapon_magazine", getxhash(primarytuning.weapon_magazine), "primary_weapon_optic", getxhash(primarytuning.weapon_optic), "primary_weapon_underbarrel", getxhash(primarytuning.weapon_underbarrel), "primary_weapon_modifier", getxhash(primarytuning.weapon_modifier), "primary_weapon_muzzle", getxhash(primarytuning.weapon_muzzle), "primary_weapon_rear_grip", getxhash(primarytuning.weapon_rear_grip), "primary_weapon_trigger", getxhash(primarytuning.weapon_trigger), "primary_weapon_extra", getxhash(primarytuning.weapon_extra), "primary_lid_receiver", primarytuning.lid_receiver, "primary_lid_front_piece", primarytuning.lid_front_piece, "primary_lid_back_piece", primarytuning.lid_back_piece, "primary_lid_magazine", primarytuning.lid_magazine, "primary_lid_optic", primarytuning.lid_optic, "primary_lid_underbarrel", primarytuning.lid_underbarrel, "primary_lid_modifier", primarytuning.lid_modifier, "primary_lid_muzzle", primarytuning.lid_muzzle, "primary_lid_rear_grip", primarytuning.lid_rear_grip, "primary_lid_trigger", primarytuning.lid_trigger, "primary_lid_extra", primarytuning.lid_extra, "primary_tv_receiver", primarytuning.tv_receiver, "primary_tv_front_piece", primarytuning.tv_front_piece, "primary_tv_back_piece", primarytuning.tv_back_piece, "primary_tv_magazine", primarytuning.tv_magazine, "primary_tv_optic", primarytuning.tv_optic, "primary_tv_underbarrel", primarytuning.tv_underbarrel, "primary_tv_modifier", primarytuning.tv_modifier, "primary_tv_muzzle", primarytuning.tv_muzzle, "primary_tv_rear_grip", primarytuning.tv_rear_grip, "primary_tv_trigger", primarytuning.tv_trigger, "primary_tv_extra", primarytuning.tv_extra, "secondary_weapon_receiver", getxhash(secondarytuning.weapon_receiver), "secondary_weapon_front_piece", getxhash(secondarytuning.weapon_front_piece), "secondary_weapon_back_piece", getxhash(secondarytuning.weapon_back_piece), "secondary_weapon_magazine", getxhash(secondarytuning.weapon_magazine), "secondary_weapon_optic", getxhash(secondarytuning.weapon_optic), "secondary_weapon_underbarrel", getxhash(secondarytuning.weapon_underbarrel), "secondary_weapon_modifier", getxhash(secondarytuning.weapon_modifier), "secondary_weapon_muzzle", getxhash(secondarytuning.weapon_muzzle), "secondary_weapon_rear_grip", getxhash(secondarytuning.weapon_rear_grip), "secondary_weapon_trigger", getxhash(secondarytuning.weapon_trigger), "secondary_weapon_extra", getxhash(secondarytuning.weapon_extra), "secondary_lid_receiver", secondarytuning.lid_receiver, "secondary_lid_front_piece", secondarytuning.lid_front_piece, "secondary_lid_back_piece", secondarytuning.lid_back_piece, "secondary_lid_magazine", secondarytuning.lid_magazine, "secondary_lid_optic", secondarytuning.lid_optic, "secondary_lid_underbarrel", secondarytuning.lid_underbarrel, "secondary_lid_modifier", secondarytuning.lid_modifier, "secondary_lid_muzzle", secondarytuning.lid_muzzle, "secondary_lid_rear_grip", secondarytuning.lid_rear_grip, "secondary_lid_trigger", secondarytuning.lid_trigger, "secondary_lid_extra", secondarytuning.lid_extra, "secondary_tv_receiver", secondarytuning.tv_receiver, "secondary_tv_front_piece", secondarytuning.tv_front_piece, "secondary_tv_back_piece", secondarytuning.tv_back_piece, "secondary_tv_magazine", secondarytuning.tv_magazine, "secondary_tv_optic", secondarytuning.tv_optic, "secondary_tv_underbarrel", secondarytuning.tv_underbarrel, "secondary_tv_modifier", secondarytuning.tv_modifier, "secondary_tv_muzzle", secondarytuning.tv_muzzle, "secondary_tv_rear_grip", secondarytuning.tv_rear_grip, "secondary_tv_trigger", secondarytuning.tv_trigger, "secondary_tv_extra", secondarytuning.tv_extra, "is_default_loadout", isdefaultloadout, "primary_is_a_blueprint_weapon", var_965e6472036ee206, "primary_blueprint_name", getxhash(primaryblueprintname), "primary_blueprint_id", primaryblueprintid, "primary_is_player_tuned", var_4b39f3d90e9d668d, "primary_weapon_setup_attachment_0", var_19a580b93c461872[0], "primary_weapon_setup_attachment_1", var_19a580b93c461872[1], "primary_weapon_setup_attachment_2", var_19a580b93c461872[2], "primary_weapon_setup_attachment_3", var_19a580b93c461872[3], "primary_weapon_setup_attachment_4", var_19a580b93c461872[4], "secondary_is_a_blueprint_weapon", var_618379aa7c8e1116, "secondary_blueprint_name", getxhash(secondaryblueprintname), "secondary_blueprint_id", secondaryblueprintid, "secondary_is_player_tuned", var_28e13a9ff83c709d, "secondary_weapon_setup_attachment_0", var_665bc65c68d769a2[0], "secondary_weapon_setup_attachment_1", var_665bc65c68d769a2[1], "secondary_weapon_setup_attachment_2", var_665bc65c68d769a2[2], "secondary_weapon_setup_attachment_3", var_665bc65c68d769a2[3], "secondary_weapon_setup_attachment_4", var_665bc65c68d769a2[4], "streak_type", getxhash(streaktype), "vest_perk", getxhash(vest_perk), "glove_perk", getxhash(glove_perk), "boot_perk", getxhash(boot_perk), "gear_perk_1", getxhash(var_2182bbc697dfc11), "gear_perk_2", getxhash(var_ce36e4bb86a1af9b), "primary_amp_data", primaryampdata, "secondary_amp_data", secondaryampdata, "primary_weapon_name", var_a5fa738197c1be9d, "secondary_weapon_name", var_d8925ee05522ac2d, "wildcard", getxhash(loadoutwildcard), "operator_ref", operator_ref ?? % "Unknown", "operator_skin", operator_skin ?? % "Unknown"];
  var_9e74e1531abb9e4a = arraycombine(telemetry_data, var_fa7672d66f10b2aa);
  var_da6175121f0769cb = data.player dlog_recordplayerevent("dlog_event_mp_player_loadout", var_9e74e1531abb9e4a);

  if(isDefined(data.player.pers["telemetry"].player_loadout_count) && var_da6175121f0769cb) {
    data.player.pers["telemetry"].player_loadout_count++;
  }
}

function function_abf3fae8f87a753f(player, var_10e7927ff3023cf8) {
  if(!telemetry_utils::is_valid_client(player)) {
    return;
  }

  if(!(getdvarint(@ "hash_3f7dbd03a63a2aa", 0) == 1) && (isbot(player) || istestclient(player) || isai(player))) {
    return;
  }

  if(var_10e7927ff3023cf8 == #"hash_6b7fab2a814953f3") {
    self endon(#"disconnect");
    weaponstats = arraycopy(player.pers["weaponStats"]);
  } else {
    weaponstats = player.pers["weaponStats"];
  }

  foreach(datastruct in weaponstats) {
    if(var_10e7927ff3023cf8 == #"hash_6b7fab2a814953f3") {
      waitframe();
      waittillframeend();

      do {
        var_7a6bd11a32cb5f96 = 0;

        if(script::function_7cae34dfec48a6d1()) {
          var_881054c6b24926ed = function_8fc063681724727f();

          if(level.var_28b0b95d6825011 == var_881054c6b24926ed || level.var_a97ce32d4d2a2f7a == var_881054c6b24926ed) {
            var_7a6bd11a32cb5f96 = 1;
            waitframe();
            waittillframeend();
          }
        }
      }
      while(var_7a6bd11a32cb5f96);
    }

    if(player) {
      function_5a6d4232d59c729a(player, datastruct);
      function_10d474f4cbf6b69a(player, datastruct);
      function_ef8941386866e7c8(player, datastruct);
      function_423cc735207a1993(player, datastruct);

      if(isDefined(player.pers["telemetry"].var_6ac2c6490dd67adc)) {
        player.pers["telemetry"].var_6ac2c6490dd67adc++;
      }

      continue;
    }

    assert("<dev string:x2c7>");
  }
}

function function_ef8941386866e7c8(player, datastruct) {
  issuper = weapon::issuperweapon(datastruct.weaponobj);

  if(issuper) {
    return;
  }

  isequipment = equipment_mp::function_65ff545a795c7f55(datastruct.weaponobj);

  if(isequipment == 0) {
    return;
  }

  is_ranked = level.leagueplaymatch || level.var_309e3d9dac389de6;
  prestige_level = player player_progression_achievements::getprestige();
  var_da6175121f0769cb = player dlog_recordplayerevent("dlog_event_mp_player_equipment_stats", ["equipment_name", datastruct.weapon, "equipment_basename", datastruct.weaponobj.basename ?? "", "weapon_lootid", function_309bfd2186e3eab3(datastruct.weaponobj), "variant_id", datastruct.variantid ?? 0, "current_season", getdvarint(@ "current_season", -1), "is_ranked", is_ranked, "prestige_level", prestige_level, "total_score_earned", datastruct.stats["total_score_earned"] ?? 0, "deaths", datastruct.stats["deaths"] ?? 0, "most_kills_per_use", datastruct.stats["most_kills_per_use"] ?? 0, "kills", datastruct.stats["kills"] ?? 0, "furthest_kill", datastruct.stats["furthest_kill"] ?? 0, "kill_assists", datastruct.stats["kill_assists"] ?? 0, "debuff_kills", datastruct.stats["debuff_kills"] ?? 0, "debuff_assists", datastruct.stats["debuff_assists"] ?? 0, "buff_kills", datastruct.stats["buff_kills"] ?? 0, "buff_assists", datastruct.stats["buff_assists"] ?? 0, "killed_by", datastruct.stats["killed_by"] ?? 0, "killed_while_debuffed_by", datastruct.stats["killed_while_debuffed_by"] ?? 0, "killed_by_player_buffed_by", datastruct.stats["killed_by_player_buffed_by"] ?? 0, "eliminations", datastruct.stats["eliminations"] ?? 0, "kill_streak_destructions", datastruct.stats["kill_streak_destructions"] ?? 0, "most_equipment_destructions_per_use", datastruct.stats["most_equipment_destructions_per_use"] ?? 0, "equipment_steals", datastruct.stats["equipment_steals"] ?? 0, "equipment_destructions", datastruct.stats["equipment_destructions"] ?? 0, "equipment_destroyed_by", datastruct.stats["equipment_destroyed_by"] ?? 0, "objective_captures", datastruct.stats["objective_captures"] ?? 0, "special_hits", datastruct.stats["special_hits"] ?? 0, "shots", datastruct.stats["shots"] ?? 0, "damage", datastruct.stats["damage"] ?? 0, "attachments", datastruct.weaponobj.attachments, "weapon_unique_session_event_id", player.pers["telemetry"].var_6ac2c6490dd67adc ?? 0]);

  if(isDefined(player.pers["telemetry"].player_equipment_stats_count) && var_da6175121f0769cb) {
    player.pers["telemetry"].player_equipment_stats_count++;
  }
}

function function_423cc735207a1993(player, datastruct) {
  if(weapon::issuperweapon(datastruct.weaponobj) == 0) {
    return;
  }

  is_ranked = level.leagueplaymatch || level.var_309e3d9dac389de6;
  prestige_level = player player_progression_achievements::getprestige();
  var_da6175121f0769cb = player dlog_recordplayerevent("dlog_event_mp_player_field_upgrade_stats", ["field_upgrade_name", datastruct.weapon, "field_upgrade_basename", datastruct.weaponobj.basename ?? "", "weapon_lootid", function_309bfd2186e3eab3(datastruct.weaponobj), "variant_id", datastruct.variantid ?? 0, "current_season", getdvarint(@ "current_season", -1), "is_ranked", is_ranked, "prestige_level", prestige_level, "total_score_earned", datastruct.stats["total_score_earned"] ?? 0, "deaths", datastruct.stats["deaths"] ?? 0, "most_kills_per_use", datastruct.stats["most_kills_per_use"] ?? 0, "kills", datastruct.stats["kills"] ?? 0, "furthest_kill", datastruct.stats["furthest_kill"] ?? 0, "kill_assists", datastruct.stats["kill_assists"] ?? 0, "debuff_kills", datastruct.stats["debuff_kills"] ?? 0, "debuff_assists", datastruct.stats["debuff_assists"] ?? 0, "buff_kills", datastruct.stats["buff_kills"] ?? 0, "buff_assists", datastruct.stats["buff_assists"] ?? 0, "killed_by", datastruct.stats["killed_by"] ?? 0, "killed_while_debuffed_by", datastruct.stats["killed_while_debuffed_by"] ?? 0, "killed_by_player_buffed_by", datastruct.stats["killed_by_player_buffed_by"] ?? 0, "eliminations", datastruct.stats["eliminations"] ?? 0, "kill_streak_destructions", datastruct.stats["kill_streak_destructions"] ?? 0, "most_equipment_destructions_per_use", datastruct.stats["most_equipment_destructions_per_use"] ?? 0, "equipment_steals", datastruct.stats["equipment_steals"] ?? 0, "equipment_destructions", datastruct.stats["equipment_destructions"] ?? 0, "equipment_destroyed_by", datastruct.stats["equipment_destroyed_by"] ?? 0, "special_hits", datastruct.stats["special_hits"] ?? 0, "shots", datastruct.stats["shots"] ?? 0, "most_restocks_per_use", datastruct.stats["most_restocks_per_use"] ?? 0, "restocks", datastruct.stats["restocks"] ?? 0, "objective_captures", datastruct.stats["objective_captures"] ?? 0, "damage", datastruct.stats["damage"] ?? 0, "attachments", datastruct.weaponobj.attachments, "weapon_unique_session_event_id", player.pers["telemetry"].var_6ac2c6490dd67adc ?? 0]);

  if(isDefined(player.pers["telemetry"].player_field_upgrade_stats_count) && var_da6175121f0769cb) {
    player.pers["telemetry"].player_field_upgrade_stats_count++;
  }
}

function function_5a6d4232d59c729a(player, datastruct) {
  issuper = weapon::issuperweapon(datastruct.weaponobj);
  isequipment = equipment_mp::function_65ff545a795c7f55(datastruct.weaponobj);
  var_aff0b87889329d98 = !(issuper || isequipment);

  if(getdvarint(@ "hash_3f7dbd03a63a2aa", 0) == 1 && weapon::function_707f7162a89aa0e0(datastruct.weapon) || game_utility::getgametype() == "dmz") {
    return;
  }

  if(isenumvaluevalid("common", "LoadoutWeapon", datastruct.weapon)) {
    startingweaponxp = player getplayerdata(level.loadoutsgroup, "squadMembers", "weapon_xp", datastruct.weapon) ?? 0;
    startweaponrank = weaponrank::getweaponrankforxp(datastruct.weapon, startingweaponxp) ?? 0;
  } else {
    startingweaponxp = 0;
    startweaponrank = 0;
  }

  var_8edc9a62a3d273e8 = 0;
  blueprintid = 0;
  blueprintname = "";
  isplayertuned = 0;
  camoidequipped = "none";
  weaponroot = weapon::function_170e300815e9c1a2(datastruct.weaponobj);

  if(isDefined(datastruct.weaponobj)) {
    if(isDefined(datastruct.weaponobj.camo)) {
      camoidequipped = datastruct.weaponobj.camo;
    }

    if(isDefined(datastruct.weaponobj.var_32fd4fb74b0a0502)) {
      if(datastruct.weaponobj.var_32fd4fb74b0a0502.size > 0) {
        isplayertuned = 1;
      }
    }

    if(isDefined(datastruct.weaponobj.weaponblueprint)) {
      var_8edc9a62a3d273e8 = 1;
      blueprintid = datastruct.weaponobj.weaponblueprint.lootid;
      blueprintname = weaponroot + "|" + datastruct.weaponobj.variantid;
    }
  }

  weaponattachmentsetup = [];
  maxprimaryattachments = weapon::getmaxprimaryattachments(player class::function_facf39de1a82731a());

  for(attachmentindex = 0; attachmentindex < maxprimaryattachments; attachmentindex++) {
    weaponattachmentsetup[attachmentindex] = "";

    if(isDefined(datastruct.weaponobj)) {
      if(isDefined(datastruct.weaponobj.attachments[attachmentindex])) {
        weaponattachmentsetup[attachmentindex] = datastruct.weaponobj.attachments[attachmentindex];
      }
    }
  }

  endweaponrank = 0;

  if(isDefined(datastruct.stats["xp_earned"])) {
    if(isenumvaluevalid("common", "LoadoutWeapon", datastruct.weapon)) {
      startingweaponxp = player getplayerdata(level.loadoutsgroup, "squadMembers", "weapon_xp", datastruct.weapon);
      weaponearnedxp = datastruct.stats["xp_earned"];
      var_8150cdce13ac31b = startingweaponxp + weaponearnedxp;
      endweaponrank = weaponrank::getweaponrankforxp(datastruct.weapon, var_8150cdce13ac31b);
    }

    if(!isDefined(endweaponrank)) {
      endweaponrank = 0;
    }
  }

  primaryampdata = [];
  secondaryampdata = [];

  if(isDefined(self.primaryweapons)) {
    if(isDefined(self.primaryweapons[0])) {
      primaryampdata = function_56db95c628b43903(self.primaryweapons[0]);
    }

    if(isDefined(self.primaryweapons[1])) {
      secondaryampdata = function_56db95c628b43903(self.primaryweapons[1]);
    }
  }

  weaponclass = getscriptbundlefieldvalue(hashcat(%"weapondata:", weaponroot), #"classdata") ?? datastruct.weaponobj.classname ?? "";
  tuningdata = function_fa62c051bd819627(datastruct.weaponobj);
  is_ranked = level.leagueplaymatch || level.var_309e3d9dac389de6;
  prestige_level = player player_progression_achievements::getprestige();
  var_da6175121f0769cb = 0;

  if(function_97de808fe549b3b7()) {
    var_da6175121f0769cb = player function_ad05aed95a44741e(7944230297536451712, [88: player.pers["wallbangs"], 87: secondaryampdata, 86: primaryampdata, 85: player.pers["telemetry"].var_6ac2c6490dd67adc ?? 0, 84: endweaponrank, 83: startweaponrank, 82: datastruct.isdualwielding, 81: weaponattachmentsetup[4], 80: weaponattachmentsetup[3], 79: weaponattachmentsetup[2], 78: weaponattachmentsetup[1], 77: weaponattachmentsetup[0], 76: camoidequipped, 75: isplayertuned, 74: blueprintname, 73: blueprintid, 72: var_8edc9a62a3d273e8, 71: function_309bfd2186e3eab3(datastruct.weaponobj), 70: tuningdata.tv_extra, 69: tuningdata.tv_trigger, 68: tuningdata.tv_rear_grip, 67: tuningdata.tv_muzzle, 66: tuningdata.tv_modifier, 65: tuningdata.tv_underbarrel, 64: tuningdata.tv_optic, 63: tuningdata.tv_magazine, 62: tuningdata.tv_back_piece, 61: tuningdata.tv_front_piece, 60: tuningdata.tv_receiver, 59: tuningdata.lid_extra, 58: tuningdata.lid_trigger, 57: tuningdata.lid_rear_grip, 56: tuningdata.lid_muzzle, 55: tuningdata.lid_modifier, 54: tuningdata.lid_underbarrel, 53: tuningdata.lid_optic, 52: tuningdata.lid_magazine, 51: tuningdata.lid_back_piece, 50: tuningdata.lid_front_piece, 49: tuningdata.lid_receiver, 48: tuningdata.weapon_extra, 47: tuningdata.weapon_trigger, 46: tuningdata.weapon_rear_grip, 45: tuningdata.weapon_muzzle, tuningdata.weapon_modifier, 43: tuningdata.weapon_underbarrel, 42: tuningdata.weapon_optic, 41: tuningdata.weapon_magazine, 40: tuningdata.weapon_back_piece, 39: tuningdata.weapon_front_piece, 38: tuningdata.weapon_receiver, 37: datastruct.stats["player_damage"] ?? 0, 36: datastruct.stats["ai_damage"] ?? 0, 35: datastruct.stats["damage"] ?? 0, 34: float(datastruct.stats["timeUsed"] ?? 0) / 1000, 33: datastruct.stats["shots"] ?? 0, 32: datastruct.stats["player_ads_kills"] ?? 0, 31: datastruct.stats["ai_ads_kills"] ?? 0, 30: datastruct.stats["ads_kills"] ?? 0, 29: datastruct.stats["ai_agent_kills"] ?? 0, 92: datastruct.stats["equipment_destructions"] ?? 0, 28: datastruct.stats["kill_streak_destructions"] ?? 0, 27: datastruct.stats["eliminations"] ?? 0, 26: datastruct.stats["killed_by"] ?? 0, 25: datastruct.stats["furthest_kill"] ?? 0, 24: datastruct.stats["kills"] ?? 0, 23: datastruct.stats["special_hits"] ?? 0, 22: datastruct.stats["player_hits"] ?? 0, 21: datastruct.stats["ai_hits"] ?? 0, 20: datastruct.stats["hits"] ?? 0, 19: datastruct.stats["player_headshots"] ?? 0, 18: datastruct.stats["ai_headshots"] ?? 0, 17: datastruct.stats["headshots"] ?? 0, 16: datastruct.stats["player_deaths"] ?? 0, 15: datastruct.stats["ai_deaths"] ?? 0, 14: datastruct.stats["deaths"] ?? 0, 13: datastruct.stats["xp_earned"] ?? 0, 91: prestige_level, 89: is_ranked, 90: getdvarint(@ "current_season", -1), 12: startingweaponxp, 11: datastruct.ispickedup, 10: datastruct.loadoutindex, 9: datastruct.weaponattachments, 8: datastruct.variantid, 7: var_aff0b87889329d98, 6: weaponclass, 5: datastruct.weaponobj.basename ?? "", 4: datastruct.weapon]);
  } else {
    var_da6175121f0769cb = player dlog_recordplayerevent("dlog_event_mp_player_weapon_stats", ["weapon", datastruct.weapon, "weapon_basename", datastruct.weaponobj.basename ?? "", "weapon_class", weaponclass, "is_weapon_only", var_aff0b87889329d98, "variant_id", datastruct.variantid, "attachments", datastruct.weaponattachments, "loadout_index", datastruct.loadoutindex, "is_picked_up", datastruct.ispickedup, "starting_weapon_xp", startingweaponxp, "current_season", getdvarint(@ "current_season", -1), "is_ranked", is_ranked, "prestige_level", prestige_level, "xp_earned", datastruct.stats["xp_earned"] ?? 0, "deaths", datastruct.stats["deaths"] ?? 0, "ai_deaths", datastruct.stats["ai_deaths"] ?? 0, "player_deaths", datastruct.stats["player_deaths"] ?? 0, "headshots", datastruct.stats["headshots"] ?? 0, "ai_headshots", datastruct.stats["ai_headshots"] ?? 0, "player_headshots", datastruct.stats["player_headshots"] ?? 0, "hits", datastruct.stats["hits"] ?? 0, "ai_hits", datastruct.stats["ai_hits"] ?? 0, "player_hits", datastruct.stats["player_hits"] ?? 0, "special_hits", datastruct.stats["special_hits"] ?? 0, "kills", datastruct.stats["kills"] ?? 0, "furthest_kill", datastruct.stats["furthest_kill"] ?? 0, "killed_by", datastruct.stats["killed_by"] ?? 0, "eliminations", datastruct.stats["eliminations"] ?? 0, "kill_streak_destructions", datastruct.stats["kill_streak_destructions"] ?? 0, "equipment_destructions", datastruct.stats["equipment_destructions"] ?? 0, "ai_agent_kills", datastruct.stats["ai_agent_kills"] ?? 0, "ads_kills", datastruct.stats["ads_kills"] ?? 0, "ai_ads_kills", datastruct.stats["ai_ads_kills"] ?? 0, "player_ads_kills", datastruct.stats["player_ads_kills"] ?? 0, "shots", datastruct.stats["shots"] ?? 0, "time_used_s", float(datastruct.stats["timeUsed"] ?? 0) / 1000, "damage", datastruct.stats["damage"] ?? 0, "ai_damage", datastruct.stats["ai_damage"] ?? 0, "player_damage", datastruct.stats["player_damage"] ?? 0, "weapon_receiver", tuningdata.weapon_receiver, "weapon_front_piece", tuningdata.weapon_front_piece, "weapon_back_piece", tuningdata.weapon_back_piece, "weapon_magazine", tuningdata.weapon_magazine, "weapon_optic", tuningdata.weapon_optic, "weapon_underbarrel", tuningdata.weapon_underbarrel, "weapon_modifier", tuningdata.weapon_modifier, "weapon_muzzle", tuningdata.weapon_muzzle, "weapon_rear_grip", tuningdata.weapon_rear_grip, "weapon_trigger", tuningdata.weapon_trigger, "weapon_extra", tuningdata.weapon_extra, "lid_receiver", tuningdata.lid_receiver, "lid_front_piece", tuningdata.lid_front_piece, "lid_back_piece", tuningdata.lid_back_piece, "lid_magazine", tuningdata.lid_magazine, "lid_optic", tuningdata.lid_optic, "lid_underbarrel", tuningdata.lid_underbarrel, "lid_modifier", tuningdata.lid_modifier, "lid_muzzle", tuningdata.lid_muzzle, "lid_rear_grip", tuningdata.lid_rear_grip, "lid_trigger", tuningdata.lid_trigger, "lid_extra", tuningdata.lid_extra, "tv_receiver", tuningdata.tv_receiver, "tv_front_piece", tuningdata.tv_front_piece, "tv_back_piece", tuningdata.tv_back_piece, "tv_magazine", tuningdata.tv_magazine, "tv_optic", tuningdata.tv_optic, "tv_underbarrel", tuningdata.tv_underbarrel, "tv_modifier", tuningdata.tv_modifier, "tv_muzzle", tuningdata.tv_muzzle, "tv_rear_grip", tuningdata.tv_rear_grip, "tv_trigger", tuningdata.tv_trigger, "tv_extra", tuningdata.tv_extra, "weapon_lootid", function_309bfd2186e3eab3(datastruct.weaponobj), "is_a_blueprint_weapon", var_8edc9a62a3d273e8, "blueprint_id", blueprintid, "blueprint_name", blueprintname, "is_player_tuned", isplayertuned, "camo_equipped_id", camoidequipped, "weapon_setup_attachment_0", weaponattachmentsetup[0], "weapon_setup_attachment_1", weaponattachmentsetup[1], "weapon_setup_attachment_2", weaponattachmentsetup[2], "weapon_setup_attachment_3", weaponattachmentsetup[3], "weapon_setup_attachment_4", weaponattachmentsetup[4], "is_dual_wielding", datastruct.isdualwielding, "weapon_rank_start", startweaponrank, "weapon_rank_end", endweaponrank, "weapon_unique_session_event_id", player.pers["telemetry"].var_6ac2c6490dd67adc ?? 0, "primary_amp_data", primaryampdata, "secondary_amp_data", secondaryampdata, "wall_bangs", player.pers["wallbangs"]]);
  }

  if(isDefined(player.pers["telemetry"].player_weapon_stats_count) && var_da6175121f0769cb) {
    player.pers["telemetry"].player_weapon_stats_count++;
  }
}

function function_10d474f4cbf6b69a(player, datastruct) {
  if(game_utility::getgametype() != "ob" && game_utility::getgametype() != "ob_rift_run") {
    return;
  }

  player dlog_recordplayerevent("dlog_event_ob_player_weapon_stats", ["weapon", datastruct.weapon, "weapon_normal_zombie_kills", datastruct.stats["weapon_normal_zombie_kills"] ?? 0, "weapon_special_zombie_kills", datastruct.stats["weapon_special_zombie_kills"] ?? 0, "weapon_elite_zombie_kills", datastruct.stats["weapon_elite_zombie_kills"] ?? 0, "weapon_boss_zombie_kills", datastruct.stats["weapon_boss_zombie_kills"] ?? 0, "weapon_pack_a_punch_kills", datastruct.stats["weapon_pack_a_punch_kills"] ?? 0, "weapon_critical_kills", datastruct.stats["weapon_critical_kills"] ?? 0, "weapon_soldier_kills", datastruct.stats["weapon_soldier_kills"] ?? 0, "weapon_white_rarity_kills", datastruct.stats["weapon_white_rarity_kills"] ?? 0, "weapon_green_rarity_kills", datastruct.stats["weapon_green_rarity_kills"] ?? 0, "weapon_blue_rarity_kills", datastruct.stats["weapon_blue_rarity_kills"] ?? 0, "weapon_orange_rarity_kills", datastruct.stats["weapon_orange_rarity_kills"] ?? 0, "weapon_purple_rarity_kills", datastruct.stats["weapon_purple_rarity_kills"] ?? 0, "weapon_unique_session_event_id", player.pers["telemetry"].var_6ac2c6490dd67adc ?? 0]);
}

function function_fa62c051bd819627(weapon) {
  data = spawnStruct();
  data.weapon_receiver = "";
  data.lid_receiver = 0;
  data.tv_receiver = [0, 0];
  data.weapon_front_piece = "";
  data.lid_front_piece = 0;
  data.tv_front_piece = [0, 0];
  data.weapon_back_piece = "";
  data.lid_back_piece = 0;
  data.tv_back_piece = [0, 0];
  data.weapon_magazine = "";
  data.lid_magazine = 0;
  data.tv_magazine = [0, 0];
  data.weapon_optic = "";
  data.lid_optic = 0;
  data.tv_optic = [0, 0];
  data.weapon_underbarrel = "";
  data.lid_underbarrel = 0;
  data.tv_underbarrel = [0, 0];
  data.weapon_modifier = "";
  data.lid_modifier = 0;
  data.tv_modifier = [0, 0];
  data.weapon_muzzle = "";
  data.lid_muzzle = 0;
  data.tv_muzzle = [0, 0];
  data.weapon_rear_grip = "";
  data.lid_rear_grip = 0;
  data.tv_rear_grip = [0, 0];
  data.weapon_trigger = "";
  data.lid_trigger = 0;
  data.tv_trigger = [0, 0];
  data.weapon_extra = "";
  data.lid_extra = 0;
  data.tv_extra = [0, 0];

  if(!isDefined(weapon)) {
    return data;
  }

  basename = weapon.basename;
  var_32fd4fb74b0a0502 = weapon.var_32fd4fb74b0a0502;
  receiver = weapon.receiver;

  if(isDefined(receiver)) {
    data.weapon_receiver = receiver;
    data.lid_receiver = weapon::getattachmentlootid(basename, receiver);
    var_82f891a34a3c2f3d = var_32fd4fb74b0a0502[receiver];

    if(isDefined(var_82f891a34a3c2f3d)) {
      var_3ae47920d5874622 = var_82f891a34a3c2f3d[0];

      if(!isDefined(var_3ae47920d5874622) || !isfloat(var_3ae47920d5874622)) {
        assert("<dev string:x2ee>");
        data.tv_receiver[0] = -1e+06;
      } else {
        data.tv_receiver[0] = var_3ae47920d5874622;
      }

      var_3ae47920d5874622 = var_82f891a34a3c2f3d[1];

      if(!isDefined(var_3ae47920d5874622) || !isfloat(var_3ae47920d5874622)) {
        assert("<dev string:x2ee>");
        data.tv_receiver[1] = -1e+06;
      } else {
        data.tv_receiver[1] = var_3ae47920d5874622;
      }
    }
  }

  frontpiece = weapon.frontpiece;

  if(isDefined(frontpiece)) {
    data.weapon_front_piece = frontpiece;
    data.lid_front_piece = weapon::getattachmentlootid(basename, frontpiece);
    var_82f891a34a3c2f3d = var_32fd4fb74b0a0502[frontpiece];

    if(isDefined(var_82f891a34a3c2f3d)) {
      var_3ae47920d5874622 = var_82f891a34a3c2f3d[0];

      if(!isDefined(var_3ae47920d5874622) || !isfloat(var_3ae47920d5874622)) {
        assert("<dev string:x2ee>");
        data.tv_front_piece[0] = -1e+06;
      } else {
        data.tv_front_piece[0] = var_3ae47920d5874622;
      }

      var_3ae47920d5874622 = var_82f891a34a3c2f3d[1];

      if(!isDefined(var_3ae47920d5874622) || !isfloat(var_3ae47920d5874622)) {
        assert("<dev string:x2ee>");
        data.tv_front_piece[1] = -1e+06;
      } else {
        data.tv_front_piece[1] = var_3ae47920d5874622;
      }
    }
  }

  backpiece = weapon.backpiece;

  if(isDefined(backpiece)) {
    data.weapon_back_piece = backpiece;
    data.lid_back_piece = weapon::getattachmentlootid(basename, backpiece);
    var_82f891a34a3c2f3d = var_32fd4fb74b0a0502[backpiece];

    if(isDefined(var_82f891a34a3c2f3d)) {
      var_3ae47920d5874622 = var_82f891a34a3c2f3d[0];

      if(!isDefined(var_3ae47920d5874622) || !isfloat(var_3ae47920d5874622)) {
        assert("<dev string:x2ee>");
        data.tv_back_piece[0] = -1e+06;
      } else {
        data.tv_back_piece[0] = var_3ae47920d5874622;
      }

      var_3ae47920d5874622 = var_82f891a34a3c2f3d[1];

      if(!isDefined(var_3ae47920d5874622) || !isfloat(var_3ae47920d5874622)) {
        assert("<dev string:x2ee>");
        data.tv_back_piece[1] = -1e+06;
      } else {
        data.tv_back_piece[1] = var_3ae47920d5874622;
      }
    }
  }

  magazine = weapon.magazine;

  if(isDefined(magazine)) {
    data.weapon_magazine = magazine;
    data.lid_magazine = weapon::getattachmentlootid(basename, magazine);
    var_82f891a34a3c2f3d = var_32fd4fb74b0a0502[magazine];

    if(isDefined(var_82f891a34a3c2f3d)) {
      var_3ae47920d5874622 = var_82f891a34a3c2f3d[0];

      if(!isDefined(var_3ae47920d5874622) || !isfloat(var_3ae47920d5874622)) {
        assert("<dev string:x2ee>");
        data.tv_magazine[0] = -1e+06;
      } else {
        data.tv_magazine[0] = var_3ae47920d5874622;
      }

      var_3ae47920d5874622 = var_82f891a34a3c2f3d[1];

      if(!isDefined(var_3ae47920d5874622) || !isfloat(var_3ae47920d5874622)) {
        assert("<dev string:x2ee>");
        data.tv_magazine[1] = -1e+06;
      } else {
        data.tv_magazine[1] = var_3ae47920d5874622;
      }
    }
  }

  scope = weapon.scope;

  if(isDefined(scope)) {
    data.weapon_optic = scope;
    data.lid_optic = weapon::getattachmentlootid(basename, scope);
    var_82f891a34a3c2f3d = var_32fd4fb74b0a0502[scope];

    if(isDefined(var_82f891a34a3c2f3d)) {
      var_3ae47920d5874622 = var_82f891a34a3c2f3d[0];

      if(!isDefined(var_3ae47920d5874622) || !isfloat(var_3ae47920d5874622)) {
        assert("<dev string:x2ee>");
        data.tv_optic[0] = -1e+06;
      } else {
        data.tv_optic[0] = var_3ae47920d5874622;
      }

      var_3ae47920d5874622 = var_82f891a34a3c2f3d[1];

      if(!isDefined(var_3ae47920d5874622) || !isfloat(var_3ae47920d5874622)) {
        assert("<dev string:x2ee>");
        data.tv_optic[1] = -1e+06;
      } else {
        data.tv_optic[1] = var_3ae47920d5874622;
      }
    }
  }

  underbarrel = weapon.underbarrel;

  if(isDefined(underbarrel)) {
    data.weapon_underbarrel = underbarrel;
    data.lid_underbarrel = weapon::getattachmentlootid(basename, underbarrel);
    var_82f891a34a3c2f3d = var_32fd4fb74b0a0502[underbarrel];

    if(isDefined(var_82f891a34a3c2f3d)) {
      var_3ae47920d5874622 = var_82f891a34a3c2f3d[0];

      if(!isDefined(var_3ae47920d5874622) || !isfloat(var_3ae47920d5874622)) {
        assert("<dev string:x2ee>");
        data.tv_underbarrel[0] = -1e+06;
      } else {
        data.tv_underbarrel[0] = var_3ae47920d5874622;
      }

      var_3ae47920d5874622 = var_82f891a34a3c2f3d[1];

      if(!isDefined(var_3ae47920d5874622) || !isfloat(var_3ae47920d5874622)) {
        assert("<dev string:x2ee>");
        data.tv_underbarrel[1] = -1e+06;
      } else {
        data.tv_underbarrel[1] = var_3ae47920d5874622;
      }
    }
  }

  modifier = weapon.modifier;

  if(isDefined(modifier)) {
    data.weapon_modifier = modifier;
    data.lid_modifier = weapon::getattachmentlootid(basename, modifier);
    var_82f891a34a3c2f3d = var_32fd4fb74b0a0502[modifier];

    if(isDefined(var_82f891a34a3c2f3d)) {
      var_3ae47920d5874622 = var_82f891a34a3c2f3d[0];

      if(!isDefined(var_3ae47920d5874622) || !isfloat(var_3ae47920d5874622)) {
        assert("<dev string:x2ee>");
        data.tv_modifier[0] = -1e+06;
      } else {
        data.tv_modifier[0] = var_3ae47920d5874622;
      }

      var_3ae47920d5874622 = var_82f891a34a3c2f3d[1];

      if(!isDefined(var_3ae47920d5874622) || !isfloat(var_3ae47920d5874622)) {
        assert("<dev string:x2ee>");
        data.tv_modifier[1] = -1e+06;
      } else {
        data.tv_modifier[1] = var_3ae47920d5874622;
      }
    }
  }

  muzzle = weapon.muzzle;

  if(isDefined(muzzle)) {
    data.weapon_muzzle = muzzle;
    data.lid_muzzle = weapon::getattachmentlootid(basename, muzzle);
    var_82f891a34a3c2f3d = var_32fd4fb74b0a0502[muzzle];

    if(isDefined(var_82f891a34a3c2f3d)) {
      var_3ae47920d5874622 = var_82f891a34a3c2f3d[0];

      if(!isDefined(var_3ae47920d5874622) || !isfloat(var_3ae47920d5874622)) {
        assert("<dev string:x2ee>");
        data.tv_muzzle[0] = -1e+06;
      } else {
        data.tv_muzzle[0] = var_3ae47920d5874622;
      }

      var_3ae47920d5874622 = var_82f891a34a3c2f3d[1];

      if(!isDefined(var_3ae47920d5874622) || !isfloat(var_3ae47920d5874622)) {
        assert("<dev string:x2ee>");
        data.tv_muzzle[1] = -1e+06;
      } else {
        data.tv_muzzle[1] = var_3ae47920d5874622;
      }
    }
  }

  reargrip = weapon.reargrip;

  if(isDefined(reargrip)) {
    data.weapon_rear_grip = reargrip;
    data.lid_rear_grip = weapon::getattachmentlootid(basename, reargrip);
    var_82f891a34a3c2f3d = var_32fd4fb74b0a0502[reargrip];

    if(isDefined(var_82f891a34a3c2f3d)) {
      var_3ae47920d5874622 = var_82f891a34a3c2f3d[0];

      if(!isDefined(var_3ae47920d5874622) || !isfloat(var_3ae47920d5874622)) {
        assert("<dev string:x2ee>");
        data.tv_reargrip[0] = -1e+06;
      } else {
        data.tv_reargrip[0] = var_3ae47920d5874622;
      }

      var_3ae47920d5874622 = var_82f891a34a3c2f3d[1];

      if(!isDefined(var_3ae47920d5874622) || !isfloat(var_3ae47920d5874622)) {
        assert("<dev string:x2ee>");
        data.tv_reargrip[1] = -1e+06;
      } else {
        data.tv_reargrip[1] = var_3ae47920d5874622;
      }
    }
  }

  trigger = weapon.trigger;

  if(isDefined(trigger)) {
    data.weapon_trigger = trigger;
    data.lid_trigger = weapon::getattachmentlootid(basename, trigger);

    if(isDefined(var_32fd4fb74b0a0502[trigger])) {
      var_3ae47920d5874622 = var_82f891a34a3c2f3d[0];

      if(!isDefined(var_3ae47920d5874622) || !isfloat(var_3ae47920d5874622)) {
        assert("<dev string:x2ee>");
        data.tv_trigger[0] = -1e+06;
      } else {
        data.tv_trigger[0] = var_3ae47920d5874622;
      }

      var_3ae47920d5874622 = var_82f891a34a3c2f3d[1];

      if(!isDefined(var_3ae47920d5874622) || !isfloat(var_3ae47920d5874622)) {
        assert("<dev string:x2ee>");
        data.tv_trigger[1] = -1e+06;
      } else {
        data.tv_trigger[1] = var_3ae47920d5874622;
      }
    }
  }

  extra = weapon.extra;

  if(isDefined(extra)) {
    data.weapon_extra = extra;
    data.lid_extra = weapon::getattachmentlootid(basename, extra);
    var_82f891a34a3c2f3d = var_32fd4fb74b0a0502[extra];

    if(isDefined(var_82f891a34a3c2f3d)) {
      var_3ae47920d5874622 = var_82f891a34a3c2f3d[0];

      if(!isDefined(var_3ae47920d5874622) || !isfloat(var_3ae47920d5874622)) {
        assert("<dev string:x2ee>");
        data.tv_extra[0] = -1e+06;
      } else {
        data.tv_extra[0] = var_3ae47920d5874622;
      }

      var_3ae47920d5874622 = var_82f891a34a3c2f3d[1];

      if(!isDefined(var_3ae47920d5874622) || !isfloat(var_3ae47920d5874622)) {
        assert("<dev string:x2ee>");
        data.tv_extra[1] = -1e+06;
      } else {
        data.tv_extra[1] = var_3ae47920d5874622;
      }
    }
  }

  return data;
}

function private update_weapon_stats(data) {
  if(isDefined(data.incvalue)) {
    assertmsg("<dev string:x35a>");
    telemetry::function_6367d060fde50007(data, data.statname, data.incvalue);
  }

  currenttime = telemetry_utils::function_7f67db3f792cdc72(data.stattime ?? gettime());

  if(isnullweapon(data.weaponobj)) {
    assertmsg("<dev string:x3b5>");
    return;
  }

  if(currenttime <= 0 && (!isDefined(self.loadoutindex) || self.loadoutindex == -1)) {
    return;
  }

  weaponstats = self.pers["weaponStats"];

  if(!isDefined(weaponstats)) {
    return;
  }

  weaponbasename = data.weaponobj.basename;

  if(weapon::iskillstreakweaponname(weaponbasename) || vehicle::isvehicleweaponname(weaponbasename) || weapon::isfistsonly(data.weaponobj)) {
    return;
  }

  var_a836626b3eb16832 = data.fullweaponname;

  if(!isDefined(weaponstats[var_a836626b3eb16832])) {
    var_e6f236e7660502a6 = getdvarint(@ "hash_817f686503ccdecf", 15);

    if(weaponstats.size >= var_e6f236e7660502a6) {
      thread function_abf3fae8f87a753f(self, level.gametypebundle.var_10e7927ff3023cf8);
      self.pers["weaponStats"] = [];
    }

    var_9499c7cbd4b3f5d1 = self isdualwielding() == 1;

    if(isDefined(self) && isDefined(data)) {
      if(isDefined(data.weaponobj)) {
        var_9499c7cbd4b3f5d1 = self function_1ea59633649ae3dd(data.weaponobj);
      } else if(isDefined(data.fullweaponname)) {
        var_9499c7cbd4b3f5d1 = self function_1ea59633649ae3dd(data.fullweaponname);
      }
    }

    var_298ce6d21dbc7049 = telemetry_utils::is_valid_client(self) ? weapon::ispickedupweapon(data.weaponobj) : 0;
    newweaponattachments = data.fullweaponname == "agent_mp" ? [] : weapon::attachmentsfilterforstats(getweaponattachments(data.fullweaponname), data.fullweaponname);
    newloadoutindex = isDefined(self.loadoutindex) && !var_298ce6d21dbc7049 ? self.loadoutindex : -1;
    self.pers["weaponStats"][var_a836626b3eb16832] = {
      #isdualwielding: var_9499c7cbd4b3f5d1, #variantid: data.variantid ?? -1, #weaponobj: data.weaponobj, #ispickedup: var_298ce6d21dbc7049, #loadoutindex: newloadoutindex, #weaponattachments: newweaponattachments, #weapon: data.weaponname, #stats: []
    };
  }

  var_a82cecb4f86a7d08 = self.pers["weaponStats"][var_a836626b3eb16832];
  telemetry::function_25f6c2a46443f597(data, var_a82cecb4f86a7d08);

  foreach(var_be0054118abf63e5 in data.var_9a1c789422e802e2) {
    switch (var_be0054118abf63e5.name) {
      case #"hash_1f658b3efcf092d2":
        self.pers["telemetry"].shots = self.pers["telemetry"].shots + var_be0054118abf63e5.value;
        break;
      case #"hash_7b99e54a94aa5fb":
        self.pers["telemetry"].hits = self.pers["telemetry"].hits + var_be0054118abf63e5.value;
        break;
    }
  }
}

function function_d9afb0406ae935cb(data) {
  eventtime = gettime();
  function_ea796f5a715af435();
  player = data.player;

  if(!isDefined(player)) {
    return;
  }

  if(namespace_e4660467b9c59405::isgameparticipant(player) == 0) {
    assertmsg("<dev string:x427>" + data.player.code_classname);
    return;
  }

  if(!telemetry_utils::is_valid_client(player)) {
    return;
  }

  if(isbot(player) || istestclient(player) || isai(player)) {
    return;
  }

  timefrommatchstart = telemetry_utils::function_7f67db3f792cdc72(eventtime);
  scoreevent = data.scoreevent;

  if(isxhash(scoreevent)) {
    scoreevent = getxhashhexname(scoreevent);
  }

  var_da6175121f0769cb = player dlog_recordplayerevent("dlog_event_mp_player_score_event", ["time_from_match_start_ms", timefrommatchstart, "score_event", scoreevent, "points", data.points ?? 0]);

  if(isDefined(player.pers["telemetry"].player_score_event_count) && var_da6175121f0769cb) {
    player.pers["telemetry"].player_score_event_count++;
  }
}

function on_reload_cancel(data) {
  player = data.player;
  cancelreason = data.cancelreason;
  reloadtimestart = data.reloadcanceltime;
  var_46d8c510a04d7126 = player function_c9980b59cc6aa434();

  if(!var_46d8c510a04d7126) {
    return;
  }

  if(!telemetry_utils::is_valid_client(player)) {
    return;
  }

  if(isbot(player) || istestclient(player) || isai(player)) {
    return;
  }

  if(!isDefined(cancelreason)) {
    cancelreason = "DEFAULT";
  }

  player dlog_recordplayerevent("dlog_event_reload_cancel_reason", ["reload_cancel_time", reloadtimestart, "reload_canceled", 1, "reload_cancel_type", cancelreason]);
}

function on_game_event(data) {
  player = undefined;
  lifeindex = -1;

  if(isDefined(data.player) && telemetry_utils::is_valid_client(data.player) && namespace_e4660467b9c59405::isgameparticipant(data.player)) {
    player = data.player;

    if(isDefined(data.player.pers["telemetry"].life.life_index)) {
      lifeindex = data.player.pers["telemetry"].life.life_index;
    }
  }

  timefrommatchstart = telemetry_utils::function_7f67db3f792cdc72(gettime());
  dlog_recordevent("dlog_event_mp_game_event", ["client", player, "event_name", getxhash(data.eventname), "time_from_match_start_ms", timefrommatchstart, "player_life_index", lifeindex, "pos_x", data.position[0] ?? 0, "pos_y", data.position[1] ?? 0, "pos_z", data.position[2] ?? 0, "extra_info_0", data.extra_info_0 ?? #"", "extra_info_1", data.extra_info_1 ?? #"", "extra_info_2", data.extra_info_2 ?? #""]);

  if(isDefined(game["telemetry"].game_event_count)) {
    game["telemetry"].game_event_count++;
  }
}

function private function_78e1d7de16e82d4c(mainreason, specificreason) {
  var_2ded7f49b3d6d1d5 = [];
  var_2ded7f49b3d6d1d5["armor_plate_done"] = "NONE";
  var_2ded7f49b3d6d1d5["death"] = "DEATH";
  var_2ded7f49b3d6d1d5["mantle_start"] = "MANTLE_STARTED";
  var_2ded7f49b3d6d1d5["last_stand_enter"] = "LAST_STAND_STARTED";
  var_2ded7f49b3d6d1d5["scr_change_swim_state"] = "SWIM_STATE_CHANGED";
  var_2ded7f49b3d6d1d5["special_weapon_fired"] = "SPECIAL_WEAPON_FIRED";
  var_2ded7f49b3d6d1d5["try_armor_cancel"] = [];
  var_2ded7f49b3d6d1d5["try_armor_cancel"]["damage_received"] = "DAMAGE_RECEIVED";
  var_2ded7f49b3d6d1d5["try_armor_cancel"]["parachuting"] = "PARACHUTING";
  var_2ded7f49b3d6d1d5["try_armor_cancel"]["last_stand_reviver_start"] = "LAST_STAND_REVIVER_STARTED";
  var_2ded7f49b3d6d1d5["try_armor_cancel"]["armory_kiosk_used"] = "ARMORY_KIOSK_USED";
  var_2ded7f49b3d6d1d5["try_armor_cancel"]["interrogation_interrogator_start"] = "INTERROGATION_INTERROGATOR_STARTED";
  var_2ded7f49b3d6d1d5["try_armor_cancel"]["vehicle_enter"] = "VEHICLE_ENTER";
  var_2ded7f49b3d6d1d5["try_armor_cancel"]["game_end"] = "GAME_END";
  var_2ded7f49b3d6d1d5["try_armor_cancel"]["all_armor_plates_dropped"] = "ALL_ARMOR_PLATES_DROPPED";
  var_2ded7f49b3d6d1d5["try_armor_cancel"]["loadout_open"] = "LOADOUT_OPEN";
  var_2ded7f49b3d6d1d5["try_armor_cancel"]["ladder_used"] = "LADDER_USED";
  var_2ded7f49b3d6d1d5["try_armor_cancel"]["player_switched_weapon"] = "PLAYER_SWITCHED_WEAPON";
  var_2ded7f49b3d6d1d5["try_armor_cancel"]["player_switched_to_grenade"] = "PLAYER_SWITCHED_TO_GRENADE";
  var_2ded7f49b3d6d1d5["try_armor_cancel"]["player_interaction"] = "PLAYER_DIRECT_ACTION";
  var_2ded7f49b3d6d1d5["try_armor_cancel"]["armor_unselected"] = "OTHER_ARMOR_UNSELECTED";
  var_a5aabadb3d0a6d4a = var_2ded7f49b3d6d1d5[mainreason];

  if(isarray(var_a5aabadb3d0a6d4a)) {
    var_a5aabadb3d0a6d4a = var_2ded7f49b3d6d1d5[mainreason][specificreason];
  }

  if(!isDefined(var_a5aabadb3d0a6d4a)) {
    var_a5aabadb3d0a6d4a = "OTHER";
  }

  return var_a5aabadb3d0a6d4a;
}

function on_player_armor_auto_apply(data) {
  if(!telemetry_utils::is_valid_client(data.player)) {
    return;
  }

  data.player dlog_recordplayerevent("dlog_event_player_armor_auto_equip_cancel", ["cancel_reason", function_78e1d7de16e82d4c(data.mainreason, data.specificreason)]);
}

function dmz_on_exfil(data) {
  data.player dlog_recordplayerevent("dlog_event_dmz_player_extraction_complete", ["team", data.current_team, "player_x", data.x, "player_y", data.y, "player_z", data.z, "player_pitch", data.xrot, "player_yaw", data.yrot, "player_roll", data.zrot, "lpcon_level", data.lpconlevel, "match_time_elapsed", data.matchtimeelapsed, "extraction_type", data.extractiontype, "cash_total", data.cashtotal, "backpack_items", data.backpackitems, "stowed_weapon", data.stowedweapon, "loadout_items", data.loadoutitems, "mission_1_status", data.mission1status, "mission_2_status", data.mission2status, "mission_3_status", data.mission3status, "new_items_unlocked", data.newitemsunlocked, "exfilstreak", data.exfilstreak]);
}

function dmz_on_container(data) {
  data.player dlog_recordplayerevent("dlog_event_dmz_container_open", ["team", data.current_team, "player_x", data.x, "player_y", data.y, "player_z", data.z, "player_pitch", data.xrot, "player_yaw", data.yrot, "player_roll", data.zrot, "lpcon_level", data.lpconlevel, "match_time_elapsed", data.matchtimeelapsed, "item_ids", data.itemids, "item_counts", data.itemcounts, "container_type", data.container_type]);
}

function dmz_contract(data) {
  data.player dlog_recordplayerevent("dlog_event_dmz_contract_complete", ["contract_name", data.activity_name, "result", data.result, "team", data.teamid, "endx", data.x, "endy", data.y, "endz", data.z, "startx", data.contractoriginx, "starty", data.contractoriginy, "startz", data.contractoriginz, "poi", data.script_poi]);
}

function function_c5eca3da8c74bf06(callbackparams) {
  type = callbackparams.source;
  rankxp = callbackparams.amount;
  xptype = callbackparams.resourcetype;

  if(!isDefined(type) || !isDefined(rankxp) || !isDefined(xptype)) {
    println("<dev string:x445>");
    return;
  }

  var_3b1a42a33799587a = #"unknown";

  if(isDefined(type)) {
    if(isxhash(type)) {
      var_3b1a42a33799587a = type;
    }

    if(self.var_4820067d5f8a5cb4 && type == #"kill") {
      var_3b1a42a33799587a = #"hash_b914e84b33f78c3b";
    } else if(!self.var_4820067d5f8a5cb4 && type == #"kill") {
      var_3b1a42a33799587a = #"hash_1e56846c25649d01";
    }

    self.var_4820067d5f8a5cb4 = undefined;
  }

  var_e78b14584c05e08a = ["resource_type", xptype, "source", getxhash(var_3b1a42a33799587a), "sink", #"none", "amount", rankxp, "is_spend", 0];
  self dlog_recordplayerevent("dlog_event_dmz_resource_transaction", var_e78b14584c05e08a);
}

function function_1f4211e0341b8ce(callbackparams) {
  var_97e0b36145d3f8c4 = callbackparams.var_97e0b36145d3f8c4;
  currencyamount = callbackparams.amount;
  currencytype = callbackparams.currencytype;

  if(!isDefined(var_97e0b36145d3f8c4) || !isDefined(currencyamount) || !isDefined(currencytype)) {
    println("<dev string:x492>");
    return;
  }

  if(!isxhash(currencytype)) {
    assertmsg("<dev string:x4fc>");
    return;
  }

  if(var_97e0b36145d3f8c4.fromground) {
    source = #"hash_b53c5f8eff0aabb";
  } else if(var_97e0b36145d3f8c4.fromcache) {
    source = #"container";
  } else if(var_97e0b36145d3f8c4.var_f35a18a9b782085e) {
    source = #"hash_154d22cff962dfd5";
  } else if(var_97e0b36145d3f8c4.var_d1d9c43cc8682b6b) {
    source = #"hash_9e3603b89cd496ba";
  } else {
    source = #"other";
  }

  var_e78b14584c05e08a = ["resource_type", getxhash(currencytype), "source", getxhash(source), "sink", #"none", "amount", currencyamount, "is_spend", 0];
  self dlog_recordplayerevent("dlog_event_dmz_resource_transaction", var_e78b14584c05e08a);
}

function function_49f54e00529f2bf6(callbackparams) {
  if(!isPlayer(self) && player::isreallyalive(self)) {
    return;
  }

  lootid = callbackparams.var_97e0b36145d3f8c4;
  itemamount = callbackparams.amount;

  if(!isDefined(lootid) || !isDefined(itemamount)) {
    println("<dev string:x492>");
    return;
  }

  itemref = loot::function_f54ecb89dfab8e8c(lootid);
  var_e78b14584c05e08a = ["resource_type", itemref ?? #"unknown", "source", #"dropped", "sink", #"death", "amount", itemamount ?? -1, "is_spend", 0];
  self dlog_recordplayerevent("dlog_event_dmz_resource_transaction", var_e78b14584c05e08a);
}

function function_e9916990e84fae44(player) {
  current_team = "unset";

  if(isDefined(player.sessionteam)) {
    current_team = player.sessionteam;
  }

  if(isDefined(player.team)) {
    current_team = player.team;
  }

  return current_team;
}

function function_390c5cfc04cca2d9(activity, result, var_c45e6a02a3557827) {
  if(!isDefined(activity)) {
    return;
  }

  if(!isDefined(activity.name)) {
    return;
  }

  if(!isDefined(result)) {
    result = "fail";
  }

  players = teams::getteamdata(var_c45e6a02a3557827, "players");

  foreach(player in players) {
    current_team = function_e9916990e84fae44(player);
    data = spawnStruct();
    data.activity_name = activity.name;
    data.player = player;
    data.result = result;
    data.teamid = current_team;
    data.x = player.origin[0];
    data.y = player.origin[1];
    data.z = player.origin[2];
    data.contractoriginx = activity.origin[0];
    data.contractoriginy = activity.origin[1];
    data.contractoriginz = activity.origin[2];
    data.script_poi = activity.script_poi;
    telemetry_utils::function_af2d366f9522f76f("callback_dmz_contract", data);
  }
}

function dmz_on_reinforce(data) {
  if(!isDefined(data)) {
    return;
  }

  if(!isDefined(data.agents)) {
    return;
  }

  matchtime = int(game_utility_mp::getsecondspassed());
  location = data.reinforceorigin;

  if(!isDefined(location)) {
    location = (0, 0, 0);
  }

  poi = data.script_poi;

  if(!isDefined(poi)) {
    poi = "none";
  }

  agentlist = [];

  foreach(agent in data.agents) {
    if(isDefined(agent.agent_type)) {
      agentlist[agentlist.size] = agent.agent_type;
    }
  }

  lpconlevel = "0";

  if(isDefined(level.var_9514298721e96fad.var_c1f88dc08a4f699b)) {
    lpconlevel = string(level.var_9514298721e96fad.var_c1f88dc08a4f699b);
  }

  dlog_recordevent("dlog_event_dmz_reinforcement_triggered", ["time_elapsed", matchtime, "lpcon_level", lpconlevel, "pos_x", location[0], "pos_y", location[1], "pos_z", location[2], "poi", poi, "agents", agentlist]);
}

function function_36adeffaa952e72(data) {
  matchtimeelapsed = -1;

  if(isDefined(data.matchtimeelapsed)) {
    matchtimeelapsed = data.matchtimeelapsed;
  }

  teamsremaining = -1;

  if(isDefined(data.teamsremaining)) {
    teamsremaining = data.teamsremaining;
  }

  agentskilled = -1;

  if(isDefined(data.agentskilled)) {
    agentskilled = data.agentskilled;
  }

  lpconlevel = #"undefined";

  if(isDefined(data.lpconlevel)) {
    lpconlevel = telemetry_dmz::function_3ae64a84c6590538();
  }

  dlog_recordevent("dlog_event_dmz_biolab_lpcon", ["match_time_elapsed", matchtimeelapsed, "teams_remaining", teamsremaining, "agents_killed", agentskilled, "lpcon_level", lpconlevel]);
}

function function_309bfd2186e3eab3(weaponobj) {
  if(!isDefined(weaponobj)) {
    return "invalid";
  }

  if(isDefined(weaponobj.weaponblueprint.lootid)) {
    return string(weaponobj.weaponblueprint.lootid);
  }

  if(isDefined(level.killstreakweaponmap[weaponobj.basename])) {
    lootid = loot::getlootidfromref(level.killstreakweaponmap[weaponobj.basename]);

    if(isDefined(lootid) && lootid != 0) {
      return string(lootid);
    }
  }

  superref = supers_mp::getsuperrefforsuperweapon(weaponobj);
  lootid = loot::getlootidfromref(superref);

  if(isDefined(lootid) && lootid != 0) {
    return string(lootid);
  }

  equipmentref = equipment_mp::getequipmentreffromweapon(weaponobj);
  lootid = loot::getlootidfromref(equipmentref);

  if(isDefined(lootid) && lootid != 0) {
    return string(lootid);
  }

  weaponref = weapon::getweaponrootname(weaponobj);
  lootid = loot::getlootidfromref(weaponref);

  if(isDefined(lootid) && lootid != 0) {
    return string(lootid);
  }

  return "invalid";
}

function function_413dc2fb17219cd4() {
  game_type = game_utility::function_e9de4eeab29754c3();
  sub_game_type = game_utility::getgametype();
  playlist_id = 0;
  playlist_name = "";

  if(level.matchmakingmatch) {
    playlist_id = getplaylistid();
    playlist_name = getplaylistname();
  }

  round_num = -1;

  if(game_utility_mp::isroundbased()) {
    round_num = game["roundsPlayed"];
  }

  return [level.script, game_type, sub_game_type, playlist_id, playlist_name, round_num];
}

function function_56db95c628b43903(weaponobj) {
  ampdata = [];
  ampdata[0] = "";
  ampdata[1] = "";
  ampdata[2] = "";
  ampdata[3] = "";
  ampdata[4] = "";
  ampdata[5] = "";
  ampdata[6] = "";
  ampdata[7] = "";
  ampdata[8] = "";
  ampdata[9] = "";
  ampdata[10] = "";
  ampdata[11] = "";
  ampdata[12] = "";

  if(isDefined(weaponobj)) {
    if(weaponobj hasattachment("jup_jp12_pi_mike93_bar_hvyconvert")) {
      ampdata[11] = "jup_jp12_pi_mike93_bar_hvyconvert";
      ampdata[1] = "jup_jp12_pi_mike93_bar_hvyconvert";
      ampdata[5] = "jup_jp12_mike93_grip_amp_vert";
      ampdata[2] = "jup_jp12_pi_mike93_stock";
      ampdata[4] = "jup_mike93_ironsdefault_stockp";
    } else if(weaponobj hasattachment("jup_bromeo2m_amp")) {
      ampdata[11] = "jup_bromeo2m_amp";
      ampdata[0] = "jup_bromeo2m_rec";
      ampdata[6] = "ammo_762s";
      ampdata[1] = "jup_jp02_ar_bromeo2m_bar_heavy_short";
      ampdata[2] = "jup_jp02_br_bromeo2_stock_folding";
      ampdata[3] = "jup_jp02_ar_bromeo2m_mag_30_762s";
      ampdata[4] = "jup_bromeo2m_ironsdefault";
      ampdata[8] = "jup_jp02_br_bromeo2_pgrip_ass";
    } else if(weaponobj hasattachment("jup_cp24_sm_glima21_bar_convert")) {
      ampdata[11] = "jup_cp24_sm_glima21_bar_convert";
      ampdata[1] = "jup_cp24_sm_glima21_bar_convert";
    } else if(weaponobj hasattachment("jup_pkilop_amp_bull")) {
      ampdata[11] = "jup_pkilop_amp_bull";
      ampdata[1] = "jup_jp06_lm_pkilob_bar_bullshort";
      ampdata[2] = "jup_jp06_lm_pkilob_stock_pad";
      ampdata[3] = "jup_jp06_lm_pkilob_belt_100_762n";
      ampdata[4] = "jup_pkilob_ironsdefault";
      ampdata[0] = "jup_pkilob_rec";
    } else if(weaponobj hasattachment("jup_jp07_sm_uzulu_22_45acp")) {
      ampdata[11] = "jup_jp07_sm_uzulu_22_45acp";
      ampdata[1] = "jup_jp07_sm_uzulu_bar_amp_45";
      ampdata[2] = "jup_jp07_sm_uzulu_stock_amp_45";
      ampdata[3] = "jup_jp07_sm_uzulu_22_45acp";
      ampdata[6] = "ammo_45acp";
      ampdata[0] = "jup_uzulu_rec_amp";
      ampdata[5] = "jup_grip_uzulup1_amp";
    } else if(weaponobj hasattachment("jup_jp07_sm_uzulup_stock_brace")) {
      ampdata[11] = "jup_jp07_sm_uzulup_stock_brace";
      ampdata[2] = "jup_jp07_sm_uzulup_stock_brace";
      ampdata[12] = "jup_uzulup_akimbo";
    } else if(weaponobj hasattachment("jup_acharlie_amp_300blk")) {
      ampdata[11] = "jup_acharlie_amp_300blk";
      ampdata[0] = "jup_acharlie300_rec";
      ampdata[6] = "ammo_blk";
      ampdata[1] = "jup_jp19_ar_acharlie300_bar_lgtlong";
      ampdata[2] = "jup_jp19_ar_acharlie300_stockno";
      ampdata[3] = "jup_jp19_ar_acharlie300_mag_30_blk";
      ampdata[4] = "jup_acharlie300_ironsdefault";
      ampdata[8] = "jup_jp19_ar_acharlie300_pgrip_ass";
    } else if(weaponobj hasattachment("jup_jp08_ar_qbravo95_amp_t95")) {
      ampdata[11] = "jup_jp08_ar_qbravo95_amp_t95";
      ampdata[0] = "jup_qbravo95_rec";
      ampdata[1] = "jup_jp08_ar_qbravo95_bar";
      ampdata[3] = "jup_jp08_ar_qbravo95_mag_30_58";
      ampdata[4] = "jup_qbravo95_ironsdefault";
      ampdata[8] = "jup_jp08_ar_qbravo95_pgrip";
    } else if(weaponobj hasattachment("jup_jp19_dm_acharlied_mag_20_68r_amp")) {
      ampdata[11] = "jup_jp19_dm_acharlied_mag_20_68r_amp";
      ampdata[0] = "jup_acharlied_amp_rec";
      ampdata[2] = "jup_jp19_dm_acharlied_stock_tacheavy";
      ampdata[12] = "jup_acharlied_selectauto";
    } else if(weaponobj hasattachment("jup_jp14_pi_rsierra12_bar_amp")) {
      ampdata[11] = "jup_jp14_pi_rsierra12_bar_amp";
      ampdata[0] = "jup_rsierra12_convert_rec";
      ampdata[2] = "jup_jp14_pi_rsierra12_stock_amp";
      ampdata[8] = "jup_jp14_pi_rsierra12_pgrip_amp";
      ampdata[4] = "jup_rsierra12_irons_stock";
    } else if(weaponobj hasattachment("jup_jp19_br_acharlie450_drum_50_450b")) {
      ampdata[11] = "jup_jp19_br_acharlie450_drum_50_450b";
      ampdata[0] = "jup_acharlie450_rec_amp";
    } else if(weaponobj hasattachment("jup_jp02_sm_scharlie3_bar_amp")) {
      ampdata[11] = "jup_jp02_sm_scharlie3_bar_amp";
      ampdata[0] = "jup_scharlie3_rec_amp";
      ampdata[7] = "jup_comp_sm_14_amp";
    } else if(weaponobj hasattachment("jup_jp01_ar_golf36_bar_amp")) {
      ampdata[11] = "jup_jp01_ar_golf36_bar_amp";
      ampdata[0] = "jup_golf36_rec_amp";
      ampdata[4] = "jup_reflex08_tall_amp";
    } else if(weaponobj hasattachment("jup_jp01_dm_slima8_bar_amp")) {
      ampdata[11] = "jup_jp01_dm_slima8_bar_amp";
      ampdata[0] = "jup_slima8_rec_amp";
      ampdata[4] = "jup_reflex08_tall_amp";
    } else if(weaponobj hasattachment("jup_cp01_sm_coscar635_bar_amp")) {
      ampdata[11] = "jup_cp01_sm_coscar635_bar_amp";
      ampdata[0] = "jup_coscar635_amp_rec";
    }
  }

  return ampdata;
}

function function_c1db69208074fca9(data) {
  data.player dlog_recordplayerevent("dlog_event_player_the_hunt_report", ["playlist_id", data.playlistid, "mode", data.mode, "sub_mode", data.sub_mode, "bones_zombies", data.bones_zombies, "skulls_armored_zombies", data.skulls_armored_zombies, "skulls_hellhounds", data.skulls_hellhounds, "skulls_mimics", data.skulls_mimics]);
}

function function_ff3a9866a9f1757d(data) {
  if(getdvarint(@ "scr_countdown", 0)) {
    foreach(player in level.players) {
      if(isDefined(player) && !isbot(player) && isDefined(player.team) && player.team != "spectator" && player.team != "codcaster") {
        if(isDefined(player.pers["telemetry"]) && player.pers["telemetry"].var_9d12a2481d9754b1) {
          return;
        }

        playlistid = -1;
        mode = "undefined";
        sub_mode = "undefined";
        map = "undefined";
        items_collected_type_0 = 0;
        items_collected_type_1 = 0;
        items_collected_type_2 = 0;
        items_collected_type_3 = 0;
        items_collected_total = 0;
        playlistid = getplaylistid();
        mode = game_utility::getgametype();
        map = game_utility::getmapname();

        if(isDefined(player.var_24bbd6267f56da9f)) {
          items_collected_type_0 = player.var_24bbd6267f56da9f;
        }

        if(isDefined(player.var_c7ff88b7aaa38b40)) {
          items_collected_type_1 = player.var_c7ff88b7aaa38b40;
        }

        if(isDefined(player.var_f354ef593e08f23d)) {
          items_collected_type_2 = player.var_f354ef593e08f23d;
        }

        if(isDefined(player.var_b1246084988a9c9e)) {
          items_collected_type_3 = player.var_b1246084988a9c9e;
        }

        items_collected_total = items_collected_type_0 + items_collected_type_1 + items_collected_type_2 + items_collected_type_3;
        player.pers["telemetry"].var_9d12a2481d9754b1 = 1;
        player dlog_recordplayerevent("dlog_event_player_countdown", ["playlist_id", playlistid, "mode", mode, "sub_mode", sub_mode, "map", map, "items_collected_type_0", items_collected_type_0, "items_collected_type_1", items_collected_type_1, "items_collected_type_2", items_collected_type_2, "items_collected_type_3", items_collected_type_3, "items_collected_total", items_collected_total]);
      }
    }
  }
}

function private function_63c6fc21f87b8553() {
  player = self;
  player callback::callback(#"hash_5b0ee1785ae1b753");
}

function private function_86e895b998e94aac(data) {
  player = data.victim;

  if(!isDefined(player)) {
    return;
  }

  player.endmatchstats["playerDeaths"] = (player.endmatchstats["playerDeaths"] ?? 0) + 1;

  if(isDefined(player.endmatchstats["lastLandingSpot"])) {
    if(!isDefined(player.endmatchstats["distancePlayerTravel"])) {
      player.endmatchstats["distancePlayerTravel"] = 0;
    }

    player.endmatchstats["distancePlayerTravel"] = player.endmatchstats["distancePlayerTravel"] + distance2d(player.origin, player.endmatchstats["lastLandingSpot"] ?? player.origin);
    player.endmatchstats["lastLandingSpot"] = undefined;
  }
}

function private function_17f67c882fe2f6c(params) {
  team = params.task.team;

  if(!isDefined(team)) {
    return;
  }

  foreach(player in teams::getteamdata(team, "players")) {
    player.endmatchstats["teamContractsAssigned"] = (player.endmatchstats["teamContractsAssigned"] ?? 0) + 1;
  }
}

function private on_vehicle_enter(params) {
  player = params.player;

  if(!isDefined(player)) {
    return;
  }

  player.endmatchstats["vehicleEnter"] = (player.endmatchstats["vehicleEnter"] ?? 0) + 1;
}

function private function_5bd3b4eeec2f3204(params) {
  if(!isDefined(self)) {
    return;
  }

  self.endmatchstats["platesInserted"] = (self.endmatchstats["platesInserted"] ?? 0) + 1;
}

function private function_9e55d6e64116767f(params) {
  if(!isDefined(self)) {
    return;
  }

  self.endmatchstats["moneyPickupTimes"] = (self.endmatchstats["moneyPickupTimes"] ?? 0) + 1;
}

function private function_ef10df305126b130(data) {
  dlog_recordevent("dlog_event_br_bots_proportion", ["performance_value", data.performance_value, "proportion", data.proportion, "bots_count", data.bots_count, "ui_bots_count", data.ui_bots_count]);
}

function private function_3fa22c941b26bbae(origin, angles) {
  [map_name, game_type, sub_game_type, playlist_id, playlist_name, round_num] = function_413dc2fb17219cd4();

  if(!isDefined(origin)) {
    origin[0] = -1;
    origin[1] = -1;
    origin[2] = -1;
  }

  if(!isDefined(angles)) {
    angles[0] = -1;
    angles[1] = -1;
    angles[2] = -1;
  }

  header = ["map", map_name, "game_type", game_type, "sub_game_type", sub_game_type, "playlist_id", playlist_id, "playlist_name", playlist_name, "round_num", round_num, "gametime", gettime(), "originx", origin[0], "originy", origin[1], "originz", origin[2], "angleyaw", angles[1], "anglepitch", angles[0]];
  return header;
}

function private function_cbbddfa38f2ab44b(param) {
  if(!isDefined(param)) {
    param = "";
  } else if(isint(param) || isfloat(param)) {
    param = string(param);
  }

  return param;
}

function function_4a7abffd4afa0089(subevent, param0, param1, param2) {
  mp_header = function_3fa22c941b26bbae();
  param0 = function_cbbddfa38f2ab44b(param0);
  param1 = function_cbbddfa38f2ab44b(param1);
  param2 = function_cbbddfa38f2ab44b(param2);
  dlog_recordevent("dlog_event_mp_notifications", ["mp_header", mp_header, "sub_event", subevent, "param0", param0, "param1", param1, "param2", param2]);
}

function function_354a8fa887bb995b(subevent, param0, param1, param2) {
  mp_header = function_3fa22c941b26bbae();
  param0 = function_cbbddfa38f2ab44b(param0);
  param1 = function_cbbddfa38f2ab44b(param1);
  param2 = function_cbbddfa38f2ab44b(param2);
  self dlog_recordplayerevent("dlog_event_mp_notifications_player", ["mp_header", mp_header, "sub_event", subevent, "param0", param0, "param1", param1, "param2", param2]);
}

function function_f2f697e16046b9c5() {
  wait 5;

  while(true) {
    level.players[0] debug::function_4be0558f456a7a55("DPAD_LEFT", "send_example_array_of_rows()");
    telemetry_utils::function_af2d366f9522f76f("callback_example", {
      #my_string: "regular string example BBB", #my_int: 123456, #my_xhash_string: #"hash_21372455c009c541"});
    data = spawnStruct();
    data.my_xhash_string = #"hash_2b903a55c66076f6";
    data.my_int = -98765;
    data.my_string = "regular string example BBB";
    telemetry_utils::function_af2d366f9522f76f("callback_example", data);
    level.players[0] function_354a8fa887bb995b("test player event");
    function_4a7abffd4afa0089("test server event");
  }
}

function private function_ccaa57587d66e80a(data) {
  [map_name, game_type, sub_game_type, playlist_id, playlist_name, round_num] = function_413dc2fb17219cd4();
  num_unlogged = 0;
  row_array = [];

  foreach(player in level.players) {
    row_array[row_array.size] = ["player_name", player.name ?? player.classname, "health", player.health, "suit", player.suit ?? "", "voice", player.operatorcustomization.voice ?? ""];
  }

  if(row_array.size > 100) {
    num_unlogged = row_array.size - 100;
  }

  dlog_recordevent("dlog_event_example_with_array_of_rows", ["example_rows", row_array, "map", map_name, "game_type", game_type, "sub_game_type", sub_game_type, "playlist_id", playlist_id, "playlist_name", playlist_name, "round_num", round_num, "num_entries_total", row_array.size, "num_entries_unlogged", num_unlogged, "my_xhash_string", data.my_xhash_string ?? "", "my_int", data.my_int ?? 0, "my_string", data.my_string ?? ""]);
}

function function_5b217bffe8d1fa92(data) {
  if(isbrgamemode()) {
    return;
  }

  speaker_name = "";
  speaker_team = "";
  speaker_voice = "";
  speaker_sessionstate = "";
  speaker_origin_x = -1;
  speaker_origin_y = -1;
  speaker_origin_z = -1;
  speaker_is_player = 0;
  target_name = "";
  target_voice = "";
  target_sessionstate = "";
  target_origin_x = -1;
  target_origin_y = -1;
  target_origin_z = -1;
  target_is_player = 0;

  if(isDefined(data.speaker)) {
    speaker_name = data.speaker.suit;
    speaker_team = data.speaker.team;
    speaker_sessionstate = data.speaker.sessionstate;
    speaker_origin_x = data.speaker.origin[0];
    speaker_origin_y = data.speaker.origin[1];
    speaker_origin_z = data.speaker.origin[2];

    if(!isbot(data.speaker) && isPlayer(data.speaker)) {
      speaker_is_player = 1;
    }

    if(isDefined(data.speaker.operatorcustomization)) {
      speaker_voice = data.speaker.operatorcustomization.voice;
    }
  }

  if(isDefined(data.target)) {
    if(isDefined(data.target.suit)) {
      target_name = data.target.suit;
    } else {
      target_name = data.target.classname;
    }

    target_sessionstate = data.target.sessionstate;
    target_origin_x = data.target.origin[0];
    target_origin_y = data.target.origin[1];
    target_origin_z = data.target.origin[2];

    if(isent(data.target) && !isbot(data.target) && isPlayer(data.target)) {
      target_is_player = 1;
    }

    if(isDefined(data.target.operatorcustomization)) {
      target_voice = data.target.operatorcustomization.voice;
    }
  }

  [map_name, game_type, sub_game_type, playlist_id, playlist_name, round_num] = function_413dc2fb17219cd4();
  dlog_recordevent("dlog_event_mp_operator_vo", ["map", map_name, "game_type", game_type, "sub_game_type", sub_game_type, "playlist_id", playlist_id, "playlist_name", playlist_name, "round_num", round_num, "script_func_name", data.script_func_name, "sound_type", data.sound_type ?? "", "sound_event", data.sound_event, "speaker_name", speaker_name ?? "", "speaker_voice", speaker_voice ?? "", "speaker_team", speaker_team ?? "", "speaker_origin_x", speaker_origin_x, "speaker_origin_y", speaker_origin_y, "speaker_origin_z", speaker_origin_z, "speaker_sessionstate", speaker_sessionstate ?? "", "speaker_is_player", speaker_is_player, "target_name", target_name ?? "", "target_voice", target_voice ?? "", "target_origin_x", target_origin_x, "target_origin_y", target_origin_y, "target_origin_z", target_origin_z, "target_sessionstate", target_sessionstate ?? "", "target_is_player", target_is_player]);

  if(!isDefined(level.var_544ae808cb81ffc1)) {
    level.var_544ae808cb81ffc1 = [];
  }

  if(!isDefined(level.var_544ae808cb81ffc1[data.sound_event])) {
    level.var_544ae808cb81ffc1[data.sound_event] = spawnStruct();
    level.var_544ae808cb81ffc1[data.sound_event].count = 1;
    level.var_544ae808cb81ffc1[data.sound_event].player_only_count = 1;
    level.var_544ae808cb81ffc1[data.sound_event].name = data.sound_event;
    return;
  }

  level.var_544ae808cb81ffc1[data.sound_event].count++;

  if(speaker_is_player) {
    level.var_544ae808cb81ffc1[data.sound_event].player_only_count++;
  }
}

function private function_e9505484d454c958(left, right) {
  return left.count >= right.count;
}

function private function_5c45d02d1a36cf5c(round_start_time_ms, round_end_time_ms) {
  if(isbrgamemode()) {
    return;
  }

  [map_name, game_type, sub_game_type, playlist_id, playlist_name, round_num] = function_413dc2fb17219cd4();
  var_7e3c22dc402dd6ed = [];
  num_unique_entries_total = 0;
  num_unique_entries_unlogged = 0;

  if(isDefined(level.var_544ae808cb81ffc1)) {
    num_unique_entries_total = level.var_544ae808cb81ffc1.size;
    sorted = [];

    foreach(var_d8e2768f36b1d97d in level.var_544ae808cb81ffc1) {
      sorted[sorted.size] = var_d8e2768f36b1d97d;
    }

    sorted = arraysort(sorted, undefined, &function_e9505484d454c958);

    if(sorted.size > 500) {
      num_unique_entries_unlogged = num_unique_entries_total - 500;
      var_56fd77122cef43a7 = int(num_unique_entries_total * 0.5);
      var_95ec7016157d6a35 = var_56fd77122cef43a7 - int(num_unique_entries_unlogged * 0.5);
      var_d9b40e478352be3c = var_95ec7016157d6a35 + var_56fd77122cef43a7 - 1;

      for(i = var_95ec7016157d6a35; i <= var_d9b40e478352be3c; i++) {
        sorted[i] = undefined;
      }

      assertmsg("<dev string:x567>" + num_unique_entries_unlogged + "<dev string:x58d>" + 500 + "<dev string:x5fc>");
    }

    for(i = 0; i < sorted.size; i++) {
      if(isDefined(sorted[i])) {
        var_7e3c22dc402dd6ed[var_7e3c22dc402dd6ed.size] = ["sound_event", sorted[i].name, "count", sorted[i].count, "player_only_count", sorted[i].player_only_count];
      }
    }
  }

  dlog_recordevent("dlog_event_mp_operator_vo_accumulated", ["events", var_7e3c22dc402dd6ed, "map", map_name, "game_type", game_type, "sub_game_type", sub_game_type, "playlist_id", playlist_id, "playlist_name", playlist_name, "round_start_time_ms", round_start_time_ms, "round_end_time_ms", round_end_time_ms, "round_num", round_num, "num_unique_entries_total", num_unique_entries_total, "num_unique_entries_unlogged", num_unique_entries_unlogged]);
}