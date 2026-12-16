/*******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_rm_express\mp_sat_rm_express.gsc
*******************************************************************/

#using script_1c521c9e075c0194;
#using scripts\common\callbacks;
#using scripts\mp\compass;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_rm_express\gen\mp_sat_rm_express_art;
#using scripts\mp\maps\mp_sat_rm_express\mp_sat_rm_express_fx;
#using scripts\mp\maps\mp_sat_rm_express\mp_sat_rm_express_lighting;

#namespace mp_sat_rm_express;

function main() {
  mp_sat_rm_express_art::main();
  namespace_a9fe77c8d7d8679a::main();
  namespace_67eba0e5ebba2100::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_rm_express");
  setDvar(@ "r_umbraminobjectcontribution", 8);
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  callback::add(#"hash_cd794c5c744a7eeb", &function_a4695d1ba575480a);

  if(getdvarint(@ "hash_e36b3949e73e35a0", 1)) {
    level thread namespace_faf5c640e194ecde::main();
  }
}

function function_a4695d1ba575480a(params) {}