/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\bots\bots_gametype_war.gsc
*************************************************/

#using script_3d2770dc09c1243;
#using scripts\mp\autopilot;
#using scripts\mp\bots\bots;

#namespace bots_gametype_war;

function main() {
  if(mit::function_d154accecda01f06()) {
    mit::initialize();
    return;
  }

  setup_callbacks();
  setup_bot_war();
  autopilot::initialize(undefined, undefined, ["bot_default_think", "clear_script_goal_on"]);
}

function setup_callbacks() {
  level.bot_funcs["gametype_think"] = &bot_war_think;
}

function setup_bot_war() {}

function bot_war_think() {
  bots::bot_default_think();
}