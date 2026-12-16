/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2e2bebf65fa4ae5f.gsc
**********************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\utility;

#namespace namespace_53e0d7f720281f80;

function function_5a030dd4450c1448(var_e0643153a905428) {
  return !isDefined(var_e0643153a905428) || var_e0643153a905428 == 0 || var_e0643153a905428 == 5 || var_e0643153a905428 == 10 || var_e0643153a905428 == 9;
}

function function_f8cc620ed9fd5ad() {
  return autotests::function_5c8c87763724c132();
}

function function_d24114f722b07f2d() {
  setDvar(@ "player_sustainammo", 0);
  namespace_7f6baf0172616aef::kick_all_bots();
}

function function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();
  autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("Player found", isDefined(player), "scripts/autotests/mp/test_mp_gametype_war.gsc", 24));
  var_ffa3bce748a60c64 = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 90);
  bot = namespace_7f6baf0172616aef::function_e4afe0f2cd6331a6(undefined, var_ffa3bce748a60c64);
  autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("Spawned bot", isDefined(bot), "scripts/autotests/mp/test_mp_gametype_war.gsc", 28));
  autotests::function_fd908a9139754710(autotests::function_e4dbfc06e59fa0cb("Player and bot on separate teams", player.team, bot.team, "scripts/autotests/mp/test_mp_gametype_war.gsc", 29));
  wait 1;
  target_angles = vectortoangles(bot.origin - player.origin - (0, 0, 10));
  player setplayerangles(target_angles);
  setDvar(@ "player_sustainammo", 1);
  player startforcedfire();
  autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("Can damage bot", bot utility::waittill_any_timeout(1, "damage") == "damage", "scripts/autotests/mp/test_mp_gametype_war.gsc", 39));
  player stopforcedfire();
  var_c8730324e50a735e = game["teamScores"][player.team];
  var_fcf4ce45df85bbee = level.scoremod["kill"];

  for(var_1b284c3a1bbb1d7f = 0; var_1b284c3a1bbb1d7f < 5; var_1b284c3a1bbb1d7f++) {
    var_898304f4fa9739ba = 0;
    autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("Is bot alive", isalive(bot), "scripts/autotests/mp/test_mp_gametype_war.gsc", 50));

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

    autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("Bot was killed", istrue(var_898304f4fa9739ba), "scripts/autotests/mp/test_mp_gametype_war.gsc", 72));
    autotests::function_fd908a9139754710(autotests::function_5a83667c07051e27("Bot respawned within 10 seconds", bot, ["spawned"], 10, "scripts/autotests/mp/test_mp_gametype_war.gsc", 73));
    waitframe();
    var_40c98f64b0af0cfa = game["teamScores"][player.team];
    autotests::function_fd908a9139754710(autotests::function_e50d1006e5d65c04("Correct team score awarded", var_c8730324e50a735e + var_fcf4ce45df85bbee, var_40c98f64b0af0cfa, "scripts/autotests/mp/test_mp_gametype_war.gsc", 77));
    var_c8730324e50a735e = var_40c98f64b0af0cfa;
  }

  return false;
}