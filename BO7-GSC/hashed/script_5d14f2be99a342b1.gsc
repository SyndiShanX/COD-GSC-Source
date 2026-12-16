/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5d14f2be99a342b1.gsc
**********************************************/

#using scripts\mp\maps\mp_sat_sur_lighthouse\mp_sat_sur_lighthouse_lighting.gsc;
#using scripts\mp\maps\mp_sat_sur_lighthouse\gen\mp_sat_sur_lighthouse_art.gsc;
#using scripts\mp\maps\mp_sat_sur_lighthouse\mp_sat_sur_lighthouse_fx.gsc;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace namespace_242127ae10353786;

function main() {
  namespace_df06f56f031efb20::main();
  namespace_6a069f0cede176cd::main();
  namespace_743b3b57350d259b::main();
  load::main();
  level.outofboundstriggers = getEntArray("OutOfBounds", "targetname");
  compass::setupminimap("compass_map_mp_sat_sur_lighthouse");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
}