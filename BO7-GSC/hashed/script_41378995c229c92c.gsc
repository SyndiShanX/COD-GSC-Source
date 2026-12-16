/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_41378995c229c92c.gsc
**********************************************/

#using scripts\mp\autopilot;
#using scripts\mp\bots\bots_util;

#namespace bots_gametype_zm;

function main() {
  setup_callbacks();
  function_74057c3052821a17();
  autopilot::initialize(undefined, undefined, ["bot_zm_think", "clear_script_goal_on"]);
}

function setup_callbacks() {
  level.bot_funcs["gametype_think"] = &bot_zm_think;
}

function function_74057c3052821a17() {}

function bot_zm_think() {
  self notify(#"bot_zm_think");
  self endon(#"bot_zm_think");
  self endon(#"exit_autopilot");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  namespace_c54aa8935cdfac9f::bot_set_personality("run_and_gun");

  while(true) {
    if(self function_bece775663e54d92()) {
      wait 1;
      continue;
    }

    self[[self.personality_update_function]]();
    wait 0.05;
  }
}