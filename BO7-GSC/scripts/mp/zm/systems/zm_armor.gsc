/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\zm_armor.gsc
**********************************************/

#using script_14d76aa023628152;
#using scripts\mp\zm\systems\zm_save.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\mp\health_overcharge.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\armor;

#namespace namespace_74c85f0ddf2d285f;

function private autoexec __init__system__() {
  system::register(#"zm_armor", #"armor", &function_2d66dd9e5865a2ac, undefined);
}

function function_2d66dd9e5865a2ac() {
  if(!level.allowarmor) {
    return;
  }

  level thread function_fd2aa0f5599a51f6();

  if(isDefined(level.gamemodebundle.armormetadata)) {
    level.var_1e9e024bcfca2274 = getscriptbundle(level.gamemodebundle.armormetadata);
  }

  level.var_6f8b7a2e996178a8 = &function_27f4e87b4a9b275c;
  level.var_40d8cae54a6dee6a = &function_65e672b76edb7eff;
  level.var_6b5a5711823ede8c = &function_f9c9596374488e03;
  level.var_deed8ad09d3bee37 = &function_40f5773c2719c306;
  level.var_89173a04bb110bf3 = &function_4449f43557aeb992;
  level.var_21038aca0aba3c4a = &function_6bb30347b6b8c102;
  level.armoronweaponswitchlongpress = 1;
  callback::add(#"player_connect", &function_1c077eb1ecd1777e);
  callback::add(#"player_spawned", &on_player_spawned);
  callback::add(#"player_damaged", &on_player_damaged);
  callback::add(#"armor_damaged", &function_d30ff6b3b96a2871);
  callback::add(#"hash_42a07c459e05796d", &function_5bd3b4eeec2f3204);
  callback::add(#"hash_aa7c0dbef3e86ee4", &function_8eade457e6fa438b);
  callback::add("on_armor_health_changed", &function_23bbbc9801af4c73);
  callback::add("wallbuy_armor_purchased", &function_5bd3b4eeec2f3204);
  callback::add("zm_perk_obtained", &function_7d8b4c0e9ba89d3d);
  callback::add("zm_perk_lost", &function_e3f7c1bfc2a0521);
  callback::add("toggle_squad_armor", &function_e13e43d539369157);
  utility::registersharedfunc(#"zombie", #"set_golden_armor", &function_cbaf336c333da402);
  utility::registersharedfunc(#"zombie", #"hash_6ed9310e5ce3c062", &function_94389b8730111067);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_97433ea32554977f", &function_a0013c4398cc7a8e);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_645c05fba73f3a59", &function_a4a3accaf4842d2c);
  level thread function_646977d0e3fc79c9();
}

function function_646977d0e3fc79c9() {
  waitframe();
}

function function_1c077eb1ecd1777e(params) {
  waitframe();

  if(isPlayer(self)) {
    armor::initarmor();
    armor::givestartingarmor(0, 0);
  }
}

function function_4449f43557aeb992(player) {
  var_219886ad4a381968 = level.var_1e9e024bcfca2274.var_3839236eb9dabdc4 ?? 375;
  var_554023bac16105cf = level.var_1e9e024bcfca2274.var_ba2fc513d06dd9d5 ?? 450;
  var_3dc0c4e27d22d986 = level.var_1e9e024bcfca2274.var_c02aad60bddb8f16 ?? 501;
  startingplates = level.var_1e9e024bcfca2274.var_794dfc5af7dde3a0 ?? 3;

  if(zm_save::function_fcccc3d2a616b1c7()) {
    [armor_plates, var_8700ddf7cce34e8] = player zm_save::function_c3331894f472199b();

    if(var_8700ddf7cce34e8 == 1) {
      return [var_219886ad4a381968, armor_plates];
    } else if(var_8700ddf7cce34e8 == 2) {
      return [var_554023bac16105cf, armor_plates];
    } else if(var_8700ddf7cce34e8 == 3) {
      return [var_3dc0c4e27d22d986, armor_plates];
    }
  }

  var_b11333017419250c = self.platecarrierlevel ?? 1;

  if(var_b11333017419250c == 2) {
    return [var_554023bac16105cf, startingplates];
  } else if(var_b11333017419250c == 3) {
    return [var_3dc0c4e27d22d986, startingplates];
  }

  return [var_219886ad4a381968, startingplates];
}

function on_player_spawned(params) {
  if(isfunction(level.var_6b28f0a43ed09cc)) {
    self[[level.var_6b28f0a43ed09cc]](params);
    return;
  }

  waitframe();

  if(isPlayer(self)) {
    if(zm_save::function_fcccc3d2a616b1c7()) {
      [armor_plates, var_8700ddf7cce34e8] = zm_save::function_c3331894f472199b();
      function_fdbe2cad6d8bb7e7(var_8700ddf7cce34e8);
    } else {
      function_fdbe2cad6d8bb7e7(self.platecarrierlevel ?? 1);
    }

    if(self.var_a1faa64d8c07872e) {
      if(isDefined(level.var_d387a7914df3c24a) && level.var_d387a7914df3c24a.var_2dc492758425fa76) {}

      utility::callsharedfunc(#"zombie", #"set_golden_armor");
    }
  }
}

function function_fdbe2cad6d8bb7e7(platecarrierlevel) {
  if(isDefined(level.var_d387a7914df3c24a) && level.var_d387a7914df3c24a.var_2dc492758425fa76) {
    return;
  }

  var_219886ad4a381968 = level.var_1e9e024bcfca2274.var_3839236eb9dabdc4 ?? 375;
  var_554023bac16105cf = level.var_1e9e024bcfca2274.var_ba2fc513d06dd9d5 ?? 450;
  var_3dc0c4e27d22d986 = level.var_1e9e024bcfca2274.var_c02aad60bddb8f16 ?? 501;
  self.platecarrierlevel = platecarrierlevel;
  self setclientomnvar("ui_armor_current_level", platecarrierlevel);

  if(platecarrierlevel == 1) {
    self.maxarmorhealth = var_219886ad4a381968;
    armor::setarmorhealth(var_219886ad4a381968);
    return;
  }

  if(platecarrierlevel == 2) {
    self.maxarmorhealth = var_554023bac16105cf;
    armor::setarmorhealth(var_554023bac16105cf);
    return;
  }

  if(platecarrierlevel == 3) {
    self.maxarmorhealth = var_3dc0c4e27d22d986;
    armor::setarmorhealth(var_3dc0c4e27d22d986);
  }
}

function function_40f5773c2719c306() {
  var_219886ad4a381968 = level.var_1e9e024bcfca2274.var_3839236eb9dabdc4 ?? 375;
  var_554023bac16105cf = level.var_1e9e024bcfca2274.var_ba2fc513d06dd9d5 ?? 450;
  var_3dc0c4e27d22d986 = level.var_1e9e024bcfca2274.var_c02aad60bddb8f16 ?? 501;

  switch (self.platecarrierlevel) {
    case 1:
      maxarmorhealth = var_219886ad4a381968;
    case 2:
      maxarmorhealth = var_554023bac16105cf;
      break;
    case 3:
      maxarmorhealth = var_3dc0c4e27d22d986;
    default:
      maxarmorhealth = maxarmorhealth;
      break;
  }

  return maxarmorhealth;
}

function function_d30ff6b3b96a2871(params) {
  if(int(params.damageabsorbed) == 0) {
    return;
  }

  if(isPlayer(self)) {
    var_554023bac16105cf = level.var_1e9e024bcfca2274.var_ba2fc513d06dd9d5 ?? 450;
    var_3dc0c4e27d22d986 = level.var_1e9e024bcfca2274.var_c02aad60bddb8f16 ?? 501;
    platelevel = self.platecarrierlevel ?? 1;
    var_fdb95557f8e4600c = var_3dc0c4e27d22d986 - var_3dc0c4e27d22d986 / 3;
    var_ba1b2fdf9f694c91 = 0;

    if(platelevel >= 3) {
      var_ba1b2fdf9f694c91 = var_3dc0c4e27d22d986 - 2 * var_3dc0c4e27d22d986 / 3;
    } else {
      var_ba1b2fdf9f694c91 = var_554023bac16105cf - var_554023bac16105cf / 2;
    }

    var_26b7bc3757e3050c = self.armorhealth ?? 0;
    var_76f428285796319b = 0;

    if(var_26b7bc3757e3050c <= var_fdb95557f8e4600c && self.var_94b47c4ac9cebc1b >= var_fdb95557f8e4600c) {
      var_76f428285796319b = 1;
    }

    if(var_26b7bc3757e3050c <= var_ba1b2fdf9f694c91 && self.var_94b47c4ac9cebc1b >= var_ba1b2fdf9f694c91) {
      var_76f428285796319b = 1;
    }

    if(var_76f428285796319b) {
      callback::callback("armor_pip_broken");
      function_4e9ee612b05a285e();
    }
  }
}

function function_395a8aebf2c4d078() {
  self endon(#"death_or_disconnect");
  waitframe();

  if(self getscriptableparthasstate("juggernog_reactive_armor_fx", "juggernog_reactive_armor_off")) {
    self setscriptablepartstate("juggernog_reactive_armor_fx", "juggernog_reactive_armor_off");
  }
}

function function_70b827d3d121dbe0() {
  if(!namespace_3b8461e49e1c492b::function_8747738d3cfe9a6a() && !self.var_9ef5dcd22c39f926 && utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_juggernog", #"juggernog_iron_core")) {
    self.var_9ef5dcd22c39f926 = 1;
    var_7c82299625e1ce3 = level.zombie_augments[#"juggernog_iron_core"].var_f903e697469224a4 ?? 100;
    var_86b6719f6d2df6c7 = self.maxhealth + var_7c82299625e1ce3;

    if(namespace_3b8461e49e1c492b::function_1c546d630583f860() && self.var_68e0e97561171104.var_2f19b4cc7180f14d) {
      self.var_df536b1df86d4230 = self.var_68e0e97561171104.var_2f19b4cc7180f14d;
      var_86b6719f6d2df6c7 = self.var_68e0e97561171104.var_2f19b4cc7180f14d + var_7c82299625e1ce3;
    } else {
      self.var_df536b1df86d4230 = self.maxhealth;
    }

    if(isarray(self.var_68e0e97561171104.var_26c23587d612a939) && self.var_68e0e97561171104.var_26c23587d612a939.size > 0) {
      self.maxhealth = var_86b6719f6d2df6c7;
      self.health = self.maxhealth;
      var_8550a26f601bb3cf = self.var_68e0e97561171104.var_26c23587d612a939;
      callback::callback("on_player_max_health_change", {
        #var_46b63e1fa3237394: var_86b6719f6d2df6c7
      });
      waitframe();
      waitframe();

      if(isPlayer(self) && isalive(self)) {
        foreach(index, var_1f614523f4a40c50 in var_8550a26f601bb3cf) {
          namespace_3b8461e49e1c492b::function_f6da758a8ee4c988(self, index, var_1f614523f4a40c50);
        }
      }

      return;
    }

    self.maxhealth = var_86b6719f6d2df6c7;
    self.health += var_7c82299625e1ce3;

    if(self.health > self.maxhealth) {
      self.health = self.maxhealth;
    }

    callback::callback("on_player_max_health_change", {
      #var_46b63e1fa3237394: var_86b6719f6d2df6c7
    });
  }
}

function function_4e9ee612b05a285e() {
  if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_juggernog", #"juggernog_reactive_armor")) {
    if(self getscriptableparthasstate("juggernog_reactive_armor_fx", "juggernog_reactive_armor_on")) {
      self setscriptablepartstate("juggernog_reactive_armor_fx", "juggernog_reactive_armor_on");
    }

    thread function_395a8aebf2c4d078();
    self playRumbleOnEntity("damage_light");
    self earthquakeforplayer(0.2, 1, self.origin, 100);
    range = level.zombie_augments[#"juggernog_reactive_armor"].var_6b758a388f5e7961 ?? 0;
    duration = level.zombie_augments[#"juggernog_reactive_armor"].var_4962fba8ce2cc094 ?? 0;
    var_3e5df7c437647749 = getaiarrayinradius(self.origin, range);
    var_a7b32f2b5269c6de = 0;

    foreach(zombie in var_3e5df7c437647749) {
      if(zombie.aicategory == "normal" && !zombie zombie_utils::function_bf1464d09f4e4b40() && zombie.team != self.team) {
        zombie zombie_stun::stun_ai(duration, "stunned_on");
        var_a7b32f2b5269c6de++;
      }
    }

    if(var_a7b32f2b5269c6de > 0) {
      self playsoundonmovingent(#"hash_340604cc905bf3b4");
    }
  }
}

function function_5bd3b4eeec2f3204(params) {
  thread function_ea0fcb86e1a69395();
}

function function_ea0fcb86e1a69395(var_8b639da25a9ccec2 = 0) {
  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"juggernog_iron_core")) {
    if(self.var_9ef5dcd22c39f926) {
      self.var_9ef5dcd22c39f926 = undefined;
      var_86b6719f6d2df6c7 = 150;

      if(var_8b639da25a9ccec2) {
        var_86b6719f6d2df6c7 = int(getmatchrulesdata("commonOption", "maxHealth"));
      } else if(isDefined(self.var_df536b1df86d4230)) {
        var_86b6719f6d2df6c7 = self.var_df536b1df86d4230;
      }

      if(self.health > var_86b6719f6d2df6c7) {
        if(isarray(self.var_68e0e97561171104.var_26c23587d612a939) && self.var_68e0e97561171104.var_26c23587d612a939.size > 0) {
          var_26c23587d612a939 = self.var_68e0e97561171104.var_26c23587d612a939;
          self.health = var_86b6719f6d2df6c7;
          self.maxhealth = var_86b6719f6d2df6c7;
          callback::callback("on_player_max_health_change", {
            #var_46b63e1fa3237394: var_86b6719f6d2df6c7
          });
          waitframe();
          waitframe();

          if(isPlayer(self) && isalive(self)) {
            foreach(index, var_1f614523f4a40c50 in var_26c23587d612a939) {
              namespace_3b8461e49e1c492b::function_f6da758a8ee4c988(self, index, var_1f614523f4a40c50);
            }
          }
        } else {
          self.health = var_86b6719f6d2df6c7;
          self.maxhealth = var_86b6719f6d2df6c7;
          callback::callback("on_player_max_health_change", {
            #var_46b63e1fa3237394: var_86b6719f6d2df6c7
          });
        }

        return;
      }

      self.maxhealth = var_86b6719f6d2df6c7;
      callback::callback("on_player_max_health_change", {
        #var_46b63e1fa3237394: var_86b6719f6d2df6c7
      });
    }
  }
}

function function_8eade457e6fa438b(params) {
  thread function_4e9ee612b05a285e();
  thread function_70b827d3d121dbe0();
}

function function_7d8b4c0e9ba89d3d(params) {
  if(isPlayer(self) && isalive(self) && self.armorhealth <= 0 && params.var_ffc1674def575bfa == "specialty_juggernog") {
    thread function_70b827d3d121dbe0();
  }
}

function function_e3f7c1bfc2a0521(params) {
  if(isPlayer(self) && isalive(self) && params.var_ffc1674def575bfa == "specialty_juggernog") {
    thread function_ea0fcb86e1a69395(1);
  }
}

function function_23bbbc9801af4c73(params) {
  if(isPlayer(self) && isalive(self) && self.armorhealth <= 0) {
    thread function_70b827d3d121dbe0();
  }
}

function function_65e672b76edb7eff() {
  maxplates = 5;

  if(isDefined(level.gametypebundle) && level.gametypebundle.var_2f741b96164e5e2c > 0) {
    maxplates = level.gametypebundle.var_2f741b96164e5e2c;
  }

  if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_z_mod", #"z_mod_plate_hunter")) {
    var_233534eb2777338e = level.zombie_augments[#"z_mod_plate_hunter"].var_89ebc168e9215b9 ?? 0;
    maxplates += var_233534eb2777338e;
  }

  return maxplates;
}

function repair_armor(amountrepair) {
  var_2dd7c88bb63c3ced = self.armorhealth + amountrepair;
  armor::setarmorhealth(var_2dd7c88bb63c3ced);
}

function function_f9c9596374488e03() {
  var_2dd7c88bb63c3ced = 0;

  if(isDefined(self.platecarrierlevel)) {
    var_2dd7c88bb63c3ced = self.armorhealth + self.maxarmorhealth / self.platecarrierlevel;
  }

  var_2dd7c88bb63c3ced = clamp(var_2dd7c88bb63c3ced, 0, self.maxarmorhealth);
  callback::callback("on_armor_repair_from_plate");
  return var_2dd7c88bb63c3ced;
}

function function_27f4e87b4a9b275c(damage, eattacker, einflictor, smeansofdeath) {
  var_82f5b1dc13332499 = level.var_1e9e024bcfca2274.var_6e36edafe33fcbbd ?? 0.45;
  var_a0da6a5a151cf2d2 = level.var_1e9e024bcfca2274.var_e1ccf0a99db550c ?? 0.58;
  var_52bab125271b87cb = level.var_1e9e024bcfca2274.var_28630d21f2687b7b ?? 0.65;

  if(utility::callsharedfunc(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb", "specialty_juggernog") && utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"juggernog_thicker_plates")) {
    var_28f3ffdd7296051a = level.zombie_augments[#"juggernog_thicker_plates"].var_fcd4c396ce615ccc ?? 0;
    var_82f5b1dc13332499 += var_28f3ffdd7296051a;
    var_a0da6a5a151cf2d2 += var_28f3ffdd7296051a;
    var_52bab125271b87cb += var_28f3ffdd7296051a;
  }

  if(isDefined(eattacker.var_bd1805e45701eeb1)) {
    var_82f5b1dc13332499 *= eattacker.var_bd1805e45701eeb1;
    var_a0da6a5a151cf2d2 *= eattacker.var_bd1805e45701eeb1;
    var_52bab125271b87cb *= eattacker.var_bd1805e45701eeb1;
  }

  switch (self.platecarrierlevel) {
    case 1:
      var_13003337d263b816 = damage * var_82f5b1dc13332499;
      break;
    case 2:
      var_13003337d263b816 = damage * var_a0da6a5a151cf2d2;
      break;
    case 3:
      var_13003337d263b816 = damage * var_52bab125271b87cb;
      break;
  }

  if(isDefined(self.var_bba1e16138d312c8)) {
    var_13003337d263b816 = self[[self.var_bba1e16138d312c8]](damage, eattacker, einflictor, smeansofdeath);
  }

  var_2a10eeffc2e8566e = smeansofdeath == "MOD_BLEEDOUT" && eattacker.var_f968344e6801d0c1;

  if(eattacker.var_2a10eeffc2e8566e || einflictor.var_2a10eeffc2e8566e) {
    if(eattacker.var_2a10eeffc2e8566e) {
      eattacker.var_2a10eeffc2e8566e = undefined;
    }

    if(einflictor.var_2a10eeffc2e8566e) {
      einflictor.var_2a10eeffc2e8566e = undefined;
    }

    var_2a10eeffc2e8566e = 1;
  }

  if(!var_2a10eeffc2e8566e && utility::callsharedfunc(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb", "specialty_juggernog") && utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"juggernog_turtle_shell")) {
    var_65164c668c7d876c = eattacker.var_b1fa0afc14b0e141 ?? eattacker.origin;

    if(!isDefined(var_65164c668c7d876c)) {
      return var_13003337d263b816;
    }

    var_ea2af167de05f800 = vectorNormalize(var_65164c668c7d876c - self.origin);
    playerforward = vectorNormalize(anglesToForward(self.angles));
    dot = vectordot(playerforward, var_ea2af167de05f800);

    if(dot <= 0 && eattacker != self && var_65164c668c7d876c != self.origin) {
      eattacker.var_84f354484bf84831 = 1;
      var_13003337d263b816 = damage;
      self setentitysoundcontext("zm_plr_impact_armored", "on");
      utility::delaycall(0.1, &setentitysoundcontext, "zm_plr_impact_armored", "");
    }
  }

  return var_13003337d263b816;
}

function function_6bb30347b6b8c102(damageabsorbed, attacker, smeansofdeath) {
  aitype = "none";

  if(isDefined(attacker) && isDefined(attacker.type)) {
    aitype = attacker.type;
  }

  if(utility::issharedfuncdefined(#"zombie", #"hash_8df0babcf2adf617")) {
    var_bccb7ae9baf9bfd6 = utility::callsharedfunc(#"zombie", #"hash_8df0babcf2adf617");
    damageabsorbed -= damageabsorbed * var_bccb7ae9baf9bfd6;
  }

  if(aitype == "zombie" && attacker.var_84f354484bf84831 && utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_juggernog", #"juggernog_turtle_shell")) {
    attacker.var_84f354484bf84831 = undefined;
    damageabsorbed *= 0.5;
  }

  var_a91b46d687624c63 = getdvarfloat(@ "hash_1fcdc304f017c5e", -1);

  if(var_a91b46d687624c63 >= 0) {
    attacker.var_a3e72f2b6e328966 = var_a91b46d687624c63;
  }

  if(attacker.var_a3e72f2b6e328966) {
    damageabsorbed *= attacker.var_a3e72f2b6e328966;
  }

  if(self.var_a1faa64d8c07872e && isDefined(attacker.var_317816f65dd8fd6c)) {
    damageabsorbed *= attacker.var_317816f65dd8fd6c;
  }

  if(isDefined(attacker) && isDefined(attacker.var_a48163c16d11e1b1)) {
    damageabsorbed = self[[attacker.var_a48163c16d11e1b1]](damageabsorbed, attacker, smeansofdeath);
  }

  if(isDefined(self.var_a48163c16d11e1b1)) {
    damageabsorbed = self[[self.var_a48163c16d11e1b1]](damageabsorbed, attacker, smeansofdeath);
  }

  self.var_94b47c4ac9cebc1b = self.armorhealth;
  return damageabsorbed;
}

function function_58727dc0f7f004f2() {
  if(self.armorhealth == self.maxarmorhealth) {
    return true;
  }

  return false;
}

function function_426ebbae6d35dba6(var_a378cd30ced63383) {
  if(!isDefined(var_a378cd30ced63383)) {
    return false;
  }

  if(self.platecarrierlevel >= var_a378cd30ced63383) {
    return true;
  }

  return false;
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

function on_player_damaged(sparams) {
  if(self.var_a1faa64d8c07872e) {
    self.var_eb543ab8371fc802 = gettime();
    self.var_661269b3ac878e4c = 0;
  }
}

function function_f43fdb9de37faade() {
  self notify(#"hash_d1bfd9bef184d4db");
  self endon(#"hash_d1bfd9bef184d4db");
  level endon(#"game_ended");
  self endon(#"death");
  self.var_661269b3ac878e4c = 0;
  self.var_9450940fefbe79c8 = level.zombie_augments[#"hash_c19daf76052d7c24"].var_195cd02958ed876 ?? 4;
  self.var_9450940fefbe79c8 *= 1000;
  self.var_eb543ab8371fc802 = gettime();
  self.var_ac875e0060d0ce38 = 0;

  while(self.var_a1faa64d8c07872e) {
    time = gettime();

    if(self.var_661269b3ac878e4c) {
      if(self.armorhealth < self.maxarmorhealth) {
        var_12454f0b928bc1d6 = armor::function_7cab715322b410f3();
        var_575fa5fcfb8b6b1c = level.zombie_augments[#"hash_c19daf76052d7c24"].var_840d64e41ac5801a ?? 3;
        var_12454f0b928bc1d6 += var_575fa5fcfb8b6b1c;
        self.var_ac875e0060d0ce38 += var_575fa5fcfb8b6b1c;
        armor::setarmorhealth(var_12454f0b928bc1d6);

        if(self.var_9ef5dcd22c39f926) {
          thread function_ea0fcb86e1a69395();
        }

        var_510c1b0716ce144d = self.maxarmorhealth / self.platecarrierlevel;

        if(self.var_ac875e0060d0ce38 >= var_510c1b0716ce144d - 1) {
          callback::callback(#"hash_42a07c459e05796d");
          self.var_ac875e0060d0ce38 = 0;
        }
      }
    } else if(time - self.var_eb543ab8371fc802 >= self.var_9450940fefbe79c8) {
      self.var_661269b3ac878e4c = 1;
    }

    wait 0.1;
  }
}

function function_fd2aa0f5599a51f6() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_cd4e263c1f3018ae("<dev string:x2e>", "<dev string:x3d>", &function_f55f2bc0e06ad91b, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x4a>", "<dev string:x59>", &function_f55f2bc0e06ad91b, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x66>", "<dev string:x75>", &function_f55f2bc0e06ad91b, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x66>", "<dev string:x82>", &function_a0013c4398cc7a8e, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x92>", "<dev string:xb1>", &function_9c61c2da4c548eb, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:xc4>", "<dev string:xe6>", &function_57a15d140e10cf94, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:xfa>", "<dev string:x11c>", &function_57a15d140e10cf94, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x130>", "<dev string:x152>", &function_57a15d140e10cf94, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x166>", "<dev string:x171>", &function_6364b6725730302c, 0);
  devgui::function_77df7fe7dd273e10();
}

function function_6364b6725730302c() {
  foreach(player in level.players) {
    player armor::setarmorhealth(0);
  }
}

function function_f55f2bc0e06ad91b(params) {
  var_8700ddf7cce34e8 = int(params[0]);

  foreach(player in level.players) {
    player function_fdbe2cad6d8bb7e7(var_8700ddf7cce34e8);
  }
}

function function_57a15d140e10cf94(params) {
  var_8700ddf7cce34e8 = int(params[0]);
  var_e5984574aa414f65 = utility::getStructArray("<dev string:x17c>", "<dev string:x18d>");

  foreach(spawnpoint in var_e5984574aa414f65) {
    namespace_9d8e359c3b1041e5::spawnnewitemfromscriptablesharedfunc("<dev string:x198>" + var_8700ddf7cce34e8, spawnpoint.origin, spawnpoint.angles);
  }
}

function function_9c61c2da4c548eb() {
  var_7ae3c34ce591283d = utility::getStructArray("<dev string:x1ab>", "<dev string:x18d>");

  foreach(spawnpoint in var_7ae3c34ce591283d) {
    namespace_9d8e359c3b1041e5::spawnnewitemfromscriptablesharedfunc("<dev string:x1bd>", spawnpoint.origin, spawnpoint.angles);
  }
}

function function_a0013c4398cc7a8e(params) {
  foreach(player in level.players) {
    if(utility::issharedfuncdefined(#"zombie", #"set_golden_armor")) {
      player utility::callsharedfunc(#"zombie", #"set_golden_armor");
    }

    player function_fdbe2cad6d8bb7e7(3);
  }
}

function function_a4a3accaf4842d2c(params) {
  foreach(player in level.players) {
    if(utility::issharedfuncdefined(#"zombie", #"hash_6ed9310e5ce3c062")) {
      player utility::callsharedfunc(#"zombie", #"hash_6ed9310e5ce3c062");
    }
  }
}

function function_e13e43d539369157(params) {
  playersquadindex = params.player.sessionsquadid;
  var_25f925f48ee1e217 = params.player.sessionuimemberindex;

  if(!squad_utility::issquadmode()) {
    var_25f925f48ee1e217 = 0;
    params.player function_47457b9ec007482e("ui_show_armor_at_squad_index", var_25f925f48ee1e217, 1, params.activate);
    return;
  }

  if(var_25f925f48ee1e217 != -1) {
    foreach(squadplayer in level.players) {
      if(squadplayer.sessionsquadid == playersquadindex) {
        squadplayer function_47457b9ec007482e("ui_show_armor_at_squad_index", var_25f925f48ee1e217, 1, params.activate);
      }
    }
  }
}