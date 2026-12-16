/********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\robj_ui.gsc
********************************************/

#using script_1aadb848a02a4cf5;
#using script_49e4a4c208f44b76;
#using scripts\mp\gameobjects;
#using scripts\mp\objidpoolmanager;

#namespace robj_ui;

function function_1fda9f4f027c2cf3(player) {
  player setclientomnvar("ui_securing", 0);
  player setclientomnvar("ui_securing_progress", 0);
}

function starthacking(player) {
  player setclientomnvar("ui_securing", 26);
  player setclientomnvar("ui_securing_progress", 0);
}

function function_f19a15bd598a6bea(player, progress) {
  player setclientomnvar("ui_securing_progress", progress);
}

function stophacking(player) {
  player setclientomnvar("ui_securing", 0);
}

function function_ae96f9bb6ab7f2f8() {
  setomnvar("ui_bomb_owner_team", -1);
  setomnvar("ui_bomb_timer_endtime", 0);
  setomnvar("ui_objective_timer_stopped", 0);
}

function startcapture(team, endtimems, paused) {
  setomnvar("ui_bomb_timer_endtime", endtimems);

  if(paused) {
    setomnvar("ui_objective_timer_stopped", 1);
  } else {
    setomnvar("ui_objective_timer_stopped", 0);
  }

  if(team == "allies") {
    setomnvar("ui_bomb_owner_team", 2);
    return;
  }

  setomnvar("ui_bomb_owner_team", 1);
}

function function_cee4f50a29798dab() {
  setomnvar("ui_objective_timer_stopped", 1);
}

function function_8c31e99f3cffd44a() {
  setomnvar("ui_objective_timer_stopped", 0);
}

function function_63c928de53b81212(player) {
  uid = "SECURE_REACH_UID";
  ui_key = "SECURE_REACH";
  player start_objective(uid, ui_key);
}

function function_4d33ef19991b352d(player) {
  uid = "SECURE_REACH_UID";
  player complete_objective(uid);
}

function function_29ded81d838b99f1(player) {
  uid = "SECURE_FIND_UID";
  ui_key = "SECURE_FIND";
  player start_objective(uid, ui_key);
}

function function_e97154b8d8fd073e(player) {
  uid = "SECURE_FIND_UID";
  player complete_objective(uid);
}

function function_9860302b02a6f5c6(player) {
  uid_reach = "SECURE_REACH_UID";
  player clear_objective(uid_reach);
  uid_find = "SECURE_FIND_UID";
  player clear_objective(uid_find);
}

function detectplayerinsidequestcircle(player) {
  player notify(#"hash_ca990f0ff7ea449b");
  player endon(#"hash_ca990f0ff7ea449b");
  player endon(#"disconnect");

  while(!isDefined(level.robj_quest)) {
    waitframe();
  }

  quest_circle_origin = level.robj_quest game_utility::questcircle_getorigin();

  while(true) {
    if(distance2d(quest_circle_origin, player.origin) < 512) {
      player setclientomnvar("ui_quest_circle_opacity_change", 1);
      function_a61934df767b7a5c(player);
      function_4d33ef19991b352d(player);
      function_29ded81d838b99f1(player);
    } else {
      function_45b593ede807aae8(player);
      player setclientomnvar("ui_quest_circle_opacity_change", 0);
    }

    waitframe();
  }
}

function function_c6d3f91936fa8d71(player) {
  namespace_4c5fce57fb970de0::player_init(player, "ObjectiveTracker", "scripted_widget_objective_tracker_jup_robj", 47, 383);
}

function start_objective(uid, ui_key) {
  completed = 0;
  var_864f0a774f5e3e30 = isDefined(self.objective_tracker) && isDefined(self.objective_tracker.objectives[uid]);

  if(isDefined(self.objective_tracker)) {
    if(!var_864f0a774f5e3e30) {
      self.objective_tracker.next_uid = uid;
      namespace_4c5fce57fb970de0::add_objective(uid, undefined, undefined, ui_key, completed);
    }
  }
}

function complete_objective(uid) {
  var_864f0a774f5e3e30 = isDefined(self.objective_tracker) && isDefined(self.objective_tracker.objectives[uid]);

  if(var_864f0a774f5e3e30 && !self.objective_tracker.objectives[uid].is_completed) {
    namespace_4c5fce57fb970de0::on_objective_complete(uid, 1);
  }
}

function clear_objective(uid) {
  var_1050e0459943c8f0 = isDefined(self.objective_tracker) && isDefined(self.objective_tracker.objectives[uid]);

  if(var_1050e0459943c8f0) {
    namespace_4c5fce57fb970de0::remove_objective(uid);
  }
}

function function_b13da111c6bcdb40() {
  current_obj = undefined;

  if(isDefined(self.objective_tracker) && isDefined(self.objective_tracker.next_uid)) {
    next_uid = self.objective_tracker.next_uid;
  }

  if(isDefined(next_uid) && isDefined(self.objective_tracker.objectives[next_uid])) {
    current_obj = self.objective_tracker.objectives[next_uid];
  }

  return current_obj;
}

function function_f6f52c75e5b02c9() {
  visibility = 0;

  foreach(objective in level.current_objectives) {
    scriptablename = "";

    if(isDefined(objective.scriptable) && isDefined(objective.scriptable.type)) {
      scriptablename = objective.scriptable.type;
    }

    if(scriptablename == "mp_secure_outdoor_objective_01" || scriptablename == "mp_secure_indoor_objective_01") {
      visibility = 1;
      break;
    }
  }

  self setclientomnvar("ui_secure_overlay_active", visibility);
}

function function_5117d066222d4bc2() {
  if(!(isDefined(self) && isDefined(self.objective_tracker) && isDefined(self.objective_tracker.objectives))) {
    return;
  }

  self.objective_tracker.var_6d4c835bb3019325 = level.framedurationseconds;
  current_obj = function_b13da111c6bcdb40();

  if(isDefined(current_obj)) {
    if(!isDefined(self.objective_tracker.active_uid)) {
      namespace_4c5fce57fb970de0::function_cfd35a1d757761ed(current_obj.uid, current_obj.ui_key, current_obj.is_completed, current_obj.is_successful);
    } else if(self.objective_tracker.active_uid != current_obj.uid) {
      namespace_4c5fce57fb970de0::function_5ed9e57658a48212();
    } else if(self.objective_tracker.active_completed != current_obj.is_completed) {
      if(current_obj.is_completed) {
        namespace_4c5fce57fb970de0::function_a119c385540b5a9b(current_obj.is_successful);
      }
    }
  } else if(isDefined(self.objective_tracker.active_uid)) {
    namespace_4c5fce57fb970de0::function_5ed9e57658a48212();
  }

  function_f6f52c75e5b02c9();
}

function function_344620f30a10644d(origin, type) {
  marker_type = function_5ca803e4bfc3b13(type);
  marker = gameobjects::createobjidobject(function_5f3d6d464ae58ac3(origin), "neutral", (0, 0, 0), undefined, "all", 0);
  marker.iconname = "";
  objidpoolmanager::update_objective_setbackground(marker.objidnum, 0);

  if(!isDefined(level.var_ff8c75ecb684b728)) {
    level.var_ff8c75ecb684b728 = [];
  }

  level.var_ff8c75ecb684b728[marker_type] = marker;
}

function function_3a4dc47f7b40531e(origin, type) {
  marker = function_b63fff028e38a5cf(type);
  objidpoolmanager::update_objective_position(marker.objidnum, function_5f3d6d464ae58ac3(origin));
}

function function_197417edb07e5eef(type, optionalobjective) {
  marker = function_b63fff028e38a5cf(type);
  objective = level.current_objectives[0];

  if(isDefined(optionalobjective)) {
    objective = optionalobjective;
  }

  objidpoolmanager::update_objective_position(marker.objidnum, function_5f3d6d464ae58ac3(objective.curorigin));
}

function function_a61934df767b7a5c(player) {
  player.var_79335a25370b6866 = 1;
  function_baad411123aff5e3(player, "obscured");
  function_52ac37be091e08f(player, "on_point");

  if(level.current_objectives.size > 1) {
    function_52ac37be091e08f(player, "on_point_2");
  }
}

function function_45b593ede807aae8(player) {
  if(player.var_79335a25370b6866) {
    return;
  }

  function_52ac37be091e08f(player, "obscured");
  function_baad411123aff5e3(player, "on_point");

  if(level.current_objectives.size > 1) {
    function_baad411123aff5e3(player, "on_point_2");
  }
}

function function_8003ef44ab00fe5() {
  if(!isDefined(level.var_ff8c75ecb684b728)) {
    return;
  }

  foreach(player in level.players) {
    player notify(#"hash_ca990f0ff7ea449b");
    player.var_79335a25370b6866 = 0;
    player setclientomnvar("ui_secure_overlay_active", 0);
  }

  function_baad411123aff5e3(level.players, "obscured");
  function_baad411123aff5e3(level.players, "on_point");

  if(level.current_objectives.size > 1) {
    function_baad411123aff5e3(level.players, "on_point_2");
  }
}

function function_52ac37be091e08f(players, type) {
  marker = function_b63fff028e38a5cf(type);

  if(!isarray(players)) {
    players = [players];
  }

  foreach(player in players) {
    objidpoolmanager::objective_playermask_addshowplayer(marker.objidnum, player);
  }
}

function function_baad411123aff5e3(players, type) {
  marker = function_b63fff028e38a5cf(type);

  if(!isarray(players)) {
    players = [players];
  }

  foreach(player in players) {
    objidpoolmanager::objective_playermask_hidefrom(marker.objidnum, player);
  }
}

function function_70eef1e633207b36(type) {
  marker = function_b63fff028e38a5cf(type);
  objidpoolmanager::update_objective_icon(marker.objidnum, "icon_waypoint_locked");
  objidpoolmanager::update_objective_setbackground(marker.objidnum, 0);
}

function function_8183a85d0612c9a(type) {
  marker = function_b63fff028e38a5cf(type);
  objidpoolmanager::update_objective_icon(marker.objidnum, "jup_ui_map_icon_obj_bg");
  objidpoolmanager::update_objective_setbackground(marker.objidnum, 0);
}

function function_c769c485e4258910(type, time) {
  marker = function_b63fff028e38a5cf(type);

  if(time == 0) {
    objidpoolmanager::objective_show_progress(marker.objidnum, 0);
    return;
  }

  marker thread gameobjects::function_d7321ef757ecefd7(time);
}

function function_98c7aed2f3ef9b64(type, dointro, dooutro) {
  marker = function_b63fff028e38a5cf(type);
  objidpoolmanager::objective_set_play_intro(marker.objidnum, dointro);
  objidpoolmanager::objective_set_play_outro(marker.objidnum, dooutro);
}

function function_ffdcc8cd52a7e00f(type, bgtype) {
  marker = function_b63fff028e38a5cf(type);
  objidpoolmanager::update_objective_setbackground(marker.objidnum, bgtype);
}

function function_5f3d6d464ae58ac3(origin) {
  return origin + (0, 0, 80);
}

function function_b63fff028e38a5cf(type) {
  marker_type = function_5ca803e4bfc3b13(type);
  return level.var_ff8c75ecb684b728[marker_type];
}

function function_5ca803e4bfc3b13(marker_type) {
  if(!isDefined(marker_type)) {
    return "obscured";
  }

  return marker_type;
}