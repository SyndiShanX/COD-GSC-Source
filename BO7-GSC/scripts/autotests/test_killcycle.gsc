/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\test_killcycle.gsc
************************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\utility;

#namespace test_killcycle;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/test_killcycle.gsc", #"GP", &function_749fab9fb8e11de7, &setup);
}

function setup() {
  autotests::function_5c8c87763724c132();
  return true;
}

function function_749fab9fb8e11de7() {
  if(level.mapname == "rex_mp_firingrange") {
    autotests::function_236bde2f214dc486(@ "hash_22b41289ce20ae5a", 1);
  }

  autotests::function_236bde2f214dc486(@ "hash_5fdf364fef6ac4d0", 1);
  autotests::function_4ddb63d6ba60493b("player damage");
  var_e0643153a905428 = function_47d9998013bb242f() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("player damage", var_e0643153a905428, undefined, undefined, "scripts/autotests/test_killcycle.gsc", 34);
  autotests::function_6bea76bb2060a98a("player damage");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("player death &respawn");
  var_e0643153a905428 = function_fb38b86e656b15c9() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("player death &respawn", var_e0643153a905428, undefined, undefined, "scripts/autotests/test_killcycle.gsc", 36);
  autotests::function_6bea76bb2060a98a("player death &respawn");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_40cf5b26f2959d57();
  return false;
}

function function_47d9998013bb242f() {
  player = autotests_utility_player::get_player();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player found?", isDefined(player), "scripts/autotests/test_killcycle.gsc", 46);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_fae34d766362e13b = 10;
  var_7261570af9133bf5 = player.health;
  var_63a718d91714219d = autotests::function_e5040106e5cc1c59("Player health > damage to do?", var_7261570af9133bf5, var_fae34d766362e13b, "scripts/autotests/test_killcycle.gsc", 51);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Can DoDamage to player?", player dodamage(var_fae34d766362e13b, player.origin, player), "scripts/autotests/test_killcycle.gsc", 53);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  autotests::function_5a83667c07051e27("Player received damage?", player, ["damage"], 4, "scripts/autotests/test_killcycle.gsc", 55);
  var_63a718d91714219d = autotests::function_e5041006e5cc3d56("Player took at least that damage?", var_7261570af9133bf5 - player.health, var_fae34d766362e13b, "scripts/autotests/test_killcycle.gsc", 57);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  return 0;
}

function function_fb38b86e656b15c9() {
  player = autotests_utility_player::get_player();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player found?", isDefined(player), "scripts/autotests/test_killcycle.gsc", 65);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Can DoDamage MaxHealth + 100 damage to player?", player dodamage(player.maxhealth + 100, player.origin, player), "scripts/autotests/test_killcycle.gsc", 67);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  events = ["damage", "spawned"];
  autotests::function_5a8c557c070f1772("Player took damage and respawned?", player, events, 4, "scripts/autotests/test_killcycle.gsc", 70);
  wait 1;
  return 0;
}

function function_40cf5b26f2959d57() {
  player = autotests_utility_player::get_player();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player found?", isDefined(player), "scripts/autotests/test_killcycle.gsc", 79);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  botdata = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 90);
  bot = namespace_7f6baf0172616aef::function_e4afe0f2cd6331a6(undefined, botdata);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Could spawn bot?", isDefined(bot), "scripts/autotests/test_killcycle.gsc", 85);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  wait 1;
  targetangles = vectortoangles(bot.origin - player.origin - (0, 0, 10));
  player setplayerangles(targetangles);
  setDvar(@ "player_sustainammo", 1);
  var_e0643153a905428 = function_dffcacb9f71c3a75(player, bot);
  bot namespace_7f6baf0172616aef::cleanup();
  setDvar(@ "player_sustainammo", 0);
  return var_e0643153a905428;
}

function function_dffcacb9f71c3a75(player, bot) {
  player startforcedfire();
  res = bot utility::waittill_any_timeout(0.5, "damage");
  player stopforcedfire();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Can damage bot?", res == "damage", "scripts/autotests/test_killcycle.gsc", 109);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Bot alive before shots?", isalive(bot), "scripts/autotests/test_killcycle.gsc", 112);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_dba31f5a9581b182 = 4;
  var_75c0187992204ad5 = 0;

  for(i = 0; i < var_dba31f5a9581b182; i++) {
    player startforcedfire();
    res = bot utility::waittill_any_timeout(0.5, "death");
    player stopforcedfire();

    if(res == "death") {
      var_75c0187992204ad5 = 1;
      break;
    } else {
      targetangles = vectortoangles(bot.origin - player.origin - (0, 0, 30));
      player setplayerangles(targetangles);
    }

    wait 0.5;
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Bot died from shots?", var_75c0187992204ad5, "scripts/autotests/test_killcycle.gsc", 136);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  autotests::function_5a83667c07051e27("Bot respawned within 10s?", bot, ["spawned"], 10, "scripts/autotests/test_killcycle.gsc", 138);
  return 0;
}