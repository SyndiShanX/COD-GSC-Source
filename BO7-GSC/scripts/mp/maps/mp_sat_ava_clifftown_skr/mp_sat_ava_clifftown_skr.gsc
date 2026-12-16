/*********************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_ava_clifftown_skr\mp_sat_ava_clifftown_skr.gsc
*********************************************************************************/

#using scripts\mp\compass;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_ava_clifftown_skr\gen\mp_sat_ava_clifftown_skr_art;
#using scripts\mp\maps\mp_sat_ava_clifftown_skr\mp_sat_ava_clifftown_skr_fx;
#using scripts\mp\maps\mp_sat_ava_clifftown_skr\mp_sat_ava_clifftown_skr_lighting;

#namespace mp_sat_ava_clifftown_skr;

function main() {
  mp_sat_ava_clifftown_skr_art::main();
  namespace_4128313564175cc6::main();
  namespace_8daca53823b8c5ac::main();
  load::main();
  level.outofboundstriggers = getEntArray("OutOfBounds", "targetname");
  compass::setupminimap("compass_map_mp_sat_ava_clifftown_skr");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
}