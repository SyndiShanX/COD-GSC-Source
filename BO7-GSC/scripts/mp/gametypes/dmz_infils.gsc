/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\dmz_infils.gsc
***********************************************/

#using scripts\common\anim;
#using scripts\common\utility;
#using scripts\mp\anim;
#using scripts\mp\gamelogic;
#using scripts\mp\gametypes\br_gametype_dmz;
#using scripts\mp\utility\debug;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\infilexfil;
#using scripts\mp\utility\inventory_utility;
#using scripts\mp\utility\lui_game_event_aggregator;
#using scripts\mp\utility\player;
#using scripts\mp\utility\teams;

#namespace dmz_infils;
#using_animtree("script_model");

function dmzinfil_init() {
  if(getdvarint(@ "hash_ff65c25889692db8", 0) == 1) {
    return;
  }

  if(getdvarint(@ "hash_9c43b60485fbd92e", 0) == 1) {
    if(!level.var_fd20745a67b1343c) {
      level thread function_96564d36ad8ce6e7();
    }

    return;
  }

  level.dmzinfil_enabled = 1;
  lui_game_event_aggregator::registeronluieventcallback(&function_ae183ad3a1fd5786);
  level.var_f431229b6f925b02 = getdvarint(@ "hash_b4dd40c7e16f3a0d", 1);
  level.var_1fe251a0816de48a = getdvarint(@ "hash_4788d52ad8b0d95b", 3);
  level.var_6bdcf34a4ea35e8a = getdvarint(@ "hash_bc48245cbef08083", 10);
  level.var_3b1cc9b4d59d7d99 = getdvarint(@ "hash_966200778cf1b8aa", 0);
  level.var_f38c267552b027a2 = getdvarint(@ "hash_1e69ef33b46f5773", 400);
  level.var_2b44c115f17a013c = getdvarint(@ "hash_403f394c8232fdb1", 0);
  level.var_66cdc5579177084c = getdvarint(@ "hash_b6a86be8437bb573", 5);
  level.var_34e09e6649b268 = getdvarint(@ "hash_f5a76c762ab2ad27", -1);
  level.var_4eb03954d393a16e = [];
  level.var_65957518390e3d2a = &function_1850a9749b8a371a;

  foreach(team in level.teamnamelist) {
    level.requiredplayercount[team] = 0;
  }

  level.prematchperiod = getdvarint(@ "scr_game_graceperiod", 60);
  infilduration = getanimlength(%iw9_mp_dmz_infil_player1_cam);
  level.matchcountdowntime = infilduration + level.var_66cdc5579177084c;
  level.prematchperiodend = infilduration + level.var_66cdc5579177084c;
  level.var_32c259410c9fde3f = getanimlength(%iw9_mp_dmz_infil_player1_intro);
  level.var_32c259410c9fde3f += getanimlength(%iw9_mp_dmz_infil_player1_exit);
  level.var_32c259410c9fde3f += level.var_66cdc5579177084c;
  thread gamelogic_mp::matchstarttimer("match_starting_in", level.prematchperiod + level.prematchperiodend);

  if(getdvarint(@ "hash_617f9fc340dd3ac6", 0) == 1) {
    level thread function_53678bd958837243();
  }

  function_f9754f76b70a31f2();
  level thread function_9f7aa1a12ade6d14();
}

function function_ae183ad3a1fd5786(channel, val) {
  if(channel == "ui_dmz_mission_overlay") {
    self.var_bd7fff5fc65bde1c = 1;
  }
}

function function_96564d36ad8ce6e7() {
  level.infilcompleted = 1;
  level waittill(#"match_start_real_countdown");
  level thread function_4893b52515f3303e();
}

function function_53678bd958837243() {
  wait 10;

  foreach(point in level.startpoints) {
    level thread function_7d67bf55c507b79a(point.origin);

    if(isDefined(point.target)) {
      ent = utility::getStruct(point.target, "targetname");
      level thread function_7d67bf55c507b79a(ent.origin);

      if(isDefined(ent.target)) {
        ent = utility::getStruct(ent.target, "targetname");
        level thread function_7d67bf55c507b79a(ent.origin);
      }
    }
  }
}

function function_7d67bf55c507b79a(pos) {
  color = (randomfloat(1), randomfloat(1), randomfloat(1));
  interval = 1;

  while(true) {
    level thread debug::drawsphere(pos, 32, interval, color);
    wait interval;
  }
}

function function_1850a9749b8a371a() {
  var_5b44f7327973c534 = getdvarint(@ "hash_753d5d5f25ef4ef3", 1) == 1;

  if(!isDefined(level.var_59938a4fb959d157)) {
    level.var_59938a4fb959d157 = gettime();
  }

  if(!isDefined(level.var_6bf3e7b03a6894be)) {
    level.var_6bf3e7b03a6894be = gettime();
  } else {
    level.var_69790ceda947aa2b = gettime();
  }

  streamcomplete = 0;
  lobbysize = function_e2939bfa2e5a9527();

  if(level.players.size < lobbysize) {
    level.var_59938a4fb959d157 = gettime();
    return 0;
  }

  if(gettime() - level.var_59938a4fb959d157 < level.var_f38c267552b027a2) {
    return 0;
  }

  if(level.players.size > 0) {
    streamcomplete = 1;

    foreach(team in level.teamnamelist) {
      players = teams::getteamdata(team, "players");

      foreach(player in players) {
        if(var_5b44f7327973c534 && !player ispredictedstreamposready()) {
          streamcomplete = 0;
          break;
        }

        if(!player.pers["streamSyncComplete"] || player.model == "") {
          if(!player.pers["streamSyncComplete"]) {
            if(!isDefined(player.var_6b016f3c25b5aa46)) {
              player.var_6b016f3c25b5aa46 = gettime();
            } else {
              player.var_344d246a87b8c103 = gettime();
            }
          }

          if(player.model == "") {
            if(!isDefined(player.var_788c96dd615b6f58)) {
              player.var_788c96dd615b6f58 = gettime();
            } else {
              player.var_d6a5994e9a5f1da9 = gettime();
            }
          }

          streamcomplete = 0;
          break;
        }
      }

      if(!streamcomplete) {
        break;
      }
    }
  }

  return streamcomplete;
}

function function_9f7aa1a12ade6d14() {
  level waittill(#"match_start_real_countdown");
  level thread function_4893b52515f3303e();

  if(isDefined(level.var_6bf3e7b03a6894be)) {
    logstring("<dev string:x24>" + level.var_6bf3e7b03a6894be);
  }

  if(isDefined(level.var_69790ceda947aa2b)) {
    logstring("<dev string:x51>" + level.var_69790ceda947aa2b);
  }

  foreach(teamname in level.teamnamelist) {
    teamcount = teams::getteamdata(teamname, "teamCount");

    if(teamcount) {
      level thread function_a3758aeadae30aab(teamname, "dmz_infil_");
    }
  }

  while(true) {
    if(getdvarint(@ "scr_test_dmzinfil", 0) == 1) {
      foreach(teamname in level.teamswithplayers) {
        function_a3758aeadae30aab(teamname, "<dev string:x7c>");
      }

      setDvar(@ "scr_test_dmzinfil", 0);
    }

    if(getdvarint(@ "hash_5265d7653ffa2075", 0) == 1) {
      level thread function_48f3ddc8d5579d98();
      setDvar(@ "hash_5265d7653ffa2075", 0);
    }

    if(getdvarint(@ "hash_36d8fafa1638eac", 0) == 1) {
      level thread function_68cee76353f2a170();
      setDvar(@ "hash_36d8fafa1638eac", 0);
    }

    if(getdvarint(@ "hash_449f5bb718a70589", 0) != 0) {
      level thread function_fc76abeee9919e4e(getdvarint(@ "hash_449f5bb718a70589", 0));
      setDvar(@ "hash_449f5bb718a70589", 0);
    }

    if(getdvarint(@ "hash_59ece44a02195133", 0) == 1) {
      level.var_e2d86942743acd5 = 1;
      setDvar(@ "hash_59ece44a02195133", 0);
    }

    wait 1;
  }
}

function function_4893b52515f3303e() {
  level notify(#"hash_f1bd6cb1d9973871");
  setomnvar("ui_in_infil", 1);
  wait level.prematchperiodend - 4;
  setomnvar("ui_in_infil", 2);
  level notify(#"hash_8dad50f3fb34ae22");
  level waittill(#"prematch_done");
  setomnvar("ui_in_infil", -1);
  level notify(#"hash_f1bd6cb1d9973871");
}

function function_e0e5b04c43cff19d() {
  timer = 0;

  if(level.var_3b1cc9b4d59d7d99) {
    maxplayers = getdvarint(@ "party_maxplayers", 0);

    while(level.players.size < maxplayers) {
      timer += level.framedurationseconds;

      if(timer > level.var_6bdcf34a4ea35e8a) {
        return timer;
      }

      waitframe();
    }
  }

  if(level.var_1fe251a0816de48a > 0) {
    foreach(team in level.teamnamelist) {
      if(teams::getteamdata(team, "teamCount")) {
        streamcomplete = 0;

        for(players = teams::getteamdata(team, "players"); players.size < level.var_1fe251a0816de48a || !streamcomplete; players = teams::getteamdata(team, "players")) {
          timer += level.framedurationseconds;

          if(players.size >= level.var_1fe251a0816de48a) {
            streamcomplete = 1;

            foreach(player in players) {
              if(!player.pers["streamSyncComplete"] || player.model == "") {
                streamcomplete = 0;
              }
            }
          }

          if(timer > level.var_6bdcf34a4ea35e8a) {
            return timer;
          }

          waitframe();
        }
      }
    }
  }

  return timer;
}

function function_f9754f76b70a31f2() {
  level.scr_anim["dmzExfil_player0"]["dmz_infil_proto_a"] = % iw9_mp_infil_proto_a_guy_a;
  level.scr_eventanim["dmzExfil_player0"]["dmz_infil_proto_a"] = getanimname(%iw9_mp_infil_proto_a_guy_a);
  level.scr_anim["dmzExfil_player1"]["dmz_infil_proto_a"] = % iw9_mp_infil_proto_a_guy_b;
  level.scr_eventanim["dmzExfil_player1"]["dmz_infil_proto_a"] = getanimname(%iw9_mp_infil_proto_a_guy_b);
  level.scr_anim["dmzExfil_player2"]["dmz_infil_proto_a"] = % iw9_mp_infil_proto_a_guy_c;
  level.scr_eventanim["dmzExfil_player2"]["dmz_infil_proto_a"] = getanimname(%iw9_mp_infil_proto_a_guy_c);
  level.scr_anim["dmzExfil_player0"]["dmz_infil_intro"] = % iw9_mp_dmz_infil_player1_intro;
  level.scr_eventanim["dmzExfil_player0"]["dmz_infil_intro"] = getanimname(%iw9_mp_dmz_infil_player1_intro);
  level.scr_anim["dmzExfil_player0"]["dmz_infil_idle"] = % iw9_mp_dmz_infil_player1_idle;
  level.scr_eventanim["dmzExfil_player0"]["dmz_infil_idle"] = getanimname(%iw9_mp_dmz_infil_player1_idle);
  level.scr_anim["dmzExfil_player0"]["dmz_infil_exit"] = % iw9_mp_dmz_infil_player1_exit;
  level.scr_eventanim["dmzExfil_player0"]["dmz_infil_exit"] = getanimname(%iw9_mp_dmz_infil_player1_exit);
  level.scr_anim["dmzExfil_player1"]["dmz_infil_intro"] = % iw9_mp_dmz_infil_player2_intro;
  level.scr_eventanim["dmzExfil_player1"]["dmz_infil_intro"] = getanimname(%iw9_mp_dmz_infil_player2_intro);
  level.scr_anim["dmzExfil_player1"]["dmz_infil_idle"] = % iw9_mp_dmz_infil_player2_idle;
  level.scr_eventanim["dmzExfil_player1"]["dmz_infil_idle"] = getanimname(%iw9_mp_dmz_infil_player2_idle);
  level.scr_anim["dmzExfil_player1"]["dmz_infil_exit"] = % iw9_mp_dmz_infil_player2_exit;
  level.scr_eventanim["dmzExfil_player1"]["dmz_infil_exit"] = getanimname(%iw9_mp_dmz_infil_player2_exit);
  level.scr_anim["dmzExfil_player2"]["dmz_infil_intro"] = % iw9_mp_dmz_infil_player3_intro;
  level.scr_eventanim["dmzExfil_player2"]["dmz_infil_intro"] = getanimname(%iw9_mp_dmz_infil_player3_intro);
  level.scr_anim["dmzExfil_player2"]["dmz_infil_idle"] = % iw9_mp_dmz_infil_player3_idle;
  level.scr_eventanim["dmzExfil_player2"]["dmz_infil_idle"] = getanimname(%iw9_mp_dmz_infil_player3_idle);
  level.scr_anim["dmzExfil_player2"]["dmz_infil_exit"] = % iw9_mp_dmz_infil_player3_exit;
  level.scr_eventanim["dmzExfil_player2"]["dmz_infil_exit"] = getanimname(%iw9_mp_dmz_infil_player3_exit);

  if(getdvarint(@ "hash_947a9b74fcbd8126", 1) == 1) {
    level.scr_anim["dmzExfil_cam"]["dmz_infil_"] = % iw9_mp_dmz_infil_player1_cam;
    level.scr_anim["dmzExfil_cam"]["dmz_infil_1"] = % iw9_mp_dmz_infil_player1_cam;
    level.scr_anim["dmzExfil_cam"]["dmz_infil_2"] = % iw9_mp_dmz_infil_player2_cam;
    level.scr_anim["dmzExfil_cam"]["dmz_infil_3"] = % iw9_mp_dmz_infil_player3_cam;
    level.scr_anim["dmzExfil_cam"]["dmz_infil_low"] = % iw9_mp_dmz_infil_player1_lowcam_test;
    return;
  }

  if(getdvarint(@ "hash_d38ab35efdb1a60d", 1) == 1) {
    level.scr_anim["dmzExfil_cam"]["dmz_infil_proto_a"] = % iw9_mp_infil_proto_a_guy_cam_alt;
    return;
  }

  level.scr_anim["dmzExfil_cam"]["dmz_infil_proto_a"] = % iw9_mp_infil_proto_a_guy_cam;
}

function dmzinfil_spawncamera(pos, angles) {
  cameraent = spawn("script_model", pos);

  if(isDefined(angles)) {
    cameraent.angles = angles;
  }

  cameraent setModel("tag_origin");
  cameraent.animname = "dmzExfil_cam";
  cameraent useanimtree(#animtree);
  return cameraent;
}

function function_a3758aeadae30aab(teamname, animref, overridespawnpoint) {
  if(level.mapname == "mp_dmz_hydro") {
    setglobalsoundcontext("wind", "heavy", 0.05);
  }

  players = teams::getteamdata(teamname, "players");
  spawnpoint = overridespawnpoint ?? level.teamdata[teamname]["startPoint"];

  foreach(player in players) {
    if(isDefined(player.var_788c96dd615b6f58)) {
      logstring("Player " + player.name + " Model Load Time Start: " + player.var_788c96dd615b6f58);
    }

    if(isDefined(player.var_d6a5994e9a5f1da9)) {
      logstring("Player " + player.name + " Model Load Time End: " + player.var_d6a5994e9a5f1da9);
    }

    if(isDefined(player.var_6b016f3c25b5aa46)) {
      logstring("Player " + player.name + " Stream Sync Time Start: " + player.var_6b016f3c25b5aa46);
    }

    if(isDefined(player.var_344d246a87b8c103)) {
      logstring("Player " + player.name + " Stream Sync Time End: " + player.var_344d246a87b8c103);
    }

    logstring("Player " + player.name + " Infil Started: " + gettime());
  }

  if(getdvarint(@ "hash_696cc1e380833ac0", 0) == 1) {
    players = utility::array_randomize(players);
  }

  assert(players.size <= 3, "<dev string:x8e>");
  assert(players.size > 0, "<dev string:xc9>");
  players = teams::getteamdata(teamname, "players");

  if(players.size < 1) {
    return;
  }

  level.infilcompleted = 1;

  if(isDefined(level.var_3aa9646314b3783c)) {
    spawnpoint = players[0][[level.var_3aa9646314b3783c]]();
  }

  var_48a78f1569110a49 = dmzinfil_spawncamera(spawnpoint.origin, spawnpoint.angles);
  animstruct = function_e7e733c4992c3ad8(players[0], var_48a78f1569110a49, undefined, spawnpoint);
  var_a39606ef41e80063 = animstruct;

  if(isDefined(players[0]) && players[0].model != "") {
    players[0] animation::anim_first_frame_solo(animstruct.cam, animref, "tag_origin");
  }

  teamsize = min(players.size, 3);

  if(players.size > 3) {
    for(i = int(teamsize); i < players.size; i++) {
      players[i] player::_freezecontrols(0);
      players[i] player::_freezelookcontrols(0);
    }
  }

  for(i = 0; i < teamsize; i++) {
    if(!isDefined(players[i]) || players[i].model == "") {
      continue;
    }

    camerastructstart = undefined;
    players[i].var_288e8d07b7c0e297 = "dmzExfil_player" + i;

    if(isDefined(spawnpoint) && isDefined(spawnpoint.target)) {
      structs = utility::getStructArray(spawnpoint.target, "targetname");

      foreach(struct in structs) {
        if(struct.script_noteworthy == "infil_camera") {
          camerastructstart = struct;
        }
      }
    }

    if(i > 0) {
      if(isDefined(spawnpoint) && isDefined(spawnpoint.target)) {
        structs = utility::getStructArray(spawnpoint.target, "targetname");

        foreach(struct in structs) {
          if(struct.script_noteworthy == "infil_camera") {
            camerastructstart = struct;
            continue;
          }

          spawnpoint = struct;
        }
      } else {
        spawnpoint = undefined;
      }

      if(isDefined(level.var_3aa9646314b3783c)) {
        spawnpoint = players[i][[level.var_3aa9646314b3783c]]();
      }

      if(level.var_f431229b6f925b02 == 1) {
        var_48a78f1569110a49 = dmzinfil_spawncamera(players[i].origin);
        animstruct = function_e7e733c4992c3ad8(players[i], var_48a78f1569110a49, var_a39606ef41e80063, spawnpoint, animref);

        if(isDefined(players[i]) && players[i].model != "") {
          players[i] animation::anim_first_frame_solo(animstruct.cam, animref + i + 1, "tag_origin");
        }
      } else {
        animstruct = function_e7e733c4992c3ad8(players[i], var_48a78f1569110a49, var_a39606ef41e80063, spawnpoint, animref);
      }
    }

    players[i] thread function_cb497c784f06ff8b(animstruct, animref, camerastructstart);
  }

  if(level.var_f431229b6f925b02 == 0) {
    players[0] thread animation::anim_single_solo(animstruct.cam, animref, "tag_origin");
  }

  level thread function_ee302be2d3cb0379(teamname);
}

function function_e7e733c4992c3ad8(player, cam, relativeto, spawnpoint, animref) {
  startpoint = undefined;

  if(level.var_2b44c115f17a013c == 1 && isDefined(level.var_4eb03954d393a16e[player.team])) {
    startpoint = level.var_4eb03954d393a16e[player.team];
  } else if(isDefined(spawnpoint)) {
    startpoint = spawnpoint;
  } else {
    startpoint = level.teamdata[player.team]["startPoint"];
  }

  assert(isDefined(startpoint), "<dev string:xf4>");
  animstruct = spawnStruct();
  animstruct.origin = utility::player_drop_to_ground(startpoint.origin, 32, undefined, undefined, (0, 0, 1));
  animstruct.angles = startpoint.angles;
  animstruct.cam = cam;

  if(isDefined(startpoint.script_parameters)) {
    animstruct.script_parameters = startpoint.script_parameters;
  }

  if(isDefined(relativeto)) {
    animstart = getoriginforanimtime(relativeto.origin, relativeto.angles, level.scr_anim[player.var_288e8d07b7c0e297][animref + "intro"], 1);
    zpos = utility::player_drop_to_ground(animstart, 32, undefined, undefined, (0, 0, 1));
    targetpos = relativeto.origin;

    if(isDefined(spawnpoint)) {
      animstart = getoriginforanimtime(spawnpoint.origin, spawnpoint.angles, level.scr_anim[player.var_288e8d07b7c0e297][animref + "intro"], 1);
      zpos = utility::player_drop_to_ground(spawnpoint.origin, 32, undefined, undefined, (0, 0, 1));
      targetpos = spawnpoint.origin + spawnpoint.origin - animstart;
    }

    relativez = relativeto.origin[2];

    if(isDefined(spawnpoint)) {
      relativez = spawnpoint.origin[2];
    }

    animstruct.origin = (targetpos[0], targetpos[1], relativez + zpos[2] - animstart[2]);
    animstruct.angles = relativeto.angles;
    animstruct.campos = spawnStruct();
    animstruct.campos.origin = zpos;
    animstruct.campos.angles = animstruct.angles;
  } else {
    animstruct.campos = spawnStruct();
    animstruct.campos.origin = animstruct.origin;
    animstruct.campos.angles = animstruct.angles;
  }

  return animstruct;
}

function function_ee302be2d3cb0379(team) {
  wait 2;

  if(br_gametype_dmz::function_e6d940bc5935f1ba()) {
    utility::callsharedfunc(#"Overlord", #"hash_399ec4a29126e3f5", #"hash_4e2100908ca735", team);
  } else {
    utility::callsharedfunc(#"Overlord", #"hash_399ec4a29126e3f5", #"hash_16cb702b4a7b5b77", team);
  }

  wait 15;

  if(!level.var_4bdc367855270ff8) {
    br_gametype_dmz::showdmzsplash("dmz_contract_reminder", teams::getteamdata(team, "players"));
  }
}

function function_7cf9124e5797c1db(cament, path, time) {
  starttime = gettime();
  totaldist = 0;

  for(i = path.size - 1; i > 0; i--) {
    path[i].dist = distance(path[i].origin, path[i - 1].origin);
    totaldist += path[i].dist;
  }

  var_492d2f444de0287a = 0;
  var_d6a77bf4410de7d = 0;

  for(i = path.size - 1; i > 0; i--) {
    segmentsize = path[i].dist / totaldist;
    var_492d2f444de0287a = var_d6a77bf4410de7d;
    var_d6a77bf4410de7d += segmentsize;
    timepercent = (gettime() - starttime) / 1000 / time;

    while(timepercent < var_d6a77bf4410de7d) {
      timepercent = (gettime() - starttime) / 1000 / time;
      var_4dd600df9d6a7620 = (timepercent - var_492d2f444de0287a) / segmentsize;
      cament.angles = anglelerpquatfrac(path[i].angles, path[i - 1].angles, var_4dd600df9d6a7620);
      cament.origin = vectorlerp(path[i].origin, path[i - 1].origin, var_4dd600df9d6a7620);
      waitframe();
    }
  }
}

function function_cb497c784f06ff8b(animstruct, animref, camerastructstart) {
  assert(isDefined(animstruct), "<dev string:x11a>");
  self notify(#"hash_63d05112350ef7bf");
  self endon(#"disconnect");
  thread function_3bb035d637e99015();
  thread inventory_utility::givegunlessweapon();
  thread infilexfil::infil_player_rig_updated(self.var_288e8d07b7c0e297, self.origin, self.angles);
  self cameraunlink();
  animstruct animation::anim_first_frame_solo(self.player_rig, animref + "intro");
  self cameralinkTo(animstruct.cam, "tag_origin", 1, 1);
  self setclientdvar(@ "cg_fov", 40);

  if(isDefined(camerastructstart) && getdvarint(@ "hash_5bda28fa688a245c", 0) == 1) {
    campath = [camerastructstart];
    curnode = camerastructstart;

    while(isDefined(curnode.target)) {
      curnode = utility::getStruct(curnode.target, "targetname");
      campath[campath.size] = curnode;
    }

    animstruct thread function_7cf9124e5797c1db(animstruct.cam, campath, getanimlength(%iw9_mp_dmz_infil_player1_intro));
  } else if(level.var_f431229b6f925b02 == 1) {
    var_435be2a4cd4e67e5 = animref;

    if(isDefined(animstruct.script_parameters)) {
      var_435be2a4cd4e67e5 = animstruct.script_parameters;
    }

    animstruct.campos thread animation::anim_single_solo(animstruct.cam, var_435be2a4cd4e67e5);
  }

  self attach("offhand2h_wm_tablet_dmz", "tag_accessory_left");
  animstruct thread anim_mp::anim_player_solo(self, self.player_rig, animref + "intro");
  self playlocalsound("dmz_camera_zoom_in");
  introdur = getanimlength(%iw9_mp_dmz_infil_player1_intro);
  wait introdur - 1.8;

  if(isDefined(self.hidehudenabled)) {
    utility::hidehuddisable();
  }

  if(getdvarint(@ "hash_8da4a5e690432cd0", 1) == 1) {
    thread function_b19636d57581b868();
    player::_freezecontrols(0, 1);
  }

  wait 1.8;

  if(level.var_34e09e6649b268 == -1) {
    thread function_de23fc983ca745df();
  } else {
    thread function_11bd52c6b9331570(level.var_34e09e6649b268);
  }

  self clearadditionalstreampos();
  function_363c47b81e18b2f2(animstruct, animref, 1);
  animstruct thread anim_mp::anim_player_solo(self, self.player_rig, animref + "exit");

  if(getdvarint(@ "hash_e985d309e4bf9569", 0) == 1) {
    thread function_55bf782cab95894f(animstruct.cam);
  } else {
    thread function_dc1769b5614a15eb(animstruct);
  }

  var_3c442e2908e1cb0a = getanimlength(%iw9_mp_dmz_infil_player1_exit);
  wait var_3c442e2908e1cb0a;
  attachsize = self getattachsize();

  for(i = 0; i < attachsize; i++) {
    attached = self getattachmodelname(i);

    if(attached == "offhand2h_wm_tablet_dmz") {
      self detach("offhand2h_wm_tablet_dmz", "tag_accessory_left");
    }
  }

  if(getdvarint(@ "hash_8da4a5e690432cd0", 1) == 0) {
    player::_freezecontrols(0);
  }

  player::_freezelookcontrols(0);

  if(level.var_f431229b6f925b02 == 1) {
    animstruct.cam delete();
  }

  self notify(#"dmzInfil_complete");
}

function function_3bb035d637e99015() {
  self endon(#"disconnect");
  utility::waittill_any_timeout(30, "dmzInfil_complete");
  wait 5;

  if(self getclientomnvar("ui_world_fade") > 0) {
    game_utility::fadetoblackforplayerkeepui(self, 0, 0.5);
  }

  if(self getclientomnvar("ui_total_fade") > 0) {
    game_utility::fadetoblackforplayer(self, 0, 0.5);
  }
}

function function_de23fc983ca745df() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_3223bbd0c9660601");
  level waittill(#"prematch_done");
  self setclientomnvar("ui_dmz_mission_overlay", 0);
  self notify(#"hash_3223bbd0c9660601");
}

function function_11bd52c6b9331570(maxtime) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_3223bbd0c9660601");
  wait maxtime;
  self setclientomnvar("ui_dmz_mission_overlay", 0);
  self notify(#"hash_3223bbd0c9660601");
}

function function_363c47b81e18b2f2(animstruct, animref, minimumtime) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_3223bbd0c9660601");
  thread function_2a45756902834b7(animstruct, animref);
  wait minimumtime;

  while(!self.var_bd7fff5fc65bde1c) {
    waitframe();
  }

  self notify(#"hash_3223bbd0c9660601");
}

function function_2a45756902834b7(animstruct, animref) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_3223bbd0c9660601");
  animlength = getanimlength(level.scr_anim[self.player_rig.animname][animref + "idle"]);

  if(animlength < 0.1) {
    return;
  }

  while(true) {
    if(!(isDefined(self) && isDefined(self.player_rig)) || !player::isreallyalive(self) || !isDefined(animstruct)) {
      println("<dev string:x13a>");
      return;
    }

    animstruct thread anim_mp::anim_player_solo(self, self.player_rig, animref + "idle");
    wait animlength;
  }
}

function function_b19636d57581b868() {
  self setclientomnvar("ui_dmz_mission_overlay", 1);
}

function function_9faef6a10cba7930(teamname) {
  timer = 0;
  players = teams::getteamdata(teamname, "players");

  while(true) {
    timer += level.framedurationseconds;
    streamcomplete = 1;

    foreach(player in players) {
      if(!player.pers["streamSyncComplete"] || player.model == "") {
        streamcomplete = 0;
      }
    }

    if(streamcomplete) {
      return;
    }

    waitframe();
  }
}

function function_fb04b52af2c2af8a() {
  player::_freezecontrols(1);
  player::_freezelookcontrols(1);

  while(self.model == "") {
    waitframe();
  }
}

function function_dc1769b5614a15eb(animstruct) {
  self endon(#"disconnect");
  game_utility::fadetoblackforplayerkeepui(self, 1, 0.5);
  self lerpfovbypreset("default");
  self cameraunlink();

  if(player::isreallyalive(self)) {
    if(isDefined(self.player_rig)) {
      self.player_rig infilexfil::handleweaponstatenotetrack("drop");
    }

    wait 0.2;

    if(!isDefined(self)) {
      return;
    }

    if(isDefined(self.player_rig)) {
      self.player_rig infilexfil::handleweaponstatenotetrack("raise");
    }
  }

  self setplayerangles(animstruct.angles);
  self notify(#"remove_rig");
  self notify(#"hash_e5e3bd276d973376");
  game_utility::fadetoblackforplayerkeepui(self, 0, 0.5);
}

function function_55bf782cab95894f(cam) {
  newcam = dmzinfil_spawncamera(cam.origin, cam.angles);
  targetpos = self getEye();
  targetangles = self.angles;
  self cameralinkTo(newcam, "tag_origin", 1, 1);
  newcam moveTo(targetpos, 1);
  newcam rotateTo(targetangles, 1, 0.5);
  wait 1;
  self lerpfovbypreset("default");
  self cameraunlink();
  self notify(#"remove_rig");
  newcam delete();
}

function function_767275ec19a48c9(teamname, node) {
  level.var_2b44c115f17a013c = 1;
  level.var_4eb03954d393a16e[teamname] = node;
  function_a3758aeadae30aab(teamname, "dmz_infil_", node);
}

function function_48f3ddc8d5579d98() {
  if(!isDefined(level.playerteams)) {
    level.playerteams = [];

    foreach(player in level.players) {
      if(arraycontains(level.playerteams, player.team)) {
        continue;
      }

      level.playerteams[level.playerteams.size] = player.team;
    }
  }

  level.var_e2d86942743acd5 = 0;
  player = level.players[0];
  level.allstartpoint = arraycombine(level.startpoints[0].points, level.startpoints[1].points);

  for(i = 0; i < level.allstartpoint.size; i++) {
    offset = 0;

    foreach(team in level.playerteams) {
      index = i + offset;

      if(index > level.allstartpoint.size) {
        index -= level.allstartpoint.size;
      }

      function_767275ec19a48c9(team, level.allstartpoint[index]);
      offset += 1;
    }

    waitdur = level.var_32c259410c9fde3f;

    if(level.var_e2d86942743acd5) {
      return;
    }

    wait waitdur;

    if(level.var_e2d86942743acd5) {
      return;
    }
  }
}

function function_fc76abeee9919e4e(index) {
  player = level.players[0];
  level.var_e2d86942743acd5 = 1;
  function_767275ec19a48c9(player.team, level.startpoints.points[index]);
}

function function_68cee76353f2a170() {
  player = level.players[0];
  level.var_e2d86942743acd5 = 1;
  closestdist = distancesquared(level.startpoints[0].points[0].origin, player.origin);
  targetnode = level.startpoints[0].points[0];

  foreach(pointgroup in level.startpoints) {
    foreach(point in pointgroup.points) {
      dist = distancesquared(point.origin, player.origin);

      if(closestdist > dist) {
        targetnode = point;
      }
    }
  }

  function_767275ec19a48c9(player.team, targetnode);
}