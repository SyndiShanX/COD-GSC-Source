/***********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_cortex\mp_sat_cortex.gsc
***********************************************************/

#using scripts\common\active_env\active_env;
#using scripts\common\utility;
#using scripts\mp\animation_suite;
#using scripts\mp\compass;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_cortex\gen\mp_sat_cortex_art;
#using scripts\mp\maps\mp_sat_cortex\mp_sat_cortex_fx;
#using scripts\mp\maps\mp_sat_cortex\mp_sat_cortex_lighting;

#namespace mp_sat_cortex;

function main() {
  mp_sat_cortex_art::main();
  namespace_9ebfb127bd4e0823::main();
  namespace_2d893dfd24559d59::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", "targetname");
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_cortex");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  setDvar(@ "hash_fbb8d521a6914269", 25);
  setDvar(@ "hash_592417bef799b135", 25);
  setDvar(@ "hash_3bdc2896f05e40ac", 0.8);
  setDvar(@ "hash_37f05b20e6e2b254", 100);
  setDvar(@ "hash_44a9f0f91a98f576", 100);
  Barrier = {
    #radiussquared: squared(236), #origin: (341, -595, 67)
  };
  level.var_3d1af6b4fa55bd37 = [Barrier];
  level thread animation_suite::animationsuite();
  level thread function_b1e0810132ada350();
}

function function_b1e0810132ada350() {
  utility::flag_wait("scriptables_ready");
  var_217582839d71c362 = getEntArray("vent_cover_predictive_trig", #script_noteworthy);

  foreach(var_5da407c18dd33df9 in var_217582839d71c362) {
    var_b6d831cd05f63805 = getentitylessscriptablearray(var_5da407c18dd33df9.target, #targetname);

    if(var_b6d831cd05f63805.size == 0) {
      continue;
    }

    var_197d3203ade89610 = var_b6d831cd05f63805[0];
    var_197d3203ade89610 thread active_env::function_df745e8550c16822();
  }
}