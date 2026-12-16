/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5dfa1fb6b030bdcb.gsc
**********************************************/

#using scripts\common\utility;
#using scripts\mp\objidpoolmanager;

#namespace ftue_objectives;

function function_50101ec1259fbc62() {
  level.var_1afaf008da6600ee = spawnStruct();
  level.var_1afaf008da6600ee.waypoints = [];
  function_1ab164ff42ef39b5();
}

function private function_1ab164ff42ef39b5() {
  utility::add_fx("ftue_objectives_waypoint_fx", "vfx_misc_ftue_ring_01");
}

function function_518a2916085fd4f8(objectiveposition = (0, 0, 0), labeltext, icon, zoffset, owner, showwaypoint) {
  waypointdata = spawnStruct();
  waypointdata.showwaypoint = istrue(showwaypoint);
  waypointdata.position = objectiveposition;
  waypointdata.owner = owner;
  objectiveid = function_59a71a8bcb39f0bf(labeltext, icon, zoffset, undefined, owner, waypointdata);
  objective_position(objectiveid, objectiveposition);
  return objectiveid;
}

function function_86cc57c1dfabee84(objectivetarget, labeltext, icon, zoffset, owner, showwaypoint) {
  waypointdata = spawnStruct();
  waypointdata.showwaypoint = istrue(showwaypoint);
  waypointdata.position = objectivetarget.origin;
  waypointdata.owner = owner;
  team = undefined;

  if(isPlayer(objectivetarget)) {
    team = objectivetarget.team;
  }

  objectiveid = function_59a71a8bcb39f0bf(labeltext, icon, zoffset, team, owner, waypointdata);
  objective_onentity(objectiveid, objectivetarget);
  objectivetarget.objectiveid = objectiveid;
  return objectiveid;
}

function private function_59a71a8bcb39f0bf(labeltext, icon, zoffset, team, owner, waypointdata) {
  objectiveid = objidpoolmanager::requestobjectiveid(1);
  objective_state(objectiveid, "current");
  objective_icon(objectiveid, icon);
  objective_setminimapiconsize(objectiveid, "icon_regular");
  objective_setbackground(objectiveid, 1);
  objective_setshowdistance(objectiveid, !isDefined(team));
  objective_setfadedisabled(objectiveid, 1);

  if(isDefined(labeltext)) {
    objective_setlabel(objectiveid, labeltext);
  }

  objective_setzoffset(objectiveid, zoffset);
  objective_setwidget(objectiveid, "mobileftueobjective");

  if(isDefined(team)) {
    objective_setownerteam(objectiveid, team);
    objective_addalltomask(objectiveid);
  }

  if(isDefined(owner)) {
    objective_removeallfrommask(objectiveid);
    objective_addclienttomask(objectiveid, owner);
    objective_showtoplayersinmask(objectiveid);
    owner thread function_47906576fa902f3a(objectiveid);
  }

  if(waypointdata.showwaypoint) {
    function_5ec61a7725483c58(objectiveid, waypointdata);
  }

  return objectiveid;
}

function private function_5ec61a7725483c58(objectiveid, waypointdata) {
  assert(isDefined(waypointdata.owner), "<dev string:x24>");
  waypoint = spawnfxforclient(utility::getfx("ftue_objectives_waypoint_fx"), waypointdata.position, waypointdata.owner);
  triggerfx(waypoint);
  level.var_1afaf008da6600ee.waypoints[objectiveid] = waypoint;
}

function function_ed97408344737f10(objectivetarget) {
  function_ecadaaabe4a83e9b(objectivetarget.objectiveid);
}

function function_ecadaaabe4a83e9b(objectiveid) {
  if(!objidpoolmanager::function_1eca7bd1a3a49a4d(objectiveid)) {
    level notify("ftue_objective_removed_" + objectiveid);
    objidpoolmanager::returnobjectiveid(objectiveid);
    function_9be5d16ac42058e(objectiveid);
  }
}

function private function_9be5d16ac42058e(objectiveid) {
  if(!isDefined(level.var_1afaf008da6600ee.waypoints[objectiveid])) {
    return;
  }

  level.var_1afaf008da6600ee.waypoints[objectiveid] delete();
}

function private function_47906576fa902f3a(objectiveid) {
  player = self;
  player endon(#"disconnect");
  level endon(#"game_ended");
  level endon("ftue_objective_removed_" + objectiveid);
  player utility::waittill_any_return("currentContextualTipCompleted", "currentContextualTipAborted");
  function_9be5d16ac42058e(objectiveid);
}