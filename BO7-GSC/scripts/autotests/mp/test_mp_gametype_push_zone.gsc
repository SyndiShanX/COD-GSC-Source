/***************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_gametype_push_zone.gsc
***************************************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\mp\menus;

#namespace test_mp_gametype_push_zone;

function function_f8cc620ed9fd5ad() {
  return autotests::function_5c8c87763724c132();
}

function function_d24114f722b07f2d() {
  namespace_7f6baf0172616aef::kick_all_bots();
}

function function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();
  autotests::function_4ddb63d6ba60493b("Wait for countdown to finish");
  var_e0643153a905428 = player autotests_utility::function_45bd3f7c256d2e0e() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Wait for countdown to finish", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_push_zone.gsc", 36);
  autotests::function_6bea76bb2060a98a("Wait for countdown to finish");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player Is Alive At Test Start", isalive(player), "scripts/autotests/mp/test_mp_gametype_push_zone.gsc", 37);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  autotests::function_4ddb63d6ba60493b("Ensure player is on attackers team");
  var_e0643153a905428 = function_ff766704b29f8998(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Ensure player is on attackers team", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_push_zone.gsc", 38);
  autotests::function_6bea76bb2060a98a("Ensure player is on attackers team");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  wait 2;
  autotests::function_4ddb63d6ba60493b("Capture zone awards points");
  var_e0643153a905428 = function_d42297ba1d50e169(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Capture zone awards points", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_push_zone.gsc", 41);
  autotests::function_6bea76bb2060a98a("Capture zone awards points");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  wait 2;
  autotests::function_4ddb63d6ba60493b("Capture zone can be contested by player");
  var_e0643153a905428 = function_efa2b89efe3b028b(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Capture zone can be contested by player", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_push_zone.gsc", 43);
  autotests::function_6bea76bb2060a98a("Capture zone can be contested by player");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return 0;
}

function private function_fe148c8b53c02e88() {
  var_196331d94d09fda1 = gettime() + 10000;

  while(!isDefined(level.var_c6874d24df99e4c8) && gettime() < var_196331d94d09fda1) {
    waitframe();
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Push zone vehicle exists", isDefined(level.var_c6874d24df99e4c8), "scripts/autotests/mp/test_mp_gametype_push_zone.gsc", 56);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  return 0;
}

function private function_fd78b6f458632853(player) {
  var_4531b31bb2af0a7b = gettime() + 15000;

  while(!isalive(player) && gettime() < var_4531b31bb2af0a7b) {
    waitframe();
  }

  return false;
}

function private function_ff766704b29f8998(player) {
  var_173f17e4ddaaf42 = game["attackers"];
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Attackers team is defined", isDefined(var_173f17e4ddaaf42), "scripts/autotests/mp/test_mp_gametype_push_zone.gsc", 76);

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

    var_63a718d91714219d = autotests::function_d84657f448aaeef6("Attackers team can be selected", var_38a416db2c610ee4 >= 0, "scripts/autotests/mp/test_mp_gametype_push_zone.gsc", 90);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    player menus::handleteamchange("autotest", var_38a416db2c610ee4);
    timeout = gettime() + 15000;

    while(player.team != var_173f17e4ddaaf42 && gettime() < timeout) {
      waitframe();
    }
  }

  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Player switched to attackers team", player.team, var_173f17e4ddaaf42, "scripts/autotests/mp/test_mp_gametype_push_zone.gsc", 100);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_fd78b6f458632853(player);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player is alive on attackers team", isalive(player), "scripts/autotests/mp/test_mp_gametype_push_zone.gsc", 103);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  return 0;
}

function private function_d42297ba1d50e169(player) {
  function_fe148c8b53c02e88();
  var_7715dc1e0fe81967 = player.score;
  var_808e335762d0eb9 = player.streakpoints;
  var_ad66de543062a7fe = level.var_c6874d24df99e4c8.origin;
  var_ae22123343e6f0fb = 0;
  var_7d34f4eb50bc7aa = gettime() + 30000;
  var_ed27eb7ddbbb67ef = 0;

  while(gettime() < var_7d34f4eb50bc7aa) {
    if(!isalive(player)) {
      waitframe();
      continue;
    }

    player setOrigin(level.var_c6874d24df99e4c8.origin);

    if(level.var_6fee3c1d43ed86ad == 4 || level.var_6fee3c1d43ed86ad == 5) {
      var_ed27eb7ddbbb67ef = 1;
      break;
    }

    waitframe();
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("UGV reached destination", var_ed27eb7ddbbb67ef, "scripts/autotests/mp/test_mp_gametype_push_zone.gsc", 137);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  wait 2;
  var_16c3d4d2535d8d2 = 0;
  var_1c8175b01cca4a0a = gettime() + 60000;

  while(gettime() < var_1c8175b01cca4a0a) {
    if(!isalive(player)) {
      waitframe();
      continue;
    }

    player setOrigin(level.var_c6874d24df99e4c8.origin);

    if(level.var_c6874d24df99e4c8.origin != var_ad66de543062a7fe) {
      var_ae22123343e6f0fb = 1;
    }

    if(player.score > var_7715dc1e0fe81967 || player.streakpoints > var_808e335762d0eb9) {
      var_16c3d4d2535d8d2 = 1;
      break;
    }

    waitframe();
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player earned points from zone capture", var_16c3d4d2535d8d2, "scripts/autotests/mp/test_mp_gametype_push_zone.gsc", 164);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Capture zone moved during match", var_ae22123343e6f0fb, "scripts/autotests/mp/test_mp_gametype_push_zone.gsc", 165);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  return 0;
}

function private function_efa2b89efe3b028b(player) {
  function_fe148c8b53c02e88();
  spawn_data = namespace_7f6baf0172616aef::function_eff1eda5936d8d57(level.var_c6874d24df99e4c8.origin, (0, 0, 0));
  var_d9084239cc1ec7f0 = namespace_7f6baf0172616aef::function_978126f411fc8a11(player, spawn_data);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Enemy bot spawned", isDefined(var_d9084239cc1ec7f0), "scripts/autotests/mp/test_mp_gametype_push_zone.gsc", 176);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Enemy bot is alive", isalive(var_d9084239cc1ec7f0), "scripts/autotests/mp/test_mp_gametype_push_zone.gsc", 177);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  wait 2;
  var_d353d2bebdab862f = gettime() + 15000;
  contested = 0;

  while(gettime() < var_d353d2bebdab862f) {
    if(!isalive(player) || !isalive(var_d9084239cc1ec7f0)) {
      waitframe();
      continue;
    }

    player setOrigin(level.var_c6874d24df99e4c8.origin);
    namespace_7f6baf0172616aef::function_5bea876d213d7313(var_d9084239cc1ec7f0, level.var_c6874d24df99e4c8.origin, (0, 0, 0));

    if(level.var_6fee3c1d43ed86ad == 0 || level.var_6fee3c1d43ed86ad == 6) {
      contested = 1;
      break;
    }

    waitframe();
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Capture zone is contested by player", contested, "scripts/autotests/mp/test_mp_gametype_push_zone.gsc", 202);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  return 0;
}