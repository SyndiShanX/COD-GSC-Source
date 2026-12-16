/*****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\zm_ncfdpedestal.gsc
*****************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\utility;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\equipment;

#namespace namespace_baeab8c4ae88f2f;

function private autoexec __init__system__() {
  system::register(#"hash_f93ea9c68c9d1292", undefined, undefined, &post_init);
}

function post_init() {
  if(!getdvarint(@ "hash_d0fb5140c8aff08e", 0)) {
    return;
  }

  level callback::add(#"player_connect", &on_player_connect);
  level callback::add(#"player_death", &on_player_death);
  level utility::flag_wait_all("zm_sat_scarab_script_ncfdpedestal_cs_completed", "scriptables_ready", "begin_round_logic", "equipment_initialized");
  level callback::add("on_round_end", &on_round_end);
  level callback::add(#"equipment_use", &function_a2fcc58c6c2200ac);
  level callback::add("on_grapple_pulling_start", &function_2867e92c4db32f24);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_7fe8c6572826a966", &function_8a1d6aa3a157f687);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_1138f7763bcafe18", &function_243e94122f2268f6);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_9fa71914fdba6e1", &function_c7725a355fafd3f4);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_9e745888c25e0c9e", &function_23094ea1c1486df7);
  level.var_eeaac875c659468d = 30;
  level.var_b6a4b93f9f863428 = 3;
  level.var_2f39759a21e00f9f = 30;
  level thread function_ac46aba7cba69709();

  level thread init_debug();
}

function private function_ac46aba7cba69709() {
  level endon(#"game_ended");
  level utility::flag_wait("begin_round_logic");
  level.var_373ac71123cfade7 = [];
  level.var_2c4ae363d9399fc4 = [];
  level.var_998acce8d310a746 = [];
  var_b9f992dce3a115e8 = utility::getStructArray("np_loc");

  foreach(loc in var_b9f992dce3a115e8) {
    item = spawnscriptable("ncfd_pedestal", loc.origin, loc.angles);
    item.interact = zm_quest::function_91f9590e98d57ff6(item.origin + (0, 0, 50), &function_44e7339b22d63970, &function_a296e3fa63e78600);
    item.interact.var_4542fcb18602429b = loc.script_noteworthy;
    item.interact.PEDESTAL = item;
    vfx = spawnscriptable("ncfd_pedestal_vfx", loc.origin, loc.angles);
    vfx_off = spawnscriptable("ncfd_pedestal_vfx_off", loc.origin, loc.angles);
    item.vfx = vfx;
    item.vfx_off = vfx_off;
    assert(isDefined(loc.script_noteworthy), "<dev string:x24>");
    level.var_998acce8d310a746[level.var_998acce8d310a746.size] = vfx_off;
    level.var_2c4ae363d9399fc4[level.var_2c4ae363d9399fc4.size] = vfx;
    level.var_373ac71123cfade7[level.var_373ac71123cfade7.size] = item;
  }

  level thread function_812c2030f4cd984f();
  level utility::flag_set("ncfds_spawned");
}

function private function_812c2030f4cd984f() {
  level endon(#"game_ended");

  while(true) {
    foreach(player in level.players) {
      if(utility::callsharedfunc(#"hash_d6a81aba98b43cdc", #"hash_81eb587ae514df01")) {
        if(player.var_87522aee8be7890b || player.var_819dfee5ff9a56d6 || player.var_3e0f7f960c2c8974 >= 3 && !level utility::flag("ncfd_infinite_grapple_enabled")) {
          foreach(var_ed7d132c1c9dbfbb in level.var_2c4ae363d9399fc4) {
            if(!var_ed7d132c1c9dbfbb function_50b79f4d4032e234(player)) {
              var_ed7d132c1c9dbfbb function_d6a7b7ef13a57f38(player);
            }
          }

          foreach(var_c656a4bed59d5411 in level.var_998acce8d310a746) {
            if(var_c656a4bed59d5411 function_50b79f4d4032e234(player)) {
              var_c656a4bed59d5411 function_6113853a877d5460(player);

              if(var_c656a4bed59d5411.var_c62a3e81dd2e88bd) {
                var_c656a4bed59d5411 setscriptablepartstate("base", "off_upgraded");
                continue;
              }

              var_c656a4bed59d5411 setscriptablepartstate("base", "off");
            }
          }
        } else {
          foreach(var_ed7d132c1c9dbfbb in level.var_2c4ae363d9399fc4) {
            if(var_ed7d132c1c9dbfbb function_50b79f4d4032e234(player)) {
              var_ed7d132c1c9dbfbb function_6113853a877d5460(player);

              if(var_ed7d132c1c9dbfbb.var_c62a3e81dd2e88bd) {
                var_ed7d132c1c9dbfbb setscriptablepartstate("base", "on_upgraded");
                continue;
              }

              var_ed7d132c1c9dbfbb setscriptablepartstate("base", "on");
            }
          }

          foreach(var_c656a4bed59d5411 in level.var_998acce8d310a746) {
            if(!var_c656a4bed59d5411 function_50b79f4d4032e234(player)) {
              var_c656a4bed59d5411 function_d6a7b7ef13a57f38(player);
            }
          }
        }

        continue;
      }

      foreach(var_ed7d132c1c9dbfbb in level.var_2c4ae363d9399fc4) {
        if(!var_ed7d132c1c9dbfbb function_50b79f4d4032e234(player)) {
          var_ed7d132c1c9dbfbb function_d6a7b7ef13a57f38(player);
        }
      }

      foreach(var_c656a4bed59d5411 in level.var_998acce8d310a746) {
        if(var_c656a4bed59d5411 function_50b79f4d4032e234(player)) {
          var_c656a4bed59d5411 function_6113853a877d5460(player);

          if(var_c656a4bed59d5411.var_c62a3e81dd2e88bd) {
            var_c656a4bed59d5411 setscriptablepartstate("base", "off_upgraded");
            continue;
          }

          var_c656a4bed59d5411 setscriptablepartstate("base", "off");
        }
      }
    }

    waitframe();
  }
}

function on_player_connect(params) {
  if(isPlayer(self)) {
    self.var_819dfee5ff9a56d6 = 0;
    self.var_1480821e3b802295 = 0;
    self.var_3e0f7f960c2c8974 = 0;
    var_fcccc3d2a616b1c7 = 0;

    if(utility::issharedfuncdefined(#"zombie", #"hash_e1eecff22a023276")) {
      var_fcccc3d2a616b1c7 = utility::callsharedfunc(#"zombie", #"hash_e1eecff22a023276");
    }

    if(var_fcccc3d2a616b1c7) {
      callback::add(#"hash_79b197636e7199f", &function_2c6edf42c0de1e95);
    }
  }
}

function function_2c6edf42c0de1e95(params) {
  if(level utility::flag("pap_unlocked")) {
    self.var_1480821e3b802295 = 1;
    var_872cda73afffcfb8 = zm_quest::function_73720cdf21c3cfd7(#"hash_3757a1a15a487f02", #"hash_be8c8ce0f6aea2c4");

    if(isDefined(var_872cda73afffcfb8)) {
      self.var_28d2457a9607034e = 1;
    }
  }
}

function on_round_end(params) {
  foreach(player in level.players) {
    player.var_3e0f7f960c2c8974 = 0;
  }
}

function function_a2fcc58c6c2200ac(params) {
  if(params.ref != "equip_grappling_hook") {
    return;
  }

  currammo = params.player equipment_mp::getequipmentammo(params.ref);

  if(currammo == 0 && isPlayer(params.player)) {
    params.player thread function_26af4fa33bfe67cd();
    params.player utility::function_7c10ea82c1e305b8("ncfd_pedestal_charge", "turn_off");
  }
}

function function_8a1d6aa3a157f687(params) {
  level.var_eeaac875c659468d = int(params[0]);

  foreach(player in level.players) {
    player.var_3e0f7f960c2c8974 = 0;
  }
}

function function_243e94122f2268f6(params) {
  level.var_b6a4b93f9f863428 = int(params[0]);
}

function function_c7725a355fafd3f4(params) {
  level.var_2f39759a21e00f9f = int(params[0]);
}

function function_23094ea1c1486df7(params) {
  foreach(player in level.players) {
    player function_1558d73b5f3de20a();
  }
}

function private function_e57f4aae4887949a(PEDESTAL) {
  self endon(#"death_or_disconnect");

  if(PEDESTAL.var_c62a3e81dd2e88bd && !self.var_28d2457a9607034e) {
    self.var_28d2457a9607034e = 1;
    utility::function_72b6372d2d8c997("sat_zm_vm_ges_grappling_hook_upgraded", 1);
    var_f45c3b9de21d146e = self getgestureanimlength("sat_vm_gesture_zm_grapple_gun_raise_first");
    wait var_f45c3b9de21d146e;
    return;
  }

  if(!self.var_1480821e3b802295 && !self.var_28d2457a9607034e) {
    self.var_1480821e3b802295 = 1;
    utility::function_72b6372d2d8c997("sat_zm_vm_ges_grappling_hook", 1);
    var_f45c3b9de21d146e = self getgestureanimlength("sat_vm_gesture_zm_grapple_gun_raise_first");
    wait var_f45c3b9de21d146e;
  }
}

function function_44e7339b22d63970(player) {
  if(player.interactions_disabled || player.var_bf04dca5dc0d2edc) {
    return;
  }

  if(self.var_461bbd46ebde67fa) {
    return;
  }

  if(!utility::callsharedfunc(#"hash_d6a81aba98b43cdc", #"hash_81eb587ae514df01")) {
    return;
  }

  if(level.var_3c874d3f031f6c50 && !self.var_c62a3e81dd2e88bd && zm_quest::function_b0a5181ebe7bb905()) {
    function_5e3baa9773b1a165(player);
    return;
  }

  if(player.var_819dfee5ff9a56d6) {
    return;
  }

  if(player.var_87522aee8be7890b) {
    return;
  }

  if(player.var_3e0f7f960c2c8974 >= level.var_b6a4b93f9f863428 && !level utility::flag("ncfd_infinite_grapple_enabled")) {
    return;
  }

  if(level.var_3c874d3f031f6c50 && !self.var_c62a3e81dd2e88bd) {
    var_2e25c90c129ceb3a = function_5e3baa9773b1a165(player);

    if(var_2e25c90c129ceb3a) {
      return;
    }
  }

  if(!isPlayer(player)) {
    return;
  }

  player thread function_e57f4aae4887949a(self);
  player thread function_59f83d442d0a93aa(#"hash_4e579391cb776d32", "ncfd_used_played", #"bc_flavor_player_positive");
  player.var_819dfee5ff9a56d6 = 1;
  player notify(#"hash_75509a995a0c48cf");
  player thread function_8e1671683c63ebb6(self);
  player thread function_cf2eadf4cfd227de();
  player function_1558d73b5f3de20a(self);
  player.var_3e0f7f960c2c8974++;
  level callback::callback(#"hash_78694f61c22b5057", {
    #player: player
  });
  player callback::callback(#"hash_78694f61c22b5057");
}

function private function_5e3baa9773b1a165(player) {
  self.var_461bbd46ebde67fa = 1;
  result = function_43458e4673e5800b(player);

  if(result) {
    self.var_461bbd46ebde67fa = undefined;
    self.PEDESTAL.vfx function_d6a7b7ef13a57f38(player);
    return 1;
  } else if(player.inlaststand) {
    self.var_461bbd46ebde67fa = undefined;
    return 1;
  }

  self.var_461bbd46ebde67fa = undefined;
}

function function_cf2eadf4cfd227de() {
  self endon(#"death_or_disconnect", #"hash_9016527d91509f70", #"cancel_all_equip_deployments", #"equip_finished_with_deploy_weapon");
  level waittill(#"zmb_max_ammo_level");
  self.var_c27b25f4679be5f0 = 1;
}

function function_2867e92c4db32f24(params) {
  if(!namespace_c0b4f2882c9d100f::function_c8eac744bb525580()) {
    return;
  }

  if(utility::ent_flag("ncfd_grapple_pulling_start_played")) {
    return;
  }

  if(utility::ent_flag("ncfd_used_played_attempt")) {
    return;
  }

  utility::delaythread(1, &function_59f83d442d0a93aa, #"hash_7bba4777ddbc46af", "ncfd_grapple_pulling_start_played");
}

function private function_59f83d442d0a93aa(var_8984c1f1eeea88ec, var_5b9c36f3a840f41a, var_1c360473c4174a43) {
  level endon(#"game_ended");
  player = self;

  if(player utility::ent_flag(var_5b9c36f3a840f41a)) {
    return;
  }

  player utility::ent_flag_set(var_5b9c36f3a840f41a);
  player utility::ent_flag_set(var_5b9c36f3a840f41a + "_attempt");
  var_d36215acc1ef7c86 = namespace_c0b4f2882c9d100f::function_8c1a12974bd11f01(var_8984c1f1eeea88ec, var_1c360473c4174a43);

  if(var_d36215acc1ef7c86) {
    if("ncfd_used_played" == var_5b9c36f3a840f41a && !level utility::flag("warden_ncfd_used_played")) {
      level utility::flag_set("warden_ncfd_used_played");
      wait 1;
      zm_quest::function_d5ef98341fd6a057([#"hash_b17d0a571d56c1da"]);
    }
  } else if(isPlayer(player)) {
    player utility::ent_flag_clear(var_5b9c36f3a840f41a);
  }

  if(isPlayer(player)) {
    player utility::ent_flag_clear(var_5b9c36f3a840f41a + "_attempt");
  }
}

function private function_ac6eb8bced699d62(origin, radius, angle) {
  offset = (radius * cos(angle), radius * sin(angle), 0);
  point = origin + offset;
  return point;
}

function private function_11887e625b15f6cf(PEDESTAL) {
  if(!PEDESTAL) {
    return;
  }

  PEDESTAL endon(#"hash_4781858bff25026f");

  if(PEDESTAL.var_21aecf28cf914682 || PEDESTAL.var_c62a3e81dd2e88bd) {
    return;
  }

  PEDESTAL.var_21aecf28cf914682 = 1;
  start_origin = (self.origin[0] + 32, self.origin[1], self.origin[2] + 32);
  final_origin = PEDESTAL.origin + (0, 0, 0);

  if(!isDefined(level.var_cb500ca89b62b266)) {
    var_6eeca2ab32c01c10 = spawnscriptable(%"hash_1b0e4bdaf4d184c9", start_origin, PEDESTAL.angles);
    level.var_cb500ca89b62b266 = var_6eeca2ab32c01c10;
  } else {
    var_6eeca2ab32c01c10 = level.var_cb500ca89b62b266;
  }

  if(!isDefined(level.var_851d59fc0145cbf0)) {
    e_mover = spawn("script_model", var_6eeca2ab32c01c10.origin);
    e_mover setModel("tag_origin");
    var_6eeca2ab32c01c10 utility::scriptable_setparententity(e_mover);
    e_mover.origin = self gettagorigin("j_wrist_le");
    level.var_851d59fc0145cbf0 = e_mover;
  } else {
    e_mover = level.var_851d59fc0145cbf0;
    level.var_851d59fc0145cbf0 notify(#"hash_ebc9907d9d1f23c2");
    var_6eeca2ab32c01c10 utility::scriptable_clearparententity();
    var_6eeca2ab32c01c10 utility::scriptable_setparententity(e_mover);
    e_mover.origin = self gettagorigin("j_wrist_le");
  }

  var_6eeca2ab32c01c10 setscriptablepartstate("base", "upgrading");
  point_1 = function_ac6eb8bced699d62(final_origin, 20, 0);
  point_2 = function_ac6eb8bced699d62(final_origin, 20, 90);
  var_79144af236ad889a = function_ac6eb8bced699d62(final_origin, 20, 180);
  var_791445f236ad7d9b = function_ac6eb8bced699d62(final_origin, 20, 270);
  right = vectorNormalize(anglestoright(self.angles));
  right = (right[0], right[1], 0);
  var_60fe9ccd6db18b0d = vectorNormalize(point_1 - self.origin);
  var_60fe9ccd6db18b0d = (var_60fe9ccd6db18b0d[0], var_60fe9ccd6db18b0d[1], 0);
  var_60fe99cd6db18474 = vectorNormalize(point_2 - self.origin);
  var_60fe99cd6db18474 = (var_60fe99cd6db18474[0], var_60fe99cd6db18474[1], 0);
  var_60fe9acd6db186a7 = vectorNormalize(var_79144af236ad889a - self.origin);
  var_60fe9acd6db186a7 = (var_60fe9acd6db186a7[0], var_60fe9acd6db186a7[1], 0);
  var_60fe97cd6db1800e = vectorNormalize(var_791445f236ad7d9b - self.origin);
  var_60fe97cd6db1800e = (var_60fe97cd6db1800e[0], var_60fe97cd6db1800e[1], 0);
  var_dae54ba2fa14051d = vectordot(right, var_60fe9ccd6db18b0d);
  var_dae548a2fa13fe84 = vectordot(right, var_60fe99cd6db18474);
  var_dae549a2fa1400b7 = vectordot(right, var_60fe9acd6db186a7);
  var_dae546a2fa13fa1e = vectordot(right, var_60fe97cd6db1800e);

  if(var_dae54ba2fa14051d > 0.1) {
    e_mover moveTo(point_1, 0.5, 0.5);
    degrees = 0;
  } else if(var_dae548a2fa13fe84 > 0.1) {
    e_mover moveTo(point_2, 0.5, 0.5);
    degrees = 90;
  } else if(var_dae549a2fa1400b7 > 0.1) {
    e_mover moveTo(var_79144af236ad889a, 0.5, 0.5);
    degrees = 180;
  } else if(var_dae546a2fa13fa1e > 0.1) {
    e_mover moveTo(var_791445f236ad7d9b, 0.5, 0.5);
    degrees = 270;
  } else {
    e_mover moveTo(point_1, 0.5, 0.5);
    degrees = 0;
  }

  wait 1;

  while(!PEDESTAL.var_c62a3e81dd2e88bd && isDefined(e_mover)) {
    e_mover.origin = function_ac6eb8bced699d62(final_origin, 20, degrees);
    degrees += 5;
    waitframe();
  }

  PEDESTAL.var_21aecf28cf914682 = undefined;
}

function private getclosestplayer(origin) {
  if(!isDefined(level.players)) {
    return level.player;
  } else if(level.players.size == 0) {
    return;
  }

  return sortbydistance(level.players, origin)[0];
}

function function_a67361ffee16b320() {
  self notify(#"hash_c9ad0cb21a843c23");
  self endon(#"hash_c9ad0cb21a843c23");
  self endon(#"death");
  level.var_851d59fc0145cbf0 endon(#"hash_ebc9907d9d1f23c2");

  while(true) {
    closestplayer = getclosestplayer(self.origin);

    if(isPlayer(closestplayer) && isalive(closestplayer)) {
      var_b23ed0a561be8302 = vectortoangles(closestplayer.origin - self.origin);
      var_45ad5b627b21e31 = (self.angles[0], var_b23ed0a561be8302[1], self.angles[2]);
      level.var_851d59fc0145cbf0 rotateTo(var_45ad5b627b21e31, 0.5, 0, 0);
    }

    wait 0.5;
  }
}

function function_43458e4673e5800b(player) {
  self notify(#"hash_6c11727a17bd0b38");
  self endon(#"hash_6c11727a17bd0b38");
  player playrumblelooponentity("low_highfreq");

  if(!level.var_cc9ca324f86bc5e8) {
    level.var_cc9ca324f86bc5e8 = 1;
  } else {
    return 0;
  }

  params = {
    #var_5ac1788a1dff4c92: 1, #var_27fce690e19877a5: 1, #var_c606ae2ef145f67e: &"SHARED_HINTSTRINGS/UPGRADE_NCFD_PEDESTAL", #gesture: "sat_zm_vm_ges_ruby_hallucination_touch", #var_53e80457bcd11c41: self, #var_ab427d3665ee48f7: 0, #use_object: self, #hold_time: 5, #var_d7c6a535c5ff30e1: #"hash_234602ce81ae619b"};
  player thread function_11887e625b15f6cf(self);
  result = player zm_quest::function_e4eb2d1c1bd8fc4e(params);

  if(result && isPlayer(player)) {
    if(!self.var_c62a3e81dd2e88bd) {
      level.var_3c874d3f031f6c50 = undefined;
      level callback::callback(#"hash_234602ce81ae619b", {
        #player: player, #scriptable: self
      });
      self.var_c62a3e81dd2e88bd = 1;
      self.PEDESTAL.vfx.var_c62a3e81dd2e88bd = 1;
      self.PEDESTAL.vfx_off.var_c62a3e81dd2e88bd = 1;
    }
  } else {
    if(level.var_cb500ca89b62b266) {
      level.var_cb500ca89b62b266 utility::scriptable_clearparententity();
      level.var_cb500ca89b62b266 freescriptable();
      level.var_cb500ca89b62b266 = undefined;
    }

    self.var_21aecf28cf914682 = undefined;
    self notify(#"hash_4781858bff25026f");
  }

  if(player) {
    player stoprumble("low_highfreq");
  }

  level.var_cc9ca324f86bc5e8 = undefined;
  return result;
}

function function_a296e3fa63e78600(interact, player) {
  if(!utility::callsharedfunc(#"hash_d6a81aba98b43cdc", #"hash_81eb587ae514df01") || player.interactions_disabled || player.var_bf04dca5dc0d2edc) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(level.var_3c874d3f031f6c50 && !self.var_c62a3e81dd2e88bd && zm_quest::function_b0a5181ebe7bb905()) {
    return {
      #var_26bbd300351fde34: 0, #string: &"SHARED_HINTSTRINGS/GRAPPLE_PEDESTAL_UPGRADE", #type: "HINT_BUTTON"};
  }

  if(player.var_819dfee5ff9a56d6 || player.var_87522aee8be7890b || player.var_3e0f7f960c2c8974 >= level.var_b6a4b93f9f863428) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(interact.var_c62a3e81dd2e88bd) {
    return {
      #var_26bbd300351fde34: 0, #string: &"SHARED_HINTSTRINGS/GRAPPLE_PEDESTAL_USE_UPGRADED", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"SHARED_HINTSTRINGS/GRAPPLE_PEDESTAL_USE", #type: "HINT_BUTTON"};
}

function function_1558d73b5f3de20a(PEDESTAL) {
  if(PEDESTAL.var_c62a3e81dd2e88bd) {
    self.var_32e68c63905a0787 = 1;
    str_state = "on_upgraded";
    var_dffa6c30c2fcf3f0 = "equip_grappling_hook_upgraded";

    if(level.var_cb500ca89b62b266 && !level.var_cb500ca89b62b266 function_50b79f4d4032e234(self)) {
      level.var_cb500ca89b62b266 function_d6a7b7ef13a57f38(self);
    }
  } else {
    self.var_32e68c63905a0787 = undefined;
    str_state = "on";
    var_dffa6c30c2fcf3f0 = "equip_grappling_hook";
  }

  self enableoffhandweapons();
  equipment_mp::giveequipment(var_dffa6c30c2fcf3f0, "secondary");
  self setscriptablepartstate("ncfd_pedestal_charge", str_state);
}

function function_9705041607dc48de(starttime) {
  self notify(#"hash_b3a837dbaced413b");
  self endon(#"hash_b3a837dbaced413b");
  self endon(#"hash_3dc891bbb01bfa85");
  self endon(#"death_or_disconnect");

  while(isalive(self) && self.var_819dfee5ff9a56d6) {
    time_passed = (gettime() - starttime) / 1000;
    var_e31b0cac0537c679 = time_passed / self.var_5c53eb107f4e413c;
    var_e31b0cac0537c679 = 1 - var_e31b0cac0537c679;

    if(var_e31b0cac0537c679 <= 0) {
      var_e31b0cac0537c679 = 0.01;
      self setclientomnvar("ui_tactical_recharge_progress", var_e31b0cac0537c679);
      return;
    }

    self setclientomnvar("ui_tactical_recharge_progress", var_e31b0cac0537c679);
    wait 1;
  }
}

function on_player_death(params) {
  self.var_ffc5a77e036ba0f8 = undefined;

  if(self.var_819dfee5ff9a56d6) {
    self.var_819dfee5ff9a56d6 = 0;
    level callback::callback(#"hash_9595b4413b1af76a", {
      #player: self
    });
  }

  if(self.var_87522aee8be7890b) {
    self.var_87522aee8be7890b = undefined;
  }

  if(level.var_cb500ca89b62b266 && level.var_cb500ca89b62b266 function_50b79f4d4032e234(self)) {
    level.var_cb500ca89b62b266 function_6113853a877d5460(self);
    level.var_cb500ca89b62b266 setscriptablepartstate("base", "restart_upgraded");
  }

  self setclientomnvar("ui_tactical_recharge_progress", 1);
  self setscriptablepartstate("ncfd_pedestal_charge", "off");
}

function function_27054ee6a0b84dde(PEDESTAL) {
  if(!isDefined(self.var_5c53eb107f4e413c)) {
    self.var_5c53eb107f4e413c = 0;
  }

  if(PEDESTAL.var_c62a3e81dd2e88bd) {
    self.var_5c53eb107f4e413c += 30;
  }

  if(self.var_6df713f21e9075d1.var_73e37bf886655ce7 && self.var_6df713f21e9075d1.var_73e37bf886655ce7.ref == "zmloot_scarab_grp_ee_mask") {
    self.var_5c53eb107f4e413c += 30;
  }
}

function function_8e1671683c63ebb6(PEDESTAL) {
  self notify(#"hash_3ccc9c4ea5185d97");
  self endon(#"hash_3ccc9c4ea5185d97");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_10cb0be85c0348e6");

  if(self.var_819dfee5ff9a56d6) {
    if(self.var_5c53eb107f4e413c != 0) {
      self.var_5c53eb107f4e413c = 0;
    }
  }

  function_27054ee6a0b84dde(PEDESTAL);
  self.var_819dfee5ff9a56d6 = 1;
  self.var_ffc5a77e036ba0f8 = 1;
  function_44f4352c565336();
  self setclientomnvar("ui_tactical_recharge_progress", 1);

  if(!isDefined(self.var_5c53eb107f4e413c)) {
    self.var_5c53eb107f4e413c = 0;
  }

  self.var_5c53eb107f4e413c += level.var_2f39759a21e00f9f;
  function_9705041607dc48de(gettime());
  wait 0.1;
  self.var_5c53eb107f4e413c = 0;

  while(utility::ent_flag("is_usurped_power_grabbed") || self function_41360f0bcfc012aa()) {
    waitframe();
  }

  utility::function_7c10ea82c1e305b8("ncfd_pedestal_charge", "turn_off");
  wait 1;
  thread function_26af4fa33bfe67cd();
}

function function_24702cb9e8d5e4ff(params) {
  if(params[0] == "<dev string:x64>") {
    foreach(player in level.players) {
      player notify(#"hash_10cb0be85c0348e6");
      player notify(#"hash_3dc891bbb01bfa85");
      player utility::function_7c10ea82c1e305b8("<dev string:x6f>", "<dev string:x84>");
      player thread function_26af4fa33bfe67cd();
      player.var_819dfee5ff9a56d6 = 0;
      player setclientomnvar("<dev string:x8d>", 1);

      if(level.var_cb500ca89b62b266 && level.var_cb500ca89b62b266 function_50b79f4d4032e234(player)) {
        level.var_cb500ca89b62b266 function_6113853a877d5460(player);
        level.var_cb500ca89b62b266 setscriptablepartstate("<dev string:xab>", "<dev string:xb0>");
      }

      level callback::callback(#"hash_9595b4413b1af76a", {
        #player: player
      });
    }

    return;
  }

  if(!isPlayer(self)) {
    return;
  }

  self.var_ffc5a77e036ba0f8 = undefined;
  self notify(#"hash_10cb0be85c0348e6");
  self notify(#"hash_3dc891bbb01bfa85");
  utility::function_7c10ea82c1e305b8("ncfd_pedestal_charge", "turn_off");
  thread function_26af4fa33bfe67cd();
}

function function_44f4352c565336() {
  ref = equipment_mp::getcurrentequipment("secondary");
  currammo = equipment_mp::getequipmentammo(ref);

  if(ref == "equip_grappling_hook" || ref == "equip_grappling_hook_upgraded") {
    return;
  }

  if(!isDefined(ref) && utility::ent_flag("is_usurped_power_grabbed")) {
    var_92c180d4bba5e79b = self.a_saved_weapons["equip_secondary"]["weapon"];

    if(isDefined(var_92c180d4bba5e79b)) {
      item_name = var_92c180d4bba5e79b.name;
      currammo = var_92c180d4bba5e79b.count;
      item = getscriptbundle(item_name);
      ref = item.ref;
    }
  }

  self.var_87522aee8be7890b = spawnStruct();
  self.var_87522aee8be7890b.ref = ref;
  self.var_87522aee8be7890b.ammo = currammo;
  equipment_mp::takeequipment("secondary");
}

function function_f0f025ab535f582d() {
  if(isDefined(self.var_87522aee8be7890b.ref)) {
    equipment_mp::giveequipment(self.var_87522aee8be7890b.ref, "secondary");

    if(self.var_c27b25f4679be5f0) {
      self.var_c27b25f4679be5f0 = undefined;
      max_ammo = equipment_mp::getequipmentmaxammo(self.var_87522aee8be7890b.ref);
      equipment_mp::setequipmentammo(self.var_87522aee8be7890b.ref, max_ammo);
    } else {
      equipment_mp::setequipmentammo(self.var_87522aee8be7890b.ref, self.var_87522aee8be7890b.ammo);
    }
  }

  self.var_87522aee8be7890b = undefined;
  self setclientomnvar("ui_tactical_recharge_progress", 1);
}

function function_26af4fa33bfe67cd() {
  self notify(#"hash_faa9a20c50df4607");
  self endon(#"hash_faa9a20c50df4607");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  while(utility::ent_flag("is_usurped_power_grabbed") || self function_41360f0bcfc012aa()) {
    waitframe();
  }

  self notify(#"hash_3dc891bbb01bfa85");

  if(isPlayer(self)) {
    equipment_mp::takeequipment("secondary");
  }

  utility::function_7c10ea82c1e305b8("grappling_hook_speed_cam", "off");
  self.var_7a1bba3b82189d4c = 1;
  wait 2;

  if(isPlayer(self)) {
    self.var_7a1bba3b82189d4c = undefined;
    self.var_32e68c63905a0787 = undefined;
    function_f0f025ab535f582d();
    self.var_ffc5a77e036ba0f8 = undefined;
    self.var_819dfee5ff9a56d6 = 0;
    self setclientomnvar("ui_tactical_recharge_progress", 1);

    if(level.var_cb500ca89b62b266 && level.var_cb500ca89b62b266 function_50b79f4d4032e234(self)) {
      level.var_cb500ca89b62b266 function_6113853a877d5460(self);
      level.var_cb500ca89b62b266 setscriptablepartstate("base", "restart_upgraded");
    }

    level callback::callback(#"hash_9595b4413b1af76a", {
      #player: self
    });
  }
}

function function_2c099b12d59c7250(params) {
  foreach(player in level.players) {
    player.var_819dfee5ff9a56d6 = 1;
    player notify(#"hash_75509a995a0c48cf");
    player thread function_8e1671683c63ebb6();
    player function_1558d73b5f3de20a(self);
    player.var_3e0f7f960c2c8974 = 0;
    player callback::callback(#"hash_78694f61c22b5057");
  }
}

function init_debug() {
  devgui::function_9082edeb5db93280("<dev string:xc1>");
  devgui::function_cd4e263c1f3018ae("<dev string:xd9>", "<dev string:xec>", &function_2c099b12d59c7250, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:xff>", "<dev string:x111>", &function_24702cb9e8d5e4ff, 0);
  devgui::function_77df7fe7dd273e10();
}

function drawsphere() {
  self notify(#"hash_e0b1cbc66207f72a");
  self endon(#"hash_e0b1cbc66207f72a");
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    color = (1, 1, 1);
    sphere(self.origin, 20, color, 0);
    waitframe();
  }
}

# /