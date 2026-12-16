/**************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\bots\bots_gametype_grnd.gsc
**************************************************/

#using script_2105f331571342b9;
#using script_6276e85e5a96fa38;
#using script_66a15b717418650a;
#using scripts\common\utility;
#using scripts\mp\autopilot;
#using scripts\mp\bots\bots_gametype_common;

#namespace bots_gametype_grnd;

function main() {
  setup_callbacks();
  setup_bot_grnd();
}

function setup_callbacks() {
  level.bot_funcs["gametype_think"] = &bot_grnd_think;
  autopilot::initialize(undefined, undefined, ["bot_grnd_think", "clear_script_goal_on"]);
}

function setup_bot_grnd() {
  bots_util::bot_waittill_bots_enabled(1);
  level.protect_radius = 128;
  level.bot_gametype_precaching_done = 1;
}

function bot_grnd_think() {
  self notify(#"bot_grnd_think");
  self endon(#"bot_grnd_think");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self botclearscriptgoal();

  while(!isDefined(level.bot_gametype_precaching_done)) {
    wait 0.05;
  }

  self botsetflag("disable_separation", 1);
  thread clear_defend();

  while(true) {
    if(self function_bece775663e54d92()) {
      wait 1;
      continue;
    }

    wait 0.05;

    if(namespace_e66958b802aa4fc3::function_e2d58af2fcf2c5c8()) {
      continue;
    }

    if(!self bothasscriptgoal()) {
      tacpoint = function_9872bdc0435c7675();

      if(isDefined(tacpoint)) {
        self botsetscriptgoal(tacpoint, 0, "objective");
      }

      continue;
    }

    if(!namespace_14346d439f44a158::function_5abb3c7182ac7629()) {
      self botclearscriptgoal();
      tacpoint = function_9872bdc0435c7675();

      if(isDefined(tacpoint)) {
        namespace_14346d439f44a158::function_b5f1b34e3f9d1f00(tacpoint.groundpos, level.protect_radius);
      }
    }
  }
}

function clear_defend() {
  while(true) {
    level waittill(#"zone_reset");

    if(namespace_14346d439f44a158::function_5abb3c7182ac7629()) {
      namespace_14346d439f44a158::function_87e8deae08ce1a0();
    }
  }
}

function function_9872bdc0435c7675() {
  tacpoints = bots_gametype_common::function_3491b57e9cace1d5(level.zone);

  if(tacpoints.size > 0) {
    return utility::array_random(tacpoints);
  }
}