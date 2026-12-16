/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_melee_kill.gsc
*******************************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\callbacks;

#namespace test_mp_melee_kill;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_melee_kill.gsc", #"test", &function_749fab9fb8e11de7, &autotests::function_5c8c87763724c132, &function_36837ec5b1ae54d7, undefined, undefined, 1);
}

function on_player_killed(deathdata, context) {
  context.var_ce15b3feb2d4d425++;

  if(deathdata.meansofdeath == "MOD_MELEE") {
    context.var_b10c6ed34c7b7317++;
  }
}

function function_36837ec5b1ae54d7() {
  if(level.var_9da4d84aa41f20c8) {
    level.var_9da4d84aa41f20c8 namespace_7f6baf0172616aef::cleanup();
  }
}

function function_749fab9fb8e11de7() {
  context = spawnStruct();
  context.result = 1;
  context.var_b10c6ed34c7b7317 = 0;
  context.var_c28e00f85af39f0b = 0;
  context.var_ce15b3feb2d4d425 = 0;
  level callback::add(#"player_death", &on_player_killed, context);
  bundle = autotests::function_7e5880a960bfb79c(self.test.var_b7e05896f5147704);
  context.var_5fc17e155195cbe = bundle.var_99c4197936f19886 ?? 6;
  maxtry = bundle.var_5cef6d01ced4ee91 ?? context.var_5fc17e155195cbe * 2;
  player = autotests_utility_player::get_player();
  player.var_24be19543bc8efc = "start";
  botdata = namespace_7f6baf0172616aef::function_a52b84206e9587a1(player);
  bot = botdata.bot;
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Failed to obtain a target Bot for the melee kill test", bot, "scripts/autotests/mp/test_mp_melee_kill.gsc", 56);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  bot.var_24be19543bc8efc = "start";
  wait 1;
  context.var_c28e00f85af39f0b = 1;
  level.var_a5ecc4fd7d64db7b = 1;
  player function_ffb0711adb6d8d0d();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player is autopiloted?", isautopilot(player), "scripts/autotests/mp/test_mp_melee_kill.gsc", 67);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  current_weapon = player getcurrentweapon();
  player switchtoweapon(current_weapon);
  var_67b38210f107147b = botdata.var_95e2a81a343fc3d6 == "spawned";

  while(context.var_c28e00f85af39f0b < maxtry && context.var_b10c6ed34c7b7317 < context.var_5fc17e155195cbe) {
    foreach(level_player in level.players) {
      if(level_player.team != player.team && isbot(level_player)) {
        botdata = namespace_7f6baf0172616aef::function_a52b84206e9587a1(player, level_player);
        bot = botdata.bot;

        if(!var_67b38210f107147b) {
          bot = level_player;
          var_63a718d91714219d = autotests::function_36ed835262a19e53("Failed to obtain a target Bot for the melee kill test", bot, "scripts/autotests/mp/test_mp_melee_kill.gsc", 84);

          if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
            if(autotests::function_561cb32cd7469145()) {
              return;
            }

            autotests::function_fd908a9139754710(var_63a718d91714219d);
          }

          var_99a07803a8e39483 = bot getplayerangles();
          player autotests_utility_player::function_55d71cfe636bacd8(bot, 60, anglesToForward(var_99a07803a8e39483));
          wait 0.25;
        }

        player autotests_utility_player::function_a29ba7836e10842e(bot, (0, 0, 6));
        wait 0.25;

        for(var_7df34bd42833286d = 0; isalive(level_player) && var_7df34bd42833286d < 5; var_7df34bd42833286d++) {
          player namespace_7f6baf0172616aef::function_aaa2288bee31d766("melee", 1, 0.5);
          wait 0.05;
        }
      }

      if(context.var_c28e00f85af39f0b >= maxtry || context.var_b10c6ed34c7b7317 >= context.var_5fc17e155195cbe) {
        break;
      }

      context.var_c28e00f85af39f0b++;
      wait 0.25;
    }
  }

  player playerexitautopilotmode();

  if(var_67b38210f107147b) {
    bot namespace_7f6baf0172616aef::cleanup();
  }

  var_4fb0264ef88dffdc = context.var_b10c6ed34c7b7317 >= context.var_5fc17e155195cbe;
  context.result = var_4fb0264ef88dffdc ? 0 : 1;
  autotests::function_d84657f448aaeef6((var_4fb0264ef88dffdc ? "Succeeded" : "Failed") + " to obtain " + context.var_5fc17e155195cbe + " Melee kills.", var_4fb0264ef88dffdc, "scripts/autotests/mp/test_mp_melee_kill.gsc", 119);
  wait 1;
  autotests::function_6e935ecca01c86b3("");
  level callback::remove(#"player_death", &on_player_killed, context);
  return context.result;
}