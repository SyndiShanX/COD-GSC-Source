/*****************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\utility\entity.gsc
*****************************************/

#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;

#namespace entity;

function getaverageorigin(ent_array) {
  avg_origin = (0, 0, 0);

  if(!ent_array.size) {
    return;
  }

  foreach(ent in ent_array) {
    avg_origin += ent.origin;
  }

  avg_x = int(avg_origin[0] / ent_array.size);
  avg_y = int(avg_origin[1] / ent_array.size);
  avg_z = int(avg_origin[2] / ent_array.size);
  avg_origin = (avg_x, avg_y, avg_z);
  return avg_origin;
}

function touchingbadtrigger() {
  killtriggers = getEntArray("trigger_hurt", #classname);

  foreach(trigger in killtriggers) {
    if(self istouching(trigger)) {
      return true;
    }
  }

  radtriggers = getEntArray("radiation", #targetname);

  foreach(trigger in radtriggers) {
    if(self istouching(trigger)) {
      return true;
    }
  }

  return false;
}

function touchingoobtrigger() {
  if(self.allowedintrigger) {
    return false;
  }

  if(!isDefined(level.outofboundstriggers)) {
    return false;
  }

  foreach(trigger in level.outofboundstriggers) {
    if(self istouching(trigger)) {
      return true;
    }
  }

  return false;
}

function touchingballallowedtrigger() {
  if(!level.ballallowedtriggers.size) {
    return false;
  }

  self.allowedintrigger = 0;

  foreach(trigger in level.ballallowedtriggers) {
    if(self istouching(trigger)) {
      self.allowedintrigger = 1;
      return true;
    }
  }

  return false;
}

function touchingplayerallowedtrigger() {
  if(!level.playerallowedtriggers.size) {
    return false;
  }

  self.allowedintrigger = 0;

  foreach(trigger in level.playerallowedtriggers) {
    if(self istouching(trigger)) {
      self.allowedintrigger = 1;
      return true;
    }
  }

  return false;
}

function findisfacing(ent1, ent2, tolerance) {
  facingcosine = cos(tolerance);
  ent1forwardvector = anglesToForward(ent1.angles);
  var_a3a8446082e5c642 = ent2.origin - ent1.origin;
  ent1forwardvector *= (1, 1, 0);
  var_a3a8446082e5c642 *= (1, 1, 0);
  var_a3a8446082e5c642 = vectorNormalize(var_a3a8446082e5c642);
  ent1forwardvector = vectorNormalize(ent1forwardvector);
  targetcosine = vectordot(var_a3a8446082e5c642, ent1forwardvector);

  if(targetcosine >= facingcosine) {
    return 1;
  }

  return 0;
}

function isaiteamparticipant(ent) {
  if(isagent(ent) && ent.agent_teamparticipant == 1) {
    return true;
  }

  if(isbot(ent)) {
    return true;
  }

  return false;
}

function isteamparticipant(ent) {
  if(isaiteamparticipant(ent)) {
    return true;
  }

  if(isPlayer(ent)) {
    return true;
  }

  return false;
}

function isvalidteamtarget(attacker, victimteam, target) {
  return target.team == victimteam;
}

function isvalidffatarget(attacker, victimteam, target) {
  return true;
}

function getlinknamenodes() {
  array = [];

  if(isDefined(self.script_linkto)) {
    linknames = strtok(self.script_linkto, " ");

    for(i = 0; i < linknames.size; i++) {
      ent = getnode(linknames[i], #script_linkname);

      if(isDefined(ent)) {
        array[array.size] = ent;
      }
    }
  }

  return array;
}

function function_cd55d7a649cb9c44(origin, radius, desiredteam, excludeent) {
  return getentitiesinradius(origin, radius, desiredteam, excludeent, trace::create_character_contents());
}

function getentitiesinradius(origin, radius, desiredteam, excludeent, physicscontents) {
  if(radius <= 0) {
    return [];
  }

  excludearray = undefined;

  if(isDefined(excludeent)) {
    if(isarray(excludeent)) {
      excludearray = excludeent;
    } else {
      excludearray = [excludeent];
    }
  }

  results = physics_querypoint(origin, radius, physicscontents, excludearray, "physicsquery_all");
  filteredresults = [];

  if(!isDefined(desiredteam)) {
    foreach(result in results) {
      e = result["entity"];

      if(isDefined(e)) {
        filteredresults[filteredresults.size] = e;
      }
    }
  } else {
    foreach(result in results) {
      e = result["entity"];

      if(isDefined(e) && e.team == desiredteam) {
        filteredresults[filteredresults.size] = e;
      }
    }
  }

  if(getdvarint(@ "hash_9bb67ce9f0ab24e0", 0) > 0) {
    debugduration = 60;
    sphere(origin, radius, (1, 1, 1), 0, debugduration);

    foreach(entity in filteredresults) {
      sphere(entity.origin, 10, (1, 0, 0), 1, debugduration);
    }
  }

  return filteredresults;
}

function watchentitiesinradius(radiusrange, triggernotify, var_f206928b5d1ec403, checkvisibility, playersonly) {
  self endon(#"disconnect");
  self endon(#"end_entities_in_radius");
  level endon(#"game_ended");

  while(true) {
    if(!isDefined(self)) {
      return;
    }

    entitiesfound = undefined;

    if(playersonly) {
      entitiesfound = player_utility::script_getplayersinradius(self.origin, radiusrange);
    } else {
      entitiesfound = getentitiesinradius(self.origin, radiusrange);
    }

    if(entitiesfound.size > 0) {
      if(!checkvisibility) {
        self notify(triggernotify, entitiesfound);
      } else {
        entities = [];

        foreach(entityfound in entitiesfound) {
          sourceposition = self getorigin();
          targetposition = playersonly ? entityfound getEye() : entityfound.origin;
          raycastcontents = physics_createcontents(["physicscontents_vehicleclip", "physicscontents_item", "physicscontents_ainoshoot"]);
          var_79086acd34b2041d = physics_raycast(sourceposition, targetposition, raycastcontents, undefined, 0, "physicsquery_closest");

          if(var_79086acd34b2041d.size <= 0) {
            entities[entities.size] = entityfound;
          }
        }

        self notify(triggernotify, entities);
      }
    }

    wait var_f206928b5d1ec403;
  }
}

function cancelentitiesinradius() {
  self notify(#"end_entities_in_radius");
}

function placeequipmentfailed(weapon, showfx, position, angles) {
  assert(isDefined(showfx) && isDefined(position) || !isDefined(showfx) && !isDefined(position));
  self playlocalsound("scavenger_pack_pickup");

  if(showfx) {
    fxent = undefined;

    if(isDefined(angles)) {
      fxent = spawnfxforclient(utility::getfx("placeEquipmentFailed"), position, self, anglesToForward(angles), anglestoup(angles));
    } else {
      fxent = spawnfxforclient(utility::getfx("placeEquipmentFailed"), position, self);
    }

    triggerfx(fxent);
    thread placeequipmentfailedcleanup(fxent);
  }

  weaponobj = utility::function_64003742d8f5c781(weapon);

  switch (weaponobj.basenamehash) {
    case % "trip_mine_mp":
    case % "cryo_mine_mp":
    case % "trophy_mp":
    case % "deployable_cover_mp":
    case % "hash_6590ce21bf26fe93":
      if(isPlayer(self) && player::isreallyalive()) {
        self iprintlnbold("Placement Failed");
      }

      break;
  }
}

function placeequipmentfailedinit() {
  level._effect["placeEquipmentFailed"] = loadfxasset("vfx_iw7_requests_mp_generic_equip_explo");
}

function placeequipmentfailedcleanup(fxent) {
  wait 2;
  fxent delete();
}

function isspidergrenade(ent) {
  return istrue(ent.isspidergrenade);
}

function issupertrophy(ent) {
  entnum = ent getentitynumber();

  if(!isDefined(level.supertrophy)) {
    return false;
  }

  if(!isDefined(level.supertrophy.trophies)) {
    return false;
  }

  if(!isDefined(level.supertrophy.trophies[entnum])) {
    return false;
  }

  return level.supertrophy.trophies[entnum] == ent;
}

function ismicroturret(ent) {
  entnum = ent getentitynumber();

  if(!isDefined(level.microturrets)) {
    return false;
  }

  if(!isDefined(level.microturrets[entnum])) {
    return false;
  }

  return level.microturrets[entnum] == ent;
}

function ischoppergunner(ent) {
  if(!isDefined(ent.streakinfo)) {
    return 0;
  }

  if(!isDefined(ent.streakinfo.streakname)) {
    return 0;
  }

  ischopper = ent.streakinfo.streakname == "chopper_gunner";
  return ischopper;
}

function issupporthelo(ent) {
  if(!isDefined(ent.streakinfo)) {
    return 0;
  }

  if(!isDefined(ent.streakinfo.streakname)) {
    return 0;
  }

  ischopper = ent.streakinfo.streakname == "chopper_support";
  return ischopper;
}

function isclusterstrike(ent) {
  if(!isDefined(ent.streakinfo)) {
    return 0;
  }

  if(!isDefined(ent.streakinfo.streakname)) {
    return 0;
  }

  var_3b65f7f11c3d7cca = ent.streakinfo.streakname == "toma_strike";
  return var_3b65f7f11c3d7cca;
}

function isuav(ent) {
  if(!isDefined(ent.streakinfo)) {
    return false;
  }

  if(!isDefined(ent.streakinfo.streakname)) {
    return false;
  }

  if(ent.streakinfo.streakname == "uav" || ent.streakinfo.streakname == "counter_uav" || ent.streakinfo.streakname == "directional_uav") {
    return true;
  }

  return false;
}

function isgunship(ent) {
  if(!isDefined(ent.streakinfo)) {
    return 0;
  }

  if(!isDefined(ent.streakinfo.streakname)) {
    return 0;
  }

  var_1adc2b3dcb572828 = ent.streakinfo.streakname == "gunship";
  return var_1adc2b3dcb572828;
}

function isradardrone(ent) {
  if(!isDefined(ent.streakinfo)) {
    return 0;
  }

  if(!isDefined(ent.streakinfo.streakname)) {
    return 0;
  }

  isradar = ent.streakinfo.streakname == "radar_drone_escort" || ent.streakinfo.streakname == "radar_drone_recon" || ent.streakinfo.streakname == "recon_drone_dmz_mission";
  return isradar;
}

function isscramblerdrone(ent) {
  if(!isDefined(ent.streakinfo)) {
    return 0;
  }

  if(!isDefined(ent.streakinfo.streakname)) {
    return 0;
  }

  isscrambler = ent.streakinfo.streakname == "scrambler_drone_guard" || ent.streakinfo.streakname == "counter_uav";
  return isscrambler;
}

function isradarhelicopter(ent) {
  if(!isDefined(ent.streakinfo)) {
    return 0;
  }

  if(!isDefined(ent.streakinfo.streakname)) {
    return 0;
  }

  isradar = ent.streakinfo.streakname == "radar_drone_overwatch";
  return isradar;
}

function isassaultdrone(ent) {
  if(!isDefined(ent.streakinfo)) {
    return 0;
  }

  if(!isDefined(ent.streakinfo.streakname)) {
    return 0;
  }

  isradar = ent.streakinfo.streakname == "assault_drone";
  return isradar;
}

function isturret(ent) {
  return ent.classname == "misc_turret";
}

function isdronepackage(ent) {
  return isDefined(ent.cratetype);
}

function _enableequipdeployvfx() {
  if(!isDefined(self.enabledequipdeployvfx)) {
    self.enabledequipdeployvfx = 0;
  }

  if(self.enabledequipdeployvfx == 0) {
    self enableequipdeployvfx(1);
  }

  self.enabledequipdeployvfx++;
}

function _disableequipdeployvfx() {
  assert(self.enabledequipdeployvfx > 0, "<dev string:x24>");

  if(self.enabledequipdeployvfx == 1) {
    self enableequipdeployvfx(0);
  }

  self.enabledequipdeployvfx--;
}

function register_physics_collisions() {
  self endon(#"death");
  self endon(#"stop_phys_sounds");

  while(true) {
    self waittill(#"collision", body0, body1, flag0, flag1, position, normal, impulse, ent);
    level notify(#"hash_ee8871ebc7674e20", self, body0, body1, flag0, flag1, position, normal, impulse, ent);
  }
}

function global_physics_sound_monitor() {
  level notify(#"hash_c5dc62a0243b16b7");
  level endon(#"hash_c5dc62a0243b16b7");

  while(true) {
    level waittill(#"hash_ee8871ebc7674e20", var_38d10cea9da84c59, body0, body1, flag0, flag1, position, normal, impulse, var_29ce6bcda9550936);

    if(isDefined(var_38d10cea9da84c59) && isDefined(var_38d10cea9da84c59.phys_sound_func)) {
      level thread[[var_38d10cea9da84c59.phys_sound_func]](var_38d10cea9da84c59, body0, body1, flag0, flag1, position, normal, impulse, var_29ce6bcda9550936);
    }
  }
}

function register_physics_collision_func(entity, function_name) {
  entity.phys_sound_func = function_name;
}

function istouchingboundstrigger(ent) {
  return istrue(ent.alreadytouchingtrigger);
}

function istouchingboundsnullify(ent) {
  var_8508d041a1ef8314 = 0;

  if(level.outofboundstriggerpatches.size > 0) {
    foreach(patch in level.outofboundstriggerpatches) {
      if(ent istouching(patch)) {
        var_8508d041a1ef8314 = 1;
        break;
      }
    }
  }

  return var_8508d041a1ef8314;
}

function deleteonplayerdeathdisconnect(player) {
  self endon(#"death");
  player waittill(#"death_or_disconnect");
  self delete();
}

function deleteatframeend() {
  self endon(#"death");
  waittillframeend();
  self delete();
}