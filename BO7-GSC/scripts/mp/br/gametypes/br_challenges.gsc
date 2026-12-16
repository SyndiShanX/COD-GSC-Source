/*****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_challenges.gsc
*****************************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ae_utility;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_code;
#using scripts\mp\challenges;

#namespace br_challenges;

function init() {
  if(!isbrgamemode()) {
    return;
  }

  if(!challenges::challengesenabled()) {
    return;
  }

  level.var_283a0816be2c2063 = {};
  level.var_c6c529ad6eb57922 = [];
  activity_common::function_2dd4f07fa5c3e911("ActivitySuccess", &function_9bbe799f77e34961);
  registerchallenge("br_mastery_fiveContracts", &fivecontracts);
  registerchallenge("br_mastery_pointBlank_airstrike", &pointblank_airstrike);
  registerchallenge("br_mastery_pointBlank_tomahawk", &pointblank_tomahawk);
  registerchallenge("br_mastery_c4VehicleMultKill", &c4vehiclemultkill);
  registerchallenge("br_mastery_ghostRideWhip", &ghostridewhip);
  registerchallenge("br_mastery_roundKillExecute", &roundkillexecute);
}

function registerchallenge(challengeref, challengefunc) {
  if(!isDefined(level.br_challenges)) {
    level.br_challenges = [];
  }

  assert(!isDefined(level.br_challenges[challengeref]), "<dev string:x24>" + challengeref + "<dev string:x33>");
  level.br_challenges[challengeref] = challengefunc;
}

function challengeevaluator(challengeref, paramstruct) {
  assert(isDefined(challengeref));

  if(!isDefined(level.br_challenges)) {
    return;
  }

  challengefunc = level.br_challenges[challengeref];

  if(isDefined(challengefunc)) {
    self thread[[challengefunc]](challengeref, paramstruct);
  }
}

function awardmasterychallenge(challengeref) {
  if(getdvarint(@ "hash_ad789c41a11e3f59", 0)) {
    iprintlnbold("Mastery Challenge: " + challengeref + " completed!");
  }

  challenges::function_37e945722d6497f3(self, challengeref);
}

function private function_9bbe799f77e34961(params) {
  activityinstance = self;

  if(!activityinstance) {
    return;
  }

  activitycategory = activityinstance.category;

  if(!isDefined(activitycategory)) {
    return;
  }

  players = params.playerlist;

  if(!players || players.size == 0) {
    return;
  }

  switch (activitycategory) {
    case #"hash_27add1a9d9ceb679":
      function_b76827f573c6a9f5(players, activityinstance);
      return;
    case #"hash_1bb9449b7ff55668":
    case #"hash_29d330d0a06d5678":
    case #"hash_91e7eea22d75682b":
      function_75a7b7237dc12b8a(activityinstance);
      return;
    default:
      return;
  }
}

function function_75a7b7237dc12b8a(activityinstance) {
  var_86737cbe11bf496e = activity_instance_common::function_9b599023b3237e1a(activityinstance);

  if(utility::issharedfuncdefined(#"challenges", #"hash_8c96973f38ba6767")) {
    activityindex = utility::callsharedfunc(#"challenges", #"hash_8c96973f38ba6767", activityinstance);
  } else {
    activityindex = challenges::function_b023f79a238af6c2(activityinstance.type);
  }

  if(activityinstance.missionstarttime) {
    var_725b4aa1a1c7d5f9 = int((gettime() - activityinstance.missionstarttime) * 0.001);
  }

  assert(isDefined(activityindex), "<dev string:x46>" + activityinstance.type + "<dev string:x73>");

  if(!isDefined(activityindex)) {
    return;
  }

  activitytype = challenges::function_a23641f33e985edb(0, activityindex);

  foreach(player in var_86737cbe11bf496e) {
    challenges::function_918534454a508804(player, activitytype, var_725b4aa1a1c7d5f9);
  }
}

function private function_b76827f573c6a9f5(players, activityinstance) {
  aeeventname = #"wz_mission_complete";
  eventdata = function_ace61864e40cc0ec();
  eventdata.eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"hash_9a5470bfcec63e3")] = function_1b3d249a8c06e991(activityinstance.type);

  foreach(player in players) {
    if(!isPlayer(player)) {
      continue;
    }

    challenges::function_ee4471f0d17f1d51(eventdata.aeeventid, eventdata.eventparams);

    player function_2e45314624fdfdb8(eventdata.aeeventid, eventdata.eventparams);
  }
}

function private function_1b3d249a8c06e991(missiontype) {
  var_853789b60b7ea319 = 0;
  var_d03ff6f30249c85c = function_23770661dbfe62d9();

  if(!isDefined(var_d03ff6f30249c85c[missiontype])) {
    println("<dev string:x90>" + missiontype);
    return var_853789b60b7ea319;
  }

  var_853789b60b7ea319 = challenges::function_a23641f33e985edb(var_853789b60b7ea319, var_d03ff6f30249c85c[missiontype]);
  return var_853789b60b7ea319;
}

function private function_23770661dbfe62d9() {
  if(level.var_283a0816be2c2063.var_85f85b6121529b91 && level.var_283a0816be2c2063.var_85f85b6121529b91.size != 0) {
    return level.var_283a0816be2c2063.var_85f85b6121529b91;
  }

  var_85f85b6121529b91 = [];
  var_85f85b6121529b91["REV_BONGO_MASON_ONE"] = ae_utility::function_2d1565a236387b2(#"hash_9a5470bfcec63e3", #"hash_b8c4c356a834731");
  var_85f85b6121529b91["REV_BONGO_MASON_TWO"] = ae_utility::function_2d1565a236387b2(#"hash_9a5470bfcec63e3", #"hash_b8c49356a834218");
  var_85f85b6121529b91["REV_BONGO_MASON_THREE"] = ae_utility::function_2d1565a236387b2(#"hash_9a5470bfcec63e3", #"hash_b8c4a356a8343cb");
  var_85f85b6121529b91["REV_BONGO_KAGAN_ONE"] = ae_utility::function_2d1565a236387b2(#"hash_9a5470bfcec63e3", #"hash_a0c2e90871f7777d");
  var_85f85b6121529b91["BONGO_OPERATOR_MISSION_5"] = ae_utility::function_2d1565a236387b2(#"hash_9a5470bfcec63e3", #"hash_a0c2e60871f77264");
  var_85f85b6121529b91["REV_BONGO_KAGAN_THREE"] = ae_utility::function_2d1565a236387b2(#"hash_9a5470bfcec63e3", #"hash_a0c2e70871f77417");
  var_85f85b6121529b91["REV_BONGO_DEMPSEY_ONE"] = ae_utility::function_2d1565a236387b2(#"hash_9a5470bfcec63e3", #"dempsey_1");
  var_85f85b6121529b91["REV_BONGO_DEMPSEY_TWO"] = ae_utility::function_2d1565a236387b2(#"hash_9a5470bfcec63e3", #"dempsey_2");
  var_85f85b6121529b91["REV_BONGO_DEMPSEY_THREE"] = ae_utility::function_2d1565a236387b2(#"hash_9a5470bfcec63e3", #"dempsey_3");
  level.var_283a0816be2c2063.var_85f85b6121529b91 = var_85f85b6121529b91;
  return level.var_283a0816be2c2063.var_85f85b6121529b91;
}

function private function_ace61864e40cc0ec() {
  aeeventname = #"wz_mission_complete";

  if(level.var_c6c529ad6eb57922[aeeventname] && level.var_c6c529ad6eb57922[aeeventname].eventparams.size != 0) {
    return level.var_c6c529ad6eb57922[aeeventname];
  }

  level.var_c6c529ad6eb57922[aeeventname] = {};
  aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
  level.var_c6c529ad6eb57922[aeeventname].aeeventid = aeeventid;
  gamemode = challenges::getchallengegamemode();
  gametype = challenges::function_9edd00e9e48c0821();
  level.var_c6c529ad6eb57922[aeeventname].eventparams = [];
  level.var_c6c529ad6eb57922[aeeventname].eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"version")] = 1;
  level.var_c6c529ad6eb57922[aeeventname].eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"gamemode")] = gamemode;
  level.var_c6c529ad6eb57922[aeeventname].eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"gametype")] = gametype;
  level.var_c6c529ad6eb57922[aeeventname].eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"hash_9a5470bfcec63e3")] = 0;
  return level.var_c6c529ad6eb57922[aeeventname];
}

function fivecontracts(challengeref, paramstruct) {
  if(!isDefined(self.team)) {
    return;
  }

  if(utility::get_int_or_0(self.brmissionscompleted) < 5) {
    return;
  }

  var_8fa435c114d34294 = isDefined(level.gulag) && !level.gulag.shutdown;

  foreach(player in level.teamdata[self.team]["players"]) {
    if(!player::isreallyalive(player)) {
      return;
    }

    if(var_8fa435c114d34294 && player br_public::isplayerinorgoingtogulag()) {
      return;
    }
  }

  awardmasterychallenge(challengeref);
}

function pointblank_airstrike(challengeref, paramstruct) {
  plane = paramstruct.plane;
  targetsite = paramstruct.targetsite;

  if(!(isDefined(plane) && isDefined(plane.airstrikeid) && isDefined(plane.streakinfo) && isDefined(targetsite))) {
    return;
  }

  streakinfo = plane.streakinfo;

  if(distancesquared(self.origin, targetsite) > squared(432)) {
    return;
  }

  self endon(#"death_or_disconnect");
  self notify(#"hash_ccf18229b13419ef");
  self endon(#"hash_ccf18229b13419ef");
  level utility::waittill_any_timeout(10, "airstrike_finished_" + plane.airstrikeid);

  if(!player::isreallyalive(self)) {
    return;
  }

  if(getdvarint(@ "hash_ad789c41a11e3f59", 0)) {
    iprintlnbold("<dev string:xa7>" + challengeref + "<dev string:xbb>" + streakinfo.kills);
  }

  if(streakinfo.kills >= 3) {
    awardmasterychallenge("br_mastery_pointBlankStreakKill");
  }
}

function pointblank_tomahawk(challengeref, paramstruct) {
  instreak = paramstruct.streakinfo;
  targetsite = paramstruct.targetsite;

  if(!isDefined(instreak)) {
    return;
  }

  if(!isDefined(targetsite)) {
    return;
  }

  if(distancesquared(self.origin, targetsite) > squared(432)) {
    return;
  }

  self endon(#"death_or_disconnect");
  self notify(#"hash_62733e82fe9ec1df");
  self endon(#"hash_62733e82fe9ec1df");
  utility::waittill_any_timeout(20, "cluster_strike_finished");

  if(!player::isreallyalive(self)) {
    return;
  }

  if(getdvarint(@ "hash_ad789c41a11e3f59", 0)) {
    iprintlnbold("<dev string:xa7>" + challengeref + "<dev string:xbb>" + instreak.kills);
  }

  if(instreak.kills >= 3) {
    awardmasterychallenge("br_mastery_pointBlankStreakKill");
  }
}

function c4vehiclemultkill(challengeref, paramstruct) {
  meansofdeath = paramstruct.meansofdeath;
  inflictor = paramstruct.inflictor;

  if(!isDefined(meansofdeath) || meansofdeath != "MOD_EXPLOSIVE") {
    return;
  }

  if(!isvalidinflictorc4vehicle(inflictor)) {
    return;
  }

  self endon(#"disconnect");
  level endon(#"game_ended");
  self notify(#"updatec4vehiclemultkill");
  self endon(#"updatec4vehiclemultkill");

  if(!isDefined(self.recentc4vehiclekillcount)) {
    self.recentc4vehiclekillcount = 0;
  }

  self.recentc4vehiclekillcount++;
  wait 4;

  if(getdvarint(@ "hash_ad789c41a11e3f59", 0) && isDefined(self.recentc4vehiclekillcount)) {
    iprintlnbold("<dev string:xa7>" + challengeref + "<dev string:xbb>" + self.recentc4vehiclekillcount);
  }

  if(self.recentc4vehiclekillcount >= 3) {
    awardmasterychallenge(challengeref);
    cooperator = c4vehiclecooperator(inflictor);
    issameteam = isDefined(cooperator) && isDefined(cooperator.team) && isDefined(self.team) && cooperator.team == self.team;

    if(issameteam) {
      cooperator awardmasterychallenge(challengeref);
    }
  }

  self.recentc4vehiclekillcount = undefined;
}

function isvalidinflictorc4vehicle(inflictor) {
  if(!isDefined(inflictor)) {
    return false;
  }

  if(isDefined(inflictor vehicle::get_ref()) && inflictor.classname == "script_vehicle" && !inflictor vehicle_code::vehicle_is_stopped()) {
    children = inflictor getlinkedchildren();

    foreach(child in children) {
      if(child.weapon_name == "c4_mp") {
        return true;
      }
    }
  } else if(inflictor.weapon_name == "c4_mp") {
    parent = inflictor getlinkedparent();

    if(isDefined(parent) && isDefined(parent vehicle::get_ref()) && inflictor.classname == "script_vehicle" && !parent vehicle_code::vehicle_is_stopped()) {
      return true;
    }
  }

  return false;
}

function c4vehiclecooperator(inflictor) {
  if(isDefined(inflictor) && isDefined(inflictor.weapon_name) && inflictor.weapon_name == "c4_mp") {
    parent = inflictor getlinkedparent();

    if(isDefined(parent)) {
      return parent.owner;
    }
  }
}

function roundkillexecute(challengeref, paramstruct) {
  awardmasterychallenge("br_mastery_roundKillExecute");
}

function ghostridewhip(challengeref, paramstruct) {
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(!isDefined(self)) {
    return;
  }

  exitdriver = paramstruct.exitdriver;
  maderecentkill = paramstruct.maderecentkill;

  if(exitdriver) {
    if(self.hasexiteddriver && self.recentghostridekillcount != 0) {
      return;
    }

    self.hasexiteddriver = 1;
  }

  if(!self.hasexiteddriver) {
    return;
  }

  self notify(#"ghostridewhip");
  self endon(#"ghostridewhip");

  if(!isDefined(self.recentghostridekillcount)) {
    self.recentghostridekillcount = 0;
  }

  if(maderecentkill) {
    self.recentghostridekillcount++;
  }

  wait 4;

  if(!isDefined(self)) {
    return;
  }

  if(self.recentghostridekillcount >= 3) {
    awardmasterychallenge(challengeref);
  }

  self.recentghostridekillcount = undefined;
  self.hasexiteddriver = undefined;
}