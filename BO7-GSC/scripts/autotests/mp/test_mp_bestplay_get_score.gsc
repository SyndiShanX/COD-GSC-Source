/***************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_bestplay_get_score.gsc
***************************************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;

#namespace test_mp_bestplay_get_score;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_bestplay_get_score.gsc", #"GP", &function_749fab9fb8e11de7, &autotests::function_5c8c87763724c132);
}

function function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();
  wait 1;
  setDvar(@ "player_sustainammo", 1);

  for(i = 4; i > 0; i--) {
    var_15b9adf4a5d0f95c = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 45);
    bot = namespace_7f6baf0172616aef::function_e4afe0f2cd6331a6(undefined, var_15b9adf4a5d0f95c);
    var_63a718d91714219d = autotests::function_d84657f448aaeef6("#" + i + " kills needed", isDefined(bot), "scripts/autotests/mp/test_mp_bestplay_get_score.gsc", 30);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    if(!bot) {
      autotests::function_5a83667c07051e27("Wait for bot spawned" + i, bot, ["spawned"], 1, "scripts/autotests/mp/test_mp_bestplay_get_score.gsc", 35);
    } else {
      assert(bot, "<dev string:x24>");
    }

    player startforcedfire();
    autotests::function_5a83667c07051e27("Bot Death #" + i, bot, ["death"], 5, "scripts/autotests/mp/test_mp_bestplay_get_score.gsc", 43);
    player stopforcedfire();
    waitframe();

    if(bot && i - 1 == 0) {
      bot namespace_7f6baf0172616aef::cleanup();
      waitframe();
      break;
    }

    if(bot) {
      bot namespace_7f6baf0172616aef::cleanup();
      waitframe();
    }

    wait 2.5;
  }

  setDvar(@ "player_sustainammo", 0);
  return 0;
}