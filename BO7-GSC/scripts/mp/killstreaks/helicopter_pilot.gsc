/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\helicopter_pilot.gsc
*******************************************************/

#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\hostmigration;
#using scripts\mp\hud_util;
#using scripts\mp\killstreaks\flares;
#using scripts\mp\killstreaks\helicopter;
#using scripts\mp\killstreaks\killstreaks;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\utility\debug;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\killstreak;
#using scripts\mp\utility\outline;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\team_utility;

#namespace helicopter_pilot;

function init() {
  assertmsg("<dev string:x24>");
  level.heli_pilot = [];
  level.helipilotsettings = [];
  level.helipilotsettings["heli_pilot"] = spawnStruct();
  level.helipilotsettings["heli_pilot"].timeout = 60;
  level.helipilotsettings["heli_pilot"].maxhealth = 2000;
  level.helipilotsettings["heli_pilot"].streakname = "heli_pilot";
  level.helipilotsettings["heli_pilot"].vehicleinfo = "heli_pilot_mp";
  level.helipilotsettings["heli_pilot"].modelbase = "vehicle_aas_72x_killstreak";
  level.helipilotsettings["heli_pilot"].teamsplash = "used_heli_pilot";
  helipilot_setairstartnodes();
  level.heli_pilot_mesh = game_utility::getlocaleent("heli_pilot_mesh");

  if(isDefined(level.heli_pilot_mesh)) {
    level.heli_pilot_mesh.origin += killstreak::gethelipilotmeshoffset();
  }

  config = spawnStruct();
  config.scorepopup = "destroyed_helo_pilot";
  config.vodestroyed = undefined;
  config.callout = "callout_destroyed_helo_pilot";
  config.samdamagescale = 0.09;
  config.enginevfxtag = "tag_engine_right";
  level.heliconfigs["heli_pilot"] = config;

  setdevdvarifuninitialized(@ "hash_9d27a693c0c7d81b", 60);
}

function tryusehelipilot(lifeid, streakname) {
  helipilottype = "heli_pilot";
  var_766d9694d6cd52f7 = 1;

  if(isDefined(self.underwater) && self.underwater) {
    return 0;
  } else if(exceededmaxhelipilots(self.team)) {
    self iprintlnbold(&"killstreaks/air_space_too_crowded");
    return 0;
  } else if(killstreak::currentactivevehiclecount() >= killstreak::maxvehiclesallowed() || level.fauxvehiclecount + var_766d9694d6cd52f7 >= killstreak::maxvehiclesallowed()) {
    self iprintlnbold(&"killstreaks/too_many_vehicles");
    return 0;
  }

  killstreak::incrementfauxvehiclecount();
  heli = createhelipilot(helipilottype);

  if(!isDefined(heli)) {
    killstreak::decrementfauxvehiclecount();
    return 0;
  }

  level.heli_pilot[self.team] = heli;
  result = starthelipilot(heli);

  if(!isDefined(result)) {
    result = 0;
  }

  return result;
}

function exceededmaxhelipilots(team) {
  if(game_utility::getgametype() == "dm") {
    if(isDefined(level.heli_pilot[team]) || isDefined(level.heli_pilot[team_utility::getotherteam(team)])) {
      return 1;
    } else {
      return 0;
    }

    return;
  }

  if(isDefined(level.heli_pilot[team])) {
    return 1;
  }

  return 0;
}

function watchhostmigrationfinishedinit(player) {
  player endon(#"disconnect");
  level endon(#"game_ended");
  self endon(#"death");

  for(;;) {
    level waittill(#"host_migration_end");
    player setclientomnvar("ui_heli_pilot", 1);
  }
}

function createhelipilot(helipilottype) {
  closeststartnode = helipilot_getcloseststartnode(self.origin);
  closestnode = helipilot_getlinkedstruct(closeststartnode);
  startang = vectortoangles(closestnode.origin - closeststartnode.origin);
  forward = anglesToForward(self.angles);
  targetpos = closestnode.origin + forward * -100;
  startpos = closeststartnode.origin;
  heli = spawnhelicopter(self, startpos, startang, level.helipilotsettings[helipilottype].vehicleinfo, level.helipilotsettings[helipilottype].modelbase);

  if(!isDefined(heli)) {
    return;
  }

  heli makevehiclesolidcapsule(18, -9, 18);
  heli killstreak::addtolittlebirdlist(heli getentitynumber());
  heli thread killstreak::removefromlittlebirdlistondeath(heli getentitynumber());
  heli.maxhealth = level.helipilotsettings[helipilottype].maxhealth;
  heli.speed = 40;
  heli.owner = self;
  heli setotherent(self);
  heli.team = self.team;
  heli.helitype = "littlebird";
  heli.helipilottype = "heli_pilot";
  heli setmaxpitchroll(45, 45);
  heli vehicle_setspeed(heli.speed, 40, 40);
  heli setyawspeed(120, 60);
  heli setneargoalnotifydist(32);
  heli sethoverparams(100, 100, 100);
  heli sentientpoolmanager::registersentient("Killstreak_Air", self);
  heli.targetpos = targetpos;
  heli.currentnode = closestnode;
  heli.attract_strength = 10000;
  heli.attract_range = 150;
  heli.attractor = missile_createattractorent(heli, heli.attract_strength, heli.attract_range);
  heli thread helicopter::heli_damage_monitor("heli_pilot");
  heli thread helipilot_lightfx();
  heli thread helipilot_watchtimeout();
  heli thread helipilot_watchownerloss();
  heli thread helipilot_watchroundend();
  heli thread helipilot_watchobjectivecam();
  heli thread helipilot_watchdeath();
  heli thread watchhostmigrationfinishedinit(self);
  heli.owner utility::trycall(level.matchdata_logkillstreakevent, level.helipilotsettings[heli.helipilottype].streakname, heli.targetpos);
  return heli;
}

function helipilot_lightfx() {
  playFXOnTag(level.chopper_fx["light"]["left"], self, "tag_light_nose");
  wait 0.05;
  playFXOnTag(level.chopper_fx["light"]["belly"], self, "tag_light_belly");
  wait 0.05;
  playFXOnTag(level.chopper_fx["light"]["tail"], self, "tag_light_tail1");
  wait 0.05;
  playFXOnTag(level.chopper_fx["light"]["tail"], self, "tag_light_tail2");
}

function starthelipilot(heli) {
  level endon(#"game_ended");
  heli endon(#"death");
  player::setusingremote(heli.helipilottype);

  if(level.forcethirdperson) {
    player::setthirdpersondof(0);
  }

  self.restoreangles = self.angles;
  heli thread flares::ks_setup_manual_flares(2, "+smoke", "ui_heli_pilot_flare_ammo", "ui_heli_pilot_warn");
  thread watchintrocleared(heli);
  player::_freezecontrols(1, undefined, "heliStartRide");
  result = killstreaks::initridekillstreak(heli.helipilottype);

  if(result != "success") {
    val::reset_all("ride_killstreak");
    heli notify(#"death");
    return false;
  }

  player::_freezecontrols(0, undefined, "heliStartRide");
  traceoffset = killstreak::gethelipilottraceoffset();
  tracestart = heli.currentnode.origin + killstreak::gethelipilotmeshoffset() + traceoffset;
  traceend = heli.currentnode.origin + killstreak::gethelipilotmeshoffset() - traceoffset;
  traceresult = trace::_bullet_trace(tracestart, traceend, 0, undefined, 0, 0, 1);

  if(!isDefined(traceresult["entity"])) {
    thread debug::drawsphere(traceresult["<dev string:x80>"] - killstreak::gethelipilotmeshoffset(), 32, 10000, (1, 0, 0));
    thread debug::drawsphere(heli.currentnode.origin, 16, 10000, (0, 1, 0));
    thread debug::drawline(tracestart - killstreak::gethelipilotmeshoffset(), traceend - killstreak::gethelipilotmeshoffset(), 10000, (0, 0, 1));

    assertmsg("<dev string:x89>");
  }

  targetorigin = traceresult["position"] - killstreak::gethelipilotmeshoffset() + (0, 0, 250);
  targetnode = spawn("script_origin", targetorigin);
  targetnode.targetname = "startHeliPilot";
  self remotecontrolvehicle(heli);
  heli thread heligotostartposition(targetnode);
  heli thread helipilot_watchads();
  level thread hud_util::teamplayercardsplash(level.helipilotsettings[heli.helipilottype].teamsplash, self);
  heli.killcament = spawn("script_origin", self getvieworigin());
  heli.killcament.targetname = "killCamStartHeliPilot";
  return true;
}

function heligotostartposition(targetnode) {
  self endon(#"death");
  level endon(#"game_ended");
  self remotecontrolvehicletarget(targetnode);
  self waittill(#"goal_reached");
  self remotecontrolvehicletargetoff();
  targetnode delete();
}

function watchintrocleared(heli) {
  self endon(#"disconnect");
  self endon(#"joined_team");
  self endon(#"joined_spectators");
  level endon(#"game_ended");
  heli endon(#"death");
  self waittill(#"intro_cleared");
  self setclientomnvar("ui_heli_pilot", 1);
  id = outline::outlineenableforplayer(self, self, "outline_nodepth_cyan", "killstreak");
  removeoutline(id, heli);

  foreach(player in level.participants) {
    if(!player::isreallyalive(player) || player.sessionstate != "playing") {
      continue;
    }

    if(player_utility::isenemy(player)) {
      if(!isDefined(player.perks["specialty_noplayertarget"])) {
        id = outline::outlineenableforplayer(player, self, "outline_nodepth_orange", "killstreak");
        player removeoutline(id, heli);
        continue;
      }

      player thread watchforperkremoval(heli);
    }
  }

  heli thread watchplayersspawning();
  thread watchearlyexit(heli);
}

function watchforperkremoval(heli) {
  self notify(#"hash_da61f576d9ef6941");
  self endon(#"hash_da61f576d9ef6941");
  self endon(#"death");
  self waittill(#"hash_b9a8730b3dd7e7c6");
  id = outline::outlineenableforplayer(self, heli.owner, "outline_nodepth_orange", "killstreak");
  removeoutline(id, heli);
}

function watchplayersspawning() {
  self endon(#"leaving");
  self endon(#"death");

  while(true) {
    level waittill(#"player_spawned", player);

    if(player.sessionstate == "playing" && self.owner player_utility::isenemy(player)) {
      player thread watchforperkremoval(self);
    }
  }
}

function removeoutline(id, heli) {
  thread heliremoveoutline(id, heli);
  thread playerremoveoutline(id, heli);
}

function heliremoveoutline(id, heli) {
  self notify(#"heliremoveoutline");
  self endon(#"heliremoveoutline");
  self endon(#"hash_9222ab424febba92");
  self endon(#"disconnect");
  level endon(#"game_ended");
  wait_array = ["leaving", "death"];
  heli utility::waittill_any_in_array_return_no_endon_death(wait_array);

  if(isDefined(self)) {
    outline::outlinedisable(id, self);
    self notify(#"hash_9222ab424febba92");
  }
}

function playerremoveoutline(id, heli) {
  self notify(#"playerremoveoutline");
  self endon(#"playerremoveoutline");
  self endon(#"hash_9222ab424febba92");
  self endon(#"disconnect");
  level endon(#"game_ended");
  wait_array = ["death"];
  utility::waittill_any_in_array_return_no_endon_death(wait_array);
  outline::outlinedisable(id, self);
  self notify(#"hash_9222ab424febba92");
}

function helipilot_watchdeath() {
  level endon(#"game_ended");
  self endon(#"gone");
  self waittill(#"death");

  if(isDefined(self.owner)) {
    self.owner helipilot_endride(self);
  }

  if(isDefined(self.killcament)) {
    self.killcament delete();
  }

  thread helicopter::lbonkilled();
}

function helipilot_watchobjectivecam() {
  level endon(#"game_ended");
  self endon(#"gone");
  self.owner endon(#"disconnect");
  self.owner endon(#"joined_team");
  self.owner endon(#"joined_spectators");
  level waittill(#"objective_cam");
  thread helicopter::lbonkilled();

  if(isDefined(self.owner)) {
    self.owner helipilot_endride(self);
  }
}

function helipilot_watchtimeout() {
  level endon(#"game_ended");
  self endon(#"death");
  self.owner endon(#"disconnect");
  self.owner endon(#"joined_team");
  self.owner endon(#"joined_spectators");
  timeout = level.helipilotsettings[self.helipilottype].timeout;

  timeout = getdvarfloat(@ "hash_9d27a693c0c7d81b");

  hostmigration::waitlongdurationwithhostmigrationpause(timeout);
  thread helipilot_leave();
}

function helipilot_watchownerloss() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"leaving");
  self.owner utility::waittill_any("disconnect", "joined_team", "joined_spectators");
  thread helipilot_leave();
}

function helipilot_watchroundend() {
  self endon(#"death");
  self endon(#"leaving");
  self.owner endon(#"disconnect");
  self.owner endon(#"joined_team");
  self.owner endon(#"joined_spectators");
  level utility::waittill_any("round_end_finished", "game_ended");
  thread helipilot_leave();
}

function helipilot_leave() {
  self endon(#"death");
  self notify(#"leaving");

  if(isDefined(self.owner)) {
    self.owner helipilot_endride(self);
  }

  targetpos = self.origin + (0, 0, 850);
  self vehicle_setspeed(140, 60);
  self setmaxpitchroll(45, 180);
  self setvehgoalpos(targetpos);
  self waittill(#"goal");
  targetpos += anglesToForward(self.angles) * 15000;
  endent = spawn("script_origin", targetpos);
  endent.targetname = "heliPilot_leave";

  if(isDefined(endent)) {
    self setlookatent(endent);
    endent thread wait_and_delete(3);
  }

  self setvehgoalpos(targetpos);
  self waittill(#"goal");
  self notify(#"gone");
  helicopter::removelittlebird();
}

function wait_and_delete(waittime) {
  self endon(#"death");
  level endon(#"game_ended");
  wait waittime;
  self delete();
}

function helipilot_endride(heli) {
  if(isDefined(heli)) {
    self setclientomnvar("ui_heli_pilot", 0);
    heli notify(#"end_remote");

    if(utility::isusingremote()) {
      player::clearusingremote();
    }

    if(level.forcethirdperson) {
      player::setthirdpersondof(1);
    }

    self remotecontrolvehicleoff(heli);
    self setplayerangles(self.restoreangles);
    thread helipilot_freezebuffer();
  }
}

function helipilot_freezebuffer() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  player::_freezecontrols(1, undefined, "heliEndRide");
  wait 0.5;
  player::_freezecontrols(0, undefined, "heliEndRide");
}

function helipilot_watchads() {
  self endon(#"leaving");
  self endon(#"death");
  level endon(#"game_ended");
  already_set = 0;

  while(true) {
    if(isDefined(self.owner)) {
      if(self.owner adsButtonPressed()) {
        if(!already_set) {
          self.owner setclientomnvar("ui_heli_pilot", 2);
          already_set = 1;
        }
      } else if(already_set) {
        self.owner setclientomnvar("ui_heli_pilot", 1);
        already_set = 0;
      }
    }

    wait 0.1;
  }
}

function helipilot_setairstartnodes() {
  level.air_start_nodes = utility::getStructArray("chopper_boss_path_start", "targetname");
}

function helipilot_getlinkedstruct(struct) {
  if(isDefined(struct.script_linkto)) {
    linknames = struct utility::get_links();

    for(i = 0; i < linknames.size; i++) {
      ent = utility::getStruct(linknames[i], "script_linkname");

      if(isDefined(ent)) {
        return ent;
      }
    }
  }
}

function helipilot_getcloseststartnode(pos) {
  closestnode = undefined;
  closestdistance = 999999;

  foreach(loc in level.air_start_nodes) {
    nodedistance = distance(loc.origin, pos);

    if(nodedistance < closestdistance) {
      closestnode = loc;
      closestdistance = nodedistance;
    }
  }

  return closestnode;
}

function watchearlyexit(heli) {
  level endon(#"game_ended");
  heli endon(#"death");
  self endon(#"leaving");
  heli thread killstreaks::allowridekillstreakplayerexit();
  heli waittill(#"hash_8b2bd9da0e884a07");
  heli thread helipilot_leave();
}