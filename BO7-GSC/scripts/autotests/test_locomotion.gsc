/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\test_locomotion.gsc
*************************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\utility;

#namespace test_locomotion;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/test_locomotion.gsc", #"GP", &function_749fab9fb8e11de7, &autotests::function_5c8c87763724c132, &function_36837ec5b1ae54d7);
}

function function_749fab9fb8e11de7() {
  autotests::function_236bde2f214dc486(@ "hash_5fdf364fef6ac4d0", 1);
  bundle = autotests::function_7e5880a960bfb79c(self.test.var_b7e05896f5147704);
  player = autotests_utility_player::get_player();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player found?", isDefined(player), "scripts/autotests/test_locomotion.gsc", 27);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  self.player = player;
  bot = namespace_7f6baf0172616aef::function_e4afe0f2cd6331a6(player.team, namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 400, 1));
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Could spawn bot?", isDefined(bot), "scripts/autotests/test_locomotion.gsc", 31);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  self.bot = bot;
  player thread autotests_utility_player::function_9275480f08b78840(bot);

  if(bundle.var_45b0af856d3a7b3) {
    autotests::function_4ddb63d6ba60493b("Bot stances");
    var_e0643153a905428 = function_3ebdd8e3bd95489c(bot) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Bot stances", var_e0643153a905428, undefined, undefined, "scripts/autotests/test_locomotion.gsc", 39);
    autotests::function_6bea76bb2060a98a("Bot stances");
    autotests::function_fd908a9139754710(var_e0643153a905428);
  }

  if(bundle.checkjump) {
    autotests::function_4ddb63d6ba60493b("Bot jump");
    var_e0643153a905428 = function_5718a5de9704db4f(bot) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Bot jump", var_e0643153a905428, undefined, undefined, "scripts/autotests/test_locomotion.gsc", 45);
    autotests::function_6bea76bb2060a98a("Bot jump");
    autotests::function_fd908a9139754710(var_e0643153a905428);
  }

  if(bundle.checkslide) {
    autotests::function_4ddb63d6ba60493b("Bot slide");
    var_e0643153a905428 = function_b00bbbd1c361d344(bot) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Bot slide", var_e0643153a905428, undefined, undefined, "scripts/autotests/test_locomotion.gsc", 51);
    autotests::function_6bea76bb2060a98a("Bot slide");
    autotests::function_fd908a9139754710(var_e0643153a905428);
  }

  if(bundle.checkdive) {
    autotests::function_4ddb63d6ba60493b("Bot dive");
    var_e0643153a905428 = function_bd3adcadf6356399(bot) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Bot dive", var_e0643153a905428, undefined, undefined, "scripts/autotests/test_locomotion.gsc", 57);
    autotests::function_6bea76bb2060a98a("Bot dive");
    autotests::function_fd908a9139754710(var_e0643153a905428);
  }

  if(bundle.checkmovement) {
    autotests::function_4ddb63d6ba60493b("Bot movement");
    var_e0643153a905428 = function_78b2a3b9fed5ae2a(bot) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Bot movement", var_e0643153a905428, undefined, undefined, "scripts/autotests/test_locomotion.gsc", 63);
    autotests::function_6bea76bb2060a98a("Bot movement");
    autotests::function_fd908a9139754710(var_e0643153a905428);
  }

  if(bundle.checklaststand) {
    autotests::function_4ddb63d6ba60493b("Last Stand");
    var_e0643153a905428 = function_e275336615f9ebc4(bot, player) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Last Stand", var_e0643153a905428, undefined, undefined, "scripts/autotests/test_locomotion.gsc", 69);
    autotests::function_6bea76bb2060a98a("Last Stand");
    autotests::function_fd908a9139754710(var_e0643153a905428);
  }

  if(bundle.checkbleedout) {
    autotests::function_4ddb63d6ba60493b("Bleed Out");
    var_e0643153a905428 = function_dcb653b4df353bf6(bot) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Bleed Out", var_e0643153a905428, undefined, undefined, "scripts/autotests/test_locomotion.gsc", 75);
    autotests::function_6bea76bb2060a98a("Bleed Out");
    autotests::function_fd908a9139754710(var_e0643153a905428);
  }

  wait 5;
  return 0;
}

function function_36837ec5b1ae54d7() {
  if(isDefined(self.bot)) {
    self.bot namespace_7f6baf0172616aef::cleanup();
  }

  if(self.player) {
    self.player autotests_utility_player::function_ce45d131f812afd0();
  }
}

function function_78b2a3b9fed5ae2a(bot) {
  bot namespace_7f6baf0172616aef::function_8fa66a48286fdd1b();
  speeds = [0.5, 1];
  dirs = [0, 90, 180, 270];
  var_8d5b587d70d89b25 = 1;
  var_41eb74bfea3ec67c = 0.01;

  for(SI = 0; SI < speeds.size; SI++) {
    for(var_93989f3294789ef5 = 0; var_93989f3294789ef5 < dirs.size; var_93989f3294789ef5++) {
      prev_origin = bot.origin;
      direction = dirs[var_93989f3294789ef5];
      speed = speeds[SI];
      bot utility::callsharedfunc(#"bots", #"hash_af78c5b5a80e13b4", direction, var_8d5b587d70d89b25, speed);
      wait var_8d5b587d70d89b25;
      var_78462faf6c7ef97d = distance(prev_origin, bot.origin);
      var_63a718d91714219d = autotests::function_e5041006e5cc3d56("Bot moved? Speed[" + speed + "] Direction [" + direction + "]", var_78462faf6c7ef97d, var_41eb74bfea3ec67c, "scripts/autotests/test_locomotion.gsc", 121);

      if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
        if(autotests::function_561cb32cd7469145()) {
          return;
        }

        autotests::function_fd908a9139754710(var_63a718d91714219d);
      }
    }
  }

  bot namespace_7f6baf0172616aef::disable_movement();
}

function function_3ebdd8e3bd95489c(bot) {
  stances = ["stand", "prone", "stand", "crouch", "prone", "crouch", "stand"];
  var_4ee9393848e652b8 = [0, -1, 1, -1, -1, 1, 1];
  var_8c800e6065d81708 = 0;
  var_551099eee00289d1 = 10;

  for(i = 0; i < stances.size; i++) {
    bot namespace_7f6baf0172616aef::function_78a1c82686917f8f(stances[i]);
    stance = bot getstance();
    var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Bot entered stance? [" + stances[i] + "]", stance, stances[i], "scripts/autotests/test_locomotion.gsc", 140);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    z = bot getEye()[2];

    if(i > 0) {
      var_f484e75d19e358f5 = (z - var_8c800e6065d81708) * var_4ee9393848e652b8[i];
      var_63a718d91714219d = autotests::function_e5041006e5cc3d56("Enough stance Z change?", var_f484e75d19e358f5, var_551099eee00289d1, "scripts/autotests/test_locomotion.gsc", 146);

      if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
        if(autotests::function_561cb32cd7469145()) {
          return;
        }

        autotests::function_fd908a9139754710(var_63a718d91714219d);
      }
    }

    var_8c800e6065d81708 = z;
  }
}

function function_5718a5de9704db4f(bot) {
  prev_origin = bot.origin;
  bot namespace_7f6baf0172616aef::function_aaa2288bee31d766("jump", 0.1, undefined);

  if(abs(prev_origin[2] - bot.origin[2]) < 0.01 || distance2d(prev_origin, bot.origin) > 0.01) {
    return 1;
  }

  wait 1;
}

function function_e275336615f9ebc4(bot, player) {
  level.var_28e3415171f7169b = 1;
  level.var_5a32b792b8e156b0 = 1;
  function_18d722de446e7582(bot);
  var_f35f8fd3e12149e0 = istrue(utility::callsharedfunc(#"laststand", #"hash_a53ceb859c8f1796", bot));
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Could bot enter last stand?" + (var_f35f8fd3e12149e0 ? " Success" : " Failed"), var_f35f8fd3e12149e0, "scripts/autotests/test_locomotion.gsc", 173);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  wait 1.2;
  var_a938a9390aea8e55 = level.laststandrevivetimer ?? 5;
  bot namespace_7f6baf0172616aef::function_aaa2288bee31d766("use", 0, var_a938a9390aea8e55 + 1);
  wait var_a938a9390aea8e55 + 1.1;
  var_5949a773cbd6e014 = !utility::callsharedfunc(#"laststand", #"hash_a53ceb859c8f1796", bot) && isalive(bot);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Could bot revive itself?" + (var_5949a773cbd6e014 ? " Success" : " Failed"), var_5949a773cbd6e014, "scripts/autotests/test_locomotion.gsc", 183);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_18d722de446e7582(player);
  var_f35f8fd3e12149e0 = istrue(utility::callsharedfunc(#"laststand", #"hash_a53ceb859c8f1796", player));
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Could player enter last stand?" + (var_f35f8fd3e12149e0 ? " Success" : " Failed"), var_f35f8fd3e12149e0, "scripts/autotests/test_locomotion.gsc", 188);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  wait 1.2;
  var_fab0e41c285d4866 = player autotests_utility_player::function_c18463940ac9de4();
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Found safe location to revive player?", var_fab0e41c285d4866, "scripts/autotests/test_locomotion.gsc", 195);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  bot setOrigin(var_fab0e41c285d4866, 1);
  wait 0.25;
  direction = vectorNormalize(player.origin - bot.origin);
  bot setplayerangles(vectortoangles(direction));
  bot namespace_7f6baf0172616aef::function_aaa2288bee31d766("use", 0, var_a938a9390aea8e55 + 2);
  msg = player utility::waittill_any_timeout(var_a938a9390aea8e55 + 2, "laststand_revived");
  var_4be48638b100f09a = msg == "laststand_revived";
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Could bot revive player?" + (var_4be48638b100f09a ? " Success" : " Failed"), var_4be48638b100f09a, "scripts/autotests/test_locomotion.gsc", 207);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function private function_18d722de446e7582(player) {
  if(!isDefined(player.perks["specialty_pistoldeath"])) {
    player utility::callsharedfunc(#"perk", #"giveperk", "specialty_pistoldeath");
  }

  if(player.spawnprotection) {
    player.spawnprotection = 0;
  }

  var_6b2c387ee2c00367 = player utility::callsharedfunc(#"laststand", #"hash_937909b5e3eb98ab");

  if(isnumber(var_6b2c387ee2c00367) && var_6b2c387ee2c00367 < 1) {
    player utility::callsharedfunc(#"laststand", #"hash_cce6b6252122ca0");
  }

  for(var_b4342907d2918ef7 = 3; var_b4342907d2918ef7 > 0; var_b4342907d2918ef7--) {
    player dodamage(player.health + 666, player.origin, player);
    wait 0.2;

    if(utility::callsharedfunc(#"laststand", #"hash_a53ceb859c8f1796", player)) {
      break;
    }
  }
}

function function_dcb653b4df353bf6(player) {
  level.var_28e3415171f7169b = 1;
  level.var_5a32b792b8e156b0 = 1;
  level.var_daa8e6704828e14f = 0;
  function_18d722de446e7582(player);
  var_f35f8fd3e12149e0 = istrue(utility::callsharedfunc(#"laststand", #"hash_a53ceb859c8f1796", player));
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Could bot enter last stand?" + (var_f35f8fd3e12149e0 ? " Success" : " Failed"), var_f35f8fd3e12149e0, "scripts/autotests/test_locomotion.gsc", 253);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_aa9de85dce34965b = player.var_57e1d1441440e957 ?? level.laststandtimer ?? 10;
  msg = player utility::waittill_any_timeout(var_aa9de85dce34965b + 1, "death");
  var_d4eadc3987be8e16 = msg == "death";
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Could bot bleed out?" + (var_d4eadc3987be8e16 ? " Success" : " Failed"), var_d4eadc3987be8e16, "scripts/autotests/test_locomotion.gsc", 259);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function function_b00bbbd1c361d344(bot) {
  return bot function_610650479426a8d1("slide", &issprintsliding);
}

function function_bd3adcadf6356399(bot) {
  return bot function_610650479426a8d1("dtp", &isdiving);
}

function private function_610650479426a8d1(var_203c2fc5733be82b, var_710f92d75d32a57d, timeout) {
  thread function_fb10eadce5c40adb(var_710f92d75d32a57d);
  namespace_7f6baf0172616aef::function_8fa66a48286fdd1b();
  namespace_7f6baf0172616aef::function_aaa2288bee31d766("sprint", 0.25, 1);
  namespace_7f6baf0172616aef::function_aaa2288bee31d766(var_203c2fc5733be82b, 0);
  result = level utility::waittill_any_timeout(timeout ?? 5, "movement_flag_changed");
  namespace_7f6baf0172616aef::disable_movement();

  if(result == "timeout") {
    level notify(#"movement_flag_changed");
    return true;
  }

  return false;
}

function private function_fb10eadce5c40adb(var_710f92d75d32a57d) {
  self endon(#"death");
  level endon(#"game_ended");
  level endon(#"hash_25d3074aa8a80d9b");
  level endon(#"movement_flag_changed");

  while(self) {
    if(self builtin[[var_710f92d75d32a57d]]()) {
      break;
    }

    waitframe();
  }

  wait 0.1;
  level notify(#"movement_flag_changed");
}