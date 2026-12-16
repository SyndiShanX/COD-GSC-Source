/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2b7a4e867f583b30.gsc
**********************************************/

#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using script_2bf5529af94c9a0;
#using scripts\mp\common\field_upgrades\field_upgrades.gsc;
#using scripts\mp\health_overcharge.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\armor;
#using scripts\mp\equipment;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\playerlogic;

#namespace healing_aura_augments;

function private autoexec __init__system__() {
  system::register(#"healing_aura_augments", undefined, &function_c51106904745792a, undefined);
}

function function_c51106904745792a() {
  if(!level.var_1dff0459b58198e9) {
    return;
  }

  callback::add(#"player_connect", &function_4d307795119b56ae);
  callback::add(#"player_death", &function_2e3aa298739fb7dc);
  callback::add(#"hash_9741c7ee14b21924", &function_b03d10fe901028a1);
  callback::add(#"player_spawned", &function_5420a6a1e87dc3ad);
  callback::add(#"hash_8a9074faaf7b732f", &function_82bc85b2ce2b4cb2);
}

function function_4d307795119b56ae(params) {
  callback::add("player_used_healing_aura", &function_802e518785a4f64a);
  callback::add("on_healingaura_healed", &on_healingaura_healed);
}

function function_2e3aa298739fb7dc(params) {
  var_9f6970c93764d03f = 0;

  foreach(player in level.players) {
    if(isalive(player) && player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"healingaura_necromancer")) {
      var_f701773818298fb4 = 1;

      if(utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
        var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](player, self);
      }

      var_9f6970c93764d03f = var_f701773818298fb4;
    }
  }

  if(var_9f6970c93764d03f) {
    self.var_b53aadc110a7fc71 = 0;
    zombie_perks::function_c11ba4bb3d0a676b(1);
    self.var_f2826da4c1d205c2 = 1;
  }
}

function private function_b0c3afecd86b784b() {
  return istrue(self.var_f2826da4c1d205c2);
}

function private function_49af5f8c0ed7291c() {
  self.var_f2826da4c1d205c2 = undefined;
}

function private function_2522e090ac57bbb7() {
  if(istrue(self.var_1584d4e76cc755b1)) {
    if(isDefined(self.a_saved_weapons) && self.a_saved_weapons["save_source"] == "healing_aura_augments") {
      self.a_saved_weapons = undefined;
    }
  }

  self.var_1584d4e76cc755b1 = undefined;
}

function function_b03d10fe901028a1(params) {
  foreach(player in level.players) {
    if(player != self && istrue(player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"healingaura_necromancer"))) {
      utility::callsharedfunc(#"zombie", #"hash_2af84b1e8f1b7713", "healing_aura_augments");
      self.var_1584d4e76cc755b1 = 1;
      return;
    }
  }
}

function function_5420a6a1e87dc3ad(sparams) {
  self endon(#"death_or_disconnect");

  if(self.var_d6ab1ae1af095f90) {
    self.var_d6ab1ae1af095f90 = undefined;
    self.var_ec38617d35c96690 = 1;
    self.var_dd1463085e5c5240 = 1;
    self.var_fba35c30b168d4c = undefined;
    var_409ac28b4167c42d = 0;
    var_b07c2c360bca38f6 = undefined;
    var_f8308d09ca5f6823 = undefined;

    if(isDefined(self.a_saved_weapons) && isDefined(self.a_saved_weapons["equip_secondary"]["weapon"])) {
      var_be66edce568246cc = self.a_saved_weapons["equip_secondary"]["weapon"];
      var_102837fee0ea02c3 = getscriptbundle(var_be66edce568246cc.name);

      if(isDefined(var_102837fee0ea02c3) && (var_102837fee0ea02c3.ref == "equip_grappling_hook" || var_102837fee0ea02c3.ref == "equip_grappling_hook_upgraded")) {
        var_409ac28b4167c42d = 1;

        if(isDefined(self.var_87522aee8be7890b) && isDefined(self.var_87522aee8be7890b.ref)) {
          var_b07c2c360bca38f6 = self.var_87522aee8be7890b.ref;
          var_f8308d09ca5f6823 = self.var_87522aee8be7890b.ammo;
        }
      }
    }

    var_5f58d10997355187 = self.var_97fab3b324c4c972;
    var_781435fd5ca75d89 = self.var_8e2afd0861231a4f;
    var_a23b5f35d4911e34 = self.var_60f5281f5c14dd96;
    self.var_97fab3b324c4c972 = undefined;
    self.var_8e2afd0861231a4f = undefined;
    self.var_60f5281f5c14dd96 = undefined;
    var_34c9dcb053df0fd4 = 1;

    if(isweapon(var_5f58d10997355187) && weapon::iswonderweapon(var_5f58d10997355187)) {
      var_34c9dcb053df0fd4 = 0;
    }

    utility::callsharedfunc(#"zombie", #"hash_2d15fed71300da16", var_5f58d10997355187, 0, 0, var_409ac28b4167c42d, 1, undefined, var_34c9dcb053df0fd4);
    function_2522e090ac57bbb7();
    inventory_utility::forcevalidweapon(var_5f58d10997355187);

    if(isDefined(var_b07c2c360bca38f6)) {
      equipment_mp::giveequipment(var_b07c2c360bca38f6, "secondary");
      equipment_mp::setequipmentammo(var_b07c2c360bca38f6, var_f8308d09ca5f6823);
    }

    thread function_592cfa6dc8442963(var_5f58d10997355187, var_781435fd5ca75d89, var_a23b5f35d4911e34);
    function_49af5f8c0ed7291c();

    if(self.var_d43f0027cdfe15) {
      self.var_d43f0027cdfe15 = undefined;
      var_e59bc61ce71e69e6 = self.var_a0c63f8db21c605b;
      var_d1731559744e5598 = self.var_f1650ed763b03141;
      var_e3077a702a449f55 = [];

      if(var_e59bc61ce71e69e6.size > 2) {
        for(i = 0; i < 2; i++) {
          var_e3077a702a449f55[i] = var_e59bc61ce71e69e6[i];
        }
      }

      var_bff1bfa5f260a2af = arraycombine(self.var_d04837d249486fb8, var_e3077a702a449f55);

      foreach(perk in var_bff1bfa5f260a2af) {
        if(!utility::callsharedfunc(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb", perk)) {
          var_332f8b58377eacb4 = arraycontains(var_d1731559744e5598, perk);
          utility::callsharedfunc(#"loot_perks", #"hash_d60bebeaed508539", perk, var_332f8b58377eacb4);
          waitframe();
        }
      }
    }

    armor::givestartingarmor();
    return;
  }

  function_2522e090ac57bbb7();
  self.var_97fab3b324c4c972 = undefined;
  self.var_8e2afd0861231a4f = undefined;
  self.var_60f5281f5c14dd96 = undefined;
  self.var_fba35c30b168d4c = undefined;
  function_49af5f8c0ed7291c();
}

function function_592cfa6dc8442963(var_5f58d10997355187, var_781435fd5ca75d89, var_a23b5f35d4911e34) {
  self endon(#"death_or_disconnect");
  waitframe();

  if(!self) {
    return;
  }

  if(isweapon(var_5f58d10997355187) && self hasweapon(var_5f58d10997355187)) {
    self switchtoweaponimmediate(var_5f58d10997355187);
    utility::waittill_any_timeout(5, "weapon_catchup_done");

    if(isDefined(var_781435fd5ca75d89) && var_781435fd5ca75d89 > 0) {
      utility::callsharedfunc(#"pack_a_punch", #"set_pap_level", var_5f58d10997355187, var_781435fd5ca75d89, 1);
    }

    if(isDefined(var_a23b5f35d4911e34)) {
      waitframe();
      item_weapon::function_40e1cbd0e1f47d1a(var_5f58d10997355187, var_a23b5f35d4911e34, 1);
    }
  }

  utility::callsharedfunc(#"pack_a_punch", #"hash_7f95018b0780f0f1");
  utility::callsharedfunc(#"ammo_mod", #"hash_88a73fb490c01c96");
  utility::callsharedfunc(#"zombie", #"hash_d7c108d9a9770758");
  self setclientomnvar("ui_scoreboard_enabled", 1);
}

function function_82bc85b2ce2b4cb2(params) {
  self.var_fba35c30b168d4c = undefined;
  function_2522e090ac57bbb7();
  function_49af5f8c0ed7291c();
}

function function_b3df40ddf4269465(augmentname) {
  return istrue(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", augmentname));
}

function private function_1a924aaffa55106c() {
  var_342f148abbadf983 = istrue(self.var_fba35c30b168d4c);
  var_ed71590e5be998cd = istrue(self.var_1584d4e76cc755b1);

  if(!var_342f148abbadf983 && !var_ed71590e5be998cd) {
    return 0;
  }

  return var_ed71590e5be998cd;
}

function function_802e518785a4f64a(params) {
  if(function_b3df40ddf4269465(#"healingaura_pillar_of_light") && utility::issharedfuncdefined(#"zombie", #"hash_34f560d1caebae7e")) {
    foreach(player in level.players) {
      if(isalive(player) && player.team == self.team) {
        var_f701773818298fb4 = 1;

        if(utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
          var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](self, player);
        }

        if(var_f701773818298fb4) {
          level thread utility::callsharedfunc(#"zombie", #"hash_34f560d1caebae7e", self, player);
        }
      }
    }
  }

  if(function_b3df40ddf4269465(#"healingaura_stoic_presence")) {
    duration = level.zombie_augments[#"healingaura_stoic_presence"].var_ef76181e96fa2c48 ?? 1.75;
    settings = field_upgrades::function_85291aac92653c7f();
    var_73ab0f5e7a91fe45 = settings.var_e5f3577ac45e1aac;
    thread zombie_utils::function_607ff821e430d594(self.origin, var_73ab0f5e7a91fe45, duration, self.team, 1);
  }

  if(function_b3df40ddf4269465(#"healingaura_bountiful_harvest")) {
    var_9388e27410be0c02 = level.zombie_augments[#"healingaura_bountiful_harvest"].var_9e7d60df7759105b ?? 50;

    foreach(player in level.players) {
      if(isalive(player) && player.team == self.team) {
        var_f701773818298fb4 = 1;

        if(utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
          var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](self, player);
        }

        if(var_f701773818298fb4) {
          namespace_3b8461e49e1c492b::function_f6da758a8ee4c988(player, "healingaura_bountiful_harvest", var_9388e27410be0c02);
        }
      }
    }
  }

  if(function_b3df40ddf4269465(#"healingaura_resilience")) {
    thread function_d78e0764c86c2f02();
  }

  if(function_b3df40ddf4269465(#"healingaura_necromancer")) {
    thread function_7b6a1c12170c65f6();
  }
}

function function_7b6a1c12170c65f6() {
  foreach(player in level.players) {
    if(!player function_b0c3afecd86b784b()) {
      continue;
    }

    if(!isalive(player) || player.sessionstate == "spectator") {
      if(utility::issharedfuncdefined(#"instanceinventory", #"inventoryisvalid")) {
        while(!level.var_8671749938fb45db && !utility::callsharedfunc(#"instanceinventory", #"inventoryisvalid", self)) {
          waitframe();
        }
      }

      player thread playerlogic::removespawnmessageshortly(0.1);
      player.var_14955bc056bab547 = 1;
      var_6a1e141315b5d05d = 0;

      foreach(perk in player.var_d04837d249486fb8) {
        if(perk == "specialty_quickrevive") {
          var_6a1e141315b5d05d = 1;
        }
      }

      if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_quickrevive", #"quick_revive_precision_surgery") || var_6a1e141315b5d05d && player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"quick_revive_precision_surgery")) {
        player.var_d43f0027cdfe15 = 1;
      }

      if(player function_1a924aaffa55106c()) {
        waitframe();
        player.var_97fab3b324c4c972 = player.var_a380e9ac7f707d5c;

        if(!isweapon(player.var_97fab3b324c4c972)) {
          player.var_97fab3b324c4c972 = player.laststandoldweaponobj;
        }
      }

      player.var_d6ab1ae1af095f90 = 1;

      if(hasomnvar("ui_scoreboard_enabled")) {
        player setclientomnvar("ui_scoreboard_enabled", 0);
        waitframe();
      }

      if(player isspectatinganyone()) {
        stopspectateplayer(player getentitynumber(), 1, 0);
      }

      player thread function_b74b712a09ef3a9c();
      player thread playerlogic::spawnclient();

      if(function_b3df40ddf4269465(#"healingaura_bountiful_harvest")) {
        var_9388e27410be0c02 = level.zombie_augments[#"healingaura_bountiful_harvest"].var_9e7d60df7759105b ?? 50;
        var_f701773818298fb4 = 1;

        if(utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
          var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](self, player);
        }

        if(player.team == self.team && var_f701773818298fb4) {
          namespace_3b8461e49e1c492b::function_f6da758a8ee4c988(player, "healingaura_bountiful_harvest", var_9388e27410be0c02);
        }
      }
    }
  }
}

function function_b74b712a09ef3a9c() {
  self endon(#"death_or_disconnect");
  self waittill(#"spawned_player");
  waitframe();

  if(isalive(self)) {
    self.health = self.maxhealth;
  }
}

function function_d78e0764c86c2f02() {
  self notify(#"hash_b9fbf15f2320890b");
  self endon(#"hash_b9fbf15f2320890b");
  level endon(#"game_ended");
  var_18e3a50bffc04ba2 = [];
  var_eacb913872e50116 = level.zombie_augments[#"healingaura_resilience"].var_1b924daf800e9cb8 ?? 0;
  var_c5da303cf9af3fab = level.zombie_augments[#"healingaura_resilience"].var_38ac92179a73e4b2 ?? 0;
  duration = level.zombie_augments[#"healingaura_resilience"].var_3c3f90843672716 ?? 1;

  foreach(player in level.players) {
    var_f701773818298fb4 = 1;

    if(utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
      var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](self, player);
    }

    if(player.team == self.team && var_f701773818298fb4) {
      player.var_6e8d4ecf936120c = 1 - var_eacb913872e50116;
      player.var_e6a8138052022574 = 1 + var_c5da303cf9af3fab;
      var_18e3a50bffc04ba2[var_18e3a50bffc04ba2.size] = player;
    }
  }

  thread function_1937dbbe5c8ff0a1(var_18e3a50bffc04ba2, duration);
}

function function_1937dbbe5c8ff0a1(var_18e3a50bffc04ba2, waittime) {
  self notify(#"hash_b0fdb1494fcdeb0f");
  self endon(#"hash_b0fdb1494fcdeb0f");
  level endon(#"game_ended");
  str_team = self.team;
  wait waittime;

  foreach(player in var_18e3a50bffc04ba2) {
    if(player.team == str_team) {
      player.var_6e8d4ecf936120c = 1;
      player.var_e6a8138052022574 = 1;
    }
  }
}

function function_a4f7d9241a16e548(duration) {
  self endon(#"death_or_disconnect");

  if(isPlayer(self) && self getscriptablehaspart("healing_aura_inner_strength") && self getscriptableparthasstate("healing_aura_inner_strength", "healing_aura_inner_strength_on") && self getscriptableparthasstate("healing_aura_inner_strength", "healing_aura_inner_strength_on")) {
    utility::function_7c10ea82c1e305b8("healing_aura_inner_strength", "healing_aura_inner_strength_on");
    wait duration;
    utility::function_7c10ea82c1e305b8("healing_aura_inner_strength", "healing_aura_inner_strength_off");
  }
}

function on_healingaura_healed(params) {
  healer = params.healer;

  if(isPlayer(healer)) {
    if(healer function_b3df40ddf4269465(#"healingaura_inner_strength")) {
      duration = level.zombie_augments[#"healingaura_inner_strength"].var_a5a174510a874e10 ?? 10;
      healer thread function_a4f7d9241a16e548(duration);

      if(utility::issharedfuncdefined(#"zombie", #"hash_8bd9ed022653701d")) {
        self.var_2de028ea974579b5[#"healingaura_inner_strength"] = 1;
        thread utility::callsharedfunc(#"zombie", #"hash_8bd9ed022653701d", duration, #"healingaura_inner_strength", "innerstrength");
      }
    }

    if(healer function_b3df40ddf4269465(#"healingaura_protection")) {
      duration = level.zombie_augments[#"healingaura_protection"].var_6e47d77edc5d22c4 ?? 3;

      if(utility::issharedfuncdefined(#"zombie", #"hash_d654f8d8c48840f")) {
        self.var_bd752fd42b2e2193[#"healingaura_protection"] = 1;
        thread utility::callsharedfunc(#"zombie", #"hash_d654f8d8c48840f", duration, #"healingaura_protection", "protection");
      }
    }
  }
}