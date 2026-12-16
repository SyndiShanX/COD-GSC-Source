/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_a65d3b6c3b0c421.gsc
*********************************************/

#using script_36861e8631047418;
#using script_3a9a265902bfb002;
#using script_c2c4519412bd932;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace namespace_cfee32faefee3d08;

function main() {
  namespace_711200f8371bd1ba::main();
  namespace_d66e207d07cfd823::main();
  namespace_42b16c82786ced59::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_co_rm_firingrange2");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  level.var_904399428c749bf6 = 1;
}