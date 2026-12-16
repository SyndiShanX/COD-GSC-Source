/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_12443be69148a4fa.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using script_2bf5529af94c9a0;
#using script_32cba61b15fa420b;
#using script_376710f138a3aae7;
#using scripts\mp\br\gametypes\br_gametype_dmz.gsc;
#using script_486c4bb8f592ed72;
#using script_4b675da9f6a1fd20;
#using script_4f9ce8d249a99f4a;
#using script_599653855a4317f1;
#using script_629fd7d4479d556d;
#using script_c0066ee0cb9ef55;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\ai_behavior;
#using scripts\mp\ai_mp_controller;
#using scripts\mp\ai_reinforcements;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\activity_manager;
#using scripts\mp\hostmigration;
#using scripts\mp\juggernaut;
#using scripts\mp\objidpoolmanager;

#namespace namespace_137eb3a00b0ea8c6;

function dmztask_getspawndata(data) {
  dmz_samsites::function_6b3684b9b9024ef1();
  activity_manager::function_f61a1f535aab4194(data, &function_1385063fb1129154, dmz_samsites::function_6285deb81a978f94());
}

function function_746bdfc760ec9b18() {
  return utility::getStructArray("<dev string:x24>", "<dev string:x30>");
}

function function_1385063fb1129154(activity, node) {
  task = dmz_task_utils::task_create(activity);
  task.funcs["onInit"] = &function_ca74c9ff038a8723;
  task.funcs["onTeamStart"] = &function_e8e7ef583fc5dd50;
  task.funcs["onTeamAssigned"] = &function_1c36fa7acb972364;
  task.ref = "dmz_destroy_sam";
  task.refindex = br_contract_manager::getquesttableindex(task.ref);
  task.samsite = node;

  if(!isDefined(level.var_5a36be3caa5e81da)) {
    level.var_5a36be3caa5e81da = 0;
  }

  task.assignmentname = "samMission" + level.var_5a36be3caa5e81da;
  level.var_5a36be3caa5e81da++;
  return task;
}

function function_ca74c9ff038a8723() {
  self.teams = [];
  self.samsite.task = self;
  self.curorigin = self.samsite.origin;
  self.offset3d = (0, 0, 100);
  gameobjects::requestid(1, 1, undefined, 1);
  objidpoolmanager::update_objective_icon(self.objidnum, "ui_map_icon_obj_bomb_collect");
  objidpoolmanager::update_objective_setbackground(self.objidnum, 4);

  namespace_7d364f5c25c0e483::function_da3c97d1c3fcb277("<dev string:x3b>", "<dev string:x4d>", undefined, "<dev string:x51>", undefined, undefined, self.activity.script_poi, self.samsite.origin);

  objective_setbackground(self.objidnum, 1);
  objective_addalltomask(self.objidnum);
  objective_hidefromplayersinmask(self.objidnum);
  var_5118d82026fd84f0 = randomintrange(level.var_47767e1cd725501c.var_9c3ddeda5e3e041c, level.var_47767e1cd725501c.var_40dee1f639a0389e + 1);
  thread function_154300f4bfb061b2(var_5118d82026fd84f0);
  self.initialized = 1;
  self notify(#"hash_60a7e621a0f9e841");
}

function function_e8e7ef583fc5dd50(teamname) {
  self endon(#"hash_4df484a967840e6");

  if(!self.initialized) {
    self waittill(#"hash_60a7e621a0f9e841");
  }
}

function function_1c36fa7acb972364(teamname) {
  self endon(#"hash_4df484a967840e6");

  if(!self.initialized) {
    self waittill(#"hash_60a7e621a0f9e841");
  }

  self.samsite thread function_7fce4aeb3d281ac();
  utility::callsharedfunc(#"OVERLORD", #"hash_399ec4a29126e3f5", #"hash_6a0ceebc3bbb421e", teamname, 5);
  thread function_c01220e3266a3b33(teamname);
  waitframe();
  dmz_task_utils::task_showsplashtoteam("dmz_destroy_sam_assigned", teamname);
  dmz_audio::function_32ff837bc21a4833(teamname, "dmz_activity_start", 1.5, "dmz_activity_start_classic");
}

function function_253bc25a74affa1a(teamname) {
  self notify(#"hash_4df484a967840e6");
  players = utility::playersinsphere(self.samsite.origin, level.var_47767e1cd725501c.var_65915160c9fd5254);

  foreach(player in players) {
    objidpoolmanager::function_b3b969f2930890eb(0, player);
  }

  dmz_task_utils::function_fc392c6e7813fcf1();
  wait 2.5;
  dmz_task_utils::task_ended(teamname);
}

function private function_154300f4bfb061b2(numagents) {
  self.numagents = 0;
  self.agents = [];

  for(i = 0; i < numagents; i++) {
    aitype = ai_mp_controller::function_b86341658788836c(undefined, undefined, undefined, "overwatch");
    var_89be919e21163e1c = randomfloatrange(144, 360);
    forward = anglesToForward(self.samsite.angles) * var_89be919e21163e1c;
    right = vectorcross((0, 0, 1), forward);
    facingangle = axistoangles(forward, right, (0, 0, 1));
    rotationangle = i / numagents * 360 + randomfloatrange(-30, 30) % 360;
    offset = rotatepointaroundvector((0, 0, 1), forward, rotationangle);
    origin = self.samsite.origin + offset;

    if(issubstr(aitype, "sniper") && isDefined(self.samsite.snipernodes) && self.samsite.snipernodes.size > 0) {
      node = utility::array_random(self.samsite.snipernodes);
      self.samsite.snipernodes = arrayremove(self.samsite.snipernodes, node);
      origin = node.origin;
      facingangle = node.angles;
    }

    agent = ai_mp_controller::ai_mp_requestspawnagent(aitype, origin, facingangle, "medium", "mission", "samInitialGuards", undefined, undefined, undefined, self.script_poi);

    if(isDefined(agent)) {
      self.agents[i] = agent;
      agent thread ai_behavior::behavior_GuardStationary(agent);
    }
  }

  if(isDefined(self.agents)) {
    foreach(agent in self.agents) {
      agent.assignment = self.assignmentname;
    }
  }

  self.numagents = self.agents.size;
}

function private function_aa455168130d5589(time) {
  level endon(#"game_ended");
  self.task endon(#"hash_b34b1493e2094a8f");
  self endon(#"bomb_defused");
  self.plantedbomb thread playtickingsound();
  starttime = gettime();
  self.timeremaining = level.var_47767e1cd725501c.explodetime;

  while(true) {
    currenttime = gettime();
    duration = (currenttime - starttime) / 1000;
    var_e1396214cc3beaa = 1 - duration / level.var_47767e1cd725501c.explodetime;
    progress = clamp(var_e1396214cc3beaa, 0, 1);
    objective_setprogress(self.task.objidnum, progress);
    self.timeremaining = level.var_47767e1cd725501c.explodetime - duration;

    if(var_e1396214cc3beaa <= 0) {
      self notify(#"bomb_exploded");
      break;
    }

    waitframe();
  }

  foreach(team in self.task.teams) {
    objective_hideprogressforteam(self.task.objidnum, team);
  }

  if(isDefined(self.plantedbomb)) {
    rot = randomfloat(360);
    effect = "samsite_bomb_explosion";
    explosionpos = self.plantedbomb.origin + (0, 0, 50);
    explosioneffect = spawnfx(level._effect[effect], explosionpos, (0, 0, 1), (cos(rot), sin(rot), 0));
    triggerfx(explosioneffect);
    physicsexplosionsphere(explosionpos, 200, 100, 3);
    playrumbleonposition("grenade_rumble", self.plantedbomb.origin);
    earthquake(0.75, 2, self.plantedbomb.origin, 2000);
    playsoundatpos(explosionpos, "exp_bombsite_lr");
    self.plantedbomb.useent delete();
    self.plantedbomb delete();
  }

  self radiusdamage(self.origin + (0, 0, 50), 2750, 500, 10, self, "MOD_EXPLOSIVE", "bomb_site_mp");
  wait 0.1;
  self.health = 0;
  self setscriptablepartstate("base", "destroyed");
  utility::play_loopsound_in_space("dst_mil_sam_site_fire_lp", self.origin);

  foreach(missile in [self.missile1, self.missile2, self.missile3]) {
    if(isDefined(missile) && !missile.launched) {
      if(isDefined(level._effect["c4_explosion_convoy"])) {
        playFX(level._effect["c4_explosion_convoy"], missile.origin);
      }

      missile delete();
      waitframe();
    }
  }

  if(isDefined(self.soundent)) {
    self.soundent delete();
  }

  if(isDefined(self.useent)) {
    self.useent delete();
  }

  team = self.plantplayer.team;

  if(isDefined(team)) {
    utility::callsharedfunc(#"OVERLORD", #"hash_399ec4a29126e3f5", #"hash_2369efbf4bdf774d", team, 1.5);
    self.task dmz_task_utils::task_showsplashtoteam("dmz_destroy_sam_exploded", team);
    dmz_audio::function_32ff837bc21a4833(team, "dmz_activity_win", 1.5);
  }

  self.task dmz_task_utils::function_e533421ccebd7d79(team, level.var_47767e1cd725501c.explodereward);
  self.task thread function_253bc25a74affa1a(team);
  waitframe();
  self.task.destroyedsamsite = spawn("script_model", self.origin);
  self.task.destroyedsamsite.angles = self.angles;
  self.task.destroyedsamsite setModel("military_samsite_01_damaged_rig_skeleton_mp");
  self.task.destroyedsamsite setscriptablepartstate("base", "destroyed");
  self notify(#"hash_9edac5359cc3e456", self.plantplayer);
  wait 10;
  self delete();
}

function private function_7fce4aeb3d281ac() {
  self.useent = spawn("script_model", self.origin + rotatevector((0, 0, 20), self.angles));
  self.useent setModel("tag_origin");
  self.useent setHintString(&"mp_dmz_missions/dmz_destroy_sam_samsite_plant_hint");
  self.useent sethinticon("hud_icon_c4_plant");
  self.useent sethintdisplayrange(512);
  self.useent setuserange(level.var_47767e1cd725501c.plantrange);
  self.useent setCursorHint("HINT_BUTTON");
  self.useent sethintdisplayfov(65);
  self.useent sethintonobstruction("show");
  self.useent setuseholdduration("duration_short");

  while(true) {
    if(function_38ac84858447e416()) {
      break;
    }
  }

  utility::callsharedfunc(#"OVERLORD", #"hash_399ec4a29126e3f5", #"hash_622873c0cafa18ea", self.plantplayer.team);
  dmz_audio::function_32ff837bc21a4833(self.plantplayer.team, "dmz_activity_action", 0, "dmz_activity_action_classic");
  self setscriptablepartstate("base", "attacked");
  self.icon setscriptablepartstate("icon", "attacked");
  objective_setpinned(self.task.objidnum, 1);
  objective_position(self.task.objidnum, self.plantedbomb.origin + (0, 0, 50));
  objective_removeallfrommask(self.task.objidnum);
  objective_showtoplayersinmask(self.task.objidnum);
  self.plantedbomb.useent = spawn("script_model", self.plantedbomb.origin + rotatevector((0, 0, 20), self.plantedbomb.angles));
  self.plantedbomb.useent setModel("tag_origin");
  self.plantedbomb.useent setHintString(&"mp_dmz_missions/dmz_destroy_sam_samsite_defuse_hint");
  self.plantedbomb.useent sethinticon("hud_icon_c4_plant");
  self.plantedbomb.useent sethintdisplayrange(512);
  self.plantedbomb.useent setuserange(120);
  self.plantedbomb.useent setCursorHint("HINT_BUTTON");
  self.plantedbomb.useent sethintdisplayfov(65);
  self.plantedbomb.useent sethintonobstruction("show");
  self.plantedbomb.useent setuseholdduration("duration_short");
  playersonteam = teams::getteamdata(self.plantplayer.team, "players");

  foreach(player in playersonteam) {
    self.plantedbomb.useent disableplayeruse(player);
  }

  thread function_aa455168130d5589(level.var_47767e1cd725501c.explodetime);
  thread function_36619bc368b76dc6();
  thread function_626be588b50611f();
  var_bd0c73bc205cd4ee = level.poi[self.script_poi]["players"];
  var_bd0c73bc205cd4ee = arrayremove(var_bd0c73bc205cd4ee, teams::getteamdata(self.task.teams[0], "players"));
  br_gametype_dmz::showdmzsplash("dmz_destroy_sam_invited", var_bd0c73bc205cd4ee);
  utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"hash_657c408688013c67", var_bd0c73bc205cd4ee, 2);

  foreach(taskagent in self.task.agents) {
    thread ai_behavior::behavior_combatRushOrigin(taskagent, self.plantedbomb.origin);
  }

  self.var_e46fb4d50cb219f3 = ai_reinforcements::function_d0a9530035c6dc35(self.plantedbomb.origin, level.var_47767e1cd725501c.reinforcementrange);

  if(self.var_e46fb4d50cb219f3.size < 5) {
    thread callreinforcements();
  }
}

function private function_36619bc368b76dc6() {
  level endon(#"game_ended");
  self.task endon(#"hash_b34b1493e2094a8f");
  self endon(#"bomb_exploded");

  while(true) {
    if(function_230b7bb4a3db4bef()) {
      break;
    }
  }

  self notify(#"bomb_defused");
  self.plantedbomb.useent delete();
  self.plantedbomb delete();
  self setscriptablepartstate("base", "healthy");
  self.icon setscriptablepartstate("icon", "healthy");
  defuseteam = self.defuseplayer.team;
  utility::callsharedfunc(#"OVERLORD", #"hash_399ec4a29126e3f5", #"hash_ce81d951452c7f46", defuseteam, 1.5);
  dmz_task_utils::task_showsplashtoteam("dmz_destroy_sam_defused_win", defuseteam);
  dmz_audio::function_32ff837bc21a4833(defuseteam, "dmz_activity_win", 1.5, "dmz_activity_win_classic");
  planterteam = self.plantplayer.team;
  utility::callsharedfunc(#"OVERLORD", #"hash_399ec4a29126e3f5", #"hash_f5094517f2db6b48", planterteam, 1.5);
  dmz_task_utils::task_showsplashtoteam("dmz_destroy_sam_defused_lose", planterteam);
  dmz_audio::function_32ff837bc21a4833(planterteam, "dmz_activity_lose", 1, "dmz_activity_lose_classic");
  self.task dmz_task_utils::function_e533421ccebd7d79(defuseteam, level.var_47767e1cd725501c.defusereward);
  self.task thread function_253bc25a74affa1a(undefined);
}

function private function_38ac84858447e416() {
  self.useent makeusable();
  self.useent disableplayeruseforallplayers();
  playersonteam = teams::getteamdata(self.task.teams[0], "players");

  foreach(player in playersonteam) {
    self.useent enableplayeruse(player);
  }

  self.useent waittill(#"trigger", player);
  self.useent makeunusable();

  if(self.planting) {
    return false;
  }

  self.planting = 1;
  bomb = function_183e57e00b1d1dd0(player);
  thread watchcancel(player);
  buttontime = 0;

  while(buttontime < level.var_47767e1cd725501c.planttime) {
    if(self.cancel || !isalive(player) || player.fauxdeath) {
      self.planting = 0;
      function_915debdf87f515ac(player, bomb);
      return false;
    }

    buttontime += level.framedurationseconds;
    waitframe();
  }

  function_915debdf87f515ac(player, bomb);
  bombent = spawn("script_model", player.origin);
  bombent setModel("offhand_2h_wm_briefcase_bomb_v0");
  bombent.visuals = [];
  bombent.visuals[0] = spawn("script_model", player.origin);
  bombent.visuals[0] setModel("tag_origin");
  bombent.curorigin = bombent.origin;
  bombent.offset3d = (0, 0, 15);
  bombent.safeorigin = bombent.origin;
  bombent.trigger = spawnStruct();
  bombent.objidnum = -1;
  bombent gameobjects::setdropped(undefined, undefined);
  self.plantedbomb = bombent;
  self.task.bombplanted = 1;
  self.plantplayer = player;
  self.task notify(#"bomb_planted");
  return true;
}

function private function_230b7bb4a3db4bef(player) {
  self.plantedbomb.useent makeusable();
  self.plantedbomb.useent enableplayeruseforallplayers();
  playersonteam = teams::getteamdata(self.task.teams[0], "players");

  foreach(player in playersonteam) {
    self.plantedbomb.useent disableplayeruse(player);
  }

  self.plantedbomb.useent waittill(#"trigger", player);
  self.plantedbomb.useent makeunusable();

  if(self.defusing) {
    return false;
  }

  if(self.timeremaining < level.var_47767e1cd725501c.defusetime) {
    return false;
  }

  utility::callsharedfunc(#"OVERLORD", #"hash_399ec4a29126e3f5", #"hash_5db24ab1bf367ecf", self.plantplayer.team);
  self.defusing = 1;
  self.plantedbomb hide();
  bomb = function_183e57e00b1d1dd0(player);
  thread watchcancel(player);
  buttontime = 0;

  while(buttontime < level.var_47767e1cd725501c.defusetime) {
    if(self.cancel || !isalive(player) || player.fauxdeath || self.timeremaining < level.var_47767e1cd725501c.defusetime - buttontime) {
      self.defusing = 0;
      function_915debdf87f515ac(player, bomb);
      self.plantedbomb show();
      return false;
    }

    buttontime += level.framedurationseconds;
    waitframe();
  }

  function_915debdf87f515ac(player, bomb);
  self.defuseplayer = player;
  self.task.bombdefused = 1;
  self.task notify(#"bomb_defused");
  return true;
}

function private function_626be588b50611f() {
  self.task endon(#"bomb_defused");
  self endon(#"bomb_exploded");
  objective_setplayintro(self.task.objidnum, 0);
  objective_removeallfrommask(self.task.objidnum);
  objective_showtoplayersinmask(self.task.objidnum);
  waitframe();
  objective_setplayintro(self.task.objidnum, 1);
  var_5301631975bd9fc6 = 0;

  while(true) {
    var_bd0c73bc205cd4ee = utility::playersinsphere(self.origin, level.var_47767e1cd725501c.var_65915160c9fd5254);
    objective_removeallfrommask(self.task.objidnum);

    foreach(player in var_bd0c73bc205cd4ee) {
      objective_addclienttomask(self.task.objidnum, player);
      objective_showprogressforclient(self.task.objidnum, player);
      objective_setpinnedprogressbartext("MP_DMZ_MISSIONS/DMZ_DESTROY_SAM_PROGRESS_TEXT", player);
      objective_setshowpinnedprogressbar(2, player);

      if(!var_5301631975bd9fc6) {
        if(player.team != self.plantplayer.team) {
          utility::callsharedfunc(#"OVERLORD", #"hash_399ec4a29126e3f5", #"hash_3fe691a4dd880769", self.plantplayer.team);
          var_5301631975bd9fc6 = 1;
        }
      }
    }

    objective_showtoplayersinmask(self.task.objidnum);
    wait 1;
  }
}

function private watchcancel(player) {
  self.task endon(#"bomb_planted");
  self.task endon(#"bomb_defused");
  player notifyonplayercommand("cancel", "+weapnext");
  self.cancel = 0;
  player waittill(#"cancel");
  self.cancel = 1;
  player notifyonplayercommandremove("cancel", "+weapnext");
}

function private function_183e57e00b1d1dd0(player) {
  player function_5531e6d8f26f905f(0);
  bomb = makeweapon("briefcase_bomb_mp");
  player inventory_utility::_giveweapon(bomb, undefined, undefined, 0);
  player setweaponammostock(bomb, 0);
  player setweaponammoclip(bomb, 0);
  player thread gameobjects::switchtouseweapon(bomb, 1);
  return bomb;
}

function private function_915debdf87f515ac(player, bomb) {
  lastweaponobj = player inventory::getlastweapon();

  if(player killstreak::isjuggernaut()) {
    lastweaponobj = juggernaut::jugg_getminigunweapon();
  } else if(!player hasweapon(lastweaponobj)) {
    lastweaponobj = player inventory::getfirstprimaryweapon();
  }

  player inventory_utility::domonitoredweaponswitch(lastweaponobj, 0, 0);
  player takeweapon(bomb);
  player function_5531e6d8f26f905f(1);
}

function private callreinforcements() {
  level endon(#"game_ended");
  self.task endon(#"hash_b34b1493e2094a8f");
  self endon(#"bomb_exploded");
  agents = undefined;

  while(!isDefined(agents)) {
    agents = ai_reinforcements::reinforce_requestreinforcements(5, self.origin, "medium", "mission", "samReinforcements", undefined, undefined, 1, self.script_poi);

    if(!isDefined(agents)) {
      wait 1;
    }
  }
}

function private function_5531e6d8f26f905f(isallowed) {
  val::set("sam_holding_bomb", "allow_movement", isallowed);
  val::set("sam_holding_bomb", "sprint", isallowed);
  val::set("sam_holding_bomb", "fire", isallowed);
  val::set("sam_holding_bomb", "reload", isallowed);
  val::set("sam_holding_bomb", "weapon_pickup", isallowed);
  val::set("sam_holding_bomb", "weapon_switch", isallowed);
  val::set("sam_holding_bomb", "allow_jump", isallowed);
  val::set("sam_holding_bomb", "gesture", isallowed);
  self function_60e112d2e106b00a();

  if(isallowed) {
    utility::waittill_any_timeout(0.8, "bomb_allow_offhands");
  }

  val::set("sam_holding_bomb", "melee", isallowed);
  val::set("sam_holding_bomb", "mantle", isallowed);
  val::set("sam_holding_bomb", "offhand_weapons", isallowed);

  if(isallowed) {
    val::reset_all("sam_holding_bomb");
    self function_7d73d6786e51ae1f();
  }
}

function playtickingsound() {
  self endon(#"death");
  self endon(#"stop_ticking");
  level endon(#"game_ended");
  time = level.var_47767e1cd725501c.explodetime;
  var_ddf41afe70f85e5a = 45;
  var_697a3208979429b4 = 10;
  var_9b34d24bd1edcf72 = 2;

  while(true) {
    if(time > var_ddf41afe70f85e5a) {
      sound::play_sound_on_entity("mp_iw9_dmz_sam_bomb_timer");
      time -= 1;
      wait 1;
    } else if(time > var_697a3208979429b4) {
      sound::play_sound_on_entity("mp_iw9_dmz_sam_bomb_timer_urgent");
      time -= 1;
      wait 1;
    } else if(time > var_9b34d24bd1edcf72) {
      sound::play_sound_on_entity("mp_iw9_dmz_sam_bomb_timer_finish_beep");
      time -= 0.5;
      wait 0.5;
    } else {
      sound::play_sound_on_entity("mp_iw9_dmz_sam_bomb_timer_last_second");
      time -= 0.25;
      wait 0.25;
    }

    hostmigration::waittillhostmigrationdone();
  }
}

function private function_c01220e3266a3b33(team) {
  self endon(#"hash_4df484a967840e6");
  var_5b6aaf11f8a8ef15 = 9000000;
  var_49ee60b444580537 = 90000;
  var_934391bb5ffe0db7 = 0;

  while(true) {
    players = teams::getteamdata(team, "players");
    mindistsq = 10000000000;

    foreach(player in players) {
      if(!player player::isreallyalive()) {
        continue;
      }

      distsq = distance2dsquared(self.samsite.origin, player.origin);

      if(mindistsq > distsq) {
        mindistsq = distsq;
      }
    }

    if(!var_934391bb5ffe0db7 && mindistsq < var_5b6aaf11f8a8ef15) {
      utility::callsharedfunc(#"OVERLORD", #"hash_399ec4a29126e3f5", #"hash_5af625d688360dd0", team);
      dmz_audio::function_32ff837bc21a4833(team, "dmz_activity_tension", 0, "dmz_activity_tension_classic");
      var_934391bb5ffe0db7 = 1;
    }

    if(mindistsq < var_49ee60b444580537) {
      utility::callsharedfunc(#"OVERLORD", #"hash_399ec4a29126e3f5", #"hash_3b7cd758c083c27e", team);
      dmz_audio::function_32ff837bc21a4833(team, "dmz_activity_tension", 0, "dmz_activity_tension_classic");
      return;
    }

    wait 1;
  }
}