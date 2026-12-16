/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_58bbeac90c0a4355.gsc
**********************************************/

#using scripts\common\puzzles\signal_detected.gsc;
#using script_49e4a4c208f44b76;
#using script_4ab410c0ed8f2f8c;
#using script_4f9ce8d249a99f4a;
#using script_5abeb7e19040f2da;
#using scripts\mp\ob\ob_interactions_util.gsc;
#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\scripted_widgets;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\hud_message;

#namespace namespace_f51190b0653a819;

function private autoexec __init__system__() {
  system::register(#"hash_73ce66990cf238b3", #"hash_73ce65990cf23700", &function_71e5d5509ff7aed5, &function_e6f0b5c2a241d7ca);
}

function private function_71e5d5509ff7aed5() {
  if(!namespace_6987d5d0d8fb28af::function_c7f8a419b17924ab()) {
    return;
  }

  level.var_c4d57d774e5f2d68 = 2;
  callback::add(#"hash_2689c7dba834e42a", &function_c3e63793e6f7c807);
  callback::add(#"player_connect", &on_player_connect);
}

function private function_e6f0b5c2a241d7ca() {
  level thread function_915792cb67fd3ea8();
}

function private function_c3e63793e6f7c807(sparams) {
  assert(isPlayer(self));
  var_aed4d8ff7c73a952 = utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_22b5f58bf4e534e7", self);

  if(self.var_a1bb7e25335e7165.var_8321b1d803f5e1a1 == 2 && var_aed4d8ff7c73a952 != #"hash_726a81f83d96bc09") {
    utility::ent_flag_set("ob_quest_track_location");
  } else if(utility::ent_flag("ob_quest_track_location")) {
    utility::ent_flag_clear("ob_quest_track_location", 1);
  }

  thread function_c17f0c63609c4c60(var_aed4d8ff7c73a952);
}

function private on_player_connect(params) {
  player = self;

  foreach(var_ae201019b83f7119 in level.var_ac7d56ad91e60ca0) {
    var_ae201019b83f7119 function_f37e04d7bbd733cb(player);
  }
}

function private function_c17f0c63609c4c60(var_aed4d8ff7c73a952) {
  self notify(#"hash_b5264d2028bc97e3");
  self endon(#"hash_b5264d2028bc97e3");
  player = self;
  player endon(#"disconnect");

  if(player.var_a1bb7e25335e7165.var_8321b1d803f5e1a1 != 2) {
    return;
  }

  player utility::ent_flag_wait("active_ob_quest_progress_fetched_initial");
  level utility::flag_wait("network_terminals_spawned");

  foreach(terminal in level.var_ac7d56ad91e60ca0) {
    if(terminal.var_cb983f32cb208ffd == var_aed4d8ff7c73a952) {
      if(utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_e98cb49910a093f9", player, terminal.var_a2a3588fd14e5638)) {
        if(!terminal.var_c026ddb66595eb4e[player.guid]) {
          terminal function_904cfb9e86b3813f(player);
        }

        continue;
      }

      terminal function_7d0f0e0cade81ff4(player);
    }
  }
}

function private function_915792cb67fd3ea8() {
  scriptable::scriptable_addusedcallbackbypart("act3_network_terminal_usable", &function_a5e5a8e5e605833);
  level.var_242c443357968e85 = getdvarint(@ "hash_f6adc8f76e5c186e", 1);
  level.var_ac7d56ad91e60ca0 = [];
  var_51042047c8172f0c = utility::getStructArray("act3_nm_network_hub", "targetname");

  level thread function_fd4a97c636119d5();

  foreach(var_f315c1205af99418 in var_51042047c8172f0c) {
    wait 0.1;
    level thread function_e184437c0c58a1f0(var_f315c1205af99418);
  }

  level utility::flag_set("network_terminals_spawned");
}

function private function_d5354396ea39f4f9(terminal, pingindex, var_4c969e2f4b72e997) {
  player = self;
  player endon(#"disconnect");
  var_e93b0f2da8ebc20a = function_1bf3a084cfe14025(8);
  var_dcec45464d2c97a6 = player calloutmarkerping::function_a3f0d6526c09f579(var_e93b0f2da8ebc20a, terminal.origin + (0, 0, 64));

  foreach(var_8a958389218cbbb3 in var_4c969e2f4b72e997) {
    player calloutmarkerping_hide(var_dcec45464d2c97a6, var_8a958389218cbbb3);
  }

  player waittill("predictiveCalloutClear_" + pingindex);
  player calloutmarkerping::function_7c0ee9d4b604e6d6(var_dcec45464d2c97a6);
}

function private function_e184437c0c58a1f0(spawnstruct) {
  level endon(#"game_ended");
  var_56166ecf5910fc08 = spawnstruct.script_noteworthy;
  assert(var_56166ecf5910fc08, "<dev string:x24>");

  if(!var_56166ecf5910fc08) {
    return;
  }

  var_ae201019b83f7119 = utility::spawn_model(%"on::sat_ob_network_terminal", spawnstruct.origin, spawnstruct.angles);
  var_ae201019b83f7119.active_players = [];
  var_ae201019b83f7119.var_c026ddb66595eb4e = [];
  quest_ref = function_3594828137666410(var_56166ecf5910fc08);
  var_ae201019b83f7119.var_cb983f32cb208ffd = getxhash(quest_ref);
  var_ae201019b83f7119.var_a2a3588fd14e5638 = getxhash(var_56166ecf5910fc08);
  var_ae201019b83f7119.var_d0f3ff90b79f2cae = level.var_ac7d56ad91e60ca0.size;
  level.var_ac7d56ad91e60ca0[level.var_ac7d56ad91e60ca0.size] = var_ae201019b83f7119;
  var_ae201019b83f7119 thread function_3d01220c03ddf74a();
  waitframe();
  var_ae201019b83f7119 setscriptablepartstate(#"act3_network_terminal_usable", #"usable");
  var_ae201019b83f7119 function_7653c765b6c7b815();
}

function private function_3d01220c03ddf74a() {
  var_ae201019b83f7119 = self;
  utility::flag_wait("scriptables_ready");

  while(!level.var_326e483ae9289d99.var_b6546d5421ba4e59) {
    wait 1;
  }

  var_b5361ec638294388 = anglesToForward(var_ae201019b83f7119.angles ?? (0, 0, 0));
  var_c7d610dd594c4a1b = var_ae201019b83f7119.origin + (0, 0, 18) + var_b5361ec638294388 * -10;
  var_ae201019b83f7119.power_node = namespace_192f3280ae998cad::function_9b261dd8554ca232(var_c7d610dd594c4a1b);
  var_ae201019b83f7119.power_node.var_c7818eb50d1b7c75 = [];

  foreach(player in level.players) {
    var_ae201019b83f7119 function_f37e04d7bbd733cb(player);
  }
}

function private function_f37e04d7bbd733cb(player) {
  var_ae201019b83f7119 = self;

  if(!var_ae201019b83f7119.power_node) {
    return;
  }

  var_ae201019b83f7119.power_node function_d6a7b7ef13a57f38(player);
  var_ae201019b83f7119.power_node.var_7b7ce1cbb81fdfaf[player getguid()] = 1;
  var_ae201019b83f7119.power_node.var_c7818eb50d1b7c75[player getguid()] = 1;
}

function private function_72d75608f364faf8(player) {
  var_ae201019b83f7119 = self;

  if(!var_ae201019b83f7119.power_node) {
    return;
  }

  if(!var_ae201019b83f7119.power_node.var_c7818eb50d1b7c75[player getguid()]) {
    return;
  }

  var_ae201019b83f7119.power_node function_6113853a877d5460(player);
  wait 0.5;
  var_ae201019b83f7119.power_node.var_7b7ce1cbb81fdfaf[player getguid()] = undefined;
  var_ae201019b83f7119.power_node.var_c7818eb50d1b7c75[player getguid()] = undefined;
}

function private function_3594828137666410(var_f20385ee031aae02) {
  var_110849e3faa1a23d = "sat_wc_quest_act3_quest";

  if(!isstartstr(var_f20385ee031aae02, var_110849e3faa1a23d)) {
    return;
  }

  var_a4bfdfdb35fe9c7d = getsubstr(var_f20385ee031aae02, var_110849e3faa1a23d.size);
  tokens = strtok(var_a4bfdfdb35fe9c7d, "_");
  return var_110849e3faa1a23d + tokens[0];
}

function private function_a5e5a8e5e605833(instance, part, state, player, bautouse, usestring) {
  var_f02e2d43ab31aa60 = instance function_f911103fc8a0b6e7();
  var_f02e2d43ab31aa60 thread function_5e038b4b92b59002(player);
}

function private function_5e038b4b92b59002(player) {
  var_ae201019b83f7119 = self;

  if(var_ae201019b83f7119.var_1674515c4a4c0655.size || var_ae201019b83f7119.disabled) {
    return;
  }

  var_fab006cdb4f6e516 = namespace_31d08dfe4cd950ba::function_c7b5806740384a61("earpiece_press_sat_ob", player, 5, var_ae201019b83f7119, 1, 1, 1, -1, "ClinkInteractions");

  if(!player || !var_ae201019b83f7119) {
    return;
  }

  if(var_fab006cdb4f6e516) {
    level callback::callback(#"hash_91f2a0e70afebfe1", {
      #var_348c69fddae40dc6: #"hash_4e33b5cdebad9e7a", #player: player
    });
    var_ae201019b83f7119 function_904cfb9e86b3813f(player);
    player thread hud_message::showsplash(#"hash_1027a9fe045373e6");
    var_ae201019b83f7119 thread function_72d75608f364faf8(player);
  }
}

function private function_fd4a97c636119d5() {
  level endon(#"game_ended");
  var_2a74b2973146b738 = 0;

  while(true) {
    if(getdvarint(@ "hash_bec59e380395a70c", 0)) {
      foreach(terminal in level.var_ac7d56ad91e60ca0) {
        line(terminal.origin + (0, 0, 100), terminal.origin + (0, 0, 5000), (1, 1, 0), 1, 0, 1);
        quest_ref = getxhashsourcename(terminal.var_cb983f32cb208ffd);
        print3d(terminal.origin + (0, 0, -10), "<dev string:x96>" + quest_ref, (1, 1, 0), 1, 0.25, 1, 1);
        var_be1a9269de0df35 = getxhashsourcename(terminal.var_a2a3588fd14e5638);
        print3d(terminal.origin + (0, 0, -16), "<dev string:x9e>" + var_be1a9269de0df35, (1, 1, 0), 1, 0.25, 1, 1);
      }
    }

    if(getdvarint(@ "hash_9e5a15209c4d05a", 0)) {
      target_player = level.players[var_2a74b2973146b738];
      var_2a74b2973146b738 = (var_2a74b2973146b738 + 1) % level.players.size;
      var_9a16eaca70d06a68 = undefined;
      var_d76a0a019878db46 = undefined;

      foreach(terminal in level.var_ac7d56ad91e60ca0) {
        if(terminal.var_c026ddb66595eb4e[target_player.guid]) {
          continue;
        }

        dist_sq = distancesquared(target_player.origin, terminal.origin);

        if(!var_d76a0a019878db46 || dist_sq < var_d76a0a019878db46) {
          var_9a16eaca70d06a68 = terminal;
          var_d76a0a019878db46 = dist_sq;
        }
      }

      if(var_9a16eaca70d06a68) {
        var_9a16eaca70d06a68 function_7d0f0e0cade81ff4(target_player);
      } else {
        iprintlnbold("<dev string:xaa>" + target_player.name + "<dev string:xdf>");
      }

      setDvar(@ "hash_9e5a15209c4d05a", 0);
    }

    waitframe();
  }
}

function private function_7d0f0e0cade81ff4(player) {
  var_ae201019b83f7119 = self;

  if(var_ae201019b83f7119.var_c026ddb66595eb4e[player.guid]) {
    assertmsg("<dev string:xe1>" + var_ae201019b83f7119.var_a2a3588fd14e5638 + "<dev string:x100>" + player.name + "<dev string:x10f>");
    return;
  }

  if(!isDefined(player.var_c3622c4ae75aef4c)) {
    player.var_c3622c4ae75aef4c = [];
  }

  player.var_c3622c4ae75aef4c[player.var_c3622c4ae75aef4c.size] = var_ae201019b83f7119;
  var_ae201019b83f7119.active_players[player.guid] = player;
  var_ae201019b83f7119 enablescriptableplayeruse(player);
  player utility::callsharedfunc(#"vision_pulse", #"hash_73baeda3c430f3b3", var_ae201019b83f7119, 1);

  if(level.var_242c443357968e85) {
    var_ae201019b83f7119 function_e2ddac8ecca9eb55(player);
    return;
  }

  var_ae201019b83f7119 function_9493b87fbca0919(player);
}

function private function_904cfb9e86b3813f(player) {
  var_ae201019b83f7119 = self;
  var_ae201019b83f7119.active_players[player.guid] = undefined;
  var_ae201019b83f7119.var_c026ddb66595eb4e[player.guid] = player;
  var_ae201019b83f7119 disablescriptableplayeruse(player);

  if(player.var_c3622c4ae75aef4c && arraycontains(player.var_c3622c4ae75aef4c, var_ae201019b83f7119)) {
    player utility::callsharedfunc(#"vision_pulse", #"hash_38470c19fcaf5542", var_ae201019b83f7119);
    player utility::callsharedfunc(#"vision_pulse", #"hash_acb62b42896db66d", var_ae201019b83f7119);
    player.var_c3622c4ae75aef4c = arrayremove(player.var_c3622c4ae75aef4c, var_ae201019b83f7119);
  }

  if(level.var_242c443357968e85) {
    var_ae201019b83f7119 function_a8071189a43d87e0(player);
    return;
  }

  var_ae201019b83f7119 function_c7bdf859292eec36(player);
}

function private function_9493b87fbca0919(player) {
  var_ae201019b83f7119 = self;
  var_7e58708fb16a9fc2 = 1200;

  if(!var_ae201019b83f7119 game_utility::function_985c90b550503e0d()) {
    var_dfb58ec9c7934c39 = "Search_Area_Activity_Ob";
    var_23d9fd4015a03066 = randomfloat(var_7e58708fb16a9fc2 * 0.8);
    var_505b44be2e6b26a9 = rotatevector((1, 0, 0), (0, randomint(360), 0));
    circle_center = var_ae201019b83f7119.origin + var_505b44be2e6b26a9 * var_23d9fd4015a03066;
    var_ae201019b83f7119 game_utility::questcircle_create(var_dfb58ec9c7934c39, circle_center, var_7e58708fb16a9fc2);
    var_ae201019b83f7119.var_841087c46329de93 = circle_center;
  }

  if(var_ae201019b83f7119 game_utility::function_985c90b550503e0d()) {
    var_ae201019b83f7119 thread function_3c6468991215a959(player, var_7e58708fb16a9fc2 * 2);
  }
}

function private function_3c6468991215a959(player, visibleradius) {
  var_ae201019b83f7119 = self;
  var_45f7c1c63f67c613 = "deactivate_a3nt_circle" + var_ae201019b83f7119.var_d0f3ff90b79f2cae;
  var_80fb94304cfc26a8 = visibleradius * visibleradius;
  update_interval = 1;

  while(true) {
    msg = player utility::waittill_any_in_array_or_timeout_no_endon_death(["disconnect", var_45f7c1c63f67c613], update_interval);

    if(msg == "timeout") {
      if(distance2dsquared(player.origin, var_ae201019b83f7119.var_841087c46329de93) < var_80fb94304cfc26a8) {
        var_ae201019b83f7119 game_utility::questcircle_showtoplayer(player);
      } else {
        var_ae201019b83f7119 game_utility::questcircle_hidefromplayer(player);
      }

      continue;
    }

    return;
  }
}

function private function_c7bdf859292eec36(player) {
  var_ae201019b83f7119 = self;
  var_45f7c1c63f67c613 = "deactivate_a3nt_circle" + var_ae201019b83f7119.var_d0f3ff90b79f2cae;
  player notify(var_45f7c1c63f67c613);

  if(var_ae201019b83f7119 game_utility::function_985c90b550503e0d()) {
    var_ae201019b83f7119 game_utility::questcircle_hidefromplayer(player);
  }
}

function private function_e2ddac8ecca9eb55(player) {
  var_ae201019b83f7119 = self;

  if(!var_ae201019b83f7119.var_b879edf90689d605) {
    var_ae201019b83f7119.var_b879edf90689d605 = utility::function_1808878d1c511ce8(var_ae201019b83f7119.origin + (0, 0, 32), (0, 0, 0));
  }

  var_ae201019b83f7119 thread function_b9be392832c6cc38(player);
}

function private function_b9be392832c6cc38(player) {
  var_ae201019b83f7119 = self;
  player endon(#"disconnect");
  player endon("monitor_signal_detector_for_player_end" + var_ae201019b83f7119.var_d0f3ff90b79f2cae);
  update_interval = 0.5;
  var_9a1cd8b61b9ebd9 = 5760000;
  var_446b2693c29a5021 = 10000;

  while(true) {
    wait update_interval;
    var_48607cfdb87ffbae = distance2dsquared(player.origin, var_ae201019b83f7119.var_b879edf90689d605.origin);

    if(var_48607cfdb87ffbae < var_446b2693c29a5021) {
      var_7087c6bf7c1ddfd3 = anglesToForward(player getplayerangles());
      var_29c8375e1f05eb44 = vectorNormalize(var_ae201019b83f7119.var_b879edf90689d605.origin - player getEye());

      if(vectordot(var_7087c6bf7c1ddfd3, var_29c8375e1f05eb44) > 0.7) {
        player function_52692bbb414a7a47(var_ae201019b83f7119);
      } else {
        player function_613c039f067b4a63(var_ae201019b83f7119);
      }

      continue;
    }

    if(var_48607cfdb87ffbae < var_9a1cd8b61b9ebd9) {
      player function_613c039f067b4a63(var_ae201019b83f7119);
      continue;
    }

    player function_52692bbb414a7a47(var_ae201019b83f7119);
  }
}

function private function_a8071189a43d87e0(player) {
  var_ae201019b83f7119 = self;
  player notify("monitor_signal_detector_for_player_end" + var_ae201019b83f7119.var_d0f3ff90b79f2cae);
  player function_52692bbb414a7a47(var_ae201019b83f7119);
}

function private function_613c039f067b4a63(var_ae201019b83f7119) {
  player = self;

  if(!player player::isreallyalive()) {
    return;
  }

  if(player scripted_widgets::is_active("signal_detector")) {
    return;
  }

  player signal_detected::function_d4dbb5e5d8c11346(var_ae201019b83f7119.var_b879edf90689d605, var_ae201019b83f7119.var_b879edf90689d605 getentitynumber(), undefined, undefined, undefined, undefined, 0, undefined, 2400);
}

function private function_52692bbb414a7a47(var_ae201019b83f7119) {
  player = self;

  if(!player.radio_signal || !var_ae201019b83f7119.var_b879edf90689d605) {
    return;
  }

  if(player.radio_signal.entitynum != var_ae201019b83f7119.var_b879edf90689d605 getentitynumber()) {
    return;
  }

  player signal_detected::function_3e1bbc677e7c0c3d();
}