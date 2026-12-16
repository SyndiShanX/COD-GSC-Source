/***********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_ava_fort_skr\mp_sat_ava_fort_skr.gsc
***********************************************************************/

#using scripts\mp\compass;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_ava_fort_skr\gen\mp_sat_ava_fort_skr_art;
#using scripts\mp\maps\mp_sat_ava_fort_skr\mp_sat_ava_fort_skr_fx;
#using scripts\mp\maps\mp_sat_ava_fort_skr\mp_sat_ava_fort_skr_lighting;

#namespace mp_sat_ava_fort_skr;

function main() {
  mp_sat_ava_fort_skr_art::main();
  namespace_1a9702c24a263c67::main();
  namespace_516e1d9bca14fcd::main();
  load::main();
  level.outofboundstriggers = getEntArray("OutOfBounds", "targetname");
  compass::setupminimap("compass_map_mp_sat_ava_fort_skr");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
}