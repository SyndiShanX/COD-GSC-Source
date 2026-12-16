/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\ammomods\napalmburst.gsc
***********************************************/

#using script_169d47bdecd29782;
#using script_16ea1b94f0f381b3;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\status_effects\effect_burn;
#using scripts\common\system;
#using scripts\common\utility;

#namespace napalmburst;

function private autoexec __init__system__() {
  system::register("napalmburst", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_dd0377cbd2d3eeae();
}

function function_dd0377cbd2d3eeae() {
  if(!level.var_63141d9a04f77f16) {
    return;
  }

  level endon(#"game_ended");
  var_28d515ede8dc1dbb = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["napalmburst"];

  if(!isDefined(var_28d515ede8dc1dbb)) {
    return;
  }

  utility::flag_wait("ammo_mods_ready");
  utility::flag_init("napalmburst_ready");
  procpercent = var_28d515ede8dc1dbb.procpercent ?? 0.2;
  var_a3e31d9c9d0c8ca6 = var_28d515ede8dc1dbb.var_9225566c1a61c6ca ?? 0.05;
  cooldownentity = var_28d515ede8dc1dbb.cooldownentity ?? 0;
  cooldownattacker = var_28d515ede8dc1dbb.cooldownattacker ?? 3;
  cooldownglobal = var_28d515ede8dc1dbb.cooldownglobal ?? 3;
  var_92c00cb857963986 = var_28d515ede8dc1dbb.occursondeath ?? 1;
  var_2d38a15555828531 = var_28d515ede8dc1dbb.var_2d38a15555828531 ?? "";
  var_1c73b60ea00808df = var_28d515ede8dc1dbb.var_1c73b60ea00808df ?? "";
  element = var_28d515ede8dc1dbb.element ?? "fire";

  if(!isDefined(level.var_7665c08aecfeab11)) {
    level.var_7665c08aecfeab11 = [];
  }

  if(!isDefined(level.var_7a528f29b93aec7f)) {
    level.var_7a528f29b93aec7f = [];
  }

  ammo_mod::function_6375ba921e1ad6ed("napalmburst", var_28d515ede8dc1dbb.id ?? 4, procpercent, var_a3e31d9c9d0c8ca6, cooldownentity, cooldownattacker, cooldownglobal, var_92c00cb857963986, &function_8fdbbbe47da44e6b, var_2d38a15555828531, var_1c73b60ea00808df, &function_6f8d6d1219f03221, element);
  utility::flag_set("napalmburst_ready");
  callback::add(#"on_ai_killed", &function_2c517a54fbd1e3d2);

  level thread function_a03cbf3526acf5bc();
}

function function_65aae915df362f02(func) {
  if(!isDefined(level.var_7665c08aecfeab11)) {
    level.var_7665c08aecfeab11 = [];
  }

  level.var_7665c08aecfeab11[level.var_7665c08aecfeab11.size] = func;
}

function function_78eb5e21e7e1d9f4(func) {
  if(!isDefined(level.var_7a528f29b93aec7f)) {
    level.var_7a528f29b93aec7f = [];
  }

  level.var_7a528f29b93aec7f[level.var_7a528f29b93aec7f.size] = func;
}

function private function_8fdbbbe47da44e6b(var_496ddc075f150eb2) {
  death = var_496ddc075f150eb2.death;
  attacker = var_496ddc075f150eb2.attacker;
  mod = var_496ddc075f150eb2.mod;
  sweapon = var_496ddc075f150eb2.sweapon;
  vpoint = var_496ddc075f150eb2.vpoint;
  shitloc = var_496ddc075f150eb2.shitloc;
  modelindex = var_496ddc075f150eb2.modelindex;
  function_c4bcd20083d8d745(death, attacker, mod, sweapon, vpoint, shitloc, modelindex);
}

function function_c4bcd20083d8d745(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_5b2882f83237222a = 0) {
  if(level.var_7665c08aecfeab11.size > 0) {
    foreach(var_511d306b51d343a2 in level.var_7665c08aecfeab11) {
      [[var_511d306b51d343a2]](death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_5b2882f83237222a);
    }

    return;
  }

  thread function_bda956d76cf76213(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_5b2882f83237222a);
}

function function_bda956d76cf76213(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_5b2882f83237222a = 0) {
  level endon(#"game_ended");

  if(!isPlayer(attacker)) {
    return;
  }

  var_c48d782ca0a28b21 = 0;
  ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();

  if(ai_tier) {
    switch (ai_tier) {
      case 1:
      case 2:
        var_c48d782ca0a28b21 = 1;
        break;
      case 3:
        var_c48d782ca0a28b21 = attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"napalmburst_big_game");
      default:
        break;
    }
  } else if(self.aisettings.var_652102b804cce911) {
    var_c48d782ca0a28b21 = 1;
  }

  if(var_c48d782ca0a28b21) {
    var_a87ddce459c65892 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["napalmburst"].ammomodduration ?? 10;
    round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
    zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);

    if(attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"napalmburst_extension")) {
      var_a87ddce459c65892 += var_a87ddce459c65892 * (level.zombie_augments[#"napalmburst_extension"].var_23cfcce98f8bf0c5 ?? 1);
    }

    if(self.type == "zombie") {
      if(self.aicategory == "elite") {
        var_364fdf2f495fe02b = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["napalmburst"].var_1f56a5bf31d3ae89 ?? 0.025;
      } else {
        var_364fdf2f495fe02b = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["napalmburst"].var_a9ad3c62dfcc8a47 ?? 0.1;
      }
    } else {
      var_436eff40bc7dec36 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["napalmburst"].var_e1252cdb4cdd7d34 ?? 0;
      var_364fdf2f495fe02b = var_436eff40bc7dec36 / zombie_base_health;
    }

    if(attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"napalmburst_damage_boost")) {
      var_364fdf2f495fe02b += var_364fdf2f495fe02b * (level.zombie_augments[#"napalmburst_damage_boost"].var_e3d0eb79fd6fe167 ?? 0.5);
    }

    var_39b5b4282d55b138 = isDefined(zombie_base_health);
    var_d74230d5cdfc72fa = isDefined(zombie_base_health) ? zombie_base_health * var_364fdf2f495fe02b : 20;
    params = spawnStruct();
    params.death = death;
    params.attacker = attacker;
    params.mod = mod;
    params.sweapon = sweapon;
    params.vpoint = vpoint;
    params.shitloc = shitloc;
    params.modelindex = modelindex;
    params.var_a87ddce459c65892 = var_a87ddce459c65892;
    params.var_d74230d5cdfc72fa = var_d74230d5cdfc72fa;
    params.var_39b5b4282d55b138 = var_39b5b4282d55b138;

    if(var_5b2882f83237222a) {
      if(attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"napalmburst_contact_burn")) {
        return;
      }

      if(isalive(self)) {
        self.var_409bbed096c08645 = sweapon;
        success = effect_burn::burn(var_a87ddce459c65892, var_d74230d5cdfc72fa, 1, attacker, "napalmburst", "_nburst", undefined, "fire", undefined, undefined, var_39b5b4282d55b138);
      }
    } else {
      maxspread = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["napalmburst"].var_c17b4c0bceb0f584 ?? 2;
      var_fde3295154750ca2 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["napalmburst"].var_e82466cb096d7d91 ?? 50;

      if(attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"napalmburst_backdraft")) {
        var_985237f073ec85a3 = level.zombie_augments[#"napalmburst_backdraft"].var_1daeb0ae26475aa2 ?? 1;
        var_fde3295154750ca2 += var_fde3295154750ca2 * var_985237f073ec85a3;
      }

      zombies = getaiarrayinradius(self.origin, var_fde3295154750ca2);
      var_8fec633d1dfe391 = 0;

      foreach(zombie in zombies) {
        if(attacker && utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
          if(!level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](attacker, zombie)) {
            continue;
          }
        }

        if(zombie != self && var_8fec633d1dfe391 < maxspread && !zombie zombie_utils::function_bf1464d09f4e4b40()) {
          zombie callback::callback("napalmburst_proc", params);
          var_8fec633d1dfe391++;

          if(attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"napalmburst_contact_burn")) {
            continue;
          }

          zombie.var_409bbed096c08645 = sweapon;
          success = zombie effect_burn::burn(var_a87ddce459c65892, var_d74230d5cdfc72fa, 1, attacker, "napalmburst", "_nburst", undefined, "fire", undefined, undefined, var_39b5b4282d55b138);
        }
      }

      if(attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"napalmburst_contact_burn")) {
        return;
      }

      if(isalive(self)) {
        self.var_409bbed096c08645 = sweapon;
        success = effect_burn::burn(var_a87ddce459c65892, var_d74230d5cdfc72fa, 1, attacker, "napalmburst", "_nburst", undefined, "fire", undefined, undefined, var_39b5b4282d55b138);
      }
    }

    callback::callback("napalmburst_proc", params);
  }
}

function function_2d2890b8aaa96ed4(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_5b2882f83237222a = 0, var_56bb046d7e4c8043 = 0, postfix = "_nburst") {
  level endon(#"game_ended");

  if(!isPlayer(attacker)) {
    return;
  }

  var_c48d782ca0a28b21 = 0;
  ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();

  if(ai_tier) {
    switch (ai_tier) {
      case 1:
      case 2:
        var_c48d782ca0a28b21 = 1;
        break;
      default:
        break;
    }
  } else if(self.aisettings.var_652102b804cce911) {
    var_c48d782ca0a28b21 = 1;
    self.var_30465dead0b9fadb = 1;
  }

  if(var_c48d782ca0a28b21) {
    var_a87ddce459c65892 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["napalmburst"].ammomodduration ?? 10;
    round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
    zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);

    if(self.type == "zombie") {
      var_364fdf2f495fe02b = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["napalmburst"].var_a9ad3c62dfcc8a47 ?? 0.1;
    } else {
      var_436eff40bc7dec36 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["napalmburst"].var_e1252cdb4cdd7d34 ?? 0;
      var_364fdf2f495fe02b = var_436eff40bc7dec36 / zombie_base_health;
    }

    var_39b5b4282d55b138 = isDefined(zombie_base_health);
    var_d74230d5cdfc72fa = isDefined(zombie_base_health) ? zombie_base_health * var_364fdf2f495fe02b : 20;
    params = spawnStruct();
    params.death = death;
    params.attacker = attacker;
    params.mod = mod;
    params.sweapon = sweapon;
    params.vpoint = vpoint;
    params.shitloc = shitloc;
    params.modelindex = modelindex;
    params.var_a87ddce459c65892 = var_a87ddce459c65892;
    params.var_d74230d5cdfc72fa = var_d74230d5cdfc72fa;
    params.var_39b5b4282d55b138 = var_39b5b4282d55b138;
    params.var_9f3ca9dcada2e0ef = 1;
    callback::callback("napalmburst_proc", params);
    self.var_56bb046d7e4c8043 = var_56bb046d7e4c8043;

    if(var_5b2882f83237222a) {
      self.var_409bbed096c08645 = sweapon;
      success = effect_burn::burn(var_a87ddce459c65892, var_d74230d5cdfc72fa, 1, attacker, "napalmburst", postfix, undefined, "fire", undefined, undefined, var_39b5b4282d55b138);
      return;
    }

    maxspread = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["napalmburst"].var_c17b4c0bceb0f584 ?? 2;
    var_fde3295154750ca2 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["napalmburst"].var_e82466cb096d7d91 ?? 50;
    zombies = getaiarrayinradius(self.origin, var_fde3295154750ca2);
    var_8fec633d1dfe391 = 0;

    foreach(zombie in zombies) {
      if(zombie != self && var_8fec633d1dfe391 < maxspread && !zombie zombie_utils::function_bf1464d09f4e4b40()) {
        zombie callback::callback("napalmburst_proc", params);
        var_8fec633d1dfe391++;

        if(attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"napalmburst_contact_burn")) {
          continue;
        }

        zombie.var_409bbed096c08645 = sweapon;
        success = zombie effect_burn::burn(var_a87ddce459c65892, var_d74230d5cdfc72fa, 1, attacker, "napalmburst", postfix, undefined, "fire", undefined, undefined, var_39b5b4282d55b138);
      }
    }

    self.var_409bbed096c08645 = sweapon;
    success = effect_burn::burn(var_a87ddce459c65892, var_d74230d5cdfc72fa, 1, attacker, "napalmburst", postfix, undefined, "fire", undefined, undefined, var_39b5b4282d55b138);
  }
}

function function_2c517a54fbd1e3d2(params) {
  if(isagent(self) && isPlayer(params.eattacker) && utility::ent_flag("napalm_burned")) {
    if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
      params.eattacker utility::callsharedfunc(#"medal", #"track_rapid_kill", "napalmburst");
    }
  }
}

function function_6f8d6d1219f03221() {
  if(level.ammo_mods["napalmburst"].var_619b827d8f50a2bf[self.basearchetype]) {
    return false;
  }

  if(isDefined(self.var_afd0e6115acbd5ab)) {
    var_ee2bb91123e5257b = [[self.var_afd0e6115acbd5ab]]();

    if(!var_ee2bb91123e5257b) {
      return false;
    }
  }

  foreach(var_511d306b51d343a2 in level.var_7a528f29b93aec7f) {
    if(![[var_511d306b51d343a2]]()) {
      return false;
    }
  }

  return true;
}

function function_f559ef8e9d4f5469() {
  foreach(player in level.players) {
    currentweapon = player getcurrentweapon();
    player ammo_mod::add_ammo_mod_to_weapon(currentweapon, "<dev string:x24>");
    player iprintlnbold("<dev string:x30>");
  }
}

function function_a03cbf3526acf5bc() {
  devgui::function_9082edeb5db93280("<dev string:x4a>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5b>", "<dev string:x6d>", &function_f559ef8e9d4f5469, 0);
  devgui::function_77df7fe7dd273e10();
}

# /