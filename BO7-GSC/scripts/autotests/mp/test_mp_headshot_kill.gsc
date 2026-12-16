/**********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_headshot_kill.gsc
**********************************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\ai_mp_controller;

#namespace test_mp_headshot_kill;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_headshot_kill.gsc", #"test", &function_749fab9fb8e11de7, &setup, &cleanup, undefined, undefined, 1);
}

function on_bot_killed(deathdata, context) {
  if(deathdata.meansofdeath == "MOD_HEAD_SHOT") {
    context.var_78ae57c8d1c30375++;
  }
}

function function_749fab9fb8e11de7() {
  context = spawnStruct();
  context.result = 1;
  context.var_78ae57c8d1c30375 = 0;
  context.var_c28e00f85af39f0b = 0;
  level callback::add(#"on_ai_killed", &on_bot_killed, context);
  level callback::add(#"player_death", &on_bot_killed, context);
  params = level.autotests.var_2d8db9854390eecd.parameters;
  bundle = autotests::function_7e5880a960bfb79c(self.test.var_b7e05896f5147704);
  context.var_5fc17e155195cbe = (params[0] ? int(params[0]) : undefined) ?? bundle.var_99c4197936f19886 ?? 5;
  maxtry = (params[1] ? int(params[1]) : undefined) ?? bundle.var_5cef6d01ced4ee91 ?? context.var_5fc17e155195cbe * 2;
  var_c074c0edb7ae9711 = params[2] ?? bundle.var_c074c0edb7ae9711;

  if(level.autotests.var_2d8db9854390eecd.var_32506df7fdd52f36) {
    var_63a718d91714219d = autotests::function_e4dbfc06e59fa0cb("Valid agent type?", var_c074c0edb7ae9711, "", "scripts/autotests/mp/test_mp_headshot_kill.gsc", 44);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }

  context.var_5fc17e155195cbe = clamp(context.var_5fc17e155195cbe, 1, 300);
  maxtry = clamp(maxtry, context.var_5fc17e155195cbe, 600);
  player = autotests_utility_player::get_player();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player Is Alive At Test Start?", isalive(player), "scripts/autotests/mp/test_mp_headshot_kill.gsc", 51);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  player.var_24be19543bc8efc = "start";
  primary_weapons = player.primaryweapons;

  foreach(weapon in primary_weapons) {
    autotests::function_6e935ecca01c86b3(weapon.basename);
    break;
  }

  wait 1;
  level.var_a5ecc4fd7d64db7b = 1;
  var_ed0d6d33e10abb1b = level.players.size > 1;

  if(var_ed0d6d33e10abb1b) {
    var_ed0d6d33e10abb1b = 0;

    foreach(botplayer in level.players) {
      if(function_2fbd616281b92ced(player, botplayer)) {
        var_ed0d6d33e10abb1b = 1;
        break;
      }
    }
  }

  var_892893b47f121ec2 = 1;

  while(context.var_c28e00f85af39f0b < maxtry && context.var_78ae57c8d1c30375 < context.var_5fc17e155195cbe && !level.gameended) {
    if(var_ed0d6d33e10abb1b) {
      foreach(level_player in level.players) {
        if(function_2fbd616281b92ced(player, level_player)) {
          bot = level_player;
          var_63a718d91714219d = autotests::function_36ed835262a19e53("Checking for Bot to perform headshot kill", bot, "scripts/autotests/mp/test_mp_headshot_kill.gsc", 90);

          if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
            if(autotests::function_561cb32cd7469145()) {
              return;
            }

            autotests::function_fd908a9139754710(var_63a718d91714219d);
          }

          if(!player autotests_utility_player::function_55d71cfe636bacd8(bot, 60, anglesToForward(bot getplayerangles()))) {
            continue;
          }

          wait 0.25;
          player autotests_utility_player::function_a29ba7836e10842e(bot);
          wait 0.25;
          autotests_utility_player::function_46f72ef9b143f2f1(player, bot, 5, 1);
          wait 0.25;
        }
      }
    } else {
      if(var_892893b47f121ec2) {
        bot = function_a2af76bb628d893f(player, var_c074c0edb7ae9711);
        var_63a718d91714219d = autotests::function_36ed835262a19e53("Checking for Bot to perform headshot kill", bot, "scripts/autotests/mp/test_mp_headshot_kill.gsc", 110);

        if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
          if(autotests::function_561cb32cd7469145()) {
            return;
          }

          autotests::function_fd908a9139754710(var_63a718d91714219d);
        }

        bot.nocorpse = 1;
      }

      player autotests_utility_player::function_a29ba7836e10842e(bot);
      wait 0.25;
      var_892893b47f121ec2 = autotests_utility_player::function_46f72ef9b143f2f1(player, bot, 5, 1);
      wait 0.25;

      if(!level.autotests.var_2d8db9854390eecd.var_32506df7fdd52f36) {
        bot utility::waittill_any_in_array_or_timeout(["spawned"], 5);
      }
    }

    context.var_c28e00f85af39f0b++;
    wait 0.25;
  }

  var_4fb0264ef88dffdc = context.var_78ae57c8d1c30375 >= context.var_5fc17e155195cbe;

  if(!var_4fb0264ef88dffdc && level.gameended) {
    context.result = 5;
    autotests::function_d84657f448aaeef6("Match ended before obtaining " + context.var_5fc17e155195cbe + " Headshot kills, obtained " + context.var_78ae57c8d1c30375 + ".", 1, "scripts/autotests/mp/test_mp_headshot_kill.gsc", 136);
  } else {
    context.result = var_4fb0264ef88dffdc ? 0 : 1;
    autotests::function_d84657f448aaeef6((var_4fb0264ef88dffdc ? "Succeeded" : "Failed") + " to obtain " + context.var_5fc17e155195cbe + " Headshot kills.", var_4fb0264ef88dffdc, "scripts/autotests/mp/test_mp_headshot_kill.gsc", 141);
  }

  wait 1;
  autotests::function_6e935ecca01c86b3("");
  level callback::remove(#"on_ai_killed", &on_bot_killed, context);
  level callback::remove(#"player_death", &on_bot_killed, context);
  return context.result;
}

function private function_2fbd616281b92ced(localplayer, botplayer) {
  if(!localplayer || !botplayer) {
    return false;
  }

  if(!isbot(botplayer) || !isalive(botplayer)) {
    return false;
  }

  if(localplayer.team == botplayer.team) {
    return false;
  }

  if(botplayer.sessionstate != "playing" || botplayer isspectatinganyone()) {
    return false;
  }

  return true;
}

function private setup() {
  level.autotests.var_2d8db9854390eecd.var_32506df7fdd52f36 = getDvar(@ "ui_gametype") == "dmz";
  autotests::function_5c8c87763724c132();
  autotests::function_236bde2f214dc486(@ "player_sustainammo", 1);

  if(level.autotests.var_2d8db9854390eecd.var_32506df7fdd52f36) {
    autotests::function_236bde2f214dc486(@ "ai_enabled", 0);
  }

  return true;
}

function private cleanup() {
  if(level.var_9da4d84aa41f20c8) {
    level.var_9da4d84aa41f20c8 namespace_7f6baf0172616aef::cleanup();
  }

  level.autotests.var_2d8db9854390eecd.var_32506df7fdd52f36 = undefined;
}

function private function_1182f47b09d8f259(player) {
  botdata = namespace_7f6baf0172616aef::function_a52b84206e9587a1(player);
  return botdata.bot;
}

function private function_81bbfc04e21abf6f(player, agenttype) {
  spawndata = autotests_utility_player::function_d2bad728e2163c17(player, 60, 0);
  var_ebdd4b17d2d1caba = spawndata.origin;
  var_8cad38f364a169b8 = spawndata.angles;
  agent = ai_mp_controller::spawn({
    #category: "reinforcements", #priority: "absolute", #spawnangles: var_8cad38f364a169b8, #groundspawnorigin: var_ebdd4b17d2d1caba, #agenttype: agenttype
  });
  return agent;
}

function function_a2af76bb628d893f(player, agenttype) {
  if(level.autotests.var_2d8db9854390eecd.var_32506df7fdd52f36) {
    return function_81bbfc04e21abf6f(player, agenttype);
  }

  return function_1182f47b09d8f259(player);
}