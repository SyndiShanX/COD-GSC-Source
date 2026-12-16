/********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_gametype_sd.gsc
********************************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\utility;
#using scripts\mp\menus;

#namespace test_mp_gametype_sd;

function function_f8cc620ed9fd5ad() {
  autotests::function_375124f1db824f72();
  return autotests::function_5c8c87763724c132();
}

function function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();

  if(game["roundsPlayed"] == 0) {
    setDvar(@ "bot_debugdifficulty", "veteran");
    autotests::function_4ddb63d6ba60493b("Wait for countdown to finish");
    var_e0643153a905428 = player autotests_utility::function_45bd3f7c256d2e0e() ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Wait for countdown to finish", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_sd.gsc", 29);
    autotests::function_6bea76bb2060a98a("Wait for countdown to finish");
    autotests::function_fd908a9139754710(var_e0643153a905428);
    autotests::function_4ddb63d6ba60493b("Round" + game["roundsPlayed"] + ": Ensure player is on attackers team");
    var_e0643153a905428 = function_ff766704b29f8998(player) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Round" + game["roundsPlayed"] + ": Ensure player is on attackers team", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_sd.gsc", 30);
    autotests::function_6bea76bb2060a98a("Round" + game["roundsPlayed"] + ": Ensure player is on attackers team");
    autotests::function_fd908a9139754710(var_e0643153a905428);
    autotests::function_4ddb63d6ba60493b("Round" + game["roundsPlayed"] + ": Plant bomb at site A");
    var_e0643153a905428 = function_e8c7b426738485c2(player, "_a") ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Round" + game["roundsPlayed"] + ": Plant bomb at site A", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_sd.gsc", 31);
    autotests::function_6bea76bb2060a98a("Round" + game["roundsPlayed"] + ": Plant bomb at site A");
    autotests::function_fd908a9139754710(var_e0643153a905428);
    autotests::function_4ddb63d6ba60493b("Round" + game["roundsPlayed"] + ": Ensure bomb detonates after timer ends");
    var_e0643153a905428 = function_2c94836be2308bd7(player) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Round" + game["roundsPlayed"] + ": Ensure bomb detonates after timer ends", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_sd.gsc", 32);
    autotests::function_6bea76bb2060a98a("Round" + game["roundsPlayed"] + ": Ensure bomb detonates after timer ends");
    autotests::function_fd908a9139754710(var_e0643153a905428);
  }

  var_9365964eb42b3c9a = gettime() + 15000;

  while(gettime() < var_9365964eb42b3c9a) {
    if(game["roundsPlayed"] > 0) {
      break;
    }

    wait 0.5;
  }

  wait 3;
  autotests::function_4ddb63d6ba60493b("Wait for countdown to finish");
  var_e0643153a905428 = player autotests_utility::function_45bd3f7c256d2e0e() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Wait for countdown to finish", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_sd.gsc", 46);
  autotests::function_6bea76bb2060a98a("Wait for countdown to finish");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Round" + game["roundsPlayed"] + ": Ensure player is on attackers team");
  var_e0643153a905428 = function_ff766704b29f8998(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Round" + game["roundsPlayed"] + ": Ensure player is on attackers team", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_sd.gsc", 47);
  autotests::function_6bea76bb2060a98a("Round" + game["roundsPlayed"] + ": Ensure player is on attackers team");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  var_ffa3bce748a60c64 = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 90);
  var_86a3fb5643adbae9 = namespace_7f6baf0172616aef::function_e4afe0f2cd6331a6(undefined, var_ffa3bce748a60c64);
  wait 0.5;
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Round" + game["roundsPlayed"] + ": Opposing bot exists", isDefined(var_86a3fb5643adbae9), "scripts/autotests/mp/test_mp_gametype_sd.gsc", 51);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  autotests::function_4ddb63d6ba60493b("Round" + game["roundsPlayed"] + ": Plant bomb at site B");
  var_e0643153a905428 = function_e8c7b426738485c2(player, "_b") ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Round" + game["roundsPlayed"] + ": Plant bomb at site B", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_sd.gsc", 52);
  autotests::function_6bea76bb2060a98a("Round" + game["roundsPlayed"] + ": Plant bomb at site B");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Round" + game["roundsPlayed"] + ": Ensure bomb can be defused");
  var_e0643153a905428 = function_a1ddde193225724d(player, var_86a3fb5643adbae9) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Round" + game["roundsPlayed"] + ": Ensure bomb can be defused", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_sd.gsc", 53);
  autotests::function_6bea76bb2060a98a("Round" + game["roundsPlayed"] + ": Ensure bomb can be defused");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return 0;
}

function private function_3d530180a8f1efd3(var_c7e9225c64d1da1c) {
  foreach(site in level.objectives) {
    if(site.objectivekey == var_c7e9225c64d1da1c) {
      return site;
    }
  }
}

function private function_5628548910e4cd92(player, var_4ee403dd380e3e88, var_4a58bae88798104a = undefined) {
  if(isDefined(var_4a58bae88798104a)) {
    var_4ee403dd380e3e88.bombtimer = var_4a58bae88798104a;
  }

  level.sdbomb.safeorigin = level.sdbomb.trigger.origin;
  level.sdbomb.carrier = player;
  level.multibomb = 1;
  wait 0.5;
  level.sdbomb.stalemate = 0;
  var_4ee403dd380e3e88[[var_4ee403dd380e3e88.onuse]](player);
}

function private function_be20fc6e7cb5ac1f(player, var_c7e9225c64d1da1c) {
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Bomb is not already planted before test", !level.bombplanted, "scripts/autotests/mp/test_mp_gametype_sd.gsc", 90);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_4ee403dd380e3e88 = function_3d530180a8f1efd3(var_c7e9225c64d1da1c);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Bomb site exists for provided key", isDefined(var_4ee403dd380e3e88), "scripts/autotests/mp/test_mp_gametype_sd.gsc", 93);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_5628548910e4cd92(player, var_4ee403dd380e3e88, 2);
  wait 1;
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Bomb was planted", level.bombplanted, "scripts/autotests/mp/test_mp_gametype_sd.gsc", 96);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  return 0;
}

function private function_a1ddde193225724d(player, var_86a3fb5643adbae9) {
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Bomb is planted before defuse test", level.bombplanted, "scripts/autotests/mp/test_mp_gametype_sd.gsc", 103);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Opposing bot exists for defuse", isbot(var_86a3fb5643adbae9), "scripts/autotests/mp/test_mp_gametype_sd.gsc", 104);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_d87faea2bfdfad52 = gettime() + 15000;

  while(!isDefined(level.defuseobject) && gettime() < var_d87faea2bfdfad52) {
    wait 0.5;
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Defuse object exists after plant", isDefined(level.defuseobject), "scripts/autotests/mp/test_mp_gametype_sd.gsc", 112);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_a04c73a3c9c847a3 = utility::callsharedfunc(#"gameobjects_shared", #"hash_c01b9c3b31e617fa", level.defuseobject);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Defuse object origin is defined", isDefined(var_a04c73a3c9c847a3), "scripts/autotests/mp/test_mp_gametype_sd.gsc", 115);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_86a3fb5643adbae9 setOrigin(var_a04c73a3c9c847a3 + (0, 0, 10));
  wait 0.5;
  level.defuseobject[[level.defuseobject.onuse]](var_86a3fb5643adbae9);
  var_604862ef33636610 = gettime() + 15000;

  while(!level.bombdefused && gettime() < var_604862ef33636610) {
    wait 0.5;
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Bomb was defused", level.bombdefused, "scripts/autotests/mp/test_mp_gametype_sd.gsc", 128);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  return 0;
}

function private function_2c94836be2308bd7(player) {
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Bomb is planted before detonation wait", level.bombplanted, "scripts/autotests/mp/test_mp_gametype_sd.gsc", 135);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player exists for detonation setup", isDefined(player), "scripts/autotests/mp/test_mp_gametype_sd.gsc", 136);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_ba9db69c2f282579 = game["roundsPlayed"];

  if(isingodmode(player)) {
    namespace_7f6baf0172616aef::function_4fb9df81793a653a(player, 0);
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Defuse object exists for detonation setup", isDefined(level.defuseobject), "scripts/autotests/mp/test_mp_gametype_sd.gsc", 144);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_a9fabced987bb0ad = utility::callsharedfunc(#"gameobjects_shared", #"hash_c01b9c3b31e617fa", level.defuseobject);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Bomb origin is defined for detonation setup", isDefined(var_a9fabced987bb0ad), "scripts/autotests/mp/test_mp_gametype_sd.gsc", 147);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  player setOrigin(var_a9fabced987bb0ad + (0, 0, 10));
  player.health = 1;
  wait 0.5;
  var_4624d34ba86b085a = gettime() + 15000;

  while(level.bombexploded <= 0 && gettime() < var_4624d34ba86b085a) {
    wait 0.5;
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Bomb detonated after timer ended", level.bombexploded > 0, "scripts/autotests/mp/test_mp_gametype_sd.gsc", 159);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Bomb was not defused before detonation", !level.bombdefused, "scripts/autotests/mp/test_mp_gametype_sd.gsc", 160);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_ed1daf2912e58f9e = gettime() + 15000;

  while(isalive(player) && gettime() < var_ed1daf2912e58f9e) {
    wait 0.5;
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player was killed by bomb detonation", !isalive(player), "scripts/autotests/mp/test_mp_gametype_sd.gsc", 168);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_c2f5022f8632f21a = 0;
  var_55e6d9892e04a1d8 = gettime() + 15000;

  while(game["roundsPlayed"] == var_ba9db69c2f282579 && gettime() < var_55e6d9892e04a1d8) {
    if(isalive(player)) {
      var_c2f5022f8632f21a = 1;
      break;
    }

    wait 0.5;
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Next round began after bomb detonation", game["roundsPlayed"] > var_ba9db69c2f282579, "scripts/autotests/mp/test_mp_gametype_sd.gsc", 183);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player does not respawn until the next round begins", !var_c2f5022f8632f21a, "scripts/autotests/mp/test_mp_gametype_sd.gsc", 184);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  return 0;
}

function private function_fc0c11acfcb08ca3(player) {
  if(level.sdbomb.carrier == player) {
    return 0;
  }

  var_ab01caa2b328e36 = gettime() + 15000;

  while(level.sdbomb.carrier != player && gettime() < var_ab01caa2b328e36) {
    wait 0.5;
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player picked up bomb", level.sdbomb.carrier == player, "scripts/autotests/mp/test_mp_gametype_sd.gsc", 203);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  return 0;
}

function private function_e8c7b426738485c2(player, var_c7e9225c64d1da1c) {
  var_db2941f8e6b9a5a6 = gettime() + 15000;

  while(!isDefined(level.sdbomb) && gettime() < var_db2941f8e6b9a5a6) {
    wait 0.5;
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("SD bomb exists", isDefined(level.sdbomb), "scripts/autotests/mp/test_mp_gametype_sd.gsc", 216);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_a9fabced987bb0ad = utility::callsharedfunc(#"gameobjects_shared", #"hash_c01b9c3b31e617fa", level.sdbomb);
  player setOrigin(var_a9fabced987bb0ad + (0, 0, 10));
  wait 0.5;
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player teleported to bomb", distancesquared(player.origin, var_a9fabced987bb0ad) <= 16384, "scripts/autotests/mp/test_mp_gametype_sd.gsc", 223);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  autotests::function_4ddb63d6ba60493b("Ensure bomb can be picked up");
  var_e0643153a905428 = function_fc0c11acfcb08ca3(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Ensure bomb can be picked up", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_sd.gsc", 224);
  autotests::function_6bea76bb2060a98a("Ensure bomb can be picked up");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Ensure bomb can be planted");
  var_e0643153a905428 = function_be20fc6e7cb5ac1f(player, var_c7e9225c64d1da1c) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Ensure bomb can be planted", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_sd.gsc", 225);
  autotests::function_6bea76bb2060a98a("Ensure bomb can be planted");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return 0;
}

function private function_ff766704b29f8998(player) {
  var_173f17e4ddaaf42 = game["attackers"];
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Attackers team is defined", isDefined(var_173f17e4ddaaf42), "scripts/autotests/mp/test_mp_gametype_sd.gsc", 233);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  if(player.team != var_173f17e4ddaaf42) {
    var_38a416db2c610ee4 = -1;

    if(var_173f17e4ddaaf42 == "axis") {
      var_38a416db2c610ee4 = 0;
    } else if(var_173f17e4ddaaf42 == "allies") {
      var_38a416db2c610ee4 = 1;
    }

    var_63a718d91714219d = autotests::function_d84657f448aaeef6("Attackers team can be selected", var_38a416db2c610ee4 >= 0, "scripts/autotests/mp/test_mp_gametype_sd.gsc", 247);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    player menus::handleteamchange("autotest", var_38a416db2c610ee4);
    timeout = gettime() + 15000;

    while(player.team != var_173f17e4ddaaf42 && gettime() < timeout) {
      wait 0.5;
    }
  }

  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Player switched to attackers team", player.team, var_173f17e4ddaaf42, "scripts/autotests/mp/test_mp_gametype_sd.gsc", 257);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_4531b31bb2af0a7b = gettime() + 15000;

  while(!isalive(player) && gettime() < var_4531b31bb2af0a7b) {
    wait 0.5;
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player is alive on attackers team", isalive(player), "scripts/autotests/mp/test_mp_gametype_sd.gsc", 264);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  return 0;
}

function function_d24114f722b07f2d() {
  namespace_7f6baf0172616aef::kick_all_bots();
}