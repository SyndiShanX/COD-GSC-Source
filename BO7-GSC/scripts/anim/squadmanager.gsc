/*****************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\anim\squadmanager.gsc
*****************************************/

#using scripts\anim\battlechatter_ai;

#namespace squadmanager;

function createsquad(squadname, squadcreator) {
  assert(!isDefined(anim.squads[squadname]), "<dev string:x24>");
  squad = spawnStruct();
  squad.squadname = squadname;
  anim.squads[squadname] = squad;
  squad.team = getsquadteam(squadcreator);
  squad.members = [];
  squad.squadlist = [];
  squad.cooldowntimes = [];
  squad.squadid = anim.squadindex.size;
  anim.squadindex[squad.squadid] = squad;
  level notify("squad created " + squadname);
  InvalidOpCode(0x97, "squad created " + squadname);
}

function deletesquad(squadname) {
  if(squadname == "axis" || squadname == "team3" || squadname == "allies" || squadname == "neutral") {
    return;
  }

  assert(isDefined(anim.squads[squadname]), "<dev string:x74>" + squadname + "<dev string:x9e>");
  squadid = anim.squads[squadname].squadid;
  squad = anim.squads[squadname];
  anim.squadindex[squadid] = anim.squadindex[anim.squadindex.size - 1];
  anim.squadindex[squadid].squadid = squadid;
  anim.squadindex[anim.squadindex.size - 1] = undefined;
  anim.squads[squadname] = undefined;
  InvalidOpCode(0x97, "squad deleted " + squadname);
}

function getsquadteam(squadcreator) {
  if(isDefined(squadcreator.team)) {
    squadteam = squadcreator.team;
  } else {
    squadteam = "allies";
  }

  return squadteam;
}

function addtosquad(squadname) {
  assert(issentient(self), "<dev string:xb4>");

  if(!isDefined(squadname)) {
    if(isDefined(self.script_squadname)) {
      squadname = self.script_squadname;
    } else {
      squadname = self.team;
    }
  }

  if(!isDefined(anim.squads[squadname])) {
    InvalidOpCode(0x97, squadname, self);
  }

  squad = anim.squads[squadname];

  if(isDefined(self.squad)) {
    if(self.squad == squad) {
      return;
    } else {
      removefromsquad(self.squad, self.squadid);
    }
  }

  self.lastenemysighttime = 0;
  self.combattime = 0;
  self.starttime = gettime();

  if(!isDefined(squad.var_6e56820d87b45e52)) {
    squad.var_6e56820d87b45e52 = 0;
  }

  squadid = squad.var_6e56820d87b45e52;
  squad.members[squadid] = self;
  squad.var_6e56820d87b45e52++;
  self.squad = squad;
  self.squadid = squadid;
  thread battlechatter_ai::addtosystem();
  thread memberdeathwaiter(squad, squadid);
}

function removefromsquad(squad, squadid) {
  if(!isDefined(squad)) {
    return;
  }

  assert(isDefined(squadid), "<dev string:xe6>");

  if(isDefined(self)) {
    assert(squad.members.size != 0, "<dev string:x11d>");
    assert(squad.members[squadid] == self, "<dev string:x14c>");
  } else {
    assert(!isDefined(squad.members[squadid]), "<dev string:x1ac>");
  }

  squad.members[squadid] = undefined;

  if(isDefined(self)) {
    thread battlechatter_ai::removefromsystem(squad);
  }

  if(squad.members.size == 0) {
    deletesquad(squad.squadname);
  }

  if(isDefined(self)) {
    self notify(#"hash_9c6e504a4fb1eaff");
  }
}

function function_c91ae5fb40561af8(var_21e50ca4b8c4d6b7, true_value, false_value) {
  if(var_21e50ca4b8c4d6b7) {
    if(isfunction(true_value)) {
      return [[true_value]]();
    } else {
      return true_value;
    }
  }

  if(isfunction(false_value)) {
    return [[false_value]]();
  }

  return false_value;
}

function function_6067659389a2d575() {
  start_index = randomint(self.members.size);

  for(i = 0; i < self.members.size; i++) {
    index = (start_index + i) % self.members.size;
    guy = self.members[index];

    if(!isalive(guy) || !isDefined(guy.enemy) || !guy.bisincombat) {}
  }

  return self.members[start_index];
}

function getenemyarray() {
  array = [];

  foreach(ai in getaiarray()) {
    if(isenemyteam(self.team, ai.team)) {
      array[array.size] = ai;
    }
  }

  return array;
}

function enemyisincover() {
  return isDefined(self.enemy) && isDefined(self.enemy.node) && isDefined(self.enemy.covernode);
}

function squadtracker() {
  InvalidOpCode(0x97, "squad deleted " + self.squadname);
}

function memberdeathwaiter(squad, squadid) {
  self endon(#"hash_9c6e504a4fb1eaff");
  self waittill(#"death", attacker);

  if(isDefined(self)) {
    self.attacker = attacker;
  }

  removefromsquad(squad, squadid);
}

function updateall() {
  neworigin = (0, 0, 0);
  newheading = (0, 0, 0);
  var_8c9fef9f88a4f6fa = 0;
  curenemy = undefined;
  isincombat = 0;
  needheading = !isDefined(self.enemy);

  if(!needheading) {
    self.forward = vectorNormalize(self.enemy.origin - self.origin);
  }

  foreach(member in self.members) {
    if(!isalive(member)) {
      continue;
    }

    var_8c9fef9f88a4f6fa++;
    neworigin += member.origin;

    if(needheading) {
      newheading += anglesToForward(member.angles);
    }

    if(member.bisincombat) {
      isincombat = 1;
    }

    if(isDefined(member.enemy) && isDefined(member.enemy.squad)) {
      if(!isDefined(curenemy)) {
        curenemy = member.enemy.squad;
        continue;
      }

      if(member.enemy.squad.members.size > curenemy.members.size) {
        curenemy = member.enemy.squad;
      }
    }
  }

  if(var_8c9fef9f88a4f6fa) {
    self.origin = neworigin / var_8c9fef9f88a4f6fa;

    if(needheading) {
      self.forward = newheading / var_8c9fef9f88a4f6fa;
    }
  } else {
    self.origin = undefined;

    if(needheading) {
      self.forward = undefined;
    }
  }

  self.isincombat = isincombat;
  self.enemy = curenemy;
}

function updatememberstates() {
  InvalidOpCode(0x97, "squad deleted " + self.squadname);
}

function aiupdatecombat(timeslice) {
  if(!isDefined(self.combattime)) {
    return;
  }

  if(isDefined(self.lastenemysightpos)) {
    if(self.combattime < 0) {
      self.combattime = timeslice;
    } else {
      self.combattime += timeslice;
    }

    self.lastenemysighttime = gettime();
    return;
  } else if(self.bt_escaping || isDefined(self.asmname) && self.asmname != "jackal" && self issuppressed()) {
    self.combattime += timeslice;
    return;
  }

  if(self.combattime > 0) {
    self.combattime = 0 - timeslice;
    return;
  }

  self.combattime -= timeslice;
}

function aiupdatesuppressed(timeslice) {
  if(!isDefined(self.suppressedtime)) {
    return;
  }

  if(self.bt_escaping || isDefined(self.asmname) && self.asmname != "jackal" && self issuppressed()) {
    if(self.suppressedtime < 0) {
      self.suppressedtime = timeslice;
      return;
    }

    self.suppressedtime += timeslice;
    return;
  }

  if(self.suppressedtime > 0) {
    self.suppressedtime = 0 - timeslice;
    return;
  }

  self.suppressedtime -= timeslice;
}

function function_22816b67bec95a55() {
  if(getdvarint(@ "debug_squadmanager") < 1) {
    return;
  }

  InvalidOpCode(0x97, "<dev string:x207>" + self.squadname);
}

function function_bc3faa80679170d1(pos, forward) {
  angles = vectortoangles(forward);
  range = 100;
  forward = anglesToForward(angles) * range;
  right = anglestoright(angles) * range;
  up = anglestoup(angles) * range;
  _draw_arrow(pos, pos + forward, (1, 0, 0));
  _draw_arrow(pos, pos + up, (0, 1, 0));
  _draw_arrow(pos, pos + right, (0, 0, 1));
}

function _draw_arrow(start, end, color) {
  angle = vectortoangles(end - start);
  dist = length(end - start);
  forward = anglesToForward(angle);
  forwardfar = forward * dist;
  arrow_size = 5;
  forwardclose = forward * (dist - arrow_size);
  right = anglestoright(angle);
  leftdraw = right * arrow_size * -1;
  rightdraw = right * arrow_size;
  line(start, end, color, 1, 0, 1);
  line(start, start + forwardfar, color, 1, 0, 1);
  line(start + forwardfar, start + forwardclose + rightdraw, color, 1, 0, 1);
  line(start + forwardfar, start + forwardclose + leftdraw, color, 1, 0, 1);
}

# /