/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_633b4723deebf6a0.gsc
**********************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_player;

#namespace namespace_4fd58557b43422c3;

function function_5a030dd4450c1448(var_e0643153a905428) {
  return !isDefined(var_e0643153a905428) || var_e0643153a905428 == 0 || var_e0643153a905428 == 5 || var_e0643153a905428 == 10 || var_e0643153a905428 == 9;
}

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_network.gsc", #"test", &function_749fab9fb8e11de7, &setup, &cleanup);
}

function function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();
  autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("Player Is Alive At Test Start?", isalive(player), "scripts/autotests/mp/test_mp_network.gsc", 17));
  wait 180;
  return false;
}

function private setup() {
  autotests::function_5c8c87763724c132();
  autotests_utility::setup(0);
  player = autotests_utility_player::get_player();
  player function_ffb0711adb6d8d0d();
  autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("Player is autopiloted?", isautopilot(player), "scripts/autotests/mp/test_mp_network.gsc", 32));
  autotests::function_236bde2f214dc486(@ "hash_1176ec8d80f609eb", 1);
  autotests::function_236bde2f214dc486(@ "hash_b5927301e9f4843e", 1);
  autotests::function_236bde2f214dc486(@ "hash_2703ff676dbcceb5", 1);
  return true;
}

function private cleanup() {
  autotests_utility::cleanup();
  player = autotests_utility_player::get_player();
  player playerexitautopilotmode();
}