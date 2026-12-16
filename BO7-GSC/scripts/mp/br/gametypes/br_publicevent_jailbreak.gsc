/****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_publicevent_jailbreak.gsc
****************************************************************/

#using scripts\mp\br\gametypes\br_gulag.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_twotwo_gulag.gsc;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using script_68bfedf2ed730bd;
#using script_6962ddc481c4af49;
#using scripts\mp\br\gametypes\br_gametypes.gsc;
#using scripts\common\utility;

#namespace br_publicevent_jailbreak;

function autoexec main() {
  br_publicevents::function_54d95495df246a2b(%"jailbreak", &init);
}

function init(eventinfo) {
  eventinfo.validatefunc = &validatefunc;
  eventinfo.activatefunc = &activatefunc;
  eventinfo.waitfunc = &waitfunc;
  eventinfo.postinitfunc = &postinitfunc;
}

function postinitfunc() {
  game["dialog"]["public_events_jailbreak_incoming_active"] = "pblc_wzan_jbwr";
  game["dialog"]["public_events_jailbreak_incoming_active_alt"] = "pblc_wzan_jbwr";
  game["dialog"]["public_events_jailbreak_now_active"] = "pblc_wzan_jbct";
  game["dialog"]["public_events_jailbreak_now_active_alt"] = "pblc_wzan_jbct";
  game["dialog"]["public_events_jailbreak_now_gulag"] = "pblc_wzan_jbgn";
  game["dialog"]["public_events_jailbreak_now_spectate"] = "pblc_wzan_jbsn";
}

function validatefunc() {
  isonelife = !br_gametypes::isfeaturedisabled(#"onelife");
  var_e4d3d43e30c8b22a = istrue(level.usegulag);
  return isonelife || var_e4d3d43e30c8b22a;
}

function waitfunc() {
  level endon(#"hash_fe9bf143a3491002");
  eventstarttime = calculateeventstarttime();
  wait eventstarttime;
}

function activatefunc() {
  level endon(#"game_ended");
  pauseallgulagfights(1);
  waitforgulagfightstocomplete();
  br_publicevents::showsplashtoall("br_pe_jailbreak_incoming");
  playjailbreakvo("incoming");
  eventduration = getdvarfloat(@ "scr_br_pe_jailbreak_duration", 30);
  eventendtime = gettime() + eventduration * 1000;
  setomnvar("ui_publicevent_timer_type", 2);
  setomnvar("ui_publicevent_timer", eventendtime);
  wait eventduration;
  br_publicevents::showsplashtoall("br_pe_jailbreak_active");
  playjailbreakvo("now");
  setomnvar("ui_publicevent_timer_type", 0);
  wait 1;
  playerlist = respawnplayers();
  level thread forcestopwaitforgulagtoempty();
  function_1f7d99f802aea4e4(playerlist);
  level notify(#"hash_edf2e0c2586d0e50");
  pauseallgulagfights(0);
}

function forcestopwaitforgulagtoempty() {
  if(!getdvarint(@ "hash_50e4237b891b5501", 1)) {
    return;
  }

  level endon(#"game_ended");
  level endon(#"hash_edf2e0c2586d0e50");
  waittime = 10;

  if(isDefined(level.gulag) && isDefined(level.gulag.var_75c78a7ce3beec92)) {
    waittime = level.gulag.var_75c78a7ce3beec92;
  }

  wait waittime;
  level notify(#"hash_d938c685d0202ef2");
}

function calculateeventstarttime() {
  minstarttime = getdvarfloat(@ "scr_br_pe_jailbreak_starttime_min", 795);
  maxstarttime = getdvarfloat(@ "scr_br_pe_jailbreak_starttime_max", 1110);

  if(maxstarttime > minstarttime) {
    return randomfloatrange(minstarttime, maxstarttime);
  }

  return minstarttime;
}

function pauseallgulagfights(var_b9da3c3bd917e62b) {
  br_gulag::pausegulag(var_b9da3c3bd917e62b);
}

function waitforgulagfightstocomplete() {
  level endon(#"game_ended");
  wait 1;

  while(true) {
    if(!br_gulag::areanygulagfightsactive()) {
      break;
    }

    waitframe();
  }
}

function function_1f7d99f802aea4e4(playerlist) {
  level endon(#"game_ended");
  level endon(#"hash_d938c685d0202ef2");

  if(br_gametypes::isfeaturedisabled(#"gulag")) {
    return;
  }

  var_554169b83455fc1f = 0;

  while(!var_554169b83455fc1f) {
    var_554169b83455fc1f = 1;

    foreach(p in playerlist) {
      if(p br_public::isplayerinorgoingtogulag()) {
        var_554169b83455fc1f = 0;
        break;
      }
    }

    waitframe();
  }
}

function buildrespawnlist(var_f5457b2113554e6c) {
  respawnplayers = [];
  var_9d58fe3be5c94410 = isDefined(level.gulag);
  var_ba4fa95834d0c4ce = isDefined(level.uibotmanager);

  foreach(entry in level.teamnamelist) {
    if(entry == "spectator" || entry == "codcaster") {
      continue;
    }

    if(var_f5457b2113554e6c) {
      hasaliveplayers = level.teamdata[entry]["teamCount"] > 0;
    } else {
      hasaliveplayers = level.teamdata[entry]["aliveCount"] > 0;
    }

    if(!hasaliveplayers && var_ba4fa95834d0c4ce && level.teamdata[entry]["UIBotCount"] > 0) {
      hasaliveplayers = 1;
    }

    if(hasaliveplayers) {
      foreach(player in level.teamdata[entry]["players"]) {
        var_37dd7dcaf606bf15 = var_9d58fe3be5c94410 && player br_public::isplayerinorgoingtogulag();

        if(!isalive(player) && !var_37dd7dcaf606bf15) {
          respawnplayers[respawnplayers.size] = player;
          continue;
        }

        if(isalive(player) && var_37dd7dcaf606bf15) {
          respawnplayers[respawnplayers.size] = player;
          continue;
        }

        if(namespace_a8afdcd7738e364e::function_373b8665fd6de550() && !isalive(player) && var_37dd7dcaf606bf15) {
          respawnplayers[respawnplayers.size] = player;
        }
      }
    }
  }

  return respawnplayers;
}

function respawnplayer() {
  self endon(#"disconnect");

  if(isDefined(level.brwinnerscircle) && [[level.brwinnerscircle.var_41b10fd9fb1a88d3]](self)) {
    self[[level.brwinnerscircle.deactivateimmediate]]();
  }

  self.pers["telemetry"].is_early_disconnect = 1;
  isingulag = isalive(self) && isDefined(level.gulag) && !level.gulag.shutdown && br_public::isplayerinorgoingtogulag();

  if(isingulag) {
    thread br_gulag::jailbreakeventplayer();
  } else {
    thread br_gulag::playergulagautowin("jailbreak", undefined, undefined, 1, 1);
  }

  self notify(#"hash_511e63a8ab8617ab");

  if(namespace_a8afdcd7738e364e::function_373b8665fd6de550()) {
    arena = namespace_a974e4dd85555bc2::function_bc8c8f723d5d7be8(self);

    if(!isDefined(arena)) {
      arena = namespace_a974e4dd85555bc2::function_b137a10652cd5cd6(self);
    }

    if(isDefined(arena)) {
      if(arraycontains(arena.arenaplayers, self)) {
        arena.arenaplayers = arrayremove(arena.arenaplayers, self);
      } else if(arraycontains(arena.jailedplayers, self)) {
        arena.jailedplayers = arrayremove(arena.jailedplayers, self);
      }

      if(isDefined(arena.var_a8bbf2a2aedca4c9)) {
        if(arraycontains(arena.var_a8bbf2a2aedca4c9, self)) {
          arena.var_a8bbf2a2aedca4c9 = arrayremove(arena.var_a8bbf2a2aedca4c9, self);
        }
      }

      br_gulag::playerdestroyhud(arena);
      br_gulag::updatematchqueuepositions(arena);

      if(br_twotwo_gulag::function_a826a6e753a74909()) {
        br_twotwo_gulag::function_c637cdd44e4fb704(arena);
      }
    }
  }

  waitframe();
  self setclientomnvar("ui_br_squad_eliminated_active", 0);
  self setclientomnvar("ui_show_tac_map", 0);
}

function respawnplayers() {
  level endon(#"game_ended");
  var_f5457b2113554e6c = getdvarint(@ "hash_c622900a5fa1e2c6", 1);
  playerlist = buildrespawnlist(var_f5457b2113554e6c);

  foreach(player in playerlist) {
    if(!isDefined(player)) {
      continue;
    }

    player thread respawnplayer();
  }

  level.var_5aaf221daf42f53c = undefined;
  return playerlist;
}

function playjailbreakvo(aliasname) {
  activeplayers = [];
  gulagplayers = [];
  spectateplayers = [];
  var_8fa435c114d34294 = isDefined(level.gulag) && !level.gulag.shutdown;
  var_f5457b2113554e6c = getdvarint(@ "hash_c622900a5fa1e2c6", 1);

  foreach(entry in level.teamnamelist) {
    hasaliveplayers = level.teamdata[entry]["aliveCount"] > 0;

    if(var_f5457b2113554e6c) {
      hasaliveplayers = level.teamdata[entry]["teamCount"] > 0;
    }

    if(hasaliveplayers) {
      foreach(player in level.teamdata[entry]["players"]) {
        var_37dd7dcaf606bf15 = var_8fa435c114d34294 && player br_public::isplayerinorgoingtogulag();

        if(!isalive(player) && !var_37dd7dcaf606bf15) {
          spectateplayers[spectateplayers.size] = player;
          continue;
        }

        if(isalive(player) && var_37dd7dcaf606bf15) {
          gulagplayers[gulagplayers.size] = player;
          continue;
        }

        if(isalive(player)) {
          activeplayers[activeplayers.size] = player;
        }
      }
    }
  }

  if(activeplayers.size > 0) {
    activesuffix = utility::cointoss() ? "_active" : "_active_alt";
    br_public::brleaderdialog("public_events_jailbreak_" + aliasname + activesuffix, 0, activeplayers, 1, 1);
  }

  if(gulagplayers.size > 0) {
    var_b1ebd6f56032431f = "_gulag";
    br_public::brleaderdialog("public_events_jailbreak_" + aliasname + var_b1ebd6f56032431f, 0, gulagplayers, 1, 1);
  }

  if(spectateplayers.size > 0) {
    spectatesuffix = "_spectate";
    br_public::brleaderdialog("public_events_jailbreak_" + aliasname + spectatesuffix, 0, spectateplayers, 1, 1);
  }
}