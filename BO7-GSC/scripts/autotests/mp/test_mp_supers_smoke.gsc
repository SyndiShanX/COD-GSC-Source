/*********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_supers_smoke.gsc
*********************************************************/

#using script_1084adee4715e4bc;
#using script_5419a3cef3ae9d6;
#using script_7ec1ba545eb47163;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\mp\loot\common_item;
#using scripts\mp\supers;

#namespace test_mp_supers_smoke;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_supers_smoke.gsc", #"test", &function_749fab9fb8e11de7, &setup, &cleanup, &parameterize);
}

function private parameterize(datasets) {
  var_634f07bdc32e184f = [];
  autotests_utility::function_8354eb3723f722f4(level.superglobals.staticsuperdata, var_634f07bdc32e184f, 0);
  return var_634f07bdc32e184f;
}

function private setup() {
  autotests::function_5c8c87763724c132();
  autotests_utility::setup();
  player = autotests_utility_player::get_player();
  player function_ffb0711adb6d8d0d();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player is autopiloted?", isautopilot(player), "scripts/autotests/mp/test_mp_supers_smoke.gsc", 37);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  namespace_7f6baf0172616aef::function_4fb9df81793a653a(player, 1);
  testposition = level.autotests.var_2d8db9854390eecd.testposition;

  if(isDefined(testposition)) {
    player setOrigin(testposition);
  }

  autotests::function_4ddb63d6ba60493b("Prematch completed");
  var_e0643153a905428 = player autotests_utility::function_45bd3f7c256d2e0e() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Prematch completed", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_supers_smoke.gsc", 46);
  autotests::function_6bea76bb2060a98a("Prematch completed");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return 1;
}

function private cleanup() {
  player = autotests_utility_player::get_player();
  namespace_7f6baf0172616aef::function_4fb9df81793a653a(player, 0);
  player playerexitautopilotmode();
  level.autotests.var_2d8db9854390eecd.var_f1606a2c8912a00b = undefined;
  level.autotests.var_2d8db9854390eecd.var_80ce77473dcfebd6 = undefined;
  level.autotests.var_2d8db9854390eecd.var_f642f62c776d498f = undefined;
  function_da32653af62cc20e();
  namespace_7f6baf0172616aef::kick_all_bots();
}

function private function_749fab9fb8e11de7() {
  namespace_7f6baf0172616aef::kick_all_bots();
  player = autotests_utility_player::get_player();
  var_15b9adf4a5d0f95c = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 300);
  bot = namespace_7f6baf0172616aef::function_978126f411fc8a11(player, var_15b9adf4a5d0f95c);
  level.autotests.var_2d8db9854390eecd.bot = bot;
  itemref = self.parameters[0];
  var_debef3ce1d37afeb = namespace_d31ca97059ae495f::function_98e7b09d6010ef4b(bot, itemref);

  if(!var_debef3ce1d37afeb.result) {
    return 5;
  }

  autotests::function_4ddb63d6ba60493b("Test super ");
  var_e0643153a905428 = function_dc6f9ade4faa1d46(bot) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test super ", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_supers_smoke.gsc", 79);
  autotests::function_6bea76bb2060a98a("Test super ");
  autotests::function_fd908a9139754710(var_e0643153a905428);
}

function private function_dc6f9ade4faa1d46(bot) {
  superinfo = bot supers_mp::getcurrentsuper();
  usetime = supers_mp::function_5edde74ac0c929eb(superinfo);

  if(usetime > 0) {
    level.autotests.var_2d8db9854390eecd.var_f1606a2c8912a00b = superinfo.staticdata.usetime;
    superinfo.staticdata.usetime = 4;
  }

  var_984b1e514b61cb = bot supers_mp::isusingsuperweapon() ? 5 : 0.1;
  [var_984b1e514b61cb, var_6fa08818546d70c2] = function_977196336ce154e8(bot, superinfo, var_984b1e514b61cb);
  bot botpressbutton("special", var_984b1e514b61cb);
  autotests::function_5a83667c07051e27("Super used?", bot, var_6fa08818546d70c2 ? ["super_started"] : ["super_use_finished", "tactical_super_use_finished", "super_use_finished_lb"], 7, "scripts/autotests/mp/test_mp_supers_smoke.gsc", 100);

  while(!bot isonground()) {
    waitframe();
  }

  wait 2;
  namespace_c7e1f143cd8e975a::function_9902d3be8a6f6a01(bot);
  bot function_da32653af62cc20e(superinfo.staticdata);
  wait 2;
}

function private function_977196336ce154e8(bot, superinfo, var_984b1e514b61cb) {
  superref = superinfo.staticdata.ref;

  switch (superref) {
    case #"hash_63ddedf356a573e5":
      function_8cc8f4285f0e437a(bot, superinfo);
      break;
    case #"hash_8ae4dbe034b7a269":
      function_2f282f9665630662(bot, superinfo);
      break;
    case #"hash_9d04f751326fe182":
      function_d19faa8ee619fa3d(bot, superinfo);
      break;
    case #"hash_d89e93530200ecc0":
      var_984b1e514b61cb = function_9490acc57595a1bd(bot, superinfo);
      break;
    case #"hash_55f2a0f8897850b6":
      var_6fa08818546d70c2 = 1;
      break;
  }

  return [var_984b1e514b61cb, var_6fa08818546d70c2];
}

function private function_8cc8f4285f0e437a(bot, superinfo) {
  level.autotests.var_2d8db9854390eecd.var_80ce77473dcfebd6 = superinfo.staticdata.bundle.var_4a64e6e075d1821b;
  level.autotests.var_2d8db9854390eecd.var_f642f62c776d498f = superinfo.staticdata.bundle.var_1e81197115e9a40e;
  superinfo.staticdata.bundle.var_4a64e6e075d1821b = superinfo.staticdata.usetime - 2;
  superinfo.staticdata.bundle.var_1e81197115e9a40e = superinfo.staticdata.usetime - 2;
}

function private function_2f282f9665630662(bot, superinfo) {
  host = autotests_utility_player::get_player();
  var_4c4812f225a76583 = namespace_7f6baf0172616aef::function_d2bad728e2163c17(bot, 45);
  friendlybot = namespace_7f6baf0172616aef::function_b04d08d80ae08dcb(bot, var_4c4812f225a76583);
  friendlybot common_item::function_bbba261e6fdc7e52(#"gulag_token");
  level.autotests.var_2d8db9854390eecd.friendlybot = friendlybot;
  autotests_utility_player::function_988b6029b82767d5(host, friendlybot, 1);
}

function private function_d19faa8ee619fa3d(bot, superinfo) {
  namespace_7f6baf0172616aef::function_4fb9df81793a653a(bot, 0);
  waitframe();
  bot dodamage(200, bot.origin, bot, bot, "MOD_TRIGGER_HURT", undefined, "HITLOC_NONE");
}

function private function_9490acc57595a1bd(bot, superinfo) {
  namespace_7f6baf0172616aef::function_4fb9df81793a653a(bot, 0);
  waitframe();
  bot dodamage(200, bot.origin, bot, bot, "MOD_TRIGGER_HURT", undefined, "HITLOC_NONE");
  return 5;
}

function private function_da32653af62cc20e(var_49dab4db2a5b9f23) {
  if(var_49dab4db2a5b9f23.ref && var_49dab4db2a5b9f23.usetime) {
    level.superglobals.staticsuperdata[var_49dab4db2a5b9f23.ref].usetime = level.autotests.var_2d8db9854390eecd.var_f1606a2c8912a00b;
  }

  function_403fc9a80ab0fc9d(var_49dab4db2a5b9f23);

  if(common_item::items_isenabled()) {
    item_super::remove_current_super();
  }
}

function private function_403fc9a80ab0fc9d(var_49dab4db2a5b9f23) {
  superref = var_49dab4db2a5b9f23.ref;

  if(superref) {
    switch (superref) {
      case #"hash_63ddedf356a573e5":
        function_ba37b850f2a78517(var_49dab4db2a5b9f23);
        break;
      case #"hash_8ae4dbe034b7a269":
        function_f04ebf0f5acaa99f(var_49dab4db2a5b9f23);
        break;
      case #"hash_9d04f751326fe182":
        function_eb1dcd9366e3a750(var_49dab4db2a5b9f23);
        break;
      case #"hash_d89e93530200ecc0":
        function_eb1dcd9366e3a750(var_49dab4db2a5b9f23);
        break;
    }
  }
}

function private function_ba37b850f2a78517(var_49dab4db2a5b9f23) {
  var_49dab4db2a5b9f23.bundle.var_4a64e6e075d1821b = level.autotests.var_2d8db9854390eecd.var_80ce77473dcfebd6;
  var_49dab4db2a5b9f23.bundle.var_1e81197115e9a40e = level.autotests.var_2d8db9854390eecd.var_f642f62c776d498f;
}

function private function_f04ebf0f5acaa99f(var_49dab4db2a5b9f23) {
  friendlybot = level.autotests.var_2d8db9854390eecd.friendlybot;
  kick(friendlybot getentitynumber());
  level.autotests.var_2d8db9854390eecd.friendlybot = undefined;
}

function private function_eb1dcd9366e3a750(var_49dab4db2a5b9f23) {
  bot = level.autotests.var_2d8db9854390eecd.bot;
  namespace_7f6baf0172616aef::function_4fb9df81793a653a(bot, 1);
}