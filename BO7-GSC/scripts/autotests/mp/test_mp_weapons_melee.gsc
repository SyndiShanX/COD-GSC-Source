/**********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_weapons_melee.gsc
**********************************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\utility;
#using scripts\common\weapon;

#namespace test_mp_weapons_melee;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_weapons_melee.gsc", #"GP", &function_749fab9fb8e11de7, &setup, &cleanup);
}

function private setup() {
  autotests::function_5c8c87763724c132();
  return true;
}

function private function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player has spawned.", isDefined(player), "scripts/autotests/mp/test_mp_weapons_melee.gsc", 27);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  botdata = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 30);
  bot = namespace_7f6baf0172616aef::function_e4afe0f2cd6331a6(undefined, botdata);
  wait 1;
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Could spawn bot1?", isDefined(bot), "scripts/autotests/mp/test_mp_weapons_melee.gsc", 32);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  level.var_a5ecc4fd7d64db7b = 1;
  player.maxhealth = 6000;
  player.health = 6000;
  autotests::function_4ddb63d6ba60493b("getMeleeWeapons");
  var_e0643153a905428 = getMeleeWeapons() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("getMeleeWeapons", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_weapons_melee.gsc", 40);
  autotests::function_6bea76bb2060a98a("getMeleeWeapons");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  wait 1;
  autotests::function_4ddb63d6ba60493b("bot_gun_butt_player");
  var_e0643153a905428 = bot_gun_butt_player(bot, player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("bot_gun_butt_player", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_weapons_melee.gsc", 42);
  autotests::function_6bea76bb2060a98a("bot_gun_butt_player");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  wait 2;
  autotests::function_4ddb63d6ba60493b("bot_equip_and_use_melee_weapons");
  var_e0643153a905428 = bot_equip_and_use_melee_weapons(bot, player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("bot_equip_and_use_melee_weapons", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_weapons_melee.gsc", 44);
  autotests::function_6bea76bb2060a98a("bot_equip_and_use_melee_weapons");
  autotests::function_fd908a9139754710(var_e0643153a905428);
}

function private cleanup() {
  namespace_7f6baf0172616aef::kick_all_bots();
}

function private bot_gun_butt_player(bot, player) {
  bot_melee_player(bot, player);
}

function private bot_equip_and_use_melee_weapons(bot, player) {
  weaponlist = level.autotests.var_2d8db9854390eecd.weaponlist;
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Are there melee weapons to test? " + weaponlist.size, weaponlist.size > 0, "scripts/autotests/mp/test_mp_weapons_melee.gsc", 60);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  foreach(weapon in weaponlist) {
    newweapon = weapon::getweaponrootname(weapon);
    newweaponobj = weapon::buildweapon(newweapon);

    if(newweaponobj == level.weaponnone) {
      continue;
    }

    currweapon = bot getcurrentweapon();
    bot utility::callsharedfunc(#"hash_f10502ba9a1e39b7", #"dropitem", currweapon);
    waitframe();
    bot giveweapon(newweaponobj);
    bot switchtoweaponimmediate(newweaponobj);
    autotests::function_6e935ecca01c86b3(newweaponobj.basename);
    var_63a718d91714219d = autotests::function_d84657f448aaeef6("Can equip weapon?", 1, "scripts/autotests/mp/test_mp_weapons_melee.gsc", 79);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    wait 3;
    activeweapon = [];
    activeweapon[activeweapon.size] = bot getcurrentweapon();
    autotests::function_4ddb63d6ba60493b("bot_melee_player");
    var_e0643153a905428 = bot_melee_player(bot, player) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("bot_melee_player", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_weapons_melee.gsc", 86);
    autotests::function_6bea76bb2060a98a("bot_melee_player");
    autotests::function_fd908a9139754710(var_e0643153a905428);
    droppedweapons = getweaponarrayinradius(bot.origin, 150);
    utility::array_delete(droppedweapons);
    waitframe();
    autotests::function_6e935ecca01c86b3("");
  }
}

function private bot_melee_player(bot, player) {
  var_24c1af1c78490d23 = player getplayerangles();
  targetangles = vectortoangles(player.origin - bot.origin + (0, 0, 5));
  bot setplayerangles(targetangles);
  var_7261570af9133bf5 = player.health;
  bot namespace_7f6baf0172616aef::function_aaa2288bee31d766("melee", 1, 0.5);
  endhealth = player.health;
  damagedone = var_7261570af9133bf5 - endhealth;
  autotests::function_e4e4ff06e5a9c612("Melee Damage Done? " + damagedone, endhealth, var_7261570af9133bf5, "scripts/autotests/mp/test_mp_weapons_melee.gsc", 108);
  player.health = var_7261570af9133bf5;
  wait 0.5;
  player setplayerangles(var_24c1af1c78490d23);
}

function private getMeleeWeapons() {
  weaponlist = [];

  foreach(key, _ in level.weaponmapdata) {
    if(issubstr(key, "_zombie_") || issubstr(key, "climbfists") || issubstr(key, "bloodstone")) {
      continue;
    }

    if(issubstr(key, "_me_")) {
      weaponlist[weaponlist.size] = key;
    }
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("There are melee weapons to use.", weaponlist.size > 0, "scripts/autotests/mp/test_mp_weapons_melee.gsc", 134);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  level.autotests.var_2d8db9854390eecd.weaponlist = weaponlist;
}