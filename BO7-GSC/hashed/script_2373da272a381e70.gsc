/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2373da272a381e70.gsc
**********************************************/

#using script_d63697598f8e713;
#using scripts\asm\asm_bb;
#using scripts\common\utility;

#namespace group;

function initgroup(groupname) {
  if(!isDefined(level.stealth.groupdata)) {
    level.stealth.groupdata = spawnStruct();
  }

  groupdata = level.stealth.groupdata;

  if(!isDefined(groupdata.groups)) {
    groupdata.groups = [];
  }

  mygroup = groupdata.groups[groupname];

  if(!isDefined(mygroup)) {
    mygroup = stealthinitgroup(groupname);
    groupdata.groups[groupname] = mygroup;
  }

  level.stealth.groupdata notify(groupname);
}

function addtogroup(groupname, guy) {
  if(!(isDefined(level.stealth.groupdata) && isDefined(level.stealth.groupdata.groups[groupname]))) {
    initgroup(groupname);
  }

  mygroup = level.stealth.groupdata.groups[groupname];

  if(!isDefined(mygroup)) {
    return;
  }

  stealthaddtogroup(groupname, guy);
  mygroup thread group_waitfordeath(guy);
}

function group_waitfordeath(guy) {
  guy waittill(#"death");
  guy thread enemy::death_cleanup();

  if(isDefined(guy)) {
    stealthremovefromgroup(self.name, guy);
  }
}

function getgroup(groupname) {
  assert(isDefined(level.stealth));
  assert(isDefined(level.stealth.groupdata));
  assert(isDefined(level.stealth.groupdata.groups));
  return level.stealth.groupdata.groups[groupname];
}

function pod_hunt_update(squadid) {
  pod = spawnStruct();
  pod.squadid = squadid;
  pod thread function_93d2b1c4587d3f62();
}

function function_d173f7e2bef7be01(guy) {
  clookaheaddist = 48;
  var_bed672fe084b4eb9 = 5000;

  if(!isalive(guy)) {
    return false;
  }

  if(isDefined(self.jobs[guy getentitynumber()])) {
    return false;
  }

  if(isDefined(guy.pathgoalpos) && guy pathdisttogoal(1) < clookaheaddist) {
    return false;
  }

  if(guy asm_bb::bb_playsmartobjectrequested()) {
    return false;
  }

  if(isDefined(guy.stealth.var_c2e24aa2b54d1a4d) && gettime() - guy.stealth.var_c2e24aa2b54d1a4d < var_bed672fe084b4eb9) {
    return false;
  }

  return true;
}

function function_93d2b1c4587d3f62() {
  var_1db61ae6a5da82ff = 262144;

  if(!isDefined(self.jobs)) {
    self.jobs = [];
  }

  jobid = 0;

  while(true) {
    if(!isDefined(self.squadid)) {
      return;
    }

    members = aigetsquadmembers(self.squadid);

    if(!isDefined(members) || members.size == 0) {
      return;
    }

    for(i = 0; i < members.size; i++) {
      guy = members[i];

      if(utility::is_dead_or_dying(guy) || !function_d173f7e2bef7be01(guy)) {
        continue;
      }

      entnum = guy getentitynumber();
      guylookaheaddir = guy.lookaheaddir;

      for(j = i + 1; j < members.size; j++) {
        otherguy = members[j];

        if(!isalive(otherguy)) {
          continue;
        }

        if(utility::is_dead_or_dying(otherguy)) {
          continue;
        }

        otherentnum = otherguy getentitynumber();

        if(distancesquared(guy.origin, otherguy.origin) < var_1db61ae6a5da82ff) {
          if(!function_d173f7e2bef7be01(otherguy)) {
            continue;
          }

          otherguylookaheaddir = otherguy.lookaheaddir;
          var_5e423e9b98c6a084 = vectorNormalize(otherguy.origin - guy.origin);

          if(vectordot(guylookaheaddir, var_5e423e9b98c6a084) < 0 && vectordot(guylookaheaddir, otherguylookaheaddir) < 0) {
            continue;
          }

          guypos = guy.origin;
          otherguypos = otherguy.origin;
          midpoint = (guypos + otherguypos) / 2;
          var_ebdbe7814ee802a8 = vectorNormalize(midpoint - guy.origin);
          var_591ccff8c485da76 = vectorNormalize(midpoint - otherguy.origin);

          if(vectordot(var_ebdbe7814ee802a8, guylookaheaddir) < 0.5) {
            continue;
          }

          if(vectordot(var_591ccff8c485da76, otherguylookaheaddir) < 0.5) {
            continue;
          }

          if(guy hastacvis(otherguy) || otherguy hastacvis(guy)) {
            midpoint = guy getclosestreachablepointonnavmesh(midpoint);
            guypos = guy getclosestreachablepointonnavmesh(midpoint + 30 * vectorNormalize(guypos - midpoint));
            otherguypos = otherguy getclosestreachablepointonnavmesh(midpoint + 30 * vectorNormalize(otherguypos - midpoint));
            job = spawnStruct();
            job.guys = [];
            job.guys[job.guys.size] = guy;
            job.guys[job.guys.size] = otherguy;
            job.requestedpos = [];
            job.requestedpos[entnum] = guypos;
            job.requestedpos[otherentnum] = otherguypos;
            job.state[entnum] = "init";
            job.state[otherentnum] = "init";
            job.leader = guy;
            job.requesttime = gettime();
            job.id = jobid;
            self.jobs[otherentnum] = job;
            self.jobs[entnum] = job;
            childthread hunt_point_update(job);
            jobid++;
            wait 5;
            break;
          }
        }
      }
    }

    wait 1;
  }
}

function function_96198570744ec631(job) {
  self endon(#"hash_a7ebbf3b72352b9a");
  self waittill(#"hash_2f41a75384ab8e1");
  job.state[self getentitynumber()] = "done";
}

function hunt_point_update(job) {
  status = "wait_for_arrival";
  entnum1 = job.guys[0] getentitynumber();
  entnum2 = job.guys[1] getentitynumber();
  leader = job.leader;

  if(job.leader == job.guys[0]) {
    follower = job.guys[1];
  } else {
    follower = job.guys[0];
  }

  leader endon(#"death");
  follower endon(#"death");
  leader.gunposeoverride_internal = "gun_down";
  follower.gunposeoverride_internal = "gun_down";
  leader setlookatenabled(1);
  follower setlookatenabled(1);
  leader childthread function_96198570744ec631(job);
  follower childthread function_96198570744ec631(job);
  leader endon(#"hash_2f41a75384ab8e1");
  follower endon(#"hash_2f41a75384ab8e1");
  state1 = "";
  state2 = "";
  leader utility::delaycall(randomfloatrange(0.2, 1), &setlookatentity, follower, 0);
  follower utility::delaycall(randomfloatrange(0.2, 1), &setlookatentity, leader, 0);

  while(true) {
    if(!isalive(job.guys[0])) {
      break;
    }

    if(!isalive(job.guys[1])) {
      break;
    }

    guy1 = job.guys[0];
    guy2 = job.guys[1];

    if(status == "wait_for_arrival") {
      if(state1 != "arrived" && !isDefined(guy1.pathgoalpos)) {
        state1 = "arrived";
        job.state[entnum1] = "wait";
        guy1.gunposeoverride_internal = undefined;
      }

      if(state2 != "arrived" && !isDefined(guy2.pathgoalpos)) {
        state2 = "arrived";
        job.state[entnum2] = "wait";
        guy2.gunposeoverride_internal = undefined;
      }

      if(state1 == "arrived" && state2 == "arrived") {
        status = "gesture";
      }
    }

    if(status == "gesture") {
      job.state[leader getentitynumber()] = "gesture";
      leader hunt_waitforgesture("hunt_gesture");

      if(!isalive(leader)) {
        break;
      }

      job.state[leader getentitynumber()] = "wait";
      job.state[follower getentitynumber()] = "gesture";
      follower hunt_waitforgesture("hunt_gesture");

      if(!isalive(follower)) {
        break;
      }

      job.state[follower getentitynumber()] = "wait";
      status = "complete";
    }

    if(status == "complete") {
      job.state[entnum1] = "done";
      job.state[entnum2] = "done";
      break;
    }

    waitframe();
  }

  leader notify(#"hash_a7ebbf3b72352b9a");
  follower notify(#"hash_a7ebbf3b72352b9a");
}

function hunt_waitforgesture(flag) {
  self endon(#"death");
  self endon(#"hash_7330c2d5321bf83b");
  self endon(#"hash_4782fa2cc8a2f9e0");
  childthread function_fd5cc5d8c597073(10);

  while(true) {
    self waittill(flag, status);

    if(status == "gesture_finish" || status == "gesture_cancel") {
      break;
    }
  }
}

function function_fd5cc5d8c597073(t) {
  wait t;
  self notify(#"hash_4782fa2cc8a2f9e0");
}

function function_3d7d78fa51b4c2e3(guy) {
  if(!isDefined(self.jobs)) {
    return;
  }

  return self.jobs[guy getentitynumber()];
}

function function_6cc70e0fbad2400(guy) {
  if(!isDefined(self.jobs)) {
    return;
  }

  self.jobs[guy getentitynumber()] = undefined;
}

function function_2243c1594b91a446(array) {
  callsigns = [];

  foreach(guy in array) {
    if(isDefined(guy.bccallsign)) {
      callsigns[callsigns.size] = guy.bccallsign;
    }
  }

  return callsigns;
}

function pod_hunt_vo() {
  if(isDefined(level.bcs_stealthhuntthink)) {
    return;
  }

  level.bcs_stealthhuntthink = 1;

  if(!isDefined(level.var_f07cf694d416152a)) {
    level.var_f07cf694d416152a = [6, 12];
  }

  first_lost = undefined;

  while(true) {
    hunters = [];

    foreach(group in level.stealth.groupdata.groups) {
      if(!isDefined(group.pods)) {
        continue;
      }

      foreach(pod in group.pods) {
        if(pod.state != 2) {
          continue;
        }

        foreach(hunter in pod.members) {
          hunters[hunters.size] = hunter;
        }
      }
    }

    if(hunters.size < 1) {
      break;
    }

    if(hunters.size > 1) {
      if(utility::issp()) {
        hunters = sortbydistance(hunters, level.player.origin);
      } else {
        hunters = arrayrandomize(hunters);
      }

      hunters[0].battlechatter.huntgroup = hunters;
      leader = hunters[0];
      hunters = arrayremove(hunters, leader);
      wait randomfloatrange(2, 2.5);
      hunters = utility::array_removedead_or_dying(hunters);

      if(utility::issp()) {
        hunters = sortbydistance(hunters, level.player.origin);
      } else {
        hunters = arrayrandomize(hunters);
      }

      hunter = undefined;

      switch (hunters.size) {
        case 0:
          break;
        case 1:
        case 2:
        case 3:
          hunter = hunters[randomint(hunters.size)];
          break;
        default:
          hunter = hunters[randomint(3)];
          break;
      }

      if(!isDefined(hunter)) {
        break;
      }

      hunters[hunters.size] = leader;
      hunter.battlechatter.huntgroup = hunters;
    } else {
      hunter = hunters[0];

      if(!isDefined(first_lost)) {}
    }

    if(isarray(level.var_f07cf694d416152a)) {
      wait randomfloatrange(level.var_f07cf694d416152a[0], level.var_f07cf694d416152a[1]);
      continue;
    }

    wait level.var_f07cf694d416152a;
  }

  level.bcs_stealthhuntthink = undefined;
}