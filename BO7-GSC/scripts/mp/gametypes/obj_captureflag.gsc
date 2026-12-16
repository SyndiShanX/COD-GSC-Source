/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\obj_captureflag.gsc
****************************************************/

#using script_194f8050b4a6d3a1;
#using script_26f5997b01261edd;
#using script_3c8ea7f78632414c;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_596b87215f1ff115;
#using script_5ad24b30e5045cbe;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\common;
#using scripts\mp\gametypes\wm;
#using scripts\mp\gametypes\wm_objectives;
#using scripts\mp\gametypes\wm_ui;
#using scripts\mp\gametypes\wm_utility;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\weapons;

#namespace obj_captureflag;

function updategametypedvars() {
  level.winrule = dvars::dvarintvalue("winRule", 0, 0, 1);
  level.showenemycarrier = dvars::dvarintvalue("showEnemyCarrier", 1, 0, 6);
  level.idleresettime = dvars::dvarfloatvalue("idleResetTime", 30, 0, 60);
  level.capturecondition = dvars::dvarintvalue("captureCondition", 0, 0, 1);
  level.pickuptime = dvars::dvarfloatvalue("pickupTime", 0.5, 0, 10);
  level.returntime = dvars::dvarfloatvalue("returnTime", 0.5, -1, 25);
  level.carryzonespeedscale = dvars::dvarfloatvalue("carryZoneSpeedScale", 0.6, 0, 1);
  level.flagswitchtp = dvars::dvarintvalue("flagSwitchTP", 0, 0, 1);
  level.requiredflag = dvars::dvarintvalue("requiredFlag", 1, 1, 10);
  level.enableflagcheckpoint = dvars::dvarintvalue("enableFlagCheckPoint", 0, 0, 1);
}

function function_a646823403efa442(flagpoints) {
  if(flagpoints.size == 0) {
    assertmsg("<dev string:x24>");
    return;
  }

  captureflags = [];

  foreach(flagpoint in flagpoints) {
    captureflags[captureflags.size] = createteamflag(flagpoint);
  }

  return captureflags;
}

function function_2c5532fdbfaf542e() {
  foreach(captureflag in level.zone.captureflags) {
    captureflag gameobjects::allowcarry("none");
    captureflag gameobjects::setvisibleteam("none");
  }
}

function function_c4c6124c369e4564() {
  foreach(captureflag in level.zone.captureflags) {
    objective_state(captureflag.objidnum, "current");
    captureflag gameobjects::allowcarry("enemy");
    captureflag gameobjects::setvisibleteam("any");
    wm_objectives::function_c8300b794535b6fa(captureflag.objectivekey);
  }
}

function createteamflag(flagpoint) {
  if(isDefined(flagpoint)) {
    if(isDefined(flagpoint.target)) {
      ent = utility::getStruct(flagpoint.target, "targetname");
      flagorigin = ent.origin;
      flagangles = ent.angles;
    } else {
      flagorigin = flagpoint.origin;
    }
  } else {
    assertmsg("<dev string:x3f>");
  }

  trigger = flagpoint;
  visuals = [];
  visuals[0] = spawn("script_model", flagorigin);
  visuals[0].angles = flagangles;
  visuals[0] setModel(level.flagmodel);
  visuals[0] setasgametypeobjective();
  visuals[0] setteaminhuddatafromteamname(game["defenders"]);
  visuals[0] setnonstick(1);
  teamflag = gameobjects::createcarryobject(game["defenders"], trigger, visuals, (0, 0, 32));
  teamflag.iconname = trigger.objectivekey;
  teamflag.objectivekey = trigger.objectivekey;
  teamflag gameobjects::setteamusetime("enemy", level.pickuptime);
  teamflag gameobjects::allowcarry("none");
  teamflag gameobjects::allowuse("enemy");
  teamflag gameobjects::setvisibleteam("none");
  teamflag gameobjects::setobjectivestatusicons("waypoint_defend_flag", "waypoint_take_flag");
  teamflag objidpoolmanager::objective_set_play_intro(teamflag.objidnum, 0);
  teamflag objidpoolmanager::objective_set_play_outro(teamflag.objidnum, 0);
  teamflag gameobjects::registercarryobjectpickupcheck(&flagpickupchecks);
  teamflag gameobjects::setusehinttext(&"mp_jup_skydiving/press_to_take_device");
  teamflag.trigger setuseprioritymax();
  teamflag.allowweapons = 1;
  teamflag.onpickup = &onpickup;
  teamflag.onpickupfailed = &onpickupfailed;
  teamflag.ondrop = &ondrop;
  teamflag.onreset = &onreset;
  teamflag gameobjects::function_a8c99f0b8d97b750([visuals[0]], trigger, 1, 80, 0);
  teamflag.manualdropdata.var_a6d8c99992dec978 = 1;
  objective_state(teamflag.objidnum, "done");
  return teamflag;
}

function createflagzone(flagzone) {
  trigger = flagzone;
  visuals = [];
  capzone = gameobjects::createuseobject(game["defenders"], trigger, visuals, (0, 0, 85), undefined);
  capzone.objectivekey = trigger.objectivekey;
  capzone.iconname = trigger.objectivekey;
  capzone gameobjects::allowuse("none");
  capzone gameobjects::setvisibleteam("none");
  capzone gameobjects::setobjectivestatusicons("waypoint_defend_PDS", "waypoint_install_PDS");
  capzone gameobjects::setusetime(0.01);
  capzone gameobjects::setusehinttext(&"mp_jup_skydiving/press_to_deploy_device");
  capzone.trigger setuseprioritymax();
  capzone.trigger setuseholdduration("duration_none");
  objective_state(capzone.objidnum, "done");
  capzone.onuse = &onuse;
  capzone.oncantuse = &oncantuse;
  var_a1b8191b1715d31d = spawn("script_model", capzone.curorigin);
  var_a1b8191b1715d31d.angles = trigger.angles;
  var_a1b8191b1715d31d makeusable();
  var_a1b8191b1715d31d sethintdisplayrange(256);
  var_a1b8191b1715d31d sethintdisplayfov(360);
  var_a1b8191b1715d31d setuserange(128);
  var_a1b8191b1715d31d setusefov(360);
  var_a1b8191b1715d31d sethintonobstruction("show");
  var_a1b8191b1715d31d setCursorHint("HINT_NOBUTTON");
  var_a1b8191b1715d31d setHintString(&"mp_jup_wm/need_filter");
  capzone.var_a1b8191b1715d31d = var_a1b8191b1715d31d;
  slots = utility::getStructArray(trigger.target, "targetname");

  foreach(slot in slots) {
    slot.isdeployed = 0;
  }

  capzone.var_a3c478853dec78ef = slots;
  return capzone;
}

function setteaminhuddatafromteamname(teamname) {
  if(teamname == "axis") {
    self setteaminhuddata(1);
    return;
  }

  if(teamname == "allies") {
    self setteaminhuddata(2);
    return;
  }

  self setteaminhuddata(0);
}

function onpickup(player, playervo, defused) {
  self notify(#"picked_up");
  player notify(#"hash_5020f692c6083439");
  level notify(#"hash_fc181933bc78c770");
  team = player.pers["team"];

  if(team == game["attackers"]) {
    objidpoolmanager::objective_show_progress(self.objidnum, 0);
    objidpoolmanager::objective_set_progress(self.objidnum, 0);
    player attachflag();
    player.carryingflag = self;
    player.playerstreakspeedscale = -0.4;

    if(!player common::function_8ff835bf23198a0("playerStreakSpeedScale")) {
      player common::function_ac4bf3256b2545e3("playerStreakSpeedScale", player.playerstreakspeedscale);
      player common::function_a6a0ecdb12c8e351(2);
    }

    player weapons::updatemovespeedscale();
    player setclientomnvar("ui_filter_player_hud_icon", 1);
    player function_d050f8bfe7e5e74b();
    player function_1173a70bc467b654();
    thread hud_util::teamplayercardsplash("jup_wm_picked_up_filter", player);

    if(level.flagswitchtp) {
      player setcamerathirdperson(1);
    }

    if(game_utility::getgametype() == "wm") {
      player playsoundtoteam("jup_mode_wm_pds_ally_pickup", player.team, undefined, player);
      player playsoundtoteam("jup_mode_wm_pds_enemy_pickup", team_utility::getotherteam(player.team)[0], undefined, player);
      var_76ffb54c45e40a13 = 30000;

      if(!isDefined(player.var_467963ee16e82745) || gettime() - player.var_467963ee16e82745 >= var_76ffb54c45e40a13) {
        player.var_467963ee16e82745 = gettime();
        player points::doscoreevent(#"hash_b2a15ba5409c3d64");
      }

      thread function_4d3c92494e2ac2d2(player);
    }

    if(isDefined(level.showenemycarrier)) {
      if(level.showenemycarrier == 0) {
        gameobjects::setvisibleteam("none");
      } else {
        gameobjects::setvisibleteam("any");
      }
    }

    gameobjects::setownerteam(game["attackers"]);
    gameobjects::allowuse("none");
    gameobjects::setobjectivestatusicons("waypoint_escort_flag", "waypoint_kill_flag");
    self.previouscarrier = player;
    self.iscarrying = 1;
    player thread function_ed47ade7b1a50b19(level.zone);
  }
}

function function_4d3c92494e2ac2d2(player) {
  level endon(#"game_ended");
  self endon(#"dropped");
  self endon(#"gameobject_deleted");
  player endon(#"death_or_disconnect");
  player endon(#"flag_drop");
  nearbyrange = getdvarint(@ "hash_d2747c44489080dc", 300);

  while(true) {
    wait 5;
    attackers = teams::getteamdata(game["attackers"], "alivePlayers");
    nearbyattackers = function_6a293b884c444a20(attackers, player.origin, nearbyrange);

    foreach(player in nearbyattackers) {
      player points::doscoreevent(#"hash_f95e4d51587aea39");
    }
  }
}

function onpickupfailed(player) {}

function returnflag() {
  homeorigin = undefined;

  if(level.enableflagcheckpoint) {
    checkpoints = level.zone.var_43adfe37885922fb;
    flagzone = level.zone.flagzone;
    mindistance = 99999999;

    foreach(checkpoint in checkpoints) {
      var_a35fa47d8ad97dc9 = distance2d(self.trigger.origin, flagzone.trigger.origin);
      var_51ed27316694b3cd = distance2d(checkpoint.origin, flagzone.trigger.origin);

      if(var_51ed27316694b3cd < var_a35fa47d8ad97dc9) {
        continue;
      }

      if(var_a35fa47d8ad97dc9 < mindistance) {
        mindistance = var_a35fa47d8ad97dc9;
        nearestcheckpoint = checkpoint;
      }
    }

    if(isDefined(nearestcheckpoint)) {
      homeorigin = nearestcheckpoint.origin;
    }
  }

  gameobjects::returnhome(homeorigin);
}

function ondrop(player) {
  gameobjects::setownerteam(game["defenders"]);
  gameobjects::allowuse("enemy");
  gameobjects::setvisibleteam("any");
  self notify(#"dropped");
  gameobjects::setobjectivestatusallicons("waypoint_defend_flag", "waypoint_take_flag");

  if(game_utility::getgametype() == "wm") {
    player playsoundtoteam("jup_mode_wm_pds_ally_drop", player.team, undefined, player);
    player playsoundtoteam("jup_mode_wm_pds_enemy_drop", team_utility::getotherteam(player.team)[0], undefined, player);
  }

  if(isDefined(player)) {
    if(!player::isreallyalive(player)) {
      player.carryobject.previouscarrier = undefined;
    }

    if(isDefined(player.carryflag)) {
      player.carryingflag = undefined;
      player detachflag();
      player notify(#"flag_drop");
      level notify(#"hash_a94c07a3e4004ad5");
      player setclientomnvar("ui_filter_player_hud_icon", 0);
      player function_cf85c45df6a6270a();
      player function_4e06bf3dcb5f2fc1();
    }

    player.playerstreakspeedscale = 0;

    if(player common::function_8ff835bf23198a0("playerStreakSpeedScale")) {
      player common::function_d85a92c557ea5a52("playerStreakSpeedScale");
      player common::function_65276d8c156b2ec9(2);
    }

    player weapons::updatemovespeedscale();

    if(level.flagswitchtp) {
      player setcamerathirdperson(0);
    }

    thread hud_util::teamplayercardsplash("jup_wm_dropped_filter", player);
    self.iscarrying = 0;
    volumes = level.zone.subzones;

    if(isDefined(volumes)) {
      foreach(volume in volumes) {
        if(ispointinvolume(player.origin, volume)) {
          returnflag();
          return;
        }
      }
    }
  }

  if(level.idleresettime > 0) {
    thread returnaftertime();
  }
}

function returnaftertime() {
  level endon(#"hash_4d3108dfa4796ec2");
  self endon(#"picked_up");
  objidpoolmanager::objective_show_progress(self.objidnum, 1);
  objidpoolmanager::objective_set_progress(self.objidnum, 1);
  currentwaittime = 0;

  while(currentwaittime < level.idleresettime) {
    waitframe();

    if(!isDefined(self.claimteam) || self.claimteam == "none") {
      currentwaittime += level.framedurationseconds;
    }

    progress = 1 - currentwaittime / level.idleresettime;
    progress = clamp(progress, 0, 1);
    objidpoolmanager::objective_set_progress(self.objidnum, progress);
  }

  objidpoolmanager::objective_show_progress(self.objidnum, 0);
  objidpoolmanager::objective_set_progress(self.objidnum, 0);
  returnflag();
}

function onreset() {
  gameobjects::setownerteam(game["defenders"]);
  gameobjects::allowcarry("enemy");
  gameobjects::setvisibleteam("any");
  gameobjects::setobjectivestatusicons("waypoint_defend_flag", "waypoint_take_flag");
  self.previouscarrier = undefined;
}

function onuse(player) {
  if(!level.gameended) {
    if(player vehicle::is_in_vehicle() || !isDefined(player.carryingflag)) {
      return;
    }

    player notify(#"objective", "captured");

    if(isDefined(player.carryflag)) {
      player detachflag();
    }

    player.playerstreakspeedscale = 0;

    if(player common::function_8ff835bf23198a0("playerStreakSpeedScale")) {
      player common::function_d85a92c557ea5a52("playerStreakSpeedScale");
      player common::function_65276d8c156b2ec9(2);
    }

    player weapons::updatemovespeedscale();

    if(level.flagswitchtp) {
      player setcamerathirdperson(0);
    }

    player.carryingflag function_b68dcb49c3c3ed8e(self);
    player.carryingflag = undefined;
    player notify(#"hash_d75958bfbd119543");
    player setclientomnvar("ui_filter_player_hud_icon", 0);

    if(game_utility::getgametype() == "wm") {
      player playsoundtoteam("jup_mode_wm_pds_ally_placed", player.team, undefined, player);
      player playsoundtoteam("jup_mode_wm_pds_enemy_placed", team_utility::getotherteam(player.team)[0], undefined, player);
    }
  }
}

function function_b68dcb49c3c3ed8e(flagzone) {
  if(isDefined(level.flagbase)) {
    var_330441cf8853d795 = level.flagbase gettagorigin("tag_turret03");
    var_3f19a1ab2e49506b = level.flagbase gettagangles("tag_turret03");
    completedflag = spawnscriptable("jup_skydiving_military_pdsf", var_330441cf8853d795, var_3f19a1ab2e49506b);

    if(isDefined(level.var_20f7d0bb6769e926)) {
      level.var_20f7d0bb6769e926[level.var_20f7d0bb6769e926.size] = completedflag;

      foreach(pdsf in level.var_20f7d0bb6769e926) {
        pdsf utility::function_7c10ea82c1e305b8("model", "deploy");
      }
    }
  }

  gameobjects::disableobject();
  self.completed = 1;
  self notify(#"manual_drop_cleanup");
  self notify(#"gameobject_deleted");
  objectivekey = self.trigger.objectivekey;
  level.objectives[objectivekey].complete = 1;
  level.zone.var_606119da1a4c49be++;
  level notify(#"hash_61d96c1e0bb7979d");
  level.defendersrespawndelay = getdvarint(@ "hash_1017300f1352f2fa", 0);
  points::function_40522c040a4e7b1(game["attackers"], #"hash_a11b33bfb5de050c");
  wm_objectives::function_52ac9e302f5b92ef(objectivekey);

  if(level.zone.var_606119da1a4c49be >= level.requiredflag) {
    foreach(flag in level.zone.captureflags) {
      if(!flag.completed) {
        objectivekey = flag.trigger.objectivekey;
        level.objectives[objectivekey].complete = 1;
        flag gameobjects::disableobject();
        flag notify(#"manual_drop_cleanup");
        wm_objectives::function_52ac9e302f5b92ef(objectivekey);
      }
    }

    foreach(player in teams::getteamdata(game["attackers"], "players")) {
      if(isDefined(player.carryflag)) {
        player.carryingflag = undefined;
        player detachflag();
        player notify(#"flag_drop");
        player setclientomnvar("ui_filter_player_hud_icon", 0);
        player function_cf85c45df6a6270a();
        player.playerstreakspeedscale = 0;

        if(player common::function_8ff835bf23198a0("playerStreakSpeedScale")) {
          player common::function_d85a92c557ea5a52("playerStreakSpeedScale");
          player common::function_65276d8c156b2ec9(2);
        }

        player weapons::updatemovespeedscale();
      }
    }

    objectivekey = flagzone.trigger.objectivekey;
    flagzone gameobjects::allowuse("none");
    flagzone gameobjects::setvisibleteam("none");
    flagzone gameobjects::disableobject();
    flagzone.var_a1b8191b1715d31d disableplayeruseforallplayers();
    level.objectives[objectivekey].complete = 1;
    wm_objectives::function_52ac9e302f5b92ef(objectivekey);
    var_759faa37ebc6a2b2 = getdvarint(@ "hash_c940b4d3990293e5", -30);
    level.extratime = max(0, float(game_utility::gettimepassed() / 1000) + float(var_759faa37ebc6a2b2));
    level.zone.currentphase = "capture_zone";
    level notify(#"hash_4d3108dfa4796ec2");
    hud_message::notifyteam("jup_wm_install_filter_attacker", "jup_wm_install_filter_defender", game["attackers"]);

    if(isDefined(level.var_b656bf028db861b7)) {
      [[level.var_b656bf028db861b7]]();
    } else {
      level.flagbase utility::function_7c10ea82c1e305b8("model", "green");
    }

    var_842eed1a6764560d = level.zone.flag_capture_zone;
    var_842eed1a6764560d gameobjects::enableobject();
    var_842eed1a6764560d gameobjects::setownerteam(game["defenders"]);
    var_842eed1a6764560d gameobjects::allowuse("enemy");
    objective_state(var_842eed1a6764560d.objidnum, "current");
    var_842eed1a6764560d gameobjects::function_17f4ed788c5de22e(1);
    var_842eed1a6764560d gameobjects::function_d7c8d276bc014cae(1);
    wm_objectives::function_c8300b794535b6fa(var_842eed1a6764560d.objectivekey);
    wm_utility::function_4afa4860425f25d1();
    level thread wm_objectives::function_d0714e0e77c5d0fc(var_842eed1a6764560d);
    level notify(#"hash_deefa06d1c6c7931");

    if(isDefined(level.flagbase)) {
      level.flagbase.nextstate = "charging_1";
      waitframe();
      level.flagbase utility::function_7c10ea82c1e305b8("model", "charging_1");
      level.flagbase utility::function_7c10ea82c1e305b8("beam", "on");
      level.flagbase.nextstate = "charged_1";
    }
  }
}

function attachflag() {
  self attach(level.carryflag, "tag_shield_back", 1);
  self.carryflag = level.carryflag;
}

function detachflag() {
  self detach(self.carryflag, "tag_shield_back");
  self.carryflag = undefined;
}

function flagpickupchecks(player) {
  return !player vehicle::is_in_vehicle();
}

function oncantuse(player) {}

function function_51f68acf123a57b7() {
  return level.requiredflag - level.zone.var_606119da1a4c49be;
}

function function_ed47ade7b1a50b19(zone) {
  level endon(#"game_ended");
  self endon(#"hash_d75958bfbd119543");
  self endon(#"flag_drop");
  self endon(#"death_or_disconnect");
  volumes = zone.subzones;

  if(isDefined(level.var_a67a2b75a3f21bb5)) {
    volumes = level.var_a67a2b75a3f21bb5;
  }

  if(getdvarint(@ "hash_2dd79d3cf0785c5b", 0)) {
    return;
  }

  level thread wm::function_241f1ebc5496a5da(volumes);

  player = self;
  player.var_ccd98f03f654db7e = gettime();
  player.var_1d5a97d14b0e37ac = 0;
  firststart = 1;

  while(true) {
    foreach(volume in volumes) {
      if(function_b9b4e652147a039f(player, volume)) {
        if(!player.var_1d5a97d14b0e37ac) {
          player.var_24d5d93db667022d = gettime();

          if(player.var_24d5d93db667022d - player.var_ccd98f03f654db7e > 5000 || firststart) {
            player.var_8732e800b9fb9ff8 = 5;
          }
        }

        player.var_1d5a97d14b0e37ac = 1;
        player wm::function_9bfc55558d794540();
        player wm_ui::function_e50496e135055296(player.var_8732e800b9fb9ff8);
        player thread function_37512452e387a1e6(volume);

        if(player.var_1d5a97d14b0e37ac) {
          player thread function_315ff38f6a67af0d(player.var_8732e800b9fb9ff8);
        }
      }
    }

    wait 0.25;
  }
}

function function_b9b4e652147a039f(player, volume) {
  if(player.var_1d5a97d14b0e37ac) {
    return false;
  }

  if(!player istouching(volume)) {
    return false;
  }

  if(!player wm::function_ce09e729d21e7354(volume)) {
    return false;
  }

  if(!player::isreallyalive(player)) {
    return false;
  }

  return true;
}

function function_37512452e387a1e6(volume) {
  player = self;
  player endon(#"death_or_disconnect");
  player endon(#"hash_d75958bfbd119543");
  player endon(#"flag_drop");

  while(player istouching(volume)) {
    waitframe();
  }

  if(player.var_1d5a97d14b0e37ac) {
    player function_7503d9e71ca954a0();
  }
}

function function_7503d9e71ca954a0() {
  player = self;
  player.var_1d5a97d14b0e37ac = 0;
  player.var_ccd98f03f654db7e = gettime();

  if(isDefined(player.var_8732e800b9fb9ff8) && isDefined(player.var_24d5d93db667022d)) {
    player.var_8732e800b9fb9ff8 = int(player.var_8732e800b9fb9ff8 - (player.var_ccd98f03f654db7e - player.var_24d5d93db667022d) / 1000);
  }

  player notify(#"hash_5c24a0262241ca3d");
  player setclientomnvar("ui_out_of_bounds_type", 0);
  player setclientomnvar("ui_out_of_bounds_countdown", 0);
}

function function_315ff38f6a67af0d(time) {
  player = self;
  player endon(#"hash_5c24a0262241ca3d");
  player endon(#"death_or_disconnect");

  if(time > 0) {
    wait time;
  }

  player.oobdeath = 1;
  player damage::_suicide(undefined, 1);
  player.oobdeath = undefined;
  player.var_1d5a97d14b0e37ac = 0;
}

function function_d050f8bfe7e5e74b() {
  foreach(captureflag in level.zone.captureflags) {
    captureflag.trigger disableplayeruse(self);
  }
}

function function_cf85c45df6a6270a() {
  foreach(captureflag in level.zone.captureflags) {
    captureflag.trigger enableplayeruse(self);
  }
}

function function_4e06bf3dcb5f2fc1() {
  level.zone.flagzone.trigger disableplayeruse(self);
  level.zone.flagzone.var_a1b8191b1715d31d enableplayeruse(self);
}

function function_1173a70bc467b654() {
  level.zone.flagzone.trigger enableplayeruse(self);
  level.zone.flagzone.var_a1b8191b1715d31d disableplayeruse(self);
}

function function_44de5ed6e0cad306() {
  level.zone.flagzone.var_a1b8191b1715d31d disableplayeruseforallplayers();

  foreach(player in teams::getteamdata(game["attackers"], "players")) {
    player function_4e06bf3dcb5f2fc1();
  }
}