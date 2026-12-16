/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_66fb5e83a5a97883.gsc
**********************************************/

#using script_260830c4068c44eb;
#using script_d63697598f8e713;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace door;

function stealth_suspicious_doors_init() {
  if(level.ship_assault) {
    return;
  }

  if(isDefined(level.stealth)) {
    if(!isDefined(level.stealth.suspicious_door)) {
      level.stealth.suspicious_door = spawnStruct();
      level.stealth.suspicious_door.doors = [];
      level.stealth.suspicious_door.reset_time = 30;
      level.stealth.suspicious_door.sight_distsqrd = squared(600);
      level.stealth.suspicious_door.detect_distsqrd = squared(200);
      level.stealth.suspicious_door.found_distsqrd = squared(128);
    }

    level utility::set_stealth_func("suspicious_door", &suspicious_door_found);
  }
}

function suspicious_door_thread() {
  self notify(#"suspicious_door_thread");
  self endon(#"suspicious_door_thread");
  self endon(#"death");
  self endon(#"pain_death");

  while(true) {
    utility::ent_flag_wait("stealth_enabled");

    if(!utility::function_4d40994d0dcca395()) {
      suspicious_door_sighting();
    }

    wait 0.1;
  }
}

function suspicious_door_sighting() {
  if(!isDefined(self.stealth.suspicious_door)) {
    self.stealth.suspicious_door = spawnStruct();
  }

  if(gettime() < self.stealth.suspicious_door.nexttime) {
    return;
  }

  if(self.ignoreall) {
    return;
  }

  if(self.var_73ce0d9808df6814) {
    return;
  }

  if(self.stealth.suspicious_door.investigating) {
    return;
  }

  if(isDefined(self.stealth.suspicious_door.ent)) {
    debounce = 100;
  } else {
    debounce = 1000;
  }

  self.stealth.suspicious_door.nexttime = gettime() + debounce;
  doors = level.stealth.suspicious_door.doors;
  found_door = undefined;
  saw_door = undefined;
  door = undefined;

  foreach(door in doors) {
    doorentnum = door getentitynumber();

    if(isDefined(door.found)) {
      continue;
    }

    doororigin = door.origin;
    distsq = distancesquared(self.origin, doororigin);
    found_dist_sq = level.stealth.suspicious_door.found_distsqrd;
    sight_dist_sq = level.stealth.suspicious_door.sight_distsqrd;
    detect_dist_sq = level.stealth.suspicious_door.detect_distsqrd;

    if(doororigin[2] - self.origin[2] > 128) {
      continue;
    }

    if(isDefined(self.stealth.suspicious_door.ent)) {
      if(self.stealth.suspicious_door.ent == door) {
        continue;
      }

      doororiginnew = self.stealth.suspicious_door.ent.origin;
      dist2sq = distancesquared(self.origin, doororiginnew);

      if(dist2sq <= distsq) {
        continue;
      }
    }

    if(distsq < found_dist_sq) {
      if(abs(self.origin[2] - doororigin[2]) < 60) {
        if(getdvarint(@ "debug_stealth_doors")) {
          line(doororigin, self.origin, (0, 1, 0), 1, 0, 400);
        }

        found_door = door;
        break;
      }
    }

    if(distsq > sight_dist_sq) {
      continue;
    }

    if(distsq < detect_dist_sq) {
      if(canseedoor(door, debounce)) {
        found_door = door;
        break;
      }
    }

    sight = anglesToForward(self gettagangles("tag_eye"));
    var_242e98c4648f9f5d = vectorNormalize(doororigin + (0, 0, 30) - self getEye());

    if(vectordot(sight, var_242e98c4648f9f5d) > 0.55) {
      if(canseedoor(door, debounce)) {
        found_door = door;
        break;
      }
    }
  }

  if(isDefined(found_door)) {
    found_door.found = 1;
    spot = undefined;

    if(isDefined(door.cam_structs)) {
      spot = door.cam_structs[0].origin;
    } else {
      spot = door.origin;
    }

    self aieventlistenerevent("suspicious_door", found_door, spot);
  }
}

function private canseedoor(door, debounce) {
  result = 0;
  debugorigin = door.origin;

  if(!isDefined(door.seen)) {
    if(self cansee(door, debounce)) {
      result = 1;
    } else {
      handleoffset = rotatevectorinverted(door.open_struct.origin - door.origin, door.true_start_angles);
      handleorigin = door.origin + rotatevector(handleoffset, door.pivot_ent.angles);
      ignoreents = arraycombine(getstealthcantracetoaiignoreents(), [door]);

      if(isDefined(door.clip)) {
        ignoreents[ignoreents.size] = door.clip;
      }

      if(isDefined(door.clip_nosight)) {
        ignoreents[ignoreents.size] = door.clip_nosight;
      }

      startorigin = self getEye();
      originstocheck = [door.origin, handleorigin];

      foreach(origin in originstocheck) {
        debugorigin = origin;
        trace = trace::ray_trace(startorigin, origin, ignoreents);

        if(trace["hittype"] == "hittype_none") {
          result = 1;
          break;
        }
      }
    }
  }

  if(getdvarint(@ "debug_stealth_doors")) {
    color = result ? (0, 1, 0) : (1, 0, 0);
    frames = int(debounce / 1000 * level.frameduration);
    print3d(debugorigin, door getentitynumber(), (1, 1, 1), 1, 1, frames);
    line(debugorigin, self.origin, color, 1, 0, frames);
  }

  return result;
}

function suspicious_door_found(event) {
  door = event.entity;

  if(isDefined(door.aiopener)) {
    return;
  }

  door.aiopener = self;

  if(isDefined(door.cam_structs[0])) {
    spot = door.cam_structs[0].origin;
  } else {
    spot = door.origin;
  }

  point = getclosestpointonnavmesh(spot, self);
  distscalar = 75;
  doorright = anglestoright(door.true_start_angles);
  doornormal = vectorNormalize(self.origin - door.origin);

  if(vectordot(doorright, doornormal) > 0) {
    distscalar *= -1;
  }

  event.origin = spot + doorright * distscalar;
  event.investigate_pos = getclosestpointonnavmesh(event.origin, self);

  if(getdvarint(@ "debug_stealth_doors")) {
    line(door.origin, door.origin + doorright * 10, (1, 0, 0), 1, 0, 400);
    line(door.origin, event.origin, (1, 1, 0), 1, 0, 400);
    line(door.origin, event.investigate_pos, (0, 1, 0), 1, 0, 400);
  }

  if(self.stealth_bsmstate < 2) {
    enemy::bt_set_stealth_state("investigate", event);
  }
}