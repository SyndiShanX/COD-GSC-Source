/*******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\objidpoolmanager.gsc
*******************************************/

#using script_194f8050b4a6d3a1;
#using script_60e83c26eb0cc317;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace objidpoolmanager;

function autoexec init() {
  objectiveidpool = spawnStruct();
  objectiveidpool.active = [];
  objectiveidpool.reclaimed = [];
  objectiveidpool.reserved = [];
  objectiveidpool.index = 0;
  objectiveidpool.limit = getmaxobjectivecount();
  level.objectiveidpool = objectiveidpool;
  level.var_a66c07eb5b43687 = [];

  if(!isDefined(level.var_4dd34998867ddde2)) {
    level.var_4dd34998867ddde2 = [];
  }

  level.var_4dd34998867ddde2[0] = [];
  level.var_4dd34998867ddde2[1] = [];

  if(!callback::exists(#"Objective_Delete", &function_59fbd6a6bb5b8e99)) {
    callback::add(#"Objective_Delete", &function_59fbd6a6bb5b8e99);
    join_team_aggregator::registeronplayerjointeamnospectatorcallback(&function_9b2b9110896c173e);
  }
}

function requestreservedid(objid) {
  if(!isDefined(objid) || objid == -1) {
    objid = getnextobjectiveid(100);

    if(objid == -1) {
      return -1;
    }
  } else if(!isDefined(level.objectiveidpool.active[objid])) {
    level.objectiveidpool.index++;
  } else if(isbrgamemode()) {
    throw ("Reserved ID already in use, overwriting it.");
  }

  entry = spawnStruct();
  entry.priority = 100;
  entry.requesttime = gettime();
  entry.objid = objid;
  level.objectiveidpool.active[objid] = entry;
  level.objectiveidpool.reserved[level.objectiveidpool.reserved.size] = objid;
  return objid;
}

function requestobjectiveid(priority) {
  objid = getnextobjectiveid(priority);

  if(!isDefined(objid) || objid == -1) {
    if(getdvarint(@ "hash_4b48454d225475a", 0) == 1) {
      logstring("[GSC_OBJECTIVE] Unable to request new objective ID");
    }

    return -1;
  }

  entry = spawnStruct();
  entry.priority = priority;
  entry.requesttime = gettime();
  entry.objid = objid;
  level.objectiveidpool.active[objid] = entry;

  if(getdvarint(@ "hash_4b48454d225475a", 0) == 1) {
    logstring("[GSC_OBJECTIVE] New objective ID allocated: " + objid);
  }

  return objid;
}

function getnextobjectiveid(priority) {
  var_dd2de0621c971c22 = getscriptcallstack();
  dlog_recordevent("<dev string:x24>", ["<dev string:x4d>", var_dd2de0621c971c22]);

  if(getdvarint(@ "hash_b7c28d3b4e160d39", 0) > 0) {
    if(level.objectiveidpool.index < level.objectiveidpool.limit) {
      nextid = level.objectiveidpool.limit - 1 - level.objectiveidpool.index;
      level.objectiveidpool.index++;
    } else {
      println("<dev string:x57>");

      if(level.objectiveidpool.reclaimed.size == 0) {
        dlog_recordevent("dlog_event_server_gsc_objective_limit_reached", []);
        throw ("No objective IDs available!");
        return -1;
      } else {
        var_846962519fd60149 = level.objectiveidpool.reclaimed[0];
        nextid = var_846962519fd60149.objid;
        level.objectiveidpool.reclaimed[0] = undefined;
        function_cdc669dbc8ea2101(level.objectiveidpool.reclaimed);
      }
    }

    return nextid;
  }

  if(level.objectiveidpool.reclaimed.size == 0) {
    if(level.objectiveidpool.index >= level.objectiveidpool.limit) {
      dlog_recordevent("dlog_event_server_gsc_objective_limit_reached", []);
      throw ("No objective IDs available!");
      return -1;
    } else {
      nextid = level.objectiveidpool.limit - 1 - level.objectiveidpool.index;
      level.objectiveidpool.index++;
    }
  } else {
    var_846962519fd60149 = level.objectiveidpool.reclaimed[level.objectiveidpool.reclaimed.size - 1];
    nextid = var_846962519fd60149.objid;
    level.objectiveidpool.reclaimed[level.objectiveidpool.reclaimed.size - 1] = undefined;
  }

  return nextid;
}

function function_1eca7bd1a3a49a4d(objid) {
  foreach(entry in level.objectiveidpool.reclaimed) {
    if(entry.objid == objid) {
      return entry;
    }
  }
}

function function_fb05d646a96ed99e(objid) {
  return isDefined(function_1eca7bd1a3a49a4d(objid));
}

function returnobjectiveid(objid) {
  if(!isDefined(objid) || objid == -1) {
    return false;
  }

  entry = function_1eca7bd1a3a49a4d(objid);

  if(isDefined(entry)) {
    var_1abc4bd1709c53c8 = "";

    if(entry.stack) {
      logstring("[returnObjectiveID] Previous callstack of returned objective: \n" + entry.stack);
      var_d31cd1abd074e1c4 = strtok(entry.stack, "|");

      if(var_d31cd1abd074e1c4.size > 1) {
        var_1abc4bd1709c53c8 += var_d31cd1abd074e1c4[1];
      }
    }

    throw ("returnObjectiveID has already been returned! - " + objid + ". " + var_1abc4bd1709c53c8);
    return false;
  }

  level.objectiveidpool.active[objid] = undefined;

  if(getdvarint(@ "hash_4b48454d225475a", 0) == 1) {
    logstring("[GSC_OBJECTIVE] Returning objective ID " + objid);
  }

  level notify(#"Objective_Delete", objid);
  params = spawnStruct();
  params.objid = objid;
  callback::callback(#"Objective_Delete", params);
  objective_delete(objid);

  if(getdvarint(@ "hash_986a84ab3ac5b0c1", 1)) {
    var_dd2de0621c971c22 = getscriptcallstack();
  } else {
    var_dd2de0621c971c22 = "";
  }

  entry = {
    #objid: objid, #stack: var_dd2de0621c971c22
  };
  level.objectiveidpool.reclaimed[level.objectiveidpool.reclaimed.size] = entry;
  return true;
}

function returnreservedobjectiveid(objid, var_7d55edc3b6bec7ff) {
  if(!isDefined(objid) || objid == -1) {
    return false;
  }

  if(var_7d55edc3b6bec7ff) {
    level.objectiveidpool.active[objid] = undefined;
  }

  level notify(#"Objective_Delete", objid);
  objective_delete(objid);
  return true;
}

function function_d15ca529817626c(var_90886cd20eb15c2a, var_8cb71fd19ae4e965, var_52233f155fb26d7c) {
  level.var_a66c07eb5b43687[var_90886cd20eb15c2a] = [var_8cb71fd19ae4e965, var_52233f155fb26d7c];
}

function private function_cb4f6a6800f648f7(objectivenumber, state, position, iconname, iconsize) {
  level notify(#"Objective_Delete", objectivenumber);
  objective_delete(objectivenumber);

  if(isDefined(state)) {
    objective_state(objectivenumber, state);
  }

  if(isDefined(position)) {
    objective_position(objectivenumber, position);
  }

  if(isDefined(iconname)) {
    objective_icon(objectivenumber, iconname);
  }

  if(isDefined(iconsize)) {
    objective_setminimapiconsize(objectivenumber, iconsize);
  }
}

function objective_add_objective(objid, state, position, iconshader, iconsize) {
  if(objid == -1) {
    if(getdvarint(@ "hash_4b48454d225475a", 0) == 1) {
      logstring("[GSC_OBJECTIVE] Unable to add objective with ID of -1");
    }

    return;
  }

  if(getdvarint(@ "hash_4b48454d225475a", 0) == 1) {
    logstring("[GSC_OBJECTIVE] Adding new objective with ID " + objid);
  }

  function_cb4f6a6800f648f7(objid, state, position, iconshader, iconsize);
}

function update_objective_ownerteam(objid, ownerteam) {
  if(objid == -1) {
    return;
  }

  objective_setownerteam(objid, ownerteam);
}

function update_objective_ownerclient(objid, owner) {
  if(objid == -1) {
    return;
  }

  objective_setownerclient(objid, owner);
}

function function_fc254ec700eebe16(objid, player) {
  if(objid == -1) {
    return;
  }

  function_fa5c3fbfb8b4b8c0(objid, player);
}

function update_objective_sethot(objid, bool) {
  if(objid == -1) {
    return;
  }

  objective_sethot(objid, bool);
}

function update_objective_setfriendlylabel(objid, stringref) {
  if(objid == -1) {
    return;
  }

  objective_setfriendlylabel(objid, stringref);
}

function update_objective_setenemylabel(objid, stringref) {
  if(objid == -1) {
    return;
  }

  objective_setenemylabel(objid, stringref);
}

function update_objective_setneutrallabel(objid, stringref) {
  if(objid == -1) {
    return;
  }

  objective_setneutrallabel(objid, stringref);
}

function update_objective_state(objid, state) {
  if(objid == -1) {
    return;
  }

  objective_state(objid, state);
}

function update_objective_position(objid, position) {
  if(objid == -1) {
    return;
  }

  objective_position(objid, position);
}

function update_objective_icon(objid, iconshader) {
  if(objid == -1) {
    return;
  }

  objective_icon(objid, iconshader);
}

function function_bfc5cc4dccf0cb5e(objid, icon) {
  if(objid == -1) {
    return;
  }

  function_c0093af7054ddb28(objid, icon);
}

function function_80210e6c15f41880(objid, force) {
  if(objid == -1) {
    return;
  }

  function_2a2921af31b855a(objid, force);
}

function function_3fe36cbe084664b7(objid, show) {
  if(objid == -1) {
    return;
  }

  function_30759e67b9067161(objid, show);
}

function function_b525bee82d7796da(objid, description) {
  if(objid == -1) {
    return;
  }

  objective_setdescription(objid, description);
}

function function_a9c7f671147b1e21(objid, iconsize) {
  if(objid == -1) {
    return;
  }

  if(isDefined(iconsize)) {
    objective_setminimapiconsize(objid, iconsize);
  }
}

function function_8aca17b6b24b886e(objid, iconshader) {
  if(objid == -1) {
    return;
  }

  objective_objectiveid(objid, iconshader);
}

function function_67fcfff73d6fb3c2(objid) {
  if(objid == -1) {
    return;
  }

  objective_reset_objectiveid(objid);
}

function update_objective_setbackground(objid, type) {
  if(objid == -1) {
    return;
  }

  objective_setbackground(objid, type);
}

function update_objective_onentity(objid, ent) {
  if(objid == -1) {
    return;
  }

  objective_onentity(objid, ent);
}

function update_objective_onentitywithrotation(objid, ent) {
  if(objid == -1) {
    return;
  }

  objective_onentity(objid, ent);
  objective_setrotateonminimap(objid, 1);
}

function function_fdc7130613f3a8ea(objid, var_a98790dd53d159c2) {
  if(objid == -1) {
    return;
  }

  function_beb96b20f4f9ff64(objid, var_a98790dd53d159c2);
}

function update_objective_setzoffset(objid, offset) {
  if(objid == -1) {
    return;
  }

  objective_setzoffset(objid, offset);
}

function function_91f2afa01b0c400d(objid, disable) {
  if(objid == -1) {
    return;
  }

  function_9cee41015b147e23(objid, disable);
}

function function_eb808b97701a4793(objid) {
  if(objid == -1) {
    return;
  }

  objective_removeallfrommask(objid);
}

function function_6dfdf7da8037a1ee(objid) {
  if(objid == -1) {
    return;
  }

  objective_addalltomask(objid);
}

function function_daf59ee8ea2cb071(objid) {
  if(objid == -1) {
    return;
  }

  objective_showtoplayersinmask(objid);
}

function function_a55b645deb36be18(objid) {
  if(objid == -1) {
    return;
  }

  objective_hidefromplayersinmask(objid);
}

function objective_playermask_single(objid, ent) {
  if(objid == -1) {
    return;
  }

  objective_removeallfrommask(objid);
  objective_addclienttomask(objid, ent);
  objective_showtoplayersinmask(objid);
}

function objective_teammask_single(objid, team) {
  if(objid == -1) {
    return;
  }

  objective_removeallfrommask(objid);
  objective_addteamtomask(objid, team);
  objective_showtoplayersinmask(objid);
}

function function_47538e88c008b84b(objid) {
  if(objid == -1) {
    return;
  }

  function_38b84cb3d4357dd7(objid);
  objective_showtoplayersinmask(objid);
}

function objective_playermask_hidefromall(objid) {
  if(objid == -1) {
    return;
  }

  objective_addalltomask(objid);
  objective_hidefromplayersinmask(objid);
}

function objective_playermask_hidefrom(objid, ent) {
  if(objid == -1) {
    return;
  }

  objective_removeclientfrommask(objid, ent);
  objective_showtoplayersinmask(objid);
}

function objective_playermask_addshowplayer(objid, ent) {
  if(objid == -1) {
    return;
  }

  objective_addclienttomask(objid, ent);
  objective_showtoplayersinmask(objid);
}

function function_261f4cc9892df3d3(objid) {
  if(objid == -1) {
    return;
  }

  function_fd9ed552c76d6299(objid);
  objective_showtoplayersinmask(objid);
}

function objective_playermask_showtoall(objid) {
  if(objid == -1) {
    return;
  }

  objective_addalltomask(objid);
  objective_showtoplayersinmask(objid);
}

function function_19410dd520bff519(objid, team) {
  if(objid == -1) {
    return;
  }

  enemyplayers = teams::getenemyplayers(team);

  foreach(player in enemyplayers) {
    objective_removeclientfrommask(objid, player);
  }

  players = teams::getfriendlyplayers(team);

  foreach(player in players) {
    objective_addclienttomask(objid, player);
  }

  function_193ad161d179c680(objid, team);
  objective_showtoplayersinmask(objid);
}

function function_5a1e9f21605aa4c1(objid, team) {
  if(objid == -1) {
    return;
  }

  players = teams::getfriendlyplayers(team);

  foreach(player in players) {
    objective_removeclientfrommask(objid, player);
  }

  function_e7c90129e84fc698(objid, team);
  objective_showtoplayersinmask(objid);
}

function private function_9b2b9110896c173e(ent) {
  key = ent.team == "axis" ? 0 : 1;

  foreach(objective_id in level.var_4dd34998867ddde2[key]) {
    objective_addclienttomask(objective_id, ent);
    objective_showtoplayersinmask(objective_id);
  }

  oldkey = ent.team == "axis" ? 1 : 0;

  foreach(objective_id in level.var_4dd34998867ddde2[oldkey]) {
    objective_removeclientfrommask(objective_id, ent);
    objective_showtoplayersinmask(objective_id);
  }
}

function private function_193ad161d179c680(objid, team) {
  key = team == "axis" ? 0 : 1;
  level.var_4dd34998867ddde2[key][level.var_4dd34998867ddde2.size] = objid;
}

function private function_59fbd6a6bb5b8e99(params) {
  foreach(array in level.var_4dd34998867ddde2) {
    arrayremove(array, params.objid);
  }
}

function private function_e7c90129e84fc698(objid, team) {
  key = team == "axis" ? 0 : 1;
  arrayremove(level.var_4dd34998867ddde2[key], objid);
}

function objective_mask_showtoplayerteam(objid, ent, var_cc5e4f0b08651ff9) {
  if(objid == -1) {
    return;
  }

  objective_removeallfrommask(objid);
  objective_addteamtomask(objid, ent.team ?? var_cc5e4f0b08651ff9);
  objective_showtoplayersinmask(objid);
}

function function_209503f30f7b215a(objid, ent) {
  if(objid == -1) {
    return;
  }

  if(!isDefined(ent.owner)) {
    return;
  }

  objective_removeallfrommask(objid);
  objective_addclienttomask(objid, ent.owner);
  objective_showtoplayersinmask(objid);
}

function objective_mask_showtoenemyteam(objid, ent) {
  if(objid == -1) {
    return;
  }

  objective_removeallfrommask(objid);

  if(level.teambased) {
    objective_addteamtomask(objid, ent.team);
  } else {
    objective_addclienttomask(objid, ent);
  }

  objective_hidefromplayersinmask(objid);
}

function objective_teammask_addtomask(objid, team) {
  if(objid == -1) {
    return;
  }

  objective_addteamtomask(objid, team);
  objective_showtoplayersinmask(objid);
}

function objective_teammask_removefrommask(objid, team) {
  if(objid == -1) {
    return;
  }

  objective_removeteamfrommask(objid, team);
  objective_showtoplayersinmask(objid);
}

function function_7736d86e518e223(objid) {
  if(objid == -1) {
    return;
  }

  function_54cba32e5f1bc379(objid);
  objective_showtoplayersinmask(objid);
}

function function_6bc07fb92848feab(objid) {
  if(objid == -1) {
    return;
  }

  function_82680923a320d0af(objid);
  objective_showtoplayersinmask(objid);
}

function objective_pin_global(objid, pin) {
  if(objid == -1) {
    return;
  }

  objective_setpinned(objid, pin);
}

function objective_pin_team(objid, team) {
  if(objid == -1) {
    return;
  }

  objective_pinforteam(objid, team);
}

function objective_unpin_team(objid, team) {
  if(objid == -1) {
    return;
  }

  objective_unpinforteam(objid, team);
}

function objective_pin_player(objid, player) {
  if(objid == -1 || player.var_20fb6d9e02a1d35) {
    return;
  }

  objective_pinforclient(objid, player);
}

function objective_unpin_player(objid, player, showoncompass) {
  if(objid == -1 || player.var_20fb6d9e02a1d35) {
    return;
  }

  if(!isDefined(player)) {
    return;
  }

  objective_unpinforclient(objid, player);
}

function objective_show_progress(objid, show, unfill) {
  if(objid == -1) {
    return;
  }

  if(show && !unfill) {
    level notify(#"hash_955593ee5af0892", objid);
  }

  objective_setshowprogress(objid, show);
}

function function_4c19b2a4563b489(objid, islocked) {
  if(objid == -1) {
    return;
  }

  objective_lock(objid, islocked);
}

function function_802456723d69e7bf(objid, status) {
  if(objid == -1) {
    return;
  }

  function_b2583b3d2410b72f(objid, status);
}

function function_5351931681767819(objid, time) {
  if(objid == -1) {
    return;
  }

  function_1ee17e515805ab9e(objid, time);
}

function function_e4d6a71507372662(objid, var_57e6234bbecc4cd0) {
  if(objid == -1) {
    return;
  }

  function_fc192168841a5e30(objid, var_57e6234bbecc4cd0);
}

function function_b3b969f2930890eb(state, player) {
  if(!isPlayer(player)) {
    return;
  }

  objective_setshowpinnedprogressbar(state, player);
}

function function_9d3f184285ca25e4(text, player) {
  if(!isPlayer(player)) {
    return;
  }

  objective_setpinnedprogressbartext(text, player);
}

function objective_show_team_progress(objid, team) {
  if(objid == -1) {
    return;
  }

  objective_showprogressforteam(objid, team);
}

function objective_hide_team_progress(objid, team) {
  if(objid == -1) {
    return;
  }

  objective_hideprogressforteam(objid, team);
}

function objective_show_player_progress(objid, player) {
  if(objid == -1 || player.var_20fb6d9e02a1d35) {
    return;
  }

  objective_showprogressforclient(objid, player);
}

function objective_hide_player_progress(objid, player) {
  if(objid == -1 || player.var_20fb6d9e02a1d35) {
    return;
  }

  objective_hideprogressforclient(objid, player);
}

function objective_set_show_progress(objid, showprogress) {
  if(!isDefined(objid) || objid == -1) {
    return;
  }

  objective_setshowprogress(objid, showprogress);
}

function objective_set_progress(objid, progress) {
  if(objid == -1) {
    return;
  }

  objective_setprogress(objid, progress);
}

function function_8d977e4ba8dd01dc(objid, current, max) {
  if(objid == -1) {
    return;
  }

  function_15f29908a6fed8cd(objid, current, max);
}

function objective_set_progress_team(objid, team) {
  if(objid == -1) {
    return;
  }

  objective_setprogressteam(objid, team);
}

function function_84651f3f2873ee19(objid, team) {
  if(objid == -1) {
    return;
  }

  function_b07c4d6d86c731fb(objid, team);
}

function objective_set_progress_client(objid, player) {
  if(objid == -1 || player.var_20fb6d9e02a1d35) {
    return;
  }

  objective_setprogressclient(objid, player);
}

function objective_set_play_intro(objid, show) {
  if(objid == -1) {
    return;
  }

  objective_setplayintro(objid, show);
}

function objective_set_play_outro(objid, show) {
  if(objid == -1) {
    return;
  }

  objective_setplayoutro(objid, show);
}

function objective_set_pulsate(objid, pulse) {
  if(objid == -1) {
    return;
  }

  objective_setpulsate(objid, pulse);
}

function function_4b37488488e7d007(objid, show) {
  if(objid == -1) {
    return;
  }

  function_90a7a0e6b30de7b9(objid, show);
}

function function_1f589e274283d14a(objid, show) {
  if(objid == -1) {
    return;
  }

  function_eb48368e1cb0b7c(objid, show);
}

function function_79ca076cf9eccbd9(objid, hide) {
  if(objid == -1) {
    return;
  }

  function_2b8e3d3ae2a6414a(objid, hide);
}

function function_586b631e7bbb592a(objid, hide) {
  if(objid == -1) {
    return;
  }

  function_44a344c68a68f28d(objid, hide);
}

function function_b1d5cb1069461e4f(objid, show) {
  if(objid == -1) {
    return;
  }

  function_59c2c5d8363fbea0(objid, show);
}

function function_7c18c3f099912ff7(objid, show) {
  if(objid == -1) {
    return;
  }

  function_d8515d9148d4388(objid, show);
}

function function_7761497b2fad8864(objid, var_9ebf8aea2b6d27a0) {
  if(objid == -1) {
    return;
  }

  function_382097d8732a0c41(objid, var_9ebf8aea2b6d27a0);
}

function function_5ebf6b201daf1c5(objid, var_9ebf8aea2b6d27a0) {
  if(objid == -1) {
    return;
  }

  function_8af0b8f18059cd2(objid, var_9ebf8aea2b6d27a0);
}

function function_c34959a44b376957(objid, type) {
  if(objid == -1) {
    return;
  }

  function_3759e26b1b750f5(objid, type);
}

function function_1a27e9b999215f16(objid, hovercardindex) {
  if(objid == -1) {
    return;
  }

  function_3f1a6a0ae5901866(objid, hovercardindex);
}

function function_ce74ca2fcf1ffda7(objid, friendlyhovercardindex, enemyhovercardindex, neutralhovercardindex) {
  if(objid == -1) {
    return;
  }

  function_95c77469baad8b7d(objid, friendlyhovercardindex);
  function_968e4bef92f91d1a(objid, enemyhovercardindex);
  function_ac6baf713fbab5ad(objid, neutralhovercardindex);
}

function createobjective(shadername, team, friendlyonly, var_e42758791863cafb, var_97753f9fa027d9e2, iconsize) {
  curobjid = createobjective_hidden(shadername, var_e42758791863cafb, var_97753f9fa027d9e2, iconsize);

  if(level.teambased) {
    if(isDefined(team)) {
      update_objective_ownerteam(curobjid, team);
    }
  } else if(isDefined(self.owner)) {
    update_objective_ownerclient(curobjid, self.owner);
  }

  if(friendlyonly) {
    if(level.teambased) {
      objective_mask_showtoplayerteam(curobjid, self, team);
    } else {
      function_209503f30f7b215a(curobjid, self);
    }
  } else {
    objective_playermask_showtoall(curobjid);
  }

  if(level.objvisall) {
    objective_playermask_showtoall(curobjid);
  }

  return curobjid;
}

function createobjective_hidden(shadername, var_e42758791863cafb, var_97753f9fa027d9e2, iconsize) {
  curobjid = createobjective_internal(shadername, var_e42758791863cafb, var_97753f9fa027d9e2, iconsize);
  objective_playermask_hidefromall(curobjid);
  return curobjid;
}

function createobjective_engineer(shadername, var_e42758791863cafb, var_97753f9fa027d9e2, iconsize) {
  curobjid = undefined;
  createfunc = undefined;

  if(utility::issharedfuncdefined(#"game", #"createobjectivehidden")) {
    createfunc = utility::getsharedfunc(#"game", #"createobjectivehidden");
  }

  level_info = level.var_6f47ece75eebb413;

  if(isDefined(createfunc)) {
    icon = shadername;

    if(isDefined(level_info) && isDefined(level_info.bundle.assassin_minimap_icon)) {
      if(!isDefined(icon)) {
        icon = level_info.bundle.assassin_minimap_icon;
      }
    }

    curobjid = [[createfunc]](icon, var_e42758791863cafb, var_97753f9fa027d9e2, iconsize);
    update_objective_ownerteam(curobjid, self.team);
  }

  return curobjid;
}

function createobjective_internal(shadername, var_e42758791863cafb, var_97753f9fa027d9e2, iconsize) {
  curobjid = requestobjectiveid(10);

  if(curobjid == -1) {
    return -1;
  }

  objective_add_objective(curobjid, "invisible", (0, 0, 0));

  if((!isent(self) || !isDefined(self getlinkedparent())) && !var_e42758791863cafb) {
    update_objective_position(curobjid, self.origin);
  } else if(var_e42758791863cafb && var_97753f9fa027d9e2) {
    update_objective_onentitywithrotation(curobjid, self);
  } else {
    update_objective_onentity(curobjid, self);
  }

  update_objective_state(curobjid, "active");
  update_objective_icon(curobjid, shadername);
  update_objective_setbackground(curobjid, 1);
  function_a9c7f671147b1e21(curobjid, iconsize);
  return curobjid;
}

function function_101225acbc89c1c1(progressbarstate, text, omnvarvalue) {
  if(!isPlayer(self)) {
    return;
  }

  if(getdvarint(@ "hash_141de4492226006e", 1) == 1) {
    function_b3b969f2930890eb(progressbarstate, self);
    function_9d3f184285ca25e4(text ?? "", self);
    return;
  }

  self setclientomnvar("ui_objective_pinned_text_param", omnvarvalue);
}

function function_72efeaceb614613a(objid, player, priority, state, text) {
  if(objid == -1 || player.var_20fb6d9e02a1d35) {
    return;
  }

  if(!isDefined(player.objectivepriority)) {
    player.objectivepriority = 0;
  }

  if(player.objectivepriority < priority) {
    player.objectivepriority = priority;
    objective_show_player_progress(objid, player);
    function_9d3f184285ca25e4(text, player);
    function_b3b969f2930890eb(state, player);
    return 1;
  }

  return 0;
}

function function_6ac40386d1cd0d9a(objid, player) {
  if(objid == -1 || !isDefined(player) || player.var_20fb6d9e02a1d35) {
    return;
  }

  player.objectivepriority = 0;
  objective_hide_player_progress(objid, player);
  function_b3b969f2930890eb(0, player);
}

function function_beebd729a49b6cc3(player) {
  player.objectivepriority = 0;
}

function objective_showdistance(objid, shouldshow) {
  if(objid == -1) {
    return;
  }

  objective_setshowdistance(objid, shouldshow);
}

function function_de3fb937d4f45f38(objid, var_1e1ecace3b3c2a63, var_ee7bc8b53cebd37e) {
  if(objid == -1) {
    return;
  }

  function_ac9886e0e2860e18(objid, var_1e1ecace3b3c2a63, var_ee7bc8b53cebd37e);
}

function function_9d4895ed38151e46(objid, shouldhide) {
  if(objid == -1) {
    return;
  }

  objective_sethideelevation(objid, shouldhide);
}

function function_373aaf492aabde6f(objid, r, g, b, active) {
  if(objid == -1) {
    return;
  }

  objective_settint(objid, r, g, b, active);
}

function function_91c357c4f0f071a7(objid, var_90886cd20eb15c2a) {
  if(objid == -1 || !level.var_a66c07eb5b43687.size) {
    return;
  }

  preset = level.var_a66c07eb5b43687[var_90886cd20eb15c2a];

  if(!isDefined(preset)) {
    return;
  }

  function_ac9886e0e2860e18(objid, preset[0], preset[1]);
}

function function_cb0a84ff942b7af4(objid, shouldshow) {
  if(objid == -1) {
    return;
  }

  function_e1fd1567e23d7454(objid, shouldshow);
}

function function_567c775d86428d7(objid, zoomlevel) {
  if(objid == -1) {
    return;
  }

  function_abf66d2f44db2c72(objid, zoomlevel);
}