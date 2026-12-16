/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_72a098af390f1072.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace quest_chain;

function private autoexec __init__system__() {
  system::register(#"quest_chain", undefined, undefined, &post_main);
}

function post_main() {
  if(!isDefined(level.brgametype)) {
    return;
  }

  if(!getdvarint(@ "hash_33dfb5a00b144fa9", 1)) {
    return;
  }

  level thread initinternal();
}

function initinternal() {
  level endon(#"game_ended");
  utility::flag_wait("StartGameTypeCallbackFinished");
  initleveldata();
  setupcallbacks();
  function_1f8b1f080a6376f0();
}

function initleveldata() {
  assert(!isDefined(level.var_7f7712f1dc8a87b4), "<dev string:x24>");
  level.var_7f7712f1dc8a87b4 = spawnStruct();
  level.var_7f7712f1dc8a87b4.var_af2a0bc6b54931e = [];
  level.var_7f7712f1dc8a87b4.activechains = [];
  level.var_7f7712f1dc8a87b4.teaminstances = [];
  level.var_7f7712f1dc8a87b4.waittime = getdvarfloat(@ "hash_9170c7bf6eebab04", 5);
  level.var_7f7712f1dc8a87b4.var_e0a3f74ac0ff9479 = getdvarint(@ "hash_9f9977b7c37ebb8f", 1);
}

function setupcallbacks() {
  callback::add(#"hash_5da51e054f563a20", &oncontractstart);
  callback::add(#"hash_4db98ff8a0b15541", &oncontractend);
  utility::registersharedfunc(#"gametype", #"hash_b5249490580ccb18", &function_8fd3158891b99f0e);
}

function function_1f8b1f080a6376f0() {
  assert(isDefined(level.var_7f7712f1dc8a87b4), "<dev string:x51>");

  if(!isDefined(level.var_7f7712f1dc8a87b4)) {
    return;
  }

  var_3a6c717c90f4d156 = getdvarint(@ "hash_27fa6ed1a82a8436", 4);

  switch (var_3a6c717c90f4d156) {
    case 6:
      registerquestchain("elite", ["vip", "vip", "vip"], 0);
      break;
    case 5:
      registerquestchain("elite", ["elite_resurgence", "elite_resurgence", "elite_resurgence"], 0);
      break;
    case 4:
      registerquestchain("elite", ["elite_geiger", "safecracker", "elite_chopper"], 0);
      break;
    case 3:
      registerquestchain("elite", ["elite_chopper", "elite_geiger", "safecracker"], 0);
      break;
    case 2:
      registerquestchain("elite", ["safecracker", "elite_geiger", "elite_chopper"], 0);
      break;
    case 1:
      registerquestchain("elite", ["safecracker", "vip", "elite_chopper"], 0);
      break;
    default:
      registerquestchain("elite", ["scavenger", "vip", "intel"], 0);
      break;
  }
}

function registerquestchain(var_11da3fca8c3d852a, var_67d78488de2454fa, flags) {
  assert(isDefined(level.var_7f7712f1dc8a87b4), "<dev string:x51>");

  if(!isDefined(level.var_7f7712f1dc8a87b4)) {
    return;
  }

  level.var_7f7712f1dc8a87b4.var_af2a0bc6b54931e[var_11da3fca8c3d852a] = var_67d78488de2454fa;
}

function function_51eeee1b9f448eba(var_11da3fca8c3d852a, var_bcec7d4c9e80f6ae, var_d699a78e44b533ce, var_e00f33985eb6a4d2, var_e92aa0ac6a8a3a6e, var_c4ee18185b18dbf1, var_c894ca0e266a034f) {
  assert(isDefined(level.var_7f7712f1dc8a87b4), "<dev string:x51>");

  if(!isDefined(level.var_7f7712f1dc8a87b4)) {
    return;
  }

  task = self.task;

  if(!isDefined(task)) {
    return;
  }

  array = level.var_7f7712f1dc8a87b4.var_af2a0bc6b54931e[var_11da3fca8c3d852a];
  task.questchain = spawnStruct();
  task.questchain.ref = var_11da3fca8c3d852a;
  task.questchain.index = -1;
  task.questchain.len = array.size;
  task.questchain.dropcount = 0;
  task.questchain.var_35acf406e1ff3c1d = var_bcec7d4c9e80f6ae;
  task.questchain.var_e0c04778128f2e3d = var_d699a78e44b533ce;
  task.questchain.var_d1d480e7a4343fd1 = var_e00f33985eb6a4d2;
  task.questchain.var_8b3dce2c2540c1dd = var_e92aa0ac6a8a3a6e;
  task.questchain.var_8fd3158891b99f0e = var_c4ee18185b18dbf1;
  task.questchain.var_b14c50122ad3a864 = var_c894ca0e266a034f;
  task.questchain.startertask = task;
}

function oncontractstart(params) {
  if(!isDefined(level.var_7f7712f1dc8a87b4)) {
    return;
  }

  if(function_fad667532e76bc72(params.task)) {
    level thread function_f2d7a51c9f1de87(params.task, params.index);
  }
}

function oncontractend(params) {
  if(!isDefined(level.var_7f7712f1dc8a87b4)) {
    return;
  }

  if(function_182d3e78244dadee(params.index)) {
    questchain = level.var_7f7712f1dc8a87b4.teaminstances[params.index];

    if(params.task == questchain.startertask) {
      level thread function_c25f2bde1b6a73e6(params.task, params.index, params.success);
      return;
    }

    level thread function_11c4df5599649f04(params.task, params.index, params.success);
  }
}

function function_c25f2bde1b6a73e6(task, team, success) {
  function_9597c2caed3d8482(task, team, success);
  questchain = function_2d09fe0b8396ea40(team);
  assert(isDefined(questchain), "<dev string:x79>");

  if(isfunction(questchain.var_b14c50122ad3a864)) {
    task[[questchain.var_b14c50122ad3a864]](team, success);
  }

  level.var_7f7712f1dc8a87b4.activechains = arrayremove(level.var_7f7712f1dc8a87b4.activechains, questchain);
  level.var_7f7712f1dc8a87b4.teaminstances[team] = undefined;
}

function function_11c4df5599649f04(task, team, success) {
  level endon(#"game_ended");
  questchain = function_2d09fe0b8396ea40(team);
  assert(isDefined(questchain), "<dev string:xbf>");

  if(success) {
    if(level.var_7f7712f1dc8a87b4.var_e0a3f74ac0ff9479) {
      questchain.rewardpickup = 1;
      questchain waittill(#"hash_c915a2fb1067858f", reward);
      questchain.rewardpickup = undefined;
      function_1cb2ebfdb5d8d2e8(team);
    }
  }

  br_contract_manager::function_645d5f233e8b5442(team, undefined);
  level.contractmanager.currenttasks = arrayremove(level.contractmanager.currenttasks, task);

  if(success && questchain.index < questchain.len - 1) {
    function_55fe5497fb8b533c(task, team);
    return;
  }

  function_9597c2caed3d8482(task, team, success);
}

function function_8fd3158891b99f0e(group, team, rewardorigin, rewardangles, rewardscriptable, players, squadindex) {
  if(!isDefined(level.var_7f7712f1dc8a87b4)) {
    return;
  }

  if(function_182d3e78244dadee(team)) {
    questchain = function_2d09fe0b8396ea40(team);
    var_67d78488de2454fa = level.var_7f7712f1dc8a87b4.var_af2a0bc6b54931e[questchain.ref];
    contractref = var_67d78488de2454fa[questchain.index];
    contractbundle = br_contract_manager::function_33c901ddb7f5c50(contractref);
    groupref = contractbundle.rewardgroup;

    if(isDefined(group) && isDefined(groupref) && group == groupref && isfunction(questchain.var_8fd3158891b99f0e)) {
      [[questchain.var_8fd3158891b99f0e]](team, rewardorigin, rewardangles);
    }
  }
}

function function_f2d7a51c9f1de87(task, team) {
  level endon(#"game_ended");
  questchain = task.questchain;
  assert(isDefined(questchain), "<dev string:xfc>");

  if(!isDefined(questchain)) {
    return;
  }

  level.var_7f7712f1dc8a87b4.activechains[level.var_7f7712f1dc8a87b4.activechains.size] = questchain;
  level.var_7f7712f1dc8a87b4.teaminstances[team] = questchain;

  if(isfunction(questchain.var_35acf406e1ff3c1d)) {
    task[[questchain.var_35acf406e1ff3c1d]](team);
  }

  if(task.var_34a8bcec977ba3ee || questchain.index >= questchain.len - 1) {
    return;
  }

  if(level.var_7f7712f1dc8a87b4.waittime > 0) {
    wait level.var_7f7712f1dc8a87b4.waittime;
  }

  br_contract_manager::function_645d5f233e8b5442(team, undefined);
  level.contractmanager.currenttasks = arrayremove(level.contractmanager.currenttasks, task);
  function_55fe5497fb8b533c(task, team);
}

function function_55fe5497fb8b533c(task, team) {
  questchain = function_2d09fe0b8396ea40(team);
  assert(isDefined(questchain), "<dev string:x13a>");

  if(!isDefined(questchain)) {
    return;
  }

  questchain.index++;
  var_67d78488de2454fa = level.var_7f7712f1dc8a87b4.var_af2a0bc6b54931e[questchain.ref];
  contractref = var_67d78488de2454fa[questchain.index];
  teammates = teams::getteamdata(team, "players");
  player = undefined;

  foreach(teammate in teammates) {
    if(!isDefined(player)) {
      player = teammate;
    }

    if(isalive(teammate) && !isbot(teammate)) {
      player = teammate;
      break;
    }
  }

  if(isfunction(questchain.var_e0c04778128f2e3d)) {
    task[[questchain.var_e0c04778128f2e3d]](team);
  }

  player function_1cad6ce5620874e4(contractref, task.payload);
  task.payload = undefined;
}

function function_9597c2caed3d8482(task, team, success) {
  questchain = function_2d09fe0b8396ea40(team);
  assert(isDefined(questchain), "<dev string:x177>");

  if(!isDefined(questchain)) {
    return;
  }

  questchain.complete = 1;
  questchain.success = success;

  if(isfunction(questchain.var_d1d480e7a4343fd1)) {
    task[[questchain.var_d1d480e7a4343fd1]](team, success);
  }

  if(success && isDefined(questchain.startertask)) {
    br_contract_manager::function_645d5f233e8b5442(team, questchain.startertask);
    level.contractmanager.currenttasks[level.contractmanager.currenttasks.size] = questchain.startertask;

    if(isDefined(questchain.startertask.category)) {
      questindex = br_contract_manager::getquesttableindex(questchain.startertask.category);
      task br_contract_manager::function_3ee820240b414ddb(questindex);
    }
  }
}

function function_1cb2ebfdb5d8d2e8(team) {
  if(level.var_7f7712f1dc8a87b4.waittime <= 0) {
    return;
  }

  task = self;
  questchain = function_2d09fe0b8396ea40(team);
  assert(isDefined(questchain), "<dev string:x1af>");

  if(!isDefined(questchain)) {
    return;
  }

  level endon(#"game_ended");

  if(isfunction(questchain.var_8b3dce2c2540c1dd)) {
    task[[questchain.var_8b3dce2c2540c1dd]](team);
  }
}

function function_7e8b3b905b2c2360(var_11da3fca8c3d852a) {
  task = self.task;

  if(!(isDefined(task) && isDefined(task.questchain))) {
    return;
  }

  task.questchain.tablets = [];
  var_67d78488de2454fa = level.var_7f7712f1dc8a87b4.var_af2a0bc6b54931e[var_11da3fca8c3d852a];
  nexttablet = undefined;
  prevtablet = undefined;

  for(i = 0; i < var_67d78488de2454fa.size; i++) {
    contractref = var_67d78488de2454fa[i];
  }
}

function function_1cad6ce5620874e4(contractref, payload) {
  player = self;
  iselite = 1;
  tablet = br_contract_manager::function_afc15d4bdb062dff(contractref, player.origin, player.angles, iselite);
  tablet.task.payload = payload;
  player br_contract_manager::function_9490728b1fe4323(tablet);
}

function function_182d3e78244dadee(team) {
  return isDefined(level.var_7f7712f1dc8a87b4.teaminstances[team]);
}

function function_fad667532e76bc72(task) {
  return isDefined(task.questchain);
}

function function_2d09fe0b8396ea40(team) {
  return level.var_7f7712f1dc8a87b4.teaminstances[team];
}