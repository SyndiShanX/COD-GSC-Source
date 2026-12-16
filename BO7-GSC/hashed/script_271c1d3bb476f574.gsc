/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_271c1d3bb476f574.gsc
**********************************************/

#using script_6276e85e5a96fa38;
#using scripts\mp\autopilot;
#using scripts\mp\bots\bots_util;

#namespace bots_gametype_prop;

function main() {
  setup_callbacks();
  autopilot::initialize(undefined, undefined, ["bot_default_think", "clear_script_goal_on"]);
}

function setup_callbacks() {
  level.bot_funcs["gametype_think"] = &function_715e3e2c6235a93a;
  level.bot_funcs["know_enemies_on_start"] = undefined;
}

function function_715e3e2c6235a93a() {
  self notify(#"hash_7cbaa3ca5a279c15");
  self endon(#"hash_7cbaa3ca5a279c15");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  var_b3d51e73228c3b30 = 0;

  while(true) {
    wait 0.05;

    if(self function_bece775663e54d92()) {
      continue;
    }

    if(self.health <= 0) {
      continue;
    }

    if(self botgetpersonality() != "run_and_gun") {
      namespace_c54aa8935cdfac9f::bot_set_personality("run_and_gun");
    }

    if(function_4bc2ce8a1c792e8()) {
      if(self botgetscriptgoaltype() != "tactical") {
        zone_count = getzonecount();
        var_4c900813691bd485 = [];

        for(i = 0; i < zone_count; i++) {
          var_4c900813691bd485[i] = i;
        }

        var_4c900813691bd485 = arrayrandomize(var_4c900813691bd485);
        var_e7100d862b2a407a = [];

        for(i = 0; i < var_4c900813691bd485.size && var_e7100d862b2a407a.size < 512; i++) {
          var_5d826093d4e2c178 = var_4c900813691bd485[i];
          var_e85f6f35108c5b70 = getzonetacpoints(var_5d826093d4e2c178);
          var_e85f6f35108c5b70 = function_7a2f256e52489a6(var_e85f6f35108c5b70);
          var_e7100d862b2a407a = arraycombine(var_e7100d862b2a407a, var_e85f6f35108c5b70);
        }

        var_e7100d862b2a407a = bots_util::function_4eb61a3985ad712c(var_e7100d862b2a407a, 1);
        var_471be21bacbd383d = self bottacpointpick(var_e7100d862b2a407a, var_e7100d862b2a407a.size * 0.15, "hide_anywhere");

        if(isDefined(var_471be21bacbd383d)) {
          success = self botsetscriptgoal(var_471be21bacbd383d, 0, "tactical");

          if(success) {
            result = bots_util::bot_waittill_goal_or_fail();

            if(result == "goal") {
              self botsetflag("disable_movement", 1);
              self botsetflag("disable_rotation", 1);
            } else {
              self botclearscriptgoal();
            }
          }
        }
      }

      continue;
    }

    if(level.var_834a4ea1a01ffe51) {
      if(self function_9f7a5a4eae48d678()) {
        continue;
      }

      if(gettime() > var_b3d51e73228c3b30) {
        enemy = self.enemy;

        if(!isDefined(enemy)) {
          foreach(player in level.players) {
            if(!isalliedsentient(self, player)) {
              enemy = player;
              break;
            }
          }
        }

        if(isDefined(enemy) && !self botcanseeentity(enemy)) {
          var_ccb0adbea4bc4422 = function_3f30c865eea2b620();
          self getenemyinfo(enemy, var_ccb0adbea4bc4422.groundpos);
          var_b3d51e73228c3b30 = gettime() + 10000;
          wait 0.5;
        }

        continue;
      }

      self[[self.personality_update_function]]();
    }
  }
}

function function_4bc2ce8a1c792e8() {
  return self.team == game["defenders"];
}