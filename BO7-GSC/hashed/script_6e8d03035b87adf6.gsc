/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6e8d03035b87adf6.gsc
**********************************************/

#using script_1637b912f50c85d2;
#using script_17267ea0966a3768;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using scripts\mp\br\gametypes\br_vip_quest.gsc;
#using scripts\mp\br\gametypes\br_assassination_quest.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_3e64ce907951397b;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using script_5560f3066718e34c;
#using scripts\mp\br\gametypes\br_quest_util.gsc;
#using scripts\mp\br\gametypes\br_scavenger_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\hud_message;
#using scripts\mp\supers;

#namespace super_contract_skipper;

function private autoexec __init__system__() {
  system::register(#"br_contract_skipper", undefined, undefined, &post_main);
}

function post_main() {
  if(isofflinetoolrun(31)) {
    return;
  }

  if(!getdvarint(@ "hash_63ecf319164aa7c2", 1)) {
    return;
  }

  if(!isbrgamemode()) {
    return;
  }

  level callback::add(#"register_super", &function_eaf810a5813f8c47);

  if(!utility::issharedfuncdefined(#"br_legendary_supply_drop", #"legendary_supply_oncrateuse")) {
    utility::registersharedfunc(#"br_legendary_supply_drop", #"legendary_supply_oncrateuse", &namespace_b07ae935f75c3c1d::function_4059aab25747f034);
  }

  level.var_cc57d6cf5780a3a2 = spawnStruct();
  level.var_cc57d6cf5780a3a2.var_123f39cf5c29f2c1 = getdvarint(@ "hash_434db37e194f878a", 0);
}

function function_eaf810a5813f8c47(params) {
  staticdata = level.superglobals.staticsuperdata["super_contract_skipper"];

  if(!isDefined(staticdata)) {
    return;
  }

  bundle = staticdata.bundle;

  if(!isDefined(bundle)) {
    return;
  }

  utility::registersharedfunc(#"super_contract_skipper", #"beginuse", &function_94a066006a40e28b);
  utility::registersharedfunc(#"super_contract_skipper", #"enduse", &function_993288d72d92a89f);
  utility::registersharedfunc(#"super_contract_skipper", #"ongive", &function_33d19532e0eced9b);
  utility::registersharedfunc(#"super_contract_skipper", #"unset", &function_d7ebc562ea0890a8);
}

function function_94a066006a40e28b() {
  player = self;
  result = player function_8a90b61ae014c775();
  return result;
}

function function_993288d72d92a89f() {
  player = self;
  player setclientomnvar("ui_field_upgrade_use", 0);
}

function function_33d19532e0eced9b(equipmentref, equipmentslot, variantid, attachments) {
  player = self;

  if(isDefined(self.super) && isDefined(self.super.staticdata) && isDefined(self.super.staticdata.id)) {
    supers_mp::function_2ea603a86a682ab0(self.super.staticdata.id);
  }
}

function function_d7ebc562ea0890a8() {
  player = self;
  supers_mp::function_2ea603a86a682ab0(0);
}

function function_8a90b61ae014c775() {
  player = self;
  task = br_contract_manager::function_28779161e0912456(player br_contract_manager::function_6b738bc71eb53bd4());

  if(!isDefined(task)) {
    player hud_message::showerrormessage(%"hash_269782a22360530f");
    player playlocalsound("fly_pickup_deny");
    return;
  }

  if(isDefined(task.contracttotaltime) && level.var_cc57d6cf5780a3a2.var_123f39cf5c29f2c1 > 0) {
    var_4a0a625c1e05f70b = int((gettime() - task.missiontime - task.contracttotaltime * 1000) / 1000);

    if(var_4a0a625c1e05f70b < level.var_cc57d6cf5780a3a2.var_123f39cf5c29f2c1) {
      player hud_message::showerrormessage(%"hash_739e909e5d36e42b", int(level.var_cc57d6cf5780a3a2.var_123f39cf5c29f2c1 - var_4a0a625c1e05f70b));
      player playlocalsound("fly_pickup_deny");
      return;
    }
  }

  objweapon = makeweapon("emp_pulse_device_mp");
  deploysuccess = weapon_utility::giveandfireoffhandreliable(objweapon);

  if(deploysuccess) {
    return player function_c2e0e867dd6023f2(task);
  }

  return supers_mp::refundsuper();
}

function function_c2e0e867dd6023f2(task) {
  player = self;
  player setclientomnvar("ui_super_ddos_screen_on", 1);
  time = getdvarfloat(@ "hash_f291eccacb78a528", 0.5);
  wait time;
  player thread function_fbf2037b85a657ea(task);
  return true;
}

function function_fbf2037b85a657ea(task) {
  player = self;
  contractname = "unknown";

  switch (br_contract_manager::function_e01c7810f3c75f0b(task.type.ref)) {
    case 1:
      rewards = task br_contract_manager::function_83f627106ef43736("assassin_target_killed", task.var_fe0156f1cf4e5f41);

      if(isDefined(rewards) && isDefined(rewards["plunder"])) {
        task br_contract_manager::function_1f816e3c3465df7e("br_assassination_complete_hunters_win", 1, rewards["plunder"]);
      }

      level thread br_public::brleaderdialogteam("mission_ass_success", player.team, 1, 1);
      task thread br_assassination_quest::function_72168f47af498225(1, rewards, "ContractSkipped");
      contractname = "bounty";
      break;
    case 2:
      br_quest_util::displaysquadmessagetoteam(task.team, player, 8, br_quest_util::getquestindex("scavenger"));
      task br_scavenger_quest::function_ff0d73b7a5e10829("scavenger_missioncomplete");
      rewards = task br_contract_manager::function_7d7e225a8f9c9222("scavenger", player);
      task thread br_scavenger_quest::function_9e6c6f406c9b58f2(1, rewards, "ContractSkipped");
      task br_scavenger_quest::function_ff0d73b7a5e10829("mission_scav_success", "dx_br_jpbm_");
      br_scavenger_quest::function_a11543dab390af1a(player, 1, 3 - task.cachescollected);
      contractname = "scavenger";
      break;
    case 3:
      task br_vip_quest::function_98f36a120cf3744b();
      level thread br_public::brleaderdialogteam("mission_hvt_success_third_person", player.team, 1, 1);
      contractname = "most_wanted";
      break;
    case 5:
      if(!isDefined(task.capturingplayer)) {
        task.capturingplayer = player;
      }

      task namespace_82decafd3957aee8::function_dd72e973244442d1(player.team);
      level thread br_public::brleaderdialogteam("mission_intel_success", player.team, 1, 1, undefined, "dx_br_jpbm_");
      contractname = "intel";
      break;
    case 10:
      task namespace_4b457d8a1589d3af::function_dd72e973244442d1(1, "Win");
      level thread br_public::brleaderdialogteam("hacker_phone_complete", player.team, 1, 1, undefined, "dx_br_bds4_");
      contractname = "hacker_phone";
      break;
    case 11:
      rewards = task br_contract_manager::function_83f627106ef43736("master_assassin_target_killed", task.var_fe0156f1cf4e5f41);

      if(isDefined(rewards) && isDefined(rewards["plunder"])) {
        task br_contract_manager::function_1f816e3c3465df7e("br_master_assassination_complete_hunters_win", 11, rewards["plunder"]);
      }

      task thread br_assassination_quest::function_72168f47af498225(1, rewards, "ContractSkipped");
      level thread br_public::brleaderdialogteam("mission_master_ass_success", player.team, 1, 1);
      contractname = "big_game_bounty";
      break;
    default:
      hud_message::showerrormessage(%"hash_680da8978e63fbbb");
      player playlocalsound("fly_pickup_deny");
      br_pickups::_givebrsuper("equip_emppulse", "super_contract_skipper", 1);
      break;
  }

  var_4a0a625c1e05f70b = gettime() - task.missiontime - task.contracttotaltime * 1000;
  player function_64e64210c17a9fda(contractname, var_4a0a625c1e05f70b);
}

function function_64e64210c17a9fda(contractname, var_4a0a625c1e05f70b) {
  player = self;
  eventparams = [];
  eventparams[eventparams.size] = "map_name";
  eventparams[eventparams.size] = level.mapname;
  eventparams[eventparams.size] = "circle_index";
  circleindex = -1;

  if(isDefined(level.br_circle) && isDefined(level.br_circle.circleindex)) {
    circleindex = level.br_circle.circleindex;
  }

  eventparams[eventparams.size] = circleindex;
  eventparams[eventparams.size] = "contract_name";
  eventparams[eventparams.size] = contractname;
  eventparams[eventparams.size] = "contract_current_time";
  eventparams[eventparams.size] = int(var_4a0a625c1e05f70b / 1000);
  eventparams[eventparams.size] = "use_time";
  eventparams[eventparams.size] = int(gettime() / 1000);
  player dlog_recordplayerevent("dlog_event_br_contract_skipper", eventparams);
}