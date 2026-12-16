/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\awards.gsc
**************************************/

#using script_3c8ea7f78632414c;
#using script_4f9ce8d249a99f4a;
#using scripts\common\callbacks;
#using scripts\common\script;
#using scripts\common\utility;
#using scripts\mp\analyticslog;
#using scripts\mp\rank;

#namespace awards;

function init() {
  initawards();
  callback::add(#"player_spawned", &onplayerspawned);
  callback::add(#"prematch_done", &onprematchdone);
  level thread onplayerconnect();
  level thread saveaarawardsonroundswitch();
}

function onplayerconnect() {
  while(true) {
    level waittill(#"connected", player);
    assert(level.var_299faa498c02cc0d);
    var_c352d178ef795a8e = 1;

    if(level.var_299faa498c02cc0d) {
      if(level.aartracking.trackmedals || level.aartracking.var_f8b55c8fa205391) {
        var_c352d178ef795a8e = 0;
      }
    }

    if(var_c352d178ef795a8e) {
      player thread initaarawardlist();
    }

    player.awardqueue = [];
  }
}

function onplayerspawned(params) {
  self.awardsthislife = [];
}

function onprematchdone(params) {
  foreach(player in level.players) {
    player.awardqueue = [];
  }
}

function initawards() {
  initmidmatchawards();
}

function function_329b78d5e436d05b(ref) {
  assert(isDefined(ref));
  aarpriority = tablelookup("mp/awardtable.csv", 0, ref, 1);

  if(aarpriority > 0) {
    randomvalue = randomfloat(1);
    level.var_413a3092a9fe127d[ref] = float(aarpriority) + randomvalue;
  }
}

function initmidmatchaward(ref) {
  function_329b78d5e436d05b(ref);
}

function initmidmatchawards() {
  for(row = 0; true; row++) {
    ref = tablelookupbyrow("mp/awardtable.csv", row, 0);

    if(!isDefined(ref) || ref == "") {
      break;
    }

    if(!isxhash(ref)) {
      assert(0, ref);
      ref = getxhash(ref);
    }

    initmidmatchaward(ref);
  }
}

function incplayerrecord(ref) {
  recordvalue = self getplayerdata("common", "awards", ref);
  self setplayerdata("common", "awards", ref, recordvalue + 1);
}

function private giveaward(ref, objweapon, pointsoverride, xpoverride, victim, cankillchain, streakinfo, var_c9f5190087459c78, eventinfo) {
  if(!rank::function_4d2b4b1cc1dec6fd(ref)) {
    assertmsg("<dev string:x24>" + ref + "<dev string:x3c>");
    return;
  }

  if(!isDefined(pointsoverride)) {
    pointsoverride = rank::getscoreinfovalue(ref);
  }

  if(pointsoverride > 0 || rank::function_d1309dc6fb66ebc(ref) > 0) {
    points::giveunifiedpoints(ref, objweapon, pointsoverride, -1, victim, cankillchain, streakinfo, var_c9f5190087459c78, eventinfo);
  }

  self endon(#"disconnect");
  waitframe();
  script::waittillslowprocessallowed();

  if(level.aartracking.trackmedals) {
    callback::callback(#"medal_earned", {
      #ref: ref
    });
  } else if(!level.aartracking.var_f8b55c8fa205391) {
    if(isenumvaluevalid(level.var_6f9b00680ed002d8, "Awards", getxhashhexname(ref))) {
      addawardtoaarlist(ref);
    }
  }

  xp = xpoverride ?? rank::getscoreinfoxp(ref);

  if(xp > 0) {
    rank::giverankxp(ref, xp, objweapon, undefined, 0, undefined, eventinfo);
  }

  script::bufferednotify("earned_award_buffered", ref);

  if(isDefined(self.awardsthislife[ref])) {
    self.awardsthislife[ref]++;
  } else {
    self.awardsthislife[ref] = 1;
  }

  utility::trycall(level.matchdata_logaward, ref);
}

function queuemidmatchaward(ref, objweapon, pointsoverride, xpoverride, var_ae2a12845c1ef7c1, victim, cankillchain, streakinfo, var_c9f5190087459c78, eventinfo) {
  awardinfo = {
    #eventinfo: eventinfo, #var_c9f5190087459c78: var_c9f5190087459c78, #streakinfo: streakinfo, #cankillchain: cankillchain, #victim: victim, #var_ae2a12845c1ef7c1: var_ae2a12845c1ef7c1, #xpoverride: xpoverride, #pointsoverride: pointsoverride, #objweapon: objweapon, #ref: [ref, gettime()]
  };
  self.awardqueue[self.awardqueue.size] = awardinfo;
  thread flushmidmatchawardqueuewhenable();
}

function flushmidmatchawardqueue() {
  assert(!shouldqueuemidmatchaward(), "<dev string:x9a>");

  foreach(award in self.awardqueue) {
    givemidmatchaward(award.ref, award.objweapon, award.pointsoverride, award.xpoverride, award.var_ae2a12845c1ef7c1, award.victim, award.cankillchain, award.streakinfo, award.var_c9f5190087459c78, award.eventinfo);
  }

  self.awardqueue = [];
}

function flushmidmatchawardqueuewhenable() {
  self notify(#"hash_d9b706e0926153fc");
  self endon(#"hash_d9b706e0926153fc");
  self endon(#"disconnect");
  level endon(#"prematch_done");

  while(true) {
    if(!shouldqueuemidmatchaward()) {
      break;
    }

    waitframe();
  }

  thread flushmidmatchawardqueue();
}

function shouldqueuemidmatchaward(var_2a0df070ba5cb96a) {
  if(level.gameended) {
    return false;
  }

  if(getdvarint(@ "hash_9779e069cc4f5bc8", 0) > 0) {
    level.var_a661b06c70d4dc97 = getdvarint(@ "hash_9779e069cc4f5bc8", 0);
    setDvar(@ "hash_9779e069cc4f5bc8", 0);
  }

  if(isDefined(level.var_a661b06c70d4dc97)) {
    if(level.var_a661b06c70d4dc97 > 0) {
      level.var_a661b06c70d4dc97--;
      return true;
    }

    level.var_a661b06c70d4dc97 = undefined;
  }

  if(!player::isreallyalive(self)) {
    if(!var_2a0df070ba5cb96a || player::isinkillcam()) {
      if(!utility::isusingremote()) {
        return true;
      }
    }
  }

  return false;
}

function givemidmatchaward(ref, objweapon, pointsoverride, xpoverride, var_ae2a12845c1ef7c1, victim, cankillchain, streakinfo, var_c9f5190087459c78, eventinfo) {
  if(!isPlayer(self)) {
    return;
  }

  if(isai(self)) {
    return;
  }

  if(level.gameended) {
    isvalidevent = 0;

    if(isarray(ref)) {
      if(isnumber(level.gameendtime)) {
        if(ref[1] <= level.gameendtime) {
          isvalidevent = 1;
          ref = ref[0];
        }
      }
    } else if(isDefined(ref)) {
      isvalidevent = 1;
    }

    if(!isvalidevent) {
      return;
    }
  } else if(isarray(ref)) {
    ref = ref[0];
  }

  if(!isxhash(ref)) {
    assert(0, ref);
    ref = getxhash(ref);
  }

  if(shouldqueuemidmatchaward(var_ae2a12845c1ef7c1)) {
    queuemidmatchaward(ref, objweapon, pointsoverride, xpoverride, var_ae2a12845c1ef7c1, victim, cankillchain, streakinfo, var_c9f5190087459c78, eventinfo);
    return;
  }

  analyticslog::logevent_awardgained(ref);
  thread giveaward(ref, objweapon, pointsoverride, xpoverride, victim, cankillchain, streakinfo, var_c9f5190087459c78, eventinfo);
}

function addawardtoaarlist(ref) {
  if(level.aartracking.trackmedals || level.aartracking.var_f8b55c8fa205391) {
    assertmsg("<dev string:xdd>");
    return;
  }

  if(!isDefined(self.aarawards)) {
    self.aarawards = [];
    self.aarawardcount = 0;

    for(awardindex = 0; awardindex < 10; awardindex++) {
      struct = spawnStruct();
      self.aarawards[awardindex] = struct;
      struct.ref = "none";
      struct.count = 0;
    }
  }

  foreach(awardindex, awardinfo in self.aarawards) {
    if(awardinfo.ref == ref) {
      awardinfo.count++;
      self setplayerdata("common", "round", "awards", awardindex, "value", awardinfo.count);
      return;
    }
  }

  newpriority = level.var_413a3092a9fe127d[ref] ?? 0;

  for(insertindex = 0; insertindex < self.aarawards.size; insertindex++) {
    awardinfo = self.aarawards[insertindex];

    if(awardinfo.ref == "none") {
      break;
    }

    otherpriority = level.var_413a3092a9fe127d[awardinfo.ref] ?? 0;

    if(newpriority > otherpriority) {
      break;
    }
  }

  if(insertindex >= self.aarawards.size) {
    return;
  }

  for(listindex = self.aarawards.size - 2; listindex >= insertindex; listindex--) {
    newindex = listindex + 1;
    self.aarawards[newindex] = self.aarawards[listindex];
    awardinfo = self.aarawards[newindex];

    if(awardinfo.ref != "none") {
      self setplayerdata("common", "round", "awards", newindex, "award", getxhashhexname(awardinfo.ref));
      self setplayerdata("common", "round", "awards", newindex, "value", awardinfo.count);
    }
  }

  awardinfo = spawnStruct();
  self.aarawards[insertindex] = awardinfo;
  awardinfo.ref = ref;
  awardinfo.count = 1;
  self setplayerdata("common", "round", "awards", insertindex, "award", getxhashhexname(awardinfo.ref));
  self setplayerdata("common", "round", "awards", insertindex, "value", awardinfo.count);

  if(self.aarawardcount < 10) {
    self.aarawardcount++;
    self setplayerdata("common", "round", "awardCount", self.aarawardcount);
  }

  if(self.savedaarawards) {
    saveaarawards();
  }
}

function initaarawardlist() {
  self.aarawards = self.pers["aarAwards"];
  self.aarawardcount = self.pers["aarAwardCount"];

  if(isDefined(self.aarawards)) {
    return;
  }

  self setplayerdata("common", "round", "awardCount", 0);

  for(awardindex = 0; awardindex < 10; awardindex++) {
    self setplayerdata("common", "round", "awards", awardindex, "award", "none");
    self setplayerdata("common", "round", "awards", awardindex, "value", 0);
  }
}

function saveaarawardsonroundswitch() {
  level waittill(#"game_ended");

  foreach(player in level.players) {
    if(isDefined(player) && !isbot(player)) {
      player saveaarawards();
    }
  }
}

function saveaarawards() {
  self.pers["aarAwards"] = self.aarawards;
  self.pers["aarAwardCount"] = self.aarawardcount;
  self.savedaarawards = 1;
}

function function_5fb07a9941f6b818() {
  for(awardindex = 0; awardindex < self.aarawards.size; awardindex++) {
    awardinfo = self.aarawards[awardindex];
    pdref = self getplayerdata("<dev string:x154>", "<dev string:x15b>", "<dev string:x161>", awardindex, "<dev string:x168>");
    pdcount = self getplayerdata("<dev string:x154>", "<dev string:x15b>", "<dev string:x161>", awardindex, "<dev string:x16e>");
    assert(awardinfo.ref == pdref);
    assert(awardinfo.count == pdcount);
    println("<dev string:x174>" + awardindex + 1 + "<dev string:x17f>" + awardinfo.ref + "<dev string:x182>" + awardinfo.count);
  }
}

# /