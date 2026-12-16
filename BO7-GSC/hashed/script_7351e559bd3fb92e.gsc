/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7351e559bd3fb92e.gsc
**********************************************/

#using script_41ca196ee82fad4;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\mp\challenges;

#namespace namespace_267e59850acfe020;

function init() {
  if(level.ztron.var_f771214e277c6775) {
    return;
  }

  level callback::add("player_match_end", &function_ec69210ff289630e);
  thread function_5594d359674af8ee();
}

function function_5594d359674af8ee() {
  waitframe();
  callback::add(#"hash_6c71d319dc089c27", &function_4097242dc269636e);
  sat_achievements::function_e3b9dbbabcedac0a();

  thread init_devgui();
}

function function_4097242dc269636e(params) {
  event = params.event;
  player = params.player;

  if(!sat_achievements::function_d105e100bc8affcf(player)) {
    return;
  }

  if(player.ztron.var_8103a5c573d38485) {
    return;
  }

  switch (event) {
    case #"hash_de82c9f3af2aef6e":
      player sat_achievements::function_89dedee6aef63ffd(params);
      break;
    case #"sat_doa_foreverfated":
      player function_1105733d932ce839("sat_doa_foreverfated", 1);
      break;
    case #"sat_doa_fowlfivepiece":
      player function_1105733d932ce839("sat_doa_fowlfivepiece", 1);
      break;
    case #"sat_doa_reunited":
      player function_1105733d932ce839("sat_doa_reunited", 1);
      break;
    default:
      break;
  }
}

function private function_8643e6764ef43db9() {
  if(isbot(self)) {
    return false;
  }

  return true;
}

function function_c45fc48edd573928() {
  var_6c94b82bb72ed159 = 0;

  if(level.ztron.var_74a3707334cfe144) {
    var_6c94b82bb72ed159 = challenges::function_a23641f33e985edb(var_6c94b82bb72ed159, ae_utility::function_2d1565a236387b2(#"hash_9524fbd57e7761b0", #"firstperson"));
  }

  if(level.ztron.var_95d8c7a469393957) {
    var_6c94b82bb72ed159 = challenges::function_a23641f33e985edb(var_6c94b82bb72ed159, ae_utility::function_2d1565a236387b2(#"hash_9524fbd57e7761b0", #"hardcore"));
  }

  if(level.ztron.var_371903e5801e0e08) {
    var_6c94b82bb72ed159 = challenges::function_a23641f33e985edb(var_6c94b82bb72ed159, ae_utility::function_2d1565a236387b2(#"hash_9524fbd57e7761b0", #"casual"));
  }

  if(level.ztron.var_821569a51a0437ae) {
    var_6c94b82bb72ed159 = challenges::function_a23641f33e985edb(var_6c94b82bb72ed159, ae_utility::function_2d1565a236387b2(#"hash_9524fbd57e7761b0", #"casual"));
  }

  return var_6c94b82bb72ed159;
}

function function_db28e178f81942b2() {
  if(!function_8643e6764ef43db9()) {
    return;
  }

  callback::callback(#"hash_6c71d319dc089c27", {
    #player: self, #event: #"sat_doa_reunited"});
  aeeventname = #"ztron_papaback_defeated";
  aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
  gamemode = challenges::getchallengegamemode();
  eventparams = [];
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"version")] = 1;
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"hash_9524fbd57e7761b0")] = function_c45fc48edd573928();
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"gamemode")] = gamemode;

  if(isDefined(aeeventid)) {
    self function_2e45314624fdfdb8(aeeventid, eventparams);
  }
}

function function_68a2f4f33a03688a(value) {
  if(!function_8643e6764ef43db9()) {
    return;
  }

  aeeventname = #"hash_a6981102d6f8687d";
  aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
  gamemode = challenges::getchallengegamemode();
  eventparams = [];
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"version")] = 1;
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"value")] = int(value);
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"gamemode")] = gamemode;

  if(isDefined(aeeventid)) {
    self function_2e45314624fdfdb8(aeeventid, eventparams);
  }
}

function private function_ec69210ff289630e(data) {
  player = data.player;
  var_32a1a71bf8658c76 = player.ztron.var_b9361a06e37de074;

  if(var_32a1a71bf8658c76 && var_32a1a71bf8658c76 > 0) {
    player function_68a2f4f33a03688a(var_32a1a71bf8658c76);
  }
}

function private function_599cfddcbbd49d38(params) {
  foreach(player in level.players) {
    callback::callback(#"hash_6c71d319dc089c27", {
      #player: player, #event: getxhash(params[0])
    });
  }
}

function init_devgui(params) {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  var_89f6d95026005d05 = ["<dev string:x3a>", "<dev string:x4f>", "<dev string:x65>"];

  foreach(name in var_89f6d95026005d05) {
    devgui::function_cd4e263c1f3018ae("<dev string:x76>" + name, "<dev string:x8e>" + name, &function_599cfddcbbd49d38);
  }

  devgui::function_77df7fe7dd273e10();
}

# /