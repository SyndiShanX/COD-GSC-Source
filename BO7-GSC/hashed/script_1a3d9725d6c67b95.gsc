/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1a3d9725d6c67b95.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\devgui;
#using scripts\common\powerups;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\armor;
#using scripts\mp\common\powerups\full_power;
#using scripts\mp\equipment;
#using scripts\mp\loot\common_item;
#using scripts\mp\playerachievements;

#namespace namespace_1c4e4a7c76c7dfd5;

function private autoexec __init__system__() {
  system::register(#"hash_48ba0851621a4a60", #"scarab_boss_fight", &pre_main, undefined);
}

function private pre_main() {
  powerups::register_powerup("scarab_firefly_boss", &function_e414f20fd70c259a, &function_6ee60d5cadd9a4e6);
  powerups::register_powerup("scarab_ruby_boss", &function_bac94abddc2388ed, &function_6ee60d5cadd9a4e6);
  powerups::register_powerup("scarab_locust_boss", &function_baf213ed02ae7e83, &function_6ee60d5cadd9a4e6);
  powerups::register_powerup("scarab_hornet_boss", &function_97a311f72e4c8039, &function_6ee60d5cadd9a4e6);
  level callback::add(#"player_connect", &function_dd45775ae0ef0a7b);
  level callback::add(#"hash_22fdd0c3eb081084", &function_f2a5f8f940f14e5e);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"force_blessing_quests_completed", &function_9df028b08c002cea);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"force_blessing_pedestals_raised", &function_cca0736590795cae);
  level thread function_7df9252ff1c5d440();
}

function function_7df9252ff1c5d440(var_8548fff06f0aba9c, var_62219b9bd11a99bf) {
  self notify(#"hash_fc9662eff7c5567c");
  self endon(#"hash_fc9662eff7c5567c");
  level utility::flag_wait("scarab_boss_fight_start");

  if(getdvarint(@ "hash_c65289e4a2e66470", 0) || var_8548fff06f0aba9c) {
    level.var_c899e35460b47f8c = 1;
    level.var_7cc426dec43081df = 1;
    level.var_f1a1a99e8f880d1d = 1;
    level.var_a164d2655ea4d6f7 = 1;
  }

  level.var_9808c91613a30ec8 = utility::getStructArray("scarab_blessing_pedestals", "targetname");

  foreach(var_7c06ccff26c8744e in level.var_9808c91613a30ec8) {
    switch (var_7c06ccff26c8744e.script_noteworthy) {
      case #"hash_4e7a993fbfc368df":
        if(level.var_c899e35460b47f8c && !isDefined(var_7c06ccff26c8744e.model)) {
          var_7c06ccff26c8744e.model = spawnscriptable("zm_sat_scarab_boss_fight_firefly_pedestal", var_7c06ccff26c8744e.origin, var_7c06ccff26c8744e.angles);
        }

        break;
      case #"hash_a07627d3096b1d4c":
        if(level.var_7cc426dec43081df && !isDefined(var_7c06ccff26c8744e.model)) {
          var_7c06ccff26c8744e.model = spawnscriptable("zm_sat_scarab_boss_fight_ruby_pedestal", var_7c06ccff26c8744e.origin, var_7c06ccff26c8744e.angles);
        }

        break;
      case #"hash_a890dcc1c036f522":
        if(level.var_f1a1a99e8f880d1d && !isDefined(var_7c06ccff26c8744e.model)) {
          var_7c06ccff26c8744e.model = spawnscriptable("zm_sat_scarab_boss_fight_locust_pedestal", var_7c06ccff26c8744e.origin, var_7c06ccff26c8744e.angles);
        }

        break;
      case #"hash_76cbdaaee883135c":
        if(level.var_a164d2655ea4d6f7 && !isDefined(var_7c06ccff26c8744e.model)) {
          var_7c06ccff26c8744e.model = spawnscriptable("zm_sat_scarab_boss_fight_hornet_pedestal", var_7c06ccff26c8744e.origin, var_7c06ccff26c8744e.angles);
        }

        break;
    }

    var_7c06ccff26c8744e.var_4b1eeea2626bb5fc = {
      #angles: var_7c06ccff26c8744e.angles, #origin: var_7c06ccff26c8744e.origin
    };
    var_ad8b274417815b62 = utility::getStructArray(var_7c06ccff26c8744e.target, "targetname");

    foreach(var_5990ce3727e634d1 in var_ad8b274417815b62) {
      if(var_5990ce3727e634d1.script_noteworthy == "powerup_spawn") {
        var_7c06ccff26c8744e.var_1511a4c12f10ef71 = var_5990ce3727e634d1;
        continue;
      }

      if(var_5990ce3727e634d1.script_noteworthy == "start_pos") {
        var_7c06ccff26c8744e.var_33c4bb0eebdb5f05 = var_5990ce3727e634d1;
      }
    }

    if(isDefined(var_7c06ccff26c8744e.model)) {
      if(!isDefined(var_7c06ccff26c8744e.model.linkedparent)) {
        var_7c06ccff26c8744e.model.origin = var_7c06ccff26c8744e.var_33c4bb0eebdb5f05.origin;
        var_7c06ccff26c8744e.model.angles = var_7c06ccff26c8744e.var_33c4bb0eebdb5f05.angles;
      }

      if(!isDefined(var_7c06ccff26c8744e.e_mover)) {
        var_7c06ccff26c8744e.e_mover = utility::function_1808878d1c511ce8(var_7c06ccff26c8744e.model.origin, var_7c06ccff26c8744e.model.angles);
        var_7c06ccff26c8744e.model utility::scriptable_setparententity(var_7c06ccff26c8744e.e_mover);
      }

      var_7c06ccff26c8744e thread function_457170dd5dd485d0(var_62219b9bd11a99bf);
    }
  }

  init_devgui();
}

function private init_devgui() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x4c>", "<dev string:x67>", &function_9df028b08c002cea);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x87>", "<dev string:xa2>", &function_cca0736590795cae);
  devgui::function_77df7fe7dd273e10();
}

function function_9df028b08c002cea(params) {
  level thread function_7df9252ff1c5d440(1, 0);
  iprintlnbold("force_blessing_quests_completed");
}

function function_cca0736590795cae(params) {
  level thread function_7df9252ff1c5d440(1, 1);
  iprintlnbold("force_blessing_pedestals_raised");
}

function private function_dd45775ae0ef0a7b(params) {
  if(!level.var_c899e35460b47f8c) {
    playerachievements::getstate(self, 54420);
    playerachievements::getstate(self, 63431);
  }

  if(!level.var_7cc426dec43081df) {
    playerachievements::getstate(self, 64034);
    playerachievements::getstate(self, 64041);
  }

  if(!level.var_f1a1a99e8f880d1d) {
    playerachievements::getstate(self, 69556);
    playerachievements::getstate(self, 69558);
  }

  if(!level.var_a164d2655ea4d6f7) {
    playerachievements::getstate(self, 69565);
    playerachievements::getstate(self, 69567);
  }
}

function private function_f2a5f8f940f14e5e(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(!level.var_c899e35460b47f8c) {
    if(params.achievementid == 54420) {
      if(playerachievements::function_ce48098d17912e1f(self, 54420, "progress", 0)) {
        level.var_c899e35460b47f8c = 1;
      }
    } else if(params.achievementid == 63431) {
      if(playerachievements::function_ce48098d17912e1f(self, 63431, "progress", 0)) {
        level.var_c899e35460b47f8c = 1;
      }
    }
  }

  if(!level.var_7cc426dec43081df) {
    if(params.achievementid == 64034) {
      if(playerachievements::function_ce48098d17912e1f(self, 64034, "progress", 0)) {
        level.var_7cc426dec43081df = 1;
      }
    } else if(params.achievementid == 64041) {
      if(playerachievements::function_ce48098d17912e1f(self, 64041, "progress", 0)) {
        level.var_7cc426dec43081df = 1;
      }
    }
  }

  if(!level.var_f1a1a99e8f880d1d) {
    if(params.achievementid == 69556) {
      if(playerachievements::function_ce48098d17912e1f(self, 69556, "progress", 0)) {
        level.var_f1a1a99e8f880d1d = 1;
      }
    } else if(params.achievementid == 69558) {
      if(playerachievements::function_ce48098d17912e1f(self, 69558, "progress", 0)) {
        level.var_f1a1a99e8f880d1d = 1;
      }
    }
  }

  if(!level.var_a164d2655ea4d6f7) {
    if(params.achievementid == 69565) {
      if(playerachievements::function_ce48098d17912e1f(self, 69565, "progress", 0)) {
        level.var_a164d2655ea4d6f7 = 1;
      }

      return;
    }

    if(params.achievementid == 69567) {
      if(playerachievements::function_ce48098d17912e1f(self, 69567, "progress", 0)) {
        level.var_a164d2655ea4d6f7 = 1;
      }
    }
  }
}

function function_439675b016c63652() {
  foreach(var_7c06ccff26c8744e in level.var_9808c91613a30ec8) {
    var_7c06ccff26c8744e thread function_457170dd5dd485d0(1);
  }
}

function private function_457170dd5dd485d0(var_fcc33c8c65f838ff) {
  self notify(#"hash_e51f7628c9f0387f");
  self endon(#"hash_e51f7628c9f0387f");

  if(!(isDefined(self.e_mover) && isDefined(self.model)) || self.var_79a31b28ba6d6e35) {
    return;
  }

  if(!var_fcc33c8c65f838ff) {
    switch (self.script_noteworthy) {
      case #"hash_4e7a993fbfc368df":
        utility::flag_wait("scarab_powerup_firefly_activate");
        break;
      case #"hash_a07627d3096b1d4c":
        utility::flag_wait("scarab_powerup_ruby_activate");
        break;
      case #"hash_a890dcc1c036f522":
        utility::flag_wait("scarab_powerup_locust_activate");
        break;
      case #"hash_76cbdaaee883135c":
        utility::flag_wait("scarab_powerup_hornet_activate");
        break;
    }
  }

  var_e1707685e23bae22 = self.e_mover;
  earthquake(0.5, 1, self.var_4b1eeea2626bb5fc.origin, 2000);
  self.var_79a31b28ba6d6e35 = 1;
  self.model utility::function_7c10ea82c1e305b8("vfx", "spawn");
  self.var_58f1af5cfd25210 = utility::spawn_model(%"hash_542b5f61f0d54b27", self.origin, self.angles);
  self.var_e1adedc4a4a5146d = function_aafd9c2a00b86dba(self.var_58f1af5cfd25210, "custom_default_on");
  var_e1707685e23bae22 moveTo(self.var_4b1eeea2626bb5fc.origin, self.script_timeout ?? 3);
  var_e1707685e23bae22 rotateTo(self.var_4b1eeea2626bb5fc.angles, self.script_timeout ?? 3);
  var_e1707685e23bae22 waittill(#"movedone");
  function_fb5adbb316a87d2b();
  function_6e12ab8e5c8a150a();
}

function function_fb5adbb316a87d2b() {
  powerup = powerups::powerup_drop(self.script_noteworthy, self.var_1511a4c12f10ef71.origin, -1);
  powerup.angles = self.var_1511a4c12f10ef71.angles;
  powerup waittill(#"powerup_grabbed", player);
}

function function_6e12ab8e5c8a150a() {
  var_e1707685e23bae22 = self.e_mover;
  earthquake(0.5, 1, self.var_4b1eeea2626bb5fc.origin, 2000);
  self.var_79a31b28ba6d6e35 = undefined;
  self.model utility::function_7c10ea82c1e305b8("vfx", "despawn");
  var_e1707685e23bae22 moveTo(self.var_33c4bb0eebdb5f05.origin, self.script_timeout ?? 3);
  var_e1707685e23bae22 rotateTo(self.var_33c4bb0eebdb5f05.angles, self.script_timeout ?? 3);
  var_e1707685e23bae22 waittill(#"movedone");

  if(self.var_e1adedc4a4a5146d) {
    destroynavobstacle(self.var_e1adedc4a4a5146d);
  }

  if(self.var_58f1af5cfd25210) {
    self.var_58f1af5cfd25210 delete();
  }
}

function function_e414f20fd70c259a(str_powerup, ent_powerup) {
  a_players = powerups::function_d9e236f6cd5a99a4(str_powerup);

  foreach(player in a_players) {
    player thread namespace_9d8e359c3b1041e5::showpoweruphudsharedfunc(str_powerup);
    var_688c88bf33579499 = arrayrandomize(zombie_perks::function_9cd609120f472112());

    for(i = 0; i < 3; i++) {
      var_ae30e31913b4ff62 = var_688c88bf33579499[i];

      if(player zombie_perks::has_perk(var_ae30e31913b4ff62)) {
        player zombie_perks::function_3c5c75cec72d90aa(var_ae30e31913b4ff62);
        continue;
      }

      player zombie_perks::give_perk(var_ae30e31913b4ff62, 0, 0, 0, 1);
    }
  }
}

function function_bac94abddc2388ed(str_powerup, ent_powerup) {
  a_players = powerups::function_d9e236f6cd5a99a4(str_powerup);
  var_3621b6ad3fb45884 = powerups::function_f8915bbacc690486(str_powerup);

  foreach(player in a_players) {
    player thread namespace_9d8e359c3b1041e5::showpoweruphudsharedfunc(str_powerup, var_3621b6ad3fb45884.var_3f03b937c69044df);
    player thread full_power::function_21f8005dcd5af7f9();
    player thread function_3c98c106b339c790(var_3621b6ad3fb45884.var_3f03b937c69044df);
  }
}

function function_3c98c106b339c790(n_lifetime) {
  self endon(#"death_or_disconnect");

  while(n_lifetime > 0) {
    if(n_lifetime < 5) {
      n_wait = n_lifetime;
      wait n_wait;
      break;
    } else {
      n_wait = 5;
      n_lifetime -= n_wait;
      wait n_wait;
    }

    var_34c4dd9d4544b3b1 = equipment_mp::getcurrentequipment("primary");
    var_382c92ced2f61c35 = equipment_mp::getequipmentmaxammo(var_34c4dd9d4544b3b1);
    equipment_mp::setequipmentammo(var_34c4dd9d4544b3b1, var_382c92ced2f61c35, var_382c92ced2f61c35);
    var_d1a0fa1d6b601ee1 = equipment_mp::getcurrentequipment("secondary");
    var_f9720a7bbc3dc8a5 = equipment_mp::getequipmentmaxammo(var_d1a0fa1d6b601ee1);
    equipment_mp::setequipmentammo(var_d1a0fa1d6b601ee1, var_f9720a7bbc3dc8a5, var_f9720a7bbc3dc8a5);
  }
}

function function_baf213ed02ae7e83(str_powerup, ent_powerup) {
  a_players = powerups::function_d9e236f6cd5a99a4(str_powerup);
  var_3621b6ad3fb45884 = powerups::function_f8915bbacc690486(str_powerup);

  foreach(player in a_players) {
    player thread namespace_9d8e359c3b1041e5::showpoweruphudsharedfunc(str_powerup, var_3621b6ad3fb45884.var_3f03b937c69044df);
    player.health = player.maxhealth;
    player damage_effects::onexitdeathsdoor(1);
    var_f7439ea00d6f2057 = isDefined(player.armorhealth) && player.maxarmorhealth > 0;

    if(var_f7439ea00d6f2057) {
      if(!player armor::function_58727dc0f7f004f2()) {
        player armor::repair_armor(player.maxarmorhealth);
      }

      player armor::function_164c824617d7e8d7(player armor::function_db9ebf086f67fe92());
    }
  }

  level thread function_88693a05293b7ec2(var_3621b6ad3fb45884.var_3f03b937c69044df);
}

function private function_88693a05293b7ec2(n_lifetime) {
  self notify(#"hash_7d1bc89d2dce18c8");
  self endon(#"hash_7d1bc89d2dce18c8");

  if(!level callback::exists(#"on_ai_killed", &function_965a356e46ddc748)) {
    level callback::add(#"on_ai_killed", &function_965a356e46ddc748);
  }

  wait n_lifetime;
  level callback::remove(#"on_ai_killed", &function_965a356e46ddc748);
}

function private function_965a356e46ddc748(params) {
  player = params.eattacker;

  if(isPlayer(player) && utility::percent_chance(33)) {
    spawn_options = common_item::function_65c7b093a7001815(self.var_5e0be30a5816a64d, self.angles);
    spawn_options.var_4a4b419f66681601 = [player];
    spawn_options.var_c580c0e8b49f1fcc = 1;
    item = player common_item::function_57b88e025e5fb03e(%"hash_7211ee48fe72c9e9", 1, spawn_options);
  }
}

function function_97a311f72e4c8039(str_powerup, ent_powerup) {
  a_players = powerups::function_d9e236f6cd5a99a4(str_powerup);
  var_3621b6ad3fb45884 = powerups::function_f8915bbacc690486(str_powerup);

  foreach(player in a_players) {
    player thread namespace_9d8e359c3b1041e5::showpoweruphudsharedfunc(str_powerup, var_3621b6ad3fb45884.var_3f03b937c69044df);
    player thread function_5898f738d3f0750f(var_3621b6ad3fb45884.var_3f03b937c69044df);
  }
}

function private function_5898f738d3f0750f(n_lifetime) {
  self.var_21b6849991ff8d5d = 0.5;
  utility::waittill_any_timeout(n_lifetime, "death_or_disconnect");
  self.var_21b6849991ff8d5d = undefined;
}

function function_6ee60d5cadd9a4e6() {
  return false;
}