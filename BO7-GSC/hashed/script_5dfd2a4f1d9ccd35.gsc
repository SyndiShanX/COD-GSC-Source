/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5dfd2a4f1d9ccd35.gsc
**********************************************/

#using scripts\mp\autopilot;
#using scripts\mp\bots\bots;
#using scripts\mp\bots\bots_util;

#namespace bots_gametype_skirmish;

function main() {
  setup_callbacks();
  function_f0777d03700d61ca();
  autopilot::initialize(undefined, undefined, ["bot_skirmish_think", "clear_script_goal_on"]);
}

function setup_callbacks() {
  level.bot_funcs["gametype_think"] = &bot_skirmish_think;
}

function function_f0777d03700d61ca() {}

function bot_skirmish_think() {
  namespace_c54aa8935cdfac9f::bot_set_personality("run_and_gun");
  bots::bot_default_think();
}