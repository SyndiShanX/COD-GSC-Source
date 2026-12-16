/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2a23525b482401e3.gsc
**********************************************/

#using script_53651341190c5aab;
#using scripts\common\utility;

#namespace solo_interaction;

function getfunction(funcid) {
  switch (funcid) {
    case #"hash_485066ed1df7b390":
      return &StartSoloCAP;
    case #"hash_fe0e9f8796a0acad":
      return &onuserinit;
    case #"hash_e93ace2ec1639636":
      return &onuserterminate;
    case #"hash_1bda0008592d217c":
      return &function_49dbcf7b7d75e2ab;
    case #"hash_f67d8dffeaed2c04":
      return &function_fae218336da05ff3;
    case #"hash_9f9e07224ff2a95a":
      return &calcstartorigin;
    case #"hash_4a175d8c6c612f":
      return &SetLoopEndTime;
    case #"hash_5bdce04e7ba622e6":
      return &SetStationaryGoal;
    case #"hash_d4dd8779b1436104":
      return &function_e76ad3d21dcfa183;
    case #"hash_6b02200fcc19d461":
      return &function_b7e88a388b7b5ca;
    case #"hash_2ef64b5876180466":
      return &function_6f5b605688b4cd7d;
  }

  return interaction_common::function_d4be89b1cf3d4993(funcid);
}

function onuserinit(interactionid) {
  self.var_dc3eaabf09c13bd5 = 0;
  self.var_65b1528eab2fb4ea = 0;
  self.var_3501137537f98022 = 0;
  self.customarrivalhandler = &StartSoloCAP;
  interaction_common::function_b4c8cc8d02ad0b95(interactionid);
}

function onuserterminate(interactionid) {
  self.var_dc3eaabf09c13bd5 = undefined;
  self.var_65b1528eab2fb4ea = 0;
  self.var_3501137537f98022 = undefined;
  self clearbtgoal(3);
  interaction_common::function_dabb6663ba0a5177(interactionid);

  if(self.asmname != self.defaultasm && (function_e76ad3d21dcfa183() || filtershouldreact())) {
    self._blackboard.bseqphase = "react";
  } else {
    self._blackboard.bseqphase = "end";
  }

  self notify(#"hash_9e3bcc37fe65dad1");
}

function function_49dbcf7b7d75e2ab(receiver, info, origin) {
  return false;
}

function StartSoloCAP(statename, params) {
  role = "guy";
  capinfo = getcapinfoforrole(self, role);

  if(issubstr(self.animsetname, "guard") || issubstr(self.animsetname, "pistol")) {
    capinfo = getcapinfoforrole(self, "pistol");

    if(capinfo) {
      role = "pistol";
    }
  }

  interaction_common::startcap(statename, [role]);
}

function calcstartorigin(statename, role) {
  capinfo = getcapinfoforrole(self, role);
  animset = capinfo.animation;
  arrivalstateoverride = capinfo.arrivalstateoverride;
  introstatename = capinfo.initialstate;
  introaliasname = capinfo.initialalias;
  id = self getinteractionid();
  assert(isDefined(id));
  origin = getinteractionorigin(id);
  angles = getinteractionangles(id);

  if(isDefined(introstatename) && isDefined(introaliasname)) {
    animid = archetypegetrandomalias(animset, introstatename, introaliasname);
    assert(animid >= 0);
    xanim = animsetgetanimfromindex(animset, introstatename, animid);
    origin = getstartorigin(origin, angles, xanim);
  }

  if(isDefined(self._blackboard.idlenode) && self._blackboard.idlenode.script_faceangles) {
    self.customarrivalangles = angles;
  }

  return origin;
}

function filtershouldreact(params) {
  return isDefined(self.var_6002aa8166897fd7);
}

function function_e76ad3d21dcfa183(statename, params) {
  return self.bisincombat || isDefined(self.stealth) && self.stealth_bsmstate != 0;
}

function function_fae218336da05ff3(statename, params) {
  return self._blackboard.bseqphase == "looping";
}

function function_b7e88a388b7b5ca(asmname, statename, tostatename, params) {
  var_7f31ef6d73b8fd83 = archetypehasstate(self.animsetname, tostatename);

  if(!var_7f31ef6d73b8fd83) {
    return false;
  }

  aliases = archetypegetaliases(self.animsetname, tostatename);
  return isDefined(aliases);
}

function SetLoopEndTime(asmname, statename, params) {
  if(self.asmname != "cap_solo_interaction") {
    entnum = self.entity_number ?? -1;
    asmname = self.asmname ?? "None";
    animsetname = self.animsetname ?? "None";
    assertmsg("<dev string:x24>" + string(self.entity_number) + "<dev string:x28>" + self.asmname + "<dev string:x61>" + self.animsetname);
  }

  looptime = self.var_3501137537f98022 * 1000;

  if(isDefined(self.var_2a83cd5a466893d4)) {
    looptime = self.var_2a83cd5a466893d4 * 1000;
  } else if(self._blackboard.idlenode) {
    if(isDefined(self._blackboard.idlenode.script_delay_min) && isDefined(self._blackboard.idlenode.script_delay_max)) {
      looptime = int(randomfloatrange(self._blackboard.idlenode.script_delay_min, self._blackboard.idlenode.script_delay_max) * 1000);
    } else if(isDefined(self._blackboard.idlenode.script_delay)) {
      looptime = int(self._blackboard.idlenode.script_delay * 1000);
    }
  }

  if(self._blackboard.idlenode.script_cleanexit || self.var_c37a94dd3608bf47) {
    numloops = ceil(looptime / 1000 / self.var_3501137537f98022);
    looptime = self.var_3501137537f98022 * numloops * 1000;
  }

  self.var_dc3eaabf09c13bd5 = looptime;
  self.var_65b1528eab2fb4ea = looptime + gettime();
}

function function_fedf9d33e95a43f7(asmname, statename, tostatename, params) {
  if(utility::isflashed()) {
    return false;
  }

  curtime = gettime();

  if(curtime - self.var_553ae45c1a5786fb < 250) {
    return false;
  }

  if(curtime - self._blackboard.var_ba9517cfc0287af8 < 250) {
    return false;
  }

  return function_b7e88a388b7b5ca(asmname, statename, tostatename, params);
}

function function_25ee909a85e4e057(asmname, statename, tostatename, params) {
  if(isDefined(self.var_f925e2193283ac0b)) {
    return false;
  }

  return function_b7e88a388b7b5ca(asmname, statename, tostatename, params);
}

function SetStationaryGoal(statename, params) {
  if(params[0]) {
    self clearpath();
    self setbtgoalstationary(3);
    self setbtgoalRadius(3, 32);
    return;
  }

  self clearbtgoal(3);
}

function function_6f5b605688b4cd7d(asmname, statename, tostatename, params) {
  return isDefined(self.var_286d9284164cc9c5) && self.var_286d9284164cc9c5;
}