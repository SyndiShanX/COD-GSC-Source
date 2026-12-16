/************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_bot_kill_player.gsc
************************************************************/

#using script_117af1647d87ca8e;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\utility;

#namespace test_mp_bot_kill_player;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_bot_kill_player.gsc", #"GP", &function_749fab9fb8e11de7, &setup, &function_effe7774b59884a7);
}

function setup() {
  autotests::function_5c8c87763724c132();
  return true;
}

function function_effe7774b59884a7() {
  wait 1;
  var_b3a54ad206ca67a7 = level.autotests.var_2d8db9854390eecd.var_93fd1691c012751f.origin;
  namespace_7f6baf0172616aef::kick_all_bots();
  wait 1;
  namespace_5f49e8ddde5637af::function_92d66ed1629b0979(level.autotests.var_2d8db9854390eecd.var_b3a54ad206ca67a7, 150);
}

function function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();
  var_93fd1691c012751f = namespace_7f6baf0172616aef::function_978126f411fc8a11(player);
  level.autotests.var_2d8db9854390eecd.var_93fd1691c012751f = var_93fd1691c012751f;
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Spawned opponent_team_bot", isDefined(var_93fd1691c012751f), "scripts/autotests/mp/test_mp_bot_kill_player.gsc", 46);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  while(var_93fd1691c012751f.sessionstate == "spectator") {
    waitframe();
  }

  spawndata = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 150);
  var_93fd1691c012751f setOrigin(spawndata.origin);
  var_93fd1691c012751f setplayerangles(spawndata.angles);
  result = player utility::waittill_any_timeout(20, "death");
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player killed in 20 seconds", result == "death", "scripts/autotests/mp/test_mp_bot_kill_player.gsc", 58);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  return 0;
}