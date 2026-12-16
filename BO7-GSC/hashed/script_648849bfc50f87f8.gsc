/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_648849bfc50f87f8.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\mp\armor;

#namespace namespace_b8f5cba718e6c263;

function function_2d66dd9e5865a2ac() {
  level.var_6f8b7a2e996178a8 = &function_27f4e87b4a9b275c;
  level.var_21038aca0aba3c4a = &function_a3b392801472f91b;
  utility::registersharedfunc(#"ob_armor", #"give_armor", &function_fdbe2cad6d8bb7e7);
  utility::registersharedfunc(#"ob_armor", #"set_golden_armor", &function_cbaf336c333da402);

  if(isDefined(level.gamemodebundle.armormetadata)) {
    level.var_1e9e024bcfca2274 = getscriptbundle(level.gamemodebundle.armormetadata);
  }

  level callback::add(#"player_spawned", &function_a5a9da2252cc9087);

  level thread function_fd2aa0f5599a51f6();
}

function function_a5a9da2252cc9087(params) {
  if(self.var_dca458d5323eaa16 && isDefined(self.var_dca458d5323eaa16[#"armor_upgrade"])) {
    return;
  }

  var_cd17cbf06d9d82db = 1;

  if(level.var_1e9e024bcfca2274) {
    var_cd17cbf06d9d82db = level.var_1e9e024bcfca2274.var_794dfc5af7dde3a0;
  }

  function_fdbe2cad6d8bb7e7(var_cd17cbf06d9d82db);
}

function function_cbaf336c333da402() {
  self.var_a1faa64d8c07872e = 1;
  thread function_f43fdb9de37faade();
  armor::setarmoromnvars();
}

function function_94389b8730111067() {
  self.var_a1faa64d8c07872e = undefined;
  armor::setarmoromnvars();
}

function function_f43fdb9de37faade() {
  level endon(#"game_ended");
  self endon(#"death");
  self.var_9450940fefbe79c8 = 0;

  while(self.var_a1faa64d8c07872e) {
    if(self.var_9450940fefbe79c8 > 0) {
      self.var_9450940fefbe79c8--;
    }

    if(self.var_9450940fefbe79c8 <= 0) {
      self.var_9450940fefbe79c8 = 4;

      if(self.armorhealth < self.maxarmorhealth) {
        var_12454f0b928bc1d6 = armor::function_7cab715322b410f3();
        var_12454f0b928bc1d6 += int(self.maxarmorhealth / 3);
        armor::setarmorhealth(var_12454f0b928bc1d6);
        self playsoundevent(%"sndevent_golden_armor_restore");
      }
    }

    wait 1;
  }
}

function function_fdbe2cad6d8bb7e7(platecarrierlevel) {
  self.platecarrierlevel = platecarrierlevel;
  self setclientomnvar("ui_armor_current_level", clampint(platecarrierlevel, 0, 4));

  switch (platecarrierlevel) {
    case 0:
      self.maxarmorhealth = 0;
      armor::setarmorhealth(0);
      break;
    case 1:
      var_219886ad4a381968 = getdvarint(@ "hash_c0deae0adc8136f9", level.var_1e9e024bcfca2274.var_3839236eb9dabdc4 ?? 50);
      self.maxarmorhealth = var_219886ad4a381968;
      armor::setarmorhealth(var_219886ad4a381968);
      break;
    case 2:
      var_554023bac16105cf = getdvarint(@ "hash_37c039735cba1f8", level.var_1e9e024bcfca2274.var_ba2fc513d06dd9d5 ?? 100);
      self.maxarmorhealth = var_554023bac16105cf;
      armor::setarmorhealth(var_554023bac16105cf);
      break;
    case 3:
      var_3dc0c4e27d22d986 = getdvarint(@ "hash_8b3740e182a1c6af", level.var_1e9e024bcfca2274.var_c02aad60bddb8f16 ?? 150);
      self.maxarmorhealth = var_3dc0c4e27d22d986;
      armor::setarmorhealth(var_3dc0c4e27d22d986);
      break;
    case 4:
      var_ebc1310bae8b1d5d = getdvarint(@ "hash_ce16f951c75a8546", level.var_1e9e024bcfca2274.var_d3a037973d3c7eff ?? 200);
      self.maxarmorhealth = var_ebc1310bae8b1d5d;
      armor::setarmorhealth(var_ebc1310bae8b1d5d);
      break;
    case 5:
      var_9ae765580ae40194 = getdvarint(@ "hash_c06e198383551f05", level.var_1e9e024bcfca2274.var_e09a37658082c508 ?? 250);
      self.maxarmorhealth = var_9ae765580ae40194;
      armor::setarmorhealth(var_9ae765580ae40194);
      break;
  }
}

function function_27f4e87b4a9b275c(damage, eattacker, einflictor, smeansofdeath) {
  self.var_9450940fefbe79c8 = 4;

  if(level.var_1e9e024bcfca2274) {
    var_75f25266eb889f8e = 1;

    if(self.platecarrierlevel) {
      switch (self.platecarrierlevel) {
        case 1:
          var_75f25266eb889f8e = getdvarfloat(@ "hash_198f1abc65fbb598", level.var_1e9e024bcfca2274.var_6e36edafe33fcbbd ?? 1);
          break;
        case 2:
          var_75f25266eb889f8e = getdvarfloat(@ "hash_cc828d4fa704b049", level.var_1e9e024bcfca2274.var_e1ccf0a99db550c ?? 1);
          break;
        case 3:
          var_75f25266eb889f8e = getdvarfloat(@ "hash_f89e56b9910206b2", level.var_1e9e024bcfca2274.var_28630d21f2687b7b ?? 1);
          break;
        case 4:
          var_75f25266eb889f8e = getdvarfloat(@ "hash_6a7b29c553065b8b", level.var_1e9e024bcfca2274.var_265b6d9b6af9f4a2 ?? 1);
          break;
        case 5:
          var_75f25266eb889f8e = getdvarfloat(@ "hash_a27b1b35952b86dc", level.var_1e9e024bcfca2274.var_a61e2a6ddc443239 ?? 1);
          break;
      }
    }

    if(utility::callsharedfunc(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb", "specialty_juggernog") && utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"juggernog_thicker_plates")) {
      var_28f3ffdd7296051a = level.zombie_augments[#"juggernog_thicker_plates"].var_fcd4c396ce615ccc ?? 0;
      var_75f25266eb889f8e += var_28f3ffdd7296051a;
    }

    if(isDefined(eattacker.var_bd1805e45701eeb1)) {
      var_75f25266eb889f8e *= eattacker.var_bd1805e45701eeb1;
    }

    var_13003337d263b816 = damage * var_75f25266eb889f8e;

    if(isDefined(self.var_bba1e16138d312c8)) {
      var_13003337d263b816 = self[[self.var_bba1e16138d312c8]](damage, eattacker, smeansofdeath, var_13003337d263b816);
    }

    if(self.armorhealth && !self.var_f79429dae9c2e77) {
      return min(self.armorhealth, var_13003337d263b816);
    }

    return var_13003337d263b816;
  }

  if(isPlayer(self)) {
    return damage;
  }

  if(isDefined(self.armorhealth)) {
    return min(self.armorhealth, damage);
  }
}

function function_a3b392801472f91b(damage, eattacker, smeansofdeath) {
  if(self.var_a1faa64d8c07872e && isDefined(smeansofdeath)) {
    if(smeansofdeath == "MOD_EXPLOSIVE") {
      damage *= 0.5;
    } else if(smeansofdeath == "MOD_FIRE") {
      damage *= 0.5;
    } else if(smeansofdeath == "MOD_RADIATION") {
      damage *= 0.5;
    }
  }

  aitype = "none";

  if(isDefined(eattacker) && isDefined(eattacker.type)) {
    aitype = eattacker.type;
  }

  if(aitype == "zombie") {
    damage *= 0.5;
  }

  if(isDefined(eattacker) && isDefined(eattacker.var_a48163c16d11e1b1)) {
    damage = self[[eattacker.var_a48163c16d11e1b1]](damage, eattacker, smeansofdeath);
  }

  if(isDefined(self.var_a48163c16d11e1b1)) {
    damage = self[[self.var_a48163c16d11e1b1]](damage, eattacker, smeansofdeath);
  }

  return damage;
}

function function_fd2aa0f5599a51f6() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_cd4e263c1f3018ae("<dev string:x2e>", "<dev string:x3d>", &function_80d9b1fe8cb25921, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x4d>", "<dev string:x5c>", &function_80d9b1fe8cb25921, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x6c>", "<dev string:x7b>", &function_80d9b1fe8cb25921, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8b>", "<dev string:x9d>", &function_c015b5e2ae501c96);
  devgui::function_77df7fe7dd273e10();
}

function function_c015b5e2ae501c96() {
  foreach(player in level.players) {
    player function_cbaf336c333da402();
  }
}

function function_80d9b1fe8cb25921(params) {
  var_8700ddf7cce34e8 = int(params[0]);

  foreach(player in level.players) {
    player function_befeb58828d84c27(var_8700ddf7cce34e8);
  }
}

function function_befeb58828d84c27(platecarrierlevel) {
  self.platecarrierlevel = platecarrierlevel;
  self.maxarmorhealth = platecarrierlevel * level.var_1bfbe247e8d32b1b;
  armor::setarmorhealth(platecarrierlevel * level.var_1bfbe247e8d32b1b);
}

# /