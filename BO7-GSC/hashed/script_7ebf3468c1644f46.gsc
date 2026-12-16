/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7ebf3468c1644f46.gsc
**********************************************/

#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using script_208a12cbcccbfa63;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_traverse.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\spawners\agent_spawner.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\common\values;

#namespace zm_cleanup_manager;

function function_5e83117395926ed2() {
  var_67ca46f9eb6e9fcf = spawnStruct();
  var_67ca46f9eb6e9fcf.var_e8f8a2469663d564 = 0;
  var_67ca46f9eb6e9fcf.var_e722b24f3444e929 = [];
  var_67ca46f9eb6e9fcf.var_2afe3d6a4d95065b = [];
  var_67ca46f9eb6e9fcf.var_8393b3e21b9cbb52 = 0;
  setdvarifuninitialized(@ "hash_423301eb18a0e02e", 1);
  level.var_f4f8c9a351eaab32 = var_67ca46f9eb6e9fcf;
  utility::registersharedfunc(#"zombie", #"hash_6c2d9080e508d382", &function_dd62e2042418b7e5);
  utility::registersharedfunc(#"zombie", #"cleanup_zombie", &function_44f5bec4abb163f1);
  utility::registersharedfunc(#"zombie", #"hash_f6e4eb2937988fb2", &function_dac6d08a9ec88bcb);
  level callback::add(#"player_death", &on_player_death);

  if(getdvarint(@ "hash_35518b827e99c63", 1)) {
    level callback::add("on_zombie_ai_spawned", &on_zombie_ai_spawned);
  }

  level thread function_e17ed5f8b8fee8f2();
  level thread function_7153c57841ad8dc9();

  function_dd75c560058bcc51();
}

function function_cf7f1a68bb547081() {
  level notify(#"pump_distance_check");
}

function function_a60b51ff4c3a1891(var_d7852f8cdf4f5cf4) {
  level.var_fe35b38a17203625 = var_d7852f8cdf4f5cf4;

  if(!function_314cdb09d9c52ae8()) {
    level notify(#"hash_95cc0436ec23c79c");
  }
}

function private function_314cdb09d9c52ae8() {
  if(isDefined(level.var_fe35b38a17203625)) {
    n_current_time = gettime() / 1000;
    n_delta_time = level.var_fe35b38a17203625 - n_current_time;
    return (n_delta_time <= 0);
  }

  return 1;
}

function private function_e17ed5f8b8fee8f2() {
  level endon(#"game_ended");
  level endon(#"hash_78e7cf9bbdfc1c44");
  var_55adf79c3bd3fddb = 0;
  level waittill(#"begin_round_logic");

  while(!isDefined(level.var_1edbf9ca98fdee9e)) {
    waitframe();
  }

  while(true) {
    waitframe();

    if(getdvarint(@ "hash_423301eb18a0e02e", 1) <= 0) {
      continue;
    }

    n_time = gettime();

    if(n_time < var_55adf79c3bd3fddb) {
      continue;
    }

    if(function_314cdb09d9c52ae8()) {
      level.var_fe35b38a17203625 = undefined;
    } else {
      continue;
    }

    var_887f1a7c5cd94e12 = level.round_number <= 5 ? 30000 : 20000;

    if(n_time - level.var_1edbf9ca98fdee9e < var_887f1a7c5cd94e12) {
      continue;
    }

    var_6bb6a7451bd52679 = undefined;

    if(function_2aa25a812d802967() < 5) {
      var_6bb6a7451bd52679 = 4000000;
    }

    var_55adf79c3bd3fddb += 3000;
    level function_dafd965d05efbb37(var_6bb6a7451bd52679);
  }
}

function private function_dafd965d05efbb37(var_6bb6a7451bd52679) {
  level endon(#"hash_95cc0436ec23c79c");
  var_35a76b9286aef10b = getaiarray(zm_utility::function_bd2c15d9f0354e97());

  foreach(var_7654d704b9415bab in var_35a76b9286aef10b) {
    if(level.var_f4f8c9a351eaab32.var_8393b3e21b9cbb52 >= 1) {
      level.var_f4f8c9a351eaab32.var_8393b3e21b9cbb52 = 0;
      waitframe();
    }

    var_7654d704b9415bab function_1d1cd1889bf45607(var_6bb6a7451bd52679);
  }
}

function function_1d1cd1889bf45607(var_6bb6a7451bd52679) {
  if(!isalive(self)) {
    return;
  }

  if(self.b_ignore_cleanup) {
    return;
  }

  if(isDefined(self.var_1583da1073198094)) {
    if(self[[self.var_1583da1073198094]]()) {
      return;
    }
  }

  if(!isDefined(self.spawn_time)) {
    self.spawn_time = gettime();
  }

  var_fd7922680fcdef06 = gettime() - self.spawn_time;

  if(var_fd7922680fcdef06 < 5000) {
    return;
  }

  if(self.var_72bb49b0e6cde955) {
    return;
  }

  current_zone = zone_manager::get_current_zone();
  var_5bc9e2e25f935ec4 = isDefined(current_zone);

  if(var_fd7922680fcdef06 < 10000 && !var_5bc9e2e25f935ec4) {
    if(isDefined(self.goalpos) && isDefined(zone_manager::function_90e5c3e2272b0130(self.goalpos))) {
      return;
    }
  }

  var_b87fa2c12c315767 = istrue(current_zone.is_active);

  if(level.var_e89fe60e34cb36f1 || self.var_e89fe60e34cb36f1) {
    if(isDefined(current_zone) && isarray(current_zone.occupants) && current_zone.occupants.size == 0) {
      var_b87fa2c12c315767 = 0;
    }
  }

  level.var_f4f8c9a351eaab32.var_8393b3e21b9cbb52++;

  if(!var_b87fa2c12c315767) {
    var_7bfec0995432cca8 = function_f887be386388dab2(self.origin);
    var_e5c42b15190b3bf1 = var_7bfec0995432cca8.var_7096d4653dd6ba64;
    var_4629425b6bba982f = var_7bfec0995432cca8.closest_player;

    if(isDefined(var_6bb6a7451bd52679)) {
      var_4e2ad070abd61af9 = var_6bb6a7451bd52679;
    } else {
      var_f772a3847457aef9 = level.var_52cc30b67469d423 ?? 562500;
      var_427b074606665be = level.var_fbacfb9da4525df8 ?? level.var_52cc30b67469d423 ?? 469225;

      if(isDefined(var_4629425b6bba982f) && !function_e741eda97f03a204(var_4629425b6bba982f, self.origin)) {
        if(self.movemode == "walk") {
          var_4e2ad070abd61af9 = var_f772a3847457aef9;
        } else {
          var_4e2ad070abd61af9 = var_427b074606665be;
        }
      } else {
        var_4e2ad070abd61af9 = var_f772a3847457aef9;
      }
    }

    var_f52befa52852c0f2 = 0;
    var_f047e1382cf793f5 = 0;

    if(var_e5c42b15190b3bf1 >= var_4e2ad070abd61af9) {
      var_f52befa52852c0f2 = 1;

      function_7363cfcb476e3822("<dev string:x24>" + sqrt(var_4e2ad070abd61af9) + "<dev string:x3c>");
    }

    if(function_3ef0fbd0c1f45128()) {
      var_f047e1382cf793f5 = 1;
      var_f52befa52852c0f2 = 1;

      function_7363cfcb476e3822("<dev string:x3f>", (0, 0, 30));
    }

    if(var_f047e1382cf793f5 && var_e5c42b15190b3bf1 > 4000000 && function_3ef0fbd0c1f45128(15000)) {
      var_f52befa52852c0f2 = 1;

      function_7363cfcb476e3822("<dev string:x54>", (0, 0, 60));
    } else if(var_f52befa52852c0f2) {
      if(!isDefined(level.var_cf5bb9ecacc3a208)) {
        level.var_cf5bb9ecacc3a208 = gettime();
      }

      var_f22804e113f757c1 = 0;

      foreach(player in level.players) {
        if(!isalive(player) || player.sessionstate == "spectator") {
          continue;
        }

        var_c6c25fcc14bb9bac = self cansee(player);
        var_9b63e1bea0e85e11 = zm_utility::get_round_number() >= 31 ? 562500 : 2250000;

        if(var_e5c42b15190b3bf1 < var_9b63e1bea0e85e11) {
          if(var_c6c25fcc14bb9bac) {
            var_f52befa52852c0f2 = 0;
            self.var_b75e8c30dadb3f95 = gettime();

            function_7363cfcb476e3822("<dev string:x7a>" + sqrt(var_9b63e1bea0e85e11) + "<dev string:x9c>", (0, 0, 60));

            break;
          }
        } else if(!utility::time_has_passed(level.var_cf5bb9ecacc3a208, 5)) {
          if(var_c6c25fcc14bb9bac) {
            var_f52befa52852c0f2 = 0;

            function_7363cfcb476e3822("<dev string:x9e>" + level.var_cf5bb9ecacc3a208 + 5000 - gettime(), (0, 0, 60));

            break;
          }
        } else {
          var_f22804e113f757c1 = 1;
        }

        if(function_219709696282ca91(player)) {
          var_f52befa52852c0f2 = 0;

          function_7363cfcb476e3822("<dev string:xe0>", (0, 0, 60));

          break;
        }
      }

      if(var_f52befa52852c0f2 && var_f22804e113f757c1 && var_c6c25fcc14bb9bac) {
        level.var_cf5bb9ecacc3a208 = gettime();
        self.var_d45a05bad6bfa5b7 = gettime();
      }
    }

    if(var_f52befa52852c0f2) {
      thread function_a5026e7471e5b971(var_f047e1382cf793f5);
    }

    return;
  }

  function_7363cfcb476e3822("<dev string:xf2>");
}

function private function_f887be386388dab2(var_7fbb9d4a8ddea507) {
  var_e5c42b15190b3bf1 = 10000000;
  players = level.players;
  var_4629425b6bba982f = players[0];

  foreach(player in players) {
    if(!isalive(player) || player.sessionstate == "spectator") {
      continue;
    }

    var_92b21ca8efb6aef2 = distancesquared(var_7fbb9d4a8ddea507, player.origin);

    if(var_92b21ca8efb6aef2 < var_e5c42b15190b3bf1) {
      var_e5c42b15190b3bf1 = var_92b21ca8efb6aef2;
      var_4629425b6bba982f = player;
    }
  }

  return {
    #closest_player: var_4629425b6bba982f, #var_7096d4653dd6ba64: var_e5c42b15190b3bf1
  };
}

function private function_3ef0fbd0c1f45128(time = 2000) {
  assert(isai(self));

  if(isDefined(self.enemy) && self function_c607805e62ad17af() > time) {
    return true;
  }

  return false;
}

function private function_a5026e7471e5b971(var_46159e2772b2df4) {
  if(self.var_cf4d8fe1a0734901) {
    return;
  }

  if(val::get("damageshield_allow_delete")) {
    utility::callsharedfunc(#"ai", #"hash_c649178f35fe47cf");
  }

  if(self.magic_bullet_shield) {
    return;
  }

  thread function_44f5bec4abb163f1(1, var_46159e2772b2df4);
}

function function_f4275f0bbf17cbf6(var_284dd4a2d8657560, var_877a01d7731c65b8) {
  if(!isDefined(level.var_841aaed567a2483f)) {
    level.var_841aaed567a2483f = [];
  }

  level.var_841aaed567a2483f[var_284dd4a2d8657560] = var_877a01d7731c65b8;
}

function private function_7dc444aad2727935(var_5cb4f8bc8ebba77, var_46159e2772b2df4, var_e424dd3b9deb058a, var_bfd5bb2f0f6118f8) {
  if(isDefined(self.subclass) && isDefined(level.var_841aaed567a2483f[self.subclass])) {
    var_2a45ff33b3ccb4d2 = self[[level.var_841aaed567a2483f[self.subclass]]](var_5cb4f8bc8ebba77, var_46159e2772b2df4);
    return istrue(var_2a45ff33b3ccb4d2);
  }

  should_teleport = var_e424dd3b9deb058a || self.var_d45a05bad6bfa5b7 === gettime();

  if(var_e424dd3b9deb058a || should_teleport || self.aicategory == "special" || self.aicategory == "elite" || self.aicategory == "hvt") {
    var_e6781e2411c81b10 = function_e7f55a272f7de788(var_46159e2772b2df4, var_bfd5bb2f0f6118f8);

    if(!var_e6781e2411c81b10) {
      thread function_23e4c5da443c3b0e(var_46159e2772b2df4, var_bfd5bb2f0f6118f8);
    }

    return true;
  }

  return false;
}

function private function_23e4c5da443c3b0e(var_46159e2772b2df4, var_bfd5bb2f0f6118f8) {
  level endon(#"game_ended");
  level endon(#"hash_78e7cf9bbdfc1c44");
  self endon(#"death");

  for(i = 0; i < 5; i++) {
    wait 10;

    if(!isDefined(self)) {
      return;
    }

    success = function_e7f55a272f7de788(var_46159e2772b2df4, var_bfd5bb2f0f6118f8);

    if(success) {
      return;
    }
  }
}

function function_4e4441bfd881a0ba(var_284dd4a2d8657560, func) {
  if(!isDefined(level.var_81070e98bc452527[var_284dd4a2d8657560])) {
    level.var_81070e98bc452527[var_284dd4a2d8657560] = [];
  }

  level.var_81070e98bc452527[var_284dd4a2d8657560][level.var_81070e98bc452527[var_284dd4a2d8657560].size] = func;
}

function private function_961e866b591720be(var_af242ddbfdb446e3) {
  profilestart();

  if(!isDefined(level.var_81070e98bc452527)) {
    profilestop();
    return;
  }

  if(isDefined(self.subclass) && isDefined(level.var_81070e98bc452527[self.subclass])) {
    foreach(func in level.var_81070e98bc452527[self.subclass]) {
      self[[func]](var_af242ddbfdb446e3);
    }
  }

  profilestop();
}

function function_e7f55a272f7de788(var_46159e2772b2df4 = 1, var_bfd5bb2f0f6118f8 = 0) {
  if(isalive(self)) {
    subclass = self.subclass;
    spawn_loc = zone_spawner::function_6776c0f9111aaf8f(subclass);

    if(isDefined(spawn_loc)) {
      if(var_46159e2772b2df4 || function_8b01d78b77c9f9b0(spawn_loc.origin)) {
        function_99d76f5843348bcb(spawn_loc, var_bfd5bb2f0f6118f8);
        callback::callback(#"long_teleport");
      }

      return true;
    }
  }

  return false;
}

function private function_8b01d78b77c9f9b0(spawn_loc) {
  var_6b9347df239962e7 = function_f887be386388dab2(self.origin);
  var_a30c6bc7ef87d3e8 = function_f887be386388dab2(spawn_loc);
  return var_a30c6bc7ef87d3e8.var_7096d4653dd6ba64 < var_6b9347df239962e7.var_7096d4653dd6ba64;
}

function private function_99d76f5843348bcb(location, var_bfd5bb2f0f6118f8) {
  self endon(#"death");
  self hide(1);

  while(zombie_traverse::is_traversing()) {
    waitframe();
  }

  if(debug_cleanup()) {
    debugstar(self.origin, (0, 0, 1), 100, "<dev string:x112>");
  }

  self dontinterpolate();
  self forceteleport(location.origin, location.angles ?? self.angles, 10000, var_bfd5bb2f0f6118f8);

  if(debug_cleanup()) {
    debugstar(location.origin, (1, 0, 1), 100, "<dev string:x122>");
  }

  self show();
  self.spawn_time = gettime();
  thread zone_spawner::function_ce10e453e7f7bb8e(location);
  thread zone_spawner::function_f9d3af30e993a949();
}

function function_7153c57841ad8dc9() {
  level.var_cdffdadce15c68fa = getEntArray("cleanup_trigger", #targetname);
  level.var_d12035ff667c061b = [];

  foreach(trigger in level.var_cdffdadce15c68fa) {
    trigger::makeenterexittrigger(trigger, &function_a6d4fef2eb935d5e, &function_cf62053d5e951408);
  }

  level thread function_9c59016595387ba6();
}

function private function_a6d4fef2eb935d5e(ent, trigger, payload) {
  if(isalive(ent) && isai(ent)) {
    ent thread function_21f1b6ec9f8c508c();
  }
}

function private function_cf62053d5e951408(ent, trigger, payload) {
  if(ent) {
    ent notify(#"hash_c0025a0ea66c36a1");
  }
}

function private function_21f1b6ec9f8c508c() {
  self notify(#"hash_164fdb5f23a6f8f5");
  self endon(#"hash_164fdb5f23a6f8f5");
  self endon(#"death");
  self endon(#"hash_c0025a0ea66c36a1");

  while(!zombie_traverse::is_traversing()) {
    waitframe();
  }

  level.var_d12035ff667c061b = arraycombineunique(level.var_d12035ff667c061b, [self]);
}

function function_9c59016595387ba6() {
  level endon(#"game_ended");

  while(true) {
    waitframe();

    foreach(zombie in level.var_d12035ff667c061b) {
      var_91c6785d2a80cc51 = 0;

      if(!isalive(zombie) || !isai(zombie)) {
        level.var_d12035ff667c061b = arrayremove(level.var_d12035ff667c061b, zombie);
        continue;
      }

      if(zombie.subclass == "dawg") {
        if(isPlayer(zombie.owner)) {
          var_91c6785d2a80cc51 = 1;
          zombie utility::callsharedfunc(#"dawg", #"hash_8d5b51e020ba1e22", zombie.owner);
        }
      }

      foreach(player in level.players) {
        if(zombie == player.var_82d6de6bb0b4a788) {
          var_91c6785d2a80cc51 = 1;
          zombie utility::callsharedfunc(#"bgb", #"hash_f01b63cd82f8981d", player);
          break;
        }
      }

      if(!var_91c6785d2a80cc51) {
        zombie finishtraverse();
        zombie function_44f5bec4abb163f1(1, 1, zombie zombie_utils::function_bf1464d09f4e4b40(), 1);
      }

      level.var_d12035ff667c061b = arrayremove(level.var_d12035ff667c061b, zombie);
      waitframe();
    }
  }
}

function function_dac6d08a9ec88bcb(pos) {
  pos += (0, 0, 10);

  foreach(trigger in level.var_cdffdadce15c68fa) {
    if(trigger istouchingpoint(pos)) {
      level.var_d12035ff667c061b = arraycombineunique(level.var_d12035ff667c061b, [self]);
      break;
    }
  }
}

function function_44f5bec4abb163f1(var_5cb4f8bc8ebba77, var_46159e2772b2df4, var_e424dd3b9deb058a, var_bfd5bb2f0f6118f8 = 0) {
  level endon(#"game_ended");
  self endon(#"death");

  if(self.var_72bb49b0e6cde955 || !isalive(self)) {
    return;
  }

  self.var_72bb49b0e6cde955 = 1;

  if(function_7dc444aad2727935(var_5cb4f8bc8ebba77, var_46159e2772b2df4, var_e424dd3b9deb058a, var_bfd5bb2f0f6118f8)) {
    if(isDefined(self)) {
      self.var_72bb49b0e6cde955 = undefined;
    }

    return;
  }

  if(!isalive(self)) {
    println("<dev string:x130>");
    return;
  }

  self.var_48960fedb514aedd = 1;
  self.var_bde88f28bc9ee20e = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self.no_powerups = 1;

  if(debug_cleanup()) {
    debugstar(self.origin, (1, 0, 0), 100);
    function_7363cfcb476e3822("<dev string:x17d>", (0, 0, -30));
  }

  if(isagent(self)) {
    utility::function_32b24db3127bff40("despawnVfX", "on");
    waitframe();

    if(isDefined(self)) {
      function_dd62e2042418b7e5();
      self.var_b6fba264632f0984 = "zm_cleanup";
      ai::function_dd7b3233e5b07718(var_5cb4f8bc8ebba77);
    }

    return;
  }

  function_dd62e2042418b7e5();
  self kill();
  waitframe();

  if(isDefined(self)) {
    self delete();
  }
}

function private function_219709696282ca91(player) {
  end_point = self.origin;

  if(isagent(self)) {
    if(self tagexists("j_spine4")) {
      end_point = self gettagorigin("j_spine4");
    } else if(self tagexists("j_spine2")) {
      end_point = self gettagorigin("j_spine2");
    }
  }

  if(!player isvehicleactive() && !player math::point_in_fov(end_point, 0.5, 1)) {
    return 0;
  }

  start_point = player getvieworigin();

  if(isDefined(player.vehicle)) {
    start_point = player.vehicle getcentroid();
  }

  can_see = sighttracepassed(start_point, end_point, 1, self, player);

  if(debug_cleanup()) {
    line(start_point, end_point, can_see ? (0, 1, 0) : (1, 0, 0), 1, 0, 100);
  }

  if(!getdvarint(@ "hash_865695d1de4d0acf", 0)) {
    if(!can_see) {
      var_ea3b46a7bf842c2 = self function_10a84122a845e3bb();
      var_3edab06e25cb43df = max(var_ea3b46a7bf842c2[0], var_ea3b46a7bf842c2[1]) * 2;
      var_a186df613f79c91d = vectorNormalize(end_point - start_point);
      var_79c6f40db3c9add7 = var_3edab06e25cb43df * vectorcross(var_a186df613f79c91d, (0, 0, 1));
      can_see = sighttracepassed(start_point, end_point + var_79c6f40db3c9add7, 1, self, player);

      if(debug_cleanup()) {
        line(start_point, end_point, can_see ? (0, 1, 0) : (1, 0, 0), 1, 0, 100);
      }

      if(!can_see) {
        can_see = sighttracepassed(start_point, end_point - var_79c6f40db3c9add7, 1, self, player);

        if(debug_cleanup()) {
          line(start_point, end_point, can_see ? (0, 1, 0) : (1, 0, 0), 1, 0, 100);
        }
      }
    }
  }

  return can_see;
}

function private function_e741eda97f03a204(player, origin) {
  var_dc871477a0dd59ed = player getplayerangles();
  var_2d6b579fc088a2ee = anglesToForward(var_dc871477a0dd59ed);
  v_dir = player getorigin() - origin;
  var_4df7db8d01e4372c = vectordot(var_2d6b579fc088a2ee, v_dir);

  if(var_4df7db8d01e4372c < 0) {
    return false;
  }

  return true;
}

function function_ff2f735d3abb2ce0(var_355aa9f02125ac58 = 0, var_36cd1fd92006d925) {
  var_35a76b9286aef10b = getaiarray(zm_utility::function_bd2c15d9f0354e97());

  foreach(var_7654d704b9415bab in var_35a76b9286aef10b) {
    if(!isalive(var_7654d704b9415bab)) {
      continue;
    } else if(var_355aa9f02125ac58 && var_7654d704b9415bab.var_825b17c932865df) {
      continue;
    } else if(!var_355aa9f02125ac58 && var_7654d704b9415bab.b_ignore_cleanup) {
      continue;
    }

    if(isarray(var_36cd1fd92006d925)) {
      var_3cd2eba2b7ff6812 = 0;

      foreach(var_8fd3eb7841f45192 in var_36cd1fd92006d925) {
        if(var_7654d704b9415bab.aicategory == var_8fd3eb7841f45192) {
          var_3cd2eba2b7ff6812 = 1;
        }
      }

      if(var_3cd2eba2b7ff6812) {
        continue;
      }
    } else if(var_7654d704b9415bab.aicategory === var_36cd1fd92006d925) {
      continue;
    }

    if(var_7654d704b9415bab.magic_bullet_shield || var_7654d704b9415bab.damageshield) {
      continue;
    }

    if(var_7654d704b9415bab val::get("damageshield_allow_delete")) {
      var_7654d704b9415bab utility::callsharedfunc(#"ai", #"hash_c649178f35fe47cf");
    }

    var_7654d704b9415bab function_dd62e2042418b7e5(1);
    var_7654d704b9415bab.var_48960fedb514aedd = 1;
    var_7654d704b9415bab.no_powerups = 1;
    var_7654d704b9415bab.var_a13bed1ac47e1b2c = 1;
    var_7654d704b9415bab kill();

    if(debug_cleanup()) {
      debugstar(var_7654d704b9415bab.origin, (1, 1, 0), 100, "<dev string:x188>");
    }

    waitframe();
  }
}

function function_dd62e2042418b7e5(var_8710c1e430662bf7) {
  var_1f959e6b44d20450 = function_2e86e8bdc66ba7ef();

  if(isDefined(var_1f959e6b44d20450)) {
    if(var_8710c1e430662bf7 ?? 0) {
      level.var_f4f8c9a351eaab32.var_2afe3d6a4d95065b[level.var_f4f8c9a351eaab32.var_2afe3d6a4d95065b.size] = var_1f959e6b44d20450;
    } else if(level.var_f4f8c9a351eaab32.var_e722b24f3444e929.size < level.var_a009ab14ee0d3223.var_5c8829ccd69f3862) {
      level.var_f4f8c9a351eaab32.var_e722b24f3444e929[level.var_f4f8c9a351eaab32.var_e722b24f3444e929.size] = var_1f959e6b44d20450;
    }

    function_961e866b591720be(var_8710c1e430662bf7);
  }
}

function function_8918c1cebb25919e(var_d0c6b7fe2f128d03, var_8710c1e430662bf7) {
  if(isDefined(var_d0c6b7fe2f128d03)) {
    if(var_8710c1e430662bf7 ?? 0) {
      level.var_f4f8c9a351eaab32.var_2afe3d6a4d95065b[level.var_f4f8c9a351eaab32.var_2afe3d6a4d95065b.size] = var_d0c6b7fe2f128d03;
      return;
    }

    if(level.var_f4f8c9a351eaab32.var_e722b24f3444e929.size < level.var_a009ab14ee0d3223.var_5c8829ccd69f3862) {
      level.var_f4f8c9a351eaab32.var_e722b24f3444e929[level.var_f4f8c9a351eaab32.var_e722b24f3444e929.size] = var_d0c6b7fe2f128d03;
      return;
    }

    assert(level.var_f4f8c9a351eaab32.var_e722b24f3444e929.size > level.var_a009ab14ee0d3223.var_5c8829ccd69f3862, "<dev string:x1a1>");
  }
}

function function_2e86e8bdc66ba7ef() {
  var_1f959e6b44d20450 = undefined;

  if(isDefined(self.agent_type) && !self.var_772c1d46c61305f8) {
    var_1f959e6b44d20450 = spawnStruct();
    ai_type = self.agent_type;

    if(isstartstr(ai_type, "actor_")) {
      ai_type = getsubstr(ai_type, 6);
    }

    var_1f959e6b44d20450.aitype = ai_type;

    if(isDefined(self.var_8f7b67390c7a40b2)) {
      var_1f959e6b44d20450.var_8f7b67390c7a40b2 = self.var_8f7b67390c7a40b2;
    }

    if(level.var_f4f8c9a351eaab32.var_e8f8a2469663d564 || self.var_e8f8a2469663d564 || self.aicategory == "elite" || self.aicategory == "hvt") {
      var_1f959e6b44d20450.var_ef5685f9d6a63957 = self.health;
      var_1f959e6b44d20450.var_b929d7240547f433 = self.maxhealth;
    }

    assert(!isDefined(var_1f959e6b44d20450.var_b929d7240547f433) && !isDefined(var_1f959e6b44d20450.var_ef5685f9d6a63957) || var_1f959e6b44d20450.var_b929d7240547f433 > 0 && var_1f959e6b44d20450.var_ef5685f9d6a63957 > 0 && var_1f959e6b44d20450.var_b929d7240547f433 >= var_1f959e6b44d20450.var_ef5685f9d6a63957);

    if(isDefined(self.var_abc8197d352873af)) {
      var_1f959e6b44d20450.var_abc8197d352873af = self.var_abc8197d352873af;
    }
  }

  return var_1f959e6b44d20450;
}

function function_227af94975b8071f() {
  level.var_f4f8c9a351eaab32.var_e722b24f3444e929 = level.var_f4f8c9a351eaab32.var_2afe3d6a4d95065b;
  level.var_f4f8c9a351eaab32.var_2afe3d6a4d95065b = [];
}

function function_e675dc1c82f6b58e() {
  level.var_f4f8c9a351eaab32.var_2afe3d6a4d95065b = level.var_f4f8c9a351eaab32.var_e722b24f3444e929;
  level.var_f4f8c9a351eaab32.var_e722b24f3444e929 = [];
}

function function_d1dc6feeb14c0420() {
  zombie = undefined;

  if(function_cf46007d9d461bd9() > 0) {
    var_1f959e6b44d20450 = level.var_f4f8c9a351eaab32.var_e722b24f3444e929[0];

    if(isDefined(var_1f959e6b44d20450.var_8f7b67390c7a40b2)) {
      if(function_f8c4b8fd426e083b(var_1f959e6b44d20450)) {
        var_1f959e6b44d20450.aitype = var_1f959e6b44d20450.var_8f7b67390c7a40b2;
        var_1f959e6b44d20450.var_8f7b67390c7a40b2 = undefined;
      }
    }

    zombie = agent_spawner::spawn_agent(var_1f959e6b44d20450.aitype);

    if(isDefined(zombie)) {
      zombie function_5a0d7d59f7c4fafd(var_1f959e6b44d20450);
      level.var_f4f8c9a351eaab32.var_e722b24f3444e929[0] = undefined;
      function_cdc669dbc8ea2101(level.var_f4f8c9a351eaab32.var_e722b24f3444e929);

      if(debug_cleanup()) {
        debugstar(zombie.origin, (0, 1, 1), 100, "<dev string:x1dc>");
      }
    } else {
      level callback::callback("cleaned_up_zombie_spawn_fail");

      if(level.var_93e06b805cf2692c == gettime()) {
        level.var_f4f8c9a351eaab32.var_e722b24f3444e929[0] = undefined;
        function_cdc669dbc8ea2101(level.var_f4f8c9a351eaab32.var_e722b24f3444e929);
      }
    }
  }

  return zombie;
}

function function_5a0d7d59f7c4fafd(var_1f959e6b44d20450) {
  self.var_104b92bfbd83cbbb = "zm_cleanup";

  if(!isDefined(self.var_a235eebb3854d1d6) || self.var_a235eebb3854d1d6 == var_1f959e6b44d20450.aitype) {
    assert(!isDefined(var_1f959e6b44d20450.var_b929d7240547f433) || var_1f959e6b44d20450.var_b929d7240547f433 > 0);
    assert(!isDefined(var_1f959e6b44d20450.var_ef5685f9d6a63957) || var_1f959e6b44d20450.var_ef5685f9d6a63957 > 0);

    if(var_1f959e6b44d20450.var_b929d7240547f433 > 0) {
      ai::function_38dbe69f03da5207(var_1f959e6b44d20450.var_b929d7240547f433);
    }

    if(var_1f959e6b44d20450.var_ef5685f9d6a63957 > 0 && self.maxhealth >= var_1f959e6b44d20450.var_ef5685f9d6a63957) {
      self.health = var_1f959e6b44d20450.var_ef5685f9d6a63957;
    }

    assert(self.maxhealth >= self.health);
  }

  if(isDefined(var_1f959e6b44d20450.var_8f7b67390c7a40b2)) {
    self.var_8f7b67390c7a40b2 = var_1f959e6b44d20450.var_8f7b67390c7a40b2;
  }

  if(isDefined(var_1f959e6b44d20450.var_abc8197d352873af)) {
    self.var_c85fec368aa94f80 = var_1f959e6b44d20450.var_abc8197d352873af + gettime();
  }

  if(var_1f959e6b44d20450.metabones.size > 0) {
    self.saved_metabones = var_1f959e6b44d20450.metabones;
  }
}

function private function_f8c4b8fd426e083b(var_1f959e6b44d20450) {
  if(!level.var_de533bedf48b22d9 || !(isDefined(level.var_6601d1b004c2c7e0) && isDefined(level.var_d5beb84142393428))) {
    return true;
  }

  level.var_d5beb84142393428 = function_46f9072493651dc9(level.var_d5beb84142393428);
  return level.var_6601d1b004c2c7e0 - level.var_d5beb84142393428.size <= 0;
}

function function_cf46007d9d461bd9() {
  return level.var_f4f8c9a351eaab32.var_e722b24f3444e929.size;
}

function function_2aa25a812d802967() {
  enemies = zm_round_spawning::function_45bd2c072cb4631a();

  if(!isarray(enemies)) {
    return 0;
  }

  return enemies.size;
}

function private on_player_death(params) {
  foreach(player in level.players) {
    if(isalive(player)) {
      return;
    }
  }

  level notify(#"hash_78e7cf9bbdfc1c44");
}

function private on_zombie_ai_spawned(params) {
  if(self.subclass_scriptbundle.navmeshlayer == "zombie_med") {
    thread function_5c309a266ac3476b();
  }
}

function private function_5c309a266ac3476b() {
  self notify(#"hash_b6c8fcd821aaf8b5");
  self endon(#"hash_b6c8fcd821aaf8b5");
  self endon(#"death");

  while(true) {
    var_e4ad213408315f12 = undefined;
    var_a6fcb4dba8aaec0e = undefined;
    wait 0.25;

    while(self.var_66f3cbed3259b86f || zombie_traverse::is_traversing()) {
      wait 0.25;
    }

    while(true) {
      var_e4ad213408315f12 = getclosestpointonnavmesh(self.origin, self, 0, 0, 0, 1);

      if(isDefined(var_e4ad213408315f12)) {
        break;
      }

      wait 1;
    }

    while(true) {
      var_c0508d719613ca2f = self function_c607805e62ad17af();

      if(var_c0508d719613ca2f < 0) {
        var_a6fcb4dba8aaec0e = undefined;
        start_node = self getnegotiationstartnode();

        if(isDefined(start_node) && var_e4ad213408315f12 != start_node.origin) {
          zone = zone_manager::function_90e5c3e2272b0130(start_node.origin);

          if(isDefined(zone) && zone.is_enabled) {
            var_e4ad213408315f12 = start_node.origin;
          }
        }
      } else if(isDefined(self.enemy) && isDefined(var_e4ad213408315f12) && var_c0508d719613ca2f > 2000) {
        if(!self isposreachable(var_e4ad213408315f12)) {
          curr_time = gettime();

          if(!isDefined(var_a6fcb4dba8aaec0e)) {
            var_a6fcb4dba8aaec0e = curr_time;
          }

          var_c705d5c8cb5ae495 = curr_time - var_a6fcb4dba8aaec0e;
          var_c6c25fcc14bb9bac = 0;
          var_219709696282ca91 = 0;

          foreach(player in level.players) {
            if(!isalive(player) || player.sessionstate == "spectator") {
              continue;
            }

            var_c6c25fcc14bb9bac |= self cansee(player);
            var_219709696282ca91 |= function_219709696282ca91(player);

            if(var_c6c25fcc14bb9bac && var_219709696282ca91) {
              break;
            }
          }

          if(var_c705d5c8cb5ae495 > 10000 || var_c705d5c8cb5ae495 > 5000 && !var_219709696282ca91 || var_c705d5c8cb5ae495 > 1000 && !var_c6c25fcc14bb9bac && !var_219709696282ca91) {
            function_44f5bec4abb163f1(1, 1);
            break;
          }
        }
      }

      wait 1;
    }
  }
}

function private function_dd75c560058bcc51() {
  devgui::function_9082edeb5db93280("<dev string:x1ec>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1fc>", "<dev string:x211>", &function_b11aacee446e51c1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x223>", "<dev string:x23a>", &function_fcf15da90a3ceb8d);
  devgui::function_77df7fe7dd273e10();
}

function private function_b11aacee446e51c1() {
  devgui::function_3f8a26ec96988e80("<dev string:x24d>", @ "hash_2f37342e1f787ea8");
}

function private function_7363cfcb476e3822(text, offset) {
  if(!isDefined(offset)) {
    offset = (0, 0, 0);
  }

  if(debug_cleanup()) {
    print3d(self.origin + (0, 0, 70) + offset, "<dev string:x25e>" + text, (1, 0, 0), 1, 1, 50);
  }
}

function private debug_cleanup() {
  return getdvarint(@ "hash_2f37342e1f787ea8", 0);
}

function private function_fcf15da90a3ceb8d() {
  devgui::function_3f8a26ec96988e80("<dev string:x26e>", @ "hash_423301eb18a0e02e");
}

# /