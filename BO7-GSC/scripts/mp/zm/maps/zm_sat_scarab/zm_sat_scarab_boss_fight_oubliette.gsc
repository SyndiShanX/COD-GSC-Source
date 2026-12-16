/***********************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_boss_fight_oubliette.gsc
***********************************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\zm_laststand.gsc;
#using script_1dcff6bbe8de311c;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_boss_fight.gsc;
#using script_38a61e43967bfd11;
#using scripts\mp\zm\zm_utility.gsc;
#using script_3d250c1a364843aa;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\zm\systems\killstreaks\zm_remove_ammo.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\powerups;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\armor;
#using scripts\mp\gametypes\common;
#using scripts\mp\hud_message;
#using scripts\mp\playerhealth;
#using scripts\mp\weapons;

#namespace namespace_911351c804930358;

function private autoexec __init__system__() {
  system::register(#"hash_270660232fd189fc", #"scarab_boss_fight", &pre_main, &post_main);
}

function private pre_main() {
  level.var_e5fee83d00816862 = spawnStruct();
  init_dvars();
  function_2ace396102bed29b();
  function_44abfae1dfa98d3f();
  level.var_348a1070393d7e6a = &function_1cd83c2053a3b99c;
  level.var_7014be48b4467a43 = &function_1dcc6506b2547b50;

  init_debug();
}

function private post_main() {
  utility::flag_wait("init_powerups_complete");
  function_c62007140a0a8001();
  function_6496d5999bed5f5a();
}

function function_1cd83c2053a3b99c(params) {
  function_9d592bf4751a9015(params);
}

function function_1dcc6506b2547b50(params) {
  if(!isPlayer(params.player)) {
    return;
  }

  params.player thread function_6298004f7508bd1a(params.origin, params.angles);
}

function function_ad845354ea06041f() {
  if(utility::flag("oubliette_listener_enabled")) {
    return;
  }

  level utility::flag_set("oubliette_listener_enabled");
  level callback::add(#"hash_b22f26734fcf223c", &function_9d592bf4751a9015);
  level callback::add(#"hash_1384af1e0796f01c", &function_5f7514b664ba0082);
  level callback::add(#"player_connect", &on_player_connect);
  level callback::add(#"player_damaged", &on_player_damaged);
  level.var_916aae8097d37e9e = &function_c580109fb85af66f;

  foreach(player in level.players) {
    player.var_59cd809a932c6ee1 = 1;
    player.var_2ddab79ae85798d2 = 1;
  }

  zone_manager::function_b59ce32b3b1a7b17("zone_boss_arena_oubliette_1", 1);
  zone_manager::function_b59ce32b3b1a7b17("zone_boss_arena_oubliette_2", 1);
  zone_manager::function_b59ce32b3b1a7b17("zone_boss_arena_oubliette_3", 1);
  zone_manager::function_b59ce32b3b1a7b17("zone_boss_arena_oubliette_4", 1);
}

function function_1f49bb252c140a93(var_eb9efc0c322d03e = 1, var_ef2e81733fc5ced9 = 1) {
  if(isDefined(level.var_e5fee83d00816862.var_34f28bf03c7a3a44)) {
    foreach(var_cc0709d6320765d1 in level.var_e5fee83d00816862.var_34f28bf03c7a3a44) {
      function_2562653bb240c83f(var_cc0709d6320765d1, var_eb9efc0c322d03e);
    }
  }

  if(isDefined(level.var_e5fee83d00816862.var_5b9b05b7c51f4c0d)) {
    foreach(var_67e7338ee5493c0a in level.var_e5fee83d00816862.var_5b9b05b7c51f4c0d) {
      function_2562653bb240c83f(var_67e7338ee5493c0a, var_ef2e81733fc5ced9);
    }
  }
}

function on_player_connect(params) {
  self.var_59cd809a932c6ee1 = 1;
  self.var_2ddab79ae85798d2 = 1;
}

function on_player_damaged(params) {
  if(function_6d77cc9665550e38(self) && self.health - params.idamage <= 0 && !function_c24dbc26b2caf4a5(self)) {
    if(self.quick_revive_dying_wish || utility::callsharedfunc(#"zombie", #"hash_4f9869dbac8ed658") > 0) {
      return;
    }

    val::set("oubliette", "damage", 0);
    self.health = 1;
    self.var_e48757aaac52d7cd = 1;
  }
}

function function_5f7514b664ba0082(params) {
  if(!function_580e92c6ad03954()) {
    return;
  }

  if(function_6d77cc9665550e38(self) || !function_6fc24b6296bc9af4(self)) {
    self.var_b2b283c015cf3bd4 = 1;
    self.health = 1;
    function_c580109fb85af66f(undefined, undefined, 1);
  }
}

function function_3bf31568b43f4cd7() {
  if(!utility::flag("oubliette_listener_enabled")) {
    return;
  }

  level utility::flag_clear("oubliette_listener_enabled");
  level callback::remove(#"hash_b22f26734fcf223c", &function_9d592bf4751a9015);
  level callback::remove(#"hash_1384af1e0796f01c", &function_5f7514b664ba0082);
  level callback::remove(#"player_connect", &on_player_connect);
  level callback::remove(#"player_damaged", &on_player_damaged);
  level.var_916aae8097d37e9e = undefined;

  foreach(player in level.players) {
    player.var_59cd809a932c6ee1 = undefined;
    player.var_2ddab79ae85798d2 = undefined;
    player.var_b2b283c015cf3bd4 = undefined;
    player effect_slow::function_80a4bd13b5ba303a("scarab_arena_camper");
  }

  utility::flag_clear("scarab_pause_boss_adds");
  zone_manager::function_b59ce32b3b1a7b17("zone_boss_arena_oubliette_1", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_boss_arena_oubliette_2", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_boss_arena_oubliette_3", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_boss_arena_oubliette_4", 0);
}

function private init_dvars() {
  setdvarifuninitialized(@ "hash_8af58ecaca796ef4", 1);
  setdvarifuninitialized(@ "hash_9592386d7973cf6e", 0);
}

function private function_2ace396102bed29b() {
  level.var_e5fee83d00816862.var_d291d25e304704c2 = utility::getStructArray("oubliette_pos", "targetname");

  if(level.var_e5fee83d00816862.var_d291d25e304704c2.size < 4) {
    level.var_e5fee83d00816862.var_d291d25e304704c2 = [];
    var_eba7069c41093a3 = [];
    var_eba7069c41093a3[0] = {
      #angles: (0, 215, 0), #origin: (28847.3, 29493.9, 2026.87)
    };
    var_eba7069c41093a3[1] = {
      #angles: (0, 246, 0), #origin: (29845.2, 28522.2, 1941.82)
    };
    var_eba7069c41093a3[2] = {
      #angles: (0, 291, 0), #origin: (31623.6, 28500.3, 2097.5)
    };
    var_eba7069c41093a3[3] = {
      #angles: (0, 330, 0), #origin: (32783.4, 29403.1, 2030.41)
    };

    for(i = 0; i < 4; i++) {
      s = {
        #angles: var_eba7069c41093a3[i].angles, #origin: var_eba7069c41093a3[i].origin, #targetname: "oubliette_pos"};
      utility::addstruct(s);
      level.var_e5fee83d00816862.var_d291d25e304704c2[level.var_e5fee83d00816862.var_d291d25e304704c2.size] = s;
    }
  }
}

function private function_44abfae1dfa98d3f() {
  level.var_e5fee83d00816862.var_a853ab2d0e15fc18 = [];
  var_82f2bfb2da618152 = spawnStruct();
  var_82f2bfb2da618152.str_name = "survive";
  var_82f2bfb2da618152.var_351e697cf49327bf = &function_26df201e9e223c61;
  var_82f2bfb2da618152.var_4dd9883f3dbab4c0 = &function_83142b59ded48aa6;
  var_82f2bfb2da618152.var_55e760c793db0f68 = &function_355e20d92206e412;
  var_82f2bfb2da618152.var_6b877fe56c30af0 = #"hash_5d1ba0d371f36b0a";
  level.var_e5fee83d00816862.var_a853ab2d0e15fc18[level.var_e5fee83d00816862.var_a853ab2d0e15fc18.size] = var_82f2bfb2da618152;
  var_ad9a01cda21edf08 = spawnStruct();
  var_ad9a01cda21edf08.str_name = "kill_zombie";
  var_ad9a01cda21edf08.var_351e697cf49327bf = &function_c5e2a753d2ddd812;
  var_ad9a01cda21edf08.var_4dd9883f3dbab4c0 = &function_526b5324515e1c11;
  var_ad9a01cda21edf08.var_55e760c793db0f68 = &function_2699591f0c44868f;
  var_ad9a01cda21edf08.var_6b877fe56c30af0 = #"hash_7a15bc8e4f780040";
  level.var_e5fee83d00816862.var_a853ab2d0e15fc18[level.var_e5fee83d00816862.var_a853ab2d0e15fc18.size] = var_ad9a01cda21edf08;
}

function private function_c62007140a0a8001() {
  level.var_e5fee83d00816862.var_34f28bf03c7a3a44 = [];
  var_afb4bcdef2ff1a5e = spawnStruct();
  var_afb4bcdef2ff1a5e.str_name = "scarab_oubliette_blessing_health";
  powerups::register_powerup(var_afb4bcdef2ff1a5e.str_name);
  var_afb4bcdef2ff1a5e.var_351e697cf49327bf = &function_d1ee9ee24c22c226;
  var_afb4bcdef2ff1a5e.var_55e760c793db0f68 = &function_459da5b38dc5f89b;
  var_afb4bcdef2ff1a5e.var_6b877fe56c30af0 = #"hash_238df6983dbbea8a";
  var_afb4bcdef2ff1a5e.var_dc58879cfee40e71 = powerups::function_f8915bbacc690486(var_afb4bcdef2ff1a5e.str_name).var_3f03b937c69044df;
  level.var_e5fee83d00816862.var_34f28bf03c7a3a44[level.var_e5fee83d00816862.var_34f28bf03c7a3a44.size] = var_afb4bcdef2ff1a5e;
  var_2e924d07bfe00c03 = spawnStruct();
  var_2e924d07bfe00c03.str_name = "scarab_oubliette_blessing_speed";
  powerups::register_powerup(var_2e924d07bfe00c03.str_name);
  var_2e924d07bfe00c03.var_351e697cf49327bf = &function_dce32ebc56e3f5c7;
  var_2e924d07bfe00c03.var_55e760c793db0f68 = &function_f2591c174066c4e0;
  var_2e924d07bfe00c03.var_6b877fe56c30af0 = #"hash_7bc6b20d268595e7";
  var_2e924d07bfe00c03.var_dc58879cfee40e71 = powerups::function_f8915bbacc690486(var_2e924d07bfe00c03.str_name).var_3f03b937c69044df;
  level.var_e5fee83d00816862.var_34f28bf03c7a3a44[level.var_e5fee83d00816862.var_34f28bf03c7a3a44.size] = var_2e924d07bfe00c03;
  var_bca48ed8b95825a4 = spawnStruct();
  var_bca48ed8b95825a4.str_name = "scarab_oubliette_blessing_overheal";
  powerups::register_powerup(var_bca48ed8b95825a4.str_name);
  var_bca48ed8b95825a4.var_351e697cf49327bf = &function_49096dfb984ca9b7;
  var_bca48ed8b95825a4.var_55e760c793db0f68 = &function_36382a5076ddebf0;
  var_bca48ed8b95825a4.var_6b877fe56c30af0 = #"hash_6cdb29d350227f30";
  level.var_e5fee83d00816862.var_34f28bf03c7a3a44[level.var_e5fee83d00816862.var_34f28bf03c7a3a44.size] = var_bca48ed8b95825a4;
}

function private function_6496d5999bed5f5a() {
  level.var_e5fee83d00816862.var_5b9b05b7c51f4c0d = [];
  var_afb4bcdef2ff1a5e = spawnStruct();
  var_afb4bcdef2ff1a5e.str_name = "scarab_oubliette_curse_health";
  powerups::register_powerup(var_afb4bcdef2ff1a5e.str_name);
  var_afb4bcdef2ff1a5e.var_351e697cf49327bf = &function_ae27637004d7e215;
  var_afb4bcdef2ff1a5e.var_55e760c793db0f68 = &function_2b1f7ed98d93d98e;
  var_afb4bcdef2ff1a5e.var_6b877fe56c30af0 = #"hash_9cc0efcf57c89fc7";
  var_afb4bcdef2ff1a5e.var_dc58879cfee40e71 = powerups::function_f8915bbacc690486(var_afb4bcdef2ff1a5e.str_name).var_3f03b937c69044df;
  level.var_e5fee83d00816862.var_5b9b05b7c51f4c0d[level.var_e5fee83d00816862.var_5b9b05b7c51f4c0d.size] = var_afb4bcdef2ff1a5e;
  var_2e924d07bfe00c03 = spawnStruct();
  var_2e924d07bfe00c03.str_name = "scarab_oubliette_curse_speed";
  powerups::register_powerup(var_2e924d07bfe00c03.str_name);
  var_2e924d07bfe00c03.var_351e697cf49327bf = &function_cdc1335301296a7e;
  var_2e924d07bfe00c03.var_55e760c793db0f68 = &function_9512d459db2b6863;
  var_2e924d07bfe00c03.var_6b877fe56c30af0 = #"hash_a389e4276f0b8a98";
  var_2e924d07bfe00c03.var_dc58879cfee40e71 = powerups::function_f8915bbacc690486(var_2e924d07bfe00c03.str_name).var_3f03b937c69044df;
  level.var_e5fee83d00816862.var_5b9b05b7c51f4c0d[level.var_e5fee83d00816862.var_5b9b05b7c51f4c0d.size] = var_2e924d07bfe00c03;
  var_d93c6bdd7307b85b = spawnStruct();
  var_d93c6bdd7307b85b.str_name = "scarab_oubliette_curse_ammo_drain";
  powerups::register_powerup(var_d93c6bdd7307b85b.str_name);
  var_d93c6bdd7307b85b.var_351e697cf49327bf = &function_92e9713d091ce2b1;
  var_d93c6bdd7307b85b.var_55e760c793db0f68 = &function_14443193d4a5bc02;
  var_d93c6bdd7307b85b.var_6b877fe56c30af0 = #"hash_f01b720bea370bfa";
  var_d93c6bdd7307b85b.var_dc58879cfee40e71 = powerups::function_f8915bbacc690486(var_d93c6bdd7307b85b.str_name).var_3f03b937c69044df;
  level.var_e5fee83d00816862.var_5b9b05b7c51f4c0d[level.var_e5fee83d00816862.var_5b9b05b7c51f4c0d.size] = var_d93c6bdd7307b85b;
}

function private function_580e92c6ad03954() {
  return getdvarint(@ "hash_8af58ecaca796ef4", 1);
}

function private function_6d77cc9665550e38(player) {
  return isDefined(player.oubliette) && player.oubliette.var_c858d5cbff6ce7a;
}

function private function_47d577ce66296881() {
  foreach(player in level.players) {
    if(!function_6d77cc9665550e38(player)) {
      return false;
    }
  }

  return true;
}

function private function_6fc24b6296bc9af4(player) {
  return isDefined(player.oubliette) && player.oubliette.var_aa37e26da3c29ca6;
}

function private function_f9a5a612ceeadecc(player) {
  if(isDefined(player) && !isDefined(player.oubliette)) {
    player.oubliette = spawnStruct();
    player.oubliette.var_c858d5cbff6ce7a = 0;
    player.oubliette.var_aa37e26da3c29ca6 = 0;
  }
}

function private function_2562653bb240c83f(var_b2f7a6518d02e859, var_5c38d637c77b7dc) {
  if(!isDefined(var_b2f7a6518d02e859) || !isDefined(var_b2f7a6518d02e859.var_dc58879cfee40e71) || var_5c38d637c77b7dc == 0) {
    return;
  }

  if(isDefined(var_b2f7a6518d02e859.var_221c0871e1a70220)) {
    var_b2f7a6518d02e859.var_dc58879cfee40e71 /= var_b2f7a6518d02e859.var_221c0871e1a70220;
  }

  var_b2f7a6518d02e859.var_dc58879cfee40e71 *= var_5c38d637c77b7dc;
  var_b2f7a6518d02e859.var_221c0871e1a70220 = var_5c38d637c77b7dc;
}

function private function_ae1626e015ddeaeb(var_87d0df148817c8b1) {
  self endon(#"disconnect");
  thread hud_message::showsplash(var_87d0df148817c8b1);
  wait 3.6;
}

function private function_54cddad5c49cb22c() {
  zm_quest::function_fba942a1cfd85f5d(1, 0, #"hash_dcd8be201e573f30", #"survive");
  zm_quest::function_fb3af5600f6a9441(2, 0, #"hash_dcd8be201e573f30", #"survive");
  zm_quest::function_194bde735238c397(0, 0, #"hash_dcd8be201e573f30", #"survive");
}

function private function_390718a4de9b30dc(var_92777c38b4ad0d31) {
  zm_quest::function_612a9ad0db22c29c(max(var_92777c38b4ad0d31, 0), 0, #"hash_dcd8be201e573f30", #"survive");
}

function private function_1bd5409518b9a375() {
  zm_quest::function_fb3af5600f6a9441(0, 0, #"hash_dcd8be201e573f30", #"survive");
  zm_quest::function_fba942a1cfd85f5d(0, 0, #"hash_dcd8be201e573f30", #"survive");
}

function private function_f813035006462c22() {
  zm_quest::function_fba942a1cfd85f5d(1, 0, #"hash_3452af139bb0b156", #"kill");
  zm_quest::function_fb3af5600f6a9441(2, 0, #"hash_3452af139bb0b156", #"kill");
  zm_quest::function_194bde735238c397(0, 0, #"hash_3452af139bb0b156", #"kill");
}

function private function_a7bd34f62dcc8212(var_92777c38b4ad0d31) {
  zm_quest::function_612a9ad0db22c29c(max(var_92777c38b4ad0d31, 0), 0, #"hash_3452af139bb0b156", #"kill");
}

function private function_6ce2e120e0325d79() {
  zm_quest::function_fb3af5600f6a9441(0, 0, #"hash_3452af139bb0b156", #"kill");
  zm_quest::function_fba942a1cfd85f5d(0, 0, #"hash_3452af139bb0b156", #"kill");
}

function function_c580109fb85af66f(revived, var_5f24a9f0b0ddc048, var_99fbd1cba8ecfa0b) {
  self notify(#"hash_72057a4bfecfac29");
  self endon(#"hash_72057a4bfecfac29");
  self endon(#"disconnect");

  if(zm_laststand::function_fc08a43f3c091f07() && isalive(self) && !var_99fbd1cba8ecfa0b) {
    zm_laststand::function_939a1c1c651dca54(revived, var_5f24a9f0b0ddc048);
    return;
  }

  if(function_580e92c6ad03954() && isDefined(self) && (function_6d77cc9665550e38(self) || !function_6fc24b6296bc9af4(self))) {
    val::set("oubliette", "allow_last_stand", 1);
    wait 1.5;
  }

  var_8fa88eeb0de47824 = function_9aa21e8c5bdb659d();

  if(!var_8fa88eeb0de47824) {
    if(isDefined(self)) {
      self.var_2ddab79ae85798d2 = undefined;
      self.var_b2b283c015cf3bd4 = undefined;
    }

    thread zm_laststand::function_939a1c1c651dca54(revived, var_5f24a9f0b0ddc048);
  }
}

function private function_9aa21e8c5bdb659d() {
  if(!isDefined(self)) {
    return false;
  }

  if(!function_580e92c6ad03954()) {
    return false;
  }

  function_f9a5a612ceeadecc(self);

  if(function_6d77cc9665550e38(self)) {
    return true;
  }

  if(function_6fc24b6296bc9af4(self)) {
    return false;
  }

  zm_utility::function_2bfd8f5c93636b35(undefined, undefined, 1);
  thread enter_oubliette("bleedout");
  return true;
}

function private function_9d592bf4751a9015(params) {
  if(!function_580e92c6ad03954()) {
    return;
  }

  if(isalive(level.var_4630353ece991c26.entity)) {
    level.var_4630353ece991c26.entity function_786bb6aa1b76c7ee("force_disable_agressive", 1);
    level.var_4630353ece991c26.entity namespace_562d300cd25d95cf::function_352aeaca3b19325a();
  }

  a_players = params.a_players ?? level.players;

  foreach(player in a_players) {
    function_f9a5a612ceeadecc(player);

    if(function_6d77cc9665550e38(player)) {
      continue;
    }

    if(!player::isreallyalive(player)) {
      continue;
    }

    if(level.var_41e82ca9c2b4c55a) {
      continue;
    }

    player zm_utility::function_2bfd8f5c93636b35(undefined, undefined, 1);
    player thread enter_oubliette(params.source ?? "callback");
  }
}

function private enter_oubliette(var_cba1f4ce367d5887) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  logstring("====Oubliette Enter Source " + (var_cba1f4ce367d5887 ?? "unknown"));
  function_f9a5a612ceeadecc(self);
  val::set("enter_oubliette", "damage", 0);
  self.oubliette.var_c858d5cbff6ce7a = 1;

  if(function_47d577ce66296881() && isalive(level.var_4630353ece991c26.entity)) {
    level.var_4630353ece991c26.entity function_786bb6aa1b76c7ee("force_disable_agressive", 1);
    level.var_4630353ece991c26.entity namespace_562d300cd25d95cf::function_352aeaca3b19325a();
  }

  if(var_cba1f4ce367d5887 == "bleedout" || var_cba1f4ce367d5887 == "phase_immune") {
    self.oubliette.var_aa37e26da3c29ca6 = 1;
  }

  if(var_cba1f4ce367d5887 == "phase_immune" || var_cba1f4ce367d5887 == "callback") {
    if(!utility::flag("scarab_pause_boss_adds")) {
      utility::flag_set("scarab_pause_boss_adds");
      level thread namespace_50046896a05321c0::function_4159ae70c5443240();
    }
  }

  function_ace294ce606de3c3(self);
  var_9cfa864c3f84043f = self getentitynumber();
  var_9cfa864c3f84043f = int(clamp(var_9cfa864c3f84043f, 0, 3));
  var_ed100f9a07836d02 = level.var_e5fee83d00816862.var_d291d25e304704c2[var_9cfa864c3f84043f];

  while(!self isonground() || self.var_996c0e8784d84c2c) {
    wait 1;
  }

  namespace_8a6b6b859e6fcad::function_530dd8c997a5c843();
  val::set("enter_oubliette", "ignore_afk", 1);
  self dontinterpolate();
  self setOrigin(var_ed100f9a07836d02.origin);
  self setvelocity((0, 0, 0));
  self setplayerangles(var_ed100f9a07836d02.angles ?? (0, 0, 0));
  val::set("oubliette", "allow_last_stand", 1);
  self notify(#"afk_tracking_resume");
  utility::delaythreadendon(level.framedurationseconds, "disconnect", &val::reset_all, "enter_oubliette");
  self.var_9bb0769ec1a667af = self.var_7ab4c9acb317c405;
  self.var_7ab4c9acb317c405 = var_ed100f9a07836d02.origin;
  self.var_107a85bc107517bf = 1;
  self.var_c6a9cd2bec13ed03 = 1;
  armor::setarmorhealth(self.maxarmorhealth, 1);
  self.health = self.maxhealth;
  thread function_61fff507ea9b02bd(var_cba1f4ce367d5887);
  namespace_8a6b6b859e6fcad::function_c8b5c790334752c6(0);
  callback::callback(#"hash_d002248dbf824705", {
    #info: self.oubliette, #source: var_cba1f4ce367d5887
  });
}

function private function_61fff507ea9b02bd(var_cba1f4ce367d5887) {
  self endon(#"disconnect");
  self endon(#"hash_4bfa71ed5e8670d8");
  level endon(#"game_ended");

  foreach(var_8490a5bf907c2a4a in level.var_e5fee83d00816862.var_a853ab2d0e15fc18) {
    if(var_8490a5bf907c2a4a.str_name == var_cba1f4ce367d5887) {
      var_5dc3a271f3cb3d31 = var_8490a5bf907c2a4a;
      self.oubliette.var_8cff5e93e7f5e8 = var_5dc3a271f3cb3d31;
      break;
    }
  }

  if(!isDefined(var_5dc3a271f3cb3d31)) {
    var_5dc3a271f3cb3d31 = utility::array_random(level.var_e5fee83d00816862.var_a853ab2d0e15fc18);
    self.oubliette.var_8cff5e93e7f5e8 = var_5dc3a271f3cb3d31;
  }

  self[[var_5dc3a271f3cb3d31.var_351e697cf49327bf]]();
  thread function_613dc3f8e40895d1();
  n_result = -1;

  while(n_result == -1) {
    if(isDefined(self.oubliette.var_72ba001ece8ea7be)) {
      n_result = self.oubliette.var_72ba001ece8ea7be;
      self.oubliette.var_72ba001ece8ea7be = undefined;
      break;
    }

    if(!isalive(level.var_4630353ece991c26.entity)) {
      n_result = 1;
      break;
    }

    n_result = self[[var_5dc3a271f3cb3d31.var_4dd9883f3dbab4c0]]();

    if(n_result != -1) {
      break;
    }

    wait 0.1;
  }

  self[[var_5dc3a271f3cb3d31.var_55e760c793db0f68]]();
  self.oubliette.var_8cff5e93e7f5e8 = undefined;
  exit_oubliette(n_result);
}

function private exit_oubliette(n_result) {
  if(isalive(level.var_4630353ece991c26.entity)) {
    if(level.var_4630353ece991c26.entity getaiblackboarddynamic("force_disable_agressive")) {
      level.var_4630353ece991c26.entity function_786bb6aa1b76c7ee("force_disable_agressive", 0);
    }

    if(n_result == 1) {
      function_702ee78080b3ee91(self);
    } else {
      function_e534ce66966ac6ca(self);
    }
  }

  var_94faadc12f8f54bf = utility::getStructArray("boss_arena_start_pos", "script_noteworthy");
  var_9cfa864c3f84043f = self getentitynumber();
  var_9cfa864c3f84043f = int(clamp(var_9cfa864c3f84043f, 0, var_94faadc12f8f54bf.size - 1));
  var_3bfd1ad32ac1f2be = var_94faadc12f8f54bf[var_9cfa864c3f84043f];
  thread function_32b994712a390e5b();
  namespace_8a6b6b859e6fcad::function_530dd8c997a5c843();
  val::set("exit_oubliette", "ignore_afk", 1);
  self dontinterpolate();
  self setOrigin(var_3bfd1ad32ac1f2be.origin);
  self setplayerangles(var_3bfd1ad32ac1f2be.angles ?? (0, 0, 0));
  self notify(#"afk_tracking_resume");
  utility::delaythreadendon(level.framedurationseconds, "disconnect", &val::reset_all, "exit_oubliette");
  self.var_5f5d52d87735294f = gettime();
  val::set("oubliette", "damage", 0);
  val::set("oubliette", "ignoreme", 1);
  utility::delaythread(3, &val::reset_all, "oubliette");
  self.var_59cd809a932c6ee1 = undefined;
  self.var_7ab4c9acb317c405 = self.var_9bb0769ec1a667af;
  self.var_9bb0769ec1a667af = undefined;
  self.var_107a85bc107517bf = undefined;
  self.var_c6a9cd2bec13ed03 = undefined;
  self.var_287f29fa987acd1c = 0;

  if(isDefined(self.oubliette.var_c6321cb8cd32b6a0) && isDefined(self.oubliette.var_c6321cb8cd32b6a0.var_6b877fe56c30af0)) {
    thread function_ae1626e015ddeaeb(self.oubliette.var_c6321cb8cd32b6a0.var_6b877fe56c30af0);
  }

  self.oubliette.var_c858d5cbff6ce7a = 0;
  utility::flag_clear("scarab_pause_boss_adds");
  namespace_8a6b6b859e6fcad::function_c8b5c790334752c6(0);
  utility::flag_set("scarab_powerup_hornet_activate");
  callback::callback(#"hash_fbba7401b20959bd", {
    #info: self.oubliette, #result: n_result
  });
}

function private function_32b994712a390e5b() {
  var_8c4fe62d01999d1e = zone_manager::get_current_zone();
  str_zone_name = zone_manager::function_2bcd755aabfd3cad(var_8c4fe62d01999d1e);

  if(!isDefined(str_zone_name)) {
    return;
  }

  zm_quest::function_2850bf8c7015dc92([str_zone_name]);
  function_60f7f7aad5e59f2(str_zone_name);
}

function private function_60f7f7aad5e59f2(str_zone_name) {
  root = powerups::function_8ee77fc699f9d8c3();
  active_powerups = root.active_powerups;

  if(!isarray(active_powerups) || active_powerups.size <= 0) {
    return;
  }

  foreach(powerup in active_powerups) {
    if(!isDefined(powerup)) {
      continue;
    }

    current_zone = zone_manager::function_90e5c3e2272b0130(powerup.origin);
    var_e752ee6e1fff1818 = zone_manager::function_2bcd755aabfd3cad(current_zone);

    if(var_e752ee6e1fff1818 == str_zone_name) {
      powerup powerups::powerup_delete();
    }
  }
}

function private function_6298004f7508bd1a(v_origin, v_angles) {
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(!player::isreallyalive(self) || function_6d77cc9665550e38(self) || !isalive(level.var_4630353ece991c26.entity)) {
    return;
  }

  function_f9a5a612ceeadecc(self);

  if(!isDefined(v_origin)) {
    var_94faadc12f8f54bf = utility::getStructArray("boss_arena_start_pos", "script_noteworthy");
    var_9cfa864c3f84043f = int(clamp(self getentitynumber(), 0, var_94faadc12f8f54bf.size - 1));
    v_origin = var_94faadc12f8f54bf[var_9cfa864c3f84043f].origin;
    v_angles = var_94faadc12f8f54bf[var_9cfa864c3f84043f].angles;
  }

  namespace_c23a90831c0cb043::function_530dd8c997a5c843();
  val::set("arena_camper", "ignore_afk", 1);
  self dontinterpolate();
  self setOrigin(v_origin);
  self setvelocity((0, 0, 0));
  self setplayerangles(v_angles ?? (0, 0, 0));
  self notify(#"afk_tracking_resume");
  utility::delaythreadendon(level.framedurationseconds, "disconnect", &val::reset_all, "arena_camper");
  val::set("arena_camper_grace", "damage", 0);
  utility::delaythread(0.5, &val::reset_all, "arena_camper_grace");
  namespace_c23a90831c0cb043::function_c8b5c790334752c6(0);
  namespace_c23a90831c0cb043::function_4073c42f3bfa3cde();

  if(!self.oubliette.var_a722c20b12b28da1) {
    self.oubliette.var_a722c20b12b28da1 = 1;
    return;
  }

  function_ace294ce606de3c3(self);
  var_67e7338ee5493c0a = function_e534ce66966ac6ca(self, 300);
  thread function_752f138ca49b1e7f(300);

  if(var_67e7338ee5493c0a.str_name != "scarab_oubliette_curse_speed") {
    effect_slow::slow("scarab_arena_camper", 0.6, 300, self);
  }

  if(isDefined(var_67e7338ee5493c0a.var_6b877fe56c30af0)) {
    thread function_ae1626e015ddeaeb(var_67e7338ee5493c0a.var_6b877fe56c30af0);
  }
}

function private function_752f138ca49b1e7f(var_dc58879cfee40e71) {
  self endon(#"disconnect");
  self notify(#"hash_b89a0d42587a7c1f");
  self endon(#"hash_b89a0d42587a7c1f");

  if(level.var_4630353ece991c26.var_82f672a606ce635a) {
    self.var_3ac767a01ac0d8d9 = 1;
    pbgpostfxbundlestart(self, level.var_4630353ece991c26.var_82f672a606ce635a);
    wait var_dc58879cfee40e71;
    self.var_3ac767a01ac0d8d9 = undefined;
    pbgpostfxbundleend(self, level.var_4630353ece991c26.var_82f672a606ce635a);
  }
}

function private function_613dc3f8e40895d1() {
  self endon(#"disconnect");
  self endon(#"hash_2879a3f83320ea08");
  level endon(#"game_ended");

  while(true) {
    if(player::isinlaststand(self) || !isalive(self) || self.var_e48757aaac52d7cd) {
      val::set("oubliette", "damage", 0);
      val::set("oubliette", "ignoreme", 1);

      if(self.var_e48757aaac52d7cd || player::isinlaststand(self)) {
        self.var_e48757aaac52d7cd = undefined;
        wait 1;
      }

      zm_utility::function_2bfd8f5c93636b35(undefined, undefined, 1);
      self.oubliette.var_72ba001ece8ea7be = 0;
      return;
    }

    waitframe();
  }
}

function private function_8fa98c8bf19693ce(var_ff75798b22968d50, var_e85deb27cfc36545, var_12989404acb9b706 = 0, var_53ee4412ee64e4d4, var_99e434932033b434) {
  self endon(#"disconnect");
  self endon(#"hash_2879a3f83320ea08");
  level endon(#"game_ended");

  switch (level.players.size) {
    case 1:
      if(!isDefined(var_e85deb27cfc36545)) {
        var_e85deb27cfc36545 = 10;
      }

      break;
    case 2:
      if(!isDefined(var_e85deb27cfc36545)) {
        var_e85deb27cfc36545 = 10;
      }

      break;
    case 3:
      if(!isDefined(var_e85deb27cfc36545)) {
        var_e85deb27cfc36545 = 10;
      }

      break;
    case 4:
    default:
      if(!isDefined(var_e85deb27cfc36545)) {
        var_e85deb27cfc36545 = 10;
      }

      break;
  }

  self.oubliette.var_758a8d00a29d0ee4 = [];

  while(true) {
    self.oubliette.var_758a8d00a29d0ee4 = function_46f9072493651dc9(self.oubliette.var_758a8d00a29d0ee4);

    if(self.oubliette.var_758a8d00a29d0ee4.size < var_e85deb27cfc36545) {
      if(isarray(var_ff75798b22968d50)) {
        if(isDefined(var_99e434932033b434) && var_99e434932033b434.size == var_ff75798b22968d50.size) {
          var_c2e194c4ee3de124 = utility::choose_from_weighted_array(var_ff75798b22968d50, var_99e434932033b434);
        } else {
          var_c2e194c4ee3de124 = utility::array_random(var_ff75798b22968d50);
        }
      } else {
        var_c2e194c4ee3de124 = var_ff75798b22968d50;
      }

      all_ai = getaiarray(zm_utility::function_bd2c15d9f0354e97());
      var_4f3f0b489691a6ab = [];
      var_8a56d32fd2162392 = [];

      foreach(ai in all_ai) {
        if(isalive(ai)) {
          if(ai.var_a1332abcb3616a61) {
            var_8a56d32fd2162392[var_8a56d32fd2162392.size] = ai;
            ai val::reset("boss_zombie", "ignore_cleanup");
            continue;
          }

          var_4f3f0b489691a6ab[var_4f3f0b489691a6ab.size] = ai;
        }
      }

      var_c2e194c4ee3de124 = function_b3988325430ce242(var_c2e194c4ee3de124) ?? var_c2e194c4ee3de124;

      if(all_ai.size >= getmaxaicount() - 2) {
        var_dc8f3cc07a2c7cee = zm_utility::function_71d7c0e7375ef487(2, ["normal"], var_4f3f0b489691a6ab);

        if(var_dc8f3cc07a2c7cee) {
          logstring("====Oubliette AI Spawn Recycled Zombie to free up space for " + self.name);
        }
      }

      foreach(var_c9552c5584387517 in var_8a56d32fd2162392) {
        if(isalive(var_c9552c5584387517)) {
          var_c9552c5584387517 val::set("boss_zombie", "ignore_cleanup", 1);
        }
      }

      zombie = zone_spawner::function_c5801414561a5dab(var_c2e194c4ee3de124, self);

      if(isDefined(zombie)) {
        zombie thread function_410a334100c52b8f();
        namespace_50046896a05321c0::function_556416a189f1c98d(zombie);
        zombie val::set("oubliette", "ignore_cleanup", 1);
        zombie zombie_utils::function_943c4490a2b966c8(self, "oubliette", 100);
        zombie.oubliette = self.oubliette;
        zombie.var_772c1d46c61305f8 = 1;
        zombie.var_15598d8e493afe88 = 1;
        zombie.ignore_enemy_count = 1;
        zombie.var_825b17c932865df = 1;
        zombie callback::add("on_zombie_ai_killed", &function_f56ed3e17d8ad393);
        zombie thread function_95ce3a01fb4c216(self);

        if(zombie.subclass == "zombie_base" && utility::percent_chance(var_12989404acb9b706)) {
          zombie zombie_utils::function_a8ce00e0448cb6f0(level.gametypebundle.var_25934546ad2751f3 && level.gametypebundle.var_ed84de94958fe6c0 && ("super_sprint" == "super_sprint" || "super_sprint" == "sprint") ? "run" : level.gametypebundle.var_25934546ad2751f3 && "super_sprint" == "super_sprint" ? "sprint" : level.gametypebundle.var_ed84de94958fe6c0 && "super_sprint" == "sprint" ? "run" : "super_sprint", "scarab_boss", 6);
        }

        self.oubliette.var_758a8d00a29d0ee4[self.oubliette.var_758a8d00a29d0ee4.size] = zombie;
      } else {
        all_ai = getaiarray();
        var_ea097e344c98d33b = [];
        logstring("====Oubliette AI Spawn Fail Start for " + self.name);
        logstring("Existing AI Count: " + getaiarray().size + " out of " + getmaxaicount());

        foreach(ai in all_ai) {
          logstring("Existing AI: " + ai.subclass + " at " + ai.origin);

          if(!isDefined(var_ea097e344c98d33b[ai.subclass])) {
            var_ea097e344c98d33b[ai.subclass] = [];
          }

          var_ea097e344c98d33b[ai.subclass][var_ea097e344c98d33b[ai.subclass].size] = ai;
        }

        foreach(subclass, var_73a56df61d877b3b in var_ea097e344c98d33b) {
          logstring("AI by subclass: " + subclass + " count: " + var_73a56df61d877b3b.size);
        }

        logstring("====Oubliette AI Spawn Fail End for" + self.name);
      }
    }

    wait var_53ee4412ee64e4d4;
  }
}

function private function_95ce3a01fb4c216(player) {
  self endon(#"death");
  level endon(#"game_ended");
  player waittill(#"disconnect");
  self.var_b6fba264632f0984 = "oubliette_owner_disconnect";
  self.forceannihilate = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self kill();
}

function private function_f56ed3e17d8ad393(params) {
  if(isDefined(self.oubliette) && isDefined(self.oubliette.var_758a8d00a29d0ee4)) {
    self.oubliette.var_758a8d00a29d0ee4 = arrayremove(self.oubliette.var_758a8d00a29d0ee4, self);
  }
}

function private function_6d396e55ed2b2ccc() {
  if(!isDefined(self.oubliette.var_758a8d00a29d0ee4)) {
    return;
  }

  foreach(zombie in self.oubliette.var_758a8d00a29d0ee4) {
    if(isalive(zombie)) {
      zombie.var_b6fba264632f0984 = "oubliette_cleanup";
      zombie.forceannihilate = 1;
      zombie.var_a13bed1ac47e1b2c = 1;
      zombie kill();
      waitframe();
    }
  }

  self.oubliette.var_758a8d00a29d0ee4 = [];
}

function private function_26df201e9e223c61() {
  self.oubliette.var_5c205e7f5afb7a7f = gettime();
  function_54cddad5c49cb22c();
  var_53ee4412ee64e4d4 = getdvarfloat(@ "hash_ddb8bb68352372c1", 0.2);
  var_afd0d0fd7ed91e78 = getdvarint(@ "hash_2a650af6b78345ed", 30) * 1000;
  function_390718a4de9b30dc(var_afd0d0fd7ed91e78);
  thread function_8fa98c8bf19693ce(["zombie_base_armored_agni", "zombie_base_luna", "zombie_loom_minion", "zombie_base"], undefined, 20, var_53ee4412ee64e4d4, [10, 20, 60, 100]);
  thread function_ae1626e015ddeaeb(self.oubliette.var_8cff5e93e7f5e8.var_6b877fe56c30af0);
}

function private function_83142b59ded48aa6() {
  var_afd0d0fd7ed91e78 = getdvarint(@ "hash_2a650af6b78345ed", 30) * 1000;
  var_a083ba5abe9f37f = gettime() - self.oubliette.var_5c205e7f5afb7a7f;
  var_77be3669189a4fe3 = max(var_afd0d0fd7ed91e78 - var_a083ba5abe9f37f, 0);
  function_390718a4de9b30dc(var_77be3669189a4fe3);

  if(var_a083ba5abe9f37f >= var_afd0d0fd7ed91e78) {
    return 1;
  }

  return -1;
}

function private function_355e20d92206e412() {
  self notify(#"hash_2879a3f83320ea08");
  function_6d396e55ed2b2ccc();
  function_1bd5409518b9a375();
  wait 2;
}

function private function_c5e2a753d2ddd812() {
  self.oubliette.var_5c205e7f5afb7a7f = gettime();
  function_f813035006462c22();
  n_roll = randomfloat(100);
  var_366b51da2f3324c8 = 60;
  var_6dd7c0d116ae598 = var_366b51da2f3324c8 - 30;
  var_935aa52f588d8652 = var_6dd7c0d116ae598 - 30;

  if(n_roll >= var_366b51da2f3324c8) {
    var_48631193459702cf = "zombie_loom_hvt";
  } else if(n_roll >= var_6dd7c0d116ae598) {
    var_48631193459702cf = "zombie_orion_hvt";
    var_5804d44802852902 = #"hash_fc55da459092b7ea";
  } else if(n_roll >= var_935aa52f588d8652) {
    var_48631193459702cf = "zombie_karkinos_hvt";
    var_5804d44802852902 = #"hash_63e5611ec6645edb";
  } else {
    var_48631193459702cf = "zombie_loom_hvt";
  }

  var_48631193459702cf = getDvar(@ "hash_2a3782d2c61b1a84", var_48631193459702cf);
  var_ff75798b22968d50 = function_b3988325430ce242(var_48631193459702cf) ?? var_48631193459702cf;
  self.oubliette.var_208c307a6735120a = zone_spawner::function_c5801414561a5dab(var_ff75798b22968d50, self);

  while(!self.oubliette.var_208c307a6735120a) {
    zombies = arrayrandomize(getaiarray("team_two_hundred"));

    foreach(zombie in zombies) {
      if(!isalive(zombie) || issubstr(zombie.subclass, "zombie_weyward") || issubstr(zombie.subclass, "zombie_wither")) {
        continue;
      }

      zombie.nocorpse = 1;
      zombie kill();
      waitframe();
      waitframe();
      break;
    }

    self.oubliette.var_208c307a6735120a = zone_spawner::function_c5801414561a5dab(var_ff75798b22968d50, self);

    if(self.oubliette.var_208c307a6735120a) {
      break;
    }

    waitframe();
  }

  self.oubliette.var_208c307a6735120a thread function_410a334100c52b8f();
  self.oubliette.var_208c307a6735120a zombie_utils::function_943c4490a2b966c8(self, "oubliette", 100);
  namespace_50046896a05321c0::function_556416a189f1c98d(self.oubliette.var_208c307a6735120a);
  self.oubliette.var_208c307a6735120a val::set("oubliette", "ignore_cleanup", 1);
  self.oubliette.var_208c307a6735120a.var_772c1d46c61305f8 = 1;
  self.oubliette.var_208c307a6735120a.var_15598d8e493afe88 = 1;
  self.oubliette.var_208c307a6735120a.ignore_enemy_count = 1;
  self.oubliette.var_208c307a6735120a.var_825b17c932865df = 1;
  self.oubliette.var_208c307a6735120a.var_813b86c0b6e0d26a = 99999;
  self.oubliette.var_208c307a6735120a.var_32bc9f9fe42b8b86 = 450;
  self.oubliette.var_208c307a6735120a thread function_95ce3a01fb4c216(self);

  switch (var_48631193459702cf) {
    case #"hash_fb41746939185dd8":
      var_53ee4412ee64e4d4 = getdvarfloat(@ "hash_d1e75f7808e79035", 0.3);
      var_1b1e063b9b82d31a = ["zombie_base", "zombie_loom_minion"];
      var_640548fc3884c342 = [30, 90];
      break;
    case #"hash_f2f31c7e7da46e68":
      var_53ee4412ee64e4d4 = getdvarfloat(@ "hash_d1e75f7808e79035", 2);
      var_1b1e063b9b82d31a = ["zombie_base_armored_agni", "zombie_base", "zombie_loom_minion"];
      var_640548fc3884c342 = [30, 40, 70];
      break;
    case #"hash_2465d832b8e3dc23":
      var_53ee4412ee64e4d4 = getdvarfloat(@ "hash_d1e75f7808e79035", 1.25);
      var_1b1e063b9b82d31a = ["zombie_base_luna", "zombie_base", "zombie_loom_minion"];
      var_640548fc3884c342 = [30, 40, 80];
      break;
    default:
      var_53ee4412ee64e4d4 = getdvarfloat(@ "hash_d1e75f7808e79035", undefined);
      var_1b1e063b9b82d31a = ["zombie_base"];
      var_640548fc3884c342 = [100];
      break;
  }

  assert(isDefined(var_53ee4412ee64e4d4), "<dev string:x24>");

  if(!isDefined(var_53ee4412ee64e4d4)) {
    var_53ee4412ee64e4d4 = getdvarfloat(@ "hash_d1e75f7808e79035", 1.5);
  }

  function_a7bd34f62dcc8212(60000);
  thread function_8fa98c8bf19693ce(var_1b1e063b9b82d31a, undefined, 10, var_53ee4412ee64e4d4, var_640548fc3884c342);
  thread function_ae1626e015ddeaeb(var_5804d44802852902 ?? self.oubliette.var_8cff5e93e7f5e8.var_6b877fe56c30af0);
}

function private function_410a334100c52b8f() {
  self endon(#"death");
  self.var_a8fa61d92872fc74 = 1;
  utility::callsharedfunc(#"bgb", #"hash_f48f602e45cbde7f", 0);

  while(self.var_66f3cbed3259b86f) {
    waitframe();
  }

  self.var_a8fa61d92872fc74 = undefined;

  foreach(player in level.players) {
    if(player utility::callsharedfunc(#"bgb", #"is_enabled", "idle_eyes")) {
      utility::callsharedfunc(#"bgb", #"hash_f48f602e45cbde7f", 1);
      return;
    }
  }
}

function private function_526b5324515e1c11() {
  if(!isalive(self.oubliette.var_208c307a6735120a)) {
    return 1;
  }

  var_a083ba5abe9f37f = gettime() - self.oubliette.var_5c205e7f5afb7a7f;
  var_75dd66b572d950b4 = 60000;
  var_77be3669189a4fe3 = max(var_75dd66b572d950b4 - var_a083ba5abe9f37f, 0);
  function_a7bd34f62dcc8212(var_77be3669189a4fe3);

  if(var_a083ba5abe9f37f >= var_75dd66b572d950b4) {
    return 0;
  }

  return -1;
}

function private function_2699591f0c44868f() {
  if(isalive(self.oubliette.var_208c307a6735120a)) {
    self.oubliette.var_208c307a6735120a.var_b6fba264632f0984 = "oubliette_challenge_kill_terminate";
    self.oubliette.var_208c307a6735120a kill();
  }

  self.oubliette.var_208c307a6735120a = undefined;
  self notify(#"hash_2879a3f83320ea08");
  function_6d396e55ed2b2ccc();
  function_6ce2e120e0325d79();
  wait 2;
}

function private function_702ee78080b3ee91(player) {
  var_cc0709d6320765d1 = utility::array_random(level.var_e5fee83d00816862.var_34f28bf03c7a3a44);
  player.oubliette.var_c6321cb8cd32b6a0 = var_cc0709d6320765d1;
  player[[var_cc0709d6320765d1.var_351e697cf49327bf]]();

  if(isDefined(var_cc0709d6320765d1.var_dc58879cfee40e71)) {
    thread function_980a99ede7b6c627(var_cc0709d6320765d1, player);
  }
}

function private function_980a99ede7b6c627(var_cc0709d6320765d1, player) {
  player endon(#"disconnect");
  player namespace_9d8e359c3b1041e5::showpoweruphudsharedfunc(var_cc0709d6320765d1.str_name, var_cc0709d6320765d1.var_dc58879cfee40e71);
  player[[var_cc0709d6320765d1.var_55e760c793db0f68]]();
}

function private function_e534ce66966ac6ca(player, var_6a72fd8c1d399dc2) {
  var_67e7338ee5493c0a = utility::array_random(level.var_e5fee83d00816862.var_5b9b05b7c51f4c0d);

  if(isDefined(var_6a72fd8c1d399dc2) && isDefined(var_67e7338ee5493c0a.var_dc58879cfee40e71)) {
    var_67e7338ee5493c0a = {
      #var_dc58879cfee40e71: var_6a72fd8c1d399dc2, #var_6b877fe56c30af0: var_67e7338ee5493c0a.var_6b877fe56c30af0, #var_55e760c793db0f68: var_67e7338ee5493c0a.var_55e760c793db0f68, #var_351e697cf49327bf: var_67e7338ee5493c0a.var_351e697cf49327bf, #str_name: var_67e7338ee5493c0a.str_name
    };
  }

  player.oubliette.var_c6321cb8cd32b6a0 = var_67e7338ee5493c0a;
  player[[var_67e7338ee5493c0a.var_351e697cf49327bf]]();

  if(isDefined(var_67e7338ee5493c0a.var_dc58879cfee40e71)) {
    thread function_577c88f9848e0f54(var_67e7338ee5493c0a, player);
  }

  return var_67e7338ee5493c0a;
}

function private function_577c88f9848e0f54(var_67e7338ee5493c0a, player) {
  player endon(#"disconnect");
  player namespace_9d8e359c3b1041e5::showpoweruphudsharedfunc(var_67e7338ee5493c0a.str_name, var_67e7338ee5493c0a.var_dc58879cfee40e71);
  player[[var_67e7338ee5493c0a.var_55e760c793db0f68]]();
}

function private function_ace294ce606de3c3(player) {
  player effect_slow::function_80a4bd13b5ba303a("scarab_arena_camper");

  if(player.var_3ac767a01ac0d8d9) {
    player.var_3ac767a01ac0d8d9 = undefined;
    player notify(#"hash_b89a0d42587a7c1f");

    if(level.var_4630353ece991c26.var_82f672a606ce635a) {
      pbgpostfxbundleend(player, level.var_4630353ece991c26.var_82f672a606ce635a);
    }
  }

  if(!isDefined(player.oubliette) || !isDefined(player.oubliette.var_c6321cb8cd32b6a0)) {
    return;
  }

  if(isDefined(player.oubliette.var_c6321cb8cd32b6a0.str_name) && isDefined(player.oubliette.var_c6321cb8cd32b6a0.var_dc58879cfee40e71)) {
    player notify("powerup_hud_hide_" + player.oubliette.var_c6321cb8cd32b6a0.str_name);
    waitframe();
  } else {
    player[[player.oubliette.var_c6321cb8cd32b6a0.var_55e760c793db0f68]]();
  }

  player.oubliette.var_c6321cb8cd32b6a0 = undefined;
}

function function_cafca44fae4c76a1() {
  foreach(player in level.players) {
    function_f9a5a612ceeadecc(player);
    function_ace294ce606de3c3(player);
  }
}

function function_cf9450abdedd12bf() {
  foreach(player in level.players) {
    function_f9a5a612ceeadecc(player);
    player.oubliette.var_aa37e26da3c29ca6 = 0;
    player.oubliette.var_a722c20b12b28da1 = 0;
  }
}

function private function_d1ee9ee24c22c226() {
  var_ff4cba42b2c91499 = getdvarfloat(@ "hash_fbc219a9f145a05d", 0.33);
  self.var_5c52d23dd346bac3 = int(self.maxhealth * var_ff4cba42b2c91499);
  self.maxhealth += self.var_5c52d23dd346bac3;
  self.health = self.maxhealth;
  self.laststandrevivehealth = self.maxhealth;
  self.var_b541f8c69a34639d = self.maxhealth;
}

function private function_459da5b38dc5f89b() {
  if(isDefined(self.var_5c52d23dd346bac3)) {
    self.maxhealth -= self.var_5c52d23dd346bac3;

    if(self.maxhealth < level.laststandrevivehealth) {
      self.maxhealth = level.laststandrevivehealth;
    }
  }

  if(self.maxhealth < 1) {
    self.maxhealth = 1;
  }

  if(self.health > self.maxhealth) {
    self.health = self.maxhealth;
  }

  self.var_5c52d23dd346bac3 = undefined;
  self.laststandrevivehealth = undefined;
  self.var_b541f8c69a34639d = undefined;
  playerhealth::forcehealthregen(self, 1);
}

function private function_dce32ebc56e3f5c7() {
  var_a78d46d1cf76091e = getdvarfloat(@ "hash_3529151e6f7f0346", 1.2);
  weapons::addextramovespeed("oubliette_blessing_speed", var_a78d46d1cf76091e);

  if(!common::function_8ff835bf23198a0("oubliette_blessing_speed")) {
    common::function_ac4bf3256b2545e3("oubliette_blessing_speed", var_a78d46d1cf76091e);
  }

  weapons::updatemovespeedscale();
}

function private function_f2591c174066c4e0() {
  weapons::removeextramovespeed("oubliette_blessing_speed");

  if(common::function_8ff835bf23198a0("oubliette_blessing_speed")) {
    common::function_d85a92c557ea5a52("oubliette_blessing_speed");
  }

  weapons::updatemovespeedscale();
}

function private function_49096dfb984ca9b7() {
  var_ed6a97e958fd3df1 = getdvarint(@ "hash_99c0b16635c97eaf", 100);
  utility::callsharedfunc(#"health", #"hash_291dc25cfb86af01", self, #"scarab_oubliette", var_ed6a97e958fd3df1);
}

function private function_36382a5076ddebf0() {}

function private function_ae27637004d7e215() {
  var_679667f78224332d = getdvarint(@ "hash_ce362db9912b4416", 75);
  self.maxhealth -= var_679667f78224332d;

  if(self.maxhealth < 1) {
    self.maxhealth = 1;
  }

  if(self.health > self.maxhealth) {
    self.health = self.maxhealth;
  }

  self.laststandrevivehealth = self.maxhealth;
  self.var_b541f8c69a34639d = self.maxhealth;
}

function private function_2b1f7ed98d93d98e() {
  if(player::isinlaststand(self)) {
    self.defaultmaxhealth = undefined;
  } else {
    var_679667f78224332d = getdvarint(@ "hash_ce362db9912b4416", 75);
    self.maxhealth += var_679667f78224332d;
    self.health = self.maxhealth;
  }

  self.laststandrevivehealth = undefined;
  self.var_b541f8c69a34639d = undefined;
}

function private function_cdc1335301296a7e() {
  n_scale = getdvarfloat(@ "hash_49e8ca59835e7ffb", 0.7);

  if(isDefined(self.oubliette.var_c6321cb8cd32b6a0.var_dc58879cfee40e71)) {
    effect_slow::slow("scarab_oubliette", n_scale, self.oubliette.var_c6321cb8cd32b6a0.var_dc58879cfee40e71, self);
  }
}

function private function_9512d459db2b6863() {
  effect_slow::function_80a4bd13b5ba303a("scarab_oubliette");
}

function private function_92e9713d091ce2b1() {
  if(isDefined(self.oubliette.var_c6321cb8cd32b6a0.var_dc58879cfee40e71)) {
    thread namespace_4cfdd43ee1801537::function_f2ee626e872fb6b3(self.oubliette.var_c6321cb8cd32b6a0.var_dc58879cfee40e71);
  }
}

function private function_14443193d4a5bc02() {
  thread namespace_4cfdd43ee1801537::function_f7994094f16988c2();
}

function private init_debug() {
  function_f3bb373ffa04fc0c();

  if(getdvarint(@ "hash_9592386d7973cf6e", 0)) {
    level thread function_cc49a0e2d920c537();
  }
}

function private function_f3bb373ffa04fc0c() {
  devgui::function_9082edeb5db93280("<dev string:x67>");
  devgui::function_cd4e263c1f3018ae("<dev string:x8f>", "<dev string:xb3>", &function_da77fc567c178c49);
  devgui::function_cd4e263c1f3018ae("<dev string:xd2>", "<dev string:xfa>", &function_da77fc567c178c49);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x11d>", "<dev string:x13b>", &function_555e70d3a28c28d7);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x14f>", "<dev string:x167>", &function_c5c01f77c6ee5f5f);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x17f>", "<dev string:x197>", &function_8200c9aa32c601fe);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1af>", "<dev string:x1c4>", &function_ae88b11d8a89138d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1dc>", "<dev string:x1ee>", &function_a5c69260e397c75e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x203>", "<dev string:x216>", &function_4c5d237af3549887);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x22f>", "<dev string:x246>", &function_89147b208412a2b5);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x25f>", "<dev string:x271>", &function_aef6258bd4d2788d);
  devgui::function_77df7fe7dd273e10();
}

function private function_da77fc567c178c49(params) {
  player = level.players[0];
  var_3b6a24dd3ab32d24 = params[0] ?? "<dev string:x288>";
  function_f9a5a612ceeadecc(player);

  if(function_6d77cc9665550e38(player)) {
    iprintlnbold("<dev string:x28e>");
    return;
  }

  player thread enter_oubliette(var_3b6a24dd3ab32d24);
}

function private function_555e70d3a28c28d7() {
  level callback::callback(#"hash_b22f26734fcf223c");
}

function private function_c5c01f77c6ee5f5f() {
  player = level.players[0];

  if(!function_6d77cc9665550e38(player)) {
    iprintlnbold("<dev string:x2ad>");
    return;
  }

  player.oubliette.var_72ba001ece8ea7be = 1;
}

function private function_8200c9aa32c601fe() {
  player = level.players[0];

  if(!function_6d77cc9665550e38(player)) {
    iprintlnbold("<dev string:x2ad>");
    return;
  }

  player.oubliette.var_72ba001ece8ea7be = 0;
}

function private function_ae88b11d8a89138d() {
  player = level.players[0];
  function_f9a5a612ceeadecc(player);
  function_ace294ce606de3c3(player);
  function_702ee78080b3ee91(player);

  if(isDefined(player.oubliette.var_c6321cb8cd32b6a0)) {
    player thread function_ae1626e015ddeaeb(player.oubliette.var_c6321cb8cd32b6a0.var_6b877fe56c30af0);
  }
}

function private function_a5c69260e397c75e() {
  player = level.players[0];
  function_f9a5a612ceeadecc(player);
  function_ace294ce606de3c3(player);
  function_e534ce66966ac6ca(player);

  if(isDefined(player.oubliette.var_c6321cb8cd32b6a0)) {
    player thread function_ae1626e015ddeaeb(player.oubliette.var_c6321cb8cd32b6a0.var_6b877fe56c30af0);
  }
}

function private function_4c5d237af3549887() {
  function_cafca44fae4c76a1();
  iprintlnbold("<dev string:x2c8>");
}

function private function_89147b208412a2b5() {
  function_cf9450abdedd12bf();
  iprintlnbold("<dev string:x2e9>");
}

function private function_aef6258bd4d2788d() {
  if(getdvarint(@ "hash_9592386d7973cf6e", 0)) {
    setDvar(@ "hash_9592386d7973cf6e", 0);
    level notify(#"hash_8df327e89a33efa4");
    iprintlnbold("<dev string:x300>");
    return;
  }

  setDvar(@ "hash_9592386d7973cf6e", 1);
  level thread function_cc49a0e2d920c537();
  iprintlnbold("<dev string:x319>");
}

function private function_cc49a0e2d920c537() {
  level endon(#"game_ended");
  level endon(#"hash_8df327e89a33efa4");

  while(true) {
    for(i = 0; i < level.var_e5fee83d00816862.var_d291d25e304704c2.size; i++) {
      var_ed100f9a07836d02 = level.var_e5fee83d00816862.var_d291d25e304704c2[i];
      print3d(var_ed100f9a07836d02.origin + (0, 0, 40), "<dev string:x331>" + i, (0, 1, 1), 0.8, 0.6);
      v_forward = anglesToForward(var_ed100f9a07836d02.angles ?? (0, 0, 0));
      v_end = var_ed100f9a07836d02.origin + v_forward * 100;
      line(var_ed100f9a07836d02.origin, v_end, (0, 1, 1));
    }

    foreach(player in level.players) {
      if(!isDefined(player.oubliette)) {
        continue;
      }

      str_state = "<dev string:x33c>";
      var_c9e35826ee79c05c = (1, 1, 1);

      if(function_6d77cc9665550e38(player)) {
        str_state = "<dev string:x343>";
        var_c9e35826ee79c05c = (1, 1, 0);
      }

      if(function_6fc24b6296bc9af4(player)) {
        str_state += "<dev string:x350>";
      }

      if(isDefined(player.oubliette.var_c6321cb8cd32b6a0)) {
        str_state += "<dev string:x361>" + player.oubliette.var_c6321cb8cd32b6a0.str_name;
        var_578c6765b20e9f03 = 0;

        foreach(Blessing in level.var_e5fee83d00816862.var_34f28bf03c7a3a44) {
          if(Blessing.str_name == player.oubliette.var_c6321cb8cd32b6a0.str_name) {
            var_578c6765b20e9f03 = 1;
            break;
          }
        }

        if(var_578c6765b20e9f03) {
          var_c9e35826ee79c05c = (0, 1, 0);
        } else {
          var_c9e35826ee79c05c = (1, 0, 0);
        }
      }

      print3d(player.origin + (0, 0, 80), str_state, var_c9e35826ee79c05c, 0.7, 0.5);
    }

    waitframe();
  }
}

# /