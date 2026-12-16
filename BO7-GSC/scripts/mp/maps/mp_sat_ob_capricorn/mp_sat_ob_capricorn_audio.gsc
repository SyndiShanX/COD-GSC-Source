/*****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_ob_capricorn\mp_sat_ob_capricorn_audio.gsc
*****************************************************************************/

#using script_194f8050b4a6d3a1;
#using script_1b56c93663a131b8;
#using script_2ac9beb1e2a3768f;
#using script_40e20f7a89e97828;
#using script_7e49e414c2648d6f;
#using script_df8c162c8d4de02;
#using scripts\common\utility;

#namespace namespace_ffc2a71e3b519b58;

function private function_b840cf6bb7f160dc(var_dafe4dc0a58bbd2c) {}

function main() {
  level thread function_e1b608a9f3b728d2();
}

function function_e1b608a9f3b728d2() {
  snd::start_init(&_start);
  snd::wait_init();
  function_ffd9703f7faa0b76();
}

function _start(start_point) {
  assert(start_point == level.current_activity.dataobjects["<dev string:x24>"].value, "<dev string:x35>");
  level thread music(start_point);

  switch (start_point) {
    case #"hash_525bc73e3e444835":
    case #"hash_549d1d5505de2c52":
    case #"hash_81d8b8dafba06929":
    case #"hash_8720a935265d0d5f":
      level thread hijack();
      break;
    case #"hash_4f98713871a79664":
    case #"hash_5ca0050b592acd9b":
    case #"hash_5ca0060b592acf2e":
    case #"hash_6f01176b6b24737a":
    case #"hash_8b3c8ca43cfb331c":
    case #"hash_b56e4ee817ff7b0c":
    case #"hash_d1556795f64d8f5b":
    case #"hash_dda68f0ca89dccbc":
      level thread function_6d89b49cdac3d185();
      break;
    case #"hash_471b81705f3a6ae1":
      level thread Chase();
      break;
    case #"hash_1e424b137ea94b25":
    case #"hash_6d0cf6e06145d40b":
    case #"hash_7f5d1c930c951cf4":
    case #"hash_8f798b6ea2c0c2de":
      level thread function_be88959112eb0d0c();
      break;
    case #"hash_6d1d25e06152e9fb":
    case #"hash_889749ce037e1c86":
      level thread Roof(start_point);
      break;
    case #"hash_3dd1b0578ff495b1":
      break;
    case #"hash_6d961012822f635":
    default:

      snd::function_7a77574e2157fbce("<dev string:x67>" + start_point + "<dev string:x86>");

      break;
  }
}

function function_ffd9703f7faa0b76() {}

function private function_2f8bab071e3e576a(var_dafe4dc0a58bbd2c) {}

function private function_a800759e29404fb3(state, squad) {
  switch (state) {
    case #"hash_1c39674e5b0de0f3":
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_capricorn_yacht_stealth_lp");
      break;
    case #"hash_9e02cd4a0f3ca981":
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_capricorn_yacht_combat_lp");
      break;
    case #"hash_3015d6b4c9f55525":
    case #"hash_7b6614415d1b2e48":
    default:
      break;
  }
}

function music(start) {
  level endon(#"game_ended");

  if(snd::did_once("capricorn_audio::music")) {
    return;
  }

  current_activity = namespace_6d6019dc2e6fcbab::function_887b5f3679586641();
  var_75d307dc39c381ca = snd::function_7a86238ee2359651(current_activity);
  squad = teams::function_72b89edf6b47c40a(var_75d307dc39c381ca[0]);
  start = current_activity.type;
  assert(isPlayer(var_75d307dc39c381ca[0]));
  assert(snd::issquad(squad));

  switch (start) {
    default:

      snd::function_7a77574e2157fbce("<dev string:x88>" + start + "<dev string:x86>");

    case #"hash_170d85383e7762b5":
      utility::flag_wait("flag_capricorn_infil_completed");
    case #"hash_525bc73e3e444835":
    case #"hash_81d8b8dafba06929":
      namespace_6d6019dc2e6fcbab::function_54ea0af205a8525f(squad, &function_a800759e29404fb3);
      utility::waittill_any("cap_igc_started");
      namespace_6d6019dc2e6fcbab::function_9decba9f8c0cb18(squad);
      namespace_6d6019dc2e6fcbab::function_933c60716cce0c4e(squad, "mx_capricorn_dead_escort");
    case #"hash_8720a935265d0d5f":
      while(!isDefined(level.var_cfabb5f5e2963e56)) {
        waitframe();
      }

      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_capricorn_yacht_combat_lp");
    case #"hash_549d1d5505de2c52":
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_capricorn_miniboss_lp");
      utility::flag_wait("flag_computer_throttle_begin");
      wait 1;
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      utility::flag_wait("forge_crash_cinematic_completed");
    case #"hash_5ca0050b592acd9b":
    case #"hash_5ca0060b592acf2e":
    case #"hash_8b3c8ca43cfb331c":
    case #"hash_b56e4ee817ff7b0c":
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_capricorn_lockdown_combat_lp");
      utility::flag_wait("flag_forge_restricted_elevator");
    case #"hash_4f98713871a79664":
    case #"hash_d1556795f64d8f5b":
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_capricorn_reach_the_computer_lp");
      utility::flag_wait("flag_restricted_quantum_computer_interact_completed");
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_capricorn_objective_complete");
      utility::flag_wait("flag_restricted_area_twin_drive_acquired");
    case #"hash_1e424b137ea94b25":
    case #"hash_471b81705f3a6ae1":
    case #"hash_6d0cf6e06145d40b":
    case #"hash_6f01176b6b24737a":
    case #"hash_7f5d1c930c951cf4":
    case #"hash_8f798b6ea2c0c2de":
    case #"hash_dda68f0ca89dccbc":
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_capricorn_garage_escape_lp");
      utility::flag_wait("roji_roof_elevator_interact_inside_done");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
    case #"hash_6d1d25e06152e9fb":
      utility::flag_wait("elevator_reached_roof");
      utility::flag_wait("flag_roof_gunship_first_appearance");
      wait 8;
    case #"hash_889749ce037e1c86":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_capricorn_skyline_combat_lp", 3, 118, 4, 16, 32);
      utility::flag_wait("flag_vo_emp_planting");
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_capricorn_skyline_emp_defend_lp", 3, 118, 2, 4, 16);
      utility::flag_wait("flag_audio_emp_explode");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      utility::flag_wait("flag_start_crash_anim");
      wait 1.8;
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_capricorn_skyline_exfil_lp", 4, 118, 4, 4, 16);
      utility::flag_wait("flag_vo_roof_exfil");
      wait 4.5;
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
    case #"hash_6d961012822f635":
    case #"hash_3dd1b0578ff495b1":
      break;
  }
}

function function_959c14409cd93823(alias) {
  level notify(#"cap_igc_started");
  var_86f100484f789b85 = spawnStruct();
  var_86f100484f789b85.var_95ac9c61d1ce0449 = snd::play(alias, var_86f100484f789b85.entity);
  level utility::waittill_any("flag_igc_ended", "scene_skip_fade_start");
  snd::stop(var_86f100484f789b85.var_95ac9c61d1ce0449);
}

function private function_aff84df1540f582e(var_dafe4dc0a58bbd2c) {}

function hijack() {}

function function_b259141b5aa7eeee() {
  level endon(#"game_ended");
  audio_utility::function_f8fa1bfbdb18edb5(level.players, "mp_sat_ob_capricorn_hijack_start_music_duck");
  level utility::waittill_any("hijack_stealth_lost", "flag_hijack_hatch_opened");
  audio_utility::function_5b885ff87a1180d4(level.players, "mp_sat_ob_capricorn_hijack_start_music_duck");
}

function private function_86fa82510710c7d9(var_dafe4dc0a58bbd2c) {}

function function_6d89b49cdac3d185() {}

function function_651013b66eeaa979() {
  level endon(#"hash_e9d8f99b4699a0e2");
  level endon(#"game_ended");

  while(true) {
    wait 4;
    snd::play("emt_forge_alarm_indu", (-6837, -25377, 939));
    snd::play("emt_forge_alarm_indu", (-7515, -26288, 783));
    snd::play("emt_forge_alarm_indu", (-7483, -24528, 761));
    snd::play("emt_forge_alarm_corp", (-7877, -23277, 851));
    snd::play("emt_forge_alarm_corp", (-6730, -23720, 833));
    snd::play("emt_forge_alarm_corp", (-5970, -22666, 825));
    snd::play("emt_forge_alarm_corp", (-5702, -23302, 914));
  }
}

function function_7a41d84cc84c11e2() {
  level endon(#"game_ended");
  audio_utility::function_f8fa1bfbdb18edb5(level.players, "mp_sat_ob_capricorn_restricted_area_start_music_duck", 6);
  level utility::waittill_any("flag_restricted_enter_cooling_room", "vo_restricted_area_cooling_room_started");
  audio_utility::function_5b885ff87a1180d4(level.players, "mp_sat_ob_capricorn_restricted_area_start_music_duck", 3);
}

function function_ed847a2000673574(struct) {
  var_7acdbf1675d9d75d = snd::play("emt_security_area_decode_lp", struct);
  level waittill(#"hash_13dd60af9caba3ce");
  var_7acdbf1675d9d75d = snd::stop(var_7acdbf1675d9d75d, 0);
  var_7acdbf1675d9d75d = snd::play("emt_security_area_decode_stop", struct);
}

function function_2ddf9442133d01ae(origin) {
  snd::play("emt_forge_robot_attack_warn", origin);
}

function function_9e5691439028c657() {
  snd::play("dx_wc_corn_cfrg_gpa1_elevatorunavailables", (-6720, -25402, 680));
}

function function_43582e4ab39b18d9() {
  snd::play("dx_wc_corn_cfrg_gpa1_turretshieldingtestr", (-6772, -23813, 894));
}

function function_38dad91c7a2f349e() {
  snd::play("dx_wc_corn_crst_gpa1_2048bitkeydetectedde", (-13215, -63284, 140));
}

function function_2ff8989577abc3ce() {
  snd::play("dx_wc_corn_crst_gpa1_2048bitkeydecryption", (-13215, -63284, 140));
}

function function_f91f4c7051e3eb95() {
  snd::play("dx_wc_corn_cgar_tsub_japaneseshelterinpla", (-12149, -59088, 87));
}

function function_25940a9db64c5ef9() {
  level endon(#"hash_2cd1d3ee6f6b3f19");
  level endon(#"game_ended");
  time = 60;

  while(time >= 31) {
    snd::play("evt_emp_timer2_60s");
    wait 1;
    time -= 1;
  }

  while(time >= 16 && time <= 30) {
    snd::play("evt_emp_timer2_30s");
    wait 1;
    time -= 1;
  }

  while(time <= 15) {
    snd::play("evt_emp_timer2_10s");
    wait 1;
    time -= 1;
  }
}

function private function_7cb5dba78e3fca28(var_dafe4dc0a58bbd2c) {}

function Chase() {}

function private function_afd65107fdc9d4d8(var_dafe4dc0a58bbd2c) {}

function function_be88959112eb0d0c() {}

function function_51804a8f7fa5669f(origin) {
  snd::play("emt_roji_office_elevator", origin);
}

function function_a7b5b55c35ddcc4(origin) {
  snd::play("emt_roji_office_elevator_arrive", origin);
}

function function_b6af3d091facf18d(origin) {
  snd::play("emt_roji_office_elevator_ascend", origin);
}

function private function_304cd2aaf72a17a4(var_dafe4dc0a58bbd2c) {}

function Roof(start) {
  assert(isstring(start));

  switch (start) {
    case #"hash_6d1d25e06152e9fb":
    default:
      utility::flag_wait("flag_roof_gunship_first_appearance");
      assert(isent(level.Capricorn.var_44d8dab742939c6c));
      wait 0.9;
      snd::play("veh_vtol_warship_takeoff", level.Capricorn.var_44d8dab742939c6c);
      wait 5;
    case #"hash_889749ce037e1c86":
      audio_utility::function_f8fa1bfbdb18edb5(level.players, "mp_sat_ob_capricorn_roof", 20);

      if(start == "OB_CAPRICORN_ROOF") {
        return;
      }

      utility::flag_wait("flag_vtol_crash_done");
      audio_utility::function_5b885ff87a1180d4(level.players, "mp_sat_ob_capricorn_roof", 3);
      utility::flag_wait("flag_vo_roof_exfil");
      wait 5;
      audio_utility::function_f8fa1bfbdb18edb5(level.players, "solo_cin_igc_music_voiceover", 5, 0.75);
      level utility::flag_wait("flag_exfil_vo_complete");
      wait 2;
      audio_utility::function_5b885ff87a1180d4(level.players, "solo_cin_igc_music_voiceover", 1);
      break;
  }
}

function function_8ba0df2dc7d45480() {
  level endon(#"game_ended");
  audio_utility::function_f8fa1bfbdb18edb5(level.players, "mp_sat_ob_capricorn_vtol_deafen");
  level utility::flag_wait("flag_roof_gunship_first_appearance");
  audio_utility::function_5b885ff87a1180d4(level.players, "mp_sat_ob_capricorn_vtol_deafen", 0.8);
}

function function_1759d7be335cfc85() {
  level endon(#"game_ended");

  while(true) {
    level utility::flag_wait("flag_reinforcement_spawn_completed");
    audio_utility::function_f8fa1bfbdb18edb5(level.players, "mp_sat_ob_capricorn_roof_reinforcements", 2);
    level utility::flag_wait("flag_reinforcement_over");
    audio_utility::function_5b885ff87a1180d4(level.players, "mp_sat_ob_capricorn_roof_reinforcements", 2);
  }
}

function function_a788173f443fabc2() {
  level endon(#"game_ended");

  while(true) {
    level waittill(#"flag_vo_emp_planting");
    audio_utility::function_f8fa1bfbdb18edb5(level.players, "mp_sat_ob_capricorn_roof_reinforcements", 2);
    level waittill(#"flag_vtol_crash_done");
    audio_utility::function_5b885ff87a1180d4(level.players, "mp_sat_ob_capricorn_roof_reinforcements", 2);
  }
}

function function_9abff8fa716db965(player) {
  assert(isPlayer(player));
  level endon(#"game_ended");
  player endon(#"disconnect");
  wait 0.5;
  player setsoundsubmix("mp_sat_ob_capricorn_emp_explode", 0.01);
  wait 5;
  player clearsoundsubmix("mp_sat_ob_capricorn_emp_explode", 3);
  level utility::flag_set("flag_audio_emp_finished");
}

function function_4189698a498d8703() {
  level endon(#"game_ended");
  audio_utility::function_f8fa1bfbdb18edb5(level.players, "mp_sat_ob_capricorn_roof_vtol_crash");
  level waittill(#"flag_vtol_crash_done");
  wait 3;
  audio_utility::function_5b885ff87a1180d4(level.players, "mp_sat_ob_capricorn_roof_vtol_crash", 3);
}

function function_fd50fb5f7c965eb(origin) {
  snd::play("emt_cap_hatch_open", origin);
}

function function_4c1fa399f9b361f3(origin) {
  snd::play("emt_forge_elevator_button_deny", origin);
}

function function_fe35739e161d0c5d(origin) {
  snd::play("emt_forge_elevator_button_accept", origin);
}

function function_4537eb28a10b8825(origin) {
  snd::play("emt_forge_elevator_approach", origin);
}

function function_3ed9b3c2d81f1d99(origin) {
  snd::play("emt_forge_elevator_descend", origin);
}

function function_6575cf46ebbefa5(origin) {
  snd::play("emt_forge_elevator_open", origin);
}

function function_e5ef3603af687f1b(origin) {
  snd::play("emt_forge_computer_interact", origin);
}

function function_670936664ad677aa(origin) {
  snd::play("emt_forge_security_shutter", origin);
}