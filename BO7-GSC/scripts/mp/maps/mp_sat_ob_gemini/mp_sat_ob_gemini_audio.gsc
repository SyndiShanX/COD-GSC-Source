/***********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_ob_gemini\mp_sat_ob_gemini_audio.gsc
***********************************************************************/

#using script_194f8050b4a6d3a1;
#using script_1b56c93663a131b8;
#using script_2ac9beb1e2a3768f;
#using script_40e20f7a89e97828;
#using script_7e49e414c2648d6f;
#using scripts\common\utility;

#namespace namespace_9ab9a6b7a34223f8;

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
    case #"hash_9c65a4dd72d8abc7":
      level thread function_b33da4ec39865634();
      break;
    case #"hash_7f3722ddacccc104":
      level thread function_dc3a2c0df5a621b1();
      break;
    case #"hash_f3c55591d5ce90e4":
      level thread function_d73ea19b5192f965();
      break;
    case #"hash_70c2615e22888bc":
      level thread function_1799580d5c77dc79();
      break;
    case #"hash_e8adb619a75b4779":
      level thread function_171cf08a88a2d70();
      break;
    case #"hash_c2ad6e3455f95b8":
      level thread function_8b4c2438174623c1();
      break;
    case #"hash_d944201f8498b214":
      level thread function_77463ffa88171283();
      break;
    case #"hash_bf6341dbf0bba0e5":
      level thread function_694531ba02f2ba2();
      break;
    case #"hash_295d13929306aac1":
      level thread function_c0671728a0dac054();
      break;
    case #"hash_4831369bbc1b460":
      level thread function_ca622b962fc8c917();
      break;
    case #"hash_5baac7a341f0daa0":
      level thread function_ad45f3e6e0ca19b();
      break;
    case #"hash_f33114ae65b0826f":
      level thread function_d40bc925cd2783c();
      break;
    case #"hash_1c00b95475691e21":
      level thread function_ba3849e2d6a5843c();
      break;
    case #"hash_1d4ed3fc22611bb6":
      level thread function_4a34167f478b4cb7();
      break;
    case #"hash_48ba79e311336ed5":
      level thread function_d66647b1c0b96088();
      break;
    case #"hash_1a49a358476a24a7":
      level thread function_c4fe4910a3200da0();
      break;
    case #"hash_f58d7e51fd19f307":
      level thread function_92e79a6a9261360e();
      break;
    case #"hash_3c64121041b523f3":
      level thread function_5fd120920878f586();
      break;
    case #"hash_6d0acfecca386654":
    case #"hash_6d0ad0ecca3867e7":
    case #"hash_6d0ad1ecca38697a":
      level thread function_5fd120920878f586();
      break;
    case #"hash_3dd1b0578ff495b1":
      break;
    case #"hash_6d961012822f635":
    default:

      snd::function_7a77574e2157fbce("<dev string:x67>" + start_point + "<dev string:x86>");

      break;
  }
}

function private function_2f8bab071e3e576a(var_dafe4dc0a58bbd2c) {}

function function_bae83c99ccccedec(player, music_state_name) {
  if(!isPlayer(player)) {
    return;
  }

  snd::init_obj(player);

  if(player.snd.music != music_state_name) {
    player.snd.music = music_state_name;
    player setplayermusicstate(music_state_name);
  }

  player notify(#"music_stop_for_player");
}

function music_stop_for_player(player) {
  if(!isPlayer(player)) {
    return;
  }

  player endon(#"disconnect", #"music_stop_for_player");
  player utility::delaythreadendon(0.35, ["disconnect", "music_stop_for_player"], &function_bae83c99ccccedec, player, "");
}

function private function_9fca8438793eeefe(music_state_name, radius, radius_max) {
  level endon(#"game_ended");

  if(isnumber(self.radius)) {
    if(!isDefined(radius)) {
      radius = self.radius * 1.333;
    }
  }

  if(!isDefined(radius_max)) {
    radius_max = radius * 1.999;
  }

  players = [];

  while(!self.complete) {
    var_b0d168f65ceabb62 = getplayersinradius(self.origin, radius, 120);
    var_b0ae52f65cc44348 = getplayersinradius(self.origin, radius_max, 120);
    var_a89e73947018a87a = arrayremove(var_b0d168f65ceabb62, players);
    var_23715131718c8c61 = arrayremove(players, var_b0ae52f65cc44348);

    foreach(player in var_23715131718c8c61) {
      music_stop_for_player(player);
    }

    foreach(player in var_a89e73947018a87a) {
      function_bae83c99ccccedec(player, music_state_name);
    }

    if(var_a89e73947018a87a.size > 0 || var_23715131718c8c61.size > 0) {
      players = arraycombineunique(var_b0d168f65ceabb62, var_b0ae52f65cc44348);
    }

    if(snd::function_542b9fda0c23d8f4() > 0) {
      if(isnumber(radius)) {
        utility::draw_circle(self.origin, radius, (1, 1, 1), 1, 0, 1);
      }

      if(isnumber(radius_max)) {
        utility::draw_circle(self.origin, radius_max, (0.72974, 0.72974, 0.72974), 1, 0, 1);
      }
    }

    waitframe();
  }

  foreach(player in players) {
    function_bae83c99ccccedec(player, "");
  }
}

function function_81c0c12f5aeeb3da(music_state_name, targetname, radius, radius_max) {
  capture_zone = utility::getStruct(targetname);

  if(!isstruct(capture_zone)) {
    return;
  }

  capture_zone thread function_9fca8438793eeefe(music_state_name, radius, radius_max);
}

function function_8d1b3ccf720a9a7() {
  level endon(#"hash_e1491d1ff4b8a2ce");

  if(snd::did_once("gemini_audio::music_cabin_memorycapture")) {
    return;
  }

  while(!utility::flag("OB_GEMINI_CABIN_MEMORYCAPTURE_COMPLETE")) {
    msg = level utility::waittill_any_return("OB_GEMINI_MCZ_CHECKPOINT_INITIAL_START", "OB_GEMINI_MCZ_CHECKPOINT_BASEMENT_START", "OB_GEMINI_MCZ_CHECKPOINT_CLIFFS_START", "OB_GEMINI_MCZ_CHECKPOINT_WOODS_START", "OB_GEMINI_CABIN_MEMORYCAPTURE_COMPLETE");

    if(isstring(msg)) {
      switch (msg) {
        case #"hash_2810d42ae690f9a2":
          function_81c0c12f5aeeb3da("mx_gemini_firewood", "mcz_initial");
          break;
        case #"hash_792342144eb522a1":
          function_81c0c12f5aeeb3da("mx_gemini_firearms", "mcz_basement", 320, 640);
          break;
        case #"hash_9bfa86e34e9e0623":
          function_81c0c12f5aeeb3da("mx_gemini_climb_tree_lp", "mcz_cliffs", 480, 960);
          break;
        case #"hash_aa29e72c88fddac8":
          function_81c0c12f5aeeb3da("mx_gemini_fishing_lp", "mcz_woods", 224, 540);
          break;
        case #"hash_dfcdcef81729b0da":
          break;
        default:
          break;
      }
    }
  }
}

function music(start) {
  level endon(#"game_ended");

  if(snd::did_once("gemini_audio::music")) {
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

    case #"hash_70c2615e22888bc":
    case #"hash_7f3722ddacccc104":
    case #"hash_9c65a4dd72d8abc7":
    case #"hash_e8adb619a75b4779":
    case #"hash_f3c55591d5ce90e4":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_gemini_inmates_lp", 3, 95, 4, 16, 16);
      utility::flag_wait("flag_tunnels_elevator_descend_start");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      wait 2.08696;
    case #"hash_c2ad6e3455f95b8":
    case #"hash_d944201f8498b214":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_gemini_hellevator_lp", 3, 115, 4, 16, 16);
      utility::flag_wait("flag_tunnels_pit_complete");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
    case #"hash_295d13929306aac1":
    case #"hash_bf6341dbf0bba0e5":
      utility::flag_wait("OB_GEMINI_CABIN_WILDERNESS_COMPLETE");
    case #"hash_4831369bbc1b460":
    case #"hash_5baac7a341f0daa0":
      level thread function_8d1b3ccf720a9a7();
      utility::flag_wait("OB_GEMINI_CABIN_MEMORYCAPTURE_COMPLETE");
      level notify(#"hash_e1491d1ff4b8a2ce");
    case #"hash_f33114ae65b0826f":
      utility::flag_wait("flag_cabin_barrage_survive_start");
      assert(isent(level.var_e4f5cda99101f31a));

      while(true) {
        level.var_e4f5cda99101f31a waittill(#"hash_6ceb1eb847a8c272", alias);

        if(alias == "dx_wc_mini_gwar_papa_escapeisimpossible") {
          break;
        }
      }

      wait 3.80952;
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_gemini_escape_is_impossible_lp", 3, 126, 4, 16, 16);
      utility::flag_wait("OB_GEMINI_CABIN_BARRAGE_COMPLETE");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
    case #"hash_1c00b95475691e21":
      level utility::flag_wait("flag_gemini_cabin_exit_igc_complete");
    case #"hash_1a49a358476a24a7":
    case #"hash_1d4ed3fc22611bb6":
    case #"hash_48ba79e311336ed5":
    case #"hash_f58d7e51fd19f307":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_gemini_prison_break_lp", 6, 150, 8, 16, 48);
      utility::flag_wait("flag_prison_topside_completed");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      wait 1.2;
    case #"hash_3c64121041b523f3":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_gemini_raise_hell_lp", 3, 110, 2, 20, 40);
      utility::flag_wait("flag_gemini_exfil_igc_begin");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      utility::flag_wait("flag_gemini_exfil_igc_complete");
    case #"hash_6d961012822f635":
    case #"hash_3dd1b0578ff495b1":
      break;
    case #"hash_6d0acfecca386654":
    case #"hash_6d0ad0ecca3867e7":
    case #"hash_6d0ad1ecca38697a":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_gemini_raise_hell_lp", 3, 110, 2, 20, 40);
      level utility::flag_wait("flag_gemini_nm_complete");
      break;
  }
}

function private function_ad2a58b2936d7994(var_dafe4dc0a58bbd2c) {}

function function_b33da4ec39865634() {}

function private function_8c8c128b7193d859(var_dafe4dc0a58bbd2c) {}

function function_dc3a2c0df5a621b1() {}

function function_f3355e02d4652f66(var_f4123474f7922401) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  level.var_e7d791cad068265b = undefined;
  level.var_e81592cad0accc50 = undefined;

  if(var_f4123474f7922401 == "grn") {
    if(!isDefined(level.var_e7d791cad068265b)) {
      level.var_e7d791cad068265b = snd::play("amb_emt_gem_nm_horror_drone_lp", (11374, -8706, 183));
    }
  } else if(!isDefined(level.var_e81592cad0accc50)) {
    level.var_e81592cad0accc50 = snd::play("amb_emt_gem_nm_horror_drone_lp", (5143, -8174, 219));
  }

  level utility::flag_wait("flag_tunnels_elevator_descend_start");

  if(isDefined(level.var_e7d791cad068265b)) {
    snd::stop(level.var_e7d791cad068265b, 1);
    level.var_e7d791cad068265b = undefined;
  }

  if(isDefined(level.var_e81592cad0accc50)) {
    snd::stop(level.var_e81592cad0accc50, 1);
    level.var_e81592cad0accc50 = undefined;
  }
}

function private function_74f18539998286f5(var_dafe4dc0a58bbd2c) {}

function function_d73ea19b5192f965() {}

function private function_817c4a0251c740e9(var_dafe4dc0a58bbd2c) {}

function function_1799580d5c77dc79() {}

function function_2d1981fd96ef25b5(var_357d75b2e0c2a07b) {
  level utility::flag_wait(var_357d75b2e0c2a07b);
  snd::play("evt_gem_stalker_vox", self);
}

function private function_bf24f2c65a70d380(var_dafe4dc0a58bbd2c) {}

function function_171cf08a88a2d70() {}

function function_9adf1cb798d0abfa() {
  thread function_cd73a8627a24f757();
  self playSound("evt_gem_elevator_approach");
  utility::flag_wait("flag_audio_tunnels_elevator_buzzer");
  wait 0.5;
  playsoundatpos((3925, -2337, 124), "evt_gem_elevator_start_buzzer");
}

function function_e00d321a9acc907e() {
  self playSound("evt_gem_elevator_outer_door_open");
}

function function_3699c6ca13116af3() {
  self playSound("evt_gem_elevator_inner_door_open");
}

function function_cd73a8627a24f757() {
  level utility::flag_wait("flag_tunnels_elevator_descend_start");
  wait 1;
  self playSound("evt_gem_elevator_ride_lr");
  utility::flag_wait("flag_tunnels_elevator_descend_end");
  playsoundatpos((3923, -721, -520), "evt_gem_elevator_start_buzzer");
}

function private function_ea0672613932eaa9(var_dafe4dc0a58bbd2c) {}

function function_8b4c2438174623c1() {}

function private function_605b376ef8bc4303(var_dafe4dc0a58bbd2c) {}

function function_77463ffa88171283() {}

function private function_e50f27cdffd1d24a(var_dafe4dc0a58bbd2c) {}

function function_694531ba02f2ba2() {}

function private function_2b6d09c343d5a7cc(var_dafe4dc0a58bbd2c) {}

function function_c0671728a0dac054() {}

function function_51520bf7b4d235e2(var_88a8324df1d7ba47) {
  snd::play("evt_chi_gem_vtol_takeoff", var_88a8324df1d7ba47);
}

function private function_c54f30cb954e38af(var_dafe4dc0a58bbd2c) {}

function function_ca622b962fc8c917() {}

function private function_2e5c05efa215ee43(var_dafe4dc0a58bbd2c) {}

function function_ad45f3e6e0ca19b() {}

function private function_6ba8fa117527135c(var_dafe4dc0a58bbd2c) {}

function function_d40bc925cd2783c() {}

function function_b6af37d7dd958b2a() {
  level endon(#"game_ended");
  level utility::flag_wait("flag_cabin_barrage_wave1_begin");
  snd::play("evt_gem_cabin_barrage_wave1_vox", (49057, 1678, 414));
  level utility::flag_wait("flag_cabin_barrage_wave2_begin");
  snd::play("evt_gem_cabin_barrage_wave2_vox", (49976, -4260, 193));
  level utility::flag_wait("flag_cabin_barrage_flood_begin");
  snd::play("evt_gem_cabin_barrage_flood_vox", (49057, 1678, 414));
  snd::play("evt_gem_cabin_barrage_flood_vox", (49976, -4260, 193));
  snd::play("evt_gem_cabin_barrage_flood_vox", (46710, -722, 604));
  snd::play("evt_gem_cabin_barrage_flood_vox", (51120, -1065, 392));
}

function private function_b59d6231aa7850e4(var_dafe4dc0a58bbd2c) {}

function function_ba3849e2d6a5843c() {}

function private function_e6dc720f2bc445df(var_dafe4dc0a58bbd2c) {}

function function_4a34167f478b4cb7() {}

function private function_82fd60aee5aec708(var_dafe4dc0a58bbd2c) {}

function function_d66647b1c0b96088() {}

function function_7f2312ed7cf0d226() {
  while(!isDefined(self.var_5da92e829fd7169f) || !isDefined(self.zombie)) {
    wait 0.1;
  }

  snd::play("evt_sat_gem_minecart_start", self.var_5da92e829fd7169f);
  var_bc1e55b5be5bb65b = snd::play("evt_sat_gem_minecart_lp", self.var_5da92e829fd7169f);
  self.zombie utility::waittill_any("NOTIFY_PRISON_MINECARTS_ANIMATION_COMPLETE", "NOTIFY_PRISON_MINECARTS_CANCEL_MINECART_ANIMATION");
  snd::play("evt_sat_gem_minecart_stop", self.var_5da92e829fd7169f);
  snd::stop(var_bc1e55b5be5bb65b, 0.25);
  wait 0.5;
  var_bc1e55b5be5bb65b = undefined;
}

function private function_40792acdbe3baaf8(var_dafe4dc0a58bbd2c) {}

function function_c4fe4910a3200da0() {}

function private function_9920a988bf7ec54e(var_dafe4dc0a58bbd2c) {}

function function_92e79a6a9261360e() {}

function private function_9101423ea84bde16(var_dafe4dc0a58bbd2c) {}

function function_5fd120920878f586() {}