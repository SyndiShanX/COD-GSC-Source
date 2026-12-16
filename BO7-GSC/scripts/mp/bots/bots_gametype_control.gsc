/*****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\bots\bots_gametype_control.gsc
*****************************************************/

#using script_2105f331571342b9;
#using script_3af635ec59e4f533;
#using script_6276e85e5a96fa38;
#using scripts\common\utility;
#using scripts\mp\autopilot;
#using scripts\mp\bots\bots_gametype_common;

#namespace bots_gametype_control;

function main() {
  level.var_ae4d3fde002fedb4 = 1;
  setup_callbacks();
  function_60b105b268455c5f();

  thread bots_gametype_common::function_a6cacb00e9275066();
}

function setup_callbacks() {
  level.bot_funcs["gametype_think"] = &bot_control_think;
  autopilot::initialize(undefined, undefined, ["bot_control_think", "clear_script_goal_on"]);
}

function function_60b105b268455c5f() {
  bots_util::bot_waittill_bots_enabled();
  var_b149307f9ac27374 = 0;
  var_c983d5ee61d6e0c5 = [];

  foreach(objective in level.objectives) {
    if(!function_4909b59442350834(objective)) {
      continue;
    }

    var_c983d5ee61d6e0c5[var_c983d5ee61d6e0c5.size] = objective;
    objective thread bots_gametype_common::monitor_zone_control();
    objective.tacpoints = bots_gametype_common::function_3491b57e9cace1d5(objective, 1);

    if(objective.tacpoints.size < 5) {
      wait 5;
      assertmsg("<dev string:x24>" + objective.objectivekey + "<dev string:x2a>" + objective.origin + "<dev string:x38>");

      if(objective.tacpoints.size < 3) {
        var_b149307f9ac27374 = 1;
      }
    }

  }

  level.var_acfff33730ed3d7f = 1;

  if(!var_b149307f9ac27374) {
    bots_gametype_common::bot_cache_entrances_to_zones(var_c983d5ee61d6e0c5);
    level.bot_gametype_precaching_done = 1;
  }
}

function bot_control_think() {
  self notify(#"bot_control_think");
  self endon(#"bot_control_think");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(!isDefined(level.bot_gametype_precaching_done)) {
    wait 0.05;
  }

  self botsetflag("disable_separation", 1);
  self botsetflag("grenade_objectives", 1);
  self.current_zone = undefined;

  while(true) {
    if(self function_bece775663e54d92()) {
      wait 1;
      continue;
    }

    wait 0.05;

    if(self.health <= 0) {
      continue;
    }

    var_6a4cb8bb728cfa46 = undefined;

    if(isDefined(self.current_zone) && function_4909b59442350834(self.current_zone)) {
      var_6a4cb8bb728cfa46 = self.current_zone;
    } else {
      active_zones = function_d5ca8ab7c7c7bf31();

      if(active_zones.size > 0) {
        var_6a4cb8bb728cfa46 = utility::array_random(active_zones);
      }
    }

    if(isDefined(var_6a4cb8bb728cfa46)) {
      if(!bot_is_capturing_zone(var_6a4cb8bb728cfa46)) {
        function_3b6ae903ef3464b3(var_6a4cb8bb728cfa46);
      }

      continue;
    }

    self[[self.personality_update_function]]();
  }
}

function function_4909b59442350834(objective) {
  is_active = gameobjects_shared::is_activated(objective);
  return is_active;
}

function bot_is_capturing_zone(zone) {
  if(!namespace_14346d439f44a158::function_a7b8af932c42ceec()) {
    return false;
  }

  return self.current_zone == zone;
}

function function_d5ca8ab7c7c7bf31() {
  active_zones = [];

  foreach(zone in level.objectives) {
    if(function_4909b59442350834(zone)) {
      active_zones[active_zones.size] = zone;
    }
  }

  return active_zones;
}

function function_3b6ae903ef3464b3(zone) {
  self.current_zone = zone;
  optional_params["entrance_points_index"] = zone.entrance_indices;
  optional_params["override_origin_tacpoint"] = zone.center_tacpoint;
  namespace_14346d439f44a158::capture_zone(gameobjects_shared::get_origin(zone), zone.tacpoints, zone, optional_params);
}