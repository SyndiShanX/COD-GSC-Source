/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_77be9390de038203.gsc
**********************************************/

#using script_2105f331571342b9;
#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using script_6276e85e5a96fa38;
#using scripts\common\game_utility;
#using scripts\common\utility;
#using scripts\mp\autopilot;
#using scripts\mp\bots\bots_debug;
#using scripts\mp\bots\bots_gametype_common;
#using scripts\mp\bots\bots_util;

#namespace namespace_e247085016da362e;

function main() {
  setup_callbacks();
  function_c6f87b6992edd8a8();

  thread function_cf52e285d192723e();
}

function setup_callbacks() {
  level.bot_funcs["gametype_think"] = &bot_gold_think;
  autopilot::initialize(undefined, undefined, ["bot_gold_think", "clear_script_goal_on"]);
}

function function_c6f87b6992edd8a8() {
  bots_util::bot_waittill_bots_enabled();
  level.var_9f7d9385e5500fec["take_money"] = &function_21bfa20426beffb2;
  level.var_9f7d9385e5500fec["steal_money"] = &function_7d9d828243118ffe;
  level.var_9f7d9385e5500fec["defend_own_moneypile"] = &function_21126f262c0dcaa6;
  level.var_9f7d9385e5500fec["random_killer"] = &random_killer_update;

  while(!isDefined(level.var_9df6acf7b55732d0)) {
    wait 0.05;
  }

  level.axismoneypile = undefined;
  level.alliesmoneypile = undefined;

  foreach(moneypile in level.var_9df6acf7b55732d0) {
    if(moneypile.ownerteam == "axis") {
      level.axismoneypile = moneypile;
    } else if(moneypile.ownerteam == "allies") {
      level.alliesmoneypile = moneypile;
    }

    moneypile.tacpoints = bots_gametype_common::function_3491b57e9cace1d5(moneypile, 1);
  }

  thread function_1561c2e2aa6b9916();
  level.bot_gametype_precaching_done = 1;
}

function bot_gold_think() {
  self notify(#"bot_gold_think");
  self endon(#"bot_gold_think");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(!isDefined(level.bot_gametype_precaching_done)) {
    wait 0.05;
  }

  self botsetflag("disable_separation", 1);
  self botsetflag("use_obj_path_style", 1);
  level.allow_random_killers = randomint(3) <= 1;

  while(true) {
    if(self function_bece775663e54d92()) {
      wait 1;
      continue;
    }

    wait 0.05;

    if(self.health <= 0) {
      continue;
    }

    if(!isDefined(self.role)) {
      function_2d4b2301fad9aa04();
    }

    self[[level.var_9f7d9385e5500fec[self.role]]]();
  }
}

function function_2d4b2301fad9aa04() {
  var_ba46d152c2ba2d15 = bots_gametype_common::bot_gametype_get_num_players_on_team("allies");
  var_2284d8cf6cc15b2e = bots_gametype_common::bot_gametype_get_num_players_on_team("axis");
  var_c4f6670843111167 = self.team == "allies" ? var_ba46d152c2ba2d15 : var_2284d8cf6cc15b2e;
  personality_type = level.bot_personality_type[self.personality];
  strategy_level = self botgetdifficultysetting("strategyLevel");

  if(!isDefined(self.role)) {
    if(personality_type == "active") {
      if(var_c4f6670843111167 <= 3) {
        bot_set_role("take_money");
      } else {
        random_choice = randomint(3);

        if(random_choice == 2 && strategy_level > 0 && level.allow_random_killers) {
          bot_set_role("random_killer");
        } else {
          bot_set_role("take_money");
        }
      }

      return;
    }

    if(personality_type == "stationary") {
      if(var_c4f6670843111167 <= 3) {
        bot_set_role("defend_own_moneypile");
        return;
      }

      random_choice = randomint(3);

      if(random_choice == 2 && strategy_level > 0 && level.allow_random_killers) {
        bot_set_role("random_killer");
        return;
      }

      bot_set_role("defend_own_moneypile");
    }
  }
}

function bot_set_role(new_role) {
  if(!isai(self)) {
    return;
  }

  namespace_14346d439f44a158::function_87e8deae08ce1a0();
  self botsetpathingstyle(undefined);
  self.prev_role = self.role;
  self.role = new_role;
  self notify(#"new_role");
}

function function_dd2f264dedb683ec(team, role) {
  players = [];

  foreach(player in level.participants) {
    if(namespace_e4660467b9c59405::isteamparticipant(player) && player.role == role && player.team == team) {
      players[players.size] = player;
    }
  }

  return players.size;
}

function function_97bf186bf6f531dd(moneypile) {
  for(i = 0; i < 10; i++) {
    tacpoint = utility::array_random(moneypile.tacpoints);

    if(navistacpointreachable(self, tacpoint)) {
      return tacpoint;
    }
  }
}

function function_21bfa20426beffb2() {
  self endon(#"new_role");

  if(namespace_14346d439f44a158::function_5abb3c7182ac7629()) {
    namespace_14346d439f44a158::function_87e8deae08ce1a0();
  }

  var_a54bf2b362cfb1f0 = 0;
  var_76ba581c07e93416 = level.var_5ec855597cca078c[level.var_26f0ef458768b0d0];

  if(self.currentmoney < self.maxmoney) {
    var_7d16bb3007093820 = function_97bf186bf6f531dd(var_76ba581c07e93416);

    if(isDefined(var_7d16bb3007093820)) {
      self botsetpathingstyle("objective");
      var_a54bf2b362cfb1f0 = self botsetscriptgoal(var_7d16bb3007093820, 16, "critical");
    }
  }

  if(!var_a54bf2b362cfb1f0) {
    return;
  }

  pathresult = bots_util::bot_waittill_goal_or_fail();

  if(pathresult == "goal") {
    self botsetstance("crouch");
    wait level.neutralcapturetime * (self.maxmoney - self.currentmoney);
    self botclearscriptgoal();
    self botsetstance("stand");
    ownmoneypile = self.team == "axis" ? level.axismoneypile : level.alliesmoneypile;
    var_7d16bb3007093820 = function_97bf186bf6f531dd(ownmoneypile);

    if(isDefined(var_7d16bb3007093820)) {
      self botsetscriptgoal(var_7d16bb3007093820, 16, "critical");
      pathresult = bots_util::bot_waittill_goal_or_fail();

      if(pathresult == "goal") {
        succeeded = function_fbacbcbabef14ea5(level.teampiledroptime * self.currentmoney);

        if(succeeded) {
          self botclearscriptgoal();
        }
      }
    }
  }
}

function function_7d9d828243118ffe() {
  self endon(#"new_role");

  if(namespace_14346d439f44a158::function_5abb3c7182ac7629()) {
    return;
  }

  var_f45673ff14518494 = 0;
  enemypile = self.team == "axis" ? level.alliesmoneypile : level.axismoneypile;

  if(self.currentmoney < self.maxmoney) {
    var_7d16bb3007093820 = function_97bf186bf6f531dd(enemypile);

    if(isDefined(var_7d16bb3007093820)) {
      self botsetpathingstyle("objective");
      var_f45673ff14518494 = self botsetscriptgoal(var_7d16bb3007093820, 16, "critical");
    }
  }

  if(!var_f45673ff14518494) {
    return;
  }

  pathresult = bots_util::bot_waittill_goal_or_fail();

  if(pathresult == "goal") {
    self botsetstance("crouch");
    wait level.enemycapturetime * (self.maxmoney - self.currentmoney);
    self botclearscriptgoal();
    self botsetstance("stand");
    ownmoneypile = self.team == "axis" ? level.axismoneypile : level.alliesmoneypile;
    var_7d16bb3007093820 = function_97bf186bf6f531dd(ownmoneypile);

    if(isDefined(var_7d16bb3007093820)) {
      self botsetscriptgoal(var_7d16bb3007093820, 16, "critical");
      pathresult = bots_util::bot_waittill_goal_or_fail();

      if(pathresult == "goal") {
        succeeded = function_fbacbcbabef14ea5(level.teampiledroptime * self.currentmoney);

        if(succeeded) {
          self botclearscriptgoal();
        }
      }
    }
  }
}

function function_fbacbcbabef14ea5(time) {
  self botsetstance("crouch");
  wait time;
  self botsetstance("stand");
  return true;
}

function function_21126f262c0dcaa6() {
  self endon(#"new_role");

  if(namespace_14346d439f44a158::function_5abb3c7182ac7629()) {
    return;
  }

  ownmoneypile = self.team == "axis" ? level.axismoneypile : level.alliesmoneypile;
  var_7d16bb3007093820 = function_97bf186bf6f531dd(ownmoneypile);

  if(isDefined(var_7d16bb3007093820)) {
    self botsetscriptgoal(var_7d16bb3007093820, 20, "critical");
    pathresult = bots_util::bot_waittill_goal_or_fail();

    if(pathresult == "goal") {
      self botclearscriptgoal();
      namespace_14346d439f44a158::function_b5f1b34e3f9d1f00(ownmoneypile.origin, 250);
    }
  }
}

function random_killer_update() {
  self endon(#"new_role");

  if(namespace_14346d439f44a158::function_5abb3c7182ac7629()) {
    namespace_14346d439f44a158::function_87e8deae08ce1a0();
  }

  self[[self.personality_update_function]]();
}

function function_1561c2e2aa6b9916() {
  level notify(#"hash_26e75233bb8f8673");
  level endon(#"hash_26e75233bb8f8673");
  level endon(#"game_ended");
  neartimelimit = 0;
  nearscorelimit = 0;

  while(true) {
    if(level.timelimit != 0 && (game_utility_mp::gettimelimit() - 60) * 1000 <= game_utility::gettimepassed() && !neartimelimit) {
      neartimelimit = 1;

      foreach(player in level.players) {
        if(!isai(player)) {
          continue;
        }

        if(player.role != "take_money") {
          player thread bot_set_role("take_money");
        }
      }
    }

    if(neartimelimit) {
      break;
    }

    foreach(team in level.teamnamelist) {
      foreach(player in level.players) {
        if(!isai(player)) {
          continue;
        }

        if(player.team != team) {
          if(game["teamScores"][team] >= 25) {
            if(function_dd2f264dedb683ec(player.team, "steal_money") <= 3 && player.role != "steal_money" && player.role != "defend_own_moneypile") {
              player thread bot_set_role("steal_money");
            }
          } else if(player.role == "steal_money") {
            player thread bot_set_role(player.prev_role);
          }
        }

        if(game["teamScores"][team] >= game_utility_mp::getscorelimit() - 10) {
          nearscorelimit = 1;

          if(player.team == team) {
            if(function_dd2f264dedb683ec(team, "defend_own_moneypile") <= 3 && player.role != "defend_own_moneypile") {
              player thread bot_set_role("defend_own_moneypile");
            } else if(function_dd2f264dedb683ec(team, "take_money") <= 1 && player.role != "take_money" && player.role != "defend_own_moneypile") {
              player thread bot_set_role("take_money");
            }

            continue;
          }

          if(player.role != "steal_money") {
            player thread bot_set_role("steal_money");
          }
        }
      }
    }

    if(nearscorelimit) {
      break;
    }

    wait 0.5;
  }
}

function function_cf52e285d192723e() {
  while(!isDefined(level.bot_gametype_precaching_done)) {
    wait 0.05;
  }

  while(true) {
    if(getdvarint(@ "hash_9cac85d6351e1df") == 1) {
      foreach(moneypile in level.var_9df6acf7b55732d0) {
        var_caf0559c5fe2704a = (0, 1, 0);

        if(moneypile.ownerteam == "<dev string:x24>") {
          var_caf0559c5fe2704a = (1, 0, 0);
        } else if(moneypile.ownerteam == "<dev string:x29>") {
          var_caf0559c5fe2704a = (0, 0, 1);
        }

        bots_debug::function_8777d84a0c0c5802(1, moneypile, var_caf0559c5fe2704a, 1);

        foreach(tacpoint in moneypile.tacpoints) {
          namespace_c54aa8935cdfac9f::bot_draw_cylinder(tacpoint.groundpos, 10, 10, 0.05, undefined, var_caf0559c5fe2704a, 1, 4);
        }
      }
    }

    waitframe();
  }
}

# /