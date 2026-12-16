/***********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_gametype_arena.gsc
***********************************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\utility;

#namespace test_mp_gametype_arena;

function function_f8cc620ed9fd5ad() {
  return autotests::function_5c8c87763724c132();
}

function function_d24114f722b07f2d() {
  setDvar(@ "player_sustainammo", 0);
  namespace_7f6baf0172616aef::kick_all_bots();
}

function function_749fab9fb8e11de7() {
  level.arena.var_ad0ecf056113d968 = 1;
  level.allowlatecomers = 1;
  level.skipondeadevent = 1;
  player = autotests_utility_player::get_player();
  autotests::function_4ddb63d6ba60493b("Wait for countdown to finish");
  var_e0643153a905428 = player autotests_utility::function_45bd3f7c256d2e0e() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Wait for countdown to finish", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_arena.gsc", 30);
  autotests::function_6bea76bb2060a98a("Wait for countdown to finish");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player found", isDefined(player), "scripts/autotests/mp/test_mp_gametype_arena.gsc", 31);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_4b587afd3fa23eb7 = utility::callsharedfunc(#"team_utility", #"getenemyplayers", player.team, 1);

  while(var_4b587afd3fa23eb7.size < 3) {
    bot = namespace_7f6baf0172616aef::function_e4afe0f2cd6331a6();
    var_63a718d91714219d = autotests::function_36ed835262a19e53("Only " + var_4b587afd3fa23eb7.size + " out of 3 players found on enemy team. Spawning bot...", bot, "scripts/autotests/mp/test_mp_gametype_arena.gsc", 39);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    var_63a718d91714219d = autotests::function_e4dbfc06e59fa0cb("Bot is on different team as player", player.team, bot.team, "scripts/autotests/mp/test_mp_gametype_arena.gsc", 40);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    var_4b587afd3fa23eb7[var_4b587afd3fa23eb7.size] = bot;
  }

  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("3 players found on enemy team", var_4b587afd3fa23eb7.size, 3, "scripts/autotests/mp/test_mp_gametype_arena.gsc", 45);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  wait 1;
  level.skipondeadevent = 0;
  autotests::function_4ddb63d6ba60493b("Test team health");
  var_e0643153a905428 = function_c183323f5b660b91(player, var_4b587afd3fa23eb7) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test team health", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_arena.gsc", 51);
  autotests::function_6bea76bb2060a98a("Test team health");
  autotests::function_fd908a9139754710(var_e0643153a905428);

  switch (level.objmodifier) {
    case 0:
      autotests::function_4ddb63d6ba60493b("Test capturing OT flag");
      var_e0643153a905428 = function_1b0fb259a5088d71(player) ?? 0;
      var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test capturing OT flag", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_arena.gsc", 56);
      autotests::function_6bea76bb2060a98a("Test capturing OT flag");
      autotests::function_fd908a9139754710(var_e0643153a905428);
      break;
    case 1:
      autotests::function_4ddb63d6ba60493b("Test capturing endzone flag");
      var_e0643153a905428 = function_aaac2e9e6ddaf97(player) ?? 0;
      var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test capturing endzone flag", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_arena.gsc", 60);
      autotests::function_6bea76bb2060a98a("Test capturing endzone flag");
      autotests::function_fd908a9139754710(var_e0643153a905428);
      autotests::function_4ddb63d6ba60493b("Test capturing OT flag");
      var_e0643153a905428 = function_1b0fb259a5088d71(player) ?? 0;
      var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test capturing OT flag", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_arena.gsc", 61);
      autotests::function_6bea76bb2060a98a("Test capturing OT flag");
      autotests::function_fd908a9139754710(var_e0643153a905428);
      break;
    case 2:
      autotests::function_4ddb63d6ba60493b("Test taking carry flag");
      var_e0643153a905428 = function_b991924ee8716f4e(player) ?? 0;
      var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test taking carry flag", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype_arena.gsc", 65);
      autotests::function_6bea76bb2060a98a("Test taking carry flag");
      autotests::function_fd908a9139754710(var_e0643153a905428);
      break;
  }

  level.arena.var_ad0ecf056113d968 = undefined;
  level.allowlatecomers = 0;
  level.skipondeadevent = 0;
  return 0;
}

function private function_1b0fb259a5088d71(player) {
  var_1634357e3928adde = ["arena_overtime_flag_captured", "capture"];
  utility::callsharedfunc(#"arena", #"hash_a2c6c6b047059003");
  player_origin = player.origin;
  var_8b70d8aedcddc58c = utility::callsharedfunc(#"gameobjects_shared", #"hash_c01b9c3b31e617fa", level.arenaflag);
  player setOrigin(var_8b70d8aedcddc58c);
  var_63a718d91714219d = autotests::function_5a83667c07051e27("OT flag captured", level.arenaflag, var_1634357e3928adde, level.flagcapturetime + 0.1, "scripts/autotests/mp/test_mp_gametype_arena.gsc", 86);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  player setOrigin(player_origin);
  utility::callsharedfunc(#"gameobjects_shared", #"hash_d7f5cf7eefee4ed7", level.arenaflag, "none");
  utility::callsharedfunc(#"arena", #"hash_4b2010a7914e3680");
  return 0;
}

function private function_aaac2e9e6ddaf97(player) {
  var_1634357e3928adde = ["arena_endzone_flag_captured", "capture"];
  other_team = player.team == "allies" ? "axis" : "allies";
  var_82ab594115ce32f8 = level.arena.var_859c7edc60a65ef4[other_team];
  player_origin = player.origin;
  var_8b70d8aedcddc58c = utility::callsharedfunc(#"gameobjects_shared", #"hash_c01b9c3b31e617fa", var_82ab594115ce32f8);
  player setOrigin(var_8b70d8aedcddc58c);
  var_63a718d91714219d = autotests::function_5a83667c07051e27("End zone flag captured", var_82ab594115ce32f8, var_1634357e3928adde, level.flagcapturetime + 0.1, "scripts/autotests/mp/test_mp_gametype_arena.gsc", 106);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  player setOrigin(player_origin);
  utility::callsharedfunc(#"gameobjects_shared", #"hash_d7f5cf7eefee4ed7", var_82ab594115ce32f8, other_team);
  return 0;
}

function private function_b991924ee8716f4e(player) {
  var_4e767252cff1a1bb = ["arena_carry_flag_picked_up", "picked_up"];
  var_bbc0673c44193b96 = ["arena_carry_flag_hold_time_elapsed", "hold_timer_elapsed"];
  var_c500153b2df6588c = ["arena_carry_flag_dropped", "dropped"];
  var_432a185e9962e083 = ["arena_carry_flag_returned_home", "reset_done"];
  var_700bbdcd41a29938 = level.arena.carryflag;
  player_origin = player.origin;
  var_8b70d8aedcddc58c = utility::callsharedfunc(#"gameobjects_shared", #"hash_c01b9c3b31e617fa", var_700bbdcd41a29938);
  player setOrigin(var_8b70d8aedcddc58c);
  var_63a718d91714219d = autotests::function_5a83667c07051e27("Carry flag picked up", var_700bbdcd41a29938, var_4e767252cff1a1bb, 0.1, "scripts/autotests/mp/test_mp_gametype_arena.gsc", 127);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_5a83667c07051e27("Carry flag hold timer elapsed", var_700bbdcd41a29938, var_bbc0673c44193b96, level.flagholdtimer + 0.1, "scripts/autotests/mp/test_mp_gametype_arena.gsc", 128);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  player setOrigin(player_origin + (120, 0, 0));
  wait 1;
  utility::callsharedfunc(#"gameobjects_shared", #"hash_637104255b0d73c9", var_700bbdcd41a29938);
  var_63a718d91714219d = autotests::function_5a83667c07051e27("Carry flag dropped", var_700bbdcd41a29938, var_c500153b2df6588c, 0.1, "scripts/autotests/mp/test_mp_gametype_arena.gsc", 134);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  wait 1;
  var_b61854ebb063bb66 = utility::callsharedfunc(#"gameobjects_shared", #"hash_b20564599f08f013", var_700bbdcd41a29938);
  player setOrigin(player_origin);
  var_63a718d91714219d = autotests::function_5a83667c07051e27("Carry flag returned home", var_700bbdcd41a29938, var_432a185e9962e083, var_b61854ebb063bb66 + 0.1, "scripts/autotests/mp/test_mp_gametype_arena.gsc", 141);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  return 0;
}

function private function_c183323f5b660b91(player, var_4b587afd3fa23eb7) {
  var_32ca0645bd36c85a = spawnStruct();
  var_32ca0645bd36c85a.var_4bdb377727b3e095 = 0;
  var_32ca0645bd36c85a.var_6a18cc0a7b745709 = 0;
  thread function_9ff112e16e57dd78(var_32ca0645bd36c85a, var_4b587afd3fa23eb7[0].team);
  setDvar(@ "player_sustainammo", 1);
  player_forward = anglesToForward(player getplayerangles());
  var_1a3fb483ddd3a48b = player.origin + (0, 30, 30) + player_forward * 90;
  var_565979cbec04e4e6 = 0;

  foreach(index, var_cda59cc8b5ebd6c2 in var_4b587afd3fa23eb7) {
    if(!var_565979cbec04e4e6 || index != var_4b587afd3fa23eb7.size - 1) {
      var_e8a8bd3b229fd119 = var_cda59cc8b5ebd6c2.origin;
      var_cda59cc8b5ebd6c2 setOrigin(var_1a3fb483ddd3a48b);
      wait 1;
      target_angles = vectortoangles(var_cda59cc8b5ebd6c2.origin - player.origin - (0, 0, 10));
      player setplayerangles(target_angles);
      player startforcedfire();
      var_4bdb377727b3e095 = var_cda59cc8b5ebd6c2 utility::waittill_any_timeout(0.1, "damage", "death");
      player stopforcedfire();
      var_cda59cc8b5ebd6c2 setOrigin(var_e8a8bd3b229fd119);
      var_63a718d91714219d = autotests::function_d84657f448aaeef6("Enemy player damaged", var_4bdb377727b3e095 == "damage" || var_4bdb377727b3e095 == "death", "scripts/autotests/mp/test_mp_gametype_arena.gsc", 178);

      if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
        if(autotests::function_561cb32cd7469145()) {
          return;
        }

        autotests::function_fd908a9139754710(var_63a718d91714219d);
      }

      var_565979cbec04e4e6 |= var_4bdb377727b3e095 == "death";
    }

    var_32ca0645bd36c85a.var_4bdb377727b3e095 += var_cda59cc8b5ebd6c2.health;
    waitframe();
  }

  setDvar(@ "player_sustainammo", 0);
  level notify(#"hash_f2bd390bbb440f1c");
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Team health correctly updated", var_32ca0645bd36c85a.var_4bdb377727b3e095, var_32ca0645bd36c85a.var_6a18cc0a7b745709, "scripts/autotests/mp/test_mp_gametype_arena.gsc", 191);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  return 0;
}

function private function_9ff112e16e57dd78(var_32ca0645bd36c85a, team_name) {
  self notify(#"hash_ef0a43d7411457e6");
  self endon(#"hash_ef0a43d7411457e6");
  level endon(#"test_finished");
  level endon(#"hash_f2bd390bbb440f1c");

  while(true) {
    result = function_5788830cf9762ec7();

    if(result.team_name == team_name) {
      var_32ca0645bd36c85a.var_6a18cc0a7b745709 = result.health;
    }
  }
}

function private function_5788830cf9762ec7() {
  level endon(#"test_finished");
  level waittill(#"hash_38603932c3d6f61b", team_name, health);
  return {
    #health: health, #team_name: team_name
  };
}