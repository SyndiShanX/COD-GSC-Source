/**************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_killstreaks_smoke.gsc
**************************************************************/

#using script_1084adee4715e4bc;
#using script_35ea2ad71d73089b;
#using script_56e2519a4d33f9a2;
#using script_6995a3eb7d571a9f;
#using script_7ec1ba545eb47163;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace test_mp_killstreaks_smoke;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_killstreaks_smoke.gsc", #"test", &function_749fab9fb8e11de7, &setup, &cleanup, &parameterize);
}

function private parameterize(datasets) {
  var_513143512940e3b2 = [];
  datasource = level.var_141d6e28b14358a9 ?? level.streakglobals.streakbundles ?? level.streakglobals;
  autotests_utility::function_8354eb3723f722f4(datasource, var_513143512940e3b2, 0);
  return var_513143512940e3b2;
}

function private setup() {
  autotests::function_5c8c87763724c132();
  autotests_utility::setup();
  level.killstreakrounddelay = 0;
  autotests::function_236bde2f214dc486(@ "hash_b9081b72704d2585", 1);
  player = autotests_utility_player::get_player();
  autotests::function_4ddb63d6ba60493b("Prematch completed");
  var_e0643153a905428 = player autotests_utility::function_45bd3f7c256d2e0e() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Prematch completed", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_killstreaks_smoke.gsc", 45);
  autotests::function_6bea76bb2060a98a("Prematch completed");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return true;
}

function private cleanup() {
  namespace_7f6baf0172616aef::kick_all_bots();
}

function private function_749fab9fb8e11de7() {
  namespace_7f6baf0172616aef::kick_all_bots();
  player = autotests_utility_player::get_player();
  var_15b9adf4a5d0f95c = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 500);
  bot = namespace_7f6baf0172616aef::function_b04d08d80ae08dcb(player, var_15b9adf4a5d0f95c);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Bot Is Alive?", isalive(bot), "scripts/autotests/mp/test_mp_killstreaks_smoke.gsc", 62);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  namespace_7f6baf0172616aef::function_b080c2f496933394(bot, 0);
  killstreakref = self.parameters[0];
  return function_ace3106c27d4ac95(bot, killstreakref);
}

function private function_ace3106c27d4ac95(bot, killstreakref) {
  var_debef3ce1d37afeb = namespace_d31ca97059ae495f::function_98e7b09d6010ef4b(bot, killstreakref);

  if(!var_debef3ce1d37afeb.result) {
    return 5;
  }

  killstreakslot = common_item::items_isenabled() ? 1 : 0;
  streakitem = bot killstreaks::getkillstreakinslot(killstreakslot);
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Killstreak " + killstreakref + " equipped?", streakitem, "scripts/autotests/mp/test_mp_killstreaks_smoke.gsc", 81);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  if(!streakitem.available) {
    autotests::function_9b1a7c6c9511053d("Killstreak unavailable: " + streakitem.streakname);
    return 5;
  }

  var_17180d6e00540903 = bot killstreaks::getkillstreaksetupinfo(streakitem.streakname);
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Found in level.killstreakSetups?", var_17180d6e00540903, "scripts/autotests/mp/test_mp_killstreaks_smoke.gsc", 90);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_e4dbfc06e59fa0cb("Found in level.streakGlobals.streakIndexByRef?", killstreak_utility::getkillstreakindex(streakitem.streakname), -1, "scripts/autotests/mp/test_mp_killstreaks_smoke.gsc", 91);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_5c990630ff75e1e3(bot, streakitem);
  var_2875ae26d6f7d960 = bot.var_8371af86d4691b34;
  bot thread function_7579128091d0d9ca();
  bot thread function_83eaa9caf40fe65a(streakitem, killstreakslot);
  wait 1;

  if(level.var_4295719b442b453d[streakitem.streaksetupinfo.weaponname]) {
    if(bot.currentweapon.basename == streakitem.streaksetupinfo.weaponname) {
      autotests::function_9b1a7c6c9511053d("Killstreak Weapon Equipped");
    } else {
      var_63a718d91714219d = autotests::function_5a83667c07051e27("Killstreak Weapon Equipped?", bot, ["weapon_change"], 2, "scripts/autotests/mp/test_mp_killstreaks_smoke.gsc", 111);

      if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
        if(autotests::function_561cb32cd7469145()) {
          return;
        }

        autotests::function_fd908a9139754710(var_63a718d91714219d);
      }

      wait 2;
    }

    thread function_de891c2378f1711e(bot);
    var_c5f2ea434b79460e = bot getcurrentweaponclipammo();
    weapon = bot getcurrentweapon();
    var_d644ecc40ed007f1 = weaponisauto(weapon);
    firetime = weaponfiretime(weapon);
    var_6320808f07ece387 = undefined;

    if(var_d644ecc40ed007f1) {
      var_b89a0a28a5ce3891 = var_c5f2ea434b79460e * firetime + 5;
      bot botpressbutton("ATTACK", var_b89a0a28a5ce3891);
      var_6320808f07ece387 = bot utility::waittill_any_timeout(var_b89a0a28a5ce3891, "weapon_switch_started");
      bot botclearbutton("ATTACK");
    } else {
      for(var_b7f7dc6525f54bdc = 0; var_b7f7dc6525f54bdc < var_c5f2ea434b79460e; var_b7f7dc6525f54bdc++) {
        if(var_b7f7dc6525f54bdc > 0) {
          wait firetime + level.framedurationseconds;
        }

        bot botpressbutton("ATTACK", 2);
        bot utility::waittill_any_timeout(2, "weapon_fired");
        bot botclearbutton("ATTACK");
      }
    }

    bot notify(#"hash_44047969bfdb0112");

    if(var_d644ecc40ed007f1 && var_6320808f07ece387 != "weapon_switch_started") {
      var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Shot all ammo?", bot getcurrentweaponclipammo(), 0, "scripts/autotests/mp/test_mp_killstreaks_smoke.gsc", 154);

      if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
        if(autotests::function_561cb32cd7469145()) {
          return;
        }

        autotests::function_fd908a9139754710(var_63a718d91714219d);
      }
    }
  } else {
    bot botpressbutton("ADS", 2);
    bot botpressbutton("ATTACK", 2);
  }

  wait 3;
  autotests_utility::flag_wait_or_timeout("killstreak_use_test_checked", 10);
  bundle = level.autotests.var_2d8db9854390eecd.bundle;

  if(bundle.var_3f9dc73971c14302) {
    var_63a718d91714219d = autotests::function_e4dbfc06e59fa0cb("Splash showed?", var_2875ae26d6f7d960, bot.var_8371af86d4691b34, "scripts/autotests/mp/test_mp_killstreaks_smoke.gsc", 172);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }

  namespace_c7e1f143cd8e975a::function_9902d3be8a6f6a01(bot);
  function_150c58e3f2da480a(bot, streakitem);
}

function private function_7579128091d0d9ca() {
  self notify(#"hash_5b63f2b10a27940f");
  self endon(#"hash_5b63f2b10a27940f");
  level endon(#"hash_25d3074aa8a80d9b");
  level endon(#"test_finished");
  autotests_utility::flag_clear("killstreak_use_test_checked");
  var_63a718d91714219d = autotests::function_5a83667c07051e27("Use successfully?", self, ["streak_activated"], 20, "scripts/autotests/mp/test_mp_killstreaks_smoke.gsc", 185);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  autotests_utility::flag_set("killstreak_use_test_checked");
}

function private function_83eaa9caf40fe65a(streakitem, killstreakslot) {
  self notify(#"hash_ca42f83a042e5ad8");
  self endon(#"hash_ca42f83a042e5ad8");
  level endon(#"hash_25d3074aa8a80d9b");
  level endon(#"test_finished");
  result = killstreaks::triggerkillstreak(streakitem, killstreakslot);

  if(!result) {
    var_63a718d91714219d = autotests::function_d84657f448aaeef6("Killstreak failed to trigger", 0, "scripts/autotests/mp/test_mp_killstreaks_smoke.gsc", 199);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }
}

function private function_de891c2378f1711e(bot) {
  self notify(#"hash_d4c205a7a179cf5c");
  self endon(#"hash_d4c205a7a179cf5c");
  level endon(#"hash_25d3074aa8a80d9b");
  bot endon(#"hash_44047969bfdb0112");

  while(true) {
    bot botpressbutton("ADS");
    waitframe();
  }
}

function private function_5c990630ff75e1e3(bot, streakitem) {
  switch (streakitem.streakname) {
    case #"hash_b0491209df7b4b5c":
      var_99a07803a8e39483 = bot getplayerangles();
      bot setplayerangles((45, var_99a07803a8e39483[1], var_99a07803a8e39483[2]));
      break;
    case #"hash_f9603e0a0581899a":
      autotests::function_236bde2f214dc486(@ "hash_4cab1e95bf9215fd", 4);
      break;
  }
}

function private function_150c58e3f2da480a(player, streakitem) {
  player killstreakdeploy::streakdeploy_cancelalldeployments();

  switch (streakitem.streakname) {
    case #"hash_a34aaabd92f0ff28":
      if(player.fireteam) {
        foreach(agent in player.fireteam) {
          if(isalive(agent)) {
            agent notify(#"hash_2121f686b4938adc");
            wait 0.05;

            if(isalive(agent)) {
              agent kill(player.origin, player);
            }
          }
        }

        wait 1;
      }

      break;
  }
}