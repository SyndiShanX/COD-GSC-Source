/******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_operators.gsc
******************************************************/

#using script_410be767a7cf83aa;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\autotests\mp\autotests_utility_assets;

#namespace test_mp_operators;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_operators.gsc", #"GP", &function_749fab9fb8e11de7, &setup, &cleanup, &parameterize, undefined, 0);
}

function private setup() {
  autotests::function_5c8c87763724c132();
  namespace_1cc82f307d75f2dd::function_5826175e5df28fd8();
  autotests::function_236bde2f214dc486(@ "cg_drawgun", 0);
  autotests::function_236bde2f214dc486(@ "cg_draw2d", 0);
  autotests::function_236bde2f214dc486(@ "hash_edd37bf430a00f26", 1);
  player = autotests_utility_player::get_player();
  var_c50731bb02d7f496 = autotests::function_7e5880a960bfb79c(self.test.var_b7e05896f5147704);

  if(autotests_utility_player::function_30be7535f53dd7a1(var_c50731bb02d7f496, player)) {
    autotests_utility_player::function_e3250cd9a466cf07(player, -100);
  }

  botdata = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 100);
  var_ced0759b099ee312 = namespace_7f6baf0172616aef::function_978126f411fc8a11(player, botdata);
  var_ced0759b099ee312 function_3a7598d6982eb648(1);
  level.autotests.var_2d8db9854390eecd.bot = var_ced0759b099ee312;
  var_ced0759b099ee312 setplayerangles(vectortoangles(player.origin - botdata.origin + (0, 0, 0)));
  return true;
}

function private parameterize(datasets) {
  var_7b8633c73f58a486 = namespace_bb09e1d06282beeb::function_afcf75b6412f73b9();
  return var_7b8633c73f58a486;
}

function private cleanup() {
  namespace_7f6baf0172616aef::kick_all_bots();
}

function function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();
  spawn_data = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, -100);
  var_281390e72d4443ce = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 100);
  bot = level.autotests.var_2d8db9854390eecd.bot;
  starttime = gettime();

  while(!isalive(bot)) {
    waitframe();

    if(gettime() - starttime > 5000) {
      autotests::function_d84657f448aaeef6("Bot was not alive withing 5 seconds of test starting.", 0, "scripts/autotests/mp/test_mp_operators.gsc", 65);
      return;
    }
  }

  bot setOrigin(spawn_data.origin);
  skinname = self.parameters[0];
  autotests::function_6e935ecca01c86b3(skinname);
  operatorskin = getxhashasset(skinname);
  namespace_1cc82f307d75f2dd::function_bdc5139799504032(bot, operatorskin);
  wait 2;
  player setplayerangles(vectortoangles(var_281390e72d4443ce.origin - player.origin + (0, 0, -15)));
  bot setOrigin(var_281390e72d4443ce.origin);
  wait 1;
  autotests::function_5b8cb4c1e1344b52(autotests::function_3a9474f36bbd95bf(), "operator");
  wait 1;
  autotests::function_d2beb5130405ff37(autotests::function_3a9474f36bbd95bf(), "operator");
}