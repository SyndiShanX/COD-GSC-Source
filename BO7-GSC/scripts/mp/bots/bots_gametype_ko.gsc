/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\bots\bots_gametype_ko.gsc
************************************************/

#using script_2105f331571342b9;
#using script_6276e85e5a96fa38;
#using scripts\mp\autopilot;
#using scripts\mp\gameobjects;

#namespace bots_gametype_ko;

function main() {
  setup_callbacks();
  function_74507e3052d4d6c4();
}

function setup_callbacks() {
  level.bot_funcs["gametype_think"] = &bot_ko_think;
  autopilot::initialize(undefined, undefined, ["bot_ko_think", "clear_script_goal_on"]);
}

function function_74507e3052d4d6c4() {}

function bot_ko_think() {
  self notify(#"bot_ko_think");
  self endon(#"bot_ko_think");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self.next_flag_hide_time = 0;
  self botsetflag("disable_separation", 1);
  self botsetflag("use_obj_path_style", 1);

  while(true) {
    if(self function_bece775663e54d92()) {
      wait 1;
      continue;
    }

    flagownerteam = level.knockoutflag gameobjects::getownerteam();

    if(flagownerteam == "none" || flagownerteam == "neutral") {
      clear_defend();
      self botsetscriptgoal(level.knockoutflag.curorigin, 16, "critical");
    } else if(flagownerteam == self.team) {
      if(level.knockoutflag.currentcarrier == self) {
        if(gettime() > self.next_flag_hide_time) {
          clear_defend();
          tacpoints = function_a034a927128ada11(self.origin, 900, 0, 300);
          hide_tacpoint = bots_util::function_ec1247a9311f67a4("bot_ko_think -> tacpoint pick hide anywhere", tacpoints, tacpoints.size * 0.15, "hide_anywhere");

          if(isDefined(hide_tacpoint)) {
            success = self botsetscriptgoal(hide_tacpoint, 0, "critical");

            if(success) {
              self.next_flag_hide_time = gettime() + 15000;
            }
          }
        }
      } else if(!namespace_14346d439f44a158::function_737443eaedb33690()) {
        clear_defend();
        self botclearscriptgoal();
        namespace_14346d439f44a158::guard_player(level.knockoutflag.currentcarrier, 500);
      }
    } else {
      clear_defend();
      self botsetscriptgoal(level.knockoutflag.currentcarrier.origin, 16, "critical");
    }

    wait 0.05;
  }
}

function clear_defend() {
  if(namespace_14346d439f44a158::function_5abb3c7182ac7629()) {
    namespace_14346d439f44a158::function_87e8deae08ce1a0();
  }
}