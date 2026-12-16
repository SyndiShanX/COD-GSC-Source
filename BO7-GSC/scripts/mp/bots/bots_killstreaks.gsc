/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\bots\bots_killstreaks.gsc
************************************************/

#using script_6276e85e5a96fa38;
#using script_6995a3eb7d571a9f;
#using scripts\common\utility;
#using scripts\mp\bots\bots_sentry;
#using scripts\mp\bots\bots_util;

#namespace bots_killstreaks;

function bot_killstreak_setup() {
  bot_register_killstreak_func("radar_ping", &bot_killstreak_simple_use);
  bot_register_killstreak_func("skewer", &bot_killstreak_simple_use);
  bot_register_killstreak_func("uav", &bot_killstreak_simple_use);
  bot_register_killstreak_func("counter_uav", &bot_killstreak_simple_use);
  bot_register_killstreak_func("airdrop_escort", &bot_killstreak_simple_use);
  bot_register_killstreak_func("ground_drone_unit", &bot_killstreak_simple_use);
  bot_register_killstreak_func("airdrop", &bot_killstreak_drop_outside);
  bot_register_killstreak_func("dawg", &bot_killstreak_drop_outside);
  bot_register_killstreak_func("remote_turret", &bot_killstreak_sentry);
}

function bot_register_killstreak_func(name, func, can_use) {
  if(!isDefined(level.var_44c933670937057d)) {
    level.var_44c933670937057d = [];
  }

  streakdata = spawnStruct();
  streakdata.func = func;
  streakdata.can_use = can_use;
  level.var_44c933670937057d[name] = streakdata;
}

function bot_is_killstreak_supported(name) {
  if(!isDefined(name)) {
    return false;
  }

  if(!isDefined(level.var_44c933670937057d[name])) {
    return false;
  }

  return true;
}

function bot_can_use_killstreak(name) {
  can_use_killstreak_function = level.var_44c933670937057d[name].can_use;

  if(!isDefined(can_use_killstreak_function)) {
    return 1;
  }

  return self[[can_use_killstreak_function]]();
}

function function_eb7de1494081c532(killstreak_info, var_a50f4ed328a50501) {
  use_function = level.var_44c933670937057d[killstreak_info.streakname].func;
  assert(isDefined(use_function));
  self[[use_function]](killstreak_info, var_a50f4ed328a50501);
}

function bot_switch_to_killstreak_weapon(killstreak_info, var_a50f4ed328a50501) {
  thread killstreaks::triggerkillstreak(killstreak_info, var_a50f4ed328a50501);
}

function bot_think_killstreak() {
  self notify(#"bot_think_killstreak");
  self endon(#"bot_think_killstreak");
  self endon(#"death_or_disconnect");
  self endon(#"exit_autopilot");
  level endon(#"game_ended");

  while(true) {
    wait randomfloatrange(1, 2);
    killstreaks_array = self.streakdata.streaks;

    if(!isDefined(killstreaks_array) || killstreaks_array.size == 0) {
      continue;
    }

    if(!namespace_c54aa8935cdfac9f::bot_allowed_to_use_killstreaks()) {
      continue;
    }

    foreach(var_a50f4ed328a50501, killstreak_info in killstreaks_array) {
      if(!isDefined(killstreak_info)) {
        continue;
      }

      if(!isDefined(killstreak_info.streakname)) {
        continue;
      }

      if(killstreak_info.available == 1) {
        if(!bot_is_killstreak_supported(killstreak_info.streakname)) {
          continue;
        }

        if(!bot_can_use_killstreak(killstreak_info.streakname)) {
          continue;
        }

        wait randomintrange(2, 6);

        if(!namespace_c54aa8935cdfac9f::bot_allowed_to_use_killstreaks() || !bot_can_use_killstreak(killstreak_info.streakname)) {
          break;
        }

        function_eb7de1494081c532(killstreak_info, var_a50f4ed328a50501);
      }
    }
  }
}

function bot_killstreak_simple_use(killstreak_info, var_a50f4ed328a50501) {
  bot_switch_to_killstreak_weapon(killstreak_info, var_a50f4ed328a50501);
}

function bot_killstreak_drop_anywhere(killstreak_info, var_a50f4ed328a50501) {
  bot_killstreak_drop(killstreak_info, var_a50f4ed328a50501, "anywhere");
}

function bot_killstreak_drop_outside(killstreak_info, var_a50f4ed328a50501) {
  bot_killstreak_drop(killstreak_info, var_a50f4ed328a50501, "outside");
}

function bot_killstreak_drop_hidden(killstreak_info, var_a50f4ed328a50501) {
  bot_killstreak_drop(killstreak_info, var_a50f4ed328a50501, "hidden");
}

function bot_killstreak_drop(killstreak_info, var_a50f4ed328a50501, drop_where = "anywhere") {
  tacpoint_target = undefined;

  if(drop_where == "outside") {
    outside_tacpoints = [];
    var_713659199552a321 = bots_util::function_785b7ca2538863b0(0, 750, 0.6, 1);

    foreach(tacpoint in var_713659199552a321) {
      if(tacpointexposedtosky(tacpoint)) {
        outside_tacpoints[outside_tacpoints.size] = tacpoint;
      }
    }

    if(var_713659199552a321.size > 5 && outside_tacpoints.size > var_713659199552a321.size * 0.6) {
      outside_tacpoints_sorted = utility::get_array_of_closest(self.origin, outside_tacpoints, undefined, undefined, undefined, 150);

      if(outside_tacpoints_sorted.size > 0) {
        tacpoint_target = utility::array_random(outside_tacpoints_sorted);
      } else {
        tacpoint_target = utility::array_random(outside_tacpoints);
      }
    }
  } else if(drop_where == "hidden") {
    var_3f1b6cea1ec58ba0 = function_a034a927128ada11(self.origin, 256, 0, 40);
    var_ee2b73b69a2b2e6f = self getnearesttacpoint();

    if(isDefined(var_ee2b73b69a2b2e6f)) {
      var_6255622f2cc1e7b9 = [];

      foreach(tacpoint in var_3f1b6cea1ec58ba0) {
        if(tacpointsvisible(var_ee2b73b69a2b2e6f, tacpoint)) {
          var_6255622f2cc1e7b9[var_6255622f2cc1e7b9.size] = tacpoint;
        }
      }

      tacpoint_target = bots_util::function_ec1247a9311f67a4("bot_killstreak_drop -> hide", var_6255622f2cc1e7b9, 1, "hide");
    }
  }

  if(isDefined(tacpoint_target) || drop_where == "anywhere") {
    self botsetflag("disable_movement", 1);

    if(isDefined(tacpoint_target)) {
      self botlookatpoint(tacpoint_target.groundpos, 2.45, "script_forced");
    }

    bot_switch_to_killstreak_weapon(killstreak_info, var_a50f4ed328a50501);
    wait 2;
    self botpressbutton("attack");
    wait 1.5;
    self botsetflag("disable_movement", 0);
  }
}

function bot_killstreak_sentry(killstreak_info, var_a50f4ed328a50501) {
  bots_sentry::function_8df6526373cd03ae(killstreak_info, var_a50f4ed328a50501, "turret");
}

function bot_think_watch_aerial_killstreak() {
  self notify(#"bot_think_watch_aerial_killstreak");
  self endon(#"bot_think_watch_aerial_killstreak");
  self endon(#"bot_suspended");
  self endon(#"exit_autopilot");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(!isDefined(level.last_global_badplace_time)) {
    level.last_global_badplace_time = -10000;
  }

  level.killstreak_global_bp_exists_for["allies"] = [];
  level.killstreak_global_bp_exists_for["axis"] = [];
  currently_hiding = 0;
  var_f7b410b6e5177d3b = randomfloatrange(0.05, 4);

  while(true) {
    if(self function_bece775663e54d92()) {
      wait 1;
      continue;
    }

    wait var_f7b410b6e5177d3b;
    var_f7b410b6e5177d3b = randomfloatrange(0.05, 4);
    assert(!isDefined(level.remote_mortar));

    if(bots_util::bot_is_remote_or_linked()) {
      continue;
    }

    if(self botgetdifficultysetting("strategyLevel") == 0) {
      continue;
    }

    var_5e5d723ffd290cb6 = 0;

    if(isDefined(level.chopper) && level.chopper.team != self.team) {
      var_5e5d723ffd290cb6 = 1;
    }

    if(isDefined(level.lbsniper) && level.lbsniper.team != self.team) {
      var_5e5d723ffd290cb6 = 1;
    }

    if(!currently_hiding && var_5e5d723ffd290cb6) {
      currently_hiding = 1;
      self botsetflag("hide_indoors", 1);
    }

    if(currently_hiding && !var_5e5d723ffd290cb6) {
      currently_hiding = 0;
      self botsetflag("hide_indoors", 0);
    }
  }
}

function try_place_global_badplace(var_9f60c53630748f0, var_881d51f3ee0dc760) {
  if(!isDefined(level.killstreak_global_bp_exists_for[self.team][var_9f60c53630748f0])) {
    level.killstreak_global_bp_exists_for[self.team][var_9f60c53630748f0] = 0;
  }

  if(!level.killstreak_global_bp_exists_for[self.team][var_9f60c53630748f0]) {
    level.killstreak_global_bp_exists_for[self.team][var_9f60c53630748f0] = 1;
    level thread monitor_enemy_dangerous_killstreak(self.team, var_9f60c53630748f0, var_881d51f3ee0dc760);
  }
}

function monitor_enemy_dangerous_killstreak(my_team, var_9f60c53630748f0, var_881d51f3ee0dc760) {
  assert(-1);
  wait_time = 0.5;

  while([[var_881d51f3ee0dc760]](my_team)) {
    if(gettime() > level.last_global_badplace_time + 4000) {
      level.last_global_badplace_time = gettime();
    }

    wait wait_time;
  }

  level.killstreak_global_bp_exists_for[my_team][var_9f60c53630748f0] = 0;
}