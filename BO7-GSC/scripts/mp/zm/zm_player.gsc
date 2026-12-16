/***************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\zm_player.gsc
***************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using script_49e4a4c208f44b76;
#using script_5efe37e054c73937;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\spawnlogic;

#namespace namespace_af5a2e4a7277c1d;

function init_player() {
  utility::registersharedfunc(#"player", #"hash_ab1b6d347d2c1b81", &function_c1440cc102ccf1a8);
  utility::registersharedfunc(#"player", #"hash_bb3e9af3250b07c3", &function_868777c10833a79f);
  level.var_a6f80a315ca414aa = 60;
  level.var_5c1e9fc4f3cf900b = 1;
  level.override_unresolved_collision = &override_unresolved_collision;
  level.var_9c5893f78a9f30e7 = [];
  var_1a77b47d373e0493 = undefined;
  callback::add(#"start_game_ended", &function_69367c58067c7fd9);
  level callback::add(#"player_spawned", &on_player_spawned);
  level callback::add(#"loadout_given", &function_326f7bee23831186);

  level function_4ffe90d92f78c47f();
}

function function_69367c58067c7fd9(params) {
  foreach(player in level.players) {
    if(function_f37cfdf04b932a03(player)) {
      player val::set("end_game", "damage", 0);
      player val::set("end_game", "ignoreme", 1);
      player val::set("end_game", "allow_movement", 0);
      player val::set("end_game", "freezecontrols_allowlook", 1);
    }
  }
}

function function_baf18f11c21f1a20() {
  utility::registersharedfunc(#"player", #"setusingremote", &setusingremote, 0);
  utility::registersharedfunc(#"player", #"clearusingremote", &clearusingremote, 0);
  utility::registersharedfunc(#"zombie", #"hash_c2f3b4bd5b181dd0", &function_ea92f88903bc485);
}

function function_1c077eb1ecd1777e(params) {
  thread function_684f3d4743476115();
  thread function_d60b0ae6d3964c07();
  thread function_6d1c626d2e41db14();
  thread function_27a2c9805cd1844f();
  thread function_748eeaafe8e34798();

  if(!getdvarint(@ "hash_72e4d6b8f8afa03", 0)) {
    thread function_5ee8ecdf3ba623d8();
  }
}

function private override_unresolved_collision(player, var_cd23ffceb48dc4b) {
  thread function_be5837e65aca3c42(player);

  if(player.var_e39ecdb6e8092826 && utility::flag("exfil_start")) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      player[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/cannot_be_used");
    }

    player thread utility::callsharedfunc(#"mutant_injection", #"hash_a5f95a84b4e1bbaf", 1);
  }
}

function private function_be5837e65aca3c42(player) {
  player endon(#"death_or_disconnect");

  if(player utility::ent_flag("unresolved_collision_thread")) {
    return;
  }

  if(getdvarint(@ "hash_9430893cff7c23ff", 1) > 0) {
    return;
  }

  player utility::ent_flag_set("unresolved_collision_thread");
  wait 5;
  var_8bad52bda8a83a96 = 10;
  var_b59792c41768cf75 = 15;
  var_dd9cd6a18756365b = 100;

  while(var_8bad52bda8a83a96 > 0) {
    var_c1d267c4624f01e6 = getclosestpointonnavmesh(player.origin);
    var_48607cfdb87ffbae = distance2dsquared(var_c1d267c4624f01e6, player.origin);

    if(var_48607cfdb87ffbae < squared(var_b59792c41768cf75) && abs(var_c1d267c4624f01e6[2] - player.origin[2]) < var_dd9cd6a18756365b) {
      player utility::ent_flag_clear("unresolved_collision_thread");
      return;
    }

    if(player isnoclip()) {
      player utility::ent_flag_clear("<dev string:x24>");
      return;
    }

    var_8bad52bda8a83a96--;
    wait 1;
  }

  teleport_player(player, undefined, undefined, 0);
  assertmsg("<dev string:x40>" + player.origin + "<dev string:x68>" + player.name);
  player utility::ent_flag_clear("unresolved_collision_thread");
}

function private function_684f3d4743476115() {
  self notify(#"update_is_player_valid");
  self endon(#"update_is_player_valid");
  self endon(#"disconnect");
  self.var_c5841ca9d8c4dcf1 = 0;

  while(isDefined(self)) {
    self.var_c5841ca9d8c4dcf1 = function_f37cfdf04b932a03(self, 1);
    waitframe();
  }
}

function private function_5ee8ecdf3ba623d8() {
  self notify(#"hash_7003123f9865ba0a");
  self endon(#"hash_7003123f9865ba0a");
  self endon(#"disconnect");

  while(true) {
    wait function_dcb0e4a4ac8f1e9f();

    if(getdvarint(@ "hash_72e4d6b8f8afa03", 0)) {
      continue;
    }

    if(level.var_1a7d5de49b6970b1) {
      continue;
    }

    if(!isalive(self) || self.sessionstate == "spectator" || self.sessionstate == "playing_but_spectating" || self function_e7d19d7e4403c48()) {
      continue;
    }

    if(self.var_40ecaafdee9445f1 || val::get("ignore_playable_area_check")) {
      continue;
    }

    if(self isonascender()) {
      continue;
    }

    if(self isswimunderwater()) {
      continue;
    }

    var_651078116d05e097 = -300;
    velocity = self getvelocity();

    if(velocity[2] < var_651078116d05e097) {
      continue;
    }

    if(!function_83f76a6615ec6637() && (!function_eebc26d3ebcc3852() || function_cb6f435613626945()) && !function_8a01a51e9195d1e8()) {
      if(self isufo() || self isnoclip()) {
        continue;
      }

      iprintlnbold("<dev string:x87>" + self.origin);

      if(!self.inlaststand) {
        self playlocalsound(#"hash_b665c93b730ef1fd");
      }

      if(self.maxhealth > 0) {
        n_damage = int(self.maxhealth / 3) + 1;
      } else {
        n_damage = 51;
      }

      if(self.health <= n_damage) {
        self.var_ee4e521e94b41b6a = 1;
        var_ee676fca0a0c2d1a = 1;
      }

      self dodamage(n_damage, self.origin, self, self, undefined, "<explicitweaponnone>", undefined, undefined, 65536);

      if(var_ee676fca0a0c2d1a) {
        self.var_ee4e521e94b41b6a = 0;
        var_ee676fca0a0c2d1a = 0;
      }
    }
  }
}

function private function_dcb0e4a4ac8f1e9f() {
  if(level.var_4a4831f495f1cbfd) {
    return 0.5;
  }

  if(zombie_perks::has_perk("specialty_quickrevive")) {
    return 1;
  }

  return 3;
}

function function_eebc26d3ebcc3852() {
  var_8c4fe62d01999d1e = zone_manager::get_current_zone();
  return isDefined(var_8c4fe62d01999d1e) && var_8c4fe62d01999d1e.is_enabled;
}

function function_8a01a51e9195d1e8() {
  if(!level.var_239f27811d6175db) {
    return false;
  }

  closest_pos = getclosestpointonnavmesh(self.origin + (0, 0, 10));
  var_8c4fe62d01999d1e = zone_manager::function_90e5c3e2272b0130(closest_pos);
  return isDefined(var_8c4fe62d01999d1e) && arraycontains(level.var_239f27811d6175db, var_8c4fe62d01999d1e.script_zone_name);
}

function function_ff714b8751ab0002(noent_volume) {
  level.var_9c5893f78a9f30e7[level.var_9c5893f78a9f30e7.size] = noent_volume;
}

function function_83f76a6615ec6637() {
  var_8f0d33adadef57df = getEntArray("life_brush", #script_noteworthy);
  var_8f0d33adadef57df = arraycombine(var_8f0d33adadef57df, level.var_9c5893f78a9f30e7);

  if(!isDefined(var_8f0d33adadef57df)) {
    return false;
  }

  for(i = 0; i < var_8f0d33adadef57df.size; i++) {
    if(self istouching(var_8f0d33adadef57df[i])) {
      return true;
    }
  }

  return false;
}

function function_cb6f435613626945() {
  var_89700fb0e36609 = getEntArray("kill_brush", #script_noteworthy);
  self.kill_brush = undefined;

  if(!isDefined(var_89700fb0e36609)) {
    return false;
  }

  for(i = 0; i < var_89700fb0e36609.size; i++) {
    if(self istouching(var_89700fb0e36609[i])) {
      self.kill_brush = var_89700fb0e36609[i];
      return true;
    }
  }

  return false;
}

function teleport_player(e_player, var_13048ba21bb3bf8f, var_b5d94448829ca237, var_b637d5d6f0a587e9, var_1c8dc5f124d77215, var_9786e5849d2da40a) {
  e_player endon(#"death");
  assert(isPlayer(e_player), "<dev string:x9e>");
  e_player utility::ent_flag_set("zm_player_teleport");
  e_player utility::ent_flag_set("zm_player_teleport_done");

  if(!isDefined(var_13048ba21bb3bf8f)) {
    navmesh_point = getclosestpointonnavmesh(e_player.origin);

    if(!zone_manager::function_65305a611c6226d9(navmesh_point) || positionwouldtelefrag(navmesh_point)) {
      var_a87104a582b02a9e = e_player zone_manager::function_aeaa8dd788ed9b16(undefined, 1);
      var_13048ba21bb3bf8f = var_a87104a582b02a9e.origin;
      var_b5d94448829ca237 = var_a87104a582b02a9e.angles;
    } else {
      var_13048ba21bb3bf8f = navmesh_point;
    }
  }

  if(!isDefined(var_b5d94448829ca237)) {
    var_b5d94448829ca237 = e_player.angles;
  }

  if(!isDefined(var_b637d5d6f0a587e9)) {
    var_b637d5d6f0a587e9 = 1;
  }

  if(!isDefined(var_1c8dc5f124d77215)) {
    var_1c8dc5f124d77215 = 5;
  }

  e_player val::set("zm_player_teleport", "ignoreme", 1);
  parent = e_player getlinkedparent();

  if(isDefined(parent)) {
    grandparent = parent getlinkedparent();
    e_player unlink();
  }

  e_player setvelocity((0, 0, 0));
  e_player setOrigin(var_13048ba21bb3bf8f);
  e_player val::set("zm_player_teleport", "freezecontrols", 1);
  var_f7c8613ca0f514de = e_player.origin + (0, 0, 60);
  a_ai = getaiarray();
  var_8e51d99478263b21 = [];
  var_f47d94670350654c = undefined;

  if(var_b637d5d6f0a587e9 && a_ai.size) {
    var_8e51d99478263b21 = utility::get_array_of_closest(e_player.origin, a_ai);

    foreach(ai in var_8e51d99478263b21) {
      var_3a7faa84def42c4e = ai sightconetrace(var_f7c8613ca0f514de, e_player);

      if(var_3a7faa84def42c4e <= 0.2) {
        continue;
      }

      var_b5d94448829ca237 = vectortoangles(ai getcentroid() - var_f7c8613ca0f514de);
      break;
    }
  }

  e_player setplayerangles(var_b5d94448829ca237);
  level callback::callback("zm_player_teleport", {
    #player: e_player
  });

  if(isDefined(var_9786e5849d2da40a["zm_player_teleport"])) {
    level callback::callback(var_9786e5849d2da40a["zm_player_teleport"], {
      #player: e_player
    });
  }

  e_player show();

  if(var_1c8dc5f124d77215 > 0) {
    a_ai = getaiarray();
    var_efb9ed6a0e9e4824 = utility::get_array_of_closest(e_player.origin, a_ai, undefined, undefined, var_1c8dc5f124d77215);

    foreach(ai in var_efb9ed6a0e9e4824) {
      if(!isai(ai) || !isalive(ai)) {
        continue;
      }

      ai.ignore_enemy_count = 1;
      ai dodamage(ai.health + 1000, e_player.origin, undefined, undefined, "MOD_UNKNOWN");

      if(!isalive(ai)) {
        ai callback::callback("zm_player_teleport_kill", {
          #player: e_player
        });

        if(isDefined(var_9786e5849d2da40a["zm_player_teleport_kill"])) {
          ai callback::callback(var_9786e5849d2da40a["zm_player_teleport_kill"], {
            #player: e_player
          });
        }
      }
    }
  }

  e_player utility::ent_flag_clear("zm_player_teleport");
  e_player thread function_12dcac1da754702a();
}

function private function_12dcac1da754702a() {
  wait 0.2;
  val::reset("zm_player_teleport", "freezecontrols");
  wait 0.5;
  val::reset("zm_player_teleport", "ignoreme");
  utility::ent_flag_clear("zm_player_teleport_done");
}

function function_f37cfdf04b932a03(e_player, var_7098bf529e6d6ba9 = 0, var_b9c95cc1374b05e8 = 0) {
  if(!isPlayer(e_player)) {
    return 0;
  }

  if(!isalive(e_player)) {
    return 0;
  }

  if(e_player.sessionstate == "spectator" || e_player.sessionstate == "intermission") {
    return 0;
  }

  if(!var_b9c95cc1374b05e8) {
    if(e_player.inlaststand) {
      return 0;
    }
  }

  if(var_7098bf529e6d6ba9) {
    if(e_player.ignoreme || e_player.notarget) {
      return 0;
    }
  }

  if(isDefined(level.var_360484c65210bbc)) {
    return [[level.var_360484c65210bbc]](e_player);
  }

  return 1;
}

function function_a18e3b2a9646f559(origin, var_570cc5a4802d36e5 = [], var_a43aac944155ca46 = 0) {
  players = level.players;

  foreach(player in players) {
    if(!player.var_c5841ca9d8c4dcf1) {
      var_570cc5a4802d36e5 = arraycombineunique(var_570cc5a4802d36e5, [player]);
      continue;
    }

    if(isDefined(level.var_bb273cf9d00233bf)) {
      if(![[level.var_bb273cf9d00233bf]](player)) {
        var_570cc5a4802d36e5[var_570cc5a4802d36e5.size] = player;
      }
    }

    if(isDefined(level.var_7c81edb2d6b4b0a)) {
      if(![[level.var_7c81edb2d6b4b0a]](player)) {
        var_570cc5a4802d36e5[var_570cc5a4802d36e5.size] = player;
      }
    }
  }

  if(isDefined(var_570cc5a4802d36e5)) {
    foreach(var_9f61f37dea577200 in var_570cc5a4802d36e5) {
      players = arrayremove(players, var_9f61f37dea577200);
    }
  }

  if(players.size == 0) {
    return;
  }

  if(!var_a43aac944155ca46 && isDefined(self.var_69f13be78b25a980)) {
    player = [[self.var_69f13be78b25a980]](origin, players);
  } else if(!var_a43aac944155ca46 && isDefined(level.var_69f13be78b25a980)) {
    player = [[level.var_69f13be78b25a980]](origin, players);
  } else {
    player = function_47c86977a18df38b(players, origin);
  }

  if(!isDefined(player)) {
    return;
  }

  var_c5b9ab533361340f = undefined;

  if(isDefined(player.last_valid_position)) {
    var_c5b9ab533361340f = player.last_valid_position[2];
    var_e86c4fc3d96587ab = abs(player.last_valid_position[2] - self.origin[2]);
    var_89ef4332ab2a1f14 = 72;
    var_af141e8d8ab22bd9 = 15;

    if(distance2dsquared(self.origin, player.last_valid_position) < squared(var_af141e8d8ab22bd9) && var_e86c4fc3d96587ab > var_89ef4332ab2a1f14 * 0.25 && var_e86c4fc3d96587ab < var_89ef4332ab2a1f14 || abs(self.origin[2] - player.last_valid_position[2]) < var_89ef4332ab2a1f14 * 0.25) {
      var_c5b9ab533361340f = self.origin[2];
    }
  }

  var_ada5bef2b55e5d63 = length(player getvelocity());
  var_36e329eea9922734 = 45;

  if(!(isDefined(player.last_valid_position) && isDefined(var_c5b9ab533361340f)) || !isDefined(player getgroundentity()) && !player isonladder() && var_ada5bef2b55e5d63 != 0 || distancesquared(player.last_valid_position, player.origin) < (self.var_d34d850a14af9063 ?? squared(var_ada5bef2b55e5d63 + var_36e329eea9922734)) && abs(var_c5b9ab533361340f - player.origin[2]) < (self.var_5cd33d9d373b60e6 ?? level.var_a6f80a315ca414aa) && (level.var_5c1e9fc4f3cf900b || isDefined(player.var_2776ebddb28a41ea) && !player.var_2776ebddb28a41ea.var_96b8e19f060d4a6d)) {
    if(isDefined(self.var_320fac4fb2054040) && [[self.var_320fac4fb2054040]](player)) {
      function_78558c89827662f3(self);
    } else {
      function_cbdb7ea42f3c719c(self);
    }
  } else {
    function_78558c89827662f3(self);
  }

  return player;
}

function function_4edc86bda6052f6e() {
  if(isDefined(level.var_a52fc6524d39e8e9)) {
    spawn_point = self[[level.var_a52fc6524d39e8e9]]();

    if(spawn_point) {
      return spawn_point;
    }
  }

  var_34a9f08379082aa2 = [];

  foreach(player in level.players) {
    if(player == self || player.team != self.team) {
      continue;
    }

    if(function_f37cfdf04b932a03(player, 0, 1)) {
      var_34a9f08379082aa2[var_34a9f08379082aa2.size] = player;
    }
  }

  if(var_34a9f08379082aa2.size == 0) {
    return;
  }

  var_34a9f08379082aa2 = arrayrandomize(var_34a9f08379082aa2);
  var_f4324e6c89d8f33c = [];
  active_zones = zone_manager::function_837775e52b9d5825();

  foreach(zone_struct in active_zones) {
    var_494e0a8e02253114 = zone_manager::function_9dd25e9fb0ecd45b(zone_struct.zone_name);

    foreach(var_de435e467b3e2b2e in var_494e0a8e02253114) {
      if(zone_manager::function_894561947a9b3e44(var_de435e467b3e2b2e.origin, zone_struct)) {
        var_f4324e6c89d8f33c[var_f4324e6c89d8f33c.size] = var_de435e467b3e2b2e;
      }
    }
  }

  if(var_f4324e6c89d8f33c.size == 0) {
    return;
  }

  var_c9a1f9ce9e93bd49 = undefined;
  closest_distance = undefined;
  var_ec15c187bbcd68e0 = undefined;
  var_559a3bdea175e0e6 = undefined;

  foreach(player in var_34a9f08379082aa2) {
    foreach(var_de435e467b3e2b2e in var_f4324e6c89d8f33c) {
      var_ae7f1b91096cf187 = var_de435e467b3e2b2e.script_int ?? 1000;
      var_955a679f57c867b3 = distancesquared(player.origin, var_de435e467b3e2b2e.origin);

      if(var_955a679f57c867b3 <= var_ae7f1b91096cf187 * var_ae7f1b91096cf187) {
        if(!isDefined(closest_distance) || var_955a679f57c867b3 < closest_distance) {
          var_c9a1f9ce9e93bd49 = var_de435e467b3e2b2e;
          closest_distance = var_955a679f57c867b3;
        }

        continue;
      }

      if(!isDefined(var_559a3bdea175e0e6) || var_955a679f57c867b3 < var_559a3bdea175e0e6) {
        var_ec15c187bbcd68e0 = var_de435e467b3e2b2e;
        var_559a3bdea175e0e6 = var_955a679f57c867b3;
      }
    }

    if(!isDefined(var_c9a1f9ce9e93bd49)) {
      var_c9a1f9ce9e93bd49 = var_ec15c187bbcd68e0;
    }

    if(isDefined(var_c9a1f9ce9e93bd49)) {
      spawn_point = function_d6478754a8814223(var_c9a1f9ce9e93bd49);

      if(isDefined(spawn_point)) {
        return spawn_point;
      }
    }
  }
}

function function_c107082b3aabba7d(zone_name) {
  var_97ff32a3d0204d0f = undefined;
  zones = zone_manager::function_9fa10720d3e689e4();

  foreach(zone_struct in zones) {
    if(zone_struct.zone_name == zone_name) {
      var_97ff32a3d0204d0f = zone_struct;
      break;
    }
  }

  if(!isDefined(var_97ff32a3d0204d0f)) {
    return;
  }

  var_f4324e6c89d8f33c = [];

  if(var_97ff32a3d0204d0f.is_enabled) {
    var_494e0a8e02253114 = zone_manager::function_9dd25e9fb0ecd45b(var_97ff32a3d0204d0f.zone_name);

    foreach(var_de435e467b3e2b2e in var_494e0a8e02253114) {
      if(zone_manager::function_894561947a9b3e44(var_de435e467b3e2b2e.origin, var_97ff32a3d0204d0f)) {
        var_f4324e6c89d8f33c[var_f4324e6c89d8f33c.size] = var_de435e467b3e2b2e;
      }
    }
  }

  if(var_f4324e6c89d8f33c.size == 0) {
    foreach(zone_struct in zones) {
      if(zone_struct.is_enabled) {
        var_494e0a8e02253114 = zone_manager::function_9dd25e9fb0ecd45b(zone_struct.zone_name);

        foreach(var_de435e467b3e2b2e in var_494e0a8e02253114) {
          if(zone_manager::function_894561947a9b3e44(var_de435e467b3e2b2e.origin, zone_struct)) {
            var_f4324e6c89d8f33c[var_f4324e6c89d8f33c.size] = var_de435e467b3e2b2e;
          }
        }
      }
    }

    if(var_f4324e6c89d8f33c.size == 0) {
      return;
    }
  }

  zone_origin = var_97ff32a3d0204d0f.origin;
  var_c9a1f9ce9e93bd49 = var_f4324e6c89d8f33c[0];
  var_cb22460b75dff198 = distancesquared(var_f4324e6c89d8f33c[0].origin, zone_origin);

  foreach(var_de435e467b3e2b2e in var_f4324e6c89d8f33c) {
    var_a185081f0f647800 = distancesquared(var_de435e467b3e2b2e.origin, zone_origin);

    if(var_a185081f0f647800 < var_cb22460b75dff198) {
      var_cb22460b75dff198 = var_a185081f0f647800;
      var_c9a1f9ce9e93bd49 = var_de435e467b3e2b2e;
    }
  }

  spawn_point = function_d6478754a8814223(var_c9a1f9ce9e93bd49);

  if(isDefined(spawn_point)) {
    return spawn_point;
  }
}

function function_d6478754a8814223(var_de435e467b3e2b2e) {
  if(!isDefined(var_de435e467b3e2b2e.var_894fd9af93189bf8)) {
    var_de435e467b3e2b2e.var_894fd9af93189bf8 = [];

    foreach(spawn_location in var_de435e467b3e2b2e.var_f448a26cf56f4a2a) {
      spawn_point = spawnStruct();
      spawn_point.origin = spawn_location.origin;
      spawn_point.angles = spawn_location.angles ?? (0, 0, 0);
      spawn_point.index = -1;
      spawn_point.isdynamicspawn = 1;
      spawn_point spawnlogic::spawnpointinit();
      var_de435e467b3e2b2e.var_894fd9af93189bf8[var_de435e467b3e2b2e.var_894fd9af93189bf8.size] = spawn_point;
    }
  }

  spawn_points = var_de435e467b3e2b2e.var_894fd9af93189bf8;

  if(!isarray(spawn_points) || spawn_points.size == 0) {
    return;
  }

  var_340b519b43d6921e = self getentitynumber();

  if(level utility::flag("round_reset")) {
    var_d97c1d887461ab3b = var_340b519b43d6921e;
    assert(var_d97c1d887461ab3b >= 0 && var_d97c1d887461ab3b < spawn_points.size);
    return spawn_points[var_d97c1d887461ab3b];
  }

  spawn_points = arrayrandomize(spawn_points);
  var_aecd66a59d44f685 = [];

  foreach(spawn_point in spawn_points) {
    if(isDefined(spawn_point.occupant)) {
      if(spawn_point.occupant == var_340b519b43d6921e) {
        if(positionwouldtelefrag(spawn_point.origin)) {
          spawn_point.occupant = undefined;
        } else {
          return spawn_point;
        }
      }

      continue;
    }

    var_aecd66a59d44f685[var_aecd66a59d44f685.size] = spawn_point;
  }

  foreach(spawn_point in var_aecd66a59d44f685) {
    if(positionwouldtelefrag(spawn_point.origin)) {
      continue;
    }

    spawn_point.occupant = var_340b519b43d6921e;
    return spawn_point;
  }

  return spawn_points[0];
}

function function_78558c89827662f3(params) {}

function function_cbdb7ea42f3c719c(params) {}

function function_b23d36087d6d361(player) {
  player.var_c5841ca9d8c4dcf1 = 0;
}

function function_b671f4cf7786539a() {
  foreach(player in level.players) {
    if(isDefined(player)) {
      function_b23d36087d6d361(player);
    }
  }
}

function function_d60b0ae6d3964c07() {
  self endon(#"disconnect");

  if(!isnavmeshloaded()) {
    assertmsg("<dev string:xb2>");
    return;
  }

  while(true) {
    if(ispointonnavmesh(self.origin, self)) {
      self.last_valid_position = self.origin;
      waitframe();
      continue;
    } else if(!isDefined(self.last_valid_position)) {
      self.last_valid_position = getclosestpointonnavmesh(self.origin, self, 1);
    }

    if(!isDefined(self.last_valid_position)) {
      waitframe();
      continue;
    }

    if(isDefined(level.var_fd1b132233ad954) && ![[level.var_fd1b132233ad954]]()) {
      waitframe();
      continue;
    }

    if(ispointonnavmesh(self.last_valid_position, self) && distance2dsquared(self.origin, self.last_valid_position) < squared(15) && squared(self.origin[2] - self.last_valid_position[2]) < squared(16)) {
      waitframe();
      continue;
    }

    navmesh_pos = getclosestpointonnavmesh(self.origin, self, 1);

    if(isDefined(navmesh_pos) && distancesquared(navmesh_pos, self.origin) < distancesquared(self.last_valid_position, self.origin)) {
      self.last_valid_position = navmesh_pos;
    }

    waitframe();
  }
}

function function_6aa4b5494255506b() {
  if(!isDefined(self.var_b545861f8e52b5ae)) {
    self.var_b545861f8e52b5ae = (0, 0, 0);
  }

  return self.var_b545861f8e52b5ae;
}

function private function_6d1c626d2e41db14() {
  self endon(#"disconnect");

  if(!isDefined(self.var_a2e61e07c07645cc)) {
    self.var_a2e61e07c07645cc = [];
  }

  if(!isDefined(self.var_b199182381b5e0bf)) {
    self.var_b199182381b5e0bf = 0;
  }

  if(!isDefined(self.var_b545861f8e52b5ae)) {
    self.var_b545861f8e52b5ae = (0, 0, 0);
  }

  while(true) {
    if(!self.var_c5841ca9d8c4dcf1) {
      self.var_b199182381b5e0bf = 0;
      self.var_b545861f8e52b5ae = (0, 0, 0);
      wait 0.5;
      continue;
    }

    if(self.var_b199182381b5e0bf <= 0) {
      self.var_a2e61e07c07645cc[0] = {
        #origin: self.origin, #time: gettime()
      };
      self.var_b199182381b5e0bf++;
      wait 0.5;
      continue;
    }

    var_b6f81320a854925 = self.var_a2e61e07c07645cc[self.var_b199182381b5e0bf - 1];
    var_be6e3d49c6c2d9fa = gettime() - var_b6f81320a854925.time;

    if(var_be6e3d49c6c2d9fa > utility::function_4b74c15943231980(10)) {
      self.var_b199182381b5e0bf = 0;
      self.var_b545861f8e52b5ae = (0, 0, 0);
      wait 0.5;
      continue;
    }

    var_c33df7835cd3cf35 = self.origin - var_b6f81320a854925.origin;
    var_f2444db3cbb165b3 = length(var_c33df7835cd3cf35);

    if(var_f2444db3cbb165b3 < getdvarfloat(@ "hash_b880b09b75b6e341", 150)) {
      wait 0.5;
      continue;
    }

    var_37240bd88b6545b3 = {
      #origin: self.origin, #time: gettime()
    };
    self.var_a2e61e07c07645cc[self.var_b199182381b5e0bf] = var_37240bd88b6545b3;
    self.var_b199182381b5e0bf++;

    if(self.var_b199182381b5e0bf >= 3) {
      self.var_b199182381b5e0bf = 0;
      self.var_b545861f8e52b5ae = vectorNormalize(self.var_a2e61e07c07645cc[2].origin - self.var_a2e61e07c07645cc[0].origin);
    }

    wait 0.5;
    continue;
  }
}

function private function_27a2c9805cd1844f() {
  player = self;
  player endon(#"disconnect");

  if(!level.challengesallowed) {
    return;
  }

  var_f79a67daa282af3b = 0;
  var_a5db5976d7650aef = undefined;
  var_9b56f2d86658a701 = 0;
  var_bb84435318cbe055 = undefined;
  var_b1fa4d8a566fdc40 = 0;
  var_8e0836fc13231b87 = 50;
  var_59b64a37fad5c3cf = 6;

  while(true) {
    check_interval = getdvarfloat(@ "hash_59c60bf76c98b1d1", float(60));

    if(check_interval <= 0) {
      return;
    }

    if(isalive(player)) {
      valuestates = player.values["damage"];

      if(isDefined(valuestates)) {
        var_2cd076587b0b0ed6 = getlastarraykey(valuestates);

        if(!player val::get("damage") && var_a5db5976d7650aef === var_2cd076587b0b0ed6 && !player.var_e39ecdb6e8092826) {
          var_f79a67daa282af3b += 1;
        } else {
          var_f79a67daa282af3b = 0;
          var_a5db5976d7650aef = var_2cd076587b0b0ed6;
          var_b1fa4d8a566fdc40 = player.pers["kills"];
        }

        if(var_f79a67daa282af3b >= var_59b64a37fad5c3cf && player.pers["kills"] - var_b1fa4d8a566fdc40 > var_8e0836fc13231b87) {
          player val::reset(var_2cd076587b0b0ed6, "damage");
          assertmsg("<dev string:xeb>" + (var_2cd076587b0b0ed6 ?? "<dev string:x120>") + "<dev string:x128>" + var_59b64a37fad5c3cf * check_interval + "<dev string:x12e>");
        }
      }

      valuestates = player.values["ignoreme"];

      if(isDefined(valuestates)) {
        var_d98c3047b2233cd0 = getlastarraykey(valuestates);

        if(player val::get("ignoreme") && var_bb84435318cbe055 === var_d98c3047b2233cd0) {
          var_9b56f2d86658a701 += 1;
        } else {
          var_9b56f2d86658a701 = 0;
          var_bb84435318cbe055 = var_d98c3047b2233cd0;
          var_b1fa4d8a566fdc40 = player.pers["kills"];
        }

        if(var_9b56f2d86658a701 >= var_59b64a37fad5c3cf && player.pers["kills"] - var_b1fa4d8a566fdc40 > var_8e0836fc13231b87) {
          player val::reset(var_d98c3047b2233cd0, "ignoreme");
          assertmsg("<dev string:x137>" + (var_d98c3047b2233cd0 ?? "<dev string:x120>") + "<dev string:x128>" + var_59b64a37fad5c3cf * check_interval + "<dev string:x12e>");
        }
      }
    }

    wait check_interval;
  }
}

function private function_748eeaafe8e34798() {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(!level.gamemodebundle.var_4773f68ad32a99f2) {
    return;
  }

  var_11bca1a2968a7bcf = (0, 0, 0);
  vel = (0, 0, 0);
  var_4cf9969206f7749b = 200;
  var_b819c214097731f9 = 5;
  var_82c312e88db4e7e4 = 300;
  width = 32;
  height = 16;
  var_dc44867f57f81435 = 5;
  var_7acc81111049b1ee = 0;

  while(true) {
    if(!isalive(self)) {
      self waittill(#"spawned_player");
      var_7acc81111049b1ee = 0;
    }

    var_9e91c0e43507f9bf = self issprintsliding() || self isactiverolling();

    if(var_9e91c0e43507f9bf && !var_7acc81111049b1ee) {
      vel = self getvelocity();

      if(lengthsquared(vel) < squared(var_82c312e88db4e7e4)) {
        waitframe();
        continue;
      }

      dir = vectorNormalize(vel);
      angles = vectortoangles(dir);
      length = min(length(vel) * level.framedurationseconds * var_b819c214097731f9, var_4cf9969206f7749b);
      nearby_ai = getaiarrayinradius(self.origin, length);
      potential_targets = [];
      var_e061c2e4c4899c84 = self.origin + dir * length * 0.5;
      var_dd247ebcd07b72c9 = (length * 0.5, width, height);

      foreach(ai in nearby_ai) {
        if(ai.aicategory != "normal") {
          continue;
        }

        closest_point = math::function_1243a6cc6a030f2a(ai.origin, var_e061c2e4c4899c84, var_dd247ebcd07b72c9, angles);
        var_96c1a591786339c1 = distance2d(ai.origin, closest_point);

        if(var_96c1a591786339c1 <= length(utility::flat_origin(ai getboundshalfsize()))) {
          potential_targets[potential_targets.size] = ai;
        }
      }

      if(potential_targets.size > 0) {
        closest_target = utility::function_4325398d215ecda5(self.origin, potential_targets);

        if(isDefined(closest_target)) {
          closest_target zombie_knockdown::function_6fc167d4a3590991(self.origin);
          closest_target dodamage(var_dc44867f57f81435, self.origin, self, self, "MOD_IMPACT", "<explicitweaponnone>", "torso_lower");
          var_7acc81111049b1ee = 1;
        }
      }

      if(getdvarint(@ "hash_3b50b02b325702ce", 0) > 0) {
        debug::function_76204bee46fa39fd(var_e061c2e4c4899c84, var_dd247ebcd07b72c9, angles, level.framedurationseconds, (0.5, 0, 0));

        foreach(ai in potential_targets) {
          line(ai.origin, self.origin, (0.2, 0.4, 0.4));
        }
      }

    } else if(!var_9e91c0e43507f9bf) {
      var_7acc81111049b1ee = 0;
    }

    waitframe();
  }
}

function private function_de9000341248d8c7(players) {
  if(isDefined(self.var_f7438e491d6dad2e) && self.var_f7438e491d6dad2e.var_c5841ca9d8c4dcf1) {
    return;
  }

  if(!isDefined(players)) {
    return;
  }

  foreach(player in players) {
    if(player.var_c5841ca9d8c4dcf1) {
      self.var_f7438e491d6dad2e = player;
      return;
    }
  }

  self.var_f7438e491d6dad2e = undefined;
}

function function_fbbb9b87286ae679(origin, players) {
  if(players.size == 0) {
    return;
  }

  if(players.size == 1 && !self.var_38b0bce3cdd3de5b) {
    self.var_f7438e491d6dad2e = players[0];
    self.var_2040dcddb854e3f3 = distancesquared(players[0].origin, origin);
    function_de9000341248d8c7(players[0]);
    return self.var_f7438e491d6dad2e;
  }

  if(!isDefined(self.var_f7438e491d6dad2e)) {
    self.var_f7438e491d6dad2e = players[0];
  }

  level.var_67e206d97f782e5e = gettime();
  var_62fef0cdd41ea7aa = spawnStruct();
  var_62fef0cdd41ea7aa.origin = origin;

  if(isDefined(self.var_400b17997497977c)) {
    var_d26d0e6cdb8dfcd1 = self[[self.var_400b17997497977c]](origin, players);
    playerpositions = [];

    if(isDefined(var_d26d0e6cdb8dfcd1)) {
      foreach(var_859c15e38bfc2898 in var_d26d0e6cdb8dfcd1) {
        if(isDefined(var_859c15e38bfc2898.origin)) {
          playerpositions[playerpositions.size] = var_859c15e38bfc2898.origin;
        }
      }
    } else {
      var_d26d0e6cdb8dfcd1 = [];
    }
  } else {
    playerpositions = [];
    var_d26d0e6cdb8dfcd1 = [];

    foreach(player in players) {
      player_pos = player.last_valid_position;

      if(!isDefined(player_pos)) {
        player_pos = getclosestpointonnavmesh(player.origin);

        if(!isDefined(player_pos)) {
          continue;
        }
      }

      if(isDefined(player_pos)) {
        pos = player_pos;
      } else {
        pos = player.origin;
      }

      playerpositions[playerpositions.size] = pos;
      var_340b519b43d6921e = player getentitynumber();

      if(!(isDefined(self.var_8db924887a3827bd) && isDefined(self.var_8db924887a3827bd[var_340b519b43d6921e]))) {
        if(!isDefined(self.var_8db924887a3827bd)) {
          self.var_8db924887a3827bd = [];
        }

        self.var_8db924887a3827bd[var_340b519b43d6921e] = spawnStruct();
        self.var_8db924887a3827bd[var_340b519b43d6921e].var_276487bf15afbce6 = 0;
        self.var_8db924887a3827bd[var_340b519b43d6921e].dist = -1;
      }

      var_12932aae2240e3fa = spawnStruct();
      var_12932aae2240e3fa.player = player;
      var_12932aae2240e3fa.origin = pos;
      var_d26d0e6cdb8dfcd1[var_d26d0e6cdb8dfcd1.size] = var_12932aae2240e3fa;
    }
  }

  closestplayer = undefined;
  self.var_2040dcddb854e3f3 = undefined;

  if(!isDefined(self.var_8db924887a3827bd)) {
    self.var_8db924887a3827bd = [];
  }

  var_c1b5f6a8c7c25a21 = 0;
  var_6e76503b1fe8821b = undefined;
  var_55022c7d0ce33333 = [];
  var_d7e3baa86a14ab99 = [];

  if(ispointonnavmesh(var_62fef0cdd41ea7aa.origin, self)) {
    var_458471c2021e0957 = -1;
    var_6d5903e2edaff718 = -1;

    for(i = 0; i < var_d26d0e6cdb8dfcd1.size; i++) {
      var_3d9b7c7a834e6d93 = self.var_8db924887a3827bd[var_d26d0e6cdb8dfcd1[i].player getentitynumber()].var_276487bf15afbce6;

      if(var_458471c2021e0957 == -1 || var_3d9b7c7a834e6d93 < var_6d5903e2edaff718) {
        var_6d5903e2edaff718 = var_3d9b7c7a834e6d93;
        var_458471c2021e0957 = i;
      }

      var_d7e3baa86a14ab99[i] = -2;
    }

    var_d7e3baa86a14ab99[var_458471c2021e0957] = squared(distance(var_62fef0cdd41ea7aa.origin, playerpositions[var_458471c2021e0957]));

    if(!isDefined(var_d7e3baa86a14ab99)) {
      return;
    }

    for(i = 0; i < var_d7e3baa86a14ab99.size; i++) {
      target = var_d26d0e6cdb8dfcd1[i].player;
      var_62fbea9cb24f9836 = target getentitynumber();

      if(var_d7e3baa86a14ab99[i] == -2) {
        var_d7e3baa86a14ab99[i] = self.var_8db924887a3827bd[var_62fbea9cb24f9836].dist;
        continue;
      }

      self.var_8db924887a3827bd[var_62fbea9cb24f9836].dist = var_d7e3baa86a14ab99[i];
      self.var_8db924887a3827bd[var_62fbea9cb24f9836].var_276487bf15afbce6 = gettime();
    }

    var_55022c7d0ce33333 = arraycopy(var_d7e3baa86a14ab99);
    var_8ec6a2a8e7b6dbf0 = -1;
    closest_target = undefined;

    for(i = 0; i < var_d7e3baa86a14ab99.size; i++) {
      if(var_d7e3baa86a14ab99[i] != -1) {
        if(!isDefined(closest_target) || var_8ec6a2a8e7b6dbf0 > var_d7e3baa86a14ab99[i]) {
          closest_target = var_d26d0e6cdb8dfcd1[i].player;
          var_8ec6a2a8e7b6dbf0 = var_d7e3baa86a14ab99[i];
        }
      }
    }

    if(!isDefined(closest_target)) {
      return;
    }

    for(i = 0; i < var_d7e3baa86a14ab99.size; i++) {
      potential_target = var_d26d0e6cdb8dfcd1[i].player;
      var_d21efecb3a7fc92d = potential_target getentitynumber();

      if(isDefined(self.var_18a1e514a547ad69[var_d21efecb3a7fc92d])) {
        var_eb861cdb2497dca3 = self.var_18a1e514a547ad69[var_d21efecb3a7fc92d];
        var_dfc99f07c0d8ebc2 = 2;

        if(isDefined(self.var_cabce6ff900c7811)) {
          var_dfc99f07c0d8ebc2 = [[self.var_cabce6ff900c7811]](potential_target, var_eb861cdb2497dca3);
        }

        var_55022c7d0ce33333[i] -= squared(var_eb861cdb2497dca3 * var_dfc99f07c0d8ebc2);
      }

      if(isDefined(self.var_db25565704fb1f15)) {
        var_55022c7d0ce33333[i] = [[self.var_db25565704fb1f15]](potential_target, var_55022c7d0ce33333[i]);
      }
    }

    var_c1b5f6a8c7c25a21 = 0;
    var_6e76503b1fe8821b = undefined;

    for(i = 0; i < var_d26d0e6cdb8dfcd1.size; i++) {
      if(var_d7e3baa86a14ab99[i] == -1) {
        continue;
      }

      if(var_55022c7d0ce33333[i] < var_c1b5f6a8c7c25a21 || !isDefined(var_6e76503b1fe8821b)) {
        var_c1b5f6a8c7c25a21 = var_55022c7d0ce33333[i];
        var_6e76503b1fe8821b = var_d26d0e6cdb8dfcd1[i].player;
      }
    }

    if(!self.var_4a1de0ed0e631e04) {
      if(!self.var_31474355bd810219) {
        if(closest_target == var_6e76503b1fe8821b) {
          self.var_31474355bd810219 = 1;
          self.var_69eaa80582434027 = gettime() + 3000;
          self.var_18a1e514a547ad69 = undefined;
          self.var_d4cd774141f7955b = undefined;
        }

        self.var_f7438e491d6dad2e = var_6e76503b1fe8821b;
        self.var_2040dcddb854e3f3 = var_c1b5f6a8c7c25a21;
      } else {
        if(gettime() > self.var_69eaa80582434027) {
          self.var_31474355bd810219 = 0;
        }

        self.var_f7438e491d6dad2e = closest_target;
        self.var_2040dcddb854e3f3 = var_8ec6a2a8e7b6dbf0;
      }
    } else {
      self.var_f7438e491d6dad2e = var_6e76503b1fe8821b;
    }
  }

  white = (1, 1, 1);
  green = (0, 1, 0);

  if(getdvarint(@ "hash_5c51d0785191bfa7", 0) > 0) {
    var_21a0a61bfc93eed1 = "<dev string:x169>";

    for(i = 0; i < var_d26d0e6cdb8dfcd1.size; i++) {
      target = var_d26d0e6cdb8dfcd1[i].player;
      score = var_55022c7d0ce33333[i];

      if(isDefined(target) && isDefined(var_6e76503b1fe8821b)) {
        if(var_6e76503b1fe8821b == target) {
          color = "<dev string:x16a>";
        } else {
          color = "<dev string:x16d>";
        }

        if(isDefined(self.var_d4cd774141f7955b[target getentitynumber()])) {
          var_6ecb68c9f3b788ab = "<dev string:x170>" + self.var_d4cd774141f7955b[target getentitynumber()];
        }

        var_21a0a61bfc93eed1 = color + "<dev string:x181>" + target getentitynumber() + "<dev string:x187>" + score;
      } else {
        var_21a0a61bfc93eed1 = "<dev string:x195>";
      }

      record3dtext(var_21a0a61bfc93eed1, self.origin + (0, 0, 80 - 30 * i), white, "<dev string:x1a2>", self, 0.5);

      if(isDefined(var_d7e3baa86a14ab99[i])) {
        record3dtext("<dev string:x1a9>" + var_d7e3baa86a14ab99[i], self.origin + (0, 0, 75 - 30 * i), white, "<dev string:x1a2>", self, 0.5);
      }
    }

    if(isDefined(self.var_29864e33664c49b2)) {
      var_21a0a61bfc93eed1 = "<dev string:x169>";

      foreach(attacker in self.var_29864e33664c49b2) {
        var_3090f280179008e2 = (gettime() - attacker.time) * 0.001;

        if(isDefined(attacker.player) && isDefined(self.var_18a1e514a547ad69[attacker.player getentitynumber()])) {
          var_21a0a61bfc93eed1 += "<dev string:x181>" + attacker.player getentitynumber() + "<dev string:x1b2>" + self.var_18a1e514a547ad69[attacker.player getentitynumber()] + "<dev string:x1b6>" + var_3090f280179008e2 + "<dev string:x1be>";
        }
      }

      record3dtext(var_21a0a61bfc93eed1, self.origin + (0, 0, -20), white, "<dev string:x1a2>", self, 0.5);
    }

    if(self.var_31474355bd810219) {
      record3dtext("<dev string:x1c0>", self.origin + (0, 0, -25), green, "<dev string:x1a2>", self, 0.5);
    }
  }

  function_de9000341248d8c7(players);
  return self.var_f7438e491d6dad2e;
}

function function_c1440cc102ccf1a8() {
  if((self.var_9fb6f9710ba1c1cb || self.var_fe51dfbe86583eb2) && !level.var_65cedb384457695e.var_f74c6dbea99bce4c) {
    return true;
  }

  return false;
}

function function_868777c10833a79f() {
  if(self.var_42866b061a84f0c6) {
    return true;
  }

  return false;
}

function setusingremote(remotename, var_a10bd8be831f302c) {
  if(isDefined(self.carryicon)) {
    self.carryicon.alpha = 0;
  }

  assert(!utility::isusingremote());
  self.usingremote = remotename;

  if(utility::isnightmap() && !game_utility::islargebrmap()) {
    val::set("usingRemote", "nvg", 0);
  }

  val::set("usingRemote", "vehicle_use", 0);
  val::set("usingRemote", "crate_use", 0);
  val::set("usingRemote", "offhand_weapons", 0);
  val::set("usingRemote", "ads", 0);
  val::set("usingRemote", "ascender_use", 0);
  white_phosphorus::enableloopingcoughaudiosupression();
  self setclientomnvar("ui_using_killstreak_remote", 1);
  self notify(#"using_remote");
}

function clearusingremote(bypassweaponswitch) {
  val::reset_all("usingRemote");

  if(isDefined(self.carryicon)) {
    self.carryicon.alpha = 1;
  }

  self.usingremote = undefined;
  self setclientomnvar("ui_using_killstreak_remote", 0);
  self notify(#"stopped_using_remote");
}

function on_player_spawned(params) {
  params.player endon(#"disconnect");
  wait 1;

  if(params.player.sessionstate === "spectator") {
    return;
  }

  xuid = function_fffbd405b1911268(self getxuid());

  if(isDefined(level.var_30c37b394b9f17cc[xuid])) {
    var_6787895101874fb4 = level.var_30c37b394b9f17cc[xuid];
    level.var_30c37b394b9f17cc = function_a5c1175d3ea3c25a(level.var_30c37b394b9f17cc, var_6787895101874fb4);
    utility::ent_flag_set("saved_loadout_restored");
    zm_save::function_eb43bd4342eccc26(2, var_6787895101874fb4);
    zm_save::function_44611ba14d9004aa(var_6787895101874fb4);
  }
}

function function_326f7bee23831186(params) {
  if(!isDefined(self.var_8cf9648fae56099c)) {
    self.var_8cf9648fae56099c = [];
  }

  if(self.loadoutequipmentprimary) {
    primaryvariantid = self.classstruct.var_a1191d5606e653f0;

    if(primaryvariantid > 0) {
      self.var_8cf9648fae56099c[self.loadoutequipmentprimary] = primaryvariantid;
    } else {
      self.var_8cf9648fae56099c[self.loadoutequipmentprimary] = undefined;
    }
  }

  if(self.loadoutequipmentsecondary) {
    secondaryvariantid = self.classstruct.var_9481e959139fe88;

    if(secondaryvariantid > 0) {
      self.var_8cf9648fae56099c[self.loadoutequipmentsecondary] = secondaryvariantid;
      return;
    }

    self.var_8cf9648fae56099c[self.loadoutequipmentsecondary] = undefined;
  }
}

function function_9ccfbe4c13cff176(player) {
  if(!isDefined(level.var_ccc5cda60a15cdbd)) {
    level.var_ccc5cda60a15cdbd = 0;
  }

  if(!isDefined(level.var_30c37b394b9f17cc)) {
    level.var_30c37b394b9f17cc = [];
  }

  xuid = function_fffbd405b1911268(player getxuid());

  if(!isDefined(level.var_30c37b394b9f17cc[xuid])) {
    var_9c56ffddfda3aec7 = 8;

    if(level.var_30c37b394b9f17cc.size >= var_9c56ffddfda3aec7) {
      logstring("ZM Saved Player Loadout Failed To Save: There are " + var_9c56ffddfda3aec7 + " saved loadouts");
      return;
    }

    level.var_30c37b394b9f17cc[xuid] = level.var_ccc5cda60a15cdbd;
    level.var_ccc5cda60a15cdbd += 1;
  }

  var_6787895101874fb4 = level.var_30c37b394b9f17cc[xuid];
  player zm_save::function_f3c9efa4222079f(2, var_6787895101874fb4);
}

function function_ea92f88903bc485() {
  player = self;
  xuid = function_fffbd405b1911268(player getxuid());

  if(isDefined(level.var_30c37b394b9f17cc[xuid])) {
    return true;
  }

  if(player utility::ent_flag("saved_loadout_restored")) {
    return true;
  }

  return false;
}

function private function_4ffe90d92f78c47f() {
  devgui::function_9082edeb5db93280("<dev string:x1d3>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1de>", "<dev string:x1f7>", &function_734d1bb3507259d2, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_734d1bb3507259d2(params) {
  while(true) {
    foreach(player in level.players) {
      var_b20238779cca9d90 = 0;
      col = (1, 0.2, 0);
      var_a5897e2b69798f37 = player.var_a2e61e07c07645cc.size > 1 && player.var_b199182381b5e0bf == 0 ? 3 : player.var_b199182381b5e0bf;

      for(var_b20238779cca9d90 = 0; var_b20238779cca9d90 < var_a5897e2b69798f37; var_b20238779cca9d90++) {
        sample = player.var_a2e61e07c07645cc[var_b20238779cca9d90];
        sphere(sample.origin, 10, col, 1);
        print3d(sample.origin + (0, 0, 20), var_b20238779cca9d90, col);

        if(var_b20238779cca9d90 > 0) {
          line(sample.origin + (0, 0, 1), player.var_a2e61e07c07645cc[var_b20238779cca9d90 - 1].origin, col, 1, 1);
        }
      }

      if(isDefined(player.var_b545861f8e52b5ae)) {
        arrow_length = 200;
        utility::draw_arrow(player getcentroid(), player getcentroid() + player.var_b545861f8e52b5ae * arrow_length, col, 1, 1);
      }
    }

    waitframe();
  }
}

# /