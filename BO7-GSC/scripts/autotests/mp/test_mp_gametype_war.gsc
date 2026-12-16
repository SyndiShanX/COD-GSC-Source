/*********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_gametype_war.gsc
*********************************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\utility;

#namespace test_mp_gametype_war;

function function_f8cc620ed9fd5ad() {
  return autotests::function_5c8c87763724c132();
}

function function_d24114f722b07f2d() {
  setDvar(@ "player_sustainammo", 0);
  namespace_7f6baf0172616aef::kick_all_bots();
}

function function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();
  autotests::function_4ddb63d6ba60493b("Wait for countdown to finish");
  var_e0643153a905428 = player autotests_utility::function_45bd3f7c256d2e0e() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Wait for countdown to finish", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_war.gsc", 25);
  autotests::function_6bea76bb2060a98a("Wait for countdown to finish");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player found", isDefined(player), "scripts/autotests/mp/test_mp_gametype_war.gsc", 26);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_ffa3bce748a60c64 = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 90);
  bot = namespace_7f6baf0172616aef::function_e4afe0f2cd6331a6(undefined, var_ffa3bce748a60c64);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Spawned bot", isDefined(bot), "scripts/autotests/mp/test_mp_gametype_war.gsc", 30);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_e4dbfc06e59fa0cb("Player and bot on separate teams", player.team, bot.team, "scripts/autotests/mp/test_mp_gametype_war.gsc", 31);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  wait 1;
  target_angles = vectortoangles(bot.origin - player.origin - (0, 0, 10));
  player setplayerangles(target_angles);
  setDvar(@ "player_sustainammo", 1);
  player startforcedfire();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Can damage bot", bot utility::waittill_any_timeout(1, "damage") == "damage", "scripts/autotests/mp/test_mp_gametype_war.gsc", 41);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  player stopforcedfire();
  var_c8730324e50a735e = game["teamScores"][player.team];
  var_fcf4ce45df85bbee = level.scoremod["kill"];

  for(var_1b284c3a1bbb1d7f = 0; var_1b284c3a1bbb1d7f < 5; var_1b284c3a1bbb1d7f++) {
    var_898304f4fa9739ba = 0;
    var_63a718d91714219d = autotests::function_d84657f448aaeef6("Is bot alive", isalive(bot), "scripts/autotests/mp/test_mp_gametype_war.gsc", 52);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    for(i = 0; i < 4; i++) {
      player startforcedfire();
      var_4bdb377727b3e095 = bot utility::waittill_any_timeout(0.5, "death");
      player stopforcedfire();

      if(var_4bdb377727b3e095 == "death") {
        var_898304f4fa9739ba = 1;
        break;
      } else {
        target_angles = vectortoangles(bot.origin - player.origin - (0, 0, 10));
        player setplayerangles(target_angles);
      }

      wait 0.5;
    }

    var_63a718d91714219d = autotests::function_d84657f448aaeef6("Bot was killed", istrue(var_898304f4fa9739ba), "scripts/autotests/mp/test_mp_gametype_war.gsc", 74);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    var_63a718d91714219d = autotests::function_5a83667c07051e27("Bot respawned within 10 seconds", bot, ["spawned"], 10, "scripts/autotests/mp/test_mp_gametype_war.gsc", 75);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    waitframe();
    var_40c98f64b0af0cfa = game["teamScores"][player.team];
    var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Correct team score awarded", var_c8730324e50a735e + var_fcf4ce45df85bbee, var_40c98f64b0af0cfa, "scripts/autotests/mp/test_mp_gametype_war.gsc", 79);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    var_c8730324e50a735e = var_40c98f64b0af0cfa;
  }

  return 0;
}