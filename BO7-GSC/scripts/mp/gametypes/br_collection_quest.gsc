/********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\br_collection_quest.gsc
********************************************************/

#using scripts\common\math;
#using scripts\mp\gametypes\br_quest_util;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\teams;

#namespace br_collection_quest;

function init() {
  enabled = br_quest_util::registerquestcategory("collection", 0);

  if(!enabled) {
    return;
  }

  level.scr_br_collection_findpath = getdvarint(@ "scr_br_collection_findpath", 0) != 0;
  br_quest_util::registerremovequestinstance("collection", &col_removequestinstance);
  br_quest_util::registerquestlocale("collect_locale");
  br_quest_util::registerquestthink("collect_locale", &col_localethink_itemspawn, 3);
  br_quest_util::registerquestthink("collect_locale", &col_localethink_objectivevisibility, 0.2);
  br_quest_util::registerremovequestinstance("collect_locale", &col_removelocaleinstance);
  br_quest_util::registercreatequestlocale("collect_locale", &col_createquestlocale);
  br_quest_util::registercheckiflocaleisavailable("collect_locale", &col_checkiflocaleisavailable);
  br_quest_util::registerquestcircletick("collect_locale", &col_circletick);
  br_quest_util::getquestdata("collect_locale").nextid = 0;
}

function col_removequestinstance() {
  locale = br_quest_util::getquestinstancedata("collect_locale", self.team);
  locale hideuielements(self);
  br_quest_util::uiobjectivehidefromteam(self.team);

  foreach(player in teams::getteamdata(self.team, "players")) {
    objidpoolmanager::objective_playermask_hidefrom(locale.objectiveiconid, player);
  }

  br_quest_util::releaseteamonquest(self.team);
}

function takequestitem(pickupent) {
  br_quest_util::uiobjectiveshowtoteam("collection", self.team);
  instance = br_quest_util::createquestinstance("collection", self.team, pickupent.index, pickupent);
  instance.team = self.team;
  instance.startlocation = checkpoint(self.origin);
  instance br_quest_util::registerteamonquest(self.team, self);
  search_params = spawnStruct();
  search_params.searchfunc = "questPointsArray";
  search_params.searchcircleorigin = instance.startlocation;
  search_params.searchradiusmax = 10000;
  search_params.searchradiusmin = 0;
  search_params.searchradiusidealmax = 6000;
  search_params.searchradiusidealmin = 4000;
  search_params.mintime = 30;
  search_params.initialplayer = self;
  search_params.questtypes = 7;
  locale = instance br_quest_util::requestquestlocale("collect_locale", search_params);
  instance.totalcollecteditems = 0;

  foreach(player in teams::getteamdata(self.team, "players")) {
    player.collecteditems = 0;
  }

  locale updatelocaleplayerlist();
  locale updateusablestateall();
  locale showuielements(instance);
  br_quest_util::addquestinstance("collection", instance);
  br_quest_util::startteamcontractchallenge("collection", self, self.team);
  params = spawnStruct();
  params.excludedplayers = [];
  params.excludedplayers[0] = self;
  br_quest_util::displayteamsplash(self.team, "br_scavenger_quest_start_team", params);
  br_quest_util::displayplayersplash(self, "br_scavenger_quest_start_tablet_finder");
}

function updatelocaleplayerlist() {
  var_9afb25ce18d99f6d = [];

  foreach(instance in self.subscribedinstances) {
    team = instance.team;

    foreach(player in teams::getteamdata(team, "players")) {
      if(!isDefined(player)) {
        continue;
      }

      var_9afb25ce18d99f6d[var_9afb25ce18d99f6d.size] = player;
    }
  }

  self.playerlist = var_9afb25ce18d99f6d;
}

function updateusablestateall() {
  foreach(item in self.itemlist) {
    updateusablestate(item);
  }
}

function updateusablestate(item) {
  foreach(player in level.players) {
    if(arraycontains(self.playerlist, player)) {
      item enableplayeruse(player);
      item showtoplayer(player);
      continue;
    }

    item disableplayeruse(player);
  }
}

function showuielements(instance) {
  foreach(player in teams::getteamdata(instance.team, "players")) {
    game_utility::questcircle_showtoplayer(player);
    updatecollectionuiforplayer(instance, player);
  }
}

function updatecollectionui(instance) {
  foreach(player in teams::getteamdata(instance.team, "players")) {
    updatecollectionuiforplayer(instance, player);
  }
}

function updatecollectionuiforplayer(instance, player) {
  assert(isPlayer(player));
  player br_quest_util::uiobjectivesetparameter(instance.totalcollecteditems);
}

function determineobjectiveiconvisibility() {
  foreach(player in self.playerlist) {
    if(distance2d(player.origin, self.curorigin) > 0) {
      objidpoolmanager::objective_playermask_addshowplayer(self.objectiveiconid, player);
      continue;
    }

    objidpoolmanager::objective_playermask_hidefrom(self.objectiveiconid, player);
  }
}

function hideuielements(instance) {
  foreach(player in teams::getteamdata(instance.team, "players")) {
    game_utility::questcircle_hidefromplayer(player);
    player br_quest_util::uiobjectivehide();
  }
}

function findpoint() {
  point = self.curorigin + math::random_vector_2d() * randomintrange(0, 2900);
  point = checkpoint(point);
  point += (0, 0, 10);

  foreach(item in self.itemlist) {
    if(distance(item.origin, point) < 100) {
      return;
    }
  }

  if(level.scr_br_collection_findpath) {
    path = self.playerlist[0] findpath(self.curorigin, point, 0, 0);

    if(isDefined(path)) {
      return point;
    } else {
      return;
    }

    return;
  }

  return point;
}

function forcespawnitem() {
  if(isDefined(self.previouspoints) && self.previouspoints.size > 0) {
    point = self.previouspoints[0];
    self.previouspoints = arrayremove(self.previouspoints, self.previouspoints[0]);
    return;
  }

  for(index = 0; index < 30; index++) {
    point = findpoint();

    if(!isDefined(point)) {
      return point;
    }
  }
}

function spawnitem(point) {
  self.numitems++;
  stashlocation = spawn("script_model", point);
  stashlocation setModel("box_wooden_grenade_01");
  stashlocation makeusable();
  stashlocation setCursorHint("HINT_NOICON");
  stashlocation setuseholdduration("duration_short");
  stashlocation sethintdisplayfov(150);
  stashlocation setusefov(150);
  stashlocation setuserange(150);
  stashlocation setHintString(&"mp/scav_pickup_prompt");
  stashlocation setasgametypeobjective();
  stashlocation.locale = self;
  stashlocation thread stashthink();
  self.itemlist[self.itemlist.size] = stashlocation;
}

function stashthink() {
  self endon(#"death");
  self endon(#"hash_ae1b4b8bde6cbc98");

  while(true) {
    self waittill(#"trigger", player);
    thread usestash(player);
  }
}

function usestash(player) {
  locale = self.locale;
  instance = br_quest_util::getquestinstancedata("collection", player.team);

  if(isDefined(instance)) {
    self hide();
    self makeunusable();
    self.origin += (0, 0, -500);
    self delete();
    player.collecteditems++;
    instance.totalcollecteditems++;
    locale updatecollectionui(instance);
    locale.numitems -= 1;

    if(!isDefined(locale.previouspoints)) {
      locale.previouspoints = [];
    }

    locale.previouspoints[locale.previouspoints.size] = self.origin;
    locale.itemlist = arrayremove(locale.itemlist, self);

    if(instance.totalcollecteditems >= 10) {
      instance thread completecollectionquest(self);
    }
  }
}

function completecollectionquest(stash) {
  rewardtier = br_quest_util::getquestrewardtier(self.team);
  reward = br_quest_util::getquestplunderreward("collection", rewardtier);
  params = spawnStruct();
  missionid = br_quest_util::getquestindex("collection");
  params.packedbits = br_quest_util::packsplashparambits(missionid, rewardtier);
  br_quest_util::displayteamsplash(self.id, "br_scavenger_quest_complete", params);
  br_quest_util::giveteamplunderflat(self.team, reward);
  self.rewardorigin = stash.origin;
  self.rewardangles = stash.angles;
  self.result = "success";
  br_quest_util::removequestinstance();

  if(isDefined(level.var_fc75fca8fd97260a)) {
    level[[level.var_fc75fca8fd97260a]](self.team);
  }
}

function failcollectionquest() {
  br_quest_util::displayteamsplash(self.id, "br_scavenger_quest_circle_failure");
  self.result = "fail";
  br_quest_util::removequestinstance();
}

function col_checkiflocaleisavailable() {
  if(self.subscribedinstances.size < 4) {
    return 1;
  }

  return 0;
}

function col_createquestlocale(placement) {
  br_quest_util::getquestdata("collect_locale").nextid++;
  locale = br_quest_util::createlocaleinstance("collect_locale", "collection", "ColLoc:" + br_quest_util::getquestdata("collect_locale").nextid);
  locale.curorigin = placement.origin;
  locale col_createcircleobjectiveicon();
  locale.itemlist = [];
  locale game_utility::questcircle_create("Collection_Br", locale.curorigin, 2000);
  locale game_utility::questcircle_hidefromall();
  br_quest_util::addquestinstance("collect_locale", locale);
  return locale;
}

function col_createcircleobjectiveicon() {
  self.objectiveiconid = objidpoolmanager::requestobjectiveid(1);

  if(self.objectiveiconid != -1) {
    objidpoolmanager::objective_add_objective(self.objectiveiconid, "current", (0, 0, 0), "ui_mp_br_mapmenu_icon_scavengerhunt_tablet");
    objidpoolmanager::update_objective_position(self.objectiveiconid, self.curorigin);
    objidpoolmanager::update_objective_setbackground(self.objectiveiconid, 2);
    objidpoolmanager::objective_playermask_hidefromall(self.objectiveiconid);
    objidpoolmanager::objective_set_play_intro(self.objectiveiconid, 1);
    return;
  }

  println("<dev string:x24>");
}

function col_localethink_itemspawn() {
  if(!isDefined(self.numitems)) {
    self.numitems = 0;
    self.nextitem = 0;
  }

  if(self.nextitem % 3 == 0 || self.numitems < 5) {
    if(self.numitems < 15) {
      if(isDefined(self.nextpoint)) {
        spawnitem(self.nextpoint);
        self.nextpoint = undefined;
      } else {
        forcespawnitem();
      }
    }
  }

  self.nextitem++;
}

function col_localethink_objectivevisibility() {
  determineobjectiveiconvisibility();

  if(!isDefined(self.nextpoint)) {
    self.nextpoint = findpoint();
  }
}

function col_removelocaleinstance() {
  game_utility::questcircle_delete();
  self.playerlist = undefined;
  self.subscribedinstances = undefined;

  foreach(item in self.itemlist) {
    item notify(#"hash_ae1b4b8bde6cbc98");
    item hide();
    item makeunusable();
    item.origin += (0, 0, -500);
    item delete();
  }

  objidpoolmanager::returnobjectiveid(self.objectiveiconid);
}

function col_circletick(dangercircleorigin, dangercircleradius) {
  if(!isDefined(self.lastcircletick)) {
    self.lastcircletick = -1;
  }

  currenttime = gettime();

  if(self.lastcircletick == currenttime) {
    return;
  }

  self.lastcircletick = currenttime;
  dist = distance2d(self.curorigin, dangercircleorigin);

  if(dist > dangercircleradius) {
    foreach(instanceid in self.subscribedinstances) {
      br_quest_util::getquestinstancedata("collection", instanceid) failcollectionquest();
    }
  }
}

function checkpoint(point) {
  if(isnavmeshloaded()) {
    point = getclosestpointonnavmesh(point);
  }

  return point;
}