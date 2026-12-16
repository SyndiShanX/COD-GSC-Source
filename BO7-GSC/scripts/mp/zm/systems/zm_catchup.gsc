/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\zm_catchup.gsc
************************************************/

#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\currency.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\br\gametypes\br_utility.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\values;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_8320e993a3b332ba;

function private autoexec __init__system__() {
  system::register(#"hash_6b754a94af4faab9", undefined, &function_2b521ec27d0c6741, undefined);
}

function function_2b521ec27d0c6741() {
  level.var_1e8e09906d2bd601 = ["legendary": 4, "epic": 3, "rare": 2, "uncommon": 1, "common": 0];

  if(isDefined(level.gametypebundle.var_41f4169e3d0db197)) {
    level.var_41f4169e3d0db197 = getscriptbundle(level.gametypebundle.var_41f4169e3d0db197);
  }

  callback::add(#"player_spawned", &on_player_spawned);
  callback::add("on_weapon_rarity_set_complete", &function_530fe753f5d2e239);
}

function function_530fe753f5d2e239(params) {
  if(params.rarity > 0 && params.weapon == self.var_cc1262e66dbb1c79) {
    self.var_44a573102b9347fc = 1;
  }
}

function on_player_spawned(params) {
  self endon(#"death_or_disconnect");

  if(!level.var_41e82ca9c2b4c55a) {
    val::reset_all("zm_death");
  }

  self.var_5359a18f7e5dc0da = 1;
  self.var_de7f96341fb651b = 0;
  var_25ae27b41cf068ae = istrue(self.var_5c81ab2cabcc273f);
  var_f01f3b644c61c1b5 = self.var_282313ba8fafa8c6 && !self.var_18232bd9949055ad;

  if(var_f01f3b644c61c1b5) {
    if(namespace_af5a2e4a7277c1d::function_ea92f88903bc485()) {
      self.var_18232bd9949055ad = 1;
      return;
    }
  }

  if(var_25ae27b41cf068ae || var_f01f3b644c61c1b5) {
    function_776ea929d9ed80e0(var_f01f3b644c61c1b5);

    if(var_f01f3b644c61c1b5) {
      self.var_18232bd9949055ad = 1;
    }

    if(!self.var_dd1463085e5c5240) {
      self.ammo_mod = [];
      self setclientomnvar("ui_pap_current_ammomod", 0);
      self.var_66c0acd81fb4e585 = [];
      self setclientomnvar("ui_pap_current_level", 0);
    }
  }

  self.br_iseliminated = undefined;
  br_public::function_7813786b92d850ff(0);
  self.var_25765b441347c2a9 = undefined;
  br_utility::updateplayereliminatedomnvar();
  br_public::setplayerdownedextrainfo(0);
  br_public::setplayerbeingrevivedextrainfo(0);
  laststand::updatesquadmemberlaststandreviveprogress(self, self, 0, 1);
  self.var_dd1463085e5c5240 = undefined;
}

function function_776ea929d9ed80e0(var_f01f3b644c61c1b5) {
  if(var_f01f3b644c61c1b5) {
    function_6fe532bf37ebd186();
  } else {
    var_beaf86dcc49cca69 = currency::get_currency_amount(#"salvage");
    var_d0f404e9d508eca2 = currency::get_currency_amount(#"essence");
    var_4d28a677da01864d = var_beaf86dcc49cca69 * 0.1;
    var_51016f7c238761f6 = int(var_beaf86dcc49cca69 - var_4d28a677da01864d);

    if(var_51016f7c238761f6 % 50 != 0) {
      var_51016f7c238761f6 -= var_51016f7c238761f6 % 50;
    }

    currency::set_currency_amount(#"salvage", var_51016f7c238761f6);
    var_8451f3c367807876 = var_d0f404e9d508eca2 * 0.1;
    var_edb708b0bb8c1af9 = int(var_d0f404e9d508eca2 - var_8451f3c367807876);

    if(var_edb708b0bb8c1af9 % 5 != 0) {
      var_edb708b0bb8c1af9 -= var_edb708b0bb8c1af9 % 5;
    }

    currency::set_currency_amount(#"essence", var_edb708b0bb8c1af9);
    function_6928fc2b96376731();
  }

  function_c4e1d3dc45df124e();
  thread function_29aa1f7917a28584();
  thread function_756dfda4109762ac();
  self notify(#"hash_1c53d63615674119");
}

function function_c4e1d3dc45df124e() {
  round_number = zm_utility::get_round_number();
  var_beaf86dcc49cca69 = currency::get_currency_amount(#"salvage");

  if(round_number >= 1 && round_number <= 5) {
    salvage = level.var_41f4169e3d0db197.var_ce3af7acb578216d ?? 100;
    salvage = (round_number - 1) * salvage;

    if(var_beaf86dcc49cca69 < salvage) {
      currency::set_currency_amount(#"salvage", salvage, "respawn");
    }

    return;
  }

  if(round_number >= 6 && round_number <= 10) {
    salvage = level.var_41f4169e3d0db197.var_86acadfd26783a1a ?? 200;
    salvage = (round_number - 5) * salvage;

    if(var_beaf86dcc49cca69 < salvage) {
      currency::set_currency_amount(#"salvage", salvage, "respawn");
    }

    return;
  }

  if(round_number >= 11 && round_number <= 20) {
    salvage = level.var_41f4169e3d0db197.var_f934d71f53fc6345 ?? 200;
    salvage = (round_number - 10) * salvage;

    if(var_beaf86dcc49cca69 < salvage) {
      currency::set_currency_amount(#"salvage", salvage, "respawn");
    }

    return;
  }

  if(round_number >= 21 && round_number <= 30) {
    salvage = level.var_41f4169e3d0db197.var_5cdba8b9f09ea73 ?? 500;
    salvage = (round_number - 20) * salvage;

    if(var_beaf86dcc49cca69 < salvage) {
      currency::set_currency_amount(#"salvage", salvage, "respawn");
    }

    return;
  }

  if(round_number >= 31) {
    salvage = level.var_41f4169e3d0db197.var_8f4bef9a8a38f57c ?? 1000;

    if(var_beaf86dcc49cca69 < salvage) {
      currency::set_currency_amount(#"salvage", salvage, "respawn");
    }
  }
}

function function_6928fc2b96376731() {
  round_number = zm_utility::get_round_number();
  var_d0f404e9d508eca2 = currency::get_currency_amount(#"essence");

  if(round_number >= 2 && round_number <= 7) {
    Essence = level.var_41f4169e3d0db197.var_e0ed4fd0c8205580 ?? 500;
    Essence = (round_number - 1) * Essence;

    if(var_d0f404e9d508eca2 < Essence) {
      currency::set_currency_amount(#"essence", Essence, "respawn");
    }

    return;
  }

  if(round_number >= 8 && round_number <= 10) {
    Essence = level.var_41f4169e3d0db197.var_1ba4d14d812f4edc ?? 1000;
    Essence = (round_number - 4) * Essence;

    if(var_d0f404e9d508eca2 < Essence) {
      currency::set_currency_amount(#"essence", Essence, "respawn");
    }

    return;
  }

  if(round_number >= 11 && round_number <= 27) {
    Essence = level.var_41f4169e3d0db197.var_8b1f40f6a90ce620 ?? 1000;
    Essence = (round_number - 2) * Essence;

    if(var_d0f404e9d508eca2 < Essence) {
      currency::set_currency_amount(#"essence", Essence, "respawn");
    }

    return;
  }

  if(round_number >= 28) {
    Essence = level.var_41f4169e3d0db197.var_4e32206285a7bf2 ?? 25000;

    if(var_d0f404e9d508eca2 < Essence) {
      currency::set_currency_amount(#"essence", Essence, "respawn");
    }
  }
}

function function_6fe532bf37ebd186() {
  round_number = zm_utility::get_round_number();

  if(round_number <= 1) {
    Essence = level.var_41f4169e3d0db197.var_f8825463ceb96b26 ?? 500;
    currency::set_currency_amount(#"essence", Essence, "hotjoin");
    return;
  }

  if(round_number >= 2 && round_number <= 5) {
    Essence = level.var_41f4169e3d0db197.var_3d6cb8aba5bee1f1 ?? 500;
    Essence = round_number * Essence;
    currency::set_currency_amount(#"essence", Essence, "hotjoin");
    return;
  }

  if(round_number >= 6 && round_number <= 10) {
    Essence = level.var_41f4169e3d0db197.var_ad661f3c7b03bcf3 ?? 1000;
    Essence = (round_number - 3) * Essence;
    currency::set_currency_amount(#"essence", Essence, "hotjoin");
    return;
  }

  if(round_number >= 11 && round_number <= 27) {
    Essence = level.var_41f4169e3d0db197.var_f9776a2179937e3f ?? 1000;
    Essence = (round_number - 2) * Essence;
    currency::set_currency_amount(#"essence", Essence, "hotjoin");
    return;
  }

  if(round_number >= 28) {
    Essence = level.var_41f4169e3d0db197.var_9a2f875fcab887c1 ?? 25000;
    currency::set_currency_amount(#"essence", Essence, "hotjoin");
  }
}

function function_756dfda4109762ac() {
  self endon(#"death_or_disconnect");

  while(self.var_44a573102b9347fc) {
    if(isDefined(self.var_cc1262e66dbb1c79) && self hasweapon(self.var_cc1262e66dbb1c79)) {
      var_a782e792c7399730 = function_833c44c792fc7c23();
      var_7fd2d1782a71a8bb = item_weapon::function_fb81bd2fe070faa6(self.var_cc1262e66dbb1c79);

      if(var_a782e792c7399730 > var_7fd2d1782a71a8bb) {
        item_weapon::function_40e1cbd0e1f47d1a(self.var_cc1262e66dbb1c79, var_a782e792c7399730);
      }

      break;
    }

    waitframe();
  }
}

function function_29aa1f7917a28584() {
  self endon(#"death_or_disconnect");

  while(true) {
    weapon = self getcurrentweapon();

    if(isDefined(weapon) && weapon.basename != "none") {
      var_a782e792c7399730 = function_833c44c792fc7c23();
      var_7fd2d1782a71a8bb = item_weapon::function_fb81bd2fe070faa6(weapon);

      if(var_a782e792c7399730 > var_7fd2d1782a71a8bb) {
        item_weapon::function_40e1cbd0e1f47d1a(weapon, var_a782e792c7399730);
      }

      self notify(#"weapon_catchup_done");
      break;
    }

    waitframe();
  }
}

function function_833c44c792fc7c23() {
  round_number = zm_utility::get_round_number();

  if(round_number <= 5) {
    rarity = level.var_41f4169e3d0db197.var_ef8c635a634bbdd6 ?? "common";
    return level.var_1e8e09906d2bd601[rarity];
  } else if(round_number >= 6 && round_number <= 10) {
    rarity = level.var_41f4169e3d0db197.var_8785fd895d1ec3f7 ?? "uncommon";
    return level.var_1e8e09906d2bd601[rarity];
  } else if(round_number >= 11 && round_number <= 15) {
    rarity = level.var_41f4169e3d0db197.var_6973dbd9dc1fed0a ?? "rare";
    return level.var_1e8e09906d2bd601[rarity];
  } else if(round_number >= 16 && round_number <= 20) {
    rarity = level.var_41f4169e3d0db197.var_a6a3e7caddeb187f ?? "rare";
    return level.var_1e8e09906d2bd601[rarity];
  } else if(round_number >= 21 && round_number <= 30) {
    rarity = level.var_41f4169e3d0db197.var_5cdf5b6d9117356c ?? "epic";
    return level.var_1e8e09906d2bd601[rarity];
  } else if(round_number >= 31) {
    rarity = level.var_41f4169e3d0db197.var_4830141955f6661b ?? "legendary";
    return level.var_1e8e09906d2bd601[rarity];
  }

  return 0;
}