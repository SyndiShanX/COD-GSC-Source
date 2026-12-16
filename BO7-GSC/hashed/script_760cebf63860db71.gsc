/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_760cebf63860db71.gsc
**********************************************/

#using script_7edf952f8921aa6b;
#using scripts\common\math;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_7bea111065a57544;

function precache(aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(!isDefined(settings)) {
    return;
  }

  utility::add_fx("aeon_lightning_air_beam_fx", settings.var_43278f7b7eb7d95c);
  utility::add_fx("aeon_lightning_ground_beam_fx", settings.var_7e1c0ebef933fdc5);
  utility::add_fx("aeon_lightning_cloud_fx", settings.var_6aad9b569827cd57);
  utility::add_fx("aeon_lightning_danger_fx", settings.var_29b7466f5f846385);
}

function function_22b8808ea0f9491d() {
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  self.var_5882e5e64b6302a7 = [];
  self.var_a8740501b4b2341d = settings.tornadolifetime;
  self.var_bde601ee2e45c013 = settings.tornadocooldown;
  self.var_a67857a3fa174b79 = settings.var_ade159a6b27ffd4f;
  self.var_edc867ae18c479e2 = settings.var_25e7d039e22982a2;
  self.var_2beb6141e3ce659e = settings.var_eaf867b988ca366d;
  self.var_51d75edb71552fcc = settings.var_9b710b212c80d63c;
  self.var_a221500bc6423651 = squared(settings.tornadodamageradius);
  self.var_283013fea80042cf = settings.var_dd99906788c15b95 ?? 300;
  self.var_7ae6ecea390c6778 = squared(self.var_283013fea80042cf);
  self.var_b263d8f01cb56381 = settings.var_e6a8c182f0e6901d;
  self.var_a7b9af5e58635c8b = settings.var_b29749631d9f0bff * 0.5;
  self.var_304cb68d55c81b28 = squared(settings.var_a4af7d404c2a92a5);
  self.var_1e0e473fc77a1461 = [settings.var_b90a70db81c84c0d, settings.var_b90a6ddb81c84574, settings.var_b90a6edb81c847a7];
  self.var_9b008da44e591709 = settings.var_fe12bfa8542e7e5d ?? 500;
  self.var_18d0e3dfbddd2707 = settings.var_9a1d4ab1db3bd7af ?? 2000;
  self.var_898f423f55f0bccf = settings.var_ea022a0944ad3fcc ?? 0.5;
  self.var_ce4ef88711fac0d9 = settings.var_adca1a32a7df5d82 ?? 1.5;
  self.var_2128f88ab96db134 = settings.var_988e1bfb776e699b ?? 3;
  self.var_5ba0b6dc6ed52f5d = settings.var_d9037c74882a3b18 ?? 0.25;
  self.var_2b00ebde2000f6a4 = settings.var_f2cfcf474f508c9c ?? 0.6;
  self.var_ec27eae9ef025773 = settings.var_3a5a42d20f66895b ?? 1;
  self.var_7ff307fb172e4d11 = settings.var_c4bd7e49583497f4 ?? 300;
  self.var_ec21413753af15ac = settings.var_10c97cdb05c79ce1 ?? 800;
  self.var_146c1cb092dccf23 = settings.var_707c906407d968a4 ?? 200;
  self.var_344c3026f4786710 = 0;
  self.var_f80a192a1f0f0cf0 = settings.var_a5a4e39aeb96e4ad ?? 1.5;
}

function function_e20231e798d819c3(var_5061852a2493cce8) {
  self.var_8ec9ee2d8052ecc2 = var_5061852a2493cce8;
}

function function_8bbe02be5742aadb(spawn_pos, spawn_angles) {
  self endon(#"death");
  assert(isDefined(self.var_a67857a3fa174b79), "<dev string:x24>");
  var_693440a28e9c9d57 = utility::spawn_model(self.var_a67857a3fa174b79, utility::groundpos(spawn_pos ?? self.origin), spawn_angles ?? (0, 0, 0));

  if(!isDefined(self.var_5882e5e64b6302a7)) {
    self.var_5882e5e64b6302a7 = [];
  }

  self.var_5882e5e64b6302a7[self.var_5882e5e64b6302a7.size] = var_693440a28e9c9d57;
  var_693440a28e9c9d57.owner = self;
  var_693440a28e9c9d57.team = self.team;
  var_693440a28e9c9d57.speed = self.var_1e0e473fc77a1461[self.var_c1a14ef3b76e22c5 - 1];
  var_693440a28e9c9d57.speed *= self.var_8ec9ee2d8052ecc2 ?? 1;
  var_693440a28e9c9d57.var_956c1fab341d0053 = var_693440a28e9c9d57.speed;
  var_693440a28e9c9d57.var_addf6e7213daa07a = self.var_c1a14ef3b76e22c5 >= 3;
  var_693440a28e9c9d57.var_14363c160a46d667 = self.var_344c3026f4786710 % 3;
  self.var_344c3026f4786710++;
  var_693440a28e9c9d57 function_363c68f464787ae7(self);
  var_693440a28e9c9d57 setscriptablepartstate("impact", "on");
  wait 0.1;
  var_693440a28e9c9d57 setscriptablepartstate("base", "move");
  var_693440a28e9c9d57 thread function_93703f136dfd888f();
  wait 3;
  var_693440a28e9c9d57 thread function_6ac109db6cf262d6();
  var_693440a28e9c9d57 thread function_da0045d3b708ad59();
  var_693440a28e9c9d57 thread function_d23a28cd0096a389();
  var_693440a28e9c9d57 thread function_dc1cd33dabf7e188();
  return var_693440a28e9c9d57;
}

function private function_363c68f464787ae7(var_b0e23ec528cdbab5) {
  playFX(utility::getfx("aeon_lightning_danger_fx"), self.origin, (1, 0, 0), (0, 0, 1));
  cloud = utility::spawn_model("tag_origin", var_b0e23ec528cdbab5.origin + (0, 0, 1000));
  var_b0e23ec528cdbab5 thread utility::delete_on_death(cloud);
  waitframe();
  var_8d825c658f75501f = playfxontagsbetweenclients(utility::getfx("aeon_lightning_air_beam_fx"), var_b0e23ec528cdbab5, "tag_fx", cloud, "tag_origin");
  var_8d825c658f75501f thread utility::function_439f7faeb95d2028(3);
  waitframe();
  playFXOnTag(utility::getfx("aeon_lightning_cloud_fx"), cloud, "tag_origin");
  wait 0.5;
  var_8d825d658f755252 = playfxontagsbetweenclients(utility::getfx("aeon_lightning_ground_beam_fx"), cloud, "tag_origin", self, "tag_origin");
  var_8d825d658f755252 thread utility::function_439f7faeb95d2028(3);
  waitframe();
  wait 3;
  cloud delete();
}

function function_f7c656e727e98246() {
  self.var_5882e5e64b6302a7 = function_5713d46873b29625(self.var_5882e5e64b6302a7);

  foreach(FT in self.var_5882e5e64b6302a7) {
    FT function_1a05d5634298d872();
  }
}

function function_1a05d5634298d872() {
  foreach(player in level.players) {
    if(isDefined(player)) {
      if(player.var_3b92fa992d67f94b == self) {
        player.var_3b92fa992d67f94b = undefined;
      }

      if(player.var_e845c518f99197cf == self) {
        player.var_e845c518f99197cf = undefined;
        function_3e0280f09919165f(player);
      }
    }
  }

  if(self.var_acb52cd6fdf5cca9.size) {
    self.var_acb52cd6fdf5cca9 = function_46f9072493651dc9(self.var_acb52cd6fdf5cca9);

    foreach(zombie in self.var_acb52cd6fdf5cca9) {
      zombie kill(zombie.origin);
    }
  }

  self setscriptablepartstate("base", "despawn");
  thread utility::function_439f7faeb95d2028(1);
}

function private function_dc1cd33dabf7e188() {
  self endon(#"death");
  wait self.owner.var_a8740501b4b2341d;
  function_1a05d5634298d872();
}

function private function_d23a28cd0096a389() {
  self endon(#"death");
  self.owner utility::ent_flag_wait("scar_exposed");

  if(self.var_addf6e7213daa07a) {}
}

function private function_da0045d3b708ad59() {
  self endon(#"death");
  self.destination = function_29e2096e5db49199();
  thread function_cb1fa6c1ddb656d9();
  thread function_f99635e79261bef6();

  while(true) {
    function_4a559b3503e2acc4();

    function_9d9d7b7350a1b584();
    result = utility::waittill_any_timeout(60, "find_target", "find_new_path", "reload_path");

    if(result == "find_new_path" || result == "find_target") {
      self.destination = function_29e2096e5db49199();

      function_af5bfced912b078("<dev string:x5e>");

      continue;
    }

    if(result == "reload_path") {
      function_af5bfced912b078("<dev string:x79>");
    }
  }
}

function private function_29e2096e5db49199() {
  if(isalive(self.enemy)) {
    return self.enemy.origin;
  }

  return getrandomnavpoint(self.owner.origin, 300) ?? self.origin;
}

function private function_3062a36338a41836() {
  if(!isalive(self.enemy)) {
    self.speed = self.var_956c1fab341d0053;
    return;
  }

  if(!isalive(self.owner)) {
    self.speed = self.var_956c1fab341d0053;
    return;
  }

  dist = distance(self.origin, self.enemy.origin);
  var_14ffe7c7ff1f1f40 = math::remap(clamp(dist, self.owner.var_9b008da44e591709 ?? 0, self.owner.var_18d0e3dfbddd2707 ?? 0), self.owner.var_9b008da44e591709 ?? 0, self.owner.var_18d0e3dfbddd2707 ?? 1, self.owner.var_898f423f55f0bccf ?? 0, self.owner.var_ce4ef88711fac0d9 ?? 1);
  self.speed = self.var_956c1fab341d0053 * var_14ffe7c7ff1f1f40;
}

function private function_e9a2dd18e17d3872(destination) {
  if(self.var_14363c160a46d667 == 2) {
    return destination;
  }

  dist_to_target = distance(self.origin, destination);

  if(!isalive(self.owner)) {
    return destination;
  }

  if(dist_to_target <= self.owner.var_146c1cb092dccf23) {
    return destination;
  }

  var_7c54352f07bea8cc = self.owner.var_146c1cb092dccf23 ?? 1;
  var_989862d6c40a0475 = self.owner.var_ec21413753af15ac ?? 2;

  if(var_7c54352f07bea8cc >= var_989862d6c40a0475) {
    return destination;
  }

  var_31a8104bed489a88 = math::remap(clamp(dist_to_target, var_7c54352f07bea8cc, var_989862d6c40a0475), var_7c54352f07bea8cc, var_989862d6c40a0475, 0, 1);
  var_ea40e0af76de736d = vectorNormalize(destination - self.origin);
  perpendicular = vectorcross(var_ea40e0af76de736d, (0, 0, 1));
  var_c8750c4ddb83f91e = (self.owner.var_7ff307fb172e4d11 ?? 0) * var_31a8104bed489a88;

  if(self.var_14363c160a46d667 == 0) {
    var_c8750c4ddb83f91e *= -1;
  }

  var_e15b8c6ad6701a03 = destination + perpendicular * var_c8750c4ddb83f91e;
  trace_result = navtrace(self.origin, var_e15b8c6ad6701a03, undefined, 1);

  if(trace_result["fraction"] < 1) {
    if(trace_result["fraction"] > 0.3) {
      var_e15b8c6ad6701a03 = trace_result["position"] - perpendicular * 50;
    } else {
      return destination;
    }
  }

  var_4d7d4fdebb3384d2 = getclosestpointonnavmesh(var_e15b8c6ad6701a03, self.origin, 200);
  return var_4d7d4fdebb3384d2 ?? destination;
}

function private function_9d9d7b7350a1b584() {
  function_3062a36338a41836();

  if(self.var_12bdcf7905c63778) {
    self.destination = self.var_12bdcf7905c63778;
  }

  var_6ffb119fd522327 = function_e9a2dd18e17d3872(self.destination);

  function_fa9d108e4df83f98(var_6ffb119fd522327);

  var_b0afbe385bf12ec3 = distance(self.origin, var_6ffb119fd522327);
  var_acd1d0de24cfedd6 = var_b0afbe385bf12ec3 < 500 ? var_b0afbe385bf12ec3 / 10 : 50;

  if(var_b0afbe385bf12ec3 > 4000) {
    var_6ffb119fd522327 = self.origin + vectorNormalize(var_6ffb119fd522327 - self.origin) * 4000 * 0.5;
  }

  var_9efaf4c442dd3967 = self findsplinepath(getclosestpointonnavmesh(self.origin), getclosestpointonnavmesh(var_6ffb119fd522327), 200, 200, var_acd1d0de24cfedd6, anglesToForward(self.angles), (0, 0, 0), 100, 0.25, 0, "small_veh_jump", undefined, 0, 2);

  if(!var_9efaf4c442dd3967 || var_9efaf4c442dd3967.size <= 2) {
    return;
  }

  if(var_9efaf4c442dd3967.size >= 48) {
    var_9efaf4c442dd3967 = utility::array_slice(var_9efaf4c442dd3967, 0, 47);
  }

  var_9efaf4c442dd3967[var_9efaf4c442dd3967.size - 1] = undefined;
  move_time = function_5fb18068f9b8d623(var_9efaf4c442dd3967, self.speed);

  if(move_time) {
    self notify(#"stop_curve");
    thread utility::function_2159dd4196ff4b81(var_9efaf4c442dd3967, move_time, 1, 1, 1, 0.5, 0.5, getdvarint(@ "hash_2ece945edc0112b4"));
    self.destination = var_9efaf4c442dd3967[var_9efaf4c442dd3967.size - 1];
  }
}

function private function_5fb18068f9b8d623(var_9efaf4c442dd3967, speed) {
  if(var_9efaf4c442dd3967.size < 2) {
    return 0;
  }

  time = 0;

  for(i = 0; i < var_9efaf4c442dd3967.size - 1; i++) {
    time += max(distance(var_9efaf4c442dd3967[i], var_9efaf4c442dd3967[i + 1]) / speed, 0.05);
  }

  return time;
}

function private function_cb1fa6c1ddb656d9() {
  self notify("b1e3171e274ea833");
  self endon("b1e3171e274ea833");
  self endon(#"death");

  while(true) {
    if(isDefined(self.destination) && distancesquared(self.origin, self.destination) < 400) {
      self notify(#"find_new_path");
    }

    wait 0.5;
  }
}

function private function_f99635e79261bef6() {
  self notify("e0a38474b040a17e");
  self endon("e0a38474b040a17e");
  self endon(#"death");
  var_a71973574102d71f = getdvarint(@ "hash_8e6400dc15a9d65c", 100);
  var_21cfe31a5e93b9b9 = getdvarint(@ "hash_1af498e207745b7a", 1000);
  var_463f9e9a7fff7229 = getdvarint(@ "hash_dcfc146960beb8f2", 10000);
  var_ce7466ebc75c58cf = getdvarint(@ "hash_b1394997aa5cb9e2", 5);
  cur_time = gettime();
  last_pos = self.origin;
  var_a6fcb4dba8aaec0e = cur_time;
  var_d7677f31e5e5016a = cur_time;
  var_ed25509009e5ce89 = 0;
  var_84a6827e12a9e7e6 = 0;

  while(true) {
    var_ed25509009e5ce89 += distance(last_pos, self.origin);
    last_pos = self.origin;
    cur_time = gettime();

    if(cur_time > var_a6fcb4dba8aaec0e + var_21cfe31a5e93b9b9) {
      var_a6fcb4dba8aaec0e = cur_time;
      var_ed25509009e5ce89 = 0;
      var_84a6827e12a9e7e6++;
      self notify(#"reload_path");

      if(var_84a6827e12a9e7e6 > var_ce7466ebc75c58cf) {
        function_1a05d5634298d872();
        return;
      }
    } else if(cur_time > var_d7677f31e5e5016a + var_463f9e9a7fff7229) {
      function_1a05d5634298d872();
      return;
    }

    if(var_ed25509009e5ce89 > var_a71973574102d71f) {
      var_a6fcb4dba8aaec0e = cur_time;
      var_ed25509009e5ce89 = 0;
      var_84a6827e12a9e7e6 = 0;
    }

    if(isalive(self.enemy)) {
      var_d7677f31e5e5016a = cur_time;

      if(distancesquared(self.enemy.origin, self.origin) < self.owner.var_a221500bc6423651) {
        var_a6fcb4dba8aaec0e = cur_time;
      }
    }

    wait 0.2;
  }
}

function private function_6ac109db6cf262d6() {
  self endon(#"death");

  while(true) {
    potential_target = undefined;
    closest_dist_sq = undefined;
    var_c856392cb70eff5c = self.owner function_f017e352a29a57a1(self.origin, 5000, 1);

    foreach(player in var_c856392cb70eff5c) {
      dist_sq = distancesquared(player.origin, self.origin);

      if(dist_sq > self.owner.var_304cb68d55c81b28) {
        continue;
      }

      if(!function_62e84f00996f4c1e(player, 1)) {
        continue;
      }

      if(!isDefined(closest_dist_sq) || dist_sq < closest_dist_sq) {
        potential_target = player;
        closest_dist_sq = dist_sq;
      }
    }

    if(!potential_target) {
      foreach(player in var_c856392cb70eff5c) {
        dist_sq = distancesquared(player.origin, self.origin);

        if(dist_sq > self.owner.var_304cb68d55c81b28) {
          continue;
        }

        if(!function_62e84f00996f4c1e(player, 0)) {
          continue;
        }

        if(!isDefined(closest_dist_sq) || dist_sq < closest_dist_sq) {
          potential_target = player;
          closest_dist_sq = dist_sq;
        }
      }
    }

    function_73283d540f51143c(potential_target);
    wait 0.1;
  }
}

function private function_62e84f00996f4c1e(ent, var_aa4a062c0bd5aac3 = 0) {
  if(!isDefined(ent.team) || ent.team == self.team) {
    return false;
  }

  if(var_aa4a062c0bd5aac3) {
    if(isDefined(ent.var_393e97a61270f3d) && ent.var_393e97a61270f3d != self) {
      if(distancesquared(self.origin, ent.origin) >= distancesquared(ent.var_393e97a61270f3d.origin, ent.origin)) {
        return false;
      }
    }
  }

  return true;
}

function private function_73283d540f51143c(ent) {
  if(isDefined(ent)) {
    if(isDefined(ent.var_393e97a61270f3d) && ent.var_393e97a61270f3d != self) {
      ent.var_393e97a61270f3d function_73283d540f51143c();
    }

    if(isDefined(self.enemy) && ent != self.enemy) {
      function_73283d540f51143c();
    }

    self.enemy = ent;
    ent.var_393e97a61270f3d = self;

    if(!isDefined(self.var_ce528ede38ece10e) || distancesquared(self.var_ce528ede38ece10e, ent.origin) > 4000) {
      self.var_ce528ede38ece10e = ent.origin;
      self notify(#"find_target");
    }

    function_af5bfced912b078("<dev string:x8b>");

    return;
  }

  if(isDefined(self.enemy)) {
    self.enemy.var_393e97a61270f3d = undefined;
    self.enemy = undefined;
    self.var_ce528ede38ece10e = undefined;

    function_af5bfced912b078("<dev string:x9d>");
  }
}

function private function_93703f136dfd888f() {
  self endon(#"death");
  var_72b17a27f994018c = [];

  while(true) {
    wait 0.5;

    if(!isalive(self.owner)) {
      continue;
    }

    var_502b8333023ee170 = getplayersinradius(self.origin, self.owner.var_283013fea80042cf ?? 1);

    foreach(player in var_502b8333023ee170) {
      if(!isalive(player) || player.inlaststand || !player val::get("damage")) {
        continue;
      }

      var_4f15d98e4f5747a1 = function_74f1fbc9d92e49f(player);

      if(var_4f15d98e4f5747a1) {
        function_87e353d8b15947f1(player, "damage");
        player.var_3b92fa992d67f94b = self;
        function_fa6319b17023d734(player, self.owner);

        if(self.owner.var_ec27eae9ef025773) {
          function_815b730b6e361e29(player);
        }

        if(!isDefined(player.var_e845c518f99197cf) || player.var_e845c518f99197cf == self) {
          player.var_e845c518f99197cf = self;

          if(!isDefined(var_72b17a27f994018c[player getentitynumber()])) {
            var_72b17a27f994018c[player getentitynumber()] = gettime();
          }

          damage = function_abe0fad0e3eaebb1(var_72b17a27f994018c[player getentitynumber()]);
          self.owner.var_2a10eeffc2e8566e = 1;
          var_c3c510ec65b4bddc = self.owner.var_a3e72f2b6e328966;
          self.owner.var_a3e72f2b6e328966 = (var_c3c510ec65b4bddc ?? 1) * self.owner.var_f80a192a1f0f0cf0;
          player dodamage(damage, self.origin, self.owner, self, "MOD_ELEMENTAL_FIRE");
          self.owner.var_a3e72f2b6e328966 = var_c3c510ec65b4bddc;
          self.owner.var_2a10eeffc2e8566e = 0;
        }

        continue;
      }

      function_87e353d8b15947f1(player, "warn");
      player.var_3b92fa992d67f94b = self;
      function_fa6319b17023d734(player, self.owner);

      if(player.var_e845c518f99197cf == self) {
        player.var_e845c518f99197cf = undefined;
      }

      var_72b17a27f994018c[player getentitynumber()] = undefined;
      function_3e0280f09919165f(player);
    }
  }
}

function private function_fa6319b17023d734(player, var_b0e23ec528cdbab5) {
  if(player.var_edf97dcd538f4ac0) {
    return;
  }

  player.var_edf97dcd538f4ac0 = 1;
  level thread function_634e019c7dad6ca5(player, var_b0e23ec528cdbab5);
}

function private function_634e019c7dad6ca5(player, var_b0e23ec528cdbab5) {
  player notify(#"hash_9edc5f5c847696e");
  player endon(#"hash_9edc5f5c847696e");

  while(true) {
    wait 0.5;

    if(!isDefined(player)) {
      return;
    }

    if(!isalive(player)) {
      player.var_edf97dcd538f4ac0 = undefined;
      return;
    }

    var_80a813ef6e2b6552 = 0;

    if(isDefined(var_b0e23ec528cdbab5) && isDefined(var_b0e23ec528cdbab5.var_5882e5e64b6302a7)) {
      foreach(var_693440a28e9c9d57 in var_b0e23ec528cdbab5.var_5882e5e64b6302a7) {
        if(isDefined(var_693440a28e9c9d57) && distance2dsquared(var_693440a28e9c9d57.origin, player.origin) < var_b0e23ec528cdbab5.var_7ae6ecea390c6778) {
          var_80a813ef6e2b6552 = 1;
          break;
        }
      }
    }

    if(!var_80a813ef6e2b6552) {
      function_87e353d8b15947f1(player, "off");
      player.var_3b92fa992d67f94b = undefined;

      if(isDefined(player.var_e845c518f99197cf)) {
        player.var_e845c518f99197cf = undefined;
      }

      function_3e0280f09919165f(player);
      player.var_edf97dcd538f4ac0 = undefined;
      return;
    }
  }
}

function private function_74f1fbc9d92e49f(player) {
  if(distance2dsquared(self.origin, player.origin) >= self.owner.var_a221500bc6423651) {
    return false;
  }

  var_b0a681d77fccb76d = player.origin[2] - self.origin[2];
  return var_b0a681d77fccb76d < self.owner.var_b263d8f01cb56381;
}

function private function_abe0fad0e3eaebb1(start_time) {
  var_5454f57201136c19 = self.owner.var_a7b9af5e58635c8b;
  var_e7da31443e7b9b95 = (gettime() - start_time) / 1000;

  if(var_e7da31443e7b9b95 <= self.owner.var_2128f88ab96db134) {
    return var_5454f57201136c19;
  }

  return var_5454f57201136c19 * self.owner.var_5ba0b6dc6ed52f5d;
}

function private function_815b730b6e361e29(player) {
  var_ca03d0f898ae695f = istrue(player utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_phd_flopper", #"phdflopper_safe_slide"));
  var_f6c68b423a455057 = player issprintsliding();
  var_61b0305108acb8a2 = player.health / player.maxhealth < 0.25;

  if(!player effect_slow::function_c1be3c9f2d0b92d2("flame_tornado_slow") && !(var_ca03d0f898ae695f && var_f6c68b423a455057) && !var_61b0305108acb8a2) {
    player effect_slow::slow("flame_tornado_slow", self.owner.var_2b00ebde2000f6a4, 0.6, self.owner);
  }
}

function private function_3e0280f09919165f(player) {
  if(player effect_slow::function_c1be3c9f2d0b92d2("flame_tornado_slow")) {
    player effect_slow::function_80a4bd13b5ba303a("flame_tornado_slow");
  }
}

function private function_87e353d8b15947f1(player, state) {
  if(player.var_9a68d97489325ad5 != state) {
    player.var_9a68d97489325ad5 = state;
    player utility::function_7c10ea82c1e305b8("flame_tornado", state);
  }
}

function private function_af5bfced912b078(message) {
  if(getdvarint(@ "hash_2ece945edc0112b4")) {
    iprintln(self getentitynumber() + "<dev string:xac>" + message);
  }
}

function private function_4a559b3503e2acc4() {
  if(getdvarint(@ "hash_2ece945edc0112b4") && isDefined(self.destination)) {
    sphere(self.destination, 10, (1, 0, 0), 0, 30);
  }
}

function private function_fa9d108e4df83f98(var_ff205bdea6977bdd) {
  if(!getdvarint(@ "hash_2ece945edc0112b4")) {
    return;
  }

  line(self.origin, var_ff205bdea6977bdd, (1, 1, 0), 1, 30);

  switch (self.var_14363c160a46d667) {
    case 0:
      color = (1, 0, 0);
      break;
    case 1:
      color = (0, 1, 0);
      break;
    default:
      color = (0, 0, 1);
      break;
  }

  sphere(var_ff205bdea6977bdd, 30, color, 1);

  if(isDefined(self.destination)) {
    sphere(self.destination, 20, (1, 1, 1), 1);
  }
}

# /