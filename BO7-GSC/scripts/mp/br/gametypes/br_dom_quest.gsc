/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_dom_quest.gsc
****************************************************/

#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using script_7b1e082b2533e255;
#using scripts\common\utility;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\obj_dom;
#using scripts\mp\hud_message;
#using scripts\mp\objidpoolmanager;

#namespace br_dom_quest;

function getcontractdata(data) {
  level.domprops = spawnStruct();
  level.domprops.capturetime = getdvarint(@ "hash_d1ba52fb82cf7653", 30);
  level.domprops.time = getdvarint(@ "hash_be42880c860992ec", 240);
  level.domprops.captureradius = getdvarint(@ "hash_51711b96c9b3eec0", 128);
  assert(isDefined(game["<dev string:x24>"]));
  game["dialog"]["mission_dom_accept"] = "mission_mission_dom_accept_secure";
  game["dialog"]["mission_dom_success"] = "mission_mission_dom_success";
  data.funcs["onInit"] = &dom_oninit;
  data.funcs["onTeamAssigned"] = &dom_onteamassigned;
  data.funcs["bestRespawnMissionOrigin"] = &function_30e1c8272073cbc1;
  setupdom();
}

function dom_oninit() {
  placement = self.tablet function_18d37e50e55021b0();

  if(!isDefined(placement)) {
    return false;
  }

  self.reservedplacement = placement;
  return true;
}

function dom_onteamassigned() {
  br_contract_manager::function_87e10a6e85d45d58("domination");
  time = level.domprops.time;
  time = br_contract_manager::function_2f14979bf83bc3db(time);
  br_contract_manager::function_3fbbc67df36be7bb(time);
  thread function_2a8b03d376742257(time);

  if(!isDefined(self.reservedplacement)) {
    placement = self.tablet function_18d37e50e55021b0();

    if(!isDefined(placement)) {
      return;
    }

    self.reservedplacement = placement;
  }

  function_e7470c761c3bf1af(self.reservedplacement);
  domflagupdateicons();
  br_contract_manager::function_87e10a6e85d45d58("domination");

  foreach(player in teams::getteamdata(self.team, "players")) {
    player thread hud_message::showsplash("br_domination_quest_start_team");
  }

  level thread br_public::brleaderdialogteam("mission_dom_accept", self.team, 1);
  print("<dev string:x2b>");
}

function function_7ed7f879861c5657(success) {
  if(self.ended) {
    return;
  }

  self.ended = 1;
  self notify(#"hash_b34b1493e2094a8f");
  self.domflag gameobjects::releaseid();
  wait level.contractmanager.var_dc52ccd301b92f4f ?? 0.3;
  br_contract_manager::endcontract(success);
}

function function_2a8b03d376742257(time) {
  self endon(#"hash_b34b1493e2094a8f");
  level endon(#"game_ended");
  wait time;
  params = spawnStruct();
  params.intvar = 0;
  br_contract_manager::function_5c7e547ccc13711b("br_domination_quest_timer_expired", params);
  level thread br_public::brleaderdialogteam("mission_gen_fail", self.team, 1);
  thread function_7ed7f879861c5657(0);
}

function function_18d37e50e55021b0() {
  locations = arrayrandomize(utility::getStructArray("dmz_dom_tower", "script_noteworthy"));
  var_b5eefdf655fda772 = br_circle::getmintimetillpointindangercircle(self.origin);
  placement = undefined;
  bestlocindex = undefined;
  var_49bdf85b1540dcb2 = 12000;

  foreach(i, node in locations) {
    dist = distance2d(node.origin, self.origin);

    if(dist > var_49bdf85b1540dcb2) {
      continue;
    }

    if(!level.br_circle_disabled) {
      var_4d410ddbe3d207be = br_circle::getmintimetillpointindangercircle(node.origin);

      if(var_4d410ddbe3d207be < var_b5eefdf655fda772) {
        continue;
      }

      traveltime = dist / 190;
      var_4d410ddbe3d207be -= traveltime;

      if(var_4d410ddbe3d207be < 30) {
        continue;
      }

      var_ac99ac222f6bbc72 = 0;

      if(dist < 8000) {
        if(dist < 6000) {
          var_ac99ac222f6bbc72 = 6000 - dist;
        }
      } else {
        var_ac99ac222f6bbc72 = dist - 8000;
      }

      if(var_ac99ac222f6bbc72 < var_49bdf85b1540dcb2) {
        var_49bdf85b1540dcb2 = var_ac99ac222f6bbc72;
        bestlocindex = i;
        placement = node;

        if(var_ac99ac222f6bbc72 <= 0) {
          break;
        }
      }
    }
  }

  return placement;
}

function function_e7470c761c3bf1af(placement) {
  domflagorigin = placement.origin;
  radius = level.domprops.captureradius;
  trigger = spawn("trigger_radius", domflagorigin, 0, int(radius), int(level.br_domheight));
  trigger.angles = placement.angles;
  trigger.script_label = "_a";
  level.setdomscriptablepartstatefunc = &domflag_setdomscriptablepartstate;
  domflag = obj_dom::setupobjective(trigger);
  domflag.flagmodel setModel("lm_domination_point_01");

  domflag.debugtype = "<dev string:x40>";

  domflag.onuse = &domflag_onuse;
  domflag.onbeginuse = &domflag_onbeginuse;
  domflag.onuseupdate = &domflag_onuseupdate;
  domflag.onenduse = &domflag_onenduse;
  domflag.usecondition = &domflag_usecondition;
  domflag.lockupdatingicons = 1;
  domflag.checkuseconditioninthink = 1;
  objidpoolmanager::update_objective_position(domflag.objidnum, domflag.curorigin + (0, 0, 60));
  level.flagcapturetime = level.domprops.capturetime;
  domflag gameobjects::setusetime(level.flagcapturetime);
  self.lastcircletick = -1;
  self.domflag = domflag;
  self.curorigin = domflag.curorigin;
  domflag.task = self;
  self.radius = radius;
}

function domflagupdateicons() {
  objective_showtoplayersinmask(self.domflag.objidnum);
  objective_removeallfrommask(self.domflag.objidnum);

  foreach(player in teams::getteamdata(self.team, "players")) {
    if(!player br_public::isplayeringulag()) {
      objective_addclienttomask(self.domflag.objidnum, player);
    }
  }
}

function domflag_hideiconfromplayer(player) {
  objective_removeclientfrommask(self.domflag.objidnum, player);
}

function domflag_showicontoplayer(player) {
  objective_addclienttomask(self.domflag.objidnum, player);
}

function domflagupdateiconsframeend() {
  self endon(#"removed");
  waittillframeend();
  domflagupdateicons();
}

function deletedomflaggameobject() {
  foreach(vis in self.domflag.visuals) {
    vis delete();
  }

  if(isDefined(self.domflag.flagmodel)) {
    self.domflag.flagmodel delete();
  }

  if(isDefined(self.domflag.scriptable)) {
    self.domflag.scriptable delete();
  }

  if(isDefined(self.domflag.trigger)) {
    self.domflag.trigger delete();
    self.domflag.trigger = undefined;
  }

  self.domflag thread gameobjectreleaseid_delayed();
  self.domflag notify(#"deleted");
}

function gameobjectreleaseid_delayed() {
  wait 0.1;
  gameobjects::releaseid();
}

function setupdom() {
  if(isDefined(level.br_domheight)) {
    return;
  }

  level.disableinitplayergameobjects = 0;
  level.br_domheight = 120;
  level.iconneutral = "waypoint_captureneutral_br";
  level.iconcapture = "waypoint_capture_br";
  level.icondefend = "waypoint_defend_br";
  level.icondefending = "waypoint_defending_br";
  level.iconcontested = "waypoint_contested_br";
  level.icontaking = "waypoint_taking_br";
  level.iconlosing = "waypoint_losing_br";
  level.iconovertime = "icon_waypoint_ot";
  _setdomflagiconinfo("icon_waypoint_dom_br", "neutral", "MP_BR_INGAME/DOM_CAPTURE", 0);
  _setdomflagiconinfo("waypoint_taking_br", "friendly", "MP_INGAME_ONLY/OBJ_TAKING_CAPS", 1);
  _setdomflagiconinfo("waypoint_capture_br", "enemy", "MP_BR_INGAME/DOM_CAPTURE", 0);
  _setdomflagiconinfo("waypoint_defend_br", "friendly", "MP_INGAME_ONLY/OBJ_DEFEND_CAPS", 0);
  _setdomflagiconinfo("waypoint_defending_br", "friendly", "MP_INGAME_ONLY/OBJ_DEFENDING_CAPS", 0);
  _setdomflagiconinfo("waypoint_blocking_br", "friendly", "MP_INGAME_ONLY/OBJ_BLOCKING_CAPS", 0);
  _setdomflagiconinfo("waypoint_blocked_br", "friendly", "MP_INGAME_ONLY/OBJ_BLOCKED_CAPS", 0);
  _setdomflagiconinfo("waypoint_losing_br", "enemy", "MP_INGAME_ONLY/OBJ_LOSING_CAPS", 1);
  _setdomflagiconinfo("waypoint_captureneutral_br", "neutral", "MP_BR_INGAME/DOM_CAPTURE", 0);
  _setdomflagiconinfo("waypoint_contested_br", "contest", "MP_INGAME_ONLY/OBJ_CONTESTED_CAPS", 1);
  _setdomflagiconinfo("waypoint_dom_target_br", "neutral", "MP_INGAME_ONLY/OBJ_TARGET_CAPS", 0);
  _setdomflagiconinfo("icon_waypoint_target_br", "neutral", "MP_INGAME_ONLY/OBJ_TARGET_CAPS", 0);
  _setdomflagiconinfo("icon_waypoint_ot", "neutral", "MP_INGAME_ONLY/OBJ_OTFLAGLOC_CAPS", 0);
}

function _setdomflagiconinfo(name, colors, string, pulses) {
  level.waypointcolors[name] = colors;
  level.waypointbgtype[name] = 1;
  level.waypointstring[name] = string;
  level.waypointshader[name] = "ui_mp_br_mapmenu_icon_dom_objective";
  level.waypointpulses[name] = pulses;
}

function domflag_onuseupdate(team, progress, change, capplayer) {
  if(progress < 1 && !level.gameended) {
    play_spotrep_capture_sfx(progress, team);
  }

  if(progress > 0.05 && change && !self.didstatusnotify) {
    self.didstatusnotify = 1;
  }
}

function domflag_onbeginuse(credit_player) {
  if(!self.obj_icon_revealed) {
    self.obj_icon_revealed = 1;
    level thread br_contract_manager::utilflare_shootflare(self.curorigin, "dom");
    playerteam = player::getteamarray(credit_player.team);
    playersinrange = player_utility::script_getplayersinradius(self.curorigin, 7800, undefined, playerteam);

    foreach(player in playersinrange) {
      if(isalive(player)) {
        player thread hud_message::showsplash("br_domination_quest_alert");
      }
    }

    playersquad = teams::getfriendlyplayers(credit_player.team, 0);

    foreach(teammate in playersquad) {
      teammate notify(#"hash_fe8368d98cacf961");
    }
  }
}

function domflag_onuse(credit_player) {
  if(self.task.team == credit_player.team) {
    missionid = br_contract_manager::getquestindex("domination");
    br_contract_manager::questrewardcirclepeek(self.task.team);
    rewards = self.task br_contract_manager::function_7d7e225a8f9c9222("dom");

    if(rewards && rewards[0]) {
      self.task br_contract_manager::function_1f816e3c3465df7e("br_domination_quest_complete", br_contract_manager::function_e01c7810f3c75f0b("dom"), rewards[0]);
    }

    self.task br_contract_manager::function_ba80ad6a1d946b85(8, missionid, credit_player);
    level thread br_public::brleaderdialogteam("mission_dom_success", self.task.team, 1, 1);
    self.task.rewardorigin = self.flagmodel.origin;
    self.task.rewardangles = self.flagmodel.angles;
    self.task.result = "success";
    self.task thread function_7ed7f879861c5657(1);
    return;
  }

  self.task br_contract_manager::function_5c7e547ccc13711b("br_domination_quest_failure");
  level thread br_public::brleaderdialogteam("mission_gen_fail", self.task.team, 1);
  self.task.result = "fail";
}

function domflag_onenduse(team, player, success) {
  obj_dom::dompoint_onuseend(team, player, success);
}

function play_spotrep_capture_sfx(progress, team) {
  if(!isDefined(self.lastsfxplayedtime)) {
    self.lastsfxplayedtime = gettime();
  }

  if(self.lastsfxplayedtime + 995 < gettime()) {
    self.lastsfxplayedtime = gettime();
    var_8eb35fb703d61a67 = "";
    progress = int(floor(progress * 10));
    var_8eb35fb703d61a67 = "uin_cer_cappoint_tick_0" + progress;
    self.visuals[0] playsoundtoteam(var_8eb35fb703d61a67, team);
  }
}

function domflag_setdomscriptablepartstate(part, state, statemod) {
  switch (state) {
    case #"hash_1c39674e5b0de0f3":
    case #"hash_3699ac6c262c25ea":
    case #"hash_86bf1a776a7c4cbe":
      return 0;
    default:
      state = "using";

      if(isDefined(statemod)) {
        state += statemod;
      }

      self.scriptable setscriptablepartstate(part, state);

      if(part == "pulse") {
        self.scriptable setscriptablepartstate("flag", state);
      }

      return 1;
  }
}

function domflag_usecondition(player) {
  return self.task.team == player.team && !self.task.ended;
}

function function_30e1c8272073cbc1() {
  var_7237854e3be197ca = self.domflag.curorigin;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }
}