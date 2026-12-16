/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\bots\bots_gametype_grind.gsc
***************************************************/

#using script_3af635ec59e4f533;
#using script_6276e85e5a96fa38;
#using script_66a15b717418650a;
#using scripts\mp\autopilot;
#using scripts\mp\bots\bots_gametype_conf;
#using scripts\mp\bots\bots_personality;
#using scripts\mp\bots\bots_util;

#namespace bots_gametype_grind;

function main() {
  setup_callbacks();
  bots_gametype_conf::setup_bot_conf();
}

function setup_callbacks() {
  level.bot_funcs["gametype_think"] = &bot_grind_think;
  autopilot::initialize(undefined, undefined, ["bot_grind_think", "clear_script_goal_on"]);
}

function bot_grind_think() {
  self notify(#"bot_grind_think");
  self endon(#"bot_grind_think");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self.grind_waiting_to_bank = 0;
  self.goal_zone = undefined;
  self.conf_camping_zone = 0;
  self.additional_tactical_logic_func = &bot_grind_extra_think;

  if(self botgetdifficultysetting("strategyLevel") > 0) {
    childthread enemy_watcher();
  }

  bots_gametype_conf::bot_conf_think();
}

function function_6517c103c5127ad0(player) {
  return gameobjects_shared::function_5e4346091ac030c0(player, self);
}

function function_36263d550982103f() {
  if(self.grind_waiting_to_bank && isDefined(self.goal_zone) && !self.goal_zone function_6517c103c5127ad0(self)) {
    self.grind_waiting_to_bank = 0;
    self.goal_zone = undefined;
    self notify(#"hash_c2262b9ba37ca127");
    self botclearscriptgoal();
    return false;
  }

  if(self.conf_camping_zone && isDefined(self.var_d4152f0537c85e9d) && !self.var_d4152f0537c85e9d function_6517c103c5127ad0(self)) {
    self.conf_camping_zone = 0;
    self.var_d4152f0537c85e9d = undefined;
    self notify(#"hash_efca53a2687cdf44");
    self botclearscriptgoal();
    bots_personality::clear_camper_data();
    return false;
  }

  return true;
}

function bot_grind_extra_think() {
  if(!function_36263d550982103f()) {
    return true;
  }

  if(!isDefined(self.tag_getting)) {
    if(self.tagscarried > 0) {
      bestdistsq = squared(500 + self.tagscarried * 250);

      if(game["teamScores"][self.team] + self.tagscarried >= level.roundscorelimit) {
        bestdistsq = squared(5000);
      } else if(!isDefined(self.enemy) && !bots_util::bot_in_combat()) {
        bestdistsq = squared(1500 + self.tagscarried * 250);
      }

      bestzone = undefined;

      foreach(objective in level.objectives) {
        if(!objective function_6517c103c5127ad0(self)) {
          continue;
        }

        distsq = distancesquared(self.origin, gameobjects_shared::get_origin(objective));

        if(distsq < bestdistsq) {
          bestdistsq = distsq;
          bestzone = objective;
        }
      }

      if(isDefined(bestzone)) {
        var_8ede98395f07eeb7 = 1;

        if(self.grind_waiting_to_bank) {
          if(self.goal_zone == bestzone) {
            var_8ede98395f07eeb7 = 0;
          }
        }

        if(var_8ede98395f07eeb7) {
          self.grind_waiting_to_bank = 1;
          self.goal_zone = bestzone;
          self botclearscriptgoal();
          self notify(#"hash_c2262b9ba37ca127");
          self notify(#"hash_efca53a2687cdf44");
          self.conf_camping_zone = 0;
          bots_personality::clear_camper_data();
          namespace_e66958b802aa4fc3::function_aa5538686842c98e("kill_tag");
          childthread bot_goto_zone(bestzone, "tactical");
        }
      }

      if(self.grind_waiting_to_bank) {
        if(game["teamScores"][self.team] + self.tagscarried >= level.roundscorelimit) {
          self botsetflag("force_sprint", 1);
        }

        if(self.tagscarried >= 4) {
          self botsetflag("force_sprint", 1);
        }
      }
    } else if(self.grind_waiting_to_bank) {
      self.grind_waiting_to_bank = 0;
      self.goal_zone = undefined;
      self notify(#"hash_c2262b9ba37ca127");
      self botclearscriptgoal();
    }

    if(self.personality == "camper" && !self.conf_camping_tag && !self.grind_waiting_to_bank) {
      bestdistsq = undefined;
      bestzone = undefined;

      foreach(objective in level.objectives) {
        if(!objective function_6517c103c5127ad0(self)) {
          continue;
        }

        distsq = distancesquared(self.origin, gameobjects_shared::get_origin(objective));

        if(!isDefined(bestdistsq) || distsq < bestdistsq) {
          bestdistsq = distsq;
          bestzone = objective;
        }
      }

      if(isDefined(bestzone)) {
        if(bots_personality::should_select_new_ambush_point()) {
          if(bots_personality::function_d92294d5559340fd(gameobjects_shared::get_origin(bestzone))) {
            self.conf_camping_zone = 1;
            self.var_d4152f0537c85e9d = bestzone;
            self notify(#"hash_c2262b9ba37ca127");
            self.grind_waiting_to_bank = 0;
            self botclearscriptgoal();
            childthread function_75831d9dc281fc09(bestzone, "camp");
          } else {
            self notify(#"hash_efca53a2687cdf44");
            self.conf_camping_zone = 0;
            bots_personality::clear_camper_data();
          }
        }
      } else {
        self.conf_camping_zone = 1;
      }
    }
  } else {
    self notify(#"hash_c2262b9ba37ca127");
    self.grind_waiting_to_bank = 0;
    self.goal_zone = undefined;
    self notify(#"hash_efca53a2687cdf44");
    self.conf_camping_zone = 0;
  }

  return self.grind_waiting_to_bank || self.conf_camping_zone;
}

function bot_goto_zone(zone, goal_type) {
  self endon(#"hash_c2262b9ba37ca127");

  if(!isDefined(zone.var_4dcf5412f280ffd2)) {
    zone.nearest_tacpoint = findclosesttacpointinsight(gameobjects_shared::get_origin(zone));
    zone.var_4dcf5412f280ffd2 = 1;
  }

  var_e3fcf17716a8e688 = zone.nearest_tacpoint;
  self botsetscriptgoal(var_e3fcf17716a8e688, 32, goal_type);
  bots_util::bot_waittill_goal_or_fail();
}

function function_75831d9dc281fc09(zone, goal_type) {
  self endon(#"hash_efca53a2687cdf44");
  self botsetscriptgoal(self.var_624c9f3d7225954, 0, goal_type, self.ambush_yaw);
  result = bots_util::bot_waittill_goal_or_fail();

  if(result == "goal") {
    if(!isDefined(zone.var_4dcf5412f280ffd2)) {
      zone.nearest_tacpoint = findclosesttacpointinsight(gameobjects_shared::get_origin(zone));
      zone.var_4dcf5412f280ffd2 = 1;
    }

    var_e3fcf17716a8e688 = zone.nearest_tacpoint;

    if(isDefined(var_e3fcf17716a8e688)) {
      var_ee2b73b69a2b2e6f = self getnearesttacpoint();

      if(isDefined(var_ee2b73b69a2b2e6f)) {
        var_75ed9ce4d5888c0f = bots_util::function_f3e86dad4d2f79dc("bot_camp_zone_grind -> tacpoint nearest bot", var_ee2b73b69a2b2e6f);
      } else {
        var_75ed9ce4d5888c0f = bots_util::function_f3e86dad4d2f79dc("bot_camp_zone_grind -> self origin", self.origin);
      }

      var_75ed9ce4d5888c0f[var_75ed9ce4d5888c0f.size] = var_e3fcf17716a8e688;
      childthread namespace_c54aa8935cdfac9f::bot_watch_tacpoints(var_75ed9ce4d5888c0f);
    }
  }
}

function enemy_watcher() {
  self.default_meleechargedist = self botgetdifficultysetting("meleeChargeDist");

  while(true) {
    if(self botgetdifficultysetting("strategyLevel") < 2) {
      wait 0.5;
    } else {
      wait 0.2;
    }

    if(isPlayer(self.enemy) && isDefined(self.enemy.tagscarried) && self.enemy.tagscarried >= 3 && self botcanseeentity(self.enemy) && distance(self.origin, self.enemy.origin) <= 500) {
      self botsetdifficultysetting("meleeChargeDist", 500);
      self botsetflag("prefer_melee", 1);
      continue;
    }

    self botsetdifficultysetting("meleeChargeDist", self.default_meleechargedist);
    self botsetflag("prefer_melee", 0);
  }
}