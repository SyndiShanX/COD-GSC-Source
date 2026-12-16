/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_271b53ab3de88e16.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using scripts\mp\br\gametypes\br_strongholds.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_3c73e783818a9a01;
#using script_4f9ce8d249a99f4a;
#using script_6c9403ef6e857f6e;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using script_c0066ee0cb9ef55;
#using scripts\mp\br\gametypes\br_plunder.gsc;
#using scripts\common\game_utility;
#using scripts\common\script;
#using scripts\common\vehicle;
#using scripts\mp\ai_fortress;
#using scripts\mp\gametypes\activity_manager;
#using scripts\mp\hud_message;

#namespace namespace_7ad818db81fb3919;

function brtask_getspawndata(data) {
  level.poiprops = spawnStruct();
  level.poiprops.circleradius = getdvarint(@ "hash_35e83d2a6cda99b8", 2000);
  level.poiprops.pointradius = getdvarint(@ "hash_b3b453252c46e3b0", 1000);
  level.poiprops.pointradiussq = level.poiprops.pointradius * level.poiprops.pointradius;
  level.poiprops.var_3afcdbbcf79cc9cc = getdvarfloat(@ "hash_75c1cf1a1116077d", 0.65);
  level.poiprops.headicon = "ui_map_icon_boss_juggernaut";
  level.poiprops.uavcapture = getdvarint(@ "hash_b22e8fbab2a4e00a", 0);
  data.createfunc = &function_5aee551df753930c;
}

function function_5aee551df753930c(activity, owner) {
  task = dmz_task_utils::task_create(activity);
  task.owner = owner;
  owner.task = task;
  task.players = [];
  task.funcs["onInit"] = &function_37d4b95d3e1180d7;
  task.funcs["onPlayerAssigned"] = &brtask_onplayerassigned;
  task.funcs["onPlayerJoined"] = &function_9a363786547c3625;
  task.funcs["onPlayerRemoved"] = &function_7966b33723901f40;
  task.funcs["onTeamStart"] = &function_4fbb472bfdc1b064;
  task.funcs["onPlayerExitVolume"] = &function_ad6626bf13f762d6;
  task.funcs["onPlayerExitTimeout"] = &brtask_onplayerexittimeout;
  task.funcs["onPlayerReenterVolume"] = &function_3ad70e0121afeff7;
  task.ref = "br_poi";
  task.refindex = br_contract_manager::getquesttableindex(task.ref);
  task.spawntrap = 0;
  task.tier = task.owner br_strongholds::function_999adf66330f4aa8();

  if(task.tier == "black") {
    task.mission_index = 20;
    task.mission_complete = 21;
    task.mission_fail = 36;
    task.mission_fail_warning = 0;
  } else {
    task.mission_index = 20;
    task.mission_complete = 21;
    task.mission_fail = 36;
    task.mission_fail_warning = 0;
  }

  return task;
}

function function_37d4b95d3e1180d7() {
  task = self;
  task.activity.origin = task.owner.origin;
  circlelocation = task.owner.missiontrigger.origin;
  task.circlecenter = circlelocation;
  task.circleradius = level.poiprops.circleradius;

  if(level.var_bd4bf3163e536461) {
    task.owner.var_dc130884eab4ddf4 = 1;
    circleradius = getdvarint(@ "hash_456cced132e54c3d", 138);
    task.owner.secondarytrigger = spawn("trigger_radius", task.owner.loadout[0].origin, 0, circleradius, 62);
    var_1213eb89af5eb = task.owner.secondarytrigger.origin;
    vfxscriptable = spawn("script_model", var_1213eb89af5eb);
    vfxscriptable setModel("stronghold_control_point");
    vfxscriptable.angles = task.owner.loadout[0].angles;
    vfxscriptable setscriptablepartstate("flag", "idle");
    task.owner.secondarytrigger.vfxnamemod = vfxscriptable;
  }
}

function brtask_onplayerassigned(teamname, player) {
  task = self;
  var_7537e34d05ee8017 = namespace_e4660467b9c59405::isaigameparticipant(player);

  if(level.poiprops.uavcapture) {
    task namespace_a69d9116df130921::brtask_onplayerassigned(teamname, player, 1);
    task.holdpoint.var_ce60d75c005d4ea6 = 1;
    task.holdpoint.var_4107a3e26829739 = 1;
  }

  ai_fortress::function_6afabfde369e039c(task.owner, 1);
  task thread activity_manager::function_e7c5a361b3642470(task.owner.missiontrigger, 9000);

  if(!task.owner.spawnedboss) {
    task.owner notify(#"hash_5a37e7d305f6448a");
    task.owner waittill(#"hash_2174523118b37d83");
  }

  task.target = task.owner.var_7122779b17a63699[randomint(task.owner.var_7122779b17a63699.size)];

  if(!task.var_33bbbf043b9b9c14) {
    task.var_33bbbf043b9b9c14 = 1;
    task thread function_2c64d15428998b28();
    task function_47d2f8e5307f5100();
    players = [player];
    br_strongholds::function_126ff0458ad4d383("blacksite_jugg_warn", players);
  }

  if(var_7537e34d05ee8017) {
    task thread function_26bcaac92e9ff923();
    task function_9a363786547c3625(player);
    return;
  }

  task thread function_26bcaac92e9ff923(player);
  task thread function_b9415f2f47afea88(player);
  task dmz_task_utils::function_678cd11cba7c85a9(teamname);
  task function_9a363786547c3625(player);
}

function function_9a363786547c3625(player) {
  task = self;

  if(!isDefined(function_f02c63b99c9614c9(task.players, player))) {
    size = task.players.size;
    task.players[size] = player;
  }

  if(level.poiprops.uavcapture) {
    namespace_a69d9116df130921::function_a7abfcfe746c1544(player, 1);
  }

  var_7537e34d05ee8017 = namespace_e4660467b9c59405::isaigameparticipant(player);

  if(var_7537e34d05ee8017) {
    return;
  }

  var_da759e0bfcdfca64 = player getclientomnvar("ui_br_stronghold_mission");

  if(isDefined(task.target)) {
    players = task.players;

    if(isDefined(task.players)) {
      if(randomint(100) > 50) {
        br_strongholds::function_126ff0458ad4d383("blacksite_jugg_defend", players);
      } else {
        br_strongholds::function_126ff0458ad4d383("blacksite_jugg_engage", players);
      }
    }
  }

  player thread hud_message::showsplash("stronghold_operation_person_of_interest");
  wait 4;

  if(!isDefined(player) || !arraycontains(task.players, player)) {
    return;
  }

  if(var_da759e0bfcdfca64 == player getclientomnvar("ui_br_stronghold_mission")) {
    player setclientomnvar("ui_br_stronghold_mission", task.mission_index);

    if(!level.var_81d461e4adce8641) {
      player setclientomnvar("ui_br_stronghold_mission_timer", 0);
      return;
    }

    player setclientomnvar("ui_br_stronghold_mission_timer", task.endtime);
  }
}

function function_7966b33723901f40(player) {
  task = self;
  var_7537e34d05ee8017 = namespace_e4660467b9c59405::isaigameparticipant(player);
  task.players = arrayremove(task.players, player);

  if(var_7537e34d05ee8017) {
    return;
  }

  if(level.poiprops.uavcapture) {
    namespace_a69d9116df130921::function_4c802cd0e12e5637(player, 1);
  }

  player setclientomnvar("ui_br_stronghold_mission", task.mission_fail);
}

function function_4fbb472bfdc1b064(teamname) {
  assert(1, "<dev string:x24>");
}

function function_f5aad6322cfdcddd(teamname, omnvarstate, var_de842d2c91f1f8f6, var_9ce7d5867665cad2) {
  task = self;
  var_42644bc26d45bf56 = arraycontains(task.teams, teamname);
  var_654ea1bf1f6b99d1 = player::getteamarray(teamname);

  if(!level.poiprops.uavcapture || var_9ce7d5867665cad2) {
    teaminfo = level.var_f9ba6d6273c5cc67.teamsinfo[teamname];

    if(isDefined(teaminfo)) {
      teaminfo.activities = arrayremove(teaminfo.activities, task.activity.id);
      teaminfo.active = 0;
    }
  }

  foreach(player in var_654ea1bf1f6b99d1) {
    if(namespace_e4660467b9c59405::isaigameparticipant(player)) {
      continue;
    }

    if(omnvarstate == task.mission_complete) {
      player thread hud_message::showsplash("stronghold_operation_person_of_interest_completed");
      player setclientomnvar("ui_br_stronghold_mission", omnvarstate);
      continue;
    }

    var_82779679d64b827d = player getclientomnvar("ui_br_stronghold_mission");

    if(var_42644bc26d45bf56 || var_82779679d64b827d == 19) {
      if(var_de842d2c91f1f8f6) {
        player thread hud_message::showsplash("stronghold_operation_person_of_interest_failed");
      }

      player setclientomnvar("ui_br_stronghold_mission", 36);
    }
  }
}

function function_ad6626bf13f762d6(player) {
  task = self;
  player.var_5111d0ec51f4ab00 = 1;
  var_7537e34d05ee8017 = namespace_e4660467b9c59405::isaigameparticipant(player);

  if(!var_7537e34d05ee8017) {
    player setclientomnvar("ui_br_stronghold_mission", task.mission_fail_warning);
  }

  exittimeout = gettime() + 9000;

  if(!var_7537e34d05ee8017) {
    player setclientomnvar("ui_br_stronghold_mission_timer", exittimeout);
  }
}

function function_3ad70e0121afeff7(player) {
  task = self;
  player.var_5111d0ec51f4ab00 = undefined;
  var_7537e34d05ee8017 = namespace_e4660467b9c59405::isaigameparticipant(player);

  if(!var_7537e34d05ee8017) {
    player setclientomnvar("ui_br_stronghold_mission", task.mission_index);

    if(!level.var_81d461e4adce8641) {
      player setclientomnvar("ui_br_stronghold_mission_timer", 0);
      return;
    }

    player setclientomnvar("ui_br_stronghold_mission_timer", task.endtime);
  }
}

function brtask_onplayerexittimeout(player) {
  task = self;
  task function_7966b33723901f40(player);

  if(level.poiprops.uavcapture) {
    namespace_a69d9116df130921::function_4c802cd0e12e5637(player, 1);
  }

  player.var_5111d0ec51f4ab00 = undefined;
  player.var_4f29940bf9ecfd79 = undefined;

  if(isDefined(level.var_18933116083e8076)) {
    task[[level.var_18933116083e8076]](player);
  }
}

function private function_3d1ab362e291fc4e(teamname, failed = 0, var_9ce7d5867665cad2 = 0) {
  task = self;
  task notify(#"hash_b34b1493e2094a8f");

  if(!level.poiprops.uavcapture || var_9ce7d5867665cad2) {
    ai_fortress::function_5b84b41b9159ad3f(task.owner);
  }

  deletetask = 0;
  fortress = task.owner;
  teams = task.teams;

  if(isDefined(fortress.var_861420630ba9b002)) {
    teams = arraycombineunique(teams, fortress.var_861420630ba9b002);
  }

  foreach(team in teams) {
    teamcompleted = 0;

    if(isDefined(teamname)) {
      teamcompleted = team == teamname;
    }

    omnvarstate = task.mission_fail;

    if(teamcompleted) {
      deletetask = 1;
      omnvarstate = task.mission_complete;
    }

    task function_f5aad6322cfdcddd(team, omnvarstate, failed, var_9ce7d5867665cad2);
  }

  if(isDefined(task.headicon)) {
    deleteheadicon(task.headicon);
  }

  if(!level.poiprops.uavcapture || var_9ce7d5867665cad2) {
    task.players = [];
    task.teams = [];
    task dmz_task_utils::function_e23cad864e9e2023();
    task dmz_task_utils::function_3ff46488beb193c7();

    if(!isDefined(failed)) {
      failed = 0;
    }

    task.starttime = undefined;

    if(task.activity.tasks.size >= 1 && (deletetask || failed)) {
      task.owner.missiontrigger notify(#"activity_ended");
      level.var_f9ba6d6273c5cc67.activities[task.activity.id] = undefined;
      task.activity.tasks = undefined;
    }
  }

  if(isDefined(level.var_d07dd9893f7e474b)) {
    task.owner[[level.var_d07dd9893f7e474b]](teamname, !failed);
  }

  if(level.var_bd4bf3163e536461 && omnvarstate == task.mission_complete) {
    task.owner thread activity_manager::function_93138313116d2f3e(task.owner.missiontrigger, "hold");
  }
}

function function_26bcaac92e9ff923(player) {
  task = self;

  if(!level.var_81d461e4adce8641) {
    return;
  }

  if(task.ticking) {
    return;
  }

  level endon(#"game_ended");
  task endon(#"hash_b34b1493e2094a8f");
  task.owner.missiontrigger endon(#"deleted");
  task.owner.missiontrigger endon(#"activity_ended");
  waittime = task.owner.var_32ef3f20015bb872[0];
  task.ticking = 1;
  task.starttime = gettime();
  task.endtime = task.starttime + waittime * 1000;
  wait waittime;
  player.var_5111d0ec51f4ab00 = undefined;
  player.var_4f29940bf9ecfd79 = undefined;
  task thread function_3d1ab362e291fc4e(undefined, 1);
}

function function_b9415f2f47afea88(player) {
  task = self;
  level endon(#"game_ended");
  task endon(#"hash_b34b1493e2094a8f");

  if(level.var_69579ddd45aa87e3 && task.owner.isblacksite) {
    return;
  }

  task.owner.missiontrigger endon(#"deleted");
  task.owner.missiontrigger endon(#"activity_ended");
  origin = task.activity.origin + (0, 0, 40);

  while(br_circle_util::ispointinmulticircledanger(origin) || br_circle_util::function_3199bf5530fd0bc2(origin)) {
    wait 0.5;
  }

  player.var_5111d0ec51f4ab00 = undefined;
  player.var_4f29940bf9ecfd79 = undefined;
  task thread function_3d1ab362e291fc4e(undefined, 1, 1);
}

function function_dca6e44c20f87237(dropstruct, player, fortress) {
  task = self;

  if(!level.poiprops.uavcapture) {
    fortress br_strongholds::function_fb5fbbc2fcf4a080(player, undefined, "directional_uav", 0);
  }

  rewardcash = task.activity.cashreward;

  foreach(player in teams::getteamdata(player.team, "players")) {
    player br_plunder::playerplunderpickup(rewardcash);
    player br_plunder::function_d7efc5a9b599e020(1, rewardcash);
  }

  teamindex = function_f02c63b99c9614c9(level.allteamnamelist, player.team);

  foreach(player in level.players) {
    if(getdvarint(@ "hash_90582331a88cc477", 0)) {
      player thread hud_message::showsplash("stronghold_complete_no_gamertags_blacksite");
    } else {
      player thread hud_message::showsplash("stronghold_complete_blacksite", teamindex);
    }

    br_public::brleaderdialogplayer("blacksite_clear", player);
  }

  if(!fortress.isblacksite) {
    player br_strongholds::function_e0fc600c4a7ef0ec(dropstruct, player::getteamarray(player.team, 0));
  }
}

function function_2c64d15428998b28() {
  task = self;
  task endon(#"hash_b34b1493e2094a8f");
  task.target waittill(#"death");
  ent = task.target.lastattacker;
  player = ent;

  if(ent vehicle::is_vehicle() && isDefined(ent.owner)) {
    player = ent.owner;
  }

  isvalidplayer = isPlayer(player) && isalive(player);

  if(isvalidplayer) {
    dropstruct = pickups::function_f71dd588dc4f6288();
    function_5e83247c1c9df39e(dropstruct, task.target, player);
    dmz_task_utils::function_59e5c04599d5a456(task, player);
    task thread function_dca6e44c20f87237(dropstruct, player, task.owner);
    task thread function_3d1ab362e291fc4e(player.team);
    return;
  }

  task thread function_3d1ab362e291fc4e(undefined, 1);
}

function function_47d2f8e5307f5100() {
  task = self;
  task.headicon = createheadicon(task.target);
  setheadiconenemyimage(task.headicon, level.poiprops.headicon);
  setheadicondrawthroughgeo(task.headicon, 1);
  setheadiconsnaptoedges(task.headicon, 0);
  setheadiconmaxdistance(task.headicon, 2048);
  setheadiconnaturaldistance(task.headicon, 30);
  setheadiconzoffset(task.headicon, 10);
}

function function_5e83247c1c9df39e(dropstruct, boss, player) {
  script::demoforcesre("GetScriptCacheContents does not work with the common item system. Create script key to spawn items if needed.");
  var_4b690f9c53d2a12b = getdvarint(@ "hash_623a5fbf8a2eda3e", 1);
  var_973cb68cab23750d = getdvarint(@ "hash_763d715ff5888239", 0);

  if(var_973cb68cab23750d) {
    spawnoptions = namespace_9d8e359c3b1041e5::function_39104c6ed6c82786(boss.origin, boss.angles);
    spawned = namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc("brloot_killstreak_auav", undefined, spawnoptions);

    if(isDefined(spawned)) {
      spawned setscriptablepartstate("brloot_killstreak_auav", "dropped");
    }
  }
}

function function_e7a6f96cdb3feed2(dropstruct, boss, var_5ae955b3e041565) {
  count = undefined;

  foreach(lootdrop in var_5ae955b3e041565) {
    count = level.br_pickups.counts[lootdrop];
    spawnoptions = namespace_9d8e359c3b1041e5::function_39104c6ed6c82786(boss.origin, boss.angles);
    spawned = namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc(lootdrop, count, spawnoptions);

    if(isDefined(spawned)) {
      spawned setscriptablepartstate(lootdrop, "dropped");
    }
  }
}

function brtask_onplayerkilled(deathdata) {
  if(!isDefined(level.var_3333b48fc74218b1) || level.var_3333b48fc74218b1 <= 0) {
    return;
  }

  fortress = ai_fortress::function_386da8b7d1afe346(deathdata.victim.origin);

  if(!isDefined(fortress)) {
    return;
  }

  if(fortress.isblacksite && activity_manager::function_6ca6a856d360b94e(self.team, fortress)) {
    task = fortress.task;

    if(isDefined(task) && isDefined(task.target)) {
      if(isDefined(task.players)) {
        players = task.players;

        if(deathdata.victim br_public::isplayerinorgoingtogulag()) {
          players = arrayremove(task.players, deathdata.victim);
        }

        var_63af27e6f9ffaf9c = [];

        foreach(player in players) {
          if(player.team == deathdata.victim.team && player != deathdata.victim) {
            var_63af27e6f9ffaf9c[var_63af27e6f9ffaf9c.size] = player;
          }
        }

        if(players.size > 0) {
          if(var_63af27e6f9ffaf9c.size > 0) {
            br_strongholds::function_126ff0458ad4d383("blacksite_jugg_single_kill", players);
            return;
          }

          if(var_63af27e6f9ffaf9c.size <= 0) {
            br_strongholds::function_126ff0458ad4d383("blacksite_jugg_team_kill", players);
          }
        }
      }
    }
  }
}