/********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\br_deployable_kiosk.gsc
********************************************************/

#using script_16ea1b94f0f381b3;
#using script_263974019a8ba3fa;
#using script_26633cc19c31f1db;
#using scripts\mp\killstreaks\airdrop.gsc;
#using scripts\mp\loot\common_kiosk.gsc;
#using scripts\mp\currency.gsc;
#using scripts\common\ae_utility;
#using scripts\common\script;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\challenges;
#using scripts\mp\gametypes\br_armory_kiosk;
#using scripts\mp\gametypes\br_circle;
#using scripts\mp\gametypes\br_circle_util;
#using scripts\mp\gametypes\br_public;
#using scripts\mp\gametypes\br_publicevents;
#using scripts\mp\gametypes\br_redeploy_drone;
#using scripts\mp\hud_message;
#using scripts\mp\outofbounds;
#using scripts\mp\supers;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\points;
#using scripts\mp\utility\teams;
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
  level.deployablekiosks.var_8b98ec71b78641e5 = getdvarfloat(@ "scr_br_deployable_kiosk_distance_threshold_gas", 1574);
  level.deployablekiosks.var_67285eb9a5690881 = getdvarfloat(@ "scr_br_deployable_kiosk_distance_threshold_gas_multi_circle", 1574);
  level.deployablekiosks.var_fe3437bbc52ad866 = getdvarint(@ "hash_20375e1dd455ac75", 0);
  level.deployablekiosks.var_e253c9f921155d75 = getdvarint(@ "hash_2b642e46a41d6d73", 0);
  weapons::registerusedcallback(#"hash_5d2751f016a281df", &function_37a10a66c4282777);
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
  namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_2521fb91090b7188, 2, &function_741b9abec1a3b9e);
  namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_2521fb91090b7188, 1, &function_8118115a4f040ff3);
  namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_2521fb91090b7188, 3, &function_5dce73d456f8ba69);
  namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_2521fb91090b7188, 7, &function_6e9d8ba6cb62d8d7);
  namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_2521fb91090b7188, 8, &function_1aa1999a09ffb7f2);
  namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_2521fb91090b7188, 9, &function_14371b8d475c62ca);
  namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_2521fb91090b7188, 10, &function_d6f879693c93f44a);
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

function function_9e519e111860d00f(player, location, fromevent, airdrop) {
  overridestruct = {
    #droporigin: location
  };
  overridestruct.extradata = {
    #fromevent: fromevent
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

    var_d5f9285caa9e2b80++;
  }

  if(var_d5f9285caa9e2b80 > level.deployablekiosks.var_ead68225b02d1935) {
    var_ab9a12de6502697 = level.deployablekiosks.buystations[0];
    var_ab9a12de6502697 thread function_df1a908945100408();
  }
}

function function_6e1205af910a7779(dangercircleorigin, dangercircleradius, thresholdradius) {
  if(getdvarint(@ "hash_271d21fb3081ae5f", 0) == 1) {
    return;
  }

  if(!isDefined(level.deployablekiosks.buystations)) {
    return;
  }

  var_1bdc861911b3625e = dangercircleradius + level.deployablekiosks.var_8b98ec71b78641e5;
  var_b37e42f15ca6902b = var_1bdc861911b3625e * var_1bdc861911b3625e;

  foreach(deployablekiosk in level.deployablekiosks.buystations) {
    var_8b217f269a1d0c8d = !isDefined(deployablekiosk.deconeffectcount) && exclusion_zones::function_1efc19de6199fff6(deployablekiosk.origin, 0, 0) == -1 && distance2dsquared(deployablekiosk.origin, dangercircleorigin) + level.deployablekiosks.var_8b98ec71b78641e5 > var_b37e42f15ca6902b;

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
    var_8b217f269a1d0c8d = !isDefined(deployablekiosk.deconeffectcount) && exclusion_zones::function_1efc19de6199fff6(deployablekiosk.origin, 0, 0) == -1 && !br_circle_util::ispointinmulticircledanger(deployablekiosk.origin, level.deployablekiosks.var_67285eb9a5690881);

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
  deployablekiosk setscriptablepartstate(#"screen", #"activated", 0);
  deployablekiosk setscriptablepartstate(#"drone_deployable_kiosk", #"useable");
  deployablekiosk function_44807f7b02a309a1();
}

function function_f402ce4a8a176188() {
  deployablekiosk = self;
  deployablekiosk.var_489b750247daa5a8 = 0;
  deployablekiosk setscriptablepartstate(#"screen", #"deactivated", 0);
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
  var_2af4e711238d26da = distance2dsquared(drone.spawnorigin, drone.goalorigin);
  var_1499e283a2c587d9 = distance2dsquared(drone.spawnorigin, drone.origin);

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
  var_9fc7759a507e70a3 = drone.requestx ?? -1;
  eventparams[eventparams.size] = var_9fc7759a507e70a3;
  eventparams[eventparams.size] = "request_y";
  var_9fc7749a507e6e70 = drone.requesty ?? -1;
  eventparams[eventparams.size] = var_9fc7749a507e6e70;
  eventparams[eventparams.size] = "request_z";
  var_9fc7779a507e7509 = drone.requestz ?? -1;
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
    buystation setscriptablepartstate(#"objective", #"hash_539923b92e6f9f19", 0);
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
  level.deployablekiosks.buystations = arrayremove(level.deployablekiosks.buystations, self);
  level.deployablekiosks.buystations = function_5713d46873b29625(level.deployablekiosks.buystations);
}

function private function_6e9d8ba6cb62d8d7(drone) {
  drone.var_92c7f6e9874d8adc = level.deployablekiosks.var_fe3437bbc52ad866;
  player = drone.var_43afd42204b001ce.player;
  location = drone.var_43afd42204b001ce.var_c2fa1e6335a19103;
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

  drone.spawnorigin = drone.origin;
  drone.goalorigin = drone.goto.origin;
  drone.requestx = location[0];
  drone.requesty = location[1];
  drone.requestz = location[2];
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

function private function_1aa1999a09ffb7f2(drone, eattacker) {
  if(!isDefined(drone.var_904083cc887feb96)) {
    drone.var_904083cc887feb96 = [];
  }

  if(!arraycontains(drone.var_904083cc887feb96, eattacker) && eattacker.team != drone.var_43afd42204b001ce.team) {
    drone.var_904083cc887feb96[drone.var_904083cc887feb96.size] = eattacker;
    eattacker points::doscoreevent(#"br_deployable_kiosk_damaged");
  }
}

function private function_d6f879693c93f44a(drone, eattacker) {
  if(isPlayer(eattacker) && eattacker.team != drone.var_43afd42204b001ce.team) {
    eattacker points::doscoreevent(#"br_deployable_kiosk_destroyed");
  }
}

function private function_14371b8d475c62ca(drone, eattacker) {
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