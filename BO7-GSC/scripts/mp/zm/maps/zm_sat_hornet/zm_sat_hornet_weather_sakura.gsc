/*****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_weather_sakura.gsc
*****************************************************************************/

#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_weather_create_script.gsc;
#using scripts\mp\health_overcharge.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\playerhealth;
#using scripts\mp\weapons;

#namespace namespace_f286a3f58e7dcb12;

function private autoexec __init__system__() {
  system::register(#"hash_4c98f619b5dc7915", undefined, &function_7cf8dacb278a2665, &function_b6be002ded91274c);
}

function private function_7cf8dacb278a2665() {
  if(getdvarint(@ "hash_e51a31ff27d37842", 0) || getdvarint(@ "hash_169846c664077bf", 0) || getdvarint(@ "zombie_cheat", 0) == 2) {
    return;
  }
}

function private function_b6be002ded91274c() {
  if(getdvarint(@ "hash_e51a31ff27d37842", 0) || getdvarint(@ "hash_169846c664077bf", 0) || getdvarint(@ "zombie_cheat", 0) == 2) {
    return;
  }

  zm_sat_hornet_weather_create_script::main();
  level.var_e713f539f4109aec = spawnStruct();
  level.var_e713f539f4109aec.var_e40bea69fbfbed9f = [];
  level.var_e713f539f4109aec.var_c7cc42d5608bad9d = [];
  level thread function_a38adf935e6a9800();
  level thread function_2a0bbd44df901014();
  function_477f11861148dc6f();

  function_a33c695b439b726c();
}

function private function_a38adf935e6a9800() {
  level endon(#"game_ended");
  level utility::flag_wait("scriptables_ready");
  sakura_trees = getentitylessscriptablearray("sakura_trees", #target);

  foreach(tree in sakura_trees) {
    level.var_e713f539f4109aec.var_e40bea69fbfbed9f[tree.targetname] = tree;
    level.var_e713f539f4109aec.var_c7cc42d5608bad9d[level.var_e713f539f4109aec.var_c7cc42d5608bad9d.size] = tree.targetname;
    tree.trigger = spawn("noent_volume_trigger_rotatable_radius", tree.origin, 0, 256, 128);
  }

  level utility::flag_set("skr_init");
}

function private function_2a0bbd44df901014() {
  level endon(#"game_ended");
  var_e4e07a30d1bad16 = randomintrange(3, 5);
  var_33741d157cfa28d8 = zm_round_logic::function_c00961f92fc28240() + var_e4e07a30d1bad16;
  level utility::flag_wait("map_features_can_be_reloaded");
  var_7423dbf536f48420 = level zm_quest::function_73720cdf21c3cfd7(#"hash_5d06d71de9a9208e", #"hash_4fb1985cd0a61874");

  if(var_7423dbf536f48420) {
    var_33741d157cfa28d8 = var_7423dbf536f48420;
  }

  while(true) {
    level waittill(#"on_round_start");
    function_d25683bd062edbc();
    current_round = zm_round_logic::function_c00961f92fc28240();

    if(current_round >= var_33741d157cfa28d8) {
      level thread function_cfe633a86ce5b3c9();
      var_e4e07a30d1bad16 = randomintrange(3, 5);
      var_33741d157cfa28d8 = zm_round_logic::function_c00961f92fc28240() + var_e4e07a30d1bad16;
      level zm_quest::function_4eefe6de31f5ddab(#"hash_5d06d71de9a9208e", #"hash_4fb1985cd0a61874", var_33741d157cfa28d8);
    }
  }
}

function private function_477f11861148dc6f() {
  scriptable::scriptable_adddamagedcallback(&function_e7ea3521221b06ca);
}

function private function_d25683bd062edbc() {
  if(level utility::flag("pause_ambient_sakura")) {
    level utility::flag_waitopen("pause_ambient_sakura");
  }
}

function private function_cfe633a86ce5b3c9() {
  level endon(#"game_ended");
  tree = function_a7698a9cf7222287();

  if(!isDefined(tree)) {
    return;
  }

  tree utility::function_32b24db3127bff40("fx", "glow");
  level waittill(#"on_round_start");
  level.var_ce1470413371c515 = tree;
  function_22eca0725ac2fdf7(tree);
  tree endon(#"hash_6d520a36c62f2df8");
  level waittill(#"on_round_end");
  level.var_ce1470413371c515 = undefined;
  function_a50dd195493a814a(tree);
}

function function_a7698a9cf7222287() {
  if(level.var_e713f539f4109aec.var_c7cc42d5608bad9d.size > 0) {
    var_d8a65f11e2fac1f3 = arrayrandomize(level.var_e713f539f4109aec.var_c7cc42d5608bad9d);

    foreach(var_ffb1c8fdfff2b0f4 in var_d8a65f11e2fac1f3) {
      tree = level.var_e713f539f4109aec.var_e40bea69fbfbed9f[var_ffb1c8fdfff2b0f4];

      if(!tree.var_df00f5fbf4a6d195) {
        return tree;
      }
    }

    return;
  }
}

function private function_e7ea3521221b06ca(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(isDefined(instance.type) && getxhashasset(instance.type) != % "hash_794d3eeb87f96e31") {
    return;
  }

  if(instance.var_df00f5fbf4a6d195) {
    return;
  }

  if(instance.var_c50f749e8cfd5137 && !level.var_65cedb384457695e.var_64dc1eed3f044120) {
    return;
  }

  tree = instance;

  if(tree && tree.var_93d1cc32428929a7) {
    return;
  }

  if(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(eattacker)) {
    var_35a8ab5194d5fef8 = utility::ismeleedamage(smeansofdeath);

    if(!var_35a8ab5194d5fef8) {
      return;
    }

    var_147968fad16d05fd = eattacker utility::ent_flag("perk_m_mod_active");
    var_c32b6fdf4100a72c = function_ad23e99dcf768f2c(instance, var_147968fad16d05fd);
    eattacker playRumbleOnEntity("damage_heavy");
    eattacker earthquakeforplayer(0.25, 0.5, eattacker.origin, 64);

    if(var_c32b6fdf4100a72c) {
      if(!eattacker.var_4cf61c6a6c695c85) {
        eattacker thread function_f722971dddd26320();
      } else if(randomfloat(1) <= 0.2) {
        eattacker thread function_f722971dddd26320();
      }

      level thread function_fe9257e1e6a56bd5(tree);
    }
  }
}

function private function_f722971dddd26320() {
  self endon(#"death_or_disconnect");
  self.var_4cf61c6a6c695c85 = gettime();
  wait 0.5;
  zm_vo::function_8c1a12974bd11f01("hornet_cherry_blossom_activate");
}

function private function_ad23e99dcf768f2c(tree, var_147968fad16d05fd) {
  if(!isDefined(tree)) {
    return false;
  }

  if(tree && !isDefined(tree.var_18d464dba2437dcd)) {
    if(!isDefined(tree.var_18d464dba2437dcd)) {
      tree.var_18d464dba2437dcd = function_d1eecaa9709f3341(5);
    }

    tree.var_264d45cbc3190ec1 = 0;

    if(!isDefined(tree.var_d57e453bdd3f3904)) {
      tree.var_d57e453bdd3f3904 = function_d1eecaa9709f3341(3);
    }

    tree.var_b8ce98b3d9b70468 = 0;
  }

  if(!isDefined(tree.var_a6487fde35acb91e)) {
    tree.var_a6487fde35acb91e = 0;
  }

  if(utility::time_has_passed(tree.var_a6487fde35acb91e, 0.1)) {
    tree.var_a6487fde35acb91e = gettime();
    index = tree.var_264d45cbc3190ec1 % tree.var_18d464dba2437dcd.size;
    tree.var_18d464dba2437dcd[index] = tree.var_a6487fde35acb91e;
    tree.var_264d45cbc3190ec1++;

    if(var_147968fad16d05fd) {
      var_d5ffb8280a14d855 = tree.var_b8ce98b3d9b70468 % tree.var_d57e453bdd3f3904.size;
      tree.var_d57e453bdd3f3904[var_d5ffb8280a14d855] = tree.var_a6487fde35acb91e;
      tree.var_b8ce98b3d9b70468++;
    }
  }

  var_64edfb45265db366 = utility::time_has_passed_array(tree.var_18d464dba2437dcd, 6);
  var_453d2dfc5134b297 = utility::time_has_passed_array(tree.var_d57e453bdd3f3904, 6);
  return var_64edfb45265db366 || var_453d2dfc5134b297;
}

function private function_d1eecaa9709f3341(len, default_value = 0) {
  array = [];

  for(i = 0; i < len; i++) {
    array[array.size] = default_value;
  }

  return array;
}

function private function_fe9257e1e6a56bd5(tree) {
  level endon(#"game_ended");
  tree.var_c50f749e8cfd5137 = 1;
  tree.var_68afa6162a7e92b = 1;
  level.var_e713f539f4109aec.var_c7cc42d5608bad9d = arrayremove(level.var_e713f539f4109aec.var_c7cc42d5608bad9d, tree.targetname);
  function_22eca0725ac2fdf7(tree);

  if(!level.var_65cedb384457695e.var_64dc1eed3f044120) {
    level thread function_a60101f09b862d3e(tree);
  } else {
    level thread function_9c0339de159ec0e4(tree);
  }

  if(!level.var_65cedb384457695e.var_64dc1eed3f044120) {
    level waittill(#"on_round_end");
  }

  function_a50dd195493a814a(tree);
}

function private function_a60101f09b862d3e(tree) {
  level endon(#"game_ended");

  for(i = 0; i < 8; i++) {
    level waittill(#"on_round_end");
  }

  tree.var_c50f749e8cfd5137 = undefined;
  level.var_e713f539f4109aec.var_c7cc42d5608bad9d[level.var_e713f539f4109aec.var_c7cc42d5608bad9d.size] = tree.targetname;
  tree utility::function_32b24db3127bff40("model", "flowers");
}

function private function_9c0339de159ec0e4(tree) {
  level endon(#"game_ended");
  wait 300;
  level notify(#"hash_fafdd6abbb4d5ce2");
  tree.var_c50f749e8cfd5137 = undefined;
  level.var_e713f539f4109aec.var_c7cc42d5608bad9d[level.var_e713f539f4109aec.var_c7cc42d5608bad9d.size] = tree.targetname;
  tree utility::function_32b24db3127bff40("model", "flowers");
}

function function_22eca0725ac2fdf7(tree) {
  tree utility::function_32b24db3127bff40("fx", "flower");
  tree.trigger.var_1852ba9fa0ffcf45 = [];
  tree.var_f9c4bc2852ff92b6 = 0;
  tree.var_93d1cc32428929a7 = 1;
  playrumbleonposition("ground_pound_land", tree.origin);
  earthquake(0.4, 2.5, tree.origin, 256);
  params = spawnStruct();
  params.tree = tree;
  level callback::callback("tree_storm_started", params);
  level thread function_7eefb61bd74c3851(tree);
}

function function_a50dd195493a814a(tree) {
  if(level.var_65cedb384457695e.var_64dc1eed3f044120) {
    level waittill(#"hash_fafdd6abbb4d5ce2");
  }

  tree utility::function_32b24db3127bff40("fx", "none");

  if(tree.var_68afa6162a7e92b) {
    tree utility::function_32b24db3127bff40("model", "bare");
  }

  tree.var_68afa6162a7e92b = undefined;
  tree.var_93d1cc32428929a7 = undefined;
  tree.trigger.var_1852ba9fa0ffcf45 = [];
  params = spawnStruct();
  params.tree = tree;
  level callback::callback("tree_storm_ended", params);
  tree notify(#"hash_6d520a36c62f2df8");
}

function private function_7eefb61bd74c3851(tree) {
  tree endon(#"hash_6d520a36c62f2df8");

  while(true) {
    tree.trigger waittill(#"trigger", ent);

    if(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(ent) && !arraycontains(tree.trigger.var_1852ba9fa0ffcf45, ent)) {
      if(!isDefined(tree.trigger.var_1852ba9fa0ffcf45)) {
        tree.trigger.var_1852ba9fa0ffcf45 = [];
      }

      tree.trigger.var_1852ba9fa0ffcf45[tree.trigger.var_1852ba9fa0ffcf45.size] = ent;
      ent thread function_c18dde29edd4224d(tree);
    }
  }
}

function private function_c18dde29edd4224d(tree) {
  tree endon(#"hash_6d520a36c62f2df8");
  self endon(#"death_or_disconnect");

  while(true) {
    wait 3;

    if(!self istouching(tree.trigger)) {
      tree.trigger.var_1852ba9fa0ffcf45 = arrayremove(tree.trigger.var_1852ba9fa0ffcf45, self);
      return;
    }

    if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(self)) {
      continue;
    }

    var_79b0f0d0d65e484b = function_d5e802825e7bdb13(self);

    if(var_79b0f0d0d65e484b) {
      if(!self.var_c044ac0e3ea91b47 && (!self.var_4cf61c6a6c695c85 || utility::time_has_passed(self.var_4cf61c6a6c695c85, 120))) {
        self.var_c044ac0e3ea91b47 = 1;
        wait 0.5;
        thread zm_vo::function_8c1a12974bd11f01("hornet_cherry_blossoms_heal_first_time", #"bc_flavor_player_positive");
      }

      if(!utility::ent_flag("skr_buff") && namespace_3b8461e49e1c492b::function_1c546d630583f860()) {
        function_58ae9dc00c98567b();
      }

      tree.var_f9c4bc2852ff92b6 += 10;
      var_7d21464f0cb80133 = function_8653ceb00debc007();

      if(tree.var_f9c4bc2852ff92b6 >= var_7d21464f0cb80133) {
        level thread function_a50dd195493a814a(tree);
      }
    }
  }
}

function private function_8653ceb00debc007() {
  switch (level.players.size) {
    case 1:
      return 180;
    case 2:
      return 240;
    case 3:
      return 300;
    case 4:
    default:
      return 360;
  }
}

function private function_d5e802825e7bdb13(player) {
  return namespace_3b8461e49e1c492b::function_f6da758a8ee4c988(player, "near_skr", 10, 100);
}

function function_9af3e00cc4771e5(player) {
  if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player)) {
    return;
  }

  namespace_3b8461e49e1c492b::function_f6da758a8ee4c988(player, "near_skr", 100, 100);

  if(!player utility::ent_flag("skr_buff") && player namespace_3b8461e49e1c492b::function_1c546d630583f860()) {
    player function_58ae9dc00c98567b();
  }
}

function private function_58ae9dc00c98567b() {
  utility::function_7c10ea82c1e305b8("hornet_cb_vfx", "on");
  utility::ent_flag_set("skr_buff");
  pbgpostfxbundlestart(self, %"hash_25668659f5362a0b");
  thread function_1da79671af72e05c();
  thread function_ea401eb2f773f300();
  thread function_bd2838d8e2df21d1();
  thread function_acf459b0d117a3a5();
  thread function_98911add19a37923();
}

function private function_8075ba3d732a1cc2() {
  if(isDefined(self) && namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(self)) {
    utility::function_7c10ea82c1e305b8("hornet_cb_vfx", "off");
    utility::ent_flag_clear("skr_buff");
    pbgpostfxbundleend(self, %"hash_25668659f5362a0b");
  }

  if(isDefined(self.var_b89590adf9cd7ed5)) {
    function_e2ba9dcecfff38fb(self.var_b89590adf9cd7ed5);
  }
}

function private function_1da79671af72e05c() {
  self endon(#"death_or_disconnect");
  self waittill(#"hash_35869df7704b8ab7");
  function_8075ba3d732a1cc2();
}

function private function_bd2838d8e2df21d1() {
  self endon(#"hash_35869df7704b8ab7");
  self waittill(#"death_or_disconnect");

  if(isDefined(self)) {
    self setscriptablepartstate("hornet_cb_vfx", "off");
    utility::ent_flag_clear("skr_buff");
  }

  if(isDefined(self.var_b89590adf9cd7ed5)) {
    function_e2ba9dcecfff38fb(self.var_b89590adf9cd7ed5);
  }
}

function private function_ea401eb2f773f300() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_35869df7704b8ab7");
  var_5f4dc79fcc67d4a1 = 0.25;
  var_f09a6b0afa92cee7 = 30;
  tolerance = 35;
  min_radius = 50;
  max_radius = 125;
  capacity = 10;
  self.var_2f59798046716ccd = utility::queue_create(capacity);

  while(true) {
    if(self.var_e39ecdb6e8092826 || self.isjuggernaut || self getvelocity() == 0) {
      utility::queue_clear(self.var_2f59798046716ccd);
      wait var_5f4dc79fcc67d4a1;
      continue;
    }

    if(utility::queue_isfull(self.var_2f59798046716ccd)) {
      self.var_2f59798046716ccd = utility::function_6aa5e41ca11dd304(self.var_2f59798046716ccd);
    }

    self.var_2f59798046716ccd = utility::queue_enqueue(self.var_2f59798046716ccd, self.origin);

    if(utility::queue_size(self.var_2f59798046716ccd) == capacity) {
      var_41b3267691119295 = utility::function_30510fa2d89a52aa(self.var_2f59798046716ccd.array, tolerance, min_radius, max_radius);

      if(var_41b3267691119295) {
        var_bca6ae732cfcc961 = averagepoint(self.var_2f59798046716ccd.array);
        function_820061505bc97530(var_bca6ae732cfcc961);
        wait var_f09a6b0afa92cee7;
        utility::queue_clear(self.var_2f59798046716ccd);
      }
    }

    wait var_5f4dc79fcc67d4a1;
  }
}

function private function_98911add19a37923() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_35869df7704b8ab7");

  while(true) {
    self waittill(#"weapon_inspect");

    while(self function_985124b0e1e74f2e()) {
      waitframe();
    }

    if(utility::ent_flag("skr_buff")) {
      self setscriptablepartstate("hornet_cb_vfx", "on");
    }
  }
}

function private function_acf459b0d117a3a5() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_35869df7704b8ab7");

  while(true) {
    self waittill(#"returned_to_human");

    if(utility::ent_flag("skr_buff")) {
      self setscriptablepartstate("hornet_cb_vfx", "on");
    }
  }
}

function function_820061505bc97530(position) {
  if(isDefined(self.var_b89590adf9cd7ed5)) {
    function_e2ba9dcecfff38fb(self.var_b89590adf9cd7ed5);
  }

  self.var_b89590adf9cd7ed5 = spawnscriptable(%"hash_3fdb6f38ae2bf788", position);
  self.var_b89590adf9cd7ed5 setscriptablepartstate("fx", "tornado");
  self.var_b89590adf9cd7ed5.spawn_time = gettime();
  self.var_b89590adf9cd7ed5.trigger = spawn("noent_volume_trigger_rotatable_radius", position, 0, 32, 128);
  playrumbleonposition("ground_pound_land", position);
  earthquake(0.3, 1.5, position, 128);
  params = spawnStruct();
  params.player = self;
  params.position = position;
  level thread callback::callback("cb_storm_spawned", params);
  thread function_220984d26ac7a979(self.var_b89590adf9cd7ed5);
  params = {
    #player: self, #position: position
  };
  level notify(#"hash_d418716213427ca5", params);
}

function function_e2ba9dcecfff38fb(Storm) {
  level endon(#"game_ended");

  if(isDefined(Storm.spawn_time) && !utility::time_has_passed(Storm.spawn_time, 1)) {
    wait 0.5;
  }

  if(Storm.trigger) {
    Storm.trigger delete();
  }

  if(Storm) {
    Storm setscriptablepartstate("fx", "out");
  }

  wait 0.5;

  if(Storm) {
    Storm freescriptable();
  }

  if(self) {
    self.var_b89590adf9cd7ed5 = undefined;
  }
}

function private function_220984d26ac7a979(Storm) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_35869df7704b8ab7");

  while(true) {
    Storm.trigger waittill(#"trigger", ent);

    if(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(ent)) {
      playerhealth::forcehealthregen(ent, 0, 1.5);
      thread function_e071d361ee00cf80();
      function_e2ba9dcecfff38fb(Storm);
    }
  }
}

function private function_e071d361ee00cf80() {
  self endon(#"death_or_disconnect");
  self playrumblelooponentity("low_highfreq");
  self setscriptablepartstate("hornet_cb_boost_vfx", "on");
  weapons::addextramovespeed("skr_boost", 0.5);
  weapons::updatemovespeedscale();
  var_dc58879cfee40e71 = 5;

  if(self.var_578f66e52894da77) {
    var_dc58879cfee40e71 *= level.var_d26a84668667b2a6.var_fada4ab6d64960f1;
  }

  wait var_dc58879cfee40e71;
  self stoprumble("low_highfreq");
  self setscriptablepartstate("hornet_cb_boost_vfx", "off");

  if(isDefined(self.var_2d0e74f429afe5a0["skr_boost"])) {
    weapons::removeextramovespeed("skr_boost");
    weapons::updatemovespeedscale();
  }
}

function private function_a33c695b439b726c() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3e>", "<dev string:x52>", &function_cfd991e32f7ed73, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x61>", "<dev string:x6d>", &function_bbf8382339efbf33, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x76>", "<dev string:x83>", &function_52c5ba786a67ec77, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8d>", "<dev string:x9c>", &function_3eebfd48bce31d9a, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xa7>", "<dev string:xb5>", &function_a29913e89b805c0e, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_cfd991e32f7ed73() {
  player = level.players[0];

  if(player utility::ent_flag("<dev string:xbf>")) {
    player notify(#"hash_35869df7704b8ab7");
    return;
  }

  player function_58ae9dc00c98567b();
}

function private function_bbf8382339efbf33() {
  foreach(tree in level.var_e713f539f4109aec.var_e40bea69fbfbed9f) {
    function_22eca0725ac2fdf7(tree);
  }
}

function private function_52c5ba786a67ec77() {
  foreach(tree in level.var_e713f539f4109aec.var_e40bea69fbfbed9f) {
    function_a50dd195493a814a(tree);
  }
}

function private function_3eebfd48bce31d9a() {
  state = "<dev string:xc8>";

  if(!level.var_e713f539f4109aec.var_615d3211781f543b) {
    level.var_aa68f0927495c6f6.var_615d3211781f543b = 1;
    iprintlnbold("<dev string:xcd>");
  } else {
    level.var_aa68f0927495c6f6.var_615d3211781f543b = undefined;
    state = "<dev string:xda>";
    iprintlnbold("<dev string:xdf>");
  }

  foreach(tree in level.var_e713f539f4109aec.var_e40bea69fbfbed9f) {
    tree utility::function_32b24db3127bff40("<dev string:xed>", state);
  }
}

function private function_a29913e89b805c0e() {
  state = "<dev string:xf0>";

  if(!level.var_e713f539f4109aec.var_5c56f0dcaa5102a5) {
    level.var_e713f539f4109aec.var_5c56f0dcaa5102a5 = 1;
    iprintlnbold("<dev string:xf5>");
  } else {
    level.var_e713f539f4109aec.var_5c56f0dcaa5102a5 = undefined;
    state = "<dev string:x100>";
    iprintlnbold("<dev string:x108>");
  }

  foreach(tree in level.var_e713f539f4109aec.var_e40bea69fbfbed9f) {
    tree utility::function_32b24db3127bff40("<dev string:x112>", state);
  }
}

# /