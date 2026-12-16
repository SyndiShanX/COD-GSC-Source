/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2e9409c63edaab49.gsc
**********************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\utility;

#namespace namespace_ecda5bfb335d68a2;

function function_5a030dd4450c1448(var_e0643153a905428) {
  return !isDefined(var_e0643153a905428) || var_e0643153a905428 == 0 || var_e0643153a905428 == 5 || var_e0643153a905428 == 10 || var_e0643153a905428 == 9;
}

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_killstreaks.gsc", #"GP", &function_749fab9fb8e11de7, &autotests::function_5c8c87763724c132);
}

function function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();
  autotests::function_236bde2f214dc486(@ "hash_5fdf364fef6ac4d0", 1);
  autotests::function_6e935ecca01c86b3(#"uav");
  slotnumber = player utility::callsharedfunc(#"killstreak", #"hash_ea61dcbd28c71abe", #"uav");

  if(!isDefined(slotnumber)) {
    player utility::callsharedfunc(#"killstreak", #"equipkillstreak", "uav", 1);
    slotnumber = 1;
  }

  streakitem = player utility::callsharedfunc(#"killstreak", #"hash_b60857d4695788d6", slotnumber);
  var_de233d9e6f79f15 = isDefined(streakitem) && isDefined(streakitem.currentcost) && isDefined(streakitem.available);
  autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("Valid streak item?", var_de233d9e6f79f15, "scripts/autotests/mp/test_mp_killstreaks.gsc", 41));
  var_5fc17e155195cbe = streakitem.currentcost;
  botdata = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 45);
  bot = namespace_7f6baf0172616aef::function_e4afe0f2cd6331a6(undefined, botdata);
  level.var_a5ecc4fd7d64db7b = 1;
  autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6(var_5fc17e155195cbe + " kills needed: Could spawn bot?", isDefined(bot), "scripts/autotests/mp/test_mp_killstreaks.gsc", 51));
  setDvar(@ "player_sustainammo", 1);

  for(i = 0; i < var_5fc17e155195cbe; i++) {
    var_205a671e5ccd4212 = "[" + i + 1 + "]";
    targetangles = vectortoangles(bot.origin - player.origin - (0, 0, 10));
    player setplayerangles(targetangles);
    player startforcedfire();
    autotests::function_5a83667c07051e27("Wait for bot death" + var_205a671e5ccd4212, bot, ["death"], 5, "scripts/autotests/mp/test_mp_killstreaks.gsc", 63);
    player stopforcedfire();
    wait 1;

    if(streakitem.available) {
      break;
    }

    autotests::function_5a83667c07051e27("Wait for bot spawned" + var_205a671e5ccd4212, bot, ["spawned"], 5, "scripts/autotests/mp/test_mp_killstreaks.gsc", 73);
  }

  setDvar(@ "player_sustainammo", 0);
  bot namespace_7f6baf0172616aef::cleanup();
  autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("Killstreak item available?", istrue(streakitem.available), "scripts/autotests/mp/test_mp_killstreaks.gsc", 79));
  result = player utility::callsharedfunc(#"killstreak", #"hash_c50c090866d6b55d", streakitem, slotnumber);
  autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("Killstreak usable?", istrue(result), "scripts/autotests/mp/test_mp_killstreaks.gsc", 83));
  wait 1;
  damaged = player dodamage(player.maxhealth + 100, player.origin, player);
  autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("Player could suicide?", istrue(damaged), "scripts/autotests/mp/test_mp_killstreaks.gsc", 88));
  autotests::function_fd908a9139754710(autotests::function_e50d1006e5d65c04("Killstreakpoints ZERO?", 0, player.streakpoints, "scripts/autotests/mp/test_mp_killstreaks.gsc", 90));
  autotests::function_6e935ecca01c86b3("");
  return false;
}