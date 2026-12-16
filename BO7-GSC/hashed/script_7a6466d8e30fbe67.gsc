/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7a6466d8e30fbe67.gsc
**********************************************/

#using script_60e83c26eb0cc317;
#using script_6995a3eb7d571a9f;
#using script_7543504db9674cd8;
#using script_785265c2027066bf;
#using scripts\common\utility;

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