/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2e98167994052df.gsc
*********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using script_fd54ba823d404ad;
#using scripts\asm\asm;
#using scripts\common\ai\aitypes\zombie_neptune\zombie_neptune;
#using scripts\common\ai\aitypes\zombie_neptune\zombie_neptune_metabones;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\metabone;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;

#namespace namespace_cfc34e21e5754080;

function precache(classname, aitypescriptbundle) {
  if(isDefined(level.var_ac48d872b6f948fa)) {
    return;
  }

  level.var_ac48d872b6f948fa = 1;
  level callback::add("on_zombie_neptune_spawned", &function_f6d9ff142018efb0);
  utility::registersharedfunc(#"zombie_neptune", #"hash_158570cc727fd014", &function_1789b33b8169b413);

  devgui_init();
}

function function_1789b33b8169b413(pos, angles) {
  aitype = namespace_9d8e359c3b1041e5::get_aitype_by_subclass_sharedfunc("zombie_neptune")[0];
  NEPTUNE = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(aitype, pos, angles, zm_utility::function_bd2c15d9f0354e97());
  NEPTUNE thread namespace_b56942b1feb81bda::function_59fce2d761088455();
  NEPTUNE namespace_83b3fe93c7a4b9b4::function_66e81c3fd801351d();
  return NEPTUNE;
}

function function_f6d9ff142018efb0(params) {
  val::set("neptune", "ignore_ai_collision", 1);
  val::set("neptune", "trigger_hurt_damage", 0);
  val::set("neptune", "ignore_cleanup", 1);
  val::set("neptune", "allow_brot", 1);
  val::set("neptune", "allow_dismember", 0);
  self.var_772c1d46c61305f8 = 1;
  self.var_825b17c932865df = 1;
  self.var_15598d8e493afe88 = 1;
  self.var_e85287a13ff33eba = 1;
  self.var_f4fe407b99f5aa39 = 1;
  self.var_1dee334bf7b8a2d9 = 1;
  self.var_dfe404a5b854dd0c = 1;
  self.var_1bc1a37495c8ca04 = 1;
  self.var_bfa7ca2a8740bf7b = 1;
  self.ignore_enemy_count = 1;
  self.no_powerups = 1;
  self.var_a8fa61d92872fc74 = 1;
  self.var_b795d0841faf84e9 = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self.var_e0207904c8bca4eb = getdvarint(@ "hash_629f6f9383e41de9", 1);
  zombie_utils::function_dfae6a5bd222c586(&function_d03eb6b38108f2a7);
}

function private function_d03eb6b38108f2a7(params) {
  if(self getaiblackboarddynamic("immune")) {
    return 0;
  }

  var_fa73e4e06a81b041 = 0.8;
  var_cee395575559ddb9 = 3;
  var_66f4771e76a64f91 = 0.6;
  var_c5e0225cba147a92 = 0.8;
  var_d572e4d281047f87 = getdvarfloat(@ "hash_fb2e22e32ab81b4d", 0.7);
  var_d46222e3d16ad6af = getdvarfloat(@ "hash_b88f4fb56601c3a8", 0.2);
  var_e1109c97a3b39262 = getdvarfloat(@ "hash_1a0242b2087ddff1", 0.37);
  var_9bd3c7dd128879df = getdvarfloat(@ "hash_c5a2e70b7dac6310", 1);
  var_df68ad2e8963b034 = getdvarfloat(@ "hash_8cd0d0267319e713", 0.5);
  var_6f95fc7ebd06805f = getdvarfloat(@ "hash_3453b01864db4540", 0.5);
  var_e755d56925be6508 = getdvarint(@ "hash_326b6b76ad76cdf2", 6);
  var_a49aaaef48e2de2b = getdvarfloat(@ "hash_6cc697098eba4b8", 1.65);
  var_f0edd71928ca1b53 = getdvarfloat(@ "hash_4f0486f92036030c", 1);
  var_a30b1415bbfa6156 = getdvarfloat(@ "hash_2b2496c45818375", 1);
  var_f5143dbd99bdafc7 = getdvarfloat(@ "hash_5a0778254c89c2c9", 0.68);
  var_75c4603cdc6de7ca = getdvarfloat(@ "hash_aada978972860ffc", 0.25);
  var_4a0cd941a5b615d1 = getdvarfloat(@ "hash_fb32d908922ab54b", 0.28);
  var_23861e4bdfd87d52 = getdvarfloat(@ "hash_e2bd1941f873c3cc", 0.7);
  var_5ed48d2a95f6cd41 = getdvarfloat(@ "hash_7d7068a426ee38fd", 0.5);
  var_a3793f5fff89354d = getdvarfloat(@ "hash_c0dd0060b375c3cb", 0.7);
  var_83fec4317983085b = getdvarfloat(@ "hash_f2a6ccc07e46b2e1", 0.37);
  var_cef89d00885df997 = getdvarfloat(@ "hash_521db5bdff2586c", 4);
  var_20ad41a7190f3038 = getdvarfloat(@ "hash_7b789e7e60c56807", 0.5);
  var_87adbecba0c9b50b = getdvarfloat(@ "hash_f182f6a5e1a22c4c", 0.85);
  var_b614da05a3be6674 = getdvarfloat(@ "hash_5dcac720338aa677", 0.35);
  var_dc55a273e67437dd = getdvarfloat(@ "hash_1d5a0ed63692af6a", 0.25);
  var_6595dcc72d98ee64 = getdvarfloat(@ "hash_ae7e0274a491bd4b", 0.65);
  var_2ff583bbbb170181 = getdvarfloat(@ "hash_6eba30782e724512", 0.4);
  var_34c2c73f8deec447 = getdvarfloat(@ "hash_4b44f9246bd6a6c8", 0.005);
  var_3eb6b6a42968b839 = getdvarfloat(@ "hash_1b20d73598aa926e", 0.5);
  var_807588323e023bd7 = getdvarfloat(@ "hash_cd91c0ad3e37bf00", 0.57);
  var_522a1d4abc62ce0f = getdvarfloat(@ "hash_f6562d4a55a60c98", 0.28);
  var_d0977b6cf774e182 = getdvarfloat(@ "hash_3c95f1bf501c0e61", 0.19);
  var_eea9c218978c30f4 = getdvarfloat(@ "hash_c39cf9bef992a803", 0.35);
  var_a0bcd9de844d765d = getdvarfloat(@ "hash_7b5258d9839d57b6", 0.6);
  var_b82b77be4fcfee13 = getdvarfloat(@ "hash_67b65f744df57044", 0.25);
  var_74e212ac00fe353 = getdvarfloat(@ "hash_44cc2e51624429f4", 0.4);
  var_9e7bf7adf451bc2d = getdvarfloat(@ "hash_7d67b2f80f3f374e", 3);
  var_a431e097af9691a3 = getdvarfloat(@ "hash_230d40d357cfaaf0", 0.45);
  var_c17444b1160dee5e = getdvarfloat(@ "hash_afe0fcd989ae1059", 0.3);
  var_ca89c2ac79d513bd = getdvarfloat(@ "hash_ee680b34c4edda52", 0.04);
  var_2067935b2ea13ba = getdvarfloat(@ "hash_2d53e8c619c5d935", 0.28);
  var_3b1f952caa88011e = getdvarfloat(@ "hash_bd43af1208619e81", 0.3);
  damage = params.idamage;
  var_b7efce88c325c6ee = metabone::function_ae1fbe819833ff94(params.metabonename, "Types_Weakspot");
  var_a403464d6a6ce941 = metabone::function_ae1fbe819833ff94(params.metabonename, "Types_Armor");

  if(utility::issharedfuncdefined(#"zombie", #"get_pap_level") && isDefined(params.sweapon) && isPlayer(params.eattacker)) {
    paplevel = params.eattacker namespace_9d8e359c3b1041e5::function_1d4087075103b248(params.sweapon);

    if(paplevel >= var_cee395575559ddb9) {
      damage *= var_fa73e4e06a81b041;
    }

    if(paplevel >= 4) {
      damage *= var_66f4771e76a64f91;
    }
  }

  var_463a0a075d25ab80 = weapon::iswonderweapon(params.sweapon);

  if(utility::issharedfuncdefined(#"zombie", #"getplayerweaponrarity") && isDefined(params.sweapon) && isPlayer(params.eattacker)) {
    rarity = params.eattacker namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(params.sweapon);

    if(rarity == 5 && !var_463a0a075d25ab80) {
      damage *= var_c5e0225cba147a92;
    }
  }

  if(var_463a0a075d25ab80) {
    damage *= var_d572e4d281047f87;
    var_fb125ccba64d5592 = issubstr(params.sweapon.basename, "sat_ww_ruby");

    if(var_fb125ccba64d5592) {
      damage *= var_d46222e3d16ad6af;

      if(var_b7efce88c325c6ee) {
        damage *= var_e1109c97a3b39262;
      }

      if(var_a403464d6a6ce941) {
        damage *= var_9bd3c7dd128879df;
      }

      foreach(var_f72d1205292ccab4 in params.eattacker.var_c4e968598d81f3a5) {
        if(var_f72d1205292ccab4.target == self) {
          if(!isDefined(var_eb61da07016ced73)) {
            var_eb61da07016ced73 = -1;
          }

          if(var_eb61da07016ced73 < var_e755d56925be6508 - 1) {
            var_eb61da07016ced73++;
          }
        }
      }

      if(isDefined(var_eb61da07016ced73)) {
        var_66ae3a9574b78982 = damage * var_df68ad2e8963b034 * var_eb61da07016ced73;
        damage += var_66ae3a9574b78982;
      }

      var_4172a9a824a57f1a = damage * var_6f95fc7ebd06805f * (level.players.size - 1);
      damage += var_4172a9a824a57f1a;
    }

    var_4e091729df7acf5d = issubstr(params.objweapon.basename, "raygun") && !issubstr(params.objweapon.basename, "raygunmark2");

    if(var_4e091729df7acf5d) {
      damage *= var_a49aaaef48e2de2b;
    }

    var_83ea15fca05d5b09 = issubstr(params.objweapon.basename, "raygunmark2");

    if(var_83ea15fca05d5b09) {
      damage *= var_f0edd71928ca1b53;

      if(var_b7efce88c325c6ee) {
        damage *= var_a30b1415bbfa6156;
      }
    }

    if(var_a403464d6a6ce941) {
      damage *= var_f5143dbd99bdafc7;
    } else if(var_b7efce88c325c6ee && !var_4e091729df7acf5d) {
      damage *= var_75c4603cdc6de7ca;
    }
  }

  if(arraycontains(["rocketlauncher"], params.sweapon.classname)) {
    damage *= var_4a0cd941a5b615d1;
    var_562c41674ddeba29 = issubstr(params.objweapon.basename, "polis");

    if(var_562c41674ddeba29) {
      damage *= var_cef89d00885df997;
    }

    var_7fdedb034882a3ec = issubstr(params.objweapon.basename, "zm_dinj");

    if(var_7fdedb034882a3ec) {
      damage *= var_9e7bf7adf451bc2d;
    }
  }

  if(arraycontains(["spread"], params.sweapon.classname)) {
    var_29858f9ff29b100a = issubstr(params.objweapon.basename, "akita");

    if(var_29858f9ff29b100a) {
      damage *= var_20ad41a7190f3038;
    } else {
      damage *= var_23861e4bdfd87d52;
    }
  }

  if(arraycontains(["rifle"], params.sweapon.classname) && !var_463a0a075d25ab80) {
    damage *= var_5ed48d2a95f6cd41;
  }

  if(arraycontains(["mg"], params.sweapon.classname)) {
    damage *= var_a3793f5fff89354d;
  }

  if(arraycontains(["sniper"], params.sweapon.classname) && var_b7efce88c325c6ee) {
    damage *= var_83fec4317983085b;
  }

  if(issubstr(params.objweapon.basename, "oman")) {
    damage *= var_87adbecba0c9b50b;
  }

  if(params.smeansofdeath == "MOD_MELEE" || params.sweapon.ismelee) {
    damage *= getdvarfloat(@ "hash_a1ae66d0c5f812f5", var_b614da05a3be6674);

    if(var_b7efce88c325c6ee) {
      damage *= var_dc55a273e67437dd;
    }
  }

  if(issubstr(params.objweapon.basename, "ballisticknife")) {
    if(var_a403464d6a6ce941) {
      damage *= var_6595dcc72d98ee64;
    } else if(var_b7efce88c325c6ee) {
      damage *= var_2ff583bbbb170181;
    }
  }

  if(issubstr(params.sweapon.basename, "rcxd")) {
    damage *= var_34c2c73f8deec447;
  }

  if(issubstr(params.sweapon.basename, "remote_turret")) {
    damage *= var_3eb6b6a42968b839;
  }

  if(issubstr(params.sweapon.basename, "warmachine")) {
    damage *= var_807588323e023bd7;
  }

  if(issubstr(params.sweapon.basename, "deathmachine")) {
    damage *= var_522a1d4abc62ce0f;

    if(var_b7efce88c325c6ee) {
      damage *= var_d0977b6cf774e182;
    }
  }

  if(issubstr(params.sweapon.basename, "handcannon")) {
    damage *= var_eea9c218978c30f4;

    if(var_b7efce88c325c6ee) {
      damage *= var_a0bcd9de844d765d;
    }
  }

  if(arraycontains(["turret"], params.sweapon.classname)) {
    damage *= var_b82b77be4fcfee13;

    if(params.biscritical && isexplosivedamagemod(params.smeansofdeath)) {
      damage *= getdvarfloat(@ "hash_b47cc1e0d1ee010d", var_74e212ac00fe353);
    }
  } else if(params.biscritical && isexplosivedamagemod(params.smeansofdeath) && params.sweapon.damagemodcategory != #"lethal") {
    damage *= getdvarfloat(@ "hash_fadee08e6c8bd518", 0.35);
  }

  if(issubstr(params.objweapon.basename, "dark_flare")) {
    damage *= var_a431e097af9691a3;
  }

  if(issubstr(params.objweapon.basename, "energy_mine")) {
    damage *= var_c17444b1160dee5e;
  }

  if(issubstr(params.objweapon.basename, "tesla_storm")) {
    damage *= var_ca89c2ac79d513bd;
  }

  if(arraycontains(["grenade"], params.sweapon.classname)) {
    damage *= var_2067935b2ea13ba;
  }

  if(issubstr(params.sweapon.basename, "blackhole_bomb")) {
    damage *= var_3b1f952caa88011e;
  }

  if(!utility::ent_flag("neptune_phase_disable")) {
    var_8d65c4d1dc7c6bc = self.var_474e63113b850e5d ? self.maxhealth : self.maxhealth / 3;

    if(damage >= var_8d65c4d1dc7c6bc) {
      damage = var_8d65c4d1dc7c6bc + 1;
    } else if(!self.var_474e63113b850e5d && self.var_c1a14ef3b76e22c5 < 3 && self.health - damage < self.maxhealth - self.maxhealth / 3 * self.var_c1a14ef3b76e22c5) {
      damage = self.health - self.maxhealth - self.maxhealth / 3 * self.var_c1a14ef3b76e22c5 + 1;
    }
  }

  if(!utility::ent_flag("kill_neptune")) {
    if(damage >= self.health) {
      self.health = 1;
      self notify(#"hash_7b331537b02c28cd", params);
      self function_786bb6aa1b76c7ee("immune", 1);
      damage = 0;
    }
  } else {
    damage = self.health + 1;
  }

  return damage;
}

function devgui_init() {
  if(level.mapname == "<dev string:x24>") {
    devgui::function_9082edeb5db93280("<dev string:x30>");
  } else {
    devgui::function_9082edeb5db93280("<dev string:x55>");
  }

  devgui::function_502a7d5e4d9dfa5b("<dev string:x67>", "<dev string:x75>", &function_2dec09ea9c9fda3a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x83>", "<dev string:x95>", &function_cc74952092ebfa6f);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xa7>", "<dev string:xb9>", &function_fe969fabf2c81dfb);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xcb>", "<dev string:xdd>", &function_dc9a0d4db4ae0691);
  devgui::function_cd4e263c1f3018ae("<dev string:xef>", "<dev string:x109>", &function_28794f9b869b8ca1);
  devgui::function_cd4e263c1f3018ae("<dev string:x11f>", "<dev string:x13a>", &function_28794f9b869b8ca1);
  devgui::function_cd4e263c1f3018ae("<dev string:x151>", "<dev string:x16e>", &function_28794f9b869b8ca1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x187>", "<dev string:x19e>", &function_2e2cbf7868fd83cd);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1b5>", "<dev string:x1c8>", &function_373d78ce9d6d773d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1da>", "<dev string:x1ec>", &function_64f03d61bbd36d33);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1fd>", "<dev string:x216>", &function_f637342ecae011ad);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x22e>", "<dev string:x248>", &function_3669f31914ed1eeb);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x261>", "<dev string:x271>", &function_2ce0f92d50977fc6);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x280>", "<dev string:x28e>", &function_294997456dc0686a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x29b>", "<dev string:x2ca>", &function_8ada25f801bd42f8);
  devgui::function_cd4e263c1f3018ae("<dev string:x2e3>", "<dev string:x31c>", &function_84f4747f7b4d80d6, undefined, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x343>", "<dev string:x37d>", &function_84f4747f7b4d80d6, undefined, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x3a5>", "<dev string:x3e1>", &function_84f4747f7b4d80d6, undefined, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x40b>", "<dev string:x444>", &function_84f4747f7b4d80d6, undefined, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x46b>", "<dev string:x4a7>", &function_84f4747f7b4d80d6, undefined, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x4d1>", "<dev string:x50b>", &function_84f4747f7b4d80d6, undefined, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x533>", "<dev string:x570>", &function_84f4747f7b4d80d6, undefined, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x59b>", "<dev string:x5d7>", &function_84f4747f7b4d80d6, undefined, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x601>", "<dev string:x627>", &function_ba37eafbbf947592);
  devgui::function_cd4e263c1f3018ae("<dev string:x641>", "<dev string:x66c>", &function_ba37eafbbf947592);
  devgui::function_cd4e263c1f3018ae("<dev string:x692>", "<dev string:x6bf>", &function_ba37eafbbf947592);
  devgui::function_cd4e263c1f3018ae("<dev string:x6e7>", "<dev string:x716>", &function_ba37eafbbf947592);
  devgui::function_cd4e263c1f3018ae("<dev string:x740>", "<dev string:x768>", &function_ba37eafbbf947592);
  devgui::function_cd4e263c1f3018ae("<dev string:x78b>", "<dev string:x7ae>", &function_ba37eafbbf947592);
  devgui::function_cd4e263c1f3018ae("<dev string:x7cc>", "<dev string:x7e2>", &function_8f610e802e1f0aa0);
  devgui::function_cd4e263c1f3018ae("<dev string:x7f8>", "<dev string:x813>", &function_8f610e802e1f0aa0);
  devgui::function_cd4e263c1f3018ae("<dev string:x82e>", "<dev string:x852>", &function_8f610e802e1f0aa0);
  devgui::function_cd4e263c1f3018ae("<dev string:x876>", "<dev string:x892>", &function_8f610e802e1f0aa0);
  devgui::function_cd4e263c1f3018ae("<dev string:x8ae>", "<dev string:x8c7>", &function_8f610e802e1f0aa0);
  devgui::function_cd4e263c1f3018ae("<dev string:x8e0>", "<dev string:x8fe>", &function_8f610e802e1f0aa0);
  devgui::function_cd4e263c1f3018ae("<dev string:x91c>", "<dev string:x93b>", &function_8f610e802e1f0aa0);
  devgui::function_cd4e263c1f3018ae("<dev string:x95a>", "<dev string:x979>", &function_8f610e802e1f0aa0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x998>", "<dev string:x9b6>", &function_2379ead26ddbc1c5);
  devgui::function_cd4e263c1f3018ae("<dev string:x9c6>", "<dev string:x9e5>", &function_53afd4df57cba74c);
  devgui::function_77df7fe7dd273e10();
}

function private function_28794f9b869b8ca1(params) {
  if(!level.zombie_neptune) {
    return;
  }

  NEPTUNE = level.zombie_neptune;
  value = int(params[0]);
  level.var_658fb0b2495595d4 = value;
}

function private function_2ce0f92d50977fc6() {
  devgui::function_3f8a26ec96988e80("<dev string:xa04>", @ "ai_enabled");
}

function private function_294997456dc0686a() {
  boss = level.zombie_neptune;

  if(boss) {
    boss clearpath();
    boss setgoalpos(boss.origin);
    boss function_786bb6aa1b76c7ee("<dev string:xa0f>", !boss getaiblackboarddynamic("<dev string:xa0f>"));
  }
}

function private function_2dec09ea9c9fda3a() {
  var_dd98ae64d97ba471 = level.var_4cf3138664b652b6;

  if(!var_dd98ae64d97ba471) {
    origin = devgui::function_97024c0a6d1256a6();
    angles = (0, 0, 0);
  } else {
    origin = var_dd98ae64d97ba471.origin;
    angles = var_dd98ae64d97ba471.angles;
  }

  level.zombie_neptune = utility::callsharedfunc(#"zombie_neptune", #"hash_158570cc727fd014", origin, angles);

  if(!level.var_4cf3138664b652b6) {
    level.var_4cf3138664b652b6 = {
      #angles: angles, #origin: origin
    };
  }
}

function private function_b690a2fd43009080(params) {}

function private function_cc74952092ebfa6f() {
  devgui::function_3f8a26ec96988e80("<dev string:xa1d>", @ "hash_b6f1a6ccd3fba548");

  if(getdvarint(@ "hash_b6f1a6ccd3fba548", 0)) {
    level thread function_ced6456187445d53();
    return;
  }

  level notify(#"hash_c5f4ec9321b10bb3");
}

function private function_ced6456187445d53() {
  self notify(#"hash_a153feb6183911ad");
  self endon(#"hash_a153feb6183911ad");

  if(!level.zombie_neptune) {
    return;
  }

  level endon(#"game_ended");
  level endon(#"hash_c5f4ec9321b10bb3");
  level.zombie_neptune endon(#"death");
  NEPTUNE = level.zombie_neptune;

  while(true) {
    pos = NEPTUNE gettagorigin("<dev string:xa39>", 1) ?? NEPTUNE.origin + (0, 0, 100);
    print3d(pos + (0, 0, 30), "<dev string:xa40>" + NEPTUNE.var_c1a14ef3b76e22c5, (1, 1, 1), 1);
    print3d(pos + (0, 0, 45), "<dev string:xa48>" + NEPTUNE.model, (1, 1, 1), 1);
    print3d(pos + (0, 0, 60), "<dev string:xa50>" + 8, (1, 1, 1), 1);
    print3d(pos + (0, 0, 75), "<dev string:xa5d>" + NEPTUNE.var_157122fd854d543d["<dev string:xa6b>"].is_active, (1, 1, 1), 1);
    print3d(pos + (0, 0, 90), "<dev string:xa76>" + NEPTUNE._blackboard.movetype, (1, 1, 1), 1);
    print3d(pos + (0, 0, 105), "<dev string:xa82>" + NEPTUNE asmgetcurrentstate(NEPTUNE.asmname), (1, 1, 1), 1);
    waitframe();
  }
}

function private function_2e2cbf7868fd83cd() {
  if(!level.zombie_neptune) {
    return;
  }

  NEPTUNE = level.zombie_neptune;
  speed_string = ["<dev string:xa8e>", "<dev string:xa93>", "<dev string:xa97>"];
  var_ef884c5b50f09ef3 = 0;

  for(i = 0; i < speed_string.size; i++) {
    if(NEPTUNE._blackboard.movetype == speed_string[i]) {
      var_ef884c5b50f09ef3 = i;
      break;
    }
  }

  if(!isDefined(NEPTUNE.var_b80bfcf03575a3bb)) {
    NEPTUNE.var_b80bfcf03575a3bb = var_ef884c5b50f09ef3;
  }

  NEPTUNE.var_b80bfcf03575a3bb = (NEPTUNE.var_b80bfcf03575a3bb + 1) % speed_string.size;
  NEPTUNE zombie_utils::function_a8ce00e0448cb6f0(speed_string[NEPTUNE.var_b80bfcf03575a3bb], "<dev string:xa9e>", 0);
}

function private function_fe969fabf2c81dfb() {
  if(!level.zombie_neptune) {
    return;
  }

  NEPTUNE = level.zombie_neptune;

  if(NEPTUNE getaiblackboarddynamic("<dev string:xaad>")) {
    return;
  }

  NEPTUNE.health = NEPTUNE.maxhealth - int(NEPTUNE.maxhealth / 3 * NEPTUNE.var_c1a14ef3b76e22c5) + 1;
  damage = int(NEPTUNE.maxhealth * 0.01) + 1;

  if(damage >= NEPTUNE.health) {
    damage = NEPTUNE.health - 1;
  }

  NEPTUNE dodamage(damage, NEPTUNE.origin);
}

function private function_dc9a0d4db4ae0691() {
  if(!level.zombie_neptune) {
    return;
  }

  NEPTUNE = level.zombie_neptune;
  settings = NEPTUNE.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;

  if(!isDefined(var_3db8e18cb90e15f6)) {
    var_3db8e18cb90e15f6 = [NEPTUNE.model, settings.var_8dd4e71c890f6f29, settings.var_8dd4e61c890f6cf6];
  }

  if(!isDefined(NEPTUNE.var_ef39f25efb60e44c)) {
    NEPTUNE.var_ef39f25efb60e44c = NEPTUNE.var_c1a14ef3b76e22c5 - 1;
  }

  NEPTUNE.var_ef39f25efb60e44c = (NEPTUNE.var_ef39f25efb60e44c + 1) % var_3db8e18cb90e15f6.size;
  NEPTUNE setModel(var_3db8e18cb90e15f6[NEPTUNE.var_ef39f25efb60e44c]);
}

function private function_8ada25f801bd42f8() {
  devgui::function_3f8a26ec96988e80("<dev string:xab4>", @ "hash_9e9322001fd2b435");

  if(getdvarint(@ "hash_9e9322001fd2b435", 0)) {
    level thread function_affa0fd155242964();
    return;
  }

  level notify(#"hash_d535d22003bb2fc4");
}

function private function_84f4747f7b4d80d6(params) {
  if(!level.zombie_neptune) {
    return;
  }

  NEPTUNE = level.zombie_neptune;
  metabones_def = metabone::get_metabones_def(level.zombie_neptune.metabones.bundle_name);

  foreach(metabone in metabones_def.metabones) {
    state_name = level.zombie_neptune metabone::function_81906360882441d4(metabone.name);
    tagname = metabone.tags[0].tagname;

    if(tagname == params[0]) {
      NEPTUNE.var_d3d7531d1063bbb9 = metabone.name;
      break;
    }
  }

  foreach(index, armor in NEPTUNE.var_d5052deab7289da6) {
    if(armor == NEPTUNE.var_d3d7531d1063bbb9) {
      NEPTUNE.var_e9ec04918feedc6 = index;
      break;
    }
  }
}

function private function_ba37eafbbf947592(params) {
  if(!level.zombie_neptune) {
    return;
  }

  NEPTUNE = level.zombie_neptune;

  if(!isDefined(NEPTUNE.var_d3d7531d1063bbb9) || !isDefined(NEPTUNE.var_e9ec04918feedc6) || NEPTUNE.var_e9ec04918feedc6 >= NEPTUNE.var_d5052deab7289da6.size) {
    NEPTUNE.var_d3d7531d1063bbb9 = NEPTUNE.var_d5052deab7289da6[0];
    NEPTUNE.var_e9ec04918feedc6 = 0;
  }

  switch (params[0]) {
    case #"hash_ab29d4b412427ec8":
      level.zombie_neptune zombie_neptune_metabones::function_c35ccbc3b1fbcab9();
      break;
    case #"hash_e0dbe0f4739dd26d":
      level.zombie_neptune zombie_neptune_metabones::function_2d3088008b607d2e();
      break;
    case #"hash_844050c52db95987":
      level.zombie_neptune zombie_neptune_metabones::function_70c027ae72258c9e(NEPTUNE.var_d3d7531d1063bbb9, "<dev string:xb02>");
      break;
    case #"hash_aff144b88fd25411":
      level.zombie_neptune zombie_neptune_metabones::function_70c027ae72258c9e(NEPTUNE.var_d3d7531d1063bbb9, "<dev string:xb29>");
      break;
    case #"hash_386a21cfae52e026":
      level.zombie_neptune zombie_neptune_metabones::function_70c027ae72258c9e(NEPTUNE.var_d3d7531d1063bbb9, "<dev string:xb54>");
      break;
    case #"hash_aa32b247c2f2320b":
      NEPTUNE.var_e9ec04918feedc6 = (NEPTUNE.var_e9ec04918feedc6 + 1) % NEPTUNE.var_d5052deab7289da6.size;
      NEPTUNE.var_d3d7531d1063bbb9 = NEPTUNE.var_d5052deab7289da6[NEPTUNE.var_e9ec04918feedc6];
      break;
    default:
      return;
  }
}

function private function_affa0fd155242964() {
  self notify(#"hash_a067eebc74ae2600");
  self endon(#"hash_a067eebc74ae2600");

  if(!level.zombie_neptune) {
    return;
  }

  level endon(#"game_ended");
  level endon(#"hash_d535d22003bb2fc4");
  level.zombie_neptune endon(#"death");
  metabones_def = metabone::get_metabones_def(level.zombie_neptune.metabones.bundle_name);

  while(true) {
    foreach(metabone in metabones_def.metabones) {
      state_name = level.zombie_neptune metabone::function_81906360882441d4(metabone.name);

      if(state_name == "<dev string:xb7a>") {
        continue;
      }

      tagname = metabone.tags[0].tagname;
      origin = level.zombie_neptune gettagorigin(tagname);

      if(level.zombie_neptune.var_cf371dcf33e0228f == metabone.name) {
        function_b2955304e5aeb5a6(origin, 5, 5, 0, (1, 1, 1), 0, 1);
        continue;
      }

      sphere(origin, 5, (1, 1, 1), 0, 1);
    }

    waitframe();
  }
}

function private function_64f03d61bbd36d33() {
  devgui::function_3f8a26ec96988e80("<dev string:xb84>", @ "hash_d194b6bbd6092732");

  if(getdvarint(@ "hash_d194b6bbd6092732", 0)) {
    level thread function_ee2e5211a3b8991f();
    return;
  }

  level notify(#"hash_4e024b13bda029ff");
}

function private function_ee2e5211a3b8991f() {
  self notify(#"hash_388db5362b263cb7");
  self endon(#"hash_388db5362b263cb7");

  if(!level.zombie_neptune) {
    return;
  }

  level endon(#"game_ended");
  level endon(#"hash_4e024b13bda029ff");
  level.zombie_neptune endon(#"death");
  settings = level.zombie_neptune.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;

  while(true) {
    var_9ecde0164eb581cc = level.zombie_neptune.var_9ecde0164eb581cc;

    if(var_9ecde0164eb581cc) {
      draw_circle(var_9ecde0164eb581cc.origin, settings.var_b81e965f6476a2af);
    }

    waitframe();
  }
}

function function_f637342ecae011ad() {
  devgui::function_3f8a26ec96988e80("<dev string:xb9f>", @ "hash_28da906bd9ba80e2");

  if(getdvarint(@ "hash_28da906bd9ba80e2", 0)) {
    level thread function_a3546fecf56caa49();
    return;
  }

  level notify(#"hash_ab31b557b1b788e9");
}

function private function_a3546fecf56caa49() {
  self notify(#"hash_618ec1d99223f1bc");
  self endon(#"hash_618ec1d99223f1bc");

  if(!level.zombie_neptune) {
    return;
  }

  level endon(#"game_ended");
  level endon(#"hash_ab31b557b1b788e9");
  level.zombie_neptune endon(#"death");
  settings = level.zombie_neptune.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;

  while(true) {
    var_f15362ce3bea8fbe = level.zombie_neptune.origin;

    if(var_f15362ce3bea8fbe) {
      draw_circle(var_f15362ce3bea8fbe, settings.var_e363b985435a2de6);
    }

    waitframe();
  }
}

function function_8f610e802e1f0aa0(params) {
  if(!level.zombie_neptune || !isDefined(params[0]) || params.size > 1) {
    return;
  }

  NEPTUNE = level.zombie_neptune;

  if(!level.var_2957f584a65f3482) {
    level.var_2957f584a65f3482 = [];

    foreach(behavior, value in NEPTUNE.var_157122fd854d543d) {
      level.var_2957f584a65f3482[behavior] = value.var_5e0cc036603c881d;
    }
  }

  if(params[0] != "<dev string:xbc1>") {
    NEPTUNE function_786bb6aa1b76c7ee("<dev string:xbc9>", 0);
    NEPTUNE function_786bb6aa1b76c7ee("<dev string:xbdf>", 0);

    foreach(behavior, value in NEPTUNE.var_157122fd854d543d) {
      if(behavior == "<dev string:xbf4>") {
        continue;
      }

      value.var_5e0cc036603c881d = 999999;
      value.var_5a4e1b29b5d9d41a = gettime();
    }
  } else {
    foreach(behavior, value in NEPTUNE.var_157122fd854d543d) {
      value.var_5e0cc036603c881d = level.var_2957f584a65f3482[behavior];
      value.var_5a4e1b29b5d9d41a = gettime();
    }
  }

  NEPTUNE function_786bb6aa1b76c7ee("<dev string:xbc9>", 1);
  NEPTUNE function_786bb6aa1b76c7ee("<dev string:xbdf>", 1);
  NEPTUNE function_786bb6aa1b76c7ee("<dev string:xa0f>", 1);

  switch (params[0]) {
    case #"hash_d8108ea2b5d414f3":
      NEPTUNE clearbtgoal(0);
      break;
    case #"hash_8054bf81a1329aec":
      NEPTUNE setbtgoalpos(0, NEPTUNE.enemy.origin);
      NEPTUNE setbtgoalRadius(0, 32);
      break;
    case #"hash_c867f472f95fd32d":
      NEPTUNE function_786bb6aa1b76c7ee("<dev string:xbc9>", 1);
      NEPTUNE function_786bb6aa1b76c7ee("<dev string:xbdf>", 0);
      break;
    case #"hash_9f8d243e9e31bac4":
      NEPTUNE function_786bb6aa1b76c7ee("<dev string:xbdf>", 1);
      NEPTUNE function_786bb6aa1b76c7ee("<dev string:xbc9>", 0);
      break;
    case #"hash_bf53316041624d3c":
      NEPTUNE.var_157122fd854d543d["<dev string:xbf4>"].var_5e0cc036603c881d = 1;
      NEPTUNE.var_157122fd854d543d["<dev string:xc47>"].var_5e0cc036603c881d = 1;
      break;
    case #"hash_f444cc9906bb580a":
      NEPTUNE function_786bb6aa1b76c7ee("<dev string:xbdf>", 0);
    case #"hash_b3ea28629134a559":
      NEPTUNE.var_157122fd854d543d["<dev string:xbf4>"].var_5e0cc036603c881d = 1;
      NEPTUNE.var_157122fd854d543d["<dev string:xc74>"].var_5e0cc036603c881d = 1;
      break;
    case #"hash_c0a19c237234e6df":
      NEPTUNE.var_157122fd854d543d["<dev string:xbf4>"].var_5e0cc036603c881d = 1;
      NEPTUNE.var_157122fd854d543d["<dev string:xa6b>"].var_5e0cc036603c881d = 1;
      break;
    case #"hash_5f39d019572500bb":
      NEPTUNE function_786bb6aa1b76c7ee("<dev string:xbc9>", 0);
      NEPTUNE function_786bb6aa1b76c7ee("<dev string:xbdf>", 0);
      NEPTUNE function_786bb6aa1b76c7ee("<dev string:xa0f>", 0);
      break;
    default:
      return;
  }
}

function private function_2379ead26ddbc1c5() {
  if(!level.zombie_neptune) {
    return;
  }

  NEPTUNE = level.zombie_neptune;

  if(!isDefined(NEPTUNE.enemy)) {
    return;
  }

  NEPTUNE orientmode("<dev string:xc90>", vectortoyaw(NEPTUNE.enemy.origin - NEPTUNE.origin), 1);
}

function private function_53afd4df57cba74c(params) {
  if(!level.zombie_neptune || !isDefined(params[0])) {
    return;
  }

  NEPTUNE = level.zombie_neptune;

  switch (params[0]) {
    case #"hash_c1bea00dd02e1176":
      [var_5e6c943059841870, pitch] = NEPTUNE zombie_neptune::function_453044a736fb459a();

      if(var_5e6c943059841870) {
        NEPTUNE function_a8fe8d86843b9cee(pitch);
        NEPTUNE thread zombie_neptune::function_eb795cc900b505bd();
      }

      break;
    default:
      return;
  }
}

function private function_373d78ce9d6d773d() {
  if(!level.zombie_neptune) {
    return;
  }

  NEPTUNE = level.zombie_neptune;
  NEPTUNE.health = 1;
  NEPTUNE.var_c1a14ef3b76e22c5 = 3;
  NEPTUNE utility::ent_flag_set("<dev string:xca7>");
  NEPTUNE notify(#"hash_7b331537b02c28cd");
}

function private function_3669f31914ed1eeb() {
  if(!level.zombie_neptune) {
    return;
  }

  NEPTUNE = level.zombie_neptune;
  NEPTUNE asm::function_d82cb83c9c260d49(1);
  NEPTUNE asm::asm_setmoveplaybackrate(1);
}

function private function_aa7d42f20deaf4f5() {
  if(!level.zombie_neptune) {
    return;
  }

  NEPTUNE = level.zombie_neptune;
  NEPTUNE zombie_neptune_metabones::function_2d3088008b607d2e();
}

function private draw_circle(loc, radius) {
  var_b99106553343e31f = loc;
  numpoints = 16;

  for(i = 0; i < numpoints; i++) {
    angle = 360 / numpoints * i;
    x = var_b99106553343e31f[0] + radius * cos(angle);
    y = var_b99106553343e31f[1] + radius * sin(angle);
    var_d5bf278301181b76 = 360 / numpoints * (i + 1) % numpoints;
    var_86ac037c55b7aa5 = var_b99106553343e31f[0] + radius * cos(var_d5bf278301181b76);
    var_86abf37c55b7872 = var_b99106553343e31f[1] + radius * sin(var_d5bf278301181b76);

    line((x, y, var_b99106553343e31f[2]), (var_86ac037c55b7aa5, var_86abf37c55b7872, var_b99106553343e31f[2]), (1, 1, 1), 1, 1);
  }
}

# /