/*********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_rm_meltdown\mp_sat_rm_meltdown.gsc
*********************************************************************/

#using script_49e4a4c208f44b76;
#using scripts\mp\compass;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_rm_meltdown\gen\mp_sat_rm_meltdown_art;
#using scripts\mp\maps\mp_sat_rm_meltdown\mp_sat_rm_meltdown_fx;
#using scripts\mp\maps\mp_sat_rm_meltdown\mp_sat_rm_meltdown_lighting;

#namespace mp_sat_rm_meltdown;

function main() {
  mp_sat_rm_meltdown_art::main();
  namespace_d03b029235ed9a16::main();
  namespace_6b665240089a727c::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_rm_meltdown");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  function_fbd0609917dc105d();
}

function function_fbd0609917dc105d() {
  var_3ec3bb552a1449d0 = getxhash(game_utility::getgametype());
  var_34c8cb68d6b32399 = getEntArray("remove_for_gametype_sd", #script_noteworthy);

  if(var_3ec3bb552a1449d0 != #"sd" && var_3ec3bb552a1449d0 != #"dd") {
    foreach(e_ent in var_34c8cb68d6b32399) {
      if(isDefined(e_ent.script_float)) {
        var_db62c449abc52bea = spawn("script_model", e_ent.origin);
        var_db62c449abc52bea setscale(e_ent.script_float);
        var_db62c449abc52bea.angles = e_ent.angles;
        var_db62c449abc52bea setModel(e_ent.model);
        e_ent delete();
      }
    }

    return;
  }

  foreach(e_ent in var_34c8cb68d6b32399) {
    e_ent connectpaths();
    e_ent delete();
  }
}