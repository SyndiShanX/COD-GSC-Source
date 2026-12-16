/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4b0b02a5f9b44291.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\br\gametypes\br_gametypes.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\omnvar_utility;
#using scripts\common\script;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\mp\flags;

#namespace namespace_17bcb510e821ce46;

function private autoexec __init__system__() {
  system::register(#"hash_f350bb5a75f56165", undefined, undefined, &post_main);
}

function private post_main() {
  utility::flag_wait("br_init");

  if(utility::function_1e6de0f4874e10be(level.mapinfobundle.var_6039e370b22ffb23)) {
    println("<dev string:x24>" + "<dev string:x2f>" + level.mapinfobundle.mapname + "<dev string:x50>");
    br_gametypes::disablefeature(#"heatmapradar");
    return;
  }

  var_2b71e6aa095c958b = getdvarint(@ "hash_92d7eaf2f69edd5d", 15);
  var_ee96e7449d738bde = getdvarint(@ "hash_74843417c94687ce", 4);
  level.var_17bcb510e821ce46 = {
    #var_215b477efa2fb666: [], #var_4c50d2ec45f2389b: [], #var_cce8be4e3fa89372: throttle::throttle_initialize("heatmap_radar_send_value", var_ee96e7449d738bde), #var_a4c0428fdf195d73: throttle::throttle_initialize("heatmap_radar_player_count", var_2b71e6aa095c958b)
  };
  function_2bf9bb46c9b06cd2();

  if(br_gametypes::isfeaturedisabled(#"heatmapradar")) {
    return;
  }

  function_e99cc11b2261fbed();
  callback::add(#"game_ended", &on_game_ended);
  callback::add(#"player_disconnect", &on_player_disconnect);

  if(getdvarint(@ "hash_76aeafb4df0ec162", 0)) {
    thread function_23a5a633e309f4a5();
  }

  debug_init();
}

function private function_e99cc11b2261fbed() {
  level.var_17bcb510e821ce46.minx = min(level.mapcorners[0].origin[0], level.mapcorners[1].origin[0]);
  level.var_17bcb510e821ce46.maxx = max(level.mapcorners[0].origin[0], level.mapcorners[1].origin[0]);
  level.var_17bcb510e821ce46.miny = min(level.mapcorners[0].origin[1], level.mapcorners[1].origin[1]);
  level.var_17bcb510e821ce46.maxy = max(level.mapcorners[0].origin[1], level.mapcorners[1].origin[1]);
  level.var_17bcb510e821ce46.var_c7cae9d76aa51087 = (level.var_17bcb510e821ce46.maxx - level.var_17bcb510e821ce46.minx) / 10;
  level.var_17bcb510e821ce46.var_6a271e91ce44e04a = (level.var_17bcb510e821ce46.maxy - level.var_17bcb510e821ce46.miny) / 10;
  level.var_17bcb510e821ce46.var_b68b74a75282d22f = getdvarint(@ "hash_351f56f1fb38e3de", 0);
}

function private function_2bf9bb46c9b06cd2() {
  var_26ebfb2db36a774d = function_568f797e7642c672("heatmapradar", level.mapinfobundle.var_6039e370b22ffb23);
  level.var_17bcb510e821ce46.var_dd72fd2d06c2908a = [];

  if(!var_26ebfb2db36a774d) {
    script::demoforcesre("[HEATMAP] " + "No 'heatmapradar' asset found. Can't calculate heat levels.");
    br_gametypes::disablefeature(#"heatmapradar");
    return;
  }

  foreach(heatlevel in var_26ebfb2db36a774d.var_74c5c04137428737) {
    var_f280d262e4b105e1 = {
      #color: heatlevel.var_2dc7e25afbee8cdf, #threshold: heatlevel.var_4da51d31448bc102, #var_9953f03f2db65162: function_91361173f24bc49a(heatlevel.heatlevel), #heatlevel: heatlevel.heatlevel
    };
    level.var_17bcb510e821ce46.var_dd72fd2d06c2908a[var_f280d262e4b105e1.var_9953f03f2db65162] = var_f280d262e4b105e1;
  }

  br_gametypes::enablefeature(#"heatmapradar");
}

function private function_91361173f24bc49a(var_ca61760747964ee6) {
  switch (var_ca61760747964ee6) {
    case #"none":
      return 0;
    case #"low":
      return 1;
    case #"medium":
      return 2;
    case #"high":
      return 3;
    default:
      return -1;
  }
}

function private function_eb5996ab76c480ac(playerscount = 0) {
  var_dd72fd2d06c2908a = level.var_17bcb510e821ce46.var_dd72fd2d06c2908a;

  for(i = var_dd72fd2d06c2908a.size - 1; i >= 0; i--) {
    if(playerscount >= var_dd72fd2d06c2908a[i].threshold) {
      return i;
    }
  }

  assertmsg("<dev string:x24>" + "<dev string:x73>" + playerscount);
  return 0;
}

function private function_87e9ec257e37b676(player, usecache = 0) {
  if(usecache) {
    return level.var_17bcb510e821ce46.var_4c50d2ec45f2389b[player.clientid];
  }

  if(!player::isreallyalive(player) || player br_public::isplayerinorgoingtogulag()) {
    index = undefined;
  } else {
    playerorigin = player.origin;
    var_55e3a4521f2cd1c5 = int((playerorigin[0] - level.var_17bcb510e821ce46.minx) / level.var_17bcb510e821ce46.var_c7cae9d76aa51087);
    var_717749b47f47f949 = int((level.var_17bcb510e821ce46.maxy - playerorigin[1]) / level.var_17bcb510e821ce46.var_6a271e91ce44e04a);
    index = var_717749b47f47f949 * 10 + var_55e3a4521f2cd1c5;
  }

  level.var_17bcb510e821ce46.var_4c50d2ec45f2389b[player.clientid] = index;
  return index;
}

function function_7f9653b9fb6c7563() {
  if(level.var_17bcb510e821ce46.debug.var_77830616e6f38042) {
    return;
  }

  var_1d67c8a649e17480 = [];

  foreach(player in level.players) {
    var_4c50d2ec45f2389b = function_87e9ec257e37b676(player);

    if(!isDefined(var_4c50d2ec45f2389b)) {
      continue;
    }

    if(!isDefined(var_1d67c8a649e17480[var_4c50d2ec45f2389b])) {
      var_1d67c8a649e17480[var_4c50d2ec45f2389b] = 0;
    }

    var_1d67c8a649e17480[var_4c50d2ec45f2389b] += 1;
    throttle::throttle_wait_in_queue(level.var_17bcb510e821ce46.var_a4c0428fdf195d73, self);
  }

  level.var_17bcb510e821ce46.var_1d67c8a649e17480 = var_1d67c8a649e17480;
  return var_1d67c8a649e17480;
}

function private function_a28887b2b498c7a9(player) {
  var_1d67c8a649e17480 = level.var_17bcb510e821ce46.var_1d67c8a649e17480;

  if(!var_1d67c8a649e17480 || var_1d67c8a649e17480.size == 0) {
    assertmsg("<dev string:x24>" + "<dev string:x9a>");
    return [];
  }

  var_17dbe35c7643ce9a = !level.var_17bcb510e821ce46.var_b68b74a75282d22f && !level.var_17bcb510e821ce46.debug.var_77830616e6f38042;

  if(var_17dbe35c7643ce9a) {
    var_1d67c8a649e17480 = arraycopy(var_1d67c8a649e17480);

    foreach(teammate in teams::getteamdata(player.team, "players")) {
      var_1f80e586a6a6d6c0 = function_87e9ec257e37b676(teammate, 1);

      if(!(isDefined(var_1f80e586a6a6d6c0) && isDefined(var_1d67c8a649e17480[var_1f80e586a6a6d6c0]))) {
        continue;
      }

      assert(var_1d67c8a649e17480[var_1f80e586a6a6d6c0] > 0);
      var_1d67c8a649e17480[var_1f80e586a6a6d6c0] -= 1;
    }
  }

  var_f0447658b4a74d35 = [];

  for(i = 0; i < 100; i++) {
    var_f0447658b4a74d35[i] = function_eb5996ab76c480ac(var_1d67c8a649e17480[i]);
  }

  return var_f0447658b4a74d35;
}

function function_42cfd66ef29d2b0b(player, timeout) {
  if(br_gametypes::isfeaturedisabled(#"heatmapradar")) {
    assertmsg("<dev string:xd0>");
    return;
  }

  level endon(#"game_ended");
  player endon(#"disconnect");
  player function_35031d9b290ddfc1();

  if(timeout > 0) {
    player utility::waittill_any_timeout(timeout, "death");
  } else {
    player waittill(#"death");
  }

  if(!isDefined(player)) {
    return;
  }

  player function_1316a52efc290b9e();
}

function function_c7604d2fe1e5fb53(var_d33a7950f83061ce) {
  if(br_gametypes::isfeaturedisabled(#"heatmapradar")) {
    assertmsg("<dev string:xd0>");
    return;
  }

  foreach(player in level.players) {
    if(!player function_99a884c31446d940()) {
      continue;
    }

    player function_1316a52efc290b9e(var_d33a7950f83061ce);
  }
}

function private function_247dd2fef0139b98() {
  if(br_gametypes::isfeaturedisabled(#"heatmapradar")) {
    assertmsg("<dev string:xd0>");
    return;
  }

  foreach(player in level.players) {
    if(!player function_99a884c31446d940()) {
      continue;
    }

    player function_35031d9b290ddfc1();
  }
}

function function_a45e030c43a4821() {
  foreach(team in level.activeteams) {
    teamplayers = teams::getteamdata(team, "players");

    foreach(player in teamplayers) {
      player function_e92a943e2352c335();
    }

    throttle::throttle_wait_in_queue(level.var_17bcb510e821ce46.var_cce8be4e3fa89372, self);
  }

  self notify(#"hash_d5b90ee96fa2305e");
}

function private function_e92a943e2352c335() {
  team = level.var_17bcb510e821ce46.var_b68b74a75282d22f ? "global" : self.team;
  var_984dae912be84fcc = level.var_17bcb510e821ce46.var_215b477efa2fb666[team];

  if(!var_984dae912be84fcc) {
    var_f0447658b4a74d35 = function_a28887b2b498c7a9(self);
    var_2a79e7dd5ac6b1c = 0;
    var_da7a793cccc9ab9a = 0;

    for(i = 0; i < var_f0447658b4a74d35.size; i++) {
      if(!isDefined(var_984dae912be84fcc[var_2a79e7dd5ac6b1c])) {
        var_984dae912be84fcc[var_2a79e7dd5ac6b1c] = 0;
      }

      var_984dae912be84fcc[var_2a79e7dd5ac6b1c] |= (var_f0447658b4a74d35[i] & 3) << var_da7a793cccc9ab9a;
      var_da7a793cccc9ab9a += 2;

      if(var_da7a793cccc9ab9a == 32) {
        var_da7a793cccc9ab9a = 0;
        var_2a79e7dd5ac6b1c++;
      }
    }

    level.var_17bcb510e821ce46.var_215b477efa2fb666[team] = var_984dae912be84fcc;
  }

  assert(var_984dae912be84fcc.size == 7);

  for(i = 0; i < var_984dae912be84fcc.size; i++) {
    omnvar_utility::function_85d5f88af471ac4b("br_heatmap_radar_heat_levels_packed_" + string(i + 1), 0, 32, var_984dae912be84fcc[i]);
  }
}

function function_cf339fc85c7a9b16() {
  level.var_17bcb510e821ce46.var_215b477efa2fb666 = [];
}

function private on_game_ended(params) {
  function_c7604d2fe1e5fb53(1);
}

function private on_player_disconnect(params) {
  self function_1316a52efc290b9e(1);
}

function function_af96b137d5b71cfa() {
  if(level.var_17bcb510e821ce46.var_4e94b83a2d065b10) {
    return;
  }

  thread function_7d56881fb632f225();
}

function private function_7d56881fb632f225() {
  self notify(#"hash_96684797ceb56609");
  self endon(#"hash_96684797ceb56609");

  if(br_gametypes::isfeaturedisabled(#"heatmapradar")) {
    assertmsg("<dev string:xd0>");
    return;
  }

  level endon(#"game_ended");
  level.var_17bcb510e821ce46.var_4e94b83a2d065b10 = 1;

  while(true) {
    starttime = gettime();
    function_cf339fc85c7a9b16();
    function_7f9653b9fb6c7563();
    function_a45e030c43a4821();
    duration = (gettime() - starttime) / 1000;

    if(duration > 5) {
      assertmsg("<dev string:x24>" + "<dev string:x136>" + duration);
      duration = 5;
    }

    wait floor(5 - duration);
  }
}

function function_99a884c31446d940() {
  return player::isreallyalive(self) && !br_public::isplayerinorgoingtogulag() && !isbot(self) && !self isplayerheadless();
}

function private debug_init() {
  level.var_17bcb510e821ce46.debug = {
    #var_b316a825aa3d4d8f: []
  };
  devgui::function_9082edeb5db93280("<dev string:x19a>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1a6>", "<dev string:x1c0>", &function_79bae3f7801719af);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1da>", "<dev string:x207>", &function_317e2b471c0e1d6f);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x222>", "<dev string:x23d>", &function_466097d3e1ca7a3a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x258>", "<dev string:x277>", &function_8ca6bd66a38f8e40, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_79bae3f7801719af() {
  if(br_gametypes::isfeaturedisabled(#"heatmapradar")) {
    assertmsg("<dev string:xd0>");
    return;
  }

  level.var_17bcb510e821ce46.debug.var_21b93337cd359b97 = !level.var_17bcb510e821ce46.debug.var_21b93337cd359b97;

  if(level.var_17bcb510e821ce46.debug.var_21b93337cd359b97) {
    function_af96b137d5b71cfa();
    function_247dd2fef0139b98();
    iprintlnbold("<dev string:x24>" + "<dev string:x29e>");
    return;
  }

  function_c7604d2fe1e5fb53(1);
  iprintlnbold("<dev string:x24>" + "<dev string:x2c4>");
}

function private function_317e2b471c0e1d6f() {
  player = level.players[0];
  InvalidOpCode(0x83, int(player.origin[0]), int(player.origin[1]));
}

function private function_1a2ad3a13f0e2f51(params) {
  player = level.players[0];
  InvalidOpCode(0x83, int(params[0]), int(params[1]));
}

function function_5827120edeb585e6() {
  zonecount = 100;

  if(!isDefined(var_1d67c8a649e17480)) {
    var_1d67c8a649e17480 = [];
  }

  for(i = 0; i < zonecount; i++) {
    var_1d67c8a649e17480[i] = 0;
  }

  var_61978cf6e46a5d72 = 100;
  var_477c82ecfd8f08d9 = 3;

  for(i = 0; i < var_61978cf6e46a5d72; i++) {
    randomangle = (0, randomfloat(360), 0);
    var_e73b1f774267127e = anglesToForward(randomangle);
    var_8cc686012ff8bdd9 = var_e73b1f774267127e * randomfloat(var_477c82ecfd8f08d9);
    centeroffset = 5;
    var_9156559c80090913 = centeroffset + int(floor(var_8cc686012ff8bdd9[0]));
    var_9156549c800906e0 = centeroffset + int(floor(var_8cc686012ff8bdd9[1]));
    index = var_9156559c80090913 + 10 * var_9156549c800906e0;
    index = int(clamp(index, 0, 99));
    var_1d67c8a649e17480[index] += 1;
  }

  level.var_17bcb510e821ce46.var_1d67c8a649e17480 = var_1d67c8a649e17480;
}

function function_466097d3e1ca7a3a() {
  level.var_17bcb510e821ce46.debug.var_77830616e6f38042 = !level.var_17bcb510e821ce46.debug.var_77830616e6f38042;

  if(level.var_17bcb510e821ce46.debug.var_77830616e6f38042) {
    function_5827120edeb585e6();
  } else {
    function_7f9653b9fb6c7563();
  }

  function_cf339fc85c7a9b16();

  foreach(player in level.players) {
    if(!player function_99a884c31446d940()) {
      continue;
    }

    player function_a45e030c43a4821();
    player function_f338d3d650732316();
  }
}

function private function_8ca6bd66a38f8e40() {
  self notify(#"hash_68602aff2b24c93f");
  self endon(#"hash_68602aff2b24c93f");
  level endon(#"game_ended");
  var_1d67c8a649e17480 = function_7f9653b9fb6c7563();
  var_d0feb145578f55b8 = int(ceil(1000 / level.frameduration));
  var_b0cb7105c3c48743 = ["<dev string:x35b>", "<dev string:x35d>", "<dev string:x35f>", "<dev string:x361>", "<dev string:x363>", "<dev string:x365>", "<dev string:x367>", "<dev string:x369>", "<dev string:x36b>", "<dev string:x36d>"];
  var_fb42aed701096bad = ["<dev string:x36f>", "<dev string:x371>", "<dev string:x373>", "<dev string:x375>", "<dev string:x377>", "<dev string:x379>", "<dev string:x37b>", "<dev string:x37d>", "<dev string:x37f>", "<dev string:x381>"];
  var_77c08ec6c5e1303b = (0, 0, 1);
  var_9938f92d5ec736c7 = 45;
  var_270f4c458ccbc479 = 500;
  var_270f4b458ccbc246 = 100;
  printduration = var_d0feb145578f55b8;
  var_dd72fd2d06c2908a = level.var_17bcb510e821ce46.var_dd72fd2d06c2908a;

  while(true) {
    for(i = 0; i < 10; i++) {
      printtoscreen2d(var_270f4c458ccbc479 + i * var_9938f92d5ec736c7, var_270f4b458ccbc246 - var_9938f92d5ec736c7, var_b0cb7105c3c48743[i], var_77c08ec6c5e1303b, 1, printduration);
      printtoscreen2d(var_270f4c458ccbc479 - var_9938f92d5ec736c7, var_270f4b458ccbc246 + i * var_9938f92d5ec736c7, var_fb42aed701096bad[i], var_77c08ec6c5e1303b, 1, printduration);
    }

    var_f0447658b4a74d35 = function_a28887b2b498c7a9(level.players[0]);

    for(k = 0; k < 100; k++) {
      heatlevel = var_f0447658b4a74d35[k];
      var_a8ff38a1ab23f50a = utility::function_c5d9978d36c9459e(var_dd72fd2d06c2908a[heatlevel].color);
      var_440b94c5a9719a61 = (var_a8ff38a1ab23f50a[0], var_a8ff38a1ab23f50a[1], var_a8ff38a1ab23f50a[2]);
      printtoscreen2d(var_270f4c458ccbc479 + k % 10 * var_9938f92d5ec736c7, var_270f4b458ccbc246 + int(k / 10) * var_9938f92d5ec736c7, heatlevel + "<dev string:x383>" + (var_1d67c8a649e17480[k] ?? 0) + "<dev string:x385>", var_440b94c5a9719a61, 1, var_d0feb145578f55b8);
    }

    wait 1;
  }
}

function private function_23a5a633e309f4a5() {
  level endon(#"game_ended");
  flags::function_2f3408423ccc9b2e("<dev string:x388>");
  wait 3;
  function_79bae3f7801719af();
}

# /