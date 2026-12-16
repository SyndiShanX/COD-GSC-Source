/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_28bee6f49336b0a8.gsc
**********************************************/

#using scripts\common\utility;
#using scripts\mp\flags;
#using scripts\mp\gametypes\br_gametype_dmz;
#using scripts\mp\gametypes\br_supply_drops_common;
#using scripts\mp\utility\player;
#using scripts\mp\utility\teams;

#namespace namespace_90a102e5d820b63c;

function init() {
  br_supply_drops_common::init();
  level.var_4280cdebdfea8385 = getdvarint(@ "hash_36a630e359ea8611", 16000);
  dropstruct = br_supply_drops_common::function_2c34853680769fd9("dmz_mission_reward", "rex_dmz_supply_drop");
  br_supply_drops_common::function_9d48fde0cd4ee1d5("dmz_mission_reward", "onDropSpawned", &function_226ba157f425380a);
  br_supply_drops_common::function_9d48fde0cd4ee1d5("dmz_mission_reward", "spawnDropCrate", &function_62a30c1d4771b1f6);
  dropstruct.planemodel = "veh9_mil_air_cargo_plane_wm_dmz";
  dropstruct.var_2fd5afa46e56e8f6 = 0;

  if(getdvarint(@ "hash_531f1530cb50bb4a", 0) == 0) {
    return;
  }

  level thread function_5072f5a2a4f51280();
}

function function_62a30c1d4771b1f6(dropend, dropstruct, dropstart) {
  crate = br_supply_drops_common::function_85cc64e2a6e80987(dropend, dropstruct, dropstart);
  crate.nochute = 1;
  crate.var_dbd8dfc4d8cbaf6c = 1;
  return crate;
}

function function_226ba157f425380a(dropend) {
  var_fc7bb437732e8a83 = "cashdrop_common";
  self setscriptablepartstate("objective_map", var_fc7bb437732e8a83, 0);
}

function function_5072f5a2a4f51280() {
  flags::gameflagwait("prematch_done");
  waittime = getdvarint(@ "hash_7affedbe66b614ea", 300);
  wait waittime;
  level thread function_ca43863fdad4a54f();
  teamcount = level.teamswithplayers.size;

  if(teamcount > 1) {
    posone = function_4664d0d6270ac2c0(level.teamswithplayers[0]);
    postwo = function_4664d0d6270ac2c0(level.teamswithplayers[1]);

    if(isDefined(posone) && isDefined(postwo)) {
      pos = (posone + postwo) / 2;
      br_supply_drops_common::function_11d51e04efa38cd6(utility::drop_to_ground(pos), "dmz_c17_drop");
    }

    return;
  }

  foreach(player in level.players) {
    if(player::isreallyalive(player)) {
      function_f60f9e687d39bad4(player);
      return;
    }
  }
}

function function_ca43863fdad4a54f() {
  wait 3;
  br_gametype_dmz::showdmzsplash("dmz_supply_drop", level.players);
}

function function_f60f9e687d39bad4(player) {
  droppos = player.origin;
  mindropdist = getdvarint(@ "hash_ab10323144550acf", 2000);
  var_c606616b1bed6e3c = getdvarint(@ "hash_a002dde97cd0623e", 3000);
  droppos = utility::drop_to_ground(droppos + vectorNormalize(utility::function_9e0df7b136ab833c()) * (randomint(var_c606616b1bed6e3c) + mindropdist), 10500);
  br_supply_drops_common::function_11d51e04efa38cd6(droppos, "dmz_c17_drop");
}

function function_4664d0d6270ac2c0(team) {
  players = teams::getteamdata(team, "players");

  foreach(player in players) {
    if(player::isreallyalive(player) && isDefined(player.origin)) {
      return player.origin;
    }
  }
}