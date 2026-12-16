/***************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_ob_libra\mp_sat_ob_libra.gsc
***************************************************************/

#using script_15cfcb3ef3b9c20b;
#using script_5bf2f1ccfbf708c9;
#using script_6cb474d53fa1382c;
#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\mp\compass;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_ob_libra\mp_sat_ob_libra_audio;
#using scripts\mp\maps\mp_sat_ob_libra\mp_sat_ob_libra_fx;
#using scripts\mp\maps\mp_sat_ob_libra\mp_sat_ob_libra_lighting;

#namespace mp_sat_ob_libra;

function main() {
  level.var_a67a07be9f1df1cc = 1;

  setdvarifuninitialized(@ "hash_8a31c22d672b8857", 3);

  if(getdvarint(@ "hash_e6afce2cf5cf7515") == 1) {
    level thread namespace_e9f211e55bd34cf6::function_2fd559479db565bc("<dev string:x24>", #targetname);
  }

  if(!isDefined(level.default_goalradius)) {
    level.default_goalradius = 1024;
  }

  scriptable::scriptable_adddamagedcallback(&namespace_e9f211e55bd34cf6::function_c50fc0694e69ce63);
  namespace_275c1ca75ab16d5::main();
  namespace_bb71e6f5afb6242c::main();

  if(!ob::nightmare()) {
    callback::add(#"player_spawned", &function_8a379b417e6bca5);
    thread function_a039142ae7793046();
  } else {
    callback::add(#"player_spawned", &function_4a495d243a0ea7da);
    level.gametypebundle.var_e6dcd9048a0034b = 0;
    level.var_f303fef7aac37e7d = 1;
  }

  load::main();
  namespace_7a2ce45e3dff299a::main();
  function_950f91fbcc054ac4();
  level thread init_doors();
  level thread namespace_e9f211e55bd34cf6::function_3f67e65b5f916664();
  level.var_d2cd3259bd5f8dcf = 1;
  setdvarifuninitialized(@ "hash_ca08f59b64628422", "sat_end_flow");
  level overlord::function_ddcc4b96977bcf4a(["ob/overlord_ob.csv", "ob/overlord_ob_libra.csv"]);
  level.outofboundstriggers = getEntArray("OutOfBounds", "targetname");
  level thread function_b05e3fbf46fddd40();
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  function_563777d4125a4887();
  level.var_ecd45494e50bc62 = 0.9;
  level thread destructible_screens();
}

function function_b05e3fbf46fddd40() {
  compass::setupminimap("compass_map_mp_sat_ob_libra");
  level utility::flag_wait_or_timeout("story_mission_party_check_complete", 15);
  wait 1;
  compass::function_d876edab17bb774();
}

function function_8a379b417e6bca5(params) {
  ob_gametype_story_mission::function_bdbb24f577154fa7("sat_defaultsuit_ob_no_skydiving", 1);
}

function function_4a495d243a0ea7da(params) {
  ob_gametype_story_mission::function_bdbb24f577154fa7("sat_wingsuit_ob_sm", 1);
}

function function_950f91fbcc054ac4() {
  if(level.var_bb86f77304f193c4.regiondifficultyenabled) {
    level callback::callback("region_difficulties_registered");
  }
}

function function_563777d4125a4887() {
  namespace_a7bcef45921b0a15::function_97e5a48748c953();
  level thread ob_gametype_story_mission::function_a535ecaaab8427b7();
}

function init_doors() {
  level utility::flag_wait("scriptables_ready");
  level thread namespace_e9f211e55bd34cf6::function_e3164f9f3de54eaa();
}

function destructible_screens() {
  utility::flag_wait("scriptables_ready");
  waitframe();
  level.standby = getentitylessscriptablearray("standby", #targetname);
  level.static = getentitylessscriptablearray("static", #targetname);
  level.off = getentitylessscriptablearray("off", #targetname);
  level.full = getentitylessscriptablearray("full", #targetname);
  level.bink1 = getentitylessscriptablearray("bink1", #targetname);
  level.bink2 = getentitylessscriptablearray("bink2", #targetname);
  level.bink3 = getentitylessscriptablearray("bink3", #targetname);
  level.bink4 = getentitylessscriptablearray("bink4", #targetname);

  if(isDefined(level.static)) {
    foreach(scriptable in level.static) {
      scriptable setscriptablepartstate("base", "static");
    }
  }

  if(isDefined(level.standby)) {
    foreach(scriptable in level.standby) {
      scriptable setscriptablepartstate("base", "standby");
    }
  }

  if(isDefined(level.off)) {
    foreach(scriptable in level.off) {
      scriptable setscriptablepartstate("base", "off");
    }
  }

  if(isDefined(level.full)) {
    foreach(scriptable in level.full) {
      scriptable setscriptablepartstate("base", "full");
    }
  }

  if(isDefined(level.bink1)) {
    foreach(scriptable in level.bink1) {
      scriptable setscriptablepartstate("base", "bink1");
    }
  }

  if(isDefined(level.bink2)) {
    foreach(scriptable in level.bink2) {
      scriptable setscriptablepartstate("base", "bink2");
    }
  }

  if(isDefined(level.bink3)) {
    foreach(scriptable in level.bink3) {
      scriptable setscriptablepartstate("base", "bink3");
    }
  }

  if(isDefined(level.bink4)) {
    foreach(scriptable in level.bink4) {
      scriptable setscriptablepartstate("base", "bink4");
    }
  }

  waitframe();
}

function function_a039142ae7793046() {
  var_2283eba000345d92 = getEntArray("hela_clip", "targetname");
  var_bc6fa27befd14d8f = getEntArray("nm_shields", "targetname");
  var_f41d6913637d2a72 = getEntArray("nm_ff_clips", "targetname");

  foreach(clip in var_2283eba000345d92) {
    if(isDefined(clip)) {
      clip delete();
    }
  }

  foreach(ent in var_bc6fa27befd14d8f) {
    if(isDefined(ent)) {
      ent delete();
    }
  }

  var_f41d6913637d2a72 = getEntArray("nm_ff_clips", "targetname");

  foreach(clip in var_f41d6913637d2a72) {
    if(isDefined(clip)) {
      clip delete();
    }
  }
}