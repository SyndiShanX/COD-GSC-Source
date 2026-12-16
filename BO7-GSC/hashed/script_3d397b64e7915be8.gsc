/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3d397b64e7915be8.gsc
**********************************************/

#using script_219cc48e66fc9e6c;
#using scripts\mp\killstreaks\killstreakdeploy.gsc;
#using scripts\mp\loot\common_item_database.gsc;
#using script_5419a3cef3ae9d6;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\equipment;
#using scripts\mp\killstreaks\killstreaks;
#using scripts\mp\loot\common_item;
#using scripts\mp\supers;
#using scripts\mp\utility\killstreak_utility;

#namespace namespace_c698d88810145e73;

function function_5a030dd4450c1448(var_e0643153a905428) {
  return !isDefined(var_e0643153a905428) || var_e0643153a905428 == 0 || var_e0643153a905428 == 5 || var_e0643153a905428 == 10 || var_e0643153a905428 == 9;
}

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_bot_kfe.gsc", #"ai", &function_749fab9fb8e11de7, &setup, &cleanup, &parameterize);
}

function function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();
  testposition = level.autotests.var_2d8db9854390eecd.testposition;

  if(isDefined(testposition)) {
    player setOrigin(testposition);
  }

  autotests::function_4ddb63d6ba60493b("Prematch completed");
  var_e0643153a905428 = player autotests_utility::function_45bd3f7c256d2e0e() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Prematch completed", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_bot_kfe.gsc", 49);
  autotests::function_6bea76bb2060a98a("Prematch completed");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_ca2fe6f7dc9f8ae1();
  itemref = self.parameters[0];
  return function_2b6e09ff2a07297d(itemref);
}

function private setup() {
  autotests::function_5c8c87763724c132();
  autotests_utility::setup();

  if(!level.autotests.var_2d8db9854390eecd.godmode) {
    adddebugcommand("<dev string:x24>");

    level.autotests.var_2d8db9854390eecd.godmode = 1;
  }

  autotests::function_236bde2f214dc486(@ "hash_9566359f0d260f0b", 3);
  level.autotests.var_2d8db9854390eecd.var_e3b940c5c06515c5 = level.var_3ae65906471f25f5;
  level.var_3ae65906471f25f5 = 0;
  var_1e9cdd9c40f70f04 = [];
  var_1e9cdd9c40f70f04["super_tac_cover"] = #"tactical_cover";
  var_1e9cdd9c40f70f04["sentry_gun"] = #"sentry_gun";
  level.autotests.var_2d8db9854390eecd.var_1e9cdd9c40f70f04 = var_1e9cdd9c40f70f04;
  return true;
}

function private cleanup() {
  autotests_utility::cleanup();

  adddebugcommand("<dev string:x24>");

  level.autotests.var_2d8db9854390eecd.godmode = 0;
  level.autotests.var_2d8db9854390eecd.var_1e9cdd9c40f70f04 = undefined;
  level.autotests.var_2d8db9854390eecd.var_f1606a2c8912a00b = undefined;
  level.autotests.var_2d8db9854390eecd.var_80ce77473dcfebd6 = undefined;
  level.autotests.var_2d8db9854390eecd.var_f642f62c776d498f = undefined;
  level.var_3ae65906471f25f5 = level.autotests.var_2d8db9854390eecd.var_e3b940c5c06515c5;
  bot = level.autotests.var_2d8db9854390eecd.bot;

  if(bot) {
    namespace_7f6baf0172616aef::function_4fb9df81793a653a(bot, 0);
    bot function_3a7598d6982eb648(0);
    bot callback::remove(#"player_item_pickup", &function_64f32ebf873432a8);
    function_e59fa4f0ba582c3d(bot.origin, 250);
    function_da32653af62cc20e(bot);
    function_150c58e3f2da480a(bot);
  }

  namespace_7f6baf0172616aef::kick_all_bots();
}

function private parameterize(datasets) {
  var_6be0959b25d6f093 = getDvar(@ "hash_bea79a04750e5cbb", "<dev string:x28>");

  if(var_6be0959b25d6f093 != "<dev string:x28>") {
    return [var_6be0959b25d6f093];
  }

  var_546c558fca86f4fe = namespace_5825a3960e2002fb::function_d7fbf95af74b10e9();
  var_634f07bdc32e184f = [];
  namespace_5825a3960e2002fb::function_8354eb3723f722f4(level.superglobals.staticsuperdata, var_634f07bdc32e184f);
  namespace_5825a3960e2002fb::function_8354eb3723f722f4(var_546c558fca86f4fe, var_634f07bdc32e184f);
  namespace_5825a3960e2002fb::function_8354eb3723f722f4(level.streakglobals.streakbundles, var_634f07bdc32e184f);
  return var_634f07bdc32e184f;
}

function private function_64f32ebf873432a8(params) {
  self notify(#"item_obtained");
}

function private function_ca2fe6f7dc9f8ae1() {
  namespace_7f6baf0172616aef::kick_all_bots();
  bot = function_bb1aa34c8ac844f4();
  autotests::function_fd908a9139754710(autotests::function_36ed835262a19e53("Bot spawned?", bot, "scripts/autotests/mp/test_mp_bot_kfe.gsc", 138));
  namespace_7f6baf0172616aef::function_4fb9df81793a653a(bot, 1);
  bot function_3a7598d6982eb648(1);
  namespace_7f6baf0172616aef::function_b080c2f496933394(bot, 0);

  if(!bot callback::exists(#"player_item_pickup", &function_64f32ebf873432a8)) {
    bot callback::add(#"player_item_pickup", &function_64f32ebf873432a8);
  }

  level.autotests.var_2d8db9854390eecd.bot = bot;
  autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("Bot is valid(Not spectator)?", bot.team != "spectator" && bot.sessionstate != "spectator", "scripts/autotests/mp/test_mp_bot_kfe.gsc", 154));
}

function private function_bb1aa34c8ac844f4() {
  host = autotests_utility_player::get_player();
  bot = function_9df201ff3ad0f0fa(host);

  if(!isDefined(bot)) {
    var_15b9adf4a5d0f95c = namespace_7f6baf0172616aef::function_d2bad728e2163c17(host, 45);
    bot = namespace_7f6baf0172616aef::function_978126f411fc8a11(host, var_15b9adf4a5d0f95c);

    if(!bot.hasspawned) {
      level utility::waittill_any_timeout(5, "player_spawned", bot);
    }

    bot = function_9df201ff3ad0f0fa(host);
  }

  if(isDefined(bot)) {
    var_92458100d71aa823 = bot function_4184c0b177248624();
    bot setplayerangles((0, var_92458100d71aa823, 0));
  }

  return bot;
}

function private function_9df201ff3ad0f0fa(host) {
  var_d45e0fbb266f3b6d = undefined;

  foreach(player in level.players) {
    if(isbot(player) && isalive(player)) {
      var_d45e0fbb266f3b6d = player;
      break;
    }
  }

  if(!isDefined(var_d45e0fbb266f3b6d)) {
    return;
  }

  setDvar(@ "bot_notarget", 1);
  var_d45e0fbb266f3b6d botsetflag("disable_all_ai", 0);
  var_d45e0fbb266f3b6d botsetflag("disable_movement", 1);
  var_d45e0fbb266f3b6d botsetflag("disable_rotation", 1);
  var_b1afedc082611f3b = 300;
  var_d45e0fbb266f3b6d setvelocity((0, 0, 0));
  angles = host getplayerangles();
  var_6e3d5131d1226d09 = (0, angles[1], angles[2]);
  forward = anglesToForward(var_6e3d5131d1226d09);
  botpos = host.origin + forward * var_b1afedc082611f3b;
  var_d45e0fbb266f3b6d setOrigin(botpos);
  var_252efb466b297e14 = vectortoangles(forward * -1);
  var_d45e0fbb266f3b6d setplayerangles(var_252efb466b297e14);
  return var_d45e0fbb266f3b6d;
}

function private function_4184c0b177248624() {
  var_12e4826f33a13f8 = 200;
  var_83501e5ef3767fa0 = 360;
  var_d6cd86e34e14db1d = 12;
  var_b9db47088b1cc25f = var_83501e5ef3767fa0 / var_d6cd86e34e14db1d;
  start_pos = self getEye();
  angle = self getplayerangles()[1];
  max_dist = undefined;
  var_c7dee087a5c399d5 = angle;

  for(angleindex = 0; angleindex < var_d6cd86e34e14db1d; angleindex++) {
    offset = (var_12e4826f33a13f8 * cos(angle), var_12e4826f33a13f8 * sin(angle), 0);
    end_pos = start_pos + offset;
    result = trace::ray_trace(start_pos, end_pos, level.players);

    if(result["hittype"] == "hittype_none") {
      return angle;
    }

    dist = result["fraction"] * var_12e4826f33a13f8;

    if(!isDefined(max_dist) || dist > max_dist) {
      max_dist = dist;
      var_c7dee087a5c399d5 = angle;
    }

    angle = (angle + var_b9db47088b1cc25f) % var_83501e5ef3767fa0;
  }

  return var_c7dee087a5c399d5;
}

function private function_2b6e09ff2a07297d(itemref) {
  bot = level.autotests.var_2d8db9854390eecd.bot;

  if(common_item::items_isenabled()) {
    itembundle = common_item::function_cf68ad18114498b2(itemref);

    if(!isDefined(itembundle)) {
      autotests::function_9b1a7c6c9511053d("Item bundle not found for ref: " + itemref);
      return 5;
    }

    itemtype = common_item::function_16e8c106491eeaca(itembundle);
    bundlename = common_item_database::function_a4f0a21951180013(itemref);
    autotests::function_6e935ecca01c86b3(itemref);
    item = common_item::function_77600f92048df72d(itembundle, itembundle.spawncount);
    bot common_item::function_2b5e2ff57d5f392(item, 0, 0, bundlename, itembundle, itemtype);
    bot utility::waittill_any_timeout(1, "item_obtained");
  } else {
    if(isstartstr(itemref, "super_")) {
      itemtype = "super";
      bot utility::callsharedfunc(#"supers", #"givesuper", itemref, 0, 1);
    } else if(isstartstr(itemref, "equip_")) {
      itemtype = equipment_mp::isequipmenttactical(itemref) ? "tactical" : "lethal";
      bot utility::callsharedfunc(#"equipment", #"giveequipment", itemref, equipment_mp::getdefaultslot(itemref));
    } else {
      itemtype = "killstreak";
      bot utility::callsharedfunc(#"killstreak", #"awardkillstreak", itemref);
    }

    wait 0.5;
  }

  switch (itemtype) {
    case #"hash_339227cb650975db":
    case #"hash_850999d7864fa3b4":
      result = function_5d23f1300f341e55(bot, itemref);
      break;
    case #"hash_e534fd8ec73eafb4":
      result = function_dc6f9ade4faa1d46(bot);
      break;
    case #"hash_1cac65e1b8bf24a7":
      result = function_ace3106c27d4ac95(bot);
      break;
    default:
      autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("Wrong item type: " + itemtype, 0, "scripts/autotests/mp/test_mp_bot_kfe.gsc", 316));
      break;
  }

  autotests::function_6e935ecca01c86b3("");
  return result;
}

function private function_7579128091d0d9ca() {
  self notify("2c4141c136cd7173");
  self endon("2c4141c136cd7173");
  level endon(#"hash_25d3074aa8a80d9b");
  autotests_utility::flag_clear("killstreak_use_test_checked");
  autotests::function_fd908a9139754710(autotests::function_5a83667c07051e27("Use successfully?", self, ["streak_activated"], 20, "scripts/autotests/mp/test_mp_bot_kfe.gsc", 329));
  autotests_utility::flag_set("killstreak_use_test_checked");
}

function private function_83eaa9caf40fe65a(streakitem, killstreakslot) {
  self notify("d88c7da4d2447901");
  self endon("d88c7da4d2447901");
  level endon(#"hash_25d3074aa8a80d9b");
  result = killstreaks::triggerkillstreak(streakitem, killstreakslot);

  if(!result) {
    autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("Killstreak failed to trigger", 0, "scripts/autotests/mp/test_mp_bot_kfe.gsc", 343));
  }
}

function private function_ace3106c27d4ac95(bot) {
  killstreakslot = common_item::items_isenabled() ? 1 : 0;
  streakitem = bot killstreaks::getkillstreakinslot(killstreakslot);
  autotests::function_fd908a9139754710(autotests::function_36ed835262a19e53("In slot " + killstreakslot + "?", streakitem, "scripts/autotests/mp/test_mp_bot_kfe.gsc", 351));

  if(!streakitem.available) {
    autotests::function_9b1a7c6c9511053d("Streak unavailable: " + streakitem.streakname);
    return 5;
  }

  var_17180d6e00540903 = bot killstreaks::getkillstreaksetupinfo(streakitem.streakname);
  function_5c990630ff75e1e3(bot, streakitem);
  autotests::function_fd908a9139754710(autotests::function_36ed835262a19e53("Found in level.killstreakSetups?", var_17180d6e00540903, "scripts/autotests/mp/test_mp_bot_kfe.gsc", 360));
  autotests::function_fd908a9139754710(autotests::function_e4dbfc06e59fa0cb("Found in level.streakGlobals.streakIndexByRef?", killstreak_utility::getkillstreakindex(streakitem.streakname), -1, "scripts/autotests/mp/test_mp_bot_kfe.gsc", 361));
  var_2875ae26d6f7d960 = bot.var_8371af86d4691b34;
  bot thread function_7579128091d0d9ca();
  bot thread function_83eaa9caf40fe65a(streakitem, killstreakslot);
  wait 1;

  if(level.var_4295719b442b453d[streakitem.streaksetupinfo.weaponname]) {
    if(bot.currentweapon.basename == streakitem.streaksetupinfo.weaponname) {
      autotests::function_9b1a7c6c9511053d("Killstreak Weapon Equipped");
    } else {
      autotests::function_fd908a9139754710(autotests::function_5a83667c07051e27("Killstreak Weapon Equipped?", bot, ["weapon_change"], 2, "scripts/autotests/mp/test_mp_bot_kfe.gsc", 380));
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
      autotests::function_fd908a9139754710(autotests::function_e50d1006e5d65c04("Shot all ammo?", bot getcurrentweaponclipammo(), 0, "scripts/autotests/mp/test_mp_bot_kfe.gsc", 423));
    }
  } else {
    bot botpressbutton("ADS", 2);
    bot botpressbutton("ATTACK", 2);
  }

  wait 3;
  autotests_utility::flag_wait_or_timeout("killstreak_use_test_checked", 10);
  bundle = level.autotests.var_2d8db9854390eecd.bundle;

  if(bundle.var_3f9dc73971c14302) {
    autotests::function_fd908a9139754710(autotests::function_e4dbfc06e59fa0cb("Splash showed?", var_2875ae26d6f7d960, bot.var_8371af86d4691b34, "scripts/autotests/mp/test_mp_bot_kfe.gsc", 441));
  }

  function_e59fa4f0ba582c3d(bot.origin, 250);
  function_150c58e3f2da480a(bot, streakitem);
}

function private function_de891c2378f1711e(bot) {
  self notify("bf2d8ba780465250");
  self endon("bf2d8ba780465250");
  level endon(#"hash_25d3074aa8a80d9b");
  bot endon(#"hash_44047969bfdb0112");

  while(true) {
    bot botpressbutton("ADS");
    waitframe();
  }
}

function private function_e59fa4f0ba582c3d(location, radius) {
  var_1e9cdd9c40f70f04 = level.autotests.var_2d8db9854390eecd.var_1e9cdd9c40f70f04;
  scriptables = getscriptablearrayinradius(undefined, undefined, location, radius);

  foreach(player in level.players) {
    scriptables = arrayremove(scriptables, player);
  }

  var_455b57bff82f1114 = 0;

  foreach(scriptable in scriptables) {
    var_5a301662d34d6faf = function_54ccde962402e403(scriptable);

    if(var_5a301662d34d6faf && var_1e9cdd9c40f70f04[var_5a301662d34d6faf]) {
      scriptable utility::callsharedfunc(var_1e9cdd9c40f70f04[var_5a301662d34d6faf], #"destroy");
      var_455b57bff82f1114 = 1;
      continue;
    }

    scriptable delete();
  }

  if(var_455b57bff82f1114) {
    wait 2;
  }
}

function private function_54ccde962402e403(scriptable) {
  if(scriptable.superref) {
    return scriptable.superref;
  }

  if(scriptable.streakname) {
    return scriptable.streakname;
  }
}

function private function_150c58e3f2da480a(player, streakitem) {
  player killstreakdeploy::streakdeploy_cancelalldeployments();
  function_89b925806f8b8f7a(player, streakitem);
}

function private function_5d23f1300f341e55(bot, itemref) {
  slot = equipment_mp::getdefaultslot(itemref);
  autotests::function_fd908a9139754710(autotests::function_36ed835262a19e53("Has default slot?", slot, "scripts/autotests/mp/test_mp_bot_kfe.gsc", 516));
  button = equipment_mp::isequipmenttactical(itemref) ? "tactical" : "lethal";
  bot botpressbutton(button);
  autotests::function_fd908a9139754710(autotests::function_5a83667c07051e27("Equipment used?", level, ["equipment_used_" + bot.team], 5, "scripts/autotests/mp/test_mp_bot_kfe.gsc", 521));
  wait 2;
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
  autotests::function_5a83667c07051e27("Super used?", bot, var_6fa08818546d70c2 ? ["super_started"] : ["super_use_finished", "tactical_super_use_finished", "super_use_finished_lb"], 7, "scripts/autotests/mp/test_mp_bot_kfe.gsc", 545);

  while(!bot isonground()) {
    waitframe();
  }

  wait 2;
  function_e59fa4f0ba582c3d(bot.origin, 250);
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

function private function_5c990630ff75e1e3(bot, streakitem) {
  switch (streakitem.streakname) {
    case #"hash_b0491209df7b4b5c":
      var_99a07803a8e39483 = bot getplayerangles();
      bot setplayerangles((45, var_99a07803a8e39483[1], var_99a07803a8e39483[2]));
      break;
  }
}

function private function_89b925806f8b8f7a(player, streakitem) {}