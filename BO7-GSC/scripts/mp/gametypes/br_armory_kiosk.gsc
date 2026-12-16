/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\br_armory_kiosk.gsc
****************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\loot\common_inventory.gsc;
#using script_263974019a8ba3fa;
#using script_2d9d24f7c63ac143;
#using script_3583ff375ab3a91e;
#using scripts\mp\loot\common_kiosk.gsc;
#using scripts\mp\currency.gsc;
#using script_3c9b67071a28b0ed;
#using scripts\mp\structspawnconfig.gsc;
#using script_67cc94c07ab18d3a;
#using scripts\mp\utility\train_utility.gsc;
#using script_b7a9ce0a2282b79;
#using scripts\common\ae_utility;
#using scripts\common\damage_effects;
#using scripts\common\gasmask;
#using scripts\common\omnvar_utility;
#using scripts\common\script;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_airdrop;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_interact;
#using scripts\common\vehicle_spawn;
#using scripts\killstreaks\emp;
#using scripts\mp\armor;
#using scripts\mp\bots\bots_util;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\challenges;
#using scripts\mp\class;
#using scripts\mp\damagefeedback;
#using scripts\mp\equipment;
#using scripts\mp\flags;
#using scripts\mp\gametypes\barter_system;
#using scripts\mp\gametypes\br;
#using scripts\mp\gametypes\br_analytics;
#using scripts\mp\gametypes\br_circle;
#using scripts\mp\gametypes\br_circle_util;
#using scripts\mp\gametypes\br_contract_manager;
#using scripts\mp\gametypes\br_extract_quest;
#using scripts\mp\gametypes\br_gametype_dmz;
#using scripts\mp\gametypes\br_gametype_truckwar;
#using scripts\mp\gametypes\br_gametypes;
#using scripts\mp\gametypes\br_pickups;
#using scripts\mp\gametypes\br_plunder;
#using scripts\mp\gametypes\br_public;
#using scripts\mp\gametypes\br_publicevents;
#using scripts\mp\gametypes\br_quest_util;
#using scripts\mp\gametypes\br_spawnrespawn;
#using scripts\mp\gametypes\br_spectate;
#using scripts\mp\gametypes\br_strongholds;
#using scripts\mp\gametypes\br_weapons;
#using scripts\mp\gametypes\dmz_logging;
#using scripts\mp\hud_message;
#using scripts\mp\killstreaks\killstreaks;
#using scripts\mp\killstreaks\mapselect;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\menus;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\parachute;
#using scripts\mp\perks\perkpackage;
#using scripts\mp\poi;
#using scripts\mp\supers;
#using scripts\mp\teams;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\inventory_utility;
#using scripts\mp\utility\loot;
#using scripts\mp\utility\lower_message;
#using scripts\mp\utility\perk;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\points;
#using scripts\mp\utility\streamhint;
#using scripts\mp\utility\teams;
#using scripts\mp\utility\trigger;

#namespace br_armory_kiosk;

function autoexec main() {
  utility::registersharedfunc(#"hash_d2bd141a0077e2dc", #"init", &init);
  utility::registersharedfunc(#"hash_d2bd141a0077e2dc", #"hash_a15f6baadf2003f7", &armorykioskused);
}

function init() {
  if(isDefined(level.br_armory_kiosk_enabled)) {
    return;
  }

  if(common_kiosk::function_5274212108b240d3()) {
    return;
  }

  level.br_armory_kiosk = spawnStruct();
  level.br_armory_kiosk.scriptables = [];
  level.br_armory_kiosk_enabled = getdvarint(@ "scr_br_armory_kiosk", 1) != 0;
  level.var_404ea9eccfe34893 = getDvar(@ "br_buy_station", "purchases");
  level.var_e24e08c324e9207 = getdvarint(@ "hash_32c09327627c883c", 0);
  level.var_165e6c1983396b21 = getdvarint(@ "hash_e024cf932ef753dc", 0);
  level.var_4c5c7ff20886e361 = getdvarint(@ "scr_br_kiosk_perk_package_enabled", 0);
  level.br_armory_kiosk.var_e253c9f921155d75 = getdvarint(@ "hash_95d75e4aac93c20d", 0);
  level.br_armory_kiosk.var_7249d71eaa3b2001 = getdvarint(@ "hash_650073c7a7222ae2", 138);
  level.var_7a972ebbd8010f53 = common_kiosk::function_9d041619b6fccf18(level.var_c34be33e996e31b7);

  if(br_gametypes::isfeaturedisabled(#"kiosk")) {
    level.br_armory_kiosk_enabled = 0;

    if(bots_util::function_deef484b5b3a3977()) {
      level.var_6a8e88d5a8429194.var_d52cfd7261c25075 = 0;
    }

    return;
  }

  if(bots_util::function_deef484b5b3a3977()) {
    level.var_6a8e88d5a8429194.var_d52cfd7261c25075 = level.br_armory_kiosk_enabled;
  }

  if(level.br_armory_kiosk_enabled) {
    function_83ef16e2ed3df2d();
    scriptable::scriptable_addusedcallback(&armorykioskused);
    scriptable::scriptable_addautousecallback(&armorykioskused);
    thread init_ssc();
    level.var_85fce9bda77a32d0 = getdvarint(@ "br_kiosk_itemdrop_spawn_override", 1);
    level.var_6f7fce2d77242e55 = getdvarfloat(@ "hash_624b1f6964c696d", 180);
    level.randomanglemax = getdvarfloat(@ "hash_69c62cae4d7929c9", 10);
    level.var_dfb7dbe3ef594e3 = getdvarfloat(@ "hash_9c3612143e0ad401", 1);
    level.var_a10d8c5e946fd9c1 = getdvarint(@ "hash_1b89015decb21663", 1) == 1;
    _initsalesdiscount();
    _parsepurchaseitemtables();
    function_d899ffec8781bcd0();
    function_658aed92b9e1a408();
    level thread _watchforcircleclosure();

    level thread function_93c45949deab67bb();

    level.var_65f58b7fd405d30b = &function_65f58b7fd405d30b;
    level.var_3317f1328e7e9df3 = &function_3317f1328e7e9df3;
    br_circle::registercirclecallbacks(4, &dangercircletick, &dangermulticircletick, &function_41cde127b379593, &disableallarmorykiosks);
    utility::flag_set("br_kiosk_initialized");
  }
}

function init_ssc() {
  level endon(#"game_ended");
  utility::flag_wait("ssc_initialized");
  structspawnconfig::function_7418a260adaec05("buy_station", &function_139d58d75da4222);
  structspawnconfig::function_8c0a09968efe9138("buy_station", &function_5ef1ab9c14067db2);
  structspawnconfig::function_36050499b5f48983("buy_station", &function_65bac696ddb8beb5);
}

function _initsalesdiscount() {
  var_172087af8ec2b28f = getdvarint(@ "br_kiosk_sales_discount", 0);
  level.br_armory_kiosk.sales_discount = int(clamp(var_172087af8ec2b28f, 0, 100));
  var_d8a5a5da4d701645 = getDvar(@ "br_kiosk_sales_discount_items", "");
  level.br_armory_kiosk.sales_discount_items = strtok(var_d8a5a5da4d701645, ",");
  var_8c37e26addda8a2b = 20;
  var_b5b18fca0c65fe7e = level.br_armory_kiosk.sales_discount % var_8c37e26addda8a2b;

  if(var_b5b18fca0c65fe7e > 0) {
    var_3ab2061dcf438d04 = int(floor(level.br_armory_kiosk.sales_discount / var_8c37e26addda8a2b) * var_8c37e26addda8a2b);
    var_e6e4355cb8b3a32e = var_b5b18fca0c65fe7e / var_8c37e26addda8a2b >= 0.5;

    if(var_e6e4355cb8b3a32e) {
      var_3ab2061dcf438d04 += var_8c37e26addda8a2b;
    }

    level.br_armory_kiosk.sales_discount = int(var_3ab2061dcf438d04);
  }

  if(var_172087af8ec2b28f != level.br_armory_kiosk.sales_discount) {
    setDvar(@ "br_kiosk_sales_discount", level.br_armory_kiosk.sales_discount);
    assertmsg("<dev string:x24>" + var_172087af8ec2b28f + "<dev string:x44>" + level.br_armory_kiosk.sales_discount + "<dev string:x6f>");
  }
}

function _applysalesdiscount(originalprice, discount) {
  if(!isDefined(discount) || discount == 0) {
    return originalprice;
  } else if(discount == 100) {
    return 0;
  }

  fraction = (100 - discount) * 0.01;
  return int(floor(originalprice * fraction + 0.5));
}

function function_b2b8b8e2eedcc21d(kiosk, var_317f3ab12fa62d40) {
  var_28af1a6126e00278 = function_ee19003dc90a6734(kiosk);

  if(level.var_e298f874f79103ed && !isDefined(kiosk)) {
    var_f77bef28b1b355df = getomnvar("ui_br_quick_buystation");

    if(var_f77bef28b1b355df >= 0) {
      var_28af1a6126e00278 = var_f77bef28b1b355df;
    }
  }

  if(!isDefined(var_28af1a6126e00278)) {
    var_28af1a6126e00278 = level.var_7a972ebbd8010f53;
  }

  var_a422f070ea31a5a0 = function_d032047b4d39b355(kiosk);

  if(!isDefined(var_28af1a6126e00278)) {
    var_a422f070ea31a5a0 = level.var_7a972ebbd8010f53;
  }

  allbuys = arraycombine(level.var_cd084a943bd584cf, level.var_ef21d9e3b9a382c8);

  foreach(var_8dab69edc4228476 in allbuys) {
    if(var_8dab69edc4228476["index"] == var_28af1a6126e00278) {
      var_a5c448d707ffda75 = var_8dab69edc4228476["items"];

      if(isDefined(var_a5c448d707ffda75[var_317f3ab12fa62d40])) {
        return true;
      }

      break;
    }
  }

  foreach(weapondata in level.var_b60df4c8e09fbe23) {
    if(weapondata["index"] == var_a422f070ea31a5a0) {
      weaponitemdata = weapondata["items"];

      if(isDefined(weaponitemdata[var_317f3ab12fa62d40])) {
        return true;
      }

      break;
    }
  }

  return false;
}

function function_d2fc541046c37ab4(kiosk) {
  if(getdvarint(@ "hash_8bd31284e87b0865", 1) == 0) {
    return false;
  }

  if(!(isDefined(kiosk) && isDefined(kiosk.index))) {
    return false;
  }

  if(getdvarint(@ "hash_5f15a3e117466c52", 0) == 1) {
    kiosk.overrideindex = undefined;
    kiosk.var_15a1ac5dcc500532 = undefined;
  }

  var_3d4f914b2d061fef = getsystemtime();

  if(!isDefined(kiosk.overrideindex) && isDefined(level.var_cd084a943bd584cf) && level.var_cd084a943bd584cf.size > 0) {
    var_28af1a6126e00278 = (kiosk.index + var_3d4f914b2d061fef) % level.var_cd084a943bd584cf.size;
    var_936de46d0ea2c1fc = level.var_cd084a943bd584cf[var_28af1a6126e00278];
    kiosk.overrideindex = var_936de46d0ea2c1fc["index"];
  }

  if(!isDefined(kiosk.var_15a1ac5dcc500532) && isDefined(level.var_b60df4c8e09fbe23) && level.var_b60df4c8e09fbe23.size > 0) {
    var_d643c0be2e002913 = (kiosk.index + var_3d4f914b2d061fef) % level.var_b60df4c8e09fbe23.size;
    var_ee855171605e51cd = level.var_b60df4c8e09fbe23[var_d643c0be2e002913];
    kiosk.var_15a1ac5dcc500532 = var_ee855171605e51cd["index"];
  }

  return true;
}

function function_ee19003dc90a6734(kiosk) {
  if(!function_d2fc541046c37ab4(kiosk)) {
    return;
  }

  found = 0;
  buystations = arraycombine(level.var_cd084a943bd584cf, level.var_ef21d9e3b9a382c8);

  foreach(var_8dab69edc4228476 in buystations) {
    if(var_8dab69edc4228476["index"] == kiosk.overrideindex) {
      found = 1;
      break;
    }
  }

  if(!found) {
    function_b1b75e4a51094d62(kiosk.overrideindex);
  }

  return kiosk.overrideindex;
}

function function_d032047b4d39b355(kiosk) {
  if(!function_d2fc541046c37ab4(kiosk)) {
    return;
  }

  return kiosk.var_15a1ac5dcc500532;
}

function function_4563779f87eaade6(kiosk) {
  if(getdvarint(@ "hash_b0634929cd39973b", 1) == 0) {
    return false;
  }

  if(!(isDefined(kiosk) && isDefined(kiosk.index))) {
    return false;
  }

  if(!isDefined(level.var_cd084a943bd584cf)) {
    return false;
  }

  var_ff9868b785ff9ce3 = function_ee19003dc90a6734(kiosk);

  if(!isDefined(var_ff9868b785ff9ce3)) {
    return false;
  }

  if(!isDefined(level.var_7fb7160d09d1ef50)) {
    level.var_7fb7160d09d1ef50 = [];
  }

  if(isDefined(level.var_7fb7160d09d1ef50[kiosk.index]) && level.var_7fb7160d09d1ef50[kiosk.index].defindex == var_ff9868b785ff9ce3) {
    return true;
  }

  buystations = arraycombine(level.var_cd084a943bd584cf, level.var_ef21d9e3b9a382c8);

  foreach(var_8dab69edc4228476 in buystations) {
    if(var_8dab69edc4228476["index"] == var_ff9868b785ff9ce3) {
      var_7fb7160d09d1ef50 = spawnStruct();
      var_7fb7160d09d1ef50.defindex = var_ff9868b785ff9ce3;
      var_7fb7160d09d1ef50.stock = [];

      foreach(var_5016f46d98f3477c, var_e485a4d261fe5c1a in var_8dab69edc4228476["items"]) {
        var_7fb7160d09d1ef50.stock[var_5016f46d98f3477c] = var_e485a4d261fe5c1a["defaultStock"];

        if(isDefined(level.gulag) && level.gulag.shutdown && var_5016f46d98f3477c == "brloot_gulag_token") {
          var_7fb7160d09d1ef50.stock[var_5016f46d98f3477c] = 0;
        }
      }

      level.var_7fb7160d09d1ef50[kiosk.index] = var_7fb7160d09d1ef50;
      return true;
    }
  }

  foreach(var_8dab69edc4228476 in level.var_ef21d9e3b9a382c8) {
    if(var_8dab69edc4228476["index"] == var_ff9868b785ff9ce3) {
      var_7fb7160d09d1ef50 = spawnStruct();
      var_7fb7160d09d1ef50.defindex = var_ff9868b785ff9ce3;
      var_7fb7160d09d1ef50.stock = [];

      foreach(var_5016f46d98f3477c, var_e485a4d261fe5c1a in var_8dab69edc4228476["items"]) {
        var_7fb7160d09d1ef50.stock[var_5016f46d98f3477c] = var_e485a4d261fe5c1a["defaultStock"];

        if(isDefined(level.gulag) && level.gulag.shutdown && var_5016f46d98f3477c == "brloot_gulag_token") {
          var_7fb7160d09d1ef50.stock[var_5016f46d98f3477c] = 0;
        }
      }

      level.var_7fb7160d09d1ef50[kiosk.index] = var_7fb7160d09d1ef50;
      return true;
    }
  }

  return false;
}

function function_a014fb6ec469e815(kiosk, var_317f3ab12fa62d40) {
  player = self;
  assert(isPlayer(player));

  if(!function_4563779f87eaade6(kiosk)) {
    return;
  }

  if(pickups::isweaponpickup(var_317f3ab12fa62d40)) {
    return;
  }

  var_a5c448d707ffda75 = undefined;
  var_6366af1ea39abf2d = level.var_7fb7160d09d1ef50[kiosk.index].defindex;
  buystations = arraycombine(level.var_cd084a943bd584cf, level.var_ef21d9e3b9a382c8);

  foreach(var_8dab69edc4228476 in buystations) {
    if(var_8dab69edc4228476["index"] == var_6366af1ea39abf2d) {
      var_a5c448d707ffda75 = var_8dab69edc4228476["items"];
      break;
    }
  }

  if(isDefined(level.var_ef21d9e3b9a382c8)) {
    foreach(var_8dab69edc4228476 in level.var_ef21d9e3b9a382c8) {
      if(var_8dab69edc4228476["index"] == var_6366af1ea39abf2d) {
        var_a5c448d707ffda75 = var_8dab69edc4228476["items"];
        break;
      }
    }
  }

  assert(isDefined(var_a5c448d707ffda75));
  isfiresale = iskioskfiresaleactiveforplayer(kiosk, player);
  itemstock = level.var_7fb7160d09d1ef50[kiosk.index].stock[var_317f3ab12fa62d40];

  if(isDefined(itemstock)) {
    if(kiosk.var_435658721cd2f3f5) {
      newstock = br_gametype_truckwar::function_f1b88a2d31bc96b0(var_317f3ab12fa62d40, itemstock);
      itemstock = newstock ?? itemstock;
    }

    ishidden = !isfiresale && var_a5c448d707ffda75[var_317f3ab12fa62d40]["hidden"];

    if(ishidden) {
      return 0;
    } else {
      return itemstock;
    }

    return;
  }

  unlimiteditem = var_a5c448d707ffda75[var_317f3ab12fa62d40];

  if(isDefined(unlimiteditem)) {
    assert(!isDefined(var_a5c448d707ffda75[var_317f3ab12fa62d40]["<dev string:x72>"]));
    return 1;
  }

  return 0;
}

function function_b37e534a00251768(kiosk) {
  player = self;
  assert(isPlayer(player));

  if(!function_4563779f87eaade6(kiosk)) {
    return;
  }

  var_a5c448d707ffda75 = undefined;
  var_6366af1ea39abf2d = level.var_7fb7160d09d1ef50[kiosk.index].defindex;
  buystations = arraycombine(level.var_cd084a943bd584cf, level.var_ef21d9e3b9a382c8);

  foreach(var_8dab69edc4228476 in buystations) {
    if(var_8dab69edc4228476["index"] == var_6366af1ea39abf2d) {
      var_a5c448d707ffda75 = var_8dab69edc4228476["items"];
      break;
    }
  }

  if(isDefined(level.var_ef21d9e3b9a382c8)) {
    foreach(var_8dab69edc4228476 in level.var_ef21d9e3b9a382c8) {
      if(var_8dab69edc4228476["index"] == var_6366af1ea39abf2d) {
        var_a5c448d707ffda75 = var_8dab69edc4228476["items"];
        break;
      }
    }
  }

  assert(isDefined(var_a5c448d707ffda75));
  isfiresale = iskioskfiresaleactiveforplayer(kiosk, player);
  itemstocks = [];
  var_eb3c060658ee0b1f = 0;

  foreach(itemkey, itemstock in level.var_7fb7160d09d1ef50[kiosk.index].stock) {
    if(isDefined(itemstock)) {
      if(kiosk.var_435658721cd2f3f5) {
        newstock = br_gametype_truckwar::function_f1b88a2d31bc96b0(itemkey, itemstock);
        itemstock = newstock ?? itemstock;
      }

      ishidden = !isfiresale && var_a5c448d707ffda75[itemkey]["hidden"];

      if(ishidden) {
        itemstocks[var_eb3c060658ee0b1f] = 0;
      } else {
        itemstocks[var_eb3c060658ee0b1f] = itemstock;
      }
    }

    var_eb3c060658ee0b1f++;
  }

  return itemstocks;
}

function function_555d4c70d4b7eba9(kiosk) {
  player = self;
  assert(isPlayer(player));

  if(!function_4563779f87eaade6(kiosk)) {
    return;
  }

  return level.var_7fb7160d09d1ef50[kiosk.index].stock;
}

function function_32f6c6fe707be28f() {
  if(isDefined(level.var_4ace53e164079136.instances)) {
    return level.var_4ace53e164079136.instances;
  }

  return level.br_armory_kiosk.scriptables;
}

function function_1c9b60b9dfaef240(kiosk) {
  if(!function_4563779f87eaade6(kiosk)) {
    return;
  }

  itemspacked = 0;
  var_7f58eb0d2ef8b238 = 0;
  var_c7db5572b24fae99 = function_b37e534a00251768(kiosk);

  foreach(var_fa48d0db5f59b870 in var_c7db5572b24fae99) {
    if(isDefined(var_fa48d0db5f59b870)) {
      assert(0 <= var_fa48d0db5f59b870 && var_fa48d0db5f59b870 <= 3);
      assert(itemspacked < 16);
      var_7f58eb0d2ef8b238 |= var_fa48d0db5f59b870 << 2 * itemspacked;
      itemspacked++;
    }
  }

  return var_7f58eb0d2ef8b238;
}

function function_b402b2318d41f582(kiosk, var_317f3ab12fa62d40) {
  if(!function_4563779f87eaade6(kiosk)) {
    return;
  }

  itemstock = level.var_7fb7160d09d1ef50[kiosk.index].stock[var_317f3ab12fa62d40];

  if(isDefined(itemstock)) {
    level.var_7fb7160d09d1ef50[kiosk.index].stock[var_317f3ab12fa62d40] = itemstock > 0 ? itemstock - 1 : 0;
  }
}

function function_5b2ae8c4a1092d1e(lootid) {
  if(!isDefined(lootid)) {
    return 0;
  }

  scriptableref = loot::getscriptablefromlootid(lootid);

  if(!isDefined(scriptableref)) {
    return 0;
  }

  return issubstr(getDvar(@ "hash_275014452ae83a52", ""), scriptableref);
}

function function_28d1b4eaf74a3d67(var_317f3ab12fa62d40) {
  assert(isDefined(level.br_armory_kiosk.items));

  foreach(itemdata in level.br_armory_kiosk.items) {
    if(var_317f3ab12fa62d40 == itemdata.entryref) {
      return itemdata.filtered;
    }
  }

  return 1;
}

function function_d33203706510e23c(kiosk) {
  var_28af1a6126e00278 = function_ee19003dc90a6734(kiosk);

  if(level.var_e298f874f79103ed && !isDefined(kiosk)) {
    var_f77bef28b1b355df = getomnvar("ui_br_quick_buystation");

    if(var_f77bef28b1b355df >= 0) {
      var_28af1a6126e00278 = var_f77bef28b1b355df;
    }
  }

  if(!isDefined(var_28af1a6126e00278)) {
    var_28af1a6126e00278 = level.var_7a972ebbd8010f53;
  }

  buystations = arraycombine(level.var_cd084a943bd584cf, level.var_ef21d9e3b9a382c8);

  foreach(var_8dab69edc4228476 in buystations) {
    if(var_8dab69edc4228476["index"] == var_28af1a6126e00278) {
      return var_8dab69edc4228476["itemFilter"];
    }
  }

  if(isDefined(level.var_ef21d9e3b9a382c8)) {
    foreach(var_8dab69edc4228476 in level.var_ef21d9e3b9a382c8) {
      if(var_8dab69edc4228476["index"] == var_28af1a6126e00278) {
        return var_8dab69edc4228476["itemFilter"];
      }
    }
  }
}

function function_ee6c8f3da29a67b9(var_c34be33e996e31b7) {
  var_8dab69edc4228476 = [];
  var_f6a02e3742d09c9a = common_kiosk::function_9d041619b6fccf18(var_c34be33e996e31b7);
  var_8dab69edc4228476["index"] = var_f6a02e3742d09c9a;
  var_8dab69edc4228476["ref"] = var_c34be33e996e31b7;
  var_8dab69edc4228476["items"] = [];
  var_8dab69edc4228476["itemFilter"] = 0;
  var_c330f23e994ff6aa = tablelookuprownum("mp/buyStation/buyStationDefs.csv", 0, var_f6a02e3742d09c9a);
  stationitem = tablelookupbyrow("mp/buyStation/buyStationDefs.csv", var_c330f23e994ff6aa, 3);
  itemindex = 0;
  var_e5f76cb5fd916b71 = 4 * itemindex;

  while(stationitem != "") {
    itemfiltered = function_28d1b4eaf74a3d67(stationitem);

    if(!itemfiltered) {
      assert(!isDefined(var_8dab69edc4228476["<dev string:x7f>"][stationitem]), "<dev string:x85>" + var_c34be33e996e31b7 + "<dev string:xab>" + stationitem);
      itemcost = tablelookupbyrow("mp/buyStation/buyStationDefs.csv", var_c330f23e994ff6aa, 4 + var_e5f76cb5fd916b71);
      var_351ba14a1fb53384 = tablelookupbyrow("mp/buyStation/buyStationDefs.csv", var_c330f23e994ff6aa, 5 + var_e5f76cb5fd916b71);
      itemhidden = tablelookupbyrow("mp/buyStation/buyStationDefs.csv", var_c330f23e994ff6aa, 6 + var_e5f76cb5fd916b71);
      var_8dab69edc4228476["items"][stationitem] = [];

      if(itemcost != "") {
        var_8dab69edc4228476["items"][stationitem]["cost"] = int(itemcost);
      } else {
        var_8dab69edc4228476["items"][stationitem]["cost"] = -1;
      }

      if(var_351ba14a1fb53384 != "") {
        var_351ba14a1fb53384 = int(var_351ba14a1fb53384);

        if(0 <= var_351ba14a1fb53384 && var_351ba14a1fb53384 <= 3) {
          var_8dab69edc4228476["items"][stationitem]["defaultStock"] = var_351ba14a1fb53384;
        } else {
          var_8dab69edc4228476["items"][stationitem]["defaultStock"] = randomintrange(0, 3);
        }
      } else {
        var_8dab69edc4228476["items"][stationitem]["defaultStock"] = undefined;
      }

      if(itemhidden != "") {
        var_8dab69edc4228476["items"][stationitem]["hidden"] = int(itemhidden);
      } else {
        var_8dab69edc4228476["items"][stationitem]["hidden"] = 0;
      }
    }

    if(itemindex < 15) {
      if(itemfiltered) {
        var_a7bd90aba0820b7a = 1 << itemindex;
        var_8dab69edc4228476["itemFilter"] = var_8dab69edc4228476["itemFilter"] | var_a7bd90aba0820b7a;
      }
    } else {
      println("<dev string:xb1>" + itemindex + 1 + "<dev string:xdb>" + 15 + "<dev string:xe2>" + stationitem + "<dev string:xe9>" + var_c34be33e996e31b7);
    }

    itemindex++;
    var_e5f76cb5fd916b71 = 4 * itemindex;
    stationitem = tablelookupbyrow("mp/buyStation/buyStationDefs.csv", var_c330f23e994ff6aa, 3 + var_e5f76cb5fd916b71);
  }

  return var_8dab69edc4228476;
}

function function_cccef74b06260ac2(itemref) {
  return common_kiosk::function_57fdad70d0f27d87(itemref);
}

function function_d6a575a95d5f637b() {
  return getdvarint(@ "br_kiosk_quick_purchase_enabled", 0);
}

function private function_53fa93500642754a(var_ffb8c91b80356818) {
  num = common_kiosk::function_9d041619b6fccf18(var_ffb8c91b80356818);

  if(!isDefined(num)) {
    num = int(var_ffb8c91b80356818);
  }

  return num;
}

function private function_2b8e7e5eb3b99521(var_3d71e60acb29c1fd, backupref) {
  var_c56acbba838c649f = [];

  if(var_3d71e60acb29c1fd) {
    var_ee1686ab6d57720c = [];
    var_f463d5d4198f63d0 = utility::array_map(strtok(var_3d71e60acb29c1fd, ","), &function_53fa93500642754a);

    if(var_f463d5d4198f63d0.size == 2 && (int(var_f463d5d4198f63d0[0]) || int(var_f463d5d4198f63d0[1]))) {
      var_58d6a2d84c211045 = int(var_f463d5d4198f63d0[0]);
      var_e7d690c81a54f526 = int(var_f463d5d4198f63d0[1]);

      for(var_734c12796d307a70 = var_58d6a2d84c211045; var_734c12796d307a70 <= var_e7d690c81a54f526; var_734c12796d307a70++) {
        var_c330f23e994ff6aa = tablelookuprownum("mp/buyStation/buyStationDefs.csv", 0, var_734c12796d307a70);

        if(var_c330f23e994ff6aa != -1) {
          var_c34be33e996e31b7 = tablelookupbyrow("mp/buyStation/buyStationDefs.csv", var_c330f23e994ff6aa, 1);

          if(var_c34be33e996e31b7 != "") {
            var_ee1686ab6d57720c[var_ee1686ab6d57720c.size] = var_c34be33e996e31b7;
          }
        }
      }
    } else {
      var_ee1686ab6d57720c = var_f463d5d4198f63d0;
    }

    var_ee1686ab6d57720c = utility::array_randomize(var_ee1686ab6d57720c);

    for(var_f6a02e3742d09c9a = 0; var_f6a02e3742d09c9a < var_ee1686ab6d57720c.size; var_f6a02e3742d09c9a++) {
      var_c56acbba838c649f[var_c56acbba838c649f.size] = function_ee6c8f3da29a67b9(var_ee1686ab6d57720c[var_f6a02e3742d09c9a]);
    }
  } else if(isDefined(backupref)) {
    var_c56acbba838c649f[var_c56acbba838c649f.size] = function_ee6c8f3da29a67b9(backupref);
  }

  return var_c56acbba838c649f;
}

function private function_b1b75e4a51094d62(index) {
  if(!isDefined(level.var_ef21d9e3b9a382c8)) {
    level.var_ef21d9e3b9a382c8 = [];
  }

  foreach(var_8dab69edc4228476 in level.var_ef21d9e3b9a382c8) {
    if(var_8dab69edc4228476["index"] == index) {
      return true;
    }
  }

  var_c330f23e994ff6aa = tablelookuprownum("mp/buyStation/buyStationDefs.csv", 0, index);

  if(var_c330f23e994ff6aa != -1) {
    var_c34be33e996e31b7 = tablelookupbyrow("mp/buyStation/buyStationDefs.csv", var_c330f23e994ff6aa, 1);

    if(var_c34be33e996e31b7 != "") {
      level.var_ef21d9e3b9a382c8[level.var_ef21d9e3b9a382c8.size] = function_ee6c8f3da29a67b9(var_c34be33e996e31b7);
      return true;
    }
  }

  return false;
}

function function_d899ffec8781bcd0() {
  level.br_armory_kiosk.weapons = spawnStruct();
}

function _parsepurchaseitemtables() {
  level.br_armory_kiosk.items = [];
  var_c7c837eabcfb9195 = getdvarint(@ "hash_ee52115cbca6f7cc", 1);
  numrows = tablelookupgetnumrows("mp/buyStation/buyStationItems.csv");

  for(row = 0; row < numrows; row++) {
    itemindex = int(tablelookupbyrow("mp/buyStation/buyStationItems.csv", row, 0));
    assert(!isDefined(level.br_armory_kiosk.items[itemindex]));
    var_f67d8aee161ecf = spawnStruct();
    var_f67d8aee161ecf.entryref = tablelookupbyrow("mp/buyStation/buyStationItems.csv", row, 1);
    var_f67d8aee161ecf.type = tablelookupbyrow("mp/buyStation/buyStationItems.csv", row, 2);
    var_f67d8aee161ecf.ref = tablelookupbyrow("mp/buyStation/buyStationItems.csv", row, 3);
    var_f67d8aee161ecf.cost = int(tablelookupbyrow("mp/buyStation/buyStationItems.csv", row, 4));
    var_f67d8aee161ecf.unlocksublocation = tablelookupbyrow("mp/buyStation/buyStationItems.csv", row, 13);

    if(var_f67d8aee161ecf.unlocksublocation != "") {
      var_f67d8aee161ecf.unlocksublocation = int(var_f67d8aee161ecf.unlocksublocation);
    } else {
      var_f67d8aee161ecf.unlocksublocation = undefined;
    }

    var_5f748c9b0bb6e11e = getdvarint(@ "hash_950c868de7e98dbf", 0);

    if(var_5f748c9b0bb6e11e != 0) {
      var_f67d8aee161ecf.firesalediscount = var_5f748c9b0bb6e11e;
    } else {
      var_f67d8aee161ecf.firesalediscount = int(tablelookupbyrow("mp/buyStation/buyStationItems.csv", row, 10));
    }

    var_f67d8aee161ecf.lootid = int(tablelookupbyrow("mp/buyStation/buyStationItems.csv", row, 11));

    if(utility::callsharedfunc(#"game", #"iscommonitemenabled") && var_f67d8aee161ecf.lootid < 1) {
      var_c7c837eabcfb9195 = 0;
    }

    if(var_c7c837eabcfb9195) {
      var_f67d8aee161ecf.filtered = function_5b2ae8c4a1092d1e(var_f67d8aee161ecf.lootid);
    } else {
      var_f67d8aee161ecf.filtered = 0;
    }

    level.br_armory_kiosk.items[itemindex] = var_f67d8aee161ecf;
  }
}

function function_bcf4f6771edcb548(entryref, cost) {
  foreach(var_f67d8aee161ecf in level.br_armory_kiosk.items) {
    if(var_f67d8aee161ecf.entryref == entryref) {
      var_f67d8aee161ecf.cost = cost;
    }
  }
}

function function_759b296c1e3322a5(var_317f3ab12fa62d40, stock) {
  if(!isDefined(level.var_7fb7160d09d1ef50)) {
    return;
  }

  foreach(index, kiosk in level.var_7fb7160d09d1ef50) {
    assert(isDefined(level.var_7fb7160d09d1ef50[index].stock[var_317f3ab12fa62d40]));
    level.var_7fb7160d09d1ef50[index].stock[var_317f3ab12fa62d40] = stock;
  }
}

function function_658aed92b9e1a408() {
  if(!isDefined(level.var_cd084a943bd584cf)) {
    var_2dafc86aeb2199fd = getmatchrulesdata("commonOption", "buyStationPool");
    buystationpool = utility::function_49a778e73bbb0f58(@ "scr_buy_station_pool", "", var_2dafc86aeb2199fd);
    level.var_cd084a943bd584cf = function_2b8e7e5eb3b99521(buystationpool, level.var_c34be33e996e31b7);
    common_kiosk::function_e86f80f00a71942();
  }

  if(!isDefined(level.var_b60df4c8e09fbe23)) {
    level.var_b60df4c8e09fbe23 = function_2b8e7e5eb3b99521(getDvar(@ "hash_f4138ad8e0de3ac6"));
  }
}

function private function_ec847a0d85421346(itemref, var_c56acbba838c649f) {
  foreach(var_8dab69edc4228476 in var_c56acbba838c649f) {
    if(var_8dab69edc4228476["index"] == level.var_7a972ebbd8010f53 || var_8dab69edc4228476["index"] == level.var_b5b5eaf26cba1e93) {
      if(isDefined(var_8dab69edc4228476["items"][itemref]) && var_8dab69edc4228476["items"][itemref]["cost"] > 0) {
        return var_8dab69edc4228476["items"][itemref]["cost"];
      }

      return;
    }
  }
}

function function_342762b8dcca0afd(itemref) {
  return function_52f28106b1df1c8(itemref);
}

function private function_52f28106b1df1c8(itemref) {
  buystations = arraycombine(level.var_cd084a943bd584cf, level.var_ef21d9e3b9a382c8);
  cost = function_ec847a0d85421346(itemref, buystations);

  if(!isDefined(cost) && isDefined(level.var_b60df4c8e09fbe23)) {
    cost = function_ec847a0d85421346(itemref, level.var_b60df4c8e09fbe23);
  }

  return cost;
}

function function_56342e768e9bc70c(weaponref, attachmentrefs) {
  assert(isDefined(level.br_armory_kiosk.weapons));

  if(isDefined(level.br_armory_kiosk.weapons.weaponprices)) {
    weaponcost = level.br_armory_kiosk.weapons.weaponprices[weaponref];
  }

  if(!isDefined(weaponcost)) {
    weaponcost = 0;
  }

  return int(weaponcost);
}

function _getactualcost(player, itemdata) {
  isfiresale = iskioskfiresaleactiveforplayer(player.br_kiosk, player);
  println("<dev string:x10f>" + isfiresale);
  finalcost = itemdata.cost;

  if(player.var_403f571c4b488e5f > 0) {
    return 0;
  }

  var_193f0696ae04f08 = function_52f28106b1df1c8(itemdata.entryref);

  if(isDefined(var_193f0696ae04f08)) {
    finalcost = var_193f0696ae04f08;
  }

  var_636e8da23b225857 = level.var_e298f874f79103ed && !isDefined(player.br_kiosk);

  if(var_636e8da23b225857) {
    var_4c233c3fb9cde549 = getomnvar("ui_br_quick_buystation");
    var_c330f23e994ff6aa = tablelookuprownum("mp/buyStation/buyStationDefs.csv", 0, var_4c233c3fb9cde549);

    if(var_c330f23e994ff6aa != -1) {
      var_c34be33e996e31b7 = tablelookupbyrow("mp/buyStation/buyStationDefs.csv", var_c330f23e994ff6aa, 1);

      if(var_c34be33e996e31b7 != "") {
        var_8dab69edc4228476 = function_ee6c8f3da29a67b9(var_c34be33e996e31b7);
        finalcost = var_8dab69edc4228476["items"][itemdata.entryref]["cost"];
      }
    }
  }

  var_fca64d021f97047c = getDvar(hashcat(@ "scr_", itemdata.ref, "_cost_override"), "");

  if(var_fca64d021f97047c != "") {
    var_38bf6aab791decfd = strtok(var_fca64d021f97047c, ",");
    var_cbcd7339cd8a89e7 = teams::getteamcount(player.team) - 1;

    if(var_38bf6aab791decfd.size > 0) {
      var_51765ce4c248f9f8 = var_38bf6aab791decfd.size <= var_cbcd7339cd8a89e7 ? var_38bf6aab791decfd.size - 1 : var_cbcd7339cd8a89e7;
      finalcost = int(var_38bf6aab791decfd[var_51765ce4c248f9f8]);
    } else {
      script::demoforcesre("Invalid \"scr_" + itemdata.ref + "_cost_override\" dvar value. Value: \"" + var_fca64d021f97047c + "\".");
    }
  }

  if(level.br_armory_kiosk.sales_discount > 0) {
    var_f6430896979234a2 = level.br_armory_kiosk.sales_discount_items.size == 0 || arraycontains(level.br_armory_kiosk.sales_discount_items, itemdata.ref);

    if(var_f6430896979234a2) {
      finalcost = _applysalesdiscount(finalcost, level.br_armory_kiosk.sales_discount);
    }
  }

  var_c7a9c2d73e230d7d = namespace_947907a9df1b18c7::function_fde5b7f7bf99327e(player, itemdata);

  if(var_c7a9c2d73e230d7d > 0) {
    finalcost = _applysalesdiscount(finalcost, var_c7a9c2d73e230d7d * 100);
  }

  if(isDefined(player.br_kiosk) && player.br_kiosk.var_dea12ed962e61597 && arraycontains(player.br_kiosk.players, player)) {
    return _applysalesdiscount(finalcost, 100);
  } else if(isfiresale) {
    return _applysalesdiscount(finalcost, itemdata.firesalediscount);
  }

  return finalcost;
}

function function_ebc5b9cb20d7ef2(kiosk) {
  if(game_utility::function_a43ada404e8c591f() && isint(kiosk)) {
    kiosk = self;
  }

  player = self;
  var_73df111cf32046f7 = getdvarint(@ "hash_c37f7e3bb9eca843", 0);
  maxdistsquared = var_73df111cf32046f7 * var_73df111cf32046f7;

  while(true) {
    if(!isDefined(kiosk) || distancesquared(player.origin, kiosk.origin) > maxdistsquared) {
      player notify(#"exit_quick_purchase_zone");
      break;
    }

    wait 0.1;
  }
}

function _watchforcircleclosure() {
  level endon(#"game_ended");
  setdvarifuninitialized(@ "hash_acddd0026cc9adad", 0);

  while(true) {
    level waittill(#"br_circle_set");
    var_a7c7437462a16865 = getdvarint(@ "hash_acddd0026cc9adad", 0);

    if(var_a7c7437462a16865 == 0) {
      continue;
    }

    if(level.br_circle.circleindex + 1 >= var_a7c7437462a16865) {
      disableallarmorykiosks();

      foreach(player in level.players) {
        if(!isalive(player)) {
          continue;
        }

        player thread hud_message::showsplash("br_kiosks_disabled");
      }

      break;
    }
  }
}

function function_93c45949deab67bb() {
  while(true) {
    if(getdvarint(@ "br_armory_kiosk_debug_draw", 0) > 0) {
      foreach(armorykiosk in level.br_armory_kiosk.scriptables) {
        line(armorykiosk.origin, armorykiosk.origin + (0, 0, 5000), (0.7, 0.2, 0.1), 1, 1, 1);
      }
    }

    waitframe();
  }
}

function showdiscountsplash(delayseconds) {
  player = self;
  player endon(#"disconnect");
  level endon(#"game_ended");

  if(player.hasseendiscountsplash) {
    return;
  }

  if(!isDefined(level.br_armory_kiosk.sales_discount)) {
    return;
  }

  if(level.br_armory_kiosk.sales_discount == 0) {
    return;
  }

  player.hasseendiscountsplash = 1;

  if(delayseconds > 0) {
    wait delayseconds;
  }

  if(level.br_armory_kiosk.sales_discount_items.size == 0) {
    player thread hud_message::showsplash("br_sales_event_all");
    return;
  }

  player thread hud_message::showsplash("br_sales_event_selective");
}

function function_f98af03d5f4c6c89() {
  return getdvarint(@ "br_kiosk_visual_marker_enabled", 0);
}

function function_503368d463a0f974() {
  if(!function_f98af03d5f4c6c89()) {
    return;
  }

  foreach(armorykiosk in level.br_armory_kiosk.scriptables) {
    armorykiosk.var_34f1eda9d4d54ff9 = objidpoolmanager::requestobjectiveid(1);
    objective_setshowdistance(armorykiosk.var_34f1eda9d4d54ff9, 0);
    objective_state(armorykiosk.var_34f1eda9d4d54ff9, "invisible");
    objective_icon(armorykiosk.var_34f1eda9d4d54ff9, "ui_mobile_buystation_visual_marker");
    objective_setbackground(armorykiosk.var_34f1eda9d4d54ff9, 1);
    objective_position(armorykiosk.var_34f1eda9d4d54ff9, armorykiosk.origin + (0, 0, 40));
    function_5a1f9b4d7de0b23b(armorykiosk.var_34f1eda9d4d54ff9, 1);
    var_1e1ecace3b3c2a63 = getdvarfloat(@ "hash_b57f7c58a492252b", 0);
    var_ee7bc8b53cebd37e = getdvarfloat(@ "hash_d56247cfc459711f", 0);
    function_ac9886e0e2860e18(armorykiosk.var_34f1eda9d4d54ff9, var_1e1ecace3b3c2a63, var_ee7bc8b53cebd37e);
  }
}

function dangercircletick(dangercircleorigin, dangercircleradius, thresholdradius) {
  if(br_gametypes::isfeaturedisabled(#"kiosk") || getdvarint(@ "scr_br_kiosk_ignore_circle", 0) == 1 || level.br_armory_kiosk.all_disabled) {
    return;
  }

  var_1bdc861911b3625e = dangercircleradius + getdvarfloat(@ "scr_br_circle_object_long_distance_cleanup_threshold", 1574);
  var_b37e42f15ca6902b = var_1bdc861911b3625e * var_1bdc861911b3625e;
  var_83a49b02be42b069 = 0;

  foreach(armorykiosk in level.br_armory_kiosk.scriptables) {
    var_8b217f269a1d0c8d = !isDefined(armorykiosk.deconeffectcount) && exclusion_zones::function_1efc19de6199fff6(armorykiosk.origin, 0, 0) == -1 && distance2dsquared(armorykiosk.origin, dangercircleorigin) + level.var_ea96217a33eb6457 > var_b37e42f15ca6902b;

    if(armorykiosk.visible) {
      if(var_8b217f269a1d0c8d) {
        disablearmorykiosk(armorykiosk);
      } else {
        var_83a49b02be42b069++;
      }

      continue;
    }

    if(!var_8b217f269a1d0c8d && !armorykiosk.isemped) {
      function_41cde127b379593(armorykiosk);
      var_83a49b02be42b069++;
    }
  }

  if(level.var_c3258700fcc17d2 && var_83a49b02be42b069 != level.var_5b5c55bd90f27fde) {
    level.var_5b5c55bd90f27fde = var_83a49b02be42b069;
    setomnvar("ui_br_available_kiosk_num", level.var_5b5c55bd90f27fde);
  }
}

function dangermulticircletick() {
  if(br_gametypes::isfeaturedisabled(#"kiosk") || getdvarint(@ "scr_br_kiosk_ignore_circle", 0) == 1 || level.br_armory_kiosk.all_disabled) {
    return;
  }

  hiddenkiosks = [];
  var_83a49b02be42b069 = 0;

  foreach(armorykiosk in level.br_armory_kiosk.scriptables) {
    var_8b217f269a1d0c8d = !isDefined(armorykiosk.deconeffectcount) && exclusion_zones::function_1efc19de6199fff6(armorykiosk.origin, 0, 0) == -1 && !br_circle_util::ispointinmulticircledanger(armorykiosk.origin, level.var_ea96217a33eb6457);

    if(armorykiosk.visible) {
      if(var_8b217f269a1d0c8d) {
        hiddenkiosks[hiddenkiosks.size] = armorykiosk;
        disablearmorykiosk(armorykiosk);
      } else {
        var_83a49b02be42b069++;
      }

      continue;
    }

    if(!var_8b217f269a1d0c8d && !armorykiosk.isemped) {
      function_41cde127b379593(armorykiosk);
      var_83a49b02be42b069++;
    }
  }

  if(level.var_c3258700fcc17d2 && var_83a49b02be42b069 != level.var_5b5c55bd90f27fde) {
    level.var_5b5c55bd90f27fde = var_83a49b02be42b069;
    setomnvar("ui_br_available_kiosk_num", level.var_5b5c55bd90f27fde);
  }

  return hiddenkiosks;
}

function disableallarmorykiosks() {
  if(br_gametypes::isfeaturedisabled(#"kiosk")) {
    return;
  }

  level.br_armory_kiosk.all_disabled = 1;

  foreach(armorykiosk in level.br_armory_kiosk.scriptables) {
    if(isDefined(armorykiosk.visible)) {
      disablearmorykiosk(armorykiosk);
    }
  }

  if(level.var_c3258700fcc17d2) {
    level.var_5b5c55bd90f27fde = 0;
    setomnvar("ui_br_available_kiosk_num", level.var_5b5c55bd90f27fde);
  }
}

function function_41cde127b379593(armorykiosk) {
  if(!isDefined(armorykiosk)) {
    return;
  }

  if(armorykiosk.var_96c948fbd84c94a6) {
    return;
  }

  armorykiosk setscriptablepartstate("br_plunder_box", "visible");
  showobjective(armorykiosk);
  armorykiosk.visible = 1;
  armorykiosk.disabled = undefined;
  armorykiosk.disablederrormsg = undefined;
}

function disablearmorykiosk(armorykiosk) {
  if(!isDefined(armorykiosk)) {
    return;
  }

  if(level.var_a10d8c5e946fd9c1) {
    armorykiosk.disablederrormsg = 1;
    armorykiosk setscriptablepartstate("br_plunder_box", "closing");
  } else {
    armorykiosk setscriptablepartstate("br_plunder_box", "closing");
  }

  hideobjective(armorykiosk);
  armorykiosk.visible = undefined;
  armorykiosk.disabled = 1;

  if(armorykiosk br_contract_manager::checkforactiveobjicon()) {
    armorykiosk br_contract_manager::deletequestobjicon();
  }

  foreach(p in level.players) {
    if(p.br_kiosk == armorykiosk) {
      p _closepurchasemenuwithresponse(2);
    }
  }

  level notify("buystation_kill_callout_" + armorykiosk.origin);
}

function setspawninstances(instances) {
  assert(isarray(instances));
  level.br_armory_kiosk.scriptables = instances;
}

function getallspawninstances() {
  if(!level.br_armory_kiosk_enabled) {
    return;
  }

  var_ff6a734cb6d77a3d = getentitylessscriptablearray("scriptable_br_plunder_box", #classname);
  return var_ff6a734cb6d77a3d;
}

function function_2e91eb67ee41a922() {
  if(!isDefined(level.var_2e91eb67ee41a922)) {
    level.var_2e91eb67ee41a922 = getdvarint(@ "hash_ca9c84470ead8181", 0);
  }

  return level.var_2e91eb67ee41a922;
}

function private function_2690413940bf44f5() {
  if(!isDefined(level.var_2690413940bf44f5)) {
    level.var_2690413940bf44f5 = getdvarint(@ "hash_3aff3e8d6e0b45da", 0);
  }

  return level.var_2690413940bf44f5;
}

function function_9c81111e1ef4084b(var_f6a02e3742d09c9a, var_c56acbba838c649f) {
  if(var_c56acbba838c649f.size == 0) {
    return;
  }

  var_f6a02e3742d09c9a %= var_c56acbba838c649f.size;
  return var_c56acbba838c649f[var_f6a02e3742d09c9a];
}

function private function_dca13df93018a598(stationstruct, var_f6a02e3742d09c9a, var_b2b810e594c624a6) {
  if(!isDefined(stationstruct.angles)) {
    stationstruct.angles = (0, 0, 0);
  }

  if(!isDefined(stationstruct.scriptableid)) {
    stationstruct.scriptableid = "br_plunder_box";
  }

  if(isDefined(stationstruct.hightier)) {
    stationstruct.scriptableid = "br_plunder_box_high_tier";
  }

  buystation = spawnscriptable(stationstruct.scriptableid, stationstruct.origin, stationstruct.angles);
  var_62bb33164a27144 = "visible";

  if(getdvarint(@ "hash_bac643b1a9d211a7", 0)) {
    var_62bb33164a27144 = "hidden";
  }

  buystation setscriptablepartstate("br_plunder_box", var_62bb33164a27144);
  showobjective(buystation, var_62bb33164a27144);
  buystation.centerbottom = buystation.origin + rotatevector((12, 0, 0), buystation.angles);

  namespace_7d364f5c25c0e483::function_da3c97d1c3fcb277("<dev string:x11c>", "<dev string:x128>", undefined, "<dev string:x137>", undefined, undefined, stationstruct.script_poi, stationstruct.origin);

  if(isDefined(var_f6a02e3742d09c9a)) {
    buystation.overrideindex = var_f6a02e3742d09c9a;
  }

  if(isDefined(var_f6a02e3742d09c9a)) {
    buystation.var_15a1ac5dcc500532 = var_b2b810e594c624a6;
  }

  if(level.br_armory_kiosk.var_e253c9f921155d75) {
    emp::function_ddd803a218a9926c(buystation, &kioskemp, &function_41cde127b379593);
  }

  if(isDefined(stationstruct.target)) {
    foreach(struct in utility::getStructArray(stationstruct.target, "targetname")) {
      if(struct.script_noteworthy == "kiosk_spawn_jltv_mg") {
        buystation.vehiclespawn = struct;
      }
    }
  }

  return buystation;
}

function private function_9bd56003858f6090(var_9f9a6431d77d87a3) {
  if(!isDefined(var_9f9a6431d77d87a3.target)) {
    return;
  }

  var_37fc70a57540ccdc = utility::getStructArray(var_9f9a6431d77d87a3.target, "targetname");

  foreach(struct in var_37fc70a57540ccdc) {
    if(struct.script_noteworthy == "workbench") {
      if(!isDefined(struct.angles)) {
        struct.angles = (0, 0, 0);
      }

      workbench = spawnscriptable("br_workbench", struct.origin, struct.angles);
      workbench setscriptablepartstate("br_workbench", "visible");

      namespace_7d364f5c25c0e483::function_da3c97d1c3fcb277("<dev string:x15f>", "<dev string:x169>", undefined, "<dev string:x176>", undefined, undefined, struct.script_poi, struct.origin);

      return;
    }
  }
}

function function_83e1fe45e4913b6f() {
  if(!level.var_e24e08c324e9207) {
    return;
  }

  flags::gameflagwait("prematch_done");
  var_a16b01dfd1f9d9ef = getdvarint(@ "hash_1891a7c9188f098a", 1);
  var_373430810fdf28c7 = getdvarint(@ "hash_1eaaeec5fba02706", 3);
  var_86be87f644530e95 = getdvarint(@ "hash_4cc790851bc37d7c", 3);
  var_25294902a414772b = randomintrange(var_373430810fdf28c7, var_86be87f644530e95 + 1);
  var_5af62aa17a40fe9e = getdvarint(@ "hash_eecbc418c6540507", 0);
  var_c8e02c7991bfe783 = getdvarint(@ "hash_5d7d5915e01d1303", 0);
  var_59c9b2715733917f = squared(getdvarint(@ "hash_61f3403e27e2815f", 3000));
  level.var_854cdca0c700a62a = utility::getStructArray("buy_station", "targetname");

  if(level.var_854cdca0c700a62a.size == 0) {
    return;
  }

  var_73f849ca8685e557 = getdvarint(@ "hash_4409a87281d77ed1", 0);
  var_2e91eb67ee41a922 = function_2e91eb67ee41a922();

  if(var_5af62aa17a40fe9e > 0) {
    stationsspawned = 0;
    numlocations = level.var_854cdca0c700a62a.size;
    var_b5d0f0c3d639df90 = [];
    level.var_854cdca0c700a62a = utility::array_randomize(level.var_854cdca0c700a62a);

    for(stationindex = 0; stationindex < numlocations; stationindex++) {
      if(br_circle::ispointwithininitialdangercircle(level.var_854cdca0c700a62a[stationindex].origin)) {
        inrange = 0;

        foreach(station in var_b5d0f0c3d639df90) {
          if(distance2dsquared(station.origin, level.var_854cdca0c700a62a[stationindex].origin) < var_59c9b2715733917f) {
            inrange = 1;
            break;
          }
        }

        if(inrange) {
          continue;
        }

        var_b5d0f0c3d639df90[var_b5d0f0c3d639df90.size] = function_b831875e94755ec9(level.var_854cdca0c700a62a[stationindex], stationsspawned);
        stationsspawned++;

        if(stationsspawned == var_5af62aa17a40fe9e) {
          break;
        }
      }
    }
  } else if(!var_73f849ca8685e557 && !var_2e91eb67ee41a922) {
    var_c0e84972187efef1 = [];
    var_6e82b8dd7058ba5b = [];
    numlocations = level.var_854cdca0c700a62a.size;

    for(stationindex = 0; stationindex < numlocations; stationindex++) {
      buystation = level.var_854cdca0c700a62a[stationindex];

      if(!isDefined(buystation.script_poi)) {
        continue;
      }

      if(!isDefined(var_c0e84972187efef1[buystation.script_poi])) {
        var_c0e84972187efef1[buystation.script_poi] = [];
        var_6e82b8dd7058ba5b[var_6e82b8dd7058ba5b.size] = buystation.script_poi;
      }

      var_c0e84972187efef1[buystation.script_poi][var_c0e84972187efef1[buystation.script_poi].size] = buystation;
    }

    var_6e82b8dd7058ba5b = utility::array_randomize(var_6e82b8dd7058ba5b);
    stationsspawned = 0;
    var_687c1b5765231ccf = 0;

    foreach(var_e1a7323eb02bcf4a in var_6e82b8dd7058ba5b) {
      if(var_687c1b5765231ccf == var_25294902a414772b) {
        break;
      }

      if(!poi::poi_ispoiactive(var_e1a7323eb02bcf4a)) {
        continue;
      }

      if(game_utility::getgametype() == "dmz" && game_utility::function_87c1e942653b7c63()) {
        stationsspawned = function_632676c5b6b918a7(stationsspawned, var_c0e84972187efef1[var_e1a7323eb02bcf4a], var_e1a7323eb02bcf4a);
        continue;
      }

      var_a336adab24e8d87a = var_c0e84972187efef1[var_e1a7323eb02bcf4a];
      var_bd50f3caf3207809 = var_a16b01dfd1f9d9ef;

      if(var_bd50f3caf3207809 > var_a336adab24e8d87a.size) {
        var_bd50f3caf3207809 = var_a336adab24e8d87a.size;
      }

      var_a336adab24e8d87a = utility::array_slice(utility::array_randomize(var_a336adab24e8d87a), 0, var_bd50f3caf3207809);

      for(stationindex = 0; stationindex < var_a336adab24e8d87a.size; stationindex++) {
        function_b831875e94755ec9(var_a336adab24e8d87a[stationindex], stationsspawned);
        stationsspawned++;
      }
    }
  } else {
    var_854cdca0c700a62a = level.var_854cdca0c700a62a;

    if(!var_2e91eb67ee41a922) {
      var_854cdca0c700a62a = utility::array_slice(utility::array_randomize(level.var_854cdca0c700a62a), 0, var_a16b01dfd1f9d9ef);
    }

    numlocations = var_854cdca0c700a62a.size;
    stationsspawned = 0;

    for(stationindex = 0; stationindex < numlocations; stationindex++) {
      function_b831875e94755ec9(var_854cdca0c700a62a[stationindex], stationsspawned);
      stationsspawned++;
    }
  }

  if(var_c8e02c7991bfe783 > 0) {
    circlecount = level.br_level.br_circlecenters.size;
    circlecount = int(max(circlecount - 1, 0));
    dangercenterorigin = (level.br_level.br_circlecenters[circlecount][0], level.br_level.br_circlecenters[circlecount][1], 0);
    level.var_854cdca0c700a62a = sortbydistance(level.var_854cdca0c700a62a, dangercenterorigin);
    stationsinrange = 0;

    for(stationindex = 0; stationindex < level.var_854cdca0c700a62a.size; stationindex++) {
      inrange = 0;

      foreach(buystation in level.br_armory_kiosk.scriptables) {
        if(distance2dsquared(level.var_854cdca0c700a62a[stationindex].origin, buystation.origin) < var_59c9b2715733917f) {
          inrange = 1;
          break;
        }
      }

      if(inrange) {
        stationsinrange++;

        if(stationsinrange == var_c8e02c7991bfe783) {
          break;
        } else {
          continue;
        }
      }

      function_b831875e94755ec9(level.var_854cdca0c700a62a[stationindex], stationsspawned);
      stationsspawned++;
      stationsinrange++;

      if(stationsinrange == var_c8e02c7991bfe783) {
        break;
      }
    }
  }
}

function function_65bac696ddb8beb5(structname) {
  level endon(#"game_ended");

  if(!level.br_debugsolotest) {
    level waittill(#"prematch_done");
    waitframe();
  }

  if(!isDefined(level.var_2028ab04ae29239) || level.var_2028ab04ae29239.size == 0) {
    return;
  }

  for(i = 0; i < level.var_2028ab04ae29239.size; i++) {
    function_1d91196be82c23bd(level.var_2028ab04ae29239[i]);
  }

  utility::flag_set("buy_stations_spawned");
}

function function_b831875e94755ec9(stationstruct, stationsspawned) {
  if(isDefined(level.var_854cdca0c700a62a)) {
    level.var_854cdca0c700a62a = arrayremove(level.var_854cdca0c700a62a, stationstruct);
  }

  if(isDefined(stationstruct.var_553cc8efe969a2a8)) {
    var_2a4068ac496f5a82 = tablelookuprownum("mp/buyStation/buyStationDefs.csv", 1, stationstruct.var_553cc8efe969a2a8);
    var_f6a02e3742d09c9a = int(tablelookupbyrow("mp/buyStation/buyStationDefs.csv", var_2a4068ac496f5a82, 0));
  } else {
    var_f6a02e3742d09c9a = undefined;

    if(level.var_cd084a943bd584cf.size > 0) {
      var_f6a02e3742d09c9a = function_9c81111e1ef4084b(stationsspawned, level.var_cd084a943bd584cf)["index"];
    }
  }

  if(isDefined(stationstruct.var_4707e873c004bdc3)) {
    var_2a4068ac496f5a82 = tablelookuprownum("mp/buyStation/buyStationDefs.csv", 1, stationstruct.var_4707e873c004bdc3);
    var_b2b810e594c624a6 = int(tablelookupbyrow("mp/buyStation/buyStationDefs.csv", var_2a4068ac496f5a82, 0));
  } else {
    var_b2b810e594c624a6 = undefined;

    if(level.var_b60df4c8e09fbe23.size > 0) {
      var_b2b810e594c624a6 = function_9c81111e1ef4084b(stationsspawned, level.var_b60df4c8e09fbe23)["index"];
    }
  }

  if(namespace_c2f173ed7c726348::function_f931980fcbcda20b()) {
    function_9bd56003858f6090(stationstruct);
  }

  buystation = function_dca13df93018a598(stationstruct, var_f6a02e3742d09c9a, var_b2b810e594c624a6);
  buystation.var_553cc8efe969a2a8 = stationstruct.var_553cc8efe969a2a8;
  level.br_armory_kiosk.scriptables[level.br_armory_kiosk.scriptables.size] = buystation;
  return buystation;
}

function function_5ef1ab9c14067db2(structname, stationstruct) {
  if(!isDefined(level.var_2028ab04ae29239)) {
    level.var_2028ab04ae29239 = [];
  }

  level.var_2028ab04ae29239[level.var_2028ab04ae29239.size] = stationstruct;
  return stationstruct;
}

function function_1d91196be82c23bd(stationstruct) {
  assert(isDefined(level.br_armory_kiosk));
  stationsspawned = level.br_armory_kiosk.scriptables.size;
  scriptedkiosk = function_b831875e94755ec9(stationstruct, stationsspawned);
  return scriptedkiosk;
}

function function_8a4b6f007e1f530e(stationstructs) {
  for(stationsspawned = 0; stationsspawned < stationstructs.size; stationsspawned++) {
    scriptedkiosk = function_b831875e94755ec9(stationstructs[stationsspawned], stationsspawned);
    level.br_armory_kiosk.scriptables[level.br_armory_kiosk.scriptables.size] = scriptedkiosk;
  }
}

function function_139d58d75da4222(structname) {
  if(!level.br_armory_kiosk_enabled) {
    return [];
  }

  var_ff6a734cb6d77a3d = getentitylessscriptablearray("scriptable_br_plunder_box", #classname);
  allspawnlocations = var_ff6a734cb6d77a3d;

  if(level.var_e24e08c324e9207) {
    var_f69105072a51d19d = utility::getStructArray(structname, "targetname");
    allspawnlocations = arraycombineunique(allspawnlocations, var_f69105072a51d19d);
  }

  return allspawnlocations;
}

function canusekiosk(instance, player) {
  if(level.gameended) {
    return false;
  }

  if((!player player::isreallyalive() || player.inlaststand) && !game_utility::function_a43ada404e8c591f()) {
    return false;
  }

  if(player utility::isusingremote()) {
    return false;
  }

  if(player vehicle::is_in_vehicle()) {
    return false;
  }

  if(player utility::callsharedfunc(#"gametype", #"playerskipkioskuse", instance)) {
    return false;
  }

  if(player.iscarrying) {
    player hud_message::showerrormessage(%"mp/cannot_use_generic");
    return false;
  }

  if(player.isjuggernaut) {
    player hud_message::showerrormessage(level.br_pickups.br_pickupdenyjuggernaut);
    return false;
  }

  if(instance.locked) {
    if(!isDefined(instance.var_436e7366a08a6109)) {
      instance.var_436e7366a08a6109 = 0;
    }

    instance.var_436e7366a08a6109++;
    return false;
  }

  return true;
}

function armorykioskused(instance, part, state, player, bautouse, usestring) {
  if(!br_public::iskiosk(instance.type) && !br_public::function_dea12ed962e61597(instance.type)) {
    return;
  }

  if(instance.var_dea12ed962e61597 && !arraycontains(instance.players, player)) {
    return;
  }

  if(bautouse && !function_d6a575a95d5f637b()) {
    return;
  }

  if(!isDefined(player)) {
    player = self;
  }

  if(bautouse && !isDefined(player.armorykioskpurchaseallowed)) {
    player.armorykioskpurchaseallowed = 0;
  }

  if(getdvarint(@ "hash_ece0c71aa9d5c939", 0)) {
    player function_14ecac7f56e66c1b();
  }

  if(!canusekiosk(instance, player)) {
    if(bautouse) {
      player.armorykioskpurchaseallowed = 0;
    }

    return;
  }

  if(!isDefined(instance.playersused)) {
    instance.playersused = [];
  }

  if(!arraycontains(instance.playersused, player)) {
    instance.playersused[instance.playersused.size] = player;
  }

  if(instance.disablederrormsg && instance.isemped) {
    if(soundexists("br_plunder_atm_cancel")) {
      player playlocalsound("br_plunder_atm_cancel");
    }

    player hud_message::showerrormessage("MP_BR_INGAME/EMPED_DEPLOYABLE_KIOSK");
    return;
  }

  if(instance.disablederrormsg) {
    if(soundexists("br_plunder_atm_cancel")) {
      player playlocalsound("br_plunder_atm_cancel");
    }

    player hud_message::showerrormessage("MP_BR_INGAME/UNUSABLE_KIOSK");
    return;
  }

  if(!isDefined(instance.playersusing)) {
    instance.playersusing = [];
  }

  instance.playersusing[instance.playersusing.size] = player;

  if(utility::issharedfuncdefined(#"biometricscan", #"reportkeycardcount")) {
    [[utility::getsharedfunc(#"biometricscan", #"reportkeycardcount")]](player);
  }

  if(bautouse) {
    if(!player.armorykioskpurchaseallowed) {
      function_2d1d175f54b0caf3(instance, player);
    }

    return;
  }

  if(player.insertingarmorplate) {
    player notify(#"try_armor_cancel", "armory_kiosk_used");
  }

  if(isDefined(instance)) {
    function_c3e759f5599da6c0(instance, part, state);
  }

  player thread _runpurchasemenu(instance);
}

function function_c3e759f5599da6c0(kiosk, part, currentstate) {
  if(!isDefined(part)) {
    if(br_public::iskiosk(kiosk.type)) {
      part = "br_plunder_box";
    } else if(kiosk.var_dea12ed962e61597) {
      part = "br_plunder_box_stronghold";
    } else {
      return;
    }
  }

  if(!isDefined(currentstate)) {
    currentstate = kiosk getscriptablepartstate(part);
  }

  switch (currentstate) {
    case #"hash_2a59780b5f94bfdd":
    case #"hash_30df217077b73b50":
    case #"hash_b799d1d25a80c481":
    case #"hash_b8e6f37f38dbc6b1":
    case #"hash_fb4008fe550f76ab":
      break;
    default:
      return;
  }

  newstate = "opening";

  if(currentstate == "firesale_visible") {
    newstate = "firesale_opening";
  }

  kiosk setscriptablepartstate(part, newstate);
  kiosk thread kioskfixupproneplayers();
}

function function_14ecac7f56e66c1b() {
  player = self;

  foreach(p in level.teamdata[player.team]["players"]) {
    if(!isDefined(p)) {
      continue;
    }

    if(level.usegulag) {
      gulagjail = p.game_extrainfo & 32768;
      gulagarena = p.game_extrainfo & 65536;
      var_493e7ac6e15011bf = istrue(p.wasingulag);
      var_38ce4173b47cbaca = isDefined(p.gulag);
      var_65933762fead00fd = istrue(p.gulag);
      var_d437d2a4877722ed = isDefined(p.gulagarena);
      var_eba1cf00d7ed6898 = istrue(p.gulagarena);
      var_8ec24788dd7a8eec = istrue(p.gulagloser);
      arena = namespace_a974e4dd85555bc2::function_bc8c8f723d5d7be8(p);
      playerarena = isDefined(arena);
    } else {
      gulagjail = 0;
      gulagarena = 0;
      var_493e7ac6e15011bf = 0;
      var_38ce4173b47cbaca = 0;
      var_65933762fead00fd = 0;
      var_d437d2a4877722ed = 0;
      var_eba1cf00d7ed6898 = 0;
      var_8ec24788dd7a8eec = 0;
      arena = 0;
      playerarena = 0;
    }

    eliminated = istrue(p.br_iseliminated);
    isplayeralive = isalive(p);
    playersessionstate = p.sessionstate;
    playerspectating = isDefined(p getspectatingplayer());
    isplayerspectating = playerspectating;
    sessionuimemberindex = p.sessionuimemberindex;
    logstring("[ WHY_NO_BUYBACK TEST] : " + p.name + ", " + eliminated + ", " + gulagjail + ", " + gulagarena + ", " + var_493e7ac6e15011bf + ", " + var_38ce4173b47cbaca + ", " + var_65933762fead00fd + ", " + var_d437d2a4877722ed + ", " + var_eba1cf00d7ed6898 + ", " + var_8ec24788dd7a8eec + ", " + playerarena + ", " + isplayeralive + ", " + playersessionstate + ", " + isplayerspectating + ", " + sessionuimemberindex);
  }
}

function kioskfixupproneplayers() {
  if(!getdvarint(@ "hash_636451c6314df097", 1)) {
    return;
  }

  radius = getdvarfloat(@ "hash_3990f3347374d18e", 300);
  closeplayers = function_6a293b884c444a20(level.players, self.origin, radius);

  foreach(player in closeplayers) {
    if(!isalive(player)) {
      continue;
    }

    if(player getstance() != "prone") {
      continue;
    }

    halfsize = player getboundshalfsize();
    radius = halfsize[0];
    height = 2 * halfsize[2];

    if(capsuletracepassed(player.origin, radius, height, undefined, 0, 0)) {
      continue;
    }

    player setstance("crouch", 1);
  }
}

function kiosksetupfiresaleforplayer(kiosk, player) {
  if(!isDefined(kiosk.firesaleforplayers)) {
    kiosk.firesaleforplayers = [player];
  } else if(!arraycontains(kiosk.firesaleforplayers, player)) {
    kiosk.firesaleforplayers[kiosk.firesaleforplayers.size] = player;
  }

  if(!kiosk br_contract_manager::checkforactiveobjicon()) {
    kiosk br_contract_manager::createquestobjicon("ui_mp_br_mapmenu_icon_poi_plunder_box_firesale", "active", kiosk.origin);
  }

  kiosk br_contract_manager::showquestobjicontoplayer(player);

  if(kiosk.var_6fa75f5b8ee58f35 && !kiosk.iconmoving) {
    kiosk thread function_9be5a88e2e243822();
  }
}

function function_9be5a88e2e243822() {
  if(!self.iconmoving) {
    self.iconmoving = 1;
  }

  while(br_contract_manager::checkforactiveobjicon()) {
    br_quest_util::movequestobjicon(self.origin);
    waitframe();
  }

  self.iconmoving = 0;
}

function function_dae8e9cc3954591b() {
  if(br_publicevents::ispubliceventoftypeactive(%"firesale")) {
    return true;
  }

  return false;
}

function iskioskfiresaleactiveforplayer(kiosk, player) {
  if(!isDefined(kiosk)) {
    if(level.var_e298f874f79103ed && function_dae8e9cc3954591b()) {
      return 1;
    }

    return 0;
  }

  if(game_utility::function_a43ada404e8c591f() && (!isDefined(kiosk) || isint(kiosk))) {
    kiosk = player;
  }

  if(function_dae8e9cc3954591b()) {
    return 1;
  }

  if(player.var_11b83515f350fd10) {
    return 1;
  }

  if(!isDefined(kiosk.firesaleforplayers)) {
    return 0;
  }

  return arraycontains(kiosk.firesaleforplayers, player);
}

function kioskfiresaledoneforplayer(kiosk, player) {
  if(!(isDefined(kiosk) && isDefined(kiosk.firesaleforplayers))) {
    return;
  }

  kiosk br_contract_manager::hidequestobjiconfromplayer(player);
  kiosk.firesaleforplayers = arrayremove(kiosk.firesaleforplayers, player);

  if(!function_dae8e9cc3954591b()) {
    setomnvar("ui_br_kiosk_hide_discount", 1);
  }
}

function function_a2853af26b7307ce() {
  if(level.var_85fce9bda77a32d0) {
    return level.var_dfb7dbe3ef594e3;
  }

  return 0;
}

function getkioskyawoffsetoverride() {
  if(level.var_85fce9bda77a32d0) {
    finaloffset = level.var_6f7fce2d77242e55;

    if(level.randomanglemax > 0) {
      finaloffset += randomfloatrange(level.randomanglemax * -1, level.randomanglemax);
    }

    return finaloffset;
  }

  return 180 + randomfloatrange(-10, 10);
}

function function_2d7fcaf877066493(kiosk) {
  if(!isDefined(kiosk.dropstruct)) {
    kiosk.dropstruct = pickups::function_f71dd588dc4f6288();
    kiosk.var_8fa30ac5dd1c05fb = gettime();
    return;
  }

  if(kiosk.var_8fa30ac5dd1c05fb + getdvarint(@ "hash_30955f4b3a383805", 90) * 1000 < gettime()) {
    kiosk.dropstruct = pickups::function_f71dd588dc4f6288();
    kiosk.var_8fa30ac5dd1c05fb = gettime();
    kiosk.var_35514af36083aba0 = undefined;
    return;
  }

  kiosk.var_8fa30ac5dd1c05fb = gettime();
}

function _runpurchasemenu(kiosk) {
  player = self;
  level endon(#"game_ended");
  player endon(#"disconnect");
  player endon(#"death");
  player.br_kiosk = kiosk;
  function_2d7fcaf877066493(kiosk);

  if(br_public::isbrpracticemode()) {
    player notify(#"kiosk_used");
  }

  if(isDefined(level.var_87a21a3e41dc2e5d)) {
    [[level.var_87a21a3e41dc2e5d]](kiosk, player);
  }

  if(getdvarint(@ "hash_80e2d358a4c12e43", 0) > 0) {
    kiosksetupfiresaleforplayer(kiosk, player);
    setDvar(@ "hash_80e2d358a4c12e43", 0);
  }

  isfiresale = iskioskfiresaleactiveforplayer(kiosk, player);
  var_936de46d0ea2c1fc = function_ee19003dc90a6734(kiosk);

  if(isDefined(var_936de46d0ea2c1fc)) {
    level.var_7a972ebbd8010f53 = var_936de46d0ea2c1fc;
    player setclientomnvar("ui_buystation_override", var_936de46d0ea2c1fc);
  } else if(isDefined(level.var_b72044e6a28b0fee) && !player.var_c305bd7c24a54d39) {
    level.var_7a972ebbd8010f53 = level.var_b72044e6a28b0fee;
    player setclientomnvar("ui_buystation_override", level.var_b72044e6a28b0fee);
  }

  if(level.var_e1d939a2d51cf2cb) {
    var_a05247d1fc32610e = barter_system::function_8ebfd8cb7a429c23(player, kiosk);
    player setclientomnvar("ui_barter_list_index", var_a05247d1fc32610e);
  }

  var_ee855171605e51cd = function_d032047b4d39b355(kiosk);

  if(isDefined(var_ee855171605e51cd)) {
    level.var_b5b5eaf26cba1e93 = var_ee855171605e51cd;
    player setclientomnvar("ui_weapon_buystation_override", var_ee855171605e51cd);
  }

  var_2919a9eff82d3b38 = function_1c9b60b9dfaef240(kiosk);

  if(isDefined(var_2919a9eff82d3b38)) {
    player setclientomnvar("ui_buystation_limited_item_amount", var_2919a9eff82d3b38);
  }

  var_5b6ee1fb6c17e007 = function_d33203706510e23c(kiosk);

  if(isDefined(var_5b6ee1fb6c17e007)) {
    player setclientomnvar("ui_buystation_item_filter", var_5b6ee1fb6c17e007);
  }

  setomnvar("ui_br_kiosk_hide_discount", 0);
  player setclientomnvar("ui_buystation_purchase_response", 0);

  if(player.br_kiosk.var_dea12ed962e61597) {
    player setclientomnvar("ui_open_menu_from_script", 2);
  } else {
    openvalue = 0;

    if(player.br_kiosk.isdeployablekiosk) {
      openvalue += 16;
    } else {
      openvalue += 2;
    }

    if(isfiresale) {
      openvalue += 4;
    }

    if(kiosk.var_435658721cd2f3f5) {
      openvalue += 32;
    }

    player setclientomnvar("ui_buystation_open", openvalue);
  }

  player.armorykioskpurchaseallowed = 1;
  kiosktype = function_a160f0512ffc87b9(kiosk);
  br_analytics::branalytics_kiosk_menu_event(player, "menu_open", undefined, kiosktype);
  player thread watchtoautoclosemenu(kiosk);

  if(getdvarint(@ "hash_b4ff8c1463b8bc79", 1)) {
    player setsoundsubmix("iw8_br_plunder_kiosk_menu");
  }

  player calloutmarkerping::function_d34345aa1f30ebba();
  player utility::callsharedfunc(#"gametype", #"hash_fc19aa41d3bf466a", kiosk);
}

function function_2d1d175f54b0caf3(kiosk, player) {
  player.br_kiosk = kiosk;

  if(getdvarint(@ "hash_80e2d358a4c12e43", 0) > 0) {
    kiosksetupfiresaleforplayer(kiosk, player);
    setDvar(@ "hash_80e2d358a4c12e43", 0);
  }

  player.armorykioskpurchaseallowed = 1;
  player thread function_fe79a9fdbf05ad55(kiosk);
  player calloutmarkerping::function_d34345aa1f30ebba();
}

function function_f8b7eed121abd17c() {
  player = self;
  player.br_kiosk = undefined;
  player.var_c305bd7c24a54d39 = undefined;
  player.var_d5168c882218a620 = undefined;
  player.armorykioskpurchaseallowed = undefined;
  player calloutmarkerping::function_d34345aa1f30ebba();
}

function function_fe79a9fdbf05ad55(kiosk) {
  player = self;
  level endon(#"game_ended");
  player endon(#"disconnect");
  player endon(#"death");
  player childthread function_ebc5b9cb20d7ef2(kiosk);
  utility::waittill_any_ents(player, "death", player, "last_stand_enter", player, "meatshield_victim_start", player, "exit_quick_purchase_zone", level, "game_ended");

  if(isDefined(player)) {
    function_f8b7eed121abd17c();
  }
}

function private function_9342408f4c74341c(var_8ff852348df82557) {
  player = self;
  player setclientomnvar("ui_buystation_purchase_response", var_8ff852348df82557);
}

function private function_910cd58b1d8df9a0(var_8ff852348df82557) {
  player = self;

  if(var_8ff852348df82557 == 1 && getdvarint(@ "hash_ed6e4ffa933af621", 1)) {
    if(!isDefined(player.br_kiosk) || !player.br_kiosk.var_dea12ed962e61597) {
      player function_9342408f4c74341c(1);
      return;
    }
  }

  player _closepurchasemenuwithresponse(var_8ff852348df82557);
}

function _closepurchasemenuwithresponse(var_8ff852348df82557) {
  player = self;
  player setclientomnvar("ui_buystation_purchase_response", var_8ff852348df82557);
  player setclientomnvar("ui_buystation_open", 1);
  player setclientomnvar("ui_buystation_override", -1);
  player setclientomnvar("ui_weapon_buystation_override", -1);
  player clearsoundsubmix("iw8_br_plunder_kiosk_menu");
  vehicle_interact::function_f8ec5cbb44385eaa(player.var_d5168c882218a620, player);

  if(isDefined(player.br_kiosk)) {
    if(isDefined(player.br_kiosk) && isDefined(player.br_kiosk.playersusing) && arraycontains(player.br_kiosk.playersusing, player)) {
      player.br_kiosk.playersusing = arrayremove(player.br_kiosk.playersusing, player);
    }

    if(player.br_kiosk.var_dea12ed962e61597) {
      if(var_8ff852348df82557 == 1 && arraycontains(player.br_kiosk.players, player)) {
        player.br_kiosk.players = arrayremove(player.br_kiosk.players, player);
        player.br_kiosk.var_43355c6fab4683be[player.br_kiosk.var_43355c6fab4683be.size] = player;
        player.br_kiosk br_strongholds::function_f4e1ae6ec70d2b0d(player);

        if(player.br_kiosk.players.size <= 0 && !level.var_4a5de2a2eae8e2b0) {
          player.br_kiosk setscriptablepartstate("br_plunder_box_stronghold", "visible_blank");
        }
      }

      player setclientomnvar("ui_open_menu_from_script", 0);
    }
  }

  kiosktype = function_a160f0512ffc87b9(player.br_kiosk);
  player.br_kiosk = undefined;
  player.var_c305bd7c24a54d39 = undefined;
  player.var_d5168c882218a620 = undefined;
  player.armorykioskpurchaseallowed = undefined;
  player.var_b42a76bce637a933 = undefined;
  br_analytics::branalytics_kiosk_menu_event(player, "menu_close", "reason: " + var_8ff852348df82557, kiosktype);
  player notify(#"hash_af164706b76a3248");
  player calloutmarkerping::function_d34345aa1f30ebba();
}

function _purchasemenuclosedbyclient(player) {
  player function_910cd58b1d8df9a0(0);
  player notify(#"hash_af164706b76a3248");
}

function watchtoautoclosemenu(kiosk) {
  player = self;
  player endon(#"disconnect");
  player notify(#"hash_af164706b76a3248");
  player endon(#"hash_af164706b76a3248");
  player childthread _proximitywatcher(kiosk);
  utility::waittill_any_ents(player, "death", player, "last_stand_enter", player, "meatshield_victim_start", player, "pushed_too_far", level, "game_ended");

  if(isDefined(player.pers["telemetry"])) {
    if(player.pers["telemetry"].var_e1567de387d39e8c) {
      player.pers["telemetry"].var_765f9934ae1cca3e = 1;
      player.pers["telemetry"].var_e1567de387d39e8c = 0;
    }
  }

  player function_910cd58b1d8df9a0(2);
}

function _proximitywatcher(kiosk) {
  if(game_utility::function_a43ada404e8c591f() && isint(kiosk)) {
    kiosk = self;
  }

  player = self;
  var_b3e005a39a3a3821 = 64;
  var_73df111cf32046f7 = getdvarfloat(@ "hash_ecd52993b5dab130", 128) + var_b3e005a39a3a3821;
  maxdistsquared = var_73df111cf32046f7 * var_73df111cf32046f7;

  while(true) {
    wait 0.1;
    var_91786b0e20cc176b = distancesquared(player.origin, kiosk.origin);

    if(var_91786b0e20cc176b > maxdistsquared) {
      player notify(#"pushed_too_far");
      break;
    }
  }
}

function _getequipmentammotomax(equipmentref) {
  player = self;

  if(!isDefined(equipmentref)) {
    return 0;
  }

  ammo = player equipment_mp::getequipmentammo(equipmentref);
  ammomax = player equipment_mp::getequipmentmaxammo(equipmentref);
  return max(0, ammomax - ammo);
}

function _maxoutequipmentammo(equipmentref) {
  player = self;

  if(!isDefined(equipmentref)) {
    return 0;
  }

  ammo = player equipment_mp::getequipmentammo(equipmentref);
  ammomax = player equipment_mp::getequipmentmaxammo(equipmentref);

  if(ammo < ammomax) {
    player equipment_mp::setequipmentammo(equipmentref, ammomax);
  }
}

function function_cc169fb4f3b9afdc() {}

function _findgivearmoramountanddropleftovers(fromkiosk, var_94a2938c1379707) {
  player = self;
  armorcount = player equipment_mp::getequipmentslotammo("health");

  if(!isDefined(armorcount)) {
    armorcount = 0;
  }

  maxarmorcount = player equipment_mp::getequipmentmaxammo(level.armorref ?? "equip_armorplate");

  if(getdvarint(@ "scr_br_alt_mode_gg", 0)) {
    bundlecount = 2;
  } else {
    bundlecount = 5;
  }

  giveamount = int(max(min(bundlecount, maxarmorcount - armorcount), 0));
  dropamount = bundlecount - giveamount;

  if(common_inventory::function_7ec5937e3b3d86e0("brloot_armor_plate")) {
    lootid = loot::function_d3e3bcaea591a6a2("brloot_armor_plate");
    fakepickup = spawnStruct();
    fakepickup.scriptablename = "brloot_armor_plate";
    fakepickup.count = dropamount;
    leftover = player namespace_b89e5a196c93a093::additemtobackpack(lootid, fakepickup, 1);

    if(leftover > 0 && !var_94a2938c1379707) {
      baseorigin = player.origin;
      baseangles = player.angles;

      if(fromkiosk && isDefined(player.br_kiosk)) {
        baseorigin = player.br_kiosk.centerbottom ?? player.br_kiosk.origin;
        baseangles = player.br_kiosk.angles;
      }

      spawnoptions = namespace_9d8e359c3b1041e5::function_39104c6ed6c82786(baseorigin, baseangles);
      namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc("brloot_armor_plate", dropamount, spawnoptions);
    }
  } else if(dropamount > 0 && !var_94a2938c1379707) {
    baseorigin = player.origin;
    baseangles = player.angles;

    if(fromkiosk && isDefined(player.br_kiosk)) {
      baseorigin = player.br_kiosk.centerbottom ?? player.br_kiosk.origin;
      baseangles = player.br_kiosk.angles;
    }

    spawnoptions = namespace_9d8e359c3b1041e5::function_39104c6ed6c82786(baseorigin, baseangles);
    namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc("brloot_armor_plate", dropamount, spawnoptions);
  }

  return giveamount;
}

function _validateitempurchase(kiosk, itemdata, var_34fb6ff55f0a6c4b, var_3a7c536abcf46aa7, var_6165334f32674d8) {
  player = self;
  var_a2c9b9cfdf3d3a32 = var_6165334f32674d8 ? 2 : 0;
  var_b88354ac88608570 = var_a2c9b9cfdf3d3a32 == 2 ? 0 : 1;

  if(itemdata.filtered) {
    player function_910cd58b1d8df9a0(24);
    return 0;
  }

  var_a7312c79d1e49aa4 = function_b2b8b8e2eedcc21d(kiosk, itemdata.entryref);

  if(!var_a7312c79d1e49aa4) {
    player function_910cd58b1d8df9a0(24);
    return 0;
  }

  itemstock = function_a014fb6ec469e815(kiosk, itemdata.entryref);

  if(itemstock <= 0) {
    player function_910cd58b1d8df9a0(24);
    return 0;
  }

  var_6355b03aa74e720b = player currency::get_currency_amount("cash");
  var_ffc4c62576ecef5a = _getactualcost(player, itemdata);

  if(!isDefined(var_6355b03aa74e720b)) {
    player currency::set_currency_amount("cash", 0);
    var_6355b03aa74e720b = player currency::get_currency_amount("cash");
  }

  if(var_6355b03aa74e720b < var_ffc4c62576ecef5a) {
    player function_910cd58b1d8df9a0(3);
    return 0;
  }

  if(isDefined(itemdata.unlocksublocation)) {
    var_75a742bec8c70ee2 = namespace_947907a9df1b18c7::function_902ad22eabe0eeeb(player, itemdata.unlocksublocation);

    var_d7911b09d714d8b2 = getdvarint(@ "hash_7c258033cf2231ad", -1);

    if(var_d7911b09d714d8b2 >= 0) {
      var_75a742bec8c70ee2 = itemdata.unlocksublocation == var_d7911b09d714d8b2;
    }

    if(!var_75a742bec8c70ee2) {
      return 0;
    }
  }

  if(utility::issharedfuncdefined(#"gametype", #"hash_17812df302dd419a")) {
    result = player utility::callsharedfunc(#"gametype", #"hash_17812df302dd419a", kiosk, itemdata);

    if(isDefined(result)) {
      if(!result) {
        return 0;
      } else {
        return 1;
      }
    }
  }

  if(itemdata.type == "killstreak") {
    if(!var_34fb6ff55f0a6c4b) {
      if(player br_pickups::haskillstreak(itemdata.ref)) {
        if(var_b88354ac88608570) {
          player function_910cd58b1d8df9a0(4);
        }

        return var_a2c9b9cfdf3d3a32;
      }
    }
  } else if(itemdata.type == "fieldupgrade" || itemdata.type == "super") {
    if(player supers_mp::issuperinuse()) {
      if(var_b88354ac88608570) {
        player function_910cd58b1d8df9a0(6);
      }

      return var_a2c9b9cfdf3d3a32;
    }

    if(!var_34fb6ff55f0a6c4b) {
      currentsuperref = player supers_mp::getcurrentsuperref();

      if(itemdata.ref == currentsuperref) {
        if(var_b88354ac88608570) {
          player function_910cd58b1d8df9a0(5);
        }

        return var_a2c9b9cfdf3d3a32;
      }
    }
  } else if(itemdata.type == "perk") {
    if(isDefined(player.perks[itemdata.ref])) {
      if(var_b88354ac88608570) {
        player function_910cd58b1d8df9a0(5);
      }

      return var_a2c9b9cfdf3d3a32;
    }
  } else if(itemdata.type == "equipment") {
    if(var_3a7c536abcf46aa7) {
      return 2;
    }

    var_b96c8ec5bac6592f = spawnStruct();
    var_b96c8ec5bac6592f.scriptablename = itemdata.entryref;
    var_b96c8ec5bac6592f.count = 1;
    canpickupresult = br_pickups::cantakepickup(var_b96c8ec5bac6592f, 1);

    switch (canpickupresult) {
      case 1:
      case 20:
        break;
      default:
        if(var_b88354ac88608570) {
          player function_910cd58b1d8df9a0(7);
        }

        return var_a2c9b9cfdf3d3a32;
    }
  } else if(itemdata.type == "weapon") {
    if(player.var_7d8f815745a82164) {
      if(isDefined(level.br_pickups) && isDefined(level.br_pickups.var_9d247aba85e39454)) {
        player hud_message::showerrormessage(level.br_pickups.var_9d247aba85e39454);
      }

      return 0;
    }

    newweapon = br_pickups::getfullweaponobjforscriptablepartname(itemdata.ref);

    if(isDefined(newweapon)) {
      foreach(weap in player.primaryweapons) {
        if(issameweapon(weap, newweapon)) {
          if(var_b88354ac88608570) {
            player function_910cd58b1d8df9a0(7);
          }

          return 0;
        }
      }

      if(namespace_b89e5a196c93a093::function_787d2ebb0cc2e86f(player)) {
        var_4ca7d90975eacf7f = namespace_b89e5a196c93a093::function_3b4976a12ea5037b(player);

        if(issameweapon(var_4ca7d90975eacf7f, newweapon)) {
          if(var_b88354ac88608570) {
            player function_910cd58b1d8df9a0(7);
          }

          return 0;
        }
      }
    }

    return 1;
  } else if(itemdata.type == "special" || itemdata.type == "persistent") {
    switch (itemdata.ref) {
      case #"hash_2dcde97962801ba9":
      case #"hash_a825dc92f843028d":
      case #"hash_25789111b74943b4":
        if(game_utility::function_a43ada404e8c591f()) {
          var_b96c8ec5bac6592f = spawnStruct();
          var_b96c8ec5bac6592f.scriptablename = "brloot_armor_plate";

          if(itemdata.ref == "armor_bundle") {
            var_b96c8ec5bac6592f.count = 5;
          } else {
            var_b96c8ec5bac6592f.count = 1;
          }

          canpickupresult = br_pickups::cantakepickup(var_b96c8ec5bac6592f);

          if(canpickupresult != 1) {
            if(var_b88354ac88608570) {
              player function_910cd58b1d8df9a0(7);
            }

            return var_a2c9b9cfdf3d3a32;
          }
        }

        break;
      case #"hash_a7a7446a3194cb49":
        var_ec69fadc35ec1649 = armor::function_c600b2d5e82ce2d5();

        if(!var_ec69fadc35ec1649) {
          if(var_b88354ac88608570) {
            player function_910cd58b1d8df9a0(7);
          }

          return var_a2c9b9cfdf3d3a32;
        }

        break;
      case #"hash_1b71e2c3430cd301":
      case #"hash_2d1a1b811aed6b26":
      case #"hash_4808e1f340e11163":
      case #"hash_dcf82d1f65a6b16e":
      case #"hash_d01e387e6d238502":
        if(var_3a7c536abcf46aa7) {
          return 2;
        }

        var_b96c8ec5bac6592f = spawnStruct();
        var_b96c8ec5bac6592f.scriptablename = gasmask::getscriptablename(itemdata.ref);
        assert(isDefined(var_b96c8ec5bac6592f.scriptablename));
        var_b96c8ec5bac6592f.count = gasmask::getmaxhealth(var_b96c8ec5bac6592f.scriptablename);
        canpickupresult = br_pickups::cantakepickup(var_b96c8ec5bac6592f, 1);

        switch (canpickupresult) {
          case 1:
          case 20:
            break;
          default:
            if(var_b88354ac88608570) {
              player function_910cd58b1d8df9a0(7);
            }

            return var_a2c9b9cfdf3d3a32;
        }

        break;
      case #"hash_e67a71b27007444":
        if(var_3a7c536abcf46aa7) {
          return 2;
        }

        var_f5d73f4cb63c65db = 0;

        if(player _getequipmentammotomax(player.equipment["primary"]) > 0) {
          var_f5d73f4cb63c65db = 1;
        } else if(player _getequipmentammotomax(player.equipment["secondary"]) > 0) {
          var_f5d73f4cb63c65db = 1;
        } else if(!player item_weapon::function_9569f8c5584b505c()) {
          var_f5d73f4cb63c65db = 1;
        }

        if(!var_f5d73f4cb63c65db) {
          if(var_b88354ac88608570) {
            player function_910cd58b1d8df9a0(7);
          }

          return var_a2c9b9cfdf3d3a32;
        }

        break;
      case #"hash_3839e36b1d747574":
      case #"hash_6613e243265c4795":
        if(namespace_9d8e359c3b1041e5::respawntokendisabledsharedfunc()) {
          if(var_b88354ac88608570) {
            player function_910cd58b1d8df9a0(9);
          }

          return 0;
        }

        if(var_3a7c536abcf46aa7) {
          return 2;
        }

        if(player.hasrespawntoken) {
          if(var_b88354ac88608570) {
            player function_910cd58b1d8df9a0(10);
          }

          return 0;
        }

        break;
      case #"hash_f7eba4352eb7f7ba":
        if(br_public::function_b648dc1bd1363daf()) {
          if(var_b88354ac88608570) {
            player function_910cd58b1d8df9a0(9);
          }

          return 0;
        }

        if(var_3a7c536abcf46aa7) {
          return 2;
        }

        if(player br_public::function_70c1f4b75530023f()) {
          if(var_b88354ac88608570) {
            player function_910cd58b1d8df9a0(10);
          }

          return 0;
        }

        break;
      case #"hash_1c3e21ffbc842487":
      case #"hash_4f292feb06ad9942":
        if(var_3a7c536abcf46aa7) {
          return 2;
        }

        if(player laststand::hasselfrevivetoken()) {
          if(var_b88354ac88608570) {
            player function_910cd58b1d8df9a0(10);
          }

          return var_a2c9b9cfdf3d3a32;
        }

        break;
      case #"hash_3a0285dc5b457e3a":
        if(var_3a7c536abcf46aa7) {
          return 2;
        }

        var_b96c8ec5bac6592f = spawnStruct();
        var_b96c8ec5bac6592f.scriptablename = "brloot_offhand_advancedsupplydrop";
        var_b96c8ec5bac6592f.count = 1;
        canpickupresult = br_pickups::cantakepickup(var_b96c8ec5bac6592f, 1);

        if(canpickupresult != 1) {
          if(var_b88354ac88608570) {
            player function_910cd58b1d8df9a0(7);
          }

          return var_a2c9b9cfdf3d3a32;
        }

        break;
      case #"hash_b41ab83f39326993":
        if(isDefined(level.br_circle)) {
          if(var_b88354ac88608570) {
            player function_910cd58b1d8df9a0(17);
          }

          return var_a2c9b9cfdf3d3a32;
        }

        break;
      case #"hash_532a5678aa4979f3":
        if(isDefined(level.br_circle) || level.brgametype.circlerunning) {
          if(var_b88354ac88608570) {
            player function_910cd58b1d8df9a0(9);
          }

          return var_a2c9b9cfdf3d3a32;
        }

        break;
      case #"hash_83584572ba67a745":
        if(!player function_d1ff77addfcea8d2()) {
          if(var_b88354ac88608570) {
            player function_910cd58b1d8df9a0(21);
          }

          return var_a2c9b9cfdf3d3a32;
        }

        break;
      case #"hash_546ee28ea1d0dc10":
        if(!player function_f6d3df6bd8daadaf("armor")) {
          if(var_b88354ac88608570) {
            player function_910cd58b1d8df9a0(20);
          }

          return var_a2c9b9cfdf3d3a32;
        }

        break;
      case #"hash_99e995f94c6d662b":
        if(!player function_51cf7c5155f03c09()) {
          if(var_b88354ac88608570) {
            player function_910cd58b1d8df9a0(19);
          }

          return var_a2c9b9cfdf3d3a32;
        }

        break;
      case #"hash_63edc28701e80b73":
        if(!player function_f6d3df6bd8daadaf("trophy")) {
          if(var_b88354ac88608570) {
            player function_910cd58b1d8df9a0(20);
          }

          return var_a2c9b9cfdf3d3a32;
        }

        break;
      case #"hash_8db3828479a5780b":
        if(!player function_f6d3df6bd8daadaf("uav")) {
          if(var_b88354ac88608570) {
            player function_910cd58b1d8df9a0(20);
          }

          return var_a2c9b9cfdf3d3a32;
        }

        break;
      case #"hash_7cf102dbc7cbbbc5":
        if(!player function_f6d3df6bd8daadaf("barrel")) {
          if(var_b88354ac88608570) {
            player function_910cd58b1d8df9a0(20);
          }

          return var_a2c9b9cfdf3d3a32;
        }

        break;
      case #"hash_63d4978a15e681a8":
        if(!player br_gametype_truckwar::function_69613cfdb96f05b8()) {
          if(var_b88354ac88608570) {
            player function_910cd58b1d8df9a0(23);
          }

          return 0;
        }

        break;
      case #"hash_a500f53d3e52d6e":
      case #"hash_5cdbaa0bf3e5ebfe":
      case #"hash_75ca97f27fab119c":
      case #"hash_8709a7ef11ecdbea":
      case #"hash_ac45395faab66eb2":
      case #"hash_ac453a5faab67045":
        if(var_3a7c536abcf46aa7) {
          return 1;
        }

        var_b96c8ec5bac6592f = spawnStruct();
        var_b96c8ec5bac6592f.scriptablename = itemdata.entryref;
        var_b96c8ec5bac6592f.count = 1;
        canpickupresult = br_pickups::cantakepickup(var_b96c8ec5bac6592f);

        switch (canpickupresult) {
          case 1:
          case 20:
            break;
          default:
            if(var_b88354ac88608570) {
              player function_910cd58b1d8df9a0(7);
            }

            return var_a2c9b9cfdf3d3a32;
        }
      case #"hash_2e68ca53eaf9ae70":
      case #"hash_2e68cd53eaf9b329":
      case #"hash_2fc44f64748f8c8e":
      case #"hash_6235851dae0eeca8":
      case #"hash_6c0c806bbf705a0c":
      case #"hash_a2240c78d2ced063":
      case #"hash_baa7a6f9de5c563d":
      case #"hash_bb639a6ed9e9b88a":
      case #"hash_bbf617dca645120c":
      case #"hash_bbf61adca64516c5":
      case #"hash_a179bb412a3a080d":
      case #"hash_dda8890cb35ca0bf":
      case #"hash_e4154ddbab061c63":
      case #"hash_f6bd03bdc3846abe":
      case #"hash_a179b8412a3a0354":
      case #"hash_fd8da3bdddb8e1c2":
        objective = undefined;

        if(isDefined(level.var_dfb2277145204ce4)) {
          objective = player[[level.var_dfb2277145204ce4]]();
        }

        if(isDefined(objective) && isDefined(level.var_4aabf66864c03ef4) && [[level.var_4aabf66864c03ef4]](objective.objectivekey, player.team, itemdata.ref)) {
          if(var_b88354ac88608570) {
            player function_910cd58b1d8df9a0(17);
          }

          return var_a2c9b9cfdf3d3a32;
        }

        break;
      case #"hash_bd3c5bede4f8165f":
      case #"hash_c31089e2e50b5079":
        break;
      case #"hash_9789620b82d8908c":
      case #"hash_f0fd4758cf2900f0":
      case #"hash_f4fe496941705c28":
        break;
    }
  } else if(itemdata.type == "secondary_victory") {
    if(isDefined(level.secondaryvictory) && isDefined(level.secondaryvictory.var_8d3bef423cae23c0)) {
      response = [[level.secondaryvictory.var_8d3bef423cae23c0]]();

      if(response == 1 || response == 2) {
        return 1;
      } else {
        player function_910cd58b1d8df9a0(response);
        return 0;
      }
    } else {
      return 0;
    }
  }

  return 1;
}

function _killstreakneedslocationselection(killstreakref) {
  switch (killstreakref) {
    case #"hash_8c766d6477287bb6":
    case #"hash_b4ac3581c343a029":
      return 1;
    case #"hash_634b246c3da5c56f":
      return 0;
    default:
      assertmsg("<dev string:x19b>" + killstreakref);
      return 0;
  }
}

function _locationselectioninterrupt() {
  player = self;
  utility::waittill_any_ents(player, "death", level, "game_ended");
  player notify(#"cancel_location");
}

function _handlekillstreakpurchase(itemdata, dropcurrent, droppurchased, var_6432f32bb6fece8b) {
  player = self;
  player endon(#"disconnect");
  activateimmediately = getdvarint(@ "hash_e516a6aa0d85b36d", 0);

  if(!activateimmediately) {
    player br_pickups::forcegivekillstreak(itemdata.ref, dropcurrent, 1, droppurchased, var_6432f32bb6fece8b);
    function_75dbb34857ca590b(player, itemdata, "killstreak", "br_killstreak_purchased");
    return;
  }

  if(_killstreakneedslocationselection(itemdata.ref)) {
    var_e90a12eef0296bb0 = player.br_kiosk;
    player function_910cd58b1d8df9a0(16);
    player player::_freezecontrols(1, undefined, "kiosk");
    player beginlocationselection(0, 0, "circle_marker", 0, 4);
    player childthread _locationselectioninterrupt();
    returninfo = player mapselect::waittill_confirm_or_cancel("confirm_location", "cancel_location");
    player endlocationselection();
    player player::_freezecontrols(0, 1, "kiosk");

    if(isDefined(returninfo) && returninfo.string == "confirm_location") {
      locationtrace = br::traceselectedmaplocation(returninfo.location);
      player.kstargetlocation = locationtrace["position"];
      usesuccess = player br_pickups::forceusekillstreak(itemdata.ref);

      if(usesuccess) {
        function_75dbb34857ca590b(player, itemdata, "killstreak", "br_killstreak_purchased_and_activated");
      }
    } else {
      player thread _runpurchasemenu(var_e90a12eef0296bb0);
    }

    return;
  }

  player br_pickups::forcegivekillstreak(itemdata.ref, dropcurrent, 1, var_6432f32bb6fece8b);
  usesuccess = player br_pickups::forceusekillstreak(itemdata.ref);

  if(usesuccess) {
    function_75dbb34857ca590b(player, itemdata, "killstreak", "br_killstreak_purchased_and_activated");
  }
}

function function_9879ed7ad9cc5cce(itemdata, var_c759afb192fb9773, var_32ea837928cb84cf, var_6432f32bb6fece8b) {
  scriptablename = itemdata.ref;
  var_b3dc1bcc4c00a24e = spawnStruct();
  var_b3dc1bcc4c00a24e.scriptablename = scriptablename;
  var_b3dc1bcc4c00a24e.origin = self.origin;
  var_b3dc1bcc4c00a24e.count = 1;
  var_b3dc1bcc4c00a24e.maxcount = level.br_pickups.maxcounts[scriptablename];
  var_b3dc1bcc4c00a24e.stackable = level.br_pickups.stackable[scriptablename];
  [ammo, ammoleft, ammoalt] = br_gametype_dmz::getdefaultweaponammo(level.br_lootiteminfo[scriptablename].fullweaponobj);
  var_b3dc1bcc4c00a24e.count = ammo * 3;
  var_b3dc1bcc4c00a24e.countlefthand = ammoleft;
  var_b3dc1bcc4c00a24e.countalt = ammoalt;
  function_4884b5be535991e5(scriptablename);
  script::demoforcesre("Removed a br_weapons function as br_weapons is deprecated. Add in common_item system logic instead to handle if this is needed still");
  function_75dbb34857ca590b(self, itemdata, "weapon");
}

function function_520e9890f84b9b3() {
  isinventorydisabled = !namespace_947907a9df1b18c7::function_926a8f8643d34690();
  var_6c1a84ee7d5503b5 = !namespace_b89e5a196c93a093::function_b7b8a2d7ac9eb88b();
  return isinventorydisabled && var_6c1a84ee7d5503b5;
}

function function_fe65760fc0735e62(var_6432f32bb6fece8b, var_8aa41fd8bf475ba3) {
  dropstruct = pickups::function_f71dd588dc4f6288();
  fromkiosk = 1;

  if(fromkiosk && isDefined(self.br_kiosk) && isDefined(self.br_kiosk.dropstruct)) {
    slotindex = self.br_kiosk br_pickups::function_ef8a0f215f5f8b92();
    self.br_kiosk.dropstruct.dropidx = slotindex;
    dropstruct = self.br_kiosk.dropstruct;
  }

  br_pickups::dropequipmentinslot(dropstruct, "super", fromkiosk, 1, var_6432f32bb6fece8b, undefined, undefined, undefined, undefined, var_8aa41fd8bf475ba3);
}

function function_2b54c24b2aeb9c5b(var_8aa41fd8bf475ba3) {
  fakepickup = spawnStruct();
  fakepickup.scriptablename = var_8aa41fd8bf475ba3;
  fakepickup.count = 1;
  lootid = loot::function_d3e3bcaea591a6a2(var_8aa41fd8bf475ba3);
  namespace_b89e5a196c93a093::additemtobackpack(lootid, fakepickup, undefined, undefined, 1);
}

function _handlefieldupgradepurchase(itemdata, var_c759afb192fb9773, var_32ea837928cb84cf, var_6432f32bb6fece8b) {
  if(supers_mp::issuperinuse()) {
    var_8aa41fd8bf475ba3 = undefined;

    foreach(scriptablename, supername in level.br_pickups.var_bc722094bd45cfd2) {
      if(supername == itemdata.ref) {
        var_8aa41fd8bf475ba3 = scriptablename;
        break;
      }
    }

    if(isDefined(var_8aa41fd8bf475ba3)) {
      if(function_520e9890f84b9b3()) {
        function_fe65760fc0735e62(var_6432f32bb6fece8b, var_8aa41fd8bf475ba3);
      } else {
        function_2b54c24b2aeb9c5b(var_8aa41fd8bf475ba3);
      }

      function_75dbb34857ca590b(self, itemdata, "fieldUpgrade", "br_field_upgrade_purchased");
    }

    return;
  }

  br_pickups::forcegivesuper(itemdata.ref, var_c759afb192fb9773, 1, var_32ea837928cb84cf, var_6432f32bb6fece8b);
  function_75dbb34857ca590b(self, itemdata, "fieldUpgrade", "br_field_upgrade_purchased");

  if((level.allowsupers || supers_mp::function_31f00fe6e0334d03()) && !var_32ea837928cb84cf) {
    supers_mp::givesuperpoints(supers_mp::getsuperpointsneeded(), undefined, undefined, undefined, 1);
  }
}

function function_e2a4e66bd1b17029(itemdata, var_c759afb192fb9773, var_32ea837928cb84cf, var_6432f32bb6fece8b) {
  dummydata = spawnStruct();
  purchasesuccess = 0;
  br_gametype_truckwar::function_337995b87b58fe3c();

  if(br_gametype_truckwar::function_fe8835b9f00d3c4d()) {
    assert(isDefined(level.br_pickups.var_bc722094bd45cfd2["<dev string:x1c1>"]), "<dev string:x1e4>");
    dummydata.ref = level.br_pickups.var_bc722094bd45cfd2["brloot_offhand_advancedvehicledrop"];

    if(supers_mp::issuperinuse()) {
      fakepickup = spawnStruct();
      fakepickup.scriptablename = "brloot_offhand_advancedvehicledrop";
      fakepickup.count = 1;
      lootid = loot::function_d3e3bcaea591a6a2("brloot_offhand_advancedvehicledrop");
      namespace_b89e5a196c93a093::additemtobackpack(lootid, fakepickup, undefined, undefined, 1);
    } else {
      br_pickups::forcegivesuper(dummydata.ref, var_c759afb192fb9773, 1, var_32ea837928cb84cf, var_6432f32bb6fece8b);

      if((level.allowsupers || supers_mp::function_31f00fe6e0334d03()) && !var_32ea837928cb84cf) {
        supers_mp::givesuperpoints(supers_mp::getsuperpointsneeded(), undefined, undefined, undefined, 1);
      }
    }

    purchasesuccess = 1;
  } else {
    dummydata.ref = "veh9_mil_lnd_mrap";
    purchasesuccess = _handlevehiclepurchase(dummydata, var_c759afb192fb9773, 1);

    if(purchasesuccess) {
      thread br_gametype_dmz::showdmzsplash("truckwar_vehicle_deploying", level.teamdata[self.team]["players"]);
    } else {
      thread hud_message::showerrormessage("MP/VEHICLE_PURCHASE_FAILED");
    }
  }

  return purchasesuccess;
}

function _handlevehiclepurchase(itemdata, var_c759afb192fb9773, var_fc8dc379a22f172e) {
  assert(isDefined(self.br_kiosk), "<dev string:x27c>");

  if(!vehicle_spawn::can_spawn_vehicle(itemdata.ref, undefined, undefined, "KIOSK")) {
    return false;
  }

  if(vehicle::is_in_vehicle(1)) {
    return false;
  }

  isontrain = train_utility::player_standing_on_train();
  spawndata = spawnStruct();

  if(isDefined(self.br_kiosk.vehiclespawn)) {
    spawndata.origin = self.br_kiosk.vehiclespawn.origin;
    spawndata.angles = self.br_kiosk.vehiclespawn.angles;
  }

  if(!isDefined(spawndata.origin)) {
    if(isontrain) {
      spawndata.origin = self.br_kiosk.origin + anglesToForward(self.br_kiosk.angles) * -150 + (0, 0, 60);
    } else {
      spawndata.origin = self.br_kiosk.origin + anglesToForward(self.br_kiosk.angles) * 100 + (0, 0, 60);
    }
  }

  if(!isDefined(spawndata.angles)) {
    spawndata.angles = (0, self.br_kiosk.angles[1] + 90, 0);
  }

  if(var_fc8dc379a22f172e) {
    spawndata.var_c95d646de6b9216c = 1;
    spawndata.var_adf88eb9d76dbcc6 = 1;
    spawndata.var_5deb24d6fac0806b = 1;
    spawndata.var_be20d52d9ea88e67 = 1;
  }

  if(!vehicle_spawn::function_c49e68f891a06e6f(spawndata.origin, itemdata.ref)) {
    return false;
  }

  thread function_29e5da897c7fb1fa(itemdata, spawndata, var_fc8dc379a22f172e);
  return true;
}

function function_29e5da897c7fb1fa(itemdata, spawndata, var_fc8dc379a22f172e) {
  level endon(#"game_ended");
  spawndata.spawntype = "KIOSK";

  if(vehicle_airdrop::can_airdrop(itemdata.ref)) {
    vehicle = vehicle_airdrop::vehicle_airdrop(itemdata.ref, spawndata);
  } else {
    vehicle = vehicle::spawn(itemdata.ref, spawndata);
  }

  if(var_fc8dc379a22f172e) {
    br_gametype_truckwar::function_172dbee6aed28df8(vehicle, self.team, 1);
    thread br_gametype_truckwar::function_ab3047138def638c(vehicle);
    thread br_gametype_truckwar::function_fb403d7f38efc744(vehicle);
    vehicle setscriptablepartstate("tag_buystation", "buystation_usable");
    br_gametype_truckwar::function_5ab4f3006e8c8ff0(self.team);
    thread br_gametype_dmz::showdmzsplash("truckwar_vehicle_spawn_enabled", level.teamdata[self.team]["alivePlayers"]);
  }

  if(!isDefined(vehicle)) {
    return;
  }

  vehicle vehicle_spawn::prevent_respawn();

  if(isDefined(self)) {
    newpingindex = calloutmarkerping::function_81aa43aad6e47820(vehicle getentitynumber());
    vehicle thread calloutmarkerping::function_3c501da3379eca0a(self, newpingindex, ["death"], ["vehicle_owner_update"]);
  }
}

function function_d1ff77addfcea8d2() {
  player = self;
  vehicle = player.var_d5168c882218a620;

  if(isDefined(vehicle)) {
    if(vehicle.health == vehicle.maxhealth) {
      return false;
    }

    return true;
  }

  return false;
}

function function_51cf7c5155f03c09() {
  player = self;
  vehicle = player.var_d5168c882218a620;

  if(isDefined(vehicle)) {
    if(isDefined(vehicle.trophyammo) && isDefined(vehicle.var_ab799260fca86660) && vehicle.trophyammo == vehicle.var_ab799260fca86660) {
      return false;
    } else {
      return true;
    }
  }

  return false;
}

function function_f6d3df6bd8daadaf(upgradetype) {
  player = self;
  vehicle = player.var_d5168c882218a620;

  if(isDefined(vehicle)) {
    if(vehicle_interact::upgrade_activated(vehicle, upgradetype)) {
      return false;
    } else {
      return true;
    }
  }

  return false;
}

function _handlevehiclerepair(itemdata, var_c759afb192fb9773) {
  player = self;
  vehicle = player.var_d5168c882218a620;

  if(isDefined(vehicle)) {
    if(vehicle.health == vehicle.maxhealth) {
      return false;
    }

    var_5cc8bd1686cafb31 = getdvarfloat(@ "hash_3c1b0adf9da014a0", 0.25);
    var_7ce4277b31b82c7e = int(vehicle.maxhealth * var_5cc8bd1686cafb31);
    vehicle vehicle_damage::add_health(var_7ce4277b31b82c7e);
    playsoundatpos(vehicle.origin + (0, 0, 20), "veh_truckwars_repair");
    br_gametype_truckwar::function_b685b7bab062d6bd(vehicle);

    if(vehicle.armoractive) {
      br_gametype_truckwar::function_e80e774a7affa200(vehicle);
    }

    players = teams::getteamdata(self.team, "players");

    foreach(player in players) {
      if(getdvarint(@ "hash_38d15e2d7ddbf066", 1) == 1) {
        player damagefeedback::hudicontype("truckheal");
      }

      player omnvar_utility::setcachedclientomnvar("ui_br_team_cash_pockets", vehicle.health);
      player omnvar_utility::setcachedclientomnvar("ui_br_team_cash_banked", vehicle.maxhealth);
    }

    return true;
  }

  return false;
}

function function_d41a3420504e87e5(upgradetype) {
  player = self;
  vehicle = player.var_d5168c882218a620;

  if(isDefined(vehicle)) {
    vehicle_interact::give_upgrade(vehicle, upgradetype, player);
    return true;
  }

  return false;
}

function function_3d46d0a4b47ce05d(upgradetype) {
  player = self;
  vehicle = player.var_d5168c882218a620;

  if(isDefined(vehicle)) {
    if(vehicle_interact::upgrade_activated(vehicle, upgradetype)) {
      return false;
    } else {
      vehicle_interact::give_upgrade(vehicle, upgradetype, player);
      return true;
    }
  }

  return false;
}

function function_23440189779263bb(itemdata, var_c759afb192fb9773, var_32ea837928cb84cf, var_6432f32bb6fece8b) {
  killstreaks::awardkillstreak(itemdata.ref, "other");
  thread hud_message::showsplash("br_killstreak_purchased");
  armorykioskused(0, undefined, undefined, self);
}

function function_93d2ce2fa6d16631(itemdata, var_c759afb192fb9773, var_32ea837928cb84cf, var_6432f32bb6fece8b) {
  perkpackage::perkpackage_giveoverridefieldupgrades(itemdata.ref);
  supers_mp::givesuper(itemdata.ref, 1);
  thread hud_message::showsplash("br_field_upgrade_purchased");

  if((level.allowsupers || supers_mp::function_31f00fe6e0334d03()) && !var_32ea837928cb84cf) {
    supers_mp::givesuperpoints(supers_mp::getsuperpointsneeded(), undefined, undefined, undefined, 1);
  }

  armorykioskused(0, undefined, undefined, self);
}

function function_c04a2c586ae015f1(itemdata, var_c759afb192fb9773, var_32ea837928cb84cf, var_6432f32bb6fece8b) {
  perkpackage::perkpackage_giveoverridefieldupgrades(itemdata.ref);
  supers_mp::givesuper(itemdata.ref, 1);
  thread hud_message::showsplash("br_field_upgrade_purchased");

  if((level.allowsupers || supers_mp::function_31f00fe6e0334d03()) && !var_32ea837928cb84cf) {
    supers_mp::givesuperpoints(supers_mp::getsuperpointsneeded(), undefined, undefined, undefined, 1);
  }

  armorykioskused(0, undefined, undefined, self);
}

function function_a1250ea42f1bf60a(itemdata, dropcurrent, droppurchased, var_6432f32bb6fece8b) {
  self endon(#"disconnect");
  perk::giveperk(itemdata.ref);
  function_75dbb34857ca590b(self, itemdata, "perk", itemdata.ref);
  armorykioskused(0, undefined, undefined, self);
}

function function_669a883780182d9b(itemdata) {
  self endon(#"disconnect");
  function_75dbb34857ca590b(self, itemdata, "operator_skin");
  self.operatorcustomization.skinref = tablelookup("stringtable/operatorskins.csv", 1, itemdata.ref, 0);
  self.operatorcustomization.head = tablelookup("stringtable/operatorskins.csv", 1, itemdata.ref, 5);
  self.operatorcustomization.body = tablelookup("stringtable/operatorskins.csv", 1, itemdata.ref, 4);

  logstring("<dev string:x2ab>" + itemdata.ref + "<dev string:x2cc>" + self.operatorcustomization.head + "<dev string:x2cc>" + self.operatorcustomization.body);

  teams::setmodelfromcustomization();
}

function function_e61881437be9e820(func, itemdata, var_c759afb192fb9773, var_32ea837928cb84cf, var_6432f32bb6fece8b) {
  level endon(#"game_ended");
  function_75dbb34857ca590b(self, itemdata, itemdata.type);

  if(!isalive(self)) {
    armorykioskused(0, undefined, undefined, self);
  }

  while(!isalive(self)) {
    waitframe();
  }

  self thread[[func]](itemdata, var_c759afb192fb9773, var_32ea837928cb84cf, var_6432f32bb6fece8b);
}

function _purchaseloadout(player, loadoutindex, var_c759afb192fb9773) {
  defaultloadout = menus::isloadoutindexdefault(loadoutindex);
  loadoutitemdata = undefined;

  if(defaultloadout) {
    loadoutitemdata = function_f5050d99c674662("loadout_default");
  } else {
    loadoutitemdata = function_f5050d99c674662("loadout_custom");
  }

  assert(isDefined(loadoutitemdata));
  var_27c2d3f4f5059fab = getdvarint(@ "hash_b7252f55210dd7e9", 0);

  if(var_27c2d3f4f5059fab != 0) {
    loadoutitemdata.cost = var_27c2d3f4f5059fab;
  }

  var_df4e60b1510caced = _getactualcost(player, loadoutitemdata);

  if(player currency::get_currency_amount("cash") < var_df4e60b1510caced) {
    player function_910cd58b1d8df9a0(3);
    return;
  }

  newclasschoice = menus::getclasschoice(loadoutindex);
  br_analytics::branalytics_inventory_snapshot(self, "purchasing_new_loadout");
  dropbehind = getdvarint(@ "hash_6d746a5b4acee20d", 1);
  player.pers["class"] = newclasschoice;
  player.class = newclasschoice;
  newclassdata = player class::preloadandqueueclass(newclasschoice);
  br::br_giveselectedclass(player, var_c759afb192fb9773, dropbehind);
  function_75dbb34857ca590b(player, loadoutitemdata, "loadout", "br_loadout_purchased");

  if(defaultloadout) {
    br_analytics::branalytics_kiosk_purchaseitem(self, var_df4e60b1510caced, "defaultLoadout", "loadout_" + loadoutindex);
    return;
  }

  br_analytics::branalytics_kiosk_purchaseloadout(self, var_df4e60b1510caced, newclassdata);
}

function function_4a8e3513ec9fd461(weaponref, attachmentrefs) {
  itemdata = spawnStruct();
  itemdata.ref = "loadout_primary";
  itemdata.entryref = "loadoutPrimary";
  itemdata.type = "loadout";
  itemdata.cost = function_56342e768e9bc70c(weaponref, attachmentrefs);
  itemdata.firesalediscount = 0;
  return itemdata;
}

function function_f5050d99c674662(itemref) {
  foreach(item in level.br_armory_kiosk.items) {
    if(item.ref == itemref) {
      return item;
    }
  }
}

function function_ea56078d44169b8(player, channel) {
  if(!isDefined(player)) {
    return false;
  }

  if(player.armorykioskpurchaseallowed) {
    return true;
  } else if(level.var_e298f874f79103ed) {
    if(!player isonground() && !isDefined(player.vehicle)) {
      if(channel == "br_item_purchase") {
        player function_910cd58b1d8df9a0(18);
        return false;
      }
    }

    switch (channel) {
      case #"hash_21c87951dc0972dd":
      case #"hash_29076d117d462839":
      case #"hash_482a3d386d85afb8":
      case #"hash_488003205a6f0be9":
      case #"hash_4ef5bb48d3b44264":
      case #"hash_71b29cad01400640":
      case #"hash_b552fe0a04aa5018":
      case #"hash_de1d173000607e3e":
      case #"hash_e9f77d2411926057":
        return true;
    }
  }

  return false;
}

function hideobjective(kiosk) {
  kiosk setscriptablepartstate("objective", "none");
}

function showobjective(kiosk, kioskstate) {
  objectivestate = "active";

  if(isDefined(kioskstate)) {
    switch (kioskstate) {
      case #"hash_b799d1d25a80c481":
        break;
      case #"hash_61f1a95d6bf95699":
        objectivestate = "none";
        break;
      default:
        assertmsg("<dev string:x2ce>" + kioskstate);
        break;
    }
  }

  kiosk setscriptablepartstate("objective", objectivestate);
}

function function_745b5ca209150658(player, targetweapon) {
  dropstruct = pickups::function_f71dd588dc4f6288();
  dropstruct.weaponpickups = [];
  dropstruct.equipprimarypickup = undefined;
  dropstruct.dropidx = int(4);

  if(getdvarint(@ "hash_ac8187887a7808aa", 0)) {
    dropstruct.dropidx += 9;
  }

  foreach(weapon in player.equippedweapons) {
    if(isweapon(weapon) && weapon.inventorytype == "primary" && issameweapon(weapon, targetweapon)) {
      if(br_pickups::shoulddropbrprimary(weapon, player)) {
        ismissionweapon = player br_extract_quest::extract_ismissionweapon(weapon);

        if(!ismissionweapon) {
          if(getdvarint(@ "hash_625378754c018440", 1) && isDefined(player.br_kiosk)) {
            dropinfo = player function_ec8d40a9fedb2f83(player.br_kiosk, dropstruct);
          } else {
            dropinfo = pickups::getitemdroporiginandangles(dropstruct, player.origin, player.angles, player);
          }

          pickupent = br_weapons::weaponspawn(weapon, player, dropinfo, 0, 1);

          if(isDefined(pickupent)) {
            mainammo = player getweaponammoclip(weapon);
            leftammo = player getweaponammoclip(weapon, "left");
            altammo = 0;

            if(weapon.hasalternate) {
              weaponalt = weapon getaltweapon();

              if(br_weapons::br_ammo_type_for_weapon(weaponalt) != br_weapons::br_ammo_type_for_weapon(weapon)) {
                altammo = player getweaponammoclip(weaponalt);
              }
            }

            common_item::items_setitemcount(pickupent, mainammo, leftammo, altammo);
            dropstruct.weaponpickups[dropstruct.weaponpickups.size] = pickupent;
          }
        }
      }

      player inventory_utility::_takeweapon(weapon);
    }
  }
}

function _makekioskpurchase(itemdata) {
  player = self;
  isfiresale = iskioskfiresaleactiveforplayer(player.br_kiosk, player);
  cost = itemdata.cost;

  if(!itemdata.var_8d51203e121463ce) {
    cost = _getactualcost(player, itemdata);
  }

  assert(player currency::get_currency_amount("<dev string:x2e5>") >= cost);

  if(isfiresale && itemdata.firesalediscount > 0) {
    kioskfiresaledoneforplayer(player.br_kiosk, player);
  }

  if(!(br_gametypes::isfeaturedisabled(#"hash_d09f314945445b30") || br_public::isanytutorialorbotpracticematch())) {
    player thread points::doscoreevent(#"br_kioskbuy", undefined, br::calculatepurchasexp(cost, itemdata.type));
  }

  if(cost > 0) {
    player br_plunder::playerplunderkioskpurchase(cost);
  }

  if(!isDefined(level.br_plunder)) {
    level.br_plunder = spawnStruct();
  }

  if(!isDefined(level.br_plunder.kiosk_spent_total)) {
    level.br_plunder.kiosk_spent_total = 0;
  }

  level.br_plunder.kiosk_spent_total += cost;

  if(!isDefined(level.br_plunder.kiosk_num_purchases)) {
    level.br_plunder.kiosk_num_purchases = 0;
  }

  level.br_plunder.kiosk_num_purchases++;
  response = 1;

  if(itemdata.type == "secondary_victory") {
    response = 2;
  }

  if(itemdata.type != "biometric_scan_keycard") {
    if(utility::issharedfuncdefined(#"biometricscan", #"updatefreeitemcount")) {
      [[utility::getsharedfunc(#"biometricscan", #"updatefreeitemcount")]](player, -1);
    }
  }

  player function_910cd58b1d8df9a0(response);
  return cost;
}

function function_75dbb34857ca590b(player, itemdata, itemtyperef, splashref, quantity) {
  cashspent = player _makekioskpurchase(itemdata);

  if(!isDefined(quantity)) {
    quantity = 1;
  }

  lootid = itemdata.lootid;

  if(!isDefined(lootid) || lootid == 0) {
    lootid = loot::getlootidfromref(itemdata.ref);

    if(!isDefined(lootid) || lootid == 0) {
      lootid = loot::function_d3e3bcaea591a6a2(itemdata.ref);

      if(!isDefined(lootid)) {
        lootid = 0;
      }
    }
  }

  if(lootid > 0) {
    method = challenges::function_a23641f33e985edb(0, ae_utility::function_2d1565a236387b2(#"loot_method_bitfield", #"loot"));
    challenges::reportlootitemevent(player, lootid, undefined, method, quantity);
  }

  level notify("buy_station_cash_spent_" + player.team, player, cashspent);
  var_209fdcce39fd01cf = 0;

  if(!isDefined(player.var_71d1107ca176b6e)) {
    player.var_71d1107ca176b6e = [];
  }

  if(!arraycontains(player.var_71d1107ca176b6e, player.br_kiosk)) {
    player.var_71d1107ca176b6e[player.var_71d1107ca176b6e.size] = player.br_kiosk;
    var_209fdcce39fd01cf = 1;
  }

  if(isDefined(itemtyperef)) {
    player challenges::onkioskpurchaseitem(itemtyperef, itemdata.ref, lootid, quantity, cashspent, var_209fdcce39fd01cf);
    player function_6f955cd2a89e8d2f(cashspent);
  }

  if(isDefined(itemtyperef)) {
    kiosktype = function_a160f0512ffc87b9(player.br_kiosk);
    br_analytics::branalytics_kiosk_purchaseitem(player, cashspent, itemtyperef, itemdata.ref, kiosktype);
  }
}

function function_6f955cd2a89e8d2f(plunderspent) {
  if(!isDefined(self.var_d387ddcd9f0d8285) || self.var_d387ddcd9f0d8285 == 0) {
    return;
  }

  var_25b808a8804c8c71 = self.var_d387ddcd9f0d8285 >= plunderspent ? plunderspent : self.var_d387ddcd9f0d8285;
  self.var_d387ddcd9f0d8285 = max(self.var_d387ddcd9f0d8285 - var_25b808a8804c8c71, 0);

  if(var_25b808a8804c8c71 > 0) {
    challenges::function_37e945722d6497f3(self, "spend_friends_cash", var_25b808a8804c8c71);
  }
}

function playerlocationselectinterrupt() {
  player = self;
  level endon(#"game_ended");
  self endon(#"disconnect");
  player endon(#"confirm_location");
  utility::waittill_any_ents(player, "death", level, "game_ended");
  player notify(#"cancel_location");
}

function playerhandlecirclepickitem() {
  self setclientomnvar("ui_buystation_purchase_response", 1);
  self setclientomnvar("ui_buystation_open", 1);
  self setclientomnvar("ui_show_tac_map", 1);
  player::_freezecontrols(1, undefined, "playerHandleCirclePickItem");
  self beginlocationselection(0, 0, "circle_marker", 0, 4);
  thread playerlocationselectinterrupt();
  returninfo = mapselect::waittill_confirm_or_cancel("confirm_location", "cancel_location");
  success = 0;
  self endlocationselection();

  if(isDefined(returninfo) && returninfo.string == "confirm_location") {
    if(br_circle::isvalidpointinbounds(returninfo.location, 1)) {
      locationtrace = br::traceselectedmaplocation(returninfo.location);
      groundorg = locationtrace["position"];

      if(br_circle::isvalidpointinbounds(groundorg, 1)) {
        thread restartcircleelimination(groundorg);
        success = 1;
      } else {
        function_910cd58b1d8df9a0(18);
      }
    }
  }

  player::_freezecontrols(0, 1, "playerHandleCirclePickItem");
  self setclientomnvar("ui_show_tac_map", 0);
  return success;
}

function restartcircleelimination(origin) {
  level endon(#"game_ended");
  level notify(#"hash_b8108880414dd929");
  var_ca5818992577e105 = 60;
  var_73da46ba736b4422 = 4;
  var_9aa1d9e6ef1bce90 = -1;
  var_394bdd21c27408d5 = 15;
  startcircledelay = getdvarint(@ "hash_5ef97113d77c0835", var_ca5818992577e105);
  startcircleindex = getdvarint(@ "hash_341f671cd388b556", var_73da46ba736b4422);
  startcircleclosetime = getdvarint(@ "hash_b925987adb7fbd3e", var_9aa1d9e6ef1bce90);
  var_7d82ab3b086dcaed = getdvarint(@ "hash_3c88a1d746d97236", var_394bdd21c27408d5);

  if(level.script == "<dev string:x2ea>") {
    if(startcircledelay == var_ca5818992577e105) {
      startcircledelay = 25;
    }

    if(startcircleindex == var_73da46ba736b4422) {
      startcircleindex = 2;
    }
  }

  thread utility::callsharedfunc(#"gametype", #"hash_b8108880414dd929", origin, startcircledelay);

  foreach(player in level.players) {
    player hud_message::showsplash("br_late_circle_soon");
  }

  if(br_gametypes::isfeaturedisabled(#"circle")) {
    br_circle::initcirclepoststarttocircleindex(origin, startcircledelay, startcircleindex, startcircleclosetime);
    level.brgametype.disabledfeatures["circle"] = undefined;
  }

  if(br_gametypes::isfeatureenabled(#"allowlatejoiners")) {
    level.allowlatecomers = 0;
    setnojiptime(1, 1);
    setnojipscore(1, 1);
  }

  var_da44c8911a7e45 = max(0, startcircledelay - var_7d82ab3b086dcaed);
  wait var_da44c8911a7e45;

  foreach(player in level.players) {
    player hud_message::showsplash("br_late_circle_now");
  }

  var_bcd9298e9e67db91 = startcircledelay - var_da44c8911a7e45;
  wait var_bcd9298e9e67db91;

  if(br_gametypes::isfeaturedisabled(#"teamSpectate")) {
    level thread br_spectate::spectate_init();
    level.brgametype.disabledfeatures["teamSpectate"] = undefined;
  }

  if(br_gametypes::isfeaturedisabled(#"onelife")) {
    level.disablespawning = 1;
    level.numlives = 1;
  }
}

function playerhandleredeploy() {
  self setclientomnvar("ui_buystation_purchase_response", 1);
  self setclientomnvar("ui_buystation_open", 1);
  self setclientomnvar("ui_show_tac_map", 1);
  player::_freezecontrols(1, undefined, "playerHandleRedeploy");
  self beginlocationselection(0, 0, "circle_marker", 0, 4);
  thread playerlocationselectinterrupt();
  returninfo = mapselect::waittill_confirm_or_cancel("confirm_location", "cancel_location");
  success = 0;
  self endlocationselection();

  if(isDefined(returninfo) && returninfo.string == "confirm_location") {
    if(br_circle::isvalidpointinbounds(returninfo.location, 1)) {
      locationtrace = br::traceselectedmaplocation(returninfo.location);
      groundorg = locationtrace["position"];

      if(br_circle::isvalidpointinbounds(groundorg, 1)) {
        self notify(#"hash_af164706b76a3248");
        playerredeploy(groundorg);
        success = 1;
      } else {
        function_910cd58b1d8df9a0(18);
      }
    }
  }

  player::_freezecontrols(0, 1, "playerHandleRedeploy");
  self setclientomnvar("ui_show_tac_map", 0);
  return success;
}

function playerredeploy(groundorigin, overrideheight, overrideyaw) {
  player = self;
  level endon(#"game_ended");
  player endon(#"disconnect");
  var_d235e895ea193b43 = 12000;
  height = overrideheight;

  if(!isDefined(height)) {
    height = var_d235e895ea193b43;
  }

  yaw = overrideyaw;

  if(!isDefined(yaw)) {
    yaw = 0;
  }

  spawnpoint = spawnStruct();
  spawnpoint.origin = groundorigin + (0, 0, height);
  spawnpoint.angles = (0, yaw, 0);
  spawnpoint.height = height;
  streamorigin = player br_spawnrespawn::playerprestreamrespawnorigin(spawnpoint);
  player.forcespawnorigin = streamorigin;
  var_169e70dbd7f91ef7 = 1;
  player br_spawnrespawn::function_1d2f70d591e967bc();
  wait var_169e70dbd7f91ef7;
  spawnorigin = spawnpoint.origin;
  spawnangles = spawnpoint.angles;
  startorigin = spawnorigin;

  if(isDefined(streamorigin)) {
    startorigin = streamorigin;
  }

  player br_spawnrespawn::function_e61300d028a4bd67();
  player br_spawnrespawn::function_4a36121aa04feff4(startorigin, spawnangles);
  linker = spawn("script_model", startorigin);
  linker setModel("tag_origin");
  linker.angles = spawnangles;
  linker hide();
  linker showtoplayer(player);
  player playerlinktoabsolute(linker, "tag_origin");
  player player_utility::function_dbe5a52a6654a982();
  player player_utility::function_9d378d725bb4831e("br_armory_kiosk::playerRedeploy()");
  player thread br_spawnrespawn::playercleanupentondisconnect(linker);
  waitframe();
  player streamhint::playerwaittillstreamhintcomplete();
  player br_public::playerclearstreamhintorigin();

  if(isDefined(streamorigin)) {
    linker.origin = spawnorigin;
  }

  linker playsoundtoplayer("br_ac130_flyby", player);
  wait 1.5;

  if(!player islinked()) {
    player br_spawnrespawn::function_4a36121aa04feff4(spawnorigin, spawnangles);

    script::demoforcesre("<dev string:x2fa>" + player.name + "<dev string:x302>");
  }

  player unlink();
  player damage_effects::function_e8cba6f10a4635e9();
  player clearclienttriggeraudiozone(1);
  player player_utility::function_b54a1e23734ef07();
  player player_utility::function_4688d689820ff1ed("br_armory_kiosk::playerRedeploy()");
  falltime = 0;

  if(isDefined(level.parachutedeploydelay)) {
    falltime = level.parachutedeploydelay;
  }

  player.isredeploykeepweapons = 1;
  player thread parachute::startfreefall(falltime, 0, undefined, undefined, 1);
  player setclientomnvar("ui_br_transition_type", 0);
  player setclientomnvar("ui_show_spectateHud", -1);
  player br_spawnrespawn::resetplayermovespeedscale();
  wait 0.5;
  player br_spawnrespawn::function_24b79e9319c6f02f();
  waitframe();
  linker delete();
}

function function_9ab3fce7d09f8e65() {
  if(level.br_circle_disabled) {
    return level.br_armory_kiosk.scriptables.size;
  }

  var_14e4058e0c690419 = 0;

  foreach(kiosk in level.br_armory_kiosk.scriptables) {
    if(br_circle::ispointincurrentsafecircle(kiosk.origin)) {
      var_14e4058e0c690419++;
    }
  }

  return var_14e4058e0c690419;
}

function function_65f58b7fd405d30b() {
  if(level.br_armory_kiosk_enabled) {
    foreach(station in function_32f6c6fe707be28f()) {
      currentstate = station getscriptablepartstate("br_plunder_box");

      if(currentstate != "disabled" && currentstate != "hidden") {
        if(!isstartstr(currentstate, "firesale_")) {
          newstate = "firesale_" + currentstate;
          station setscriptablepartstate("br_plunder_box", newstate);
        }
      }
    }
  }
}

function function_3317f1328e7e9df3() {
  if(level.br_armory_kiosk_enabled) {
    foreach(station in level.br_armory_kiosk.scriptables) {
      currentstate = station getscriptablepartstate("br_plunder_box");

      if(isstartstr(currentstate, "firesale_")) {
        splitstr = strtok(currentstate, "_");

        if(!isDefined(splitstr) || splitstr.size < 2) {
          continue;
        }

        newstate = splitstr[splitstr.size - 1];
        station setscriptablepartstate("br_plunder_box", newstate);
      }
    }
  }
}

function function_83ef16e2ed3df2d() {
  foreach(kiosk in getentitylessscriptablearray("scriptable_br_plunder_box", #classname)) {
    kiosk.centerbottom = kiosk.origin + rotatevector((12, 0, 0), kiosk.angles);
  }
}

function function_ff89b391024d8d23(index) {
  switch (index) {
    case 0:
      return "buy_station_insured_slot_1";
    case 1:
      return "buy_station_insured_slot_2";
    case 2:
      return "buy_station_insured_slot_3";
    default:
      return "buy_station_insured_slot_1";
  }

  return "buy_station_insured_slot_1";
}

function kiosk_lock(kiosk) {
  kiosk.locked = 1;
}

function kiosk_unlock(kiosk) {
  kiosk.locked = 0;
}

function function_632676c5b6b918a7(stationsspawned, var_2028ab04ae29239, poiname) {
  remainingstations = [];

  foreach(stationloc in var_2028ab04ae29239) {
    if(isDefined(stationloc.blackmarket) && int(stationloc.blackmarket)) {
      function_b831875e94755ec9(stationloc, stationsspawned);
      stationsspawned++;
      continue;
    }

    remainingstations[remainingstations.size] = stationloc;
  }

  if(remainingstations.size == 0) {
    return stationsspawned;
  }

  numtospawn = randomintrange(level.poi[poiname]["minExtraBuyStations"], level.poi[poiname]["maxExtraBuyStations"] + 1);
  remainingstations = utility::array_randomize(remainingstations);

  for(i = 0; i < numtospawn; i++) {
    if(!isDefined(remainingstations[i])) {
      continue;
    }

    function_b831875e94755ec9(remainingstations[i], stationsspawned);
    stationsspawned++;
  }

  return stationsspawned;
}

function kioskemp(data) {
  disablearmorykiosk(self);
  thread function_61b87feb2e19416f(data);
}

function function_61b87feb2e19416f(data) {
  self notify(#"hash_fa29306fcca2aa4b");
  self endon(#"hash_fa29306fcca2aa4b");
  level endon(#"game_ended");
  self endon(#"death");
  self.isemped = 1;

  if(!self.isdeployablekiosk || getdvarint(@ "hash_4f94cb0475db70e9", 0)) {
    if(!isDefined(self.temptrigger)) {
      self.temptrigger = spawn("trigger_radius", self.origin, 0, level.br_armory_kiosk.var_7249d71eaa3b2001 ?? 138, 62);
      trigger::makeenterexittrigger(self.temptrigger, &function_25ba9b48b9d80812, &function_d41a31b10d7a7586);
      self.temptrigger.endtime = int(gettime() + utility::function_4b74c15943231980(data.time));

      if(isDefined(self.traincar)) {
        self.temptrigger enablelinkTo();
        self.temptrigger linkTo(self.traincar);
      }
    } else if(isDefined(self.temptrigger.triggerenterents)) {
      self.temptrigger.endtime = int(gettime() + utility::function_4b74c15943231980(data.time));

      foreach(player in self.temptrigger.triggerenterents) {
        player lower_message::setlowermessageomnvar("buystation_offline", self.temptrigger.endtime);
      }
    }
  }

  wait data.time;
  self[[self.reactivatefunc]](self);
  self.isemped = 0;

  if(self.temptrigger) {
    self.temptrigger delete();
  }
}

function function_25ba9b48b9d80812(player, trigger) {
  self endon(#"hash_fa29306fcca2aa4b");
  lower_message::setlowermessageomnvar("buystation_offline", trigger.endtime);

  for(timeleft = utility::function_6f5d2e1f1ff70482(trigger.endtime - gettime()); isDefined(trigger) && timeleft > 0; timeleft = utility::function_6f5d2e1f1ff70482(trigger.endtime - gettime())) {
    wait timeleft;
  }

  waitframe();
  thread function_d41a31b10d7a7586(player, trigger);
}

function function_d41a31b10d7a7586(player, trigger) {
  lower_message::setlowermessageomnvar("clear_lower_msg");
  self notify(#"hash_fa29306fcca2aa4b");
}

function function_ec8d40a9fedb2f83(kiosk, dropstruct = pickups::function_f71dd588dc4f6288()) {
  target_direction = self.origin - kiosk.origin;
  yaw = vectortoyaw(target_direction);
  baseangles = (0, yaw, 0);
  slot = br_pickups::function_ef8a0f215f5f8b92();
  thread br_pickups::function_dc6f8ce37163a81();
  dropstruct.dropidx = slot;
  return pickups::getitemdroporiginandangles(dropstruct, self.origin, baseangles, self);
}

function function_61424f0e6704e363(var_f6a02e3742d09c9a) {
  var_c330f23e994ff6aa = tablelookuprownum("mp/buyStation/buyStationDefs.csv", 0, var_f6a02e3742d09c9a);

  if(var_c330f23e994ff6aa == -1) {
    return;
  }

  var_c34be33e996e31b7 = tablelookupbyrow("mp/buyStation/buyStationDefs.csv", var_c330f23e994ff6aa, 1);

  if(var_c34be33e996e31b7 == "") {
    return;
  }

  setomnvar("ui_br_quick_buystation", var_f6a02e3742d09c9a);

  foreach(player in level.players) {
    if(isbot(player)) {
      continue;
    }

    if(player br_public::isplayeringulag()) {
      continue;
    }

    if(!flags::gameflag("br_ready_to_jump")) {
      continue;
    }

    player thread hud_message::showsplash("br_quick_buystation_changed");
  }

  if(!isDefined(level.var_cd084a943bd584cf)) {
    level.var_cd084a943bd584cf = [];
  }

  foreach(var_8dab69edc4228476 in level.var_cd084a943bd584cf) {
    if(var_8dab69edc4228476["index"] == var_f6a02e3742d09c9a) {
      return;
    }
  }

  level.var_cd084a943bd584cf[level.var_cd084a943bd584cf.size] = function_ee6c8f3da29a67b9(var_c34be33e996e31b7);
}

function function_a160f0512ffc87b9(kiosk) {
  kiosktype = "standard_kiosk";

  if(isDefined(kiosk) && kiosk.type == "drone_deployable_kiosk") {
    kiosktype = "deployable_kiosk";
  } else if(level.var_e298f874f79103ed && !isDefined(kiosk)) {
    kiosktype = "cloud_kiosk";
  }

  return kiosktype;
}