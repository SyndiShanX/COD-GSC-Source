/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3ff4e20325020e8d.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_4de76f16bb2ec55f;

function private autoexec __init__system__() {
  system::register(#"hash_5dda52cb9ca13273", undefined, undefined, &function_81afec97dc186aee);
}

function private function_81afec97dc186aee() {
  if(!getdvarint(@ "hash_bb9c6e9d56b8b577", 0)) {
    return;
  }

  level._effect["mantis_js_image"] = loadfxasset("vfx_sat_levels_zm_mantis_jump_scare_camera");
  level._effect["mantis_js_orb"] = loadfxasset("vfx_t10_gameplay_zm_harvester_orb_idle_red");
  zm_quest::register_quest_step(#"hash_5dda52cb9ca13273", #"hash_c274ed6b4b9de228", &function_8320f7edb73a569, &function_44565824795ed12);
  zm_quest::register_quest_step(#"hash_5dda52cb9ca13273", #"rotate_antenna", &function_e0a9bbbcc377789f, &function_a62c126ff30a5288);
  zm_quest::register_quest_step(#"hash_5dda52cb9ca13273", #"hash_ccfe066b521dbcb8", &function_f71fe67ecdff5371, &function_d587fa822425b3b6);
  zm_quest::register_quest_step(#"hash_5dda52cb9ca13273", #"hash_45e51210a4d824ab", &function_923d2d44b31a68f6, &function_750f69adbb6d90ad);
  level utility::flag_wait("scriptables_ready");
  var_3f7ff9993c92ef7 = utility::getStruct("js_ee_tv_loc", "script_noteworthy");
  var_4240bf4125bcb8cc = utility::getStruct(var_3f7ff9993c92ef7.target, "targetname");

  if(!getdvarint(@ "hash_bb9c6e9d56b8b577", 0)) {
    level.var_1183dec06637753b = spawnscriptable("equipment_tv_01_scriptable", var_3f7ff9993c92ef7.origin, var_3f7ff9993c92ef7.angles);
  } else {
    level.var_1183dec06637753b = spawnscriptable("zm_sat_firefly_two_sister_ee_tv", var_3f7ff9993c92ef7.origin, var_3f7ff9993c92ef7.angles);
    level.var_1183dec06637753b setscriptablepartstate("model", "off");
  }

  level.var_1183dec06637753b.my_interact = zm_quest::function_91f9590e98d57ff6(var_4240bf4125bcb8cc.origin, &function_4559499b23535fa8, &function_5081fc7f6585ffa8);
  level.var_1183dec06637753b.my_interact.var_9fdd2673a48332d0 = level.var_1183dec06637753b;
  level.var_8579e313c0fd5de = ["noise_1", "noise_2", "noise_3", "noise_4"];
  level.var_3756ac23f385af87 = getnoentvolumearray("check_players_in_tv_room", "script_noteworthy")[0];
  level utility::flag_wait("begin_round_logic");
  zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"hash_5dda52cb9ca13273");
}

function function_4559499b23535fa8(player) {
  if(!function_36f655ed6710e5d0(player)) {
    return;
  }

  if(utility::flag("ts_ee_use_tv_in_cd")) {
    return;
  }

  level.var_7831e6ef21375119 = player;
  level notify(#"hash_e7c01930d6deadc0");
}

function function_5081fc7f6585ffa8(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_36f655ed6710e5d0(player) {
  if(!isalive(player)) {
    return false;
  }

  var_7edfb7397d122494 = level.var_1183dec06637753b.origin + (0, 0, 10);
  eye_origin = player getEye();
  var_e6aa572a52617aab = distancesquared(eye_origin, var_7edfb7397d122494) < getdvarint(@ "hash_d4917255f89db9d9", 300) * getdvarint(@ "hash_d4917255f89db9d9", 300);

  if(!var_e6aa572a52617aab) {
    return false;
  }

  if(!function_df921aebd0550f2(player)) {
    return false;
  }

  if(getdvarint(@ "hash_40a4c85e506e4854", 0) || isbot(player)) {
    return true;
  }

  view_angles = player getplayerangles();
  var_bc2e0d8c9229dda3 = utility::within_fov(eye_origin, view_angles, var_7edfb7397d122494, 0.766);

  if(!var_bc2e0d8c9229dda3) {
    return false;
  }

  var_962cc72bdeb1b161 = level.var_1183dec06637753b.angles;
  var_5782d0e1532bc457 = utility::within_fov(var_7edfb7397d122494, var_962cc72bdeb1b161, eye_origin, 0.5);

  if(!var_5782d0e1532bc457) {
    return false;
  }

  return true;
}

function private function_df921aebd0550f2(player) {
  eye_origin = player getEye();
  var_7edfb7397d122494 = level.var_1183dec06637753b.origin + (0, 0, 10);
  var_962cc72bdeb1b161 = level.var_1183dec06637753b.angles;
  var_65866ab9759cea50 = anglestoup(var_962cc72bdeb1b161);
  var_57b7eef3331730ec = var_7edfb7397d122494 - eye_origin;
  var_229309a134624c03 = vectordot(var_65866ab9759cea50, var_57b7eef3331730ec);
  return abs(var_229309a134624c03) <= abs(getdvarint(@ "hash_698acb61ca005314", 60));
}

function function_8320f7edb73a569(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");

  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level waittill(#"hash_e7c01930d6deadc0");
  level.var_1183dec06637753b setscriptablepartstate("model", utility::array_random(level.var_8579e313c0fd5de));
}

function function_44565824795ed12(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level.var_1183dec06637753b setscriptablepartstate("model", utility::array_random(level.var_8579e313c0fd5de));
  }
}

function function_e0a9bbbcc377789f(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  var_47abcfa1fbf1996a = utility::getStruct("js_ee_antenna_loc", "script_noteworthy");
  level.var_83802a603bd388fc = spawnscriptable("zm_sat_mantis_jumpscare_ee_antenna_short", var_47abcfa1fbf1996a.origin, var_47abcfa1fbf1996a.angles);
  var_caf3fc0d67c1dc41 = utility::getStructArray("js_ee_orb_loc", "script_noteworthy");
  var_5436542ff39a6049 = randomint(var_caf3fc0d67c1dc41.size);
  zm_quest::function_4eefe6de31f5ddab(#"hash_5dda52cb9ca13273", #"hash_97c3024b6fa0a627", var_5436542ff39a6049);
  level.var_b1929241711a687a = var_caf3fc0d67c1dc41[var_5436542ff39a6049];
  level.var_d6bfb36ad0f6a11f = playFX(level._effect["mantis_js_orb"], level.var_b1929241711a687a.origin, undefined, undefined, undefined, undefined, 1);
  level.var_91443af3b9d76a4e = "healthy_" + level.var_b1929241711a687a.targetname;
}

function function_a62c126ff30a5288(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    var_47abcfa1fbf1996a = utility::getStruct("js_ee_antenna_loc", "script_noteworthy");
    level.var_83802a603bd388fc = spawnscriptable("zm_sat_mantis_jumpscare_ee_antenna_short", var_47abcfa1fbf1996a.origin, var_47abcfa1fbf1996a.angles);
    var_caf3fc0d67c1dc41 = utility::getStructArray("js_ee_orb_loc", "script_noteworthy");

    if(zm_quest::function_73720cdf21c3cfd7(#"hash_5dda52cb9ca13273", #"hash_97c3024b6fa0a627")) {
      level.var_b1929241711a687a = var_caf3fc0d67c1dc41[zm_quest::function_73720cdf21c3cfd7(#"hash_5dda52cb9ca13273", #"hash_97c3024b6fa0a627")];
    } else {
      level.var_b1929241711a687a = utility::array_random(var_caf3fc0d67c1dc41);
    }

    level.var_d6bfb36ad0f6a11f = playFX(level._effect["mantis_js_orb"], level.var_b1929241711a687a.origin, undefined, undefined, undefined, undefined, 1);
    level.var_91443af3b9d76a4e = "healthy_" + level.var_b1929241711a687a.targetname;
  }
}

function function_f71fe67ecdff5371(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level thread function_80db7c101ff62294();
  level function_cb20b75fe2077c5f();
}

function function_d587fa822425b3b6(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    function_10392a0d3005a35c(level.var_d6bfb36ad0f6a11f);
  }
}

function function_923d2d44b31a68f6(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level thread function_cb20b75fe2077c5f();
}

function function_750f69adbb6d90ad(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level thread function_cb20b75fe2077c5f();
  }
}

function function_1a8c1cec23118bd0(players) {
  level endon(#"game_ended");
  level endon(#"hash_d2d0b070d78a4c2a");

  if(!isDefined(players)) {
    players = level.players;
  }

  foreach(player in players) {
    player.var_bee25557c00cac5d = 0;
  }

  while(true) {
    foreach(player in players) {
      if(!isalive(player)) {
        continue;
      }

      if(function_36f655ed6710e5d0(player)) {
        if(!player.var_bee25557c00cac5d) {
          player.var_bee25557c00cac5d = 1;
          player thread function_ca44c881c8ff8df1();
        }

        continue;
      }

      if(player.var_bee25557c00cac5d) {
        player.var_bee25557c00cac5d = 0;
        player notify(#"hash_87a3a9469853aaf9");
        player stoplocalsound("evt_ee_ts_tv_stare_riser");
        player playlocalsound(#"evt_ee_ts_tv_stare_riser_cancel");
      }
    }

    waitframe();
  }
}

function function_ca44c881c8ff8df1() {
  level endon(#"game_ended");
  self endon(#"hash_87a3a9469853aaf9");
  self endon(#"death");
  self playlocalsound(#"evt_ee_ts_tv_stare_riser");
  wait getdvarint(@ "hash_f127041097e38c60", 3);
  level notify(#"hash_d2d0b070d78a4c2a");
  self playlocalsound(#"hash_acac62ed7c68acd2");
}

function function_80db7c101ff62294() {
  level endon(#"game_ended");

  while(true) {
    var_ed5de936af0469db = level.var_83802a603bd388fc getscriptablepartstate("base");
    var_3059f0d7553e7643 = "healthy_" + level.var_b1929241711a687a.targetname;

    if(var_ed5de936af0469db == var_3059f0d7553e7643) {
      player = level.var_7831e6ef21375119;

      if(isalive(player)) {
        player playsoundtoplayer("evt_jumpscare_angel_right", player);
        return;
      }
    }

    wait 0.1;
  }
}

function private function_91db4f8b8dc9a7f8(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");

  if(var_97787b06ac7d7c0f) {
    return;
  }

  level utility::flag_set("mantis_js_play");
  player = level.var_7831e6ef21375119;

  if(b_skipped) {
    player = level.players[0];
  }

  if(isalive(player)) {
    player thread function_e8bf9da8afb7ffd0();
    level.var_91443af3b9d76a4e = "completed";
    level.var_1183dec06637753b setscriptablepartstate("model", utility::array_random(level.var_8579e313c0fd5de));
    player val::set("jumpscare", "show_hud", 0);
    playfxontagforclients(level._effect["mantis_js_image"], player, "j_head", player);
    wait 0.67;
    earthquake(0.5, 1.5, player.origin, 150);
    playrumbleonposition("grenade_rumble", player.origin);
    player playsoundtoplayer("evt_ruby_ee_jump_scare_stinger", player);
    wait 0.63;

    if(isDefined(player)) {
      player val::reset_all("jumpscare");
    }

    level notify(#"hash_780c1c9a7876598c");
    player allowads(1);
    function_10392a0d3005a35c(level.var_d6bfb36ad0f6a11f);
    player play_vo();
  }
}

function function_e8bf9da8afb7ffd0() {
  level endon(#"hash_780c1c9a7876598c");
  level endon(#"game_ended");

  while(true) {
    self setstance("stand", 0, 1);
    self allowads(0);
    wait 0.05;
  }
}

function function_cb20b75fe2077c5f() {
  level endon(#"game_ended");

  while(true) {
    level waittill(#"hash_e7c01930d6deadc0");
    var_ed5de936af0469db = level.var_83802a603bd388fc getscriptablepartstate("base");

    if(var_ed5de936af0469db == level.var_91443af3b9d76a4e) {
      var_fa1e85053456aff7 = randomint(6) + 1;

      for(i = 0; i < var_fa1e85053456aff7; i++) {
        level waittill(#"hash_e7c01930d6deadc0");
        level.var_1183dec06637753b setscriptablepartstate("model", utility::array_random(level.var_8579e313c0fd5de));
      }

      level.var_1183dec06637753b setscriptablepartstate("model", "no_girl");
      level thread function_1a8c1cec23118bd0();
      level waittill(#"hash_d2d0b070d78a4c2a");
      function_91db4f8b8dc9a7f8();
      return;
    } else {
      level.var_1183dec06637753b setscriptablepartstate("model", utility::array_random(level.var_8579e313c0fd5de));
    }

    wait 0.1;
  }
}

function play_vo() {
  if(level.var_171688915e51ec16) {
    return;
  }

  wait 2;
  var_db75d3de862ce072 = zm_vo::function_8c1a12974bd11f01(#"hash_58b99410ead708c5", #"bc_flavor_player_negative");

  if(var_db75d3de862ce072) {
    level.var_171688915e51ec16 = 1;
  }
}