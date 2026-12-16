/**************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_bot_cycle_weapons.gsc
**************************************************************/

#using script_13ed6c5090be436c;
#using script_410be767a7cf83aa;
#using script_734dce84c468439b;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\weapon;

#namespace test_mp_bot_cycle_weapons;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_bot_cycle_weapons.gsc", #"test", &function_749fab9fb8e11de7, &setup, &cleanup, &parameterize, &function_b0bfee9cf7345bd8);
}

function private function_b0bfee9cf7345bd8() {
  return ["weaponblueprint"];
}

function private parameterize(var_51f2fb6bd8a20fdc) {
  var_1a6ceb624e9fcbf1 = var_51f2fb6bd8a20fdc.var_875fc462a0bca171.named["attachments"];
  blueprints = namespace_918d6135f39a8e07::function_dc598beaf588c3d0(var_51f2fb6bd8a20fdc, &weapon::iscacprimaryorsecondary, 1);

  if(!var_1a6ceb624e9fcbf1) {
    return blueprints;
  }

  var_bbf037f010ab46e2 = namespace_918d6135f39a8e07::function_dc93bcf214d1e2ab(blueprints, var_1a6ceb624e9fcbf1);
  return var_bbf037f010ab46e2 ?? [];
}

function private setup(datasets) {
  autotests::function_5c8c87763724c132();
  player = autotests_utility_player::get_player();
  autotests::function_236bde2f214dc486(@ "scr_devchangetimelimit", 0);
  autotests::function_236bde2f214dc486(@ "cg_drawgun", 0);
  autotests::function_236bde2f214dc486(@ "cg_draw2d", 0);
  autotests::function_236bde2f214dc486(@ "bot_disableallai", 1);
  namespace_1cc82f307d75f2dd::function_5826175e5df28fd8();
  waitframe();
  var_c50731bb02d7f496 = autotests::function_7e5880a960bfb79c(self.test.var_b7e05896f5147704);
  autotests_utility_player::function_30be7535f53dd7a1(var_c50731bb02d7f496, player);
  botdata = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 50);
  var_ced0759b099ee312 = namespace_7f6baf0172616aef::function_978126f411fc8a11(player, botdata);
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Bot spawned successfully?", var_ced0759b099ee312, "scripts/autotests/mp/test_mp_bot_cycle_weapons.gsc", 75);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  namespace_1cc82f307d75f2dd::function_2083bbbdfedfe07e(var_c50731bb02d7f496);
  level.autotests.var_2d8db9854390eecd.bot = var_ced0759b099ee312;
  wait 1;
  var_9c3e5f01815e7a47 = (player.angles[1] + 270) % 360;
  var_ced0759b099ee312 setplayerangles((0, var_9c3e5f01815e7a47, 0));
  wait 1;
  var_e586be9e102e7ced = anglesToForward(var_ced0759b099ee312.angles);
  var_ced0759b099ee312 setOrigin(var_ced0759b099ee312.origin - var_e586be9e102e7ced * 15);
  player function_ffb0711adb6d8d0d();
  return 1;
}

function private function_749fab9fb8e11de7() {
  var_23986f5ff3f49f24 = self.parameters[0];
  weaponinfo = namespace_918d6135f39a8e07::get_weapon_info(var_23986f5ff3f49f24);
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Is weapon info defined?", weaponinfo, "scripts/autotests/mp/test_mp_bot_cycle_weapons.gsc", 96);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_aaaa137e6d11748 = 0;
  attachments = undefined;

  if(self.parameters[1]) {
    var_aaaa137e6d11748 = int(self.parameters[1]);
    configs = level.var_ac6454f7b690a35b[weaponinfo.assetname];
    attachments = configs[var_aaaa137e6d11748];
  }

  var_3f002869df103cbb = namespace_918d6135f39a8e07::function_a4a0ea350bfad522(weaponinfo);
  asset_name = attachments ? var_3f002869df103cbb + " config " + string(var_aaaa137e6d11748 + 1) : var_3f002869df103cbb;
  autotests::function_6e935ecca01c86b3(asset_name);

  if(attachments) {
    autotests::function_9b1a7c6c9511053d("Testing " + attachments.size + " attachment(s):");

    foreach(att in attachments) {
      autotests::function_9b1a7c6c9511053d("" + att);
    }
  }

  waitframe();
  var_9f7cd68f6f0cdd0f = weapon::buildweapon(weaponinfo.assetname, attachments, undefined, undefined, weaponinfo.variantid);
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Was weapon created?", var_9f7cd68f6f0cdd0f, "scripts/autotests/mp/test_mp_bot_cycle_weapons.gsc", 121);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  bot = level.autotests.var_2d8db9854390eecd.bot;
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Is bot still valid?", bot, "scripts/autotests/mp/test_mp_bot_cycle_weapons.gsc", 124);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  bot namespace_918d6135f39a8e07::function_ab05963c9d40f68c(var_9f7cd68f6f0cdd0f, 1, undefined, 1);
  autotests::function_6e935ecca01c86b3("");
  return 0;
}

function private cleanup() {
  player = autotests_utility_player::get_player();
  player playerexitautopilotmode();
  namespace_7f6baf0172616aef::kick_all_bots();
}