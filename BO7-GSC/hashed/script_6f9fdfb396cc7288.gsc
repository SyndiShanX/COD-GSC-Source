/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6f9fdfb396cc7288.gsc
**********************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;

#namespace namespace_2c053e5155680327;

function function_5a030dd4450c1448(var_e0643153a905428) {
  return !isDefined(var_e0643153a905428) || var_e0643153a905428 == 0 || var_e0643153a905428 == 5 || var_e0643153a905428 == 10 || var_e0643153a905428 == 9;
}

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_botspawn.gsc", #"ai", &function_749fab9fb8e11de7, &setup);
}

function setup() {
  autotests::function_5c8c87763724c132();
  return true;
}

function function_749fab9fb8e11de7() {
  autotests::function_236bde2f214dc486(@ "hash_5fdf364fef6ac4d0", 1);
  bundle = autotests::function_7e5880a960bfb79c(self.test.var_b7e05896f5147704);
  player = autotests_utility_player::get_player();
  botdata = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 45);
  bot = namespace_7f6baf0172616aef::function_e4afe0f2cd6331a6(undefined, botdata);
  autotests::function_fd908a9139754710(autotests::function_e4dbfc06e59fa0cb("Bot spawn on the right team?", bot.team, player.team, "scripts/autotests/mp/test_mp_botspawn.gsc", 31));
  return false;
}