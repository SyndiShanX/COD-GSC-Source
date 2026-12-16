/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\bots\bots_gametype_rescue.gsc
****************************************************/

#using script_2105f331571342b9;
#using script_6276e85e5a96fa38;
#using scripts\common\utility;
#using scripts\mp\autopilot;
#using scripts\mp\bots\bots_gametype_common;

#namespace bots_gametype_rescue;

function main() {
  setup_callbacks();
  function_a9d2980967c80117();
}

function setup_callbacks() {
  level.bot_funcs["gametype_think"] = &bot_rescue_think;
  autopilot::initialize(undefined, undefined, ["bot_rescue_think", "clear_script_goal_on"]);
}

function function_a9d2980967c80117() {
  level.var_446ad1473db1520e = game["attackers"];
  level.var_d7ed3bdcb00a6cee = game["defenders"];
  thread bot_rescue_ai_director_update();
}

function bot_rescue_think() {
  self notify(#"bot_rescue_think");
  self endon(#"bot_rescue_think");
  self endon(#"death_or_disconnect");
  self endon(#"spawned");
  level endon(#"game_ended");
  self botsetflag("disable_separation", 1);
  self botsetflag("use_obj_path_style", 1);

  while(true) {
    if(self function_bece775663e54d92()) {
      wait 1;
      continue;
    }

    if(self.health <= 0 || self.liveragdoll) {
      wait 0.05;
      continue;
    }

    if(!isDefined(self.role)) {
      function_9a316e5319f540d();
    }

    if(!isDefined(self.hostage_target)) {
      self.hostage_target = utility::array_random(level.hostages);
    }

    if(isDefined(self.hostage_target) && self.hostage_target.interactteam == "none" && !isDefined(self.hostage_target.ownerteam)) {
      self.hostage_target = utility::array_random(level.hostages);
    }

    if(!isDefined(self.hostage_target)) {
      wait 0.05;
      continue;
    }

    if(self.team == level.var_446ad1473db1520e) {
      if(isDefined(self.hostage_target.carrier)) {
        clear_defend();

        if(isalive(self.hostage_target.carrier)) {
          self botsetscriptgoal(self.hostage_target.carrier.origin, 16, "critical");
        } else {
          self botsetscriptgoal(self.hostage_target.curorigin, 16, "critical");
        }
      } else if(!namespace_14346d439f44a158::function_4155ef0fb8be38d4(self.hostage_target.curorigin) && self.hostage_target.interactteam != "none") {
        optional_params["score_flags"] = "strict_los";
        self botclearscriptgoal();
        namespace_14346d439f44a158::function_b5f1b34e3f9d1f00(self.hostage_target.curorigin, level.protect_radius, optional_params);
      }
    } else if(self.team == level.var_d7ed3bdcb00a6cee) {
      if(function_2df95d4df780af4e()) {
        if(!isDefined(self.hostage_extract_target)) {
          self.hostage_extract_target = utility::array_random(level.extractzones);
        }

        clear_defend();
        self botsetscriptgoal(self.hostage_extract_target.curorigin, 16, "critical");
      } else if(isDefined(self.hostage_target.carrier)) {
        if(!namespace_14346d439f44a158::function_737443eaedb33690()) {
          clear_defend();
          self botclearscriptgoal();
          namespace_14346d439f44a158::guard_player(self.hostage_target.carrier, 500);
        }
      } else {
        clear_defend();

        if(self botgetscriptgoaltype() == "critical") {
          self botclearscriptgoal();
        }

        self botsetscriptgoal(self.hostage_target.curorigin, 16, "objective");
        self botsetobjectiveradius(50);
        result = bots_util::bot_waittill_goal_or_fail();

        if(result == "goal") {
          self botpressbutton("use", 1);
          result = bots_util::bot_usebutton_wait(1);
        }
      }
    }

    wait 0.05;
  }
}

function function_2df95d4df780af4e() {
  return istrue(self.hashostage);
}

function function_9a316e5319f540d() {
  if(self.team == level.var_446ad1473db1520e) {
    bots_gametype_common::bot_gametype_set_role("defender");
    return;
  }

  if(self.team == level.var_d7ed3bdcb00a6cee) {
    bots_gametype_common::bot_gametype_set_role("attacker");
  }
}

function function_4085090a6e8e5ab2(hostage) {
  var_6b3461445dc63dd9 = [];
  var_561bcb7dbcb773ac = bots_gametype_common::get_living_players_on_team(level.var_446ad1473db1520e);

  foreach(player in var_561bcb7dbcb773ac) {
    if(isai(player) && isDefined(player.role) && player.role == "defender") {
      if(player.hostage_target == hostage) {
        var_6b3461445dc63dd9[var_6b3461445dc63dd9.size] = player;
      }

      continue;
    }

    if(distancesquared(player.origin, hostage.curorigin) < level.protect_radius * level.protect_radius) {
      var_6b3461445dc63dd9[var_6b3461445dc63dd9.size] = player;
    }
  }

  return var_6b3461445dc63dd9;
}

function clear_defend() {
  if(namespace_14346d439f44a158::function_5abb3c7182ac7629()) {
    namespace_14346d439f44a158::function_87e8deae08ce1a0();
  }
}

function bot_rescue_ai_director_update() {
  level notify(#"bot_rescue_ai_director_update");
  level endon(#"bot_rescue_ai_director_update");
  level endon(#"game_ended");
  level.protect_radius = 725;

  while(true) {
    foreach(i in level.hostages) {
      foreach(j in level.hostages) {
        var_3482595f3f8cd2af = function_4085090a6e8e5ab2(i);
        var_34825a5f3f8cd4e2 = function_4085090a6e8e5ab2(j);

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
            defender.hostage_target = j;
          }
        }
      }
    }

    wait 0.5;
  }
}