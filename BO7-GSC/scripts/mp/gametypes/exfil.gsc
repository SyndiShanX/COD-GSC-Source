/******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\exfil.gsc
******************************************/

#using script_131951e8903647df;
#using script_2bf5529af94c9a0;
#using script_2d110487966779fc;
#using script_353e34c229ca1589;
#using script_49ad4836e54c2e6b;
#using script_596b87215f1ff115;
#using script_7f744468f2c6a371;
#using scripts\common\anim;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\anim;
#using scripts\mp\equipment;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\hud_message;
#using scripts\mp\infilexfil\infilexfil;
#using scripts\mp\lightarmor;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\playerlogic;
#using scripts\mp\teamrevive;

#namespace exfil;

function exfilinit() {
  level._effect["vfx_smk_signal"] = loadfxasset("vfx_requests_mp_gameplay_smoke_signal");
}

function onexfilstart(winner, getexfilloccallback, var_2595ebd7cd30abbf, onexfilkilled) {
  level.getexfilloccallback = getexfilloccallback;
  level.onexfilfinishedcallback = var_2595ebd7cd30abbf;
  level.onexfilkilledcallback = onexfilkilled;
  level.exfilgoaltrigger = getEnt(winner + "_exfil_trigger", #targetname);
  level.exfilstarted = 1;

  if(isDefined(level.onexfilstarted)) {
    [[level.onexfilstarted]]();
  }

  if(isDefined(level.objectives) && level.objectives.size > 0) {
    thread removeallobjids();
  }

  level.ignorescoring = 1;
  gamelogic_mp::resumetimer();
  level.starttime = gettime();
  level.discardtime = 0;
  level.timerpausetime = 0;
  level.timelimit = level.exfilactivetimer + level.exfilextracttimer;
  runexfil(winner, onexfilkilled);
}

function removeallobjids() {
  foreach(o in level.objectives) {
    if(isDefined(o.objidnum)) {
      o gameobjects::releaseid();
    }

    if(isDefined(o.trigger) && isDefined(o.trigger.objidnum)) {
      o.trigger gameobjects::releaseid();
    }
  }
}

function runexfil(winner, onhelikilled) {
  level thread hud_message::notifyteam("callout_exfil_winners", "callout_exfil_losers", winner);
  level thread spawnexfilzone(winner);
  level thread spawnexfilplayers(winner);
  dialog::leaderdialog("enemy_exfil", team_utility::getotherteam(winner), "status");
  dialog::leaderdialog("friendly_exfil", winner, "status");
  level.timelimitoverride = 0;
  wait 1;
  level.ontimelimit = &onexfiltimelimit;
}

function spawnexfilplayers(winner) {
  level.numlives = 1;
  level notify(#"hash_7b42b657962f11ca");
  level thread hud_message::updatematchstatushintforallplayers(winner, #"hash_a645aeafe93f0482", #"hash_48daae10dd2a756e");
}

function skipkillcamandspawn() {
  self notify(#"abort_killcam");
  self.cancelkillcam = 1;
  waitframe();
  thread playerlogic::spawnplayer(0, 1);

  if(game_utility_mp::isteamreviveenabled() && isDefined(level.revivetriggers[self.guid])) {
    level.revivetriggers[self.guid].victim thread teamrevive::removetrigger(level.revivetriggers[self.guid].victim.guid);
  }
}

function spawnexfilzone(winner) {
  level endon(#"game_ended");
  self endon(#"death");
  var_ffc200ede6a77a7f = team_utility::getotherteam(winner);

  if(!isDefined(level.exfilgoaltrigger)) {
    primaryflags = getEntArray("flag_primary", #targetname);
    triggers = [];

    for(index = 0; index < primaryflags.size; index++) {
      triggers[triggers.size] = primaryflags[index];
    }

    foreach(trigger in triggers) {
      if(trigger.script_label == "_b") {
        trigger.script_label = "_b";
        level.exfilgoaltrigger = trigger;

        if(!isDefined(level.exfilgoaltrigger)) {
          level notify(#"exfil_continue_game_end");
          return;
        }
      }
    }
  }

  level.exfilgoalent = spawn("script_model", level.exfilgoaltrigger.origin);
  level.exfilgoalent.angles = (0, 270, 0);
  level.exfilgoalent.team = var_ffc200ede6a77a7f;
  level.exfilgoalent.visibleteam = "any";
  level.exfilgoalent.ownerteam = var_ffc200ede6a77a7f;
  level.exfilgoalent.type = "";
  contentoverride = trace::create_contents(0, 1, 1, 0, 0, 1, 1);
  ignoreents = [];
  trace = trace::ray_trace(level.exfilgoalent.origin + (0, 0, 20), level.exfilgoalent.origin - (0, 0, 4000), ignoreents, contentoverride, 0);

  if(isPlayer(trace["entity"])) {
    trace["entity"] = undefined;
  }

  if(isDefined(trace)) {
    tempangle = randomfloat(360);
    droporigin = trace["position"];

    if(isDefined(self.visualgroundoffset)) {
      droporigin += self.visualgroundoffset;
    }

    forward = (cos(tempangle), sin(tempangle), 0);
    forward = vectorNormalize(forward - trace["normal"] * vectordot(forward, trace["normal"]));
    level.exfilgoalent.origin = droporigin;
    level.exfilgoalent setModel("cop_marker_scriptable");
    level.exfilgoalent setscriptablepartstate("marker", "red");
    level.exfilgoalent playLoopSound("mp_flare_burn_lp");
  }

  level.exfilgoaltrigger thread goaltriggerwatcher(self);
  level.exfilobjid = objidpoolmanager::requestobjectiveid(99);

  if(level.exfilobjid != -1) {
    objectivestate = "current";
    objidpoolmanager::objective_add_objective(level.exfilobjid, objectivestate, level.exfilgoaltrigger.origin + (0, 0, 60));
    objidpoolmanager::objective_set_play_intro(level.exfilobjid, 1);
    objidpoolmanager::objective_set_play_outro(level.exfilobjid, 1);
    objidpoolmanager::objective_playermask_showtoall(level.exfilobjid);
    self.showworldicon = 1;
  }

  level.exfilgoalent gameobjects::setobjectivestatusicons("icon_waypoint_waitfor_exfil", "icon_waypoint_prevent_exfil", level.exfilobjid);
  objective_sethot(level.exfilobjid, 1);
  level thread watchforexfilactive(winner);
  waitframe();
  playFXOnTag(level._effect["vfx_smk_signal"], level.exfilgoalent, "tag_origin");
}

function goaltriggerwatcher(player) {
  level endon(#"game_ended");
  self notify(#"trigger_start");
  self endon(#"trigger_start");
  level waittill(#"hash_9fa14d1d3e06e890");

  while(true) {
    self waittill(#"trigger", player);

    if(player.team == level.exfilgoalent.team && !player.extracted) {
      level thread onexfilsuccess(player);
    }
  }
}

function watchforexfilactive(winner) {
  level endon(#"game_ended");
  level thread runexfilnotactivefill(winner);
  level thread runexfilwaitactiveunfill(winner);
  exfilactivetime = level.exfilactivetimer;
  wait exfilactivetime;
  level.exfilnotactive = 0;
  level notify(#"hash_9fa14d1d3e06e890");
  level.exfilgoalent gameobjects::setobjectivestatusicons("icon_waypoint_active_exfil", "icon_waypoint_prevent_exfil", level.exfilobjid);
}

function runexfilnotactivefill(winner) {
  level endon(#"game_ended");
  level.exfilnotactive = 1;
  updaterate = level.framedurationseconds;
  updateratems = updaterate * 1000;
  exfilactivetime = level.exfilactivetimer;
  exfilactivetime *= 1000;
  addtime = updateratems;

  while(level.exfilnotactive) {
    if(addtime != 0) {
      var_87ba2393cf62713e = min(addtime / exfilactivetime, 1);
      objidpoolmanager::objective_set_progress_team(self.exfilobjid, undefined);
      objidpoolmanager::objective_show_progress(self.exfilobjid, 1);
      objidpoolmanager::objective_set_progress(self.exfilobjid, var_87ba2393cf62713e);
      addtime = min(addtime + updateratems, exfilactivetime);
    }

    waitframe();
  }

  dialog::leaderdialog("exfilarrive_enemy", team_utility::getotherteam(winner), "status");
  dialog::leaderdialog("exfilarrive_friendly", winner, "status");
}

function runexfilwaitactiveunfill(winner) {
  level endon(#"game_ended");
  level waittill(#"hash_9fa14d1d3e06e890");
  level.exfilactive = 1;
  updaterate = level.framedurationseconds;
  updateratems = updaterate * 1000;
  var_551ff6307b488554 = level.exfilextracttimer;
  var_551ff6307b488554 *= 1000;
  subtime = var_551ff6307b488554 - updateratems;

  while(level.exfilactive) {
    var_87ba2393cf62713e = subtime / var_551ff6307b488554;
    objidpoolmanager::objective_set_progress_team(self.exfilobjid, team_utility::getotherteam(winner));
    objidpoolmanager::objective_show_progress(self.exfilobjid, 1);
    objidpoolmanager::objective_set_progress(self.exfilobjid, var_87ba2393cf62713e);
    subtime = max(subtime - updateratems, 1);
    waitframe();
  }

  dialog::leaderdialog("exfilend_enemy", team_utility::getotherteam(winner), "status");
  dialog::leaderdialog("exfilend_friendly", winner, "status");
}

function switchtoexfilweapons(winner, exfilweapon) {
  level waittill(#"hash_7b42b657962f11ca");
  var_ffc200ede6a77a7f = team_utility::getotherteam(winner);

  if(var_ffc200ede6a77a7f != "tie") {
    foreach(p in level.players) {
      if(p.team == var_ffc200ede6a77a7f) {
        p takeallweapons();
        p inventory_utility::_giveweapon(exfilweapon, undefined, undefined, 1);
        p thread switchtoexfilweapon(exfilweapon);
        p equipment_mp::giveequipment("equip_throwing_knife", "primary");
      }
    }
  }
}

function switchtoexfilweapon(exfilweapon) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_74efa09e6ddc75c1");

  while(inventory_utility::domonitoredweaponswitch(exfilweapon, 1) == 0) {
    waitframe();
  }
}

function onexfiltimelimit() {
  level.exfilactive = 0;

  if(level.exfilactive) {
    level notify(#"exfil_continue_game_end");
  }
}

function onexfilsuccess(player) {
  level endon(#"game_ended");
  player.extracted = 1;
  player.spawnprotection = 1;
  player lightarmor::setlightarmorvalue(player, 1000, undefined, 0);
  player val::group_register("exfil_success", ["usability", "offhand_weapons", "killstreaks", "supers", "gesture", "weapon", "weapon_switch"]);
  player val::group_set("exfil_success", 0);
  player thread hud_message::showsplash("callout_exfil_success");

  while(!player isonground()) {
    waitframe();
  }

  player allowmovement(0);
  movetoent = spawn("script_origin", player.origin);
  movetoent.targetname = "onExfilSuccess";
  movetoent setModel("tag_origin");
  player playerlinkTo(movetoent);
  movetoent moveTo(movetoent.origin + (0, 0, 10000), 5, 2, 2);
}

function stopunfillthread(time) {
  wait time;
  self.exfilactive = 0;
}

function assignhelitoexfilpoint(onhelikilled, timeoffsetnum, team) {
  wait timeoffsetnum + randomint(10);
  vehicle = level.players[0] br_extract_chopper::spawnextractchopper(self, self.origin, onhelikilled, 10 + timeoffsetnum);
  vehicle playLoopSound("br_exfil_lbravo_engine_temp");
  colmodel = getEnt("clip64x64x256", #targetname);
  colmodelent = spawn("script_model", vehicle gettagorigin("tag_origin"));
  colmodelent dontinterpolate();
  colmodelent.angles = (-90, 0, 0);
  colmodelent clonebrushmodeltoscriptmodel(colmodel);
  var_f71b76dd39fbae52 = anglesToForward(vehicle.angles * (1, 0, 0));
  var_36ba5d8fa1ac6f15 = vectorNormalize(var_f71b76dd39fbae52) * 85;
  colmodelent linkTo(vehicle, "tag_origin", var_36ba5d8fa1ac6f15 + (0, 0, -60), colmodelent.angles);
  vehicle.colmodelent = colmodelent;
  vehicle sethoverparams(5, 10, 5);
  self.choppers[self.choppers.size] = vehicle;
  vehicle.extractzone = self;

  if(!isDefined(team)) {
    team = self.team;
  }

  vehicle.team = team;
  vehicle.exfilspace = 6;
  vehicle.passengers[0] = self;
  vehicle.passengers[1] = self;
  vehicle.passengers[2] = self;
  vehicle.passengers[3] = self;
  vehicle.passengers[4] = self;
  vehicle.passengers[5] = self;
  self.curorigin = self.origin;
  self.offset3d = (0, 0, 30);
  vehicle init_useprompt_interactions();
  thread bugoutontimeout(vehicle);
  vehicle.scene_node = undefined;
  scene_name = undefined;
  vehicle thread exfilpilotactorthink(team, vehicle.scene_node, scene_name);
}

function createextractvfx() {
  wait 1;
  playFXOnTag(utility::getfx("vfx_smk_signal_gr"), self.vfxent, "tag_origin");
}

function exfilpilotactorthink(team, scene_node, scene_name, extra_crew) {
  level endon(#"game_ended");
  self.actors = spawnexfilpilotactors(team, scene_name, extra_crew);
  animation::anim_first_frame(self.actors, "lbravo_exfil", "origin_animate_jnt");
  infilexfil::hideactors();
  infilexfil::showactors();

  if(isDefined(self.path)) {
    exfilactorthinkpath(team, scene_node, scene_name, extra_crew);
    return;
  }

  exfilactorthinkanim(team, scene_node, scene_name, extra_crew);
}

function exfilactorthinkpath(team, scene_node, scene_name, extra_crew) {
  thread exfilactorloopthink(self.actors[0]);
  thread exfilactorloopthink(self.actors[1]);
}

function exfilactorloopthink(actor) {
  exfilactorloop(actor);
  animation::anim_single_solo(actor, "lbravo_exfil_loop_exit", "origin_animate_jnt");
}

function exfilactorloop(actor) {
  self endon(#"unload");

  while(true) {
    animation::anim_single_solo(actor, "lbravo_exfil_loop", "origin_animate_jnt");
  }
}

function exfilactorthinkanim(team, scene_node, scene_name, extra_crew) {
  thread animation::anim_single(self.actors, "lbravo_exfil", "origin_animate_jnt");
  duration = getanimlength(level.scr_anim["pilot"]["lbravo_exfil"]);
  wait duration;

  foreach(actor in self.actors) {
    actor delete();
  }

  self.actors = undefined;
}

function spawnexfilpilotactors(team, scene_name, extra_crew) {
  actors = [];
  actors[actors.size] = exfil_spawn_anim_model("pilot", "origin_animate_jnt", "fullbody_ppilot_crew_a");
  actors[actors.size] = exfil_spawn_anim_model("copilot", "origin_animate_jnt", "fullbody_ppilot_crew_a");

  foreach(actor in actors) {
    actor.infil = self;
  }

  return actors;
}

function exfil_spawn_anim_model(animname, linkto_ent, body, head, weapon) {
  guy = spawn("script_model", (0, 0, 0));
  guy setModel(body);

  if(isDefined(head)) {
    guy_head = spawn("script_model", (0, 0, 0));
    guy_head setModel(head);
    guy_head linkTo(guy, "j_spine4", (0, 0, 0), (0, 0, 0));
    guy.head = guy_head;
    guy thread utility::delete_on_death(guy_head);
  }

  if(isDefined(weapon)) {
    guy_weapon = spawn("script_model", (0, 0, 0));
    guy_weapon setModel(weapon);
    guy_weapon linkTo(guy, "j_gun", (0, 0, 0), (0, 0, 0));
    guy thread utility::delete_on_death(guy_weapon);
    guy.weapon = guy_weapon;
  }

  guy.animname = animname;
  guy animation::setanimtree();

  if(isDefined(linkto_ent)) {
    thread utility::delete_on_death(guy);
    guy linkTo(self, linkto_ent, (0, 0, 0), (0, 0, 0));
  }

  return guy;
}

function bugoutontimeout(heli) {
  level utility::waittill_any("exfil_continue_game_end", "exfil_on_nuke_arrival");
  objidpoolmanager::returnobjectiveid(self.exfilgoalent.exfilobjid);
  thread forcelinkgoaltriggerwatcher(heli);
  heli thread exfilleavesequence(heli.origin);
}

function forcelinkgoaltriggerwatcher(heli) {
  level endon(#"game_ended");
  self notify(#"trigger_start");
  self endon(#"trigger_start");

  while(true) {
    self waittill(#"trigger", player);

    if(player.team == self.exfilgoalent.team && !player.extracted) {
      player thread playeranimlinktochopper(heli);
      heli.exfilspace--;

      if(heli.exfilspace <= 0) {
        break;
      }
    }
  }
}

function exfilusetriggerused(player, seatnum, var_eae240b13584b0ff) {
  if(!isDefined(self.exfilspace)) {
    self.exfilspace = 6;
  }

  if(self.exfilspace > 0) {
    playerlinktochopper(player, self, self.exfilspace);
    thread disableotherseats(player, seatnum, var_eae240b13584b0ff);
    self.exfilspace--;
    return;
  }

  thread exfilleavesequence();
  objidpoolmanager::returnobjectiveid(self.extractzone.exfilgoalent.exfilobjid);
}

function waitforsquadthenleave(player) {
  teamplayers = level.teamdata[player.team]["players"];

  foreach(p in teamplayers) {
    if(p != player) {
      p thread print::tutorialprint("MP_INGAME_ONLY/GET_ON_CHOPPER", 10);
      continue;
    }

    p thread print::tutorialprint("MP_INGAME_ONLY/CHOPPER_LEAVING_SOON", 10);
  }

  wait 10;
  thread exfilleavesequence(undefined, 1);
}

function disableotherseats(player, usedseat, var_eae240b13584b0ff) {
  foreach(interact in self.interactiontriggers) {
    interact disableplayeruse(player);
  }

  if(isDefined(var_eae240b13584b0ff)) {
    player thread enableexitprompt(usedseat, self, var_eae240b13584b0ff);
  }
}

function enableexitprompt(usedseat, vehicle, var_eae240b13584b0ff) {
  interaction = spawn("script_model", self.origin);
  interaction setModel("tag_origin");
  interaction linkTo(self);
  interaction setHintString(&"mp/hold_to_get_off_chopper");
  interaction setCursorHint("HINT_NOICON");
  interaction sethintdisplayrange(200);
  interaction sethintdisplayfov(90);
  interaction setuserange(200);
  interaction setusefov(360);
  interaction sethintonobstruction("hide");
  interaction setuseholdduration("duration_short");
  interaction thread exfil_hopoff_think(vehicle, self, usedseat, var_eae240b13584b0ff);
  vehicle.exitinteract = interaction;
}

function exfil_hopoff_think(vehicle, player, usedseat, var_eae240b13584b0ff) {
  makechopperseatplayerusable(player);

  while(true) {
    self waittill(#"trigger", player);
    self makeunusable();
    player stopanimscriptsceneevent();
    vehicle anim_mp::anim_player_solo(player, player.player_rig, "lbravo_exfil_loop_exit", "origin_animate_jnt");
    player.player_rig unlink();
    player unlink();
    var_eae240b13584b0ff makechopperseatteamusable(vehicle.team);

    foreach(interact in vehicle.interactiontriggers) {
      interact enableplayeruse(player);
    }

    vehicle notify(#"unloaded");
    self delete();
  }
}

function playerlinktochopper(player, heli, linktotag) {
  level endon(#"game_ended");
  player.extracted = 1;
  player.spawnprotection = 1;
  player lightarmor::setlightarmorvalue(player, 1000, undefined, 0);
  player thread hud_message::showsplash("callout_exfil_success");

  while(!player isonground()) {
    waitframe();
  }

  player allowmovement(0);
  player playerlinkTo(heli, "tag_passenger" + linktotag, 1, 180, -180, 180, 180, 0);
}

function playeranimlinktochopper(exfil, spot_index) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"player_free_spot");
  self endon(#"joined_team");

  if(!isDefined(spot_index)) {
    for(i = 0; i < exfil.passengers.size; i++) {
      if(exfil.passengers[i] == exfil.extractzone) {
        exfil.passengers[i] = self;
        spot_index = i;
      }
    }

    exfil thread disableotherseats(self);
  }

  thread infilexfil::infil_player_rig("slot_" + spot_index, "viewhands_base_iw8");
  self.player_rig linkTo(exfil, "origin_animate_jnt", (0, 0, 0), (0, 0, 0));

  switch (spot_index) {
    case 0:
      self lerpviewangleclamp(1, 0.25, 0.25, 35, 180, 90, 45);
      break;
    case 1:
      self lerpviewangleclamp(1, 0.25, 0.25, 180, 35, 90, 45);
      break;
    case 2:
    case 4:
      self lerpviewangleclamp(1, 0.25, 0.25, 75, 135, 90, 45);
      break;
    case 3:
    case 5:
      self lerpviewangleclamp(1, 0.25, 0.25, 135, 45, 90, 45);
      break;
    default:
      self lerpviewangleclamp(1, 0.25, 0.25, 45, 45, 45, 45);
      break;
  }

  level endon(#"game_ended");
  self.extracted = 1;
  self.spawnprotection = 1;
  lightarmor::setlightarmorvalue(self, 1000, undefined, 0);
  rideloop(exfil);
}

function rideloop(exfil) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"player_free_spot");
  self endon(#"joined_team");
  exfil endon(#"unload");

  while(isDefined(exfil)) {
    exfil anim_mp::anim_player_solo(self, self.player_rig, "lbravo_exfil_loop", "origin_animate_jnt");
  }
}

function exfilleavesequence(nukeposition, endgame) {
  if(isDefined(self.exitinteract)) {
    self.exitinteract makeunusable();
  }

  thread br_extract_chopper::littlebirdleave();
  playannouncerbattlechatter(self.team, "extract_littlebird_leaving_a_friendly", 10);
  thread doexfilsplashforpassengers();

  if(isDefined(level.onexfilfinishedcallback)) {
    self[[level.onexfilfinishedcallback]](nukeposition);
  }

  if(isDefined(endgame)) {
    waitthenendgame(self.team);
  }
}

function waitthenendgame(winningteam) {
  wait 5;
  thread gamelogic_mp::endgame(winningteam, game["end_reason"]["objective_completed"]);
}

function doexfilsplashforpassengers() {
  wait 1;

  for(i = 0; i < self.passengers.size; i++) {
    if(self.passengers[i] != self.extractzone) {
      self.passengers[i] thread hud_message::showsplash("callout_exfil_success");
    }
  }
}

function init_useprompt_interactions(player) {
  self.interactiontriggers = [];
  pos1 = self gettagorigin("tag_passenger1");
  pos2 = self gettagorigin("tag_passenger2");
  pos3 = self gettagorigin("tag_passenger3");
  pos4 = self gettagorigin("tag_passenger4");
  pos5 = self gettagorigin("tag_passenger5");
  pos6 = self gettagorigin("tag_passenger6");
  create_exfil_interaction(pos1, &"mp/hold_to_get_on_chopper", 0, player);
  create_exfil_interaction(pos2, &"mp/hold_to_get_on_chopper", 2, player);
  create_exfil_interaction(pos3, &"mp/hold_to_get_on_chopper", 4, player);
  create_exfil_interaction(pos4, &"mp/hold_to_get_on_chopper", 1, player);
  create_exfil_interaction(pos5, &"mp/hold_to_get_on_chopper", 3, player);
  create_exfil_interaction(pos6, &"mp/hold_to_get_on_chopper", 5, player);
}

function create_exfil_interaction(loc, hintstring, seatnum, player) {
  interaction = spawn("script_model", loc);
  interaction setModel("tag_origin");
  interaction linkTo(self);
  interaction setHintString(hintstring);
  interaction setCursorHint("HINT_BUTTON");
  interaction sethintdisplayrange(200);
  interaction sethintdisplayfov(90);
  interaction setuserange(72);
  interaction setusefov(90);
  interaction sethintonobstruction("hide");
  interaction setuseholdduration("duration_short");
  interaction thread exfil_use_think(self, seatnum, player);
  self.interactiontriggers[self.interactiontriggers.size] = interaction;
}

function exfil_use_think(vehicle, seatnum, player) {
  if(isDefined(player)) {
    makechopperseatplayerusable(player);
  } else {
    makechopperseatteamusable(vehicle.team);
  }

  while(true) {
    self waittill(#"trigger", player);
    self makeunusable();
    vehicle exfilusetriggerused(player, seatnum, self);
  }
}

function makechopperseatteamusable(team) {
  self makeusable();
  thread _updatechopperseatteamusable(team);
}

function makechopperseatplayerusable(player) {
  self makeusable();
  thread _updatechopperseatplayerusable(player);
}

function _updatechopperseatteamusable(team) {
  self endon(#"death");

  for(;;) {
    foreach(player in level.players) {
      if(player.team == team) {
        self showtoplayer(player);
        self enableplayeruse(player);
        continue;
      }

      self disableplayeruse(player);
      self hidefromplayer(player);
    }

    level waittill(#"joined_team");
  }
}

function _updatechopperseatplayerusable(useplayer) {
  self endon(#"death");

  for(;;) {
    foreach(player in level.players) {
      if(player == useplayer) {
        self showtoplayer(player);
        self enableplayeruse(player);
        continue;
      }

      self disableplayeruse(player);
      self hidefromplayer(player);
    }

    level waittill(#"joined_team");
  }
}

function playannouncerbattlechatter(team, soundname, suffix) {
  level endon(#"game_ended");
  faction = "ustl";
  soundalias = "dx_mpa_" + faction + "_" + soundname + "_" + suffix;

  if(soundexists(soundalias)) {
    foreach(player in level.players) {
      if(player.team == team) {
        player queuedialogforplayer(#"queue1", soundalias, soundname, 2);
      }
    }
  }
}

function votimeendingsoon() {
  level endon(#"game_ended");
  level waittill(#"match_ending_very_soon");
  playannouncerbattlechatter(game["attackers"], "extract_littlebird_leaving_soon_a_friendly", 10);
}

function commander_play_sound_func(alias, notification, stoppable) {
  foreach(player in self.infil.players) {
    self playsoundtoplayer(alias, player);
  }
}

function script_model_exfil_anims() {}