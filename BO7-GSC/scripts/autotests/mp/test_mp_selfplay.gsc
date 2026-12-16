/*****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_selfplay.gsc
*****************************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_player;

#namespace test_mp_selfplay;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_selfplay.gsc", #"test", &function_749fab9fb8e11de7, &setup);
}

function setup() {
  autotests::function_236bde2f214dc486(@ "hash_d85823687f4520a1", 0);
  autotests_utility::function_8ea000c274f2063e();
  autotests::function_5c8c87763724c132();
  player = autotests_utility_player::get_player();
  level.autotests.var_2d8db9854390eecd.player = player;
  player function_ffb0711adb6d8d0d();
  var_b95c5e9ab5477ebd = getdvarint(@ "hash_eca3c8b3c6b554ec", getmaxclients());

  if(var_b95c5e9ab5477ebd != -1) {
    var_de41b0ea7b684104 = var_b95c5e9ab5477ebd - level.players.size;
    setDvar(@ "dev_spawnbots", var_de41b0ea7b684104);
    autotests::function_9b1a7c6c9511053d("Spawning Max Bots (set dev_spawnBots " + var_de41b0ea7b684104 + ")");
  }

  return true;
}

function function_749fab9fb8e11de7() {
  player = level.autotests.var_2d8db9854390eecd.player;
  starttime = gettime();

  while(!isautopilot(player)) {
    waitframe();

    if(gettime() - starttime > 5000) {
      autotests::function_d84657f448aaeef6("Player not autopiloted within 5 seconds!", 0, "scripts/autotests/mp/test_mp_selfplay.gsc", 37);
      return;
    }
  }

  autotests_utility::function_4cd42a15157be748();
  autotests::function_d84657f448aaeef6("Force fpstool flush", 1, "scripts/autotests/mp/test_mp_selfplay.gsc", 41);
  setomnvarforallclients("fpstool_force_finish", 1);
  return 0;
}