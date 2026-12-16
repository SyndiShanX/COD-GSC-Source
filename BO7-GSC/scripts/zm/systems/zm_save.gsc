/******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\zm\systems\zm_save.gsc
******************************************/

#using scripts\mp\electric_power_switch.gsc;
#using scripts\zm\zm_ui.gsc;
#using script_1abbcc5612847496;
#using script_21f5dabc5643eba5;
#using scripts\zm\systems\zm_catchup.gsc;
#using script_281f743dd62ba3d7;
#using scripts\zm\systems\time_travel.gsc;
#using script_2ed4478111b4ea41;
#using scripts\mp\currency.gsc;
#using scripts\mp\magicbox.gsc;
#using scripts\mp\pack_a_punch.gsc;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using script_596296b8381b144c;
#using scripts\zm\points.gsc;
#using scripts\mp\doorbuy.gsc;
#using script_76a5a0fecaa92dae;
#using scripts\mp\wallbuy.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\metabone;
#using scripts\common\system;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\armor;
#using scripts\mp\equipment;
#using scripts\mp\hud_message;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\perks\perkpackage;
#using scripts\mp\supers;
#using scripts\mp\utility\loot;
#using scripts\mp\utility\player;
#using scripts\mp\utility\stats;
#using scripts\mp\utility\weapon;
#using scripts\zm\systems\zm_cleanup_mgr;
#using scripts\zm\systems\zm_quest;
#using scripts\zm\systems\zm_round_logic;
#using scripts\zm\systems\zm_round_spawning;
#using scripts\zm\systems\zone_manager;
#using scripts\zm\zm_utility;

#namespace zm_save;

function private autoexec __init__system__() {
  system::register(#"zm_save", undefined, &pre_main, &post_main);
}

function private pre_main() {
  if(!function_7f95062d1bfe23b5()) {
    return;
  }

  level callback::add(#"player_connect", &on_player_connect);
  level ui::lui_registercallback("save_and_end_game", &function_dd1998fd2322c2e);
  level ui::lui_registercallback("zm_save_load_leave_join_player", &function_a7e1154075b4b73f);
  level callback::add("doorbuy_opened", &function_74c88b19105e8da1);
  level callback::add("power_switch_state_changed", &function_1e5808f6acd73b0a);
  level callback::add("on_round_end", &on_round_end);
  level callback::add(#"hash_5b8b82c2527d7aa2", &function_b307ddfb2258fbc3);
  level callback::add(#"hash_347b41546632b85a", &function_272ebe68c945c463);
  level callback::add(#"hash_d558db2dac47d5f7", &function_e498c41fd90a8d6);
  utility::registersharedfunc(#"zombie", #"hash_ba1f273364ecd5ca", &function_1d3eee82fb090fbc);
  utility::registersharedfunc(#"zombie", #"hash_e29bc9f93cc9ba4", &function_b2cda415fe32c09d);
  utility::registersharedfunc(#"zombie", #"hash_2374f6b87d717717", &function_abfe86e510a2cfc4);
  utility::registersharedfunc(#"zombie", #"hash_ea860b2b89827275", &function_f87c6ec8ad7be098);
  utility::registersharedfunc(#"zombie", #"hash_2f99f14e1392a3ab", &function_9a1d0c7ceb8d3dc);
  utility::registersharedfunc(#"zombie", #"hash_8b52dcc4e869e5e5", &function_1dda3554974a999e);
  utility::registersharedfunc(#"zombie", #"hash_97112e568b19682e", &function_29104c14d51ca023);
  utility::registersharedfunc(#"zombie", #"hash_818fba7b4cde9cfc", &function_7c32d54fe0ba8adb);
  utility::registersharedfunc(#"zombie", #"hash_b6da8d713483a2e", &function_786b3b5398819fe5);
  utility::registersharedfunc(#"zombie", #"hash_ed0f5b9f2833fd0d", &function_b75d385075dba6c8);
  utility::registersharedfunc(#"zombie", #"hash_e1eecff22a023276", &function_fcccc3d2a616b1c7);
  utility::registersharedfunc(#"zombie", #"hash_1374768dfa684874", &function_1f44a48caae2acbf);

  if(function_18a588678157c46b()) {
    level thread function_41bc4ff446281d86();
    level thread function_767619d07194353f();
    level callback::add(#"player_disconnect", &on_player_disconnect);
    level callback::add("zm_exfil_success", &function_2ad62ff5a4a3948c);
  }

  level.var_a61a85ad97fb6fae = spawnStruct();
  level.var_a61a85ad97fb6fae.var_b37ac1fbd58a2809 = [];
  level.var_a61a85ad97fb6fae.var_3750234583ec2c70 = [];

  devgui_init();

  if(!function_fcccc3d2a616b1c7()) {
    return;
  }

  level.var_a61a85ad97fb6fae.var_cccdb0a426251ee0 = 1;
  level.var_a61a85ad97fb6fae.var_cfebebc6bef5c225 = 1;
  level callback::add("on_round_start", &on_round_start);
  level.var_a61a85ad97fb6fae.num_players = zmsaveread("num_players");
  assert(level.var_a61a85ad97fb6fae.num_players > 0);
  level.var_a61a85ad97fb6fae.var_f8acb750331e3c9 = [];

  for(index = 0; index < level.var_a61a85ad97fb6fae.num_players; index++) {
    level.var_a61a85ad97fb6fae.var_f8acb750331e3c9[index] = zmsaveread("player_xuids", index);
  }

  level.var_a61a85ad97fb6fae.disconnect_save = zmsaveread("disconnect_save");
  level.var_a61a85ad97fb6fae.var_f16211aea557bf25 = 0;
  utility::flag_init("zm_save_level_restore_complete");
}

function private post_main() {
  level endon(#"game_ended");

  if(!function_fcccc3d2a616b1c7()) {
    setomnvar("ui_was_savegame_loaded_this_round", 1);
    return;
  }

  utility::flag_wait_all("zm_round_spawning_init_data_done", "electric_power_switch_init_complete", "doorbuy_init_complete", "zone_setup_finished");
  function_9e2209f6bc3abe23();
}

function private function_7bb71291321c28de() {
  if(!getdvarint(@ "hash_9997e24666b05958", 1)) {
    var_ee7e4762f16f61fd = getdvarint(@ "party_maxplayers", 0);

    if(var_ee7e4762f16f61fd > 1) {
      return true;
    }
  }

  return false;
}

function function_7f95062d1bfe23b5() {
  if(isDefined(level.gametypebundle) && level.gametypebundle.var_3bcb298d5c2940 && !level.gametypebundle.var_ec584fa263e989f1) {
    if(isdedicatedserver()) {
      if(function_7a3d4348b3110c54()) {
        if(function_7bb71291321c28de()) {
          return true;
        } else {
          var_ee7e4762f16f61fd = getdvarint(@ "party_maxplayers", 0);

          if(var_ee7e4762f16f61fd == 1) {
            return true;
          }
        }
      }
    } else {
      return true;
    }
  }

  return false;
}

function function_18a588678157c46b() {
  if(!function_7f95062d1bfe23b5()) {
    return false;
  }

  if(function_7bb71291321c28de()) {
    return false;
  }

  if(isusingmatchrulesdata() && getmatchrulesdata("zmData", "autosaveEnabled")) {
    return true;
  }

  return false;
}

function function_fcccc3d2a616b1c7() {
  if(!function_7f95062d1bfe23b5()) {
    return false;
  }

  if(function_8eee0591fd5c5449()) {
    return true;
  }

  return false;
}

function function_1dda3554974a999e() {
  if(!function_7f95062d1bfe23b5()) {
    return false;
  }

  if(function_fcccc3d2a616b1c7()) {
    return true;
  }

  return istrue(level.var_a61a85ad97fb6fae.var_cfebebc6bef5c225);
}

function private function_dd4205207008db19() {
  round_number = zm_round_logic::function_c00961f92fc28240();

  if(function_1dda3554974a999e() || round_number <= 1) {
    return false;
  }

  assert(isDefined(level.players));

  foreach(player in level.players) {
    if(player.sessionstate != "playing") {
      return false;
    }

    if(!isalive(player) || player::isinlaststand(player)) {
      return false;
    }

    if(player.health < player.maxhealth) {
      return false;
    }
  }

  if(isDefined(level.var_c7e360f994ad771b)) {
    return false;
  }

  return true;
}

function private function_74c88b19105e8da1(params) {
  assert(isDefined(level.var_a61a85ad97fb6fae) && isDefined(level.var_a61a85ad97fb6fae.var_b37ac1fbd58a2809));

  foreach(flag in params.var_2b2b71e36771153) {
    if(arraycontains(level.var_a61a85ad97fb6fae.var_b37ac1fbd58a2809, flag)) {
      continue;
    }

    level.var_a61a85ad97fb6fae.var_b37ac1fbd58a2809[level.var_a61a85ad97fb6fae.var_b37ac1fbd58a2809.size] = flag;
  }
}

function private function_1e5808f6acd73b0a(params) {
  assert(isDefined(level.var_a61a85ad97fb6fae) && isDefined(level.var_a61a85ad97fb6fae.var_3750234583ec2c70));

  if(params.on) {
    level.var_a61a85ad97fb6fae.var_3750234583ec2c70[level.var_a61a85ad97fb6fae.var_3750234583ec2c70.size] = params.flag;
    return;
  }

  level.var_a61a85ad97fb6fae.var_3750234583ec2c70 = arrayremove(level.var_a61a85ad97fb6fae.var_3750234583ec2c70, params.flag);
}

function private function_c1f69cdb94b4a4ec(val, var_fed6e493c5ad3afc = 0) {
  self endon(#"disconnect");
  assert(isDefined(val));
  self setplayerdata(level.var_6f9b00680ed002d8, "auto_save_available", val);
  self setplayerdata(level.var_6f9b00680ed002d8, "auto_save_due_to_pause_timer", var_fed6e493c5ad3afc);

  if(level.gamemodebundle.var_823ca58a582dbbc0) {
    self setplayerdata(level.var_6f9b00680ed002d8, "auto_save_type", 0);
  }

  waitframe();
  self function_432458e83a394206(2);
}

function private function_41bc4ff446281d86() {
  level endon(#"game_ended");
  assert(function_18a588678157c46b());
  level waittill(#"hash_ed5d7ed8f6aecadb");

  if(level.var_838b34ec9c6565aa) {
    return;
  }

  if(level.var_41e82ca9c2b4c55a || level.gameended) {
    return;
  }

  if(isDefined(game["telemetry"])) {
    game["telemetry"].var_dfe2eb9a94da993c = 1;
  }

  if(!function_dd4205207008db19()) {
    return;
  }

  function_93735ceb4a181e08(1, 1, 1);
  level.var_a61a85ad97fb6fae.var_9b56dda5ea34b207 = 1;

  foreach(player in level.players) {
    player setclientdvar(@ "hash_be8c1e50ae7da3ff", 1);
  }

  if(isDefined(game["telemetry"])) {
    game["telemetry"].var_f9203c8f3f51d8f5 = 1;
  }

  assert(game["<dev string:x24>"]["<dev string:x2f>"] == 77);
  level thread namespace_2c0a06b7d96890b6::forceend(77);
}

function private on_round_end(params) {
  level.var_a61a85ad97fb6fae.var_cfebebc6bef5c225 = 0;

  if(function_fcccc3d2a616b1c7()) {
    println("<dev string:x41>" + "<dev string:x4b>");
    function_86edbc1f14a42dc5();
  }

  function_e6b32a2e8af96e38(params.var_e7c2c09903c13bf7);

  if(function_18a588678157c46b()) {
    function_93735ceb4a181e08(1, 0);
  }

  setomnvar("ui_was_savegame_loaded_this_round", 0);
}

function private on_round_start(params) {
  if(function_fcccc3d2a616b1c7() && level.var_a61a85ad97fb6fae.var_cccdb0a426251ee0) {
    println("<dev string:x41>" + "<dev string:x7b>" + level.var_a61a85ad97fb6fae.num_players + "<dev string:xc7>" + level.var_a61a85ad97fb6fae.var_f16211aea557bf25);

    if(!zmsaveinvalidate()) {
      println("<dev string:x41>" + "<dev string:xdb>");
    } else {
      println("<dev string:x41>" + "<dev string:xee>");

      if(function_18a588678157c46b()) {
        function_e6b32a2e8af96e38(0);
        function_93735ceb4a181e08(1, 0);
      }
    }
  }

  level callback::remove("on_round_start", &on_round_start);
}

function private function_767619d07194353f() {
  assert(function_18a588678157c46b());
  level waittill(#"game_ended");
  function_6a9908477b8acef1();
}

function private function_2ad62ff5a4a3948c(exfil_players) {
  assert(function_18a588678157c46b());

  if(level.var_d59cf14644e9665e.var_ec79a780dfbb2ad7) {
    function_6a9908477b8acef1();
  }
}

function private function_6a9908477b8acef1() {
  if(!level.var_a61a85ad97fb6fae.var_f5f3283763443139) {
    return;
  }

  if(level.var_a61a85ad97fb6fae.var_a664e047f1bd1ffc) {
    return;
  }

  if(level.var_a61a85ad97fb6fae.var_9b56dda5ea34b207) {
    return;
  }

  println("<dev string:x41>" + "<dev string:x103>");

  if(!zmsaveinvalidate(1)) {
    println("<dev string:x41>" + "<dev string:xdb>");
    return;
  }

  println("<dev string:x41>" + "<dev string:xee>");
  level.var_a61a85ad97fb6fae.var_a664e047f1bd1ffc = 1;

  foreach(player in level.players) {
    player thread function_c1f69cdb94b4a4ec(0);
  }
}

function private function_ca7a2f36eb3cb433(weapon_index, var_ab3b6974c772d4) {
  var_b87c8459d148bf6a = spawnStruct();

  if(weapon_index == 0) {
    if(var_ab3b6974c772d4) {
      var_9638ea5ae0a5916f = self.a_saved_weapons["primary"];
      weapon = var_9638ea5ae0a5916f["weapon"];
    } else {
      weapon = item_weapon::function_e7484276ad85f220(#"hash_95573b006ee1ee86");
    }
  } else if(weapon_index == 1) {
    if(var_ab3b6974c772d4) {
      var_9638ea5ae0a5916f = self.a_saved_weapons["secondary"];
      weapon = var_9638ea5ae0a5916f["weapon"];
    } else {
      weapon = item_weapon::function_e7484276ad85f220(#"hash_95573c006ee1f039");
    }
  } else if(weapon_index == 2) {
    assert(-1);

    if(var_ab3b6974c772d4) {
      var_9638ea5ae0a5916f = self.a_saved_weapons["tertiary"];
      weapon = var_9638ea5ae0a5916f["weapon"];
    } else if(isDefined(self.var_cc1262e66dbb1c79) && self hasweapon(self.var_cc1262e66dbb1c79)) {
      weapon = self.var_cc1262e66dbb1c79;
    }
  } else if(weapon_index == 3) {
    assert(-1);

    if(var_ab3b6974c772d4) {
      var_9638ea5ae0a5916f = self.a_saved_weapons["third_weapon"];
      weapon = var_9638ea5ae0a5916f["weapon"];
    } else if(isDefined(self.var_3bf72dcd2775aa78) && zombie_perks::has_perk("specialty_z_mod") && self hasweapon(self.var_3bf72dcd2775aa78)) {
      weapon = self.var_3bf72dcd2775aa78;
    }
  } else {
    assertmsg("<dev string:x142>");
    return var_b87c8459d148bf6a;
  }

  var_b87c8459d148bf6a.weapon = weapon;

  if(isDefined(weapon) && weapon != level.weaponnone) {
    if(var_ab3b6974c772d4) {
      var_b87c8459d148bf6a.clip_ammo = var_9638ea5ae0a5916f["clip_right"];
      var_b87c8459d148bf6a.stock_ammo = var_9638ea5ae0a5916f["stock"];
      var_b87c8459d148bf6a.alt_clip_ammo = var_9638ea5ae0a5916f["alt_clip"];
      var_b87c8459d148bf6a.alt_stock_ammo = var_9638ea5ae0a5916f["alt_stock"];
      var_b87c8459d148bf6a.pap_level = var_9638ea5ae0a5916f["pap_level"];
      var_b87c8459d148bf6a.rarity = var_9638ea5ae0a5916f["rarity"];
      var_b87c8459d148bf6a.ammo_mod = var_9638ea5ae0a5916f["ammo_mod"];

      if(var_b87c8459d148bf6a.ammo_mod == "") {
        var_b87c8459d148bf6a.ammo_mod = "none";
      }
    } else {
      var_b87c8459d148bf6a.clip_ammo = self getweaponammoclip(weapon);
      var_b87c8459d148bf6a.stock_ammo = self getweaponammostock(weapon);
      altweapon = weapon getaltweapon();
      var_b87c8459d148bf6a.alt_clip_ammo = self getweaponammoclip(altweapon);
      var_b87c8459d148bf6a.alt_stock_ammo = self getweaponammostock(altweapon);
      var_b87c8459d148bf6a.pap_level = pack_a_punch::get_pap_level(weapon);
      var_b87c8459d148bf6a.rarity = item_weapon::function_fb81bd2fe070faa6(weapon);
      var_b87c8459d148bf6a.ammo_mod = ammo_mod::get_ammo_mod_name(weapon);

      if(var_b87c8459d148bf6a.ammo_mod == "") {
        var_b87c8459d148bf6a.ammo_mod = "none";
      }
    }
  }

  return var_b87c8459d148bf6a;
}

function private function_7c2c84c98a7a9977(var_85b15254d9d08b51 = 1) {
  loadout_struct = spawnStruct();
  loadout_struct.weapons = [];
  var_ab3b6974c772d4 = var_85b15254d9d08b51 && isDefined(self.a_saved_weapons);

  for(weapon_index = 0; weapon_index < 4; weapon_index++) {
    loadout_struct.weapons[weapon_index] = function_ca7a2f36eb3cb433(weapon_index, var_ab3b6974c772d4);
  }

  if(var_ab3b6974c772d4) {
    loadout_struct.lethal = spawnStruct();
    var_ebef3275e8dcc283 = self.a_saved_weapons["equip_primary"]["weapon"];

    if(isDefined(var_ebef3275e8dcc283)) {
      item = getscriptbundle(var_ebef3275e8dcc283.name);
      loadout_struct.lethal.ref = item.ref;
      loadout_struct.lethal.ammo = var_ebef3275e8dcc283.count;
    }

    loadout_struct.tactical = spawnStruct();
    var_5c9071d89fb08aa0 = self.a_saved_weapons["equip_secondary"]["weapon"];

    if(isDefined(var_5c9071d89fb08aa0)) {
      item = getscriptbundle(var_5c9071d89fb08aa0.name);
      loadout_struct.tactical.ref = item.ref;
      loadout_struct.tactical.ammo = var_5c9071d89fb08aa0.count;
    }

    loadout_struct.super = spawnStruct();
    loadout_struct.super.ref = self.a_saved_weapons["super"]["ref"];

    if(isDefined(loadout_struct.super.ref)) {
      loadout_struct.super.points = int(self.a_saved_weapons["super"]["points"]);
      loadout_struct.super.extra_points = int(self.a_saved_weapons["super"]["extra_points"]);
    }
  } else {
    loadout_struct.lethal = spawnStruct();
    loadout_struct.lethal.ref = equipment_mp::getcurrentequipment("primary");
    loadout_struct.lethal.ammo = equipment_mp::getequipmentslotammo("primary");
    loadout_struct.tactical = spawnStruct();
    loadout_struct.tactical.ref = equipment_mp::getcurrentequipment("secondary");
    loadout_struct.tactical.ammo = equipment_mp::getequipmentslotammo("secondary");
    loadout_struct.super = spawnStruct();
    loadout_struct.super.ref = supers_mp::getcurrentsuperref();

    if(isDefined(loadout_struct.super.ref)) {
      loadout_struct.super.points = int(supers_mp::getcurrentsuperpoints());
      loadout_struct.super.extra_points = int(self.overclockcharge ?? 0);
    }
  }

  return loadout_struct;
}

function private function_b307ddfb2258fbc3(params) {
  if(!isDefined(self.a_saved_weapons)) {
    self.var_efcb1d40c8085364 = 1;
    zm_utility::function_d47920bb0d5fa327();
  }
}

function private function_272ebe68c945c463(params) {
  if(self.var_efcb1d40c8085364) {
    self.a_saved_weapons = undefined;
    self.var_efcb1d40c8085364 = undefined;
  }
}

function private function_e498c41fd90a8d6(params) {
  if(self.var_efcb1d40c8085364) {
    self.a_saved_weapons = undefined;
    self.var_efcb1d40c8085364 = undefined;
  }
}

function private function_d10876b2c42aaf3d(var_d502348c16c8d691, path, var_9b69f851734acea6) {
  path[path.size] = var_d502348c16c8d691.ref;

  if(var_d502348c16c8d691.steps.size > 0 && var_d502348c16c8d691.var_e2b145e9336b99d1) {
    foreach(var_da4ab5938ba87f19, step in var_d502348c16c8d691.steps) {
      if(step.completed) {
        continue;
      }

      if(var_da4ab5938ba87f19 > 0) {
        var_72e55ab04fe9d84 = var_d502348c16c8d691.steps[var_da4ab5938ba87f19 - 1];
      } else {
        var_72e55ab04fe9d84 = undefined;
      }

      return function_d10876b2c42aaf3d(step, path, var_72e55ab04fe9d84);
    }
  }

  if(var_d502348c16c8d691.var_c51acbb2ef22425b && isDefined(var_9b69f851734acea6)) {
    path[path.size - 1] = var_9b69f851734acea6.ref;
    return [var_9b69f851734acea6, path];
  }

  return [var_d502348c16c8d691, path];
}

function private function_75ab4ebe60c8899e(quest, var_9c3b47fc1d714f47) {
  zmsavewrite("save", "quests", var_9c3b47fc1d714f47, "name", quest.ref);
  zmsavewrite("save", "quests", var_9c3b47fc1d714f47, "completed", quest.var_66751ff7ae3ea95f ?? quest.completed);

  if(quest.save_kvps.size > 16) {
    assertmsg("<dev string:x174>" + quest.ref);
    return false;
  }

  var_2a88723414227592 = 0;

  foreach(key, value in quest.save_kvps) {
    zmsavewrite("save", "quests", var_9c3b47fc1d714f47, "state_keys", var_2a88723414227592, key);
    zmsavewrite("save", "quests", var_9c3b47fc1d714f47, "state_values", var_2a88723414227592, value);
    var_2a88723414227592++;
  }

  while(var_2a88723414227592 < 16) {
    zmsavewrite("save", "quests", var_9c3b47fc1d714f47, "state_keys", var_2a88723414227592, "");
    zmsavewrite("save", "quests", var_9c3b47fc1d714f47, "state_values", var_2a88723414227592, 0);
    var_2a88723414227592++;
  }

  respawn_round = quest.var_879cab6847ffd6c ?? 0;
  zmsavewrite("save", "quests", var_9c3b47fc1d714f47, "respawn_round", respawn_round);

  if(quest.completed) {
    return true;
  }

  var_7be076c9078045aa = quest.steps[quest.var_7be076c9078045aa];

  if(quest.var_7be076c9078045aa > 0) {
    var_9b69f851734acea6 = quest.steps[quest.var_7be076c9078045aa - 1];
  } else {
    var_9b69f851734acea6 = undefined;
  }

  [var_baa8f144347bc9d3, path] = function_d10876b2c42aaf3d(var_7be076c9078045aa, [], var_9b69f851734acea6);

  if(path.size > 4) {
    assertmsg("<dev string:x1b5>" + quest.ref);
    return false;
  }

  if(var_baa8f144347bc9d3.steps.size > 10) {
    assertmsg("<dev string:x1f1>" + quest.ref);
    return false;
  }

  var_1f42fb5079240912 = 0;

  foreach(step in path) {
    zmsavewrite("save", "quests", var_9c3b47fc1d714f47, "path", var_1f42fb5079240912, step);
    var_1f42fb5079240912++;
  }

  while(var_1f42fb5079240912 < 4) {
    zmsavewrite("save", "quests", var_9c3b47fc1d714f47, "path", var_1f42fb5079240912, "");
    var_1f42fb5079240912++;
  }

  active_step_progress = var_baa8f144347bc9d3.current_progress ?? 0;
  zmsavewrite("save", "quests", var_9c3b47fc1d714f47, "active_step_progress", active_step_progress);
  var_da4ab5938ba87f19 = 0;

  foreach(var_ca114aa12dee1e8e in var_baa8f144347bc9d3.steps) {
    name = var_ca114aa12dee1e8e.ref;
    completed = var_ca114aa12dee1e8e.completed;
    progress = var_ca114aa12dee1e8e.current_progress ?? 0;
    zmsavewrite("save", "quests", var_9c3b47fc1d714f47, "substeps", var_da4ab5938ba87f19, "name", name);
    zmsavewrite("save", "quests", var_9c3b47fc1d714f47, "substeps", var_da4ab5938ba87f19, "completed", completed);
    zmsavewrite("save", "quests", var_9c3b47fc1d714f47, "substeps", var_da4ab5938ba87f19, "progress", progress);
    var_da4ab5938ba87f19++;
  }

  while(var_da4ab5938ba87f19 < 10) {
    zmsavewrite("save", "quests", var_9c3b47fc1d714f47, "substeps", var_da4ab5938ba87f19, "name", "");
    zmsavewrite("save", "quests", var_9c3b47fc1d714f47, "substeps", var_da4ab5938ba87f19, "completed", 0);
    zmsavewrite("save", "quests", var_9c3b47fc1d714f47, "substeps", var_da4ab5938ba87f19, "progress", 0);
    var_da4ab5938ba87f19++;
  }

  return true;
}

function private function_d340b45ece772c48(var_235e47addd9fdfd3) {
  println("<dev string:x41>" + "<dev string:x230>");
  zmsavewrite("save_version", 1);
  println("<dev string:x41>" + "<dev string:x241>" + 1);
  round_number = zm_round_logic::function_c00961f92fc28240();
  assert(round_number >= 1);

  if(var_235e47addd9fdfd3) {
    round_number++;

    if(level.var_dc917abcf5b8f749 > 0) {
      round_number = level.var_dc917abcf5b8f749;
    }
  }

  zmsavewrite("save", "round_num", round_number);
  println("<dev string:x41>" + "<dev string:x252>" + round_number);
  round_cap = zm_round_logic::function_67630f81d99519bb();
  assert(isDefined(round_cap) && round_number >= 1);
  zmsavewrite("save", "round_cap", round_cap);
  println("<dev string:x41>" + "<dev string:x268>" + round_cap);
  timestamp = getsystemtime();
  assert(timestamp > 0);
  zmsavewrite("save", "timestamp", timestamp);
  println("<dev string:x41>" + "<dev string:x27b>" + timestamp);
  var_3a3dbeb79c9ee3f6 = level utility::flag("rampage_inducer_activated");
  zmsavewrite("save", "rampage_inducer_activated", var_3a3dbeb79c9ee3f6);
  println("<dev string:x41>" + "<dev string:x28e>" + var_3a3dbeb79c9ee3f6);
  num_global_perks_purchased = level.var_af8e5ce115d7696f ?? 0;
  zmsavewrite("save", "num_global_perks_purchased", num_global_perks_purchased);
  println("<dev string:x41>" + "<dev string:x2a7>" + num_global_perks_purchased);
  zmsavewrite("save", "perk_threshold_reached", istrue(level.var_865fa84b8f7cc220));
  println("<dev string:x41>" + "<dev string:x2cb>" + istrue(level.var_865fa84b8f7cc220));
  min_elite_round_appearance = zm_round_spawning::function_30c3e881d71480cb();
  zmsavewrite("save", "min_elite_round_appearance", min_elite_round_appearance);
  println("<dev string:x41>" + "<dev string:x2ec>" + min_elite_round_appearance);
  var_aba266c8200a8328 = [];
  var_a1ffaa8cd30f2c9b = 0;
  var_40448ab321ce6857 = 0;
  zombies = getaiarray(zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in zombies) {
    if((zombie.aicategory == "elite" || zombie.aicategory == "hvt") && !zombie.var_e7095781f14d8c2d) {
      var_d0c6b7fe2f128d03 = zombie zm_cleanup_manager::function_2e86e8bdc66ba7ef();

      if(isDefined(var_d0c6b7fe2f128d03)) {
        var_a1ffaa8cd30f2c9b++;

        if(zombie.var_104b92bfbd83cbbb == "dev_spawned") {
          var_40448ab321ce6857++;
        }

        var_d0c6b7fe2f128d03.aitype = zombie.subclass;
        var_d0c6b7fe2f128d03.metabones = zombie function_cb1bdec1d3f29cd3();

        if(var_aba266c8200a8328.size < 8) {
          var_aba266c8200a8328[var_aba266c8200a8328.size] = var_d0c6b7fe2f128d03;
        }
      }
    }
  }

  assert(var_a1ffaa8cd30f2c9b - var_40448ab321ce6857 <= 8, "<dev string:x315>" + 8 + "<dev string:x340>" + var_a1ffaa8cd30f2c9b + "<dev string:x351>" + var_40448ab321ce6857);
  var_d7b8bd7f80a05bd8 = 0;

  foreach(var_d0c6b7fe2f128d03 in var_aba266c8200a8328) {
    zmsavewrite("save", "elite_zombies", var_d7b8bd7f80a05bd8, "subclass", var_d0c6b7fe2f128d03.aitype);
    zmsavewrite("save", "elite_zombies", var_d7b8bd7f80a05bd8, "health", var_d0c6b7fe2f128d03.var_ef5685f9d6a63957 ?? 0);
    zmsavewrite("save", "elite_zombies", var_d7b8bd7f80a05bd8, "max_health", var_d0c6b7fe2f128d03.var_b929d7240547f433 ?? 0);
    metabone_index = 0;

    foreach(metabone in var_d0c6b7fe2f128d03.metabones) {
      zmsavewrite("save", "elite_zombies", var_d7b8bd7f80a05bd8, "metabones", metabone_index, "name", metabone.name);
      zmsavewrite("save", "elite_zombies", var_d7b8bd7f80a05bd8, "metabones", metabone_index, "is_active", metabone.is_active);
      zmsavewrite("save", "elite_zombies", var_d7b8bd7f80a05bd8, "metabones", metabone_index, "state_index", metabone.state_index);
      metabone_index++;
    }

    while(metabone_index < 14) {
      zmsavewrite("save", "elite_zombies", var_d7b8bd7f80a05bd8, "metabones", metabone_index, "name", "");
      zmsavewrite("save", "elite_zombies", var_d7b8bd7f80a05bd8, "metabones", metabone_index, "is_active", 0);
      zmsavewrite("save", "elite_zombies", var_d7b8bd7f80a05bd8, "metabones", metabone_index, "state_index", 0);
      metabone_index++;
    }

    var_d7b8bd7f80a05bd8++;
  }

  println("<dev string:x41>" + "<dev string:x365>");

  while(var_d7b8bd7f80a05bd8 < 8) {
    zmsavewrite("save", "elite_zombies", var_d7b8bd7f80a05bd8, "subclass", "");
    var_d7b8bd7f80a05bd8++;
  }

  var_2df7f5ec44901941 = doorbuy::function_ebd700ab45c45880();
  var_d7b8bd7f80a05bd8 = 0;

  if(var_2df7f5ec44901941 > 48 || level.var_a61a85ad97fb6fae.var_b37ac1fbd58a2809.size > var_2df7f5ec44901941) {
    assertmsg("<dev string:x37a>");
  } else {
    foreach(flag in level.var_a61a85ad97fb6fae.var_b37ac1fbd58a2809) {
      zmsavewrite("save", "enabled_doors", var_d7b8bd7f80a05bd8, flag);
      var_d7b8bd7f80a05bd8++;
    }

    println("<dev string:x41>" + "<dev string:x3a5>");
  }

  while(var_d7b8bd7f80a05bd8 < 48) {
    zmsavewrite("save", "enabled_doors", var_d7b8bd7f80a05bd8, "");
    var_d7b8bd7f80a05bd8++;
  }

  var_21d71dae194b819 = electric_power_switch::function_dec0a4e06ef0b6b2();
  var_d7b8bd7f80a05bd8 = 0;

  if(var_21d71dae194b819 > 4 || level.var_a61a85ad97fb6fae.var_3750234583ec2c70.size > var_21d71dae194b819) {
    assertmsg("<dev string:x3b2>");
  } else {
    foreach(flag in level.var_a61a85ad97fb6fae.var_3750234583ec2c70) {
      zmsavewrite("save", "enabled_power_switches", var_d7b8bd7f80a05bd8, flag);
      var_d7b8bd7f80a05bd8++;
    }

    println("<dev string:x41>" + "<dev string:x3e5>");
  }

  while(var_d7b8bd7f80a05bd8 < 4) {
    zmsavewrite("save", "enabled_power_switches", var_d7b8bd7f80a05bd8, "");
    var_d7b8bd7f80a05bd8++;
  }

  num_used = level.var_410b736ba41817c2 ?? 0;
  num_moved = level.var_1c98168ff9213851 ?? 0;
  zmsavewrite("save", "magic_box_state", "num_used", num_used);
  zmsavewrite("save", "magic_box_state", "num_moved", num_moved);
  var_b87109bd1d9e6884 = 0;

  if(isDefined(level.var_1bbb5557537e2c0c)) {
    foreach(var_1fb242bbb1a67fdf in level.var_1bbb5557537e2c0c) {
      if(var_1fb242bbb1a67fdf.var_f14b2b4820b635e7) {
        var_b87109bd1d9e6884 = 1;
        zone_name = "";
        var_9e58d50613361f46 = getclosestpointonnavmesh(var_1fb242bbb1a67fdf.origin);

        if(isDefined(var_9e58d50613361f46)) {
          zone = zone_manager::function_90e5c3e2272b0130(var_9e58d50613361f46);

          if(isDefined(zone.zone_name)) {
            zone_name = zone.zone_name;
          }
        }

        zmsavewrite("save", "magic_box_state", "current_zone", zone_name);
        println("<dev string:x41>" + "<dev string:x3fb>" + zone_name);
        break;
      }
    }
  }

  if(!var_b87109bd1d9e6884) {
    zmsavewrite("save", "magic_box_state", "current_zone", "");
  }

  if(isDefined(level.var_69fdad347dd6817)) {
    foreach(index, var_b1f7abe865a9033e in level.var_69fdad347dd6817) {
      if(var_b1f7abe865a9033e.activated) {
        zmsavewrite("save", "chompy_state", index, "current_zone", var_b1f7abe865a9033e.zone);
        println("<dev string:x41>" + "<dev string:x410>" + var_b1f7abe865a9033e.zone);
      }
    }
  }

  if(isDefined(level.var_27f7b165ac055579)) {
    zmsavewrite("save", "og_barnacle_spawned_num", level.var_bb5b506ca2aa7e9c);

    foreach(index, barnacle in level.var_dd4934634f10572f) {
      zmsavewrite("save", "barnacle", index, "index", barnacle.var_d7b8bd7f80a05bd8);

      if(barnacle getscriptablepartstate("body") == "healthy") {
        zmsavewrite("save", "barnacle", index, "alive", 1);
      } else {
        zmsavewrite("save", "barnacle", index, "alive", 0);
      }

      if(isDefined(barnacle.respawn_round)) {
        zmsavewrite("save", "barnacle", index, "barnacle_respawn_round", barnacle.respawn_round);
        continue;
      }

      zmsavewrite("save", "barnacle", index, "barnacle_respawn_round", 0);
    }
  }

  if(isDefined(level.melted_mannequins)) {
    if(level.melted_mannequins.size > 16) {
      assertmsg("<dev string:x422>");
      utility::array_slice(level.melted_mannequins, 0, 16);
    }

    for(i = 0; i < level.melted_mannequins.size; i++) {
      zmsavewrite("save", "melted_mannequins", i, level.melted_mannequins[i]);
    }

    println("<dev string:x41>" + "<dev string:x46f>");
  }

  var_536bdcba70828281 = [];
  var_d99effd565aaa2bd = 0;

  foreach(quest in level.var_d5276f667352396b) {
    if(!isstruct(quest)) {
      continue;
    }

    if(quest.var_b778eacd31f02ff) {
      continue;
    }

    var_d99effd565aaa2bd++;

    if(!quest.started) {
      continue;
    }

    var_536bdcba70828281[var_536bdcba70828281.size] = quest;
  }

  var_9c3b47fc1d714f47 = 0;

  if(var_d99effd565aaa2bd > 30) {
    assertmsg("<dev string:x488>");
  } else {
    foreach(quest in var_536bdcba70828281) {
      if(function_75ab4ebe60c8899e(quest, var_9c3b47fc1d714f47)) {
        var_9c3b47fc1d714f47++;
      }
    }

    println("<dev string:x41>" + "<dev string:x4b4>");
  }

  while(var_9c3b47fc1d714f47 < 30) {
    zmsavewrite("save", "quests", var_9c3b47fc1d714f47, "name", "");
    var_9c3b47fc1d714f47++;
  }

  var_a6298b97d8ffe4aa = level.var_ce5e5942087ede11.size;

  if(var_a6298b97d8ffe4aa > 0) {
    var_d7b8bd7f80a05bd8 = 0;

    if(var_a6298b97d8ffe4aa > 30) {
      assertmsg("<dev string:x4c2>");
    } else {
      foreach(var_5da41f753c50cd3d in level.var_ce5e5942087ede11) {
        if(level.var_c4ffb30e278ebec8[var_5da41f753c50cd3d]) {
          zmsavewrite("save", "relics_active", var_d7b8bd7f80a05bd8, level.var_c4ffb30e278ebec8[var_5da41f753c50cd3d].lootid);
        }

        var_d7b8bd7f80a05bd8++;
      }

      println("<dev string:x41>" + "<dev string:x4f5>");
    }

    while(var_d7b8bd7f80a05bd8 < 30) {
      zmsavewrite("save", "relics_active", var_d7b8bd7f80a05bd8, 0);
      var_d7b8bd7f80a05bd8++;
    }
  }

  if(isDefined(level.timetravel)) {
    timeline = utility::flag("timetravel_ongoing") ? namespace_45988aed0166403c::function_7b4162b8c772a518() : level.timetravel.timeline;
    zmsavewrite("save", "timetravel_timeline", timeline.name);
    println("<dev string:x41>" + "<dev string:x50a>" + timeline.name);
  }

  if(isDefined(level.var_318f9e2681ca206e)) {
    zmsavewrite("save", "timewarps_init", istrue(level.var_318f9e2681ca206e.initialized));
    println("<dev string:x41>" + "<dev string:x52f>" + level.var_318f9e2681ca206e.initialized);
  }

  if(isDefined(level.var_30c64411a4a3469f)) {
    zmsavewrite("save", "seed", level.var_30c64411a4a3469f);
    println("<dev string:x41>" + "<dev string:x54e>" + level.var_30c64411a4a3469f);
  }

  println("<dev string:x41>" + "<dev string:x55c>");
}

function private function_cb1bdec1d3f29cd3() {
  metabones = [];

  if(self.metabones) {
    metabones_def = metabone::get_metabones_def(self.metabones.bundle_name);

    foreach(metabone in metabones_def.metabones) {
      metabone_info = self.metabones.info[metabone.name];
      var_a8610d1ed8a406eb = spawnStruct();
      var_a8610d1ed8a406eb.name = metabone.name;
      var_a8610d1ed8a406eb.is_active = metabone_info.is_active;
      var_a8610d1ed8a406eb.state_index = metabone_info.current_state_index ?? 0;
      metabones[metabones.size] = var_a8610d1ed8a406eb;
    }
  }

  return metabones;
}

function function_f3c9efa4222079f(type, var_6787895101874fb4) {
  self endon(#"disconnect");
  println("<dev string:x41>" + "<dev string:x570>" + self getentitynumber() + "<dev string:x578>");
  params = spawnStruct();
  callback::callback(#"hash_f2c79b44bf002ece", params);
  self.var_f09d95abf79cd6b6 = var_6787895101874fb4;

  if(self.sessionstate == "playing" && isalive(self)) {
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "player_spawn_state", "alive");
  } else if(self.var_5c81ab2cabcc273f) {
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "player_spawn_state", "respawn");
  } else {
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "player_spawn_state", "hotjoin");
  }

  loadout_struct = function_7c2c84c98a7a9977();
  weapon_index = 0;

  for(weapon_index = 0; weapon_index < 4; weapon_index++) {
    var_b87c8459d148bf6a = loadout_struct.weapons[weapon_index];
    weapon = var_b87c8459d148bf6a.weapon;

    if(!isDefined(weapon) || weapon == level.weaponnone) {
      function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "weapon_setup", "weaponLootID", 0);
      continue;
    }

    var_7068c97ad157148 = weapon::getweaponrootname(weapon);
    loot_id = loot::getlootidfromref(var_7068c97ad157148) ?? 0;
    variant_id = weapon.variantid ?? 0;
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "weapon_setup", "weaponLootID", loot_id);
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "weapon_setup", "weaponVariantID", variant_id);
    attachments = getweaponattachments(weapon);
    var_b8195033cf8c432 = 0;
    var_b68dc114fe2a190e = weapon.attachmentvarindices;
    var_5c215cf93fd669e2 = weapon::getbaseweaponattachdefaulttoidmap(var_7068c97ad157148);

    for(var_4345f239ffa3344 = 0; var_4345f239ffa3344 < attachments.size && var_b8195033cf8c432 < 16; var_4345f239ffa3344++) {
      if(!isDefined(var_5c215cf93fd669e2[attachments[var_4345f239ffa3344]])) {
        var_7de055bc6565db1e = function_333a08591af6b59(weapon, attachments[var_4345f239ffa3344]);

        if(isDefined(var_7de055bc6565db1e)) {
          var_34e8a6c7d5d1dbea = getscriptbundlefieldvalue(var_7de055bc6565db1e, #"lootid") ?? 0;
        } else {
          var_34e8a6c7d5d1dbea = 0;
        }

        function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "weapon_setup", "attachmentSetup", var_b8195033cf8c432, "attachmentLootID", var_34e8a6c7d5d1dbea);
        function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "weapon_setup", "attachmentSetup", var_b8195033cf8c432, "attachmentVariantID", var_b68dc114fe2a190e[attachments[var_4345f239ffa3344]] ?? 0);
        var_b8195033cf8c432++;
      }
    }

    while(var_b8195033cf8c432 < 16) {
      function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "weapon_setup", "attachmentSetup", var_b8195033cf8c432, "attachmentLootID", 0);
      function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "weapon_setup", "attachmentSetup", var_b8195033cf8c432, "attachmentVariantID", 0);
      var_b8195033cf8c432++;
    }

    if(isDefined(weapon.camo)) {
      var_7cfa0871d5ca3ba3 = loot::getlootidfromref(weapon.camo) ?? "camo_none";
      function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "weapon_setup", "camoLootID", var_7cfa0871d5ca3ba3);
    }

    if(isDefined(weapon.reticle)) {
      var_eafc15f24be8abe7 = function_64144d3177c6bcce(weapon);

      if(isDefined(var_eafc15f24be8abe7)) {
        var_6b2f938d83166ab = getscriptbundlefieldvalue(var_eafc15f24be8abe7, #"lootid") ?? 0;
      } else {
        var_6b2f938d83166ab = 0;
      }

      function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "weapon_setup", "reticleLootID", var_6b2f938d83166ab);
    }

    if(isDefined(weapon.var_d6c5c33b303588a)) {
      function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "weapon_setup", "cosmeticAttachmentLootID", loot::getlootidfromref(weapon.var_d6c5c33b303588a.charmref));
    }

    stickers = [weapon.stickerslot0, weapon.stickerslot1, weapon.stickerslot2, weapon.stickerslot3, weapon.var_73762c7cb8b2063 ?? "sticker_none"];
    slot = 0;

    foreach(slot, sticker in stickers) {
      if(sticker == "sticker_none" || sticker == "none") {
        function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "weapon_setup", "stickerLootIDs", slot, 0);
        continue;
      }

      function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "weapon_setup", "stickerLootIDs", slot, loot::getlootidfromref(getsubstr(sticker, 2)));
    }

    clip_ammo = var_b87c8459d148bf6a.clip_ammo;
    stock_ammo = var_b87c8459d148bf6a.stock_ammo;
    alt_clip_ammo = var_b87c8459d148bf6a.alt_clip_ammo;
    alt_stock_ammo = var_b87c8459d148bf6a.alt_stock_ammo;
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "clip_ammo", clip_ammo);
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "stock_ammo", stock_ammo);
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "alt_clip_ammo", alt_clip_ammo);
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "alt_stock_ammo", alt_stock_ammo);
    pap_level = var_b87c8459d148bf6a.pap_level;
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "pack_level", pap_level);
    var_a486557eb8209c53 = loot::getlootidfromref(self.var_60c2ab39157e81d2[weapon.var_1616e6fbba9a722d] ?? "camo_none");
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "camo_lootID_before_pap", var_a486557eb8209c53);
    rarity = var_b87c8459d148bf6a.rarity;
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "rarity", rarity);
    ammo_mod = var_b87c8459d148bf6a.ammo_mod;
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "ammo_mod", ammo_mod);

    if(level.var_78b06bc85775ee0.size > 0) {
      is_wallbuy_weapon = arraycontains(level.var_78b06bc85775ee0, weapon);
      function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "is_wallbuy_weapon", is_wallbuy_weapon);
    } else {
      function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "is_wallbuy_weapon", 0);
    }

    if(level.var_73d6fa41113ea1a8.size > 0) {
      is_magicbox_weapon = arraycontains(level.var_73d6fa41113ea1a8, weapon);
      function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "is_magicbox_weapon", is_magicbox_weapon);
    } else {
      function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "is_magicbox_weapon", 0);
    }

    var_1353699ce76de43a = self.var_ba3dc11e269136ed;
    var_56e7f2d9e9d31227 = level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_cd2564b3ce391581;

    if(var_56e7f2d9e9d31227.size > 0 || var_1353699ce76de43a.size > 0) {
      var_cca8e3ed20118448 = 0;

      if(isarray(var_1353699ce76de43a)) {
        var_cca8e3ed20118448 = arraycontains(var_1353699ce76de43a, weapon.basename);
      }

      if(!var_cca8e3ed20118448 && isarray(var_56e7f2d9e9d31227)) {
        var_cca8e3ed20118448 = arraycontains(var_56e7f2d9e9d31227, weapon.basename);
      }

      function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "is_quest_weapon_for_relic", var_cca8e3ed20118448);
    } else {
      function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "is_quest_weapon_for_relic", 0);
    }

    println("<dev string:x41>" + "<dev string:x584>" + var_6787895101874fb4 + "<dev string:x59a>" + weapon_index + "<dev string:x5aa>" + var_7068c97ad157148 + "<dev string:x5b2>" + pap_level);
  }

  lethal = loadout_struct.lethal.ref;
  var_9d32f86144929bbf = loadout_struct.lethal.ammo;

  if(isDefined(lethal) && isDefined(var_9d32f86144929bbf)) {
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "equipments", 0, "name", lethal);
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "equipments", 0, "count", var_9d32f86144929bbf);
    println("<dev string:x41>" + "<dev string:x584>" + var_6787895101874fb4 + "<dev string:x5b9>" + lethal);
  } else {
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "equipments", 0, "name", "none");
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "equipments", 0, "count", 0);
  }

  tactical = loadout_struct.tactical.ref;
  var_419c0bc00d555e1a = loadout_struct.tactical.ammo;

  if(isDefined(tactical) && isDefined(var_419c0bc00d555e1a)) {
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "equipments", 1, "name", tactical);
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "equipments", 1, "count", var_419c0bc00d555e1a);
    println("<dev string:x41>" + "<dev string:x584>" + var_6787895101874fb4 + "<dev string:x5c3>" + tactical);
  } else {
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "equipments", 1, "name", "none");
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "equipments", 1, "count", 0);
  }

  super = loadout_struct.super.ref;

  if(isDefined(super)) {
    super = supers_mp::function_8738421e46f2cfbc(super);
    points = loadout_struct.super.points;
    extra_points = loadout_struct.super.extra_points;
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "super", "name", super);
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "super", "charge", points);
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "super", "extra_charge", extra_points);
    println("<dev string:x41>" + "<dev string:x584>" + var_6787895101874fb4 + "<dev string:x5cf>" + super);
  } else {
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "super", "name", "none");
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "super", "charge", 0);
  }

  essence = int(currency::get_currency_amount(#"essence"));
  salvage = int(currency::get_currency_amount(#"salvage"));
  rare_salvage = int(currency::get_currency_amount(#"rare_salvage"));
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "essence", essence);
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "salvage", salvage);
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "rare_salvage", rare_salvage);
  println("<dev string:x41>" + "<dev string:x584>" + var_6787895101874fb4 + "<dev string:x5d8>" + essence + "<dev string:x5e3>" + salvage + "<dev string:x5ee>" + rare_salvage);
  self_revive_count = laststand::function_7072b516e6cffb7c();
  self_revive_used = self.var_aecc486f34e4dd66 ?? 0;
  self_revive_crafted = self.var_3b2b912816c110b4 ?? 0;
  var_b53104638561a651 = self.var_b53104638561a651 ?? 0;
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "self_revive_count", self_revive_count);
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "self_revive_used", self_revive_used);
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "self_revive_crafted", self_revive_crafted);
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "downs", var_b53104638561a651);
  println("<dev string:x41>" + "<dev string:x584>" + var_6787895101874fb4 + "<dev string:x5fe>" + self_revive_count + "<dev string:x613>" + self_revive_used + "<dev string:x61b>" + self_revive_crafted + "<dev string:x626>" + var_b53104638561a651);
  armor_plates = armor::function_22290101992e4874();
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "armor_plates", armor_plates);
  armor_level = self.platecarrierlevel ?? 1;
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "armor_level", armor_level);
  println("<dev string:x41>" + "<dev string:x584>" + var_6787895101874fb4 + "<dev string:x635>" + armor_plates + "<dev string:x645>" + armor_level);
  loot_key_level = self.var_7cdcfc5fb5849f1a ?? 0;
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "loot_key_level", loot_key_level);
  println("<dev string:x41>" + "<dev string:x584>" + var_6787895101874fb4 + "<dev string:x654>" + loot_key_level);
  total_purchased_perks = self.total_purchased_perks ?? 0;
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "total_purchased_perks", total_purchased_perks);
  active_perks = zombie_perks::function_dd0c371138c3ae0d();
  perma_perks = self.perma_perks;
  purchased_perks = [];

  if(self.var_9617244d7b4c2ae0.size > 0) {
    count = 0;

    foreach(perk, bought in self.var_9617244d7b4c2ae0) {
      purchased_perks[count] = perk;
      count++;
    }
  }

  if(self.var_e39ecdb6e8092826) {
    if(isDefined(self.var_601e02a7a3cf108f.var_d2526179d91798d6)) {
      foreach(perk in self.var_601e02a7a3cf108f.var_d2526179d91798d6) {
        if(!arraycontains(active_perks, perk)) {
          active_perks[active_perks.size] = perk;
        }
      }
    }
  }

  var_d7b8bd7f80a05bd8 = 0;

  if(active_perks.size > 16) {
    assertmsg("<dev string:x666>");
  } else {
    foreach(index, perk in active_perks) {
      function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "active_perks", index, perk);
      println("<dev string:x41>" + "<dev string:x584>" + var_6787895101874fb4 + "<dev string:x691>" + perk);
      var_d7b8bd7f80a05bd8++;
    }
  }

  for(index = var_d7b8bd7f80a05bd8; index < 16; index++) {
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "active_perks", index, "none");
  }

  var_d7b8bd7f80a05bd8 = 0;

  if(purchased_perks.size > 16) {
    assertmsg("<dev string:x666>");
  } else {
    foreach(index, perk in purchased_perks) {
      function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "purchased_perks", index, perk);
      println("<dev string:x41>" + "<dev string:x584>" + var_6787895101874fb4 + "<dev string:x699>" + perk);
      var_d7b8bd7f80a05bd8++;
    }
  }

  for(index = var_d7b8bd7f80a05bd8; index < 16; index++) {
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "purchased_perks", index, "none");
  }

  var_d7b8bd7f80a05bd8 = 0;

  if(perma_perks.size > 16) {
    assertmsg("<dev string:x666>");
  } else {
    foreach(index, perk in perma_perks) {
      function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "perma_perks", index, perk);
      println("<dev string:x41>" + "<dev string:x584>" + var_6787895101874fb4 + "<dev string:x6ab>" + perk);
      var_d7b8bd7f80a05bd8++;
    }
  }

  for(index = var_d7b8bd7f80a05bd8; index < 16; index++) {
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "perma_perks", index, "none");
  }

  var_fe415bc3ec2d0386 = int(self.var_6b07486215a175b0 ?? 0);
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "super_increased_cost", var_fe415bc3ec2d0386);
  var_d7b8bd7f80a05bd8 = 0;
  var_7b31b3b5b53c8c23 = getnoentvolumearray("lc_trigger", "targetname");

  foreach(index, trigger in var_7b31b3b5b53c8c23) {
    if(index < 16) {
      function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "active_loose_change", index, trigger.script_noteworthy);
      println("<dev string:x41>" + "<dev string:x584>" + var_6787895101874fb4 + "<dev string:x6b9>" + trigger.script_noteworthy);
      var_d7b8bd7f80a05bd8++;
      continue;
    }

    break;
  }

  for(index = var_d7b8bd7f80a05bd8; index < 16; index++) {
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "active_loose_change", index, "none");
  }

  score_earned = self.total_score_earned ?? 0;
  kills = self.pers["kills"] ?? 0;
  critical_kills = self.pers["extrascore2"] ?? 0;
  doorbuys_opened = self.var_dca93285457bf509 ?? 0;
  var_ffb0110a76017186 = self.revivecount ?? 0;
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "scoreboard", "total_score", score_earned);
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "scoreboard", "kills", kills);
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "scoreboard", "critical_kills", critical_kills);
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "scoreboard", "doorbuys_opened", doorbuys_opened);
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "scoreboard", "revives", var_ffb0110a76017186);
  println("<dev string:x41>" + "<dev string:x584>" + var_6787895101874fb4 + "<dev string:x6c9>" + score_earned + "<dev string:x6d8>" + kills + "<dev string:x6e1>" + critical_kills + "<dev string:x6f3>" + doorbuys_opened + "<dev string:x706>" + var_ffb0110a76017186);

  if(isDefined(self.var_b02f6e7abbbc8a84)) {
    assert(-1);

    for(index = 0; index < 3; index++) {
      slot = index + 1;

      if(isDefined(self.var_b02f6e7abbbc8a84[slot]) && self.var_b02f6e7abbbc8a84[slot] != "none") {
        var_66cc4d3d21a0ce0d = self.var_b02f6e7abbbc8a84[slot];
        is_enabled = bgb::is_enabled(var_66cc4d3d21a0ce0d);
        is_active = bgb::is_active(var_66cc4d3d21a0ce0d);
        time_left = 0;
        is_free = 0;

        if(isDefined(self.var_4317de3baf10e68d) && self.var_4317de3baf10e68d[0] === var_66cc4d3d21a0ce0d) {
          is_free = 1;
        }

        if(is_enabled || is_active) {
          assert(isDefined(level.bgb));

          switch (level.bgb[var_66cc4d3d21a0ce0d].var_882452eafdaa1626) {
            case #"hash_4f89286e3448ad44":
              assert(isDefined(self.var_8d1d0d504c72cca3[var_66cc4d3d21a0ce0d].start_time));
              assert(isDefined(self.var_8d1d0d504c72cca3[var_66cc4d3d21a0ce0d].var_9880e9f171632314));
              time_elapsed = gettime() - self.var_8d1d0d504c72cca3[var_66cc4d3d21a0ce0d].start_time;
              time_left = maxint(0, int(self.var_8d1d0d504c72cca3[var_66cc4d3d21a0ce0d].var_9880e9f171632314 * 1000) - time_elapsed);
              break;
            case #"hash_d80a36cf43c842b8":
              assert(isDefined(self.var_8d1d0d504c72cca3[var_66cc4d3d21a0ce0d].var_6190868f929cedfd));
              time_left = maxint(0, self.var_8d1d0d504c72cca3[var_66cc4d3d21a0ce0d].var_6190868f929cedfd - 1);
              break;
            case #"hash_d9a7b65f9477385c":
              if(var_66cc4d3d21a0ce0d == "support_group") {
                xuid = function_fffbd405b1911268(self getxuid());
                time_left = level.var_60ef36d37839ce06[xuid][var_66cc4d3d21a0ce0d] ?? 0;
                is_enabled = 1;
              }

              break;
            case #"hash_a77aa76e7d308f7f":
              if(var_66cc4d3d21a0ce0d == "round_off") {
                xuid = function_fffbd405b1911268(self getxuid());
                time_left = level.var_60ef36d37839ce06[xuid][var_66cc4d3d21a0ce0d] ?? 0;
              }

              break;
            default:
              break;
          }
        }

        function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "gums", index, "ref", var_66cc4d3d21a0ce0d);
        function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "gums", index, "is_enabled", is_enabled);
        function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "gums", index, "time_left", time_left);
        function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "gums", index, "is_free", is_free);
        println("<dev string:x41>" + "<dev string:x584>" + var_6787895101874fb4 + "<dev string:x711>" + var_66cc4d3d21a0ce0d);
        continue;
      }

      function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "gums", index, "ref", "");
    }
  }

  killstreak = item_killstreak::function_10455a493907eeff();

  if(isDefined(killstreak) && isDefined(killstreak.ref) && killstreak.ref != "" && !bgb::is_active("support_group")) {
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "support_killstreak", killstreak.ref);
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "support_killstreak_count", killstreak.count);
    println("<dev string:x41>" + "<dev string:x584>" + var_6787895101874fb4 + "<dev string:x718>" + killstreak.ref);
  } else {
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "support_killstreak", "none");
  }

  if(bgb::is_active("support_group") && isDefined(self.var_315c5a0ed0aca644)) {
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "bgb_support_group_killstreak", self.var_315c5a0ed0aca644);
    println("<dev string:x41>" + "<dev string:x584>" + var_6787895101874fb4 + "<dev string:x726>" + self.var_315c5a0ed0aca644);
  } else {
    function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "bgb_support_group_killstreak", "none");
  }

  zone_name = "";
  zone = zone_manager::get_current_zone();

  if(isDefined(zone) && isDefined(zone.zone_name)) {
    zone_name = zone.zone_name;
  }

  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "spawn_zone", zone_name);
  var_20687d4d598bd660 = self.var_6f9595e5de90c2aa ?? 0;
  var_dfa2da77bb2d3266 = self.var_84cde01ffd2cb360 ?? 0;
  var_1def767665278361 = self.w_mod_savior_uses ?? 0;
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "num_dying_wish", var_20687d4d598bd660);
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "num_last_chance", var_dfa2da77bb2d3266);
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "w_mod_savior_uses", var_1def767665278361);
  has_gold_armor = self.var_a1faa64d8c07872e ?? 0;
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "has_gold_armor", has_gold_armor);
  first_time_getting_mule_kick = self.var_b35729a9ecacd84f ?? 0;
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "first_time_getting_mule_kick", first_time_getting_mule_kick);
  allow_instant_bgb_pack_switching = self.allow_instant_bgb_pack_switching ?? 0;
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "allow_instant_bgb_pack_switching", allow_instant_bgb_pack_switching);
  var_efd960f3c3cf6f19 = self.pers["telemetry"].var_efd960f3c3cf6f19;
  eliminations = (self.pers["telemetry"].eliminations ?? 0) + (var_efd960f3c3cf6f19.eliminations ?? 0);
  mq_completed = self.pers["telemetry"].mq_completed ?? 0;
  mq_progress_time_ms = 0;

  if(!mq_completed) {
    mq_progress_time_ms = var_efd960f3c3cf6f19.mq_progress_time_ms ?? 0;
    start_time_ms = game["telemetry"].start_time_ms ?? 0;
    mq_progress_time_ms += gettime() - start_time_ms;
  } else {
    mq_progress_time_ms = self.pers["telemetry"].var_53b694fabbb2a7f ?? 0;
  }

  utc_connect_time = self.pers["telemetry"].utc_connect_time_s ?? 0;
  time_played = getsystemtime() - utc_connect_time + (var_efd960f3c3cf6f19.var_d5e7b4081071bd31 ?? 0);
  special_elims = (self.pers["telemetry"].var_4b94a5f78a1af15c ?? 0) + (var_efd960f3c3cf6f19.var_4b94a5f78a1af15c ?? 0);
  elite_elims = (self.pers["telemetry"].var_20493845b7cc4a40 ?? 0) + (var_efd960f3c3cf6f19.var_20493845b7cc4a40 ?? 0);
  boss_elims = (self.pers["telemetry"].var_fdaa7c663c04e94a ?? 0) + (var_efd960f3c3cf6f19.var_fdaa7c663c04e94a ?? 0);
  pap_elims = (self.pers["telemetry"].var_d4d0546ddf7e15c7 ?? 0) + (var_efd960f3c3cf6f19.var_d4d0546ddf7e15c7 ?? 0);
  legendary_elims = (self.pers["telemetry"].var_c449c4f6a45b0b6f ?? 0) + (var_efd960f3c3cf6f19.var_c449c4f6a45b0b6f ?? 0);
  one_shot_kills = (self.pers["telemetry"].one_shot_kills ?? 0) + (var_efd960f3c3cf6f19.one_shot_kills ?? 0);
  match_id = var_efd960f3c3cf6f19.match_id ?? getonlinematchid();
  solo_paused_time_ms = function_e3cd85eead6e1fc7() + (var_efd960f3c3cf6f19.solo_paused_time_ms ?? 0);
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "eliminations", eliminations);
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "mq_progress_time_ms", mq_progress_time_ms);
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "mq_completed", mq_completed);
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "telemetry", "time_played", time_played);
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "telemetry", "special_elims", special_elims);
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "telemetry", "elite_elims", elite_elims);
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "telemetry", "boss_elims", boss_elims);
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "telemetry", "pap_elims", pap_elims);
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "telemetry", "legendary_elims", legendary_elims);
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "telemetry", "one_shot_kills", one_shot_kills);
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "telemetry", "match_id", match_id);
  function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "telemetry", "solo_paused_time_ms", solo_paused_time_ms);
  challenges_states = [istrue(self.var_b8e6a8c9bfecb39), istrue(self.var_1a750b53551a95c3), istrue(self.var_8ba28984e9b77eb8), istrue(self.var_bf28468f33958718), istrue(level.var_1ef53da1fb9bf43d), istrue(self.var_998090d04c25480b), level.var_cea2fe0ea477724a ?? 0, istrue(self.var_79944c65fa2e5812), istrue(self.var_f3bec54b0f7c7f42), istrue(self.var_ef61cba7fbdff827), istrue(self.var_b728f74baa7e0b47)];
  assert(challenges_states.size == 11, "<dev string:x746>");

  foreach(index, value in challenges_states) {
    if(index < 11) {
      function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "challenges_states", index, value);
    }
  }

  relics_states = [istrue(self.var_3df52cdafd7c3a3f), istrue(level.var_1241723eaf9538b), istrue(level.var_2d551b2a23bf56fb), istrue(level.var_dd5a72f42d9c38e), istrue(level.var_ae96560687cb440)];
  assert(relics_states.size == 5, "<dev string:x7b9>");

  foreach(index, value in relics_states) {
    if(index < 5) {
      function_bef5e50ebb3eeaab(type, "save", "players", var_6787895101874fb4, "relics_states", index, value);
    }
  }

  println("<dev string:x41>" + "<dev string:x584>" + var_6787895101874fb4 + "<dev string:x828>" + time_played + "<dev string:x837>" + eliminations + "<dev string:x840>" + special_elims + "<dev string:x851>" + elite_elims + "<dev string:x860>" + boss_elims + "<dev string:x86e>" + pap_elims + "<dev string:x87b>" + legendary_elims + "<dev string:x88e>" + one_shot_kills + "<dev string:x8a0>" + mq_progress_time_ms);
  params = spawnStruct();
  callback::callback(#"hash_4ee55d1a7046ff82", params);
  println("<dev string:x41>" + "<dev string:x570>" + self getentitynumber() + "<dev string:x8bd>");
}

function private function_32bea4a4f5eddb27(var_6787895101874fb4) {
  assert(var_6787895101874fb4 >= 0 && var_6787895101874fb4 < 4);
  println("<dev string:x41>" + "<dev string:x570>" + self getentitynumber() + "<dev string:x8cc>");
  self_revive_count = laststand::function_7072b516e6cffb7c();
  self_revive_used = self.var_aecc486f34e4dd66 ?? 0;
  self_revive_crafted = self.var_3b2b912816c110b4 ?? 0;
  var_b53104638561a651 = self.var_b53104638561a651 ?? 0;
  zmsavewrite("save", "players", var_6787895101874fb4, "self_revive_count", self_revive_count);
  zmsavewrite("save", "players", var_6787895101874fb4, "self_revive_used", self_revive_used);
  zmsavewrite("save", "players", var_6787895101874fb4, "self_revive_crafted", self_revive_crafted);
  zmsavewrite("save", "players", var_6787895101874fb4, "downs", var_b53104638561a651);
  var_20687d4d598bd660 = self.var_6f9595e5de90c2aa ?? 0;
  var_dfa2da77bb2d3266 = self.var_84cde01ffd2cb360 ?? 0;
  var_1def767665278361 = self.w_mod_savior_uses ?? 0;
  zmsavewrite("save", "players", var_6787895101874fb4, "num_dying_wish", var_20687d4d598bd660);
  zmsavewrite("save", "players", var_6787895101874fb4, "num_last_chance", var_dfa2da77bb2d3266);
  zmsavewrite("save", "players", var_6787895101874fb4, "w_mod_savior_uses", var_1def767665278361);
  println("<dev string:x41>" + "<dev string:x584>" + var_6787895101874fb4 + "<dev string:x5fe>" + self_revive_count + "<dev string:x613>" + self_revive_used + "<dev string:x61b>" + self_revive_crafted + "<dev string:x626>" + var_b53104638561a651);
  allow_instant_bgb_pack_switching = self.allow_instant_bgb_pack_switching ?? 0;
  zmsavewrite("save", "players", var_6787895101874fb4, "allow_instant_bgb_pack_switching", allow_instant_bgb_pack_switching);

  if(isDefined(self.var_b02f6e7abbbc8a84)) {
    assert(-1);

    for(index = 0; index < 3; index++) {
      slot = index + 1;

      if(isDefined(self.var_b02f6e7abbbc8a84[slot]) && self.var_b02f6e7abbbc8a84[slot] != "none") {
        var_66cc4d3d21a0ce0d = self.var_b02f6e7abbbc8a84[slot];
        is_enabled = bgb::is_enabled(var_66cc4d3d21a0ce0d);
        is_active = bgb::is_active(var_66cc4d3d21a0ce0d);
        time_left = 0;
        is_free = 0;

        if(isDefined(self.var_4317de3baf10e68d) && self.var_4317de3baf10e68d[0] === var_66cc4d3d21a0ce0d) {
          is_free = 1;
        }

        if(is_enabled || is_active) {
          assert(isDefined(level.bgb));

          switch (level.bgb[var_66cc4d3d21a0ce0d].var_882452eafdaa1626) {
            case #"hash_4f89286e3448ad44":
              assert(isDefined(self.var_8d1d0d504c72cca3[var_66cc4d3d21a0ce0d].start_time));
              assert(isDefined(self.var_8d1d0d504c72cca3[var_66cc4d3d21a0ce0d].var_9880e9f171632314));
              time_elapsed = gettime() - self.var_8d1d0d504c72cca3[var_66cc4d3d21a0ce0d].start_time;
              time_left = maxint(0, int(self.var_8d1d0d504c72cca3[var_66cc4d3d21a0ce0d].var_9880e9f171632314 * 1000) - time_elapsed);
              break;
            case #"hash_d80a36cf43c842b8":
              assert(isDefined(self.var_8d1d0d504c72cca3[var_66cc4d3d21a0ce0d].var_6190868f929cedfd));
              time_left = maxint(0, self.var_8d1d0d504c72cca3[var_66cc4d3d21a0ce0d].var_6190868f929cedfd - 1);
              break;
            case #"hash_d9a7b65f9477385c":
              if(var_66cc4d3d21a0ce0d == "support_group") {
                xuid = function_fffbd405b1911268(self getxuid());
                time_left = level.var_60ef36d37839ce06[xuid][var_66cc4d3d21a0ce0d];
                is_enabled = 1;
              }

              break;
            case #"hash_a77aa76e7d308f7f":
              if(var_66cc4d3d21a0ce0d == "round_off") {
                xuid = function_fffbd405b1911268(self getxuid());
                time_left = level.var_60ef36d37839ce06[xuid][var_66cc4d3d21a0ce0d];
              }

              break;
            default:
              break;
          }
        }

        zmsavewrite("save", "players", var_6787895101874fb4, "gums", index, "ref", var_66cc4d3d21a0ce0d);
        zmsavewrite("save", "players", var_6787895101874fb4, "gums", index, "is_enabled", is_enabled);
        zmsavewrite("save", "players", var_6787895101874fb4, "gums", index, "time_left", time_left);
        zmsavewrite("save", "players", var_6787895101874fb4, "gums", index, "is_free", is_free);
        println("<dev string:x41>" + "<dev string:x584>" + var_6787895101874fb4 + "<dev string:x711>" + var_66cc4d3d21a0ce0d);
        continue;
      }

      zmsavewrite("save", "players", var_6787895101874fb4, "gums", index, "ref", "");
    }
  }

  println("<dev string:x41>" + "<dev string:x570>" + self getentitynumber() + "<dev string:x8e2>");
}

function function_93735ceb4a181e08(var_baea5b6260d0caf4, var_32bea4a4f5eddb27 = 1, var_fed6e493c5ad3afc = 0) {
  assert(isDefined(var_baea5b6260d0caf4));

  if(!function_fadc83555f3e1fe8()) {
    println("<dev string:x41>" + "<dev string:x8fb>");
    return false;
  }

  if(var_baea5b6260d0caf4 == 1) {
    if(!function_18a588678157c46b() || !isdedicatedserver()) {
      println("<dev string:x41>" + "<dev string:x931>");
      return false;
    }
  }

  if(var_32bea4a4f5eddb27 && isDefined(level.players)) {
    foreach(player in level.players) {
      if(isDefined(player.var_f09d95abf79cd6b6) && player.sessionstate == "playing" && isalive(player)) {
        player function_32bea4a4f5eddb27(player.var_f09d95abf79cd6b6);
      }

      player.var_f09d95abf79cd6b6 = undefined;
    }
  }

  zmsavewrite("disconnect_save", istrue(level.var_a61a85ad97fb6fae.disconnect_save));

  if(isdedicatedserver()) {
    if(zmsavepush(var_baea5b6260d0caf4)) {
      println("<dev string:x41>" + "<dev string:x96a>");

      if(var_baea5b6260d0caf4 == 1) {
        level.var_a61a85ad97fb6fae.var_f5f3283763443139 = 1;

        foreach(player in level.players) {
          player thread function_c1f69cdb94b4a4ec(1, var_fed6e493c5ad3afc);
        }
      }

      return true;
    }
  } else {
    if(zmsavecommit()) {
      println("<dev string:x41>" + "<dev string:x96a>");
      return true;
    }
  }

  println("<dev string:x41>" + "<dev string:x98d>");
  return false;
}

function function_e6b32a2e8af96e38(var_235e47addd9fdfd3) {
  assert(isDefined(level.players));
  var_dc4fa75655c6106d = [];

  foreach(player in level.players) {
    if(function_7bb71291321c28de()) {
      var_dc4fa75655c6106d[var_dc4fa75655c6106d.size] = player;
      continue;
    }

    if(player.sessionstate == "playing" && isalive(player)) {
      var_dc4fa75655c6106d[var_dc4fa75655c6106d.size] = player;
    }
  }

  if(var_dc4fa75655c6106d.size == 0 || var_dc4fa75655c6106d.size > 4) {
    println("<dev string:x41>" + "<dev string:x9a9>" + var_dc4fa75655c6106d.size + "<dev string:x9c7>");
    return false;
  }

  playlist_id = getplaylistid();

  if(!zmsaveinit(playlist_id, var_dc4fa75655c6106d)) {
    println("<dev string:x41>" + "<dev string:x9e3>");
    return false;
  }

  println("<dev string:x41>" + "<dev string:xa07>");
  function_d340b45ece772c48(var_235e47addd9fdfd3);

  foreach(index, player in var_dc4fa75655c6106d) {
    player function_f3c9efa4222079f(1, index);
  }

  println("<dev string:x41>" + "<dev string:xa24>");
  return true;
}

function private function_dd1998fd2322c2e(val) {
  if(level.var_838b34ec9c6565aa) {
    return;
  }

  if(level.var_41e82ca9c2b4c55a || level.gameended) {
    return;
  }

  if(!function_93735ceb4a181e08(0)) {
    foreach(player in level.players) {
      player openmenu("ZMSaveFailed");
      player hud_message::showerrormessage(%"save_load/save_failed");
    }

    return;
  }

  foreach(player in level.players) {
    player setclientdvar(@ "hash_be8c1e50ae7da3ff", 0);
  }

  level thread namespace_2c0a06b7d96890b6::forceend(val);
}

function private function_a7e1154075b4b73f(val) {
  level.var_838b34ec9c6565aa = 1;
}

function function_1f44a48caae2acbf() {
  if(function_fcccc3d2a616b1c7()) {
    utility::flag_wait("zm_save_level_restore_complete");
  }
}

function private function_1d3eee82fb090fbc(var_c3c9a51f1c101ee8) {
  if(!function_fcccc3d2a616b1c7()) {
    return;
  }

  var_350707e00f653bf6 = zmsaveread("save", "magic_box_state", "current_zone");

  if(!isDefined(var_350707e00f653bf6) || var_350707e00f653bf6 == "") {
    return;
  }

  foreach(var_1fb242bbb1a67fdf in var_c3c9a51f1c101ee8) {
    var_9e58d50613361f46 = getclosestpointonnavmesh(var_1fb242bbb1a67fdf.origin);

    if(isDefined(var_9e58d50613361f46)) {
      var_2875b11aa632c33e = zone_manager::function_90e5c3e2272b0130(var_9e58d50613361f46);

      if(var_2875b11aa632c33e.zone_name == var_350707e00f653bf6) {
        return var_1fb242bbb1a67fdf;
      }
    }
  }
}

function private function_29104c14d51ca023(var_b1f7abe865a9033e) {
  if(!function_fcccc3d2a616b1c7()) {
    return;
  }

  for(index = 0; index < 10; index++) {
    var_b6d34398668103b1 = zmsaveread("save", "chompy_state", index, "current_zone");

    if(var_b1f7abe865a9033e.zone == var_b6d34398668103b1) {
      return 1;
    }
  }

  return 0;
}

function private function_7c32d54fe0ba8adb() {
  if(!function_fcccc3d2a616b1c7()) {
    return;
  }

  var_570468b01c3ac308 = [];

  for(index = 0; index < 60; index++) {
    var_d7b8bd7f80a05bd8 = zmsaveread("save", "barnacle", index, "index");
    var_6406b411db6be5c4 = zmsaveread("save", "barnacle", index, "alive");
    respawn_round = zmsaveread("save", "barnacle", index, "barnacle_respawn_round");

    if(var_d7b8bd7f80a05bd8 != 0) {
      var_d546ec19e457948 = spawnStruct();
      var_d546ec19e457948.var_6406b411db6be5c4 = var_6406b411db6be5c4;
      var_d546ec19e457948.respawn_round = respawn_round;
      var_570468b01c3ac308[var_d7b8bd7f80a05bd8] = var_d546ec19e457948;
    }
  }

  return var_570468b01c3ac308;
}

function private function_786b3b5398819fe5() {
  if(!function_fcccc3d2a616b1c7()) {
    return;
  }

  return zmsaveread("save", "og_barnacle_spawned_num");
}

function private function_b75d385075dba6c8() {
  if(!function_fcccc3d2a616b1c7()) {
    return;
  }

  melted_mannequins = [];

  for(i = 0; i < 16; i++) {
    var_718f5e1ef4ef7bc6 = zmsaveread("save", "melted_mannequins", i);

    if(var_718f5e1ef4ef7bc6 != 0) {
      melted_mannequins[melted_mannequins.size] = var_718f5e1ef4ef7bc6;
    }
  }

  return melted_mannequins;
}

function private function_b2cda415fe32c09d(var_c9645193f8abc438) {
  assert(isDefined(var_c9645193f8abc438));

  if(!function_fcccc3d2a616b1c7()) {
    return;
  }

  var_5010c2f30a3a6e72 = zmsaveread("save", "round_num");
  assert(var_5010c2f30a3a6e72 >= 1);
  var_5da8bec91e1b0eb3 = var_c9645193f8abc438;
  var_ee6727314fe9cc31 = minint(50, var_5010c2f30a3a6e72);
  round_number = 5;

  while(round_number <= var_ee6727314fe9cc31) {
    if(var_5da8bec91e1b0eb3 == "orange") {
      break;
    }

    if(wallbuy::function_9671f0078ceb9f5d(var_5da8bec91e1b0eb3, round_number)) {
      switch (var_5da8bec91e1b0eb3) {
        case #"hash_1393412d7401c646":
          var_5da8bec91e1b0eb3 = "green";
          break;
        case #"hash_883ff07272b4f9c":
          var_5da8bec91e1b0eb3 = "blue";
          break;
        case #"hash_778bb52ecd08072d":
          var_5da8bec91e1b0eb3 = "purple";
          break;
        case #"hash_598a30e44f53045f":
        default:
          var_5da8bec91e1b0eb3 = "orange";
          break;
      }
    }

    round_number += 5;
  }

  return var_5da8bec91e1b0eb3;
}

function function_2118e49f685f9489() {
  assert(function_fcccc3d2a616b1c7());
  assert(isDefined(level.var_a61a85ad97fb6fae));
  xuid = function_fffbd405b1911268(self getxuid());

  foreach(index, var_d6dd3a0b9f99d7f6 in level.var_a61a85ad97fb6fae.var_f8acb750331e3c9) {
    if(var_d6dd3a0b9f99d7f6 == xuid) {
      return index;
    }
  }
}

function function_48cbcfc0db28840d() {
  assert(function_fcccc3d2a616b1c7());
  var_6787895101874fb4 = function_2118e49f685f9489();

  if(isDefined(var_6787895101874fb4)) {
    zone_name = zmsaveread("save", "players", var_6787895101874fb4, "spawn_zone");

    if(zone_name != "") {
      if(isDefined(level.var_e41b7c5a0479a4f0)) {
        var_21bb213d2fec91e9 = [[level.var_e41b7c5a0479a4f0]](zone_name);
      }

      return (var_21bb213d2fec91e9 ?? zone_name);
    }
  }
}

function private function_9a1d0c7ceb8d3dc() {
  if(isDefined(level.var_30c64411a4a3469f)) {
    return level.var_30c64411a4a3469f;
  }

  seed = randomint(100);

  if(function_fcccc3d2a616b1c7()) {
    function_1f44a48caae2acbf();
    seed = zmsaveread("save", "seed") ?? seed;
  }

  level.var_30c64411a4a3469f = seed;
  return seed;
}

function private function_abfe86e510a2cfc4() {
  assert(function_fcccc3d2a616b1c7());
  timeline = zmsaveread("save", "timetravel_timeline");
  return timeline;
}

function private function_f87c6ec8ad7be098() {
  assert(function_fcccc3d2a616b1c7());
  timewarps_init = zmsaveread("save", "timewarps_init");
  return timewarps_init;
}

function function_3df2221f7b1fd5a4() {
  assert(function_fcccc3d2a616b1c7());
  var_6787895101874fb4 = function_2118e49f685f9489();

  if(isDefined(var_6787895101874fb4)) {
    var_814bb505e6abf77d = spawnStruct();
    var_814bb505e6abf77d.count = zmsaveread("save", "players", var_6787895101874fb4, "self_revive_count");
    var_814bb505e6abf77d.used = zmsaveread("save", "players", var_6787895101874fb4, "self_revive_used");
    var_814bb505e6abf77d.var_6f806f859e675821 = zmsaveread("save", "players", var_6787895101874fb4, "self_revive_crafted");
    var_814bb505e6abf77d.var_b53104638561a651 = zmsaveread("save", "players", var_6787895101874fb4, "downs");
    return var_814bb505e6abf77d;
  }
}

function function_c3331894f472199b() {
  assert(function_fcccc3d2a616b1c7());
  var_6787895101874fb4 = function_2118e49f685f9489();

  if(isDefined(var_6787895101874fb4)) {
    armor_plates = zmsaveread("save", "players", var_6787895101874fb4, "armor_plates");
    armor_level = zmsaveread("save", "players", var_6787895101874fb4, "armor_level");
    return [armor_plates, armor_level];
  }

  return [0, 1];
}

function private function_4953cb22cf375cc3(var_627ad02135518279) {
  foreach(name, quest in level.var_d5276f667352396b) {
    if(isDefined(var_627ad02135518279[name])) {
      foreach(key, value in var_627ad02135518279[name].save_kvps) {
        zm_quest::function_4eefe6de31f5ddab(name, key, value);
      }
    }
  }

  utility::flag_set("zm_save_level_restore_keys_complete");
}

function private function_f1bea34bfc4f1ef5(quest, var_9a75b374f6cd74f3) {
  quest.var_879cab6847ffd6c = var_9a75b374f6cd74f3.respawn_round;

  if(var_9a75b374f6cd74f3.completed) {
    foreach(step in quest.steps) {
      zm_quest::function_e65609834444650c(step, 1);
    }

    if(!quest.started) {
      thread zm_quest::start_quest(quest.ref);
    }

    return;
  }

  var_e5247f8b22a16c45 = quest.steps;

  foreach(var_de345e3e1108f29c in var_9a75b374f6cd74f3.path) {
    var_baa8f144347bc9d3 = undefined;

    foreach(step in var_e5247f8b22a16c45) {
      if(step.ref == var_de345e3e1108f29c) {
        var_e5247f8b22a16c45 = step.steps;
        var_baa8f144347bc9d3 = step;
        break;
      }

      zm_quest::function_e65609834444650c(step, 1);
    }

    if(!isDefined(var_baa8f144347bc9d3)) {
      println("<dev string:x41>" + "<dev string:xa48>" + getxhashsourcename(quest.ref));
      break;
    }
  }

  if(isDefined(var_baa8f144347bc9d3)) {
    var_baa8f144347bc9d3.current_progress = var_9a75b374f6cd74f3.active_step_progress;

    if(var_baa8f144347bc9d3.steps.size > 0 && var_9a75b374f6cd74f3.var_f78e0493a133deec.size > 0) {
      foreach(var_ce4235f0cd5bf117 in var_9a75b374f6cd74f3.var_f78e0493a133deec) {
        foreach(var_ca114aa12dee1e8e in var_baa8f144347bc9d3.steps) {
          if(var_ce4235f0cd5bf117.name == var_ca114aa12dee1e8e.ref) {
            var_ca114aa12dee1e8e.current_progress = var_ce4235f0cd5bf117.progress;

            if(var_ce4235f0cd5bf117.completed) {
              zm_quest::function_e65609834444650c(var_ca114aa12dee1e8e, 1);
            }

            break;
          }
        }
      }
    }
  }

  if(!quest.started) {
    thread zm_quest::start_quest(quest.ref);
  }
}

function private function_9e2209f6bc3abe23() {
  println("<dev string:x41>" + "<dev string:xa7a>");
  setomnvar("ui_was_savegame_loaded_this_round", 1);
  round_number = zmsaveread("save", "round_num");
  assert(round_number >= 1);
  zm_round_logic::function_11b4805f5856c794(round_number);
  println("<dev string:x41>" + "<dev string:xa8e>" + round_number);
  round_cap = zmsaveread("save", "round_cap");
  assert(round_cap >= 1);
  zm_quest::function_ad7936cf139a7fd7(round_cap, 1, 0);
  println("<dev string:x41>" + "<dev string:xaa3>" + round_cap);

  if(round_number > 1) {
    min_elite_round_appearance = zmsaveread("save", "min_elite_round_appearance");
    zm_round_spawning::function_8c0a8afe0779b82a(1, round_number, min_elite_round_appearance);
    zm_round_spawning::function_72b3db5fc2b7d929(round_number);
  }

  var_3a3dbeb79c9ee3f6 = istrue(zmsaveread("save", "rampage_inducer_activated"));

  if(var_3a3dbeb79c9ee3f6) {
    level thread namespace_9f30f5390242b251::function_6485bdcb078ba68a(1);
  }

  println("<dev string:x41>" + "<dev string:xab5>" + var_3a3dbeb79c9ee3f6);
  num_global_perks_purchased = zmsaveread("save", "num_global_perks_purchased") ?? 0;
  level.var_af8e5ce115d7696f = num_global_perks_purchased;
  level.total_purchased_perks = num_global_perks_purchased;
  level.var_865fa84b8f7cc220 = zmsaveread("save", "perk_threshold_reached");
  println("<dev string:x41>" + "<dev string:xacd>" + istrue(level.var_865fa84b8f7cc220));
  var_3c2e19ec206e58f3 = [];

  for(index = 0; index < 4; index++) {
    flag = zmsaveread("save", "enabled_power_switches", index);

    if(flag == "") {
      break;
    }

    var_3c2e19ec206e58f3[var_3c2e19ec206e58f3.size] = flag;
  }

  if(var_3c2e19ec206e58f3.size > 0) {
    foreach(var_c0a89f990cafaa0c in level.var_5e4c2eee8a74dff0) {
      if(isDefined(var_c0a89f990cafaa0c) && isDefined(var_c0a89f990cafaa0c.interact)) {
        var_41a7b79236ee0d86 = var_c0a89f990cafaa0c.script_noteworthy;
        flag = var_c0a89f990cafaa0c.script_flag_set;

        if(isDefined(var_41a7b79236ee0d86)) {
          flag += var_41a7b79236ee0d86;
        }

        if(arraycontains(var_3c2e19ec206e58f3, flag)) {
          var_c0a89f990cafaa0c.interact electric_power_switch::function_e17b8c37ab7db9f2();
          println("<dev string:x41>" + "<dev string:xaed>" + flag);
        }
      }
    }
  }

  var_94edb4e2cdecf57e = [];

  for(index = 0; index < 48; index++) {
    flag = zmsaveread("save", "enabled_doors", index);

    if(flag == "") {
      break;
    }

    var_94edb4e2cdecf57e[var_94edb4e2cdecf57e.size] = flag;
  }

  if(var_94edb4e2cdecf57e.size > 0) {
    foreach(doorbuy in level.a_s_doorbuys) {
      if(isDefined(doorbuy) && isDefined(doorbuy.script_flag_set) && isDefined(doorbuy.interact)) {
        var_9f005c38ce614ca8 = strtok(doorbuy.script_flag_set, ", ");

        foreach(flag in var_9f005c38ce614ca8) {
          if(arraycontains(var_94edb4e2cdecf57e, flag)) {
            doorbuy.interact thread doorbuy::doorbuy_used(undefined, undefined, level.gamemodebundle.var_fa2cddd0dacd4898);
            println("<dev string:x41>" + "<dev string:xb06>" + flag);
            break;
          }
        }
      }
    }
  }

  var_9070b9bb8b0c3a6c = [];

  for(index = 0; index < 8; index++) {
    var_32fe0f0f1902cacd = zmsaveread("save", "elite_zombies", index, "subclass");

    if(var_32fe0f0f1902cacd == #"") {
      break;
    }

    var_d0c6b7fe2f128d03 = spawnStruct();
    var_d0c6b7fe2f128d03.aitype = function_b3d26e56d504237f(var_32fe0f0f1902cacd);

    if(isDefined(var_d0c6b7fe2f128d03.aitype)) {
      var_e1460706f5523df4 = zmsaveread("save", "elite_zombies", index, "health");

      if(var_e1460706f5523df4 > 0) {
        var_bc11b6e3fcc58a6f = zmsaveread("save", "elite_zombies", index, "max_health");
        assert(var_bc11b6e3fcc58a6f >= var_e1460706f5523df4);
        var_d0c6b7fe2f128d03.var_ef5685f9d6a63957 = var_e1460706f5523df4;
        var_d0c6b7fe2f128d03.var_b929d7240547f433 = var_bc11b6e3fcc58a6f;
      }

      var_d0c6b7fe2f128d03.metabones = [];

      for(metabone_index = 0; metabone_index < 14; metabone_index++) {
        name = zmsaveread("save", "elite_zombies", index, "metabones", metabone_index, "name");

        if(name == #"") {
          break;
        }

        metabone = spawnStruct();
        metabone.name = name;
        metabone.is_active = zmsaveread("save", "elite_zombies", index, "metabones", metabone_index, "is_active");
        metabone.state_index = zmsaveread("save", "elite_zombies", index, "metabones", metabone_index, "state_index");
        var_d0c6b7fe2f128d03.metabones[var_d0c6b7fe2f128d03.metabones.size] = metabone;
      }

      zm_cleanup_manager::function_8918c1cebb25919e(var_d0c6b7fe2f128d03, 1);
    }
  }

  level.var_410b736ba41817c2 = zmsaveread("save", "magic_box_state", "num_used");
  level.var_1c98168ff9213851 = zmsaveread("save", "magic_box_state", "num_moved");
  println("<dev string:x41>" + "<dev string:xb17>");
  var_627ad02135518279 = [];

  for(index = 0; index < 30; index++) {
    quest_name = zmsaveread("save", "quests", index, "name");

    if(quest_name == #"") {
      break;
    }

    completed = zmsaveread("save", "quests", index, "completed");
    path = [];

    for(var_1f42fb5079240912 = 0; var_1f42fb5079240912 < 4; var_1f42fb5079240912++) {
      var_de345e3e1108f29c = zmsaveread("save", "quests", index, "path", var_1f42fb5079240912);

      if(var_de345e3e1108f29c == #"") {
        break;
      }

      path[path.size] = var_de345e3e1108f29c;
    }

    active_step_progress = zmsaveread("save", "quests", index, "active_step_progress");
    var_f78e0493a133deec = [];

    for(var_da4ab5938ba87f19 = 0; var_da4ab5938ba87f19 < 10; var_da4ab5938ba87f19++) {
      name = zmsaveread("save", "quests", index, "substeps", var_da4ab5938ba87f19, "name");

      if(name == #"") {
        break;
      }

      var_c8880ea9156c6384 = zmsaveread("save", "quests", index, "substeps", var_da4ab5938ba87f19, "completed");
      progress = zmsaveread("save", "quests", index, "substeps", var_da4ab5938ba87f19, "progress");
      var_ce4235f0cd5bf117 = {
        #progress: progress, #completed: var_c8880ea9156c6384, #name: name
      };
      var_f78e0493a133deec[var_f78e0493a133deec.size] = var_ce4235f0cd5bf117;
    }

    save_kvps = [];

    for(var_2a88723414227592 = 0; var_2a88723414227592 < 16; var_2a88723414227592++) {
      key = zmsaveread("save", "quests", index, "state_keys", var_2a88723414227592);
      value = zmsaveread("save", "quests", index, "state_values", var_2a88723414227592);

      if(key == #"") {
        break;
      }

      save_kvps[key] = value;
    }

    respawn_round = zmsaveread("save", "quests", index, "respawn_round");

    if(respawn_round == 0) {
      respawn_round = undefined;
    }

    var_a9ab97f21c8b6fd4 = {
      #respawn_round: respawn_round, #save_kvps: save_kvps, #var_f78e0493a133deec: var_f78e0493a133deec, #active_step_progress: active_step_progress, #path: path, #completed: completed
    };
    var_627ad02135518279[quest_name] = var_a9ab97f21c8b6fd4;
  }

  start_time = gettime();
  timeout = 0;

  foreach(quest_name, var_a9ab97f21c8b6fd4 in var_627ad02135518279) {
    while(true) {
      var_835e263b90eb2a58 = getarraykeys(level.var_d5276f667352396b);

      if(arraycontains(var_835e263b90eb2a58, quest_name)) {
        break;
      }

      waitframe();
      current_time = gettime();

      if(current_time - start_time > 3000) {
        timeout = 1;
        break;
      }
    }

    if(timeout) {
      println("<dev string:x41>" + "<dev string:xb2b>");
      break;
    }
  }

  waitframe();
  function_4953cb22cf375cc3(var_627ad02135518279);

  foreach(name, quest in level.var_d5276f667352396b) {
    if(isDefined(var_627ad02135518279[name])) {
      function_f1bea34bfc4f1ef5(quest, var_627ad02135518279[name]);
      println("<dev string:x41>" + "<dev string:xb87>" + getxhashsourcename(name));
    }
  }

  println("<dev string:x41>" + "<dev string:xb99>");

  if(zm_quest::function_c52ca8306fbde85f()) {
    utility::flag_set("mq_complete_on_load");
  }

  utility::flag_set("zm_save_level_restore_complete");
}

function private function_dbdeb2391a86c75() {
  println("<dev string:x41>" + "<dev string:xbb0>");
  res = function_8eee0591fd5c5449();
  println("<dev string:x41>" + "<dev string:xbc3>" + string(res));
  res = zmsaveinit(345, level.players);
  println("<dev string:x41>" + "<dev string:xbe3>" + string(res));
  zmsavewrite("save", "round_num", 10);
  res = zmsavecommit();
  println("<dev string:x41>" + "<dev string:xc00>" + string(res));
  res = function_8eee0591fd5c5449();
  println("<dev string:x41>" + "<dev string:xc15>" + string(res));
  res = zmsaveread("save", "round_num");
  println("<dev string:x41>" + "<dev string:xc38>" + string(res));
  res = zmsaveinvalidate();
  println("<dev string:x41>" + "<dev string:xc50>" + string(res));
  function_86edbc1f14a42dc5();
  println("<dev string:x41>" + "<dev string:xc69>");
  res = function_8eee0591fd5c5449();
  println("<dev string:x41>" + "<dev string:xc75>" + string(res));
  println("<dev string:x41>" + "<dev string:xc93>");
}

function private on_player_connect(params) {
  thread function_c1f69cdb94b4a4ec(0);

  if(!function_fcccc3d2a616b1c7()) {
    return;
  }

  callback::add(#"player_spawned", &function_eca78dbc138e856c);
}

function private on_player_disconnect(params) {
  assert(function_18a588678157c46b());

  if(isusingmatchrulesdata() && !getmatchrulesdata("zmData", "autosaveOnClientDisconnectEnabled")) {
    return;
  }

  if(!level utility::flag("begin_round_logic")) {
    return;
  }

  if(level.var_838b34ec9c6565aa) {
    return;
  }

  if(level.var_41e82ca9c2b4c55a || level.gameended) {
    return;
  }

  if(level.var_a61a85ad97fb6fae.disconnect_save) {
    return;
  }

  round_number = zm_round_logic::function_c00961f92fc28240();

  if(function_1dda3554974a999e() || round_number <= 1) {
    return;
  }

  if(self.var_1a98782093ca2c08) {
    return;
  }

  assert(isDefined(level.players));

  if(level.players.size == 0) {
    level.var_a61a85ad97fb6fae.var_9b56dda5ea34b207 = 1;
    level.var_a61a85ad97fb6fae.disconnect_save = 1;
    function_93735ceb4a181e08(1, 0);
  }
}

function private function_3f4b55674a1d728(category, lootid) {
  var_3f1254dd3132c8e1 = [];
  var_3f1254dd3132c8e1[7] = "none";
  var_3f1254dd3132c8e1[13] = "camo_none";
  var_3f1254dd3132c8e1[5] = "none";
  var_3f1254dd3132c8e1[15] = "gunscreen_none";
  var_3f1254dd3132c8e1[6] = "specialty_null";
  var_3f1254dd3132c8e1[14] = "none";
  var_3f1254dd3132c8e1[17] = "sticker_none";
  var_3f1254dd3132c8e1[4] = "none";
  var_3f1254dd3132c8e1[3] = "none";
  var_3f1254dd3132c8e1[2] = "none";
  var_3f1254dd3132c8e1[16] = "charm_none";
  var_3f1254dd3132c8e1[45] = "wildcard_none";

  if(lootid == 0) {
    return var_3f1254dd3132c8e1[category];
  }

  ref = loot::function_f54ecb89dfab8e8c(lootid);

  if(!isDefined(ref) || ref == "") {
    return var_3f1254dd3132c8e1[category];
  }

  return ref;
}

function private function_eca78dbc138e856c(params) {
  self endon(#"death_or_disconnect");
  assert(function_fcccc3d2a616b1c7());
  assert(isDefined(level.var_a61a85ad97fb6fae));
  var_6787895101874fb4 = function_2118e49f685f9489();

  if(!isDefined(var_6787895101874fb4)) {
    println("<dev string:x41>" + "<dev string:xca4>" + self getentitynumber() + "<dev string:xcbb>");
    callback::remove(#"player_spawned", &function_eca78dbc138e856c);
    return;
  }

  function_eb43bd4342eccc26(1, var_6787895101874fb4);
  callback::remove(#"player_spawned", &function_eca78dbc138e856c);
  params = spawnStruct();
  callback::callback(#"hash_79b197636e7199f", params);
  zone_name = function_48cbcfc0db28840d();

  if(isDefined(zone_name)) {
    var_97ff32a3d0204d0f = undefined;
    zones = zone_manager::function_9fa10720d3e689e4();

    foreach(zone_struct in zones) {
      if(zone_struct.zone_name == zone_name) {
        var_97ff32a3d0204d0f = zone_struct;
        break;
      }
    }

    if(isDefined(var_97ff32a3d0204d0f)) {
      params = spawnStruct();
      params.zone_struct = var_97ff32a3d0204d0f;
      callback::callback("zone_changed", params);
    }
  }

  if(!level.var_a61a85ad97fb6fae.var_a039f009852790bd) {
    level.var_a61a85ad97fb6fae.var_a039f009852790bd = 1;
    level function_f43f8528da9f88dd(self);
  }
}

function function_eb43bd4342eccc26(type, var_6787895101874fb4) {
  println("<dev string:x41>" + "<dev string:x570>" + self getentitynumber() + "<dev string:xcdf>");
  player_spawn_state = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "player_spawn_state");
  self.total_purchased_perks = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "total_purchased_perks");

  for(index = 0; index < 16; index++) {
    perk = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "active_perks", index);

    if(!isDefined(perk) || perk == "none") {
      break;
    }

    zombie_perks::give_perk(perk, 0);
    println("<dev string:x41>" + "<dev string:xcee>" + var_6787895101874fb4 + "<dev string:x691>" + perk);
  }

  if(player_spawn_state == "alive" || !function_7bb71291321c28de()) {
    loadout_struct = function_7c2c84c98a7a9977(0);
    primary_weapon = undefined;

    for(weapon_index = 0; weapon_index < 4; weapon_index++) {
      var_d4bf4208be305cc7 = loadout_struct.weapons[weapon_index].weapon;

      if(isDefined(var_d4bf4208be305cc7) && var_d4bf4208be305cc7 != level.weaponnone) {
        self takeweapon(var_d4bf4208be305cc7);
      }

      loot_id = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "weapon_setup", "weaponLootID");

      if(!isDefined(loot_id) || loot_id == 0) {
        continue;
      }

      var_7068c97ad157148 = function_3f4b55674a1d728(2, loot_id);

      if(!isDefined(var_7068c97ad157148) || var_7068c97ad157148 == "" || var_7068c97ad157148 == "none") {
        continue;
      }

      if(magicbox::function_104dda0cb2a785ee(var_7068c97ad157148)) {
        continue;
      }

      variant_id = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "weapon_setup", "weaponVariantID");
      attachments = [];
      var_d682314ff6704a12 = [];

      for(var_4345f239ffa3344 = 0; var_4345f239ffa3344 < 16; var_4345f239ffa3344++) {
        var_34e8a6c7d5d1dbea = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "weapon_setup", "attachmentSetup", var_4345f239ffa3344, "attachmentLootID");
        var_7de055bc6565db1e = function_3f4b55674a1d728(7, var_34e8a6c7d5d1dbea);

        if(var_7de055bc6565db1e == "none") {
          attachments[var_4345f239ffa3344] = "none";
        } else {
          attachments[var_4345f239ffa3344] = getscriptbundlefieldvalue(hashcat(%"hash_3c2c9813bb16552f", var_7de055bc6565db1e), #"baseref") ?? "none";
        }

        var_d682314ff6704a12[var_4345f239ffa3344] = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "weapon_setup", "attachmentSetup", var_4345f239ffa3344, "attachmentVariantID");
      }

      camo = function_3f4b55674a1d728(13, function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "weapon_setup", "camoLootID"));
      var_706017b30dc302e2 = function_3f4b55674a1d728(13, function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "camo_lootID_before_pap"));
      var_eafc15f24be8abe7 = function_3f4b55674a1d728(14, function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "weapon_setup", "reticleLootID"));
      var_48603ce232c249fb = function_3f4b55674a1d728(16, function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "weapon_setup", "cosmeticAttachmentLootID"));
      stickers = [];

      for(slot = 0; slot < 5; slot++) {
        stickers[slot] = function_3f4b55674a1d728(17, function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "weapon_setup", "stickerLootIDs", slot));
      }

      var_f581dedba4f25efb = weapon::function_2374da6f1b4fad4e(weapon::weaponassetnamemap(var_7068c97ad157148), variant_id);
      weapon = weapon::buildweapon(var_7068c97ad157148, attachments, camo, var_eafc15f24be8abe7, variant_id, var_d682314ff6704a12, var_48603ce232c249fb, stickers, undefined, undefined, undefined, var_f581dedba4f25efb);
      pap_level = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "pack_level");

      if(pap_level > 0) {
        if(!isDefined(self.var_60c2ab39157e81d2)) {
          self.var_60c2ab39157e81d2 = [];
        }

        self.var_60c2ab39157e81d2[weapon.var_1616e6fbba9a722d] = var_706017b30dc302e2;

        if(self function_13c842a7e0d8ff64()) {
          var_8daf34a5e590e184 = pack_a_punch::function_63b663ca62bdf70d(weapon, pap_level);
          weapon = pack_a_punch::function_e190a315803e2870(weapon, pap_level, undefined, var_8daf34a5e590e184);
        } else {
          weapon = pack_a_punch::function_e190a315803e2870(weapon, pap_level, undefined, var_706017b30dc302e2);
        }
      }

      self giveweapon(weapon);

      if(!isDefined(primary_weapon)) {
        primary_weapon = weapon;
      }

      primaryweaponindex = item_weapon::function_1464d1c9177c4934(weapon);
      assert(-1);

      if(weapon_index == 2 && weapon::function_6b74ecd475e99b4(weapon)) {
        weapon::function_b4c9549dee5d0fc5(weapon);
      }

      assert(-1);

      if(weapon_index == 3 && zombie_perks::has_perk("specialty_z_mod")) {
        self.var_3bf72dcd2775aa78 = weapon;
        self.var_1dbdf5cd10dc5432 = primaryweaponindex;
      }

      clip_ammo = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "clip_ammo");
      stock_ammo = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "stock_ammo");
      self setweaponammoclip(weapon, clip_ammo);
      self setweaponammostock(weapon, stock_ammo);
      altweapon = weapon getaltweapon();

      if(!isnullweapon(altweapon)) {
        alt_clip_ammo = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "alt_clip_ammo");
        alt_stock_ammo = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "alt_stock_ammo");
        self setweaponammoclip(altweapon, alt_clip_ammo);
        self setweaponammostock(altweapon, alt_stock_ammo);
      }

      if(pap_level > 0) {
        pack_a_punch::function_3f3b9cdbb4843e45(weapon, pap_level, primary_weapon == weapon);
      }

      rarity = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "rarity");
      item_weapon::function_40e1cbd0e1f47d1a(weapon, rarity, primary_weapon == weapon);
      item_weapon::function_b2eab55086e607dc(weapon, pap_level, rarity);
      ammo_mod = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "ammo_mod");

      if(isDefined(ammo_mod) && ammo_mod != "none") {
        ammo_mod::add_ammo_mod_to_weapon(weapon, ammo_mod, primary_weapon == weapon);
      }

      is_wallbuy_weapon = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "is_wallbuy_weapon");

      if(is_wallbuy_weapon) {
        if(!isDefined(level.var_78b06bc85775ee0)) {
          level.var_78b06bc85775ee0 = [];
        }

        level.var_78b06bc85775ee0[level.var_78b06bc85775ee0.size] = weapon;

        if(weapon.hasalternate) {
          altweapon = weapon getaltweapon();
          level.var_78b06bc85775ee0[level.var_78b06bc85775ee0.size] = altweapon;
        }
      }

      is_magicbox_weapon = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "is_magicbox_weapon");

      if(is_magicbox_weapon) {
        if(!isDefined(level.var_73d6fa41113ea1a8)) {
          level.var_73d6fa41113ea1a8 = [];
        }

        level.var_73d6fa41113ea1a8[level.var_73d6fa41113ea1a8.size] = weapon;

        if(weapon.hasalternate) {
          altweapon = weapon getaltweapon();
          level.var_73d6fa41113ea1a8[level.var_73d6fa41113ea1a8.size] = altweapon;
        }
      }

      var_cca8e3ed20118448 = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "weapons", weapon_index, "is_quest_weapon_for_relic");

      if(var_cca8e3ed20118448) {
        if(weapon::iswonderweapon(weapon)) {
          if(!isDefined(level.var_d387a7914df3c24a.var_c6d4537d0158feaa)) {
            level.var_d387a7914df3c24a.var_c6d4537d0158feaa = {};
          }

          if(!isDefined(level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_cd2564b3ce391581)) {
            level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_cd2564b3ce391581 = [];
          }

          level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_cd2564b3ce391581[level.var_d387a7914df3c24a.var_c6d4537d0158feaa.var_cd2564b3ce391581.size] = weapon.basename;
        }

        if(!isDefined(self.var_ba3dc11e269136ed)) {
          self.var_ba3dc11e269136ed = [];
        }

        self.var_ba3dc11e269136ed[self.var_ba3dc11e269136ed.size] = weapon.basename;
      }

      if(isDefined(primaryweaponindex)) {
        item_weapon::function_55c302d95295530f(weapon, rarity, primaryweaponindex);
      } else {
        errormsg = "Error: ZMSave restore_player_state - Failed to get primary weapon index for player index: " + var_6787895101874fb4 + " for weapon " + var_7068c97ad157148 + " Pap: " + (pap_level ? pap_level : "none");
        assertmsg(errormsg);
        logstring(errormsg);
        println("<dev string:x41>" + errormsg);
      }

      println("<dev string:x41>" + "<dev string:xcee>" + var_6787895101874fb4 + "<dev string:x59a>" + weapon_index + "<dev string:x5aa>" + var_7068c97ad157148 + "<dev string:x5b2>" + pap_level);
    }

    if(isDefined(primary_weapon)) {
      self switchtoweaponimmediate(primary_weapon);
    }

    equipment_mp::clearallequipment();
    lethal = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "equipments", 0, "name");
    var_9d32f86144929bbf = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "equipments", 0, "count");

    if(isDefined(lethal) && lethal != "none") {
      equipment_mp::giveequipment(lethal, "primary");
      equipment_mp::setequipmentslotammo("primary", var_9d32f86144929bbf);
      println("<dev string:x41>" + "<dev string:xcee>" + var_6787895101874fb4 + "<dev string:x5b9>" + lethal);
    }

    tactical = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "equipments", 1, "name");
    var_419c0bc00d555e1a = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "equipments", 1, "count");

    if(isDefined(tactical) && tactical != "none") {
      equipment_mp::giveequipment(tactical, "secondary");
      equipment_mp::setequipmentslotammo("secondary", var_419c0bc00d555e1a);
      println("<dev string:x41>" + "<dev string:xcee>" + var_6787895101874fb4 + "<dev string:x5c3>" + tactical);
    }

    super = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "super", "name");

    if(isDefined(super) && super != "none") {
      var_58efd202caf98ba9 = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "super", "charge");
      perkpackage::perkpackage_giveimmediate(super, undefined, undefined, undefined, 0);
      supers_mp::givesuperpoints(var_58efd202caf98ba9, undefined, 1);
      superinfo = self.super;

      if(isDefined(superinfo) && isDefined(superinfo.staticdata)) {
        superinfo.staticdata.var_5afeac4251aa48da = &field_upgrades::function_547d8d27c323ad0;
      }

      if(isDefined(self.overclockcharge) && isDefined(self.perks["specialty_overcharge_field_upgrade"])) {
        extra_points = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "super", "extra_charge");

        if(extra_points > 0) {
          supers_mp::givesuperpoints(extra_points, undefined, 1);
        }
      }

      println("<dev string:x41>" + "<dev string:xcee>" + var_6787895101874fb4 + "<dev string:x5cf>" + super);
    }

    killstreak = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "support_killstreak");
    var_f716aa1d6d1104c4 = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "support_killstreak_count");

    if(isDefined(killstreak) && killstreak != "none" && isDefined(level.killstreaksetups[killstreak])) {
      thread function_18d8c017980d5f67(killstreak, var_f716aa1d6d1104c4);
      println("<dev string:x41>" + "<dev string:xcee>" + var_6787895101874fb4 + "<dev string:xd03>" + killstreak);
    }
  }

  self.var_315c5a0ed0aca644 = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "bgb_support_group_killstreak");
  self.var_7cdcfc5fb5849f1a = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "loot_key_level");
  println("<dev string:x41>" + "<dev string:xcee>" + var_6787895101874fb4 + "<dev string:x654>" + self.var_7cdcfc5fb5849f1a);

  if(isDefined(level.bgb) && isDefined(self.var_b02f6e7abbbc8a84)) {
    for(index = 0; index < 3; index++) {
      var_e0e27b5fb7e9e9c9 = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "gums", index, "ref");

      if(var_e0e27b5fb7e9e9c9 == "") {
        continue;
      }

      is_enabled = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "gums", index, "is_enabled");
      time_left = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "gums", index, "time_left");
      is_free = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "gums", index, "is_free");
      function_2d8d31eaeb4509af(var_e0e27b5fb7e9e9c9, index + 1, is_enabled, time_left, is_free);
      println("<dev string:x41>" + "<dev string:xcee>" + var_6787895101874fb4 + "<dev string:x711>" + getxhashsourcename(var_e0e27b5fb7e9e9c9));
    }
  }

  essence = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "essence");
  salvage = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "salvage");
  rare_salvage = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "rare_salvage");
  currency::set_currency_amount(#"essence", essence);
  currency::set_currency_amount(#"salvage", salvage);
  currency::set_currency_amount(#"rare_salvage", rare_salvage);
  println("<dev string:x41>" + "<dev string:xcee>" + var_6787895101874fb4 + "<dev string:x5d8>" + essence + "<dev string:x5e3>" + salvage + "<dev string:x5ee>" + rare_salvage);
  var_fe415bc3ec2d0386 = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "super_increased_cost");
  self.var_6b07486215a175b0 = var_fe415bc3ec2d0386 ?? 0;
  total_score = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "scoreboard", "total_score");
  kills = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "scoreboard", "kills");
  critical_kills = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "scoreboard", "critical_kills");
  self.var_dca93285457bf509 = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "scoreboard", "doorbuys_opened");
  self.revivecount = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "scoreboard", "revives");
  println("<dev string:x41>" + "<dev string:xcee>" + var_6787895101874fb4 + "<dev string:x6c9>" + total_score + "<dev string:x6d8>" + kills + "<dev string:x6e1>" + critical_kills + "<dev string:x6f3>" + self.var_dca93285457bf509 + "<dev string:x706>" + self.revivecount);
  self.total_score_earned = 0;
  points::function_cb494c8841cbc533(total_score);
  stats::function_ee7ea2a7c2c198f3(kills);
  stats::setextrascore2(critical_kills);
  namespace_c0b0d8882c98e10a::function_b814b25c8d99fd02();
  var_b35729a9ecacd84f = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "first_time_getting_mule_kick");
  self.var_b35729a9ecacd84f = var_b35729a9ecacd84f;

  for(index = 0; index < 16; index++) {
    perk = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "purchased_perks", index);

    if(!isDefined(perk) || perk == "none") {
      break;
    }

    if(!isDefined(self.var_9617244d7b4c2ae0)) {
      self.var_9617244d7b4c2ae0 = [];
    }

    self.var_9617244d7b4c2ae0[perk] = 1;
    println("<dev string:x41>" + "<dev string:xcee>" + var_6787895101874fb4 + "<dev string:x699>" + perk);
  }

  for(index = 0; index < 16; index++) {
    perk = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "perma_perks", index);

    if(!isDefined(perk) || perk == "none") {
      break;
    }

    zombie_perks::function_3c5c75cec72d90aa(perk);
    println("<dev string:x41>" + "<dev string:xcee>" + var_6787895101874fb4 + "<dev string:x6ab>" + perk);
  }

  zombie_perks::function_c11ba4bb3d0a676b(1);
  var_10271b06787ac8c9 = getnoentvolumearray("lc_trigger", "targetname");
  var_28f83b842d970853 = [];

  for(index = 0; index < 16; index++) {
    perk = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "active_loose_change", index);
    var_28f83b842d970853[var_28f83b842d970853.size] = perk;

    if(!isDefined(perk) || perk == "none") {
      break;
    }

    println("<dev string:x41>" + "<dev string:xcee>" + var_6787895101874fb4 + "<dev string:x6b9>" + perk);
  }

  foreach(trigger in var_10271b06787ac8c9) {
    if(!arraycontains(var_28f83b842d970853, trigger.script_noteworthy)) {
      trigger delete();
    }
  }

  var_d98f48cd0b25b15d = getnoentvolumearray("ec_trigger", "targetname");

  foreach(trigger in var_d98f48cd0b25b15d) {
    trigger delete();
  }

  self.var_6f9595e5de90c2aa = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "num_dying_wish");
  self.var_84cde01ffd2cb360 = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "num_last_chance");
  self.w_mod_savior_uses = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "w_mod_savior_uses");
  var_a1faa64d8c07872e = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "has_gold_armor");
  self.allow_instant_bgb_pack_switching = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "allow_instant_bgb_pack_switching");

  if(var_a1faa64d8c07872e) {
    if(utility::issharedfuncdefined(#"zombie", #"set_golden_armor")) {
      utility::callsharedfunc(#"zombie", #"set_golden_armor");
    }
  }

  eliminations = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "eliminations");
  mq_progress_time_ms = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "mq_progress_time_ms");
  mq_completed = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "mq_completed");
  time_played = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "telemetry", "time_played");
  special_elims = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "telemetry", "special_elims");
  elite_elims = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "telemetry", "elite_elims");
  boss_elims = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "telemetry", "boss_elims");
  pap_elims = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "telemetry", "pap_elims");
  legendary_elims = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "telemetry", "legendary_elims");
  one_shot_kills = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "telemetry", "one_shot_kills");
  match_id = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "telemetry", "match_id");
  solo_paused_time_ms = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "telemetry", "solo_paused_time_ms");

  if(!isDefined(self.pers["telemetry"].var_efd960f3c3cf6f19)) {
    self.pers["telemetry"].var_efd960f3c3cf6f19 = {};
  }

  var_efd960f3c3cf6f19 = self.pers["telemetry"].var_efd960f3c3cf6f19;
  var_efd960f3c3cf6f19.eliminations = eliminations;
  var_efd960f3c3cf6f19.mq_progress_time_ms = mq_progress_time_ms;
  var_efd960f3c3cf6f19.mq_completed = mq_completed;
  var_efd960f3c3cf6f19.var_d5e7b4081071bd31 = time_played;
  var_efd960f3c3cf6f19.var_4b94a5f78a1af15c = special_elims;
  var_efd960f3c3cf6f19.var_20493845b7cc4a40 = elite_elims;
  var_efd960f3c3cf6f19.var_fdaa7c663c04e94a = boss_elims;
  var_efd960f3c3cf6f19.var_d4d0546ddf7e15c7 = pap_elims;
  var_efd960f3c3cf6f19.var_c449c4f6a45b0b6f = legendary_elims;
  var_efd960f3c3cf6f19.one_shot_kills = one_shot_kills;
  var_efd960f3c3cf6f19.critical_kills = critical_kills;
  var_efd960f3c3cf6f19.essence = self.total_score_earned;
  var_efd960f3c3cf6f19.salvage = salvage;
  var_efd960f3c3cf6f19.var_7f82be3e45b29642 = self.var_dca93285457bf509;
  var_efd960f3c3cf6f19.revives = self.revivecount;
  var_efd960f3c3cf6f19.match_id = match_id;
  var_efd960f3c3cf6f19.solo_paused_time_ms = solo_paused_time_ms;
  challenges_states = [];

  for(index = 0; index < 11; index++) {
    challenges_states[index] = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "challenges_states", index);
  }

  if(isarray(challenges_states)) {
    self.var_b8e6a8c9bfecb39 = challenges_states[0];
    self.var_1a750b53551a95c3 = challenges_states[1];
    self.var_8ba28984e9b77eb8 = challenges_states[2];
    self.var_bf28468f33958718 = challenges_states[3];
    level.var_1ef53da1fb9bf43d = challenges_states[4];
    self.var_998090d04c25480b = challenges_states[5];
    level.var_cea2fe0ea477724a = challenges_states[6];
    self.var_79944c65fa2e5812 = challenges_states[7];
    self.var_f3bec54b0f7c7f42 = challenges_states[8];
    self.var_ef61cba7fbdff827 = challenges_states[9];
    self.var_b728f74baa7e0b47 = challenges_states[10];
  }

  relics_states = [];

  for(index = 0; index < 5; index++) {
    relics_states[index] = function_da534af5370e6190(type, "save", "players", var_6787895101874fb4, "relics_states", index);
  }

  if(isarray(relics_states)) {
    self.var_3df52cdafd7c3a3f = relics_states[0];
    level.var_1241723eaf9538b = relics_states[1];
    level.var_2d551b2a23bf56fb = relics_states[2];
    level.var_dd5a72f42d9c38e = relics_states[3];
    level.var_ae96560687cb440 = relics_states[4];
  }

  self setclientomnvar("ui_time_played_save", var_efd960f3c3cf6f19.var_d5e7b4081071bd31);

  if(mq_completed) {
    self.pers["telemetry"].mq_completed = 1;
    self.pers["telemetry"].var_53b694fabbb2a7f = mq_progress_time_ms;
  }

  if(player_spawn_state != "alive" && function_7bb71291321c28de()) {
    namespace_8320e993a3b332ba::function_776ea929d9ed80e0(player_spawn_state == "hotjoin");
  }

  println("<dev string:x41>" + "<dev string:x570>" + self getentitynumber() + "<dev string:xd19>");

  if(level.var_a61a85ad97fb6fae) {
    level.var_a61a85ad97fb6fae.var_f16211aea557bf25 = (level.var_a61a85ad97fb6fae.var_f16211aea557bf25 ?? 0) + 1;
  }

  return true;
}

function private function_18d8c017980d5f67(killstreak, var_f716aa1d6d1104c4) {
  self endon(#"death_or_disconnect");
  level waittill(#"begin_round_logic");
  fakeitem = {};
  fakeitem.fromgroup = 2;
  fakeitem.count = var_f716aa1d6d1104c4;
  fakeitem.type = common_item::function_70d4affb770e8103(killstreak);
  common_item::function_2b5e2ff57d5f392(fakeitem, 0, 1);
}

function private function_2d8d31eaeb4509af(var_291edea1172c94be, slot, is_enabled, time_left, is_free = 0) {
  if(is_free) {
    if(isxhash(var_291edea1172c94be)) {
      keys = getarraykeys(level.bgb);

      foreach(key in keys) {
        if(getxhash(key) === var_291edea1172c94be) {
          var_291edea1172c94be = key;
        }
      }
    }

    self.var_4317de3baf10e68d[0] = var_291edea1172c94be;
  }

  keys = getarraykeys(level.bgb);

  foreach(var_66cc4d3d21a0ce0d in keys) {
    if(var_66cc4d3d21a0ce0d == var_291edea1172c94be) {
      if(!level.onlinegame || bgb::function_98f70e1140f279a2(var_66cc4d3d21a0ce0d) > 0) {
        if(is_enabled && (level.bgb[var_66cc4d3d21a0ce0d].var_882452eafdaa1626 == "activated" || level.bgb[var_66cc4d3d21a0ce0d].var_882452eafdaa1626 == "event")) {
          if(var_66cc4d3d21a0ce0d == "support_group" || var_66cc4d3d21a0ce0d == "round_off") {
            xuid = function_fffbd405b1911268(self getxuid());
            level.var_60ef36d37839ce06[xuid][var_66cc4d3d21a0ce0d] = time_left;
          }

          if(level.var_60ef36d37839ce06[xuid][var_66cc4d3d21a0ce0d] >= 2) {
            bgb::function_4818e19472b65502(var_66cc4d3d21a0ce0d);
            level.var_60ef36d37839ce06[xuid][var_66cc4d3d21a0ce0d] = undefined;
            return;
          }
        }

        bgb::function_d9c0fbf34ae14706(slot, var_66cc4d3d21a0ce0d, 0, 0);
        self.var_48081f882523254d[var_66cc4d3d21a0ce0d].var_d2ccdc3b4353d23b++;

        if(is_enabled) {
          switch (level.bgb[var_66cc4d3d21a0ce0d].var_882452eafdaa1626) {
            case #"hash_4f89286e3448ad44":
              var_c450843d2b407dde = time_left * 0.001;
              break;
            case #"hash_d80a36cf43c842b8":
              var_c450843d2b407dde = minint(999, time_left);
              break;
            case #"hash_d9a7b65f9477385c":
              var_c450843d2b407dde = time_left;
              break;
            default:
              var_c450843d2b407dde = undefined;
              break;
          }

          bgb::function_2aa03eb41ea402cc(slot, var_66cc4d3d21a0ce0d, var_c450843d2b407dde);
        }
      }

      break;
    }
  }
}

function function_7d570d0ea93c8336() {
  var_b07f37580148debd = [];

  for(index = 0; index < 30; index++) {
    var_95626e9e2b6783c9 = zmsaveread("save", "relics_active", index);

    if(!var_95626e9e2b6783c9) {
      break;
    }

    var_b4972287fb8f7b83 = loot::function_f54ecb89dfab8e8c(var_95626e9e2b6783c9);
    var_596590136b015a9e = hashcat(%"relic:", var_b4972287fb8f7b83);
    var_b07f37580148debd[var_b07f37580148debd.size] = var_596590136b015a9e;
  }

  return var_b07f37580148debd;
}

function private function_f43f8528da9f88dd(player) {
  assert(function_1dda3554974a999e());

  if(!level.wonder_veh) {
    return;
  }

  var_6209aa2f9c5149e4 = utility::getStructArray("vehicle_respawn_point", "targetname");

  if(!var_6209aa2f9c5149e4.size) {
    iprintlnbold("ZM Save: Warning, no vehicle respawn points found for wonder vehicle.");
    return;
  }

  var_c97d65cbba741fdf = function_628bac9faa9d1e86(var_6209aa2f9c5149e4, player.origin);

  foreach(point in var_c97d65cbba741fdf) {
    var_9e58d50613361f46 = getclosestpointonnavmesh(point.origin);

    if(isDefined(var_9e58d50613361f46)) {
      if(zone_manager::function_65305a611c6226d9(var_9e58d50613361f46)) {
        var_825b64f3676b9589 = point;
        break;
      }
    }
  }

  if(!isDefined(var_825b64f3676b9589)) {
    iprintlnbold("ZM Save: Warning, no valid vehicle respawn points found for wonder vehicle.");
    return;
  }

  level.wonder_veh vehicle_teleport(var_825b64f3676b9589.origin + (0, 0, 8), var_825b64f3676b9589.angles ?? (0, 0, 0), 0);
}

function private function_bef5e50ebb3eeaab(type = 1, ...) {
  if(type == 1) {
    zmsavewrite(flat_args(vararg, varargcount));
    return;
  }

  if(type == 2) {
    var_174ecfc5e774c22d = function_1a522a5158b49670();
    var_9bbb9256f3082642 = var_174ecfc5e774c22d.map;
    var_d21a8a8bea13abaf = [];
    value = vararg[varargcount - 1];
    var_bc6b636634a1759b = 0;

    while(var_bc6b636634a1759b < varargcount) {
      var = vararg[var_bc6b636634a1759b];

      if(var_bc6b636634a1759b === varargcount - 1) {
        var_9bbb9256f3082642[var] = value;
        var_d21a8a8bea13abaf[var_d21a8a8bea13abaf.size] = value;
      } else {
        if(!isDefined(var_9bbb9256f3082642[var])) {
          var_9bbb9256f3082642[var] = [];
        }

        var_d21a8a8bea13abaf[var_d21a8a8bea13abaf.size] = var_9bbb9256f3082642;
        var_9bbb9256f3082642 = var_9bbb9256f3082642[var];

        if(!isarray(var_9bbb9256f3082642)) {
          var_c3fd87566fc42030 = "";
          var_bc6b636634a1759b = 0;

          while(var_bc6b636634a1759b < varargcount) {
            var = vararg[var_bc6b636634a1759b];
            var_c3fd87566fc42030 +=
              var +" -> ";
            var_bc6b636634a1759b += 1;
          }

          assertmsg("<dev string:xd2b>" + var_c3fd87566fc42030);
          return;
        }
      }

      var_bc6b636634a1759b += 1;
    }

    var = vararg[varargcount - 1];
    var_9bbb9256f3082642 = var_d21a8a8bea13abaf[varargcount - 2];
    var_9bbb9256f3082642[vararg[varargcount - 2]] =
      var;
    var_bc6b636634a1759b = varargcount - 3;

    while(var_bc6b636634a1759b >= 0) {
      var_8e27f070b66c7c54 = var_9bbb9256f3082642;
      var_9bbb9256f3082642 = var_d21a8a8bea13abaf[var_bc6b636634a1759b];
      var = vararg[var_bc6b636634a1759b];
      var_9bbb9256f3082642[var] = var_8e27f070b66c7c54;
      var_bc6b636634a1759b -= 1;
    }

    var_174ecfc5e774c22d.map = var_9bbb9256f3082642;

    if(!isDefined(level.var_d1a225bf9dac26b3)) {
      level.var_d1a225bf9dac26b3 = gettime();
    }

    if(!isDefined(level.var_3c4390042a9999f9)) {
      level.var_3c4390042a9999f9 = 0;
    }

    if(level.var_d1a225bf9dac26b3 != gettime()) {
      level.var_d1a225bf9dac26b3 = gettime();
      level.var_3c4390042a9999f9 = 0;
    }

    if(level.var_3c4390042a9999f9 >= 30) {
      waitframe();
    }

    level.var_3c4390042a9999f9++;
  }
}

function private function_da534af5370e6190(type = 1, ...) {
  if(type == 1) {
    return zmsaveread(flat_args(vararg, varargcount));
  }

  if(type == 2) {
    var_174ecfc5e774c22d = function_1a522a5158b49670();
    var_9bbb9256f3082642 = var_174ecfc5e774c22d.map;

    foreach(var in vararg) {
      if(!isDefined(var_9bbb9256f3082642[var])) {
        return;
      }

      var_9bbb9256f3082642 = var_9bbb9256f3082642[var];
    }

    return var_9bbb9256f3082642;
  }
}

function function_44611ba14d9004aa(var_6787895101874fb4) {
  var_174ecfc5e774c22d = function_1a522a5158b49670();

  if(isDefined(var_174ecfc5e774c22d.map["save"]["players"][var_6787895101874fb4])) {
    var_174ecfc5e774c22d.map["save"]["players"][var_6787895101874fb4] = undefined;
  }
}

function private function_1a522a5158b49670() {
  if(!isDefined(level.var_4d5c98686d5a179b)) {
    level.var_4d5c98686d5a179b = {
      #map: []
    };
  }

  return level.var_4d5c98686d5a179b;
}

function private devgui_init() {
  devgui::function_9082edeb5db93280("<dev string:xdb6>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xdbf>", "<dev string:xdcc>", &function_e177a40a6fc4f5ff);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xdd9>", "<dev string:xde8>", &function_517e4523ca49c573);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xdfc>", "<dev string:xe19>", &function_ffe7731cbf06dca8);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xe2a>", "<dev string:xe38>", &function_8b312e36529bd449);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xe4b>", "<dev string:xe64>", &function_e6fb9b4397a1bb2c);
  devgui::function_77df7fe7dd273e10();
}

function private function_e177a40a6fc4f5ff() {
  if(function_e6b32a2e8af96e38(0)) {
    iprintlnbold("<dev string:xe7d>");
  }
}

function private function_517e4523ca49c573() {
  if(function_93735ceb4a181e08(0)) {
    iprintlnbold("<dev string:xe94>");
  }
}

function private function_ffe7731cbf06dca8() {
  foreach(player in level.players) {
    player openmenu("<dev string:xeaf>");
    player hud_message::showerrormessage(%"save_load/save_failed");
  }
}

function private function_8b312e36529bd449() {
  if(zmsaveinvalidate()) {
    function_86edbc1f14a42dc5();
    iprintlnbold("<dev string:xebc>");
  }
}

function private function_e6fb9b4397a1bb2c() {
  setDvar(@ "sv_jqprof_enabled", 1);
  setDvar(@ "sv_jqprof_continuous", 1);
  waitframe();
  runjqprofile("<dev string:xed5>" + gettime(), 1);
  player = level.players[0];
  player function_f3c9efa4222079f(2, 0);
  waitframe();
  player function_eb43bd4342eccc26(2, 0);
}

# /