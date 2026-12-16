/**************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\bots\bots_gametype_tdef.gsc
**************************************************/

#using script_2105f331571342b9;
#using script_6276e85e5a96fa38;
#using script_66a15b717418650a;
#using scripts\common\game_utility;
#using scripts\common\utility;

#namespace bots_gametype_tdef;

function main() {
  setup_callbacks();
  setup_bot_flag();
  thread monitor_flag_carrier();
}

function setup_callbacks() {
  level.bot_funcs["gametype_think"] = &bot_tdef_think;
}

function setup_bot_flag() {
  bots_util::bot_waittill_bots_enabled(1);
  level.protect_radius = 600;
  level.bodyguard_radius = 400;
  thread bot_flag_ai_director_update();
  level.bot_gametype_precaching_done = 1;
}

function bot_get_tdef_flag() {
  return level.defenderflag;
}

function bot_get_flag_carrier() {
  var_7237854e3be197ca = level.defenderflag.carrier;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }
}

function bot_get_enemy_team() {
  if(self.team == "allies") {
    return "axis";
  }

  return "allies";
}

function bot_tdef_think() {
  self notify(#"hash_1462cb794f1d088a");
  self endon(#"hash_1462cb794f1d088a");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(!isDefined(level.bot_gametype_precaching_done)) {
    wait 0.05;
  }

  self botsetflag("disable_separation", 1);
  var_551662f13d0e42ce = undefined;

  while(true) {
    wait 0.05;

    if(!isDefined(self.role)) {
      initialize_flag_role();
    }

    if(namespace_e66958b802aa4fc3::function_e2d58af2fcf2c5c8()) {
      continue;
    }

    if(self.role != "carrier" && isDefined(self.carryobject)) {
      flag_set_role("carrier");
    }

    if(self.role == "carrier") {
      if(isDefined(self.carryobject)) {
        disttoenemysq = 0;

        if(isDefined(self.enemy)) {
          disttoenemysq = distancesquared(self.enemy.origin, self.origin);
        }

        if(isDefined(self.enemy) && disttoenemysq < 9216) {}

        self botclearscriptgoal();

        if(!isDefined(var_551662f13d0e42ce)) {
          var_551662f13d0e42ce = gettime() + randomintrange(500, 1000);
        }

        if(gettime() > var_551662f13d0e42ce) {
          var_551662f13d0e42ce = gettime() + randomintrange(500, 1000);
        }
      } else {
        tdefflag = bot_get_tdef_flag();

        if(!isDefined(tdefflag)) {
          carrier = bot_get_flag_carrier();

          if(isDefined(carrier) && carrier != self) {
            initialize_flag_role();
          }
        } else {
          self botsetscriptgoal(tdefflag.curorigin, 16, "objective");
          continue;
        }
      }
    }

    if(self.role == "attacker") {
      tdefflag = bot_get_tdef_flag();

      if(!isDefined(tdefflag)) {
        carrier = bot_get_flag_carrier();

        if(isDefined(carrier)) {
          if(!namespace_14346d439f44a158::function_3851e56512ccc390(carrier)) {
            namespace_14346d439f44a158::guard_player(carrier, level.bodyguard_radius);
          }
        }
      } else if(!tdefflag.isresetting && !tdefflag.in_goal) {
        defend_point = getclosestpointonnavmesh(tdefflag.curorigin);

        if(!namespace_14346d439f44a158::function_4155ef0fb8be38d4(defend_point)) {
          namespace_14346d439f44a158::function_b5f1b34e3f9d1f00(defend_point, level.protect_radius);
        }
      }

      continue;
    }

    if(self.role == "defender") {
      var_136305a25d2f15b4 = level.defenderflag.carrier;
      goal = var_136305a25d2f15b4.origin;

      if(!namespace_14346d439f44a158::function_4155ef0fb8be38d4(goal)) {
        namespace_14346d439f44a158::function_b5f1b34e3f9d1f00(goal, level.protect_radius);
      }
    }
  }
}

function initialize_flag_role() {
  attackers = get_allied_attackers_for_team(self.team);
  defenders = get_allied_defenders_for_team(self.team);
  attacker_limit = flag_bot_attacker_limit_for_team(self.team);
  defender_limit = flag_bot_defender_limit_for_team(self.team);
  personality_type = level.bot_personality_type[self.personality];

  if(personality_type == "active") {
    if(attackers.size >= attacker_limit) {
      var_789f7fcf69555bf8 = 0;

      foreach(attacker in attackers) {
        if(isai(attacker) && level.bot_personality_type[attacker.personality] == "stationary") {
          attacker.role = undefined;
          var_789f7fcf69555bf8 = 1;
          break;
        }
      }

      if(var_789f7fcf69555bf8) {
        flag_set_role("attacker");
      } else {
        flag_set_role("defender");
      }
    } else {
      flag_set_role("attacker");
    }

    return;
  }

  if(personality_type == "stationary") {
    if(defenders.size >= defender_limit) {
      var_789f7fcf69555bf8 = 0;

      foreach(defender in defenders) {
        if(isai(defender) && level.bot_personality_type[defender.personality] == "active") {
          defender.role = undefined;
          var_789f7fcf69555bf8 = 1;
          break;
        }
      }

      if(var_789f7fcf69555bf8) {
        flag_set_role("defender");
      } else {
        flag_set_role("attacker");
      }

      return;
    }

    flag_set_role("defender");
  }
}

function bot_flag_ai_director_update() {
  level notify(#"bot_flag_ai_director_update");
  level endon(#"bot_flag_ai_director_update");
  level endon(#"game_ended");
  teams[0] = "allies";
  teams[1] = "axis";
  var_1917c77998722dd9 = [];

  while(true) {
    foreach(team in teams) {
      attacker_limit = flag_bot_attacker_limit_for_team(team);
      defender_limit = flag_bot_defender_limit_for_team(team);
      attackers = get_allied_attackers_for_team(team);
      defenders = get_allied_defenders_for_team(team);

      if(attackers.size > attacker_limit) {
        ai_attackers = [];
        removed_attacker = 0;

        foreach(attacker in attackers) {
          if(isai(attacker)) {
            if(level.bot_personality_type[attacker.personality] == "stationary") {
              attacker flag_set_role("defender");
              removed_attacker = 1;
              break;
            }

            ai_attackers[ai_attackers.size] = attacker;
          }
        }

        if(!removed_attacker && ai_attackers.size > 0) {
          utility::array_random(ai_attackers) flag_set_role("defender");
        }
      }

      if(defenders.size > defender_limit) {
        ai_defenders = [];
        removed_defender = 0;

        foreach(defender in defenders) {
          if(isai(defender)) {
            if(level.bot_personality_type[defender.personality] == "active") {
              defender flag_set_role("attacker");
              removed_defender = 1;
              break;
            }

            ai_defenders[ai_defenders.size] = defender;
          }
        }

        if(!removed_defender && ai_defenders.size > 0) {
          utility::array_random(ai_defenders) flag_set_role("attacker");
        }
      }

      tdefflag = bot_get_tdef_flag();

      if(isDefined(tdefflag)) {
        idealcarrier = pick_flagcarrier(team, tdefflag);

        if(isDefined(idealcarrier) && isDefined(idealcarrier.role) && idealcarrier.role != "carrier") {
          if(!isDefined(idealcarrier.carryobject)) {
            previouscarrier = var_1917c77998722dd9[team];

            if(isDefined(previouscarrier)) {
              previouscarrier flag_set_role(undefined);
            }

            idealcarrier flag_set_role("carrier");
            var_1917c77998722dd9[idealcarrier.team] = idealcarrier;
          }
        }
      }
    }

    wait 1;
  }
}

function flag_bot_attacker_limit_for_team(team) {
  team_limit = flag_num_players_on_team(team);
  return team_limit;
}

function flag_bot_defender_limit_for_team(team) {
  return false;
}

function flag_num_players_on_team(team) {
  var_dd0ac11443f1534e = 0;

  foreach(player in level.participants) {
    if(namespace_e4660467b9c59405::isteamparticipant(player) && isDefined(player.team) && player.team == team) {
      var_dd0ac11443f1534e++;
    }
  }

  return var_dd0ac11443f1534e;
}

function pick_flagcarrier(team, tdefflag) {
  closestbot = undefined;
  closestdistsq = undefined;

  foreach(player in level.participants) {
    if(!isDefined(player.team)) {
      continue;
    }

    if(player.team != team) {
      continue;
    }

    if(!isalive(player)) {
      continue;
    }

    if(!isai(player)) {
      continue;
    }

    if(player.role == "defender") {
      continue;
    }

    distsq = distancesquared(player.origin, tdefflag.curorigin);

    if(!isDefined(closestdistsq) || distsq < closestdistsq) {
      closestdistsq = distsq;
      closestbot = player;
    }
  }

  var_7237854e3be197ca = closestbot;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }
}

function get_allied_attackers_for_team(team) {
  attackers = get_players_by_role("attacker", team);
  return attackers;
}

function get_allied_defenders_for_team(team) {
  defenders = get_players_by_role("defender", team);
  return defenders;
}

function flag_set_role(new_role) {
  self.role = new_role;
  self botclearscriptgoal();
  namespace_14346d439f44a158::function_87e8deae08ce1a0();
}

function get_players_by_role(role, team) {
  players = [];

  foreach(player in level.participants) {
    if(!isDefined(player.team)) {
      continue;
    }

    if(isalive(player) && namespace_e4660467b9c59405::isteamparticipant(player) && player.team == team && isDefined(player.role) && player.role == role) {
      players[players.size] = player;
    }
  }

  return players;
}

function monitor_flag_carrier() {
  level endon(#"game_ended");
  last_carrier = undefined;

  while(true) {
    carrier = bot_get_flag_carrier();

    if(!(isDefined(last_carrier) && isDefined(carrier)) || carrier != last_carrier) {
      if(isDefined(last_carrier) && last_carrier.threatbias == 505) {
        last_carrier.threatbias = 0;
      }

      last_carrier = carrier;
    }

    if(isDefined(carrier) && carrier.threatbias == 0) {
      carrier.threatbias = 505;
    }

    wait 0.05;
  }
}