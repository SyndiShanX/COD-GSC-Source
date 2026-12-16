/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_20d049dd2fcd5941.gsc
**********************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_dc9d21a0c71f318e;

function function_5a030dd4450c1448(var_e0643153a905428) {
  return !isDefined(var_e0643153a905428) || var_e0643153a905428 == 0 || var_e0643153a905428 == 5 || var_e0643153a905428 == 10 || var_e0643153a905428 == 9;
}

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_headshot_kill.gsc", #"test", &function_749fab9fb8e11de7, &autotests::function_5c8c87763724c132, &function_36837ec5b1ae54d7, undefined, undefined, 1);
}

function on_bot_killed(deathdata, context) {
  context.var_ce15b3feb2d4d425++;

  if(deathdata.meansofdeath == "MOD_HEAD_SHOT") {
    context.var_78ae57c8d1c30375++;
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
  context.var_78ae57c8d1c30375 = 0;
  context.var_c28e00f85af39f0b = 0;
  context.var_ce15b3feb2d4d425 = 0;
  level callback::add(#"player_death", &on_bot_killed, context);
  params = level.autotests.var_2d8db9854390eecd.parameters;

  if(!isDefined(params)) {
    bundle = autotests::function_7e5880a960bfb79c(self.test.var_b7e05896f5147704);
    context.var_5fc17e155195cbe = bundle.var_99c4197936f19886 ?? 5;
    maxtry = bundle.var_5cef6d01ced4ee91 ?? context.var_5fc17e155195cbe * 2;
  } else {
    if(params.size == 1) {
      context.var_5fc17e155195cbe = int(params[0]);
      maxtry = context.var_5fc17e155195cbe * 2;
    }

    if(params.size >= 2) {
      context.var_5fc17e155195cbe = int(params[0]);
      maxtry = int(params[1]);
    }
  }

  if(context.var_5fc17e155195cbe > 300) {
    context.var_5fc17e155195cbe = 300;
  }

  if(maxtry > 600) {
    maxtry = 600;
  }

  if(maxtry < context.var_5fc17e155195cbe) {
    maxtry = context.var_5fc17e155195cbe * 2;
  }

  player = autotests_utility_player::get_player();
  player.var_24be19543bc8efc = "start";
  primary_weapons = player.primaryweapons;

  foreach(weapon in primary_weapons) {
    autotests::function_6e935ecca01c86b3(weapon.basename);
    break;
  }

  botdata = namespace_7f6baf0172616aef::function_a52b84206e9587a1(player);
  bot = botdata.bot;
  var_67b38210f107147b = botdata.var_95e2a81a343fc3d6 == "spawned";
  autotests::function_fd908a9139754710(autotests::function_36ed835262a19e53("Checking for Bot to perform headshot kill", bot, "scripts/autotests/mp/test_mp_headshot_kill.gsc", 93));
  bot.var_24be19543bc8efc = "start";
  wait 1;
  context.var_c28e00f85af39f0b = 1;
  level.var_a5ecc4fd7d64db7b = 1;
  setDvar(@ "player_sustainammo", 1);

  while(context.var_c28e00f85af39f0b < maxtry && context.var_78ae57c8d1c30375 < context.var_5fc17e155195cbe) {
    if(!var_67b38210f107147b) {
      foreach(level_player in level.players) {
        if(level_player.team != player.team && isbot(level_player)) {
          bot = level_player;
          autotests::function_fd908a9139754710(autotests::function_36ed835262a19e53("Checking for Bot to perform headshot kill", bot, "scripts/autotests/mp/test_mp_headshot_kill.gsc", 112));
          var_99a07803a8e39483 = bot getplayerangles();
          player autotests_utility_player::function_55d71cfe636bacd8(bot, 60, anglesToForward(var_99a07803a8e39483));
          wait 0.25;
          player autotests_utility_player::function_a29ba7836e10842e(bot, (0, 0, 6));
          wait 0.25;
          player startforcedfire();
          bot utility::waittill_any_in_array_or_timeout(["death"], 5);
          player stopforcedfire();
        }

        if(context.var_c28e00f85af39f0b >= maxtry || context.var_78ae57c8d1c30375 >= context.var_5fc17e155195cbe) {
          break;
        }

        context.var_c28e00f85af39f0b++;
        wait 0.25;
      }

      continue;
    }

    botdata = namespace_7f6baf0172616aef::function_a52b84206e9587a1(player);
    bot = botdata.bot;
    player autotests_utility_player::function_a29ba7836e10842e(bot, (0, 0, 6));
    wait 0.25;
    player startforcedfire();
    bot utility::waittill_any_in_array_or_timeout(["death"], 5);
    player stopforcedfire();
    bot utility::waittill_any_in_array_or_timeout(["spawned"], 5);
    wait 0.25;
  }

  if(var_67b38210f107147b) {
    bot namespace_7f6baf0172616aef::cleanup();
  }

  var_4fb0264ef88dffdc = context.var_78ae57c8d1c30375 >= context.var_5fc17e155195cbe;
  context.result = var_4fb0264ef88dffdc ? 0 : 1;
  autotests::function_d84657f448aaeef6((var_4fb0264ef88dffdc ? "Succeeded" : "Failed") + " to obtain " + context.var_5fc17e155195cbe + " Headshot kills.", var_4fb0264ef88dffdc, "scripts/autotests/mp/test_mp_headshot_kill.gsc", 158);
  setDvar(@ "player_sustainammo", 0);
  wait 1;
  autotests::function_6e935ecca01c86b3("");
  level callback::remove(#"player_death", &on_bot_killed, context);
  return context.result;
}