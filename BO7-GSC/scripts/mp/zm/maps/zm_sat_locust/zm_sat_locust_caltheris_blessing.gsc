/*********************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_caltheris_blessing.gsc
*********************************************************************************/

#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_boss_fight.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_4f9ce8d249a99f4a;
#using script_53600bb9c82cbdf2;
#using scripts\mp\common\field_upgrades\field_upgrades_aether_shroud.gsc;
#using scripts\anim\dialogue;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\powerups;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\visibility_mode;
#using scripts\mp\common\powerups\powerups;
#using scripts\mp\laststand;
#using scripts\mp\playerachievements;
#using scripts\mp\playerlogic;

#namespace namespace_80d8c01bd3951689;

function function_22ddd2966fdfbd0() {
  powerups::register_powerup("locust_boss", &function_b3c780226073186c, &function_955dae5a970dd94a);
  callback::add(#"player_connect", &on_player_connect);
  callback::add(#"hash_22fdd0c3eb081084", &function_faa65c55f256000b);
  callback::add(#"hash_bf2f3d5470c22e57", &function_22fc08d53be6ae);
  callback::add(#"player_laststand", &on_player_laststand);

  foreach(player in level.players) {
    level thread function_fd089e2903b0723e(player);
  }

  level.var_65d57a041006dee5 = 0;
  level.var_1a1166e7984f4f9a = 0;
  level.var_669124beebe79b16 = 1;
  level.var_a7599e13d3805dc2 = [];
  level.var_40eff250088d8288 = trace::create_contents(0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1);
}

function function_cfa92a3ff6d70632() {
  callback::remove(#"player_connect", &on_player_connect);
  callback::remove(#"hash_22fdd0c3eb081084", &function_faa65c55f256000b);
  callback::remove(#"hash_bf2f3d5470c22e57", &function_22fc08d53be6ae);
  callback::remove(#"player_laststand", &on_player_laststand);
  level.var_669124beebe79b16 = 0;
}

function function_c3caec2115529287(aabb_min, aabb_max) {
  var_7d02479ccd765a5f = {
    #aabb_max: aabb_max, #aabb_min: aabb_min
  };
  level.var_a7599e13d3805dc2 = arraycombineunique(level.var_a7599e13d3805dc2, [var_7d02479ccd765a5f]);
}

function function_b3c780226073186c(str_powerup, ent_powerup) {
  logstring("[BLESSING] Activating blessing by " + self.name);
  players = powerups::function_d9e236f6cd5a99a4(str_powerup);
  logstring("[BLESSING] powerup players size " + players.size + " | level players size " + level.players.size);

  foreach(player in level.players) {
    level thread function_b5676fab48064d5a(player);
  }

  utility::delaythread(0.5, &zombie_boss_virgil::function_9c386609d0280bef, #"hash_c92603fbad70b904");
  thread callback::callback(#"hash_e75fd0c2334ddf6", {});
  level notify(#"hash_eabcf22a0e32a8dd");
}

function function_b5676fab48064d5a(player) {
  level endon(#"game_over");
  player endon(#"disconnect");
  logstring("[BLESSING] Reviving player " + player.name + " | isReallyAlive: " + player::isreallyalive(player) + " | sessionstate: " + player.sessionstate);

  if(getdvarint(@ "hash_e379740c2526acf7", 0)) {
    if(!player::isreallyalive(player) || player.sessionstate == "spectator") {
      start_time = gettime();
      player.var_14955bc056bab547 = 1;
      player visibility_mode::visibilitymode_unpackvalue();
      player thread playerlogic::spawnclient();
      player utility::waittill_any_timeout(5, "spawned_player");
      logstring("[BLESSING] Respawning player " + player.name + " took " + gettime() - start_time);
      assert(player::isreallyalive(player), "<dev string:x24>");
    }
  }

  if(player::isinlaststand(player)) {
    player laststand::exit("last_stand_revived", player);
  }

  var_b8b17c4c051bd983 = getdvarfloat(@ "hash_e34399116670a09b", 5);
  player thread function_589e3fd2d1581770(var_b8b17c4c051bd983);
  root = powerups::function_8ee77fc699f9d8c3();
  n_lifetime = root.powerups["locust_boss"].var_3f03b937c69044df;

  if(isDefined(level.powerup_timeout_override)) {
    n_lifetime = self[[level.powerup_timeout_override]](n_lifetime);
  }

  player thread namespace_567218689409ed7a::function_52318afc13635e7c("locust_boss", n_lifetime);
}

function private function_589e3fd2d1581770(var_b8b17c4c051bd983) {
  level endon(#"zm_game_over");
  self endon(#"death_or_disconnect");

  if(var_b8b17c4c051bd983 == 0) {
    return;
  }

  thread namespace_990f4bbf2f40eb8a::function_1136ead1ffb2b240();
  wait var_b8b17c4c051bd983;
  thread namespace_990f4bbf2f40eb8a::function_63c791098b816b7();
}

function function_6478eae486cfa1e7(player = undefined, var_92f29089da50af8d = 0) {
  level endon(#"game_ended");

  if(level.var_65d57a041006dee5) {
    return;
  }

  level.var_65d57a041006dee5 = 1;
  level.var_1a1166e7984f4f9a = 1;

  if(!isDefined(player)) {
    alive_players = utility::get_alive_players(1);
    player = utility::array_random(alive_players);
  }

  if(!isDefined(player)) {
    assertmsg("<dev string:x4b>");
    return;
  }

  player endon(#"death_or_disconnect");

  if(!function_cc7c499fa7e81793() && !getdvarint(@ "hash_cd26af899a846383", 0) && !var_92f29089da50af8d) {
    return;
  }

  player thread callback::callback(#"hash_aeec77b89ab49d7c", {});
  var_5905ab555eb7effd = function_44530372150997bf(player);
  player thread zm_utility::function_9cf333522f114129(0.75, 0.5);
  player playsoundtoplayer("evt_mq_white_out", player);
  var_88e2eea7afe6742 = utility::drop_to_ground(var_5905ab555eb7effd.origin, undefined, undefined, undefined, level.var_40eff250088d8288);
  level thread function_a52ecba3a2a5364e(var_88e2eea7afe6742, var_5905ab555eb7effd.angles, player);
}

function private function_a52ecba3a2a5364e(origin, angles, player) {
  level endon(#"game_ended");
  wait 2;
  var_360b0d0eff72607e = spawnscriptable("sat_zm_locust_blessing_pedestal", origin, angles);
  earthquake(0.5, 1, origin, 2000);

  if(isDefined(player)) {
    player thread callback::callback(#"hash_4909d16272fe4b", {});
  }

  level thread dialogue::say_global("dx_zm_lobf_bflo_ssrh_lbfcalbls");
  wait 2;
  level thread function_567c2ce5ecb68e84(origin);
  level waittill(#"hash_eabcf22a0e32a8dd");
  var_360b0d0eff72607e setscriptablepartstate(#"vfx", #"despawn");
  wait 1;
  var_360b0d0eff72607e freescriptable();
  level.var_1a1166e7984f4f9a = 0;
}

function private function_567c2ce5ecb68e84(origin) {
  level endon(#"game_ended");
  powerup = powerups::powerup_drop("locust_boss", origin + (0, 0, 200), -1);
  powerup endon(#"death", #"destroyed");
  powerup.angles += (0, 180, 0);
  powerup moveTo(origin + (0, 0, 60), 1.8, 0, 1.8);
  level thread function_99d7ac569d154fb6(powerup);
  wait 1.8;

  if(powerup) {
    down_vector = anglestoup(powerup.angles) * -1;
    powerup bobbing(down_vector, 1, 2, 0);
  }
}

function private function_99d7ac569d154fb6(powerup) {
  level endon(#"game_ended");
  powerup endon(#"death", #"destroyed");
  current_angle = 0;
  var_1cef78ce4063dc8e = gettime();
  var_c910bf3474005992 = gettime();

  while(isDefined(powerup)) {
    var_c910bf3474005992 = gettime();
    var_485197559e458c74 = (var_c910bf3474005992 - var_1cef78ce4063dc8e) * 0.001;
    var_1cef78ce4063dc8e = gettime();
    current_angle = math::wrap(0, 360, current_angle + var_485197559e458c74 * 65);
    x = cos(current_angle) + powerup.origin[0];
    y = sin(current_angle) + powerup.origin[1];
    vector = (x, y, 0) - (powerup.origin[0], powerup.origin[1], 0);
    new_angles = vectortoangles(vector);
    powerup.angles = new_angles;
    waitframe();
  }
}

function private function_cc7c499fa7e81793() {
  return level.var_7cc426dec43081df;
}

function private function_faa65c55f256000b(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(level.var_7cc426dec43081df) {
    return;
  }

  if(params.achievementid == 64034) {
    var_d9ecc1cbe0f8ebf7 = playerachievements::function_ce48098d17912e1f(self, 64034, "progress", 0);
  } else if(params.achievementid == 64041) {
    var_8137f9da4d70a0b8 = playerachievements::function_ce48098d17912e1f(self, 64041, "progress", 0);
  }

  if(isPlayer(self) && (var_d9ecc1cbe0f8ebf7 || var_8137f9da4d70a0b8)) {
    level.var_7cc426dec43081df = 1;
  }
}

function private function_fd089e2903b0723e(player) {
  if(!level.var_7cc426dec43081df) {
    var_c484894512e568bd = 64034;
    playerachievements::getstate(player, var_c484894512e568bd);
    var_6ecb2481cd81dd86 = 64041;
    playerachievements::getstate(player, var_6ecb2481cd81dd86);
  }
}

function private function_955dae5a970dd94a() {
  return false;
}

function private on_player_connect(params) {
  function_fd089e2903b0723e(self);
}

function private function_22fc08d53be6ae(params) {
  var_ab260cde1a778350 = 0;

  foreach(player in level.players) {
    if(!isDefined(player.var_35541497c394d312) || player.deaths == player.var_35541497c394d312) {
      var_ab260cde1a778350 = 1;
      break;
    }
  }

  if(level.var_1a1166e7984f4f9a && var_ab260cde1a778350) {
    return true;
  }

  if(!level.var_669124beebe79b16) {
    return false;
  } else if(level.var_65d57a041006dee5 && !level.var_1a1166e7984f4f9a) {
    return false;
  } else if(!function_cc7c499fa7e81793() && !getdvarint(@ "hash_cd26af899a846383", 0)) {
    return false;
  }

  alive_players = utility::get_alive_players(0);

  if(alive_players.size > 0) {
    return false;
  }

  if(!var_ab260cde1a778350) {
    return false;
  }

  level thread function_6478eae486cfa1e7(self);
  return true;
}

function private on_player_laststand(params) {
  level endon(#"game_over");
  self endon(#"death_or_disconnect");

  if(function_d4619d4a14c93fec()) {
    var_ef58452436339895 = namespace_20a35fb89d031e70::function_4266e2c0c79cdd07();

    if(var_ef58452436339895.size == 0 || player::function_74a9f49efde97961(self)) {
      function_22fc08d53be6ae();
      return;
    }

    wait 15;

    if(player::isinlaststand(self) && function_d4619d4a14c93fec()) {
      function_22fc08d53be6ae();
    }
  }
}

function private function_44530372150997bf(player) {
  var_d05f892b71c813f7 = [];
  var_3bcdd42135394f60 = utility::getStructArray("bossBlessingLoc", "targetname");

  if(!isDefined(player) || !isDefined(player.origin)) {
    return var_3bcdd42135394f60[0].origin;
  }

  var_6885806edb06b191 = player.origin + (0, 0, 20);

  foreach(var_399a0f97e8cb8e0b in var_3bcdd42135394f60) {
    if(var_399a0f97e8cb8e0b.script_noteworthy == "height_req" && var_399a0f97e8cb8e0b.origin[2] > var_6885806edb06b191[2]) {
      continue;
    }

    var_43beac991c2a0b6f = level.var_a7599e13d3805dc2.size == 0 ? 1 : 0;

    foreach(var_7d02479ccd765a5f in level.var_a7599e13d3805dc2) {
      if(math::function_47d0ed373b25c699(var_399a0f97e8cb8e0b.origin, var_7d02479ccd765a5f.aabb_min, var_7d02479ccd765a5f.aabb_max)) {
        var_43beac991c2a0b6f = 1;
        break;
      }
    }

    if(!var_43beac991c2a0b6f) {
      continue;
    }

    if(distance2dsquared(var_399a0f97e8cb8e0b.origin, var_6885806edb06b191) > 1000000) {
      continue;
    }

    var_d05f892b71c813f7[var_d05f892b71c813f7.size] = var_399a0f97e8cb8e0b;
  }

  if(var_d05f892b71c813f7.size <= 0) {
    assertmsg("<dev string:x8c>");
    var_d05f892b71c813f7 = var_3bcdd42135394f60;
  }

  var_8277262cdcb7c414 = sortbydistance(var_d05f892b71c813f7, var_6885806edb06b191);
  var_f5a1b40fe979a048 = undefined;
  var_5ef46917c3c1a388 = undefined;
  var_c42329c1613506d = undefined;
  player_forward = anglesToForward(player.angles);

  for(i = 0; i < var_8277262cdcb7c414.size; i++) {
    var_bd0a617893128b5e = var_8277262cdcb7c414[i];
    var_fd0acb6c683e8c07 = var_bd0a617893128b5e.origin + (0, 0, 65);
    direction_vector = vectorNormalize(var_fd0acb6c683e8c07 - var_6885806edb06b191);
    dot = vectordot(direction_vector, player_forward);

    if(dot >= 0.65) {
      result = trace::ray_trace(var_6885806edb06b191, var_fd0acb6c683e8c07, undefined, level.var_40eff250088d8288);
      var_ae194f870f400d1d = result["hittype"] == "hittype_world";

      if(!var_ae194f870f400d1d) {
        var_c42329c1613506d = var_bd0a617893128b5e;
        break;
      }

      if(!var_ae194f870f400d1d && dot > 0 && (!isDefined(var_5ef46917c3c1a388) || dot > var_5ef46917c3c1a388)) {
        var_f5a1b40fe979a048 = var_bd0a617893128b5e;
        var_5ef46917c3c1a388 = dot;
      }
    }
  }

  if(!isDefined(var_c42329c1613506d)) {
    var_c42329c1613506d = var_f5a1b40fe979a048;
  }

  if(!isDefined(var_c42329c1613506d)) {
    var_c42329c1613506d = var_8277262cdcb7c414[0];
  }

  return var_c42329c1613506d;
}

function function_d4619d4a14c93fec() {
  player = self;

  if(!player.var_5359a18f7e5dc0da && !player.var_5c81ab2cabcc273f && !player.var_282313ba8fafa8c6) {
    return false;
  }

  if(!player::isinlaststand(player) && isalive(player) && (player.sessionstate == "playing" || player.sessionstate == "playing_but_spectating")) {
    return false;
  }

  if(isalive(player) && player laststand::function_7072b516e6cffb7c() > 0) {
    return false;
  }

  if(isDefined(player.var_a7ea8e8db5509a19)) {
    return false;
  }

  if(level.var_e6e55ccba9ef0e84 > 0) {
    return false;
  }

  if(player val::get("allow_last_stand")) {
    return false;
  }

  if(player utility::callsharedfunc(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb", "specialty_quickrevive") && player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"quick_revive_last_chance") && player.var_84cde01ffd2cb360 < 3) {
    return true;
  }

  return false;
}