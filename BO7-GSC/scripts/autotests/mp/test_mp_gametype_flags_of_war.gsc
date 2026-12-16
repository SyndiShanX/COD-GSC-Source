/******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_gametype_flags_of_war.gsc
******************************************************************/

#using script_382bf8d77c4fd348;
#using script_3af635ec59e4f533;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\utility;

#namespace test_mp_gametype_flags_of_war;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_gametype_flags_of_war.gsc", #"test", &function_749fab9fb8e11de7, &function_f8cc620ed9fd5ad, &function_d24114f722b07f2d);
}

function function_f8cc620ed9fd5ad() {
  return autotests::function_5c8c87763724c132();
}

function function_d24114f722b07f2d() {
  wait 0.5;
  namespace_7f6baf0172616aef::kick_all_bots();
}

function function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();
  autotests::function_4ddb63d6ba60493b("Wait for countdown to finish");
  var_e0643153a905428 = player autotests_utility::function_45bd3f7c256d2e0e() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Wait for countdown to finish", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_flags_of_war.gsc", 36);
  autotests::function_6bea76bb2060a98a("Wait for countdown to finish");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Initialize Flags Of War flags");
  var_e0643153a905428 = function_54fd224b9dd95782() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Initialize Flags Of War flags", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_flags_of_war.gsc", 37);
  autotests::function_6bea76bb2060a98a("Initialize Flags Of War flags");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player Is Alive At Test Start?", isalive(player), "scripts/autotests/mp/test_mp_gametype_flags_of_war.gsc", 38);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_ffa3bce748a60c64 = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 90);
  var_9a2d3729de1f4049 = namespace_7f6baf0172616aef::function_978126f411fc8a11(player, var_ffa3bce748a60c64);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Spawned opponent bot", isDefined(var_9a2d3729de1f4049), "scripts/autotests/mp/test_mp_gametype_flags_of_war.gsc", 41);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_e4dbfc06e59fa0cb("Opponent bot is on different team", var_9a2d3729de1f4049.team, player.team, "scripts/autotests/mp/test_mp_gametype_flags_of_war.gsc", 42);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  autotests::function_4ddb63d6ba60493b("Player can capture an active flag");
  var_e0643153a905428 = function_933be5cb16baf275(player, "none") ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Player can capture an active flag", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_flags_of_war.gsc", 43);
  autotests::function_6bea76bb2060a98a("Player can capture an active flag");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Player can capture enemy flags");
  var_e0643153a905428 = function_933be5cb16baf275(player, var_9a2d3729de1f4049.team) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Player can capture enemy flags", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_flags_of_war.gsc", 44);
  autotests::function_6bea76bb2060a98a("Player can capture enemy flags");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Flags can be contested");
  var_e0643153a905428 = function_682db1e4f435fa0b(player, var_9a2d3729de1f4049) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Flags can be contested", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_flags_of_war.gsc", 45);
  autotests::function_6bea76bb2060a98a("Flags can be contested");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return 0;
}

function private function_933be5cb16baf275(player, var_477c7069e805f12a) {
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("At least one active flag exists", isDefined(level.var_d1f18637152cf020) && level.var_d1f18637152cf020.size > 0, "scripts/autotests/mp/test_mp_gametype_flags_of_war.gsc", 52);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  objective = level.var_d1f18637152cf020[0];
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Active flag objective is defined", isDefined(objective), "scripts/autotests/mp/test_mp_gametype_flags_of_war.gsc", 55);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Active flag trigger is defined", isDefined(objective.trigger), "scripts/autotests/mp/test_mp_gametype_flags_of_war.gsc", 56);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_d394d64ab887157a(objective, var_477c7069e805f12a);
  starttime = gettime();

  while(!(function_2c29416ffad3575e(objective) == var_477c7069e805f12a)) {
    waitframe();

    if(gettime() - starttime > 3000) {
      autotests::function_d84657f448aaeef6("Failed to set active FoW flag ownership before capture test.", 0, "scripts/autotests/mp/test_mp_gametype_flags_of_war.gsc", 59);
      return;
    }
  }

  var_8b70d8aedcddc58c = objective.trigger.origin;
  player setOrigin(var_8b70d8aedcddc58c);
  waitframe();
  var_3117275d24260815 = function_38e4a7bb8234058(objective);
  starttime = gettime();

  while(!(function_2c29416ffad3575e(objective) == player.team)) {
    waitframe();

    if(gettime() - starttime > var_3117275d24260815) {
      autotests::function_d84657f448aaeef6("Failed to capture flag from " + var_477c7069e805f12a + " ownership.", 0, "scripts/autotests/mp/test_mp_gametype_flags_of_war.gsc", 65);
      return;
    }
  }

  return 0;
}

function private function_682db1e4f435fa0b(player, var_9a2d3729de1f4049) {
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("At least one active flag exists", isDefined(level.var_d1f18637152cf020) && level.var_d1f18637152cf020.size > 0, "scripts/autotests/mp/test_mp_gametype_flags_of_war.gsc", 72);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  objective = level.var_d1f18637152cf020[0];
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Active flag objective is defined", isDefined(objective), "scripts/autotests/mp/test_mp_gametype_flags_of_war.gsc", 75);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Active flag trigger is defined", isDefined(objective.trigger), "scripts/autotests/mp/test_mp_gametype_flags_of_war.gsc", 76);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_d394d64ab887157a(objective, player.team);
  starttime = gettime();

  while(!(function_2c29416ffad3575e(objective) == player.team)) {
    waitframe();

    if(gettime() - starttime > 3000) {
      autotests::function_d84657f448aaeef6("Failed to set active FoW flag to player team ownership.", 0, "scripts/autotests/mp/test_mp_gametype_flags_of_war.gsc", 80);
      return;
    }
  }

  var_8b70d8aedcddc58c = objective.trigger.origin;
  player setOrigin(var_8b70d8aedcddc58c);
  wait 2;
  var_27e5b6a5e4731b26 = function_2c29416ffad3575e(objective);
  var_9a2d3729de1f4049 setOrigin(var_8b70d8aedcddc58c);
  wait 2;
  var_1139ee85174f9153 = function_2c29416ffad3575e(objective);
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Flag ownership unchanged while contested", var_27e5b6a5e4731b26, var_1139ee85174f9153, "scripts/autotests/mp/test_mp_gametype_flags_of_war.gsc", 91);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_e25cda8e3e4d4c9a = var_8b70d8aedcddc58c + (500, 0, 0);
  player setOrigin(var_e25cda8e3e4d4c9a);
  var_3117275d24260815 = function_38e4a7bb8234058(objective);
  starttime = gettime();

  while(!(function_2c29416ffad3575e(objective) == var_9a2d3729de1f4049.team)) {
    waitframe();

    if(gettime() - starttime > var_3117275d24260815) {
      autotests::function_d84657f448aaeef6("Bot did not capture objective after player left the zone.", 0, "scripts/autotests/mp/test_mp_gametype_flags_of_war.gsc", 98);
      return;
    }
  }

  var_9a2d3729de1f4049 setOrigin(var_8b70d8aedcddc58c + (200, 0, 0));
  wait 2;
  return 0;
}

function private function_2c29416ffad3575e(objective) {
  return namespace_277c922f0d0dc523::function_52e09358f9555a79(objective);
}

function private function_d394d64ab887157a(objective, team_name) {
  utility::callsharedfunc(#"gameobjects_shared", #"hash_d7f5cf7eefee4ed7", objective, team_name);
}

function private function_38e4a7bb8234058(objective) {
  var_51dbc2bf5f6fe862 = gameobjects_shared::function_e858bc2478d0444(objective) ?? 15;
  return int((var_51dbc2bf5f6fe862 + 15) * 1000);
}

function private function_54fd224b9dd95782() {
  starttime = gettime();

  while(!(isDefined(level.var_363569ae126b881f) && level.var_363569ae126b881f > 0)) {
    waitframe();

    if(gettime() - starttime > 10000) {
      autotests::function_d84657f448aaeef6("flags_of_war::init_flags did not set level.total_flag_count.", 0, "scripts/autotests/mp/test_mp_gametype_flags_of_war.gsc", 125);
      return;
    }
  }

  starttime = gettime();

  while(!(isDefined(level.objectives) && level.objectives.size == level.var_363569ae126b881f)) {
    waitframe();

    if(gettime() - starttime > 10000) {
      autotests::function_d84657f448aaeef6("flags_of_war objectives were not initialized to expected count.", 0, "scripts/autotests/mp/test_mp_gametype_flags_of_war.gsc", 126);
      return;
    }
  }

  if(isDefined(level.var_2b94d3ca68953845) && level.var_2b94d3ca68953845 >= 0) {
    var_63a718d91714219d = autotests::function_d84657f448aaeef6("Middle flag index is valid", level.var_2b94d3ca68953845 < level.var_363569ae126b881f, "scripts/autotests/mp/test_mp_gametype_flags_of_war.gsc", 130);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }

  return 0;
}