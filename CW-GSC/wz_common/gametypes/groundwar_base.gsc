/**************************************************
 * Decompiled by Ate47 and Edited by SyndiShanX
 * Script: wz_common\gametypes\groundwar_base.gsc
**************************************************/

#using script_1304295570304027;
#using script_335d0650ed05d36d;
#using script_44b0b8420eabacad;
#using script_7a8059ca02b7b09e;
#using script_b9a55edd207e4ca;
#using scripts\core_common\callbacks_shared;
#using scripts\core_common\demo_shared;
#using scripts\core_common\exploder_shared;
#using scripts\core_common\gameobjects_shared;
#using scripts\core_common\globallogic\globallogic_audio;
#using scripts\core_common\hostmigration_shared;
#using scripts\core_common\item_supply_drop;
#using scripts\core_common\medals_shared;
#using scripts\core_common\player\player_stats;
#using scripts\core_common\popups_shared;
#using scripts\core_common\potm_shared;
#using scripts\core_common\sound_shared;
#using scripts\core_common\util_shared;
#using scripts\killstreaks\planemortar_shared;
#using scripts\mp_common\challenges;
#using scripts\mp_common\gametypes\globallogic;
#using scripts\mp_common\gametypes\globallogic_utils;
#using scripts\mp_common\gametypes\overtime;
#using scripts\mp_common\player\player_utils;
#using scripts\mp_common\util;

#namespace groundwar_base;

function event_handler[gametype_init] main(eventstruct) {
  namespace_2938acdc::init();
  spawning::function_c40af6fa();
  spawning::addsupportedspawnpointtype("base");
  level.onstartgametype = &onstartgametype;
  callback::on_spawned(&onspawnplayer);
  callback::on_game_playing(&function_3a7ee360);
  player::function_cf3aa03d(&onplayerkilled);
  level.ddbombmodel = [];
  level.var_3cf1b85 = "bombzone";
  level.var_cd008cab = &function_c5764b12;
  level.var_fd30a287 = &function_4d528908;
  gameobjects::register_allowed_gameobject(level.var_3cf1b85);
}

function onstartgametype() {
  setbombtimer("A", 0);
  setmatchflag("bomb_timer_a", 0);
  setbombtimer("B", 0);
  setmatchflag("bomb_timer_b", 0);
  level._effect[#"bombexplosion"] = #"explosions/fx_exp_bomb_demo_mp";
  bombzones = getEntArray(level.var_3cf1b85, "targetname");
  thread updategametypedvars();
  thread bombs();
}

function function_3a7ee360() {
  foreach(bombzone in level.bombzones) {
    if(!is_true(bombzone.var_a9ecfe20)) {
      setup_doors(bombzone);
    }
  }

  namespace_5c32f369::update_settings();

  if(namespace_5c32f369::function_dbba0e25()) {
    level.domflags = namespace_5c32f369::setup_capture_zones(&function_b4ab93bd);
  }
}

function function_c521ddc8(door, bombzone) {
  door waittill(#"broken", #"death");

  if(!bombzone.var_49957ef3) {
    bombzone.var_49957ef3 = 1;
    bombzone gameobjects::allow_use(#"group_enemy");
    bombzone.trigger setCursorHint("HINT_INTERACTIVE_PROMPT");
  }
}

function setup_doors(bombzone) {
  foreach(door in bombzone.doors) {
    door setCanDamage(1);
    thread function_c521ddc8(door, bombzone);
  }
}

function onspawnplayer() {
  self.isplanting = 0;
  self.isdefusing = 0;
  self.isbombcarrier = 0;
}

function onplayerkilled(einflictor, attacker, idamage, smeansofdeath, weapon, vdir, shitloc, psoffsettime, deathanimduration) {
  bombzone = undefined;

  for(index = 0; index < level.bombzones.size; index++) {
    if(!isDefined(level.bombzones[index].bombexploded) || !level.bombzones[index].bombexploded) {
      dist = distance2dsquared(self.origin, level.bombzones[index].curorigin);

      if(dist < level.defaultoffenseradiussq) {
        bombzone = level.bombzones[index];
        break;
      }

      dist = distance2dsquared(psoffsettime.origin, level.bombzones[index].curorigin);

      if(dist < level.defaultoffenseradiussq) {
        inbombzone = 1;
        break;
      }
    }
  }

  if(isDefined(bombzone) && isPlayer(psoffsettime) && psoffsettime.pers[#"team"] != self.pers[#"team"]) {
    if(bombzone gameobjects::get_owner_team() != psoffsettime.team) {
      if(!isDefined(psoffsettime.var_c6ebcbd7)) {
        psoffsettime.var_c6ebcbd7 = 0;
      }

      psoffsettime.var_c6ebcbd7++;

      if(level.playeroffensivemax >= psoffsettime.var_c6ebcbd7) {
        psoffsettime medals::offenseglobalcount();
        psoffsettime thread challenges::killedbasedefender(bombzone.trigger);
      } else {
        psoffsettime iprintlnbold("<dev string:x38>");
      }

      return;
    }

    if(!isDefined(psoffsettime.var_80aeaf59)) {
      psoffsettime.var_80aeaf59 = 0;
    }

    psoffsettime.var_80aeaf59++;

    if(level.playerdefensivemax >= psoffsettime.var_80aeaf59) {
      if(isDefined(psoffsettime.pers[#"defends"])) {
        psoffsettime.pers[#"defends"]++;
        psoffsettime.defends = psoffsettime.pers[#"defends"];
      }

      psoffsettime medals::defenseglobalcount();
      psoffsettime thread challenges::killedbaseoffender(bombzone.trigger, deathanimduration, shitloc);
      return;
    }

    psoffsettime iprintlnbold("<dev string:x82>");
  }
}

function end_round(winningteam, var_c1e98979) {
  foreach(bombzone in level.bombzones) {
    bombzone gameobjects::set_visible(#"group_none");
  }

  thread globallogic::function_a3e3bd39(winningteam, var_c1e98979);
}

function updategametypedvars() {
  level.planttime = getgametypesetting(#"planttime");
  level.defusetime = getgametypesetting(#"defusetime");
  level.bombtimer = getgametypesetting(#"bombtimer");
  level.extratime = getgametypesetting(#"extratime");
  level.overtimetimelimit = getgametypesetting(#"overtimetimelimit");
  level.teamkillpenaltymultiplier = getgametypesetting(#"teamkillpenalty");
  level.teamkillscoremultiplier = getgametypesetting(#"teamkillscore");
  level.playereventslpm = getgametypesetting(#"maxplayereventsperminute");
  level.bombeventslpm = getgametypesetting(#"maxobjectiveeventsperminute");
  level.playeroffensivemax = getgametypesetting(#"maxplayeroffensive");
  level.playerdefensivemax = getgametypesetting(#"maxplayerdefensive");
}

function resetbombzone() {
  if(overtime::is_overtime_round()) {
    self gameobjects::set_owner_team(#"neutral");
    self gameobjects::allow_use(#"group_all");
  } else {
    self gameobjects::allow_use(#"group_enemy");
  }

  self gameobjects::set_use_time(level.planttime);
  self gameobjects::set_use_text(#"mp/planting_explosive");
  self gameobjects::set_use_hint_text(#"platform/hold_to_plant_explosives");
  self gameobjects::set_2d_icon(#"group_friendly", "waypoint_defend" + self.label);
  self gameobjects::set_3d_icon(#"group_friendly", "waypoint_defend" + self.label);
  self gameobjects::set_2d_icon(#"group_enemy", "waypoint_target" + self.label);
  self gameobjects::set_3d_icon(#"group_enemy", "waypoint_target" + self.label);
  self gameobjects::set_visible(#"group_all");
  self.useweapon = getweapon(#"briefcase_bomb");
}

function setupfordefusing() {
  self gameobjects::allow_use(#"group_friendly");
  self gameobjects::set_use_time(level.defusetime);
  self gameobjects::set_use_text(#"mp/defusing_explosive");
  self gameobjects::set_use_hint_text(#"platform/hold_to_defuse_explosives");
  self gameobjects::set_visible(#"group_all");
}

function bombs() {
  level.bombaplanted = 0;
  level.bombbplanted = 0;
  level.bombplanted = 0;
  level.bombzones = [];
  level.var_9fb20124 = [];
  bombzones = getEntArray(level.var_3cf1b85, "targetname");

  for(index = 0; index < bombzones.size; index++) {
    trigger = bombzones[index];
    scriptlabel = trigger.script_label;
    clipbrushes = getEntArray("bombzone_clip" + scriptlabel, "targetname");
    visuals = getEntArray(bombzones[index].target, "targetname");
    bombsiteteamowner = trigger.script_team;
    name = #"base" + scriptlabel;
    bombzone = gameobjects::create_use_object(bombsiteteamowner, trigger, visuals, (0, 0, 0), name, 1, 1);
    bombzone gameobjects::set_use_time(level.planttime);
    bombzone gameobjects::set_use_text(#"mp/planting_explosive");
    bombzone gameobjects::set_visible(#"group_all");

    if(scriptlabel == "_c") {
      level.var_9fb20124[trigger.script_team] = bombzone;
      bombzone.var_a9ecfe20 = 1;
      bombzone gameobjects::hide_waypoint();
    }

    bombzone.var_49957ef3 = 0;
    bombzone.trigger = trigger;
    bombzone.team = trigger.script_team;
    bombzone.label = scriptlabel;
    bombzone.index = index;
    bombzone.onbeginuse = &onbeginuse;
    bombzone.onenduse = &onenduse;
    bombzone.onuse = &onuseobject;
    bombzone.oncantuse = &oncantuse;
    bombzone.useweapon = getweapon(#"briefcase_bomb");
    bombzone.visuals[0].killcament = spawn("script_model", bombzone.visuals[0].origin + (0, 0, 128));

    if(isDefined(level.bomb_zone_fixup)) {
      [[level.bomb_zone_fixup]](bombzone);
    }

    for(i = 0; i < visuals.size; i++) {
      if(isDefined(visuals[i].script_exploder)) {
        bombzone.exploderindex = visuals[i].script_exploder;
        break;
      }
    }

    foreach(visual in bombzone.visuals) {
      visual.team = #"neutral";
    }

    level.bombzones[level.bombzones.size] = bombzone;
    defusetrig = getEnt(visuals[0].target, "targetname");
    bombzone.bombdefusetrig = defusetrig;
    assert(isDefined(bombzone.bombdefusetrig));
    bombzone.bombdefusetrig.origin += (0, 0, -10000);
    bombzone.bombdefusetrig.label = scriptlabel;
    doors = getEntArray(defusetrig.target, "targetname");
    bombzone.doors = doors;

    foreach(door in doors) {
      door setCanDamage(0);
      door.bombzone = bombzone;
    }

    team_mask = util::getteammask(game.attackers);
  }

  for(index = 0; index < level.bombzones.size; index++) {
    array = [];

    for(otherindex = 0; otherindex < level.bombzones.size; otherindex++) {
      if(otherindex != index) {
        array[array.size] = level.bombzones[otherindex];
      }
    }

    level.bombzones[index].otherbombzones = array;
  }
}

function setbomboverheatingafterweaponchange(useobject, overheated, heat) {
  self endon(#"death", #"disconnect", #"joined_team", #"joined_spectators");
  waitresult = self waittill(#"weapon_change");

  if(waitresult.weapon == useobject.useweapon) {
    self setweaponoverheating(overheated, heat, waitresult.weapon);
  }
}

function function_208ed5d5(team) {
  team = util::get_team_mapping(team);

  if(!level.teambased) {
    return true;
  }

  owner_team = self gameobjects::get_owner_team();

  if(owner_team == #"any") {
    return true;
  }

  if(owner_team == team) {
    return true;
  }

  return false;
}

function onbeginuse(player) {
  timeremaining = globallogic_utils::gettimeremaining();

  if(timeremaining <= int(level.planttime * 1000)) {
    globallogic_utils::pausetimer();
    level.haspausedtimer = 1;
  }

  if(self function_208ed5d5(player.pers[#"team"])) {
    player playSound(#"mpl_sd_bomb_defuse");
    player.isdefusing = 1;
    player thread setbomboverheatingafterweaponchange(self, 0, 0);
    bestdistance = 9000000;
    closestbomb = undefined;

    if(isDefined(level.ddbombmodel)) {
      keys = getarraykeys(level.ddbombmodel);

      for(bomblabel = 0; bomblabel < keys.size; bomblabel++) {
        bomb = level.ddbombmodel[keys[bomblabel]];

        if(!isDefined(bomb)) {
          continue;
        }

        dist = distancesquared(player.origin, bomb.origin);

        if(dist < bestdistance) {
          bestdistance = dist;
          closestbomb = bomb;
        }
      }

      assert(isDefined(closestbomb));
      player.defusing = closestbomb;
      closestbomb hide();
    }
  } else {
    player.isplanting = 1;
    player thread setbomboverheatingafterweaponchange(self, 0, 0);
  }

  player playSound(#"fly_bomb_raise_plr");
}

function onenduse(team, player, result) {
  if(!isDefined(player)) {
    return;
  }

  if(!level.bombaplanted && !level.bombbplanted) {
    globallogic_utils::resumetimer();
    level.haspausedtimer = 0;
  }

  player.isdefusing = 0;
  player.isplanting = 0;
  player notify(#"event_ended");

  if(self function_208ed5d5(player.pers[#"team"])) {
    if(isDefined(player.defusing) && !result) {
      player.defusing show();
    }
  }
}

function oncantuse(player) {
  player iprintlnbold(#"mp/cant_plant_without_bomb");
}

function onuseobject(player) {
  team = player.team;
  self updateeventsperminute();
  player updateeventsperminute();

  if(!self function_208ed5d5(team)) {
    self gameobjects::set_flags(1);
    level thread bombplanted(self, player);

    print("<dev string:xcc>" + self.label);

    player notify(#"bomb_planted");

    if(isDefined(player.pers[#"plants"])) {
      player.pers[#"plants"]++;
      player.plants = player.pers[#"plants"];
    }

    player.pers[#"objectives"]++;
    player.objectives = player.pers[#"objectives"];

    if(!isscoreboosting(player, self)) {
      demo::bookmark(#"event", gettime(), player);
      potm::bookmark(#"event", gettime(), player);
      player stats::function_bb7eedf0(#"plants", 1);
      player stats::function_dad108fa(#"plants_defuses", 1);
      player recordgameevent("plant");
      level thread telemetry::function_18135b72(#"callback_on_game_event", {
        #player: player, #eventtype: #"plant"});
    } else {
      player iprintlnbold("<dev string:xde>");
    }

    level thread popups::displayteammessagetoall(#"mp/explosives_planted_by", player);
    globallogic_audio::leader_dialog("bombPlanted");
    return;
  }

  self gameobjects::set_flags(0);
  player notify(#"bomb_defused");

  print("<dev string:x124>" + self.label);

  self thread bombdefused(player);
  self resetbombzone();

  if(isDefined(player.pers[#"defuses"])) {
    player.pers[#"defuses"]++;
    player.defuses = player.pers[#"defuses"];
  }

  player.pers[#"objectives"]++;
  player.objectives = player.pers[#"objectives"];

  if(!isscoreboosting(player, self)) {
    demo::bookmark(#"event", gettime(), player);
    player stats::function_bb7eedf0(#"defuses", 1);
    player stats::function_dad108fa(#"plants_defuses", 1);
    player recordgameevent("defuse");
    level thread telemetry::function_18135b72(#"callback_on_game_event", {
      #player: player, #eventtype: #"defuse"});
  } else {
    player iprintlnbold("<dev string:x136>");
  }

  level thread popups::displayteammessagetoall(#"mp/explosives_defused_by", player);
  globallogic_audio::leader_dialog("bombDefused");
}

function ondrop(player) {
  if(!level.bombplanted) {
    globallogic_audio::leader_dialog("bombFriendlyDropped", player.pers[#"team"]);

    if(isDefined(player)) {
      print("<dev string:x17d>");
    } else {
      print("<dev string:x17d>");
    }
  }

  player notify(#"event_ended");
  self gameobjects::set_3d_icon(#"group_friendly", "waypoint_bomb");
  sound::play_on_players(game.bomb_dropped_sound, game.attackers);
}

function onreset() {}

function bombreset(label, reason) {
  if(reason == "_a" || reason == "_c") {
    reason = "_a";
    level.bombaplanted = 0;
    setbombtimer("A", 0);
  } else {
    level.bombbplanted = 0;
    setbombtimer("B", 0);
  }

  setmatchflag("bomb_timer" + reason, 0);

  if(!level.bombaplanted && !level.bombbplanted) {
    globallogic_utils::resumetimer();
  }

  self.visuals[0] globallogic_utils::stoptickingsound();
}

function dropbombmodel(player, site) {
  trace = bulletTrace(player.origin + (0, 0, 20), player.origin - (0, 0, 2000), 0, player);
  tempangle = randomfloat(360);
  forward = (cos(tempangle), sin(tempangle), 0);
  forward = vectorNormalize(forward - vectorscale(trace[#"normal"], vectordot(forward, trace[#"normal"])));
  dropangles = vectortoangles(forward);

  if(isDefined(trace[#"surfacetype"]) && trace[#"surfacetype"] == "water") {
    phystrace = playerphysicstrace(player.origin + (0, 0, 20), player.origin - (0, 0, 2000));

    if(isDefined(phystrace)) {
      trace[#"position"] = phystrace;
    }
  }

  level.ddbombmodel[site] = spawn("script_model", trace[#"position"]);
  level.ddbombmodel[site].angles = dropangles;
  level.ddbombmodel[site] setModel(#"p7_mp_suitcase_bomb");
}

function bombplanted(destroyedobj, player) {
  level endon(#"game_ended");
  destroyedobj endon(#"bomb_defused");
  team = player.team;
  game.challenge[team][#"plantedbomb"] = 1;
  globallogic_utils::pausetimer();
  destroyedobj.bombplanted = 1;
  player setweaponoverheating(1, 100, destroyedobj.useweapon);
  player playbombplant();
  destroyedobj.visuals[0] thread globallogic_utils::playtickingsound("mpl_sab_ui_suitcasebomb_timer");
  destroyedobj.tickingobject = destroyedobj.visuals[0];
  label = destroyedobj.label;
  detonatetime = gettime() + int(level.bombtimer * 1000);
  updatebombtimers(label, detonatetime);
  destroyedobj.detonatetime = detonatetime;
  trace = bulletTrace(player.origin + (0, 0, 20), player.origin - (0, 0, 2000), 0, player);
  self dropbombmodel(player, destroyedobj.label);
  destroyedobj gameobjects::allow_use(#"group_none");
  destroyedobj gameobjects::set_visible(#"group_none");

  if(overtime::is_overtime_round()) {
    destroyedobj gameobjects::set_owner_team(util::getotherteam(player.team));
  }

  destroyedobj setupfordefusing();
  player.isbombcarrier = 0;
  game.challenge[team][#"plantedbomb"] = 1;
  destroyedobj waitlongdurationwithbombtimeupdate(label, level.bombtimer);
  destroyedobj bombreset(label, "bomb_exploded");

  if(level.gameended) {
    return;
  }

  destroyedobj.bombexploded = 1;
  explosionorigin = destroyedobj.curorigin;
  level.ddbombmodel[destroyedobj.label] delete();
  clips = getEntArray("bombzone_clip" + destroyedobj.label, "targetname");

  foreach(clip in clips) {
    clip delete();
  }

  if(isDefined(player)) {
    destroyedobj.visuals[0] radiusdamage(explosionorigin, 512, 200, 20, player, "MOD_EXPLOSIVE", getweapon(#"briefcase_bomb"));
    level thread popups::displayteammessagetoall(#"hash_74fa1e5aa0983f9", player);
  } else {
    destroyedobj.visuals[0] radiusdamage(explosionorigin, 512, 200, 20, undefined, "MOD_EXPLOSIVE", getweapon(#"briefcase_bomb"));
  }

  rot = randomfloat(360);
  explosioneffect = spawnfx(level._effect[#"bombexplosion"], explosionorigin + (0, 0, 50), (0, 0, 1), (cos(rot), sin(rot), 0));
  triggerfx(explosioneffect);
  thread sound::play_in_space("mpl_sd_exp_suitcase_bomb_main", explosionorigin);

  if(isDefined(destroyedobj.exploderindex)) {
    exploder::exploder(destroyedobj.exploderindex);
  }

  bombzonesleft = 0;

  for(index = 0; index < level.bombzones.size; index++) {
    if((!isDefined(level.bombzones[index].bombexploded) || !level.bombzones[index].bombexploded) && level.bombzones[index].team == destroyedobj.team) {
      bombzonesleft++;
    }
  }

  destroyedobj gameobjects::disable_object();

  if(bombzonesleft == 0) {
    globallogic_utils::pausetimer();
    level.haspausedtimer = 1;
    setgameendtime(0);
    wait 3;
    end_round(team, 1);
    return;
  }

  if(bombzonesleft == 1) {
    setup_doors(level.var_9fb20124[destroyedobj.team]);
    level.var_9fb20124[destroyedobj.team] gameobjects::show_waypoint();
  }
}

function waitlongdurationwithbombtimeupdate(whichbomb, duration) {
  if(duration == 0) {
    return;
  }

  assert(duration > 0);
  starttime = gettime();
  endtime = gettime() + int(duration * 1000);

  while(gettime() < endtime) {
    hostmigration::waittillhostmigrationstarts(float(endtime - gettime()) / 1000);

    while(isDefined(level.hostmigrationtimer)) {
      endtime += 250;
      updatebombtimers(whichbomb, endtime);
      wait 0.25;
    }
  }

  if(gettime() != endtime) {
    println("<dev string:x18d>" + gettime() + "<dev string:x1ad>" + endtime);
  }

  while(isDefined(level.hostmigrationtimer)) {
    endtime += 250;
    updatebombtimers(whichbomb, endtime);
    wait 0.25;
  }

  return gettime() - starttime;
}

function updatebombtimers(whichbomb, detonatetime) {
  if(whichbomb == "_a" || whichbomb == "_c") {
    whichbomb = "_a";
    level.bombaplanted = 1;
    setbombtimer("A", int(detonatetime));
  } else {
    level.bombbplanted = 1;
    setbombtimer("B", int(detonatetime));
  }

  setmatchflag("bomb_timer" + whichbomb, int(detonatetime));
}

function bombdefused(player) {
  self.tickingobject globallogic_utils::stoptickingsound();
  self gameobjects::allow_use(#"group_none");
  self gameobjects::set_visible(#"group_none");
  self.bombdefused = 1;
  self notify(#"bomb_defused");
  self.bombplanted = 0;
  self bombreset(self.label, "bomb_defused");
  player setweaponoverheating(1, 100, self.useweapon);
  player playbombdefuse();
}

function updateeventsperminute() {
  if(!isDefined(self.eventsperminute)) {
    self.numbombevents = 0;
    self.eventsperminute = 0;
  }

  self.numbombevents++;
  minutespassed = float(globallogic_utils::gettimepassed()) / 60000;

  if(isPlayer(self) && isDefined(self.timeplayed[#"total"])) {
    minutespassed = self.timeplayed[#"total"] / 60;
  }

  self.eventsperminute = self.numbombevents / minutespassed;

  if(self.eventsperminute > self.numbombevents) {
    self.eventsperminute = self.numbombevents;
  }
}

function isscoreboosting(player, flag) {
  if(!level.rankedmatch) {
    return false;
  }

  if(player.eventsperminute > level.playereventslpm) {
    return true;
  }

  if(flag.eventsperminute > level.bombeventslpm) {
    return true;
  }

  return false;
}

function function_c5764b12() {
  if(!isDefined(level.bombzones) || level.bombzones.size <= 0) {
    return;
  }

  level.baseorigin = [];
  basecount = [];

  foreach(bombzone in level.bombzones) {
    team = bombzone.team;

    if(!isDefined(level.baseorigin[team])) {
      level.baseorigin[team] = (0, 0, 0);
      basecount[team] = 0;
    }

    level.baseorigin[team] += bombzone.origin;
    basecount[team] += 1;
  }

  assert(level.baseorigin.size == basecount.size);

  foreach(team, origin in level.baseorigin) {
    level.baseorigin[team] = origin / basecount[team];
  }

  var_7ed8b321 = (0, 0, 0);

  foreach(team, origin in level.baseorigin) {
    var_7ed8b321 += origin;
  }

  var_7ed8b321 /= level.baseorigin.size;
  return var_7ed8b321;
}

function function_4d528908() {
  if(!isDefined(level.baseorigin) || level.baseorigin.size <= 1) {
    return;
  }

  keys = getarraykeys(level.baseorigin);
  direction = level.baseorigin[keys[0]] - level.baseorigin[keys[1]];
  angles = vectortoangles(vectorNormalize(direction));
  return angles[1] + 0;
}

function function_b4ab93bd(capturearea) {
  capturearea.onuse = &function_b8ddeed6;
  capturearea.onbeginuse = &function_cf31144e;
  capturearea.onuseupdate = &function_8643ae79;
  capturearea.onenduse = &function_65acf0d;
  capturearea.onupdateuserate = &function_b7965582;
  capturearea.ondecaycomplete = &function_1428c0d;
  capturearea.ontouchuse = &function_894b7236;
}

function function_b8ddeed6(sentient) {
  namespace_5c32f369::on_use(sentient);
}

function function_cf31144e(sentient) {
  namespace_5c32f369::on_begin_use(sentient);
}

function function_894b7236(sentient) {
  namespace_5c32f369::on_touch_use(sentient);
}

function function_8643ae79(var_98fb2758, progress, change) {
  namespace_5c32f369::on_use_update(var_98fb2758, progress, change);
}

function function_65acf0d(var_98fb2758, player, success) {
  if(success) {
    if(self.label == "_d") {
      function_7d1ea7e8();
    } else if(self.label == "_e") {
      air_strike(player);
    } else if(self.label == "_f") {}
  }

  namespace_5c32f369::on_end_use(var_98fb2758, player, success);
}

function function_b7965582() {
  namespace_5c32f369::function_bcaf6836();
}

function function_1428c0d() {
  namespace_5c32f369::on_decay_complete();
}

function function_7d1ea7e8() {
  level thread item_supply_drop::drop_supply_drop(self.origin, 1, 1, "vehicle_t8_mil_tank_wz_base_mg");
}

function air_strike(player) {
  locations = function_f8a7c512(player);
  player thread planemortar::doplanemortar(locations, player.team);
}

function function_f8a7c512(player) {
  locations = [];

  foreach(base in level.bombzones) {
    if(base.team != player.team) {
      locationinfo = spawnStruct();
      locationinfo.origin = base.origin + (-320, -600, 0);
      locationinfo.yaw = 0;
      locations[locations.size] = locationinfo;
      locationinfo = spawnStruct();
      locationinfo.origin = base.origin + (320, -600, 0);
      locationinfo.yaw = 0;
      locations[locations.size] = locationinfo;
    }
  }

  return locations;
}