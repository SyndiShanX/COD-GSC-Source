/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3d91366b290e8832.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using script_26449e17ccb5e71b;
#using scripts\mp\interaction.gsc;
#using script_27f04264fa1bb0cd;
#using script_380ce71bf263d28b;
#using scripts\mp\weaponmetadata.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_407972ed40797fe5;
#using script_4ce55cfc81c444ad;
#using scripts\mp\pack_a_punch.gsc;
#using script_5151aa1c43d055dc;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using script_54a05cbb2455bc6f;
#using scripts\mp\ammomods\shadowvortex.gsc;
#using script_678806a161fee2b3;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using script_764cab28b23ab290;
#using scripts\mp\content_manager.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_388683a08a841bc8;

function private autoexec __init__system__() {
  system::register(#"hash_1ba99308b647fe6b", undefined, undefined, &function_ca005139d3dfffeb);
}

function init() {
  level.ztron.var_25b826ea708ef4c = [];
  level.var_89b36f1bf8d5018 = 1;
  interaction::init_interaction();
  content_manager::function_dc0695f879f6ac86();
  weaponmetadata::function_8c1696141e0ce32c();
  pack_a_punch::function_1df7c43f96254346();

  if(!isDefined(level.var_44cdf5fee6853ac5)) {
    level.var_44cdf5fee6853ac5 = [];
  }

  level.var_44cdf5fee6853ac5[level.var_44cdf5fee6853ac5.size] = "sat_la_ztronpable3_mp_secondary";
  utility::registersharedfunc(#"game", #"hash_bfde49be4ac35343", &function_9949d401c4435d40);
  utility::registersharedfunc(#"weapon", #"isprimaryweapon", &isprimaryweapon);
  level callback::add(#"player_weapon_change", &onweaponchange);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_weapon_downgraded", "evt_ztron_pickup_weapon_downgraded");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_weapon_upgraded", "evt_ztron_pickup_weapon_upgraded");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_buzzsaw_impact_zombie", "prj_ztron_xbow_impact");
  level.ztron.var_84a9bbd0ea19d53a = ["shadowvortex", "deadwire", "cryofreeze", "napalmburst", "brainrot", "fw_ammomod", "lightray"];
  level.ztron.var_accb0f62bb449cef = [];

  foreach(mod in level.ztron.var_84a9bbd0ea19d53a) {
    level.ztron.var_accb0f62bb449cef[getxhash(mod)] = mod;
  }

  thread function_48a2fb0a0a5c0451();
  level.var_2785543070d01fce = "sat_ar_ztrondg2_mp";
  utility::registersharedfunc(#"raygun", #"overrideweaponname", &function_fbe9627d3e8e1609);
  utility::registersharedfunc(#"jetgun", #"overrideweaponname", &function_bd934b8987851dda);
  utility::registersharedfunc(#"remote_robot", #"overrideweaponname", &function_3bee7876bd01c883);
  level callback::add(#"hash_73183322369e0f9c", &onpickupweapon);

  namespace_9b1aa3bb57fcf203::debugmsg("<dev string:x24>");
}

function function_48a2fb0a0a5c0451() {
  wait 0.25;
  shadowvortex::function_1c7741b37105e2d9(&function_4a4e22fac621b5d1);
}

function function_ca005139d3dfffeb() {
  assert("<dev string:x41>" == level.var_2f170715966704a9, "<dev string:x57>" + "<dev string:x41>" + "<dev string:x69>" + (level.var_2f170715966704a9 ?? "<dev string:x77>"));
  assert("<dev string:x81>" == level.var_e5d8208c391cf200, "<dev string:x97>" + "<dev string:x81>" + "<dev string:x69>" + (level.var_e5d8208c391cf200 ?? "<dev string:x77>"));
}

function function_4a4e22fac621b5d1() {
  return !self.ztron.boss;
}

function function_ca69007ed23675ee(bundlename, var_fa938b44e1b390b9, type) {
  bundlename = getxhashasset(bundlename);
  itembundle = getscriptbundle(bundlename);
  assert(isDefined(itembundle));

  if(!isDefined(itembundle)) {
    logstring("Can't find item bundle for weapon: " + bundlename);
    return;
  }

  if(!isDefined(level.var_44cdf5fee6853ac5)) {
    level.var_44cdf5fee6853ac5 = [];
  }

  level.var_44cdf5fee6853ac5[level.var_44cdf5fee6853ac5.size] = itembundle.baseweapon;
  var_1e1a895196cdfff7 = spawnStruct();
  var_1e1a895196cdfff7.name = itembundle.baseweapon;
  var_1e1a895196cdfff7.type = type;
  var_1e1a895196cdfff7.bundle = getxhashasset(bundlename);
  var_1e1a895196cdfff7.var_fa938b44e1b390b9 = var_fa938b44e1b390b9;
  var_1e1a895196cdfff7.var_1867cbc97f09d358 = function_e022980655535f59(itembundle.baseweapon);
  level.ztron.var_25b826ea708ef4c[level.ztron.var_25b826ea708ef4c.size] = var_1e1a895196cdfff7;
}

function function_f331fb6858460752() {
  foreach(var_1e1a895196cdfff7 in level.ztron.var_25b826ea708ef4c) {
    level thread function_c41462a58bb7295e(var_1e1a895196cdfff7);
  }

  level.ztron.var_8f5f5238c371f217 = 1;
  level notify(#"hash_60999f587f103df2");
  level thread function_a41d743ddbd4066a();
}

function function_2d65b5c5a52a3244() {
  self endon(#"disconnect");
  waitframe();

  if(self.var_6f6805d83847296f) {
    return;
  }

  while(!level.ztron.var_8f5f5238c371f217) {
    level waittill(#"hash_60999f587f103df2");
  }

  weapons = [];

  foreach(var_1e1a895196cdfff7 in level.ztron.var_25b826ea708ef4c) {
    weapons[weapons.size] = var_1e1a895196cdfff7.weaponobj[0];
    baseweapon = var_1e1a895196cdfff7.weaponobj[0];
    thread function_756c3040fe876be4(baseweapon);

    if(!isDefined(var_1e1a895196cdfff7.weaponmaphandle) && !(getdvarint(@ "hash_cb23258f981d9e3b", 1) == 1)) {
      var_1e1a895196cdfff7.weaponmaphandle = function_646cc662db6a3fe0(item_weapon::function_f75620a38a24072() ?? % "hash_6adcd450cbc57896", baseweapon);
    }
  }

  self loadweaponsforplayer(weapons);
  self.var_6f6805d83847296f = 1;
  level thread function_a41d743ddbd4066a();
}

function private function_a41d743ddbd4066a() {
  self notify(#"hash_246ab97eb4baac01");
  self endon(#"hash_246ab97eb4baac01");
  level endon(#"ztron_game_is_over");

  while(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 0) {
    level waittill(#"worldstatechange");
  }

  wait 10;

  foreach(var_1e1a895196cdfff7 in level.ztron.var_25b826ea708ef4c) {
    if(var_1e1a895196cdfff7.weaponmaphandle) {
      function_a76fdf4e079af7be(var_1e1a895196cdfff7.weaponmaphandle);
      var_1e1a895196cdfff7.weaponmaphandle = undefined;
    }
  }
}

function private function_756c3040fe876be4(baseweapon) {
  if(!isDefined(baseweapon)) {
    return;
  }

  var_47fbd23da2b4c382 = function_2535619d314c1099(baseweapon, self.origin - (0, 0, 20), (0, 0, 0));
  wait 5;
  var_47fbd23da2b4c382 delete();
}

function private function_c41462a58bb7295e(var_1e1a895196cdfff7) {
  itembundle = getscriptbundle(var_1e1a895196cdfff7.bundle);
  baseweapon = item_weapon::function_477bf1207c6672a5(itembundle);

  if(!(getdvarint(@ "hash_cb23258f981d9e3b", 1) == 1)) {
    var_1e1a895196cdfff7.weaponmaphandle = function_646cc662db6a3fe0(item_weapon::function_f75620a38a24072() ?? % "hash_6adcd450cbc57896", baseweapon);
  }

  var_1e1a895196cdfff7.weaponobj = [];
  var_1e1a895196cdfff7.weaponobj[0] = baseweapon;
  var_9095f64ff8fe268e = level.ztron.itemdef.itemdata[var_1e1a895196cdfff7.var_fa938b44e1b390b9].var_7a5c358d74ae224d;

  if(isDefined(var_9095f64ff8fe268e)) {
    var_1e1a895196cdfff7.var_b426227aa2f5b2ad = [];
    var_2857c9a4c6fd8258 = getscriptbundle(var_9095f64ff8fe268e);
    var_1e1a895196cdfff7.var_b426227aa2f5b2ad[0] = item_weapon::function_477bf1207c6672a5(var_2857c9a4c6fd8258);

    if(isDefined(var_2857c9a4c6fd8258.baseweapon)) {
      level.var_44cdf5fee6853ac5 = arraycombineunique(level.var_44cdf5fee6853ac5, [var_2857c9a4c6fd8258.baseweapon]);
    }
  }

  var_57ae375a79e3d53c = level.ztron.itemdef.itemdata[var_1e1a895196cdfff7.var_fa938b44e1b390b9].var_6c5d871a291da1ff;

  if(isDefined(var_57ae375a79e3d53c)) {
    var_134b6995fcb3353f = getscriptbundle(var_57ae375a79e3d53c);
    var_1e1a895196cdfff7.var_860deaeca058d557 = [];
    var_1e1a895196cdfff7.var_860deaeca058d557[0] = item_weapon::function_477bf1207c6672a5(var_134b6995fcb3353f);

    if(isDefined(var_134b6995fcb3353f.baseweapon)) {
      level.var_44cdf5fee6853ac5 = arraycombineunique(level.var_44cdf5fee6853ac5, [var_134b6995fcb3353f.baseweapon]);
    }
  }

  var_1e1a895196cdfff7.var_68dc3f96a6b65d1c = [];
  var_e8da1131e18ca4c7 = level.ztron.itemdef.itemdata[var_1e1a895196cdfff7.var_fa938b44e1b390b9].var_37123176479d416c;
  var_37123176479d416c = getscriptbundle(var_e8da1131e18ca4c7);
  var_1e1a895196cdfff7.var_51198aafbc8bab26 = 5;
  var_1e1a895196cdfff7.var_b154c382310b3535 = level.ztron.itemdef.itemdata[var_1e1a895196cdfff7.var_fa938b44e1b390b9].chickenstack;
  var_1e1a895196cdfff7.var_68dc3f96a6b65d1c[0] = item_weapon::function_477bf1207c6672a5(var_37123176479d416c);
  var_1e1a895196cdfff7.var_c2e4b5f9b21824c4 = [];
  var_9e8f0509386428f = level.ztron.itemdef.itemdata[var_1e1a895196cdfff7.var_fa938b44e1b390b9].var_8cd3d7b7778135d4;
  var_8cd3d7b7778135d4 = getscriptbundle(var_9e8f0509386428f);
  var_1e1a895196cdfff7.var_c2e4b5f9b21824c4[0] = item_weapon::function_477bf1207c6672a5(var_8cd3d7b7778135d4);
  level utility::waittill_any_timeout(1, "init_pap_postMain_end");
  var_1e1a895196cdfff7.weaponobj[1] = pack_a_punch::function_e190a315803e2870(baseweapon, 1);
  var_1e1a895196cdfff7.weaponobj[2] = pack_a_punch::function_e190a315803e2870(baseweapon, 2);
  var_1e1a895196cdfff7.var_68dc3f96a6b65d1c[1] = pack_a_punch::function_e190a315803e2870(var_1e1a895196cdfff7.var_68dc3f96a6b65d1c[0], 1);
  var_1e1a895196cdfff7.var_68dc3f96a6b65d1c[2] = pack_a_punch::function_e190a315803e2870(var_1e1a895196cdfff7.var_68dc3f96a6b65d1c[0], 2);
  var_1e1a895196cdfff7.var_c2e4b5f9b21824c4[1] = pack_a_punch::function_e190a315803e2870(var_1e1a895196cdfff7.var_c2e4b5f9b21824c4[0], 1);
  var_1e1a895196cdfff7.var_c2e4b5f9b21824c4[2] = pack_a_punch::function_e190a315803e2870(var_1e1a895196cdfff7.var_c2e4b5f9b21824c4[0], 2);

  if(isDefined(var_9095f64ff8fe268e)) {
    var_1e1a895196cdfff7.var_b426227aa2f5b2ad[1] = pack_a_punch::function_e190a315803e2870(var_1e1a895196cdfff7.var_b426227aa2f5b2ad[0], 1);
    var_1e1a895196cdfff7.var_b426227aa2f5b2ad[2] = pack_a_punch::function_e190a315803e2870(var_1e1a895196cdfff7.var_b426227aa2f5b2ad[0], 2);

    if(isDefined(var_1e1a895196cdfff7.var_860deaeca058d557)) {
      var_1e1a895196cdfff7.var_860deaeca058d557[1] = pack_a_punch::function_e190a315803e2870(var_1e1a895196cdfff7.var_860deaeca058d557[0], 1);
      var_1e1a895196cdfff7.var_860deaeca058d557[2] = pack_a_punch::function_e190a315803e2870(var_1e1a895196cdfff7.var_860deaeca058d557[0], 2);
    }
  }
}

function function_843cf77e99e3281() {
  waitframe();
  bundlename = % "hash_53bb329498630087";
  var_1e1a895196cdfff7 = function_bb0a58ae27b195fe(bundlename);
  var_500df04445e97bc7 = item_weapon::function_477bf1207c6672a5(getscriptbundle(bundlename));
  var_378588de85ca72dc = pack_a_punch::function_e190a315803e2870(var_500df04445e97bc7, 1);
  var_37858bde85ca7975 = pack_a_punch::function_e190a315803e2870(var_500df04445e97bc7, 2);
  weaponbasename = getcompleteweaponname(var_500df04445e97bc7);
  var_465d9fae5df18f18 = getcompleteweaponname(var_378588de85ca72dc);
  var_3be20fb2f839f1e5 = getcompleteweaponname(var_37858bde85ca7975);
  level.ztron.var_de9d5d7398c6e43f = [];
  level.ztron.var_de9d5d7398c6e43f[weaponbasename] = &function_c10becece01ebf1e;
  level.ztron.var_de9d5d7398c6e43f[var_465d9fae5df18f18] = &function_abf93bf0e39e745d;
  level.ztron.var_de9d5d7398c6e43f[var_3be20fb2f839f1e5] = &function_abf938f0e39e6dc4;
}

function function_913be41a44d6ca7a(bundlename, weaponpickup = 0, var_997748e2ac070c75 = 0) {
  profilestart();

  if(!isDefined(self.ztron)) {
    profilestop();
    return;
  }

  if(!isPlayer(self)) {
    profilestop();
    return;
  }

  itembundle = getscriptbundle(bundlename);
  assert(isDefined(itembundle));

  if(!isDefined(itembundle)) {
    logstring("Can't find item bundle for weapon");
    profilestop();
    return;
  }

  if(function_95cbb01f7d863f27(self.ztron.var_c5c31e76e1c42198) && self.ztron.var_c5c31e76e1c42198 != bundlename) {
    self.ztron.weaponLevel = 0;
    self.ztron.var_18fa818f9cc3998f = 0;
  }

  var_f27fc49acc494905 = !var_997748e2ac070c75 && gettime() < self.ztron.var_44f53f7bae20636e || function_95cbb01f7d863f27(bundlename);

  if(weaponpickup) {
    if(self.ztron.upgradeMask & 2048) {
      var_f27fc49acc494905 = 1;
    }

    fill = 1;

    if(self.ztron.var_c5c31e76e1c42198 == bundlename) {
      if(var_f27fc49acc494905) {
        var_47ff4cfc9eacba9e = 2 - self.ztron.weaponLevel;
        var_7d687d9cbfea4ea1 = var_47ff4cfc9eacba9e * 1024 / 64;
        function_feed3d18a6aea923(var_7d687d9cbfea4ea1);
      } else if(bundlename === self.ztron.var_41622d4a61117eb5 && self.ztron.var_18fa818f9cc3998f == 0) {
        function_feed3d18a6aea923(15);
      }

      function_feed3d18a6aea923(16);
      profilestop();
      return;
    }
  }

  if(self.ztron.var_c5c31e76e1c42198 != bundlename) {
    self.ztron.var_dcf9ab22b803b383 = 0;
    self.ztron.var_1eabae5a8538db69 = 0;

    if(self.ztron.weaponLevel == 0) {
      if(fill && bundlename === self.ztron.var_41622d4a61117eb5 || namespace_8ab6993a2b4bab2::function_6fcf7828e56ddf78(1)) {
        self.ztron.weaponLevel = 1;
      }
    } else {
      fill = 0;
    }
  }

  if(var_f27fc49acc494905) {
    self.ztron.weaponLevel = 2;
    fill = 1;
  }

  if(isDefined(level.ztron.var_8a9067aa4cd65369) && isDefined(level.ztron.var_45536c77fdfa4ea7)) {
    self.ztron.weaponLevel = level.ztron.var_45536c77fdfa4ea7;
  }

  function_4efc0278d407dbfa(bundlename);

  if(fill) {
    self.ztron.var_18fa818f9cc3998f = 1023;
  }

  self notify(#"new_weapon_pack");

  if(isDefined(self.ztron.var_1e1a895196cdfff7.var_1867cbc97f09d358)) {
    self thread[[self.ztron.var_1e1a895196cdfff7.var_1867cbc97f09d358]]();
  }

  function_8a5e2cb6e8196529();

  namespace_9b1aa3bb57fcf203::debugmsg("<dev string:xa9>" + self.name + "<dev string:xb1>" + self.ztron.var_1e1a895196cdfff7.name + "<dev string:xc5>" + (fill ? "<dev string:xcc>" : "<dev string:xd1>"));

  profilestop();
}

function function_596b8bb19981e412() {
  self.ztron.var_c5c31e76e1c42198 = self.ztron.var_41622d4a61117eb5;
  self.ztron.var_18fa818f9cc3998f = 0;
  self.ztron.weaponLevel = 0;
}

function function_bc64ca2e375587c(var_d0676750f9375643 = 1, var_997748e2ac070c75 = 0, forcereset = 0) {
  if(var_d0676750f9375643) {
    if(!function_6ec1575493ad0ab8()) {
      return;
    }

    if(forcereset || self.ztron.var_c5c31e76e1c42198 != self.ztron.var_41622d4a61117eb5 || self.ztron.weaponLevel > 0 || self.ztron.var_18fa818f9cc3998f > 0) {
      function_596b8bb19981e412();
      function_913be41a44d6ca7a(self.ztron.var_41622d4a61117eb5, undefined, var_997748e2ac070c75);
    }
  } else {
    if(isDefined(self.ztron.oldweapon)) {
      self takeweapon(self.ztron.oldweapon);
    }

    if(isDefined(self.ztron.currentweapon)) {
      self takeweapon(self.ztron.currentweapon);
    }

    self.ztron.oldweapon = undefined;
    self.ztron.currentweapon = undefined;
    self.ztron.var_c5c31e76e1c42198 = undefined;
    self.ztron.var_18fa818f9cc3998f = 0;
    self.ztron.weaponLevel = 0;
  }

  function_8a5e2cb6e8196529();
}

function function_85196995466c1a41() {
  if(isDefined(self.ztron.currentweapon) && self hasweapon(self.ztron.currentweapon)) {
    self switchtoweaponimmediate(self.ztron.currentweapon);
    return;
  }

  fallbackweapon = self.ztron.var_41622d4a61117eb5 && self.ztron.var_41622d4a61117eb5 != "" ? self.ztron.var_41622d4a61117eb5 : % "hash_38aaa6806435d580";
  weaponbundle = self.ztron.var_c5c31e76e1c42198 && self.ztron.var_c5c31e76e1c42198 != "" ? self.ztron.var_c5c31e76e1c42198 : fallbackweapon;
  function_913be41a44d6ca7a(weaponbundle, 0, 1);
}

function function_feed3d18a6aea923(amount = 1) {
  if(!isDefined(self.ztron.var_1e1a895196cdfff7)) {
    return;
  }

  if(self.ztron.respawning) {
    return;
  }

  self.ztron.var_18fa818f9cc3998f += int(64 * amount);

  if(self.ztron.var_18fa818f9cc3998f >= 1024) {
    if(self.ztron.weaponLevel < 2) {
      var_5b2828a8d4d301ab = self.ztron.weaponLevel;
      self.ztron.weaponLevel += int(self.ztron.var_18fa818f9cc3998f / 1024);

      if(self.ztron.weaponLevel > 2) {
        self.ztron.weaponLevel = 2;
      }

      if(self.ztron.weaponLevel == 2) {
        namespace_2dd658552b1714b4::function_927bb94feca983e8(getxhash("ztron_item_weapon_group"));
      }

      self.ztron.var_18fa818f9cc3998f -= (self.ztron.weaponLevel - var_5b2828a8d4d301ab) * 1024;
      time = gettime() + 2000;

      if(self.ztron.var_dcf9ab22b803b383 < time) {
        self.ztron.var_dcf9ab22b803b383 = time;
      }

      function_4efc0278d407dbfa(self.ztron.var_1e1a895196cdfff7.bundle);
      namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_weapon_upgraded", undefined, self);

      namespace_9b1aa3bb57fcf203::debugmsg("<dev string:xa9>" + self.name + "<dev string:xd7>" + self.ztron.weaponLevel + "<dev string:xf2>" + self.ztron.var_1e1a895196cdfff7.name);
    } else {
      self.ztron.var_18fa818f9cc3998f = 1023;
    }
  }

  self.ztron.var_18fa818f9cc3998f = clamp(self.ztron.var_18fa818f9cc3998f, 0, 1023);
  function_8a5e2cb6e8196529();
}

function UpdateWeapon() {
  if(!isDefined(self.ztron) || !isDefined(self.ztron.var_c5c31e76e1c42198)) {
    return;
  }

  if(function_6ec1575493ad0ab8() && self.ztron.var_e0d6f35f226f8a7e) {
    function_4efc0278d407dbfa(self.ztron.var_c5c31e76e1c42198);
    return;
  }

  if(!isDefined(self.ztron.currentweapon)) {
    return;
  }

  if(isnullweapon(self getcurrentweapon()) && self hasweapon(self.ztron.currentweapon) && function_6ec1575493ad0ab8()) {
    self switchtoweaponimmediate(self.ztron.currentweapon);
  }

  time = gettime();

  if(time < self.ztron.var_dcf9ab22b803b383 || time < self.ztron.var_f41b955260ed467e || !namespace_bf36a39c10a995db::function_4b0636e7b2fc461f() || isDefined(self.ztron.vehicle) || function_95cbb01f7d863f27(self.ztron.var_c5c31e76e1c42198) || namespace_5dacfe5e65973b06::function_32883fa42c326520()) {
    return;
  }

  if(self.ztron.var_18fa818f9cc3998f > 0) {
    decay = 0.8 + self.ztron.weaponLevel * 0.4;

    if(self isshooting()) {
      var_ab917cce8153980e = self.ztron.var_ab917cce8153980e;

      if(var_ab917cce8153980e == 0 && self.ztron.upgradeMask & 1073741824) {
        var_ab917cce8153980e += 1;
      }

      decrement = clamp(1.5 - var_ab917cce8153980e, 0, 1.5);
      decay += decrement;
    }

    if(self.ztron.upgradeMask & 2048) {
      decay *= 3;
    }

    if(level.ztron.var_371903e5801e0e08) {
      decay *= 0.7;
    }

    self.ztron.var_18fa818f9cc3998f -= decay;

    if(self.ztron.var_18fa818f9cc3998f < 0) {
      self.ztron.var_18fa818f9cc3998f = 0;
    }

    function_8a5e2cb6e8196529();
  } else if(self.ztron.weaponLevel > 0) {
    self.ztron.weaponLevel--;
    self.ztron.var_18fa818f9cc3998f = 1023;

    if(self.ztron.var_c5c31e76e1c42198 === self.ztron.var_41622d4a61117eb5 && self.ztron.weaponLevel == 0) {
      self.ztron.var_18fa818f9cc3998f = 0;
    }

    function_8a5e2cb6e8196529();
    function_4efc0278d407dbfa(self.ztron.var_c5c31e76e1c42198);
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_weapon_downgraded", undefined, self);

    namespace_9b1aa3bb57fcf203::debugmsg("<dev string:xa9>" + self.name + "<dev string:xf9>" + self.ztron.weaponLevel + "<dev string:xf2>" + self.ztron.var_1e1a895196cdfff7.name);
  }

  if(self.ztron.var_c5c31e76e1c42198 != self.ztron.var_41622d4a61117eb5) {
    if(self.ztron.var_18fa818f9cc3998f == 0 && self.ztron.weaponLevel == 0) {
      function_913be41a44d6ca7a(self.ztron.var_41622d4a61117eb5);
    }
  }
}

function function_951f0c703dffc47(var_4240419e2d304122 = 1, duration = 15) {
  time = gettime();
  var_35fbf2c8389616d6 = self.ztron.var_dcf9ab22b803b383;
  pickuptime = namespace_5dacfe5e65973b06::function_10777122eee28fa8(duration);
  self.ztron.var_dcf9ab22b803b383 = time + pickuptime * 1000;

  if(var_35fbf2c8389616d6 < time && var_4240419e2d304122) {
    thread function_7315ec9b98f19d60();
  }
}

function function_601fc4d0362f327b() {
  if(self.ztron.var_c5c31e76e1c42198 === self.ztron.var_41622d4a61117eb5 && self.ztron.var_18fa818f9cc3998f == 0) {
    function_feed3d18a6aea923(15);
  }

  function_feed3d18a6aea923(16);
}

function private function_7315ec9b98f19d60() {
  self notify(#"hash_e1fa16ed552a0782");
  self endon(#"hash_e1fa16ed552a0782");
  self endon(#"disconnect");
  var_5a95f2402cf1d312 = utility::getfx("ztron_player_ammo_unlimited");
  stopFXOnTag(var_5a95f2402cf1d312, self, "tag_origin");
  waitframe();
  playFXOnTag(var_5a95f2402cf1d312, self, "tag_origin");
  var_7a19e38569ccf3c7 = 1;

  while(var_7a19e38569ccf3c7) {
    time = gettime();
    var_7a19e38569ccf3c7 = self.ztron.var_dcf9ab22b803b383 > time;

    if(self.ztron.var_f41b955260ed467e > time) {
      var_7a19e38569ccf3c7 = 1;
    }

    result = utility::waittill_any_timeout(0.25, "new_weapon_pack", "death");

    if(result == "timeout") {
      continue;
    }
  }

  self.ztron.var_dcf9ab22b803b383 = 0;
  stopFXOnTag(var_5a95f2402cf1d312, self, "tag_origin");
}

function private function_95cbb01f7d863f27(bundlename) {
  if(self.ztron.var_5ef717c9a93891c3 && bundlename == % "hash_7b269d83e9f2bfac") {
    return true;
  }

  return false;
}

function private onweaponchange(params) {
  val::set("topdowncamera", "ads", !namespace_50e888b3bf11cfc3::function_4963ef31446ec8d9(self.ztron.var_a46fa357ac82e4a) && !level.ztron.var_25d66715e26f3180);
  namespace_5dacfe5e65973b06::function_2ba72a066a86b89d();
}

function private function_9949d401c4435d40(weapon, player) {
  return true;
}

function isprimaryweapon(objweapon) {
  if(!isDefined(objweapon)) {
    assertmsg("<dev string:x116>");
    return 0;
  }

  if(objweapon.inventorytype != "primary" && objweapon.inventorytype != "altmode") {
    return 0;
  }

  switch (objweapon.classname) {
    case #"hash_690c0d6a821b42e":
    case #"hash_6191aaef9f922f96":
    case #"hash_61e969dacaaf9881":
    case #"hash_719417cb1de832b6":
    case #"hash_8cdaf2e4ecfe5b51":
    case #"hash_900cb96c552c5e8e":
    case #"hash_fa24dff6bd60a12d":
      return 1;
    case #"hash_e224d0b635d0dadd":
      if(objweapon.basename == "sat_la_ztronwarmachine_mp") {
        return 1;
      } else {
        return 0;
      }
    default:
      return 0;
  }
}

function private function_e23d8fc18028212f(itembundle, item, autouse, var_981c264073bf1154) {
  return item.count;
}

function private function_4efc0278d407dbfa(bundlename) {
  itembundle = getscriptbundle(bundlename);
  assert(isDefined(itembundle));

  if(!isPlayer(self)) {
    return;
  }

  self notify(#"new_weapon_given");
  weaponLevel = int(clamp(self.ztron.weaponLevel, 0, 2));
  self.ztron.var_1e1a895196cdfff7 = function_bb0a58ae27b195fe(bundlename);
  self.ztron.var_c5c31e76e1c42198 = bundlename;
  self.ztron.weapontype = self.ztron.var_1e1a895196cdfff7.type;
  self.ztron.var_e0d6f35f226f8a7e = 0;
  baseweapon = self.ztron.var_1e1a895196cdfff7.weaponobj[0];
  scriptable_name = itembundle.scriptable;
  fakeitem = common_item::function_77600f92048df72d(itembundle, common_item::function_ea3b3088d82fd357(itembundle), baseweapon);
  fakeitem.type = scriptable_name;
  fakeitem.var_951c89546ec50477 = self.ztron.weaponLevel;
  fakeitem.fromcache = 0;
  fakeitem.fromground = 1;

  if(!function_6ec1575493ad0ab8()) {
    self.ztron.var_e0d6f35f226f8a7e = 1;
    return;
  }

  var_272652150f2afb5a = common_item::function_96119bed8ab4c5d9(fakeitem, 0, 1);

  if(!var_272652150f2afb5a) {
    self.ztron.var_e0d6f35f226f8a7e = 1;
    return;
  }
}

function onpickupweapon(params) {
  self.ztron.oldweapon = self.ztron.currentweapon;
  weaponLevel = int(clamp(self.ztron.weaponLevel, 0, 2));
  self.ztron.currentweapon = params.newweaponobj ?? self.ztron.var_1e1a895196cdfff7.weaponobj[weaponLevel];
  self setweaponammoclip(self.ztron.currentweapon, weaponclipsize(self.ztron.currentweapon));
  self setweaponammostock(self.ztron.currentweapon, weaponmaxammo(self.ztron.currentweapon));

  if(self.ztron.var_c5c31e76e1c42198 == self.ztron.var_41622d4a61117eb5) {
    if(isDefined(level.ztron.var_a93a9b82adbffdc0[self.name])) {
      ammo_mod::add_ammo_mod_to_weapon(self.ztron.var_1e1a895196cdfff7.weaponobj[self.ztron.weaponLevel], level.ztron.var_a93a9b82adbffdc0[self.name]);
    }

    if(isDefined(self.ztron.var_e408ebe45ed1ae3d)) {
      ammo_mod::add_ammo_mod_to_weapon(self.ztron.var_1e1a895196cdfff7.weaponobj[self.ztron.weaponLevel], self.ztron.var_e408ebe45ed1ae3d);
    }
  }

  if(self.ztron.oldweapon && self.ztron.oldweapon != self.ztron.currentweapon) {
    self takeweapon(self.ztron.oldweapon);
  }

  thread function_bfa57b2ff258027f();
}

function private function_bfa57b2ff258027f() {
  self notify(#"hash_202b6dd5b85db92a");
  self endon(#"hash_202b6dd5b85db92a");
  self endon(#"disconnect");
  level endon(#"ztron_game_is_over");

  while(self.ztron.var_c5c31e76e1c42198 && self getcurrentweapon() != self.ztron.currentweapon) {
    waitframe();
  }

  self notify(#"ztron_weapon_change_finish");
}

function function_98db33bf77a21352(player, seconds, type) {
  self notify(#"hash_79653c1432ce98cd");
  self endon(#"hash_79653c1432ce98cd");
  level endon(#"ztron_game_is_over");
  name = player.name;
  level.ztron.var_a93a9b82adbffdc0[name] = type;
  wait seconds;
  level.ztron.var_a93a9b82adbffdc0[name] = undefined;
}

function function_b004eb056053eb43(type, duration = 0) {
  assert(arraycontains(level.ztron.var_84a9bbd0ea19d53a, type), "<dev string:x155>");

  if(duration == 0) {
    self.ztron.var_e408ebe45ed1ae3d = type;
  } else {
    level thread function_98db33bf77a21352(self, duration, type);
  }

  if(self.ztron.var_c5c31e76e1c42198 === self.ztron.var_41622d4a61117eb5) {
    function_913be41a44d6ca7a(self.ztron.var_41622d4a61117eb5);
  }
}

function function_8ad73e6461c844a8(hash) {
  if(isDefined(hash)) {
    keys = getarraykeys(level.ztron.var_accb0f62bb449cef);

    foreach(key in keys) {
      if(key == hash) {
        return level.ztron.var_accb0f62bb449cef[key];
      }
    }
  }
}

function function_bb0a58ae27b195fe(bundlename) {
  hash = undefined;

  if(isxhash(bundlename)) {
    hash = bundlename;
  } else {
    hash = getxhashasset(bundlename);
  }

  foreach(var_3c961a0682c21601 in level.ztron.var_25b826ea708ef4c) {
    if(var_3c961a0682c21601.bundle == hash) {
      return var_3c961a0682c21601;
    }
  }
}

function private function_cea3279a0daaf656() {
  self endon(#"disconnect");
  self endon(#"new_weapon_pack");

  while(true) {
    self waittill(#"missile_fire", var_8f2f51cf1451a6e5, objweapon);
    var_7008bdcb140ad387 = isDefined(objweapon) && objweapon.basenamehash === % "sat_la_ztronpable3_mp";

    if(var_7008bdcb140ad387 && self.ztron.weaponLevel == 2) {
      thread function_ef4a6ed373ab05();
    }
  }
}

function private function_e022980655535f59(weaponname) {
  if(weaponname == "sat_la_ztronpable3_mp") {
    return &function_cea3279a0daaf656;
  }
}

function function_31e05ef5fc91bb69(ai, eattacker) {
  if(!isDefined(ai)) {
    return;
  }

  if(ai.ztron.boss) {
    return;
  }

  ai namespace_b76ff2659823e89d::function_6903092d09bd9aa8();
  ai thread namespace_52aba2f352ef9408::function_ea0a0be5c5468c48(randomfloatrange(5, 12), eattacker, "MOD_UNKNOWN");
}

function private function_ab1d106a4e2bcbb0(ai, idamage, eattacker, vdir, smeansofdeath, weaponobj) {
  if(!isai(ai) || ai.nogib || smeansofdeath != "MOD_IMPACT") {
    return false;
  }

  return true;
}

function function_eefebf1b1fc7b2ce(ai, idamage) {
  var_98343e88448e69a3 = utility::cointoss();

  if(var_98343e88448e69a3) {
    ai namespace_b76ff2659823e89d::function_a3c15cd570e1bb61();
    return;
  }

  if(ai.health - idamage <= 0 && ai.allowdeath) {
    ai namespace_b76ff2659823e89d::function_6b9f02ef952ce7bc();
  }
}

function private function_c10becece01ebf1e(ai, idamage, eattacker, vdir, vpoint, smeansofdeath, weaponobj) {
  if(!function_ab1d106a4e2bcbb0(ai, idamage, eattacker, vdir, smeansofdeath, weaponobj)) {
    return;
  }

  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_buzzsaw_impact_zombie", undefined, ai);

  if(!ai.ztron.boss) {
    ai zombie_knockdown::function_6fc167d4a3590991(vpoint, 200, 30);
  }

  if(randomint(100) < 30) {
    function_31e05ef5fc91bb69(ai, eattacker);
    ai thread namespace_52aba2f352ef9408::function_ea0a0be5c5468c48(randomint(15) + 1);
  }
}

function private function_abf93bf0e39e745d(ai, idamage, eattacker, vdir, vpoint, smeansofdeath, weaponobj) {
  if(!function_ab1d106a4e2bcbb0(ai, idamage, eattacker, vdir, smeansofdeath, weaponobj)) {
    return;
  }

  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_buzzsaw_impact_zombie", undefined, ai);

  if(!ai.ztron.boss) {
    ai zombie_knockdown::function_6fc167d4a3590991(vpoint, 300, 35);
  }

  if(randomint(100) < 50) {
    function_eefebf1b1fc7b2ce(ai, idamage);
    function_31e05ef5fc91bb69(ai, eattacker);
    ai thread namespace_52aba2f352ef9408::function_ea0a0be5c5468c48(randomint(8) + 1);
  }
}

function private function_abf938f0e39e6dc4(ai, idamage, eattacker, vdir, vpoint, smeansofdeath, weaponobj) {
  if(!function_ab1d106a4e2bcbb0(ai, idamage, eattacker, vdir, smeansofdeath, weaponobj)) {
    return;
  }

  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_buzzsaw_impact_zombie", undefined, ai);

  if(randomint(100) < 85 && !ai.ztron.boss && !ai.ztron.elite) {
    ai namespace_b76ff2659823e89d::annihilate();
    return (ai.health + 187);
  }

  if(!ai.ztron.boss) {
    ai zombie_knockdown::function_6fc167d4a3590991(vpoint, 500, 40);
    function_eefebf1b1fc7b2ce(ai, idamage);
    function_31e05ef5fc91bb69(ai, eattacker);
    ai thread namespace_52aba2f352ef9408::function_ea0a0be5c5468c48(randomint(8) + 1);
  }
}

function private function_ef4a6ed373ab05() {
  enemies = getaiarrayinradius(self.origin, 1024, zm_utility::function_bd2c15d9f0354e97());

  if(enemies.size == 0) {
    return;
  }

  var_41632f3029ab478 = sortbydistance(enemies, self.origin);
  var_9ba1911fc1020e9 = [];

  foreach(guy in var_41632f3029ab478) {
    if(guy.ztron.boss || guy.health <= 0) {
      continue;
    }

    playereye = self getEye();

    if(utility::within_fov(playereye, self getplayerangles(), guy.origin, 0.8)) {
      var_89903f3b0dcccb57 = 300;
      start = (guy.origin[0], guy.origin[1], var_89903f3b0dcccb57);
      end = (guy.origin[0], guy.origin[1], var_89903f3b0dcccb57 * -1);
      ignorelist = [self];
      contents = trace::create_world_contents();
      trc = trace::ray_trace(start, end, ignorelist, contents, 1);
      groundheight = trc["position"][2];

      if(groundheight > guy.origin[2]) {
        continue;
      }

      var_9ba1911fc1020e9[var_9ba1911fc1020e9.size] = guy;
    }

    if(var_9ba1911fc1020e9.size >= 2) {
      break;
    }
  }

  if(var_9ba1911fc1020e9.size == 0) {
    return;
  }

  target1 = var_9ba1911fc1020e9[0];
  target2 = var_9ba1911fc1020e9.size > 1 ? var_9ba1911fc1020e9[1] : var_9ba1911fc1020e9[0];
  v_spawn = self.origin + (0, 0, 100);

  if(utility::hastag(self.model, "tag_flash")) {
    v_spawn = self gettagorigin("tag_flash");
  }

  v_dir = anglesToForward(self.angles) * 50;
  var_85c3a5157fdc0d37 = v_spawn + v_dir + (0, 0, 10);
  thread function_3430b783cc8eb0b7(v_spawn, var_85c3a5157fdc0d37, target1);
  wait 0.1;
  thread function_3430b783cc8eb0b7(v_spawn, var_85c3a5157fdc0d37, target2);
}

function private function_3430b783cc8eb0b7(origin, var_85c3a5157fdc0d37, target, var_c2c8ebc40819befc = 0.1) {
  self endon(#"disconnect");
  self endon(#"death");
  var_8f2f51cf1451a6e5 = magicbullet("sat_la_ztronpable3_mp_secondary", origin, var_85c3a5157fdc0d37, self);
  wait var_c2c8ebc40819befc;

  if(isDefined(target) && isDefined(var_8f2f51cf1451a6e5)) {
    if(target.health > 0) {
      var_8f2f51cf1451a6e5 missile_settargetEnt(target);
    }
  }

  var_1300dd56113f22e0 = target.health > 0;
  namespace_9b1aa3bb57fcf203::debugmsg("<dev string:x166>" + var_1300dd56113f22e0 + "<dev string:x178>" + self.origin + "<dev string:x189>" + target.origin + "<dev string:x19a>" + origin);
}

function private function_8a5e2cb6e8196529() {
  params = {
    #var_18fa818f9cc3998f: self.ztron.var_18fa818f9cc3998f, #var_51e3426ba05df110: self.ztron.weaponLevel, #squadmemberindex: self.sessionuimemberindex
  };
  level callback::callback(#"hash_400f60cbd2e2cb11", params);
}

function private function_fbe9627d3e8e1609() {
  return "sat_pi_ztronraygun_mp";
}

function private function_bd934b8987851dda() {
  return "sat_lm_ztronjetgun_mp";
}

function private function_3bee7876bd01c883() {
  return "sat_remote_robot_arm_gun_mp_ztron";
}

function private function_6ec1575493ad0ab8() {
  if(self.ztron.var_ccae92f84b4e34b2) {
    return false;
  }

  if(!val::get("weapon_pickup")) {
    return false;
  }

  return true;
}