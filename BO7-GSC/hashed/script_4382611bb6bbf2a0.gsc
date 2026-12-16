/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4382611bb6bbf2a0.gsc
**********************************************/

#using scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis_quest_mq.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\zm\systems\zm_music.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_3424894d82205bda;

function function_3e15fc362e2e4e1() {
  if(!isDefined(level.var_b49919ece4547e3e)) {
    level.var_b49919ece4547e3e = spawnStruct();
  }

  if(!isDefined(level.var_b49919ece4547e3e.var_fa795a9c34416db2)) {
    level.var_b49919ece4547e3e.var_fa795a9c34416db2 = utility::getStruct("foursquare_center", "targetname");
  }

  if(!isDefined(level.var_b49919ece4547e3e.var_d7471cf7f600bf44)) {
    level.var_b49919ece4547e3e.var_d7471cf7f600bf44 = utility::getStruct("foursquare_start_pos", "targetname");
  }

  playFX(level._effect["goggles_pickup"], level.var_b49919ece4547e3e.var_d7471cf7f600bf44.origin);
  level.var_b49919ece4547e3e.interaction = zm_quest::function_91f9590e98d57ff6(level.var_b49919ece4547e3e.var_d7471cf7f600bf44.origin, &function_f12184762d8bf035, &function_e11886845caecec1);
  level.var_b49919ece4547e3e.var_6fdd2f80be44e1bf = utility::spawn_model(level.var_b49919ece4547e3e.var_d7471cf7f600bf44.script_noteworthy, level.var_b49919ece4547e3e.var_d7471cf7f600bf44.origin, level.var_b49919ece4547e3e.var_d7471cf7f600bf44.angles, undefined, 1);
  level.var_b49919ece4547e3e.var_d04878becc8d2dbc = utility::spawn_model("t10_zm_gameplay_collision_05", level.var_b49919ece4547e3e.var_d7471cf7f600bf44.origin, level.var_b49919ece4547e3e.var_d7471cf7f600bf44.angles);
  level.var_b49919ece4547e3e.var_d04878becc8d2dbc linkTo(level.var_b49919ece4547e3e.var_6fdd2f80be44e1bf);
  level.var_b49919ece4547e3e.var_6fdd2f80be44e1bf utility::function_7c10ea82c1e305b8("fx", "glow");
  level.var_b49919ece4547e3e thread function_59dc61eb047a6759();
  function_6e4a744ee4fe79ab();

  level thread function_eac9041d551d54a4();
}

function function_6e4a744ee4fe79ab() {
  v_forward = anglesToForward(level.var_b49919ece4547e3e.var_fa795a9c34416db2.angles);
  var_1797ef2d4e032c54 = anglestoleft(level.var_b49919ece4547e3e.var_fa795a9c34416db2.angles);
  v_right = anglestoright(level.var_b49919ece4547e3e.var_fa795a9c34416db2.angles);
  var_23db0ba90da1297c = 64;

  if(!isDefined(level.var_b49919ece4547e3e.var_76917f4a688deb31)) {
    level.var_b49919ece4547e3e.var_76917f4a688deb31 = [level.var_b49919ece4547e3e.var_fa795a9c34416db2.origin + v_forward * var_23db0ba90da1297c + v_right * var_23db0ba90da1297c, level.var_b49919ece4547e3e.var_fa795a9c34416db2.origin + v_forward * var_23db0ba90da1297c + var_1797ef2d4e032c54 * var_23db0ba90da1297c, level.var_b49919ece4547e3e.var_fa795a9c34416db2.origin - v_forward * var_23db0ba90da1297c + v_right * var_23db0ba90da1297c, level.var_b49919ece4547e3e.var_fa795a9c34416db2.origin - v_forward * var_23db0ba90da1297c + var_1797ef2d4e032c54 * var_23db0ba90da1297c];
  }
}

function function_59dc61eb047a6759() {
  level endon(#"game_ended");
  self endon(#"death");
  self.var_6fdd2f80be44e1bf endon(#"hash_c971de69f46f5be9");
  var_402653d154a75a2 = vectortoangles(utility::randomvector(1));

  while(true) {
    if(isDefined(self.var_6fdd2f80be44e1bf)) {
      self.var_6fdd2f80be44e1bf rotateby(var_402653d154a75a2, 5, 0, 0);
      wait 5;
    }

    waitframe();
  }
}

function function_e11886845caecec1(instance, player) {
  if(!zm_quest::function_b0a5181ebe7bb905() || !zm_quest::function_f98968f17772726c() || player.var_e39ecdb6e8092826) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  return {
    #interactable: 1, #icon: "ui_icon_zm_ping_work_bench", #buttoncallout: &"zm_sat_mantis/maintis_minigame_btn", #description: &"zm_sat_mantis/maintis_minigame_des", #title: &"zm_sat_mantis/maintis_minigame_tile", #type: "HINT_BUTTON"};
}

function function_f12184762d8bf035(player) {
  if(!zm_quest::function_f98968f17772726c(0, ["progressing_soul_charging"])) {
    return;
  }

  if(player.var_e39ecdb6e8092826) {
    return;
  }

  level.var_b49919ece4547e3e.activator = player;
  level utility::flag_set("progressing_mini_games");
  namespace_2d09656773c0c203::function_4ef47d3c5c627fb6();
  level thread start_foursquare_game(player);

  if(!level.var_b49919ece4547e3e.var_4f05c713178aed7f) {
    level.var_b49919ece4547e3e.var_4f05c713178aed7f = 1;
    player thread zm_vo::function_8c1a12974bd11f01(#"start_foursquare", #"bc_flavor_player_positive");
  }
}

function start_foursquare_game(player) {
  level.var_b49919ece4547e3e.var_904810119ee6215d = level.players.size == 1 ? 25 : 30;
  level thread namespace_3a4065374e79757b::function_c2dc5fbb02fcae3a("square_game_music", ["zone_backyard1_b_p", "zone_backyard1_a_p", "zone_deck1_p"], #"hash_45407f5a18fefe7");

  if(utility::issharedfuncdefined(#"hash_35a8a38414b22d5", #"disable")) {
    utility::callsharedfunc(#"hash_35a8a38414b22d5", #"disable");
  }

  level thread zm_round_spawning::function_b1aacaee86092345(1, "foursquare_game");
  level.var_b49919ece4547e3e.interaction zm_quest::function_9170db4686f796e2();
  level.var_b49919ece4547e3e.var_ca2d0ce0b3113291 = spawnscriptable("sat_zm_sat_scriptable_mantis_mq_child_game_sound", level.var_b49919ece4547e3e.var_fa795a9c34416db2.origin);
  player val::set("foursquare_active", "ignoreme", 1);
  level thread function_547faddf231fa768();
  level.var_b49919ece4547e3e.var_6fdd2f80be44e1bf.var_22f89d7c2f08907f = function_b6b1d9fc5ae11d50();
  level.var_b49919ece4547e3e.var_6fdd2f80be44e1bf thread function_ebbb44d244ca0531();
  level.var_b49919ece4547e3e.var_6fdd2f80be44e1bf thread function_a429b8726e6a7cc7();
  level.var_b49919ece4547e3e.var_6fdd2f80be44e1bf thread function_b9e10567563b78b2();
  level.var_b49919ece4547e3e.var_d04878becc8d2dbc setCanDamage(1);
  level.var_b49919ece4547e3e.var_d04878becc8d2dbc thread function_b46bf153100093c4();
  function_efa287c2419bf4ec(1);
  playsoundatpos(level.var_b49919ece4547e3e.var_fa795a9c34416db2.origin, #"evt_mq_game_start_stinger");
  level.var_b49919ece4547e3e.var_ca2d0ce0b3113291 utility::function_7c10ea82c1e305b8("laughter_sound", "playing");
}

function function_b9e10567563b78b2() {
  level endon(#"game_ended");
  level endon(#"hash_4654305702363467");
  var_76975b4b2eb18826 = utility::function_4b74c15943231980(level.var_b49919ece4547e3e.var_904810119ee6215d);
  start_time = gettime();

  while(true) {
    time_remaining = var_76975b4b2eb18826 - gettime() - start_time;
    time_remaining = clamp(time_remaining, 0, var_76975b4b2eb18826);
    zm_quest::function_612a9ad0db22c29c(time_remaining, 1, #"mantis_mq", #"foursquare_game_timer");

    if(gettime() - start_time >= var_76975b4b2eb18826) {
      level thread function_2ab474e77abf003f();

      iprintlnbold("<dev string:x24>");

      level notify(#"hash_4654305702363467", 1);
      break;
    }

    waitframe();
  }
}

function function_a429b8726e6a7cc7() {
  level endon(#"game_ended");
  level endon(#"hash_4654305702363467");
  self.var_1e190bee9e1197c7 = 0;
  self.var_d63f7d965163ea32 = 0;

  while(true) {
    level waittill(#"hash_be05466f55c5efeb");

    if(self.var_d63f7d965163ea32 && self.var_22f89d7c2f08907f != function_b6b1d9fc5ae11d50()) {
      self.var_1e190bee9e1197c7 = 0;
    }

    self.var_1e190bee9e1197c7++;

    if(self.var_d63f7d965163ea32 && self.var_22f89d7c2f08907f == function_b6b1d9fc5ae11d50() && self.var_1e190bee9e1197c7 >= 2 || function_b6b1d9fc5ae11d50() == -1) {
      level thread function_2ab474e77abf003f(1);
      level notify(#"hash_4654305702363467", 0);
      break;
    }

    self.var_22f89d7c2f08907f = function_b6b1d9fc5ae11d50();
    self.var_d63f7d965163ea32 = 1;
  }
}

function function_2ab474e77abf003f(var_412eb8cfd17e35fd) {
  level endon(#"game_ended");

  if(!isDefined(var_412eb8cfd17e35fd)) {
    var_412eb8cfd17e35fd = 0;
  }

  level notify(#"hash_588a3f80d0b0952d");
  level thread namespace_3a4065374e79757b::function_e9fd14ede793ef0d("square_game_music");
  function_efa287c2419bf4ec(0);
  wait 1;

  foreach(player in level.players) {
    if(isDefined(player)) {
      player utility::delaythread(1, &val::reset, "foursquare_active", "ignoreme");
      player.var_ea71d12bfbbdbcb9 = undefined;
    }
  }

  if(utility::issharedfuncdefined(#"hash_35a8a38414b22d5", #"enable")) {
    utility::callsharedfunc(#"hash_35a8a38414b22d5", #"enable");
  }

  playFX(level._effect["goggles_pickup"], level.var_b49919ece4547e3e.var_6fdd2f80be44e1bf.origin);
  waitframe();
  level.var_b49919ece4547e3e.var_d04878becc8d2dbc unlink();
  level.var_b49919ece4547e3e.var_d04878becc8d2dbc delete();
  level.var_b49919ece4547e3e.var_6fdd2f80be44e1bf delete();
  level.var_b49919ece4547e3e.var_ca2d0ce0b3113291 freescriptable();
  level thread zm_round_spawning::function_b1aacaee86092345(0, "foursquare_game");

  if(!isDefined(level.var_b49919ece4547e3e.var_6f783d42b80c3b4b) && var_412eb8cfd17e35fd) {
    level.var_b49919ece4547e3e.var_6f783d42b80c3b4b = 1;
    level utility::delaythread(1, &zm_quest::function_d5ef98341fd6a057, [#"hash_5de4b308e2c8eb8b", #"hash_5de4b408e2c8ed3e", #"hash_5de4b508e2c8eef1", #"hash_5de4b608e2c8f0a4", #"hash_5de4b708e2c8f257", #"hash_5de4b808e2c8f40a"]);
  }
}

function function_b46bf153100093c4() {
  level endon(#"game_ended");
  level endon(#"hash_4654305702363467");

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, smeansofdeath, modelname, tagname, partname, idflags, objweapon);

    if(!isPlayer(attacker)) {
      continue;
    }

    if(smeansofdeath == "MOD_MELEE") {
      var_7a27d3519272aee7 = function_b4434383fc37e104(direction_vec);

      if(var_7a27d3519272aee7 != -1) {
        var_1bf67cda7b44c408 = level.var_b49919ece4547e3e.var_76917f4a688deb31[var_7a27d3519272aee7];
        var_e52416d170b4070f = level.var_b49919ece4547e3e.var_6fdd2f80be44e1bf.origin;
        var_f3711fe07c8612a1 = getdvarfloat(@ "hash_3633efa718ef2ff4", -200);
        n_travel_time = getdvarfloat(@ "hash_a7f79c988d389478", 0.7);
        var_7c42e623b80b09d7 = (var_1bf67cda7b44c408[0] - var_e52416d170b4070f[0]) / n_travel_time;
        var_7c42e523b80b07a4 = (var_1bf67cda7b44c408[1] - var_e52416d170b4070f[1]) / n_travel_time;
        var_a563a0aa67810cb7 = level.var_b49919ece4547e3e.var_fa795a9c34416db2.origin[2];
        var_7c42e823b80b0e3d = (var_a563a0aa67810cb7 - var_e52416d170b4070f[2]) / n_travel_time - 0.5 * var_f3711fe07c8612a1 * n_travel_time;
        level.var_b49919ece4547e3e.var_6fdd2f80be44e1bf.velocity = (var_7c42e623b80b09d7, var_7c42e523b80b07a4, var_7c42e823b80b0e3d);
        level.var_b49919ece4547e3e.var_6fdd2f80be44e1bf.gravity = var_f3711fe07c8612a1;
        level.var_b49919ece4547e3e.var_6fdd2f80be44e1bf.var_573ecb9102d81348 = var_1bf67cda7b44c408;
      } else {
        var_f3711fe07c8612a1 = getdvarfloat(@ "hash_3633efa718ef2ff4", -200);
        n_travel_time = getdvarfloat(@ "hash_a7f79c988d389478", 0.7);
        var_a563a0aa67810cb7 = level.var_b49919ece4547e3e.var_fa795a9c34416db2.origin[2];
        var_7c42e823b80b0e3d = (var_a563a0aa67810cb7 - level.var_b49919ece4547e3e.var_6fdd2f80be44e1bf.origin[2]) / n_travel_time - 0.5 * var_f3711fe07c8612a1 * n_travel_time;
        level.var_b49919ece4547e3e.var_6fdd2f80be44e1bf.velocity = (0, 0, var_7c42e823b80b0e3d);
        level.var_b49919ece4547e3e.var_6fdd2f80be44e1bf.gravity = var_f3711fe07c8612a1;
        level.var_b49919ece4547e3e.var_6fdd2f80be44e1bf.var_573ecb9102d81348 = undefined;
      }

      playsoundatpos(level.var_b49919ece4547e3e.var_6fdd2f80be44e1bf.origin, #"hash_db9ba8d57af66c17");
    }

    waitframe();
  }
}

function function_ebbb44d244ca0531() {
  self notify(#"hash_c971de69f46f5be9");
  level endon(#"game_ended");
  self endon(#"death");
  self.velocity = (0, 0, 100);
  self.time_scale = 1.7;
  self.gravity = getdvarfloat(@ "hash_3633efa718ef2ff4", -200);

  while(true) {
    var_3b153a39b1443d9d = self.velocity[2] * 0.02 + 0.5 * self.gravity * squared(0.02);
    var_82658b1e6c50e408 = self.velocity[2] + self.gravity * 0.02;
    var_b1f700964c2fb850 = (self.velocity[0] * 0.02, self.velocity[1] * 0.02, 0);
    self.velocity = (self.velocity[0], self.velocity[1], var_82658b1e6c50e408);

    if(utility::ent_flag("has_bounced") && var_82658b1e6c50e408 < 0) {
      utility::ent_flag_clear("has_bounced");
    }

    if(self.origin[2] + var_3b153a39b1443d9d + -5 <= level.var_b49919ece4547e3e.var_fa795a9c34416db2.origin[2] && !utility::ent_flag("has_bounced")) {
      utility::ent_flag_set("has_bounced");

      if(isDefined(self.var_573ecb9102d81348)) {
        self.origin = (self.var_573ecb9102d81348[0], self.var_573ecb9102d81348[1], level.var_b49919ece4547e3e.var_fa795a9c34416db2.origin[2]);
        self.var_573ecb9102d81348 = undefined;
      } else {
        self.origin = self.origin + (0, 0, var_3b153a39b1443d9d) + var_b1f700964c2fb850;
      }

      var_1602c28f7f6b0c40 = getdvarfloat(@ "hash_ac54f6fc210d5a8c", 64);
      var_5c52832f4649267d = sqrt(2 * abs(self.gravity) * var_1602c28f7f6b0c40);
      self.velocity = (0, 0, max(abs(var_82658b1e6c50e408), var_5c52832f4649267d));
      self.gravity = getdvarfloat(@ "hash_3633efa718ef2ff4", -200);
      playsoundatpos(self.origin, #"hash_741a7967f2ec957f");
      level notify(#"hash_be05466f55c5efeb");

      iprintlnbold("<dev string:x3e>");
    } else {
      self.origin = self.origin + (0, 0, var_3b153a39b1443d9d) + var_b1f700964c2fb850;
    }

    wait 0.02;
  }
}

function function_cd0ac729c8f775e1(point, var_8733a09fe114dda8, var_34164a790a13849a, yaw) {
  var_ce7447cbebe28d4c = anglestoaxis((0, yaw, 0));
  v = point - var_8733a09fe114dda8;
  return abs(vectordot(v, var_ce7447cbebe28d4c["forward"])) <= var_34164a790a13849a && abs(vectordot(v, var_ce7447cbebe28d4c["right"])) <= var_34164a790a13849a;
}

function function_b6b1d9fc5ae11d50() {
  foreach(index, var_8733a09fe114dda8 in level.var_b49919ece4547e3e.var_76917f4a688deb31) {
    if(function_cd0ac729c8f775e1(level.var_b49919ece4547e3e.var_6fdd2f80be44e1bf.origin, var_8733a09fe114dda8, 64, level.var_b49919ece4547e3e.var_fa795a9c34416db2.angles[1])) {
      iprintlnbold("<dev string:x51>" + index);

      return index;
    }
  }

  return -1;
}

function function_b4434383fc37e104(v_direction) {
  var_b5fbf89727aa16a9 = function_b6b1d9fc5ae11d50();
  var_fed9794ca6c28b48 = vectorNormalize((v_direction[0], v_direction[1], 0));
  var_c27283d8439403f0 = -1;
  var_b4ba570f1c79629b = -2;

  foreach(index, var_8733a09fe114dda8 in level.var_b49919ece4547e3e.var_76917f4a688deb31) {
    if(index == var_b5fbf89727aa16a9) {
      continue;
    }

    var_30b36a696189b374 = vectorNormalize(var_8733a09fe114dda8 - level.var_b49919ece4547e3e.var_6fdd2f80be44e1bf.origin);
    var_69defb287fc50d2e = vectorNormalize((var_30b36a696189b374[0], var_30b36a696189b374[1], 0));
    var_4df7db8d01e4372c = vectordot(var_fed9794ca6c28b48, var_69defb287fc50d2e);

    if(var_4df7db8d01e4372c > var_b4ba570f1c79629b) {
      var_b4ba570f1c79629b = var_4df7db8d01e4372c;
      var_c27283d8439403f0 = index;
    }
  }

  return var_c27283d8439403f0;
}

function function_547faddf231fa768() {
  level endon(#"game_ended");
  level endon(#"hash_4654305702363467");
  var_7ae605d773736268 = squared(190);
  var_dac75f4116c98678 = level.var_b49919ece4547e3e.var_fa795a9c34416db2.origin;

  while(true) {
    foreach(player in level.players) {
      var_92b21ca8efb6aef2 = distancesquared(player.origin, var_dac75f4116c98678);
      var_dcdae1fc6c6b0784 = var_92b21ca8efb6aef2 <= var_7ae605d773736268;

      if(var_dcdae1fc6c6b0784 && !player.var_ea71d12bfbbdbcb9) {
        player val::set("foursquare_active", "ignoreme", 1);
        player.var_ea71d12bfbbdbcb9 = 1;
        continue;
      }

      if(!var_dcdae1fc6c6b0784 && player.var_ea71d12bfbbdbcb9) {
        player val::reset("foursquare_active", "ignoreme");
        player.var_ea71d12bfbbdbcb9 = undefined;
      }
    }

    wait 0.5;
  }
}

function function_efa287c2419bf4ec(var_ae740a76f0c8ef99) {
  quest_ref = zm_quest::function_b0a5181ebe7bb905() ? #"hash_89e7be40d85af903" : #"mantis_mq";

  if(var_ae740a76f0c8ef99) {
    zm_quest::function_fba942a1cfd85f5d(1, 1, quest_ref, #"foursquare_game_timer");
    zm_quest::function_cd1f2fee4749fb0a(1, quest_ref, #"foursquare_game_timer");
    zm_quest::function_612a9ad0db22c29c(utility::function_4b74c15943231980(level.var_b49919ece4547e3e.var_904810119ee6215d), 1, quest_ref, #"foursquare_game_timer");
    zm_quest::function_194bde735238c397(1, 1, quest_ref, #"foursquare_game_timer");
    return;
  }

  zm_quest::function_fba942a1cfd85f5d(0, 1, quest_ref, #"foursquare_game_timer");
}

function function_eac9041d551d54a4() {
  foreach(var_8733a09fe114dda8 in level.var_b49919ece4547e3e.var_76917f4a688deb31) {
    level thread function_6996ff7fb25c9b41(var_8733a09fe114dda8, 64);
  }
}

function function_6996ff7fb25c9b41(var_8733a09fe114dda8, var_23db0ba90da1297c) {
  v_forward = anglesToForward(level.var_b49919ece4547e3e.var_fa795a9c34416db2.angles);
  var_1797ef2d4e032c54 = anglestoleft(level.var_b49919ece4547e3e.var_fa795a9c34416db2.angles);
  v_right = anglestoright(level.var_b49919ece4547e3e.var_fa795a9c34416db2.angles);
  vector1 = var_8733a09fe114dda8 + v_forward * var_23db0ba90da1297c + v_right * var_23db0ba90da1297c;
  vector2 = var_8733a09fe114dda8 + v_forward * var_23db0ba90da1297c + var_1797ef2d4e032c54 * var_23db0ba90da1297c;
  vector3 = var_8733a09fe114dda8 - v_forward * var_23db0ba90da1297c + var_1797ef2d4e032c54 * var_23db0ba90da1297c;
  var_581ea6790791c7c7 = var_8733a09fe114dda8 - v_forward * var_23db0ba90da1297c + v_right * var_23db0ba90da1297c;
  level thread utility::draw_line_for_time(vector1, vector2, 1, 0, 0, 100000, "<dev string:x5e>");
  level thread utility::draw_line_for_time(vector2, vector3, 1, 0, 0, 100000, "<dev string:x5e>");
  level thread utility::draw_line_for_time(var_581ea6790791c7c7, vector3, 1, 0, 0, 100000, "<dev string:x5e>");
  level thread utility::draw_line_for_time(vector1, var_581ea6790791c7c7, 1, 0, 0, 100000, "<dev string:x5e>");
}

# /