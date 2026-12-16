/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1be11c71c4a61694.gsc
**********************************************/

#using script_13ed6c5090be436c;
#using script_410be767a7cf83aa;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\weapon;

#namespace test_mp_bot_cycle_weapons;

function function_5a030dd4450c1448(var_e0643153a905428) {
  return !isDefined(var_e0643153a905428) || var_e0643153a905428 == 0 || var_e0643153a905428 == 5 || var_e0643153a905428 == 10 || var_e0643153a905428 == 9;
}

function event_handler[testautomation] main() {
  autotests::function_4004c687c2b94220(#"test", &function_4b2cf533c64e04a0, &function_749fab9fb8e11de7, &setup, &cleanup, 0, &parameterize, &function_b0bfee9cf7345bd8);
}

function private function_4b2cf533c64e04a0(bundle) {
  return bundle.scriptfilename && issubstr(bundle.scriptfilename, "test_mp_bot_cycle_weapons");
}

function private function_b0bfee9cf7345bd8() {
  return ["weaponblueprint"];
}

function private parameterize(datasets) {
  return namespace_918d6135f39a8e07::function_dc598beaf588c3d0(datasets, &namespace_918d6135f39a8e07::function_5b69f10049eb1449);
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

  if(var_c50731bb02d7f496.var_a8f94423d23cf0c0) {
    var_9ac42d0375872dfd = autotests::function_1539d7ad95693374(var_c50731bb02d7f496.var_a8f94423d23cf0c0);

    if(var_9ac42d0375872dfd) {
      player setOrigin(var_9ac42d0375872dfd);
      player setplayerangles((0, 0, 0));
    }
  }

  waitframe();
  botdata = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 50);
  var_ced0759b099ee312 = namespace_7f6baf0172616aef::function_978126f411fc8a11(player, botdata);
  autotests::function_fd908a9139754710(autotests::function_36ed835262a19e53("Bot spawned successfully?", var_ced0759b099ee312, "scripts/autotests/mp/test_mp_bot_cycle_weapons.gsc", 78));
  namespace_1cc82f307d75f2dd::function_2083bbbdfedfe07e(var_c50731bb02d7f496);
  level.autotests.var_2d8db9854390eecd.bot = var_ced0759b099ee312;
  wait 1;
  var_9c3e5f01815e7a47 = (player.angles[1] + 270) % 360;
  var_ced0759b099ee312 setplayerangles((0, var_9c3e5f01815e7a47, 0));
  wait 1;
  var_e586be9e102e7ced = anglesToForward(var_ced0759b099ee312.angles);
  var_ced0759b099ee312 setOrigin(var_ced0759b099ee312.origin - var_e586be9e102e7ced * 15);
  return true;
}

function private function_749fab9fb8e11de7() {
  var_23986f5ff3f49f24 = self.parameters[0];
  weaponinfo = namespace_918d6135f39a8e07::get_weapon_info(var_23986f5ff3f49f24);
  autotests::function_fd908a9139754710(autotests::function_36ed835262a19e53("Is weapon info defined?", weaponinfo, "scripts/autotests/mp/test_mp_bot_cycle_weapons.gsc", 99));
  autotests::function_6e935ecca01c86b3(namespace_918d6135f39a8e07::function_a4a0ea350bfad522(weaponinfo));
  waitframe();
  var_9f7cd68f6f0cdd0f = weapon::buildweapon(weaponinfo.assetname, undefined, undefined, undefined, weaponinfo.variantid);
  autotests::function_fd908a9139754710(autotests::function_36ed835262a19e53("Was weapon created?", var_9f7cd68f6f0cdd0f, "scripts/autotests/mp/test_mp_bot_cycle_weapons.gsc", 105));
  bot = level.autotests.var_2d8db9854390eecd.bot;
  autotests::function_fd908a9139754710(autotests::function_36ed835262a19e53("Is bot still valid?", bot, "scripts/autotests/mp/test_mp_bot_cycle_weapons.gsc", 108));
  var_1b17b562d75924fa = namespace_918d6135f39a8e07::function_2948ff7663eac7da(bot);
  bot namespace_918d6135f39a8e07::function_ab05963c9d40f68c(var_9f7cd68f6f0cdd0f, 1, 2, var_1b17b562d75924fa);
  autotests::function_6e935ecca01c86b3("");
  return false;
}

function private cleanup() {
  namespace_7f6baf0172616aef::kick_all_bots();
}