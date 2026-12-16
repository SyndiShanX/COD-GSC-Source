/*******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\music_and_dialog.gsc
*******************************************/

#using script_194f8050b4a6d3a1;
#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using script_df8c162c8d4de02;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\utility;
#using scripts\mp\flags;
#using scripts\mp\gamescore;

#namespace music_and_dialog;

function init() {
  init_music();
  function_676f55eabe22905();
}

function init_music() {
  audio_utility::setmusicset("axis_used_nuke", "mus_fd_nuke_fired");
  audio_utility::setmusicset("axis_hit_by_nuke", "mus_fd_nuke_hit");
  trials_loss = ["mp_round_lose_playlist"];
  audio_utility::setmusicset("trials_loss", trials_loss);
  trials_win_low = ["mp_round_win_playlist"];
  audio_utility::setmusicset("trials_win_low", trials_win_low);
  trials_win_mid = ["mp_round_win_playlist"];
  audio_utility::setmusicset("trials_win_mid", trials_win_mid);
  trials_win_high = ["mp_round_win_playlist"];
  audio_utility::setmusicset("trials_win_high", trials_win_high);
  infected = ["infected_01", "infected_02", "infected_03", "infected_04", "infected_05"];
  audio_utility::setmusicset("infected", infected);
  ko_carry_music = ["mp_hp_new_playlist", "mp_hp_captured_playlist"];
  audio_utility::setmusicset("ko_carry_music", ko_carry_music);
  prisoner_carry_music = ["mp_prisoner_loop_1", "mp_prisoner_loop_2"];
  audio_utility::setmusicset("prisoner_carry_music", prisoner_carry_music);
  init_music_br();
  init_music_dmz();
  function_30ef73178214a066();
}

function init_music_br() {
  if(!isbrgamemode()) {
    return;
  }

  var_91c1aba0c4360756 = [""];
  br_lobby_intro = [""];
  audio_utility::setmusicset("br_lobby_intro", var_91c1aba0c4360756);
  br_lobby_outro = ["mx_mp_br_prelobby_outro"];
  audio_utility::setmusicset("br_lobby_outro", var_91c1aba0c4360756);
  br_infil_intro = ["mx_mp_br_infil_1"];
  audio_utility::setmusicset("br_infil_intro", var_91c1aba0c4360756);
  br_plane_jump = [""];
  audio_utility::setmusicset("br_plane_jump", var_91c1aba0c4360756);
  br_plane_jump_parachute = [""];
  audio_utility::setmusicset("br_plane_jump_parachute", var_91c1aba0c4360756);
  br_gulag_intro = ["mx_mp_br_gulag_intro_1"];
  audio_utility::setmusicset("br_gulag_intro", var_91c1aba0c4360756);
  br_gulag_jailer = [""];
  audio_utility::setmusicset("br_gulag_jailer", var_91c1aba0c4360756);
  br_gulag_lose = ["mx_mp_br_gulag_lose"];
  audio_utility::setmusicset("br_gulag_lose", var_91c1aba0c4360756);
  br_gulag_win = ["mx_mp_br_gulag_win"];
  audio_utility::setmusicset("br_gulag_win", var_91c1aba0c4360756);
  br_ring_low = ["mx_mp_br_circle_close_low_1", "mx_mp_br_circle_close_low_2", "mx_mp_br_circle_close_low_3", "mx_mp_br_circle_close_low_4"];
  audio_utility::setmusicset("br_ring_low", var_91c1aba0c4360756);
  br_ring_med = ["mx_mp_br_circle_close_med_1", "mx_mp_br_circle_close_med_2", "mx_mp_br_circle_close_med_3", "mx_mp_br_circle_close_med_4"];
  audio_utility::setmusicset("br_ring_med", var_91c1aba0c4360756);
  br_ring_high = ["mx_mp_br_circle_close_high_1", "mx_mp_br_circle_close_high_2", "mx_mp_br_circle_close_high_3", "mx_mp_br_circle_close_high_4"];
  audio_utility::setmusicset("br_ring_high", var_91c1aba0c4360756);
  br_ring_final = ["mx_mp_br_circle_close_final_1", "mx_mp_br_circle_close_final_2"];
  audio_utility::setmusicset("br_ring_final", var_91c1aba0c4360756);
  br_exfil_intro1 = ["mx_mp_br_exfil1"];
  audio_utility::setmusicset("br_exfil_intro1", var_91c1aba0c4360756);
  br_exfil_intro2 = ["mx_mp_br_exfil1"];
  audio_utility::setmusicset("br_exfil_intro2", var_91c1aba0c4360756);
  br_exfil_intro3 = ["mx_mp_br_exfil1"];
  audio_utility::setmusicset("br_exfil_intro3", var_91c1aba0c4360756);
  br_exfil_intro4 = ["mx_mp_br_exfil1"];
  audio_utility::setmusicset("br_exfil_intro4", var_91c1aba0c4360756);
  br_exfil_intro5 = ["mx_mp_br_exfil1"];
  audio_utility::setmusicset("br_exfil_intro5", var_91c1aba0c4360756);
  br_exfil_intro6 = ["mx_mp_br_exfil1"];
  audio_utility::setmusicset("br_exfil_intro6", var_91c1aba0c4360756);
  br_exfil_intro7 = ["mx_mp_br_exfil1"];
  audio_utility::setmusicset("br_exfil_intro7", var_91c1aba0c4360756);
  br_secondary_exfil = ["mx_mp_br_sv_exfil_loop"];
  audio_utility::setmusicset("br_secondary_exfil", var_91c1aba0c4360756);
  br_secondary_exfil_aborted = ["mx_mp_br_sv_exfil_abort"];
  audio_utility::setmusicset("br_secondary_exfil_aborted", var_91c1aba0c4360756);
  br_secondary_exfil_success = ["mx_mp_br_sv_exfil_success"];
  audio_utility::setmusicset("br_secondary_exfil_success", var_91c1aba0c4360756);
  br_cq_element = ["mx_mp_br_cq_elementfound_1", "mx_mp_br_cq_elementfound_2", "mx_mp_br_cq_elementfound_3", "mx_mp_br_cq_elementfound_7"];
  audio_utility::setmusicset("br_cq_element", var_91c1aba0c4360756);
  br_cq_bomb_armed = ["mx_mp_br_cq_bombarmed_1", "mx_mp_br_cq_bombarmed_2", "mx_mp_br_cq_bombarmed_3", "mx_mp_br_cq_bombarmed_4", "mx_mp_br_cq_bombarmed_5"];
  audio_utility::setmusicset("br_cq_bomb_armed", var_91c1aba0c4360756);
  br_cq_ending_flyby = ["mx_mp_br_cq_airplaneoneshot_1"];
  audio_utility::setmusicset("br_cq_ending_flyby", var_91c1aba0c4360756);
  br_cq_exfil = ["mx_mp_br_cq_exfil_1"];
  audio_utility::setmusicset("br_cq_exfil", var_91c1aba0c4360756);
  plunder_tenpercent = ["br_plunder_tenpercent_1", "br_plunder_tenpercent_2"];
  audio_utility::setmusicset("plunder_tenpercent", plunder_tenpercent);
  plunder_thirtypercent = ["br_plunder_thirtypercent_1", "br_plunder_thirtypercent_2"];
  audio_utility::setmusicset("plunder_thirtypercent", plunder_thirtypercent);
  plunder_fiftypercent = ["br_plunder_fiftypercent_1", "br_plunder_fiftypercent_2", "br_plunder_fiftypercent_3"];
  audio_utility::setmusicset("plunder_fiftypercent", plunder_fiftypercent);
  plunder_seventyfivepercent = ["br_plunder_seventyfivepercent_1", "br_plunder_seventyfivepercent_2", "br_plunder_seventyfivepercent_3"];
  audio_utility::setmusicset("plunder_seventyfivepercent", plunder_seventyfivepercent);
  plunder_ninetypercent = ["br_plunder_ninetypercent_1", "br_plunder_ninetypercent_2", "br_plunder_ninetypercent_3"];
  audio_utility::setmusicset("plunder_ninetypercent", plunder_ninetypercent);
  plunder_bonustime_long = ["br_plunder_bonustime_long"];
  audio_utility::setmusicset("plunder_bonustime_long", plunder_bonustime_long);
  zc_zone_streak = ["mx_mp_br_delta_zonecontrol_loop1", "mx_mp_br_delta_zonecontrol_loop2", "mx_mp_br_delta_zonecontrol_loop3"];
  audio_utility::setmusicset("zc_zone_streak_main", zc_zone_streak);

  if(utility::issharedfuncdefined(#"hash_aa53d41df50b0fcb", #"hash_85cab1568f5ee175")) {
    [[utility::getsharedfunc(#"hash_aa53d41df50b0fcb", #"hash_85cab1568f5ee175")]]();
  }
}

function init_music_dmz() {
  var_4b04f83f2691708b = game_utility::getgametype() == "dmz";

  if(!var_4b04f83f2691708b) {
    return;
  }

  dmz_infil = ["iw9_mp_dmz_infil1", "iw9_mp_dmz_infil2", "iw9_mp_dmz_infil3", "iw9_mp_dmz_infil4", "iw9_mp_dmz_infil5"];
  audio_utility::setmusicset("dmz_infil", dmz_infil);
  dmz_activity_start = ["iw9_mp_dmz_activity_start"];
  audio_utility::setmusicset("dmz_activity_start", dmz_activity_start);
  dmz_activity_tension = ["iw9_mp_dmz_activity_tension"];
  audio_utility::setmusicset("dmz_activity_tension", dmz_activity_tension);
  dmz_activity_action = ["iw9_mp_dmz_activity_action"];
  audio_utility::setmusicset("dmz_activity_action", dmz_activity_action);
  dmz_activity_win = ["iw9_mp_dmz_activity_won"];
  audio_utility::setmusicset("dmz_activity_win", dmz_activity_win);
  dmz_activity_lose = ["iw9_mp_dmz_activity_lose"];
  audio_utility::setmusicset("dmz_activity_lose", dmz_activity_lose);
  dmz_exfil_start = ["iw9_mp_dmz_exfil1", "iw9_mp_dmz_exfil2"];
  audio_utility::setmusicset("dmz_exfil_start", dmz_exfil_start);
  dmz_exfil_manual = ["iw9_mp_dmz_exfil_manual"];
  audio_utility::setmusicset("dmz_exfil_manual", dmz_exfil_manual);
  dmz_exfil_end = [""];
  audio_utility::setmusicset("dmz_exfil_end", dmz_exfil_end);
  dmz_exfil_abort = ["iw9_mp_dmz_exfil_abort"];
  audio_utility::setmusicset("dmz_exfil_abort", dmz_exfil_abort);
  dmz_stronghold_unlock = ["dmz_stronghold_unlock"];
  audio_utility::setmusicset("dmz_stronghold_unlock", dmz_stronghold_unlock);
  dmz_elimination_start = ["dmz_elimination_accept"];
  audio_utility::setmusicset("dmz_elimination_start", dmz_elimination_start);
  dmz_elimination_approach = ["dmz_elimination_approach"];
  audio_utility::setmusicset("dmz_elimination_approach", dmz_elimination_approach);
  dmz_elimination_win = ["dmz_elimination_kill"];
  audio_utility::setmusicset("dmz_elimination_win", dmz_elimination_win);
  dmz_geigersearch_pickups = ["dmz_geigersearch_pickups"];
  audio_utility::setmusicset("dmz_geigersearch_pickups", dmz_geigersearch_pickups);
  dmz_hostage_start = ["dmz_fortress_hostage_contract"];
  audio_utility::setmusicset("dmz_hostage_start", dmz_hostage_start);
  dmz_hostage_approach = ["dmz_fortress_hostage_approach"];
  audio_utility::setmusicset("dmz_hostage_approach", dmz_hostage_approach);
  dmz_hostage_breach = ["dmz_stronghold_unlock"];
  audio_utility::setmusicset("dmz_hostage_breach", dmz_hostage_breach);
  dmz_hostage_rescue = ["dmz_fortress_hostage_rescue"];
  audio_utility::setmusicset("dmz_hostage_rescue", dmz_hostage_rescue);
  dmz_hostage_rescue_failed = ["dmz_fortress_hostage_rescuefailed"];
  audio_utility::setmusicset("dmz_hostage_rescue_failed", dmz_hostage_rescue_failed);
  dmz_trap_start = ["dmz_trap_assigned"];
  audio_utility::setmusicset("dmz_trap_start", dmz_trap_start);
  dmz_trap_approach = ["dmz_trap_approach"];
  audio_utility::setmusicset("dmz_trap_approach", dmz_trap_approach);
  dmz_trap_drill = ["dmz_trap_drill"];
  audio_utility::setmusicset("dmz_trap_drill", dmz_trap_drill);
  dmz_train_safe_drill = ["mx_mp_dmz_safecracker_train_loop"];
  audio_utility::setmusicset("dmz_train_safe_drill", dmz_train_safe_drill);

  if(level.mapname == "mp_bio_lab" || level.mapname == "mp_biobunker") {
    dmz_infil = ["dmz_stronghold_unlock"];
    audio_utility::setmusicset("dmz_infil", dmz_infil);
  }

  if(game_utility::function_238d71fc76232bef()) {
    dmz_infil = ["mx_mp_dmz_s2_infil1", "mx_mp_dmz_s2_infil2"];
    audio_utility::setmusicset("dmz_infil", dmz_infil);
    dmz_activity_start = ["mx_mp_dmz_s2_activity_start"];
    audio_utility::setmusicset("dmz_activity_start", dmz_activity_start);
    dmz_activity_tension = ["mx_mp_dmz_s2_activity_tension"];
    audio_utility::setmusicset("dmz_activity_tension", dmz_activity_tension);
    dmz_activity_action = ["mx_mp_dmz_s2_activity_action"];
    audio_utility::setmusicset("dmz_activity_action", dmz_activity_action);
    dmz_activity_win = ["mx_mp_dmz_s2_activity_win"];
    audio_utility::setmusicset("dmz_activity_win", dmz_activity_win);
    dmz_activity_lose = ["mx_mp_dmz_s2_activity_lose"];
    audio_utility::setmusicset("dmz_activity_lose", dmz_activity_lose);
    dmz_exfil_start = ["mx_mp_dmz_s2_exfil1", "mx_mp_dmz_s2_exfil2"];
    audio_utility::setmusicset("dmz_exfil_start", dmz_exfil_start);
    dmz_stronghold_unlock = ["dmz_stronghold_unlock"];
    audio_utility::setmusicset("dmz_stronghold_unlock", dmz_stronghold_unlock);
    dmz_elimination_start = ["mx_mp_dmz_s2_activity_start"];
    audio_utility::setmusicset("dmz_elimination_start", dmz_activity_start);
    dmz_elimination_approach = ["mx_mp_dmz_s2_activity_action_loop2"];
    audio_utility::setmusicset("dmz_elimination_approach", dmz_elimination_approach);
    dmz_elimination_win = [""];
    audio_utility::setmusicset("dmz_elimination_win", dmz_elimination_win);
    dmz_geigersearch_pickups = ["mx_mp_dmz_s2_activity_pickups"];
    audio_utility::setmusicset("dmz_geigersearch_pickups", dmz_geigersearch_pickups);
    dmz_hostage_start = ["mx_mp_dmz_s2_activity_start"];
    audio_utility::setmusicset("dmz_hostage_start", dmz_hostage_start);
    dmz_hostage_approach = ["mx_mp_dmz_s2_activity_tension"];
    audio_utility::setmusicset("dmz_hostage_approach", dmz_hostage_approach);
    dmz_hostage_breach = ["dmz_stronghold_unlock"];
    audio_utility::setmusicset("dmz_hostage_breach", dmz_hostage_breach);
    dmz_hostage_rescue = ["mx_mp_dmz_s2_activity_action_loop3"];
    audio_utility::setmusicset("dmz_hostage_rescue", dmz_hostage_rescue);
    dmz_hostage_rescue_failed = ["mx_mp_dmz_s2_activity_lose"];
    audio_utility::setmusicset("dmz_hostage_rescue_failed", dmz_hostage_rescue_failed);
    dmz_trap_start = ["mx_mp_dmz_s2_activity_start"];
    audio_utility::setmusicset("dmz_trap_start", dmz_trap_start);
    dmz_trap_approach = ["mx_mp_dmz_s2_activity_tension"];
    audio_utility::setmusicset("dmz_trap_approach", dmz_trap_approach);
    dmz_trap_drill = ["mx_mp_dmz_s2_activity_action_loop2"];
    audio_utility::setmusicset("dmz_trap_drill", dmz_trap_drill);
  }
}

function function_30ef73178214a066() {
  br_infil_intro_classic = ["mx_mp_br_infil_1_classic"];
  audio_utility::setmusicset("br_infil_intro_classic", br_infil_intro_classic);
  br_gulag_lose_classic = ["mx_mp_br_gulag_lose_classic"];
  audio_utility::setmusicset("br_gulag_lose_classic", br_gulag_lose_classic);
  br_gulag_win_classic = ["mx_mp_br_gulag_win_classic"];
  audio_utility::setmusicset("br_gulag_win_classic", br_gulag_win_classic);
  br_ring_low_classic = ["mx_mp_br_circle_close_low_1_classic", "mx_mp_br_circle_close_low_2_classic"];
  audio_utility::setmusicset("br_ring_low_classic", br_ring_low_classic);
  br_ring_med_classic = ["mx_mp_br_circle_close_med_1_classic", "mx_mp_br_circle_close_med_2_classic"];
  audio_utility::setmusicset("br_ring_med_classic", br_ring_med_classic);
  br_ring_high_classic = ["mx_mp_br_circle_close_high_1_classic", "mx_mp_br_circle_close_high_2_classic"];
  audio_utility::setmusicset("br_ring_high_classic", br_ring_high_classic);
  br_ring_final_classic = ["mx_mp_br_circle_close_final_loop_1_classic", "mx_mp_br_circle_close_final_loop_2_classic"];
  audio_utility::setmusicset("br_ring_final_classic", br_ring_final_classic);
  br_exfil_intro1_classic = ["mx_mp_br_exfil1_classic"];
  audio_utility::setmusicset("br_exfil_intro1_classic", br_exfil_intro1_classic);
  br_exfil_intro2_classic = ["mx_mp_br_exfil2_classic"];
  audio_utility::setmusicset("br_exfil_intro2_classic", br_exfil_intro2_classic);
  br_exfil_intro3_classic = ["mx_mp_br_exfil3_classic"];
  audio_utility::setmusicset("br_exfil_intro3_classic", br_exfil_intro3_classic);
  br_exfil_intro4_classic = ["mx_mp_br_exfil4_classic"];
  audio_utility::setmusicset("br_exfil_intro4_classic", br_exfil_intro4_classic);
  br_exfil_intro5_classic = ["mx_mp_br_exfil5_classic"];
  audio_utility::setmusicset("br_exfil_intro5_classic", br_exfil_intro5_classic);
  br_exfil_intro6_classic = ["mx_mp_br_exfil6_classic"];
  audio_utility::setmusicset("br_exfil_intro6_classic", br_exfil_intro6_classic);
  br_exfil_intro7_classic = ["mx_mp_br_exfil6_classic"];
  audio_utility::setmusicset("br_exfil_intro7_classic", br_exfil_intro7_classic);
  br_cq_element_classic = ["mx_mp_br_cq_elementfound_1_classic", "mx_mp_br_cq_elementfound_2_classic", "mx_mp_br_cq_elementfound_3_classic"];
  audio_utility::setmusicset("br_cq_element_classic", br_cq_element_classic);
  br_cq_bomb_armed_classic = ["mx_mp_br_cq_bombarmed_1_classic"];
  audio_utility::setmusicset("br_cq_bomb_armed_classic", br_cq_bomb_armed_classic);
  dmz_infil_classic = ["iw9_mp_dmz_infil1_classic", "iw9_mp_dmz_infil2_classic", "iw9_mp_dmz_infil3_classic", "iw9_mp_dmz_infil4_classic", "iw9_mp_dmz_infil5_classic"];
  audio_utility::setmusicset("dmz_infil_classic", dmz_infil_classic);
  dmz_activity_start_classic = ["iw9_mp_dmz_activity_start_classic"];
  audio_utility::setmusicset("dmz_activity_start_classic", dmz_activity_start_classic);
  dmz_activity_tension_classic = ["iw9_mp_dmz_activity_tension_classic"];
  audio_utility::setmusicset("dmz_activity_tension_classic", dmz_activity_tension_classic);
  dmz_activity_action_classic = ["iw9_mp_dmz_activity_action_classic"];
  audio_utility::setmusicset("dmz_activity_action_classic", dmz_activity_action_classic);
  dmz_activity_win_classic = ["iw9_mp_dmz_activity_won_classic"];
  audio_utility::setmusicset("dmz_activity_win_classic", dmz_activity_win_classic);
  dmz_activity_lose_classic = ["iw9_mp_dmz_activity_lose_classic"];
  audio_utility::setmusicset("dmz_activity_lose_classic", dmz_activity_lose_classic);
  dmz_exfil_start_classic = ["iw9_mp_dmz_exfil1_classic", "iw9_mp_dmz_exfil2_classic"];
  audio_utility::setmusicset("dmz_exfil_start_classic", dmz_exfil_start_classic);
  dmz_stronghold_unlock_classic = ["dmz_stronghold_unlock_classic"];
  audio_utility::setmusicset("dmz_stronghold_unlock_classic", dmz_stronghold_unlock_classic);
  dmz_elimination_start_classic = ["dmz_elimination_accept_classic"];
  audio_utility::setmusicset("dmz_elimination_start_classic", dmz_elimination_start_classic);
  dmz_elimination_approach_classic = ["dmz_elimination_approach_classic"];
  audio_utility::setmusicset("dmz_elimination_approach_classic", dmz_elimination_approach_classic);
  dmz_elimination_win_classic = ["dmz_elimination_kill_classic"];
  audio_utility::setmusicset("dmz_elimination_win_classic", dmz_elimination_win_classic);
  dmz_geigersearch_pickups_classic = ["dmz_geigersearch_pickups_classic"];
  audio_utility::setmusicset("dmz_geigersearch_pickups_classic", dmz_geigersearch_pickups_classic);
  dmz_hostage_start_classic = ["dmz_fortress_hostage_contract_classic"];
  audio_utility::setmusicset("dmz_hostage_start_classic", dmz_hostage_start_classic);
  dmz_hostage_approach_classic = ["dmz_fortress_hostage_approach_classic"];
  audio_utility::setmusicset("dmz_hostage_approach_classic", dmz_hostage_approach_classic);
  dmz_hostage_breach_classic = ["dmz_stronghold_unlock_classic"];
  audio_utility::setmusicset("dmz_hostage_breach_classic", dmz_hostage_breach_classic);
  dmz_hostage_rescue_classic = ["dmz_fortress_hostage_rescue_classic"];
  audio_utility::setmusicset("dmz_hostage_rescue_classic", dmz_hostage_rescue_classic);
  dmz_hostage_rescue_failed_classic = ["dmz_fortress_hostage_rescuefailed_classic"];
  audio_utility::setmusicset("dmz_hostage_rescue_failed_classic", dmz_hostage_rescue_failed_classic);
  dmz_trap_start_classic = ["dmz_trap_assigned_classic"];
  audio_utility::setmusicset("dmz_trap_start_classic", dmz_trap_start_classic);
  dmz_trap_approach_classic = ["dmz_trap_approach_classic"];
  audio_utility::setmusicset("dmz_trap_approach_classic", dmz_trap_approach_classic);
  dmz_trap_drill_classic = ["dmz_trap_drill_classic"];
  audio_utility::setmusicset("dmz_trap_drill_classic", dmz_trap_drill_classic);
  dmz_train_safe_drill_classic = ["mx_mp_dmz_safecracker_train_loop"];
  audio_utility::setmusicset("dmz_train_safe_drill_classic", dmz_train_safe_drill_classic);
  zc_zone_streak_classic = ["zc_points_streak_classic"];
  audio_utility::setmusicset("zc_zone_streak_main_classic", zc_zone_streak_classic);
}

function init_mp_musicbank() {
  self endon(#"disconnect");

  if(!isbrgamemode()) {
    self.var_3d4f0a3ba4fe5c90 = [];
    thread function_60ac6296939041e1();
  }
}

function function_60ac6296939041e1() {
  if(getdvarint(@ "current_season") == 3 && self.musicpack != 1) {
    function_4b0e3b325692d17c("mp_season03", "allies");
    function_4b0e3b325692d17c("mp_season03", "axis");

    if(game_utility::getgametype() == "xfire") {
      function_4b0e3b325692d17c("mp_season03", "team_three");
    }

    return;
  }

  alliesfaction = teams::getteamvoiceinfix("allies");
  axisfaction = teams::getteamvoiceinfix("axis");

  if(game_utility::getgametype() == "xfire") {
    var_29b1b38079a271f0 = teams::getteamvoiceinfix("team_three");
    function_b8cb1eebc0ef382(alliesfaction, "allies");
    function_b8cb1eebc0ef382(axisfaction, "axis");
    function_b8cb1eebc0ef382(var_29b1b38079a271f0, "team_three");
    return;
  }

  if(game_utility::getgametype() == "koth_horde") {
    function_4b0e3b325692d17c("mp_mode_hordepoint", "allies");
    function_4b0e3b325692d17c("mp_mode_hordepoint", "axis");
    return;
  }

  function_b8cb1eebc0ef382(alliesfaction, "allies");
  function_b8cb1eebc0ef382(axisfaction, "axis");
}

function function_b8cb1eebc0ef382(factionname, teamname) {
  if(self.musicpack == 1) {
    switch (factionname) {
      case #"hash_af17f86d59bb3d35":
        function_4b0e3b325692d17c("mp_faction_tf141_classic", teamname);
        break;
      case #"hash_20abb6900079e8a3":
        function_4b0e3b325692d17c("mp_faction_rangers_classic", teamname);
        break;
      case #"hash_b4f27b89f5a78a00":
        function_4b0e3b325692d17c("mp_faction_navyseals_classic", teamname);
        break;
      case #"hash_d73ed93ff1b09b71":
        function_4b0e3b325692d17c("mp_faction_opfor_classic", teamname);
        break;
      case #"hash_521188a1f4fac07":
        function_4b0e3b325692d17c("mp_faction_spetsnaz_classic", teamname);
        break;
      case #"hash_bfb1c034c59a88dc":
        function_4b0e3b325692d17c("mp_faction_militia_classic", teamname);
        break;
      default:
        function_4b0e3b325692d17c("mp_default", teamname);
        break;
    }

    return;
  }

  switch (factionname) {
    case #"hash_af17f86d59bb3d35":
      function_4b0e3b325692d17c("mp_faction_tf141", teamname);
      break;
    case #"hash_20abb6900079e8a3":
      function_4b0e3b325692d17c("mp_faction_rangers", teamname);
      break;
    case #"hash_b4f27b89f5a78a00":
      function_4b0e3b325692d17c("mp_faction_navyseals", teamname);
      break;
    case #"hash_d73ed93ff1b09b71":
      function_4b0e3b325692d17c("mp_faction_opfor", teamname);
      break;
    case #"hash_521188a1f4fac07":
      function_4b0e3b325692d17c("mp_faction_spetsnaz", teamname);
      break;
    case #"hash_bfb1c034c59a88dc":
      function_4b0e3b325692d17c("mp_faction_militia", teamname);
      break;
    default:
      function_4b0e3b325692d17c("mp_default", teamname);
      break;
  }
}

function function_4b0e3b325692d17c(str_musicbank, teamname, var_4e05935674a0d30a) {
  if(isDefined(getscriptbundle("musicbank:" + str_musicbank))) {
    if(isDefined(teamname)) {
      self.var_3d4f0a3ba4fe5c90["musicbank_" + teamname] = str_musicbank;
      audio_utility::function_23f0ab01b3a03ad1("musicbank", str_musicbank, getscriptbundle("musicbank:" + str_musicbank));
    } else {
      self.var_3d4f0a3ba4fe5c90["musicbank"] = str_musicbank;
      audio_utility::function_23f0ab01b3a03ad1("musicbank", str_musicbank, getscriptbundle("musicbank:" + str_musicbank));
    }

    return;
  }

  self.var_3d4f0a3ba4fe5c90["musicbank"] = str_musicbank;
  audio_utility::function_23f0ab01b3a03ad1("musicbank", str_musicbank, getscriptbundle("musicbank:" + str_musicbank));
}

function function_4f9033c0e67a1519(var_81a83c79d2f5dd53) {
  musicevent = function_d8fb7da7ab1b73ab(var_81a83c79d2f5dd53);

  if(isDefined(musicevent)) {
    musicstate = utility::array_random(musicevent.musicstates);
    self setplayermusicstate(musicstate.statename);
  }
}

function function_d8fb7da7ab1b73ab(var_81a83c79d2f5dd53) {
  if(!isDefined(var_81a83c79d2f5dd53) || var_81a83c79d2f5dd53 == "") {
    return;
  }

  if(self.team == "allies") {
    if(!isDefined(self.var_12ed7e995784703c["musicbank_allies"])) {
      return;
    }

    musicbank = audio_utility::function_72015cb5d5677cad("musicbank", self.var_12ed7e995784703c["musicbank_allies"]);
  } else if(self.team == "axis") {
    if(!isDefined(self.var_12ed7e995784703c["musicbank_axis"])) {
      return;
    }

    musicbank = audio_utility::function_72015cb5d5677cad("musicbank", self.var_12ed7e995784703c["musicbank_axis"]);
  } else if(self.team == "team_three" && isDefined(self.var_12ed7e995784703c["musicbank_team_three"])) {
    if(!isDefined(self.var_12ed7e995784703c["musicbank_team_three"])) {
      return;
    }

    musicbank = audio_utility::function_72015cb5d5677cad("musicbank", self.var_12ed7e995784703c["musicbank_team_three"]);
  } else {
    return;
  }

  if(!isDefined(musicbank)) {
    return;
  }

  foreach(event in musicbank.musicevent) {
    if(event.eventid == var_81a83c79d2f5dd53) {
      return event;
    }
  }
}

function function_676f55eabe22905() {
  callback::add(#"player_spawned", &onplayerspawned);
  level thread onplayerconnect();
  level thread musiccontroller();
  level thread ongameended();

  if(game_utility::getgametype() == "gwai") {
    setDvar(@ "hash_58a078a367c02ab3", 1);
    setDvar(@ "hash_c5d765aefb9658bd", 1500);
  }
}

function onplayerconnect() {
  for(;;) {
    level waittill(#"connected", player);
    musicpack = player getplayerdata("common", "commonCustomization", "musicbox");
    player.musicpack = musicpack;

    if(game_utility::getgametype() == "dmz") {
      player thread function_8b86bab2e449bacc();
    }

    player thread init_mp_musicbank();
    player thread watchhostmigration();
    player.needtoplayintro = 1;
    player setsoundsubmix("mp_cer_prematch");
  }
}

function onplayerspawned(params) {
  setdvarifuninitialized(@ "hash_61e9133b2e499a6c", 0);

  if(isai(self)) {
    return;
  }

  if(self.needtoplayintro) {
    thread dointro();
    self.needtoplayintro = undefined;
  }
}

function function_8b86bab2e449bacc() {
  self endon(#"disconnect");
  var_4b04f83f2691708b = game_utility::getgametype() == "dmz";
  var_f1ceb4f39d95aff1 = getdvarint(@ "hash_9c43b60485fbd92e", 0) == 0;

  if(!var_4b04f83f2691708b) {
    return;
  }

  if(getdvarint(@ "hash_61e9133b2e499a6c")) {
    dmz_infil_classic = audio_utility::function_d4d265f3dcd0a13c("dmz_infil_classic");
    self setplayermusicstate(dmz_infil_classic);
  } else {
    dmz_infil = audio_utility::function_d4d265f3dcd0a13c("dmz_infil");
    self setplayermusicstate(dmz_infil);
  }

  if(var_f1ceb4f39d95aff1) {
    while(!flags::gameflag("prematch_done")) {
      if(level.infilcompleted || isnumber(level.matchcountdowntime) && level.matchcountdowntime <= 3) {
        break;
      }

      waitframe();
    }

    waitframe();
  }

  if(isDefined(level.prematchperiod)) {
    while(!flags::gameflag("prematch_done")) {
      waitframe();
    }
  }

  waittillframeend();
  self setplayermusicstate("");
}

function waitcountdown() {
  level endon(#"host_migration_begin");
  self endon(#"disconnect");

  for(;;) {
    if(flags::gameflag("prematch_done")) {
      self notify(#"luinotifyserver", "matchReady");
      return;
    }

    wait 1;
  }
}

function dointro() {
  level endon(#"game_ended");
  level endon(#"host_migration_begin");
  self endon(#"disconnect");
  var_4b04f83f2691708b = game_utility::getgametype() == "dmz";

  if(var_4b04f83f2691708b) {
    return;
  }

  while(level.ingraceperiod > 15) {
    waitframe();
  }

  if(!isDefined(level.infilvotiming) && game_utility_mp::teamhasinfil(self.team) && game["roundsPlayed"] == 0) {
    level.infilvotiming = 1;
  }

  if(isDefined(game["trial"]["tries_remaining"]) && game["trial"]["tries_remaining"] < 3) {
    return;
  }

  if(level.script == "mp_m_speed") {
    waiting = 0;
  } else {
    waiting = !flags::gameflag("prematch_done") && (!game_utility_mp::isroundbased() || game_utility_mp::isfirstround());
  }

  if(game_utility::getgametype() == "ctf") {
    thread prematch_music();
  }

  if(waiting) {
    thread waitcountdown();
    thread prematch_music();
    self setsoundsubmix("iw9_mp_core_prematch");

    for(;;) {
      self waittill(#"luinotifyserver", result, value);

      if(result == "matchReady") {
        break;
      }
    }
  }

  self clearsoundsubmix("iw9_mp_core_prematch", 2);

  if(level.infilvotiming) {
    flags::gameflagwait("prematch_done");
    wait 1.5;
  }
}

function function_3afb6eaa3b8e17d6(submix_override) {
  self endon(#"disconnect");

  if(!isPlayer(self)) {
    return;
  }

  if(isDefined(submix_override)) {
    self.submix = submix_override;
  } else {
    var_1de29f483a185a21 = [];
    var_1de29f483a185a21[var_1de29f483a185a21.size] = "mp_infil_mix_musicheavy";
    var_1de29f483a185a21[var_1de29f483a185a21.size] = "mp_infil_mix_normal";
    var_18c9fa8ddd4daeee = var_1de29f483a185a21.size;
    var_8417a1e7c9a34056 = randomint(var_18c9fa8ddd4daeee);
    self.submix = var_1de29f483a185a21[var_8417a1e7c9a34056];
  }

  if(isDefined(self.team) && self.team != "spectator") {
    thread function_4f9033c0e67a1519("mp_infil");
    self.playedinfilmusic = 1;
    wait 15;

    if(isent(self) && isPlayer(self)) {
      self clearclienttriggeraudiozone(3);
      return;
    }

    return;
  }
}

function prematch_music() {
  self endon(#"disconnect");

  if(flags::gameflag("prematch_done")) {
    return;
  }

  level waittill(#"hash_595072808d02f453");

  if(!level.splitscreen && !isDefined(self.playedinfilmusic) || level.splitscreen && !isDefined(level.playedstartingmusic)) {
    if(!self issplitscreenplayer() || self issplitscreenplayerprimary()) {
      if(isDefined(self.team) && self.team != "spectator" && game_utility::getgametype() != "arm" && game_utility::getgametype() != "conflict" && !game_utility_mp::isroundbased()) {
        mapname = getDvar(@ "g_mapname");

        if(mapname == "mp_gunsmith_gl") {
          self setplayermusicstate("");
        } else if(game_utility::getgametype() == "training_course") {
          level waittill(#"prematch_over");

          if(self.team == "allies") {
            if(ismusicenabled()) {
              thread function_4f9033c0e67a1519("mp_spawn");
            }

            self.nosuspensemusic = 1;
          } else {
            if(ismusicenabled()) {
              thread function_4f9033c0e67a1519("mp_spawn");
            }

            self.nosuspensemusic = 1;
          }
        } else if(game_utility::getgametype() == "ballmode") {
          if(game["roundsPlayed"] == 0) {
            if(self.team == "allies") {
              if(ismusicenabled()) {
                thread function_4f9033c0e67a1519("mp_spawn");
              }

              self.nosuspensemusic = 1;
            } else {
              if(ismusicenabled()) {
                thread function_4f9033c0e67a1519("mp_spawn");
              }

              self.nosuspensemusic = 1;
            }
          }
        } else if(self.team == "allies") {
          if(ismusicenabled()) {
            thread function_4f9033c0e67a1519("mp_spawn");
          }

          self.nosuspensemusic = 1;
        } else {
          if(ismusicenabled()) {
            thread function_4f9033c0e67a1519("mp_spawn");
          }

          self.nosuspensemusic = 1;
        }
      }

      if(game_utility_mp::isroundbased() && isDefined(game["roundsPlayed"]) && game["roundsPlayed"] == 0) {
        if(self.team == "allies") {
          if(ismusicenabled()) {
            thread function_4f9033c0e67a1519("mp_spawn");
          }

          self.nosuspensemusic = 1;
        } else {
          if(ismusicenabled()) {
            thread function_4f9033c0e67a1519("mp_spawn");
          }

          self.nosuspensemusic = 1;
        }
      }

      if(game_utility::getgametype() == "ctf" && isDefined(game["roundsPlayed"]) && game["roundsPlayed"] != 0) {
        if(self.team == "allies") {
          if(ismusicenabled()) {
            thread function_4f9033c0e67a1519("mp_spawn");
          }
        } else if(ismusicenabled()) {
          thread function_4f9033c0e67a1519("mp_spawn");
        }
      }

      if((game_utility::getgametype() == "arm" || game_utility::getgametype() == "conflict") && !isDefined(level.playedstartingmusic)) {
        if(self.team == "allies") {
          if(ismusicenabled()) {
            thread function_4f9033c0e67a1519("mp_spawn");
          }

          self.nosuspensemusic = 1;
        } else {
          if(ismusicenabled()) {
            thread function_4f9033c0e67a1519("mp_spawn");
          }

          self.nosuspensemusic = 1;
        }
      }

      if(game_utility::getgametype() == "arena" && isDefined(game["roundsPlayed"]) && game["roundsPlayed"] == 0) {
        thread function_4f9033c0e67a1519("mp_prematch_gunfight");
      }

      if(game_utility::getgametype() == "xfire" && isDefined(game["roundsPlayed"]) && game["roundsPlayed"] == 0) {
        thread function_4f9033c0e67a1519("mp_prematch_gunfight");
      }
    }

    if(level.splitscreen) {
      level.playedstartingmusic = 1;
    }

    thread suspensemusic_reset(20);
  }
}

function watchhostmigration() {
  self endon(#"disconnect");
  level endon(#"grace_period_ending");

  while(true) {
    level waittill(#"host_migration_begin");
    var_4b8f91dea101926c = level.ingraceperiod;
    level waittill(#"host_migration_end");

    if(var_4b8f91dea101926c) {
      thread dointro();
    }
  }
}

function dmz_activity_start(players) {
  dmz_activity_start = audio_utility::function_d4d265f3dcd0a13c("dmz_activity_start");
  dmz_activity_start_classic = audio_utility::function_d4d265f3dcd0a13c("dmz_activity_start_classic");
  audio_utility::function_6a0ed3b9fb942369(players, dmz_activity_start, undefined, undefined, dmz_activity_start_classic);
}

function dmz_activity_tension(players) {
  dmz_activity_tension = audio_utility::function_d4d265f3dcd0a13c("dmz_activity_tension");
  dmz_activity_tension_classic = audio_utility::function_d4d265f3dcd0a13c("dmz_activity_tension_classic");
  audio_utility::function_6a0ed3b9fb942369(players, dmz_activity_tension, undefined, undefined, dmz_activity_tension_classic);
}

function function_80fd7be5e8ada7a4(players) {
  dmz_activity_action = audio_utility::function_d4d265f3dcd0a13c("dmz_activity_action");
  dmz_activity_action_classic = audio_utility::function_d4d265f3dcd0a13c("dmz_activity_action_classic");
  audio_utility::function_6a0ed3b9fb942369(players, dmz_activity_action, undefined, undefined, dmz_activity_action_classic);
}

function dmz_activity_win(players) {
  dmz_activity_win = audio_utility::function_d4d265f3dcd0a13c("dmz_activity_win");
  dmz_activity_win_classic = audio_utility::function_d4d265f3dcd0a13c("dmz_activity_win_classic");
  audio_utility::function_6a0ed3b9fb942369(players, dmz_activity_win, undefined, undefined, dmz_activity_win_classic);
}

function dmz_activity_lose(players) {
  dmz_activity_lose = audio_utility::function_d4d265f3dcd0a13c("dmz_activity_lose");
  dmz_activity_lose_classic = audio_utility::function_d4d265f3dcd0a13c("dmz_activity_lose_classic");
  audio_utility::function_6a0ed3b9fb942369(players, dmz_activity_lose, undefined, undefined, dmz_activity_lose_classic);
}

function ongameended() {
  level waittill(#"hash_fd59437961aec2ea", winner);

  if(!isDefined(winner) || isDefined(level.endmusicplayed)) {
    return;
  }

  if(isbrgamemode() && game_utility::getgametype() != "plunder") {
    return;
  }

  if(!ismusicenabled()) {
    return;
  }

  if(game_utility::getgametype() == "xfire") {
    function_9a3b72487af76e28(winner);
  } else if(level.teambased) {
    if(level.splitscreen) {
      foreach(player in level.players) {
        if(player issplitscreenplayer() && !player issplitscreenplayerprimary()) {
          continue;
        }

        player damage_effects::function_e8cba6f10a4635e9();

        if(winner == player.team) {
          player thread function_4f9033c0e67a1519("mp_victory");
        } else {
          player thread function_4f9033c0e67a1519("mp_defeat");
        }

        player setsoundsubmix("mp_matchend_music", 2);
      }
    } else {
      foreach(player in level.players) {
        player damage_effects::function_e8cba6f10a4635e9();
        player setsoundsubmix("mp_matchend_music", 2);

        if(winner == player.team) {
          player thread function_4f9033c0e67a1519("mp_victory");
          continue;
        }

        player thread function_4f9033c0e67a1519("mp_defeat");
      }
    }
  } else {
    foreach(player in level.players) {
      player damage_effects::function_e8cba6f10a4635e9();
      player setsoundsubmix("mp_matchend_music", 2);
      player setplayermusicstate("");

      if(player issplitscreenplayer() && !player issplitscreenplayerprimary()) {
        continue;
      }

      if(isstring(winner) && (winner == "tie" || winner == "none")) {
        continue;
      }

      assert(isstring(winner) || isstring(winner.team), "<dev string:x24>");

      if(isstring(winner) && winner == player.team || !isstring(winner) && isDefined(winner.team) && winner.team == player.team) {
        player thread function_4f9033c0e67a1519("mp_victory");
        continue;
      }

      player thread function_4f9033c0e67a1519("mp_defeat");
    }
  }

  level.endmusicplayed = 1;
}

function function_9a3b72487af76e28(winner) {
  foreach(player in level.players) {
    if(player issplitscreenplayer() && !player issplitscreenplayerprimary()) {
      continue;
    }

    player damage_effects::function_e8cba6f10a4635e9();
    player setsoundsubmix("mp_matchend_music", 2);

    if(winner == player.team) {
      player thread function_4f9033c0e67a1519("mp_victory");
      continue;
    }

    player thread function_4f9033c0e67a1519("mp_defeat");
  }
}

function midpoint_music(winning_team) {
  thread stopsuspensemusic();

  foreach(player in level.players) {
    if(winning_team == player.team) {
      player thread function_4f9033c0e67a1519("mp_midpoint_winning");
      continue;
    }

    player thread function_4f9033c0e67a1519("mp_midpoint_losing");
  }

  wait 25;
  thread suspensemusic();
}

function dominating_music(dominating_team) {
  if(level.dominating_music == 1) {
    return;
  }

  thread stopsuspensemusic();

  foreach(player in level.players) {
    if(dominating_team == player.team) {
      player thread function_4f9033c0e67a1519("mp_dominating");
      continue;
    }

    player thread function_4f9033c0e67a1519("mp_dominated");
  }

  level.dominating_music = 1;
  wait 25;
  level.dominating_music = 0;
  thread suspensemusic();
}

function bombplanted_music() {
  if(level.bombtimer > 44) {
    waittime = level.bombtimer - 45;
    wait waittime;

    foreach(player in level.players) {
      player thread function_4f9033c0e67a1519("mp_bombplant");
    }
  } else if(isDefined(level.bombtimer)) {
    waittime = level.bombtimer - 30;

    if(waittime < 0) {
      waittime = 0;
    }

    wait waittime;

    foreach(player in level.players) {
      player thread function_4f9033c0e67a1519("mp_bombplant30");
    }
  }

  level.bombplanted_music = 1;
}

function musiccontroller() {
  level endon(#"game_ended");

  if(!isDefined(level.musicenabled)) {
    level.musicenabled = 1;
  }

  thread suspensemusic();
  level waittill(#"match_ending_soon", reason);
  assert(isDefined(reason));

  if(level.roundlimit == 1 || game["roundsPlayed"] == level.roundlimit - 1 || level.gametypebundle.scoringstrategy == #"teamscores") {
    if(!level.splitscreen) {
      if(reason == "time") {
        if(level.teambased) {
          if(game["teamScores"]["allies"] > game["teamScores"]["axis"]) {
            if(ismusicenabled()) {
              thread timelimitmusic("allies");
            }
          } else if(game["teamScores"]["axis"] > game["teamScores"]["allies"]) {
            if(ismusicenabled()) {
              thread timelimitmusic("axis");
            }
          } else if(ismusicenabled()) {
            thread timelimitmusic("draw");
          }
        } else if(ismusicenabled()) {
          foreach(player in level.players) {
            player thread function_4f9033c0e67a1519("mp_timesup_winning");
          }
        }
      } else if(reason == "score") {
        if(level.teambased && game_utility::getgametype() != "arena") {
          if(game["teamScores"]["allies"] > game["teamScores"]["axis"]) {
            if(ismusicenabled()) {
              foreach(player in level.players) {
                if(player.team == "allies") {
                  player thread function_4f9033c0e67a1519("mp_round_winning");
                  continue;
                }

                player thread function_4f9033c0e67a1519("mp_round_losing");
              }
            }
          } else if(game["teamScores"]["axis"] > game["teamScores"]["allies"]) {
            if(ismusicenabled()) {
              foreach(player in level.players) {
                if(player.team == "allies") {
                  player thread function_4f9033c0e67a1519("mp_round_losing");
                  continue;
                }

                player thread function_4f9033c0e67a1519("mp_round_winning");
              }
            }
          }
        } else {
          winningplayer = gamescore::gethighestscoringplayer();
          excludelist[0] = winningplayer;

          if(ismusicenabled()) {
            foreach(player in level.players) {
              if(winningplayer.pers["team"] == player.team) {
                player thread function_4f9033c0e67a1519("mp_round_winning");
                continue;
              }

              player thread function_4f9033c0e67a1519("mp_round_losing");
            }
          }
        }
      }
    }

    return;
  }

  if(game_utility::getgametype() != "arena") {
    clearmusicstate();
  }
}

function timelimitmusic(team) {
  self endon(#"game_ended");
  level notify(#"hash_94e235a6ed948fda");

  if(game_utility::getgametype() != "arena") {
    foreach(player in level.players) {
      if(team == player.team) {
        player thread function_4f9033c0e67a1519("mp_timesup_winning");
        continue;
      }

      player thread function_4f9033c0e67a1519("mp_timesup_losing");
    }
  }
}

function headquarters_newhq_music() {
  stopsuspensemusic();

  foreach(player in level.players) {
    player thread function_4f9033c0e67a1519("mp_hq_new");
  }
}

function headquarters_captured_music() {
  level endon(#"hash_b6ab8f06828835fb");
  stopsuspensemusic();

  foreach(player in level.players) {
    player thread function_4f9033c0e67a1519("mp_captured");
    level.hq_captured_music = 1;
    wait 60;
    level.hq_captured_music = 0;
  }
}

function headquarters_deactivate_music(claimteam) {
  stopsuspensemusic();

  if(level.hq_captured_music) {
    level notify(#"hash_b6ab8f06828835fb");
    level.hq_captured_music = 0;

    foreach(player in level.players) {
      if(claimteam == player.team) {
        player thread function_4f9033c0e67a1519("mp_destroyed_pos");
        continue;
      }

      player thread function_4f9033c0e67a1519("mp_destroyed_neg");
    }
  }
}

function function_ec864b719af336e8(claimteam) {
  stopsuspensemusic();

  foreach(player in level.players) {
    if(claimteam == player.team) {
      player thread function_4f9033c0e67a1519("mp_destroyed_pos");
      continue;
    }

    player thread function_4f9033c0e67a1519("mp_destroyed_neg");
  }
}

function infected_music() {
  infected = audio_utility::function_d4d265f3dcd0a13c("infected");
  self setplayermusicstate(infected);
}

function suspensemusic(var_6bd46b1c763f6812) {
  if(!ismusicenabled()) {
    return;
  }

  mapname = getDvar(@ "g_mapname");

  if(mapname == "mp_gunsmith_gl") {
    return;
  }

  level endon(#"game_ended");
  level endon(#"match_ending_soon");
  level endon(#"hash_94e235a6ed948fda");

  if(level.nosuspensemusic) {
    return;
  }

  wait 30;

  if(var_6bd46b1c763f6812) {
    wait 120;
  }

  for(;;) {
    wait randomfloatrange(75, 120);

    if(level.nosuspensemusic) {
      return;
    }

    if(!game["inLiveLobby"]) {
      foreach(player in level.players) {
        player thread function_4f9033c0e67a1519("mp_suspense");
      }
    }
  }
}

function suspensemusic_reset(waittime) {
  wait waittime;
  self.nosuspensemusic = undefined;
}

function stopsuspensemusic() {
  level notify(#"hash_94e235a6ed948fda");

  if(level.cursuspsensetrack.size == 2) {
    clearmusicstate();
  }
}

function enablemusic() {
  if(level.musicenabled == 0) {
    thread suspensemusic();
  }

  level.musicenabled++;
}

function disablemusic() {
  if(!isDefined(level.musicenabled)) {
    level.musicenabled = 0;
    return;
  }

  if(level.musicenabled > 0) {
    level.musicenabled--;

    if(level.musicenabled == 0) {
      stopsuspensemusic();
    }
  }
}

function round_end_music(winner, endreasontext, endreasontextloss) {
  if(isDefined(level.endmusicplayed)) {
    return;
  }

  if(level.halftimetype == "halftime" && level.roundlimit && game["roundsPlayed"] * 2 == level.roundlimit) {
    setmusicstate("mus_mp_halftime");
    return;
  }

  if(level.playovertime) {
    setmusicstate("mus_mp_halftime");
    return;
  }

  if(level.halftimetype == "halftime" && !level.roundlimit) {
    foreach(player in level.players) {
      var_2f851687006bedf = getDvar(@ "hash_cbe7c358c50968ba");

      if(winner == "allies") {
        if(game_utility::getgametype() != "arena") {
          if(player.team == "allies") {
            if(getdvarint(@ "hash_61e9133b2e499a6c") && var_2f851687006bedf != "") {
              roundwin_allies = audio_utility::function_d4d265f3dcd0a13c("roundwin_allies_" + var_2f851687006bedf);
              player setplayermusicstate(roundwin_allies);
            } else {
              roundwin_allies = audio_utility::function_d4d265f3dcd0a13c("roundwin_allies");
              player setplayermusicstate(roundwin_allies);
            }
          } else if(getdvarint(@ "hash_61e9133b2e499a6c") && var_2f851687006bedf != "") {
            roundloss_axis = audio_utility::function_d4d265f3dcd0a13c("roundloss_axis_" + var_2f851687006bedf);
            player setplayermusicstate(roundloss_axis);
          } else {
            roundloss_axis = audio_utility::function_d4d265f3dcd0a13c("roundloss_axis");
            player setplayermusicstate(roundloss_axis);
          }
        } else if(getdvarint(@ "hash_61e9133b2e499a6c") && var_2f851687006bedf != "") {
          roundendmusictype = getarenaroundendmusictype();
          var_e1768bc135388ab1 = audio_utility::function_d4d265f3dcd0a13c("gunfight_roundwin_" + roundendmusictype + "_" + var_2f851687006bedf);
          player setplayermusicstate(var_e1768bc135388ab1);
        } else {
          roundendmusictype = getarenaroundendmusictype();
          var_e1768bc135388ab1 = audio_utility::function_d4d265f3dcd0a13c("gunfight_roundwin_" + roundendmusictype);
          player setplayermusicstate(var_e1768bc135388ab1);
        }

        continue;
      }

      if(winner == "axis") {
        if(game_utility::getgametype() != "arena") {
          if(player.team == "allies") {
            if(getdvarint(@ "hash_61e9133b2e499a6c") && var_2f851687006bedf != "") {
              roundloss_allies = audio_utility::function_d4d265f3dcd0a13c("roundloss_allies_" + var_2f851687006bedf);
              player setplayermusicstate(roundloss_allies);
            } else {
              roundloss_allies = audio_utility::function_d4d265f3dcd0a13c("roundloss_allies");
              player setplayermusicstate(roundloss_allies);
            }
          } else if(getdvarint(@ "hash_61e9133b2e499a6c") && var_2f851687006bedf != "") {
            roundwin_axis = audio_utility::function_d4d265f3dcd0a13c("roundwin_axis_" + var_2f851687006bedf);
            player setplayermusicstate(roundwin_axis);
          } else {
            roundwin_axis = audio_utility::function_d4d265f3dcd0a13c("roundwin_axis");
            player setplayermusicstate(roundwin_axis);
          }
        } else if(getdvarint(@ "hash_61e9133b2e499a6c") && var_2f851687006bedf != "") {
          roundendmusictype = getarenaroundendmusictype();
          var_50e04b9fe9d02802 = audio_utility::function_d4d265f3dcd0a13c("gunfight_roundloss_" + roundendmusictype + "_" + var_2f851687006bedf);
          player setplayermusicstate(var_50e04b9fe9d02802);
        } else {
          roundendmusictype = getarenaroundendmusictype();
          var_50e04b9fe9d02802 = audio_utility::function_d4d265f3dcd0a13c("gunfight_roundloss_" + roundendmusictype);
          player setplayermusicstate(var_50e04b9fe9d02802);
        }

        continue;
      }

      if(game_utility::getgametype() != "arena") {
        if(getdvarint(@ "hash_61e9133b2e499a6c") && var_2f851687006bedf != "") {
          rounddraw_music = audio_utility::function_d4d265f3dcd0a13c("rounddraw_" + var_2f851687006bedf);
          player setplayermusicstate(rounddraw_music);
        } else {
          player setplayermusicstate("mp_round_draw_playlist");
        }

        continue;
      }

      if(getdvarint(@ "hash_61e9133b2e499a6c") && var_2f851687006bedf != "") {
        roundendmusictype = getarenaroundendmusictype();
        var_e1768bc135388ab1 = audio_utility::function_d4d265f3dcd0a13c("gunfight_roundwin_" + roundendmusictype + "_" + var_2f851687006bedf);
        player setplayermusicstate(var_e1768bc135388ab1);
        continue;
      }

      roundendmusictype = getarenaroundendmusictype();
      var_e1768bc135388ab1 = audio_utility::function_d4d265f3dcd0a13c("gunfight_roundwin_" + roundendmusictype);
      player setplayermusicstate(var_e1768bc135388ab1);
    }

    return;
  }

  if(level.halftimetype == "halftime" && game_utility::getgametype() == "dd" && !game_utility_mp::hitroundlimit()) {
    foreach(player in level.players) {
      var_2f851687006bedf = getDvar(@ "hash_cbe7c358c50968ba");

      if(winner == "allies") {
        if(player.team == "allies") {
          if(getdvarint(@ "hash_61e9133b2e499a6c") && var_2f851687006bedf != "") {
            roundwin_allies = audio_utility::function_d4d265f3dcd0a13c("roundwin_allies_" + var_2f851687006bedf);
            player setplayermusicstate(roundwin_allies);
          } else {
            roundwin_allies = audio_utility::function_d4d265f3dcd0a13c("roundwin_allies");
            player setplayermusicstate(roundwin_allies);
          }
        } else if(getdvarint(@ "hash_61e9133b2e499a6c") && var_2f851687006bedf != "") {
          roundloss_axis = audio_utility::function_d4d265f3dcd0a13c("roundloss_axis_" + var_2f851687006bedf);
          player setplayermusicstate(roundloss_axis);
        } else {
          roundloss_axis = audio_utility::function_d4d265f3dcd0a13c("roundloss_axis");
          player setplayermusicstate(roundloss_axis);
        }

        continue;
      }

      if(winner == "axis") {
        if(player.team == "allies") {
          if(getdvarint(@ "hash_61e9133b2e499a6c") && var_2f851687006bedf != "") {
            roundloss_allies = audio_utility::function_d4d265f3dcd0a13c("roundloss_allies_" + var_2f851687006bedf);
            player setplayermusicstate(roundloss_allies);
          } else {
            roundloss_allies = audio_utility::function_d4d265f3dcd0a13c("roundloss_allies");
            player setplayermusicstate(roundloss_allies);
          }
        } else if(getdvarint(@ "hash_61e9133b2e499a6c") && var_2f851687006bedf != "") {
          roundwin_axis = audio_utility::function_d4d265f3dcd0a13c("roundwin_axis_" + var_2f851687006bedf);
          player setplayermusicstate(roundwin_axis);
        } else {
          roundwin_axis = audio_utility::function_d4d265f3dcd0a13c("roundwin_axis");
          player setplayermusicstate(roundwin_axis);
        }

        continue;
      }

      if(getdvarint(@ "hash_61e9133b2e499a6c") && var_2f851687006bedf != "") {
        rounddraw_music = audio_utility::function_d4d265f3dcd0a13c("rounddraw_" + var_2f851687006bedf);
        player setplayermusicstate(rounddraw_music);
        continue;
      }

      player setplayermusicstate("mp_round_draw_playlist");
    }
  }
}

function function_c540d1df8b9526eb(winner) {
  thread stopsuspensemusic();

  foreach(player in level.players) {
    if(winner == "tie") {
      player thread function_4f9033c0e67a1519("mp_round_draw_" + getarenaroundendmusictype());
      continue;
    }

    if(winner == player.team) {
      player thread function_4f9033c0e67a1519("mp_round_win_" + getarenaroundendmusictype());
      continue;
    }

    player thread function_4f9033c0e67a1519("mp_round_loss_" + getarenaroundendmusictype());
  }
}

function function_37fbef08acd408ba(generic) {
  thread stopsuspensemusic();

  if(isDefined(generic)) {
    foreach(player in level.players) {
      player thread function_4f9033c0e67a1519("mp_overtime");
    }

    return;
  }

  foreach(player in level.players) {
    player thread function_4f9033c0e67a1519("mp_overtime");
  }
}

function getarenaroundendmusictype() {
  musictype = "early";
  mostroundswon = 0;

  foreach(entry in level.teamnamelist) {
    roundswon = game["roundsWon"][entry];

    if(roundswon > mostroundswon) {
      mostroundswon = roundswon;
    }
  }

  if(mostroundswon > 0) {
    perc = mostroundswon / level.winlimit;

    if(perc <= 0.34) {
      musictype = "early";
    } else if(perc >= 0.34 && perc <= 0.67) {
      musictype = "mid";
    } else {
      musictype = "late";
    }
  }

  return musictype;
}

function ismusicenabled() {
  return level.musicenabled > 0;
}

function function_99ad828ca6bd744a() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  stopsuspensemusic();

  if(!isDefined(self.music_value)) {
    self.music_value = 0;
  }

  if(!isDefined(self.var_fc9529640a328861)) {
    self.var_fc9529640a328861 = 0;
  }

  if(!isDefined(self.music_time)) {
    self.music_time = 0;
  }

  while(true) {
    music_diff = self.music_value - self.var_fc9529640a328861;

    if(self.music_value >= 0) {
      self.var_fc9529640a328861 = self.music_value;
    }

    iprintln("current music diff is " + music_diff);

    if(music_diff > 0) {
      if(music_diff > 1 && music_diff < 6) {
        if(!isDefined(self.music_low)) {
          thread function_93ef6e03d957c973();
        }
      } else if(music_diff >= 6 && music_diff <= 15) {
        if(!isDefined(self.music_med)) {
          thread function_82666403cb609cfb();
        }
      } else if(music_diff > 15) {
        if(!isDefined(self.music_high)) {
          thread function_44001b14d8cd046f();
        }
      }
    }

    if(music_diff < 0) {
      if(music_diff <= -5 && music_diff > -10) {
        if(isDefined(self.music_med) || isDefined(self.music_high) || isDefined(self.music_low)) {
          self setsoundsubmix("iw9_mp_musictest_fadeout", 4);
          self notify(#"hash_31827d57b0ccbabf");
          self notify(#"hash_2a8c5357ad56da37");
          self notify(#"hash_180c192569319173");
          self.music_low = undefined;
          self.music_high = undefined;
          self.music_med = undefined;
          wait self.music_time + 10;

          if(self.music_value >= 0) {
            self.var_fc9529640a328861 = self.music_value;
          }

          self stoplocalsound("mus_iw9_mpmusictest_ambient1_intro");
          self clearsoundsubmix("iw9_mp_musictest_fadeout", 2);
        }
      } else if(music_diff < -10) {
        if(isDefined(self.music_med) || isDefined(self.music_high)) {
          self playlocalsound("mus_iw9_mpmusictest_hit1_intro");
        }

        if(isDefined(self.music_med) || isDefined(self.music_high) || isDefined(self.music_low)) {
          self setsoundsubmix("iw9_mp_musictest_fadeout", 2);
          self notify(#"hash_31827d57b0ccbabf");
          self notify(#"hash_2a8c5357ad56da37");
          self notify(#"hash_180c192569319173");
          self.music_low = undefined;
          self.music_high = undefined;
          self.music_med = undefined;
          wait self.music_time + 10;

          if(self.music_value >= 0) {
            self.var_fc9529640a328861 = self.music_value;
          }

          self stoplocalsound("mus_iw9_mpmusictest_ambient1_intro");
          self clearsoundsubmix("iw9_mp_musictest_fadeout", 2);
        }
      }
    }

    if(self.music_value >= 0) {
      self.music_value -= 0.5;
    }

    if(self.music_value < 0) {
      self.music_value = 0;
    }

    iprintln("current music value is " + self.music_value);
    wait 2;

    if(self.music_time > 0) {
      self.music_time -= 2;

      if(self.music_time < 0) {
        self.music_time = 0;
      }
    }
  }
}

function function_93ef6e03d957c973() {
  self endon(#"disconnect");
  self endon(#"hash_31827d57b0ccbabf");
  level endon(#"game_ended");

  if(!isDefined(self.music_low)) {
    self.music_low = 1;
    self playlocalsound("mus_iw9_mpmusictest_ambient1_intro");
    iprintln("adding low music");
    self.music_time = 25;
    wait self.music_time;
    iprintln("low music state cleared");
    self.music_low = undefined;
  }
}

function function_82666403cb609cfb() {
  self endon(#"disconnect");
  self endon(#"hash_2a8c5357ad56da37");
  level endon(#"game_ended");

  if(isDefined(self.music_high)) {
    self.music_high = 1;
    self.music_med = 1;
    self clearsoundsubmix("iw9_mp_musictest_fadeout", 2);
    self setplayermusicstate("");
    self notify(#"hash_180c192569319173");
    iprintln("adding med music");
    self.music_time = 21;
    wait self.music_time;
    iprintln("music states cleared");
    self.music_high = undefined;
    self.music_med = undefined;
    return;
  }

  self.music_med = 1;
  self clearsoundsubmix("iw9_mp_musictest_fadeout", 2);
  self setplayermusicstate("iw9_mpmusictest_perc1");
  iprintln("adding med music");
  self.music_time = 21;
  wait self.music_time - 2;
  self setsoundsubmix("iw9_mp_musictest_fadeout", 2);
  self stopplayermusicstate("iw9_mpmusictest_perc1");
  wait self.music_time + 2;
  iprintln("med music state cleared");
  self.music_med = undefined;
}

function function_44001b14d8cd046f() {
  self endon(#"disconnect");
  self endon(#"hash_180c192569319173");
  level endon(#"game_ended");

  if(isDefined(self.music_med)) {
    self.music_high = 1;
    self.music_med = 1;
    self setplayermusicstate("");
    self clearsoundsubmix("iw9_mp_musictest_fadeout", 2);
    self notify(#"hash_2a8c5357ad56da37");
    iprintln("adding high music");
    self.music_time = 31;
    wait self.music_time;
    iprintln("music states cleared");
    self.music_high = undefined;
    self.music_med = undefined;
    return;
  }

  self.music_high = 1;
  self clearsoundsubmix("iw9_mp_musictest_fadeout", 2);
  self setplayermusicstate("iw9_mpmusictest_bass1");
  iprintln("adding high music");
  self.music_time = 30.5;
  wait self.music_time - 2;
  self setsoundsubmix("iw9_mp_musictest_fadeout", 2);
  self stopplayermusicstate("iw9_mpmusictest_bass1");
  wait self.music_time + 2;
  iprintln("high music state cleared");
  self.music_high = undefined;
}