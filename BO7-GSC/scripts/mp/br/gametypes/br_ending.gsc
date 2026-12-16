/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_ending.gsc
*************************************************/

#using scripts\mp\br\gametypes\br_ending_cq.gsc;
#using scripts\mp\br\gametypes\br_accolades.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_ending_util.gsc;
#using scripts\mp\br\gametypes\br_ending_chopper.gsc;
#using script_2bf5529af94c9a0;
#using script_32ef8d49c67aaef5;
#using scripts\mp\br\gametypes\br_ending_chopper2.gsc;
#using scripts\mp\br\gametypes\br_ending_chopper_to_hq.gsc;
#using scripts\mp\br\gametypes\br_utility.gsc;
#using script_4f69ac46e7de953a;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\br\gametypes\br_ending_debug.gsc;
#using script_734dce84c468439b;
#using script_762e73cd6088bff;
#using script_785265c2027066bf;
#using script_7af4b8f37e520205;
#using script_7cfc6b68c1e1dbb6;
#using scripts\common\anim;
#using scripts\common\callbacks;
#using scripts\common\notetrack;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\common\weapon;
#using scripts\mp\anim;
#using scripts\mp\execution;
#using scripts\mp\playerlogic;

#namespace br_ending;

function private autoexec __init__system__() {
  system::register(#"br_ending", undefined, &pre_main, &post_main);
}

function pre_main() {
  if(!isbrgamemode()) {
    return;
  }

  level.var_58620a4f0b52ea51 = [];
}

function register_exfil(name, exfilstruct) {
  if(!isbrgamemode()) {
    return;
  }

  assert(isDefined(level.var_58620a4f0b52ea51));
  assert(!isDefined(level.var_58620a4f0b52ea51[name]));
  level.var_58620a4f0b52ea51[name] = exfilstruct;
}

function private get_init_func(name) {
  ending = level.var_58620a4f0b52ea51[name];

  if(isDefined(ending)) {
    return [ending.initfunc, ending];
  }

  return [undefined, undefined];
}

function private function_9701e193a30dbab0(name) {
  if(isDefined(level.var_58620a4f0b52ea51[name])) {
    return level.var_58620a4f0b52ea51[name].playfunc;
  }
}

function private function_6a1202889831172d(name) {
  if(isDefined(level.var_58620a4f0b52ea51[name])) {
    return level.var_58620a4f0b52ea51[name].packfunc;
  }
}

function function_bcd77f3717230834(name) {
  if(isDefined(level.var_58620a4f0b52ea51[name])) {
    return level.var_58620a4f0b52ea51[name].var_e63a9d5ec4b488a0;
  }
}

function function_fb5573725d0fb9da(name) {
  if(isDefined(level.var_58620a4f0b52ea51[name])) {
    return level.var_58620a4f0b52ea51[name].var_303b98127b982b4e;
  }
}

function function_fc27ef3efc50d60a() {
  name = function_aee841cc7c8285c2();
  ending = level.var_58620a4f0b52ea51[name];
  return ending.bundle;
}

function function_253fbb44fe56aa2c() {
  name = function_aee841cc7c8285c2();
  ending = level.var_58620a4f0b52ea51[name];
  return ending.bundlename;
}

function function_28235b82b456b6fe(name, bundlename) {
  ending = level.var_58620a4f0b52ea51[name];
  assert(isDefined(ending));

  if(isDefined(ending)) {
    ending.bundlename = bundlename;
    ending.bundle = getscriptbundle(bundlename);
    assert(isDefined(ending.bundle));
  }
}

function post_main() {
  if(!isbrgamemode()) {
    return;
  }

  br_ending_init();
}

function br_ending_init() {
  if(!level.gametypebundle.var_e27eb9a08d81a38d || getdvarint(@ "hash_3939d9bfb2b1103e", 0)) {
    if(isDefined(level.brwinnerscircle)) {
      br_accolades::accolades_init();
    }

    return;
  }

  setdvarifuninitialized(@ "hash_70411185c4a8bf09", 1);

  setdvarifuninitialized(@ "hash_dd3266b5409a856b", 0);
  setdvarifuninitialized(@ "hash_19a406e3c51ce52f", 0);
  setdvarifuninitialized(@ "hash_2d200a3da7fb2518", 0);
  setdvarifuninitialized(@ "hash_85485bbe1bfbee98", 0);
  setdvarifuninitialized(@ "hash_5be228e043cb645a", 0);

  for(i = 0; i < 6; i++) {
    setdvarifuninitialized(hashcat(@ "hash_e340a5ee5afde790", string(i)), "<dev string:x24>");
  }

  level.var_e0308e22e5b02b6c = undefined;
  var_953978ef0f995f86 = function_aee841cc7c8285c2();
  [initfunc, ending] = get_init_func(var_953978ef0f995f86);

  if(isDefined(initfunc)) {
    ending[[initfunc]]();
  } else {
    switch (var_953978ef0f995f86) {
      case #"hash_d9cfbe7fb5447f0e":
        br_accolades::accolades_init();
        br_ending_chopper2::chopperexfil_init();
        break;
      case #"hash_18208461fac4f35e":
      case #"hash_ce37a6540166b6f7":
        br_accolades::accolades_init();
        br_ending_chopper_to_hq::chopperhqexfil_init();
        break;
      case #"hash_1136bc3322c0a548":
      default:
        br_accolades::accolades_init();
        br_ending_chopper::chopperexfil_init();
        break;
    }
  }

  if(isDefined(level.brwinnerscircle) && !isDefined(level.var_3abb05bb58a5e16e)) {
    br_accolades::accolades_init();
  }

  thread function_13628518c9c3057b(var_953978ef0f995f86);

  level thread br_ending_debug::debug_exfil();
}

function function_15b39b5fac9cbb1c(player) {
  if(isDefined(level.var_1b8c0b90b91e0b3)) {
    player visionsetnakedforplayer(level.var_1b8c0b90b91e0b3, 0);
    return;
  }

  player visionsetnakedforplayer("", 0);
}

function can_play_ending() {
  if(!getdvarint(@ "hash_70411185c4a8bf09")) {
    return false;
  }

  if(!level.gametypebundle.var_e27eb9a08d81a38d) {
    return false;
  }

  if(level.br_skipending) {
    return false;
  }

  return true;
}

function function_de1887b1b0172b3b(winners, var_410ded744dab958f) {
  if(!can_play_ending()) {
    return;
  }

  var_953978ef0f995f86 = function_aee841cc7c8285c2();
  var_303b98127b982b4e = function_fb5573725d0fb9da(var_953978ef0f995f86);

  if(isDefined(var_303b98127b982b4e)) {
    transientname = level[[var_303b98127b982b4e]]();

    if(isDefined(transientname)) {
      loadinfiltransient(transientname);
    }
  }
}

function function_2df6ae7f0b1e6784(notifystring) {
  level waittill(notifystring);
  logstring("EXFIL SEQUENCE - watchForEndNotify endon notified");
}

function play_ending(winners, var_410ded744dab958f) {
  if(!can_play_ending()) {
    return;
  }

  if(function_aee841cc7c8285c2() == "gametype") {
    assert(utility::issharedfuncdefined(#"gametype", #"hash_bf0d1ea65f9e7abe"), "<dev string:x25>");
    level notify(#"br_ending_start", winners);
    utility::callsharedfunc(#"gametype", #"hash_bf0d1ea65f9e7abe", winners, var_410ded744dab958f);
    return;
  }

  logstring("EXFIL SEQUENCE - play_ending - Start");
  level thread function_2df6ae7f0b1e6784("endingSceneStop");
  level endon(#"endingSceneStop");

  foreach(player in level.players) {
    if(player isskydiving()) {
      player skydive_interrupt();
      player skydive_setbasejumpingstatus(0);
      player perk::giveperk("specialty_falldamage");
    }
  }

  winners = function_5713d46873b29625(winners);
  winners = arraysort(winners, undefined, &compare_higher_score);
  logstring("EXFIL SEQUENCE - play_ending - update_winning_players");
  function_d52030b44040d2ad(winners);
  level notify(#"br_ending_start", winners);
  var_554de98a26d7e4d7 = {
    #winners: winners
  };
  level callback::callback(#"hash_9fa44a6cbba26a29", var_554de98a26d7e4d7);
  level.brdisablefinalkillcam = 1;

  winners = br_ending_debug::function_f61879e453b76ae6(winners);

  if(!isDefined(level.var_fa1be1f101b545a3)) {
    level.var_fa1be1f101b545a3 = winners.size;
  }

  var_953978ef0f995f86 = function_aee841cc7c8285c2();
  logstring("EXFIL SEQUENCE - play_ending - exfilType = " + var_953978ef0f995f86);
  var_29c008b8e049103f = function_e8228be037475bb0(var_953978ef0f995f86);
  logstring("EXFIL SEQUENCE - play_ending - usingSceneSystem = " + var_29c008b8e049103f);
  animstruct = create_exfil_animstruct(var_953978ef0f995f86, winners, var_410ded744dab958f, var_29c008b8e049103f);
  logstring("EXFIL SEQUENCE - play_ending - Pack");
  animstruct set_ending_pack(var_953978ef0f995f86, var_410ded744dab958f);
  logstring("EXFIL SEQUENCE - play_ending - update_winning_players");
  winners = function_5713d46873b29625(winners);
  winners = arraysort(winners, undefined, &compare_higher_score);
  function_d52030b44040d2ad(winners);
  winners = undefined;
  level.br_ending = animstruct;
  println("<dev string:x92>");

  if(var_29c008b8e049103f) {
    logstring("EXFIL SEQUENCE - play_ending - ending_viewing_players_setup");
    ending_viewing_players_setup(animstruct);
    logstring("EXFIL SEQUENCE - play_ending - ending_winning_players_setup");
    ending_winning_players_setup(animstruct);
    logstring("EXFIL SEQUENCE - play_ending - clear_vehicles");
    clear_vehicles(animstruct.origin, 1000);
    logstring("EXFIL SEQUENCE - play_ending - clear_outlines");
    clear_outlines();
    setomnvar("scriptable_loot_hide", 1);
    logstring("EXFIL SEQUENCE - play_ending - endingWeaponWaittills");
    level notify(#"hash_75ae9ee832c1a270");
    wait 0.5;
    logstring("EXFIL SEQUENCE - play_ending - play_sceneSystem_scenes");
    animstruct function_b668915ad42e422();
  } else {
    logstring("EXFIL SEQUENCE - play_ending - non scene system block");
    ending_viewing_players_setup(animstruct);
    player_rigs = ending_winning_players_setup(animstruct);
    clear_vehicles(animstruct.origin, 1000);
    clear_outlines();
    setomnvar("scriptable_loot_hide", 1);
    animstruct animation::anim_first_frame_solo(animstruct.cam, animstruct.packs[0].anime);

    foreach(player in level.players) {
      if(getdvarint(@ "hash_dd3266b5409a856b") && player ishost()) {
        continue;
      }

      player cameralinkTo(animstruct.cam, "tag_player", 1, 1);
    }

    foreach(pack in animstruct.packs) {
      println("<dev string:xc7>" + pack.anime + "<dev string:xd7>");

      if(pack.var_c9ef7dbce2d4764e) {
        foundvalidplayer = 0;

        foreach(player in pack.players) {
          if(isPlayer(player) && isDefined(level.scr_anim[player.animname][pack.anime])) {
            foundvalidplayer = 1;
            break;
          }
        }

        if(!foundvalidplayer) {
          continue;
        }
      }

      if(isDefined(pack.startfunc)) {
        animstruct[[pack.startfunc]](pack.paramarray);
      }

      if(isDefined(pack.fov)) {
        br_ending_util::allplayers_setfov(pack.fov);
      } else {
        br_ending_util::function_4b282a3b31aae42a();
      }

      if(isDefined(pack.fstop) && isDefined(pack.focusdist)) {
        br_ending_util::allplayers_setphysicaldof(pack.fstop, pack.focusdist, pack.focusspeed, pack.aperturespeed, pack.focalpoint);
      }

      if(isDefined(pack.playerfunc)) {
        foreach(player in level.players) {
          [[pack.playerfunc]](player, pack.var_6d8067a88da0e813);
        }
      }

      if(isDefined(pack.fx)) {
        playFX(utility::getfx(pack.fx), pack.fxorigin, anglesToForward(pack.fxangles), anglestoup(pack.fxangles));
      }

      if(pack.players.size > 0) {
        pack.players = function_5713d46873b29625(pack.players);

        foreach(player in pack.players) {
          player dontinterpolate();

          if(isDefined(player.linkedtoent)) {
            if(!isPlayer(player)) {
              if(getdvarint(@ "hash_bc95d8892007ebfd", 1) && isDefined(player.player_rig.avatar)) {
                avatar = player.player_rig.avatar;
                avatar scriptmodelplayanimdeltamotionfrompos(level.scr_eventanim[avatar.animname][pack.anime], animstruct.origin, animstruct.angles, avatar.animname);
                avatar thread notetrack::start_notetrack_wait(avatar, avatar.animname, pack.anime, avatar.animname, level.scr_anim[avatar.animname][pack.anime]);
              } else {
                player.linkedtoent thread animation::anim_single_solo(player.player_rig, pack.anime, player.linkedtotag);
              }
            } else {
              player.linkedtoent thread anim_mp::anim_player_solo(player, player.player_rig, pack.anime, player.linkedtotag);
            }

            continue;
          }

          if(!isPlayer(player)) {
            if(getdvarint(@ "hash_bc95d8892007ebfd", 1) && isDefined(player.player_rig.avatar)) {
              avatar = player.player_rig.avatar;
              avatar scriptmodelplayanimdeltamotionfrompos(level.scr_eventanim[avatar.animname][pack.anime], animstruct.origin, animstruct.angles, avatar.animname);
              avatar thread notetrack::start_notetrack_wait(avatar, avatar.animname, pack.anime, avatar.animname, level.scr_anim[avatar.animname][pack.anime]);
            } else {
              animstruct thread animation::anim_single_solo(player.player_rig, pack.anime);
            }

            continue;
          }

          animstruct thread anim_mp::anim_player_solo(player, player.player_rig, pack.anime);
        }

        if(isDefined(animstruct.player_rigs)) {
          if(getdvarint(@ "hash_bc95d8892007ebfd", 1)) {
            foreach(rig in animstruct.player_rigs) {
              if(isDefined(rig.avatar) && isDefined(level.scr_anim[rig.avatar.animname][pack.anime])) {
                avatar = rig.avatar;
                avatar scriptmodelplayanimdeltamotionfrompos(level.scr_eventanim[avatar.animname][pack.anime], animstruct.origin, animstruct.angles, avatar.animname);
                avatar thread notetrack::start_notetrack_wait(avatar, avatar.animname, pack.anime, avatar.animname, level.scr_anim[avatar.animname][pack.anime]);
              }
            }
          } else {
            foreach(rig in animstruct.player_rigs) {
              if(isDefined(rig.player)) {
                continue;
              }

              if(!isDefined(level.scr_anim[rig.animname][pack.anime])) {
                continue;
              }

              if(isDefined(rig.linkedtoent)) {
                rig.linkedtoent thread animation::anim_single_solo(rig, pack.anime, rig.linkedtotag);
                continue;
              }

              animstruct thread animation::anim_single_solo(rig, pack.anime);
            }
          }
        }
      }

      if(pack.ents.size > 0) {
        foreach(ent in pack.ents) {
          if(!ent.dontteleport) {
            ent dontinterpolate();
          }
        }

        animstruct thread animation::anim_single(pack.ents, pack.anime);
      }

      foreach(rig in pack.lightingrigs) {
        linkedtag = level.var_2c3d783630787a16 ?? "tag_origin";

        foreach(probe in rig.probes) {
          origin_offset = probe.origin_offset;
          angles_offset = probe.angles_offset;

          if(!isDefined(angles_offset)) {
            angles_offset = (0, 0, 0);
          }

          probe show();
          probe linkTo(rig.linkent, linkedtag, origin_offset, angles_offset);
        }

        foreach(light in rig.lights) {
          if(isDefined(light.override_intensity)) {
            light setlightintensity(light.override_intensity);
          } else if(isDefined(light.original_intensity)) {
            light setlightintensity(light.original_intensity);
          }

          origin_offset = light.origin_offset;
          angles_offset = light.angles_offset;

          if(!isDefined(angles_offset)) {
            angles_offset = (0, 0, 0);
          }

          light linkTo(rig.linkent, linkedtag, origin_offset, angles_offset);
        }
      }

      animstruct thread faderunner(pack);

      if(isDefined(pack.xcamasset)) {
        animstruct.cam dontinterpolate();
        animstruct thread animation::anim_single_solo(animstruct.cam, pack.anime);

        foreach(player in level.players) {
          player cameraunlink();

          if(getdvarint(@ "hash_dd3266b5409a856b") && player ishost()) {
            continue;
          }

          player playxcam(pack.xcamasset, 0, animstruct.origin, animstruct.angles, undefined, undefined, level.var_2d27808cb381bc1d);
        }

        xcamlength = getxcamlength(pack.xcamasset);
        xcamlength -= 0.033;
        xcamlength -= xcamlength % 0.05;
        level utility::waittill_notify_or_timeout("br_ending_skip_scene", xcamlength);
      } else {
        foreach(player in level.players) {
          player stopxcam();

          if(getdvarint(@ "hash_dd3266b5409a856b") && player ishost()) {
            continue;
          }

          player cameralinkTo(animstruct.cam, "tag_player", 1, 1);
        }

        animstruct.cam dontinterpolate();
        animstruct thread animation::anim_single_solo(animstruct.cam, pack.anime);
        utility::waittill_any_ents(animstruct, pack.anime, level, "br_ending_skip_scene");
      }

      waitframe();

      if(isDefined(pack.endfunc)) {
        animstruct[[pack.endfunc]](pack.var_3d181e279a220c81);
      }
    }

    wait 1;
  }

  logstring("EXFIL SEQUENCE - play_ending - cleanup");
  cleanup_ending(level.br_ending);

  if(isfunction(level.var_32d03de8d8bb6794)) {
    level[[level.var_32d03de8d8bb6794]](level.br_ending);
  }
}

function function_b668915ad42e422() {
  logstring("EXFIL SEQUENCE - play_sceneSystem_scenes - Start");
  var_953978ef0f995f86 = function_aee841cc7c8285c2();
  logstring("EXFIL SEQUENCE - play_sceneSystem_scenes - exfilType = " + var_953978ef0f995f86);
  playfunc = function_9701e193a30dbab0(var_953978ef0f995f86);

  if(isDefined(playfunc)) {
    self[[playfunc]]();
    return;
  }

  logstring("EXFIL SEQUENCE - play_sceneSystem_scenes - bad play func");

  switch (var_953978ef0f995f86) {
    case #"hash_18208461fac4f35e":
      br_ending_chopper_to_hq::chopperhqexfil_play();
      break;
    case #"hash_ce37a6540166b6f7":
      br_ending_cq::function_e9479a12331670c4();
    default:
      break;
  }
}

function cleanup_ending(animstruct) {
  if(isDefined(animstruct)) {
    if(!animstruct.var_29c008b8e049103f) {
      foreach(pack in animstruct.packs) {
        foreach(ent in pack.ents) {
          if(isDefined(ent)) {
            if(isDefined(ent.linkedents)) {
              utility::array_delete(ent.linkedents);
            }

            ent delete();
          }
        }

        foreach(player in pack.players) {
          if(isDefined(player) && player.isdisconnectplayer) {
            assert(!isPlayer(player));

            if(isDefined(player.player_rig)) {
              if(isDefined(player.player_rig.avatar)) {
                if(isDefined(player.player_rig.avatar.weaponent)) {
                  player.player_rig.avatar.weaponent delete();
                }

                player.player_rig.avatar delete();
              }

              player.player_rig delete();
            }

            player delete();
          }
        }
      }
    }

    if(isDefined(animstruct.cam)) {
      animstruct.cam delete();
    }

    animstruct stopfaderunner();
  }

  br_ending_util::function_4b282a3b31aae42a();
  br_ending_util::allplayers_clearphysicaldof();

  foreach(player in level.players) {
    if(isDefined(player)) {
      player visionsetnakedforplayer("", 1);

      if(player.sessionstate == "spectator") {
        player setspectatedefaults(animstruct.origin, animstruct.angles);
      } else {
        player setOrigin(animstruct.origin);
      }

      if(isDefined(player.player_rig)) {
        if(isDefined(player.player_rig.avatar)) {
          if(isDefined(player.player_rig.avatar.weaponent)) {
            player.player_rig.avatar.weaponent delete();
          }

          player.player_rig.avatar delete();
        }

        player.player_rig delete();
      }
    }
  }

  if(!animstruct.var_29c008b8e049103f) {
    foreach(rig in animstruct.player_rigs) {
      if(!isDefined(rig)) {
        continue;
      }

      if(isDefined(rig.avatar)) {
        if(isDefined(rig.avatar.weaponent)) {
          rig.avatar.weaponent delete();
        }

        rig.avatar delete();
      }

      rig delete();
    }
  }
}

function stopfaderunner() {
  self notify(#"stopfaderunner");

  if(isDefined(self.fadeoverlay)) {
    self.fadeoverlay destroy();
  }
}

function faderunner(pack) {
  self notify(#"faderunner");
  self endon(#"faderunner");
  self endon(#"stopfaderunner");

  if(!isDefined(self.fadeoverlay)) {
    overlay = newhudelem();
    overlay.x = 0;
    overlay.y = 0;
    overlay setshader("black", 640, 480);
    overlay.alignx = "left";
    overlay.aligny = "top";
    overlay.horzalign = "fullscreen";
    overlay.vertalign = "fullscreen";
    overlay.sort = -1;
    overlay setshowinrealism(1);
    self.fadeoverlay = overlay;
  }

  if(!isDefined(pack.fadeinlength) && !isDefined(pack.fadeoutlength)) {
    self.fadeoverlay.alpha = 0;
    return;
  }

  if(isDefined(pack.fadeinlength)) {
    self.fadeoverlay.alpha = 1;
    self.fadeoverlay fadeovertime(pack.fadeinlength);
    self.fadeoverlay.alpha = 0;
    wait pack.fadeinlength;
  }

  if(isDefined(pack.fadeoutlength)) {
    packlength = undefined;

    if(isDefined(pack.xcamasset)) {
      xcamlength = getxcamlength(pack.xcamasset);
      xcamlength -= 0.033;
      xcamlength -= xcamlength % 0.05;
      packlength = xcamlength;
    } else {
      animref = level.scr_anim["endingCam"][pack.anime];
      animlength = getanimlength(animref);
      packlength = animlength;
    }

    if(isDefined(pack.fadeinlength)) {
      packlength -= pack.fadeinlength;
    }

    wait packlength - pack.fadeoutlength;
    self.fadeoverlay.alpha = 0;
    self.fadeoverlay fadeovertime(pack.fadeoutlength);
    self.fadeoverlay.alpha = 1;
  }
}

function compare_higher_score(player1, player2) {
  return player1.pers["score"] > player2.pers["score"];
}

function function_6211c053901cea1e(team1, team2) {
  if(utility::issharedfuncdefined(#"gametype", #"hash_2481d9b8e5d3278c")) {
    return utility::callsharedfunc(#"gametype", #"hash_2481d9b8e5d3278c", team1, team2);
  }

  team1players = function_5713d46873b29625(teams::getteamdata(team1, "alivePlayers"));
  team1score = 0;

  if(level.teambased && game["teamScores"] && game["teamScores"][team1]) {
    team1score = game["teamScores"][team1];
  } else {
    foreach(player in team1players) {
      team1score += player.pers["score"];
    }
  }

  team2players = function_5713d46873b29625(teams::getteamdata(team2, "alivePlayers"));
  team2score = 0;

  if(level.teambased && game["teamScores"] && game["teamScores"][team2]) {
    team2score = game["teamScores"][team2];
  } else {
    foreach(player in team2players) {
      team2score += player.pers["score"];
    }
  }

  return team1score > team2score;
}

function temp_debug_wait_and_stop_music_loop() {
  wait 25;

  foreach(player in level.players) {
    player setplayermusicstate("");
  }
}

function ending_viewing_players_setup(animstruct) {
  level.brspawnplayersending = 1;
  level notify(#"hash_bcd7948d1417bc21");

  foreach(player in level.players) {
    function_15b39b5fac9cbb1c(player);

    if(getdvarint(@ "hash_dd3266b5409a856b") && player ishost()) {
      continue;
    }

    player function_e19ccf4da1a61ba7(animstruct.origin);
    player utility::hidehudenable();
    player setcinematicmotionoverride("disabled");

    if(!player.var_ee74e8eed7f0fe09) {
      player setclientomnvar("ui_br_squad_eliminated_active", 0);
    }

    if(isDefined(player.sessionstate)) {
      if((player.team == "spectator" || player.team == "codcaster") && !getdvarint(@ "hash_cf7e9f3447526b4d", 0)) {
        continue;
      }

      if(player.sessionstate == "intermission") {
        player player::updatesessionstate("spectator");
      }

      if(player.sessionstate == "spectator") {
        if(animstruct.var_29c008b8e049103f) {
          player setspectatedefaults(animstruct.origin, animstruct.angles);
          player spawn(animstruct.origin, animstruct.angles);
        } else {
          player setspectatedefaults(animstruct.cam.origin, animstruct.cam.angles);
          player spawn(animstruct.cam.origin, animstruct.cam.angles);
        }

        continue;
      }

      player player_equipment_use_stop();
      player player_abilities_disable();
      player setOrigin(animstruct.origin + (0, 0, 100));
    }
  }

  level notify(#"hash_7c482f218be7a5f6");
}

function ending_winning_players_setup(animstruct) {
  players = animstruct.winners;

  foreach(player in players) {
    if(!isDefined(player)) {
      continue;
    }

    if(!isPlayer(player)) {
      continue;
    }

    if(level.var_1f9f1f1326580faa) {
      player.var_cc837d733375812c = [];

      if(isDefined(player getcurrentweapon())) {
        player.var_cc837d733375812c = arraycombineunique(player.var_cc837d733375812c, [player getcurrentweapon()]);
      }

      if(isDefined(player.primaryweaponobj)) {
        player.var_cc837d733375812c = arraycombineunique(player.var_cc837d733375812c, [player.primaryweaponobj]);
      }

      if(isDefined(player.secondaryweaponobj)) {
        player.var_cc837d733375812c = arraycombineunique(player.var_cc837d733375812c, [player.secondaryweaponobj]);
      }
    }
  }

  spawnorigin = undefined;

  foreach(player in players) {
    if(!isDefined(player)) {
      continue;
    }

    if(!isPlayer(player)) {
      continue;
    }

    if(player.sessionstate == "playing") {
      spawnorigin = player.origin;
      break;
    }
  }

  player_rigs = [];
  ui_num = 0;

  foreach(player in players) {
    if(!isDefined(player)) {
      continue;
    }

    if(!isPlayer(player)) {
      continue;
    }

    if((player.team == "spectator" || player.team == "codcaster") && !getdvarint(@ "hash_cf7e9f3447526b4d", 0)) {
      continue;
    }

    if(isDefined(player.sessionstate) && player.sessionstate != "playing") {
      player.forcespawnorigin = spawnorigin;
      player.alreadyaddedtoalivecount = 1;
      player playerlogic::spawnplayer(0);

      if(!isDefined(player)) {
        continue;
      }

      player utility::hidehudenable();
    }

    player player_equipment_use_stop();
    player player_abilities_disable();
    player.plotarmor = 1;
    player.oobimmunity = 1;
    player.linkedtoent = undefined;
    player.linkedtotag = undefined;
    player.winindex = ui_num;
    ui_num++;

    if(player.animname != player.brexfilanimname) {
      player.animname = player.brexfilanimname;
    }

    if(getdvarint(@ "hash_5be228e043cb645a", 0) == 0) {
      player thread player_set_weapon();
    } else {
      player player_set_weapon();
    }

    if(animstruct.var_29c008b8e049103f) {
      continue;
    }

    if(getdvarint(@ "hash_dd3266b5409a856b") && player ishost()) {
      continue;
    }

    player br_ending_util::create_player_rig(player.animname, "viewhands_base_iw8", animstruct);

    if(getdvarint(@ "hash_bc95d8892007ebfd", 1)) {
      player br_ending_util::create_player_rig_avatar(player.animname, animstruct.origin);
    }

    level thread br_ending_util::ending_player_disconnect_thread(player);
    player_rigs[player_rigs.size] = player.player_rig;
  }

  return player_rigs;
}

function function_d52030b44040d2ad(winnerplayers) {
  if(!isDefined(winnerplayers)) {
    return;
  }

  winnerplayers = function_5713d46873b29625(winnerplayers);
  winnerplayers = arraysort(winnerplayers, undefined, &compare_higher_score);
  function_7832dc112ff6b22f("winners", winnerplayers);
  level.var_fa1be1f101b545a3 = winnerplayers.size;
}

function function_c64a9bbb6771df41(winnerplayers) {
  if(!isDefined(winnerplayers)) {
    return;
  }

  winnerplayers = function_5713d46873b29625(winnerplayers);
  winnerplayers = arraysort(winnerplayers, undefined, &compare_higher_score);
  accolades = [];

  foreach(winner in winnerplayers) {
    if(!isDefined(winner.var_4f97df463efd71b5)) {
      continue;
    }

    var_2d89eeca728d66f8 = level.var_3abb05bb58a5e16e[winner.var_4f97df463efd71b5];

    if(isDefined(winner.var_327968da5c5c251f)) {
      var_2d89eeca728d66f8 = level.var_3abb05bb58a5e16e[winner.var_327968da5c5c251f];
    }

    assert(isDefined(var_2d89eeca728d66f8));
    accolades[accolades.size] = var_2d89eeca728d66f8;
  }

  function_7832dc112ff6b22f("accolades", accolades);
}

function player_equipment_use_stop() {
  if(vehicle::is_in_vehicle(1)) {
    vehicle_occupancy::eject_all_occupants(self.vehicle);
  }

  if(vehicle::function_f644d495b20d4991()) {
    vehicle::function_c62afb315b385563();
  }

  if(self isonascender()) {
    br_utility::function_a8021859c16f9008();
  }

  if(isDefined(self.remoteuav)) {
    self.remoteuav remoteuav::remoteuav_leave();
  }

  if(isDefined(self.currentturret)) {
    manual_turret::manualturret_endplayeruse(self.currentturret);
  }

  if(isDefined(self.usingremote)) {
    vehicles = vehicle_getarray();

    foreach(vehicle in vehicles) {
      if(vehicle.owner == self) {
        if(isDefined(vehicle.helperdronetype)) {
          vehicle helper_drone::helperdrone_explode(1);
        }
      }
    }
  }
}

function player_abilities_disable() {
  if(!isPlayer(self)) {
    return;
  }

  player::_freezecontrols(1, undefined, "brEnding");
  val::set("brEnding", "offhand_weapons", 0);
  val::set("brEnding", "melee", 0);
  val::set("brEnding", "ads", 0);
  val::set("brEnding", "fire", 0);
  val::set("brEnding", "weapon_switch", 0);
  val::set("brEnding", "vehicle_use", 0);
  self skydive_interrupt();
}

function player_abilities_enable() {
  if(!isPlayer(self)) {
    return;
  }

  player::_freezecontrols(0, undefined, "brEnding");
  val::reset_all("brEnding");
}

function player_set_weapon() {
  self endon(#"disconnect");
  switchweapon = undefined;

  if(isDefined(self.var_cc837d733375812c) && isDefined(level.var_f152d0d36747c32b) && level.var_1f9f1f1326580faa && self.var_cc837d733375812c.size > 0) {
    weapons = self.var_cc837d733375812c;
    self clearaccessory();
    self takeallweapons();
    waitframe();

    foreach(weapon in weapons) {
      if(isnullweapon(weapon)) {
        continue;
      }

      if(!arraycontains(level.var_f152d0d36747c32b, weapon.classname) || weapontype(weapon) == "riotshield") {
        continue;
      }

      if(weapon.ismelee) {
        continue;
      }

      if(weapon.reloaddisabled) {
        continue;
      }

      if(!isDefined(switchweapon)) {
        switchweapon = weapon;
      }
    }

    if(!isDefined(switchweapon)) {
      defaultpistol = weapon::buildweapon("iw9_pi_golf17_mp");
      inventory_utility::_giveweapon(defaultpistol);
      switchweapon = defaultpistol;
    }
  } else {
    weapons = self getweaponslistprimaries();
    currentweapon = self getcurrentweapon();
    weapons = arraycombineunique([currentweapon], weapons);

    foreach(weapon in weapons) {
      if(isDefined(level.var_f152d0d36747c32b)) {
        if(!arraycontains(level.var_f152d0d36747c32b, weapon.classname) || weapontype(weapon) == "riotshield") {
          continue;
        }
      } else if(weapon.classname != "rifle" || weapon::issuperweapon(weapon)) {
        continue;
      }

      if(weapon.ismelee) {
        continue;
      }

      switchweapon = weapon;

      if(isDefined(switchweapon)) {
        break;
      }
    }

    if(!isnullweapon(self.currentweapon)) {
      self clearaccessory();
      self takeallweapons();
    } else {
      waitframe();
    }

    if(!isDefined(switchweapon)) {
      switchweapon = weapon::buildweapon("iw9_ar_mike4", [], "camo_none", "none");
    }
  }

  inventory_utility::_giveweapon(switchweapon, undefined, undefined, 1);
  self.pers["primaryWeapon"] = getcompleteweaponname(switchweapon);
  self.primaryweapon = getcompleteweaponname(switchweapon);
  self.primaryweaponobj = switchweapon;
  self.secondaryweapon = undefined;
  self.secondaryweaponobj = undefined;
  self.var_1b2725cecf82cf13 = switchweapon;
  namespace_9f83e1fc3fb8a496::function_3e91d2222fa2419f();

  if(isDefined(self.executionref)) {
    execution::_giveexecution(self.executionref);
  }

  if(self getweaponammoclip(switchweapon) < 5) {
    self setweaponammoclip(switchweapon, 5);
  }

  self switchtoweaponimmediate(switchweapon);
}

function function_aee841cc7c8285c2() {
  defaulttype = "chopper_to_hq";

  if(level.var_58620a4f0b52ea51.size > 0) {
    defaulttype = getarraykey(level.var_58620a4f0b52ea51, 0);
  }

  exfil = getmatchrulesdata("brData", "exfil");

  if(exfil) {
    var_953978ef0f995f86 = getscriptbundlefieldvalue(hashcat(%"hash_477268a66b4ea2a8", exfil), #"hash_e1428ef55ca533d7");
    assert(var_953978ef0f995f86);

    if(var_953978ef0f995f86) {
      defaulttype = var_953978ef0f995f86;
    }
  }

  type = getDvar(@ "hash_d3806641b576ad90", defaulttype);

  if(isDefined(level.var_572d9d46430e6e25)) {
    type = level.var_572d9d46430e6e25.var_cb34d2b743970ba5;
  }

  return type;
}

function function_ea8177920674d8ef(type) {
  var_e63a9d5ec4b488a0 = function_bcd77f3717230834(type);

  if(isDefined(var_e63a9d5ec4b488a0)) {
    return true;
  }

  return !function_e8228be037475bb0(type);
}

function function_e8228be037475bb0(type) {
  if(level.var_58620a4f0b52ea51[type].var_7ff466fe655def7a) {
    return 1;
  }

  switch (type) {
    case #"hash_18208461fac4f35e":
    case #"hash_8e482dd76314929c":
    case #"hash_ce37a6540166b6f7":
      return 1;
    default:
      return 0;
  }
}

function set_ending_pack(type, var_410ded744dab958f) {
  packfunc = function_6a1202889831172d(type);

  if(isDefined(packfunc)) {
    self[[packfunc]](var_410ded744dab958f);
    return;
  }

  switch (type) {
    case #"hash_d9cfbe7fb5447f0e":
      br_ending_chopper2::chopperexfil_pack(var_410ded744dab958f);
      break;
    case #"hash_18208461fac4f35e":
      br_ending_chopper_to_hq::chopperhqexfil_pack(var_410ded744dab958f);
      break;
    case #"hash_ce37a6540166b6f7":
      br_ending_cq::function_a4ce9912bc284173(var_410ded744dab958f);
      break;
    case #"hash_1136bc3322c0a548":
    default:
      br_ending_chopper::chopperexfil_pack(var_410ded744dab958f);
      break;
  }
}

function create_exfil_animstruct(var_953978ef0f995f86, winners, var_410ded744dab958f, var_29c008b8e049103f) {
  struct = get_ending_struct(var_953978ef0f995f86, winners, var_410ded744dab958f);
  struct.var_29c008b8e049103f = var_29c008b8e049103f;

  if(isDefined(var_410ded744dab958f)) {
    println("<dev string:xfe>" + struct.origin + "<dev string:x118>" + distance(var_410ded744dab958f, struct.origin));
    println("<dev string:x135>" + var_410ded744dab958f);
  }

  struct.bundle = level.var_58620a4f0b52ea51[var_953978ef0f995f86].bundle;
  struct.winners = winners;

  if(!var_29c008b8e049103f) {
    struct.cam = struct br_ending_util::create_cam();
  }

  return struct;
}

function function_13628518c9c3057b(var_953978ef0f995f86) {
  waittillframeend();
  level.br_ending_structs = function_257afad0a62c847d(var_953978ef0f995f86);
  level.var_3656887bb32875fc = [];
  level.var_3656887bb32875fc["cq_nuke"] = function_ceacbdbf257878b8();
}

function function_257afad0a62c847d(var_953978ef0f995f86) {
  return utility::callsharedfunc(#"br_ending", #"hash_a41bc7e85d37e610", var_953978ef0f995f86) ?? [];
}

function function_ceacbdbf257878b8() {
  return [];
}

function get_ending_struct(var_953978ef0f995f86, players, var_410ded744dab958f) {
  players = function_5713d46873b29625(players);

  if(players.size > 0) {
    origin = br_ending_util::get_center_of_array(players);
  } else {
    origin = var_410ded744dab958f;
  }

  endingstructs = function_f72972bf5283c6b4(var_953978ef0f995f86);
  structs = sortbydistance(endingstructs, origin);

  if(!isDefined(structs[0].angles)) {
    structs[0].angles = (0, 0, 0);
  }

  return structs[0];
}

function function_f72972bf5283c6b4(var_953978ef0f995f86) {
  return level.var_3656887bb32875fc[var_953978ef0f995f86] ?? level.br_ending_structs;
}

function clear_vehicles(origin, radius) {
  vehicles = vehicle_getarrayinradius(origin, radius, 20000);

  foreach(vehicle in vehicles) {
    if(!vehicle.endingvehicle) {
      vehicle delete();
    }
  }
}

function clear_outlines() {
  foreach(player in level.br_ending.winners) {
    if(isDefined(player.laststandoutlineid)) {
      outline::outlinedisable(player.laststandoutlineid, player);
      player.laststandoutlineid = undefined;
    }
  }
}

function create_struct(org, ang, var_c2f0782945bb59eb) {
  struct = spawnStruct();
  struct.origin = org;
  struct.angles = ang;

  struct.var_7187159a30090400 = var_c2f0782945bb59eb;

  return struct;
}