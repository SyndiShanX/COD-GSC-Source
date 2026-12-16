/**************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_leap.gsc
**************************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_leap_attack.gsc;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_collision.gsc;
#using script_6b56d7e66ae770bc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_ceebfa1b9f69f3a9;

function function_c7ce84b91493e6bf(var_4b4d72d84afd1ebd) {}

function function_7190f4797876d15c() {
  namespace_f0563419ebc8af00::function_a546b564e51125f();

  function_df871daf0d5639b5();
}

function function_aae67ffa93038822() {
  namespace_f0563419ebc8af00::function_6d2fd2ce4f250de7();
  self.var_d92b1370dc5d2085 = self._blackboard.var_ed8e43492e9992f3;
  self.var_ec8b0ebe8388b53 = self._blackboard.var_93c0b68a5d2543c5;
  self.var_ba4a1749aa85d7fe = 150;
  thread function_43e6998de6905788();
}

function function_74280fa8629c081a(phobos, dist) {
  var_2738c4b734584497 = phobos.origin + anglesToForward(phobos.angles) * dist;
  var_2738c4b734584497 = phobos function_351cbae8705f818b(var_2738c4b734584497);

  if(isDefined(var_2738c4b734584497) && !phobos function_115ace7999b27fd4(var_2738c4b734584497)) {
    phobos._blackboard.var_497e751941b50bed = var_2738c4b734584497;
    phobos namespace_4971355493d96d89::function_f7d845fe8c934a7a();
    return true;
  }

  return false;
}

function function_e899b588829ddcb2(taskid, params) {
  var_2f3067ff1bed58fe = getdvarfloat(@ "hash_a52092a27ce3e3fd", -1);

  if(var_2f3067ff1bed58fe >= 0) {
    return var_2f3067ff1bed58fe;
  }

  var_160dbfcceeaa514c = gettime() - (self.var_37134bbd49df863e ?? 0);
  var_41a56ae8b462ba1a = clamp(math::remap(var_160dbfcceeaa514c, 0, utility::function_4b74c15943231980(90), 0, 1), 0, 1);
  return var_41a56ae8b462ba1a;
}

function function_bca74febcceae810(taskid, params) {
  if(!isDefined(self.enemy)) {
    return 0;
  }

  dist = distance(self.enemy.origin, self.origin);
  var_d0cc61378b5e595c = 700;
  var_2c424a891826db33 = 400;
  var_387f6eac55078e1c = min(abs(var_d0cc61378b5e595c - dist), var_2c424a891826db33);
  var_689b8d27ece8ea69 = math::remap(var_387f6eac55078e1c, var_2c424a891826db33, 0, 0.25, 1);
  return var_689b8d27ece8ea69;
}

function function_88b3747e9a4b159d(taskid, params) {
  score = 0.5;

  if(!isPlayer(self.enemy)) {
    return score;
  }

  player = self.enemy;
  playerorigin = player getEye();
  playerangles = player getgunangles();

  if(utility::within_fov(playerorigin, playerangles, self getcentroid(), 0.77)) {
    score += 0.25;
  }

  var_c422220816ee0427 = isDefined(self.last_dmg_struct.timehit) && gettime() - self.last_dmg_struct.timehit < 1000 && self.last_dmg_struct.eattacker == player;

  if(var_c422220816ee0427) {
    score += 0.25;
  }

  return score;
}

function function_ea3d8732794416ce(taskid, params) {
  if(!isDefined(self.enemy)) {
    return 0;
  }

  var_df7ec5a5be083365 = 2500;

  if(self.var_72db27666d830ea3 && gettime() - self.var_72db27666d830ea3 < var_df7ec5a5be083365) {
    return anim.failure;
  }

  return anim.success;
}

function private function_43e6998de6905788() {
  self endon(#"death");

  while(true) {
    self waittill(#"leap_start");
    function_ef4c7795d934dd65();
    thread utility::thread_on_notify("hit_ground", &function_f262a45bbc032382, self, self, "leap_attack_end");
    thread utility::thread_on_notify("leap_attack_end", &function_afe3a055d7b9417c, self, self, "leap_start");
  }
}

function private function_ef4c7795d934dd65() {
  self.turnrate = 1;
  self orientmode("face point", self._blackboard.var_497e751941b50bed);
  utility::ent_flag_set("in_phobos_leap");

  if(!self._blackboard.leapnoclip && function_2123139bf008be9b()) {
    self._blackboard.leapnoclip = 1;
    thread function_5a0b48393d948e3d();
  }

  dist2d = distance2d(self.origin, self._blackboard.var_497e751941b50bed);
  var_be2b18c05d90c0bb = clamp(math::remap(dist2d, 500, 1000, 0.5, 1), 0.5, 1);
  namespace_f0563419ebc8af00::function_d97369f8e1058591(self.var_d92b1370dc5d2085 * var_be2b18c05d90c0bb);
  namespace_f0563419ebc8af00::function_f9611cd97d32dae7(self.var_ec8b0ebe8388b53 * var_be2b18c05d90c0bb);
}

function private function_2123139bf008be9b() {
  var_6593c68a57c9b166 = 0.3;
  var_cf92485977bcf207 = 0.95;
  var_9dafaad9cf7295c6 = 32;
  var_19a82d47f70abd4c = utility::drop_to_ground(self.origin + anglesToForward(self.angles) * var_9dafaad9cf7295c6, undefined, undefined, undefined, undefined, self, 1);

  if(!var_19a82d47f70abd4c) {
    return false;
  }

  ground_normal = var_19a82d47f70abd4c[1];

  if(!ground_normal) {
    return false;
  }

  var_a851d2a9f1f4fa22 = (0, 0, 1);
  forward2d = vectornormalize2(anglesToForward(self.angles));
  var_303b406b11171e87 = vectordot(ground_normal, var_a851d2a9f1f4fa22);
  return var_303b406b11171e87 >= var_6593c68a57c9b166 && var_303b406b11171e87 <= var_cf92485977bcf207 && vectordot(ground_normal, forward2d) < 0;
}

function private function_5a0b48393d948e3d() {
  self endon(#"death");
  self waittill(#"leap_attack_end");
  self._blackboard.leapnoclip = 0;
}

function private function_f262a45bbc032382() {
  max_radius = getdvarfloat(@ "hash_786293be1de8b667", 600);
  enemies = self function_f017e352a29a57a1(self.origin, max_radius);
  var_a2a180f1053ba8a4 = getdvarfloat(@ "hash_a6c49744c406ad3b", 200);
  var_acd03f9b638ba930 = self.origin + anglesToForward(self.angles) * var_a2a180f1053ba8a4;
  var_4b93e221138968ed = getdvarfloat(@ "hash_488e4c562a82c50a", 150);

  if(function_cb0de31974502a3c()) {
    utility::draw_circle(self.origin, max_radius, (0.5, 0.2, 0.4));
    utility::draw_circle(var_acd03f9b638ba930, var_a2a180f1053ba8a4, (0.8, 0.1, 0.3));
    line(var_acd03f9b638ba930, var_acd03f9b638ba930 + anglestoright(self.angles) * var_4b93e221138968ed, (0.8, 0.1, 0.3));
  }

  earthquake(0.3, 3, self.origin, max_radius + 100);
  var_2312e8dd9fdd20a3 = undefined;
  target_loc = function_6dadfb58f5945af5(self);
  var_8a3193be71a4a564 = getclosestpointonnavmesh(target_loc);

  if(isDefined(var_8a3193be71a4a564) && distance2d(var_8a3193be71a4a564, target_loc) < 15) {
    var_495ef6381650043a = var_a2a180f1053ba8a4;

    foreach(enemy in enemies) {
      dist = distance2d(enemy.origin, var_acd03f9b638ba930);

      if(dist <= var_a2a180f1053ba8a4) {
        var_ee6433c31961982d = enemy.origin - self.origin;
        var_fe5a05f222f99d6d = vectordot(anglestoright(self.angles), var_ee6433c31961982d);

        if(abs(var_fe5a05f222f99d6d) > var_4b93e221138968ed) {
          continue;
        }

        if(enemy islinked()) {
          continue;
        }

        var_1b427daee5caa57c = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_a326b1134d0f212c;

        if(self._blackboard.var_606bf8ea1f70975d > 0) {
          var_1b427daee5caa57c = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_e274589c93f2ef11 ?? var_1b427daee5caa57c;
        }

        var_1b427daee5caa57c = getdvarfloat(@ "hash_414bf03f977f2d22", var_1b427daee5caa57c);

        if(isPlayer(enemy) && enemy.health > var_1b427daee5caa57c) {
          continue;
        }

        if(enemy == self.enemy) {
          var_2312e8dd9fdd20a3 = enemy;
          break;
        }

        if(dist < var_495ef6381650043a) {
          var_2312e8dd9fdd20a3 = enemy;
          var_495ef6381650043a = dist;
        }
      }
    }

    if(var_2312e8dd9fdd20a3 && isPlayer(var_2312e8dd9fdd20a3)) {
      thread function_a8c1526be4c4e0bd(self, var_2312e8dd9fdd20a3);
    }
  }

  var_cbe1c00896234d39 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", zombie_utils::function_4bf8f8029470b1a());

  foreach(enemy in enemies) {
    if(enemy == var_2312e8dd9fdd20a3) {
      continue;
    }

    if(namespace_b0c007e629005afd::function_3b8d51841b7173d3(enemy)) {
      continue;
    }

    if(isPlayer(enemy)) {
      enemy dodamage(self._blackboard.leapattackdamage, self.origin, self, self, "MOD_MELEE");
      var_f33f8b9259fbb7e9 = enemy.origin - self.origin + (0, 0, 100);
      var_f33f8b9259fbb7e9 = vectorNormalize((var_f33f8b9259fbb7e9[0], var_f33f8b9259fbb7e9[1], max(100, var_f33f8b9259fbb7e9[2])));
      enemy knockback(var_f33f8b9259fbb7e9, 500, 1);
      enemy playRumbleOnEntity("heavy_1s");
      continue;
    }

    enemy dodamage(var_cbe1c00896234d39, self.origin, self, self, "MOD_MELEE", undefined, undefined, undefined, 1073741824);
    enemy zombie_knockdown::function_6fc167d4a3590991(self.origin, 200, 45);
  }

  allies = getaiarrayinradius(self.origin, 256, self.team);

  foreach(ally in allies) {
    if(ally != self) {
      ally zombie_knockdown::function_6fc167d4a3590991(self.origin, 200, 45);
    }
  }
}

function private function_afe3a055d7b9417c() {
  self.var_37134bbd49df863e = gettime();
  self clearpath();
  self setbtgoalstationary(0);
  utility::ent_flag_clear("in_phobos_leap");
}

function private function_a8c1526be4c4e0bd(phobos, player) {
  player endon(#"death");
  var_46af5b1f2d47005f = int(min(phobos._blackboard.leapattackdamage, player.health * 0.5));
  player dodamage(var_46af5b1f2d47005f, phobos.origin, phobos, phobos, "MOD_MELEE");
  player playRumbleOnEntity("heavy_2s");
  assert(!isDefined(phobos.var_90b234392888ec7b));
  phobos utility::ent_flag_set("post_leap_attack");
  phobos.var_90b234392888ec7b = utility::spawn_tag_origin(player.origin, phobos.angles + (-50, 180, 0));
  phobos thread utility::delete_on_death(phobos.var_90b234392888ec7b);
  var_b64eb72a33849c8a = phobos.var_90b234392888ec7b;
  player playerlinktodelta(var_b64eb72a33849c8a, "tag_origin", 10, 10, 10, 10, 10, 1);
  var_b64eb72a33849c8a utility::thread_on_notify_no_endon_death("death", &function_c7ef26e1bf741697, player, player);
  player hidelegs();
  player setstance("prone", 1, 1);
  phobos function_786bb6aa1b76c7ee("post_leap_attack_requested", 1);
  msg = phobos utility::waittill_any_timeout(1, "post_leap_attack_init", "death");
  phobos function_786bb6aa1b76c7ee("post_leap_attack_requested", 0);

  if(msg == "post_leap_attack_init") {
    phobos thread utility::thread_on_notify("post_leap_attack_terminate", &function_67126d8a4370560d, phobos, phobos, "post_leap_attack_init", phobos);
    target_location = function_6dadfb58f5945af5(phobos);
    var_b64eb72a33849c8a moveTo(target_location, getdvarfloat(@ "hash_156dc0e806992915", 0.2), 0.1);
    phobos waittill(#"initial_bite");
    phobos utility::function_7c10ea82c1e305b8("bite", "hit");
    var_ed2531fd8012b2af = (30, 0, 30);
    var_3f361f859aabeb74 = (0, 180, -90);

    if(phobos && var_b64eb72a33849c8a) {
      var_b64eb72a33849c8a linkTo(phobos, "j_tongue6", var_ed2531fd8012b2af, var_3f361f859aabeb74);
    }

    player setstance("crouch", 1, 1);
    player earthquakeforplayer(0.5, 0.5, player.origin, 500);
    var_b202d837cf867e71 = int(min(phobos.var_6c41e8e873b7594e, player.health * 0.5));
    player dodamage(var_b202d837cf867e71, phobos.origin, phobos, phobos, "MOD_MELEE");
    player val::set("phobos_post_leap_attack", "weapon", 1);
    player val::set("phobos_post_leap_attack", "freezecontrols", 1);

    if(phobos) {
      phobos waittill(#"initial_bite_release");
    }

    player setstance("stand", 1, 1);

    if(var_b64eb72a33849c8a && phobos) {
      var_b64eb72a33849c8a unlink();
      target_origin = phobos gettagorigin("j_jaw") + (0, 0, 100) - anglesToForward(phobos.angles) * getdvarfloat(@ "hash_913c19443be0c7a1", 0);
      var_b64eb72a33849c8a moveTo(target_origin + (0, 0, 320), getdvarfloat(@ "hash_91f789b6f8e27365", 0.6), 0, 0.6);
      target_angles = (89, 180 + phobos.angles[1], 0);
      var_b64eb72a33849c8a rotateTo(target_angles, 0.3, 0, 0.2);
    }

    wait getdvarfloat(@ "hash_91f789b6f8e27365", 0.6);

    if(isDefined(var_b64eb72a33849c8a)) {
      var_b64eb72a33849c8a moveTo(var_b64eb72a33849c8a.origin - (0, 0, 350), getdvarfloat(@ "hash_54e327481d3a8e92", 0.6), 0.6, 0);
    }

    if(phobos) {
      phobos waittill(#"final_bite");
    }

    player.falldamageprotection = 1;
    player thread utility::delaythread(5, &function_ddd975eae1034efd);
    damage = phobos.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_9b95ac43ea7ec811 ?? 1;

    if(self._blackboard.var_606bf8ea1f70975d > 0) {
      damage = phobos.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_6e8add37cec213a4 ?? damage;
    }

    player dodamage(damage, phobos.origin, phobos, phobos, "MOD_MELEE");

    if(phobos) {
      phobos utility::function_7c10ea82c1e305b8("bite", "hit");
    }

    player earthquakeforplayer(0.5, 0.5, player.origin, 500);
    function_67126d8a4370560d(phobos);
    random_dir = anglesToForward(phobos.angles + (getdvarfloat(@ "hash_b83bdbfcb14bf6dc", 10), 0, 0));
    player knockback(random_dir, getdvarfloat(@ "hash_f6427bd70a37e3e1", 300), 1);
    return;
  }

  function_67126d8a4370560d(phobos);
}

function private function_c7ef26e1bf741697(player) {
  player unlink();
}

function private function_6dadfb58f5945af5(phobos) {
  return phobos.origin + anglesToForward(phobos.angles) * getdvarfloat(@ "hash_3169dd5ba235fd84", 300);
}

function private function_ddd975eae1034efd() {
  self.falldamageprotection = 0;
}

function private function_67126d8a4370560d(phobos) {
  if(isDefined(phobos.var_90b234392888ec7b)) {
    linked_ents = phobos.var_90b234392888ec7b getlinkedchildren();

    foreach(ent in linked_ents) {
      if(isPlayer(ent)) {
        ent showlegs();
        ent setplayerangles(phobos.var_90b234392888ec7b.angles);
        ent val::reset_all("phobos_post_leap_attack");
        thread namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc(ent, 0, 0.05);
      }
    }

    phobos.var_90b234392888ec7b delete();
  }

  phobos utility::ent_flag_clear("post_leap_attack");
}

function function_df871daf0d5639b5() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3c>", "<dev string:x47>", &function_4011f3ada53b8e0c, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x59>", "<dev string:x70>", &function_832eddb384d74758);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8e>", "<dev string:x99>", &function_44541b12b5539155, 1);
  devgui::function_77df7fe7dd273e10();

  if(function_cb0de31974502a3c()) {
    level thread function_98055717ea94b90d();
  }
}

function private function_4011f3ada53b8e0c() {
  phobos = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xab>");

  if(isDefined(phobos)) {
    function_74280fa8629c081a(phobos, 1000);
  }
}

function private function_832eddb384d74758() {
  phobos = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xab>");

  if(isDefined(phobos)) {
    thread function_a8c1526be4c4e0bd(phobos, level.players[0]);
    wait 0.2;
    phobos namespace_4971355493d96d89::function_a842a936c41c5dde();
  }
}

function private function_44541b12b5539155(params) {
  devgui::function_3f8a26ec96988e80("<dev string:xb9>", @ "hash_f5984272459bb190");

  if(function_cb0de31974502a3c()) {
    level thread function_98055717ea94b90d();
    return;
  }

  level notify(#"hash_758b307cf320a5c0");
}

function private function_cb0de31974502a3c() {
  return getdvarint(@ "hash_f5984272459bb190", 0) > 0;
}

function private function_98055717ea94b90d() {
  level endon(#"hash_758b307cf320a5c0");

  while(true) {
    phobos = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xab>");

    if(!isDefined(phobos)) {
      waitframe();
      continue;
    }

    if(isDefined(phobos.var_90b234392888ec7b)) {
      sphere(phobos.var_90b234392888ec7b.origin, 15, (1, 0, 0), 1, 20);
      line(phobos.var_90b234392888ec7b.origin, phobos.var_90b234392888ec7b.origin + anglesToForward(phobos.var_90b234392888ec7b.angles) * 30, (1, 0, 0));
    }

    waitframe();
  }
}

# /