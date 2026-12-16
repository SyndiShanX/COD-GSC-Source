/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6ffb3e863b0e994b.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_762e73cd6088bff;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\armor;

#namespace namespace_c5927d522a60f914;

function private autoexec __init__system__() {
  system::register(#"hash_600557af2e4ea341", undefined, undefined, &function_15c61945be0d15a9);
}

function function_15c61945be0d15a9() {
  if(!level.var_1dff0459b58198e9) {
    return;
  }

  callback::add("on_frenzied_guard_start", &on_frenzied_guard_start);
  callback::add("on_frenzied_guard_end", &on_frenzied_guard_end);
  callback::add(#"player_damaged", &function_e81812360b62df89);
  callback::add(#"player_disconnect", &function_f22b867628897c05);
  callback::add("end_group_frenzy", &function_f22b867628897c05);

  if(isDefined(level.zombie_augments[#"frenzied_guard_retribution"])) {
    var_d6520b634d8a9b5d = level.zombie_augments[#"frenzied_guard_retribution"].var_9c428a695fb1a65c;

    if(isDefined(var_d6520b634d8a9b5d)) {
      level._effect["frenzied_retribution_fx"] = loadfxasset(var_d6520b634d8a9b5d);
    }
  }
}

function on_frenzied_guard_start(sparams) {
  thread function_448f8d85c24776bd();

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frenzied_guard_fists_of_frenzy")) {
    thread function_2c005fa2be240c38();
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frenzied_guard_high_defense")) {
    self.var_b383d46f0fbe700 = level.zombie_augments[#"frenzied_guard_high_defense"].var_b383d46f0fbe700 ?? 150;
    self.var_638eb8a47c8ee352 = level.zombie_augments[#"frenzied_guard_high_defense"].var_b383d46f0fbe700 ?? 150;
    self.var_8c594113e8ed3d60 = 1;
    armor::setarmoromnvars();
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frenzied_guard_frenzy_fire")) {
    perk::giveperk("specialty_ammodrainsfromstockfirst");
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frenzied_guard_retribution")) {
    if(self getscriptableparthasstate("frenzied_guard_retribution_fx", "frenzied_guard_retribution_on")) {
      self setscriptablepartstate("frenzied_guard_retribution_fx", "frenzied_guard_retribution_on");
    }

    thread function_6d9e6cf8e7e41be6();
    thread function_d33b980f2040a642();
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frenzied_guard_phalanx")) {
    thread function_89ea5ccfe8b6dac3();
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frenzied_guard_rally")) {
    var_d25d448f9a7013f3 = level.zombie_augments[#"frenzied_guard_rally"].var_8b6258aded194a23;
    nearbyplayers = getplayersinradius(self.origin, var_d25d448f9a7013f3, undefined, undefined, undefined, self.team);

    foreach(player in nearbyplayers) {
      var_f701773818298fb4 = 1;

      if(utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
        var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](self, player);
      }

      if(!var_f701773818298fb4) {
        continue;
      }

      if(player != self && player getscriptableparthasstate("frenzied_guard_rally_fx", "frenzied_guard_rally_on")) {
        player setscriptablepartstate("frenzied_guard_rally_fx", "frenzied_guard_rally_on");
        player thread function_6d9e6cf8e7e41be6();
      }

      player armor::setarmorhealth(player.maxarmorhealth);
    }
  }
}

function private function_6d9e6cf8e7e41be6() {
  self endon(#"death_or_disconnect");
  waitframe();

  if(self getscriptableparthasstate("frenzied_guard_rally_fx", "frenzied_guard_rally_off")) {
    self setscriptablepartstate("frenzied_guard_rally_fx", "frenzied_guard_rally_off");
  }

  if(self getscriptableparthasstate("frenzied_guard_retribution_fx", "frenzied_guard_retribution_off")) {
    self setscriptablepartstate("frenzied_guard_retribution_fx", "frenzied_guard_retribution_off");
  }
}

function on_frenzied_guard_end(sparams) {
  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frenzied_guard_fists_of_frenzy")) {
    thread function_ca28f6328bcd8fe();
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frenzied_guard_high_defense")) {
    self.var_b383d46f0fbe700 = undefined;
    self.var_638eb8a47c8ee352 = undefined;
    self.var_8c594113e8ed3d60 = undefined;
    armor::setarmoromnvars();
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frenzied_guard_frenzy_fire")) {
    perk::removeperk("specialty_ammodrainsfromstockfirst");
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frenzied_guard_phalanx") && isDefined(self.var_77cb3def72f91ae8)) {
    foreach(player in self.var_77cb3def72f91ae8) {
      if(player.var_532710ae5158b6ee) {
        self.var_77cb3def72f91ae8 = arrayremove(self.var_77cb3def72f91ae8, player);
        player.var_532710ae5158b6ee = undefined;

        if(!player.var_7d350d2e70aa4736) {
          player thread function_8a8cdc66f0a3c19(0);
          player notify(#"end_frenzied_guard");
          player.var_583538479d44ba84 = undefined;
        }
      }
    }

    self.var_77cb3def72f91ae8 = undefined;
  }
}

function private function_d33b980f2040a642() {
  self endon(#"death_or_disconnect", #"end_frenzied_guard");
  range = level.zombie_augments[#"frenzied_guard_retribution"].var_412c2d809adca770 ?? 120;
  var_2b5d1dc7ccc7c88 = level.zombie_augments[#"frenzied_guard_retribution"].var_e2079785ee31994b ?? 0.5;
  zombies = getaiarrayinradius(self.origin, range);

  if(utility::issharedfuncdefined(#"zm", #"hash_275603844e04e7ac")) {
    zombies = level[[utility::getsharedfunc(#"zm", #"hash_275603844e04e7ac")]](zombies, self);
  }

  if(zombies.size > 0) {
    round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
    zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
    damage = zombie_base_health * var_2b5d1dc7ccc7c88;

    foreach(zombie in zombies) {
      if(zombie.aicategory == "normal") {
        zombie zombie_knockdown::function_6fc167d4a3590991(self.origin);
      }

      self playRumbleOnEntity("damage_light");
      self earthquakeforplayer(0.2, 1, self.origin, 100);

      if(zombie.health - damage <= 0) {
        zombie.var_6b1845284e358d3e = 1;
        zombie.forceannihilate = 1;
      }

      zombie dodamage(damage, self.origin, self, self, "MOD_UNKNOWN", "<explicitweaponnone>", "none", undefined, 1073807360);
      wait level.framedurationseconds ?? 0.2;
    }
  }
}

function private function_8a8cdc66f0a3c19(var_65f3080f33f341b1 = 0) {
  self endon(#"death_or_disconnect");
  utility::ent_flag_init("frenzied_guard_active");

  if(var_65f3080f33f341b1) {
    utility::ent_flag_set("frenzied_guard_active");
    self.var_532710ae5158b6ee = 1;
    postfxbundle = level.var_926e98bf69477553["super_frenzied_guard"].var_6a566dda6f666c3b;
    pbgpostfxbundlestart(self, postfxbundle);
    waitframe();

    if(isalive(self)) {
      self setscriptablepartstate("frenzied_guard_fx", "super_fx_on", 0);
    }

    return;
  }

  postfxbundle = level.var_926e98bf69477553["super_frenzied_guard"].var_6a566dda6f666c3b;
  pbgpostfxbundleend(self, postfxbundle);
  self setscriptablepartstate("frenzied_guard_fx", "super_fx_deactivate", 0);
  utility::ent_flag_clear("frenzied_guard_active");
  self.var_532710ae5158b6ee = undefined;
}

function function_448f8d85c24776bd() {
  self notify(#"hash_200dc0c7dc620be6");
  self endon(#"hash_200dc0c7dc620be6");
  level endon(#"game_ended");
  str_team = self.team;
  wait 60;

  foreach(player in level.players) {
    if(str_team == player.team && player.var_532710ae5158b6ee) {
      player function_8a8cdc66f0a3c19(0);
    }
  }
}

function function_f22b867628897c05(sparams) {
  self notify(#"hash_e89387d3e5b5b15");
  self endon(#"hash_e89387d3e5b5b15");

  if(utility::ent_flag("frenzied_guard_active") && utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frenzied_guard_phalanx")) {
    n_radius = level.zombie_augments[#"frenzied_guard_phalanx"].var_2ff67af3f7f78f11 ?? 500;
    n_radius *= n_radius;

    foreach(player in level.players) {
      if(self == player || self.team != player.team) {
        continue;
      }

      if(player.var_7d350d2e70aa4736) {
        continue;
      }

      var_f701773818298fb4 = 1;

      if(utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
        var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](self, player);
      }

      if(!var_f701773818298fb4) {
        continue;
      }

      if(distance2dsquared(player.origin, self.origin) < n_radius) {
        var_8d4cf03064de35af = 1;

        if(player.var_532710ae5158b6ee) {
          foreach(other_player in level.players) {
            if(player == other_player || self.team != other_player.team) {
              continue;
            }

            if(distance2dsquared(player.origin, other_player.origin) < n_radius && other_player.var_7d350d2e70aa4736 && !player::isinlaststand(other_player) && other_player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frenzied_guard_phalanx")) {
              var_f701773818298fb4 = 1;

              if(utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
                var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](other_player, player);
              }

              if(var_f701773818298fb4) {
                var_8d4cf03064de35af = 0;
                break;
              }
            }
          }
        }

        if(var_8d4cf03064de35af) {
          player thread function_8a8cdc66f0a3c19(0);
          player notify(#"end_frenzied_guard");
          player.var_532710ae5158b6ee = undefined;
        }
      }
    }
  }
}

function private function_89ea5ccfe8b6dac3() {
  self endon(#"death_or_disconnect", #"end_frenzied_guard");
  n_radius = level.zombie_augments[#"frenzied_guard_phalanx"].var_2ff67af3f7f78f11 ?? 500;
  n_radius *= n_radius;
  self.var_77cb3def72f91ae8 = [];

  while(true) {
    foreach(player in level.players) {
      if(player == self || self.team != player.team) {
        continue;
      }

      var_f701773818298fb4 = 1;

      if(utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
        var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](self, player);
      }

      if(!var_f701773818298fb4) {
        continue;
      }

      if(distance2dsquared(player.origin, self.origin) <= n_radius) {
        if(!player.var_532710ae5158b6ee) {
          if(!player.var_7d350d2e70aa4736) {
            self.var_77cb3def72f91ae8[self.var_77cb3def72f91ae8.size] = player;
            player.var_532710ae5158b6ee = 1;
            player thread function_8a8cdc66f0a3c19(1);
            player.var_583538479d44ba84 = self;
          }
        }

        continue;
      }

      if(player.var_532710ae5158b6ee) {
        self.var_77cb3def72f91ae8 = arrayremove(self.var_77cb3def72f91ae8, player);
        player.var_532710ae5158b6ee = undefined;
        player.var_583538479d44ba84 = undefined;

        if(!player.var_7d350d2e70aa4736) {
          player thread function_8a8cdc66f0a3c19(0);
          player notify(#"end_frenzied_guard");
        }
      }
    }

    wait 0.1;
  }
}

function private function_57484f934fb86683(zombie) {
  self endon(#"death_or_disconnect");
  waitframe();

  if(isPlayer(self) && isalive(zombie)) {
    var_2b5d1dc7ccc7c88 = level.zombie_augments[#"frenzied_guard_retribution"].var_e2079785ee31994b ?? 0.5;
    round_difficulty = zombie zombie_utils::function_4bf8f8029470b1a();
    zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
    damage = int(zombie_base_health * var_2b5d1dc7ccc7c88);
    damage++;

    if(zombie.aicategory == "normal") {
      zombie zombie_knockdown::function_6fc167d4a3590991(self.origin);
    }

    self playRumbleOnEntity("damage_light");
    self earthquakeforplayer(0.2, 1, self.origin, 100);

    if(zombie.health - damage <= 0) {
      zombie.var_6b1845284e358d3e = 1;
      zombie.forceannihilate = 1;
    }

    zombie dodamage(damage, self.origin, self, self, "MOD_UNKNOWN", "<explicitweaponnone>", "none", undefined, 1073807360);
  }
}

function private function_e81812360b62df89(sparams) {
  if(isPlayer(self) && sparams.eattacker.type == "zombie" && isalive(sparams.eattacker) && sparams.smeansofdeath == "MOD_MELEE") {
    if(utility::ent_flag("frenzied_guard_active") && utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frenzied_guard_retribution")) {
      if(self getscriptableparthasstate("frenzied_guard_retribution_fx", "frenzied_guard_retribution_hit")) {
        self setscriptablepartstate("frenzied_guard_retribution_fx", "frenzied_guard_retribution_hit");
      }

      if(isDefined(level._effect["frenzied_retribution_fx"])) {
        fxorigin = (sparams.eattacker.origin[0], sparams.eattacker.origin[1], sparams.eattacker.origin[2] + 48);
        playFX(utility::getfx("frenzied_retribution_fx"), fxorigin);
      }

      thread function_6d9e6cf8e7e41be6();
      thread function_57484f934fb86683(sparams.eattacker);
    }
  }
}

function private function_2c005fa2be240c38() {
  self.var_1ca6533426e9abfe = self getcurrentweapon();
  var_38c25d2d0c521299 = level.defaultfist ?? "t10_me_fists";

  if(!self hasweapon(var_38c25d2d0c521299)) {
    self giveweapon(var_38c25d2d0c521299);
  }

  self switchtoweaponimmediate(var_38c25d2d0c521299);
  val::set("frenzied_guard_augment", "weapon_switch", 0);
  val::set("frenzied_guard_augment", "disallow_loot_but_auto_loot", 1);
  self.var_432159241a2f9367 = 1;
  self.var_e830497a1d286f74 = 1;
  self.var_fb567d2e89888013 = 1;
}

function private function_ca28f6328bcd8fe() {
  var_38c25d2d0c521299 = level.defaultfist ?? "t10_me_fists";

  if(self hasweapon(var_38c25d2d0c521299)) {
    self takeweapon(var_38c25d2d0c521299);
  }

  val::reset("frenzied_guard_augment", "weapon_switch");
  val::reset("frenzied_guard_augment", "disallow_loot_but_auto_loot");

  if(!player::isinlaststand(self)) {
    if(isweapon(self.var_1ca6533426e9abfe)) {
      var_20231d0ef435c90e = self.var_1ca6533426e9abfe;
    } else {
      [var_20231d0ef435c90e] = self getweaponslistprimaries();
    }

    self switchtoweaponimmediate(var_20231d0ef435c90e);
  }

  self.var_1ca6533426e9abfe = undefined;
  self.var_432159241a2f9367 = undefined;
  self.var_e830497a1d286f74 = undefined;
  self.var_fb567d2e89888013 = undefined;
}