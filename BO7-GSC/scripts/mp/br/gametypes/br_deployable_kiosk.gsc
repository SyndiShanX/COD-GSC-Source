/***********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_deployable_kiosk.gsc
***********************************************************/

#using script_16ea1b94f0f381b3;
#using script_194f8050b4a6d3a1;
#using script_26633cc19c31f1db;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_armory_kiosk.gsc;
#using scripts\mp\loot\common_kiosk.gsc;
#using scripts\mp\currency.gsc;
#using script_400030cfadc03f31;
#using script_4a3480d2e0833b9b;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\mp\br\gametypes\br_redeploy_drone.gsc;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using script_7b1e082b2533e255;
#using scripts\common\ae_utility;
#using scripts\common\script;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\challenges;
#using scripts\mp\hud_message;
#using scripts\mp\outofbounds;
#using scripts\mp\supers;
#using scripts\mp\weapons;

#namespace br_deployable_kiosk;

function private autoexec __init__system__() {
  system::register(#"br_deployable_kiosk", undefined, undefined, &post_main);
}

function post_main() {
  if(isofflinetoolrun(31)) {
    return;
  }

  if(!getdvarint(@ "scr_br_deployable_kiosk_enabled", 1)) {
    return;
  }

  if(!isbrgamemode()) {
    return;
  }

  function_2001c1a25351d3c6();
  function_1b5a4c5469c7f668();
  thread function_b815c117a2d6ea71();
}

function function_2001c1a25351d3c6() {
  namespace_ca685a693c94e0ac::initvariables();
  scriptable::scriptable_addusedcallback(&function_f9ef02b7c3a82505);
  level.deployablekiosks = spawnStruct();
  level.deployablekiosks.var_745b422219e67eeb = getdvarint(@ "hash_7d6d2cb2d139a844", 5);
  level.deployablekiosks.buystations = [];
  level.deployablekiosks.var_ead68225b02d1935 = getdvarint(@ "hash_37c837989177c57c", 7);
  level.deployablekiosks.var_c41faf9ad9c61181 = getdvarint(@ "hash_83b158696cbcbcfd", 0) == 1;
  level.deployablekiosks.var_c69cdd1baa75e2ac = getdvarint(@ "hash_3e56c6bbb230d4cd", 4000);
  level.deployablekiosks.var_fe3437bbc52ad866 = getdvarint(@ "hash_20375e1dd455ac75", 0);
  level.deployablekiosks.var_e253c9f921155d75 = getdvarint(@ "hash_2b642e46a41d6d73", 0);
  level.deployablekiosks.var_5bf6f7f59364efc8 = {
    #targets: [], #var_b67307bc31d9e86f: 1
  };
  weapons::registerusedcallback(#"deployable_kiosk_marker_mp", &function_37a10a66c4282777);
  br_circle::registercirclecallbacks(15, &function_6e1205af910a7779, &function_e2392f7910fae24e, &function_c7f9cff185ce87e5, &function_a59453e63a9bc44e);

  if(getdvarint(@ "hash_ad4aed3730427bc5", 1)) {
    level thread function_fd9b4fce6e78327a();
  }

  level._effect["deployable_kiosk_explosion"] = loadfxasset("vfx_iw9_prop_script_military_deployable_buystation");
}

function function_1b5a4c5469c7f668() {
  assert(isDefined(game["<dev string:x24>"]));
  game["dialog"]["deploy_ready"] = "dplb_wzan_redy";
  game["dialog"]["enemy_active"] = "dplb_wzan_nmy1";
  game["dialog"]["friendly_active"] = "dplb_wzan_frnd";
}

function private function_b815c117a2d6ea71() {
  utility::flag_wait("loadEquipmentBundles_finished");
  var_e89972838ed5fbcf = level.equipment.table["equip_deployable_kiosk_drop"].bundle;
  function_1cc0e3b19bbe480c(var_e89972838ed5fbcf.airdrop);
}

function function_1cc0e3b19bbe480c(var_2521fb91090b7188) {
  namespace_9f3964457e09acb7::function_d95b296cb7d6b294(var_2521fb91090b7188);
  utility::flag_wait("airdrop_init_crate_data");
  var_ba6814cd47c33a25 = airdrop::getleveldata(var_2521fb91090b7188);
  var_ba6814cd47c33a25.hasnointeraction = 1;
  var_ba6814cd47c33a25.capturevisualsdeletiondelay = 1.4;
  namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_2521fb91090b7188, #"hash_9975d82eada04c6c", &function_741b9abec1a3b9e);
  namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_2521fb91090b7188, #"hash_10aa0fcbbcad75fb", &function_8118115a4f040ff3);
  namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_2521fb91090b7188, #"hash_f35f0e2b6123474f", &function_5dce73d456f8ba69);
  namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_2521fb91090b7188, #"hash_cb68d69fe85eb56f", &function_6e9d8ba6cb62d8d7);
  namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_2521fb91090b7188, #"hash_e9a6accd033eb4b9", &function_14371b8d475c62ca);
}

function function_4ea13304e302cf2a(origin, angles = (0, 0, 0), var_8b674cd588a0201c = undefined) {
  targetstate = function_426cf7998a7f00d8();
  function_b9829f8c2dbaab91();
  target = {
    #var_8b674cd588a0201c: var_8b674cd588a0201c, #kiosk: undefined, #cancelled: 0, #failed: 0, #var_9aaebddcbd952541: 1, #var_614b263957df1978: undefined, #angles: angles, #origin: origin, #targetid: targetstate.var_b67307bc31d9e86f
  };
  targetstate.var_b67307bc31d9e86f++;
  targetstate.targets[targetstate.targets.size] = target;
  return target.targetid;
}

function function_3b2eefd0e491e3cd(targetid, var_614b263957df1978) {
  if(!isDefined(targetid) || !function_cf1e5789ca979453(var_614b263957df1978)) {
    return;
  }

  target = function_3cf3d8098e05c9d7(targetid);

  if(!isDefined(target) || !target.var_9aaebddcbd952541) {
    return;
  }

  target.var_614b263957df1978 = var_614b263957df1978;
}

function function_89d9b01a8deaecf7(targetid, kiosk) {
  if(!(isDefined(targetid) && isDefined(kiosk))) {
    return;
  }

  target = function_3cf3d8098e05c9d7(targetid);

  if(!isDefined(target)) {
    return;
  }

  target.kiosk = kiosk;
  target.origin = kiosk.origin;
  target.angles = kiosk.angles;
  target.var_614b263957df1978 = undefined;
  target.var_9aaebddcbd952541 = 0;
  target.failed = 0;
  target.cancelled = 0;
  target.var_8b674cd588a0201c = undefined;
}

function function_8ae7bc4f3e1e982f(targetid) {
  target = function_3cf3d8098e05c9d7(targetid);

  if(!isDefined(target)) {
    return;
  }

  target.failed = 1;
  target.cancelled = 0;
  target.kiosk = undefined;
  target.var_614b263957df1978 = undefined;
  target.var_8b674cd588a0201c = undefined;
}

function function_27d286fdbdd37401(targetid) {
  target = function_3cf3d8098e05c9d7(targetid);

  if(!isDefined(target)) {
    return;
  }

  target.failed = 0;
  target.cancelled = 1;
  target.kiosk = undefined;
  target.var_614b263957df1978 = undefined;
  target.var_8b674cd588a0201c = undefined;
}

function function_723054718bc154a5(targetid) {
  target = function_3cf3d8098e05c9d7(targetid);

  if(!isDefined(target) || !target.var_9aaebddcbd952541 || function_5755bf1594da64df(target) || !isDefined(target.var_8b674cd588a0201c)) {
    return 0;
  }

  return [[target.var_8b674cd588a0201c]](target.targetid);
}

function function_3cf3d8098e05c9d7(targetid) {
  if(!isDefined(targetid)) {
    return;
  }

  function_b9829f8c2dbaab91();
  targetstate = function_426cf7998a7f00d8();

  foreach(target in targetstate.targets) {
    if(target.targetid != targetid) {
      continue;
    }

    if(target.var_9aaebddcbd952541) {
      function_bd538bde8157c992(target);
      return target;
    }

    if(!isDefined(target.kiosk)) {
      return;
    }

    target.origin = target.kiosk.origin;
    target.angles = target.kiosk.angles;
    return target;
  }
}

function function_2fb4258a6b28de5d(var_aa490f87dc0f5c1b = 1) {
  var_9be4b6d390194cd5 = [];
  function_b9829f8c2dbaab91();
  targetstate = function_426cf7998a7f00d8();

  foreach(target in targetstate.targets) {
    if(!target.var_9aaebddcbd952541 || target.failed) {
      continue;
    }

    if(var_aa490f87dc0f5c1b && !function_5755bf1594da64df(target)) {
      continue;
    }

    var_9be4b6d390194cd5[var_9be4b6d390194cd5.size] = target;
  }

  return var_9be4b6d390194cd5;
}

function function_4fc195ced6b34583() {
  activetargets = [];

  if(!isDefined(level.deployablekiosks.buystations)) {
    return activetargets;
  }

  foreach(kiosk in level.deployablekiosks.buystations) {
    if(!function_89cad7b93fb573d4(kiosk)) {
      continue;
    }

    activetarget = {
      #targetid: kiosk.var_60de57e0dd65d20a, #kiosk: kiosk, #var_9aaebddcbd952541: 0, #angles: kiosk.angles, #origin: kiosk.origin
    };
    activetargets[activetargets.size] = activetarget;
  }

  return activetargets;
}

function function_89cad7b93fb573d4(kiosk) {
  if(!isDefined(kiosk) || !kiosk.var_ea4a540642460712) {
    return false;
  }

  return kiosk.var_489b750247daa5a8 && !kiosk.var_79d57f30d776cf31;
}

function private function_426cf7998a7f00d8() {
  if(!isDefined(level.deployablekiosks)) {
    level.deployablekiosks = spawnStruct();
  }

  if(!isDefined(level.deployablekiosks.var_5bf6f7f59364efc8)) {
    level.deployablekiosks.var_5bf6f7f59364efc8 = {
      #targets: [], #var_b67307bc31d9e86f: 1
    };
  }

  return level.deployablekiosks.var_5bf6f7f59364efc8;
}

function private function_b9829f8c2dbaab91() {
  targetstate = function_426cf7998a7f00d8();
  validtargets = [];

  foreach(target in targetstate.targets) {
    if(!isDefined(target) || target.failed || target.cancelled) {
      continue;
    }

    if(!target.var_9aaebddcbd952541 && !isDefined(target.kiosk)) {
      continue;
    }

    validtargets[validtargets.size] = target;
  }

  targetstate.targets = validtargets;
}

function private function_cf1e5789ca979453(var_614b263957df1978) {
  return isDefined(var_614b263957df1978.origin);
}

function private function_5755bf1594da64df(target) {
  function_bd538bde8157c992(target);
  return function_cf1e5789ca979453(target.var_614b263957df1978);
}

function private function_bd538bde8157c992(target) {
  if(function_cf1e5789ca979453(target.var_614b263957df1978.package)) {
    target.var_614b263957df1978 = target.var_614b263957df1978.package;
  }
}

function function_f9ef02b7c3a82505(instance, part, state, player, bautouse, usestring) {
  kiosk = instance.entity ?? instance;

  if(!kiosk.isdeployablekiosk) {
    return;
  }

  if(kiosk.isemped) {
    player playlocalsound("br_plunder_atm_cancel");
    player hud_message::showerrormessage(%"mp_br_ingame/emped_deployable_kiosk");
    return;
  }

  if(!kiosk.var_489b750247daa5a8) {
    player playlocalsound("br_plunder_atm_cancel");
    return;
  }

  if(player.iszombie) {
    player playlocalsound("br_plunder_atm_cancel");
    return;
  }

  if(!isDefined(instance.playersusing)) {
    instance.playersusing = [];
  }

  instance.playersusing[instance.playersusing.size] = player;

  if(utility::issharedfuncdefined(#"biometricscan", #"reportkeycardcount")) {
    [[utility::getsharedfunc(#"biometricscan", #"reportkeycardcount")]](player);
  }

  instance.isdeployablekiosk = 1;
  player thread common_kiosk::_runpurchasemenu(instance);
}

function function_9e519e111860d00f(player, location, fromevent, airdrop = undefined, var_599c89611404fc2d = undefined, var_60de57e0dd65d20a = undefined) {
  overridestruct = {
    #droporigin: location
  };
  overridestruct.extradata = {
    #var_60de57e0dd65d20a: var_60de57e0dd65d20a, #iskiosk: 1, #var_599c89611404fc2d: var_599c89611404fc2d, #fromevent: fromevent
  };

  if(!isDefined(airdrop)) {
    airdrop = level.equipment.table["equip_deployable_kiosk_drop"].bundle.airdrop;
  }

  thread namespace_9f3964457e09acb7::function_879c6e5ae52233df(airdrop, player, undefined, overridestruct);
}

function function_b84d40d9edae8f12(data) {
  function_f402ce4a8a176188();
  superbundle = level.superglobals.staticsuperdata["super_deployable_kiosk"].bundle;

  if(superbundle.var_127f49e33444be5a && superbundle.var_a20ca36a8d87ba8e) {
    data.time = superbundle.var_a20ca36a8d87ba8e;
  }

  thread br_armory_kiosk::function_61b87feb2e19416f(data);
}

function function_6ceb8e6acf7dfe70() {
  buystation = self;

  if(level.deployablekiosks.var_c41faf9ad9c61181) {
    foreach(deployablekiosk in level.deployablekiosks.buystations) {
      if(deployablekiosk == buystation) {
        continue;
      }

      if(deployablekiosk.var_ea4a540642460712) {
        continue;
      }

      if(!(isDefined(buystation.team) && isDefined(deployablekiosk.team))) {
        continue;
      }

      if(buystation.team == deployablekiosk.team) {
        deployablekiosk thread function_df1a908945100408();
      }
    }
  }

  var_d5f9285caa9e2b80 = 0;

  foreach(var_feb98d135312674 in level.deployablekiosks.buystations) {
    if(!isDefined(var_feb98d135312674)) {
      continue;
    }

    if(var_feb98d135312674.var_ea4a540642460712) {
      continue;
    }

    var_d5f9285caa9e2b80++;
  }

  if(var_d5f9285caa9e2b80 > level.deployablekiosks.var_ead68225b02d1935) {
    foreach(var_ab9a12de6502697 in level.deployablekiosks.buystations) {
      if(!isDefined(var_ab9a12de6502697) || var_ab9a12de6502697.var_ea4a540642460712) {
        continue;
      }

      var_ab9a12de6502697 thread function_df1a908945100408();
      break;
    }
  }
}

function function_6e1205af910a7779(dangercircleorigin, dangercircleradius, thresholdradius) {
  if(getdvarint(@ "hash_271d21fb3081ae5f", 0) == 1) {
    return;
  }

  if(!isDefined(level.deployablekiosks.buystations)) {
    return;
  }

  var_1bdc861911b3625e = dangercircleradius + level.var_ea96217a33eb6457;
  var_b37e42f15ca6902b = var_1bdc861911b3625e * var_1bdc861911b3625e;

  foreach(deployablekiosk in level.deployablekiosks.buystations) {
    var_8b217f269a1d0c8d = !isDefined(deployablekiosk.deconeffectcount) && exclusion_zones::function_1efc19de6199fff6(deployablekiosk.origin, 0, 0) == -1 && distance2dsquared(deployablekiosk.origin, dangercircleorigin) + level.var_ea96217a33eb6457 > var_b37e42f15ca6902b;

    if(deployablekiosk.var_489b750247daa5a8) {
      if(var_8b217f269a1d0c8d) {
        deployablekiosk function_f402ce4a8a176188();
      }

      continue;
    }

    if(!var_8b217f269a1d0c8d && !deployablekiosk.isemped) {
      function_c7f9cff185ce87e5(deployablekiosk);
    }
  }
}

function function_e2392f7910fae24e(dangercircleorigin, dangercircleradius, thresholdradius) {
  if(getdvarint(@ "hash_271d21fb3081ae5f", 0) == 1) {
    return;
  }

  if(!isDefined(level.deployablekiosks.buystations)) {
    return;
  }

  hiddenkiosks = [];

  foreach(deployablekiosk in level.deployablekiosks.buystations) {
    var_8b217f269a1d0c8d = !isDefined(deployablekiosk.deconeffectcount) && exclusion_zones::function_1efc19de6199fff6(deployablekiosk.origin, 0, 0) == -1 && !br_circle_util::ispointinmulticircledanger(deployablekiosk.origin, level.var_ea96217a33eb6457);

    if(deployablekiosk.var_489b750247daa5a8) {
      if(var_8b217f269a1d0c8d) {
        hiddenkiosks[hiddenkiosks.size] = deployablekiosk;
        deployablekiosk function_f402ce4a8a176188();
      }

      continue;
    }

    if(!var_8b217f269a1d0c8d && !deployablekiosk.isemped) {
      hiddenkiosks = arrayremove(hiddenkiosks, deployablekiosk);
      function_c7f9cff185ce87e5(deployablekiosk);
    }
  }

  return hiddenkiosks;
}

function function_a59453e63a9bc44e() {
  if(!isDefined(level.deployablekiosks.buystations)) {
    return;
  }

  foreach(deployablekiosk in level.deployablekiosks.buystations) {
    if(isDefined(deployablekiosk.var_489b750247daa5a8)) {
      deployablekiosk function_f402ce4a8a176188();
    }
  }
}

function function_c7f9cff185ce87e5(deployablekiosk) {
  if(deployablekiosk.var_96c948fbd84c94a6) {
    return;
  }

  deployablekiosk.var_489b750247daa5a8 = 1;

  if(!deployablekiosk.var_ea4a540642460712) {
    deployablekiosk setscriptablepartstate(#"screen", #"activated", 0);
  }

  deployablekiosk setscriptablepartstate(#"drone_deployable_kiosk", #"useable");
  deployablekiosk function_44807f7b02a309a1();
}

function function_f402ce4a8a176188() {
  deployablekiosk = self;
  deployablekiosk.var_489b750247daa5a8 = 0;

  if(!deployablekiosk.var_ea4a540642460712) {
    deployablekiosk setscriptablepartstate(#"screen", #"deactivated", 0);
  }

  deployablekiosk setscriptablepartstate(#"drone_deployable_kiosk", #"unusable");
  deployablekiosk setscriptablepartstate(#"objective", #"inactive");

  foreach(p in level.players) {
    kiosk = p.br_kiosk.entity ?? p.br_kiosk ?? p.common_kiosk.entity;

    if(kiosk == deployablekiosk) {
      p common_kiosk::_closepurchasemenuwithresponse(2);
    }
  }
}

function function_c0d46fd3da4248d0() {
  player = self;
  var_f40ecb3da0926369 = 0;

  foreach(drone in level.package_airdrop.var_a98dfcb2ca5e95bf) {
    if(drone.var_43afd42204b001ce.extradata.fromevent) {
      continue;
    }

    var_f40ecb3da0926369++;
  }

  if(var_f40ecb3da0926369 >= level.deployablekiosks.var_745b422219e67eeb) {
    player playlocalsound("br_plunder_atm_cancel");
    player hud_message::showerrormessage(%"mp_br_ingame/airspace_crowded_deployable_kiosk");
    return true;
  }

  return false;
}

function function_df1a908945100408() {
  if(self.var_ea4a540642460712) {
    return;
  }

  airdrop::destroycrate();
}

function function_f059cd8aa84a7ef8(eattacker) {
  drone = self;

  if(!isDefined(drone.owner)) {
    return;
  }

  eventparams = [];
  eventparams[eventparams.size] = "shots_taken";
  var_1994a551a4e4de5b = drone.var_1994a551a4e4de5b ?? 0;
  eventparams[eventparams.size] = var_1994a551a4e4de5b;
  eventparams[eventparams.size] = "shot_down";
  var_bef6a09a6455164 = isDefined(eattacker) ? 1 : 0;
  eventparams[eventparams.size] = var_bef6a09a6455164;
  eventparams[eventparams.size] = "shot_down_by_enemy";
  var_6df1bce6fb8d655a = isDefined(eattacker);
  var_76d4561635a1f09b = var_6df1bce6fb8d655a && drone.owner.team != eattacker.team ? 1 : 0;
  eventparams[eventparams.size] = var_76d4561635a1f09b;
  eventparams[eventparams.size] = "percentage_distance_travelled";
  var_2af4e711238d26da = distance2dsquared(drone.spawnlocation, drone.goto.origin);
  var_1499e283a2c587d9 = distance2dsquared(drone.spawnlocation, drone.origin);

  if(var_2af4e711238d26da <= 0) {
    percentagedistancetravelled = 100;
  } else {
    percentagedistancetravelled = var_1499e283a2c587d9 / var_2af4e711238d26da * 100;
  }

  eventparams[eventparams.size] = int(percentagedistancetravelled);
  eventparams[eventparams.size] = "weapon_shot_down";
  var_5160a78a1a7eb85f = isDefined(eattacker) && isDefined(eattacker.currentweapon) && isDefined(eattacker.currentweapon.basename);
  weaponshotdown = "";

  if(var_5160a78a1a7eb85f) {
    weaponshotdown = eattacker.currentweapon.basename;
  }

  eventparams[eventparams.size] = weaponshotdown;
  eventparams[eventparams.size] = "request_x";
  var_9fc7759a507e70a3 = drone.var_43afd42204b001ce.var_c2fa1e6335a19103[0] ?? -1;
  eventparams[eventparams.size] = var_9fc7759a507e70a3;
  eventparams[eventparams.size] = "request_y";
  var_9fc7749a507e6e70 = drone.var_43afd42204b001ce.var_c2fa1e6335a19103[1] ?? -1;
  eventparams[eventparams.size] = var_9fc7749a507e6e70;
  eventparams[eventparams.size] = "request_z";
  var_9fc7779a507e7509 = drone.var_43afd42204b001ce.var_c2fa1e6335a19103[2] ?? -1;
  eventparams[eventparams.size] = var_9fc7779a507e7509;
  eventparams[eventparams.size] = "total_squad_cash";
  eventparams[eventparams.size] = drone.var_fc180128df7ac0f5;
  eventparams[eventparams.size] = "circle_index";
  circleindex = -1;

  if(isDefined(level.br_circle) && isDefined(level.br_circle.circleindex)) {
    circleindex = level.br_circle.circleindex;
  }

  eventparams[eventparams.size] = circleindex;
  drone.owner dlog_recordplayerevent("dlog_event_br_deployable_kiosk", eventparams);
}

function private function_44807f7b02a309a1() {
  buystation = self;

  if(!isDefined(buystation) || !buystation.var_489b750247daa5a8) {
    return;
  }

  if(br_publicevents::ispubliceventoftypeactive(%"firesale")) {
    buystation setscriptablepartstate(#"objective", #"firesale_active", 0);
    return;
  }

  buystation setscriptablepartstate(#"objective", #"active", 0);
}

function private function_684d5852e6c56ef3() {
  buystation = self;
  level endon(#"game_ended");
  buystation endon(#"death");

  while(true) {
    level utility::waittill_any("public_event_firesale_start", "public_event_firesale_end");
    buystation function_44807f7b02a309a1();
  }
}

function function_37a10a66c4282777(grenade) {
  player = self;
  player endon(#"disconnect");
  grenade endon(#"explode_end");
  grenade thread script::notifyafterframeend("death", "explode_end");
  player thread function_c808653c400f63e0(grenade);
  grenade waittill(#"explode", position);
  player notify(#"hash_f8392c03ab1a3b19");
  thread function_c77328fac8befcba(position);

  if(outofbounds::ispointinoutofbounds(position) || player function_c0d46fd3da4248d0()) {
    if(isDefined(grenade)) {
      grenade delete();
    }

    if(isDefined(player.super)) {
      player supers_mp::refundsuper();
    }

    return;
  }

  challenges::function_a0936b0e5b4550f3("equip_deployable_kiosk_drop_jup", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"));
  function_9e519e111860d00f(player, position);

  if(isDefined(player.super)) {
    player supers_mp::superusefinished(undefined, undefined, undefined, 1);
  }
}

function private function_741b9abec1a3b9e(immediate) {
  playFX(utility::getfx("deployable_kiosk_explosion"), self.origin, anglesToForward(self.angles), anglestoup(self.angles));
  self playSound("br_deployable_kiosk_explode");

  if(isDefined(self.var_60de57e0dd65d20a)) {
    function_8ae7bc4f3e1e982f(self.var_60de57e0dd65d20a);
  }

  level.deployablekiosks.buystations = arrayremove(level.deployablekiosks.buystations, self);
  level.deployablekiosks.buystations = function_5713d46873b29625(level.deployablekiosks.buystations);
}

function function_6e9d8ba6cb62d8d7(drone) {
  if(isDefined(drone.var_43afd42204b001ce.extradata.var_60de57e0dd65d20a)) {
    function_3b2eefd0e491e3cd(drone.var_43afd42204b001ce.extradata.var_60de57e0dd65d20a, drone);
  }

  drone.var_92c7f6e9874d8adc = level.deployablekiosks.var_fe3437bbc52ad866;
  player = drone.var_43afd42204b001ce.player;
  totalplunder = 0;

  if(isDefined(player)) {
    teammates = level.teamdata[player.team]["alivePlayers"];

    if(teammates.size > 0) {
      foreach(teammate in teammates) {
        if(!isDefined(teammate)) {
          continue;
        }

        teammate thread hud_message::showsplash("br_deployable_kiosk_incoming", undefined, drone.owner);
        totalplunder += teammate currency::get_currency_amount("cash");
      }
    }

    drone playsoundtoplayer("kiosk_drone_eng_swt", player, drone);
  }

  drone.var_fc180128df7ac0f5 = totalplunder;
  team = drone.var_43afd42204b001ce.team;

  if(isDefined(team)) {
    goto = drone.goto;
    level thread br_public::brleaderdialogteam("friendly_active", team, 1, 2, undefined);
    droneteam = teams::getteamdata(team, "players");
    midwaypoint = ((goto.origin[0] + drone.origin[0]) / 2, (goto.origin[1] + drone.origin[1]) / 2, (goto.origin[2] + drone.origin[2]) / 2);
    var_f95922e04c20dd20 = br_public::droptogroundmultitrace(midwaypoint);
    var_a6b0ef283bbe5ad2 = br_public::droptogroundmultitrace(goto.origin);
    var_a11daf0a3d76391c = player_utility::script_getplayersinradius(var_f95922e04c20dd20, level.deployablekiosks.var_c69cdd1baa75e2ac, undefined, droneteam);
    var_b344704513ee3d32 = player_utility::script_getplayersinradius(var_a6b0ef283bbe5ad2, level.deployablekiosks.var_c69cdd1baa75e2ac, undefined, droneteam);
    var_a11daf0a3d76391c = arraycombine(var_a11daf0a3d76391c, var_b344704513ee3d32);

    if(isDefined(var_a11daf0a3d76391c) && var_a11daf0a3d76391c.size > 0) {
      br_public::brleaderdialog("enemy_active", 1, var_a11daf0a3d76391c, undefined, 2);
    }
  }
}

function function_14371b8d475c62ca(drone, eattacker) {
  if(isDefined(drone.var_43afd42204b001ce.extradata.var_60de57e0dd65d20a) && isDefined(drone.package)) {
    function_3b2eefd0e491e3cd(drone.var_43afd42204b001ce.extradata.var_60de57e0dd65d20a, drone.package);
  }

  drone function_f059cd8aa84a7ef8(eattacker);
}

function function_8118115a4f040ff3(isfirstactivation) {
  thread function_684d5852e6c56ef3();

  if(isfirstactivation) {
    self.reactivatefunc = &function_c7f9cff185ce87e5;
  }

  if(!self.isemped) {
    function_c7f9cff185ce87e5(self);
  }

  if(utility::flag_exist("br_final_circle") && getdvarint(@ "hash_ad4aed3730427bc5", 1)) {
    function_f402ce4a8a176188();
  }

  self.isdeployablekiosk = 1;
}

function private function_5dce73d456f8ba69(var_43afd42204b001ce) {
  kiosk = self;
  kiosk.var_60de57e0dd65d20a = var_43afd42204b001ce.extradata.var_60de57e0dd65d20a;

  if(isDefined(kiosk.var_60de57e0dd65d20a)) {
    function_3b2eefd0e491e3cd(kiosk.var_60de57e0dd65d20a, kiosk);
  }

  level.deployablekiosks.buystations[level.deployablekiosks.buystations.size] = kiosk;
  superbundle = level.superglobals.staticsuperdata["super_deployable_kiosk"].bundle;

  if(level.deployablekiosks.var_e253c9f921155d75 || superbundle.var_127f49e33444be5a) {
    namespace_9d8e359c3b1041e5::function_9b4fb0a03905926d(kiosk, &function_b84d40d9edae8f12);
    kiosk.var_5b3dbacfeda0fd01 = &function_b84d40d9edae8f12;
  }

  if(!kiosk.var_43afd42204b001ce.extradata.fromevent) {
    kiosk function_6ceb8e6acf7dfe70();
  }
}

function function_c808653c400f63e0(grenade) {
  player = self;
  player endon(#"disconnect");
  player endon(#"hash_f8392c03ab1a3b19");
  grenade waittill(#"death");
  waitframe();

  if(isDefined(player.super)) {
    player supers_mp::superusefinished(1);
  }
}

function function_c77328fac8befcba(position) {
  smoke_sfx = spawn("script_origin", position);
  smoke_sfx playLoopSound("smoke_carepackage_smoke_lp");
  wait 21;
  smoke_sfx playSound("smoke_canister_tail_dissipate");
  smoke_sfx stoploopsound("smoke_carepackage_smoke_lp");
  wait 5;
  smoke_sfx delete();
}

function function_fd9b4fce6e78327a() {
  level endon(#"game_ended");
  level waittill(#"br_final_circle");
  br_circle::function_e441e2dbc58966e8(15);

  if(isDefined(level.deployablekiosks.buystations)) {
    foreach(deployablekiosk in level.deployablekiosks.buystations) {
      deployablekiosk.var_96c948fbd84c94a6 = 1;
    }
  }

  function_a59453e63a9bc44e();
}