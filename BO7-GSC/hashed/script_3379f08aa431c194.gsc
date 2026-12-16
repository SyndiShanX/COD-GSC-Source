/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3379f08aa431c194.gsc
**********************************************/

#using script_117af1647d87ca8e;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\utility;
#using scripts\mp\armor;

#namespace namespace_e1cfe1faf9e6c7b7;

function function_5a030dd4450c1448(var_e0643153a905428) {
  return !isDefined(var_e0643153a905428) || var_e0643153a905428 == 0 || var_e0643153a905428 == 5 || var_e0643153a905428 == 10 || var_e0643153a905428 == 9;
}

function event_handler[testautomation] main() {
  test = autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_healing_plating.gsc", #"test", &function_749fab9fb8e11de7, &autotests::function_5c8c87763724c132, &cleanup);
}

function function_749fab9fb8e11de7() {
  autotests_utility::setup();
  function_b5d714e02b35e15e();
  player = autotests_utility_player::get_player();
  autotests::function_4ddb63d6ba60493b("Prematch completed");
  var_e0643153a905428 = player autotests_utility::function_45bd3f7c256d2e0e() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Prematch completed", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_healing_plating.gsc", 25);
  autotests::function_6bea76bb2060a98a("Prematch completed");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  wait 3;
  friendlybot = level.autotests.var_2d8db9854390eecd.friendlybot;

  while(friendlybot isparachuting() || friendlybot isskydiving() || friendlybot isswitchingweapon()) {
    waitframe();
  }

  autotests::function_4ddb63d6ba60493b("Take armor damage?");
  var_e0643153a905428 = function_c256fe19f3f0eea6() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Take armor damage?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_healing_plating.gsc", 38);
  autotests::function_6bea76bb2060a98a("Take armor damage?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Refill armor?");
  var_e0643153a905428 = function_86917b91d89ad05f() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Refill armor?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_healing_plating.gsc", 39);
  autotests::function_6bea76bb2060a98a("Refill armor?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Auto heal?");
  var_e0643153a905428 = function_1af65dd26105a853() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Auto heal?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_healing_plating.gsc", 47);
  autotests::function_6bea76bb2060a98a("Auto heal?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Revive?");
  var_e0643153a905428 = function_53b3abd8282ce302() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Revive?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_healing_plating.gsc", 48);
  autotests::function_6bea76bb2060a98a("Revive?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  wait 3;
  return false;
}

function private function_b5d714e02b35e15e() {
  player = autotests_utility_player::get_player();
  autotests::function_fd908a9139754710(autotests::function_36ed835262a19e53("Player found?", player, "scripts/autotests/mp/test_mp_healing_plating.gsc", 58));
  testposition = level.autotests.var_2d8db9854390eecd.testposition;
  botdata = namespace_7f6baf0172616aef::function_eff1eda5936d8d57(testposition, (0, 90, 0));
  friendlybot = namespace_7f6baf0172616aef::function_e4afe0f2cd6331a6(player.team, botdata);
  namespace_7f6baf0172616aef::function_b080c2f496933394(friendlybot, 0);
  player autotests_utility::change_camera(friendlybot);
  autotests::function_fd908a9139754710(autotests::function_36ed835262a19e53("Friendly bot spawned?", friendlybot, "scripts/autotests/mp/test_mp_healing_plating.gsc", 67));
  level.autotests.var_2d8db9854390eecd.friendlybot = friendlybot;
  standbyposition = level.autotests.var_2d8db9854390eecd.standbyposition;
  angles = vectortoangles(testposition - standbyposition);
  var_f0010f2f186e5e5b = testposition - 20 * vectornormalize2(testposition - standbyposition);
  botdata = namespace_7f6baf0172616aef::function_eff1eda5936d8d57(var_f0010f2f186e5e5b, angles);
  friendlybot = namespace_7f6baf0172616aef::function_e4afe0f2cd6331a6(player.team, botdata);
  autotests::function_fd908a9139754710(autotests::function_36ed835262a19e53("Friendly bot spawned?", friendlybot, "scripts/autotests/mp/test_mp_healing_plating.gsc", 77));
  level.autotests.var_2d8db9854390eecd.var_f19edb2deaf94194 = friendlybot;
}

function private function_c256fe19f3f0eea6() {
  var_22446c3a131ef62 = 100;
  friendlybot = level.autotests.var_2d8db9854390eecd.friendlybot;
  var_bd22f2b49ae28e99 = friendlybot armor::function_7cab715322b410f3();
  var_fc3e8295da03323c = min(var_22446c3a131ef62, var_bd22f2b49ae28e99);
  friendlybot function_63497b77519b2635(var_fc3e8295da03323c);
  autotests::function_fd908a9139754710(autotests::function_e50d1006e5d65c04("Armor reduced", friendlybot.armorhealth, var_bd22f2b49ae28e99 - var_fc3e8295da03323c, "scripts/autotests/mp/test_mp_healing_plating.gsc", 91));
}

function private function_86917b91d89ad05f() {
  friendlybot = level.autotests.var_2d8db9854390eecd.friendlybot;
  var_12e152b69c12adcb = friendlybot armor::function_22290101992e4874();

  if(var_12e152b69c12adcb == 0) {
    friendlybot armor::function_164c824617d7e8d7(1);
  }

  currentarmor = friendlybot.armorhealth;
  var_e391a24e13beb0c4 = armor::function_cb22658f54166b6b();
  friendlybot thread armor::tryusearmor(1);
  friendlybot utility::waittill_notify_or_timeout("insertArmorComplete", 5);
  wait 1;
  autotests::function_fd908a9139754710(autotests::function_e50d1006e5d65c04("Armor equal", friendlybot.armorhealth, currentarmor + var_e391a24e13beb0c4, "scripts/autotests/mp/test_mp_healing_plating.gsc", 112));
}

function private function_1af65dd26105a853() {
  autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("Health regen enabled", !level.healthregendisabled, "scripts/autotests/mp/test_mp_healing_plating.gsc", 117));
  var_e2aa6cbc5fae41e0 = 10;
  friendlybot = level.autotests.var_2d8db9854390eecd.friendlybot;
  var_fc3e8295da03323c = friendlybot.armorhealth + friendlybot.health - var_e2aa6cbc5fae41e0;
  friendlybot function_63497b77519b2635(var_fc3e8295da03323c);
  timetowait = 5 + level.var_ba41819faeaed85c * 0.001 + friendlybot.maxhealth / level.var_6a872024f536a219;
  friendlybot utility::waittill_notify_or_timeout("healed", timetowait);
  autotests::function_fd908a9139754710(autotests::function_e50d1006e5d65c04("Health to max", friendlybot.health, friendlybot.maxhealth, "scripts/autotests/mp/test_mp_healing_plating.gsc", 128));
}

function private function_53b3abd8282ce302() {
  friendlybot = level.autotests.var_2d8db9854390eecd.friendlybot;
  var_f19edb2deaf94194 = level.autotests.var_2d8db9854390eecd.var_f19edb2deaf94194;
  var_fc3e8295da03323c = friendlybot.maxhealth + friendlybot.maxarmorhealth;
  friendlybot function_63497b77519b2635(var_fc3e8295da03323c);
  wait 1;
  targetangles = vectortoangles(friendlybot.origin - var_f19edb2deaf94194.origin);
  var_f19edb2deaf94194 setplayerangles(targetangles + (30, 0, 0));
  var_f19edb2deaf94194 botpressbutton("use", 10);
  friendlybot utility::waittill_notify_or_timeout("last_stand_finished", 15);
  var_f19edb2deaf94194 botclearbutton("use");
  autotests::function_ae5837f8e14d9b71("Not dead", friendlybot.inlaststand, "scripts/autotests/mp/test_mp_healing_plating.gsc", 150);
}

function private function_63497b77519b2635(damage) {
  self dodamage(damage, self.origin, self, self, "MOD_TRIGGER_HURT", undefined, "HITLOC_NONE");
}

function private cleanup() {
  namespace_7f6baf0172616aef::kick_all_bots();
  autotests_utility::cleanup();
  player = autotests_utility_player::get_player();
  player autotests_utility::function_f7d35a857766a465();
  wait 1;
  namespace_5f49e8ddde5637af::function_92d66ed1629b0979(level.autotests.var_2d8db9854390eecd.testposition, 150);
  namespace_5f49e8ddde5637af::function_92d66ed1629b0979(level.autotests.var_2d8db9854390eecd.standbyposition, 150);
}