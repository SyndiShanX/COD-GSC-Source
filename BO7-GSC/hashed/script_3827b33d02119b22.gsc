/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3827b33d02119b22.gsc
**********************************************/

#using script_2105f331571342b9;
#using script_3af635ec59e4f533;
#using script_5b21ba28a2525703;
#using script_6276e85e5a96fa38;
#using scripts\common\utility;
#using scripts\mp\autopilot;
#using scripts\mp\bots\bots_gametype_common;

#namespace bots_gametype_landgrab;

function main() {
  setup_callbacks();
  function_a79cfe06e9bf6319();

  thread bots_gametype_common::function_a6cacb00e9275066();
}

function setup_callbacks() {
  level.bot_funcs["gametype_think"] = &bot_landgrab_think;
  autopilot::initialize(undefined, undefined, ["bot_landgrab_think", "clear_script_goal_on"]);
}

function function_a79cfe06e9bf6319() {
  bots_util::bot_waittill_bots_enabled();
  var_b149307f9ac27374 = 0;

  foreach(objective in level.objectives) {
    objective thread bots_gametype_common::monitor_zone_control();
    var_b124be14c732e96d = 0;

    if(!gameobjects_shared::is_activated(objective)) {
      gameobjects_common::activate_trigger(objective);
      var_b124be14c732e96d = 1;
    }

    objective.tacpoints = bots_gametype_common::function_3491b57e9cace1d5(objective, 1);

    if(var_b124be14c732e96d) {
      gameobjects_common::function_ba8a38943c2a3b1f(objective);
    }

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
    while(level.zones.size == 0) {
      waitframe();
    }

    other_zones = level.objectives;

    foreach(zone in level.zones) {
      bots_gametype_common::bot_cache_entrances_to_zones([zone], 1);
      object_key = bots_gametype_common::function_df1624ff6e509697(zone);
      assert(!isDefined(level.bot_gametype_zones_precached[object_key]));
      level.bot_gametype_zones_precached[object_key] = 1;
      other_zones = arrayremove(other_zones, zone);
    }

    level.bot_gametype_precaching_done = 1;

    foreach(zone in other_zones) {
      bots_gametype_common::bot_cache_entrances_to_zones([zone], 1);
      object_key = bots_gametype_common::function_df1624ff6e509697(zone);
      assert(!isDefined(level.bot_gametype_zones_precached[object_key]));
      level.bot_gametype_zones_precached[object_key] = 1;
    }
  }
}

function bot_landgrab_think() {
  self notify(#"bot_landgrab_think");
  self endon(#"bot_landgrab_think");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(!isDefined(level.bot_gametype_precaching_done)) {
    wait 0.05;
  }

  self botsetflag("disable_separation", 1);
  self botsetflag("grenade_objectives", 1);

  while(true) {
    if(self function_bece775663e54d92()) {
      wait 1;
      continue;
    }

    wait 0.05;

    if(self.health <= 0) {
      continue;
    }

    var_b176fae21df10829 = self.current_zone;

    if(isDefined(var_b176fae21df10829) && !zone_is_active(var_b176fae21df10829)) {
      var_b176fae21df10829 = undefined;
    }

    if(!isDefined(var_b176fae21df10829)) {
      active_zones = function_837775e52b9d5825();

      if(active_zones.size > 0) {
        var_b176fae21df10829 = utility::array_random(active_zones);
      }
    }

    if(!isDefined(var_b176fae21df10829)) {
      if(namespace_14346d439f44a158::function_5abb3c7182ac7629()) {
        namespace_14346d439f44a158::function_87e8deae08ce1a0();
      }

      self.current_zone = undefined;
      self[[self.personality_update_function]]();
      continue;
    }

    if(!bot_is_capturing_zone(var_b176fae21df10829)) {
      function_b6d4860efee55933(var_b176fae21df10829);
    }
  }
}

function function_837775e52b9d5825() {
  active_zones = [];

  foreach(zone in level.zones) {
    if(zone_is_active(zone) && function_89569855e1b36719(zone)) {
      active_zones[active_zones.size] = zone;
    }
  }

  return active_zones;
}

function function_89569855e1b36719(zone) {
  object_key = bots_gametype_common::function_df1624ff6e509697(zone);
  return isDefined(level.bot_gametype_zones_precached[object_key]);
}

function zone_is_active(zone) {
  if(zone.visibleteam == "any") {
    return true;
  }

  return false;
}

function bot_is_capturing_zone(zone) {
  if(!namespace_14346d439f44a158::function_a7b8af932c42ceec()) {
    return false;
  }

  return self.current_zone == zone;
}

function function_b6d4860efee55933(zone) {
  self.current_zone = zone;
  optional_params["entrance_points_index"] = zone.entrance_indices;
  optional_params["override_origin_tacpoint"] = zone.center_tacpoint;
  namespace_14346d439f44a158::capture_zone(gameobjects_shared::get_origin(zone), zone.tacpoints, zone, optional_params);
}