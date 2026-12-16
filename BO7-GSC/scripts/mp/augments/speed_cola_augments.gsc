/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\augments\speed_cola_augments.gsc
*******************************************************/

#using script_762e73cd6088bff;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\weapons;

#namespace namespace_6f10280b43b03d84;

function private autoexec __init__system__() {
  system::register(#"hash_ba3c09f18edced11", undefined, &function_f606ef4b3f9d1a49, undefined);
}

function function_f606ef4b3f9d1a49() {
  if(!level.var_1dff0459b58198e9) {
    return;
  }

  level thread function_824c1553435bc546();
  callback::add("zm_perk_obtained", &function_288f120db5b6defb);
  callback::add("zm_perk_lost", &function_9e09844df6bf44c7);
  callback::add(#"reload_start", &function_a1f7e7796a33d409);
  callback::add(#"reload", &function_1e8c882f8a032a34);
  utility::registersharedfunc(#"zombie", #"hash_fc6574ba8b7263fc", &function_aefd315770e1f56d);
}

function function_824c1553435bc546() {
  waitframe();
}

function function_288f120db5b6defb(params) {
  if(isDefined(params) && params.var_ffc1674def575bfa == "specialty_speedcola") {
    if(function_b99aa77884bbe01e(#"speedcola_faster_field_upgrade") && utility::issharedfuncdefined(#"zombie", #"hash_fb5407d9c2bf5a3c")) {
      utility::callsharedfunc(#"zombie", #"hash_fb5407d9c2bf5a3c", #"speedcola_faster_field_upgrade", 1);
    }

    if(function_b99aa77884bbe01e(#"hash_6efb497e5fa473b4")) {
      perk::giveperk("specialty_fastermelee");
    }

    if(function_b99aa77884bbe01e(#"speedcola_faster_equipment")) {
      perk::giveperk("specialty_fastoffhand");
    }

    if(function_b99aa77884bbe01e(#"speedcola_faster_switch")) {
      perk::giveperk("specialty_quickswap");
    }

    if(function_b99aa77884bbe01e(#"speedcola_classic_formula")) {
      perk::giveperk("specialty_zombies_fastreload_augment");
    }

    if(function_b99aa77884bbe01e(#"speedcola_phantom_reload")) {
      thread function_7c65e01d1a67aca0();
    }
  }
}

function function_9e09844df6bf44c7(params) {
  if(isDefined(params) && params.var_ffc1674def575bfa == "specialty_speedcola") {
    if(function_b99aa77884bbe01e(#"speedcola_faster_field_upgrade") && utility::issharedfuncdefined(#"zombie", #"hash_fb5407d9c2bf5a3c")) {
      utility::callsharedfunc(#"zombie", #"hash_fb5407d9c2bf5a3c", #"speedcola_faster_field_upgrade", 0);
    }

    if(function_b99aa77884bbe01e(#"hash_6efb497e5fa473b4") && isDefined(self.perks["specialty_fastermelee"])) {
      perk::removeperk("specialty_fastermelee");
    }

    if(function_b99aa77884bbe01e(#"speedcola_faster_equipment") && isDefined(self.perks["specialty_fastoffhand"])) {
      perk::removeperk("specialty_fastoffhand");
    }

    if(function_b99aa77884bbe01e(#"speedcola_faster_switch") && isDefined(self.perks["specialty_quickswap"])) {
      perk::removeperk("specialty_quickswap");
    }

    if(function_b99aa77884bbe01e(#"speedcola_classic_formula") && isDefined(self.perks["specialty_zombies_fastreload_augment"])) {
      perk::removeperk("specialty_zombies_fastreload_augment");
    }

    if(function_b99aa77884bbe01e(#"speedcola_phantom_reload")) {
      self notify(#"hash_b2cead66f5db30bc");
    }
  }
}

function function_7c65e01d1a67aca0() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_b2cead66f5db30bc");
  reloadtime = level.zombie_augments[#"speedcola_phantom_reload"].var_6dd8f1ed5ab593d9 ?? 5;
  var_72a3a898934945d4 = level.zombie_augments[#"speedcola_phantom_reload"].var_d67ec85b1b003bd1 ?? 0.25;
  childthread function_b9fc48cc6db17de6(reloadtime, var_72a3a898934945d4);
}

function function_b9fc48cc6db17de6(reloadtime, var_72a3a898934945d4, var_f264159b81f1629a) {
  reloadtime *= 1000;
  lasttimefired = gettime();

  while(true) {
    if(self attackButtonPressed()) {
      lasttimefired = gettime();
    }

    if(self isdualwielding() && self adsButtonPressed()) {
      lasttimefired = gettime();
    }

    if(gettime() - lasttimefired > reloadtime) {
      lasttimefired = gettime();
      function_c5426f3a36bbfd25(var_72a3a898934945d4, var_f264159b81f1629a);
    }

    waitframe();
  }
}

function function_c5426f3a36bbfd25(var_72a3a898934945d4, var_f264159b81f1629a) {
  weapons = self getweaponslist("primary");

  foreach(weapon in weapons) {
    function_da858510ecd707de(weapon, var_72a3a898934945d4);

    if(var_f264159b81f1629a && weapon.hasalternate) {
      var_1f06de6815f47d32 = weapon getaltweapon();

      if(isDefined(var_1f06de6815f47d32) && var_1f06de6815f47d32 != weapon) {
        var_c0a84c871f4165a7 = isDefined(weapon.underbarrel) && getattachmentbasetype(weapon, weapon.underbarrel) == "selectfire";

        if(!var_c0a84c871f4165a7) {
          function_da858510ecd707de(var_1f06de6815f47d32, var_72a3a898934945d4);
        }
      }
    }
  }

  callback::callback("phantom_augment_reload_completed");
}

function private function_da858510ecd707de(weapon, var_72a3a898934945d4) {
  var_f40d3888c3a0cd44 = weaponmaxammo(weapon);
  var_b11feea92c35d08e = weaponclipsize(weapon);
  var_83e55048826dcd05 = self getweaponammoclip(weapon);
  var_7a98ae64be9c0943 = self getweaponammostock(weapon);
  var_c0a5cbc70e59f5b0 = var_b11feea92c35d08e - var_83e55048826dcd05;
  var_7f0694a51f7a6d5b = 0;
  var_2a587142370a296d = 0;
  var_f6aaaf9cb98b9f27 = function_fbb6adbc1a89658a(weapon);
  var_5a0f63045da23715 = issubstr(weapon.magazine, "beltfed");
  var_4b84689143748612 = weapon.reloaddisabled;

  if(var_5a0f63045da23715 || var_f6aaaf9cb98b9f27 || var_4b84689143748612) {
    return;
  }

  if(weapon.isdualwield) {
    var_7f0694a51f7a6d5b = self getweaponammoclip(weapon, "left");
    var_9cc2ddc87f2b8ff8 = var_b11feea92c35d08e - var_7f0694a51f7a6d5b;
  }

  if(!weapon.ismelee && !weapon::iskillstreakweapon(weapon) && !weapon::iswonderweapon(weapon) && var_f40d3888c3a0cd44 > 0 && var_b11feea92c35d08e > 0 && var_7a98ae64be9c0943 > 0 && (var_c0a5cbc70e59f5b0 > 0 || var_9cc2ddc87f2b8ff8 > 0)) {
    if(var_c0a5cbc70e59f5b0 > 0) {
      var_2a587142370a296d = int(var_b11feea92c35d08e * var_72a3a898934945d4);
      var_2a587142370a296d = int(max(1, var_2a587142370a296d));
      var_2a587142370a296d = int(clamp(var_2a587142370a296d, 0, var_7a98ae64be9c0943));
      var_2a587142370a296d = int(clamp(var_2a587142370a296d, 0, var_c0a5cbc70e59f5b0));
    }

    if(var_2a587142370a296d > 0 && var_7a98ae64be9c0943 >= var_2a587142370a296d && var_c0a5cbc70e59f5b0 > 0) {
      var_83e55048826dcd05 += var_2a587142370a296d;
      var_83e55048826dcd05 = int(clamp(var_83e55048826dcd05, 0, var_b11feea92c35d08e));

      if(weapon.isdualwield) {
        self setweaponammoclip(weapon, var_83e55048826dcd05, "right");
      } else {
        self setweaponammoclip(weapon, var_83e55048826dcd05);
      }

      var_7a98ae64be9c0943 -= var_2a587142370a296d;
      var_7a98ae64be9c0943 = int(clamp(var_7a98ae64be9c0943, 0, var_f40d3888c3a0cd44));
      self setweaponammostock(weapon, var_7a98ae64be9c0943);

      if(self.currentweapon == weapon) {
        self playlocalsound(#"hash_46be05cdfd26f72f");
      }
    }

    if(weapon.isdualwield && var_9cc2ddc87f2b8ff8 > 0) {
      var_7a98ae64be9c0943 = self getweaponammostock(weapon);
      var_2a587142370a296d = 0;
      var_2a587142370a296d = int(var_b11feea92c35d08e * var_72a3a898934945d4);
      var_2a587142370a296d = int(max(1, var_2a587142370a296d));
      var_2a587142370a296d = int(clamp(var_2a587142370a296d, 0, var_7a98ae64be9c0943));
      var_2a587142370a296d = int(clamp(var_2a587142370a296d, 0, var_b11feea92c35d08e - var_7f0694a51f7a6d5b));

      if(var_2a587142370a296d > 0 && var_7a98ae64be9c0943 >= var_2a587142370a296d) {
        var_7f0694a51f7a6d5b += var_2a587142370a296d;
        var_7f0694a51f7a6d5b = int(clamp(var_7f0694a51f7a6d5b, 0, var_b11feea92c35d08e));
        self setweaponammoclip(weapon, var_7f0694a51f7a6d5b, "left");
        var_7a98ae64be9c0943 -= var_2a587142370a296d;
        var_7a98ae64be9c0943 = int(clamp(var_7a98ae64be9c0943, 0, var_f40d3888c3a0cd44));
        self setweaponammostock(weapon, var_7a98ae64be9c0943);

        if(self.currentweapon == weapon) {
          self playlocalsound(#"hash_46be05cdfd26f72f");
        }
      }
    }
  }
}

function function_b99aa77884bbe01e(augmentname) {
  return utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", augmentname);
}

function function_aefd315770e1f56d() {
  if(utility::callsharedfunc(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb", "specialty_speedcola")) {
    if(function_b99aa77884bbe01e(#"speedcola_faster_magicbox")) {
      return (level.zombie_augments[#"speedcola_faster_magicbox"].var_bde7a60ea80c1509 ?? 2.5);
    }
  }

  return false;
}

function private function_1e8c882f8a032a34(sparams) {
  if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_speedcola", #"speedcola_stock_reload")) {
    percent_chance = level.zombie_augments[#"speedcola_stock_reload"].var_fba3fc255cbdb457 ?? 0.05;
    percent_chance *= 100;
    var_430536335bcd8f37 = self.currentweapon.var_d430fa20348983c7;

    if(utility::percent_chance(percent_chance)) {
      if(self.var_8fa219f0881979bb > 0) {
        current_weapon = self getcurrentweapon();
        var_5d0c831b13e279b6 = self getweaponammostock(current_weapon);
        var_48a8f7224c85ab09 = (var_430536335bcd8f37 == 1 ? self.var_c81bca6e0b28262b : self.var_8fa219f0881979bb) + var_5d0c831b13e279b6;
        self setweaponammostock(current_weapon, var_48a8f7224c85ab09);
        self.var_8fa219f0881979bb = undefined;
        self.var_c81bca6e0b28262b = undefined;
      }
    }
  }
}

function private function_a1f7e7796a33d409(sparams) {
  current_weapon = self getcurrentweapon();
  var_8d3454d1b5219ce = self getweaponammoclip(current_weapon);
  var_5d0c831b13e279b6 = self getweaponammostock(current_weapon);
  max_clip_ammo = weaponclipsize(current_weapon);

  if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_speedcola", #"speedcola_sprint_reload")) {
    cooldown = level.zombie_augments[#"speedcola_sprint_reload"].var_ee136d1d2c744233 ?? 2;
    cooldown *= 1000;

    if(!isDefined(self.var_43d7d76f7f46b696)) {
      self.var_43d7d76f7f46b696 = gettime();
    } else if(gettime() - self.var_43d7d76f7f46b696 < cooldown) {
      return;
    }

    var_6efd5534736498c4 = int(max_clip_ammo * (level.zombie_augments[#"speedcola_sprint_reload"].var_ee136d1d2c744233 ?? 0.5));
    var_96a5c0bba5d8043a = 0;
    var_384b796f6e20d3d3 = 0;

    if(var_8d3454d1b5219ce > var_6efd5534736498c4) {
      var_96a5c0bba5d8043a = 1;
    }

    if(var_8d3454d1b5219ce == 0) {
      var_384b796f6e20d3d3 = 1;
    }

    self.var_43d7d76f7f46b696 = gettime();
    thread function_441fa81aae1a1bc2(var_384b796f6e20d3d3, var_96a5c0bba5d8043a);
  }

  if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_speedcola", #"speedcola_stock_reload")) {
    var_eef48e40c12aee37 = max_clip_ammo - var_8d3454d1b5219ce;
    self.var_8fa219f0881979bb = var_eef48e40c12aee37;
    self.var_c81bca6e0b28262b = 1;
  }
}

function private function_441fa81aae1a1bc2(var_f11c40b29b82134a, var_23dea841cc76aae4) {
  self notify(#"hash_47e1257e02667f7b");
  self endon(#"hash_47e1257e02667f7b");
  self endon(#"disconnect");
  duration = level.zombie_augments[#"speedcola_sprint_reload"].var_1a8162620afb7b00 ?? 2;

  if(var_23dea841cc76aae4) {
    speed_boost = level.zombie_augments[#"speedcola_sprint_reload"].var_b8227b1c11658ada ?? 0.05;
    weapons::addextramovespeed("speed_cola_reload_speed_boost", speed_boost);
  } else if(var_f11c40b29b82134a) {
    speed_boost = level.zombie_augments[#"speedcola_sprint_reload"].var_c8f8991bb51ebcad ?? 0.1;
    weapons::addextramovespeed("speed_cola_reload_speed_boost", speed_boost);
  } else {
    speed_boost = level.zombie_augments[#"speedcola_sprint_reload"].var_c10e3756fe064f5e ?? 0.075;
    weapons::addextramovespeed("speed_cola_reload_speed_boost", speed_boost);
  }

  weapons::updatemovespeedscale();
  self playlocalsound(#"hash_75136e8ed4ddce9c");
  wait duration;
  weapons::removeextramovespeed("speed_cola_reload_speed_boost");
  weapons::updatemovespeedscale();
}