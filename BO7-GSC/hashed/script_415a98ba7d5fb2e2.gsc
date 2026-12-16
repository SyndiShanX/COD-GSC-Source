/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_415a98ba7d5fb2e2.gsc
**********************************************/

#using scripts\asm\cap\interactions\cap_ai_revival.gsc;
#using script_53651341190c5aab;
#using scripts\asm\asm;
#using scripts\common\cap;
#using scripts\common\utility;
#using scripts\common\values;

#namespace ai_squad_revive;

function getfunction(funcid) {
  switch (funcid) {
    case #"hash_dab0d83df51da4d":
      return &onuserinit;
    case #"hash_722d767fd6d40f56":
      return &onuserterminate;
    case #"hash_e0740123af2138d0":
      return &doresumepath;
    case #"hash_902f9e79d5e57c83":
      return &oneventreceived;
    case #"hash_ae182ac0084f18fa":
      return &movingtodyingguy;
    case #"hash_cfc067e44f70f86b":
      return &reviving;
    case #"hash_e7ffa3549475787":
      return &dyingguybeingrevived;
    case #"hash_f5cf55913a442596":
      return &earlyrevivedsuccess;
    case #"hash_303d74db152a39b9":
      return &interaction_common::function_ac09dd92b7250c46;
    case #"hash_707105c84039143f":
      return &tookdamageduringrevive;
    case #"hash_be6abeab18f64c91":
      return &moveintoposition;
    case #"hash_25397093dba07e3a":
      return &remoterevive;
    case #"hash_2a5b537d23266f19":
      return &providecoverfire;
    case #"hash_669a3d0df855846d":
      return &beingremoterevived;
    case #"hash_18372b0f69e4b08c":
      return &waitforreviver;
    case #"hash_ef0e635a1138ba71":
      return &function_30bacea28dd6003d;
  }

  assertmsg("<dev string:x24>" + funcid);
}

function onuserinit(interactionid) {
  if(!isDefined(level.bseq.instancedata[interactionid])) {
    level.bseq.instancedata[interactionid] = spawnStruct();
  }

  self.revival = spawnStruct();
  self.revival.initialhealth = self.health;
  self clearpath();
  self pausepath();

  if(self.doinglongdeath) {
    self.revival.var_e0abaa4348755a5c = 1;
  }
}

function onuserterminate(interactionid) {
  if(isagent(self)) {
    assert(self isscriptable(), "<dev string:x42>" + self.agent_type + "<dev string:x4f>");
  }

  self._blackboard.bseqphase = undefined;
  self resumepath();
  scriptablepart = "revival_helper_stim";

  if(self isscriptable() && self getscriptablehaspart(scriptablepart)) {
    self setscriptablepartstate(scriptablepart, "default");
  }

  self.pushable = 1;
  self.skipdyingbackcrawl = 0;
  bisalive = isalive(self);
  var_e0abaa4348755a5c = self.revival.var_e0abaa4348755a5c;

  if(self islinked()) {
    println("<dev string:x68>");
    println("<dev string:x8f>");

    if(var_e0abaa4348755a5c) {
      println("<dev string:x9c>");
    } else {
      println("<dev string:xac>");
    }

    if(bisalive) {
      println("<dev string:xb8>");
    } else {
      println("<dev string:xc0>");
    }

    println("<dev string:xca>");

    self motionwarpcancel();
    self unlink();
  }

  if(!bisalive) {
    function_dd518df9ee8d217c(interactionid, "death", 1);
  } else {
    if(var_e0abaa4348755a5c) {
      self.ignoreall = 0;
    } else {
      if(self.stealth_bsmstate == 0) {
        function_dd518df9ee8d217c(interactionid, "stealth_idle", 1);
      } else if(self.asmname == self.defaultasm) {
        function_dd518df9ee8d217c(interactionid, "death", 1);
      }

      self.customarrivalstanceoverride = undefined;
      self.var_f683b9aaeb09d20e = 0;
      self.var_7362dcf4058bc522 = 0;
      self clearbtgoal(3);

      if(self.var_c7d51f68e3d4a6e1) {
        function_ea3f4aa8f5f16cdf();
        coveringfirecleanup();
      }
    }

    if(self.doinglongdeath) {
      bleedoutbooster = self.revive_bleedouttime ?? 5000;
      self.desiredtimeofdeath = gettime() + bleedoutbooster;
    }

    utility::delaythreadendon(5, "death", &val::reset_all, "revival");
  }

  self notify(#"hash_363708b2f1664f0a");
  users = getbsequsers(interactionid);

  if(users.size == 1) {
    level.bseq.instancedata[interactionid] = undefined;
  }
}

function oneventreceived(receiver, info, origin) {
  if(info == "focused_on" && !utility::doinglongdeath()) {
    distsq = distancesquared(receiver.origin, origin);
    breakoutdist = 200;

    if(distsq < breakoutdist * breakoutdist && !function_521b5a0a07a246a8(self getinteractionid(), "death")) {
      function_dd518df9ee8d217c(self getinteractionid(), "death", 1);
      return true;
    }
  }

  return false;
}

function movingtodyingguy(statename, params) {
  self endon(#"death");
  self endon(#"hash_363708b2f1664f0a");
  self resumepath();
  dyingguy = getdyingguy();

  if(!isDefined(dyingguy)) {
    earlyoutinteraction();
  }

  dyingguy endon(#"death");
  dyingguy endon(#"hash_363708b2f1664f0a");
  goalrad = 10;
  dyingguypos = dyingguy.origin;
  self setbtgoalpos(3, dyingguypos);
  self setbtgoalRadius(3, goalrad);

  if(getdvarint(@ "hash_418cd3e3dce1f292", 0) == 1) {
    speechline = "<dev string:xf9>";
    linecolor = (0.5, 0.75, 0.25);
    print3d(self.origin + (0, 0, 72), speechline, linecolor, 1, 0.66, 60);
  }

  self waittill(#"path_set");

  if(self.team == "axis") {
    val::set("revival", "attackeraccuracy", 0.6);
    dyingguy val::set("revival", "attackeraccuracy", 0.6);
  } else {
    val::set("revival", "attackeraccuracy", 0.15);
    dyingguy val::set("revival", "attackeraccuracy", 0.15);
  }

  dyingguy.desiredtimeofdeath += 20000;
  self.var_f683b9aaeb09d20e = 1;
  self.var_7362dcf4058bc522 = 1;
  var_238f3d0246d8726d = 200;

  for(pathlength = self pathdisttogoal(); pathlength > var_238f3d0246d8726d; pathlength = self pathdisttogoal()) {
    if(!isDefined(dyingguy)) {
      earlyoutinteraction();
    }

    dyingguypos = dyingguy.origin;
    self setbtgoalpos(3, dyingguypos);
    wait 0.2;
  }

  if(!isDefined(dyingguy)) {
    earlyoutinteraction();
  }

  dyingguy animmode("angle deltas");
  dyingguy.skipdyingbackcrawl = 1;
  dyingguy asmfireevent(dyingguy.asmname, "dying_back_crawl_done");
  dyingguypos = dyingguy.origin;
  dyingguy.pushable = 0;
  self.pushable = 0;
  introalias = function_dd687aabb00ca84e(dyingguy);
  rolestring = "reviving_guy";
  capinfo = getcapinfoforrole(self, rolestring);
  arcanimset = capinfo.animation;
  introstate = "reviving_intro";
  alias = archetypegetalias(arcanimset, introstate, introalias);
  animation = alias.anims;
  startorigin = getstartorigin(dyingguy.origin, dyingguy.angles, animation);
  startangles = getstartangles(dyingguy.origin, dyingguy.angles, animation);

  if(!ispointonnavmesh(startorigin, self)) {
    newalias = function_8e6601c7cd695bf1(introalias);
    alias = archetypegetalias(arcanimset, introstate, newalias);
    animation = alias.anims;
    startorigin = getstartorigin(dyingguy.origin, dyingguy.angles, animation);
    startangles = getstartangles(dyingguy.origin, dyingguy.angles, animation);

    if(!ispointonnavmesh(startorigin, self)) {
      dyingguy.var_38a06ee92c60ee9e = 0;
      function_dd518df9ee8d217c(self getinteractionid(), "death", 1);
    }
  }

  self.revivetargetpos = startorigin;
  self setbtgoalpos(3, self.revivetargetpos);
  self.revivetargetangles = startangles;
  self.customarrivalangles = self.revivetargetangles;
  self.customarrivalstanceoverride = "crouch";
  var_6dae028fbad50a3 = 2;
  utility::waittill_any_timeout(var_6dae028fbad50a3, "bt_goal");

  while(self.arriving) {
    waitframe();
  }

  if(!isDefined(dyingguy)) {
    earlyoutinteraction();
  }

  self.customarrivalstanceoverride = undefined;
  var_2552b57970937635 = 1024;
  var_9d37a8cc37caafc8 = distancesquared(self.origin, self.revivetargetpos);

  if(var_9d37a8cc37caafc8 < var_2552b57970937635) {
    cap::cap_start("cap_ai_revival", "cap_ai_revival");
    self waittill(#"hash_6f77e24ce5299ac6");
  } else {
    function_dd518df9ee8d217c(self getinteractionid(), "death", 1);
  }

  self.var_f683b9aaeb09d20e = 0;
  self clearbtgoal(3);
}

function reviving(statename, params) {
  self endon(#"death");
  self endon(#"hash_363708b2f1664f0a");
  self endon(#"cap_exit_completed");
  childthread adjustpos();
  wait 0.3;
  downedguy = getdyingguy();
  self.var_f683b9aaeb09d20e = 0;

  if(isDefined(downedguy)) {
    self linktoblendtotag(downedguy, "tag_sync");
  }

  self waittill(#"cap_exit_completed");
  self.var_3724cf9bb3ac6bf7 = gettime();
}

function dyingguybeingrevived(statename, params) {
  self endon(#"death");
  self endon(#"hash_363708b2f1664f0a");
  cap::cap_start("cap_ai_revival", "cap_ai_revival");

  while(!asm::asm_ephemeraleventfired("being_revived", "end")) {
    self.desiredtimeofdeath += level.frameduration;
    waitframe();
  }

  self.doinglongdeath = 0;

  if(level.longdeath.revivepct > 0) {
    self.health = int(level.longdeath.revivepct * self.maxhealth);
  } else {
    self.health = 150;
  }

  self waittill(#"cap_exit_completed");
  function_410675d68e6e1260();
}

function earlyrevivedsuccess(statename, params) {
  self endon(#"death");
  self endon(#"hash_363708b2f1664f0a");
  asm::asm_fireevent(self.asmname, "early_revived_success");

  if(self.doinglongdeath) {
    self.doinglongdeath = 0;

    if(level.longdeath.revivepct > 0) {
      self.health = int(level.longdeath.revivepct * self.maxhealth);
    } else {
      self.health = 150;
    }
  }

  self waittill(#"cap_exit_completed");
  function_410675d68e6e1260();
}

function moveintoposition(statename, params) {
  self endon(#"death");
  self endon(#"hash_363708b2f1664f0a");
  self setcanusecover(0);
  self allowedstances("stand");
  self.revivetarget = getdyingguy();
  targetpos = self.revivetarget.origin;
  canseedyingguy = self cansee(self.revivetarget);

  if(!canseedyingguy || distancesquared(self.origin, targetpos) > self.var_170e6bf47c501c90 * self.var_170e6bf47c501c90) {
    targeteyepos = self.revivetarget getapproxeyepos();
    goalpos = findclosestlospointwithinradius(targeteyepos, self.var_170e6bf47c501c90, targeteyepos, self.origin);
    self setbtgoalpos(3, goalpos);
    self setbtgoalRadius(3, 32);
    self waittill(#"bt_goal");
  } else {
    self setbtgoalstationary(3);
  }

  while(self.arriving) {
    waitframe();
  }
}

function remoterevive(statename, params) {
  self endon(#"death");
  self endon(#"hash_363708b2f1664f0a");
  cap::cap_start("cap_ai_revival", "cap_ai_revival");
  self waittill(#"cap_exit_completed");
}

function providecoverfire(statename, params) {
  self endon(#"death");
  self endon(#"hash_363708b2f1664f0a");
  self.revivetarget = undefined;
  self.bulletsinclip = weaponclipsize(self.weapon);
  self.cachemaxfaceenemydist = self.maxfaceenemydist;
  self.maxfaceenemydist = 2048;
  self.providecoveringfire = 1;
  self.balwayscoverexposed = 1;
  self.shootstyleoverride = "full";
  wait self.var_8b0758c75353b418;
  coveringfirecleanup();
}

function waitforreviver(statename, params) {
  self endon(#"death");
  self endon(#"hash_363708b2f1664f0a");
  self waittill(#"hash_1b94f40624367639");
}

function beingremoterevived(statename, params) {
  self endon(#"death");
  self endon(#"hash_363708b2f1664f0a");
  cap::cap_start("cap_ai_revival", "cap_ai_revival");
  self waittill(#"cap_exit_completed");
  self.doinglongdeath = 0;
  self.health = self.maxhealth;
}

function function_30bacea28dd6003d(statename, params) {
  if(isanimScripted(self) || self isintraverse()) {
    return;
  }

  if(self.doinglongdeath || self.a.painplaying) {
    return;
  }

  interactionid = self getinteractionid();
  users = getbsequsers(interactionid);
  squadid = function_8398629a6c526ce3(self);

  if(!squadid) {
    return;
  }

  if(users.size < 3) {
    return;
  }

  dyingguy = getdyingguy();

  if(!dyingguy) {
    return;
  }

  if(!isDefined(level.bseq.instancedata[interactionid])) {
    level.bseq.instancedata[interactionid] = spawnStruct();
  }

  level.bseq.instancedata[interactionid].var_1bc6a584e02d6e98 = dyingguy.origin;
  capinfo = getcapinfoforrole(self, "leader");

  if(getdvarint(@ "hash_418cd3e3dce1f292", 0) == 1) {
    speechline = string(dyingguy getentitynumber()) + "<dev string:x115>";
    linecolor = (0.5, 0.1, 0.5);
    print3d(self.origin + (0, 0, 48), speechline, linecolor, 1, 0.66, 60);
  }

  cap::cap_start(capinfo.capname, capinfo.animation);
  level.bseq.instancedata[interactionid].var_d87e49671bafa172 = 1;
}

function private coveringfirecleanup() {
  if(!isDefined(self.cachemaxfaceenemydist)) {
    return;
  }

  self.providecoveringfire = 0;
  self.balwayscoverexposed = 0;
  self.shootstyleoverride = undefined;
  self.maxfaceenemydist = self.cachemaxfaceenemydist;
  self.cachemaxfaceenemydist = undefined;
}

function private function_ea3f4aa8f5f16cdf() {
  self.ignoreall = 0;
  self.combatmode = "cover";
  self setcanusecover(1);
  self allowedstances("stand", "crouch");
  self clearbtgoal(3);
}

function private function_410675d68e6e1260() {
  helper = function_7ea6d66bfed6ffa9();

  if(isDefined(helper)) {
    helper unlink();
  }
}

function private adjustpos() {
  startpos = self.origin;
  startangles = self.angles;
  assert(isDefined(self.revivetargetpos) && isDefined(self.revivetargetangles), "<dev string:x130>");

  if(!isDefined(self.revivetargetpos) || !isDefined(self.revivetargetangles)) {
    return;
  }

  stilltoofar = distancesquared(startpos, self.revivetargetpos) > 100;
  var_c3f330787d5d2243 = absangleclamp180(startangles[1] - self.revivetargetangles[1]) > 7;

  if(stilltoofar || var_c3f330787d5d2243) {
    interval = 300;
    endtime = gettime() + interval;

    while(endtime > gettime()) {
      fraction = 1 - (endtime - gettime()) / interval;
      newpos = vectorlerp(startpos, self.revivetargetpos, fraction);
      newangles = anglelerpquatfrac(startangles, self.revivetargetangles, fraction);
      self forceteleport(newpos, newangles);
      waitframe();
    }
  }
}

function private function_dd687aabb00ca84e(dyingguy) {
  var_13951377932b459f = 6;
  damagedirsuffix = "_back";

  if(isDefined(dyingguy)) {
    var_13951377932b459f = cap_ai_revival::function_a7df89d3e427d246(dyingguy, self);
    damagedirsuffix = dyingguy cap_ai_revival::getdamagedirectionsuffix();
  }

  return var_13951377932b459f + damagedirsuffix;
}

function private function_8e6601c7cd695bf1(alias) {
  if(alias[0] == "4") {
    return ("6" + getsubstr(alias, 1));
  }

  return "4" + getsubstr(alias, 1);
}

function private earlyoutinteraction() {
  function_dd518df9ee8d217c(self getinteractionid(), "death", 1);
  self leaveinteraction();
}

function private getdyingguy() {
  id = self getinteractionid();
  users = getbsequserswithtag(id, "dying_guy");
  return users[0];
}

function private function_7ea6d66bfed6ffa9() {
  id = self getinteractionid();
  users = getbsequserswithtag(id, "reviving_guy");
  return users[0];
}

function private tookdamageduringrevive(asmname, statename, tostatename, params) {
  if(!self.revival) {
    return false;
  }

  if(self.health < self.revival.initialhealth) {
    function_dd518df9ee8d217c(self getinteractionid(), "death", 1);
    return true;
  }

  return false;
}

function doresumepath(statename, params) {
  if(getdvarint(@ "hash_418cd3e3dce1f292", 0) == 1) {
    lines = ["<dev string:x167>", "<dev string:x16d>", "<dev string:x174>", "<dev string:x182>", "<dev string:x18a>"];

    if(!isDefined(level.var_65bba5113b850f9b)) {
      level.var_65bba5113b850f9b = utility::create_deck(lines);
    }

    speechline = level.var_65bba5113b850f9b utility::deck_draw();
    linecolor = (0.1, 0.25, 1);
    print3d(self.origin + (0, 0, 72), speechline, linecolor, 1, 0.66, 60);
  }

  self resumepath();
}