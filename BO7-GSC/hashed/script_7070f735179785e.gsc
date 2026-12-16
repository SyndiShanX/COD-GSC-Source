/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7070f735179785e.gsc
*********************************************/

#using script_2b51dca51198db31;
#using script_5560f3066718e34c;
#using script_56e2519a4d33f9a2;
#using script_7b1e082b2533e255;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\emp_debuff;
#using scripts\mp\hostmigration;

#namespace emp_drone_targeted;

function init() {
  if(utility::issharedfuncdefined(#"hash_90ba2d14c68718c9", #"init")) {
    [[utility::getsharedfunc(#"hash_90ba2d14c68718c9", #"init")]]();
  }

  setdevdvarifuninitialized(@ "hash_9a501fd816a448b6", 0);
  setdevdvarifuninitialized(@ "hash_8bfee5c0dec14aca", 0);
}

function empdrone_beginsuper() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_a2af9a96a6611aca");
  self endon(#"recondroneunset");
  thread empdrone_superusethink();
  return true;
}

function empdrone_superusethink() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  streakinfo = killstreak_utility::createstreakinfo("emp_drone", self);
  result = empdrone_tryuse(streakinfo);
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

function empdrone_tryuse(streakinfo) {}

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
  if(utility::issharedfuncdefined(#"empdronetargeted", #"hash_bc456c37cf700436")) {
    self[[utility::getsharedfunc(#"empdronetargeted", #"hash_bc456c37cf700436")]](0, 0, undefined, 3);
  } else {
    return false;
  }

  return true;
}

function empdrone_createdrone(streakinfo, targetpos) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  posstruct = empdrone_calculatepositions(targetpos);
  drone = weapon_utility::_magicbullet(makeweapon("emp_drone_proj_mp"), posstruct.startpos, posstruct.targetpos, self);

  if(getdvarint(@ "hash_8bfee5c0dec14aca", 0) != 0) {
    sphere(drone.origin, 25, (0, 1, 0), 0, 2000);
  }

  drone setentityowner(self);
  drone.owner = self;
  drone.ownerid = self getentitynumber();
  drone.team = self.team;
  drone.streakinfo = streakinfo;
  drone.usedcount = 0;
  drone.superid = level.superglobals.staticsuperdata["super_emp_drone"].id;
  drone hidepart("j_propeller");
  playFXOnTag(utility::getfx("vfx/iw8/level/safehouse/vfx_safehouse_finale_drone_wingtip_red_lit.vfx"), drone, "tag_origin");
  playFXOnTag(utility::getfx("vfx/iw8/level/safehouse/vfx_safehouse_finale_drone_contrails.vfx"), drone, "tag_origin");
  playFXOnTag(utility::getfx("vfx/iw8/level/safehouse/vfx_safehouse_finale_drone_heat_dist.vfx"), drone, "tag_origin");
  playFXOnTag(utility::getfx("vfx/iw8_mp/killstreak/vfx_rc_plane_rotor.vfx"), drone, "j_propeller");

  if(utility::issharedfuncdefined(#"empdronetargeted", #"monitordamage")) {
    drone thread[[utility::getsharedfunc(#"empdronetargeted", #"monitordamage")]](25, "hitequip", &empdrone_handledeathdamage, undefined, 0);
  }

  if(utility::issharedfuncdefined(#"killstreak", #"addtoactivekillstreaklist")) {
    drone[[utility::getsharedfunc(#"killstreak", #"addtoactivekillstreaklist")]](streakinfo.streakname, "Killstreak_Air", self, 0, 1, 25);
  }

  drone playLoopSound("iw8_rc_plane_engine");
  drone thread empdrone_timeoutthink();
  drone thread empdrone_gameendedthink();
  drone thread empdrone_collidethink();

  if(getdvarint(@ "hash_9a501fd816a448b6", 0) == 0) {
    drone thread empdrone_divebombthink(posstruct);
  } else {
    drone thread empdrone_killstreaktargetthink(posstruct);
  }

  drone emp_debuff::set_apply_emp_callback(&empdrone_empapplied);
  self setplayerusingdrone(drone);
  return drone;
}

function empdrone_calculatepositions(targetpos) {
  heightent = killstreak_utility::getkillstreakairstrikeheightent();
  heightoffset = (0, 0, 1500);

  if(isDefined(heightent)) {
    heightz = heightent.origin[2] + -1500;
    heightoffset = (0, 0, heightz);
  }

  forwardvector = anglesToForward(self.angles);
  startpos = undefined;
  tracepassed = 0;
  angledelta = 0;
  safetyvalve = 0;

  while(true) {
    rotatedvector = rotatevector(forwardvector, (0, angledelta, 0));
    aboveplayerpos = heightoffset + targetpos;
    startpos = aboveplayerpos - rotatedvector * 4500;
    extraoffset = 1500 * (0, 0, 1);
    startpos += extraoffset;
    collisioncontents = physics_createcontents(["physicscontents_glass", "physicscontents_vehicleclip", "physicscontents_missileclip", "physicscontents_clipshot"]);
    tracepassed = trace::ray_trace_passed(startpos, aboveplayerpos, undefined, collisioncontents);
    safetyvalve++;

    if(tracepassed) {
      if(getdvarint(@ "hash_8bfee5c0dec14aca", 0) != 0) {
        line(startpos, aboveplayerpos, (0, 1, 0), 1, 0, 2000);
      }

      break;
    }

    if(getdvarint(@ "hash_8bfee5c0dec14aca", 0) != 0) {
      line(startpos, aboveplayerpos, (1, 0, 0), 1, 0, 2000);
    }

    if(safetyvalve >= 13) {
      break;
    }

    wait 0.05;
    angledelta += 55.3;
  }

  divebombpos = vectorNormalize(startpos - aboveplayerpos) * 1000 + aboveplayerpos;
  struct = spawnStruct();
  struct.startpos = startpos;
  struct.divebombpos = divebombpos;
  struct.targetpos = targetpos;
  return struct;
}

function empdrone_timeoutthink() {
  level endon(#"game_ended");
  self.owner endon(#"disconnect");
  self endon(#"death");
  currenttime = gettime() * 0.001;
  timeouttime = currenttime + 20;
  hostmigration::function_e4966571d4968fe9(timeouttime);
  thread empdrone_destroy();
}

function empdrone_gameendedthink() {
  self.owner endon(#"disconnect");
  self endon(#"death");
  level utility::waittill_any("game_ended", "prematch_cleanup");
  thread empdrone_destroy();
}

function empdrone_collidethink() {
  level endon(#"game_ended");
  self.owner endon(#"disconnect");
  self endon(#"death");
  self waittill(#"missile_stuck");

  if(getdvarint(@ "hash_8bfee5c0dec14aca", 0) != 0) {
    sphere(self.origin, 25, (1, 0, 0), 0, 2000);
  }

  thread empdrone_explode();
}

function empdrone_divebombthink(posstruct) {
  level endon(#"game_ended");
  self.owner endon(#"disconnect");
  self endon(#"death");
  self missile_settargetpos(posstruct.divebombpos);
  closeenough = 50;

  while(distancesquared(posstruct.divebombpos, self.origin) > closeenough * closeenough) {
    wait 0.05;
  }

  forwardvector = anglesToForward(self.angles);
  dist = distance(posstruct.targetpos, self.origin);
  forwardtarget = self.origin + forwardvector * dist;
  starttime = gettime();
  relativevalue = 0;

  while(true) {
    wait 0.05;
    relativevalue = (gettime() - starttime) / 1300;
    relativevalue = clamp(relativevalue, 0, 1);
    relativepoint = forwardtarget * (1 - relativevalue) + posstruct.targetpos * relativevalue;
    self missile_settargetpos(relativepoint);
  }
}

function empdrone_killstreaktargetthink(posstruct) {}

function empdrone_handledeathdamage(attacker, weapon, damagetype) {
  empdrone_givepointsfordeath(attacker);
  empdrone_destroy();
}

function empdrone_explode() {
  self playSound("iw8_rc_plane_engine_exp");
  forward = anglesToForward(self.angles);
  playFX(utility::getfx("vfx/iw8_mp/perk/vfx_emp_drone_exp_fieldupgrades.vfx"), self.origin, forward);
  empdrone_explodeemp();
  empdrone_delete();
}

function empdrone_destroy() {
  self playSound("recondrone_damaged");
  forward = anglesToForward(self.angles);
  playFX(utility::getfx("vfx/iw8_mp/perk/vfx_emp_drone_airexp.vfx"), self.origin, forward);
  empdrone_delete();
}

function empdrone_delete() {
  self stoploopsound("iw8_rc_plane_engine");

  if(utility::issharedfuncdefined(#"challenges", #"onfieldupgradeend")) {
    var_d688e00f6cfaa9e5 = {
      #value: self.usedcount, #var_5d07cd20f83ad137: #"super_emp_drone", #var_36b1322197cbf723: self, #var_119c1af3974f84a5: self.owner
    };
    self.owner[[utility::getsharedfunc(#"challenges", #"onfieldupgradeend")]](var_d688e00f6cfaa9e5);
  }

  if(utility::issharedfuncdefined(#"dlog", #"hash_b3a02403c5fa01b2")) {
    self thread[[utility::getsharedfunc(#"dlog", #"hash_b3a02403c5fa01b2")]](self.owner, self.superid, self.usedcount, 0);
  }

  self delete();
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
  indirectweapon = makeweapon(%"emp_drone_non_player_mp");
  directhitweapon = makeweapon(%"emp_drone_non_player_direct_mp");
  var_83ff18c667188546 = [];
  ents = emp_debuff::empdebuff_get_emp_ents(self.origin, 800);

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

    isvehicle = ent vehicle::is_vehicle();
    var_78c6554567835e9e = vehicle_occupancy::instance_is_registered(ent);

    if(isvehicle && var_78c6554567835e9e) {
      occupants = vehicle_occupancy::get_all_occupants(ent);

      foreach(occupant in occupants) {
        var_83ff18c667188546[var_83ff18c667188546.size] = occupant;
      }
    }

    distsqr = distancesquared(self.origin, ent.origin);
    weapon = distsqr > 6400 ? indirectweapon : directhitweapon;
    ent dodamage(1, self.origin, self.owner, self, "MOD_EXPLOSIVE", weapon);
    data = damage_utility::packdamagedata(self.owner, ent, 1, weapon, "MOD_EXPLOSIVE", self, self.origin);
    thread empdrone_applyemp(data);
  }

  playerweapon = makeweapon(%"emp_drone_player_mp");
  self radiusdamage(self.origin, 80, 120, 80, self.owner, "MOD_EXPLOSIVE", playerweapon);
  players = utility::playersinsphere(self.origin, 800);
  players = arraycombineunique(players, var_83ff18c667188546);

  foreach(player in players) {
    if(!isDefined(player)) {
      continue;
    }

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

  playersrumble = utility::playersinsphere(self.origin, 2000);
  playersrumble = arraycombineunique(playersrumble, var_83ff18c667188546);

  foreach(player in playersrumble) {
    if(!isDefined(player)) {
      continue;
    }

    if(player == self.owner) {
      continue;
    }

    player earthquakeforplayer(0.3, 1, self.origin, 2000);
    player playrumbleonpositionforclient("artillery_rumble_light", self.origin);
  }

  self.owner earthquakeforplayer(0.2, 1, self.owner.origin, 2000);
  self.owner playrumbleonpositionforclient("artillery_rumble_light", self.origin);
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

  if(utility::issharedfuncdefined(#"pers", #"incpersstat")) {
    self.owner[[utility::getsharedfunc(#"pers", #"incpersstat")]]("empDroneHits", 1);
  }

  if(utility::issharedfuncdefined(#"supers", #"hash_fc677b6b2e7fd6bf")) {
    self.owner[[utility::getsharedfunc(#"supers", #"hash_fc677b6b2e7fd6bf")]]("super_emp_drone");
  }

  self.usedcount++;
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