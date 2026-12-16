/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\rally_point.gsc
**************************************/

#using script_4f9ce8d249a99f4a;
#using script_5b78ae7272e25970;
#using script_d661692006989e6;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_spawn;
#using scripts\common\vehicle_tracking;
#using scripts\mp\flags;
#using scripts\mp\gameobjects;
#using scripts\mp\laststand;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\spawnselection;
#using scripts\mp\teamrevive;

#namespace rally_point;

function init() {}

function makerallypoint(object) {
  if(object.israllypoint) {
    return;
  }

  object.israllypoint = 1;
  object.registeredrallypointplayers = [];
  object.autorespawntime = getdvarint(@ "scr_player_laststandtimer");

  if(!isDefined(level.rallypoints)) {
    level.rallypoints = [];
  }

  level.rallypoints[level.rallypoints.size] = object;
  thread watchforplayerdeath(object);
  thread watchforrallypointdeath(object);
}

function registerplayerwithrallypoint(player, rallypoint) {
  if(!rallypoint.israllypoint) {
    debugprint("Trying to register a player with an object that is not a rally point.");
    return;
  }

  debugprint(player.name + " has been registered wtih rally point: " + rallypoint.targetname);
  player.rallypoint = rallypoint;
  player.beingrallyrespawned = 0;
  rallypoint.registeredrallypointplayers[rallypoint.registeredrallypointplayers.size] = player;
}

function watchforplayerdeath(rallypoint) {
  while(isDefined(rallypoint)) {
    foreach(player in rallypoint.registeredrallypointplayers) {
      if(!isDefined(player)) {
        rallypoint.registeredrallypointplayers = arrayremove(rallypoint.registeredrallypointplayers, player);
        continue;
      }

      if(!player::isreallyalive(player) && isDefined(player.rallypoint) && !player.beingrallyrespawned) {
        prepareplayerforrespawn(player, rallypoint);
      }
    }

    wait 0.1;
  }
}

function prepareplayerforrespawn(player, rallypoint) {
  level endon(#"game_ended");
  player endon(#"team_eliminated");
  messagearray = ["rally_point_respawn", "rally_point_destroyed"];
  msg = player utility::waittill_any_in_array_or_timeout(messagearray, rallypoint.autorespawntime);

  if(msg == "rally_point_destroyed") {
    if(isDefined(player) || !player::isreallyalive(player)) {
      return;
    }

    message = player lower_message::getlowermessage();
    player lower_message::setlowermessageomnvar("rally_wait_revive", int(gettime() + self.timeuntilbleedout * 1000));
    waitframe();
    player.lowertimer settimer(player.timelefttospawnaction);
    return;
  }

  player.beingrallyrespawned = 1;
  spawnposition = vectorNormalize(anglesToForward(rallypoint.angles));
  spawnposition = spawnposition * -175 + rallypoint.origin;
  player.forcespawnorigin = getclosestpointonnavmesh(spawnposition);
  waitframe();
  debugprint("Player respawning at rally point location:" + player.forcespawnorigin);
  player.forcespawnangles = (0, 90, 0);
  player laststand::exit("last_stand_self_revive");
  player player::_freezecontrols(0);
  player thread teamrevive::respawn();
  player setclientomnvar("ui_securing", 0);
  player setclientomnvar("ui_securing_progress", 0.01);
  player.ui_securing = undefined;

  while(!player::isreallyalive(player)) {
    wait 0.1;
  }

  player.beingrallyrespawned = 0;
}

function watchforrallypointdeath(rallypoint) {
  rallypoint waittill(#"death");

  foreach(owner in rallypoint.registeredrallypointplayers) {
    owner notify(#"rally_point_destroyed");
    owner iprintlnbold("Your Rally Point has been destroyed");
  }
}

function debugprint(text) {
  if(true) {
    println(text);
  }
}

function rallypointvehicle_activate(vehicle) {
  spawndata = vehicle vehicle_tracking::function_d2bad728e2163c17();
  team = vehicle.team;
  ref = "gw_vehicle_apc_1";
  vehicle.israllypointvehicle = 1;
  thread spawnselection::vehicleindangertracking(vehicle);
  spawnselection::adddynamicspawnarea(team, vehicle, ref, (0, 0, 128));

  if(level.var_3416583522672ad3) {
    level.var_3297f3d0b4e2f8da[team][level.var_3297f3d0b4e2f8da[team].size] = ref;
    spawnselection::setspawnlocations(level.var_3297f3d0b4e2f8da[team], team);
  } else {
    level.spawnareas[team][level.spawnareas[team].size] = ref;
    spawnselection::setspawnlocations(level.spawnareas[team], team);
  }

  vehicle.ref = ref;
  rallypoint_activatevehiclemarker(vehicle);
  thread rallypoint_watchforvehicledeath(vehicle);
  thread rallypoint_wathcforenemydiscovery(vehicle);
}

function rallypointvehicle_deactivate(vehicle) {}

function rallypoint_showafterprematch(vehicle) {
  vehicle endon(#"death");
  flags::gameflagwait("prematch_done");

  foreach(player in level.players) {
    if(player.team == vehicle.team) {
      objidpoolmanager::objective_playermask_addshowplayer(vehicle.marker.objidnum, player);
      var_f526766138a4909a = vehicle_spawn::get_data(vehicle vehicle::get_ref()).var_f526766138a4909a;
      assert(var_f526766138a4909a, "<dev string:x24>");
      player lower_message::setlowermessageomnvar(var_f526766138a4909a, undefined, 5);
    }
  }
}

function rallypoint_watchforvehicledeath(vehicle) {
  vehicle waittill(#"death");

  if(level.var_3416583522672ad3) {
    level.var_3297f3d0b4e2f8da[vehicle.team] = arrayremove(level.var_3297f3d0b4e2f8da[vehicle.team], vehicle.ref);
  } else {
    level.spawnareas[vehicle.team] = arrayremove(level.spawnareas[vehicle.team], vehicle.ref);
  }

  rallypoint_deacivatevehiclemarker(vehicle);
  spawnselection::removedynamicspawnarea(vehicle.team, vehicle.ref);
  spawnselection::removespawnlocation(vehicle.ref, vehicle.team);
}

function rallypoint_activatevehiclemarker(vehicle) {
  visibility = "friendly";
  origin = vehicle.origin + (0, 0, 128);
  marker = gameobjects::createobjidobject(origin, "neutral", (0, 0, 0), undefined, visibility, 0);
  objidpoolmanager::update_objective_ownerteam(marker.objidnum, vehicle.team);
  objidpoolmanager::objective_playermask_hidefromall(marker.objidnum);

  while(level.players.size == 0) {
    waitframe();
  }

  vehicle.marker = marker;

  if(flags::gameflag("prematch_done")) {
    foreach(player in level.players) {
      if(player.team == vehicle.team) {
        if(player.inspawnselection) {
          objidpoolmanager::objective_playermask_addshowplayer(vehicle.marker.objidnum, player);
        }

        var_f526766138a4909a = vehicle_spawn::get_data(vehicle vehicle::get_ref()).var_f526766138a4909a;
        assert(var_f526766138a4909a, "<dev string:x24>");
        player lower_message::setlowermessageomnvar(var_f526766138a4909a, undefined, 5);
      }
    }
  } else {
    thread rallypoint_showafterprematch(vehicle);
  }

  objidpoolmanager::objective_set_play_intro(marker.objidnum, 0);
  marker.lockupdatingicons = 0;
  objidpoolmanager::objective_pin_global(marker.objidnum, 0);
  objidpoolmanager::update_objective_state(vehicle.marker.objidnum, "invisible");
  objidpoolmanager::update_objective_onentity(marker.objidnum, vehicle);
  namespace_1cdb218d68ef13f6::function_d0b21e2d9762b2e0(vehicle.marker.objidnum, #"hash_407f994b1929d0cc");
  marker.lockupdatingicons = 1;
  vehicle.marker = marker;
}

function rallypoint_deacivatevehiclemarker(vehicle) {
  vehicle.marker gameobjects::setvisibleteam("none");
  vehicle.marker gameobjects::releaseid();
  vehicle.marker.visibleteam = "none";
}

function rallypoint_wathcforenemydiscovery(vehicle) {
  vehicle endon(#"death");

  while(!flags::gameflag("prematch_done")) {
    waitframe();
  }

  var_54d59d82be030654 = spawn("trigger_radius", vehicle.origin - (0, 0, 512), 0, 1024, 1536);
  var_54d59d82be030654 thread watchrallytriggeruse(vehicle);
  var_54d59d82be030654 waittill(#"hash_c08e5147678574ac");
  var_54d59d82be030654 delete();
}

function watchrallytriggeruse(vehicle) {
  self endon(#"hash_c08e5147678574ac");
  vehicle endon(#"death");

  while(true) {
    self waittill(#"trigger", player);
    waitframe();

    if(!isPlayer(player)) {
      continue;
    }

    if(!isalive(player)) {
      continue;
    }

    if(player.team == vehicle.team) {
      continue;
    }

    vehicle.revealed = 1;

    foreach(plr in level.players) {
      objidpoolmanager::objective_playermask_addshowplayer(vehicle.marker.objidnum, plr);
    }

    self notify(#"hash_c08e5147678574ac");
  }
}

function rallypoint_showtoplayer(player) {
  player endon(#"death_or_disconnect");

  while(!flags::gameflag("prematch_done")) {
    waitframe();
  }

  while(!isDefined(player.team) || player.team == "spectator") {
    waitframe();
  }

  if(isDefined(level.rallypointvehicles)) {
    foreach(vehicle in level.rallypointvehicles) {
      if(!isDefined(vehicle)) {
        continue;
      }

      if(player.team == vehicle.team) {
        objidpoolmanager::objective_playermask_addshowplayer(vehicle.marker.objidnum, player);
      }
    }
  }
}