/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\emp_drone.gsc
************************************************/

#using scripts\mp\killstreaks\killstreakdeploy.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_tracking;
#using scripts\killstreaks\killstreak_shared;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\emp_debuff;
#using scripts\mp\hostmigration;
#using scripts\mp\utility\damage_utility;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\player_utility;

#namespace emp_drone;

function init() {
  if(utility::issharedfuncdefined(#"emp_drone", #"init")) {
    [[utility::getsharedfunc(#"emp_drone", #"init")]]();
  }
}

function empdrone_beginsuper() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_a2af9a96a6611aca");
  self endon(#"recondroneunset");

  if(!vehicle_tracking::reserve_vehicle()) {
    return false;
  }

  thread empdrone_superusethink();
  return true;
}

function empdrone_superusethink() {
  streakinfo = killstreak_utility::createstreakinfo("emp_drone", self);
  result = empdrone_tryuse(streakinfo);

  if(!result) {
    vehicle_tracking::function_4f76f5b4541acef1();
  }

  wait 0.05;

  if(result) {
    if(utility::issharedfuncdefined(#"supers", #"superusefinished")) {
      [[utility::getsharedfunc(#"supers", #"superusefinished")]]();
    }

    battlechatter_mp::function_f3ffc3fa6aa3a992();
    return;
  }

  if(utility::issharedfuncdefined(#"supers", #"superusefinished")) {
    [[utility::getsharedfunc(#"supers", #"superusefinished")]](1);
  }
}

function empdrone_tryuse(streakinfo) {
  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return false;
    }
  }

  deployresult = killstreakdeploy::streakdeploy_doweapontabletdeploy(streakinfo, &empdrone_weapongiven);

  if(!deployresult) {
    return false;
  }

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      return false;
    }
  }

  thread empdrone_rundrone(streakinfo);
  return true;
}

function empdrone_equipment_wrapper(ref, slot, objweapon) {
  if(utility::issharedfuncdefined(#"equipment", #"takeequipment")) {
    self[[utility::getsharedfunc(#"equipment", #"takeequipment")]](slot);
  }

  streakinfo = killstreak_utility::createstreakinfo("emp_drone", self);
  used = empdrone_tryuse(streakinfo);

  if(!used) {
    if(utility::issharedfuncdefined(#"equipment", #"giveequipment")) {
      self[[utility::getsharedfunc(#"equipment", #"giveequipment")]]("equip_empdrone", slot);
    }
  }
}

function empdrone_weapongiven(streakinfo) {
  return true;
}

function empdrone_rundrone(streakinfo) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self disablephysicaldepthoffieldscripting();
  val::set("empDrone", "fire", 0);
  val::set("empDrone", "melee", 0);
  val::set("empDrone", "weapon_switch", 0);
  val::set("empDrone", "usability", 0);
  val::set("empDrone", "gesture", 0);
  drone = empdrone_createdrone(streakinfo);
  drone.iscontrolled = 1;
  drone.usedcount = 0;
  drone.superid = level.superglobals.staticsuperdata["super_emp_drone"].id;
  self controlslinkTo(drone);
  self cameralinkTo(drone, "tag_origin");
  self setplayerangles(drone.angles);
  self painvisionoff();
  killstreak_shared::killstreak_savenvgstate();
  self setclientomnvar("ui_emp_drone_overlay", 1);
}

function empdrone_createdrone(streakinfo) {
  startposstruct = empdrone_findstartposition();
  forwardangles = vectortoangles(startposstruct.targetpos - startposstruct.startpos);
  vehicle_tracking::function_4f76f5b4541acef1();
  spawndata = spawnStruct();
  spawndata.origin = startposstruct.startpos;
  spawndata.angles = forwardangles;
  spawndata.modelname = "veh8_ind_air_bombing_drone";
  spawndata.vehicletype = "rcplane_physics_mp";
  spawndata.targetname = "rcplane";
  faildata = spawnStruct();
  drone = vehicle_tracking::spawn_vehicle(spawndata, faildata);

  if(!isDefined(drone)) {
    thread utility::error("<dev string:x24>");

    return;
  }

  drone setotherent(self);
  drone setentityowner(self);
  drone.owner = self;
  drone.ownerid = self getentitynumber();
  drone.team = self.team;
  drone.streakinfo = streakinfo;
  drone setCanDamage(1);

  if(utility::issharedfuncdefined(#"killstreak", #"killstreakmakevehicle")) {
    drone[[utility::getsharedfunc(#"killstreak", #"killstreakmakevehicle")]](streakinfo.streakname);
  }

  if(utility::issharedfuncdefined(#"killstreak", #"killstreaksetpremoddamagecallback")) {
    drone[[utility::getsharedfunc(#"killstreak", #"killstreaksetpremoddamagecallback")]](streakinfo.streakname);
  }

  if(utility::issharedfuncdefined(#"killstreak", #"killstreaksetpostmoddamagecallback")) {
    drone[[utility::getsharedfunc(#"killstreak", #"killstreaksetpostmoddamagecallback")]](streakinfo.streakname);
  }

  if(utility::issharedfuncdefined(#"killstreak", #"killstreaksetdeathcallback")) {
    drone[[utility::getsharedfunc(#"killstreak", #"killstreaksetdeathcallback")]](streakinfo.streakname, &empdrone_handledeathdamage);
  }

  vehicle_tracking::register_instance(drone, drone vehicle::get_ref());

  if(utility::issharedfuncdefined(#"killstreak", #"addtoactivekillstreaklist")) {
    drone[[utility::getsharedfunc(#"killstreak", #"addtoactivekillstreaklist")]](streakinfo.streakname, "Killstreak_Air", self, 0, 1, 25);
  }

  self notifyonplayercommand("emp_drone_detonate", "+attack");
  drone playLoopSound("iw8_rc_plane_engine");
  drone thread empdrone_timeoutthink();
  drone thread empdrone_collidethink();
  drone thread empdrone_watchearlyexit();
  drone thread empdrone_watchdetonate();
  drone emp_debuff::set_apply_emp_callback(&empdrone_empapplied);
  return drone;
}

function empdrone_findstartposition() {
  heightent = killstreak_utility::getkillstreakairstrikeheightent();
  heightoffset = (0, 0, 600);

  if(isDefined(heightent)) {
    heightz = heightent.origin[2] + -100;
    heightoffset = (0, 0, heightz);
  }

  forwardvector = anglesToForward(self.angles);
  aboveplayerpos = heightoffset + self.origin;
  startpos = aboveplayerpos - forwardvector * 4000;
  targetpos = aboveplayerpos;
  struct = spawnStruct();
  struct.startpos = startpos;
  struct.targetpos = targetpos;
  return struct;
}

function empdrone_timeoutthink() {
  level endon(#"game_ended");
  self.owner endon(#"disconnect");
  self endon(#"death");
  timeout = 20;

  while(timeout > 0) {
    self.owner setclientomnvar("ui_killstreak_countdown", gettime() + int(timeout * 1000));
    timeout -= 0.05;
    hostmigration::function_e4966571d4968fe9(0.05);
  }

  thread empdrone_destroy();
}

function empdrone_collidethink() {
  level endon(#"game_ended");
  self.owner endon(#"disconnect");
  self endon(#"death");
  self vehphys_enablecollisioncallback(1);
  self waittill(#"collision", body0, body1, flag0, flag1, position, normal, impulse, ent);
  thread empdrone_explode();
}

function empdrone_watchdetonate() {
  level endon(#"game_ended");
  self.owner endon(#"disconnect");
  self endon(#"death");
  self endon(#"hash_a0f34af65eaa67cc");
  self.owner waittill(#"emp_drone_detonate");
  thread empdrone_explode();
}

function empdrone_watchearlyexit() {
  level endon(#"game_ended");
  self.owner endon(#"disconnect");
  self endon(#"death");
  self endon(#"hash_a0f34af65eaa67cc");

  if(utility::issharedfuncdefined(#"killstreak", #"allowridekillstreakplayerexit")) {
    self thread[[utility::getsharedfunc(#"killstreak", #"allowridekillstreakplayerexit")]]("death");
  }

  self waittill(#"hash_8b2bd9da0e884a07");
  self setotherent(undefined);
  self setentityowner(undefined);
  thread empdrone_exit();
}

function empdrone_handledeathdamage(data) {
  attacker = data.attacker;
  empdrone_givepointsfordeath(attacker);
  empdrone_destroy();
}

function empdrone_explode() {
  self playSound("iw8_rc_plane_engine_exp");
  forward = anglesToForward(self.angles);
  playFX(level._effects["vfx/iw8_mp/perk/vfx_emp_drone_exp_fieldupgrades.vfx"], self.origin, forward);
  empdrone_explodeemp();
  empdrone_delete();
}

function empdrone_destroy() {
  self playSound("recondrone_damaged");
  forward = anglesToForward(self.angles);
  playFX(level._effects["vfx/iw8_mp/perk/vfx_emp_drone_airexp.vfx"], self.origin, forward);
  empdrone_delete();
}

function empdrone_exit() {
  self.owner empdrone_returnplayer(self);
}

function empdrone_delete() {
  self.owner empdrone_returnplayer(self);

  if(utility::issharedfuncdefined(#"dlog", #"hash_b3a02403c5fa01b2")) {
    self thread[[utility::getsharedfunc(#"dlog", #"hash_b3a02403c5fa01b2")]](self.owner, self.superid, self.usedcount, 0);
  }

  self stoploopsound("iw8_rc_plane_engine");
  vehicle_tracking::deregister_instance(self);
  vehicle_tracking::delete_vehicle(self);
}

function empdrone_returnplayer(drone) {
  if(!drone.iscontrolled) {
    return;
  }

  level callback::callback(#"killstreak_finish_use", {
    #streakinfo: drone.streakinfo
  });
  self painvisionon();
  killstreak_shared::killstreak_restorenvgstate();
  self controlsunlink();
  self cameraunlink(drone);
  empdrone_clearomnvars();
  val::reset_all("empDrone");
  drone stoploopsound("iw8_rc_plane_engine");
  self notifyonplayercommandremove("emp_drone_detonate", "+frag");
  drone.iscontrolled = undefined;
  drone.streakinfo notify(#"killstreak_finished_with_deploy_weapon");
  drone notify(#"hash_a0f34af65eaa67cc");
}

function empdrone_clearomnvars() {
  self setclientomnvar("ui_emp_drone_overlay", 0);
}

function empdrone_empapplied(data) {
  attacker = data.attacker;
  empdrone_givepointsfordeath(attacker);
  empdrone_destroy();
}

function empdrone_givepointsfordeath(attacker) {
  if(player_utility::playersareenemies(self.owner, attacker)) {
    if(utility::issharedfuncdefined(#"player", #"doscoreevent")) {
      attacker thread[[utility::getsharedfunc(#"player", #"doscoreevent")]]("destroyed_equipment");
    }
  }
}

function empdrone_explodeemp() {
  indirectweapon = makeweapon("emp_drone_non_player_mp");
  directhitweapon = makeweapon("emp_drone_non_player_direct_mp");
  ents = emp_debuff::empdebuff_get_emp_ents(self.origin, 768);

  foreach(ent in ents) {
    if(ent == self) {
      continue;
    }

    entowner = ent.owner;

    if(isDefined(entowner)) {
      if(entowner != self.owner && !player_utility::playersareenemies(self.owner, entowner)) {
        continue;
      }
    }

    distsqr = distancesquared(self.origin, ent.origin);
    weapon = distsqr > 4096 ? indirectweapon : directhitweapon;
    ent dodamage(1, self.origin, self.owner, self, "MOD_EXPLOSIVE", weapon);
    data = damage_utility::packdamagedata(self.owner, ent, 1, weapon, "MOD_EXPLOSIVE", self, self.origin);
    thread empdrone_applyemp(data);

    if(utility::issharedfuncdefined(#"pers", #"incpersstat")) {
      self.owner[[utility::getsharedfunc(#"pers", #"incpersstat")]]("empDroneHits", 1);
    }

    self.usedcount++;
  }

  playerweapon = makeweapon("emp_drone_player_mp");
  radiusdamage(self.origin, 64, 60, 1, self.owner, "MOD_EXPLOSIVE", playerweapon);
  players = getplayersinradius(self.origin, 768);

  foreach(player in players) {
    if(!player emp_debuff::can_be_empd()) {
      continue;
    }

    if(player != self.owner && !player_utility::playersareenemies(self.owner, player)) {
      continue;
    }

    player dodamage(1, self.origin, self.owner, self, "MOD_EXPLOSIVE", playerweapon);
    data = damage_utility::packdamagedata(self.owner, player, 1, playerweapon, "MOD_EXPLOSIVE", self, self.origin);
    thread empdrone_applyemp(data);
  }
}

function empdrone_applyemp(data) {
  emp_debuff::apply_emp_struct(data);
  duration = 8;

  if(isPlayer(data.victim)) {
    if(data.victim != self.owner && isDefined(data.victim.perks["specialty_emp_resist"])) {
      duration = data.victim.var_a28afc32eacfeb65 ?? 2;

      if(utility::issharedfuncdefined(#"damage", #"updatedamagefeedback")) {
        self.owner[[utility::getsharedfunc(#"damage", #"updatedamagefeedback")]]("hittacresist");
      }
    }

    if(utility::issharedfuncdefined(#"hash_c7e424223cd6227b", #"hash_9ae5cd9ee10c9315")) {
      [[utility::getsharedfunc(#"hash_c7e424223cd6227b", #"hash_9ae5cd9ee10c9315")]](data.attacker, data.victim, data.objweapon.basename);
    }
  }

  empdrone_empendearly(data, duration);

  if(isDefined(data.victim)) {
    data.victim emp_debuff::remove_emp();

    if(isDefined(data.attacker) && isPlayer(data.victim)) {
      if(utility::issharedfuncdefined(#"hash_c7e424223cd6227b", #"hash_db1c7a049ec90cb8")) {
        [[utility::getsharedfunc(#"hash_c7e424223cd6227b", #"hash_db1c7a049ec90cb8")]](data.attacker, data.victim, data.objweapon.basename);
      }
    }
  }
}

function empdrone_empendearly(data, duration) {
  data.victim endon(#"death_or_disconnect");
  level endon(#"game_ended");
  result = utility::waittill_notify_or_timeout_return("emp_cleared", duration);

  if(result != "emp_cleared") {
    data.empremoved = 1;
  }
}