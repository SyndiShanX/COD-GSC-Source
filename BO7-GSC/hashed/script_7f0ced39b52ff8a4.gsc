/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7f0ced39b52ff8a4.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\points.gsc;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\wallbuy_armor.gsc;
#using script_2bf5529af94c9a0;
#using scripts\mp\zm\systems\zm_armor.gsc;
#using script_353e34c229ca1589;
#using scripts\mp\currency.gsc;
#using scripts\mp\weaponmetadata.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using script_4f69ac46e7de953a;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_6995a3eb7d571a9f;
#using script_734dce84c468439b;
#using script_7b1e082b2533e255;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\weapon;
#using scripts\mp\armor;
#using scripts\mp\equipment;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\mp_agent_damage;
#using scripts\mp\playerhealth;
#using scripts\mp\rank;

#namespace zombie_mode_modifiers;

function private autoexec __init__system__() {
  system::register(#"hash_b40a9d0e3ded2b0f", undefined, &function_7f0c7103552b38c7, undefined);
}

function function_7f0c7103552b38c7() {
  level.var_d387a7914df3c24a = game_utility_mp::function_4b7180ed8c2e9742("gametypebundle_zm_mode") ?? {};
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d0e6560a86f1d651", &function_fd75fceccbae5b4);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d6ffe8bb178fbd1f", &function_92f63fb81d75b37a);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_fbbb0712f33c62e6", &function_4b709d26a6ee1179);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_16b8fb81542b725d", &function_add23b128d832ec4);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_4bb517f9217423b8", &function_5e8e3d5024312df7);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_81b66b3a8c3fedfb", &function_ab031bd3652159b4);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_fc4a6888094c2e9b", &function_e83cb78caa4379c8);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_545ec0b85eae52fc", &function_94e176e1a5bdaf75);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_7dfc9bdac73805a2", &function_976a35587fc99fb5);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_70586852998134e2", &function_f92dc7521b5280d);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_92bb2519713c4af4", &function_aacc74537434b2b5);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_36ef036793a13743", &function_498deb0ef5616ba6);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_7b764bfa39f0c244", &function_94332e96fed73ca9);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_3b26c24c45b712a3", &function_fe0aead38e25e132);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_92f712e086839b09", &function_ab100fd3ca706162);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_167d321d2d00e99c", &function_9e28f97faf9bc96b);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_e632fde24edc95ba", &function_df9d58cae704cd17);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_60d40f03c28a1599", &function_e1d968c3f032574c);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_71dc99d0008764c5", &function_aa097870c686dc58);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_3a6d94f9b2678bf3", &function_6ad7881b32deb49c);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_be373f55195dc70a", &function_6839f11a3ab77ac1);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_952324a16c7cdfa5", &function_58783a99a744b5ce);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_8ecfa4a159b4a6b1", &function_e9561d9de97e194c);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_74e12d08ec24b807", &function_bee359d0ac0b705c);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_a681a2a6dfb281f0", &function_e5b02c0a2de2d037);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_16f7a837e5dabe5f", &function_7ed91d69cd69e544);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_cce3eee982ef66e2", &function_7001f64acd6153e9);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_2ec63fc4ecf657ea", &function_aa4686f6b37cd86d);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_2caa8db4289a072", &function_4dc0a87f32b2f601);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_c4ae10983bda3b29", &function_bfd147495ceb5792);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_55a9a58c14db7f76", &function_26277abbb411956d);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_1798131fa56a0fbb", &function_ed00d355a90289c2);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_8d7cb05856e28f7c", &function_2127454f44effa85);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_72597f7760e6d938", &function_88c19698c49d7b67);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_a85ad2b8cbb2a37b", &function_90870227681ef984);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_3e65155aca0efc1b", &function_2758f18ecfacc3b8);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_2cda259edf2ea2dd", &function_42d398a91a18e1d4);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_b78a80313c166b74", &function_f108b0d1f7882c65);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_786cc79d952b8fc3", &function_d16770e41a7cf076);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_2a0bc02420863723", &function_261bcd17555a0fa2);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_e46dc5b2ad3bb889", &function_448c36b6d60d7f12);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_67f3e4ef53b9071c", &function_145aff9b1f380adb);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_27b0c2185066ee3a", &function_8f7e749dccbefae7);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_a251d339c4146e19", &function_892be82006b57abc);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_252bece89d291145", &function_6f7fe6799fe2d3e8);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_847ff52fa9c6bd73", &function_452b28724478798c);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_cf734eacedf02322", &function_f603703b26e4b9e5);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_c3f6cb2e4d0c662", &function_291689d167db0ffd);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_a6783edcfb547925", &function_72789ed1f1c172de);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_10c8316937744987", &function_c2ac51278202f46c);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_b39effb9248ec731", &function_e619c5dce119c47c);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_4268a7072b021370", &function_789406545fb68be7);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d5377e00b3d5c3df", &function_83d7545e3a1aa854);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_37ca20a5ed12d462", &function_b108419557ac69d9);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_1d327898b0ab96a", &function_2561eb7557877d);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_9eb1ad3b8dd931f2", &function_7c445ae2fe3f2291);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_1624c36a629258a9", &function_215f86abcc15fd02);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_bc21eef9c580b8f6", &function_c773e3123015f85d);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_f9cefde5c456883b", &function_b4f14329fffc472);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_6843c64da905f4f8", &function_de2be231627b8af);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d63c9c5b24a5004a", &function_602da0d19bc240ef);
  utility::registersharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_f24df7e0f48f68ca", &function_483ce4653e168eff);
  callback::add(#"player_spawned", &on_player_spawned);
  callback::add("on_zombie_ai_killed", &on_zombie_ai_killed);
  callback::add("on_round_start", &on_round_start);
  callback::add("on_round_end", &on_round_end);
  callback::add(#"hash_73183322369e0f9c", &function_221696eef23d2d0e);
  callback::add(#"player_item_drop", &function_a555a0cc3845e0de);
  callback::add("wallbuy_armor_purchased", &function_9b323b7285b9ba7a);
  callback::add("on_loot_consumed", &function_caa75d1d05e4043b);
  callback::add(#"player_weapon_change", &on_weapon_change);

  level thread function_d165ef11386fd51f();

  level._effect[#"hash_e6eca969a60a9d62"] = loadfxasset("vfx_t10_gameplay_zm_magic_box_depart");
  level._effect[#"hash_cb3cba5fd0230e37"] = loadfxasset("vfx_t10_gameplay_zm_ai_hound_hell_dth_aoe");
  level._effect[#"hash_52d0619ac30eb8c7"] = loadfxasset("vfx_sat_zm_hornet_cr_strike_warning");
  function_dfc6bea3e0fa35d8();
  level notify(#"hash_460bdcc553e603b2");
}

function function_fd75fceccbae5b4() {
  return isDefined(level.var_d387a7914df3c24a);
}

function private function_dfc6bea3e0fa35d8() {
  if(level.var_d387a7914df3c24a.var_a551bdc7e905a4fd) {
    function_92f63fb81d75b37a();
  }

  if(level.var_d387a7914df3c24a.var_17778bfafdc97691) {
    function_4b709d26a6ee1179();
  }

  if(level.var_d387a7914df3c24a.var_12d1573e5e613c31) {
    function_add23b128d832ec4();
  }

  if(level.var_d387a7914df3c24a.var_8d8c37fcd619848e) {
    level thread function_5e8e3d5024312df7();
  }

  if(level.var_d387a7914df3c24a.var_d3644cfcd25048c2) {
    level thread function_94e176e1a5bdaf75();
  }

  if(level.var_d387a7914df3c24a.var_7f34cf570cef6d7f) {
    function_6839f11a3ab77ac1();
  }
}

function private on_player_spawned(params) {
  if(level.var_d387a7914df3c24a.var_a551bdc7e905a4fd) {
    if(!zm_save::function_1dda3554974a999e()) {
      thread function_2bcdcde1ea4b896b();
    }
  }

  if(level.var_d387a7914df3c24a.var_883a0291ac45b227) {
    thread function_aac93cc049fd5090();
  }

  if(level.var_d387a7914df3c24a.var_75911fb102b4859d) {
    laststand::function_39844c1e879cc048(0);
    self.var_4877be4da79014b0 = 0;
    self.var_63cd4b355dddbeba = 0;
  }

  if(level.var_d387a7914df3c24a.var_fc36798e78798216) {
    if(level.var_d387a7914df3c24a.var_4f8488d097859883) {
      playerhealth::function_fd91e6d94cab77e7(#"hash_61ea4a24db3999c7", level.var_d387a7914df3c24a.var_4f8488d097859883);
    }
  }

  if(level.var_d387a7914df3c24a.var_2dc492758425fa76) {
    function_fc10d319e7a6226f();
  }

  if(level.var_d387a7914df3c24a.var_43c8defc5fca8698) {
    self setclientomnvar("ui_laststand_visibility", 0);
  }
}

function private on_zombie_ai_killed(params) {
  if(level.var_d387a7914df3c24a.var_17778bfafdc97691) {
    if(!self.var_698cf8d8d4a8cbb9 && !self.var_a13bed1ac47e1b2c) {
      function_1f2f8b0afe729ae0(params);
    }

    if(self.var_46b1f5d89aec84a9 && level.var_7376e4ac664af8e0 > 0) {
      level.var_7376e4ac664af8e0 = maxint(0, level.var_7376e4ac664af8e0 - 1);
    }
  }
}

function private on_round_start(params) {}

function private on_round_end(params) {
  if(level.var_d387a7914df3c24a.var_8d8c37fcd619848e) {
    if(params.roundnumber >= 1 && !level.var_dc81f03d76612023) {
      level thread function_5e149ac730612b2();

      if(isDefined(level.players[0])) {
        level.players[0] playsoundtoteam("evt_plr_oob_impact_laugh", "allies");
      }

      foreach(player in level.players) {
        player thread function_edc8d5fff869404f();
      }
    }

    foreach(player in level.players) {
      if(!isDefined(player.var_91de35e3f6debd56)) {
        player.var_91de35e3f6debd56 = 0;
      }

      player.var_91de35e3f6debd56 = maxint(player.var_91de35e3f6debd56 - 1, 0);
    }
  }

  if(level.var_d387a7914df3c24a.var_d3644cfcd25048c2) {
    if(params.roundnumber >= 1 && !level.var_dc81f03d76612023) {
      level.players[0] playsoundtoteam("evt_plr_oob_impact_laugh", "allies");

      foreach(player in level.players) {
        player thread function_95c515bcfb53a6ee();
      }
    }
  }
}

function private function_fc10d319e7a6226f() {
  if(!isDefined(self.var_ff0364688a06b38a)) {
    self.var_ff0364688a06b38a = armor::function_22290101992e4874();
  }

  armor::function_b359444c252374fc(0);

  if(hasomnvar("ui_equipment_id_health_numStowed")) {
    self setclientomnvar("ui_equipment_id_health_numStowed", 0);
  }

  params = spawnStruct();
  params.player = self;

  if(self.var_a1faa64d8c07872e) {
    self.platecarrierlevel = 3;
    namespace_74c85f0ddf2d285f::function_fdbe2cad6d8bb7e7(3);
    armorhealth = namespace_74c85f0ddf2d285f::function_40f5773c2719c306();
    self.maxarmorhealth = armorhealth;
    self setclientomnvar("ui_show_armor_global", 1);
    params.activate = 1;
  } else {
    self.maxarmorhealth = 0;
    armor::setarmorhealth(0);
    self setclientomnvar("ui_show_armor_global", 0);
    self setclientomnvar("ui_armor_current_level", 0);
    params.activate = 0;
  }

  callback::callback("toggle_squad_armor", params);
}

function private function_9b323b7285b9ba7a(params) {
  if(level.var_d387a7914df3c24a.var_2dc492758425fa76) {
    function_fc10d319e7a6226f();
  }
}

function private on_weapon_change(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(level.var_d387a7914df3c24a.var_c6d4537d0158feaa && params.weapon && isweapon(params.weapon)) {
    if(weapon::iswonderweapon(params.weapon) || params.weapon.basename && level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_ccfebad31911f4d5[params.weapon.basename]) {
      if(function_58839c55212a1a37(params.weapon)) {
        return;
      }

      if(!function_e1ff41c2463c3e49(params.weapon)) {
        self.var_ba3dc11e269136ed[self.var_ba3dc11e269136ed.size] = params.weapon.basename;
      }
    }
  }
}

function private function_221696eef23d2d0e(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(level.var_d387a7914df3c24a.var_c6d4537d0158feaa && params.newweaponobj && isweapon(params.newweaponobj)) {
    if(params.item.var_56ab385d7c53156b || weapon::iswonderweapon(params.newweaponobj) && !params.item.var_b9ee5f4f2da11ed6) {
      self.var_ba3dc11e269136ed = arraycombineunique(self.var_ba3dc11e269136ed, [params.newweaponobj.basename]);
    }

    if(params.item.var_b9ee5f4f2da11ed6) {
      if(isarray(self.var_b40b3df94af64ed8)) {
        if(!function_58839c55212a1a37(params.newweaponobj)) {
          self.var_b40b3df94af64ed8[self.var_b40b3df94af64ed8.size] = params.newweaponobj;
        }
      }
    }
  }
}

function private function_a555a0cc3845e0de(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(level.var_d387a7914df3c24a.var_c6d4537d0158feaa && params.weaponobj && isweapon(params.weaponobj)) {
    var_9059304ab4bfb2dc = function_e1ff41c2463c3e49(params.weaponobj);
    var_3ce805c7538e44ba = function_58839c55212a1a37(params.weaponobj);

    if(var_9059304ab4bfb2dc && !var_3ce805c7538e44ba) {
      params.item.var_56ab385d7c53156b = 1;
      self.var_ba3dc11e269136ed = arrayremove(self.var_ba3dc11e269136ed, params.weaponobj.basename);
    } else {
      params.item.var_b9ee5f4f2da11ed6 = 1;
    }

    if(!params.item.var_56ab385d7c53156b && !weapon::iswonderweapon(params.weaponobj) || params.item.var_b9ee5f4f2da11ed6) {
      if(!isDefined(level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_541fb04ce7a8ee07)) {
        level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_541fb04ce7a8ee07 = [];
      }

      level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_541fb04ce7a8ee07[level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_541fb04ce7a8ee07.size] = params.item;
    }
  }
}

function private function_e1ff41c2463c3e49(weaponobj) {
  if(!isDefined(self.var_ba3dc11e269136ed)) {
    self.var_ba3dc11e269136ed = [];
  }

  if(!isDefined(weaponobj)) {
    return false;
  }

  return self.var_ba3dc11e269136ed.size > 0 && arraycontains(self.var_ba3dc11e269136ed, weaponobj.basename);
}

function private function_58839c55212a1a37(weaponobj) {
  if(!isDefined(self.var_b40b3df94af64ed8)) {
    self.var_b40b3df94af64ed8 = [];
  }

  if(!isDefined(weaponobj)) {
    return false;
  }

  return self.var_b40b3df94af64ed8.size > 0 && arraycontains(self.var_b40b3df94af64ed8, weaponobj);
}

function private function_5e149ac730612b2() {
  var_b8940482a4a47246 = level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_541fb04ce7a8ee07;

  foreach(item in var_b8940482a4a47246) {
    common_item::function_869d7676e359a627(item);
    waitframe();
  }

  var_b8940482a4a47246 = function_5713d46873b29625(var_b8940482a4a47246);
}

function function_92f63fb81d75b37a(params) {
  level.var_d387a7914df3c24a.var_a551bdc7e905a4fd = 1;
  level.var_d387a7914df3c24a.var_c610cba5603efe73 = params;
}

function private function_2bcdcde1ea4b896b() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  wait 1;

  if(self.var_ec38617d35c96690) {
    self.var_ec38617d35c96690 = undefined;
    namespace_9f83e1fc3fb8a496::function_3e91d2222fa2419f();
    return;
  }

  zm_utility::function_92275a9d3969d91d(0, 0, 0, 0, 0);
  var_86314955846eddd7 = level.laststandweapon;

  if(level.var_d387a7914df3c24a.var_c610cba5603efe73) {
    if(level.var_d387a7914df3c24a.var_c610cba5603efe73.var_557b1d29216f692b) {
      var_86314955846eddd7 = level.var_d387a7914df3c24a.var_c610cba5603efe73.var_557b1d29216f692b;
    }

    if(level.var_d387a7914df3c24a.var_c610cba5603efe73.var_72affc6ad387826d) {
      starting_lethal = level.var_d387a7914df3c24a.var_c610cba5603efe73.var_72affc6ad387826d;
    }

    if(level.var_d387a7914df3c24a.var_c610cba5603efe73.var_644fda991390292f) {
      var_745175233813d499 = level.var_d387a7914df3c24a.var_c610cba5603efe73.var_644fda991390292f;
    }
  }

  if(var_86314955846eddd7 && !isweapon(var_86314955846eddd7)) {
    weapon = weapon_utility::function_d2c8356dc369d9ce(var_86314955846eddd7);

    if(weapon == nullweapon() || !weapon) {
      weapon = weapon_utility::function_d2c8356dc369d9ce(level.laststandweapon);
    }
  }

  if(starting_lethal && !isweapon(starting_lethal)) {
    lethal = makeweapon(starting_lethal);
  }

  if(var_745175233813d499 && !isweapon(var_745175233813d499)) {
    melee_weapon = weapon_utility::function_d2c8356dc369d9ce(var_745175233813d499);
  }

  if(weapon) {
    self giveweapon(weapon);
  }

  if(melee_weapon) {
    self giveweapon(melee_weapon);
    weapon::function_b4c9549dee5d0fc5(melee_weapon);
  }

  if(lethal) {
    var_69d1c24e4c1f8b32 = equipment_mp::getequipmentreffromweapon(lethal);
    equipment_mp::giveequipment(var_69d1c24e4c1f8b32, "primary");
    equipment_mp::setequipmentammo(var_69d1c24e4c1f8b32, 2);
  }

  waitframe();
  self switchtoweapon(weapon);
  namespace_9f83e1fc3fb8a496::function_3e91d2222fa2419f();
}

function function_a4090684fa288efb() {
  params = {
    #var_3b89695aae8823b4: 10, #var_f409ef3e4b982f1b: 5, #var_110c03042c33c6bb: % "hash_316026ac255921e9"};
  level.var_d387a7914df3c24a.var_893592d56948086f = params;

  if(!isDefined(level.var_7376e4ac664af8e0)) {
    level.var_7376e4ac664af8e0 = 0;
  }

  level.var_35b49e9ab3037480 = level.var_57382c7d3b462f0d["zombie_mimic_emp"][0];
}

function function_4b709d26a6ee1179(var_110c03042c33c6bb, var_f409ef3e4b982f1b, var_3b89695aae8823b4, var_890e01022cbb2e0a) {
  if(!isDefined(level.var_d387a7914df3c24a.var_893592d56948086f)) {
    function_a4090684fa288efb();
  }

  if(var_110c03042c33c6bb) {
    level.var_d387a7914df3c24a.var_893592d56948086f.var_110c03042c33c6bb = var_110c03042c33c6bb;
  }

  if(var_f409ef3e4b982f1b) {
    level.var_d387a7914df3c24a.var_893592d56948086f.var_f409ef3e4b982f1b = var_f409ef3e4b982f1b;
  }

  if(var_3b89695aae8823b4) {
    level.var_d387a7914df3c24a.var_893592d56948086f.var_3b89695aae8823b4 = var_3b89695aae8823b4;
  }

  level.var_d387a7914df3c24a.var_893592d56948086f.var_890e01022cbb2e0a = var_890e01022cbb2e0a;
  level.var_d387a7914df3c24a.var_17778bfafdc97691 = 1;
}

function function_1f2f8b0afe729ae0(params) {
  if(utility::percent_chance(level.var_d387a7914df3c24a.var_893592d56948086f.var_3b89695aae8823b4) && level.var_7376e4ac664af8e0 < level.var_d387a7914df3c24a.var_893592d56948086f.var_f409ef3e4b982f1b) {
    var_7d4c78b7d42d3e = level.var_d387a7914df3c24a.var_893592d56948086f.var_110c03042c33c6bb ?? % "hash_316026ac255921e9";

    if(!isxhashasset(var_7d4c78b7d42d3e)) {
      var_f473f8c1c05c78b3 = hashcat(%"hash_1c2171e1d2452b6c", var_7d4c78b7d42d3e);
    } else {
      var_f473f8c1c05c78b3 = var_7d4c78b7d42d3e;
    }

    origin = getclosestpointonnavmesh(self.origin);
    spawn_struct = {
      #var_a66ba5f1b508a0d4: 1, #var_eb330a785f084c9e: 1, #scriptbundlename: var_f473f8c1c05c78b3, #angles: (0, 0, 0), #origin: origin + (0, 0, 10)
    };
    spawn_points = [spawn_struct];

    if(utility::issharedfuncdefined(#"hash_8529be4fdf7d702e", #"hash_652981ac6cb6e8c9")) {
      var_cdeb92ae9532be09 = utility::callsharedfunc(#"hash_8529be4fdf7d702e", #"hash_652981ac6cb6e8c9", spawn_points, undefined, undefined, var_f473f8c1c05c78b3, &function_808680a36a729692);
      var_cdeb92ae9532be09 thread function_8981342092a9621();
      var_cdeb92ae9532be09.var_34cdd5cda21b2ad1.origin = var_cdeb92ae9532be09.origin;
      var_cdeb92ae9532be09.var_34cdd5cda21b2ad1 utility::scriptable_setparententity(var_cdeb92ae9532be09);
      var_cdeb92ae9532be09.var_34cdd5cda21b2ad1.var_cdeb92ae9532be09 = var_cdeb92ae9532be09;

      if(!isDefined(level.var_7376e4ac664af8e0)) {
        level.var_7376e4ac664af8e0 = 0;
      }

      level.var_7376e4ac664af8e0++;
      var_cdeb92ae9532be09.team = utility::callsharedfunc(#"ai", #"get_aitype_default_spawn_team_sharedfunc");
      var_cdeb92ae9532be09.var_a13bed1ac47e1b2c = 1;
      var_cdeb92ae9532be09.no_powerups = 1;
      var_cdeb92ae9532be09.var_46b1f5d89aec84a9 = 1;
      var_cdeb92ae9532be09.ignore_enemy_count = 1;
      var_cdeb92ae9532be09.var_15598d8e493afe88 = 1;
      var_cdeb92ae9532be09.var_b8721a7a25f98eaf = gettime();

      if(level.var_d387a7914df3c24a.var_893592d56948086f.var_890e01022cbb2e0a) {
        var_cdeb92ae9532be09.var_a13bed1ac47e1b2c = 0;
        var_cdeb92ae9532be09.var_f895c28d17024434 = 1;
        var_cdeb92ae9532be09.var_2dfd8b4c56744f49 = 1;
        var_cdeb92ae9532be09.var_50c96a5c56dab386 = &function_c59744b6b41b8123;
      }

      var_cdeb92ae9532be09 moveTo(var_cdeb92ae9532be09.origin + (0, 0, 1), 0.5);
    }
  }
}

function private function_8981342092a9621() {
  self endon(#"death");
  wait 20;

  if(utility::issharedfuncdefined(#"hash_8529be4fdf7d702e", #"hash_fcfe4302fe1691b6")) {
    level.var_7376e4ac664af8e0 = maxint(0, level.var_7376e4ac664af8e0 - 1);
    waitframe();
    utility::callsharedfunc(#"hash_8529be4fdf7d702e", #"hash_fcfe4302fe1691b6", self, 1);
  }
}

function function_808680a36a729692() {
  if(utility::issharedfuncdefined(#"hash_8529be4fdf7d702e", #"hash_992dc6999e4dab86")) {
    player = utility::callsharedfunc(#"hash_8529be4fdf7d702e", #"hash_992dc6999e4dab86", 65);

    if(isDefined(player) && gettime() >= self.var_b8721a7a25f98eaf + 3000) {
      return player;
    }
  }
}

function function_caa75d1d05e4043b(params) {
  if(params.loot.var_cdeb92ae9532be09) {
    if(utility::issharedfuncdefined(#"hash_8529be4fdf7d702e", #"hash_fcfe4302fe1691b6")) {
      level.var_7376e4ac664af8e0 = maxint(0, level.var_7376e4ac664af8e0 - 1);
      params.loot.var_cdeb92ae9532be09 utility::callsharedfunc(#"hash_8529be4fdf7d702e", #"hash_fcfe4302fe1691b6", params.loot.var_cdeb92ae9532be09, 1);
    }
  }
}

function function_c59744b6b41b8123() {
  var_6e30eb840c024a84 = level.var_d387a7914df3c24a.var_893592d56948086f.var_890e01022cbb2e0a;
  var_245f1c4b1d5b3e81 = 1;
  zombie_droppos = self.origin;
  var_16bbbc8e16421337 = {
    #droppos: zombie_droppos ?? self.origin, #dropquantity: var_245f1c4b1d5b3e81, #droplist: var_6e30eb840c024a84
  };
  return var_16bbbc8e16421337;
}

function function_add23b128d832ec4(var_c37ed24cab7bdaad = 0.75) {
  params = {
    #var_c37ed24cab7bdaad: var_c37ed24cab7bdaad
  };
  level.var_d387a7914df3c24a.var_12d1573e5e613c31 = 1;
  level.var_d387a7914df3c24a.var_dc4af56c0e9d7d4f = params;
  level.var_545d992d40a9d7de = &function_6d48483f3385646;
  level callback::add(#"hash_da9c9f574ec3737b", &function_5e3310ba30fd91b3);
  level utility::registersharedfunc(#"hash_d042b9b95fefa1e", #"hash_d042b9b95fefa1e", &function_a2e48d68cd5193c6);
}

function function_a2e48d68cd5193c6() {
  wait 5;
}

function function_6d48483f3385646() {
  var_92262c681fbd62ee = [[level.var_6781718da4f78d1c.var_7ccf298a00a225de]]();

  if(level.var_832a827c32d0f42f) {
    var_92262c681fbd62ee = [[level.var_832a827c32d0f42f]]();
  }

  var_f54fcde4ff214907 = int(abs(var_92262c681fbd62ee - var_92262c681fbd62ee * level.var_d387a7914df3c24a.var_dc4af56c0e9d7d4f.var_c37ed24cab7bdaad));
  return var_f54fcde4ff214907;
}

function function_42d398a91a18e1d4() {
  level callback::remove(#"hash_da9c9f574ec3737b", &function_5e3310ba30fd91b3);
  level utility::clearsharedfunc(#"hash_d042b9b95fefa1e", #"hash_d042b9b95fefa1e");
  level.var_545d992d40a9d7de = undefined;
}

function private function_5e3310ba30fd91b3(params) {
  level.var_832a827c32d0f42f = params.var_7d58dba64851f5d9;
  level.var_545d992d40a9d7de = &function_6d48483f3385646;
}

function function_94e176e1a5bdaf75() {
  level utility::flag_wait_or_timeout("setup_magicbox_weapons", 5);
  level.var_d387a7914df3c24a.var_d3644cfcd25048c2 = 1;
  level.var_d387a7914df3c24a.var_346079b6c9b0a9c6 = {};
  level.var_d387a7914df3c24a.var_346079b6c9b0a9c6.var_a48db1565ccbb269 = [];
  level.var_d387a7914df3c24a.var_346079b6c9b0a9c6.var_8e9ef5de5c0cc446 = [];
  level.var_d387a7914df3c24a.var_346079b6c9b0a9c6.var_6810b19957c31285 = % "hash_45fd0faf82352a4e";
  level.var_d387a7914df3c24a.var_346079b6c9b0a9c6.var_f49ccdc6c659ef82 = % "hash_7428dcc43764ca03";
  level.var_d387a7914df3c24a.var_346079b6c9b0a9c6.var_783b84ee4ce237e3 = ["equip_europa_remote_control", "equip_decoy_trinket_sat_zm", "equip_attractor", "equip_grappling_hook", "equip_grappling_hook_dreadspinner_ee_sat", "equip_grappling_hook_upgraded_sat"];
}

function function_2127454f44effa85() {
  level.var_d387a7914df3c24a.var_d3644cfcd25048c2 = 0;
}

function function_95c515bcfb53a6ee() {
  self notify(#"hash_eb2b1e2223cc70b0");
  self endon(#"hash_eb2b1e2223cc70b0");
  self.var_ffc5a77e036ba0f8 = 1;
  self.interactions_disabled = 1;
  val::set("modifier_equipment_carousel", "disallow_loot_but_auto_loot", 1);
  var_42158aa90ab87cd0 = function_c11af7a197679429(level.var_d387a7914df3c24a.var_346079b6c9b0a9c6.var_6810b19957c31285, 1);
  var_db9c1a1961ebd2b6 = getscriptbundle(var_42158aa90ab87cd0[0]);
  var_7cd95030bb831871 = function_d7388d22f9d1a77d("primary");
  var_cc73f481366180b4 = min(var_7cd95030bb831871, var_db9c1a1961ebd2b6.maxcount);
  var_c4e08a2516cac557 = function_c11af7a197679429(level.var_d387a7914df3c24a.var_346079b6c9b0a9c6.var_f49ccdc6c659ef82, 1);
  var_6b375b7991fab0ab = getscriptbundle(var_c4e08a2516cac557[0]);
  var_19eb2cbc84a121e9 = function_d7388d22f9d1a77d("secondary");
  var_a0b28abb89a04cac = min(var_19eb2cbc84a121e9, var_6b375b7991fab0ab.maxcount);
  primary_equipment = equipment_mp::getcurrentequipment("primary");
  secondary_equipment = equipment_mp::getcurrentequipment("secondary");

  if(isDefined(primary_equipment) && isDefined(level.var_d387a7914df3c24a.var_346079b6c9b0a9c6.var_783b84ee4ce237e3) && !arraycontains(level.var_d387a7914df3c24a.var_346079b6c9b0a9c6.var_783b84ee4ce237e3, primary_equipment)) {
    equipment_mp::giveequipment(var_db9c1a1961ebd2b6.ref, "primary");
    equipment_mp::setequipmentammo(var_db9c1a1961ebd2b6.ref, var_cc73f481366180b4);
  }

  if(isDefined(secondary_equipment) && isDefined(level.var_d387a7914df3c24a.var_346079b6c9b0a9c6.var_783b84ee4ce237e3) && !arraycontains(level.var_d387a7914df3c24a.var_346079b6c9b0a9c6.var_783b84ee4ce237e3, secondary_equipment)) {
    equipment_mp::giveequipment(var_6b375b7991fab0ab.ref, "secondary");
    equipment_mp::setequipmentammo(var_6b375b7991fab0ab.ref, var_a0b28abb89a04cac);
  }

  self.var_ffc5a77e036ba0f8 = 0;
  self.interactions_disabled = 0;
  val::reset("modifier_equipment_carousel", "disallow_loot_but_auto_loot");
}

function function_d7388d22f9d1a77d(slot) {
  currentequipment = equipment_mp::getcurrentequipment(slot);
  currentammo = 0;

  if(currentequipment) {
    currentammo = equipment_mp::getequipmentammo(currentequipment);
  }

  return currentammo;
}

function function_5e8e3d5024312df7() {
  level utility::flag_wait_or_timeout("setup_magicbox_weapons", 5);
  level.var_d387a7914df3c24a.var_8d8c37fcd619848e = 1;

  if(!isDefined(level.var_d387a7914df3c24a.var_c6d4537d0158feaa)) {
    level.var_d387a7914df3c24a.var_c6d4537d0158feaa = {};
  }

  if(!isDefined(level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_541fb04ce7a8ee07)) {
    level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_541fb04ce7a8ee07 = [];
  }

  if(!isDefined(level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_98979194809943ec)) {
    level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_98979194809943ec = % "hash_20df5ee1afe0bd9";
  }

  if(!isDefined(level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_2f457b2522263641)) {
    level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_2f457b2522263641 = level.var_8b6bf63f61fe01f9;
  }

  if(!isDefined(level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_fb8319975521166e)) {
    level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_fb8319975521166e = [];
  }

  level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_fb8319975521166e["sat_ww_locust_zm"] = 1;

  if(!isDefined(level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_ccfebad31911f4d5)) {
    level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_ccfebad31911f4d5 = [];
  }

  level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_ccfebad31911f4d5["sat_me_elnath_mp"] = 1;

  foreach(player in level.players) {
    if(!isDefined(player.var_ba3dc11e269136ed)) {
      player.var_ba3dc11e269136ed = [];
    }

    if(!isDefined(player.var_b40b3df94af64ed8)) {
      player.var_b40b3df94af64ed8 = [];
    }

    primary_weapons = player getweaponslist("primary");

    foreach(weapon in primary_weapons) {
      if(weapon::iswonderweapon(weapon) && weapon.basename) {
        player.var_ba3dc11e269136ed = arraycombineunique(player.var_ba3dc11e269136ed, [weapon.basename]);
      }
    }
  }

  if(!level.var_e003389e431ee9d5.size > 0) {
    level function_a6388bebb314e446();
  }
}

function function_88c19698c49d7b67() {
  level.var_d387a7914df3c24a.var_8d8c37fcd619848e = 0;
}

function function_edc8d5fff869404f() {
  self notify(#"hash_8a65423929e792a4");
  self endon(#"hash_8a65423929e792a4");
  self endon(#"disconnect");
  level endon(#"game_ended");
  function_47f8bfe8d79821ab();
  self.var_432159241a2f9367 = 1;
  self.var_e830497a1d286f74 = 1;
  self.interactions_disabled = 1;
  self.var_d6157e607ef0ac64 = 1;
  val::set("modifier_weapon_carousel", "disallow_loot_but_auto_loot", 1);
  val::set("modifier_weapon_carousel", "weapon_pickup", 0);
  val::set("modifier_weapon_carousel", "allow_scripted_bgb_use", 0);

  if(!callback::exists("on_powerup_pickup", &function_250cba32db828bbe)) {
    callback::add("on_powerup_pickup", &function_250cba32db828bbe);
  }

  wait 1;
  var_41965f6cdd4230ba = self function_a4f068798d87b7ea(0);
  var_906ce4e7b26a1606 = self function_a4f068798d87b7ea(1);

  if(utility::callsharedfunc(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb", "specialty_z_mod") && isDefined(self.var_3bf72dcd2775aa78) && self hasweapon(self.var_3bf72dcd2775aa78)) {
    var_bd61353f4f9e7415 = self.var_3bf72dcd2775aa78;
    var_6943c5d3a73c3e02 = -1;
  } else {
    var_bd61353f4f9e7415 = undefined;
    var_6943c5d3a73c3e02 = -1;
  }

  var_37cf32b7c306dd96 = self getweaponmeleeslot() ?? nullweapon();
  var_dd24a0ea22fd7a01 = item_weapon::function_fb81bd2fe070faa6(var_37cf32b7c306dd96) ?? 0;
  var_5f9bad607791330e = self hasweapon(level.defaultfist);
  var_50de8764e35dce01 = 0;
  var_9932ed269bd0cdfe = [];
  var_718ffcf2649db354 = [];
  var_8d41eb123fd16fac = [var_41965f6cdd4230ba, var_906ce4e7b26a1606, var_37cf32b7c306dd96, var_bd61353f4f9e7415];
  var_b3e7b40ddee5863c = [];
  var_f87664371397e61a = [];
  var_3a72a6a1d5899223 = [];
  var_18ed785f59c42f10 = [];
  var_d7b9dca56d76e590 = [];

  for(key = 0; key < var_8d41eb123fd16fac.size; key++) {
    if(!isPlayer(self) || !isalive(self)) {
      return;
    }

    var_75eb13a26f593d58 = var_8d41eb123fd16fac[key];

    if(var_75eb13a26f593d58 == nullweapon()) {
      continue;
    }

    var_8a8f9f155c344e00 = undefined;
    var_26b8fb5fe4e9b4 = 0;
    var_da4b4d3492c34e88 = 0;

    if(self getcurrentweapon() == var_75eb13a26f593d58) {
      var_50de8764e35dce01 = key;
    }

    do {
      var_7e4a8fa5e67bd230 = [];
      var_26b8fb5fe4e9b4 = 0;
      var_da4b4d3492c34e88++;

      if(!var_75eb13a26f593d58.ismelee) {
        var_718ffcf2649db354[key] = utility::array_random(level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_e003389e431ee9d5);
        var_7e4a8fa5e67bd230 = level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_e003389e431ee9d5;
        var_d5135db0d69bc82a = getscriptbundlefieldvalue(var_718ffcf2649db354[key], #"baseweapon");
        var_8a8f9f155c344e00 = makeweapon(var_d5135db0d69bc82a);
        var_9059304ab4bfb2dc = function_e1ff41c2463c3e49(var_75eb13a26f593d58);
        var_3ce805c7538e44ba = function_58839c55212a1a37(var_75eb13a26f593d58);

        if(var_9059304ab4bfb2dc && !var_3ce805c7538e44ba) {
          var_9932ed269bd0cdfe = arraycombineunique(var_9932ed269bd0cdfe, [var_75eb13a26f593d58.basename]);
          var_718ffcf2649db354[key] = undefined;
          var_26b8fb5fe4e9b4 = 0;
          continue;
        }

        if(var_75eb13a26f593d58.basename == var_d5135db0d69bc82a && var_7e4a8fa5e67bd230.size > 1) {
          var_26b8fb5fe4e9b4 = 1;
        }

        for(previous_key = key - 1; previous_key >= 0; previous_key--) {
          if(var_718ffcf2649db354[previous_key].basename == var_d5135db0d69bc82a) {
            var_26b8fb5fe4e9b4 = 1;
          }
        }

        var_33a2fed5694fb948 = 0;

        foreach(var_3248d20086ef13a0 in self getweaponslist("primary")) {
          var_4d2571bbc7397806 = var_3248d20086ef13a0 getbaseweapon();

          if(issameweapon(var_4d2571bbc7397806, var_8a8f9f155c344e00)) {
            var_33a2fed5694fb948 = 1;
            break;
          }
        }

        if(weapon::iswonderweapon(var_8a8f9f155c344e00) && !var_26b8fb5fe4e9b4 && !var_33a2fed5694fb948) {
          if(utility::percent_chance(5) && self.var_91de35e3f6debd56 == 0) {
            self.var_91de35e3f6debd56 = 5;
          } else {
            var_26b8fb5fe4e9b4 = 1;
          }
        }

        if(var_33a2fed5694fb948 && var_7e4a8fa5e67bd230.size > 1) {
          var_26b8fb5fe4e9b4 = 1;
        }

        if(var_da4b4d3492c34e88 > 15) {
          var_26b8fb5fe4e9b4 = 0;
        }

        continue;
      }

      var_718ffcf2649db354[key] = utility::array_random(level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_c5e9cf6ced3139c6);
      var_7e4a8fa5e67bd230 = level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_c5e9cf6ced3139c6;
      var_d5135db0d69bc82a = getscriptbundlefieldvalue(var_718ffcf2649db354[key], #"baseweapon");
      var_8a8f9f155c344e00 = makeweapon(var_d5135db0d69bc82a);
      var_9059304ab4bfb2dc = function_e1ff41c2463c3e49(var_75eb13a26f593d58);
      var_3ce805c7538e44ba = function_58839c55212a1a37(var_75eb13a26f593d58);

      if(var_9059304ab4bfb2dc && !var_3ce805c7538e44ba) {
        var_9932ed269bd0cdfe = arraycombineunique(var_9932ed269bd0cdfe, [var_75eb13a26f593d58.basename]);
        var_718ffcf2649db354[key] = undefined;
        var_26b8fb5fe4e9b4 = 0;
        continue;
      }

      if(var_75eb13a26f593d58.basename == var_8a8f9f155c344e00.basename && var_7e4a8fa5e67bd230.size > 1) {
        var_26b8fb5fe4e9b4 = 1;
      }

      if(weapon::iswonderweapon(var_8a8f9f155c344e00) && !var_26b8fb5fe4e9b4) {
        if(utility::percent_chance(5) && self.var_91de35e3f6debd56 == 0) {
          self.var_91de35e3f6debd56 = 5;
        } else {
          var_26b8fb5fe4e9b4 = 1;
        }
      }

      if(level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_fb8319975521166e[var_8a8f9f155c344e00.basename] && var_7e4a8fa5e67bd230.size > 1) {
        var_26b8fb5fe4e9b4 = 1;
      }

      if(var_da4b4d3492c34e88 > 15) {
        var_26b8fb5fe4e9b4 = 0;
      }
    }
    while(var_26b8fb5fe4e9b4);

    if(!isPlayer(self) || !isalive(self)) {
      return;
    }

    if(!var_718ffcf2649db354[key]) {
      continue;
    }

    pap_lvl = utility::callsharedfunc(#"pack_a_punch", #"get_pap_level", var_75eb13a26f593d58);
    var_4c506782108851c7 = utility::callsharedfunc(#"zombie", #"get_ammo_mod_name", var_75eb13a26f593d58);
    rarity = minint(item_weapon::function_fb81bd2fe070faa6(var_75eb13a26f593d58), 5);

    if(weapon::iswonderweapon(var_8a8f9f155c344e00)) {
      if(!weapon::iswonderweapon(var_75eb13a26f593d58)) {
        self.var_5034d3c0bfbbd9cb[key] = rarity;
        self.var_9e8e0b0593c46936[key] = var_4c506782108851c7;
      }

      rarity = 6;
      var_4c506782108851c7 = undefined;
    } else if(weapon::iswonderweapon(var_75eb13a26f593d58) && isDefined(self.var_5034d3c0bfbbd9cb[key])) {
      rarity = self.var_5034d3c0bfbbd9cb[key];
      var_4c506782108851c7 = self.var_9e8e0b0593c46936[key];
      self.var_5034d3c0bfbbd9cb[key] = undefined;
      self.var_9e8e0b0593c46936[key] = undefined;
    } else if(weapon::iswonderweapon(var_75eb13a26f593d58)) {
      rarity = 4;
    }

    var_b3e7b40ddee5863c[key] = rarity;
    var_f87664371397e61a[key] = pap_lvl;
    var_3a72a6a1d5899223[key] = var_4c506782108851c7;
    var_18ed785f59c42f10[key] = self getweaponammoclip(var_75eb13a26f593d58) / maxint(weaponclipsize(var_75eb13a26f593d58), 1);
    var_da73bf17f79cb1c = utility::get_max_stock_ammo(var_75eb13a26f593d58);

    if(var_da73bf17f79cb1c > 0 || var_75eb13a26f593d58.ismelee) {
      var_d7b9dca56d76e590[key] = self getweaponammostock(var_75eb13a26f593d58) / maxint(var_da73bf17f79cb1c, 1);
    } else if(self.var_8752d0465bd10d1d) {
      var_d7b9dca56d76e590[key] = self.var_8752d0465bd10d1d[key] ?? 0;
      self.var_8752d0465bd10d1d[key] = undefined;
    } else {
      var_d7b9dca56d76e590[key] = self getweaponammostock(var_75eb13a26f593d58) / maxint(var_da73bf17f79cb1c, 1);
    }

    if(utility::get_max_stock_ammo(var_75eb13a26f593d58) < 50) {
      var_d7b9dca56d76e590[key] *= 1.5;
    }

    if(weaponclipsize(var_75eb13a26f593d58) < 20) {
      var_18ed785f59c42f10[key] *= 1.5;
    }

    if(weapon::iswonderweapon(var_8a8f9f155c344e00)) {
      var_d7b9dca56d76e590[key] *= 2.5;
      var_18ed785f59c42f10[key] *= 2.5;
    }

    var_691ab0d4ad685689 = function_f22b4a773d5b8f32(rarity);

    if(var_691ab0d4ad685689) {
      var_11de796f43c1273c = hashcat(var_718ffcf2649db354[key], "_", var_691ab0d4ad685689);

      if(getscriptbundlefieldvalue(var_11de796f43c1273c, #"baseweapon")) {
        var_718ffcf2649db354[key] = var_11de796f43c1273c;
      }
    }

    var_718ffcf2649db354[key] = getscriptbundle(var_718ffcf2649db354[key]);

    if(isPlayer(self)) {
      var_45e2a5990e58404e = weaponmetadata::function_c68204eff69ed046(var_8a8f9f155c344e00.basename);
    }

    if(isDefined(var_45e2a5990e58404e)) {
      var_718ffcf2649db354[key] = var_45e2a5990e58404e;
    } else {
      var_6828becb300b1c44 = item_weapon::function_e3101668a21a4237(var_718ffcf2649db354[key]);
      var_718ffcf2649db354[key] = weapon::buildweapon(var_8a8f9f155c344e00.basename, var_6828becb300b1c44.attachments);
    }

    if(var_75eb13a26f593d58 == var_bd61353f4f9e7415) {
      var_6943c5d3a73c3e02 = key;
    }

    var_c1642703ffb309f3 = 0.5;
    self loadweaponsforplayer([var_718ffcf2649db354[key]], 1);
    wait var_c1642703ffb309f3;
  }

  if(isPlayer(self)) {
    if(self.var_b40b3df94af64ed8.size > 0) {
      self.var_b40b3df94af64ed8 = [];
    }

    function_47f8bfe8d79821ab();
    zm_utility::function_92275a9d3969d91d(0, 0, 0, 1, 1, 0, 0, var_9932ed269bd0cdfe);
    var_1b1943d8786c6cfa = self getweaponslistprimaries();

    if(var_1b1943d8786c6cfa.size > 0) {
      foreach(var_9638dac90a00de40 in var_1b1943d8786c6cfa) {
        if(!arraycontains(var_9932ed269bd0cdfe, var_9638dac90a00de40.basename)) {
          self takeweapon(var_9638dac90a00de40);
        }
      }
    }
  } else {
    return;
  }

  for(key = 0; key < var_8d41eb123fd16fac.size; key++) {
    if(!isPlayer(self) || !isalive(self)) {
      return;
    }

    weapon = var_8d41eb123fd16fac[key];

    if(weapon == nullweapon()) {
      continue;
    }

    if(!var_718ffcf2649db354[key]) {
      continue;
    }

    if(key == var_6943c5d3a73c3e02 && !utility::callsharedfunc(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb", "specialty_z_mod")) {
      continue;
    }

    var_5d8cc93233d1451a = var_718ffcf2649db354[key];
    var_482e9999b75ed3d8 = istrue(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_z_mod", #"z_mod_pack_mule"));
    self giveweapon(var_5d8cc93233d1451a, undefined, 0, -1, 1);
    self assignweaponprimaryslot(var_5d8cc93233d1451a);

    if(var_718ffcf2649db354[key].ismelee) {
      weapon::function_b4c9549dee5d0fc5(var_5d8cc93233d1451a);
    }

    if(key == var_6943c5d3a73c3e02) {
      self.var_3bf72dcd2775aa78 = var_5d8cc93233d1451a;
      self.var_1dbdf5cd10dc5432 = item_weapon::function_1464d1c9177c4934(var_5d8cc93233d1451a);

      if(self function_5c766d1d0140b86("ui_gameplay_telemetry_mule_weap_lootid")) {
        lootid = weapon::getweaponlootid(self.var_3bf72dcd2775aa78);
        self setclientomnvar("ui_gameplay_telemetry_mule_weap_lootid", lootid);
      }
    }

    if(var_b3e7b40ddee5863c[key] > 0) {
      item_weapon::function_40e1cbd0e1f47d1a(var_5d8cc93233d1451a, var_b3e7b40ddee5863c[key]);
    }

    if(var_f87664371397e61a[key] > 0) {
      var_5d8cc93233d1451a = utility::callsharedfunc(#"pack_a_punch", #"pap_weapon", var_5d8cc93233d1451a, var_f87664371397e61a[key] - 1, undefined, 1, undefined, 0, 1);
    }

    if(var_3a72a6a1d5899223[key]) {
      utility::callsharedfunc(#"ammo_mod", #"add_ammo_mod_to_weapon", var_5d8cc93233d1451a, var_3a72a6a1d5899223[key], 1);
    }

    if(utility::get_max_stock_ammo(var_5d8cc93233d1451a) <= 0 && !var_5d8cc93233d1451a.ismelee) {
      if(!isDefined(self.var_8752d0465bd10d1d)) {
        self.var_8752d0465bd10d1d = [];
      }

      self.var_8752d0465bd10d1d[key] = var_d7b9dca56d76e590[key];
    }

    if(self.var_c497325736d50160) {
      var_18ed785f59c42f10[key] = 1;
    }

    var_8c89128940c238d0 = int(var_18ed785f59c42f10[key] * weaponclipsize(var_5d8cc93233d1451a));
    self setweaponammoclip(var_5d8cc93233d1451a, var_8c89128940c238d0);

    if(self.var_c497325736d50160) {
      var_d7b9dca56d76e590[key] = 1;
    }

    var_bd48e8dd61a3c03c = int(var_d7b9dca56d76e590[key] * utility::get_max_stock_ammo(var_5d8cc93233d1451a));
    self setweaponammostock(var_5d8cc93233d1451a, var_bd48e8dd61a3c03c, var_482e9999b75ed3d8);
    var_718ffcf2649db354[key] = var_5d8cc93233d1451a;

    if(!isDefined(self.var_b40b3df94af64ed8)) {
      self.var_b40b3df94af64ed8 = [];
    }

    self.var_b40b3df94af64ed8[self.var_b40b3df94af64ed8.size] = var_5d8cc93233d1451a;
  }

  function_47f8bfe8d79821ab();
  waitframe();
  var_48f9ea802e0e0df0 = var_9932ed269bd0cdfe.size > 0 && arraycontains(var_9932ed269bd0cdfe, getweaponbasename(self getcurrentweapon()));

  if(self getcurrentweapon() && !var_48f9ea802e0e0df0) {
    if(isweapon(var_718ffcf2649db354[var_50de8764e35dce01]) && !isnullweapon(var_718ffcf2649db354[var_50de8764e35dce01]) && self hasweapon(var_718ffcf2649db354[var_50de8764e35dce01])) {
      self switchtoweaponimmediate(var_718ffcf2649db354[var_50de8764e35dce01]);
    } else {
      inventory_utility::forcevalidweapon();
    }
  }

  waittillframeend();

  foreach(var_98836911dfa2335e in self getweaponslist("primary")) {
    if(weapon::iswonderweapon(var_98836911dfa2335e) && item_weapon::function_fb81bd2fe070faa6(var_98836911dfa2335e) != 6) {
      item_weapon::function_40e1cbd0e1f47d1a(var_98836911dfa2335e, 6);
    }
  }

  utility::callsharedfunc(#"pack_a_punch", #"hash_7f95018b0780f0f1");
  utility::callsharedfunc(#"ammo_mod", #"hash_88a73fb490c01c96");
  utility::callsharedfunc(#"zombie", #"hash_d7c108d9a9770758");
  wait 1;
  self.var_432159241a2f9367 = 0;
  self.var_e830497a1d286f74 = 0;
  self.interactions_disabled = 0;
  self.var_d6157e607ef0ac64 = undefined;
  self.var_c497325736d50160 = undefined;
  self notify(#"weapon_carousel_finished");

  if(callback::exists("on_powerup_pickup", &function_250cba32db828bbe)) {
    callback::remove("on_powerup_pickup", &function_250cba32db828bbe);
  }

  val::reset("modifier_weapon_carousel", "disallow_loot_but_auto_loot");
  val::reset("modifier_weapon_carousel", "weapon_pickup");
  val::reset("modifier_weapon_carousel", "allow_scripted_bgb_use");
}

function private function_250cba32db828bbe(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(params.str_powerup == "full_ammo" && self.var_d6157e607ef0ac64) {
    self.var_c497325736d50160 = 1;
  }
}

function private function_47f8bfe8d79821ab() {
  vehicle = player_utility::getvehicle();
  isdriving = 0;

  while(!val::get("weapon_switch") || !val::get("fire") || !val::get("offhand_primary_weapons") || isdriving || self.inlaststand) {
    isdriving = isDefined(vehicle) && (vehicle.occupants["driver"] == self || vehicle.occupants["gunner"] == self);
    waitframe();
  }
}

function private function_a6388bebb314e446() {
  level endon(#"game_ended");
  var_3b3c5a599f705a4c = getscriptbundle(level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_98979194809943ec);
  var_6d91f951841f6c66 = getscriptbundle(level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_2f457b2522263641);
  level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_e003389e431ee9d5 = [];
  level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_c5e9cf6ced3139c6 = [];
  var_9b529167551c598d = [];

  foreach(var_d8494dec96a7a259 in var_3b3c5a599f705a4c.itemlistentries) {
    if(!isDefined(var_d8494dec96a7a259.weight) || var_d8494dec96a7a259.weight == 0) {
      continue;
    }

    var_3b3c5a599f705a4c = getscriptbundle(hashcat(%"itemspawnlist:", var_d8494dec96a7a259.itemspawnlist));

    foreach(var_827e6c420604dd2 in var_3b3c5a599f705a4c.itementries) {
      if(!isDefined(var_827e6c420604dd2.weight) || var_827e6c420604dd2.weight == 0) {
        continue;
      }

      var_9b529167551c598d[var_9b529167551c598d.size] = var_827e6c420604dd2.itemspawnentry;
    }
  }

  foreach(var_827e6c420604dd2 in var_6d91f951841f6c66.itementries) {
    var_9b529167551c598d[var_9b529167551c598d.size] = var_827e6c420604dd2.itemspawnentry;
  }

  foreach(entry in var_9b529167551c598d) {
    var_5ec990870b424ac2 = getscriptbundlefieldvalue(entry, #"baseweapon");

    if(!isDefined(var_5ec990870b424ac2)) {
      continue;
    }

    weaponobj = makeweapon(var_5ec990870b424ac2);

    if(weaponobj.ismelee) {
      level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_c5e9cf6ced3139c6[level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_c5e9cf6ced3139c6.size] = entry;
      continue;
    }

    if(!isnullweapon(weaponobj)) {
      level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_e003389e431ee9d5[level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_e003389e431ee9d5.size] = entry;
    }
  }
}

function private function_f22b4a773d5b8f32(rarity) {
  switch (rarity) {
    case 1:
      return "green";
    case 2:
      return "blue";
    case 3:
      return "purple";
    case 4:
      return "orange";
    case 5:
      return "ultra";
    default:
      return;
  }
}

function private function_8d9823d8f2627371(var_11b1a4c27356cf1f) {
  if(var_11b1a4c27356cf1f) {
    return getscriptbundlefieldvalue(var_11b1a4c27356cf1f, #"name");
  }
}

function function_ab031bd3652159b4(list) {
  callback::add("on_round_start", &function_d94061eb20b49d7c);
}

function function_90870227681ef984() {
  callback::remove("on_round_start", &function_d94061eb20b49d7c);
}

function private function_d94061eb20b49d7c(params) {
  list = level.var_6b7d0ff3117537fa[#"elemental_base_zombies"].var_8e9fbd5f12c83b6a;
  count = list.size + 1;
  index = randomint(count);
  var_11b1a4c27356cf1f = list[index].aisubclass;
  subclass_name = function_8d9823d8f2627371(var_11b1a4c27356cf1f) ?? "zombie_base";
  zm_round_spawning::function_5dbb675c70d96223("zombie_base");
  zm_round_spawning::function_6d2ff2952b39d0d7("zombie_base", subclass_name);
}

function function_e83cb78caa4379c8() {
  info = function_52239da21c0c9e4c();

  if(info) {
    foreach(var_f79c0eca411ec4f5 in info.var_e9e7122c00034883) {
      var_3c5af7ddf8aba056 = function_8d9823d8f2627371(var_f79c0eca411ec4f5.aisubclass);

      foreach(var_9daf6c7bda5d7396 in info.var_9eebc993263cc222) {
        var_99792c23a46475b5 = function_8d9823d8f2627371(var_9daf6c7bda5d7396.aisubclass);

        if(var_3c5af7ddf8aba056 && var_99792c23a46475b5) {
          zm_round_spawning::function_6d2ff2952b39d0d7(var_3c5af7ddf8aba056, var_99792c23a46475b5);
        }
      }
    }

    foreach(var_8de5bf30d3312dd5 in info.var_50e803a05d6df7af) {
      var_aa3cec46582c6436 = function_8d9823d8f2627371(var_8de5bf30d3312dd5.aisubclass);

      foreach(var_f347b561a5aac06a in info.var_5288ae99ec6ceda2) {
        var_3832b4da7d7af3f1 = function_8d9823d8f2627371(var_f347b561a5aac06a.aisubclass);

        if(var_aa3cec46582c6436 && var_3832b4da7d7af3f1) {
          zm_round_spawning::function_6d2ff2952b39d0d7(var_aa3cec46582c6436, var_3832b4da7d7af3f1);
        }
      }
    }
  }
}

function function_2758f18ecfacc3b8() {
  info = function_52239da21c0c9e4c();

  if(info) {
    foreach(var_f79c0eca411ec4f5 in info.var_e9e7122c00034883) {
      var_3c5af7ddf8aba056 = function_8d9823d8f2627371(var_f79c0eca411ec4f5.aisubclass);
      zm_round_spawning::function_5dbb675c70d96223(var_3c5af7ddf8aba056);
    }

    foreach(var_8de5bf30d3312dd5 in info.var_50e803a05d6df7af) {
      var_aa3cec46582c6436 = function_8d9823d8f2627371(var_8de5bf30d3312dd5.aisubclass);
      zm_round_spawning::function_5dbb675c70d96223(var_aa3cec46582c6436);
    }
  }
}

function private function_52239da21c0c9e4c() {
  list = level.var_6b7d0ff3117537fa[#"hash_5bb600c492d2656e"].var_a0c42422fce9a3a7;
  mapname = getxhash(level.mapname);
  var_5e7d392e2987ea0c = level.gametype == "zm_rb_r_mod_survival";
  poiname = level.poiname ? getxhash(level.poiname) : undefined;

  foreach(info in list) {
    if(info.mapname == mapname) {
      if(info.var_5e7d392e2987ea0c == var_5e7d392e2987ea0c) {
        if(info.var_1cc46f36e22db9fb === poiname) {
          return info;
        }
      }
    }
  }
}

function function_976a35587fc99fb5(var_fe525c96105d375f = 4) {
  params = {
    #var_fe525c96105d375f: var_fe525c96105d375f
  };
  level.var_d387a7914df3c24a.var_89fa68db4cdb1044 = 1;
  level.var_d387a7914df3c24a.var_ea2b964809851284 = params;
}

function function_f603703b26e4b9e5() {
  level.var_d387a7914df3c24a.var_89fa68db4cdb1044 = 0;
}

function function_de2be231627b8af(perk, bought, var_5c8570ddc560d981, var_ad7aa2ec7be31bb4) {
  if(!isDefined(self.var_9413068bac411438)) {
    self.var_9413068bac411438 = [];
  }

  var_d4cb2231b52262da = "";
  var_eefd906b5a98f393 = level.var_d387a7914df3c24a.var_ea2b964809851284.var_fe525c96105d375f;

  if(self.var_9413068bac411438.size >= var_eefd906b5a98f393 && !bought && !var_5c8570ddc560d981 || var_ad7aa2ec7be31bb4) {
    return;
  }

  self.var_9413068bac411438[self.var_9413068bac411438.size] = perk;

  if(self.var_9413068bac411438.size > var_eefd906b5a98f393) {
    var_d4cb2231b52262da = self.var_9413068bac411438[0];
    self.var_9413068bac411438[0] = undefined;

    if(isint(0)) {
      function_cdc669dbc8ea2101(self.var_9413068bac411438);
    }
  }

  if(self.perks_active.size > var_eefd906b5a98f393) {
    utility::callsharedfunc(#"hash_e7a7d049d5f06935", #"hash_899320e73bb1d103", var_d4cb2231b52262da);
    waitframe();
  }
}

function function_f92dc7521b5280d() {
  level.var_d387a7914df3c24a.var_3bacdb0dd3796c03 = 1;
  setomnvar("ui_total_perk_price_scaling_active", 1);
}

function function_291689d167db0ffd() {
  level.var_d387a7914df3c24a.var_3bacdb0dd3796c03 = undefined;
  setomnvar("ui_total_perk_price_scaling_active", 0);
}

function function_aacc74537434b2b5() {
  level.var_d387a7914df3c24a.var_9fc3bdcc2aa3a4c6 = 1;
  utility::registersharedfunc(#"wallbuy", #"hash_509a18feb365c405", &function_21da8105947ab024);
  utility::registersharedfunc(#"wallbuy", #"hash_24b240b4ca884d15", &function_3a939a558b8c1652);
}

function function_f108b0d1f7882c65() {
  level.var_d387a7914df3c24a.var_9fc3bdcc2aa3a4c6 = 0;
  level.sharedfuncs[#"wallbuy"][#"hash_509a18feb365c405"] = undefined;
  level.sharedfuncs[#"wallbuy"][#"hash_24b240b4ca884d15"] = undefined;
}

function private function_21da8105947ab024(player, itementry) {
  item_bundle = getscriptbundle(itementry);
  weaponobj = item_weapon::function_477bf1207c6672a5(item_bundle);
  var_1d54b58625d294b5 = weaponobj getbaseweapon();
  var_ab13966355ea575f = undefined;

  foreach(weapon in player.primaryinventory) {
    var_4d2571bbc7397806 = weapon getbaseweapon();

    if(issameweapon(var_1d54b58625d294b5, var_4d2571bbc7397806)) {
      var_ab13966355ea575f = weapon;
    }
  }

  if(!isDefined(var_ab13966355ea575f)) {
    return false;
  }

  if(player attackButtonPressed()) {
    return true;
  }

  if(var_ab13966355ea575f.ismelee) {
    return true;
  }

  if(!weapon::isprimaryweapon(var_ab13966355ea575f)) {
    return true;
  }

  currencytype = #"essence";
  var_50bac4dcea60a475 = utility::callsharedfunc(#"ammo_cache", #"hash_2c8f07b47ebbf19d", player, var_ab13966355ea575f);
  var_ed2140c53e171a87 = player function_d8176f86ff361ba(var_ab13966355ea575f);

  if(var_ed2140c53e171a87) {
    if(isDefined(level.currency[currencytype].denysound)) {
      player playsoundtoplayer(level.currency[currencytype].denysound, player);
    }

    return true;
  }

  if(!isDefined(currencytype) || var_50bac4dcea60a475 == 0) {
    player utility::callsharedfunc(#"ammo_cache", #"hash_bce776fc2c862b31", var_ab13966355ea575f);
  } else if(player currency::attempt_purchase(currencytype, var_50bac4dcea60a475, 1, 0, #"ammo_cache")) {
    player utility::callsharedfunc(#"ammo_cache", #"hash_bce776fc2c862b31", var_ab13966355ea575f);
  }

  return true;
}

function private function_d8176f86ff361ba(var_ab13966355ea575f) {
  player = self;
  var_50bac4dcea60a475 = utility::callsharedfunc(#"ammo_cache", #"hash_2c8f07b47ebbf19d", player, var_ab13966355ea575f);
  max_clip_ammo = weaponclipsize(var_ab13966355ea575f);
  max_stock_ammo = weaponmaxammo(var_ab13966355ea575f);
  currentclipammo = player getweaponammoclip(var_ab13966355ea575f);
  currentstockammo = player getweaponammostock(var_ab13966355ea575f);
  var_63753858c2ea9497 = currentclipammo >= max_clip_ammo && currentstockammo >= max_stock_ammo;
  return var_63753858c2ea9497;
}

function private function_3a939a558b8c1652(player, var_436166def74e7611, weapon_name, var_9f3c001a26acebe2) {
  var_1d54b58625d294b5 = var_436166def74e7611 getbaseweapon();
  var_ab13966355ea575f = undefined;

  foreach(weapon in player.primaryinventory) {
    var_4d2571bbc7397806 = weapon getbaseweapon();

    if(issameweapon(var_1d54b58625d294b5, var_4d2571bbc7397806)) {
      var_ab13966355ea575f = weapon;
    }
  }

  if(!isDefined(var_ab13966355ea575f)) {
    return;
  }

  cost = utility::callsharedfunc(#"ammo_cache", #"hash_2c8f07b47ebbf19d", player, var_ab13966355ea575f);
  obj = {
    #icon: var_9f3c001a26acebe2, #var_d3e5c3e8160e26e1: cost, #var_776a268784e089af: &"shared_hintstrings/cost_essence", #description: &"shared_hintstrings/wallbuy_refill_ammo", #title: weapon_name, #buttoncallout: &"shared_hintstrings/hint_buy", #type: "HINT_BUTTON"};
  var_bacc0c211bfcfcac = player currency::get_currency_amount(#"essence");

  if(var_bacc0c211bfcfcac < cost) {
    obj.aux_text = &"shared_hintstrings/not_enough_essence";
    obj.var_776a268784e089af = &"shared_hintstrings/cost_essence_not_enough";
    obj.interactable = 0;
    return obj;
  }

  var_ed2140c53e171a87 = player function_d8176f86ff361ba(var_ab13966355ea575f);

  if(var_ed2140c53e171a87) {
    obj.aux_text = &"shared_hintstrings/wallbuy_ammo_full";
    obj.interactable = 0;
    return obj;
  }

  return obj;
}

function function_498deb0ef5616ba6() {
  level.var_d387a7914df3c24a.var_75911fb102b4859d = 1;
  setomnvar("ui_show_self_revive", 0);
  level.var_71b6079fc23545cd = &function_a35b515309ed4c69;
  function_1dc994a3a9803834(%"equip_self_revive");
  common_item::function_f77c7eedea4fc99f(%"hash_428e5b0816d1da5f", %"none");
}

function function_d16770e41a7cf076() {
  level.var_d387a7914df3c24a.var_75911fb102b4859d = 0;
  setomnvar("ui_show_self_revive", 1);
  function_2fa87093c5176d7d(%"equip_self_revive");
  common_item::function_6de05583881c7e60(%"hash_428e5b0816d1da5f");
}

function function_1dc994a3a9803834(ref) {
  if(!isxhashasset(ref)) {
    ref = getxhashasset(ref);
  }

  if(!isDefined(level.var_d387a7914df3c24a.var_24a8fa99110eda39)) {
    level.var_d387a7914df3c24a.var_24a8fa99110eda39 = [];
  }

  level.var_d387a7914df3c24a.var_24a8fa99110eda39[ref] = 1;
}

function function_2fa87093c5176d7d(ref) {
  if(!isxhashasset(ref)) {
    ref = getxhashasset(ref);
  }

  if(!isDefined(level.var_d387a7914df3c24a.var_24a8fa99110eda39)) {
    level.var_d387a7914df3c24a.var_24a8fa99110eda39 = [];
  }

  level.var_d387a7914df3c24a.var_24a8fa99110eda39[ref] = undefined;
}

function function_b35451878ed8b4b9(ref) {
  if(!isxhash(ref)) {
    ref = getxhashasset(ref);
  }

  if(!isDefined(level.var_d387a7914df3c24a.var_1339a4e02399cb52)) {
    level.var_d387a7914df3c24a.var_1339a4e02399cb52 = [];
  }

  level.var_d387a7914df3c24a.var_1339a4e02399cb52[ref] = 1;
}

function function_c64c9bc5ccd7270e(ref) {
  if(!isxhash(ref)) {
    ref = getxhash(ref);
  }

  if(!isDefined(level.var_d387a7914df3c24a.var_1339a4e02399cb52)) {
    level.var_d387a7914df3c24a.var_1339a4e02399cb52 = [];
  }

  level.var_d387a7914df3c24a.var_1339a4e02399cb52[ref] = undefined;
}

function function_a35b515309ed4c69(var_c5fb7b9c0ca383b7, var_1c7607a4f5339ea7) {
  if(var_c5fb7b9c0ca383b7.itemref && level.var_d387a7914df3c24a.var_24a8fa99110eda39[getxhashasset(var_c5fb7b9c0ca383b7.itemref)]) {
    return false;
  }

  if(level.var_d387a7914df3c24a.var_1339a4e02399cb52.size > 0) {
    bundle = common_item::function_cf68ad18114498b2(var_c5fb7b9c0ca383b7.itemref);
    type = common_item::function_16e8c106491eeaca(bundle);

    if(level.var_d387a7914df3c24a.var_1339a4e02399cb52[getxhash(type)]) {
      return false;
    }
  }

  return true;
}

function function_94332e96fed73ca9() {
  level.var_d387a7914df3c24a.var_883a0291ac45b227 = 1;
  level thread function_7396b31a749b1933();
}

function function_aac93cc049fd5090() {
  utility::waittill_any_timeout(2, "player_loadout_augments_given");
  utility::callsharedfunc(#"zombie", #"hash_ce4704a324ef399f");
}

function private function_7396b31a749b1933(params) {
  self notify(#"hash_5f4b5f62807cae10");
  self endon(#"hash_5f4b5f62807cae10");
  var_f9d0fc3ae6f37968 = 15;

  for(i = 0; i < var_f9d0fc3ae6f37968; i++) {
    foreach(player in level.players) {
      if(isPlayer(player) && !player utility::ent_flag("loadout_augments_setup_in_progress")) {
        player thread utility::callsharedfunc(#"zombie", #"hash_ce4704a324ef399f");
      }
    }

    wait 2;
  }
}

function function_58783a99a744b5ce() {
  level callback::add(#"player_spawned", &function_7b202d7a511a2310);

  foreach(player in level.players) {
    if(isalive(player)) {
      player utility::callsharedfunc(#"full_power", #"hash_cee7fddde600119a");
      player val::set("zombie_mode_modifiers", "allow_give_super_point", 0);
    }
  }
}

function private function_7b202d7a511a2310(params) {
  utility::callsharedfunc(#"full_power", #"hash_cee7fddde600119a");
  val::set("zombie_mode_modifiers", "allow_give_super_point", 0);
}

function function_72789ed1f1c172de() {
  level callback::remove(#"player_spawned", &function_7b202d7a511a2310);

  foreach(player in level.players) {
    player val::reset("zombie_mode_modifiers", "allow_give_super_point");
  }
}

function function_e9561d9de97e194c() {
  level callback::add(#"on_ai_killed", &function_410eecbd49a8d678);
}

function function_e619c5dce119c47c() {
  level callback::remove(#"on_ai_killed", &function_410eecbd49a8d678);
}

function private function_410eecbd49a8d678(params) {
  if(isPlayer(params.eattacker)) {
    player = params.eattacker;
  } else if(isPlayer(params.einflictor.owner)) {
    player = params.einflictor.owner;
  }

  if(!isPlayer(player)) {
    return;
  }

  if(!isDefined(player.var_d88a7cf3f55c9e72)) {
    player.var_d88a7cf3f55c9e72 = 0;
  }

  player.var_d88a7cf3f55c9e72++;
  var_8bb764f5289351ee = level.var_6b7d0ff3117537fa[#"hash_3385fa4802fa103e"].var_c7936ba2a928b771;

  if(getdvarint(@ "hash_69a73bdd305393b5", 0)) {
    var_8bb764f5289351ee = getdvarint(@ "hash_69a73bdd305393b5", 0);
  }

  if(player.var_d88a7cf3f55c9e72 >= var_8bb764f5289351ee) {
    player.var_d88a7cf3f55c9e72 = 0;
    var_f535a53680fa3221 = 0;
    var_5754b8a57d078e09 = 0;
    var_54f8a4361aac960e = player.perks_active.size;

    while(var_54f8a4361aac960e && !var_5754b8a57d078e09 && var_f535a53680fa3221 < var_54f8a4361aac960e) {
      str_perk = player.perks_active[var_f535a53680fa3221];

      if(str_perk == "specialty_quickrevive" && var_f535a53680fa3221 == 0 && var_54f8a4361aac960e > 1) {
        var_f535a53680fa3221++;
        str_perk = player.perks_active[var_f535a53680fa3221];
      }

      var_5754b8a57d078e09 = player utility::callsharedfunc(#"hash_e7a7d049d5f06935", #"hash_899320e73bb1d103", str_perk);
      var_f535a53680fa3221++;
    }
  }
}

function function_bee359d0ac0b705c() {
  common_item::function_5734400f32ca9803("salvage", &function_58a1927e3da3ed2c);
}

function function_58a1927e3da3ed2c(params) {
  if(utility::cointoss()) {
    waittillframeend();
    common_item::function_869d7676e359a627(params.item);
  }
}

function function_c2ac51278202f46c() {
  common_item::function_134b9624f3886a06("salvage", &function_58a1927e3da3ed2c);
}

function function_e5b02c0a2de2d037() {
  level val::set("zombie_mode_modifiers", "zombie_damage_to_player_multiplier", 2);
}

function function_789406545fb68be7() {
  level val::reset("zombie_mode_modifiers", "zombie_damage_to_player_multiplier");
}

function function_7ed91d69cd69e544() {
  level.var_d387a7914df3c24a.var_7d3d84e96a1a43b5 = 1;

  if(utility::flag_exist("magicbox_ready")) {
    level utility::flag_wait("magicbox_ready");
  }

  foreach(var_349a0723ed9ac19c in level.var_1bbb5557537e2c0c) {
    var_349a0723ed9ac19c function_8d19879eb3148b11();
  }

  if(!level callback::exists(#"firesale_start", &function_b45ea4b882d537a4)) {
    level callback::add(#"firesale_start", &function_b45ea4b882d537a4);
  }

  if(!level callback::exists(#"firesale_end", &function_cd1ac34650d5051d)) {
    level callback::add(#"firesale_end", &function_cd1ac34650d5051d);
  }

  if(!level callback::exists(#"hash_ad40d2adc92426c", &function_749610c79e1d242c)) {
    level callback::add(#"hash_ad40d2adc92426c", &function_749610c79e1d242c);
  }

  if(!level callback::exists(#"hash_1476c6ebca52a63f", &function_f62438893051cd6a)) {
    callback::add(#"hash_1476c6ebca52a63f", &function_f62438893051cd6a);
  }
}

function function_83d7545e3a1aa854(var_158b8be86b431178) {
  level.var_d387a7914df3c24a.var_7d3d84e96a1a43b5 = 0;

  foreach(var_349a0723ed9ac19c in level.var_1bbb5557537e2c0c) {
    playFX(level._effect[#"hash_e6eca969a60a9d62"], var_349a0723ed9ac19c.origin);
    waitframe();

    if(var_349a0723ed9ac19c.var_f14b2b4820b635e7) {
      var_349a0723ed9ac19c utility::callsharedfunc(#"zombie", #"hash_d66633c1e4eea8f1");
    }

    if(var_349a0723ed9ac19c.mdl_magicbox.var_5752b5975db0ab9d) {
      var_349a0723ed9ac19c.mdl_magicbox.var_5752b5975db0ab9d freescriptable();
    }
  }

  if(!var_158b8be86b431178) {
    if(level callback::exists(#"firesale_start", &function_b45ea4b882d537a4)) {
      level callback::remove(#"firesale_start", &function_b45ea4b882d537a4);
    }

    if(level callback::exists(#"firesale_end", &function_cd1ac34650d5051d)) {
      level callback::remove(#"firesale_end", &function_cd1ac34650d5051d);
    }

    if(level callback::exists(#"hash_ad40d2adc92426c", &function_749610c79e1d242c)) {
      level callback::remove(#"hash_ad40d2adc92426c", &function_749610c79e1d242c);
    }

    if(level callback::exists(#"hash_1476c6ebca52a63f", &function_f62438893051cd6a)) {
      level callback::remove(#"hash_1476c6ebca52a63f", &function_f62438893051cd6a);
    }
  }
}

function function_b45ea4b882d537a4(params) {
  function_83d7545e3a1aa854(1);
}

function function_cd1ac34650d5051d(params) {
  function_7ed91d69cd69e544();
}

function function_8d19879eb3148b11() {
  playFX(level._effect[#"hash_e6eca969a60a9d62"], self.origin);
  waitframe();

  if(!self) {
    return;
  }

  utility::callsharedfunc(#"zombie", #"hash_ba00127cec14a5b2", 1, 1);

  if(self.mdl_magicbox && !self.mdl_magicbox.var_5752b5975db0ab9d && self.mdl_magicbox.model != "t10_zm_mystery_box_all_fxanim") {
    self.mdl_magicbox.var_5752b5975db0ab9d = spawnscriptable(%"sat_zm_mr_peeks_disabled", self.mdl_magicbox.origin + (0, 0, 24), self.mdl_magicbox.angles);
    self.mdl_magicbox.var_5752b5975db0ab9d thread function_88046eb9464afac6(self.mdl_magicbox);
  }
}

function function_749610c79e1d242c(params) {
  if(!level.var_d387a7914df3c24a.var_7d3d84e96a1a43b5) {
    return;
  }

  if(utility::flag_exist("magicbox_ready")) {
    level utility::flag_wait("magicbox_ready");
  }

  wait 5;
  function_8d19879eb3148b11();
}

function function_f62438893051cd6a(params) {
  if(!level.var_d387a7914df3c24a.var_7d3d84e96a1a43b5) {
    return;
  }

  wait 1;

  if(self) {
    function_8d19879eb3148b11();
  }
}

function private function_9011c48cf0137238(var_5207c09168cffe2d) {
  self endon(#"death");
  result = utility::ent_flag_wait_or_timeout("minimap_floor_setup_init", 5);

  if(result != "timeout") {
    utility::ent_flag_wait("minimap_floor_setup_complete");
  }

  utility::function_7c10ea82c1e305b8("icon", var_5207c09168cffe2d);
}

function function_fe0aead38e25e132() {
  level.var_d387a7914df3c24a.var_3177d46e962e42e5 = 1;
  level utility::flag_wait_or_timeout("ammo_caches_initialized", 5);

  if(level.var_6c83d1b7ba6fafa5.var_ea07e36d8fd28578) {
    foreach(var_c6dbe1d282a9cdc4 in level.var_6c83d1b7ba6fafa5.var_ea07e36d8fd28578) {
      var_c6dbe1d282a9cdc4 function_e17b0e5f7ee69e9c();
    }
  }

  if(!level callback::exists(#"hash_406f38242baa9b03", &function_dff25fb2703fa09f)) {
    level callback::add(#"hash_406f38242baa9b03", &function_dff25fb2703fa09f);
  }
}

function function_261bcd17555a0fa2() {
  level.var_d387a7914df3c24a.var_3177d46e962e42e5 = 0;

  if(level.var_6c83d1b7ba6fafa5.var_ea07e36d8fd28578) {
    foreach(var_c6dbe1d282a9cdc4 in level.var_6c83d1b7ba6fafa5.var_ea07e36d8fd28578) {
      playFX(level._effect[#"hash_e6eca969a60a9d62"], var_c6dbe1d282a9cdc4.origin);
      waitframe();
      model = var_c6dbe1d282a9cdc4.var_38ab0335efaa5fa5.var_a3338cc37b82b7b3;
      model utility::function_7c10ea82c1e305b8("attract_audio", "active");
      model utility::function_7c10ea82c1e305b8("light", "base");
      model thread function_9011c48cf0137238("active");

      if(model.var_5752b5975db0ab9d) {
        model.var_5752b5975db0ab9d freescriptable();
      }

      if(var_c6dbe1d282a9cdc4.var_38ab0335efaa5fa5) {
        var_c6dbe1d282a9cdc4.var_38ab0335efaa5fa5.var_94d1ab5da995e573 = undefined;
        var_c6dbe1d282a9cdc4.var_38ab0335efaa5fa5 utility::function_7c10ea82c1e305b8("ammo_cache_use", "ammo_cache_use");
      }
    }
  }

  if(level callback::exists(#"hash_406f38242baa9b03", &function_dff25fb2703fa09f)) {
    level callback::remove(#"hash_406f38242baa9b03", &function_dff25fb2703fa09f);
  }
}

function function_e17b0e5f7ee69e9c() {
  playFX(level._effect[#"hash_e6eca969a60a9d62"], self.origin);
  waitframe();
  model = self.var_38ab0335efaa5fa5.var_a3338cc37b82b7b3;
  model utility::function_7c10ea82c1e305b8("attract_audio", "hidden");
  model utility::function_7c10ea82c1e305b8("light", "hidden");
  model thread function_9011c48cf0137238("disable");

  if(!model.var_5752b5975db0ab9d) {
    model.var_5752b5975db0ab9d = spawnscriptable(%"sat_zm_mr_peeks_disabled", model.origin + (0, 0, 43), model.angles + (0, -90, 0));
    model.var_5752b5975db0ab9d thread function_88046eb9464afac6(model);
  }

  if(self.var_38ab0335efaa5fa5) {
    self.var_38ab0335efaa5fa5.var_94d1ab5da995e573 = 1;
    self.var_38ab0335efaa5fa5 utility::function_7c10ea82c1e305b8("ammo_cache_use", "ammo_cache_disable");
  }
}

function function_dff25fb2703fa09f(params) {
  if(!level.var_d387a7914df3c24a.var_3177d46e962e42e5) {
    return;
  }

  wait 2;
  function_e17b0e5f7ee69e9c();
}

function private function_6839f11a3ab77ac1() {
  level.var_d387a7914df3c24a.var_7f34cf570cef6d7f = 1;
  level callback::add("on_zombie_ai_damaged", &function_c93d01aa38871882);
  level callback::add("on_zombie_ai_killed", &function_1f2b1e1c798dc766);
  level callback::add(#"hash_8a9074faaf7b732f", &function_e566e400fa7f7fa4);
  level callback::add(#"player_laststand", &function_995ec3ccf7a0e305);
  level callback::add(#"player_death", &function_13cdd0f8bc4038db);
  level callback::add("on_living_world_prop_zombie_killed", &function_bd2965317fe3516d);
  utility::registersharedfunc(#"points", #"hash_f8ef1411750d5b3c", &function_b974e99070f35bd1);
  utility::registersharedfunc(#"points", #"hash_9098c241c7e960f", &function_4466d268454c52d6);
}

function private function_c93d01aa38871882(sparams) {
  if(!isalive(self) || !isalive(sparams.eattacker)) {
    return;
  }

  if(self.var_698cf8d8d4a8cbb9) {
    return;
  }

  if(!self.kiastring) {
    return;
  }

  if(!val::get("allow_give_point")) {
    return;
  }

  if(sparams.sweapon.basename == "none") {
    return;
  }

  if(sparams.sweapon.var_ce6d3fe64c890912) {
    return;
  }

  if(self.var_f8128ec93742e435 && self.var_f8128ec93742e435 > self.maxhealth) {
    return;
  }

  if(utility::ent_flag("lightray_damage")) {
    return;
  }

  if(equipment_mp::function_65ff545a795c7f55(sparams.sweapon) || sparams.sweapon.var_25b0062cbe4d9c99 == #"molotov") {
    return;
  }

  if(sparams.objweapon && weapon::iskillstreakweapon(sparams.objweapon)) {
    return;
  }

  if(self.var_183f4d5d5cc70f29) {
    return;
  }

  if(!sparams.idamage > 0) {
    return;
  }

  if(val::get("damageshield")) {
    return;
  }

  switch (self.kiastring) {
    case #"hash_2a7922a73e6eb69":
    case #"zombie_kia_mission_kill_special":
    case #"zombie_kia_mission_kill_elite":
    case #"zombie_kia_mission_kill":
      return;
  }

  victimstruct = {
    #health: self.health, #idamage: self.last_dmg_struct.idamage, #aicategory: self.aicategory
  };

  if(isPlayer(sparams.eattacker) && victimstruct.idamage < victimstruct.health) {
    if(victimstruct.aicategory == "special" || victimstruct.aicategory == "elite" || victimstruct.aicategory == "hvt" || victimstruct.aicategory == "boss") {
      return;
    }

    points = 10;
    level function_6e0037662b85ec40(sparams.eattacker, points, #"hash_e617e3c7e6a21a01", undefined, 0, sparams.idamage);
  }
}

function private function_bd2965317fe3516d(sparams) {
  function_1f2b1e1c798dc766(sparams);
}

function private function_1f2b1e1c798dc766(sparams) {
  victimstruct = {
    #eattacker: sparams.eattacker, #einflictor: sparams.einflictor, #objweapon: sparams.objweapon, #var_57700436ec65d38c: self.var_57700436ec65d38c, #aicategory: self.aicategory, #biscritical: self.last_dmg_struct.biscritical, #shitloc: self.last_dmg_struct.shitloc
  };

  if(!val::get("allow_give_point")) {
    return;
  }

  var_52cb6426629efb09 = spawnStruct();

  if(!isPlayer(sparams.eattacker)) {
    if(sparams.eattacker && sparams.eattacker vehicle::is_vehicle() && isDefined(sparams.eattacker.occupants) && isPlayer(sparams.eattacker.occupants["driver"])) {
      victimstruct.einflictor = sparams.eattacker;
      victimstruct.eattacker = sparams.eattacker.occupants["driver"];
    } else if(isPlayer(sparams.eattacker.owner)) {
      victimstruct.eattacker = sparams.eattacker.owner;
    } else if(isPlayer(sparams.einflictor.activator)) {
      victimstruct.eattacker = sparams.einflictor.activator;
    } else if(isPlayer(sparams.eattacker.var_bd22ba6c600a23a3)) {
      victimstruct.eattacker = sparams.eattacker.var_bd22ba6c600a23a3;
      var_23bb428a3bae403c = 1;
    } else {
      return;
    }
  }

  if(self.var_698cf8d8d4a8cbb9) {
    return;
  }

  if(!self.kiastring) {
    return;
  }

  isteamkill = 0;
  points = 60;
  var_20fc98cbd2d527f6 = #"zombie_kia_r_mod";

  if(sparams.var_769b3a755c2cec3c) {
    points = 50;
  }

  if(isDefined(victimstruct.shitloc)) {
    if(issubstr(victimstruct.shitloc, "leg")) {
      points = 50;
    }

    if(issubstr(victimstruct.shitloc, "arm")) {
      points = 50;
    }

    if(issubstr(victimstruct.shitloc, "torso_upper")) {
      points = 70;
    }
  }

  if(victimstruct.biscritical) {
    points = 100;
  }

  if(isDefined(sparams.smeansofdeath)) {
    if(sparams.smeansofdeath == "MOD_MELEE") {
      points = 130;
      var_20fc98cbd2d527f6 = #"hash_290e1988783f7c1e";
      var_52cb6426629efb09.smeansofdeath = "MOD_MELEE";

      if(utility::issharedfuncdefined(#"zombie", #"hash_3930894d8d2f0ee6") && sparams.eattacker utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_m_mod", #"m_mod_closing_argument")) {
        bonuspoints = level.zombie_augments[#"m_mod_closing_argument"].var_b27cab6c58e80e1e ?? 0;
        points += bonuspoints;
      }
    } else if(sparams.smeansofdeath == "MOD_EXPLOSIVE" || sparams.smeansofdeath == "MOD_EXPLOSIVE_BULLET" || sparams.smeansofdeath == "MOD_GRENADE" || sparams.smeansofdeath == "MOD_GRENADE_SPLASH" || sparams.smeansofdeath == "MOD_PROJECTILE_SPLASH") {
      points = 50;
    }

    if(var_23bb428a3bae403c) {
      var_20fc98cbd2d527f6 = #"hash_5a44546765f885c4";
    }
  }

  if(victimstruct.einflictor && victimstruct.einflictor vehicle::is_vehicle() && !victimstruct.einflictor.isequipment) {
    points = 50;
    var_20fc98cbd2d527f6 = #"hash_a5fcd28da760198a";
  }

  if(victimstruct.objweapon && (weapon::isweaponequipment(victimstruct.objweapon) || victimstruct.einflictor.isequipment)) {
    points = 50;
    var_20fc98cbd2d527f6 = #"hash_2260d2e1bb7bfb1e";
  }

  if(victimstruct.objweapon && weapon::iskillstreakweapon(victimstruct.objweapon)) {
    points = 50;
    var_20fc98cbd2d527f6 = #"hash_50e48c6a10fd2426";
  }

  if(victimstruct.eattacker && victimstruct.objweapon && victimstruct.eattacker zm_utility::function_ed775d79fcf2a27(victimstruct.objweapon)) {
    points = 50;
    var_20fc98cbd2d527f6 = #"hash_45846472246834cd";
  }

  if(zm_utility::function_87c7047a00d0f447() || victimstruct.einflictor.var_bd22ba6c600a23a3) {
    points = 50;
    var_20fc98cbd2d527f6 = #"hash_5a44546765f885c4";
  }

  if(zm_utility::function_86ededfa5f558206()) {
    points = 50;
  }

  if(self.var_d0b858d417b2fc81) {
    points = 50;
    var_20fc98cbd2d527f6 = #"hash_eef7c5f3c9967e7a";
  }

  if(self.var_dd22e69947766504) {
    points = 50;
    var_20fc98cbd2d527f6 = #"hash_eef7c5f3c9967e7a";
  }

  if(sparams.objweapon.basename == "none" && sparams.smeansofdeath != "MOD_MELEE") {
    points = 50;
  }

  if(victimstruct.einflictor.var_7aec9808165fa725) {
    points = 10;
    var_20fc98cbd2d527f6 = #"hash_7d3a69d0c5b6bfe5";
  }

  if(victimstruct.aicategory) {
    switch (victimstruct.aicategory) {
      case #"hash_8c089e813083e510":
        points = 250;
        isteamkill = 1;
        var_20fc98cbd2d527f6 = #"hash_9c76b4b8e69880b5";
        break;
      case #"hash_7b0e2f2ed84f34":
        points = 500;
        isteamkill = 1;
        var_20fc98cbd2d527f6 = #"hash_56457ab85dcca9d5";
        break;
      case #"hash_4e47eb6c32f5b165":
        points = 750;
        isteamkill = 1;
        var_20fc98cbd2d527f6 = #"hash_56457ab85dcca9d5";
        break;
      case #"hash_7e8a002ed096276c":
        points = 1000;
        isteamkill = 1;
        var_20fc98cbd2d527f6 = #"hash_6001b35eaebff1f7";
        break;
    }
  }

  switch (self.kiastring) {
    case #"hash_2a7922a73e6eb69":
    case #"zombie_kia_mission_kill_special":
    case #"zombie_kia_mission_kill_elite":
    case #"zombie_kia_mission_kill":
      points = 10;
      break;
  }

  level function_6e0037662b85ec40(victimstruct.eattacker, points, var_20fc98cbd2d527f6, var_52cb6426629efb09, 1, sparams.idamage);

  if(isteamkill && isarray(victimstruct.var_57700436ec65d38c)) {
    foreach(assistplayer in victimstruct.var_57700436ec65d38c) {
      if(assistplayer === victimstruct.eattacker) {
        continue;
      }

      level function_6e0037662b85ec40(assistplayer, points, var_20fc98cbd2d527f6, var_52cb6426629efb09, 1);
    }
  }
}

function private function_e566e400fa7f7fa4(params) {
  if(isPlayer(params.reviver) && params.reviver != self) {
    points = 0.05 * points::function_8f0a9502ff7321a();
    points = function_890ea9f833797404(points);
    level function_6e0037662b85ec40(params.reviver, points, #"hash_73e2b6dc80a9da9b", undefined, 1);
  }
}

function private function_4466d268454c52d6(player, points, var_20fc98cbd2d527f6, var_52cb6426629efb09) {
  function_6e0037662b85ec40(player, points, var_20fc98cbd2d527f6, var_52cb6426629efb09, 1);
}

function private function_6e0037662b85ec40(player, points, var_20fc98cbd2d527f6, var_52cb6426629efb09, var_bbc055a93d3b130b, idamage) {
  if(isPlayer(player)) {
    if(!points) {
      points = rank::getscoreinfovalue(var_20fc98cbd2d527f6);
    }

    if(!isDefined(points)) {
      points = 0;
    }

    points = player points::function_e0d2f2898ab66140(points, var_20fc98cbd2d527f6, player, undefined, var_52cb6426629efb09) ?? 0;
    player points::function_95df551cd7179ba3(points);
    player function_b974e99070f35bd1(var_20fc98cbd2d527f6, points, undefined, var_52cb6426629efb09, 0, var_bbc055a93d3b130b, idamage);
  }
}

function private function_995ec3ccf7a0e305(params) {
  player = self;
  var_48029d7d9a7c0d7e = player points::function_8f0a9502ff7321a();
  var_1a6f797b83cf01b = var_48029d7d9a7c0d7e * 0.05;
  var_1a6f797b83cf01b = function_890ea9f833797404(var_1a6f797b83cf01b);
  player points::function_b660af7031bca4bd(int(var_1a6f797b83cf01b));
}

function private function_13cdd0f8bc4038db(params) {
  foreach(player in level.players) {
    if(player != self) {
      var_48029d7d9a7c0d7e = player points::function_8f0a9502ff7321a();
      var_1a6f797b83cf01b = var_48029d7d9a7c0d7e * 0.1;
      var_1a6f797b83cf01b = function_890ea9f833797404(var_1a6f797b83cf01b);
      player points::function_b660af7031bca4bd(int(var_1a6f797b83cf01b));
    }
  }
}

function private function_b974e99070f35bd1(event, points, objweapon, eventinfo, var_36106582138abca1 = 1, var_bbc055a93d3b130b, idamage) {
  if(!isPlayer(self)) {
    return;
  }

  if(!points) {
    points = rank::getscoreinfovalue(event);
  }

  if(points > 0) {
    if(var_36106582138abca1) {
      points = points::function_e0d2f2898ab66140(points, event, self, undefined, eventinfo) ?? 0;
    }

    if(self.var_313f179273456000 > 50) {
      self notify(#"hash_d4ca18e348001d56");
      self.var_313f179273456000 = 0;
    }

    if(event == #"profit_sharing") {
      var_bbc055a93d3b130b = 0;
    }

    if(getdvarint(@ "hash_9f88e1076d1c95a9", 0) && idamage) {
      level mp_agent_damage::function_2b26b84aa6ce249c(self, 1, idamage, (0, 0, 0), 0, undefined, var_bbc055a93d3b130b);
      return;
    }

    level mp_agent_damage::function_2b26b84aa6ce249c(self, 6, points, (0, 0, 0), 0, undefined, var_bbc055a93d3b130b);
  }
}

function function_890ea9f833797404(number) {
  return 5 * round(number / 5);
}

function function_602da0d19bc240ef() {
  level.var_d387a7914df3c24a.var_63da2ef147f344a4 = 1;

  foreach(player in level.players) {
    player callback::add("zm_packed_weapon", &function_264ab604df8e3aed);
  }

  if(!level callback::exists(#"hash_73183322369e0f9c", &function_e659cdce98499e43)) {
    level callback::add(#"hash_73183322369e0f9c", &function_e659cdce98499e43);
  }

  if(!level callback::exists(#"hash_9aafcac01b1facc6", &function_4c6033f645b53fc7)) {
    level callback::add(#"hash_9aafcac01b1facc6", &function_4c6033f645b53fc7);
  }

  level thread function_141e967de9b3f292();
}

function function_483ce4653e168eff() {
  level.var_d387a7914df3c24a.var_63da2ef147f344a4 = 0;

  foreach(player in level.players) {
    player callback::remove("zm_packed_weapon", &function_264ab604df8e3aed);
  }

  level callback::remove(#"hash_9aafcac01b1facc6", &function_4c6033f645b53fc7);
  level callback::remove(#"hash_73183322369e0f9c", &function_e659cdce98499e43);
}

function private function_141e967de9b3f292() {
  foreach(player in level.players) {
    player function_46cfaa11de9c5c1b();
  }
}

function private function_46cfaa11de9c5c1b() {
  var_abc6a435cd9e2db8 = [];

  foreach(weapon in self getweaponslist("primary")) {
    pap_level = utility::callsharedfunc(#"pack_a_punch", #"get_pap_level", weapon);

    if(pap_level > 0) {
      var_abc6a435cd9e2db8[var_abc6a435cd9e2db8.size] = weapon;
    }
  }

  if(var_abc6a435cd9e2db8.size <= 1) {
    return;
  }

  current_weapon = self getcurrentweapon();
  var_ef175dbb563d91e2 = var_abc6a435cd9e2db8[0];

  foreach(weapon in var_abc6a435cd9e2db8) {
    if(weapon == current_weapon) {
      var_ef175dbb563d91e2 = weapon;
      break;
    }
  }

  iprintlnbold("<dev string:x24>" + var_ef175dbb563d91e2.rootname);

  foreach(weapon in var_abc6a435cd9e2db8) {
    if(weapon == var_ef175dbb563d91e2) {
      continue;
    }

    iprintlnbold("<dev string:x5a>" + weapon.rootname);

    dropped_weapon = item_weapon::function_d5633f7b51532440({
      #var_5156a93210ad2807: 1, #weapon: weapon
    });

    if(dropped_weapon) {
      thread function_a5df484bd75e9568(dropped_weapon);
    }
  }
}

function private function_264ab604df8e3aed(params) {
  if(!level.var_d387a7914df3c24a.var_63da2ef147f344a4) {
    return;
  }

  new_weapon = params.var_101633ed971732ba;

  if(!isweapon(new_weapon)) {
    return;
  }

  foreach(weapon in self getweaponslist("primary")) {
    if(weapon == new_weapon || weapon.basename == params.var_39044599845b54cf.basename) {
      continue;
    }

    var_c1995f1eb4ea77c = utility::callsharedfunc(#"pack_a_punch", #"get_pap_level", weapon);

    if(var_c1995f1eb4ea77c > 0) {
      iprintlnbold("<dev string:x83>" + weapon.rootname);

      if(weapon::function_6b74ecd475e99b4(weapon)) {
        rarity = item_weapon::function_fb81bd2fe070faa6(weapon);
        dropped_weapon = item_weapon::function_d5633f7b51532440({
          #var_5156a93210ad2807: 1, #dontdrop: 1, #weapon: weapon
        });
        var_3df94fd6b88bd0c5 = weapon::buildweapon(weapon.basename);
        self giveweapon(var_3df94fd6b88bd0c5);
        self assignweaponmeleeslot(var_3df94fd6b88bd0c5);
        weapon::function_b4c9549dee5d0fc5(var_3df94fd6b88bd0c5);
        item_weapon::function_40e1cbd0e1f47d1a(var_3df94fd6b88bd0c5, rarity, 1);
        continue;
      }

      rarity = item_weapon::function_fb81bd2fe070faa6(weapon);
      dropped_weapon = item_weapon::function_d5633f7b51532440({
        #var_5156a93210ad2807: 1, #weapon: weapon
      });

      if(dropped_weapon) {
        if(isDefined(dropped_weapon.var_6828becb300b1c44)) {
          dropped_weapon.var_6828becb300b1c44.rarity = rarity;
        }

        thread function_a5df484bd75e9568(dropped_weapon);
      }
    }
  }
}

function private function_e659cdce98499e43(params) {
  if(!level.var_d387a7914df3c24a.var_63da2ef147f344a4) {
    return;
  }

  new_weapon = params.newweaponobj;

  if(isDefined(params.item.var_6828becb300b1c44.rarity)) {
    item_weapon::function_40e1cbd0e1f47d1a(params.newweaponobj, params.item.var_6828becb300b1c44.rarity, 1);
  }

  if(!isweapon(new_weapon)) {
    return;
  }

  var_a87ea5430b6a0dea = utility::callsharedfunc(#"pack_a_punch", #"get_pap_level", new_weapon);

  if(var_a87ea5430b6a0dea <= 0) {
    return;
  }

  foreach(weapon in self getweaponslist("primary")) {
    if(weapon == new_weapon) {
      continue;
    }

    var_c1995f1eb4ea77c = utility::callsharedfunc(#"pack_a_punch", #"get_pap_level", weapon);

    if(var_c1995f1eb4ea77c > 0) {
      iprintlnbold("<dev string:x83>" + weapon.rootname);

      if(weapon::function_6b74ecd475e99b4(weapon)) {
        rarity = item_weapon::function_fb81bd2fe070faa6(weapon);
        dropped_weapon = item_weapon::function_d5633f7b51532440({
          #var_5156a93210ad2807: 1, #dontdrop: 1, #weapon: weapon
        });
        var_3df94fd6b88bd0c5 = weapon::buildweapon(weapon.basename);
        self giveweapon(var_3df94fd6b88bd0c5);
        self assignweaponmeleeslot(var_3df94fd6b88bd0c5);
        weapon::function_b4c9549dee5d0fc5(var_3df94fd6b88bd0c5);
        item_weapon::function_40e1cbd0e1f47d1a(var_3df94fd6b88bd0c5, rarity, 1);
        continue;
      }

      rarity = item_weapon::function_fb81bd2fe070faa6(weapon);
      dropped_weapon = item_weapon::function_d5633f7b51532440({
        #var_5156a93210ad2807: 1, #weapon: weapon
      });

      if(dropped_weapon) {
        if(isDefined(dropped_weapon.var_6828becb300b1c44)) {
          dropped_weapon.var_6828becb300b1c44.rarity = rarity;
        }

        thread function_a5df484bd75e9568(dropped_weapon);
      }
    }
  }
}

function private function_a5df484bd75e9568(dropped_item) {
  self notify(#"hash_cdc6203bf5282d64");
  self endon(#"hash_cdc6203bf5282d64");
  self endon(#"disconnect");
  wait 30;

  if(isDefined(dropped_item)) {
    common_item::function_869d7676e359a627(dropped_item);
  }
}

function private function_4c6033f645b53fc7(params) {
  var_c1995f1eb4ea77c = params.instance.var_951c89546ec50477 ?? 0;
  var_a9619bc974372748 = item_weapon::function_21fb8b54da9c5825();
  var_830f507989d01c8 = params.player item_weapon::function_db94c1441f6cd802();
  var_482e9999b75ed3d8 = istrue(params.player utility::callsharedfunc(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb", "specialty_z_mod"));

  if(var_c1995f1eb4ea77c > 0 && var_a9619bc974372748 == var_830f507989d01c8 && var_482e9999b75ed3d8) {
    foreach(weapon in self getweaponslist("primary")) {
      var_c1995f1eb4ea77c = utility::callsharedfunc(#"pack_a_punch", #"get_pap_level", weapon);

      if(var_c1995f1eb4ea77c > 0) {
        iprintlnbold("<dev string:x83>" + weapon.rootname);

        if(!weapon::function_6b74ecd475e99b4(weapon)) {
          dropped_weapon = item_weapon::function_d5633f7b51532440({
            #var_5156a93210ad2807: 1, #weapon: weapon
          });

          if(dropped_weapon) {
            thread function_a5df484bd75e9568(dropped_weapon);
            break;
          }
        }
      }
    }
  }
}

function function_aa097870c686dc58(overrideparams) {
  level.var_d387a7914df3c24a.var_ac12b3bfd707875b = 1;
  level.var_d387a7914df3c24a.var_66c164c6e8c5aca9 = overrideparams.var_66c164c6e8c5aca9 ?? 1;
  level.var_d387a7914df3c24a.var_945143ef7ecf8b81 = overrideparams.var_945143ef7ecf8b81 ?? 0.25;

  if(!level callback::exists(#"hash_474490f7ce8b74d0", &function_47ccfdd40c528e99)) {
    level callback::add(#"hash_474490f7ce8b74d0", &function_47ccfdd40c528e99);
  }

  function_9c9da0455f2c2a45("extra_bullet_cost", &function_793fdd5b6b3dd56f);
}

function function_6f7fe6799fe2d3e8() {
  level.var_d387a7914df3c24a.var_ac12b3bfd707875b = undefined;
  level callback::remove(#"hash_474490f7ce8b74d0", &function_47ccfdd40c528e99);
  function_d7f9a944fe0b5fd9("extra_bullet_cost");
}

function function_793fdd5b6b3dd56f(dmg_struct) {
  if(!isDefined(dmg_struct.eattacker) || !isPlayer(dmg_struct.eattacker)) {
    return dmg_struct.idamage;
  }

  if(dmg_struct.sweapon.basename == "sat_ww_ruby_zm") {
    return dmg_struct.idamage;
  }

  return int(dmg_struct.idamage * (1 + level.var_d387a7914df3c24a.var_945143ef7ecf8b81));
}

function function_47ccfdd40c528e99(params) {
  if(params.objweapon.basename == "sat_ww_ruby_zm") {
    return;
  }

  waitframe();

  if(params.objweapon.isdualwield) {
    var_41343ee2bc930324 = self getweaponammoclip(params.objweapon, "left");
    var_c205de7f8b473371 = self getweaponammoclip(params.objweapon, "right");

    if(var_41343ee2bc930324 > 0 || var_c205de7f8b473371 > 0) {
      if(!isDefined(self.var_c57bbb4da453d754)) {
        self.var_c57bbb4da453d754 = 1;
      }

      if(var_c205de7f8b473371 <= 0) {
        var_41343ee2bc930324 = self getweaponammoclip(params.objweapon, "left");

        if(var_41343ee2bc930324 > 0) {
          self function_b6cee937ad0428d1(params.objweapon, level.var_d387a7914df3c24a.var_66c164c6e8c5aca9 * -1, "left");
        }
      } else if(var_41343ee2bc930324 <= 0) {
        var_c205de7f8b473371 = self getweaponammoclip(params.objweapon, "right");

        if(var_c205de7f8b473371 > 0) {
          self function_b6cee937ad0428d1(params.objweapon, level.var_d387a7914df3c24a.var_66c164c6e8c5aca9 * -1, "right");
        }
      } else if(self.var_c57bbb4da453d754) {
        self.var_c57bbb4da453d754 = 0;
        var_41343ee2bc930324 = self getweaponammoclip(params.objweapon, "left");

        if(var_41343ee2bc930324 > 0) {
          self function_b6cee937ad0428d1(params.objweapon, level.var_d387a7914df3c24a.var_66c164c6e8c5aca9 * -1, "left");
        }
      } else if(!self.var_c57bbb4da453d754) {
        self.var_c57bbb4da453d754 = 1;
        var_c205de7f8b473371 = self getweaponammoclip(params.objweapon, "right");

        if(var_c205de7f8b473371 > 0) {
          self function_b6cee937ad0428d1(params.objweapon, level.var_d387a7914df3c24a.var_66c164c6e8c5aca9 * -1, "right");
        }
      }

      return;
    }

    currentstockammo = self getweaponammostock(params.objweapon);
    newstockammo = int(max(currentstockammo - level.var_d387a7914df3c24a.var_66c164c6e8c5aca9, 0));
    self setweaponammostock(params.objweapon, newstockammo);
    return;
  }

  ammo = self getweaponammoclip(params.objweapon);
  var_b5890ee726834495 = level.var_d387a7914df3c24a.var_66c164c6e8c5aca9;

  if(isDefined(self.var_5f1acb83e9ba9cf9) && self.var_5f1acb83e9ba9cf9 == gettime() && isDefined(self.var_576b4263e3a6d501) && self.var_576b4263e3a6d501 == params.objweapon && params.objweapon.basename == "sat_ww_raygun_mp") {
    return;
  }

  self.var_5f1acb83e9ba9cf9 = gettime();
  self.var_576b4263e3a6d501 = params.objweapon;

  if(ammo > 0) {
    if(params.objweapon.isbolt) {
      wait params.objweapon.firetime;
    }

    self function_b6cee937ad0428d1(params.objweapon, var_b5890ee726834495 * -1);
    newammo = self getweaponammoclip(params.objweapon);

    if(newammo == 0 && self getweaponammostock(params.objweapon) == 0 && weapon::iskillstreakweapon(params.objweapon)) {
      streakinfo = self.var_f1883f6e151e0ab;

      if(isDefined(streakinfo)) {
        streakinfo notify(params.objweapon.basename + "_killstreak_ammo_used_all");
      } else {
        killstreaks::removekillstreak(1);
      }
    }

    return;
  }

  if(weapon::iskillstreakweapon(params.objweapon)) {
    currentstockammo = self getweaponammostock(params.objweapon);
    newstockammo = int(max(currentstockammo - var_b5890ee726834495, 0));
    self setweaponammostock(params.objweapon, newstockammo);

    if(newstockammo == 0) {
      streakinfo = self.var_f1883f6e151e0ab;

      if(isDefined(streakinfo)) {
        streakinfo notify(params.objweapon.basename + "_killstreak_ammo_used_all");
        return;
      }

      killstreaks::removekillstreak(1);
      return;
    }
  }

  currentstockammo = self getweaponammostock(params.objweapon);
  newstockammo = int(max(currentstockammo - var_b5890ee726834495, 0));
  self setweaponammostock(params.objweapon, newstockammo);
}

function function_df9d58cae704cd17(overrideparams) {
  level.var_d387a7914df3c24a.var_43c8defc5fca8698 = 1;
  level.var_bf82e408b7a0e3c3 = 1;

  foreach(player in level.players) {
    player setclientomnvar("ui_laststand_visibility", 0);
  }
}

function function_8f7e749dccbefae7() {
  level.var_d387a7914df3c24a.var_43c8defc5fca8698 = 0;
  level.var_bf82e408b7a0e3c3 = 0;
}

function function_e1d968c3f032574c(overrideparams) {
  level.var_d387a7914df3c24a.var_d6f68a024fbc3ffe = 1;
  level thread function_65ff184155f1ecf0(overrideparams);
  level callback::add(#"player_spawned", &function_803026e2ae6eabee);
}

function function_892be82006b57abc() {
  level callback::remove(#"player_spawned", &function_803026e2ae6eabee);
  level.var_d387a7914df3c24a.var_d6f68a024fbc3ffe = 0;
}

function function_803026e2ae6eabee(params) {
  self.var_a953a1f4189ee0a = 1;
  wait 5;
  self.var_a953a1f4189ee0a = 0;
}

function function_65ff184155f1ecf0(overrideparams) {
  level endon(#"game_ended");
  wait overrideparams.var_d8738ec9cef3fcdb;

  while(level.var_d387a7914df3c24a.var_d6f68a024fbc3ffe) {
    foreach(player in level.players) {
      if(isDefined(player.var_2e9e9cd9d57e1f85) && isalive(player) && !player.var_a953a1f4189ee0a && player val::get("allow_movement")) {
        if(distance2dsquared(player.origin, player.var_2e9e9cd9d57e1f85) < overrideparams.spawnradius * overrideparams.spawnradius) {
          level thread function_dd66afea8a124c1e(overrideparams, player.origin);
        }
      }

      player.var_2e9e9cd9d57e1f85 = player.origin;
    }

    wait overrideparams.var_d8738ec9cef3fcdb - 5;
    level.var_d387a7914df3c24a.var_1a48398584f5df1 = 1;
    thread function_c34de3b091f47c3a(overrideparams);
    wait 5;
    level.var_d387a7914df3c24a.var_1a48398584f5df1 = undefined;
  }
}

function function_c34de3b091f47c3a(overrideparams) {
  level endon(#"game_ended");

  while(level.var_d387a7914df3c24a.var_1a48398584f5df1) {
    foreach(player in level.players) {
      if(isDefined(player.var_2e9e9cd9d57e1f85) && isalive(player) && !player.var_a953a1f4189ee0a && player val::get("allow_movement")) {
        if(distance2dsquared(player.origin, player.var_2e9e9cd9d57e1f85) < overrideparams.spawnradius * overrideparams.spawnradius) {
          if(!player.var_2d739e230bcaf0f4) {
            player.var_2d739e230bcaf0f4 = 1;
            player utility::function_7c10ea82c1e305b8("electric_fields_fov_fx", "on");
            playFXOnTag(level._effect[#"hash_52d0619ac30eb8c7"], player, "tag_origin");
          }

          continue;
        }

        var_2c80bfceb5ead04c = player.var_2d739e230bcaf0f4 ? "off_audio" : "off";
        player utility::function_7c10ea82c1e305b8("electric_fields_fov_fx", var_2c80bfceb5ead04c);
        player.var_2d739e230bcaf0f4 = undefined;
        stopFXOnTag(level._effect[#"hash_52d0619ac30eb8c7"], player, "tag_origin");
      }
    }

    waitframe();
  }

  foreach(player in level.players) {
    var_2c80bfceb5ead04c = player.var_2d739e230bcaf0f4 ? "off_audio" : "off";
    player utility::function_7c10ea82c1e305b8("electric_fields_fov_fx", var_2c80bfceb5ead04c);
    player.var_2d739e230bcaf0f4 = undefined;
    stopFXOnTag(level._effect[#"hash_52d0619ac30eb8c7"], player, "tag_origin");
  }
}

function function_dd66afea8a124c1e(overrideparams, position) {
  electric_field = spawnscriptable(%"zm_sat_hornet_relic_electricity", position);
  players = getplayersinradius(position, overrideparams.damageradius);

  foreach(player in players) {
    if(!player::isreallyalive(player) || player.var_a953a1f4189ee0a || !function_e6f2f9cf54d19f8(position, player) || player.var_d1c4c78b9fb7d153 || !player val::get("allow_movement")) {
      continue;
    }

    player dodamage(overrideparams.var_1fc0ceac8cf654c8, player.origin, player, undefined, "MOD_ELEMENTAL_ELEC");
  }

  electric_field thread function_30eb8d4661272fd6(overrideparams, position);
  utility::waittill_notify_or_timeout("cancel_all_electric_fields", overrideparams.var_66691c6b8ccdeb7b);

  if(electric_field) {
    electric_field setscriptablepartstate("explosion", "delete");
    wait 1;
    electric_field freescriptable();
  }
}

function function_30eb8d4661272fd6(overrideparams, position) {
  level endon(#"game_ended");
  wait overrideparams.tickrate;

  while(isDefined(self)) {
    if(!level.var_d387a7914df3c24a.var_d6f68a024fbc3ffe) {
      return;
    }

    players = getplayersinradius(position, overrideparams.damageradius);

    foreach(player in players) {
      if(!player::isreallyalive(player) || player.var_a953a1f4189ee0a || !function_e6f2f9cf54d19f8(position, player) || player.var_d1c4c78b9fb7d153 || !player val::get("allow_movement")) {
        continue;
      }

      player dodamage(overrideparams.var_934c3232f51d2a7b, player.origin, player, undefined, "MOD_ELEMENTAL_ELEC");
    }

    wait overrideparams.tickrate;
  }
}

function private function_e6f2f9cf54d19f8(point, player) {
  var_78a9bbaea0e11692 = abs(point[2] - player.origin[2]);

  if(var_78a9bbaea0e11692 > 100) {
    return false;
  }

  return true;
}

function function_9e28f97faf9bc96b(overrideparams) {
  level.var_d387a7914df3c24a.var_fc36798e78798216 = 1;
  level.var_d387a7914df3c24a.var_4f8488d097859883 = overrideparams.var_786c9fa7547cf486 ?? -1.5;

  foreach(player in level.players) {
    player playerhealth::function_fd91e6d94cab77e7(#"hash_61ea4a24db3999c7", level.var_d387a7914df3c24a.var_4f8488d097859883);
  }
}

function function_145aff9b1f380adb() {
  level.var_d387a7914df3c24a.var_fc36798e78798216 = 0;

  foreach(player in level.players) {
    player playerhealth::function_c690215778ca5c25(#"hash_61ea4a24db3999c7");
  }

  level.var_d387a7914df3c24a.var_4f8488d097859883 = undefined;
}

function function_6ad7881b32deb49c(overrideparams) {
  level.var_d387a7914df3c24a.var_2dc492758425fa76 = 1;
  setomnvar("ui_show_armor_plates_crafting_bench", 0);
  common_item::function_5734400f32ca9803("armor", &function_59dcbcf15bc70812);

  foreach(player in level.players) {
    waitframe();
    player function_fc10d319e7a6226f();
  }

  foreach(instance in level.contentmanager.spawnedinstances["wallbuy"]) {
    if(isDefined(instance.var_1d6cddfc47031bff["wallbuy_spawn"])) {
      foreach(wallbuy_spawn in instance.var_1d6cddfc47031bff["wallbuy_spawn"]) {
        if(isDefined(wallbuy_spawn.var_f9b6c5834058f21c) && wallbuy_spawn.var_f9b6c5834058f21c.variant_type == "armor") {
          wallbuy_spawn.var_f9b6c5834058f21c setscriptablepartstate("wallbuy", "orange");
        }
      }
    }
  }
}

function function_452b28724478798c() {
  level.var_d387a7914df3c24a.var_2dc492758425fa76 = undefined;
  setomnvar("ui_show_armor_plates_crafting_bench", 1);
  common_item::function_134b9624f3886a06("armor", &function_59dcbcf15bc70812);

  foreach(player in level.players) {
    player setclientomnvar("ui_show_armor_global", 1);
    params = spawnStruct();
    params.player = player;
    params.activate = 1;
    player callback::callback("toggle_squad_armor", params);
    player namespace_fc7b26443aa7fd02::function_fdbe2cad6d8bb7e7(1);

    if(isDefined(player.var_ff0364688a06b38a)) {
      player armor::function_b359444c252374fc(player.var_ff0364688a06b38a);
      player.var_ff0364688a06b38a = undefined;
    }
  }
}

function function_59dcbcf15bc70812(params) {
  if(params.itembundle.subtype == "armor") {
    waittillframeend();
    common_item::function_869d7676e359a627(params.item);
  }
}

function function_ab100fd3ca706162(overrideparams) {
  var_786c9fa7547cf486 = overrideparams.var_786c9fa7547cf486 ?? 1;
  var_1f2e7fef2279c144 = [];
  var_1f2e7fef2279c144["normal"] = {};
  var_1f2e7fef2279c144["normal"].var_7df6a590dfd9d111 = overrideparams.var_1f2e7fef2279c144["normal"].var_7df6a590dfd9d111 ?? 0.1;
  var_1f2e7fef2279c144["normal"].var_2ebe82c4c0441f06 = overrideparams.var_1f2e7fef2279c144["normal"].var_2ebe82c4c0441f06 ?? {};
  var_1f2e7fef2279c144["special"] = {};
  var_1f2e7fef2279c144["special"].var_7df6a590dfd9d111 = overrideparams.var_1f2e7fef2279c144["special"].var_7df6a590dfd9d111 ?? 0.1;
  var_1f2e7fef2279c144["special"].var_2ebe82c4c0441f06 = overrideparams.var_1f2e7fef2279c144["special"].var_2ebe82c4c0441f06 ?? {};
  var_1f2e7fef2279c144["elite"] = {};
  var_1f2e7fef2279c144["elite"].var_7df6a590dfd9d111 = overrideparams.var_1f2e7fef2279c144["elite"].var_7df6a590dfd9d111 ?? 0.1;
  var_1f2e7fef2279c144["elite"].var_2ebe82c4c0441f06 = overrideparams.var_1f2e7fef2279c144["elite"].var_2ebe82c4c0441f06 ?? {};
  var_1f2e7fef2279c144["boss"] = {};
  var_1f2e7fef2279c144["boss"].var_7df6a590dfd9d111 = overrideparams.var_1f2e7fef2279c144["boss"].var_7df6a590dfd9d111 ?? 0.1;
  var_1f2e7fef2279c144["boss"].var_2ebe82c4c0441f06 = overrideparams.var_1f2e7fef2279c144["boss"].var_2ebe82c4c0441f06 ?? {};

  foreach(var_2fd005eef70c0a4f in var_1f2e7fef2279c144) {
    foreach(player_count in var_2fd005eef70c0a4f.var_2ebe82c4c0441f06) {
      if(!isDefined(player_count.var_ce220c53560d9d28)) {
        player_count.var_ce220c53560d9d28 = 2;
      }

      player_count.var_ce220c53560d9d28 *= 1000;
    }
  }

  level.var_4285e3e8f3754163 = 1;
  params = {
    #var_786c9fa7547cf486: var_786c9fa7547cf486, #var_1f2e7fef2279c144: var_1f2e7fef2279c144
  };
  level thread function_4d2215720cd62dbb(params);
}

function function_448c36b6d60d7f12() {
  level.var_4285e3e8f3754163 = 0;
  level notify(#"hash_baf33c6f0a9e1b0f");
}

function function_4d2215720cd62dbb(params) {
  self notify(#"hash_50f97be863c39f4");
  self endon(#"hash_50f97be863c39f4");
  level endon(#"game_ended");
  level endon(#"hash_baf33c6f0a9e1b0f");

  while(level.var_4285e3e8f3754163) {
    var_d3bf5c32e7a64eb1 = getaiarray(zm_utility::function_bd2c15d9f0354e97());

    foreach(enemy in var_d3bf5c32e7a64eb1) {
      if(!isDefined(level.zmModeEnemyRegen_throttle)) {
        level.zmModeEnemyRegen_throttle = throttle::throttle_initialize("zmModeEnemyRegen_throttle", 1);
      }

      level throttle::throttle_wait_in_queue(level.zmModeEnemyRegen_throttle, enemy);

      if(isalive(enemy) && enemy.health < enemy.maxhealth) {
        aicategory = enemy.aicategory ?? "normal";

        if(aicategory == "hvt") {
          aicategory = "elite";
        }

        var_bac86c13ba59e21 = int(enemy.var_d200801f77f0de0 ?? enemy.maxhealth);
        var_7e91f0fa5ca88b64 = params.var_1f2e7fef2279c144[aicategory].var_2ebe82c4c0441f06[level.players.size - 1].var_ce220c53560d9d28;

        if(isDefined(var_7e91f0fa5ca88b64) && !enemy utility::ent_flag("zm_mod_health_regen_disable") && enemy.health < var_bac86c13ba59e21 && enemy.damagetime && gettime() > enemy.damagetime + var_7e91f0fa5ca88b64) {
          var_f3f1dfc8d0f80c6b = params.var_1f2e7fef2279c144[aicategory].var_7df6a590dfd9d111;
          var_fb2f98f9e8f799fa = enemy.health;
          new_health = minint(var_bac86c13ba59e21, enemy.health + int(enemy.maxhealth * var_f3f1dfc8d0f80c6b));
          enemy.health = new_health ?? enemy.health;
          enemy callback::callback("health_regenerated", {
            #new_health: new_health, #var_fb2f98f9e8f799fa: var_fb2f98f9e8f799fa
          });

          if(enemy.aicategory == "boss") {
            level callback::callback("on_boss_progress_updated", {
              #maxhealth: enemy.maxhealth, #health: new_health
            });
          }
        }
      }
    }

    wait params.var_786c9fa7547cf486;
  }
}

function function_7001f64acd6153e9() {
  level.var_d387a7914df3c24a.var_e07d21157dd37afb = 1;
  level utility::flag_wait("arsenal_ready");

  foreach(var_c42a3ce62800d06f in level.var_52e94a468e66d601) {
    var_c42a3ce62800d06f function_813d8e8074464c87();
  }

  if(!level callback::exists(#"hash_4748a46076e129e0", &function_8fc70260b6ecd80f)) {
    level callback::add(#"hash_4748a46076e129e0", &function_8fc70260b6ecd80f);
  }
}

function function_b108419557ac69d9() {
  level.var_d387a7914df3c24a.var_e07d21157dd37afb = 0;
  level utility::flag_wait("arsenal_ready");

  foreach(var_c42a3ce62800d06f in level.var_52e94a468e66d601) {
    playFX(level._effect[#"hash_e6eca969a60a9d62"], var_c42a3ce62800d06f.var_ed56d91af64d44bc.origin);
    var_c42a3ce62800d06f utility::callsharedfunc(#"arsenal", #"hash_2be08b00c2603dbf", 1);
    var_c42a3ce62800d06f.var_ed56d91af64d44bc.interact function_e203bba36cfb19d0();
    var_c42a3ce62800d06f.var_ed56d91af64d44bc.var_8e2972e103dac544 = undefined;

    if(var_c42a3ce62800d06f.var_ed56d91af64d44bc.var_5752b5975db0ab9d) {
      var_c42a3ce62800d06f.var_ed56d91af64d44bc.var_5752b5975db0ab9d freescriptable();
    }
  }

  if(level callback::exists(#"hash_4748a46076e129e0", &function_8fc70260b6ecd80f)) {
    level callback::remove(#"hash_4748a46076e129e0", &function_8fc70260b6ecd80f);
  }
}

function function_813d8e8074464c87() {
  playFX(level._effect[#"hash_e6eca969a60a9d62"], self.var_ed56d91af64d44bc.origin);
  utility::callsharedfunc(#"arsenal", #"hash_e940160787e4d632", 1, 1);
  pos = self.var_ed56d91af64d44bc.origin + anglesToForward(self.var_ed56d91af64d44bc.angles) * 20 + (0, 0, 31);
  angles = self.var_ed56d91af64d44bc.angles - (0, 90, 10);

  if(!self.var_ed56d91af64d44bc.var_5752b5975db0ab9d) {
    self.var_ed56d91af64d44bc.var_5752b5975db0ab9d = spawnscriptable(%"sat_zm_mr_peeks_disabled", pos, angles);
    self.var_ed56d91af64d44bc.var_5752b5975db0ab9d thread function_88046eb9464afac6(self.var_ed56d91af64d44bc);
  }

  self.var_ed56d91af64d44bc.interact function_7653c765b6c7b815();
  waitframe();
  self.var_ed56d91af64d44bc setModel(%"sat_zm_weapon_machine_off_fxanim_relic");
  self.var_ed56d91af64d44bc.var_8e2972e103dac544 = 1;
}

function function_8fc70260b6ecd80f(params) {
  if(!level.var_d387a7914df3c24a.var_e07d21157dd37afb) {
    return;
  }

  wait 2;
  function_813d8e8074464c87();
}

function function_aa4686f6b37cd86d() {
  if(!isDefined(level.var_71b6079fc23545cd)) {
    level.var_71b6079fc23545cd = &function_a35b515309ed4c69;
  }

  setomnvar("ui_show_killstreaks", 0);
  function_b35451878ed8b4b9(#"killstreak");
  common_item::function_e08da1075e1758ef("killstreak", &function_3c1c8d8f71005ba5);
  level callback::add(#"hash_8e2728470d1fa87a", &function_55d3d1d98d7e61a2);
}

function function_2561eb7557877d() {
  setomnvar("ui_show_killstreaks", 1);
  function_c64c9bc5ccd7270e(#"killstreak");
  common_item::function_134b9624f3886a06("killstreak", &function_3c1c8d8f71005ba5);
  level callback::remove(#"hash_8e2728470d1fa87a", &function_55d3d1d98d7e61a2);
}

function function_3c1c8d8f71005ba5(params) {
  waittillframeend();

  if(params.item.var_e78811eec0c27aa) {
    return;
  }

  if(params.spawnoptions.spawningentity && isPlayer(params.spawnoptions.spawningentity)) {
    return;
  }

  common_item::function_869d7676e359a627(params.item);
}

function function_55d3d1d98d7e61a2(params) {
  if(common_item::function_16e8c106491eeaca(params.itembundle) == "killstreak") {
    return false;
  }

  return true;
}

function function_4dc0a87f32b2f601() {
  callback::add("on_zombie_ai_killed", &function_9bbf9ac4ac3c1174);
}

function function_7c445ae2fe3f2291() {
  callback::remove("on_zombie_ai_killed", &function_9bbf9ac4ac3c1174);
}

function function_9bbf9ac4ac3c1174(params) {
  origin = self.origin;
  angles = self.angles;
  radius = 100;

  if(!utility::function_1b9fac8cf533a8ae(origin)) {
    return;
  }

  var_3b972720a4386d64 = getplayersinradius(origin, radius);

  if(utility::cointoss()) {
    self playSound(#"evt_zm_core_powerup_nuke_soul");
  }

  damage = 80;

  foreach(player in var_3b972720a4386d64) {
    damage += player.armorhealth * 0.1;
    player dodamage(damage, origin, self, self, "MOD_EXPLOSIVE");
  }

  potential_targets = getaiarrayinradius(origin, radius);

  foreach(target in potential_targets) {
    if(!isalive(target) || target == self) {
      continue;
    }

    if(!target utility::callsharedfunc(#"zombie", #"iszombieinknockdown")) {
      target utility::callsharedfunc(#"zombie", #"knockdownzombie", origin);
    }
  }

  wait 0.2;
  corpse = self getcorpseentity();

  if(corpse && corpse getscriptablehaspart("r_mod_cr_explode")) {
    corpse utility::function_7c10ea82c1e305b8("r_mod_cr_explode", "explode_on");
    return;
  }

  var_f6277cfd2e9ec466 = spawnscriptable(%"zm_sat_mantis_cr_z_explode", origin, angles);
  wait 1;

  if(var_f6277cfd2e9ec466) {
    var_f6277cfd2e9ec466 freescriptable();
  }
}

function function_ed00d355a90289c2() {
  level utility::registersharedfunc(#"perk_machine", #"hash_41ac71b59679409c", &function_7f27bbb1d1722e67);
  level.var_3ae3959c37a85611 = 1;
  function_94ac5d6411777d04();
}

function function_b4f14329fffc472() {
  level utility::clearsharedfunc(#"perk_machine", #"hash_41ac71b59679409c");
  level.var_3ae3959c37a85611 = undefined;
  level notify(#"hash_57459154b9c4e898");
}

function function_7f27bbb1d1722e67(usable, var_bea4aa80bfa0b43b, var_4c22addfe5b4f20e, hint_data) {
  var_4c22addfe5b4f20e = zombie_perks::function_77331fd62580dd0a();

  if(currency::function_a1686337d9f29f1f(currency::function_445f3db498a93435(usable.script_notify), var_4c22addfe5b4f20e)) {
    hint_data.aux_text = undefined;
    hint_data.interactable = 1;
    hint_data.var_776a268784e089af = &"shared_hintstrings/cost_essence";
  } else {
    hint_data.aux_text = &"shared_hintstrings/not_enough_essence";
    hint_data.var_776a268784e089af = &"shared_hintstrings/cost_essence_not_enough";
    hint_data.interactable = 0;
  }

  var_5a95c6dae845f9eb = {
    #interactable: hint_data.interactable, #aux_text: hint_data.aux_text, #var_d3e5c3e8160e26e1: var_4c22addfe5b4f20e, #var_776a268784e089af: hint_data.var_776a268784e089af, #buttoncallout: hint_data.buttoncallout, #icon: "sat_ui_icon_gamemode_zm_cursed_relics", #description: &"zm_sat_r_mod/dancing_arnie_modifier", #title: &"zm_sat_r_mod/r_mod", #type: "HINT_BUTTON"};
  return var_5a95c6dae845f9eb;
}

function function_94ac5d6411777d04() {
  foreach(perk_machine in level.var_2ad433898c7f6057) {
    if(isDefined(perk_machine.var_b69810c6c14b1634.origin)) {
      var_c3f2db9cd3a10721 = 5;

      if(perk_machine.script_noteworthy == "specialty_vulture_aid") {
        var_c3f2db9cd3a10721 = 10;
      }

      forward = anglesToForward(perk_machine.var_b69810c6c14b1634.angles);
      mdl_fx = utility::spawn_model("tag_origin", perk_machine.var_b69810c6c14b1634.origin + forward * var_c3f2db9cd3a10721, perk_machine.var_b69810c6c14b1634.angles);
      playFXOnTag(level._effect["relic_perk_machines_give_random_perks"], mdl_fx, "tag_origin");
      level thread function_885f4ed7679991ee(mdl_fx);
    }
  }
}

function function_885f4ed7679991ee(var_b69810c6c14b1634) {
  level endon(#"game_ended");
  level waittill(#"hash_57459154b9c4e898");
  stopFXOnTag(level._effect["relic_perk_machines_give_random_perks"], var_b69810c6c14b1634, "tag_origin");
}

function function_bfd147495ceb5792(params) {
  level.var_d387a7914df3c24a.var_15a59900eb1cb459 = 1;

  if(!isDefined(level.var_d387a7914df3c24a.var_baa2e34a68beadf7)) {
    level.var_d387a7914df3c24a.var_baa2e34a68beadf7 = {};
  }

  if(!isDefined(level.var_d387a7914df3c24a.var_baa2e34a68beadf7.var_4ebfc84c1ca50cc8)) {
    level.var_d387a7914df3c24a.var_baa2e34a68beadf7.var_4ebfc84c1ca50cc8 = [];
  }

  callback::add("on_round_end", &function_f6753d2bfe7c179);

  if(!level.var_d387a7914df3c24a.var_baa2e34a68beadf7.var_4ad30efe2c82ab0e) {
    function_4500b47b7ef6fa87();
  }
}

function function_215f86abcc15fd02(params) {
  level.var_d387a7914df3c24a.var_15a59900eb1cb459 = 0;
  callback::remove("on_round_end", &function_f6753d2bfe7c179);
}

function function_4500b47b7ef6fa87() {
  level.var_d387a7914df3c24a.var_baa2e34a68beadf7.var_27495c51324f8423 = [];
  level.var_d387a7914df3c24a.var_baa2e34a68beadf7.var_da8406a264206513 = [];
  level.var_d387a7914df3c24a.var_baa2e34a68beadf7.var_44fe80e13024a397 = [];
  level.var_d387a7914df3c24a.var_baa2e34a68beadf7.var_4ad30efe2c82ab0e = 1;

  foreach(key, var_b87c8459d148bf6a in level.var_c9c6c666b81696b6) {
    size = function_e1ed1cd5e0b119fc(var_b87c8459d148bf6a.weaponclass, key);
    var_c89d0687c013f44d = function_3fbf88d04391fe5b(size);
    var_c89d0687c013f44d[var_c89d0687c013f44d.size] = var_b87c8459d148bf6a;
  }
}

function function_e1ed1cd5e0b119fc(weapon_class, var_1e6451e203b5ece3) {
  if(var_1e6451e203b5ece3) {
    switch (var_1e6451e203b5ece3) {
      case % "sat_ar_falcon":
        return "small";
      default:
        break;
    }
  }

  switch (weapon_class) {
    case #"hash_719417cb1de832b6":
      return "small";
    case #"hash_2f2d546c2247838f":
      return "large";
    case #"hash_ba39cac9c099d4f1":
      return "large";
    case #"hash_fa41bcf6bd77c363":
      return "large";
    case #"hash_fa18d2f6bd57925a":
      return "medium";
    case #"hash_40a94c5d9e4e265b":
      return "small";
    case #"hash_900cb96c552c5e8e":
      return "small";
    case #"hash_23209741b93850b5":
      return "medium";
    case #"hash_6191aaef9f922f96":
      return "large";
    default:
      return "large";
  }
}

function function_3fbf88d04391fe5b(size) {
  switch (size) {
    case #"hash_5971965ed985a26c":
      return level.var_d387a7914df3c24a.var_baa2e34a68beadf7.var_27495c51324f8423;
    case #"hash_c71b112fe04823d6":
      return level.var_d387a7914df3c24a.var_baa2e34a68beadf7.var_da8406a264206513;
    case #"hash_4bf33d595d8f4894":
      return level.var_d387a7914df3c24a.var_baa2e34a68beadf7.var_44fe80e13024a397;
    default:
      return level.var_d387a7914df3c24a.var_baa2e34a68beadf7.var_44fe80e13024a397;
  }
}

function private function_f6753d2bfe7c179(params) {
  if(!level.var_d387a7914df3c24a.var_baa2e34a68beadf7.var_4ebfc84c1ca50cc8.size > 0) {
    level.var_d387a7914df3c24a.var_baa2e34a68beadf7.var_4ebfc84c1ca50cc8 = function_89b2528b4a999090();
  }

  foreach(var_75c96cdc966d910a in level.var_caf65b937e9cbfaf) {
    if(var_75c96cdc966d910a.var_f9b6c5834058f21c.var_8f971982b0ee9b70) {
      continue;
    }

    var_443e47488170b20b = var_75c96cdc966d910a.var_f9b6c5834058f21c function_4a5ae3337908b874();

    if(var_443e47488170b20b && !isDefined(var_75c96cdc966d910a.var_f9b6c5834058f21c.var_ba4beeeffc39ecc1)) {
      if(!var_75c96cdc966d910a.var_30d9a555b66585b9) {
        var_75c96cdc966d910a.var_30d9a555b66585b9 = var_75c96cdc966d910a.script_noteworthy;
      }

      rarity = var_75c96cdc966d910a.var_f9b6c5834058f21c.rarity;

      if(var_75c96cdc966d910a.var_f9b6c5834058f21c) {
        var_75c96cdc966d910a.var_f9b6c5834058f21c freescriptable();

        if(var_75c96cdc966d910a.var_f9b6c5834058f21c.var_5499b4433cb4a919) {
          var_75c96cdc966d910a.var_f9b6c5834058f21c.var_5499b4433cb4a919 delete();
        }
      }

      var_75c96cdc966d910a.script_noteworthy = var_443e47488170b20b;
      var_75c96cdc966d910a utility::callsharedfunc(#"wallbuy", #"hash_d188728d6e7395f5", var_75c96cdc966d910a, rarity);

      if(var_75c96cdc966d910a.var_f9b6c5834058f21c && var_75c96cdc966d910a.script_noteworthy != var_75c96cdc966d910a.var_30d9a555b66585b9) {
        function_8aee443ce950d61d(var_75c96cdc966d910a);
      }

      if(var_75c96cdc966d910a.var_f9b6c5834058f21c) {
        var_ea07512d991f1b93 = anglestoright(var_75c96cdc966d910a.var_f9b6c5834058f21c.angles);
        updir = anglestoup(var_75c96cdc966d910a.var_f9b6c5834058f21c.angles);
        playFX(utility::getfx("vfx_wallbuy_upgrade"), var_75c96cdc966d910a.var_f9b6c5834058f21c.origin, var_ea07512d991f1b93, updir);
      }
    }

    waitframe();
  }

  level callback::callback(#"hash_6e3acfc32f60c580");
}

function function_89b2528b4a999090() {
  var_dde080561642d5b6 = [];

  foreach(var_75c96cdc966d910a in level.var_caf65b937e9cbfaf) {
    if(var_75c96cdc966d910a.var_f9b6c5834058f21c.var_8f971982b0ee9b70) {
      var_dde080561642d5b6[var_75c96cdc966d910a.var_f9b6c5834058f21c.weapon] = 1;
    }
  }

  return var_dde080561642d5b6;
}

function function_4a5ae3337908b874() {
  var_652b0d2888efe041 = self.weapon;
  choices = 0;

  while(var_652b0d2888efe041 == self.weapon && choices < 20) {
    var_ddbda46e2a23d29d = level.var_c9c6c666b81696b6[self.var_1e6451e203b5ece3];
    size = function_e1ed1cd5e0b119fc(var_ddbda46e2a23d29d.weaponclass, self.var_1e6451e203b5ece3);
    var_f099280d3e9d85d7 = function_3fbf88d04391fe5b(size);
    var_f9556dbdd3af21d8 = utility::array_random(var_f099280d3e9d85d7);

    if(var_f9556dbdd3af21d8.wallbuyscriptable) {
      var_652b0d2888efe041 = var_f9556dbdd3af21d8.weapon;

      if(var_652b0d2888efe041 && level.var_d387a7914df3c24a.var_baa2e34a68beadf7.var_4ebfc84c1ca50cc8[var_652b0d2888efe041]) {
        var_652b0d2888efe041 = self.weapon;
      }
    }

    choices++;
    waitframe();
  }

  return var_652b0d2888efe041;
}

function function_8aee443ce950d61d(var_75c96cdc966d910a) {
  switch (var_75c96cdc966d910a.script_noteworthy) {
    case #"hash_22ac67dc9e7defc9":
      var_75c96cdc966d910a.var_f9b6c5834058f21c.origin += anglestoup(var_75c96cdc966d910a.var_f9b6c5834058f21c.angles) * 2;
      break;
    case #"hash_e1d28935c783b478":
      var_75c96cdc966d910a.var_f9b6c5834058f21c.origin += anglestoup(var_75c96cdc966d910a.var_f9b6c5834058f21c.angles) * 2;
      break;
    case #"hash_dd56d3e8fbf49ef0":
      var_75c96cdc966d910a.var_f9b6c5834058f21c.origin += anglestoup(var_75c96cdc966d910a.var_f9b6c5834058f21c.angles) * -1 + anglesToForward(var_75c96cdc966d910a.var_f9b6c5834058f21c.angles) * 7;
      break;
    case #"hash_4aa9cc5005d6af5f":
      var_75c96cdc966d910a.var_f9b6c5834058f21c.origin += anglesToForward(var_75c96cdc966d910a.var_f9b6c5834058f21c.angles) * 2;
      break;
    case #"hash_147fbfa420fffdf7":
      var_75c96cdc966d910a.var_f9b6c5834058f21c.origin += anglesToForward(var_75c96cdc966d910a.var_f9b6c5834058f21c.angles) * 3 + anglestoright(var_75c96cdc966d910a.var_f9b6c5834058f21c.angles) * 1;
      break;
    case #"hash_d2c7ec717bbf7d7c":
      var_75c96cdc966d910a.var_f9b6c5834058f21c.origin += anglesToForward(var_75c96cdc966d910a.var_f9b6c5834058f21c.angles) * 3;
      break;
    case #"hash_47ff7b6685837679":
      var_75c96cdc966d910a.var_f9b6c5834058f21c.origin += anglesToForward(var_75c96cdc966d910a.var_f9b6c5834058f21c.angles) * 3 + anglestoright(var_75c96cdc966d910a.var_f9b6c5834058f21c.angles) * 1;
      break;
    case #"hash_204f8d47ab7c6dde":
      var_75c96cdc966d910a.var_f9b6c5834058f21c.origin += anglesToForward(var_75c96cdc966d910a.var_f9b6c5834058f21c.angles) * 5 + anglestoup(var_75c96cdc966d910a.var_f9b6c5834058f21c.angles) * 1 + anglestoright(var_75c96cdc966d910a.var_f9b6c5834058f21c.angles) * 1;
      break;
    default:
      break;
  }
}

function function_26277abbb411956d() {
  level.var_d387a7914df3c24a.var_ec86147eb5afdfe = 1;

  if(!isDefined(level.var_d387a7914df3c24a.var_26d1ac1d9963c5ba)) {
    level.var_d387a7914df3c24a.var_26d1ac1d9963c5ba = {};
  }

  if(!isDefined(level.var_d387a7914df3c24a.var_26d1ac1d9963c5ba.var_b3c8a091451e9502)) {
    level.var_d387a7914df3c24a.var_26d1ac1d9963c5ba.var_b3c8a091451e9502 = [];
  }

  level.var_d387a7914df3c24a.var_26d1ac1d9963c5ba.var_b3c8a091451e9502[%"sat_ww_locust_fireball"] = 1;
  level.var_d387a7914df3c24a.var_26d1ac1d9963c5ba.var_b3c8a091451e9502[%"sat_ww_firefly_liquid_zm"] = 1;

  if(!isDefined(level.var_d387a7914df3c24a.var_26d1ac1d9963c5ba.var_4e4d555d3a43a778)) {
    level.var_d387a7914df3c24a.var_26d1ac1d9963c5ba.var_4e4d555d3a43a778 = [];
  }

  level.var_d387a7914df3c24a.var_26d1ac1d9963c5ba.var_4e4d555d3a43a778["settings_zombie_galileo"] = 1;
  level.var_d387a7914df3c24a.var_26d1ac1d9963c5ba.var_4e4d555d3a43a778["settings_zombie_galileo_drone"] = 1;
  level.var_d387a7914df3c24a.var_26d1ac1d9963c5ba.var_4e4d555d3a43a778["settings_zombie_wither"] = 1;
  level.var_d387a7914df3c24a.var_26d1ac1d9963c5ba.var_4e4d555d3a43a778["settings_zombie_wither_shadow"] = 1;
  level.var_d387a7914df3c24a.var_26d1ac1d9963c5ba.var_4e4d555d3a43a778["settings_zombie_wither_bomb"] = 1;
  level.var_d387a7914df3c24a.var_26d1ac1d9963c5ba.var_4e4d555d3a43a778["settings_zombie_wither_shadow_mq"] = 1;
  level.var_d387a7914df3c24a.var_26d1ac1d9963c5ba.var_4e4d555d3a43a778["settings_zombie_wither_scpq"] = 1;
  function_9c9da0455f2c2a45("only_critical_dmg", &function_309ee76ffd6083c2);

  if(!callback::exists("on_zombie_ai_spawned", &function_fd06eebce17d06ae)) {
    level callback::add("on_zombie_ai_spawned", &function_fd06eebce17d06ae);
  }

  level.var_cdca5e730e05bc39 = 1;
}

function function_c773e3123015f85d() {
  level.var_d387a7914df3c24a.var_ec86147eb5afdfe = 0;
  function_d7f9a944fe0b5fd9("only_critical_dmg");

  if(callback::exists("on_zombie_ai_spawned", &function_fd06eebce17d06ae)) {
    level callback::remove("on_zombie_ai_spawned", &function_fd06eebce17d06ae);
  }

  level.var_cdca5e730e05bc39 = 0;
  var_d3bf5c32e7a64eb1 = getaiarray(zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in var_d3bf5c32e7a64eb1) {
    if(isalive(zombie)) {
      zombie function_908a1b8613e50514();
    }
  }
}

function function_309ee76ffd6083c2(dmg_struct) {
  if(!self) {
    return dmg_struct.idamage;
  }

  if(!isent(self) || !isagent(self)) {
    return dmg_struct.idamage;
  }

  var_9059304ab4bfb2dc = dmg_struct.sweapon.basenamehash && level.var_d387a7914df3c24a.var_26d1ac1d9963c5ba.var_b3c8a091451e9502[dmg_struct.sweapon.basenamehash];
  var_5b6af4c365b20823 = dmg_struct.einflictor.targetname == "trap_attacker" || dmg_struct.eattacker.targetname == "trap_attacker";
  var_be71e2192d9829e4 = (dmg_struct.eattacker.classname == "script_vehicle" || dmg_struct.einflictor.classname == "script_vehicle" || dmg_struct.eattacker.classname == "script_origin") && !dmg_struct.einflictor.streakinfo;

  if(self.zombieaisetting && isstring(self.zombieaisetting)) {
    var_6c503b67a7142341 = level.var_d387a7914df3c24a.var_26d1ac1d9963c5ba.var_4e4d555d3a43a778[self.zombieaisetting] ?? 0;
  }

  if(!dmg_struct.biscritical && self.aicategory != "boss" && !weapon::function_3e8739d232e1b023(dmg_struct.sweapon) && !var_9059304ab4bfb2dc && !var_6c503b67a7142341 && !var_5b6af4c365b20823 && !var_be71e2192d9829e4) {
    if(dmg_struct.metabonename) {
      function_908a1b8613e50514();
      utility::callsharedfunc(#"zombie_damage", #"damagemetabone", dmg_struct);
      dmg_struct.idamage = 1;
    } else {
      dmg_struct.idamage *= 0;
      function_be4a49fcbc695364();
    }
  } else {
    function_908a1b8613e50514();
  }

  return dmg_struct.idamage;
}

function function_be4a49fcbc695364() {
  if(self.magic_bullet_shield) {
    return;
  }

  if(self.var_772c1d46c61305f8 || self.var_825b17c932865df || self.var_15598d8e493afe88 || self.ignore_enemy_count) {
    return;
  }

  if(self.zombieaisetting && isstring(self.zombieaisetting)) {
    if(level.var_d387a7914df3c24a.var_26d1ac1d9963c5ba.var_4e4d555d3a43a778[self.zombieaisetting]) {
      return;
    }
  }

  if(!self || !isent(self) || !isagent(self) || utility::ent_flag("scene_active") || val::get("death") == 0 || self.aifrozen) {
    return;
  }

  if(isalive(self) && !self.var_698cf8d8d4a8cbb9 && self.aicategory != "boss") {
    val::set("relic_damage_shield", "ignore_blackhole_bomb", 1);
    val::set("relic_damage_shield", "shadow_rift_lethal_tele_immune", 1);
    val::set("relic_damage_shield", "ignore_instakill_powerup", 1);
  }
}

function function_908a1b8613e50514() {
  if(self) {
    val::reset("relic_damage_shield", "ignore_blackhole_bomb");
    val::reset("relic_damage_shield", "shadow_rift_lethal_tele_immune");
    val::reset("relic_damage_shield", "ignore_instakill_powerup");
  }
}

function private function_fd06eebce17d06ae(params) {
  function_be4a49fcbc695364();
}

function function_9c9da0455f2c2a45(ref, func) {
  if(!utility::issharedfuncdefined(#"zombie", #"hash_890056d50c508463")) {
    level utility::registersharedfunc(#"zombie", #"hash_890056d50c508463", &function_48ba8880f1d3aff4);
  }

  if(!isDefined(level.var_d387a7914df3c24a.var_83a9c9e74a7ba60d)) {
    level.var_d387a7914df3c24a.var_83a9c9e74a7ba60d = [];
  }

  level.var_d387a7914df3c24a.var_83a9c9e74a7ba60d[ref] = func;
}

function function_d7f9a944fe0b5fd9(ref) {
  level.var_d387a7914df3c24a.var_83a9c9e74a7ba60d[ref] = undefined;

  if(!level.var_d387a7914df3c24a.var_83a9c9e74a7ba60d.size) {
    level utility::clearsharedfunc(#"zombie", #"hash_890056d50c508463");
  }
}

function function_48ba8880f1d3aff4(dmg_struct) {
  if(isDefined(self) && level.var_d387a7914df3c24a.var_83a9c9e74a7ba60d.size) {
    foreach(func in level.var_d387a7914df3c24a.var_83a9c9e74a7ba60d) {
      if(isDefined(func)) {
        dmg_struct.idamage = self[[func]](dmg_struct);
      }
    }
  }

  return dmg_struct.idamage;
}

function private function_88046eb9464afac6(parent) {
  self notify(#"hash_b72aef52e0718b26");
  self endon(#"hash_b72aef52e0718b26");
  level endon(#"game_ended");
  parent waittill(#"death");

  if(parent.var_5752b5975db0ab9d) {
    parent.var_5752b5975db0ab9d = undefined;
  }

  if(self) {
    self freescriptable();
  }
}

function function_d165ef11386fd51f() {
  wait 2;
  devgui::function_9082edeb5db93280("<dev string:xa6>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xbc>", "<dev string:xeb>", &function_5312e80b617dd8ae);
  devgui::function_cd4e263c1f3018ae("<dev string:x10b>", "<dev string:x137>", &function_1a3142f5ef426036);
  devgui::function_cd4e263c1f3018ae("<dev string:x159>", "<dev string:x184>", &function_1a3142f5ef426036);
  devgui::function_cd4e263c1f3018ae("<dev string:x1a5>", "<dev string:x1d0>", &function_1a3142f5ef426036);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1f1>", "<dev string:x21b>", &function_d6e0fa6c60598dee);
  devgui::function_77df7fe7dd273e10();
}

function function_d6e0fa6c60598dee() {
  function_f6753d2bfe7c179();
}

function function_5312e80b617dd8ae() {
  var_d3bf5c32e7a64eb1 = getaiarray(zm_utility::function_bd2c15d9f0354e97());
  level.var_a0629ddff32e30e3 = !level.var_a0629ddff32e30e3;

  foreach(enemy in var_d3bf5c32e7a64eb1) {
    if(isalive(enemy)) {
      if(level.var_a0629ddff32e30e3) {
        enemy utility::ent_flag_set("<dev string:x239>");
        continue;
      }

      enemy utility::ent_flag_clear("<dev string:x239>");
    }
  }

  iprintlnbold("<dev string:x255>" + string(!level.var_a0629ddff32e30e3));
}

function function_1a3142f5ef426036(params) {
  var_d3bf5c32e7a64eb1 = getaiarray(zm_utility::function_bd2c15d9f0354e97());
  var_7a48d48dc457b47b = int(params[0]);
  var_7a48d48dc457b47b *= 0.01;

  foreach(enemy in var_d3bf5c32e7a64eb1) {
    if(isalive(enemy)) {
      enemy.var_d200801f77f0de0 = enemy.maxhealth * var_7a48d48dc457b47b;
    }
  }

  iprintlnbold("<dev string:x273>" + params[0] + "<dev string:x291>");
}

# /