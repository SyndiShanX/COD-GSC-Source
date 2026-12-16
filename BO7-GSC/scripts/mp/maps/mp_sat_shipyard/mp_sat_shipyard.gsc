/***************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_shipyard\mp_sat_shipyard.gsc
***************************************************************/

#using scripts\common\callbacks;
#using scripts\mp\compass;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_shipyard\gen\mp_sat_shipyard_art;
#using scripts\mp\maps\mp_sat_shipyard\mp_sat_shipyard_fx;
#using scripts\mp\maps\mp_sat_shipyard\mp_sat_shipyard_lighting;

#namespace mp_sat_shipyard;

function main() {
  mp_sat_shipyard_art::main();
  namespace_154b38b21c5b8042::main();
  namespace_d5cf07aa816477e8::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_shipyard");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  callback::add(#"hash_cd794c5c744a7eeb", &function_a4695d1ba575480a);
  function_4c3843705e1e2ae7();
}

function function_4c3843705e1e2ae7() {
  var_aec35452541520ef = spawn("script_model", (-456, 1834, 136.5));
  var_aec35452541520ef.angles = (0, 191.539, 0);
  var_aec35452541520ef setscale(4);
  var_aec35452541520ef setModel("t10_construction_pipes_metal_joint_2way_01");
  var_aec3555254152322 = spawn("script_model", (96.875, 446.375, 185));
  var_aec3555254152322.angles = (0, 90, 0);
  var_aec3555254152322 setscale(1);
  var_aec3555254152322 setModel("door_old_rusted_metal_02");
}

function function_a4695d1ba575480a(params) {}