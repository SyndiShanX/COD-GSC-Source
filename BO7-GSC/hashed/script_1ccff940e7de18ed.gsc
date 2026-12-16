/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1ccff940e7de18ed.gsc
**********************************************/

#using script_5cda26b07ee216bf;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_e1405a28eaa11849;

function function_916c9689e28d0a30() {
  if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_ff65fe290c8aa942) {
    utility::add_fx("weyward_wipe_attack_beam", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_ff65fe290c8aa942);
  }

  function_1c6e2d548401b22d();
}

function function_6a6ed4ac34020496() {
  self.var_caa78a711562a0f1 = 0;
  self.var_d415f9cad43b30f5 = undefined;
  self.var_181a4b7ff1680941 = [];
  self.var_ce389e75c9c3128e = [];
  self.var_921a9f9435db7175 = 0;
  self.var_eea0d217e52e8d09 = undefined;
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  self.var_b1f9143556f58493 = settings.var_d90afa3c336c2ba4 ?? 4;
  self.var_3972c37151a337aa = [];
  self.var_3972c37151a337aa[2] = settings.var_44263356b2b6e001 ?? 2;
  self.var_3972c37151a337aa[3] = settings.var_d110e14e3e42be70 ?? 1;
  self.var_1e5c86d2e292151e = settings.var_5435683afdc2eee7 ?? 25;
  self.var_e854626af2784710 = [settings.var_276df2aee2881f39 ?? 16, settings.var_2771f8aee28c2242 ?? 14, settings.var_2775feaee290254b ?? 12, settings.var_277b04aee2965b54 ?? 10];
  self.var_1aa3f9c8e2d430ba = settings.var_3e36d53af1192f70 ?? 30;
  self.var_ec1b878fe5d259e8 = settings.var_f30b13f0fd71388e ?? 400;
  self.var_4730f713e84a565c = settings.var_d4620947d3b7ba25;
  self.var_6a6ff9b60ab2a114 = settings.var_8c02a6a68822dac6 ?? 1;
  self.var_e457aad232ec1e0d = settings.var_d89983b548328a7b ?? 1600;
  self.var_e72cea66a4c6432f = settings.var_cc741fa78a5742c ?? "orbCenter";
  self.var_b0d31d1be7931099 = [3, 3, 4, 4];
  self.var_a43f2789f42d2b9b = settings.var_1c7b9b44760bae46 ?? 0;
  thread function_f9416071cc294f1f();
  thread function_dd1c011b5cf9c1bc();
}

function private function_f9416071cc294f1f() {
  self endon(#"death");
  var_a04ec364ff63db78 = undefined;

  while(true) {
    if(!getdvarint(@ "hash_73fc652ee2ac8192", self.var_6a6ff9b60ab2a114)) {
      waitframe();
      continue;
    }

    if(!namespace_16f48c3a2853bf83::function_56db8ae62fa6ec66(3)) {
      waitframe();
      continue;
    }

    if(self.var_caa78a711562a0f1) {
      waitframe();
      continue;
    }

    var_484f78d31c9f57df = function_9477c5bfef578606();
    var_e898a1e269f1da2c = function_6a58e857f13bfdc8();

    if(var_484f78d31c9f57df.size >= var_e898a1e269f1da2c) {
      var_5defdd38ae27b7c7 = getdvarfloat(@ "hash_756491d87ad0b2a0", self.var_1e5c86d2e292151e);

      if(!isDefined(var_a04ec364ff63db78)) {
        var_a04ec364ff63db78 = gettime();

        if(function_5a00b1c3ea2328e()) {
          println("<dev string:x24>" + var_484f78d31c9f57df.size + "<dev string:x43>" + var_5defdd38ae27b7c7 + "<dev string:x59>");
        }
      }

      var_1bee3fcd310cb7af = gettime() - var_a04ec364ff63db78;

      if(var_1bee3fcd310cb7af >= var_5defdd38ae27b7c7 * 1000) {
        cooldown_s = getdvarfloat(@ "hash_27109244c5d81fe6", self.var_1aa3f9c8e2d430ba);

        if(isDefined(self.var_eea0d217e52e8d09) && !utility::time_has_passed(self.var_eea0d217e52e8d09, cooldown_s)) {
          if(function_5a00b1c3ea2328e()) {
            println("<dev string:x61>" + var_5defdd38ae27b7c7 + "<dev string:x71>" + cooldown_s + "<dev string:x89>");
          }

          wait 0.5;
          continue;
        }

        if(function_5a00b1c3ea2328e()) {
          println("<dev string:x61>" + var_5defdd38ae27b7c7 + "<dev string:x94>");
        }

        var_a04ec364ff63db78 = undefined;
        thread function_295123b60b9097a8(var_484f78d31c9f57df);
      }
    } else {
      if(isDefined(var_a04ec364ff63db78)) {
        if(function_5a00b1c3ea2328e()) {
          println("<dev string:xb6>" + var_e898a1e269f1da2c + "<dev string:xe2>");
        }
      }

      var_a04ec364ff63db78 = undefined;
    }

    wait 0.5;
  }
}

function private function_6a58e857f13bfdc8() {
  threshold = getdvarint(@ "hash_f20987a916375c79", self.var_b1f9143556f58493);

  if(level.players.size > 1) {
    threshold += function_d7e703523846c08d(namespace_16f48c3a2853bf83::function_151f9dddd355a61c());
  }

  return threshold;
}

function private function_d7e703523846c08d(var_483c905ac910b096) {
  var_ad0aaa2860c82610 = 0;

  switch (var_483c905ac910b096) {
    case 2:
      var_ad0aaa2860c82610 = self.var_3972c37151a337aa[2];
      return getdvarint(@ "hash_8cdda20c5678b13f", var_ad0aaa2860c82610);
    case 3:
      var_ad0aaa2860c82610 = self.var_3972c37151a337aa[3];
      return getdvarint(@ "hash_7cc64dc9f5a511b8", var_ad0aaa2860c82610);
  }

  return var_ad0aaa2860c82610;
}

function private function_9477c5bfef578606() {
  alive = [];

  if(!isDefined(self.summon_stingers)) {
    return alive;
  }

  foreach(stinger in self.summon_stingers) {
    if(!isalive(stinger)) {
      continue;
    }

    if(stinger utility::ent_flag("in_retract")) {
      continue;
    }

    alive[alive.size] = stinger;
  }

  return alive;
}

function private function_399c8387abb64058() {
  var_c65af429a9bc5618 = 0;

  foreach(player in level.players) {
    if(!isalive(player) || player.inlaststand) {
      continue;
    }

    var_c65af429a9bc5618++;
  }

  return maxint(1, var_c65af429a9bc5618);
}

function private function_295123b60b9097a8(var_22dd933924c36a2d) {
  self endon(#"death");

  if(self.var_caa78a711562a0f1) {
    return;
  }

  self.var_caa78a711562a0f1 = 1;
  self.var_921a9f9435db7175 = self.var_921a9f9435db7175 ?? 0;
  self.var_921a9f9435db7175++;
  var_bbd39d526fda6d51 = [];

  foreach(stinger in var_22dd933924c36a2d) {
    if(!isalive(stinger)) {
      continue;
    }

    if(stinger utility::ent_flag("in_retract")) {
      continue;
    }

    function_879eb2879b114621(stinger);
    var_bbd39d526fda6d51[var_bbd39d526fda6d51.size] = stinger;
  }

  self.var_ce389e75c9c3128e = var_bbd39d526fda6d51;
  function_af1e689b98691180();

  if(self.var_ce389e75c9c3128e.size < function_6a58e857f13bfdc8()) {
    function_80961e8be53938a8();
    self.var_caa78a711562a0f1 = 0;
    return;
  }

  center = function_ba636707f671696d();
  var_9432b86be4685c2a = function_a20b12cf5f602c5e(center);

  if(!isDefined(var_9432b86be4685c2a)) {
    function_80961e8be53938a8();
    self.var_caa78a711562a0f1 = 0;
    return;
  }

  self.var_d415f9cad43b30f5 = var_9432b86be4685c2a;
  thread utility::delete_on_death(var_9432b86be4685c2a);
  self.var_181a4b7ff1680941 = [];

  if(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_ff65fe290c8aa942)) {
    foreach(stinger in self.var_ce389e75c9c3128e) {
      function_ffaa9296b7ae3c84(stinger, center);
    }
  }

  if(function_5a00b1c3ea2328e()) {
    println("<dev string:xf0>" + self.var_ce389e75c9c3128e.size + "<dev string:x11a>" + center);
  }

  function_f0c5d6ad347ca287(var_9432b86be4685c2a);
}

function private function_af1e689b98691180() {
  if(!isDefined(self.summon_stingers)) {
    return;
  }

  foreach(stinger in self.summon_stingers) {
    if(!isalive(stinger) || !stinger utility::ent_flag("in_retract")) {
      continue;
    }

    thread function_f2d24f71b94f0082(stinger, self.var_921a9f9435db7175);
  }
}

function private function_879eb2879b114621(stinger) {
  stinger function_786bb6aa1b76c7ee("in_wipe_attack_charge", 1);
  stinger asm::function_7256f5ba459c840b("wipe_attack_in");
  stinger notify(#"hash_d5e4796ec1057329");
}

function private function_ffaa9296b7ae3c84(stinger, center) {
  if(!isalive(stinger) || !isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_ff65fe290c8aa942) || !isDefined(self.var_d415f9cad43b30f5)) {
    return;
  }

  if(stinger tagexists("j_tail_11")) {
    var_19a9ce5bf62069b6 = "j_tail_11";
  } else if(stinger tagexists("j_head")) {
    var_19a9ce5bf62069b6 = "j_head";
  } else {
    var_19a9ce5bf62069b6 = "tag_origin";
  }

  stinger utility::function_7c10ea82c1e305b8("wipe_attack", "on");

  if(!isDefined(stinger.var_aa6425ff515ddac8)) {
    stinger.var_aa6425ff515ddac8 = playfxontagsbetweenclients(utility::getfx("weyward_wipe_attack_beam"), stinger, var_19a9ce5bf62069b6, self.var_d415f9cad43b30f5, "tag_origin");
  }

  if(isDefined(stinger.var_aa6425ff515ddac8)) {
    self.var_181a4b7ff1680941 = arraycombineunique(self.var_181a4b7ff1680941, [stinger.var_aa6425ff515ddac8]);
    stinger thread utility::delete_on_death(stinger.var_aa6425ff515ddac8);
  }

  if(isDefined(center)) {
    stinger thread function_681068c3052504d7(center);
  }
}

function private function_f2d24f71b94f0082(stinger, var_17c0c238cfe286a0) {
  self endon(#"death");
  stinger endon(#"death");

  while(isalive(stinger) && stinger utility::ent_flag("in_retract")) {
    waitframe();
  }

  if(!isalive(stinger) || !self.var_caa78a711562a0f1 || self.var_921a9f9435db7175 != var_17c0c238cfe286a0) {
    return;
  }

  function_879eb2879b114621(stinger);
  self.var_ce389e75c9c3128e[self.var_ce389e75c9c3128e.size] = stinger;

  if(!stinger callback::exists(#"on_ai_killed", &function_6a74ab0dbed72cd1)) {
    stinger callback::add(#"on_ai_killed", &function_6a74ab0dbed72cd1);
  }

  function_ffaa9296b7ae3c84(stinger, self.var_d415f9cad43b30f5.origin);

  if(function_5a00b1c3ea2328e()) {
    println("<dev string:x12f>" + self.var_ce389e75c9c3128e.size);
  }
}

function private function_681068c3052504d7(center) {
  self.var_7f9449fb06dd18be = utility::spawn_tag_origin(self.origin, self.angles);
  thread utility::delete_on_death(self.var_7f9449fb06dd18be);
  self linktoblendtotag(self.var_7f9449fb06dd18be);
  yaw = vectortoyaw(center - self.var_7f9449fb06dd18be.origin);
  var_9ec144b68b3408e3 = (self.angles[0], yaw, 0);
  self.var_7f9449fb06dd18be rotateTo(var_9ec144b68b3408e3, 0.75);
  self.var_7f9449fb06dd18be waittill(#"rotatedone");
  wait 0.5;

  if(isDefined(self.var_7f9449fb06dd18be)) {
    self.var_7f9449fb06dd18be delete();
  }
}

function private function_6a74ab0dbed72cd1(params) {
  if(isPlayer(params.eattacker) && isalive(self.var_99ecd27334f0c7c0)) {
    if(!isDefined(self.var_99ecd27334f0c7c0.var_e17da394fb97ae2e)) {
      self.var_99ecd27334f0c7c0.var_e17da394fb97ae2e = 0;
    }

    self.var_99ecd27334f0c7c0.var_e17da394fb97ae2e++;
  }
}

function private function_904477a7829b6a06(params) {
  if(self.subclass == "zombie_weyward_stinger") {
    self endon(#"death");
    waitframe();
    callback::add(#"on_ai_killed", &function_6a74ab0dbed72cd1);

    if(isalive(self.var_99ecd27334f0c7c0)) {
      self.var_99ecd27334f0c7c0 thread function_f2d24f71b94f0082(self, self.var_99ecd27334f0c7c0.var_921a9f9435db7175);
    }
  }
}

function private function_f0c5d6ad347ca287(var_9432b86be4685c2a) {
  self endon(#"death");
  player_count = function_399c8387abb64058();
  var_bfb55e2ba841e24 = getdvarfloat(@ "hash_767463a2040d04f1", self.var_e854626af2784710[int(clamp(player_count - 1, 0, 3))]);
  charge_start = gettime();
  charge_end = charge_start + var_bfb55e2ba841e24 * 1000;
  self.var_ce389e75c9c3128e = function_46f9072493651dc9(self.var_ce389e75c9c3128e);
  self.var_e17da394fb97ae2e = 0;

  foreach(stinger in self.var_ce389e75c9c3128e) {
    if(!stinger callback::exists(#"on_ai_killed", &function_6a74ab0dbed72cd1)) {
      stinger callback::add(#"on_ai_killed", &function_6a74ab0dbed72cd1);
    }
  }

  if(!level callback::exists("on_zombie_ai_spawned", &function_904477a7829b6a06)) {
    level callback::add("on_zombie_ai_spawned", &function_904477a7829b6a06);
  }

  var_4b32bd4360f173cf = minint(self.var_b0d31d1be7931099[int(clamp(player_count - 1, 0, 3))], self.var_ce389e75c9c3128e.size);

  while(gettime() < charge_end) {
    self.var_ce389e75c9c3128e = function_46f9072493651dc9(self.var_ce389e75c9c3128e);

    if(self.var_e17da394fb97ae2e >= var_4b32bd4360f173cf || self.var_ce389e75c9c3128e.size == 0 || utility::flag("playing_game_over_scene")) {
      if(function_5a00b1c3ea2328e()) {
        println("<dev string:x182>");
      }

      function_7231f29c974ed89b(var_9432b86be4685c2a);
      return;
    }

    if(function_5a00b1c3ea2328e()) {
      remaining = (charge_end - gettime()) / 1000;
      print3d(var_9432b86be4685c2a.origin + (0, 0, 30), "<dev string:x1b6>" + int(remaining) + "<dev string:x1c1>", (1, 0.5, 0), 1, 1.5);
      function_b08f8b8b091d8991();
    }

    waitframe();
  }

  function_90683746f39f25f5(var_9432b86be4685c2a);
}

function private function_90683746f39f25f5(var_9432b86be4685c2a) {
  if(function_5a00b1c3ea2328e()) {
    println("<dev string:x1c3>");
  }

  var_42e3770e978a4e7f = function_8258e4f2c85ac29b();
  self.var_2a10eeffc2e8566e = 1;
  self.var_a7339c2c551e2788 = 1;

  foreach(player in var_42e3770e978a4e7f) {
    if(isDefined(self.var_4730f713e84a565c)) {
      pbgpostfxbundlestart(player, self.var_4730f713e84a565c);
      player thread function_dc66f05ce5d3dafc(self.var_4730f713e84a565c, 1);
    }

    if(self.var_a43f2789f42d2b9b) {
      player dodamage(getdvarint(@ "hash_554cc9db22d7cb14", 450), var_9432b86be4685c2a.origin, self, self, "MOD_EXPLOSIVE", undefined, "torso_upper");
      continue;
    }

    player val::set("weyward_wipe_attack", "bypass_saving_throws", 1);
    player dodamage(player.health + 9999, self.origin, self, self, "MOD_UNKNOWN", undefined, "torso_upper");
    player val::reset("weyward_wipe_attack", "bypass_saving_throws");
  }

  if(!self.var_a43f2789f42d2b9b) {
    self.var_2a10eeffc2e8566e = undefined;
    self.var_a7339c2c551e2788 = undefined;
  }

  function_6038b95b7d12359a(var_9432b86be4685c2a, 1);
  function_80961e8be53938a8();
  self.var_caa78a711562a0f1 = 0;
  self.var_eea0d217e52e8d09 = gettime();
}

function private function_dc66f05ce5d3dafc(var_51cf687c0934f7b3, delay_s) {
  self endon(#"disconnect");
  wait delay_s;
  pbgpostfxbundleend(self, var_51cf687c0934f7b3);
}

function private function_7231f29c974ed89b(var_9432b86be4685c2a) {
  if(function_5a00b1c3ea2328e()) {
    println("<dev string:x1f6>");
  }

  function_6038b95b7d12359a(var_9432b86be4685c2a);
  function_80961e8be53938a8();
  self.var_caa78a711562a0f1 = 0;
  self.var_eea0d217e52e8d09 = gettime();
}

function private function_80961e8be53938a8() {
  level callback::remove("on_zombie_ai_spawned", &function_904477a7829b6a06);

  foreach(stinger in self.var_ce389e75c9c3128e) {
    if(isalive(stinger)) {
      stinger function_786bb6aa1b76c7ee("in_wipe_attack_charge", 0);
      stinger utility::function_7c10ea82c1e305b8("wipe_attack", "off");

      if(stinger callback::exists(#"on_ai_killed", &function_6a74ab0dbed72cd1)) {
        stinger callback::remove(#"on_ai_killed", &function_6a74ab0dbed72cd1);
      }

      if(isent(stinger.var_7f9449fb06dd18be)) {
        stinger.var_7f9449fb06dd18be delete();
      }
    }
  }

  self.var_ce389e75c9c3128e = [];
}

function private function_6038b95b7d12359a(var_9432b86be4685c2a, success = 0) {
  foreach(beam in self.var_181a4b7ff1680941) {
    if(isDefined(beam)) {
      beam delete();
    }
  }

  self.var_181a4b7ff1680941 = [];

  if(isDefined(var_9432b86be4685c2a)) {
    var_9432b86be4685c2a utility::function_7c10ea82c1e305b8("base", success ? "success" : "fail");
    var_9432b86be4685c2a thread utility::function_439f7faeb95d2028(1);
  }

  self.var_d415f9cad43b30f5 = undefined;
}

function private function_ba636707f671696d() {
  sum = (0, 0, 0);
  count = 0;

  foreach(stinger in self.var_ce389e75c9c3128e) {
    if(isalive(stinger)) {
      sum += stinger.origin;
      count++;
    }
  }

  if(count == 0) {
    return (self.origin + (0, 0, self.var_ec1b878fe5d259e8));
  }

  center = sum / count;
  return center + (0, 0, self.var_ec1b878fe5d259e8);
}

function private function_a20b12cf5f602c5e(position) {
  var_fad51edc5b0c02a0 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_dc43297bcd6affee;

  if(!isDefined(var_fad51edc5b0c02a0)) {
    if(function_5a00b1c3ea2328e()) {
      println("<dev string:x219>");
    }

    return;
  }

  blast = utility::spawn_model(var_fad51edc5b0c02a0, position);
  return blast;
}

function private function_dd1c011b5cf9c1bc() {
  self waittill(#"death");

  if(self.var_caa78a711562a0f1) {
    function_6038b95b7d12359a(self.var_d415f9cad43b30f5);

    foreach(stinger in self.summon_stingers) {
      if(isalive(stinger)) {
        stinger function_786bb6aa1b76c7ee("in_wipe_attack_charge", 0);
      }
    }
  }

  self.var_caa78a711562a0f1 = 0;
}

function private function_8258e4f2c85ac29b() {
  var_f4a797fe0ed0d39a = [];
  n_radius = getdvarfloat(@ "hash_7274378ca13c58c7", self.var_e457aad232ec1e0d);
  var_528a39304666b7bc = function_dec5d0a04b5da127();
  var_f8b2442149946a6b = getplayersinradius(var_528a39304666b7bc, n_radius);
  var_34a6fd08345a6d27 = getplayersandaiarrayinradius(var_528a39304666b7bc, n_radius);

  foreach(player in var_f8b2442149946a6b) {
    if(!isalive(player)) {
      continue;
    }

    if(player.inlaststand) {
      continue;
    }

    if(player.var_36232b16f09280d9.var_c858d5cbff6ce7a) {
      continue;
    }

    v_start = var_528a39304666b7bc;
    v_end = player getEye();

    if(trace::ray_trace_passed(v_start, v_end, var_34a6fd08345a6d27, trace::create_default_contents(1))) {
      var_f4a797fe0ed0d39a[var_f4a797fe0ed0d39a.size] = player;
    }
  }

  return var_f4a797fe0ed0d39a;
}

function private function_dec5d0a04b5da127() {
  if(getDvar(@ "hash_5163919914289958", self.var_e72cea66a4c6432f) == "orbCenter") {
    var_528a39304666b7bc = self.var_d415f9cad43b30f5.origin;
  } else {
    var_528a39304666b7bc = self.var_87babd99816390fb.origin;
  }

  if(!isDefined(var_528a39304666b7bc)) {
    var_528a39304666b7bc = self.var_d415f9cad43b30f5.origin;
  }

  return var_528a39304666b7bc;
}

function private function_1c6e2d548401b22d() {
  devgui::function_9082edeb5db93280("<dev string:x253>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x278>", "<dev string:x28a>", &function_17f6ece66bf0cefe);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2a4>", "<dev string:x2b6>", &function_51effac32085d0f9);
  devgui::function_77df7fe7dd273e10();
}

function private function_17f6ece66bf0cefe(params) {
  var_e6691189e2b9db57 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x2d7>");

  if(isDefined(var_e6691189e2b9db57)) {
    var_484f78d31c9f57df = [];

    foreach(stinger in var_e6691189e2b9db57.summon_stingers) {
      if(isalive(stinger)) {
        var_484f78d31c9f57df[var_484f78d31c9f57df.size] = stinger;
      }
    }

    var_e898a1e269f1da2c = var_e6691189e2b9db57 function_6a58e857f13bfdc8();

    if(var_484f78d31c9f57df.size >= var_e898a1e269f1da2c) {
      var_e6691189e2b9db57 thread function_295123b60b9097a8(var_484f78d31c9f57df);
      return;
    }

    println("<dev string:x2e6>" + var_e898a1e269f1da2c + "<dev string:x304>" + var_484f78d31c9f57df.size);
  }
}

function private function_51effac32085d0f9(params) {
  devgui::function_3f8a26ec96988e80("<dev string:x31c>", @ "hash_51f3ac7c99906854");
}

function private function_b08f8b8b091d8991(var_cfdd82895bd8b57b) {
  if(!isDefined(var_cfdd82895bd8b57b)) {
    var_cfdd82895bd8b57b = 1;
  }

  var_18c7fcc80e290e8a = function_dec5d0a04b5da127();

  if(isDefined(var_18c7fcc80e290e8a)) {
    sphere(var_18c7fcc80e290e8a, getdvarfloat(@ "hash_7274378ca13c58c7", self.var_e457aad232ec1e0d), (1, 0, 0), undefined, int(var_cfdd82895bd8b57b));
    var_42e3770e978a4e7f = function_8258e4f2c85ac29b();

    foreach(index, player in level.players) {
      if(arraycontains(var_42e3770e978a4e7f, player)) {
        var_c9e35826ee79c05c = (1, 0, 0);
      } else {
        var_c9e35826ee79c05c = (0, 1, 0);
      }

      line(var_18c7fcc80e290e8a, player getEye(), var_c9e35826ee79c05c, undefined, var_cfdd82895bd8b57b);
      print3d(var_18c7fcc80e290e8a + (0, 0, index * -10), "<dev string:x336>" + (player.name ?? player getentitynumber()) + "<dev string:x343>" + distance(var_18c7fcc80e290e8a, player getEye()), var_c9e35826ee79c05c, 1, var_cfdd82895bd8b57b);
    }
  }
}

function private function_5a00b1c3ea2328e() {
  return getdvarint(@ "hash_51f3ac7c99906854", 0) > 0;
}

# /