/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\bots\bots_gametype_rugby.gsc
***************************************************/

#using script_2105f331571342b9;
#using script_6276e85e5a96fa38;
#using script_66a15b717418650a;
#using scripts\common\game_utility;
#using scripts\common\utility;
#using scripts\mp\autopilot;
#using scripts\mp\bots\bots;
#using scripts\mp\bots\bots_gametype_common;
#using scripts\mp\gametypes\rugby;

#namespace bots_gametype_rugby;

function main() {
  setup_callbacks();
  function_e4604f10ba339efd();
}

function setup_callbacks() {
  level.bot_funcs["gametype_think"] = &bot_rugby_think;
  level.bot_funcs["crate_can_use"] = &crate_can_use;
  level.bot_funcs["know_enemies_on_start"] = undefined;
  level.bot_funcs["jugg_picked_up_cancel"] = &function_3491077bc9ecc84d;
  autopilot::initialize(undefined, undefined, ["bot_rugby_think", "clear_script_goal_on"]);
}

function function_e4604f10ba339efd() {
  function_f723c4f58a2d6bcb();
  bots_util::bot_waittill_bots_enabled();
  succeeded = function_5c6ff5a41fec8755(["_allies", "_axis"]);

  if(succeeded) {
    level.protect_radius = 1200;
    level.bot_gametype_precaching_done = 1;
  }
}

function bot_rugby_think() {
  self notify(#"bot_rugby_think");
  self endon(#"bot_rugby_think");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  setdevdvarifuninitialized(@ "hash_54b3dbf61a166e11", 0);
  level thread function_4959e75a6e49e6c();

  while(!isDefined(level.bot_gametype_precaching_done)) {
    wait 0.05;
  }

  function_8890bfda779ce375();
  self botsetflag("disable_separation", 1);
  self botsetflag("grenade_objectives", 1);
  self botsetflag("use_obj_path_style", 1);
  self.next_time_hunt_carrier = gettime();

  if(!isDefined(level.next_game_update_time)) {
    level.next_game_update_time = gettime() + 100;
  }

  for(;;) {
    wait 0.05;

    if(gettime() >= level.next_game_update_time) {
      level.next_game_update_time = gettime() + 100;
    }

    if(self.health <= 0) {
      continue;
    }

    if(!isDefined(level.rugbyjugg)) {
      if(namespace_e66958b802aa4fc3::function_e2d58af2fcf2c5c8("seek_rugby_jugg", undefined) == 0) {
        action_thread = &function_810f2d7fe798b9f2;
        extra_params = spawnStruct();
        extra_params.object = level.rugby.activejuggcrates[0];
        extra_params.script_goal_radius = 16;
        extra_params.should_abort = level.bot_funcs["jugg_picked_up_cancel"];
        extra_params.action_thread = action_thread;
        var_9f4325dbeb7288ba = getclosestpointonnavmesh(level.rugby.activejuggcrates[0].origin, self);
        namespace_e66958b802aa4fc3::function_c26e2e035338c78e("seek_rugby_jugg", var_9f4325dbeb7288ba, 99, extra_params);
      }

      continue;
    }

    if(self == level.rugbyjugg) {
      if(game["switchedsides"]) {
        endzone = level.rugby.endzones[self.team][0];
      } else {
        endzone = level.rugby.endzones[utility::get_enemy_team(self.team)][0];
      }

      var_8c91f76f96080f7f = function_ed59c010f814ba72(endzone.trigger);
      self botsetscriptgoal(var_8c91f76f96080f7f.origin, 0, "critical", var_8c91f76f96080f7f.angles[1]);
      bots_util::bot_waittill_goal_or_fail();
      continue;
    }

    if(level.rugbyjugg.team == self.team) {
      if(!namespace_14346d439f44a158::function_5abb3c7182ac7629()) {
        namespace_14346d439f44a158::guard_player(level.rugbyjugg, 400);
      }

      continue;
    }

    if(gettime() > self.next_time_hunt_carrier || sighttracepassed(self.origin + (0, 0, 77), level.rugbyjugg.origin + (0, 0, 77), 0, self)) {
      self botsetscriptgoal(level.rugbyjugg.origin, 16, "hunt");
      self.next_time_hunt_carrier = gettime() + randomintrange(4500, 5500);
    }
  }
}

function function_ed59c010f814ba72(trigger) {
  if(trigger.tacpoints.size >= 2) {
    var_e1acf4d74f662282 = arrayrandomize(trigger.tacpoints);
    return var_e1acf4d74f662282[0];
  }

  return trigger.tacpoints[0];
}

function function_3491077bc9ecc84d(goal) {
  if(isDefined(level.rugbyjugg)) {
    return true;
  }

  return false;
}

function function_810f2d7fe798b9f2(goal) {
  succeeded = function_6d30374006219338(rugby::function_5a3184d680092b8b() + 2, "jugg_captured", randomint(100) > 50);
  self botclearscriptgoal();

  if(succeeded) {}
}

function function_6d30374006219338(time, var_5a246526fc7a759a, emergency_plant, dont_prone) {
  var_38c52e73628abd03 = 0;

  if(self botgetdifficultysetting("strategyLevel") == 1) {
    var_38c52e73628abd03 = 40;
  } else if(self botgetdifficultysetting("strategyLevel") >= 2) {
    var_38c52e73628abd03 = 80;
  }

  if(randomint(100) < var_38c52e73628abd03 && !dont_prone) {
    self botsetstance("prone");
    wait 0.2;
  }

  if(self botgetdifficultysetting("strategyLevel") > 0 && !emergency_plant) {}

  self botpressbutton("use", time);
  result = bots_util::bot_usebutton_wait(time, var_5a246526fc7a759a, "use_interrupted");
  self botsetstance("none");
  self botclearbutton("use");
  succeeded = result == var_5a246526fc7a759a;
  return succeeded;
}

function waittill_usebutton_released_or_time_or_bomb_planted(time) {
  time_started = gettime();
  var_7ec27c770939e4c7 = time_started + time * 1000;
  wait 0.05;

  while(self useButtonPressed() && gettime() < var_7ec27c770939e4c7 && level.bombplanted) {
    wait 0.05;
  }
}

function is_defending_bombzone() {
  return namespace_14346d439f44a158::function_d936edca0cf34396();
}

function function_8890bfda779ce375() {
  if(level.bots_gametype_initialized) {
    return;
  }

  level.bots_gametype_initialized = 1;
}

function function_f723c4f58a2d6bcb() {
  wait 1;
  function_9f7e8b1ffe5c561e(level.rugby.endzones["allies"][0].trigger);
  function_9f7e8b1ffe5c561e(level.rugby.endzones["axis"][0].trigger);
  level.var_3cea2151bc5f621b = 1;
}

function function_9f7e8b1ffe5c561e(element) {
  if(!isDefined(element.tacpoints)) {
    element.tacpoints = function_bad8552afaeb33fd(element);
  }
}

function function_b138ca4e70c57422() {
  if(!level.bombplanted) {
    if(isDefined(level.team_planted_bomb)) {
      level.team_planted_bomb = undefined;
      level.bomb_carrier = undefined;
    }

    prev_carrier = level.bomb_carrier;
    level.bomb_carrier = undefined;

    foreach(player in level.participants) {
      if(isalive(player) && player.isbombcarrier) {
        level.bomb_carrier = player;
      }
    }

    var_c87f1a88739abc7 = 0;

    if(!isDefined(prev_carrier) && isDefined(level.bomb_carrier)) {
      assert(namespace_e4660467b9c59405::isteamparticipant(level.bomb_carrier));
      var_c87f1a88739abc7 = 1;

      if(isai(level.bomb_carrier)) {
        level.bomb_carrier thread bomber_think();
      }
    } else if(isDefined(prev_carrier) && !isDefined(level.bomb_carrier)) {
      var_c87f1a88739abc7 = 1;
    }

    if(var_c87f1a88739abc7) {
      foreach(player in level.participants) {
        if(namespace_e4660467b9c59405::isaiteamparticipant(player)) {
          player namespace_14346d439f44a158::function_87e8deae08ce1a0();
        }
      }
    }

    return;
  }

  if(isDefined(level.bombowner) && !isDefined(level.team_planted_bomb)) {
    level.team_planted_bomb = level.bombowner.team;
    level.last_time_calc_defuser = gettime();
  }

  if(!isalive(level.bomb_defuser) || gettime() > level.last_time_calc_defuser + 1000) {
    defusers = [];

    foreach(player in level.participants) {
      if(isalive(player) && namespace_e4660467b9c59405::isaiteamparticipant(player) && player.team != level.team_planted_bomb) {
        defusers[defusers.size] = player;
      }
    }

    if(defusers.size > 0) {
      bombzone = level.objectives[utility::get_enemy_team(level.team_planted_bomb)];
      defusers_sorted = utility::get_array_of_closest(bombzone.curorigin, defusers);

      if(level.bomb_defuser != defusers_sorted[0]) {
        prev_defuser = level.bomb_defuser;
        level.bomb_defuser = defusers_sorted[0];
        level.bomb_defuser namespace_14346d439f44a158::function_87e8deae08ce1a0();

        if(isDefined(prev_defuser)) {
          prev_defuser notify(#"no_longer_bomb_defuser");
        }
      }
    }
  }
}

function bomber_think() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(!level.bombplanted && self.isbombcarrier) {
    followers = [];

    foreach(player in level.participants) {
      if(isalive(player) && namespace_e4660467b9c59405::isaiteamparticipant(player) && player.team == self.team && player namespace_14346d439f44a158::function_5abb3c7182ac7629()) {
        followers[followers.size] = player;
      }
    }

    num_behind = 0;

    foreach(follower in followers) {
      var_b88d2ef519caf26a = distancesquared(self.origin, follower.origin);
      var_ad4c9d93b2503ac8 = follower.bot_defending_radius * follower.bot_defending_radius;
      var_a53ac3aaa6792366 = follower.bot_defending_radius * 2 * follower.bot_defending_radius * 2;

      if(var_b88d2ef519caf26a > var_ad4c9d93b2503ac8 && var_b88d2ef519caf26a < var_a53ac3aaa6792366) {
        num_behind++;
      }
    }

    self setmovespeedscale(1 - 0.15 * num_behind);
    wait 1;
  }
}

function crate_can_use(crate) {
  if(isagent(self) && !isDefined(crate.boxtype)) {
    return false;
  }

  if(!bots::function_c84d79ce363ba645(crate)) {
    return false;
  }

  if(self.isbombcarrier) {
    return false;
  }

  if(!namespace_14346d439f44a158::function_5abb3c7182ac7629() && !namespace_14346d439f44a158::function_d936edca0cf34396() && !namespace_14346d439f44a158::function_737443eaedb33690()) {
    return true;
  }

  return false;
}

function function_5c6ff5a41fec8755(var_4bcab7b15bd18d4e) {
  var_61fbb895c8a0f79e = 0;

  foreach(endzone in level.rugby.endzones) {
    wait_time = 1;

    if(gettime() < 5000) {
      wait_time = max(1, 5 - gettime() / 1000);
    }

    if(!isDefined(endzone[0].trigger)) {
      wait wait_time;
      return false;
    }

    if(endzone[0].trigger.tacpoints.size < 3) {
      wait wait_time;
      assertmsg("<dev string:x24>" + "<dev string:x2e>" + endzone[0].trigger.origin + "<dev string:x3d>");

      if(endzone[0].trigger.tacpoints.size < 1) {
        var_61fbb895c8a0f79e = 1;
      }
    }

  }

  if(!var_61fbb895c8a0f79e) {
    function_6fd1e7152e30ff4f();
  }

  return !var_61fbb895c8a0f79e;
}

function function_6fd1e7152e30ff4f() {
  assert(isDefined(level.rugby.endzones));
  entrance_origin_points = [];
  var_53cf6793a1fcc4e2 = [];
  index = 0;

  foreach(endzone in level.rugby.endzones) {
    entrance_origin_points[index] = utility::array_random(endzone[0].trigger.tacpoints).origin;
    var_53cf6793a1fcc4e2[index] = "zone" + endzone[0].trigger.objectivekey;
    index++;
  }

  bots_gametype_common::bot_cache_entrances(entrance_origin_points, var_53cf6793a1fcc4e2, 1);
}

function function_4959e75a6e49e6c() {
  while(true) {
    if(getdvarint(@ "hash_f66db1fdabed015d", 0) == 1) {
      setdevdvar(@ "hash_54b3dbf61a166e11", 0);
      self botpressbutton("<dev string:x6e>", 11);
      wait 0.05;
    }

    wait 0.05;
  }
}

# /