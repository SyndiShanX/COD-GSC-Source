/**********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_gametype_koth.gsc
**********************************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\utility;

#namespace test_mp_gametype_koth;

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
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Wait for countdown to finish", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_koth.gsc", 24);
  autotests::function_6bea76bb2060a98a("Wait for countdown to finish");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player Is Alive At Test Start", isalive(player), "scripts/autotests/mp/test_mp_gametype_koth.gsc", 25);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  zone = level.zone;
  var_7056ee263f08389c = utility::callsharedfunc(#"gameobjects_shared", #"hash_c01b9c3b31e617fa", zone);
  autotests::function_4ddb63d6ba60493b("Holding hardpoint increases score");
  var_e0643153a905428 = function_da0c855d83c41fca(player, zone) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Holding hardpoint increases score", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_koth.gsc", 28);
  autotests::function_6bea76bb2060a98a("Holding hardpoint increases score");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Hardpoint zone can be contested");
  var_e0643153a905428 = function_7c2c9b710ec42a6e(player, zone) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Hardpoint zone can be contested", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_koth.gsc", 29);
  autotests::function_6bea76bb2060a98a("Hardpoint zone can be contested");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Hardpoint zone moves throughout match");
  var_e0643153a905428 = function_6423181edcedf768(zone, var_7056ee263f08389c) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Hardpoint zone moves throughout match", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_koth.gsc", 30);
  autotests::function_6bea76bb2060a98a("Hardpoint zone moves throughout match");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return 0;
}

function private function_da0c855d83c41fca(player, zone) {
  zone_origin = utility::callsharedfunc(#"gameobjects_shared", #"hash_c01b9c3b31e617fa", zone);
  player setOrigin(zone_origin);
  var_63a718d91714219d = autotests::function_5a83667c07051e27("Hardpoint zone captured and score started", level, ["update_team_score"], 30, "scripts/autotests/mp/test_mp_gametype_koth.gsc", 41);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_7715dc1e0fe81967 = game["teamScores"][player.team];
  var_c5b6c17ec4144abd = 5;
  wait var_c5b6c17ec4144abd;
  var_40c98f64b0af0cfa = game["teamScores"][player.team];
  var_63a718d91714219d = autotests::function_e5041006e5cc3d56("Score increased while holding hardpoint", var_40c98f64b0af0cfa, var_7715dc1e0fe81967 + var_c5b6c17ec4144abd - 1, "scripts/autotests/mp/test_mp_gametype_koth.gsc", 49);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  return 0;
}

function private function_7c2c9b710ec42a6e(player, zone) {
  zone_origin = utility::callsharedfunc(#"gameobjects_shared", #"hash_c01b9c3b31e617fa", zone);
  var_ffa3bce748a60c64 = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 45);
  bot = namespace_7f6baf0172616aef::function_978126f411fc8a11(player, var_ffa3bce748a60c64);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Spawn opponent bot for contested zone", isDefined(bot), "scripts/autotests/mp/test_mp_gametype_koth.gsc", 60);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  player setOrigin(zone_origin + (12, 0, 0));
  bot setOrigin(zone_origin - (12, 0, 0));
  wait 1;
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Hardpoint zone is contested", utility::callsharedfunc(#"gameobjects_shared", #"hash_97db60d016bf64fa", zone), "scripts/autotests/mp/test_mp_gametype_koth.gsc", 67);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_f4e8fae8f0266d15 = game["teamScores"][player.team];
  wait 5;
  var_21d14aadb6bd3e68 = game["teamScores"][player.team];
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Score does not increase while contested", var_21d14aadb6bd3e68, var_f4e8fae8f0266d15, "scripts/autotests/mp/test_mp_gametype_koth.gsc", 73);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  return 0;
}

function private function_6423181edcedf768(zone, var_7056ee263f08389c) {
  var_4cf89edc1b9ef896 = int(level.firstzoneactivationdelay + level.zoneduration + 30);
  var_4cf89edc1b9ef896 = max(var_4cf89edc1b9ef896, 60);
  elapsed_time = 0;
  check_interval = 1;
  var_8ff68eb96369e49c = 0;

  while(elapsed_time < var_4cf89edc1b9ef896 && !var_8ff68eb96369e49c) {
    if(isDefined(level.zone)) {
      var_f1db3a011f63573d = utility::callsharedfunc(#"gameobjects_shared", #"hash_c01b9c3b31e617fa", level.zone);

      if(var_f1db3a011f63573d != var_7056ee263f08389c) {
        var_8ff68eb96369e49c = 1;
        break;
      }
    }

    wait check_interval;
    elapsed_time += check_interval;
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Hardpoint moved to a different zone", var_8ff68eb96369e49c, "scripts/autotests/mp/test_mp_gametype_koth.gsc", 102);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  return 0;
}