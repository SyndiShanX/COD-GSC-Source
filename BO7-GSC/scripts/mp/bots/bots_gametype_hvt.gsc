/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\bots\bots_gametype_hvt.gsc
*************************************************/

#using script_2105f331571342b9;
#using script_596b87215f1ff115;
#using script_6276e85e5a96fa38;
#using scripts\common\utility;
#using scripts\mp\autopilot;
#using scripts\mp\bots\bots_gametype_common;

#namespace bots_gametype_hvt;

function main() {
  setup_callbacks();
  setup_bot_hvt();
}

function setup_callbacks() {
  level.bot_funcs["gametype_think"] = &bot_hvt_think;
  autopilot::initialize(undefined, undefined, ["bot_hvt_think", "clear_script_goal_on"]);
}

function setup_bot_hvt() {
  level.bot_gametype_attacker_limit_for_team = &function_20fe4ae990f420;
  level.bot_gametype_defender_limit_for_team = &function_cedeeecfc2b47dac;
  level.bot_gametype_allied_attackers_for_team = &function_26651d8c4fefa4ac;
  level.bot_gametype_allied_defenders_for_team = &function_d1c09da1050c6394;
  level.var_2ad52700d3f8deb1 = &function_80535384b274cdc0;
  level.var_aa1e78884fada2d1 = &function_80535384b274cdc0;
}

function bot_hvt_think() {
  self notify(#"bot_hvt_think");
  self endon(#"bot_hvt_think");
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

    wait 0.05;

    if(self.health <= 0) {
      continue;
    }

    if(self.ishvt) {
      self.role = undefined;

      if(gettime() > self.next_flag_hide_time) {
        clear_defend();
        tacpoints = function_a034a927128ada11(self.origin, 800, 0, 300, botgetmaxnumscoreitems());
        hide_tacpoint = bots_util::function_ec1247a9311f67a4("bot_hvt_think -> tacpoint pick hide anywhere", tacpoints, tacpoints.size * 0.15, "hide_anywhere");

        if(!isDefined(hide_tacpoint)) {
          hide_tacpoint = utility::array_random(tacpoints);
        }

        assert(isDefined(hide_tacpoint));
        var_74a9f49efde97961 = bots_util::bot_out_of_ammo();
        goaltype = var_74a9f49efde97961 ? "guard" : "critical";

        if(var_74a9f49efde97961 && self botgetscriptgoaltype() == "critical") {
          self botclearscriptgoal();
        }

        success = self botsetscriptgoal(hide_tacpoint, 0, goaltype);

        if(success) {
          self.next_flag_hide_time = gettime() + 15000;
        }
      }

      continue;
    }

    if(!isDefined(self.role)) {
      bots_gametype_common::bot_gametype_initialize_attacker_defender_role();
    }

    if(self.role == "attacker") {
      enemy_hvt = function_687f2aab4300b12f(team_utility::getotherteam(self.team));

      if(isDefined(enemy_hvt)) {
        clear_defend();

        if(self botgetscriptgoaltype() == "critical") {
          self botclearscriptgoal();
        }

        self botsetscriptgoal(enemy_hvt.origin, 16, "objective");
        self botsetobjectiveradius(300);
      } else {
        self.role = "defender";
      }

      continue;
    }

    assert(self.role == "<dev string:x24>");
    allied_hvt = function_687f2aab4300b12f(self.team);

    if(isDefined(allied_hvt)) {
      if(!namespace_14346d439f44a158::function_737443eaedb33690()) {
        clear_defend();
        self botclearscriptgoal();

        if(isDefined(allied_hvt)) {
          namespace_14346d439f44a158::guard_player(allied_hvt, 500);
        }
      }

      continue;
    }

    self.role = "attacker";
  }
}

function function_687f2aab4300b12f(team) {
  foreach(player in level.players) {
    if(isalive(player) && isDefined(player.team) && player.team == team) {
      if(player.ishvt) {
        return player;
      }
    }
  }
}

function clear_defend() {
  if(namespace_14346d439f44a158::function_5abb3c7182ac7629()) {
    namespace_14346d439f44a158::function_87e8deae08ce1a0();
  }
}

function function_20fe4ae990f420(team) {
  team_limit = bots_gametype_common::bot_gametype_get_num_players_on_team(team);
  var_627c67489ef17119 = team_limit - 1;
  var_794a5a0be98082d5 = var_627c67489ef17119 * 0.66;
  var_794a5a0be98082d5 = int(ceil(var_794a5a0be98082d5));
  return var_794a5a0be98082d5;
}

function function_cedeeecfc2b47dac(team) {
  team_limit = bots_gametype_common::bot_gametype_get_num_players_on_team(team);
  var_627c67489ef17119 = team_limit - 1;
  var_794a5a0be98082d5 = function_20fe4ae990f420(team);
  var_f041ee501f08ef11 = var_627c67489ef17119 - var_794a5a0be98082d5;
  return var_f041ee501f08ef11;
}

function function_26651d8c4fefa4ac(team) {
  attack_origin = undefined;
  enemy_hvt = function_687f2aab4300b12f(team_utility::getotherteam(self.team));

  if(isDefined(enemy_hvt)) {
    attack_origin = enemy_hvt.origin;
  }

  return bots_gametype_common::bot_gametype_get_allied_attackers_for_team(team, attack_origin, 300);
}

function function_d1c09da1050c6394(team) {
  defend_origin = undefined;
  allied_hvt = function_687f2aab4300b12f(self.team);

  if(isDefined(allied_hvt)) {
    defend_origin = allied_hvt.origin;
  }

  return bots_gametype_common::bot_gametype_get_allied_defenders_for_team(team, defend_origin, 500);
}

function function_80535384b274cdc0() {
  return self.ishvt;
}