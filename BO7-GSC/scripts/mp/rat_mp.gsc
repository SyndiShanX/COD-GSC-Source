/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\rat_mp.gsc
**************************************/

#using script_194f8050b4a6d3a1;
#using scripts\common\rat;
#using scripts\mp\equipment;

#namespace rat_mp;

function init() {
  level.var_855c138311a366fb = undefined;
  level.var_ade95642d19836cd = undefined;
  rat::init();
  rat::ratregisterfunction("RatGetPlayerTeam", &ratgetplayerteam, "string");
  rat::ratregisterfunction("RatGetTeamCount", &ratgetteamcount, "int64_t");
  rat::ratregisterfunction("RatGetPlayerEquipment", &ratgetplayerequipment, "string");
}

function ratgetplayerteam(params) {
  player = rat::getplayer(params);
  return player.team;
}

function ratgetteamcount(params) {
  target_team = params.team ?? "player";
  player_team = ratgetplayerteam(params);

  if(target_team == "player") {
    target_team = player_team;
  }

  if(target_team == "enemy") {
    if(player_team == "axis") {
      target_team = "allies";
    } else {
      target_team = "axis";
    }
  }

  return teams::getteamdata(target_team, "players").size;
}

function ratgetplayerequipment(params) {
  target_slot = params.slot ?? "primary";
  player = rat::getplayer(params);
  equip = player equipment_mp::getcurrentequipment(target_slot);
  return equip;
}