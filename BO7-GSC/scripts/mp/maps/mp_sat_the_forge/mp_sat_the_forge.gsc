/*****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_the_forge\mp_sat_the_forge.gsc
*****************************************************************/

#using script_1f0925d68f1e342a;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\animation_suite;
#using scripts\mp\compass;
#using scripts\mp\flags;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_the_forge\gen\mp_sat_the_forge_art;
#using scripts\mp\maps\mp_sat_the_forge\mp_sat_the_forge_fx;
#using scripts\mp\maps\mp_sat_the_forge\mp_sat_the_forge_lighting;
#using scripts\mp\spawnlogic;

#namespace mp_sat_the_forge;

function main() {
  mp_sat_the_forge_art::main();
  namespace_c4295d96cd4aa79b::main();
  namespace_d70aa7979dde0e51::main();
  load::main();
  level thread function_1e70383823f11863();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_the_forge");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  setDvar(@ "hash_191598960157d74a", 12);
  callback::add(#"hash_cd794c5c744a7eeb", &function_a4695d1ba575480a);
  level thread animation_suite::animationsuite();
  thread setup_vista_driving_boats();
  var_b250ef84088fe28b = getdvarint(@ "hash_1b7f2ce48d2244b", 0);
  var_a5a197d74832ca87 = getdvarint(@ "hash_8c481a97e362da67", 0);
  level thread namespace_7f4016b1e5df5533::function_297c978f34e89546(var_a5a197d74832ca87);

  if(!var_b250ef84088fe28b) {
    level thread function_840b5b7ede889671();
  }

  origin = (0, 0, 200);
  radius = 450;
  height = 150;
  trigger = spawn("trigger_radius", origin, 0, radius, height);
  trigger.radius = radius;
  trigger.height = height;
  trigger.type = #"hash_d2c03b65714a93e1";
  level.var_54c2f5dfe418e393 = [trigger];
  setDvar(@ "hash_1673bfd92c93a024", 376);
  level.var_37d1bac25fa1646 = 200;
}

function function_a4695d1ba575480a(params) {
  spawnlogic::function_e9b594d3d6d08748((1816.64, 340.575, 186.268));
}

function function_1e70383823f11863() {
  models = getEntArray("model_bake_only", #targetname);

  foreach(model in models) {
    model hide();
  }
}

function setup_vista_driving_boats() {
  wait 10;
  boats = getEntArray("boat_vista", #targetname);
  boatspeed = 0.004;
  wait 2;

  foreach(boat in boats) {
    boat.boatfx = utility::spawn_tag_origin();
    boat.boatfx forcenetfieldhighlod(1);
    boat.boatfx.origin = boat.origin;
    boat.boatfx.angles = boat.angles;
    boat.boatfx.targetname = "boatFX";
    boat.boatfx show();

    if(boat.model == "jup_periph_yacht_princess_01") {
      boatspeed = 1 / (400 + randomfloatrange(-1, 1) * 25);
      playFXOnTag(level._effect["vfx_the_forge_boat_wake_04"], boat.boatfx, "tag_origin");
    } else if(boat.model == "jup_decor_yacht_vista_modern_01") {
      boat.boatfx.origin += (0, 0, 20);
      boat.boatfx.angles += (3, 0, 0);
      boatspeed = 1 / (400 + randomfloatrange(-1, 1) * 25);
      playFXOnTag(level._effect["vfx_the_forge_boat_wake_02"], boat.boatfx, "tag_origin");
    } else if(boat.model == "uk_cargo_ship_02") {
      boat.boatfx.angles += (0, -90, 0);
      boatspeed = 1 / (125 + randomfloatrange(-1, 1) * 25);
      playFXOnTag(level._effect["vfx_the_forge_boat_wake_03"], boat.boatfx, "tag_origin");
    } else {
      boatspeed = 1 / (175 + randomfloatrange(-1, 1) * 25);
      playFXOnTag(level._effect["vfx_the_forge_boat_wake_01"], boat.boatfx, "tag_origin");
    }

    boat.boatfx linkTo(boat);
    wait 0.1;
    thread vista_boat_drive(boat, boatspeed);
  }
}

function vista_boat_drive(boat, boatspeed) {
  currentdest = utility::getStruct(boat.target, "targetname");

  while(1 && isDefined(currentdest)) {
    boatmovetime = abs(distance(boat.origin, currentdest.origin) * boatspeed);
    boat moveTo(currentdest.origin, boatmovetime, 0, 0);

    if(isDefined(currentdest.angles)) {
      boat rotateTo(currentdest.angles, boatmovetime, 0, 0);
    } else {
      boat rotateTo((0, 0, 0), boatmovetime, 0, 0);
    }

    if(isDefined(currentdest.target)) {
      currentdest = utility::getStruct(currentdest.target, "targetname");
    } else {
      break;
    }

    wait boatmovetime;
  }
}

function function_840b5b7ede889671() {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  var_d837ba3329221216 = getscriptablearray("forge_turret", #script_noteworthy);

  if(var_d837ba3329221216.size == 0) {
    return;
  }

  var_cf93f54b66b12eb5 = var_d837ba3329221216[0];
  var_cf93f54b66b12eb5 setnonstick(1);

  if(level.prematchperiod > 0) {
    flags::gameflagwait("prematch_done");
  }

  var_99f989d038e733ce = getdvarint(@ "hash_6236eb04e2eccec1", 1);
  var_d0e6552c7b13f061 = getdvarint(@ "hash_af0f3fcf095ec0af", 3);
  var_99f989d038e733ce = max(1, var_99f989d038e733ce);
  var_cf93f54b66b12eb5 setscriptablepartstate("base", "idle");

  for(var_19369eb17170a50 = 0; var_19369eb17170a50 < var_99f989d038e733ce; var_19369eb17170a50++) {
    var_cf93f54b66b12eb5 setscriptablepartstate("base", "idle");
    var_cf93f54b66b12eb5 waittillmatch(#"hash_ee2a9b703f64faa5", #"idle_anim_done");
  }

  var_2432570798c9c9ba = 3;

  while(true) {
    for(var_be94830f0dd722f9 = 1; var_be94830f0dd722f9 <= var_2432570798c9c9ba; var_be94830f0dd722f9++) {
      var_5f7608ab47aa9761 = "targeting_0" + string(var_be94830f0dd722f9);
      var_cf93f54b66b12eb5 setscriptablepartstate("base", var_5f7608ab47aa9761);
      var_cf93f54b66b12eb5 waittillmatch(#"hash_ee2a9b703f64faa5", var_5f7608ab47aa9761 + "_anim_done");
      var_d15d65510fdcdbb8 = randomint(2);

      if(var_d15d65510fdcdbb8) {
        var_cf93f54b66b12eb5 setscriptablepartstate("base", "idle");
        var_cf93f54b66b12eb5 waittillmatch(#"hash_ee2a9b703f64faa5", #"idle_anim_done");
      }
    }

    for(var_76d62af70c63f01d = 0; var_76d62af70c63f01d < var_d0e6552c7b13f061; var_76d62af70c63f01d++) {
      var_cf93f54b66b12eb5 setscriptablepartstate("base", "idle");
      var_cf93f54b66b12eb5 waittillmatch(#"hash_ee2a9b703f64faa5", #"idle_anim_done");
    }
  }
}