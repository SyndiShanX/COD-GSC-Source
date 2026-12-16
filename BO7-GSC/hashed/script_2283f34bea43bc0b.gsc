/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2283f34bea43bc0b.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\status_effects\effect_stun.gsc;
#using scripts\mp\common\field_upgrades\field_upgrades.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\scene;
#using scripts\common\status_effects\status_effects;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\weapon;
#using scripts\mp\supers;
#using scripts\mp\weapons;

#namespace namespace_e2eea0062c966e8;

function private autoexec __init__system__() {
  system::register(#"tesla_storm", undefined, undefined, &init);
}

function init() {
  superbundle = field_upgrades::function_1fcc83f10e7752e5("super_tesla_storm");

  if(!isDefined(superbundle)) {
    return;
  }

  utility::flag_wait("supers_initialized");
  supers_mp::function_48aaa60b2ce7b8a1("super_tesla_storm", &function_34dc6a25d7a8e9c8, &function_6100053b5557cec9, &function_73760eb883f50135, &function_e9c27953eed7ee25, undefined, &function_34dc6a25d7a8e9c8);
  level.var_377c3d56a45e854 = throttle::throttle_initialize("super_tesla_storm", 2);
  level.var_c3d239c2efd63ff7 = throttle::throttle_initialize("super_tesla_storm_fx", 2);
  level.var_3a81d152f4877935 = [];

  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::add_devgui_command("<dev string:x3a>", "<dev string:x4b>");
  devgui::add_devgui_command("<dev string:x78>", "<dev string:x8c>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xbc>", "<dev string:xe2>", &function_ad609938665ca4ed, 1);
  devgui::function_77df7fe7dd273e10();

  var_76c668e06c492e0e = field_upgrades::function_5f728868b18ef0c0("super_tesla_storm", "teslaStormBeamPlayerfx");
  var_5390747646e198c7 = field_upgrades::function_5f728868b18ef0c0("super_tesla_storm", "teslaStormBeamAIfx");
  var_ed2eb14ffdbc906a = "vfx_t10_gameplay_zm_weapons_fld_tesla_storm_transformer";
  level._effect["vfx_lightning_zaps_impact"] = loadfxasset("vfx_iw9_gameplay_mp_lightning_zaps_impact");
  level._effect["vfx_t10_gameplay_zm_weapons_fld_tesla_discharge_lrg"] = loadfxasset("vfx_t10_gameplay_zm_weapons_fld_tesla_discharge_lrg");
  level._effect["vfx_t10_gameplay_zm_weapons_fld_tesla_discharge_sml"] = loadfxasset("vfx_t10_gameplay_zm_weapons_fld_tesla_discharge_sml");
  level._effect["tesla_storm_transformer_beam_effect"] = loadfxasset(var_76c668e06c492e0e ?? "");
  level._effect["tesla_storm_beam_effect"] = loadfxasset(var_ed2eb14ffdbc906a ?? "");
  level._effect["tesla_storm_beam_ai_effect"] = loadfxasset(var_5390747646e198c7 ?? "");
  scene::function_85b13b837056bc8b(&function_5ce0c8311baaf4cf);
  callback::add(#"on_ai_killed", &on_ai_killed);
  callback::add("on_zombie_ai_damaged", &on_zombie_ai_damaged);
  level callback::add(#"on_ai_killed_medal", &on_killed_medal);
}

function function_5ce0c8311baaf4cf() {
  foreach(player in level.players) {
    if(player utility::ent_flag("tesla_storm_active")) {
      player function_e9c27953eed7ee25();
    }
  }
}

function function_ad609938665ca4ed() {
  var_2de1fe381d698b42 = field_upgrades::function_5f728868b18ef0c0("<dev string:xf5>", "<dev string:x107>");
  var_d4fa9139ecab1c77 = field_upgrades::function_5f728868b18ef0c0("<dev string:xf5>", "<dev string:x11a>");

  while(true) {
    foreach(player in level.players) {
      if(player utility::ent_flag("<dev string:x131>")) {
        cylinder(player.origin, player.origin + (0, 0, 72), var_2de1fe381d698b42, (1, 0, 0));
        continue;
      }

      if(player utility::ent_flag("<dev string:x149>")) {
        cylinder(player.origin, player.origin + (0, 0, 72), var_2de1fe381d698b42, (1, 0, 0));
        cylinder(player.origin, player.origin + (0, 0, 72), var_d4fa9139ecab1c77, (0.5, 0, 1));
        printtoscreen2d(325, 250, "<dev string:x15c>" + var_2de1fe381d698b42, (1, 0, 0), 2);
        printtoscreen2d(325, 300, "<dev string:x16e>" + var_d4fa9139ecab1c77, (0.5, 0, 1), 2);
      }
    }

    waitframe();
  }
}

function private on_ai_killed(params) {
  function_897c8e24333decf2();
}

function private on_zombie_ai_damaged(params) {
  var_7ff96371a5eec1d6 = utility::ent_flag("tesla_storm_stunned") && isDefined(params.smeansofdeath) && params.smeansofdeath == "MOD_ELEMENTAL_ELEC";
  var_5c180785fdf6718d = self.aicategory == "normal";
  var_c013b9fd4b229ba = isDefined(self.var_73500be68a365094) && isDefined(self.var_cb7646dfc8fffd78);

  if(var_7ff96371a5eec1d6 && var_5c180785fdf6718d && var_c013b9fd4b229ba && self.health <= self.maxhealth * 0.3 && utility::percent_chance(50)) {
    if(!self[[self.var_cb7646dfc8fffd78]]()) {
      var_d3a7378bba1af55d = params.idamage >= self.health;

      if(self getscriptablehaspart("shocked_tesla_storm") && self getscriptableparthasstate("shocked_tesla_storm", "shocked_tesla_storm_on_headless")) {
        self[[self.var_73500be68a365094]](var_d3a7378bba1af55d);
        utility::function_7c10ea82c1e305b8("shocked_tesla_storm", "shocked_tesla_storm_on_headless");
      }
    }
  }
}

function function_34dc6a25d7a8e9c8() {
  self.var_7ee973cc7beb1efd = spawnStruct();

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"tesla_storm_shockwave")) {
    self.var_7ee973cc7beb1efd.var_bda7399d359ed608 = 1;
    self.var_7ee973cc7beb1efd.var_5e7092fc3cea6b02 = level.zombie_augments[#"tesla_storm_shockwave"].var_f55808b20689ceed ?? 0;
    self.var_7ee973cc7beb1efd.var_1e90ae590e7ff6db = level.zombie_augments[#"tesla_storm_shockwave"].var_4105f7ea07a3753 ?? 0;
    self.var_7ee973cc7beb1efd.var_8462b27e86e8915b = level.zombie_augments[#"tesla_storm_shockwave"].var_3a2dd1d9c6028120 ?? 0;
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"tesla_storm_transformer")) {
    self.var_7ee973cc7beb1efd.var_6ea29562a1ffc3c = 1;
    self.var_7ee973cc7beb1efd.var_b5761bcd6f64d987 = level.zombie_augments[#"tesla_storm_transformer"].var_799d30554ecc85dc ?? 0;
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"tesla_storm_static_discharge")) {
    self.var_7ee973cc7beb1efd.var_1b3672853c42fd1e = 1;
    self.var_7ee973cc7beb1efd.var_615525944a8838d = level.zombie_augments[#"tesla_storm_static_discharge"].var_f76c81a25f2b810d ?? 0;
    self.var_7ee973cc7beb1efd.var_347617c49c609f72 = level.zombie_augments[#"tesla_storm_static_discharge"].var_25cd470db6e39cf2 ?? 0;
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"tesla_storm_sat_major")) {
    self.var_7ee973cc7beb1efd.var_a6abe6cdc0277866 = 1;
    self.var_7ee973cc7beb1efd.var_aa46c8341dee8121 = level.zombie_augments[#"tesla_storm_sat_major"].var_7312454913ba7ff4 ?? 0;
    self.var_7ee973cc7beb1efd.var_52f022f24f2e187a = level.zombie_augments[#"tesla_storm_sat_major"].var_3123a11ab7115ef3 ?? 0;
    self.var_7ee973cc7beb1efd.var_3bdb0616f1328d17 = level.zombie_augments[#"tesla_storm_sat_major"].var_2b9bd75cedc40246 ?? 0;
    self.var_7ee973cc7beb1efd.var_dfc6c988f90c7559 = level.zombie_augments[#"tesla_storm_sat_major"].var_6adafe9729878294 ?? 0;
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"tesla_storm_lithium_charged")) {
    base_duration = field_upgrades::function_5f728868b18ef0c0("super_tesla_storm", #"usetime");

    if(!isDefined(base_duration)) {
      base_duration = 8;
    }

    self.var_87e9b1896b9a4e5f = base_duration;
    var_68ed3aee0ade8b7 = level.zombie_augments[#"tesla_storm_lithium_charged"].var_c53f24f17d00b7ea ?? 0;
    self.super.staticdata.usetime = var_68ed3aee0ade8b7;
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"tesla_storm_power_grid")) {
    self.var_7ee973cc7beb1efd.var_3283cabe1196d3d7 = 1;
    self.var_7ee973cc7beb1efd.var_77956ba5a7db39db = level.zombie_augments[#"tesla_storm_power_grid"].var_4b01a7b997199781 ?? 0;
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"tesla_storm_overclocked")) {
    self.var_7ee973cc7beb1efd.var_6b84ad1d4e304e76 = 1;
    self.var_7ee973cc7beb1efd.var_5732f5f52149fefb = level.zombie_augments[#"tesla_storm_overclocked"].var_2c74a7faae010dd ?? 0;

    if(!callback::exists(#"player_disconnect", &on_player_disconnect)) {
      callback::add(#"player_disconnect", &on_player_disconnect);
    }
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"tesla_storm_sat_minor")) {
    self.var_7ee973cc7beb1efd.var_13d45b86bab9721a = 1;
    self.var_7ee973cc7beb1efd.var_8c247db3614fd51d = level.zombie_augments[#"tesla_storm_sat_minor"].var_f4758e09f6411810 ?? 0;
  }
}

function function_6100053b5557cec9() {
  if(isDefined(self.var_87e9b1896b9a4e5f)) {
    self.super.staticdata.usetime = self.var_87e9b1896b9a4e5f;
  }
}

function function_73760eb883f50135() {
  if(isDefined(level.var_926e98bf69477553["super_tesla_storm"])) {
    var_dcae78063e4d175e = level.var_926e98bf69477553["super_tesla_storm"].offhandweapon;
    deploysuccess = field_upgrades::function_82a172dd661bf010(var_dcae78063e4d175e, "super_tesla_storm");

    if(deploysuccess) {
      currentweapon = self getcurrentweapon();

      if(!currentweapon.isdualwield) {
        self setscriptablepartstate("wand_fx", "wand_on_ts", 0);
      }

      var_2de1fe381d698b42 = field_upgrades::function_5f728868b18ef0c0("super_tesla_storm", "teslaStormAIRadius");
      var_d4fa9139ecab1c77 = field_upgrades::function_5f728868b18ef0c0("super_tesla_storm", "teslaStormPlayerRadius");

      if(self.var_7ee973cc7beb1efd.var_13d45b86bab9721a) {
        var_2de1fe381d698b42 += self.var_7ee973cc7beb1efd.var_8c247db3614fd51d;
        var_d4fa9139ecab1c77 += self.var_7ee973cc7beb1efd.var_8c247db3614fd51d;
      }

      if(self.var_7ee973cc7beb1efd.var_3283cabe1196d3d7) {
        var_d4fa9139ecab1c77 += self.var_7ee973cc7beb1efd.var_77956ba5a7db39db;
      }

      self.var_ac8c5e84398cc693 = undefined;
      thread tesla_storm_active(var_d4fa9139ecab1c77, var_2de1fe381d698b42);
      return true;
    }
  }

  return false;
}

function function_e9c27953eed7ee25(fromdeath, attacker) {
  self notify(#"hash_bf9ea5d8176ff2ec");
  utility::ent_flag_clear("field_upgrade_in_use");
  utility::ent_flag_clear("tesla_storm_active");

  if(self.var_206c897757c58dd5 && utility::issharedfuncdefined(#"sound", #"hash_4892dcefc1105c7c", 0)) {
    utility::callsharedfunc(#"sound", #"hash_4892dcefc1105c7c", self, #"bc_super_tesla_storm_success");
  }

  self.var_206c897757c58dd5 = undefined;

  if(isDefined(self.var_1b0400935f2ae9b9)) {
    self.var_1b0400935f2ae9b9 delete();
  }

  callback::callback("field_upgrade_ended", {
    #ref: "super_tesla_storm"});
  return false;
}

function tesla_storm_active(var_b2b2afc739ddae96, var_1c6776d551872381) {
  self endon(#"disconnect");
  utility::ent_flag_init("field_upgrade_in_use");
  utility::ent_flag_set("field_upgrade_in_use");
  utility::ent_flag_init("tesla_storm_active");
  utility::ent_flag_set("tesla_storm_active");
  var_dc58879cfee40e71 = field_upgrades::function_5f728868b18ef0c0("super_tesla_storm", #"usetime");

  if(!isDefined(var_dc58879cfee40e71)) {
    var_dc58879cfee40e71 = 10;
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"tesla_storm_lithium_charged")) {
    var_68ed3aee0ade8b7 = level.zombie_augments[#"tesla_storm_lithium_charged"].var_c53f24f17d00b7ea ?? 0;
    var_dc58879cfee40e71 = var_68ed3aee0ade8b7;
  }

  if(!isDefined(self.var_ac8c5e84398cc693)) {
    self.var_ac8c5e84398cc693 = [];
  }

  thread function_aa77f557a77da3a1(var_dc58879cfee40e71);
  function_883e691dadb72d6b(self);
  function_7c39fe1ecf7b7456();

  if(self.var_7ee973cc7beb1efd.var_bda7399d359ed608) {
    var_28189dd8169c317 = self.var_7ee973cc7beb1efd.var_1e90ae590e7ff6db;

    if(self.var_7ee973cc7beb1efd.var_13d45b86bab9721a) {
      var_28189dd8169c317 += self.var_7ee973cc7beb1efd.var_8c247db3614fd51d;
    }

    function_7422a784a53d4374(var_b2b2afc739ddae96, var_28189dd8169c317);
  }

  if(self.var_7ee973cc7beb1efd.var_1b3672853c42fd1e) {
    var_347617c49c609f72 = self.var_7ee973cc7beb1efd.var_347617c49c609f72;

    if(self.var_7ee973cc7beb1efd.var_13d45b86bab9721a) {
      var_347617c49c609f72 += self.var_7ee973cc7beb1efd.var_8c247db3614fd51d;
    }

    function_d1dbd3d81a25cb70(var_b2b2afc739ddae96, var_347617c49c609f72);
  }

  var_c185682469cabff = 0;

  while(function_8dcdbb255eafe874() && var_dc58879cfee40e71 > 0) {
    if(self.var_7ee973cc7beb1efd.var_a6abe6cdc0277866) {
      if(var_c185682469cabff < 0) {
        thread function_a6abe6cdc0277866(self.var_7ee973cc7beb1efd.var_aa46c8341dee8121, self.var_7ee973cc7beb1efd.var_52f022f24f2e187a, self.var_7ee973cc7beb1efd.var_3bdb0616f1328d17, self.var_7ee973cc7beb1efd.var_dfc6c988f90c7559);
        var_c185682469cabff = self.var_7ee973cc7beb1efd.var_aa46c8341dee8121;
      }
    }

    foreach(player in level.players) {
      if(player == self || player utility::ent_flag("tesla_storm_active") || player function_e01a317e6ec73518(self)) {
        if(self.var_7ee973cc7beb1efd.var_6b84ad1d4e304e76) {
          player weapons::function_4512b7715789e4cf("tesla_storm_overclock" + self.name, self.var_7ee973cc7beb1efd.var_5732f5f52149fefb);
          player weapons::updatemovespeedscale();
        }

        continue;
      } else if(self.var_7ee973cc7beb1efd.var_6b84ad1d4e304e76) {
        if(isDefined(player.var_e5996377e9a13e32["tesla_storm_overclock" + self.name])) {
          player weapons::function_986fc44dada307f4("tesla_storm_overclock" + self.name);
          player weapons::updatemovespeedscale();
        }
      }

      if(function_a524a765688a4888(player, var_b2b2afc739ddae96)) {
        thread function_20c1edd1cb24f851(player, var_b2b2afc739ddae96, var_1c6776d551872381);
      }
    }

    function_ece2621ea9b3db0e(var_1c6776d551872381, var_b2b2afc739ddae96);
    var_dc58879cfee40e71 -= level.framedurationseconds;

    if(self.var_7ee973cc7beb1efd.var_a6abe6cdc0277866) {
      var_c185682469cabff -= level.framedurationseconds;
    }

    waitframe();
  }

  if(isDefined(self)) {
    if(self.var_7ee973cc7beb1efd.var_6b84ad1d4e304e76) {
      foreach(player in level.players) {
        if(isDefined(player.var_e5996377e9a13e32["tesla_storm_overclock" + self.name])) {
          player weapons::function_986fc44dada307f4("tesla_storm_overclock" + self.name);
          player weapons::updatemovespeedscale();
        }
      }
    }

    function_df8ee9d2ee1061b8(self);
    thread function_46de587c02000485();
    function_7c39fe1ecf7b7456();
    utility::ent_flag_clear("field_upgrade_in_use");
    utility::ent_flag_clear("tesla_storm_active");
  }
}

function function_7c39fe1ecf7b7456() {
  if(isDefined(self.var_e73a5cef3fb6622e)) {
    foreach(enemy in self.var_e73a5cef3fb6622e) {
      if(isDefined(enemy)) {
        enemy utility::ent_flag_clear("tesla_storm_scored");
      }
    }
  }

  self.var_e73a5cef3fb6622e = [];
}

function function_7422a784a53d4374(var_b2b2afc739ddae96, var_1c6776d551872381) {
  function_883e691dadb72d6b(self);

  foreach(player in level.players) {
    if(player == self || function_a524a765688a4888(player, var_b2b2afc739ddae96)) {
      if(self.var_7ee973cc7beb1efd.var_bda7399d359ed608) {
        player setscriptablepartstate("tesla_storm_shockwave_fx", "super_fx_on", 0);
      }

      var_6f5c0bece5deb66e = getaiarrayinradius(self.origin, var_b2b2afc739ddae96);

      foreach(ai in var_6f5c0bece5deb66e) {
        if(function_d5c66989d9bc521b(ai, self, var_1c6776d551872381, var_b2b2afc739ddae96)) {
          if(self.var_7ee973cc7beb1efd.var_bda7399d359ed608) {
            if(isalive(ai)) {
              ai thread tesla_storm_shockwave(player, self);
            }
          }
        }
      }
    }
  }
}

function function_a6abe6cdc0277866(rate, damage, stun, radius) {
  var_a661bb5d5024ddce = radius;

  if(self.var_7ee973cc7beb1efd.var_13d45b86bab9721a) {
    var_a661bb5d5024ddce += radius + self.var_7ee973cc7beb1efd.var_8c247db3614fd51d;
  }

  var_6f5c0bece5deb66e = getaiarrayinradius(self.origin, var_a661bb5d5024ddce);

  if(utility::issharedfuncdefined(#"zm", #"hash_275603844e04e7ac")) {
    var_6f5c0bece5deb66e = level[[utility::getsharedfunc(#"zm", #"hash_275603844e04e7ac")]](var_6f5c0bece5deb66e, self);
  }

  for(i = 0; i < var_6f5c0bece5deb66e.size; i++) {
    target = var_6f5c0bece5deb66e[i];

    if(!isDefined(target.maxhealth) || target.team == self.team || !isalive(target) || !target val::get("damage")) {
      var_6f5c0bece5deb66e[i] = undefined;
    }
  }

  var_6f5c0bece5deb66e = function_5713d46873b29625(var_6f5c0bece5deb66e);

  if(var_6f5c0bece5deb66e.size > 0) {
    random_index = randomint(var_6f5c0bece5deb66e.size);
    var_e2a5cd54d676ac62 = var_6f5c0bece5deb66e[random_index];
  } else {
    return;
  }

  var_9ca789262f14c98a = var_e2a5cd54d676ac62.maxhealth * damage;
  var_bf00a2291382fa93 = 0;
  var_772501ce9a0c24da = stun;

  if(isDefined(var_e2a5cd54d676ac62.aicategory)) {
    switch (var_e2a5cd54d676ac62.aicategory) {
      case #"hash_7b0e2f2ed84f34":
      case #"hash_84fcf5e68d7230b2":
      case #"hash_8c089e813083e510":
        var_bf00a2291382fa93 = 1;
        break;
      case #"hash_4e47eb6c32f5b165":
      case #"hash_7e8a002ed096276c":
        var_bf00a2291382fa93 = 0;
        break;
    }
  }

  if(isDefined(var_9ca789262f14c98a) && isalive(self)) {
    if(var_9ca789262f14c98a > 0) {
      throttle::throttle_wait_in_queue(level.var_377c3d56a45e854, var_e2a5cd54d676ac62);

      if(var_bf00a2291382fa93) {
        var_e2a5cd54d676ac62 namespace_f4f7019540228268::stun("tesla_storm_shockwave", var_772501ce9a0c24da, self, undefined, undefined, "electrical");
      }
    }

    var_cbdae55c9179a65b = var_e2a5cd54d676ac62 gettagorigin("j_spine4", 1);

    if(!isDefined(var_cbdae55c9179a65b)) {
      var_cbdae55c9179a65b = var_e2a5cd54d676ac62.origin;
    }

    playFX(utility::getfx("vfx_t10_gameplay_zm_weapons_fld_tesla_discharge_lrg"), var_cbdae55c9179a65b);
    var_2b20041d194615d0 = var_e2a5cd54d676ac62.unittype == "soldier";
    sweapon = "none";

    if(isDefined(level.weaponmetadata[%"tesla_storm"])) {
      if(!isDefined(level.weaponmetadata[%"tesla_storm"].weaponobj)) {
        sweapon = makeweapon(level.weaponmetadata[%"tesla_storm"].weapon);
        level.weaponmetadata[%"tesla_storm"].weaponobj = sweapon;
      } else {
        sweapon = level.weaponmetadata[%"tesla_storm"].weaponobj;
      }
    }

    if(var_2b20041d194615d0) {
      var_d0bfd70dfec99a64 = 0.2;
      firstshock = gettime() > var_e2a5cd54d676ac62._blackboard.var_ba9517cfc0287af8 + utility::function_4b74c15943231980(1);
      var_e2a5cd54d676ac62._blackboard.var_ba9517cfc0287af8 = gettime();

      if(var_e2a5cd54d676ac62 asmhaspainstate(var_e2a5cd54d676ac62.asmname) && firstshock) {
        var_e2a5cd54d676ac62 asmevalpaintransition(var_e2a5cd54d676ac62.asmname);
      }

      if(isDefined(var_e2a5cd54d676ac62.subclass) && issubstr(var_e2a5cd54d676ac62.subclass, "warlord")) {
        var_9ca789262f14c98a = var_e2a5cd54d676ac62.maxhealth * level.superglobals.staticsuperdata["super_tesla_storm"].var_a48ec689214c0418;
      }

      var_9ca789262f14c98a = int(var_9ca789262f14c98a / 5);
    }

    var_e2a5cd54d676ac62 notify(#"hash_caa2c33b65c6d096");
    thread function_442656c21256a350(var_9ca789262f14c98a, var_e2a5cd54d676ac62, sweapon, var_772501ce9a0c24da);
    params = {
      #sweapon: sweapon, #eattacker: self, #damage: var_9ca789262f14c98a
    };
    var_e2a5cd54d676ac62 callback::callback("on_tesla_storm_stunned", params);

    if(!arraycontains(self.var_ac8c5e84398cc693, var_e2a5cd54d676ac62)) {
      self.var_ac8c5e84398cc693[self.var_ac8c5e84398cc693.size] = var_e2a5cd54d676ac62;
      callback::callback("field_upgrade_stats_track", {
        #stats: "electrocutions", #ref: "super_tesla_storm", #player: self
      });
    }

    if(var_9ca789262f14c98a > 0) {
      if(var_2b20041d194615d0) {
        var_e2a5cd54d676ac62 utility::function_7c10ea82c1e305b8("shockStickVfx", "vfx_start");
        var_e2a5cd54d676ac62.ishaywire = 1;
      } else if(isDefined(var_e2a5cd54d676ac62.var_cb7646dfc8fffd78) && var_e2a5cd54d676ac62[[var_e2a5cd54d676ac62.var_cb7646dfc8fffd78]]()) {
        var_e2a5cd54d676ac62 utility::function_7c10ea82c1e305b8("shocked_tesla_storm", "shocked_tesla_storm_on_headless");
      } else {
        var_e2a5cd54d676ac62 utility::function_7c10ea82c1e305b8("shocked_tesla_storm", "shocked_tesla_storm_on");
      }

      wait var_772501ce9a0c24da;

      while(status_effects::function_fa35fc2723e956eb("stun", "tesla_storm") || status_effects::function_fa35fc2723e956eb("stun", "tesla_storm_shockwave")) {
        waitframe();
      }

      if(var_2b20041d194615d0) {
        var_e2a5cd54d676ac62 utility::function_7c10ea82c1e305b8("shockStickVfx", "off");
        var_e2a5cd54d676ac62.ishaywire = undefined;
        return;
      }

      var_e2a5cd54d676ac62 utility::function_7c10ea82c1e305b8("shocked_tesla_storm", "shocked_tesla_storm_off");
    }
  }
}

function function_442656c21256a350(var_9ca789262f14c98a, var_e2a5cd54d676ac62, sweapon, duration) {
  self endon(#"death_or_disconnect");
  var_e2a5cd54d676ac62 endon(#"hash_caa2c33b65c6d096");
  var_2ca1cd018ecc2b85 = duration;
  var_fba2acdd44267d9f = playfxontagsbetweenclients(utility::getfx("tesla_storm_beam_ai_effect"), self, "j_spineupper", var_e2a5cd54d676ac62, var_e2a5cd54d676ac62 function_84cd4281491e586f());

  while(isalive(var_e2a5cd54d676ac62) && isDefined(var_e2a5cd54d676ac62.maxhealth) && duration > 0) {
    var_e2a5cd54d676ac62 dodamage(var_9ca789262f14c98a / var_2ca1cd018ecc2b85, var_e2a5cd54d676ac62 gettagorigin(var_e2a5cd54d676ac62 function_84cd4281491e586f()), self, self, "MOD_ELEMENTAL_ELEC", sweapon, "torso_upper", undefined, 1073807360);
    duration -= 1;
    wait 1;

    if(isDefined(var_fba2acdd44267d9f)) {
      var_fba2acdd44267d9f delete();
    }

    waitframe();
  }
}

function function_d1dbd3d81a25cb70(var_b2b2afc739ddae96, var_1c6776d551872381) {
  function_883e691dadb72d6b(self);
  self.var_b96c1e543806339c = 0;

  foreach(player in level.players) {
    if(player == self || function_a524a765688a4888(player, var_b2b2afc739ddae96)) {
      if(self.var_7ee973cc7beb1efd.var_1b3672853c42fd1e) {
        player setscriptablepartstate("tesla_storm_static_discharge_fx", "super_fx_on", 0);
      }

      var_6f5c0bece5deb66e = getaiarrayinradius(self.origin, var_1c6776d551872381);

      foreach(ai in var_6f5c0bece5deb66e) {
        if(function_d5c66989d9bc521b(ai, self, var_1c6776d551872381, var_b2b2afc739ddae96)) {
          if(self.var_7ee973cc7beb1efd.var_1b3672853c42fd1e) {
            if(isalive(ai)) {
              ai thread function_5e21230897cb8a59(player, self);
            }
          }
        }
      }
    }
  }
}

function tesla_storm_shockwave(var_bf9f263a78d8b28d, var_9fc4694b94febbc3) {
  self endon(#"death");

  if(!isDefined(var_bf9f263a78d8b28d.var_ac8c5e84398cc693)) {
    var_bf9f263a78d8b28d.var_ac8c5e84398cc693 = [];
  }

  if(arraycontains(var_bf9f263a78d8b28d.var_ac8c5e84398cc693, self)) {
    return;
  }

  var_882cdadff5226264 = self.maxhealth * var_9fc4694b94febbc3.var_7ee973cc7beb1efd.var_8462b27e86e8915b;
  var_bf00a2291382fa93 = 0;
  var_d0bfd70dfec99a64 = var_9fc4694b94febbc3.var_7ee973cc7beb1efd.var_5e7092fc3cea6b02;

  if(isDefined(self.aicategory)) {
    switch (self.aicategory) {
      case #"hash_7b0e2f2ed84f34":
      case #"hash_84fcf5e68d7230b2":
      case #"hash_8c089e813083e510":
        var_bf00a2291382fa93 = 1;
        break;
      case #"hash_4e47eb6c32f5b165":
      case #"hash_7e8a002ed096276c":
        var_bf00a2291382fa93 = 0;
        break;
    }
  }

  if(isDefined(var_882cdadff5226264) && isalive(var_bf9f263a78d8b28d)) {
    if(var_882cdadff5226264 > 0) {
      throttle::throttle_wait_in_queue(level.var_377c3d56a45e854, self);

      if(var_bf00a2291382fa93) {
        namespace_f4f7019540228268::stun("tesla_storm_shockwave", var_d0bfd70dfec99a64 + 0.15, var_bf9f263a78d8b28d, undefined, undefined, "electrical");
      }
    }

    var_2b20041d194615d0 = self.unittype == "soldier";
    sweapon = "none";

    if(isDefined(level.weaponmetadata[%"tesla_storm"])) {
      if(!isDefined(level.weaponmetadata[%"tesla_storm"].weaponobj)) {
        sweapon = makeweapon(level.weaponmetadata[%"tesla_storm"].weapon);
        level.weaponmetadata[%"tesla_storm"].weaponobj = sweapon;
      } else {
        sweapon = level.weaponmetadata[%"tesla_storm"].weaponobj;
      }
    }

    if(var_2b20041d194615d0) {
      var_d0bfd70dfec99a64 = 0.2;
      firstshock = gettime() > self._blackboard.var_ba9517cfc0287af8 + utility::function_4b74c15943231980(1);
      self._blackboard.var_ba9517cfc0287af8 = gettime();

      if(self asmhaspainstate(self.asmname) && firstshock) {
        self asmevalpaintransition(self.asmname);
      }

      if(isDefined(self.subclass) && issubstr(self.subclass, "warlord")) {
        var_882cdadff5226264 = self.maxhealth * level.superglobals.staticsuperdata["super_tesla_storm"].var_a48ec689214c0418;
      }

      var_882cdadff5226264 = int(var_882cdadff5226264 / 5);
    }

    self dodamage(var_882cdadff5226264, self gettagorigin(function_84cd4281491e586f()), var_bf9f263a78d8b28d, var_bf9f263a78d8b28d, "MOD_ELEMENTAL_ELEC", sweapon, "torso_upper", undefined, 65536);
    params = {
      #sweapon: sweapon, #eattacker: var_bf9f263a78d8b28d, #damage: var_882cdadff5226264
    };
    callback::callback("on_tesla_storm_stunned", params);

    if(!arraycontains(var_bf9f263a78d8b28d.var_ac8c5e84398cc693, self)) {
      var_bf9f263a78d8b28d.var_ac8c5e84398cc693[var_bf9f263a78d8b28d.var_ac8c5e84398cc693.size] = self;
      var_bf9f263a78d8b28d callback::callback("field_upgrade_stats_track", {
        #stats: "electrocutions", #ref: "super_tesla_storm", #player: var_bf9f263a78d8b28d
      });
    }

    if(var_882cdadff5226264 > 0) {
      if(var_2b20041d194615d0) {
        utility::function_7c10ea82c1e305b8("shockStickVfx", "vfx_start");
        self.ishaywire = 1;
      } else if(isDefined(self.var_cb7646dfc8fffd78) && self[[self.var_cb7646dfc8fffd78]]()) {
        utility::function_7c10ea82c1e305b8("shocked_tesla_storm", "shocked_tesla_storm_on_headless");
      } else {
        utility::function_7c10ea82c1e305b8("shocked_tesla_storm", "shocked_tesla_storm_on");
      }

      wait var_d0bfd70dfec99a64;

      while(status_effects::function_fa35fc2723e956eb("stun", "tesla_storm") || status_effects::function_fa35fc2723e956eb("stun", "tesla_storm_shockwave")) {
        waitframe();
      }

      if(var_2b20041d194615d0) {
        utility::function_7c10ea82c1e305b8("shockStickVfx", "off");
        self.ishaywire = undefined;
        return;
      }

      utility::function_7c10ea82c1e305b8("shocked_tesla_storm", "shocked_tesla_storm_off");
    }
  }
}

function function_5e21230897cb8a59(var_bf9f263a78d8b28d, var_9fc4694b94febbc3) {
  self endon(#"death");

  if(val::get("damageshield")) {
    return;
  }

  var_882cdadff5226264 = self.maxhealth * var_9fc4694b94febbc3.var_7ee973cc7beb1efd.var_615525944a8838d;

  if(self.aicategory == "normal" || self.aicategory == "special") {
    if(isDefined(var_882cdadff5226264) && isalive(var_bf9f263a78d8b28d)) {
      if(var_882cdadff5226264 > 0) {
        throttle::throttle_wait_in_queue(level.var_377c3d56a45e854, self);
      }

      sweapon = "none";

      if(isDefined(level.weaponmetadata[%"tesla_storm"])) {
        if(!isDefined(level.weaponmetadata[%"tesla_storm"].weaponobj)) {
          sweapon = makeweapon(level.weaponmetadata[%"tesla_storm"].weapon);
          level.weaponmetadata[%"tesla_storm"].weaponobj = sweapon;
        } else {
          sweapon = level.weaponmetadata[%"tesla_storm"].weaponobj;
        }
      }

      var_cbdae55c9179a65b = self gettagorigin("j_spine4", 1);

      if(!isDefined(var_cbdae55c9179a65b)) {
        var_cbdae55c9179a65b = self.origin;
      }

      if(var_9fc4694b94febbc3.var_b96c1e543806339c < 10) {
        playFX(utility::getfx("vfx_t10_gameplay_zm_weapons_fld_tesla_discharge_lrg"), var_cbdae55c9179a65b);
      } else {
        playFX(utility::getfx("vfx_t10_gameplay_zm_weapons_fld_tesla_discharge_sml"), var_cbdae55c9179a65b);
      }

      var_9fc4694b94febbc3.var_b96c1e543806339c += 1;

      if(self.aicategory == "normal") {
        var_9fc4694b94febbc3 namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"hash_875e6f1389657771");
      } else if(self.aicategory == "special") {
        var_9fc4694b94febbc3 namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"hash_e2d7136521084f15");
      }

      self kill();
    }
  }
}

function function_20c1edd1cb24f851(player, var_b2b2afc739ddae96, var_1c6776d551872381) {
  player notify(#"hash_8110d3ca12ff29a8");
  player endon(#"hash_8110d3ca12ff29a8");
  player utility::ent_flag_set("tesla_storm_buff_active");
  player thread function_1c1198a56337768d(self);
  player function_883e691dadb72d6b(self);

  while(function_a524a765688a4888(player, var_b2b2afc739ddae96)) {
    player function_ece2621ea9b3db0e(var_1c6776d551872381, var_b2b2afc739ddae96);
    waitframe();
  }

  if(isDefined(player)) {
    player function_df8ee9d2ee1061b8(self);
    player utility::ent_flag_clear("tesla_storm_buff_active");
    player thread function_29bf9c52f0f11aa1(self);
  }
}

function function_883e691dadb72d6b(var_bf9f263a78d8b28d) {
  if(!isDefined(self.var_986e73870c3f7afc)) {
    self.var_986e73870c3f7afc = [];
  }

  self.var_986e73870c3f7afc = function_5713d46873b29625(self.var_986e73870c3f7afc);
  arrayinsert(self.var_986e73870c3f7afc, var_bf9f263a78d8b28d, 0);
}

function function_df8ee9d2ee1061b8(var_bf9f263a78d8b28d) {
  if(!isDefined(self.var_986e73870c3f7afc)) {
    self.var_986e73870c3f7afc = [];
  }

  self.var_986e73870c3f7afc = function_5713d46873b29625(self.var_986e73870c3f7afc);
  self.var_986e73870c3f7afc = arrayremove(self.var_986e73870c3f7afc, var_bf9f263a78d8b28d);
}

function private function_e01a317e6ec73518(var_bf9f263a78d8b28d) {
  if(!isDefined(self.var_986e73870c3f7afc)) {
    self.var_986e73870c3f7afc = [];
  }

  self.var_986e73870c3f7afc = function_5713d46873b29625(self.var_986e73870c3f7afc);
  return arraycontains(self.var_986e73870c3f7afc, var_bf9f263a78d8b28d);
}

function function_8dcdbb255eafe874(var_a5354fb09d7b8437 = 0) {
  if(isalive(self) && !vehicle::is_in_vehicle() && !player::isinlaststand(self)) {
    if(utility::ent_flag("tesla_storm_active") || var_a5354fb09d7b8437 && utility::ent_flag("tesla_storm_buff_active")) {
      return true;
    }
  }

  return false;
}

function function_a524a765688a4888(player, var_b2b2afc739ddae96) {
  if(!(isDefined(player) && isDefined(self))) {
    return false;
  }

  if(utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
    if(!level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](self, player)) {
      return false;
    }
  }

  var_5a829bf11dc9e419 = utility::ent_flag("tesla_storm_active");
  var_ea89917cf883873e = !isalive(self) || !isalive(player);
  var_35a9572dbb569360 = vehicle::is_in_vehicle() || player vehicle::is_in_vehicle();
  var_343afccde2833150 = player::isinlaststand(self) || player player::isinlaststand(player);
  var_e503994557e9877c = self.team == player.team;
  var_f701773818298fb4 = 1;

  if(utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
    var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](self, player);
  }

  if(var_5a829bf11dc9e419 && !var_ea89917cf883873e && !var_35a9572dbb569360 && !var_343afccde2833150 && var_e503994557e9877c && var_f701773818298fb4) {
    var_daef6b450b55b705 = self gettagorigin("j_spineupper");
    var_daef68450b55b06c = player gettagorigin("j_spineupper");
    var_9c9f604f49279920 = distancesquared(var_daef6b450b55b705, var_daef68450b55b06c) < var_b2b2afc739ddae96 * var_b2b2afc739ddae96;

    if(var_9c9f604f49279920) {
      contents = trace::create_solid_ai_contents(1);

      if(trace::ray_trace_passed(var_daef6b450b55b705, var_daef68450b55b06c, player, contents)) {
        return true;
      }
    }
  }

  return false;
}

function function_d5c66989d9bc521b(ai, var_bf9f263a78d8b28d, var_1c6776d551872381, var_b2b2afc739ddae96) {
  if(!(isDefined(self) && isDefined(self))) {
    return false;
  }

  if(utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
    if(!level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](var_bf9f263a78d8b28d, ai)) {
      return false;
    }
  }

  var_b380ed1431495b0f = self.team != ai.team;
  var_5a829bf11dc9e419 = (utility::ent_flag("tesla_storm_active") || utility::ent_flag("tesla_storm_buff_active")) && !ai utility::ent_flag("tesla_storm_active") && !ai utility::ent_flag("tesla_storm_buff_active");
  var_a0ff99dded78cebc = !isalive(self) || !isalive(ai);
  var_f575c414adee9dd0 = ai.type == "zombie" || ai.unittype == "soldier" || isPlayer(ai);
  var_a54935072c78d91b = ai utility::ent_flag("tesla_storm_stunned");
  var_ef2f47f2dd543c71 = isDefined(ai.model);

  if(!var_a54935072c78d91b && var_b380ed1431495b0f && var_5a829bf11dc9e419 && !var_a0ff99dded78cebc && var_f575c414adee9dd0 && var_ef2f47f2dd543c71 && function_8dcdbb255eafe874(1)) {
    var_daef6b450b55b705 = self gettagorigin("j_spineupper");
    var_daef68450b55b06c = ai gettagorigin(ai function_84cd4281491e586f());
    var_9f170546e7280cf8 = distancesquared(var_daef6b450b55b705, var_daef68450b55b06c) <= var_1c6776d551872381 * var_1c6776d551872381;
    contents = trace::create_solid_ai_contents(1);

    if(var_9f170546e7280cf8 && trace::ray_trace_passed(var_daef6b450b55b705, var_daef68450b55b06c, ai, contents)) {
      return true;
    }
  }

  if(var_bf9f263a78d8b28d utility::ent_flag("tesla_storm_active") && !var_bf9f263a78d8b28d utility::ent_flag("tesla_storm_buff_active")) {
    var_a973697b8fe90e80 = utility::get_array_of_closest(var_bf9f263a78d8b28d.origin, level.players, undefined, undefined, var_b2b2afc739ddae96);

    foreach(var_e74385e0933179f9 in var_a973697b8fe90e80) {
      if(var_e74385e0933179f9 == var_bf9f263a78d8b28d || !var_e74385e0933179f9 utility::ent_flag("tesla_storm_buff_active")) {
        continue;
      }

      if(var_e74385e0933179f9.team != var_bf9f263a78d8b28d.team) {
        continue;
      }

      if(isalive(ai) && isDefined(ai.model) && var_b380ed1431495b0f) {
        var_cf6eb94f01e66fd6 = var_bf9f263a78d8b28d gettagorigin("j_spineupper");
        var_54ab98a98b57d4a3 = var_e74385e0933179f9 gettagorigin("j_spineupper");
        var_d49dee97adf3cbf7 = ai gettagorigin(ai function_84cd4281491e586f());

        if(math::segmentvssphere(var_cf6eb94f01e66fd6, var_54ab98a98b57d4a3, var_d49dee97adf3cbf7, 25)) {
          return true;
        }
      }
    }
  }

  return false;
}

function function_ece2621ea9b3db0e(var_1c6776d551872381, var_b2b2afc739ddae96) {
  var_6f5c0bece5deb66e = getaiarrayinradius(self.origin, var_b2b2afc739ddae96);
  var_d9ae8d38fd3d24d2 = self.team == "allies" ? "axis" : "allies";
  var_2f0e7e6815a92743 = getplayersinradius(self.origin, var_1c6776d551872381, undefined, 1, undefined, var_d9ae8d38fd3d24d2);
  var_6f5c0bece5deb66e = arraycombineunique(var_6f5c0bece5deb66e, var_2f0e7e6815a92743);

  foreach(ai in var_6f5c0bece5deb66e) {
    if(function_d5c66989d9bc521b(ai, self, var_1c6776d551872381, var_b2b2afc739ddae96)) {
      if(!ai.var_de32d8c38b2621b5) {
        ai.var_de32d8c38b2621b5 = 1;
        ai thread function_86077a23ec881842(self.var_986e73870c3f7afc[0]);
      }

      ai thread function_faaaa59af298107f(self.var_986e73870c3f7afc[0]);
      var_70cfcfba648e0e38 = utility::get_array_of_closest(ai.origin, var_6f5c0bece5deb66e, undefined, undefined, var_b2b2afc739ddae96);

      foreach(var_f47d94670350654c in var_70cfcfba648e0e38) {
        if(ai == var_f47d94670350654c || !isalive(var_f47d94670350654c)) {
          continue;
        }

        if(var_f47d94670350654c utility::ent_flag("tesla_storm_stunned")) {
          if(!isDefined(ai.var_fba2acdd44267d9f)) {
            ai function_b7b9829afdb3d47b(var_f47d94670350654c);
            break;
          }

          continue;
        }

        var_f47d94670350654c function_897c8e24333decf2();
      }
    }
  }
}

function function_faaaa59af298107f(var_bf9f263a78d8b28d) {
  self endon(#"death");

  if(!isDefined(var_bf9f263a78d8b28d.var_ac8c5e84398cc693)) {
    var_bf9f263a78d8b28d.var_ac8c5e84398cc693 = [];
  }

  var_bf00a2291382fa93 = 0;
  var_d0bfd70dfec99a64 = 1;

  if(isDefined(self.aicategory)) {
    switch (self.aicategory) {
      case #"hash_84fcf5e68d7230b2":
        var_bf00a2291382fa93 = 1;
        break;
      case #"hash_8c089e813083e510":
        var_bf00a2291382fa93 = 1;
        break;
      case #"hash_7b0e2f2ed84f34":
      case #"hash_4e47eb6c32f5b165":
      case #"hash_7e8a002ed096276c":
        var_bf00a2291382fa93 = 0;
        break;
    }
  }

  if(isalive(var_bf9f263a78d8b28d)) {
    utility::ent_flag_set("tesla_storm_stunned");
    self.tesla_storm_stunned = 1;
    throttle::throttle_wait_in_queue(level.var_377c3d56a45e854, self);

    if(!self.var_997844c38a251c4c && var_bf00a2291382fa93 && !status_effects::function_fa35fc2723e956eb("stun", "tesla_storm_shockwave")) {
      if(!utility::ent_flag("tesla_storm_scored")) {
        utility::ent_flag_set("tesla_storm_scored");

        if(!isDefined(var_bf9f263a78d8b28d.var_e73a5cef3fb6622e)) {
          var_bf9f263a78d8b28d.var_e73a5cef3fb6622e = [];
        }

        var_bf9f263a78d8b28d.var_e73a5cef3fb6622e[var_bf9f263a78d8b28d.var_e73a5cef3fb6622e.size] = self;
        namespace_f4f7019540228268::stun("tesla_storm", var_d0bfd70dfec99a64 + 0.15, var_bf9f263a78d8b28d, undefined, undefined, "electrical");
      } else {
        namespace_f4f7019540228268::stun("tesla_storm", var_d0bfd70dfec99a64 + 0.15, var_bf9f263a78d8b28d, undefined, undefined, "electrical", 1);
      }
    }

    var_2b20041d194615d0 = self.unittype == "soldier";
    sweapon = "none";

    if(isDefined(level.weaponmetadata[%"tesla_storm"])) {
      if(!isDefined(level.weaponmetadata[%"tesla_storm"].weaponobj)) {
        sweapon = makeweapon(level.weaponmetadata[%"tesla_storm"].weapon);
        level.weaponmetadata[%"tesla_storm"].weaponobj = sweapon;
      } else {
        sweapon = level.weaponmetadata[%"tesla_storm"].weaponobj;
      }
    }

    params = {
      #sweapon: sweapon, #eattacker: var_bf9f263a78d8b28d, #damage: 0
    };
    callback::callback("on_tesla_storm_stunned", params);

    if(!arraycontains(var_bf9f263a78d8b28d.var_ac8c5e84398cc693, self)) {
      var_bf9f263a78d8b28d.var_ac8c5e84398cc693[var_bf9f263a78d8b28d.var_ac8c5e84398cc693.size] = self;
      var_bf9f263a78d8b28d callback::callback("field_upgrade_stats_track", {
        #stats: "electrocutions", #ref: "super_tesla_storm", #player: var_bf9f263a78d8b28d
      });
    }

    if(self.var_997844c38a251c4c) {
      var_d0bfd70dfec99a64 = var_bf9f263a78d8b28d.var_1b0400935f2ae9b9.tableinfo.bundle.var_860545b754d7ecc0 ?? 4.5;
    } else if(var_2b20041d194615d0) {
      utility::function_7c10ea82c1e305b8("shockStickVfx", "vfx_start");
      self.ishaywire = 1;
    } else if(isDefined(self.var_cb7646dfc8fffd78) && self[[self.var_cb7646dfc8fffd78]]()) {
      utility::function_7c10ea82c1e305b8("shocked_tesla_storm", "shocked_tesla_storm_on_headless");
    } else {
      utility::function_7c10ea82c1e305b8("shocked_tesla_storm", "shocked_tesla_storm_on");
    }

    wait var_d0bfd70dfec99a64;

    while(status_effects::function_fa35fc2723e956eb("stun", "tesla_storm") || status_effects::function_fa35fc2723e956eb("stun", "tesla_storm_shockwave")) {
      waitframe();
    }

    if(var_2b20041d194615d0) {
      utility::function_7c10ea82c1e305b8("shockStickVfx", "off");
      self.ishaywire = undefined;
    } else {
      utility::function_7c10ea82c1e305b8("shocked_tesla_storm", "shocked_tesla_storm_off");
    }
  }

  utility::ent_flag_clear("tesla_storm_stunned");
  self.tesla_storm_stunned = 0;
  function_897c8e24333decf2();
}

function function_86077a23ec881842(var_bf9f263a78d8b28d) {
  self endon(#"death");

  if(!isDefined(var_bf9f263a78d8b28d.var_ac8c5e84398cc693)) {
    var_bf9f263a78d8b28d.var_ac8c5e84398cc693 = [];
  }

  if(!isDefined(level.superglobals.staticsuperdata["super_tesla_storm"].var_4ec21a5add563d6e)) {
    level.superglobals.staticsuperdata["super_tesla_storm"].var_4ec21a5add563d6e = field_upgrades::function_5f728868b18ef0c0("super_tesla_storm", "teslaStormDamagePctNormal") ?? 0;
  }

  if(!isDefined(level.superglobals.staticsuperdata["super_tesla_storm"].var_b0b12f2affd1d1f4)) {
    level.superglobals.staticsuperdata["super_tesla_storm"].var_b0b12f2affd1d1f4 = field_upgrades::function_5f728868b18ef0c0("super_tesla_storm", "teslaStormDamagePctSpecial") ?? 0;
  }

  if(!isDefined(level.superglobals.staticsuperdata["super_tesla_storm"].var_a48ec689214c0418)) {
    level.superglobals.staticsuperdata["super_tesla_storm"].var_a48ec689214c0418 = field_upgrades::function_5f728868b18ef0c0("super_tesla_storm", "teslaStormDamagePctElite") ?? 0;
  }

  if(!isDefined(level.superglobals.staticsuperdata["super_tesla_storm"].var_77cebb05189d4b30)) {
    level.superglobals.staticsuperdata["super_tesla_storm"].var_77cebb05189d4b30 = field_upgrades::function_5f728868b18ef0c0("super_tesla_storm", "teslaStormDamagePctBoss") ?? 0;
  }

  var_882cdadff5226264 = self.maxhealth * level.superglobals.staticsuperdata["super_tesla_storm"].var_4ec21a5add563d6e;
  var_d0bfd70dfec99a64 = 1;
  var_3f1faef0f22b0bb = field_upgrades::function_5f728868b18ef0c0("super_tesla_storm", "teslaStormMinDamage") ?? 0;

  if(isDefined(self.aicategory)) {
    switch (self.aicategory) {
      case #"hash_84fcf5e68d7230b2":
        var_882cdadff5226264 = self.maxhealth * level.superglobals.staticsuperdata["super_tesla_storm"].var_4ec21a5add563d6e;
        break;
      case #"hash_8c089e813083e510":
        var_882cdadff5226264 = self.maxhealth * level.superglobals.staticsuperdata["super_tesla_storm"].var_b0b12f2affd1d1f4;
        break;
      case #"hash_7b0e2f2ed84f34":
      case #"hash_4e47eb6c32f5b165":
        var_882cdadff5226264 = self.maxhealth * level.superglobals.staticsuperdata["super_tesla_storm"].var_a48ec689214c0418;
        break;
      case #"hash_7e8a002ed096276c":
        var_882cdadff5226264 = self.maxhealth * level.superglobals.staticsuperdata["super_tesla_storm"].var_77cebb05189d4b30;
        break;
    }
  }

  if(var_bf9f263a78d8b28d.var_7ee973cc7beb1efd.var_6ea29562a1ffc3c) {
    var_e33466c5ba5969a = 0;

    foreach(player in level.players) {
      if(player != var_bf9f263a78d8b28d) {
        if(player.var_986e73870c3f7afc[0] == var_bf9f263a78d8b28d) {
          var_e33466c5ba5969a++;
        }
      }
    }

    var_8476e20814696703 = var_bf9f263a78d8b28d.var_7ee973cc7beb1efd.var_b5761bcd6f64d987 * var_e33466c5ba5969a;
    var_882cdadff5226264 += var_882cdadff5226264 * var_8476e20814696703;
  }

  if(isDefined(var_882cdadff5226264) && isalive(var_bf9f263a78d8b28d)) {
    var_2b20041d194615d0 = self.unittype == "soldier";
    sweapon = "none";

    if(isDefined(level.weaponmetadata[%"tesla_storm"])) {
      if(!isDefined(level.weaponmetadata[%"tesla_storm"].weaponobj)) {
        sweapon = makeweapon(level.weaponmetadata[%"tesla_storm"].weapon);
        level.weaponmetadata[%"tesla_storm"].weaponobj = sweapon;
      } else {
        sweapon = level.weaponmetadata[%"tesla_storm"].weaponobj;
      }
    }

    if(var_2b20041d194615d0) {
      var_d0bfd70dfec99a64 = 0.2;
      firstshock = gettime() > self._blackboard.var_ba9517cfc0287af8 + utility::function_4b74c15943231980(1);
      self._blackboard.var_ba9517cfc0287af8 = gettime();

      if(self asmhaspainstate(self.asmname) && firstshock) {
        self asmevalpaintransition(self.asmname);
      }

      if(isDefined(self.subclass) && issubstr(self.subclass, "warlord")) {
        var_882cdadff5226264 = self.maxhealth * level.superglobals.staticsuperdata["super_tesla_storm"].var_a48ec689214c0418;
      }

      var_882cdadff5226264 = int(var_882cdadff5226264 / 5);
    }

    if(var_882cdadff5226264 < var_3f1faef0f22b0bb) {
      var_882cdadff5226264 = var_3f1faef0f22b0bb;
    }

    self dodamage(var_882cdadff5226264, self gettagorigin(function_84cd4281491e586f()), var_bf9f263a78d8b28d, var_bf9f263a78d8b28d, "MOD_ELEMENTAL_ELEC", sweapon, "torso_upper", undefined, 65536);
    params = {
      #sweapon: sweapon, #eattacker: var_bf9f263a78d8b28d, #damage: var_882cdadff5226264
    };
    callback::callback("on_tesla_storm_stunned", params);

    if(isPlayer(self)) {
      if(!isDefined(var_bf9f263a78d8b28d.var_1b0400935f2ae9b9)) {
        var_bf9f263a78d8b28d.var_1b0400935f2ae9b9 = utility::spawn_tag_origin(var_bf9f263a78d8b28d getcentroid(), var_bf9f263a78d8b28d.angles);
        var_bf9f263a78d8b28d.var_1b0400935f2ae9b9 linkTo(var_bf9f263a78d8b28d);
        var_bf9f263a78d8b28d.var_1b0400935f2ae9b9.owner = var_bf9f263a78d8b28d;
        var_bf9f263a78d8b28d.var_1b0400935f2ae9b9.team = var_bf9f263a78d8b28d.team;
        var_bf9f263a78d8b28d.var_1b0400935f2ae9b9.tableinfo = weapon::getequipmenttableinfo("equip_shockstick");
      }

      if(utility::callsharedfunc(#"shockstick", #"shockstick_canbehaywire", var_bf9f263a78d8b28d.var_1b0400935f2ae9b9)) {
        var_bf9f263a78d8b28d.var_1b0400935f2ae9b9 thread utility::callsharedfunc(#"shockstick", #"shockstick_applyhaywire", self, sweapon);
        self.var_997844c38a251c4c = 1;
      }
    }

    if(!arraycontains(var_bf9f263a78d8b28d.var_ac8c5e84398cc693, self)) {
      var_bf9f263a78d8b28d.var_ac8c5e84398cc693[var_bf9f263a78d8b28d.var_ac8c5e84398cc693.size] = self;
      var_bf9f263a78d8b28d callback::callback("field_upgrade_stats_track", {
        #stats: "electrocutions", #ref: "super_tesla_storm", #player: var_bf9f263a78d8b28d
      });
    }
  }

  if(self.var_997844c38a251c4c) {
    haywireduration = var_bf9f263a78d8b28d.var_1b0400935f2ae9b9.tableinfo.bundle.var_860545b754d7ecc0;
    wait haywireduration;
  } else {
    wait 1;
  }

  self.var_de32d8c38b2621b5 = undefined;

  if(self.var_997844c38a251c4c) {
    self notify(#"shockstick_interrupt");
    self.var_997844c38a251c4c = undefined;
    self.var_edb5c4a39b495853 = undefined;
  }
}

function function_84cd4281491e586f() {
  str_tag = "tag_origin";

  if(self tagexists("j_spineupper")) {
    str_tag = "j_spineupper";
  } else if(self tagexists("j_spine4")) {
    str_tag = "j_spine4";
  }

  return str_tag;
}

function function_aa77f557a77da3a1(var_dc58879cfee40e71) {
  self endon(#"death_or_disconnect");
  thread function_bfd579e9f6649634(var_dc58879cfee40e71);

  if(isDefined(self.var_7ee973cc7beb1efd.var_6ea29562a1ffc3c)) {
    utility::function_7c10ea82c1e305b8("tesla_storm_transformer_fx", "super_fx_on");
  }

  if(self.var_7ee973cc7beb1efd.var_13d45b86bab9721a) {
    self setscriptablepartstate("tesla_storm_source_fx", "super_fx_on_big", 0);
    return;
  }

  self setscriptablepartstate("tesla_storm_source_fx", "super_fx_on", 0);
}

function function_1c1198a56337768d(var_bf9f263a78d8b28d) {
  self endon(#"death_or_disconnect");

  if(var_bf9f263a78d8b28d.var_7ee973cc7beb1efd.var_13d45b86bab9721a) {
    self setscriptablepartstate("tesla_storm_teammate_fx", "super_fx_on_big", 0);
  } else {
    self setscriptablepartstate("tesla_storm_teammate_fx", "super_fx_on", 0);
  }

  function_b7b9829afdb3d47b(var_bf9f263a78d8b28d);
}

function function_bfd579e9f6649634(var_dc58879cfee40e71) {
  if(!isDefined(var_dc58879cfee40e71)) {
    return;
  }

  self endon(#"death_or_disconnect");
  self notify(#"applyfovpresentation");
  self endon(#"applyfovpresentation");
  self lerpfovbypreset("zombiedefault");
  utility::waittill_any_timeout_no_endon_death(var_dc58879cfee40e71, "super_use_finished");
  self lerpfovbypreset("default_2seconds");
}

function function_46de587c02000485() {
  self endon(#"disconnect");
  utility::function_7c10ea82c1e305b8("tesla_storm_transformer_fx", "super_fx_off");
  self setscriptablepartstate("tesla_storm_static_discharge_fx", "super_fx_off", 0);
  self setscriptablepartstate("tesla_storm_shockwave_fx", "super_fx_off", 0);
  self setscriptablepartstate("tesla_storm_source_fx", "super_fx_deactivate", 0);
}

function function_29bf9c52f0f11aa1(var_bf9f263a78d8b28d) {
  self endon(#"disconnect");
  function_897c8e24333decf2();
  self setscriptablepartstate("tesla_storm_static_discharge_fx", "super_fx_off", 0);
  self setscriptablepartstate("tesla_storm_shockwave_fx", "super_fx_off", 0);
  self setscriptablepartstate("tesla_storm_teammate_fx", "super_fx_deactivate", 0);
}

function function_b7b9829afdb3d47b(var_5ddea964f429e3cf) {
  if(!isDefined(self.var_fba2acdd44267d9f)) {
    if(isPlayer(self)) {
      if(isPlayer(var_5ddea964f429e3cf) && !var_5ddea964f429e3cf.var_7ee973cc7beb1efd.var_6ea29562a1ffc3c) {
        self.var_fba2acdd44267d9f = playfxontagsbetweenclients(utility::getfx("tesla_storm_beam_effect"), self, "j_spineupper", var_5ddea964f429e3cf, "j_spineupper");
      } else {
        utility::function_7c10ea82c1e305b8("tesla_storm_transformer_fx", "super_fx_on");
        self.var_fba2acdd44267d9f = playfxontagsbetweenclients(utility::getfx("tesla_storm_transformer_beam_effect"), self, "j_spine4", var_5ddea964f429e3cf, "j_spine4");
      }

      return;
    }

    if(isai(self) && level.var_3a81d152f4877935.size < 8) {
      self.var_fba2acdd44267d9f = playfxontagsbetweenclients(utility::getfx("tesla_storm_beam_ai_effect"), self, function_84cd4281491e586f(), var_5ddea964f429e3cf, var_5ddea964f429e3cf function_84cd4281491e586f());
      level.var_3a81d152f4877935 = function_5713d46873b29625(level.var_3a81d152f4877935);
      level.var_3a81d152f4877935[level.var_3a81d152f4877935.size] = self.var_fba2acdd44267d9f;
    }
  }
}

function function_897c8e24333decf2() {
  if(isDefined(self.var_fba2acdd44267d9f)) {
    if(isai(self)) {
      level.var_3a81d152f4877935 = arrayremove(level.var_3a81d152f4877935, self.var_fba2acdd44267d9f);
    }

    utility::function_7c10ea82c1e305b8("tesla_storm_transformer_fx", "super_fx_off");
    self.var_fba2acdd44267d9f delete();
  }
}

function private on_killed_medal(params) {
  if(params.victim namespace_f4f7019540228268::function_715dc69554c2d9ed(params.attacker, "tesla_storm") || params.victim namespace_f4f7019540228268::function_715dc69554c2d9ed(params.attacker, "tesla_storm_shockwave") || params.sweapon.basename == "tesla_storm") {
    if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
      params.attacker utility::callsharedfunc(#"medal", #"track_rapid_kill", "tesla_storm");
    }

    if(isDefined(level.weaponmetadata[%"tesla_storm"])) {
      if(!isDefined(level.weaponmetadata[%"tesla_storm"].weaponobj)) {
        sweapon = makeweapon(level.weaponmetadata[%"tesla_storm"].weapon);
        level.weaponmetadata[%"tesla_storm"].weaponobj = sweapon;
      } else {
        sweapon = level.weaponmetadata[%"tesla_storm"].weaponobj;
      }

      if(sweapon == params.sweapon) {
        params.victim.var_14d3b0ff6745363c = 1;
      }
    }

    if(isDefined(params.attacker.rapidkill_data)) {
      if(isDefined(params.attacker.rapidkill_data["tesla_storm"]) && params.attacker.rapidkill_data["tesla_storm"].rapidkill_count == 10) {
        params.attacker namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_chainlightning");
        params.attacker.var_206c897757c58dd5 = 1;
      }
    }

    if(isDefined(params.attacker)) {
      sparams = {
        #stats: "kills_while_active", #ref: "super_tesla_storm", #field_upgrade: "tesla_storm", #victim: params.victim, #player: params.attacker
      };
      params.attacker callback::callback("on_field_upgrade_kill_track", sparams);
    }
  }
}

function on_player_disconnect(params) {
  foreach(player in level.players) {
    if(self.var_7ee973cc7beb1efd.var_6b84ad1d4e304e76) {
      if(isDefined(player.var_e5996377e9a13e32["tesla_storm_overclock" + self.name])) {
        player weapons::function_986fc44dada307f4("tesla_storm_overclock" + self.name);
        player weapons::updatemovespeedscale();
      }
    }
  }
}