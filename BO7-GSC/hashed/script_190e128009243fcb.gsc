/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_190e128009243fcb.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_56d586e1114dd388;
#using script_5cda26b07ee216bf;
#using script_67ffbe87dc9436fa;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_e5dbf62e6847e701;

function function_fa0b98206a382d06() {
  function_782016accf2a0761();

  function_c3c055594b5012e7();
}

function function_13badbdd9ec2e1e8() {
  self notify(#"hash_69f4cec9815777f0");
}

function function_f018b5118ef40ac0() {
  self.summon_stingers = [];
  self.var_df5ab04f8f7f36d3 = 0;
  self.var_c0e8b84193f6520a = 0;
  self.var_eb9512e8109a7a12 = 0;
  self.var_ec3ea362b0eab751 = 0;
  self.var_6c1ca72eccc8b67c = 0;
  thread function_3f683d754f9e75f();
  thread function_2b54c4befaefb179();
  callback::add("new_weyward_phase", &function_43b62d71e174c50d);
  function_6a1df65d2e6cf5e5();
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  self.var_cfd675b386613abe = settings.var_d51b62a54a76cba ?? 4;
  self.var_93e663c6b828adf1 = settings.var_b6651cc2e9e64e0f ?? 0.1;
  self.var_3f2ee90341525229 = settings.var_1eea07d72d8359a0 ?? 15;
  self.var_418a3f95b6ab7c2 = settings.var_f720631762162550 ?? 80;
  self.var_541fc4c17e2c260d = settings.var_4cabb64e6c1e2396 ?? 300;
  self.var_93443979802798ca = settings.var_ec7d8314e547112a ?? 1;
  self.var_fbd12e414c61609d = settings.var_f3a80a392b77bc9a ?? 0;
  self.var_d8a2716437e66cda = [];
  self.var_2ae118be4ccb86b3 = [];
  self.var_2ae118be4ccb86b3[2] = [];
  self.var_2ae118be4ccb86b3[2][1] = settings.var_9f75fbb0ac3254f ?? 8;
  self.var_2ae118be4ccb86b3[2][2] = settings.var_9f760bb0ac32782 ?? 8;
  self.var_2ae118be4ccb86b3[2][3] = settings.var_9f761bb0ac329b5 ?? 8;
  self.var_2ae118be4ccb86b3[2][4] = settings.var_9f75abb0ac31a50 ?? 10;
  self.var_2ae118be4ccb86b3[2][5] = settings.var_9f75bbb0ac31c83 ?? 10;
  self.var_2ae118be4ccb86b3[3] = [];
  self.var_2ae118be4ccb86b3[3][1] = settings.var_6a4a9a3a3fa87752 ?? 8;
  self.var_2ae118be4ccb86b3[3][2] = settings.var_6a4a993a3fa8751f ?? 8;
  self.var_2ae118be4ccb86b3[3][3] = settings.var_6a4a983a3fa872ec ?? 8;
  self.var_2ae118be4ccb86b3[3][4] = settings.var_6a4a973a3fa870b9 ?? 9;
  self.var_28d8aba3737a394f = [];
  self.var_28d8aba3737a394f[2] = settings.var_cb7036c8156d3e9 ?? 4;
  self.var_28d8aba3737a394f[3] = settings.var_c8c56ed21430a0ca ?? 4;
}

function private function_782016accf2a0761() {
  level.var_7c15bf56925abe38 = [];
  var_c6961af56721e8db = 0;

  for(var_483c905ac910b096 = 1; var_483c905ac910b096 <= 3; var_483c905ac910b096++) {
    var_d7547f8a080a1548 = utility::getStructArray("phase_" + var_483c905ac910b096, "targetname");

    if(!var_d7547f8a080a1548.size) {
      continue;
    }

    var_930020ab7713c8b4 = function_9bfdf7bf0f1396c1(var_d7547f8a080a1548);

    if(!var_930020ab7713c8b4.size) {
      continue;
    }

    level.var_7c15bf56925abe38[var_483c905ac910b096] = var_930020ab7713c8b4;
    var_c6961af56721e8db += var_930020ab7713c8b4.size;
  }

  if(var_c6961af56721e8db > 0) {
    println("<dev string:x24>" + var_c6961af56721e8db + "<dev string:x43>" + level.var_7c15bf56925abe38.size + "<dev string:x59>");
    return;
  }

  println("<dev string:x63>");
}

function private function_9bfdf7bf0f1396c1(var_d7547f8a080a1548) {
  var_e246c8bfbfecdd0e = [];
  var_e2d7cf7ac97dc3ce = 0;

  foreach(var_94ce4db089b0bfc9 in var_d7547f8a080a1548) {
    var_bb6ee18d57d5a737 = var_94ce4db089b0bfc9.groupid;
    var_bb6ee18d57d5a737 = int(strtok(var_bb6ee18d57d5a737, "_")[1]);

    if(!var_bb6ee18d57d5a737) {
      println("<dev string:xc9>" + var_94ce4db089b0bfc9.groupid + "<dev string:x103>" + var_94ce4db089b0bfc9.origin);
      continue;
    }

    if(!var_e246c8bfbfecdd0e[var_bb6ee18d57d5a737]) {
      var_e246c8bfbfecdd0e[var_bb6ee18d57d5a737] = [];
    }

    var_e246c8bfbfecdd0e[var_bb6ee18d57d5a737][var_e246c8bfbfecdd0e[var_bb6ee18d57d5a737].size] = var_94ce4db089b0bfc9;
    var_e2d7cf7ac97dc3ce = max(var_e2d7cf7ac97dc3ce, var_bb6ee18d57d5a737);
  }

  var_930020ab7713c8b4 = [];

  for(var_bb6ee18d57d5a737 = 1; var_bb6ee18d57d5a737 <= var_e2d7cf7ac97dc3ce; var_bb6ee18d57d5a737++) {
    if(var_e246c8bfbfecdd0e[var_bb6ee18d57d5a737]) {
      var_930020ab7713c8b4[var_930020ab7713c8b4.size] = var_e246c8bfbfecdd0e[var_bb6ee18d57d5a737];
    }
  }

  return var_930020ab7713c8b4;
}

function private function_6a560353b541eef1(var_483c905ac910b096) {
  var_930020ab7713c8b4 = level.var_7c15bf56925abe38[var_483c905ac910b096];

  if(!var_930020ab7713c8b4) {
    return [];
  }

  return var_930020ab7713c8b4;
}

function function_3f9c13f46df1f303(taskid, params) {
  assert(isalive(self) && isai(self));

  if(!isalive(self) || !isai(self)) {
    return anim.failure;
  }

  if(zombie_stun::is_stunned()) {
    return anim.failure;
  }

  if(!getdvarint(@ "hash_39dc9763981a8d6c", self.var_93443979802798ca)) {
    return anim.failure;
  }

  if(!namespace_16f48c3a2853bf83::function_56db8ae62fa6ec66(2)) {
    return anim.failure;
  }

  if(namespace_f8b8d50b63bcec41::function_36394163e6e2ab8d()) {
    return anim.running;
  }

  if(!function_f0d74d5b3f8df4b8()) {
    return anim.failure;
  }

  if(!isalive(self.enemy) && !self getaiblackboarddynamic("no_enemies_detected")) {
    return anim.failure;
  }

  if(self.var_caa78a711562a0f1) {
    return anim.failure;
  }

  namespace_f8b8d50b63bcec41::function_623484f9e2ef43f6();
  return anim.success;
}

function function_1e8ea900b7d3d48f() {
  return self.var_eb9512e8109a7a12;
}

function function_7522313fe70458eb(start_pos, end_pos, var_7f34180df115288) {
  if(self.var_caa78a711562a0f1) {
    return;
  }

  seg = (end_pos[0] - start_pos[0], end_pos[1] - start_pos[1], 0);
  var_4cd2d009f6bafeeb = length(seg);

  if(var_4cd2d009f6bafeeb <= 0) {
    return;
  }

  var_d8d09c09a1b6909b = vectorNormalize(seg);

  if(function_a621dc93b2fa8228()) {
    function_409800e23a68edf8(start_pos, end_pos, var_d8d09c09a1b6909b, var_4cd2d009f6bafeeb, var_7f34180df115288);
  }

  foreach(stinger in self.summon_stingers) {
    if(!isalive(stinger)) {
      continue;
    }

    var_93c7485a00cfef76 = (stinger.origin[0] - start_pos[0], stinger.origin[1] - start_pos[1], 0);
    var_2a6ca29508e47777 = vectordot(var_93c7485a00cfef76, var_d8d09c09a1b6909b);

    if(var_2a6ca29508e47777 < 0 || var_2a6ca29508e47777 > var_4cd2d009f6bafeeb) {
      if(function_a621dc93b2fa8228()) {
        print3d(stinger.origin + (0, 0, 40), "<dev string:x109>" + int(var_2a6ca29508e47777) + "<dev string:x110>", (1, 0, 0));
      }

      continue;
    }

    var_8b69ebbd466a77c7 = length(var_93c7485a00cfef76 - var_d8d09c09a1b6909b * var_2a6ca29508e47777);

    if(var_8b69ebbd466a77c7 > var_7f34180df115288) {
      if(function_a621dc93b2fa8228()) {
        print3d(stinger.origin + (0, 0, 40), "<dev string:x120>" + int(var_8b69ebbd466a77c7) + "<dev string:x126>" + int(var_7f34180df115288) + "<dev string:x137>", (1, 0.5, 0));
      }

      continue;
    }

    stinger.var_30b5e6fc9ca7628e = 1;
    stinger zombie_weyward_stinger::function_3da53aa581367f79();

    if(function_a621dc93b2fa8228()) {
      sphere(stinger.origin, 20, (0, 1, 0), 0, 1000);
      print3d(stinger.origin + (0, 0, 40), "<dev string:x139>" + int(var_2a6ca29508e47777) + "<dev string:x14c>" + int(var_8b69ebbd466a77c7) + "<dev string:x137>", (0, 1, 0));
    }
  }
}

function private function_409800e23a68edf8(start_pos, end_pos, var_d8d09c09a1b6909b, var_4cd2d009f6bafeeb, var_7f34180df115288) {
  var_5d80ac5022be9fff = (var_d8d09c09a1b6909b[1] * -1, var_d8d09c09a1b6909b[0], 0);
  var_4f853fcbcf44e4ca = start_pos + var_5d80ac5022be9fff * var_7f34180df115288;
  var_2a40e0063f47037 = start_pos - var_5d80ac5022be9fff * var_7f34180df115288;
  var_49ee481c7e0e1aa1 = end_pos + var_5d80ac5022be9fff * var_7f34180df115288;
  end_right = end_pos - var_5d80ac5022be9fff * var_7f34180df115288;
  line(start_pos, end_pos, (1, 1, 0), 1, 0, 1000);
  line(var_4f853fcbcf44e4ca, var_49ee481c7e0e1aa1, (1, 0.5, 0), 1, 0, 1000);
  line(var_2a40e0063f47037, end_right, (1, 0.5, 0), 1, 0, 1000);
  line(var_4f853fcbcf44e4ca, var_2a40e0063f47037, (1, 0.5, 0), 1, 0, 1000);
  line(var_49ee481c7e0e1aa1, end_right, (1, 0.5, 0), 1, 0, 1000);
  var_b1074c004b513429 = (start_pos + end_pos) * 0.5;
  print3d(var_b1074c004b513429 + (0, 0, 20), "<dev string:x153>" + int(var_4cd2d009f6bafeeb) + "<dev string:x166>" + int(var_7f34180df115288) + "<dev string:x137>", (1, 1, 0));
}

function function_7a2184f90f6cd2aa() {
  if(function_a2f36b31ab851b8b()) {
    function_7bfb468e97fae75f();
    return;
  }

  var_e2da6d8175c7829a = getdvarint(@ "hash_3c3ba4efc542cb40", self.var_cfd675b386613abe);
  var_389c73dfbab4500a = getdvarfloat(@ "hash_af5238193585d48", self.var_418a3f95b6ab7c2);
  var_b1ac6b8c12a5ac75 = getdvarfloat(@ "hash_ccea94395aebb6bb", self.var_541fc4c17e2c260d);
  players = [];

  foreach(player in level.players) {
    if(isalive(player)) {
      players[players.size] = player;
    }
  }

  if(!players.size) {
    return;
  }

  var_679bf6a58c8c4384 = min(players.size, var_e2da6d8175c7829a);
  var_955cd68754130d70 = var_e2da6d8175c7829a - var_679bf6a58c8c4384;

  for(i = 0; i < var_679bf6a58c8c4384; i++) {
    player = players[i];
    forward = anglesToForward(player.angles);
    target_pos = player.origin + forward * var_389c73dfbab4500a;
    var_56ef6b553eeebefd = navtrace(player.origin, target_pos, self, 1);
    spawn_pos = var_56ef6b553eeebefd["position"];
    thread function_e4be1745930701e4(spawn_pos, vectortoangles(player.origin - spawn_pos), 1);
  }

  if(var_955cd68754130d70 > 0) {
    angle_step = 360 / var_955cd68754130d70;

    for(var_86500bb24da7601f = 0; var_86500bb24da7601f < var_955cd68754130d70; var_86500bb24da7601f++) {
      player = players[var_86500bb24da7601f % players.size];
      angle = angle_step * var_86500bb24da7601f;
      target_pos = player.origin + (cos(angle) * var_b1ac6b8c12a5ac75, sin(angle) * var_b1ac6b8c12a5ac75, 0);
      var_56ef6b553eeebefd = navtrace(player.origin, target_pos, self, 1);
      spawn_pos = var_56ef6b553eeebefd["position"];
      thread function_e4be1745930701e4(spawn_pos, vectortoangles(player.origin - spawn_pos), 1);
      waitframe();
    }
  }
}

function private function_a2f36b31ab851b8b() {
  if(!getdvarint(@ "hash_2242dba082fac317", self.var_fbd12e414c61609d)) {
    return false;
  }

  var_abbebdb114e4f57f = namespace_16f48c3a2853bf83::function_151f9dddd355a61c();
  return function_6a560353b541eef1(var_abbebdb114e4f57f).size > 0;
}

function private function_2f927ee429d6877f(origin) {
  nearest = undefined;
  var_dcf723e663daece2 = undefined;

  foreach(player in level.players) {
    if(!isalive(player)) {
      continue;
    }

    dist_sq = distancesquared(origin, player.origin);

    if(!isDefined(nearest) || dist_sq < var_dcf723e663daece2) {
      nearest = player;
      var_dcf723e663daece2 = dist_sq;
    }
  }

  return nearest;
}

function private function_3cace6628fd3ac43() {
  foreach(stinger in self.summon_stingers) {
    if(isalive(stinger)) {
      stinger kill(self.origin, self);
    }
  }

  self.summon_stingers = [];
}

function private function_7bfb468e97fae75f() {
  var_abbebdb114e4f57f = namespace_16f48c3a2853bf83::function_151f9dddd355a61c();
  var_930020ab7713c8b4 = function_6a560353b541eef1(var_abbebdb114e4f57f);

  if(!var_930020ab7713c8b4.size) {
    return;
  }

  function_3cace6628fd3ac43();
  var_be2c380a1a7ab094 = self.var_d8a2716437e66cda[var_abbebdb114e4f57f];
  var_2a82c106c0dad20f = function_5fb3b04df6896dde(var_930020ab7713c8b4.size, var_be2c380a1a7ab094);
  var_9d8c42d5e635637d = var_930020ab7713c8b4[var_2a82c106c0dad20f];
  var_9d8c42d5e635637d = function_dac7b0f94d063de0(var_9d8c42d5e635637d, var_abbebdb114e4f57f);
  self.var_c0e8b84193f6520a = var_9d8c42d5e635637d.size;
  var_d2dea1eb5c269d79 = getdvarfloat(@ "hash_326fcdcf6cc48c7", self.var_93e663c6b828adf1);

  foreach(var_94ce4db089b0bfc9 in var_9d8c42d5e635637d) {
    var_b2d3fdd84b0be01c = function_2f927ee429d6877f(var_94ce4db089b0bfc9.origin);

    if(var_b2d3fdd84b0be01c) {
      var_a25c34876e5bb299 = var_b2d3fdd84b0be01c.origin - var_94ce4db089b0bfc9.origin;
      spawn_angles = vectortoangles(var_a25c34876e5bb299);
    } else {
      spawn_angles = (0, 0, 0);
    }

    thread function_e4be1745930701e4(var_94ce4db089b0bfc9.origin, spawn_angles);
    wait var_d2dea1eb5c269d79;
  }

  self.var_d8a2716437e66cda[var_abbebdb114e4f57f] = var_2a82c106c0dad20f;
  thread namespace_16f48c3a2853bf83::function_d80fa2e6b8d59763(self.var_496ad46884d3a847, self.var_4493c9d11fb7a3ea);

  if(function_a621dc93b2fa8228()) {
    println("<dev string:x173>" + var_abbebdb114e4f57f + "<dev string:x192>" + var_2a82c106c0dad20f + 1 + "<dev string:x1a4>" + var_930020ab7713c8b4.size + "<dev string:x1a6>" + var_9d8c42d5e635637d.size + "<dev string:x1a9>");
  }
}

function private function_dac7b0f94d063de0(var_9d8c42d5e635637d, var_483c905ac910b096) {
  var_380fedea4a2e86cc = self.var_2ae118be4ccb86b3[var_483c905ac910b096];

  if(!var_380fedea4a2e86cc) {
    return var_9d8c42d5e635637d;
  }

  var_bb6ee18d57d5a737 = int(strtok(var_9d8c42d5e635637d[0].groupid, "_")[1]);
  var_b7ca951aca058a77 = var_380fedea4a2e86cc[var_bb6ee18d57d5a737];

  if(!var_b7ca951aca058a77) {
    return var_9d8c42d5e635637d;
  }

  var_801842f3ae912c70 = var_b7ca951aca058a77;

  if(level.players.size > 1) {
    var_801842f3ae912c70 += function_f20c6bdf3454bfab(var_483c905ac910b096);
  }

  var_801842f3ae912c70 = clamp(var_801842f3ae912c70, 1, var_9d8c42d5e635637d.size);

  if(function_a621dc93b2fa8228()) {
    println("<dev string:x173>" + var_483c905ac910b096 + "<dev string:x1b4>" + var_bb6ee18d57d5a737 + "<dev string:x1be>" + var_801842f3ae912c70 + "<dev string:x1a4>" + var_9d8c42d5e635637d.size + "<dev string:x1c6>" + var_b7ca951aca058a77 + "<dev string:x1d7>" + level.players.size + "<dev string:x1da>");
  }

  if(var_801842f3ae912c70 >= var_9d8c42d5e635637d.size) {
    return var_9d8c42d5e635637d;
  }

  return utility::array_random_slice(var_9d8c42d5e635637d, var_801842f3ae912c70);
}

function private function_f20c6bdf3454bfab(var_483c905ac910b096) {
  var_ad0aaa2860c82610 = self.var_28d8aba3737a394f[var_483c905ac910b096];

  switch (var_483c905ac910b096) {
    case 2:
      return getdvarint(@ "hash_7bca50cbe7c7685e", var_ad0aaa2860c82610);
    case 3:
      return getdvarint(@ "hash_c26efe1faf1611fd", var_ad0aaa2860c82610);
  }

  return var_ad0aaa2860c82610;
}

function private function_5fb3b04df6896dde(count, last_index) {
  if(count <= 1) {
    return 0;
  }

  if(!isDefined(last_index)) {
    return randomint(count);
  }

  index = randomint(count - 1);

  if(index >= last_index) {
    index++;
  }

  return index;
}

function private function_f0d74d5b3f8df4b8() {
  cooldown = getdvarfloat(@ "hash_1b27a9a261968733", self.var_3f2ee90341525229) * 1000;
  current_time = gettime();

  if(self.var_df5ab04f8f7f36d3 > 0) {
    var_cc8f8e7d2ce57f7 = current_time - self.var_df5ab04f8f7f36d3;

    if(var_cc8f8e7d2ce57f7 < cooldown) {
      return false;
    }
  }

  return true;
}

function private function_7dc10cb20f83f1ba() {
  self endon(#"death");
  self endon(#"hash_85d1febbf9d105aa");

  while(true) {
    function_2fd9a4cfa0746cac();
    wait 0.5;
  }
}

function private function_2fd9a4cfa0746cac() {
  if(!self.var_c0e8b84193f6520a) {
    self.var_eb9512e8109a7a12 = 0;
    return;
  }

  alive_count = 0;

  foreach(stinger in self.summon_stingers) {
    if(isalive(stinger)) {
      alive_count++;
    }
  }

  self.var_eb9512e8109a7a12 = alive_count / self.var_c0e8b84193f6520a;
}

function private function_43b62d71e174c50d(params) {
  function_6a1df65d2e6cf5e5();
}

function private function_6a1df65d2e6cf5e5() {
  if(namespace_16f48c3a2853bf83::function_56db8ae62fa6ec66(2) && function_a2f36b31ab851b8b()) {
    function_5785a58eb8e085c5();
    return;
  }

  function_1b97114026d7abcd();
}

function private function_5785a58eb8e085c5() {
  if(self.var_ec3ea362b0eab751) {
    return;
  }

  self.var_ec3ea362b0eab751 = 1;
  thread function_7dc10cb20f83f1ba();
}

function private function_1b97114026d7abcd() {
  if(self.var_ec3ea362b0eab751) {
    self.var_ec3ea362b0eab751 = 0;
    self notify(#"hash_85d1febbf9d105aa");
  }

  self.var_eb9512e8109a7a12 = 0;
}

function private function_3f683d754f9e75f() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_d0a385db552abd80");
    thread function_122dfe59ff85d94b();
  }
}

function private function_122dfe59ff85d94b() {
  self endon(#"death");
  self endon(#"hash_69f4cec9815777f0");
  self.var_df5ab04f8f7f36d3 = gettime();

  if(function_a2f36b31ab851b8b()) {
    function_7bfb468e97fae75f();
    return;
  }

  var_d2dea1eb5c269d79 = getdvarfloat(@ "hash_326fcdcf6cc48c7", self.var_93e663c6b828adf1);
  var_389c73dfbab4500a = getdvarfloat(@ "hash_af5238193585d48", self.var_418a3f95b6ab7c2);
  enemies = self function_f017e352a29a57a1(self.origin, 2600, 1);

  foreach(enemy in enemies) {
    if(!isPlayer(enemy) || !isalive(enemy)) {
      continue;
    }

    forward = anglesToForward(enemy.angles);
    target_pos = enemy.origin + forward * var_389c73dfbab4500a;
    var_56ef6b553eeebefd = navtrace(enemy.origin, target_pos, self, 1);
    spawn_pos = var_56ef6b553eeebefd["position"];
    var_a25c34876e5bb299 = enemy.origin - spawn_pos;
    spawn_angles = vectortoangles(var_a25c34876e5bb299);
    thread function_e4be1745930701e4(spawn_pos, spawn_angles);
    wait var_d2dea1eb5c269d79;
  }

  if(function_a621dc93b2fa8228()) {
    println("<dev string:x1e4>" + self.summon_stingers.size);
  }
}

function private function_e4be1745930701e4(spawn_pos, spawn_angles, force_spawn = 0) {
  self endon(#"death");
  function_f35bd98f93d019dc();

  if(self.var_caa78a711562a0f1) {
    return;
  }

  var_8c3c2a0e8091bbe9 = spawn_pos;

  var_467c345fcf636212 = force_spawn ? 8 : 0;
  spawn_pos = function_de1d7d9de11f3490(spawn_pos, 100, var_467c345fcf636212);

  if(!spawn_pos) {
    if(function_a621dc93b2fa8228()) {
      println("<dev string:x217>" + var_8c3c2a0e8091bbe9);
    }

    return;
  }

  var_e2da6d8175c7829a = getdvarint(@ "hash_3c3ba4efc542cb40", self.var_cfd675b386613abe);

  if(self.summon_stingers.size >= var_e2da6d8175c7829a) {
    function_834fd81d9634b579();
  }

  stinger = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(function_b3988325430ce242("zombie_weyward_stinger"), spawn_pos, spawn_angles, self.team);

  while(!stinger) {
    zombies = arrayrandomize(getaiarray("team_two_hundred"));

    foreach(zombie in zombies) {
      if(!isalive(zombie) || issubstr(zombie.subclass, "zombie_weyward") || issubstr(zombie.subclass, "zombie_wither") || issubstr(zombie.subclass, "hvt")) {
        continue;
      }

      zombie.nocorpse = 1;
      zombie kill();
      waitframe();
      waitframe();
      break;
    }

    stinger = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(function_b3988325430ce242("zombie_weyward_stinger"), spawn_pos, spawn_angles, self.team);

    if(stinger) {
      break;
    }

    waitframe();
  }

  stinger.var_99ecd27334f0c7c0 = self;
  stinger.var_e55e1a37f9259e38 = gettime();

  if(self.var_6c1ca72eccc8b67c) {
    stinger.empowered = 1;
    stinger utility::function_7c10ea82c1e305b8("empowered", "on");
  }

  self.var_11e27b50f16bf174 = length(stinger getboundshalfsize()) * 2;
  callback::callback("on_summoned_by_weyward", {
    #ent: stinger
  });
  stinger thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("spawn", "spawn_end");
  self.summon_stingers[self.summon_stingers.size] = stinger;
  thread function_624910e906846241(stinger);

  if(function_a621dc93b2fa8228()) {
    println("<dev string:x24b>" + spawn_pos + "<dev string:x269>" + self.summon_stingers.size);
  }
}

function private function_de1d7d9de11f3490(origin, Check_Distance, var_e13fc4947150102f) {
  candidates = [origin];

  if(var_e13fc4947150102f > 0) {
    angle_step = 360 / var_e13fc4947150102f;

    for(var_9d3948a6379e4780 = 0; var_9d3948a6379e4780 < var_e13fc4947150102f; var_9d3948a6379e4780++) {
      angle = angle_step * var_9d3948a6379e4780;
      target = origin + (cos(angle) * Check_Distance * 2, sin(angle) * Check_Distance * 2, 0);
      candidates[candidates.size] = target;
    }
  }

  var_7f3e5b16f690ab2d = Check_Distance * Check_Distance;

  foreach(candidate in candidates) {
    var_47eccd92df030313 = 0;

    foreach(stinger in self.summon_stingers) {
      if(isalive(stinger)) {
        var_56ef6b553eeebefd = navtrace(origin, candidate, self, 1);
        target = var_56ef6b553eeebefd["position"];

        if(target && distancesquared(target, stinger.origin) < var_7f3e5b16f690ab2d) {
          var_47eccd92df030313 = 1;
          break;
        }
      }
    }

    if(!var_47eccd92df030313) {
      return candidate;
    }
  }
}

function private function_834fd81d9634b579() {
  if(self.summon_stingers.size == 0) {
    return;
  }

  oldest = self.summon_stingers[0];

  if(isalive(oldest)) {
    oldest.forceannihilate = 1;
    oldest kill(self.origin, self);
  }

  remaining = [];

  for(i = 1; i < self.summon_stingers.size; i++) {
    remaining[remaining.size] = self.summon_stingers[i];
  }

  self.summon_stingers = remaining;
}

function private function_f35bd98f93d019dc() {
  var_484f78d31c9f57df = [];

  foreach(stinger in self.summon_stingers) {
    if(isalive(stinger)) {
      var_484f78d31c9f57df[var_484f78d31c9f57df.size] = stinger;
    }
  }

  self.summon_stingers = var_484f78d31c9f57df;
}

function private function_624910e906846241(stinger) {
  self endon(#"death");
  stinger waittill(#"death");
  function_f35bd98f93d019dc();

  if(function_a621dc93b2fa8228()) {
    println("<dev string:x273>" + self.summon_stingers.size);
  }
}

function private function_2b54c4befaefb179() {
  self waittill(#"death");

  foreach(stinger in self.summon_stingers) {
    if(isalive(stinger)) {
      stinger.forceannihilate = 1;
      stinger kill(self.origin, self);
    }
  }

  self.summon_stingers = [];
}

function private function_c3c055594b5012e7() {
  devgui::function_9082edeb5db93280("<dev string:x29f>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2c7>", "<dev string:x2dd>", &function_239d141474886351);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2fb>", "<dev string:x30d>", &function_682ca4fd8641ca78);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x329>", "<dev string:x33f>", &function_8e3e64175c454fd1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x35b>", "<dev string:x36f>", &function_22cddab0d6e3f254);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x38b>", "<dev string:x39f>", &function_237db269b94f1048);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3bb>", "<dev string:x3ce>", &function_b79f8c93b5fb7a34);
  devgui::function_77df7fe7dd273e10();
}

function private function_239d141474886351(params) {
  var_e6691189e2b9db57 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x3e0>");

  if(isDefined(var_e6691189e2b9db57)) {
    var_e6691189e2b9db57 notify(#"summon_stingers");
  }
}

function private function_682ca4fd8641ca78(params) {
  var_e6691189e2b9db57 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x3e0>");

  if(isDefined(var_e6691189e2b9db57)) {
    foreach(stinger in var_e6691189e2b9db57.summon_stingers) {
      if(isalive(stinger)) {
        stinger.forceannihilate = 1;
        stinger kill(var_e6691189e2b9db57.origin, var_e6691189e2b9db57);
      }
    }

    var_e6691189e2b9db57.summon_stingers = [];
  }
}

function private function_8e3e64175c454fd1(params) {
  devgui::function_3f8a26ec96988e80("<dev string:x3ef>", @ "hash_508858307b737fc6");
}

function private function_22cddab0d6e3f254(params) {
  devgui::function_3f8a26ec96988e80("<dev string:x40c>", @ "hash_2242dba082fac317");
}

function private function_237db269b94f1048(params) {
  var_e6691189e2b9db57 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x3e0>");

  if(isDefined(var_e6691189e2b9db57)) {
    var_e6691189e2b9db57 thread function_7bfb468e97fae75f();
  }
}

function private function_a621dc93b2fa8228() {
  return getdvarint(@ "hash_508858307b737fc6", 0) > 0;
}

function private function_b79f8c93b5fb7a34() {
  var_e6691189e2b9db57 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x3e0>");

  if(isDefined(var_e6691189e2b9db57)) {
    origin = devgui::function_97024c0a6d1256a6();
    var_e6691189e2b9db57 thread function_e4be1745930701e4(origin, (0, 0, 0), 1);
  }
}

# /