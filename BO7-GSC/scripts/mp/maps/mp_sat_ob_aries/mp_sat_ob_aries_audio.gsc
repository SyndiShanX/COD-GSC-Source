/*********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_ob_aries\mp_sat_ob_aries_audio.gsc
*********************************************************************/

#using script_194f8050b4a6d3a1;
#using script_1b56c93663a131b8;
#using script_2ac9beb1e2a3768f;
#using script_40e20f7a89e97828;
#using script_7e49e414c2648d6f;
#using scripts\common\utility;

#namespace namespace_f5fc7cc26a37fd25;

function private function_b840cf6bb7f160dc(var_dafe4dc0a58bbd2c) {}

function main() {
  level thread function_e1b608a9f3b728d2();
}

function function_e1b608a9f3b728d2() {
  snd::start_init(&_start);
  snd::wait_init();
}

function _start(start_point) {
  assert(start_point == level.current_activity.dataobjects["<dev string:x24>"].value, "<dev string:x35>");
  level thread music(start_point);

  switch (start_point) {
    case #"hash_3938c4cdd4f05e0a":
    case #"hash_9786430c59a9218d":
    case #"hash_aef6f8182a5bdf18":
    case #"hash_ca5e4960c19b904e":
    case #"hash_d49f68a476061d2d":
      level thread River();
      break;
    case #"hash_70325e5531003b6e":
    case #"hash_922a3f6047094a28":
    case #"hash_9636030ca4f50443":
    case #"hash_a85612170100cc5e":
    case #"hash_cbbffcf7074053ec":
      level thread nightmare();
      break;
    case #"hash_36e452d7b752a103":
    case #"hash_40127f13f3b695c9":
    case #"hash_4791d3f2c7e01b33":
    case #"hash_7e8dbaf25e517919":
    case #"hash_8cb19dc7c4a32e66":
      level thread boss();
      break;
    case #"hash_3dd1b0578ff495b1":
      break;
    case #"hash_2f4bc8a8112c4b4d":
    case #"hash_72c4cd57a6f55f65":
    case #"hash_eecca2d05b7cb055":
      break;
    case #"hash_6d961012822f635":
    default:

      snd::function_7a77574e2157fbce("<dev string:x67>" + start_point + "<dev string:x86>");

      break;
  }
}

function private function_2f8bab071e3e576a(var_dafe4dc0a58bbd2c) {}

function private function_8925e8da38e14a77(squad) {
  if(snd::issquad(squad)) {
    var_ce294a7649afea08 = [];
    var_71fb0c81864f5043 = [];

    foreach(player in squad.players) {
      var_4d5ae7fc5f30fc6b = getaiarrayinradius(player.origin, 1500);
      var_ce294a7649afea08 = arraycombineunique(var_ce294a7649afea08, var_4d5ae7fc5f30fc6b);
    }

    foreach(ent in var_ce294a7649afea08) {
      if(isent(ent.enemy) && arraycontains(squad.players, ent.enemy)) {
        var_71fb0c81864f5043[var_71fb0c81864f5043.size] = ent;
      }
    }

    if(var_71fb0c81864f5043.size > 0) {
      return true;
    }
  }

  return false;
}

function private function_2a7c47727d7d1507(state, squad) {
  switch (state) {
    case #"hash_1c39674e5b0de0f3":
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_aries_angola_idle_lp");
      break;
    case #"hash_9e02cd4a0f3ca981":
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_aries_angola_combat_lp");
      break;
    case #"hash_3015d6b4c9f55525":
    case #"hash_7b6614415d1b2e48":
    default:
      break;
  }
}

function music(start) {
  level endon(#"game_ended");

  if(snd::did_once("aries_audio::music")) {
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

    case #"hash_9786430c59a9218d":
    case #"hash_aef6f8182a5bdf18":
    case #"hash_ca5e4960c19b904e":
    case #"hash_d49f68a476061d2d":
      wait 2;
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_aries_angola_idle_lp", 6, 115, 0, 8, 24);
      wait 3;
      namespace_6d6019dc2e6fcbab::function_54ea0af205a8525f(squad, &function_2a7c47727d7d1507);
    case #"hash_3938c4cdd4f05e0a":
      utility::flag_wait("flag_river_barge_activity_begin");
      namespace_6d6019dc2e6fcbab::function_54ea0af205a8525f(squad, &function_2a7c47727d7d1507);
      squad.snd.var_35c267332123d366 = &function_8925e8da38e14a77;
      utility::flag_wait("flag_barge_vines_cleared");
      utility::flag_wait("flag_river_village_finalwave_spawned");
      snd::function_c401f0837df862eb();
      namespace_6d6019dc2e6fcbab::function_9decba9f8c0cb18(squad);
      squad.snd.var_35c267332123d366 = undefined;
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_aries_angola_combat_lp");
      utility::flag_wait("flag_river_village_finalwave_defeated");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
    case #"hash_70325e5531003b6e":
      utility::flag_wait("flag_aries_nightmare_intro_start");
      utility::flag_wait("flag_aries_nightmare_intro_complete");
    case #"hash_a85612170100cc5e":
      snd::function_c401f0837df862eb(squad);
      wait 3;
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_aries_fresh_hell_lp", 0, 120, 4, 8, 12);
      utility::flag_wait("flag_aries_nightmare_maze_intro_combat_complete");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      utility::flag_wait("flg_nmr_woods_memory_1_starting");
      wait 1.5;
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_aries_exposition", 6, 80, 1, 4, 16);
      utility::flag_wait("flg_nmr_woods_memory_1_complete");
      wait 2;
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
    case #"hash_9636030ca4f50443":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_aries_fresh_hell_lp", 0, 120, 4, 8, 12);
      utility::flag_wait("flag_aries_nightmare_maze_complete");
      utility::flag_wait("flag_aries_nightmare_tower_entered");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
    case #"hash_922a3f6047094a28":
      utility::flag_wait("flg_nmr_woods_memory_2_starting");
      wait 0.1;
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_aries_exposition", 6, 80, 1, 4, 16);
      utility::flag_wait("flag_nm_tower_woods_memory_02_narration_complete");
      wait 5;
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      utility::flag_wait("flag_aries_nightmare_tower_water_raise_start");
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_aries_rising_tide_lp", 6, 80, 4, 16, 24);
      utility::flag_wait("flag_nm_tower_weakpoints_set_a_complete");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      utility::flag_wait("flag_aries_nightmare_tower_complete");
    case #"hash_cbbffcf7074053ec":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_aries_to_the_box_lp", 3, 95, 0, 32, 32);
      utility::flag_wait("flag_aries_nightmare_crashsite_complete");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
    case #"hash_8cb19dc7c4a32e66":
      utility::flag_wait("flag_aries_boss_intro_start");
      utility::flag_wait("flag_aries_boss_intro_end");
    case #"hash_40127f13f3b695c9":
    case #"hash_4791d3f2c7e01b33":
    case #"hash_7e8dbaf25e517919":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_aries_boss_flower_lp", 7, 105, 2, 32, 32);
      utility::flag_wait("aries_boss_phasethree_complete");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
    case #"hash_36e452d7b752a103":
      utility::flag_wait("flag_aries_boss_outro_start");
      utility::flag_wait("flag_aries_boss_outro_end");
    case #"hash_6d961012822f635":
    case #"hash_3dd1b0578ff495b1":
      break;
    case #"hash_2f4bc8a8112c4b4d":
    case #"hash_72c4cd57a6f55f65":
    case #"hash_eecca2d05b7cb055":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_aries_boss_flower_lp", 7, 105, 2, 32, 32);
      break;
  }
}

function private function_b52971d807b65870(var_dafe4dc0a58bbd2c) {}

function River() {}

function function_b0501522ce363884() {
  var_8e929b413f4a5fe9 = snd::play("evt_aries_jungle_intro_dist_gunfire_01", (-8170, -6893, 1525));
  snd::await (var_8e929b413f4a5fe9);
  wait 2;
  var_8e9298413f4a5950 = snd::play("evt_aries_jungle_intro_dist_gunfire_02_lp", (-8170, -6893, 1525));
  level utility::flag_wait("flag_jungle_audio_ambient_gunfire_stop");
  snd::stop(var_8e9298413f4a5950, 1.5);
  var_472b6964c0678e56 = snd::play("evt_aries_jungle_intro_dist_gunfire_03", (-7139, -4166, 1890));
}

function function_6e2c9dd3c2a93378(var_be8ba0881d6c60d7) {
  if(isDefined(var_be8ba0881d6c60d7)) {
    switch (var_be8ba0881d6c60d7) {
      case #"hash_4b092a5f936cb351":
        snd::play("evt_aries_room_01_rumble_lr", (4234, 1011, 3178));
        break;
      case #"hash_4b09275f936cae98":
        snd::play("evt_aries_room_02_rumble_lr", (1844, -4200, 2320));
        break;
      case #"hash_4b09285f936cb02b":
        snd::play("evt_aries_room_03_rumble_lr", (5075, -3719, 2968));
        break;
    }
  }
}

function private function_6b6b4e933e175987(var_dafe4dc0a58bbd2c) {}

function nightmare() {}

function function_ee01595d02ff5e1f() {
  snd::play("evt_aries_container_maze_intro", (-26394, 15390, 249));
}

function function_6a50d2fd579ff2db() {
  snd::play("evt_aries_container_constrict_left_far", (-26275, 14066, 238));
  snd::play("evt_aries_container_constrict_left_close", (-26282, 13450, 498));
  snd::play("evt_aries_container_constrict_right_close", (-26545, 13678, 273));
  snd::play("evt_aries_container_constrict_right_far", (-26527, 13450, 154));
}

function function_8b9d91955461101d() {
  snd::play("evt_aries_encounter_containers_move", (-26424, 12202, 163));
}

function function_8c0738b67a9c7cf4() {
  snd::play("evt_aries_container_sequence_b_open", (-26531, 12511, 148));
}

function function_344308701ab3439b() {
  snd::play("evt_aries_container_tower_transition_close", (-32910, 12719, 442));
}

function function_650914567ca4936f() {
  snd::play("evt_gem_memory_gunshot", (-34218, 13204, 668));
}

function function_29eb8215bdbb044d(var_3c6e4a0c8a5d936e) {
  snd::play("evt_aries_container_barge_start", var_3c6e4a0c8a5d936e);
  var_9fee767cbc13501 = snd::play("evt_aries_container_wtr_rising_lp_01", var_3c6e4a0c8a5d936e);
  var_9fee467cbc12e68 = snd::play("evt_aries_container_wtr_rising_lp_02", var_3c6e4a0c8a5d936e);
  var_9fee567cbc1309b = snd::play("evt_aries_container_wtr_rising_lp_03", var_3c6e4a0c8a5d936e);
  var_9feea67cbc13b9a = snd::play("evt_aries_container_wtr_rising_lp_04", var_3c6e4a0c8a5d936e);
  var_9feeb67cbc13dcd = snd::play("evt_aries_container_wtr_rising_lp_05", var_3c6e4a0c8a5d936e);
  utility::flag_wait("flag_aries_nightmare_tower_water_raise_complete");
  snd::play("evt_aries_container_barge_stop", var_3c6e4a0c8a5d936e);
  snd::stop(var_9fee767cbc13501);
  snd::stop(var_9fee467cbc12e68);
  snd::stop(var_9fee567cbc1309b);
  snd::stop(var_9feea67cbc13b9a);
  snd::stop(var_9feeb67cbc13dcd);
}

function function_6b17b966d7327acd() {
  utility::flag_wait("flag_nm_audio_waterfalls_start");
  var_86cb9627f2ae715e = snd::play("amb_emt_aries_nm_waterfall_cont_01", (-34934, 12950, 765));
  snd::line_attach(var_86cb9627f2ae715e, self, (-34934, 12950, 765), (-34842, 12943, 456));
  var_86cb9527f2ae6f2b = snd::play("amb_emt_aries_nm_waterfall_cont_02", (-34455, 13249, 466));
  snd::line_attach(var_86cb9527f2ae6f2b, self, (-34455, 13249, 466), (-34615, 13362, 2050));
  var_86cb9427f2ae6cf8 = snd::play("amb_emt_aries_nm_waterfall_cont_03", (-34108, 13721, 571));
  snd::line_attach(var_86cb9427f2ae6cf8, self, (-34108, 13721, 571), (-34098, 13867, 2199));
  var_86cb9b27f2ae7c5d = snd::play("amb_emt_aries_nm_waterfall_cont_04", (-33691, 12624, 456));
  snd::line_attach(var_86cb9b27f2ae7c5d, self, (-33691, 12624, 456), (-33550, 12485, 2938));
  var_86cb9a27f2ae7a2a = snd::play("amb_emt_aries_nm_waterfall_cont_05", (-34196, 12249, 477));
  snd::line_attach(var_86cb9a27f2ae7a2a, self, (-34196, 12249, 477), (-34231, 12134, 1295));
  var_86cb9927f2ae77f7 = snd::play("amb_emt_aries_nm_waterfall_cont_06", (-34378, 12640, 438));
  snd::line_attach(var_86cb9927f2ae77f7, self, (-34378, 12640, 438), (-34553, 12446, 2005));
  utility::flag_wait("flag_aries_nightmare_tower_water_level_90");
  snd::stop(var_86cb9627f2ae715e);
  snd::stop(var_86cb9527f2ae6f2b);
  snd::stop(var_86cb9427f2ae6cf8);
  snd::stop(var_86cb9b27f2ae7c5d);
  snd::stop(var_86cb9a27f2ae7a2a);
  snd::stop(var_86cb9927f2ae77f7);
}

function function_f6cbf058f9afe425() {
  snd::play("evt_aries_container_combat_start_indicator");
}

function function_6da7cb25be5201da() {
  snd::play("evt_aries_container_combat_indicator");
}

function function_29eb5c1d2739622a() {
  snd::play("evt_aries_crashsite_transition_close", (-35431, 13218, 4615));
}

function private function_ba8021505edb3d1f(var_dafe4dc0a58bbd2c) {}

function boss() {}

function function_4c710b4033251aae() {
  foreach(player in level.players) {
    player setsoundsubmix("mp_sat_ob_aries_boss_phase_scream_intro");
  }
}

function function_6ccd783a813a8dde() {
  foreach(player in level.players) {
    player clearsoundsubmix("mp_sat_ob_aries_boss_phase_scream_intro", 0.5);
  }
}