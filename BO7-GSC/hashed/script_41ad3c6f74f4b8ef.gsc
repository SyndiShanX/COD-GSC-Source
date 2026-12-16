/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_41ad3c6f74f4b8ef.gsc
**********************************************/

#using script_4f9ce8d249a99f4a;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace fogofwar;

function init() {
  var_a079008a2c64aebc = getdvarint(@ "bg_fogofwar_enabled", 0);

  if(!var_a079008a2c64aebc) {
    return;
  }

  function_38911936d5717acc();
  isenabled = fogofwar_isenabled();

  if(isenabled) {
    assert(!isDefined(level.br_fogofwar));
    level.br_fogofwar = spawnStruct();
    setupdvars();
    function_b4620d87693a7dc2();
    function_4a979ab7928f9e0c();
    thread setupthreads();
  }
}

function private setupdvars() {
  assert(isDefined(level.br_fogofwar));
  fogofwardata = level.br_fogofwar;
  fogofwardata.var_3cca9ef2eacfeb2f = getdvarint(@ "hash_ba99b30c43797bf2", 1);
  fogofwardata.var_766c738ec011ddb7 = getdvarint(@ "hash_4cb4ea83e8060b82", 1);
  fogofwardata.var_8e93e8910ca150b9 = getdvarint(@ "hash_d79899fb31780dea", 1);
  fogofwardata.var_c659d200aee5fed = getdvarint(@ "hash_5ea4ad60f090ee37", 1);
  fogofwardata.var_264f76d844f58845 = getdvarint(@ "hash_ba74fc72d7d594e6", 1);
  fogofwardata.var_a0066b6b4aec5f3a = getdvarint(@ "hash_98c4a3109144121b", 2500);
  fogofwardata.var_23a39fba22ebb183 = getdvarint(@ "hash_4079e628d612e7fc", 1);
  fogofwardata.var_6710a17632338474 = getdvarint(@ "hash_528d3a63b8e9ad35", 7500);
  fogofwardata.var_eed775bbc2f0a322 = getdvarint(@ "hash_23238b7a801bc4e", 1);
  fogofwardata.var_110777bc17513a57 = getdvarint(@ "hash_3242683c6dc0c163", 7500);
  fogofwardata.var_ea440a95fb79844a = getdvarint(@ "hash_d84a5db8eef27031", 1);
  fogofwardata.var_13b9074ddc026ff = getdvarint(@ "hash_128e08907c53a30a", 7500);
  fogofwardata.var_d5bd5c5d307c2aee = getdvarint(@ "hash_2bd61a5869101c82", 5000);

  fogofwardata.debugenabled = getdvarint(@ "hash_197051aa098b3b90", 0);
  fogofwardata.debugupdateinterval = getdvarint(@ "hash_818b3acd4899a919", 10);
}

function private function_b4620d87693a7dc2() {
  assert(isDefined(level.br_fogofwar));
  fogofwardata = level.br_fogofwar;
  fogofwardata.versions = spawnStruct();
  fogofwardata.versions.regions = [];
  fogofwardata.versions.pois = [];
}

function private setupforplayer() {
  player = self;
  fogofwardata = level.br_fogofwar;
  clientnum = player getentitynumber();
  function_de95983f0bef12fb(clientnum);
  mapname = level.mapname;
  var_714184189c36f5d9 = 0;

  if(isDefined(fogofwardata.versions.regions[mapname])) {
    var_714184189c36f5d9 = fogofwardata.versions.regions[mapname].size;
    assert(var_714184189c36f5d9 == fogofwardata.versions.pois[mapname].size);
  }

  playerdataversion = function_c3643c38edd4bf23(clientnum);
  assert(playerdataversion >= 1);

  if(var_714184189c36f5d9 >= playerdataversion) {
    for(versionidx = playerdataversion - 1; versionidx < fogofwardata.versions.regions[mapname].size; versionidx++) {
      foreach(region in fogofwardata.versions.regions[mapname][versionidx]) {
        fogofwar_reset(clientnum, region, -1, 2);
      }

      foreach(poi in fogofwardata.versions.pois[mapname][versionidx]) {
        fogofwar_reset(clientnum, -1, poi, 2);
      }
    }

    function_50d6867e35b615ef(clientnum, var_714184189c36f5d9 + 1);
  }
}

function private function_4a979ab7928f9e0c() {
  foreach(player in level.players) {
    player setupforplayer();
  }
}

function private setupthreads() {
  fogofwardata = level.br_fogofwar;

  thread debug_think();

  if(fogofwardata.var_3cca9ef2eacfeb2f) {
    thread think();
    level utility::waittill_any("prematch_done", "prematch_over");
  } else {
    level utility::waittill_any("prematch_done", "prematch_over");
    thread think();
  }

  thread uav_think();
  thread uav_tower_think();
  thread helper_drone_think();

  foreach(player in level.players) {
    player thread poi_first_visit_think();
  }
}

function private think() {
  level endon(#"game_ended");
  fogofwardata = level.br_fogofwar;
  var_506dfabc6577dd01 = gettime();

  while(true) {
    foreach(player in level.players) {
      clientnum = player getentitynumber();

      if(!fogofwar_isinitialized(clientnum)) {
        player setupforplayer();
      }

      iscomplete = fogofwar_iscomplete(clientnum);

      if(iscomplete) {
        continue;
      }

      if(getdvarint(@ "hash_63a6ae1db0e57d7", 0)) {
        if(utility::issharedfuncdefined(#"hash_a0522d1ad778a788", #"should_play_intro")) {
          if([[utility::getsharedfunc(#"hash_a0522d1ad778a788", #"should_play_intro")]]()) {
            utility::flag_wait("flag_dungeon_intro_complete");
          }
        }
      }

      onground = !fogofwardata.var_766c738ec011ddb7 || player isonground();
      playerisswimming = player isswimming();
      invalidvehicle = player vehicle::is_in_vehicle() && (!fogofwardata.var_766c738ec011ddb7 || !player.vehicle vehicle::ishelicopter());
      var_6c142e3869608a7a = !fogofwardata.var_8e93e8910ca150b9 || !level.ignorescoring;
      isalive = player::isreallyalive(player);

      if(utility::issharedfuncdefined(#"hash_a0522d1ad778a788", #"isplayeringulag")) {
        ingulag = player[[utility::getsharedfunc(#"hash_a0522d1ad778a788", #"isplayeringulag")]]();
      } else {
        ingulag = 0;
      }

      if(var_6c142e3869608a7a && (onground || invalidvehicle || playerisswimming) && isalive && !ingulag) {
        regionscompleted = function_fb04826a47a2e4dc(clientnum);

        if(gettime() > var_506dfabc6577dd01) {
          function_ffb8e128700c7f67(clientnum);
          var_506dfabc6577dd01 = gettime() + fogofwardata.var_d5bd5c5d307c2aee;
        }

        player function_eeb1434835625ddb(regionscompleted);
      }
    }

    waitframe();
  }
}

function private uav_think() {
  level endon(#"game_ended");
  fogofwardata = level.br_fogofwar;

  while(true) {
    level waittill(#"hash_fc9491904a48b49d", uavowner, uavtype);

    if(fogofwardata.var_23a39fba22ebb183 && (uavtype == "uav" || uavtype == "directional_uav")) {
      team = level.teamdata[uavowner.team];

      if(isDefined(team)) {
        foreach(player in team["players"]) {
          player function_746a37cdc28a7b74(uavowner.origin, fogofwardata.var_6710a17632338474, 1);
        }
      }
    }
  }
}

function private uav_tower_think() {
  level endon(#"game_ended");
  fogofwardata = level.br_fogofwar;

  while(true) {
    level waittill(#"hash_ca096a6d1d46bd9", tower);

    if(fogofwardata.var_eed775bbc2f0a322) {
      team = level.teamdata[tower.activeteam];

      if(isDefined(team)) {
        foreach(player in team["players"]) {
          player function_746a37cdc28a7b74(tower.origin, fogofwardata.var_110777bc17513a57, 1);
        }
      }
    }
  }
}

function private helper_drone_think() {
  level endon(#"game_ended");
  fogofwardata = level.br_fogofwar;

  while(true) {
    level waittill(#"hash_d402c51c2af20ca6", var_23cce93823e1725b, helperdronetype);

    if(fogofwardata.var_264f76d844f58845 && helperdronetype == "scrambler_drone_guard") {
      foreach(teamname, teamdata in level.teamdata) {
        if(teamname != var_23cce93823e1725b.team) {
          foreach(player in teamdata["players"]) {
            player function_746a37cdc28a7b74(var_23cce93823e1725b.origin, fogofwardata.var_a0066b6b4aec5f3a, 2);
          }
        }
      }
    }
  }
}

function private poi_first_visit_think() {
  player = self;
  level endon(#"game_ended");
  player endon(#"disconnect");
  fogofwardata = level.br_fogofwar;

  while(true) {
    player waittill(#"hash_1fc38fa4e3ef577a");

    if(fogofwardata.var_ea440a95fb79844a) {
      player function_746a37cdc28a7b74(player.origin, fogofwardata.var_13b9074ddc026ff, 1);
    }
  }
}

function private function_746a37cdc28a7b74(origin, radius, tilestate) {
  player = self;
  clientnum = player getentitynumber();

  if(!fogofwar_isinitialized(clientnum)) {
    return;
  }

  regionscompleted = function_e3d819094290e125(clientnum, origin, radius, tilestate);
  player function_eeb1434835625ddb(regionscompleted);
}

function private function_eeb1434835625ddb(regionscompleted) {
  player = self;
  fogofwardata = level.br_fogofwar;

  if(regionscompleted && fogofwardata.var_c659d200aee5fed) {
    for(regioncomplete = 0; regioncomplete < regionscompleted; regioncomplete++) {
      if(utility::issharedfuncdefined(#"hash_a0522d1ad778a788", #"hash_cb519eda4cd9c06b")) {
        player[[utility::getsharedfunc(#"hash_a0522d1ad778a788", #"hash_cb519eda4cd9c06b")]](#"br_fogofwar_region_completed");
      }
    }
  }
}

function private debug_think() {
  level endon(#"game_ended");
  fogofwardata = level.br_fogofwar;

  while(true) {
    setupdvars();

    if(fogofwardata.debugenabled) {
      function_4a34509c3973c9c0();
    }

    for(deferredframe = 0; deferredframe < fogofwardata.debugupdateinterval; deferredframe++) {
      waitframe();
    }
  }
}

# /