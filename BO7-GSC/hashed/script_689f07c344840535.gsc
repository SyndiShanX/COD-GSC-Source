/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_689f07c344840535.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_2ed4478111b4ea41;
#using script_3a9d7a7cfee99885;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\damage;
#using scripts\mp\gametypes\common;
#using scripts\mp\laststand;
#using scripts\mp\playerhealth;
#using scripts\mp\utility\player;
#using scripts\mp\weapons;

#namespace namespace_23585c18652e3b96;

function private autoexec __init__system__() {
  system::register("specialty_quickrevive", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_942ac5e66c5eab55();
}

function function_942ac5e66c5eab55() {
  level endon(#"game_ended");
  level utility::flag_init("specialty_quickrevive" + "init_complete");
  level utility::flag_wait_all("StartGameTypeCallbackFinished", "zombie_perks_init_complete");
  str_currency = currency::function_445f3db498a93435("specialty_quickrevive");
  var_fcb7626c79b3c98f = currency::get_perk_machine_cost("specialty_quickrevive");
  level thread zombie_perks::function_a01321e09bcca843("specialty_quickrevive", str_currency, var_fcb7626c79b3c98f, &function_5e5121c18057263e, &function_cc34b623eb2864fc);
  playerhealth::function_d7d82c8b22e0a4fe(&function_1e3d062818e83473);
  damage::function_53c615e576394a8e(&function_7a277991fcdf30a9);
  callback::add(#"hash_8a9074faaf7b732f", &on_revived);
  callback::add(#"on_ai_killed", &function_676bd22c263aba1f);
  callback::add(#"player_laststand", &function_18b75b3d4b7779ad);
  level utility::flag_set("specialty_quickrevive" + "init_complete");
}

function function_7a277991fcdf30a9(einflictor, eattacker, idamage, idflags, smeansofdeath, objweapon, vpoint, vdir, shitloc, psoffsettime) {
  if(self.var_61c2b36afc797f3b) {
    return 0;
  }

  return idamage;
}

function on_revived(params) {
  reviver = params.reviver;

  if(isPlayer(reviver)) {
    if(utility::issharedfuncdefined(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb") && reviver utility::callsharedfunc(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb", "specialty_quickrevive") && utility::issharedfuncdefined(#"zombie", #"hash_5b5c73998683a47") && reviver utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"quick_revive_payback")) {
      if(utility::ent_flag("disable_player_heal_items")) {
        return;
      } else {
        reviver.var_61c2b36afc797f3b = 1;
        var_d8270e5376187e71 = level.zombie_augments[#"quick_revive_payback"].var_bd329a147b3e53b8 ?? 0;
        reviver thread function_3395fcae8e48c2b3(var_d8270e5376187e71);
        reviver.health = reviver.maxhealth;
        reviver utility::function_32b24db3127bff40("quick_revive_payback_fx", "payback_fx_on");
      }
    }

    if(utility::issharedfuncdefined(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb") && reviver utility::callsharedfunc(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb", "specialty_quickrevive") && utility::issharedfuncdefined(#"zombie", #"hash_5b5c73998683a47") && reviver utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"quick_revive_escape_plan")) {
      stunduration = level.zombie_augments[#"quick_revive_escape_plan"].var_15cbe29b2cfb8c5c ?? 1.75;
      var_29e6002bcbd21280 = level.zombie_augments[#"quick_revive_escape_plan"].var_652f227b708101fa ?? 256;
      duration = level.zombie_augments[#"quick_revive_escape_plan"].var_ca380a47a1121cec ?? 1;
      speedup = level.zombie_augments[#"quick_revive_escape_plan"].var_6f880eb5fce58e4b ?? 0;
      weapons::addextramovespeed("quick_revive_escape_plan", speedup);

      if(!common::function_8ff835bf23198a0("quick_revive_escape_plan")) {
        common::function_ac4bf3256b2545e3("quick_revive_escape_plan", speedup);
      }

      weapons::updatemovespeedscale();
      self playlocalsound("evt_perk_aug_revive_escapeplan_oneshot");
      reviver weapons::addextramovespeed("quick_revive_escape_plan", speedup);

      if(!reviver common::function_8ff835bf23198a0("quick_revive_escape_plan")) {
        reviver common::function_ac4bf3256b2545e3("quick_revive_escape_plan", speedup);
      }

      reviver weapons::updatemovespeedscale();
      reviver playlocalsound("evt_perk_aug_revive_escapeplan_oneshot");
      thread zombie_perks::function_a040bb411a7c8142("quick_revive_escape_plan_speed_down", 0);
      reviver thread zombie_perks::function_a040bb411a7c8142("quick_revive_escape_plan_speed_down", 0);
      thread quick_revive_escape_plan_speed_down(duration);
      reviver thread quick_revive_escape_plan_speed_down(duration);
    }

    callback::callback("perk_stats_track", {
      #stats: "revives", #var_ffc1674def575bfa: "specialty_quickrevive"});
  }

  if(level callback::exists("on_zombie_ai_damaged", &function_1cf7a38df626cd5f, self)) {
    level callback::remove("on_zombie_ai_damaged", &function_1cf7a38df626cd5f, self);
  }
}

function function_3395fcae8e48c2b3(duration) {
  self endon(#"disconnect");
  wait duration;
  self.var_61c2b36afc797f3b = undefined;
}

function quick_revive_escape_plan_speed_down(duration = 0) {
  self endon(#"disconnect");
  wait duration;
  self notify(#"quick_revive_escape_plan_speed_down");
  weapons::removeextramovespeed("quick_revive_escape_plan");

  if(common::function_8ff835bf23198a0("quick_revive_escape_plan")) {
    common::function_d85a92c557ea5a52("quick_revive_escape_plan");
  }

  weapons::updatemovespeedscale();
  waitframe();

  if(isPlayer(self) && isalive(self)) {
    self setscriptablepartstate("speed_line_camera", #"hash_727fa8029fc9305", 0);
  }
}

function function_5e5121c18057263e() {
  function_aba0250154600567();
}

function function_cc34b623eb2864fc(var_d93428f5ff5cb05d, str_perk, str_result, var_e97a4f4962bc3f25) {
  function_d716048582608e1d();
}

function function_aba0250154600567() {
  regendelay = level.perkbundles["specialty_quickrevive"].var_8791c6e735cec222 ?? 0.5;
  playerhealth::function_fd91e6d94cab77e7("regenDelayReduce_quickRevive", regendelay);
  zombie_perks::function_5d65c3d58cc084ec("specialty_quickrevive");
}

function function_d716048582608e1d() {
  self.var_57e1d1441440e957 = undefined;
  playerhealth::function_b1fb4d148779580e("regenDelayReduce_quickRevive");
  zombie_perks::function_25539251d02082("specialty_quickrevive");
}

function function_1e3d062818e83473(healthperframe) {
  var_5f80b8531e30f0d4 = undefined;
  return var_5f80b8531e30f0d4;
}

function private function_18b75b3d4b7779ad(params) {
  if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_quickrevive", #"quick_revive_last_chance")) {
    self.var_5004a58905df9270 = 0;
    level callback::add("on_zombie_ai_damaged", &function_1cf7a38df626cd5f, self);
  }
}

function private function_1cf7a38df626cd5f(params, attacker) {
  if(isPlayer(params.eattacker)) {
    if(params.eattacker != attacker) {
      return;
    }

    var_1b3eb30b79d38a4d = params.eattacker;
  } else if(isPlayer(attacker)) {
    if(isPlayer(params.eattacker.owner) && params.eattacker.owner != attacker) {
      return;
    }

    var_1b3eb30b79d38a4d = attacker;
  } else {
    return;
  }

  if(!var_1b3eb30b79d38a4d.inlaststand) {
    return;
  }

  if(!var_1b3eb30b79d38a4d utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_quickrevive", #"quick_revive_last_chance")) {
    return;
  }

  var_1b3eb30b79d38a4d.var_5004a58905df9270 += params.idamage;
  var_5940f6467e184a13 = level.zombie_augments[#"quick_revive_last_chance"].var_9f252b3464164e18 ?? 1;
  round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(var_1b3eb30b79d38a4d.origin);
  var_f1569c16a29ffcbf = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);

  if(var_1b3eb30b79d38a4d.var_5004a58905df9270 >= var_f1569c16a29ffcbf * var_5940f6467e184a13) {
    var_759047565b5a2b96 = 0;
    time = gettime();
    var_379b15bf0be5499f = var_1b3eb30b79d38a4d.laststandstarttime ?? time;

    if(time - var_379b15bf0be5499f > 1000) {
      var_759047565b5a2b96 = 1;
    }

    if(var_759047565b5a2b96) {
      if(!isDefined(var_1b3eb30b79d38a4d.var_84cde01ffd2cb360)) {
        var_1b3eb30b79d38a4d.var_84cde01ffd2cb360 = 0;
      }

      if(var_1b3eb30b79d38a4d.var_84cde01ffd2cb360 < 3) {
        var_1b3eb30b79d38a4d thread function_f0e8e23c799c7289();
        return;
      }

      if(utility::issharedfuncdefined(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb")) {
        var_1b3eb30b79d38a4d utility::callsharedfunc(#"zombie", #"hash_f99b1e81a50f8886", 0);
      }
    }
  }
}

function function_676bd22c263aba1f(params) {
  if(self.aicategory == "special" || self.aicategory == "elite") {
    if(isPlayer(params.eattacker) && params.eattacker utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_quickrevive", #"quick_revive_adrenaline_rush")) {
      var_b5f8f422d5032389 = level.zombie_augments[#"quick_revive_adrenaline_rush"].var_8e4f5dacd22e8806 ?? 0;
      var_ab8007f32d8a3abe = params.eattacker.health;

      if(var_ab8007f32d8a3abe + var_b5f8f422d5032389 > params.eattacker.maxhealth) {
        params.eattacker.health = params.eattacker.maxhealth;
      } else {
        params.eattacker.health += var_b5f8f422d5032389;
      }

      playerhealth::forcehealthregen(params.eattacker);
    }
  }
}

function private function_f0e8e23c799c7289() {
  self notify(#"hash_7d14447cce97a96");
  self endon(#"hash_7d14447cce97a96");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  n_timeout = 8;

  while(player::isinlaststand(self) && !self.var_cc09887c7db65ab5) {
    if(n_timeout <= 0) {
      break;
    }

    waitframe();
    n_timeout -= level.framedurationseconds;
  }

  self playlocalsound("evt_perk_aug_revive_lastchance");
  laststand::exit("last_stand_revived_quick_revive_augment", self);
  self.var_84cde01ffd2cb360++;

  if(utility::issharedfuncdefined(#"hash_e7a7d049d5f06935", #"hash_f99b1e81a50f8886")) {
    utility::callsharedfunc(#"zombie", #"hash_f99b1e81a50f8886", 0);
  }

  if(level.var_894cf9c132c87505) {
    laststand::setplayerbeingrevivedextrainfo(0);
  }

  self setclientomnvar("ui_securing", 0);
  self setclientomnvar("ui_securing_progress", 0);
}