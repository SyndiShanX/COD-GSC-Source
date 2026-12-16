/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7b8fe70bd985fa9d.gsc
**********************************************/

#using scripts\mp\maps\mp_sat_roji\mp_sat_roji_lighting.gsc;
#using scripts\mp\maps\mp_sat_roji\mp_sat_roji_fx.gsc;
#using scripts\mp\maps\mp_sat_roji\gen\mp_sat_roji_art.gsc;
#using scripts\common\callbacks;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace namespace_f2199fbefef51edb;

function main() {
  namespace_59495c99d218aa31::main();
  namespace_ec7c6a5c94192392::main();
  namespace_3a0bde563326cf8::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_roji");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  callback::add(#"hash_cd794c5c744a7eeb", &function_a4695d1ba575480a);
  thread function_857e2bdd638407be();
  function_558522e53d1d2ae9();
}

function function_a4695d1ba575480a(params) {}

function function_857e2bdd638407be() {
  level endon(#"game_ended");
  level endon(#"round_end");
  level waittill(#"scriptables_ready");
  var_3fb89cc70bd41d0 = getEnt("vent_ee_damage_trigger", "targetname");
  var_43395959b88a07bd = getEnt("vent_ee_cat_sound_origin", "targetname");

  if(!isDefined(var_3fb89cc70bd41d0)) {
    return;
  }

  while(true) {
    var_3fb89cc70bd41d0 waittill(#"damage", idamage, eattacker, direction_vec, damagelocation, smeansofdeath, modelname, tagname, partname, dflags, objweapon);

    if(isPlayer(eattacker) && eattacker ismeleeing() && smeansofdeath == "MOD_MELEE") {
      thread function_151034afae3b0749(eattacker, var_43395959b88a07bd);
    }

    waitframe();
  }
}

function function_151034afae3b0749(attackingplayer, soundorigin) {
  wait 0.8;
  attackingplayer playsoundtoplayer("ee_mp_sat_roji_melee_vent_metalmeow", attackingplayer, soundorigin);
}

function function_558522e53d1d2ae9() {
  level waittill(#"scriptables_ready");
  var_a0c435a81a1f44ef = getscriptablearray("softtires_vehicle", "targetname");

  foreach(vehicle in var_a0c435a81a1f44ef) {
    if(vehicle isscriptable() && vehicle getscriptablehaspart("tire_manager") && vehicle getscriptableparthasstate("tire_manager", "soft_tires")) {
      vehicle setscriptablepartstate("tire_manager", "soft_tires");
    }
  }
}