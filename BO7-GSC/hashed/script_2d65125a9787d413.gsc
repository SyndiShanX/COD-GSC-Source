/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2d65125a9787d413.gsc
**********************************************/

#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\currency.gsc;
#using script_4ca4a30b15eb95bb;
#using script_734dce84c468439b;
#using script_762e73cd6088bff;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\damage;
#using scripts\mp\equipment;
#using scripts\mp\gametypes\common;
#using scripts\mp\weapons;

#namespace namespace_7176288e268a0bd8;

function private autoexec __init__system__() {
  system::register("specialty_staminup", undefined, &__init__, undefined);
}

function autoexec preinit() {
  level callback::add(#"register_perk", &function_706b5b7d9c0aa5e2);
}

function __init__() {
  level thread function_70d97c1615cd65d3();
}

function function_706b5b7d9c0aa5e2(params) {
  bundle = level.perkbundles["specialty_staminup"];

  if(!bundle) {
    return;
  }

  if(isfunction(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_staminup", &function_b9e3302f8827c198, &function_d2df0872161d97ce);
  }
}

function function_70d97c1615cd65d3() {
  if(!level.var_c86b662f976464a8) {
    return;
  }

  level endon(#"game_ended");
  level utility::flag_init("specialty_staminup" + "init_complete");
  level utility::flag_wait_all("StartGameTypeCallbackFinished", "zombie_perks_init_complete");
  str_currency = currency::function_445f3db498a93435("specialty_staminup");
  var_fcb7626c79b3c98f = currency::get_perk_machine_cost("specialty_staminup");
  level thread zombie_perks::function_a01321e09bcca843("specialty_staminup", str_currency, var_fcb7626c79b3c98f, &function_b9e3302f8827c198, &function_d2df0872161d97ce);
  level thread function_9d29784005227bc0();
  damage::function_53c615e576394a8e(&function_31435144bf20cacf);
  level utility::flag_set("specialty_staminup" + "init_complete");
  callback::add("on_zombie_ai_killed", &function_700076fbcf0ce6de);
}

function function_9d29784005227bc0() {
  waitframe();
  perks::registerscriptperk("specialty_zombies_lightweight", &function_ff794780938ce863, &function_a683e2e000a4d376);
}

function function_31435144bf20cacf(einflictor, eattacker, idamage, idflags, smeansofdeath, objweapon, vpoint, vdir, shitloc, psoffsettime) {
  if(zombie_perks::has_perk("specialty_staminup")) {
    if(self issprinting()) {
      if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"staminup_fire_walker")) {
        var_cdb96bbce7ee0146 = "none";

        if(utility::issharedfuncdefined(#"zombie", #"hash_c13524148c4a848b")) {
          var_cdb96bbce7ee0146 = utility::callsharedfunc(#"zombie", #"hash_c13524148c4a848b", objweapon, eattacker, smeansofdeath);
        }

        if(var_cdb96bbce7ee0146 == "fire" || smeansofdeath == "MOD_FIRE" || smeansofdeath == "MOD_RADIATION" || eattacker === self && smeansofdeath == "MOD_UNKNOWN") {
          return 0;
        }
      }
    }

    if(level.gamemodebundle.var_2d09ffdf1e6a201b) {
      if(self issupersprinting() || self issprinting()) {
        if(isDefined(eattacker) && eattacker != self && utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"staminup_slippery_target") && (smeansofdeath === "MOD_PROJECTILE" || smeansofdeath === "MOD_PROJECTILE_SPLASH" || smeansofdeath === "MOD_GRENADE" || smeansofdeath === "MOD_RIFLE_BULLET" || smeansofdeath === "MOD_PISTOL_BULLET" || smeansofdeath === "MOD_GRENADE_SPLASH")) {
          var_43ed35d0fad377c7 = level.zombie_augments[#"staminup_slippery_target"].var_74c1fa0fe24c4fd4 ?? 1;
          var_2afe547ecd98373b = int(idamage * var_43ed35d0fad377c7);
          idamage -= var_2afe547ecd98373b;

          if(idamage <= 0) {
            idamage = 1;
          }

          return idamage;
        }
      }
    } else if(self issupersprinting()) {
      if(isDefined(eattacker) && eattacker != self && utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"staminup_slippery_target") && (smeansofdeath === "MOD_PROJECTILE" || smeansofdeath === "MOD_PROJECTILE_SPLASH" || smeansofdeath === "MOD_GRENADE" || smeansofdeath === "MOD_RIFLE_BULLET" || smeansofdeath === "MOD_PISTOL_BULLET")) {
        var_43ed35d0fad377c7 = level.zombie_augments[#"staminup_slippery_target"].var_74c1fa0fe24c4fd4 ?? 1;
        var_2afe547ecd98373b = int(idamage * var_43ed35d0fad377c7);
        idamage -= var_2afe547ecd98373b;

        if(idamage <= 0) {
          idamage = 1;
        }

        return idamage;
      }
    }
  }

  return idamage;
}

function function_b9e3302f8827c198() {
  function_7069badc2a588f99();
}

function function_d2df0872161d97ce(var_d93428f5ff5cb05d, str_perk, str_result, var_e97a4f4962bc3f25) {
  function_db3680e01aa62c5f();
}

function function_7069badc2a588f99() {
  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"staminup_guns_up")) {
    perk::giveperk("specialty_fastsprintrecovery");
    perk::giveperk("specialty_sprintfire");
    perk::giveperk("specialty_sprintmelee");
    perk::giveperk("specialty_sprintads");
    perk::giveperk("specialty_sliding_ads");
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"staminup_footwork")) {
    thread function_3277adb84c3d80ce();
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"staminup_light_footed")) {
    self function_70576dbab4f88e19("sndlightfooted", 1);
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"staminup_endurance")) {
    if(level.gamemodebundle.var_2d09ffdf1e6a201b) {
      perk::giveperk("specialty_supersprint");
      perk::giveperk("specialty_longersprint");
    } else {
      perk::giveperk("specialty_longersprint");
    }
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"staminup_multitask")) {
    perk::giveperk("specialty_sprintoffhand");
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"staminup_stalker")) {
    thread function_e21837c98e512fb9();
  }

  zombie_perks::function_5d65c3d58cc084ec("specialty_staminup");
}

function function_db3680e01aa62c5f() {
  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"staminup_guns_up")) {
    perk::removeperk("specialty_fastsprintrecovery");
    perk::removeperk("specialty_sprintfire");
    perk::removeperk("specialty_sprintmelee");
    perk::removeperk("specialty_sprintads");
    perk::removeperk("specialty_sliding_ads");
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"staminup_light_footed")) {
    self function_70576dbab4f88e19("sndlightfooted", 0);
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"staminup_endurance")) {
    if(level.gamemodebundle.var_2d09ffdf1e6a201b) {
      perk::removeperk("specialty_supersprint");
      perk::removeperk("specialty_longersprint");
    } else {
      perk::removeperk("specialty_longersprint");
    }
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"staminup_multitask")) {
    perk::removeperk("specialty_sprintoffhand");
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"staminup_stalker")) {
    if(isDefined(self.var_2d0e74f429afe5a0["staminup_ads_speedup"])) {
      weapons::removeextramovespeed("staminup_ads_speedup");
      weapons::updatemovespeedscale();
    }
  }

  if(utility::issharedfuncdefined(#"zombie", #"hash_5b5c73998683a47") && utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"staminup_speed_boost")) {
    if(isDefined(self.var_2d0e74f429afe5a0["staminup_speed_boost"])) {
      weapons::removeextramovespeed("staminup_speed_boost");
      weapons::updatemovespeedscale();
    }
  }

  if(self.var_9084c9dafed9e838) {
    weapons::function_986fc44dada307f4("staminup_strafe_boost");
    weapons::updatemovespeedscale();
  }

  self.var_9084c9dafed9e838 = undefined;
  self notify(#"hash_804a732e1b048ba2");
  zombie_perks::function_25539251d02082("specialty_staminup");
}

function function_ff794780938ce863() {
  perkbundle = level.perkbundles["specialty_staminup"];
  var_8422f131d046ac11 = perkbundle.var_15bf096011c5614f ?? 0.05;
  weapons::addextramovespeed("specialty_staminup", var_8422f131d046ac11);

  if(!common::function_8ff835bf23198a0("specialty_staminup")) {
    common::function_ac4bf3256b2545e3("specialty_staminup", var_8422f131d046ac11);
  }

  weapons::updatemovespeedscale();
}

function function_a683e2e000a4d376() {
  weapons::removeextramovespeed("specialty_staminup");

  if(common::function_8ff835bf23198a0("specialty_staminup")) {
    common::function_d85a92c557ea5a52("specialty_staminup");
  }

  weapons::updatemovespeedscale();
}

function function_e21837c98e512fb9() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_804a732e1b048ba2");
  var_cd9788688eefb298 = level.zombie_augments[#"staminup_stalker"].var_823172a4c4a4b56b ?? 0;

  if(var_cd9788688eefb298 > 0) {
    while(isalive(self)) {
      if(self playerads() == 1 && !isDefined(self.var_2d0e74f429afe5a0["staminup_ads_speedup"])) {
        weapons::addextramovespeed("staminup_ads_speedup", var_cd9788688eefb298);

        if(!common::function_8ff835bf23198a0("staminup_ads_speedup")) {
          common::function_ac4bf3256b2545e3("staminup_ads_speedup", var_cd9788688eefb298);
        }

        weapons::updatemovespeedscale();
      } else if(self playerads() < 0.95) {
        if(isDefined(self.var_2d0e74f429afe5a0["staminup_ads_speedup"])) {
          weapons::removeextramovespeed("staminup_ads_speedup");

          if(common::function_8ff835bf23198a0("staminup_ads_speedup")) {
            common::function_d85a92c557ea5a52("staminup_ads_speedup");
          }

          weapons::updatemovespeedscale();
        }
      }

      waitframe();
    }
  }
}

function function_e68ae1adb512cc86() {
  self notify(#"hash_1dae422c67252a63");
  self endon(#"hash_1dae422c67252a63");
  self endon(#"death_or_disconnect");
  self endon(#"hash_804a732e1b048ba2");
  var_cd9788688eefb298 = level.zombie_augments[#"staminup_speed_boost"].var_ec54c47718d2b814 ?? 0;
  duration = level.zombie_augments[#"staminup_speed_boost"].var_78bab22b492826fb ?? 0;

  if(!isDefined(self.var_2d0e74f429afe5a0["staminup_speed_boost"])) {
    weapons::addextramovespeed("staminup_speed_boost", var_cd9788688eefb298);

    if(!common::function_8ff835bf23198a0("staminup_speed_boost")) {
      common::function_ac4bf3256b2545e3("staminup_speed_boost", var_cd9788688eefb298);
    }

    weapons::updatemovespeedscale();
    self playlocalsound(#"hash_aecc80fd10ef0070");
  }

  wait duration;

  if(isDefined(self.var_2d0e74f429afe5a0["staminup_speed_boost"])) {
    weapons::removeextramovespeed("staminup_speed_boost");

    if(common::function_8ff835bf23198a0("staminup_speed_boost")) {
      common::function_d85a92c557ea5a52("staminup_speed_boost");
    }

    weapons::updatemovespeedscale();
    self playlocalsound(#"hash_217277f8770373e5");
  }
}

function function_700076fbcf0ce6de(sparams) {
  if(isPlayer(sparams.eattacker) && isDefined(sparams.objweapon) && sparams.objweapon != level.weaponnone) {
    player = sparams.eattacker;
    weapon = sparams.objweapon;

    if(equipment_mp::function_65ff545a795c7f55(weapon) && !weapon::issuperweapon(weapon)) {
      if(player utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_staminup", #"staminup_speed_boost")) {
        player thread function_e68ae1adb512cc86();
      }
    }
  }
}

function private function_3277adb84c3d80ce() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_804a732e1b048ba2");
  self.var_9084c9dafed9e838 = 0;
  var_7a4cb333af50764e = 1 + (level.zombie_augments[#"staminup_footwork"].var_ec54c47718d2b814 ?? 0.05);

  while(true) {
    var_754b2498ad7d4231 = vectorNormalize(self getvelocity());
    playerforward = vectorNormalize(anglesToForward(self.angles));
    var_685dcddaa76d6f32 = vectordot(var_754b2498ad7d4231, playerforward);

    if(var_685dcddaa76d6f32 > 0.5) {
      if(self.var_9084c9dafed9e838) {
        weapons::function_986fc44dada307f4("staminup_strafe_boost");
        weapons::updatemovespeedscale();
        self.var_9084c9dafed9e838 = 0;
      }
    } else if(!self.var_9084c9dafed9e838) {
      weapons::function_4512b7715789e4cf("staminup_strafe_boost", var_7a4cb333af50764e);
      weapons::updatemovespeedscale();
      self.var_9084c9dafed9e838 = 1;
    }

    waitframe();
  }
}