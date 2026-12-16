/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2357d2da662f08a9.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_30a611dc97bb45c;
#using script_33e3590e7eb028f3;
#using script_3c8ea7f78632414c;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using scripts\mp\common\equipment\haywire.gsc;
#using scripts\common\functionals_utility.gsc;
#using scripts\mp\br\gametypes\br_analytics.gsc;
#using scripts\mp\br\gametypes\br_redeploy_drone.gsc;
#using script_7b1e082b2533e255;
#using script_d661692006989e6;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\challenges;
#using scripts\mp\damage;
#using scripts\mp\entityheadicons;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;
#using scripts\mp\outofbounds;
#using scripts\mp\supers;
#using scripts\mp\weapons;

#namespace redeploy_drone_beacon;

function private autoexec main() {
  level callback::add(#"register_super", &function_a79bdcf7c079996b);
}

function private function_a79bdcf7c079996b(params) {
  if(isDefined(params.var_a3817c24c60dccd2)) {
    weapons::registerusedcallback("redeploy_drone_beacon", &function_1f0cca89fb5560f3);
    scriptable::scriptable_addusedcallbackbypart("super_redeploy_drone_beacon", &function_a0ae1275d83d575b);
    utility::registersharedfunc(#"superredeploydronebeacon", #"hash_3dd4fa0f710a2eff", &function_2d081ea2c9d0d3dc);
    initvariables();
    namespace_ca685a693c94e0ac::function_3d109d207b3bed3c();

    initdevgui();
  }
}

function private initvariables() {
  level.var_84113f58ceb29def = spawnStruct();
  level.var_84113f58ceb29def.var_99940544898cd60a = [];
  level.var_84113f58ceb29def.var_4559102c9e61b694 = [];
  level.var_84113f58ceb29def.var_64b444b311a94327 = function_fab30c0cb4afb103();
  level.var_84113f58ceb29def.var_44a4a4d9d8cef6a = getdvarfloat(@ "hash_fd4c74dc92420799", 60);
  level.var_84113f58ceb29def.var_5b2b05026adeb2c6 = getdvarfloat(@ "hash_b44a498da7e9c4b9", 60);
  level.var_84113f58ceb29def.var_ea05f6991f62a021 = getdvarint(@ "hash_fc527cb8aae04365");
  level.var_84113f58ceb29def.var_5b5adc941b3eef0b = getdvarint(@ "hash_936a0d8dbe3e4d50", 0);
  level.var_84113f58ceb29def.superbundle = supers_mp::function_5ffd3dfa9cc1e8de("super_redeploy_drone_beacon");
  level.var_84113f58ceb29def.var_446629d199376e1c = getdvarfloat(@ "hash_7b7280da5e242548", 0.3);
  level.var_84113f58ceb29def.var_196f9af72d3e0ce6 = getdvarfloat(@ "hash_65b75e4806eff5c8", 5);
  level.var_84113f58ceb29def.var_b57299604f9859a6 = level.var_84113f58ceb29def.var_196f9af72d3e0ce6 * 1000;
  character = 0;
  worldtest = 1;
  glass = 1;
  shotclip = 1;
  item = 0;
  vehicle = 1;
  playerclip = 1;
  ainosight = 0;
  itemclip = 0;
  vehicleclip = 1;
  waterclip = 0;
  cameraclip = 0;
  level.var_84113f58ceb29def.physicscontents = trace::create_contents(character, worldtest, glass, shotclip, item, vehicle, playerclip, ainosight, itemclip, vehicleclip, waterclip, cameraclip);
  function_58b9cd8e5390f63a();
  function_5f17c457e1a102fb();
}

function private getbrushmodel(targetname) {
  brushmodel = undefined;
  var_e2ed23938634d061 = getEntArray(targetname, "targetname");

  if(var_e2ed23938634d061.size > 0) {
    brushmodel = var_e2ed23938634d061[0];
  }

  return brushmodel;
}

function private function_58b9cd8e5390f63a() {
  level.var_84113f58ceb29def.var_5a845e43c11f08af = [];
  level.var_84113f58ceb29def.var_5a845e43c11f08af[0] = getbrushmodel("dynamic_redeploy_drone");

  if(!isDefined(level.var_84113f58ceb29def.var_5a845e43c11f08af[0])) {
    level.var_84113f58ceb29def.var_5a845e43c11f08af[0] = getbrushmodel("dynamic_redeploy_drone_high");
  }

  level.var_84113f58ceb29def.var_5a845e43c11f08af[2] = getbrushmodel("dynamic_redeploy_drone_short");
  level.var_84113f58ceb29def.var_5a845e43c11f08af[3] = getbrushmodel("dynamic_redeploy_drone_very_short");
  level.var_84113f58ceb29def.var_c6aa67b3666df296 = [];

  foreach(dronetype, brushmodel in level.var_84113f58ceb29def.var_5a845e43c11f08af) {
    if(isDefined(brushmodel)) {
      zoffset = (brushmodel.origin - brushmodel getpointinbounds(0, 0, -1))[2];
      level.var_84113f58ceb29def.var_c6aa67b3666df296[dronetype] = (0, 0, zoffset);
    }
  }
}

function private function_5f17c457e1a102fb() {
  level.var_84113f58ceb29def.movementparameters = spawnStruct();
  level.var_84113f58ceb29def.movementparameters.var_5276c775964358a6 = getdvarint(@ "hash_521bf4fafecb1dca", 60);
  level.var_84113f58ceb29def.movementparameters.var_2aa2badb3451a78c = getdvarint(@ "hash_88b474bd6434b0a1", 200);
  level.var_84113f58ceb29def.movementparameters.var_551db378f3d8f9d9 = getdvarfloat(@ "hash_b62baf4cdccb0ac4", 500);
  level.var_84113f58ceb29def.movementparameters.var_97160ac0ed09c3bb = getdvarfloat(@ "hash_d4bce7a24c7fce3", 0.7);
  level.var_84113f58ceb29def.movementparameters.var_10ba80ea9aef8808 = getdvarfloat(@ "hash_1aa5e66fc225fe8d", 10);
  level.var_84113f58ceb29def.movementparameters.var_bdf1a2f11c76b413 = getdvarfloat(@ "hash_c30189c200d92109", 0.5);
  level.var_84113f58ceb29def.movementparameters.var_f5123fffd5f1ad01 = getdvarfloat(@ "hash_9a3a9642c10c1abb", 0.7);
  level.var_84113f58ceb29def.movementparameters.var_fc5691fd2a2c4b00 = 1;
  level.var_84113f58ceb29def.movementparameters.var_67e3e11c9dc95874 = getdvarint(@ "hash_67b4d342165a62a8", 1);
}

function private function_fab30c0cb4afb103() {
  if(isdvardefined(@ "hash_44fc3109edd021d8")) {
    var_ee170620906fa1e3 = getdvarint(@ "hash_44fc3109edd021d8");
  } else {
    var_a3a9247b786f513f = function_bd2420ff11262fda();
    var_ee170620906fa1e3 = var_a3a9247b786f513f ?? 3000;
  }

  return var_ee170620906fa1e3;
}

function private function_bd2420ff11262fda() {
  var_e7d3a1ab0b898fea = namespace_ca685a693c94e0ac::function_e2f8d56220cffff5();
  var_e6112f2920d1bf52 = -2147483647;
  var_8a39ec3fa371e894 = 0;

  if(var_e7d3a1ab0b898fea.size > 0) {
    foreach(RedeployDrone in var_e7d3a1ab0b898fea) {
      if(isDefined(RedeployDrone) && var_e6112f2920d1bf52 < RedeployDrone.origin[2]) {
        var_e6112f2920d1bf52 = RedeployDrone.origin[2];
        var_8a39ec3fa371e894 = 1;
      }
    }
  }

  return var_8a39ec3fa371e894 ? var_e6112f2920d1bf52 : undefined;
}

function private function_2d081ea2c9d0d3dc() {
  if(isDefined(level.var_84113f58ceb29def) && isDefined(level.var_84113f58ceb29def.var_99940544898cd60a)) {
    return level.var_84113f58ceb29def.var_99940544898cd60a;
  }

  return [];
}

function private function_48376b58a631055c(messageref, var_f3f0e1a3ca12dad9) {
  player = self;

  if(var_f3f0e1a3ca12dad9) {
    player playlocalsound("fly_pickup_deny");
  }

  player lower_message::setlowermessageomnvar(messageref, undefined, 5);
}

function private function_5e80cd52e9aaf9b3() {
  player = self;
  candeploy = 1;
  failurereason = "";

  if(player isswimming()) {
    candeploy = 0;
    failurereason = "redeploy_drone_beacon_player_swimming";
  }

  return [candeploy, failurereason];
}

function private function_1f0cca89fb5560f3(grenade) {
  player = self;
  beacon = grenade;

  if(!isDefined(beacon)) {
    return;
  }

  beacon endon(#"death");
  level endon(#"game_ended");
  beacon.bundle = level.var_84113f58ceb29def.superbundle;
  function_febbf08f8d5ff5b5(player);

  if(isDefined(player)) {
    level.var_84113f58ceb29def.var_4559102c9e61b694[player getentitynumber()] = beacon;
  }

  beacon waittill(#"missile_stuck");
  beacon thread damage::monitordamage(beacon.bundle.maxhealth, "hitequip", &function_fa8d43d1d2fca5b4, &functionals_utility::function_cdfa6ea614436cc, 0);
  beacon haywire::function_7f69a1eb3d590f76(&function_b71530d08035e82a);
  [var_e8dd1215aee40ec6, var_39acc192cf8b5b7d] = function_1cb50bd1b9afca23(beacon.origin);
  [var_6e3627af6b3fcb27, failurereason] = function_dc655e1a815473cd(beacon, var_39acc192cf8b5b7d);
  utility::function_969f9f5596dba07a(beacon, &function_b71530d08035e82a);

  thread function_58292be7f9335e94(player, beacon, var_39acc192cf8b5b7d);

  if(var_6e3627af6b3fcb27) {
    beacon setscriptablepartstate("super_redeploy_drone_beacon", "connected_to_drone");
    thread function_ebc9af355a671df(beacon, var_39acc192cf8b5b7d, var_e8dd1215aee40ec6, player);
    challenges::function_4cfe18f48cc7a55c(player, undefined, "redeploy_beacon");
    challenges::function_a0936b0e5b4550f3("super_personal_redeploy_drone", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"));
    return;
  }

  beacon setscriptablepartstate("super_redeploy_drone_beacon", "disconnected_from_drone");
  beacon function_f686fbd2674f8ee8(player);
  beacon.headiconid = beacon entityheadicons::setheadicon_factionimage(0, 10);
  thread function_e2a57cc053399752(beacon);
  function_48376b58a631055c(failurereason);
  level thread br_analytics::function_57c1853cf6070a76(0);
}

function private function_febbf08f8d5ff5b5(player) {
  beacon = undefined;

  if(isDefined(player)) {
    beacon = level.var_84113f58ceb29def.var_4559102c9e61b694[player getentitynumber()];
  }

  function_983d8d57bfd53ce3(beacon);
}

function private function_fa8d43d1d2fca5b4(data) {
  beacon = self;
  beacon function_b0b69a849aff98a(data.attacker);
  function_983d8d57bfd53ce3(self);
}

function private function_1cb50bd1b9afca23(positiononground) {
  var_500a806248824ec7 = positiononground[2];
  var_e8dd1215aee40ec6 = undefined;
  cablelength = undefined;

  var_24519650b345291e = getDvar(@ "hash_a020da1472e07198", "<dev string:x24>");

  if(var_24519650b345291e == "<dev string:x25>" || var_24519650b345291e == "<dev string:x2d>") {
    var_e8dd1215aee40ec6 = 0;
    cablelength = 2744;
    return [var_e8dd1215aee40ec6, cablelength];
  } else if(var_24519650b345291e == "<dev string:x34>") {
    var_e8dd1215aee40ec6 = 2;
    cablelength = 2254;
    return [var_e8dd1215aee40ec6, cablelength];
  } else if(var_24519650b345291e == "<dev string:x3a>" || var_24519650b345291e == "<dev string:x45>") {
    var_e8dd1215aee40ec6 = 3;
    cablelength = 1636;
    return [var_e8dd1215aee40ec6, cablelength];
  }

  if(var_500a806248824ec7 + 2744 <= level.var_84113f58ceb29def.var_64b444b311a94327) {
    var_e8dd1215aee40ec6 = 0;
    cablelength = 2744;
  } else if(var_500a806248824ec7 + 2254 <= level.var_84113f58ceb29def.var_64b444b311a94327) {
    var_e8dd1215aee40ec6 = 2;
    cablelength = 2254;
  } else {
    var_e8dd1215aee40ec6 = 3;
    cablelength = 1636;
  }

  if(!isDefined(level.var_84113f58ceb29def.var_5a845e43c11f08af[var_e8dd1215aee40ec6])) {
    var_e8dd1215aee40ec6 = 0;
    cablelength = 2744;
  }

  return [var_e8dd1215aee40ec6, cablelength];
}

function private function_dc655e1a815473cd(beacon, var_39acc192cf8b5b7d) {
  canspawn = 1;
  failurereason = "";
  var_d0b43a20707ea6d9 = utility::function_e153375527829ec3(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, []);
  var_d0b43a20707ea6d9[var_d0b43a20707ea6d9.size] = beacon;

  if(level.var_84113f58ceb29def.var_ea05f6991f62a021 && level.var_84113f58ceb29def.var_99940544898cd60a.size >= level.var_84113f58ceb29def.var_ea05f6991f62a021) {
    canspawn = 0;
    failurereason = "redeploy_drone_beacon_max_drones_limit_reached";
  } else if(beacon islinked()) {
    canspawn = 0;
    failurereason = "redeploy_drone_beacon_moving_platforms_not_allowed";
  } else if(outofbounds::ispointinoutofbounds(beacon.origin)) {
    canspawn = 0;
    failurereason = "redeploy_drone_beacon_oob";
  } else if(!function_cabdc37291d265c8(beacon, var_39acc192cf8b5b7d, var_d0b43a20707ea6d9)) {
    canspawn = 0;
    failurereason = "redeploy_drone_beacon_insufficient_space";
  } else if(!function_19e3a546dd5016d3(beacon, var_39acc192cf8b5b7d, var_d0b43a20707ea6d9)) {
    canspawn = 0;
    failurereason = "redeploy_drone_beacon_insufficient_space";
  }

  return [canspawn, failurereason];
}

function private function_cabdc37291d265c8(beacon, var_609a8d45a401712a, var_d0b43a20707ea6d9) {
  var_b5efb7596277d71e = beacon.origin;
  var_9681c1c8f6304ed9 = 1;
  var_3a60ebaf56fd4086 = var_b5efb7596277d71e + (-90, -90, var_609a8d45a401712a - 50);
  var_3a83fdaf5723afd4 = var_b5efb7596277d71e + (90, 90, var_609a8d45a401712a + 50);
  hashit = physics_aabbquery(var_3a60ebaf56fd4086, var_3a83fdaf5723afd4, level.var_84113f58ceb29def.physicscontents, var_d0b43a20707ea6d9, "physicsquery_any", var_9681c1c8f6304ed9);
  return !hashit;
}

function private function_19e3a546dd5016d3(beacon, var_609a8d45a401712a, var_d0b43a20707ea6d9) {
  [cablestartposition, cableendposition, sphereradius] = function_7e8a1767296c22c2(beacon, var_609a8d45a401712a);
  hasfreespace = trace::sphere_trace_passed(cablestartposition, cableendposition, sphereradius, var_d0b43a20707ea6d9, level.var_84113f58ceb29def.physicscontents);
  return istrue(hasfreespace);
}

function private function_7e8a1767296c22c2(beacon, var_609a8d45a401712a) {
  var_47eadb96cc01a60 = 70;
  sphereradius = 21;
  cablestartposition = beacon.origin + (0, 0, var_609a8d45a401712a);
  cableendposition = beacon.origin + (0, 0, var_47eadb96cc01a60 + sphereradius);
  return [cablestartposition, cableendposition, sphereradius];
}

function function_ebc9af355a671df(beacon, var_9f43d9d20c3ceb38, var_e8dd1215aee40ec6, ownerplayer, var_2b2cc3c397e9a875) {
  level endon(#"game_ended");
  function_aaea23d1e4dfe58a(ownerplayer);
  var_2228f2166a96a1cc = function_b0dbc633d5ee4a19(beacon, var_9f43d9d20c3ceb38, var_e8dd1215aee40ec6, var_2b2cc3c397e9a875);
  var_2228f2166a96a1cc thread watchgameended();
  var_2228f2166a96a1cc thread function_ea7d84813d178622();
  var_b92c815eeebde2e = function_f31faa23480fab4e(ownerplayer, var_2228f2166a96a1cc.origin);
  var_96349fe443a52cfd = undefined;
  var_6e74adebfd673e60 = var_2228f2166a96a1cc;
  var_bfdd887656bee07c = 1;
  var_2c89aec68e0f8239 = 1;

  function_5f17c457e1a102fb();

  var_c053aa99fadec150 = namespace_ca685a693c94e0ac::function_baa604d4fd5d4f8b(var_b92c815eeebde2e, var_96349fe443a52cfd, var_6e74adebfd673e60, var_e8dd1215aee40ec6, var_bfdd887656bee07c, var_2c89aec68e0f8239, level.var_84113f58ceb29def.movementparameters);

  if(var_c053aa99fadec150) {
    var_2228f2166a96a1cc namespace_ca685a693c94e0ac::function_a3fd9eb43538a8fc();
    var_2228f2166a96a1cc function_209f89a0619f52fb();
    var_2228f2166a96a1cc thread function_11af88963d229c78(var_e8dd1215aee40ec6);
    var_2228f2166a96a1cc thread function_6510cc0c22532795(var_e8dd1215aee40ec6);
    var_2228f2166a96a1cc thread function_564f1ce4838346a9(ownerplayer);
    var_2228f2166a96a1cc thread function_3d86928823a0d849(beacon);

    if(isDefined(beacon)) {
      beacon setscriptablepartstate("super_redeploy_drone_beacon", "inactive");
    }

    return;
  }

  function_84844726fa2c77e6(var_2228f2166a96a1cc);
}

function private function_f31faa23480fab4e(ownerplayer, var_e34ce8a55488e525) {
  if(!isDefined(ownerplayer)) {
    return (var_e34ce8a55488e525 + (0, 0, 2800));
  }

  horizontaldir = var_e34ce8a55488e525 - ownerplayer.origin;
  horizontaldir = vectornormalize2(horizontaldir);
  return var_e34ce8a55488e525 + (horizontaldir[0] * -500, horizontaldir[1] * -500, 2800);
}

function private function_f686fbd2674f8ee8(ownerplayer) {
  beacon = self;

  if(isDefined(ownerplayer)) {
    beacon enablescriptableplayeruse(ownerplayer);
  }

  foreach(player in level.players) {
    if(isDefined(player)) {
      if(player != ownerplayer) {
        beacon disablescriptableplayeruse(player);
      }
    }
  }
}

function private function_b0dbc633d5ee4a19(beacon, var_9f43d9d20c3ceb38, var_e8dd1215aee40ec6, var_2b2cc3c397e9a875) {
  var_938e34fe9c42c7a4 = beacon.origin;
  spawnposition = var_938e34fe9c42c7a4 + (0, 0, var_9f43d9d20c3ceb38);
  var_ee67f890953af686 = ["scriptable_redeploy_drone", "scriptable_redeploy_drone_extended", "scriptable_redeploy_drone_short", "scriptable_redeploy_drone_very_short"];
  scriptablename = var_2b2cc3c397e9a875 ?? var_ee67f890953af686[var_e8dd1215aee40ec6];
  stationarydrone = spawnscriptable(scriptablename, spawnposition);
  assert(isDefined(stationarydrone));
  stationarydrone setscriptablepartstate("redeploy_drone", "unavailable");
  stationarydrone.var_bd4fec0091dedb5c = var_938e34fe9c42c7a4;
  stationarydrone.var_1c57fa0c3418118a = 1;
  stationarydrone.beacon = beacon;
  stationarydrone.var_fa94b25ca4c43790 = 1;
  stationarydrone.var_e8dd1215aee40ec6 = var_e8dd1215aee40ec6;
  stationarydrone.var_c38f24869857eab4 = 1;
  stationarydrone.var_f392d786d4155431 = 1;
  level.var_84113f58ceb29def.var_99940544898cd60a[level.var_84113f58ceb29def.var_99940544898cd60a.size] = stationarydrone;
  level thread br_analytics::function_57c1853cf6070a76(1);
  return stationarydrone;
}

function private function_209f89a0619f52fb() {
  stationarydrone = self;
  assert(isDefined(level.var_84113f58ceb29def.var_5a845e43c11f08af[stationarydrone.var_e8dd1215aee40ec6]), "<dev string:x4f>");
  var_938e34fe9c42c7a4 = stationarydrone.var_bd4fec0091dedb5c;
  var_d389fd25aba64a2d = var_938e34fe9c42c7a4 + level.var_84113f58ceb29def.var_c6aa67b3666df296[stationarydrone.var_e8dd1215aee40ec6];
  stationarydrone.brushmodel = spawn("script_model", var_d389fd25aba64a2d);
  stationarydrone.brushmodel clonebrushmodeltoscriptmodel(level.var_84113f58ceb29def.var_5a845e43c11f08af[stationarydrone.var_e8dd1215aee40ec6]);
}

function private function_6510cc0c22532795(var_e8dd1215aee40ec6) {
  var_2228f2166a96a1cc = self;

  if(!isDefined(var_2228f2166a96a1cc.brushmodel)) {
    return;
  }

  level endon(#"game_ended");
  var_2228f2166a96a1cc endon(#"death");
  var_2228f2166a96a1cc endon(#"redeploy_drone_destroyed");

  while(true) {
    var_2228f2166a96a1cc.brushmodel waittill(#"touching_platform");

    if(var_2228f2166a96a1cc getscriptablepartstate("redeploy_drone") == "available") {
      var_2228f2166a96a1cc.var_620062056e436253 = 1;
      var_2228f2166a96a1cc notify(#"force_drone_departure");
      return;
    }

    waitframe();
  }
}

function private function_aaea23d1e4dfe58a(ownerplayer) {
  if(!isDefined(ownerplayer)) {
    return;
  }

  var_ef832427c68eff57 = teams::getteamdata(ownerplayer.team, "alivePlayers");

  foreach(var_57b719901237f64d in var_ef832427c68eff57) {
    if(!isDefined(var_57b719901237f64d) || var_57b719901237f64d br_public::isplayerinorgoingtogulag() || var_57b719901237f64d.extracted || isbot(var_57b719901237f64d)) {
      continue;
    }

    if(level.var_84113f58ceb29def.var_5b5adc941b3eef0b && var_57b719901237f64d == ownerplayer) {
      continue;
    }

    var_57b719901237f64d thread hud_message::showsplash("br_redeploy_drone_beacon_notification", undefined, ownerplayer);
  }
}

function private function_30c77e5f99495a14(var_723f4827ff8bee0e) {
  self notify(#"hash_d6b097ff681ee71b");
  self endon(#"hash_d6b097ff681ee71b");
  wait level.var_84113f58ceb29def.var_446629d199376e1c;

  if(!isDefined(self)) {
    return;
  }

  var_b00939656410ff3a = gettime() - (self.var_7f8b13390aaca2ad ?? 0);

  if(var_b00939656410ff3a < level.var_84113f58ceb29def.var_b57299604f9859a6) {
    return;
  }

  if(self isonascender()) {
    var_723f4827ff8bee0e points::doscoreevent(#"super_redeploy_drone_beacon_supporting_teammate");
    self.var_7f8b13390aaca2ad = gettime();
  }
}

function private function_564f1ce4838346a9(var_723f4827ff8bee0e) {
  var_2228f2166a96a1cc = self;

  if(!isDefined(var_723f4827ff8bee0e)) {
    return;
  }

  level endon(#"game_ended");
  var_723f4827ff8bee0e endon(#"death_or_disconnect");
  var_2228f2166a96a1cc endon(#"death");
  var_2228f2166a96a1cc endon(#"redeploy_drone_destroyed");

  while(true) {
    var_2228f2166a96a1cc waittill(#"hash_deb112044b65f4c", var_37ab4be4fe43eb33);

    if(isDefined(var_37ab4be4fe43eb33) && var_37ab4be4fe43eb33.team == var_723f4827ff8bee0e.team && var_37ab4be4fe43eb33 != var_723f4827ff8bee0e) {
      var_37ab4be4fe43eb33 childthread function_30c77e5f99495a14(var_723f4827ff8bee0e);
    }
  }
}

function private function_3d86928823a0d849(beacon) {
  var_2228f2166a96a1cc = self;
  level endon(#"game_ended");
  var_2228f2166a96a1cc endon(#"death");
  var_2228f2166a96a1cc endon(#"redeploy_drone_destroyed");

  if(isDefined(beacon)) {
    beacon waittill(#"death");
  }

  var_2228f2166a96a1cc notify(#"force_drone_departure");
}

function private function_84844726fa2c77e6(var_2228f2166a96a1cc) {
  level.var_84113f58ceb29def.var_99940544898cd60a = arrayremove(level.var_84113f58ceb29def.var_99940544898cd60a, var_2228f2166a96a1cc);

  if(var_2228f2166a96a1cc getscriptablepartstate("redeploy_drone") == "available") {
    var_2228f2166a96a1cc namespace_ca685a693c94e0ac::function_7bcf0c5929770dbd();
  }

  function_cda45129efacf721(var_2228f2166a96a1cc.brushmodel);
  function_983d8d57bfd53ce3(var_2228f2166a96a1cc.beacon);
  var_2228f2166a96a1cc freescriptable();
  level thread br_analytics::function_9f3cb493eb7c33ee();
  var_2228f2166a96a1cc notify(#"death");
}

function private function_cda45129efacf721(brushmodel) {
  if(isDefined(brushmodel)) {
    brushmodel delete();
  }
}

function private watchgameended() {
  var_2228f2166a96a1cc = self;
  var_2228f2166a96a1cc endon(#"death");
  level waittill(#"game_ended");
  function_84844726fa2c77e6(var_2228f2166a96a1cc);
}

function private function_ea7d84813d178622() {
  var_2228f2166a96a1cc = self;
  var_2228f2166a96a1cc endon(#"death");
  var_2228f2166a96a1cc waittill(#"redeploy_drone_destroyed");
  function_84844726fa2c77e6(var_2228f2166a96a1cc);
}

function private function_a0ae1275d83d575b(instance, part, state, player, bautouse, usestring) {
  if(!(isDefined(instance) && isDefined(player))) {
    return;
  }

  beacon = instance;
  itemgiven = 0;
  var_fef370645e63bc2a = istrue(utility::callsharedfunc(#"game", #"iscommonitemenabled"));

  if(var_fef370645e63bc2a) {
    scriptablename = common_item::function_70d4affb770e8103("super_redeploy_drone_beacon");
    item = {
      #count: 1, #type: scriptablename
    };
    itemgiven = player common_item::function_2b5e2ff57d5f392(item, 0, 0);
  } else {
    itemgiven = br_pickups::br_forcegivecustompickupitem(player, "brloot_super_redeploy_drone_beacon", 1, 1);
  }

  if(itemgiven) {
    view_origin = player getvieworigin();
    var_b8b2f39fcba6d824 = 0;
    quantity = 1;

    if(var_fef370645e63bc2a) {
      level thread common_item::function_e8dfe5e68a7a03b4(player, level.var_84113f58ceb29def.superbundle);
    } else {
      player br_pickups::function_55de798ca5dc4080(82841, view_origin, var_b8b2f39fcba6d824, quantity);
    }

    hasexplosion = 0;
    function_983d8d57bfd53ce3(beacon.entity, hasexplosion);
    callbackparams = {
      #supername: "super_redeploy_drone_beacon", #player: player
    };
    callback::callback(#"hash_601d4c2ce8c7b499", callbackparams);
  }
}

function private function_983d8d57bfd53ce3(beacon, hasexplosion) {
  hasexplosion = hasexplosion ?? 1;

  if(isDefined(beacon)) {
    if(hasexplosion) {
      thread function_de3ccd022f011713(beacon.origin);
    }

    beacon delete();
  }
}

function private function_de3ccd022f011713(spawnposition) {
  if(level.gameended) {
    return;
  }

  explosion = spawnscriptable("super_redeploy_drone_beacon_explosion", spawnposition);
  level utility::waittill_any_timeout(5, "game_ended");
  explosion freescriptable();
}

function private function_e2a57cc053399752(beacon) {
  if(!isDefined(beacon)) {
    return;
  }

  level endon(#"game_ended");
  beacon endon(#"death");
  waittime = level.var_84113f58ceb29def.var_5b2b05026adeb2c6;
  wait waittime;
  function_983d8d57bfd53ce3(beacon);
}

function private function_11af88963d229c78(var_e8dd1215aee40ec6) {
  var_2228f2166a96a1cc = self;
  var_2228f2166a96a1cc notify(#"hash_7d446bd565644380");
  var_2228f2166a96a1cc endon(#"hash_7d446bd565644380");
  level endon(#"game_ended");
  var_2228f2166a96a1cc endon(#"death");
  var_2228f2166a96a1cc endon(#"redeploy_drone_destroyed");
  waittime = level.var_84113f58ceb29def.var_44a4a4d9d8cef6a;
  var_2228f2166a96a1cc utility::waittill_any_timeout(waittime, "force_drone_departure");
  function_983d8d57bfd53ce3(var_2228f2166a96a1cc.beacon);
  function_cda45129efacf721(var_2228f2166a96a1cc.brushmodel);
  var_2228f2166a96a1cc namespace_ca685a693c94e0ac::function_5feb841850cc465d(var_e8dd1215aee40ec6, var_2228f2166a96a1cc.var_620062056e436253);
  function_84844726fa2c77e6(var_2228f2166a96a1cc);
}

function private function_b0b69a849aff98a(attacker) {
  beacon = self;

  if(isPlayer(attacker) && isDefined(beacon.owner) && player_utility::playersareenemies(beacon.owner, attacker)) {
    attacker thread points::doscoreevent(#"destroyed_equipment");
  }
}

function private function_b71530d08035e82a(data) {
  beacon = self;
  function_983d8d57bfd53ce3(beacon);
}

function private initdevgui() {
  devgui::function_9082edeb5db93280("<dev string:x99>");
  devgui::add_devgui_command("<dev string:xbe>", "<dev string:xd4>");
  devgui::function_77df7fe7dd273e10();
}

function private function_58292be7f9335e94(player, beacon, var_39acc192cf8b5b7d) {
  if(!(isDefined(player) && isDefined(beacon))) {
    return;
  }

  player endon(#"disconnect");
  beacon endon(#"death");
  level endon(#"game_ended");
  waittime = 0.5;
  var_7dcefe966ed44576 = (1, 0, 0);

  while(true) {
    wait waittime;
    isdebugenabled = getdvarint(@ "hash_e0b5816cbcf9bbd1", 0) == 1;

    if(!isdebugenabled) {
      continue;
    }

    function_6d788666a4327191(beacon, var_39acc192cf8b5b7d, waittime, var_7dcefe966ed44576);
  }
}

function private function_6d788666a4327191(beacon, var_39acc192cf8b5b7d, waittime, var_7dcefe966ed44576) {
  [cablestartposition, cableendposition, sphereradius] = function_7e8a1767296c22c2(beacon, var_39acc192cf8b5b7d);
  level thread debug_utility::drawcylinder(cablestartposition, sphereradius, cableendposition[2] - cablestartposition[2], waittime, var_7dcefe966ed44576);
  level thread debug::drawsphere(cablestartposition, sphereradius, waittime, var_7dcefe966ed44576);
  level thread debug::drawsphere(cableendposition, sphereradius, waittime, var_7dcefe966ed44576);
}

# /