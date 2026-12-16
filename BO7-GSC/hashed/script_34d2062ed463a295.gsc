/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_34d2062ed463a295.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\weapon;

#namespace namespace_d822d6c11ab2c658;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"ammo_regen", &init);
}

function private init() {
  utility::registersharedfunc(#"ammo_regen", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"ammo_regen", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"ammo_regen", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  level callback::add(#"on_ai_killed", &function_22cac0feee63cea0);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_d854d8558ea2da8d) {
    var_337abaf6a67108d0.var_4279d87b668cbe09 = var_337abaf6a67108d0.var_d854d8558ea2da8d * 1000;
  }
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  self.var_8b7d3bfb2d798cb2 = {
    #bundle: var_337abaf6a67108d0
  };

  if(var_337abaf6a67108d0.var_4279d87b668cbe09 && var_337abaf6a67108d0.var_dbf3a595107b74ce) {
    thread function_49180ecbce080aac(var_337abaf6a67108d0.var_4279d87b668cbe09, var_337abaf6a67108d0.var_dbf3a595107b74ce);
  }

  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self notify(#"hash_4043aef654969064");
  self.var_8b7d3bfb2d798cb2 = undefined;
}

function function_49180ecbce080aac(reloadtime, var_72a3a898934945d4) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_4043aef654969064");
  childthread function_9f00535d7f711279(reloadtime, var_72a3a898934945d4, 1);
}

function function_22cac0feee63cea0(params) {
  player = params.eattacker;

  if(!isPlayer(player)) {
    return;
  }

  bundle = player.var_8b7d3bfb2d798cb2.bundle;

  if(bundle.var_7c79879c99b973e7) {
    if(self.aicategory && (self.aicategory == "elite" || self.aicategory == "hvt" || self.aicategory == "boss")) {
      while(player attackButtonPressed()) {
        waitframe();
      }

      player function_2d4149a5d775f40c(bundle.var_7c79879c99b973e7);
    }
  }
}

function function_9f00535d7f711279(reloadtime, var_72a3a898934945d4, var_f264159b81f1629a) {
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
      function_2d4149a5d775f40c(var_72a3a898934945d4, var_f264159b81f1629a);
    }

    waitframe();
  }
}

function function_2d4149a5d775f40c(var_72a3a898934945d4, var_f264159b81f1629a) {
  weapons = self getweaponslist("primary");

  foreach(weapon in weapons) {
    function_13da73642598e825(weapon, var_72a3a898934945d4);

    if(var_f264159b81f1629a && weapon.hasalternate) {
      var_1f06de6815f47d32 = weapon getaltweapon();

      if(isDefined(var_1f06de6815f47d32) && var_1f06de6815f47d32 != weapon) {
        var_c0a84c871f4165a7 = isDefined(weapon.underbarrel) && getattachmentbasetype(weapon, weapon.underbarrel) == "selectfire";

        if(!var_c0a84c871f4165a7) {
          function_13da73642598e825(var_1f06de6815f47d32, var_72a3a898934945d4);
        }
      }
    }
  }
}

function private function_13da73642598e825(weapon, var_72a3a898934945d4) {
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