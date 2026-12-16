/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_28a1eb678d22e4e3.gsc
**********************************************/

#using scripts\common\utility;
#using scripts\mp\ai_fortress;
#using scripts\mp\gametypes\br_circle_util;
#using scripts\mp\gametypes\br_contract_manager;
#using scripts\mp\gametypes\br_public;
#using scripts\mp\gametypes\br_strongholds;
#using scripts\mp\utility\teams;

#namespace namespace_384fce4a31518799;

function getcontractdata(data) {
  level.var_66cc2b30d8b7a0 = spawnStruct();
  level.var_66cc2b30d8b7a0.time = getdvarint(@ "hash_f3296f3f7c79bfb8", 240);
  level.var_66cc2b30d8b7a0.maxrange = getdvarint(@ "hash_79550894c085d1db", 45000);
  level.var_66cc2b30d8b7a0.var_a78f4e37e17d8c6 = getdvarint(@ "hash_1b3cc7a99c2f33e5", 25000);
  assert(isDefined(game["<dev string:x24>"]));
  game["dialog"]["mission_infiltration_accept"] = "mission_mission_time_accept";
  game["dialog"]["mission_infiltration_fail"] = "mission_mission_time_failed";
  data.funcs["onInit"] = &strongholdinfil_oninit;
  data.funcs["onTeamAssigned"] = &strongholdinfil_onteamassigned;
}

function strongholdinfil_oninit() {
  if(br_strongholds::function_15f893a51b7d6d7c()) {
    self.tablet.startdisabled = 1;
  }

  self.tablet.strongholdcontract = 1;
  return true;
}

function strongholdinfil_onteamassigned() {
  if(!isDefined(self.fortress)) {
    fortress = self.tablet function_3f8f8b44f0111f74();

    if(!isDefined(fortress)) {
      thread function_145f99ab12cfc127(1);
      return;
    }

    self.fortress = fortress;
  }

  br_contract_manager::function_87e10a6e85d45d58("strongholdInfil");
  time = level.var_66cc2b30d8b7a0.time;
  time = br_contract_manager::function_2f14979bf83bc3db(time);
  br_contract_manager::function_3fbbc67df36be7bb(time);
  thread function_6c5c82c5504ac247(time);
  thread function_9ce5bc21287a0224();
  br_contract_manager::function_5c7e547ccc13711b("stronghold_infil_contract_accepted");
  level thread br_public::brleaderdialogteam("mission_infiltration_accept", self.team, 1, 1);
  self.curorigin = self.fortress.origin;
  br_contract_manager::createquestobjicon("ui_map_icon_obj_fortress", "current", self.curorigin + (0, 0, 65));
  players = teams::getteamdata(self.team, "players");

  foreach(player in players) {
    br_contract_manager::showquestobjicontoplayer(player);
  }

  thread strongholdinfil_detectwinners();
}

function function_145f99ab12cfc127(success) {
  if(self.ended) {
    return;
  }

  self.ended = 1;
  self notify(#"hash_b34b1493e2094a8f");

  if(isDefined(self.objectiveiconid)) {
    br_contract_manager::deletequestobjicon();
  }

  wait level.contractmanager.var_dc52ccd301b92f4f ?? 0.3;
  br_contract_manager::endcontract(success);

  if(isDefined(self.fortress) && success) {
    self.fortress.infiltrated = 1;
    self.fortress.var_4fd1a4d3c3c59033 = self.team;
    self.fortress notify(#"hash_e0576a2b12e4f55c");
    ai_fortress::function_6afabfde369e039c(self.fortress, 1);
    logstring("BR STRONGHOLD " + function_f02c63b99c9614c9(level.var_df22daa69acc2d5.chosenfortresses, self.fortress) + ": Fortress Infiltrated!");
    return;
  }

  if(success) {}
}

function function_6c5c82c5504ac247(time) {
  self endon(#"hash_b34b1493e2094a8f");
  level endon(#"game_ended");
  wait time;
  strongholdinfil_fail();
}

function function_9ce5bc21287a0224() {
  self endon(#"hash_b34b1493e2094a8f");
  level endon(#"game_ended");
  self.fortress waittill(#"hash_e0576a2b12e4f55c");
  strongholdinfil_fail(1);
}

function strongholdinfil_fail(enemycaptured = 0) {
  params = spawnStruct();
  params.intvar = 0;
  splash = "stronghold_infil_contract_failed";

  if(enemycaptured) {
    splash = "stronghold_infil_contract_poached";
  }

  br_contract_manager::function_5c7e547ccc13711b(splash, params);
  level thread br_public::brleaderdialogteam("mission_infiltration_fail", self.team, 1, 1);
  thread function_145f99ab12cfc127(0);
}

function function_3f8f8b44f0111f74(includeblacksite) {
  locations = utility::array_randomize(level.var_df22daa69acc2d5.chosenfortresses);
  fortress = undefined;
  var_49bdf85b1540dcb2 = level.var_66cc2b30d8b7a0.maxrange;

  foreach(location in locations) {
    if(location.infiltrated) {
      continue;
    }

    if(location.isblacksite && !includeblacksite) {
      continue;
    }

    incircle = br_circle_util::function_3199bf5530fd0bc2(location.origin);

    if(!incircle) {
      continue;
    }

    if(location.unspawned) {
      continue;
    }

    dist = distance2d(location.origin, self.origin);
    var_ac99ac222f6bbc72 = 0;

    if(dist > level.var_66cc2b30d8b7a0.var_a78f4e37e17d8c6) {
      var_ac99ac222f6bbc72 = dist - level.var_66cc2b30d8b7a0.var_a78f4e37e17d8c6;
    }

    if(var_ac99ac222f6bbc72 < var_49bdf85b1540dcb2) {
      var_49bdf85b1540dcb2 = var_ac99ac222f6bbc72;
      fortress = location;

      if(var_ac99ac222f6bbc72 <= 0) {
        break;
      }
    }
  }

  return fortress;
}

function strongholdinfil_finishlinevfx(spawn_origin, team) {
  finishlinevfx = spawnfx(level._effect["vfx_marker_base_orange_pulse"], spawn_origin + (0, 0, 10));
  finishlinevfx.angles = vectortoangles((0, 0, 1));
  finishlinevfx hide();
  wait 0.5;
  triggerfx(finishlinevfx);

  foreach(player in teams::getteamdata(team, "players")) {
    finishlinevfx showtoplayer(player);
  }

  self.finishlinevfx = finishlinevfx;
}

function strongholdinfil_detectwinners() {
  self endon(#"hash_b34b1493e2094a8f");
  level endon(#"game_ended");

  while(true) {
    foreach(player in teams::getteamdata(self.team, "players")) {
      if(distance2d(player.origin, self.fortress.missiontrigger.origin) < self.fortress.missiontrigger.radius) {}
    }

    waitframe();
  }
}