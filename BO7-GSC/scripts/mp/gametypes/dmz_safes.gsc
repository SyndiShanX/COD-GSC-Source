/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\dmz_safes.gsc
**********************************************/

#using scripts\mp\loot\common_item_database.gsc;
#using scripts\mp\loot\common_cache.gsc;
#using script_b7a9ce0a2282b79;
#using scripts\common\callbacks;
#using scripts\common\script;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\ai_behavior;
#using scripts\mp\ai_fortress;
#using scripts\mp\ai_mp_controller;
#using scripts\mp\ai_reinforcements;
#using scripts\mp\anim;
#using scripts\mp\flags;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\br_dmz_extract;
#using scripts\mp\gametypes\br_dmz_radiation;
#using scripts\mp\gametypes\br_gametype_dmz;
#using scripts\mp\gametypes\dmz_audio;
#using scripts\mp\gametypes\dmz_logging;
#using scripts\mp\hud_message;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\poi;
#using scripts\mp\utility\infilexfil;
#using scripts\mp\utility\inventory_utility;
#using scripts\mp\utility\player;
#using scripts\mp\utility\points;
#using scripts\mp\utility\teams;

#namespace dmz_safes;

function initsafes() {
  scriptable::scriptable_addusedcallbackbypart("safe", &function_b64bb003b8330715);
  script_model_anims();
  level.safeprops = spawnStruct();
  level.safeprops.enablesafes = getdvarint(@ "hash_6c64e4ed1b2661b0", 1);
  level.safeprops.var_af8aaff88ef89a1b = getdvarint(@ "hash_4ae9be8b66f04d02", 0);
  level.safeprops.var_6803a28acbb52a49 = getdvarint(@ "hash_20ad09d3184793f8", 2);
  level.safeprops.capturetime = getdvarint(@ "hash_40d76dd47f1ffbc5", 75);
  level.safeprops.captureradius = getdvarint(@ "hash_8fd341ad9e996d3a", 800);
  level.safeprops.revealradius = getdvarint(@ "hash_e5c47808565489f1", 24000);
  level.safeprops.revealradiussq = level.safeprops.revealradius * level.safeprops.revealradius;
  level.safeprops.revealmin = getdvarint(@ "hash_d0b1d795f6610eb5", 4);
  level.safeprops.revealmax = getdvarint(@ "hash_d0d4c195f687260b", 5);
  level.safeprops.hideicons = getdvarint(@ "hash_d8c8e09d145b3aa", 1);
  level.safeprops.enabledefenders = getdvarint(@ "hash_fe63eef908e3ebd7", 0);

  if(!level.safeprops.enablesafes) {
    return;
  }

  while(!(isDefined(level.struct_class_names) && isDefined(level.var_71a38c386291491e)) || function_7c7f41d3fd5028a5("everybody") <= 0) {
    waitframe();
  }

  flags::function_2f3408423ccc9b2e("radiation_initialized");
  safelocations = utility::getStructArray("dmz_safe", "script_noteworthy");
  validlocations = [];

  foreach(safelocation in safelocations) {
    fortress = ai_fortress::function_386da8b7d1afe346(safelocation.origin);

    if(!isDefined(fortress) && poi::poi_ispoiactive(safelocation.script_poi) && !br_dmz_radiation::radiation_isinradiation(safelocation.origin)) {
      if(!isDefined(validlocations[safelocation.script_poi])) {
        validlocations[safelocation.script_poi] = [];
      }

      validlocations[safelocation.script_poi][validlocations[safelocation.script_poi].size] = safelocation;
    }
  }

  level.safes = [];

  foreach(arr in validlocations) {
    numtospawn = min(randomintrange(level.safeprops.var_af8aaff88ef89a1b, level.safeprops.var_6803a28acbb52a49 + 1), arr.size);
    locs = utility::array_randomize(arr);

    for(nodeidx = 0; nodeidx < numtospawn; nodeidx++) {
      function_7bc9699baa708b2c(locs[nodeidx]);
    }
  }

  thread debug_safes();
}

function function_7bc9699baa708b2c(node, forcedlootid) {
  if(!isDefined(node)) {
    return;
  }

  dmz_logging::function_da3c97d1c3fcb277("<dev string:x24>", "<dev string:x35>", undefined, "<dev string:x41>", undefined, undefined, node.script_poi, node.origin);

  var_72911a7432604ae1 = "dmz_safe";

  if(isDefined(level.var_1d7793fe9e9bbaac)) {
    var_72911a7432604ae1 = [[level.var_1d7793fe9e9bbaac]](node);
  }

  safe = spawnscriptable(var_72911a7432604ae1, node.origin, node.angles);
  safe.var_5a4d5180ea13e4ed = 1;
  safe.curorigin = safe.origin;
  safe.offset3d = (0, 0, 15);
  safe gameobjects::requestid(1, 0, undefined, 1);
  objid = safe.objidnum;
  objidpoolmanager::update_objective_icon(objid, "ui_map_icon_safe");
  objidpoolmanager::update_objective_setbackground(objid, 1);
  objidpoolmanager::update_objective_setzoffset(objid, 15);
  objidpoolmanager::update_objective_position(objid, safe.origin + (0, 0, 15));
  objidpoolmanager::objective_pin_global(objid, 1);
  objidpoolmanager::function_586b631e7bbb592a(objid, 1);
  objidpoolmanager::objective_set_play_intro(objid, 0);

  if(level.safeprops.hideicons) {
    objidpoolmanager::function_eb808b97701a4793(objid);
  } else {
    objidpoolmanager::function_6dfdf7da8037a1ee(objid);
  }

  objidpoolmanager::function_daf59ee8ea2cb071(objid);
  safe.node = node;
  node.safe = safe;
  safe setscriptablepartstate("safe", "usable_not_open");

  if(isDefined(forcedlootid)) {
    items = getscriptablelootcachecontents(safe);
    common_cache::function_a09e7cf5bad99b64(safe, items);
    itembundlename = common_item_database::function_db2360bc1c33f6f9(forcedlootid);

    if(isDefined(itembundlename)) {
      common_cache::cache_additem(safe, itembundlename, 1);
    }

    safe.contents = utility::array_randomize(safe.contents);
  }

  dmz_logging::function_da3c97d1c3fcb277("<dev string:x4a>", "<dev string:x35>", undefined, "<dev string:x57>", undefined, undefined, node.script_poi, node.origin);

  safe.trigger = spawn("trigger_radius", safe.node.origin, 0, int(level.safeprops.captureradius), int(level.safeprops.captureradius));
  safe.trigger utility::trigger_off();
  safe.capturetime = level.safeprops.capturetime;
  safe.revealedteams = [];

  if(level.safeprops.enabledefenders) {
    safe function_2e1b492595a096dd(2);
  }

  safe thread function_7f2498e71b0e60fd(safe.trigger, level.safeprops.captureradius);
  level.safes[level.safes.size] = safe;
  safe.var_beed89fcc9e5e124 = &function_9cb5799511a36d6a;
  return safe;
}

function private function_9cb5799511a36d6a(container, player) {
  if(!(isDefined(container) && isDefined(player))) {
    return;
  }

  if(container getscriptableparthasstate("safe", "open_usable")) {
    container setscriptablepartstate("safe", "open_usable");
  }
}

function private function_31989a54ae845c73(teamname) {
  if(self.unlocked) {
    return;
  }

  self notify(#"hash_43cdb51b1dc1d25c");
  self.unlocked = 1;
}

function private function_b64bb003b8330715(instance, part, state, player, bautouse, usestring) {
  if(!isDefined(player.team)) {
    return;
  }

  if(isDefined(instance.overrideusecallback)) {
    self[[instance.overrideusecallback]](instance, part, state, player, bautouse, usestring);
    return;
  }

  if(!safe_canuse(player)) {
    player hud_message::showerrormessage(level.br_pickups.var_9d247aba85e39454);
    return;
  }

  if(state == "usable_not_open") {
    if(function_d252c42754bf9d99(instance, part, state, player)) {
      instance.teams = [player.team];
      instance.trigger utility::trigger_on();
      br_dmz_extract::function_83a0b4b45262d77c(player.team, "dmz_mission_safe_opening");
      dmz_audio::function_32ff837bc21a4833(player.team, "dmz_trap_drill", 0.5, "dmz_trap_drill_classic");
      objidpoolmanager::update_objective_state(instance.objidnum, "current");
      objidpoolmanager::objective_show_progress(instance.objidnum, 1);
      objidpoolmanager::objective_teammask_addtomask(instance.objidnum, player.team);
      instance thread function_e3c86bdf8c768930();
      wait 1;
      br_gametype_dmz::showdmzsplash("dmz_safe_defend_started", teams::getteamdata(player.team, "players"), instance.node.script_poi);
    } else {
      instance setscriptablepartstate(part, "usable_not_open");
    }

    return;
  }

  if(state == "open_usable") {
    if(instance getscriptableparthasstate("safe", "unusable")) {
      instance setscriptablepartstate("safe", "unusable");
    }

    if(!isDefined(instance.contents)) {
      script::demoforcesre("Removed br_lootcache function getContentsWithAdditionalUpgradeItems here.");
      items = getscriptablelootcachecontents(instance);
      var_332612eb2232603e = [];

      foreach(item in items) {
        itembundlename = common_item_database::function_ca9ca606e66b5911(item);
        var_332612eb2232603e[var_332612eb2232603e.size] = itembundlename;
      }

      instance.containertype = 4;
      common_cache::function_a09e7cf5bad99b64(instance, var_332612eb2232603e, 1);
      instance function_31989a54ae845c73(player.team);
    }

    common_cache::function_60ce579fa7d3b6da(instance, part, state, player, bautouse, usestring);
  }
}

function function_d252c42754bf9d99(safe, part, state, player) {
  safe setscriptablepartstate(part, "unusable");
  safe.successfuluse = 0;
  safe thread function_d369e14e462e6113(player);
  safe function_f2cbcef06349c1f6(player, part);
  return istrue(safe.successfuluse);
}

function private function_2e1b492595a096dd(var_1a81764900af82ee) {
  self.agents = [];
  aitype = ai_mp_controller::function_b86341658788836c(undefined, undefined, undefined, "short_range", undefined, 2);
  forwarddist = anglesToForward(self.angles) * 80;
  origin = getclosestpointonnavmesh(self.origin + forwarddist);
  agent = ai_mp_controller::ai_mp_requestspawnagent(aitype, origin, self.angles, "high", "mission", "safeInitialGuards", undefined, undefined, undefined, self.node.script_poi, 0, undefined, 1);

  if(isDefined(agent)) {
    self.agents[0] = agent;
    thread ai_behavior::behavior_GuardStationary(agent, 0);
  }

  for(i = 0; i < var_1a81764900af82ee; i++) {
    aitype = ai_mp_controller::function_b86341658788836c(undefined, undefined, undefined, "short_range");
    var_48897c2c41f79f8 = randomfloatrange(144, 360);
    forward = anglesToForward(self.angles) * var_48897c2c41f79f8;
    right = vectorcross((0, 0, 1), forward);
    facingangle = axistoangles(forward, right, (0, 0, 1));
    rotationangle = i / var_1a81764900af82ee * 360 + randomfloatrange(-30, 30) % 360;
    offset = rotatepointaroundvector((0, 0, 1), forward, rotationangle);
    origin = getclosestpointonnavmesh(self.origin + offset);
    agent = ai_mp_controller::ai_mp_requestspawnagent(aitype, origin, facingangle, "high", "mission", "safe", undefined, undefined, undefined, self.node.script_poi, 0, undefined, 0);

    if(isDefined(agent)) {
      self.agents[self.agents.size] = agent;
      thread ai_behavior::behavior_GuardStationary(agent);
    }
  }
}

function private function_e3c86bdf8c768930() {
  level endon(#"game_ended");
  self endon(#"hash_43cdb51b1dc1d25c");
  self.progress = 0;
  var_1eda12d2d7580054 = 0;
  var_34b5ad0f0ab2605f = undefined;
  intervalindex = 0;
  alertradius = 512;
  helicalled = 0;
  shownplayers = [];

  while(true) {
    if(isDefined(self.trigger) && !self.trigger.trigger_off) {
      if(!isDefined(var_34b5ad0f0ab2605f)) {
        var_34b5ad0f0ab2605f = [0, self.capturetime / 4, self.capturetime / 2, self.capturetime / 100 * 75];
      }

      if(self.nearbyplayers.size > 0) {
        self.progress = min(self.capturetime, self.progress + level.framedurationseconds);
      } else {
        self.progress = max(0, self.progress - level.framedurationseconds * 0.5);
      }

      progress = self.progress / self.capturetime;
      shownplayers = function_1cb2f2a03dcd9bbb(self.nearbyplayers, shownplayers, progress);
      objidpoolmanager::objective_set_progress(self.objidnum, progress);

      if(self.progress >= self.capturetime) {
        function_ad822ac4e07d48bd();

        if(isDefined(level.var_ad822ac4e07d48bd)) {
          self[[level.var_ad822ac4e07d48bd]]();
        }
      } else if(level.safeprops.enabledefenders && self.nearbyplayers.size > 0 && isDefined(var_34b5ad0f0ab2605f[intervalindex]) && self.progress >= var_34b5ad0f0ab2605f[intervalindex]) {
        intervalindex++;
        alertradius += 768;

        if(alertradius > 2816) {
          alertradius = 2816;
        }

        agents = ai_reinforcements::function_d0a9530035c6dc35(self.origin, alertradius, undefined, 3, undefined, 64, 128);

        if(isDefined(agents)) {
          self.agents = arraycombine(self.agents, agents);
          var_1eda12d2d7580054 += agents.size;
        }

        if(!helicalled && intervalindex == 1 && var_1eda12d2d7580054 < 4) {
          var_628b495e105b5020 = ai_reinforcements::reinforce_requestreinforcements(5, self.origin, "high", "mission", "safeReinforcements", undefined, undefined, 1, self.node.script_poi, "Helicopter", 32, 64);

          if(isDefined(var_628b495e105b5020) && var_628b495e105b5020.size > 0) {
            helicalled = 1;
            self.agents = arraycombine(self.agents, var_628b495e105b5020);
          }
        }
      } else if(self.nearbyplayers.size == 0 && intervalindex > 0) {
        intervalindex = 0;
        alertradius = 512;
      }
    }

    waitframe();
  }
}

function private function_1cb2f2a03dcd9bbb(nearbyplayers, shownplayers, progress) {
  allplayers = arraycombine(nearbyplayers, shownplayers);
  var_153d7595b0bea5fd = shownplayers;

  foreach(player in allplayers) {
    if(!isDefined(player)) {
      continue;
    }

    if(isDefined(player.team) && !arraycontains(self.teams, player.team)) {
      self.teams[self.teams.size] = player.team;
    }

    if(!arraycontains(shownplayers, player) && arraycontains(nearbyplayers, player)) {
      if(objidpoolmanager::function_72efeaceb614613a(self.objidnum, player, 1, 2, &"mp_dmz_missions/opening_safe")) {
        objidpoolmanager::objective_playermask_addshowplayer(self.objidnum, player);
        var_153d7595b0bea5fd[var_153d7595b0bea5fd.size] = player;
      }

      continue;
    }

    if(arraycontains(shownplayers, player) && !arraycontains(nearbyplayers, player)) {
      objidpoolmanager::function_6ac40386d1cd0d9a(self.objidnum, player);
      var_153d7595b0bea5fd = arrayremove(var_153d7595b0bea5fd, player);
    }
  }

  return var_153d7595b0bea5fd;
}

function private function_ad822ac4e07d48bd() {
  self.trigger delete();

  foreach(team in self.teams) {
    foreach(player in teams::getteamdata(team, "players")) {
      objidpoolmanager::objective_unpin_player(self.objidnum, player);
      objidpoolmanager::function_6ac40386d1cd0d9a(self.objidnum, player);

      if(!isDefined(player.var_24ec7841475d2d88)) {
        player.var_24ec7841475d2d88 = 0;
      }

      player.var_24ec7841475d2d88++;
      player points::doscoreevent(#"dmz_safe_opened");
    }

    br_gametype_dmz::showdmzsplash("dmz_safe_defend_unlocked", teams::getteamdata(team, "players"));
    br_dmz_extract::function_83a0b4b45262d77c(team, "dmz_mission_safe_unlocked");
    callback::callback("team_engaged_activity", {
      #poi: self.node.script_poi, #iscompletion: 1, #activityref: "safe", #team: team
    });
    dmz_audio::function_32ff837bc21a4833(team, "", 1.5);
  }

  self.opened = 1;
  gameobjects::releaseid();
  self setscriptablepartstate("safe", "opening");
}

function private function_7f2498e71b0e60fd(trigger, radius) {
  level endon(#"game_ended");
  self endon(#"hash_43cdb51b1dc1d25c");
  self.nearbyplayers = [];

  while(true) {
    trigger waittill(#"trigger", player);

    if(!isPlayer(player) || arraycontains(self.nearbyplayers, player)) {
      continue;
    }

    if(!arraycontains(self.teams, player.team)) {
      self.teams[self.teams.size] = player.team;
    }

    self.nearbyplayers[self.nearbyplayers.size] = player;
    thread function_200af3825af2d750(trigger, player, radius);
  }
}

function private function_200af3825af2d750(trigger, player, radius) {
  while(isalive(player) && isDefined(self.trigger) && distance(trigger.origin, player.origin) < radius * 1.2) {
    wait 0.2;
  }

  self.nearbyplayers = arrayremove(self.nearbyplayers, player);
}

#using_animtree("script_model");

function script_model_anims() {
  level.scr_animtree["safe_drill_player"] = #animtree;
  level.scr_anim["safe_drill_player"]["safedrill_enter"] = % iw9_dmz_safedrill_enter_sdr;
  level.scr_eventanim["safe_drill_player"]["safedrill_enter"] = % "safedrill_enter";
  level.scr_viewmodelanim["safe_drill_player"]["safedrill_enter"] = "iw9_dmz_safedrill_enter_sdr";
  level.scr_anim["safe_drill_player"]["safedrill_exit"] = % iw9_dmz_safedrill_exit_sdr;
  level.scr_eventanim["safe_drill_player"]["safedrill_exit"] = % "safedrill_exit";
  level.scr_viewmodelanim["safe_drill_player"]["safedrill_exit"] = "iw9_dmz_safedrill_exit_sdr";
}

function function_c0786622eaa1eac1(isallowed, key = "drilling") {
  if(!isallowed) {
    val::set(key, "allow_jump", 0);
    val::set(key, "gesture", 0);
    val::set(key, "melee", 0);
    val::set(key, "mantle", 0);
    val::set(key, "offhand_weapons", 0);
    val::set(key, "allow_movement", 0);
    val::set(key, "sprint", 0);
    val::set(key, "fire", 0);
    val::set(key, "reload", 0);
    val::set(key, "weapon_pickup", 0);
    val::set(key, "weapon_switch", 0);
    val::set(key, "offhand_weapons", 0);
    val::set(key, "execution_victim", 0);
    val::set(key, "vehicle_use", 0);
    val::set(key, "supers", 0);
    val::set(key, "allow_toggle_third_person", 0);
    self setclientomnvar("ui_br_inventory_disabled", 1);
    self function_60e112d2e106b00a();
    return;
  }

  val::reset_all(key);
  self setclientomnvar("ui_br_inventory_disabled", 0);
  self function_7d73d6786e51ae1f();
}

function function_f2cbcef06349c1f6(player, part) {
  player endon(#"death_or_disconnect");
  player endon(#"enter_live_ragdoll");
  player endon(#"hash_2dc4b343a3404ee3");
  player function_c0786622eaa1eac1(0);
  linkedparent = self.linkedparent;
  goalpos = self.origin + rotatevector((50.586, -6.262, 0), self.angles);
  forward = (0, 0, 0) - anglesToForward(self.angles);
  up = (0, 0, 1);
  right = vectorcross(forward, up);
  goalangles = axistoangles(forward, right, up);

  if(!isDefined(linkedparent)) {
    player.linktoent = player utility::spawn_tag_origin(player.origin, player.playerviewangles);
    player playerlinktodelta(player.linktoent, "tag_origin", 1, 0, 0, 30, 30, 0, 1);
    player setstance("stand");
    movetotime = 0.5;
    player.linktoent moveTo(goalpos, movetotime, 0.1, 0.1);
    player.linktoent rotateTo(goalangles, movetotime, 0.1, 0.1);
    player setstance("stand");
    var_a0892d74cbac4dc7 = gettime();
    player inventory_utility::givegunlessweapon();
    var_1cf22deb50656964 = gettime();
    var_ed2a546b70aa8095 = movetotime - (var_1cf22deb50656964 - var_a0892d74cbac4dc7) / 1000;
    waittime = max(0, var_ed2a546b70aa8095);
    wait waittime;
  } else {
    player setstance("stand");
    player inventory_utility::givegunlessweapon();
  }

  player setOrigin(goalpos);
  player setplayerangles(goalangles);
  player thread infilexfil::infil_player_rig_updated("safe_drill_player", player.origin, player.angles);
  player.player_rig showonlytoplayer(player);

  if(isDefined(linkedparent)) {
    player.player_rig linkTo(linkedparent);
  }

  self setscriptablepartstate(part, "unusable_intro_drilling");
  anim_mp::anim_player_solo(player, player.player_rig, "safedrill_enter");

  if(player::isreallyalive(player)) {
    anim_mp::anim_player_solo(player, player.player_rig, "safedrill_exit");
  }

  if(player::isreallyalive(player)) {
    player notify(#"interact_finished");
  }

  waitframe();

  if(level.gameended) {
    return;
  }

  if(isDefined(player)) {
    player notify(#"remove_rig");

    if(player::isreallyalive(player)) {
      player function_c0786622eaa1eac1(1);
    }
  }

  self.successfuluse = 1;
}

function function_d369e14e462e6113(player) {
  player endon(#"interact_finished");
  player utility::waittill_any("death_or_disconnect", "enter_live_ragdoll", "last_stand_enter");
  player notify(#"hash_2dc4b343a3404ee3");
  player stopanimscriptsceneevent();

  if(isDefined(player.linktoent)) {
    player unlink();
    player.linktoent delete();
    player.linktoent = undefined;
  }

  player notify(#"remove_rig");
  player function_c0786622eaa1eac1(1);
}

function function_e9840b595c7ed453(team, origin) {
  wait 4;
  poi = poi::function_c14b808f44505866(origin, 0, 0, 1);
  br_gametype_dmz::showdmzsplash("dmz_safes_revealed", teams::getteamdata(team, "players"), poi);
  sorted = sortbydistance(level.safes, origin);
  numrevealed = 0;
  var_56b03e68224b204f = namespace_947907a9df1b18c7::function_f27d28bab3135f68(team, 21);
  var_1538b34f610516cf = randomintrange(level.safeprops.revealmin, level.safeprops.revealmax + 1) + var_56b03e68224b204f;

  foreach(safe in sorted) {
    if(!safe.opened && !arraycontains(safe.revealedteams, team)) {
      objidpoolmanager::objective_teammask_addtomask(safe.objidnum, team);
      safe.revealedteams[safe.revealedteams.size] = team;
      numrevealed++;

      if(numrevealed >= var_1538b34f610516cf) {
        break;
      }
    }
  }
}

function private safe_canuse(player) {
  if(isDefined(player) && player.var_7d8f815745a82164) {
    return false;
  }

  return true;
}

function private debug_safes() {
  while(true) {
    if(getdvarint(@ "hash_c3c6da5323f1370f", 0)) {
      setDvar(@ "hash_c3c6da5323f1370f", 0);
      thread function_e9840b595c7ed453(level.players[0].team, level.players[0].origin);
    }

    waitframe();
  }
}

# /