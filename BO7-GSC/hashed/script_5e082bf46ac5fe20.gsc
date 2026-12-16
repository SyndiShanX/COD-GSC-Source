/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5e082bf46ac5fe20.gsc
**********************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_player;

#namespace namespace_2b2512b9af0733f3;

function function_5a030dd4450c1448(var_e0643153a905428) {
  return !isDefined(var_e0643153a905428) || var_e0643153a905428 == 0 || var_e0643153a905428 == 5 || var_e0643153a905428 == 10 || var_e0643153a905428 == 9;
}

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_selfplay.gsc", #"test", &function_749fab9fb8e11de7, &setup);
}

function setup() {
  autotests_utility::function_8ea000c274f2063e();
  autotests::function_5c8c87763724c132();
  return true;
}

function function_749fab9fb8e11de7() {
  var_b95c5e9ab5477ebd = getdvarint(@ "hash_eca3c8b3c6b554ec", getmaxclients());

  if(var_b95c5e9ab5477ebd != -1) {
    var_de41b0ea7b684104 = var_b95c5e9ab5477ebd - level.players.size;
    setDvar(@ "dev_spawnbots", var_de41b0ea7b684104);
    autotests::function_9b1a7c6c9511053d("Spawning Max Bots (set dev_spawnBots " + var_de41b0ea7b684104 + ")");
  }

  player = autotests_utility_player::get_player();
  autotests::function_fd908a9139754710(autotests::function_36ed835262a19e53("Player found?", player, "scripts/autotests/mp/test_mp_selfplay.gsc", 31));
  level.autotests.var_2d8db9854390eecd.player = player;
  player function_ffb0711adb6d8d0d();
  autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("Player is autopiloted?", isautopilot(player), "scripts/autotests/mp/test_mp_selfplay.gsc", 35));
  autotests_utility::function_4cd42a15157be748();
  autotests::function_d84657f448aaeef6("Force fpstool flush", 1, "scripts/autotests/mp/test_mp_selfplay.gsc", 39);
  setomnvarforallclients("fpstool_force_finish", 1);
  return false;
}