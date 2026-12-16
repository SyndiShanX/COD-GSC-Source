/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_642095d7fa987676.gsc
**********************************************/

#using script_4c1c79908638037;
#using scripts\common\callbacks;
#using scripts\common\script;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob;
#using scripts\mp\matchdata;
#using scripts\mp\utility\game;
#using scripts\mp\utility\game_utility;

#namespace namespace_7a7d25575605ec75;

function autoexec function_1dbd50ae42c4822d() {
  utility::registersharedfunc(#"zombie_intel", #"hash_f21e61b24dd07f00", &function_93965a8ef0c8818a);
  utility::registersharedfunc(#"zombie_intel", #"hash_fc1a7c219c214e16", &function_b46f9bce4afba5e8);
  callback::add(#"hash_476fcd5501956e2c", &function_25ece215cb0c0aba);
}

function private function_247eb9205c1e064d() {
  return ["zmintel_sat_avalon_q1_document_1", "zmintel_sat_avalon_q1_document_2", "zmintel_sat_avalon_q1_document_3", "zmintel_sat_avalon_q1_document_4", "zmintel_sat_avalon_q2_document_1", "zmintel_sat_avalon_q2_document_2", "zmintel_sat_avalon_q2_document_3", "zmintel_sat_avalon_q2_document_4", "zmintel_sat_avalon_q3_document_1", "zmintel_sat_avalon_q3_document_2", "zmintel_sat_avalon_q3_document_3", "zmintel_sat_avalon_q3_document_4", "zmintel_sat_avalon_q4_document_1", "zmintel_sat_avalon_q4_document_2", "zmintel_sat_avalon_q4_document_3", "zmintel_sat_avalon_q4_document_4", "zmintel_sat_avalon_city_document_1", "zmintel_sat_avalon_city_document_2", "zmintel_sat_avalon_city_document_3", "zmintel_sat_avalon_city_document_4"];
}

function private function_838375ce27679513() {
  return ["zmintel_sat_leo_artifact_1", "zmintel_sat_pisces_artifact_1", "zmintel_sat_aries_artifact_1", "zmintel_sat_sag_artifact_1", "zmintel_sat_capricorn_artifact_1", "zmintel_sat_aqua_artifact_1", "zmintel_sat_virgo_artifact_1", "zmintel_sat_cancer_artifact_1", "zmintel_sat_gemini_artifact_1", "zmintel_sat_taurus_artifact_1", "zmintel_sat_libra_artifact_1"];
}

function private function_b43d049c6470493e(var_bb0b47e6eaaaa031) {
  return arraycontains(function_838375ce27679513(), var_bb0b47e6eaaaa031);
}

function private function_6f377d2d0ce9b7b0(var_bb0b47e6eaaaa031) {
  return arraycontains(function_247eb9205c1e064d(), var_bb0b47e6eaaaa031);
}

function private function_4833b6303102ad96(player) {
  var_ffc5536b7d66d3b3 = 0;
  var_70e26fdc3805deaa = function_838375ce27679513();
  var_4ae85837a33f2f9c = function_247eb9205c1e064d();
  var_6bed411ca6acb188 = arraycombine(var_70e26fdc3805deaa, var_4ae85837a33f2f9c);

  foreach(var_bb0b47e6eaaaa031 in var_6bed411ca6acb188) {
    if(player zombie_intel::function_fdcc9f225c17a22f(var_bb0b47e6eaaaa031)) {
      var_ffc5536b7d66d3b3 += 1;
    }
  }

  if(var_ffc5536b7d66d3b3 == 0) {
    return;
  }

  var_320f8690239eb897 = {
    #var_ffc5536b7d66d3b3: var_ffc5536b7d66d3b3, #player: player, #event: #"hash_99edec2fa59480a2"};
  level callback::callback(#"hash_6c71d319dc089c27", var_320f8690239eb897);
}

function private function_b46f9bce4afba5e8(params) {
  function_4833b6303102ad96(self);
}

function private function_93965a8ef0c8818a(intel) {
  var_bb86f77304f193c4 = ob::function_8e85a31e9afefe86();

  if(!isDefined(var_bb86f77304f193c4)) {
    return 0;
  }

  var_c470f0e4d4820dcd = level.mapname == "mp_sat_lm_avalon_ob" || level.mapname == "mp_sat_avalon_quad_01_ob" || level.mapname == "mp_sat_avalon_quad_02_ob" || level.mapname == "mp_sat_avalon_quad_03_ob" || level.mapname == "mp_sat_avalon_quad_04_ob" || level.mapname == "mp_sat_avalon_city_ob";

  if(!var_c470f0e4d4820dcd) {
    return 0;
  }

  var_3e2d4cdd10c8c034 = istrue(var_bb86f77304f193c4.var_49178f6e5c220274);

  if(var_3e2d4cdd10c8c034) {
    if(function_b43d049c6470493e(intel.ref)) {
      return 0;
    } else {
      assert(function_6f377d2d0ce9b7b0(intel.ref), "<dev string:x24>" + intel.ref + "<dev string:x34>");
      return 1;
    }

    return;
  }

  if(function_6f377d2d0ce9b7b0(intel.ref)) {
    return 0;
  }

  assert(function_b43d049c6470493e(intel.ref), "<dev string:x24>" + intel.ref + "<dev string:x34>");
  return 1;
}

function private function_25ece215cb0c0aba(params) {
  if(!isPlayer(self)) {
    return;
  }

  var_4c952907fca5f153 = utility::getsharedfunc(#"zombie_intel", #"hash_ae79a668b3bc0aeb");

  if(var_4c952907fca5f153) {
    game_type = game_utility::getgametype();
    map_name = game_utility::getmapname();
    playlist_id = 0;
    playlist_name = "";

    if(game_utility_mp::matchmakinggame()) {
      playlist_id = getplaylistid();
      playlist_name = getplaylistname();
    }

    matchtime_ms = matchdata::gettimefrommatchstart(gettime());
    matchtime_ms = int(clamp(matchtime_ms, 0, 2147483647));
    [[var_4c952907fca5f153]](self, params, map_name, game_type, playlist_id, playlist_name, matchtime_ms);
  } else {
    script::demoforcesre("No shared function defined for sending 'collected Zombie Intel' dlog, this event will be dropped!");
  }

  var_421961f0ecaecd92 = utility::getsharedfunc(#"zombie_intel", #"hash_e95998f599062eec");

  if(var_421961f0ecaecd92) {
    [[var_421961f0ecaecd92]](self, params);
  } else {
    script::demoforcesre("No shared function defined for sending 'collected Zombie Intel' AE Event, this event will be dropped!");
  }

  function_4833b6303102ad96(self);
}