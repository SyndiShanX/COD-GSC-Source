/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3ff2458477d23489.gsc
**********************************************/

#using scripts\mp\loot\common_item_database.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\gametypes\br_contract_manager;
#using scripts\mp\gametypes\br_elite_broken_arrow;
#using scripts\mp\gametypes\br_public;
#using scripts\mp\gametypes\br_publicevents;
#using scripts\mp\gametypes\br_quest_util;
#using scripts\mp\gametypes\dmz_task_utils;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;
#using scripts\mp\rank;
#using scripts\mp\utility\disconnect_event_aggregator;
#using scripts\mp\utility\points;
#using scripts\mp\utility\teams;

#namespace namespace_4b457d8a1589d3af;

function autoexec main() {
  utility::registersharedfunc(#"hacker_phone", #"get_contract_data", &getcontractdata);
}

function getcontractdata(data) {
  function_e2ae31425d3fdf37(data);
  data.funcs["onInit"] = &quest_oninit;
  data.funcs["onTeamAssigned"] = &quest_onteamassigned;
  data.funcs["onEnterGulag"] = &quest_onentergulag;
  data.funcs["onPlayerRespawn"] = &quest_onrespawn;
  data.funcs["onPlayerKilled"] = &quest_onplayerkilled;
  data.funcs["onMarkPlayerAsEliminated"] = &function_22116566150b5d1;
  data.funcs["onPlayerDisconnect"] = &quest_onplayerdisconnect;
  data.funcs["onCancel"] = &quest_oncancel;
  data.funcs["onPlayerTearDown"] = &quest_onplayerteardown;
  data.funcs["onPlayerAssimilated"] = &quest_onplayerassimilated;
  data.funcs["bestRespawnMissionOrigin"] = &function_30e1c8272073cbc1;
  data.basetime = level.hackerphone.questmaxtime;
  level.contractmanager.var_47ca1f8bfd0c7ece = arraycombineunique(level.contractmanager.var_47ca1f8bfd0c7ece, [ &function_3696c4f50b8660c0]);
  level.contractmanager.var_f47c95550183eda9 = arraycombineunique(level.contractmanager.var_f47c95550183eda9, [ &function_be017604e50ab2b6]);
  callback::add(#"player_assimilated", &function_f91cdac8bffddf2a);
}

function function_e2ae31425d3fdf37(data) {
  quest_initvariables(data);
  quest_initdialog();
}

function private quest_initvariables(data) {
  level.hackerphone = spawnStruct();
  level.hackerphone.enabled = getdvarint(@ "hash_2665e66573a7705c", 1);
  level.hackerphone.questmaxtime = getdvarint(@ "hash_c7d4297bb4f79596", br_contract_manager::function_4bc46e9c9bb0d265("hacker_phone"));
  var_7f0e8624f9666f = getDvar(@ "hash_77a36e010a7b53f1", "");

  if(var_7f0e8624f9666f != "") {
    level.hackerphone.var_9334cfba1af074b6 = strtok(var_7f0e8624f9666f, " ");
  }

  if(isDefined(data.var_3e66e51a241b9989) && isDefined(data.var_3e66e51a241b9989.variant_object.var_be0adcc0147d2bfa)) {
    level.hackerphone.var_be0adcc0147d2bfa = data.var_3e66e51a241b9989.variant_object.var_be0adcc0147d2bfa;
  }

  level.hackerphone.var_aa043f8b416d469a = getdvarint(@ "hash_c4e08d2fdaab55f3", 75);
  level.hackerphone.var_a349e2b8d2c3c110 = getdvarint(@ "hash_23fab88c275bec9f", 20);
  level.hackerphone.var_1bc84b4e41e8e325 = getdvarint(@ "hash_3cf195484e92a076", 200);
  level.hackerphone.var_44015290e6d36c32 = getdvarint(@ "hash_630e4b6f3cc13d1e", 1);
  level.hackerphone.var_9a2f18f8d65edb93 = int(level.hackerphone.var_1bc84b4e41e8e325 / level.hackerphone.var_a349e2b8d2c3c110);
  level.hackerphone.var_18301b348a9b69de = getdvarint(@ "hash_7152a29b5f75e34d", 1);
}

function private quest_initdialog() {
  game["dialog"]["hacker_phone_start"] = "hack_wzan_msns";
  game["dialog"]["hacker_phone_nag"] = "hack_wzan_nag1";
  game["dialog"]["hacker_phone_missing"] = "hack_wzan_mrkl";
  game["dialog"]["hacker_phone_timer_expired"] = "hack_wzan_tmxp_01";
  game["dialog"]["hacker_phone_contract_hacked"] = "hack_wzan_cnhc";
  game["dialog"]["hacker_phone_complete"] = "hack_wzan_scmh";
}

function quest_oninit() {
  thread function_b5324ed349f5ea37();
  return level.hackerphone.enabled;
}

function function_74a499a320255c30() {
  teamsize = teams::getteamcount(self.team);
  contractlimit = 2;

  if(isDefined(teamsize)) {
    if(isarray(level.hackerphone.var_9334cfba1af074b6) && level.hackerphone.var_9334cfba1af074b6.size >= teamsize) {
      contractlimit = int(level.hackerphone.var_9334cfba1af074b6[teamsize - 1]);
    } else if(isarray(level.hackerphone.var_be0adcc0147d2bfa)) {
      foreach(var_ecd9a5d1d9ed34a in level.hackerphone.var_be0adcc0147d2bfa) {
        if(var_ecd9a5d1d9ed34a.teamsize == teamsize) {
          contractlimit = var_ecd9a5d1d9ed34a.contractlimit;
          break;
        }
      }
    }
  }

  return contractlimit;
}

function quest_onteamassigned() {
  self.category = "hacker_phone";
  teamname = self.team;
  self.var_5fff89b8a8a5275c = 0;
  self.var_c7c39713542d5360 = function_74a499a320255c30();
  self.payoutvalue = function_d9f029bfd94e972a(teamname);
  self.hackedinstances = [];

  if(!function_ea6b677a9aef07dd()) {
    function_62d7554f9f5e5e6f("br_hacker_phone_quest_failure", undefined, undefined, "Circle", 1);
    return;
  }

  quest_setteamdata(teamname);
  playersonteam = teams::getteamdata(teamname, "players");

  foreach(player in playersonteam) {
    if(!isDefined(player)) {
      continue;
    }

    player.canhackcontracts = 1;
    player setclientomnvar("ui_br_hacker_phone_state", 2);
  }

  splashref = br_contract_manager::function_7c9586992cf68ed1("br_hacker_phone_quest_start_team");
  br_contract_manager::function_5c7e547ccc13711b(splashref);
  br_contract_manager::function_ba80ad6a1d946b85(6, br_contract_manager::getquestindex("hacker_phone"));
  br_contract_manager::function_87e10a6e85d45d58("hacker_phone");
  br_contract_manager::function_9fe564137142e8ee(self.var_5fff89b8a8a5275c, function_74a499a320255c30());
  time = br_contract_manager::function_2f14979bf83bc3db(level.hackerphone.questmaxtime);
  br_contract_manager::function_3fbbc67df36be7bb(time);
  thread function_6140cb38d79c9bad(time);
  br_contract_manager::createquestobjicon("ui_map_icon_obj_hacker", "current", (0, 0, 0), self);
  objective_removeallfrommask(self.objectiveiconid);
  thread br_contract_manager::function_b6def068f44f04c9(self.objectiveiconid, teamname);
  function_597f7046b2cca91f(teamname);
  level thread br_public::brleaderdialogteam("hacker_phone_start", teamname, 1, 1, undefined);
}

function quest_setteamdata(teamname) {
  if(!isDefined(level.teamdata[teamname]["hackerPhonePaymentCountActive"])) {
    level.teamdata[teamname]["hackerPhonePaymentCountActive"] = 0;
  }

  if(!isDefined(level.teamdata[teamname]["hackerPhoneIncreasedPaymentCountActive"])) {
    level.teamdata[teamname]["hackerPhoneIncreasedPaymentCountActive"] = 0;
  }

  if(!isDefined(level.teamdata[teamname]["hackerPhonePaymentsRemaining"])) {
    level.teamdata[teamname]["hackerPhonePaymentsRemaining"] = 0;
  }

  if(!isDefined(level.teamdata[teamname]["hackedContractsData1"])) {
    level.teamdata[teamname]["hackedContractsData1"] = [];
  }

  if(!isDefined(level.teamdata[teamname]["hackedContractsData2"])) {
    level.teamdata[teamname]["hackedContractsData2"] = [];
  }
}

function function_d9f029bfd94e972a(teamname) {
  var_f4323195d896ce2e = level.hackerphone.var_aa043f8b416d469a;

  if(level.hackerphone.var_44015290e6d36c32) {
    var_58714c97368a2ed4 = getDvar(@ "hash_779eac48f0f0fa66", "75 45 35 30");
    var_db49575b197c522 = strtok(var_58714c97368a2ed4, " ");
    teamcount = int(min(teams::getteamcount(teamname), var_db49575b197c522.size));
    var_f4323195d896ce2e = int(var_db49575b197c522[teamcount - 1]);
  }

  if(isDefined(self.tablet)) {
    if(utility::issharedfuncdefined(#"gametype", #"getcontractplunderbonus")) {
      bonus = utility::callsharedfunc(#"gametype", #"getcontractplunderbonus", self);

      if(bonus > 0) {
        bonus /= level.hackerphone.var_9a2f18f8d65edb93;
        var_f4323195d896ce2e += bonus;
      }
    }
  }

  return int(var_f4323195d896ce2e);
}

function function_597f7046b2cca91f(teamname, useplayer) {
  var_48423c6dad66d9c3 = self.var_48423c6dad66d9c3;

  if(isDefined(useplayer)) {
    var_48423c6dad66d9c3 = useplayer;
  }

  closestcontract = function_ebf9d64ec0e672e7(var_48423c6dad66d9c3, teamname);
  thread function_3aa19d53350b80a9(closestcontract, teamname);
}

function function_ebf9d64ec0e672e7(var_48423c6dad66d9c3, teamname) {
  sortfrompoint = self.tablet.origin;

  if(isDefined(var_48423c6dad66d9c3)) {
    sortfrompoint = var_48423c6dad66d9c3.origin;
  } else {
    playersonteam = teams::getteamdata(teamname, "players");

    foreach(player in playersonteam) {
      if(!isDefined(player)) {
        continue;
      }

      sortfrompoint = player.origin;
      break;
    }
  }

  var_f41ce8d30238e0cc = [];

  foreach(closephone in level.contractmanager.activetablets) {
    if(!(isDefined(closephone) && isDefined(closephone.origin))) {
      continue;
    }

    if(isDefined(closephone.task) && isDefined(closephone.task.type) && isDefined(closephone.task.type.ref) && br_elite_broken_arrow::function_a24e8e6e0c75e020(closephone.task.type.ref)) {
      continue;
    }

    var_f41ce8d30238e0cc[var_f41ce8d30238e0cc.size] = closephone;
  }

  var_f41ce8d30238e0cc = sortbydistance(var_f41ce8d30238e0cc, sortfrompoint);
  var_f41ce8d30238e0cc = arrayremove(var_f41ce8d30238e0cc, self.hackedinstances);
  var_f41ce8d30238e0cc = arrayremove(var_f41ce8d30238e0cc, self.tablet);

  if(var_f41ce8d30238e0cc.size > 0) {
    closestphone = var_f41ce8d30238e0cc[0];
    function_73f1145ec85910e2(closestphone);
    return closestphone;
  }
}

function function_3aa19d53350b80a9(markeditem, teamname) {
  level endon(#"game_ended");
  self endon(#"hash_b34b1493e2094a8f");
  self endon(#"hash_68a1c9e178925a79");

  if(!isDefined(markeditem)) {
    return;
  }

  self.var_d0108c7e132f1bac = 0;

  while(!function_360aec946e88ae31()) {
    var_9d379c5ba8ece0bd = 0;

    if(self.var_d0108c7e132f1bac >= 70) {
      level thread br_public::brleaderdialogteam("hacker_phone_nag", teamname, 1, 0, undefined);
      var_9d379c5ba8ece0bd = 1;
      self.var_d0108c7e132f1bac = 0;
    }

    if(!isDefined(markeditem) || !arraycontains(level.contractmanager.activetablets, markeditem)) {
      level thread br_public::brleaderdialogteam("hacker_phone_missing", teamname, 1, 0, undefined, "dx_br_bds4_");
      var_9d379c5ba8ece0bd = 1;
    }

    if(var_9d379c5ba8ece0bd) {
      markeditem = function_ebf9d64ec0e672e7(self.var_48423c6dad66d9c3, teamname);
    }

    self.var_d0108c7e132f1bac++;
    wait 1;
  }
}

function function_73f1145ec85910e2(item) {
  if(self.var_317cb22c817030c5 == item) {
    return;
  }

  br_contract_manager::movequestobjicon(item.origin + (0, 0, 25));
  self.var_317cb22c817030c5 = item;
}

function function_65e79827fc9cbdf8(item, useplayer) {
  useplayer endon(#"death_or_disconnect");
  task = br_contract_manager::function_28779161e0912456(useplayer.team);

  if(function_bfdaee73858e4f26(item, useplayer.team)) {
    useplayer hud_message::showerrormessage("MP_BR_INGAME/HACKER_PHONE_ALREADY_HACKED");
    return;
  }

  if(level.hackerphone.var_18301b348a9b69de) {
    useplayer dmz_task_utils::function_ce0c366b96d23996("intel_pickup_phone_alt", 11);
  }

  task function_8daac702e97483cf(item, useplayer);
}

function function_bfdaee73858e4f26(item, teamname) {
  if(isDefined(item.var_7379b55339275347)) {
    if(arraycontains(item.var_7379b55339275347, teamname)) {
      return true;
    }
  }

  return false;
}

function function_fa9be0c3a117abb3(item, teamname) {
  if(!isDefined(item.var_7379b55339275347)) {
    item.var_7379b55339275347 = [];
  }

  item.var_7379b55339275347[item.var_7379b55339275347.size] = teamname;
  function_ea0142dd2875d9(teamname, item.index);
}

function function_84a49b91479880e(item, teamname) {
  if(isDefined(item.var_7379b55339275347) && arraycontains(item.var_7379b55339275347, teamname)) {
    item.var_7379b55339275347 = arrayremove(item.var_7379b55339275347, teamname);
    function_542963f1a1d18649(teamname, item.index);
  }
}

function function_8daac702e97483cf(item, useplayer) {
  if(function_bfdaee73858e4f26(item, useplayer.team)) {
    useplayer hud_message::showerrormessage("MP_BR_INGAME/HACKER_PHONE_ALREADY_HACKED");
    return;
  }

  task = br_contract_manager::function_28779161e0912456(useplayer br_contract_manager::function_6b738bc71eb53bd4());

  if(!isDefined(task)) {
    return;
  }

  if(!isDefined(self)) {
    return;
  }

  if(task != self) {
    return;
  }

  if(task function_360aec946e88ae31()) {
    return;
  }

  task function_fa9be0c3a117abb3(item, useplayer.team);
  task.hackedinstances[task.hackedinstances.size] = item;
  task.var_5fff89b8a8a5275c++;
  task.var_c7c39713542d5360 = function_74a499a320255c30() - task.var_5fff89b8a8a5275c;
  task br_contract_manager::function_9fe564137142e8ee(task.var_5fff89b8a8a5275c, function_74a499a320255c30());
  function_fb301c73f666fe9c(item, useplayer);

  if(task.var_317cb22c817030c5 == item) {
    task notify(#"hash_68a1c9e178925a79");
    task function_597f7046b2cca91f(useplayer.team, useplayer);
  }

  task.var_d0108c7e132f1bac = 0;
  playersonteam = teams::getteamdata(useplayer.team, "players");

  foreach(player in playersonteam) {
    xp = rank::getscoreinfoxp(#"br_mission_hacker_phone_contract_hacked");
    xpmultiplier = task.islegendarycontract ? 1 + level.var_a792abb228730d6f.var_5a5f96c0b3a351e0 : 1;
    player thread points::doscoreevent(#"br_mission_hacker_phone_contract_hacked", undefined, undefined, xp * xpmultiplier);
  }

  if(task function_360aec946e88ae31()) {
    task function_dd72e973244442d1(1, "Win");
    return;
  }

  level thread br_public::brleaderdialogteam("hacker_phone_contract_hacked", useplayer.team, 1, 0.5, undefined);
}

function function_6140cb38d79c9bad(time) {
  self endon(#"hash_b34b1493e2094a8f");
  level endon(#"game_ended");
  thread function_4d5bd9e78c2f51b1();
  wait time;
  function_62d7554f9f5e5e6f("br_hacker_phone_quest_timer_expired", "hacker_phone_timer_expired", undefined, "Time");
}

function function_4d5bd9e78c2f51b1() {
  self endon(#"hash_b34b1493e2094a8f");
  level endon(#"game_ended");
  hackablecontracts = level.contractmanager.activetablets;

  while(hackablecontracts.size >= self.var_c7c39713542d5360) {
    hackablecontracts = level.contractmanager.activetablets;
    hackablecontracts = arrayremove(hackablecontracts, self.hackedinstances);
    wait 1;
  }

  function_62d7554f9f5e5e6f("br_hacker_phone_quest_failure", undefined, undefined, "Circle");
}

function quest_onentergulag(player) {
  if(br_contract_manager::function_c0bc7ce931921c06(player)) {
    br_contract_manager::hidequestobjiconfromplayer(player);
  }
}

function quest_onrespawn(player) {
  if(br_contract_manager::function_c0bc7ce931921c06(player)) {
    br_contract_manager::showquestobjicontoplayer(player);
  }
}

function quest_onplayerkilled(attacker, victim) {
  quest_playerremoved(victim);
}

function function_22116566150b5d1(victim) {
  quest_playerremoved(victim);
}

function quest_onplayerdisconnect(player) {
  quest_playerremoved(player);
}

function quest_playerremoved(player) {
  if(player.team == self.team) {
    filter = br_contract_manager::function_42827c79f1968770(player, level.contractmanager.defaultfilter);

    if(!br_quest_util::isteamvalid(self.team, filter)) {
      function_62d7554f9f5e5e6f(undefined, undefined, undefined, "Killed");
    }
  }
}

function quest_oncancel(team) {
  if(self.team == team) {
    function_62d7554f9f5e5e6f(undefined, undefined, undefined, "Cancel");
  }
}

function function_62d7554f9f5e5e6f(splashref, voiceref, delayoverride, endstate, skipwait) {
  if(isDefined(splashref)) {
    br_contract_manager::function_5c7e547ccc13711b(splashref);
  }

  delay = 0;

  if(isDefined(delayoverride)) {
    delay = delayoverride;
  }

  if(isDefined(voiceref)) {
    level thread br_public::brleaderdialogteam(voiceref, self.team, 1, delay, undefined);
  }

  thread function_dd72e973244442d1(0, endstate, skipwait);
}

function function_360aec946e88ae31() {
  if(self.var_5fff89b8a8a5275c >= function_74a499a320255c30()) {
    return true;
  }

  return false;
}

function function_dd72e973244442d1(success, endstate, skipwait) {
  if(self.ended) {
    return;
  }

  self.ended = 1;
  level endon(#"game_ended");
  self notify(#"hash_b34b1493e2094a8f");
  contractor = self.contractoractive;

  if(!skipwait) {
    wait level.contractmanager.var_dc52ccd301b92f4f ?? 0.3;
  }

  teamname = self.team;
  quest_cleanup(teamname);
  br_contract_manager::endcontract(success, undefined, undefined, undefined, endstate);

  if(success) {
    thread function_c612710556886eb7(teamname, contractor);
  }
}

function quest_cleanup(teamname) {
  if(br_contract_manager::checkforactiveobjicon()) {
    br_contract_manager::deletequestobjicon();
  }

  playersonteam = teams::getteamdata(teamname, "players");

  foreach(player in playersonteam) {
    if(isDefined(player)) {
      player.canhackcontracts = undefined;
      player setclientomnvar("ui_br_hacker_phone_state", 0);
    }
  }

  foreach(taskinstance in self.hackedinstances) {
    function_84a49b91479880e(taskinstance, teamname);
  }
}

function function_c612710556886eb7(teamname, contractor) {
  level endon(#"game_ended");
  params = spawnStruct();
  params.intvar = level.hackerphone.var_9a2f18f8d65edb93;
  splashref = br_contract_manager::function_7c9586992cf68ed1("br_hacker_phone_quest_complete");
  br_contract_manager::function_5c7e547ccc13711b(splashref, params);
  level thread br_public::brleaderdialogteam("hacker_phone_complete", teamname, 1, 1.5, undefined);
  br_contract_manager::function_7d7e225a8f9c9222("hacker_phone", self.origin, self.team, self);
  function_98fd79adf815d470(teamname);

  if(!function_8ff586a423ffc3f(teamname)) {
    wait 4;
  }

  playersonteam = teams::getteamdata(teamname, "players");

  foreach(player in playersonteam) {
    if(!isDefined(player)) {
      continue;
    }

    player.var_d7c6c2a492dda544 = 1;
  }

  if(contractor) {
    thread function_920a0b43782fbff9(teamname);
    return;
  }

  thread function_c1663eff1189276b(teamname);
}

function function_8ff586a423ffc3f(teamname) {
  return level.teamdata[teamname]["hackerPhonePaymentCountActive"] > 0;
}

function function_c1663eff1189276b(teamname) {
  level.teamdata[teamname]["hackerPhonePaymentCountActive"]++;
  level.teamdata[teamname]["hackerPhonePaymentsRemaining"] = level.hackerphone.var_9a2f18f8d65edb93;
  function_21042e64474d3d7b(teamname);
  thread function_44c7e5f6277fe8fd(teamname);
  thread function_8ad899d49a0b6a08(teamname);
}

function function_4d6acaaca1dc02(teamname) {
  level endon(#"game_ended");
  wait 0.05;

  for(var_d2f24fe0bcede77b = level.teamdata[teamname]["hackerPhonePaymentsRemaining"]; var_d2f24fe0bcede77b > 0; var_d2f24fe0bcede77b--) {
    wait level.hackerphone.var_a349e2b8d2c3c110;
  }

  level.teamdata[teamname]["hackerPhoneIncreasedPaymentCountActive"]--;
}

function function_920a0b43782fbff9(teamname) {
  level.teamdata[teamname]["hackerPhoneIncreasedPaymentCountActive"]++;
  level.teamdata[teamname]["hackerPhonePaymentsRemaining"] = level.hackerphone.var_9a2f18f8d65edb93;
  function_21042e64474d3d7b(teamname);
  thread function_44c7e5f6277fe8fd(teamname);
  thread function_4d6acaaca1dc02(teamname);
}

function function_8ad899d49a0b6a08(teamname) {
  level endon(#"game_ended");
  wait 0.05;

  for(var_d2f24fe0bcede77b = level.teamdata[teamname]["hackerPhonePaymentsRemaining"]; var_d2f24fe0bcede77b > 0; var_d2f24fe0bcede77b--) {
    wait level.hackerphone.var_a349e2b8d2c3c110;
  }

  level.teamdata[teamname]["hackerPhonePaymentCountActive"]--;
}

function function_44c7e5f6277fe8fd(teamname) {
  level notify("monitor_payout_" + teamname);
  level endon("monitor_payout_" + teamname);
  level endon(#"game_ended");
  thread function_f509949a511864da(teamname);

  while(level.teamdata[teamname]["hackerPhonePaymentsRemaining"] > 0) {
    wait level.hackerphone.var_a349e2b8d2c3c110;
    function_21042e64474d3d7b(teamname);
  }
}

function function_21042e64474d3d7b(teamname) {
  if(level.teamdata[teamname]["hackerPhonePaymentsRemaining"] > 0) {
    level.teamdata[teamname]["hackerPhonePaymentsRemaining"]--;
  }

  payoutvalue = function_d57a908a09b65032(teamname);
  var_ef832427c68eff57 = teams::getteamdata(teamname, "alivePlayers");

  foreach(player in var_ef832427c68eff57) {
    if(isDefined(player) && payoutvalue > 0 && player.var_d7c6c2a492dda544 && !player br_public::isplayerinorgoingtogulag()) {
      bundlename = common_item_database::function_ca9ca606e66b5911("brloot_payment_hacker_phone");
      itembundle = common_item::function_90c3e0c1fd55d6b6(bundlename);
      var_3bccce43992ea993 = spawnStruct();
      var_3bccce43992ea993.type = itembundle.scriptable;
      var_3bccce43992ea993.count = payoutvalue;
      player common_item::function_96119bed8ab4c5d9(var_3bccce43992ea993, 1, 1);
      pickupsfx = function_371a1a7a67c55dc7(teamname);
      player playlocalsound(pickupsfx);
      player setclientomnvar("ui_br_hacker_phone_remaining_payments", level.teamdata[teamname]["hackerPhonePaymentsRemaining"]);

      if(isDefined(player.var_d8f8cc0486eccd5e)) {
        player.var_d8f8cc0486eccd5e["totalPayout"] = player.var_d8f8cc0486eccd5e["totalPayout"] + payoutvalue * 10;
      }
    }
  }
}

function function_f509949a511864da(teamname) {
  level endon("monitor_payout_" + teamname);
  level endon(#"game_ended");
  var_a8968efab6722160 = teams::getteamdata(teamname, "players");

  for(var_d2f24fe0bcede77b = level.teamdata[teamname]["hackerPhonePaymentsRemaining"]; var_d2f24fe0bcede77b > 0; var_d2f24fe0bcede77b--) {
    if(var_d2f24fe0bcede77b == 3) {
      foreach(player in var_a8968efab6722160) {
        if(isDefined(player) && player.team == teamname) {
          br_contract_manager::displayplayersplash(player, "br_hacker_phone_quest_payment_expiring");
        }
      }
    }

    wait level.hackerphone.var_a349e2b8d2c3c110;
  }

  function_8e88cc2537a846d6(teamname, 0);

  foreach(player in var_a8968efab6722160) {
    if(isDefined(player) && player.team == teamname) {
      br_contract_manager::displayplayersplash(player, "br_hacker_phone_quest_payment_expired");
    }
  }

  wait 0.05;

  foreach(player in var_a8968efab6722160) {
    if(isDefined(player)) {
      player.var_d7c6c2a492dda544 = undefined;
    }
  }
}

function function_d57a908a09b65032(teamname) {
  var_e004b61e2a0d37cc = level.teamdata[teamname]["hackerPhonePaymentCountActive"] * self.payoutvalue;
  var_fcef3a3384f52aa9 = 0;

  if(isDefined(level.br_pe_data[%"contractor"])) {
    var_fcef3a3384f52aa9 = level.teamdata[teamname]["hackerPhoneIncreasedPaymentCountActive"] * self.payoutvalue * level.br_pe_data[%"contractor"].var_2371647dff4b6751;
  }

  return var_e004b61e2a0d37cc + var_fcef3a3384f52aa9;
}

function function_ea0142dd2875d9(teamname, itemindex) {
  var_3b64353cd4092f63 = level.teamdata[teamname]["hackedContractsData1"].size + level.teamdata[teamname]["hackedContractsData2"].size;
  assert(var_3b64353cd4092f63 <= function_74a499a320255c30(), "<dev string:x24>");

  if(level.teamdata[teamname]["hackedContractsData1"].size < 2) {
    level.teamdata[teamname]["hackedContractsData1"][level.teamdata[teamname]["hackedContractsData1"].size] = itemindex;
    function_5a0cef6e706aa69e(teamname, level.teamdata[teamname]["hackedContractsData1"], "ui_br_hacked_phones_data1");
    return;
  }

  level.teamdata[teamname]["hackedContractsData2"][level.teamdata[teamname]["hackedContractsData2"].size] = itemindex;
  function_5a0cef6e706aa69e(teamname, level.teamdata[teamname]["hackedContractsData2"], "ui_br_hacked_phones_data2");
}

function function_542963f1a1d18649(teamname, itemindex) {
  if(arraycontains(level.teamdata[teamname]["hackedContractsData1"], itemindex)) {
    level.teamdata[teamname]["hackedContractsData1"] = arrayremove(level.teamdata[teamname]["hackedContractsData1"], itemindex);
    function_5a0cef6e706aa69e(teamname, level.teamdata[teamname]["hackedContractsData1"], "ui_br_hacked_phones_data1");
    return;
  }

  if(arraycontains(level.teamdata[teamname]["hackedContractsData2"], itemindex)) {
    level.teamdata[teamname]["hackedContractsData2"] = arrayremove(level.teamdata[teamname]["hackedContractsData2"], itemindex);
    function_5a0cef6e706aa69e(teamname, level.teamdata[teamname]["hackedContractsData2"], "ui_br_hacked_phones_data2");
  }
}

function function_b1ff2c2ce1c9f270(player, teamname) {
  if(isDefined(level.teamdata[teamname]["hackedContractsData1"])) {
    packedvalue = function_faa31184f0628af3(level.teamdata[teamname]["hackedContractsData1"]);
    player setclientomnvar("ui_br_hacked_phones_data1", packedvalue);
  }

  if(isDefined(level.teamdata[teamname]["hackedContractsData2"])) {
    packedvalue = function_faa31184f0628af3(level.teamdata[teamname]["hackedContractsData2"]);
    player setclientomnvar("ui_br_hacked_phones_data2", packedvalue);
  }
}

function function_98fd79adf815d470(teamname) {
  self.dlogdata = [];
  playersonteam = teams::getteamdata(teamname, "players");

  foreach(player in playersonteam) {
    if(isDefined(player)) {
      function_76c19f78121ebe32(player, 0, 0, 1);
      player.var_d8f8cc0486eccd5e = [];
      player.var_d8f8cc0486eccd5e["tabletIndex"] = self.tablet.index;
      player.var_d8f8cc0486eccd5e["totalPayout"] = 0;
      player.var_d8f8cc0486eccd5e["payoutValue"] = self.payoutvalue * 10;
      disconnect_event_aggregator::registerondisconnecteventcallback(&function_63262a672fe34388);
    }
  }

  thread function_39a68d840e283dd8(teamname);
}

function function_8e88cc2537a846d6(teamname, var_85f0bd4d991741a) {
  playersonteam = teams::getteamdata(teamname, "players");

  foreach(player in playersonteam) {
    function_76c19f78121ebe32(player, var_85f0bd4d991741a, 0, 0);
  }

  self notify(#"hash_bcf5c7a076264d1d");
}

function function_76c19f78121ebe32(player, var_85f0bd4d991741a, var_805b233fcebc3306, payoutextended) {
  if(isDefined(player) &isarray(player.var_d8f8cc0486eccd5e)) {
    player dlog_recordplayerevent("dlog_event_contract_hacker_phone_payment_phase_completion", ["tablet_index", player.var_d8f8cc0486eccd5e["tabletIndex"], "total_payout_value", player.var_d8f8cc0486eccd5e["totalPayout"], "cash_per_payout", player.var_d8f8cc0486eccd5e["payoutValue"], "stopped_by_match_end", var_85f0bd4d991741a, "stopped_by_disconnect", var_805b233fcebc3306, "payout_extended", payoutextended]);
    player.var_d8f8cc0486eccd5e = undefined;
  }
}

function function_63262a672fe34388(player) {
  function_76c19f78121ebe32(player, 0, 1, 0);
}

function function_39a68d840e283dd8(teamname) {
  self endon(#"hash_bcf5c7a076264d1d");
  level waittill(#"game_ended");
  function_8e88cc2537a846d6(teamname, 1);
}

function function_5a0cef6e706aa69e(teamname, var_4aa76ff09e8017ae, var_1a92d5b7f05df90d) {
  playersonteam = teams::getteamdata(teamname, "players");
  packedvalue = function_faa31184f0628af3(var_4aa76ff09e8017ae);

  foreach(player in playersonteam) {
    player setclientomnvar(var_1a92d5b7f05df90d, packedvalue);
  }
}

function function_faa31184f0628af3(var_4aa76ff09e8017ae) {
  packedvalue = 0;

  for(i = 0; i < var_4aa76ff09e8017ae.size; i++) {
    packedvalue += var_4aa76ff09e8017ae[i] << i * 16;
  }

  return packedvalue;
}

function function_fb301c73f666fe9c(closestphone, player) {
  if(function_bfdaee73858e4f26(closestphone, player.team)) {
    player setclientomnvar("ui_br_hacker_phone_state", 1);
    return;
  }

  if(player.canhackcontracts) {
    player setclientomnvar("ui_br_hacker_phone_state", 2);
    return;
  }

  player setclientomnvar("ui_br_hacker_phone_state", 0);

  if(closestphone.tablettype.ref == "hacker_phone") {
    player function_b5e27f778ef42e0e();
  }
}

function function_b5324ed349f5ea37() {
  level endon(#"game_ended");
  level waittill(#"prematch_fade_done");

  foreach(player in level.players) {
    if(isDefined(player)) {
      player function_b5e27f778ef42e0e();
    }
  }
}

function function_3696c4f50b8660c0() {
  level endon(#"game_ended");

  foreach(player in level.players) {
    if(isDefined(player)) {
      player function_b5e27f778ef42e0e();
    }
  }
}

function function_be017604e50ab2b6() {
  level endon(#"game_ended");
  level waittill(#"hash_b9088a339513058d");

  foreach(player in level.players) {
    if(isDefined(player)) {
      player function_b5e27f778ef42e0e();
    }
  }
}

function function_b5e27f778ef42e0e() {
  var_f4323195d896ce2e = function_d9f029bfd94e972a(self.team);
  var_a77d2a27deee2430 = var_f4323195d896ce2e * level.hackerphone.var_9a2f18f8d65edb93;

  if(br_publicevents::ispubliceventoftypeactive(%"contractor")) {
    var_a77d2a27deee2430 = var_f4323195d896ce2e * level.hackerphone.var_9a2f18f8d65edb93 * level.br_pe_data[%"contractor"].var_2371647dff4b6751;
  }

  self setclientomnvar("ui_br_hacker_phone_potential_cash_value", var_a77d2a27deee2430);
}

function function_371a1a7a67c55dc7(teamname) {
  if(level.teamdata[teamname]["hackerPhonePaymentCountActive"] > 1) {
    return "fly_pickup_cash_med_01";
  }

  return "fly_pickup_cash_01";
}

function function_f91cdac8bffddf2a(params) {
  if(self.var_d7c6c2a492dda544) {
    self.var_d7c6c2a492dda544 = undefined;
    thread function_6706b814727fa901(self);
  }
}

function function_6706b814727fa901(player) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  wait 1;
  br_contract_manager::displayplayersplash(player, "br_hacker_phone_quest_payment_expired");
}

function quest_onplayerteardown(player, oldteam, newteam) {
  player.canhackcontracts = undefined;
  player.var_d7c6c2a492dda544 = undefined;
  player setclientomnvar("ui_br_hacker_phone_state", 0);

  if(br_contract_manager::function_c0bc7ce931921c06(player)) {
    br_contract_manager::hidequestobjiconfromplayer(player);
  }

  player setclientomnvar("ui_br_hacked_phones_data1", 0);
  player setclientomnvar("ui_br_hacked_phones_data2", 0);
}

function quest_onplayerassimilated(player, oldteam, newteam) {
  if(br_contract_manager::function_c0bc7ce931921c06(player)) {
    player.canhackcontracts = 1;
    player br_contract_manager::uiobjectiveshow("hacker_phone");
    player setclientomnvar("ui_br_objective_countdown_timer", self.missiontime);
    player setclientomnvar("ui_br_hacker_phone_state", 2);
    player br_contract_manager::uiobjectivesetparameter(self.var_5fff89b8a8a5275c, function_74a499a320255c30());
    br_contract_manager::showquestobjicontoplayer(player);
    function_b1ff2c2ce1c9f270(player, player.team);
  }
}

function function_30e1c8272073cbc1() {
  contract = self;

  if(isDefined(contract.var_317cb22c817030c5)) {
    return contract.var_317cb22c817030c5.origin;
  }
}

function function_ea6b677a9aef07dd() {
  hackablecontracts = level.contractmanager.activetablets;

  if(hackablecontracts.size < self.var_c7c39713542d5360) {
    return false;
  }

  return true;
}