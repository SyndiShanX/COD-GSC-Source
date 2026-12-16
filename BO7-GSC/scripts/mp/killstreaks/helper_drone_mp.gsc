/******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\helper_drone_mp.gsc
******************************************************/

#using scripts\common\utility;
#using scripts\mp\killstreaks\assault_drone_mp;
#using scripts\mp\killstreaks\helper_drone;
#using scripts\mp\killstreaks\killstreaks;
#using scripts\mp\utility\join_team_aggregator;

#namespace helper_drone_mp;

function helper_drone_init() {
  assault_drone_mp::assaultdrone_init();
  killstreaks::registerkillstreak("radar_drone_overwatch", &helper_drone::tryusehelperdronefromstruct);
  join_team_aggregator::registeronplayerjointeamcallback(&helperdrone_updateheadicononjointeam);
  utility::registersharedfunc(#"helper_drone", #"attachxrays", &helperdrone_attachxrays);
}

function helperdrone_updateheadicononjointeam(player) {}

function helperdrone_attachxrays(helperdrone) {
  helperdrone setentityhudoutlinedata(3, helperdrone.team);
  return helperdrone;
}