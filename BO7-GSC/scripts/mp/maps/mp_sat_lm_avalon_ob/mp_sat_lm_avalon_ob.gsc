/***********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_lm_avalon_ob\mp_sat_lm_avalon_ob.gsc
***********************************************************************/

#using script_11794b1ca5c45424;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\create_script_utility;
#using scripts\common\utility;
#using scripts\mp\compass;
#using scripts\mp\gametypes\ob;
#using scripts\mp\load;
#using scripts\mp\poi;

#namespace mp_sat_lm_avalon_ob;

function main() {
  function_9455c501f3640be3();
  level thread poi::poi_init();
  create_script_utility::initialize_create_script();
  namespace_c7a05517751855b::main();
  load::main();
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_lm_avalon_ob", undefined, 16);

  if(!isDefined(level.var_309f8f867be84cac)) {
    ob::main();
  }

  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  thread function_d1d57568a504a07();
  setgameprops("mp_sat_lm_avalon_ob_taurus");
  var_bb86f77304f193c4 = ob::function_8e85a31e9afefe86();

  if(var_bb86f77304f193c4.var_49178f6e5c220274) {
    function_afe7a4424a1ecc51();
  }
}

function private function_d2649af7dc4d7a3f() {
  loadinfiltransient("mp_infil_ob_sat_avalon_endgame_scorpio_tr");

  while(!function_cb3f113c9a5d56f7("mp_infil_ob_sat_avalon_endgame_scorpio_tr")) {
    wait 1;
  }
}

function private function_2d763aefa646c611() {
  loadinfiltransient("mp_infil_ob_sat_avalon_endgame_phobos_tr");

  while(!function_cb3f113c9a5d56f7("mp_infil_ob_sat_avalon_endgame_phobos_tr")) {
    wait 1;
  }
}

function private function_9455c501f3640be3() {
  level.var_5611c21c9d9c23fb = &function_d2649af7dc4d7a3f;
  level.var_66d5e15cc9735435 = &function_2d763aefa646c611;
  var_bb86f77304f193c4 = ob::function_8e85a31e9afefe86();

  if(isDefined(var_bb86f77304f193c4)) {
    if(!var_bb86f77304f193c4.var_49178f6e5c220274) {
      if(function_cb3f113c9a5d56f7("mp_infil_ob_sat_avalon_campaign_tr")) {
        unloadinfiltransient("mp_infil_ob_sat_avalon_campaign_tr");
      }

      if(var_bb86f77304f193c4.var_69c82bbd1c5287e8) {
        level thread[[level.var_5611c21c9d9c23fb]]();
        level thread[[level.var_66d5e15cc9735435]]();
      }

      return;
    }

    if(function_cb3f113c9a5d56f7("mp_infil_ob_sat_avalon_endgame_tr")) {
      unloadinfiltransient("mp_infil_ob_sat_avalon_endgame_tr");
    }
  }
}

function function_d1d57568a504a07() {
  utility::flag_wait_all("ai_spawn_director_initialized", "create_script_initialized");
  ai_spawn_director::process_create_script();
  ai_spawn_director::function_ce4d6b81417e3b34();
  function_a25acb62ddab20e2("difficulty_easy", 1);
  setDvar(@ "ai_spawn_director_dynamic_ambient_encounters", 1);
}

function private function_afe7a4424a1ecc51() {
  utility::flag_wait("scriptables_ready");
  var_d3376381d2036bfb = getentitylessscriptablearray("jbm_scriptable", "script_noteworthy");

  foreach(scriptable in var_d3376381d2036bfb) {
    scriptable setscriptablepartstate("body", "invisible");
    scriptable setscriptablepartstate("jailbreak_icon", "off");
  }
}