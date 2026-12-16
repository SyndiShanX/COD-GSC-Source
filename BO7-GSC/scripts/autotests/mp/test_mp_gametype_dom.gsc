/*********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_gametype_dom.gsc
*********************************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\utility;

#namespace test_mp_gametype_dom;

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
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Wait for countdown to finish", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_dom.gsc", 24);
  autotests::function_6bea76bb2060a98a("Wait for countdown to finish");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_36ed835262a19e53("Player found", player, "scripts/autotests/mp/test_mp_gametype_dom.gsc", 25);
  objectives = level.objectives;
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("At least 3 objectives found", objectives.size >= 3, "scripts/autotests/mp/test_mp_gametype_dom.gsc", 28);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  foreach(objective in objectives) {
    utility::callsharedfunc(#"gameobjects_shared", #"hash_d7f5cf7eefee4ed7", objective, "none");
  }

  autotests::function_4ddb63d6ba60493b(toupper(player.team) + " capture all objectives");
  var_e0643153a905428 = function_5093c4a3d587e735(player, objectives) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25(toupper(player.team) + " capture all objectives", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_dom.gsc", 35);
  autotests::function_6bea76bb2060a98a(toupper(player.team) + " capture all objectives");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  var_ffa3bce748a60c64 = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 90);
  bot = namespace_7f6baf0172616aef::function_e4afe0f2cd6331a6(undefined, var_ffa3bce748a60c64);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Spawn bot", isDefined(bot), "scripts/autotests/mp/test_mp_gametype_dom.gsc", 39);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_e4dbfc06e59fa0cb("Player and bot on separate teams", player.team, bot.team, "scripts/autotests/mp/test_mp_gametype_dom.gsc", 40);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  autotests::function_4ddb63d6ba60493b("Neutralize all objectives");
  var_e0643153a905428 = function_321df44832a1c168(bot, objectives) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Neutralize all objectives", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_dom.gsc", 42);
  autotests::function_6bea76bb2060a98a("Neutralize all objectives");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b(toupper(bot.team) + " capture all objectives");
  var_e0643153a905428 = function_5093c4a3d587e735(bot, objectives) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25(toupper(bot.team) + " capture all objectives", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_dom.gsc", 44);
  autotests::function_6bea76bb2060a98a(toupper(bot.team) + " capture all objectives");
  autotests::function_fd908a9139754710(var_e0643153a905428);

  foreach(objective in objectives) {
    utility::callsharedfunc(#"gameobjects_shared", #"hash_d7f5cf7eefee4ed7", objective, "none");
  }

  autotests::function_4ddb63d6ba60493b("Contest all objectives");
  var_e0643153a905428 = function_f51d6171aeda4f58(player, bot, objectives) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Contest all objectives", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_dom.gsc", 51);
  autotests::function_6bea76bb2060a98a("Contest all objectives");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return 0;
}

function private function_5093c4a3d587e735(player, objectives) {
  var_1634357e3928adde = ["dom_flag_captured", "capture"];
  player_origin = player.origin;

  foreach(objective_key, objective in objectives) {
    var_8b70d8aedcddc58c = utility::callsharedfunc(#"gameobjects_shared", #"hash_c01b9c3b31e617fa", objective);
    player setOrigin(var_8b70d8aedcddc58c);
    var_63a718d91714219d = autotests::function_5a83667c07051e27(toupper(player.team) + " capture " + objective_key, objective, var_1634357e3928adde, level.flagcapturetime + 0.1, "scripts/autotests/mp/test_mp_gametype_dom.gsc", 66);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }

  player setOrigin(player_origin);
  return 0;
}

function private function_321df44832a1c168(player, objectives) {
  var_1634357e3928adde = ["dom_flag_neutralized", "flag_neutral"];
  player_origin = player.origin;

  foreach(objective_key, objective in objectives) {
    if(!utility::callsharedfunc(#"gameobjects_shared", #"hash_c0f9f3bdd5af6c8", objective)) {
      autotests::function_9b1a7c6c9511053d(objective_key + " does not require neutralization");
      continue;
    }

    var_8b70d8aedcddc58c = utility::callsharedfunc(#"gameobjects_shared", #"hash_c01b9c3b31e617fa", objective);
    player setOrigin(var_8b70d8aedcddc58c);
    var_63a718d91714219d = autotests::function_5a83667c07051e27(toupper(player.team) + " neutralize " + objective_key, objective, var_1634357e3928adde, level.var_e56cac0580f1c92c + 0.1, "scripts/autotests/mp/test_mp_gametype_dom.gsc", 90);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    player setOrigin(player_origin);
  }

  return 0;
}

function private function_f51d6171aeda4f58(var_242f2a39fff032b, var_242f3a39fff055e, objectives) {
  var_63a718d91714219d = autotests::function_e4dbfc06e59fa0cb("Players on separate teams", var_242f2a39fff032b.team, var_242f3a39fff055e.team, "scripts/autotests/mp/test_mp_gametype_dom.gsc", 99);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_1fda08f469111626 = var_242f2a39fff032b.origin;
  var_bee53300808525dd = var_242f3a39fff055e.origin;
  origin_offset = (var_bee53300808525dd - var_1fda08f469111626) * 0.5;

  foreach(objective_key, objective in objectives) {
    var_8b70d8aedcddc58c = utility::callsharedfunc(#"gameobjects_shared", #"hash_c01b9c3b31e617fa", objective);
    var_242f2a39fff032b setOrigin(var_8b70d8aedcddc58c - origin_offset);
    var_242f3a39fff055e setOrigin(var_8b70d8aedcddc58c + origin_offset);
    wait 1;
    var_63a718d91714219d = autotests::function_d84657f448aaeef6(objective_key + " contested", utility::callsharedfunc(#"gameobjects_shared", #"hash_97db60d016bf64fa", objective), "scripts/autotests/mp/test_mp_gametype_dom.gsc", 113);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }

  var_242f2a39fff032b setOrigin(var_1fda08f469111626);
  var_242f3a39fff055e setOrigin(var_bee53300808525dd);
  return 0;
}