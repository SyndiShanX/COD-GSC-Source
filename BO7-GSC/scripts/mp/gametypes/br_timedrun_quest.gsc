/******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\br_timedrun_quest.gsc
******************************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\gametypes\br_armory_kiosk;
#using scripts\mp\gametypes\br_circle;
#using scripts\mp\gametypes\br_circle_util;
#using scripts\mp\gametypes\br_contract_manager;
#using scripts\mp\gametypes\br_public;
#using scripts\mp\gametypes\br_quest_util;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\teams;

#namespace br_timedrun_quest;

function getcontractdata(data) {
  if(getdvarint(@ "hash_7a52cad6e63f5a3a", 0)) {
    data.enabled = 0;
    return;
  }

  level.timedrun_quest = spawnStruct();
  var_47b2c991ea1286f0 = getdvarint(@ "hash_949aadc2a390119d", 0);
  level.timedrun_quest.questmaxtime = var_47b2c991ea1286f0 != 0 ? var_47b2c991ea1286f0 : br_contract_manager::function_4bc46e9c9bb0d265("timedrun");
  function_d4705e17aa0f7845(data);
  assert(isDefined(game["<dev string:x24>"]));
  game["dialog"]["mission_timedrun_accept"] = "trst_wzan_trsf";
  game["dialog"]["mission_timedrun_accept_plunder"] = "trst_wzan_trsf";
  game["dialog"]["mission_timedrun_success"] = "trsc_wzan_trfs";
  game["dialog"]["mission_timedrun_success_plunder"] = "trsc_wzan_trfs";
  game["dialog"]["mission_timedrun_fail_time"] = "trfl_wzan_trfl";
  game["dialog"]["mission_timedrun_fail_circle"] = "gnrc_wzan_msfr";
  callback::add("area_swap_begin", &function_c1da596d8ee1a90a);
  data.funcs["onInit"] = &quest_oninit;
  data.funcs["onTeamAssigned"] = &quest_onteamassigned;
  data.funcs["onShowAgain"] = &quest_onshowagain;
  data.funcs["onEnterGulag"] = &quest_onentergulag;
  data.funcs["onPlayerRespawn"] = &quest_onrespawn;
  data.funcs["onPlayerKilled"] = &quest_onplayerkilled;
  data.funcs["onMarkPlayerAsEliminated"] = &function_22116566150b5d1;
  data.funcs["onPlayerDisconnect"] = &quest_onplayerdisconnect;
  data.funcs["onCancel"] = &quest_oncancel;
  data.funcs["onPlayerTearDown"] = &quest_onplayerteardown;
  data.funcs["onPlayerAssimilated"] = &quest_onplayerassimilated;
  data.funcs["circleTick"] = &function_70034271e970d006;
  data.funcs["onTimerExpired"] = &function_88679453542a90b3;
  data.funcs["onFinishContract"] = &function_1be7c59a593161bc;
  data.funcs["onCircleRelocation"] = &function_67b529e129462fe2;
  data.funcs["onBuyStationUsed"] = &function_22da77ca8dba4295;
}

function private function_d4705e17aa0f7845(data) {
  if(data.var_3e66e51a241b9989.variant_object.contracttype == "TimedRun") {
    level.timedrun_quest.maxrange = getdvarint(@ "hash_56a99a32b25f8ce", data.var_3e66e51a241b9989.variant_object.maxrange);
    level.timedrun_quest.minrange = getdvarint(@ "hash_53cb3461b32ed5e0", data.var_3e66e51a241b9989.variant_object.minrange);
    level.timedrun_quest.var_a78f4e37e17d8c6 = getdvarint(@ "hash_689311200a48b848", data.var_3e66e51a241b9989.variant_object.var_a78f4e37e17d8c6);
    level.timedrun_quest.var_4ef5391b265b27ac = getdvarint(@ "hash_a5b9d86496ac1416", data.var_3e66e51a241b9989.variant_object.var_4ef5391b265b27ac);
    level.timedrun_quest.var_5503ee709e8dec0c = getdvarint(@ "hash_bd680de9d809dccc", data.var_3e66e51a241b9989.variant_object.var_5503ee709e8dec0c);
    level.timedrun_quest.radius = getdvarint(@ "hash_733107805f862090", data.var_3e66e51a241b9989.variant_object.captureradius);
    level.timedrun_quest.var_880bf5ccc1b62680 = getdvarfloat(@ "hash_96cfb36df1b94505", data.var_3e66e51a241b9989.variant_object.var_880bf5ccc1b62680);
    level.timedrun_quest.timedrun_gesture = data.var_3e66e51a241b9989.variant_object.timedrun_gesture;
    level.timedrun_quest.var_eeccb0f33daf68f2 = getdvarfloat(@ "hash_8e795ac4a4f7c647", data.var_3e66e51a241b9989.variant_object.var_eeccb0f33daf68f2);
    level.timedrun_quest.var_5b92e8936f0baf0 = utility::function_d2db822aceef856a(data.var_3e66e51a241b9989.variant_object.var_5b92e8936f0baf0, ",") ?? utility::function_d2db822aceef856a(getDvar(@ "hash_ba11fec64bec66d6", "1.0,0.9,0.8,0.7,0.6,0.5,0.5,0.5,0.5,0.5"), ",");
    return;
  }

  level.timedrun_quest.maxrange = getdvarint(@ "hash_56a99a32b25f8ce", 23000);
  level.timedrun_quest.minrange = getdvarint(@ "hash_53cb3461b32ed5e0", 5000);
  level.timedrun_quest.var_a78f4e37e17d8c6 = getdvarint(@ "hash_689311200a48b848", 20000);
  level.timedrun_quest.var_4ef5391b265b27ac = getdvarint(@ "hash_a5b9d86496ac1416", 17000);
  level.timedrun_quest.var_5503ee709e8dec0c = getdvarint(@ "hash_fe25cf3411b667fc", 1);
  level.timedrun_quest.radius = getdvarint(@ "hash_733107805f862090", 150);
  level.timedrun_quest.var_880bf5ccc1b62680 = getdvarfloat(@ "hash_96cfb36df1b94505", 5);
  level.timedrun_quest.timedrun_gesture = getDvar(@ "hash_81134234f04af164", "ks_gesture_walkie_wz");
  level.timedrun_quest.var_eeccb0f33daf68f2 = getdvarfloat(@ "hash_8e795ac4a4f7c647", 0.45);
  level.timedrun_quest.var_5b92e8936f0baf0 = utility::function_d2db822aceef856a(getDvar(@ "hash_ba11fec64bec66d6", "1.0,0.9,0.8,0.7,0.6,0.5,0.5,0.5,0.5,0.5"), ",");
}

function function_774cc94bbee4831d(paramstruct) {
  allkiosks = br_armory_kiosk::function_32f6c6fe707be28f();
  activekiosks = [];

  foreach(kiosk in allkiosks) {
    if(!kiosk.disabled && !isDefined(kiosk.traincar) && !kiosk.var_79d57f30d776cf31) {
      activekiosks[activekiosks.size] = kiosk;
    }
  }

  locations = utility::array_randomize(activekiosks);
  var_b5eefdf655fda772 = br_circle::getmintimetillpointindangercircle(self.origin);
  var_5b92e8936f0baf0 = utility::function_d2db822aceef856a(paramstruct.var_5b92e8936f0baf0, ",");
  var_4ef5391b265b27ac = function_36f418a8c3f17fed(paramstruct.var_4ef5391b265b27ac, var_5b92e8936f0baf0);
  var_a78f4e37e17d8c6 = function_36f418a8c3f17fed(paramstruct.var_a78f4e37e17d8c6, var_5b92e8936f0baf0);
  kiosk = undefined;
  var_49bdf85b1540dcb2 = paramstruct.maxrange;

  foreach(node in locations) {
    dist = distance2d(node.origin, self.origin);

    if(dist > paramstruct.maxrange || dist < paramstruct.minrange) {
      continue;
    }

    if(!level.br_circle_disabled) {
      var_4d410ddbe3d207be = br_circle::getmintimetillpointindangercircle(node.origin);

      if(var_4d410ddbe3d207be < var_b5eefdf655fda772) {
        continue;
      }

      traveltime = dist / 190;
      var_4d410ddbe3d207be -= traveltime;

      if(var_4d410ddbe3d207be < 45) {
        continue;
      }
    }

    var_ac99ac222f6bbc72 = 0;

    if(dist < paramstruct.var_a78f4e37e17d8c6) {
      if(dist < paramstruct.var_4ef5391b265b27ac) {
        var_ac99ac222f6bbc72 = paramstruct.var_4ef5391b265b27ac - dist;
      }
    } else {
      var_ac99ac222f6bbc72 = dist - paramstruct.var_a78f4e37e17d8c6;
    }

    if(var_ac99ac222f6bbc72 < var_49bdf85b1540dcb2) {
      var_49bdf85b1540dcb2 = var_ac99ac222f6bbc72;
      kiosk = node;

      if(var_ac99ac222f6bbc72 <= 0) {
        break;
      }
    }
  }

  if(issubstr(level.mapname, "<dev string:x2b>") || issubstr(level.mapname, "<dev string:x3c>") || issubstr(level.mapname, "<dev string:x4f>")) {
    return locations[0];
  }

  return kiosk;
}

function function_36f418a8c3f17fed(range, var_5b92e8936f0baf0) {
  if(level.br_circle_disabled) {
    return range;
  }

  circleindex = level.br_circle.circleindex;

  if(!isDefined(var_5b92e8936f0baf0)) {
    var_5b92e8936f0baf0 = level.timedrun_quest.var_5b92e8936f0baf0;
  }

  if(!isDefined(circleindex) || circleindex < 1 || !isDefined(var_5b92e8936f0baf0)) {
    return range;
  }

  var_6b9285ddc4eedecb = var_5b92e8936f0baf0[circleindex] ?? 1;
  var_37ab82540e7d3c15 = range * var_6b9285ddc4eedecb;
  return var_37ab82540e7d3c15;
}

function function_d0e544e5c9698c43() {
  self endon(#"hash_b34b1493e2094a8f");
  level endon(#"game_ended");

  while(true) {
    foreach(player in teams::getteamdata(self.team, "players")) {
      if(distance(player.origin, self.kiosk.origin) < level.timedrun_quest.radius) {
        rewards = br_contract_manager::function_7d7e225a8f9c9222("timedrun", self.kiosk, self.team, self);

        if(self.kiosk.var_79d57f30d776cf31) {
          self.kiosk.var_79d57f30d776cf31 = 0;
        }

        if(isDefined(rewards) && isDefined(rewards["plunder"])) {
          br_contract_manager::function_1f816e3c3465df7e("br_timedrun_quest_complete", br_contract_manager::function_e01c7810f3c75f0b("timedrun"), rewards["plunder"]);
        }

        if(game_utility::getgametype() == "plunder") {
          level thread br_public::brleaderdialogteam("mission_timedrun_success_plunder", self.team, 1, 1, undefined, "dx_br_spct_");
        } else {
          level thread br_public::brleaderdialogteam("mission_timedrun_success", self.team, 1, 1, undefined, "dx_br_spct_");
        }

        self.rewardmodifier = undefined;
        self.result = "success";
        thread function_e96fe92688289116(1, rewards, "Win");
        return;
      }
    }

    waitframe();
  }
}

function function_71340eb2802f12d7() {
  self endon(#"hash_b34b1493e2094a8f");
  level endon(#"game_ended");
  self waittill(#"hash_9995336dbd416813");
  rewards = br_contract_manager::function_7d7e225a8f9c9222("timedrun", self.kiosk, self.team, self);

  if(isDefined(rewards["plunder"])) {
    br_contract_manager::function_1f816e3c3465df7e("br_timedrun_quest_complete", br_contract_manager::function_e01c7810f3c75f0b("timedrun"), rewards["plunder"]);
  }

  if(game_utility::getgametype() == "plunder") {
    level thread br_public::brleaderdialogteam("mission_timedrun_success_plunder", self.team, 1, 1, undefined, "dx_br_spct_");
  } else {
    level thread br_public::brleaderdialogteam("mission_timedrun_success", self.team, 1, 1, undefined, "dx_br_spct_");
  }

  self.rewardmodifier = undefined;
  self.result = "success";
  thread function_e96fe92688289116(1, rewards, "Win");
}

function quest_oninit() {
  kiosk = self.tablet function_774cc94bbee4831d(level.timedrun_quest);

  if(!isDefined(kiosk)) {
    return false;
  }

  if(!isDefined(kiosk.var_9905e8d0dc938d9b)) {
    kiosk.var_9905e8d0dc938d9b = [];
  }

  kiosk.var_9905e8d0dc938d9b[kiosk.var_9905e8d0dc938d9b.size] = self.tablet;
  self.kiosk = kiosk;
  return true;
}

function quest_onshowagain() {
  return false;
}

function quest_onteamassigned() {
  if(!self.kiosk || self.kiosk.var_79d57f30d776cf31 || self.kiosk.disabled) {
    self.kiosk = self.tablet function_774cc94bbee4831d(level.timedrun_quest);
  }

  if(isDefined(self.kiosk.var_9905e8d0dc938d9b)) {
    self.kiosk.var_9905e8d0dc938d9b = arrayremove(self.kiosk.var_9905e8d0dc938d9b, self.tablet);
  } else {
    assertmsg("<dev string:x60>");
    logstring("<dev string:x89>");

    br_contract_manager::endcontract(undefined, undefined, undefined, undefined, "NoTargetError");
    return;
  }

  if(!isDefined(self.kiosk.var_5f1b9e1cf721519e)) {
    self.kiosk.var_5f1b9e1cf721519e = [];
  }

  self.kiosk.var_5f1b9e1cf721519e[self.kiosk.var_5f1b9e1cf721519e.size] = self;
  self.category = "timedrun";
  br_contract_manager::function_87e10a6e85d45d58("timedrun");
  time = level.timedrun_quest.questmaxtime;
  time = br_contract_manager::function_2f14979bf83bc3db(time);
  br_contract_manager::function_3fbbc67df36be7bb(time);
  br_contract_manager::function_5c7e547ccc13711b("br_timedrun_quest_start_team_notify");

  if(game_utility::getgametype() == "plunder") {
    level thread br_public::brleaderdialogteam("mission_timedrun_accept_plunder", self.team, 1, 1, undefined, "dx_br_spct_");
  } else {
    level thread br_public::brleaderdialogteam("mission_timedrun_accept", self.team, 1, 1, undefined, "dx_br_spct_");
  }

  forwardvector = anglesToForward(self.kiosk.angles);
  self.curorigin = self.kiosk.origin + forwardvector * 12;
  br_contract_manager::createquestobjicon("ui_map_icon_obj_supplyrun", "current", self.curorigin + (0, 0, 65));
  thread timedrun_finishlinevfx(self.curorigin, self.team);
  objectiveid = self.objectiveiconid;
  objective_removeallfrommask(objectiveid);
  br_contract_manager::function_b6def068f44f04c9(objectiveid, self.team);

  if(level.timedrun_quest.var_5503ee709e8dec0c) {
    thread function_d0e544e5c9698c43();
    return;
  }

  thread function_71340eb2802f12d7();
}

function quest_onentergulag(player) {
  if(br_contract_manager::function_c0bc7ce931921c06(player)) {
    if(isDefined(self.objectiveiconid) && self.objectiveiconid != -1) {
      objidpoolmanager::objective_playermask_hidefrom(self.objectiveiconid, player);
    }
  }
}

function quest_onrespawn(player) {
  if(br_contract_manager::function_c0bc7ce931921c06(player)) {
    if(isDefined(self.objectiveiconid) && self.objectiveiconid != -1) {
      objidpoolmanager::objective_playermask_addshowplayer(self.objectiveiconid, player);
    }
  }
}

function quest_onplayerkilled(attacker, victim) {
  function_35d3123d5d876d3e(victim);
}

function function_22116566150b5d1(victim) {
  function_35d3123d5d876d3e(victim);
}

function quest_onplayerdisconnect(player) {
  function_35d3123d5d876d3e(player);
}

function function_35d3123d5d876d3e(player) {
  if(player.team == self.team) {
    filter = br_contract_manager::function_42827c79f1968770(player, level.contractmanager.defaultfilter);

    if(!br_quest_util::isteamvalid(self.team, filter)) {
      function_e96fe92688289116(0, undefined, "Killed");
    }
  }
}

function function_c1da596d8ee1a90a(var_b7aa92c3b872e5e0) {
  allkiosks = br_armory_kiosk::function_32f6c6fe707be28f();

  foreach(kiosk in allkiosks) {
    if(utility::is_origin_in_area_swap(kiosk.origin, var_b7aa92c3b872e5e0.swapname, var_b7aa92c3b872e5e0.swapstate)) {
      kiosk.var_9905e8d0dc938d9b = function_5713d46873b29625(kiosk.var_9905e8d0dc938d9b);

      foreach(tablet in kiosk.var_9905e8d0dc938d9b) {
        tablet thread br_contract_manager::tablethide(1);
      }
    }
  }
}

function function_67b529e129462fe2() {
  if(isDefined(self.kiosk) && isDefined(self.tablet)) {
    self.kiosk.var_9905e8d0dc938d9b = arrayremove(self.kiosk.var_9905e8d0dc938d9b, self.tablet);
  }

  self.kiosk = undefined;
  return quest_oninit();
}

function quest_oncancel(team) {
  if(self.team == team) {
    function_e96fe92688289116(0, undefined, "Cancel");
  }
}

function quest_onplayerteardown(player, oldteam, newteam) {
  if(oldteam == self.team) {
    if(isDefined(self.objectiveiconid) && self.objectiveiconid != -1) {
      objective_removeclientfrommask(self.objectiveiconid, player);
    }

    player br_contract_manager::uiobjectivehide();

    if(!br_quest_util::isteamvalid(self.team, level.contractmanager.defaultfilter)) {
      playersonteam = teams::getteamdata(self.team, "players");
      thread function_e96fe92688289116(0, undefined, "Assimilation");
    }
  }
}

function quest_onplayerassimilated(player, oldteam, newteam) {
  if(newteam == self.team) {
    player br_contract_manager::uiobjectiveshow("timedrun");
    player setclientomnvar("ui_br_objective_countdown_timer", self.missiontime);

    if(isDefined(self.objectiveiconid) && self.objectiveiconid != -1) {
      objective_addclienttomask(self.objectiveiconid, player);
    }
  }
}

function function_70034271e970d006(dangercircleorigin, var_1bdc861911b3625e) {
  if(self.var_b6c5eeeebd9383f5) {
    return;
  }

  if(isDefined(self.kiosk)) {
    if(!br_circle_util::ispointindangercircle(self.kiosk.origin)) {
      self.var_b6c5eeeebd9383f5 = 1;
      params = spawnStruct();
      params.intvar = 0;
      br_contract_manager::function_5c7e547ccc13711b("br_timedrun_quest_circle_failure", params);
      level thread br_public::brleaderdialogteam("mission_timedrun_fail_circle", self.team, 1, 2);
      function_e96fe92688289116(0, undefined, "Circle");
    }
  }
}

function function_1be7c59a593161bc(contract, instance, team) {
  playersonteam = teams::getteamdata(team, "players");
  rewards = contract br_contract_manager::function_7d7e225a8f9c9222("timedrun", self.kiosk, team, contract, contract.capturingplayer.sessionsquadid);

  if(isDefined(rewards["plunder"])) {
    splashref = br_contract_manager::function_7c9586992cf68ed1("br_timedrun_quest_complete");
    contract br_contract_manager::function_1f816e3c3465df7e(splashref, br_contract_manager::function_e01c7810f3c75f0b("timedrun"), rewards["plunder"]);
  }

  contract thread function_e96fe92688289116(1, rewards, "Win");
}

function function_88679453542a90b3() {
  params = spawnStruct();
  params.intvar = 0;
  br_contract_manager::function_5c7e547ccc13711b("br_timedrun_quest_timer_expired", params);
  level thread br_public::brleaderdialogteam("mission_timedrun_fail_time", self.team, 1, 1, undefined, "dx_br_spct_");
  thread function_e96fe92688289116(0, undefined, "Time");
}

function function_22da77ca8dba4295(instance, part, state, player, bautouse, usestring) {
  instance endon(#"death");

  if(self.team == player.team) {
    if(!isDefined(instance.hacking)) {
      instance.hacking = 1;
    } else {
      return 1;
    }

    if(isstring(level.timedrun_quest.timedrun_gesture)) {
      deployresult = player br_contract_manager::function_14a772eecc5cf7d1(makeweapon(level.timedrun_quest.timedrun_gesture), undefined, level.timedrun_quest.var_eeccb0f33daf68f2);
      instance.hacking = undefined;
    } else {
      deployresult = player br_contract_manager::function_14a772eecc5cf7d1(level.timedrun_quest.timedrun_gesture, undefined, level.timedrun_quest.var_eeccb0f33daf68f2);
      instance.hacking = undefined;
    }

    if(deployresult) {
      self notify(#"hash_9995336dbd416813");
      return 1;
    } else {
      return 0;
    }

    return;
  }

  return 0;
}

function function_e96fe92688289116(success, rewards, endstate) {
  if(self.ended) {
    return;
  }

  self.ended = 1;
  self notify(#"hash_b34b1493e2094a8f");
  self.kiosk.var_5f1b9e1cf721519e = arrayremove(self.kiosk.var_5f1b9e1cf721519e, self);
  br_contract_manager::deletequestobjicon();

  if(isDefined(self.finishlinevfx)) {
    thread function_72fefa9e7d41c11f(level.timedrun_quest.var_880bf5ccc1b62680, self.finishlinevfx);
  }

  wait level.contractmanager.var_dc52ccd301b92f4f ?? 0.3;
  br_contract_manager::endcontract(success, rewards, undefined, undefined, endstate);
}

function timedrun_finishlinevfx(spawn_origin, team) {
  finishlinevfx = spawnfx(level._effect["vfx_marker_base_orange_pulse"], spawn_origin + (0, 0, 10));
  finishlinevfx.angles = vectortoangles((0, 0, 1));
  finishlinevfx hide();
  wait 0.5;
  triggerfx(finishlinevfx);

  foreach(player in teams::getteamdata(team, "players")) {
    finishlinevfx showtoplayer(player);
  }

  self.finishlinevfx = finishlinevfx;
}

function function_72fefa9e7d41c11f(delay, vfx) {
  wait delay;

  if(isDefined(vfx)) {
    vfx delete();
  }
}