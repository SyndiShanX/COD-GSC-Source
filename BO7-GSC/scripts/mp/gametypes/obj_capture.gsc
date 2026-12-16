/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\obj_capture.gsc
************************************************/

#using scripts\common\utility;
#using scripts\mp\gameobjects;

#namespace obj_capture;

function init() {
  settings = spawnStruct();
  settings.pickuptime = 0.5;
  settings.usetextfriendly = &"mp/returning_flag";
  settings.usetextenemy = &"mp/grabbing_flag";
  settings.onpickupfn = &onobjectpickup;
  settings.ondropfn = &onobjectdrop;
  settings.onresetfn = &onobjectreset;
  settings.ondelivered = &onobjectdelivered;
  settings.pickupicon = "waypoint_capture_take";
  settings.delivertime = 0.5;
  level.objectivesettings["ctf"] = settings;
}

function createcaptureobjective(objectname, team, settings = level.objectivesettings["ctf"]) {
  carryobj = createcarryobject(objectname, team, settings);
  goal = creategoal(carryobj.visuals[0].target, carryobj, team, settings);
  carryobj.goal = goal;
}

function createcarryobject(objectname, team, settings) {
  objectvisuals = getEnt(objectname, #targetname);

  if(!isDefined(objectvisuals)) {
    utility::error("No model named " + objectname + " found!");
    return;
  }

  trigger = spawn("trigger_radius", objectvisuals.origin, 0, 96, 120);
  object = gameobjects::createcarryobject(team, trigger, [objectvisuals], (0, 0, 85));
  object gameobjects::setteamusetime("friendly", settings.pickuptime);
  object gameobjects::setteamusetime("enemy", settings.pickuptime);
  object gameobjects::setteamusetext("enemy", settings.usetextfriendly);
  object gameobjects::setteamusetext("friendly", settings.usetextenemy);
  object gameobjects::allowcarry("enemy");
  object gameobjects::setobjectivestatusicons(settings.pickupicon, settings.pickupicon);
  object gameobjects::setvisibleteam("enemy");
  object.objidpingfriendly = 1;
  object.allowweapons = 1;
  object.onpickup = settings.onpickupfn;
  object.onpickupfailed = settings.onpickupfailfn;
  object.ondrop = settings.ondropfn;
  object.onreset = settings.onresetfn;
  object.settings = settings;

  if(!isDefined(settings.carrymodel)) {
    settings.carrymodel = objectvisuals.model;
  }

  object setnodeploy(1);
  object setnonstick(1);
  return object;
}

function creategoal(goalname, var_4c7cfabdbae593bd, team, settings) {
  goaltrigger = getEnt(goalname, #targetname);

  if(!isDefined(goaltrigger)) {
    utility::error("No goal trigger named " + goaltrigger + " found!");
    return;
  }

  goal = gameobjects::createuseobject(team, goaltrigger, [], (0, 0, 85));
  goal gameobjects::allowuse("enemy");
  goal gameobjects::setvisibleteam("any");
  goal gameobjects::setobjectivestatusicons("waypoint_blitz_defend", "waypoint_blitz_goal");
  goal gameobjects::setusetime(settings.delivertime);
  goal gameobjects::setkeyobject(var_4c7cfabdbae593bd);
  goal.onuse = settings.ondelivered;
  goal.settings = settings;
  return goal;
}

function onobjectpickup(player, playervo, defused) {
  if(player.team == gameobjects::getownerteam()) {
    gameobjects::returnhome();
    return;
  }

  player attachobjecttocarrier(self.settings.carrymodel);
  gameobjects::setvisibleteam("any");
  gameobjects::setobjectivestatusicons("waypoint_capture_kill", "waypoint_escort");
}

function onobjectdrop(player) {
  gameobjects::allowcarry("any");
  gameobjects::setvisibleteam("any");
  gameobjects::setobjectivestatusicons("waypoint_capture_recover", "waypoint_capture_take");
}

function returnaftertime() {
  if(!isDefined(self.settings.returntime)) {
    return;
  }

  self endon(#"picked_up");
  wait self.settings.returntime;
  gameobjects::returnhome();
}

function onobjectreset() {}

function onobjectdelivered(player) {
  self.keyobject gameobjects::allowcarry("none");
  self.keyobject gameobjects::setvisibleteam("none");
  player detachobjectifcarried();
  gameobjects::deleteuseobject();
}

function attachobjecttocarrier(objectmodelname) {
  self attach(objectmodelname, "tag_stowed_back3", 1);
  self.carriedobject = objectmodelname;
}

function detachobjectifcarried() {
  if(isDefined(self.carriedobject)) {
    self detach(self.carriedobject, "tag_stowed_back3");
    self.carriedobject = undefined;
  }
}

function onplayerkilled(einflictor, attacker, idamage, smeansofdeath, objweapon, vdir, shitloc, psoffsettime, deathanimduration, killid) {
  detachobjectifcarried();
}