/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_556cff3c98539353.gsc
**********************************************/

#using script_3b6eb865087dc118;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_assault_rounds.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\utility;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_101578c1f044040d;

function private autoexec __init__system__() {
  system::register(#"hash_1f910fd713542d78", undefined, undefined, &init);
}

function init() {
  if(!getdvarint(@ "hash_70ef86ad43e08120", 0) && !level.var_8a98c33a6b47db4a) {
    return;
  }

  if(game_utility::getgametype() == "zm_rb_r_mod_survival") {
    return;
  }

  if(!getdvarint(@ "hash_be4855acac8d71e9", 0)) {
    level utility::flag_wait_or_timeout("cursed_mode_validation_set", 120);
  }

  if(!level.var_75e4ad2e594a0834 && !getdvarint(@ "hash_be4855acac8d71e9", 0)) {
    return;
  }

  if(!level.var_75e4ad2e594a0834 && !getdvarint(@ "hash_307752bc7a505a1f", 0)) {
    return;
  }

  level utility::waittill_notify_or_timeout("relic_level_set", 15);
  level._effect[#"hash_f035928178dab68c"] = loadfxasset("vfx_sat_gameplay_zm_cr_sc_trail_red");
  level._effect[#"zombie_impact"] = loadfxasset("vfx_sat_gameplay_zm_cr_sc_impact_red");
  level._effect[#"hash_b2ce1ecad6ed0eeb"] = loadfxasset("vfx_t10_gameplay_zm_magic_box_bunny_rarity_white_disappear");
  level callback::add("on_round_start", &function_5aea60ff18d0f508);

  switch (level.var_7b4a8d359bf67f40) {
    case 0:
      function_487f9e5930842a56();
      logstring("[R_MOD] Locust Relic EE's unlocked successfully, Tier 0");
      break;
    case 1:
      function_487f9e5930842a56();
      function_463fd72850c2f91b();
      logstring("[R_MOD] Locust Relic EE's unlocked successfully, Tier 1");
      break;
    case 2:
      function_487f9e5930842a56();
      function_463fd72850c2f91b();
      level thread function_162ad694402905d0();
      logstring("[R_MOD] Locust Relic EE's unlocked successfully, Tier 2");
      break;
    case 3:
      function_487f9e5930842a56();
      function_463fd72850c2f91b();
      level thread function_162ad694402905d0();
      logstring("[R_MOD] Locust Relic EE's unlocked successfully, Tier 3");
      break;
  }

  level callback::add(#"hash_cc320162d769daec", &function_f7f8879b0284af5c);
  level callback::add(#"hash_1c0d5271eaecb02d", &function_1ddd99ce98d6dab8);

  level thread function_73c9bcc0bccf708c();
}

function function_f7f8879b0284af5c(params) {
  level utility::flag_set("relic_challenge_active");

  if(level utility::flag("ar_active")) {
    level namespace_132acff499720d13::function_ae879757529e15f2();
  }

  level namespace_132acff499720d13::function_447994b36acdda3d(1);
}

function function_5aea60ff18d0f508(params) {
  round_number = params.roundnumber;

  if(round_number >= 20 && !level utility::flag("round_20_triggered")) {
    level utility::flag_set("round_20_triggered");
    function_cbd9dd3a226ed4ff();
  }

  if(round_number >= 60 && level.var_7b4a8d359bf67f40 >= 2) {
    function_e79f0c1a2068c143();
    level callback::remove("on_round_start", &function_5aea60ff18d0f508);
    return;
  }
}

function function_1ddd99ce98d6dab8(params) {
  var_2cec3a304ac8ac34 = params.var_2cec3a304ac8ac34;
  level utility::flag_clear("relic_challenge_active");
  level namespace_132acff499720d13::function_447994b36acdda3d(0);

  switch (var_2cec3a304ac8ac34) {
    case % "hash_206c58be07475f03":
      level utility::flag_clear("gp_already_spawned");
      break;
    case % "hash_75da7916dbe1672a":
      level utility::flag_clear("gp_already_spawned");
      break;
    case % "hash_6450e64abe7e170f":
      level utility::flag_clear("yp_already_spawned");
      break;
    case % "hash_591f83c2d331a8ba":
      level utility::flag_clear("yp_already_spawned");
      break;
    case % "hash_2a3c31ac35b565e6":
      level utility::flag_clear("rp_already_spawned");
      break;
    case % "hash_141e115159c7b3f1":
      level utility::flag_clear("rp_already_spawned");
      break;
  }
}

function function_f0455727c434a739() {
  foreach(player in level.players) {
    player playlocalsound("evt_relic_challenge_unlocked_mrpeeks_stinger");
  }

  iprintlnbold("<dev string:x24>");
}

function function_487f9e5930842a56() {
  level callback::add(#"player_damaged", &on_player_damaged);
  function_33ef949d00588e26();
}

function function_463fd72850c2f91b() {
  level.var_53e8b3b9893b1d76 = [];
  level callback::add("zm_packed_weapon", &function_9402be2bc53d7fa);
  level.var_aebf13d0807e86a6 = 0;
  level callback::add("hornetww_enemy_transformed", &function_a25595c9bb77842c);
  level thread function_f56e5da5fdd6166d();
}

function function_162ad694402905d0() {
  level endon(#"game_ended");
  level utility::flag_wait_or_timeout("relic_states_restored", 10);

  if(level.var_1f33183f27882b21) {
    function_474c47f826827553();
    return;
  }

  level thread function_31acaf494a90e4ef();
}

function function_cbd9dd3a226ed4ff() {
  function_198ada1a05e9da4a();
}

function function_e79f0c1a2068c143() {
  function_67818faad572a625();
}

function function_33ef949d00588e26() {
  level.var_c7aceb6241203cb2 = utility::spawn_model("sat_zm_drum_sticks", (823.237, -22644.6, 201.263), (67.2123, 136.242, 100.215));
  level.var_c1843055414a8ded = zm_quest::function_91f9590e98d57ff6(level.var_c7aceb6241203cb2.origin, &function_56600300de4cd01, &function_1319fba4f77fd12a, "small");
  level.var_c7acea6241203a7f = utility::spawn_model("sat_zm_drum_sticks", (-1496.61, -17373.4, 1222.58), (359.963, 121.998, 0.398653));
  level.var_11af6d00513c1546 = zm_quest::function_91f9590e98d57ff6(level.var_c7acea6241203a7f.origin, &function_2782f5042bf77f72, &function_1319fba4f77fd12a, "small");
}

function function_1319fba4f77fd12a(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_56600300de4cd01(player) {
  level.var_c1843055414a8ded freescriptable();
  player thread utility::function_72b6372d2d8c997("iw8_ges_plyr_loot_pickup", 1);
  level.var_c7aceb6241203cb2 delete();
  level utility::flag_set("drumstick_1_picked_up");
  function_7081342e9eb3f5ce();
}

function function_2782f5042bf77f72(player) {
  level.var_11af6d00513c1546 freescriptable();
  player thread utility::function_72b6372d2d8c997("iw8_ges_plyr_loot_pickup", 1);
  level.var_c7acea6241203a7f delete();
  level utility::flag_set("drumstick_2_picked_up");
  function_7081342e9eb3f5ce();
}

function function_7081342e9eb3f5ce() {
  if(level utility::flag("drumstick_1_picked_up") && level utility::flag("drumstick_2_picked_up")) {
    iprintlnbold("INTENSE DRUMMING");
    level.players[0] playsoundtoteam("evt_relicq_taiko_stinger", "allies");
    level.var_b0a8f69d50995d3d = spawnscriptable("sat_zm_db_part", (2781.31, -22137.4, 475.436), (0, 75.7994, 0));
    level.var_b0a8f69d50995d3d setscriptablepartstate("vfx", "on");
    level.var_f229d50a9b599068 = zm_quest::function_91f9590e98d57ff6(level.var_b0a8f69d50995d3d.origin, &function_829eaefcf4069659, &function_1319fba4f77fd12a, "small");
    level.var_c882d1f3f040c1c4 = spawnscriptable("sat_zm_db_part", (3054.92, -22206.7, 475.436), (0, 75.7994, 0));
    level.var_ae6ca7e0e339d3b3 = [[1, 2, 1, 2, 2, 1, 1, 2, 1, 2], [2, 1, 2, 1, 1, 2, 2, 1, 2, 1], [1, 1, 2, 2, 1, 2, 1, 1, 2, 2]];
    var_b8e9d2910891b21a = getEnt("jp_d_1", "targetname");
    var_b8e9d1910891afe7 = getEnt("jp_d_2", "targetname");
    var_b8e9d2910891b21a.number = 1;
    var_b8e9d1910891afe7.number = 2;
    var_b8e9d2910891b21a thread function_c9a494f8e9723eb5();
    var_b8e9d1910891afe7 thread function_c9a494f8e9723eb5();
  }
}

function function_829eaefcf4069659(params) {
  level endon(#"game_ended");
  iprintlnbold("DRUM SEQUENCE STARTED");
  level.var_f229d50a9b599068 freescriptable();
  level.var_b0a8f69d50995d3d setscriptablepartstate("vfx", "off");
  level.var_68f9d68bfe4ded48 = utility::array_random(level.var_ae6ca7e0e339d3b3);
  level.var_58680ad86fa2b94e = [level.var_68f9d68bfe4ded48[0], level.var_68f9d68bfe4ded48[1], level.var_68f9d68bfe4ded48[2]];
  level.var_586809d86fa2b71b = [level.var_68f9d68bfe4ded48[0], level.var_68f9d68bfe4ded48[1], level.var_68f9d68bfe4ded48[2], level.var_68f9d68bfe4ded48[3], level.var_68f9d68bfe4ded48[4], level.var_68f9d68bfe4ded48[5]];
  level.var_586808d86fa2b4e8 = [level.var_68f9d68bfe4ded48[0], level.var_68f9d68bfe4ded48[1], level.var_68f9d68bfe4ded48[2], level.var_68f9d68bfe4ded48[3], level.var_68f9d68bfe4ded48[4], level.var_68f9d68bfe4ded48[5], level.var_68f9d68bfe4ded48[6], level.var_68f9d68bfe4ded48[7], level.var_68f9d68bfe4ded48[8], level.var_68f9d68bfe4ded48[9]];
  level.var_4b3883c14a465721 = [];
  wait 3;
  function_ee32101b6bd70083();
}

function function_ee32101b6bd70083() {
  level endon(#"game_ended");

  for(i = 0; i < level.var_58680ad86fa2b94e.size; i++) {
    switch (level.var_58680ad86fa2b94e[i]) {
      case 1:
        level.var_b0a8f69d50995d3d setscriptablepartstate("vfx", "impact_1");
        break;
      case 2:
        level.var_c882d1f3f040c1c4 setscriptablepartstate("vfx", "impact_2");
        break;
    }

    wait 0.5;
  }

  level utility::flag_set("check_pattern");
}

function function_ee32111b6bd702b6() {
  level endon(#"game_ended");

  for(i = 0; i < level.var_586809d86fa2b71b.size; i++) {
    switch (level.var_586809d86fa2b71b[i]) {
      case 1:
        level.var_b0a8f69d50995d3d setscriptablepartstate("vfx", "impact_1");
        break;
      case 2:
        level.var_c882d1f3f040c1c4 setscriptablepartstate("vfx", "impact_2");
        break;
    }

    wait 0.5;
  }

  level utility::flag_set("check_pattern");
}

function function_ee32121b6bd704e9() {
  level endon(#"game_ended");

  for(i = 0; i < level.var_586808d86fa2b4e8.size; i++) {
    switch (level.var_586808d86fa2b4e8[i]) {
      case 1:
        level.var_b0a8f69d50995d3d setscriptablepartstate("vfx", "impact_1");
        break;
      case 2:
        level.var_c882d1f3f040c1c4 setscriptablepartstate("vfx", "impact_2");
        break;
    }

    wait 0.5;
  }

  level utility::flag_set("check_pattern");
}

function function_c9a494f8e9723eb5() {
  self endon(#"death");

  while(isDefined(self)) {
    self waittill(#"damage", damage, eattacker, direction_vec, point, smeansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(isPlayer(eattacker) && level utility::flag("check_pattern")) {
      level.var_4b3883c14a465721[level.var_4b3883c14a465721.size] = self.number;

      if(self.number == 1) {
        eattacker playsoundtoplayer("evt_relicq_taiko_drum_hit_low", eattacker);
        level.var_b0a8f69d50995d3d setscriptablepartstate("vfx", "impact_1");
      } else {
        eattacker playsoundtoplayer("evt_relicq_taiko_drum_hit_high", eattacker);
        level.var_c882d1f3f040c1c4 setscriptablepartstate("vfx", "impact_2");
      }

      if(level.var_4b3883c14a465721.size == 3 && !level utility::flag("drum_challenge_1_complete")) {
        if(function_ea8504884bce150f(level.var_4b3883c14a465721, level.var_58680ad86fa2b94e)) {
          iprintlnbold("DRUM SEQUENCE COMPLETE");
          level utility::flag_set("drum_challenge_1_complete");

          if(level.var_4b3883c14a465721.size == 3) {
            level utility::flag_clear("check_pattern");
            wait 2;
            function_ee32111b6bd702b6();
          }
        } else {
          iprintlnbold("DRUM SEQUENCE FAILED, TRY AGAIN");
          level.players[0] playsoundtoteam("evt_plr_oob_impact_laugh", "allies");
          level.var_f229d50a9b599068 = zm_quest::function_91f9590e98d57ff6(level.var_b0a8f69d50995d3d.origin, &function_829eaefcf4069659, &function_1319fba4f77fd12a, "small");
          level.var_b0a8f69d50995d3d setscriptablepartstate("vfx", "on");
          level utility::flag_clear("check_pattern");
        }

        level.var_4b3883c14a465721 = [];
      } else if(level.var_4b3883c14a465721.size == 6 && !level utility::flag("drum_challenge_2_complete")) {
        if(function_ea8504884bce150f(level.var_4b3883c14a465721, level.var_586809d86fa2b71b)) {
          iprintlnbold("DRUM SEQUENCE COMPLETE");
          level utility::flag_set("drum_challenge_2_complete");

          if(level.var_4b3883c14a465721.size == 6) {
            level utility::flag_clear("check_pattern");
            wait 2;
            function_ee32121b6bd704e9();
          }
        } else {
          iprintlnbold("DRUM SEQUENCE FAILED, TRY AGAIN");
          level.players[0] playsoundtoteam("evt_plr_oob_impact_laugh", "allies");
          level.var_f229d50a9b599068 = zm_quest::function_91f9590e98d57ff6(level.var_b0a8f69d50995d3d.origin, &function_829eaefcf4069659, &function_1319fba4f77fd12a, "small");
          level.var_b0a8f69d50995d3d setscriptablepartstate("vfx", "on");
          level utility::flag_clear("check_pattern");
          level utility::flag_clear("drum_challenge_1_complete");
        }

        level.var_4b3883c14a465721 = [];
      } else if(level.var_4b3883c14a465721.size == 10 && !level utility::flag("drum_challenge_3_complete")) {
        if(function_ea8504884bce150f(level.var_4b3883c14a465721, level.var_586808d86fa2b4e8)) {
          iprintlnbold("DRUM SUCCESS. PORTAL SPAWNED");
          level utility::flag_set("drum_challenge_3_complete");
          function_a9c2a28c5918ed14();
        } else {
          iprintlnbold("DRUM SEQUENCE FAILED, TRY AGAIN");
          level.players[0] playsoundtoteam("evt_plr_oob_impact_laugh", "allies");
          level.var_f229d50a9b599068 = zm_quest::function_91f9590e98d57ff6(level.var_b0a8f69d50995d3d.origin, &function_829eaefcf4069659, &function_1319fba4f77fd12a, "small");
          level.var_b0a8f69d50995d3d setscriptablepartstate("vfx", "on");
          level utility::flag_clear("drum_challenge_1_complete");
          level utility::flag_clear("drum_challenge_2_complete");
          level utility::flag_clear("check_pattern");
        }
      }

      continue;
    }

    if(level utility::flag("drum_challenge_3_complete")) {
      if(self.number == 1) {
        eattacker playsoundtoplayer("evt_relicq_taiko_drum_hit_low", eattacker);
        level.var_b0a8f69d50995d3d setscriptablepartstate("vfx", "impact_1");
        continue;
      }

      eattacker playsoundtoplayer("evt_relicq_taiko_drum_hit_high", eattacker);
      level.var_c882d1f3f040c1c4 setscriptablepartstate("vfx", "impact_2");
    }
  }
}

function function_ea8504884bce150f(a, b) {
  if(a.size != b.size) {
    return false;
  }

  for(i = 0; i < a.size; i++) {
    if(a[i] != b[i]) {
      return false;
    }
  }

  return true;
}

function function_a9c2a28c5918ed14() {
  level thread function_f0455727c434a739();
  Relic = % "hash_206c58be07475f03";
  index = level.var_c4ffb30e278ebec8[Relic].portalindex;
  namespace_a6c33b614364964::portal_spawn("easy" + "_" + index, level.var_90792de34fb52a71[index], Relic);
  level utility::flag_set("gp_already_spawned");
  level utility::flag_set("Gramophone_portal_spawned");
}

function on_player_damaged(params) {
  player = params.victim;

  if(isPlayer(player) && isai(params.eattacker) && !player.var_8ae5ca58b26bdb07) {
    player.var_8ae5ca58b26bdb07 = 1;
  }

  foreach(player in level.players) {
    if(!player.var_8ae5ca58b26bdb07) {
      return;
    }
  }

  level callback::remove(#"player_damaged", &on_player_damaged);
}

function function_198ada1a05e9da4a() {
  foreach(player in level.players) {
    if(!player.var_8ae5ca58b26bdb07) {
      level thread function_f0455727c434a739();
      Relic = % "hash_75da7916dbe1672a";
      index = level.var_c4ffb30e278ebec8[Relic].portalindex;
      namespace_a6c33b614364964::portal_spawn("easy" + "_" + index, level.var_90792de34fb52a71[index], Relic);
      level utility::flag_set("gp_already_spawned");
      level utility::flag_set("Druid_Stone_portal_spawned");
      continue;
    }
  }
}

function function_9402be2bc53d7fa(params) {
  weapon = params.var_101633ed971732ba.basename;

  if(!arraycontains(level.var_53e8b3b9893b1d76, weapon)) {
    level.var_53e8b3b9893b1d76[level.var_53e8b3b9893b1d76.size] = weapon;

    if(level.var_53e8b3b9893b1d76.size >= 10) {
      level callback::remove("zm_packed_weapon", &function_9402be2bc53d7fa);
      function_8d884014f4afa8b5();
    }
  }
}

function function_8d884014f4afa8b5() {
  level thread function_f0455727c434a739();
  Relic = % "hash_6450e64abe7e170f";
  index = level.var_c4ffb30e278ebec8[Relic].portalindex;
  namespace_a6c33b614364964::portal_spawn("medium" + "_" + index, level.var_6db8e79c25b8c282[index], Relic);
  level utility::flag_set("yp_already_spawned");
  level utility::flag_set("film_reel_portal_spawned");
}

function function_a25595c9bb77842c(params) {
  if(isPlayer(params.player) && params.player.var_c57f806cdbe02917) {
    trigger = params.player.trigger;

    if(trigger) {
      if(!isDefined(trigger.var_8ab0e58f0bcb46ff)) {
        trigger.var_8ab0e58f0bcb46ff = 0;
      }

      trigger.var_8ab0e58f0bcb46ff++;
      iprintlnbold("Number of Cats Spawned: " + trigger.var_8ab0e58f0bcb46ff);

      if(trigger.var_8ab0e58f0bcb46ff >= 10 && !trigger utility::ent_flag("shard_goal_hit")) {
        trigger utility::ent_flag_set("shard_goal_hit");
        origin = params.player.var_a17db18dd0ef4f8b;
        function_7b2fb84695fd02a(origin, trigger);
      }
    }
  }
}

function private function_7b2fb84695fd02a(origin, bubble) {
  self notify(#"hash_e4a564660d93f992");
  self endon(#"hash_e4a564660d93f992");
  level endon(#"game_ended");
  level waittill(#"hash_bc7f638fd89c632f");
  ground_pos = utility::drop_to_ground(origin, 5, 3);

  switch (level.var_aebf13d0807e86a6) {
    case 0:
      if(!level utility::flag("first_plate_shard_spawned")) {
        level.var_81362a66fb5e95af = utility::spawn_model("s4_jpn_crockery_plate_04_s1_f0", ground_pos + (0, 0, 10), (0, 0, 0));
        level utility::flag_set("first_plate_shard_spawned");
        level.var_81362a66fb5e95af thread function_25684080cbb71219("first_plate_shard_spawned");
      }

      break;
    case 1:
      if(!level utility::flag("second_plate_shard_spawned")) {
        level.var_81362a66fb5e95af = utility::spawn_model("s4_jpn_crockery_plate_04_s1_f1", ground_pos + (0, 0, 10), (0, 0, 0));
        level utility::flag_set("second_plate_shard_spawned");
        level.var_81362a66fb5e95af thread function_25684080cbb71219("second_plate_shard_spawned");
      }

      break;
    case 2:
      if(!level utility::flag("third_plate_shard_spawned")) {
        level.var_81362a66fb5e95af = utility::spawn_model("s4_jpn_crockery_plate_04_s1_f2", ground_pos + (0, 0, 10), (0, 0, 0));
        level utility::flag_set("third_plate_shard_spawned");
        level.var_81362a66fb5e95af thread function_25684080cbb71219("third_plate_shard_spawned");
      }

      break;
    case 3:
      if(!level utility::flag("fourth_plate_shard_spawned")) {
        level.var_81362a66fb5e95af = utility::spawn_model("s4_jpn_crockery_plate_04_s1_f3", ground_pos + (0, 0, 10), (0, 0, 0));
        level.var_81362a66fb5e95af.final = 1;
        level utility::flag_set("fourth_plate_shard_spawned");
        level.var_81362a66fb5e95af thread function_25684080cbb71219("fourth_plate_shard_spawned");
      }

      break;
    default:
      break;
  }

  level.var_81362a66fb5e95af hudoutlineenable("outline_depth_orange");
  level.var_76b4aaf7738d0416 = zm_quest::function_91f9590e98d57ff6(level.var_81362a66fb5e95af.origin, &function_10e332cdb669d1de, &function_efee8c30b39f2dc0, "medium");

  if(isDefined(bubble)) {
    bubble.var_8ab0e58f0bcb46ff = 0;
    bubble utility::ent_flag_clear("shard_goal_hit");
  }
}

function function_10e332cdb669d1de(player) {
  level.var_76b4aaf7738d0416 freescriptable();
  player thread utility::function_72b6372d2d8c997("iw8_ges_plyr_loot_pickup", 1);

  if(level.var_81362a66fb5e95af) {
    level.var_81362a66fb5e95af delete();
  }

  level.var_aebf13d0807e86a6++;

  if(level.var_81362a66fb5e95af.final) {
    level callback::remove("hornetww_enemy_transformed", &function_a25595c9bb77842c);
    level utility::flag_set("bubble_shards_collected");
    level.var_ad9426c4d09c94a1 = zm_quest::function_91f9590e98d57ff6((2249.37, -20080.9, 413.868), &function_659d99ee23316727, &function_efee8c30b39f2dc0, "small");
  }
}

function private function_25684080cbb71219(flag) {
  level endon(#"game_ended");
  wait 60;
  level utility::flag_clear(flag);

  if(isDefined(self)) {
    self delete();
  }
}

function function_659d99ee23316727(player) {
  level.var_ad9426c4d09c94a1 freescriptable();
  level.var_aa387f19ab3cc8d3 = utility::spawn_model("s4_jpn_crockery_plate_04_s1_f0", (2237.88, -20086.2, 407.094), (0, 279.899, 15.3995));
  level.var_aa388019ab3ccb06 = utility::spawn_model("s4_jpn_crockery_plate_04_s1_f1", (2255.72, -20074.4, 406.831), (350.571, 282.184, -13.6879));
  level.var_aa388119ab3ccd39 = utility::spawn_model("s4_jpn_crockery_plate_04_s1_f2", (2257.44, -20089.6, 410.997), (2.13965, 279.384, -6.90811));
  level.var_aa388219ab3ccf6c = utility::spawn_model("s4_jpn_crockery_plate_04_s1_f3", (2243.75, -20071.5, 406.799), (350.029, 280.862, -7.00901));
  level.var_47e95e9549333200 = spawnscriptable("sat_zm_bf_cr", (2249.37, -20080.9, 413.868) + (0, 0, -5));
  level scriptable::scriptable_adddamagedcallback(&function_66234704e7e8fb24);
}

function function_66234704e7e8fb24(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != "sat_zm_bf_cr") {
    return;
  }

  if(isPlayer(eattacker)) {
    if(isPlayer(eattacker) && (objweapon.basename == "sat_molotov_zm" || einflictor.ammo_mod[0].ammomodname == "napalmburst")) {
      iprintlnbold("SHARD LIT");
      level.var_47e95e9549333200 setscriptablepartstate("vfx", "on");
      level scriptable::function_dc174fecebb79952(&function_66234704e7e8fb24);
      function_27411853383b6fa();
      return;
    }
  }
}

function function_27411853383b6fa() {
  level endon(#"game_ended");
  level.var_aa387f19ab3cc8d3 moveTo((2243.44, -20082.9, 414.949), 4);
  level.var_aa387f19ab3cc8d3 rotateTo((0, 279.299, 0), 4);
  level.var_aa388019ab3ccb06 moveTo((2252.58, -20078.5, 415.033), 4);
  level.var_aa388019ab3ccb06 rotateTo((0, 279.299, 0), 4);
  level.var_aa388119ab3ccd39 moveTo((2249.5, -20083.1, 414.648), 4);
  level.var_aa388119ab3ccd39 rotateTo((0, 279.299, 0), 4);
  level.var_aa388219ab3ccf6c moveTo((2246.04, -20076.7, 414.793), 4);
  level.var_aa388219ab3ccf6c rotateTo((0, 279.299, 0), 4);
  wait 4;

  if(level.var_aa387f19ab3cc8d3) {
    level.var_aa387f19ab3cc8d3 thread function_e913129007a415da();
  }

  if(level.var_aa388019ab3ccb06) {
    level.var_aa388019ab3ccb06 thread function_e913129007a415da();
  }

  if(level.var_aa388119ab3ccd39) {
    level.var_aa388119ab3ccd39 thread function_e913129007a415da();
  }

  if(level.var_aa388219ab3ccf6c) {
    level.var_aa388219ab3ccf6c thread function_e913129007a415da();
  }

  wait 1;

  if(level.var_aa387f19ab3cc8d3) {
    level.var_aa387f19ab3cc8d3 delete();
  }

  if(level.var_aa388019ab3ccb06) {
    level.var_aa388019ab3ccb06 delete();
  }

  if(level.var_aa388119ab3ccd39) {
    level.var_aa388119ab3ccd39 delete();
  }

  if(level.var_aa388219ab3ccf6c) {
    level.var_aa388219ab3ccf6c delete();
  }

  level.var_8a12e7bf44e6d757 = utility::spawn_model("s4_jpn_crockery_plate_04", (2249.37, -20080.9, 413.868), (0, 0, 0));
  playFXOnTag(level._effect[#"hash_b2ce1ecad6ed0eeb"], level.var_8a12e7bf44e6d757, "tag_origin");
  level.var_8a12e7bf44e6d757 thread function_6a702464aa958016(1.5, 1, 1);
  level.var_8a12e7bf44e6d757 hudoutlineenable("outline_depth_orange");
  level.var_f2832b10110d719e = zm_quest::function_91f9590e98d57ff6(level.var_8a12e7bf44e6d757.origin, &function_b28b12537a0cdb5a, &function_efee8c30b39f2dc0, "small");
}

function function_e913129007a415da() {
  utility::do_jitter(0.25, 1);
}

function private function_6a702464aa958016(bobspeed, var_72aed9155bce2622, var_d48e0d459055ebb1) {
  self endon(#"death");
  level endon(#"game_ended");
  self movez(3, 0.1);
  self waittill(#"movedone");
  move_dir = 1;
  var_fa4972d870c3e4ba = bobspeed * 0.25;

  while(isDefined(self)) {
    self movez(3 * move_dir, bobspeed, var_fa4972d870c3e4ba, var_fa4972d870c3e4ba);
    self waittill(#"movedone");
    move_dir *= -1;
  }
}

function function_b28b12537a0cdb5a(player) {
  level.var_f2832b10110d719e freescriptable();
  player thread utility::function_72b6372d2d8c997("iw8_ges_plyr_loot_pickup", 1);

  if(level.var_8a12e7bf44e6d757) {
    level.var_8a12e7bf44e6d757 delete();
    level utility::flag_set("plate_healed");
  }
}

function function_f56e5da5fdd6166d() {
  level endon(#"game_ended");
  level waittill(#"hash_48aaea7cfb9faf8a");

  if(level utility::flag("plate_healed")) {
    level.Catnip = utility::spawn_model("sat_zm_catnip_pile", (-1572.6, -20590.3, 328.056), (0, 272.7, 0));
    level.var_ac4492d3e32fe10 = zm_quest::function_91f9590e98d57ff6(level.Catnip.origin, &function_1d0f0c7262d0da43, &function_efee8c30b39f2dc0, "small");
  }
}

function function_1d0f0c7262d0da43(player) {
  level.var_ac4492d3e32fe10 freescriptable();
  player thread utility::function_72b6372d2d8c997("iw8_ges_plyr_loot_pickup", 1);
  level.Catnip delete();
  level.var_93dbeff64701e017 = zm_quest::function_91f9590e98d57ff6((-38.7374, -21038.2, 608.726), &function_bc54ce9466d7ae88, &function_efee8c30b39f2dc0, "small");
}

function function_efee8c30b39f2dc0(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_bc54ce9466d7ae88(player) {
  level.var_93dbeff64701e017 freescriptable();
  player thread utility::function_72b6372d2d8c997("iw8_ges_plyr_loot_pickup", 1);
  level.var_a07bdd4fb3859c6b = spawnscriptable("sat_zm_p_of", (-38.7374, -21038.2, 608.726), (0, 0, -5.39967));
  level.var_d713928286d18cc0 = utility::spawn_model("sat_zm_catnip_pile", (-38.4957, -21038.3, 609.638), (0, 0, -5.39967));
  function_fa9b44356388b259();
}

function function_fa9b44356388b259() {
  level endon(#"game_ended");
  level endon(#"offering_complete");

  while(true) {
    level waittill(#"ar_active");

    if(level.var_aa68f0927495c6f6.var_af25b3c79b1063ba == "ar_sec4") {
      level.var_f2ce23fbbe426ddc = 0;

      if(!level callback::exists("on_zombie_ai_killed", &function_a98bca4db5d01e54)) {
        level callback::add("on_zombie_ai_killed", &function_a98bca4db5d01e54);
      }
    }

    level waittill(#"hash_4ec37258f8cf095d");
    level callback::remove("on_zombie_ai_killed", &function_a98bca4db5d01e54);
    wait 5;
  }
}

function function_a98bca4db5d01e54(params) {
  level endon(#"game_ended");
  level endon(#"hash_4ec37258f8cf095d");
  var_251f4e1af05f5cd3 = zone_manager::get_current_zone();

  if(isPlayer(params.eattacker) || isPlayer(params.eattacker.owner)) {
    if((var_251f4e1af05f5cd3.script_zone_name == "zone_main_bailey_a" || var_251f4e1af05f5cd3.script_zone_name == "zone_main_bailey_b" || var_251f4e1af05f5cd3.script_zone_name == "zone_main_bailey_c" || var_251f4e1af05f5cd3.script_zone_name == "zone_main_bailey_d") && params.objweapon.basename == "sat_ww_hornet_zm") {
      level.var_f2ce23fbbe426ddc++;
      utility::function_24215250530eaebc(self getcentroid(), (-38.7374, -21038.2, 608.726), level._effect[#"hash_f035928178dab68c"], level._effect[#"zombie_impact"]);
    }

    if(level.var_f2ce23fbbe426ddc >= 50 && !level utility::flag("offering_complete")) {
      level utility::flag_set("offering_complete");
      level notify(#"offering_complete");
      level callback::remove("on_zombie_ai_killed", &function_a98bca4db5d01e54);

      if(level.var_a07bdd4fb3859c6b) {
        level.var_a07bdd4fb3859c6b setscriptablepartstate("vfx", "on");

        if(level.var_d713928286d18cc0) {
          level.var_d713928286d18cc0 delete();
        }

        level.var_a07bdd4fb3859c6b setscriptablepartstate("model", "off");
        wait 2;
        level.var_a07bdd4fb3859c6b freescriptable();
      }

      function_65bf8ecb715b161();
    }
  }
}

function function_65bf8ecb715b161() {
  level thread function_f0455727c434a739();
  Relic = % "hash_591f83c2d331a8ba";
  index = level.var_c4ffb30e278ebec8[Relic].portalindex;
  namespace_a6c33b614364964::portal_spawn("medium" + "_" + index, level.var_6db8e79c25b8c282[index], Relic);
  level callback::remove("on_zombie_ai_killed", &function_a98bca4db5d01e54);
  level utility::flag_set("yp_already_spawned");
  level utility::flag_set("valkyrie_helmet_portal_spawned");
}

function function_31acaf494a90e4ef() {
  level endon(#"game_ended");
  level utility::waittill_any("hornet_mq_mystery_solved_first_attempt");
  level thread function_ae1871cef2cc9607();
  level thread function_1753d5269944fe74();
}

function function_1753d5269944fe74() {
  level endon(#"game_ended");
  level utility::waittill_any("hornet_mq_bossfight_fasttravel_started");

  if(level.var_34e63a4fefd119e) {
    level.var_34e63a4fefd119e freescriptable();
  }

  if(level.var_34e62a4fefd0f6b) {
    level.var_34e62a4fefd0f6b freescriptable();
  }

  if(level.var_34e61a4fefd0d38) {
    level.var_34e61a4fefd0d38 freescriptable();
  }

  if(isDefined(level.var_7f13ceaacec1dc2e["hard_1"]) && arraycontains(level.var_7f13ceaacec1dc2e, level.var_7f13ceaacec1dc2e["hard_1"])) {
    level.var_7f13ceaacec1dc2e["hard_1"].portal freescriptable();
    level.var_7f13ceaacec1dc2e["hard_1"].portal.interact freescriptable();
  }
}

function function_ae1871cef2cc9607() {
  var_d0f7f0994e4c80b7 = utility::getStructArray("jp_s_l", "targetname");
  var_d0f7f0994e4c80b7 = arrayrandomize(var_d0f7f0994e4c80b7);
  level.var_34e63a4fefd119e = spawnscriptable("sat_zm_s_lr", var_d0f7f0994e4c80b7[0].origin, var_d0f7f0994e4c80b7[0].angles);
  level.var_34e63a4fefd119e.number = 0;
  level.var_34e63a4fefd119e.flag = "symbol_1_hit";
  level.var_34e63a4fefd119e.Japanese = 1;
  level.var_34e62a4fefd0f6b = spawnscriptable("sat_zm_o_lr", var_d0f7f0994e4c80b7[1].origin, var_d0f7f0994e4c80b7[1].angles);
  level.var_34e62a4fefd0f6b.number = 1;
  level.var_34e62a4fefd0f6b.flag = "symbol_2_hit";
  level.var_34e62a4fefd0f6b.Japanese = 1;
  level.var_34e61a4fefd0d38 = spawnscriptable("sat_zm_a_lr", var_d0f7f0994e4c80b7[2].origin, var_d0f7f0994e4c80b7[2].angles);
  level.var_34e61a4fefd0d38.number = 2;
  level.var_34e61a4fefd0d38.flag = "symbol_3_hit";
  level.var_34e61a4fefd0d38.Japanese = 1;
  level.var_6ed8df0a4425dafa = 0;
  level scriptable::scriptable_adddamagedcallback(&function_aa786438811173e1);
}

function function_aa786438811173e1(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(!instance.Japanese) {
    return;
  }

  if(isPlayer(eattacker)) {
    if(smeansofdeath == "MOD_MELEE" && !level utility::flag(instance.flag)) {
      if(instance.number == level.var_6ed8df0a4425dafa && objweapon.basename == "sat_me_elnath_mp" && eattacker.var_9606da20c1b52a78) {
        level utility::flag_set(instance.flag);
        level.var_6ed8df0a4425dafa++;
        iprintlnbold("CORRECT SYMBOL");
        instance setscriptablepartstate("vfx", "red");

        if(level.var_6ed8df0a4425dafa >= 3) {
          iprintlnbold("SYMBOLS COMPLETE");
          level.var_1f33183f27882b21 = 1;
          function_474c47f826827553();
        }

        return;
      }

      level.var_6ed8df0a4425dafa = 0;
      iprintlnbold("SYMBOL FAILURE. RESTART");
      level.var_34e63a4fefd119e setscriptablepartstate("vfx", "blue");
      level.var_34e62a4fefd0f6b setscriptablepartstate("vfx", "blue");
      level.var_34e61a4fefd0d38 setscriptablepartstate("vfx", "blue");
      level utility::flag_clear("symbol_1_hit");
      level utility::flag_clear("symbol_2_hit");
      level utility::flag_clear("symbol_3_hit");
    }
  }
}

function function_474c47f826827553() {
  level thread function_f0455727c434a739();
  level utility::flag_set("dragon_egg_portal_spawned");
  Relic = % "hash_141e115159c7b3f1";
  index = level.var_c4ffb30e278ebec8[Relic].portalindex;
  namespace_a6c33b614364964::portal_spawn("hard" + "_" + index, level.var_6f3871e3c5318901[index], Relic);
  level utility::flag_set("rp_already_spawned");
}

function function_67818faad572a625() {
  if(!level.var_23f0535ecbba9ff3) {
    level thread function_f0455727c434a739();
    Relic = % "hash_2a3c31ac35b565e6";
    index = level.var_c4ffb30e278ebec8[Relic].portalindex;
    namespace_a6c33b614364964::portal_spawn("hard" + "_" + index, level.var_6f3871e3c5318901[index], Relic);
    level.var_23f0535ecbba9ff3 = 0;
    level utility::flag_set("rp_already_spawned");
    level utility::flag_set("mannequin_turret_portal_spawned");
  }
}

function private function_73c9bcc0bccf708c() {
  devgui::function_9082edeb5db93280("<dev string:x33>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x42>", "<dev string:x5c>", &function_e85acc75ed4d523);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6d>", "<dev string:x8e>", &function_44144244f5a0d4c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x99>", "<dev string:xb9>", &function_af73ec9fb909af90);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xc3>", "<dev string:xdc>", &function_f83824f6d874a02a);
  devgui::function_77df7fe7dd273e10();
}

function private function_d744a2c3aa49c60c(pos) {
  level endon(#"game_ended");

  while(true) {
    line(level.players[0].origin, pos.origin, (1, 1, 1), 1, 0, level.frameduration);
    waitframe();
  }
}

function function_e85acc75ed4d523() {
  level utility::flag_set("<dev string:xe6>");
  level.var_ad9426c4d09c94a1 = zm_quest::function_91f9590e98d57ff6((2249.37, -20080.9, 413.868), &function_659d99ee23316727, &function_efee8c30b39f2dc0, "<dev string:xfe>");
}

function function_44144244f5a0d4c() {
  level utility::flag_set("<dev string:x104>");
}

function function_f83824f6d874a02a() {
  level utility::flag_set("<dev string:x12b>");
}

function function_af73ec9fb909af90() {
  function_474c47f826827553();
}

# /