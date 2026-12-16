/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_33603468db56cdce.gsc
**********************************************/

#using scripts\common\spatial_grid.gsc;
#using scripts\common\waypoint.gsc;
#using scripts\common\debug;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_5e1dd1f448586556;

function private autoexec __init__system__() {
  system::register(#"hash_fefe5802e85e25f9", undefined, undefined, &post_main);
}

function private post_main() {
  if(getdvarint(@ "hash_e6afce2cf5cf7515") != 0) {
    return;
  }

  setdvarifuninitialized(@ "hash_2b4dd5d09ed51753", 0);
  setdvarifuninitialized(@ "hash_c775a59ee27caf99", 0);
  setdvarifuninitialized(@ "hash_7aa3c7768aec5c84", 5);
  thread function_1c6d2e6ae9e577a7();

  function_2b8eb334b08f85d2();
  level.var_b7701eca0631a9e9 = 0;
}

function function_5e1dd1f448586556(var_52adf1975ccd29ff, var_4a1d9581626cb3f6, var_3172cc47163b6d34, var_2ec40eb41a3473d8, var_1288e7582a6bdb5, var_c1755bc470c6e142, var_37b53ff85831ed1c = 1, var_a48e2baba70253e9 = 1, z_offset = 32, var_5c1f800a3c13ca38, var_605d65e3d6cf1cb6, var_9210115993b29b41, var_6f58bdb65b55705a, var_188b36f6a8c963d) {
  var_427679230a2c014b = function_42090a66c6e40d99(var_4a1d9581626cb3f6);
  level function_6a00de30f13cfc1a(var_427679230a2c014b, var_4a1d9581626cb3f6, var_3172cc47163b6d34, var_2ec40eb41a3473d8, var_52adf1975ccd29ff, var_1288e7582a6bdb5, var_c1755bc470c6e142, var_37b53ff85831ed1c, var_a48e2baba70253e9, z_offset, var_5c1f800a3c13ca38, var_605d65e3d6cf1cb6, var_9210115993b29b41, var_6f58bdb65b55705a, var_188b36f6a8c963d);
}

function function_cd3f41e5b2bc542d(var_4a1d9581626cb3f6, var_1288e7582a6bdb5) {
  assert(isstring(var_4a1d9581626cb3f6));
  var_2717c324692249d9 = function_6fe3ed5569afe36e(var_1288e7582a6bdb5);

  if(!isarray(var_2717c324692249d9) || var_2717c324692249d9.size == 0) {
    logstring("[WAYPOINT OBJECTIVE] Cancelling [" + var_4a1d9581626cb3f6 + "]: no valid players.");
    return;
  }

  foreach(player in var_2717c324692249d9) {
    if(!isDefined(player.var_1ebe9a29cf4e8dbb)) {
      player.var_1ebe9a29cf4e8dbb = [];
    }

    if(!isDefined(player.var_52f632411cc75d51)) {
      player.var_52f632411cc75d51 = [];
    }

    player.var_1ebe9a29cf4e8dbb[var_4a1d9581626cb3f6] = 3;
    player.var_52f632411cc75d51[var_4a1d9581626cb3f6] = undefined;
    player notify("cancel_waypoint_objective_handler" + var_4a1d9581626cb3f6);
  }
}

function function_c2eeb9e0ffc2533d(var_4a1d9581626cb3f6) {
  assert(isPlayer(self));
  return self.var_1ebe9a29cf4e8dbb[var_4a1d9581626cb3f6];
}

function function_22c79c4675aa5cd9() {
  assert(isPlayer(self));
  return self.var_52f632411cc75d51;
}

function private function_6a00de30f13cfc1a(var_427679230a2c014b, var_4a1d9581626cb3f6, var_3172cc47163b6d34, var_2ec40eb41a3473d8, var_52adf1975ccd29ff, var_1288e7582a6bdb5, var_c1755bc470c6e142, var_37b53ff85831ed1c, var_a48e2baba70253e9, z_offset, var_5c1f800a3c13ca38, var_605d65e3d6cf1cb6, var_9210115993b29b41, var_6f58bdb65b55705a, var_188b36f6a8c963d) {
  var_2717c324692249d9 = function_6fe3ed5569afe36e(var_1288e7582a6bdb5);

  if(!isarray(var_2717c324692249d9) || var_2717c324692249d9.size == 0) {
    logstring("[WAYPOINT OBJECTIVE] Adding [" + var_4a1d9581626cb3f6 + "]: no valid players.");
    return;
  }

  assert(isarray(var_427679230a2c014b), "<dev string:x24>");
  assert(isstring(var_3172cc47163b6d34), "<dev string:x4c>");

  function_c71fc1075773b9c4(var_1288e7582a6bdb5, var_4a1d9581626cb3f6);

  level.var_b7701eca0631a9e9++;
  var_6040dae1232bc9c0 = {
    #array: var_427679230a2c014b
  };
  objective_id = "waypoint_objective_id_" + level.var_b7701eca0631a9e9;
  var_1bdaa4a84f4f1e6 = var_5c1f800a3c13ca38 ? "sync_" + objective_id : undefined;
  var_bad215a60b06e15 = undefined;
  var_4a52784a231affd5 = undefined;

  while(true) {
    if(isarray(var_1288e7582a6bdb5)) {
      var_1288e7582a6bdb5 = function_aa73316886583cc6(var_1288e7582a6bdb5, var_4a1d9581626cb3f6);
    }

    var_b002c58e53b23db9 = 0;
    var_dc4fa75655c6106d = 0;
    var_2717c324692249d9 = function_6fe3ed5569afe36e(var_1288e7582a6bdb5);

    if(!isarray(var_2717c324692249d9)) {
      if(var_4a52784a231affd5) {
        var_bad215a60b06e15 = 1;
        break;
      }

      level utility::waittill_notify_or_timeout(function_874612ea5e9e390f(objective_id), 0.5);
      continue;
    }

    foreach(player in var_2717c324692249d9) {
      if(player && !utility::is_dead_or_dying(player) && player isconnected() && (!isDefined(player.sessionstate) || player.sessionstate == "playing") && player function_c2eeb9e0ffc2533d(var_4a1d9581626cb3f6) != 3) {
        var_dc4fa75655c6106d++;
        var_4a52784a231affd5 = 1;

        if(!isDefined(player function_c2eeb9e0ffc2533d(var_4a1d9581626cb3f6))) {
          player childthread function_e52780920c175c2c(var_6040dae1232bc9c0.array, var_4a1d9581626cb3f6, var_2ec40eb41a3473d8, var_52adf1975ccd29ff, var_c1755bc470c6e142, var_37b53ff85831ed1c, var_a48e2baba70253e9, z_offset, objective_id, var_1bdaa4a84f4f1e6, var_605d65e3d6cf1cb6, var_9210115993b29b41, var_6f58bdb65b55705a, var_188b36f6a8c963d);

          if(var_5c1f800a3c13ca38) {
            var_6040dae1232bc9c0 childthread function_57690f6fb2490a64(var_1bdaa4a84f4f1e6, var_2717c324692249d9);
          }

          var_b002c58e53b23db9 = 1;
        } else if(player function_c2eeb9e0ffc2533d(var_4a1d9581626cb3f6) != 2) {
          var_b002c58e53b23db9 = 1;
        }
      }

      if(getdvarint(@ "hash_2b4dd5d09ed51753", 0)) {
        iprintlnbold("<dev string:x77>" + var_dc4fa75655c6106d + "<dev string:x87>" + var_2717c324692249d9.size);
      }
    }

    if(!var_b002c58e53b23db9) {
      break;
    }

    level utility::waittill_notify_or_timeout(function_874612ea5e9e390f(objective_id), 0.5);
  }

  var_f235eb2ec095382 = function_463dfadacd1dd346(var_1288e7582a6bdb5, var_4a1d9581626cb3f6);
  function_64af4b43f0e2f06c(var_1288e7582a6bdb5, var_4a1d9581626cb3f6);

  if(var_3172cc47163b6d34 && !var_f235eb2ec095382 && !var_bad215a60b06e15) {
    level notify(var_3172cc47163b6d34);
  }
}

function private function_57690f6fb2490a64(var_1bdaa4a84f4f1e6, var_2717c324692249d9) {
  self notify(#"hash_1242ac1a08a9b7a1");
  self endon(#"hash_1242ac1a08a9b7a1");

  while(self.array.size > 0) {
    level waittill(var_1bdaa4a84f4f1e6, waypoint, player);

    if(!arraycontains(var_2717c324692249d9, player)) {
      continue;
    }

    var_67b1b188d101341e = function_f02c63b99c9614c9(self.array, waypoint);

    foreach(player in var_2717c324692249d9) {
      for(i = 0; i <= var_67b1b188d101341e; i++) {
        player notify(#"hash_9b500578b9c9deb8", self.array[i]);
      }
    }

    self.array = utility::array_slice(self.array, var_67b1b188d101341e + 1);
  }
}

function private function_aa73316886583cc6(var_1288e7582a6bdb5, var_4a1d9581626cb3f6) {
  var_cf6e9fbe7341ce68 = [];

  foreach(player in var_1288e7582a6bdb5) {
    state = player function_c2eeb9e0ffc2533d(var_4a1d9581626cb3f6);

    if(state == 3) {
      var_cf6e9fbe7341ce68[var_cf6e9fbe7341ce68.size] = player;
    }
  }

  foreach(player in var_cf6e9fbe7341ce68) {
    var_1288e7582a6bdb5 = arrayremove(var_1288e7582a6bdb5, player);
  }

  if(var_cf6e9fbe7341ce68.size > 0) {
    function_64af4b43f0e2f06c(var_cf6e9fbe7341ce68, var_4a1d9581626cb3f6);
  }

  return var_1288e7582a6bdb5;
}

function function_6fe3ed5569afe36e(var_1288e7582a6bdb5) {
  if(isstring(var_1288e7582a6bdb5)) {
    if(isarray(level.teamdata) && isarray(level.teamdata[var_1288e7582a6bdb5]) && isarray(level.teamdata[var_1288e7582a6bdb5]["players"])) {
      var_2717c324692249d9 = level.teamdata[var_1288e7582a6bdb5]["players"];
    } else {
      return;
    }
  } else if(isstruct(var_1288e7582a6bdb5)) {
    team = var_1288e7582a6bdb5.team;
    squad = var_1288e7582a6bdb5.squad;

    if(!isarray(level.squaddata[team])) {
      return;
    }

    if(!isstruct(level.squaddata[team][squad])) {
      return;
    }

    return level.squaddata[team][squad].players;
  } else if(isPlayer(var_1288e7582a6bdb5)) {
    return [var_1288e7582a6bdb5];
  } else if(isarray(var_1288e7582a6bdb5)) {
    return var_1288e7582a6bdb5;
  } else if(isarray(self.playerparticipants)) {
    return self.playerparticipants;
  } else if(isstruct(self) && self != level && isarray(self.players)) {
    return self.players;
  }

  return level.players;
}

function private function_e52780920c175c2c(var_427679230a2c014b, var_4a1d9581626cb3f6, var_2ec40eb41a3473d8, var_52adf1975ccd29ff, var_c1755bc470c6e142, var_37b53ff85831ed1c, var_a48e2baba70253e9, z_offset, objective_id, var_1bdaa4a84f4f1e6, var_605d65e3d6cf1cb6, var_9210115993b29b41, var_6f58bdb65b55705a, var_188b36f6a8c963d) {
  self.var_1ebe9a29cf4e8dbb[var_4a1d9581626cb3f6] = 1;

  if(!isDefined(self.var_52f632411cc75d51)) {
    self.var_52f632411cc75d51 = [];
  }

  self.var_52f632411cc75d51[var_4a1d9581626cb3f6] = var_427679230a2c014b;
  self endon(#"disconnect");

  if(var_9210115993b29b41) {
    self endon(#"death");
  }

  data = spawnStruct();
  data.var_c1755bc470c6e142 = var_c1755bc470c6e142;
  data.var_37b53ff85831ed1c = var_37b53ff85831ed1c;
  data.var_6f58bdb65b55705a = var_6f58bdb65b55705a ?? 0;
  data.var_188b36f6a8c963d = var_188b36f6a8c963d ?? (0, 0, 0);

  while(var_427679230a2c014b.size > 0 && function_c2eeb9e0ffc2533d(var_4a1d9581626cb3f6) != 3) {
    waypoint = var_427679230a2c014b[0];
    waypoint.data = data;

    if(waypoint.script_flag_wait) {
      level utility::flag_wait(waypoint.script_flag_wait);
    } else {
      var_aa23cefad18cb0ef = waypoint::function_82e30c4150fe2cf4(waypoint, var_52adf1975ccd29ff, var_a48e2baba70253e9, z_offset, var_1bdaa4a84f4f1e6, var_605d65e3d6cf1cb6, var_9210115993b29b41);
      thread function_4750464ab8bd19fc(var_aa23cefad18cb0ef, objective_id, var_52adf1975ccd29ff, var_4a1d9581626cb3f6, var_9210115993b29b41);
      function_10f548925d73e8b8(var_aa23cefad18cb0ef);
      waypoint::function_856d47f59799e471(var_aa23cefad18cb0ef);
      function_d456d14ae115fa2c(var_aa23cefad18cb0ef, var_52adf1975ccd29ff);
    }

    var_427679230a2c014b = arrayremove(var_427679230a2c014b, waypoint);
  }

  if(function_c2eeb9e0ffc2533d(var_4a1d9581626cb3f6) == 3) {
    return;
  }

  if(var_2ec40eb41a3473d8) {
    self notify(var_2ec40eb41a3473d8);
  }

  self.var_1ebe9a29cf4e8dbb[var_4a1d9581626cb3f6] = 2;
  self.var_52f632411cc75d51[var_4a1d9581626cb3f6] = undefined;
}

function private function_d456d14ae115fa2c(var_aa23cefad18cb0ef, var_52adf1975ccd29ff) {
  if(isDefined(var_aa23cefad18cb0ef) && isfunction(var_52adf1975ccd29ff)) {
    var_aa23cefad18cb0ef.origin = undefined;
    self[[var_52adf1975ccd29ff]](var_aa23cefad18cb0ef);
  }
}

function private function_4750464ab8bd19fc(var_aa23cefad18cb0ef, objective_id, var_52adf1975ccd29ff, var_4a1d9581626cb3f6, var_3512e2a58aa1084e, var_9210115993b29b41) {
  var_aa23cefad18cb0ef endon(#"hash_5a5522484fb8382a");

  if(var_9210115993b29b41) {
    utility::waittill_any("cancel_waypoint_objective_handler" + var_4a1d9581626cb3f6, "death", "disconnect");
  } else {
    utility::waittill_any("cancel_waypoint_objective_handler" + var_4a1d9581626cb3f6, "disconnect");
  }

  var_aa23cefad18cb0ef.var_41dcb0656edd85c3 = 1;
  function_d456d14ae115fa2c(var_aa23cefad18cb0ef, var_52adf1975ccd29ff);

  if(objective_id) {
    level notify(function_874612ea5e9e390f(objective_id));
  }

  waypoint::function_856d47f59799e471(var_aa23cefad18cb0ef);
}

function private function_10f548925d73e8b8(var_aa23cefad18cb0ef) {
  self endon(#"disconnect");

  if(var_aa23cefad18cb0ef.var_9210115993b29b41) {
    self endon(#"death");
  }

  var_aa23cefad18cb0ef endon(#"hash_9b500578b9c9deb8");

  while(true) {
    self waittill(#"hash_9b500578b9c9deb8", waypoint);

    if(waypoint == var_aa23cefad18cb0ef.waypoint) {
      break;
    }
  }
}

function private function_64af4b43f0e2f06c(var_1288e7582a6bdb5, var_4a1d9581626cb3f6) {
  var_2717c324692249d9 = function_6fe3ed5569afe36e(var_1288e7582a6bdb5);

  if(!isarray(var_2717c324692249d9)) {
    return;
  }

  foreach(player in var_2717c324692249d9) {
    if(player) {
      if(!isDefined(player.var_1ebe9a29cf4e8dbb)) {
        player.var_1ebe9a29cf4e8dbb = [];
      }

      if(!isDefined(player.var_52f632411cc75d51)) {
        player.var_52f632411cc75d51 = [];
      }

      player.var_1ebe9a29cf4e8dbb[var_4a1d9581626cb3f6] = undefined;
      player.var_52f632411cc75d51[var_4a1d9581626cb3f6] = undefined;
    }
  }
}

function private function_c71fc1075773b9c4(var_1288e7582a6bdb5, var_4a1d9581626cb3f6) {
  var_2717c324692249d9 = function_6fe3ed5569afe36e(var_1288e7582a6bdb5);

  if(!isarray(var_2717c324692249d9) || var_2717c324692249d9.size == 0) {
    return;
  }

  foreach(player in var_2717c324692249d9) {
    if(player) {
      state = player function_c2eeb9e0ffc2533d(var_4a1d9581626cb3f6);
      assert(!isDefined(state));
    }
  }
}

function private function_463dfadacd1dd346(var_1288e7582a6bdb5, var_4a1d9581626cb3f6) {
  var_2717c324692249d9 = function_6fe3ed5569afe36e(var_1288e7582a6bdb5);
  var_f235eb2ec095382 = 1;

  foreach(player in var_2717c324692249d9) {
    if(player && player function_c2eeb9e0ffc2533d(var_4a1d9581626cb3f6) != 3) {
      var_f235eb2ec095382 = 0;
      break;
    }
  }

  return var_f235eb2ec095382;
}

function private function_42090a66c6e40d99(var_3ca8aff3d1e9fc14) {
  struct_array = [];

  for(var_a7e592730ca3725f = utility::getStruct(var_3ca8aff3d1e9fc14, "targetname"); true; var_a7e592730ca3725f = var_4284f14914bb21db) {
    struct_array[struct_array.size] = var_a7e592730ca3725f;

    if(!isDefined(var_a7e592730ca3725f.target)) {
      break;
    }

    var_4284f14914bb21db = utility::getStruct(var_a7e592730ca3725f.target, "targetname");

    if(!isDefined(var_4284f14914bb21db)) {
      assertmsg("<dev string:x9b>" + var_a7e592730ca3725f.target);
      return;
    }
  }

  return struct_array;
}

function private function_2b8eb334b08f85d2() {
  if(!spatial_grid::function_9610dcc083b0f8c8("waypoint_override_pos")) {
    struct_array = utility::getStructArray("waypoint_objective_override_pos", "script_noteworthy");
    spatial_grid::create_category("waypoint_override_pos", 0, 1);

    foreach(struct in struct_array) {
      var_15e0e7353e4bd234 = spawnStruct();
      var_15e0e7353e4bd234.origin = struct.origin;
      var_15e0e7353e4bd234.var_f9e656b1894a327c = int(struct.var_f9e656b1894a327c ?? 0);

      if(isDefined(struct.radius)) {
        var_15e0e7353e4bd234.radiussq = squared(struct.radius);
      }

      spatial_grid::add("waypoint_override_pos", var_15e0e7353e4bd234);
    }
  }
}

function function_ce3c53ff7662012e(origin) {
  results = spatial_grid::query("waypoint_override_pos", origin, 150);

  if(results.size == 0) {
    return;
  }

  var_a2621f468b05d4c3 = undefined;
  closest_distsq = undefined;

  foreach(struct in results) {
    distsq = distancesquared(struct.origin, origin);

    if(struct.radiussq < distsq) {
      continue;
    }

    if(!isDefined(closest_distsq) || distsq < closest_distsq) {
      closest_distsq = distsq;
      var_a2621f468b05d4c3 = struct;
    }
  }

  return var_a2621f468b05d4c3;
}

function private function_874612ea5e9e390f(objective_id) {
  return "waypoint_player_cancelled_notification_" + objective_id;
}

function function_1c6d2e6ae9e577a7() {
  level endon(#"game_ended");

  while(true) {
    if(!getdvarint(@ "hash_c775a59ee27caf99", 0)) {
      waitframe();
      continue;
    }

    for(playerindex = 0; playerindex < level.players.size; playerindex++) {
      player = level.players[playerindex];
      debugtextoffset = (0, 0, 10 * playerindex);
      var_3588a33bc9668195 = "<dev string:xc6>" + player.name;
      var_cc35f8266f2f1505 = player waypoint::function_9d574fd4df1af10f();

      foreach(var_49af60e20ebf8394 in var_cc35f8266f2f1505) {
        waypoint = var_49af60e20ebf8394.waypoint;
        debug::print3d(waypoint.origin + debugtextoffset, waypoint.targetname + "<dev string:xd1>" + (waypoint.radius ?? "<dev string:xdc>") + var_3588a33bc9668195, (1, 0, 0), 1);
        debug::cylinder(waypoint.origin - (0, 0, 25), waypoint.origin + (0, 0, 25), waypoint.radius ?? 15, (1, 0, 0), 1);

        if(var_49af60e20ebf8394.origin != waypoint.origin) {
          debug::print3d(var_49af60e20ebf8394.origin + (0, 0, var_49af60e20ebf8394.z_offset) + debugtextoffset, var_49af60e20ebf8394.waypoint.targetname + var_3588a33bc9668195, (0, 1, 0), 1);
          debug::sphere(var_49af60e20ebf8394.origin, 15, (0, 1, 0), 1);
        }

        var_cda9740372d1f095 = var_49af60e20ebf8394.origin;

        for(i = 0; i < getdvarint(@ "hash_7aa3c7768aec5c84", 5); i++) {
          var_c942709304ebf2e = player function_5cc101312fa3d590(var_cda9740372d1f095, waypoint.origin, "<dev string:xe6>", undefined, 128);

          if(!isvector(var_c942709304ebf2e)) {
            break;
          }

          debug::sphere(var_c942709304ebf2e, 15, (0, 0, 1), 1);
          debug::line(var_cda9740372d1f095, var_c942709304ebf2e, (0, 0, 1), 1);
          var_cda9740372d1f095 = var_c942709304ebf2e;
        }

        debug::line(var_cda9740372d1f095, waypoint.origin, (0, 0, 1), 1);
      }
    }

    wait 1;
  }
}

# /