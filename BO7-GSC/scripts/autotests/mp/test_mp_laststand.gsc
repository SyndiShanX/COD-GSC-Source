/******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_laststand.gsc
******************************************************/

#using script_117af1647d87ca8e;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\utility;
#using scripts\mp\laststand;

#namespace test_mp_laststand;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_laststand.gsc", #"test", &function_749fab9fb8e11de7, &setup, &cleanup);
}

function function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();
  autotests::function_4ddb63d6ba60493b("Prematch completed");
  var_e0643153a905428 = player autotests_utility::function_45bd3f7c256d2e0e() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Prematch completed", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_laststand.gsc", 23);
  autotests::function_6bea76bb2060a98a("Prematch completed");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Revive succeeds");
  var_e0643153a905428 = function_53b3abd8282ce302() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Revive succeeds", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_laststand.gsc", 25);
  autotests::function_6bea76bb2060a98a("Revive succeeds");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_496b28807603980a();
  wait 0.5;
  autotests::function_4ddb63d6ba60493b("Early-Out revive then retry succeeds");
  var_e0643153a905428 = function_ecfca44597dab13c() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Early-Out revive then retry succeeds", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_laststand.gsc", 30);
  autotests::function_6bea76bb2060a98a("Early-Out revive then retry succeeds");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_a2278f15588492e4();
  wait 0.5;
  autotests::function_4ddb63d6ba60493b("Player is finished from laststand");
  var_e0643153a905428 = function_ea3f57b67028530() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Player is finished from laststand", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_laststand.gsc", 35);
  autotests::function_6bea76bb2060a98a("Player is finished from laststand");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_a18ca98060203798();
  wait 0.5;
  autotests::function_4ddb63d6ba60493b("Revive stops when revivee is finished");
  var_e0643153a905428 = function_2296b3edae3f1490() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Revive stops when revivee is finished", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_laststand.gsc", 40);
  autotests::function_6bea76bb2060a98a("Revive stops when revivee is finished");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_7ed33c1e6d50a1c8();
  wait 0.5;
  autotests::function_4ddb63d6ba60493b("Revive stops when reviver is downed");
  var_e0643153a905428 = function_78d48d8fbd6f6234() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Revive stops when reviver is downed", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_laststand.gsc", 45);
  autotests::function_6bea76bb2060a98a("Revive stops when reviver is downed");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_cab3ac0662aac4cc();
  wait 0.5;
  autotests::function_4ddb63d6ba60493b("Revivee is finished when reviver is killed as last alive player");
  var_e0643153a905428 = function_8c33364be438efca() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Revivee is finished when reviver is killed as last alive player", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_laststand.gsc", 50);
  autotests::function_6bea76bb2060a98a("Revivee is finished when reviver is killed as last alive player");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_11b4e06675c76f92();
  wait 0.5;
  autotests::function_4ddb63d6ba60493b("Self-revive succeeds");
  var_e0643153a905428 = function_ba6ce13f8c2bdfb0() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Self-revive succeeds", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_laststand.gsc", 55);
  autotests::function_6bea76bb2060a98a("Self-revive succeeds");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_7a51eea414876748();
  wait 0.5;
  autotests::function_4ddb63d6ba60493b("Self-revive stops then retry succeeds");
  var_e0643153a905428 = function_d6a094843db7f516() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Self-revive stops then retry succeeds", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_laststand.gsc", 60);
  autotests::function_6bea76bb2060a98a("Self-revive stops then retry succeeds");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_48f0ed5147ea0e4e();
  wait 0.5;
  autotests::function_4ddb63d6ba60493b("Self-revive stops then player completes revive");
  var_e0643153a905428 = function_e3b04914e67314a1() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Self-revive stops then player completes revive", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_laststand.gsc", 65);
  autotests::function_6bea76bb2060a98a("Self-revive stops then player completes revive");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_58d7e96368f88d29();
  return false;
}

function private setup() {
  autotests::function_5c8c87763724c132();
  autotests_utility::setup();
  player = autotests_utility_player::get_player();
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Player found?", player, "scripts/autotests/mp/test_mp_laststand.gsc", 80);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  player function_ffb0711adb6d8d0d();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player is autopiloted?", isautopilot(player), "scripts/autotests/mp/test_mp_laststand.gsc", 84);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  player function_3a7598d6982eb648(1);
  player notify(#"bot_suspended");
  function_b5d714e02b35e15e();
  autotests::function_236bde2f214dc486(@ "hash_307fc239dc43be41", 1);
  return 1;
}

function private function_b5d714e02b35e15e() {
  player = autotests_utility_player::get_player();
  botdata = namespace_7f6baf0172616aef::function_eff1eda5936d8d57(level.autotests.var_2d8db9854390eecd.standbyposition, (0, 0, 0));
  enemybot = namespace_7f6baf0172616aef::function_978126f411fc8a11(player, botdata);
  var_58d5e298fe16ee47 = namespace_7f6baf0172616aef::function_978126f411fc8a11(player, botdata);
  friendlybot = namespace_7f6baf0172616aef::function_e4afe0f2cd6331a6(player.team, botdata);
  var_7d026d94418c48fc = namespace_7f6baf0172616aef::function_e4afe0f2cd6331a6(player.team, botdata);
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Enemy bot spawned?", enemybot, "scripts/autotests/mp/test_mp_laststand.gsc", 111);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_36ed835262a19e53("Enemy bot 2 spawned?", var_58d5e298fe16ee47, "scripts/autotests/mp/test_mp_laststand.gsc", 112);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_36ed835262a19e53("Friendly bot spawned?", friendlybot, "scripts/autotests/mp/test_mp_laststand.gsc", 113);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_36ed835262a19e53("Friendly bot 2 spawned?", var_7d026d94418c48fc, "scripts/autotests/mp/test_mp_laststand.gsc", 114);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  level.autotests.var_2d8db9854390eecd.enemybot = enemybot;
  level.autotests.var_2d8db9854390eecd.var_58d5e298fe16ee47 = var_58d5e298fe16ee47;
  level.autotests.var_2d8db9854390eecd.friendlybot = friendlybot;
  level.autotests.var_2d8db9854390eecd.var_7d026d94418c48fc = var_7d026d94418c48fc;
}

function private cleanup() {
  namespace_7f6baf0172616aef::kick_all_bots();
  autotests_utility::cleanup();
  player = autotests_utility_player::get_player();
  player laststand::function_39844c1e879cc048(0);
  player playerexitautopilotmode();
}

function private function_53b3abd8282ce302() {
  killer = level.autotests.var_2d8db9854390eecd.enemybot;
  revivee = level.autotests.var_2d8db9854390eecd.friendlybot;
  reviver = autotests_utility_player::get_player();
  lookdir = anglesToForward(reviver.angles);
  var_e3b94ad935877101 = level.autotests.var_2d8db9854390eecd.testposition + lookdir * 55;
  revivee setOrigin(var_e3b94ad935877101);
  revivee.health = revivee.maxhealth;
  reviver setOrigin(level.autotests.var_2d8db9854390eecd.testposition);
  reviver setplayerangles((30, reviver.angles[1], reviver.angles[2]));
  autotests_utility_player::function_988b6029b82767d5(killer, revivee, 0);
  wait 0.5;
  thread function_4037520416c9f035(reviver);
  msg = revivee utility::waittill_any_timeout(2, "revive_start");
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Revive started? ", msg, "revive_start", "scripts/autotests/mp/test_mp_laststand.gsc", 153);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_5523d506d0e52cf6 = function_d1924c942b5866c2();
  var_76e2bf7bf762eb71 = revivee utility::waittill_any_timeout(var_5523d506d0e52cf6, "last_stand_exit");
  return var_76e2bf7bf762eb71 == "last_stand_exit" ? 0 : 1;
}

function private function_4037520416c9f035(reviver) {
  self notify(#"hash_7af28dfc109afdab");
  self endon(#"hash_7af28dfc109afdab");
  level endon(#"hash_25d3074aa8a80d9b");
  level endon(#"hash_21ce353851c4c4d6");

  while(true) {
    reviver botpressbutton("use");
    waitframe();
  }
}

function private function_d1924c942b5866c2() {
  return level.laststandrevivetimer + 0.1;
}

function private function_496b28807603980a() {
  reviver = autotests_utility_player::get_player();
  reviver setplayerangles((0, reviver.angles[1], reviver.angles[2]));
  level notify(#"hash_21ce353851c4c4d6");
}

function private function_ecfca44597dab13c() {
  killer = level.autotests.var_2d8db9854390eecd.enemybot;
  revivee = level.autotests.var_2d8db9854390eecd.friendlybot;
  reviver = autotests_utility_player::get_player();
  lookdir = anglesToForward(reviver.angles);
  var_e3b94ad935877101 = level.autotests.var_2d8db9854390eecd.testposition + lookdir * 55;
  revivee setOrigin(var_e3b94ad935877101);
  revivee.health = revivee.maxhealth;
  reviver setOrigin(level.autotests.var_2d8db9854390eecd.testposition);
  reviver setplayerangles((30, reviver.angles[1], reviver.angles[2]));
  autotests_utility_player::function_988b6029b82767d5(killer, revivee, 0);
  wait 0.5;
  var_c8f57aaff7b13853 = function_d1924c942b5866c2();
  var_85ad5454b8b0e9ba = var_c8f57aaff7b13853 * 0.5;
  thread function_4037520416c9f035(reviver);
  msg = revivee utility::waittill_any_timeout(2, "revive_start");
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Revive started? ", msg, "revive_start", "scripts/autotests/mp/test_mp_laststand.gsc", 213);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  wait var_85ad5454b8b0e9ba;
  level notify(#"hash_21ce353851c4c4d6");
  waittime = 1;
  wait waittime;
  thread function_4037520416c9f035(reviver);
  msg = revivee utility::waittill_any_timeout(2, "revive_start");
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Revive started again? ", msg, "revive_start", "scripts/autotests/mp/test_mp_laststand.gsc", 224);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_ed0404b0f274cb91 = var_c8f57aaff7b13853 - var_85ad5454b8b0e9ba + function_db9c81d910c25b69(waittime);
  var_76e2bf7bf762eb71 = revivee utility::waittill_any_timeout(var_ed0404b0f274cb91, "last_stand_exit");
  return var_76e2bf7bf762eb71 == "last_stand_exit" ? 0 : 1;
}

function private function_a2278f15588492e4() {
  reviver = autotests_utility_player::get_player();
  reviver setplayerangles((0, reviver.angles[1], reviver.angles[2]));
  level notify(#"hash_21ce353851c4c4d6");
}

function private function_db9c81d910c25b69(var_2b03be651bf8f93e) {
  var_ba45230256e3a9df = var_2b03be651bf8f93e / level.framedurationseconds;
  var_c8fa0f9bb6319b23 = var_ba45230256e3a9df * level.frameduration * level.laststandrevivedecayscale;
  return var_c8fa0f9bb6319b23 / 1000;
}

function private function_ea3f57b67028530() {
  killer = level.autotests.var_2d8db9854390eecd.enemybot;
  friendlybot = level.autotests.var_2d8db9854390eecd.friendlybot;
  autotests_utility_player::function_988b6029b82767d5(killer, friendlybot, 1);
  waitframe();
  return isalive(friendlybot) ? 1 : 0;
}

function private function_a18ca98060203798() {
  waitframe();
  friendlybot = level.autotests.var_2d8db9854390eecd.friendlybot;
  botdata = namespace_7f6baf0172616aef::function_eff1eda5936d8d57(level.autotests.var_2d8db9854390eecd.standbyposition, (0, 0, 0));
  var_df70365426564c90 = namespace_7f6baf0172616aef::function_1b7c0308a9821886(friendlybot, botdata);
  level.autotests.var_2d8db9854390eecd.friendlybot = var_df70365426564c90;
  namespace_5f49e8ddde5637af::function_92d66ed1629b0979(level.autotests.var_2d8db9854390eecd.testposition, 150);
}

function private function_68b8acc59ce3c6d6(var_80e9f59a8a8527c3, killer, victim) {
  wait var_80e9f59a8a8527c3;
  autotests_utility_player::function_988b6029b82767d5(killer, victim, 0);
}

function private function_2296b3edae3f1490() {
  killer = level.autotests.var_2d8db9854390eecd.enemybot;
  revivee = level.autotests.var_2d8db9854390eecd.friendlybot;
  reviver = autotests_utility_player::get_player();
  lookdir = anglesToForward(reviver.angles);
  var_e3b94ad935877101 = level.autotests.var_2d8db9854390eecd.testposition + lookdir * 55;
  revivee setOrigin(var_e3b94ad935877101);
  revivee.health = revivee.maxhealth;
  reviver setOrigin(level.autotests.var_2d8db9854390eecd.testposition);
  reviver setplayerangles((30, reviver.angles[1], reviver.angles[2]));
  autotests_utility_player::function_988b6029b82767d5(killer, revivee, 0);
  wait 0.5;
  thread function_4037520416c9f035(reviver);
  msg = revivee utility::waittill_any_timeout(2, "revive_start");
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Revive started? ", msg, "revive_start", "scripts/autotests/mp/test_mp_laststand.gsc", 313);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_5523d506d0e52cf6 = function_d1924c942b5866c2();
  var_80e9f59a8a8527c3 = var_5523d506d0e52cf6 * 0.5;
  thread function_68b8acc59ce3c6d6(var_80e9f59a8a8527c3, killer, revivee);
  var_76e2bf7bf762eb71 = revivee utility::waittill_any_timeout(var_5523d506d0e52cf6, "last_stand_exit", "death");
  return var_76e2bf7bf762eb71 == "death" ? 0 : 1;
}

function private function_7ed33c1e6d50a1c8() {
  level notify(#"hash_21ce353851c4c4d6");
  reviver = autotests_utility_player::get_player();
  reviver setplayerangles((0, reviver.angles[1], reviver.angles[2]));
  waitframe();
  friendlybot = level.autotests.var_2d8db9854390eecd.friendlybot;
  botdata = namespace_7f6baf0172616aef::function_eff1eda5936d8d57(level.autotests.var_2d8db9854390eecd.standbyposition, (0, 0, 0));
  var_df70365426564c90 = namespace_7f6baf0172616aef::function_1b7c0308a9821886(friendlybot, botdata);
  level.autotests.var_2d8db9854390eecd.friendlybot = var_df70365426564c90;
  namespace_5f49e8ddde5637af::function_92d66ed1629b0979(level.autotests.var_2d8db9854390eecd.testposition, 150);
}

function private function_78d48d8fbd6f6234() {
  killer = level.autotests.var_2d8db9854390eecd.enemybot;
  revivee = level.autotests.var_2d8db9854390eecd.friendlybot;
  reviver = autotests_utility_player::get_player();
  lookdir = anglesToForward(reviver.angles);
  var_e3b94ad935877101 = level.autotests.var_2d8db9854390eecd.testposition + lookdir * 55;
  revivee setOrigin(var_e3b94ad935877101);
  revivee.health = revivee.maxhealth;
  reviver setOrigin(level.autotests.var_2d8db9854390eecd.testposition);
  reviver setplayerangles((30, reviver.angles[1], reviver.angles[2]));
  autotests_utility_player::function_988b6029b82767d5(killer, revivee, 0);
  wait 0.5;
  thread function_4037520416c9f035(reviver);
  msg = revivee utility::waittill_any_timeout(2, "revive_start");
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Revive started? ", msg, "revive_start", "scripts/autotests/mp/test_mp_laststand.gsc", 368);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_80e9f59a8a8527c3 = 1;
  thread function_68b8acc59ce3c6d6(var_80e9f59a8a8527c3, killer, reviver);
  var_76e2bf7bf762eb71 = revivee utility::waittill_any_timeout(function_d1924c942b5866c2(), "last_stand_exit");
  return var_76e2bf7bf762eb71 == "timeout" ? 0 : 1;
}

function private function_cab3ac0662aac4cc() {
  waitframe();
  level notify(#"hash_21ce353851c4c4d6");
  friendlybot = level.autotests.var_2d8db9854390eecd.friendlybot;
  botdata = namespace_7f6baf0172616aef::function_eff1eda5936d8d57(level.autotests.var_2d8db9854390eecd.standbyposition, (0, 0, 0));
  var_df70365426564c90 = namespace_7f6baf0172616aef::function_1b7c0308a9821886(friendlybot, botdata);
  level.autotests.var_2d8db9854390eecd.friendlybot = var_df70365426564c90;
  setDvar(@ "hash_a28e203d53e8292d", 1);
  namespace_5f49e8ddde5637af::function_92d66ed1629b0979(level.autotests.var_2d8db9854390eecd.testposition, 150);
}

function private function_8c33364be438efca() {
  player = autotests_utility_player::get_player();
  revivee = level.autotests.var_2d8db9854390eecd.enemybot;
  reviver = level.autotests.var_2d8db9854390eecd.var_58d5e298fe16ee47;
  killer = level.autotests.var_2d8db9854390eecd.friendlybot;
  revivee laststand::function_39844c1e879cc048(0);
  reviver laststand::function_39844c1e879cc048(0);
  lookdir = anglesToForward(reviver.angles);
  var_e3b94ad935877101 = level.autotests.var_2d8db9854390eecd.testposition + lookdir * 55;
  revivee setOrigin(var_e3b94ad935877101);
  revivee.health = revivee.maxhealth;
  reviver setplayerangles((30, reviver.angles[1], reviver.angles[2]));
  reviver setOrigin(level.autotests.var_2d8db9854390eecd.testposition);
  player setOrigin(level.autotests.var_2d8db9854390eecd.standbyposition + (0, 300, 0));
  var_a51dcab6fb950c57 = reviver.origin - player.origin;
  playerangles = vectortoangles(var_a51dcab6fb950c57);
  player setplayerangles(playerangles);
  wait 0.5;
  autotests_utility_player::function_988b6029b82767d5(killer, revivee, 0);
  thread function_4037520416c9f035(reviver);
  msg = revivee utility::waittill_any_timeout(2, "revive_start");
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Revive started? ", msg, "revive_start", "scripts/autotests/mp/test_mp_laststand.gsc", 432);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_80e9f59a8a8527c3 = 1;
  thread function_68b8acc59ce3c6d6(var_80e9f59a8a8527c3, killer, reviver);
  var_76e2bf7bf762eb71 = revivee utility::waittill_any_timeout(var_80e9f59a8a8527c3 + 1, "last_stand_exit", "death");
  return var_76e2bf7bf762eb71 == "death" ? 0 : 1;
}

function private function_11b4e06675c76f92() {
  waitframe();
  level notify(#"hash_21ce353851c4c4d6");
  reviver = level.autotests.var_2d8db9854390eecd.var_58d5e298fe16ee47;
  revivee = level.autotests.var_2d8db9854390eecd.enemybot;
  botdata = namespace_7f6baf0172616aef::function_eff1eda5936d8d57(level.autotests.var_2d8db9854390eecd.standbyposition, (0, 0, 0));
  var_a29cd0887a07f3cd = namespace_7f6baf0172616aef::function_1b7c0308a9821886(revivee, botdata);
  var_a6d29b245f7d99cd = namespace_7f6baf0172616aef::function_1b7c0308a9821886(reviver, botdata);
  level.autotests.var_2d8db9854390eecd.enemybot = var_a29cd0887a07f3cd;
  level.autotests.var_2d8db9854390eecd.var_58d5e298fe16ee47 = var_a6d29b245f7d99cd;
  namespace_5f49e8ddde5637af::function_92d66ed1629b0979(level.autotests.var_2d8db9854390eecd.testposition, 150);
}

function private function_ba6ce13f8c2bdfb0() {
  killer = level.autotests.var_2d8db9854390eecd.enemybot;
  revivee = autotests_utility_player::get_player();
  revivee laststand::function_39844c1e879cc048(1);
  revivee setOrigin(level.autotests.var_2d8db9854390eecd.testposition);
  revivee.health = revivee.maxhealth;
  autotests_utility_player::function_988b6029b82767d5(killer, revivee, 0);
  wait 0.5;
  thread function_4037520416c9f035(revivee);
  msg = revivee utility::waittill_any_timeout(2, "self_revive_start");
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Self revive started? ", msg, "self_revive_start", "scripts/autotests/mp/test_mp_laststand.gsc", 479);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_76e2bf7bf762eb71 = revivee utility::waittill_any_timeout(function_d1924c942b5866c2(), "last_stand_exit");
  return var_76e2bf7bf762eb71 == "last_stand_exit" ? 0 : 1;
}

function private function_7a51eea414876748() {
  level notify(#"hash_21ce353851c4c4d6");
}

function private function_d6a094843db7f516() {
  killer = level.autotests.var_2d8db9854390eecd.enemybot;
  revivee = autotests_utility_player::get_player();
  revivee setOrigin(level.autotests.var_2d8db9854390eecd.testposition);
  revivee laststand::function_39844c1e879cc048(1);
  revivee.health = revivee.maxhealth;
  autotests_utility_player::function_988b6029b82767d5(killer, revivee, 0);
  wait 0.5;
  var_c8f57aaff7b13853 = function_d1924c942b5866c2();
  var_85ad5454b8b0e9ba = var_c8f57aaff7b13853 * 0.5;
  thread function_4037520416c9f035(revivee);
  msg = revivee utility::waittill_any_timeout(2, "self_revive_start");
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Self revive started? ", msg, "self_revive_start", "scripts/autotests/mp/test_mp_laststand.gsc", 512);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  wait var_85ad5454b8b0e9ba;
  level notify(#"hash_21ce353851c4c4d6");
  waittime = 1;
  wait waittime;
  thread function_4037520416c9f035(revivee);
  msg = revivee utility::waittill_any_timeout(2, "self_revive_start");
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Self revive started? ", msg, "self_revive_start", "scripts/autotests/mp/test_mp_laststand.gsc", 523);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_ed0404b0f274cb91 = var_c8f57aaff7b13853 - var_85ad5454b8b0e9ba + function_db9c81d910c25b69(waittime);
  var_76e2bf7bf762eb71 = revivee utility::waittill_any_timeout(var_ed0404b0f274cb91, "last_stand_exit");
  return var_76e2bf7bf762eb71 == "last_stand_exit" ? 0 : 1;
}

function private function_48f0ed5147ea0e4e() {
  level notify(#"hash_21ce353851c4c4d6");
}

function private function_e3b04914e67314a1() {
  killer = level.autotests.var_2d8db9854390eecd.enemybot;
  revivee = autotests_utility_player::get_player();
  reviver = level.autotests.var_2d8db9854390eecd.friendlybot;
  lookdir = anglesToForward(reviver.angles);
  var_e3b94ad935877101 = level.autotests.var_2d8db9854390eecd.testposition + lookdir * 55;
  revivee setOrigin(var_e3b94ad935877101);
  revivee laststand::function_39844c1e879cc048(1);
  revivee.health = revivee.maxhealth;
  reviver setOrigin(level.autotests.var_2d8db9854390eecd.testposition);
  reviver setplayerangles((30, reviver.angles[1], reviver.angles[2]));
  autotests_utility_player::function_988b6029b82767d5(killer, revivee, 0);
  wait 0.5;
  var_c8f57aaff7b13853 = function_d1924c942b5866c2();
  var_85ad5454b8b0e9ba = var_c8f57aaff7b13853 * 0.5;
  thread function_4037520416c9f035(revivee);
  msg = revivee utility::waittill_any_timeout(2, "self_revive_start");
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Self revive started? ", msg, "self_revive_start", "scripts/autotests/mp/test_mp_laststand.gsc", 568);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  wait var_85ad5454b8b0e9ba;
  level notify(#"hash_21ce353851c4c4d6");
  waittime = 1;
  wait waittime;
  thread function_4037520416c9f035(reviver);
  msg = revivee utility::waittill_any_timeout(2, "revive_start");
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Revive started? ", msg, "revive_start", "scripts/autotests/mp/test_mp_laststand.gsc", 579);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_ed0404b0f274cb91 = var_c8f57aaff7b13853 - var_85ad5454b8b0e9ba + function_db9c81d910c25b69(waittime);
  var_76e2bf7bf762eb71 = revivee utility::waittill_any_timeout(var_ed0404b0f274cb91, "last_stand_exit");
  return var_76e2bf7bf762eb71 == "last_stand_exit" ? 0 : 1;
}

function private function_58d7e96368f88d29() {
  level notify(#"hash_21ce353851c4c4d6");
}