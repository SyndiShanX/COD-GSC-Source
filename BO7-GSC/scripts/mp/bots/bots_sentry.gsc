/*******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\bots\bots_sentry.gsc
*******************************************/

#using script_2105f331571342b9;
#using script_46e06758318a59e3;
#using script_491f292846afb8ca;
#using script_6276e85e5a96fa38;
#using script_66a15b717418650a;
#using scripts\mp\bots\bots_killstreaks;

#namespace bots_sentry;

function function_8df6526373cd03ae(killstreak_info, var_a50f4ed328a50501, targettype) {
  self endon(#"hash_240a9610b35494c8");

  while(gettime() < self.sentry_place_delay) {
    wait 1;
  }

  if(isDefined(self.enemy) && self.enemy.health > 0 && self botcanseeentity(self.enemy)) {
    return 1;
  }

  targetpoint = self.origin;

  if(targettype != "hide_nonlethal") {
    targetpoint = bot_sentry_choose_target(targettype);

    if(!isDefined(targetpoint)) {
      return 1;
    }
  }

  bot_sentry_add_goal(killstreak_info, var_a50f4ed328a50501, targetpoint, targettype);

  while(namespace_e66958b802aa4fc3::function_e2d58af2fcf2c5c8("sentry_placement")) {
    wait 0.5;
  }
}

function bot_sentry_add_goal(killstreak_info, var_a50f4ed328a50501, targetorigin, targettype) {
  placement = bot_sentry_choose_placement(killstreak_info, var_a50f4ed328a50501, targetorigin, targettype);

  if(isDefined(placement)) {
    namespace_e66958b802aa4fc3::function_aa5538686842c98e("sentry_placement");
    extra_params = spawnStruct();
    extra_params.object = placement;
    extra_params.script_goal_yaw = placement.yaw;
    extra_params.script_goal_radius = 16;
    extra_params.start_thread = &bot_sentry_path_start;
    extra_params.end_thread = &bot_sentry_cancel;
    extra_params.should_abort = &bot_sentry_should_abort;
    extra_params.action_thread = &bot_sentry_activate;
    self.placingitemstreakname = killstreak_info.streakname;
    namespace_e66958b802aa4fc3::function_c26e2e035338c78e("sentry_placement", placement.tacpoint, 0, extra_params);
  }
}

function bot_sentry_should_abort(tactical_goal) {
  self endon(#"death_or_disconnect");
  self endon(#"exit_autopilot");
  level endon(#"game_ended");

  if(isDefined(self.enemy) && self.enemy.health > 0 && self botcanseeentity(self.enemy)) {
    return true;
  }

  self.sentry_place_delay = gettime() + 1000;
  return false;
}

function bot_sentry_cancel_failsafe() {
  self endon(#"hash_97d1fab397e2782e");
  self endon(#"bot_sentry_ensure_exit");

  while(true) {
    if(isDefined(self.enemy) && self.enemy.health > 0 && self botcanseeentity(self.enemy)) {
      thread bot_sentry_cancel();
    }

    wait 0.05;
  }
}

function bot_sentry_path_start(tactical_goal) {
  thread bot_sentry_path_thread(tactical_goal);
}

function bot_sentry_path_thread(tactical_goal) {
  self endon(#"death_or_disconnect");
  self endon(#"exit_autopilot");
  level endon(#"game_ended");
  self endon(#"stop_tactical_goal");
  self endon(#"hash_b8ad01b33c92c445");
  self endon(#"hash_97d1fab397e2782e");
  self endon(#"hash_240a9610b35494c8");

  while(true) {
    if(distance2d(self.origin, tactical_goal.object.tacpoint.groundpos) < 400) {
      thread bots_util::bot_force_stance_for_time("stand", 5);
      childthread bot_sentry_cancel_failsafe();
      bots_killstreaks::bot_switch_to_killstreak_weapon(tactical_goal.object.killstreak_info, tactical_goal.object.var_a50f4ed328a50501);
      return;
    }

    wait 0.05;
  }
}

function bot_sentry_choose_target(targettype) {
  var_7237854e3be197ca = namespace_14346d439f44a158::function_fc868e0989c4f585();

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  if(isDefined(self.var_624c9f3d7225954)) {
    return self.var_624c9f3d7225954.groundpos;
  }

  tacpoints = function_a034a927128ada11(self.origin, 1000, 0, 512);
  tacpoints = bots_util::function_4eb61a3985ad712c(tacpoints);
  var_e437ce7a9c5d8619 = 5;

  if(targettype != "turret") {
    if(self botgetdifficultysetting("strategyLevel") == 1) {
      var_e437ce7a9c5d8619 = 10;
    } else if(self botgetdifficultysetting("strategyLevel") == 0) {
      var_e437ce7a9c5d8619 = 15;
    }
  }

  if(targettype == "turret_air") {
    targettacpoint = bots_util::function_ec1247a9311f67a4("bot_sentry_choose_target -> tacpoint pick exposed no sky", tacpoints, var_e437ce7a9c5d8619, "exposed", "ignore_no_sky");
  } else {
    targettacpoint = bots_util::function_ec1247a9311f67a4("bot_sentry_choose_target -> tacpoint pick exposed", tacpoints, var_e437ce7a9c5d8619, "exposed");
  }

  if(isDefined(targettacpoint)) {
    return targettacpoint.groundpos;
  }
}

function bot_sentry_choose_placement(killstreak_info, var_a50f4ed328a50501, targetorigin, targettype) {
  placement = undefined;
  tacpoints = function_a034a927128ada11(targetorigin, 1000, 0, 512);
  tacpoints = bots_util::function_4eb61a3985ad712c(tacpoints);
  var_e437ce7a9c5d8619 = 5;

  if(targettype != "turret") {
    if(self botgetdifficultysetting("strategyLevel") == 1) {
      var_e437ce7a9c5d8619 = 10;
    } else if(self botgetdifficultysetting("strategyLevel") == 0) {
      var_e437ce7a9c5d8619 = 15;
    }
  }

  if(targettype == "turret_air") {
    var_7bc03db521a3e2a3 = bots_util::function_ec1247a9311f67a4("bot_sentry_choose_placement -> tacpoint pick sentry no sky", tacpoints, var_e437ce7a9c5d8619, "sentry", targetorigin, "ignore_no_sky");
  } else if(targettype == "trap") {
    var_7bc03db521a3e2a3 = bots_util::function_ec1247a9311f67a4("bot_sentry_choose_placement -> tacpoint pick exposed", tacpoints, var_e437ce7a9c5d8619, "exposed");
  } else if(targettype == "hide_nonlethal") {
    var_7bc03db521a3e2a3 = bots_util::function_ec1247a9311f67a4("bot_sentry_choose_placement -> tacpoint pick hide", tacpoints, var_e437ce7a9c5d8619, "hide");
  } else {
    var_7bc03db521a3e2a3 = bots_util::function_ec1247a9311f67a4("bot_sentry_choose_placement -> tacpoint pick senty", tacpoints, var_e437ce7a9c5d8619, "sentry", targetorigin);
  }

  if(isDefined(var_7bc03db521a3e2a3)) {
    placement = spawnStruct();
    placement.tacpoint = var_7bc03db521a3e2a3;

    if(targetorigin != var_7bc03db521a3e2a3.groundpos && targettype != "hide_nonlethal") {
      placement.yaw = vectortoyaw(targetorigin - var_7bc03db521a3e2a3.groundpos);
    } else {
      placement.yaw = undefined;
    }

    placement.killstreak_info = killstreak_info;
    placement.var_a50f4ed328a50501 = var_a50f4ed328a50501;
  }

  return placement;
}

function bot_sentry_carried_obj() {
  var_7237854e3be197ca = self.carriedsentry;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  var_7237854e3be197ca = self.carriedims;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  var_7237854e3be197ca = self.carrieditem;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }
}

function bot_sentry_activate(tactical_goal) {
  bot_send_place_notify();
  wait 0.25;
  bot_sentry_ensure_exit();
  return true;
}

function bot_send_place_notify() {
  self notify(#"hash_e49a7b8c9327dc86");
  self notify(#"place_ims");
  self notify(#"placeplaceable");
  forwardloc = self.origin + anglesToForward(self.angles) * 50;
  self notify(#"equip_deploy_succeeded", undefined, undefined, forwardloc, self.angles);
}

function bot_send_cancel_notify() {
  self switchtoweapon("none");
  self enableweapons();
  self enableweaponswitch();
  self notify(#"hash_630bce678df63eb");
  self notify(#"hash_d1cba1f7dff35d9f");
  self notify(#"hash_974acb108a2d8c6");
}

function bot_sentry_cancel(tactical_goal) {
  self notify(#"hash_97d1fab397e2782e");
  bot_send_cancel_notify();
  bot_sentry_ensure_exit();
}

function bot_sentry_ensure_exit() {
  self notify(#"hash_fec96dcba18326fe");
  self notify(#"bot_sentry_ensure_exit");
  self endon(#"bot_sentry_ensure_exit");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self switchtoweapon("none");
  self botclearscriptgoal();
  self botsetstance("none");
  self enableweapons();
  self enableweaponswitch();
  wait 0.25;
  attempts = 0;

  while(isDefined(bot_sentry_carried_obj())) {
    attempts++;
    bot_send_cancel_notify();
    wait 0.25;

    if(attempts > 2) {
      bot_sentry_force_cancel();
    }
  }

  self notify(#"hash_240a9610b35494c8");
}

function bot_sentry_force_cancel() {
  if(isDefined(self.carriedsentry)) {
    self.carriedsentry autosentry::sentry_setcancelled();
  }

  if(isDefined(self.carrieditem)) {
    self.carrieditem placeable::oncancel(self.placingitemstreakname, 0);
  }

  self.carriedsentry = undefined;
  self.carriedims = undefined;
  self.carrieditem = undefined;
  self switchtoweapon("none");
  self enableweapons();
  self enableweaponswitch();
}