/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_490f2b244fd6c060.gsc
**********************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;

#namespace namespace_5d23f1300f341e55;

function function_5a030dd4450c1448(var_e0643153a905428) {
  return !isDefined(var_e0643153a905428) || var_e0643153a905428 == 0 || var_e0643153a905428 == 5 || var_e0643153a905428 == 10 || var_e0643153a905428 == 9;
}

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/test_equipment.gsc", #"GP", &function_749fab9fb8e11de7, &autotests::function_5c8c87763724c132);
}

function function_749fab9fb8e11de7() {
  autotests::function_236bde2f214dc486(@ "hash_5fdf364fef6ac4d0", 1);
  player = autotests_utility_player::get_player();
  botdata = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 270);
  bot = namespace_7f6baf0172616aef::function_e4afe0f2cd6331a6(undefined, botdata);
  autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("Bot spawned: ", isDefined(bot), "scripts/autotests/test_equipment.gsc", 21));
  wait 5;
  autotests::function_4ddb63d6ba60493b("Primary Equipment can be used. ");
  var_e0643153a905428 = function_e9485dd00f52840b(bot, "lethal", 0.5, 0.5) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Primary Equipment can be used. ", var_e0643153a905428, undefined, undefined, "scripts/autotests/test_equipment.gsc", 24);
  autotests::function_6bea76bb2060a98a("Primary Equipment can be used. ");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Secondary Equipment can be used.");
  var_e0643153a905428 = function_e9485dd00f52840b(bot, "tactical", 0.5, 1.5) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Secondary Equipment can be used.", var_e0643153a905428, undefined, undefined, "scripts/autotests/test_equipment.gsc", 26);
  autotests::function_6bea76bb2060a98a("Secondary Equipment can be used.");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  wait 5;
  bot namespace_7f6baf0172616aef::cleanup();
  return false;
}

function function_e9485dd00f52840b(bot, button, wait_time, hold_time) {
  autotests::function_4ddb63d6ba60493b("Bot used Primary equipment.");
  var_e0643153a905428 = bot namespace_7f6baf0172616aef::function_aaa2288bee31d766(button, wait_time, hold_time) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Bot used Primary equipment.", var_e0643153a905428, undefined, undefined, "scripts/autotests/test_equipment.gsc", 36);
  autotests::function_6bea76bb2060a98a("Bot used Primary equipment.");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  wait 2;
}