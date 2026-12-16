/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\bots\bots_gametype_hq.gsc
************************************************/

#using script_2105f331571342b9;
#using script_3af635ec59e4f533;
#using script_5b21ba28a2525703;
#using script_6276e85e5a96fa38;
#using scripts\common\utility;
#using scripts\mp\autopilot;
#using scripts\mp\bots\bots_gametype_common;
#using scripts\mp\bots\bots_strategy;
#using scripts\mp\gameobjects;

#namespace bots_gametype_hq;

function main() {
  setup_callbacks();
  setup_bot_hq();

  thread bots_gametype_common::function_a6cacb00e9275066();
}

function setup_callbacks() {
  level.bot_funcs["gametype_think"] = &bot_hq_think;
  level.bot_funcs["should_start_cautious_approach"] = &should_start_cautious_approach_hq;
  autopilot::initialize(undefined, undefined, ["bot_hq_think", "clear_script_goal_on"]);
}

function setup_bot_hq() {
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
    current_radio = find_current_radio();

    if(!isDefined(current_radio)) {
      current_radio = utility::array_random(level.objectives);
    }

    bots_gametype_common::bot_cache_entrances_to_zones([current_radio]);
    object_key = bots_gametype_common::function_df1624ff6e509697(current_radio);
    assert(!isDefined(level.bot_gametype_radios_precached[object_key]));
    level.bot_gametype_radios_precached[object_key] = 1;
    level.bot_gametype_precaching_done = 1;
    thread bot_cache_entrances_to_other_radios(current_radio);
  }
}

function bot_cache_entrances_to_other_radios(radio_done) {
  for(radios_left = arrayremove(level.objectives, radio_done); radios_left.size > 0; radios_left = arrayremove(radios_left, radio_precaching)) {
    radio_precaching = undefined;
    current_radio = find_current_radio();

    if(isDefined(current_radio) && arraycontains(radios_left, current_radio)) {
      radio_precaching = current_radio;
    } else {
      radio_precaching = utility::array_random(radios_left);
    }

    bots_gametype_common::bot_cache_entrances_to_zones([radio_precaching]);
    object_key = bots_gametype_common::function_df1624ff6e509697(radio_precaching);
    assert(!isDefined(level.bot_gametype_radios_precached[object_key]));
    level.bot_gametype_radios_precached[object_key] = 1;
  }
}

function bot_hq_think() {
  self notify(#"bot_hq_think");
  self endon(#"bot_hq_think");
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

    current_radio = find_current_radio();

    if(!isDefined(current_radio) || !current_radio.active) {
      bot_clear_hq_zone();
      self[[self.personality_update_function]]();
      continue;
    }

    object_key = bots_gametype_common::function_df1624ff6e509697(current_radio);

    if(!isDefined(level.bot_gametype_radios_precached[object_key])) {
      bot_clear_hq_zone();
      self[[self.personality_update_function]]();
      continue;
    }

    hqowningteam = level.zone gameobjects::getownerteam();

    if(self.team != hqowningteam) {
      if(!bot_is_capturing_hq_zone(current_radio)) {
        bot_capture_hq_zone(current_radio);
      }

      continue;
    }

    enemy_team = utility::get_enemy_team(self.team);
    enemies_inside_zone = level.zone.touchlist[enemy_team].size > 0;

    if(enemies_inside_zone) {
      if(!bot_is_capturing_hq_zone(current_radio)) {
        bot_capture_hq_zone(current_radio);
      }

      continue;
    }

    if(!bot_is_protecting_hq_zone(current_radio)) {
      if(bot_is_capturing_hq_zone(current_radio)) {
        wait randomfloat(2);
        bot_clear_hq_zone();
        continue;
      }

      bot_protect_hq_zone(current_radio);
    }
  }
}

function find_current_radio() {
  foreach(radio in level.objectives) {
    if(radio == level.zone) {
      return radio;
    }
  }
}

function bot_is_capturing_hq_zone(zone) {
  if(!namespace_14346d439f44a158::function_a7b8af932c42ceec()) {
    return false;
  }

  return self.current_zone == zone;
}

function bot_is_protecting_hq_zone(zone) {
  if(!namespace_14346d439f44a158::function_d936edca0cf34396()) {
    return false;
  }

  return self.current_zone == zone;
}

function bot_capture_hq_zone(zone) {
  self.current_zone = zone;
  optional_params["entrance_points_index"] = zone.entrance_indices;
  optional_params["override_origin_tacpoint"] = zone.center_tacpoint;
  namespace_14346d439f44a158::capture_zone(gameobjects_shared::get_origin(zone), zone.tacpoints, zone, optional_params);
}

function bot_protect_hq_zone(zone) {
  self.current_zone = zone;
  zone_radius = length(zone.zone_bounds.half_size) * 2;
  optional_params["override_origin_tacpoint"] = zone.center_tacpoint;
  namespace_14346d439f44a158::function_b5f1b34e3f9d1f00(zone.center_tacpoint.groundpos, zone_radius, optional_params);
}

function bot_clear_hq_zone() {
  if(namespace_14346d439f44a158::function_5abb3c7182ac7629()) {
    namespace_14346d439f44a158::function_87e8deae08ce1a0();
  }

  self.current_zone = undefined;
}

function should_start_cautious_approach_hq(firstcheck) {
  if(firstcheck) {
    team = level.zone gameobjects::getownerteam();

    if(team == "neutral" || team == self.team) {
      return 0;
    }
  }

  return bots_strategy::should_start_cautious_approach_default(firstcheck);
}