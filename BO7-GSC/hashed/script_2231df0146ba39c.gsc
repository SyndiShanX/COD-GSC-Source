/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2231df0146ba39c.gsc
*********************************************/

#using scripts\mp\common\equipment\grappling_hook.gsc;
#using script_194f8050b4a6d3a1;
#using script_2ca476d6cde2b048;
#using script_2f94849b5aff8f5a;
#using script_33cd8a7250381109;
#using script_353e34c229ca1589;
#using script_463bd284119a8f5;
#using scripts\mp\gametypes\skirmish_activities.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\gametypes\skirmish_util.gsc;
#using script_df8c162c8d4de02;
#using scripts\common\utility;
#using scripts\mp\matchdata;

#namespace namespace_b657d0f19fdfbb9e;

function init() {
  if(isDefined(level.var_85b177faa9935b2a)) {
    return;
  }

  level.var_85b177faa9935b2a = spawnStruct();
  level.var_85b177faa9935b2a.activities = [];
  level.var_85b177faa9935b2a.running = [];
  level.var_85b177faa9935b2a.var_7f818f2478ec31c = [];
  level.var_85b177faa9935b2a.var_6e5a676bf1a0208f = [];
  function_4c996ce225c8d2c5();
  level.var_85b177faa9935b2a.maxActivitiesStarting = getmatchrulesdata("skirmishData", "maxActivitiesStarting");
  level.var_85b177faa9935b2a.activityCooldown = getmatchrulesdata("skirmishData", "activityCooldown");
  level.var_85b177faa9935b2a.initialLockedTime = getmatchrulesdata("skirmishData", "initialLockedTime");
  level.var_85b177faa9935b2a.maxLockDelay = getmatchrulesdata("skirmishData", "maxLockDelay");
  level.var_85b177faa9935b2a.spawndelay = getmatchrulesdata("skirmishData", "spawnDelay");
  level.var_85b177faa9935b2a.matchStartObjectiveActivationDelay = getmatchrulesdata("skirmishData", "matchStartObjectiveActivationDelay");
  level.var_85b177faa9935b2a.countdownObjectiveActivationThreshold = getmatchrulesdata("skirmishData", "countdownObjectiveActivationThreshold");
  level.var_85b177faa9935b2a.var_d49149722a9853be = getdvarint(@ "hash_bb252fb243bb74a", level.gametypebundle.var_d49149722a9853be);
  level.var_85b177faa9935b2a.var_6ec374ebf84161f8 = getdvarint(@ "hash_995f5da8e1d70331", level.var_fd5a14340d3320e9) * 2;
  level.var_85b177faa9935b2a.var_e1115b401ccb733a = getdvarint(@ "hash_59ac1637c0bf4ee7", level.gametypebundle.var_8241d7ce83de2a97);
  level.var_85b177faa9935b2a.var_6773e9cddfdd65a1 = getdvarfloat(@ "hash_5d10b4d5d3520171", level.gametypebundle.var_bf32daa8333fce26);
  level.var_353d7636318ba593 = getdvarint(@ "hash_36f314e9f8eea6dd", 0);

  if(level.var_353d7636318ba593) {
    thread function_353d7636318ba593();
  }
}

function private function_4c996ce225c8d2c5() {
  level.var_85b177faa9935b2a.var_f6e197390d7588a1 = game_utility_mp::function_cb7ed8e67866f9d0("skirmishmapsettings");
}

function function_387d8b4109af4dc9(var_31225c2ee4fd2026) {
  activitytype = var_31225c2ee4fd2026.activitytype;
  activityname = var_31225c2ee4fd2026.activityname;
  var_45e622ba19d5ec65 = var_31225c2ee4fd2026.var_7f818f2478ec31c;
  activity = level.var_85b177faa9935b2a.var_7f818f2478ec31c[var_45e622ba19d5ec65].activities[activitytype][activityname];

  if(!isDefined(activity)) {
    assertmsg("<dev string:x24>");
    return;
  }

  var_5b110820daa2b673 = function_25bc283988806076();
  var_4377a09d91e66a26 = level.var_b5887d2493fadea5.debugmode ?? 0;

  if(var_5b110820daa2b673 >= level.var_85b177faa9935b2a.maxActivitiesStarting && !var_4377a09d91e66a26) {
    wait level.var_85b177faa9935b2a.spawndelay;
  }

  var_b9a330e98138b6df = level.var_85b177faa9935b2a.initialLockedTime;
  var_1541da567f3dc9f3 = level.var_85b177faa9935b2a.maxLockDelay;
  var_5b110820daa2b673 = function_25bc283988806076();
  level.var_8f31e0730d6d5aec = var_5b110820daa2b673 < level.var_85b177faa9935b2a.maxActivitiesStarting ? var_b9a330e98138b6df : var_1541da567f3dc9f3;
  activity.var_a9af37723effa9c5.var_51f5a92414c2f4f8 = 0;
  var_949d47838d9eda4 = [[activity.var_af58195aef1c38f1]](activity.var_a9af37723effa9c5);

  if(var_949d47838d9eda4) {
    namespace_494f7b8cc7ba6ea7::function_2114675f9ffa581c(var_45e622ba19d5ec65);
    var_f5d9f37322825444 = var_31225c2ee4fd2026.var_50a7e9d368b47e7d ?? 0;

    if(var_f5d9f37322825444 && activitytype != #"dom") {
      function_13f994cda06be4bb(var_949d47838d9eda4.objidnum, 1);
      activity.var_a9af37723effa9c5.var_51f5a92414c2f4f8 = 1;
      level.var_85b177faa9935b2a.var_5dedeaf91756ad1c = activitytype;
      skirmish_util::function_113800972c457040(#"hvs_available");
      namespace_ccc9a50b2d185e5::function_d3531db6093ed727();
      logstring("[SKIRMISH_OD] Heat Zone activated on " + var_45e622ba19d5ec65);
    } else {
      logstring("[SKIRMISH_OD] Regular objective activated on " + var_45e622ba19d5ec65 + " - Type: " + getxhash(activitytype));
    }

    if(level.var_85b177faa9935b2a.var_c5a093ef905d1289 && activitytype == #"dom" && !activity.var_a9af37723effa9c5.var_51f5a92414c2f4f8) {
      level.var_8f31e0730d6d5aec = 0;
    }

    if(activity.var_a9af37723effa9c5.var_51f5a92414c2f4f8) {
      level.var_8f31e0730d6d5aec = var_1541da567f3dc9f3;
    }

    var_949d47838d9eda4 thread function_82d00483a3a881c6(activitytype, activity, self);
    var_5ea70f8995480aad = spawnStruct();
    var_5ea70f8995480aad.starttime = gettime();
    var_5ea70f8995480aad.var_7f818f2478ec31c = var_45e622ba19d5ec65;
    var_5ea70f8995480aad.var_51f5a92414c2f4f8 = activity.var_a9af37723effa9c5.var_51f5a92414c2f4f8;
    var_5ea70f8995480aad.var_949d47838d9eda4 = var_949d47838d9eda4;
    level.var_85b177faa9935b2a.var_7f818f2478ec31c[var_45e622ba19d5ec65].active = 1;

    if(!isDefined(level.var_85b177faa9935b2a.var_6e5a676bf1a0208f)) {
      level.var_85b177faa9935b2a.var_6e5a676bf1a0208f = [];
    }

    level.var_85b177faa9935b2a.var_6e5a676bf1a0208f[level.var_85b177faa9935b2a.var_6e5a676bf1a0208f.size] = level.var_85b177faa9935b2a.var_7f818f2478ec31c[var_45e622ba19d5ec65];
    level.var_85b177faa9935b2a.running[activitytype][activityname] = var_5ea70f8995480aad;
    var_949d47838d9eda4.zone = var_45e622ba19d5ec65;
    function_b3f751b4b02a279e(activity.var_a9af37723effa9c5.location, activitytype, activity.var_a9af37723effa9c5.var_51f5a92414c2f4f8);
    thread namespace_a0bf8ee672af8086::function_cda6f4dac114bdbd(activitytype, activityname, activity.var_a9af37723effa9c5.location, activity.var_371c88e48945b1da, activity.var_6cfc9f6f8887e477, activity.var_43477c690a900669, var_949d47838d9eda4);
  }
}

function private function_b3f751b4b02a279e(location, activitytype, var_51f5a92414c2f4f8) {
  dlog_recordevent("dlog_event_mp_skr_objective_spawn", ["skr_objective_spawn_location_x", location[0], "skr_objective_spawn_location_y", location[1], "skr_objective_spawn_location_z", location[2], "skr_objective_spawn_time_s", getsystemtime(), "skr_objective_spawn_type", activitytype, "skr_objective_spawn_is_heat", var_51f5a92414c2f4f8]);
}

function function_def6ea68b76bec9a(activity, var_af58195aef1c38f1, var_5ea70f8995480aad, var_d1fc35d928db75c4, var_6cfc9f6f8887e477, var_371c88e48945b1da, var_43477c690a900669, params) {
  activitytype = activity.activitytype;
  activityname = activity.activityname;
  assert(isxhash(activitytype));
  assert(isxhash(activityname));
  init();

  if(!isDefined(level.var_85b177faa9935b2a.activities[activity.activitytype])) {
    level.var_85b177faa9935b2a.activities[activitytype] = [];
    level.var_85b177faa9935b2a.running[activitytype] = [];
  }

  if(isDefined(level.var_85b177faa9935b2a.activities[activitytype][activityname])) {
    assertmsg("<dev string:x54>" + activitytype + "<dev string:x64>" + activityname + "<dev string:x6d>");
    return false;
  }

  activitystruct = spawnStruct();
  activitystruct.activitytype = activitytype;
  activitystruct.activityname = activityname;
  activitystruct.var_af58195aef1c38f1 = var_af58195aef1c38f1;
  activitystruct.var_5ea70f8995480aad = var_5ea70f8995480aad;
  activitystruct.var_d1fc35d928db75c4 = var_d1fc35d928db75c4;
  activitystruct.var_6cfc9f6f8887e477 = var_6cfc9f6f8887e477;
  activitystruct.var_371c88e48945b1da = var_371c88e48945b1da;
  activitystruct.var_43477c690a900669 = var_43477c690a900669;
  activitystruct.var_a9af37723effa9c5 = params;
  activitystruct.cooldowntime = activity.var_14de5c0af315cc23;
  level.var_85b177faa9935b2a.activities[activitytype][activityname] = activitystruct;
  var_7f818f2478ec31c = activity.var_45e622ba19d5ec65;

  if(!isDefined(level.var_85b177faa9935b2a.var_7f818f2478ec31c[var_7f818f2478ec31c])) {
    level.var_85b177faa9935b2a.var_7f818f2478ec31c[var_7f818f2478ec31c] = spawnStruct();
    level.var_85b177faa9935b2a.var_7f818f2478ec31c[var_7f818f2478ec31c].active = 0;
    level.var_85b177faa9935b2a.var_7f818f2478ec31c[var_7f818f2478ec31c].zonename = var_7f818f2478ec31c;
    level.var_85b177faa9935b2a.var_7f818f2478ec31c[var_7f818f2478ec31c].activities = [];
  }

  if(!isDefined(level.var_85b177faa9935b2a.var_7f818f2478ec31c[var_7f818f2478ec31c].activities[activitytype])) {
    level.var_85b177faa9935b2a.var_7f818f2478ec31c[var_7f818f2478ec31c].activities[activitytype] = [];
  }

  activitystruct.var_7f818f2478ec31c = var_7f818f2478ec31c;
  level.var_85b177faa9935b2a.var_7f818f2478ec31c[var_7f818f2478ec31c].activities[activitytype][activityname] = activitystruct;
  var_43c9fc504d595d = (0, 0, 0);
  var_8076e13d36c9df7e = 0;

  foreach(activity in level.var_85b177faa9935b2a.var_7f818f2478ec31c[var_7f818f2478ec31c].activities) {
    activityname = getfirstarraykey(activity);

    if(activity[activityname] && activity[activityname].var_a9af37723effa9c5.location) {
      if(activity[activityname].activitytype == #"secure" && !level.var_85b177faa9935b2a.var_61c006b49d4bc07d) {
        continue;
      }

      var_43c9fc504d595d += activity[activityname].var_a9af37723effa9c5.location;
      var_8076e13d36c9df7e++;
    }
  }

  if(var_8076e13d36c9df7e > 0) {
    var_43c9fc504d595d /= var_8076e13d36c9df7e;
  }

  level.var_85b177faa9935b2a.var_7f818f2478ec31c[var_7f818f2478ec31c].location = var_43c9fc504d595d;
  return true;
}

function private function_dd865870e50bb79c(var_c4682fd2b3b17c58, activity, var_e5928b964c0c0c4c) {
  var_580f6130186c0aa = activity.var_a9af37723effa9c5.location;
  var_43e3951330d73efa = activity.var_a9af37723effa9c5.var_51f5a92414c2f4f8;
  var_d05ae32d0c9bd66 = function_25bc283988806076() - 1;
  var_4128edf928d5f099 = [];

  foreach(player in var_e5928b964c0c0c4c) {
    if(!isDefined(var_4128edf928d5f099)) {
      var_4128edf928d5f099 = [];
    }

    var_4128edf928d5f099[var_4128edf928d5f099.size] = player getplayerunoid();
  }

  dlog_recordevent("dlog_event_mp_skr_objective_complete", ["skr_completing_player_uno_ids", var_4128edf928d5f099, "utc_skr_objective_start_time_s", var_c4682fd2b3b17c58.var_42c03680eb636de, "utc_skr_objective_end_time_s", getsystemtime(), "skr_objective_type", activity.activitytype, "skr_objective_location_x", var_580f6130186c0aa[0], "skr_objective_location_y", var_580f6130186c0aa[1], "skr_objective_location_z", var_580f6130186c0aa[2], "skr_objective_is_high_value", var_43e3951330d73efa, "skr_objective_active_count", var_d05ae32d0c9bd66, "skr_objective_player_count", var_e5928b964c0c0c4c.size]);
}

function function_e2e9bae1569d6b44(activitytype, activityname, winningteam, var_e5928b964c0c0c4c) {
  assert(isxhash(activitytype));
  assert(isxhash(activityname));
  init();
  var_c4682fd2b3b17c58 = level.var_85b177faa9935b2a.running[activitytype][activityname];

  if(!var_c4682fd2b3b17c58) {
    return;
  }

  var_7f818f2478ec31c = var_c4682fd2b3b17c58.var_7f818f2478ec31c;
  activity = level.var_85b177faa9935b2a.var_7f818f2478ec31c[var_7f818f2478ec31c].activities[activitytype][activityname];
  activity.var_a9af37723effa9c5.winningteam = winningteam;
  function_dd865870e50bb79c(var_c4682fd2b3b17c58, activity, var_e5928b964c0c0c4c);
  var_5b110820daa2b673 = function_25bc283988806076() - 1;

  if(var_c4682fd2b3b17c58.var_51f5a92414c2f4f8) {
    function_13f994cda06be4bb(var_c4682fd2b3b17c58.var_949d47838d9eda4.objidnum, 0);
    logstring("[SKIRMISH_OD] Heat Zone completed on " + var_7f818f2478ec31c + " by team " + winningteam + " (Active: " + var_5b110820daa2b673 + ")");
  } else {
    logstring("[SKIRMISH_OD] Regular objective completed on " + var_7f818f2478ec31c + " by team " + winningteam + " (Active: " + var_5b110820daa2b673 + ")");
  }

  namespace_a0bf8ee672af8086::function_b119ccd8bdd22fa5(activitytype, activityname, winningteam);

  if(isfunction(activity.var_d1fc35d928db75c4)) {
    [[activity.var_d1fc35d928db75c4]](activity.var_a9af37723effa9c5);
  }

  level.var_85b177faa9935b2a.var_7f818f2478ec31c[var_7f818f2478ec31c].lastendtime = gettime();
  level.var_85b177faa9935b2a.var_7f818f2478ec31c[var_7f818f2478ec31c].activities[activitytype][activityname].lastendtime = gettime();
  level.var_85b177faa9935b2a.running[activitytype][activityname] = undefined;
  level.var_85b177faa9935b2a.var_7f818f2478ec31c[var_7f818f2478ec31c].active = 0;

  for(index = 0; index < level.var_85b177faa9935b2a.var_6e5a676bf1a0208f.size; index++) {
    if(level.var_85b177faa9935b2a.var_6e5a676bf1a0208f[index].zonename == var_7f818f2478ec31c) {
      level.var_85b177faa9935b2a.var_6e5a676bf1a0208f[index] = undefined;

      if(isint(index)) {
        function_cdc669dbc8ea2101(level.var_85b177faa9935b2a.var_6e5a676bf1a0208f);
      }

      break;
    }
  }

  namespace_494f7b8cc7ba6ea7::function_57c69d94c84eb0cb(var_7f818f2478ec31c, var_c4682fd2b3b17c58.var_51f5a92414c2f4f8);
  setomnvar("ui_objective_" + var_7f818f2478ec31c, -1);

  if(level.var_85b177faa9935b2a.var_d49149722a9853be) {
    function_1792432f12846ae2(level.var_85b177faa9935b2a.var_7f818f2478ec31c[var_7f818f2478ec31c].location, winningteam);
  }

  if(level.var_85b177faa9935b2a.var_e1115b401ccb733a && activity.var_a9af37723effa9c5.var_51f5a92414c2f4f8) {
    thread function_490654ed9d829fb1(winningteam);
  }
}

function function_25bc283988806076() {
  var_d05ae32d0c9bd66 = 0;

  foreach(var_318a88ee3a0b5e10 in level.var_85b177faa9935b2a.running) {
    foreach(var_c4682fd2b3b17c58 in var_318a88ee3a0b5e10) {
      if(var_c4682fd2b3b17c58) {
        var_d05ae32d0c9bd66++;
      }
    }
  }

  return var_d05ae32d0c9bd66;
}

function private function_1792432f12846ae2(var_5bcbf311c74687db, winningteam) {
  players = teams::getteamdata(winningteam, "players");

  foreach(player in players) {
    if(distance2d(player.origin, var_5bcbf311c74687db) < level.var_85b177faa9935b2a.var_6ec374ebf84161f8 && player::isreallyalive(player)) {
      grappling_hook::function_51f847aef825ec26(player);
    }
  }
}

function private function_490654ed9d829fb1(winningteam) {
  level endon(#"game_ended");
  level.activeuavs[winningteam]++;
  uav::uav_setteamradarstrength(winningteam);
  wait level.var_85b177faa9935b2a.var_6773e9cddfdd65a1;
  level.activeuavs[winningteam]--;
  uav::uav_setteamradarstrength(winningteam);
}

function function_4401e8c9415a6961() {
  if(level.matchcountdowntime) {
    return (level.matchcountdowntime <= level.var_85b177faa9935b2a.countdownObjectiveActivationThreshold);
  }

  var_ac6aea371d29dc4b = level.var_85b177faa9935b2a.matchStartObjectiveActivationDelay;
  var_a4df43321dde0b12 = utility::function_4b74c15943231980(var_ac6aea371d29dc4b);
  return matchdata::gettimefrommatchstart(gettime()) > var_a4df43321dde0b12;
}

function function_9c74a5326de344db(var_7f818f2478ec31c) {
  if(var_7f818f2478ec31c.active) {
    return false;
  }

  if(!var_7f818f2478ec31c.lastendtime) {
    return true;
  }

  var_c67b0d1efae62556 = utility::function_4b74c15943231980(level.var_85b177faa9935b2a.activityCooldown);
  elapsedtime = gettime() - var_7f818f2478ec31c.lastendtime;
  return elapsedtime > var_c67b0d1efae62556;
}

function private function_82d00483a3a881c6(activitytype, activity, var_a2f773cb2943e35e) {
  level endon(#"game_ended");
  var_5b110820daa2b673 = function_25bc283988806076();
  var_f2e443941f2496ff = var_5b110820daa2b673 < level.var_85b177faa9935b2a.maxActivitiesStarting;
  var_76696ccf5753d333 = activity.var_a9af37723effa9c5.var_51f5a92414c2f4f8 && level.var_b2ca1f64a6378832 || var_f2e443941f2496ff;
  skirmish_activities::function_ab382591cebc98b5(level.var_8f31e0730d6d5aec, activity.var_7f818f2478ec31c, activity.var_a9af37723effa9c5.var_51f5a92414c2f4f8, var_76696ccf5753d333);
  level.var_85b177faa9935b2a.running[activitytype][activity.activityname].var_42c03680eb636de = getsystemtime();
  [[activity.var_5ea70f8995480aad]](self, activity.var_a9af37723effa9c5);
  var_a2f773cb2943e35e notify(#"hash_686b852d5ec37ae0");

  if(!level.var_1a86d9ee865de215) {
    audio_utility::function_63bf1584c79c055(level.players, "uin_t10_skirmish_objective_available");
    level.var_1a86d9ee865de215 = 1;
    level utility::delaythread(0.5, &function_5a5f56b1212c93a5);
  }
}

function private function_5a5f56b1212c93a5() {
  level endon(#"game_ended");
  level.var_1a86d9ee865de215 = 0;
}

function private function_353d7636318ba593() {
  level endon(#"game_ended");
  wait 10;
  level.var_44935d4fd7e875f9 = 1;

  if(level.var_b5887d2493fadea5) {
    level.var_b5887d2493fadea5.debugmode = 1;
  }

  logstring("<dev string:x8c>");

  foreach(zone in level.var_85b177faa9935b2a.var_7f818f2478ec31c) {
    randomcolor = (randomfloat(1), randomfloat(1), randomfloat(1));

    foreach(activitytype in zone.activities) {
      foreach(objective in activitytype) {
        if(objective.activitytype == #"secure" && !level.var_85b177faa9935b2a.var_61c006b49d4bc07d) {
          continue;
        }

        objective.var_50a7e9d368b47e7d = 0;
        function_387d8b4109af4dc9(objective);

        if(objective.var_a9af37723effa9c5.location) {
          print3d(objective.var_a9af37723effa9c5.location + (0, 0, 200), objective.var_7f818f2478ec31c, randomcolor, 1, 30, 60000, 1);
          logstring("<dev string:xdf>" + objective.var_7f818f2478ec31c + "<dev string:xff>" + getxhash(objective.activitytype) + "<dev string:x106>" + getxhash(objective.activityname));
          continue;
        }

        logstring("<dev string:x10d>" + objective.var_7f818f2478ec31c + "<dev string:xff>" + getxhash(objective.activitytype) + "<dev string:x106>" + getxhash(objective.activityname) + "<dev string:x135>");
      }
    }
  }

  logstring("<dev string:x14a>" + level.var_85b177faa9935b2a.var_7f818f2478ec31c.size);
}

# /