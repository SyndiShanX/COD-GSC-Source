/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7391643e6e505865.gsc
**********************************************/

#using script_1f0925d68f1e342a;
#using script_34d07f02badd8094;
#using script_49e4a4c208f44b76;
#using script_709f5f888cd7904d;
#using script_7719396d33864d24;
#using script_9e2d3bc456e9d9e;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace mp_sat_rm_frenetic;

function main() {
  namespace_b96d3ef14d200485::main();
  namespace_e08bd746742e9ade::main();
  namespace_ec44d0420ce53ca4::main();
  load::main();
  level.outofboundstriggers = getEntArray("OutOfBounds", "targetname");
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  function_298bb4b0e9f9e647();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  compass::setupminimap("compass_map_mp_sat_rm_frenetic");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  level thread namespace_7f4016b1e5df5533::function_297c978f34e89546();
  level thread namespace_9802b2422c258ec9::main();
}

function private function_298bb4b0e9f9e647() {
  var_f0ea585a6d12887b = getEntArray("propHuntOOBs", #script_noteworthy);
  var_3ec3bb552a1449d0 = getxhash(game_utility::getgametype());

  if(var_3ec3bb552a1449d0 != #"prop") {
    foreach(trigger in var_f0ea585a6d12887b) {
      trigger delete();
    }
  }
}