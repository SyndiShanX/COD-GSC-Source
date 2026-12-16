/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\bots\bots_gametype_sd.gsc
************************************************/

#using script_2105f331571342b9;
#using script_353e34c229ca1589;
#using script_3af635ec59e4f533;
#using script_6276e85e5a96fa38;
#using script_66a15b717418650a;
#using scripts\common\game_utility;
#using scripts\common\utility;
#using scripts\mp\autopilot;
#using scripts\mp\bots\bots;
#using scripts\mp\bots\bots_gametype_common;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\spawnlogic;

#namespace bots_gametype_sd;

function main() {
  setup_callbacks();
  bot_sd_start();
}

function setup_callbacks() {
  level.bot_funcs["crate_can_use"] = &crate_can_use;
  level.bot_funcs["gametype_think"] = &bot_sd_think;
  level.bot_funcs["should_start_cautious_approach"] = &should_start_cautious_approach_sd;
  level.bot_funcs["know_enemies_on_start"] = undefined;
  level.bot_funcs["notify_enemy_bots_bomb_used"] = &notify_enemy_team_bomb_used;
  autopilot::initialize(undefined, undefined, ["bot_sd_think", "clear_script_goal_on"]);
}

function bot_sd_start() {
  thread bots_gametype_common::function_542131a1e15d65d6();

  setup_bot_sd();
}

function crate_can_use(crate) {
  if(isagent(self) && !isDefined(crate.boxtype)) {
    return false;
  }

  if(!bots::function_c84d79ce363ba645(crate)) {
    return false;
  }

  if(!namespace_e4660467b9c59405::isteamparticipant(self)) {
    return true;
  }

  if(!isDefined(self.role)) {
    return false;
  }

  switch (self.role) {
    case #"hash_26452ec2b730b2b1":
    case #"hash_700eb8b52182808d":
    case #"hash_9af4ed111fd5e8cf":
      return false;
  }

  return true;
}

function setup_bot_sd() {
  level.bots_disable_team_switching = 1;
  level.initial_pickup_wait_time = 3000;
  bots_gametype_common::function_fe1f636ad76a5211();
  bots_util::bot_waittill_bots_enabled();
  level.bot_sd_override_zone_targets = [];
  level.bot_sd_override_zone_targets["axis"] = [];
  level.bot_sd_override_zone_targets["allies"] = [];
  level.bot_default_sd_role_behavior["atk_bomber"] = &atk_bomber_update;
  level.bot_default_sd_role_behavior["clear_target_zone"] = &clear_target_zone_update;
  level.bot_default_sd_role_behavior["defend_planted_bomb"] = &defend_planted_bomb_update;
  level.bot_default_sd_role_behavior["defuser"] = &bomb_defuser_update;
  level.bot_default_sd_role_behavior["investigate_someone_using_bomb"] = &investigate_someone_using_bomb_update;
  level.bot_default_sd_role_behavior["camp_bomb"] = &camp_bomb_update;
  level.bot_default_sd_role_behavior["defender"] = &defender_update;
  level.bot_default_sd_role_behavior["backstabber"] = &backstabber_update;
  level.bot_default_sd_role_behavior["random_killer"] = &random_killer_update;
  succeeded = 0;

  if(getprojectname() == "ZUL") {
    succeeded = bots_gametype_common::bot_verify_and_cache_bombzones(["_a", "_b", "_c"]);
  } else {
    succeeded = bots_gametype_common::bot_verify_and_cache_bombzones(["_a", "_b"]);
  }

  if(succeeded) {
    thread function_423e721be50f4376();
    thread bot_sd_ai_director_update();
    level.bot_gametype_precaching_done = 1;
  }
}

function function_423e721be50f4376() {
  flags::function_2f3408423ccc9b2e("bombZones_ready");
  wait 0.5;

  foreach(bombzone in level.objectives) {
    bombzone thread bots_gametype_common::monitor_bombzone_control();
  }
}

function bot_sd_think() {
  self notify(#"bot_sd_think");
  self endon(#"bot_sd_think");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self.has_started_thinking = undefined;

  while(!isDefined(level.bot_gametype_precaching_done)) {
    wait 0.05;
  }

  self botsetflag("disable_separation", 1);
  self botsetflag("grenade_objectives", 1);
  self botsetflag("use_obj_path_style", 1);
  attacker_team = game["attackers"];
  var_77b4db567818d0cc = 1;
  bomb_carrier = gameobjects_shared::function_27b41162412d1d4a(level.sdbomb);

  if(isDefined(level.sdbomb) && bomb_carrier == self && self.role == "atk_bomber") {
    var_77b4db567818d0cc = 0;
  }

  if(var_77b4db567818d0cc) {
    self.role = undefined;

    if(level.atk_bomber == self) {
      level.atk_bomber = undefined;
    }
  }

  self.suspend_sd_role = undefined;
  self.has_started_thinking = 0;
  self.atk_bomber_no_path_to_bomb_count = 0;
  self.scripted_path_style = undefined;
  self.defender_set_script_pathstyle = undefined;
  self.defuser_bad_path_counter = 0;
  var_a9fabced987bb0ad = gameobjects_shared::get_origin(level.sdbomb);

  if(!isDefined(level.initial_bomb_location) && !level.multibomb) {
    level.initial_bomb_location = var_a9fabced987bb0ad;
    level.var_c418e3d852dc3169 = findclosesttacpointinsight(var_a9fabced987bb0ad);
  }

  if(self.team == attacker_team && !isDefined(level.can_pickup_bomb_time)) {
    var_600da5bc6761bba3 = 0;

    if(!level.multibomb) {
      players = bots_gametype_common::get_living_players_on_team(attacker_team);

      foreach(player in players) {
        if(!isai(player)) {
          var_600da5bc6761bba3 = 1;
        }
      }
    }

    if(var_600da5bc6761bba3) {
      time = 6000;
      level.can_pickup_bomb_time = gettime() + time;
      badplace_cylinder("bomb", time / 1000, var_a9fabced987bb0ad, 75, 300, attacker_team);
    }
  }

  while(true) {
    if(self function_bece775663e54d92()) {
      wait 1;
      continue;
    }

    wait randomintrange(1, 3) * 0.05;

    if(self.health <= 0) {
      continue;
    }

    self.has_started_thinking = 1;

    if(!isDefined(self.role)) {
      initialize_sd_role();
    }

    if(isDefined(self.suspend_sd_role)) {
      continue;
    }

    if(self.team == attacker_team) {
      bomb_carrier = gameobjects_shared::function_27b41162412d1d4a(level.sdbomb);

      if(!level.multibomb && isDefined(level.can_pickup_bomb_time) && gettime() < level.can_pickup_bomb_time && !isDefined(bomb_carrier)) {
        var_a9fabced987bb0ad = gameobjects_shared::get_origin(level.sdbomb);

        if(!namespace_14346d439f44a158::function_4155ef0fb8be38d4(var_a9fabced987bb0ad)) {
          var_23f92859a855dad9 = findclosesttacpointinsight(var_a9fabced987bb0ad);

          if(isDefined(var_23f92859a855dad9)) {
            optional_params["nearest_tacpoint_to_center"] = var_23f92859a855dad9;
            namespace_14346d439f44a158::function_b5f1b34e3f9d1f00(var_a9fabced987bb0ad, 900, optional_params);
          } else {
            level.can_pickup_bomb_time = gettime();
          }
        }
      } else {
        self[[level.bot_default_sd_role_behavior[self.role]]]();
      }

      continue;
    }

    if(level.bombplanted) {
      if(isDefined(level.sdbombmodel) && distancesquared(self.origin, level.sdbombmodel.origin) > squared(level.protect_radius * 2)) {
        if(!isDefined(self.defender_set_script_pathstyle)) {
          self.defender_set_script_pathstyle = 1;
          self botsetpathingstyle("scripted");
        }
      } else if(isDefined(self.defender_set_script_pathstyle) && !isDefined(self.scripted_path_style)) {
        self.defender_set_script_pathstyle = undefined;
        self botsetpathingstyle(undefined);
      }
    }

    if(level.bombplanted && isDefined(level.sdbombmodel) && isDefined(level.bomb_defuser) && self.role != "defuser") {
      if(!namespace_14346d439f44a158::function_4155ef0fb8be38d4(level.sdbombmodel.origin)) {
        self botclearscriptgoal();
        namespace_14346d439f44a158::function_b5f1b34e3f9d1f00(level.sdbombmodel.origin, level.protect_radius);
      }

      continue;
    }

    self[[level.bot_default_sd_role_behavior[self.role]]]();
  }
}

function bomber_disable_movement_for_time(time) {
  self endon(#"death");
  self endon(#"disconnect");
  level endon(#"game_ended");
  self botsetflag("disable_movement", 1);
  self botsetstance("stand");
  wait time;
  self botsetflag("disable_movement", 0);
  self botsetstance("none");
}

function atk_bomber_update() {
  self endon(#"new_role");
  assert(level.atk_bomber == self);

  if(namespace_14346d439f44a158::function_5abb3c7182ac7629()) {
    namespace_14346d439f44a158::function_87e8deae08ce1a0();
  }

  bomb_carrier = gameobjects_shared::function_27b41162412d1d4a(level.sdbomb);

  if(isDefined(level.sdbomb) && isalive(bomb_carrier) && bomb_carrier != self) {
    wait 0.7;

    if(isalive(bomb_carrier) && bomb_carrier != self) {
      println("<dev string:x24>" + self.role);
      println("<dev string:x3a>" + bomb_carrier.name);
      println("<dev string:x53>" + (bomb_carrier.role ?? "<dev string:x71>"));
      assertmsg("<dev string:x7b>" + self.name + "<dev string:x80>");
    }
  }

  if(!self.isbombcarrier && !level.multibomb) {
    if(level.bombplanted) {
      assertmsg("<dev string:x7b>" + self.name + "<dev string:xdc>");
      level.atk_bomber = undefined;
      namespace_e66958b802aa4fc3::function_cc25551f45595708();
      bot_set_role("defend_planted_bomb");
      return;
    }

    if(isDefined(level.sdbomb)) {
      var_a9fabced987bb0ad = gameobjects_shared::get_origin(level.sdbomb);

      if(!isDefined(self.last_bomb_location)) {
        self.last_bomb_location = var_a9fabced987bb0ad;
      }

      if(distancesquared(self.last_bomb_location, var_a9fabced987bb0ad) > 4) {
        self botclearscriptgoal();
        self.last_bomb_location = var_a9fabced987bb0ad;
      }
    }

    if(self bothasscriptgoal()) {
      goal = self botgetscriptgoal();

      if(distancesquared(goal, self.origin) < 100) {
        if(!isDefined(self.var_323d2f695e39e1a6) || distancesquared(self.var_323d2f695e39e1a6, goal) >= 100) {
          assertmsg("<dev string:x130>" + goal + "<dev string:x19b>" + gameobjects_shared::get_origin(level.sdbomb));
        }

        self.var_323d2f695e39e1a6 = goal;
      }
    }

    if(self.atk_bomber_no_path_to_bomb_count >= 2) {
      var_a9fabced987bb0ad = gameobjects_shared::get_origin(level.sdbomb);
      tacpoints = function_7801d05a86b06144(var_a9fabced987bb0ad, 512, 0);

      if(tacpoints.size > 0) {
        best_tacpoint = tacpoints[0];
      }

      if(isDefined(best_tacpoint)) {
        self botsetscriptgoal(best_tacpoint.groundpos, 20, "critical");
        bots_util::bot_waittill_goal_or_fail();

        if(isDefined(level.sdbomb)) {
          bomb_carrier = gameobjects_shared::function_27b41162412d1d4a(level.sdbomb);

          if(!isDefined(bomb_carrier)) {
            gameobjects_shared::function_5a2d24ac6af6b087(level.sdbomb, self);
          }
        }

        return;
      }

      assertmsg("<dev string:x1ac>" + var_a9fabced987bb0ad);
      return;
    }

    if(!self bothasscriptgoal()) {
      var_a9fabced987bb0ad = gameobjects_shared::get_origin(level.sdbomb);
      var_bb2903ceb6bc80b9 = self getclosestreachablepointonnavmesh(var_a9fabced987bb0ad);

      if(isDefined(var_bb2903ceb6bc80b9)) {
        set_goal = self botsetscriptgoal(var_a9fabced987bb0ad, 0, "critical");

        if(set_goal) {
          childthread bomber_monitor_no_path();
        }
      } else {
        tacpoints = function_7801d05a86b06144(var_a9fabced987bb0ad, 512, 0);

        if(tacpoints.size > 0) {
          self botsetscriptgoal(tacpoints[0], 0, "critical");
          bots_util::bot_waittill_goal_or_fail();
        }

        if(isDefined(level.sdbomb)) {
          bomb_carrier = gameobjects_shared::function_27b41162412d1d4a(level.sdbomb);

          if(!isDefined(bomb_carrier)) {
            var_bb2903ceb6bc80b9 = self getclosestreachablepointonnavmesh(var_a9fabced987bb0ad);

            if(!isDefined(var_bb2903ceb6bc80b9)) {
              level.sdbomb gameobjects::setpickedup(self);
            }
          }
        }
      }
    }

    return;
  }

  bomb_carrier = gameobjects_shared::function_27b41162412d1d4a(level.sdbomb);
  assert(self == bomb_carrier || level.multibomb);

  if(gettime() < self.dont_plant_until_time) {
    return;
  }

  if(!isDefined(level.bomb_zone_assaulting)) {
    level.bomb_zone_assaulting = utility::array_random(level.objectives);
  }

  self.bombzonegoal = level.bomb_zone_assaulting;

  if(!isDefined(level.initial_bomb_pickup_time) || gettime() - level.initial_bomb_pickup_time < level.initial_pickup_wait_time) {
    level.initial_bomb_pickup_time = gettime() + level.initial_pickup_wait_time;
    thread bomber_disable_movement_for_time(level.initial_pickup_wait_time / 1000);
    wait level.initial_pickup_wait_time / 1000;
  }

  self botclearscriptgoal();

  if(level.attack_behavior == "rush") {
    self botsetpathingstyle("scripted");
    var_8c91f76f96080f7f = bots_gametype_common::function_932ed5184bc553f2(self.bombzonegoal, 1);

    if(!isDefined(var_8c91f76f96080f7f)) {
      foreach(objective in level.objectives) {
        if(objective != level.bomb_zone_assaulting) {
          level.bomb_zone_assaulting = objective;
          return;
        }
      }
    }

    self botsetscriptgoal(var_8c91f76f96080f7f, 0, "critical");
  }

  pathresult = bots_util::bot_waittill_goal_or_fail();

  if(pathresult == "goal") {
    time_left = get_round_end_time() - gettime();
    var_59b724c2a68d0a75 = time_left - level.planttime * 2 * 1000;
    var_9c5d2bb9487a212f = gettime() + var_59b724c2a68d0a75;

    if(var_59b724c2a68d0a75 > 0) {
      bots_util::bot_waittill_out_of_combat_or_time(var_59b724c2a68d0a75);
    }

    emergency_plant = gettime() >= var_9c5d2bb9487a212f;
    succeeded = bots_gametype_common::bombzone_press_use(level.planttime + 2, "bomb_planted", emergency_plant);
    self botclearscriptgoal();

    if(succeeded) {
      assert(level.bombplanted);
      namespace_e66958b802aa4fc3::function_cc25551f45595708();
      bot_set_role("defend_planted_bomb");
      return;
    }

    assert(!level.bombplanted);

    if(var_59b724c2a68d0a75 > 5000) {
      self.dont_plant_until_time = gettime() + 5000;
    }
  }
}

function get_round_end_time() {
  if(level.bombplanted) {
    return level.defuseendtime;
  }

  return gettime() + gamelogic_mp::gettimeremaining();
}

function bomber_monitor_no_path() {
  self notify(#"bomber_monitor_no_path");
  self endon(#"death_or_disconnect");
  self endon(#"goal");
  self endon(#"bomber_monitor_no_path");
  level.sdbomb endon(#"pickup_object");

  while(true) {
    self waittill(#"hash_a026f5509334b74a");
    self.atk_bomber_no_path_to_bomb_count++;
  }
}

function clear_target_zone_update() {
  self endon(#"new_role");

  if(isDefined(level.atk_bomber)) {
    if(level.attack_behavior == "rush") {
      if(!isDefined(self.set_initial_rush_goal)) {
        if(!level.multibomb) {
          optional_params["nearest_tacpoint_to_center"] = level.var_c418e3d852dc3169;
          namespace_14346d439f44a158::function_b5f1b34e3f9d1f00(level.initial_bomb_location, 900, optional_params);
          wait randomfloatrange(0, 4);
          namespace_14346d439f44a158::function_87e8deae08ce1a0();
        }

        self.set_initial_rush_goal = 1;
      }

      if(self botgetdifficultysetting("strategyLevel") > 0) {
        set_force_sprint();
      }

      if(isai(level.atk_bomber) && isDefined(level.atk_bomber.bombzonegoal)) {
        bombzonetarget = level.atk_bomber.bombzonegoal;
      } else if(isDefined(level.bomb_zone_assaulting)) {
        bombzonetarget = level.bomb_zone_assaulting;
      } else {
        bombzonetarget = bots_gametype_common::find_closest_bombzone_to_player(level.atk_bomber);
      }

      var_9f55d21facc2f837 = bots_gametype_common::function_9b9031dc40095287(bombzonetarget);

      if(!namespace_14346d439f44a158::function_4155ef0fb8be38d4(var_9f55d21facc2f837)) {
        optional_params["min_goal_time"] = 2;
        optional_params["max_goal_time"] = 4;
        optional_params["override_origin_tacpoint"] = utility::array_random(bombzonetarget.tacpoints);
        namespace_14346d439f44a158::function_b5f1b34e3f9d1f00(var_9f55d21facc2f837, level.protect_radius, optional_params);
      }
    }
  }
}

function defend_planted_bomb_update() {
  self endon(#"new_role");

  if(level.bombplanted && isDefined(level.sdbombmodel)) {
    if(level.attack_behavior == "rush") {
      disable_force_sprint();
    }

    if(!namespace_14346d439f44a158::function_4155ef0fb8be38d4(level.sdbombmodel.origin)) {
      optional_params["score_flags"] = "strongly_avoid_center";
      namespace_14346d439f44a158::function_b5f1b34e3f9d1f00(level.sdbombmodel.origin, level.protect_radius, optional_params);
    }
  }
}

function bomb_defuser_update() {
  self endon(#"new_role");

  if(level.bombdefused || !isDefined(level.sdbombmodel)) {
    return;
  }

  zone = find_ticking_bomb();

  if(!isDefined(zone)) {
    return;
  }

  [var_2c176c1b7849cf49] = utility::get_array_of_closest(level.sdbombmodel.origin, zone.tacpoints);
  var_fce83d417236993 = (level.sdbombmodel.origin[0], level.sdbombmodel.origin[1], var_2c176c1b7849cf49.groundpos[2]);

  if(self.defuser_bad_path_counter <= 1) {
    var_a5d8b7f31efe5326 = cautious_approach_till_close(var_fce83d417236993, undefined);
  } else {
    self botclearscriptgoal();
    var_a5d8b7f31efe5326 = self botsetscriptgoal(var_fce83d417236993, 20, "critical");
  }

  if(!var_a5d8b7f31efe5326) {
    return;
  }

  pathresult = bots_util::bot_waittill_goal_or_fail();

  if(pathresult == "bad_path") {
    self.defuser_bad_path_counter++;

    if(self.defuser_bad_path_counter >= 4) {
      while(true) {
        tacpoints = function_7801d05a86b06144(var_fce83d417236993, 50, 0);
        potential_index = self.defuser_bad_path_counter - 4;

        if(tacpoints.size <= potential_index) {
          closest_point = self getclosestreachablepointonnavmesh(var_fce83d417236993);

          if(isDefined(closest_point)) {
            self botsetscriptgoal(closest_point, 20, "critical");
          } else {
            break;
          }
        } else {
          self botsetscriptgoal(tacpoints[potential_index], 20, "critical");
        }

        pathresult = bots_util::bot_waittill_goal_or_fail();

        if(pathresult == "bad_path") {
          self.defuser_bad_path_counter++;
          continue;
        }

        break;
      }
    }
  }

  if(pathresult == "goal") {
    time_left = get_round_end_time() - gettime();
    var_6c4e2a2d4bfead6e = time_left - level.defusetime * 2 * 1000;
    var_ed305e455b26c778 = gettime() + var_6c4e2a2d4bfead6e;

    if(var_6c4e2a2d4bfead6e > 0) {
      bots_util::bot_waittill_out_of_combat_or_time(var_6c4e2a2d4bfead6e);
    }

    emergency_defuse = gettime() >= var_ed305e455b26c778;
    var_64cc8ec2d35a0a48 = level.sdbombmodel.origin[2] - self.origin[2];
    succeeded = bots_gametype_common::bombzone_press_use(level.defusetime + 2, "bomb_defused", emergency_defuse, var_64cc8ec2d35a0a48 > 40);

    if(!succeeded && self.defuser_bad_path_counter >= 4) {
      self.defuser_bad_path_counter++;
    }

    self botclearscriptgoal();
    namespace_e66958b802aa4fc3::function_cc25551f45595708();
  }
}

function investigate_someone_using_bomb_update() {
  self endon(#"new_role");

  if(namespace_14346d439f44a158::function_5abb3c7182ac7629()) {
    namespace_14346d439f44a158::function_87e8deae08ce1a0();
  }

  closest_bomb_zone = bots_gametype_common::find_closest_bombzone_to_player(self);
  self botsetscriptgoal(utility::array_random(closest_bomb_zone.tacpoints), 0, "critical");
  result = bots_util::bot_waittill_goal_or_fail();

  if(result == "goal") {
    wait 2;
    bot_set_role(self.prev_role);
  }
}

function camp_bomb_update() {
  self endon(#"new_role");
  bomb_carrier = gameobjects_shared::function_27b41162412d1d4a(level.sdbomb);

  if(isDefined(bomb_carrier)) {
    if(self.prev_role == "defender") {
      self.defend_zone = bots_gametype_common::find_closest_bombzone_to_player(self);
    }

    bot_set_role(self.prev_role);
    return;
  }

  var_a9fabced987bb0ad = gameobjects_shared::get_origin(level.sdbomb);

  if(!namespace_14346d439f44a158::function_4155ef0fb8be38d4(var_a9fabced987bb0ad)) {
    optional_params["nearest_tacpoint_to_center"] = level.sdbomb.var_409544c03a0ffff;
    namespace_14346d439f44a158::function_b5f1b34e3f9d1f00(var_a9fabced987bb0ad, level.protect_radius, optional_params);
  }
}

function defender_update() {
  self endon(#"new_role");
  var_a9fabced987bb0ad = bots_gametype_common::function_9b9031dc40095287(self.defend_zone);

  if(!namespace_14346d439f44a158::function_4155ef0fb8be38d4(var_a9fabced987bb0ad)) {
    optional_params["score_flags"] = "strict_los";
    optional_params["override_origin_tacpoint"] = utility::array_random(self.defend_zone.tacpoints);
    namespace_14346d439f44a158::function_b5f1b34e3f9d1f00(var_a9fabced987bb0ad, level.protect_radius, optional_params);
  }
}

function backstabber_update() {
  self endon(#"new_role");

  if(namespace_14346d439f44a158::function_5abb3c7182ac7629()) {
    namespace_14346d439f44a158::function_87e8deae08ce1a0();
  }

  if(!isDefined(self.backstabber_stage)) {
    self.backstabber_stage = "1_move_to_midpoint";
  }

  if(self.backstabber_stage == "1_move_to_midpoint") {
    var_379fa9020248271c = bots_gametype_common::function_9b9031dc40095287(level.objectives["_a"]);
    var_e755eb11841e1c6d = bots_gametype_common::function_9b9031dc40095287(level.objectives["_b"]);
    midpoint = ((var_379fa9020248271c[0] + var_e755eb11841e1c6d[0]) * 0.5, (var_379fa9020248271c[1] + var_e755eb11841e1c6d[1]) * 0.5, (var_379fa9020248271c[2] + var_e755eb11841e1c6d[2]) * 0.5);
    tacpoints = function_7801d05a86b06144(midpoint, 512, 0);

    if(tacpoints.size == 0) {
      bot_set_role("random_killer");
      return;
    }

    tacpoint_picked = undefined;
    total_weights = int(tacpoints.size * (tacpoints.size + 1) * 0.5);
    var_3bd7b8a2814dec1f = randomint(total_weights);

    for(i = 0; i < tacpoints.size; i++) {
      tacpoint_weight = tacpoints.size - i;

      if(var_3bd7b8a2814dec1f < tacpoint_weight) {
        tacpoint_picked = tacpoints[i];
        break;
      }

      var_3bd7b8a2814dec1f -= tacpoint_weight;
    }

    self botsetpathingstyle("scripted");
    set_goal = self botsetscriptgoal(tacpoint_picked, 0, "guard");

    if(set_goal) {
      pathresult = bots_util::bot_waittill_goal_or_fail();

      if(pathresult == "goal") {
        wait randomfloatrange(1, 4);
        self.backstabber_stage = "2_move_to_enemy_spawn";
      }
    }
  }

  if(self.backstabber_stage == "2_move_to_enemy_spawn") {
    spawnkey = spawnlogic::function_d5c160a4110b573e();

    if(spawnlogic::function_5cf82e30c52a895d(spawnkey)) {
      attacker_spawns = spawnlogic::getspawnpointarray("mp_spawn_point", spawnkey, spawnlogic::function_61ba521db28762a7());
    } else {
      attacker_spawns = spawnlogic::getspawnpointarray("mp_sd_spawn_attacker");
    }

    assert(attacker_spawns.size > 0, "<dev string:x1e6>");
    spawn_target = utility::array_random(attacker_spawns);
    self botsetpathingstyle("scripted");
    set_goal = self botsetscriptgoal(spawn_target.origin, 250, "guard");

    if(set_goal) {
      pathresult = bots_util::bot_waittill_goal_or_fail();

      if(pathresult == "goal") {
        self.backstabber_stage = "3_move_to_bombzone";
      }
    }
  }

  if(self.backstabber_stage == "3_move_to_bombzone") {
    if(!isDefined(self.bombzone_picked)) {
      self.bombzone_picked = utility::array_random(level.objectives);
    }

    self botsetpathingstyle(undefined);
    set_goal = self botsetscriptgoal(utility::array_random(self.bombzone_picked.tacpoints).origin, 160, "objective");

    if(set_goal) {
      pathresult = bots_util::bot_waittill_goal_or_fail();

      if(pathresult == "goal") {
        self botclearscriptgoal();
        self.backstabber_stage = "2_move_to_enemy_spawn";

        foreach(objective in level.objectives) {
          if(objective != self.bombzone_picked) {
            self.bombzone_picked = objective;
            break;
          }
        }
      }
    }
  }
}

function random_killer_update() {
  self endon(#"new_role");

  if(namespace_14346d439f44a158::function_5abb3c7182ac7629()) {
    namespace_14346d439f44a158::function_87e8deae08ce1a0();
  }

  self[[self.personality_update_function]]();
}

function set_force_sprint() {
  if(!isDefined(self.always_sprint)) {
    self botsetflag("force_sprint", 1);
    self.always_sprint = 1;
  }
}

function disable_force_sprint() {
  if(isDefined(self.always_sprint)) {
    self botsetflag("force_sprint", 0);
    self.always_sprint = undefined;
  }
}

function set_scripted_pathing_style() {
  if(!isDefined(self.scripted_path_style)) {
    self botsetpathingstyle("scripted");
    self.scripted_path_style = 1;
  }
}

function cautious_approach_till_close(target, label) {
  capture_radius = level.capture_radius;
  optional_params["entrance_points_index"] = label;
  namespace_14346d439f44a158::capture_point(target, capture_radius, optional_params);
  wait 0.05;

  while(distancesquared(self.origin, target) > capture_radius * capture_radius && namespace_14346d439f44a158::function_5abb3c7182ac7629()) {
    timeleft = get_round_end_time() - gettime();

    if(timeleft < 20000) {
      set_scripted_pathing_style();
      set_force_sprint();
      break;
    }

    wait 0.05;
  }

  if(namespace_14346d439f44a158::function_5abb3c7182ac7629()) {
    namespace_14346d439f44a158::function_87e8deae08ce1a0();
  }

  return self botsetscriptgoal(target, 20, "critical");
}

function notify_enemy_team_bomb_used(type) {
  players = bots_gametype_common::get_ai_hearing_bomb_plant_sound(type);

  foreach(player in players) {
    if(isDefined(player.role)) {
      player bot_set_role("investigate_someone_using_bomb");
    }
  }
}

function should_start_cautious_approach_sd(firstcheck) {
  var_c0f6db6802cec4f1 = 2000;
  var_f097ac34555c3be = var_c0f6db6802cec4f1 * var_c0f6db6802cec4f1;

  if(firstcheck) {
    if(get_round_end_time() - gettime() < 15000) {
      return 0;
    }

    var_fd73cf9418b94a38 = 0;
    enemy_team = utility::get_enemy_team(self.team);

    foreach(player in level.players) {
      if(!isDefined(player.team)) {
        continue;
      }

      if(isalive(player) && player.team == enemy_team) {
        var_fd73cf9418b94a38 = 1;
      }
    }

    return var_fd73cf9418b94a38;
  }

  return distancesquared(self.origin, self.bot_defending_center) <= var_f097ac34555c3be && self botpursuingscriptgoal();
}

function get_players_defending_zone(zone) {
  var_62c5abc4bbc3fc14 = [];
  var_fc1cc539da24b8e1 = bots_gametype_common::get_living_players_on_team(game["defenders"]);

  foreach(player in var_fc1cc539da24b8e1) {
    if(isai(player) && isDefined(player.role) && player.role == "defender") {
      if(player.defend_zone == zone) {
        var_62c5abc4bbc3fc14[var_62c5abc4bbc3fc14.size] = player;
      }

      continue;
    }

    zone_origin = bots_gametype_common::function_9b9031dc40095287(zone);

    if(distancesquared(player.origin, zone_origin) < level.protect_radius * level.protect_radius) {
      var_62c5abc4bbc3fc14[var_62c5abc4bbc3fc14.size] = player;
    }
  }

  return var_62c5abc4bbc3fc14;
}

function find_ticking_bomb() {
  if(isDefined(level.tickingobject)) {
    foreach(zone in level.objectives) {
      zone_origin = bots_gametype_common::function_9b9031dc40095287(zone);

      if(distancesquared(level.tickingobject.origin, zone_origin) < 90000) {
        return zone;
      }
    }

    return;
  }

  closest_zone = undefined;
  closest_distance_squared = 3.40282e+38;

  foreach(zone in game_utility_mp::function_7c1efb9a061ed89e(self.instanceid)) {
    if(!isDefined(zone.var_a474a106d760eaa5)) {
      continue;
    }

    zone_origin = gameobjects_shared::get_origin(zone);
    distance_squared = distancesquared(self.origin, zone_origin);

    if(distance_squared < closest_distance_squared) {
      closest_zone = zone;
      closest_distance_squared = distance_squared;
    }
  }

  return closest_zone;
}

function get_specific_zone(zone_letter) {
  assert(zone_letter == "<dev string:x212>" || zone_letter == "<dev string:x214>");
  zone_letter = "_" + tolower(zone_letter);
  return level.objectives[zone_letter];
}

function bomber_wait_for_death() {
  self endon(#"hash_3192204203af4758");
  self endon(#"new_role");
  self waittill(#"death_or_disconnect");
  level.atk_bomber = undefined;
  level.last_atk_bomber_death_time = gettime();

  if(isDefined(self)) {
    self.role = undefined;
  }

  ai_attackers = bots_gametype_common::get_living_players_on_team(game["attackers"], 1);
  force_all_players_to_role(ai_attackers, undefined);
}

function bomber_wait_for_bomb_reset() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_3192204203af4758");
  level.sdbomb endon(#"pickup_object");
  level.sdbomb waittill(#"reset");

  if(namespace_e4660467b9c59405::isaiteamparticipant(self)) {
    self botclearscriptgoal();
  }

  bot_set_role("atk_bomber");
}

function set_new_bomber() {
  assert(namespace_e4660467b9c59405::isteamparticipant(self));
  level.atk_bomber = self;
  bot_set_role("atk_bomber");
  thread bomber_wait_for_death();

  if(!level.multibomb) {
    thread bomber_wait_for_bomb_reset();
  }

  if(isai(self)) {
    namespace_e66958b802aa4fc3::function_6ab459801c25cc59();

    if(level.attack_behavior == "rush" && self botgetdifficultysetting("strategyLevel") > 0) {
      set_force_sprint();
    }
  }
}

function initialize_sd_role() {
  if(self.team == game["attackers"]) {
    if(level.bombplanted) {
      bot_set_role("defend_planted_bomb");
    } else if(!isDefined(level.atk_bomber)) {
      set_new_bomber();
    } else if(level.attack_behavior == "rush") {
      bot_set_role("clear_target_zone");
    }

    return;
  }

  backstabbers = get_players_by_role("backstabber");
  defenders = get_players_by_role("defender");
  personality_type = level.bot_personality_type[self.personality];
  strategy_level = self botgetdifficultysetting("strategyLevel");

  if(personality_type == "active") {
    if(!isDefined(self.role) && level.allow_backstabbers && strategy_level > 0) {
      if(backstabbers.size == 0) {
        bot_set_role("backstabber");
      } else {
        var_b11674b3766c3371 = 1;

        foreach(stabber in backstabbers) {
          var_1b32f7395b6ffc5c = level.bot_personality_type[stabber.personality];

          if(var_1b32f7395b6ffc5c == "active") {
            var_b11674b3766c3371 = 0;
            break;
          }
        }

        if(var_b11674b3766c3371) {
          bot_set_role("backstabber");
          backstabbers[0] bot_set_role(undefined);
        }
      }
    }

    if(!isDefined(self.role)) {
      if(defenders.size < 4) {
        bot_set_role("defender");
      }
    }

    if(!isDefined(self.role)) {
      random_choice = randomint(4);

      if(random_choice == 3 && level.allow_random_killers && strategy_level > 0) {
        bot_set_role("random_killer");
      } else if(random_choice == 2 && level.allow_backstabbers && strategy_level > 0) {
        bot_set_role("backstabber");
      } else {
        bot_set_role("defender");
      }
    }
  } else if(personality_type == "stationary") {
    if(!isDefined(self.role)) {
      if(defenders.size < 4) {
        bot_set_role("defender");
      } else {
        foreach(defender in defenders) {
          var_70143639ce342daf = level.bot_personality_type[defender.personality];

          if(var_70143639ce342daf == "active") {
            bot_set_role("defender");
            defender bot_set_role(undefined);
            break;
          }
        }
      }
    }

    if(!isDefined(self.role) && level.allow_backstabbers && strategy_level > 0) {
      if(backstabbers.size == 0) {
        bot_set_role("backstabber");
      }
    }

    if(!isDefined(self.role)) {
      bot_set_role("defender");
    }
  }

  if(self.role == "defender") {
    assert(level.objectives.size == 2);
    possible_zones = level.objectives;

    if(has_override_zone_targets(self.team)) {
      possible_zones = get_override_zone_targets(self.team);
    }

    if(possible_zones.size == 1) {
      self.defend_zone = possible_zones["_a"];
      return;
    }

    var_7438f1bfbe061324 = get_players_defending_zone(possible_zones["_a"]);
    var_7438f2bfbe061557 = get_players_defending_zone(possible_zones["_b"]);

    if(var_7438f1bfbe061324.size < var_7438f2bfbe061557.size) {
      self.defend_zone = possible_zones["_a"];
      return;
    }

    if(var_7438f2bfbe061557.size < var_7438f1bfbe061324.size) {
      self.defend_zone = possible_zones["_b"];
      return;
    }

    self.defend_zone = utility::array_random(possible_zones);
  }
}

function bot_set_role(new_role) {
  if(isai(self)) {
    namespace_14346d439f44a158::function_87e8deae08ce1a0();
    self botsetpathingstyle(undefined);
  }

  self.prev_role = self.role;
  self.role = new_role;
  self notify(#"new_role");
}

function bot_set_role_delayed(new_role, wait_time) {
  self endon(#"death_or_disconnect");
  self endon(#"new_role");
  wait wait_time;
  bot_set_role(new_role);
}

function force_all_players_to_role(players, role, var_3e8b1ec93208c4ce) {
  foreach(player in players) {
    if(isDefined(var_3e8b1ec93208c4ce)) {
      player thread bot_set_role_delayed(role, randomfloatrange(0, var_3e8b1ec93208c4ce));
      continue;
    }

    player thread bot_set_role(role);
  }
}

function get_override_zone_targets(team) {
  return level.bot_sd_override_zone_targets[team];
}

function has_override_zone_targets(team) {
  override_targets = get_override_zone_targets(team);
  return override_targets.size > 0;
}

function get_players_by_role(role) {
  players = [];

  foreach(player in level.participants) {
    if(isalive(player) && namespace_e4660467b9c59405::isteamparticipant(player) && isDefined(player.role) && player.role == role) {
      players[players.size] = player;
    }
  }

  return players;
}

function bot_sd_ai_director_update() {
  level notify(#"bot_sd_ai_director_update");
  level endon(#"bot_sd_ai_director_update");
  level endon(#"game_ended");
  level.allow_backstabbers = randomint(3) <= 1;
  level.allow_random_killers = randomint(3) <= 1;
  level.attack_behavior = "rush";
  level.protect_radius = 725;
  level.capture_radius = 140;

  while(true) {
    if(isDefined(level.sdbomb)) {
      bomb_carrier = gameobjects_shared::function_27b41162412d1d4a(level.sdbomb);

      if(isDefined(bomb_carrier) && !isai(bomb_carrier)) {
        level.bomb_zone_assaulting = bots_gametype_common::find_closest_bombzone_to_player(bomb_carrier);
      }
    }

    if(!level.bombplanted) {
      living_attackers = bots_gametype_common::get_living_players_on_team(game["attackers"]);

      foreach(player in living_attackers) {
        if(player.isbombcarrier) {
          level.can_pickup_bomb_time = gettime();

          if(player != level.atk_bomber) {
            if(isalive(level.atk_bomber)) {
              level.atk_bomber bot_set_role(undefined);
              level.atk_bomber notify(#"hash_3192204203af4758");
            }

            player set_new_bomber();
          }
        }
      }

      bomb_carrier = gameobjects_shared::function_27b41162412d1d4a(level.sdbomb);

      if(!level.multibomb && !isDefined(bomb_carrier)) {
        var_a9fabced987bb0ad = gameobjects_shared::get_origin(level.sdbomb);
        var_f49675950ccbe172 = findclosesttacpointinsight(var_a9fabced987bb0ad);

        if(isDefined(var_f49675950ccbe172)) {
          level.sdbomb.var_409544c03a0ffff = var_f49675950ccbe172;
          var_7abc256bc2935f81 = 0;
          var_9e9ebdd5902464e9 = bots_gametype_common::get_living_players_on_team(game["defenders"], 1);

          foreach(ai in var_9e9ebdd5902464e9) {
            nearest_tacpoint_bot = ai getnearesttacpoint();
            strategy_level = ai botgetdifficultysetting("strategyLevel");

            if(strategy_level > 0 && ai.role != "camp_bomb" && isDefined(nearest_tacpoint_bot) && tacpointsvisible(var_f49675950ccbe172, nearest_tacpoint_bot, 1)) {
              if(ai function_6c6e0a8bb89a022e(var_a9fabced987bb0ad)) {
                if(strategy_level >= 2 || distancesquared(ai.origin, var_a9fabced987bb0ad) < squared(700)) {
                  var_7abc256bc2935f81 = 1;
                  break;
                }
              }
            }
          }

          if(var_7abc256bc2935f81) {
            foreach(ai in var_9e9ebdd5902464e9) {
              if(ai.role != "camp_bomb" && ai botgetdifficultysetting("strategyLevel") > 0) {
                ai bot_set_role("camp_bomb");
              }
            }
          }
        }
      }

      possible_zones = level.objectives;

      if(has_override_zone_targets(game["defenders"])) {
        possible_zones = get_override_zone_targets(game["defenders"]);
      }

      foreach(i in possible_zones) {
        foreach(j in possible_zones) {
          var_3482595f3f8cd2af = get_players_defending_zone(i);
          var_34825a5f3f8cd4e2 = get_players_defending_zone(j);

          if(var_3482595f3f8cd2af.size > var_34825a5f3f8cd4e2.size + 1) {
            var_75f5c998daa1e88a = [];

            foreach(player in var_3482595f3f8cd2af) {
              if(isai(player)) {
                var_75f5c998daa1e88a[var_75f5c998daa1e88a.size] = player;
              }
            }

            if(var_75f5c998daa1e88a.size > 0) {
              defender = utility::array_random(var_75f5c998daa1e88a);
              defender namespace_14346d439f44a158::function_87e8deae08ce1a0();
              defender.defend_zone = j;
            }
          }
        }
      }
    } else {
      if(isDefined(level.atk_bomber)) {
        level.atk_bomber = undefined;
      }

      if(!isalive(level.bomb_defuser)) {
        var_f93d2f3306e52cdb = [];
        defenders = get_players_by_role("defender");
        backstabbers = get_players_by_role("backstabber");
        random_killers = get_players_by_role("random_killer");

        if(defenders.size > 0) {
          var_f93d2f3306e52cdb = defenders;
        } else if(backstabbers.size > 0) {
          var_f93d2f3306e52cdb = backstabbers;
        } else if(random_killers.size > 0) {
          var_f93d2f3306e52cdb = random_killers;
        }

        if(var_f93d2f3306e52cdb.size > 0 && isDefined(level.sdbombmodel)) {
          [level.bomb_defuser] = utility::get_array_of_closest(level.sdbombmodel.origin, var_f93d2f3306e52cdb);
          level.bomb_defuser bot_set_role("defuser");
          level.bomb_defuser namespace_e66958b802aa4fc3::function_6ab459801c25cc59();
          level.bomb_defuser thread defuser_wait_for_death();
        }
      }

      if(!isDefined(level.sd_bomb_just_planted)) {
        level.sd_bomb_just_planted = 1;
        attackers = bots_gametype_common::get_living_players_on_team(game["attackers"]);

        foreach(player in attackers) {
          if(isDefined(player.role)) {
            if(player.role == "atk_bomber") {
              player thread bot_set_role(undefined);
              continue;
            }

            if(player.role != "defend_planted_bomb") {
              player thread bot_set_role_delayed("defend_planted_bomb", randomfloatrange(0, 3));
            }
          }
        }
      }
    }

    if(!level.multibomb && !level.bombplanted && (!isDefined(level.last_atk_bomber_death_time) || gettime() - level.last_atk_bomber_death_time > 300)) {
      attackers = bots_gametype_common::get_living_players_on_team(game["<dev string:x216>"]);

      if(attackers.size > 0) {
        carriers = [];
        var_2e1179d1ef71d864 = [];
        var_7047eafa81ed4dcb = 0;

        foreach(player in attackers) {
          if(player.has_started_thinking) {
            var_7047eafa81ed4dcb = 1;
          }

          if(namespace_e4660467b9c59405::isteamparticipant(player)) {
            if(player.isbombcarrier) {
              carriers[carriers.size] = player;
            }

            if(player.role == "<dev string:x220>") {
              var_2e1179d1ef71d864[var_2e1179d1ef71d864.size] = player;
            }
          }
        }

        if(var_7047eafa81ed4dcb) {
          if(var_2e1179d1ef71d864.size != 1) {
            assertmsg("<dev string:x22b>" + var_2e1179d1ef71d864.size + "<dev string:x266>" + attackers.size);
          } else {
            assert(var_2e1179d1ef71d864[0] == level.atk_bomber);
          }
        }

        assert(carriers.size <= 1);

        if(carriers.size == 1) {
          bomb_carrier = gameobjects_shared::function_27b41162412d1d4a(level.sdbomb);
          assert(isDefined(var_2e1179d1ef71d864[0]));
          assert(carriers[0] == bomb_carrier);
          assert(carriers[0] == var_2e1179d1ef71d864[0]);
        }
      }
    }

    wait 0.5;
  }
}

function defuser_wait_for_death() {
  self waittill(#"death_or_disconnect");
  level.bomb_defuser = undefined;
}