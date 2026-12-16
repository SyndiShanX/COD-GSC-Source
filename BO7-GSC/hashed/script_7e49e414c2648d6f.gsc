/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7e49e414c2648d6f.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using script_1b56c93663a131b8;
#using script_2ac9beb1e2a3768f;
#using script_40e20f7a89e97828;
#using script_49e4a4c208f44b76;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_6d6019dc2e6fcbab;

function autoexec function_2f24bcb6ed4e1936() {
  gametype = game_utility::getgametype();
  mapname = game_utility::getmapname();

  if(gametype != "ob") {
    return;
  }

  snd::wait_init();
  function_42d29227e433ee05();
  level thread function_c5f7245871c57d9d();
  level callback::add(#"player_connect", &onplayerconnect);
  level callback::add("rusher_agent_setup", &function_5e674991ecf1e515);

  if(issubstr(mapname, "avalon")) {
    level callback::add(#"hash_3c10b892d5a6a8cd", &function_3950578229fb5ca2);
  }
}

function private function_9b6cdc1c2ed69efd(var_dafe4dc0a58bbd2c) {}

function private function_42d29227e433ee05() {
  level.snd.var_53ca6d9f294d54ec = [];
  level.snd.var_53ca6d9f294d54ec["sat_leo_load"] = {
    #fadeout: 0.5, #duration: 31.5, #fadein: 0, #name: "solo_cin_igc"};
  level.snd.var_53ca6d9f294d54ec["sat_cin_leo_guild_facility_intro"] = {
    #fadeout: 1, #duration: 94, #fadein: 0.1, #name: "solo_cin_igc"};
  level.snd.var_53ca6d9f294d54ec["scene_sat_cin_leo_quantum_core"] = {
    #fadeout: 5, #duration: 9, #fadein: 5, #name: "solo_cin_igc_music_voiceover"};
  level.snd.var_53ca6d9f294d54ec["sat_leo_trapped"] = {
    #fadeout: 0.5, #duration: 102.5, #fadein: 0.1, #name: "solo_cin_igc_music"};
  level.snd.var_53ca6d9f294d54ec["sat_leo_igc_trans_nic"] = {
    #fadeout: 2, #duration: 73, #fadein: 0.1, #name: "solo_cin_igc_music"};
  level.snd.var_53ca6d9f294d54ec["scene_nic_face_to_face"] = {
    #fadeout: 3, #duration: 46, #fadein: 0.1, #name: "solo_cin_igc_music_voiceover"};
  level.snd.var_53ca6d9f294d54ec["scene_sat_cin_leo_menendez_boss_outro"] = {
    #fadeout: 2, #duration: 43, #fadein: 0.1, #name: "solo_cin_igc_music_voiceover"};
  level.snd.var_53ca6d9f294d54ec["sat_leo_outro"] = {
    #fadeout: 1, #duration: 75.5, #fadein: 3, #name: "solo_cin_igc"};
  level.snd.var_53ca6d9f294d54ec["sat_pisces_load"] = {
    #fadeout: 1, #duration: 41, #fadein: 0, #name: "solo_cin_igc"};
  level.snd.var_53ca6d9f294d54ec["sat_pisces_intro"] = {
    #fadeout: 4, #duration: 16, #fadein: 0.1, #name: "solo_cin_igc"};
  level.snd.var_53ca6d9f294d54ec["sat_pisces_shipyard"] = {
    #fadeout: 1.5, #duration: 36.5, #fadein: 0.1, #name: "solo_cin_igc"};
  level.snd.var_53ca6d9f294d54ec["aries_level_intro"] = {
    #fadeout: 2, #duration: 76, #fadein: 0, #name: "solo_cin_igc"};
  level.snd.var_53ca6d9f294d54ec["aries_nightmare"] = {
    #fadeout: 3, #duration: 92, #fadein: 0.1, #name: "solo_cin_igc_music"};
  level.snd.var_53ca6d9f294d54ec["sat_aries_boss_intro"] = {
    #fadeout: 1, #duration: 65, #fadein: 0.1, #name: "solo_cin_igc_music"};
  level.snd.var_53ca6d9f294d54ec["sat_aries_outro"] = {
    #fadeout: 1, #duration: 79.5, #fadein: 2, #name: "solo_cin_igc_music"};
  level.snd.var_53ca6d9f294d54ec["sat_sag_territory_load"] = {
    #fadeout: 2, #duration: 43, #fadein: 0.1, #name: "solo_cin_igc"};
  level.snd.var_53ca6d9f294d54ec["sat_sag_intro_flyby"] = {
    #fadeout: 1, #duration: 23, #fadein: 0.1, #name: "solo_cin_igc"};
  level.snd.var_53ca6d9f294d54ec["sat_priya_intro"] = {
    #fadeout: 3, #duration: 20.8, #fadein: 3, #name: "solo_cin_igc"};
  level.snd.var_53ca6d9f294d54ec["sat_stronghold_outro"] = {
    #fadeout: 1, #duration: 40.5, #fadein: 2, #name: "solo_cin_igc"};
  level.snd.var_53ca6d9f294d54ec["sat_capricorn_load"] = {
    #fadeout: 1, #duration: 36, #fadein: 0, #name: "solo_cin_igc"};
  level.snd.var_53ca6d9f294d54ec["sat_capricorn_tokyo_bay"] = {
    #fadeout: 2, #duration: 78, #fadein: 0.1, #name: "solo_cin_igc_music"};
  level.snd.var_53ca6d9f294d54ec["sat_scene_cin_hijacked_vip"] = {
    #fadeout: 2, #duration: 31, #fadein: 0.1, #name: "solo_cin_igc_music_voiceover"};
  level.snd.var_53ca6d9f294d54ec["sat_capricorn_boat_ram"] = {
    #fadeout: 0.5, #duration: 43.5, #fadein: 0.1, #name: "solo_cin_igc_music"};
  level.snd.var_53ca6d9f294d54ec["sat_capricorn_outro"] = {
    #fadeout: 1, #duration: 82, #fadein: 1.5, #name: "solo_cin_igc_music"};
  level.snd.var_53ca6d9f294d54ec["sat_aqua_load"] = {
    #fadeout: 0.5, #duration: 40.5, #fadein: 0.1, #name: "solo_cin_igc"};
  level.snd.var_53ca6d9f294d54ec["sat_cin_aqua_intro_flythrough"] = {
    #fadeout: 1, #duration: 20, #fadein: 0.1, #name: "solo_cin_igc"};
  level.snd.var_53ca6d9f294d54ec["sat_virgo_load"] = {
    #fadeout: 3, #duration: 96, #fadein: 0, #name: "solo_cin_igc"};
  level.snd.var_53ca6d9f294d54ec["sat_cin_virgo_enter_japan_void_1"] = {
    #fadeout: 4, #duration: 103, #fadein: 0.1, #name: "solo_cin_igc_music"};
  level.snd.var_53ca6d9f294d54ec["sat_cin_virgo_betrayal_memory_void_2"] = {
    #fadeout: 1, #duration: 129, #fadein: 0.1, #name: "solo_cin_igc_music"};
  level.snd.var_53ca6d9f294d54ec["scene_sat_cin_virgo_carrier_boss_outro"] = {
    #fadeout: 3, #duration: 80, #fadein: 2, #name: "solo_cin_igc_music_voiceover"};
  level.snd.var_53ca6d9f294d54ec["sat_virgo_outro"] = {
    #fadeout: 1, #duration: 97.5, #fadein: 4, #name: "solo_cin_igc_music"};
  level.snd.var_53ca6d9f294d54ec["sat_cancer_load"] = {
    #fadeout: 1, #duration: 30, #fadein: 0.1, #name: "solo_cin_igc"};
  level.snd.var_53ca6d9f294d54ec["sat_cancer_flyover"] = {
    #fadeout: 2, #duration: 17, #fadein: 0.1, #name: "solo_cin_igc"};
  level.snd.var_53ca6d9f294d54ec["sat_cancer_prelude"] = {
    #fadeout: 1.5, #duration: 23.5, #fadein: 1.5, #name: "solo_cin_igc"};
  level.snd.var_53ca6d9f294d54ec["sat_cancer_closer"] = {
    #fadeout: 1.5, #duration: 74, #fadein: 1.5, #name: "solo_cin_igc_music"};
  level.snd.var_53ca6d9f294d54ec["sat_gemini_intro_antechamber"] = {
    #fadeout: 1, #duration: 52, #fadein: 2, #name: "solo_cin_igc_music"};
  level.snd.var_53ca6d9f294d54ec["sat_gemini_control_room"] = {
    #fadeout: 1, #duration: 47, #fadein: 0.1, #name: "solo_cin_igc_music"};
  level.snd.var_53ca6d9f294d54ec["sat_gemini_cabin_exit"] = {
    #fadeout: 3, #duration: 70, #fadein: 0.1, #name: "solo_cin_igc_music"};
  level.snd.var_53ca6d9f294d54ec["sat_gemini_exfil"] = {
    #fadeout: 0.5, #duration: 7.5, #fadein: 0.1, #name: "solo_cin_igc_music"};
  level.snd.var_53ca6d9f294d54ec["sat_gemini_outro"] = {
    #fadeout: 1, #duration: 86.5, #fadein: 0, #name: "solo_cin_igc"};
  level.snd.var_53ca6d9f294d54ec["sat_taurus_load"] = {
    #fadeout: 1.5, #duration: 39, #fadein: 0, #name: "solo_cin_igc"};
  level.snd.var_53ca6d9f294d54ec["sat_cin_taurus_intro_flythrough"] = {
    #fadeout: 1, #duration: 10.5, #fadein: 0, #name: "solo_cin_igc"};
  level.snd.var_53ca6d9f294d54ec["sat_cin_taurus_razor_intro"] = {
    #fadeout: 0.5, #duration: 39.5, #fadein: 1, #name: "solo_cin_igc_music"};
  level.snd.var_53ca6d9f294d54ec["sat_cin_taurus_exfil"] = {
    #fadeout: 1.5, #duration: 49, #fadein: 2, #name: "solo_cin_igc_music"};
  level.snd.var_53ca6d9f294d54ec["sat_libra_load"] = {
    #fadeout: 0.5, #duration: 29.5, #fadein: 0.1, #name: "solo_cin_igc"};
  level.snd.var_53ca6d9f294d54ec["sat_libra_offshore_approach"] = {
    #fadeout: 2, #duration: 100, #fadein: 0.1, #name: "solo_cin_igc"};
  level.snd.var_53ca6d9f294d54ec["scene_sat_cin_libra_answers"] = {
    #fadeout: 2, #duration: 38, #fadein: 0.1, #name: "solo_cin_igc_music_voiceover"};
  level.snd.var_53ca6d9f294d54ec["sat_libra_igc_processing_center"] = {
    #fadeout: 1, #duration: 44, #fadein: 1, #name: "solo_cin_igc_music_voiceover"};
  level.snd.var_53ca6d9f294d54ec["sat_libra_boss_intro"] = {
    #fadeout: 1, #duration: 82, #fadein: 0.1, #name: "solo_cin_igc_music"};
  level.snd.var_53ca6d9f294d54ec["scene_sat_cin_libra_boss_phase_trans_01"] = {
    #fadeout: 0.5, #duration: 12, #fadein: 0.1, #name: "mp_sat_cin_libra_boss_igc_finisher"};
  level.snd.var_53ca6d9f294d54ec["sat_libra_boss_outro"] = {
    #fadeout: 3, #duration: 175, #fadein: 0.1, #name: "solo_cin_igc_music"};
  level.snd.var_53ca6d9f294d54ec["sat_libra_outro"] = {
    #fadeout: 0.5, #duration: 104.5, #fadein: 0, #name: "solo_cin_igc"};
}

function private function_6e5a7a1eba18a484(duration, submix, fadeout = 0) {
  assert(isnumber(duration));
  assert(isstring(submix));
  self notify("cinematic_submix_end_" + submix);
  self endon("cinematic_submix_end_" + submix, #"disconnect");

  if(!isDefined(self.var_5d09e46f66c89e2f)) {
    self.var_5d09e46f66c89e2f = [];
  }

  self.var_5d09e46f66c89e2f[submix] = 0;

  if(duration > 0) {
    wait duration;
  }

  self.var_5d09e46f66c89e2f[submix] = 1;
  self clearsoundsubmix(submix, fadeout);

  if(duration > 0 && fadeout > 0) {
    wait fadeout;
  }

  self.var_5d09e46f66c89e2f[submix] = undefined;

  if(isarray(self.var_5d09e46f66c89e2f) && self.var_5d09e46f66c89e2f.size == 0) {
    self.var_5d09e46f66c89e2f = undefined;
  }
}

function private function_764c25ad01479353() {
  self notify(#"hash_1386a5a7a344a1f3");
  self endon(#"hash_1386a5a7a344a1f3", #"disconnect");
  assert(isarray(level.snd.var_53ca6d9f294d54ec));

  while(isPlayer(self)) {
    utility::ent_flag_wait("cinematic_playing");
    waittillframeend();

    if(isstring(self.var_f8e3ddb304fc7caf)) {
      submix = level.snd.var_53ca6d9f294d54ec[self.var_f8e3ddb304fc7caf];

      if(isstruct(submix) && isstring(submix.name)) {
        self setsoundsubmix(submix.name, submix.fadein, 1);
        thread function_6e5a7a1eba18a484(submix.duration, submix.name, submix.fadeout);

        if(snd::function_542b9fda0c23d8f4() > 1) {
          snd::timecode();
          self notify(#"hash_9954a3ae99479d25");
        }

        utility::function_adae3a467e19ce3("cinematic_playing");

        if(self.var_5d09e46f66c89e2f[submix.name] == 0) {
          function_6e5a7a1eba18a484(0, submix.name, 0.5);
        }

        if(snd::function_542b9fda0c23d8f4() > 1) {
          snd::timecode_mark("<dev string:x24>");
          utility::delaythreadendon(10, "<dev string:x32>", &snd::timecode_stop);
        }

        continue;
      }

      if(snd::function_542b9fda0c23d8f4() > 0) {
        logstring("<dev string:x47>" + self.var_f8e3ddb304fc7caf + "<dev string:x79>");
      }

      utility::function_adae3a467e19ce3("cinematic_playing");
    }
  }
}

function function_70013396bb42f6cc(players, cinematic_name) {
  if(isarray(players) && isstring(cinematic_name)) {
    foreach(player in players) {
      player.var_b99ac50df57c8e3a = 1;
      player.var_f8e3ddb304fc7caf = cinematic_name;
      player utility::ent_flag_set("cinematic_playing");
    }
  }
}

function private function_ed984f51d26c07f1(players) {
  if(isarray(players)) {
    foreach(player in players) {
      player.var_b99ac50df57c8e3a = undefined;
      player.var_f8e3ddb304fc7caf = undefined;
    }
  }
}

function function_52bc8194809997e8(players, cinematic_name) {
  if(isarray(players) && isstring(cinematic_name)) {
    foreach(player in players) {
      player utility::ent_flag_clear("cinematic_playing", 1);
    }

    utility::delaythread(0.05, &function_ed984f51d26c07f1, players);
  }
}

function private function_9e9e5f8c18774b83(var_dafe4dc0a58bbd2c) {}

function private onplayerconnect(params) {
  self endon(#"disconnect");
  thread function_764c25ad01479353();
  utility::waittill_any("becameSpectator", "joined_spectators", "joined_team", "spawned");

  if(isPlayer(self)) {
    thread function_535bda78cf356ab9(self);
  }
}

function private function_3950578229fb5ca2(params) {
  if(isstruct(params) && snd::issquad(params.squad) && isstring(params.squad.snd.music) && params.squad.snd.music != "" && isarray(params.var_8e5fb11bbcaa20c5)) {
    foreach(player in params.var_8e5fb11bbcaa20c5) {
      function_fd821ef9194237da(player, -20, 120, 2, 0, 10);
    }
  }
}

function function_887b5f3679586641() {
  while(!isDefined(level.current_activity)) {
    waitframe();
  }

  while(true) {
    var_466ede7e85ec7025 = level.current_activity.state == "Idle" || level.current_activity.state == "Active";

    if(var_466ede7e85ec7025 && level.current_activity.playerparticipants.size > 0) {
      break;
    }

    waitframe();
  }

  assert(level.current_activity.state == "<dev string:x86>" || level.current_activity.state == "<dev string:x8b>");
  assert(level.current_activity.playerparticipants.size > 0);
  return level.current_activity;
}

function private function_340beb9fa758bc0a(var_dafe4dc0a58bbd2c) {}

function function_2d24169fd81d4bdf() {
  start_activity = getDvar(@ "start", "default");
  var_c563f29f81d97adc = tolower(start_activity);

  if(var_c563f29f81d97adc == "spawn" || var_c563f29f81d97adc == "default" || var_c563f29f81d97adc == "no_game") {
    start_activity = level.activity_array[0]["activity_name"] ?? start_activity;
  }

  if(isstruct(level.current_activity) && isarray(level.current_activity.dataobjects) && isstruct(level.current_activity.dataobjects["ActivityTypeName"]) && isstring(level.current_activity.dataobjects["ActivityTypeName"].value)) {
    start_activity = level.current_activity.dataobjects["ActivityTypeName"].value;
  }

  return start_activity;
}

function private function_1e0d53b954b1603a() {
  while(!isDefined(level.current_activity)) {
    waitframe();
  }

  waittillframeend();
  activity_name = function_2d24169fd81d4bdf();
  level.start_point = activity_name;
  utility::flag_set("start_is_set");
  waittillframeend();
  level notify(#"hash_8ac2a5547adf81f6", activity_name);
}

function private function_c5f7245871c57d9d() {
  level endon(#"game_ended");
  level utility::flag_wait("onStartGameTypeFinished");

  if(!isarray(level.activity_name_array)) {
    return;
  }

  level utility::flag_wait("flag_story_mission_startpoint_called");
  function_1e0d53b954b1603a();
  utility::flag_waitopen("flag_story_mission_startpoint_called");

  while(true) {
    current_activity = level.current_activity;

    if(isstruct(current_activity)) {
      current_activity waittill(#"hash_7d4cf90a73514395");

      while(current_activity == level.current_activity) {
        waitframe();
      }

      function_1e0d53b954b1603a();
      continue;
    }

    waitframe();
  }
}

function private function_75cb5c93371700c2(var_dafe4dc0a58bbd2c) {}

function private function_b11234817e18b29a(squad, callback_func, var_64b6c0c5e765d9fd = 1.5, var_f04cf6fe365b9326 = 3) {
  level endon(#"game_ended");
  squad notify(#"hash_2c90b38e0d3ecb92");
  squad endon(#"hash_2c90b38e0d3ecb92");
  assert(snd::issquad(squad), "<dev string:x92>" + "<dev string:xb3>");
  assert(isfunction(callback_func), "<dev string:xcc>");
  snd::init_obj(squad);

  while(true) {
    var_c57dec94f2254be9 = isfunction(squad.snd.var_35c267332123d366) ? squad.snd.var_35c267332123d366 : &snd::function_426f0eac71ed60a2;
    var_6e2645350c742e8a = [[var_c57dec94f2254be9]](squad);
    var_4a22aba75d6c79db = var_6e2645350c742e8a && (squad.snd.ai_state == "warmup" || squad.snd.ai_state == "cooldown");
    var_c41c300651dd5db3 = var_6e2645350c742e8a && squad.snd.ai_state != "warmup" && squad.snd.ai_state != "combat" && squad.snd.ai_state != "cooldown";
    var_c4f667df0e25a1ae = !var_6e2645350c742e8a && squad.snd.ai_state == "combat";
    var_2fdd73c42d4ba7e1 = !var_6e2645350c742e8a && !var_c4f667df0e25a1ae && squad.snd.ai_state != "idle";

    if(var_4a22aba75d6c79db) {
      squad.snd.ai_state = "combat";
      level thread[[callback_func]](squad.snd.ai_state, squad);
    } else if(var_c41c300651dd5db3) {
      squad.snd.ai_state = "warmup";
      level thread[[callback_func]](squad.snd.ai_state, squad);
      wait var_64b6c0c5e765d9fd;
      continue;
    } else if(var_c4f667df0e25a1ae) {
      squad.snd.ai_state = "cooldown";
      level thread[[callback_func]](squad.snd.ai_state, squad);
      now = gettime();
      cooldown_time = now;
      var_cb793192181daab0 = int(var_f04cf6fe365b9326 * 1000);

      while(true) {
        waitframe();
        var_6e2645350c742e8a = [[var_c57dec94f2254be9]](squad);
        now = gettime();
        var_57257ed9da0a726e = now - cooldown_time;

        if(var_6e2645350c742e8a) {
          break;
        }

        if(var_57257ed9da0a726e >= var_cb793192181daab0) {
          break;
        }
      }

      continue;
    } else if(var_2fdd73c42d4ba7e1) {
      squad.snd.ai_state = "idle";
      level thread[[callback_func]](squad.snd.ai_state, squad);
    }

    waitframe();
  }
}

function function_54ea0af205a8525f(squad, callback_func, var_64b6c0c5e765d9fd = 1.5, var_f04cf6fe365b9326 = 3) {
  if(snd::condition_alert(!snd::issquad(squad), "snd_ob::squad_combat_state" + ": invalid squad argument")) {
    return;
  }

  if(snd::condition_alert(!isfunction(callback_func), "snd::squad_combat_state callback_func is not a script function")) {
    return;
  }

  squad thread function_b11234817e18b29a(squad, callback_func, var_64b6c0c5e765d9fd, var_f04cf6fe365b9326);
}

function function_9decba9f8c0cb18(squad) {
  if(snd::condition_alert(!snd::issquad(squad), "snd_ob::squad_combat_state_stop" + ": invalid squad argument")) {
    return;
  }

  squad notify(#"hash_2c90b38e0d3ecb92");

  if(isstruct(squad.snd)) {
    squad.snd.ai_state = undefined;
  }
}

function private function_459e97383f5b019a(var_dafe4dc0a58bbd2c) {}

function private function_af6ea5e5e2e23faa(submix, var_d9a8a020c53402fc, var_423e262e47486465, var_33a1584454b49221) {
  assert(isPlayer(self));
  assert(isstring(submix));
  assert(isnumber(var_d9a8a020c53402fc));
  assert(isnumber(var_423e262e47486465));
  assert(isnumber(var_33a1584454b49221));
  self notify("_player_submix_envelope_clear_" + submix);
  self endon(#"disconnect", "_player_submix_envelope_clear_" + submix);
  var_68d856e9730bd509 = var_d9a8a020c53402fc + var_423e262e47486465;
  wait var_68d856e9730bd509;

  if(isPlayer(self)) {
    self clearsoundsubmix(submix, var_33a1584454b49221);
  }
}

function private function_9bc413433b78e42a(player, submix, var_d9a8a020c53402fc, var_423e262e47486465, var_33a1584454b49221, scale) {
  assert(isPlayer(player));
  player setsoundsubmix(submix, var_d9a8a020c53402fc, scale);
  player thread function_af6ea5e5e2e23faa(submix, var_d9a8a020c53402fc, var_423e262e47486465, var_33a1584454b49221);
}

function private function_c1c2c2429b871d6e(player, submix, bpm = 120, attack_beats = 0, hold_beats = 16, release_beats = 16, scale) {
  assert(isPlayer(player));
  assert(isstring(submix));
  assert(isnumber(bpm));
  assert(isnumber(attack_beats));
  assert(isnumber(hold_beats));
  assert(isnumber(release_beats));
  assert(isnumber(scale));
  var_d9a8a020c53402fc = 60 / bpm * attack_beats;
  var_423e262e47486465 = 60 / bpm * hold_beats;
  var_33a1584454b49221 = 60 / bpm * release_beats;
  function_9bc413433b78e42a(player, submix, var_d9a8a020c53402fc, var_423e262e47486465, var_33a1584454b49221, scale);
}

function music_boost(player, db, bpm, attack_beats, hold_beats, release_beats) {
  if(snd::condition_alert(!isPlayer(player), "snd_ob::music_boost" + ": invalid player argument")) {
    return;
  }

  if(!isDefined(db)) {
    db = 6;
  }

  assert(isnumber(db));

  if(db < 0) {
    snd::function_7a77574e2157fbce("<dev string:x10a>");
  } else if(db > 10) {
    snd::function_7a77574e2157fbce("<dev string:x127>");
  }

  var_5364760d3cec9d51 = clamp(snd::function_4aa8d29567677b4e(db), 1, 3.16228);
  scale = (var_5364760d3cec9d51 - 1) / 2.16228;
  assert(scale >= 0 && scale <= 1);
  function_c1c2c2429b871d6e(player, "boost_music", bpm, attack_beats, hold_beats, release_beats, scale);
}

function function_d058072954a03ec0(players, db, bpm, attack_beats, hold_beats, release_beats) {
  if(snd::condition_alert(!isarray(players), "snd_ob::music_boost_for_players" + ": invalid players argument")) {
    return;
  }

  foreach(player in players) {
    music_boost(player, db, bpm, attack_beats, hold_beats, release_beats);
  }
}

function function_5834d7396ef78548(squad, db, bpm, attack_beats, hold_beats, release_beats) {
  if(snd::condition_alert(!snd::issquad(squad), "snd_ob::squad_music_boost" + ": invalid squad argument")) {
    return;
  }

  function_d058072954a03ec0(squad.players, db, bpm, attack_beats, hold_beats, release_beats);
}

function function_fd821ef9194237da(player, db, bpm, attack_beats, hold_beats, release_beats) {
  if(snd::condition_alert(!isPlayer(player), "snd_ob::music_cut" + ": invalid player argument")) {
    return;
  }

  if(!isDefined(db)) {
    db = -6;
  }

  assert(isnumber(db));

  if(db > 0) {
    snd::function_7a77574e2157fbce("<dev string:x145>");
  } else if(db < -60) {
    snd::function_7a77574e2157fbce("<dev string:x160>");
  }

  var_5364760d3cec9d51 = clamp(snd::function_4aa8d29567677b4e(db), 0.001, 1);
  scale = 1 - (var_5364760d3cec9d51 - 0.001) / 0.999;
  assert(scale >= 0 && scale <= 1);
  function_c1c2c2429b871d6e(player, "cut_music", bpm, attack_beats, hold_beats, release_beats, scale);
}

function function_f545a5dd2f651f47(players, db, bpm, attack_beats, hold_beats, release_beats) {
  if(snd::condition_alert(!isarray(players), "snd_ob::music_cut_for_players" + ": invalid players argument")) {
    return;
  }

  foreach(player in players) {
    function_fd821ef9194237da(player, db, bpm, attack_beats, hold_beats, release_beats);
  }
}

function function_d1c831ff3a27c407(squad, db, bpm, attack_beats, hold_beats, release_beats) {
  if(snd::condition_alert(!snd::issquad(squad), "snd_ob::squad_music_cut" + ": invalid squad argument")) {
    return;
  }

  function_f545a5dd2f651f47(squad.players, db, bpm, attack_beats, hold_beats, release_beats);
}

function private function_ddd51fdaa02a2fac(var_dafe4dc0a58bbd2c) {}

function private function_535bda78cf356ab9(player) {
  self notify(#"hash_552e21fe46a23fe3");
  self endon(#"hash_552e21fe46a23fe3");
  self endon(#"disconnect");
  assert(isPlayer(player), "<dev string:x17d>" + "<dev string:x19d>");

  if(isstring(player.var_f8e3ddb304fc7caf) && !isDefined(player.var_b99ac50df57c8e3a)) {
    player utility::function_adae3a467e19ce3("cinematic_playing");
  }

  snd::init_obj(player);
  squad = teams::function_72b89edf6b47c40a(player);

  if(snd::issquad(squad) && isstring(squad.snd.music) && squad.snd.music != player.snd.music) {
    player.snd.music = squad.snd.music;
    player setplayermusicstate(squad.snd.music);
  }
}

function function_abf4f3403bb1b0e4(squad, music_state_name) {
  assert(snd::did_init(), "<dev string:x1b7>" + "<dev string:x1cb>");

  if(snd::condition_alert(!snd::issquad(squad), "snd_ob::squad_music" + ": invalid squad argument")) {
    return;
  }

  if(!isDefined(music_state_name)) {
    music_state_name = "";
  }

  var_5ea3ef358975b624 = 0;

  if(music_state_name == "") {
    var_5ea3ef358975b624 = 1;
  } else {
    var_5ea3ef358975b624 = snd::musicexists(music_state_name);
  }

  if(var_5ea3ef358975b624) {
    snd::init_obj(squad);
    squad.snd.music = music_state_name;

    foreach(player in squad.players) {
      player thread function_535bda78cf356ab9(player);
    }
  } else {
    snd::function_7a77574e2157fbce("<dev string:x1e5>" + music_state_name);
  }

  return var_5ea3ef358975b624;
}

function function_c0264bbf21fe47c1(squad) {
  if(snd::condition_alert(!snd::issquad(squad), "snd_ob::squad_music_stop" + ": invalid squad argument")) {
    return;
  }

  function_abf4f3403bb1b0e4(squad, "");
}

function function_7ee02eb25f9c959d(squad, music_state_name, db, bpm, attack_beats, hold_beats, release_beats) {
  if(snd::condition_alert(!snd::issquad(squad), "snd_ob::squad_music_with_boost" + ": invalid squad argument")) {
    return;
  }

  if(function_abf4f3403bb1b0e4(squad, music_state_name)) {
    function_5834d7396ef78548(squad, db, bpm, attack_beats, hold_beats, release_beats);
  }
}

function function_d914b91ea3227c06(squad, music_state_name, db, bpm, attack_beats, hold_beats, release_beats) {
  if(snd::condition_alert(!snd::issquad(squad), "snd_ob::squad_music_with_cut" + ": invalid squad argument")) {
    return;
  }

  if(function_abf4f3403bb1b0e4(squad, music_state_name)) {
    function_d1c831ff3a27c407(squad, db, bpm, attack_beats, hold_beats, release_beats);
  }
}

function function_f8b8a3950a3c7c() {
  level endon(#"game_ended");
  self notify(#"hash_5741553bfb9429a4");
  self endon(#"hash_5741553bfb9429a4");
  level waittill(#"hash_3ca99997bf76f7a5");
  function_c0264bbf21fe47c1(self);
}

function function_933c60716cce0c4e(squad, music_state_name, db, bpm, attack_beats, hold_beats, release_beats) {
  if(snd::condition_alert(!snd::issquad(squad), "snd_ob::squad_igc_music" + ": invalid squad argument")) {
    return;
  }

  if(function_abf4f3403bb1b0e4(squad, music_state_name)) {
    if(isnumber(db) && isnumber(bpm)) {
      function_5834d7396ef78548(squad, db, bpm, attack_beats, hold_beats, release_beats);
    }

    assert(snd::issquad(squad));
    squad thread function_f8b8a3950a3c7c();
  }
}

function private function_c91a1a43bf79d1ab(var_dafe4dc0a58bbd2c) {}

function private function_5e674991ecf1e515(params) {
  thread function_609820826f4c969e();
}

function private function_2ab245c1a4813efe() {
  self endon(#"death");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"playChargeEffort");

    if(issubstr(self.agent_type, "cradle")) {
      if(soundexists("dxx_ai_commando_rush_cradled")) {
        self playsoundatviewheight(#"dxx_ai_commando_rush_cradled");
      }
    } else if(soundexists("dxx_ai_commando_rush")) {
      self playsoundatviewheight(#"dxx_ai_commando_rush");
    }

    wait 0.05;
  }
}

function private function_609820826f4c969e() {
  self endon(#"death");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"playMeleeEffort");

    if(issubstr(self.agent_type, "cradle")) {
      if(soundexists("dxx_ai_commando_melee_cradled")) {
        self playsoundatviewheight(#"dxx_ai_commando_melee_cradled");
      }
    } else if(soundexists("dxx_ai_commando_melee")) {
      self playsoundatviewheight(#"dxx_ai_commando_melee");
    }

    wait 0.05;
  }
}