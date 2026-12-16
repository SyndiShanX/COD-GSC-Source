/********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_audio.gsc
********************************************************************/

#using scripts\mp\overlord.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\player_banter.gsc;
#using script_208a12cbcccbfa63;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\magicbox.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_4bd7ea240277214e;

function main() {
  zm_vo::function_55319be40b828f47(#"game_over", #"hash_8700fcdb0c997172");
  zm_vo::function_55319be40b828f47(#"full_ammo", #"hash_9fe36edb1a61e771");
  zm_vo::function_55319be40b828f47(#"double_points", #"hash_9ff477db1a7069ef");
  zm_vo::function_55319be40b828f47(#"insta_kill", #"hash_9ffe90db1a78e8ef");
  zm_vo::function_55319be40b828f47(#"fire_sale", #"hash_9fed88db1a6a6824");
  zm_vo::function_55319be40b828f47(#"full_armor", #"hash_9fe377db1a61f6bc");
  zm_vo::function_55319be40b828f47(#"nuke", #"hash_a00890db1a813d74");
  zm_vo::function_55319be40b828f47(#"bonus_points_team", #"hash_9fdf73db1a5e0719");
  zm_vo::function_55319be40b828f47(#"full_power", #"hash_9fed8bdb1a6a6d3d");
  zm_vo::function_55319be40b828f47(#"free_perk", #"hash_a01673db1a8d4989");
  zm_vo::function_55319be40b828f47(#"hash_82dd371e8c64b3f7", #"hash_a3c81b0b06d33e2b");
  magicbox::function_193ed9e2a7303c24(#"bunny_sound_6");
  zm_vo::function_8464c50734af5965();
  level thread function_481e8ebb93c62225();
  level.var_6d48ad2969d1b8b1.var_a082742f518d9ed1 = 100;
  level.var_6d48ad2969d1b8b1.var_e05a82d77bd87fe0 = 8;
  level callback::add(#"hash_abdf98ae1ea92589", &function_b1998e8f0399b9f0);
  level callback::add(#"hash_bff79b6f9fd68943", &function_531c9606d7ea81e);
  level callback::add(#"hash_da77bbca464577cd", &function_63159e8f8627b23e);
  level callback::add(#"on_ai_killed", &on_ai_killed);
  level callback::add(#"player_connect", &on_player_connect);

  if(!level.gametypebundle.var_3a3d08ee9ea8932a) {
    level.var_cff73928ee710352["forge"] = ["zone_nexus_exterior_ring"];
    level.var_cff73928ee710352["veytharion_temple"] = ["zone_nw_temple_exterior", "zone_nw_temple_exterior_steps", "zone_nw_temple_entrance", "zone_nw_temple_mainhall", "zone_nw_temple_westwing"];
    level.var_cff73928ee710352["dravakar_temple"] = ["zone_ne_temple_exterior", "zone_ne_temple_exterior_steps", "zone_ne_temple_courtyard"];
    level.var_cff73928ee710352["caltheris_temple"] = ["zone_se_temple_exterior_bridge", "zone_se_temple_exterior_steps", "zone_se_temple_entrance"];
    level.var_cff73928ee710352["nyxara_temple"] = ["zone_sw_temple_exterior", "zone_sw_temple_exterior_steps", "zone_sw_temple_entrance", "zone_sw_temple_mainhall", "zone_sw_temple_sideroom_landing", "zone_sw_temple_finalroom"];
    level callback::add("zone_changed", &function_2b55d8a6555e76c8);
    level thread function_c56020b6bf08d23();
  }

  level.var_f47ecf60e4790ad6 = &function_78073dd15738fe39;
  level.var_8f451dc60be8e7a2 = &function_acf41d919395c190;
  level thread function_4dceaa84131d1d9d();
  level thread function_8928e80dea0a3c4f();
  level.var_ba529dd24d268adf = spawn("trigger_box", (-135.5, -3641, 1788.5), 0, (57, 39, 32), (51.5, 46.5, 70));
  trigger::makeenterexittrigger(level.var_ba529dd24d268adf, &function_8ab6741cc3f62007);
}

function function_481e8ebb93c62225() {
  level endon(#"game_ended");
  utility::flag_wait("scarab_boss_fight_complete");
  level.var_453e7b180cb422e0 = 1;
  zm_vo::function_c0b0828d1107c141();
}

function on_player_connect(params) {
  self endon(#"death_or_disconnect");

  if(!level utility::flag("safehouse_exterior_door_bought")) {
    waitframe();
    musicbank_utility::function_386364349468bbb3(#"hash_2a4e6002448c3232");
  }
}

function function_8928e80dea0a3c4f() {
  level endon(#"game_ended");
  utility::flag_wait("safehouse_exterior_door_bought");

  foreach(player in level.players) {
    player musicbank_utility::function_386364349468bbb3(#"zm_sat_scarab");
  }
}

function function_2b55d8a6555e76c8(params) {
  player = self;
  player endon(#"disconnect");
  var_eb011d5f6be4c2f9 = undefined;

  foreach(index, var_a77bb00f025e9731 in level.var_cff73928ee710352) {
    if(arraycontains(var_a77bb00f025e9731, params.zone_struct.zone_name)) {
      var_eb011d5f6be4c2f9 = index;
      break;
    }
  }

  var_db75d3de862ce072 = function_5578c6aaf46b6c51(player, var_eb011d5f6be4c2f9);
}

function function_c56020b6bf08d23() {
  level endon(#"game_ended");
  utility::flag_wait("begin_round_logic");
  var_8ef4e2795656eb1 = utility::getStructArray("stone_titan_trap", "targetname");

  while(true) {
    var_41b19dcd24935e68 = undefined;
    var_67971548cb8d491 = undefined;

    foreach(player in level.players) {
      foreach(var_117ff536dac651b4 in var_8ef4e2795656eb1) {
        if(isalive(player) && distancesquared(player.origin, var_117ff536dac651b4.origin) < 562500 && withinfov(player.origin, player.angles, var_117ff536dac651b4.origin, cos(45))) {
          if(player zm_vo::function_ffbc5f3a740d86ad() || player zm_vo::function_d3785c098ea1f74b() || player zm_vo::function_8d8f944f384d6c84()) {
            var_41b19dcd24935e68 = player;
            var_67971548cb8d491 = zone_manager::function_90e5c3e2272b0130(var_117ff536dac651b4.origin).zone_name;
            break;
          }
        }
      }

      if(isDefined(var_41b19dcd24935e68)) {
        break;
      }
    }

    if(isDefined(var_41b19dcd24935e68) && (var_41b19dcd24935e68 zm_vo::function_8d8f944f384d6c84() || var_41b19dcd24935e68 zm_vo::function_ffbc5f3a740d86ad() || var_41b19dcd24935e68 zm_vo::function_d3785c098ea1f74b() && (var_67971548cb8d491 == "zone_nw_temple_exterior_steps" || level.var_61217dc92a742658))) {
      var_db75d3de862ce072 = function_5578c6aaf46b6c51(var_41b19dcd24935e68, "titan_trap");

      if(var_db75d3de862ce072) {
        return;
      }
    }

    wait 1;
  }
}

function function_5578c6aaf46b6c51(player, var_eb011d5f6be4c2f9) {
  if(!isalive(player) || !isDefined(var_eb011d5f6be4c2f9) || level.var_c0265c3b226f19f8[var_eb011d5f6be4c2f9]) {
    return;
  }

  switch (var_eb011d5f6be4c2f9) {
    case #"hash_89ac6ff59c26cce2":
      var_8f87bcdcead07df7 = "sst_made_nice1";
      break;
    case #"hash_71563501b7584b8e":
      var_8f87bcdcead07df7 = "sst_made_nice2";
      break;
    case #"hash_68da0aafc28b3185":
      var_8f87bcdcead07df7 = "sst_made_nice3";
      break;
    case #"hash_eb12285534f82014":
      var_8f87bcdcead07df7 = "sst_made_nice4";
      break;
  }

  if(isDefined(var_8f87bcdcead07df7) && utility::flag(var_8f87bcdcead07df7)) {
    return;
  }

  level.var_c0265c3b226f19f8[var_eb011d5f6be4c2f9] = 1;
  wait 2;

  if(function_7606443c19ef441e()) {
    level.var_c0265c3b226f19f8[var_eb011d5f6be4c2f9] = 0;
    return;
  }

  utility::flag_set("poi_arrival_vo_playing");
  var_db26853536a3dec = player zm_vo::function_470ff6ad4f437db1();
  level.var_c0265c3b226f19f8[var_eb011d5f6be4c2f9] = player zm_vo::function_8c1a12974bd11f01(hashcat(#"hash_a3524296dd386fd2", var_eb011d5f6be4c2f9));

  if(level.var_c0265c3b226f19f8[var_eb011d5f6be4c2f9]) {
    var_a973697b8fe90e80 = getplayersinradius(player.origin, 1000, undefined, 1, [player]);
    var_9dce04581f2701f = [];

    foreach(nearby_player in var_a973697b8fe90e80) {
      if(zm_vo::function_5cf61b74062b7a8b(player, nearby_player)) {
        continue;
      }

      var_9dce04581f2701f[var_9dce04581f2701f.size] = nearby_player;
    }

    var_13373272690692d0 = player_banter::function_3b5ae9db63bad39(hashcat(#"hash_a3524296dd386fd2", var_eb011d5f6be4c2f9, "_", var_db26853536a3dec, "_response"), var_9dce04581f2701f, undefined, 1);
  }

  if(var_eb011d5f6be4c2f9 == "caltheris_temple" && level.var_c0265c3b226f19f8[var_eb011d5f6be4c2f9]) {
    level.var_61217dc92a742658 = 1;
  }

  utility::flag_clear("poi_arrival_vo_playing");
  return level.var_c0265c3b226f19f8[var_eb011d5f6be4c2f9];
}

function function_8ab6741cc3f62007(player, trigger) {
  if(!isPlayer(self)) {
    return;
  }

  if(!self.var_8e679412e5091c82) {
    self.var_8e679412e5091c82 = 1;
    musicbank_utility::function_5aca66c390aa347d(self, #"hash_75757f32e5b401ed");
  }
}

function private function_acf41d919395c190(params) {
  if(utility::issharedfuncdefined(#"hash_f593f19240ee8a9c", #"hash_f9027848f45b0e57")) {
    var_66071b7285da1614 = utility::callsharedfunc(#"hash_f593f19240ee8a9c", #"hash_f9027848f45b0e57", params);

    if(!var_66071b7285da1614) {
      return false;
    }
  }

  return true;
}

function private function_b1998e8f0399b9f0(params) {
  if(isPlayer(self) && !self.var_aca4ad4088c10c64 && !level zm_vo::function_3bfffce632543338(#"hash_3e2bc609f43c9088")) {
    player = self;
    player endon(#"disconnect");
    player.var_aca4ad4088c10c64 = 1;
    wait 1;
    player.var_aca4ad4088c10c64 = player zm_vo::function_8c1a12974bd11f01(#"hash_3e2bc609f43c9088", #"bc_flavor_player_negative");

    if(player.var_aca4ad4088c10c64) {
      level zm_vo::function_444fab735389cd10(#"hash_3e2bc609f43c9088", 30000);
    }
  }
}

function private function_531c9606d7ea81e(params) {
  if(isPlayer(params.target) && !params.target.var_bbbeef434c13653d && !level zm_vo::function_3bfffce632543338(#"hash_d3dd5e962d7e3fef")) {
    player = params.target;
    player endon(#"disconnect");
    player.var_bbbeef434c13653d = 1;
    wait 2;

    if(!isalive(self)) {
      player.var_bbbeef434c13653d = undefined;
      return;
    }

    player.var_bbbeef434c13653d = player zm_vo::function_8c1a12974bd11f01(#"hash_d3dd5e962d7e3fef");

    if(player.var_bbbeef434c13653d) {
      level zm_vo::function_444fab735389cd10(#"hash_d3dd5e962d7e3fef", 30000);
    }
  }
}

function private function_63159e8f8627b23e(params) {
  player = self;

  if(isPlayer(player) && !player.var_db07dc03042eda8f && !zm_vo::function_3bfffce632543338(#"hash_d8f5b340de4b28f5")) {
    player endon(#"disconnect");
    player.var_db07dc03042eda8f = 1;
    wait 1;
    player.var_db07dc03042eda8f = player zm_vo::function_8c1a12974bd11f01(#"hash_d8f5b340de4b28f5");

    if(player.var_db07dc03042eda8f) {
      level zm_vo::function_444fab735389cd10(#"hash_d8f5b340de4b28f5", 30000);
    }
  }
}

function private function_78073dd15738fe39(attacker, battlechatter) {
  if((self.subclass == "zombie_loom" || self.subclass == "zombie_loom_minion") && attacker zm_vo::function_c8eac744bb525580()) {
    return false;
  }

  return true;
}

function private on_ai_killed(params) {
  player = params.eattacker;

  if(!isPlayer(player) || !player zm_vo::function_c8eac744bb525580()) {
    return;
  }

  player endon(#"disconnect");

  if(self.subclass == "zombie_loom" && !player.var_56aabcece65c1394["zombie_loom"]) {
    var_284dd4a2d8657560 = "zombie_loom";
    var_d8b217b16b6d6afe = #"hash_6e604e871e34ccee";
    var_68749b0b487970a0 = #"hash_5e88a8ab586834d0";
  } else if(self.subclass == "zombie_loom_minion" && !player.var_56aabcece65c1394["zombie_loom_minion"]) {
    var_284dd4a2d8657560 = "zombie_loom_minion";
    var_d8b217b16b6d6afe = #"hash_9d79f6d48e3a3ecf";
    var_68749b0b487970a0 = #"hash_fe69b5d5b517e5af";
  }

  if(isDefined(var_284dd4a2d8657560) && isDefined(var_d8b217b16b6d6afe) && isDefined(var_68749b0b487970a0)) {
    player.var_56aabcece65c1394[var_284dd4a2d8657560] = 1;
    player val::set("scarab_first_kill", "allow_battlechatter_vo", 0);
    wait 1;
    var_db75d3de862ce072 = player_banter::function_3b5ae9db63bad39(var_d8b217b16b6d6afe, [player]);

    if(var_db75d3de862ce072) {
      var_6e65d36d160ec212 = getplayersinradius(player.origin, 1000, undefined, 1, [player]);
      var_39586a35ed6464ee = [];

      foreach(other_player in var_6e65d36d160ec212) {
        if(zm_vo::function_5cf61b74062b7a8b(player, other_player)) {
          continue;
        }

        var_39586a35ed6464ee[var_39586a35ed6464ee.size] = other_player;
      }

      wait 1;
      player_banter::function_3b5ae9db63bad39(var_68749b0b487970a0, var_39586a35ed6464ee);
    } else {
      player.var_56aabcece65c1394[var_284dd4a2d8657560] = undefined;
    }

    player val::reset("scarab_first_kill", "allow_battlechatter_vo");
  }
}

function function_7606443c19ef441e() {
  return utility::flag("end_of_round_vo_playing") || utility::flag("special_round_vo_active") || level.var_a009ab14ee0d3223.var_3dc3592654238f63 || utility::flag("scarab_mq_vo_playing") || utility::flag("poi_arrival_vo_playing") || level.var_f20e30393c1c5f9f.var_44a91d6a5c9357f8 || level.var_255753bd26bf0bdd;
}

function private function_4dceaa84131d1d9d() {
  if(level.gametypebundle.var_3a3d08ee9ea8932a) {
    return;
  }

  if(isofflinetoolrun(31)) {
    return;
  }

  level.var_bbe2ae9963c25f75[level.var_bbe2ae9963c25f75.size] = "end_of_round_vo_playing";
  level.var_bbe2ae9963c25f75[level.var_bbe2ae9963c25f75.size] = "special_round_vo_active";
  level endon(#"game_ended");

  if(level.var_1966f5a02567559c) {
    utility::flag_wait("alt_mode_start_vo_done");
  }

  level utility::flag_wait("begin_round_logic");
  overlord::function_b606cb1cebb2a4f5("zm_sat_scarab_dialogue_overlord");
  wait 7;
  level thread function_e46b0c4bd4db88d9();
  var_8d885b4aed0bef01 = zm_utility::get_round_number();
  var_43b5b87b6808b146 = var_8d885b4aed0bef01;

  if(zm_save::function_1dda3554974a999e()) {
    var_43b5b87b6808b146 = var_8d885b4aed0bef01 - 1;
    var_43b5b87b6808b146 = int(clamp(var_43b5b87b6808b146, 1, var_8d885b4aed0bef01));
  }

  var_5771ab8d3e43fce2 = 1;
  var_1f21a9995de8764e = 2;
  var_1ac278717413299b = 3;
  var_65e988690474ed1 = 6;

  if(var_43b5b87b6808b146 == var_5771ab8d3e43fce2 && !level zm_save::function_1dda3554974a999e()) {
    while(function_7606443c19ef441e()) {
      wait 0.5;
    }

    utility::flag_set("end_of_round_vo_playing");
    zm_quest::function_d5ef98341fd6a057([#"match_start"]);
    player_banter::function_3b5ae9db63bad39(#"match_start");
    utility::flag_clear("end_of_round_vo_playing");
  }

  utility::flag_set("match_start_vo_done");

  if(var_43b5b87b6808b146 < var_1f21a9995de8764e) {
    level utility::function_3be250f0ba0da4f6("on_round_end", var_65e988690474ed1);
  }

  var_8d885b4aed0bef01 = zm_utility::get_round_number();
  var_43b5b87b6808b146 = var_8d885b4aed0bef01;

  if(var_43b5b87b6808b146 == var_1f21a9995de8764e) {
    while(function_7606443c19ef441e()) {
      wait 0.5;
    }

    level utility::flag_set("end_of_round_vo_playing");
    zm_quest::function_d5ef98341fd6a057([#"hash_8686c59aa5a7d204", #"hash_8686c89aa5a7d71d", #"hash_8686c79aa5a7d56a", #"hash_8686c29aa5a7cceb"]);
    player_banter::function_3b5ae9db63bad39(#"hash_241f715868ebaaad");
    level utility::flag_clear("end_of_round_vo_playing");
  }

  utility::flag_set("round_1_vo_done");

  if(var_43b5b87b6808b146 < var_1ac278717413299b) {
    level utility::function_3be250f0ba0da4f6("on_round_end", var_65e988690474ed1);
  }

  var_8d885b4aed0bef01 = zm_utility::get_round_number();
  var_43b5b87b6808b146 = var_8d885b4aed0bef01;

  if(var_43b5b87b6808b146 == var_1ac278717413299b) {
    while(function_7606443c19ef441e()) {
      wait 0.5;
    }

    level utility::flag_set("end_of_round_vo_playing");
    zm_quest::function_d5ef98341fd6a057([#"hash_71771a749b594023", #"hash_71771b749b5941d6", #"hash_71771c749b594389", #"hash_71771d749b59453c"]);
    player_banter::function_3b5ae9db63bad39(#"hash_241f6e5868eba594");
    level utility::flag_clear("end_of_round_vo_playing");
  }

  utility::flag_set("round_2_vo_done");
  var_5fae938f7eb75033 = 6;
  var_9b1200395baea90e = var_43b5b87b6808b146;

  while(true) {
    level utility::function_3be250f0ba0da4f6("on_round_end", var_65e988690474ed1);
    waitframe();

    if(function_7606443c19ef441e()) {
      continue;
    }

    if(zm_vo::function_5600317993be908b() == 1) {
      if(var_9b1200395baea90e > var_5fae938f7eb75033) {
        level utility::flag_set("solo_scarab_round_vo_done");
        continue;
      }

      function_ef88afc852229531(0);
      zm_quest::function_8934bb2a9028bdc5();
      var_8984c1f1eeea88ec = hashcat(#"hash_878ce778d8cfb22e", var_9b1200395baea90e, "_solo");
      level utility::flag_set("end_of_round_vo_playing");
      var_db75d3de862ce072 = player_banter::function_59ab3c2fe1424d34(var_8984c1f1eeea88ec) && player_banter::function_3b5ae9db63bad39(var_8984c1f1eeea88ec);
      level utility::flag_clear("end_of_round_vo_playing");

      if(var_db75d3de862ce072) {
        var_9b1200395baea90e++;
      }

      function_ef88afc852229531(1);
    } else if(zm_vo::function_5600317993be908b() >= 2) {
      level utility::flag_set("end_of_round_vo_playing");
      function_ef88afc852229531(0);
      zm_quest::function_8934bb2a9028bdc5();
      var_55f7b3d19fbd8c26 = zm_vo::function_45cca440418fb22b();
      function_9e4dcbd2ff52b5ce(var_55f7b3d19fbd8c26);
      function_ef88afc852229531(1);
      level utility::flag_clear("end_of_round_vo_playing");
    }

    if(function_509cccd57cd28382()) {
      return;
    }
  }
}

function private function_9e4dcbd2ff52b5ce(var_55f7b3d19fbd8c26) {
  if(!isDefined(var_55f7b3d19fbd8c26)) {
    return;
  }

  if(!isDefined(level.var_78baa154e8ba6c04["weaver_and_grey"])) {
    level.var_78baa154e8ba6c04["weaver_and_grey"] = 1;
  }

  if(!isDefined(level.var_78baa154e8ba6c04["weaver_and_carver"])) {
    level.var_78baa154e8ba6c04["weaver_and_carver"] = 1;
  }

  if(!isDefined(level.var_78baa154e8ba6c04["weaver_and_maya"])) {
    level.var_78baa154e8ba6c04["weaver_and_maya"] = 1;
  }

  if(!isDefined(level.var_78baa154e8ba6c04["grey_and_carver"])) {
    level.var_78baa154e8ba6c04["grey_and_carver"] = 1;
  }

  if(!isDefined(level.var_78baa154e8ba6c04["grey_and_maya"])) {
    level.var_78baa154e8ba6c04["grey_and_maya"] = 1;
  }

  if(!isDefined(level.var_78baa154e8ba6c04["carver_and_maya"])) {
    level.var_78baa154e8ba6c04["carver_and_maya"] = 1;
  }

  if(!isDefined(level.var_78baa154e8ba6c04["richtofen_and_dempsey"])) {
    level.var_78baa154e8ba6c04["richtofen_and_dempsey"] = 1;
  }

  if(!isDefined(level.var_78baa154e8ba6c04["richtofen_and_takeo"])) {
    level.var_78baa154e8ba6c04["richtofen_and_takeo"] = 1;
  }

  if(!isDefined(level.var_78baa154e8ba6c04["richtofen_and_nikolai"])) {
    level.var_78baa154e8ba6c04["richtofen_and_nikolai"] = 1;
  }

  if(!isDefined(level.var_78baa154e8ba6c04["dempsey_and_takeo"])) {
    level.var_78baa154e8ba6c04["dempsey_and_takeo"] = 1;
  }

  if(!isDefined(level.var_78baa154e8ba6c04["dempsey_and_nikolai"])) {
    level.var_78baa154e8ba6c04["dempsey_and_nikolai"] = 1;
  }

  if(!isDefined(level.var_78baa154e8ba6c04["takeo_and_nikolai"])) {
    level.var_78baa154e8ba6c04["takeo_and_nikolai"] = 1;
  }

  if(!isDefined(level.var_78baa154e8ba6c04["weaver_and_richtofen"])) {
    level.var_78baa154e8ba6c04["weaver_and_richtofen"] = 1;
  }

  if(!isDefined(level.var_78baa154e8ba6c04["weaver_and_dempsey"])) {
    level.var_78baa154e8ba6c04["weaver_and_dempsey"] = 1;
  }

  if(!isDefined(level.var_78baa154e8ba6c04["weaver_and_takeo"])) {
    level.var_78baa154e8ba6c04["weaver_and_takeo"] = 1;
  }

  if(!isDefined(level.var_78baa154e8ba6c04["weaver_and_nikolai"])) {
    level.var_78baa154e8ba6c04["weaver_and_nikolai"] = 1;
  }

  if(!isDefined(level.var_78baa154e8ba6c04["grey_and_richtofen"])) {
    level.var_78baa154e8ba6c04["grey_and_richtofen"] = 1;
  }

  if(!isDefined(level.var_78baa154e8ba6c04["grey_and_dempsey"])) {
    level.var_78baa154e8ba6c04["grey_and_dempsey"] = 1;
  }

  if(!isDefined(level.var_78baa154e8ba6c04["grey_and_takeo"])) {
    level.var_78baa154e8ba6c04["grey_and_takeo"] = 1;
  }

  if(!isDefined(level.var_78baa154e8ba6c04["grey_and_nikolai"])) {
    level.var_78baa154e8ba6c04["grey_and_nikolai"] = 1;
  }

  if(!isDefined(level.var_78baa154e8ba6c04["carver_and_richtofen"])) {
    level.var_78baa154e8ba6c04["carver_and_richtofen"] = 1;
  }

  if(!isDefined(level.var_78baa154e8ba6c04["carver_and_dempsey"])) {
    level.var_78baa154e8ba6c04["carver_and_dempsey"] = 1;
  }

  if(!isDefined(level.var_78baa154e8ba6c04["carver_and_takeo"])) {
    level.var_78baa154e8ba6c04["carver_and_takeo"] = 1;
  }

  if(!isDefined(level.var_78baa154e8ba6c04["carver_and_nikolai"])) {
    level.var_78baa154e8ba6c04["carver_and_nikolai"] = 1;
  }

  if(!isDefined(level.var_78baa154e8ba6c04["maya_and_richtofen"])) {
    level.var_78baa154e8ba6c04["maya_and_richtofen"] = 1;
  }

  if(!isDefined(level.var_78baa154e8ba6c04["maya_and_dempsey"])) {
    level.var_78baa154e8ba6c04["maya_and_dempsey"] = 1;
  }

  if(!isDefined(level.var_78baa154e8ba6c04["maya_and_takeo"])) {
    level.var_78baa154e8ba6c04["maya_and_takeo"] = 1;
  }

  if(!isDefined(level.var_78baa154e8ba6c04["maya_and_nikolai"])) {
    level.var_78baa154e8ba6c04["maya_and_nikolai"] = 1;
  }

  if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "weaver") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "grey")) {
    var_52d7c3a2b6f412a0 = "weaver_and_grey";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "weaver") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "carver")) {
    var_52d7c3a2b6f412a0 = "weaver_and_carver";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "weaver") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "maya")) {
    var_52d7c3a2b6f412a0 = "weaver_and_maya";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "grey") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "carver")) {
    var_52d7c3a2b6f412a0 = "grey_and_carver";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "grey") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "maya")) {
    var_52d7c3a2b6f412a0 = "grey_and_maya";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "carver") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "maya")) {
    var_52d7c3a2b6f412a0 = "carver_and_maya";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "richtofen") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "dempsey")) {
    var_52d7c3a2b6f412a0 = "richtofen_and_dempsey";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "richtofen") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "takeo")) {
    var_52d7c3a2b6f412a0 = "richtofen_and_takeo";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "richtofen") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "nikolai")) {
    var_52d7c3a2b6f412a0 = "richtofen_and_nikolai";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "dempsey") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "takeo")) {
    var_52d7c3a2b6f412a0 = "dempsey_and_takeo";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "dempsey") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "nikolai")) {
    var_52d7c3a2b6f412a0 = "dempsey_and_nikolai";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "takeo") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "nikolai")) {
    var_52d7c3a2b6f412a0 = "takeo_and_nikolai";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "weaver") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "richtofen")) {
    var_52d7c3a2b6f412a0 = "weaver_and_richtofen";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "weaver") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "dempsey")) {
    var_52d7c3a2b6f412a0 = "weaver_and_dempsey";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "weaver") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "takeo")) {
    var_52d7c3a2b6f412a0 = "weaver_and_takeo";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "weaver") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "nikolai")) {
    var_52d7c3a2b6f412a0 = "weaver_and_nikolai";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "grey") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "richtofen")) {
    var_52d7c3a2b6f412a0 = "grey_and_richtofen";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "grey") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "dempsey")) {
    var_52d7c3a2b6f412a0 = "grey_and_dempsey";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "grey") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "takeo")) {
    var_52d7c3a2b6f412a0 = "grey_and_takeo";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "grey") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "nikolai")) {
    var_52d7c3a2b6f412a0 = "grey_and_nikolai";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "carver") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "richtofen")) {
    var_52d7c3a2b6f412a0 = "carver_and_richtofen";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "carver") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "dempsey")) {
    var_52d7c3a2b6f412a0 = "carver_and_dempsey";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "carver") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "takeo")) {
    var_52d7c3a2b6f412a0 = "carver_and_takeo";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "carver") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "nikolai")) {
    var_52d7c3a2b6f412a0 = "carver_and_nikolai";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "maya") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "richtofen")) {
    var_52d7c3a2b6f412a0 = "maya_and_richtofen";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "maya") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "dempsey")) {
    var_52d7c3a2b6f412a0 = "maya_and_dempsey";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "maya") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "takeo")) {
    var_52d7c3a2b6f412a0 = "maya_and_takeo";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "maya") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "nikolai")) {
    var_52d7c3a2b6f412a0 = "maya_and_nikolai";
  }

  if(isDefined(var_52d7c3a2b6f412a0)) {
    var_fd1b7ff5802cd4e = hashcat(#"hash_878ce778d8cfb22e", var_52d7c3a2b6f412a0, "_", level.var_78baa154e8ba6c04[var_52d7c3a2b6f412a0]);

    if(player_banter::function_59ab3c2fe1424d34(var_fd1b7ff5802cd4e)) {
      b_success = player_banter::function_3b5ae9db63bad39(var_fd1b7ff5802cd4e, var_55f7b3d19fbd8c26.a_players);

      if(b_success) {
        level.var_78baa154e8ba6c04[var_52d7c3a2b6f412a0]++;
      }
    }
  }
}

function private function_ef88afc852229531(var_f1fbc291f2430b1e) {
  foreach(player in level.players) {
    if(var_f1fbc291f2430b1e) {
      player val::reset("scarab_round_vo", "allow_battlechatter_vo");
      continue;
    }

    player val::set("scarab_round_vo", "allow_battlechatter_vo", 0);
  }
}

function private function_509cccd57cd28382() {
  if(!isDefined(level.var_78baa154e8ba6c04)) {
    return false;
  }

  foreach(var_6e6952227869c445 in level.var_78baa154e8ba6c04) {
    if(var_6e6952227869c445 <= 4) {
      return false;
    }
  }

  if(!level utility::flag("solo_scarab_round_vo_done")) {
    return false;
  }

  return true;
}

function private function_e46b0c4bd4db88d9() {
  level endon(#"scarab_boss_fight_complete");
  var_31b31b24d4fa19ff = 1;
  var_63fe7dd9cff50165 = 1;
  var_351d76c23eaf8f93 = 1;
  var_449848e8d7a835cf = 1;
  var_46cedaf8b1ad8dd7 = 1;
  var_a9b4c3e24723a338 = 1;
  var_85cb976f0e490656 = 1;
  var_fe7605497cedad23 = 1;
  var_9086a151f20e027a = 16;

  if(zm_save::function_1dda3554974a999e()) {
    var_6470a43150d6d06a = zm_utility::get_round_number() + 2;
    var_31b31b24d4fa19ff = max(1, var_6470a43150d6d06a - var_9086a151f20e027a);
    var_63fe7dd9cff50165 = max(1, var_6470a43150d6d06a - var_9086a151f20e027a);
    var_351d76c23eaf8f93 = max(1, var_6470a43150d6d06a - var_9086a151f20e027a);
    var_449848e8d7a835cf = max(1, var_6470a43150d6d06a - var_9086a151f20e027a);
    var_46cedaf8b1ad8dd7 = max(1, var_6470a43150d6d06a - var_9086a151f20e027a);
    var_a9b4c3e24723a338 = max(1, var_6470a43150d6d06a - var_9086a151f20e027a);
    var_85cb976f0e490656 = max(1, var_6470a43150d6d06a - var_9086a151f20e027a);
    var_fe7605497cedad23 = max(1, var_6470a43150d6d06a - var_9086a151f20e027a);
  }

  var_824135a6ee782fd = 4;
  var_5bad01955a3cf7b8 = 4;
  var_fcb1e2f9972c3ad3 = 4;
  var_130731ed38b133ef = 4;

  while(true) {
    if(var_31b31b24d4fa19ff > var_824135a6ee782fd && var_63fe7dd9cff50165 > var_824135a6ee782fd && var_351d76c23eaf8f93 > var_5bad01955a3cf7b8 && var_449848e8d7a835cf > var_5bad01955a3cf7b8 && var_46cedaf8b1ad8dd7 > var_fcb1e2f9972c3ad3 && var_a9b4c3e24723a338 > var_fcb1e2f9972c3ad3 && var_85cb976f0e490656 > var_130731ed38b133ef && var_fe7605497cedad23 > var_130731ed38b133ef) {
      return;
    }

    level utility::function_3be250f0ba0da4f6("on_round_end", 5);
    var_8d885b4aed0bef01 = zm_utility::get_round_number();

    if(var_8d885b4aed0bef01 < var_9086a151f20e027a) {
      continue;
    }

    if(utility::flag("scarab_boss_fight_complete")) {
      return;
    }

    var_f43eb6e734c44585 = [];

    foreach(player in level.players) {
      if(isalive(player) && !player::isinlaststand(player) && (player zm_vo::function_c95e49b138c4dbe6() || player zm_vo::function_7ed0a81efeb7904c() || player zm_vo::function_ffbc5f3a740d86ad() || player zm_vo::function_630da3147425980f() || player zm_vo::function_eecd287e5dbc7e44() || player zm_vo::function_d3785c098ea1f74b() || player zm_vo::function_91b0f0914eff4e9d() || player zm_vo::function_8d8f944f384d6c84())) {
        if(player zm_vo::function_c95e49b138c4dbe6() && var_31b31b24d4fa19ff <= var_824135a6ee782fd) {
          var_f43eb6e734c44585[var_f43eb6e734c44585.size] = player;
        }

        if(player zm_vo::function_7ed0a81efeb7904c() && var_63fe7dd9cff50165 <= var_824135a6ee782fd) {
          var_f43eb6e734c44585[var_f43eb6e734c44585.size] = player;
        }

        if(player zm_vo::function_ffbc5f3a740d86ad() && var_351d76c23eaf8f93 <= var_5bad01955a3cf7b8) {
          var_f43eb6e734c44585[var_f43eb6e734c44585.size] = player;
        }

        if(player zm_vo::function_630da3147425980f() && var_449848e8d7a835cf <= var_5bad01955a3cf7b8) {
          var_f43eb6e734c44585[var_f43eb6e734c44585.size] = player;
        }

        if(player zm_vo::function_eecd287e5dbc7e44() && var_46cedaf8b1ad8dd7 <= var_fcb1e2f9972c3ad3) {
          var_f43eb6e734c44585[var_f43eb6e734c44585.size] = player;
        }

        if(player zm_vo::function_d3785c098ea1f74b() && var_a9b4c3e24723a338 <= var_fcb1e2f9972c3ad3) {
          var_f43eb6e734c44585[var_f43eb6e734c44585.size] = player;
        }

        if(player zm_vo::function_91b0f0914eff4e9d() && var_85cb976f0e490656 <= var_130731ed38b133ef) {
          var_f43eb6e734c44585[var_f43eb6e734c44585.size] = player;
        }

        if(player zm_vo::function_8d8f944f384d6c84() && var_fe7605497cedad23 <= var_130731ed38b133ef) {
          var_f43eb6e734c44585[var_f43eb6e734c44585.size] = player;
        }
      }
    }

    if(var_f43eb6e734c44585.size == 0) {
      continue;
    }

    player = utility::array_random(var_f43eb6e734c44585);
    utility::flag_set("scarab_skip_round_vo");
    var_db75d3de862ce072 = 0;

    if(player zm_vo::function_c95e49b138c4dbe6()) {
      var_8984c1f1eeea88ec = hashcat(#"hash_2981a139e677870a", var_31b31b24d4fa19ff);

      if(player_banter::function_59ab3c2fe1424d34(var_8984c1f1eeea88ec)) {
        var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(var_8984c1f1eeea88ec);

        if(var_db75d3de862ce072) {
          var_31b31b24d4fa19ff++;
        }
      }
    } else if(player zm_vo::function_7ed0a81efeb7904c()) {
      var_8984c1f1eeea88ec = hashcat(#"hash_2981a139e677870a", var_63fe7dd9cff50165);

      if(player_banter::function_59ab3c2fe1424d34(var_8984c1f1eeea88ec)) {
        var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(var_8984c1f1eeea88ec);

        if(var_db75d3de862ce072) {
          var_63fe7dd9cff50165++;
        }
      }
    } else if(player zm_vo::function_ffbc5f3a740d86ad()) {
      var_8984c1f1eeea88ec = hashcat(#"hash_514b6a1f51706555", var_351d76c23eaf8f93);

      if(player_banter::function_59ab3c2fe1424d34(var_8984c1f1eeea88ec)) {
        var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(var_8984c1f1eeea88ec);

        if(var_db75d3de862ce072) {
          var_351d76c23eaf8f93++;
        }
      }
    } else if(player zm_vo::function_630da3147425980f()) {
      var_8984c1f1eeea88ec = hashcat(#"hash_514b6a1f51706555", var_449848e8d7a835cf);

      if(player_banter::function_59ab3c2fe1424d34(var_8984c1f1eeea88ec)) {
        var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(var_8984c1f1eeea88ec);

        if(var_db75d3de862ce072) {
          var_449848e8d7a835cf++;
        }
      }
    } else if(player zm_vo::function_eecd287e5dbc7e44()) {
      var_8984c1f1eeea88ec = hashcat(#"hash_58f5caf4f85a6c96", var_46cedaf8b1ad8dd7);

      if(player_banter::function_59ab3c2fe1424d34(var_8984c1f1eeea88ec)) {
        var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(var_8984c1f1eeea88ec);

        if(var_db75d3de862ce072) {
          var_46cedaf8b1ad8dd7++;
        }
      }
    } else if(player zm_vo::function_d3785c098ea1f74b()) {
      var_8984c1f1eeea88ec = hashcat(#"hash_58f5caf4f85a6c96", var_a9b4c3e24723a338);

      if(player_banter::function_59ab3c2fe1424d34(var_8984c1f1eeea88ec)) {
        var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(var_8984c1f1eeea88ec);

        if(var_db75d3de862ce072) {
          var_a9b4c3e24723a338++;
        }
      }
    } else if(player zm_vo::function_91b0f0914eff4e9d()) {
      var_8984c1f1eeea88ec = hashcat(#"hash_af65da792bb63ca6", var_85cb976f0e490656);

      if(player_banter::function_59ab3c2fe1424d34(var_8984c1f1eeea88ec)) {
        var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(var_8984c1f1eeea88ec);

        if(var_db75d3de862ce072) {
          var_85cb976f0e490656++;
        }
      }
    } else if(player zm_vo::function_8d8f944f384d6c84()) {
      var_8984c1f1eeea88ec = hashcat(#"hash_af65da792bb63ca6", var_fe7605497cedad23);

      if(player_banter::function_59ab3c2fe1424d34(var_8984c1f1eeea88ec)) {
        var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(var_8984c1f1eeea88ec);

        if(var_db75d3de862ce072) {
          var_fe7605497cedad23++;
        }
      }
    }

    utility::flag_clear("scarab_skip_round_vo");
  }
}