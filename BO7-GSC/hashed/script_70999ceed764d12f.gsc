/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_70999ceed764d12f.gsc
**********************************************/

#using script_747a3e7e01d497c7;
#using script_7edf952f8921aa6b;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\utility;

#namespace namespace_d04d766be51d04ca;

function precache(aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(!isDefined(settings)) {
    return;
  }

  utility::add_fx("aeon_fireball_explode_fx", settings.var_229afe8ae44fbbf4);
}

function function_2bf40e8914ebbf3d() {
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  self.var_50bbdd182e6e3b28 = settings.var_e12f499402a14c4e;
  self.var_e5b4cd440cf00929 = settings.fireballcooldown ?? 15;
  self.var_6df1c827f89530de = settings.var_8066d81ee1beb8a5 ?? 0.5;
  self.var_d64847e6a89e3998 = settings.var_18c7f6dfa5133e18 ?? 2;
  self.var_a04fd0ed7cd6bc8a = settings.var_851509acb00cc3b6 ?? 5;
  self.var_e1c4bc0d9e368848 = settings.var_620729a4de15c9c8 ?? 600;
  self.var_421d77c0ad2c114e = settings.var_6c28101d18623c25 ?? 800;
  self.var_5ff7480462f1820b = settings.var_c857c2002e94a36b ?? 0.6;
  self.var_8ed5dbfb611909a7 = settings.var_2ac8f3ec010e3755 ?? 0.3;
  self.var_ca35f72ede1fcc85 = 0;
  self.var_add256ae0c3b71d = [];
  self.var_7f8ab9bb9f4957fc = &function_9416203139914738;
}

function function_5ce011b9f8892d6d() {
  self endon(#"death");
  self endon(#"hash_fc573a7fdb2cd110");

  while(true) {
    var_cc8f8e7d2ce57f7 = (gettime() - self.var_ca35f72ede1fcc85) / 1000;

    if(var_cc8f8e7d2ce57f7 < self.var_e5b4cd440cf00929) {
      wait 0.5;
      continue;
    }

    function_29ce95199d42d5c4();
    self.var_ca35f72ede1fcc85 = gettime();
    wait 1;
  }
}

function function_6315aec8c403efb5() {
  self notify(#"hash_fc573a7fdb2cd110");

  foreach(var_c7e6abba90b31f67 in self.var_add256ae0c3b71d) {
    if(isDefined(var_c7e6abba90b31f67)) {
      if(isDefined(var_c7e6abba90b31f67.marker)) {
        var_c7e6abba90b31f67.marker freescriptable();
      }

      var_c7e6abba90b31f67 delete();
    }
  }

  self.var_add256ae0c3b71d = [];
}

function function_9e45e7dd08af62b6(params) {
  var_cc8f8e7d2ce57f7 = (gettime() - self.var_ca35f72ede1fcc85) / 1000;
  var_fcb5f3a16dfda7b6 = self.var_e5b4cd440cf00929 * self.var_6df1c827f89530de;

  if(var_cc8f8e7d2ce57f7 >= var_fcb5f3a16dfda7b6) {
    self.var_ca35f72ede1fcc85 = gettime() - self.var_e5b4cd440cf00929 * 1000;
  }
}

function function_29ce95199d42d5c4() {
  self endon(#"death");

  if(!isDefined(level.var_d61ad599a05754c7)) {
    level.var_d61ad599a05754c7 = utility::getStruct("dark_heart", "targetname");
  }

  var_c856392cb70eff5c = self function_f017e352a29a57a1(level.var_d61ad599a05754c7.origin, 5000, 1);
  var_d38537e926126cc8 = [];

  foreach(player in var_c856392cb70eff5c) {
    if(isPlayer(player)) {
      var_f1b807e36f506e21 = distance2d(player.origin, level.var_d61ad599a05754c7.origin);

      if(var_f1b807e36f506e21 <= self.var_421d77c0ad2c114e) {
        var_d38537e926126cc8[var_d38537e926126cc8.size] = player;
      }
    }
  }

  player_count = var_d38537e926126cc8.size;
  player_count = max(player_count, 1);
  t = (player_count - 1) / 3;
  var_bfb879ded01b2427 = int(math::lerp(self.var_d64847e6a89e3998, self.var_a04fd0ed7cd6bc8a, t));

  for(i = 0; i < var_bfb879ded01b2427; i++) {
    namespace_1b588bdb5b6833ae::function_a31680b57c8f7950(self);
    self waittill(#"hash_e9c6fa4bf7e02350");
    target = function_a097758756f57a76(var_d38537e926126cc8);
    thread function_623b53c05d07ecfe(target);
    wait self.var_8ed5dbfb611909a7;
  }
}

function private function_d3b61dcd8642795b(player, var_b0e23ec528cdbab5) {
  var_991b8421d354c0ce = getdvarfloat(@ "hash_f5cece35b78e2d18", 1);

  if(var_991b8421d354c0ce <= 0) {
    return player.origin;
  }

  velocity = player getvelocity();
  speed = length2d(velocity);
  min_speed = getdvarfloat(@ "hash_5f8bbd3685b72a82", 20);

  if(speed < min_speed) {
    return player.origin;
  }

  var_3b035b7204475b94 = var_b0e23ec528cdbab5 gettagorigin("j_heart_up");
  var_9653acfb558cc383 = getdvarfloat(@ "hash_8e85b625f2eb9d9a", 500);
  var_27397913d834e231 = distance(var_3b035b7204475b94, player.origin);
  var_b6152a03cc0727c = var_27397913d834e231 / var_9653acfb558cc383;
  move_dir = vectornormalize2(velocity);
  var_c64e02a939656f68 = speed * var_b6152a03cc0727c * var_991b8421d354c0ce;
  var_bcd5e7a7de38688b = getdvarfloat(@ "hash_99cf20e6d0cec239", 500);
  var_c64e02a939656f68 = min(var_c64e02a939656f68, var_bcd5e7a7de38688b);
  predicted_pos = player.origin + move_dir * var_c64e02a939656f68;
  return predicted_pos;
}

function private function_a097758756f57a76(a_players) {
  var_fde1288dce8b34a1 = level.var_d61ad599a05754c7.origin;
  target_pos = undefined;

  if(a_players.size > 0) {
    player = a_players[randomint(a_players.size)];
    var_b8f1678dc6e40092 = function_d3b61dcd8642795b(player, self);
    var_c8289f9d9206a819 = (randomfloatrange(-1, 1), randomfloatrange(-1, 1), 0);
    var_c8289f9d9206a819 = vectorNormalize(var_c8289f9d9206a819);
    var_37fa6688249e2016 = randomfloatrange(0, 50);
    var_19f7155b91cc96bd = vectornormalize2(self.origin - var_b8f1678dc6e40092);
    var_e6f6c361a4ebaa9a = 50;
    target_pos = var_b8f1678dc6e40092 + var_c8289f9d9206a819 * var_37fa6688249e2016 + var_19f7155b91cc96bd * var_e6f6c361a4ebaa9a;
  } else {
    angle = randomfloat(360);
    dist = randomfloatrange(100, self.var_e1c4bc0d9e368848);
    offset = (cos(angle) * dist, sin(angle) * dist, 0);
    target_pos = var_fde1288dce8b34a1 + offset;
  }

  var_dc6eada085cb2c51 = playerphysicstrace(self.origin, self.origin - (0, 0, 2000));
  var_c1d267c4624f01e6 = getclosestpointonnavmesh(target_pos, self);

  if(var_c1d267c4624f01e6) {
    target_pos = (target_pos[0], target_pos[1], var_dc6eada085cb2c51[2]);
  } else {
    target_pos = var_dc6eada085cb2c51;
  }

  if(!isDefined(target_pos)) {
    target_pos = var_fde1288dce8b34a1;
  }

  return target_pos;
}

function private function_623b53c05d07ecfe(target_pos) {
  self endon(#"death");
  var_2f053bc0c21de249 = ["tag_fx_artery_1", "tag_fx_artery_2", "tag_fx_artery_3"];
  var_4c19c47296b0ea53 = ["artery1_flash", "artery2_flash", "artery3_flash"];
  closest_dist = 999999;
  var_d56d5f337e5a0a01 = self gettagorigin("j_heart_up");
  var_fe461e08bb25eb94 = undefined;

  for(idx = 0; idx < var_2f053bc0c21de249.size; idx++) {
    tag_pos = self gettagorigin(var_2f053bc0c21de249[idx]);

    if(isDefined(tag_pos)) {
      dist = distance(tag_pos, target_pos);

      if(dist < closest_dist) {
        closest_dist = dist;
        var_d56d5f337e5a0a01 = tag_pos;
        var_fe461e08bb25eb94 = idx;
      }
    }
  }

  if(isDefined(var_fe461e08bb25eb94)) {
    utility::function_7c10ea82c1e305b8(var_4c19c47296b0ea53[var_fe461e08bb25eb94], "on");
  }

  var_37c3df049d1e88ef = vectornormalize2(target_pos - var_d56d5f337e5a0a01);
  var_3b035b7204475b94 = var_d56d5f337e5a0a01 + (0, 0, getdvarfloat(@ "hash_429010c94a909175", 0)) + var_37c3df049d1e88ef * getdvarfloat(@ "hash_f35dfaaefbe71a82", 0);
  var_640e280f2ed8fb1a = vectorNormalize(target_pos - var_3b035b7204475b94) * getdvarfloat(@ "hash_8e85b625f2eb9d9a", 500);

  if(!isDefined(var_640e280f2ed8fb1a)) {
    return;
  }

  var_640e280f2ed8fb1a *= getdvarfloat(@ "hash_c7aa55fa4fc6492a", 1);
  var_c7e6abba90b31f67 = magicgrenademanual(self.grenadeweapon, var_3b035b7204475b94, var_640e280f2ed8fb1a, self.var_d6894f01a36b4ff3.var_f3ce124063bf11bf, self);

  if(!isDefined(var_c7e6abba90b31f67)) {
    return;
  }

  var_c7e6abba90b31f67 setmagicgrenadecollision(0);
  var_c7e6abba90b31f67 thread utility::delaycall(0.5, &setmagicgrenadecollision, 1);
  marker = undefined;

  if(isDefined(self.var_50bbdd182e6e3b28)) {
    marker = spawnscriptable(self.var_50bbdd182e6e3b28, target_pos, (0, 0, 0));
  }

  var_c7e6abba90b31f67.marker = marker;
  var_c7e6abba90b31f67.owner = self;
  self.var_add256ae0c3b71d[self.var_add256ae0c3b71d.size] = var_c7e6abba90b31f67;
  thread function_319cb72090c862ae(var_c7e6abba90b31f67);
  thread function_f852fafd2dc8d85e(var_c7e6abba90b31f67);
}

function private function_2158050101b6910(var_c7e6abba90b31f67, var_1b09367d2088bed7, marker) {
  if(isDefined(marker)) {
    marker freescriptable();
  }

  if(!var_1b09367d2088bed7) {
    return;
  }

  playFX(utility::getfx("aeon_fireball_explode_fx"), var_1b09367d2088bed7);
  inner_radius = getdvarfloat(@ "hash_ab4936c3ecb168f7", 100);
  outer_radius = getdvarfloat(@ "hash_cb7a7abf7bba87fe", 800);
  players = function_d63fe6a4c08ba6f5(var_1b09367d2088bed7, outer_radius, 200);

  foreach(player in players) {
    if(distance2d(player.origin, var_1b09367d2088bed7) < inner_radius) {
      player playRumbleOnEntity("damage_heavy");
      player earthquakeforplayer(getdvarfloat(@ "hash_b50c55086016b95d", 0.9), 0.5, var_1b09367d2088bed7, outer_radius);

      if(player.origin != var_1b09367d2088bed7) {
        var_ee195fb25f938f8b = vectornormalize2(player.origin - var_1b09367d2088bed7);
        player knockback(math::function_235fe1fdb403e4b2(var_ee195fb25f938f8b, 20), 300, 1);
      }

      continue;
    }

    player playRumbleOnEntity("light_1s");
    player earthquakeforplayer(getdvarfloat(@ "hash_e0b8b54f373b0636", 0.5), 0.5, var_1b09367d2088bed7, outer_radius);
  }

  self.var_add256ae0c3b71d = arrayremove(self.var_add256ae0c3b71d, var_c7e6abba90b31f67);
}

function private function_319cb72090c862ae(var_c7e6abba90b31f67) {
  self endon(#"death");
  var_c7e6abba90b31f67 endon(#"death");
  marker = var_c7e6abba90b31f67.marker;
  var_c7e6abba90b31f67 waittill(#"explode", origin);
  function_2158050101b6910(var_c7e6abba90b31f67, origin, marker);
}

function private function_f852fafd2dc8d85e(var_c7e6abba90b31f67) {
  marker = var_c7e6abba90b31f67.marker;
  var_c7e6abba90b31f67 waittill(#"death");
  function_2158050101b6910(var_c7e6abba90b31f67, var_c7e6abba90b31f67.origin, marker);
}

function function_c291d57fcba11539(player) {
  target_pos = function_d3b61dcd8642795b(player, self);
  thread function_623b53c05d07ecfe(target_pos);
}

function private function_9416203139914738(damage, attacker, weapon, mod, vpoint) {
  original_damage = damage;

  if(isexplosivedamagemod(mod) || mod == "MOD_IMPACT") {
    damage *= getdvarfloat(@ "hash_357aae916d12cfcc", 5);
  }

  return damage;
}

function private function_97f8e1ef50104118() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x43>", "<dev string:x5a>", &function_610d6dc5b5bf1254);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6e>", "<dev string:x84>", &function_64babdb88967b2a6);
  devgui::function_77df7fe7dd273e10();
}

function private function_610d6dc5b5bf1254() {
  var_b0e23ec528cdbab5 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x98>");

  if(isDefined(var_b0e23ec528cdbab5)) {
    var_b0e23ec528cdbab5 function_29ce95199d42d5c4();
  }
}

function private function_64babdb88967b2a6() {
  devgui::function_3f8a26ec96988e80("<dev string:xa4>", @ "hash_fabd1fce5e0c59bb");
}

# /