/***************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_frontier\mp_sat_frontier.gsc
***************************************************************/

#using script_1f0925d68f1e342a;
#using script_4f9ce8d249a99f4a;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\compass;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_frontier\gen\mp_sat_frontier_art;
#using scripts\mp\maps\mp_sat_frontier\mp_sat_frontier_fx;
#using scripts\mp\maps\mp_sat_frontier\mp_sat_frontier_lighting;

#namespace mp_sat_frontier;

function main() {
  mp_sat_frontier_art::main();
  namespace_9060cb3e131bdc9f::main();
  namespace_349694d1fa6cfb45::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_frontier");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  callback::add(#"player_spawned", &on_player_spawned);
  callback::add(#"hash_cd794c5c744a7eeb", &function_a4695d1ba575480a);
  level thread namespace_7f4016b1e5df5533::function_297c978f34e89546();
}

function private on_player_spawned(params) {
  if(!utility::function_cfcadadaf7557e6b(self)) {
    player::_setsuit("sat_defaultsuit_mp_snow_deep");
  }
}

function function_a4695d1ba575480a(params) {}