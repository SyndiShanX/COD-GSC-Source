/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_emotes.gsc
***************************************************/

#using script_410be767a7cf83aa;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\autotests\mp\autotests_utility_assets;

#namespace test_mp_emotes;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_emotes.gsc", #"test", &function_749fab9fb8e11de7, &setup, &cleanup, &parameterize);
}

function parameterize(dataset) {
  var_aaebf3e1c813e96c = namespace_bb09e1d06282beeb::function_6cf56b36fc49d848();
  return var_aaebf3e1c813e96c;
}

function function_12c7ee13e3b2d734() {
  player = autotests_utility_player::get_player();
  botdata = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 400);
  var_ced0759b099ee312 = namespace_7f6baf0172616aef::function_978126f411fc8a11(player, botdata);
  var_ced0759b099ee312 function_3a7598d6982eb648(1);
  var_ced0759b099ee312 setplayerangles(vectortoangles(player.origin - botdata.origin + (0, 0, 0)));
  namespace_1cc82f307d75f2dd::function_2083bbbdfedfe07e(autotests::function_7e5880a960bfb79c(self.test.var_b7e05896f5147704));
  starttime = gettime();

  while(!var_ced0759b099ee312 isonground()) {
    waitframe();

    if(gettime() - starttime > 5000) {
      autotests::function_d84657f448aaeef6("Spawned Bot was on ground in 5 seconds.", 0, "scripts/autotests/mp/test_mp_emotes.gsc", 32);
      return;
    }
  }

  level.autotests.var_2d8db9854390eecd.bot = var_ced0759b099ee312;
  return var_ced0759b099ee312;
}

function function_749fab9fb8e11de7() {
  var_1a537ffd5a4f3694 = self.parameters[0];
  autotests::function_6e935ecca01c86b3(var_1a537ffd5a4f3694);
  player = autotests_utility_player::get_player();
  bot = function_12c7ee13e3b2d734();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player Is Alive At Test Start?", isalive(player), "scripts/autotests/mp/test_mp_emotes.gsc", 45);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Bot Is Alive At Test Start?", isalive(bot), "scripts/autotests/mp/test_mp_emotes.gsc", 46);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  wait 3;
  autotests::function_5b8cb4c1e1344b52(autotests::function_3a9474f36bbd95bf(), "bot_emote");
  bot function_33cac418659fe81(var_1a537ffd5a4f3694);
  autotests::function_d2beb5130405ff37(autotests::function_3a9474f36bbd95bf(), "bot_emote");
  namespace_7f6baf0172616aef::kick_all_bots();
  return 0;
}

function function_33cac418659fe81(var_1a537ffd5a4f3694) {
  self setclientomnvar("can_emote", 1);
  self function_562fae91c91ceb0e(var_1a537ffd5a4f3694);
  self playemote(var_1a537ffd5a4f3694);
  starttime = gettime();

  while(!self isemoteactive()) {
    waitframe();

    if(gettime() - starttime > 1000) {
      autotests::function_d84657f448aaeef6("Emote Started", 0, "scripts/autotests/mp/test_mp_emotes.gsc", 63);
      return;
    }
  }

  starttime = gettime();

  while(!!self isemoteactive()) {
    waitframe();

    if(gettime() - starttime > 30000) {
      autotests::function_d84657f448aaeef6("Emote Ended in 30 seconds", 0, "scripts/autotests/mp/test_mp_emotes.gsc", 64);
      return;
    }
  }

  self stopemote();
  return 0;
}

function private setup() {
  namespace_1cc82f307d75f2dd::function_5826175e5df28fd8();
  autotests::function_5c8c87763724c132();
  autotests::function_236bde2f214dc486(@ "cg_drawgun", 0);
  wait 2;
  return true;
}

function private cleanup() {
  namespace_1cc82f307d75f2dd::function_2bddeed61c9c1561();
  namespace_7f6baf0172616aef::kick_all_bots();
}